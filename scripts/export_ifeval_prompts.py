"""
export_ifeval_prompts.py – Prompt-für-Prompt-Übersicht der IFEval-Teilmenge.

Workflow:
    1. Findet alle IFEval-Läufe unter results/raw/ifeval/<Profil>/<Lauf>/
       (gleiche Logik wie analyze_ifeval.py, inkl. Blöcke/Chunks).
    2. Holt Prompt-Text, geprüfte Regeln (instruction_id_list) und Parameter
       (kwargs) aus den gespeicherten Samples.
    3. Trägt je Prompt und Lauf ein: ✔ bestanden, ✘ nicht bestanden,
       ∅ leere Antwort (kein Abschluss), – nicht gelaufen (prompt strict).
    4. Schreibt
         results/ifeval_prompts_overview.md   – lesbar (GitHub), mit
             · Legende und Läufen
             · schwierigsten Prompts
             · Prompts, bei denen sich Loyal von den anderen unterscheidet
             · Gesamttabelle aller Prompts
             · aufklappbaren Volltexten
         results/ifeval_prompts_overview.csv  – maschinenlesbar

Funktionen:
    collect(root) -> (runs, prompts)
        runs: Liste (Profil, Lauf, {doc_id: sample}); prompts: {doc_id: doc}
    status(sample) -> str            # ✔ / ✘ / ∅ / –
    short(text, n) -> str            # einzeilige Kurzform für Tabellen
    rules(doc) -> str                # Regeln ohne Präfix, kommagetrennt
    write_md(runs, prompts, path) -> None
    write_csv(runs, prompts, path) -> None
    main() -> None

Abhängigkeiten:
    Python-Standardbibliothek; scripts/analyze_ifeval.py (find_runs, load_run, is_empty).

Start / Test:
    ~/venvs/loyal6b/bin/python scripts/export_ifeval_prompts.py
    ~/venvs/loyal6b/bin/python scripts/export_ifeval_prompts.py --selftest
"""

from __future__ import annotations

import argparse
import csv
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from analyze_ifeval import find_runs, is_empty, load_run  # noqa: E402

KEY = "prompt_level_strict_acc"
# bevorzugte Spaltenreihenfolge (Referenz zuerst, Loyal hervorgehoben)
ORDER = ["qwen-openrouter", "bonsai", "bonsai25", "loyal", "qwen"]
LABEL = {"qwen-openrouter": "Original", "bonsai": "Bonsai2", "bonsai25": "Bonsai2.5",
         "loyal": "Loyal", "qwen": "IQ2_XXS"}


def collect(root: Path):
    runs = []
    prompts: dict[int, dict] = {}
    found = find_runs(root)
    def sort_key(k):
        profile, run = k
        return (profile, ORDER.index(run) if run in ORDER else 99, run)
    for key in sorted(found, key=sort_key):
        samples = load_run(found[key])
        runs.append((key[0], key[1], samples))
        for d, s in samples.items():
            if "doc" in s and d not in prompts:
                prompts[d] = s["doc"]
    return runs, prompts


def status(sample: dict | None) -> str:
    if sample is None:
        return "–"
    if is_empty(sample):
        return "∅"
    return "✔" if sample.get(KEY) else "✘"


def short(text: str, n: int = 90) -> str:
    t = " ".join(str(text).split()).replace("|", "\\|")
    return t if len(t) <= n else t[: n - 1] + "…"


def rules(doc: dict) -> str:
    ids = doc.get("instruction_id_list") or []
    return ", ".join(i.split(":", 1)[-1] for i in ids)


def _col(profile: str, run: str) -> str:
    return f"{profile}·{LABEL.get(run, run)}"


