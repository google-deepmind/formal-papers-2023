# A Limit of Nonplanar 5-Body Central Configurations Is Nonplanar (`arXiv:2308.12901`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free, under standard Lean axioms Lean 4 (`v4.36.0`, `module` system) formalization of:

- **Authors**: Alain Albouy and Antonio Carlos Fernandes
- **Title**: *A limit of nonplanar 5-body central configurations is nonplanar*
- **e-Print**: [arXiv:2308.12901](https://arxiv.org/abs/2308.12901)
- **Source**: `AlbouyFernandes_5bodies_v2.tex`
- **Package modules**: `Papers/arxiv_2308_12901/` (`Papers.«arxiv-2308.12901»`)
- **Dependencies**: `Mathlib` (Layer 1), `TauCeti` (Layer 2: `TauCeti.Analysis.*`, `TauCeti.Geometry.RealAlgebraic.*`), Layer 3 `PaperLib` (`PaperLib.Dynamics.NBody.{Basic,WintnerConley,DimensionPersistence}`, `PaperLib.Analysis.AnalyticOMinimality.PowerField.PuiseuxWitness`), and intra-paper modules (`Papers.«arxiv-2308.12901».*`). All declarations depend solely on the standard Lean axioms `[propext, Classical.choice, Quot.sound]`.

## Formalization Notes

All mathematical claims in `AlbouyFernandes_5bodies_v2.tex` were audited during formalization. One missing non-degeneracy hypothesis ($N \ge 2$) was identified and verified with a compiling Lean counterexample; structural remarks on Theorem 1.2 and coordinate-free formulations are noted below.

---

### 1. Proposition 2.2 omits the $N \ge 2$ hypothesis (`AlbouyFernandes_5bodies_v2.tex`)

1. **Source location**: `AlbouyFernandes_5bodies_v2.tex`, Section 2, Proposition 2.2:
   > "In a central configuration with positive masses, the center of attraction $q_0$ is the center of mass of the configuration, and the multiplier $\lambda$ is positive."
2. **Note**: When $N = 1$, there are no distinct body pairs, so the gravitational gradient vanishes identically ($\gamma_1 = 0$). Consequently:
   - Choosing $q_0 = q_1 = q_G$ makes $\lambda (q_1 - q_0) = 0 = -\gamma_1$ hold for *every* $\lambda \in \mathbb{R}$, including $\lambda \le 0$ (e.g., $\lambda = -1 < 0$ or $\lambda = 0$).
   - Choosing $\lambda = 0$ makes $0 \cdot (q_1 - q_0) = 0 = -\gamma_1$ hold for *every* point $q_0 \in E$, including $q_0 \ne q_G$.
   The proof on line 145 implicitly assumes $N \ge 2$ when arguing that $-\gamma_i$ is a nontrivial sum of attraction vectors toward the remaining bodies.
3. **Compiling Lean counterexample**: `Dynamics.exists_centerOfAttraction_counterexample_fin_one` in `Papers/arxiv-2308.12901/VariationalHessian.lean` constructs, in any nontrivial real inner-product space $E$, a positive-mass collision-free $1$-body configuration $(m, q)$ and a center $q_0 \ne \mathrm{barycenter}\, m\, q$ satisfying both:
   - `(-1 : ℝ) • (q i - 0) = -newtonianGrad m q i` ($\lambda = -1 < 0$), and
   - `(0 : ℝ) • (q i - q₀) = -newtonianGrad m q i` ($q_0 \ne q_G$).
   Positive non-vacuity for $N = 2$ is witnessed by `Dynamics.exists_centerOfAttraction_witness`.
4. **Amended Lean formalization**: `Dynamics.centerOfAttraction_eq_barycenter_and_lam_pos` in `Papers/arxiv-2308.12901/VariationalHessian.lean` includes the sharp hypothesis `(hN : 2 ≤ N)` and establishes $q_0 = \mathrm{barycenter}\, m\, q$, $0 < \lambda$, and `IsCentralConfigWith m q lam`.

---

### Structural Notes (No Mathematical Falsehood)

- **Theorem 1.2 (`AlbouyFernandes_5bodies_v2.tex`)**: Formalized **unconditionally** with zero extra `PosSemidef` or `continuous_path` hypotheses: `Dynamics.posSemidef_shiftedWintnerConley_mul_diagonal_of_planar_five` (`Papers/arxiv-2308.12901/PlanarFiveHessian.lean`) proves $Z\,\mathrm{diag}(m) \succeq 0$ for every planar ($d \le 2$) positive-mass $5$-body central configuration via the Krediet–Laura–Andoyer (KLA) determinant identity and five-point planar geometry (`Papers/arxiv-2308.12901/PlanarFiveSigns.lean`), and `Dynamics.amendedHessian_vertical_nondegenerate_of_planar_five`, `Dynamics.amendedHessian_vertical_neg_of_planar_five`, `Dynamics.amendedHessian_vertical_neg_iff_of_planar_five`, `Dynamics.amendedHessian_vertical_neg_of_critical_planar_five`, and `Dynamics.amendedHessian_vertical_neg_iff_of_critical_planar_five` (`Papers/arxiv-2308.12901/MainTheorems.lean`) establish the exact Theorem 1.2 statement and sharp `iff` equivalence unconditionally. Meanwhile, `Dynamics.exists_rank_two_albouy_ineq_not_posSemidef` ($Z = 40 u u^\top - v v^\top$) illustrates algebraically why left-kernel, rank-2, positive-trace, and Albouy–Moeckel pair-positivity constraints alone do not force `PosSemidef` without Newtonian distance geometry.
- **Proposition 4.8 (`AlbouyFernandes_5bodies_v2.tex`)**: Formalized in full generality for an arbitrary $2$-plane `(Submodule.span ℝ {n})ᗮ` in any $3$-dimensional real inner-product space $E$ (`Dynamics.brehm_pyramid_exists_unique`, `Dynamics.brehm_height_bounds`), rather than only the coordinate $xy$-plane in $\mathbb{R}^3$.

## Source & Attribution

- **Title**: *A limit of nonplanar 5-body central configurations is nonplanar*
- **Author(s)**: Alain Albouy and Antonio Carlos Fernandes
- **Source**: [https://arxiv.org/abs/2308.12901](https://arxiv.org/abs/2308.12901) (latest arXiv record: [`arXiv:2308.12901v2`](https://arxiv.org/abs/2308.12901v2), 2023-10-22); DOI: [10.1007/s00205-023-01949-7](https://doi.org/10.1007/s00205-023-01949-7); Journal reference: Arch. Rational Mech. Anal. (2024) 248:12
- **Copyright**: Copyright © 2023 Alain Albouy and Antonio Carlos Fernandes (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2308_12901/` and `Papers/arxiv-2308.12901/**/*.lean`) and accompanying `README.md` is a modified, adapted work generated autonomously by AI from the source preprint: informal definitions, lemmas, and theorems were translated into Lean 4 declarations with machine-checked proofs (and any formalization discrepancies recorded in `## Formalization Notes`). Nothing in this formalization implies endorsement by, or affiliation with, the original authors or copyright holders.

## Module Architecture

| Module | Mathematical Scope |
|:--- |:--- |
| `PaperLib/Dynamics/NBody/WintnerConley.lean` (Layer 3) | Coordinate-free configuration dimension `configDim`, Wintner–Conley & shifted Wintner–Conley matrices `shiftedWintnerConley`, symmetry of $Z\,\mathrm{diag}(m)$, rank–dimension inequality $\mathrm{rank}\, Z + d \le N - 1$, Albouy–Moeckel trace positivity and equilateral simplex characterization, Conley's collinear rigidity and PSD theorem, perpendicular-bisector collinearity obstruction, and matrix-rank upper semicontinuity |
| `PaperLib/Dynamics/NBody/DimensionPersistence.lean` (Layer 3) | Upper-semicontinuity left-kernel obstruction `exists_nontrivial_leftKer_of_tendsto_higher_dim`, unconditional persistence for simplex limits, collinear limits, and $N \le 4$, canonical open-conjecture predicates `DimensionPersistenceConjectureFor` and `NoFlatDziobekConjectureFor` with $N \le 4$ proofs, and conditional codimension-one persistence `dimensionPersistence_codim_one_of_noFlatDziobek` |
| `Papers/arxiv-2308.12901/VariationalHessian.lean` | Amended potential $U + \frac{\lambda}{2} I$, center-of-attraction theorem (`Prop. 2.2` + $N = 1$ counterexample), critical-point characterization (`Prop. 2.3`), bilinear Hessian block structure & vertical projection (`Prop. 1.5`, `Prop. 1.6`, `Prop. 2.7`), short vertical-degeneracy limit obstruction (`Prop. 1.4` via Layer 3 `DimensionPersistence`), and Moeckel's negative vertical eigenvalue (`Thm. 1.3`) |
| `Papers/arxiv-2308.12901/PuiseuxCurveSelection.lean` | Section 3 normalization steps (i)–(ii), pigeonhole vertical-coordinate extraction, and Hampton–Moeckel Puiseux curve selection on $(\mathbb{C} \setminus \{0\})^r$ (`Prop. 3.1`) |
| `Papers/arxiv-2308.12901/TaylorParametrization.lean` | Convergent complex Taylor parametrization (`Prop. 3.2`) and constructive vertical degeneracy proof of `Prop. 1.4` |
| `Papers/arxiv-2308.12901/DziobekConfigurations.lean` | Dziobek equations for rank-one shifted Wintner–Conley matrices (`Prop. 4.5`) and $(N - 2)$-dimensional configurations (`Prop. 4.6`), subconfiguration equidistance (`Prop. 4.7`), cocircular radius bounds, Brehm pyramid existence, uniqueness, and height inequalities on arbitrary $2$-planes in $3$-dimensional real inner-product spaces (`Prop. 4.8`), flat rank-one $5$-body $\Delta_k \ne 0$ obstruction (`Prop. 4.9`), and square pyramid witness |
| `Papers/arxiv-2308.12901/FourPointGeometry.lean` | Planar signed-area determinant `orient2D`, strict and weak quadrilateral convexity (`IsStrictConvexQuad`, `IsConvexQuad`), similarity normalization `normUpper`, and four-body Dziobek sign eliminations (`Prop. 5.1`, `Prop. 5.2`, `Prop. 5.3`) |
| `Papers/arxiv-2308.12901/FivePointElimination.lean` | Five-point `++++-` convex-plus-interior elimination (`Prop. 5.4`) and complete impossibility of planar $5$-body Dziobek sign tables (`Tables A & B` and collinear boundary configurations) |
| `Papers/arxiv-2308.12901/PlanarFiveSigns.lean` | Discrete `Sign3` and Krediet–Laura–Andoyer (KLA) / Stewart planar five-body sign eliminations (`Cases 1–3`) |
| `Papers/arxiv-2308.12901/PlanarFiveHessian.lean` | Unconditional positive semidefiniteness of $Z(m, q, \lambda)\,\mathrm{diag}(m)$ for every positive-mass planar $5$-body central configuration (`posSemidef_shiftedWintnerConley_mul_diagonal_of_planar_five`) and centered-square witness |
| `Papers/arxiv-2308.12901/MainTheorems.lean` | Planar $5$-body nondegeneracy ($\mathrm{rank}\, Z = 2$), unconditional Theorem 1.2 vertical Hessian negativity (`amendedHessian_vertical_nondegenerate_of_planar_five`, `amendedHessian_vertical_neg_of_planar_five`, `amendedHessian_vertical_neg_iff_of_planar_five`, `amendedHessian_vertical_neg_of_critical_planar_five`, `amendedHessian_vertical_neg_iff_of_critical_planar_five`), Section 5 rank-2 algebraic sharpness counterexample, Theorem 1.1 (`configDim_eq_of_tendsto_centralConfig_fin_five`, `configDim_eq_of_tendsto_seq_fin_five`, `configDim_eq_of_tendsto_centralConfig_fin_five_constructive`), centered-square witness, and $N \le 5$ base cases of `DimensionPersistenceConjectureFor` and `NoFlatDziobekConjectureFor` |
| `Papers/arxiv_2308_12901/` | Root umbrella re-exporting all nine paper modules (`Papers.«arxiv-2308.12901»`) |

## Paper-to-Lean Correspondence

| Paper Item (`AlbouyFernandes_5bodies_v2.tex`) | Primary Lean Declaration(s) |
|:--- |:--- |
| Theorem 1.1 (line 92) & §6 ($n \le 4$, collinear, simplex, lines 551–557) | `Dynamics.configDim_eq_of_tendsto_centralConfig_fin_five`, `Dynamics.configDim_eq_of_tendsto_seq_fin_five`, `Dynamics.configDim_eq_of_tendsto_centralConfig_fin_five_constructive`, `Dynamics.configDim_eq_of_tendsto_centralConfig_of_card_le_four`, `Dynamics.configDim_eq_of_tendsto_collinear_limit`, `Dynamics.configDim_eq_of_tendsto_simplex` |
| Theorem 1.2 (line 99) | `Dynamics.posSemidef_shiftedWintnerConley_mul_diagonal_of_planar_five`, `Dynamics.amendedHessian_vertical_nondegenerate_of_planar_five`, `Dynamics.amendedHessian_vertical_neg_of_planar_five`, `Dynamics.amendedHessian_vertical_neg_iff_of_planar_five`, `Dynamics.amendedHessian_vertical_neg_of_critical_planar_five`, `Dynamics.amendedHessian_vertical_neg_iff_of_critical_planar_five`, `Dynamics.exists_centered_square_strict_neg_vertical_hessian` |
| Theorem 1.3 (Moeckel, line 104) | `Dynamics.exists_neg_vertical_hessian_of_nonregular`, `Dynamics.exists_neg_vertical_hessian_of_planar` |
| Proposition 1.4 (short & constructive, lines 108, 222, 246–249) | `Dynamics.exists_nontrivial_leftKer_of_tendsto_higher_dim` (Layer 3), `Dynamics.exists_nontrivial_vertical_degeneracy_of_tendsto_higher_dim`, `Dynamics.exists_nontrivial_vertical_degeneracy_constructive` |
| Propositions 1.5, 1.6, 2.7 (lines 113, 117, 210) | `Dynamics.inHessianKer_project_vertical`, `Dynamics.inHessianKer_iff_vecMul_shiftedWintnerConley_of_vertical`, `Dynamics.exists_nontrivial_vertical_degeneracy_iff` |
| Propositions 2.2 & 2.3 (lines 143, 147) | `Dynamics.centerOfAttraction_eq_barycenter_and_lam_pos`, `Dynamics.exists_centerOfAttraction_counterexample_fin_one`, `Dynamics.isCentralConfigWith_iff_critical_amendedPotential` |
| Propositions 3.1 & 3.2 (lines 236, 242) | `exists_puiseux_curve_of_dominant_coord`, `exists_puiseux_curve_of_infinite_torus`, `Dynamics.exists_taylor_centralConfig_parametrization` |
| Propositions 4.1 & 4.2 (lines 268, 274) | `Dynamics.shiftedWintnerConley_diag_add_sub_offdiag_nonneg`, `Dynamics.trace_shiftedWintnerConley_nonneg`, `Dynamics.shiftedWintnerConley_eq_zero_iff_equilateral` |
| Propositions 4.5–4.9 | `Dynamics.rank_shiftedWintnerConley_eq_one_iff`, `Dynamics.isCentralConfigWith_iff_dziobek_of_configDim_eq`, `Dynamics.dziobek_subconfig_of_delta_eq_zero`, `Dynamics.brehm_pyramid_exists_unique`, `Dynamics.brehm_height_bounds`, `Dynamics.not_flat_dziobek_five_of_delta_zero` |
| Propositions 5.1–5.4 & Flat 5-Body Impossibility (lines 442–541) | `Dynamics.impossible_convex_four_signs_ppmm`, `Dynamics.impossible_concave_four_signs_mppp`, `Dynamics.ordered_convex_four_bounds`, `Dynamics.impossible_convex_four_plus_interior_signs_ppppm`, `Dynamics.impossible_planar_five_dziobek_signs` |
| Open Conjectures ($6 \le n \le 945$ / $n \ge 6$, lines 95, 290–292) | `Dynamics.DimensionPersistenceConjectureFor`, `Dynamics.NoFlatDziobekConjectureFor`, `Dynamics.dimensionPersistence_codim_one_of_noFlatDziobek` (Layer 3), `Dynamics.dimensionPersistenceConjectureFor_of_le_five`, `Dynamics.noFlatDziobekConjectureFor_five` |

## Verification Commands

```bash
lake build PaperLib.Dynamics.NBody.WintnerConley PaperLib.Dynamics.NBody.DimensionPersistence
lake exe runLinter --no-build PaperLib.Dynamics.NBody.WintnerConley PaperLib.Dynamics.NBody.DimensionPersistence
lake exe module-system PaperLib Papers
lake exe axioms --module 'Papers.«arxiv-2308.12901»'
lake exe axioms --module PaperLib.Dynamics.NBody.WintnerConley
lake exe axioms --module PaperLib.Dynamics.NBody.DimensionPersistence
```
