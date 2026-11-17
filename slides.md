---
marp: true
theme: default
paginate: true
size: 16:9
title: "The Large Language Model Paradigm Shift: From Determinism to ~~General~~ Probabilistic Intelligence"
author: "Johnny Lin, PhD — Orange County ACM Chapter"
style: |
  section {
    font-family: 'Inter', 'Helvetica Neue', Arial, sans-serif;
    background-color: #f8fafc;
    color: #0f172a;
    padding: 36px 50px;
  }
  h1 {
    color: #1e3a8a;
    font-size: 1.85em;
    margin-bottom: 0.2em;
  }
  h2 {
    color: #2563eb;
    font-size: 1.35em;
    margin-top: 0;
  }
  ul {
    font-size: 1.05em;
    line-height: 1.45;
  }
  img {
    border-radius: 8px;
  }
---

# The Large Language Model Paradigm Shift
## From Determinism to ~~General~~ Probabilistic Intelligence

**Johnny Lin, PhD**  
*Orange County ACM Chapter*  
**November 18, 2026**

---

# 1. Seventy-Five Years of AI Paradigms

![w:980](assets/fig_paradigm_timeline.png)

- **The Core Shift (I → IV):** Moving from hand-coded rules and manual features to learned representations and scaled self-supervision
- **Paradigm IV Foundation:** Powered by **Transformers & GPUs** — turning next-token prediction into reasoning and autonomous agents

---

# 2. Alan Turing & The Imitation Game (1950)
### I. Symbolic AI (1950–1997) — Framing the Behavioral Goal

![bg right:36% fit](assets/turing.jpg)

![w:660](assets/fig_turing_test.png)

- *"Can machines think?"* — **Mind (1950)**
- Text-only teleprinter isolates **language as intelligence**
- Anticipated learning via a trainable **"child machine"**

---

# 3. Dartmouth Workshop: Coining "Artificial Intelligence" (1956)
### I. Symbolic AI (1950–1997) — Formal Axioms & Logic Trees

![bg right:36% fit](assets/dartmouth.jpg)

```mermaid
flowchart TB
    A["1956 Dartmouth Workshop (McCarthy, Minsky, Shannon, Rochester)"] --> B["Physical Symbol System Hypothesis (Newell & Simon)"]
    B --> C["Logic Theorist (1956), GPS (1957) & McCarthy's Lisp (1958)"]
    C --> D["Combinatorial Explosion → AI Winters (1974, 1987)"]
```

- *"Every aspect of learning or any other feature of intelligence can in principle be so precisely described that a machine can be made to simulate it."*
- **Limits:** Combinatorial explosion, Moravec's Paradox & brittle Expert Systems

---

# 4. ELIZA: Symbolic Pattern Matching (1966)
### I. Symbolic AI (1950–1997) — Track 1: Hand-Coded Rules in Language

![bg right:46% fit](assets/eliza.png)

- **Joseph Weizenbaum (MIT, 1966):** `DOCTOR` script using Lisp-style list rules
- **Zero Comprehension:** Keyword matching & pronoun swaps — no world model or learning
- **The ELIZA Effect:** Humans project empathy onto fluent text

```text
Decomp: (0 YOU 0 ME)
Reassm: (WHAT MAKES YOU THINK I 3 YOU?)
```

---

# 5. Garry Kasparov vs. IBM Deep Blue (1997)
### I. Symbolic AI (1950–1997) — Track 2: Brute-Force Logic Trees in Chess

![bg right:46% fit](assets/kasparov_deepblue_match.png)

- **May 1997:** Defeated World Champion Garry Kasparov (3.5–2.5)
- **Hardware Scale:** 30-node RS/6000 SP + **480 custom VLSI chips** (200M pos/sec)
- **Apex of Symbolic Search:** Deep $\alpha$-$\beta$ minimax trees + 8,000 hand-tuned rules
- **Closed-World Ceiling:** Zero learning; zero transfer outside $8 \times 8$ chess

---

# 6. Supervised Statistical Machine Learning (1990s–2000s)
### II. Statistical ML (1990s–2011) — Hand-Crafted Features + Supervised Classifiers

![w:980](assets/fig_statistical_ml.png)

- **Statistical ML Recipe:** Fit decision boundaries on labeled data via Empirical Risk & Bias–Variance balance
- **Core Tooling:** Logistic Regression, SVMs (Kernel Trick), Random Forests & Gradient Boosting
- **The Bottleneck:** Relied on manual human feature engineering (SIFT, HOG, MFCCs, TF-IDF)

---

# 7. IBM Watson Wins *Jeopardy!* (2011)
### II. Statistical ML (1990s–2011) — Supervised Feature Engineering Applied to Open Language

![bg right:46% fit](assets/ibm_watson_jeopardy.png)

- **February 2011:** Defeated Ken Jennings & Brad Rutter ($77,147)
- **DeepQA Pipeline:** 500+ hand-crafted features fed into **Logistic Regression** ($P(\text{correct})$)
- **Compute:** 2,880 POWER7 cores, 15 TB RAM (200M offline pages)
- **Ceiling of II:** 4 years to craft 100+ modules; struggled on messy clinical notes (Watson for Oncology)

---

# 8. Neural Origins: Rosenblatt Perceptron (1958)
### III. Deep Learning (1958 Roots → 2010s) — Learning Features via Artificial Neurons (1958–1969)

![w:980](assets/fig_perceptron.png)

