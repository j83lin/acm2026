# Speaker Notes & 60-Minute Delivery Guide
## The Large Language Model Paradigm Shift: From Determinism to General Intelligence
**Event:** Local ACM Chapter Keynote
**Date:** November 18, 2026
**Duration:** 60 Minutes (50 minutes presentation + 10 minutes Q&A)

---

## Pacing & Time Allocation Overview

| Slide | Topic | Target Clock | Duration |
| :--- | :--- | :--- | :--- |
| ** Title ** | Welcome & Framing the Paradigm Shift | `00:00 – 02:30` | 2.5 min |
| ** Slide 1 ** | Seventy-Five Years of AI Paradigms | `02:30 – 05:00` | 2.5 min |
| ** Slide 2 ** | Alan Turing & The Imitation Game (1950) | `05:00 – 08:00` | 3.0 min |
| ** Slide 3 ** | Dartmouth Workshop: Coining "Artificial Intelligence" (1956) | `08:00 – 11:00` | 3.0 min |
| ** Slide 4 ** | ELIZA: Symbolic Pattern Matching (1966) | `11:00 – 14:00` | 3.0 min |
| ** Slide 5 ** | The Rosenblatt Perceptron & Connectionism (1958) | `14:00 – 17:00` | 3.0 min |
| ** Slide 6 ** | Garry Kasparov vs. IBM Deep Blue (1997) | `17:00 – 20:00` | 3.0 min |
| ** Slide 7 ** | Statistical Machine Learning (1990s–2000s) | `20:00 – 23:00` | 3.0 min |
| ** Slide 8 ** | IBM Watson Wins *Jeopardy!* (2011) | `23:00 – 26:00` | 3.0 min |
| ** Slide 9 ** | Gradient Descent & Backpropagation | `26:00 – 29:00` | 3.0 min |
| ** Slide 10 ** | AlexNet (2012) & The Shift to Self-Supervised Learning | `29:00 – 32:30` | 3.5 min |
| ** Slide 11 ** | Deep Learning Architectures: CNNs, RNNs & GANs | `32:30 – 35:30` | 3.0 min |
| ** Slide 12 ** | Word Vectors & Sequence-to-Sequence Models (2013–2014) | `35:30 – 38:00` | 2.5 min |
| ** Slide 13 ** | Transformers: *"Attention Is All You Need"* (2017) | `38:00 – 41:30` | 3.5 min |
| ** Slide 14 ** | GPU Scaling Laws & Emergent Intelligence (GPT-3+) | `41:30 – 44:30` | 3.0 min |
| ** Slide 15 ** | ChatGPT & Alignment via RLHF (November 2022) | `44:30 – 47:00` | 2.5 min |
| ** Slide 16 ** | From Chatbots to Autonomous Agentic Workflows | `47:00 – 49:30` | 2.5 min |
| ** Slide 17 ** | Epilogue: Determinism to Probabilistic Intelligence | `49:30 – 52:00` | 2.5 min |
| ** Q&A ** | Audience Discussion | `52:00 – 60:00` | 8.0 min |

---

## Title Slide — The Large Language Model Paradigm Shift (`00:00 – 02:30`)

### Key Talking Points
- Thank the ACM chapter organizers and welcome members.
- Frame the overarching thesis: For the first 70 years of computer science, writing software meant writing **deterministic rules**. A programmer understood a domain, codified its invariants into `if/else` branches, logic trees, or hand-crafted mathematical features, and guaranteed that input $x$ always yielded output $y$.
- Over the last decade—and especially since 2017 and late 2022—we have lived through the most consequential paradigm shift in computing history: moving from **explicit, deterministic logic** to **implicit, high-dimensional probabilistic representation** trained at planetary scale.

### Verbatim Delivery Script
> "Good evening everyone, and thank you for having me at our local ACM chapter tonight, November 18, 2026. Over the next hour, we are going to trace a 75-year arc across computer science. If you grew up writing C, Java, SQL, or Prolog, you grew up in a deterministic universe: you write the rules, the compiler translates them, and the machine executes them faithfully. Today, we interface with systems containing hundreds of billions of floating-point weights where no human wrote the rules for syntax, reasoning, or code synthesis—Instead, those capabilities emerged from self-supervised next-token prediction at scale. How did we get from Alan Turing's 1950 paper to autonomous agentic workflows? Let's dive in."

