# Classifying Linear Matrix Inequalities via Abstract Operator Systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Classifying Linear Matrix Inequalities via Abstract Operator Systems*
by Martin Berger, Tom Drescher, and Tim Netzer (`arXiv:2301.11054v1`, *Linear Algebra and its Applications* 682, 2024, DOI: `https://doi.org/10.1016/j.laa.2023.10.027`).

## Scope & Overview

Every compiled definition, remark, theorem, proposition, corollary, and example in `OSaNRfinal.tex` is formalized in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with sharp clarifications and repairs for the two unguarded literal hypotheses noted below.

### Reusable Operator-System Foundations (`PaperLib/Analysis/OperatorSystem/`)

Paper-independent definitions and theorems are organized in `PaperLib/Analysis/OperatorSystem/`:

- `PaperLib.Analysis.OperatorSystem.Defs`: abstract operator systems (`OperatorSystemOrder`), concrete Hilbert-space realizations (`IsRealization`), free spectrahedra (`IsFreeSpectrahedron`), free numerical ranges (`IsFreeNumericalRange`), single-generator reduction, coordinate equivalences, spectrahedral cones, and kernel-splitting unital normalization.
- `PaperLib.Analysis.OperatorSystem.Basic`: coordinate free spectrahedra (`freeSpectrahedron`), coordinate free numerical ranges (`freeNumericalRange`), joint numerical range convex-hull slice identity, and extremal systems `smallestOver` and `largestOver`.
- `PaperLib.Analysis.OperatorSystem.Duality`: Effros–Winkler separation (`exists_freeSpectrahedron_separating`, `sInf_freeSpectrahedra_eq`) and the finite-dimensional Choi–Effros realization theorem (`exists_realization`).
- `PaperLib.Analysis.OperatorSystem.FreeDuality`: free conic dual (`freeDual`), biduality, duality between `smallestOver` and `largestOver`, duality between `freeSpectrahedron` and `freeNumericalRange`, and Helton–Klep–McCullough containment (`freeSpectrahedron_le_tfae`).
- `PaperLib.Analysis.OperatorSystem.FreeShadow` and `ShadowDuality`: coordinate free spectrahedral shadows (`IsFreeSpectrahedralShadow`), salience-sharp dual-shadow representation (`isFreeSpectrahedralShadow_freeDualShadow_iff_salient`), and duality closure (`IsFreeSpectrahedralShadow.freeDual`, `isFreeSpectrahedralShadow_freeNumericalRange`).
- `PaperLib.Analysis.OperatorSystem.Polyhedral` and `PolyhedralSystem`: polyhedral and simplex cones (`IsPolyhedralCone`, `IsSimplexCone`), Bhardwaj–Rostalski–Sanyal facet block-splitting, Fritz–Netzer–Thom criteria for `largestOver` and `smallestOver`, and strictly stronger LMI chains.
- `PaperLib.Analysis.OperatorSystem.MatrixIsometry`, `MatrixIsometryCayley`, and `SmallMatrixIsometry`: unital Hermitian order isomorphisms (`IsHermitianOrderIso`), equivalence with C⋆-spectral-norm isometries, easy matrix isometries (`IsEasyMatrixIsometry`, witnessed positively by `isEasyMatrixIsometry_id` / `exists_unitary_all_rankOne_and_rankTwo_id_two`), TFAE characterization, and Cheung–Li–Poon $r \le 2d - 2$ rigidity (`isEasyMatrixIsometry_of_le_two_mul_sub_two`).

### Paper Formalization (`Papers/arxiv_2301_11054/`)

All paper-specific declarations live inside `namespace Papers.arxiv_2301_11054` under `Papers/arxiv_2301_11054/`:

