# Non-Myopic Sensor Control for Target Search and Track Using a Sample-Based GOSPA Implementation

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Marcel Hernandez, Ángel F. García-Fernández, and Simon Maskell,
*"Non-Myopic Sensor Control for Target Search and Track Using a Sample-Based GOSPA Implementation"*
(`arXiv:2308.07088`), based on `arXiv_manuscript_Oct_2023.tex`
(arXiv math.OC, submitted August 14, 2023).

## Formalization Notes

Compiled source analyzed: `arXiv_manuscript_Oct_2023.tex` (`arXiv:2308.07088`).

All discrepancies below occur in the compiled manuscript under its standing hypotheses. Each item includes a machine-checked counterexample on canonical Euclidean/probability-measure carriers and a sharp amended theorem in `Papers/arxiv_2308_07088/Errata.lean`.

1. **Section 4.4, line `545` — Prose inversion of `λ_t / γ_t`**
   - **Compiled claim**: Line `545` states that summing eq. `(541)` over `i = 1, ..., n` shows that `λ_t / γ_t` gives *"the posterior probability that a target is not present"*.
   - **Details**: Summing `p(x_i | z_{1:t}, a_{1:t}) = λ_t w_{1:t}^i / γ_t` over `i = 1, ..., n` yields `λ_t / γ_t = 1 - p(x_0 | z_{1:t}, a_{1:t})`, which is the posterior probability that a target **is** present.
   - **Counterexample and formalization**: `erratum_line545_counterexample` (`r = 4/5`, `n = 2`, `w = ![4/5, 1/5]`, unit likelihood: `λ_t / γ_t = 4/5 ≠ 1/5 = p(x_0 | z_{1:t}, a_{1:t})`) and `erratum_line545_repair` (`lambdaNorm r w lik / gammaNorm r w lik = 1 - postProb r w lik none`; also proved in `lambdaNorm_div_gammaNorm_eq_one_sub_postProb_none`).

2. **Section 4.4, eq. `(592)` — Misplaced closing parenthesis**
   - **Compiled claim**: Lines `590–592` write `(1 - i_d(x_i, \hat{X}_e) c^2)` inside the sum for `\text{MS-GOSPA}(\hat{X}_t = \hat{X}_e; z_{1:t}, a_{1:t})`.
   - **Details**: When parsed literally as `1 - i_d(x_i, \hat{X}_e) c^2` instead of `(1 - i_d(x_i, \hat{X}_e)) c^2`, every target hypothesis contributes an additive offset `(1 - c^2) p(x_i | z_{1:t}, a_{1:t})`, shifting the total by `(1 - c^2)(1 - p(x_0 | z_{1:t}, a_{1:t}))` (and allowing negative MS-GOSPA values).
   - **Counterexample and formalization**: `erratum_eq592_defect_formula`, `erratum_eq592_counterexample` (`c = 5`, `r = 4/5`, `w = ![4/5, 1/5]`, `x_0 = (1, 1)`, `x_1 = (11, 6)` in `ℝ²`: literal eq. `(592)` evaluates to `-19/2`, whereas the true MS-GOSPA is `97/10`), and `erratum_eq592_repair` (`msGospa_hypMeasure_xHatE_sum`).

3. **Section 4.4, eqs. `(610)` and `(620)–(622)` — Missing truncated-weight factor in `\hat{\mathcal{V}}_l(x)`**
   - **Compiled claim**: Eqs. `(620)–(622)` define `\hat{\mathcal{V}}_l(x) = \mathcal{E}_{\underline{w}_{1:t}}[x(l)^2] + \mathcal{E}_{w_{1:t}}[x(l)]^2 - 2\mathcal{E}_{\underline{w}_{1:t}}[x(l)]\mathcal{E}_{w_{1:t}}[x(l)]` (with `\underline{w}_{1:t}^i = w_{1:t}^i i_d(x_i, \hat{X}_e)`), omitting the factor `\sum_{i=1}^n \underline{w}_{1:t}^i` on the middle squared-mean term `\mathcal{E}_{w_{1:t}}[x(l)]^2`.
   - **Details**: Because `\sum_{i=1}^n \underline{w}_{1:t}^i = 1 - T_{w_{1:t}}(\hat{X}_e) < 1` whenever at least one positive-weight particle lies beyond the cutoff `c`, omitting this weight inflates `\hat{\mathcal{V}}_l(x)` by `T_{w_{1:t}}(\hat{X}_e) \cdot \mathcal{E}_{w_{1:t}}[x(l)]^2` and breaks eq. `(610)` whenever `\hat{X}_e ≠ 0`.
   - **Counterexample and formalization**: `erratum_eq620_excess_formula`, `erratum_eq620_total_excess`, `erratum_eq620_counterexample` (`c = 5`, `r = 4/5`, `w = ![4/5, 1/5]`, `x_0 = (1, 1)`, `x_1 = (11, 6)` in `ℝ²`: literal eq. `(610)/(620)` gives `589/50 ≠ 97/10`), and `erratum_eq620_repair` (`msGospa_hypMeasure_xHatE_coord_two`, `crossCovCoord`).

