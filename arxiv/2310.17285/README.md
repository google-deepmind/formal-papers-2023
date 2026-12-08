# Mixed-Integer Linearity in Nonlinear Optimization: A Trust Region Approach (`arXiv:2310.17285v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Alberto De Marchi, *Mixed-integer linearity in nonlinear optimization: a
trust region approach* (`arXiv:2310.17285v3`), carried out under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

Reference: Alberto De Marchi, *Mixed-integer linearity in nonlinear optimization: a trust region
approach*, `arXiv:2310.17285v3` (`manuscript.tex`).

Four compiled statements in `arXiv:2310.17285v3` require boundary or radius-update hypotheses in
the mixed-integer or nonconvex setting. Each discrepancy is documented below with a compiling
counterexample and explicit disproof under all standing hypotheses (`TauCeti.IsConvexPolyhedron`,
`(A1)`–`(A3)`) in [`Papers/arxiv-2310.17285/ErrataCounterexamples.lean`](Papers/arxiv_2310_17285/ErrataCounterexamples.lean)
and a sharp amended formulation in the main modules.

### 1. Criticality Sandwich Inequality When $\mathcal{I} \neq \emptyset$ (Lemma 2.6, Eq. (5), `manuscript.tex:405-419`)

- **Compiled statement**: For any noncritical point $\bar{x} \in \mathcal{X}$ and any $\delta > 0$,
  $\Psi(\bar{x}; \delta) \ge \Psi(\bar{x}; \Delta) \ge (\Delta/\delta)\Psi(\bar{x}; \delta)$ for
  all $\Delta \in [0, \delta]$.
- **Note**: In the proof (`manuscript.tex:428, 444`), the text asserts
  $\Psi(\bar{x}; 0) = 0$ and scales a maximizer $d_\delta$ at radius $\delta$ to $(\Delta/\delta)
  d_\delta$. When $\mathcal{I} \neq \emptyset$:
  1. Purely discrete moves ($u = \bar{u}$, $z \neq \bar{z}$) satisfy $\|d\|_{\mathrm{PL}} = 0$, so
     $\Psi(\bar{x}; 0)$ can be strictly positive (contradicting the proof's identity
     $\Psi(\bar{x}; 0) = 0$, although the lower bound $0 = (0/\delta)\Psi(\bar{x}; \delta) \le
     \Psi(\bar{x}; 0)$ still holds at $\Delta = 0$).
  2. Scaling $d_\delta$ by $\Delta / \delta \in (0, 1)$ multiplies its integer components by
     $\Delta / \delta$, leaving the integer lattice $\mathcal{X}$ when $\delta$ is large enough to
     admit a different discrete assignment, so the lower bound fails for intermediate
     $\Delta \in (0, \delta)$.
- **Counterexample & Disproof (`ErrataCounterexamples.lean`)**: On $\mathcal{X} = \{x \in
  \mathbb{R}^2 \times \mathbb{Z} \mid 0 \le x_0 \le 1,\ x_1 = x_2,\ 0 \le x_2 \le 1\}$
  (`sandwichExSet`, with `TauCeti.IsConvexPolyhedron sandwichExPbar`) and
  $f(x) = -x_0 - 10 x_1 - 10 x_2$ at $\bar{x} = (0, 0, 0)$ (where $\bar{x}$ is not critical and
  all standing assumptions `(A1)`–`(A3)` hold), $\Psi(0; 1/2) = 1/2 < 21/2 = \frac{1/2}{1}
  \Psi(0; 1)$ (`Papers.arxiv_2310_17285.counterexample_sandwich_ineq`,
  `Papers.arxiv_2310_17285.disproof_unqualified_sandwich_ineq`).
