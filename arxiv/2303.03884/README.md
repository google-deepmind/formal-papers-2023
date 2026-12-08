# Quadratic Stochastic Operators of Bisexual Populations (`arXiv:2303.03884`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical statement discrepancies encountered in the compiled LaTeX source (`main.tex`, `arXiv:2303.03884`) of Z. S. Boxonov, *On dynamical systems of quadratic stochastic operators constructed for bisexual populations*, together with their repaired formal statements and compiling counterexample witnesses in `Papers.arxiv_2303_03884`.

### 1. Domain and Converse of Theorem 1 (Section 2, Eq. (2.2) and Theorem 1, lines 228–263)

- **Source statement**: Eq. (2.2) defines $V_\mu$ on the single simplex $S(\Lambda, \Phi)$ by summing over $(\sigma_1^f, \sigma_2^m) \in F \times M$, and Theorem 1 states that $V_\mu$ is the identity operator if and only if the graph $G$ is connected.
- **Note**:
  1. *Total probability mass on $S(\Lambda, \Phi)$*: Because $\sum_{\sigma \in F} p^f_{\sigma_1^f \sigma_2^m, \sigma} = 1$ and $\sum_{\sigma \in M} p^m_{\sigma_1^f \sigma_2^m, \sigma} = 1$ separately on $F$ and $M$, the literal sum over all $\sigma \in \Omega = F \sqcup M$ equals $2 \left(\sum_{\sigma_1^f \in F} \lambda(\sigma_1^f)\right) \left(\sum_{\sigma_2^m \in M} \lambda(\sigma_2^m)\right) \le \frac{1}{2} < 1$, so $V_\mu$ does not map $S(\Lambda, \Phi)$ into itself and cannot equal the identity operator on $S(\Lambda, \Phi)$. Viewing $V_\mu$ on the product of female and male simplices $S(F) \times S(M)$ (`gibbsQSOBP`) restores probability conservation and validates the paper's proof when $G$ is connected (`gibbsQSOBP_eq_id_of_preconnected`).
  2. *Converse direction for a fixed partition $(F, M)$*: Even on $S(F) \times S(M)$, $V_\mu = \mathrm{id}$ holds if and only if every pair $(\sigma_1^f, \sigma_2^m) \in F \times M$ disagrees on at most one connected component of $G$ (`gibbsQSOBP_eq_id_iff`). For the disconnected two-vertex edgeless graph $G$ with $\Phi = \{1, 2\}$ and parity partition $F = \{(1, 1), (2, 2)\}$, $M = \{(1, 2), (2, 1)\}$, every pair $(\sigma_1^f, \sigma_2^m) \in F \times M$ differs at exactly one vertex, so $V_\mu = \mathrm{id}$ despite $G$ being disconnected.
- **Lean formalization (`Papers/arxiv-2303.03884/GibbsGraph.lean`)**:
  - `sum_singleSimplexGibbsMap_le_half` and `exists_connected_singleSimplexGibbsMap_sum_ne_one` (mass bound $\le 1/2$ and witness on $K_2$).
  - `gibbsQSOBP_eq_id_of_preconnected`, `gibbsQSOBP_eq_id_iff`, `connected_iff_forall_gibbsQSOBP_eq_id` (universal equivalence across all nontrivial partitions $(F, M)$ when $\Lambda \neq \emptyset$ and $|\Phi| \ge 2$), and `exists_disconnected_gibbsQSOBP_eq_id` (two-vertex parity counterexample).

### 2. Recombination Sets and Heredity Coefficients at $(\sigma_1, \sigma_4)$ (Section 3, Eqs. (3.1) and (3.2), lines 272–308)

