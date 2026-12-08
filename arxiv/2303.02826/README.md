# Quickest Change Detection in Statistically Periodic Processes (`arXiv:2303.02826v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, lemmas, theorems, multistream remark, and
parametric statistical models in `arXiv:2303.02826v1`, verified under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) with no additional axioms or megatheorems.

## Formalization Notes

All notes below refer to the compiled source `main.tex` of `arXiv:2303.02826v1` (*"Quickest Change
Detection in Statistically Periodic Processes with Unknown Post-Change Distribution"* by Yousef
Oleyaeimotlagh, Taposh Banerjee, Ahmad Taha, and Eugene John). Each clarified hypothesis is paired
with a concrete probability counterexample proved under standard Lean axioms in
`Papers/arxiv_2303_02826/Counterexamples.lean` and
`Papers/arxiv_2303_02826/MultislotCounterexamples.lean`.

---

### 1. Finite Prior Entropy When `d = 0` in Theorem 2.3 (, `main.tex:278–312`)

- **Compiled source statement (`arXiv:2303.02826v1`, `main.tex:278–312`)**:
  Equation `\eqref{eq:priortail}` assumes `lim_{n → ∞} (log P(ν > n)) / n = -d` with `d ≥ 0`, and
  Theorem 2.3 states that if `0 < I < ∞`, then the single-threshold periodic
  Shiryaev stopping rule `τ*` with `A_1 = ⋯ = A_T = 1 - α` satisfies `τ* ∈ C_α` and
  `E^{π,G}[(τ* - ν)^+] = (|log α| / (I + d))(1 + o(1))` as `α → 0`.
- **Formalization note**:
  When `d > 0` (including every geometric prior `π = Geom(ρ)`), exponential tail decay
  `lim_{n → ∞} (log P(ν > n)) / n = -d` automatically implies finite prior entropy
  `∑_{n=1}^∞ π_n |log π_n| < ∞` (proved as `hasFinitePriorEntropy_of_hasPriorTailRate_pos` in
  `Multislot.lean`, yielding the unmodified positive-rate statement
  `singleThresholdShiryaev_asymptotic_optimality_of_pos_rate` in `MixtureShiryaev.lean`).
  At the boundary `d = 0`, however, `lim_{n → ∞} (log P(ν > n)) / n = 0` permits heavy-tailed priors
  with `∑_{n=1}^∞ π_n |log π_n| = ∞` (cf. condition `(A2)` later introduced in Section 4.2 at
  `main.tex:1178`, and Tartakovsky, Nikiforov, and Basseville, *Sequential Analysis: Hypothesis
  Testing and Changepoint Detection*, 2014). Without finite prior entropy at `d = 0`, averaging the
  per-change-point threshold `log((1 - α) / (α π_k))` over `k` can cause the unconditional average
  detection delay to grow faster than any constant multiple of `|log α| / I`.
- **Lean resolution & counterexample**:
  - `singleThresholdShiryaev_asymptotic_optimality` (`MixtureShiryaev.lean`) includes
    `HasFinitePriorEntropy π`, while `singleThresholdShiryaev_asymptotic_optimality_of_pos_rate`
    (`MixtureShiryaev.lean`) deduces it automatically whenever `0 < d`.
  - `quarterSingleThresholdShiryaev_not_optimal` and
    `exists_priorTailRate_zero_not_singleThresholdShiryaev_optimal` (`Counterexamples.lean`) exhibit
    positive binary densities on `Bool` (`T = 1`, `0 < I < ∞`) and the prior with tail
    `P(ν > n) = √(log 2 / log(n + 2))` satisfying `d = 0` and infinite prior entropy, proving that
    `τ* ∈ C_α` holds for all `α ∈ (0, 1)` while `E^{π,G}[(τ* - ν)^+]` strictly exceeds
    `2 |log α| / (I + 0)` for all `α ∈ (0, 10^{-16})`, giving a counterexample to asymptotic equivalence to
    `|log α| / (I + 0)`.

---

