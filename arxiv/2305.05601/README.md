# Formalization of `arXiv:2305.05601v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical discrepancies identified in the compiled LaTeX source (`dl-notes2.tex`) of R. Fioresi and F. Zanchetta, *Deep Learning and Geometric Deep Learning: an introduction for mathematicians and physicists* (`arXiv:2305.05601v1`), together with compiling counterexamples and amended statements in `Papers/arxiv_2305_05601/`.

### 1. Softmax Probability Display in the Loss Function Subsection

- **Source location**: Section 3.2, `dl-notes2.tex`, lines 835–844.
- **Note**: In introducing the empirical probability distribution $p(x, w)$ obtained from the score vector $s(x, w)$ via the softmax map $\mathcal{S}$, line 838 prints
  $$p_i(x, w) = -\log\frac{e^{s_{y_x}(x, w)}}{\sum_{j=1}^C e^{s_j(x, w)}},$$
  repeating the cross-entropy loss formula $L(x, w)$ from line 806 rather than the $i$-th softmax component $(\mathcal{S}(s(x, w)))_i = e^{s_i(x, w)} / \sum_{j=1}^C e^{s_j(x, w)}$ defined on lines 842–843 (and matching Eq. (1) on line 443).
- **Counterexample**: Formalized in `Papers.arxiv_2305_05601.errata_softmax_copy_paste_counterexample` (`Papers/arxiv_2305_05601/Classification.lean`). For $C = 2$ classes and zero scores $s = 0$, summing the literal expression on line 838 over $i \in \{0, 1\}$ yields $2 \log 2 \neq 1$, violating probability normalization $\sum_{i=0}^{C-1} p_i(x, w) = 1$.
- **Formalization**: Defining `softmaxProb s x w i` via `Finset.softmax Finset.univ (s x w) i` restores positivity (`softmaxProb_pos`) and normalization (`sum_softmaxProb`: $\sum_i p_i(x, w) = 1$ for $0 < C$), under which `crossEntropy_oneHotDist_softmaxProb` and `klDivergence_oneHotDist_softmaxProb` recover $H(q(x), p(x, w)) = \mathrm{KL}(q(x) \,\Vert\, p(x, w)) = L(x, w)$.

### 2. Specialization of Message Passing to Kipf–Welling Graph Convolution

- **Source location**: Section 4.5, `dl-notes2.tex`, lines 1478–1499 (Eqs.  and ).
- **Note**: In Eq.  (line 1481), the neighbor sum is divided by $\deg(v)$ while the self-feature term $B_k \cdot h_v^{k-1}$ is unnormalized:
  $$h_v^k = \sigma\!\left(W_k \sum_{u \in \mathcal{N}(v)} \frac{h_u^{k-1}}{\deg(v)} + B_k \cdot h_v^{k-1}\right).$$
  Setting $B_k = W_k$ directly in that formula produces $\sigma((D^{-1} A_G + I) H_{k-1} W_k^t)$, rather than the Kipf–Welling convolution $f(H_k, A_G) = \sigma(D^{-1} \widehat{A_G} H_{k-1} W_k^t)$ with $\widehat{A_G} = A_G + I$ (, line 1497), unless either $B_k = \deg(v)^{-1} W_k$ (equivalently, adding a self-loop to each node before dividing by node degree) or $\deg(v) = 1$.
- **Counterexample**: Formalized in `Papers.arxiv_2305_05601.errata_kwconv_vs_mpLayerStep_counterexample` (`Papers/arxiv_2305_05601/GraphNeuralNetworks.lean`). On the 3-vertex path graph `pathThreeGraph` at the central vertex $1$ of degree $2$, with $\sigma = \mathrm{id}$, $W = I_3$, and $H = I_3$, `mpLayerStep` with $B = W$ evaluates at $(1, 1)$ to $1$, whereas `kipfWellingLayerStep` evaluates to $1/2$.
- **Formalization**:
  - `kipfWellingLayerStep_eq_matrix` establishes $f(H, A_G) = \sigma(D^{-1}(A_G + I) H W^t)$ directly for the self-loop-augmented neighborhood average.
  - `mpLayerStep_equal_weights_matrix` records the exact matrix form $\sigma((D^{-1} A_G + I) H W^t)$ when $B_k = W_k$ in .
  - `kipfWellingLayerStep_eq_mpLayerStep_of_degree_eq_one` proves that the two formulas agree at every vertex of degree $1$.

### Formalization Notes (Implicit Regularity and Domain Hypotheses)

- **Isolated vertices and degree matrix inversion (`dl-notes2.tex`, lines 1295–1363, 1491, 1497)**: Writing $L_d = D^{-1}(D - A) = I - D^{-1} A$ and dividing by $\deg(v)$ in  requires every vertex to have positive degree (`∀ v, 0 < G.degree v`), ensuring `IsUnit (degreeMatrix G)`.
- **Smoothness and positivity in Information Geometry (`dl-notes2.tex`, Appendix A, lines 1749–1996)**: Differentiability ($C^1$, $C^2$, $C^3$) with respect to $w \in \mathbb{R}^P$ and strict positivity $p_i(w) > 0$ are stated explicitly in the hypotheses of Propositions A.6, A.7, and A.9 and Observation A.8.
- **Compact-open topology in Universal Approximation (`dl-notes2.tex`, Appendix D, lines 2105–2111)**: Uniform convergence on compact sets in $C(\mathbb{R}^n, \mathbb{R})$ is formalized directly via uniform approximation within $\varepsilon > 0$ on every compact subset $K \subset \mathbb{R}^n$ (`IsCompact K`).

