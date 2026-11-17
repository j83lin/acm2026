#set page(
  paper: "presentation-16-9",
  margin: (x: 2.2cm, top: 1.8cm, bottom: 1.6cm),
  header: locate(loc => {
    if loc.page() > 1 [
      #grid(
        columns: (1fr, auto),
        text(size: 10pt, fill: rgb("#57606a"), weight: "medium")[The Large Language Model Paradigm Shift],
        align(right)[#text(size: 10pt, fill: rgb("#57606a"))[OC ACM • Nov 18, 2026]]
      )
      #v(-2pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#d0d7de"))
    ]
  }),
  footer: locate(loc => {
    if loc.page() > 1 [
      #align(right)[#text(size: 8.5pt, fill: rgb("#a0aec0"))[#loc.page() / 23]]
    ]
  })
)

#set text(
  font: ("Liberation Sans", "DejaVu Sans", "Arial"),
  size: 12pt,
  fill: rgb("#24292f")
)

#set par(justify: false, leading: 0.62em)
#set list(spacing: 0.8em, marker: text(fill: rgb("#0969da"))[•])
#set enum(spacing: 0.8em)

#let slide-title(title) = {
  v(-0.35cm)
  text(size: 19pt, weight: "bold", fill: rgb("#0969da"))[#title]
  v(0.25cm)
}

#let slide-subtitle(sub) = {
  text(size: 13pt, weight: "medium", fill: rgb("#57606a"))[#sub]
  v(0.25cm)
}

#let callout(body, title: none) = {
  rect(
    fill: rgb("#f6f8fa"),
    stroke: (left: 4pt + rgb("#0969da")),
    radius: (right: 4pt),
    width: 100%,
    inset: 9pt
  )[
    #if title != none [
      #text(weight: "bold", fill: rgb("#0969da"))[#title]
      #v(3pt)
    ]
    #body
  ]
}

#let quote-box(body, author: none) = {
  rect(
    fill: rgb("#fff8c5"),
    stroke: (left: 4pt + rgb("#d4a72c")),
    radius: (right: 4pt),
    width: 100%,
    inset: 9pt
  )[
    #text(style: "italic", fill: rgb("#4d2d00"))[#body]
    #if author != none [
      #align(right)[#text(size: 9.5pt, weight: "bold", fill: rgb("#7a5200"))[#author]]
    ]
  ]
}

// ==========================================
// SLIDE 1: TITLE
// ==========================================
#align(center + horizon)[
  #v(0.8cm)
  #text(size: 26pt, weight: "bold", fill: rgb("#1f2328"))[The Large Language Model Paradigm Shift]
  #v(0.3cm)
  #text(size: 18pt, weight: "medium", fill: rgb("#0969da"))[From Determinism to General Intelligence]
  #v(1.4cm)
  #text(size: 18pt, weight: "bold", fill: rgb("#1f2328"))[Johnny Lin, PhD]
  #v(0.3cm)
  #text(size: 14pt, weight: "medium", fill: rgb("#57606a"))[OC ACM Meeting #h(8pt) • #h(8pt) November 18, 2026]
]

#pagebreak()

// ==========================================
// SLIDE 2: OUTLINE
// ==========================================
#slide-title[Lecture Outline]