### 2. Strict Positivity `p_S > 0` of Mixing Weights in Theorem 4.4 (, `main.tex:1105, 1400–1410`)

- **Compiled source statement (`arXiv:2303.02826v1`, `main.tex:1105, 1400–1410`)**:
  Section 4.1 (`main.tex:1105`) specifies the mixing distribution on `𝒮` via the weak inequality
  `p_S ≥ 0, ∀ S ∈ 𝒮` and `∑_{S ∈ 𝒮} p_S = 1`. Theorem 4.4 asserts that for each
  `S ∈ 𝒮`, `P^S_π(τ_mps < ν) ≤ α` and `E^S_π[τ_mps - ν | τ_mps ≥ ν] ≤ (|log α| / (I_S + d))(1 + o(1))`.
- **Formalization note**:
  While the false-alarm bound `P^S_π(τ_mps < ν) ≤ α` holds for arbitrary nonnegative weights
  `p_S ≥ 0` (`mps_falseAlarmProb_le`), step `\eqref{thm2_2}`–`\eqref{thm2_3}` of the delay proof
  (`main.tex:1455–1480`) lower-bounds `R_{k+n}` by the `S`-th mixture summand, takes `log(p_S)`,
  and uses `|log(p_S) / n| < ε / 4`. If `p_S = 0` for an active slot set `S ∈ 𝒮`, `R_n` puts zero
  weight on `S` and can ignore observations in slots belonging to `S`.
- **Lean resolution & counterexample**:
  - `mps_condDetectionDelay_upper_bound` (`MixtureShiryaev.lean`) adds the explicit hypothesis
    `0 < p S` for the target slot set `S ∈ 𝒮`.
  - `degenerateSlotMixing_not_mps_optimal` and `exists_zero_mixingWeight_not_mps_optimal`
    (`MultislotCounterexamples.lean`) construct `T = 2` positive binary densities on `Bool` with
    `f_i ≠ g_i`, `(M1)`, and `(V1)`, geometric prior `ρ = 1 / 2` satisfying `(A1)` and `(A2)`, and
    `𝒮 = {{0}, {1}}` with `p {0} = 1` and `p {1} = 0`, proving that at `S = {1} ∈ 𝒮` the MPS
    conditional detection delay strictly exceeds `(1 + 1 / 10) |log α| / (I_S + d)` for all
    sufficiently small `α > 0`.

---

### 3. Nonempty Active Slot Set `S ≠ ∅` in Theorems 4.2 and 4.4 (, , `main.tex:1076, 1214–1222, 1400–1410`)

- **Compiled source statement (`arXiv:2303.02826v1`, `main.tex:1071–1077, 1214–1222, 1400–1410`)**:
  Section 4 (`main.tex:1071–1077`) allows arbitrary `𝒮 ⊂ 2^{{1,…,T}}`, illustrating it with the
  cardinality-bounded family `𝒮 = {S : |S| ≤ m}`, and states Theorems 4.2 and 4.4 for every
  `S ∈ 𝒮` under `(M1)`, `(V1)`, `(A1)` (`d ≥ 0`), and `(A2)`.
- **Formalization note**:
  In Section 2.1 (`\eqref{eq:diffpdfassum}`, `main.tex:148`), a change-point law requires post-change
  densities to differ from pre-change densities in at least one slot, and Theorem 2.3 (`main.tex:298`,
  invoked in the proof of Theorem 4.2 at `main.tex:1224`) requires positive information number
  `0 < I < ∞`. For the multislot family `g_S` (`\eqref{eq:gSslotdensity_1}`), `g_{S,i} ≠ f_i` for
  some `i` (equivalently `0 < I_S` under `(M1)`) holds if and only if `S` is nonempty; however,
  `{S : |S| ≤ m}` literally contains `S = ∅`, for which `g_∅ = f` and `I_∅ = 0`. When `d = 0`,
  `I_∅ + d = 0` leaves the asymptotic rate `|log α| / (I_S + d)` with a zero denominator while the
  MPS conditional detection delay grows polynomially in `α^{-1}` rather than logarithmically.
