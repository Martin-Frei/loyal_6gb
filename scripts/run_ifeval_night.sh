#!/usr/bin/env bash
# =============================================================================
# run_ifeval_night.sh – IFEval-Nachtlauf: Modelle nacheinander, ein Profil,
#                       in Blöcken (fortsetzbar nach Abbruch)
# =============================================================================
#
# Workflow:
#   1. Lädt .env und die gemeinsamen Sampling-Profile (lib_profiles.sh)
#   2. Teilt die feste Teilmenge in Blöcke (CHUNK_SIZE, Standard 25 → 8 Blöcke)
#   3. Für jedes Modell (Standard: loyal bonsai bonsai25 qwen):
#        a) prüft, welche Blöcke schon fertig sind (results_*.json vorhanden)
#           → sind alle fertig, wird das Modell übersprungen
#        b) startet llama-server über start_server.sh im Hintergrund
#        c) wartet, bis /health "ok" meldet (max. 5 Minuten)
#        d) lässt lm-eval jeden offenen Block einzeln laufen
#           → Ergebnis je Block unter .../<Profil>/<Modell>/chunk_NN/
#        e) stoppt den Server sauber und wartet, bis der VRAM frei ist
#   4. Abbruch (Strg+C, Absturz, Neustart des PCs): denselben Befehl erneut
#      starten – fertige Blöcke werden übersprungen, verloren geht höchstens
#      der gerade laufende Block.
#   5. Ein Fehler bei einem Modell bricht nicht die ganze Nacht ab.
#   Gesamtergebnis über alle Blöcke: scripts/analyze_ifeval.py
#
# Funktionen:
#   log()              – Zeitgestempelte Ausgabe (Konsole + Nachtlog)
#   make_chunks()      – Teilmenge in Blöcke (JSON-Texte) zerlegen
#   chunk_done()       – prüft, ob ein Block schon ein Ergebnis hat
#   wait_for_server()  – pollt /health bis ok oder Timeout
#   stop_server()      – beendet Server-Prozessgruppe, wartet auf freien Port
#   run_chunk()        – ein lm-eval-Aufruf für einen Block
#   run_model()        – offene Blöcke eines Modells abarbeiten
#   main()             – Argumente prüfen, Modelle abarbeiten, Zusammenfassung
#
# Abhängigkeiten:
#   - scripts/start_server.sh, scripts/lib_profiles.sh, .env
#   - ~/venvs/loyal6b mit lm_eval[api,ifeval]==0.4.13 (Python auch für Blöcke)
#   - Teilmenge: results/ifeval_subset_200.json (make_ifeval_subset.py)
#   - curl, setsid
#
# Start / Test:
#   cd /mnt/c/Users/tsinn/VSCode/Repos/loyal_6b
#   bash scripts/run_ifeval_night.sh B bonsai bonsai25 qwen   # Lauf B
#   bash scripts/run_ifeval_night.sh A bonsai25               # ein Modell
#   CHUNK_SIZE=1 SUBSET_FILE=results/raw/ifeval_test2.json \
#     bash scripts/run_ifeval_night.sh A bonsai               # Kurztest, 2 Blöcke
#   Ergebnisse: results/raw/ifeval/<Profil>/<Modell>/chunk_NN/
#   (Tests mit anderer SUBSET_FILE: results/raw/ifeval_test/...)
# =============================================================================
set -uo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

LM_EVAL="${LM_EVAL:-$HOME/venvs/loyal6b/bin/lm_eval}"
PY="${PY:-$HOME/venvs/loyal6b/bin/python}"
[[ -x "$PY" ]] || PY=python3
SUBSET_FILE="${SUBSET_FILE:-results/ifeval_subset_200.json}"
CHUNK_SIZE="${CHUNK_SIZE:-25}"
MAX_GEN_TOKS="${MAX_GEN_TOKS:-16384}"
SEED="${SEED:-1234}"
SERVER_PGID=""

OUT_ROOT="results/raw/ifeval"
[[ "$SUBSET_FILE" != "results/ifeval_subset_200.json" ]] && OUT_ROOT="results/raw/ifeval_test"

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

