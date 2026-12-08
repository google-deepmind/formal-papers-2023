# Improved Nonnegativity Testing in the Bernstein Basis via Geometric Means

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mitchell Tong Harris and Pablo A. Parrilo,
*Improved Nonnegativity Testing in the Bernstein Basis via Geometric Means* (`arXiv:2309.10675v1`),
verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical statement discrepancies identified in the compiled LaTeX source of
Mitchell Tong Harris and Pablo A. Parrilo, *Improved Nonnegativity Testing in the Bernstein Basis
via Geometric Means* (`arXiv:2309.10675v1`, submitted 2023-09-19), together with the corresponding
counterexamples and amended formulations formalized in `namespace Papers.arxiv_2309_10675` under
standard Lean axioms.

---

### 1. Argument Order of $c_2$ in Equation (15) (`sections/choices_made.tex`, lines 34–39)

- **Compiled source**: Line 34 of `sections/choices_made.tex`, Proposition 1 (lines 42–43), and
  Appendix C (`appendix/P2proofs.tex`, line 14) specify $c_1 = f(p_0, p_2)$ and
  $c_2 = f(p_3, p_1)$ for $f : \mathbb{R}^2 \to \mathbb{R}$. Equation (15) (line 36) writes
  $c_2 = f(p_1, p_3)$, and line 39 states that membership in $S(f)$ is invariant under the interval
  reversal $p(x) \mapsto p(1 - x)$.
- **Counterexample and formalization (`Papers/arxiv_2309_10675/Cubic.lean`)**: Under
  $x \mapsto 1 - x$, the cubic Bernstein coefficients reverse as
  $(p_0, p_1, p_2, p_3) \mapsto (p_3, p_2, p_1, p_0)$, sending $(p_0, p_2) \mapsto (p_3, p_1)$.
  When $S(f)$ is defined with $c_2 = f(p_1, p_3)$ (`cubicParamSetEq13`), asymmetric choices of $f$
  fail interval-reversal invariance: for instance, setting $f(1, 3) = -6$ and $f = 0$ elsewhere on
  $p(x) = (1 - x)(1 - 4x)^2 + x^3$ (`bernsteinCoeff = (1, -2, 3, 1)`) yields
  $p \in \widetilde{S}(f)$ while $p(1 - x) \notin \widetilde{S}(f)$
  (`exists_not_flip_invariant_cubicParamSetEq13`). Defining $S(f)$ with $c_2 = f(p_3, p_1)$
  (`cubicParamSet`) makes $x \mapsto 1 - x$ invariance hold for every $f: \mathbb{R}^2 \to
  \mathbb{R}$ (`comp_one_sub_X_mem_cubicParamSet_iff`). Because $f^*(z_1, z_2) =
  -2\sqrt{3 (z_1)_+ (z_2)_+}$ is symmetric, both conventions agree at $f^*$ and $0$, and
  Proposition 1 holds under both definitions (`cubicParamSet_not_subset_of_ne`,
  `eq_cubicStarFn_or_eq_of_cubicParamSet_subset`, `cubicParamSetEq13_not_subset_of_ne`,
  `eq_cubicStarFn_or_eq_of_cubicParamSetEq13_subset`).

---

### 2. Bernstein Expansion Coefficient in Example 3 (`sections/cubic-exact.tex`, lines 61–63)

- **Compiled source**: Example 3 (lines 61–63) writes
  $$s = (1 - x)^3 - 6 x (1 - x)^2 + 3 x^2 (1 - x) = (1 - x)(1 - 4 x)^2$$
  and states that the discriminant of $s$ vanishes and $s$ is nonnegative on $[0, 1]$.
