# Formalization of `arXiv:2305.01781v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Alexander Fominyh, *"A method for finding a solution to the nonsmooth
differential inclusion of a special structure"* (`arXiv:2305.01781v1`, `2023-05-02`), carried out
entirely inside `namespace Papers.arxiv_2305_01781` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with zero new `PaperLib/` modules, zero megatheorems, and
zero conjecture axioms.

## Formalization Notes

Discrepancies documented during formalization of Alexander Fominyh, *"A method for finding a
solution to the nonsmooth differential inclusion of a special structure"*, `arXiv:2305.01781v1`
(`template.tex`). All counterexamples and adjusted formulations are
formalized in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

1. **Missing minus sign in Eq. `(5.7)` (`template.tex:525–529`, and
   `template.tex:475–481`)**
   - *Source text*: In the general Section 6 formulation and its preceding scalar
     derivative (`template.tex:475–481`), the printed formula writes
     `\overline\partial\big(-\overline a_{ij} \max_{p=1,\dots,k_j} f_{i,j_p}(x)\psi_i^*\big)` as
     the convex hull of `+ \overline a_{ij} f'_{i,j_p}(x)\psi_i^*`, omitting the minus sign in
     contrast with Eq. `(4.5)` (`template.tex:389–395`), Eq. `(100)` (`template.tex:537`), and
     the later gradient formula at `template.tex:906`, all of which carry `-\overline a_{ij}`.
   - *Counterexample*:
     `Papers.arxiv_2305_01781.errata_eq57_sign_counterexample`
     (`PointwiseSuperdifferential.lean`), instantiated at $n = 1$, $r = 1$, $k_0 = 2$,
     $\overline a_{00} = 1$, $f_{0,0,0}(x) = f_{0,0,1}(x) = x_0$, $\psi^* = 1$.
   - *Adjusted formulation*:
     `Papers.arxiv_2305_01781.hasSuperdiffAt_neg_scaled_max`
     (`PointwiseSuperdifferential.lean`) restores the factor `-\overline a_{ij} \psi^*`.

2. **Missing `= 0` in the sufficiency clause of Theorems 5.2 and 6.2 (`template.tex:437–444, 686–693`)**
   - *Source text*: Both Theorem 5.2 at `template.tex:443` and Theorem 6.2 at `template.tex:692` state *"If one has $I(x^*, z^*)$, then condition ... is
     also sufficient"*, omitting the equality `$I(x^*, z^*) = 0$` needed for global optimality.
   - *Counterexample*:
     `Papers.arxiv_2305_01781.errata_thm52_62_sufficiency_counterexample`
     (`MinimumConditions.lean`), constructing a smooth $n = 1$, $m = 1$, $T = 1$ boundary-value
     problem where $(x_0, z_0) = (0, 0)$ solves the BVP with $I(0, 0) = 0$, while
     $(x^*(t), z^*(t))$ satisfies $\overline\partial I(x^*(t), z^*(t)) = \{0\}$ for all
     $t \in [0, 1]$ with $I(x^*, z^*) > 0$.
   - *Adjusted formulation*:
     `Papers.arxiv_2305_01781.thm52_repaired_sufficiency` and
     `Papers.arxiv_2305_01781.thm62_repaired_sufficiency` (`MinimumConditions.lean`), requiring
     $I(x^*, z^*) = 0$.

3. **Pure-branch majorant family $\mathcal{I}$ on $\{h_i = 0\}$ and discontinuous descent iterates
   leaving $C_n[0, T]$ (`template.tex:893–896, 904, 953, 987`)**
   - *Source text*: Section 8 defines steepest descent on $C_n[0, T] \times P_n[0, T]$
     (`template.tex:893–896, 953`) and claims (`template.tex:904, 987`) that for any $(x, z)$ there
     exists a piecewise pure-branch selection $\hat I \in \mathcal{I}$ with $\hat I(x, z) = I(x, z)$
     matching the directional derivative of $I$. When $h_i(x(t), z(t)) = 0$ on a nontrivial
     interval strictly inside the interval $F_i(x(t))$, every pure branch $b(s)$ has
     $\hat I(x, z) > I(x, z)$, and steepest-descent directions $G_1(t)$ can be discontinuous so
     that iterates $x_{(k)} + \alpha_k G_1$ lie in $P_n[0, T] \setminus C_n[0, T]$ (as in
     `template.tex:914–939`).
   - *Counterexample*:
     `Papers.arxiv_2305_01781.errata_sec8_pureBranch_and_cn_counterexample`
     (`SurrogateBranches.lean`).
   - *Adjusted formulation*: Extend the ambient descent iterate space to
     `Papers.arxiv_2305_01781.PiecewisePairSpace` ($P_n[0, T] \times P_n[0, T]$) and replace
     $\mathcal{I}$ by the convexified branch-selection family $\mathcal{I}^*$
     (`convBranchSurrogateTotal`, `exists_convBranchSurrogate_tangent_dirDeriv`), proving
     convergence $\lim_{k \to \infty} \Psi_P(x_k, z_k) = 0$ and
     $\lim_{k \to \infty} \Psi(x_k, z_k) = 0$ (`tendsto_totalGeneralPiecewiseSteepestSlope_zero`,
     `tendsto_totalGeneralSteepestSlope_zero` in `FunctionalSteepestDescent.lean`).