- **Connectionist Origin (1958):** Learned weights directly from raw inputs, bypassing rules (I) & manual features (II)
- **Minsky & Papert (*Perceptrons*, 1969):** Proved single-layer nets cannot separate **XOR**
- **Decade-Long Freeze:** Complex features required training **multi-layer** networks

---

# 9. Gradient Descent & Backpropagation (1986)
### III. Deep Learning (1958 Roots → 2010s) — Multi-Layer Credit Assignment (1986)

![w:980](assets/fig_backprop_gd.png)

- **End-to-End Loop:** Multi-layer neurons → Softmax probabilities → Cross-Entropy loss
- **Backpropagation (Werbos 1974; Rumelhart et al. 1986):** Chain-rule credit assignment in one backward pass
- **Engine of III & IV:** Smooth activations (ReLU, GELU, SiLU) + **SGD / AdamW** train CNNs through LLMs

---

# 10. AlexNet (2012) & Shift to Unsupervised/Self-Supervised Learning
### III. Deep Learning (1958 Roots → 2010s) — The 2012 GPU & ImageNet Breakthrough

![w:680](assets/fig_alexnet_shift.png) ![w:300](assets/imagenet_grid.jpg)

- **AlexNet (2012):** 1.2M images (1,000 classes) on 2 GPUs: **25.8% → 15.3%** (ResNet: **3.57%**)
- **Self-Supervised Shift:** Raw data serves as its own label (next-token, masked, contrastive)
- **Breaking the Label Wall:** Scaled from $10^6$ human labels to **trillions of web tokens**

---

# 11. Core Deep Learning Architectures & AlphaGo
### III. Deep Learning (1958 Roots → 2010s) — Spatial, Sequential, Generative & Deep RL (2012–2016)

![w:650](assets/fig_cnn_rnn_gan.png) ![w:340](assets/alphago_match.png)

- **CNNs (LeCun):** Sliding weight-shared filters for translation-equivariant vision
- **RNNs / LSTMs:** Gated sequence memory — bottlenecked by $O(T)$ serial steps
- **GANs (Goodfellow 2014):** Forger vs. Detective adversarial game for synthetic data
- **Deep RL & AlphaGo (2016):** Policy/value CNNs + MCTS beat Lee Sedol 4–1 (**Move 37**)

---

# 12. Word Vectors & Sequence-to-Sequence Models (2013–2014)
### III. Deep Learning (1958 Roots → 2010s) — Continuous Word Vectors & RNN Bottleneck (2013–2014)

![w:980](assets/fig_embeddings_seq2seq.png)

- **Distributional Geometry (Word2Vec 2013, GloVe 2014):** Continuous context vectors
- **Seq2Seq Bottleneck (2014):** Compressing entire sentences into one fixed vector $c$ loses context
- **Bridge to 2017:** Bahdanau Attention (2015) dynamically aligned source tokens

---

# 13. Transformers: *"Attention Is All You Need"* (2017)
### IV. LLMs & Agents (2017–2026+) — Foundational Technology: Transformers + GPU Parallelism (2017)

![w:980](assets/fig_transformer.png)

- **Self-Attention (Vaswani et al., 2017):** Parallel all-to-all token attention ($O(1)$ path length)
- **Transformers + GPUs:** Matrix multiplies saturate Tensor Cores (FlashAttention, KV-Cache)
- **Paradigm III Engine:** Trained end-to-end via Softmax, Cross-Entropy, Backprop & AdamW

---

# 14. GPU Scaling Laws & Emergent Intelligence
### IV. LLMs & Agents (2017–2026+) — Foundational Technology: GPU Compute Scaling & Emergence (2020+)

![w:980](assets/fig_scaling_emergence.png)

- **Power-Law & Chinchilla Scaling:** Loss falls predictably across compute, parameters, and tokens
- **Emergence (GPT-3 175B, Wei et al. 2022):** In-context learning, code & reasoning spike
- **"More Is Different":** Quantitative GPU scaling unlocked qualitative capability leaps

---

# 15. Release of ChatGPT & Human-Feedback Alignment (Nov 2022)
### IV. LLMs & Agents (2017–2026+) — Post-Training Alignment via RLHF (Nov 2022)

![w:980](assets/fig_rlhf_chatgpt.png)

- **Base LLM vs. Assistant:** Base predictors autocomplete web text rather than follow intent
- **Alignment Pipeline (InstructGPT / ChatGPT):** SFT + Reward Model + RLHF (PPO / DPO)
- **Global Inflection Point:** Reached 100M monthly users within two months

---

# 16. From Chatbots to Autonomous Agentic Workflows
### IV. LLMs & Agents (2017–2026+) — Closed-Loop Reasoning, Tools & Verification (2023–2026+)

![w:980](assets/fig_agentic_workflows.png)

- **Chain-of-Thought (CoT):** Allocates test-time compute to step-by-step deliberation ("System 2")
- **Closed-Loop ReAct (Toolformer, MCP):** Think → Act (Tools/Code) → Observe → Verify
- **RLVR & Guardrails:** Verifiers check multi-step logic; sandboxes curb error & injection

---

# 17. Epilogue: From Determinism to Probabilistic Intelligence
### Synthesis Across All Four Paradigms (1950–2026+)

![w:980](assets/fig_determinism_shift.png)

- **Determinism → Sampling:** Hand-coded $y = f(x)$ to learned $y \sim P_\theta(y \mid x)$ (*Bitter Lesson*)
- **Structural Hallucinations:** Next-token likelihood $\neq$ truth; lossy memory & snowballing
- **Neuro-Symbolic Future:** Probabilistic proposers wrapped inside deterministic verifiers