- **Source statement**: For the two-vertex edgeless graph $G$ with $\Phi = \{1, 2\}$, female cells $\sigma_1 = (1, 1), \sigma_2 = (1, 2)$, and male cells $\sigma_3 = (2, 1), \sigma_4 = (2, 2)$, Eqs. (3.1) and (3.2) list $\Omega^f(G, \sigma_i^f, \sigma_j^m) = \{\sigma_1^f, \sigma_2^f\}$ and $\Omega^m(G, \sigma_i^f, \sigma_j^m) = \{\sigma_3^m, \sigma_4^m\}$ only for $(i, j) = (2, 3)$, and singletons $\{\sigma_i^f\}$, $\{\sigma_j^m\}$ with heredity weights $1$ otherwise (in particular at $(i, j) = (1, 4)$).
- **Note**: Because $G$ has no edges, its connected components are the two singletons $\{1\}$ and $\{2\}$. The pair $(\sigma_1, \sigma_4) = ((1, 1), (2, 2))$ disagrees on both components, so $\Omega^f(G, \sigma_1, \sigma_4) = \{\sigma_1, \sigma_2\}$ and $\Omega^m(G, \sigma_1, \sigma_4) = \{\sigma_3, \sigma_4\}$ each have cardinality $2$, yielding Gibbs heredity weights $(a, 1 - a)$ and $(b, 1 - b)$ at $(i, j) = (1, 4)$ rather than $(1, 0)$ and $(0, 1)$. Every subsequent result in Section 3 (Eq. (3.3)–Theorem 3) holds verbatim for the explicit quadratic operator `sec3V` defined directly from the tensor in Eq. (3.2).
- **Lean formalization (`Papers/arxiv-2303.03884/SquareSimplexGraph.lean`)**:
  - `erratum2_recombCells_sec3Cell1_sec3Cell4`, `erratum2_gibbsCoeff_sec3Cell1_sec3Cell4`, and `erratum2_gibbsQSOBP_ne_sec3V`.

### 3. Slice Parameters in Lemma 2 Part (1) (Section 4, Lemma 2, lines 545–555)

- **Source statement**: Lemma 2 states that for any fixed $a_0, c_0 \in (0, 1)$, (1) for any $z \in S^3 \times S^3$, $z' = V(z) \in I_{a_0 c_0}$ (i.e., $V(S^3 \times S^3) \subset I_{a_0 c_0}$), and (2) $V(I_{a_0 c_0}) \subset I_{a_0 c_0}$.
- **Note**: As shown in the proof on line 554, $V$ preserves the pairwise coordinate sums $x'_1 + x'_2 = x_1 + x_2$, $x'_3 + x'_4 = x_3 + x_4$, $y'_1 + y'_2 = y_1 + y_2$, and $y'_3 + y'_4 = y_3 + y_4$. Consequently, $V(z)$ belongs to the slice $I_{x_1 + x_2,\, y_1 + y_2}$ determined by $z$'s own initial sums, rather than $I_{a_0 c_0}$ for an independently fixed pair $(a_0, c_0)$. Part (2), forward invariance of $I_{a_0 c_0}$, holds unconditionally.
- **Lean formalization (`Papers/arxiv-2303.03884/CubeSimplexGraph.lean`)**:
  - `sec4V_mem_sec4InvSlice_self` (repaired part (1)), `mapsTo_sec4V_sec4InvSlice` (part (2)), and `erratum3_sec4V_notMem_invSlice` (witness showing $V(e_1, e_5) \notin I_{1/2, 1/2}$).

### 4. Fixed Points of $V$ on $I_{a_0 c_0}$ in Proposition 5 (Section 4.1, Proposition 5, and Section 5(c), lines 627–639 and 990)