- `Papers.arxiv_2301_11054.OperatorSystems`: Section 2 preliminaries, Choi–Effros realization, Effros–Winkler separation, extremal systems, free duality, Helton–Klep–McCullough containment, and free spectrahedral shadows (including the non-salient shadow counterexample and salience-repaired shadow duality).
- `Papers.arxiv_2301_11054.GeneralCones`: Section 3.1 LMI classification and Section 3.2 general-cone interior coverage (Theorem 3.1) and spectrahedral containment (Proposition 3.2), with `d = 3` non-vacuity witnesses (`nonvacuity_generalCones_classification`, `nonvacuity_generalCones_gencon`).
- `Papers.arxiv_2301_11054.PolyhedralCones`: Section 3.3 polyhedral LMI chains, facet block-splitting, nonnegative-orthant LMI classification, and the `regPolyCone 4` non-simplicial witness (`not_isSimplexCone_regPolyCone_four`, `nonvacuity_polyhedralCones_chain`).
- `Papers.arxiv_2301_11054.CircularConeGeometry`, `CircularConeAndoBound`, `CircularConeDilation`, and `CircularCone`: the 3D circular cone $D$, Ando dilation for $\mathcal{C}(D)^{\mathrm{lrg}}$, $\mathcal{C}(D)^{\mathrm{sml}} = \mathcal{S}(I_2, M_1, M_2)$, inclusion classification, counterexamples to the unguarded equality claims, and sharp repaired equality criteria.
- `Papers.arxiv_2301_11054.CircularConeDeriv`, `CircularConeHierarchy`, and `CircularConeAntichain`: Kummer's derivative factorization (Proposition 3.7), Sanyal's LMI sequence, interior coverage and the explicit non-spectrahedral level-2 point, infinite weaker-LMI sequence, and explicit pairwise-incomparable LMI antichain.
- `Papers.arxiv_2301_11054.PsdCone` and `PsdConeExample`: $\mathrm{Psd}_d$ and $\mathrm{Psd}_d^\Gamma$, mutual free duality, $d = 1$ uniqueness, small-size rigidity (Theorem 3.10), characterization of easy matrix isometries (Theorem 3.11), and the Cheung–Li–Poon non-easy example with level-2 affine sections.

## Formalization Notes

1. **Dual of a free spectrahedral shadow — salience / properness condition (Theorem 2.8, `OSaNRfinal.tex:143-148`, `arXiv:2301.11054v1`)**:
   The paper defines a free spectrahedral shadow by coordinatewise projection $\pi_{\mathrm{fr}}(\mathcal{S}(M_1, \dots, M_d, N_1, \dots, N_e))$ from a regular free spectrahedron on $\mathbb{C}^{d+e}$ and states unconditionally that its free dual is again a free spectrahedral shadow. When the projected level-1 cone is not salient, its dual cone is not solid and hence cannot form an abstract operator system or a free spectrahedral shadow of a regular free spectrahedron: `Papers.arxiv_2301_11054.not_freeDualShadow_always_shadow` refutes the literal unguarded statement using `erratum1Tuple = ![diag(1, -1), I_2]` (with regularity witness `exists_regular_freeSpectrahedron_for_dualshadow` and level-1 dual collapse `freeDualShadowSet_erratum1_one`). Adding the sharp necessary and sufficient condition that the closed level-1 shadow is salient—or assuming the shadow is an abstract operator system `OperatorSystemOrder` (which enforces properness by Definition 2.1)—restores the theorem in full (`isFreeSpectrahedralShadow_freeDualShadow_iff_salient`, `freeDual_freeSpectrahedralShadow_of_salient`, `freeDual_isFreeSpectrahedralShadow`), while `freeNumericalRange_isFreeSpectrahedralShadow` holds unconditionally. All downstream results (including Theorem 3.1(ii), `interior_largestOver_subset_iUnion_freeSpectrahedralShadow`) hold under this repaired formulation.

