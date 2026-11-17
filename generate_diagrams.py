#!/usr/bin/env python3
"""
Generates high-resolution vector/PNG diagrams (300 DPI) for the ACM presentation slides and monograph.
Optimized with safe margins and bounding boxes to prevent any clipping or text bleeding.
"""
import os
import math
import numpy as np
import matplotlib.pyplot as plt
import matplotlib.patches as patches
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch

OUT = "/home/tezclo/docs/acm/assets"
os.makedirs(OUT, exist_ok=True)

plt.rcParams["font.sans-serif"] = "DejaVu Sans"
plt.rcParams["axes.edgecolor"] = "#334155"
plt.rcParams["axes.linewidth"] = 1.2

DARK = "#0f172a"
BLUE = "#2563eb"
TEAL = "#0d9488"
AMBER = "#d97706"
RED = "#dc2626"
PURPLE = "#7c3aed"
SLATE = "#64748b"
LIGHT_BG = "#f8fafc"

def box(ax, x, y, w, h, text, fc="#eff6ff", ec=BLUE, tc=DARK, fontsize=11, weight="bold"):
    p = FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.03,rounding_size=0.04",
                       facecolor=fc, edgecolor=ec, linewidth=2, zorder=2)
    ax.add_patch(p)
    ax.text(x + w/2, y + h/2, text, ha="center", va="center", color=tc,
            fontsize=fontsize, fontweight=weight, multialignment="center", zorder=3)

def arrow(ax, x1, y1, x2, y2, color=SLATE, lw=2):
    ax.annotate("", xy=(x2, y2), xytext=(x1, y1),
                arrowprops=dict(arrowstyle="-|>,head_width=0.35,head_length=0.5",
                                color=color, lw=lw), zorder=4)

# 1. Paradigm Timeline
def make_paradigm_timeline():
    fig, ax = plt.subplots(figsize=(11.2, 4.0), dpi=220)
    ax.set_xlim(0, 10.2)
    ax.set_ylim(0.15, 4.05)
    ax.axis("off")

    eras = [
        (0.3, "I. Symbolic AI\n(1950–1997)", "Hand-Coded Rules & Search\nTuring, Dartmouth, ELIZA\nDeep Blue (Chess Trees)", "#dbeafe", BLUE),
        (2.7, "II. Statistical ML\n(1990s–2011)", "Human Feature Engineering\nSVMs, LogReg, Ensembles\nIBM Watson (Jeopardy!)", "#ccfbf1", TEAL),
        (5.1, "III. Deep Learning\n(1958→2010s)", "Learned Neural Features\nPerceptron, Backprop, AlexNet\nCNNs, RNNs, Word2Vec, AlphaGo", "#fef3c7", AMBER),
        (7.5, "IV. LLMs & Agents\n(2017–2026+)", "Transformers + GPU Compute\nSelf-Attention & Scaling Laws\nChatGPT, RLHF & Agents", "#f3e8ff", PURPLE),
    ]
    for x, title, sub, fc, ec in eras:
        box(ax, x, 1.9, 2.1, 1.85, title, fc=fc, ec=ec, fontsize=10.6)
        box(ax, x, 0.30, 2.1, 1.32, sub, fc="#ffffff", ec=ec, fontsize=8.8, weight="normal")
    for x in [2.4, 4.8, 7.2]:
        arrow(ax, x + 0.02, 2.82, x + 0.28, 2.82, color=DARK, lw=2.5)
    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_paradigm_timeline.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

