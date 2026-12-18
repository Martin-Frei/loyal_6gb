# Loyal 6GB – lokaler Benchmark-Vergleich

🇩🇪 Deutsch | 🇬🇧 [English version](README.en.md)

📖 **Neu hier?** [Alle Tests verständlich erklärt](docs/tests_erklaert.md) – von „ternär“ bis McNemar-Test, mit Beispielen.

Reproduzierbarer Vergleich von **Loyal 6GB** (ternäre Variante von Qwen 3.8 27B)
gegen andere Modelle derselben Größenklasse – auf einer **RTX 4070 mit 12 GB**,
unter identischen Bedingungen und mit eigener Referenz durch das Originalmodell.

Anlass: Challenge von Dr. Tristan Behrens auf LinkedIn (Dezember 2026).
Kernfrage: **Schlägt ternäres Training eine normale Quantisierung bei gleichem VRAM?**
Und: Lassen sich die Herstellerangaben zu Loyal reproduzieren?

## Ergebnisse auf einen Blick

1. **Ternär schlägt Standard-2-Bit klar.** Bei ähnlicher Dateigröße liegen alle drei
   ternären Modelle (Loyal, Bonsai 2, Bonsai 2.5) bei IFEval 12–15 Punkte vor
   Qwen IQ2_XXS – statistisch belastbar (gepaarter McNemar-Test, p ≤ 0,0005).
2. **6–8 GB ternär halten das Niveau des 54-GB-Originals:** Die ternären Modelle
   und das Original sind bei IFEval statistisch nicht unterscheidbar (p ≥ 0,24).
3. **Loyals behaupteter Vorsprung zeigt sich nicht.** Laut Hersteller liegt Loyal
   vor Bonsai 2.5 und dem Original – gemessen hat Loyal unter den ternären Modellen
   den niedrigsten Punktwert (87,5 % vs. 89,0 % / 90,5 %), statistisch gleichauf.
4. **Loyal ist das kleinste, aber langsamste Modell** und nutzt nur ~46 % der
   Speicherbandbreite (Bonsai/Qwen: ~78 %).
5. **Perplexity täuscht:** Die beste Perplexity (Qwen IQ2_XXS) geht mit dem
   schwächsten IFEval-Wert einher – Grund ist vor allem Festdenken
   (25 von 200 Prompts ohne fertige Antwort).

## Zahlen

**Speed** (llama-bench, 5 Wiederholungen) und **Perplexity** (wikitext-2, c 512):

| Modell | Größe | pp512 t/s | tg128 t/s | PPL ↓ |
|---|---|---|---|---|
| Loyal 6GB (TQ1_0) | 5,73 GiB | 776 | 37,4 | 10,33 |
| Bonsai 2 27B (Q2_0) | 7,09 GiB | 1461 | **50,8** | 9,25 |
| Bonsai 2.5 27B (Q2_0) | 7,14 GiB | 1457 | 50,6 | 12,23 |
| Qwen 3.8 27B IQ2_XXS | 8,26 GiB | **1463** | 44,1 | **8,72** |

**IFEval** (200 feste Prompts, gleiches Sampling für alle, Thinking an):

| Modell | prompt strict | prompt loose | inst strict | leer |
|---|---|---|---|---|
| Loyal 6GB | 87,5 % | 90,0 % | 91,1 % | 5 |
| Bonsai 2 27B | **90,5 %** | 92,5 % | **93,6 %** | 4 |
| Bonsai 2.5 27B | 89,0 % | 91,0 % | 92,7 % | 7 |
| Qwen 3.8 27B IQ2_XXS | 75,0 % | 78,5 % | 78,6 % | 25 |
| Qwen 3.8 27B Original (BF16, Referenz) | **90,5 %** | **93,5 %** | 93,3 % | 3 |

Lauf B (Hersteller-Sampling) folgt.
Details: [`results/ifeval_auswertung.md`](results/ifeval_auswertung.md),
alle Rohwerte: [`results/ergebnisse.csv`](results/ergebnisse.csv).

