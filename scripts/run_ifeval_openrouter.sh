#!/usr/bin/env bash
# =============================================================================
# run_ifeval_openrouter.sh – IFEval-Referenzlauf: Qwen 3.8 27B Original (BF16)
# =============================================================================
#
# Workflow:
#   1. Lädt .env (OPENROUTER_API_KEY, OPENROUTER_API_BASE, OPENROUTER_REF_MODEL)
#      und die gemeinsamen Sampling-Profile (lib_profiles.sh, Modell "qwen")
#   2. Startet lm-eval gegen die OpenRouter-API mit
#        - derselben festen Teilmenge wie lokal (--samples)
#        - Sampling-Profil A oder B
#        - Provider-Zwang: nur BF16-Anbieter, die alle Sampling-Parameter
#          unterstützen (provider.quantizations + require_parameters)
#        - mehreren parallelen Anfragen (CONCURRENT, Standard 4)
#   3. Der API-Key wird nur an den lm-eval-Prozess übergeben (OPENAI_API_KEY),
#      nie ausgegeben oder geloggt.
#
# Funktionen:
#   main() – Argumente prüfen, .env laden, lm-eval starten
#
# Abhängigkeiten:
#   - .env mit OPENROUTER_API_KEY (Key mit Tageslimit empfohlen)
#   - scripts/lib_profiles.sh
#   - ~/venvs/loyal6b mit lm_eval[api,ifeval]==0.4.13
#   - results/ifeval_subset_200.json (make_ifeval_subset.py)
#
# Start / Test:
#   cd /mnt/c/Users/tsinn/VSCode/Repos/loyal_6b
#   SUBSET_FILE=results/raw/ifeval_test2.json bash scripts/run_ifeval_openrouter.sh A  # Test
#   bash scripts/run_ifeval_openrouter.sh A        # Referenz Profil A (200 Prompts)
#   bash scripts/run_ifeval_openrouter.sh B        # Referenz Profil B
#   Anbieter prüfen: openrouter.ai -> Activity (Provider je Anfrage)
#   Ergebnisse: results/raw/ifeval/<Profil>/qwen-openrouter/
#   (Tests mit anderer SUBSET_FILE: results/raw/ifeval_test/<Profil>/qwen-openrouter/)
# =============================================================================
set -uo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

LM_EVAL="${LM_EVAL:-$HOME/venvs/loyal6b/bin/lm_eval}"
SUBSET_FILE="${SUBSET_FILE:-results/ifeval_subset_200.json}"
MAX_GEN_TOKS="${MAX_GEN_TOKS:-16384}"
SEED="${SEED:-1234}"
CONCURRENT="${CONCURRENT:-4}"

main() {
    local profile="${1:-}"
    [[ "$profile" == "A" || "$profile" == "B" ]] || {
        echo "Aufruf: bash scripts/run_ifeval_openrouter.sh <A|B>"; exit 1; }

    set -a
    # shellcheck disable=SC1090
    source <(sed 's/\r$//' "$REPO_DIR/.env")
    set +a
    # shellcheck source=lib_profiles.sh
    source "$REPO_DIR/scripts/lib_profiles.sh"
    select_profile qwen "$profile" || exit 1

    [[ -n "${OPENROUTER_API_KEY:-}" ]] || { echo "FEHLER: OPENROUTER_API_KEY fehlt in .env"; exit 1; }
    [[ -f "$SUBSET_FILE" ]] || { echo "FEHLER: $SUBSET_FILE fehlt"; exit 1; }

    local api_base="${OPENROUTER_API_BASE:-https://openrouter.ai/api/v1}"
    local model="${OPENROUTER_REF_MODEL:-qwen/qwen3.8-27b}"
    # Tests mit anderer Teilmenge landen getrennt, damit echte Ergebnisse sauber bleiben
    local out_root="results/raw/ifeval"
    [[ "$SUBSET_FILE" != "results/ifeval_subset_200.json" ]] && out_root="results/raw/ifeval_test"
    local out_dir="${out_root}/${profile}/qwen-openrouter"
    mkdir -p "$out_dir"

    local margs="model=${model},base_url=${api_base}/chat/completions,num_concurrent=${CONCURRENT},max_retries=5,tokenized_requests=False,timeout=1800"
    local gen=(
        do_sample=True
        "temperature=${S_TEMP}" "top_p=${S_TOP_P}" "top_k=${S_TOP_K}"
        "min_p=${S_MIN_P}" "presence_penalty=${S_PRESENCE}"
        "max_gen_toks=${MAX_GEN_TOKS}"
        'provider={"quantizations":["bf16"],"require_parameters":True}'
    )

    echo "=== OpenRouter-Referenz | $model | Profil $profile | parallel $CONCURRENT ==="
    echo "Sampling: ${gen[*]:1:5}"
    echo "Teilmenge: $SUBSET_FILE"
    echo

    OPENAI_API_KEY="$OPENROUTER_API_KEY" "$LM_EVAL" run \
        --model openai-chat-completions \
        --model_args "$margs" \
        --tasks ifeval --apply_chat_template \
        --samples "$(tr -d '\r\n' < "$SUBSET_FILE")" \
        --gen_kwargs "${gen[@]}" \
        --seed "$SEED" \
        --output_path "$out_dir" --log_samples \
        2>&1 | tee "$out_dir/lm_eval_$(date +%Y%m%d_%H%M%S).log"
}

main "$@"