#table(
  columns: (3fr, 5fr),
  stroke: 0.5pt + rgb("#d0d7de"),
  fill: (x, y) => if y == 0 { rgb("#0969da") } else if calc.even(y) { rgb("#f6f8fa") } else { none },
  align: (left, left),
  inset: 6.5pt,
  text(fill: white, weight: "bold", size: 9.5pt)[Section], text(fill: white, weight: "bold", size: 9.5pt)[Core Technical Focus],
  [*1. Early AI: Symbolic Logic vs. Connectionism*], [Turing Test (1950), Rosenblatt's Perceptron (1958), Expert Systems, Deep Blue & Watson],
  [*2. Deep Learning & Sequence Models (2010s)*], [AlexNet (2012), Supervised vs. Self-Supervised Shift, Word2Vec, LSTMs & Seq2Seq],
  [*3. The 2017 Transformer Breakthrough*], [Self-Attention ($Q, K, V$), $O(1)$ Path Length & Hardware Synergy],
  [*4. Scaling Laws, Emergence & ChatGPT*], [Neural Scaling Laws, Emergent Abilities, SFT & RLHF Alignment],
  [*5. The Frontier: Reasoning & Agency*], [System-2 Deliberate Reasoning, ReAct Loops & Tool Execution],
  [*6. Synthesis: 75 Years of AI in One Arc*], [Chronological Evolution of Paradigms, Mechanisms & Bottlenecks (1950–2026)],
  [*7. Conclusion: The Fundamental Paradigm Shift*], [The Great Inversion, Rich Sutton's *The Bitter Lesson* & Core Takeaways]
)

#pagebreak()

// ==========================================
// SLIDE 3: TURING & GOFAI
// ==========================================
#slide-title[Part 1: Early AI & Symbolic Logic (1950s–1970s)]
#slide-subtitle[Alan Turing, "GOFAI" & The Physical Symbol System Hypothesis]

- *Alan Turing & The Imitation Game (1950 — "Computing Machinery and Intelligence"):*
  - Replaced the metaphysical debate _"Can machines think?"_ with an operational benchmark: *The Turing Test*.
  - Established that *natural language conversation* is the ultimate behavioral metric of generalized intelligence.
- *The Physical Symbol System Hypothesis (Newell & Simon, 1976):*
  - Foundational axiom of Good Old-Fashioned AI: _A physical symbol system has the necessary and sufficient means for general intelligent action._
  - Intelligence was modeled strictly as *deterministic manipulation of discrete symbols* via formal logic.
- *Early Landmark Systems:*
  - *Dartmouth Workshop (1956):* Coined "Artificial Intelligence" (McCarthy, Minsky, Rochester, Shannon).
  - *Logic Theorist (1956 — Newell, Simon, Shaw):* First AI program; proved 38 theorems in _Principia Mathematica_.
  - *ELIZA (1966 — Joseph Weizenbaum, MIT):* Simulated a psychotherapist via regex pattern matching; revealed the *"ELIZA Effect"* (humans imputing deep comprehension to mindless reflection).
  - *SHRDLU (1970 — Terry Winograd, MIT):* Language understanding in a closed, deterministic "blocks world."

#pagebreak()

// ==========================================
// SLIDE 5: ROSENBLATT & PERCEPTRON
// ==========================================
#slide-title[Frank Rosenblatt, The Perceptron & Neural Networks]
#slide-subtitle[The Parallel Birth of Connectionism (1957–1986)]

- *McCulloch & Pitts (1943):* First mathematical abstraction of a biological neuron (threshold logic).
- *Frank Rosenblatt (1957/1958 — Cornell Aeronautical Lab):*
  - Built the *Mark I Perceptron* hardware: the first trainable artificial neural network.
  - *The Perceptron Learning Rule:* Weights were *learned from data* via error feedback:
    $ w_i arrow.l w_i + eta (y - hat(y)) x_i $
  - *New York Times (1958):* Navy hailed it as _"the embryo of a computer that will walk, talk, see, write, and be conscious."_
- *Minsky & Papert's Critique & The First AI Winter (1969):*
  - Mathematically proved that single-layer perceptrons *cannot solve non-linear functions (the XOR problem)*.
  - Crushed neural network funding for over a decade, leaving symbolic logic dominant.
- *The Connectionist Renaissance — Backpropagation (Rumelhart, Hinton & Williams, 1986):*
  - Generalized gradient descent across multi-layer networks via the chain rule, enabling hidden layers to learn non-linear internal representations and directly founding modern deep learning.

#pagebreak()

// ==========================================
// SLIDE 6: EXPERT SYSTEMS
// ==========================================
#slide-title[The Era of Expert Systems (1970s–1980s)]
#slide-subtitle[Scaling Determinism to Industrial Workflows]

#grid(
  columns: (1.5fr, 1fr),
  gutter: 15pt,
  [
    - *Architecture of an Expert System:*
      1. *Knowledge Base:* Explicit domain facts and heuristics hand-coded as production rules (`IF premise THEN conclusion`).
      2. *Inference Engine:* Logical deduction via forward chaining (data-driven) or backward chaining (goal-driven).
    - *Industrial Triumphs:*
      - *MYCIN (1972–1976, Shortliffe, Stanford):* ~600 rules diagnosing blood infections and antibiotic therapies; outperformed junior physicians in controlled clinical evaluations.
      - *XCON / R1 (1980, McDermott, CMU & DEC):* ~2,500 to 10,000+ rules configuring VAX supercomputers; saved DEC an estimated *\$25M–\$40M per year*.
  ],
  [
    #callout(
      [
        #align(center)[
          #text(weight: "bold")[Expert System Pipeline]
          #v(3pt)
          #rect(fill: white, stroke: 1pt + rgb("#0969da"), radius: 4pt, width: 90%)[Domain Experts]
          #text(size: 8.5pt)[$arrow.b$ Manual Interviews]
          #rect(fill: white, stroke: 1pt + rgb("#0969da"), radius: 4pt, width: 90%)[Knowledge Base]
          #text(size: 8.5pt)[$arrow.b$ Chaining Engine]
          #rect(fill: rgb("#e0f2fe"), stroke: 1pt + rgb("#0284c7"), radius: 4pt, width: 90%)[Deterministic Diagnosis]
        ]
      ],
      title: "Rule-Based Inference"
    )
  ]
)

#pagebreak()

// ==========================================
// SLIDE 7: WHY DETERMINISM HIT A WALL
// ==========================================
#slide-title[Why Determinism Hit a Wall]
#slide-subtitle[Combinatorial Explosion, Brittleness & The AI Winters]

- *1. The Knowledge Acquisition Bottleneck (Feigenbaum's Bottleneck):*
  - Humans possess vast *tacit knowledge* (*Polanyi's Paradox: "We know more than we can tell"*).
  - Maintaining 10,000+ interacting rules became unmanageable: adding rule #10,001 broke rules #412 and #3,890.
- *2. Extreme Brittleness Outside Closed Worlds:*
  - Zero graceful degradation: if inputs deviated slightly from the ontology, systems failed catastrophically.
  - Famous failure: A medical skin-disease expert system presented with data about a *rusting car* diagnosed it with *measles* because rust matched the red discoloration rule.
- *3. The Commonsense & Combinatorial Wall:*
  - *Cyc Project (1984, Doug Lenat):* Spent 40 years hand-coding millions of commonsense assertions (e.g., _"You can't be your own mother"_), yet still struggled with basic linguistic ambiguity.
- *Result: The Second AI Winter (late 1980s):* Maintenance costs exploded, specialized Lisp machines became obsolete against commodity PCs, and DARPA redirected funding.

#pagebreak()

// ==========================================
// SLIDE 8: DEEP BLUE & WATSON
// ==========================================
#slide-title[The Peak of Symbolic AI: IBM Deep Blue & IBM Watson]
#slide-subtitle[Masterpieces of Specialized Search and Curated NLP]

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #rect(fill: rgb("#f6f8fa"), stroke: 1pt + rgb("#0969da"), radius: 6pt, inset: 8pt)[
      #text(weight: "bold", size: 11pt, fill: rgb("#0969da"))[IBM Deep Blue (1997)]
      #v(2pt)
      #set text(size: 10pt)
      - *The Triumph:* Defeated World Champion Garry Kasparov (3.5–2.5).
      - *The Engine:* Evaluated *200M positions/sec* via custom VLSI ASICs, alpha-beta minimax search & grandmaster evaluation heuristics.
      - *The Limitation:* Zero general intelligence. Could not play checkers or read a word. Pure closed-world search.
    ]
  ],
  [
    #rect(fill: rgb("#f0fdf4"), stroke: 1pt + rgb("#16a34a"), radius: 6pt, inset: 8pt)[
      #text(weight: "bold", size: 11pt, fill: rgb("#16a34a"))[IBM Watson (2011)]
      #v(2pt)
      #set text(size: 10pt)
      - *The Triumph:* Defeated champions Ken Jennings & Brad Rutter on _Jeopardy!_.
      - *The Engine:* *DeepQA Architecture*—ensemble of 100+ NLP modules, rule-based parsers, ontologies & confidence rankers.
      - *The Wall ("Watson for Oncology"):* Stumbled in clinical medicine. Hand-engineered features failed on messy hospital notes.
    ]
  ]
)

