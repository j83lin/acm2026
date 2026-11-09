---
marp: true
theme: default
paginate: true
size: 16:9
title: "The Large Language Model Paradigm Shift: From Determinism to General Intelligence"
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
## From Determinism to General Intelligence

**Johnny Lin, PhD**  
*Orange County ACM Chapter*  
**November 18, 2026**

*60-Minute Technical Survey: Symbolic Logic $\rightarrow$ Statistical Learning $\rightarrow$ Deep Networks $\rightarrow$ Emergent Agentic AI*

---

# 1. Seventy-Five Years of AI Paradigms

![w:950](assets/fig_paradigm_timeline.png)

- **1950s–1980s:** Hand-coded rules & deterministic logic
- **1990s–2000s:** Statistical boundaries & feature engineering
- **2010s:** Deep representation learning on GPUs
- **2017–2026+:** Self-attention, scaling laws, RLHF & autonomous agents

---

# 2. Alan Turing & The Imitation Game (1950)

![bg right:36% fit](assets/turing.jpg)

![w:620](assets/fig_turing_test.png)

- *"Can machines think?"* — **Mind (1950)**
- Replaces metaphysical debate with an **operational behavioral test**
- Text-only teleprinter separates **cognitive function** from physical form

---

# 3. Dartmouth Workshop: Coining "Artificial Intelligence" (1956)

![bg right:38% fit](assets/dartmouth.jpg)

```mermaid
flowchart LR
    A["1956 Dartmouth Proposal\n(McCarthy, Minsky, Shannon, Rochester)"] --> B["Physical Symbol System\nHypothesis"]
    B --> C["Logic Theorist (1956)\n& General Problem Solver"]
    C --> D["Combinatorial Explosion\n& First AI Winter (1974)"]
```

- **Founding Premise:** Every aspect of learning can be precisely described for a machine to simulate
- **Strength:** Formal theorem proving & symbolic manipulation
- **Fatal Flaw:** Real-world commonsense defies brittle axiomatic rules

---

# 4. ELIZA: Symbolic Pattern Matching (1966)

![bg right:46% fit](assets/eliza.png)

- **Joseph Weizenbaum (MIT, 1966):** `DOCTOR` Rogerian psychotherapist script
- **Zero comprehension:** Deterministic regex-style keyword decomposition & pronoun reflection
- **The ELIZA Effect:** Humans instinctively project empathy and intent onto fluent text

```text
Rule:  (0 YOU 0 ME)
Trans: (WHAT MAKES YOU THINK I 3 YOU?)
```

---

# 5. The Rosenblatt Perceptron & Connectionism (1958)

![w:960](assets/fig_perceptron.png)

- **Frank Rosenblatt (1958):** Hardware linear threshold neuron $\hat{y} = \mathbb{I}(w^\top x + b > 0)$
- **Minsky & Papert (*Perceptrons*, 1969):** Single-layer networks cannot solve **XOR**
- Froze neural network funding for over a decade

---

# 6. Garry Kasparov vs. IBM Deep Blue (1997)

![bg right:45% fit](assets/kasparov_deepblue_match.png)

- **May 1997:** First computer system to defeat a reigning World Chess Champion (3.5–2.5)
- **480 custom VLSI chess chips:** Searched **200 million positions/sec**
- **Pinnacle of Symbolic Search:** Alpha-beta pruning + hand-tuned evaluation weights
- **Closed-World Triumph:** Zero learning, zero transfer outside $8 \times 8$ chess

---

# 7. Statistical Machine Learning (1990s–2000s)

![w:960](assets/fig_statistical_ml.png)

- **Shift from Logic to Probability:** Vapnik's **SVMs**, Breiman's **Random Forests**, Boosting
- **Empirical Risk Minimization:** $\min_f \frac{1}{N}\sum \mathcal{L}(f(x_i), y_i) + \lambda \Omega(f)$
- **The Bottleneck:** Relied on **human-crafted features** (SIFT, HOG, TF-IDF)

---

# 8. IBM Watson Wins *Jeopardy!* (2011)

![bg right:45% fit](assets/ibm_watson_jeopardy.png)

- **February 2011:** Defeated champions **Ken Jennings** & **Brad Rutter** ($77,147)
- **DeepQA Architecture:** 100+ parallel feature engines + **Logistic Regression** meta-ranker
- **2,880 POWER7 cores (15 TB RAM):** Bridge between symbolic NLP and statistical ML
- Still **not end-to-end differentiable**

