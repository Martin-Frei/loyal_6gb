# Zwischenstand Stufe 3 – IFEval (18.12.2026, Lauf A komplett)

Feste Teilmenge: 200 von 541 Prompts, Seed 1234 (Prüfsumme `9f5626871520`),
lm-eval 0.4.13, max_gen_toks 16384, Thinking an.
Profil A = gleiches Sampling für alle (temp 1.0, top-p 0.95, top-k 20,
min-p 0, presence 1.5).

## Ergebnisse Profil A

| Metrik | Loyal 6GB | Bonsai 2 27B | Qwen IQ2_XXS | Qwen Original (BF16) |
|---|---|---|---|---|
| Größe | 6,2 GB | 7,6 GB | 8,9 GB | 54 GB |
| prompt strict | 87,5 % ± 2,3 | **90,5 %** ± 2,1 | 75,0 % ± 3,1 | **90,5 %** ± 2,1 |
| prompt loose | 90,0 % ± 2,1 | 92,5 % ± 1,9 | 78,5 % ± 2,9 | **93,5 %** ± 1,8 |
| inst strict | 91,1 % | **93,6 %** | 78,6 % | 93,3 % |
| inst loose | 93,0 % | **95,2 %** | 81,5 % | **95,2 %** |
| leere Antworten | 5 | 4 | **25** | 3 |
| Laufzeit (200 Prompts) | 3:50 h | 3:14 h | 5:08 h | API |

Bonsai 2.5 27B (Loyals eigener Vergleichsgegner) folgt.

## Gepaarter Test (McNemar, prompt strict, gleiche 200 Prompts)

`scripts/analyze_ifeval.py` reproduziert die lm-eval-Werte exakt.

| Vergleich | nur A richtig | nur B richtig | p-Wert | belastbar? |
|---|---|---|---|---|
| Bonsai 2 vs. Loyal | 12 | 6 | 0,24 | nein |
| Loyal vs. Qwen Original | 6 | 12 | 0,24 | nein |
| Bonsai 2 vs. Qwen Original | 8 | 8 | 1,00 | identisch |
| Bonsai 2 vs. Qwen IQ2_XXS | 39 | 8 | < 0,0001 | **ja** |
| Loyal vs. Qwen IQ2_XXS | 37 | 12 | 0,0005 | **ja** |
| Qwen IQ2_XXS vs. Original | 9 | 40 | < 0,0001 | **ja** |

## Kernaussagen

1. **Ternär schlägt Standard-2-Bit klar und statistisch belastbar:** Bonsai
   (+15,5) und Loyal (+12,5) vs. Qwen IQ2_XXS, p ≤ 0,0005.
2. **Bonsai 2 ≈ Original:** 7,6 GB ternär löst exakt gleich viele Prompts wie
   das 54-GB-Original (je 8 nur-richtig).
3. **Loyal vs. Bonsai/Original:** Loyal liegt 3 Punkte dahinter, der Abstand ist
   mit 200 Prompts aber **nicht statistisch belastbar** (p = 0,24). Belastbar ist:
   Der vom Hersteller behauptete **Vorsprung** von Loyal zeigt sich nicht –
   im Punktwert liegt Loyal hinten, nicht vorn.
4. **Perplexity täuscht:** Qwen IQ2_XXS hatte die beste PPL (8,72), ist bei
   IFEval aber klar am schwächsten.

## Leere Antworten (kein Abschluss innerhalb 16.384 Tokens)

| Lauf | Anzahl | Prompt-IDs |
|---|---|---|
| Loyal A | 5 | 31, 391, 393, 471, 530 |
| Bonsai 2 A | 4 | 31, 352, 391, 471 |
| Qwen IQ2_XXS A | 25 | 0, 13, 23, 31, 74, 91, 95, 98, 117, 120, 130, 141, 162, 225, 235, 239, 243, 288, 393, 395, 412, 454, 471, 495, 515 |
| Qwen Original A | 3 | 31, 391, 471 |
| Qwen Original B | 3 | 139, 391, 471 |

- 31, 391, 471: für fast alle Modelle schwierig → Prompt-Eigenschaft
- Qwen IQ2_XXS: 12,5 % leer → der Großteil des Einbruchs ist **Festdenken**
  (Reasoning-Schleifen), nicht schlechtere fertige Antworten

Grobe Rechnung „korrekt unter den beantworteten Prompts“ (prompt strict,
leere als falsch gezählt; Näherung):

| Modell | korrekt / beantwortet | Anteil |
|---|---|---|
| Bonsai 2 | 181 / 196 | 92,3 % |
| Qwen Original | 181 / 197 | 91,9 % |
| Loyal | 175 / 195 | 89,7 % |
| Qwen IQ2_XXS | 150 / 175 | 85,7 % |

## Referenz Profil B (Qwen-Herstellerwerte, presence 0.0)

Qwen Original: prompt strict 89,5 % ± 2,2 – Unterschied zu A (−1,0) innerhalb
der Messunsicherheit.

## Offen

- Bonsai 2.5 27B: Speed, PPL, IFEval A
- Lauf B (Loyal entfällt: Profil B = Profil A)
- Auswertungsskript: alle Metriken, leere Antworten, McNemar (gepaart)