4. **Section 6.2.2, eq. `(1175)` and Section 6.3, eq. `(1274)` — Outer index `x_i` inside inner sum over `\underline{i}`**
   - **Compiled claim**: Eq. `(1175)` writes `p(x_i | z_1^{ij}(m)) Pr(s_2 = \underline{m} | x_{\underline{i}}, a_2)` inside `\sum_{\underline{i}=0}^n`, and eq. `(1274)` writes `p(x_i | z_1^{ij}(m), x_i ≠ x_0) Pr(s_2 = \underline{m} | x_{\underline{i}}, a_2)` inside `\sum_{\underline{i}=1}^n`.
   - **Details**: Under total probability over the second time step, the inner hypothesis probability must be indexed by the inner summation variable `x_{\underline{i}}` rather than the outer conditioning hypothesis `x_i`; otherwise the inner sum fails to average against the conditional posterior whenever `p(x_i | z_1) ≠ p(x_{\underline{i}} | z_1)`.
   - **Counterexample and formalization**: `erratum_eq1175_counterexample` (weights `1/3, 2/3` on `Option (Fin 1)` with `o_{outer} = none`: `2/3 ≠ 1`) and `erratum_eq1175_repair` (`condAmmsGospa_eq_sum`); `erratum_eq1274_counterexample` (weights `![1/4, 3/4]` on `Fin 2` with `i_{outer} = 0`: `1/2 ≠ 1`), `erratum_eq1274_repair` (general conditional expectation of `targetCondSqErr`), and `erratum_eq1274_repair_const`.

5. **Section 4.4, line `643` — Candidate-restricted vs. unconstrained `MMS-GOSPA` for `n ≥ 2`**
   - **Compiled claim**: Line `643` states that `MMS-GOSPA(z_{1:t}, a_{1:t})` equals the minimum of eq. `(580)` (`\hat{X}_t = \phi`) and eq. `(610)` (`\hat{X}_t = \hat{X}_e`, the conditional mean).
   - **Scope clarification**: This holds unconditionally for `n = 1` (`mmsGospa_hypMeasure_eq_min_of_unique`) and holds for arbitrary `n` when minimizing over the candidate pair `{\phi, \{\hat{X}_e\}}` (`mmsGospaOn_hypMeasure_pair`). However, when `n ≥ 2` and particles lie further than `c` from the mean `\hat{X}_e`, another singleton such as a high-weight particle `{x_0}` can strictly outperform both `\phi` and `\{\hat{X}_e\}` under unconstrained `mmsGospa`.
   - **Counterexample and formalization**: `mmsGospa_strictly_lt_min_empty_xHatE` (`x_0 = (0, 0)`, `x_1 = (10, 0)`, `w = ![9/10, 1/10]`, `c = 2`, `r = 1`: `mmsGospa ≤ 2/5 < 13/10 = min (msGospa ∅) (msGospa {xHatE})`) and `erratum_line643_scope_repair`.