- **Repair (`Optimality.lean`)**:
  - `critMeasure_sandwich_of_isEmpty`: proves the global inequality for all $\delta > 0$ and
    $\Delta \in [0, \delta]$ when $\mathcal{I} = \emptyset$.
  - `exists_pos_critMeasure_sandwich`: proves the sharp local inequality—there exists
    $\bar{\delta} > 0$ such that $\Psi(\bar{x}; \delta) > 0$ and
    $(\Delta/\delta)\Psi(\bar{x}; \delta) \le \Psi(\bar{x}; \Delta) \le \Psi(\bar{x}; \delta)$
    for all $\delta \in (0, \bar{\delta}]$ and $\Delta \in [0, \delta]$—for arbitrary $\mathcal{I}$.

### 2. Partial Taylor Quadratic Bound Without Convexity (Lemma 3.2, `manuscript.tex:605-630`)

- **Compiled statement**: For any nonempty compact set $\Omega \subseteq \mathrm{dom}\, f$
  under `(A1)`–`(A3)`, with $L = \sup\{\|\nabla f(x_1) - \nabla f(x_2)\|_1 / \|u_1 - u_2\|_\infty
  \mid x_1, x_2 \in \Omega,\ u_1 \neq u_2\}$, $f(x_2) \le f(x_1) + \langle \nabla f(x_1),
  x_2 - x_1 \rangle + \frac{L}{2}\|u_2 - u_1\|_\infty^2$ for all $x_1, x_2 \in \Omega$.
- **Note**: The proof (`manuscript.tex:639`) forms $\widehat{x} = (u_2, z_1)$ and integrates
  $\nabla f$ along the line segment from $x_1$ to $\widehat{x}$, which requires the segment to
  remain inside the domain where the Lipschitz bound $L$ holds (the proof explicitly notes
  *"for simplicity, assume $\widehat{x} \in \Omega$"*). Without convexity of $\Omega$, a disconnected
  compact set can have $\nabla f$ constant on $\Omega$ ($L = 0$) while $f$ varies nonlinearly
  between points of $\Omega$.
- **Counterexample & Disproof (`ErrataCounterexamples.lean`)**: For $\Omega = \{0, 1\} \subset
  \mathbb{R}$ ($\mathcal{I} = \emptyset$) and $f(x) = -x^3 + \frac{3}{2}x^2$, we have
  $f'(0) = f'(1) = 0$ (so `partialLipConst taylorExObj ∅ taylorExDomain = 0`) while
  $f(1) = 1/2 > 0 = f(0) + \langle \nabla f(0), 1 \rangle + \frac{L}{2}\|1\|_\infty^2$
  (`Papers.arxiv_2310_17285.counterexample_partialTaylor_nonconvex`,
  `Papers.arxiv_2310_17285.disproof_unqualified_partialTaylor`).
- **Repair (`PartialTaylor.lean`)**:
  - `sub_le_inner_add_partialLipConst_mul_sq`: assumes `Convex ℝ Ω` and proves the quadratic upper
    bound for all `x₁, x₂ ∈ Ω` (using `IsLinearInIntVars.gradient_eq_of_realPart_eq` along the
    convex segment `(1 - t) • x₁ + t • x₂ ∈ Ω`), specializing to every bounded set via
    `exists_pos_partialLip_bound`.

### 3. Complementarity Corner Criticality Condition (`manuscript.tex:386`)

- **Compiled statement**: In the lifted complementarity example $\mathcal{X} = \{(u_1, u_2, z) \in
  \mathbb{R}^2 \times \{0, 1\} \mid 0 \le u_1 \le U z,\ 0 \le u_2 \le U(1 - z)\}$ with $U > 0$,
  the text states that $\bar{x}_0 = (0, 0, 0)$ is critical if and only if
  $-\nabla f(\bar{x}_0) \in (-\infty, 0]^3$ (and symmetrically $\bar{x}_1 = (0, 0, 1)$ is critical
  if and only if $-\nabla f(\bar{x}_1) \in (-\infty, 0]^2 \times [0, \infty)$).
