# `Papers/arxiv_2304_08238`: Gradient Estimates and Liouville Theorems for $\Delta_p v + a v^q = 0$

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`; zero
`megatheorem`s and zero conditional conjecture hypotheses) of every definition, intermediate lemma,
theorem, corollary, and remark in Jie He, Youde Wang, and Guodong Wei, *Gradient estimate for
solutions of the equation $\Delta_p v + a v^q = 0$ on a complete Riemannian manifold*
(`main.tex`, `arXiv:2304.08238v5`, updated 2023-09-17; `v1` submitted
2023-04-17; published in *Mathematische Zeitschrift*, 2024, DOI `10.1007/s00209-024-03446-3`).

> **Note on Theorem 1.3 (see `## Formalization Notes`):** Theorem 1.3 omits the side condition
> $a \ne 0$ when claiming non-existence of positive solutions under Eq. (1.4) or Eq. (1.5) on
> complete non-compact manifolds with $\mathrm{Ric} \ge 0$ (since $a = 0$ is permitted in
> Eqs. (1.4) and (1.5), where positive constants solve $\Delta_p v = 0$; see
> `Papers.arxiv_2304_08238.erratum_thm2_a_eq_zero` and
> `Papers.arxiv_2304_08238.not_theorem1_3_on_euclidean_r3_without_a_ne_zero`). We formalize both
> the sharp all-$a$ constancy theorem (`Papers.arxiv_2304_08238.theorem1_3_const_of_nonneg_ricci`)
> and the guarded non-existence theorems under $a \ne 0$ (`theorem1_3_liouville`,
> `theorem1_3_liouville_noncompact`, `theorem1_3_liouville_of_corollaryParams`), along with all
> downstream deductions.

## Source & Attribution