2. **Circular cone LMI equality and boundary-ray criteria (Theorem 3.5(ii), `OSaNRfinal.tex:220-226`, `arXiv:2301.11054v1`)**:
   Theorem 3.5(ii) states two sufficiency conditions for $\mathcal{S}_1(N_0, N_1, N_2) = D$ over arbitrary $N_0, N_1, N_2 \in \mathrm{Her}_n(\mathbb{C})$:
   - *Unguarded rank-$(n-1)$ converse*: existence of a factorization `HasCircularPQDecomp (n - 1) N₀ N₁ N₂` does not force $\mathcal{S}_1(N_0, N_1, N_2) = D$ if $N_0$ is allowed to be singular (`Papers.arxiv_2301_11054.not_thm_circcone_ii_converse_literal`, witnessed at $n = 2$ by $N_0 = \mathrm{diag}(1, 0)$, $N_1 = N_2 = 0$). Assuming $n \ge 1$ and $N_0 \succ 0$ gives the exact equivalence `Papers.arxiv_2301_11054.circularCone_eq_spectrahedralCone_iff_exists_PQ_of_posDef` (with non-vacuity witness `nonvacuity_circularCone_posDef`), while the forward implication `exists_PQ_sub_one_of_circularCone_eq` holds unconditionally.
   - *Unguarded $(n + 1)$-boundary-rays sufficiency*: even when $N_0 \succ 0$, having at least $n + 1$ rays of $D$ in $\partial \mathcal{S}_1(N_0, N_1, N_2)$ does not imply $\mathcal{S}_1(N_0, N_1, N_2) = D$ unless $D \subseteq \mathcal{S}_1(N_0, N_1, N_2)$ holds (`Papers.arxiv_2301_11054.not_thm_circcone_ii_rays_literal`, witnessed at $n = 2$ by $N_0 = I_2$, $N_1 = 2 M_1$, $N_2 = 0$, whose boundary contains four unit-circle rays of $D$ while $(1, 1, 0) \notin \mathcal{S}_1(N_0, N_1, N_2)$). Including the inclusion hypothesis $D \subseteq \mathcal{S}_1(N_0, N_1, N_2)$ alongside $n + 1$ unit-circle boundary rays yields both the rank-$(n-1)$ factorization (`exists_PQ_sub_one_of_boundary_rays`) and the equality $\mathcal{S}_1(N_0, N_1, N_2) = D$ (`circularCone_eq_spectrahedralCone_of_subset_and_boundary_rays`) without requiring $N_0 \succ 0$.

## Statement Coverage

