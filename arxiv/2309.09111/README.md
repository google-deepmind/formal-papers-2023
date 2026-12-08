# Reducing sequential change detection to sequential estimation (`arXiv:2309.09111v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below are to the compiled text of `main.tex` (`arXiv:2309.09111v2`, 2023-11-24).

### 1. Conditional Coverage Requirement in Theorem 2.2 (`ARLControl.lean`)

- **Source location**: `main.tex`, Definition 1.3, Theorem 2.2, and Section 4.1 (Proof of Theorem 2.2, Step 1).
- **Note**: Definition 1.3 and Theorem 2.2 state the $(1 - \alpha)$ coverage guarantee of confidence sequences unconditionally under $\mathbb{P}_{\infty}$, whereas Step 1 of Section 4.1 (Proof of Theorem 2.2) constructs an e-detector by summing attached processes $E^{(m)}$ that each must satisfy $\mathbb{E}_{\infty}[E^{(m)}_{\tau'} \mid \mathcal{F}_m] \le 1$ (equivalently, each restarted forward confidence sequence $C^{(m)}$ initialized after $m$ observations must satisfy time-uniform $(1 - \alpha)$-coverage conditionally given $\mathcal{F}_m$). Without $\mathcal{F}_m$-conditioning, a sequence of unconditional level-$(1-\alpha)$ confidence sequences need not produce an e-detector when summed, and the resulting repeated-FCS stopping time can have $\mathbb{E}_{\infty}[\tau] < 1/\alpha$.
- **Lean counterexample**: `Papers.arxiv_2309_09111.exists_unconditional_cs_repeatedFCS_arl_lt` in `Papers/arxiv_2309_09111/ARLControl.lean` constructs a stationary real-valued process on $\Omega = \mathbb{N} \to \mathbb{R}$ and a translation-invariant family $C$ where every $C^{(m)}$ is an unconditional $(1 - 1/2)$-confidence sequence, yet $C^{(1)}$ fails $1$-conditional coverage and $\mathbb{E}_{\infty}[\tau] = 3/2 < 2 = 1 / (1/2)$.
- **Amended formalization**: `Papers.arxiv_2309_09111.ofReal_one_div_le_lintegral_repeatedFCSStoppingTime` (together with `one_div_le_toReal_lintegral_repeatedFCSStoppingTime`, `ofReal_one_div_le_lintegral_nonPartitionedFCSStoppingTime`, and `ofReal_one_div_le_lintegral_repeatedFCSDirectStoppingTime` in `Papers/arxiv_2309_09111/ARLControl.lean`) assumes `IsConditionalConfidenceSequence ℱ P (C m) θ₀ m α` for each $m$ and proves $\mathbb{E}_{\infty}[\tau] \ge 1/\alpha$.

### 2. Partitioned Delay Inequality, Separation, and $k_0$-Tail Algebra in Theorem 2.5 (`DetectionDelay.lean`)

- **Source location**: `main.tex`, Theorem 2.5 (including the partitioned block-length definition $u(\Theta_0, \theta_1)$) and Section 4.2 (Proof of Theorem 2.5).
- **Notes and discrepancies**:
  1. In general the partitioned detection delay relation is an upper bound ($\le$ rather than equality).
  2. The definition of $u(\Theta_0, \theta_1)$ in Theorem 2.5 assumes only $\theta_1 \notin \Theta_0$ without explicitly requiring positive separation $0 < \inf_{\theta' \in \Theta_0} d(\theta', \theta_1)$. When $\theta_1 \in \overline{\Theta_0} \setminus \Theta_0$ and $w_1 \ge 0$, the set $\{n \ge 1 : w(n, P_1, \alpha) < \inf_{\theta' \in \Theta_0} d(\theta', \theta_1)\}$ is empty.
  3. Section 4.2 writes $\mathbb{E}_T[(\tau - T)^+] \le k_0 u + \sum_{k=k_0}^{\infty} \frac{u \alpha^k}{1-\alpha} = u (k_0 + \frac{\alpha^{k_0}}{1-\alpha})$ (omitting a factor of $1-\alpha$ in the geometric-series denominator) and substitutes $k_0 = \lceil \log(1/(1-\alpha))/\log(1/\alpha) \rceil$ to obtain $3/(1-\alpha)$, whereas even $k_0 + \alpha^{k_0}/(1-\alpha)$ strictly exceeds $3/(1-\alpha)$ when $\alpha$ is close to $1$. Directly cancelling $\mathbb{P}_T(\mathcal{E})$ using independence of $\mathcal{E}$ from post-change blocks yields the sharper bound $\mathbb{E}_T[(\tau - T)^+ \mid \mathcal{E}] \le \frac{u}{1-\alpha} \le \frac{3}{1-\alpha} u$.
- **Lean witnesses and counterexamples** (in `Papers/arxiv_2309_09111/DetectionDelay.lean`):
  - `Papers.arxiv_2309_09111.exists_partitioned_detectionDelay_strict_lt` exhibits a process satisfying all hypotheses of Theorem 2.5 Part 2 where $\mathbb{E}_T[(\tau - T)^+] = 1 < 6 = \frac{3}{1 - 1/2} u$.
  - `Papers.arxiv_2309_09111.partitionedDelayScale_empty_of_closure` shows `{n : ℕ | 1 ≤ n ∧ w₁ n < Metric.infDist θ₁ Θ₀} = ∅` whenever $\theta_1 \in \overline{\Theta_0}$ and $w_1 \ge 0$.
  - `Papers.arxiv_2309_09111.exists_alpha_k0_tail_exceeds_three_div` exhibits $\alpha = 1023/1024$ where $\frac{\alpha^{k_0}}{1-\alpha} < \sum_{k=0}^\infty \frac{\alpha^{k_0+k}}{1-\alpha}$ and $\frac{3}{1-\alpha} < k_0 + \frac{\alpha^{k_0}}{1-\alpha}$.
- **Amended formalization**: `Papers.arxiv_2309_09111.lintegral_detectionDelay_cond_le_div`, `Papers.arxiv_2309_09111.lintegral_detectionDelay_cond_le_three_div`, `Papers.arxiv_2309_09111.lintegral_detectionDelay_partitioned_le_div`, and `Papers.arxiv_2309_09111.lintegral_detectionDelay_partitioned_le_three_div` (with `toReal` corollaries) in `Papers/arxiv_2309_09111/DetectionDelay.lean`.

### 3. Composite-Null Comparison with Lorden's Reduction (`Lorden.lean`)

- **Source location**: `main.tex`, Section 3 (Connection to Lorden's reduction from SCD to testing).
- **Note**: In the composite-null remark of Section 3, replacing $\{\theta_0\}$ by a composite set $\Theta_0$ yields the pointwise inequality $\tau_{\mathrm{RFCS}}(\Theta_0) \le N^*(\alpha)$ (so Lorden's stopping time inherits the ARL lower bound $1/\alpha$), rather than equality in general. (For a simple null $\{\theta_0\}$, `main.tex` includes the $m = 0$ baseline set $C^{(0)}_n = \{\theta_0\}$, giving exact equality; `Papers.arxiv_2309_09111.exists_singleton_lorden_ne_nonPartitioned` additionally illustrates that omitting the $m = 0$ baseline set would break this equivalence.)
- **Lean counterexample** (in `Papers/arxiv_2309_09111/Lorden.lean`):
  - `Papers.arxiv_2309_09111.exists_repeatedFCSStoppingTime_lt_lordenStoppingTime_composite` exhibits a nested conditional CS family with $\Theta_0 = [0, 1]$ where `repeatedFCSStoppingTime Θ₀ C ω = 2 < ⊤ = lordenStoppingTime Θ₀ C ω`.
- **Formalization**: `Papers.arxiv_2309_09111.lordenStoppingTime_singleton_eq_repeatedFCSStoppingTime` and `Papers.arxiv_2309_09111.repeatedFCSStoppingTime_le_lordenStoppingTime` in `Papers/arxiv_2309_09111/Lorden.lean`, and `Papers.arxiv_2309_09111.ofReal_one_div_le_lintegral_lordenStoppingTime` in `Papers/arxiv_2309_09111/ARLControl.lean`.

### 4. Betting-CS Regret/Logarithm Bounds and Bounded-Mean Edge Cases (`BettingCS.lean`, `BoundedMean.lean`)

- **Source location**: `main.tex`, Proposition 2.7 and Section 4.3 (Proof of Proposition 2.7).
- **Discrepancies**:
  1. **Log-quadratic lower bound and $n = 1$ regret (`BettingCS.lean`)**: Section 4.3 states a $2\log n$ regret bound only for $n \ge 13$ (indeed, at $n = 1$, $2\log 1 = 0$ fails for every admissible predictable initial stake and for the Krichevsky–Trofimov mixture forecaster, which can incur $\log 2$ regret), and then applies $\log(1 + x) \ge x - x^2 / 2$ to betting increments $x = \lambda(X_t - s)$ (which fails when $x < 0$). The formalization instead combines the exact $2\sqrt{n}$ Krichevsky–Trofimov regret bound from `PaperLib.Statistics.CoinBetting.KrichevskyTrofimov` with binary Pinsker on `coinCumLogPotential` to establish the deterministic width bound $\sqrt{2\log(2\sqrt{n}/\alpha)/n}$ and the calibration $T \ge 64\log(64/(\Delta^2\alpha))/\Delta^2$ unconditionally for all $n \ge 1$.
  2. **Closure points and $\{0, 1\}$ boundary regime (`BoundedMean.lean`)**: Proposition 2.7 states the partitioned delay bound under $\theta_1 \notin \Theta_0$. If $\theta_1 \in \overline{\Theta_0} \setminus \Theta_0$, then $\mathrm{infDist}(\theta_1, \Theta_0) = 0$ and $K_2$ can vanish ($K_2 = 0$). Conversely, if $\Theta_0 \subseteq \{0, 1\}$ and $0 < \theta_1 < 1$ (or $\Theta_0 = \{0\}$ with $\theta_1 > 0$, or $\Theta_0 = \{1\}$ with $\theta_1 < 1$), then $K_2 = \infty$ (with `(klInfSet p₁ Θ₀).toReal = 0`), while the partitioned KT repeated-FCS detector still achieves $\mathbb{E}_{\infty}[\tau] \ge 1/\alpha$ and a finite uniform geometric delay bound $O(1)$.
  3. **Overshoot constant in Step 4 (`BoundedMean.lean`)**: Step 4 of Section 4.3 writes $c' = \max\{\log(1 + \lambda^*_{\theta_1 + \Delta}), \log(1 - \lambda^*_{\theta_1 + \Delta})\}$ without the weights $\theta_1 + \Delta$ and $1 - \theta_1 - \Delta$; when $\lambda^* \ge 1$, $1 - \lambda^* \le 0$ lies outside $(0, \infty)$. The formalization bounds the overshoot using the actual increment endpoints $\log(1 + \lambda^* (\theta_1 + \Delta))$ and $\log(1 - \lambda^* (1 - \theta_1 - \Delta)) \le 0$.
- **Lean counterexamples**:
  - `Papers.arxiv_2309_09111.exists_betting_log_quadratic_counterexample`, `Papers.arxiv_2309_09111.forall_predictable_bet_regret_at_one_gt_two_log_one`, and `Papers.arxiv_2309_09111.exists_ktBettingWealth_regret_at_one_gt_two_log_one` in `Papers/arxiv_2309_09111/BettingCS.lean`.
  - `Papers.arxiv_2309_09111.exists_klInfSet_eq_zero_of_closure`, `Papers.arxiv_2309_09111.exists_boundary_klInfSet_eq_top_finite_delay`, and `Papers.arxiv_2309_09111.exists_klDualSup_maximizer_one_sub_neg` in `Papers/arxiv_2309_09111/BoundedMean.lean`.
- **Amended formalization**:
  - `Papers.arxiv_2309_09111.ktBettingWealth_regret_bound`, `Papers.arxiv_2309_09111.diam_le_of_mem_ktBettingCS`, and `Papers.arxiv_2309_09111.ktBettingCS_subset_ball_half_delta` (`Papers/arxiv_2309_09111/BettingCS.lean`).
  - `Papers.arxiv_2309_09111.boundedMean_nonPartitioned_arl_and_delay`, `Papers.arxiv_2309_09111.boundedMean_nonPartitioned_delay_isBigO`, and `Papers.arxiv_2309_09111.boundedMean_pinsker_nonPartitioned_delay_isBigO` (`Papers/arxiv_2309_09111/BoundedMeanNonPartitioned.lean`).
  - `Papers.arxiv_2309_09111.boundedMean_partitioned_arl_and_delay`, `Papers.arxiv_2309_09111.boundedMean_partitioned_arl_and_delay_interior`, `Papers.arxiv_2309_09111.boundedMean_partitioned_delay_isBigO`, `Papers.arxiv_2309_09111.boundedMean_pinsker_partitioned_delay_isBigO`, and `Papers.arxiv_2309_09111.boundedMean_partitioned_boundary_arl_and_delay_of_infDist` (`Papers/arxiv_2309_09111/BoundedMean.lean`).

## Source & Attribution

- **Title**: *Reducing sequential change detection to sequential estimation*
- **Authors**: Shubhanshu Shekhar and Aaditya Ramdas
- **Copyright**: Copyright © 2023 Shubhanshu Shekhar and Aaditya Ramdas (retained under the Creative Commons Attribution 4.0 International License)
- **Source**: `arXiv:2309.09111v2` (2023-11-24), <https://arxiv.org/abs/2309.09111> (`main.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), canonical URL <https://creativecommons.org/licenses/by/4.0/>, legal code <https://creativecommons.org/licenses/by/4.0/legalcode>
- **Disclaimer of Warranties**: Provided without warranties of any kind (see Section 5 of CC BY 4.0 at <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2309_09111/`, `Papers/arxiv_2309_09111/*.lean`, and `Papers/arxiv_2309_09111/README.md`) is an AI-generated formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all formalizable definitions, theorems, propositions, remarks, and proofs in the compiled text of `main.tex` (`arXiv:2309.09111v2`), up to `\end{document}` and excluding commented-out blocks. Every declaration is proved in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, zero external axioms, and zero open conjectures assumed.

Where statements or proof steps in `arXiv:2309.09111v2` require additional hypotheses or adjusted formulations (such as conditional $\mathcal{F}_m$-coverage in Theorem 2.2, inequality `≤` and positive separation in Theorem 2.5, the composite-null comparison with Lorden's reduction, and `n = 1` / negative-increment / boundary / overshoot refinements in Proposition 2.7), both the compiling counterexamples and the amended theorems are formalized; see `## Formalization Notes`.

## Module Organization

### Reusable Library Infrastructure (`PaperLib`)

- `PaperLib.Statistics.Sequential.EDetector`: conditional e-processes (`IsConditionalEProcess`), conditional confidence sequences (`IsConditionalConfidenceSequence`), e-detectors (`IsEDetector`, `sumEDetector`), stopping times (`eDetectorStoppingTime`), and the Shin–Ramdas–Rinaldo ARL lower bound (`IsEDetector.ofReal_le_lintegral_eDetectorStoppingTime`), plus exact-ARL and sharpness witnesses.
- `PaperLib.InformationTheory.KullbackLeibler.BoundedMeanProjection`: bounded-support KL information projections (`klInfGe`, `klInfLe`, `klInfEq`, `klInfSet`), Honda–Takemura dual variational representation (`klDualObj`, `klDualSup`, `klInfGe_eq_ofReal_klDualSup`), and Pinsker mean lower bounds on `[0, 1]`.

### Paper Modules (`Papers/arxiv_2309_09111/`)

| Source Section / Reference | Module | Key Formalized Results |
|:--- |:--- |:--- |
| §1–2 (Definition 1.3, Remark 1.4, Definition 2.1) | [`Defs.lean`](Papers/arxiv_2309_09111/Defs.lean) | `forwardRunningIntersection`, `repeatedFCSDirectInter`, `repeatedFCSRunningInter`, `repeatedFCSStoppingTime`, `nonPartitionedFCSStoppingTime`, `isStoppingTime_repeatedFCSStoppingTime` |
| §3 (Lorden's reduction) | [`Lorden.lean`](Papers/arxiv_2309_09111/Lorden.lean) | `csSequentialTest`, `lordenStoppingTime`, `lordenStoppingTime_singleton_eq_repeatedFCSStoppingTime`, `repeatedFCSStoppingTime_le_lordenStoppingTime`, composite & baseline counterexamples |
| §2 & §4.1 (Theorem 2.2, Definition 4.1, Remark 2.6) | [`ARLControl.lean`](Papers/arxiv_2309_09111/ARLControl.lean) | `repeatedFCSEProcess`, `repeatedFCSEDetector`, `isEDetector_repeatedFCSEDetector`, `ofReal_one_div_le_lintegral_repeatedFCSStoppingTime`, `exists_unconditional_cs_repeatedFCS_arl_lt`, `exists_nontrivial_repeatedFCS_arl_witness` |
| §2.1 & §4.2 (Assumption 2.4, Theorem 2.5) | [`DetectionDelay.lean`](Papers/arxiv_2309_09111/DetectionDelay.lean) | `HasWidthEnvelope`, `nonPartitionedDelayScale`, `partitionedDelayScale`, `detectionDelay`, `lintegral_detectionDelay_cond_le_div`, `lintegral_detectionDelay_partitioned_le_div`, strict-`<` & `k₀`-tail witnesses |
| §4.3 (Betting CS) | [`BettingCS.lean`](Papers/arxiv_2309_09111/BettingCS.lean) | `ktBettingWealth`, `ktBettingCS`, `isConditionalConfidenceSequence_ktBettingCS`, `ktBettingWealth_regret_bound`, `ktBettingCS_subset_ball_half_delta`, `n = 1` & quadratic-log counterexamples |
| §4.3 (Proof of Proposition 2.7, Steps 1–4) | [`BoundedMeanOracle.lean`](Papers/arxiv_2309_09111/BoundedMeanOracle.lean) | `ktSingleTestTime`, `ktOracleStoppingTimeRight`, `ktOracleStoppingTimeLeft`, `ktBoundaryOneTime`, `ktBoundaryZeroTime`, `toReal_lintegral_ktSingleTestTime_le_klInfGe` |
| §2.2 (Proposition 2.7 Part 1, Remark 2.8) | [`BoundedMeanNonPartitioned.lean`](Papers/arxiv_2309_09111/BoundedMeanNonPartitioned.lean) | `klInfSet_eq_klInfGe_of_integral_lt_sInf`, `two_mul_sq_infDist_le_klInfSet`, `boundedMean_nonPartitioned_arl_and_delay`, `boundedMean_nonPartitioned_delay_isBigO`, `boundedMean_pinsker_nonPartitioned_delay_isBigO` |
| §2.2 & §4.3 (Proposition 2.7 Part 2, Remark 2.8) | [`BoundedMean.lean`](Papers/arxiv_2309_09111/BoundedMean.lean) | `boundedMean_partitioned_arl_and_delay`, `boundedMean_partitioned_arl_and_delay_interior`, `boundedMean_partitioned_delay_isBigO`, `boundedMean_pinsker_partitioned_delay_isBigO`, `boundedMean_partitioned_boundary_arl_and_delay_of_infDist`, `exists_nontrivial_boundedMean_witness`, §4.3 counterexamples |

Exported from the umbrella module [`Papers/arxiv_2309_09111/`](Papers/arxiv_2309_09111/).
