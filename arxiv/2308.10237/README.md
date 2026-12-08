# Synchronization via Impulsive Deadbeat Coupling (`arXiv:2308.10237v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of S. Emre Tuna, *"Synchronization via impulsive deadbeat coupling"* (`arXiv:2308.10237v1`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

No mathematical discrepancies were found in the compiled theorems, lemmas, or proofs of S. Emre Tuna, *"Synchronization via impulsive deadbeat coupling"* (`arXiv:2308.10237v1`, `oblique.tex`).

### Explicit Standing Assumptions Recorded in Formal Signatures

In accordance with the standing conventions of Section 2 (`oblique.tex`, lines 134–188), the formal statements record the implicit dimension and parameter positivity hypotheses explicitly:

1. **Network size $q \ge 2$ (`1 < q`) for $\operatorname{Re}(\lambda_2)$**: The second-smallest eigenvalue real part $\operatorname{Re}(\lambda_2)$ in Theorem 1 (Eq. (12)) requires at least two eigenvalues ($q \ge 2$). The degenerate case $q \le 1$ is trivially synchronous for all parameters and is formalized separately as `Papers.arxiv_2308_10237.isSynchronousNetwork_of_le_one`.
2. **Agent state dimension $n \ge 1$ (`[NeZero n]`)**: The $n$-step nilpotency horizon $[(I - BK)e^{AT}]^n = 0$ and positivity of $\sum_{k=0}^{n-1} \|N\|^k \ge 1$ inside the logarithm of Eq. (12) require $n \ge 1$.
3. **Positive coupling strength $\mu > 0$ (`0 < μ`) and positive impulse period $T > 0$ (`0 < T`)**: Both `0 < μ` and `0 < T` are standing hypotheses in Section 2 (`oblique.tex`, line 150). Explicitly retaining `0 < μ` in `isSynchronousNetwork_of_mu_gt_log_bound` ensures $-\mu \operatorname{Re}(\Lambda_{r,r}) \le -\mu \operatorname{Re}(\lambda_2)$ whenever $\operatorname{Re}(\lambda_2) \le \operatorname{Re}(\Lambda_{r,r})$, including in regimes where $\|BKe^{AT}\| \sum_{k=0}^{n-1} \|N\|^k < 1$ makes the logarithmic lower bound negative.

## Source & Attribution