# 2. Turing Test Diagram
def make_turing_test():
    fig, ax = plt.subplots(figsize=(6.8, 4.2), dpi=220)
    ax.set_xlim(0, 6.8)
    ax.set_ylim(0, 4.2)
    ax.axis("off")

    box(ax, 0.3, 2.5, 1.9, 1.2, "A: Machine\n(Program)", fc="#fee2e2", ec=RED)
    box(ax, 0.3, 0.5, 1.9, 1.2, "B: Human\n(Responder)", fc="#dcfce7", ec=TEAL)
    ax.plot([2.8, 2.8], [0.2, 4.0], ls="--", lw=3, color=SLATE)
    ax.text(2.8, 4.05, "Opaque Wall (Text-Only Teleprinter)", ha="center", fontsize=9.5, fontweight="bold", color=SLATE)
    box(ax, 4.0, 1.5, 2.4, 1.2, "C: Interrogator\n\"Which is Human?\"", fc="#dbeafe", ec=BLUE)
    arrow(ax, 2.2, 3.1, 4.0, 2.3, color=RED, lw=2.2)
    arrow(ax, 2.2, 1.1, 4.0, 1.9, color=TEAL, lw=2.2)
    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_turing_test.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

# 3. Perceptron Diagram
def make_perceptron():
    fig, ax = plt.subplots(figsize=(9.8, 4.0), dpi=220)
    ax.set_xlim(0, 10.3)
    ax.set_ylim(0, 4.2)
    ax.axis("off")

    inputs = [(0.6, 3.3, "$x_1$"), (0.6, 2.1, "$x_2$"), (0.6, 0.9, "$x_n$")]
    weights = ["$w_1$", "$w_2$", "$w_n$"]
    for (x, y, lbl), w in zip(inputs, weights):
        circle = plt.Circle((x, y), 0.35, fc="#dbeafe", ec=BLUE, lw=2)
        ax.add_patch(circle)
        ax.text(x, y, lbl, ha="center", va="center", fontsize=13, fontweight="bold")
        arrow(ax, x + 0.36, y, 2.8, 2.1, color=BLUE, lw=2)
        ax.text((x + 2.8)/2, (y + 2.1)/2 + 0.18, w, fontsize=11, color=DARK, fontweight="bold")

    sum_circle = plt.Circle((3.3, 2.1), 0.55, fc="#fef3c7", ec=AMBER, lw=2.5)
    ax.add_patch(sum_circle)
    ax.text(3.3, 2.1, "$\\Sigma + b$", ha="center", va="center", fontsize=13, fontweight="bold")

    arrow(ax, 3.86, 2.1, 4.7, 2.1, color=DARK, lw=2.2)
    box(ax, 4.7, 1.5, 1.4, 1.2, "Step $\\Theta(z)$\n$\\in \\{0, 1\\}$", fc="#f3e8ff", ec=PURPLE, fontsize=11)
    arrow(ax, 6.1, 2.1, 6.8, 2.1, color=DARK, lw=2.2)
    ax.text(7.0, 2.1, "$\\hat{y}$", fontsize=15, fontweight="bold", va="center", color=DARK)

    # XOR inset on right
    ax.add_patch(FancyBboxPatch((7.6, 0.6), 2.3, 2.9, boxstyle="round,pad=0.05", fc="#fff1f2", ec=RED, lw=1.8))
    ax.text(8.75, 3.2, "Minsky & Papert (1969)\nXOR Not Linearly Separable", ha="center", fontsize=8.8, fontweight="bold", color=RED)
    pts_0 = [(8.1, 1.0), (9.4, 2.3)]
    pts_1 = [(8.1, 2.3), (9.4, 1.0)]
    for px, py in pts_0:
        ax.plot(px, py, "o", markersize=10, color=BLUE)
    for px, py in pts_1:
        ax.plot(px, py, "^", markersize=11, color=RED)
    ax.plot([7.9, 9.6], [2.4, 0.9], ls="--", color=SLATE, lw=1.8)
    ax.text(8.75, 0.72, "No single hyperplane", ha="center", fontsize=8.5, color=RED, fontweight="bold")

    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_perceptron.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

