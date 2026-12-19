"""
analyze_ifeval.py – Gesamtauswertung aller IFEval-Läufe aus den Einzelantworten.

Workflow:
    1. Sucht unter results/raw/ifeval/<Profil>/<Lauf>/ rekursiv alle
       samples_ifeval_*.jsonl (lm-eval --log_samples). Ein "Lauf" ist ein
       Unterordner, z. B. A/loyal, A/qwen-openrouter, B/bonsai.
    2. Führt alle Dateien eines Laufs zusammen (auch Blöcke/Chunks aus
       fortgesetzten Läufen). Gibt es eine doc_id mehrfach, gewinnt die neueste
       Datei (Zeitstempel im Dateinamen bzw. Änderungszeit).
    3. Berechnet je Lauf: prompt/inst-level strict/loose, Standardfehler wie
       lm-eval (Stichproben-Std mit ddof=1 / sqrt(n)), Anzahl leerer Antworten,
       Abdeckung der festen Teilmenge.
    4. Vergleicht je Profil alle Läufe paarweise auf denselben Prompts
       (gepaarter exakter McNemar-Test auf prompt_level_strict_acc).
    5. Schreibt results/ifeval_auswertung.md und results/ifeval_summary.csv
       und gibt die Tabellen aus.

Funktionen:
    find_runs(root) -> dict[(profil, lauf), list[Path]]
    load_run(files) -> dict[int, dict]            # doc_id -> Sample
    is_empty(sample) -> bool
    summarize(samples) -> dict                     # Metriken eines Laufs
    mean_se(values) -> tuple[float, float]
    mcnemar_exact(b, c) -> float                   # zweiseitiger p-Wert
    paired(a, b) -> dict                           # Vergleich zweier Läufe
    write_reports(rows, pairs, subset, out_dir) -> None
    main() -> None

Abhängigkeiten:
    Nur Python-Standardbibliothek (argparse, csv, glob, json, math, pathlib, re).

Start / Test:
    ~/venvs/loyal6b/bin/python scripts/analyze_ifeval.py
    ~/venvs/loyal6b/bin/python scripts/analyze_ifeval.py --root results/raw/ifeval \
        --subset results/ifeval_subset_200.json --out results
    ~/venvs/loyal6b/bin/python scripts/analyze_ifeval.py --selftest
"""

from __future__ import annotations

import argparse
import csv
import json
import math
import re
from itertools import combinations
from pathlib import Path

PLACEHOLDER = "NONE_ANSWER_PLACEHOLDER"
# Läufe, die mit identischen Einstellungen in einem anderen Profil schon vorliegen.
# Loyal: Herstellerempfehlung (Profil B) == Profil A → B/loyal übernimmt A/loyal.
PROFILE_ALIASES = {("B", "loyal"): ("A", "loyal")}
METRICS = (
    "prompt_level_strict_acc",
    "prompt_level_loose_acc",
    "inst_level_strict_acc",
    "inst_level_loose_acc",
)


# --------------------------------------------------------------------------- #
# Einlesen
# --------------------------------------------------------------------------- #
def _sort_key(path: Path) -> tuple:
    m = re.search(r"(\d{4}-\d{2}-\d{2}T\d{2}-\d{2}-\d{2}(?:\.\d+)?)", path.name)
    return (m.group(1) if m else "", path.stat().st_mtime, str(path))


def find_runs(root: Path) -> dict[tuple[str, str], list[Path]]:
    """Findet Läufe als <root>/<Profil>/<Lauf>/**/samples_ifeval_*.jsonl."""
    runs: dict[tuple[str, str], list[Path]] = {}
    for profile_dir in sorted(p for p in root.iterdir() if p.is_dir()):
        if profile_dir.name == "cache":
            continue
        for run_dir in sorted(p for p in profile_dir.iterdir() if p.is_dir()):
            files = sorted(run_dir.rglob("samples_ifeval_*.jsonl"), key=_sort_key)
            if files:
                runs[(profile_dir.name, run_dir.name)] = files
    return runs


def load_run(files: list[Path]) -> dict[int, dict]:
    """Führt Samples zusammen; spätere Dateien überschreiben frühere."""
    merged: dict[int, dict] = {}
    for f in files:
        with f.open(encoding="utf-8") as fh:
            for line in fh:
                line = line.strip()
                if line:
                    s = json.loads(line)
                    merged[int(s["doc_id"])] = s
    return merged


def _response(sample: dict) -> str:
    fr = sample.get("filtered_resps") or [""]
    first = fr[0] if isinstance(fr, list) and fr else fr
    if isinstance(first, list):
        first = first[0] if first else ""
    return "" if first is None else str(first)


def is_empty(sample: dict) -> bool:
    r = _response(sample)
    return not r.strip() or PLACEHOLDER in r


