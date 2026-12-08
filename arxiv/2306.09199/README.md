# Kinetic based optimization enhanced by genetic dynamics (`arXiv:2306.09199v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Giacomo Albi, Federica Ferrarese, and Claudia Totzeck,
*Kinetic based optimization enhanced by genetic dynamics*, `arXiv:2306.09199v2`
(`https://arxiv.org/abs/2306.09199`).

## Source & Attribution

- **Title**: *Kinetic based optimization enhanced by genetic dynamics*
- **Author(s)**: Giacomo Albi, Federica Ferrarese, Claudia Totzeck
- **Copyright**: Copyright © 2023 Giacomo Albi, Federica Ferrarese, Claudia Totzeck (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.09199 (`arXiv:2306.09199v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2306_09199/` and `Papers/arxiv_2306_09199/*.lean`) and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Overview

All declarations in `Papers/arxiv_2306_09199/` and `Papers/arxiv_2306_09199/*.lean` reside inside
`namespace Papers.arxiv_2306_09199` and are proved under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`).

- **Sections 1–2 (`Defs.lean`, `Model.lean`, `Transitions.lean`)**:
  - Two-species follower/leader population densities (`totalDensity`, `speciesMass`,
    `IsNormalizedTwoSpecies`, probability-measure properties for `g = f₀ + f₁` and `f_λ / ρ_λ`),
    isotropic and anisotropic diffusion matrices (`diffusionMatrix`, `diffusionDimFactor`,
    interoperating with `ConsensusBased.isotropicDiffusionMatrix` and
    `ConsensusBased.anisotropicDiffusionMatrix`, trace and orthonormal-basis squared-norm
    identities `trace_diffusionMatrix_sq_eq`, `sum_basis_norm_sq_diffusionMatrix`), and binary
    interaction dynamics (`kboBinaryStep`, `gaJumpStep`, `gaMutationStep`,
    `gaModifiedMutationStep`, `gkboBinaryStep`, `gkboBinaryStepWith`, and Figure 1
    specialization/limit identities `gkboBinaryStep_to_ga`, `gkboBinaryStepWith_to_ga`,
    `gkboBinaryStepWith_to_ga_mod`, `gkboBinaryStep_to_kbo`).
  - Gibbs–Boltzmann partition function (`gibbsPartition`) and weighted consensus estimators
    (`weightedConsensusPoint`, `followerConsensusPoint`, `leaderConsensusPoint`), proved equal to
    `ConsensusBased.meanFieldSoftmin` and `Optimization.consensusPoint`
    (`weightedConsensusPoint_eq_meanFieldSoftmin`, `followerConsensusPoint_eq_meanFieldSoftmin`,
    `leaderConsensusPoint_eq_meanFieldSoftmin`, `gibbsPartition_eq_optimization`,
    `weightedConsensusPoint_eq_optimization`, `followerConsensusPoint_eq_optimization`,
    `leaderConsensusPoint_eq_optimization`), constant-energy moment reductions
    (`weightedConsensusPoint_const_energy`, `followerConsensusPoint_const_energy`,
    `leaderConsensusPoint_const_energy`), two-sided exponential partition bounds
    (`gibbsPartition_bounds`), $L^1$/$L^2$ consensus deviation bounds
    (`norm_weightedConsensusPoint_sub_sq_le`, `norm_weightedConsensusPoint_sub_le`), and the
    asymptotic Laplace concentration limits (`tendsto_weightedConsensusPoint_atTop_of_unique_min`,
    `tendsto_followerConsensusPoint_atTop_of_unique_min`,
    `tendsto_leaderConsensusPoint_atTop_of_unique_min`).
  - Label-transition operator conservation (`transitionFollower_add_transitionLeader`,
    `integral_transitionFollower_add_transitionLeader`), closed-form solution and exponential
    convergence of the constant-rate master ODE (`masterODELeaderSolution`,
    `masterODEFollowerSolution`, `hasDerivAt_masterODE_leader`, `hasDerivAt_masterODE_follower`,
    `tendsto_masterODE_leader`, `tendsto_masterODE_follower`), and continuum/empirical Haskovec
    ranking weights and threshold/mixed switching rates (`continuumRankWeight`,
    `continuumRankWeight_eq_setIntegral`, `empiricalRankWeight`, `weightedRateLToF`,
    `weightedRateFToL`, `mixedRateLToF`, `mixedRateFToL`).
- **Section 3 (`QuasiInvariant.lean`, `QuasiInvariantFollower.lean`, `IntegrationByParts.lean`,
  `MeanField.lean`, `BoltzmannLimit.lean`)**:
  - Weak-form Boltzmann collision operator (`weakCollisionPair`,
    `weakCollisionPair_follower_follower`) and quasi-invariant scaling (`quasiInvariantParams`),
    second-order Fréchet Taylor remainder estimates (`norm_taylor_sub_fderiv_le`,
    `norm_sub_le_of_norm_fderiv_le`), pointwise and weak `ε → 0⁺` leader limit
    (`tendsto_quasiInvariant_leader_pointwise`, `tendsto_weakCollisionPair_leader`), and
    symmetrized canonical-basis, Rademacher-averaged, and standard Gaussian (`stdGaussian`)
    follower limits (`tendsto_quasiInvariant_follower_symm_pointwise`,
    `tendsto_weakCollisionPair_follower_avg`, `ProbabilityTheory.rademacherSign`,
    `rademacher_cov_eq`, `tendsto_weakCollisionPair_follower_rademacher`,
    `tendsto_weakCollisionPair_follower_gaussian`).
  - Classical mean-field Fokker–Planck PDE predicate (`IsMeanFieldGCBOSolution`) with dominated
    differentiation under the integral sign and whole-space Euclidean integration by parts
    (`hasDerivWithinAt_integral_Ici_of_dominated`, `integral_mul_divergenceField_eq`,
    `integral_mul_matrixDiffusionLaplacian_eq`), weak-to-strong Boltzmann–Fokker–Planck limits
    (`tendsto_weakCollisionSum_leader_eq_strong`,
    `tendsto_weakCollisionSum_follower_rademacher_eq_strong`,
    `tendsto_weakCollisionSum_follower_gaussian_eq_strong`) and Figure 1 Arrow 2
    (`kboWeakCollision`, `tendsto_kboWeakCollision_rademacher`, `tendsto_kboWeakCollision_gaussian`),
    all first- and second-moment time derivatives (`IsMeanFieldGCBOSolution.hasDerivWithinAt_m₀`,
    `hasDerivWithinAt_m₁`, `hasDerivWithinAt_centered_sq_f₀`, `hasDerivWithinAt_centered_sq_f₁`),
    weak-form Gibbs partition evolution (`IsMeanFieldGCBOSolution.hasGibbsPartitionWeakEvolution`),
    and Remark 4 reduction to single-population CBO (`followerRHS_eq_singlePopCBO`,
    `norm_leaderCenter_sub_weightedConsensusPoint_le`, `leaderCenter_limit_of_fast_relaxation`).
- **Section 4.1 (`VarianceDecomposition.lean`, `Moments.lean`)**:
  - Species and global moments, Huygens–Steiner variance decomposition
    (`totalPopVariance_eq_totalSubpopVariance_add`) and Remark 5
    (`remark5_totalSubpopVariance_lt_totalPopVariance`,
    `remark5_totalSubpopVariance_ne_totalPopVariance`), sharp consensus-mean variance bounds
    (`norm_weightedConsensusPoint_sub_mean_sq_le`, `integral_norm_weightedConsensusPoint_sub_sq_f₀_le`),
    Proposition 1 moment ODE and subpopulation variance differential inequality
    (`prop1_hasDerivWithinAt_totalFirstMoment`, `prop1_hasDerivAt_totalFirstMoment`,
    `prop1_derivWithin_totalSubpopVariance_le`), and Corollary 1 Hurwitz Lyapunov exponential decay
    (`IsHurwitzMomentParams`, `hurwitzLyapunovWeight`, `hurwitzDecayRate`,
    `corollary1_exponential_decay_explicit`, `corollary1_exponential_decay`, and unconditional
    large-`α` Hurwitz satisfiability `exists_nuF_isHurwitzMomentParams`).
- **Section 4.2 (`Convergence.lean`, `GibbsLowerBound.lean`, `Proposition2.lean`)**:
  - Variation-of-constants variance bound (`variance_le_linear_exp_of_derivWithin_le`) and improper
    exponential/square-root integral estimates (`integral_exp_decay_le`,
    `integral_mul_exp_decay_le`, `integral_sqrt_linear_exp_le`), exponential convergence of the
    global mean `m(t) → xTilde` (`prop2_tendsto_totalFirstMoment`), Chebyshev/Lipschitz concentration
    (`tendsto_gibbsPartition_of_tendsto_mean_variance`), weak-form `M_α(t)^2` differential
    inequality (`gibbsPartition_sq_deriv_lower`), initial well-preparedness threshold and uniform
    partition lower bound `M_α(T) ≥ (1/2) M_α(0)` (`prop2WellPreparedThreshold`,
    `gibbsPartition_ge_half_initial`), end-to-end Proposition 2 convergence and energy upper bound
    (`prop2_energy_limit_le`, `prop2_convergence_to_global_minimizer`), Remark 6 small-initial-data
    threshold limit (`tendsto_prop2WellPreparedThreshold_zero`,
    `exists_prop2WellPreparedThreshold_le_of_small_init`) and dimension independence under
    anisotropic diffusion (`remark6_anisotropic_dim_independent`), and asymptotic Laplace principle
    limit `r(α) → 0` as `α → ∞` (`laplace_principle_gibbsModulus_tendsto_zero`).
- **Sections 5–6 (`Discrete.lean`)**:
  - Time-discretized Boltzmann collision step (`discreteCollisionStep`,
    `discreteCollisionStep_eq_gain`, `discreteCollisionStep_nonneg`,
    `speciesMass_discreteCollisionStep`), discrete label-switching updates (`discreteLabelStepF`,
    `discreteLabelStepL`, `discreteLabelSpatialIter`, `discreteLabelSpatialIter_add`,
    `tendsto_discreteLabelSpatialIter_leader`, `tendsto_discreteLabelSpatialIter_follower`,
    `discreteLeaderFractionIter`, `tendsto_discreteLeaderFractionIter`,
    `section6_stationaryLeaderFraction`, `section6_stationaryFollowerFraction`), Algorithm 1 Nanbu
    particle steps and stopping/success criteria (`empiricalConsensusPoint`, `nanbuLeaderStep`,
    `nanbuAgentStep`, `nanbuAgentStep_follower`, `nanbuAgentStep_leader`, `isStallStep`,
    `isSuccessfulRun`), and the translated Rastrigin global minimizer characterization
    (`translatedRastrigin`, `translatedRastrigin_eq_sum_rastriginCoord`,
    `translatedRastrigin_eq_rastriginNormalized`, `translatedRastrigin_nonneg`,
    `translatedRastrigin_eq_zero_iff`, `rastriginTarget_notMem_initialHypercube`).
- **Intended-Domain Non-Vacuity Witnesses and Source Notes (`Witnesses.lean`, `Errata.lean`)**:
  - `exists_meanFieldGCBOSolution` is a deterministic `d = 1` `C^∞` Gaussian trajectory
    specialization with `(σ_F = 0, f₀ = f₁, ν_L = 1/2 ≠ ν_F = 1)` (using non-constant energy
    `witnessE`), while `exists_nondegenerate_gkbo_regime`,
    `exists_nondegenerate_prop2_wellPrepared_params`, and
    `exists_large_alpha_prop2_wellPrepared_params` jointly witness `σ_F = 1 > 0`, `M₀ ≠ M₁`,
    `ν_L = ν_F`, and `IsHurwitzMomentParams` (together with Proposition 2 well-preparedness), and
    `Errata.lean` provides compiling Lean counterexamples for the minor source discrepancies
    documented below.
  - Monte Carlo experiments in Section 6 are outside scope beyond the discrete Nanbu scheme and
    translated Rastrigin benchmark properties.

## Formalization Notes

All citations below refer to the compiled LaTeX source (`AFT_arxiv.tex`)
of Giacomo Albi, Federica Ferrarese, and Claudia Totzeck, *Kinetic based optimization enhanced by
genetic dynamics*, `arXiv:2306.09199v2`. Each item is a minor repairable source discrepancy for
which both a genuine-carrier Lean counterexample (`Papers/arxiv_2306_09199/Errata.lean`) and the
repaired theorem + all downstream proofs are formalized under standard Lean axioms:

1. **Omitted `\log` in the Laplace Principle Formula (Section 2.1, `AFT_arxiv.tex:210`,
   `(\ref{eq:laplace})`)**:
   - *Source text*: prints
     $$\lim_{\alpha \to \infty} \left(-\frac{1}{\alpha} \int_{\mathbb{R}^d} e^{-\alpha \mathcal{E}(x)} g(x,t)\,dx\right) = \inf_{x \in \mathrm{supp}\,g(x,t)} \mathcal{E}(x),$$
     omitting `\log` before the partition integral $M_\alpha(t) = \int_{\mathbb{R}^d} e^{-\alpha \mathcal{E}(x)} g(x,t)\,dx$. Without `\log`, the left-hand side converges to $0$ whenever $\mathcal{E} > 0$ on $\mathrm{supp}\,g$; for instance, with `witnessE` ($\mathcal{E}(x) = 2 - e^{-\|x\|^2}$, where $\inf \mathcal{E} = 1$ uniquely at $0 \in \mathrm{supp}\,g$ for `g = intervalBoxDensity 0 1`), $-\alpha^{-1} M_\alpha \to 0$ whereas $-\alpha^{-1} \log M_\alpha \to 1$.
   - *Counterexample*: `Papers.arxiv_2306_09199.counterexample_laplace_missing_log`.
   - *Repaired formalization*: `Papers.arxiv_2306_09199.laplace_principle_gibbsModulus_tendsto_zero`
     (applying $-\alpha^{-1} \log M_\alpha(0)$ via `gibbsModulus`) and
     `Papers.arxiv_2306_09199.tendsto_weightedConsensusPoint_atTop_of_unique_min`.

2. **Sign of the Label-Transition Term in Proposition 1 (Section 4.1,
   `AFT_arxiv.tex:455` `(\ref{eq:estimates})` and `AFT_arxiv.tex:563` `(\ref{eq:proof_V})`)**:
   - *Source text*: prints
     $$\frac{d}{dt} V(t) \leq (-2\nu_F + \tilde{\sigma}) V(t) + (\tilde{\sigma} \rho_0 \rho_1 - \pi_{LF} \rho_1 - \pi_{FL} \rho_0) \left|\frac{m_0(t)}{\rho_0} - \frac{m_1(t)}{\rho_1}\right|^2.$$
     Under the forward transition operator signs in `(\ref{eq:master_0})` and
     `(\ref{eq:boltz_strong_lead_foll})`, expanding
     $\int_{\mathbb{R}^d} |x - M_0|^2 (\pi_{LF} f_1 - \pi_{FL} f_0)\,dx + \int_{\mathbb{R}^d} |x - M_1|^2 (\pi_{FL} f_0 - \pi_{LF} f_1)\,dx$
     cancels $v_0, v_1$ and leaves $+(\pi_{LF} \rho_1 + \pi_{FL} \rho_0) |M_0 - M_1|^2 > 0$ with a
     positive sign (witnessed in the valid Proposition 1 regime $\alpha = 1/10$,
     $\pi_{LF} = \pi_{FL} = 1$, $\nu_F = 10$, $\sigma_F = 1$, $\underline{\mathcal{E}} = 1$,
     $\overline{\mathcal{E}} = 2$, and sharp diffusion coefficient $\tilde{\sigma}$ via
     `integral_norm_weightedConsensusPoint_sub_sq_f₀_le`, eliminating the extraneous intermediate term in
     `AFT_arxiv.tex:562`).
   - *Counterexample*: `Papers.arxiv_2306_09199.counterexample_prop1_transition_sign`.
   - *Repaired formalization*: `Papers.arxiv_2306_09199.prop1_derivWithin_totalSubpopVariance_le`.

3. **Coordinatewise Inequality for the Weighted Consensus Point (Section 4.1, Corollary 1
   `\label{corollary_1}`, `AFT_arxiv.tex:602` `(\ref{eq:estimate_xhat})`)**:
   - *Source text*: writes $\hat{x}(t) \geq b_{\overline{\mathcal{E}}} m(t)$ with
     $b_{\overline{\mathcal{E}}} = e^{\alpha(\underline{\mathcal{E}} - \overline{\mathcal{E}})} \in (0, 1]$.
     When a coordinate of $m(t)$ is negative (for instance, with normalized density
     `g = intervalBoxDensity (-2) 1` supported on $[-2, -1]$, smooth non-constant objective
     $\mathcal{E}(x) = 1 - \frac{1}{2} e^{-(x - 5)^2}$ having $\inf \mathcal{E} = 1/2 = \underline{\mathcal{E}}$
     uniquely at $x = 5$ and $\sup \mathcal{E} = 1 = \overline{\mathcal{E}}$, and $\alpha = 2$, where
     $\hat{x}_0 \leq -1 < -4/5 < b_{\overline{\mathcal{E}}} m_0$ since $b_{\overline{\mathcal{E}}} = e^{-1} < 2/5$
     and $-2 \leq m_0$), multiplying a negative coordinate by $b_{\overline{\mathcal{E}}} < 1$
     reverses the inequality.
   - *Counterexample*: `Papers.arxiv_2306_09199.counterexample_cor1_negative_coordinate`.
   - *Repaired formalization*: norm deviation bounds `norm_weightedConsensusPoint_sub_le` and
     `norm_weightedConsensusPoint_sub_mean_sq_le`, feeding into `corollary1_exponential_decay`.

4. **Positive Semidefiniteness Claim for a Non-Symmetric Matrix (Section 4.1, Corollary 1
   `\label{corollary_1}`, `AFT_arxiv.tex:585–617` `(\ref{eq:derivative_M0M1})`)**:
   - *Source text*: asserts that the non-symmetric matrix
     $$A = \begin{bmatrix} \mathcal{C}_0 & -\mathcal{C}_0 \\ -\mathcal{C}_1 & \mathcal{C}_1 \end{bmatrix}$$
     is positive semidefinite for $\mathcal{C}_0, \mathcal{C}_1 > 0$ because it is weakly
     diagonally dominant. Its symmetric part $\frac{1}{2}(A + A^T)$ has determinant
     $-(\mathcal{C}_0 - \mathcal{C}_1)^2 / 4 < 0$ whenever $\mathcal{C}_0 \neq \mathcal{C}_1$, so
     $v^T A v$ takes negative values (both for arbitrary $\mathcal{C}_0 = 1, \mathcal{C}_1 = 10$ at
     $v = (2, 1)^T$, where $v^T A v = -8 < 0$, and for the exact Corollary 1 parameter formulas at
     $\pi_{LF} = \pi_{FL} = 1, b_{\overline{\mathcal{E}}} = 1/2, \nu_F = 5$, where
     $\mathcal{C}_0 = 1/2, \mathcal{C}_1 = 11/2$ and $v^T A v = -9/2 < 0$).
   - *Counterexamples*: `Papers.arxiv_2306_09199.counterexample_cor1_nonsymmetric_matrix` and
     `Papers.arxiv_2306_09199.counterexample_cor1_nonsymmetric_matrix_from_params`.
   - *Repaired formalization*: `Papers.arxiv_2306_09199.corollary1_exponential_decay_explicit`
     and `Papers.arxiv_2306_09199.corollary1_exponential_decay` construct a common linear Lyapunov
     functional $\kappa V + \|M_0 - M_1\|^2$ directly under `IsHurwitzMomentParams` (whose sharp
     diagonal term $\pi_{FL} + \pi_{LF} + \nu_F$ satisfies `exists_nuF_isHurwitzMomentParams` for
     every $\alpha \ge 0$, avoiding the artificial large-$\alpha$ restriction from a naive off-diagonal
     estimate).

5. **Equality vs. Upper Bound in Proposition 2 (Section 4.2,
   `AFT_arxiv.tex:659, 671, 683–685`)**:
   - *Source text*: Proposition 2 prints $\mathcal{E}(\tilde{x}) = \underline{\mathcal{E}} + r(\alpha) + \frac{\log 2}{\alpha}$
     as an equality, whereas the proof (`AFT_arxiv.tex:806`) establishes the upper bound
     $\mathcal{E}(\tilde{x}) \leq -\frac{1}{\alpha} \log(M_\alpha(0)) + \frac{\log 2}{\alpha} = \underline{\mathcal{E}} + r(\alpha) + \frac{\log 2}{\alpha}$.
     Whenever $\tilde{x}$ attains the global minimum $\underline{\mathcal{E}}$, the inequality is
     strict for all $\alpha > 0$ (since $r(\alpha) \geq 0$ and $\log 2 / \alpha > 0$). In addition,
     `AFT_arxiv.tex:659` prints $\mathbb{R}^2$ in place of $\mathbb{R}^d$, and `AFT_arxiv.tex:671, 761`
     omit the factor of $2$ in $e^{-2\alpha \underline{\mathcal{E}}}$.
   - *Counterexample*: `Papers.arxiv_2306_09199.counterexample_prop2_strict_inequality`.
   - *Repaired formalization*: `Papers.arxiv_2306_09199.prop2WellPreparedThreshold`,
     `Papers.arxiv_2306_09199.gibbsPartition_ge_half_initial`,
     `Papers.arxiv_2306_09199.prop2_energy_limit_le`, and
     `Papers.arxiv_2306_09199.prop2_convergence_to_global_minimizer`.

6. **Laplacian Bound $|\Delta \mathcal{E}| \leq c_2$ vs. Operator-Norm Hessian Bound $\|\nabla^2 \mathcal{E}\| \leq c_2$ in Proposition 2 (Section 4.2, `AFT_arxiv.tex:659, 740`)**:
   - *Source text*: `AFT_arxiv.tex:659` assumes only $\sup_{y} |\Delta \mathcal{E}(y)| \leq c_2$, and
     the diffusion integration-by-parts step (`AFT_arxiv.tex:740`) equates the anisotropic Hessian
     contraction $\sum_{i=1}^d (\partial_{ii}\mathcal{E}(x)) (\hat{x}_i - x_i)^2$ (and isotropic
     contraction $|\hat{x} - x|^2 \Delta \mathcal{E}(x)$) with $\Delta\mathcal{E}(x) k |\hat{x} - x|^2$.
     Even for the smooth bounded positive harmonic-like objective
     $\mathcal{E}(x) = e^5 + (x_0^2 - x_1^2)(\log(e^5 + \|x\|^2) - \log(1 + \|x\|^2))$ on
     $\mathbb{R}^2$ ($1 \leq \mathcal{E} \leq 2 e^5$, $\|\nabla \mathcal{E}\| \leq 4 e^5$,
     $|\Delta \mathcal{E}| \leq 8$), at $x = 0$ and $\hat{x} = e_0$, the anisotropic Hessian trace
     equals $10$ while $\Delta\mathcal{E}(0) \cdot k \cdot \|\hat{x} - 0\|^2 = 0$ and
     $c_2 \cdot k \cdot \|\hat{x} - 0\|^2 = 8 < 10$.
   - *Counterexample*: `Papers.arxiv_2306_09199.counterexample_prop2_laplacian_vs_hessian`.
   - *Repaired formalization*: `Papers.arxiv_2306_09199.gibbsPartition_sq_deriv_lower`,
     `Papers.arxiv_2306_09199.prop2_energy_limit_le`, and
     `Papers.arxiv_2306_09199.prop2_convergence_to_global_minimizer` assume the sharp operator-norm
     Hessian bound `‖fderiv ℝ (fderiv ℝ E) x‖ ≤ c₂` (matching `Proposition2.lean`), verified joint
     non-vacuously in `exists_nondegenerate_prop2_wellPrepared_params` and
     `exists_large_alpha_prop2_wellPrepared_params`.

## Module Structure

| Paper Section | Lean Module | Key Declarations |
| --- | --- | --- |
| Sections 1–4 (core carriers) | `Papers/arxiv_2306_09199/Defs.lean` | `totalDensity`, `speciesMass`, `IsNormalizedTwoSpecies`, `DiffusionKind`, `diffusionMatrix`, `gibbsPartition`, `weightedConsensusPoint`, `followerConsensusPoint`, `leaderConsensusPoint`, `followerRHS`, `leaderRHS`, `IsMeanFieldGCBOSolution`, `HasGibbsPartitionWeakEvolution`, `IsHurwitzMomentParams`, `gibbsModulus` |
| Sections 1–2.1 | `Papers/arxiv_2306_09199/Model.lean` | `IsNormalizedTwoSpecies.isProbabilityMeasure_totalDensity`, `isProbabilityMeasure_div_f₀`, `isProbabilityMeasure_div_f₁`, `gkboBinaryStep`, `gkboBinaryStep_to_ga`, `weightedConsensusPoint_eq_meanFieldSoftmin`, `followerConsensusPoint_eq_meanFieldSoftmin`, `followerConsensusPoint_const_energy`, `gibbsPartition_bounds`, `norm_weightedConsensusPoint_sub_sq_le`, `tendsto_weightedConsensusPoint_atTop_of_unique_min` |
| Section 2.2 | `Papers/arxiv_2306_09199/Transitions.lean` | `transitionFollower_add_transitionLeader`, `integral_transitionFollower_add_transitionLeader`, `masterODELeaderSolution`, `masterODEFollowerSolution`, `hasDerivAt_masterODE_leader`, `tendsto_masterODE_leader`, `continuumRankWeight`, `continuumRankWeight_eq_setIntegral`, `empiricalRankWeight`, `weightedRateLToF`, `weightedRateFToL`, `mixedRateLToF`, `mixedRateFToL` |
| Section 3 (leader & Taylor) | `Papers/arxiv_2306_09199/QuasiInvariant.lean` | `weakCollisionPair`, `quasiInvariantParams`, `norm_taylor_sub_fderiv_le`, `tendsto_quasiInvariant_leader_pointwise`, `tendsto_quasiInvariant_follower_symm_pointwise`, `tendsto_weakCollisionPair_leader` |
| Section 3 (follower limit) | `Papers/arxiv_2306_09199/QuasiInvariantFollower.lean` | `rademacher_cov_eq`, `tendsto_weakCollisionPair_follower_avg`, `tendsto_weakCollisionPair_follower_rademacher` |
| Section 3–4 (calculus/IBP) | `Papers/arxiv_2306_09199/IntegrationByParts.lean` | `hasDerivWithinAt_integral_Ici_of_dominated`, `integral_mul_divergenceField_eq`, `integral_mul_matrixDiffusionLaplacian_eq`, `sum_fderiv2_diffusionMatrix_sq_eq` |
| Section 3–4 (mean-field PDE) | `Papers/arxiv_2306_09199/MeanField.lean` | `IsMeanFieldGCBOSolution.hasDerivWithinAt_m₀`, `hasDerivWithinAt_m₁`, `hasDerivWithinAt_centered_sq_f₀`, `hasDerivWithinAt_centered_sq_f₁`, `hasGibbsPartitionWeakEvolution`, `followerRHS_eq_singlePopCBO`, `leaderCenter_limit_of_fast_relaxation` |
| Section 3 (Gaussian & strong PDE) | `Papers/arxiv_2306_09199/BoltzmannLimit.lean` | `tendsto_weakCollisionPair_follower_gaussian`, `tendsto_weakCollisionSum_leader_eq_strong`, `tendsto_weakCollisionSum_follower_rademacher_eq_strong`, `tendsto_weakCollisionSum_follower_gaussian_eq_strong`, `kboWeakCollision`, `tendsto_kboWeakCollision_rademacher`, `tendsto_kboWeakCollision_gaussian` |
| Section 4.1 (variances) | `Papers/arxiv_2306_09199/VarianceDecomposition.lean` | `totalPopVariance_eq_totalSubpopVariance_add`, `remark5_totalSubpopVariance_lt_totalPopVariance`, `remark5_totalSubpopVariance_ne_totalPopVariance`, `norm_weightedConsensusPoint_sub_mean_sq_le`, `integral_norm_weightedConsensusPoint_sub_sq_f₀_le` |
| Section 4.1 (Prop. 1 & Cor. 1) | `Papers/arxiv_2306_09199/Moments.lean` | `prop1_hasDerivAt_totalFirstMoment`, `prop1_derivWithin_totalSubpopVariance_le`, `corollary1_hasDerivWithinAt_meanDiff_sq`, `corollary1_derivWithin_meanDiff_sq_le`, `corollary1_exponential_decay_explicit`, `corollary1_exponential_decay`, `exists_nuF_isHurwitzMomentParams` |
| Section 4.2 (decay & conc.) | `Papers/arxiv_2306_09199/Convergence.lean` | `variance_le_linear_exp_of_derivWithin_le`, `integral_sqrt_linear_exp_le`, `prop2_tendsto_totalFirstMoment`, `tendsto_gibbsPartition_of_tendsto_mean_variance` |
| Section 4.2 (partition ODE) | `Papers/arxiv_2306_09199/GibbsLowerBound.lean` | `gibbsPartition_sq_deriv_lower` |
| Section 4.2 (Prop. 2) | `Papers/arxiv_2306_09199/Proposition2.lean` | `prop2WellPreparedThreshold`, `gibbsPartition_ge_half_initial`, `prop2_energy_limit_le`, `prop2_convergence_to_global_minimizer`, `tendsto_prop2WellPreparedThreshold_zero`, `exists_prop2WellPreparedThreshold_le_of_small_init`, `remark6_anisotropic_dim_independent`, `laplace_principle_gibbsModulus_tendsto_zero` |
| Sections 5–6 | `Papers/arxiv_2306_09199/Discrete.lean` | `discreteCollisionStep`, `discreteCollisionStep_nonneg`, `speciesMass_discreteCollisionStep`, `discreteLabelStepF`, `discreteLabelStepL`, `discreteLabelSpatialIter`, `tendsto_discreteLeaderFractionIter`, `section6_stationaryLeaderFraction`, `nanbuLeaderStep`, `nanbuAgentStep`, `isStallStep`, `isSuccessfulRun`, `translatedRastrigin`, `translatedRastrigin_eq_zero_iff` |
| Non-vacuity witnesses | `Papers/arxiv_2306_09199/Witnesses.lean` | `intervalBoxDensity`, `sinPerturbedEnergy`, `witnessE`, `witnessF`, `isMeanFieldGCBOSolution_witness`, `exists_nondegenerate_gkbo_regime`, `exists_meanFieldGCBOSolution` |
| Source notes & counterexamples | `Papers/arxiv_2306_09199/Errata.lean` | `counterexample_cor1_negative_coordinate`, `counterexample_cor1_nonsymmetric_matrix`, `counterexample_cor1_nonsymmetric_matrix_from_params`, `counterexample_prop1_transition_sign`, `counterexample_prop2_strict_inequality`, `counterexample_laplace_missing_log`, `counterexample_prop2_laplacian_vs_hessian`, `exists_nondegenerate_prop2_wellPrepared_params`, `exists_large_alpha_prop2_wellPrepared_params` |
| Root export | `Papers/arxiv_2306_09199/` | Re-exports all 16 modules above |
