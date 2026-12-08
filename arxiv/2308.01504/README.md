# New-type Quasirandom Groups and Applications (`arXiv:2308.01504`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Thang Pham and Boqing Xue, *"New-type Quasirandom Groups and Applications"*, covering all definitions, lemmas, propositions, theorems, corollaries, examples, and remarks in `main.tex` (868 compiled lines; no figures).

## Formalization Notes

The notes below record verified mathematical discrepancies observed in the compiled source `main.tex` (`arXiv:2308.01504`, Thang Pham and Boqing Xue, *"New-type Quasirandom Groups and Applications"*).

### 1. Proof-conclusion exponent in `Theorem \ref{group_gen_distance}` (`main.tex`, line 836)

- **Source location**: `main.tex`, Section 5, lines 834–836 (`\begin{proof}[Proof of Theorem \ref{group_gen_distance}]`).
- **Source claim**: After establishing
  $$|X_t X_t| \gg \min\{q|E|,\, q^{-4}|E|^4\} \gg q^{\min\{1+\alpha,\, 4(\alpha-1)\}} \gg q^{\min\{2-\alpha,\, 2\alpha-3\}} |X_t|$$
  for $|E| = q^\alpha$ with $\alpha \in (3/2, 2)$ and $|X_t| = (1+o(1)) |E|^2 / q \asymp q^{2\alpha - 1}$, line 836 concludes:
  > *"That is to say, we can take $\delta(\alpha)=\min\{2-\alpha,2\alpha-3\}>0$."*
- **Note**: Because $|X_t| \asymp q^{2\alpha - 1}$ rather than $q$, passing from $q^{\min\{2-\alpha,\, 2\alpha-3\}} |X_t|$ to $|X_t|^{1+\delta(\alpha)}$ requires dividing the $q$-exponent by $2\alpha - 1 \in (2, 3)$. The unnormalized exponent $\delta_0(\alpha) = \min\{2-\alpha,\, 2\alpha-3\}$ makes $|X_t|^{1+\delta_0(\alpha)} \asymp q^{(2\alpha - 1)(1 + \min\{2-\alpha,\, 2\alpha-3\})}$; in particular, for $\alpha = 7/4$ one has $\delta_0(7/4) = 1/4$ and $|X_t|^{5/4} \asymp q^{25/8} \gg q^3 \ge |G_0| \ge |X_t X_t|$, so $|X_t X_t| \gg |X_t|^{1 + \delta_0(\alpha)}$ does not hold uniformly as $q \to \infty$.
- **Counterexample in Lean**: `Papers.arxiv_2308_01504.erratum_proof_exponent_counterexample` (`Papers/arxiv_2308_01504/DistanceIncidenceGrowth.lean`) constructs, for every constant $C > 0$, an odd prime $p$, a subset $E \subseteq \mathbb{F}_p^2$ with $p^{7/4} \le |E| \le 2 p^{7/4}$, a nonzero $t \in \mathbb{F}_p^\times$, and a pair $(u_0, v_0) \in E^2$ of distance $t$ satisfying all hypotheses of `Theorem \ref{group_gen_distance}` such that
  $$|X_t X_t| < C \, |X_t|^{1 + \min\{2 - 7/4,\, 2(7/4) - 3\}}.$$
- **Proved statement repair**: The statement of `Theorem \ref{group_gen_distance}` (`main.tex`, lines 489–493) asserts only the existence of $\delta = \delta(\alpha) > 0$, which holds with the normalized exponent
  $$\delta(\alpha) = \frac{\min\{2 - \alpha,\, 2\alpha - 3\}}{2\alpha - 1} > 0,$$
  formalized as `Papers.arxiv_2308_01504.distanceGrowthExp` with strict positivity `distanceGrowthExp_pos` and normalized lower bounds `distanceMotions_rpow_growth` and `distanceMotions_rpow_growth_eq` (`Papers/arxiv_2308_01504/DistanceIncidenceGrowth.lean`).

## Source & Attribution

