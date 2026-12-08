# Payoff-Based Learning with Matrix Multiplicative Weights in Quantum Games (`arXiv:2311.02423v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Kyriakos Lotidis, Panayotis Mertikopoulos, Nicholas Bambos, and Jose Blanchet, *Payoff-based learning with matrix multiplicative weights in quantum games*, `arXiv:2311.02423v1`.

## Formalization Notes

All discrepancies below refer to the compiled LaTeX source of Kyriakos Lotidis, Panayotis Mertikopoulos, Nicholas Bambos, and Jose Blanchet, *Payoff-based learning with matrix multiplicative weights in quantum games*, `arXiv:2311.02423v1`. Every issue admits a clean formal repair and verified counterexample under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Joint Spectraplex Frobenius Diameter (`Appendix/App-Aux.tex:79-82`, `lem:diam`)

- **TeX claim:** Lemma A.1 asserts `‖X_p‖ ≤ 1` and `diam(𝒳) = 2 √N` in Frobenius norm (`Appendix/App-Aux.tex:81`, proof at `100-107`).
- **Actual value:** Because `X_p, X'_p ≽ 0` are positive semidefinite with trace `1`, we have `Tr(X_p X'_p) ≥ 0`, so `‖X_p - X'_p‖_F² = ‖X_p‖_F² + ‖X'_p‖_F² - 2 Tr(X_p X'_p) ≤ 2` rather than `4`. Consequently `diam(𝒳) = √(2 N)`, which is strictly smaller than `2 √N` whenever `N ≥ 1`.
- **Lean formalization:** `Papers.arxiv_2311_02423.norm_sub_le_sqrt_two_mul_card_of_mem_jointSpectraplex`, `Papers.arxiv_2311_02423.diam_jointSpectraplex` (`Metric.diam (jointSpectraplex d) = Real.sqrt (2 * Fintype.card ι)` when every `d i` is nontrivial), and counterexample `Papers.arxiv_2311_02423.diam_jointSpectraplex_ne_two_mul_sqrt_card`. (The looser upper bound `‖X - X'‖ ≤ 2 * √N` remains valid and is proved as `norm_sub_le_two_mul_sqrt_card_of_mem_jointSpectraplex`.)

### 2. Anchored Duality Gap vs. Nikaido–Isoda Saddle Gap (`Body/Prelims.tex:270-275`)

- **TeX claim:** `Body/Prelims.tex:270-275` defines the equilibrium-anchored gap `Gap_L(X) = L(X*_1, X_2) - L(X_1, X*_2)` and asserts that `Gap_L(X) = 0` iff `X` is a Nash equilibrium and `X` is an `ε`-Nash equilibrium iff `Gap_L(X) ≤ ε`.
- **Counterexamples:** Both characterizations hold for the full saddle-point / Nikaido–Isoda gap `sup_{P_1} L(P_1, X_2) - inf_{P_2} L(X_1, P_2)` (`saddleGap_eq_zero_iff_isNashEquilibrium`, `isEpsNashEquilibrium_of_saddleGap_le`), not for `anchoredGap` (nor is `saddleGap ≤ ε` necessary for `ε`-Nash; only `saddleGap ≤ 2 ε` holds in general). In qubit matching pennies (`matchingPenniesGame`), `(I/2, I/2)` is Nash while `X = (|0⟩⟨0|, I/2)` satisfies `anchoredGap Xstar X = 0` yet is not even `ε`-Nash for any `ε < 1`; likewise `(|0⟩⟨0|·3/4 + |1⟩⟨1|·1/4)` is `(3/4)`-Nash with `saddleGap > 3/4`.
- **Lean formalization:** Refutations `Papers.arxiv_2311_02423.exists_anchoredGap_eq_zero_not_isNashEquilibrium` and `Papers.arxiv_2311_02423.exists_isEpsNashEquilibrium_not_saddleGap_le`; full saddle-gap characterizations `saddleGap_eq_zero_iff_isNashEquilibrium`, `isEpsNashEquilibrium_of_saddleGap_le`, and `saddleGap_le_two_mul_of_isEpsNashEquilibrium`; and both anchored-gap and saddle-gap convergence theorems for `(MMW)`, `(2PE)`, and `(1PE)` (`O(T^{-1/2})` and `O(T^{-1/4})`).

