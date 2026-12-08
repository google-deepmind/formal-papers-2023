# Exploring a Modification of $d_p$ Convergence (`arXiv:2311.13450v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Brian Allen and Edward Bryden, *Exploring a Modification of $d_p$ Convergence* (`arXiv:2311.13450v3`, compiled source `d_pFinal_v4.tex`, DOI `10.1016/j.na.2024.113598`).

## Scope & Overview

This formalization proves all definitions, lemmas, propositions, theorems, and corollaries of the paper under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external megatheorems.

In Section 2.1, Proposition 2.6 (`d_pFinal_v4.tex`, Section 2.1) asserts that for arbitrary $D > 0$ and $p > n$, an isometry between $(M, d^D_{p,g,g_0})$ and $(M, d^D_{p,h,g_0})$ implies $(M, g)$ and $(M, h)$ are isometric Riemannian manifolds. We prove both:
1. a concrete counterexample and literal refutation of the arbitrary-$D > 0$ statement on the oriented flat $3$-torus $T^3 = \mathrm{UnitAddTorus}\ (\mathrm{Fin}\ 3)$ at $D = 1/8$, $p = 4$ (`Papers.arxiv_2311_13450.counterexample_prop_isometry_rigidity_small_D` and `Papers.arxiv_2311_13450.not_prop_isometry_rigidity_forall_pos`), and
2. the sharp repaired rigidity theorem holding above the Morrey threshold $D \ge \bar{D}(g, h, g_0, p)$ (`Papers.arxiv_2311_13450.exists_threshold_nonempty_riemannianIsometry_of_modifiedDpDist_equiv`).

## Statement Mapping

| Paper Reference (`d_pFinal_v4.tex`) | Mathematical Content | Lean Declaration (`Papers.arxiv_2311_13450.*` / Upstream) |
| :--- | :--- | :--- |
| Eq. (1) (`\label{def:dp}`) | Unmodified $d_{p,g}$ distance | `Bundle.ContMDiffRiemannianMetric.dpDist`, `modifiedDpDist_le_dpDist`, `exists_morrey_threshold_modifiedDpDist_eq_dpDist` |
| Definition 1.1 & Eq. (2)–(3) (`\label{def:Modifieddp2}`) | $(p-n)/p$-Hölder seminorm $\mathcal{H}_{p,g_0}(f)$, modified $d^D_{p,g,g_0}$ distance, $C^1$ density, and Hölder bound | `holderSeminorm`, `HasWeakGradEnergyLe`, `IsAdmissibleModifiedDp`, `modifiedDpDist`, `modifiedDpDist_le_holder`, `modifiedDpDist_eq_sSup_contMDiff_one` |
| Definition 1.2 (`\label{def:ManifoldClass}`) | Manifold class $\mathcal{N}_{g_0}(q_1, q_2, V_1, V_2, D)$ | `ManifoldClass`, `mem_manifoldClass_iff` |
| Theorem 1.3 (`\label{thm:Main Theorem}`) | Uniform convergence $d^D_{p,g_j,g_0} \to d^D_{p,g_0,g_0} = d_{p,g_0}$ for $D \ge \bar{D}(g_0)$ when $n \ge 3$, $p > 3n$ | `mainTheorem`, `mainTheorem_tendstoUniformly_dpDist`, `tendstoUniformly_modifiedDpDist` |
| Lemma 2.1 (`\label{lem:compactness_of_distance_functions}`) | Pre-compactness of $\{d^D_{p,g,g_0}\}$ in $C(M \times M, \mathbb{R})$ and sequential uniform convergence | `isCompact_closure_modifiedDpDist`, `exists_subseq_tendstoUniformly_modifiedDpDist` |
| Lemma 2.2 (`\label{PointwiseConvergence}`) | Pointwise convergence $d^D_{p,g,g_0}(x_1, x_2) \to d_g(x_1, x_2)$ as $p \to \infty$ for $D \ge D_0 + 2$ | `tendsto_modifiedDpDist_atTop_edist` |
| Corollary 2.3 | Uniform convergence $d^D_{p,g,g_0} \to d_g$ on $M \times M$ as $p \to \infty$ | `tendstoUniformly_modifiedDpDist_atTop_edist` |
| Lemma 2.4 | Scaling law $d^D_{p, \lambda^2 g, \lambda^2 g_0} = \lambda^{(p-n)/p} d^D_{p,g,g_0}$ | `modifiedDpDist_scaling` |
| Lemma 2.5 (`\label{lem:Smoothd_p}`) | Uniform convergence $d^D_{p,g_i,h_i} \to d^D_{p,g_\infty,h_\infty}$ under `frameTopology` convergence | `tendstoUniformly_modifiedDpDist_of_tendsto_frameTopology` |
| Proposition 2.6 | Counterexample at small $D > 0$ (`D = 1/8` on $T^3$) and sharp repair for $D \ge \bar{D}$ | `counterexample_prop_isometry_rigidity_small_D`, `not_prop_isometry_rigidity_forall_pos`, `exists_threshold_nonempty_riemannianIsometry_of_modifiedDpDist_equiv` |
| Proposition 2.7 (`\label{prop: Technical Gradient Check}`) | Equivalence $N^{1,p} \leftrightarrow W^{1,p}$ and minimal $p$-weak upper gradient $\lVert \nabla f \rVert_e$ | `newtonSobolev_iff_weakSobolev_and_minimal_upper_gradient` |
| Definition 2.8 (`\label{def-NormDeterminant}`) | Simultaneous $g_0$-orthonormal diagonalization of $g$ and formulas for $|g|_{g_0}, |g^{-1}|_{g_0}, \det(g)_{g_0}, \det(g^{-1})_{g_0}$ | `normDeterminant_diagonalize` |
| Lemma 2.9 | Determinant–norm bounds $\det(g)_{g_0} \le n^{-n/2} |g|_{g_0}^n$ and $\det(g^{-1})_{g_0} \le n^{-n/2} |g^{-1}|_{g_0}^n$ | `det_le_metricNorm_rpow`, `invDet_le_invMetricNorm_rpow` |
| Lemma 2.10 (`\label{lem:MetricCauchy}`) | Metric Cauchy–Schwarz $\omega(df, df) \le |\omega|_g |\nabla^g f|_g^2$ and $|g^{-1}|_h = |h|_g$ | `metricCauchy_bilinear`, `metricCauchy_abs_bilinear`, `metricCauchy_invMetric_symm` |
| Proposition 2.11 (`\label{prop:reverse_triangle_ineq_snowflake}`) | Snowflake reverse triangle inequality $\bigl||a|^t - |b|^t\bigr| \le |a - b|^t$ for $t \in (0, 1]$ | `abs_rpow_sub_abs_rpow_le` |
| Theorem 3.1 (`\label{LimInfEst}`) | Dirichlet $p$-energy convergence and pointwise $\liminf$ estimate | `tendsto_energy_of_metric_bounds`, `limInfEst_eventually`, `limInfEst` |
| Theorem 3.3 (`\label{thm:pointwiseBelow}`) & Remark 3.4 | Pointwise $\limsup$ estimate and exponent-comparison implications | `limSupEst_eventually`, `limSupEst` |
| Joint-Hypothesis Non-Vacuity Witness | Simultaneous witness for orientability, `ManifoldClass`, and `mainTheorem` on $T^3$ | `nonvacuity_witness_flatTorus3` |