---

## Slide 1 — Seventy-Five Years of AI Paradigms (`02:30 – 05:00`)

### Key Talking Points
- Walk through the four macro-epochs on the visual timeline (`fig_paradigm_timeline.png`).
- **Epoch 1 (1950s–1980s):** Symbolic AI ("Good Old-Fashioned AI" or GOFAI). Boolean logic, search trees, and expert systems.
- **Epoch 2 (1990s–2000s):** Statistical Machine Learning. We stopped writing hard rules for classification and started fitting hyperplanes and ensembles (SVMs, Random Forests), but humans still had to hand-engineer the features.
- **Epoch 3 (2010s):** Deep Learning. Hierarchical representation learning on GPUs (AlexNet, CNNs, RNNs, Word2Vec) replaced hand-engineered features.
- **Epoch 4 (2017–2026+):** The Transformer & Foundation Model Era. Self-attention unlocked massive parallel pretraining, leading to scaling laws, RLHF alignment, and multi-step agentic reasoning.

### Transition Cue
> "Every paradigm shift starts with a foundational question. In 1950, Alan Turing asked the question that launched our field."

---

## Slide 2 — Alan Turing & The Imitation Game (1950) (`05:00 – 08:00`)

### Key Talking Points
- Reference Turing's landmark October 1950 paper in *Mind*: *"Computing Machinery and Intelligence."*
- Point out why Turing rejected the question *"Can machines think?"* as too ambiguous and loaded with philosophical baggage.
- Walk through the diagram (`fig_turing_test.png`): Interrogator $C$ communicates via a text-only teleprinter through an opaque wall with $A$ (a machine) and $B$ (a human).
- **Crucial insight for the LLM era:** Why did Turing choose a **text-only teleprinter**? Because it strips away physical appearance, voice synthesis, and motor robotics, isolating **natural language interaction** as the ultimate proxy for general intelligence. Seventy-two years later, ChatGPT conquered the public imagination through that exact same text-only teleprinter interface.

### Audience Takeaway
Turing didn't just propose a benchmark; he identified **natural language dialogue** as the universal substrate where all human knowledge, reasoning, and deception intersect.

---

## Slide 3 — Dartmouth Workshop: Coining "Artificial Intelligence" (1956) (`08:00 – 11:00`)

### Key Talking Points
- In the summer of 1956, **John McCarthy** (pictured on slide), **Marvin Minsky**, **Claude Shannon**, and **Nathaniel Rochester** organized the 8-week Dartmouth Summer Research Project on Artificial Intelligence.
- Read the famous conjecture from their 1955 proposal: *"Every aspect of learning or any other feature of intelligence can in principle be so precisely described that a machine can be made to simulate it."*
- Allen Newell and Herbert Simon debuted the **Logic Theorist**, which proved 38 of the first 52 theorems in Whitehead and Russell's *Principia Mathematica*.
- This birthed the **Physical Symbol System Hypothesis**: intelligence is the manipulation of discrete symbols according to formal syntactic rules.
- **Why did early optimism crash into the First AI Winter (1974)?** Because proving formal theorems is easy for machines, whereas commonsense perception and open-world ambiguity trigger a **combinatorial explosion** (Lighthill Report, 1973).

---

## Slide 4 — ELIZA: Symbolic Pattern Matching (1966) (`11:00 – 14:00`)

### Key Talking Points
- Point to the authentic terminal screenshot (`eliza.png`) of **Joseph Weizenbaum's ELIZA** running the `DOCTOR` script at MIT in 1966.
- Explain how ELIZA actually worked under the hood:
  1. Scan user input for a ranked keyword (e.g., `MOTHER`, `DEPRESSED`, `YOU`).
  2. Apply a decomposition template such as `(0 YOU 0 ME)`.
  3. Swap first- and second-person pronouns (`I` $\leftrightarrow$ `YOU`, `MY` $\leftrightarrow$ `YOUR`) and reassemble into a question: *"WHAT MAKES YOU THINK I HATE YOU?"*
- Emphasize that ELIZA had **zero semantic memory, zero world model, and zero statistical weights**. It was pure deterministic string manipulation.
- Yet Weizenbaum's own secretary asked him to leave the room so she could talk to ELIZA in private! This revealed the **ELIZA Effect**: our cognitive bias to attribute deep intentionality and empathy to any system that produces grammatically coherent natural language.

