#set page(
  paper: "us-letter",
  margin: (x: 1.65cm, top: 1.65cm, bottom: 1.5cm),
  header: locate(loc => {
    if loc.page() > 1 [
      #grid(
        columns: (1fr, auto),
        text(size: 8.5pt, fill: rgb("#57606a"), weight: "medium")[Speaker Notes • The Large Language Model Paradigm Shift],
        align(right)[#text(size: 8.5pt, fill: rgb("#57606a"))[Johnny Lin, PhD • OC ACM (Nov 18, 2026)]]
      )
      #v(-3pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#d0d7de"))
    ]
  }),
  footer: locate(loc => [
    #line(length: 100%, stroke: 0.5pt + rgb("#eaeef2"))
    #v(2pt)
    #grid(
      columns: (1fr, auto),
      text(size: 8pt, fill: rgb("#8c959f"))[Lecture Transcript & Delivery Guide (50-Min Keynote + 10-Min Q&A)],
      align(right)[#text(size: 8pt, weight: "bold", fill: rgb("#57606a"))[Page #loc.page() of #counter(page).final(loc).at(0)]]
    )
  ])
)

#set text(
  font: ("Liberation Sans", "DejaVu Sans", "Arial"),
  size: 9.4pt,
  fill: rgb("#1f2328")
)

#set par(justify: false, leading: 0.55em)
#set list(spacing: 0.45em, marker: text(fill: rgb("#0969da"))[•])
#set enum(spacing: 0.45em)

#show raw: set text(
  font: ("Liberation Mono", "DejaVu Sans Mono", "Courier New"),
  size: 9pt,
  fill: rgb("#0550ae")
)

