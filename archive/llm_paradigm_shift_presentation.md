---
title: "The Large Language Model Paradigm Shift: From Determinism to General Intelligence"
subtitle: "A 60-Minute Technical Lecture on the Evolution of Modern Artificial Intelligence"
author: "Johnny Lin, PhD"
affiliation: "OC ACM Meeting — November 18, 2026"
marp: true
theme: default
paginate: true
---

# The Large Language Model Paradigm Shift
### From Determinism to General Intelligence

**Johnny Lin, PhD**  
*OC ACM Meeting — November 18, 2026*

---

## Lecture Outline

| Section | Core Focus |
| :--- | :--- |
| **1. Early AI: Symbolic Logic vs. Connectionism** | Turing Test (1950), Rosenblatt's Perceptron (1958), Expert Systems, Deep Blue & Watson |
| **2. Deep Learning & Sequence Models (2010s)** | AlexNet (2012), Supervised vs. Self-Supervised Shift, Word2Vec, LSTMs & Seq2Seq |
| **3. The 2017 Transformer Breakthrough** | Self-Attention ($Q, K, V$), $O(1)$ Path Length & Hardware Synergy |
| **4. Scaling Laws, Emergence & ChatGPT (2020–2022)** | Power Laws, Emergent Abilities, SFT & RLHF Alignment |
| **5. The Emerging Frontier (2024–Present)** | System-2 Deliberate Reasoning, ReAct Loops & Tool Execution |
| **6. Synthesis: 75 Years of AI in One Arc** | Chronological Evolution of Paradigms, Mechanisms & Bottlenecks (1950–2026) |
| **7. Conclusion: The Fundamental Paradigm Shift** | The Great Inversion, Rich Sutton's *The Bitter Lesson* & Core Takeaways |

> **Speaker Notes:**
> Welcome everyone. Today we are surveying the defining 75-year journey of artificial intelligence: how we transitioned from human-authored rules, deterministic logic, and brute-force search to large-scale emergent neural models. We will trace this arc through the foundational tension between Symbolic AI and Connectionism—from Alan Turing and Frank Rosenblatt's Perceptron, through landmark systems like Deep Blue and IBM Watson, to the Transformer, ChatGPT, and autonomous reasoning agents.

---

# Part 1: Early AI & Symbolic Logic (1950s–1970s)
### Alan Turing, "GOFAI" & The Physical Symbol System Hypothesis

* **Alan Turing & The Imitation Game (1950 — *"Computing Machinery and Intelligence"*):**
  * Bypassed metaphysical debates (*"Can machines think?"*) with an operational test: **The Turing Test**.
  * Posited that **natural language conversation** is the ultimate behavioral benchmark of generalized intelligence.
* **The Physical Symbol System Hypothesis (Newell & Simon, 1976):**
  * The foundational axiom of Good Old-Fashioned AI (GOFAI): *A physical symbol system has the necessary and sufficient means for general intelligent action.*
  * Intelligence was modeled as **deterministic manipulation of discrete symbols** via formal syntax.
* **Early Landmark Systems:**
  * **Dartmouth Workshop (1956):** Coined "Artificial Intelligence" (McCarthy, Minsky, Rochester, Shannon).
  * **Logic Theorist (1956 — Newell, Simon, Shaw):** First AI program; proved 38 theorems in Russell & Whitehead's *Principia Mathematica*.
  * **ELIZA (1966 — Joseph Weizenbaum, MIT):** Simulated a therapist via regex pattern matching; revealed the **"ELIZA Effect"** (humans projecting understanding onto mindless keyword reflection).
  * **SHRDLU (1970 — Terry Winograd, MIT):** Natural language parsing restricted to a tabletop "blocks world."

> **Speaker Notes:**
> In 1950, Alan Turing published his seminal paper in Mind, defining the Imitation Game. Turing realized that language is the ultimate expression of human intelligence. Newell and Simon followed with the Physical Symbol System Hypothesis: if you manipulate discrete symbols according to logical rules, you get intelligence. ELIZA in 1966 showed that simple keyword substitution could trick humans, while SHRDLU proved symbolic reasoning worked—provided the universe was just six colored blocks.

---

## Frank Rosenblatt, The Perceptron & Neural Networks
### The Parallel Birth of Connectionism (1957–1986)

```mermaid
flowchart LR
    subgraph Perceptron["The Rosenblatt Perceptron (1957/58)"]
        x1["Inputs (x₁, x₂, x₃)"] -->|"Weights (w₁, w₂, w₃)"| Sum["Weighted Sum: Σ wᵢxᵢ + b"]
        Sum --> Act["Step Function
(1 if sum > 0 else 0)"]
        Act --> Out["Prediction ŷ"]
        Out -.->|"Error: e = y - ŷ"| Update["Weight Learning Rule:
wᵢ ← wᵢ + η·(y - ŷ)·xᵢ"]
    end
```

* **McCulloch & Pitts (1943):** First mathematical abstraction of a biological neuron (threshold logic).
* **Frank Rosenblatt (1957/1958 — Cornell Aeronautical Lab):**
  * Built the **Mark I Perceptron** hardware: the first trainable artificial neural network.
  * **The Perceptron Learning Rule:** Instead of hand-coding logic, weights were **learned from data**:
    $$w_i \leftarrow w_i + \eta\,(y - \hat{y})\,x_i$$
  * *New York Times (1958):* Hailed by the US Navy as *"the embryo of an electronic computer that will walk, talk, see, write, and reproduce itself."*
* **Minsky & Papert's Critique & The First AI Winter (1969):**
  * Mathematically proved that single-layer perceptrons **cannot solve non-linear problems (the XOR problem)**.
  * Crushed funding for neural networks for over a decade, handing dominance to symbolic logic.
