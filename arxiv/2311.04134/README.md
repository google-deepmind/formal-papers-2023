# Centralizers of non-elliptic univalent self-maps and the embeddability problem in the unit disc

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Title:** Centralizers of non-elliptic univalent self-maps and the embeddability problem in the unit disc
- **Authors:** Manuel D. Contreras, Santiago Díaz-Madrigal, Pavel Gumenyuk
- **Identifier:** `arXiv:2311.04134v3` (`math.CV`, 2023)

## Overview

This package formalizes the paper's complete theory of centralizers $\mathcal{Z}(\varphi)$ of non-elliptic univalent holomorphic self-maps $\varphi \in \mathcal{U}(\mathbb{D})$ of the unit disc and their connection to the continuous one-parameter semigroup embeddability problem. Every compiled definition, lemma, proposition, theorem, corollary, example, and structural remark from `main.tex` is proved under standard Lean axioms with zero `sorry`s and zero megatheorems, all strictly inside `namespace Papers.arxiv_2311_04134`.

## Source & Attribution

- **Title:** Centralizers of non-elliptic univalent self-maps and the embeddability problem in the unit disc
- **Authors:** Manuel D. Contreras, Santiago Díaz-Madrigal, Pavel Gumenyuk
- **Copyright:** Copyright © 2023 the author(s)
- **Source:** https://arxiv.org/abs/2311.04134 (`arXiv:2311.04134`)
- **License:** Creative Commons Attribution 4.0 International (CC BY 4.0), https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Warranty Disclaimer (CC BY 4.0 §5):** The original work and this adaptation are provided as-is without warranties of any kind.
- **Modifications / Adaptation:** This directory contains an AI-generated Lean 4 formalization translating and formalizing the mathematical definitions, statements, and proofs of the source paper into Lean 4.
- **Non-Endorsement:** No endorsement of this formalization by the original authors is implied.

## Module Architecture

The umbrella module `Papers/arxiv_2311_04134/` re-exports all 27 modules under `Papers/arxiv_2311_04134/`:

1. `ExponentialIntertwining.lean` — Planar domains ($\mathbb{D}$, $\mathbb{D}\setminus\{0\}$, $\mathbb{H}$, $-\mathbb{H}$, horizontal strips), $w \mapsto e^{2\pi i w}$, and Appendix Lemma `Lem:intertwining-exp` (I–III).
2. `FunctionSpaces.lean` — `HolMap`, `HolSelfMap`, `UnivalentMap`, `UnivalentSelfMap`, compact-open / locally uniform topology, Montel compactness, automorphisms, and `zpowAut`.
3. `HolomorphicModels.lean` — Riemann-surface univalent self-maps, `IsHolomorphicModel`, invariance (`RM_invariance_wrt_alpha`), uniqueness (`Thm:uniqness`), and factorization (`RM_factorization`).
4. `HolomorphicModelExistence.lean` — Direct-limit Riemann-surface construction proving existence of holomorphic models (`Thm:uniqness`).
5. `DynamicalClassification.lean` — Generalized Cayley transforms, Denjoy–Wolff points, multipliers, and elliptic / hyperbolic / parabolic trichotomy.
6. `HyperbolicStep.lean` — Hyperbolic step, positive vs. zero hyperbolic step dichotomy, and logarithmic multiplier limit.
7. `ModelUniformization.lean` — Strip and half-plane biholomorphisms, uniformization of holomorphic models to $\mathbb{C}$ or $\mathbb{H}$, and $\mathrm{SL}_2(\mathbb{R})$ / $\mathrm{PSL}_2(\mathbb{R})$ classification and rigidity.
8. `ModelConverse.lean` — Schwarz–Pick and hyperbolic-distance converse arguments for canonical holomorphic models.
9. `ModelHyperbolicConverse.lean` — Hyperbolic strip converse direction for `Thm:model`.
10. `CanonicalModels.lean` — Complete five-case Cowen–Pommerenke canonical model theorem (`Thm:model`).
11. `CanonicalNormalization.lean` — Normalization uniqueness (`RM_normalization`) across all five dynamical classes.
12. `CanonicalKoenigs.lean` — Canonical Koenigs function `koenigsFun`, Koenigs domain `koenigsDom` (`DF_canonical`), and continuous absorption (`RM_absorption-continuous`).
13. `SemigroupModels.lean` — Continuous one-parameter semigroups, embeddability, uniqueness of embedding (`CR_uniquesemigroup`), starlikeness at infinity, and `RM_emb-ty_via_K-dom`.
14. `Appendix.lean` — Abel span $S[h; c]$, characterization of hyperbolic vs. parabolic maps via half-planes in $S[h]$ (`TH_ch-para-hyper` (A)–(D) and `RM_ch-para-hyper`).
15. `CentralizerGeneral.lean` — `discCentralizer`, `koenigsShiftSemigroup` ($\mathcal{A}_\varphi$), `tMap` ($\mathfrak{T}_\varphi$), Theorem `PropA_varphi` (A)–(D), Remarks `RM_A_varphi` and `RM_relation-to-uniqueness_of-the-model`, and Theorem `Thm:general`.
16. `AngularClasses.lean` — Nontangential limits, angular limits at $\infty$ in $\mathbb{H}$, and angular Taylor / smoothness classes $C_A^p$, $C_A^\infty$.
17. `HyperbolicStrip.lean` — Heins strip rigidity for commuting self-maps of horizontal strips and uniqueness of Abel constants.
18. `Hyperbolic.lean` — Section 6 results for hyperbolic self-maps: `sMapHyperbolic`, `TH_isomorphism`, `RM_h-varphi-psi-not-unique`, `RM_c-phi-psi_unique`, `RM_hyperb-character-in-term-of-the-model`, Bracci–Tauraso–Vlacci rigidity, `Prop:equalcentralizer`, `Pro:hyp-dichotomy`, and `PROP_reciprocal`.
19. `ParabolicZeroStep.lean` — Section 5 results for parabolic self-maps of zero hyperbolic step: `PR_abelian` (0HS), `positivo2`, `sMapParabolicZeroStep`, `Thm:0HS`, `RM_0HS`, and `PR_emb-dichotomy-P0HS`.
20. `SemigroupLifting.lean` — Section 7 lifting between disc semigroups fixing $0$ and $1$-periodic UHP semigroups (`PR_semigroup-lifitng`, `PR_forExample` (A)) and commuting-generator proportionality.
21. `ParabolicPositiveStep.lean` — Section 7 positive-step conjugacy, periodic UHP representation, `PR_simultaneous-para-positive`, and `positivo1`.
22. `ParabolicPositiveStepSMap.lean` — Section 7 map `sMapParabolicPosStep` ($\mathfrak{S}_\varphi$), `Thm:PHS-S`, `RM_left-inverse`, `Rem:cinPHP`, `CR_parabolic-second-der`, `RM_rigidity`, order-3 rigidity remark, `TH_emb-dichotomy-P-PHS`, and `PR_forExample` (B).
23. `SimultaneousAbel.lean` — Section 3 Theorem `Thm:general2`, Section 4 `TH_simultaneous`, `EQ_formula-for-c`, combined `PR_abelian`, `TH_dichotomy-nonelliptic`, and Section 1 Main Theorem `main_nonelliptic_centralizer_dichotomies`.
24. `ExamplesLift.lean` — Construction of rigid hyperbolic example (Ex 8.3), `EX_non-non`, and the lifted UHP semigroup $(\Psi_t^*, G_*, h_*)$ for non-abelian centralizer examples.
25. `Examples.lean` — Section 8 `EX_parab-autom` (canonical model, quotient homomorphism `parabAutQuotientMap`, fibers, shift semigroup, zero-step elements), `RM_quotient`, and recalls of Ex 8.3 and `EX_non-non`.
26. `ExamplesParabolicAutSemigroups.lean` — Section 8 `EX_parab-autom` one-parameter semigroup correspondence `parabAutSemigroupEquiv` and semigroup dichotomy `centralizerSemigroup_dichotomy`.
27. `ExamplesNonAbelian.lean` — Section 8 `EX_Z-non-abelian`, `EX_again-non-abelian`, `EX_A-neq-Astar` (including counterexample and sharp repair for `main.tex:1695`), `RM_examples-not-iso`, and `RM_PHS-commute-with-PHS`.

