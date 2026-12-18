#!/usr/bin/env bash
# =============================================================================
# run_ifeval_night.sh – IFEval-Nachtlauf: alle Modelle nacheinander, ein Profil
# =============================================================================
#
# Workflow:
#   1. Lädt .env und die gemeinsamen Sampling-Profile (lib_profiles.sh)
#   2. Für jedes Modell (Standard: loyal bonsai bonsai25 qwen):
#        a) startet llama-server über start_server.sh im Hintergrund
#        b) wartet, bis /health "ok" meldet (max. 5 Minuten)
#        c) startet lm-eval IFEval auf der festen Teilmenge (--samples)
#           mit den Sampling-Werten des Profils
#        d) stoppt den Server sauber und wartet, bis der VRAM frei ist
#      Antworten werden laufend in einem Cache (SQLite) gesichert:
#      results/raw/ifeval/cache/<Profil>_<Modell>*  – nach einem Abbruch
#      setzt ein Neustart mit gleichem Befehl dort fort, wo er aufgehört hat.
#   3. Ein Fehler bei einem Modell bricht nicht die ganze Nacht ab –
#      das nächste Modell läuft trotzdem; Zusammenfassung am Ende.
#   4. Bei Strg+C wird ein laufender Server mit beendet.
#
# Funktionen:
#   log()            – Zeitgestempelte Ausgabe (Konsole + Nachtlog)
#   wait_for_server()– pollt /health bis ok oder Timeout
#   stop_server()    – beendet Server-Prozessgruppe, wartet auf freien Port
#   run_model()      – Server starten, IFEval laufen lassen, Server stoppen
#   main()           – Argumente prüfen, Modelle abarbeiten, Zusammenfassung
#
# Abhängigkeiten:
#   - scripts/start_server.sh, scripts/lib_profiles.sh, .env
#   - ~/venvs/loyal6b mit lm_eval[api,ifeval]==0.4.13
#   - Teilmenge: results/ifeval_subset_200.json (make_ifeval_subset.py)
#   - curl, setsid
#
# Start / Test:
#   cd /mnt/c/Users/tsinn/VSCode/Repos/loyal_6b
#   bash scripts/run_ifeval_night.sh A                 # alle 3 Modelle, Profil A
#   bash scripts/run_ifeval_night.sh B loyal           # nur Loyal, Profil B
#   LIMIT=2 bash scripts/run_ifeval_night.sh A qwen    # Kurztest mit 2 Prompts
#   Ergebnisse: results/raw/ifeval/<Profil>/<Modell>/
# =============================================================================
set -uo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

LM_EVAL="${LM_EVAL:-$HOME/venvs/loyal6b/bin/lm_eval}"
SUBSET_FILE="${SUBSET_FILE:-results/ifeval_subset_200.json}"
MAX_GEN_TOKS="${MAX_GEN_TOKS:-16384}"
SEED="${SEED:-1234}"
LIMIT="${LIMIT:-}"          # nur für Kurztests: erste N Prompts statt Teilmenge
SERVER_PGID=""

# --- .env + Profile laden ---------------------------------------------------
set -a
# shellcheck disable=SC1090
source <(sed 's/\r$//' "$REPO_DIR/.env")
set +a
# shellcheck source=lib_profiles.sh
source "$REPO_DIR/scripts/lib_profiles.sh"

BASE="http://${SERVER_HOST}:${SERVER_PORT}"

log() {
    local msg="[$(date '+%Y-%m-%d %H:%M:%S')] $*"
    echo "$msg"
    [[ -n "${NIGHT_LOG:-}" ]] && echo "$msg" >> "$NIGHT_LOG"
}

wait_for_server() {
    local i
    for i in $(seq 1 150); do          # 150 × 2 s = 5 Minuten
        if curl -sf "$BASE/health" >/dev/null 2>&1; then
            return 0
        fi
        sleep 2
    done
    return 1
}