# 4. Supervised Statistical ML (1990s-2000s)
def make_statistical_ml():
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.8, 4.0), dpi=220, gridspec_kw={"width_ratios": [1.35, 1]})
    ax1.set_xlim(0, 6.6)
    ax1.set_ylim(0, 4)
    ax1.axis("off")
    ax1.set_title("1990s–2000s Supervised Pipeline", fontsize=12, fontweight="bold", color=DARK)

    box(ax1, 0.15, 1.4, 1.25, 1.2, "Raw Data\n$x$", fc="#f1f5f9", ec=SLATE, fontsize=10.5)
    arrow(ax1, 1.40, 2.0, 1.85, 2.0)
    box(ax1, 1.85, 1.1, 2.3, 1.8, "Human Feature\nEngineering $\\phi(x)$\n(SIFT, HOG,\nMFCCs, TF-IDF)", fc="#fef3c7", ec=AMBER, fontsize=9.5)
    arrow(ax1, 4.15, 2.0, 4.60, 2.0)
    box(ax1, 4.60, 1.25, 1.75, 1.5, "Classifier\nLogReg / SVM /\nRF / GBDT", fc="#dbeafe", ec=BLUE, fontsize=9.5)

    # SVM max margin plot
    np.random.seed(7)
    c1 = np.random.randn(18, 2)*0.28 + np.array([1.15, 2.55])
    c2 = np.random.randn(18, 2)*0.24 + np.array([2.95, 1.45])
    ax2.scatter(c1[:,0], c1[:,1], c=BLUE, s=45, label="Class +1")
    ax2.scatter(c2[:,0], c2[:,1], c=RED, marker="^", s=45, label="Class -1")
    xs = np.linspace(0.3, 3.8, 100)
    ax2.plot(xs, xs - 0.1, color=DARK, lw=2.2, label="Max-Margin")
    ax2.plot(xs, xs + 0.5, color=SLATE, ls="--", lw=1.4)
    ax2.plot(xs, xs - 0.7, color=SLATE, ls="--", lw=1.4)
    ax2.fill_between(xs, xs - 0.7, xs + 0.5, color="#e2e8f0", alpha=0.5)
    ax2.set_xlim(0.3, 3.7)
    ax2.set_ylim(-0.15, 3.65)
    ax2.set_title("SVM Maximum-Margin Hyperplane", fontsize=11, fontweight="bold", color=DARK)
    ax2.legend(loc="lower right", fontsize=8.0, framealpha=0.96)
    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_statistical_ml.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

# 5. Backpropagation & Gradient Descent
def make_backprop():
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.8, 4.0), dpi=220, gridspec_kw={"width_ratios": [1, 1.25]})
    xs = np.linspace(-2.2, 2.2, 200)
    ys = 0.6 * xs**2 + 0.25 * np.sin(3*xs) + 0.5
    ax1.plot(xs, ys, color=BLUE, lw=2.8)
    pts_x = np.array([-1.8, -1.35, -0.9, -0.45, -0.12])
    pts_y = 0.6 * pts_x**2 + 0.25 * np.sin(3*pts_x) + 0.5
    ax1.plot(pts_x, pts_y, "o-", color=RED, lw=2.2, markersize=8, label="Downhill Updates (SGD / Adam)")
    ax1.set_ylim(0.15, 4.1)
    ax1.set_title(r"Gradient Descent on Loss $\mathcal{L}(\theta)$", fontsize=11, fontweight="bold")
    ax1.set_xlabel(r"Weight Parameter $\theta$")
    ax1.set_ylabel(r"Loss $\mathcal{L}(\theta)$")
    ax1.legend(loc="upper center", fontsize=8.8, framealpha=0.95)

    ax2.set_xlim(0, 6.6)
    ax2.set_ylim(0, 4)
    ax2.axis("off")
    ax2.set_title("Forward Pass vs. Reverse-Mode Backprop", fontsize=11, fontweight="bold")
    nodes = [(0.35, "Input\n$x$"), (1.85, "Hidden\nLayers"), (3.35, "Logits &\nSoftmax"), (4.85, "Loss\n$\\mathcal{L}$")]
    for x, lbl in nodes:
        box(ax2, x, 1.45, 1.0, 1.1, lbl, fc="#eff6ff", ec=BLUE, fontsize=9.8)
    for x1, x2 in [(1.35, 1.85), (2.85, 3.35), (4.35, 4.85)]:
        arrow(ax2, x1, 2.25, x2, 2.25, color=BLUE, lw=2.3)
        arrow(ax2, x2, 1.7, x1, 1.7, color=RED, lw=2.3)
    ax2.text(3.10, 2.95, "Forward Pass: Predict & Measure Error", ha="center", color=BLUE, fontsize=9.5, fontweight="bold")
    ax2.text(3.10, 0.85, "Backward Pass: Chain-Rule Credit Assignment", ha="center", color=RED, fontsize=9.5, fontweight="bold")
    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_backprop_gd.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