* **The Connectionist Renaissance — Backpropagation (Rumelhart, Hinton & Williams, 1986):**
  * Unlocked **Multi-Layer Perceptrons (MLPs)** via the chain rule, enabling hidden layers to learn non-linear representations and setting the foundation for modern deep learning.

> **Speaker Notes:**
> Right alongside symbolic AI, a rival vision was born: Connectionism. In 1957, Frank Rosenblatt built the Mark I Perceptron. For the first time, a machine did not execute human rules—it adjusted continuous numerical weights based on errors! But in 1969, Marvin Minsky and Seymour Papert published their famous mathematical critique, proving that single-layer perceptrons could not even solve a basic XOR gate. That triggered the First AI Winter for neural networks. It took until 1986, when Rumelhart, Geoff Hinton, and Ronald Williams popularized Backpropagation, to prove that multi-layer networks with hidden representations could learn non-linear patterns, laying the groundwork for modern deep learning.

---

## The Era of Expert Systems (1970s–1980s)
### Scaling Determinism to Industrial Workflows

```mermaid
flowchart LR
    HE["Domain Experts (Physicians, Hardware Specs)"] -->|"Manual Interviews"| KE["Knowledge Engineers"]
    KE -->|"Hand-Craft IF-THEN Rules"| KB[("Knowledge Base (Thousands of Rules)")]
    KB --> IE["Inference Engine (Forward & Backward Chaining)"]
    U["User Symptoms / Case Data"] --> IE
    IE --> D["Deterministic Output (Diagnosis / Config)"]
```

* **Architecture of an Expert System:**
  1. **Knowledge Base:** Domain facts and heuristics hand-coded as production rules (`IF premise THEN conclusion`).
  2. **Inference Engine:** Logical deduction via forward chaining (data-driven) or backward chaining (goal-driven).
* **Industrial Triumphs:**
  * **MYCIN (1972–1976, Shortliffe, Stanford):** ~600 rules diagnosing blood infections and antibiotic therapies; outperformed junior physicians in controlled clinical evaluations.
  * **XCON / R1 (1980, McDermott, CMU & DEC):** ~2,500 to 10,000+ rules configuring VAX supercomputers; saved DEC an estimated **\$25M–\$40M per year**.

> **Speaker Notes:**
> While neural networks were in their winter, Symbolic AI peaked in Expert Systems. Knowledge engineers interviewed doctors and hardware engineers to hand-craft thousands of IF-THEN rules. MYCIN diagnosed blood infections, and DEC's XCON configured supercomputers, saving tens of millions annually. This sparked the 1980s commercial AI boom and specialized Lisp workstations.

---

## Why Determinism Hit a Wall
### Combinatorial Explosion, Brittleness & The AI Winters