- **Title**: *Gradient estimate for solutions of the equation $\Delta_p v + a v^q = 0$ on a complete Riemannian manifold*
- **Author(s)**: Jie He, Youde Wang, Guodong Wei
- **Copyright**: Copyright © 2024 Jie He, Youde Wang, Guodong Wei (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.08238 (`arXiv:2304.08238v5`, updated 2023-09-17; `v1` submitted 2023-04-17); DOI: https://doi.org/10.1007/s00209-024-03446-3; Mathematische Zeitschrift
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Architecture

All results are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on
smooth Hausdorff boundaryless Riemannian manifolds (`TauCeti` `IsRiemannianManifold`,
`RiemannianBundle`, `leviCivitaConnection`, `mgradient`, and `TauCeti.riemannianVolume`), extending
the paper's $n > 2$ hypothesis to all dimensions $n \ge 2$ via the effective Saloff-Coste Sobolev
dimension $\nu = \mathrm{saloffCosteDim}\,n$.

### Shared `PaperLib` Prerequisites

| Module | Role |
| :--- | :--- |
| `PaperLib.Analysis.NonlinearPotentialPDE.PLaplaceRegularity` | Weak `p`-Laplace solutions `IsWeakPLaplaceSolOn` and interior `C^{1,α}`, `C²`, `C³` regularity away from critical points |
| `PaperLib.Geometry.Riemannian.PLaplaceDiv` | Divergence-form linearized `p`-Laplacian `linearizedPLaplaceDiv`, uniform ellipticity, exact `p`-Bochner identity for `ℒ_w(‖∇w‖^(2α))`, and local integration by parts |
| `PaperLib.Geometry.Riemannian.LinearizedBochner` | Normalized `p`-Bochner lower bounds for powers `‖∇w‖^(2α)` (`α ≥ 1`) with sharp trace-Newton decomposition |
| `PaperLib.Geometry.Riemannian.SaloffCoste` | Gradient–Lipschitz equivalence, smooth radial cutoffs, quantitative Bishop–Gromov doubling, local Poincaré, and Saloff-Coste's local `L²` Sobolev inequality (`n ≥ 2`) |
| `PaperLib.Geometry.Riemannian.PLaplaceCaccioppoli` | Weighted Caccioppoli–Saloff-Coste Sobolev integral inequality via positive-part truncations away from `{∇w = 0}` |
| `PaperLib.Geometry.Riemannian.PLaplaceLp` | Three-quarter geodesic ball local `L^γ` gradient estimate with explicit `(n, p, α₀, β)` constants |
| `PaperLib.Geometry.Riemannian.PLaplaceMoser` | Nash–Moser iteration on shrinking geodesic balls yielding half-ball `L^∞` (pointwise, `sSup`, `eLpNorm ⊤`), global gradient bounds, and Ricci-nonnegative constancy |

### Paper Modules (`Papers/arxiv_2304_08238/`, `namespace Papers.arxiv_2304_08238`)

| Module | Source Correspondence |
| :--- | :--- |
| `AlgebraicBounds.lean` | Eqs. (1.4)–(1.5), Corollary 1.2 regime equivalence, Remark 1 items (2)–(3) exponent bounds, Lemma 3.1 quadratic algebra, and unified `(heAlpha0, heBeta)` |
| `LogTransform.lean` | Eq. (1.1), Definition 2.1, logarithmic transform Eq. (2.1), interior `C³` regularity, and master Bochner inequality |
| `PointwiseBochner.lean` | Lemma 2.3 / Eq. (2.4), Section 3.1 Lemma 3.1, and unified bound Eq. (3.15) |
| `IntegralInequality.lean` | Lemma 2.2, Section 3.2, Lemma 3.2 and Eq. (3.28) (`n ≥ 2` and `n > 2`), plus `ℝ³` geodesic-ball witness |
| `LpEstimate.lean` | Section 3.3, Lemma 3.3 / Eq. (3.29) (`n ≥ 2` and `n > 2`), plus `ℝ³` geodesic-ball witness |
| `MainTheorems.lean` | Section 3.4 Lemma 3.4, Theorem 1.1 (restated as Theorem 3.5), Corollary 1.2, Theorem 1.3, Remark 1 item (3) semilinear Liouville deduction, Theorem 1.4, plus `ℝ³` witnesses |
| `Counterexamples.lean` | `p = 2` classical-to-weak bridge, `a = 0` counterexample and universal refutation (`erratum_thm2_a_eq_zero`, `not_theorem1_3_on_euclidean_r3_without_a_ne_zero`) on `ℝ³`, dimension/exponent sharpness witnesses (`n = 1` `cosh` on `ℝ`; `q = p - 1` `exp` on `ℝ³`), and `B(0, 2) ⊂ ℝ³` solution witness |
| `Papers/arxiv_2304_08238/` | Umbrella module re-exporting all seven modules |

## Main Source-to-Lean Correspondence

| Source Result (`main.tex`) | Lean Declaration(s) | Notes |
| :--- | :--- | :--- |
| Definition 2.1 | `Papers.arxiv_2304_08238.IsLaneEmdenPLaplaceSolOn` | Weak `p`-Laplace formulation on open subsets |
| Lemma 2.2 | `Papers.arxiv_2304_08238.lemma2_2_saloff_coste_sobolev`, `lemma2_2_saloff_coste_sobolev_three_le` | Recalls `TauCeti.Manifold.saloffCoste_sobolev_ball` ($n \ge 2$ and $n \ge 3$, $C^1$ cutoffs) |
| Lemma 2.3 / Eq. (2.4) | `Papers.arxiv_2304_08238.lemma2_3_linearized_bochner_identity` | Recalls `TauCeti.Manifold.linearizedPLaplaceDiv_norm_sq_rpow` |
| Lemma 3.1 | `Papers.arxiv_2304_08238.lemma3_1_case1`, `lemma3_1_case2`, `lemma3_1_unified` | Generalizes to $n \ge 2$ and arbitrary $\kappa \in \mathbb{R}$ |
| Lemma 3.2 (Section 3.2) | `Papers.arxiv_2304_08238.lemma3_2_integral_inequality`, `lemma3_2_integral_inequality_three_le` | Generalizes to $n \ge 2$ without $W^{2,2}_{\mathrm{loc}}$ across $\{\nabla u = 0\}$ |
| Lemma 3.3 / Eq. (3.29) | `Papers.arxiv_2304_08238.lemma3_3_lp_bound`, `lemma3_3_lp_bound_three_le` | Generalizes to $n \ge 2$ and arbitrary-sign $u = -(p - 1)\ln v$ |
| Lemma 3.4 | `Papers.arxiv_2304_08238.lemma3_4_moser_linfty` | Generalizes to $n \ge 2$ in pointwise, `sSup`, and `eLpNorm ⊤` forms |
| Theorem 1.1 (restated as Theorem 3.5) | `Papers.arxiv_2304_08238.theorem1_1_gradient_estimate`, `theorem1_1_pHarmonic` | Generalizes to $n \ge 2$ with explicit `heGradConst n p q` |
| Corollary 1.2 | `Papers.arxiv_2304_08238.corollary1_2_gradient_estimate` | Generalizes to $n \ge 2$ |
| Theorem 1.3 | `Papers.arxiv_2304_08238.theorem1_3_const_of_nonneg_ricci`, `theorem1_3_liouville`, `theorem1_3_liouville_noncompact`, `theorem1_3_liouville_of_corollaryParams` | Constancy for all $a \in \mathbb{R}$ and non-existence for $a \ne 0$ (see `## Formalization Notes`) |
| Remark 1 items (2)–(3) | `Papers.arxiv_2304_08238.remark1_2_serrin_zou_gap`, `remark1_3_wang_wei_improvement`, `remark1_3_semilinear_liouville`, `remark1_3_semilinear_liouville_noncompact` | Generalizes to $n \ge 2$ |
| Theorem 1.4 | `Papers.arxiv_2304_08238.theorem1_4_global_gradient_bound`, `theorem1_4_harnack` | Generalizes to $n \ge 2$ without requiring non-compactness |

## Formalization Notes

- **Side condition $a \ne 0$ in Theorem 1.3 (`main.tex:254-256`, proof lines `1077-1090`, specifically line `1089`, `arXiv:2304.08238v5`)**:
  - **Source statement and proof**: Theorem 1.3 states that if $(M, g)$ is a complete non-compact
    Riemannian manifold with nonnegative Ricci curvature and $(a, p, q)$ satisfies Eq. (1.4) or
    Eq. (1.5) of Theorem 1.1, then $\Delta_p v + a v^q = 0$ admits no positive solutions. Line
    1089 deduces from $\nabla v = 0$ that "$v$ is a constant and $\Delta_p v = 0$. This contradicts
    to equation (1.1) since $v$ is positive." However, as remarked after Theorem 1.1 on line 232,
    $a = 0$ is permitted in Eq. (1.4) ($0 \cdot (\dots) = 0 \ge 0$), and Eq. (1.5) is independent
    of $a$; when $a = 0$, every positive constant function $v \equiv c > 0$ solves
    $\Delta_p v + 0 \cdot v^q = 0$. On $(M, g) = \mathbb{R}^3$ ($n = 3 > 2$, complete, non-compact,
    $\mathrm{Ric} = 0$) with $(a, p, q) = (0, 2, 2)$, both Eqs. (1.4) and (1.5) hold while
    $v \equiv 1$ is a global strictly positive weak solution.
  - **Lean counterexample and refutation (standard Lean axioms)**:
    - `Papers.arxiv_2304_08238.erratum_thm2_a_eq_zero` (`Papers/arxiv_2304_08238/Counterexamples.lean`)
      verifies all standing and local hypotheses of Theorem 1.3 on `EuclideanSpace ℝ (Fin 3)`
      with `Cond1 3 0 2 2`, `Cond2 3 2 2`, `AdmissibleParams 3 0 2 2`, `∀ x, 0 < (1 : ℝ)`, and
      `IsLaneEmdenPLaplaceSolOn 𝓘(ℝ, EuclideanSpace ℝ (Fin 3)) 2 0 2 Set.univ (Function.const _ 1)`.
    - `Papers.arxiv_2304_08238.not_theorem1_3_on_euclidean_r3_without_a_ne_zero`
      (`Papers/arxiv_2304_08238/Counterexamples.lean`) proves the direct universal negation on
      $\mathbb{R}^3$ when `a ≠ 0` is omitted.
  - **Sharp formalization, guarded theorem, and downstream deductions**:
    - `Papers.arxiv_2304_08238.theorem1_3_const_of_nonneg_ricci`
      (`Papers/arxiv_2304_08238/MainTheorems.lean`) proves the sharp all-$a$ rigidity theorem:
      for every $a \in \mathbb{R}$ (recovering Wang–Zhang's $p$-harmonic Liouville theorem at
      $a = 0$), every global positive weak solution satisfies $\nabla v = 0$, is globally constant,
      and forces `a = 0` whenever `M` is nonempty.
    - `Papers.arxiv_2304_08238.theorem1_3_liouville` (`a ≠ 0`, `[Nonempty M]`),
      `Papers.arxiv_2304_08238.theorem1_3_liouville_noncompact` (`a ≠ 0`, `¬ CompactSpace M`),
      `Papers.arxiv_2304_08238.theorem1_3_liouville_of_corollaryParams` (under `CorollaryParams`,
      which implies `a ≠ 0`), and the non-vacuity witness
      `Papers.arxiv_2304_08238.theorem1_3_liouville_euclidean_r3_witness` establish the
      non-existence result and its joint-hypothesis satisfiability, along with the downstream
      Remark 1 item (3) deductions `Papers.arxiv_2304_08238.remark1_3_semilinear_liouville` and
      `Papers.arxiv_2304_08238.remark1_3_semilinear_liouville_noncompact` (where $a > 0$,
      $p = 2$).