# --------------------------------------------------------------------------- #
# Statistik
# --------------------------------------------------------------------------- #
def mean_se(values: list[float]) -> tuple[float, float]:
    n = len(values)
    if n == 0:
        return float("nan"), float("nan")
    m = sum(values) / n
    if n < 2:
        return m, float("nan")
    var = sum((v - m) ** 2 for v in values) / (n - 1)
    return m, math.sqrt(var / n)


def summarize(samples: dict[int, dict]) -> dict:
    out: dict = {"n": len(samples)}
    for metric in METRICS:
        vals: list[float] = []
        for s in samples.values():
            v = s.get(metric)
            if isinstance(v, list):
                vals.extend(float(x) for x in v)
            elif v is not None:
                vals.append(float(v))
        out[metric], out[metric + "_se"] = mean_se(vals)
    empty = sorted(d for d, s in samples.items() if is_empty(s))
    out["empty"] = len(empty)
    out["empty_ids"] = empty
    return out


def mcnemar_exact(b: int, c: int) -> float:
    """Exakter zweiseitiger McNemar-Test (Binomial, p=0.5)."""
    n = b + c
    if n == 0:
        return 1.0
    k = min(b, c)
    tail = sum(math.comb(n, i) for i in range(k + 1)) / 2**n
    return min(1.0, 2 * tail)


def paired(a: dict[int, dict], b: dict[int, dict]) -> dict:
    common = sorted(set(a) & set(b))
    key = "prompt_level_strict_acc"
    only_a = sum(1 for d in common if a[d].get(key) and not b[d].get(key))
    only_b = sum(1 for d in common if b[d].get(key) and not a[d].get(key))
    acc_a = sum(1 for d in common if a[d].get(key)) / len(common) if common else float("nan")
    acc_b = sum(1 for d in common if b[d].get(key)) / len(common) if common else float("nan")
    return {
        "n": len(common),
        "acc_a": acc_a,
        "acc_b": acc_b,
        "only_a": only_a,
        "only_b": only_b,
        "p": mcnemar_exact(only_a, only_b),
    }


# --------------------------------------------------------------------------- #
# Ausgabe
# --------------------------------------------------------------------------- #
def _pct(x: float) -> str:
    return "–" if x != x else f"{100 * x:.1f}"


def write_reports(rows, pairs, subset_ids, out_dir: Path, aliased=None) -> str:
    lines = ["# IFEval-Auswertung (automatisch erzeugt)", ""]
    if aliased:
        lines.append("**Übernommen (identische Einstellungen, kein eigener Lauf):** "
                     + ", ".join(aliased) + " – Loyals Herstellerempfehlung entspricht Profil A.")
        lines.append("")
    lines.append("Metriken in %, ± = Standardfehler (wie lm-eval). "
                 "Leere Antworten zählen als falsch. Erklärung aller Begriffe und des "
                 "McNemar-Tests: [docs/tests_erklaert.md](../docs/tests_erklaert.md)")
    lines.append("")
    lines.append("| Profil | Lauf | n | Abdeckung | prompt strict | prompt loose | "
                 "inst strict | inst loose | leer |")
    lines.append("|---|---|---|---|---|---|---|---|---|")
    for (profile, run), s, cov in rows:
        lines.append(
            f"| {profile} | {run} | {s['n']} | {cov} | "
            f"{_pct(s['prompt_level_strict_acc'])} ± {_pct(s['prompt_level_strict_acc_se'])} | "
            f"{_pct(s['prompt_level_loose_acc'])} ± {_pct(s['prompt_level_loose_acc_se'])} | "
            f"{_pct(s['inst_level_strict_acc'])} | {_pct(s['inst_level_loose_acc'])} | "
            f"{s['empty']} |"
        )
    lines += ["", "## Gepaarte Vergleiche (prompt strict, exakter McNemar)", ""]
    lines.append("Nur A richtig / nur B richtig: Prompts, die genau eines der beiden "
                 "Modelle löst. p < 0,05 → Unterschied statistisch belastbar.")
    lines.append("")
    lines.append("| Profil | A | B | n | A % | B % | nur A | nur B | p-Wert |")
    lines.append("|---|---|---|---|---|---|---|---|---|")
    for profile, ra, rb, p in pairs:
        sig = " **" if p["p"] < 0.05 else ""
        lines.append(
            f"| {profile} | {ra} | {rb} | {p['n']} | {_pct(p['acc_a'])} | {_pct(p['acc_b'])} | "
            f"{p['only_a']} | {p['only_b']} | {p['p']:.4f}{sig} |"
        )
    lines += ["", "## Leere Antworten", ""]
    for (profile, run), s, _ in rows:
        lines.append(f"- {profile}/{run}: {s['empty']} → {s['empty_ids']}")
    text = "\n".join(lines) + "\n"

    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "ifeval_auswertung.md").write_text(text, encoding="utf-8")
    with (out_dir / "ifeval_summary.csv").open("w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["profil", "lauf", "n", "abdeckung", *[x for m in METRICS for x in (m, m + "_se")],
                    "leer", "leer_ids"])
        for (profile, run), s, cov in rows:
            w.writerow([profile, run, s["n"], cov,
                        *[f"{s[x]:.4f}" for m in METRICS for x in (m, m + "_se")],
                        s["empty"], " ".join(map(str, s["empty_ids"]))])
    return text