#v(0.15cm)
#rect(fill: rgb("#fff8c5"), stroke: (left: 4pt + rgb("#d4a72c")), radius: (right: 4pt), width: 100%, inset: 8pt)[
  #text(size: 9.8pt, style: "italic", fill: rgb("#4d2d00"))[
    *The Historical Lesson:* Watson was the summit of hand-engineered NLP. Its struggles in real-world oncology proved that open-world language cannot be solved by stacking human rules and ontologies—mandating continuous vector representations.
  ]
]

#pagebreak()

// ==========================================
// SLIDE 8: PART 2 - ALEXNET & SUPERVISION SHIFT
// ==========================================
#slide-title[Part 2: AlexNet & The Supervision Shift (2012–2013)]
#slide-subtitle[From Supervised Human Labeling to Unsupervised / Self-Supervised Learning]

#grid(
  columns: (1.15fr, 1fr),
  gutter: 14pt,
  [
    - *The 2012 Deep Learning Ignition — AlexNet:*
      - *Krizhevsky, Sutskever & Hinton (2012):* Trained an 8-layer CNN across two NVIDIA GTX 580 GPUs on *ImageNet* (1.2M human-labeled images, 1,000 classes).
      - Slashed ILSVRC error rate from *26.2% $arrow.r$ 15.3%*, proving deep neural nets + GPUs beat hand-crafted features.
    - *The Supervised Learning Bottleneck:*
      - AlexNet was *purely supervised*: every training step required a manual human label $(x_i, y_i)$.
      - Crowdsourcing $10^6$ labeled photos worked for vision, but you *cannot* hand-label trillions of words of human thought and syntax.
  ],
  [
    #rect(fill: rgb("#f6f8fa"), stroke: 1pt + rgb("#0969da"), radius: 6pt, inset: 8pt)[
      #text(weight: "bold", size: 10.5pt, fill: rgb("#0969da"))[Supervised Learning (AlexNet, 2012)]
      #v(2pt)
      #set text(size: 9.5pt)
      - *Supervision:* Explicit human labels $(x_i, y_i)$.
      - *Data Ceiling:* Capped at \~10#super[5]–10#super[6] samples by human annotation cost and time.
    ]
    #v(5pt)
    #rect(fill: rgb("#f0fdf4"), stroke: 1pt + rgb("#16a34a"), radius: 6pt, inset: 8pt)[
      #text(weight: "bold", size: 10.5pt, fill: rgb("#16a34a"))[Unsupervised / Self-Supervised (NLP, 2013+)]
      #v(2pt)
      #set text(size: 9.5pt)
      - *Supervision:* Raw data supervises itself (predict masked or adjacent words).
      - *Scale Unlocked:* *Zero human labeling* — scales to $10^12+$ raw internet tokens!
    ]
  ]
)

#pagebreak()

// ==========================================
// SLIDE 10: WORD2VEC & VECTOR GEOMETRY
// ==========================================
#slide-title[Turning Language into Continuous Vector Geometry]
#slide-subtitle[Word2Vec (2013), GloVe (2014) & Semantic Linear Algebra]

- *The Flaw of Symbolic / One-Hot Representations:*
  - Words were orthogonal vectors of vocabulary size $|V| approx 50,000$:
    $ vec(w)_"hotel" = [0, 0, dots, 1, dots, 0], quad vec(w)_"motel" = [0, 1, dots, 0, dots, 0] $
  - *The Orthogonality Problem:* $vec(w)_"hotel" dot vec(w)_"motel" = 0$. Zero mathematical notion of semantic similarity!
- *The Distributional Hypothesis (J.R. Firth, 1957):* _"You shall know a word by the company it keeps."_
- *The Breakthrough — Word2Vec (Mikolov et al., 2013) & GloVe (2014):*
  - Trained shallow neural nets (Skip-Gram & CBOW) on billions of unlabeled words to predict context.
  - Compressed discrete words into dense, continuous vectors $vec(v) in bb(R)^300$.
- *Language Becomes Linear Algebra:*
  $ vec(v)("King") - vec(v)("Man") + vec(v)("Woman") approx vec(v)("Queen") $
  $ vec(v)("Paris") - vec(v)("France") + vec(v)("Italy") approx vec(v)("Rome") $

#pagebreak()

// ==========================================
// SLIDE 10: SEQUENCE MODELING (RNN, LSTM, SEQ2SEQ)
// ==========================================
#slide-title[Sequence Modeling: RNNs, LSTMs & Seq2Seq]
#slide-subtitle[Moving from Words to Sentences]