## Source & Attribution

- **Title**: *A method for finding a solution to the nonsmooth differential inclusion of a special structure*
- **Author(s)**: Alexander Fominyh
- **Copyright**: Copyright © 2023 Alexander Fominyh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01781 (`arXiv:2305.01781v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Notes

- **Pinned source**: `arXiv:2305.01781v1` (`template.tex`, 9 sections).
- **Axioms**: Standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`); no custom
  axioms, no megatheorems, and no conjecture axioms.
- **Canonical shared carriers**: `EuclideanSpace ℝ (Fin n)`, `WithLp 2 (PhaseVec n × PhaseVec n)`,
  `Matrix (Fin n) (Fin n) ℝ`, `MeasureTheory.Lp`, `WeakDual`, `intervalIntegral`, `ContDiff` from
  `Mathlib`; `Convex.supportFun` (`PaperLib.Geometry.Convex.LpMinkowski.Basic`);
  `TauCeti.finsetMinEnvelope` and `TauCeti.activeMinSet`
  (`PaperLib.Analysis.MinimaxEnvelope.FiniteMin`); `IntervalSubdivision.uniform` and
  `IntervalSubdivision.piecewiseLinear` (`PaperLib.Analysis.BoundedVariation.Polygonal.Basic`);
  and `TauCeti.Analysis.Convex.Caratheodory`.
- **Formalization notes**: Three discrepancies in `arXiv:2305.01781v1` are verified with explicit
  standard-Lean-axioms counterexamples and adjusted formulations in
  `## Formalization Notes`:
  1. Missing minus sign in Eq. `(5.7)` (`template.tex:525–529`, `template.tex:475–481`): refuted by
     `errata_eq57_sign_counterexample` and repaired in `hasSuperdiffAt_neg_scaled_max`.
  2. Missing `= 0` in the sufficiency clause of Theorems 5.2 and 6.2 (`template.tex:443, 692`):
     refuted by `errata_thm52_62_sufficiency_counterexample` and repaired in
     `thm52_repaired_sufficiency` and `thm62_repaired_sufficiency`.
  3. Pure-branch majorants $\mathcal{I}$ on $\{h_i = 0\}$ and steepest-descent steps leaving
     $C_n[0, T]$ (`template.tex:893–896, 904, 953, 987`): refuted by
     `errata_sec8_pureBranch_and_cn_counterexample` and repaired via `PiecewisePairSpace`
     ($P_n[0, T] \times P_n[0, T]$) and convexified surrogates $\mathcal{I}^*$
     (`convBranchSurrogateTotal`, `tendsto_totalGeneralPiecewiseSteepestSlope_zero`,
     `tendsto_totalGeneralSteepestSlope_zero`).