- **Source statement**: For $a + c \neq 1$ and $b + d \neq 1$, Proposition 5 (line 632) lists two fixed points of $V$ on $I_{a_0 c_0}$: $(0, a_0, 0, 1 - a_0; 0, c_0, 0, 1 - c_0)$ and $(a_0, 0, 1 - a_0, 0; c_0, 0, 1 - c_0, 0)$ (and Section 5(c) refers to two equilibrium states). Similarly, in the second branch of line 633 ($a + c = 1, b + d \neq 1$), $x_1$ is written fixed at $a_0$ rather than varying along the curve.
- **Note**: Because $W_0 = (W_1, W_2)$ decouples on $I_{a_0 c_0}$, $\mathrm{Fix}(V) \cap I_{a_0 c_0}$ corresponds to $\mathrm{Fix}(W_1) \times \mathrm{Fix}(W_2)$. When $a + c \neq 1$ and $b + d \neq 1$, $\mathrm{Fix}(W_1) = \{(0, 0), (a_0, c_0)\}$ and $\mathrm{Fix}(W_2) = \{(0, 0), (1 - a_0, 1 - c_0)\}$, producing $2 \times 2 = 4$ isolated corner fixed points (the four limits in Theorem 6), including $(0, a_0, 1 - a_0, 0; 0, c_0, 1 - c_0, 0)$ and $(a_0, 0, 0, 1 - a_0; c_0, 0, 0, 1 - c_0)$. When $a + c = 1$ and $b + d \neq 1$, $\mathrm{Fix}(V) \cap I_{a_0 c_0}$ consists of two one-parameter curves corresponding to $(u, v) = (0, 0)$ and $(u, v) = (1 - a_0, 1 - c_0)$.
- **Lean formalization (`Papers/arxiv-2303.03884/CubeSimplexDynamics.lean`)**:
  - `fixedPoints_sec4V_inter_invSlice`, `sec4_equilibrium_dichotomy`, and `erratum4_fixedPt_sec4V_not_listed`.

### 5. Derivative Formula at $a = 1/2$ and Grouping Parentheses in Section 5(b.2) (Lines 878 and 985)

- **Source statement**:
  1. Line 878 states $T'(t_3) = \frac{1}{2}(1 - a_0 - c_0)$ for $a = 1/2$ and $t_3 = a_0 / (a_0 + c_0)$.
  2. Section 5(b.2) (line 985) states that male types 1 and 2 survive with probabilities $(1 - b)(x^{(0)} - 1)/a + y^{(0)}$ and $1 - (1 - b)(x^{(0)} - 1)/a + y^{(0)}$.
- **Note**:
  1. Evaluating $T'(x) = 2(2a - 1)x + (1 - a)(2 - c_0) - a a_0$ at $a = 1/2$ yields $(1 - 1/2)(2 - c_0) - (1/2) a_0 = (2 - a_0 - c_0) / 2 \in (0, 1)$ rather than $\frac{1}{2}(1 - a_0 - c_0)$; the attracting conclusion $|T'(t_3)| < 1$ of Proposition 8 remains unaffected.
  2. Since male probabilities sum to $1$, the survival probability of male type 2 is $1 - \big((1 - b)(x^{(0)} - 1)/a + y^{(0)}\big)$.
- **Lean formalization**:
  - `sec4TDeriv_sec4T3` and `abs_sec4TDeriv_fixedPt_lt_one` (`Papers/arxiv-2303.03884/CriticalLineDynamics.lean`).
  - `sec3_bio_survival_lt` (`Papers/arxiv-2303.03884/SquareSimplex.lean`).

### 6. Unstable-Face Exclusions in Theorem 6 and Section 5(d) (Section 4.3, lines 753–762, and Section 5(d), lines 991–995)