#grid(
  columns: (1.4fr, 1fr),
  gutter: 15pt,
  [
    - *Recurrent Neural Networks (RNNs):*
      - Process tokens step-by-step, maintaining recurrent hidden state:
        $ h_t = tanh(W_(h h) h_(t-1) + W_(x h) x_t + b) $
    - *Long Short-Term Memory (LSTM — Hochreiter & Schmidhuber, 1997):*
      - Introduced memory cells and gating (*input, forget, output gates*) to preserve gradients across time steps.
    - *Sequence-to-Sequence (Seq2Seq — Sutskever, Vinyals & Le, 2014):*
      - *Encoder* reads entire sequence into vector $c$; *Decoder* generates target sequence.
      - Powered the end-to-end rewrite of Google Translate in 2016.
  ],
  [
    #callout(
      [
        #align(center)[
          #text(weight: "bold")[Seq2Seq Architecture]
          #v(3pt)
          #rect(fill: white, stroke: 1pt + rgb("#0969da"), radius: 4pt, width: 90%)[Encoder LSTM]
          #text(size: 8.5pt)[$arrow.b$ Compresses to $c in bb(R)^d$]
          #rect(fill: rgb("#fee2e2"), stroke: 1pt + rgb("#ef4444"), radius: 4pt, width: 90%)[Information Bottleneck]
          #text(size: 8.5pt)[$arrow.b$ Unrolls word-by-word]
          #rect(fill: white, stroke: 1pt + rgb("#0969da"), radius: 4pt, width: 90%)[Decoder LSTM]
        ]
      ],
      title: "Recurrent Flow"
    )
  ]
)

#pagebreak()

// ==========================================
// SLIDE 11: THE SEQUENTIAL BOTTLENECK
// ==========================================
#slide-title[The Sequential Bottleneck of Recurrent Models]
#slide-subtitle[Why RNNs Could Not Scale to Modern Foundation Models]

- *1. The Fixed-Vector Compression Bottleneck:*
  - Compressing an entire 100-word paragraph into a single vector $c in bb(R)^d$ loses fine-grained nuances from early tokens.
- *2. Vanishing & Exploding Gradients ($O(N)$ Path Length):*
  - Backpropagation Through Time (BPTT) multiplies Jacobians across $N$ steps; dependencies beyond ~100–200 tokens degrade sharply.
- *3. The Fatal Hardware Constraint: Zero Parallelization Across Time:*
  - To compute hidden state $h_t$, you *must* wait for $h_(t-1)$.
  - Modern GPUs possess thousands of parallel arithmetic cores designed for massive matrix multiplication, yet RNN training was constrained to sequential for-loops!
- *The Bridge: Bahdanau Attention (Bahdanau, Cho & Bengio, 2014):*
  - Allowed Decoder to dynamically look back across all Encoder states $(h_1, dots, h_N)$ via learned alignment weights.
  - *The 2017 Epiphany:* If attention connects any two tokens directly, *why keep the recurrent backbone at all?*

#pagebreak()

// ==========================================
// SLIDE 12: PART 3 - THE TRANSFORMER
// ==========================================
#slide-title[Part 3: The 2017 Transformer Breakthrough]
#slide-subtitle["Attention Is All You Need" (Vaswani et al., Google Brain / Research, 2017)]

- *The Radical Premise:* Discard recurrence and convolutions *entirely*. Process all sequence tokens *simultaneously* using *Self-Attention* and *Positional Encodings*.
- *Path Length Comparison Between Any Two Tokens:*
  - *RNN / LSTM:* $O(N)$ sequential operations (signals degrade across sequence length).
  - *Transformer Self-Attention:* $O(1)$ operations—Token 1 attends directly to Token 4,000 in a single layer!

#v(0.25cm)
#grid(
  columns: (1fr, 1fr),
  gutter: 15pt,
  [
    #rect(fill: rgb("#fee2e2"), stroke: 1pt + rgb("#ef4444"), radius: 6pt, inset: 9pt)[
      #text(weight: "bold", fill: rgb("#b91c1c"))[RNN / LSTM: Sequential Execution]
      #v(3pt)
      $t_1 arrow.r t_2 arrow.r t_3 arrow.r dots arrow.r t_N$       #text(size: 9.5pt, fill: rgb("#7f1d1d"))[Sequential $O(N)$ time dependency. Hardware starved.]
    ]
  ],
  [
    #rect(fill: rgb("#f0fdf4"), stroke: 1pt + rgb("#22c55e"), radius: 6pt, inset: 9pt)[
      #text(weight: "bold", fill: rgb("#15803d"))[Transformer: Massively Parallel]
      #v(3pt)
      $[t_1, t_2, t_3, dots, t_N] ==> "All-to-All Attention"$       #text(size: 9.5pt, fill: rgb("#14532d"))[Simultaneous $O(1)$ step. Fully saturates GPU cores.]
    ]
  ]
)

#pagebreak()

// ==========================================
// SLIDE 13: INSIDE SELF-ATTENTION
// ==========================================
#slide-title[Inside Self-Attention: Queries, Keys & Values]
#slide-subtitle[How Transformers Route Context Dynamically]

- *The Scaled Dot-Product Attention Equation (Vaswani et al., 2017):*
  $ "Attention"(Q, K, V) = "softmax"((Q K^T) / sqrt(d_k)) V $
- *The Database Retrieval Analogy for Every Token $x_i$:*
  - *Query ($Q = X W_Q$):* _"What semantic context am I looking for?"_
  - *Key ($K = X W_K$):* _"What identity or feature do I advertise?"_
  - *Value ($V = X W_V$):* _"What actual information do I pass along if matched?"_
  - $1 / sqrt(d_k)$ prevents dot-product values from growing too large in high dimensions, preserving clean gradients.
