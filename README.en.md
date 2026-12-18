# Loyal 6GB – local benchmark comparison

🇬🇧 English | 🇩🇪 [Deutsche Version (main)](README.md)

📖 **New here?** [All tests explained in plain language](docs/tests_erklaert.md) (German) – from “ternary” to the McNemar test, with examples.

A reproducible comparison of **Loyal 6GB** (a ternary variant of Qwen 3.8 27B)
against other models of the same size class – on an **RTX 4070 with 12 GB**,
under identical conditions and with our own reference run of the original model.

Motivation: a challenge by Dr. Tristan Behrens on LinkedIn (December 2026).
Core question: **Does ternary training beat standard quantization at equal VRAM?**
And: can Loyal's published benchmark claims be reproduced?

## Results at a glance

1. **Ternary clearly beats standard 2-bit.** At similar file size, all three ternary
   models (Loyal, Bonsai 2, Bonsai 2.5) score 12–15 points above Qwen IQ2_XXS on
   IFEval – statistically significant (paired McNemar test, p ≤ 0.0005).
2. **6–8 GB ternary models hold the level of the 54 GB original:** the ternary
   models and the original are statistically indistinguishable on IFEval (p ≥ 0.24).
3. **Loyal's claimed lead does not show up.** The vendor reports Loyal ahead of
   Bonsai 2.5 and the original – measured, Loyal has the lowest score of the ternary
   models (87.5 % vs. 89.0 % / 90.5 %), statistically on par.
4. **Loyal is the smallest but slowest model** and uses only ~46 % of memory
   bandwidth (Bonsai/Qwen: ~78 %).
5. **Perplexity is misleading:** the best perplexity (Qwen IQ2_XXS) comes with the
   weakest IFEval score – mainly due to reasoning loops
   (25 of 200 prompts without a finished answer).

## Numbers

**Speed** (llama-bench, 5 repetitions) and **perplexity** (wikitext-2, c 512):

| Model | Size | pp512 t/s | tg128 t/s | PPL ↓ |
|---|---|---|---|---|
| Loyal 6GB (TQ1_0) | 5.73 GiB | 776 | 37.4 | 10.33 |
| Bonsai 2 27B (Q2_0) | 7.09 GiB | 1461 | **50.8** | 9.25 |
| Bonsai 2.5 27B (Q2_0) | 7.14 GiB | 1457 | 50.6 | 12.23 |
| Qwen 3.8 27B IQ2_XXS | 8.26 GiB | **1463** | 44.1 | **8.72** |

**IFEval** (200 fixed prompts, identical sampling for all, thinking on):

| Model | prompt strict | prompt loose | inst strict | empty |
|---|---|---|---|---|
| Loyal 6GB | 87.5 % | 90.0 % | 91.1 % | 5 |
| Bonsai 2 27B | **90.5 %** | 92.5 % | **93.6 %** | 4 |
| Bonsai 2.5 27B | 89.0 % | 91.0 % | 92.7 % | 7 |
| Qwen 3.8 27B IQ2_XXS | 75.0 % | 78.5 % | 78.6 % | 25 |
| Qwen 3.8 27B original (BF16, reference) | **90.5 %** | **93.5 %** | 93.3 % | 3 |

Run B (vendor-recommended sampling) is in progress.
Details: [`results/ifeval_auswertung.md`](results/ifeval_auswertung.md),
all raw values: [`results/ergebnisse.csv`](results/ergebnisse.csv) (German labels).

![Loyal 6GB – first contact](screenshots/layal_6b_erster_kontakt.png)

## Methodology

- **Same conditions:** one machine, one llama.cpp commit (`1f1e6cb26`), same API
  (llama-server), same context (32k), `--parallel 1`
- **Loyal needs a patch** (rotated weight basis). Cross-check: Bonsai gives
  bit-identical perplexity on the patched and stock builds → the patch does not
  affect other models. Patch review: compute kernels and metadata only, applies to
  TQ1_0 only → [`docs/patch_review.md`](docs/patch_review.md) (German)
- **Reference:** Qwen 3.8 27B original in BF16 via OpenRouter, same harness
  (lm-eval 0.4.13), provider pinned to BF16 with full parameter support
- **IFEval subset:** 200 of 541 prompts, seed 1234, identical for all models
  (checksum `9f5626871520`) – uncertainty ±2–3 points
- **Sampling:** run A identical for all (temp 1.0, top-p 0.95, top-k 20, min-p 0,
  presence 1.5); run B vendor recommendation per model
- **Statistics:** paired exact McNemar test, prompt by prompt (explained in German: [`docs/tests_erklaert.md`](docs/tests_erklaert.md))
- **Empty answers** (no completion within 16,384 tokens) count as wrong

## Hardware & environment

- GPU: RTX 4070, 12 GB VRAM (~11 GB free)
- Windows 11 + WSL2, Ubuntu 26.04 LTS, CUDA 13.3, gcc 15.2
- llama.cpp b12886, Python 3.12 (uv), lm-eval 0.4.13

## Reproduce

Detailed step-by-step guide (German): [`docs/setup_log.md`](docs/setup_log.md).
Short version (in WSL, after building llama.cpp and downloading the models):

```bash
cp .env.example .env                                   # adjust paths
~/venvs/loyal6b/bin/python scripts/make_ifeval_subset.py
bash scripts/run_ifeval_night.sh A                     # all local models
bash scripts/run_ifeval_openrouter.sh A                # reference (API key needed)
~/venvs/loyal6b/bin/python scripts/analyze_ifeval.py   # analysis
```

## Project structure

```
loyal_6b/
├── README.md / README.en.md
├── .env.example            # paths, server & sampling settings
├── requirements.txt
├── docs/                   # benchmark plan, setup log, interim results
├── scripts/                # server, overnight run, OpenRouter, analysis
├── results/                # ergebnisse.csv, analyses (raw/ not in repo)
└── screenshots/
```

Models and llama.cpp builds live outside the repo in the WSL home directory.

## Status

- [x] Speed + perplexity: Loyal, Bonsai 2, Bonsai 2.5, Qwen IQ2_XXS
- [x] IFEval run A: Loyal, Bonsai 2, Bonsai 2.5, Qwen IQ2_XXS, reference
- [ ] IFEval run B (vendor sampling)
- [ ] BFCL (tool calling)

## Sources

- Loyal 6GB: https://loyal.ai/6gb · https://huggingface.co/LoyalAI/loyal-6gb
- Ternary Bonsai 2 / 2.5: https://huggingface.co/prism-ml
- Qwen 3.8 27B: https://huggingface.co/Qwen/Qwen3.8-27B
- IFEval harness: https://github.com/EleutherAI/lm-evaluation-harness
