# Vertically invariant minimal surfaces in unimodular semidirect products (`arXiv:2307.14716v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of David Moya, *Vertically invariant minimal surfaces in unimodular semidirect products* (`arXiv:2307.14716v1`, `math.DG`), compiled in the module `Papers.arxiv_2307_14716` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero external axiomatized theorems and zero open-conjecture assumptions.

## Source & Attribution

- **Title**: *Vertically invariant minimal surfaces in unimodular semidirect products*
- **Author(s)**: David Moya
- **Copyright**: Copyright © 2023 David Moya (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.14716 (`arXiv:2307.14716v1`); arXiv math.DG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Formalization Notes

- **Axioms**: Every theorem and lemma builds solely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Source coverage**: All compiled definitions, derivations, propositions, theorems, and remarks in `main.tex` (`arXiv:2307.14716v1`, Sections 2–7) are formalized, including nine localized statement, domain, and typographical discrepancies resolved with concrete counterexamples and sharp repairs in [Formalization Notes](#formalization-notes) and [Errata.lean](Papers/arxiv_2307_14716/Errata.lean).
- **Figures**: The six figures in the source (`fig1.pdf`–`fig4.pdf`, `invKcurve.pdf`, and `invKsurface.pdf`) depict numerical curves and surfaces illustrating explicit solutions and introduce no additional definitions or proof steps.

## Canonical Carriers and Reused Infrastructure

- **Metric semidirect products & Riemannian isometries**: `TauCeti.SemidirectR2R A` and `completeSpace_ofRiemannianMetric` (`PaperLib.Geometry.MetricLieGroup.SemidirectProduct`), left-invariant Levi-Civita connection `LieAlgebra.metricLeviCivita` (`PaperLib.Geometry.MetricLieGroup.Milnor`), and `RiemannianIsometry`, `IsometryClass.isometry`, and `EMetricSpace.ofRiemannianMetric` (`TauCeti`/`Mathlib`).
- **Heisenberg space**: Thurston's model `TauCeti.Nil` (`TauCeti.Geometry.Manifold.Riemannian.Nil.Basic`) bridged explicitly to `TauCeti.SemidirectR2R nilMatrix` and the symmetric model of Figueroa–Mercuri–Pedrosa.
- **Planar Euclidean geometry**: `EuclideanGeometry.{rot90, rot90CLM, planarRot, planarSignedCurvature, planarCross}` (`PaperLib.Geometry.Euclidean.PlanarCurve`), `EuclideanGeometry.reflection`, and `InnerProductGeometry.angle` (`Mathlib`).
- **Differential equations & special functions**: `ODE_solution_unique_*`, `IsPicardLindelof`, Gronwall trajectory stability bounds, and `Real.arsinh` (`Mathlib`), plus `TauCeti.realSign` (`PaperLib.Analysis.Sobolev.Stampacchia.Lattice`) and `Real.arccot` (`PaperLib.MeasureTheory.IntegralGeometry.Kernels`).

## Module Map

- [Papers/arxiv_2307_14716/](Papers/arxiv_2307_14716/): Top-level module re-exporting all submodules below.
- [Geometry.lean](Papers/arxiv_2307_14716/Geometry.lean): Sections 2–4 and eq. (40) of Section 7 — coordinate metric (3), Levi-Civita connection table (4), right-invariant Killing fields (5), vertical translations (6) and Definition 1, first and second fundamental forms (11)–(18), CMC ODE (20), unimodular normal-form matrices and specializations (21), (23), (24), (31), and flat `Ẽ(2)` Gaussian curvature formula.
- [Nil.lean](Papers/arxiv_2307_14716/Nil.lean): Section 5 — minimal ODE (25) in `Nil₃`, Proposition 2 (equations (26)–(27)), Proposition 3 (non-attainment of `kπ / 2`), Remark 4 (global existence and axis-graph monotonicity), first integral `J = (1 + y²) tan² θ`, reduced system (28), diffeomorphism `f_a`, explicit integration (29)–(30), isomorphism and isometry `Ξ` with Figueroa–Mercuri–Pedrosa Theorem 6 minimal graphs, and Remark 5 asymptotics.
- [E2Minimal.lean](Papers/arxiv_2307_14716/E2Minimal.lean): Sections 6, 6.1, and 6.2 (Theorem 6, Parts 1–5) — flat `Ẽ(2)` minimal ODE (33)/(35), planar signed curvature equivalence, Type I lines through the origin, curvature bound `|κ| ≤ 1/2`, Type I vs Type II strict-convexity dichotomy, global existence, curvature decay `κ → 0`, curvature ODE, and `SO(2)` invariance.
- [E2TypeII.lean](Papers/arxiv_2307_14716/E2TypeII.lean): Section 6.2 (Theorem 6, Part 6) — support function `ξ`, normal line `r`, explicit closed-form Type II profile in the `(γ'(t₀), Jγ'(t₀))` frame, existence and uniqueness of `t₀` with `κ'(t₀) = 0`, global minimum of `‖γ‖`, reflection symmetry across `r`, unique critical point of `ξ`, characterization and infinitude of self-intersections along `r`, intersection angles, and non-vacuity witness.
- [E2NonFlatMinimal.lean](Papers/arxiv_2307_14716/E2NonFlatMinimal.lean): Section 6.3 — non-flat `Ẽ(2)` metric for `c ≥ 1`, minimal ODE (38), global existence (Proposition 7), compact-interval continuous dependence as `c → 1⁺` (repairing the arbitrary-interval statement at `main.tex:695`), Proposition 8 (constant-angle axis classification for `c > 1`, bound `|κ| ≤ c / 2`, escape to infinity, and `κ(t) → 0`), and literature Remark 9.
- [ZeroGaussianCurvature.lean](Papers/arxiv_2307_14716/ZeroGaussianCurvature.lean): Section 7 — constant and zero Gaussian curvature systems (40) and (41), radial first integral `J = x cos θ + y sin θ`, linear radius-squared law (42)/(43), maximal open intervals `I₁`, `I₂`, `ℝ` (repairing closed endpoints printed at `main.tex:796`), explicit polar angle primitive (44) with orientation sign `ε` and global initial angle `zeroGaussInitAngle`, derivative verification, and vertical right circular cylinder identity (`a = 0`).
- [ZeroGaussianCompleteness.lean](Papers/arxiv_2307_14716/ZeroGaussianCompleteness.lean): Section 7 (Proposition 10, `main.tex:738, 796, 825–827`) — global Riemannian isometry `SemidirectR2R (e2Matrix 1) ≃ E3`, closedness and metric completeness of `a = 0` vertical right circular cylinders, polar coordinate representation for connected solutions, topological non-closedness and metric incompleteness for `a ≠ 0` on open connected domains, finite-arc-length curvature/mean-curvature blow-up at `a / 4 - r₀² / a`, and full classification `zeroGauss_classification`.
- [Errata.lean](Papers/arxiv_2307_14716/Errata.lean): Concrete standard-Lean-axioms counterexamples and sharp repairs for the nine source discrepancies catalogued in [Formalization Notes](#formalization-notes).
- [Formalization Notes](#formalization-notes): Detailed mathematical log of source discrepancies and verified repairs.

## Source Correspondence

| Source location (`main.tex`) | Key Lean declarations (`Papers.arxiv_2307_14716.*`) |
| :--- | :--- |
| Section 2 (eqs. (1)–(6), Def. 1) | `coordMetricInner_eq_inner`, `coordMetricInner_expand`, `lc_e0_e0`–`lc_e2_e2`, `rightKillingCoords`, `verticalTranslation_mk`, `verticallyInvariantParam`, `verticallyInvariantSurface` |
| Section 3 (eqs. (7)–(20)) | `firstFundForm_from_frame`, `secondFundForm_from_frame`, `eight_mul_rpow_mul_meanCurvatureValue`, `meanCurvatureValue_eq_iff`, `IsVerticallyInvariantCmc` |
| Section 4 (eqs. (21)–(24)) | `solMatrix`, `nilMatrix`, `e2Matrix`, `meanCurvatureValue_solMatrix`, `meanCurvatureValue_solMatrix_one`, `meanCurvatureValue_nilMatrix`, `meanCurvatureValue_e2Matrix`, `meanCurvatureValue_zero` |
| Section 5, Prop. 2 (eqs. (26)–(27)) | `IsNilMinimalCurve`, `isNilMinimalCurve_sol1`, `isNilMinimalCurve_sol2`, `constant_angle_classification_nil` |
| Section 5, Prop. 3 & Remark 4 | `theta_ne_mul_pi_div_two_of_isNilMinimalCurve`, `strictMono_or_strictAnti_xy_of_nonconstant_nilMinimalCurve`, `existsUnique_global_nilMinimalCurve` |
| Section 5 (eqs. (28)–(30)) | `nilFirstIntegral_const`, `IsNilFirstIntegralSystem`, `isNilFirstIntegralSystem_imp_isNilMinimalCurve`, `nilDiffMap`, `nilDiffInv`, `nilExplicitX`, `nilExplicitY`, `nilMinimalCurve_eq_nilExplicit_of_mem_Ioo`, `nonconstant_nilMinimalCurve_reduces_to_Ioo` |
| Section 5, Remark 5 (FMP & limits) | `nilToSemidirectMulEquiv`, `nilToSemidirectDiffeomorph`, `heisenbergToSemidirect_inner_eq`, `heisenbergToSemidirect_fmpMinimalGraph`, `fmpGenerator_reparam_eq_nilExplicitX`, `verticallyInvariantSurface_nil_sol1`, `nil_large_a_limit_of_firstIntegral`, `nil_small_a_limit_of_firstIntegral` |
| Section 6–6.1 (eqs. (31)–(33)) | `meanCurvatureValue_e2Matrix_one`, `verticalTranslation_e2Matrix_one`, `IsFlatE2MinimalAngle`, `IsFlatE2MinimalCurve`, `IsTypeIFlatE2Minimal` |
| Section 6.2, Theorem 6, Parts 1–5 | `flatE2MinimalCurve_abs_curvature_le_half`, `eq_line_of_gamma_eq_zero`, `flatE2MinimalCurve_dichotomy`, `exists_global_flatE2MinimalCurve`, `flatE2MinimalCurve_tendsto_curvature_zero`, `flatE2MinimalCurve_curvature_ode`, `flatE2MinimalCurve_of_mem_specialOrthogonalGroup` |
| Section 6.2, Theorem 6, Part 6 | `flatE2SupportFunction`, `flatE2NormalLine`, `flatE2TypeIIProfile`, `flatE2MinimalCurve_unique_deriv_curvature_zero`, `flatE2MinimalCurve_norm_unique_critical_global_min`, `flatE2MinimalCurve_reflection_symmetry`, `flatE2MinimalCurve_supportFunction_unique_critical`, `flatE2MinimalCurve_selfIntersections`, `flatE2MinimalCurve_typeII_theorem6_part6`, `exists_typeII_flatE2MinimalCurve` |
| Section 6.3, Prop. 7, `c → 1⁺`, Prop. 8 & Rem. 9 | `expOp_e2Matrix_eq`, `IsNonFlatE2MinimalAngle`, `existsUnique_global_nonFlatE2MinimalAngle`, `tendsto_nonFlatE2MinimalAngle_c_one`, `constant_angle_classification_nonFlatE2`, `nonFlatE2_tendsto_curvature_zero` |
| Section 7 (eqs. (40)–(44)) | `gaussianCurvatureValue_e2Matrix_one`, `IsFlatE2ConstGauss`, `IsFlatE2ZeroGauss`, `radius_sq_eq_linear`, `zeroGaussOpenInterval`, `no_global_solution_of_driftParam_ne_zero`, `zeroGaussAnglePrimitive`, `hasDerivAt_zeroGaussAnglePrimitive`, `zeroGaussOrientationSign`, `zeroGaussInitAngle`, `zeroGaussSol_isFlatE2ZeroGauss`, `verticallyInvariantSurface_circle_eq_cylinder` |
| Section 7, Prop. 10 (`main.tex:738, 796, 825–827`) | `toVecRiemannianIsometry`, `isometry_toVec_e2Matrix_one`, `isClosed_e2_cylinder`, `isComplete_e2_cylinder`, `zeroGauss_polar_coords`, `not_isClosed_and_not_isComplete_of_isOpen`, `finite_length_curvature_blowup_of_maximal_zeroGauss`, `zeroGauss_classification` |

## Formalization Notes

All formalizations are checked against `main.tex` (`arXiv:2307.14716v1`). Every item below is a localized statement, domain, index, or typographical discrepancy repaired in the formalization and verified with concrete standard-Lean-axioms counterexamples in [Errata.lean](Papers/arxiv_2307_14716/Errata.lean), [Geometry.lean](Papers/arxiv_2307_14716/Geometry.lean), [Nil.lean](Papers/arxiv_2307_14716/Nil.lean), [E2TypeII.lean](Papers/arxiv_2307_14716/E2TypeII.lean), [E2NonFlatMinimal.lean](Papers/arxiv_2307_14716/E2NonFlatMinimal.lean), and [ZeroGaussianCurvature.lean](Papers/arxiv_2307_14716/ZeroGaussianCurvature.lean).

### 1. System (28) at `a = 0` (`main.tex:430`)

- **Compiled source**: In Section 5 (`main.tex:411-430`), system (28) imposes $(1 + y^2) \frac{y'^2}{1 - y'^2} = a \in [0, \infty)$ with $x' = \cos\theta$, $y' = \sin\theta$, and line 430 states: *"If $a = 0$, from (28) we deduce that the solution of this system is given by (27)."*
- **Mathematical discrepancy and repair**: Along (27) ($\theta \equiv \pi / 2$, $y(t) = t + y_0$), the denominator $1 - y'(t)^2 = 1 - \sin^2(\pi / 2) = 0$ vanishes identically, and the cleared-denominator form $(1 + y^2)(y')^2 = a(1 - (y')^2)$ evaluates at $a = 0$ to $1 + (t + y_0)^2 \ge 1 \ne 0$. Conversely, any regular solution ($1 - \sin^2\theta \ne 0$) of (28) at $a = 0$ has $y' = \sin\theta = 0$ and constant $y$, corresponding to (26) up to orientation ($\cos\theta \in \{-1, 1\}$), which also agrees with the explicit formula (29) at $a = 0$. Solution (27) corresponds instead to the $a \to +\infty$ limit.
- **Lean witnesses**: `Papers.arxiv_2307_14716.isNilFirstIntegralSystem_zero_sol1`, `Papers.arxiv_2307_14716.nilFirstIntegralSystem_sol2_singular`, `Papers.arxiv_2307_14716.isNilFirstIntegralSystem_zero_characterization`, and `Papers.arxiv_2307_14716.nilExplicitY_zero_const` in [Errata.lean](Papers/arxiv_2307_14716/Errata.lean).

### 2. Remark 5(3) First Integral and Parameter Limits (`main.tex:493`)

- **Compiled source**: In Section 5, Remark 5(3) (`main.tex:493`) writes: *"When $a \to +\infty$, from the equation $(1 + y^2)\cot\theta = a$ we have that $\theta \to 0$ uniformly. Therefore the family of solutions described by (29) and (30) converge to the solution (26) in Proposition 2 when $a \to +\infty$."*
- **Mathematical discrepancy and repair**: By the derivation in `main.tex:404-415`, the conserved quantity for (29)–(30) ($\theta \in (0, \pi / 2)$) is $J = (1 + y^2)\tan^2\theta = a$, not $(1 + y^2)\cot\theta = a$. Consequently:
  - as $a \to +\infty$ (for locally bounded $|y(a)| \le M$), $(\tan\theta)^{-1} \le \sqrt{(1 + M^2)/a} \to 0$, so $\theta(a) \to \pi / 2$ (converging locally to (27)), not $0$;
  - as $a \to 0^+$, $\tan\theta \le \sqrt{a}$, so $\theta(a) \to 0$ uniformly in $y \in \mathbb{R}$ (converging to (26)).
- **Lean witnesses**: `Papers.arxiv_2307_14716.nilFirstIntegral_cot_erratum_ne` in [Nil.lean](Papers/arxiv_2307_14716/Nil.lean) (numeric divergence at $y = 0$, $\theta = \arctan 2$, and limit along $y = 0$), and `Papers.arxiv_2307_14716.nil_large_a_limit_of_firstIntegral` and `Papers.arxiv_2307_14716.nil_small_a_limit_of_firstIntegral` in [Errata.lean](Papers/arxiv_2307_14716/Errata.lean).

### 3. Theorem 6, Part 6 Self-Intersection Parameters and Proof Inner Product (`main.tex:584, 657`)

- **Compiled source**:
  1. In Theorem 6, Part 6 (`main.tex:578-585`): line 578 asserts only *"there exists a unique $t_0 \in \mathbb{R}$ such that $\kappa'(t_0) = 0$"*, without setting $t_0 = 0$, while line 584 writes *"$\gamma(t_1) = \gamma(t_2) \Rightarrow t_1 = \pm t_2$"*.
  2. In the injectivity proof (`main.tex:657`), the text writes *"$\xi(t_3) = |\gamma(t_3)|$. Since $\xi = \langle\gamma, J\gamma\rangle \le |\gamma|$, then $\langle\gamma(t_3), \gamma(t_3)\rangle = 0$."*
- **Mathematical discrepancy and repair**:
  1. Without shifting the parameter so that $t_0 = 0$ (which is done only inside the proof at line 617), reflection symmetry maps $t_0 - u$ to $t_0 + u$, so distinct self-intersections satisfy $t_1 + t_2 = 2 t_0$ rather than $t_1 = -t_2$. Under the normalization $t_0 = 0$, $t_1 = \pm t_2$ holds.
  2. In line 657, $\langle\gamma, J\gamma\rangle = 0$ identically for any curve; the support function is $\xi = \langle\gamma, J\gamma'\rangle$ satisfying $|\xi(t)| \le \|\gamma(t)\|$. An extremum $t_3$ of $\|\gamma\|^2$ satisfies $\langle\gamma(t_3), \gamma'(t_3)\rangle = 0$ (not $\langle\gamma(t_3), \gamma(t_3)\rangle = 0$, which cannot occur for Type II curves), which directly yields $\kappa'(t_3) = 0$ from (37).
- **Lean witnesses**: `Papers.arxiv_2307_14716.flatE2MinimalCurve_typeII_theorem6_part6` in [E2TypeII.lean](Papers/arxiv_2307_14716/E2TypeII.lean) proves the general $t_1 + t_2 = 2 t_0$ relation (and $t_1 = \pm t_2$ when $t_0 = 0$ inside `flatE2MinimalCurve_selfIntersections`); `Papers.arxiv_2307_14716.flatE2_typeII_selfIntersection_ne_neg` (Type II counterexample at $t_0 = 1$ with $t_1 \ne \pm t_2$) and `Papers.arxiv_2307_14716.flatE2_inner_self_rot90_vs_supportFunction` in [Errata.lean](Papers/arxiv_2307_14716/Errata.lean).

### 4. Unbounded-Interval Continuous Dependence at `c → 1⁺` (`main.tex:695`)

- **Compiled source**: In Section 6.3 (`main.tex:695`), after Proposition 7, the text asserts that for fixed initial data, *"for every $\varepsilon > 0$ and for every interval $I \subset \mathbb{R}$ there exists $\delta > 0$ such that if $1 \le c < 1 + \delta$ then $|\gamma(t) - \gamma_c(t)| < \varepsilon$ for every $t \in I$."*
- **Mathematical discrepancy and repair**: While continuous dependence holds uniformly on every compact interval $[a, b] \subset \mathbb{R}$ (formalized via Gronwall's lemma in `tendsto_nonFlatE2MinimalAngle_c_one`), uniform $\varepsilon$-closeness fails on unbounded intervals such as $I = [0, \infty)$. For initial data $(x_0, y_0, \theta_0) = (0, 0, \pi / 4)$, the flat $c = 1$ solution is $(t/\sqrt{2}, t/\sqrt{2}, \pi/4)$, whereas for every $c \in (1, 11/10]$ any solution $(x_c, y_c, \theta_c)$ staying within distance $1/4$ of it on $[0, \infty)$ faces a barrier $\theta_* = \pi/4 + \frac{c^2 - 1}{4(1 + c^2)}$: remaining above $\theta_*$ drives $(y_c - x_c)'$ positively away from $0$, while entering $\theta_c \le \theta_*$ traps $\theta_c' \le -\kappa / t$ for large $t$ and forces $\theta_c < \pi/4 - 1/4$.
- **Lean witnesses**: `Papers.arxiv_2307_14716.nonFlatE2_c_one_unbounded_interval_erratum` in [Errata.lean](Papers/arxiv_2307_14716/Errata.lean) (counterexample on `[0, ∞)` with `ε = 1 / 4`), and `Papers.arxiv_2307_14716.tendsto_nonFlatE2MinimalAngle_c_one` in [E2NonFlatMinimal.lean](Papers/arxiv_2307_14716/E2NonFlatMinimal.lean) (compact-interval repair).

### 5. Gaussian Curvature Denominator in (40) (`main.tex:749`)

- **Compiled source**: In Section 7, eq. (40) (`main.tex:749`), the third equation prints
  $$K = -\frac{1 + (y\cos\theta - x\sin\theta)\theta'}{(1 + (x\cos\theta + y\sin\theta))^2}.$$
- **Mathematical discrepancy and repair**: Computing $K = \frac{eg - f^2}{EG - F^2}$ from equations (11) and (16)–(18) for $A = \begin{pmatrix} 0 & -1 \\ 1 & 0 \end{pmatrix}$ gives $EG - F^2 = 1 + (x\cos\theta + y\sin\theta)^2$ and $eg - f^2 = -\frac{1 + (y\cos\theta - x\sin\theta)\theta'}{1 + (x\cos\theta + y\sin\theta)^2}$, so the true denominator has an inner square:
  $$K = -\frac{1 + (y\cos\theta - x\sin\theta)\theta'}{(1 + (x\cos\theta + y\sin\theta)^2)^2}.$$
  Unlike the printed denominator, $(1 + (x\cos\theta + y\sin\theta)^2)^2 \ge 1$ never vanishes (whereas the printed denominator vanishes at $(x, y, \theta) = (-1, 0, 0)$). Equation (41) ($K = 0$) is unaffected.
- **Lean witnesses**: `Papers.arxiv_2307_14716.gaussianCurvatureValue_e2Matrix_one` and `Papers.arxiv_2307_14716.gaussianCurvatureValue_e2Matrix_one_printed_ne` in [Geometry.lean](Papers/arxiv_2307_14716/Geometry.lean), and `Papers.arxiv_2307_14716.gaussianCurvature_e2Matrix_one_erratum` in [Errata.lean](Papers/arxiv_2307_14716/Errata.lean) (evaluating to $-1/25 \ne -1/9$ at $(2, 0, 0, 0)$).

### 6. Closed Endpoints of Maximal Intervals `I₁, I₂` (`main.tex:796`)

- **Compiled source**: In Section 7 (`main.tex:796`), for $a = 2(x_0\cos\theta_0 + y_0\sin\theta_0) \ne 0$ and $r_0^2 = x_0^2 + y_0^2$, the maximal interval of definition of a solution of (41) is printed with closed endpoints: $I_1 := [a/4 - r_0^2/a, \infty)$ if $a > 0$, and $I_2 := (-\infty, a/4 - r_0^2/a]$ if $a < 0$.
- **Mathematical discrepancy and repair**: At the endpoint $t_* = a/4 - r_0^2/a$, the radicand $g(t_*)^2 = -a^2 + 4at_* + 4r_0^2 = 4(y(t_*)\cos\theta(t_*) - x(t_*)\sin\theta(t_*))^2$ vanishes, forcing $y(t_*)\cos\theta(t_*) - x(t_*)\sin\theta(t_*) = 0$ and contradicting $(y\cos\theta - x\sin\theta)\theta' = -1$ in (41). Hence no differentiable solution on a connected interval containing $0$ can contain $t_*$; the true maximal intervals of existence are open: $(a/4 - r_0^2/a, \infty)$ for $a > 0$ and $(-\infty, a/4 - r_0^2/a)$ for $a < 0$.
- **Lean witnesses**: `Papers.arxiv_2307_14716.printedZeroGaussClosedInterval`, `Papers.arxiv_2307_14716.printedZeroGaussClosedInterval_endpoint_erratum`, `Papers.arxiv_2307_14716.zeroGauss_closedInterval_erratum_pos` (`(1, 1, 0)`, $a = 2$, $t_* = -1/2$), and `Papers.arxiv_2307_14716.zeroGauss_closedInterval_erratum_neg` (`(-1, 1, 0)`, $a = -2$, $t_* = 1/2$) in [Errata.lean](Papers/arxiv_2307_14716/Errata.lean), and `Papers.arxiv_2307_14716.zeroGaussOpenInterval` and `Papers.arxiv_2307_14716.solution_domain_subset_zeroGaussOpenInterval` in [ZeroGaussianCurvature.lean](Papers/arxiv_2307_14716/ZeroGaussianCurvature.lean).

### 7. Missing Orientation Sign `ε` in (44) (`main.tex:794, 819–820`)

- **Compiled source**: In Section 7 (`main.tex:794, 819-820`), solving $1 = (r')^2 + r^2(\alpha')^2$ writes $\alpha'(t) = +\frac{g(t)}{2|a t + r_0^2|}$ and integrates with a `+` sign before the primitive in (44).
- **Mathematical discrepancy and repair**: Along any connected solution of (41) containing $0$, $r^2 \alpha' = x\sin\theta - y\cos\theta$ never vanishes and has constant sign $\varepsilon = \mathrm{sgn}(x_0\sin\theta_0 - y_0\cos\theta_0) \in \{-1, 1\}$, so $\alpha'(t) = \varepsilon\frac{g(t)}{2|a t + r_0^2|}$. When $x_0\sin\theta_0 - y_0\cos\theta_0 < 0$ (for example $(1, 1, 0)$, where $a = 2$ and $\varepsilon = -1$), the true derivative is $\alpha'(0) = -1/2$, whereas the unsigned choice $+1/2$ gives $y'_+(0) = 1 \ne \sin(0) = 0$ and fails (41).
- **Lean witnesses**: `Papers.arxiv_2307_14716.zeroGauss_missing_orientation_sign_erratum` in [Errata.lean](Papers/arxiv_2307_14716/Errata.lean), and `Papers.arxiv_2307_14716.zeroGaussOrientationSign` and `Papers.arxiv_2307_14716.zeroGaussPolarAngle` in [ZeroGaussianCurvature.lean](Papers/arxiv_2307_14716/ZeroGaussianCurvature.lean).

### 8. Initial Polar Angle `\arctan(y_0 / x_0)` in (44) (`main.tex:819–820`)

- **Compiled source**: Equation (44) (`main.tex:819-820`) writes $\alpha(0) = \arctan(y_0 / x_0)$ unconditionally for all $(x_0, y_0) \ne (0, 0)$.
- **Mathematical discrepancy and repair**: While $\arctan(y_0 / x_0)$ agrees with the polar angle modulo $2\pi$ for $x_0 > 0$, it differs by $\pi$ for $x_0 < 0$ (at $(-1, 0)$, $\arctan(0 / (-1)) = 0$ gives $(1, 0) \ne (-1, 0)$) and is singular at $x_0 = 0$ (at $(0, 1)$, totalized `Real.arctan(1 / 0) = 0` gives $(1, 0) \ne (0, 1)$). The formalization replaces it globally on $\mathbb{R}^2 \setminus \{(0, 0)\}$ with `zeroGaussInitAngle`, matching $\arctan(y_0 / x_0)$ on $\{x_0 > 0\}$.
- **Lean witnesses**: `Papers.arxiv_2307_14716.zeroGauss_initAngle_arctan_erratum` in [Errata.lean](Papers/arxiv_2307_14716/Errata.lean), and `Papers.arxiv_2307_14716.zeroGaussInitAngle`, `Papers.arxiv_2307_14716.zeroGaussInitAngle_cos_sin`, and `Papers.arxiv_2307_14716.zeroGaussInitAngle_eq_arctan_of_pos` in [ZeroGaussianCurvature.lean](Papers/arxiv_2307_14716/ZeroGaussianCurvature.lean).

### 9. Polar Angle Antiderivative Prefactor in (44) (`main.tex:820`)

- **Compiled source**: In Section 7, eq. (44) (`main.tex:820`), the evaluated antiderivative is printed as
  $$\alpha(t) = \arctan\!\left(\frac{y_0}{x_0}\right) + \left.\frac{\mathrm{sgn}(a\tau + x_0^2 + y_0^2)}{2a}\left(g(\tau) - a\,\mathrm{arccot}\!\left(\frac{a}{g(\tau)}\right)\right)\right|_{\tau=0}^{\tau=t}.$$
- **Mathematical discrepancy and repair**: Since $g(\tau)^2 + a^2 = 4(a\tau + x_0^2 + y_0^2)$, differentiating $\frac{1}{a}(g(\tau) - a\,\mathrm{arccot}(a / g(\tau)))$ directly yields $\frac{g(\tau)}{2(a\tau + x_0^2 + y_0^2)}$. Thus the $\frac{1}{2}$ factor from $\frac{1}{2}\int_0^t \frac{g(\tau)}{|a\tau + x_0^2 + y_0^2|}\,d\tau$ is already absorbed, and the true leading factor (before multiplying by the orientation sign $\varepsilon$ of Item 7) is $\frac{\mathrm{sgn}(a\tau + x_0^2 + y_0^2)}{a}$ rather than $\frac{\mathrm{sgn}(a\tau + x_0^2 + y_0^2)}{2a}$ (the printed expression differentiates to half the integrand).
- **Lean witnesses**: `Papers.arxiv_2307_14716.zeroGaussAnglePrimitive` and `Papers.arxiv_2307_14716.hasDerivAt_zeroGaussAnglePrimitive` in [ZeroGaussianCurvature.lean](Papers/arxiv_2307_14716/ZeroGaussianCurvature.lean), and `Papers.arxiv_2307_14716.printedZeroGaussAnglePrimitive`, `Papers.arxiv_2307_14716.hasDerivAt_printedZeroGaussAnglePrimitive`, and `Papers.arxiv_2307_14716.printedZeroGaussAnglePrimitive_erratum_ne` in [Errata.lean](Papers/arxiv_2307_14716/Errata.lean).