def write_md(runs, prompts, path: Path) -> None:
    ids = sorted(prompts)
    cols = [(_col(p, r), s) for p, r, s in runs]
    L = ["# IFEval-Teilmenge – Übersicht je Prompt (automatisch erzeugt)", ""]
    L.append(f"{len(ids)} Prompts (Teilmenge Seed 1234). Bewertet: prompt-level strict – "
             "alle Regeln eines Prompts müssen exakt erfüllt sein.")
    L.append("")
    L.append("Was IFEval prüft und wie die Wertungen funktionieren: "
             "[docs/tests_erklaert.md](../docs/tests_erklaert.md)")
    L.append("")
    L.append("**Legende:** ✔ bestanden · ✘ nicht bestanden · ∅ leere Antwort "
             "(kein Abschluss in 16.384 Tokens) · – nicht gelaufen")
    L.append("")
    L.append("**Spalten:** " + " · ".join(
        f"`{c}`" for c, _ in cols) + " (A = gleiches Sampling, B = Hersteller-Sampling)")
    L.append("")

    # Schwierigste Prompts
    def fails(d):
        st = [status(s.get(d)) for _, s in cols]
        return sum(x in "✘∅" for x in st), sum(x != "–" for x in st)
    hard = sorted(ids, key=lambda d: (-fails(d)[0], d))
    hard = [d for d in hard if fails(d)[1] and fails(d)[0] / fails(d)[1] >= 0.5]
    L += ["## Schwierigste Prompts", "",
          "Mindestens die Hälfte der Läufe hat den Prompt nicht bestanden.", ""]
    L += ["| # | Regeln | " + " | ".join(c for c, _ in cols) + " | Prompt (gekürzt) |",
          "|---|---|" + "---|" * len(cols) + "---|"]
    for d in hard:
        L.append(f"| [{d}](#p{d}) | {short(rules(prompts[d]), 60)} | "
                 + " | ".join(status(s.get(d)) for _, s in cols)
                 + f" | {short(prompts[d].get('prompt', ''), 70)} |")
    if not hard:
        L.append("| – | – | " + " | ".join("" for _ in cols) + " | – |")
    L.append("")

    # Loyal-Unterschiede (Profil A)
    a = {r: s for p, r, s in runs if p == "A"}
    if "loyal" in a:
        others = [r for r in ORDER if r in a and r != "loyal"]
        L += ["## Wo sich Loyal unterscheidet (Profil A)", "",
              "Prompts, die Loyal anders löst als die Mehrheit der übrigen Läufe in Profil A.", ""]
        L += ["| # | Loyal | " + " | ".join(LABEL.get(r, r) for r in others) + " | Regeln | Prompt (gekürzt) |",
              "|---|---|" + "---|" * len(others) + "---|---|"]
        n = 0
        for d in ids:
            ly = status(a["loyal"].get(d))
            ot = [status(a[r].get(d)) for r in others]
            ok_other = sum(x == "✔" for x in ot)
            if ly != "–" and ((ly == "✔") != (ok_other > len(ot) / 2)):
                n += 1
                L.append(f"| [{d}](#p{d}) | {ly} | " + " | ".join(ot)
                         + f" | {short(rules(prompts[d]), 50)} | {short(prompts[d].get('prompt', ''), 60)} |")
        L += ["", f"{n} Prompts.", ""]

    # Gesamttabelle
    L += ["## Alle Prompts", ""]
    L += ["| # | Regeln | " + " | ".join(c for c, _ in cols) + " |",
          "|---|---|" + "---|" * len(cols)]
    for d in ids:
        L.append(f"| [{d}](#p{d}) | {short(rules(prompts[d]), 70)} | "
                 + " | ".join(status(s.get(d)) for _, s in cols) + " |")
    L.append("")

    # Volltexte
    L += ["## Prompt-Texte", ""]
    for d in ids:
        doc = prompts[d]
        kw = [k for k in (doc.get("kwargs") or []) if k and any(v is not None for v in k.values())]
        L.append(f'<a id="p{d}"></a>')
        L.append(f"<details><summary><b>#{d}</b> – {short(rules(doc), 80)}</summary>")
        L.append("")
        L.append("```text")
        L.append(str(doc.get("prompt", "")).replace("```", "ˋˋˋ"))
        L.append("```")
        L.append("")
        L.append(f"Regeln: `{', '.join(doc.get('instruction_id_list') or [])}`")
        if kw:
            clean = [{k: v for k, v in x.items() if v is not None} for x in kw]
            L.append(f"  \nParameter: `{json.dumps(clean, ensure_ascii=False)}`")
        L.append("  \nErgebnis: " + " · ".join(f"{c} {status(s.get(d))}" for c, s in cols))
        L.append("")
        L.append("</details>")
        L.append("")
    path.write_text("\n".join(L) + "\n", encoding="utf-8")


def write_csv(runs, prompts, path: Path) -> None:
    with path.open("w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["doc_id", "regeln", "prompt", *[f"{p}_{r}" for p, r, _ in runs]])
        for d in sorted(prompts):
            doc = prompts[d]
            w.writerow([d, ";".join(doc.get("instruction_id_list") or []),
                        " ".join(str(doc.get("prompt", "")).split()),
                        *[status(s.get(d)) for _, _, s in runs]])


def _selftest() -> None:
    import tempfile
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp) / "ifeval"
        def rec(d, ok, resp="x"):
            return {"doc_id": d, "filtered_resps": [resp], KEY: ok,
                    "doc": {"key": d, "prompt": f"Write | text {d}\nline2",
                            "instruction_id_list": ["length_constraints:number_paragraphs"],
                            "kwargs": [{"num_paragraphs": 3, "x": None}]}}
        for run, recs in {
            "loyal": [rec(1, True), rec(2, False, "")],
            "bonsai": [rec(1, False), rec(2, True)],
            "qwen-openrouter": [rec(1, False), rec(2, True)],
        }.items():
            p = root / "A" / run / run / "samples_ifeval_2026-01-01T00-00-00.jsonl"
            p.parent.mkdir(parents=True)
            p.write_text("\n".join(json.dumps(r) for r in recs) + "\n")
        runs, prompts = collect(root)
        assert [r for _, r, _ in runs] == ["qwen-openrouter", "bonsai", "loyal"]
        assert status(runs[2][2][2]) == "∅" and status(runs[2][2][1]) == "✔"
        md = Path(tmp) / "o.md"
        write_md(runs, prompts, md)
        text = md.read_text(encoding="utf-8")
        assert "Wo sich Loyal unterscheidet" in text and "2 Prompts." in text
        assert "Write \\| text 1" in text and '"num_paragraphs": 3' in text
        write_csv(runs, prompts, Path(tmp) / "o.csv")
    print("Selbsttest OK")


def main() -> None:
    ap = argparse.ArgumentParser(description="IFEval-Prompt-Übersicht")
    ap.add_argument("--root", default="results/raw/ifeval")
    ap.add_argument("--out", default="results")
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()
    if args.selftest:
        _selftest()
        return
    runs, prompts = collect(Path(args.root))
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    write_md(runs, prompts, out / "ifeval_prompts_overview.md")
    write_csv(runs, prompts, out / "ifeval_prompts_overview.csv")
    print(f"{len(prompts)} Prompts, {len(runs)} Läufe: " + ", ".join(f"{p}/{r}" for p, r, _ in runs))
    print(f"Gespeichert: {out / 'ifeval_prompts_overview.md'}, {out / 'ifeval_prompts_overview.csv'}")


if __name__ == "__main__":
    main()