- *Multi-Head Attention:*
  - Computes $h$ attention heads in parallel across learned subspaces:
    - *Head 1:* Resolves pronoun coreference (*"The animal didn't cross the street because #underline[it] was tired"* $arrow$ *it* attends to *animal*).
    - *Head 2:* Tracks syntactic verb-object relationships.
    - *Head 3:* Tracks punctuation and paragraph structure.

#pagebreak()

// ==========================================
// SLIDE 14: HARDWARE SYNERGY & PRE-TRAINING
// ==========================================
#slide-title[Hardware Synergy & The Pre-Training Explosion]
#slide-subtitle[Why Transformers + GPUs Unlocked Internet-Scale Training]

- *Synergy with GPU / TPU Tensor Cores:*
  - Self-attention ($Q K^T V$) and Feed-Forward Networks (FFNs) are almost pure *General Matrix Multiplications (`GEMM`)*.
  - Exactly aligned with NVIDIA Tensor Core architectures (Volta 2017, Ampere 2020, Hopper 2022) and Google TPUs.
- *The Self-Supervised Objective — Causal Language Modeling:*
  $ cal(L)(theta) = - sum_(t=1)^T log P(w_t | w_1, w_2, dots, w_(t-1); theta) $
  - *Zero human labeling needed:* Every word on the internet acts as a supervisory training target for the words that preceded it!
- *Two Branches of the Transformer Family Tree:*
  - *Encoder-Only (BERT — Devlin et al., 2018):* Masked language modeling for search & text classification.
  - *Decoder-Only (GPT-1/2/3 — Radford et al., 2018–2020):* Autoregressive next-token prediction—which proved to be the foundation for general intelligence.

#pagebreak()

// ==========================================
// SLIDE 15: PART 4 - SCALING LAWS
// ==========================================
#slide-title[Part 4: Scaling Laws & Returns on Compute]
#slide-subtitle[Predictable Empirical Physics in Neural Networks]

- *Kaplan Scaling Laws (Kaplan et al., OpenAI, Jan 2020):*
  - Cross-entropy test loss $L$ decreases as a smooth *power law* across orders of magnitude against three primary budgets:
    $ L(N) prop (N_c / N)^(alpha_N), quad L(D) prop (D_c / D)^(alpha_D), quad L(C) prop (C_c / C)^(alpha_C) $
  - Showed that performance depends very little on hyperparameter tuning (depth vs. width) and overwhelmingly on scale.
- *Chinchilla Compute-Optimal Scaling (Hoffmann et al., DeepMind, Mar 2022):*
  - Re-evaluated Kaplan's data and proved that early LLMs (like 175B GPT-3) were *undertrained* on data.
  - *The Chinchilla Prescription:* Parameters $N$ and training tokens $D$ must scale in *equal 1:1 proportion* (~20 tokens per parameter for compute-optimal training).
  - Chinchilla (70B params on 1.4T tokens) heavily outperformed GPT-3 (175B params on 300B tokens) across every benchmark.

#pagebreak()

// ==========================================
// SLIDE 16: EMERGENT ABILITIES
// ==========================================
#slide-title[Emergent Abilities of Large Language Models]
#slide-subtitle["More Is Different" — From Quantitative Scale to Qualitative Shifts]

#quote-box(
  [“An ability is emergent if it is not present in smaller models but is present in larger models; thus it cannot be predicted simply by extrapolating the performance of smaller models.”],
  author: [— Wei et al., "Emergent Abilities of Large Language Models" (2022)]
)

#v(0.2cm)
- *Why Smooth Loss Causes Sharp Capability Jumps:*
  - While cross-entropy loss decreases smoothly, multi-step problem solving requires multiple correct tokens in sequence.
  - If a 5-step deduction improves from 70% to 95% per-step accuracy, overall task success jumps non-linearly from $0.70^5 approx 16.8%$ to $0.95^5 approx 77.4%$.
- *Capabilities Unlocked by Scale (GPT-3, 175B Parameters — Brown et al., 2020):*
  - *In-Context Learning (Few-Shot):* Solving novel tasks from prompt demonstrations alone with *zero weight updates*.
  - Multi-step arithmetic, cross-lingual translation, Python code synthesis, and logical reasoning appearing abruptly past ~$10^22$ FLOPs.

#pagebreak()

// ==========================================
// SLIDE 17: VISUALIZING SCALING & EMERGENCE (2018-2026)
// ==========================================
#v(-0.45cm)
#text(size: 16pt, weight: "bold", fill: rgb("#0969da"))[Scaling Laws & Emergent Capabilities: GPT-1 to Frontier (2018–2026)]
#v(1pt)
#text(size: 10pt, weight: "medium", fill: rgb("#57606a"))[How 7+ Orders of Magnitude of Compute Turned Smooth Loss Decay into Phase Transitions]
#v(2pt)

#align(center)[
  #image("scaling_emergence_graphic.svg", width: 95%)
]