- **Note**: When $(\nabla f(\bar{x}_0))_2 > 0$, any feasible point in the $z = 1$ branch
  increases the linear objective by $(\nabla f(\bar{x}_0))_2 > 0$, so choosing
  $0 < \Delta \le (\nabla f(\bar{x}_0))_2 / (|(\nabla f(\bar{x}_0))_0| + 1)$ guarantees
  $\langle \nabla f(\bar{x}_0), \bar{x}_0 - w \rangle \le 0$ on $\mathcal{X} \cap
  \mathbb{B}_{\mathrm{PL}}(\bar{x}_0, \Delta)$ even when $(\nabla f(\bar{x}_0))_0 < 0$. The
  stated condition $-\nabla f(\bar{x}_0) \in (-\infty, 0]^3$ holds when $(\nabla f(\bar{x}_0))_2 = 0$
  (and similarly at $\bar{x}_1$ when $(\nabla f(\bar{x}_1))_2 = 0$).
- **Counterexample (`ErrataCounterexamples.lean`)**: For $f(x) = -x_0 + x_2$ on `compSet 1` (with
  `TauCeti.IsConvexPolyhedron (compPbar 1)` and `(A1)`–`(A3)`), $(-\nabla f(\bar{x}_0))_0 = 1 > 0$,
  yet $\bar{x}_0$ is critical with radius $\Delta = 1$
  (`Papers.arxiv_2310_17285.counterexample_compSet_xbar0_critical`).
- **Repair (`Examples.lean`)**:
  - `isCritical_compSet_xbar0_iff` and `isCritical_compSet_xbar1_iff` prove the exact necessary and
    sufficient characterizations, and `compSet_critical_iff_of_grad_two_eq_zero`,
    `compSet_bStationary_not_critical_of_grad_two_lt_zero`, and
    `compSet_bStationary_not_critical_of_grad_two_gt_zero` recover all three conclusions of the
    example in `manuscript.tex:387-389`.

### 4. Vanishing Trust-Region Radii and Noncritical Accumulation Points Under the Three-Branch Update (Lemma 3.6, Theorem 3.7, `manuscript.tex:839-846, 877-891`)

- **Compiled statements**:
  1. Lemma 3.6: For any noncritical $x^\infty \in \mathcal{X}$,
     there exists a nonsingleton relative PL-neighborhood $N^\infty$ of $x^\infty$ such that for any
     sequence $\{x^k\} \subset N^\infty$ with $x^k \to x^\infty$, the steps of Algorithm 1 generate a
     sequence $\{\Delta_k\}$ bounded away from zero.
  2. Theorem 3.7(iii): Whenever Algorithm 1
     with $\varepsilon = 0$ generates an infinite sequence $\{x^k\}$, every accumulation point
     $x^\infty$ of $\{x^k\}$ is feasible and critical.
- **Note**: Eq. (7) (`manuscript.tex:512-527`) permits two radius-update
  rules: a three-branch trust-region update (`IsFixedThreeBranchRule`) or a positive reset rule
  $\Delta_{k+1} \in [\Delta_{\min}, \Delta_{\max}]$ (`IsResetRadiusRule`). In the proof of Lemma
  3.6 (`manuscript.tex:853-865`), the acceptance threshold
  $\Delta_\infty > 0$ only guarantees that radii $\Delta \le \Delta_\infty$ are not rejected when
  the PL-ball $\mathbb{B}_{\mathrm{PL}}(x^k, \Delta)$ reaches the descent branch at $x^\infty$.
  When $x^\infty$ lies on the feasibility boundary of a lower-cost integer slice ($z = 1$) while
  $x^k \to x^\infty$ approaches along another slice ($z = 0$) with $\Delta_k$ smaller than the
  distance to the $z = 1$ boundary, the subproblem at radius $\Delta_k$ stays in the $z = 0$ slice
  and the three-branch update (without a positive $\Delta_{\min}$ reset) can accept steps with
  $\Delta_{k+1} = \kappa \Delta_k \to 0$, converging to the noncritical point $x^\infty$.
