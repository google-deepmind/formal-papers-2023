# Reversible Random Number Generation for Adjoint Monte Carlo Simulation of the Heat Equation

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Emil Løvbak, Frédéric Blondeel, Adam Lee, Lander Vanroye, Andreas Van Barel, and Giovanni Samaey, *"Reversible random number generation for adjoint Monte Carlo simulation of the heat equation"*, [`arXiv:2302.02778`](https://arxiv.org/abs/2302.02778), DOI [`10.1007/978-3-031-59762-6_22`](https://doi.org/10.1007/978-3-031-59762-6_22), *Monte Carlo and Quasi-Monte Carlo Methods 2022*, 451–468 (2024).

## Formalization Notes

During the Lean 4 formalization of Emil Løvbak, Frédéric Blondeel, Adam Lee, Lander Vanroye, Andreas Van Barel, and Giovanni Samaey, *"Reversible random number generation for adjoint Monte Carlo simulation of the heat equation"* (`arXiv:2302.02778`, DOI `10.1007/978-3-031-59762-6_22`, `Loevbak.tex`), three mathematical discrepancies between statements written in the paper and the underlying definitions were identified. Each is accompanied by a compiling Lean counterexample satisfying the paper's standing assumptions and a proved amended formulation.

---

### 1. Composite-Modulus Modular Inverse Formula (Section 3.2, `Loevbak.tex`, lines 314, 316)

- **Source text**: Section 3.2 writes $a^{-1} \equiv a^{m-2} \pmod{m}$ as the unique modular inverse of $a \pmod{m}$ for any full-period LCG (and applies this precomputed constant to 64-bit PCG reversal with modulus $m = 2^{64}$).
- **Note**: Fermat's formula $a^{-1} \equiv a^{m-2} \pmod{m}$ holds when $m$ is prime (`ZMod.unitOfCoprime_inv_eq_pow_sub_two_of_prime`), whereas full-period LCGs typically use composite power-of-two moduli $m = 2^w$ ($w \ge 2$). By Euler's theorem, for any $\gcd(a, m) = 1$ with $m \ge 1$, the modular inverse is
  $$a^{-1} \equiv a^{\varphi(m) - 1} \pmod{m}.$$
  For $m = 2^w$ ($w \ge 1$), $\varphi(2^w) = 2^{w-1}$, so $a^{-1} \equiv a^{2^{w-1} - 1} \pmod{2^w}$ (`unitOfCoprime_inv_two_pow`); for the 64-bit PCG parameters $m = 2^{64}$ and $a = 6364136223846793005$, the exponent is $2^{63} - 1$ rather than $2^{64} - 2$.
- **Compiling counterexamples**:
  - `ZMod.pow_sub_two_ne_inv_eight` / `erratum_pow_sub_two_ne_inv_eight` (`LinearCongruential.lean`, `ReversiblePCG.lean`): for the full-period LCG $(m, a, c) = (8, 5, 1)$, $5^{8 - 2} = 5^6 \equiv 1 \pmod{8}$, whereas $5^{-1} \equiv 5 \pmod{8}$.
  - `erratum_pcg64_pow_sub_two_ne_inv` (`ReversiblePCG.lean`): for the 64-bit PCG parameters (`pcg64Modulus = 2 ^ 64`, `pcg64Multiplier = 6364136223846793005`, `pcg64Increment = 1`, certified full-period by `pcg64_fullPeriod`), $a^{2^{64}-2} \equiv 1 \pmod{8}$ while $a^{-1} \equiv 5 \pmod{8}$, so $a^{m-2} \neq a^{-1} \pmod{2^{64}}$.
- **Amended formalization**: `ZMod.unitOfCoprime_inv_eq_pow_totient_sub_one`, `ZMod.lcgPrev_eq_pow_totient_sub_one`, `unitOfCoprime_inv_two_pow`, `pcg64_inv_eq_pow`, and `pcgPrev_pcg64_eq_pow` (used in `heatPcg64_adjoint_reconstruction` and `witness_heatPcg64_adjoint`).

---

### 2. Discrete Adjoint Equations for the 1D Heat Equation (Section 2.1, `Loevbak.tex`, eqs. (22), (25), (26), lines 253–280)

Three indexing and quadrature discrepancies appear when deriving the discrete KKT adjoint equations (eqs. (22), (25), (26)) from the trapezoid-rule objective eq. (14) (`Loevbak.tex`, line 186) and forward step residuals $B_{p,\tau+1}(Y_{p,\tau+1}, Y_{p,\tau}; \hat{u}') = 0$ (eq. (19), `Loevbak.tex`, line 225):

1. **Omitted $\frac{1}{2}$ terminal factor in eq. (22) (`Loevbak.tex`, line 258)**:
   - *Source text*: Eq. (22) sets $W^\ast_{p,T} = -\Delta t\,\Theta(X_{p,T})$.
   - *Discrepancy*: Because eq. (14) uses the composite trapezoid sum $\Delta t \sum''_{\tau=0}^T$, which halves the weights at $\tau = 0$ and $\tau = T$, differentiating $\hat{\mathcal{J}}$ with respect to $W_{p,T}$ yields $-\frac{1}{2}\Delta t\,\hat{\Theta}_T(X_{p,T})$.
   - *Compiling counterexample & repair*: `erratum_eq22_terminal_half_discrepancy` (`HeatAdjointSystem.lean`) exhibits a concrete `P = 1, T = 1, N = 1` heat-particle solution satisfying all standing assumptions (`0 < dx`, `0 < dt`, interior particle position, `B = 0`) where substituting `-1 * dt * Θ_1(X_{0,1})` violates the KKT adjoint condition. The exact terminal KKT condition is proved in `heatAdjoint_W_last`.

2. **Adjoint multiplier time index and cell-index bounds in eq. (25) (`Loevbak.tex`, lines 272–275)**:
   - *Source text*: Eq. (25) writes the per-step control gradient contribution as $\frac{\partial B_{p,\tau}}{\partial \hat{u}}^\top \hat{\lambda}_{p,\tau}$ paired with $W_{p,\tau}$, $\exp(-\Delta t\,\hat{u}'(X_{p,\tau+1}))$, $[\mathcal{I}_0(X_{p,\tau+1}), \dots, \mathcal{I}_N(X_{p,\tau+1})]^\top$, and $W^\ast_{p,\tau}$.
   - *Discrepancy*: The forward equation $B_{p,\tau+1}(Y_{p,\tau+1}, Y_{p,\tau}; \hat{u}') = 0$ (for $\tau = 0, \dots, T-1$) carries the Lagrange multiplier $\hat{\lambda}_{p,\tau+1}$ in the Lagrangian $\hat{\mathcal{J}} + \sum_{p,\tau} \hat{\lambda}_{p,\tau+1}^\top B_{p,\tau+1}$, so its control derivative pairs with $W^\ast_{p,\tau+1}$ rather than $W^\ast_{p,\tau}$ (and the spatial grid of $N$ cells uses $N$ indicators rather than $N + 1$ entries $\mathcal{I}_0, \dots, \mathcal{I}_N$).
   - *Compiling counterexample & repair*: `erratum_eq25_adjoint_index_discrepancy` (`HeatAdjointSystem.lean`) verifies on a `P = 1, T = 2, N = 1` solution satisfying all standing assumptions that the shifted multiplier $W^\ast_{p,\tau}$ strictly disagrees both termwise and in the total reduced objective derivative `(fderiv ℝ reducedJ u') 1`. The repaired pairing and exact Fréchet derivative are proved in `heatStep_control_adjoint_pairing`, `heatLagrangian_design_deriv_eq`, and `heat_adjoint_reduced_hasFDerivAt`.

3. **Particle summation bounds in eq. (26) (`Loevbak.tex`, line 279; see also line 161)**:
   - *Source text*: Eq. (26) sums $\sum_{p=0}^P \sum_{\tau=1}^T \frac{\partial B_{p,\tau}}{\partial \hat{u}}^\top \hat{\lambda}_{p,\tau}$ (and line 161 lists particle blocks $Y_{0,1..T}, \dots, Y_{P,1..T}$).
   - *Discrepancy*: The Monte Carlo ensemble in eqs. (13), (15), and (20) (`Loevbak.tex`, lines 193, 197, 230) consists of $P$ particles indexed $p = 1, \dots, P$ (zero-based `p : Fin P` in Lean), whereas $p = 0, \dots, P$ introduces an extra particle (`P + 1` terms instead of `P`). (Since the $T$ step residuals $B_{p,\tau+1}$ for $\tau = 0, \dots, T-1$ are numbered $B_{p,1}, \dots, B_{p,T}$ in eqs. (19)–(20), the 1-based time index $\tau = 1, \dots, T$ already covers all $T$ transitions.)
   - *Compiling counterexample & repair*: `erratum_eq26_sum_range_discrepancy` (`HeatAdjointSystem.lean`) exhibits a concrete `P = 1, T = 2, N = 1` heat-particle solution and a consistent `(P + 1)`-particle extension (`y₀_ext, xi_ext, y'_ext`) satisfying all standing assumptions (`0 < dx`, `0 < dt`, interior positions, `B = 0`), proving that summing `p = 0..P` (`Fin (1 + 1)`) strictly disagrees with `(fderiv ℝ reducedJ u') 1` under both `(P + 1)`-particle and `P`-particle adjoint weights. The exact `P`-particle `T`-step gradient is `heatReducedGradCLM` (`heat_adjoint_reduced_hasFDerivAt`).

---

### 3. Two-Generator Reversibility Claim for Ziggurat with Marsaglia's Tail Loop (Section 3.3.2, `Loevbak.tex`, line 371)

- **Source text**: Section 3.3.2 states that *"The Ziggurat algorithm can, e.g., be reversed with two reversible generators, one providing values $\zeta_k$ and another providing the values $\psi_k$ and the pairs used in the Marsaglia algorithm, as the required access pattern of the values from the second sequence is known once $\zeta_k$ is determined."*
- **Note**: On all upper rectangles (`z_k < Z - 1`) and on the fast path (`|φ_k| < ℓ_{z_k}`), the number of values drawn from the second generator (`0` or `1`) is indeed uniquely determined by $\zeta_k$ alone (`twoStreamZigguratEquiv`). However, when `z_k = Z - 1` and `|φ_k| ≥ ℓ_{Z-1}`, Marsaglia's tail algorithm executes an unbounded rejection loop drawing `2i` uniform values (`i ≥ 1`) from the second stream until $(-\ln u_1 / r)^2 < 2(-\ln u_2)$, so the number of draws `2i` depends on the second generator's draws rather than $\zeta_k$ alone. Without recording the loop count or deterministically seeding the tail loop, the two-stream transition is not injective.
- **Compiling counterexample**: `twoStream_marsaglia_tail_not_injective` (`ReverseDistributions.lean`) constructs, for every `P : ProbabilityTheory.ZigguratPartition 2`, full-period LCGs `(4, 5, 1)` and `(8, 5, 1)` on `ZMod 4 × ZMod 8` and explicit uniforms in `(-1, 1)` and `(0, 1)` such that two distinct initial states `(0, 0) ≠ (0, 6)` both enter the base Marsaglia tail (`z = 1`, `|φ| ≥ x₁`), consume `2` vs. `1` pairs respectively, and terminate at the exact same state `(1, 4)` with the exact same normal tail sample `r - Real.log (3 / 4) / r`.
- **Amended formalizations**: `twoStreamSeededTailEquiv` (seeding the tail loop deterministically so stream 2 advances once) and `twoStreamCountedStep_injective` (augmenting the step output with the auxiliary draw count `auxCount s₁ s₂`, matching the general multi-stream criterion stated earlier in the same paragraph: *"one needs a generator for each random variable occurring in a branch-condition affecting the number of random variables needed"*).

## Source & Attribution

- **Title**: *Reversible random number generation for adjoint Monte Carlo simulation of the heat equation*
- **Author(s)**: Emil Løvbak, Frédéric Blondeel, Adam Lee, Lander Vanroye, Andreas Van Barel, Giovanni Samaey
- **Copyright**: Copyright © 2023 Emil Løvbak, Frédéric Blondeel, Adam Lee, Lander Vanroye, Andreas Van Barel, Giovanni Samaey (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.02778 (`arXiv:2302.02778v3`); DOI: https://doi.org/10.1007/978-3-031-59762-6_22; Monte Carlo and Quasi-Monte Carlo Methods 2022, 451--468 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

- **Mathematical coverage**: All mathematical definitions, equations, arguments, and diagram configurations from Sections 1, 2, 2.1, 2.2, 3, 3.1, 3.2, 3.3.0, 3.3.1, 3.3.2, 4.2 (initial profile setup), and 5 (`Loevbak.tex`, `ziggurat.tex`, `zigguratzoom.tex`, `reflections.tex`) are formalized in `Papers.arxiv_2302_02778`.
- **Empirical benchmarks**: Section 4 (`Loevbak.tex`, Figures 2–4, plotted from `figure2.csv`, `figure3.csv`, `figure4a.csv`, `figure4b.csv`) reports experimental C++ runtime and memory measurements rather than mathematical theorems; those empirical measurements lie outside Lean theorem proving, whereas Section 4.2's periodic initial temperature profile $\theta_0(x) = 50\sin(8\pi x/10) + 90$, pointwise bounds $[40, 140]$, exact integral $\int_0^{10} \theta_0(x)\,\mathrm{d}x = 900$, and normalized particle sampling density are proved in `HeatControlModel.lean`.
- **Statement discrepancies**: Three mathematical discrepancies identified in the source text (composite-modulus modular inverse in Section 3.2, terminal trapezoid factor and adjoint indexing in Section 2.1, and Marsaglia tail-loop ambiguity with two reversible streams in Section 3.3.2) are documented with compiling counterexamples and amended formulations in `## Formalization Notes`.

## Module Map

### Paper Modules (`Papers.arxiv_2302_02778`)

| Module | Source sections | Key formalized results |
|:--- |:--- |:--- |
| [`Papers/arxiv_2302_02778/`](Papers/arxiv_2302_02778/) | All | Root export re-exporting all nine paper modules |
| [`DiscreteAdjoint.lean`](Papers/arxiv_2302_02778/DiscreteAdjoint.lean) | Sec. 1–2, eqs. (2)–(7) | `discreteLagrangian`, `implicit_objective_hasFDerivAt`, `IsLagrangianStationary`, `adjoint_reduced_hasFDerivAt`, `reduced_hasFDerivAt_zero_of_stationary` |
| [`ParticleEnsemble.lean`](Papers/arxiv_2302_02778/ParticleEnsemble.lean) | Sec. 2, eqs. (8)–(10) | `ParticleTrajectory`, `ensembleResidual`, `euclideanAdjoint`, `blockBidiagForwardSolve`, `blockBidiagBackwardSolve`, `inner_blockBidiagForward_eq_inner_blockBidiagBackward` |
| [`AdjointWitness.lean`](Papers/arxiv_2302_02778/AdjointWitness.lean) | Sec. 2 | `particleIndexEquiv`, `flattenStatesCLE`, `witness_particle_adjoint_stationary` ($P=2, T=3, d=2$ coupled witness) |
| [`HeatControlModel.lean`](Papers/arxiv_2302_02778/HeatControlModel.lean) | Sec. 2.1–2.2, 4.2, eqs. (11)–(18) | `IsCoolingHeatPDESolution`, `hasDerivAt_heatContinuousEnergy`, `heatContinuousEnergy_le_exp`, `sec4InitialTemp`, `integral_sec4InitialTemp`, `binnedTemp`, `variance_binnedTemp_eq`, `heatParticleStepEquiv`, `heatForwardWeights_eq_exp_sum`, `hasLaw_diffusionStep_gaussianReal` |
| [`HeatAdjointSystem.lean`](Papers/arxiv_2302_02778/HeatAdjointSystem.lean) | Sec. 2.1, eqs. (19)–(26) | `heatStepResidual`, `heatAdjointStates`, `heatAdjoint_kkt_iff`, `heatAdjoint_W_last`, `heatAdjoint_W_castSucc`, `heatAdjoint_X_eq_zero`, `heat_adjoint_reduced_hasFDerivAt`, `witness_heat_adjoint_stationary`, Section 2.1 discrepancy counterexamples |
| [`ReversiblePCG.lean`](Papers/arxiv_2302_02778/ReversiblePCG.lean) | Sec. 3.1–3.3.0, eqs. (27)–(28) | `pcgStep`, `pcgPrev`, `pcgEquiv`, `pcgIter`, `pcg64_fullPeriod`, `unitOfCoprime_inv_two_pow`, `pcg64_inv_eq_pow`, `uint64ToFloat64`, `isFiniteBinaryFloat_uint64ToFloat64`, `card_fiber_uint64ToFloat64`, `natCard_binary64UnitInterval`, `no_uniform_preserving_bijection_binary64`, Section 3.2 inverse counterexamples |
| [`ReverseDistributions.lean`](Papers/arxiv_2302_02778/ReverseDistributions.lean) | Sec. 3.3.1–3.3.2, eqs. (29)–(30), Figs. 1a–1b | `expInvCDF`, `expInvCDF_eq_quantile`, `map_expInvCDF_uniformMeasure`, `exists_zigguratPartition_eight`, `fig1b_phi1_rejected`, `fig1b_phi2_accepted`, `zigguratSeededRun_reverse`, `twoStreamZigguratEquiv`, `oneStream_ziggurat_not_injective`, `twoStream_marsaglia_tail_not_injective`, `twoStreamSeededTailEquiv`, `twoStreamCountedStep_injective` |
| [`ReversibleHeatAdjoint.lean`](Papers/arxiv_2302_02778/ReversibleHeatAdjoint.lean) | Sec. 2.1, 2.2, 3 | `heatPcgStep`, `heatPcgPrev`, `heatPcgEquiv`, `heatPcgReverseTrajectory_eq_fullTrajectory`, `heatPcgReverseAdjointWeights_eq_heatAdjointStates`, `heatPcg_adjoint_reduced_hasFDerivAt`, `heatPcg64_adjoint_reconstruction`, `witness_heatPcg64_adjoint` |
| [`ReflectiveBoundaries.lean`](Papers/arxiv_2302_02778/ReflectiveBoundaries.lean) | Sec. 5, Fig. 5 | `reflectRight`, `reflectRight_not_injective`, `reflectRight_fig5_witness`, `ReflectedState`, `reflectedStateEquivAddCircle`, `reflectedStep_conjugacy`, `reflectedStepEquiv`, `reflectedStep_reverse`, `reflectedStep_fig5_resolved` |

### Library Modules Added in `PaperLib`

| Module | Scope & key exports |
|:--- |:--- |
| [`../../PaperLib/NumberTheory/ArithmeticFunction/LinearCongruential.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumberTheory/ArithmeticFunction/LinearCongruential.lean) | LCG dynamics (`ZMod.lcgStep`, `ZMod.lcgOrbit`), `ZMod.IsFullPeriodLCG`, Hull–Dobell theorem (`ZMod.isFullPeriodLCG_iff_hullDobell`), exact reversal (`ZMod.lcgPrev`, `ZMod.lcgEquiv`, `ZMod.lcgIter`), wraparound period identity (`ZMod.lcgOrbit_sub_one_eq_lcgPrev_of_isFullPeriodLCG`), Euler-totient and prime Fermat inverse formulas (`ZMod.unitOfCoprime_inv_eq_pow_totient_sub_one`), power-of-two criterion, and `ZMod.pow_sub_two_ne_inv_eight` |
| [`../../PaperLib/Probability/MonteCarlo/MarsagliaTail.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/MonteCarlo/MarsagliaTail.lean) | Marsaglia's normal tail rejection sampler (`ProbabilityTheory.marsagliaTailProposal`, `marsagliaTailAcceptSet`, `marsagliaTailLaw`, `marsagliaTailSignedLaw`) and exact recovery of the conditioned standard normal law |
| [`../../PaperLib/Probability/MonteCarlo/ZigguratPartition.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/MonteCarlo/ZigguratPartition.lean) | `ProbabilityTheory.ZigguratPartition Z`, monotonicity and equal-area laws, and IVT existence (`ProbabilityTheory.exists_zigguratPartition`) for every `Z ≥ 2` |
| [`../../PaperLib/Probability/MonteCarlo/ZigguratSampler.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/MonteCarlo/ZigguratSampler.lean) | `layerDensity`, telescoping identity `sum_layerDensity_eq`, fast-path acceptance probability `fastAcceptProb`, proposal space & accepted law, and exact standard normal law recovery (`acceptedLaw_eq_gaussianReal`) |

### Upstream Canonical Infrastructure Reused

- **Heat PDE & variance**: `InformationTheory.IsHeatEquationSolution` (`PaperLib.InformationTheory.Entropy.HeatFlow`), `ProbabilityTheory.saaIndexedObjective` (`PaperLib.Probability.MonteCarlo.SampleAverage`), and `TauCeti.Probability.variance_weighted_coordinate_sum` (`TauCeti.Probability.Moments.Variance`).
- **Floating point & probability**: `FloatingPoint.IsBinaryFloat` / `FloatingPoint.binadeExponent` (`PaperLib.NumericalAnalysis.FloatingPoint.Binade`), `gaussianQ` / `millsRatio` (`PaperLib.Probability.GaussianTail.MillsRatio`), `PaperLib.Probability.MonteCarlo.RejectionSampling`, `TauCeti.Probability.Distributions.{Gaussian,Uniform,Exponential}.Basic`, and `MeasureTheory.Measure.quantile` (`TauCeti.Probability.Quantile`).