![Loyal 6GB – erster Kontakt](screenshots/layal_6b_erster_kontakt.png)

## Methodik

- **Gleiche Bedingungen:** eine Maschine, ein llama.cpp-Commit (`1f1e6cb26`),
  gleiche API (llama-server), gleicher Kontext (32k), `--parallel 1`
- **Loyal braucht einen Patch** (rotierte Gewichtsbasis). Gegenprobe: Bonsai liefert
  auf gepatchtem und Stock-Build bitgenau dieselbe Perplexity → der Patch
  verfälscht fremde Modelle nicht. Sichtprüfung des Patches: nur Rechenkernel und
  Metadaten, greift nur für TQ1_0 → [`docs/patch_review.md`](docs/patch_review.md)
- **Referenz:** Qwen 3.8 27B Original in BF16 über OpenRouter, gleicher Harness
  (lm-eval 0.4.13), Anbieter auf BF16 und volle Parameterunterstützung festgelegt
- **IFEval-Teilmenge:** 200 von 541 Prompts, Seed 1234, für alle Modelle identisch
  (Prüfsumme `9f5626871520`) – Unsicherheit ±2–3 Punkte
- **Sampling:** Lauf A identisch für alle (temp 1.0, top-p 0.95, top-k 20, min-p 0,
  presence 1.5); Lauf B Herstellerempfehlung je Modell
- **Statistik:** gepaarter exakter McNemar-Test Prompt für Prompt (einfach erklärt: [`docs/tests_erklaert.md`](docs/tests_erklaert.md))
- **Leere Antworten** (kein Abschluss in 16.384 Tokens) zählen als falsch

## Hardware & Umgebung

- GPU: RTX 4070, 12 GB VRAM (~11 GB frei)
- Windows 11 + WSL2, Ubuntu 26.04 LTS, CUDA 13.3, gcc 15.2
- llama.cpp b12886, Python 3.12 (uv), lm-eval 0.4.13

## Reproduzieren

Ausführliche Schritt-für-Schritt-Anleitung: [`docs/setup_log.md`](docs/setup_log.md).
Kurzfassung (in WSL, nach Build und Modell-Download):

```bash
cp .env.example .env                                   # Pfade anpassen
~/venvs/loyal6b/bin/python scripts/make_ifeval_subset.py
bash scripts/run_ifeval_night.sh A                     # alle lokalen Modelle
bash scripts/run_ifeval_openrouter.sh A                # Referenz (API-Key nötig)
~/venvs/loyal6b/bin/python scripts/analyze_ifeval.py   # Auswertung
```

## Projektstruktur

```
loyal_6b/
├── README.md / README.en.md
├── .env.example            # Pfade, Server- & Sampling-Settings
├── requirements.txt
├── docs/                   # Benchmark-Plan, Setup-Log, Zwischenstände
├── scripts/                # Server, Nachtlauf, OpenRouter, Auswertung
├── results/                # ergebnisse.csv, Auswertungen (raw/ nicht im Repo)
└── screenshots/
```

Modelle und llama.cpp-Builds liegen außerhalb des Repos im WSL-Home.

## Status

- [x] Speed + Perplexity: Loyal, Bonsai 2, Bonsai 2.5, Qwen IQ2_XXS
- [x] IFEval Lauf A: Loyal, Bonsai 2, Bonsai 2.5, Qwen IQ2_XXS, Referenz
- [ ] IFEval Lauf B (Hersteller-Sampling)
- [ ] BFCL (Tool Calling)

## Quellen

- Loyal 6GB: https://loyal.ai/6gb · https://huggingface.co/LoyalAI/loyal-6gb
- Ternary Bonsai 2 / 2.5: https://huggingface.co/prism-ml
- Qwen 3.8 27B: https://huggingface.co/Qwen/Qwen3.8-27B
- IFEval-Harness: https://github.com/EleutherAI/lm-evaluation-harness