- **Joint non-vacuity & Section 9 numerical examples**:
  - `finiteMinSteepestDescent_nonvacuous` (`FiniteSteepestDescent.lean`): nontrivial 2-branch 1D
    min-envelope steepest-descent witness starting at the nonsmooth kink $x_0 = 0$.
  - `zero_functionalSteepestDescent_nonvacuous` and `nontrivial_functionalSteepestDescent_nonvacuous`
    (`FunctionalSteepestDescent.lean`): zero and nonzero trigonometric eigenfunction witnesses
    satisfying every hypothesis of `IsFunctionalSteepestDescentSeq`,
    `tendsto_totalGeneralPiecewiseSteepestSlope_zero`, and `tendsto_totalGeneralSteepestSlope_zero`.
  - `Examples.lean` (`totalSpecial_ex1_zero`, `isSpecialBVPSolution_xSol_ex1`,
    `totalSpecial_xSol_ex1_eq_zero`, `isMin_totalSpecial_xSol_ex1`,
    `hasFunctionalSuperdiffAt_totalSpecial_xSol_ex1`, `ex1_nonvacuity_hypotheses`;
    `totalGeneral_ex2_zero`, `isGeneralBVPSolution_xSol_ex2`, `totalGeneral_xSol_ex2_eq_zero`,
    `isMin_totalGeneral_xSol_ex2`, `hasFunctionalSuperdiffAt_totalGeneral_xSol_ex2`,
    `ex2_nonvacuity_hypotheses`; `multiBranch_active_ex2`,
    `multiBranch_pointwise_superdiff_nontrivial_ex2`,
    `multiBranch_functional_superdiff_nontrivial_ex2`): verifies the paper's two Section 9
    boundary-value examples (exact solutions, initial costs $I(0, 0) = 1$ and $I(0, 0) = 65/8$,
    and multi-branch non-singleton superdifferentials on $s(x) = x_1 - x_2 = 0$).
    The five trajectory figures in the source archive (`1.png`–`5.png`) depict
    these Section 9 numerical discretization runs (step sizes $2 \times 10^{-1}$ and $10^{-1}$,
    5 and 66 iterations) and contain no independent definitions or theorem statements; the
    numerical discretization runs themselves are outside the scope of static symbolic proof
    verification.

## Module Map

- [`Papers/arxiv_2305_01781/`](Papers/arxiv_2305_01781/): root umbrella re-exporting all 17 leaf
  modules.
- [`Defs.lean`](Papers/arxiv_2305_01781/Defs.lean): Euclidean phase spaces `PhaseVec`, `PhasePair`, coordinate $\ell^1$
  norm `phaseL1Norm`, matrix row pairings, right-hand directional derivatives `HasRightDirDerivAt`,
  and Demyanov–Rubinov finite-dimensional superdifferentials `HasSuperdiffAt` (Section 2).
- [`TrajectorySpace.lean`](Papers/arxiv_2305_01781/TrajectorySpace.lean): piecewise-continuous trajectories
  `IsPiecewiseContinuousOn` (with finite one-sided limits), Hilbert space `IntervalL2`, normed
  spaces `StateControlSpace` ($C_n \times P_n$) and `PiecewisePairSpace` ($P_n \times P_n$),
  weak$^*$ embedding `l2ToWeakDual`, Hahn–Banach/Banach–Alaoglu compactness
  `isCompact_l2ToWeakDual_image`, and `HasFunctionalSuperdiffAt` (Sections 2, 5–6).
- [`InclusionProblem.lean`](Papers/arxiv_2305_01781/InclusionProblem.lean): special & general differential inclusion BVP
  predicates (`IsSpecialBVPSolution`, `IsGeneralBVPSolution`), penalty functionals $\upsilon$,
  $\varphi$, $\chi$, $\omega$, $I$ (`totalSpecial`, `totalGeneral`), and specialization embedding
  `specialBranchFun` (Sections 3–4, 6).
- [`VariationalReduction.lean`](Papers/arxiv_2305_01781/VariationalReduction.lean): sliding-mode controls, compact interval
  and support-function characterizations, Remark 4.1 distance formula `hGeneralCoord_eq_infDist`,
  unique active sphere maximizer, variational equivalence `totalGeneral_eq_zero_iff_isGeneralBVPSolution`,
  and trajectory reconstruction (Sections 3–6).
- [`SmoothPenalties.lean`](Papers/arxiv_2305_01781/SmoothPenalties.lean): pointwise gradient curves `chiGradCurve`,
  `omegaGradCurve`, `upsilonGradCurve` and singleton weak$^*$ functional superdifferentials of
  $\chi$, $\omega$, $\upsilon$ (Section 5).
- [`PointwiseSuperdifferential.lean`](Papers/arxiv_2305_01781/PointwiseSuperdifferential.lean): finite-max superdifferential
  rules, Note 1 counterexample `errata_eq57_sign_counterexample` and repair
  `hasSuperdiffAt_neg_scaled_max`, Bonnans–Shapiro directional derivatives, and pointwise
  superdifferentials of $\frac{1}{2} h_i^2$ and $\frac{1}{2} \|h\|^2$ (Sections 5–6).
