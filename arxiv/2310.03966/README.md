# Numerical Radius Bounds via the Euclidean Operator Radius and Norm

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mohammad Sababheh and Hamid Reza Moradi, *Numerical radius bounds via
the Euclidean operator radius and norm* (`arXiv:2310.03966v1`).

## Source & Attribution

- **Title**: *Numerical Radius Bounds via the Euclidean Operator Radius and Norm*
- **Author(s)**: Mohammad Sababheh, Hamid Reza Moradi
- **Copyright**: Copyright © 2023 Mohammad Sababheh, Hamid Reza Moradi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.03966 (`arXiv:2310.03966v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Verification

All compiled lemmas, propositions, theorems, corollaries, and substantive remarks of
`arXiv:2310.03966v1` (`main.tex`) are formalized without `sorry`
under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero
megatheorems and zero external hypotheses.

Two minor statement discrepancies in `arXiv:2310.03966v1` (a typographical slip
$|\Re T| + \mathrm{i}|\Re T|$ in the displayed Cartesian block chain and an unqualified prose
comparison between Theorem 2.2 and Theorem 2.1) are documented with resolved statements and
compiling `EuclideanSpace ℂ (Fin 2)` counterexample theorems in
[Formalization Notes](#formalization-notes).

## Shared Mathematical Carriers

All paper declarations live in `namespace Papers.arxiv_2310_03966` and are stated directly on
shared Hilbert-space operator carriers:

- **Hilbert-space operators and moduli**: `H →L[ℂ] H`, `ContinuousLinearMap.adjoint` (`T†`),
  Cartesian parts `ℜ T`, `ℑ T` (`Mathlib`), and operator modulus `T.modulus`
  (`TauCeti.Analysis.InnerProductSpace.Modulus`).
- **Numerical radius, Cartesian slices, and block operators**: `T.numericalRadius` and
  `jordanShiftFinTwo` (`PaperLib.Analysis.InnerProductSpace.NumericalRange`),
  `T.cartesianSlice`, `numericalRadius_eq_half_opNorm_of_sq_eq_zero`,
  `numericalRadius_blockOp_offDiag_self`, and `numericalRadius_blockOp_eq_half_sSup`
  (`PaperLib.Analysis.CartesianNumerical.{Basic,BlockIdentities,BlockFormula}`), `blockOp`
  (`PaperLib.Analysis.InnerProductSpace.BlockOperator`), and `Submodule.vecAngle`
  (`PaperLib.Analysis.InnerProductSpace.SubspaceAngle`).
- **Euclidean operator radius, Euclidean operator norm, and accretive-dissipative operators**:
  `euclideanOpRadius`, `euclideanOpNorm`, `euclideanOpRadiusPair`, `euclideanOpNormPair`, and
  `IsAccretiveDissipative` from
  `PaperLib.Analysis.InnerProductSpace.EuclideanOperatorRadius.{Defs,Invariance,BlockCartesian}`.

Note that Mathlib's inner product `⟪u, v⟫_𝕜` is conjugate-linear in the first slot and linear in
the second slot, whereas the source paper uses linearity in the first slot
($\langle u, v \rangle_{\mathrm{paper}} = \langle v, u \rangle_{\mathbb{k}}$).

## Module and Theorem Guide

The top-level entry point [`Papers/arxiv_2310_03966/`](Papers/arxiv_2310_03966/) re-exports
all six modules below:

### 1. `Papers/arxiv_2310_03966/GeneralizedCauchySchwarz.lean` (Section 2.1)

Generalized Cauchy–Schwarz inequality for inner products, Hermitian vector angles, and the first
modulus-square numerical radius bound:

| Source (`arXiv:2310.03966v1`) | Declarations in `Papers.arxiv_2310_03966` |
| --- | --- |
| Lemma 2.1 (Eqs. `(2.1)`–`(2.2)`) | `norm_inner_sq_add_le`, `norm_inner_unit_sq_add_le` |
| Remark 2.1 (i)–(ii) | `norm_inner_le_of_generalized_cauchy_schwarz`, `norm_inner_sq_add_le_of_inner_eq_zero` |
| Remark 2.2 (Eqs. `(2.4)`–`(2.5)`) | `norm_inner_sq_add_le_norm_mul_norm_smul_add`, `norm_inner_unit_sq_add_le_norm_smul_add` |
| Hermitian angle Eq. `(2.6)` & Corollary 2.1 | `hermitianVecAngle`, `cos_hermitianVecAngle`, `hermitianVecAngle_eq_vecAngle`, `cos_hermitianVecAngle_mul_le` |
| Remark 2.3 & Eq. `(2.7)` | `norm_inner_apply_self_le_half_sqrt_modulus_sq_add`, `numericalRadius_sq_le_quarter_norm_modulus_sq_add_half_sq` |
| `Fin 2` strictness & sharpness witnesses | `exists_hermitianVecAngle_eq_pi_div_two_finTwo`, `exists_norm_inner_sq_add_lt_finTwo`, `jordanShiftFinTwo_numericalRadius_sq_eq_and_lt` |

### 2. `Papers/arxiv_2310_03966/EuclideanRadiusBounds.lean` (Section 1 & Section 2.2)

Introductory bounds, off-diagonal block identity, mixed Schwarz inequality, and upper bounds for
the binary Euclidean operator radius $\omega_e(A, B)$:

| Source (`arXiv:2310.03966v1`) | Declarations in `Papers.arxiv_2310_03966` |
| --- | --- |
| Eqs. `(1.1)`–`(1.3)` | `half_opNorm_le_numericalRadius_and_le_opNorm`, `half_norm_modulus_add_sq_le_half_norm_modulus_sq_add`, `numericalRadius_le_half_norm_modulus_add_and_sq_le` |
| Lemma 1.1 & Lemma 1.2 | `numericalRadius_blockOp_offDiag_eq_half_sSup`, `numericalRadius_blockOp_offDiag_le_half_add`, `norm_inner_apply_le_sqrt_modulus_inner` |
| Eq. `(1.4)` & square-zero case | `euclideanOpRadiusPair_le_sqrt_numericalRadius_mul_opNorm_add`, `euclideanOpRadiusPair_le_sqrt_half_opNorm_sq_add_of_sq_eq_zero` |
| Theorem 2.1 & Remarks 2.4–2.5 (Eq. `(2.8)`) | `euclideanOpRadiusPair_sq_le_sqrt_numericalRadius_opNorm`, `euclideanOpRadiusPair_sq_le_norm_modulus_sq_add`, `jordanShiftFinTwo_radius_bounds_lt_modulus_sq_add`, `exists_norm_modulus_sq_add_lt_radius_bounds_finTwo` |
| Theorem 2.2 & comparison note | `euclideanOpRadiusPair_sq_le_sqrt_norm_modulus_adjoint_sq`, `numericalRadius_sq_le_quarter_of_thm22`, `thm22_rhs_le_thm21_rhs_of_numericalRadius_le`, `exists_thm21_rhs_lt_thm22_rhs_finTwo` |
| Theorem 2.3 (Eq. `(2.9)`) | `norm_inner_sq_add_le_sqrt_fourth_cartesian`, `euclideanOpRadiusPair_sq_le_sqrt_fourth_cartesian` |
| Theorem 2.4 | `euclideanOpRadiusPair_sq_le_sqrt_cartesian_modulus_sq_mul` |

### 3. `Papers/arxiv_2310_03966/EuclideanNormBounds.lean` (Section 2.3)

Upper bounds for the binary Euclidean operator norm $\|(A, B)\|_e$ and two-sided incomparability:

| Source (`arXiv:2310.03966v1`) | Declarations in `Papers.arxiv_2310_03966` |
| --- | --- |
| Theorem 2.5 | `norm_inner_unit_pair_sq_add_le_sqrt_norm_opNorm_modulus_sq`, `euclideanOpNormPair_sq_le_sqrt_norm_opNorm_modulus_sq` |
| Theorem 2.6 (Eq. `(2.10)`) | `norm_inner_unit_pair_sq_add_le_sqrt_cartesian_modulus`, `euclideanOpNormPair_sq_le_sqrt_cartesian_modulus` |
| Remark 2.8 (`Fin 2` incomparability) | `exists_thm26_rhs_lt_thm25_rhs_finTwo`, `exists_thm25_rhs_lt_thm26_rhs_finTwo` |

### 4. `Papers/arxiv_2310_03966/NumericalRadiusBounds.lean` (Section 2.4, Part 1)

Dragomir's quadratic bound, Cartesian modulus-square numerical radius bound, off-diagonal block
Cartesian bound, sum-of-operators bound, real-part bound, and phase-rotation recovery:

| Source (`arXiv:2310.03966v1`) | Declarations in `Papers.arxiv_2310_03966` |
| --- | --- |
| Corollary 2.2 (Eq. `(2.11)`) | `numericalRadius_sq_le_half_opNorm_sq_add_half_sq` |
| Corollary 2.3 (Eq. `(2.13)`) & Remark 2.10 (i)–(ii) | `numericalRadius_le_half_sqrt_sqrt_two_cartesian_modulus_sq`, `numericalRadius_eq_half_sqrt_cartesian_of_isStarNormal`, `half_sqrt_cartesian_modulus_sq_le_half_opNorm_sq_add_half_sq` |
| Corollary 2.4 & Remark 2.11 (i) | `numericalRadius_blockOp_offDiag_sq_le_max_cartesian`, `numericalRadius_blockOp_offDiag_sq_eq_of_isStarNormal` |
| Proposition 2.1 (Eq. `(2.14)`) & Remark 2.12 | `numericalRadius_add_sq_le_sqrt_fourth_cartesian`, `norm_realPart_sq_le_quarter_sqrt_cartesian`, `norm_cartesianSlice_sq_le_quarter_sqrt_cartesian`, `numericalRadius_le_half_sqrt_cartesian_of_norm_realPart_sq_le` |

### 5. `Papers/arxiv_2310_03966/BlockNumericalBounds.lean` (Section 2.4, Part 2)

Symmetric Cartesian-square bound, Cartesian-modulus norm-of-sum and off-diagonal block bounds,
single-operator specialization, normal sharpness, and concrete `Fin 2` comparison witnesses:

| Source (`arXiv:2310.03966v1`) | Declarations in `Papers.arxiv_2310_03966` |
| --- | --- |
| Corollary 2.5 & normal sharpness | `numericalRadius_sq_le_half_sqrt_cartesian_sq_add`, `numericalRadius_sq_eq_half_sqrt_cartesian_sq_of_isStarNormal` |
| Corollary 2.6 | `opNorm_add_sq_le_sqrt_cartesian_modulus_add`, `numericalRadius_blockOp_offDiag_sq_le_quarter_cartesian_modulus` |
| Corollary 2.7 & normal sharpness | `numericalRadius_sq_le_quarter_sqrt_cartesian_modulus_add`, `numericalRadius_sq_eq_quarter_sqrt_cartesian_modulus_of_isStarNormal` |
| Section 2.4 `Fin 2` separation & comparison witnesses | `exists_half_opNorm_sq_add_half_sq_lt_kittaneh_finTwo`, `three_smul_jordanShiftFinTwo_kittaneh_lt_cartesian`, `three_smul_jordanShiftFinTwo_cartesian_sqrt_lt_cartesian_sq` |

### 6. `Papers/arxiv_2310_03966/CartesianBlockBounds.lean` (Section 2.4, Part 3)

Modulus-Cartesian pair bounds, Cartesian squared chain, accretive-dissipative identity
$\|(\Re T, \Im T)\|_e = \omega(T)$, normal collapse, adjoint-pair and Cartesian block chains,
errata counterexamples, and the norm-asymmetry off-diagonal block bound:

| Source (`arXiv:2310.03966v1`) | Declarations in `Papers.arxiv_2310_03966` |
| --- | --- |
| Eqs. `(2.15)`–`(2.16)` | `euclideanOpNormPair_le_sqrt_numericalRadius_modulus_cartesian`, `euclideanOpRadiusPair_le_euclideanOpNormPair_and_modulus_cartesian` |
| Corollary 2.8 | `numericalRadius_sq_le_euclideanOpNormPair_realPart_imaginaryPart_sq`, `euclideanOpNormPair_realPart_imaginaryPart_sq_le_modulus_sq`, `numericalRadius_modulus_realPart_imaginaryPart_sq_le_half_norm`, `numericalRadius_sq_cartesian_chain` |
| Corollary 2.9 & Abstract | `euclideanOpNormPair_realPart_imaginaryPart_eq_of_isAccretiveDissipative`, `exists_accretiveDissipative_not_normal_euclideanOpNormPair_eq_finTwo` |
| Corollary 2.10 | `euclideanOpNormPair_realPart_imaginaryPart_eq_opNorm_of_isStarNormal` |
| Remark 2.14 (i) | `euclideanOpRadiusPair_self_adjoint_le_chain`, `numericalRadius_le_half_sqrt_two_euclideanOpNormPair_adjoint` |
| Remark 2.14 (ii) & Intro chain | `numericalRadius_blockOp_offDiag_le_half_sqrt_two_euclideanOpNormPair`, `numericalRadius_blockOp_offDiag_le_modulus_cartesian`, `cartesian_blockOp_numericalRadius_chain`, `counterexample_literal_realPart_typo_lower_finTwo`, `counterexample_literal_realPart_typo_upper_finTwo` |
| Remark 2.14 (iii) | `accretiveDissipative_blockOp_chain`, `opNorm_le_sqrt_two_mul_numericalRadius_of_isAccretiveDissipative` |
| Theorem 2.7 | `numericalRadius_blockOp_offDiag_le_euclideanOpNormPair_sub`, `numericalRadius_blockOp_one_zero_eq_euclideanOpNormPair_sub_finTwo` |

## Formalization Notes

This section records two statement discrepancies identified while formalizing
Mohammad Sababheh and Hamid Reza Moradi, *Numerical radius bounds via the Euclidean operator
radius and norm* (`arXiv:2310.03966v1`, `main.tex`). Each item
gives the exact location in the compiled source, the mathematical resolution, the formalized
statement, and compiling counterexample theorems on `EuclideanSpace ℂ (Fin 2)` in
`namespace Papers.arxiv_2310_03966`.

---

### 1. Typographical Slip $|\Re T| + \mathrm{i}|\Re T|$ in the Cartesian Block Chain

- **Source locations (`arXiv:2310.03966v1`, `main.tex`)**:
  - Introduction, displayed inequality chain, line 131.
  - Section 2.4, Remark 2.14 (ii) (after Corollary 2.10), line 999.
- **Printed statement**:
  The fourth term in the displayed six-step chain is printed as
  $$\frac{\sqrt{2}}{2}\,\omega\bigl(|\Re T| + \mathrm{i}|\Re T|\bigr)$$
  between $\frac{\sqrt{2}}{2}\|(\Re T, \Im T)\|_e$ (lines 130, 998) and
  $\frac{\sqrt{2}}{2}\|(\Re T)^2 + (\Im T)^2\|^{1/2}$ (lines 132, 1000).
- **Comparison with the authors' proof**:
  In the proof of Remark 2.14 (ii), lines 1027 and 1031 derive and apply the intended expression
  $$\frac{\sqrt{2}}{2}\,\omega\bigl(|\Re T| + \mathrm{i}|\Im T|\bigr),$$
  confirming that the repeated $|\Re T|$ on lines 131 and 999 is a typographical slip.
- **Counterexamples to the literal printed inequalities**:
  Both inequalities adjacent to the literal printed term fail on `EuclideanSpace ℂ (Fin 2)`
  (formalized in `Papers/arxiv_2310_03966/CartesianBlockBounds.lean`):
  1. **Lower inequality** (`Papers.arxiv_2310_03966.counterexample_literal_realPart_typo_lower_finTwo`):
     For $T = \mathrm{i} I$ (`Complex.I • 1`), one has $\Re T = 0$ and $\Im T = I$, so
     $$\frac{\sqrt{2}}{2}\|(\Re T, \Im T)\|_e = \frac{\sqrt{2}}{2} > 0 = \frac{\sqrt{2}}{2}\,\omega(|\Re T| + \mathrm{i}|\Re T|).$$
  2. **Upper inequality** (`Papers.arxiv_2310_03966.counterexample_literal_realPart_typo_upper_finTwo`):
     For $T = I$ (`1`), one has $\Re T = I$ and $\Im T = 0$, so
     $$\frac{\sqrt{2}}{2}\,\omega(|\Re T| + \mathrm{i}|\Re T|) = \frac{\sqrt{2}}{2}\cdot\sqrt{2} = 1 > \frac{\sqrt{2}}{2} = \frac{\sqrt{2}}{2}\|(\Re T)^2 + (\Im T)^2\|^{1/2}.$$
- **Formalized resolution**:
  Replacing the second $|\Re T|$ by $|\Im T|$ matches lines 1027 and 1031 of the proof, and the
  complete six-step chain holds unconditionally for every bounded linear operator
  `T : H →L[ℂ] H` in `Papers.arxiv_2310_03966.cartesian_blockOp_numericalRadius_chain`
  (`Papers/arxiv_2310_03966/CartesianBlockBounds.lean`).

---

### 2. Unqualified Comparison Between Theorem 2.2 and Theorem 2.1

- **Source locations (`arXiv:2310.03966v1`, `main.tex`)**:
  - Section 2.2, prose immediately preceding Theorem 2.2, line 336:
    *"Another application of (2.5) is the following tighter bound than the one given in Theorem 2.1."*
  - Section 2.2, Remark 2.5 (immediately following Theorem 2.2), line 364:
    *"Since Theorem 2.2 is a refinement of Theorem 2.1, ..."*
- **Statements being compared**:
  - Theorem 2.1 (lines 270–286):
    $$\omega_e^2(A, B) \le \sqrt{\omega^2(A)\|A\|^2 + \omega^2(B)\|B\|^2 + 2\omega(A)\omega(B)\omega(B^*A)}.$$
  - Theorem 2.2 (lines 337–361):
    $$\omega_e^2(A, B) \le \sqrt{\bigl\|\omega^2(A)|A^*|^2 + \omega^2(B)|B^*|^2\bigr\| + 2\omega(A)\omega(B)\omega(AB^*)}.$$
- **Analysis**:
  Both Theorem 2.1 and Theorem 2.2 hold unconditionally for all bounded linear operators
  $A, B \in \mathbb{B}(\mathbb{H})$ (formalized as
  `Papers.arxiv_2310_03966.euclideanOpRadiusPair_sq_le_sqrt_numericalRadius_opNorm` and
  `Papers.arxiv_2310_03966.euclideanOpRadiusPair_sq_le_sqrt_norm_modulus_adjoint_sq` in
  `Papers/arxiv_2310_03966/EuclideanRadiusBounds.lean`).

  By the triangle inequality and $\||X^*|^2\| = \|X\|^2$, the first term under the square root
  in Theorem 2.2 is always bounded above by the first two terms in Theorem 2.1:
  $$\bigl\|\omega^2(A)|A^*|^2 + \omega^2(B)|B^*|^2\bigr\| \le \omega^2(A)\|A\|^2 + \omega^2(B)\|B\|^2.$$
  Consequently, Theorem 2.2 refines Theorem 2.1 whenever $\omega(AB^*) \le \omega(B^*A)$
  (formalized in `Papers.arxiv_2310_03966.thm22_rhs_le_thm21_rhs_of_numericalRadius_le`). In
  particular, this condition holds with equality for the main single-operator specialization
  $A = T$, $B = T^*$ on line 361, where $AB^* = B^*A = T^2$.

  However, Theorem 2.1 contains the cross term $\omega(B^*A)$ whereas Theorem 2.2 contains
  $\omega(AB^*)$, and $\omega(AB^*)$ can strictly exceed $\omega(B^*A)$ for non-commuting pairs.
  Thus Theorem 2.2 does not uniformly refine Theorem 2.1 across all pairs $(A, B)$.
- **Counterexample to uniform dominance**:
  Formalized in `Papers.arxiv_2310_03966.exists_thm21_rhs_lt_thm22_rhs_finTwo`
  (`Papers/arxiv_2310_03966/EuclideanRadiusBounds.lean`) on `EuclideanSpace ℂ (Fin 2)`:
  take the matrix units $A = E_{11} = \mathrm{rankOne}\ \mathbb{C}\ e_0\ e_0$ and
  $B = E_{21} = \mathrm{rankOne}\ \mathbb{C}\ e_1\ e_0$. Then
  $\|A\| = \|B\| = 1$, $\omega(A) = 1$, $\omega(B) = 1/2$, $B^*A = 0$ (so $\omega(B^*A) = 0$),
  $AB^* = E_{12}$ (so $\omega(AB^*) = 1/2$), $|A^*|^2 = E_{11}$, and $|B^*|^2 = E_{22}$.
  Evaluating both upper bounds gives:
  - Theorem 2.1 RHS: $\sqrt{1^2 \cdot 1^2 + (1/2)^2 \cdot 1^2 + 0} = \frac{\sqrt{5}}{2} \approx 1.1180$,
  - Theorem 2.2 RHS: $\sqrt{\|E_{11} + \frac{1}{4}E_{22}\| + 2 \cdot 1 \cdot \frac{1}{2} \cdot \frac{1}{2}} = \sqrt{1 + \frac{1}{2}} = \sqrt{\frac{3}{2}} \approx 1.2247$,

  so $\frac{\sqrt{5}}{2} < \sqrt{\frac{3}{2}}$, showing that Theorem 2.1 can be strictly sharper
  than Theorem 2.2.

---

### Convention Note (Inner Product Linearity)

The source paper uses inner products $\langle u, v \rangle_{\mathrm{paper}}$ linear in the first
slot and conjugate-linear in the second slot, whereas Mathlib's `⟪u, v⟫_𝕜` is conjugate-linear in
the first slot and linear in the second slot ($\langle u, v \rangle_{\mathrm{paper}} =
\langle v, u \rangle_{\mathbb{k}}$). This is a purely notational convention difference: inner
product norms coincide (`‖⟪u, v⟫_𝕜‖ = ‖⟪v, u⟫_𝕜‖`), and linear combinations such as
$\langle x, y \rangle_{\mathrm{paper}} y + \langle x, z \rangle_{\mathrm{paper}} z$ correspond
faithfully to `⟪y, x⟫_𝕜 • y + ⟪z, x⟫_𝕜 • z`.