// Document Title Banner
#rect(
  width: 100%,
  fill: rgb("#f6f8fa"),
  stroke: (left: 5pt + rgb("#0969da"), rest: 0.5pt + rgb("#d0d7de")),
  radius: (right: 6pt),
  inset: (x: 14pt, y: 12pt)
)[
  #text(size: 10pt, weight: "bold", fill: rgb("#0969da"))[SPEAKER NOTES & LECTURE TRANSCRIPT]
  #v(3pt)
  #text(size: 16pt, weight: "bold", fill: rgb("#1f2328"))[The Large Language Model Paradigm Shift: From Determinism to General Intelligence]
  #v(6pt)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 18pt,
    row-gutter: 4pt,
    [#text(size: 9pt, weight: "bold", fill: rgb("#57606a"))[Speaker:] #text(size: 9pt)[Johnny Lin, PhD]],
    [#text(size: 9pt, weight: "bold", fill: rgb("#57606a"))[Event:] #text(size: 9pt)[Orange County ACM Meeting (OC ACM) — November 18, 2026]]
  )
  #v(-2pt)
  #text(size: 9pt, weight: "bold", fill: rgb("#57606a"))[Format:] #text(size: 9pt)[50-Minute Technical Keynote + 10-Minute Interactive Q&A (23 Slides)]
]

#v(3pt)

#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 1: Title Slide]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~1.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Title, Subtitle, Speaker Name (Johnny Lin, PhD), and OC ACM Meeting Details.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “Good evening, everyone, and thank you for having me here at the Orange County ACM chapter. It is an absolute privilege to speak with fellow computing professionals, researchers, and engineers.
    #v(3pt)
    Tonight, we are going to explore what is arguably the most profound paradigm shift in the history of computer science: the transition from hand-coded, deterministic software to large-scale emergent neural intelligence.
    #v(3pt)
    For over six decades, our entire discipline was founded on a simple premise: if you want a machine to exhibit intelligent behavior, human programmers must first understand the domain, formalize the rules, and write the deterministic code. Over the last several years, that foundation has been completely inverted. Today, the most capable reasoning engines on the planet are not programmed with rules at all—they are trained on raw data using simple mathematical objectives running across massive GPU compute clusters.
    #v(3pt)
    In this talk, we are going to trace that entire 75-year journey: from Alan Turing's 1950 Imitation Game and Frank Rosenblatt's 1958 Perceptron, through the triumphs and failures of expert systems, Deep Blue, and IBM Watson, to the 2017 Transformer architecture, ChatGPT, and modern reasoning agents.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 2: Lecture Outline]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[7-part thematic roadmap covering the transition from early AI to modern reasoning agents and concluding with the fundamental paradigm shift.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “Here is our roadmap for this evening. We’ll organize our survey into seven thematic parts:
    #v(3pt)
    First, we’ll examine early deterministic AI: the parallel 1950s origins of Symbolic Logic versus Rosenblatt's Connectionism, followed by the industrial boom of Expert Systems in the 70s and 80s, and the historic peaks of specialized computing—IBM's Deep Blue in 1997 and IBM Watson in 2011.
    #v(3pt)
    Second, we’ll look at the deep learning revolution of the early 2010s: how AlexNet ignited GPU-powered deep learning in 2012, why the human-labeling bottleneck forced a shift from supervised to self-supervised learning, how Word2Vec turned language into continuous vector geometry, and why recurrent neural networks and Seq2Seq hit a fundamental hardware wall.
    #v(3pt)
    Third, we’ll dissect the 2017 Transformer breakthrough—how self-attention eliminated the sequential bottleneck and aligned with GPU hardware.
    #v(3pt)
    Fourth, we’ll explore Neural Scaling Laws, emergent abilities, and the alignment breakthroughs (SFT and RLHF) that transformed raw next-token predictors into ChatGPT.
    #v(3pt)
    Fifth, we’ll examine the modern frontier: the shift from fast System-1 intuition to deliberative System-2 test-time reasoning and autonomous agentic tool execution.
    #v(3pt)
    Sixth, we’ll trace all 75 years of AI history across a single comparative arc.
    #v(3pt)
    And seventh, we’ll conclude by distilling the Fundamental Paradigm Shift—the 'Great Inversion,' Rich Sutton’s seminal essay #emph[The Bitter Lesson], and three core takeaways, followed by open Q&A.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 3: Part 1: Early AI & Symbolic Logic (1950s–1970s)]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Alan Turing (1950), Newell & Simon's Physical Symbol System Hypothesis (1976), Dartmouth 1956, Logic Theorist, ELIZA, and SHRDLU.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “The journey began in October 1950 when Alan Turing published his landmark paper, #emph[Computing Machinery and Intelligence], in the journal #emph[Mind]. Turing bypassed the endless philosophical trap of 'Can machines think?' by replacing it with an operational question: Can a machine communicate in natural language so convincingly that an interrogator cannot distinguish it from a human? That was the Imitation Game—the Turing Test. Turing correctly recognized that natural language is the ultimate behavioral proxy for general intelligence.
    #v(3pt)
    In 1956, John McCarthy, Marvin Minsky, Claude Shannon, and Nathaniel Rochester convened the Dartmouth Summer Research Project, officially coining the term 'Artificial Intelligence.'
    #v(3pt)
    At Dartmouth, Allen Newell, Herbert Simon, and Cliff Shaw debuted the #emph[Logic Theorist], widely considered the first true AI program. It proved 38 of the first 52 theorems in Russell and Whitehead’s #emph[Principia Mathematica] using heuristic search trees. Newell and Simon codified this approach into the #emph[Physical Symbol System Hypothesis]: intelligence is fundamentally the physical manipulation of discrete, syntactic symbols.
    #v(3pt)
    In 1966, Joseph Weizenbaum at MIT created ELIZA. With a simple script called DOCTOR, ELIZA mimicked a Rogerian psychotherapist using regex-like keyword substitution. Despite having zero semantic representation, human users poured their hearts out to it. This gave birth to the 'ELIZA Effect'—our profound psychological tendency to impute human understanding to mechanical keyword reflection.
    #v(3pt)
    Then came Terry Winograd’s SHRDLU in 1970, which could parse complex English queries and manipulate virtual colored blocks on a tabletop. SHRDLU seemed like pure magic. But there was a catch: it only worked because its entire universe consisted of six blocks in a closed, deterministic toy world.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 4: Frank Rosenblatt, The Perceptron & Neural Networks]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~3 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Parallel birth of Connectionism: McCulloch-Pitts (1943), Rosenblatt's Mark I Perceptron (1957/58), Minsky & Papert's XOR wall (1969), and the Backpropagation revival (1986).]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “While symbolic logic was dominating the headlines, a radically different intellectual lineage was born in parallel: Connectionism.
    #v(3pt)
    In 1943, Warren McCulloch and Walter Pitts modeled the biological neuron as a binary threshold logic device. Then in 1957 and 1958, psychologist Frank Rosenblatt at the Cornell Aeronautical Laboratory built the #emph[Mark I Perceptron].
    #v(3pt)
    Look closely at the Perceptron learning rule on this slide. This was a monumental conceptual leap: Rosenblatt did not write logical rules for classification. Instead, inputs were multiplied by adjustable continuous weights. If the prediction was wrong, the error signal adjusted the weights: $w_i <- w_i + eta(y - hat(y))x_i$. For the first time in human history, an artifact learned from data!
    #v(3pt)
    The hype was astronomical. In July 1958, #emph[The New York Times] quoted the US Navy claiming the perceptron was 'the embryo of an electronic computer that will walk, talk, see, write, reproduce itself and be conscious.'
    #v(3pt)
    But in 1969, Marvin Minsky and Seymour Papert published their book #emph[Perceptrons]. They mathematically proved that a single-layer perceptron was fundamentally incapable of solving linearly inseparable functions—most famously the simple two-input XOR gate. Because researchers didn't yet know how to efficiently train multi-layer networks, funding dried up overnight. This triggered the First AI Winter for connectionism.
    #v(3pt)
    It took 17 years for the field to recover. In 1986, David Rumelhart, Geoff Hinton, and Ronald Williams published their landmark paper in #emph[Nature], popularizing the Backpropagation algorithm. By using the calculus chain rule to propagate error gradients through hidden layers, multi-layer networks could easily solve XOR and learn internal non-linear representations. This paper is the direct mathematical grandfather of every modern deep neural network.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 5: The Era of Expert Systems (1970s–1980s)]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Industrial scaling of deterministic AI: Knowledge Base + Inference Engine, MYCIN (Stanford), XCON/R1 (DEC).]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “With neural networks frozen in the 1970s, symbolic AI experienced its greatest industrial golden age: Expert Systems.
    #v(3pt)
    Researchers recognized that pure logic couldn't diagnose diseases without deep domain knowledge. This created a new job title: the 'Knowledge Engineer.' Knowledge engineers spent months interviewing human domain experts—doctors, petroleum geologists, chip designers—and painstakingly encoded their heuristics into thousands of production rules: `IF premise THEN conclusion`.
    #v(3pt)
    The architecture was clean: a separate Knowledge Base containing the rules, and a general-purpose Inference Engine executing forward and backward chaining deduction.
    #v(3pt)
    Two systems made history:
    #parbreak()
    First, #emph[MYCIN], developed by Edward Shortliffe at Stanford in 1976. MYCIN had about 600 rules diagnosing blood infections and recommending antibiotic dosages with certainty factors. In controlled evaluations, it famously outperformed Stanford junior medical residents.
    #parbreak()
    Second, #emph[XCON] (also called R1), developed by John McDermott at CMU for Digital Equipment Corporation in 1980. XCON configured complex, customized VAX supercomputer cabinets. It grew from 2,500 to over 10,000 rules and saved DEC an estimated \$25 million to \$40 million every single year.
    #v(3pt)
    By 1985, venture capital poured in, specialized Lisp machine companies went public, and corporate AI divisions blossomed worldwide.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 6: Why Determinism Hit a Wall]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[The three failure modes of rule-based systems: Feigenbaum's knowledge acquisition bottleneck, combinatorial brittleness, and the commonsense wall (Cyc).]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “Yet by 1988, this multi-billion-dollar expert system industry came crashing down into the Second AI Winter. Why? Three fatal structural flaws:
    #v(3pt)
    Number one: #emph[The Knowledge Acquisition Bottleneck], coined by Edward Feigenbaum. This is rooted in Michael Polanyi’s famous paradox: #emph['We know more than we can tell.'] A master diagnostician or linguist relies on vast subconscious intuition. When forced to verbalize it into explicit rules, critical tacit knowledge is lost.
    #v(3pt)
    Number two: #emph[Combinatorial Brittleness]. A system of 500 rules is manageable. A system of 10,000 interacting rules is an engineering nightmare. Adding rule 10,001 frequently caused unanticipated side effects that broke rules 412 and 3,890. Worse, deterministic rules exhibit zero graceful degradation. If an input fell outside the ontology, the system failed catastrophically—like the apocryphal medical system that diagnosed a rusted car with measles because rust matched the skin-discoloration predicate!
    #v(3pt)
    Number three: #emph[The Commonsense Wall]. In 1984, Doug Lenat launched the legendary Cyc project, aiming to hand-code all human commonsense knowledge into formal first-order logic. Forty years and millions of assertions later, Cyc proved that the messy, contextual ambiguity of natural language cannot be captured by discrete logical predicates.
    #v(3pt)
    In the late 80s, commodity PCs became faster than proprietary Lisp hardware, companies folded, and DARPA pulled funding. Determinism had hit a permanent wall.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 7: The Peak of Symbolic AI: IBM Deep Blue & IBM Watson]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~3 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Comparative analysis of specialized brute-force search (Deep Blue 1997 vs. Kasparov) and curated NLP feature engineering (Watson 2011 vs. Jennings on Jeopardy!).]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “Before modern deep learning arrived, symbolic and engineered computing achieved two legendary summits.
    #v(3pt)
    In May 1997, IBM's #emph[Deep Blue] defeated World Chess Champion Garry Kasparov. Deep Blue was a marvel of specialized engineering: custom VLSI chips capable of evaluating 200 million chess board positions per second, running alpha-beta minimax search to depth 14, paired with grandmaster-tuned evaluation functions. Deep Blue proved that raw search and hardware beat human intuition in a closed game. But Deep Blue had zero general intelligence. It couldn't play checkers; it couldn't read a single word of English. It was a hyper-narrow, closed-world calculator.
    #v(3pt)
    Fourteen years later, in February 2011, IBM took on open language with #emph[Watson], defeating all-time champions Ken Jennings and Brad Rutter on #emph[Jeopardy!].
    #v(3pt)
    Watson's architecture, called #emph[DeepQA], was the absolute summit of pre-deep-learning natural language processing. Watson did not use end-to-end neural networks. Instead, it ran an ensemble of over 100 distinct algorithmic components: syntactic dependency parsers, named-entity extractors, relation detectors, and curated knowledge ontologies like DBpedia and WordNet, scored by logistic regression classifiers.
    #v(3pt)
    But what happened next is the most instructive lesson of all. IBM attempted to commercialize Watson in healthcare with 'Watson for Oncology.' In oncology, Watson struggled and was eventually shuttered. Why? Because clinical medicine is not a clean trivia game. Real-world doctor notes are messy, ungrammatical, incomplete, and contradictory. You cannot hand-engineer enough linguistic features to handle the open-ended semantic complexity of human reality.
    #v(3pt)
    Watson's wall in 2011 proved that human language could never be solved by hand-engineered pipelines. It demanded continuous mathematical representations.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 8: Part 2: AlexNet & The Supervision Shift (2012–2013)]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[AlexNet & ImageNet (Krizhevsky, Sutskever & Hinton, 2012), the supervised human-labeling bottleneck, and the shift from Supervised Learning to Unsupervised / Self-Supervised Learning.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “That brings us to Part 2: the deep learning revolution of the early 2010s, and a fundamental shift in how machines learn from data.
    #v(3pt)
    In September 2012, Alex Krizhevsky, Ilya Sutskever, and Geoff Hinton at the University of Toronto published #strong[AlexNet], competing in the ImageNet Large Scale Visual Recognition Challenge organized by Fei-Fei Li. They trained an 8-layer deep Convolutional Neural Network across two consumer NVIDIA GTX 580 GPUs on 1.2 million high-resolution images across 1,000 categories.
    #v(3pt)
    The result shocked the computer science world: AlexNet slashed the top-5 classification error rate from #strong[26.2% down to 15.3%]—crushing decades of hand-crafted computer vision feature engineering overnight. It proved beyond a shadow of a doubt that deep neural networks trained with backpropagation on GPUs were the future.
    #v(3pt)
    But AlexNet exposed a new, fundamental bottleneck: #strong[Supervised Learning].
    #v(3pt)
    AlexNet worked because Fei-Fei Li’s team had spent years employing tens of thousands of crowd-workers on Amazon Mechanical Turk to manually label 1.2 million photographs: $(x_i, y_i)$—‘this is a golden retriever,’ ‘this is a fire truck.’
    #v(3pt)
    Now ask yourself: how do you apply that to human language and general intelligence? You can pay humans to label a million photos, capping supervised datasets around $10^5$ to $10^6$ examples. You #strong[cannot] pay human beings to manually label trillions of words of syntax, semantics, commonsense, and reasoning!
    #v(3pt)
    To conquer language, AI had to undergo a profound paradigm shift: moving from #strong[Supervised Learning]—where humans supply external labels—to #strong[Unsupervised and Self-Supervised Learning]—where we discard human annotation entirely and let the raw structure of unannotated data supervise itself, unlocking $10^12+$ tokens of human text.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 9: Turning Language into Continuous Vector Geometry]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Moving from orthogonal one-hot vectors to dense continuous embeddings (Word2Vec CBOW/Skip-Gram, GloVe), vector space algebra.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “Just one year after AlexNet, self-supervised learning transformed natural language processing.
    #v(3pt)
    While deep learning had conquered vision, language remained trapped in discrete symbols. In classical NLP, every word in a vocabulary of 50,000 words was represented as a one-hot vector: a 1 at its index and zeros everywhere else. Look at the math: the dot product between 'hotel' and 'motel' was exactly zero! The representation contained zero notion of semantic similarity.
    #v(3pt)
    In 2013, Tomas Mikolov and his team at Google published #emph[Word2Vec], inspired by linguist J.R. Firth’s 1957 Distributional Hypothesis: #emph['You shall know a word by the company it keeps.']
    #v(3pt)
    Instead of asking linguists to define words, Word2Vec trained a simple, shallow neural network on billions of words of unannotated text to play a self-supervised game: predict the surrounding words given the center word (Skip-Gram), or predict the center word from its context (CBOW).
    #v(3pt)
    Word2Vec mapped every word into a dense continuous vector space—typically 300 dimensions. And something magical occurred: linear algebra worked on semantic concepts! Vector('King') minus Vector('Man') plus Vector('Woman') yielded a vector whose nearest neighbor in space was Vector('Queen')! Vector('Paris') minus Vector('France') plus Vector('Italy') yielded Vector('Rome').
    #v(3pt)
    Language was no longer an arbitrary set of discrete symbols. Language had become continuous geometry.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 10: Sequence Modeling: RNNs, LSTMs & Seq2Seq]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Processing sequences with hidden states, Hochreiter & Schmidhuber's LSTM gating (1997), Sutskever et al.'s Seq2Seq encoder-decoder architecture (2014).]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “Static word vectors were a massive breakthrough, but words don't exist in a vacuum—order matters, and words change meaning based on context.
    #v(3pt)
    To model sequences, NLP turned to Recurrent Neural Networks (RNNs) and Long Short-Term Memory networks (LSTMs), invented by Sepp Hochreiter and Jürgen Schmidhuber in 1997. LSTMs introduced memory cells with input, forget, and output gates to protect gradient flow across time steps.
    #v(3pt)
    In 2014, Ilya Sutskever, Oriol Vinyals, and Quoc Le at Google published #emph[Sequence to Sequence Learning with Neural Networks].
    #v(3pt)
    In Seq2Seq, an Encoder LSTM reads an input sentence word by word, updating its hidden state until the final token, compressing the entire sentence into a fixed-dimensional context vector $c$. Then, a Decoder LSTM unrolls that vector word by word into the target language.
    #v(3pt)
    In 2016, Google replaced its entire phrase-based translation engine with Google Neural Machine Translation (GNMT) based on Seq2Seq. It was the largest single leap in translation quality in history.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 11: The Sequential Bottleneck of Recurrent Models]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[The three fatal limits of recurrence (fixed vector bottleneck, BPTT gradient decay, zero GPU temporal parallelization) and Bahdanau attention (2014).]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “Yet by 2016, Seq2Seq and LSTMs hit their own wall. Three fatal bottlenecks emerged:
    #v(3pt)
    First: #emph[The Fixed-Vector Compression Bottleneck]. Compressing a complex 100-word paragraph into a single vector of length 512 or 1024 forced severe information loss. Early words were effectively forgotten by the time the encoder finished reading.
    #v(3pt)
    Second: #emph[The Gradient Decay Problem]. Backpropagation Through Time (BPTT) requires multiplying weight matrices across $N$ sequential time steps. Even with LSTM gating, learning dependencies across more than 100 or 200 tokens degraded rapidly.
    #v(3pt)
    Third, and most critical: #emph[The Hardware Constraint of Zero Parallelization Across Time]. To compute hidden state $h_t$, you #emph[must] wait for state $h_(t-1)$. In 2016, NVIDIA was building GPUs with thousands of parallel tensor cores designed to multiply giant matrices simultaneously. Yet training an RNN forced those massive GPUs to execute a sequential `for`-loop across time steps!
    #v(3pt)
    In 2014, Dzmitry Bahdanau, Kyunghyun Cho, and Yoshua Bengio introduced #emph[Attention] for neural machine translation. Instead of forcing the decoder to rely only on the final fixed vector $c$, attention allowed the decoder to look dynamically across all hidden states of the encoder.
    #v(3pt)
    That led eight researchers at Google to ask the ultimate question in 2017: If attention connects any two words directly, #strong[why do we need the recurrent network at all?]”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 12: Part 3: The 2017 Transformer Breakthrough]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[“Attention Is All You Need” (Vaswani et al., 2017), elimination of recurrence, $O(1)$ path length between any two tokens.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “In June 2017, Ashish Vaswani and seven co-authors published #emph[Attention Is All You Need]. It is one of the most impactful computer science papers ever written.
    #v(3pt)
    Their proposal was audacious: discard recurrence and convolution completely. Feed the entire sequence of tokens into the network simultaneously. Preserve word order using mathematical sine and cosine Positional Encodings, and let tokens interact via Self-Attention.
    #v(3pt)
    Look at the architectural diagram on this slide. In an RNN, for token 1 to communicate with token 1,000, that signal had to survive 1,000 sequential matrix multiplications. The path length was $O(N)$.
    #v(3pt)
    In a Transformer, the path length between #emph[any] two tokens in the context window is $O(1)$. In a single self-attention layer, token 1 interacts directly with token 4,000 or token 32,000 with zero degradation. It fundamentally solved the long-range dependency problem.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 13: Inside Self-Attention: Queries, Keys & Values]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Scaled dot-product attention formula, database retrieval analogy ($Q, K, V$), multi-head attention routing.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “How does self-attention actually work? Look at the formula on this slide—arguably the defining equation of modern computing.
    #v(3pt)
    Think of it like a soft database query:
    #parbreak()
    For every token $X$, we multiply it by three learned projection matrices to produce a Query $Q$, a Key $K$, and a Value $V$.
    #parbreak()
    The Query asks: #emph['What semantic context am I looking for?']
    #parbreak()
    The Key advertises: #emph['What information do I contain?']
    #parbreak()
    The Value contains: #emph['What actual content will I pass along if selected?']
    #v(3pt)
    When the model reads: #emph['The animal didn't cross the street because #strong[it] was too tired'], how does it resolve what 'it' refers to?
    #parbreak()
    The token 'it' sends out a Query asking for a noun that can get tired. It takes the dot product $Q K^T$ against every token in the sentence. The dot product with 'animal' is high; with 'street', it is low. We divide by $sqrt(d_k)$ to prevent gradient saturation, apply a Softmax to create attention weights, and compute a weighted sum of the Values $V$.
    #v(3pt)
    And because it uses #strong[Multi-Head Attention], the model does this across multiple heads simultaneously—one head tracks pronoun resolution, another tracks verb-object grammar, another tracks punctuation boundaries.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 14: Hardware Synergy & The Pre-Training Explosion]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[GEMM matrix multiplication on NVIDIA Tensor Cores, causal autoregressive language modeling loss function.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “Why did the Transformer trigger an explosion that no previous architecture could match? Because it solved the hardware lottery.
    #v(3pt)
    Notice the math of self-attention: $Q K^T V$. It is pure, dense General Matrix Multiplication (`GEMM`). In 2017—the exact same year as the Transformer paper—NVIDIA released the Volta V100 GPU featuring dedicated Tensor Cores engineered specifically for dense matrix multiplications. The software architecture and hardware design were in 100% alignment.
    #v(3pt)
    Now pair that hardware parallelization with the objective function shown here: Causal Language Modeling.
    #parbreak()
    The objective is simple: maximize the log probability of predicting the next token given all prior tokens.
    #v(3pt)
    Look at the genius of this: #strong[it requires zero human annotation]. Every book, article, code repository, and web page on the public internet becomes its own supervisory label! The training dataset expanded overnight from 10,000 hand-labeled sentences to trillions of tokens.
    #v(3pt)
    As Ilya Sutskever famously noted, to predict the next token on internet text with near-perfect accuracy, a model must implicitly learn grammar, world facts, physical commonsense, psychological intent, and the reasoning processes that generated that text.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 15: Part 4: Scaling Laws, Emergence & The ChatGPT Moment (2020–2022)]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Kaplan et al. (OpenAI 2020) Power Laws vs. Hoffmann et al. (Chinchilla 2022) Compute-Optimal scaling.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “By 2020, researchers discovered that Transformers obeyed something that looked more like physics than software engineering: #strong[Neural Scaling Laws].
    #v(3pt)
    In January 2020, Jared Kaplan and his OpenAI colleagues published empirical proof that test loss decreases as a clean, predictable power law across orders of magnitude as you scale Compute ($C$), Parameters ($N$), and Dataset Size ($D$).
    #v(3pt)
    In March 2022, Jordan Hoffmann and the DeepMind team published the #emph[Chinchilla] paper, refining these laws. They proved that earlier models like the 175-billion parameter GPT-3 were severely undertrained on tokens. The Chinchilla prescription showed that parameters and data tokens should scale in equal 1:1 proportion (\~20 tokens per parameter). When DeepMind trained Chinchilla—a 70-billion parameter model on 1.4 trillion tokens—it outperformed the 175-billion parameter GPT-3 across every benchmark.
    #v(3pt)
    For engineering leadership, this was transformative: you could predict the downstream loss of a \$50-million training run on a spreadsheet before spending a single dollar on compute.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 16: Emergent Abilities of Large Language Models]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Phase transition dynamics, Jason Wei et al. (2022), In-Context Learning (few-shot prompting) unlocked in GPT-3.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “If overall cross-entropy loss decreases smoothly and predictably, why did large language models shock the world?
    #v(3pt)
    Because of #strong[Emergent Abilities], formally documented by Jason Wei and colleagues in 2022. An ability is emergent if it is completely absent in smaller models, but appears abruptly once scale crosses a threshold—typically around $10^22$ FLOPs.
    #v(3pt)
    Why does this happen? Think about multi-step problem solving. If a logic puzzle requires five sequential deduction steps, and a model has a 70% per-step accuracy, its overall accuracy is $0.70^5 approx 16.8%$—barely better than random guessing. But once scale pushes per-step accuracy to 95%, overall accuracy jumps to $0.95^5 approx 77.4%$. A smooth linear improvement in token probability creates a sharp, non-linear phase transition on task benchmarks!
    #v(3pt)
    The most astonishing emergent capability was #strong[In-Context Learning (Few-Shot Learning)], demonstrated in GPT-3 (Brown et al., 2020). You provide three examples of a novel task in the prompt, and the model performs it immediately without updating a single weight! The attention layers dynamically configure working memory to simulate a learning algorithm inside the forward pass.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 17: Scaling Laws & Emergent Capabilities: GPT-1 to Frontier (2018–2026)]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Dual-panel scientific graphic comparing (A) Smooth Power-Law Loss Scaling ($L(C) prop (C_0 / C)^alpha$) from $10^19$ to $10^26+$ FLOPs against (B) Abrupt Emergent Phase Transitions across Three Waves (2018–2026), paired with a 6-era model progression table (`GPT-1` $->$ `GPT-2` $->$ `GPT-3` $->$ `PaLM / GPT-3.5` $->$ `GPT-4 / Claude 3.5` $->$ `o3 / DeepSeek-R1 / Claude 4`).]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “Let’s look at how these two laws—smooth power-law scaling and sharp emergent phase transitions—played out across seven orders of magnitude of compute from 2018 to 2026.
    #v(3pt)
    Look at #strong[Panel A on the left]: when we plot pre-training cross-entropy test loss on a log-log scale against compute in FLOPs, we see an unbroken straight line stretching from #strong[GPT-1 in 2018] ($117"M"$ parameters, \~10#super[19] FLOPs) and #strong[GPT-2 in 2019] ($1.5"B"$ parameters, $1.5 times 10^21$ FLOPs), through #strong[GPT-3 in 2020] ($175"B"$ parameters, $3.14 times 10^23$ FLOPs) and #strong[Chinchilla / PaLM / GPT-3.5 in 2022] (\~10#super[24] FLOPs), all the way to #strong[GPT-4 and Llama 3.1 405B in 2023–2024] (\~$2–4 times 10^25$ FLOPs) and today's #strong[2025–2026 frontier models] ($10^25–10^26+$ FLOPs plus RL test-time scaling).
    #v(3pt)
    Now look at #strong[Panel B on the right]: while the underlying loss decreased smoothly, downstream task capabilities erupted in #strong[three distinct emergent waves]:
    - #strong[Wave 1 (2020 — GPT-3 at \~10#super[22]–10#super[23] FLOPs):] Below $10^22$ FLOPs, GPT-1 and GPT-2 performed at near-random guessing on multi-step tasks. Crossing $10^23$ FLOPs suddenly unlocked #strong[Few-Shot In-Context Learning], 3-digit arithmetic, and cross-lingual translation.
    - #strong[Wave 2 (2021–2024 — Codex, PaLM, GPT-3.5, GPT-4, Claude 3.5 at 10#super[24]–10#super[25] FLOPs):] Scaling compute and Chinchilla-optimal tokens unlocked #strong[Chain-of-Thought reasoning], repository-scale Python synthesis, native multimodal vision/audio, 128K–2M context windows, and structured JSON function calling.
    - #strong[Wave 3 (2025–2026 — OpenAI o1/o3, DeepSeek-R1, Claude 3.7/4, Gemini 2.5/3 at 10#super[25]–10#super[26]+ FLOPs + RL):] Combining pre-training scale with reinforcement learning on verifiable reasoning unlocked #strong[System-2 self-verification], 90%+ Olympiad mathematics, autonomous #strong[Claude Code / Codex agent harnesses], and #strong[multi-agent swarms].”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 18: The Alignment Problem & The ChatGPT Moment]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Pre-training vs. Post-training Alignment (SFT / FLAN + RLHF / InstructGPT), the November 30, 2022 release of ChatGPT.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “If GPT-3 was released in May 2020, why didn't the world change in 2020? Because a raw pre-trained base model is unusable by ordinary human beings.
    #v(3pt)
    A base LLM is a document autocompleter, not an assistant. If you prompted base GPT-3: #emph['Write an essay on photosynthesis'], it might append: #emph['2. Write an essay on cellular respiration. 3. Answer key on page 42'], because it thinks it is autocompleting a teacher's homework assignment!
    #v(3pt)
    The breakthrough that unlocked mainstream adoption was #strong[Post-Training Alignment], pioneered in Google’s FLAN paper (Wei et al., 2021) and OpenAI’s InstructGPT (Ouyang et al., March 2022).
    #v(3pt)
    Alignment consists of two stages:
    #parbreak()
    First, #strong[Supervised Fine-Tuning (SFT)] on curated prompt-response pairs to teach the model how to follow instructions.
    #parbreak()
    Second, #strong[Reinforcement Learning from Human Feedback (RLHF)]. Human annotators rank multiple model completions ($A > B > C$). A Reward Model is trained on those preferences, and the LLM is optimized using Proximal Policy Optimization (PPO).
    #v(3pt)
    Notice the power of alignment: in the InstructGPT paper, a 1.3-billion parameter RLHF model was preferred by human evaluators over the raw 175-billion parameter base GPT-3!
    #v(3pt)
    On November 30, 2022, OpenAI launched #strong[ChatGPT]. Within 60 days, it reached 100 million monthly active users—the fastest adoption of consumer technology in history. Pre-training built the intelligence; RLHF built the interface.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 19: Part 5: The Emerging Frontier — Reasoning & Autonomous Agents]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(1pt)
  #text(size: 10pt, weight: "bold", fill: rgb("#57606a"))[From System-1 Intuition to System-2 Deliberation]
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Kahneman's System-1 vs. System-2 cognitive modes, Inference-Time / Test-Time compute scaling (o1, DeepSeek-R1).]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “Now let's examine the emerging frontier.
    #v(3pt)
    For the first eighteen months after ChatGPT, models operated purely in what psychologist Daniel Kahneman termed #strong[System 1]: fast, instinctive, reflexive pattern matching. The model spent the exact same compute budget predicting the word 'the' as it did proving a mathematical lemma.
    #v(3pt)
    In 2024 and 2025, the paradigm shifted to #strong[System 2]: deliberate, reflective, self-correcting reasoning.
    #v(3pt)
    Spearheaded by Chain-of-Thought prompting (Wei et al., 2022) and native reasoning models like OpenAI o1/o3 and DeepSeek-R1, we unlocked a new scaling dimension: #strong[Test-Time (Inference-Time) Compute Scaling].
    #v(3pt)
    Instead of only scaling pre-training compute, we train models with large-scale reinforcement learning on verifiable domains like math and coding. The model learns to generate long, internal reasoning tokens—hypothesizing, testing, catching its own errors, and backtracking before emitting its final answer. On competitive programming and math olympiads, this pushed benchmark scores from 60% to over 95%.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 20: Autonomous Agents, Tool Calling, MCP & Agent Swarms]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(1pt)
  #text(size: 10pt, weight: "bold", fill: rgb("#57606a"))[From Passive Chatbots to Thinking Models, Agent Harnesses & Multi-Agent Swarms]
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Thinking models & the ReAct loop (Yao et al., ICLR 2023), self-taught tool use (Toolformer — Schick et al., Meta AI, NeurIPS 2023) & Function Calling (OpenAI, 2023), Model Context Protocol (MCP — Anthropic, Nov 2024), and 2025–2026 Frontier Agent Harnesses (Claude Code, Codex CLI, Gemini CLI / Antigravity) & Multi-Agent Swarms.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “A passive chatbot is trapped in a single-turn box: you send a prompt, it streams back tokens from its frozen parametric memory, and the interaction ends. What happens when we give a #strong[thinking model] hands, eyes, a runtime harness, and a team of subagents? You move from passive chatbots to #strong[Autonomous Agents and Agent Swarms].
    #v(3pt)
    Look at the four foundational layers on this slide:
    #v(3pt)
    #strong[First, Thinking Models and the ReAct Loop] (#emph[Yao et al., Princeton & Google, ICLR 2023 / arXiv Oct 2022 — 'ReAct: Synergizing Reasoning and Acting in Language Models']). Instead of single-turn `Prompt -> Reply`, thinking models operate in a closed-loop control cycle: #emph[Thought $->$ Action $->$ Observation], interleaving internal reasoning traces with external actions and error recovery.
    #v(3pt)
    #strong[Second, Self-Taught Tool Use and Function Calling.] In #emph[Toolformer: Language Models Can Teach Themselves to Use Tools] (#emph[Schick et al., Meta AI, NeurIPS 2023]), researchers proved that an LLM can train itself in a self-supervised way to insert inline API calls (calculator, search, Q&A) mid-generation whenever calling an external tool lowers next-token prediction perplexity. A few months later, #strong[OpenAI Function Calling (June 2023)] standardized this in production APIs via structured JSON Schema calls (`name`, typed `arguments`), pausing token generation while a runtime executes SQL, Python, or bash and returns ground-truth output.
    #v(3pt)
    #strong[Third, the Model Context Protocol (MCP — Anthropic, Nov 2024)], often called #strong['USB-C for AI']. MCP is an open client-server standard connecting #emph[MCP Clients] (agents and IDEs) to #emph[MCP Servers] exposing #strong[Tools], #strong[Resources], and #strong[Prompts]—eliminating the $M times N$ custom integration bottleneck.
    #v(3pt)
    #strong[Fourth, the 2025–2026 Frontier: Agent Harnesses and Multi-Agent Swarms.] As the industry realized #emph['the model is the brain in a jar; the harness gives it hands, eyes, and boundaries,'] frontier labs launched terminal-first #strong[Agent Harnesses] like #strong[Anthropic's Claude Code (Feb 2025)], #strong[OpenAI Codex CLI / Cloud Agent (2025)], and #strong[Google's Gemini CLI / Antigravity (2025–2026)]. These harnesses wrap thinking models with sandboxed bash execution, file editing, permission gates, and #strong[automated context compaction] so agents can work autonomously across multi-hour sessions. And for massive repository-scale refactors, a lead orchestrator agent spawns isolated #strong[subagents] (preventing context window bloat) or coordinates parallel #strong[agent swarms] across separate git worktrees—where specialized architect, coder, and verifier agents divide-and-conquer complex software engineering!”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 21: Part 6: Synthesis — 75 Years of AI in One Arc]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~2.5 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Complete 75-year evolutionary table from 1950 to 2026, summarizing paradigms, mechanisms, and fatal bottlenecks.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “Before we draw our final conclusion, let’s look back across this entire 75-year journey in a single view:
    #v(3pt)
    - In 1950, Turing gave us the behavioral benchmark: natural language conversation.
    - In 1958, Rosenblatt gave us the learning mechanism: weight updates from error feedback.
    - In the 70s and 80s, Expert Systems proved the industrial value of domain knowledge, but collapsed under the weight of hand-crafted rules.
    - In 1997 and 2011, Deep Blue and Watson proved that raw compute and search beat human heuristics in closed games, but hit the wall of open-world linguistic complexity.
    - In 2012, AlexNet ignited GPU-powered deep learning via supervised ImageNet training, exposing the human-labeling bottleneck that forced the shift to self-supervised learning.
    - In 2013 and 2014, Word2Vec and Seq2Seq turned language into continuous self-supervised vectors, but were starved by sequential GPU bottlenecks.
    - In 2017, the Transformer eliminated recurrence, unlocking internet-scale parallel pre-training where general reasoning emerged.
    - And from 2022 to the present, post-training alignment and agentic tool execution turned raw text predictors into collaborative reasoning partners.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 22: Part 7: Conclusion — The Fundamental Paradigm Shift]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~3 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[Concluding synthesis comparing Software 1.0 (rules + data -> output) vs. Foundation Models (compute + data + objective -> weights), featuring Rich Sutton's #emph[The Bitter Lesson] and Three Concluding Takeaways.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “And that brings us to the grand conclusion of our talk: #strong[The Fundamental Paradigm Shift].
    #v(3pt)
    Stepping back from 75 years of history, we can now see clearly what Andrej Karpathy characterized as the transition from Software 1.0 to Software 2.0 and 3.0.
    #v(3pt)
    In classical computing and symbolic AI, human beings sat in the loop as the primary knowledge distillers—interviewing domain experts, identifying heuristics, and manually coding `IF-THEN` rules. Every time we tried to scale human-engineered rules or human-annotated labels to the open world—whether in Expert Systems, Cyc, IBM Watson, or supervised labeling—we hit a wall.
    #v(3pt)
    In modern foundation models, that relationship is completely inverted. We do not write domain rules. We design a general-purpose parallel architecture—the Transformer—and define a simple self-supervised objective: next-token prediction. We then let petabytes of human text and massive GPU matrix multiplications discover the representations.
    #v(3pt)
    Computer scientist Rich Sutton captured the deepest truth of this 75-year arc in his famous 2019 essay, #emph[The Bitter Lesson]:
    #parbreak()
    #emph['The biggest lesson that can be read from 70 years of AI research is that general methods that leverage computation are ultimately the most effective, and by a large margin... We have to learn the bitter lesson that building in how we think we think does not work in the long run.']
    #v(3pt)
    To summarize tonight's lecture in three permanent takeaways:
    + #strong[Representation Beat Rules:] Continuous geometric embeddings learn nuances that human rulebases could never capture.
    + #strong[Architecture + Hardware = Emergence:] The Transformer and GPU Tensor Cores unlocked the compute scale that allowed general reasoning to emerge.
    + #strong[Alignment + Agency = Utility:] RLHF built the conversational interface, and agentic loops finally united emergent neural intelligence with deterministic tools.”
  ]
  #v(3pt)
]
#block(breakable: false, width: 100%)[
  #v(4pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align(left + horizon)[#text(size: 12pt, weight: "bold", fill: rgb("#0969da"))[Slide 23: Verified Primary Sources, Acknowledgments & Q&A]],
    align(right + horizon)[#rect(fill: rgb("#ddf4ff"), stroke: 0.5pt + rgb("#54aeff"), radius: 4pt, inset: (x: 7pt, y: 3pt))[#text(size: 8.5pt, weight: "bold", fill: rgb("#0550ae"))[Duration: \~10 Minutes]]]
  )
  #v(3pt)
  #rect(width: 100%, fill: rgb("#f6f8fa"), stroke: 0.5pt + rgb("#d0d7de"), radius: 4pt, inset: (x: 8pt, y: 4pt))[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#57606a"))[Slide Overview: ] #text(size: 8.8pt, fill: rgb("#24292f"))[27 verified primary literature citations tracing the journey, thank you, and open floor for questions.]
  ]
  #v(3pt)
  #rect(
    width: 100%,
    fill: rgb("#ffffff"),
    stroke: (left: 3.5pt + rgb("#0969da"), rest: 0.5pt + rgb("#e1e4e8")),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 6.5pt)
  )[
    “On this final slide, you will find 27 primary peer-reviewed and foundational engineering citations that document this entire trajectory—from Turing in 1950, Rosenblatt in 1958, Rumelhart in 1986, and AlexNet in 2012, to Vaswani in 2017, ReAct and Toolformer in 2023, and Anthropic's MCP, Claude Code, and DeepSeek-R1 in 2024–2025.
    #v(3pt)
    I want to thank the Orange County ACM chapter for hosting this talk. Thank you all for your time, attention, and dedication to the craft of computing.
    #v(3pt)
    I would now love to open the floor for any questions, thoughts, or debate. Thank you!”
  ]
  #v(3pt)
]
