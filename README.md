# The Large Language Model Paradigm Shift: From Determinism to ~~General~~ Probabilistic Intelligence

**Orange County ACM Chapter Presentation & Monograph Package**  
*Date:* November 18, 2026

This repository contains the complete presentation materials, companion monograph, speaker delivery guide, and asset generation pipeline for the Orange County ACM Chapter technical presentation exploring the 75-year trajectory of Artificial Intelligence—tracing its evolution from symbolic determinism to contemporary Large Language Models and agentic workflows.

---

## Repository Structure

```text
.
├── assets/                  # Visual assets: historical photos and generated diagrams
│   ├── dartmouth.jpg        # 1956 Dartmouth Summer Research Project on AI
│   ├── deepblue.jpg         # IBM Deep Blue hardware
│   ├── eliza.png            # ELIZA symbolic chatterbot interface (1966)
│   ├── ibm_watson_jeopardy.png # IBM Watson Jeopardy! broadcast with Ken Jennings (2011)
│   ├── kasparov.jpg         # Garry Kasparov portrait
│   ├── kasparov_deepblue_match.png # Garry Kasparov vs. Deep Blue May 1997 rematch
│   ├── turing.jpg           # Alan Turing portrait
│   └── fig_*.png            # Programmatically generated conceptual & architectural figures
│
├── gemini/                  # Archived reference monograph iterations and imported PDFs
│   ├── gemini-01.pdf        # Monograph draft iteration 1 (18 pages)
│   ├── gemini-02.pdf        # Monograph draft iteration 2 (19 pages)
│   └── gemini-03.pdf        # Comprehensive reference monograph (20 pages, Oct 31, 2026)
│
├── generate_diagrams.py     # Python script to generate all conceptual figures in assets/
│
├── slides.md                # Marp Markdown presentation deck (16:9 aspect ratio)
├── slides.tex               # LaTeX Beamer presentation deck (Madrid theme, 16:9)
├── slides.pdf               # Pre-compiled presentation slides PDF
│
├── monograph.tex            # In-depth academic companion monograph in LaTeX
├── monograph.pdf            # Pre-compiled companion monograph PDF
│
├── speaker_notes.md         # 60-minute delivery guide with slide-by-slide pacing and Q&A prep
├── speaker_notes.tex        # LaTeX source for printable speaker delivery notes
├── speaker_notes.pdf        # Ready-to-print speaker delivery guide PDF
│
├── pyproject.toml           # Python project definition and dependency manifest (uv/PEP 621)
├── uv.lock                  # Pinned dependency lockfile
├── .python-version          # Python version specification (3.12)
├── .gitignore               # Ignored build artifacts, caches, and virtual environments
└── README.md                # Repository overview and documentation
```

---

## File Contents & Purpose

### 1. Presentation Decks & Delivery
* **`slides.md`**: Presentation slides written in [Marp](https://marp.app/) Markdown format. Includes styling, custom colors, layouts, and slide-by-slide pacing markers.
* **`slides.tex`**: Full LaTeX Beamer presentation version (`aspectratio=169`, `Madrid` theme) with customized ACM color palette.
* **`slides.pdf`**: Ready-to-present, pre-compiled PDF export of the slides.
* **`speaker_notes.md`**: A comprehensive delivery manual for a 60-minute session (50 minutes keynote + 10 minutes Q&A), detailing timing benchmarks, speaker scripts, key points, slide transitions, and anticipated audience questions.

### 2. Companion Monograph & Reference Iterations
* **`monograph.tex`**: A publication-grade companion article documenting the historical transitions, mathematical formulations (gradient descent, backpropagation, self-attention, RLHF), and theoretical underpinnings of the paradigm shift.
* **`monograph.pdf`**: Pre-compiled PDF monograph formatted for distribution or printing.
* **`gemini/`**: Directory containing previous reference monograph iterations and imported PDFs:
  * `gemini-01.pdf`: Monograph draft iteration 1 (18 pages)
  * `gemini-02.pdf`: Monograph draft iteration 2 (19 pages)
  * `gemini-03.pdf`: Comprehensive reference monograph on the evolution of machine intelligence (20 pages, dated October 31, 2026)

### 3. Diagram Generation & Visual Assets
* **`generate_diagrams.py`**: A Python script using `matplotlib` and `numpy` that deterministically renders all architectural diagrams:
  * `fig_turing_test.png`: The Imitation Game configuration
  * `fig_perceptron.png`: Single-layer Rosenblatt Perceptron architecture
  * `fig_statistical_ml.png`: Feature engineering vs. classifier workflow
  * `fig_backprop_gd.png`: Loss surface optimization and backpropagation flow
  * `fig_alexnet_shift.png`: Self-supervised representations vs. hand-crafted features
  * `fig_cnn_rnn_gan.png`: Deep learning architectural archetypes
  * `fig_embeddings_seq2seq.png`: Dense vector semantics and encoder-decoder alignment
  * `fig_transformer.png`: Multi-Head Scaled Dot-Product Self-Attention mechanics
  * `fig_scaling_emergence.png`: Chinchilla scaling laws and emergent capabilities
  * `fig_rlhf_chatgpt.png`: Three-phase RLHF alignment pipeline (SFT, Reward Model, PPO)
  * `fig_agentic_workflows.png`: Tool use, planning, memory, and autonomous agency
  * `fig_determinism_shift.png`: Classical programming vs. probabilistic model inference
  * `fig_paradigm_timeline.png`: High-level 1950–2026 milestone chronology
* **`assets/`**: Contains the generated diagram images plus curated historical archival photographs.

---

## How to Build & Re-generate

### Python Environment (Diagram Generator)
This project uses [`uv`](https://github.com/astral-sh/uv) for fast, reproducible Python dependency management.

To regenerate all diagrams:
```bash
# Run the diagram generator using uv:
uv run python generate_diagrams.py
```
*(Alternatively, using standard virtualenv: `pip install matplotlib numpy` then `python generate_diagrams.py`)*

### Compiling LaTeX Documents
To compile the Beamer presentation or companion monograph from source:

```bash
# Using tectonic (standalone engine installed locally):
tectonic slides.tex
tectonic monograph.tex
tectonic speaker_notes.tex

# Or using traditional pdflatex:
pdflatex slides.tex && pdflatex slides.tex
pdflatex monograph.tex && pdflatex monograph.tex
pdflatex speaker_notes.tex && pdflatex speaker_notes.tex
```

### Rendering Marp Slides (Optional)
If using the Marp CLI to compile `slides.md` into PDF or HTML:
```bash
npx @marp-team/marp-cli@latest slides.md --pdf --allow-local-files -o slides.pdf
```