- **Counterexample and formalization (`Papers/arxiv_2309_10675/CubicExact.lean`)**: The printed
  polynomial $s_{\mathrm{printed}}(x) = (1 - x)^3 - 6 x (1 - x)^2 + 3 x^2 (1 - x)$
  (`exampleSPrinted`) has degree-3 Bernstein coefficients $(1, -2, 1, 0)$, evaluates to
  $s_{\mathrm{printed}}(1 / 2) = -1 / 4 < 0$, and has nonzero cubic discriminant
  $D(s_{\mathrm{printed}}) = 216 \neq 0$ (`exampleSPrinted_counterexample`). Because
  $b_{3, 2}(x) = 3 x^2 (1 - x)$, the point $s$ plotted at $(p_1, p_2) = (-2, 3)$ on the slice
  $p_0 = 1, p_3 = 0$ in Figure 4b (`tikz-plots/nb_d2.tex`, line 49) corresponds to
  $$s(x) = b_{3,0}(x) - 2 b_{3,1}(x) + 3 b_{3,2}(x) = (1 - x)^3 - 6 x (1 - x)^2 + 9 x^2 (1 - x) =
  (1 - x)(1 - 4 x)^2$$
  (`exampleS`), which has negative Bernstein coefficient $p_1 = -2$, zero discriminant, and is
  nonnegative on $[0, 1]$ (`exampleS_properties`).

---

### 3. Degree Lower Bound $d \ge 3$ in Lemmas 3 and 4 (`sections/higher_degree.tex`, lines 11–18; `sections/matrix_positivity.tex`, lines 19–26)

- **Compiled source**: Lemma 3 and Lemma 4 state sufficient conditions for membership in
  $\mathcal{P}_d$ and $\mathcal{P}_d^n$ indexed over $1 \le i \le d - 1$ with $c_0 = c_d = 0$ (and
  $C_0 = C_d = 0$), without restricting to $d \ge 3$. (In addition, equation (24) in the
  proof of Lemma 3 writes upper summation limit $k$ for $d$.)
- **Counterexamples and formalization (`Papers/arxiv_2309_10675/HigherDegree.lean`, `Papers/arxiv_2309_10675/MatrixPositivity.lean`)**:
  - For $d \in \{0, 1\}$, the index range $1 \le i \le d - 1$ is empty, so $p(x) = -1$ (and
    $P(x) = -\mathbf{1}_n$ for nonempty finite $n$, the all-$(-1)$ matrix) satisfies the
    hypothesis vacuously while failing positivity on $[0, 1]$ (`exists_counterexample_lemma3_deg_zero`,
    `exists_counterexample_lemma3_deg_one`, `exists_counterexample_lemma4_deg_zero`,
    `exists_counterexample_lemma4_deg_one`).
  - For $d = 2$, only $i = 1$ appears in $1 \le i \le d - 1$, leaving the middle Bernstein
    coefficient $p_1$ (respectively $P_1$) unconstrained; in particular,
    $p(x) = (1 - x)^2 - 20 x (1 - x) + x^2$ (`bernsteinCoeff = (1, -10, 1)`, and
    $P_0 = P_2 = \mathbf{1}_n, P_1 = -10\,\mathbf{1}_n$ for matrices) with $c_1 = 0$ (resp. $C = 0$)
    satisfies $(p_0, p_2; 0) = (1, 1; 0) \in \mathcal{Q}$ while $p(1 / 2) = -9 / 2 < 0$
    (`exists_counterexample_lemma3_deg_two`, `exists_counterexample_lemma4_deg_two`).
  - With the hypothesis $3 \le d$, both Lemma 3 (`mem_polyP_of_exists_rotatedSOC`) and Lemma 4
    (`mem_matrixP_of_fromBlocks_posSemidef`) hold in full generality. Moreover, Theorem 3
    ($\mathcal{NB}_d \subseteq \mathcal{GB}_d \subseteq \mathcal{P}_d$) still holds unconditionally
    for all $d \in \mathbb{N}$ including $d \in \{0, 1, 2\}$ (`polyNB_subset_polyGB`,
    `polyGB_subset_polyP`).

---

### 4. Indefinite Non-Commuting Coefficients in Theorem 4 (`sections/matrix_positivity.tex`, lines 76–92)

