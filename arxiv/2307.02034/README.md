# Bourin–Lee: Partitioned Positive Matrix Block Inequalities (`arXiv:2307.02034`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

`sorry`-free Lean 4 formalization under standard Lean axioms of:

> Jean-Christophe Bourin and Eun-Young Lee, *Diagonal and off-diagonal blocks of positive definite partitioned matrices*, `main.tex`.

## Formalization Notes

Record of statement discrepancies in Jean-Christophe Bourin and Eun-Young Lee,
*Diagonal and off-diagonal blocks of positive definite partitioned matrices*
(`main.tex`,
`arXiv:2307.02034`), together with compiling Lean 4 counterexamples in
[`Errata.lean`](Papers/arxiv_2307_02034/Errata.lean) (namespace `Papers.arxiv_2307_02034`) and sharp repaired
theorems in [`MainInequalities.lean`](Papers/arxiv_2307_02034/MainInequalities.lean),
[`GeometricMeanCorollaries.lean`](Papers/arxiv_2307_02034/GeometricMeanCorollaries.lean),
[`NormalSchurProducts.lean`](Papers/arxiv_2307_02034/NormalSchurProducts.lean), and
[`ContractionTriangle.lean`](Papers/arxiv_2307_02034/ContractionTriangle.lean).

### Item 1: Corollary 3.1 for $\diamond = -$ ($A - B$ on RHS)

1. **Source location**: `main.tex`, lines 357–362 (Corollary 3.1, `arXiv:2307.02034`).
2. **Counterexample**: The source states for $\diamond \in \{+, \circ, -\}$ that
   $$\lambda_{1+j+k}^{\downarrow 2}(|X \diamond X^*|) \le \lambda_{1+j}^{\downarrow}(A \diamond B)\,\lambda_{1+k}^{\downarrow}(A \diamond B).$$
   For $\diamond = -$ with $j = k = 0$, take $A = B = I_2$ and skew-symmetric
   $X = \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix}$ in $M_2(\mathbb{K})$.
   Then $\begin{bmatrix} A & X \\ X^* & B \end{bmatrix} \ge 0$, $A - B = 0$ has top eigenvalue $0$,
   while $|X - X^*| = 2 I_2$ gives LHS $\lambda_1^{\downarrow}(|X - X^*|)^2 = 4 \not\le 0$.
   (The discrepancy arises because Corollary 2.2 has $A + B$ rather than $A - B$ on the right-hand side.)
3. **Lean 4 counterexample and formalization**: `Papers.arxiv_2307_02034.not_corShur2_minus` in [`Errata.lean`](Papers/arxiv_2307_02034/Errata.lean).
4. **Sharp amended theorem**: `Papers.arxiv_2307_02034.PosSemidef.eigenvalues₀Ext_abs_sub_conjTranspose_sq_le` in
   [`GeometricMeanCorollaries.lean`](Papers/arxiv_2307_02034/GeometricMeanCorollaries.lean), proving
   $$\lambda_{1+j+k}^{\downarrow 2}(|X - X^*|) \le \lambda_{1+j}^{\downarrow}(A + B)\,\lambda_{1+k}^{\downarrow}(A + B).$$

### Item 2: Proposition 3.8 verbatim left-hand side $|X| \oplus |X|$

1. **Source location**: `main.tex`, lines 470–475 (Proposition 3.8, `arXiv:2307.02034`).
2. **Counterexample**: The source states $|X| \oplus |X| \le (A \oplus B) \# U(A \oplus B)U^*$ for
   some unitary $U \in \mathbb{M}_{2n}$. Take $A = E_{00}$, $X = E_{01}$, $B = E_{11}$ in $M_2(\mathbb{K})$
   (so $\begin{bmatrix} A & X \\ X^* & B \end{bmatrix} \ge 0$). Then $|X| = E_{11}$, so the $(1, 1)$
   diagonal entry of the first block of $|X| \oplus |X|$ is $1$, whereas $D = A \oplus B$ vanishes on
   vector $e_1$ of the first block. Because $\begin{bmatrix} D & G \\ G & U D U^* \end{bmatrix} \ge 0$
   with $G = D \# (U D U^*)$, quadratic testing on $(t e_1, e_1)$ forces $\langle e_1, G e_1 \rangle = 0$,
   contradicting $1 \le \langle e_1, G e_1 \rangle$. (As line 478 proves, the direct sum on the left
   is $|X^*| \oplus |X|$, which equals $W(|X| \oplus |X|)W^*$ for a unitary $W$, not $|X| \oplus |X|$
   without unitary congruence.)
