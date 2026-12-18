# Benchmark-Plan Loyal 6GB

Einfache Erklärung aller Tests: [tests_erklaert.md](tests_erklaert.md)

## Modelle

| Modell | Wo | Speed | PPL | IFEval/BFCL |
|---|---|---|---|---|
| Loyal 6GB (TQ1_0, 6,16 GB) | lokal, patched | ✓ | ✓ | ✓ |
| Bonsai 2 27B Q2_0 (7,63 GB) | lokal, stock | ✓ | ✓ | ✓ |
| Qwen 3.8 27B IQ2_XXS (8,88 GB) | lokal, stock | ✓ | ✓ | ✓ |
| Qwen 3.8 27B Original | OpenRouter | – | – | ✓ |

Q4_K_M entfällt (Entscheidung 17.12.2026): Die Referenz übernimmt das
Originalmodell über OpenRouter. IQ2_M entfällt, da 10,87 GB nicht vollständig
in den freien VRAM passen.

## Grundregeln für Fairness

Alle Modelle laufen unter **identischen Bedingungen**:

- Gleiche Maschine, gleicher Treiber, gleicher llama.cpp-Commit `1f1e6cb26`;
  Loyal auf gepatchtem Build, alle anderen auf Stock-Build. Gegenprobe mit
  Bonsai bestanden (PPL bitgenau gleich, Speed innerhalb der Streuung)
- Gleicher Zugang: `llama-server`, OpenAI-kompatible API `/v1`
- Gleicher Kontext: `--ctx-size 32768`
- Thinking: einheitlich an (Default bei Qwen 3.8)
- Sampling in **zwei Läufen** (Entscheidung 17.12.2026), siehe nächster Abschnitt
- Desktop-Apps mit GPU-Last (Browser) während der Läufe schließen
- Jeder Lauf: Modell-Datei, SHA-256, Commit und Settings in `results/` notieren

Eigene Messungen haben Vorrang vor Herstellerangaben: Loyal übernimmt die
Bonsai- und Qwen-Werte aus dem PrismML-Whitepaper statt sie selbst zu messen.

## Sampling: zwei Läufe

Die Hersteller empfehlen unterschiedliche Sampling-Werte. Deshalb wird jede
Qualitäts-Stufe (IFEval, BFCL) zweimal gemessen:

**Lauf A – gleiche Bedingungen:** alle Modelle mit identischem Sampling
(Loyal-Empfehlung): temp 1.0, top-p 0.95, top-k 20, min-p 0, presence 1.5

**Lauf B – jedes Modell in Bestform:** Hersteller-Empfehlung pro Modell

| Modell | temp | top-p | top-k | min-p | presence |
|--------|------|-------|-------|-------|----------|
| Loyal 6GB | 1.0 | 0.95 | 20 | 0 | 1.5 |
| Bonsai 2 27B (Thinking) | 1.0 | 0.95 | 20 | 0.05 | 0.0 |
| Qwen 3.8 27B (Thinking) | 1.0 | 0.95 | 20 | 0 | 0.0 |

Quelle Qwen: offizielle Model Card `Qwen/Qwen3.8-27B` (Thinking Mode, repetition_penalty 1.0).

Speed (Stufe 1) und Perplexity (Stufe 2) hängen nicht vom Sampling ab und
laufen nur einmal.

## Stufe 1 – Speed & Speicher

Tool: `llama-bench`

- Prompt Processing (pp512) und Token Generation (tg128), Tokens/s
- VRAM-Verbrauch bei geladenem Modell (`nvidia-smi`)
- Ladezeit

Aussage: Was kostet ein Modell auf 12 GB, und wie schnell ist es nutzbar?

## Stufe 2 – Perplexity

Tool: `llama-perplexity`

- Gleicher Testtext für alle (z. B. wikitext-2 test)
- Sinnvoll vergleichbar, weil alle Modelle denselben Qwen-Tokenizer nutzen
- Kleinere Werte = näher am Originalmodell

Aussage: Wie viel „Sprachwissen" geht durch die Kompression verloren?

## IFEval-Teilmenge (Entscheidung 17.12.2026)

Pilot: Loyal braucht ~50–70 s pro Prompt (Reasoning). Voller Satz (541) × 6 Läufe
wäre 45–65 h. Deshalb **feste Zufalls-Teilmenge: 200 Prompts, Seed 1234**
(`scripts/make_ifeval_subset.py`, Prüfsumme der Indexliste `9f5626871520`).

- Dieselbe Teilmenge für alle Modelle, beide Profile und die OpenRouter-Referenz
- Unsicherheit ±2,5 Punkte (prompt-level, bei ~85 %) – erkennt Abstände ab ~5 Punkten
- Nicht 1:1 mit Herstellerwerten (541 Prompts) vergleichbar – so dokumentieren
- Ablauf: `scripts/run_ifeval_night.sh A` (Nacht 1), `... B` (Nacht 2),
  sequenziell, `--parallel 1`, max_gen_toks 16384

## Stufe 3 – Instruction Following

Tool: lm-evaluation-harness, Task `ifeval`, Backend `local-chat-completions`

- Metriken: prompt-level strict / loose, instruction-level strict / loose
- Herstellerangabe Loyal: 91,8 (Vergleich: Bonsai 90,8 / Qwen 91,3)

## Stufe 4 – Tool Calling

Tool: BFCL (Berkeley Function Calling Leaderboard), OpenAI-kompatibler Modus

- Kategorien: non-live AST, live, irrelevance, multi-turn
- Herstellerangabe Loyal v3: 76,2 (Bonsai 72,6 / Qwen 71,2)
- Hier liegen Loyals größte behauptete Vorteile → wichtigster Test

## Referenz über OpenRouter

Qwen 3.8 27B in Vollpräzision passt nicht auf 12 GB. Deshalb Referenzlauf
über OpenRouter (`qwen/qwen3.8-27b`) mit **demselben Harness** wie lokal:

- Nur Stufe 3 (IFEval) und 4 (BFCL); Perplexity und Speed nicht möglich
- Anbieter mit voller Präzision pinnen (kein FP8) und im Ergebnis dokumentieren
- Budget: API-Key mit **2 $/Tag** Limit → erst Pilotlauf mit ~20 Prompts,
  Tokenverbrauch messen, dann Vollauf ggf. über mehrere Tage verteilen
- Zusätzlich als User-Simulator für τ²-bench nutzbar

## Zurückgestellt (bis RTX 3090)

- τ²-bench / τ³-bench lokal: ggf. vorher mit OpenRouter als User-Simulator
- Langkontext-Tests über 32k
- Größere Quants (Qwen Q4_K_M, IQ2_M) komplett im VRAM

## Ergebnis-Format

Pro Stufe eine CSV in `results/` mit Spalten:
`modell, datei, sha256, llama_build, lauf, setting, metrik, wert, datum`
(`llama_build` = patched/stock, `lauf` = A/B)

Am Ende: `results/vergleich.md` mit Tabelle und Fazit für den LinkedIn-Beitrag.