# --------------------------------------------------------------------------- #
# Selbsttest
# --------------------------------------------------------------------------- #
def _selftest() -> None:
    import tempfile

    assert abs(mcnemar_exact(0, 0) - 1.0) < 1e-12
    assert abs(mcnemar_exact(0, 6) - 0.03125) < 1e-12        # 2 * 1/64
    assert abs(mcnemar_exact(3, 3) - 1.0) < 1e-12
    m, se = mean_se([1, 0, 1, 1])
    assert abs(m - 0.75) < 1e-12 and abs(se - 0.25) < 1e-12

    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp) / "ifeval"
        def write(path: Path, recs):
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text("\n".join(json.dumps(r) for r in recs) + "\n")
        def rec(d, ok, resp="x"):
            return {"doc_id": d, "filtered_resps": [resp],
                    "prompt_level_strict_acc": ok, "prompt_level_loose_acc": ok,
                    "inst_level_strict_acc": [ok, True], "inst_level_loose_acc": [ok, True]}
        # Lauf mit zwei Chunks, doc 2 im zweiten Chunk neu (überschreibt)
        write(root / "A/m1/chunk_01/m1/samples_ifeval_2026-01-01T00-00-00.jsonl",
              [rec(0, True), rec(1, False, ""), rec(2, False)])
        write(root / "A/m1/chunk_02/m1/samples_ifeval_2026-01-02T00-00-00.jsonl",
              [rec(2, True), rec(3, True)])
        write(root / "A/m2/m2/samples_ifeval_2026-01-01T00-00-00.jsonl",
              [rec(0, False), rec(1, False, f"{PLACEHOLDER} = "), rec(2, False), rec(3, True)])
        runs = find_runs(root)
        assert set(runs) == {("A", "m1"), ("A", "m2")}
        s1 = summarize(load_run(runs[("A", "m1")]))
        assert s1["n"] == 4 and abs(s1["prompt_level_strict_acc"] - 0.75) < 1e-12
        assert s1["empty"] == 1 and s1["empty_ids"] == [1]
        s2 = summarize(load_run(runs[("A", "m2")]))
        assert s2["empty"] == 1
        p = paired(load_run(runs[("A", "m1")]), load_run(runs[("A", "m2")]))
        assert p["only_a"] == 2 and p["only_b"] == 0 and p["n"] == 4
    print("Selbsttest OK")


# --------------------------------------------------------------------------- #
def main() -> None:
    ap = argparse.ArgumentParser(description="IFEval-Gesamtauswertung")
    ap.add_argument("--root", default="results/raw/ifeval")
    ap.add_argument("--subset", default="results/ifeval_subset_200.json")
    ap.add_argument("--out", default="results")
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()

    if args.selftest:
        _selftest()
        return

    subset_ids = set(json.loads(Path(args.subset).read_text())["ifeval"])
    runs = find_runs(Path(args.root))
    loaded = {k: load_run(v) for k, v in runs.items()}
    aliased = []
    for target, source in PROFILE_ALIASES.items():
        if target not in loaded and source in loaded and any(p == target[0] for p, _ in loaded):
            loaded[target] = loaded[source]
            aliased.append(f"{target[0]}/{target[1]} = {source[0]}/{source[1]}")
    if aliased:
        print("Hinweis: übernommen wegen identischer Einstellungen: " + ", ".join(aliased))

    rows = []
    for key, samples in loaded.items():
        missing = subset_ids - set(samples)
        extra = set(samples) - subset_ids
        cov = f"{len(subset_ids & set(samples))}/{len(subset_ids)}"
        if extra:
            cov += f" (+{len(extra)} fremd)"
        rows.append((key, summarize(samples), cov))
        if missing:
            print(f"Hinweis: {key[0]}/{key[1]} – {len(missing)} Prompts fehlen noch")

    pairs = []
    profiles = sorted({p for p, _ in loaded})
    for profile in profiles:
        names = sorted(r for p, r in loaded if p == profile)
        for ra, rb in combinations(names, 2):
            pairs.append((profile, ra, rb, paired(loaded[(profile, ra)], loaded[(profile, rb)])))

    print(write_reports(rows, pairs, subset_ids, Path(args.out), aliased))
    print(f"Gespeichert: {Path(args.out) / 'ifeval_auswertung.md'}, "
          f"{Path(args.out) / 'ifeval_summary.csv'}")


if __name__ == "__main__":
    main()