3. **Lean 4 counterexample and formalization**: `Papers.arxiv_2307_02034.not_prop0_verbatim` in [`Errata.lean`](Papers/arxiv_2307_02034/Errata.lean).
4. **Sharp amended theorems**: both valid forms in [`GeometricMeanCorollaries.lean`](Papers/arxiv_2307_02034/GeometricMeanCorollaries.lean):
   - `Papers.arxiv_2307_02034.PosSemidef.fromBlocks_abs_conjTranspose_abs_le_posSemidefGeometricMean` ($|X^*| \oplus |X| \le (A \oplus B) \# U(A \oplus B)U^*$),
   - `Papers.arxiv_2307_02034.PosSemidef.exists_unitary_conj_fromBlocks_abs_le_posSemidefGeometricMean` ($W(|X| \oplus |X|)W^* \le (A \oplus B) \# U(A \oplus B)U^*$).

### Item 3: Corollary 2.2 real-entries remark (line 334) and real-symmetry requirement

1. **Source location**: `main.tex`, lines 309–335 (Corollary 2.2, especially line 334, `arXiv:2307.02034`).
2. **Counterexamples**:
   - **(3a) Polar factor in line 334**: The proof remarks that if $X$ has only real entries, then so
     has $V_-$ defined by $i X - i X^* = V_- |X - X^*|$. For $A = B = I_2$ and real skew-symmetric
     $X = \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix}$, $|iX - iX^*| = 2I_2$, forcing
     $V_- = \begin{pmatrix} 0 & i \\ -i & 0 \end{pmatrix}$, which has purely imaginary off-diagonal entries.
   - **(3b) Real symmetry in $4 \times 4$**: Over $\mathbb{R}$, no real symmetry matrix
     $V \in M_4(\mathbb{R})$ ($V = V^{\mathsf{T}}$, $V^2 = I_4$) satisfies the bound in general. Taking
     $M = \mathrm{diag}(1, 2, 5, 7)$, $T = M^2$, skew-orthogonal $K = \frac{1}{3} K_0$, and $X = MKM$,
     we have $\begin{bmatrix} T & X \\ X^{\mathsf{T}} & T \end{bmatrix} \ge 0$, yet determinant
     rigidity ($\det P = \det T$ for $2P = |X - X^{\mathsf{T}}|$) forces any real symmetry $V$
     satisfying $2P \le 2T \# V(2T)V$ to satisfy $W^{\mathsf{T}} V = D$ diagonal with $D^2 = I_4$ and
     $D W + W D = 0$ for an explicit skew-orthogonal matrix $W$ whose $0, 1, 2$ entries are all
     nonzero, forcing $D_{00} = 0$, contradicting $D_{00}^2 = 1$.
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2307_02034.not_corminus_real_entries_polar_factor` in [`Errata.lean`](Papers/arxiv_2307_02034/Errata.lean).
   - `Papers.arxiv_2307_02034.not_corminus_real_isSymmetry` (using `eq_of_posDef_le_det_eq`) in [`Errata.lean`](Papers/arxiv_2307_02034/Errata.lean).
4. **Sharp amended theorems**: in [`MainInequalities.lean`](Papers/arxiv_2307_02034/MainInequalities.lean) (and
   corresponding Corollary 2.3 statements):
   - Over $\mathbb{C}$ (where a complex symmetry $V_- = V_-^* = V_-^{-1}$ exists):
     `Papers.arxiv_2307_02034.PosSemidef.fromBlocks_abs_sub_conjTranspose_le_complex`.
   - Over general `[RCLike 𝕜]` (covering both $\mathbb{R}$ and $\mathbb{C}$, with unitary
     $V_- \in \mathrm{U}(n, \mathbb{K})$ via the real congruence
     $\begin{bmatrix} 0 & -I \\ I & 0 \end{bmatrix}$):
     `Papers.arxiv_2307_02034.PosSemidef.fromBlocks_abs_sub_conjTranspose_le`.

### Item 4: Standing $n \ge 2$ hypothesis for $1/4$ optimality

1. **Source location**: `main.tex`, lines 191–205 (Theorem 2.1), 309–319 (Corollary 2.2), 530–545 (Propositions 4.1 and 4.2), and 568–573 (Corollary 4.3) (`arXiv:2307.02034`). (By contrast, Corollary 2.3 makes no $1/4$ optimality claim, and Corollary 4.4 explicitly assumes $n \ge 3$ when stating even-$k$ sharpness of $k/4$.)
2. **Counterexample**: When $\mathrm{card}(n) \le 1$, every $n \times n$ matrix over `[RCLike 𝕜]` is a
   scalar multiple of the identity, so $1/4$ is never optimal: the constant $0 < 1/4$ already
   satisfies all of these inequalities. (Note: Abstract line 67 explicitly writes $n \ge 2$,
   whereas the body statements of Theorem 2.1, Corollary 2.2, Propositions 4.1–4.2, and
   Corollary 4.3 treat $n \ge 2$ tacitly.) For completeness, [`Errata.lean`](Papers/arxiv_2307_02034/Errata.lean) also
   records the degenerate $\mathrm{card}(n) \le 1$ behavior for Corollary 2.3 and Corollary 4.4
   (where constant $0$ suffices), without implying any omitted dimension hypothesis in those two
   corollaries.
3. **Lean 4 counterexample and formalization**: `mainThm_zero_const_of_card_le_one`,
   `corminus_zero_const_of_card_le_one`, `corschurnormal_zero_const_of_card_le_one`,
   `corschurnormal2_zero_const_of_card_le_one`, and
   `abs_le_zero_const_of_neg_le_and_le_of_card_le_one` in [`Errata.lean`](Papers/arxiv_2307_02034/Errata.lean) (together
   with the degenerate $\mathrm{card}(n) \le 1$ observations `cormean_zero_const_of_card_le_one`
   and `cortriangle_zero_const_of_card_le_one`).
4. **Sharp amended theorems**: All $1/4$ optimality theorems explicitly require
   `2 ≤ Fintype.card n` (`not_fromBlocks_abs_add_conjTranspose_le_of_lt_quarter`,
   `not_fromBlocks_abs_hadamard_conjTranspose_le_of_lt_quarter`,
   `not_fromBlocks_abs_sub_conjTranspose_le_of_lt_quarter` in [`MainInequalities.lean`](Papers/arxiv_2307_02034/MainInequalities.lean);
   `not_abs_hadamard_le_of_isStarNormal_of_lt_quarter`,
   `not_half_abs_hadamard_add_conjTranspose_le_of_isStarNormal_of_lt_quarter`,
   `not_abs_le_add_quarter_of_lt_quarter` in [`NormalSchurProducts.lean`](Papers/arxiv_2307_02034/NormalSchurProducts.lean)).
   Matching Corollary 4.4, even-$k$ optimality in `not_abs_sum_fin_le_of_even_lt_div_four`
   ([`ContractionTriangle.lean`](Papers/arxiv_2307_02034/ContractionTriangle.lean)) explicitly assumes `3 ≤ Fintype.card n`
   and `1 < k`.

### Minor Proof-Prose Notes (Statements Unaffected)

- **Line 245**: The proof of Theorem 2.1 invokes (2.2) ($X \# Y \le s^{-1} X + (s / 4) Y$)
  "with $s = 1/4$", which would yield $4 X + \frac{1}{16} Y$; the intended parameter is $s = 1$,
  yielding $X + \frac{1}{4} Y$.
- **Line 334**: Discussed under Item 3 above.

## Source & Attribution

- **Title**: *Diagonal and off-diagonal blocks of positive definite partitioned matrices*
- **Author(s)**: Jean-Christophe Bourin, Eun-Young Lee
- **Copyright**: Copyright © 2024 Jean-Christophe Bourin, Eun-Young Lee (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.02034 (`arXiv:2307.02034v3`); DOI: https://doi.org/10.1016/j.laa.2023.12.012; Linear Algebra and its Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Open Conjectures

- **Open conjectures**: The paper's two open optimality conjectures — that $k/4$ is optimal in
  Corollary 4.4 for all odd integers $k > 1$ (line 663) and in particular $3/4$ is optimal
  for three contractions in Abstract equation (0.2) (line 72) — are formalized as `Prop` definitions
  (`OddContractionTriangleConjecture` and `ThreeContractionsOptimalConjecture`, built on
  `IsOptimalContractionTriangleConst`) in [`ContractionTriangle.lean`](Papers/arxiv_2307_02034/ContractionTriangle.lean),
  accompanied by equivalences, the proof for even $k > 1$, the $k = 1$ refutation, and the $1/2$
  lower bound for $k = 3$ under standard Lean axioms.

## Module Structure

### Reusable Matrix Analysis Prerequisites (`PaperLib/Analysis/Matrix/`)

- [`PaperLib/Analysis/Matrix/UnitaryPolar.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Matrix/UnitaryPolar.lean):
  `Matrix.IsSymmetry`, unitary polar decomposition `Matrix.exists_unitary_polar_package`,
  Hermitian symmetry polar factor, Bourin–Lee block positivity criterion, and partitioned block
  congruences.