6. **Section 6.2.1, footnote (lines `1006–1012`) — Min–expectation interchange equality criterion & strict sum inequality**
   - **Compiled claim**: The footnote on lines `1006–1012` asserts that `\min_{a_{t+1:T}} \mathbb{E}_{z_t | z_{1:t-1}}[\Phi] \ge \mathbb{E}_{z_t | z_{1:t-1}}[\min_{a_{t+1:T}} \Phi]` holds *"with equality only if the function `\Phi` is independent of the variable `z_t`"*, and restates this as *"the minimum of a sum is greater than the sum of the individual minimums"*.
   - **Details**: For finite action sets, equality holds if and only if some single action `b₀` minimizes `\Phi(z_t, \cdot)` almost everywhere in `z_t` (`iInf_integral_eq_integral_iInf_iff_exists_ae_min`), even when `\Phi` depends strictly on `z_t` (including in the paper's ideal-measurement Appendix argument). Likewise, for sums, `\sum_\omega \min_b \Phi(\omega, b) \le \min_b \sum_\omega \Phi(\omega, b)` (`\ge` in the direction written in the footnote) with equality whenever a common minimizer `b₀` exists across all summands.
   - **Counterexample and formalization**: `erratum_footnote1007_counterexample` (`\Phi(z, b) = \mathbf{1}_z + \mathbf{1}_b` on uniform `Bool`: strictly `z`-dependent for every `b`, yet `∫ z, ⨅ b, Φ z b ∂μ = ⨅ b, ∫ z, Φ z b ∂μ = 1/2` and `⨅ b, ∑ z, Φ z b = ∑ z, ⨅ b, Φ z b = 1`), `erratum_footnote1007_repair` (`iInf_integral_eq_integral_iInf_iff_exists_ae_min`), and `erratum_footnote1007_sum_repair`.

7. **Section 6.2.2, eqs. `(1184)–(1191)` — Unbound `a_1` and open-loop actions inside `\hat{V}_{1:2}^\star`**
   - **Compiled claim**: Eq. `(1185)` writes `Pr(s_1 = m | x_i, a_1)` with unbound `a_1`, and lines `1185–1189` evaluate `r_1` and `r_2` along the **open-loop** optimal actions `a_1^\star` and `a_2^\star(a_1^\star, z_1^{ij}(m))` from Section 6.1 instead of the closed-loop Bellman policies `\hat{a}_1^\star` (`eq. (1063)`) and `\hat{a}_2^\star(z_1^{ij}(m), \hat{a}_1^\star)` (`eq. (1072)`).
   - **Details**: Leaving `a_1` unbound in the step-1 detection factor changes the outer expectation unless `a_1 = \hat{a}_1^\star`, and substituting open-loop `(a_1^\star, a_2^\star)` (or any step-2 feedback policy paired with `a_1^\star`) strictly overestimates `\hat{V}_{1:2}^\star` whenever closed-loop planning strictly outperforms open-loop planning.
   - **Counterexample and formalization**: `erratum_eq1184_unbound_action_counterexample` (`a₁_det = 0` vs `\hat{a}_1^\star = 1`: `2 ≠ 0`), `erratum_eq1184_counterexample` (two-step clutter model `clutterStepKernel`/`clutterPost`: `\hat{V}_{1:2}^\star = 65/81` at `(0, π₂_opt)` while open-loop `(a_1^\star, a_2^\star) = (1, 1)` gives `172/203`, and every `π₂` paired with `1` strictly exceeds `65/81`), `erratum_eq1184_repair` (`bellmanOptValue_two_eq_policyCost`), and `erratum_eq1184_det_repair` (`detTwoStepBellman_eq_policyCost`, `detTwoStepPolicyCost_eq_amms`).

## Source & Attribution

- **Title**: *Non-Myopic Sensor Control for Target Search and Track Using a Sample-Based GOSPA Implementation*
- **Author(s)**: Marcel Hernandez, Ángel F. García-Fernández, Simon Maskell
- **Copyright**: Copyright © 2023 Marcel Hernandez, Ángel F. García-Fernández, Simon Maskell (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.07088 (`arXiv:2308.07088v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Architecture

### Reusable Foundation (`PaperLib`)

- `PaperLib/Topology/MetricSpace/Gospa.lean`: the `α = 2` Generalized Optimal Subpattern
  Assignment (GOSPA) metric `Metric.gospaDist` (`d_p^{(c,2)}`) on `Finset α`, `PseudoMetricSpace`
  and `MetricSpace` instances, truncated-distance assignment characterization, empty/singleton
  closed forms, and concrete Euclidean witnesses.

### Paper Formalization (`namespace Papers.arxiv_2308_07088`)

- `Papers/arxiv_2308_07088/`: public export umbrella for all paper modules.
- `Papers/arxiv_2308_07088/MultiStepGospa.lean`: Sections 3 & 4.1 (`msGospa`, `mmsGospaOn`,
  `mmsGospa`, `ammsGospa`, cardinality `≤ 1` reduction to `{∅, singleton}`, general min-expectation
  interchange `iInf_integral_ge_integral_iInf_finite` with exact a.e.-minimizer equivalence
  `iInf_integral_eq_integral_iInf_iff_exists_ae_min`, causal trajectory measure `trajMeasure`,
  and multi-step `mmsGospaMulti` / `ammsGospaMulti` time decompositions).
- `Papers/arxiv_2308_07088/BernoulliAnalytical.lean`: Sections 4.2–4.5 (Bernoulli particle mixture
  `hypMeasure`, sequential Bayesian posterior `postProb` & `targetPostWeight`, repaired
  `λ_t / γ_t = 1 - p(x_0 | z_{1:t}, a_{1:t})`, analytical `msGospa` formulas for `∅` and
  `{xHatE}` with repaired truncated cross-covariance `crossCovCoord`, candidate-pair vs.
  unconstrained `mmsGospa`, ELPF Gaussian/Poisson clutter likelihood equivalence, and a two-particle
  planar witness).
- `Papers/arxiv_2308_07088/DetectionSampling.lean`: Sections 5.1–5.3 & 6.2.2 (general stratified
  Monte Carlo estimator `genAmmsEst`, detection-sequence probability law `detSeqProb`,
  detection-conditioned stratified estimator `effAmmsEst`, unbiasedness, total-variance
  disintegration via `TauCeti.Probability.variance_bind`, variance reduction
  `effAmmsEst_variance_le_genAmmsEst_variance`, zero variance for Dirac conditionals, exact
  `(2^t n + 1) n_h` sample bound, conditional mixture disintegration `condAmmsGospa_eq_sum`, and
  repaired two-step detection-disintegrated Bellman evaluation `detTwoStepBellman_eq_policyCost`).
- `Papers/arxiv_2308_07088/TrajectoryKernel.lean`: causal prefix/suffix splitting (`appendVec`,
  `consTailEquiv`) and conditional Markov trajectory kernels (`trajStepKernel`, `condTrajKernel`,
  marginal binding, prefix consistency, and one-step integral disintegration).
- `Papers/arxiv_2308_07088/OpenLoopValue.lean`: Sections 6.1 & 6.2.1 open-loop suboptimal
  sensor-control value-to-go (`openLoopCost`, `openLoopOptValue`), measurability/uniform bounds, and
  one-step dynamic splitting.
- `Papers/arxiv_2308_07088/NonMyopicBellman.lean`: Section 6.2.1–6.2.2 closed-loop optimal Bellman
  recursion (`bellmanOptValue`, `bellmanRescaled`), dynamic-programming lower bound
  `\hat{V}_{t:T}^\star ≤ V_{t:T}^\star` (`bellmanOptValue_le_openLoopOptValue`), `T = 2`
  expansion, closed-loop policy evaluation (`bellmanTwoStepPolicyCost`,
  `bellmanOptValue_two_eq_policyCost`), and existence of optimal open-loop/closed-loop policies.
- `Papers/arxiv_2308_07088/BaselineMse.lean`: Section 6.2.3 exact minimization-count identities
  (`n_a (2n+1) n_h`, `((2n+1) n_h n_a)^2`, `n_a^T`), Section 6.3 target-conditional localization
  MSE (`baselineMse`, `T = 2` expansion, equivalence to `msGospa` when target existence is certain
  within cutoff `c`), and Section 7.2.1 concrete Bayesian witness demonstrating strict MSE
  underestimation and opposite optimal first-step action selection relative to AMMS-GOSPA.
- `Papers/arxiv_2308_07088/IdealMeasurementEquivalence.lean`: Appendix Proposition & Section 6.2.4
  equivalence of optimal closed-loop and suboptimal open-loop control under ideal measurements
  (`bellmanOptValue_eq_openLoopOptValue_of_ideal`,
  `isMinOnUniv_bellmanFirstObj_iff_openLoopFirstObj_of_ideal`), concrete causal Bernoulli Markov
  kernel instantiation (`Σ = 0`, `λ_FA = 0`, `0 ≤ P_d ≤ 1` for all `T ≥ 1`), Section 5.4
  single-target sensing-cost threshold formula, and `T = 2, P_d = 0.6` witness.
- `Papers/arxiv_2308_07088/ClutterCounterexample.lean`: Section 6.2.1–6.2.4 & Section 7.2.1
  genuine `T = 2` clutter/partial-information Bayesian witness demonstrating strict separation
  `\hat{V}_{1:2}^\star = 65/81 < 172/203 = V_{1:2}^\star`, opposite optimal first-step actions,
  and closed-loop vs. open-loop two-step policy evaluation (`clutter_policyCost_separation`).
- `Papers/arxiv_2308_07088/Errata.lean`: genuine-carrier counterexamples and adjusted formulations for all
  source discrepancies documented in `## Formalization Notes`.

## Verification Scope

- Every theorem and lemma across `PaperLib.Topology.MetricSpace.Gospa` and
  `Papers.arxiv_2308_07088.*` is proved using only standard Lean axioms (`propext`,
  `Classical.choice`, `Quot.sound`), with zero custom axioms and zero `sorry`s.
- All empirical simulation runs and simulation-grid plots in Section 5.4 (`Figure 1`) and
  Section 7 (`Figures 2–4`) are numerical simulations outside formal mathematical theorems; the
  underlying analytical threshold (Section 5.4 footnote), `T = 2` ideal/clutter comparisons, and
  Section 7.2.1 baseline-vs-GOSPA separation witness are formalized as exact theorems.
- Note on Section 4.4 (`BernoulliAnalytical.lean`, `Errata.lean`): candidate-restricted
  minimization over `{∅, {xHatE}}` matches `mmsGospa` whenever `[Unique ι]` (`n = 1`), whereas
  for `n ≥ 2` unconstrained `mmsGospa` can be strictly smaller; both `mmsGospaOn` over
  `{∅, {xHatE}}` and unconstrained `mmsGospa` for `n = 1` are proved alongside an explicit
  `n = 2` separation witness.