# 6. AlexNet & Supervised -> Self-Supervised Shift
def make_alexnet_shift():
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.2, 4.2), dpi=220, gridspec_kw={"width_ratios": [1.1, 1.25]})
    years = ["2010\nSIFT", "2011\nFisher", "2012\nAlexNet", "2014\nGoogLeNet", "2015\nResNet"]
    err = [28.2, 25.8, 15.3, 6.7, 3.57]
    colors = [SLATE, SLATE, RED, BLUE, TEAL]
    bars = ax1.bar(years, err, color=colors, width=0.52)
    ax1.axhline(5.1, ls="--", color=PURPLE, lw=1.8, label="Human Error (~5.1%)")
    for b, v in zip(bars, err):
        lbl = f"{v:.2f}%" if v < 4.5 else f"{v:.1f}%"
        if v < 4.5:
            # Place inside the bar to prevent colliding with the 5.1% dashed line
            ax1.text(b.get_x() + b.get_width()/2, 1.5, lbl, ha="center", va="center", fontsize=8.8, fontweight="bold", color="white")
        else:
            ax1.text(b.get_x() + b.get_width()/2, v + 0.8, lbl, ha="center", fontsize=9.2, fontweight="bold", color=DARK)
    ax1.set_ylim(0, 33)
    ax1.tick_params(axis="x", labelsize=8.5)
    ax1.set_ylabel("ImageNet Top-5 Error (%)", fontsize=9.5, labelpad=6)
    ax1.set_title("2012 ImageNet Shock: AlexNet (GPUs)", fontsize=10.5, fontweight="bold")
    ax1.legend(fontsize=8.5, loc="upper right")

    ax2.set_xlim(0, 6.4)
    ax2.set_ylim(0, 4)
    ax2.axis("off")
    ax2.set_title("How Self-Supervised Pretraining Overtook Supervised", fontsize=10.5, fontweight="bold")
    box(ax2, 0.3, 2.2, 5.8, 1.35,
        "Supervised Learning Bottleneck (2012–2017)\n"
        "• Requires Manual Human Labels ($10^6$–$10^7$ examples)\n"
        "• Expensive, Domain-Specific & Saturates Quickly",
        fc="#fee2e2", ec=RED, fontsize=8.8)
    arrow(ax2, 3.2, 2.2, 3.2, 1.75, color=DARK, lw=2.5)
    box(ax2, 0.3, 0.3, 5.8, 1.45,
        "Self-Supervised / Unsupervised Pretraining (2018+)\n"
        "• Data IS the Label: Next Token / Masked / Contrastive\n"
        "• Scales to Trillions of Web Tokens ($10^{13}+$) $\\rightarrow$ Foundation Models",
        fc="#dcfce7", ec=TEAL, fontsize=8.8)
    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_alexnet_shift.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