- **Lean resolution & counterexample**:
  - `multislot_condDetectionDelay_lower_bound` (`Multislot.lean`) and
    `mps_condDetectionDelay_upper_bound` (`MixtureShiryaev.lean`) include `S.Nonempty` (whereas
    Lemma 4.1 `tendsto_multislotLLR_avg_ae` and Lemma 4.3
    `summable_prior_mul_multislotCompleteConvGamma` hold for all `S`, including `S = ∅`).
  - `emptySlotSet_not_multislot_optimal` and `exists_emptySlotSet_not_multislot_optimal`
    (`MultislotCounterexamples.lean`) instantiate `T = 1` positive binary densities on `Bool`
    satisfying `f_i ≠ g_i`, `(M1)`, and `(V1)`, the inverse-square tail prior satisfying `(A1)` with
    `d = 0` and `(A2)` finite entropy, and uniform positive mixing `p = 1 / 2` on
    `𝒮 = {S : |S| ≤ 1} = {∅, {0}}`, proving that at `S = ∅ ∈ 𝒮` one has `I_∅ = 0` while the MPS
    conditional detection delay satisfies `≥ (3 / 8)(⌊α^{-1/3}⌋ - 2)` on `(0, 1 / 8)` and diverges
    to `⊤` as `α → 0⁺`.

## Source & Attribution