### 3. Traceless Projection of Gradient Estimators (`Appendix/App-BMMW.tex:125,342`, `Appendix/App-General.tex:71`)

- **TeX claim:** The derivations equate the conditional expectation of the finite-difference gradient estimators on the tangent space `span(ℬ_p)` with the unprojected payoff gradient `V_p(X_t)` (`Appendix/App-BMMW.tex:125, 342`, `Appendix/App-General.tex:71`).
- **Counterexamples:** Because `ℬ_p` spans only the traceless Hermitian subspace `tangentSpace`, the estimator expectation projects onto `jointProjTraceless (V(X_t))` rather than `V(X_t)` itself. For a constant-payoff `2`-qubit game (`payoffObs ≡ 1`, so `L = 0`), `V_i(X) = I` has trace `2`, whereas both `(2PE)` and `(1PE)` estimators vanish identically, making the bias against raw `V(X)` strictly positive while the bias bound holds against `jointProjTraceless (V(X))`.
- **Lean formalization:** Exact expectations `avg_twoPointEst_eq_projTraceless_pivot` and `avg_onePointInnerAvg_eq_projTraceless_pivot`, projected bias bounds `TwoPointProcess.condExp_twoPoint_bias_le`, `OnePointProcess.condExp_bias_le_general`, `OnePointProcess.condExp_bias_le_two`, and counterexamples `exists_avgTwoPointEst_sub_raw_payoffGrad_gt` and `exists_constantPayoff_unprojected_bias_gt`.

### 4. Undefined `\maxnorm` Macro in Lemma D.1 (`Appendix/App-General.tex:15`, `Main.tex:1138`)

- **TeX issue:** Lemma D.1 (`Appendix/App-General.tex:15, 75, 228, 233`) displays a factor `\maxnorm` in the `N`-player bias bound `(1/2) D L N^{3/2} \maxnorm δ_t`, where `\maxnorm` is defined as empty (`Main.tex:1138`) and an inline source note (`Appendix/App-General.tex:73`) states that the squared maximum Frobenius norm over the spectraplex equals `1`.
- **Lean formalization:** Verified `‖X_p‖ ≤ 1` for all density matrices (`norm_player_le_one_of_mem_jointSpectraplex`), yielding the exact factor `1` in `OnePointProcess.condExp_bias_le_general` (`(1/2) * D * L * N^(3/2) * δ_t`).

### 5. Theorem 4 Proof Steps vs. Full Euclidean-Neighborhood Statement (`Body/GeneralGames.tex:31-60`, `Appendix/App-General.tex:129-360`)

- **TeX proof issues:**
  1. `Appendix/App-General.tex:132-134` claims that Bregman sublevel sets `U_ε = {X ∈ 𝒳 : D(X*, X) < ε}` form Euclidean/subspace neighborhoods of `X*` by continuity of `X ↦ D(X*, X)` at `X*`. However, variationally stable states are necessarily pure (`IsVariationallyStable.isPure_and_spectralGap`), and `D(X*, ·)` is discontinuous at any pure component on nontrivial Hilbert spaces: every open ball around `X*` inside the positive-definite interior contains points with arbitrarily large relative entropy (`not_mem_nhdsWithin_jointRealRelativeEntropy_sublevel`).
  2. `Appendix/App-General.tex:355-359` deduces `D(X*, X_{t_k}) → 0` from `X_{t_k} → X*`, which fails for the same discontinuity reason.
  3. The sampling-radius feasibility condition `0 < δ_t ≤ safetyRadius (d i)` required by Proposition 2 is omitted from `eq:params` (`Body/GeneralGames.tex:35-50`), and the proof's global series-smallness assumptions (`Appendix/App-General.tex:233, 257, 302`) are unnecessary once one shifts the tail index `T₀` and shrinks the initialization radius `r₀`.