stop_server() {
    if [[ -n "$SERVER_PGID" ]]; then
        kill -TERM -- "-$SERVER_PGID" 2>/dev/null || true
        local i
        for i in $(seq 1 30); do
            curl -s "$BASE/health" >/dev/null 2>&1 || break
            sleep 1
        done
        sleep 3                          # VRAM-Freigabe abwarten
        SERVER_PGID=""
    fi
}

trap 'log "Abbruch – stoppe Server"; stop_server; exit 130' INT TERM

run_model() {
    local model="$1" profile="$2"
    select_profile "$model" "$profile" || return 1

    local out_dir="results/raw/ifeval/${profile}/${model}"
    mkdir -p "$out_dir" "results/raw/ifeval/cache"

    log "=== $model | Profil $profile: Server startet ==="
    setsid bash scripts/start_server.sh "$model" "$profile" >/dev/null 2>&1 &
    SERVER_PGID=$!

    if ! wait_for_server; then
        log "FEHLER: Server für $model nicht bereit (Timeout)"
        stop_server
        return 1
    fi
    log "Server bereit. IFEval startet."

    local gen="do_sample=True,temperature=${S_TEMP},top_p=${S_TOP_P},top_k=${S_TOP_K},min_p=${S_MIN_P},presence_penalty=${S_PRESENCE},max_gen_toks=${MAX_GEN_TOKS}"
    local margs="model=${model},base_url=${BASE}/v1/chat/completions,num_concurrent=1,max_retries=3,tokenized_requests=False,timeout=1800"
    # --samples erwartet laut `lm_eval run --help` einen JSON-Text -> Dateiinhalt übergeben
    local select_args=(--samples "$(tr -d '\r\n' < "$SUBSET_FILE")")
    [[ -n "$LIMIT" ]] && select_args=(--limit "$LIMIT")

    log "gen_kwargs: $gen"
    "$LM_EVAL" --model local-chat-completions \
        --model_args "$margs" \
        --tasks ifeval --apply_chat_template \
        "${select_args[@]}" \
        --gen_kwargs "$gen" \
        --seed "$SEED" \
        --use_cache "results/raw/ifeval/cache/${profile}_${model}" \
        --output_path "$out_dir" --log_samples \
        2>&1 | tee "$out_dir/lm_eval_$(date +%Y%m%d_%H%M%S).log"
    local rc=${PIPESTATUS[0]}

    stop_server
    log "=== $model | Profil $profile: fertig (Exit-Code $rc) ==="
    return "$rc"
}

main() {
    local profile="${1:-}"
    [[ "$profile" == "A" || "$profile" == "B" ]] || {
        echo "Aufruf: bash scripts/run_ifeval_night.sh <A|B> [modell ...]"; exit 1; }
    shift
    local models=("$@")
    [[ ${#models[@]} -eq 0 ]] && models=(loyal bonsai bonsai25 qwen)

    if [[ -z "$LIMIT" && ! -f "$SUBSET_FILE" ]]; then
        echo "FEHLER: $SUBSET_FILE fehlt – erst make_ifeval_subset.py ausführen"; exit 1
    fi
    if curl -sf "$BASE/health" >/dev/null 2>&1; then
        echo "FEHLER: Auf $BASE läuft schon ein Server – bitte erst stoppen"; exit 1
    fi

    mkdir -p results/raw/ifeval
    NIGHT_LOG="results/raw/ifeval/night_${profile}_$(date +%Y%m%d_%H%M%S).log"
    log "Nachtlauf Profil $profile | Modelle: ${models[*]} | Teilmenge: ${LIMIT:+LIMIT=$LIMIT}${LIMIT:-$SUBSET_FILE}"

    local summary=() m
    for m in "${models[@]}"; do
        if run_model "$m" "$profile"; then
            summary+=("$m: OK")
        else
            summary+=("$m: FEHLER")
        fi
    done

    log "===== Zusammenfassung Profil $profile ====="
    for m in "${summary[@]}"; do log "  $m"; done
}

main "$@"