# 7. CNNs, RNNs, and GANs
def make_cnn_rnn_gan():
    fig, axes = plt.subplots(1, 3, figsize=(10.8, 4.0), dpi=220)
    for ax in axes:
        ax.set_xlim(0, 4.2)
        ax.set_ylim(0, 4.2)
        ax.axis("off")

    # CNN
    ax = axes[0]
    ax.set_title("Convolutional Net (CNN)\nSpatial Hierarchy", fontsize=11, fontweight="bold", color=BLUE)
    box(ax, 0.2, 1.4, 0.85, 1.4, "Image\nGrid", fc="#dbeafe", ec=BLUE, fontsize=9.5)
    arrow(ax, 1.05, 2.1, 1.45, 2.1)
    box(ax, 1.45, 1.55, 0.95, 1.1, "Conv +\nPool", fc="#bfdbfe", ec=BLUE, fontsize=9.5)
    arrow(ax, 2.4, 2.1, 2.8, 2.1)
    box(ax, 2.8, 1.7, 1.1, 0.8, "Dense\nClass", fc="#93c5fd", ec=BLUE, fontsize=9.5)
    ax.text(2.1, 0.6, "Weight Sharing &\nTranslation Equivariance", ha="center", fontsize=9, color=SLATE, fontweight="bold")

    # RNN
    ax = axes[1]
    ax.set_title("Recurrent Net (RNN/LSTM)\nSequential Bottleneck", fontsize=11, fontweight="bold", color=AMBER)
    for i, x in enumerate([0.3, 1.6, 2.9]):
        box(ax, x, 1.6, 0.9, 1.0, f"$h_{i+1}$", fc="#fef3c7", ec=AMBER, fontsize=11)
        box(ax, x, 0.4, 0.9, 0.7, f"$x_{i+1}$", fc="#f1f5f9", ec=SLATE, fontsize=9.5)
        arrow(ax, x+0.45, 1.1, x+0.45, 1.6, color=SLATE, lw=1.8)
        if i < 2:
            arrow(ax, x+0.9, 2.1, x+1.3, 2.1, color=AMBER, lw=2.2)
    ax.text(2.1, 3.2, "$O(T)$ Sequential Steps\nVanishing Gradients", ha="center", fontsize=9, color=RED, fontweight="bold")

    # GAN
    ax = axes[2]
    ax.set_title("GAN (Goodfellow 2014)\nAdversarial Game", fontsize=11, fontweight="bold", color=PURPLE)
    box(ax, 0.2, 2.45, 1.4, 0.9, "Generator\n(Forger)", fc="#f3e8ff", ec=PURPLE, fontsize=9.5)
    box(ax, 0.2, 1.0, 1.4, 0.9, "Real Data\nSamples", fc="#dcfce7", ec=TEAL, fontsize=9.5)
    box(ax, 2.2, 1.65, 1.7, 1.0, "Discriminator\n(Detective)", fc="#fee2e2", ec=RED, fontsize=9.5)
    arrow(ax, 1.6, 2.9, 2.2, 2.25, color=PURPLE, lw=2)
    arrow(ax, 1.6, 1.45, 2.2, 2.05, color=TEAL, lw=2)
    ax.text(2.1, 0.35, "Two-Player Minimax\nEquilibrium", ha="center", fontsize=9.2, color=DARK, fontweight="bold")

    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_cnn_rnn_gan.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

# 8. Word Embeddings & Seq2Seq
def make_embeddings():
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.5, 4.0), dpi=220)
    ax1.set_xlim(0, 5)
    ax1.set_ylim(0, 4)
    ax1.set_title("Word2Vec & GloVe: Semantic Vector Arithmetic", fontsize=10.5, fontweight="bold")
    pts = {"man": (1.0, 1.0), "king": (1.6, 3.0), "woman": (3.2, 0.9), "queen": (3.8, 2.9)}
    for w, (x, y) in pts.items():
        ax1.plot(x, y, "o", color=BLUE, markersize=9)
        ax1.text(x+0.12, y+0.08, w, fontsize=11, fontweight="bold", color=DARK)
    arrow(ax1, 1.0, 1.0, 1.6, 3.0, color=RED, lw=2)
    arrow(ax1, 3.2, 0.9, 3.8, 2.9, color=RED, lw=2)
    arrow(ax1, 1.6, 3.0, 3.8, 2.9, color=TEAL, lw=1.8)
    arrow(ax1, 1.0, 1.0, 3.2, 0.9, color=TEAL, lw=1.8)
    ax1.text(2.5, 0.25, "$\\vec{v}(\\mathrm{king}) - \\vec{v}(\\mathrm{man}) + \\vec{v}(\\mathrm{woman}) \\approx \\vec{v}(\\mathrm{queen})$",
             ha="center", fontsize=9.5, fontweight="bold", color=PURPLE)

    ax2.set_xlim(0, 6.4)
    ax2.set_ylim(0, 4)
    ax2.axis("off")
    ax2.set_title("Seq2Seq Fixed-Vector Bottleneck (2014)", fontsize=10.5, fontweight="bold")
    box(ax2, 0.3, 1.4, 1.5, 1.2, "Encoder RNN\nReads Source", fc="#dbeafe", ec=BLUE, fontsize=9.5)
    arrow(ax2, 1.8, 2.0, 2.3, 2.0)
    box(ax2, 2.3, 1.3, 1.4, 1.4, "Fixed Context\nVector $c$\n(Bottleneck)", fc="#fee2e2", ec=RED, fontsize=9.5)
    arrow(ax2, 3.7, 2.0, 4.2, 2.0)
    box(ax2, 4.2, 1.4, 1.5, 1.2, "Decoder RNN\nEmits Target", fc="#dcfce7", ec=TEAL, fontsize=9.5)
    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_embeddings_seq2seq.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