- **Lean formalization:** Despite the discontinuity in `Appendix/App-General.tex:132-134` and `355-359`, Theorem 4's Euclidean-neighborhood conclusion (`Body/GeneralGames.tex:51-59`) holds as stated once Proposition 2's sampling-radius feasibility `δ_t ≤ safetyRadius (d i)` is included. The formalization proves both the discontinuity counterexamples (`exists_norm_sub_lt_and_lt_jointRealRelativeEntropy`, `not_mem_nhdsWithin_jointRealRelativeEntropy_sublevel`) and the full Euclidean-neighborhood Theorem 4 (`onePoint_variationalStability_local_attraction` with `∃ U ∈ 𝓝 Xstar`, and quantitative `onePoint_variationalStability_local_attraction_ball` with `∃ r₀ > 0`), by combining initial dual-perturbation stability (`exists_euclidean_init_radius_for_dual_perturbation`), spectral-gap trapping anchored at the top-eigenvector pure profile of the time-`T₀` dual iterate (`norm_mmwMap_sub_pure_le_of_rayleigh_gap`), pathwise drift summability, and the deterministic finite-excursion bridge (`tendsto_mmwPrimalSeq_of_summable_drift_and_cauchy_err`), instantiated by `exists_nontrivial_thm4_VS_witness`.

### 6. Realized Payoff-Observable vs. Expected-Payoff Boundedness in `(1PE)` (`Body/Prelims.tex:182`, `Appendix/App-BMMW.tex:370`, `Appendix/App-General.tex:89`)

- **TeX statement & derivation:** `Body/Prelims.tex:182` states the payoff bound `|u_i(X)| ≤ B` on expected payoffs, whereas the one-point estimator `(1PE)` in Algorithm 1 multiplies the sampling direction by the realized payoff observable `U_i(ω_t)`. In proving the second-moment bounds for Proposition 4(ii) (`Appendix/App-BMMW.tex:370`) and Lemma D.1(ii) (`Appendix/App-General.tex:89`), the derivations bound `U_i(ω_t)^2 ≤ B^2` by conflating the realized observable `U_i(ω_t)` with the expected payoff `u_i`.
- **Mathematical necessity:** Bounding expected payoffs `|u_i(X)| ≤ B` does not by itself bound realized payoff observables `|U_i(ω)| ≤ B` (for instance, opposite-sign outcomes can cancel in expectation), so uniform boundedness of realized observables is mathematically necessary for the `4 D^2 B^2 / δ_t^2` and `D^2 B^2 N / δ_t^2` second-moment bounds and the resulting Theorem 3 convergence rates. Every finite quantum game admits a finite realized-observable bound (`QuantumGame.exists_payoff_bounds`).
- **Lean formalization:** Proposition 4(ii) (`OnePointProcess.condExp_norm_sq_le_two`), Lemma D.1(ii) (`OnePointProcess.condExp_norm_est_sq_le_general`, `OnePointProcess.condExp_norm_sq_le_general`), and Theorem 3 (`onePoint_expected_anchoredGap_le`, `onePoint_expected_anchoredGap_tuned_le`, `onePoint_expected_saddleGap_le`, `onePoint_expected_saddleGap_tuned_le`) explicitly assume the realized-observable bound `hB : ∀ i ω, |G.payoffObs i ω| ≤ B`.

## Source & Attribution