---

## Slide 5 — The Rosenblatt Perceptron & Connectionism (1958) (`14:00 – 17:00`)

### Key Talking Points
- While Symbolic AI dominated MIT and CMU, **Frank Rosenblatt** at Cornell Aeronautical Laboratory pursued a rival vision in 1958: **Connectionism**.
- Walk through the left side of the diagram (`fig_perceptron.png`): The Mark I Perceptron took a vector of pixel inputs $x_1, \dots, x_n$, multiplied them by adjustable potentiometer weights $w_i$, summed them with a bias $b$, and applied a hard Heaviside step function.
- The New York Times famously reported in 1958 that the Perceptron was *"the embryo of an electronic computer that the Navy expects will be able to walk, talk, see, write, reproduce itself and be conscious of its existence."*
- Walk through the right inset of the diagram: In 1969, **Marvin Minsky and Seymour Papert** published *Perceptrons*. They proved mathematically that a single-layer perceptron can only draw a single linear hyperplane—meaning it cannot even compute the 2-bit **XOR (Exclusive OR)** function!
- Because nobody yet knew how to train multi-layer networks reliably, connectionism was sidelined for nearly twenty years.

---

## Slide 6 — Garry Kasparov vs. IBM Deep Blue (1997) (`17:00 – 20:00`)

### Key Talking Points
- Fast-forward to May 1997 in New York City: World Chess Champion **Garry Kasparov** faces **IBM Deep Blue** (both pictured on slide).
- Deep Blue won the six-game rematch $3.5 - 2.5$, becoming a cultural watershed.
- **How did Deep Blue work?** It was the ultimate culmination of **deterministic symbolic search**:
  - A 30-node IBM RS/6000 SP supercomputer augmented with **480 custom VLSI chess chips**.
  - Evaluated **200 million chess positions per second** using parallel **Alpha-Beta minimax pruning**, quiescent search, and an endgame tablebase.
  - Its evaluation function had ~8,000 hand-designed features tuned with grandmaster consultation.
- **Why wasn't Deep Blue the path to General Intelligence?** Because chess is a **finite, discrete, perfect-information, closed-world game**. Deep Blue had zero neural networks, did not learn from self-play during the match, and could not generalize a single bit of its hardware to reading a paragraph of text or recognizing a face.

---

## Slide 7 — Statistical Machine Learning (1990s–2000s) (`20:00 – 23:00`)

### Key Talking Points
- In the 1990s, AI researchers realized that hand-coding deterministic rules for noisy real-world data (spam filtering, optical character recognition, credit fraud, speech) was impossible.
- The field pivoted to **Statistical Machine Learning** and **Empirical Risk Minimization** (walk through `fig_statistical_ml.png`):
  - **Support Vector Machines (Cortes & Vapnik, 1995):** Projected data into high-dimensional space via the **Kernel Trick** $K(x, x') = \langle \phi(x), \phi(x') \rangle$ and found the maximum-margin separating hyperplane.
  - **Ensemble Methods:** Leo Breiman's **Random Forests (2001)** and **Gradient Boosted Decision Trees (Friedman, 2001)** mastered tabular data by balancing the **Bias-Variance Tradeoff**.
- **Point out the pipeline bottleneck on the left of the diagram:** Every statistical ML model still required a human domain expert to hand-craft the feature extractor $\phi(x)$—SIFT or HOG descriptors for computer vision, MFCCs for audio, and TF-IDF or $n$-grams for text.

---

## Slide 8 — IBM Watson Wins *Jeopardy!* (2011) (`23:00 – 26:00`)

### Key Talking Points
- Point to the photo of the **IBM Watson *Jeopardy!* stage (`ibm_watson_jeopardy.png`)** from February 2011, where Watson defeated **Ken Jennings** (74-game streak) and **Brad Rutter** ($77,147 to $24,000 and $21,600).
- Why was *Jeopardy!* vastly harder than chess? Because clues rely on **puns, metaphors, irony, riddles, and open-domain natural language**.
- **How did David Ferrucci's DeepQA architecture work?**
  - Watson was a massive hybrid ensemble running on **90 IBM Power 750 servers (2,880 POWER7 processor cores and 15 TB of RAM)**—storing 200 million pages of encyclopedias, dictionaries, and Wikipedia in memory without internet access.
  - When a clue arrived, over **100 independentsymbolic and statistical modules** generated hundreds of candidate hypotheses in parallel, scored them across 500+ evidence dimensions (taxonomic match, temporal alignment, passage Term-Frequency), and fed those scores into a trained **regularized Logistic Regression meta-classifier**.