# 9. Transformer & Self-Attention
def make_transformer():
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.8, 4.2), dpi=220)
    ax1.set_xlim(0, 6.2)
    ax1.set_ylim(0, 4.5)
    ax1.axis("off")
    ax1.set_title("Scaled Dot-Product Self-Attention\n(Vaswani et al., 2017)", fontsize=11, fontweight="bold")
    box(ax1, 0.4, 0.4, 1.4, 0.8, "Queries $Q$", fc="#dbeafe", ec=BLUE, fontsize=10)
    box(ax1, 2.3, 0.4, 1.4, 0.8, "Keys $K$", fc="#ccfbf1", ec=TEAL, fontsize=10)
    box(ax1, 4.2, 0.4, 1.4, 0.8, "Values $V$", fc="#fef3c7", ec=AMBER, fontsize=10)
    arrow(ax1, 1.1, 1.2, 2.0, 1.8)
    arrow(ax1, 3.0, 1.2, 2.2, 1.8)
    box(ax1, 0.85, 1.8, 2.5, 0.9, "Pairwise Relevance\nScaled Softmax Weights", fc="#f3e8ff", ec=PURPLE, fontsize=9.8)
    arrow(ax1, 2.1, 2.7, 3.0, 3.25)
    arrow(ax1, 4.9, 1.2, 3.4, 3.25)
    box(ax1, 1.65, 3.25, 3.1, 0.85, "Contextual Output\nWeighted Sum of Values", fc="#dcfce7", ec=TEAL, fontsize=9.8)

    ax2.set_xlim(0, 6.2)
    ax2.set_ylim(0, 4.5)
    ax2.axis("off")
    ax2.set_title("Transformer Block Architecture", fontsize=11, fontweight="bold")
    layers = [
        (0.3, "Token Embeddings + Position (RoPE)", "#f1f5f9", SLATE),
        (1.3, "Multi-Head Self-Attention (Parallel O(1) Depth)", "#dbeafe", BLUE),
        (2.3, "Pre-Norm (LayerNorm / RMSNorm) & Residual", "#e0e7ff", PURPLE),
        (3.2, "Position-Wise Feed-Forward Network (MLP)", "#fef3c7", AMBER),
    ]
    for y, txt, fc, ec in layers:
        box(ax2, 0.4, y, 5.4, 0.7, txt, fc=fc, ec=ec, fontsize=9.4)
        if y < 3.0:
            arrow(ax2, 3.1, y+0.7, 3.1, y+1.0, color=DARK, lw=2)
    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_transformer.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

