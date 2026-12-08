# Formalization of arXiv:2302.03748 — *Product-free sets in the free group*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Product-free sets in the free group*
- **Author(s)**: Miquel Ortega, Juanjo Rué, Oriol Serra
- **Copyright**: Copyright © 2023 Miquel Ortega, Juanjo Rué, Oriol Serra (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.03748 (`arXiv:2302.03748v2`); DOI: https://doi.org/10.1112/mtk.12255; *Mathematika*, Volume 70, Issue 3, July 2024, Paper e12255
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

- **Source file**: `kproductfree.tex` (`arXiv:2302.03748`)
- **Entry module**: `Papers/arxiv_2302_03748/` (`Papers.arxiv_2302_03748`, with sub-namespaces `FG` and `FS`)
- **Shared `PaperLib` module**: `PaperLib.Combinatorics.Additive.ProductFree`
- **Reused upstream foundations**:
  - `PaperLib.GroupTheory.FreeGroup.CentralTree` (word-metric spheres, balls, and prefix counts on `FreeGroup α`)
  - `TauCeti.GroupTheory.FreeGroup.Reduce` & `TauCeti.GroupTheory.FreeGroup.CyclicallyReduced` (reduced-word and cyclic-reduction calculus)
- **Verification**: Complete formalization of all compiled theorems, propositions, lemmas, tightness constructions, and the open conjecture (stated as a named `Prop` predicate) with `0` errors, `0` warnings, and `0` `sorry`s, verified strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Mathematical Overview & Highlights

1. **Layer Measures, Upper Densities & Endpoint Subsemigroups (`LayerMeasure.lean`)**:
   - Constructs decidability-free reduced words `FG.reducedWord`, word length `FG.wordLen`, spheres `FG.sphereSet`, balls `FG.ballSet`, the layer measure `FG.layerMeasure` ($\mu(\{w\}) = |\mathcal{F}(|w|)|^{-1}$), the sphere-product constant `FG.layerRatioConst` ($M = \frac{2|\mathcal{A}|}{2|\mathcal{A}| - 1}$), and the exact sphere-product identity `FG.natCard_sphereSet_mul_eq`.
   - Defines relative and absolute upper asymptotic densities (`FG.relUpperLayerDensity`, `FG.upperLayerDensity`), dense subsets (`FG.IsDenseSubset`), the signed alphabet $\mathcal{A} \cup \mathcal{A}^{-1}$ (`FG.signedAlphabet`), endpoint subsemigroups $\mathcal{F}^{xy}$ (`FG.endpointSubsemigroup`), and right cones $w\mathcal{F}^{xy}$ (`FG.coneSet`), proving no-cancellation multiplication and density of every right cone (`FG.isDenseSubset_coneSet`) over any nonempty finite alphabet.
   - Builds the parallel layer-measure, density, cancellation, and right-cone infrastructure on `FreeSemigroup α` (`FS.*`).
2. **Endpoint Subsemigroup Bounds & $\varepsilon$-Regularity (`SemigroupBound.lean`)**:
   - Establishes two-sided product-set layer-measure estimates, the repaired asymptotic product identity `FG.tendsto_layerMeasure_real_mul_div_ballSet_sub`, and iterated lower bounds for $(W \cdot)^j A$ inside $\mathcal{F}^{xy}$ ($x \ne y^{-1}$).
   - Proves Lemma  in both its sharp $M \cdot \mu(W)$ form (`FG.relUpperLayerDensity_le_of_hasUniqueMulProductsIn`) and its literal printed $\mu(W) / M$ form (`FG.relUpperLayerDensity_le_div_layerRatioConst_of_hasUniqueMulProductsIn`).
   - Formalizes $\varepsilon$-regularity in right cones (`FG.IsEpsRegular`), the length-gap + divisor-freeness criterion for unique products in $w\mathcal{F}^{xy}$ (handling $w = 1$ via divisor-freeness against $w\mathcal{F}^{xy} \setminus \{1\}$), Lemma  (`FG.relUpperLayerDensity_coneSet_mul_geom_le`) via finite-step layer accumulation, and Proposition  (`FG.relUpperLayerDensity_endpointSubsemigroup_le` and `FG.relUpperLayerDensity_endpointSubsemigroup_diff_one_le`) via density increment.
3. **Free Semigroup $1 / k$ Bound & Sharpness (`FreeSemigroupBound.lean`)**:
   - Proves Theorem  (`FS.upperLayerDensity_le_inv_of_isStronglyMulFree`) for every finite alphabet $\alpha$ (including empty alphabets) and every $k \ge 2$ by carrying out the $M = 1$ right-cone $\varepsilon$-regularity and density-increment argument directly on `FreeSemigroup α`.
   - Exhibits the sharp tightness witness `FS.lengthModOneSet α k = {w | w.length % k = 1}` attaining exact upper asymptotic density $1 / k$ (`FS.upperLayerDensity_lengthModOneSet`) together with the non-vacuity witness `FS.nonvacuity_upperLayerDensity_le_inv_of_isStronglyMulFree`.
4. **Free Group Tightness Construction (`Tightness.lean`)**:
   - Formalizes the signed generator-count homomorphism `FG.signedCountMod x k` and extremal set `FG.congrOneModSet x k` ($\#_x(w) - \#_{x^{-1}}(w) \equiv 1 \pmod k$), verifying strong $k$-product-freeness (`FG.isStronglyMulFree_congrOneModSet`) and $k$-product-freeness at modulus $\rho(k)$ (`FG.isKMulFree_congrOneModSet_leastNonDivisorPred`).
   - Proves exact attainment `FG.upperLayerDensity (FG.congrOneModSet x k) = 1 / k` (`FG.upperLayerDensity_congrOneModSet`) for every finite alphabet $\alpha$, generator $x \in \alpha$, and $k \ge 2$: directly by cyclic counting for $|\alpha| = 1$, and for $|\alpha| \ge 2$ via finite Fourier inversion on spheres paired with a 3-step complex contraction of the last-letter character-sum recurrence and Cesàro averaging.
5. **Cyclically Reduced Reduction, Main Theorems & Conjecture (`Main.lean`)**:
   - Formalizes the unique cyclically reduced conjugation partition of $\mathcal{F} \setminus \{1\}$ into pieces `FG.conjPiece w x y`, proving product-freeness transfer under conjugation by $w^{-1}$, exact measure scaling by $(2|\alpha| - 1)^{-2|w|}$, empty/geometric tail decay for $|w| > \ell_0$, and finite-prefix summation from Proposition .
   - Proves Theorem  (`FG.upperLayerDensity_le_inv_of_isStronglyMulFree`) and Theorem  (`FG.upperLayerDensity_le_half_of_isMulFree`) for all finite alphabets $\alpha$ (`[Finite α]`, decidability-free).
   - Formalizes Conjecture  as `Prop` predicates (`FG.KProductFreeDensityConjectureAt`, `FG.KProductFreeDensityConjecture`) under standard Lean axioms, proves its $k = 2$ case (`FG.kProductFreeDensityConjectureAt_two`), and provides intended-domain non-vacuity and hypothesis-sharpness witnesses on the non-abelian free group `FreeGroup (Fin 2)`.

## Source-to-Lean Correspondence

| Paper Item (`kproductfree.tex`) | Lean Module(s) | Key Declarations (in `Papers.arxiv_2302_03748`) |
| :--- | :--- | :--- |
| Sec. 1, Eq.  & upper density (lines 65–80) | `LayerMeasure.lean` | `FG.layerMeasure`, `FG.layerMeasure_real_singleton_eq`, `FG.upperLayerDensity`, `FG.upperLayerDensity_eq_limsup_Icc` |
| Sec. 1, Thm.  (lines 81–87) | `Main.lean` | `FG.upperLayerDensity_le_half_of_isMulFree`, `FG.exists_isMulFree_upperLayerDensity_eq_half`, `FG.nonvacuity_upperLayerDensity_le_half_of_isMulFree` |
| Sec. 1, Thm.  &  (lines 89–103) | `Main.lean`, `ProductFree.lean` | `Set.IsKMulFree`, `Set.IsStronglyMulFree`, `FG.upperLayerDensity_le_inv_of_isStronglyMulFree`, `FG.nonvacuity_upperLayerDensity_le_inv_of_isStronglyMulFree` |
| Sec. 1, Tightness remark (lines 105–110) | `Tightness.lean`, `Main.lean` | `FG.signedCountMod`, `FG.signedCountMod_eq_count_sub`, `FG.congrOneModSet`, `FG.mem_congrOneModSet_iff_count_sub`, `FG.isStronglyMulFree_congrOneModSet`, `FG.upperLayerDensity_congrOneModSet`, `FG.nonvacuity_congrOneModSet` |
| Sec. 1 & 4, Thm.  (lines 125–138, 784–790) | `LayerMeasure.lean`, `FreeSemigroupBound.lean` | `FS.layerMeasure`, `FS.upperLayerDensity`, `FS.upperLayerDensity_le_inv_of_isStronglyMulFree`, `FS.upperLayerDensity_lengthModOneSet`, `FS.nonvacuity_upperLayerDensity_le_inv_of_isStronglyMulFree` |
| Sec. 2, Endpoint subsemigroups & Prop.  (lines 153–180) | `LayerMeasure.lean`, `SemigroupBound.lean` | `FG.signedAlphabet`, `FG.endpointSubsemigroup`, `FG.relUpperLayerDensity`, `FG.relUpperLayerDensity_endpointSubsemigroup_le`, `FG.relUpperLayerDensity_endpointSubsemigroup_diff_one_le`, `FG.nonvacuity_relUpperLayerDensity_endpointSubsemigroup_le` |
| Sec. 2, Reduction proof  (lines 224–357) | `Main.lean` | `FG.IsAdmissibleConjTriple`, `FG.conjPiece`, `FG.existsUnique_isAdmissibleConjTriple_mem_conjPiece`, `FG.layerMeasure_real_inter_ballSet_of_subset_conjPiece`, `FG.exists_tail_conjPiece_layerMeasure_real_le`, `FG.eventually_finite_conjPiece_layerMeasure_real_le` |
| Sec. 3, Lemma  &  (lines 382–491) | `LayerMeasure.lean`, `SemigroupBound.lean` | `FG.layerRatioConst`, `FG.natCard_sphereSet_mul_eq`, `FG.IsDenseSubset`, `Set.HasUniqueMulProductsIn`, `FG.layerMeasure_real_mul_inter_ballSet_le`, `FG.layerMeasure_real_mul_inter_ballSet_ge`, `FG.tendsto_layerMeasure_real_mul_div_ballSet_sub`, `FG.relUpperLayerDensity_le_of_hasUniqueMulProductsIn`, `FG.relUpperLayerDensity_le_div_layerRatioConst_of_hasUniqueMulProductsIn`, `FG.nonvacuity_relUpperLayerDensity_le_of_hasUniqueMulProductsIn` |
| Sec. 3, $\varepsilon$-regularity  & Lemma  (lines 603–736) | `LayerMeasure.lean`, `SemigroupBound.lean` | `FG.coneSet`, `FG.isDenseSubset_coneSet`, `FG.IsEpsRegular`, `FG.hasUniqueMulProductsIn_coneSet_of_isMulDivisorFreeIn`, `FG.relUpperLayerDensity_coneSet_mul_geom_le`, `FG.nonvacuity_relUpperLayerDensity_coneSet_mul_geom_le` |
| Sec. 4, Conjecture  & $\rho(k)$ (lines 792–806) | `ProductFree.lean`, `Tightness.lean`, `Main.lean` | `Nat.leastNonDivisorPred`, `FG.KProductFreeDensityConjectureAt`, `FG.KProductFreeDensityConjecture`, `FG.kProductFreeDensityConjectureAt_two`, `FG.isKMulFree_congrOneModSet_leastNonDivisorPred`, `FG.upperLayerDensity_congrOneModSet_leastNonDivisorPred`, `FG.exists_isKMulFree_four_upperLayerDensity_gt_quarter` |

## Formalization Notes

All compiled theorem, proposition, and lemma statements (, , , , , and ) in `kproductfree.tex` (`arXiv:2302.03748`, submitted 2023-02-07, updated 2024-04-15; published in *Mathematika* 70 (2024), e12255) hold as stated. One intermediate Section 3 constant factor has a repairable arithmetic inversion (Case 1):

- **Sphere-product constant inversion ($M$ vs. $1/M$) (`kproductfree.tex`, lines 385–388,  at lines 460–476, line 587, and line 733)**:
  - **Printed claim**: Writing $M = \frac{2|\mathcal{A}|}{2|\mathcal{A}| - 1} > 1$, lines 385–388 write $|\mathcal{F}(i)||\mathcal{F}(j)| = |\mathcal{F}(i+j)| / M$, and  (lines 460–476) consequently writes $\Pr(\alpha \in W \cdot A) = (\mu(W)/M)\Pr(\alpha \in A) + o(1)$. The same inversion appears in the proof-internal steps at line 587 ($\lim \mu(W_i) \ge M$) and line 733 (root $x = Md / (d + 2\varepsilon)$).
  - **Counterexamples (verified under standard Lean axioms)**:
    - `Papers.arxiv_2302_03748.FG.natCard_sphereSet_mul_ne_div_layerRatioConst` and `Papers.arxiv_2302_03748.FG.erratum_sphereSet_mul_div_layerRatioConst_fin2` refute $|\mathcal{F}(i)||\mathcal{F}(j)| = |\mathcal{F}(i+j)| / M$ for all $i, j \ge 1$ over any nonempty finite alphabet and explicitly on `FreeGroup (Fin 2)`.
    - `Papers.arxiv_2302_03748.FG.erratum_product_WA_div_layerRatioConst_fin2` refutes the printed $1/M$ asymptotic factor in  on `FreeGroup (Fin 2)` with $x = \mathrm{of}(0)$, $\mathcal{H} = \mathcal{F}^{xx}$, and $W = \{x\}$.
    - `Papers.arxiv_2302_03748.FG.layerRatioConst_mul_layerMeasure_real_le_one_of_hasUniqueMulProductsIn` and `Papers.arxiv_2302_03748.FG.layerMeasure_real_lt_layerRatioConst_of_hasUniqueMulProductsIn` prove $M \cdot \mu(W) \le 1$, hence $\mu(W) \le 1/M < M$, refuting $\lim \mu(W_i) \ge M$ at line 587.
  - **Sharp repair and downstream preservation**:
    - The exact sphere-product identity is $|\mathcal{F}(i)||\mathcal{F}(j)| = M|\mathcal{F}(i+j)|$ (`Papers.arxiv_2302_03748.FG.natCard_sphereSet_mul_eq`), and the repaired asymptotic product formula has factor $M \cdot \mu(W)$ (`Papers.arxiv_2302_03748.FG.tendsto_layerMeasure_real_mul_div_ballSet_sub`).
    - Because $M > 1$ implies $\mu(W)/M < M \cdot \mu(W)$, Lemma  holds in both the sharp $M \cdot \mu(W)$ form (`Papers.arxiv_2302_03748.FG.relUpperLayerDensity_le_of_hasUniqueMulProductsIn`) and the literal printed $\mu(W)/M$ form (`Papers.arxiv_2302_03748.FG.relUpperLayerDensity_le_div_layerRatioConst_of_hasUniqueMulProductsIn`), and all downstream results ( and ) hold unconditionally with the repaired factor $M$.

## Module Breakdown

| Module | Lines |
| :--- | ---: |
| `PaperLib/Combinatorics/Additive/ProductFree.lean` | 918 |
| `Papers/arxiv_2302_03748/LayerMeasure.lean` | 1,310 |
| `Papers/arxiv_2302_03748/SemigroupBound.lean` | 1,394 |
| `Papers/arxiv_2302_03748/FreeSemigroupBound.lean` | 988 |
| `Papers/arxiv_2302_03748/Tightness.lean` | 989 |
| `Papers/arxiv_2302_03748/Main.lean` | 999 |
| `Papers/arxiv_2302_03748/` | 129 |
| **Total (`Papers/arxiv-2302.03748*`)** | **5,809** |
| **Total including shared `PaperLib` module** | **6,727** |