- **Historical significance:** Watson was the crowning monument of **feature-engineered statistical NLP**. Just 18 months after Watson's victory, deep neural networks rendered its entire hand-engineered pipeline obsolete.

---

## Slide 9 — Gradient Descent & Backpropagation (`26:00 – 29:00`)

### Key Talking Points
- How do you escape the Minsky-Papert XOR trap and eliminate hand-crafted feature engineering? By stacking multiple layers of neurons with **smooth, differentiable activation functions** and training them end-to-end.
- Walk through `fig_backprop_gd.png`:
  - **Left Panel — Stochastic Gradient Descent (SGD):** Instead of a discontinuous step function, we define a smooth loss landscape $\mathcal{L}(\theta)$ (e.g., cross-entropy) and iteratively step downhill opposite the gradient: $\theta_{t+1} = \theta_t - \eta \nabla_\theta \mathcal{L}(\theta_t)$.
  - **Right Panel — Backpropagation (Rumelhart, Hinton, & Williams, 1986):** By applying the multivariable calculus **Chain Rule** in reverse from the output loss back through every hidden layer, we compute exact credit assignment $\frac{\partial \mathcal{L}}{\partial W^{(l)}}$ for millions—or trillions—of weights in a single backward pass whose cost is proportional to the forward pass.

---

## Slide 10 — AlexNet (2012) & The Shift to Self-Supervised Learning (`29:00 – 32:30`)

### Key Talking Points
- Point to the left bar chart in `fig_alexnet_shift.png`: In September 2012, **Alex Krizhevsky, Ilya Sutskever, and Geoffrey Hinton** entered **AlexNet** into the ImageNet Large Scale Visual Recognition Challenge (1.2 million images across 1,000 categories).
- Traditional computer vision (SIFT + Fisher Vectors + SVMs) was stuck around 26–28% Top-5 error. AlexNet dropped the error rate by over **10 percentage points overnight to 15.3%**!
- **Three ingredients converged in AlexNet:**
  1. **Deep Convolutional Architecture** with non-saturating **ReLU** activations ($\max(0, x)$) and **Dropout** regularization.
  2. **Big Data:** Fei-Fei Li's labeled ImageNet dataset.
  3. **GPU Compute:** Trained for 6 days across two **NVIDIA GTX 580 GPUs (3 GB VRAM each)** using custom CUDA kernels.
- **Crucial Pivot (Right Panel of Diagram) — How Unsupervised / Self-Supervised Learning Overtook Supervised Learning:**
  - Supervised learning fueled the 2012–2016 boom, but it hit a hard ceiling: **human labeling cost**. Paying humans to label millions of radiograms, bounding boxes, or syntax trees is slow, expensive, and task-specific.
  - How did AI break through? By shifting to **Unsupervised / Self-Supervised Representation Learning**! Instead of relying on human labels $y$, **the data itself provides the supervision signal** (masking words in BERT or predicting the next token $x_t$ given $x_{<t}$ in GPT).
  - Self-supervision allowed models to leave behind百萬-row labeled datasets and ingest **the entire public internet (trillions of tokens)**—allowing general-purpose pretraining to overtake narrow supervised models across virtually every benchmark.

---

## Slide 11 — Deep Learning Architectures: CNNs, RNNs & GANs (`32:30 – 35:30`)