make_chunks() {
    "$PY" - "$SUBSET_FILE" "$CHUNK_SIZE" <<'PYEOF'
import json, sys
ids = json.load(open(sys.argv[1], encoding="utf-8"))["ifeval"]
n = int(sys.argv[2])
for i in range(0, len(ids), n):
    print(json.dumps({"ifeval": ids[i:i + n]}))
PYEOF
}

chunk_done() {
    compgen -G "$1/*/results_*.json" >/dev/null
}

wait_for_server() {
    local i
    for i in $(seq 1 150); do          # 150 × 2 s = 5 Minuten
        curl -sf "$BASE/health" >/dev/null 2>&1 && return 0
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

run_chunk() {
    local model="$1" chunk_json="$2" chunk_dir="$3"
    local gen="do_sample=True,temperature=${S_TEMP},top_p=${S_TOP_P},top_k=${S_TOP_K},min_p=${S_MIN_P},presence_penalty=${S_PRESENCE},max_gen_toks=${MAX_GEN_TOKS}"
    local margs="model=${model},base_url=${BASE}/v1/chat/completions,num_concurrent=1,max_retries=3,tokenized_requests=False,timeout=1800"
    mkdir -p "$chunk_dir"
    "$LM_EVAL" run --model local-chat-completions \
        --model_args "$margs" \
        --tasks ifeval --apply_chat_template \
        --samples "$chunk_json" \
        --gen_kwargs "$gen" \
        --seed "$SEED" \
        --output_path "$chunk_dir" --log_samples \
        2>&1 | tee "$chunk_dir/lm_eval_$(date +%Y%m%d_%H%M%S).log"
    return "${PIPESTATUS[0]}"
}

run_model() {
    local model="$1" profile="$2"
    select_profile "$model" "$profile" || return 1

    local out_dir="${OUT_ROOT}/${profile}/${model}"
    mkdir -p "$out_dir"

    local chunks=() pending=() i
    mapfile -t chunks < <(make_chunks)
    for i in "${!chunks[@]}"; do
        chunk_done "$(printf '%s/chunk_%02d' "$out_dir" $((i + 1)))" || pending+=("$i")
    done
    log "=== $model | Profil $profile: ${#chunks[@]} Blöcke à $CHUNK_SIZE, offen: ${#pending[@]} ==="
    if [[ ${#pending[@]} -eq 0 ]]; then
        log "Alle Blöcke fertig – übersprungen."
        return 0
    fi

    setsid bash scripts/start_server.sh "$model" "$profile" >/dev/null 2>&1 &
    SERVER_PGID=$!
    if ! wait_for_server; then
        log "FEHLER: Server für $model nicht bereit (Timeout)"
        stop_server
        return 1
    fi
    log "Server bereit. gen: temp=$S_TEMP top_p=$S_TOP_P top_k=$S_TOP_K min_p=$S_MIN_P presence=$S_PRESENCE max=$MAX_GEN_TOKS"

    local rc=0 idx dir
    for idx in "${pending[@]}"; do
        dir="$(printf '%s/chunk_%02d' "$out_dir" $((idx + 1)))"
        log "--- $model | Block $((idx + 1))/${#chunks[@]} startet ---"
        if run_chunk "$model" "${chunks[$idx]}" "$dir" && chunk_done "$dir"; then
            log "--- $model | Block $((idx + 1))/${#chunks[@]} fertig ---"
        else
            log "FEHLER: $model | Block $((idx + 1)) ohne Ergebnis"
            rc=1
        fi
    done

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

    [[ -f "$SUBSET_FILE" ]] || {
        echo "FEHLER: $SUBSET_FILE fehlt – erst make_ifeval_subset.py ausführen"; exit 1; }
    if curl -sf "$BASE/health" >/dev/null 2>&1; then
        echo "FEHLER: Auf $BASE läuft schon ein Server – bitte erst stoppen"; exit 1
    fi

    mkdir -p "$OUT_ROOT"
    NIGHT_LOG="${OUT_ROOT}/night_${profile}_$(date +%Y%m%d_%H%M%S).log"
    log "Nachtlauf Profil $profile | Modelle: ${models[*]} | Teilmenge: $SUBSET_FILE | Blockgröße $CHUNK_SIZE"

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
    log "Gesamtauswertung: ~/venvs/loyal6b/bin/python scripts/analyze_ifeval.py"
}

main "$@"
