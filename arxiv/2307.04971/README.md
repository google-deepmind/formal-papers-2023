# Change of variable and discrete Hardy inequality

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sections 1–3 of Yi C. Huang, *Change of variable and discrete Hardy inequality* (`arXiv:2307.04971`, source dated 2023-07-10).

## Formalization Notes

All references below are to the compiled LaTeX source `Hua-DiscHardyCount.ltx` (`arXiv:2307.04971`, source dated `2023-07-10` in `SOURCE_LICENSE.txt`; no `vN` version tag is recorded in the staged metadata).

### 1. Missing non-increasing hypothesis in the discrete change-of-variable estimate (Section 1) and its Section 2–3 applications

- **Source location**:
  - `Hua-DiscHardyCount.ltx`, Section 1, the discrete change-of-variable fact and display (lines 351–357) and remarks at lines 368 and 372;
  - `Hua-DiscHardyCount.ltx`, Section 3, pointwise insertion at line 412.

- **Note**:
  Lines 351–357 assert that for every $s > 0$ and every sequence $\{a_n\}_{n \ge 0}$ with $\|\{a_n\}\|_1 < +\infty$,
  $$s \sum_{n \ge 1} |a_{\lfloor n s \rfloor}| \le \sum_{n \ge 0} |a_n|,$$
  without assuming that $\{|a_n|\}_{n \ge 0}$ is non-increasing (indeed, line 368 remarks separately that the discrete change-of-variable inequality becomes especially clear-cut for integer $s$ and non-increasing $\{|a_n|\}$). In Section 2 (line 372), the text remarks that for the discrete change-of-variable inequality it suffices to work with the non-increasing rearrangement of $\{|a_n|\}$, and in Section 3 (line 412), the proof inserts the discrete change-of-variable inequality pointwise for $\{|a_{\lfloor n s \rfloor}|^p\}$ directly into the Ingham $\ell^p$ triangle inequality before taking decreasing rearrangements.

  Without monotonicity of $\{|a_n|\}$, the discrete change-of-variable inequality does not hold in general (even under $a_0 = 0$), passing to the decreasing rearrangement does not dominate $\sum_{n \ge 1} |a_{\lfloor n s \rfloor}|$, and the pointwise bound in line 412 fails on open subintervals of $(0, 1)$.

- **Counterexamples (Lean)**:
  Take the single-spike sequence `covCounterexampleSeq` ($a_2 = 1$, $a_n = 0$ for $n \ne 2$), which satisfies $a_0 = 0$ (`covCounterexampleSeq_zero_eq_zero`) and $a \in \ell^1 \cap \ell^p$ with $\|a\|_1 = \|a\|_p = 1$ (`memℓp_one_covCounterexampleSeq`):
  1. **Rational $s = 2/3 \in (0, 1]$** (`fact_cov_counterexample_rational` in `ChangeOfVariable.lean`): $\lfloor 3 \cdot \tfrac{2}{3} \rfloor = \lfloor 4 \cdot \tfrac{2}{3} \rfloor = 2$, giving
     $$\frac{2}{3} \sum_{n \ge 1} |a_{\lfloor 2n/3 \rfloor}| = \frac{4}{3} > 1 = \sum_{n \ge 0} |a_n|.$$
  2. **Irrational $s = 1/\sqrt{2} \in (0, 1] \setminus \mathbb{Q}$** (`fact_cov_counterexample_irrational` in `ChangeOfVariable.lean`): $\lfloor 3/\sqrt{2} \rfloor = \lfloor 4/\sqrt{2} \rfloor = 2$, giving
     $$\frac{1}{\sqrt{2}} \sum_{n \ge 1} |a_{\lfloor n/\sqrt{2} \rfloor}| = \sqrt{2} > 1.$$
  3. **Integer $s = 2$** (`fact_cov_counterexample_two` in `ChangeOfVariable.lean`): $\lfloor 1 \cdot 2 \rfloor = 2$, giving $2 \sum_{n \ge 1} |a_{2n}| = 2 > 1$.
  4. **Failure of the unweighted rearrangement reduction** (`rearrangement_reduction_cov_counterexample` in `ChangeOfVariable.lean`): the decreasing rearrangement $b_n = \mathbf{1}_{n=0}$ satisfies $\sum_{n \ge 0} |b_n| = \sum_{n \ge 0} |a_n| = 1$, while at $s = 2/3$,
     $$\sum_{n \ge 1} |b_{\lfloor 2n/3 \rfloor}| = 1 < 2 = \sum_{n \ge 1} |a_{\lfloor 2n/3 \rfloor}|.$$
  5. **Pointwise failure in the Ingham $\ell^p$ triangle inequality (Section 3, line 412)** (`ingham_pointwise_cov_counterexample` in `InghamHardy.lean`): for every $p > 1$ and every $s \in [2/3, 3/4) \subset (0, 1)$, $\lfloor 3s \rfloor = \lfloor 4s \rfloor = 2$, so
     $$s \sum_{n \ge 1} |a_{\lfloor ns \rfloor}|^p = 2s \ge \frac{4}{3} > 1 = \sum_{n \ge 0} |a_n|^p.$$

