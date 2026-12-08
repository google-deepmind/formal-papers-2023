# Formalization of `arXiv:2307.07406v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

> Antesh Upadhyay and Abolfazl Hashemi, *"Improved Convergence Analysis and SNR Control Strategies for Federated Learning in the Presence of Noise"*, `arXiv:2307.07406v1` (IEEE Access, vol. 11, pp. 63398–63416, 2023, DOI: `10.1109/ACCESS.2023.3288613`).

All definitions, intermediate lemmas, convergence theorems, SNR control rates, non-vacuity witnesses, and counterexamples live strictly inside `namespace Papers.arxiv_2307_07406` and are verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical discrepancies identified in the compiled LaTeX source `root_one_column.tex` (`arXiv:2307.07406v1`, Upadhyay and Hashemi, *"Improved Convergence Analysis and SNR Control Strategies for Federated Learning in the Presence of Noise"*), together with the compiling counterexamples in [`Counterexamples.lean`](Papers/arxiv_2307_07406/Counterexamples.lean) and the verified mathematical resolutions in the formalization.

1. **Uplink noise step-size scaling mismatch between Algorithm 1 (Section II-C) and Appendix A (Eq. (45), Lemma 1) / Section III-B (Theorem 2)**:
   - In Section II-C (global aggregation update) and Algorithm 1 (line 10), the server aggregates unscaled uplink noise:
     `w_{k+1} = w_k - (1 / r) ∑_{i ∈ S_k} (w_{k,0}^{(i)} - w_{k,E}^{(i)} + e_k^{(i)})` (corresponding to `c = 1` in `globalIterateOfScale η c`).
   - In Appendix A (starting at Eq. (45)), the proof multiplies `e_k^{(i)}` by the learning rate `η_k` (corresponding to `c = η`), producing the `η_k^2 L / (2 r)` factor in Lemma 1 and the `4 / (γ E^2 K √(r K))` factor in Term I of Theorem 2.
   - Under `c = 1`, both the `η_k^2 L / (2 r)` one-step bound of Lemma 1 and the `4 / (γ E^2 K √(r K))` global convergence bound of Theorem 2 fail strictly on a smooth zero-gradient-noise system (`counterexample_alg1_unscaled_uplink_noise` in [`Counterexamples.lean`](Papers/arxiv_2307_07406/Counterexamples.lean)).
   - **Resolution**: [`FedAvgSystem.lean`](Papers/arxiv_2307_07406/FedAvgSystem.lean), [`FedAvgOneStep.lean`](Papers/arxiv_2307_07406/FedAvgOneStep.lean), and [`FedAvgConvergence.lean`](Papers/arxiv_2307_07406/FedAvgConvergence.lean) formalize `globalIterateOfScale η c`, deriving both the exact `c = η` statements (`noisyFedAvg_oneStep_bound`, `noisyFedAvg_convergence`) and the corresponding `c = 1` statements for Algorithm 1 (`noisyFedAvg_oneStep_bound_alg1`, `noisyFedAvg_convergence_alg1`, where the Term I prefactor is `4 γ L^2 / (r √(r K))`).

2. **Omitted initialization term `f(w_0) / √(r K)` in Corollary 2 (Eq. (43), Section IV)**:
   - Eq. (43) in Corollary 2 states `E[‖∇f(w_{k*})‖²] = O((1 / E) √(r / K) σ² + (1 / (E^2 √(r K))) e² + ν²)`, absorbing the `8 γ L f(w_0) / √(r K)` initialization term from Theorem 2 into the `O((1 / E) √(r / K) σ²)` stochastic-gradient term.
   - When `σ = 0`, `e_max = 0`, `ν_max = 0`, and `f(w_0) > 0`, the right-hand side of Eq. (43) is identically `0` for all `K ≥ 1`, whereas the ergodic expected squared gradient norm remains strictly positive (`counterexample_coro_zero_sigma_omits_init` in [`Counterexamples.lean`](Papers/arxiv_2307_07406/Counterexamples.lean)).
   - **Resolution**: [`SNRControl.lean`](Papers/arxiv_2307_07406/SNRControl.lean) provides both the unconditional asymptotic rate retaining `f(w_0) / √(r K)` (`noisyFedAvg_coro_isBigO_with_init`) and the exact three-term Eq. (43) rate under the side condition `0 < sys.σ ∨ sys.obj sys.w0 = 0` (`noisyFedAvg_coro_isBigO`).