- **Counterexample & Disproofs (`ErrataCounterexamples.lean`)**: On $\mathcal{X} = \{(u, z) \in
  [0, 1] \times \{0, 1\} \mid z \le 2u\}$ (`noncriticalExSet`, with
  `TauCeti.IsConvexPolyhedron noncriticalExPbar`) and $f(u, z) = (u - 1/2)^2 - z$
  (`noncriticalExObj`), all standing assumptions `(A1)`–`(A3)` hold, $x^\infty = (1/2, 0)$ is
  noncritical ($\Psi(x^\infty; \Delta) = 1 > 0$ for every $\Delta > 0$ via
  $(1/2, 1) \in \mathcal{X} \cap \mathbb{B}_{\mathrm{PL}}(x^\infty, 0)$), and Algorithm 1 with
  $\varepsilon = 0$, $\varrho = 1/2$, $\varrho_1 = 7/8$, $\varrho_2 = 15/16$, $\kappa = 1/2$,
  $\kappa_m = 1$, $x^0 = (1/4, 0)$, $\Delta_0 = 1/8$, and fixed three-branch update generates the
  infinite trajectory $x^k = (1/2 - 2^{-(k+2)}, 0) \to x^\infty$ with $\Delta_k = 2^{-(k+3)} \to 0$
  and $f(x^k) \to 0$ (whose shifts enter and remain in every relative PL-neighborhood of
  $x^\infty$). This yields explicit disproofs of both unqualified three-branch statements:
  `Papers.arxiv_2310_17285.counterexample_noncritical_bounded_radius_and_convergence`,
  `Papers.arxiv_2310_17285.disproof_unqualified_noncriticalBoundedRadius`, and
  `Papers.arxiv_2310_17285.disproof_unqualified_convergence_to_critical`.
- **Repair (`BoundedRadius.lean`, `Convergence.lean`)**:
  - Under the paper's reset radius update rule (`IsResetRadiusRule`: $\Delta_{k+1} \in
    [\Delta_{\min}, \Delta_{\max}]$ in Eq. (7)), **both** Lemma
    3.6 and Theorem 3.7 hold in
    full without extra hypotheses:
    - `exists_subseq_bounded_radius_of_reset` and `exists_relPLNhds_bounded_radius_of_reset` prove
      the uniform positive lower bound on $\{\Delta_k\}$ near any noncritical point.
    - `convergence_to_critical_of_reset` and `exists_smil_reset_outcome` (`IsSMILResetOutcome`)
      prove the full mutually exclusive three-way convergence theorem with **unconditional**
      feasibility and criticality (`xinf ∈ X ∧ IsCritical p X f xinf`) for every accumulation point
      (`MapClusterPt xinf atTop x`).
  - In the purely continuous setting $\mathcal{I} = \emptyset$, both results also hold for the
    three-branch rule (`exists_relPLNhds_bounded_radius_of_isEmpty`,
    `convergence_to_critical_of_isEmpty_tendsto`), and in the general mixed-integer setting
    `exists_relPLNhds_bounded_radius_of_same_intPart`,
    `exists_relPLNhds_bounded_radius_of_separation`, and `isCritical_of_subseq_bounded_radius`
    give sharp sufficient conditions for the three-branch rule.

## Source & Attribution

