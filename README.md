# Loyal 6GB – lokaler Benchmark-Vergleich

## Ziel

Loyal 6GB (ternäre Variante von Qwen 3.8 27B, 6,16 GB) lokal zum Laufen bringen
und **unter identischen Bedingungen** gegen gleich große Alternativen testen.
Anlass: Challenge von Dr. Tristan Behrens (LinkedIn, Dezember 2026).

Kernfrage: **Schlägt ternäres Training eine Standard-Quantisierung bei gleichem VRAM?**

Quellen:
- https://loyal.ai/6gb
- https://huggingface.co/LoyalAI/loyal-6gb

## Hardware & Umgebung

- GPU: RTX 4070, 12 GB VRAM (~10 GB real frei, Desktop belegt ~1,9 GB)
- Windows 11 + WSL2, Ubuntu 26.04 LTS
- Treiber 610.88 (CUDA bis 13.3), CUDA Toolkit 13.3 in WSL
- gcc 15.2, cmake 4.2
- Später: RTX 3090 (24 GB) → Re-Run mit größerem Kontext und τ²-bench

## Kandidaten

| # | Modell | Typ | Größe | Wo | Speed | PPL | IFEval/BFCL |
|---|--------|-----|-------|----|-------|-----|-------------|
| 1 | Loyal 6GB | ternär (TQ1_0) | 6,16 GB | lokal, patched llama.cpp | ✓ | ✓ | ✓ |
| 2 | Ternary Bonsai 2 27B Q2_0 | ternär (2-Bit-Slots) | 7,63 GB | lokal, stock llama.cpp | ✓ | ✓ | ✓ |
| 3 | Qwen 3.8 27B IQ2_XXS (bartowski) | 2-Bit Standard | 8,88 GB | lokal, stock llama.cpp | ✓ | ✓ | ✓ |
| 4 | Qwen 3.8 27B Original | volle Präzision | – | OpenRouter (Referenz) | – | – | ✓ |

Hinweise:
- IQ2_XXS statt IQ2_M: IQ2_M (10,87 GB) passt nicht vollständig in ~11 GB freien VRAM.
- Q4_K_M gestrichen: Referenz übernimmt das Originalmodell über OpenRouter.
- Gegenprobe bestanden: Der Loyal-Patch verändert fremde Modelle nicht
  (Bonsai PPL bitgenau gleich auf stock und patched).

## Projektstruktur

```
loyal_6b/
├── README.md
├── .env.example        # Pfade, Server- & Sampling-Settings
├── docs/
│   └── benchmark_plan.md
├── screenshots/
├── scripts/            # Start-, Bench- und Auswertungsskripte
└── results/
    ├── raw/            # Logs & Roh-JSON (nicht committed)
    └── *.csv / *.md    # Zusammenfassungen (committed)
```

Außerhalb des Repos (WSL-Home, schnelles Linux-Dateisystem):
- `~/llama.cpp` – gepatchter Build
- `~/models` – GGUF-Dateien

## Erster Kontakt

Smoke-Test am 17.12.2026 über die llama-server Web-UI, RTX 4070:
**35,6 Tokens/s** Generierung, vollständig auf der GPU.

![Loyal 6GB – erster Kontakt](screenshots/layal_6b_erster_kontakt.png)

## Status

Details: `docs/setup_log.md`

- [x] WSL2 + GPU-Durchreichung geprüft
- [x] cmake, build-essential installiert
- [x] CUDA Toolkit 13.3
- [x] Python 3.12 venv (uv) + hf CLI
- [x] Loyal 6GB heruntergeladen, SHA-256 OK
- [x] llama.cpp auf Base-Commit, Patch angewendet
- [x] llama.cpp bauen: gepatcht (`~/llama.cpp`) + Stock (`~/llama.cpp-stock`)
- [x] Smoke-Test Loyal (35,6 tk/s)
- [x] Bonsai 2 27B Q2_0: Speed + PPL
- [x] Gegenprobe Patch-Einfluss: bestanden
- [ ] Qwen 3.8 27B IQ2_XXS laden, Speed + PPL
- [ ] lm-eval installieren, IFEval (Lauf A/B)
- [ ] OpenRouter-Pilot (Referenz)
- [ ] BFCL
- [ ] Erster Smoke-Test (llama-server)
- [ ] Benchmarks (siehe `docs/benchmark_plan.md`)