- [`PaperLib/Analysis/Matrix/SemidefGeometricMean.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Matrix/SemidefGeometricMean.lean):
  Kubo–Ando positive semidefinite geometric mean `Matrix.posSemidefGeometricMean` via regularized
  limits, monotone/congruence/AGM API, Ando–Pusz–Woronowicz maximality
  (`Matrix.PosSemidef.isGreatest_posSemidefGeometricMean`), and polar factorization of $A \# B$.
- [`PaperLib/Analysis/Matrix/WeakLogMajorization.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Matrix/WeakLogMajorization.lean):
  `Matrix.eigenvalues₀Ext`, `Matrix.IsWeaklyLogMajorizedBy`, Tao's block inequality, Horn's
  multiplicative Weyl and prefix-product bounds, Bhatia–Davis seminorm Schwarz inequality, the
  unitarily invariant seminorm criterion for $\prec_{w\log}$, and the normalized trace limit to the
  determinant.

### Paper Modules (`Papers/arxiv_2307_02034/`, namespace `Papers.arxiv_2307_02034`)

- [`Papers/arxiv_2307_02034/`](Papers/arxiv_2307_02034/): Umbrella module re-exporting all six submodules.
- [`ClassicalBlockInequalities.lean`](Papers/arxiv_2307_02034/ClassicalBlockInequalities.lean): Section 1 classical AGM, Bhatia–Kittaneh, Bhatia–Davis, and determinantal Schwarz inequalities ((1.1)–(1.6)).
- [`MainInequalities.lean`](Papers/arxiv_2307_02034/MainInequalities.lean): Abstract (0.1), Section 2 main theorem and corollaries (Theorem 2.1, Corollary 2.2, Corollary 2.3), sharpness witnesses, and joint `Fin 2` non-vacuity witnesses.
- [`GeometricMeanCorollaries.lean`](Papers/arxiv_2307_02034/GeometricMeanCorollaries.lean): Section 3 geometric-mean corollaries, Introduction (1.7), `[BL2019, Cor. 3.2]`, `diagSorted₀` API, repaired Proposition 3.8, Audeh–Kittaneh extensions, and joint `Fin 2` non-vacuity witness.
- [`NormalSchurProducts.lean`](Papers/arxiv_2307_02034/NormalSchurProducts.lean): Section 4 normal Schur products (Propositions 4.1–4.2), rank-one projection ratio divergence, and Corollary 4.3 ((1.8)).
- [`ContractionTriangle.lean`](Papers/arxiv_2307_02034/ContractionTriangle.lean): Section 4 contraction triangle inequalities (Corollary 4.4, (0.2), (4.3)), odd-`k` conjecture, and joint `Fin 3` non-vacuity witness.
- [`Errata.lean`](Papers/arxiv_2307_02034/Errata.lean) & `## Formalization Notes`: Compiling disproofs and formalization notes for statement discrepancies 1–4.

