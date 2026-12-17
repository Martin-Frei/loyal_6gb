"""
make_ifeval_subset.py – erzeugt eine feste, reproduzierbare IFEval-Teilmenge.

Workflow:
    1. Zieht mit festem Seed N zufällige Prompt-Indizes aus allen IFEval-Prompts
       (Standard: 200 aus 541, Seed 1234), ohne Zurücklegen.
    2. Sortiert die Indizes aufsteigend (nur für Lesbarkeit, ändert nichts am Ergebnis).
    3. Schreibt sie im Format, das lm-eval über `--samples` erwartet:
           {"ifeval": [3, 17, 42, ...]}
    4. Gibt eine kurze Zusammenfassung aus (Anzahl, Seed, erste Indizes, Prüfsumme).

    Dieselbe Datei wird für ALLE Modelle und BEIDE Sampling-Profile verwendet,
    damit der Vergleich Prompt für Prompt erfolgt.

Funktionen:
    draw_indices(total, n, seed) -> list[int]
        Zieht n sortierte, eindeutige Indizes aus range(total).
    build_payload(indices, task) -> dict
        Baut das lm-eval-Format {task: indices}.
    fingerprint(indices) -> str
        Kurze SHA-256-Prüfsumme der Indexliste (für die Doku).
    main() -> None
        Liest Argumente, erzeugt die Datei, gibt die Zusammenfassung aus.

Abhängigkeiten:
    Nur Python-Standardbibliothek (argparse, hashlib, json, pathlib, random).

Start / Test:
    # Teilmenge erzeugen (Standard: 200 aus 541, Seed 1234):
    ~/venvs/loyal6b/bin/python scripts/make_ifeval_subset.py

    # Andere Größe:
    ~/venvs/loyal6b/bin/python scripts/make_ifeval_subset.py --n 100 \
        --out results/ifeval_subset_100.json

    # Selbsttest (prüft Reproduzierbarkeit und Format):
    ~/venvs/loyal6b/bin/python scripts/make_ifeval_subset.py --selftest
"""

from __future__ import annotations

import argparse
import hashlib
import json
import random
from pathlib import Path

IFEVAL_TOTAL = 541  # Anzahl Prompts im IFEval-Datensatz (lm-eval: "541/541")


def draw_indices(total: int, n: int, seed: int) -> list[int]:
    """Zieht n eindeutige Indizes aus range(total), reproduzierbar per Seed."""
    if not 0 < n <= total:
        raise ValueError(f"n muss zwischen 1 und {total} liegen, ist {n}")
    rng = random.Random(seed)
    return sorted(rng.sample(range(total), n))


def build_payload(indices: list[int], task: str = "ifeval") -> dict:
    """Baut das Format für lm-eval --samples."""
    return {task: indices}


def fingerprint(indices: list[int]) -> str:
    """Kurze Prüfsumme der Indexliste, um die Teilmenge eindeutig zu dokumentieren."""
    raw = ",".join(map(str, indices)).encode()
    return hashlib.sha256(raw).hexdigest()[:12]


def _selftest() -> None:
    a = draw_indices(IFEVAL_TOTAL, 200, 1234)
    b = draw_indices(IFEVAL_TOTAL, 200, 1234)
    c = draw_indices(IFEVAL_TOTAL, 200, 4321)
    assert a == b, "gleicher Seed muss gleiche Auswahl liefern"
    assert a != c, "anderer Seed sollte andere Auswahl liefern"
    assert len(set(a)) == 200 and a == sorted(a)
    assert 0 <= a[0] and a[-1] < IFEVAL_TOTAL
    assert build_payload(a) == {"ifeval": a}
    print("Selbsttest OK")


def main() -> None:
    parser = argparse.ArgumentParser(description="Feste IFEval-Teilmenge erzeugen")
    parser.add_argument("--n", type=int, default=200, help="Anzahl Prompts (Standard 200)")
    parser.add_argument("--seed", type=int, default=1234, help="Zufalls-Seed (Standard 1234)")
    parser.add_argument("--total", type=int, default=IFEVAL_TOTAL, help="Prompts im Datensatz")
    parser.add_argument("--out", default="results/ifeval_subset_200.json", help="Zieldatei")
    parser.add_argument("--selftest", action="store_true", help="nur Selbsttest ausführen")
    args = parser.parse_args()

    if args.selftest:
        _selftest()
        return

    indices = draw_indices(args.total, args.n, args.seed)
    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(build_payload(indices)) + "\n", encoding="utf-8")

    print(f"Teilmenge: {len(indices)} von {args.total} Prompts, Seed {args.seed}")
    print(f"Erste Indizes: {indices[:10]} ...")
    print(f"Prüfsumme: {fingerprint(indices)}")
    print(f"Gespeichert: {out}")


if __name__ == "__main__":
    main()