#v(1pt)
#[
  #set text(size: 7.4pt)
  #table(
    columns: (1.3fr, 1.25fr, 1.15fr, 3.3fr),
    stroke: 0.5pt + rgb("#d0d7de"),
    fill: (x, y) => if y == 0 { rgb("#0969da") } else if calc.even(y) { rgb("#f6f8fa") } else { none },
    align: (left, left, left, left),
    inset: (x: 4.5pt, y: 2.5pt),
    text(fill: white, weight: "bold")[Era & Models], text(fill: white, weight: "bold")[Scale (Params / Data)], text(fill: white, weight: "bold")[Compute (FLOPs)], text(fill: white, weight: "bold")[Key Emergent Capabilities Unlocked],
    [*2018: GPT-1*], [117M • \~1B words], [\~$10^19$], [Local syntax & grammar; required task-specific fine-tuning],
    [*2019: GPT-2*], [1.5B • 40GB WebText], [\~$1.5 times 10^21$], [Multi-paragraph fluency, rudimentary zero-shot reading comprehension],
    [*2020: GPT-3*], [175B • 300B tokens], [$3.14 times 10^23$], [*Wave 1:* Few-shot In-Context Learning (ICL), 3-digit math, translation],
    [*2021–22: PaLM / GPT-3.5*], [70B–540B • 1.4T+ tok], [\~$10^24$], [*Wave 2a:* Chain-of-Thought (CoT) reasoning, Codex Python synthesis, RLHF chat],
    [*2023–24: GPT-4 / Claude 3.5*], [MoE / 405B • 15T tok], [\~$2–4 times 10^25$], [*Wave 2b:* Multimodal vision/audio, 128K–2M context, JSON function calling],
    [*2025–26: o3 / R1 / Claude 4*], [Frontier + RL Scaling], [$10^25–10^26+$ (+RL)], [*Wave 3:* System-2 verification, Olympiad math, Claude Code harnesses & Agent Swarms]
  )
]

#pagebreak()

// ==========================================
// SLIDE 18: ALIGNMENT & CHATGPT
// ==========================================
#slide-title[The Alignment Problem & The ChatGPT Moment]
#slide-subtitle[Turning Raw Text Autocompleters into Helpful Assistants]

- *Why Raw Base Models Were Unusable by Non-Engineers:*
  - Base models autocomplete internet text. Asked _"How do I bake a cake?"_, a base LLM might append three more forum questions or write a fictional dialogue.
- *The Post-Training Alignment Breakthroughs:*
  1. *Supervised Fine-Tuning (SFT / FLAN — Wei et al., 2021):* Fine-tuning on thousands of `(instruction, helpful response)` pairs.
  2. *Reinforcement Learning from Human Feedback (RLHF — InstructGPT, Ouyang et al., 2022):*
     - Humans rank multiple candidate completions ($A > B > C$).
     - Train a *Reward Model* $r_phi(x, y)$ on human preferences, then optimize the policy using PPO with a KL penalty.
- *November 30, 2022 — The Launch of ChatGPT:*
  - Combined a scaled Transformer (`gpt-3.5-turbo`) with conversational RLHF.
  - Reached *100 million monthly active users in 2 months* (UBS)—fastest mainstream consumer technology adoption in history.

#pagebreak()

// ==========================================
// SLIDE 18: PART 5 - REASONING FRONTIER
// ==========================================
#slide-title[Part 5: The Emerging Frontier — Reasoning]
#slide-subtitle[From System-1 Intuition to System-2 Deliberation]

#table(
  columns: (2fr, 3.5fr, 4fr),
  stroke: 0.5pt + rgb("#d0d7de"),
  fill: (x, y) => if y == 0 { rgb("#0969da") } else if calc.even(y) { rgb("#f6f8fa") } else { none },
  align: (left, left, left),
  inset: 6.5pt,
  text(fill: white, weight: "bold", size: 9.5pt)[Dimension], text(fill: white, weight: "bold", size: 9.5pt)[Classical Chat LLM (2022–2023)], text(fill: white, weight: "bold", size: 9.5pt)[Reasoning Frontier (2024–Present)],
  [*Cognitive Mode*], [System 1 (Immediate next-token output)], [System 2 (Deliberation, reflection, verification)],
  [*Compute Axis*], [Pre-training compute only (Fixed tokens)], [Pre-training + Post-training RL + *Test-Time Compute*],
  [*Mechanism*], [Greedy / nucleus autoregressive pass], [Internal Chain-of-Thought, search trees, backtracking],
  [*Exemplars*], [GPT-3.5, GPT-4 (original), PaLM 2], [OpenAI o1 / o3, DeepSeek-R1, Gemini Thinking]
)

#v(0.15cm)
#callout(
  [
    *Inference-Time Scaling Laws:* Giving the model extra compute budget *at test time* to generate hidden reasoning tokens unlocks massive performance jumps on complex math olympiads, formal logic, and competitive programming.
  ]
)

#pagebreak()

// ==========================================
// SLIDE 19: TOOL EXECUTION & AGENTS
// ==========================================
#slide-title[Autonomous Agents, Tool Calling, MCP & Agent Swarms]
#slide-subtitle[From Passive Chatbots to Thinking Models, Agent Harnesses & Multi-Agent Swarms]

