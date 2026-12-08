# Formalization of `arXiv:2310.20313v1` — *Perturbing Masses: A Study of Centered Co-Circular Configurations in Power-Law n-Body Problems*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All numbered lemmas (Lemmas 1–6) and all main theorems (Theorems 1–3) of Zhengyang Tang and
Shuqiang Zhu, *Perturbing Masses: A Study of Centered Co-Circular Configurations in Power-Law
n-Body Problems* (`CC0-with_Tang-4.tex`, `arXiv:2310.20313v1`),
hold as stated under the paper's standing assumptions ($\alpha > 0$ and positive masses). Two minor typographical omissions appear in intermediate displayed equations in
Section 2; neither affects the validity of any numbered lemma or theorem in the paper.

### 1. Missing Exponent $\alpha$ in the Middle Expression of Equation (1)

- **Source location**: `CC0-with_Tang-4.tex` (`arXiv:2310.20313v1`),
  Section 2, Equation (1) (line 171):
  $$\frac{\partial}{\partial \theta_k} U_\alpha = 0, \qquad \frac{\partial}{\partial m_k} U_\alpha = \sum_{j \ne k} \frac{m_j}{r_{jk}} = \frac{2\lambda}{\alpha}, \qquad k = 1, \dots, n.$$
- **Note**: For the general power-law potential $U_\alpha(\mathbf{m}, \theta) = \sum_{j < k} \frac{m_j m_k}{r_{jk}^\alpha}$ (line 157), differentiating with respect to $m_k$ — and likewise projecting the complex central configuration equation $\sum_{j \ne k} \frac{m_j (q_j - q_k)}{r_{jk}^{\alpha + 2}} + \frac{\lambda}{\alpha} q_k = 0$ (line 166) onto the radial unit vector $(\cos \theta_k, \sin \theta_k)$ using $\langle q_j - q_k, q_k \rangle = -\frac{1}{2} r_{jk}^2$ — yields $\sum_{j \ne k} \frac{m_j}{r_{jk}^\alpha}$ rather than $\sum_{j \ne k} \frac{m_j}{r_{jk}}$ when $\alpha \ne 1$. Subsequent lines of Section 2 (lines 254–262, defining $(H_{\mathbf{m}})_{ij} = 1 / r_{ij}^\alpha$ for $i \ne j$ and writing $H_{\mathbf{m}} \mathbf{m} = \frac{2\lambda}{\alpha} \mathbf{1}$) use the intended exponent $\alpha$.
- **Counterexample under standing assumptions**: `Papers.arxiv_2310_20313.coCircularMassPartial_ne_unpowered_sum_fin_three` (`Papers/arxiv-2310.20313/Defs.lean`) verifies that on the equal-mass equilateral triangle $\mathbf{m} = (1, 1, 1)$, $\theta = (\frac{2\pi}{3}, \frac{4\pi}{3}, 2\pi)$ at exponent $\alpha = 2 > 0$, $(\mathbf{m}, \theta)$ belongs to $\mathcal{CC}_0$, while $\frac{\partial}{\partial m_1} U_2(\mathbf{m}, \theta) = \frac{2}{3} \ne \frac{2}{\sqrt{3}} = \sum_{j \ne 1} \frac{m_j}{r_{j1}}$.
- **Formalized statement**: `Papers.arxiv_2310_20313.hasDerivAt_coCircularPotential_mass`, `Papers.arxiv_2310_20313.centeredCoCircularConfigSet`, and `Papers.arxiv_2310_20313.coCircular_complex_eq_iff_partials` (`Papers/arxiv-2310.20313/Defs.lean`) use $\frac{\partial}{\partial m_k} U_\alpha(\mathbf{m}, \theta) = \sum_{j \ne k} \frac{m_j}{r_{jk}^\alpha} = \frac{2\lambda}{\alpha}$.

### 2. Factor of $\frac{1}{2}$ in Equations (2) and (3)

- **Source location**: `CC0-with_Tang-4.tex` (`arXiv:2310.20313v1`),
  Section 2, Equation (2) (line 258) and Equation (3) (line 266):
  $$U_\alpha(\mathbf{m}, \theta_{\mathbf{m}}) = H_{\mathbf{m}}(\mathbf{m}) = \mathbf{m}^T H_{\mathbf{m}} \mathbf{m}, \qquad U_\alpha(g\mathbf{m}, \theta_{\mathbf{m}}) = U_\alpha(\mathbf{m}, \theta_{\mathbf{m}}) + 0 + H_{\mathbf{m}}(g\mathbf{m} - \mathbf{m}).$$
