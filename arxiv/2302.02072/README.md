# An Inexact Deflected Subgradient Algorithm in Infinite Dimensional Spaces

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Regina S. Burachik and Xuemei Liu, *"An Inexact Deflected Subgradient
Algorithm in Infinite Dimensional spaces"*, `arXiv:2302.02072v1` (2023), verified under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *An Inexact Deflected Subgradient Algorithm in Infinite Dimensional spaces*
- **Author(s)**: Regina S. Burachik, Xuemei Liu
- **Copyright**: Copyright © 2023 Regina S. Burachik, Xuemei Liu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.02072 (`arXiv:2302.02072v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Overview

This formalization covers all compiled mathematical definitions, facts, remarks, lemmas,
propositions, theorems, and corollaries of `main.tex`
(`arXiv:2302.02072v1`, Sections 1–6; the commented-out optimal control numerical section in
`main.tex` does not compile into the document) under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`):

- **Infinite-dimensional functional-analytic foundations (Section 2)**: Weak topology (`WeakSpace`),
  weakly open/closed sets, weak-weak and weak-strong continuity, weak lower/upper semicontinuity,
  product weak homeomorphism $WeakSpace(X \times H) \simeq_t WeakSpace(X) \times WeakSpace(H)$,
  Eberlein–Šmulian theorem, weak compactness of bounded closed convex sets in reflexive Banach
  spaces, sequential weak compactness of bounded sequences, coercivity vs. weak compactness of
  sublevel sets, and Weierstrass existence of minimizers.
- **Generalized augmented Lagrangian primal–dual framework (Section 3.1)**: Dualizing
  parameterizations $f : X \times H \to \overline{\mathbb{R}}$ (`f(x, 0) = φ(x)`), perturbation
  function $\beta(z) = \inf_{x \in X} f(x, z)$, weak level-compactness, sequential weak lower
  semicontinuity of $\beta$ (Proposition 3.1), coercive and conditionally coercive augmenting
  functions $\sigma : H \to \overline{\mathbb{R}}$, scaling maps $A : H \to H$ satisfying
  `(A_0)` ($\|A(z)\| \le \sigma(z)$) and `(A_1)` (weak upper semicontinuity of
  $\langle A(\cdot), y \rangle$), and the augmented Lagrangian $\ell(x, y, c)$ and dual function
  $q(y, c)$.
- **Strong duality, $r$-superdifferentials, and compact Lagrangian sublevel sets (Section 3.2)**:
  Concavity, weak upper semicontinuity, penalty monotonicity, and weak duality $M_D \le M_P$
  (Proposition 3.2); sequential Lagrangian minimizers $\gamma_n$ and weak convergence to $0$
  (Lemma 3.1); zero duality gap $M_P = M_D$ under conditional coercivity (Theorem 3.1);
  $r$-superdifferentials $\partial_r q$, $\varepsilon$-optimal primal/dual solutions, approximate
  Lagrangian minimizer sets $X_r(y, c)$ (Proposition 3.3); and weak compactness and attainment of
  augmented Lagrangian sublevel sets on the dual cone regions $T$ and $\tilde T(s)$ (Theorem 3.2).
- **Inexact Deflected Subgradient (DSG) method and step-size rules DSG-1 / DSG-2 (Section 4)**:
  General inexact and exact DSG trajectories (Algorithm 4.1), five-way characterization of dual
  sequence convergence (Proposition 4.1), well-definedness of exact DSG on $T$ and $\tilde T(s)$
  (Proposition 4.2), boundedness of $\{\sigma(z_k)\}$ and $\{z_k\}$ (Proposition 4.3), two-step
  stopping of exact DSG at dual solutions (Proposition 4.4), monotonicity and strict increase of
  $q(y_k, c_k)$ (Theorem 4.1), Step-2 estimates and primal convergence when $z_k \rightharpoonup 0$
  (Lemmas 4.1–4.2), primal and strong dual convergence of DSG-1 (Theorems 4.2–4.4, Corollaries
  4.1–4.2, Lemma 4.3, Proposition 4.5), and the finite-stopping vs. unbounded primal-convergence
  dichotomy of DSG-2 (Theorem 4.5, Corollary 4.3), together with concrete infinite-dimensional
  witnesses on $\ell^2(\mathbb{N})$.

