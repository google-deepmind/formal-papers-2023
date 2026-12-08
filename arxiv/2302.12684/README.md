# Non-Asymptotic Stein's Lemma Bounds (`arXiv:2302.12684v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

1. **Missing numerator shift in the lower bound of `\eqref{Stein11f}` (Section 3, Example 3, `main.tex:662–669`)**:
   In `arXiv:2302.12684v1` (`main.tex`, lines 662–669), equation `\eqref{Stein11f}` states the two-sided bound
   $$-\frac{D(\mathbf{P}_{1}^{n} \| \mathbf{Q}_{1}^{n})}{1-\alpha} \leq \ln\beta(\alpha) \leq -D(\mathbf{P}_{1}^{n} \| \mathbf{Q}_{1}^{n}) + C\alpha^{-1/2}\sqrt{D(\mathbf{P}_{1}^{n} \| \mathbf{Q}_{1}^{n})}$$
   under condition `\eqref{Stein11c}` for a constant $C > 0$ and all sufficiently large $n$. The left-hand side omits the `+ 1` (or sharper `+ h(\alpha)`) numerator term present in the main Theorem (`\eqref{Stein11}`, line 187) and in equation `\eqref{Stein11aa}` (line 621). Without this shift, the printed lower bound can fail for arbitrarily large $n$ and moderate $\alpha$ under all assumptions of Example 3.

   **Counterexample (`Papers.arxiv_2302_12684.erratum_stein11f_counterexample_forall_ge_one` and `Papers.arxiv_2302_12684.erratum_stein11f_counterexample` in `Papers/arxiv_2302_12684/IndependentAsymptotics.lean`)**:
   For every $n \geq 1$, take $P_i = \mathcal{N}(0, 1)$ for all $i \in \{0, \dots, n-1\}$, $Q_0 = \mathcal{N}(0, 2)$, $Q_i = \mathcal{N}(0, 1)$ for $i > 0$, and $\alpha = 1/2$ (whose proof instantiates `\eqref{Stein11c}` with the uniform constant $C = 2$ for every $n \geq 1$). Then assumption **I** holds on every coordinate and on the product $\mathbf{P}_1^n, \mathbf{Q}_1^n$, with positive divergence $D(\mathbf{P}_1^n \| \mathbf{Q}_1^n) = (\ln 2 - 1/2)/2 > 0$ and centered second moment sum $1/8 \leq C^2 D(\mathbf{P}_1^n \| \mathbf{Q}_1^n)$, so condition `\eqref{Stein11c}` holds for all $n \geq 1$ with $C = 2$. Yet the first-coordinate half-space test $D = \{x \in \mathbb{R}^n : x_0 \geq 0\}$ has $\alpha(D) = 1/2$ and $\beta(D) = 1/2$, whence
   $$\ln\beta(1/2) \leq -\ln 2 < -\ln 2 + \frac{1}{2} = -\frac{D(\mathbf{P}_1^n \| \mathbf{Q}_1^n)}{1 - 1/2}.$$

   **Repair**: In `Papers/arxiv_2302_12684/IndependentExample.lean` (`pi_rate_bounds` and `pi_rate_bounds_sharp`), the lower bound is formalized with the `+ 1` numerator term from `\eqref{Stein11aa}` (and the sharper `+ Real.binEntropy α` term from `\eqref{Stein11}`):
   $$-\frac{D(\mathbf{P}_{1}^{n} \| \mathbf{Q}_{1}^{n}) + 1}{1-\alpha} \leq \ln\beta(\alpha).$$
   In `Papers/arxiv_2302_12684/IndependentAsymptotics.lean` (`iid_stein_rate_bounds` and `iid_stein_asymptotic_limit`), the repaired non-asymptotic bounds also yield Stein's asymptotic double limit `\eqref{Stein01}`.

## Source & Attribution

- **Title**: *On Stein's lemma in hypotheses testing in general non-asymptotic case*
- **Author(s)**: Marat V. Burnashev
- **Copyright**: Copyright © 2023 Marat V. Burnashev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.12684 (`arXiv:2302.12684v1`); DOI: https://doi.org/10.1007/s11203-022-09278-4; arXiv cs.IT (2023); *Statistical Inference for Stochastic Processes* 25 (2022)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Verification Scope