- **Title**: *Mixed-integer linearity in nonlinear optimization: a trust region approach*
- **Author(s)**: Alberto De Marchi
- **Copyright**: Copyright © 2023 Alberto De Marchi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.17285 (`arXiv:2310.17285v3`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Verification Notes

- **Axiom footprint**: Every theorem in this formalization is proved under standard Lean axioms
  (`propext`, `Classical.choice`, `Quot.sound`) with no extra axioms.
- **Theoretical results formalized**: All definitions, standing assumptions `(A1)`–`(A3)`,
  optimality and criticality concepts, B-stationarity equivalence for $\mathcal{I} = \emptyset$,
  Algorithm 1, intermediate lemmas, the main global convergence theorem
  (Theorem 3.7 under the reset radius rule in Eq. (7), plus
  the purely continuous case), finite $\varepsilon$-critical termination, the Section 2.2
  complementarity analysis, non-vacuity witnesses, and the Section 4 mixed-integer nonlinear
  problem formulations and big-M equivalences are formalized.
- **Compiled-source statement refinements**: Four compiled statements in `arXiv:2310.17285v3`
  require boundary or radius-update hypotheses in the mixed-integer or nonconvex setting (local
  radius restriction in the criticality sandwich inequality when $\mathcal{I} \neq \emptyset$,
  convexity of $\Omega$ in Lemma 3.2, the boundary case $(\nabla f)_2 = 0$ in the
  Section 2.2 complementarity corner characterization, and the positive $\Delta_{\min}$ reset rule
  from Eq. (7) in Lemma 3.6 and Theorem 3.7(iii)). Compiling counterexamples,
  explicit disproofs under full standing hypotheses, and sharp amended theorems are provided; see
  `## Formalization Notes`.
- **Numerical benchmarks**: Section 4 reports empirical MATLAB solver runtimes and iteration
  statistics (Tables 1–2, Figures 1–4); the mathematical
  problem formulations, polyhedrality (`TauCeti.IsConvexPolyhedron`), standing-assumption
  verifications, big-M equivalences, and non-vacuity witnesses are formalized in
  [`Examples.lean`](Papers/arxiv_2310_17285/Examples.lean) and [`TurboExample.lean`](Papers/arxiv_2310_17285/TurboExample.lean), while empirical
  solver runtimes are not mathematical theorems.

## Module Map

| Module | Source Correspondence | Key Declarations |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2310_17285/Defs.lean) | Section 2.1 ($\|\cdot\|_{\mathrm{PL}}$, $\ell_1/\ell_\infty$, $c_{\mathrm{PL}}$) | `realPart`, `intPart`, `realInfNorm`, `realL1Norm`, `l1Norm`, `PLNorm`, `plNormLInf`, `plNormL1`, `seminorm_proj_step_le_two_mul` |
| [`ProblemSetup.lean`](Papers/arxiv_2310_17285/ProblemSetup.lean) | Section 1 (`(P)`, `(A1)`–`(A3)`), Section 2.2 (Definitions 2.1–2.5), Section 3.1 | `mixedIntSet`, `realSlice`, `IsC1LocLipGrad`, `IsLinearInIntVars`, `HasBoundedIntVars`, `exists_mem_mixedIntSet_isMinOn_l1Norm`, `plClosedBall`, `plOpenBall`, `IsPLNhds`, `IsPLIsolated`, `IsPLLocalMin`, `IsPLGlobalMin`, `critMeasure`, `IsSubproblemSol`, `IsDeltaCritical`, `IsCritical`, `IsEpsDeltaCritical`, `IsEpsCritical`, `IsBStationary` |
| [`Optimality.lean`](Papers/arxiv_2310_17285/Optimality.lean) | Section 2.2 (Proposition 2.4, B-stationarity for $\mathcal{I} = \emptyset$, Lemma 2.6, Eq. (5)) | `IsPLLocalMin.isCritical`, `IsPLGlobalMin.isCritical`, `isBStationary_iff_isCritical_of_isEmpty`, `gradient_ne_zero_of_not_isCritical`, `not_isPLIsolated_of_not_isCritical`, `exists_mem_inner_sub_le_neg_of_not_isCritical`, `critMeasure_sandwich_of_isEmpty`, `exists_pos_critMeasure_sandwich`, `not_sandwich_of_isDeltaCritical_not_isDeltaCritical`, `nonvacuity_localMin_isCritical` |
| [`PartialTaylor.lean`](Papers/arxiv_2310_17285/PartialTaylor.lean) | Section 3 (Lemma 3.2) | `partialLipQuotients`, `partialLipConst`, `bddAbove_partialLipQuotients`, `l1Norm_gradient_sub_le_partialLipConst_mul`, `sub_le_inner_add_partialLipConst_mul_sq`, `exists_pos_partialLip_bound` |
| [`SMIL.lean`](Papers/arxiv_2310_17285/SMIL.lean) | Section 3 (Algorithm 1, Eq. (7), Lemmas 3.3–3.5) | `IsThreeBranchRadiusUpdate`, `IsValidRadiusUpdate`, `IsTerminationStep`, `IsBacktrackStep`, `IsAcceptedStep`, `exists_backtrack_stop_forall_sol`, `exists_termination_or_acceptedStep`, `IsSMILTrajectory`, `IsSMILTrajectory.merit_sandwich`, `IsSMILTrajectory.antitone_merit`, `IsSMILTrajectory.tendsto_merit_and_obj`, `IsSMILTrajectory.summable_critMeasure`, `IsSMILTrajectory.tendsto_critMeasure_zero` |
| [`BoundedRadius.lean`](Papers/arxiv_2310_17285/BoundedRadius.lean) | Section 3.2 (Lemma 3.6) | `IsSMILAlgTrajectory`, `IsResetRadiusRule`, `IsFixedThreeBranchRule`, `IsSMILFiniteRun`, `exists_local_critMeasure_lower_bound`, `exists_local_critMeasure_lower_bound_of_same_intPart`, `accept_of_critMeasure_ge`, `exists_subseq_bounded_radius_of_reset`, `exists_relPLNhds_bounded_radius_of_reset`, `exists_relPLNhds_bounded_radius_of_isEmpty`, `exists_relPLNhds_bounded_radius_of_same_intPart`, `exists_relPLNhds_bounded_radius_of_separation` |
| [`Convergence.lean`](Papers/arxiv_2310_17285/Convergence.lean) | Section 3.2 (Theorem 3.7, finite $\varepsilon$-termination) | `isCritical_of_subseq_bounded_radius`, `IsSMILResetOutcome`, `isSMILOutcome_pairwise_disjoint`, `convergence_to_critical_of_reset`, `exists_smil_reset_outcome`, `convergence_to_critical_of_isEmpty_tendsto`, `not_exists_infinite_eps_trajectory`, `exists_finite_eps_critical_of_bddBelow`, `nonvacuity_smil_finite_run`, `nonvacuity_smil_reset_trajectory` |
| [`Examples.lean`](Papers/arxiv_2310_17285/Examples.lean) | Section 2.2 (complementarity), Section 4.2 (processing network) | `compSet`, `isConvexPolyhedron_compPbar`, `isCritical_compSet_xbar0_iff`, `isBStationary_compSet_xbar0_iff`, `compSet_bStationary_not_critical_of_grad_two_lt_zero`, `binary_imp_or_iff`, `binary_xor_iff`, `linear_disjunction_bigM_iff`, `nonlinear_disjunction_bigM_penalty_iff` |
| [`TurboExample.lean`](Papers/arxiv_2310_17285/TurboExample.lean) | Section 4.1 (turbo car) | `turboDim`, `turboPbar`, `turboSet`, `turboObj`, `isConvexPolyhedron_turboPbar`, `isC1LocLipGrad_turboObj`, `isLinearInIntVars_turboObj`, `turbo_bigM_thrust_iff`, `turbo_bigM_hysteresis_iff`, `turboSet_nonempty` |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2310_17285/ErrataCounterexamples.lean) | Section 2.2 (`manuscript.tex:386`), Lemmas 2.6, 3.2, 3.6, Theorem 3.7 | `isConvexPolyhedron_sandwichExPbar`, `counterexample_sandwich_ineq`, `disproof_unqualified_sandwich_ineq`, `counterexample_partialTaylor_nonconvex`, `disproof_unqualified_partialTaylor`, `counterexample_compSet_xbar0_critical`, `isConvexPolyhedron_noncriticalExPbar`, `counterexample_noncritical_bounded_radius_and_convergence`, `disproof_unqualified_noncriticalBoundedRadius`, `disproof_unqualified_convergence_to_critical` |
| [`Papers/arxiv_2310_17285/`](Papers/arxiv_2310_17285/) | Root module export | Imports all modules in `Papers.arxiv_2310_17285` |
