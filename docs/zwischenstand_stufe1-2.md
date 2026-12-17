# Zwischenstand Stufe 1 + 2 (17.12.2026)

RTX 4070 12 GB, WSL2 Ubuntu 26.04, CUDA 13.3, llama.cpp b12886 (`1f1e6cb26`).
Loyal auf gepatchtem Build, alle anderen auf Stock-Build.
Gegenprobe: Der Patch verändert fremde Modelle nicht (Bonsai-PPL bitgenau gleich).

## Stufe 1 – Speed (llama-bench, ngl 99, fa 1, 5 Wiederholungen)

| Modell | Größe | pp512 t/s | tg128 t/s | Bandbreite* |
|---|---|---|---|---|
| Loyal 6GB (TQ1_0) | 5,73 GiB | 775,7 ± 5,4 | 37,4 ± 0,3 | ~46 % |
| Bonsai 2 27B (Q2_0) | 7,09 GiB | 1460,6 ± 8,2 | **50,8 ± 0,8** | ~77 % |
| Qwen 3.8 27B (IQ2_XXS) | 8,26 GiB | **1463,2 ± 12,4** | 44,1 ± 0,2 | ~78 % |

\* Schätzung: Dateigröße × tg128 relativ zu ~504 GB/s Speicherbandbreite der 4070.

Loyal ist das kleinste, aber langsamste Modell und nutzt nur etwa die Hälfte der
Bandbreite. Bonsai und Qwen nutzen die Hardware gleich gut aus.

## Stufe 2 – Perplexity (wikitext-2 test, c 512, 580 Chunks)

| Modell | PPL ↓ | vs. Qwen IQ2_XXS |
|---|---|---|
| Qwen 3.8 27B (IQ2_XXS) | **8,723 ± 0,057** | – |
| Bonsai 2 27B (Q2_0) | 9,248 ± 0,064 | +6,0 % |
| Loyal 6GB (TQ1_0) | 10,327 ± 0,075 | +18,4 % |

Die Fehlerbereiche überlappen nicht, die Abstände sind signifikant.

## Einordnung

- Perplexity misst, wie gut ein Modell allgemeinen englischen Text vorhersagt.
  Loyals Herstellerangaben betreffen Instruction Following und Tool Calling.
- Ein Nachtraining auf Agenten-/Tool-Aufgaben kann die Perplexity auf normalem
  Text erhöhen, ohne die Zielaufgaben zu verschlechtern.
- Das Urteil über Loyals Kernaussage fällt erst in Stufe 3 (IFEval) und 4 (BFCL).

**Zwischenfazit:** Bei Speed und Perplexity liegt Loyal auf Platz 3. Die einfache
2-Bit-Quantisierung des Originals hat die beste Perplexity, Bonsai ist am schnellsten.
