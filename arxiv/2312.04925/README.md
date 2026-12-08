# Formalization of arXiv:2312.04925 ("The inertia bound is far from tight")

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free, **Standard Lean axioms** Lean 4 (`v4.36.0`, `module` system) formalization of Matthew Kwan and Yuval Wigderson, *The inertia bound is far from tight* (`main.tex`).

## Formalization Notes

The notes below record every source statement in `main.tex` that does not hold as stated, together with its counterexample, compiling Lean disproof, and amended Lean theorem.

---

### Note 1: Unqualified Equal-Row-Sum Ratio Bound (Theorem 1.1)

1. **Source location**: `main.tex`, lines 60–65 (Theorem 1.1).
2. **Mathematical counterexample**: The source states that if $G$ is a graph and $A$ is a real symmetric weighted adjacency matrix of $G$ with equal row sums, then
   $$\alpha(G) \le \left|\frac{\lambda_{\min}}{\lambda_{\max} - \lambda_{\min}}\right| n.$$
   This fails when $A$ has equal row sum $r < \lambda_{\max}$ (i.e., when the constant-$1$ eigenvector $\mathbf{1}$ does not realize the largest eigenvalue $\lambda_{\max}$), as well as when $A = 0$ on a nonempty graph ($0/0$ ambiguity). Concretely, take $n = 5$, $G$ to be $K_5$ minus the single edge $\{0, 1\}$ (so $\{0, 1\}$ is an independent set of size $2 \le \alpha(G)$), and $A$ to be the symmetric zero-diagonal matrix supported on $E(G)$ with weights
   $$A_{ij} = \begin{cases} 0 & i = j \text{ or } \{i, j\} = \{0, 1\}, \\ -4 & i \in \{0, 1\},\; j \in \{2, 3\}, \\ 10 & i \in \{0, 1\},\; j = 4, \\ 19 & \{i, j\} = \{2, 3\}, \\ -9 & i \in \{2, 3\},\; j = 4. \end{cases}$$
   Every row of $A$ sums to $2$. On $w = (0, 0, 1, -1, 0)$, $w^\top A w / (w^\top w) = -19$, while $38\, x^\top (A + 19I) x \ge 0$ as an exact sum of squares, so $\lambda_{\min} = -19$. On $v = (-1, -1, 2, 2, -2)$, $v^\top A v / (v^\top v) = 440 / 14 > 31$, so $\lambda_{\max} \ge 31 > \lambda_{\min}$. Thus
   $$\left|\frac{\lambda_{\min}}{\lambda_{\max} - \lambda_{\min}}\right| n \le \frac{19}{50} \cdot 5 = 1.9 < 2 \le \alpha(G).$$
3. **Lean 4 counterexample and formalization**: [`SimpleGraph.not_ratio_bound_of_equal_rowSum`](Papers/arxiv_2312_04925/Preliminaries.lean) in `Papers/arxiv-2312.04925/Preliminaries.lean`, proving the negation of the universal equal-row-sum claim even under the additional guard $\lambda_{\min} < \lambda_{\max}$ and strictly positive equal row sum $r = 2$.
4. **Amended Lean theorems**:
   - [`SimpleGraph.indepNum_le_ratio_bound`](Papers/arxiv_2312_04925/Preliminaries.lean): adds the exact Hoffman spectral hypothesis that $\mathbf{1}$ is an eigenvector of $A$ with eigenvalue $\lambda_{\max}$ and $\lambda_{\min} < \lambda_{\max}$ (on a nonempty finite graph).
   - [`SimpleGraph.indepNum_le_hoffman_ratio_adjMatrix`](Papers/arxiv_2312_04925/Preliminaries.lean) and [`SimpleGraph.indepNum_le_hoffman_ratio`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/AssociationScheme/LovaszTheta.lean): ordinary adjacency matrix form for $k$-regular graphs with $k \ge 1$.

---

### Note 2: General-Threshold Form of Zelen's Inequality (Lemma 2.2)

