# Setup-Log Loyal 6GB

Stand: 17.12.2026. Reproduzierbare Dokumentation aller Schritte bis zum ersten Build.

## Ausgangslage

- Windows 11, PowerShell 5.1 (kennt kein `&&` → Befehle mit `;` trennen)
- GPU: RTX 4070, 12 GB VRAM, Treiber 610.88, unterstützt CUDA bis 13.3
- Desktop-Apps belegen ~1,9 GB VRAM → real ~10 GB frei
- RTX 3090 noch nicht verbaut
- Vorhanden: LM Studio, Ollama (für Loyal ungeeignet, siehe Entscheidungen)

## Entscheidungen

**Gepatchter llama.cpp statt LM Studio/Ollama:** Loyal speichert die Gewichte
in einer rotierten Basis. Stock-Runtimes laden die Datei evtl., rechnen aber
falsch → unfairer Vergleich. Patch und Base-Commit liegen im HF-Repo.

**WSL2 statt nativem Windows-Build:** Kein MSVC-Setup nötig, Build wie in der
Model Card, Benchmark-Tools laufen unter Linux reibungsloser.

**CUDA Toolkit exakt 13.3:** Treiber kann maximal 13.3, ein neueres Toolkit
würde nicht lauffähige Binaries erzeugen. NVIDIA-Repo statt Ubuntu-Paket
`nvidia-cuda-toolkit`, weil Letzteres Treiber-Bibliotheken mitziehen kann,
die unter WSL die Windows-Durchreichung überdecken.

**Python 3.12 via uv statt System-Python 3.14:** Python beeinflusst die
Messwerte nicht; 3.12 vermeidet fehlende Wheels bei Benchmark-Tools.

**Speicherorte:** Repo auf Windows (`C:\Users\tsinn\VSCode\Repos\loyal_6b`),
schwere Dateien im schnellen Linux-Dateisystem: `~/llama.cpp`, `~/models`,
`~/venvs/loyal6b`.

**LF-Zeilenenden:** `.gitattributes` mit `* text=auto eol=lf`, da Skripte
und `.env` in WSL von bash gelesen werden.

**Zwei Builds vom selben Commit:** Der Patch ändert CUDA-Kerne (u. a.
`mmvq.cu`). Gepatchter Build nur für Loyal, Stock-Build für Bonsai/Qwen.
Gegenprobe: Bonsai auf beiden Builds muss identische Werte liefern.

## Schritt 1 – System prüfen (PowerShell)

```powershell
nvidia-smi
wsl -l -v                          # Ubuntu, WSL-Version 2
wsl -d Ubuntu -- nvidia-smi        # GPU in WSL sichtbar
wsl -d Ubuntu -- bash -lc "cat /etc/os-release | head -4"   # Ubuntu 26.04.1 LTS
```

Ergebnis: GPU-Durchreichung funktioniert. In Ubuntu vorhanden: git 2.53,
gcc 15.2. Es fehlten nvcc und cmake.

## Schritt 2 – Build-Werkzeuge & CUDA (Ubuntu)

```bash
sudo apt update && sudo apt install -y build-essential cmake wget
cd ~ && wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2604/x86_64/cuda-keyring_1.1-1_all.deb
sudo dpkg -i cuda-keyring_1.1-1_all.deb && sudo apt update
sudo apt install -y cuda-toolkit-13-3
```

Ergebnis: cmake 4.2.3, CUDA 13.3 (`/usr/local/cuda/bin/nvcc`, V13.3.73).
Wichtig: In WSL **keinen** Linux-Grafiktreiber installieren.

## Schritt 3 – Git-Repo (PowerShell)

```powershell
cd C:\Users\tsinn\VSCode\Repos\loyal_6b; git init
git add .env.example .gitignore README.md docs; git commit -m "Projektstart"
Set-Content -Path .gitattributes -Value "* text=auto eol=lf" -Encoding ascii
git add .gitattributes; git add --renormalize .; git commit -m "LF erzwingen"
```