## Paper-to-Lean Correspondence

All declaration names below are inside `namespace Papers.arxiv_2311_04134`.

| Paper item (`main.tex` line) | Lean declaration(s) | Module |
|---|---|---|
| §1 Main Theorem (`L295-323`) | `main_nonelliptic_centralizer_dichotomies` | `SimultaneousAbel` |
| §2.2 Multiplier (`L378-380`) | `HolSelfMap.multiplier`, `HolSelfMap.multiplier_spec_of_isNonElliptic` | `DynamicalClassification` |
| §2.4 Def. `DF_holomorphic-model` (`L414-420`) | `IsHolomorphicModel` | `HolomorphicModels` |
| §2.4 Thm. `Thm:uniqness` (`L434-438`) | `exists_holomorphicModel`, `IsHolomorphicModel.holomorphicModel_unique` | `HolomorphicModelExistence`, `HolomorphicModels` |
| §2.4 Rem. `RM_factorization` (`L441-448`) | `IsHolomorphicModel.factorization_of_isHolomorphicModel` | `HolomorphicModels` |
| §2.4 Thm. `Thm:model` (`L457-469`) | `thm_model` | `CanonicalModels` |
| §2.4 Rem. `RM_normalization` (`L472-481`) | `existsUnique_normalized_model_*`, `exists_normalized_model_*` | `CanonicalNormalization` |
| §2.4 Def. `DF_canonical` (`L483-485`) | `koenigsFun`, `koenigsDom`, `isHolomorphicModel_koenigs_of_isNonElliptic` | `CanonicalKoenigs` |
| §2.4 Rem. `RM_absorption-continuous` (`L488-493`) | `exists_real_add_mem_koenigsDom`, `iUnion_sub_nat_mul_koenigsDom_eq` | `CanonicalKoenigs` |
| §2.5 Def. `def:semigroup`, Embeddability (`L500-533`) | `ContinuousOneParamSemigroup`, `IsEmbeddable` | `SemigroupModels` |
| §2.5 Cor. `CR_uniquesemigroup` (`L541-543`) | `semigroupSelfMap_eq_of_one_eq`, `eqOn_semigroup_of_one_eq` | `SemigroupModels` |
| §2.5 Rem. `RM_emb-ty_via_K-dom` & Starlike (`L545-557`) | `IsStarlikeAtInfty`, `isEmbeddable_iff_isStarlikeAtInfty_koenigsDom` | `SemigroupModels` |
| §3 Thm. `PropA_varphi` (`L589-601`) | `isClosed_koenigsShiftSemigroup`, `neg_real_notMem_koenigsShiftSemigroup_of_not_isAutomorphism`, `tMap_injective`, `tMap_add`, `continuous_tMap`, `isClosed_image_tMap` | `CentralizerGeneral` |
| §3 Thm. `Thm:general` (`L663-667`) | `discCentralizerEquivRiemannCentralizer`, `discCentralizer_eq_conj` | `CentralizerGeneral` |
| §3 Thm. `Thm:general2` (`L677-683`) | `centralizer_limit_dichotomy` | `SimultaneousAbel` |
| §4 Thm. `TH_simultaneous` (`L722-728`) | `exists_simultaneous_abel_of_isNonElliptic`, `simultaneous_abel_const_formula` | `SimultaneousAbel` |
| §4 Prop. `PR_simultaneous-para-positive` (`L754-764`) | `exists_beta_simultaneous_of_isParabolic_posStep` | `ParabolicPositiveStep` |
| §4 Prop. `PR_abelian` (`L770-773`) | `discCentralizer_comm_of_hyperbolic_or_zeroStep`, `mem_discCentralizer_iff_koenigsFun_shift_of_hyperbolic_or_zeroStep` | `SimultaneousAbel` |
| §4 Thm. `TH_dichotomy-nonelliptic` (`L789-791`) | `exists_nontrivial_semigroup_of_accPt_one_discCentralizer` | `SimultaneousAbel` |
| §5 Prop. `positivo2` (`L874-878`) | `hasNontangentialLimit_sub_div_deriv_mul_sub` | `ParabolicZeroStep` |
| §5 Thm. `Thm:0HS` (`L941-946`) | `hasNontangentialLimit_sMapParabolicZeroStep`, `centralizerHomeomorph_of_isParabolic_zeroStep`, `sMapParabolicZeroStep_mul`, `sMapParabolicZeroStep_tMap`, `tMap_sMapParabolicZeroStep` | `ParabolicZeroStep` |
| §5 Thm. `PR_emb-dichotomy-P0HS` (`L979-985`) | `parabolic_zeroStep_dichotomy` | `ParabolicZeroStep` |
| §6 Thm. `TH_isomorphism` (`L1041-1047`) | `centralizerHomeomorph_of_isHyperbolic`, `sMapHyperbolic_tMap`, `tMap_sMapHyperbolic`, `sMapHyperbolic_mul`, `continuous_sMapHyperbolic` | `Hyperbolic` |
| §6 Prop. `Prop:equalcentralizer` (`L1087-1088`) | `discCentralizer_eq_of_mem_discCentralizer_ne_one` | `Hyperbolic` |
| §6 Prop. `Pro:hyp-dichotomy` (`L1115-1128`) | `isAutomorphism_hyperbolic_unique_group`, `hyperbolic_not_isAutomorphism_dichotomy` | `Hyperbolic` |
| §6 Prop. `PROP_reciprocal` (`L1162-1164`) | `exists_isHyperbolic_not_aut_koenigsShiftSemigroup_eq` | `Hyperbolic` |
| §7 Prop. `positivo1` (`L1270-1278`) | `mem_discCentralizer_iff_periodic_of_isParabolic_posStep_upper`, `periodic_inAngularClassInftyUHPInfty_and_parabolic` | `ParabolicPositiveStep` |
| §7 Thm. `Thm:PHS-S` (`L1334-1346`) | `hasNontangentialLimit_sMapParabolicPosStep`, `sMapParabolicPosStep_eq_zero_iff`, `sMapParabolicPosStep_mul`, `continuous_sMapParabolicPosStep`, `isClosed_range_sMapParabolicPosStep`, `sMapParabolicPosStep_tMap`, `range_sMapParabolicPosStep_inter_real` | `ParabolicPositiveStepSMap` |
| §7 Cor. `CR_parabolic-second-der` (`L1433-1438`) | `inAngularClass_two_of_mem_discCentralizer`, `eq_pow_of_mem_discCentralizer_of_angularSecondDeriv_eq` | `ParabolicPositiveStepSMap` |
| §7 Rem. order-3 rigidity (`L1462-1471`) | `neg_sq_mul_thirdAngularDeriv_pos_of_isParabolic`, `order_three_centralizer_real_and_rigidity` | `ParabolicPositiveStepSMap` |
| §7 Thm. `TH_emb-dichotomy-P-PHS` (`L1478-1484`) | `parabolic_posStep_dichotomy` | `ParabolicPositiveStepSMap` |
| §7 Prop. `PR_semigroup-lifitng` (`L1508-1538`) | `existsUnique_uhpSemigroup_of_discSemigroup_fixZero`, `existsUnique_discSemigroup_of_uhpSemigroup_periodic`, `exists_caratheodory_generator_of_semigroupLift`, `koenigs_periodicity_of_uhpLift`, `isParabolic_uhpLift_and_zeroStep_of_not_imag_const` | `SemigroupLifting` |
| §7 Prop. `PR_forExample` (`L1564-1579`) | `tendsto_generator_im_atTop`, `sMapParabolicPosStep_uhpLift_eq`, `exists_discCentralizer_uhpLift_and_sMap` | `SemigroupLifting`, `ParabolicPositiveStepSMap` |
| §8 Ex. `EX_parab-autom` & Rem. `RM_quotient` (`L1608-1629`) | `exists_parabolicAut_canonical_model`, `parabAutQuotientMap`, `parabAutQuotientEquiv`, `koenigsShiftSemigroup_eq_upper_of_isParabolic_isAutomorphism`, `parabAutSemigroupEquiv`, `centralizerSemigroup_dichotomy` | `Examples`, `ExamplesParabolicAutSemigroups` |
| §8 Ex. 8.3 & Ex. `EX_non-non` (`L1633-1647`) | `ex_hyperbolic_rigid_centralizer`, `ex_non_non` | `Examples`, `ExamplesLift` |
| §8 Ex. `EX_Z-non-abelian` (`L1663-1669`) | `exists_ex_Z_non_abelian` | `ExamplesNonAbelian` |
| §8 Ex. `EX_again-non-abelian` (`L1674-1681`) | `exists_ex_again_non_abelian` | `ExamplesNonAbelian` |
| §8 Ex. `EX_A-neq-Astar` (`L1686-1701`) | `tan_half_im_uhpStarKoenigs`, `tan_im_uhpStarKoenigs`, `ex_A_neq_Astar_q_formula_counterexample`, `exists_ex_A_neq_Astar` | `ExamplesNonAbelian` |
| §8 Rem. `RM_examples-not-iso`, `RM_PHS-commute-with-PHS` (`L1703-1710`) | `rm_examples_not_iso`, `rm_phs_commute_with_phs` | `ExamplesNonAbelian` |
| §9 Thm. `TH_ch-para-hyper` & Rem. `RM_ch-para-hyper` (`L1734-1752`) | `abelSpan_eq_univ_iff_isParabolic_zeroStep`, `exists_upperHalfPlane_translate_subset_abelSpan_iff`, `exists_lowerHalfPlane_translate_subset_abelSpan_iff`, `isParabolic_iff_exists_horizHalfPlane_subset_abelSpan`, `isParabolic_iff_exists_halfPlane_subset_abelSpan` | `Appendix` |
| §9 Lem. `Lem:intertwining-exp` (`L1757-1782`) | `exists_holomorphic_comp_expTwoPiI_of_periodic`, `exists_univalent_unitDisc_comp_expTwoPiI`, `exists_univalent_upperHalfPlane_periodic_of_unitDisc` | `ExponentialIntertwining` |