# 10. GPU Scaling Laws & Emergence (GPT-3+)
def make_scaling_laws():
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.5, 4.1), dpi=220)
    compute = np.logspace(17, 26, 120)
    loss = 12.0 * (compute ** (-0.055))
    ax1.plot(compute, loss, color=BLUE, lw=3, label="$L(C) \\propto C^{-\\alpha}$")
    pts = [(1e19, "GPT-1"), (1.5e20, "GPT-2"), (3.1e23, "GPT-3\n(175B)"), (2e25, "GPT-4\nClass")]
    for c, name in pts:
        l_val = 12.0 * (c ** (-0.055))
        ax1.plot(c, l_val, "o", color=RED, markersize=8)
        ax1.annotate(
            name,
            xy=(c, l_val),
            xytext=(0, 9),
            textcoords="offset points",
            ha="center",
            va="bottom",
            fontsize=8.5,
            fontweight="bold",
        )
    ax1.set_xscale("log")
    ax1.set_yscale("log")
    ax1.set_xlim(5e16, 2e26)
    ax1.set_ylim(0.38, 1.65)
    ax1.set_xlabel("Training Compute $C$ (FLOPs)")
    ax1.set_ylabel("Test Cross-Entropy Loss $L$")
    ax1.set_title("Smooth Power-Law Scaling (Kaplan 2020; Chinchilla 2022)", fontsize=10, fontweight="bold")
    ax1.legend(fontsize=9)

    flops = np.logspace(19, 25, 140)
    acc = 10 + 78 / (1 + np.exp(-(np.log10(flops) - 23.15)*4.5))
    ax2.plot(flops, acc, color=PURPLE, lw=3, label="Few-Shot Reasoning / Arithmetic")
    ax2.axhline(10, ls="--", color=SLATE, lw=1.4, label="Random Chance")
    ax2.axvline(3.1e23, ls=":", color=RED, lw=1.8, label="Critical Threshold (GPT-3 175B)")
    ax2.set_xscale("log")
    ax2.set_ylim(0, 100)
    ax2.set_xlabel("Model Scale (FLOPs / Parameters)")
    ax2.set_ylabel("Task Accuracy (%)")
    ax2.set_title("Emergent Phase Transitions (Wei et al., 2022)", fontsize=10, fontweight="bold")
    ax2.legend(loc="upper left", fontsize=8.5)
    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_scaling_emergence.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

# 11. ChatGPT & RLHF Pipeline
def make_rlhf():
    fig, ax = plt.subplots(figsize=(10.8, 4.0), dpi=220)
    ax.set_xlim(0, 10.6)
    ax.set_ylim(0, 4.0)
    ax.axis("off")

    steps = [
        (0.3, "Stage 1: Base Pretraining\nNext-Token Prediction\non Trillions of Tokens\n(Raw Completion Engine)", "#f1f5f9", SLATE),
        (2.8, "Stage 2: Supervised\nFine-Tuning (SFT)\nCurated Prompt-Response\nDemonstrations", "#dbeafe", BLUE),
        (5.3, "Stage 3: Reward Model\nHuman Preference Ranking\n(Chosen vs. Rejected)\nBradley-Terry Model", "#fef3c7", AMBER),
        (7.8, "Stage 4: RLHF (PPO / DPO)\nOptimize Policy with\nKL Anchor to SFT\nAligned Assistant", "#dcfce7", TEAL),
    ]
    for x, txt, fc, ec in steps:
        box(ax, x, 0.75, 2.3, 2.4, txt, fc=fc, ec=ec, fontsize=9.0)
    for x in [2.6, 5.1, 7.6]:
        arrow(ax, x+0.02, 1.95, x+0.18, 1.95, color=DARK, lw=2.5)
    ax.text(5.3, 3.5, "From Base Transformer Predictor to ChatGPT (Ouyang et al., 2022)", ha="center", fontsize=11.5, fontweight="bold", color=DARK)
    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_rlhf_chatgpt.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

