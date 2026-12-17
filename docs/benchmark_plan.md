# Benchmark-Plan Loyal 6GB

## Grundregeln für Fairness

Alle Modelle laufen unter **identischen Bedingungen**:

- Gleiche Maschine, gleicher Treiber, gleicher llama.cpp-Commit (gepatchter Build
  für alle; Patch prüfen, ob er Nicht-Loyal-Modelle unverändert lässt)
- Gleicher Zugang: `llama-server`, OpenAI-kompatible API `/v1`
- Gleicher Kontext: `--ctx-size 32768`
- Gleiches Sampling: temp 1.0, top-p 0.95, top-k 20, min-p 0, presence 1.5
- Thinking: einheitlich an (Default bei Qwen 3.8)
- Desktop-Apps mit GPU-Last (Browser) während der Läufe schließen
- Jeder Lauf: Modell-Datei, SHA-256, Commit und Settings in `results/` notieren

Eigene Messungen haben Vorrang vor Herstellerangaben: Loyal übernimmt die
Bonsai- und Qwen-Werte aus dem PrismML-Whitepaper statt sie selbst zu messen.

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

## Stufe 3 – Instruction Following

Tool: lm-evaluation-harness, Task `ifeval`, Backend `local-chat-completions`

- Metriken: prompt-level strict / loose, instruction-level strict / loose
- Herstellerangabe Loyal: 91,8 (Vergleich: Bonsai 90,8 / Qwen 91,3)

## Stufe 4 – Tool Calling

Tool: BFCL (Berkeley Function Calling Leaderboard), OpenAI-kompatibler Modus

- Kategorien: non-live AST, live, irrelevance, multi-turn
- Herstellerangabe Loyal v3: 76,2 (Bonsai 72,6 / Qwen 71,2)
- Hier liegen Loyals größte behauptete Vorteile → wichtigster Test

## Zurückgestellt (bis RTX 3090)

- τ²-bench / τ³-bench: brauchen ein zweites LLM als User-Simulator
- Langkontext-Tests über 32k
- Speed-Vergleich mit Qwen Q4_K_M komplett im VRAM

## Ergebnis-Format

Pro Stufe eine CSV in `results/` mit Spalten:
`modell, datei, sha256, llama_commit, setting, metrik, wert, datum`

Am Ende: `results/vergleich.md` mit Tabelle und Fazit für den LinkedIn-Beitrag.