1. **Source location**: `main.tex`, lines 158–163 (Lemma 2.2).
2. **Mathematical counterexample**: The source states that for any real-valued random variable $Y$ with $\mathbb{E}[Y] = 0$, $\mathbb{E}[Y^2] = 1$, $\mathbb{E}[Y^3] = 0$, and any $a \in (-\sqrt{\mathbb{E}[Y^4]}, \sqrt{\mathbb{E}[Y^4]})$,
   $$\Pr(Y < a) \ge \frac{1}{2\sqrt{\mathbb{E}[Y^4]}\left(\sqrt{\mathbb{E}[Y^4]} - a\right)}.$$
   This fails when $a > 0$ (even for the simplest symmetric distribution). Let $Y$ be uniform Rademacher on $\{-1, +1\}$ (modeled on `Bool`). Then $\mathbb{E}[Y] = 0$, $\mathbb{E}[Y^2] = 1$, $\mathbb{E}[Y^3] = 0$, and $\mathbb{E}[Y^4] = 1$, so $\sqrt{\mathbb{E}[Y^4]} = 1$. At $a = 1/2 \in (-1, 1)$, the left-hand side is $\Pr(Y < 1/2) = \Pr(Y = -1) = 1/2$, whereas the right-hand side is $\frac{1}{2 \cdot 1 \cdot (1 - 1/2)} = 1$, giving the contradiction $1/2 \ge 1$. (In Kwan–Wigderson's proof of Lemma 2.3, Lemma 2.2 is only ever applied at $a = 0$, where Zelen's bound is valid and equals $\frac{1}{2\mathbb{E}[Y^4]}$.)
3. **Lean 4 counterexample and formalization**: [`ProbabilityTheory.not_zelen_general_threshold`](Papers/arxiv_2312_04925/Preliminaries.lean) in `Papers/arxiv-2312.04925/Preliminaries.lean`.
4. **Amended Lean theorem**: [`ProbabilityTheory.zelen_zero_threshold`](Papers/arxiv_2312_04925/Preliminaries.lean) (and [`ProbabilityTheory.measureReal_lt_zero_ge_of_moments`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Moments/FourthMomentDeviation.lean)), proved in full generality at the threshold $a = 0$.

---

### Note 3: Zero-Matrix Edge Case in Csima–Datta Scaling (Lemma 2.6)

1. **Source location**: `main.tex`, lines 204–210 (Lemma 2.6).
2. **Mathematical counterexample**: The source states for every symmetric $n \times n$ matrix $M$ with non-negative real entries that (1) there exists a strictly positive diagonal matrix $D$ with $DMD$ doubly stochastic if and only if (2) every nonzero entry $(a, b)$ lies on a permutation diagonal of nonzero entries. When $n \ge 1$ and $M = 0$, condition (2) holds vacuously (there are no nonzero entries), whereas $D \cdot 0 \cdot D = 0$ has row sums $0 \ne 1$, so (1) fails.
3. **Lean 4 counterexample and formalization**: [`Matrix.not_csima_datta_without_nonzero`](Papers/arxiv_2312_04925/Preliminaries.lean) (via [`Matrix.not_exists_isDoublyStochastic_zero_finTwo_witness`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Matrix/SymmetricScaling.lean)) on `Fin 2`.
4. **Amended Lean theorem**: [`Matrix.csima_datta_iff`](Papers/arxiv_2312_04925/Preliminaries.lean) (and [`Matrix.exists_pos_diagonal_mul_self_isDoublyStochastic_iff`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Matrix/SymmetricScaling.lean)), adding the exact sharp hypothesis `Nonempty V → M ≠ 0`.

## Source & Attribution