## Source Correspondence Table

All paper declarations below live in namespace `Papers.arxiv_2307_02034`.

| Source item (`main.tex`) | Lean declaration(s) | File |
|:--- |:--- |:--- |
| Abstract (0.1) (ll. 64–66) | `PosSemidef.fromBlocks_abs_add_conjTranspose_le_unitary` | [`MainInequalities.lean`](Papers/arxiv_2307_02034/MainInequalities.lean) |
| Abstract (0.2) (ll. 69–71) | `abs_add_add_le_three_quarters_add_sum_abs` | [`ContractionTriangle.lean`](Papers/arxiv_2307_02034/ContractionTriangle.lean) |
| Abstract line 72 ($3/4$ optimality conj.) | `ThreeContractionsOptimalConjecture`, `threeContractionsOptimalConjecture_iff_triple` | [`ContractionTriangle.lean`](Papers/arxiv_2307_02034/ContractionTriangle.lean) |
| Tao's inequality (1.1) (ll. 90–93) | `PosSemidef.tao_two_mul_eigenvalues₀_abs_le`, `PosSemidef.tao_two_mul_eigenvalues₀Ext_abs_le` | [`ClassicalBlockInequalities.lean`](Papers/arxiv_2307_02034/ClassicalBlockInequalities.lean) |
| Bhatia–Kittaneh (1.2) (ll. 95–97) | `exists_unitary_le_conj_of_eigenvalues₀_le`, `bhatiaKittaneh_abs_mul_le` | [`ClassicalBlockInequalities.lean`](Papers/arxiv_2307_02034/ClassicalBlockInequalities.lean) |
| Gram AGM (1.3) & `n = 1` (ll. 120–130) | `abs_sum_conjTranspose_mul_le_posSemidefGeometricMean_and_half_add`, `abs_conjTranspose_mul_le_posSemidefGeometricMean_and_half_add`, `abs_conjTranspose_mul_le_half_add` | [`ClassicalBlockInequalities.lean`](Papers/arxiv_2307_02034/ClassicalBlockInequalities.lean) |
| Geometric mean polar (1.4) (ll. 132–135) | `PosSemidef.posSemidefGeometricMean_polar_factorization`, `PosDef.posSemidefGeometricMean_polar_factorization_unique` | [`ClassicalBlockInequalities.lean`](Papers/arxiv_2307_02034/ClassicalBlockInequalities.lean) |
| Bhatia–Davis (1.5) & det Schwarz (ll. 138–149) | `bhatiaDavis_seminorm_rpow_sum_conjTranspose_mul`, `tendsto_normalized_trace_abs_rpow_det`, `re_det_abs_sum_conjTranspose_mul_sq_le` | [`ClassicalBlockInequalities.lean`](Papers/arxiv_2307_02034/ClassicalBlockInequalities.lean) |
| Block polar trick (1.6) (ll. 153–156) | `PosSemidef.fromBlocks_abs_le_posSemidefGeometricMean_and_half_add` | [`ClassicalBlockInequalities.lean`](Papers/arxiv_2307_02034/ClassicalBlockInequalities.lean) |
| `[BL2019, Cor. 3.2]` (ll. 158–163) | `PosSemidef.eigenvalues₀Ext_two_mul_abs_hadamard_le_diagSorted₀`, `PosSemidef.eigenvalues₀Ext_two_hadamard_le_diagSorted₀_one` | [`GeometricMeanCorollaries.lean`](Papers/arxiv_2307_02034/GeometricMeanCorollaries.lean) |
| Intro Schur bound (1.7) (ll. 166–168) | `PosSemidef.eigenvalues₀Ext_two_abs_mul_hadamard_mul_rev_le_one` | [`GeometricMeanCorollaries.lean`](Papers/arxiv_2307_02034/GeometricMeanCorollaries.lean) |
| Symmetry definition (ll. 188–189) | `Matrix.IsSymmetry`, `Matrix.isSymmetry_iff_isHermitian_mul_self` | [`UnitaryPolar.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Matrix/UnitaryPolar.lean) |
| Theorem 2.1 (ll. 191–205), (2.2)–(2.5) (ll. 242–295) | `PosSemidef.fromBlocks_abs_add_conjTranspose_le`, `PosSemidef.fromBlocks_abs_hadamard_conjTranspose_le`, `PosSemidef.posSemidefGeometricMean_weighted_agm`, `PosSemidef.eigenvalues₀_abs_*_sub_le`, `fin_two_niceex_equality`, `fin_two_hadamard_sharpness_equality`, `not_fromBlocks_abs_*_le_of_lt_quarter` | [`MainInequalities.lean`](Papers/arxiv_2307_02034/MainInequalities.lean) |
| Line 208 remark ($X \circ X^* \not\ge 0$) | `exists_isHermitian_not_posSemidef_hadamard_conjTranspose_fin_two` | [`MainInequalities.lean`](Papers/arxiv_2307_02034/MainInequalities.lean) |
| Corollary 2.2 (ll. 309–335) | `PosSemidef.fromBlocks_abs_sub_conjTranspose_le_complex`, `PosSemidef.fromBlocks_abs_sub_conjTranspose_le`, `not_fromBlocks_abs_sub_conjTranspose_le_of_lt_quarter` | [`MainInequalities.lean`](Papers/arxiv_2307_02034/MainInequalities.lean) |
| Corollary 2.3 (ll. 340–345) | `PosSemidef.fromBlocks_abs_add_conjTranspose_le_half_add`, `PosSemidef.fromBlocks_abs_sub_conjTranspose_le_half_add_complex`, `PosSemidef.fromBlocks_abs_sub_conjTranspose_le_half_add` | [`MainInequalities.lean`](Papers/arxiv_2307_02034/MainInequalities.lean) |
| Corollary 3.1 & `[BK2, Prop. 6.2]` (ll. 357–376) | `PosSemidef.eigenvalues₀Ext_abs_add_conjTranspose_sq_le`, `PosSemidef.eigenvalues₀Ext_abs_hadamard_conjTranspose_sq_le`, `PosSemidef.eigenvalues₀Ext_abs_sub_conjTranspose_sq_le` (repaired), `PosSemidef.eigenvalues₀Ext_two_mul_abs_add_conjTranspose_le`, `eigenvalues₀Ext_two_mul_abs_conjTranspose_mul_add_le` | [`GeometricMeanCorollaries.lean`](Papers/arxiv_2307_02034/GeometricMeanCorollaries.lean) |
| Corollary 3.2 (ll. 379–386) | `eigenvalues₀Ext_abs_conjTranspose_mul_add_sq_le`, `eigenvalues₀Ext_abs_conjTranspose_mul_hadamard_sq_le` | [`GeometricMeanCorollaries.lean`](Papers/arxiv_2307_02034/GeometricMeanCorollaries.lean) |
| Corollaries 3.3, 3.4 (ll. 393–408) | `PosSemidef.seminorm_rpow_abs_add_conjTranspose_le`, `PosSemidef.seminorm_rpow_abs_hadamard_conjTranspose_le`, `seminorm_rpow_abs_conjTranspose_mul_add_le`, `seminorm_rpow_abs_conjTranspose_mul_hadamard_le` | [`GeometricMeanCorollaries.lean`](Papers/arxiv_2307_02034/GeometricMeanCorollaries.lean) |
| Sorted diagonals $\delta_k^\downarrow(H)$ & Corollary 3.5 (ll. 411–437) | `diagSorted₀` API, `eigenvalues₀Ext_two_mul_abs_hadamard_conjTranspose_le_min_diagSorted₀`, `eigenvalues₀Ext_two_abs_hadamard_conjTranspose_le_diagSorted₀_one` | [`GeometricMeanCorollaries.lean`](Papers/arxiv_2307_02034/GeometricMeanCorollaries.lean) |
| Corollaries 3.6, 3.7 (ll. 454–460) | `isWeaklyLogMajorizedBy_abs_*_conjTranspose`, `exists_isSymmetry_abs_*_conjTranspose_le_posSemidefGeometricMean` | [`GeometricMeanCorollaries.lean`](Papers/arxiv_2307_02034/GeometricMeanCorollaries.lean) |
| Proposition 3.8 (ll. 470–479, repaired), Audeh–Kittaneh, Corollaries 3.9, 3.10 (ll. 485–522) | `PosSemidef.fromBlocks_abs_conjTranspose_abs_le_posSemidefGeometricMean`, `PosSemidef.exists_unitary_conj_fromBlocks_abs_le_posSemidefGeometricMean`, `PosSemidef.eigenvalues₀Ext_abs_le_sqrt_mul_fromBlocks_diag`, `PosSemidef.eigenvalues₀Ext_abs_le_fromBlocks_diag`, `PosSemidef.eigenvalues₀_abs_le_fromBlocks_diag`, `eigenvalues₀Ext_abs_add_le_sqrt_mul_fromBlocks_abs`, `eigenvalues₀Ext_abs_add_le_fromBlocks_abs` | [`GeometricMeanCorollaries.lean`](Papers/arxiv_2307_02034/GeometricMeanCorollaries.lean) |
| Propositions 4.1, 4.2 (ll. 530–554) | `abs_hadamard_le_posSemidefGeometricMean_of_isStarNormal`, `abs_hadamard_le_of_isStarNormal`, `half_abs_hadamard_add_conjTranspose_le_*_of_isStarNormal`, `fin_two_corschurnormal_sharpness`, `not_*_of_isStarNormal_of_lt_quarter` | [`NormalSchurProducts.lean`](Papers/arxiv_2307_02034/NormalSchurProducts.lean) |
| Projection ratio divergence (ll. 556–565) | `projZero`, `projAngle`, `tendsto_eigenvalues₀Ext_abs_projZero_sub_div_add`, `exists_rank_one_proj_eigenvalues₀Ext_ratio_gt` | [`NormalSchurProducts.lean`](Papers/arxiv_2307_02034/NormalSchurProducts.lean) |
| Corollary 4.3 / (1.8) (ll. 568–600) | `IsHermitian.abs_le_posSemidefGeometricMean_and_quarter_isSymmetry`, `IsHermitian.abs_le_add_quarter_isSymmetry`, `IsHermitian.abs_le_add_quarter`, `fin_two_abs_le_add_quarter_sharpness`, `not_abs_le_add_quarter_of_lt_quarter` | [`NormalSchurProducts.lean`](Papers/arxiv_2307_02034/NormalSchurProducts.lean) |
| Corollary 4.4, (4.2), (4.3) (ll. 606–657) | `IsHermitian.abs_sum_le_card_div_four_add_sum_abs`, `abs_sum_le_card_div_four_add_sum_abs`, `abs_sum_fin_le_div_four_add_sum_abs`, `abs_add_add_le_three_quarters_add_sum_abs`, `abs_add_le_half_add_sum_abs`, `fin_three_referee_example`, `not_abs_sum_fin_le_of_even_lt_div_four` | [`ContractionTriangle.lean`](Papers/arxiv_2307_02034/ContractionTriangle.lean) |
| Odd-`k` conjecture (l. 663) & standard Lean axioms consequences | `IsOptimalContractionTriangleConst`, `OddContractionTriangleConjecture`, `isOptimalContractionTriangleConst_of_even`, `not_isOptimalContractionTriangleConst_one`, `exists_three_contractions_lt_half_counterexample` | [`ContractionTriangle.lean`](Papers/arxiv_2307_02034/ContractionTriangle.lean) |
| Discrepancies 1–4 disproofs | `not_corShur2_minus`, `not_prop0_verbatim`, `not_corminus_real_entries_polar_factor`, `not_corminus_real_isSymmetry`, `*_zero_const_of_card_le_one` | [`Errata.lean`](Papers/arxiv_2307_02034/Errata.lean) |