- [`Superdifferential.lean`](Papers/arxiv_2305_01781/Superdifferential.lean): selector sets $\overline\partial \varphi(x, z)$,
  weak$^*$ compactness `isCompact_weakDual_phiGeneralSelectorSet`, measurable selector
  integral-min interchange, and Theorems 5.1 & 6.1 for $\varphi$ and $I$ (Sections 5–6).
- [`MinimumConditions.lean`](Papers/arxiv_2305_01781/MinimumConditions.lean): injectivity `l2ToWeakDual_injective`,
  Theorems 5.2 & 6.2 weak$^*$/$L^2$ necessity ($\overline\partial I = \{0\}$), Note 2
  counterexample `errata_thm52_62_sufficiency_counterexample`, and repaired $I = 0$ sufficiency
  (Sections 5–6).
- [`SteepestDescentSelector.lean`](Papers/arxiv_2305_01781/SteepestDescentSelector.lean): measurable maximum-norm vertex
  selection in $\overline\partial I(x(t), z(t))$, `exists_max_norm_totalGeneralSelectorL2`, and
  pointwise a.e. optimality conditions `thm52_necessity_totalSpecial_ae` and
  `thm62_necessity_totalGeneral_ae` (Sections 5–7).
- [`SteepestDescentDir.lean`](Papers/arxiv_2305_01781/SteepestDescentDir.lean): steepest descent direction
  `steepestDescentDirL2`, inner-product minimization over $\overline\partial I(x, z)$, and strict
  descent `exists_pos_lt_totalGeneral_steepestDescent` (Section 7).
- [`InterpolationApprox.lean`](Papers/arxiv_2305_01781/InterpolationApprox.lean): Lemma 7.1 $L^2$ convergence of uniform
  piecewise linear interpolants `lemma71_piecewiseLinear_L2_approx` (Section 7).
- [`FiniteSteepestDescent.lean`](Papers/arxiv_2305_01781/FiniteSteepestDescent.lean): finite-dimensional minimax
  steepest-descent convergence Theorem 8.1 (`tendsto_finiteMinSteepestSlope_zero`), nontrivial
  witness `finiteMinSteepestDescent_nonvacuous`, and the worked 1D discontinuous-direction
  functional example `toyMinSqFunctional` / `toyDirG` (Section 8).
- [`SurrogateBranches.lean`](Papers/arxiv_2305_01781/SurrogateBranches.lean): steepest-descent slopes
  `totalGeneralSteepestSlope` ($\Psi$) and `totalGeneralPiecewiseSteepestSlope` ($\Psi_P$),
  pure-branch family `pureBranchTotal`, Note 3 counterexamples
  `errata_sec8_pureBranch_and_cn_counterexample`, and convexified surrogate family
  `convBranchSurrogateTotal` ($\mathcal{I}^*$) with universal majorization (Section 8).
- [`SurrogateDescentBounds.lean`](Papers/arxiv_2305_01781/SurrogateDescentBounds.lean): Lemma 8.3 quadratic upper bound
  `quadratic_upper_bound_of_lip_grad`, exact surrogate line derivative
  `hasDerivAt_convBranchSurrogateTotal_line`, and `convBranchSurrogateTotal_quadratic_upper_bound`
  (Section 8).
- [`SurrogateTangent.lean`](Papers/arxiv_2305_01781/SurrogateTangent.lean): measurable tangent surrogate existence
  `exists_convBranchSurrogate_tangent_dirDeriv`, directional bound
  `piecewiseRightDirDeriv_le_convBranchSurrogateGrad`, uniform gradient bound, slope nonpositivity,
  monotonicity $\Psi_P \le \Psi$, and optimality (Section 8).
- [`FunctionalSteepestDescent.lean`](Papers/arxiv_2305_01781/FunctionalSteepestDescent.lean): steepest-descent sequences
  `IsFunctionalSteepestDescentSeq`, monotone descent, Theorem 8.4 and Remark 8.5 stationarity
  `tendsto_totalGeneralPiecewiseSteepestSlope_zero` and `tendsto_totalGeneralSteepestSlope_zero`,
  and joint non-vacuity witnesses `zero_functionalSteepestDescent_nonvacuous` and
  `nontrivial_functionalSteepestDescent_nonvacuous` (Section 8).
- [`Examples.lean`](Papers/arxiv_2305_01781/Examples.lean): Section 9 Examples 1 and 2, initial costs, exact BVP solutions,
  global minima, and joint non-vacuity of Theorems 5.1–5.2 and 6.1–6.2 (Section 9).
