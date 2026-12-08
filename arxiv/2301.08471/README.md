# Formalization of `arXiv:2301.08471v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Title**: *A geometric characterization of range-kernel complementarity*  
**Authors**: Dimosthenis Drivaliaris and Nikos Yannakakis  
**Source**: `main.tex`  
**Package modules**: [`Papers/arxiv_2301_08471/`](Papers/arxiv_2301_08471/) (`Papers.arxiv_2301_08471`)

---

## Source & Attribution

- **Title**: *A geometric characterization of range-kernel complementarity*
- **Author(s)**: Dimosthenis Drivaliaris, Nikos Yannakakis
- **Copyright**: Copyright © 2023 Dimosthenis Drivaliaris, Nikos Yannakakis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.08471 (`arXiv:2301.08471v2`); DOI: https://doi.org/10.1016/j.laa.2023.03.014.; Linear Algebra and its Applications, Volume 667, 2023, Pages 88-96
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & File Map

### `PaperLib/` Prerequisites

| File | Scope |
| :--- | :--- |
| [`PaperLib/Analysis/NormedSpace/LumerGiles.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/NormedSpace/LumerGiles.lean) | Real/complex Lumer--Giles semi-inner products `NormedSpace.IsSemiInnerProduct`, Giles duality-ray existence, smooth-space & Hilbert uniqueness, angular coercivity lower bounds, and uniform-convexity angular separation for idempotents (`P`) and `S * P`. |
| [`PaperLib/Analysis/Normed/ClosedRangeSplitting.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Normed/ClosedRangeSplitting.lean) | Angular-gap closed direct sums, quotient closed-range lower bounds, Laursen--Mbekhta closed-sum-of-square equivalence, Mbekhta commuting factorization `A = S * P`, quasinilpotent obstruction, asymptotic regularity, Banach--Steinhaus strong limits, and Halperin's iterate-splitting theorem. |
| [`PaperLib/Analysis/OperatorSpace/BilateralShift.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/OperatorSpace/BilateralShift.lean) | Canonical bilateral shift `ContinuousLinearMap.bilateralShift` on `lp (fun _ : ℤ ↦ ℂ) 2` and its unitarity (`bilateralShift_mem_unitary`). |

### `Papers/arxiv_2301_08471/` Formalization

| File | Contents |
| :--- | :--- |
| [`Papers/arxiv_2301_08471/`](Papers/arxiv_2301_08471/) | Public umbrella exporting all seven paper modules. |
| [`Papers/arxiv_2301_08471/Defs.lean`](Papers/arxiv_2301_08471/Defs.lean) | Pencil class `pencilClass`, `cosineRatioSet`, `operatorCosine`, `operatorAngle`, `kreinRayAngle`, `kreinAmplitude`, `generalizedAmplitude`, `prodMapL2`, and `IsPrimitiveContraction`. |
| [`Papers/arxiv_2301_08471/AmplitudeCalculus.lean`](Papers/arxiv_2301_08471/AmplitudeCalculus.lean) | Pencil-class calculus, operator cosine/angle properties, continuity and attainment of `kreinAmplitude`, comparison `generalizedAmplitude A s ≤ kreinAmplitude A s`, `prodMap`/`prodMapL2` bounds, and Remark 2(a)--(c) `ContinuousLinearMap.bilateralShift` witnesses. |
| [`Papers/arxiv_2301_08471/PreparatoryLemmas.lean`](Papers/arxiv_2301_08471/PreparatoryLemmas.lean) | Section 2 preparatory lemmas (`estimate`, `uniform`, `closed`, `descent`, `projection`) and compiling counterexamples/disproofs for Notes 1 & 2. |
| [`Papers/arxiv_2301_08471/Complementarity.lean`](Papers/arxiv_2301_08471/Complementarity.lean) | Main characterization (`main`), invertible-pencil Remark, closed-range quasinilpotent corollary (`quasinilpotent`) & Remark, infinite-dimensional quasinilpotent witness, and compiling disproofs for Notes 3--5. |
| [`Papers/arxiv_2301_08471/ContractionBounds.lean`](Papers/arxiv_2301_08471/ContractionBounds.lean) | Section 3 contraction bounds, `Corollary `, Remark 3(a), and convex combinations of contraction/orthoprojection products (Remark 3(b), part 1). |
| [`Papers/arxiv_2301_08471/Iterates.lean`](Papers/arxiv_2301_08471/Iterates.lean) | Section 3 nilpotent asymptotic regularity, strong iterate-convergence characterization (`alt`), Remarks on limit projection & norm convergence, and compiling disproofs for Notes 6--8. |
| [`Papers/arxiv_2301_08471/IterateWitnesses.lean`](Papers/arxiv_2301_08471/IterateWitnesses.lean) | Infinite-dimensional `lp (fun _ : ℕ ↦ ℂ) 2` primitive contraction witness and 3-orthoprojection nilpotent witness (Remark 3(b), part 2). |

---

## Source-to-Lean Correspondence

All paper declarations live inside `namespace Papers.arxiv_2301_08471`.

| `main.tex` item (location) | Main Lean declaration(s) | Status |
| :--- | :--- | :--- |
| Pencil class $\mathcal{E}_A$ (`78-80`) | `pencilClass`, `mem_pencilClass_iff`, `mem_pencilClass_iff_image` | `FAITHFUL` |
| Regular pencil Remark (`83-85`) | `regular_linear_pencil_of_mem_pencilClass` | `FAITHFUL` |
| $\cos_T(A)$, $\varphi_T(A)$, $\varphi_\theta(A)$, $\am(A)$, $\Am(A)$ (`88-105`) | `operatorCosine`, `operatorAngle`, `kreinRayAngle`, `kreinAmplitude`, `exists_mem_Icc_kreinRayAngle_eq_kreinAmplitude`, `generalizedAmplitude` | `FAITHFUL` |
| Remark (a)--(c) (`106-110`) | `generalizedAmplitude_le_kreinAmplitude`, `generalizedAmplitude_eq_zero_of_isUnit`, `kreinAmplitude_bilateralShift_eq_pi`, `generalizedAmplitude_bilateralShift_eq_zero`, `bilateralShift_prodMapL2_zero_witness` | `FAITHFUL` |
| Theorem  (`116-121`, proof `223-238`) | `isTopCompl_range_ker_of_generalizedAmplitude_lt_pi`, `isCompl_range_ker_of_generalizedAmplitude_lt_pi`, `isTopCompl_range_ker_iff_generalizedAmplitude_lt_pi`, `isCompl_range_ker_iff_generalizedAmplitude_lt_pi`, `exists_isTopCompl_range_ker_generalizedAmplitude_eq_pi`, `not_theorem_main_without_uniformConvex` | `REPAIRED` (Note 3) |
| Lemma  (`127-130`) | `exists_pos_mul_norm_le_norm_add_of_operatorAngle_lt_pi` | `FAITHFUL` |
| Lemma  (`151-154`) | `exists_pos_isUnit_add_of_operatorAngle_lt_pi` | `FAITHFUL` |
| Lemma  (`184-187`) | `disjoint_range_ker_of_operatorAngle_lt_pi`, `isClosed_sup_range_ker_of_operatorAngle_lt_pi`, `isClosed_sup_range_ker_iff_isClosed_range_of_operatorAngle_lt_pi`, `exists_pencilClass_operatorAngle_lt_pi_not_isClosed_sup_range_ker`, `not_lemma_closed_without_closed_range` | `REPAIRED` (Note 1) |
| Lemma  (`206-211`) | `isClosed_sup_range_ker_iff_isClosed_range_sq` | `FAITHFUL` |
| Lemma  (`214-217`) | `operatorAngle_one_lt_pi_of_isIdempotentElem`, `exists_isIdempotentElem_operatorAngle_one_eq_pi`, `not_lemma_projection_without_uniformConvex` | `REPAIRED` (Note 2) |
| Invertible `T` Remark (`241-247`) | `isTopCompl_range_ker_of_isUnit_of_operatorAngle_lt_pi`, `exists_isUnit_operatorAngle_lt_pi_not_isCompl`, `not_remark_invertible_without_ker_map` | `REPAIRED` (Note 5) |
| Corollary  & Remark (`253-268`) | `generalizedAmplitude_eq_pi_of_quasinilpotent`, `generalizedAmplitude_eq_pi_of_spectrum_subset_zero`, `generalizedAmplitude_zero_ne_pi_quasinilpotent`, `not_corollary_quasinilpotent_without_ne_zero`, `kreinAmplitude_eq_generalizedAmplitude_of_quasinilpotent`, `kreinAmplitude_eq_pi_of_quasinilpotent`, `lpTwoIntUpperRightShift_quasinilpotent_witness` | `REPAIRED` (Note 4) |
| Asymptotic regularity (`274-276`) & Nilpotent Remark (`278-280`) | `ContinuousLinearMap.IsAsymptoticallyRegular`, `IsNilpotent.isAsymptoticallyRegular`, `generalizedAmplitude_eq_pi_of_isNilpotent`, `exists_isNilpotent_isAsymptoticallyRegular_generalizedAmplitude_eq_pi` | `FAITHFUL` |
| Theorem  (`286-289`) | `tendsto_pow_projectionL_of_generalizedAmplitude_lt_pi`, `tendsto_pow_of_generalizedAmplitude_lt_pi`, `tendsto_pow_iff_generalizedAmplitude_lt_pi`, `exists_tendsto_pow_generalizedAmplitude_eq_pi`, `not_theorem_alt_without_uniformConvex` | `REPAIRED` (Note 6) |
| Remark (a) (`303`) | `tendsto_pow_projectionL_of_generalizedAmplitude_lt_pi`, `exists_not_tendsto_pow_projectionL_range`, `not_remark_alt_range_projection` | `REPAIRED` (Note 7) |
| Remark (b) (`304`) | `isClosed_range_one_sub_of_tendsto_pow_norm`, `exists_isClosed_range_one_sub_tendsto_pow_not_norm_tendsto`, `not_remark_alt_uniform_convergence` | `REPAIRED` (Note 8) |
| Remark (c) (`305`) | Historical note on Halperin, Bruck--Reich, and Badea--Lyubich (`tendsto_pow_projectionL_of_isTopCompl`, `generalizedAmplitude_one_sub_lt_pi_of_convex_prod_orthoProj`) | `FAITHFUL` |
| Def `IsPrimitiveContraction` (`309-310`) | `IsPrimitiveContraction` | `FAITHFUL` |
| Corollary  (`314-317`) | `generalizedAmplitude_one_sub_lt_pi_of_isPrimitiveContraction`, `lpTwoNat_primitiveContraction_witness` | `GENERALIZES` |
| Remark (a) (`326`) | `kreinAmplitude_one_sub_lt_pi_of_isPrimitiveContraction` | `GENERALIZES` |
| Remark (b), part 1 (`327`) | `generalizedAmplitude_one_sub_le_pi_div_two_of_convex_prod`, `generalizedAmplitude_one_sub_lt_pi_of_convex_prod`, `generalizedAmplitude_one_sub_lt_pi_of_convex_prod_normOneProj`, `generalizedAmplitude_one_sub_lt_pi_of_convex_prod_orthoProj` | `GENERALIZES` |
| Remark (b), part 2 (`327`) | `exists_prod_three_orthoprojections_nilpotent_generalizedAmplitude_eq_pi` | `FAITHFUL` |

### Section 3 Strengthenings

The following three Section-3 statements in `main.tex` (`arXiv:2301.08471v2`) hold as written, and the formalization proves strictly stronger versions dropping redundant hypotheses (every source hypothesis becomes unused if retained, and is recovered immediately by specialization):

- `Corollary ` (`main.tex:314-317`): `Papers.arxiv_2301_08471.generalizedAmplitude_one_sub_lt_pi_of_isPrimitiveContraction` drops reflexivity and closedness of `R(I - T)` and holds for all contractions on any complex Banach space.
- `Remark (a)` (`main.tex:326`): `Papers.arxiv_2301_08471.kreinAmplitude_one_sub_lt_pi_of_isPrimitiveContraction` drops completeness, reflexivity, and closed range.
- `Remark (b)` (`main.tex:327`): `Papers.arxiv_2301_08471.generalizedAmplitude_one_sub_lt_pi_of_convex_prod`, `Papers.arxiv_2301_08471.generalizedAmplitude_one_sub_lt_pi_of_convex_prod_normOneProj`, and `Papers.arxiv_2301_08471.generalizedAmplitude_one_sub_lt_pi_of_convex_prod_orthoProj` hold for all convex combinations of products of contractions (in particular norm-one projections or Hilbert orthoprojections) without uniform convexity, uniform smoothness, reflexivity, class `(D)`, or closed range.

---

## Formalization Notes

Every item below was identified while checking `main.tex` (`arXiv:2301.08471v2`) in Lean 4. For each item, the formalization provides both a standard-Lean-axioms counterexample/disproof of the unguarded source statement under all remaining standing and local hypotheses and a repaired or valid theorem restoring the intended result.

1. **Lemma  (`main.tex:184-187`, proof `190-200`, `arXiv:2301.08471v2`)**: The standalone statement omits closedness of `R(A)`. On `lp (fun _ : ℕ ↦ ℂ) 2`, the compact diagonal operator $(Ax)_n = (n + 2)^{-1} x_n$ satisfies $I \in \mathcal{E}_A$, $\varphi_I(A) \le \pi / 2 < \pi$, and $N(A) = \{0\}$, yet $R(A) + N(A) = R(A)$ is dense and proper (`(n + 1)⁻¹ ∉ R(A)`), hence not closed.
   - Disproofs: `Papers.arxiv_2301_08471.exists_pencilClass_operatorAngle_lt_pi_not_isClosed_sup_range_ker` and `Papers.arxiv_2301_08471.not_lemma_closed_without_closed_range`.
   - Repaired theorems: `Papers.arxiv_2301_08471.disjoint_range_ker_of_operatorAngle_lt_pi` (range--kernel disjointness holds without closed range or completeness), `Papers.arxiv_2301_08471.isClosed_sup_range_ker_of_operatorAngle_lt_pi` (adding `IsClosed (A.range : Set X)`), and `Papers.arxiv_2301_08471.isClosed_sup_range_ker_iff_isClosed_range_of_operatorAngle_lt_pi`.

2. **Lemma  (`main.tex:214-217`, `arXiv:2301.08471v2`)**: The cited result ([drivyann1, Corollary 5.2]) requires uniform convexity; on the reflexive finite-dimensional Banach space $(\mathbb{C}^2, \lVert \cdot \rVert_\infty)$ (`Fin 2 → ℂ`), the oblique projection $P(z_0, z_1) = (z_0 - 3 z_1, 0)$ satisfies $\varphi_I(P) = \pi$ for every compatible semi-inner product $s$.
   - Disproofs: `Papers.arxiv_2301_08471.exists_isIdempotentElem_operatorAngle_one_eq_pi` and `Papers.arxiv_2301_08471.not_lemma_projection_without_uniformConvex`.
   - Repaired theorem: `Papers.arxiv_2301_08471.operatorAngle_one_lt_pi_of_isIdempotentElem` (adding `[UniformConvexSpace X]`).

3. **Theorem  (`main.tex:116-121`, proof `223-238`, `arXiv:2301.08471v2`)**:
   - *Necessity*: For the same oblique projection $P(z_0, z_1) = (z_0 - 3 z_1, 0)$ on $(\mathbb{C}^2, \lVert \cdot \rVert_\infty)$, $X = R(P) \oplus N(P)$ holds with closed $R(P)$, yet $\varphi_T(P) = \pi$ for every $T \in \mathcal{E}_P$, so $\Am(P) = \pi$.
   - *Sufficiency (`main.tex:232-237`)*: The printed backward proof restricts $T \in \mathcal{E}_A$ to $R(A)$, which is not guaranteed to be $T$-invariant (`T(N(A)) = N(A)` does not imply `T(R(A)) ⊆ R(A)`). Sufficiency holds on every complex Banach space (without uniform convexity) by descending $(A, T)$ to the quotient Banach space $X / N(A)$, which is $T$-invariant.
   - Disproofs: `Papers.arxiv_2301_08471.exists_isTopCompl_range_ker_generalizedAmplitude_eq_pi` and `Papers.arxiv_2301_08471.not_theorem_main_without_uniformConvex`.
   - Repaired theorems: Banach-space sufficiency without uniform convexity in `Papers.arxiv_2301_08471.isTopCompl_range_ker_of_generalizedAmplitude_lt_pi` and `Papers.arxiv_2301_08471.isCompl_range_ker_of_generalizedAmplitude_lt_pi`; uniformly convex necessity `Papers.arxiv_2301_08471.generalizedAmplitude_lt_pi_of_isTopCompl_range_ker`; and equivalence under `[UniformConvexSpace X]` in `Papers.arxiv_2301_08471.isTopCompl_range_ker_iff_generalizedAmplitude_lt_pi` and `Papers.arxiv_2301_08471.isCompl_range_ker_iff_generalizedAmplitude_lt_pi`.

4. **Corollary  and Remark (`main.tex:253-256`, `266-268`, `arXiv:2301.08471v2`)**: The statement omits `Q ≠ 0`. The zero operator $Q = 0$ is quasinilpotent with closed range $\{0\}$, yet $I \in \mathcal{E}_0$ gives $\Am(0) = \am(0) = 0 \neq \pi$. For $Q \neq 0$, the conclusion holds on every complex Banach space (without uniform convexity) via Banach-space sufficiency in Theorem .
   - Disproofs: `Papers.arxiv_2301_08471.generalizedAmplitude_zero_ne_pi_quasinilpotent` and `Papers.arxiv_2301_08471.not_corollary_quasinilpotent_without_ne_zero`.
   - Repaired theorems: `Papers.arxiv_2301_08471.generalizedAmplitude_eq_pi_of_quasinilpotent`, `Papers.arxiv_2301_08471.generalizedAmplitude_eq_pi_of_spectrum_subset_zero`, `Papers.arxiv_2301_08471.kreinAmplitude_eq_generalizedAmplitude_of_quasinilpotent` (holds for all closed-range quasinilpotents including `Q = 0`), and `Papers.arxiv_2301_08471.kreinAmplitude_eq_pi_of_quasinilpotent`.

5. **Invertible-operator Remark (`main.tex:241-247`, `arXiv:2301.08471v2`)**: The remark assumes only that $T$ is invertible and $\varphi_T(A) < \pi$, omitting $T(N(A)) = N(A)$ (needed for $T \in \mathcal{E}_A$) and commutation of $TS$ with the Mbekhta projection $P$. On `EuclideanSpace ℂ (Fin 2)`, $A(x_0, x_1) = (x_1, 0)$ and the unitary swap $T(x_0, x_1) = (x_1, x_0)$ satisfy $T^{-1} A$ is an orthogonal projection with $\varphi_I(T^{-1} A) \le \pi/2$ and $\varphi_T(A) \le \pi/2 < \pi$, yet $R(A) = N(A) \neq \{0\}$.
   - Disproofs: `Papers.arxiv_2301_08471.exists_isUnit_operatorAngle_lt_pi_not_isCompl` and `Papers.arxiv_2301_08471.not_remark_invertible_without_ker_map`.
   - Repaired theorem: `Papers.arxiv_2301_08471.isTopCompl_range_ker_of_isUnit_of_operatorAngle_lt_pi` (adding `A.ker.map (T : X →ₗ[ℂ] X) = A.ker`).

6. **Theorem  (`main.tex:286-289`, `arXiv:2301.08471v2`)**: The forward implication (`(T ^ n) x` converges pointwise $\implies \Am(I - T) < \pi$) inherits the uniform-convexity requirement from Theorem . On $(\mathbb{C}^2, \lVert \cdot \rVert_\infty)$, $T = I - P$ for the oblique projection $P$ of Note 2 satisfies $T^2 = T$ (so $T$ is asymptotically regular and $T^n \to T$ uniformly), yet $\Am(I - T) = \Am(P) = \pi$.
   - Disproofs: `Papers.arxiv_2301_08471.exists_tendsto_pow_generalizedAmplitude_eq_pi` and `Papers.arxiv_2301_08471.not_theorem_alt_without_uniformConvex`.
   - Repaired theorems: Banach-space backward direction without uniform convexity in `Papers.arxiv_2301_08471.tendsto_pow_projectionL_of_generalizedAmplitude_lt_pi` and `Papers.arxiv_2301_08471.tendsto_pow_of_generalizedAmplitude_lt_pi`; uniformly convex forward direction and equivalence `Papers.arxiv_2301_08471.generalizedAmplitude_one_sub_lt_pi_of_tendsto_pow` and `Papers.arxiv_2301_08471.tendsto_pow_iff_generalizedAmplitude_lt_pi`.

7. **Remark (a) after Theorem  (`main.tex:303`, `arXiv:2301.08471v2`)**: The text states that $T^n$ converges strongly to the projection onto $R(I - T)$ parallel to $N(I - T)$, whereas the proof (`main.tex:295-296`) sends $R(I - T)$ to $0$ and fixes $N(I - T)$, so the limit is the projection onto $N(I - T)$ parallel to $R(I - T)$ (refuted at $T = 0$ on any nontrivial complex Banach space).
   - Disproofs: `Papers.arxiv_2301_08471.exists_not_tendsto_pow_projectionL_range` and `Papers.arxiv_2301_08471.not_remark_alt_range_projection`.
   - Repaired limit target: `Papers.arxiv_2301_08471.tendsto_pow_projectionL_of_generalizedAmplitude_lt_pi`.

8. **Remark (b) after Theorem  (`main.tex:304`, `arXiv:2301.08471v2`)**: The remark asserts that $R(I - T)$ is closed if and only if convergence of $T^n$ is uniform (omitting bounded linear regularity / isolated eigenvalue $1$ in [badea, Theorem 4.1]). On `lp (fun _ : ℕ ↦ ℂ) 2`, the contraction $(Tx)_n = (-1 + (n + 2)^{-1}) x_n$ is asymptotically regular with invertible $I - T$ (closed range) and strong convergence $T^n x \to 0$, yet $\lVert T^n \rVert = 1$ fails to converge in operator norm.
   - Disproofs: `Papers.arxiv_2301_08471.exists_isClosed_range_one_sub_tendsto_pow_not_norm_tendsto` and `Papers.arxiv_2301_08471.not_remark_alt_uniform_convergence`.
   - Valid direction: `Papers.arxiv_2301_08471.isClosed_range_one_sub_of_tendsto_pow_norm`.
