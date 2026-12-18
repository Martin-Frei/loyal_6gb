# Review: Loyal-Patch für llama.cpp

Datei: `runtime/llama-cpp-explicit-post.patch` aus `LoyalAI/loyal-6gb` (16.336 Bytes),
angewendet auf llama.cpp Commit `1f1e6cb26` (01.12.2026). Review am 18.12.2026.

## Ergebnis in Kürze

- **Sicherheit:** unauffällig. Der Patch enthält ausschließlich Rechenkernel und
  Metadaten-Parsing – keine Netzwerkzugriffe, keine Datei- oder Prozessoperationen,
  keine Shell-Aufrufe, kein dynamisch ausgeführter Code.
- **Fairness:** Alle Änderungen greifen nur für den Gewichtstyp `TQ1_0` oder den neuen
  Vorzeichen-Modus `explicit-post`. Andere Modelle (Bonsai Q2_0, Qwen IQ2_XXS) laufen
  durch unveränderte Pfade. Das bestätigt die gemessene Gegenprobe (Bonsai-PPL
  bitgenau gleich) auch analytisch.
- **Erklärt die Geschwindigkeit:** Prompt-Verarbeitung über Entpacken + cuBLAS,
  Generierung über einen eigenen Kernel mit Trit-Dekodierung pro Element.

## Was der Patch ändert (9 Dateien)

| Datei | Änderung | betrifft andere Modelle? |
|---|---|---|
| `conversion/base.py` | Konverter kennt Vorzeichen-Modus `explicit-post` | nein (nur Konvertierung) |
| `ggml-cuda/convert.cu` | neuer CUDA-Entpack-Kernel + Mat-Vec-Kernel für `TQ1_0` | nein (nur `TQ1_0`) |
| `ggml-cuda/convert.cuh` | Deklaration des Mat-Vec-Kernels | nein |
| `ggml-cuda/ggml-cuda.cu` | Matmul-Weiche für `TQ1_0`; `TQ1_0` nur für `MUL_MAT` freigegeben | nein (nur `TQ1_0`) |
| `ggml-cuda/mmvq.cu` | `TQ1_0` vom mmvq-Pfad ausgenommen | nein (Bedingung nur für `TQ1_0`) |
| `llama-context.cpp` | Graph-Prüfung erkennt Vorzeichen-Multiplikation nach Hadamard | nur bei `explicit-post` |
| `llama-graph.cpp` | Vorzeichen nach statt vor der Hadamard-Rotation | nur wenn `signs_after` (Default: aus) |
| `llama-model.cpp/.h` | liest `explicit-post`, setzt `signs_after` | nur bei `explicit-post` |

Die eine geänderte bestehende Zeile in `mmvq.cu` lautet nach dem Patch
`if (!ggml_is_quantized(type) || type == GGML_TYPE_TQ1_0)` – sie schließt nur `TQ1_0` aus.

## Technische Einordnung

**Loyal nutzt das Rotations-Framework von PrismML (Bonsai).** Die Metadaten heißen
`prism.hadamard.*`, die Transformation `normalized-signed-sylvester-walsh-hadamard`.
Loyal ergänzt einen Modus `explicit-post`: Die Vorzeichen werden **nach** der
Hadamard-Rotation angewendet (`W_f = W·H·D`, also `W·x = W_f·(D·(H·x))`),
bei Bonsai davor bzw. gar nicht.

**Ohne Patch lädt Loyal nicht.** Stock-llama.cpp wirft bei unbekanntem
`sign_mode` einen Fehler (`unsupported prism.hadamard.sign_mode`). Außerdem hat
der Stock-CUDA-Pfad in diesem Commit keine GPU-Unterstützung für `TQ1_0`.

**Warum Loyal langsamer ist:**
- *Prompt-Verarbeitung (pp512 ≈ 776 t/s):* `TQ1_0` wird erst in FP16/FP32 entpackt,
  dann per generischem cuBLAS multipliziert – nicht über die optimierten
  Quant-Kernel (MMQ), die Bonsai Q2_0 und Qwen IQ2_XXS nutzen (≈ 1460 t/s).
- *Generierung (tg128 ≈ 37 t/s):* eigener Kernel, jede Lane dekodiert 8 Trits pro
  Block per Multiplikation mit 3ⁿ und Bitshift. Das kostet Rechenzeit pro Gewicht
  → nur ~46 % der Speicherbandbreite genutzt (Bonsai/Qwen ~77–78 %).
- Bis zu 8 gleichzeitige Spalten nutzen den eigenen Kernel, darüber cuBLAS.

## Restrisiken

- GGUF-Dateien werden von llama.cpp geparst; Parser-Fehler sind ein allgemeines
  Risiko jeder Modelldatei. Abgemildert durch: offizielle Quelle, SHA-256 gegen
  `SHA256SUMS` geprüft (OK), Ausführung in WSL statt direkt unter Windows.
- Das im GGUF eingebettete Chat-Template wird mit `--jinja` von llama.cpps eigener
  Template-Engine ausgewertet (kein Python, keine Codeausführung).
- Review ist eine Sichtprüfung des Diffs, kein formaler Audit.