- **Source statement**: Theorem 6 states that for any initial point $z = (x_1^{(0)}, x_2^{(0)}, x_3^{(0)}, x_4^{(0)}; y_1^{(0)}, y_2^{(0)}, y_3^{(0)}, y_4^{(0)}) \in I_{a_0 c_0} \setminus \mathrm{Fix}(V)$ in each of the four non-critical regimes $(a + c \gtrless 1) \times (b + d \gtrless 1)$, $\lim_{n \to \infty} V^n(z)$ equals the corresponding attracting corner fixed point; Section 5(d.1)–(d.4) states the resulting asymptotic survival probabilities for the four regimes.
- **Note**: Because $W_0 = (W_1, W_2)$ decouples on $I_{a_0 c_0}$ into independent planar operators $W_1$ on $[0, a_0] \times [0, c_0]$ and $W_2$ on $[0, 1 - a_0] \times [0, 1 - c_0]$, a state $z \in I_{a_0 c_0} \setminus \mathrm{Fix}(V)$ can start with one factor at its unstable corner fixed point while the other factor is non-fixed. For instance, when $a + c < 1$ and $b + d < 1$, if $(x_1^{(0)}, y_1^{(0)}) = (a_0, c_0)$ and $(x_3^{(0)}, y_3^{(0)}) \neq (1 - a_0, 1 - c_0)$, then $z \notin \mathrm{Fix}(V)$, yet $(x_1^{(n)}, y_1^{(n)}) = (a_0, c_0)$ for all $n$, so $V^n(z)$ converges to $(a_0, 0, 0, 1 - a_0; c_0, 0, 0, 1 - c_0)$ rather than $(0, a_0, 0, 1 - a_0; 0, c_0, 0, 1 - c_0)$. Convergence to the attracting corner in all four regimes holds under the sharpened hypothesis excluding both unstable corner planes ($(x_1^{(0)}, y_1^{(0)}) \neq p_{\mathrm{unstable}}$ and $(x_3^{(0)}, y_3^{(0)}) \neq q_{\mathrm{unstable}}$).
- **Lean formalization (`Papers/arxiv-2303.03884/CubeSimplexDynamics.lean`)**:
  - `tendsto_sec4V_iterate` (Theorem 6 with explicit unstable-corner exclusions in each of the four branches).
  - `sec4_bio_survival_lt_lt`, `sec4_bio_survival_lt_gt`, `sec4_bio_survival_gt_lt`, `sec4_bio_survival_gt_gt` (Section 5(d.1)–(d.4) with the corresponding unstable-corner exclusions).

## Source & Attribution