## Module Structure

### `Papers/arxiv_2311_13450/`
- [Papers/arxiv_2311_13450/](Papers/arxiv_2311_13450/) — root umbrella re-exporting all modules.
- [Defs.lean](Papers/arxiv_2311_13450/Defs.lean) — core definitions, scaling, $C^1$ density, Morrey threshold coincidence, `ManifoldClass` (Definition 1.2), and Section 2.2 algebraic/analytic estimates (Definition 2.8, Lemmas 2.9–2.10, Proposition 2.11).
- [Properties.lean](Papers/arxiv_2311_13450/Properties.lean) — Section 2.1 distance properties (Lemmas 2.1–2.2, Corollary 2.3, Lemmas 2.4–2.5), repaired Proposition 2.6, and Proposition 2.7.
- [Counterexample.lean](Papers/arxiv_2311_13450/Counterexample.lean) — counterexample and literal refutation of Proposition 2.6 (`d_pFinal_v4.tex`, Section 2.1) at small $D > 0$ on `UnitAddTorus (Fin 3)`.
- [LimInfEstimate.lean](Papers/arxiv_2311_13450/LimInfEstimate.lean) — Theorem 3.1 (`LimInfEst`).
- [LimSupEstimate.lean](Papers/arxiv_2311_13450/LimSupEstimate.lean) — Theorem 3.3 (`thm:pointwiseBelow`).
- [MainTheorem.lean](Papers/arxiv_2311_13450/MainTheorem.lean) — Theorem 1.3 (`thm:Main Theorem`), Remark 3.4 exponent bridges, and unconditional `T³` witness.