#grid(
  columns: (1.48fr, 1fr),
  gutter: 12pt,
  [
    #set text(size: 8.9pt)
    - *1. Thinking Models & The ReAct Loop (Yao et al., ICLR 2023 / arXiv 2022):*
      - Replaces passive, single-turn chatbots (`Prompt` $arrow.r$ `Reply`) with a closed-loop control cycle: *`Thought` $arrow.r$ `Action` $arrow.r$ `Observation`*, interleaving reasoning traces with actions and error recovery.
    - *2. Toolformer (Schick et al., Meta AI, NeurIPS 2023) & Function Calling (OpenAI, 2023):*
      - *Toolformer* proved LLMs can *self-teach* inline API calls (calculator, search) via self-supervision whenever tool outputs lower next-token loss; *Function Calling* standardized structured JSON Schema calls (`name`, typed `arguments`).
    - *3. Model Context Protocol (MCP — Anthropic, Nov 2024) — "USB-C for AI":*
      - Open standard connecting *MCP Clients* (agents/IDEs) to *MCP Servers* (*Tools*, *Resources*, *Prompts*), solving the $M times N$ integration bottleneck.
    - *4. Frontier Agent Harnesses & Multi-Agent Swarms (2025–2026):*
      - *Agent Harnesses (Claude Code, OpenAI Codex CLI, Gemini CLI / Antigravity):* Runtime wrappers providing sandboxed bash/file execution, permission gates, and *context compaction* for multi-hour coding.
      - *Subagents & Agent Swarms:* Lead orchestrators spawn isolated *subagents* (preventing context bloat) or parallel *agent swarms* across git worktrees (architect, coder, verifier) to divide-and-conquer repo-scale tasks.
  ],
  [
    #callout(
      [
        #align(center)[
          #text(weight: "bold", size: 9.3pt)[Frontier Agent Harness & Swarm]
          #v(2.5pt)
          #rect(fill: white, stroke: 1pt + rgb("#0969da"), radius: 4pt, width: 96%, inset: 4.5pt)[*1. Lead Thinking Model + Harness* \ #text(size: 7.8pt, fill: rgb("#57606a"))[Claude Code / Codex • `Thought` & Compaction]]
          #text(size: 7.6pt)[$arrow.b$ JSON `Action` / Task Delegation]
          #rect(fill: white, stroke: 1pt + rgb("#0969da"), radius: 4pt, width: 96%, inset: 4.5pt)[*2. MCP Servers & Subagent Swarm* \ #text(size: 7.8pt, fill: rgb("#57606a"))[Tools/Resources • Parallel Isolated Contexts]]
          #text(size: 7.6pt)[$arrow.b$ Sandboxed Execution]
          #rect(fill: rgb("#f0fdf4"), stroke: 1pt + rgb("#16a34a"), radius: 4pt, width: 96%, inset: 4.5pt)[*3. External Environment* \ #text(size: 7.8pt, fill: rgb("#15803d"))[Bash, Compiler, Test Suite, Git Worktrees]]
          #text(size: 7.6pt)[$arrow.b$ Ground-Truth `Observation` (Logs/Diffs)]
          #rect(fill: rgb("#e0f2fe"), stroke: 1pt + rgb("#0284c7"), radius: 4pt, width: 96%, inset: 4.5pt)[*4. Self-Correct & Loop Until Verified*]
        ]
      ],
      title: "Closed-Loop Agency (2025–2026)"
    )
  ]
)

#pagebreak()

// ==========================================
// SLIDE 20: PART 6 - SYNTHESIS & 75-YEAR ARC
// ==========================================
#v(-0.4cm)
#text(size: 16pt, weight: "bold", fill: rgb("#0969da"))[Part 6: Synthesis — 75 Years of AI in One Arc]
#v(2pt)
#text(size: 10.5pt, weight: "medium", fill: rgb("#57606a"))[Chronological Evolution of Paradigms, Mechanisms, and Bottlenecks (1950–2026)]
#v(3pt)

#[
  #set text(size: 8.5pt)
  #table(
    columns: (0.9fr, 1.7fr, 2.7fr, 2.7fr),
    stroke: 0.5pt + rgb("#d0d7de"),
    fill: (x, y) => if y == 0 { rgb("#0969da") } else if calc.even(y) { rgb("#f6f8fa") } else { none },
    align: (left, left, left, left),
    inset: (x: 5pt, y: 4.2pt),
    text(fill: white, weight: "bold", size: 8.5pt)[Era], text(fill: white, weight: "bold", size: 8.5pt)[Paradigm], text(fill: white, weight: "bold", size: 8.5pt)[Core Mechanism], text(fill: white, weight: "bold", size: 8.5pt)[Fatal Bottleneck],
    [*1950*], [The Turing Test], [The Imitation Game behavioral benchmark], [Lack of computational substrate],
    [*1957–58*], [The Perceptron], [Frank Rosenblatt; error-driven learning rule], [Single-layer XOR inseparability (Minsky & Papert)],
    [*1970s–80s*], [Expert Systems], [Hand-coded rules, logic inference (MYCIN, XCON)], [Tacit knowledge & combinatorial maintenance wall],
    [*1986*], [Connectionist Revival], [Rumelhart, Hinton, Williams; Backpropagation], [Hardware limits; lack of internet-scale data],
    [*1990s*], [Specialized Search], [IBM Deep Blue (1997); brute-force search], [Zero generalizability; narrow closed-world],
    [*2010–11*], [Curated NLP], [IBM Watson (2011); DeepQA feature pipelines], [Brittle feature engineering in open domains],
    [*2012*], [Supervised DL], [AlexNet (Krizhevsky, Sutskever, Hinton) on GPUs], [Human-labeling bottleneck (\~$10^6$ manual labels)],
    [*2013–16*], [Self-Supervised NLP], [Word vectors (Word2Vec), RNNs, Seq2Seq], [$O(N)$ sequential training dependency on GPUs],
    [*2017–20*], [The Transformer], [Self-attention, Tensor Cores, pre-training], [Unaligned raw completions, high compute cost],
    [*2020–22*], [Emergence & RLHF], [Scaling laws, in-context learning, ChatGPT], [Hallucinations, fixed System-1 compute],
    [*2024–+*], [Reasoning & Agency], [Test-time compute scaling, ReAct agent loops], [Compounding errors, agent governance]
  )
]

#pagebreak()

// ==========================================
// SLIDE 21: PART 7 - CONCLUSION: THE FUNDAMENTAL PARADIGM SHIFT
// ==========================================
#slide-title[Part 7: Conclusion — The Fundamental Paradigm Shift]
#slide-subtitle[Summarizing 75 Years: From Hand-Coded Logic to Emergent Systems]

