# Zwischenstand Stufe 3 – IFEval (18.12.2026, Lauf A komplett)

Feste Teilmenge: 200 von 541 Prompts, Seed 1234 (Prüfsumme `9f5626871520`),
lm-eval 0.4.13, max_gen_toks 16384, Thinking an.
Profil A = gleiches Sampling für alle (temp 1.0, top-p 0.95, top-k 20,
min-p 0, presence 1.5). Auswertung: `scripts/analyze_ifeval.py`.
Begriffe und McNemar-Test einfach erklärt: [tests_erklaert.md](tests_erklaert.md).

## Ergebnisse Profil A

| Modell | Größe | prompt strict | prompt loose | inst strict | inst loose | leer | Laufzeit |
|---|---|---|---|---|---|---|---|
| Qwen Original (BF16) | 54 GB | **90,5** ± 2,1 | **93,5** | 93,3 | **95,2** | 3 | API |
| Bonsai 2 | 7,6 GB | **90,5** ± 2,1 | 92,5 | **93,6** | **95,2** | 4 | 3:14 h |
| Bonsai 2.5 | 7,7 GB | 89,0 ± 2,2 | 91,0 | 92,7 | 93,9 | 7 | 3:19 h |
| Loyal 6GB | 6,2 GB | 87,5 ± 2,3 | 90,0 | 91,1 | 93,0 | 5 | 3:50 h |
| Qwen IQ2_XXS | 8,9 GB | 75,0 ± 3,1 | 78,5 | 78,6 | 81,5 | 25 | 5:08 h |

## Gepaarter Test (McNemar, prompt strict, gleiche 200 Prompts)

| Vergleich | nur A | nur B | p-Wert | belastbar? |
|---|---|---|---|---|
| Bonsai 2 vs. Loyal | 12 | 6 | 0,24 | nein |
| Bonsai 2.5 vs. Loyal | 14 | 11 | 0,69 | nein |
| Loyal vs. Qwen Original | 6 | 12 | 0,24 | nein |
| Bonsai 2 vs. Bonsai 2.5 | 11 | 8 | 0,65 | nein |
| Bonsai 2 vs. Qwen Original | 8 | 8 | 1,00 | identisch |
| Bonsai 2.5 vs. Qwen Original | 9 | 12 | 0,66 | nein |
| Bonsai 2 vs. Qwen IQ2_XXS | 39 | 8 | < 0,0001 | **ja** |
| Bonsai 2.5 vs. Qwen IQ2_XXS | 38 | 10 | 0,0001 | **ja** |
| Loyal vs. Qwen IQ2_XXS | 37 | 12 | 0,0005 | **ja** |
| Qwen IQ2_XXS vs. Original | 9 | 40 | < 0,0001 | **ja** |

## Kernaussagen

1. **Alle drei ternären Modelle schlagen Standard-2-Bit klar** (p ≤ 0,0005).
2. **Die ternären Modelle und das Original sind bei IFEval nicht unterscheidbar**
   (alle p ≥ 0,24). 6–8 GB ternär halten das Niveau des 54-GB-Originals.
3. **Loyals behaupteter Vorsprung (vor Bonsai 2.5 und Original) zeigt sich nicht:**
   Loyal hat unter den ternären Modellen den niedrigsten Punktwert – statistisch
   aber gleichauf.
4. **Bonsai 2.5 bringt bei IFEval keinen Fortschritt** gegenüber Bonsai 2
   (gleiche Laufzeit, 7 statt 4 leere Antworten). Sein Fokus sind agentische
   Aufgaben → BFCL.
5. **Perplexity täuscht:** beste PPL (Qwen IQ2_XXS) = schwächstes IFEval;
   schlechteste PPL (Bonsai 2.5) = gleichauf mit dem Original.

## Leere Antworten (kein Abschluss innerhalb 16.384 Tokens)

| Lauf | Anzahl | Prompt-IDs |
|---|---|---|
| Qwen Original A | 3 | 31, 391, 471 |
| Bonsai 2 A | 4 | 31, 352, 391, 471 |
| Loyal A | 5 | 31, 391, 393, 471, 530 |
| Bonsai 2.5 A | 7 | 31, 37, 139, 235, 243, 391, 471 |
| Qwen IQ2_XXS A | 25 | 0, 13, 23, 31, 74, 91, 95, 98, 117, 120, 130, 141, 162, 225, 235, 239, 243, 288, 393, 395, 412, 454, 471, 495, 515 |

31, 391, 471 sind für fast alle Modelle schwierig → Prompt-Eigenschaft.

## Offen

- Lauf B (Hersteller-Sampling): Bonsai 2, Bonsai 2.5, Qwen IQ2_XXS
  (Loyal entfällt: Profil B = Profil A)
- BFCL (Tool Calling)
- Optional: voller Satz (541) für Loyal vs. Bonsai, um 1,5–3 Punkte aufzulösen