- **Note**: Because $U_\alpha(\mathbf{m}, \theta) = \sum_{j < k} \frac{m_j m_k}{r_{jk}^\alpha}$ sums over unordered pairs $j < k$ (line 157), whereas the symmetric matrix $H_{\mathbf{m}}$ has off-diagonal entries $(H_{\mathbf{m}})_{ij} = 1 / r_{ij}^\alpha$ for all $i \ne j$ (lines 254–255) and quadratic form $H_{\mathbf{m}}(\mathbf{x}) = \mathbf{x}^T H_{\mathbf{m}} \mathbf{x}$ (matching the explicit factor of $2$ in Section 3 on lines 365, 485, 501, and 565), $\mathbf{m}^T H_{\mathbf{m}} \mathbf{m}$ equals $2 U_\alpha(\mathbf{m}, \theta)$ rather than $U_\alpha(\mathbf{m}, \theta)$. Correspondingly, the gradient $\nabla_{\mathbf{m}} U_\alpha = H_{\mathbf{m}} \mathbf{m}$ (line 260) is exact, and Taylor expansion for $(\mathbf{m}, \theta_{\mathbf{m}}) \in \mathcal{CC}_0$ gives $U_\alpha(g\mathbf{m}, \theta_{\mathbf{m}}) = U_\alpha(\mathbf{m}, \theta_{\mathbf{m}}) + \frac{1}{2} H_{\mathbf{m}}(g\mathbf{m} - \mathbf{m})$. Since $\frac{1}{2} > 0$, the strict negativity criterion $H_{\mathbf{m}}(g\mathbf{m} - \mathbf{m}) < 0$ in Lemma 3 and all Section 3 evaluations hold verbatim.
- **Counterexample under standing assumptions**: `Papers.arxiv_2310_20313.coCircularPotential_ne_invDistPowQuadForm_fin_three` (`Papers/arxiv-2310.20313/Defs.lean`) verifies that on the equal-mass equilateral triangle $\mathbf{m} = (1, 1, 1)$, $\theta = (\frac{2\pi}{3}, \frac{4\pi}{3}, 2\pi)$ at exponent $\alpha = 1 > 0$, $(\mathbf{m}, \theta) \in \mathcal{CC}_0$ satisfies $U_1(\mathbf{m}, \theta) = \sqrt{3} \ne 2\sqrt{3} = \mathbf{m}^T H_{\mathbf{m}} \mathbf{m}$.
- **Formalized statement**: `Papers.arxiv_2310_20313.two_mul_coCircularPotential_eq_invDistPowQuadForm`, `Papers.arxiv_2310_20313.coCircularPotential_eq_half_invDistPowQuadForm`, and `Papers.arxiv_2310_20313.coCircularPotential_add_eq` (`Papers/arxiv-2310.20313/Defs.lean`), together with `Papers.arxiv_2310_20313.coCircularPotential_dihedralMassAction_eq_add_half` (`Papers/arxiv-2310.20313/DihedralCriterion.lean`).

## Source & Attribution

