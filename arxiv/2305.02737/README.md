# Tracking Point Vortices and Circulations via Advected Passive Particles (`arXiv:2305.02737v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical models, optimization problems,
identifiability/Jacobian bounds, time-domain partitioning, and analytical dynamical properties from
Gil Marques, Marco Martins Afonso, and Sílvio Gama, *Tracking Point Vortices and Circulations via
Advected Passive Particles: an Estimation Approach* (`arXiv:2305.02737v1`).

## Formalization Notes

Two formalization discrepancies in Section 4.B / Algorithm 2 (`arXiv:2305.02737v1`) are recorded
with compiling Lean counterexamples and amended statements in [Formalization Notes](#formalization-notes).

All citations below refer strictly to the compiled LaTeX source
`root.tex` (`arXiv:2305.02737v1`, submitted 2023-05-04).

### 1. Decorrelation Cutoff Aggregation (`min` vs. `max`) in Algorithm 2

- **Source location**: `root.tex`, Section IV.B, line 173 vs.
  Algorithm 2 (, lines 218–221), `arXiv:2305.02737v1`.
- **Note**: Line 173 specifies the common decorrelation time $\tau$ by the universal
  condition $\forall p \in \{1, \dots, N_p\},\ |\rho_p(t > \tau)| \le \alpha$ for a cutoff
  $0 < \alpha < 1$, where $\rho_p$ is the autocorrelation function of particle $p$. Algorithm 2
  (lines 218–221) selects $\tau_p$ for each particle such that $|\rho_p(t > \tau_p)| \le \alpha$
  and then sets $\tau \gets \min_{1 \le p \le N_p} \{\tau_p\}$. Taking the minimum only ensures the
  tail bound holds for at least one particle
  (`Papers.arxiv_2305_02737.isDecorrelationCutoff_inf'_exists`) and can violate the universal
  condition on slower-decorrelating particles.
- **Lean counterexample**: `Papers.arxiv_2305_02737.exists_min_decorrelation_counterexample` in
  [TimePartition.lean](Papers/arxiv_2305_02737/TimePartition.lean) constructs two genuine normalized exponential
  autocorrelation functions $\rho_0(t) = e^{-t}$ and $\rho_1(t) = e^{-t/10}$
  ($\rho_p(0) = 1$, $0 < \rho_p(t) \le 1$ for $t \ge 0$) with $\alpha = e^{-1} \in (0, 1)$,
  $\tau_0 = 1$, and $\tau_1 = 10$; then $\min(\tau_0, \tau_1) = 1$, yet at $t = 2 > 1$,
  $|\rho_1(2)| = e^{-1/5} > e^{-1} = \alpha$.
- **Formalized statement**: Using $\tau = \max_{1 \le p \le N_p} \tau_p$ (`Finset.univ.sup'`)
  satisfies the universal cutoff specification $\forall p,\ \forall t > \tau,\ |\rho_p(t)| \le \alpha$
  (`Papers.arxiv_2305_02737.isDecorrelationCutoff_sup'` in
  [TimePartition.lean](Papers/arxiv_2305_02737/TimePartition.lean)). Conversely, if the algorithmic intent of $\min_p \tau_p$
  is to keep partition windows shorter than every particle's decorrelation horizon, line 173 would
  state $\exists p$ rather than $\forall p$.

### 2. Subinterval Loop Indexing in Algorithm 2

- **Source location**: `root.tex`, Section IV.B, lines 175–207 vs.
  Algorithm 2 (, lines 222–228), `arXiv:2305.02737v1`.
- **Note**: Lines 175 and 191 define $n = \lceil (t_f - t_0) / \tau \rceil$ intervals
  $P_j = [t_0 + j\tau, t_0 + (j + 1)\tau]$ for $j = 0, 1, \dots, n - 2$ (solved via Eq. (6),
  ) and $P_{n-1} = [t_0 + (n - 1)\tau, t_f]$ (solved via Eq. (7),
  ). Algorithm 2 (lines 223–228) initializes $j \gets 1$ and loops
  `While j <= n` over `\ref{eq:subproblem}` on $P_j$, followed by `\ref{eq:subproblem2}`. Under
  $t_0 < t_f$ and $\tau > 0$:
  1. when $\tau < t_f - t_0$ ($n \ge 2$), the initial interval $P_0 = [t_0, t_0 + \tau]$ containing
     $t_0$ is omitted from the loop;
  2. for $j = n$, $P_n = [t_0 + n\tau, t_0 + (n + 1)\tau]$ has right endpoint strictly greater
     than $t_f$ (and interior disjoint from $[t_0, t_f]$); and
  3. when $\tau < t_f - t_0$ ($n \ge 2$), index $j = n - 1$ is visited both by the loop and by
     line 228 (whereas when $\tau \ge t_f - t_0$, i.e., $n = 1$, the loop runs once at $j = 1$ on
     $[t_0 + \tau, t_0 + 2\tau]$ instead of executing zero iterations of Eq. (6), while line 228
     solves $P_0 = [t_0, t_f]$ once).
- **Lean counterexample**: `Papers.arxiv_2305_02737.algTraj_loop_mismatch_counterexample` in
  [TimePartition.lean](Papers/arxiv_2305_02737/TimePartition.lean) proves for every $t_0 < t_f$ and $\tau > 0$ that
  $t_0 + (n + 1)\tau > t_f$ (hence $t_0 + (n + 1)\tau \notin [t_0, t_f]$) and, when
  $\tau < t_f - t_0$, $t_0 \in P_0$ while $t_0 \notin P_j$ for every $j \ge 1$.
- **Formalized statement**: Indexing `j = 0, ..., n - 2` for Eq. (6) (empty loop when $n = 1$) and
  $P_{n-1} = [t_0 + (n - 1)\tau, t_f]$ for Eq. (7), as written in lines 175–207, yields an exact
  covering $\bigcup_{j=0}^{n-1} P_j = [t_0, t_f]$
  (`Papers.arxiv_2305_02737.iUnion_partitionInterval_eq`,
  `Papers.arxiv_2305_02737.trackingObjective_le_sum_subproblemObjective`, and
  `Papers.arxiv_2305_02737.trackingObjective_le_sum_subproblemObjectiveOn` in
  [TimePartition.lean](Papers/arxiv_2305_02737/TimePartition.lean)).

## Source & Attribution

- **Title**: Tracking Point Vortices and Circulations via Advected Passive Particles: an Estimation
  Approach
- **Authors / Creators**: Gil Marques, Marco Martins Afonso, Sílvio Gama
- **Source**: [https://arxiv.org/abs/2305.02737](https://arxiv.org/abs/2305.02737)
  (`arXiv:2305.02737v1`, `math.OC`, 2023-05-04)
- **Copyright**: Copyright © 2023 Gil Marques, Marco Martins Afonso, Sílvio Gama (retained under the
  source license; no separate copyright notice is embedded in `root.tex`)
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legalcode:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work and this formalization are provided without
  warranties (see Section 5 of CC BY 4.0).
- **Modification / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2305_02737/`,
  `Papers/arxiv_2305_02737/*.lean`, and `README.md`) is an AI-generated adaptation
  derived from the compiled LaTeX source in `root.tex`, with
  formalization modifications including explicit mathematical repairs recorded in
  [Formalization Notes](#formalization-notes).
- **Non-Endorsement**: No endorsement by the original authors is implied.

## Scope

All Lean declarations live strictly inside `namespace Papers.arxiv_2305_02737` and are proved
with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

Because `arXiv:2305.02737v1` is an estimation-methodology and numerical study without formal
theorem/proof environments, this formalization covers:

1. **Continuous and singular fluid models (Section 2)**: the 2D incompressible Navier–Stokes
   vorticity transport equation (derived from `TauCeti.PDE.IsClassicalNavierStokesOn`, with a
   Couette shear witness and radial non-divergence-free sharpness witness), the singular
   point-vortex signed Dirac measure `SignedMeasure ℂ`, the complex-conjugate Kirchhoff
   point-vortex ODE system (`TauCeti.PDE.IsKirchhoffVortexTrajectoryOn`), single-vortex
   stationarity and time-independence of its induced velocity field, passive-particle advection and
   its exact equivalence with zero-circulation point vortices, and same-sign vortex confinement and
   uniform pairwise separation.
2. **Inverse least-squares problem (Section 3)**: uniform time sampling, the ODE-constrained
   least-squares objective (`Eq. (5)`), zero-residual exact-data optimality, vortex-permutation
   invariance, local Picard–Lindelöf existence and Grönwall/Lipschitz uniqueness showing
   trajectories are uniquely determined by `(Γ, z_v(t₀))`, and a concrete non-degenerate two-vortex
   minimizer witness.
3. **Identifiability, aggregation, and partitioning (Section 4)**: real dimension counts `3 N_v`
   and `2 N_p`, Fréchet differentiability and nontrivial Jacobian kernel whenever `N_p < 3 N_v / 2`,
   fixed-position circulation injectivity witness, Algorithm 1 multiplicative-perturbation and
   mean/median error preservation, decorrelation cutoff selection (`max` vs. `min` discrepancy),
   ceiling interval partitioning of `[t₀, t_f]`, Algorithm 2 loop-index discrepancy, subproblem
   feasibility/optimality with a two-vortex witness, and subproblem objective domination (for both
   commensurate and general sample grids).
4. **Four-vortex benchmark (Section 5)**: exact `Fin 4` configuration `(Γ, z_v(0))`, conserved
   impulses, local trajectory existence, uniform confinement and positive inter-vortex separation,
   contrasting unbounded opposite-sign dipole escape (`TauCeti.PDE.twoVortexDipole`), 20-particle
   non-underdetermination, 26-interval partition arithmetic, and the zero-mean `0.01²`-variance
   Gaussian noise model.

**Out of scope**: Empirical MATLAB computations (`lsqcurvefit`, `fmincon`, Runge–Kutta–Fehlberg
integration), fourth-order finite-difference velocity approximation, Gaussian filter smoothing,
heuristic outlier rejection, empirical maximum Lyapunov exponent estimation, and the numerical
error values reported in Table 1 and Figures 1–3 are empirical numerical experiments and are not
formalized in Lean.

## Module-to-Section Mapping

| Module | Source Location (`root.tex`) | Formalized Content |
|:--- |:--- |:--- |
| [Defs.lean](Papers/arxiv_2305_02737/Defs.lean) | Sections 2–4 | Shared definitions and unfolding lemmas for singular vorticity, conjugate RHSs, passive trajectories, sampling grid, least-squares objectives, and global/subproblem feasibility & optimality |
| [Vorticity2D.lean](Papers/arxiv_2305_02737/Vorticity2D.lean) | Section 2 (, lines 59–65) | 2D incompressible vorticity transport PDE derived from `IsClassicalNavierStokesOn`, Couette shear witness, and radial divergence witness |
| [PointVortices.lean](Papers/arxiv_2305_02737/PointVortices.lean) | Section 2 (, lines 65–90) & Section 5 (line 237) | Dirac vorticity measure, conjugate Kirchhoff ODE, single-vortex stationarity & time-independent field, passive-particle ODE & zero-circulation embedding, same-sign confinement & separation |
| [EstimationProblem.lean](Papers/arxiv_2305_02737/EstimationProblem.lean) | Section 3 (, lines 94–118) | Sampling grid, Eq. (5) least-squares objective & feasibility, exact-data minimality, permutation symmetry, local Picard–Lindelöf existence & Lipschitz ODE uniqueness, `twoVortexPair` minimizer witness |
| [CirculationEstimation.lean](Papers/arxiv_2305_02737/CirculationEstimation.lean) | Section 4.1 (, lines 130–160) | `3 N_v` vs. `2 N_p` Jacobian kernel underdetermination, single-vortex circulation injectivity witness, multiplicative perturbation & mean/median error bounds |
| [TimePartition.lean](Papers/arxiv_2305_02737/TimePartition.lean) | Section 4.2 (, , , lines 165–230) | Decorrelation cutoff (`max` vs. `min`), ceiling partition, Algorithm 2 loop counterexample, subproblem optimality & witness, commensurate and general objective domination |
| [FourVortexBenchmark.lean](Papers/arxiv_2305_02737/FourVortexBenchmark.lean) | Section 5 (, lines 235–302) | `Fin 4` benchmark configuration & impulses, local existence, confinement & separation bounds, `twoVortexDipole` escape contrast, 26-interval partition checks, `gaussianReal 0 (0.01^2)` noise law |
| [Papers/arxiv_2305_02737/](Papers/arxiv_2305_02737/) | Umbrella | Re-exports all seven paper modules |