## Schritt 4 – Python-Umgebung (WSL)

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh          # uv 0.13.17
~/.local/bin/uv venv --python 3.12 ~/venvs/loyal6b       # Python 3.12.16
~/.local/bin/uv pip install --python ~/venvs/loyal6b/bin/python huggingface_hub
```

Ergebnis: `hf` CLI 2.7.0 in der venv.

## Schritt 5 – Modell laden & prüfen (WSL)

```bash
mkdir -p ~/models && cd ~/models
~/venvs/loyal6b/bin/hf download LoyalAI/loyal-6gb --local-dir loyal-6gb
cd ~/models/loyal-6gb && sha256sum -c SHA256SUMS
```

Ergebnis: `loyal-6gb.gguf` mit 6.163.839.520 Bytes, Prüfsumme **OK**.
Ordner `runtime/` enthält Base-Commit und Patch. Dauer ~33 min ohne HF-Token.

## Schritt 6 – llama.cpp patchen & bauen (WSL)

```bash
cd ~ && git clone https://github.com/ggml-org/llama.cpp && cd llama.cpp
git checkout $(cat ~/models/loyal-6gb/runtime/llama-cpp-base-commit.txt)
git apply --check ~/models/loyal-6gb/runtime/llama-cpp-explicit-post.patch
git apply ~/models/loyal-6gb/runtime/llama-cpp-explicit-post.patch
cmake -B build -DGGML_CUDA=ON -DCMAKE_CUDA_COMPILER=/usr/local/cuda/bin/nvcc \
      -DCMAKE_CUDA_ARCHITECTURES=89
cmake --build build -j 8 --target llama-server llama-cli llama-bench llama-perplexity
```

Base-Commit: `1f1e6cb26a478c772d8d1c1d456f62ecd1a3be6c` (01.12.2026).
Patch: 9 Dateien, +199 / −7 Zeilen, u. a. `ggml-cuda/convert.cu`,
`ggml-cuda/mmvq.cu`, `llama-model.cpp`, `llama-graph.cpp`.

Ergebnis: Build 12886, `--list-devices` → CUDA0 RTX 4070 (11.092 MiB frei).

## Schritt 7 – Smoke-Test (WSL)

```bash
./build/bin/llama-server --model ~/models/loyal-6gb/loyal-6gb.gguf --alias loyal \
  --ctx-size 32768 --gpu-layers 99 --flash-attn on --jinja \
  --reasoning-format deepseek --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0 \
  --presence-penalty 1.5 --host 127.0.0.1 --port 8080
```

Web-UI unter Windows: http://localhost:8080

Ergebnis (Einzeltest, kein Benchmark):
- Ladezeit ~3,5 s, Server-Default `n_slots = 4`, reasoning preserve aktiv
- Generierung **35,65 tk/s** → läuft vollständig auf der GPU
- Antwort flüssig auf Deutsch, Kernaussage (−1/0/+1) korrekt,
  Rest der Erklärung eher vage

## Offen

- [x] Build abschließen, Smoke-Test mit `llama-server` (ctx 32768)
- [ ] Stock-Build `~/llama.cpp-stock` vom selben Commit
- [ ] Bonsai 2 27B und Qwen 3.8 27B (IQ2_M, Q4_K_M) laden
- [ ] Gegenprobe Patch-Einfluss mit Bonsai
- [ ] Benchmarks gemäß `docs/benchmark_plan.md`

## Stolpersteine

- PowerShell 5.1: `&&` ungültig → `;` verwenden
- PowerShell wertet `$(...)` in doppelten Anführungszeichen selbst aus →
  komplexe Befehle direkt in der Ubuntu-Shell ausführen
- `/mnt/c` ist aus WSL langsam → Modelle und Builds ins Linux-Home
- Ohne `HF_TOKEN` drosselt Hugging Face Downloads (~4–5 MB/s)