Three boundary-case discrepancies in `arXiv:2302.02072v1` (relative vs. closed weak compactness in
Definition 2.2(a), and $c = 0$ extended-real boundary behavior when $\sigma$ takes $+\infty$ in
Propositions 3.2(i) and 3.3(i)) are documented with machine-checked $\ell^2(\mathbb{N})$
counterexamples and repaired theorems in [Formalization Notes](#formalization-notes).

## Module Architecture

All declarations reside inside `namespace Papers.arxiv_2302_02072` and are re-exported by
[`Papers/arxiv_2302_02072/`](Papers/arxiv_2302_02072/):

| Module | Paper Section(s) | Main Formalized Results |
| :--- | :--- | :--- |
| [`WeakTopology.lean`](Papers/arxiv_2302_02072/WeakTopology.lean) | Section 2.1 | Definition 2.1, weak continuity & semicontinuity algebra, product weak homeomorphism |
| [`WeakCompactness.lean`](Papers/arxiv_2302_02072/WeakCompactness.lean) | Section 2.1 | Fact 2.1, Definition 2.2, Theorems 2.1–2.4, Corollaries 2.1–2.2, $\ell^2(\mathbb{N})$ open-ball counterexample |
| [`AugmentedLagrangian.lean`](Papers/arxiv_2302_02072/AugmentedLagrangian.lean) | Section 3.1 | Definitions 3.1–3.5, Proposition 3.1 ($\beta$ seq. w-lsc), `(A_0)`–`(A_1)`, `(H0)`–`(H2)`, Remarks 3.1–3.3 |
| [`DualProperties.lean`](Papers/arxiv_2302_02072/DualProperties.lean) | Section 3.2 | Proposition 3.2(i)–(iii) (concavity, w-usc, monotonicity, weak duality), $\ell^2(\mathbb{N})$ $c=0$ counterexample |
| [`StrongDuality.lean`](Papers/arxiv_2302_02072/StrongDuality.lean) | Section 3.2 | Lemma 3.1, Theorem 3.1 ($M_P = M_D$), Definitions 3.6–3.7, Remark 3.4, Proposition 3.3, $\ell^2(\mathbb{N})$ $\hat c=0$ counterexample |
| [`CompactLevelSets.lean`](Papers/arxiv_2302_02072/CompactLevelSets.lean) | Section 3.2 | Theorem 3.2(i), (iiA), (iiB), (iii), (iiiA), (iiiB) on $T$ and $\tilde T(s)$ |
| [`Algorithm.lean`](Papers/arxiv_2302_02072/Algorithm.lean) | Section 4.1 | Algorithm 4.1 (`IsDSGRun`, `IsDSGStopAt`, `IsDSGTrace`, `IsExactDSGTrace`), Remarks 4.1–4.4, Proposition 4.1 (`TFAE`) |
| [`WellDefinedness.lean`](Papers/arxiv_2302_02072/WellDefinedness.lean) | Section 4.1 | Proposition 4.2(i)–(ii) (invariance of $T$ and $\tilde T(s)$, existence of exact DSG trajectories) |
| [`SubgradientEstimates.lean`](Papers/arxiv_2302_02072/SubgradientEstimates.lean) | Section 4.1 | Propositions 4.3(a)–(b) and 4.4, Theorem 4.1 (monotonicity and strict increase of $q_k$) |
| [`PrimalConvergence.lean`](Papers/arxiv_2302_02072/PrimalConvergence.lean) | Sections 4.1–4.2 | Lemmas 4.1(a)–(b) and 4.2 (`primalConvergence_of_tendsto_weak_zero`), Condition `\eqref{prop}` (`HasBoundedVanishingSeq`) |
| [`DSG1.lean`](Papers/arxiv_2302_02072/DSG1.lean) | Section 4.2 | Algorithm DSG-1, Remark 4.5, Theorems 4.2–4.4, Corollaries 4.1–4.2, `(\Gamma_0)`, Lemma 4.3, Proposition 4.5, $\ell^2(\mathbb{N})$ witness |
| [`DSG2.lean`](Papers/arxiv_2302_02072/DSG2.lean) | Section 4.3 | Algorithm DSG-2, Theorem 4.5 exclusive dichotomy, Corollary 4.3, $\ell^2(\mathbb{N})$ stopping and unbounded witnesses |

## Formalization Notes

This document records mathematical boundary-case discrepancies identified while formalizing
Regina S. Burachik and Xuemei Liu, *"An Inexact Deflected Subgradient Algorithm in Infinite
Dimensional spaces"* (`arXiv:2302.02072v1`, `main.tex`). Each item
cites the compiled TeX location in `arXiv:2302.02072v1`, provides a machine-checked counterexample
on the infinite-dimensional real Hilbert space $\ell^2(\mathbb{N})$ satisfying the paper's standing
assumptions, and identifies the repaired Lean theorems.

### 1. Definition 2.2(a) vs. Fact 2.1 and Corollary 2.1

- **Source location**: `arXiv:2302.02072v1`, `main.tex`,
  Definition 2.2(a) (`\label{def:weakly_compact_coercive}`, lines 316–325), Fact 2.1
  (`\label{lem:Weakly Closed}`, lines 298–308), and Corollary 2.1 (`\label{cor:CCB}`,
  lines 346–348).
- **Description**: Definition 2.2(a) states that a subset $A \subset X$ of a Banach space is
  "weakly-compact" when its weak closure $\overline{A}^w$ is compact with respect to the weak
  topology (the standard definition of *relative* weak compactness). Fact 2.1 and Corollary 2.1
  then assert that every nonempty weakly compact subset of $X$ is weakly closed and strongly
  (norm) closed. Under the relative-compactness wording of Definition 2.2(a), non-closed bounded
  subsets of reflexive spaces have weakly compact weak closure without being weakly closed or
  norm-closed.
- **Lean counterexample**:
  `Papers.arxiv_2302_02072.openUnitBall_isRelWeaklyCompact_not_closed_lp2`
  (`Papers/arxiv_2302_02072/WeakCompactness.lean`) proves that on the real Hilbert space
  $X = \ell^2(\mathbb{N})$, the open unit ball $B(0, 1)$ is nonempty and has weakly compact weak
  closure $\overline{B(0, 1)}^w = \overline{B}(0, 1)$ (`IsRelWeaklyCompact`), yet is neither weakly
  closed nor norm-closed.
- **Repaired formulation**: Both notions are formalized (`IsWeaklyCompact` for compactness of the
  image in `WeakSpace ℝ X`, and `IsRelWeaklyCompact` for compactness of its weak closure). Standard
  weak compactness `IsWeaklyCompact` satisfies Fact 2.1 (`IsWeaklyCompact.isWeaklyClosed`),
  Corollary 2.1 (`IsWeaklyCompact.isClosed_and_isBounded`), and all subsequent results in
  Sections 2–4, and coincides with `IsRelWeaklyCompact` on weakly closed sets
  (`IsWeaklyClosed.isWeaklyCompact_iff_isRelWeaklyCompact`,
  `isRelWeaklyCompact_iff_isWeaklyCompact_weakClosure`).

### 2. Proposition 3.2(i): Joint Weak Upper Semicontinuity at $c = 0$

- **Source location**: `arXiv:2302.02072v1`, `main.tex`,
  Definition 3.4 (`\label{def:assumptions_sigma}`, lines 609–622) and Proposition 3.2(i)
  (`\label{prop:dualProperty}`, lines 813–829).
- **Description**: Definition 3.4 allows extended-real augmenting functions
  $\sigma : H \to \mathbb{R}_{+\infty}$ (including indicator functions such as
  $\sigma = \delta_{\{0\}}$), while the proof of Proposition 3.2(i) treats each family member
  $(y, c) \mapsto f(x, z) - \langle A(z), y \rangle + c\,\sigma(z)$ as real-valued affine on
  $H \times \mathbb{R}$ to conclude joint weak upper semicontinuity of $q$ on
  $H \times \mathbb{R}_+$. When $\sigma(z) = +\infty$, extended-real arithmetic
  $0 \cdot (+\infty) = 0$ causes $c \mapsto c\,\sigma(z)$ to jump from $0$ at $c = 0$ to $+\infty$
  for $c > 0$, so $q$ can jump upward as $c \downarrow 0$.
- **Lean counterexample**:
  `Papers.arxiv_2302_02072.exists_not_upperSemicontinuousOn_dualFun_at_zero_lp2`
  (`Papers/arxiv_2302_02072/DualProperties.lean`) constructs on $X = H = \ell^2(\mathbb{N})$ the
  problem $\varphi(x) = \|x\| + 1$, $f(x, z) = \|x\| + \max(0, 1 - \langle z, e_0 \rangle)$,
  $A = 0$, and $\sigma = \delta_{\{0\}}$, verifying `IsDualizingParam φ f`, `(H0)`–`(H2)`,
  `(A_0)`–`(A_1)`, and `IsAugmentingCoercive σ`, while $q(0, 0) = 0$ and $q(0, c) = 1$ for every
  $c > 0$, so $q$ is neither weakly nor norm upper semicontinuous on $H \times \mathbb{R}_+$ at
  $(0, 0)$.
- **Repaired formulation**: Concavity holds unconditionally on $H \times \mathbb{R}_+$
  (`convex_hypograph_dualFun`, `dualFun_concave_on_nonneg`). Weak upper semicontinuity of $q$ is
  established in three sharp forms: globally on $H \times \mathbb{R}$ when $\sigma$ is
  finite-valued (`isWeakUsc_dualFun_of_sigma_ne_top`), jointly on the open half-space
  $H \times (0, +\infty)$ without any finiteness restriction on $\sigma$
  (`upperSemicontinuousAt_dualFun_of_pos`, which covers all dual limits along infinite DSG runs
  since $c_k \ge c_1 > 0$ for $k \ge 1$), and in $y \in H$ for every fixed $c \ge 0$
  (`isWeakUsc_dualFun_fst`).

### 3. Proposition 3.3(i): Approximate Supergradient Inclusion at $\hat c = 0$

- **Source location**: `arXiv:2302.02072v1`, `main.tex`,
  Definition 3.6 (`\label{rSupDiff}`, lines 986–991), Definition 3.7(iii)
  (`\label{def:aprrox_Lagn}`, lines 994–1006), and Proposition 3.3(i) (`\label{gradz0}`,
  lines 1024–1028).
- **Description**: Proposition 3.3(i) states that if $(\hat x, \hat z) \in X_r(\hat y, \hat c)$,
  then $(-A(\hat z), \sigma(\hat z)) \in \partial_r q(\hat y, \hat c) \subseteq H \times \mathbb{R}$
  for all $r \ge 0$. At the boundary $\hat c = 0$, when $\sigma$ takes $+\infty$,
  $0 \cdot (+\infty) = 0$ permits $(\hat x, \hat z) \in X_r(\hat y, 0)$ with
  $\sigma(\hat z) = +\infty \notin \mathbb{R}$, and $\partial_r q(\hat y, 0)$ can be empty.
- **Lean counterexample**:
  `Papers.arxiv_2302_02072.exists_mem_approxLagMinimizerSet_sigma_eq_top_lp2`
  (`Papers/arxiv_2302_02072/StrongDuality.lean`) proves in the same $\ell^2(\mathbb{N})$ setting as
  Item 2 that all standing hypotheses hold and $(0, e_0) \in X_0(0, 0)$, whereas
  $\sigma(e_0) = +\infty$ and $\partial_0 q(0, 0) = \emptyset$.
- **Repaired formulation**: The $r$-supergradient inequality and inclusion hold whenever
  $\sigma(\hat z) < +\infty$ (`dualFun_le_add_subgrad`,
  `mem_rSuperdiff_dualFun_of_mem_approxLagMinimizerSet`), and $\sigma(\hat z) < +\infty$ holds
  automatically whenever $\hat c > 0$ and $q(\hat y, \hat c) < +\infty$
  (`sigma_ne_top_of_mem_approxLagMinimizerSet_of_pos`, `mem_rSuperdiff_dualFun_of_pos`).
