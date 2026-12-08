# LDP Polygons and the Number 12 Revisited (`arXiv:2309.02339`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the combinatorial results and examples in:

- **Authors**: Ulrike Bücking, Christian Haase, Karin Schaller, Jan-Hendrik de Wiljes
- **Title**: *LDP Polygons and the Number 12 Revisited*
- **Preprint / Publication**: `arXiv:2309.02339` (published in *The Electronic Journal of Combinatorics*, 2025-09-05, DOI `10.37236/12783`)

## Mathematical Scope

This formalization establishes under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) — with zero `sorry`s and no extra axioms — the complete combinatorial proof of the paper's main theorems, lemmas, and examples:

- **Main Theorem (`pezzo12`) & Introduction Area Identity**: For every LDP polygon $\Delta = \operatorname{conv}(r_0, \dots, r_{c-1}) \subseteq \mathbb{R}^2$ with primitive vertices in $\mathbb{Z}^2$ containing $0$ in its interior, its genuine polar dual $\Delta^* = \{y \in \mathbb{R}^2 \mid \forall x \in \Delta,\; -1 \le \langle y, x \rangle\}$, and its piecewise-linear gauge function $\kappa_\Delta(x) = -\inf\{\lambda \ge 0 \mid x \in \lambda \Delta\}$,
  $$12 \sum_{n \in \Delta \cap \mathbb{Z}^2} (\kappa_\Delta(n) + 1)^2 = v(\Delta) + v(\Delta^*),$$
  equivalently
  $$6 \sum_{n \in \Delta \cap \mathbb{Z}^2} (\kappa_\Delta(n) + 1)^2 = \operatorname{area}(\Delta) + \operatorname{area}(\Delta^*)$$
  for two-dimensional Lebesgue measure `MeasureTheory.volume.real`, together with the sharp bound $v(\Delta) + v(\Delta^*) \ge 12$ and the reflexive equality characterization $v(\Delta) + v(\Delta^*) = 12 \iff \Delta$ is reflexive.
- **Global Sail Refinement & Dual Edge Chain (Section 3)**: Construction of the smooth complete planar fan $\Sigma_{\Delta_{\mathrm{sails}}}$ refining the spanning fan $\Sigma_\Delta$ along minimal Hirzebruch--Jung sails, the Poonen--Rodriguez-Villegas number-12 identity $\sum_\tau (3 - a_\tau) = 12$ (Theorem `12thm`), the closed dual-chain determinant identity $\sum_\tau \det(\tau^*) = v(\Delta^*) - \sum_\sigma \sum_i v(\operatorname{conv}[m_\sigma, i])$ (Equation `eq:sumdualvol`), Equation `eq:diff1`, Example `ex1`, and the Section 3 dual-chain example.
- **Local Cone-Wise Identity (Section 4, Theorem `theoCones`)**: Sawtooth function and Dedekind sums (Definition `defnsawtooth`, Remark `rem1`, Lemma `lem12`), fundamental parallelogram lattice points $\lfloor i w \rfloor$, Lemma `lemKappa` (Equation `eq:LHS`), inductive Case I and Case II reductions on minimal cone sails (`eq:diffLHS2`, `eq:diffLHS1`, and dual triangle volumes), Theorem `theoCones` (Equation `eq:sail`), existence of minimal cone sails, and Example `ex2`.

**Boundary of scope**: The expository algebro-geometric background in the second half of Section 2.2 (complex toric log del Pezzo surfaces, Hodge numbers, stringy $E$-functions, and stringy Chern classes) is motivational context from the literature cited in the paper and is not part of the combinatorial proof formalized here.

## Section-to-Module Map

