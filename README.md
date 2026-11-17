# The Large Language Model Paradigm Shift: From Determinism to ~~General~~ Probabilistic Intelligence

**Orange County ACM Chapter Presentation & Monograph Package**  
*Date:* November 18, 2026

This repository contains the complete presentation deck, companion monograph, speaker delivery guide, archival media, and programmatic diagram pipeline for the Orange County ACM Chapter technical presentation exploring the 75-year trajectory of Artificial Intelligence—tracing its evolution from symbolic determinism to Statistical Machine Learning, Deep Learning, Large Language Models, and autonomous agentic workflows.

---

## Repository Structure

```text
.
├── .vscode/
│   └── settings.json                # Workspace LaTeX/editor build settings
├── assets/                          # Visual assets: archival media and generated diagrams
│   ├── alphago_match.png            # Lee Sedol vs. DeepMind AlphaGo match (March 2016)
│   ├── dartmouth.jpg                # 1956 Dartmouth Workshop / John McCarthy photo
│   ├── deepblue.jpg                 # IBM Deep Blue hardware photo
│   ├── eliza.png                    # ELIZA terminal transcript (1966)
│   ├── ibm_watson_jeopardy.png      # IBM Watson Jeopardy! exhibition stage (2011)
│   ├── imagenet_grid.jpg            # 5x5 ImageNet (ILSVRC-2012) class sample grid
│   ├── kasparov.jpg                 # Garry Kasparov portrait
│   ├── kasparov_deepblue_match.png  # Garry Kasparov vs. Deep Blue rematch (May 1997)
│   ├── turing.jpg                   # Alan M. Turing portrait
│   └── fig_*.png                    # 13 programmatically generated conceptual figures
│
├── archive/                         # Archived earlier Marp/Typst deck & speaker notes (`amd-ryzen`)
│
├── gemini/                          # Archived reference monograph drafts
│   ├── gemini-01.pdf                # Monograph draft iteration 1
│   ├── gemini-02.pdf                # Monograph draft iteration 2
│   └── gemini-03.pdf                # Reference monograph draft (Oct 31, 2026)
│
├── generate_diagrams.py             # Python script generating all 13 fig_*.png assets
│
├── slides.tex                       # LaTeX Beamer deck (Madrid theme, 16:9, 18 frames)
├── slides.pdf                       # Pre-compiled presentation slides PDF (18 pages)
├── slides.md                        # Synchronized Marp Markdown deck (16:9)
│
├── monograph.tex                    # Companion academic monograph in LaTeX
├── monograph.pdf                    # Pre-compiled companion monograph PDF (50 pages)
│
├── speaker_notes.tex                # LaTeX source for printable 60-minute delivery guide
├── speaker_notes.pdf                # Pre-compiled printable speaker notes PDF (27 pages)
├── speaker_notes.md                 # Markdown 60-minute delivery guide with pacing & Q&A
│
├── GEMINI.md                        # Project workspace instructions & style rules
├── pyproject.toml                   # Python project & dependency manifest (uv / PEP 621)
├── uv.lock                          # Pinned Python dependency lockfile
├── .python-version                  # Python version specification (3.12)
├── .gitignore                       # Ignored caches, virtual environments, and build files
└── README.md                        # Repository overview and build documentation
```

---

## Presentation & Monograph Structure (Paradigms I–IV)

`slides.tex`, `slides.md`, `monograph.tex`, `speaker_notes.tex`, and `speaker_notes.md` follow a synchronized outline organized by how intelligence is constructed across four paradigms:

* **Overview (Section 1 / Slide 1):** Seventy-Five Years of AI Paradigms (`I–IV`)
* **I. Symbolic AI (1950–1997) — Section 2 / Slides 2–5:**
  * Alan Turing & The Imitation Game (1950)
  * 1956 Dartmouth Workshop, Physical Symbol System Hypothesis, Logic Theorist, General Problem Solver (with Means-Ends Analysis control-flow diagram), & McCarthy's Lisp (1958 — full S-expression anatomy of atoms, linked `car`/`cdr` cons-cell pairs, prefix AST trees, homoiconicity, and Python lineage)
  * ELIZA Symbolic Pattern Matching (1966)
  * Structural Limits (Combinatorial Explosion, Feigenbaum's Bottleneck, Polanyi's Paradox, Frame & Qualification Problems, Moravec's Paradox) and the First (1974–1980) & Second (1987–1993) AI Winters
  * Garry Kasparov vs. IBM Deep Blue (1997) — hardware-accelerated deterministic search with a concrete 2-ply chess move walkthrough and Alpha-Beta minimax tree diagram
* **II. Statistical Machine Learning and Feature Engineering (1990s–2011) — Section 3 / Slides 6–7:**
  * Supervised Statistical ML with grounded engineering notation (candidate model family $\mathcal{H}$, Regularized Empirical Risk, Bias–Variance Tradeoff, Logistic Regression, SVMs, Random Forests, Gradient Boosting) & explicit defining equations for manual feature extractors (`SIFT`, `HOG`, `MFCCs`, and `TF-IDF`)
  * IBM Watson on *Jeopardy!* (2011) — DeepQA feature extraction feeding supervised regularized Logistic Regression (and its open-world limits in Watson for Oncology)
* **III. Connectionism and Deep Representation Learning (1958 Roots to 2010s) — Section 4 / Slides 8–12:**
  * Frank Rosenblatt's Perceptron (1958, $\hat{y} = \Theta(w^\top x + b)$) & the Minsky–Papert XOR Impasse (1969)
  * Gradient Descent & Backpropagation (1986) — defined gradient ($\nabla$), Hadamard product ($\odot$), and chain-rule notation across the unified logits $z \rightarrow$ Softmax $p \rightarrow$ Cross-Entropy error residual $(p - e_y) \rightarrow$ backprop $\rightarrow$ Adam/AdamW loop, plus 2D $(x,y)$ coordinate graphs for `ReLU`, `GELU`, and `SiLU` activations
  * AlexNet (2012, ImageNet 1,000 classes at 224x224x3 RGB), ResNet (2015), & the Shift to Unsupervised/Self-Supervised Learning (autoregressive CLM, masked reconstruction $x_{\setminus\mathcal{M}}$, and InfoNCE contrastive matching)
  * Core Deep Learning Architectures (CNNs as sliding $k \times k$ stencils, RNNs/LSTMs with gated cell-state highway $c_t$, GANs as Forger $G$ vs. Art Detective $D$, Deep RL) & **DeepMind's AlphaGo vs. Lee Sedol** (March 2016 — Policy/Value CNNs $p_\sigma(a \mid s)$ and $v_\theta(s)$, PUCT MCTS, Move 37 & Move 78, dedicated monograph Subsection 4.5)
  * Word Vectors (Firth's Distributional Hypothesis, Word2Vec, GloVe) & Sequence-to-Sequence Models (2013–2014)
* **IV. Transformers, GPU Scaling Laws, and Autonomous Agents (2017–2026+) — Section 5 / Slides 13–16:**
  * Twin Foundational Technologies (**Transformers & GPUs**): The 2017 Transformer Breakthrough (*"Attention Is All You Need"* — Scaled Dot-Product Attention $\mathrm{softmax}(QK^\top/\sqrt{d_k} + M)V$ over $n$-token sequences, Multi-Head Self-Attention, RoPE, FlashAttention, KV-Cache) co-designed for parallel GPU Tensor Cores
  * GPU Power-Law & Chinchilla Scaling Laws ($C \approx 6ND$, $D^* \approx 20N^*$, inference overtraining) + Emergent Abilities in GPT-3+
  * Release of ChatGPT (Nov 2022) & Post-Training Alignment (SFT reference policy $\pi_{\text{ref}}$, Reward Modeling, RLHF via PPO & DPO)
  * From Chatbots to Autonomous Agentic Workflows (Chain-of-Thought, ReAct, Toolformer, MCP, RLVR, compounding step error & prompt injection safety)
* **Epilogue / Conclusion (Section 6 / Slide 17):**
  * Cross-paradigm synthesis of all four shifts (`I–IV`, including Rich Sutton's *The Bitter Lesson* in Table 3 and comparative synthesis Table 4 in Section 6.1)
  * Duality of non-determinism ($y = f(x)$ vs. $y \sim P_\theta(y \mid x, T)$), hallucinations as a built-in consequence of probabilistic continuation, and why AI's future direction is a **Neuro-Symbolic Synthesis** combining probabilistic proposers with symbolic verifiers and search harnesses (Sections 6.2–6.3)

---

## File Contents & Purpose

### 1. Presentation Decks & Delivery
* **`slides.tex` & `slides.pdf`**: Primary 18-frame LaTeX Beamer presentation (`aspectratio=169`, `Madrid` theme) with an ACM color palette, visual-focused diagrams, TikZ flowcharts, and archival photographs.
* **`slides.md`**: Synchronized [Marp](https://marp.app/) Markdown slide deck (`16:9` aspect ratio) mirroring `slides.tex`.
* **`speaker_notes.tex`, `speaker_notes.pdf`, & `speaker_notes.md`**: Synchronized 60-minute delivery manual (50 minutes presentation + 10 minutes Q&A) with pacing table, talking points, slide transitions, and anticipated audience Q&A aligned with the visual slides and full monograph equations.

### 2. Companion Monograph & Reference Drafts
* **`monograph.tex` & `monograph.pdf`**: 50-page companion monograph containing an architectural and applied-mathematical survey with synchronized notation, inline TikZ diagrams (Dartmouth arc, GPS Means-Ends Analysis flowchart, Lisp cons-cell/AST diagram, Deep Blue Alpha-Beta chess tree, `ReLU`/`GELU`/`SiLU` 2D coordinate plots, CNN sliding-window convolution trace, LSTM gate/bottleneck diagram, and GAN minimax game loop), exact `[H]` figure/table placement with styled captions, complexity/comparison tables, and bibliographic references.
* **`gemini/`**: Previous monograph reference iterations (`gemini-01.pdf`, `gemini-02.pdf`, `gemini-03.pdf`).

### 3. Diagram Generation & Visual Assets (`generate_diagrams.py`, `assets/`)
* **`generate_diagrams.py`**: Python script using `matplotlib` and `numpy` that deterministically renders all 13 `fig_*.png` diagrams into `assets/`:
  * `fig_paradigm_timeline.png`: High-level 1950–2026+ four-paradigm chronology
  * `fig_turing_test.png`: Alan Turing's 1950 Imitation Game teleprinter setup
  * `fig_statistical_ml.png`: Feature-engineered supervised ML pipeline & SVM hyperplane
  * `fig_perceptron.png`: Single-layer Rosenblatt Perceptron & 1969 XOR non-separability
  * `fig_backprop_gd.png`: Gradient descent surface & multi-layer backpropagation flow
  * `fig_alexnet_shift.png`: ImageNet error drop (AlexNet/ResNet) vs. self-supervised scaling
  * `fig_cnn_rnn_gan.png`: CNN, RNN/LSTM, and GAN architectural comparison
  * `fig_embeddings_seq2seq.png`: Word2Vec vector arithmetic & Seq2Seq context bottleneck
  * `fig_transformer.png`: Scaled Dot-Product Attention & Transformer Block architecture
  * `fig_scaling_emergence.png`: Power-law compute scaling vs. emergent phase transitions
  * `fig_rlhf_chatgpt.png`: Four-stage post-training RLHF alignment pipeline (SFT, RM, PPO/DPO)
  * `fig_agentic_workflows.png`: Open-loop chatbot vs. closed-loop agentic ReAct workflow
  * `fig_determinism_shift.png`: Classical deterministic computing vs. stochastic LLM sampling
* **`assets/` archival & dataset media**: `turing.jpg`, `dartmouth.jpg`, `eliza.png`, `kasparov.jpg`, `deepblue.jpg`, `kasparov_deepblue_match.png`, `ibm_watson_jeopardy.png`, `imagenet_grid.jpg`, and `alphago_match.png`.

---

## How to Build & Re-generate

### Python Environment (Diagram Generator)
This project uses [`uv`](https://github.com/astral-sh/uv) for reproducible Python dependency management.

```bash
# Install pinned Python dependencies into .venv:
uv sync

# Regenerate all 13 fig_*.png diagrams in assets/:
uv run python generate_diagrams.py
```

### Compiling LaTeX Documents
To compile the Beamer slides, companion monograph, or printable speaker notes from source (note: `tectonic` and `pdflatex` are system binaries, not Python packages, so they are installed outside `uv`):

```bash
# Option A: Install tectonic into ~/.local/bin (no sudo required):
mkdir -p ~/.local/bin && cd ~/.local/bin && curl --proto '=https' --tlsv1.2 -fsSL https://drop-sh.fullyjustified.net | sh

# Compile with tectonic:
tectonic slides.tex
tectonic monograph.tex
tectonic speaker_notes.tex

# Option B: Install traditional pdflatex on Ubuntu/WSL:
sudo apt-get update && sudo apt-get install -y texlive-latex-base texlive-latex-extra texlive-pictures texlive-science

# Compile with pdflatex:
pdflatex slides.tex && pdflatex slides.tex
pdflatex monograph.tex && pdflatex monograph.tex
pdflatex speaker_notes.tex && pdflatex speaker_notes.tex
```

### Rendering Legacy Marp Slides (Optional)
```bash
npx @marp-team/marp-cli@latest slides.md --pdf --allow-local-files -o slides.pdf
```