| Source item (`OSaNRfinal.tex`) | Lean declaration(s) in `Papers.arxiv_2301_11054` |
|---|---|
| Def 2.1, Choi–Effros realization (`L64-78`) | `OperatorSystemOrder`, `choi_effros_realization` |
| Def 2.2, Rem 2.3–2.4 (`L81-96`) | `isFreeSpectrahedron_iff_exists_freeSpectrahedron`, `freeSpectrahedron_levelOne`, `blockDiag_mem_iff`, `isFreeNumericalRange_iff_single_generator`, `freeNumericalRange_single_generator`, `freeNumericalRange_le_iff_gen`, `jointNumericalRange_slice_eq_convexHull` |
| Thm 2.5 (`L99-100`) | `exists_separating_freeSpectrahedron`, `abstractOperatorSystem_eq_iInter_freeSpectrahedra` |
| Sec 2.3 extremal systems (`L102-111`) | `levelOne_smallestOver`, `levelOne_largestOver`, `smallestOver_le_of_levelOne_le`, `le_largestOver_of_levelOne_le`, `smallestOver_le_largestOver` |
| Thm 2.6 (`L115-124`) | `freeDual_cone`, `isRegular_freeDualCone`, `freeDual_freeDual_eq`, `freeDual_smallestOver_eq`, `freeDual_largestOver_eq`, `freeDual_freeSpectrahedron_eq`, `freeDual_freeNumericalRange_eq`, `freeDual_freeSpectrahedron_le_iff` |
| Thm 2.7 (`L129-136`) | `freeSpectrahedron_containment_tfae` |
| Thm 2.8 (`L146-148`) | `not_freeDualShadow_always_shadow`, `exists_regular_freeSpectrahedron_for_dualshadow`, `freeDualShadowSet_erratum1_one`, `isFreeSpectrahedralShadow_freeDualShadow_iff_salient`, `freeDual_freeSpectrahedralShadow_of_salient`, `freeDual_isFreeSpectrahedralShadow`, `freeNumericalRange_isFreeSpectrahedralShadow` |
| Sec 3.1 classification (`L154-166`) | `weakest_lmi_of_largestOver_eq_freeSpectrahedron`, `strongest_lmi_of_smallestOver_eq_freeSpectrahedron`, `isFreeSpectrahedron_largestOver_iff_polyhedral`, `isFreeSpectrahedron_smallestOver_iff_simplex_of_polyhedral`, `largestOver_eq_diagonal_freeSpectrahedron_of_polyhedral`, `exists_strictly_stronger_lmi_sequence`, `nonvacuity_generalCones_classification` |
| Thm 3.1 (`L170-175`) | `interior_largestOver_subset_iUnion_freeNumericalRange`, `interior_largestOver_subset_iUnion_freeSpectrahedralShadow`, `nonvacuity_generalCones_gencon` |
| Prop 3.2 (`L184-187`) | `subset_spectrahedralCone_iff_mem_largestOver_dual` |
| Cor 3.3 (`L198-200`) | `exists_infinite_lmi_chain_of_polyhedral_not_simplex`, `not_isSimplexCone_regPolyCone_four`, `nonvacuity_polyhedralCones_chain` |
| Facet block-splitting (`L202-203`) | `facet_blockDiagSplit`, `unitary_facet_blockDiagSplit` |
| Prop 3.4 (`L205-210`) | `nonnegOrthant_subset_spectrahedralCone_iff`, `nonnegOrthant_eq_spectrahedralCone_iff` |
| Sec 3.4 $\mathcal{C}(D)^{\mathrm{sml}}$ (`L216-218`) | `circularCone`, `circularPauliTuple`, `spectrahedralCone_circularPauliTuple`, `smallestOver_circularCone_eq_freeSpectrahedron` |
| Thm 3.5 (`L220-226`) | `circularCone_subset_spectrahedralCone_iff_exists_PQ`, `not_thm_circcone_ii_converse_literal`, `not_thm_circcone_ii_rays_literal`, `exists_PQ_sub_one_of_circularCone_eq`, `exists_PQ_sub_one_of_boundary_rays`, `circularCone_eq_spectrahedralCone_iff_exists_PQ_of_posDef`, `circularCone_eq_spectrahedralCone_of_subset_and_boundary_rays`, `nonvacuity_circularCone_posDef` |
| Thm 3.6 (`L247-252`) | `mem_largestOver_circularCone_iff_exists_pauliM3` |
| Prop 3.7 (`L268-270`, Fig. 1) | `pderiv_regPolyProd_factorization` |
| Thm 3.8 (`L283-288`) | `interior_largestOver_circularCone_subset_iUnion_freeSpectrahedron`, `smallestOver_circularCone_eq_iInter_freeNumericalRange`, `nonSpecCircularPoint_mem_largestOver`, `nonSpecCircularPoint_not_mem_freeSpectrahedron`, `not_exists_finite_maximal_freeSpectrahedra_circularCone` |
| Cor 3.9 (`L301-302`) | `exists_weaker_lmi_sequence_circularCone`, `exists_antichain_lmi_sequence_circularCone` |
| Sec 3.5 $d=1$ uniqueness (`L305-309`) | `psdSystem`, `pptSystem`, `freeDual_psdSystem_eq_pptSystem`, `freeDual_pptSystem_eq_psdSystem`, `pptSystem_one_eq_psdSystem`, `largestOver_psdCone_one_eq_psdSystem`, `smallestOver_psdCone_one_eq_psdSystem`, `eq_psdSystem_one_of_levelOne_eq` |
| Thm 3.10 (`L310-316`) | `freeSpectrahedron_over_psdCone_le_psd_or_ppt`, `psd_or_ppt_le_freeNumericalRange_over_psdCone`, `psd_or_ppt_le_freeNumericalRange_two_mul_sub_two`, `psd_or_ppt_le_of_generated_at_level`, `psd_or_ppt_le_of_generated_two_mul_sub_two` |
| Thm 3.11 (`L326-333`) | `easyMatrixIsometry_tfae_operatorSystem`, `easyMatrixIsometry_of_cstarNorm_eq_tfae` |
| Ex 3.12 (`L337-350`, `Sections.jpg`) | `clpMap`, `clpMap_isHermitianOrderIso`, `clpSystem`, `clpSectionMatrix`, `mem_psdSystem_two_iff`, `mem_pptSystem_two_iff`, `mem_clpSystem_two_iff`, `clpSystem_not_subset_union_psd_ppt`, `not_clpSystem_le_psdSystem`, `not_clpSystem_le_pptSystem`, `not_psdSystem_le_clpSystem`, `not_pptSystem_le_clpSystem`, `not_isEasyMatrixIsometry_clpMap` |

## Source & Attribution

- **Title:** Classifying linear matrix inequalities via abstract operator systems
- **Authors:** Martin Berger, Tom Drescher, Tim Netzer
- **Source:** https://arxiv.org/abs/2301.11054 (`arXiv:2301.11054v1`), DOI: https://doi.org/10.1016/j.laa.2023.10.027
- **Copyright & License:** Original paper copyright (c) 2024 the author(s), licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) (legal code: https://creativecommons.org/licenses/by/4.0/legalcode), provided without warranties (Section 5).
- **Adaptation:** AI-generated Lean 4 formalization adapted from the source paper under the Apache-2.0 license; no endorsement by the original authors is implied.