## Source & Attribution

- **Title**: *Deep Learning and Geometric Deep Learning: an introduction for mathematicians and physicists*
- **Author(s)**: R. Fioresi, F. Zanchetta
- **Copyright**: Copyright © 2023 R. Fioresi, F. Zanchetta (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.05601 (`arXiv:2305.05601v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Scope

This directory formalizes the mathematical definitions, propositions, theorems, remarks, and concrete graph/network constructions of R. Fioresi and F. Zanchetta, *Deep Learning and Geometric Deep Learning: an introduction for mathematicians and physicists* (`arXiv:2305.05601v1`, compiled source `dl-notes2.tex`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Mathematical scope**: Covers Sections 2–4 (supervised classification datasets, training/GD/SGD, affine/ReLU/two-layer/1D-convolutional score functions, softmax, cross-entropy, Kullback–Leibler divergence, directed/undirected graphs, oriented incidence matrices, combinatorial/generalized/diffusive Laplacians, discrete heat diffusion, message-passing GNNs, Kipf–Welling GCN, GraphSAGE, Zachary Karate Club 3-layer GCN, and Graph Attention Networks) and Appendices A–D (Fisher information matrix, rank bound $\mathrm{rank}\, F(w) < C$, score-gradient covariance, second-order KL Taylor expansion, expected Hessian identity, MSE/RMSE/MAE regression, general 1D/2D convolutions and pooling, $\sigma$-MLPs, $\sigma$-CNNs, Hornik's ReLU spike function, and the Universal Approximation Theorem).
- **Expository and empirical boundary**: Empirical benchmark accuracy percentages cited from external literature (e.g., MNIST, CIFAR-10, Zachary Karate Club, and Cora test accuracies) are non-theorem expository commentary; the mathematical architecture specifications, dimension identities, and probability-simplex properties for those examples are formalized.
- **Source discrepancies**: Two display discrepancies in `dl-notes2.tex` (the copy-paste expression for $p_i(x, w)$ on line 838 and the $B_k = W_k$ specialization to Kipf–Welling GCN on lines 1495–1497) are documented with compiling counterexamples and amended formulations in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2305_05601/`](Papers/arxiv_2305_05601/): Root module re-exporting all five formalization modules below.
- [`Classification.lean`](Papers/arxiv_2305_05601/Classification.lean): Sections 2 and 3 — disjoint train/validation/test partitions, classification accuracy, top-score classifier, softmax probabilities, empirical loss, GD/SGD updates, epochs, image flattening, affine/linear classifiers, linear separability (with 2D half-plane and XOR witnesses), ReLU non-differentiability and 2-layer XOR separation, simple 1D convolution, cross-entropy loss, one-hot ground truth, and Kullback–Leibler divergence.
- [`GraphLaplacian.lean`](Papers/arxiv_2305_05601/GraphLaplacian.lean): Subsections 4.1–4.3 (–) — directed and undirected adjacency matrices, concrete 4-vertex graph examples, weighted adjacency and node weight matrices, vertex degrees and neighborhoods, discrete differential $d$ and signed incidence matrix $X$, graph orientations, combinatorial Laplacian $L = D - A = X^T X$, concrete 3-vertex path orientation example, intrinsic Laplacian $d^* d$, generalized and diffusive Laplacians $L_g, L_d$, and the discrete graph heat equation.
- [`GraphNeuralNetworks.lean`](Papers/arxiv_2305_05601/GraphNeuralNetworks.lean): Subsections 4.4–4.7 (–) — node feature matrix equivalence, semi-supervised node classification loss, encoder–decoder GNN scores, recursive message-passing layers, matrix form and Euler heat discretization, Kipf–Welling GCN and GraphSAGE operators, Zachary Karate Club 3-layer $\tanh$ GCN architecture, and single-head/Veličković/multi-head Graph Attention Networks with the 2-layer Cora architecture.
- [`InformationGeometry.lean`](Papers/arxiv_2305_05601/InformationGeometry.lean): Appendix A — information loss $I = -\log p$, expected information loss and KL identity, Fisher information matrix $F(w)$ and dataset-summed Fisher matrix, symmetry and positive semidefiniteness, strict rank bound $\mathrm{rank}\, F(w) < C$, covariance representation of $\nabla_w I$, second-order KL Taylor expansion, expected Hessian identity $F(w) = \mathbb{E}_p[\mathbb{H}(I(w))]$, and concrete binary softmax witnesses.
- [`NetworksAndApproximation.lean`](Papers/arxiv_2305_05601/NetworksAndApproximation.lean): Appendices B, C, and D — MSE, RMSE, and MAE regression losses, single-layer MLP linear-regression equivalence, non-differentiability of MAE vs. smoothness of $\log(\cosh)$ loss, affine layer parameter equivalence, general 1D/2D convolutions and pooling layers, canonical 2D-to-1D convolution bijection, $\sigma$-MLPs, $\sigma$-CNNs, Hornik's ReLU spike function, and scalar/vector Universal Approximation Theorems.
- `## Formalization Notes`: Source discrepancies and formalization notes for `arXiv:2305.05601v1`.