- **Title**: *On dynamical systems of quadratic stochastic operators constructed for bisexual populations*
- **Author(s)**: Z. S. Boxonov
- **Copyright**: Copyright © 2023 Z. S. Boxonov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.03884 (`arXiv:2303.03884v1`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory formalizes all definitions, lemmas, propositions, theorems, and biological survival interpretations of Z. S. Boxonov, *On dynamical systems of quadratic stochastic operators constructed for bisexual populations* (`arXiv:2303.03884`, `main.tex`), proved completely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

All declarations live inside `namespace Papers.arxiv_2303_03884` and operate on canonical `Convexity.StdSimplex`, `SimpleGraph`, Fréchet derivative (`fderiv`), and `Matrix.charpoly` carriers.

## Module Structure

- **`Papers/arxiv_2303_03884/`**: Root umbrella module re-exporting all eight modules below.
- **`Papers/arxiv-2303.03884/GibbsGraph.lean`**: General bisexual quadratic stochastic operators (`IsBisexualCubic`, `IsBisexualQSO`, continuity and fixed-point convergence of convergent trajectories), the graph–Gibbs QSOBP construction (`recombCellsF`, `recombCellsM`, `gibbsCoeffF`, `gibbsCoeffM`, `gibbsQSOBP`), Theorem 1 (`gibbsQSOBP_eq_id_of_preconnected`, `gibbsQSOBP_eq_id_iff`, `connected_iff_forall_gibbsQSOBP_eq_id`), and Note 1 witnesses.
- **`Papers/arxiv-2303.03884/PlanarStability.lean`**: Planar Jacobian matrices (`jacobiMatrix2D`) and hyperbolic, attracting, repelling, and saddle fixed-point definitions (`IsHyperbolicFixedPt2D`, `IsAttractingFixedPt2D`, `IsRepellingFixedPt2D`, `IsSaddleFixedPt2D`; Definitions 1–2).
- **`Papers/arxiv-2303.03884/SquareSimplexGraph.lean`**: Two-vertex edgeless graph construction on $S^1 \times S^1$, heredity tensors `sec3Pf`/`sec3Pm`, positive Gibbs realization (`exists_gibbsMeasure_sec3`), explicit operator `sec3V`, and Note 2 witnesses.
- **`Papers/arxiv-2303.03884/SquareSimplex.lean`**: Planar reduction `sec3W`, homeomorphism `squareSimplexEquiv : StdSimplex ℝ (Fin 2) × StdSimplex ℝ (Fin 2) ≃ₜ ([0, 1] × [0, 1])`, fixed-point segments (`fixedPoints_sec3W_inter_unitSquare`, `fixedPoints_sec3V`), non-hyperbolic and semi-attracting classification (`semiAttracting_sec3W`), invariant lines (`mapsTo_sec3W_sec3InvLine`), trajectory convergence (`tendsto_sec3W_iterate`, `tendsto_sec3V_iterate`), and biological survival laws for $n = \nu = 2$ (`sec3_bio_survival_gt`, `sec3_bio_survival_lt`, `sec3_bio_survival_eq`).
- **`Papers/arxiv-2303.03884/QuadraticRootStability.lean`**: Schur–Cohn root localization for real monic quadratic polynomials $F(\lambda) = \lambda^2 + B\lambda + C$ (Lemma 3) and planar Jacobian trace-determinant stability bridges.
- **`Papers/arxiv-2303.03884/CubeSimplexGraph.lean`**: Three-vertex one-edge graph construction on $S^3 \times S^3$, exact recombination sets (`recombCellsF_sec4Graph_eq`, `recombCellsM_sec4Graph_eq`), heredity tensors `sec4Pf`/`sec4Pm`, positive Gibbs realization (`exists_gibbsMeasure_sec4`), explicit operator `sec4V`, invariant slices `sec4InvSlice` (Lemma 2), and Note 3 witness.
- **`Papers/arxiv-2303.03884/CubeSimplexDynamics.lean`**: Slice decoupling (`sec4W1`, `sec4W2`, `invSliceEquiv`), fixed-point classification (`fixedPoints_sec4W1_inter_rect`, `fixedPoints_sec4V_inter_invSlice`, Note 4 witness), Jacobian stability at $(0, 0)$, $(a_0, c_0)$, and the invariant curve, Lyapunov trajectory limits in the non-critical regimes (`tendsto_sec4W1_iterate_of_lt`, `tendsto_sec4W1_iterate_of_gt`, `tendsto_sec4V_iterate`), and biological survival laws for $n = \nu = 4$ (`sec4_equilibrium_dichotomy`, `sec4_bio_survival_*`).
- **`Papers/arxiv-2303.03884/CriticalLineDynamics.lean`**: Critical-line ($a + c = 1$) 1D quadratic map `sec4T` on $[0, 1]$, unit-interval invariance (`sec4T_mapsTo_unitInterval`), unique attracting fixed point (`fixedPoints_sec4T_inter_unitInterval`, `abs_sec4TDeriv_fixedPt_lt_one`), absence of higher-period points (`not_isPeriodicPt_sec4T`, `sharkovskiiLe_minimalPeriod_sec4T_one`), global trajectory convergence (`tendsto_sec4T_iterate`), and diagonal slice foliation (`sec4CritSliceMap`).

## Source Correspondence

| Source Reference (`main.tex`) | Lean Formalization |
|:--- |:--- |
| Section 1, Eqs. (1.9), (1.10) | `IsBisexualCubic`, `IsBisexualCubic.bisexualQuadraticSimplexOp`, `IsBisexualQSO` (`GibbsGraph.lean`) |
| Section 2, Eqs. (2.1), (2.2) | `recombCellsF`, `recombCellsM`, `gibbsCoeffF`, `gibbsCoeffM`, `gibbsQSOBP` (`GibbsGraph.lean`) |
| Section 2, Theorem 1 | `gibbsQSOBP_eq_id_of_preconnected`, `gibbsQSOBP_eq_id_iff`, `connected_iff_forall_gibbsQSOBP_eq_id` (`GibbsGraph.lean`) |
| Section 3, Eqs. (3.1), (3.2), (3.3), (3.6) | `sec3Graph`, `sec3Pf`, `sec3Pm`, `exists_gibbsMeasure_sec3`, `sec3V` (`SquareSimplexGraph.lean`), `sec3W`, `squareSimplexEquiv` (`SquareSimplex.lean`) |
| Section 3.1, Propositions 1, 2 | `fixedPoints_sec3W_inter_unitSquare`, `fixedPoints_sec3V` (`SquareSimplex.lean`) |
| Section 3.2, Definitions 1–2 & Proposition 3 | `IsHyperbolicFixedPt2D`, `IsAttractingFixedPt2D`, `IsRepellingFixedPt2D`, `IsSaddleFixedPt2D` (`PlanarStability.lean`), `not_isHyperbolicFixedPt2D_sec3W`, `semiAttracting_sec3W` (`SquareSimplex.lean`) |
| Section 3.3, Lemma 1, Theorems 2, 3 | `mapsTo_sec3W_sec3InvLine`, `iUnion_sec3InvLine`, `tendsto_sec3W_iterate`, `tendsto_sec3V_iterate` (`SquareSimplex.lean`) |
| Section 4, Eqs. (4.1), (4.2), (4.3), Lemma 2 | `sec4Graph`, `sec4Pf`, `sec4Pm`, `exists_gibbsMeasure_sec4`, `sec4V`, `sec4InvSlice`, `sec4V_mem_sec4InvSlice_self`, `mapsTo_sec4V_sec4InvSlice` (`CubeSimplexGraph.lean`) |
| Section 4.1, Propositions 4, 5 | `fixedPoints_sec4W1_inter_rect`, `fixedPoints_sec4W2_inter_rect`, `fixedPoints_sec4V_inter_invSlice` (`CubeSimplexDynamics.lean`) |
| Section 4.2, Lemma 3 & Proposition 6 | `schurQuad_unitDisk_iff`, `schurQuad_neg_one_simple_iff`, `schurQuad_saddle_iff`, `schurQuad_repelling_iff`, `schurQuad_complex_unitCircle_iff`, `schurQuad_double_neg_one_iff`, `schurQuad_unit_root_iff`, `schurQuad_gt_one_root_and_other` (`QuadraticRootStability.lean`), `isAttractingFixedPt2D_sec4W1_zero`, `isSaddleFixedPt2D_sec4W1_zero`, `isAttractingFixedPt2D_sec4W1_top`, `isSaddleFixedPt2D_sec4W1_top`, `not_isHyperbolicFixedPt2D_sec4W1_critCurve` (`CubeSimplexDynamics.lean`) |
| Section 4.3 ($a + c \ne 1$), Theorems 4, 5, 6 | `tendsto_sec4W1_iterate_of_lt`, `tendsto_sec4W1_iterate_of_gt`, `tendsto_sec4W2_iterate_of_lt`, `tendsto_sec4W2_iterate_of_gt`, `tendsto_sec4V_iterate` (`CubeSimplexDynamics.lean`) |
| Section 4.3 ($a + c = 1$), Lemma 4, Propositions 7–9, Theorem 7 | `sec4T`, `sec4T_mapsTo_unitInterval`, `fixedPoints_sec4T_inter_unitInterval`, `abs_sec4TDeriv_fixedPt_lt_one`, `not_isPeriodicPt_sec4T`, `tendsto_sec4T_iterate`, `tendsto_sec4CritSliceMap_of_unitSum` (`CriticalLineDynamics.lean`) |
| Section 5, Items `(a)`–`(d)` | `infinite_fixedPoints_sec3V`, `sec3_bio_survival_gt`, `sec3_bio_survival_lt`, `sec3_bio_survival_eq` (`SquareSimplex.lean`), `sec4_equilibrium_dichotomy`, `sec4_bio_survival_lt_lt`, `sec4_bio_survival_lt_gt`, `sec4_bio_survival_gt_lt`, `sec4_bio_survival_gt_gt` (`CubeSimplexDynamics.lean`) |