- **Title**: *Synchronization via impulsive deadbeat coupling*
- **Author(s)**: S. Emre Tuna
- **Copyright**: Copyright © 2023 S. Emre Tuna (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.10237 (`arXiv:2308.10237`, version `v1`); arXiv `math.OC` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

All declarations live inside `namespace Papers.arxiv_2308_10237` and are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### Module Structure

- [`Papers/arxiv_2308_10237/`](Papers/arxiv_2308_10237/): Top-level import module re-exporting all formalization submodules.
- [`Papers/arxiv_2308_10237/Deadbeat.lean`](Papers/arxiv_2308_10237/Deadbeat.lean): Single-input controllability matrix, Ackermann closed-form deadbeat and normalized deadbeat feedback gains, rank-one projection identity $KB = 1$ under $[(I - BK)e^{AT}]^n = 0$, strict upper-triangular complex Schur decomposition, Golub–Van Loan / Henrici unit-disc eigenvalue perturbation bound, idempotent Kronecker matrix exponential and one-period propagator factorization, and the coupled harmonic oscillator verification at $T = \pi / 2$.
- [`Papers/arxiv_2308_10237/Laplacian.lean`](Papers/arxiv_2308_10237/Laplacian.lean): Directed spanning-tree connectivity equivalence with a simple zero Laplacian eigenvalue and positive real parts for the remaining $q - 1$ eigenvalues, normalized left zero-eigenvector $\ell$ ($\ell^\top \Gamma = 0$, $\ell^\top \mathbf{1} = 1$), second-smallest eigenvalue real part $\operatorname{Re}(\lambda_2)$, upper-triangular biorthogonal block decomposition $[\mathbf{1}\ U][\ell\ V]^\top = I$, continuous-time exponential consensus limit $e^{-t\Gamma} \to \mathbf{1}\ell^\top$, and concrete `Fin 2` / `Fin 3` Laplacian benchmarks.
- [`Papers/arxiv_2308_10237/ImpulsiveDynamics.lean`](Papers/arxiv_2308_10237/ImpulsiveDynamics.lean): Nascent Dirac pulse approximation and exponential jump law $y(\tau^+) = e^M y(\tau^-)$, periodic impulsive network trajectories, zero-width pulse-train propagator convergence, equivalence between continuous-time synchronization and discrete period-sampled consensus, and forward invariance of synchronization after any consensus sample.
- [`Papers/arxiv_2308_10237/MainResult.lean`](Papers/arxiv_2308_10237/MainResult.lean): Limiting infinite-coupling ($\mu = \infty$) exact deadbeat synchronization after $n$ periods, invariance of finite-time deadbeat consensus under arbitrary time-varying spanning-tree topologies, and the main asymptotic synchronization theorem for coupling strengths $\mu > \frac{1}{\operatorname{Re}(\lambda_2)} \ln\left(\|BKe^{AT}\| \sum_{k=0}^{n-1} \|N\|^k\right)$.

## Source Correspondence

| Source (`oblique.tex`, `arXiv:2308.10237v1`) | Lean 4 Declaration (`Papers.arxiv_2308_10237`) |
|:--- |:--- |
| Section 1, pulse-train limit of $\dot x = [I \otimes A]x - \frac{1}{r}\sigma(t)[\Gamma \otimes BK]x$ (Eq. (1)) | `pulseTrainPeriodPropagator`, `tendsto_pulseTrainPeriodPropagator` |
| Sections 1 & 2, coupled harmonic oscillators at $T = \pi / 2$ | `harmonicOscillator_deadbeat_pi_div_two`, `harmonicOscillator_isSynchronousNetwork` |
| Section 2, out-Laplacian $\Gamma$ (Eq. (6)) | `outLaplacian_diag_of_diag_eq_zero`, `outLaplacian_eq_of_diag_eq_zero`, `outLaplacian_mulVec_one` |
| Section 2, directed spanning tree $\iff$ simple $0$ eigenvalue & $\operatorname{Re}(\lambda_i) > 0$ | `HasDirectedSpanningTree`, `hasDirectedSpanningTree_iff_simple_zero_and_pos_re` |
| Section 2, controllability of $(e^{AT}, B)$ & deadbeat constraint (Eq. (7)) | `sisoControllabilityMatrix`, `isUnit_sisoControllabilityMatrix_iff_isControllable`, `exists_pos_forall_isControllable_exp_smul` |
| Section 3, normalized left eigenvector $\ell$ & $e^{-\Gamma t} \to \mathbf{1}\ell^\top$ | `laplacianLeftVec`, `vecMul_laplacianLeftVec`, `laplacianLeftVec_dotProduct_one`, `tendsto_exp_neg_smul_laplacian`, `tendsto_exp_neg_smul_outLaplacian` |
| Section 3, Ackermann closed-form deadbeat gain $K = e_n^\top \mathcal{C}^{-1} e^{A(n-1)T}$ | `deadbeatGain`, `normalizedDeadbeatGain`, `one_sub_mul_normalizedDeadbeatGain_mul_exp_pow_eq_zero`, `eq_normalizedDeadbeatGain_of_pow_eq_zero` |
| Section 3, Lemma 1: $[(I - BK)e^{AT}]^n = 0$ implies $KB = 1$ | `mul_eq_one_of_one_sub_mul_exp_pow_eq_zero`, `mul_self_eq_of_one_sub_mul_exp_pow_eq_zero`, `mul_pow_eq_of_one_sub_mul_exp_pow_eq_zero` |
| Section 3, Lemma 2: $\dot y = \delta(t-\tau)My \implies y(\tau^+) = e^M y(\tau^-)$ | `IsImpulsiveDeltaSolution`, `IsImpulsiveDeltaSolution.exists_tendsto_Iio_Ioi_eq_exp_mulVec`, `IsImpulsiveDeltaSolution.eq_exp_mulVec_of_tendsto` |
| Section 3, Lemma 3 (Eq. (8)): strict upper-triangular Schur form $Q^H[(I-BK)e^{AT}]Q = N$ | `exists_unitary_conj_strictUpperTriangular_of_pow_eq_zero` |
| Section 3, Definition 1: synchronous network | `IsSynchronousNetwork`, `isSynchronousNetwork_iff_tendsto_sub` |
| Section 4, discrete-time representation (Eqs. (9a)–(9b), (10), (11)) | `IsImpulsiveNetworkTrajectory`, `impulsiveNetworkTrajectory`, `IsImpulsiveNetworkTrajectory.mul_period_succ`, `IsImpulsiveNetworkTrajectory.mul_period_eq_pow` |
| Section 4, Lemma 4: Kronecker propagator factorization | `exp_smul_kronecker_of_idempotent`, `exp_neg_smul_kronecker_mul_exp_one_kronecker` |
| Section 4, Remark 1: sampled-time equivalence & forward invariance | `isSynchronousNetwork_iff_discrete_tendsto`, `IsImpulsiveNetworkTrajectory.agentState_eq_of_gt_mul_period` |
| Section 4, Theorem 1 (Eq. (12)): asymptotic synchronization threshold | `isSynchronousNetwork_of_laplacian_mu_gt_log_bound`, `isSynchronousNetwork_of_mu_gt_log_bound`, `isSynchronousNetwork_normalizedDeadbeatGain_of_mu_gt_log_bound` |
| Section 4, Theorem 2 (Eq. (13)): exact synchronization for $\mu = \infty$ and $t > nT$ | `infiniteCouplingPropagator`, `infiniteCouplingPropagator_pow_n_agentState_eq`, `infiniteCouplingTrajectory_agentState_eq_of_gt`, `tendsto_agentState_sub_atTop_of_gt_n_mul_period` |
| Section 4, time-varying topology deadbeat consensus observation | `rankOneConsensusPropagator`, `agentState_rankOneConsensusPropagator_mulVec_sub`, `timeVaryingInfiniteCouplingState_agentState_eq_of_ge` |