| Paper Section / Result | Lean Module | Key Declarations |
|---|---|---|
| Section 2.1 (`defldp`), Section 2.2 (`defspanfan`) | [`LdpPolygon.lean`](Papers/arxiv_2309_02339/LdpPolygon.lean) | `LdpPoly`, `LdpPoly.spanningFan`, `LdpPoly.hullSet`, `LdpPoly.dualSet`, `LdpPoly.dualSet_eq_dualPolygon_hull`, `LdpPoly.kappa`, `LdpPoly.nvol`, `LdpPoly.dualNvol`, `LdpPoly.nvol_eq_two_mul_volume_real`, `LdpPoly.dualNvol_eq_two_mul_volume_real`, `LdpPoly.IsReflexive` |
| Section 2.1 (`defldp` intrinsic polytope bridge) | [`ConverseLdp.lean`](Papers/arxiv_2309_02339/ConverseLdp.lean) | `exists_ldpPoly_of_latticePolytope`, `exists_ldpPoly_of_isReflexivePolytope`, `exists_ldpPoly_of_finset_primitive` |
| Section 3 (`12thm`, `eq:sumdualvol`, `eq:diff1`) | [`SailRefinement.lean`](Papers/arxiv_2309_02339/SailRefinement.lean) | `LdpPoly.exists_sailFamily`, `LdpPoly.refinedRays`, `LdpPoly.isSmoothPlanarFanRays_refinedRays`, `LdpPoly.sum_refined_det_eq_dualNvol_sub`, `LdpPoly.twelve_eq_dualNvol_add_sails_sub` |
| Section 2.1–2.2 & Section 3 (`∇_σ`, `sail_σ`, `conv[m_σ, i]`, `Σ_{Δ_sails}`) | [`SailGeometry.lean`](Papers/arxiv_2309_02339/SailGeometry.lean) | `coneTriangleSet`, `coneSailSet`, `coneComplementSet`, `ratTriangleSet`, `two_mul_volume_real_coneComplementSet`, `two_mul_volume_real_ratTriangleSet`, `ConeSail.instSubsingleton`, `canonicalConeSail`, `LdpPoly.refinedFan`, `LdpPoly.isRegular_refinedFan`, `LdpPoly.isSubdivision_refinedFan`, `LdpPoly.sailUnionSet`, `LdpPoly.two_mul_volume_real_sailUnionSet` |
| Section 1, Section 3 & Section 4 (`pezzo12`, `theoCones`, `ex1`, dual-chain example) | [`MainTheorem.lean`](Papers/arxiv_2309_02339/MainTheorem.lean) | `LdpPoly.twelve_mul_sum_kappa_sq_eq_nvol_add_dualNvol`, `LdpPoly.six_mul_sum_kappa_sq_eq_area_add_dualArea`, `LdpPoly.twelve_le_nvol_add_dualNvol`, `LdpPoly.nvol_add_dualNvol_eq_twelve_iff_isReflexive`, `LdpPoly.theoCones`, `six_mul_sum_kappa_sq_of_latticePolytope`, `example1Poly`, `example1_values`, `example1_dualChain_values` |
| Section 4.1 (`defnsawtooth`, `rem1`, `lem12`, `lemKappa`, `eq:LHS`, `eq:diffLHS2`, `eq:diffLHS1`) | [`DedekindLHS.lean`](Papers/arxiv_2309_02339/DedekindLHS.lean) | `sawtooth`, `dedekindSum`, `dedekindSum_reciprocity`, `coneParallelogramPt`, `twelve_mul_sum_coneTriangleInterior_eq`, `coneLHS_sub_caseI`, `coneLHS_sub_caseII` |
| Section 3 (`convmsigma`) & Section 4.2 (`eq:mk`) | [`ConeSail.lean`](Papers/arxiv_2309_02339/ConeSail.lean) | `coneDual`, `ConeSail`, `ConeSail.dualVec`, `ConeSail.complementNvol`, `ConeSail.dualTrianglesNvol`, `ConeSail.dualTriangle_det_eq`, `ConeSail.dualTrianglesNvol_eq_signed` |
| Section 4.2 (`theoCones`, `eq:sail`, `ex2`) | [`ConeTheorem.lean`](Papers/arxiv_2309_02339/ConeTheorem.lean) | `ConeSail.reduceCaseI`, `ConeSail.reduceCaseII`, `ConeSail.rhs_sub_caseI`, `ConeSail.rhs_sub_caseII`, `ConeSail.exists_coneSail`, `ConeSail.cone_identity`, `ConeSail.example2Sail`, `ConeSail.example2_values` |

Reusable smooth planar fan infrastructure (Theorem `12thm` and dual edge chain determinant identity) lives in `PaperLib/Geometry/Toric/SmoothFanTwelve.lean` (`TauCeti.Toric.IsSmoothPlanarFanRays.sum_three_add_divisorSelfInt_eq_twelve`, `TauCeti.Toric.IsSmoothPlanarFanRays.sum_det_smoothConeDual_eq`).

## Source & Attribution

- **Title**: *LDP Polygons and the Number 12 Revisited*
- **Authors**: Ulrike Bücking, Christian Haase, Karin Schaller, Jan-Hendrik de Wiljes
- **Copyright**: Copyright © 2025 Ulrike Bücking, Christian Haase, Karin Schaller, and Jan-Hendrik de Wiljes (retained under the Creative Commons Attribution 4.0 International license)
- **Source**: [https://arxiv.org/abs/2309.02339](https://arxiv.org/abs/2309.02339) (`arXiv:2309.02339v1`), published in *The Electronic Journal of Combinatorics* (2025-09-05), DOI [https://doi.org/10.37236/12783](https://doi.org/10.37236/12783)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (full legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source material is provided "as-is" without warranties of any kind (see Section 5 of CC BY 4.0 at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules, [`Papers/arxiv_2309_02339/`](Papers/arxiv_2309_02339/), this `README.md` are an AI-generated Lean 4 formalization adapted from the source paper above, translating and formalizing its mathematical definitions, proofs, and examples into Lean 4.
- **Non-Endorsement Notice**: No endorsement of this formalization or its adaptation by the original authors is implied.