This directory contains a complete Lean 4 formalization of `arXiv:2302.12684v1` (`main.tex`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axiom pillars.

Every compiled mathematical definition, assumption, main theorem, corollary, proof step, and illustrative example in the paper is formalized:

- **Core Definitions (`Papers/arxiv_2302_12684/Defs.lean`)**: Type-I and type-II error probabilities `α(D)` and `β(D)`, minimal type-II error `β(α)` (`minTypeIIError`), Kullback--Leibler divergence `D(P ‖ Q)` (`klDivergence`, Definition 1), binary Shannon entropy `h(α)` (Mathlib's `Real.binEntropy`), standing equivalence/integrability assumption **I** (`EquivMeasures`), likelihood-ratio acceptance region `A_μ` (`acceptanceRegion`), threshold quantile `μ₀(α)` (`thresholdQuantile`), and log-likelihood standard deviation `r₁(P, Q)` (`llrStdDev`).
- **Main Bounds (`Papers/arxiv_2302_12684/MainBounds.lean`)**: Full proofs of the main Theorem (`stein_nonasymptotic_bounds`, establishing `-(D(P ‖ Q) + h(α)) / (1 - α) ≤ ln β(α) ≤ -D(P ‖ Q) + μ₀(α)`) and Corollary (`stein_nonasymptotic_chebyshev_bounds`, establishing `ln β(α) ≤ -D(P ‖ Q) + α^(-1/2) r₁(P, Q)`). The formalization covers deterministic measurable decision regions `D`, proving `α(A_{μ₀(α)}) ≤ α` at the infimum threshold `μ₀(α)` via monotone continuity from below (`typeIError_acceptanceRegion_thresholdQuantile_le`) without assuming continuity of the cumulative distribution of `ln(dP/dQ)` or boundary randomization.
- **Example 1: Poisson Processes (`PoissonSetup.lean`, `PoissonRadonNikodym.lean`, `PoissonExample.lean`)**: Built on `MeasureTheory.Measure.poissonLaw` (`TauCeti`) and Campbell--Mecke formulas (`PaperLib`), formalizes inhomogeneous Poisson process laws on `(0, T]` with positive integrable intensities `p, q` and finite cross-entropies, deriving the Radon--Nikodym derivative (`poissonProcessLaw_eq_withDensity`), exponential expectation formula (`integral_exp_pointProcessIntegral_log`), first and second moments (`integral_pointProcessIntegral`, `integral_pointProcessIntegral_sq`), closed-form KL divergence and `r₁` (`klDivergence_poissonProcessLaw`, `llrStdDev_poissonProcessLaw`), resulting two-sided non-asymptotic bounds (`poissonProcessLaw_nonasymptotic_chebyshev_bounds`), and a concrete non-vacuity witness (`poissonProcessLaw_nonasymptotic_example_nonvacuous`).
- **Example 2: Gaussian Vectors (`GaussianDiag.lean`, `GaussianExample.lean`)**: Built on `ProbabilityTheory.multivariateGaussian` on `EuclideanSpace ℝ (Fin n)`, formalizes testing `N(0, Iₙ)` against `N(0, Mₙ)`, including mutual singularity and error-free `α = β = 0` testing when `det Mₙ = 0` (`mutuallySingular_stdGaussianVec_covGaussianVec_of_not_posDef`, `exists_zero_error_test_of_not_posDef`, `minTypeIIError_zero_of_det_eq_zero`), orthogonal invariance and spectral diagonalization reduction via `eigenRotationEquiv`, closed-form LLR/KL divergence/LLR variance, non-asymptotic rate bounds (`gaussian_stein_nonasymptotic_bounds`), and a non-diagonal `2 × 2` positive-definite equicorrelation non-vacuity witness (`gaussian_stein_nonasymptotic_example_nonvacuous`).
- **Example 3 & Asymptotics (`IndependentExample.lean`, `IndependentAsymptotics.lean`)**: Built on `Measure.pi`, formalizes product Radon--Nikodym factorization, KL divergence tensorization (`klDivergence_pi_eq_sum`), lower bound (`pi_lower_bound_log_minTypeIIError`), LLR variance decomposition (`pi_llrStdDev_sq`), repaired non-asymptotic rate bounds (`pi_rate_bounds`, `pi_rate_bounds_sharp`), the i.i.d. asymptotic Stein limit `\eqref{Stein01}` (`iid_stein_rate_bounds`, `iid_stein_asymptotic_limit`), and a Gaussian counterexample family (`erratum_stein11f_counterexample_forall_ge_one`, whose proof uses the uniform constant `C = 2` for every `n ≥ 1`, plus the `n = 1` specialization `erratum_stein11f_counterexample`) documenting a missing `+ 1` / `+ h(α)` numerator shift in the printed lower bound of equation `\eqref{Stein11f}` (see `## Formalization Notes`).

## Module Map

| Module | Declarations | Source Scope |
|:--- |:--- |:--- |
| [Papers/arxiv_2302_12684/](Papers/arxiv_2302_12684/) | Root export | Full paper |
| [Defs.lean](Papers/arxiv_2302_12684/Defs.lean) | Error probabilities, `klDivergence`, `EquivMeasures`, `acceptanceRegion`, `thresholdQuantile`, `llrStdDev` | Sec. 1, Def. 1, Sec. 1.1 |
| [MainBounds.lean](Papers/arxiv_2302_12684/MainBounds.lean) | `lower_bound_log_minTypeIIError`, `upper_bound_log_minTypeIIError`, `stein_nonasymptotic_bounds`, `stein_nonasymptotic_chebyshev_bounds` | Sec. 1.2 & Sec. 2 (Theorem & Corollary) |
| [PoissonSetup.lean](Papers/arxiv_2302_12684/PoissonSetup.lean) | `poissonIntensity`, `poissonProcessLaw`, `intensityInner`, `pointProcessIntegral`, `poissonLikelihoodRatio`, moments | Sec. 3, Example 1 setup & moments |
| [PoissonRadonNikodym.lean](Papers/arxiv_2302_12684/PoissonRadonNikodym.lean) | `poissonProcessLaw_eq_withDensity`, `integral_exp_pointProcessIntegral_log`, `log_integral_exp_pointProcessIntegral_log` | Sec. 3, Example 1 (`\eqref{radnic}`, `\eqref{radnic2}`) |
| [PoissonExample.lean](Papers/arxiv_2302_12684/PoissonExample.lean) | `equivMeasures_poissonProcessLaw`, `klDivergence_poissonProcessLaw`, `llrStdDev_poissonProcessLaw`, `poissonProcessLaw_nonasymptotic_chebyshev_bounds`, `poissonProcessLaw_nonasymptotic_example_nonvacuous` | Sec. 3, Example 1 bounds & witness |
| [GaussianDiag.lean](Papers/arxiv_2302_12684/GaussianDiag.lean) | `stdGaussianVec`, `covGaussianVec`, `diagGaussianVec`, `minTypeIIError_zero_of_det_eq_zero`, `eigenRotationEquiv`, invariance | Sec. 3, Example 2 singularity & diagonalization |
| [GaussianExample.lean](Papers/arxiv_2302_12684/GaussianExample.lean) | `llr_stdGaussianVec_diagGaussianVec_ae`, `klDivergence_stdGaussianVec_covGaussianVec`, `llrStdDev_sq_stdGaussianVec_covGaussianVec`, `gaussian_stein_nonasymptotic_bounds`, `gaussian_stein_nonasymptotic_example_nonvacuous` | Sec. 3, Example 2 LLR, KL, variance & bounds |
| [IndependentExample.lean](Papers/arxiv_2302_12684/IndependentExample.lean) | `equivMeasures_pi`, `klDivergence_pi_eq_sum`, `pi_llrStdDev_sq`, `pi_rate_bounds`, `pi_rate_bounds_sharp` | Sec. 3, Example 3 tensorization & bounds |
| [IndependentAsymptotics.lean](Papers/arxiv_2302_12684/IndependentAsymptotics.lean) | `iid_stein_rate_bounds`, `iid_stein_asymptotic_limit`, `erratum_stein11f_counterexample_forall_ge_one`, `erratum_stein11f_counterexample` | Sec. 1 (`\eqref{Stein01}`) & Sec. 3 (`\eqref{Stein11f}` counterexample) |
