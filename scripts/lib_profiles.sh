#!/usr/bin/env bash
# =============================================================================
# lib_profiles.sh – gemeinsame Sampling-Profile (wird per `source` eingebunden)
# =============================================================================
#
# Workflow:
#   Setzt S_TEMP, S_TOP_P, S_TOP_K, S_MIN_P, S_PRESENCE für Modell + Profil.
#   Einzige Quelle der Wahrheit für Sampling – genutzt von start_server.sh
#   und run_ifeval_night.sh.
#
# Funktionen:
#   select_profile <modell> <A|B>
#       A = gleiche Bedingungen für alle (Loyal-Empfehlung, Werte aus .env)
#       B = Hersteller-Empfehlung pro Modell (Thinking Mode, laut Model Cards)
#
# Abhängigkeiten:
#   .env muss vorher geladen sein (TEMP, TOP_P, TOP_K, MIN_P, PRESENCE_PENALTY)
#
# Start / Test:
#   source scripts/lib_profiles.sh; TEMP=1.0 TOP_P=0.95 TOP_K=20 MIN_P=0 \
#     PRESENCE_PENALTY=1.5 select_profile bonsai B; echo "$S_MIN_P $S_PRESENCE"
#   -> 0.05 0.0
# =============================================================================

select_profile() {
    local model="$1" profile="$2"
    case "$profile" in
        A)  S_TEMP="$TEMP"; S_TOP_P="$TOP_P"; S_TOP_K="$TOP_K"
            S_MIN_P="$MIN_P"; S_PRESENCE="$PRESENCE_PENALTY" ;;
        B)  S_TEMP=1.0; S_TOP_P=0.95; S_TOP_K=20
            case "$model" in
                loyal)  S_MIN_P=0;    S_PRESENCE=1.5 ;;
                bonsai) S_MIN_P=0.05; S_PRESENCE=0.0 ;;   # Bonsai 2 Model Card
                bonsai25) S_MIN_P=0;  S_PRESENCE=0.0 ;;   # Bonsai 2.5 Model Card
                qwen)   S_MIN_P=0;    S_PRESENCE=0.0 ;;
                *) echo "Unbekanntes Modell: $model" >&2; return 1 ;;
            esac ;;
        *) echo "Unbekanntes Profil: $profile (A oder B)" >&2; return 1 ;;
    esac
}