# 12. Chatbots -> Agentic Workflows
def make_agentic():
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.5, 4.0), dpi=220, gridspec_kw={"width_ratios": [1, 1.4]})
    ax1.set_xlim(0, 4.5)
    ax1.set_ylim(0, 4)
    ax1.axis("off")
    ax1.set_title("2022 Chatbot: Single-Turn", fontsize=11, fontweight="bold", color=SLATE)
    box(ax1, 0.4, 2.6, 3.7, 0.9, "User Prompt", fc="#f1f5f9", ec=SLATE)
    arrow(ax1, 2.25, 2.6, 2.25, 2.0)
    box(ax1, 0.4, 1.1, 3.7, 0.9, "Static LLM Completion\n(No Tools, No Loop)", fc="#dbeafe", ec=BLUE)

    ax2.set_xlim(0, 6.8)
    ax2.set_ylim(0, 4)
    ax2.axis("off")
    ax2.set_title("2024–2026+ Agentic Workflow (ReAct Loop)", fontsize=11, fontweight="bold", color=PURPLE)
    box(ax2, 2.2, 2.9, 2.3, 0.85, "Reasoning Core (LLM)\nPlan & Reflect", fc="#f3e8ff", ec=PURPLE, fontsize=9.2)
    box(ax2, 4.7, 1.5, 1.8, 0.9, "Tool Execution\nCode / APIs / Search", fc="#fef3c7", ec=AMBER, fontsize=8.8)
    box(ax2, 2.2, 0.2, 2.3, 0.85, "Environment Observation\nVerify & Self-Correct", fc="#dcfce7", ec=TEAL, fontsize=9.2)
    box(ax2, 0.1, 1.5, 1.8, 0.9, "Episodic & Vector\nMemory State", fc="#dbeafe", ec=BLUE, fontsize=8.8)
    arrow(ax2, 4.5, 3.2, 5.4, 2.4, color=PURPLE, lw=2)
    arrow(ax2, 5.4, 1.5, 4.5, 0.6, color=AMBER, lw=2)
    arrow(ax2, 2.2, 0.6, 1.2, 1.5, color=TEAL, lw=2)
    arrow(ax2, 1.2, 2.4, 2.2, 3.2, color=BLUE, lw=2)
    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_agentic_workflows.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

# 13. Deterministic AI vs. Non-Deterministic LLMs
def make_determinism_shift():
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10.5, 4.0), dpi=220)
    ax1.set_xlim(0, 5.2)
    ax1.set_ylim(0, 4)
    ax1.axis("off")
    ax1.set_title("Deterministic Computing (1950s–1980s)\n$y = f(x)$", fontsize=11, fontweight="bold", color=BLUE)
    box(ax1, 0.5, 2.7, 4.2, 0.8, "Explicit Rules & Symbolic Logic", fc="#dbeafe", ec=BLUE, fontsize=9.8)
    box(ax1, 0.5, 1.6, 4.2, 0.8, "Exact Repeatability & Formal Proofs", fc="#eff6ff", ec=BLUE, fontsize=9.8)
    box(ax1, 0.5, 0.5, 4.2, 0.8, "Brittle Outside Closed Worlds", fc="#fee2e2", ec=RED, fontsize=9.8)

    xs = np.linspace(-3, 3, 200)
    ys = np.exp(-xs**2 / 1.2) + 0.35*np.exp(-(xs-1.6)**2 / 0.3)
    ax2.plot(xs, ys, color=PURPLE, lw=2.8)
    ax2.fill_between(xs, 0, ys, color="#f3e8ff", alpha=0.7)
    ax2.set_title("Non-Deterministic LLMs (2020s+)\n$y \\sim P_\\theta(y \\mid x)$", fontsize=11, fontweight="bold", color=PURPLE)
    ax2.set_xlabel("Semantic Output Space (Sampled Next Tokens)")
    ax2.set_ylabel("Probability Density $P_\\theta$")
    ax2.text(0, 0.5, "Open-World Generalization\n+ Stochastic Sampling\nRequires Verification Harnesses",
             ha="center", fontsize=9.5, fontweight="bold", color=DARK,
             bbox=dict(boxstyle="round,pad=0.4", fc="#ffffff", ec=PURPLE, lw=1.5))
    fig.tight_layout()
    fig.savefig(f"{OUT}/fig_determinism_shift.png", transparent=True, bbox_inches="tight")
    plt.close(fig)

if __name__ == "__main__":
    make_paradigm_timeline()
    make_turing_test()
    make_perceptron()
    make_statistical_ml()
    make_backprop()
    make_alexnet_shift()
    make_cnn_rnn_gan()
    make_embeddings()
    make_transformer()
    make_scaling_laws()
    make_rlhf()
    make_agentic()
    make_determinism_shift()
    print("All 13 diagrams generated successfully with clean margins.")