- **Title**: *Quickest Change Detection in Statistically Periodic Processes with Unknown Post-Change Distribution*
- **Author(s)**: Yousef Oleyaeimotlagh, Taposh Banerjee, Ahmad Taha, Eugene John
- **Copyright**: Copyright © 2023 Yousef Oleyaeimotlagh, Taposh Banerjee, Ahmad Taha, Eugene John (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.02826 (`arXiv:2303.02826v1`); arXiv stat.ME (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Overview

All declarations live inside `namespace Papers.arxiv_2303_02826` and are exported via
`Papers/arxiv_2303_02826/`. Every mathematical definition, intermediate lemma, theorem, and
remark in Sections 2–4 of `arXiv:2303.02826v1`, together with the parametric statistical models in
Sections 5.1–5.4, is formalized and proved under standard Lean axioms:

- **Section 2.1–2.2 (Bayesian periodic QCD & known post-change law)**:
  - Definition 2.1 (`IsIPID`, `IsIPIDWithLaw`, `isIPID_iff_exists_isIPIDWithLaw`): independent and
    periodically identically distributed processes on canonical infinite product trajectory spaces
    `ℕ → 𝒳` (`MeasureTheory.Measure.infinitePi`), filtration `obsFiltration 𝒳`, change-point
    product laws `preChangeLaw` and `changePointLaw`, and period-averaged Kullback–Leibler
    divergence `periodicKLDiv` (`InformationTheory.klDiv`).
  - Theorem 2.2 (`exists_periodicThresholds_optimal` and `bayesianShiryaevRisk_eq_shiryaevPOMDPRisk`
    in `PeriodicShiryaev.lean`): geometric-prior posterior recursion `shiryaevBelief`, equivalence
    between the relaxed Bayesian risk and the periodic POMDP objective, and dynamic-programming
    existence of optimal `T`-periodic stopping thresholds via Bellman contraction.
  - Theorem 2.3 (`singleThresholdShiryaev_asymptotic_optimality` and
    `singleThresholdShiryaev_asymptotic_optimality_of_pos_rate` in `MixtureShiryaev.lean`):
    false-alarm validity at threshold `1 - α` and first-order asymptotic Bayesian optimality
    `~ |log α| / (I + d)` as `α → 0⁺` (see `## Formalization Notes` Item 1 for the `d = 0` finite-entropy
    clarification).
  - Lemmas 2.4–2.5 (`optimal_constrained_of_optimal_relaxed`,
    `tendsto_falseAlarmProb_zero_of_optimal_relaxed`,
    `tendsto_toReal_falseAlarmProb_zero_of_optimal_relaxed` in `PeriodicShiryaev.lean`):
    Lagrangian-to-constrained optimality transfer and vanishing false-alarm probability as
    `λ_f → ∞`.
- **Section 2.3 (Robust periodic QCD under unknown post-change law)**:
  - Definition 2.6 (`StochasticallyDominatesLaw`, `IsStochasticallyBoundedBy` in
    `RobustDetection.lean`): upper-tail stochastic dominance on `ℝ` (bridged to
    `ProbabilityTheory.IsStochasticallyDominated` and reversed CDF order) and stochastic
    boundedness of `T`-periodic uncertainty families by a least favorable law (LFL).
  - Theorem 2.7 (`robust_periodicShiryaev_minimax_optimal` and
    `exists_robust_periodicShiryaev_minimax_optimal` in `RobustDetection.lean`): coordinatewise
    quantile-coupling monotonicity on product spaces, conditional and unconditional post-change
    delay maximality at the LFL, and exact minimax optimality over `falseAlarmClass`.
- **Section 3 (Quickest joint change detection and fault isolation)**:
  - Theorem 3.1 (`periodicCusum_arl_ge` and `periodicCusum_asymptotic_optimality` in
    `PeriodicCusum.lean`): Periodic-CUSUM (`ProbabilityTheory.cusumProcess`), pre-change ARL bound
    `E_∞[τ_c] ≥ β` at `A = log β`, and first-order Lorden minimax optimality `~ log β / I_{10}`.
  - Theorem 3.2 (`jointIsolation_admissible`, `jointIsolation_asymptotic_optimality`,
    `windowJointIsolation_admissible`, `windowJointIsolation_asymptotic_optimality`, and
    `liminf_window_div_log_gt` in `JointIsolation.lean` and `IsolationOptimality.lean`):
    finite-sample ARL and misclassification bounds via Shiryaev–Roberts optional stopping,
    admissibility in `C_β` at `A = log(4 M β)`, and first-order multi-class Lorden minimax
    optimality `~ log β / I*` for both the unwindowed GLR rule and window-limited rules satisfying
    `liminf_{β → ∞} L_β / log β > 1 / I*`.
  - Remark 1 (`multistream_minIsolationKLDiv_eq` and `multistream_jointIsolation_optimality` in
    `MultistreamWavelet.lean`): extension to `M` independent streams on `(Fin M → 𝒳)` when a single
    stream changes law post-change.
- **Section 4 (Multislot quickest change detection)**:
  - Lemma 4.1 (`tendsto_multislotLLR_avg_ae` in `Multislot.lean`): post-change strong law of large
    numbers for multislot log-likelihood ratios toward `I_S`.
  - Theorem 4.2 (`multislot_condDetectionDelay_lower_bound` in `Multislot.lean`): universal
    asymptotic conditional delay lower bound `(1 - ε) |log α| / (I_S + d)` over `falseAlarmClass`.
  - Lemma 4.3 (`multislotCompleteConvGamma_lt_top` and
    `summable_prior_mul_multislotCompleteConvGamma` in `Multislot.lean`): `T`-periodicity and
    prior-weighted finiteness of the multislot complete-convergence series, proved via the general
    Hsu–Robbins complete convergence theorem in
    `PaperLib/Probability/Independence/HsuRobbins.lean`.
  - Theorem 4.4 (`mps_falseAlarmProb_le` and `mps_condDetectionDelay_upper_bound` in
    `MixtureShiryaev.lean`): universal false-alarm validity `P^S_π(τ_mps < ν) ≤ α` at
    `A = (1 - α) / α` and first-order conditional delay optimality `~ |log α| / (I_S + d)` (see
    `## Formalization Notes` Items 2–3 for `p_S > 0` and nonempty `S`).
- **Section 5 (Parametric benchmark models vs. empirical data)**:
  - The four parametric probability models in Section 5 are formalized and proved to satisfy all
    hypotheses of their respective optimality theorems: the `T = 288` periodic-Poisson traffic model
    (`periodicCusum_poissonTraffic_288_optimality`), the `T = 25` five-block sinusoidal Gaussian
    multislot model (`sinusoidalGaussian_multislot_model_valid`), the `T = 100` alternating `±1`
    rectangular Gaussian LFL family (`rectangularGaussian_robust_minimax_optimal`), and the
    `T = 100, M = 3` four-class Mexican-hat (Marr) wavelet Gaussian isolation model
    (`marrWavelet_jointIsolation_optimality`).
  - Empirical data ingestion, FFT heartbeat resampling, and experimental sample-path plots on
    external PeMS highway CSV logs (Section 5.1) and MIT-BIH PhysioNet ECG patient-208 recordings
    (Section 5.4.1–5.4.4) are empirical demonstrations rather than mathematical propositions and are
    outside formal theorem scope.

### Statement Discrepancies (`## Formalization Notes`)

Three minor hypothesis clarifications relative to the literal text of `arXiv:2303.02826v1` are
documented in `## Formalization Notes` alongside concrete probability counterexamples in
`Counterexamples.lean` and `MultislotCounterexamples.lean`:

1. When the prior tail rate is `d = 0` in Theorem 2.3, the single-threshold
   Shiryaev upper bound requires finite prior entropy `∑_{n ≥ 1} π_n |log π_n| < ∞` (automatic
   whenever `d > 0`; counterexample: `quarterSingleThresholdShiryaev_not_optimal`).
2. In Theorem 4.4, the conditional delay upper bound at `S ∈ 𝒮` requires strict
   positivity `p_S > 0` of the mixing weight rather than `p_S ≥ 0` (counterexample:
   `degenerateSlotMixing_not_mps_optimal`).
3. In Theorems 4.2 and 4.4, active slot subsets
   `S ∈ 𝒮` must be nonempty (`S ≠ ∅`, matching `g_{S,i} ≠ f_i` for some `i` and `I_S > 0`), e.g.
   `1 ≤ |S| ≤ m` rather than `|S| ≤ m` when `d = 0` (counterexample:
   `emptySlotSet_not_multislot_optimal`).

## Module Layout

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2303_02826/` | Top-level umbrella re-exporting all modules for `arXiv:2303.02826v1` |
| `Papers/arxiv_2303_02826/Defs.lean` | I.p.i.d. carriers, periodic KL divergence, filtration, change-point laws, Bayesian metrics |
| `Papers/arxiv_2303_02826/PeriodicShiryaev.lean` | Posterior belief recursion, POMDP equivalence, Theorem 2.2, Lemmas 2.4–2.5 |
| `Papers/arxiv_2303_02826/RobustDetection.lean` | Stochastic dominance, Definition 2.6, Theorem 2.7, Section 5.3 Gaussian LFL model |
| `Papers/arxiv_2303_02826/PeriodicCusum.lean` | Lorden delay, Periodic-CUSUM, Theorem 3.1, Section 5.1 `T = 288` Poisson model |
| `Papers/arxiv_2303_02826/JointIsolation.lean` | Multi-class GLR and windowed isolation rules, `I*`, uniform conditional LLR bounds |
| `Papers/arxiv_2303_02826/IsolationOptimality.lean` | Finite-sample ARL/isolation bounds and Theorem 3.2 asymptotic minimax optimality |
| `Papers/arxiv_2303_02826/MultistreamWavelet.lean` | Remark 1 multistream extension and Section 5.4 Mexican-hat wavelet Gaussian model |
| `Papers/arxiv_2303_02826/Multislot.lean` | Multislot densities, MPS rule, Lemma 4.1, Theorem 4.2, Lemma 4.3 complete convergence |
| `Papers/arxiv_2303_02826/MixtureShiryaev.lean` | Theorem 4.4 MPS optimality, Theorem 2.3 single-threshold Shiryaev, Section 5.2 model |
| `Papers/arxiv_2303_02826/Counterexamples.lean` | Counterexample for Theorem 2.3 at `d = 0` without finite prior entropy |
| `Papers/arxiv_2303_02826/MultislotCounterexamples.lean` | Counterexamples for Theorem 4.4 at `p_S = 0` and at `S = ∅` |