- **Title**: *Perturbing Masses: A Study of Centered Co-Circular Configurations in Power-Law n-Body Problems*
- **Authors**: Zhengyang Tang and Shuqiang Zhu
- **Copyright**: Copyright © 2023 Zhengyang Tang and Shuqiang Zhu (retained under the source license)
- **Source**: [https://arxiv.org/abs/2310.20313](https://arxiv.org/abs/2310.20313) (`arXiv:2310.20313v1`, `CC0-with_Tang-4.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/); full legal text at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original work is provided on an "as-is" and "as-available" basis without warranties or conditions of any kind, as set forth in Section 5 of the `CC BY 4.0` legal code ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2310_20313/` and `Papers/arxiv-2310.20313/*.lean`) together with `README.md` constitute an AI-generated formal mathematical translation and adaptation of the preprint `arXiv:2310.20313v1` in Lean 4 (`v4.36.0`). No endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Scope

This directory provides a complete, `sorry`-free formalization of every definition, lemma, and
theorem in `arXiv:2310.20313v1` in **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`). Zero `megatheorem` axioms and zero conditional open-conjecture hypotheses are used:
including Cors, Hall, and Roberts' angular minimizer theorem (Lemma 1) and Ptolemy's theorem for the
alternative $0 < \alpha \le 1$ argument in Section 3.1, every external fact cited in the paper's
proofs is proved unconditionally from `Mathlib`, `TauCeti`, and
`PaperLib.Dynamics.NBody.PowerLaw`.

## Mathematical Overview

1. **Coordinate-Free Power-Law $N$-Body Foundations (`PaperLib/Dynamics/NBody/PowerLaw.lean`)**:
   - Develops the $\alpha$-power-law potential $U_\alpha(m, q) = \sum_{a < b} m_a m_b \|q_a - q_b\|^{-\alpha}$, mass-metric gradient, unnormalized power-law central configurations (`Dynamics.IsPowerLawCentralConfigWith`, `Dynamics.IsPowerLawCentralConfig`), and centered cospherical power-law central configurations (`Dynamics.IsCenteredCosphericalPowerLawCentralConfigWith`, `Dynamics.IsCenteredCosphericalPowerLawCentralConfig`) on arbitrary real normed and inner-product spaces, with `@[simp]` specializations at $\alpha = 1$ to Newtonian central configurations (`PaperLib.Dynamics.NBody.Basic`), full rigid-motion / dilation / permutation / mass-scaling invariances, and automatic vanishing of the center of mass on the unit sphere (`Dynamics.isCenteredCosphericalPowerLawCentralConfigWith_zero_one_iff`).
2. **Angular Simplex $\mathcal{K}_0$, Reduced Configurations $\mathcal{CC}_0$, and Dihedral Actions (`Defs.lean`)**:
   - Models unit-circle positions $q_j = e^{i\theta_j}$, chord lengths $r_{jk} = |2 \sin((\theta_j - \theta_k)/2)| = \sqrt{2 - 2\cos(\theta_j - \theta_k)}$, the rotation-reduced simplex $\mathcal{K}_0$ (`Papers.arxiv_2310_20313.angularSimplex`), the co-circular potential and its genuine angular and mass partial derivatives (`Papers.arxiv_2310_20313.hasDerivAt_coCircularPotential_angle`, `Papers.arxiv_2310_20313.hasDerivAt_coCircularPotential_mass`), the projection equivalence onto radial and tangential frames (`Papers.arxiv_2310_20313.coCircular_complex_eq_iff_partials`), and the equal-mass regular $n$-gon witness (`Papers.arxiv_2310_20313.regularSimplexAngles_mem_centeredCoCircularConfigSet`).
   - Formalizes the explicit dihedral generator matrices $P, S, \mathcal{P}, \mathcal{S}$ and `DihedralGroup n` actions on $\mathbb{R}_+^n$ and $\mathcal{K}_0$ (`Papers.arxiv_2310_20313.dihedralMassAction`, `Papers.arxiv_2310_20313.dihedralAngleAction`), proving potential and $\mathcal{CC}_0$ invariance together with $g\mathbf{m} - \mathbf{m} \in \mathbf{1}^\perp$, as well as the symmetric inverse-distance power matrix $H_{\mathbf{m}}$ and quadratic form (`Papers.arxiv_2310_20313.invDistPowMatrix`, `Papers.arxiv_2310_20313.invDistPowQuadForm`).
3. **Planar Circle Reduction, Cors–Hall–Roberts Minimizer $\theta_{\mathbf{m}}$, and Wang's Criterion (`DihedralCriterion.lean`)**:
   - Bridges coordinate-free planar centered co-circular central configurations on arbitrary circles in `ℂ` and `EuclideanSpace ℝ (Fin 2)` to $\mathcal{CC}_0$ (`Papers.arxiv_2310_20313.exists_perm_mem_centeredCoCircularConfigSet_of_complex`, `Papers.arxiv_2310_20313.exists_perm_mem_centeredCoCircularConfigSet_of_euclideanPlane`) and proves positive existence for regular $n$-gons (`n ≥ 2`).
   - Proves strict convexity of $U_\alpha(\mathbf{m}, \cdot)$ on $\mathcal{K}_0$ and coercive boundary separation to establish Lemma 1 (`Papers.arxiv_2310_20313.existsUnique_angularSimplex_criticalPoint`, `Papers.arxiv_2310_20313.coCircularMinAngles`), Lemma 2 (`Papers.arxiv_2310_20313.dihedral_mem_centeredCoCircularConfigSet`, `Papers.arxiv_2310_20313.dihedralAngleAction_coCircularMinAngles`, `Papers.arxiv_2310_20313.coCircularPotential_coCircularMinAngles_le_dihedralMassAction`, `Papers.arxiv_2310_20313.dihedralAngleAction_coCircularMinAngles_of_eq`), and Wang's quadratic-form exclusion criterion Lemma 3 (`Papers.arxiv_2310_20313.not_mem_centeredCoCircularConfigSet_coCircularMinAngles_of_quadForm_neg`).
4. **Power-Law Chord Inequalities for Cyclic $2k$-Gons (`CyclicPolygon.lean`)**:
   - Proves the cyclic quadrilateral chord-power inequality Lemma 4 (`Papers.arxiv_2310_20313.circle_quadrilateral_rpow_sub_neg`, `Papers.arxiv_2310_20313.chordDist_quadrilateral_rpow_sub_neg`) for all $\alpha > 0$, along with the alternative Ptolemy-theorem proof for $0 < \alpha \le 1$ (`Papers.arxiv_2310_20313.cospherical_quadrilateral_rpow_sub_neg_of_le_one`), the cyclic hexagon decomposition and negativity Lemma 5 (`Papers.arxiv_2310_20313.cyclicEvenGonAltSum_three_decomp`, `Papers.arxiv_2310_20313.cyclicEvenGonAltSum_three_neg`), the general cyclic $2k$-gon inductive decomposition and negativity Lemma 6 (`Papers.arxiv_2310_20313.cyclicEvenGonAltSum_succ_decomp`, `Papers.arxiv_2310_20313.cyclicEvenGonAltSum_neg`, `Papers.arxiv_2310_20313.subEvenGonAltSum_neg`), and the alternating-support quadratic-form identity $H_{\mathbf{m}}(x) = 2 c^2 R(G\{j_1, \dots, j_{2k}\})$ (`Papers.arxiv_2310_20313.invDistPowQuadForm_eq_two_mul_subEvenGonAltSum`).
5. **Nonexistence for $n + 1 + 1$ and Two-Group Mass Systems (`MainResults.lean`)**:
   - Proves Theorem 1 across all odd and even subcases (I, II-1, II-2, II-3) both on $\mathcal{CC}_0$ and on arbitrary circles in `ℂ` and `EuclideanSpace ℝ (Fin 2)` (`Papers.arxiv_2310_20313.not_isCenteredCosphericalPowerLawCentralConfig_plane_of_ncard_ne_eq_two`, `Papers.arxiv_2310_20313.not_isCenteredCosphericalPowerLawCentralConfig_plane_of_three_le_ncard_eq_two`).
   - Proves Theorem 3 and Theorem 2 in both explicit two-group set-partition form and range-cardinality `(Set.range m).ncard ≤ 2` form (`Papers.arxiv_2310_20313.eq_of_isCenteredCosphericalPowerLawCentralConfig_plane_of_card_eq_three`, `Papers.arxiv_2310_20313.eq_of_isCenteredCosphericalPowerLawCentralConfig_plane_of_two_groups`, `Papers.arxiv_2310_20313.eq_of_isCenteredCosphericalPowerLawCentralConfig_plane_of_ncard_range_le_two`), culminating in the bidirectional characterization `Papers.arxiv_2310_20313.exists_isCenteredCosphericalPowerLawCentralConfig_plane_iff_forall_eq` for $n \ge 2$ and concrete $5$-, $6$-, and $7$-body benchmark witnesses.

## Source-to-Lean Mapping (`arXiv:2310.20313v1`)

| Source Location (`CC0-with_Tang-4.tex`) | Lean Module | Main Declarations |
|:--- |:--- |:--- |
| Sec. 1, regular $n$-gon equal-mass remark (line 111) | `Defs.lean`, `DihedralCriterion.lean` | `Papers.arxiv_2310_20313.regularSimplexAngles_mem_centeredCoCircularConfigSet`, `Papers.arxiv_2310_20313.isCenteredCosphericalPowerLawCentralConfig_regularPolygon_plane` |
| Sec. 1 & 3.1, Theorem 1 (lines 126–129, 327–393) | `MainResults.lean` | `Papers.arxiv_2310_20313.exists_dihedral_quadForm_neg_of_ncard_ne_eq_two`, `Papers.arxiv_2310_20313.not_mem_centeredCoCircularConfigSet_of_ncard_ne_eq_two`, `Papers.arxiv_2310_20313.not_isCenteredCosphericalPowerLawCentralConfig_plane_of_ncard_ne_eq_two`, `Papers.arxiv_2310_20313.not_isCenteredCosphericalPowerLawCentralConfig_plane_of_three_le_ncard_eq_two` |
| Sec. 1 & 3.3, Theorem 2 (lines 131–133, 552–580) | `MainResults.lean` | `Papers.arxiv_2310_20313.shift_quadForm_neg_of_two_values`, `Papers.arxiv_2310_20313.eq_of_mem_centeredCoCircularConfigSet_of_two_groups`, `Papers.arxiv_2310_20313.eq_of_isCenteredCosphericalPowerLawCentralConfig_plane_of_two_groups`, `Papers.arxiv_2310_20313.eq_of_isCenteredCosphericalPowerLawCentralConfig_plane_of_ncard_range_le_two`, `Papers.arxiv_2310_20313.exists_isCenteredCosphericalPowerLawCentralConfig_plane_iff_forall_eq` |
| Sec. 2, $\mathcal{K}_0$, $U_\alpha$, Equation (1), $\mathcal{CC}_0$ (lines 150–177) | `Defs.lean`, `DihedralCriterion.lean` | `Papers.arxiv_2310_20313.unitCirclePoint`, `Papers.arxiv_2310_20313.chordDist`, `Papers.arxiv_2310_20313.angularSimplex`, `Papers.arxiv_2310_20313.coCircularPotential`, `Papers.arxiv_2310_20313.centeredCoCircularConfigSet`, `Papers.arxiv_2310_20313.coCircular_complex_eq_iff_partials`, `Papers.arxiv_2310_20313.exists_perm_mem_centeredCoCircularConfigSet_of_euclideanPlane` |
| Sec. 2, Lemma 1 (lines 179–183) | `DihedralCriterion.lean` | `Papers.arxiv_2310_20313.strictConvexOn_coCircularPotential`, `Papers.arxiv_2310_20313.existsUnique_angularSimplex_criticalPoint`, `Papers.arxiv_2310_20313.coCircularMinAngles`, `Papers.arxiv_2310_20313.coCircularPotential_coCircularMinAngles_lt_of_ne` |
| Sec. 2, $D_n$ matrices $P, S, \mathcal{P}, \mathcal{S}$ & Lemma 2 (lines 187–249) | `Defs.lean`, `DihedralCriterion.lean` | `Papers.arxiv_2310_20313.massShiftMatrix`, `Papers.arxiv_2310_20313.massReflectMatrix`, `Papers.arxiv_2310_20313.angleShiftMatrix`, `Papers.arxiv_2310_20313.angleReflectMatrix`, `Papers.arxiv_2310_20313.dihedralMassAction`, `Papers.arxiv_2310_20313.dihedralAngleAction`, `Papers.arxiv_2310_20313.dihedral_mem_centeredCoCircularConfigSet`, `Papers.arxiv_2310_20313.dihedralAngleAction_coCircularMinAngles`, `Papers.arxiv_2310_20313.coCircularPotential_coCircularMinAngles_le_dihedralMassAction`, `Papers.arxiv_2310_20313.dihedralAngleAction_coCircularMinAngles_of_eq` |
| Sec. 2, $H_{\mathbf{m}}$, Equations (2)–(3) (lines 253–267) | `Defs.lean`, `DihedralCriterion.lean` | `Papers.arxiv_2310_20313.invDistPowMatrix`, `Papers.arxiv_2310_20313.invDistPowQuadForm`, `Papers.arxiv_2310_20313.coCircularPotential_eq_half_invDistPowQuadForm`, `Papers.arxiv_2310_20313.coCircularPotential_dihedralMassAction_eq_add_half` |
| Sec. 2, Lemma 3 (lines 269–273) | `DihedralCriterion.lean` | `Papers.arxiv_2310_20313.not_mem_centeredCoCircularConfigSet_coCircularMinAngles_of_quadForm_neg`, `Papers.arxiv_2310_20313.not_mem_centeredCoCircularConfigSet_of_exists_dihedral_quadForm_neg` |
| Sec. 2, Lemma 4 (lines 285–318) & Sec. 3.1 Ptolemy proof (lines 383–389) | `CyclicPolygon.lean` | `Papers.arxiv_2310_20313.sin_rpow_quad_sub_neg`, `Papers.arxiv_2310_20313.circle_quadrilateral_rpow_sub_neg`, `Papers.arxiv_2310_20313.chordDist_quadrilateral_rpow_sub_neg`, `Papers.arxiv_2310_20313.cospherical_quadrilateral_rpow_sub_neg_of_le_one` |
| Sec. 3.2, $S$ & $R$ invariants and Lemma 5 (lines 410–464) | `CyclicPolygon.lean` | `Papers.arxiv_2310_20313.cyclicQuadCrossTerm`, `Papers.arxiv_2310_20313.cyclicEvenGonAltSum`, `Papers.arxiv_2310_20313.subEvenGonAltSum`, `Papers.arxiv_2310_20313.cyclicEvenGonAltSum_three_decomp`, `Papers.arxiv_2310_20313.cyclicEvenGonAltSum_three_neg` |
| Sec. 3.2, Theorem 3 (lines 465–518) | `MainResults.lean` | `Papers.arxiv_2310_20313.eq_of_mem_centeredCoCircularConfigSet_of_card_eq_three`, `Papers.arxiv_2310_20313.eq_of_isCenteredCosphericalPowerLawCentralConfig_plane_of_card_eq_three`, `Papers.arxiv_2310_20313.not_isCenteredCosphericalPowerLawCentralConfig_plane_of_card_eq_three` |
| Sec. 3.3, Lemma 6 (lines 524–550) | `CyclicPolygon.lean` | `Papers.arxiv_2310_20313.cyclicEvenGonAltSum_succ_decomp`, `Papers.arxiv_2310_20313.cyclicEvenGonAltSum_neg`, `Papers.arxiv_2310_20313.circleEvenGonAltSum_neg`, `Papers.arxiv_2310_20313.subEvenGonAltSum_neg`, `Papers.arxiv_2310_20313.invDistPowQuadForm_eq_two_mul_subEvenGonAltSum` |

## Statement Discrepancies

See `## Formalization Notes` for two minor typographical omissions in intermediate displayed
equations of Section 2 (Equation (1) missing exponent $\alpha$ on $r_{jk}$ in the middle sum,
and Equations (2)–(3) missing the factor $\frac{1}{2}$ between $U_\alpha$
and $\mathbf{m}^T H_{\mathbf{m}} \mathbf{m}$), together with their equal-mass equilateral-triangle
counterexamples in `Defs.lean`. All numbered lemmas and theorems hold as stated.

## Module Breakdown

| Module | Description |
|:--- |:--- |
| `PaperLib/Dynamics/NBody/PowerLaw.lean` | Coordinate-free $\alpha$-power-law potentials, central configurations, centered cospherical configurations, invariances, and unit-sphere centering theorem |
| `Papers/arxiv-2310.20313/Defs.lean` | Unit-circle geometry, $\mathcal{K}_0$, $U_\alpha$ partials, $\mathcal{CC}_0$, projection equivalence, $D_n$ matrices and actions, $H_{\mathbf{m}}$ quadratic form, and Section 2 equation counterexamples |
| `Papers/arxiv-2310.20313/DihedralCriterion.lean` | Planar circle-to-$\mathcal{CC}_0$ reduction, regular $n$-gon existence, strict convexity and Cors–Hall–Roberts minimizer $\theta_{\mathbf{m}}$, Lemma 2, and Wang's criterion (Lemma 3) |
| `Papers/arxiv-2310.20313/CyclicPolygon.lean` | Cyclic quadrilateral inequality (Lemma 4), Ptolemy proof ($0 < \alpha \le 1$), cyclic hexagon (Lemma 5) and $2k$-gon (Lemma 6) inequalities, and alternating-support quadratic-form bridge |
| `Papers/arxiv-2310.20313/MainResults.lean` | Proofs of Theorem 1 ($n + 1 + 1$), Theorem 3 ($k = 3$), Theorem 2 (two-group mass systems), bidirectional characterization, and $5$-/$6$-/$7$-body benchmark witnesses |
| `Papers/arxiv_2310_20313/` | Top-level paper umbrella re-exporting all modules |