---

# 9. Gradient Descent & Backpropagation

![w:960](assets/fig_backprop_gd.png)

- **The Engine of Representation Learning:** Replaces hand-crafted features with end-to-end optimization
- **Rumelhart, Hinton, & Williams (1986):** Reverse-mode automatic differentiation via the multivariable chain rule
- **The Core of AlexNet & LLMs:** Computes exact credit assignment $\nabla_\theta \mathcal{L}$ across deep layers in $\mathcal{O}(\text{forward pass})$ time

---

# 10. AlexNet (2012) & The Shift to Self-Supervised Learning

![w:960](assets/fig_alexnet_shift.png)

- **AlexNet (Krizhevsky, Sutskever, Hinton 2012):** Slashed ImageNet error from **25.8% $\rightarrow$ 15.3%** on two GTX 580 GPUs
- **How Unsupervised/Self-Supervised Overtook Supervised:**
  - Human labels plateau at $10^6$–$10^7$ samples
  - **Self-supervision** turns raw text/images into labels ($P(x_t \mid x_{<t})$), unlocking **trillions of tokens**

---

# 11. Deep Learning Architectures: CNNs, RNNs & GANs

![w:980](assets/fig_cnn_rnn_gan.png)

- **CNNs (LeCun):** Spatial weight sharing & hierarchical visual features
- **RNNs / LSTMs (Hochreiter & Schmidhuber):** Sequential memory—hampered by $O(T)$ serial bottleneck
- **GANs (Goodfellow 2014):** Adversarial minimax game $\min_G \max_D V(D,G)$ for high-fidelity synthesis

---

# 12. Word Vectors & Sequence-to-Sequence Models (2013–2014)

![w:960](assets/fig_embeddings_seq2seq.png)

- **Word2Vec (Mikolov 2013) & GloVe:** Language becomes continuous vector geometry
- **Seq2Seq (Sutskever 2014):** Encoder-Decoder LSTMs for machine translation
- **The Bottleneck:** Compressing entire sentences into a single fixed-size vector $c$

---

# 13. Transformers: *"Attention Is All You Need"* (2017)

![w:960](assets/fig_transformer.png)

- **Vaswani et al. (2017):** Eliminates recurrence entirely in favor of **Self-Attention**
- $\mathrm{Attention}(Q,K,V) = \mathrm{softmax}\left(\frac{QK^\top}{\sqrt{d_k}}\right)V$
- **$O(1)$ Path Length:** Every token attends to every other token simultaneously on GPUs

---

# 14. GPU Scaling Laws & Emergent Intelligence (GPT-3+)

![w:970](assets/fig_scaling_emergence.png)

- **Power-Law Scaling (Kaplan 2020; Chinchilla 2022):** Loss falls predictably across 7+ orders of magnitude of FLOPs
- **Emergence (GPT-3 175B, Wei et al. 2022):** In-context learning, multi-step math, and code synthesis appear abruptly at critical scale

---

# 15. ChatGPT & Alignment via RLHF (November 2022)

![w:980](assets/fig_rlhf_chatgpt.png)

- **The Alignment Problem:** Base Transformers predict next tokens—they don't follow user intent
- **Three-Stage Post-Training:** **SFT** $\rightarrow$ **Reward Modeling** ($y_w \succ y_l$) $\rightarrow$ **RLHF (PPO / DPO)**
- Transformed a raw text predictor into an intuitive conversational assistant

---

# 16. From Chatbots to Autonomous Agentic Workflows

![w:980](assets/fig_agentic_workflows.png)

- **Beyond Single-Turn Chat:** Reasoning + Action (**ReAct**, Toolformer, MCP)
- **System-2 Test-Time Compute:** Plan $\rightarrow$ Execute Code/APIs $\rightarrow$ Observe Environment $\rightarrow$ Self-Correct
- Multi-agent orchestration over long-horizon software and scientific tasks

---

# 17. Epilogue: From Determinism to Probabilistic Intelligence

![w:970](assets/fig_determinism_shift.png)

- **Then (1950s–1980s):** $y = f(x)$ — Deterministic, verifiable, but brittle in the open world
- **Now (2020s+):** $y \sim P_\theta(y \mid x)$ — Non-deterministic, adaptive, general-purpose intelligence
- **The Future Ahead:** Neuro-symbolic verification harnesses wrapping stochastic foundation models