3. **Unjustified multi-step second-moment inequalities in Appendix A (Eqs. (53)-(54))**:
   - Appendix A bounds `E[‖∑_{t=0}^{τ-1} uHat_{k,t}‖²] ≤ τ ∑_{t=0}^{τ-1} E[‖u_{k,t}‖²] + τ σ² / n` (Eq. (53)) and `E[‖∑_{t=0}^{τ-1} gHat_{k,t}^{(i)}‖²] ≤ τ ∑_{t=0}^{τ-1} E[‖∇f_i(w_{k,t}^{(i)})‖²] + τ σ²` (Eq. (54)).
   - Because each local step `w_{k,s}^{(i)}` (`s > t`) depends on the earlier stochastic gradient `gHat_{k,t}^{(i)}`, cross-terms `⟪gHat_{k,t}^{(i)} - ∇f_i(w_{k,t}^{(i)}), ∇f_i(w_{k,s}^{(i)})⟫` need not have zero expectation; on the `L`-smooth non-convex function `f_i(w) = 1 + cos w` with `L = 1`, `E = 2`, `σ = 1`, both inequalities fail strictly at `k = 0`, `τ = 2` for every uplink scale `c` (`counterexample_appendix_c_second_moment_claims` in [`Counterexamples.lean`](Papers/arxiv_2307_07406/Counterexamples.lean)).
   - **Resolution**: [`FedAvgMartingale.lean`](Papers/arxiv_2307_07406/FedAvgMartingale.lean) proves the valid martingale-difference Young/Cauchy–Schwarz decompositions (`integral_uHat_sum_norm_sq_le`, `integral_gHat_sum_norm_sq_le`), and [`FedAvgDrift.lean`](Papers/arxiv_2307_07406/FedAvgDrift.lean) proves Lemmas 2 and 3 (`noisyFedAvg_clientDrift_bound_paper`, `noisyFedAvg_localGrad_sum_bound_paper`) and Lemma 1 (`noisyFedAvg_oneStep_bound` in [`FedAvgOneStep.lean`](Papers/arxiv_2307_07406/FedAvgOneStep.lean)) directly via discrete `L²` Minkowski and Gronwall inequalities for **all** `0 ≤ η` with `η L E ≤ 1 / 2`.

4. **Single-local-step inequality `η (E - 1) / 2 > η E / 4` in the proof of Theorem 2 (`root_one_column.tex`, line 563) and harmonic factor in Section IV-A**:
   - Line 563 of `root_one_column.tex` replaces `η (E - 1) / 2` by `η E / 4` using `(E - 1) / 2 > E / 4`, which requires `E ≥ 3` strictly (`≥` at `E = 2`) and fails at `E = 1` where `η (E - 1) / 2 = 0 < η E / 4` (`counterexample_step_563_single_local_step` in [`Counterexamples.lean`](Papers/arxiv_2307_07406/Counterexamples.lean)). Retaining the full `-(η E / 2)` descent rate from `noisyFedAvg_oneStep_bound_of_scale` recovers `η E / 4 ≤ η E / 2` for all `E ≥ 1` without loss.
   - In Section IV-A (lines 640–642), the per-round downlink variance scaling `N_k² = Ω(1 / (E² k))` (i.e., `≤ C_N / (E² (k + 1))`) sums over `K` rounds to `O((1 + log K) / (E² K))` rather than strict `O(1 / (E² K))`; [`SNRControl.lean`](Papers/arxiv_2307_07406/SNRControl.lean) proves both the explicit logarithmic bound (`noisyFedAvg_snr_schedule_bound`) and that the resulting noise contribution remains `o(1 / √K)` (`noisyFedAvg_snr_schedule_noise_isLittleO`).

## Source & Attribution