- **Compiled source**: Definition 14 (lines 70–73) defines $\mathcal{GB}_d^n$
  by the Loewner inequalities
  $$P_i \succeq -\sqrt{\frac{2 w_{i-1} w_{i+1}}{m_i}} \left((P_{i-1})_+ \# (P_{i+1})_+\right)$$
  for $0 \le i \le d$, and Theorem 4 (lines 76–77)
  states $\mathcal{NB}_d^n \subset \mathcal{GB}_d^n \subset \mathcal{P}_d^n$. In the proof (line
  81), when $P_{i-1}$ or $P_{i+1}$ is indefinite, the off-diagonal block $C_i$ in equation (28) is treated
  as zero, and at `.tex` line 83 the diagonal blocks $(P_{i-1})_+$ and $(P_{i+1})_+$ from
  Fact 1 are replaced by $P_{i-1}$ and $P_{i+1}$.
- **Counterexample (`Papers/arxiv_2309_10675/MatrixPositivity.lean`)**: For $n \ge 2$, an
  indefinite real symmetric matrix has nonzero positive-semidefinite projection $(P_k)_+ \neq 0$,
  and in the non-lattice Loewner order the inequalities $P_k \succeq 2 C_k$ and $0 \succeq 2 C_k$
  do not imply $P_k - (P_k)_+ \succeq 2 C_k$ when $P_k$ and $C_k$ do not commute. Explicitly, for
  $d = 3$ and $n = 2$ (`Fin 2`), let $J = \frac{1}{2}\begin{pmatrix} 1 & 1 \\ 1 & 1 \end{pmatrix}$,
  $K = \frac{1}{2}\begin{pmatrix} 1 & -1 \\ -1 & 1 \end{pmatrix}$, and define $P(x) = \sum_{i=0}^3
  b_{3,i}(x) P_i$ with rational symmetric coefficients
  $$P_0 = \frac{3}{16} I_2, \quad P_1 = 108 J - \frac{49}{100} K, \quad
  P_2 = \begin{pmatrix} 4 & 0 \\ 0 & -\frac{23}{10} \end{pmatrix}, \quad P_3 = I_2.$$
  Then $(P_1)_+ = 108 J$ and $(P_2)_+ = \mathrm{diag}(4, 0)$, so the lower bounds in Definition 14
  evaluate to $-\frac{2}{\sqrt{3}} (P_0 \# (P_2)_+) = \mathrm{diag}(-1, 0) \preceq P_1$ and
  $-\frac{2}{\sqrt{3}} ((P_1)_+ \# P_3) = -12 J \preceq P_2$, hence $P \in \mathcal{GB}_3^2$; yet
  at $x = \frac{1}{5} \in [0, 1]$, $\det P(1 / 5) = -\frac{386893}{1953125} < 0$, so
  $P(1 / 5) \not\succeq 0$ and $P \notin \mathcal{P}_3^2$
  (`exists_mem_matrixGB_not_mem_matrixP`).
- **Formalized valid cases and adjusted formulations (`Papers/arxiv_2309_10675/MatrixPositivity.lean`)**:
  1. The first inclusion $\mathcal{NB}_d^n \subseteq \mathcal{GB}_d^n$ holds unconditionally for all
     $d \in \mathbb{N}$ and all finite index types $n$ (`matrixNB_subset_matrixGB`).
  2. The second inclusion $\mathcal{GB}_d^n \subseteq \mathcal{P}_d^n$ holds unconditionally when
     $\mathrm{card}(n) \le 1$ (`matrixGB_subset_matrixP_of_subsingleton`, recovering scalar Theorem
     3) and for all $n$ when $d \le 2$ (`matrixGB_subset_matrixP_of_le_two`).
  3. For arbitrary $d$ and $n$, $P \in \mathcal{GB}_d^n$ implies $P \in \mathcal{P}_d^n$ whenever
     each coefficient matrix $P_i$ is positive or negative semidefinite
     (`mem_matrixP_of_mem_matrixGB_of_semidef`).
  4. Strengthening the coefficient condition in Definition 14 to bound the negative part
     $$P_i - (P_i)_+ \succeq -\sqrt{\frac{2 w_{i-1} w_{i+1}}{m_i}}
     \left((P_{i-1})_+ \# (P_{i+1})_+\right)$$
     (`matrixGBRepaired`) coincides identically with $\mathcal{GB}_d^1$ for $1 \times 1$ matrices
     (`matrixGBRepaired_fin_one_eq`), strictly contains $\mathcal{NB}_3^2$ on indefinite matrices
     (`matrixNB_ssubset_matrixGBRepaired_fin_two`), and satisfies
     $\mathcal{NB}_d^n \subseteq \widetilde{\mathcal{GB}}_d^n \subseteq \mathcal{P}_d^n$
     unconditionally for all $d \in \mathbb{N}$ and all finite $n$
     (`matrixNB_subset_matrixGBRepaired`, `matrixGBRepaired_subset_matrixP`).

## Source & Attribution

- **Title**: *Improved Nonnegativity Testing in the Bernstein Basis via Geometric Means*
- **Author(s)**: Mitchell Tong Harris, Pablo A. Parrilo
- **Copyright**: Copyright © 2023 Mitchell Tong Harris, Pablo A. Parrilo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.10675 (`arXiv:2309.10675v1`, submitted 2023-09-19); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint (`arXiv:2309.10675v1`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All proofs in `Papers.arxiv_2309_10675` depend only on standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with no external axiom declarations or conditional conjecture
hypotheses:

- **Section 1, Section 2 & Appendix A (`Preliminaries.lean`, `MatrixProjection.lean`, `Cubic.lean`)**:
  rotated second-order cone $\mathcal{Q} \subset \mathbb{R}^3$ (pulled back from
  `ProperCone.rotatedSecondOrderCone ℝ`), closedness, convexity, $2 \times 2$ positive-semidefinite
  characterization, and self-duality $\mathcal{Q}^* = \mathcal{Q}$; Bernstein basis and linear
  coordinate functionals on $\mathbb{R}_d[x]$ (`Polynomial.degreeLE ℝ d`); consecutive Bernstein
  identity $2 m_i b_{i-1}(x) b_{i+1}(x) = b_i(x)^2$ and boundary membership in $\mathcal{Q}$
  (Lemma 1); interval bisection, cubic De Casteljau subdivision matrices, and spectral
  characterizations of the Frobenius positive-semidefinite projection $X_+$ and matrix square root
  $X^{1/2}$ (Appendix A).
- **Section 3 & Appendices C–D (`Cubic.lean`, `CubicExact.lean`)**: single-square cubic
  Markov–Lukács theorem $p(x) = x s_1(x)^2 + (1 - x) s_2(x)^2$, cubic SOCP and $2 \times 2$
  Gram-matrix characterizations of $\mathcal{P}$ (Lemma 2), geometric Bernstein set $\mathcal{GB}$,
  strict inclusions $\mathcal{NB} \subsetneq \mathcal{GB} \subsetneq \mathcal{P}$ (Theorem 1),
  non-convexity of $\mathcal{GB}$, maximality of $f^*$ in the parameterized family $S(f)$
  (Proposition 1 and Appendix C), Vandermonde and Bernstein formulas for the cubic discriminant
  (Definition 7 and Example 1), topological interiors and exact quantifier-eliminated strict
  positivity $\mathcal{P}^\circ = \mathcal{D}^> \cup \mathcal{NB}^\circ$ (Theorem 2 and Appendix
  D), boundary examples (Examples 2 and 3), and Minkowski sum exactness
  $S + T = \mathcal{GB} + \mathcal{GB} = \mathcal{P}$ (Proposition 2).
- **Section 4 & Appendix B (`HigherDegree.lean`)**: arbitrary-degree cones $\mathcal{P}_d,
  \mathcal{NB}_d, \mathcal{GB}_d$ (with cubic specializations $\mathcal{P}_3 = \mathcal{P},
  \mathcal{NB}_3 = \mathcal{NB}, \mathcal{GB}_3 = \mathcal{GB}$), rotated-SOC sufficient
  condition for $d \ge 3$ (Lemma 3), quartic SOCP incompleteness example $(2 x - 1)^4$ (Example 4),
  inclusion chain $\mathcal{NB}_d \subseteq \mathcal{GB}_d \subseteq \mathcal{P}_d$ for all
  $d \in \mathbb{N}$ (Theorem 3), and odd-degree tridiagonal Markov–Lukács Gram-matrix
  decomposition and block-interlacing positivity (Appendix B).
- **Section 5 (`MatrixGeometricMean.lean`, `MatrixPositivity.lean`)**: continuous extension of the
  matrix geometric mean $A \# B$ to singular positive-semidefinite matrices $A, B \succeq 0$
  (Definition 13), Lawson–Lim Loewner-greatest $2 \times 2$ block characterization (Fact 1),
  symmetric polynomial matrices `Matrix n n ℝ[X]`, $1 \times 1$ specialization equivalences
  $\mathcal{P}_d^1 \leftrightarrow \mathcal{P}_d, \mathcal{NB}_d^1 \leftrightarrow
  \mathcal{NB}_d, \mathcal{GB}_d^1 \leftrightarrow \mathcal{GB}_d$, Hadamard–Schur block
  positivity certificate for $d \ge 3$ (Lemma 4), unconditional inclusion $\mathcal{NB}_d^n
  \subseteq \mathcal{GB}_d^n$, and an explicit rational $2 \times 2$ cubic counterexample together
  with valid special cases ($n \le 1$, $d \le 2$) and sharp general repairs
  (`mem_matrixP_of_mem_matrixGB_of_semidef` and `matrixGBRepaired`) for Theorem 4.
- **Section 6 (`HigherDegree.lean`, `MatrixPositivity.lean`)**: formalizes the mathematical
  constructions underlying the numerical experiments — recursive binary subdivision soundness,
  monotonicity of subdivision depth with respect to the termination cone ($\mathcal{NB}_d \subseteq
  \mathcal{GB}_d$), single-step certification of $(x - 1 / 2)^2$, matrix polynomial subdivision
  (equation (28)), and positive-semidefinite congruence invariance $T^\top \mathrm{diag}(\rho_i(x))
  T \in \mathcal{P}_d^n$ (equation (29)). Empirical Monte Carlo sampling statistics and benchmark
  plots (Figures 5–8) are outside formal theorem scope.

Statement discrepancies and formalization notes (with compiling counterexamples and repaired
theorems) are documented in `## Formalization Notes`.

## Module Structure

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2309_10675/` | Top-level umbrella re-exporting all paper modules |
| `Papers/arxiv_2309_10675/Preliminaries.lean` | Section 2: $\mathcal{Q}$ (via `ProperCone.rotatedSecondOrderCone`), Bernstein basis, Lemma 1, `bernsteinW`, De Casteljau subdivision |
| `Papers/arxiv_2309_10675/MatrixProjection.lean` | Appendix A: spectral/Frobenius characterizations of PSD projection $X_+$ and matrix square root $X^{1/2}$ |
| `Papers/arxiv_2309_10675/MatrixGeometricMean.lean` | Section 5 (Def. 13, Fact 1): PSD matrix geometric mean $A \# B$ and Lawson–Lim extremal characterization |
| `Papers/arxiv_2309_10675/Cubic.lean` | Sections 1, 3, 3.1, 3.2 & Appendix C: $\mathcal{P}, \mathcal{NB}, \mathcal{GB}$, Lemma 2, Theorem 1, Proposition 1 |
| `Papers/arxiv_2309_10675/CubicExact.lean` | Sections 3.3, 3.4 & Appendix D: cubic discriminant, Theorem 2, Examples 1–3, Proposition 2 ($\mathcal{GB} + \mathcal{GB} = \mathcal{P}$) |
| `Papers/arxiv_2309_10675/HigherDegree.lean` | Section 4, Appendix B & Section 6.1: $\mathcal{P}_d, \mathcal{NB}_d, \mathcal{GB}_d$, Lemma 3, Example 4, Theorem 3, tridiagonal Gram SOS, subdivision |
| `Papers/arxiv_2309_10675/MatrixPositivity.lean` | Section 5 & Section 6.2: $\mathcal{P}_d^n, \mathcal{NB}_d^n, \mathcal{GB}_d^n$, $1 \times 1$ bridges, Lemma 4, Theorem 4 counterexample & repairs, matrix subdivision |