- **Title**: *The inertia bound is far from tight*
- **Author(s)**: Matthew Kwan and Yuval Wigderson
- **Source**: [https://arxiv.org/abs/2312.04925](https://arxiv.org/abs/2312.04925) (latest arXiv record: [`arXiv:2312.04925v3`](https://arxiv.org/abs/2312.04925v3), 2024-06-28)
- **Copyright**: Copyright © 2023–2024 Matthew Kwan and Yuval Wigderson (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2312_04925/` and `Papers/arxiv-2312.04925/**/*.lean`) and accompanying `README.md` is a modified, adapted work generated autonomously by AI from the source preprint: informal definitions, lemmas, and theorems were translated into Lean 4 declarations with machine-checked proofs (and any formalization discrepancies recorded in `## Formalization Notes`). Nothing in this formalization implies endorsement by, or affiliation with, the original authors or copyright holders.

## Conditional Hypotheses

- **Open conjectures**: No open conjectures are assumed; the two concluding open conjectures (Conjecture 4.1 and Conjecture 4.2) are defined in [`PaperLib/Combinatorics/SpectralGraph/QuantumIndependence.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SpectralGraph/QuantumIndependence.lean) as `Prop` predicates (`SimpleGraph.InertiaRandomGraphConjecture` and `SimpleGraph.InertiaUnboundedOnAlphaTwoConjecture`).

## Layer 3 Infrastructure (`PaperLib/`)

Three reusable Layer 3 modules (under standard Lean axioms) (with matching Stacks-style `.tex` outlines) were added to support this formalization:

| Module | Topic & Key Contents | `.tex` Outline |
|:--- |:--- |:--- |
| [`PaperLib/Analysis/Matrix/SymmetricScaling.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Matrix/SymmetricScaling.lean) | `Matrix.IsDoublyStochastic`, symmetric Birkhoff–von Neumann / Csima–Datta scaling (`DMD`), Hall-condition scaling | `PaperLib/Analysis/SymmetricScaling` |
| [`PaperLib/Probability/Moments/FourthMomentDeviation.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Moments/FourthMomentDeviation.lean) | He–Zhang–Zhang fourth-moment inequality, Zelen `a = 0` bound, normalized anti-concentration (`√3 - 3/2` and `1/4`) | `PaperLib/Probability/Moments/FourthMomentDeviation` |
| [`PaperLib/Combinatorics/SpectralGraph/QuantumIndependence.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SpectralGraph/QuantumIndependence.lean) | `Matrix.IsHermitian.nonnegInertia` (Sylvester, interlacing, block additivity), `SimpleGraph.hermitianWeightedAdjSet`, `SimpleGraph.quantumIndepNum` (`α ≤ α_q ≤ ϑ ≤ Hoffman`, `α_q ≤ n_{≥ 0}(A)`), Walsh–Hadamard cosets on `orthogonalityGraph (2^k)`, `InertiaUnboundedOnAlphaTwoConjecture`, `InertiaRandomGraphConjecture` | `PaperLib/Combinatorics/SpectralGraph/QuantumIndependence` |

## Layer 4 Paper Modules (`Papers/arxiv-2312.04925/`)

Package modules: [`Papers/arxiv_2312_04925/`](Papers/arxiv_2312_04925/) (`'Papers.arxiv_2312_04925'`).

| Module | Scope |
|:--- |:--- |
| [`Preliminaries.lean`](Papers/arxiv_2312_04925/Preliminaries.lean) | Section 1 bounds (Theorem 1.1 disproof+repair, Theorem 1.2, Question 1.3) and Section 2 lemmas (Lemma 2.1, Lemma 2.2 disproof+repair, Lemma 2.3, Lemma 2.4, Lemma 2.5, Lemma 2.6 disproof+repair, Lemma 2.7) |
| [`MainTheorem.lean`](Papers/arxiv_2312_04925/MainTheorem.lean) | Section 3 (Lemma 3.1, Theorem 1.7(i)–(ii)), girth/`C_4`-free pullback bridge, and `cycleGraph 5` witness |
| [`PaleySinkovic.lean`](Papers/arxiv_2312_04925/PaleySinkovic.lean) | Sinkovic's theorem (Theorem 1.4) on `paley17`: `α(paley17) = 3` and `4 ≤ n_{≥ 0}(A)` via 6-triple adjugate sign product |
| [`QuantumAndPolarity.lean`](Papers/arxiv_2312_04925/QuantumAndPolarity.lean) | Quantum separation (Theorem 1.5) and Parsons's non-square polarity subgraph `polarityNonSquareGraph p` (`n = p(p+1)/2`, `(p-1)/2`-regular, girth `≥ 5`, `λ_min ≥ -√p`, ratio bound `≤ 4 n^(3/4)`) |
| [`IntroApplications.lean`](Papers/arxiv_2312_04925/IntroApplications.lean) | Theorem 1.6, negative resolution of Question 1.3, Alon's clique-cover inertia identity, Conjecture 4.2 conditional bound, and `p = 7` (`n = 28`) witness |

## Source-to-Lean Correspondence

All paper-level declarations below live in `namespace Papers.arxiv_2312_04925`.

| Source Reference | Status | Lean Declaration(s) |
|:--- |:--- |:--- |
| Theorem 1.1 (`main.tex:60-65`) | Note #1 repaired | `SimpleGraph.not_ratio_bound_of_equal_rowSum`, `SimpleGraph.indepNum_le_ratio_bound`, `SimpleGraph.indepNum_le_hoffman_ratio_adjMatrix`, `SimpleGraph.indepNum_le_hoffman_ratio` |
| Theorem 1.2 + footnote (`main.tex:70-75`) | Proved (under standard Lean axioms) | `SimpleGraph.indepNum_le_nonnegInertia_weighted`, `SimpleGraph.indepNum_le_nonnegInertia_hermitian`, `Matrix.IsHermitian.min_nonnegInertia_neg_eq`, `SimpleGraph.nonnegInertia_min_symm_eq` |
| Question 1.3 (`main.tex:83-85`) | Formalized & refuted | `SimpleGraph.GodsilInertiaTightnessQuestion`, `SimpleGraph.not_godsil_inertia_tightness` |
| Theorem 1.4 (`main.tex:89-91`) | Proved (under standard Lean axioms) | `SimpleGraph.paley17`, `SimpleGraph.paley17_indepNum`, `SimpleGraph.four_le_nonnegInertia_paley17` |
| Theorem 1.5 (`main.tex:93-99`) | Proved (under standard Lean axioms) | `SimpleGraph.exists_quantum_inertia_separation` |
| Theorem 1.6 (`main.tex:108-114`) | Proved (under standard Lean axioms) | `SimpleGraph.exists_regular_girthFive_ratio_vs_inertia` |
| Theorem 1.7 (`main.tex:118-131`) | Proved (under standard Lean axioms) | `SimpleGraph.c4Free_nonnegInertia_ge`, `SimpleGraph.girthFive_nonnegInertia_ge` |
| Lemma 2.1 (`main.tex:151-156`) | Proved (under standard Lean axioms) | `ProbabilityTheory.hzz_fourth_moment_bound` |
| Lemma 2.2 (`main.tex:158-163`) | Note #2 repaired | `ProbabilityTheory.not_zelen_general_threshold`, `ProbabilityTheory.zelen_zero_threshold` |
| Lemma 2.3 (`main.tex:165-173`) | Proved (under standard Lean axioms) | `ProbabilityTheory.anticoncentration_general`, `ProbabilityTheory.anticoncentration_symm`, `ProbabilityTheory.anticoncentration_general_fin`, `ProbabilityTheory.anticoncentration_symm_fin` |
| Lemma 2.4 (`main.tex:190-192`) | Proved (under standard Lean axioms) | `Matrix.IsHermitian.sylvester_nonnegInertia_eq`, `Matrix.IsHermitian.sylvester_inertia_eq` |
| Lemma 2.5 (`main.tex:194-196`) | Proved (under standard Lean axioms) | `Matrix.IsHermitian.submatrix_nonnegInertia_le` |
| Lemma 2.6 (`main.tex:204-210`) | Note #3 repaired | `Matrix.not_csima_datta_without_nonzero`, `Matrix.csima_datta_iff` |
| Lemma 2.7 (`main.tex:213-215`) | Proved (under standard Lean axioms) | `Matrix.hall_symmetric_scaling` |
| Lemma 3.1 (`main.tex:231-237`) | Proved (under standard Lean axioms) | `SimpleGraph.normalized_c4Free_nonnegInertia`, `SimpleGraph.normalized_girthFive_nonnegInertia` |
| Conjecture 4.1 (`main.tex:306-308`) | Open `Prop` (Layer 3) | `SimpleGraph.InertiaRandomGraphConjecture` |
| Conjecture 4.2 (`main.tex:312-314`) | Open `Prop` (Layer 3) | `SimpleGraph.InertiaUnboundedOnAlphaTwoConjecture`, `SimpleGraph.not_exists_inertia_bound_of_indepNum_of_inertiaUnboundedOnAlphaTwo` |