#grid(
  columns: (1fr, 1fr),
  gutter: 14pt,
  [
    #rect(fill: rgb("#f6f8fa"), stroke: 1pt + rgb("#d0d7de"), radius: 6pt, inset: 8pt)[
      #text(weight: "bold", size: 10.5pt, fill: rgb("#0969da"))[Classical Programming / Symbolic AI]
      #v(4pt)
      #set text(size: 9.8pt)
      - *Software 1.0:* Humans engineer explicit rules & heuristics.
      - *Inference:* Deterministic execution of formal logic.
      - *Failure Mode:* Unforgiving brittleness on real-world ambiguity.
    ]
  ],
  [
    #rect(fill: rgb("#f0fdf4"), stroke: 1pt + rgb("#86efac"), radius: 6pt, inset: 8pt)[
      #text(weight: "bold", size: 10.5pt, fill: rgb("#16a34a"))[Modern Foundation Models]
      #v(4pt)
      #set text(size: 9.8pt)
      - *Software 2.0 / 3.0:* Humans specify loss & architecture.
      - *Inference:* Continuous vector transformations via compute.
      - *Outcome:* Representations & reasoning *emerge* from data.
    ]
  ]
)

#v(0.2cm)
#quote-box(
  [“The biggest lesson that can be read from 70 years of AI research is that general methods that leverage computation are ultimately the most effective, and by a large margin... We have to learn the bitter lesson that building in how we think we think does not work in the long run.”],
  author: [— Rich Sutton, "The Bitter Lesson" (2019)]
)

#v(0.2cm)
#rect(fill: rgb("#f6f8fa"), stroke: 1pt + rgb("#0969da"), radius: 4pt, width: 100%, inset: (x: 9pt, y: 6pt))[
  #set text(size: 9pt)
  *Three Concluding Takeaways:* #h(6pt)
  *1.* Continuous representations beat hand-crafted rules. #h(6pt)
  *2.* Transformers + GPU scale unlocked emergence. #h(6pt)
  *3.* RLHF + agentic tools united neural & deterministic AI.
]

#pagebreak()

// ==========================================
// SLIDE 22: REFERENCES
// ==========================================
#slide-title[Verified Primary Sources & References]
#slide-subtitle[Landmark Papers Tracing the Paradigm Shift]

#columns(2, gutter: 15pt)[
  #set text(size: 6.8pt)
  1. *Turing, A. M. (1950).* _Computing Machinery and Intelligence._ Mind, 59(236), 433–460.
  2. *Newell, A., Shaw, J. C., & Simon, H. A. (1956).* _The Logic Theory Machine._ IRE Trans. Info. Theory.
  3. *Rosenblatt, F. (1958).* _The Perceptron: A Probabilistic Model for Brain Organization._ Psych. Review.
  4. *Weizenbaum, J. (1966).* _ELIZA—A Computer Program for Study of Natural Language._ CACM.
  5. *Minsky, M., & Papert, S. (1969).* _Perceptrons: Introduction to Computational Geometry._ MIT Press.
  6. *Shortliffe, E. H. (1976).* _Computer-Based Medical Consultations: MYCIN._ Elsevier.
  7. *Rumelhart, Hinton & Williams (1986).* _Learning representations by back-propagating errors._ Nature.
  8. *Campbell, Hoane & Hsu (2002).* _Deep Blue._ Artificial Intelligence, 134(1-2), 57–83.
  9. *Ferrucci, D., et al. (2010).* _Building Watson: Overview of DeepQA._ AI Magazine.
  10. *Hochreiter & Schmidhuber (1997).* _Long Short-Term Memory (LSTM)._ Neural Computation.
  11. *Krizhevsky, Sutskever & Hinton (2012).* _ImageNet Classification with Deep CNNs (AlexNet)._ NeurIPS.
  12. *Mikolov et al. (2013).* _Efficient Estimation of Word Representations (Word2Vec)._ arXiv:1301.3781.
  13. *Sutskever, Vinyals & Le (2014).* _Sequence to Sequence Learning with Neural Networks._ NeurIPS.
  14. *Bahdanau, Cho & Bengio (2015).* _Neural Machine Translation by Jointly Learning to Align and Translate._ ICLR (arXiv:1409.0473).
  15. *Vaswani et al. (2017).* _Attention Is All You Need._ NeurIPS (arXiv:1706.03762).
  16. *Sutton, R. (2019).* _The Bitter Lesson._ Incomplete Ideas essay.
  17. *Kaplan et al. (2020).* _Scaling Laws for Neural Language Models._ arXiv:2001.08361.
  18. *Brown et al. (2020).* _Language Models are Few-Shot Learners (GPT-3)._ NeurIPS.
  19. *Wei et al. (2022).* _Finetuned Language Models Are Zero-Shot Learners (FLAN)._ ICLR (arXiv:2109.01652).
  20. *Ouyang et al. (2022).* _Training Language Models to Follow Instructions (InstructGPT)._ NeurIPS.
  21. *Hoffmann et al. (2022).* _Training Compute-Optimal Large Language Models (Chinchilla)._ NeurIPS.
  22. *Wei et al. (2022).* _Emergent Abilities of Large Language Models._ TMLR.
  23. *Wei et al. (2022).* _Chain-of-Thought Prompting Elicits Reasoning in LLMs._ NeurIPS.
  24. *Yao et al. (2023).* _ReAct: Synergizing Reasoning and Acting in Language Models._ ICLR (arXiv:2210.03629).
  25. *Schick et al. (2023).* _Toolformer: Language Models Can Teach Themselves to Use Tools._ NeurIPS (arXiv:2302.04761).
  26. *Anthropic (2024–2025).* _Model Context Protocol (MCP); Building Effective Agents; Claude Code & Multi-Agent Systems._
  27. *DeepSeek-AI (2025).* _DeepSeek-R1: Incentivizing Reasoning Capability in LLMs via RL._ arXiv:2501.12948.
]