- **Title**: *Improved Convergence Analysis and SNR Control Strategies for Federated Learning in the Presence of Noise*
- **Author(s)**: Antesh Upadhyay, Abolfazl Hashemi
- **Copyright**: Copyright © 2023 Antesh Upadhyay, Abolfazl Hashemi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.07406 (`arXiv:2307.07406v1`); DOI: https://doi.org/10.1109/ACCESS.2023.3288613; in IEEE Access, vol. 11, pp. 63398-63416, 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Main Contents |
| --- | --- |
| [`Papers/arxiv_2307_07406/`](Papers/arxiv_2307_07406/) | Public umbrella exporting all formalization modules |
| [`Basic.lean`](Papers/arxiv_2307_07406/Basic.lean) | `globalObj`, `globalGrad`, smoothness/descent inequalities via `TauCeti.HasLipschitzGrad`, step-size schedules `fedAvgStepSize`, `zetaParam`, `fedAvgRoundWeight`, `fedAvgMinRounds`, reciprocal geometric bounds |
| [`SamplingMoments.lean`](Papers/arxiv_2307_07406/SamplingMoments.lean) | Independent-variable Fubini expectation & `L²(μ)` propagation, orthogonality, pairwise variance identities, and uniform without-replacement client-sampling moments via `ProbabilityTheory.miniBatchAvg` |
| [`NoisySGD.lean`](Papers/arxiv_2307_07406/NoisySGD.lean) | `NoisySGDSystem`, causal independence, `L²(μ)` iterate regularity, per-step descent, Section III-A `Noisy-SGD` theorem (`noisySGD_convergence`, `noisySGD_convergence_sInf`), and `O(1/√T)` SNR control corollary (`noisySGD_snr_control_rate`, `noisySGD_snr_isBigO`, `noisySGD_snr_noise_ratio_tendsto_zero`) |
| [`FedAvgSystem.lean`](Papers/arxiv_2307_07406/FedAvgSystem.lean) | `expectedSampleLoss`, `expectedSampleGrad`, `hasLipschitzGrad_expectedSampleLoss`, `RoundData`, `NoisyFedAvgSystem`, `globalIterateOfScale`, `globalIterate`, `localIterateOfScale`, and inductive `L²(μ)` membership |
| [`FedAvgMartingale.lean`](Papers/arxiv_2307_07406/FedAvgMartingale.lean) | Conditional unbiasedness, martingale-difference noise accumulation (`τ σ² / n`, `τ σ²`), and repaired weighted/symmetric second-moment bounds for client gradient sums |
| [`FedAvgDrift.lean`](Papers/arxiv_2307_07406/FedAvgDrift.lean) | Direct `L²` Minkowski + discrete Gronwall proofs of client trajectory and drift bounds (`noisyFedAvg_localGrad_sum_bound`, `noisyFedAvg_localGrad_sum_bound_paper`, `noisyFedAvg_clientDrift_bound`, `noisyFedAvg_clientDrift_bound_paper`) across all `0 ≤ η` with `η L E ≤ 1 / 2` |
| [`FedAvgOneStep.lean`](Papers/arxiv_2307_07406/FedAvgOneStep.lean) | Per-round expected descent inequality (`noisyFedAvg_oneStep_bound_of_scale`, `noisyFedAvg_oneStep_bound` for `c = η`, `noisyFedAvg_oneStep_bound_alg1` for `c = 1`) for all `η L E ≤ 1 / 2` |
| [`FedAvgConvergence.lean`](Papers/arxiv_2307_07406/FedAvgConvergence.lean) | `HasBoundedClientDissimilarity` and Remark 1 counterexample (`remark1_not_hasBoundedClientDissimilarity`), geometric round-sampling measure (`fedAvgRoundMeasure`, `fedAvgJointMeasure`) built on `ProbabilityTheory.stepWeightedMeasure`, client-gradient objective bound, and Theorem 2 convergence rates (`noisyFedAvg_convergence`, `noisyFedAvg_convergence_jointMeasure`, `noisyFedAvg_convergence_uniform_round_var`, `noisyFedAvg_convergence_alg1`) |
| [`SNRControl.lean`](Papers/arxiv_2307_07406/SNRControl.lean) | `downlinkSNR`, `uplinkSNR`, guarded SNR-to-variance bounds, uniform-variance bounds (`(284/3) L² ν_max²`), Corollary 2 `IsBigO` rates (`noisyFedAvg_coro_isBigO_with_init`, `noisyFedAvg_coro_isBigO`), higher-order SNR rates, and Section IV-A online SNR scaling schedule (`noisyFedAvg_snr_schedule_bound`, `noisyFedAvg_snr_schedule_noise_isLittleO`) using `ProbabilityTheory.sum_inv_succ_le_one_add_log` |
| [`NonVacuity.lean`](Papers/arxiv_2307_07406/NonVacuity.lean) | Two-dimensional (`EuclideanSpace ℝ (Fin 2)`) infinite-product (`Measure.infinitePi`) non-vacuity witnesses (`exists_nontrivial_noisySGDSystem`, `exists_nontrivial_noisyFedAvgSystem`) realized via `expectedSampleLoss` and `expectedSampleGrad`, jointly satisfying smoothness, heterogeneity (`¬ BCD`), active noises, `fedAvgMinRounds`, and SNR schedules |
| [`Counterexamples.lean`](Papers/arxiv_2307_07406/Counterexamples.lean) | Four infinite-product `NoisyFedAvgSystem` counterexamples documenting exact source discrepancies in `## Formalization Notes` |

## Scope & Mathematical Notes

- All mathematical theorems, definitions, algorithms, assumptions, remarks, and corollaries compiled in `root_one_column.tex` (with `defpack.tex`) are formalized in a real Hilbert space `H` (instantiated in `NonVacuity.lean` on `EuclideanSpace ℝ (Fin 2)`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Experimental plots and training-accuracy sections in Section V (MNIST/FMNIST/CIFAR-10/FEMNIST empirical figures) contain numerical evaluations rather than mathematical theorems; Figure 1 (`Noisy_FedAvg_diagram.pdf`) illustrates the three-stage noisy downlink/local-SGD/noisy-uplink pipeline formalized in `FedAvgSystem.lean`.
- Where the source text contains localized formula or algebraic discrepancies (documented with compiling counterexamples in `## Formalization Notes` and [`Counterexamples.lean`](Papers/arxiv_2307_07406/Counterexamples.lean)), both the faithful hypothesis-amended statement matching the paper's intended regime (`c = η`, `0 < σ ∨ f(w_0) = 0`) and the direct formulation under the literal Algorithm 1 / unconstrained hypotheses (`c = 1`, explicit initialization term, `1 + log K` schedule factor) are provided.
