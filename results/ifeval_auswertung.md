# IFEval-Auswertung (automatisch erzeugt)

Metriken in %, ± = Standardfehler (wie lm-eval). Leere Antworten zählen als falsch.

| Profil | Lauf | n | Abdeckung | prompt strict | prompt loose | inst strict | inst loose | leer |
|---|---|---|---|---|---|---|---|---|
| A | bonsai | 200 | 200/200 | 90.5 ± 2.1 | 92.5 ± 1.9 | 93.6 | 95.2 | 4 |
| A | bonsai25 | 200 | 200/200 | 89.0 ± 2.2 | 91.0 ± 2.0 | 92.7 | 93.9 | 7 |
| A | loyal | 200 | 200/200 | 87.5 ± 2.3 | 90.0 ± 2.1 | 91.1 | 93.0 | 5 |
| A | qwen | 200 | 200/200 | 75.0 ± 3.1 | 78.5 ± 2.9 | 78.6 | 81.5 | 25 |
| A | qwen-openrouter | 200 | 200/200 | 90.5 ± 2.1 | 93.5 ± 1.7 | 93.3 | 95.2 | 3 |
| B | bonsai | 200 | 200/200 | 90.5 ± 2.1 | 93.5 ± 1.7 | 93.6 | 95.8 | 2 |
| B | qwen-openrouter | 200 | 200/200 | 89.5 ± 2.2 | 92.0 ± 1.9 | 92.7 | 94.2 | 3 |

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
| B | bonsai | qwen-openrouter | 200 | 90.5 | 89.5 | 8 | 6 | 0.7905 |

## Leere Antworten

- A/bonsai: 4 → [31, 352, 391, 471]
- A/bonsai25: 7 → [31, 37, 139, 235, 243, 391, 471]
- A/loyal: 5 → [31, 391, 393, 471, 530]
- A/qwen: 25 → [0, 13, 23, 31, 74, 91, 95, 98, 117, 120, 130, 141, 162, 225, 235, 239, 243, 288, 393, 395, 412, 454, 471, 495, 515]
- A/qwen-openrouter: 3 → [31, 391, 471]
- B/bonsai: 2 → [391, 471]
- B/qwen-openrouter: 3 → [139, 391, 471]