- **Amended statements formalized**:
  1. **Amended discrete change-of-variable inequality under antitonicity**: Adding `Antitone (fun n ↦ ‖a n‖)`, both Proof 1 (`discrete_change_of_variable_via_counting`) and Proof 2 (`discrete_change_of_variable_via_continuum`), as well as the integer-$s$ case (`discrete_change_of_variable_nat_of_antitone`), hold for all $s > 0$.
  2. **Sharp unconditional bound without monotonicity**: Without monotonicity, each fiber $I_m(s)$ has cardinality at most $\lceil s^{-1} \rceil$ (`card_covIndexSet_le_ceil_inv`), yielding the sharp general bound
     $$s \sum_{n \ge 1} |a_{\lfloor ns \rfloor}| \le s \lceil s^{-1} \rceil \sum_{n \ge 0} |a_n|$$
     (`discrete_change_of_variable_ceil_bound`).
  3. **Amended Section 3 proof of the discrete Hardy inequality**: Rather than passing to the decreasing rearrangement inside the discrete change-of-variable inequality, the discrete Hardy inequality is proved first when $n \mapsto \|a_n\|$ is antitone (`discrete_hardy_inequality_of_antitone`), and then extended to general $a \in \ell^p(\mathbb{N}, \mathbb{C})$ by dominating every Cesàro mean $\|A_n(a)\|$ by $A_n(b)$ for the decreasing rearrangement $b_n = (|a|)^*_n$ (`norm_cesaroMean_le_decreasingRearrangement`), whose $\ell^p$ norm is bounded by that of $a$, yielding `tsum_norm_cesaroMean_rpow_le` and `discrete_hardy_inequality`.

## Source & Attribution

- **Title**: *Change of variable and discrete Hardy inequality*
- **Author(s)**: Yi C. Huang
- **Copyright**: Copyright © 2023 Yi C. Huang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.04971 (`arXiv:2307.04971v1`, source dated `2023-07-10`; no `vN` version tag recorded in staged source metadata); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalizable mathematical statements in Sections 1–3 of `Hua-DiscHardyCount.ltx` are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero extra axioms.

- **Discrete Hardy inequality (Section 1)**: Proved in full generality for arbitrary complex sequences `a ∈ ℓ^p(ℕ, ℂ)` with `1 < p`, together with sharpness and exact operator norm `p / (p - 1)` of the Cesàro averaging operator `cesaroLp`.
- **Discrete change-of-variable estimate (Section 1)**: The literal statement in the source omits the non-increasing assumption on `{|a_n|}`, and the Section 2–3 remarks apply it without first reducing Cesàro means to the decreasing rearrangement. Both the repaired antitone theorem (via Proof 1 and Proof 2) and the unconditional general ceiling bound `s * ∑' n, ‖a ⌊(n + 1) * s⌋₊‖ ≤ s * ⌈s⁻¹⌉₊ * ∑' n, ‖a n‖` are proved alongside explicit counterexamples (`covCounterexampleSeq`); see `## Formalization Notes`.

## Module Structure

- [`Papers/arxiv_2307_04971/`](Papers/arxiv_2307_04971/): umbrella module re-exporting both submodules under `namespace Papers.arxiv_2307_04971`.
- [`ChangeOfVariable.lean`](Papers/arxiv_2307_04971/ChangeOfVariable.lean):
  - **Cesàro means**: `cesaroMean`, `cesaroMean_add`, `cesaroMean_smul`, `norm_cesaroMean_le`.
  - **Counting sets (`J_m(s)` and `I_m(s)`)**: `covPrefixSet`, `covIndexSet`, `card_covPrefixSet_lt`, `covIndexSet_eq_sdiff`, `card_covIndexSet_eq_sub`, `card_covIndexSet_le_ceil_inv`.
  - **Fiber decomposition and general `\ell^1` bound**: `tsum_norm_floor_mul_eq_tsum_card_covIndexSet`, `discrete_change_of_variable_ceil_bound`.
  - **Proof 1 (counting + Abel summation)**: `sum_abel_covPrefixSet`, `tendsto_mul_norm_zero_of_antitone_memℓp_one`, `tsum_card_covIndexSet_mul_eq_abel`, `tsum_antitone_norm_eq_abel`, `discrete_change_of_variable_via_counting`.
  - **Proof 2 (continuum change of variable, Section 1)**: `continuum_change_of_variable`, `integrableOn_norm_floor_Ioi`, `integral_norm_floor_Ioi_eq_tsum`, `discrete_change_of_variable_via_continuum`.
  - **Section 1 special cases**: `discrete_change_of_variable_one`, `discrete_change_of_variable_one_eq_of_zero`, `discrete_change_of_variable_zero_of_zero`, `discrete_change_of_variable_nat_of_antitone`.
  - **Counterexamples**: `covCounterexampleSeq`, `fact_cov_counterexample_rational`, `fact_cov_counterexample_irrational`, `fact_cov_counterexample_two`, `rearrangement_reduction_cov_counterexample`.
- [`InghamHardy.lean`](Papers/arxiv_2307_04971/InghamHardy.lean):
  - **Ingham integral representation**: `integrableOn_floor_mul_Ioo`, `ingham_cesaro_eq_integral`, `ingham_cesaro_eq_intervalIntegral`.
  - **Ingham `\ell^p` triangle inequality (Section 3)**: `integrableOn_ingham_rhs`, `ingham_lp_triangle_ineq`.
  - **Section 3 pointwise counterexample**: `ingham_pointwise_cov_counterexample`.
  - **Repaired Section 3 proof of the discrete Hardy inequality**: `discrete_hardy_inequality_of_antitone`, `sum_le_sum_decreasingRearrangement`, `norm_cesaroMean_le_decreasingRearrangement`, `tsum_norm_cesaroMean_rpow_le`, `cesaroMean_memℓp`, `discrete_hardy_inequality`.
  - **Cesàro operator, optimality, and witness**: `cesaroLp`, `norm_cesaroLp_le`, `discrete_hardy_constant_optimal`, `opNorm_cesaroLp_eq`, `discrete_hardy_witness_single_zero`.

## Building and Checking

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2307_04971'
```