### Reusable Foundations Added in `PaperLib/`
- `PaperLib/Geometry/RiemannianMetric/RelativeSpectral.lean` — relative metric endomorphism $T_{g_0}(g)$, ordered eigenvalues, continuity, Hilbert–Schmidt norms, AM–GM determinant bounds, and cotangent Cauchy–Schwarz.
- `PaperLib/Geometry/RiemannianMetric/DpEuclideanLocalization.lean`, `DpAsymptoticRigidity.lean`, `DpRigidity.lean` — unmodified $d_{p,g}$ distance, $C^1$ density, Euclidean blow-up asymptotic rigidity, and Riemannian isometry rigidity via Myers–Steenrod.
- `PaperLib/Geometry/Riemannian/MyersSteenrod.lean` — Myers–Steenrod smooth Riemannian isometry theorem from metric-space isometries.
- `PaperLib/Geometry/Riemannian/ManifoldSobolevMorrey.lean`, `ManifoldMorreyCompactness.lean` — coordinate-chart pushforward of weak $W^{1,p}$ gradients, global Morrey Hölder embedding, and Arzelà–Ascoli / Rellich compactness on compact manifolds.
- `PaperLib/Geometry/Riemannian/UpperGradientChart.lean`, `UpperGradientLift.lean`, `UpperGradientEquiv.lean`, `UpperGradientSobolev.lean` — equivalence between Newton–Sobolev spaces $N^{1,p}$ and weak manifold Sobolev spaces $W^{1,p}$ and identification of $|\nabla f|$ as the minimal $p$-weak upper gradient.

## Formalization Notes

1. **Proposition 2.6 (`d_pFinal_v4.tex`, Section 2.1, `arXiv:2311.13450v3`):** The proposition as printed asserts that if $(M, d^D_{p,g,g_0})$ and $(M, d^D_{p,h,g_0})$ are isometric metric spaces for any $p > n$ and $D > 0$, then $(M, g)$ and $(M, h)$ are isometric Riemannian manifolds. When $D > 0$ is small enough that the Hölder constraint $\mathcal{H}_{p,g_0}(f) \le D$ dominates the $p$-Dirichlet energy constraint for both $g$ and $h$, both modified distances degenerate to $D \cdot d_{g_0}^{(p-n)/p}$. Specifically, on the oriented flat $3$-torus $T^3 = \mathrm{UnitAddTorus}\ (\mathrm{Fin}\ 3)$ with $g_0 = g = \mathrm{flatMetric}\ 3$, $h = 4 g_0$, $p = 4 > 3$, and $D = 1/8$, both $d^{1/8}_{4,g_0,g_0}$ and $d^{1/8}_{4,h,g_0}$ equal $\frac{1}{8} d_{g_0}^{1/4}$ (`Papers.arxiv_2311_13450.counterexample_prop_isometry_rigidity_small_D`, `Papers.arxiv_2311_13450.not_prop_isometry_rigidity_forall_pos`), whereas $(T^3, g_0)$ and $(T^3, h)$ are not isometric (`Vol(T^3, g_0) = 1 \ne 8 = Vol(T^3, h)`). Adding the Morrey threshold hypothesis $D \ge \bar{D}(g, h, g_0, p) > 0$ yields the valid rigidity statement formalized in `Papers.arxiv_2311_13450.exists_threshold_nonempty_riemannianIsometry_of_modifiedDpDist_equiv`.
2. **Proof-internal exponent steps (`d_pFinal_v4.tex`, Section 3):** All remaining statements in the paper hold as written. In Theorem 3.1 (`LimInfEst`), the monotonicity direction of $k \mapsto k(p-1)/(k+1-n)$ is stated in reverse, which we bypass by applying Hölder's inequality directly at the conjugate endpoint exponents $n$ and $n/(n-1)$ (used in `tendsto_integral_weight_sub_one` and `tendsto_integral_eig_sub_one`, together with $n - 1$ and $(n - 1)/(n - 2)$ in `tendsto_integral_prod_eig_sub_one`). In Theorem 3.3 (`thm:pointwiseBelow`), the intermediate norm metric in the Cauchy–Schwarz step is $g_j$ rather than $g_0$ (resolved via the duality identity $|g_j^{-1} - g_0^{-1}|_{g_j} = |g_j - g_0|_{g_0}$ and Vitali/Chebyshev $L^r$ convergence for $0 < r < 1$), and the conjugate exponent $\eta' = \frac{5n}{5n - 12}$ satisfies $\eta' / p < 2/3 < 1$ rather than $\eta' < 1$, which likewise yields $L^{\eta'/p}$ convergence via Vitali/Chebyshev convergence in measure.

## Source & Attribution

- **Title**: *Exploring a modification of dp convergence*
- **Author(s)**: Brian Allen, Edward Bryden
- **Copyright**: Copyright © 2023 Brian Allen, Edward Bryden (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.13450 (`arXiv:2311.13450v3`); DOI: https://doi.org/10.1016/j.na.2024.113598; Nonlinear Analysis
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