- **Title**: *Payoff-based learning with matrix multiplicative weights in quantum games*
- **Author(s)**: Kyriakos Lotidis, Panayotis Mertikopoulos, Nicholas Bambos, Jose Blanchet
- **Copyright**: Copyright © 2023 Kyriakos Lotidis, Panayotis Mertikopoulos, Nicholas Bambos, Jose Blanchet (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.02423 (`arXiv:2311.02423v1`); arXiv cs.GT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Notes

Every compiled mathematical definition, lemma, proposition, algorithm, and theorem in `arXiv:2311.02423v1` (across `Body/Prelims.tex`, `Body/MMW.tex`, `Body/Estimates.tex`, `Body/BMMW.tex`, `Body/GeneralGames.tex`, and `Appendix/App-{Aux,Estimates,BMMW,General}.tex`) is formalized unconditionally under standard Lean axioms. Six discrepancies and necessary clarifications between compiled TeX statements/proofs and the formalization are documented in `## Formalization Notes` alongside explicit Lean counterexamples and repaired proofs.

The compiled TeX also includes empirical numerical experiment descriptions (`Body/Numerics.tex`, `Appendix/App-Simulations.tex`, and plot figures `fig:gap`, `fig:traj`, `fig:gaps`), which contain no mathematical claims requiring formalization.

## Module Map

- **`PaperLib.InformationTheory.QuantumEntropy.Pinsker`**: paper-independent matrix quantum Pinsker inequality `(1/2) * ‖ρ - σ‖^2 ≤ realRelativeEntropy ρ σ` (`Lemma A.2` component), diameter bounds, Bregman 3-point identity, and Gibbs/MMW mirror-step inequality.
- **`Papers.arxiv_2311_02423.Defs`**: pure states, `tensorProfile`, `JointMatrix`, `spectraplex`, `jointSpectraplex`, `tangentSpace`, orthogonal traceless projection `projTraceless`/`jointProjTraceless`, Frobenius diameter (`Lemma A.1`, `lem:diam`) and its refutation of `2 * √N`, `QuantumGame`, Born-rule payoffs, gradients, Nash equilibria, Debreu existence, variational stability (`eq:VS`), and zero-sum duality gaps (`anchoredGap`, `saddleGap`).
- **`Papers.arxiv_2311_02423.SpectraplexBasis`**: classical `IWE` (`eq:IWE`), traceless Hermitian orthonormal basis (`Proposition 1`, `prop:basis`), reference state `refMatrix`, `safetyRadius`, pivot adjustment `pivotMatrix` (`Proposition 2`, `prop:adjustment`), and norm bounds.
- **`Papers.arxiv_2311_02423.MirrorStep`**: multilinear Taylor/Lipschitz/smoothness payoff bounds, `jointRealRelativeEntropy`, joint Pinsker (`Lemma A.2`, `lem:strong-conv`), `mmwMap`/`jointMmwMap`, mirror sequences `mmwDualSeq`/`mmwPrimalSeq`, `ergodicAvg`, and template inequality (`Lemma 1`, `lem:template`).
- **`Papers.arxiv_2311_02423.FullInfoMMW`**: full-information `(MMW)` convergence rate (`Theorem 1`, `thm:JW`), non-trivial `matchingPenniesGame` witness, and Prelims duality-gap counterexamples (`Body/Prelims.tex:270-275`).
- **`Papers.arxiv_2311_02423.TwoPointEst`**, **`TwoPointProcess`**, **`TwoPointBandit`**: two-point finite-difference estimator `(2PE)`, mixed-payoff conditional bounds (`Proposition 3`, `prop:2point`), `canonicalTwoPointProcess`, traceless-projection counterexample, and `O(T^{-1/2})` zero-sum rates (`Theorem 2`, `thm:2point`, anchored & saddle gaps) with concrete witness.
- **`Papers.arxiv_2311_02423.OnePointBandit`**, **`OnePointMartingale`**, **`OnePointConvergence`**, **`OnePointWitness`**: one-point bandit estimator `(1PE)` and `OnePointProcess` realization (`Algorithm 1`, `alg:B-SPSA`), `N`-player conditional bounds (`Lemma D.1`, `lem:general-statistics`), 2-player bounds (`Proposition 4`, `prop:1point`), `O(T^{-1/4})` zero-sum rates (`Theorem 3`, `thm:1point`, anchored & saddle gaps), trace-projection counterexample, and concrete witness.
- **`Papers.arxiv_2311_02423.VariationalStability`**, **`BregmanStability`**, **`SpectralTrapping`**, **`GeneralGamesMartingale`**, **`GeneralGames`**, **`GeneralGamesWitness`**: relative-entropy discontinuity counterexamples (`not_mem_nhdsWithin_jointRealRelativeEntropy_sublevel`), pure-state and spectral-gap characterization of variational stability (`IsVariationallyStable.isPure_and_spectralGap`), Bregman sublevel characterization and deterministic finite-excursion convergence (`tendsto_mmwPrimalSeq_of_summable_drift_and_cauchy_err`), Rayleigh spectral-gap trapping (`exists_top_eigenvector_of_mmwMap_sub_pure_lt`, `norm_mmwMap_sub_pure_le_of_rayleigh_gap`, `exists_euclidean_init_radius_for_dual_perturbation`), `N`-player one-point `L²` martingale and noise bounds, full Euclidean-neighborhood local high-probability attraction (`Theorem 4`, `thm:VS`), and a nontrivial 2-qubit coordination-game witness (`exists_nontrivial_thm4_VS_witness`).
- **`Papers.arxiv_2311_02423`** (`Papers/arxiv_2311_02423/`): root umbrella re-exporting all 17 paper modules.

## Formal Correspondence

| Compiled TeX Item | TeX Location | Formal Declaration(s) in `Papers.arxiv_2311_02423` |
|---|---|---|
| Defs: Pure states, density matrices, `JointMatrix`, `QuantumGame` | `Body/Prelims.tex:46-248` | `pureStateDensity`, `tensorProfile`, `spectraplex`, `jointSpectraplex`, `QuantumGame`, `bornProb`, `expectedPayoff`, `payoffGrad`, `IsNashEquilibrium`, `exists_isNashEquilibrium` |
| Zero-sum minimax & duality gaps | `Body/Prelims.tex:258-276` | `QuantumGame.IsZeroSum`, `loss`, `anchoredGap`, `saddleGap`, `saddleGap_eq_zero_iff_isNashEquilibrium` |
| Theorem 1 (`thm:JW`, `eq:rate-JW`) | `Body/MMW.tex:61-71` | `QuantumGame.IsZeroSum.anchoredGap_ergodicAvg_fullMMW_le`, `saddleGap_ergodicAvg_fullMMW_le`, `isEpsNashEquilibrium_ergodicAvg_fullMMW` |
| Classical IWE (`eq:IWE`) | `Body/Estimates.tex:30-70` | `classicalIWE`, `classicalIWE_unbiased` |
| Proposition 1 (`prop:basis`) | `Body/Estimates.tex:177-185` | `samplingBasisVec`, `samplingBasis`, `sum_re_trace_smul_samplingBasisVec_eq_projTraceless` |
| Proposition 2 (`prop:adjustment`) | `Body/Estimates.tex:208-216` | `refMatrix`, `safetyRadius`, `pivotMatrix`, `pivotMatrix_mem_spectraplex`, `pivotMatrix_add_smul_mem_spectraplex` |
| Theorem 2 (`thm:2point`, `eq:rate-2point`) | `Body/BMMW.tex:51-65` | `twoPoint_expected_anchoredGap_le`, `twoPoint_expected_anchoredGap_tuned_le`, `twoPoint_expected_saddleGap_le`, `twoPoint_expected_saddleGap_tuned_le` |
| Lemma 1 (`lem:template`, `eq:template`) | `Body/BMMW.tex:94-115` | `jointRealRelativeEntropy_jointMmwMap_add_le`, `jointRealRelativeEntropy_mmwPrimalSeq_succ_le` |
| Proposition 3 (`prop:2point`) | `Body/BMMW.tex:120-135` | `TwoPointProcess.condExp_twoPoint_bias_le`, `TwoPointProcess.condExp_twoPoint_norm_sq_le` |
| Algorithm 1 (`alg:B-SPSA`) | `Body/BMMW.tex:174-202` | `onePointEst`, `OnePointProcess`, `exists_onePointProcess` |
| Proposition 4 (`prop:1point`) | `Body/BMMW.tex:206-222` | `OnePointProcess.condExp_bias_le_two`, `OnePointProcess.condExp_norm_sq_le_two` |
| Theorem 3 (`thm:1point`) | `Body/BMMW.tex:228-242` | `onePoint_expected_anchoredGap_le`, `onePoint_expected_anchoredGap_tuned_le`, `onePoint_expected_saddleGap_le`, `onePoint_expected_saddleGap_tuned_le` |
| Variational Stability (`eq:VS`) & Theorem 4 (`thm:VS`, `eq:params`, `eq:attract`) | `Body/GeneralGames.tex:14-60` | `QuantumGame.IsVariationallyStable`, `IsVariationallyStable.isPure_and_spectralGap`, `onePoint_variationalStability_local_attraction`, `onePoint_variationalStability_local_attraction_ball` |
| Lemma A.1 (`lem:diam`) | `Appendix/App-Aux.tex:79-82` | `norm_player_le_one_of_mem_jointSpectraplex`, `diam_jointSpectraplex` (exact `√(2 N)`), `diam_jointSpectraplex_ne_two_mul_sqrt_card` |
| Lemma A.2 (`lem:strong-conv`, `eq:strong-conv`) | `Appendix/App-Aux.tex:125-132` | `half_norm_sub_sq_le_jointRealRelativeEntropy` |
| Lemma D.1 (`lem:general-statistics`) | `Appendix/App-General.tex:7-24` | `OnePointProcess.condExp_bias_le_general`, `OnePointProcess.condExp_norm_est_sq_le_general` |
