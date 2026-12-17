#!/usr/bin/env bash
# =============================================================================
# start_server.sh – startet llama-server für ein Modell mit Sampling-Profil
# =============================================================================
#
# Workflow:
#   1. Liest Pfade und Settings aus der .env im Repo-Wurzelverzeichnis
#      (CRLF-tolerant, falls die .env unter Windows gespeichert wurde)
#   2. Wählt anhand des Modellnamens Build (patched/stock) und GGUF-Datei
#   3. Wählt anhand des Profils die Sampling-Werte
#        A = gleiche Bedingungen für alle (Loyal-Empfehlung, Werte aus .env)
#        B = Hersteller-Empfehlung des jeweiligen Modells
#   4. Startet llama-server im Vordergrund, Log nach results/raw/
#
# Funktionen:
#   usage()        – Hilfe ausgeben und beenden
#   load_env()     – .env einlesen
#   select_model() – Build-Verzeichnis und Modelldatei setzen
#   select_profile() – Sampling-Werte setzen
#   main()         – Ablauf steuern, Server starten
#
# Abhängigkeiten:
#   - gebaute llama.cpp-Versionen: ~/llama.cpp (patched), ~/llama.cpp-stock
#   - .env im Repo (Vorlage: .env.example)
#   - bash, sed, tee
#
# Start / Test:
#   bash scripts/start_server.sh loyal A
#   bash scripts/start_server.sh bonsai B
#   bash scripts/start_server.sh qwen A
#   Test im zweiten Fenster:  curl -s http://127.0.0.1:8080/v1/models
#   Stoppen: Strg+C
# =============================================================================
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

usage() {
    echo "Aufruf: bash scripts/start_server.sh <loyal|bonsai|qwen> <A|B>"
    echo "  A = gleiches Sampling für alle, B = Hersteller-Empfehlung"
    exit 1
}

load_env() {
    local env_file="$REPO_DIR/.env"
    if [[ ! -f "$env_file" ]]; then
        echo "FEHLER: $env_file nicht gefunden (Vorlage: .env.example)" >&2
        exit 1
    fi
    set -a
    # shellcheck disable=SC1090
    source <(sed 's/\r$//' "$env_file")
    set +a
}

select_model() {
    local model="$1"
    local stock_dir="${LLAMA_CPP_STOCK_DIR:-$HOME/llama.cpp-stock}"
    case "$model" in
        loyal)  BUILD_DIR="$LLAMA_CPP_DIR"; MODEL_FILE="$LOYAL_GGUF";    BUILD_TAG="patched" ;;
        bonsai) BUILD_DIR="$stock_dir";     MODEL_FILE="$BONSAI_GGUF";   BUILD_TAG="stock" ;;
        qwen)   BUILD_DIR="$stock_dir";     MODEL_FILE="$QWEN_IQ2_GGUF"; BUILD_TAG="stock" ;;
        *) usage ;;
    esac
    if [[ ! -f "$MODEL_FILE" ]]; then
        echo "FEHLER: Modelldatei fehlt: $MODEL_FILE" >&2
        exit 1
    fi
}

select_profile() {
    local model="$1" profile="$2"
    case "$profile" in
        A)  # gleiche Bedingungen: Werte aus .env (Loyal-Empfehlung)
            S_TEMP="$TEMP"; S_TOP_P="$TOP_P"; S_TOP_K="$TOP_K"
            S_MIN_P="$MIN_P"; S_PRESENCE="$PRESENCE_PENALTY" ;;
        B)  # Hersteller-Empfehlung (Thinking Mode), Quellen: Model Cards
            S_TEMP=1.0; S_TOP_P=0.95; S_TOP_K=20
            case "$model" in
                loyal)  S_MIN_P=0;    S_PRESENCE=1.5 ;;
                bonsai) S_MIN_P=0.05; S_PRESENCE=0.0 ;;
                qwen)   S_MIN_P=0;    S_PRESENCE=0.0 ;;
            esac ;;
        *) usage ;;
    esac
}

main() {
    [[ $# -eq 2 ]] || usage
    local model="$1" profile="$2"

    load_env
    select_model "$model"
    select_profile "$model" "$profile"

    local log_dir="$REPO_DIR/results/raw"
    mkdir -p "$log_dir"
    local log_file="$log_dir/server_${model}_${profile}_$(date +%Y%m%d_%H%M%S).log"

    echo "=== llama-server: $model | Profil $profile | Build $BUILD_TAG ==="
    echo "Modell:   $MODEL_FILE"
    echo "Sampling: temp=$S_TEMP top_p=$S_TOP_P top_k=$S_TOP_K min_p=$S_MIN_P presence=$S_PRESENCE"
    echo "Log:      $log_file"
    echo

    "$BUILD_DIR/build/bin/llama-server" \
        --model "$MODEL_FILE" \
        --alias "$model" \
        --ctx-size "$CTX_SIZE" \
        --gpu-layers "$GPU_LAYERS" \
        --parallel 1 \
        --flash-attn on \
        --jinja \
        --reasoning-format deepseek \
        --temp "$S_TEMP" --top-p "$S_TOP_P" --top-k "$S_TOP_K" \
        --min-p "$S_MIN_P" --presence-penalty "$S_PRESENCE" \
        --host "$SERVER_HOST" --port "$SERVER_PORT" \
        2>&1 | tee "$log_file"
}

main "$@"
