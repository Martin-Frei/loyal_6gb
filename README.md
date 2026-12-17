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

| # | Modell | Typ | Größe | Runtime |
|---|--------|-----|-------|---------|
| 1 | Loyal 6GB | ternär (TQ1_0) | 6,16 GB | gepatchter llama.cpp |
| 2 | Ternary Bonsai 2 27B | ternär | tbd | llama.cpp |
| 3 | Qwen 3.8 27B IQ2_M | 2-Bit Standard | ~9 GB | llama.cpp |
| 4 | Qwen 3.8 27B Q4_K_M | 4-Bit Referenz | ~16 GB | llama.cpp, teilw. CPU |

Modell 4 nur für Qualität, Speed nicht vergleichbar (Offload in RAM).

## Projektstruktur

```
loyal_6b/
├── README.md
├── .env.example        # Pfade, Server- & Sampling-Settings
├── docs/
│   └── benchmark_plan.md
├── scripts/            # Start-, Bench- und Auswertungsskripte
└── results/
    ├── raw/            # Logs & Roh-JSON (nicht committed)
    └── *.csv / *.md    # Zusammenfassungen (committed)
```

Außerhalb des Repos (WSL-Home, schnelles Linux-Dateisystem):
- `~/llama.cpp` – gepatchter Build
- `~/models` – GGUF-Dateien

## Status

- [x] WSL2 + GPU-Durchreichung geprüft
- [x] cmake, build-essential installiert
- [ ] CUDA Toolkit 13.3
- [ ] Loyal 6GB herunterladen
- [ ] llama.cpp patchen & bauen
- [ ] Erster Smoke-Test (llama-server)
- [ ] Benchmarks (siehe `docs/benchmark_plan.md`)