- **Title**: *New-type Quasirandom Groups and Applications*
- **Author(s)**: Thang Pham, Boqing Xue
- **Copyright**: Copyright © 2024 Thang Pham, Boqing Xue (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.01504 (`arXiv:2308.01504v3`); DOI: https://doi.org/10.1007/s00041-024-10118-7; Journal of Fourier Analysis and Applications (Rank #168)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes all 13 core mathematical items (1 definition, 2 lemmas, 9 theorems, 1 corollary) and 4 supporting examples/remarks from `main.tex` inside `namespace Papers.arxiv_2308_01504`. Asymptotic $\ll$ / $\gg$ bounds in the source are proved with explicit numerical constants (such as `1 / 2`, `27 / 256`, `1 / 3`, `81 / 512`, `1 / 8`, and `2 * √q * |E|`).
- **Note**: One proof-conclusion exponent discrepancy in `main.tex` (line 836, proof of `Theorem \ref{group_gen_distance}`) is documented with a compiling counterexample (`erratum_proof_exponent_counterexample`) and proved with the corrected exponent (`distanceGrowthExp`) in `## Formalization Notes`.

## Module Map

- [Papers/arxiv_2308_01504/](Papers/arxiv_2308_01504/): umbrella module importing and re-exporting all six submodules.
- [Basic.lean](Papers/arxiv_2308_01504/Basic.lean): semidirect product finiteness/cardinality (`fintype_card_semidirectProduct`), normal subgroup $\widetilde{N}$ and quotient isomorphism (`quotientRangeInlMulEquiv`), trivial-complement isomorphism (`mulEquivPUnit`), and the Type I / Type II representation dichotomy (`IsTypeI`, `IsTypeII`, `descendRep`, `isTypeI_iff_inl_eq_one`, `isIrreducible_comp_rightHom_iff`).
- [Quasirandom.lean](Papers/arxiv_2308_01504/Quasirandom.lean): Gowers `D`-quasirandomness (`IsQuasirandom`), reduction to irreducible families (`isQuasirandom_iff_irreducible`, `isQuasirandom_of_complete_family`), `((q - 1) / 2)`-quasirandomness of $\mathrm{SL}_2(\mathbb{F}_q)$ (`sl2_isQuasirandom`), $D$-quasirandomness on $N$ (`IsQuasirandomOn`, `isQuasirandomOn_iff_irreducible`, `isQuasirandomOn_of_complete_family`), restriction (`IsQuasirandomOn.of_comp`), Gowers lifting (`isQuasirandom_min`), and the $H = \{1\}$ equivalence (`isQuasirandomOn_punit_iff`).
- [SemidirectMixing.lean](Papers/arxiv_2308_01504/SemidirectMixing.lean): normalized group Fourier analysis and Hilbert–Schmidt Parseval identity (`probExp`, `innerFunc`, `normConv`, `finNormConv`, `normFourier`, `hsInner`, `innerFunc_eq_sum_hsInner`, `l2NormSq_eq_sum_hsNormSq`), semidirect mixing (`semidirect_mixing`), $L^2$-norm bounds (`semidirect_conv_l2_bounds`), multiplicative energy bounds (`Finset.mulEnergy`, `rightMulEnergy`, `semidirect_energy_bounds`), Cauchy–Schwarz support bound (`l1Norm_sq_mul_card_le_card_mul_l2NormSq`, `card_ge_card_mul_l1_sq_div_l2_sq`), semidirect product growth (`semidirect_product_growth`), and Gowers specializations (`gowers_mixing`, `gowers_product_free_card_le`, `gowers_product_free_card_le_rpow`, `gowers_product_growth`).
- [PlanarRigidMotion.lean](Papers/arxiv_2308_01504/PlanarRigidMotion.lean): quadratic character parameter (`epsChar`), $\mathrm{SO}_2(F)$ cyclicity and cardinality $Q = q - \varepsilon_q$ (`isCyclic_so2`, `card_so2`), planar rigid-motion group $G_0 = F^2 \rtimes \mathrm{SO}_2(F)$ (`RigidMotionGroup`, `rigidApply`), invertibility of $1 - h$ (`one_sub_isUnit_of_ne_one`), conjugacy classes (`card_conjClasses_rigidMotion`), representation classification (`rigidMotion_repn_classification`), quasirandomness of $G_0$ (`rigidMotion_isQuasirandomOn`), and quasirandomness of $G_1 = F^2 \rtimes \mathrm{SL}_2(F)$ (`sl2Affine_isQuasirandomOn`, `sl2Affine_isQuasirandom`).
- [RigidMotionApplications.lean](Papers/arxiv_2308_01504/RigidMotionApplications.lean): mixing and product growth on $G_0$ (`rigidMotion_mixing`, `rigidMotion_product_growth`), $\mathrm{SL}_2(F)$ cardinality and $G_1$ mixing/growth (`card_sl2`, `sl2Affine_mixing`, `sl2Affine_mixing_simplified`, `sl2Affine_product_growth`), sharpness subgroup (`exSubgroup`, `exFinset`, `ex1_growth_rhs_eq`), Fourier-bias product growth (`rigidMotion_product_growth_of_fourierBias`, `rigidMotion_product_growth_of_fourierBias_zero`, `rigidMotion_product_growth_of_fourierBias_all`), and exact Fourier evaluation (`ex2_fourier_eval`, `ex2_card_bad_indices`, `ex2_growth_sharp`).
- [DistanceIncidenceGrowth.lean](Papers/arxiv_2308_01504/DistanceIncidenceGrowth.lean): planar quadratic distance bridge onto `PlanarDistance.planarNormSq` and `PlanarDistance.planarDistCount` (`planarNormSq_rigidApply`), 2D Iosevich–Rudnev discrepancy and threshold bounds (`abs_planarDistCount_map_sub_le`, `planarDistCount_map_bounds_of_ge`), rigid-motion correspondence (`existsUnique_rigidApply_eq`, `distanceMotions`, `card_distanceMotions`), fiber energy bound (`rightMulEnergy_distanceMotions_le`), product growth (`distanceMotions_product_growth`, `distanceGrowthExp`, `distanceMotions_rpow_growth`, `distanceMotions_rpow_growth_eq`), non-vacuous witness over $\mathbb{F}_{17}$ (`distanceMotions_nonvacuous_witness`), and formalization note counterexample (`erratum_proof_exponent_counterexample`).

## Source-to-Lean Correspondence

| Compiled Source (`main.tex`) | Lean Declaration(s) | Module |
|:--- |:--- |:--- |
| Theorem `\ref{thm_Gowers}` / `\eqref{one}` (L190–196) & L197, `\eqref{eq_prodgrowth}` (L200–202) | `gowers_mixing`, `gowers_product_free_card_le`, `gowers_product_free_card_le_rpow`, `gowers_product_growth` | `SemidirectMixing` |
| `SL_2(\mathbb{F}_q)` bound (L205) | `sl2_isQuasirandom` | `Quasirandom` |
| Type I / Type II dichotomy (L242–263) | `quotientRangeInlMulEquiv`, `IsTypeI`, `IsTypeII`, `descendRep`, `isTypeI_iff_inl_eq_one`, `isIrreducible_comp_rightHom_iff` | `Basic` |
| Definition of $D$-quasirandom on $N$ (L265–270) | `IsQuasirandomOn`, `isQuasirandomOn_punit_iff` | `Quasirandom` |
| Theorem `\ref{thm_mixing}` (L273–286) | `semidirect_mixing` | `SemidirectMixing` |
| Theorem `\ref{thm_l_2}` (L300–309) | `semidirect_conv_l2_bounds` | `SemidirectMixing` |
| Corollary (L322–327) | `semidirect_energy_bounds` | `SemidirectMixing` |
| Lemma `\ref{lem}` (L665–678) & Theorem `\ref{thm_lowbound_XY}` (L332–341) | `l1Norm_sq_mul_card_le_card_mul_l2NormSq`, `card_ge_card_mul_l1_sq_div_l2_sq`, `semidirect_product_growth` | `SemidirectMixing` |
| Lemma `\ref{lem_invertible}` (L711–731) | `one_sub_isUnit_of_ne_one` | `PlanarRigidMotion` |
| Theorem `\ref{thm_repn_dim_H0}` (L391–393, proof L745–781) | `rigidMotion_repn_classification`, `rigidMotion_isQuasirandomOn` | `PlanarRigidMotion` |
| Remark `\ref{rm2}` (L394–396) | `sl2Affine_isQuasirandomOn`, `sl2Affine_isQuasirandom` | `PlanarRigidMotion` |
| Theorem `\ref{thm_mixing_G0}` / `\eqref{eq1new}` (L405–414) | `rigidMotion_mixing` | `RigidMotionApplications` |
| Theorem `\ref{thm_lowXY_G0}` / `\eqref{eq2new}` (L416–421) | `rigidMotion_product_growth` | `RigidMotionApplications` |
| Example `\ref{ex1}` (L428–457) | `exSubgroup`, `exFinset`, `exFinset_mul_self`, `card_exFinset`, `card_exFinset_triples`, `card_exFinset_rightTriples`, `rightMulEnergy_exFinset`, `ex1_growth_rhs_eq` | `RigidMotionApplications` |
| Remark after `\ref{ex1}` (L458–460) | `card_sl2`, `sl2Affine_mixing`, `sl2Affine_mixing_simplified`, `sl2Affine_product_growth` | `RigidMotionApplications` |
| Theorem `\ref{thm_bias}` (L464–474, proof L790–813) | `rigidMotion_product_growth_of_fourierBias`, `rigidMotion_product_growth_of_fourierBias_zero`, `rigidMotion_product_growth_of_fourierBias_all` | `RigidMotionApplications` |
| Example `\ref{ex2}` (L815–826) | `ex2_fourier_eval`, `ex2_card_bad_indices`, `ex2_growth_sharp` | `RigidMotionApplications` |
| Distance setup & Iosevich–Rudnev (L482–486) | `planarNormSq_rigidApply`, `abs_planarDistCount_map_sub_le`, `planarDistCount_map_bounds_of_ge`, `existsUnique_rigidApply_eq`, `distanceMotions`, `card_distanceMotions` | `DistanceIncidenceGrowth` |
| Theorem `\ref{group_gen_distance}` (L489–493, proof L828–837) | `rightMulEnergy_distanceMotions_le`, `distanceMotions_product_growth`, `distanceGrowthExp`, `distanceMotions_rpow_growth`, `distanceMotions_rpow_growth_eq` | `DistanceIncidenceGrowth` |

## Verification

To build and verify axioms on the full formalization:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2308_01504'
```