### Key Talking Points
- Walk across the three architectural pillars of the 2010s shown in `fig_cnn_rnn_gan.png`:
  1. **Convolutional Neural Networks (CNNs — Yann LeCun):** Exploit 2D spatial locality via sliding convolutional filters and pooling. Early layers learn Gabor-like edge detectors; middle layers learn textures and parts; deep layers learn whole objects.
  2. **Recurrent Neural Networks (RNNs) & LSTMs (Hochreiter & Schmidhuber, 1997):** Designed for variable-length sequential data (speech, text, time series) by passing a hidden state $h_t = f(W h_{t-1} + U x_t)$ across time steps. Point out the **fatal flaw**: you cannot compute step $t$ until step $t-1$ finishes! This $O(T)$ sequential dependency starved massively parallel GPUs and suffered from vanishing gradients over long contexts.
  3. **Generative Adversarial Networks (GANs — Ian Goodfellow et al., 2014):** Framed unsupervised generative modeling as a two-player zero-sum game between a **Generator $G(z)$** forging synthetic samples and a **Discriminator $D(x)$** trying to catch fakes: $\min_G \max_D \mathbb{E}[\log D(x)] + \mathbb{E}[\log(1 - D(G(z)))]$. GANs proved neural nets could synthesize photorealistic worlds.

---

## Slide 12 — Word Vectors & Sequence-to-Sequence Models (2013–2014) (`35:30 – 38:00`)

### Key Talking Points
- Before 2013, Symbolic AI and Statistical ML treated words as discrete, orthogonal atomic indices ("one-hot vectors"). The word *"hotel"* and the word *"motel"* had a dot product of zero.
- Walk through the left panel of `fig_embeddings_seq2seq.png`: **Word2Vec (Mikolov et al., 2013)** and **GloVe (Pennington et al., 2014)** trained shallow neural models to predict words from their surrounding context (*"You shall know a word by the company it keeps"* — J.R. Firth).
- Suddenly, language became **continuous geometry**: linear directions in $\mathbb{R}^{300}$ encoded gender, tense, and capital cities ($\vec{v}(\text{king}) - \vec{v}(\text{man}) + \vec{v}(\text{woman}) \approx \vec{v}(\text{queen})$).
- Walk through the right panel: In 2014, **Sutskever, Vinyals, and Le** introduced **Sequence-to-Sequence (Seq2Seq)** translation using an Encoder LSTM and a Decoder LSTM.
- **The Information Bottleneck:** Compressing a 100-word sentence into a single fixed-dimensional vector $c$ caused accuracy to collapse on long sequences—motivating **Bahdanau Attention (2015)** and setting the stage for 2017.

---

## Slide 13 — Transformers: *"Attention Is All You Need"* (2017) (`38:00 – 41:30`)

### Key Talking Points
- Highlight June 2017 as the single most important architectural inflection point of modern AI: **Ashish Vaswani and colleagues at Google Brain/Research** published *"Attention Is All You Need."*
- Their radical thesis: **Throw away recurrence and convolutions completely.**
- Walk through the left diagram in `fig_transformer.png`: **Scaled Dot-Product Self-Attention**:
  - Every token vector is projected into a **Query ($Q$)**, a **Key ($K$)**, and a **Value ($V$)**.
  - We compute pairwise compatibility between all tokens simultaneously via matrix multiplication $QK^\top$, scale by $\frac{1}{\sqrt{d_k}}$ to keep gradients well-behaved, apply $\text{softmax}$ to get attention weights, and take a weighted sum of Values $V$.
- **Why did the Transformer change history? Two reasons:**
  1. **$O(1)$ Sequential Path Length:** Token #1 and Token #10,000 interact directly in a single layer—no vanishing gradient across time steps.
  2. **Massive GPU Parallelism:** Because every token in a training sequence is known simultaneously (using a causal mask), training turns into dense **General Matrix Multiplications (GEMMs)**—mapping 100% onto NVIDIA Tensor Cores.

---

## Slide 14 — GPU Scaling Laws & Emergent Intelligence (GPT-3+) (`41:30 – 44:30`)

### Key Talking Points
- Once the Transformer unlocked GPU parallelism, researchers at OpenAI (**Kaplan et al., 2020**) and DeepMind (**Hoffmann et al., 2022 — Chinchilla**) discovered something extraordinary (left panel of `fig_scaling_emergence.png`):
- **Empirical Neural Scaling Laws:** Test cross-entropy loss $L(N, D, C)$ follows a smooth, predictable **power law** over more than **seven orders of magnitude** of compute $C$ (FLOPs), model parameters $N$, and dataset tokens $D$, with no sign of saturation.
- Now contrast the smooth loss curve on the left with the sharp phase transition on the right (`fig_scaling_emergence.png` — **Wei et al., 2022**):
  - When **GPT-3 (175 billion parameters, Brown et al., 2020)** crossed roughly $10^{23}$ training FLOPs, capabilities that were at **random chance** in smaller models (GPT-1, GPT-2)—such as **few-shot in-context learning**, multi-digit arithmetic, transliteration, and counterfactual reasoning—**emerged abruptly** without any task-specific gradient updates!