* **1. The Knowledge Acquisition Bottleneck (Feigenbaum's Bottleneck):**
  * Humans possess vast **tacit knowledge** (*Polanyi's Paradox: "We know more than we can tell"*).
  * Maintaining 10,000+ interacting rules became unmanageable: adding rule #10,001 broke rules #412 and #3,890.
* **2. Extreme Brittleness Outside Closed Worlds:**
  * Zero graceful degradation: if inputs deviated slightly from the ontology, systems failed catastrophically.
  * Famous failure: A medical skin-disease expert system presented with data about a **rusting car** diagnosed it with *measles* because rust matched the red discoloration rule.
* **3. The Commonsense & Combinatorial Wall:**
  * **Cyc Project (1984, Doug Lenat):** Spent 40 years hand-coding millions of commonsense assertions (e.g., *"You can't be your own mother"*), yet still struggled with basic linguistic ambiguity.
* **Result: The Second AI Winter (late 1980s):** Maintenance costs exploded, specialized Lisp machines became obsolete against commodity PCs, and DARPA pulled funding.

> **Speaker Notes:**
> Why did expert systems collapse into the Second AI Winter? Polanyi's paradox: experts cannot articulate all the subconscious heuristics they use. Rules don't have a concept of similarity—in natural language, words are ambiguous and context-dependent. You simply cannot write enough IF-THEN rules to parse the open world.

---

## The Peak of Symbolic AI: IBM Deep Blue & IBM Watson
### Masterpieces of Specialized Search and Curated NLP

```mermaid
flowchart LR
    subgraph DeepBlue["IBM Deep Blue (1997)"]
        direction TB
        DB1["Closed-World Rules (Chess)"] --> DB2["Custom VLSI ASICs
(200M positions/sec)"]
        DB2 --> DB3["Alpha-Beta Minimax Search
+ Hand-Tuned Eval Function"]
        DB3 --> DB4["Defeated Garry Kasparov"]
    end
    subgraph Watson["IBM Watson (2011)"]
        direction TB
        W1["Semi-Structured Text
(Encyclopedias, Dictionaries)"] --> W2["DeepQA Architecture
(100+ Hand-Engineered NLP Modules)"]
        W2 --> W3["Hypothesis Generation
& Confidence Scoring"]
        W3 --> W4["Defeated Ken Jennings (Jeopardy!)"]
    end
```

* **IBM Deep Blue (1997 — Campbell, Hoane, Hsu):**
  * **The Triumph:** Defeated World Chess Champion Garry Kasparov (3.5–2.5).
  * **The Engine:** Evaluated **200 million chess positions per second** using custom VLSI chips, alpha-beta minimax search, and grandmaster-tuned evaluation heuristics.
  * **The Limitation:** Purely narrow closed-world search. It possessed **zero general intelligence**—change one rule of the board and it was helpless; it could not play checkers or read a word.
* **IBM Watson (2011 — Ferrucci et al., DeepQA Project):**
  * **The Triumph:** Defeated champions Ken Jennings and Brad Rutter on *Jeopardy!*.
  * **The Engine:** An ensemble of 100+ algorithmic techniques: rule-based parsers, entity extractors, semantic relation detection, ontologies (DBpedia, WordNet), and logistic classifiers.
  * **The Wall ("Watson for Oncology"):** When IBM attempted to deploy Watson to clinical oncology, it stumbled. Hospital notes are messy, ambiguous, and contradictory. Hand-crafted feature engineering could not scale to open-world medical nuance.

> **Speaker Notes:**
> Before deep learning took over, symbolic systems achieved two historic summits. In 1997, IBM Deep Blue defeated Garry Kasparov using raw computational search: 200 million board positions a second. Deep Blue proved Sutton's Bitter Lesson—compute and search beat human intuition in closed systems—yet Deep Blue had zero semantic comprehension.
> In 2011, IBM Watson conquered Jeopardy! using the DeepQA architecture. Watson was the ultimate masterpiece of pre-deep-learning NLP: hundreds of hand-engineered linguistic parsers and curated knowledge bases. But when IBM tried to apply Watson to oncology, it hit a wall. Clinical medicine is not trivia; you cannot hand-engineer enough linguistic features to handle the contradictory, nuanced reality of human health. That wall proved that NLP needed continuous neural representations.

---

# Part 2: AlexNet & The Supervision Shift (2012–2013)
### From Supervised Human Labeling to Unsupervised / Self-Supervised Learning

```mermaid
flowchart LR
    subgraph Sup["Supervised Learning (AlexNet, 2012)"]
        direction TB
        S1["1.2M Images (ImageNet)"] --> S2["Explicit Human Labels (xᵢ, yᵢ)"]
        S2 --> S3["8-Layer CNN on 2 GPUs
(Error: 26.2% → 15.3%)"]
        S3 --> S4["Bottleneck: Human Annotation Ceiling (~10⁶)"]
    end
    subgraph SelfSup["Unsupervised / Self-Supervised Learning (NLP, 2013+)"]
        direction TB
        U1["Raw Unlabeled Text (Internet Scale)"] --> U2["Data Supervises Itself
(Predict Context / Next Token)"]
        U2 --> U3["Zero Human Labeling Required"]
        U3 --> U4["Scales to 10¹²+ Tokens"]
    end
```

* **The 2012 Deep Learning Ignition — AlexNet (Krizhevsky, Sutskever & Hinton, 2012):**
  * Trained an 8-layer Convolutional Neural Network (CNN) across two NVIDIA GTX 580 GPUs on **ImageNet** (1.2M human-labeled images across 1,000 categories, curated by Fei-Fei Li et al.).
  * Slashed the ILSVRC error rate from **26.2% $\rightarrow$ 15.3%**, proving that deep neural networks trained on GPUs obliterate hand-engineered features.
* **The Supervised Learning Bottleneck:**
  * AlexNet was **purely supervised**: every training step required a manual human label $(x_i, y_i)$.
  * Crowdsourcing $10^6$ labeled photos worked for vision, but you **cannot** hand-label trillions of words of human thought, syntax, and world knowledge.
* **The Paradigm Shift: Supervised $\rightarrow$ Unsupervised / Self-Supervised Learning:**
  * **Supervised Learning (2012):** Capped at ~$10^5$–$10^6$ examples by human annotation cost and time.
  * **Unsupervised / Self-Supervised Learning (2013+):** Raw data supervises itself (predicting masked or adjacent words)—requiring **zero human labeling** and unlocking $10^{12}+$ internet tokens!

> **Speaker Notes:**
> In September 2012, Alex Krizhevsky, Ilya Sutskever, and Geoff Hinton ignited the modern deep learning revolution with AlexNet on Fei-Fei Li's ImageNet dataset. By training an 8-layer convolutional network on two NVIDIA GTX 580 GPUs across 1.2 million human-labeled photos, they cut the computer vision error rate nearly in half—from 26.2% down to 15.3%.
> But AlexNet exposed a new bottleneck: Supervised Learning. Every single image in ImageNet required a human being on Mechanical Turk to manually label it. For human language and general intelligence, you cannot pay humans to hand-label trillions of sentences. To scale deep learning to language, AI had to pivot from Supervised Learning to Unsupervised and Self-Supervised Learning—where raw, unlabeled text provides its own supervision signal.

---

## Turning Language into Continuous Vector Geometry
### Word2Vec (2013), GloVe (2014) & Semantic Linear Algebra

* **The Flaw of Symbolic / One-Hot Representations:**
  * In classical NLP, every word in a vocabulary $V$ is a sparse one-hot vector ($|V| pprox 50,000$):
    $$ec{w}_{	ext{hotel}} = [0, 0, \dots, 1, \dots, 0], \quad ec{w}_{	ext{motel}} = [0, 1, \dots, 0, \dots, 0]$$
  * **The Orthogonality Problem:** $ec{w}_{	ext{hotel}} \cdot ec{w}_{	ext{motel}} = 0$. Zero mathematical notion of semantic similarity!
* **The Distributional Hypothesis (J.R. Firth, 1957):** *"You shall know a word by the company it keeps."*
* **The Breakthrough — Word2Vec (Mikolov et al., 2013) & GloVe (2014):**
  * Trained shallow neural networks (**CBOW** and **Skip-Gram**) on billions of unlabeled words to predict surrounding context.
  * Compressed discrete words into dense, continuous vectors $ec{v} \in \mathbb{R}^{300}$.
* **Language Becomes Linear Algebra:**
  $$ec{v}(	ext{"King"}) - ec{v}(	ext{"Man"}) + ec{v}(	ext{"Woman"}) pprox ec{v}(	ext{"Queen"})$$
  $$ec{v}(	ext{"Paris"}) - ec{v}(	ext{"France"}) + ec{v}(	ext{"Italy"}) pprox ec{v}(	ext{"Rome"})$$

> **Speaker Notes:**
> In 2013, Tomas Mikolov at Google published Word2Vec. Instead of hand-building ontologies like WordNet or Watson's parsers, Word2Vec learned continuous 300-dimensional representations purely from raw text by predicting neighboring words. Suddenly, semantic meaning was mapped to geometric distance, and conceptual analogies became simple vector arithmetic.

---

## Sequence Modeling: RNNs, LSTMs & Seq2Seq (Mid-2010s)
### Moving from Words to Sentences

```mermaid
flowchart LR
    subgraph Encoder["Encoder RNN / LSTM"]
        x1["'Le'"] --> h1["h₁"]
        x2["'chat'"] --> h2["h₂"]
        x3["'noir'"] --> h3["h₃"]
        h1 --> h2 --> h3
    end
    h3 ==>|"Fixed Context Vector c (Information Bottleneck)"| s1
    subgraph Decoder["Decoder RNN / LSTM"]
        s1["s₁"] --> s2["s₂"] --> s3["s₃"]
        s1 --> y1["'The'"]
        s2 --> y2["'black'"]
        s3 --> y3["'cat'"]
    end
```

* **Recurrent Neural Networks (RNNs):**
  * Process tokens sequentially, maintaining a recurrent hidden state:
    $$h_t = 	anh(W_{hh} h_{t-1} + W_{xh} x_t + b)$$
* **Long Short-Term Memory (LSTM — Hochreiter & Schmidhuber, 1997):**
  * Added memory cells and gating (*input, forget, output gates*) to preserve gradients over longer sequences.
* **Sequence-to-Sequence (Seq2Seq — Sutskever, Vinyals & Le, 2014):**
  * **Encoder** compresses input sequence into a fixed vector $c$; **Decoder** unrolls target sequence.
  * Replaced phrase-based statistical machine translation at Google in 2016.

> **Speaker Notes:**
> Static word vectors were revolutionary, but word order and grammar matter. In 2014, Sutskever, Vinyals, and Le introduced Sequence-to-Sequence learning with LSTMs. An Encoder compressed a French sentence into a single vector, and a Decoder emitted English. It established end-to-end neural sequence modeling.

---

## The Sequential Bottleneck of Recurrent Models
### Why RNNs Could Not Scale to Modern Foundation Models

* **1. The Fixed-Vector Compression Bottleneck:**
  * Compressing an entire 100-word paragraph into a single vector $c \in \mathbb{R}^d$ loses fine-grained nuances from early tokens.
* **2. Vanishing & Exploding Gradients ($O(N)$ Path Length):**
  * Backpropagation Through Time (BPTT) multiplies Jacobians across $N$ sequential steps; long-distance dependencies degrade sharply beyond ~100 tokens.
* **3. The Hardware Constraint: Zero Parallelization Across Time:**
  * To compute state $h_t$, you **must** wait for $h_{t-1}$.
  * Modern GPUs possess thousands of parallel arithmetic cores designed for massive matrix multiplication, yet RNN training was constrained to sequential `for`-loops!
* **The Bridge — Bahdanau Attention (Bahdanau, Cho & Bengio, 2014):**
  * Allowed the Decoder to dynamically look back across all Encoder states $(h_1, \dots, h_N)$ via learned alignment weights.
  * *The 2017 Epiphany:* If attention connects any two tokens directly, **why keep recurrence at all?**

> **Speaker Notes:**
> Even with LSTMs, sequential execution hit a hardware wall. You cannot compute step t without step t minus 1. During training, thousands of parallel GPU cores sit idle. In 2014, Bahdanau attention allowed the decoder to look back at all encoder hidden states. That posed the critical question: if attention already connects all tokens, why do we need the recurrent loop?

---

# Part 3: The 2017 Breakthrough — The Transformer
### *"Attention Is All You Need"* (Vaswani et al., Google Brain / Research, 2017)

```mermaid
flowchart TB
    subgraph RNN["RNN / LSTM: Sequential Processing O(N) Steps"]
        direction LR
        t1["Token 1"] -->|"Wait"| t2["Token 2"] -->|"Wait"| t3["Token 3"] -->|"Wait"| t4["Token N"]
    end
    subgraph Trans["Transformer: Massively Parallel O(1) Matrix Multiplications"]
        direction TB
        pin["[All Tokens 1 ... N] + Positional Encodings"]
        pin ==>|"Simultaneous GEMM Matrix Multiplications"| SA["Multi-Head Self-Attention Layer"]
        SA ==> pout["Contextualized Representations across Entire Sequence"]
    end
```

* **The Radical Premise:** Discard recurrence and convolutions **entirely**. Process all sequence tokens **simultaneously** using **Self-Attention** and **Positional Encodings**.
* **Path Length Between Any Two Tokens:**
  * **RNN / LSTM:** $O(N)$ sequential operations (signals degrade across sequence length).
  * **Transformer Self-Attention:** $O(1)$ operations—Token 1 attends directly to Token 4,000 in a single layer!

> **Speaker Notes:**
> In June 2017, Vaswani and team introduced the Transformer. They discarded recurrence completely. By feeding all tokens simultaneously with positional encodings, every token attends to every other token in parallel. The path length between any two tokens dropped from O(N) to O(1).

---

## Inside Self-Attention: Queries, Keys & Values
### How Transformers Route Context Dynamically

$$	ext{Attention}(Q, K, V) = 	ext{softmax}\!\left(rac{QK^T}{\sqrt{d_k}}ight)V$$

* **The Database Retrieval Analogy for Every Token $x_i$:**
  * **Query ($Q = X W_Q$):** *"What semantic context am I looking for?"*
  * **Key ($K = X W_K$):** *"What identity or feature do I advertise?"*
  * **Value ($V = X W_V$):** *"What actual information do I pass along if matched?"*
  * $\sqrt{d_k}$ scaling prevents dot-product values from growing too large in high dimensions, preserving clean gradients.
* **Multi-Head Attention:**
  * Runs $h$ attention heads in parallel across learned subspaces:
    * **Head 1:** Resolves pronoun coreference (*"The animal didn't cross the street because **it** was tired"* $ightarrow$ **it** attends to **animal**).
    * **Head 2:** Tracks syntactic verb-object dependencies.
    * **Head 3:** Tracks topical boundaries and punctuation.

> **Speaker Notes:**
> Every token projects into Queries, Keys, and Values. Q dot K transpose creates an attention matrix that weights the Values V. Multi-head attention runs this across multiple geometric subspaces simultaneously, allowing the network to track coreference, grammar, and semantics all at once.

---

## Hardware Synergy & The Pre-Training Explosion
### Why Transformers + GPUs Unlocked Internet-Scale Training

* **Dense GEMM & GPU Synergy:**
  * Self-attention ($QK^T V$) and Feed-Forward Networks (FFNs) are almost pure **General Matrix Multiplications (`GEMM`)**.
  * Perfectly aligned with NVIDIA Tensor Core architectures (Volta V100 in 2017, Ampere A100 in 2020) and Google TPUs.
* **The Self-Supervised Objective — Causal Language Modeling:**
  $$\mathcal{L}(	heta) = -\sum_{t=1}^{T} \log P(w_t \mid w_1, w_2, \dots, w_{t-1}; 	heta)$$
  * **Zero human labeling required:** Every sentence on the internet provides its own supervisory training target (predicting the next token).
* **Two Branches of the Transformer Family Tree:**
  * **Encoder-Only (BERT — Devlin et al., 2018):** Masked language modeling for search & classification.
  * **Decoder-Only (GPT-1/2/3 — Radford et al., 2018–2020):** Autoregressive next-token prediction—which proved to be the foundation for general intelligence.

> **Speaker Notes:**
> The Transformer solved the hardware lottery. Self-attention is pure dense matrix multiplication, precisely what NVIDIA Tensor Cores were built to accelerate. Coupled with causal next-token prediction, the training set expanded from 10,000 hand-labeled sentences to trillions of tokens of web text.

---

# Part 4: Scaling Laws, Emergence & The ChatGPT Moment (2020–2022)
### Predictable Empirical Physics in Neural Networks

* **Kaplan Scaling Laws (Kaplan et al., OpenAI, Jan 2020):**
  * Cross-entropy test loss $L$ decreases as a smooth **power law** across orders of magnitude against Compute ($C$), Parameters ($N$), and Data ($D$):
    $$L(N) \propto \left(rac{N_c}{N}ight)^{lpha_N}, \quad L(D) \propto \left(rac{D_c}{D}ight)^{lpha_D}, \quad L(C) \propto \left(rac{C_c}{C}ight)^{lpha_C}$$
* **Chinchilla Compute-Optimal Scaling (Hoffmann et al., DeepMind, Mar 2022):**
  * Proved that early LLMs (like 175B GPT-3) were **undertrained** on data.
  * **The Chinchilla Rule:** Parameter count $N$ and training tokens $D$ must scale in **equal 1:1 proportion** (~20 tokens per parameter for compute-optimal training).
  * Chinchilla (70B params on 1.4T tokens) heavily beat the 175B GPT-3 across all downstream benchmarks!

> **Speaker Notes:**
> In 2020, OpenAI showed that Transformer loss follows clean power laws. DeepMind refined this in 2022 with Chinchilla, proving that models and training tokens should scale equally. For the first time, AI scaling became predictable empirical engineering.

---

## Emergent Abilities of Large Language Models
### *"More Is Different"* — Quantitative Scale to Qualitative Shifts

```mermaid
xychart-beta
    title "Phase Transition of Emergent Capabilities vs. Model Scale (Log FLOPs)"
    x-axis ["10^18 FLOPs", "10^20 FLOPs", "10^21 FLOPs", "10^22 FLOPs (Breakthrough)", "10^23 FLOPs", "10^24 FLOPs"]
    y-axis "Task Accuracy (%)" 0 --> 100
    line [5, 6, 8, 45, 78, 92]
```

* **Definition of Emergence (Wei et al., 2022 — *"Emergent Abilities of Large Language Models"*):**
  > *"An ability is emergent if it is not present in smaller models but is present in larger models; thus it cannot be predicted simply by extrapolating the performance of smaller models."*
* **Why Smooth Loss Yields Sharp Capability Jumps:**
  * While cross-entropy loss decreases smoothly, multi-step problem solving requires multiple correct tokens in sequence.
  * If a 5-step deduction improves from 70% to 95% per-step accuracy, overall task success jumps non-linearly from $0.70^5 pprox 16.8\%$ to $0.95^5 pprox 77.4\%$.
* **Capabilities Unlocked by Scale (GPT-3, 175B Parameters — Brown et al., 2020):**
  * **In-Context Learning (Few-Shot):** Adapting to novel tasks on the fly purely from prompt examples with **zero weight updates**.
  * Multi-step arithmetic, cross-lingual translation, Python code synthesis, and logical reasoning appearing abruptly past ~$10^{22}$ FLOPs.

> **Speaker Notes:**
> As models crossed scale thresholds, emergent abilities appeared. Smooth improvements in next-token accuracy produce non-linear jumps in multi-step task success. GPT-3 showed that a 175-billion parameter model could perform in-context few-shot learning with zero gradient updates.

---

## Scaling Laws & Emergent Capabilities: GPT-1 to Frontier (2018–2026)
### How 7+ Orders of Magnitude of Compute Turned Smooth Loss Decay into Phase Transitions

![Scaling Laws & Emergent Capabilities (2018–2026)](scaling_emergence_graphic.svg)

| Era & Models | Scale (Params / Data) | Compute (FLOPs) | Key Emergent Capabilities Unlocked |
| :--- | :--- | :--- | :--- |
| **2018: GPT-1** | 117M • ~1B words | $\sim 10^{19}$ | Local syntax & grammar; required task-specific fine-tuning |
| **2019: GPT-2** | 1.5B • 40GB WebText | $\sim 1.5 \times 10^{21}$ | Multi-paragraph fluency, rudimentary zero-shot reading comprehension |
| **2020: GPT-3** | 175B • 300B tokens | $3.14 \times 10^{23}$ | **Wave 1:** Few-shot In-Context Learning (ICL), 3-digit math, translation |
| **2021–22: PaLM / GPT-3.5** | 70B–540B • 1.4T+ tok | $\sim 10^{24}$ | **Wave 2a:** Chain-of-Thought (CoT) reasoning, Codex Python synthesis, RLHF chat |
| **2023–24: GPT-4 / Claude 3.5** | MoE / 405B • 15T tok | $\sim 2\text{–}4 \times 10^{25}$ | **Wave 2b:** Multimodal vision/audio, 128K–2M context, JSON function calling |
| **2025–26: o3 / R1 / Claude 4** | Frontier + RL Scaling | $10^{25}\text{–}10^{26}+$ (+RL) | **Wave 3:** System-2 verification, Olympiad math, Claude Code harnesses & Agent Swarms |

> **Speaker Notes:**
> Plotting test loss against compute from GPT-1 ($10^{19}$ FLOPs) to 2026 frontier models ($10^{26}+$ FLOPs) shows a smooth power-law decay, while downstream capabilities erupt in three distinct waves: Few-Shot In-Context Learning (GPT-3, 2020), Chain-of-Thought & Multimodal Function Calling (PaLM / GPT-3.5 / GPT-4, 2021–2024), and System-2 Reasoning, Claude Code Agent Harnesses & Multi-Agent Swarms (o3 / DeepSeek-R1 / Claude 4, 2025–2026).

---

## The Alignment Problem & The ChatGPT Moment
### Turning Raw Text Predictors into Conversational Assistants

```mermaid
flowchart LR
    S1["1. Pre-Training
(Internet Text)
Autoregressive Base LLM"] ==> S2["2. Supervised Fine-Tuning
(Instruction & Response Pairs)
FLAN / SFT"]
    S2 ==> S3["3. Reward Modeling
(Humans Rank Completions:
A > B > C)"]
    S3 ==> S4["4. RLHF (PPO / DPO)
Align Policy with Reward Signal
+ KL Divergence Penalty
Aligned Assistant: ChatGPT"]
```

* **Why Base Models Were Unusable by Non-Engineers:**
  * A base LLM is a document completion engine. Asked *"How do I bake a cake?"*, it might append three more forum questions or write a fictional dialogue!
* **The Post-Training Alignment Breakthroughs:**
  1. **Supervised Fine-Tuning (SFT / FLAN — Wei et al., 2021):** Fine-tuning on curated `(instruction, helpful response)` demonstrations.
  2. **Reinforcement Learning from Human Feedback (RLHF — InstructGPT, Ouyang et al., 2022):**
     * Humans rank multiple candidate completions ($A > B > C$).
     * Train a **Reward Model** $r_\phi(x, y)$ on human preferences, then optimize the policy using PPO with a KL-divergence penalty.
* **November 30, 2022 — The Launch of ChatGPT:**
  * Combined a scaled Transformer (`gpt-3.5-turbo`) with conversational RLHF.
  * Reached **100 million monthly active users in 2 months** (UBS)—fastest mainstream consumer technology adoption in history.

> **Speaker Notes:**
> Raw pre-trained models are text autocompleters, not assistants. Post-training alignment—SFT and RLHF—taught the model to adopt the persona of a helpful, honest, and harmless assistant. On November 30, 2022, ChatGPT made this intelligence intuitive to the entire world.

---

# Part 5: The Emerging Frontier — Reasoning & Autonomous Agents
### From System-1 Intuition to System-2 Deliberation

| Dimension | Classical Chat LLM (2022–2023) | Reasoning Frontier (2024–Present) |
| :--- | :--- | :--- |
| **Cognitive Mode** | **System 1:** Immediate next-token emission; fixed compute | **System 2:** Deliberate reflection, verification, backtracking |
| **Compute Scaling** | Pre-training compute only (Train-time) | Pre-training + Post-training RL + **Test-Time Compute** |
| **Mechanism** | Greedy / nucleus autoregressive sampling | Internal Chain-of-Thought, search trees, hypothesis verification |
| **Exemplars** | GPT-3.5, GPT-4 (original), PaLM 2 | OpenAI o1 / o3, DeepSeek-R1, Gemini Thinking models |

* **A New Scaling Dimension (Inference-Time Scaling):**
  * Training models with large-scale RL on verifiable domains (mathematics, competitive programming, formal logic) allows models to discover search, self-correction, and backtracking before producing a final answer.

> **Speaker Notes:**
> Modern frontier AI is transitioning from Daniel Kahneman's System 1 (fast, reactive token generation) to System 2 (deliberate reasoning). Models like OpenAI o1 and DeepSeek-R1 use reinforcement learning on verifiable outcomes so that spending extra compute at inference time produces massive accuracy gains.

---

## Autonomous Agents, Tool Calling, MCP & Agent Swarms
### From Passive Chatbots to Thinking Models, Agent Harnesses & Multi-Agent Swarms

```mermaid
flowchart LR
    G["User Goal (Multi-Step Objective)"] --> P["1. Lead Thinking Model + Harness
(Claude Code / Codex: Thought & Compaction)"]
    P -->|"2. JSON Action / Task Delegation"| M["MCP Servers & Subagent Swarm
(Tools/Resources + Isolated Contexts)"]
    M -->|"Sandboxed Execute"| E["3. External Environment
(Bash, Compiler, Test Suite, Git Worktrees)"]
    E -->|"4. Observation: Logs / Diffs / Errors"| P
    P -->|"Self-Correct & Verify"| F["Final Deliverable"]
```

* **1. Thinking Models & The ReAct Loop (Yao et al., ICLR 2023 / arXiv Oct 2022):**
  * Replaces passive, single-turn chatbots (`Prompt -> Reply`) with a closed-loop control cycle: **`Thought -> Action -> Observation`**, interleaving internal reasoning traces with tool actions and error recovery.
* **2. Toolformer (Schick et al., Meta AI, NeurIPS 2023) & Function Calling (OpenAI, June 2023):**
  * **Toolformer** proved LLMs can *self-teach* inline API calls (calculator, search, Q&A) via self-supervision whenever tool outputs reduce next-token perplexity; **Function Calling** standardized structured JSON Schema calls (`name`, typed `arguments`).
* **3. Model Context Protocol (MCP — Anthropic, Nov 2024) — "USB-C for AI":**
  * Open standard connecting **MCP Clients** (agents, IDEs) to **MCP Servers** exposing **Tools**, **Resources**, and **Prompts**—solving the $M \times N$ integration bottleneck.
* **4. Frontier Agent Harnesses & Multi-Agent Swarms (2025–2026):**
  * **Agent Harnesses (Claude Code, OpenAI Codex CLI, Gemini CLI / Antigravity):** Runtime wrappers providing sandboxed bash/file execution, permission gates, and **automated context compaction** for multi-hour autonomous coding.
  * **Subagents & Agent Swarms:** Lead orchestrators spawn isolated **subagents** (preventing context bloat) or parallel **agent swarms** across git worktrees (architect, coder, verifier) to divide-and-conquer repo-scale tasks.

> **Speaker Notes:**
> A passive chatbot is trapped in a single-turn box. Modern autonomous systems combine thinking models (`ReAct`, Yao et al., ICLR 2023), self-taught/structured tool calling (`Toolformer`, Schick et al., NeurIPS 2023; OpenAI Function Calling, 2023), the Model Context Protocol (`MCP`, Anthropic 2024), and frontier Agent Harnesses (`Claude Code`, `Codex CLI`, `Gemini CLI / Antigravity`) that orchestrate subagents and multi-agent swarms across isolated contexts and git worktrees.

---

# Part 6: Synthesis — 75 Years of AI in One Arc
### Chronological Evolution of Paradigms, Mechanisms, and Bottlenecks (1950–2026)

| Era | Paradigm | Core Mechanism | Fatal Bottleneck |
| :--- | :--- | :--- | :--- |
| **1950** | **The Turing Test** | The Imitation Game; behavioral language benchmark | Metaphysical debate; lack of computational substrates |
| **1957–1958** | **The Perceptron** | Frank Rosenblatt; learned weights via error feedback | Single-layer XOR inseparability wall (Minsky & Papert 1969) |
| **1970s–1980s** | **Expert Systems** | Hand-coded rules, logic inference (MYCIN, XCON) | Tacit knowledge & combinatorial maintenance wall |
| **1986** | **Connectionist Revival** | Rumelhart, Hinton, Williams; Backpropagation | Compute limits; lack of internet-scale text data |
| **1990s** | **Specialized Search** | IBM Deep Blue (1997); brute-force minimax | Closed-world rigidity; zero transferability |
| **2010–2011** | **Curated NLP** | IBM Watson (2011); DeepQA feature pipelines | Brittle feature engineering in open domains (Oncology) |
| **2012** | **Supervised DL** | AlexNet (Krizhevsky, Sutskever, Hinton) on GPUs | Human-labeling bottleneck (~$10^6$ manual labels) |
| **2013–2016** | **Self-Supervised NLP** | Word2Vec vectors, LSTMs, Seq2Seq | $O(N)$ sequential training dependency on GPUs |
| **2017–2020** | **The Transformer** | Self-attention, Tensor Cores, pre-training | Unaligned raw completions, high compute cost |
| **2020–2022** | **Emergence & RLHF** | Scaling laws, in-context learning, ChatGPT | Hallucinations, fixed System-1 compute |
| **2024–Present** | **Reasoning & Agency** | Test-time compute scaling, ReAct agent loops | Long-horizon compounding errors, agent governance |

---

# Part 7: Conclusion — The Fundamental Paradigm Shift
### Summarizing 75 Years: From Hand-Coded Logic to Emergent Systems

```mermaid
flowchart TD
    subgraph Classical["Classical AI & Software 1.0 (1950s–1980s)"]
        R1["Human Domain Experts write Hand-Coded Rules"] --> E1["Deterministic Inference Engine"]
        D1["Input Data"] --> E1
        E1 --> O1["Predictable, Rigid Output"]
    end
    subgraph Modern["Foundation Models & Software 2.0/3.0 (2017–Present)"]
        D2["Massive Unlabeled Data (Internet Scale)"] --> T2["Self-Supervised Pre-Training (Next-Token Loss)"]
        H2["Massive GPU Compute"] --> T2
        T2 --> M2["Emergent General Intelligence (Foundation Weights)"]
    end
```

* **The Old Paradigm (Software 1.0):** Humans hand-craft domain knowledge into explicit `IF-THEN` rules, heuristic evaluation functions, and discrete symbolic ontologies.
* **The New Paradigm (Software 2.0 / 3.0):** We define the **neural architecture** and **optimization objective**, allowing continuous representations and reasoning circuitry to *emerge* from data and compute.
* **Rich Sutton's *"The Bitter Lesson"* (2019):**
  > *"The biggest lesson that can be read from 70 years of AI research is that general methods that leverage computation are ultimately the most effective, and by a large margin."*

### Three Concluding Takeaways
1. **Representation Beat Rules:** Continuous geometric embeddings turned meaning into algebra, defeating rigid hand-crafted rulebases.
2. **Architecture + Hardware = Emergence:** Self-attention unlocked parallel GPU training, triggering the emergence of general reasoning.
3. **Alignment + Agency = Utility:** RLHF unlocked the human conversational interface; agentic loops pair neural intuition with deterministic tools.

---

## Verified Primary Sources & References

1. **Turing, A. M. (1950).** *Computing Machinery and Intelligence.* Mind, 59(236), 433–460.
2. **Newell, A., Shaw, J. C., & Simon, H. A. (1956).** *The Logic Theory Machine.* IRE Transactions on Information Theory.
3. **Rosenblatt, F. (1958).** *The Perceptron: A Probabilistic Model for Information Storage and Organization in the Brain.* Psychological Review, 65(6), 386–408.
4. **Weizenbaum, J. (1966).** *ELIZA—A Computer Program for Study of Natural Language.* CACM, 9(1), 36–45.
5. **Minsky, M., & Papert, S. (1969).** *Perceptrons: An Introduction to Computational Geometry.* MIT Press.
6. **Shortliffe, E. H. (1976).** *Computer-Based Medical Consultations: MYCIN.* Elsevier / Stanford.
7. **Rumelhart, D. E., Hinton, G. E., & Williams, R. J. (1986).** *Learning representations by back-propagating errors.* Nature, 323(6088), 533–536.
8. **Campbell, M., Hoane, A. J., & Hsu, F. H. (2002).** *Deep Blue.* Artificial Intelligence, 134(1-2), 57–83.
9. **Ferrucci, D., et al. (2010).** *Building Watson: An Overview of the DeepQA Project.* AI Magazine, 31(3), 59–79.
10. **Hochreiter, S., & Schmidhuber, J. (1997).** *Long Short-Term Memory (LSTM).* Neural Computation, 9(8), 1735–1780.
11. **Krizhevsky, A., Sutskever, I., & Hinton, G. E. (2012).** *ImageNet Classification with Deep Convolutional Neural Networks (AlexNet).* NeurIPS.
12. **Mikolov, T., et al. (2013).** *Efficient Estimation of Word Representations in Vector Space (Word2Vec).* arXiv:1301.3781.
13. **Sutskever, I., Vinyals, O., & Le, Q. V. (2014).** *Sequence to Sequence Learning with Neural Networks.* NeurIPS.
14. **Bahdanau, D., Cho, K., & Bengio, Y. (2015).** *Neural Machine Translation by Jointly Learning to Align and Translate.* ICLR (arXiv:1409.0473).
15. **Vaswani, A., et al. (2017).** *Attention Is All You Need.* NeurIPS (arXiv:1706.03762).
16. **Sutton, R. (2019).** *The Bitter Lesson.* Incomplete Ideas essay.
17. **Kaplan, J., et al. (2020).** *Scaling Laws for Neural Language Models.* arXiv:2001.08361.
18. **Brown, T., et al. (2020).** *Language Models are Few-Shot Learners (GPT-3).* NeurIPS.
19. **Wei, J., et al. (2022).** *Finetuned Language Models Are Zero-Shot Learners (FLAN).* ICLR (arXiv:2109.01652).
20. **Ouyang, L., et al. (2022).** *Training Language Models to Follow Instructions (InstructGPT).* NeurIPS.
21. **Hoffmann, J., et al. (2022).** *Training Compute-Optimal Large Language Models (Chinchilla).* NeurIPS.
22. **Wei, J., et al. (2022).** *Emergent Abilities of Large Language Models.* TMLR.
23. **Wei, J., et al. (2022).** *Chain-of-Thought Prompting Elicits Reasoning in LLMs.* NeurIPS.
24. **Yao, S., et al. (2023).** *ReAct: Synergizing Reasoning and Acting in Language Models.* ICLR (arXiv:2210.03629).
25. **Schick, T., et al. (2023).** *Toolformer: Language Models Can Teach Themselves to Use Tools.* NeurIPS (arXiv:2302.04761).
26. **Anthropic (2024–2025).** *Model Context Protocol (MCP); Building Effective Agents; Claude Code & Multi-Agent Systems.*
27. **DeepSeek-AI (2025).** *DeepSeek-R1: Incentivizing Reasoning Capability in LLMs via RL.* arXiv:2501.12948.
