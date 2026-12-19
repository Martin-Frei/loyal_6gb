# IFEval-Auswertung (automatisch erzeugt)

**Übernommen (identische Einstellungen, kein eigener Lauf):** B/loyal = A/loyal – Loyals Herstellerempfehlung entspricht Profil A.

Metriken in %, ± = Standardfehler (wie lm-eval). Leere Antworten zählen als falsch. Erklärung aller Begriffe und des McNemar-Tests: [docs/tests_erklaert.md](../docs/tests_erklaert.md)

| Profil | Lauf | n | Abdeckung | prompt strict | prompt loose | inst strict | inst loose | leer |
|---|---|---|---|---|---|---|---|---|
| A | bonsai | 200 | 200/200 | 90.5 ± 2.1 | 92.5 ± 1.9 | 93.6 | 95.2 | 4 |
| A | bonsai25 | 200 | 200/200 | 89.0 ± 2.2 | 91.0 ± 2.0 | 92.7 | 93.9 | 7 |
| A | loyal | 200 | 200/200 | 87.5 ± 2.3 | 90.0 ± 2.1 | 91.1 | 93.0 | 5 |
| A | qwen | 200 | 200/200 | 75.0 ± 3.1 | 78.5 ± 2.9 | 78.6 | 81.5 | 25 |
| A | qwen-openrouter | 200 | 200/200 | 90.5 ± 2.1 | 93.5 ± 1.7 | 93.3 | 95.2 | 3 |
| B | bonsai | 200 | 200/200 | 90.5 ± 2.1 | 93.5 ± 1.7 | 93.6 | 95.8 | 2 |
| B | bonsai25 | 200 | 200/200 | 92.0 ± 1.9 | 93.5 ± 1.7 | 94.6 | 95.8 | 4 |
| B | qwen | 200 | 200/200 | 80.0 ± 2.8 | 81.5 ± 2.8 | 83.7 | 84.7 | 28 |
| B | qwen-openrouter | 200 | 200/200 | 89.5 ± 2.2 | 92.0 ± 1.9 | 92.7 | 94.2 | 3 |
| B | loyal | 200 | 200/200 | 87.5 ± 2.3 | 90.0 ± 2.1 | 91.1 | 93.0 | 5 |

## Gepaarte Vergleiche (prompt strict, exakter McNemar)

Nur A richtig / nur B richtig: Prompts, die genau eines der beiden Modelle löst. p < 0,05 → Unterschied statistisch belastbar.

| Profil | A | B | n | A % | B % | nur A | nur B | p-Wert |
|---|---|---|---|---|---|---|---|---|
| A | bonsai | bonsai25 | 200 | 90.5 | 89.0 | 11 | 8 | 0.6476 |
| A | bonsai | loyal | 200 | 90.5 | 87.5 | 12 | 6 | 0.2379 |
| A | bonsai | qwen | 200 | 90.5 | 75.0 | 39 | 8 | 0.0000 ** |
| A | bonsai | qwen-openrouter | 200 | 90.5 | 90.5 | 8 | 8 | 1.0000 |
| A | bonsai25 | loyal | 200 | 89.0 | 87.5 | 14 | 11 | 0.6900 |
| A | bonsai25 | qwen | 200 | 89.0 | 75.0 | 38 | 10 | 0.0001 ** |
| A | bonsai25 | qwen-openrouter | 200 | 89.0 | 90.5 | 9 | 12 | 0.6636 |
| A | loyal | qwen | 200 | 87.5 | 75.0 | 37 | 12 | 0.0005 ** |
| A | loyal | qwen-openrouter | 200 | 87.5 | 90.5 | 6 | 12 | 0.2379 |
| A | qwen | qwen-openrouter | 200 | 75.0 | 90.5 | 9 | 40 | 0.0000 ** |
| B | bonsai | bonsai25 | 200 | 90.5 | 92.0 | 5 | 8 | 0.5811 |
| B | bonsai | loyal | 200 | 90.5 | 87.5 | 11 | 5 | 0.2101 |
| B | bonsai | qwen | 200 | 90.5 | 80.0 | 30 | 9 | 0.0011 ** |
| B | bonsai | qwen-openrouter | 200 | 90.5 | 89.5 | 8 | 6 | 0.7905 |
| B | bonsai25 | loyal | 200 | 92.0 | 87.5 | 15 | 6 | 0.0784 |
| B | bonsai25 | qwen | 200 | 92.0 | 80.0 | 31 | 7 | 0.0001 ** |
| B | bonsai25 | qwen-openrouter | 200 | 92.0 | 89.5 | 9 | 4 | 0.2668 |
| B | loyal | qwen | 200 | 87.5 | 80.0 | 28 | 13 | 0.0275 ** |
| B | loyal | qwen-openrouter | 200 | 87.5 | 89.5 | 9 | 13 | 0.5235 |
| B | qwen | qwen-openrouter | 200 | 80.0 | 89.5 | 13 | 32 | 0.0066 ** |

## Leere Antworten

- A/bonsai: 4 → [31, 352, 391, 471]
- A/bonsai25: 7 → [31, 37, 139, 235, 243, 391, 471]
- A/loyal: 5 → [31, 391, 393, 471, 530]
- A/qwen: 25 → [0, 13, 23, 31, 74, 91, 95, 98, 117, 120, 130, 141, 162, 225, 235, 239, 243, 288, 393, 395, 412, 454, 471, 495, 515]
- A/qwen-openrouter: 3 → [31, 391, 471]
- B/bonsai: 2 → [391, 471]
- B/bonsai25: 4 → [31, 139, 391, 471]
- B/qwen: 28 → [0, 13, 23, 31, 37, 87, 95, 136, 162, 165, 223, 225, 228, 235, 239, 265, 288, 342, 391, 393, 395, 412, 454, 465, 471, 482, 493, 495]
- B/qwen-openrouter: 3 → [139, 391, 471]
- B/loyal: 5 → [31, 391, 393, 471, 530]