## Formalization Notes

- **Example `\label{EX_A-neq-Astar}` (`main.tex:1695`, `arXiv:2311.04134`):**
  In the proof that the slits $\widetilde{\Gamma}_k := h_*^{-1}(\{x + 2\pi i(k + \tfrac{1}{3}) : x \le 0\})$ do not lie on vertical lines, the paper writes the display formula
  $$q(t) := \tan\bigl(\operatorname{Im} h_*(a + it)\bigr) = -\tan(\pi a)\tanh(\pi t) \qquad (a \in \mathbb{R},\; t > 0).$$
  Because $h_*(w)$ satisfies $\exp(h_*(w)/2) = \cos(\pi w)$, taking the ratio of imaginary and real parts gives the half-angle identity
  $$\tan\bigl(\tfrac{1}{2}\operatorname{Im} h_*(a + it)\bigr) = -\tan(\pi a)\tanh(\pi t),$$
  so the literal formula at `main.tex:1695` omits the factor $\tfrac{1}{2}$ inside $\tan(\cdot)$ (whereas $\tan(\operatorname{Im} h_*(a + it))$ satisfies the corresponding double-angle rational expression). In `Papers/arxiv_2311_04134/ExamplesNonAbelian.lean`, we prove:
  - `Papers.arxiv_2311_04134.ex_A_neq_Astar_q_formula_counterexample`: concrete counterexample (at $a = 1/4, t = 1$) refuting the literal unscaled identity at `main.tex:1695` under standard Lean axioms;
  - `Papers.arxiv_2311_04134.tan_half_im_uhpStarKoenigs`: the sharp repaired half-angle identity $\tan(\tfrac{1}{2}\operatorname{Im} h_*(a+it)) = -\tan(\pi a)\tanh(\pi t)$ for all $a \in \mathbb{R}$ and $t > 0$;
  - `Papers.arxiv_2311_04134.tan_im_uhpStarKoenigs`: the exact double-angle formula for $\tan(\operatorname{Im} h_*(a+it))$;
  - `Papers.arxiv_2311_04134.exists_ex_A_neq_Astar`: the complete downstream construction and proof of Example `\label{EX_A-neq-Astar}` showing $\mathcal{A}_\varphi \subsetneq \mathfrak{S}_\varphi(\mathcal{Z}(\varphi))$.