- Emphasize P.W. Anderson's famous physics maxim: *"More is different."* Quantitative scaling of next-token prediction produced qualitative cognitive phase transitions.

---

## Slide 15 — ChatGPT & Alignment via RLHF (November 2022) (`44:30 – 47:00`)

### Key Talking Points
- Ask the audience: *"If GPT-3 came out in May 2020, why didn't the general public experience the AI revolution until November 30, 2022?"*
- Because a raw base Transformer is an **internet document autocompleter**, not an assistant! If you ask a base model *"Explain how to sort an array in Python,"* it might autocomplete with *"Question 2: Explain how to sort a linked list in C++"* because it has seen thousands of exam papers on the web.
- Walk through the 4-stage alignment pipeline in `fig_rlhf_chatgpt.png` (**InstructGPT / Ouyang et al., 2022**):
  1. **Base Pretraining:** Self-supervised next-token prediction across trillions of tokens.
  2. **Supervised Fine-Tuning (SFT):** Human labelers write high-quality ideal responses to thousands of prompts.
  3. **Reward Modeling (RM):** Humans rank multiple model completions ($y_w \succ y_l$), training a reward network $r_\phi(x, y)$ via the Bradley-Terry preference loss.
  4. **Reinforcement Learning from Human Feedback (PPO / DPO):** The LLM policy $\pi_\theta$ maximizes human reward minus a KL-divergence penalty $\beta D_{\text{KL}}(\pi_\theta \,\|\, \pi_{\text{ref}})$ so it doesn't drift into reward hacking.
- **Result:** RLHF unlocked the latent knowledge of the base Transformer behind an intuitive conversational interface—reaching 100 million users in 60 days.

---

## Slide 16 — From Chatbots to Autonomous Agentic Workflows (`47:00 – 49:30`)

### Key Talking Points
- Contrast the left and right panels of `fig_agentic_workflows.png`:
- **2022–2023 was the Era of the Chatbot:** A human types a prompt, the LLM emits a single stream of tokens in one pass ("System 1" fast reflexive generation), and stops.
- **2024–2026+ is the Era of Agentic Workflows:**
  - Instead of treating the LLM as an isolated oracle, we embed it inside a closed-loop **Perception–Reasoning–Action cycle** (**ReAct — Yao et al., 2023; Toolformer; Model Context Protocol / MCP**).
  - The agent decomposes a high-level goal into sub-tasks, writes and executes code in a sandbox, queries databases or web APIs, reads compiler errors or test failures (**Environment Observation**), updates its episodic memory, and iterates until verification passes.
  - Inference-time compute scaling ("System 2" deliberative reasoning) allows agents to trade wall-clock time and token budget for dramatically higher reliability on complex software engineering and scientific research tasks.

---

## Slide 17 — Epilogue: From Determinism to Probabilistic Intelligence (`49:30 – 52:00`)

### Key Talking Points
- Bring the entire 60-minute narrative full circle using `fig_determinism_shift.png`.
- **The Old Paradigm (1950s–1980s Determinism):** $y = f(x)$. Every state transition was explicit, inspectable, and repeatable. It gave us rock-solid compilers, databases, and Deep Blue—but it shattered whenever it touched the messy, ambiguous, open-ended human world.
- **The New Paradigm (Non-Deterministic LLMs):** $y \sim P_\theta(y \mid x, T)$. Knowledge is distributed across billions of continuous weights; outputs are sampled stochastically from a conditional probability distribution.
  - That same probabilistic nature is **both a feature and a hazard**: creativity, synthesis, and open-world generalization are mathematical twins of hallucination and non-repeatability.
- **Where the Future Holds (2026 and Beyond):**
  - The future of computer science is **not** abandoning deterministic engineering; it is **Neuro-Symbolic Systems Engineering**—wrapping non-deterministic foundation models inside deterministic type checkers, formal verifiers, unit test harnesses, and sandboxed runtime guardrails.
- Thank the chapter and open the floor for Q&A!
