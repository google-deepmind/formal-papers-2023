# Proportional Consistency of Apportionment Methods (`arXiv:2311.06969v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Michael A. Jones, David McCune, and Jennifer M. Wilson,
*Proportional Consistency of Apportionment Methods* (`arXiv:2311.06969v1`).

## Formalization Notes

The following discrepancies in the compiled TeX source (`Proportional-Consistency-Arxiv-111023mj.tex`, `arXiv:2311.06969v1`) were identified during formalization. Each entry records the exact source location, a compiling Lean counterexample on genuine objects satisfying the paper's standing assumptions, and the amended theorem proved under standard Lean axioms.

### 1. Divisor Counterexample Threshold Indices (Section 3, Proof of Proposition 1(ii))

- **Source location**: `Proportional-Consistency-Arxiv-111023mj.tex`, line 137 (`\section{Divisor and Quota Methods and Proportional Consistency}`).
- **Note**: The proof defines a rounding rule by $f(k) = k + 0.5$ for $k \in \{15, 9, 3\}$ and $f(k) = k + 1$ otherwise, and states that for $H = 27$, $\lambda = 2/3$, and $\mathbf{q} = (46/3, 25/3, 10/3)$, $F(\mathbf{q}, 27) = (15, 9, 3)$ while $F(\mathbf{q}, 18) = (11, 5, 2) \ne (10, 6, 2)$. In the divisor definition, an allocation $\mathbf{h}$ requires $\min_{h_i > 0} v_i / f(h_i - 1) \ge \max_{h_j \ge 0} v_j / f(h_j)$, which evaluates $f$ at $h_i - 1$ on the lower-bound side. With $f(k) = k + 0.5$ at $k \in \{15, 9, 3\}$, $(15, 9, 3)$ is not apportioned at $H = 27$ because $v_2 / f(8) = (25/3)/9 = 25/27 < 92/93 = (46/3)/15.5 = v_1 / f(15)$; instead, $(16, 8, 3)$ is apportioned at $H = 27$.
- **Lean counterexample & repair** ([`DivisorMethods.lean`](Papers/arxiv_2311_06969/DivisorMethods.lean)):
  - `paperDivisorCounterRule_not_mem_27` and `paperDivisorCounterRule_mem_27` verify that `![15, 9, 3]` is not in `divisorMethod paperDivisorCounterRule ![46 / 3, 25 / 3, 10 / 3] 27` while `![16, 8, 3]` is.
  - Shifting the half-integer threshold locations by $-1$ to $k \in \{14, 8, 2\}$ (`repairedDivisorCounterRule`) gives `![15, 9, 3]` at $H = 27$ and `![11, 5, 2]` at $H = 18$, proving `not_isPropConsistent_repairedDivisorCounterRule` and `exists_divisorMethod_not_isPropConsistent`.

### 2. Nearest-Integer Scaling Bound Typo (Section 3, Lemma 1(ii))

- **Source location**: `Proportional-Consistency-Arxiv-111023mj.tex`, line 147.
- **Note**: Lemma 1(ii) states that if $[q_i] = k_i \pm t$ for $t \ge 0$ and $\lambda < 1$, then $[\lambda q_i] = \lambda k_i$ whenever $\lambda \le 2t + 1$. Since $0 < \lambda < 1$ and $t \ge 0$, $\lambda \le 2t + 1$ holds automatically for every $\lambda < 1$, which would force $[\lambda q_i] = \lambda k_i$ unconditionally; the proof uses $\lambda (t + 1/2) \le 1/2$, i.e., $\lambda \le 1 / (2t + 1)$.
- **Lean counterexample & repair** ([`Rounding.lean`](Papers/arxiv_2311_06969/Rounding.lean)):
  - `lemma1_literal_bound_counterexample` gives $q = 3$, $k = 2$, $t = 1$, $\lambda = 1/2 < 1 \le 2t + 1$, where $\lambda k = 1 \in \mathbb{Z}_{>0}$ and $[q] = [3] = 3 = k + t$, yet $[\lambda q] = [3/2] = 2 \ne 1 = \lambda k$.
  - `round_mul_eq_of_le_inv_add`, `round_mul_eq_of_le_inv_sub`, `nearestSeat_mul_eq_of_le_inv_add`, and `nearestSeat_mul_eq_of_le_inv_sub` establish the exactness conclusion under the sharp hypothesis $\lambda \le 1 / (2t + 1)$.

### 3. Set-Valued Tie Quantification in Quota-Set Characterization (Section 3, Proposition 2(ii))

- **Source location**: `Proportional-Consistency-Arxiv-111023mj.tex`, line 179.
- **Note**: In the converse direction of Proposition 2, the statement is phrased using single-valued notation $F(\mathbf{v}, \lambda H) = \lambda \mathbf{h}$ (and without stating nonemptiness of $F(\mathbf{v}, \lambda H)$). For general set-valued apportionment methods (Section 2, line 83), assuming only that $\lambda \mathbf{h}$ has the same lower/upper quota sets as $\mathbf{h}$ when $\lambda \mathbf{h} \in F(\mathbf{v}, \lambda H)$ does not prevent $F(\mathbf{v}, \lambda H)$ from containing additional distinct allocations with different quota sets.
- **Lean counterexample & repair** ([`Rounding.lean`](Papers/arxiv_2311_06969/Rounding.lean)):
  - `parityQuotaMethod` (`not_isPropConsistent_parityQuotaMethod`, `parityQuotaMethod_quotaSet_scaled_eq_of_mem`) exhibits a quota-satisfying method where every $\mathbf{h}' \in F(\mathbf{v}, \lambda H)$ agrees with $\lambda \mathbf{h}$ on quota sets whenever $\lambda \mathbf{h} \in F(\mathbf{v}, \lambda H)$, yet proportional consistency fails because $F(\mathbf{v}, \lambda H)$ contains other allocations at odd house sizes.
  - `scaled_eq_singleton_of_quotaSet_eq` and `isPropConsistent_of_quotaSet_eq` prove that if $(F\,\mathbf{v}\,(\lambda H)).\mathrm{Nonempty}$ and every $\mathbf{h}' \in F(\mathbf{v}, \lambda H)$ has the same lower and upper quota sets as $\mathbf{h}$, then $F(\mathbf{v}, \lambda H) = \{\lambda \mathbf{h}\}$ and $F$ is proportionally consistent.

### 4. Shifted-Quota Upper/Lower Set Invariance Remark (Section 3, Discussion Before Proposition 3)

- **Source location**: `Proportional-Consistency-Arxiv-111023mj.tex`, line 188.
- **Note**: Before Proposition 3, the text states that Lemma 1 and Proposition 2 remain true when quotas $q_i$ are replaced by shifted quotas $q_i^s = (H + s) v_i / V$, so that the same states receive their shifted upper or lower quota after scaling by $\lambda < 1$. Because $(H + s)\lambda \ne \lambda H + s$ when $s > 0$, shifted quotas do not scale multiplicatively by $\lambda$, and a state can receive its shifted ceiling at $H$ while receiving its shifted floor at $\lambda H$.
- **Lean counterexample & repair** ([`QuotaMethods.lean`](Papers/arxiv_2311_06969/QuotaMethods.lean)):
  - `shiftQuota_ceil_not_invariant` exhibits $s = 1/2$, $\mathbf{v} = (3, 3, 1)$, $H = 4$, $\mathbf{h} = (2, 2, 0)$, and $\lambda = 1/2$, where state $1$ receives $h_1 = 2 = \lceil q_1^{1/2}(\mathbf{v}, 4) \rceil = \lceil 27/14 \rceil$ at $H = 4$, whereas at $\lambda H = 2$ its scaled allocation is $1 = \lfloor 15/14 \rfloor \ne \lceil 15/14 \rceil = 2$.
  - `shiftQuotaMethod_isPropConsistent` proves Proposition 3 directly via remainder comparison on $q_i^s - \lfloor q_i^s \rfloor$ without invoking shifted-quota ceiling invariance.

### 5. Boundary $\lambda = 1/2$ for Five-State NIS (Section 3, Proposition 9(ii))

- **Source location**: `Proportional-Consistency-Arxiv-111023mj.tex`, line 291.
- **Note**: Proposition 9(ii) states that NIS is proportionally consistent for $n = 5$ when $\lambda \le 1/2$. In the proof (line 303), the bound $q_2 < h_2 - 1/(2\lambda)$ is used to deduce $q_2 < h_2 - 1$, which holds when $\lambda < 1/2$ but becomes $q_2 < h_2 - 1$ with non-strict $1/(2\lambda) = 1$ at $\lambda = 1/2$, allowing $q_2 \in (h_2 - 1, h_2 - 1/2)$. At $\lambda = 1/2$, proportional consistency fails.
- **Lean counterexample & repair** ([`NearestIntegerSequential.lean`](Papers/arxiv_2311_06969/NearestIntegerSequential.lean)):
  - `not_isPropConsistent_nis_five_eq_half` shows that for $\mathbf{v} = (15, 11, 7, 6, 5)$, $H = 22$, and $\lambda = 1/2$, NIS allocates $(8, 6, 4, 2, 2)$ at $H = 22$ (where nearest-integer quotas $(8, 6, 4, 3, 3)$ sum to $24$), whereas at $\lambda H = 11$ (where nearest-integer quotas $(4, 3, 2, 2, 1)$ sum to $12$) NIS allocates $(4, 3, 2, 2, 0) \ne (4, 3, 2, 1, 1)$.
  - `nisMethod_isPropConsistent_five_lt_half` proves the sharp amended result for $n = 5$ under strict inequality $0 < \lambda < 1/2$.

### 6. Numerical Constants in Two Counterexample Proofs (Section 3, Line 312 & Section 4, Lemma 4)

- **Source location**: `Proportional-Consistency-Arxiv-111023mj.tex`, line 312 (Section 3) and line 352 (Section 4, proof of Lemma 4).
- **Note**:
  1. In the $n = 5$, $\lambda = 4/5$ NIS counterexample (line 312), the population vector is written as $\mathbf{p} = \frac{1}{75}(14.375, 9.35, 5.425, 5.425, 5.425)$, whose raw components sum to $40$ rather than $75$; normalizing by the actual sum $40$ yields the exact quotas and apportionments $(15, 10, 5, 5, 5)$ at $H = 40$ and $(13, 7, 4, 4, 4) \ne (12, 8, 4, 4, 4)$ at $H = 32$.
  2. In the proof of Lemma 4 (line 352) for $\mathbf{v} = (48569, 41012, 8200, 1115, 1095)$, the text writes $\lceil 36 p_2 \rceil \le 18$ and deduces $p_2 / (\hat{h}_2 + s) > p_4 / s$ for all $s \in [0.5, 1]$. At $\hat{h}_2 = 18$ and $s = 0.5$, $p_2 / 18.5 = 41012 / (18.5 \cdot 99991) < 1115 / (0.5 \cdot 99991) = p_4 / 0.5$; however, the true ceiling is $\lceil 36 p_2 \rceil = 15$, and for all $\hat{h}_2 \le 15$ and $s \in [0.5, 1]$ the inequality $p_2 / (\hat{h}_2 + s) > p_4 / s$ holds.
- **Lean verification & repair** ([`NearestIntegerSequential.lean`](Papers/arxiv_2311_06969/NearestIntegerSequential.lean), [`QuotatoneCounterexamples.lean`](Papers/arxiv_2311_06969/QuotatoneCounterexamples.lean)):
  - `line312_weights_sum_ne_one` verifies that $(1/75)\sum_i v_i = 40/75 \ne 1$, and `nis_five_gt_half_example` proves the counterexample on $(14.375, 9.35, 5.425, 5.425, 5.425)$.
  - `paperLimit1_bound_insufficient` verifies that $\hat{h}_2 = 18$ fails at $s = 1/2$, while `limit1_stationary` proves Lemma 4 using the exact ceiling $\lceil 36 p_2 \rceil = 15$.

## Source & Attribution

- **Title**: *Proportional Consistency of Apportionment Methods*
- **Author(s)**: Michael A. Jones, David McCune, Jennifer M. Wilson
- **Copyright**: Copyright © 2023 Michael A. Jones, David McCune, Jennifer M. Wilson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.06969 (`arXiv:2311.06969v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All definitions, propositions, lemmas, and counterexamples in `arXiv:2311.06969v1` are formalized in `Papers.arxiv_2311_06969` and verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).
- Six minor statement and proof discrepancies identified during formalization (involving fencepost indices, a literal typo `λ ≤ 2t + 1` for `λ ≤ 1 / (2t + 1)`, set-valued tie handling, shifted-quota upper-set invariance, the `n = 5, λ = 1 / 2` boundary for NIS, and numerical constants in two counterexample proofs) are documented with compiling disproofs and sharp amended theorems in `## Formalization Notes`.

## Module Map

| Source Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 2: Preliminaries | [`Defs.lean`](Papers/arxiv_2311_06969/Defs.lean) | `totalPop`, `popProp`, `quota`, `shiftQuota`, `nearestSeat`, `ApportionmentMethod`, `IsHomogeneous`, `IsWeaklyProportional`, `IsPropConsistent`, `IsProportional`, `SatisfiesQuota`, `IsRoundingRule`, `divisorMethod`, `stationaryRule`, `hillHuntingtonRule`, `deanRule`, `shiftQuotaMethod`, `larMethod`, `smlMethod`, `lqeMethod`, `suqMethod`, `nieMethod`, `nisMethod` |
| Section 3: Divisor methods | [`DivisorMethods.lean`](Papers/arxiv_2311_06969/DivisorMethods.lean) | `divisorMethod_isPropConsistent_of_ineqs`, `stationaryRule_isPropConsistent`, `hillHuntingtonRule_isPropConsistent`, `deanRule_isPropConsistent`, `stationaryRule_isProportional`, `hillHuntingtonRule_isProportional`, `deanRule_isProportional`, `not_isPropConsistent_repairedDivisorCounterRule`, `exists_divisorMethod_not_isPropConsistent` |
| Section 3: Rounding & quota-set criteria | [`Rounding.lean`](Papers/arxiv_2311_06969/Rounding.lean) | `natFloor_mul_eq_of_natFloor_eq`, `natCeil_mul_eq_of_natCeil_eq`, `nearestSeat_mul_bounds_add`, `nearestSeat_mul_bounds_sub`, `nearestSeat_mul_eq_of_le_inv_add`, `nearestSeat_mul_eq_of_le_inv_sub`, `nearestSeat_mul_eq_of_nearestSeat_eq`, `isInt_quota_iff_isInt_scaled`, `card_upperQuotaSet_scaled_eq`, `card_lowerQuotaSet_scaled_eq`, `lowerQuotaSet_scaled_eq_of_isPropConsistent`, `upperQuotaSet_scaled_eq_of_isPropConsistent`, `isPropConsistent_of_quotaSet_eq` |
| Section 3: Quota-based methods | [`QuotaMethods.lean`](Papers/arxiv_2311_06969/QuotaMethods.lean) | `shiftQuotaMethod_isPropConsistent`, `shiftQuotaMethod_isProportional`, `larMethod_isProportional`, `smlMethod_isProportional`, `lqeMethod_isPropConsistent`, `lqeMethod_isProportional`, `suqMethod_isPropConsistent`, `suqMethod_isProportional` |
| Section 3: Nearest-integer bounds & NIE | [`NearestInteger.lean`](Papers/arxiv_2311_06969/NearestInteger.lean) | `abs_sum_nearestSeat_sub_le`, `sum_nearestSeat_scaled_eq_of_eq`, `sum_nearestSeat_scaled_bounds_of_le`, `sum_nearestSeat_scaled_bounds_of_ge`, `sum_nearestSeat_scaled_eq_of_le_inv`, `nisMethod_scaled_of_le_third`, `nieMethod_scaled_of_le_inv`, `nieMethod_isPropConsistent`, `nieMethod_isProportional` |
| Section 3: Nearest-integer sequential (NIS) | [`NearestIntegerSequential.lean`](Papers/arxiv_2311_06969/NearestIntegerSequential.lean) | `not_isPropConsistent_nisMethod`, `nisMethod_isPropConsistent_of_le_four`, `nisMethod_isPropConsistent_five_lt_half`, `not_isPropConsistent_nis_five_eq_half`, `nis_five_gt_half_example` |
| Section 4: Quotatone foundations | [`QuotatoneFoundations.lean`](Papers/arxiv_2311_06969/QuotatoneFoundations.lean) | `upperEligibleSet`, `lowerLookaheadSet`, `lowerDeficitSum`, `lowerEligibleSet`, `eligibleSet`, `IsHouseMonotoneSeq`, `IsEligStepSeq`, `IsQuotatoneSeq`, `quotatoneMethod`, `upperEligibleSet_nonempty`, `eligibleSet_nonempty`, `alphaMin_le_max_ceil_of_lowerEligibleSet_ne_univ`, `isEligStepSeq_iff_isHouseMonotone_and_satisfiesQuota`, `quotatoneMethod_satisfiesQuota`, `quotatoneMethod_nonempty` |
| Section 4: Quotatone counterexample (`s ∈ [1/2, 1]`) | [`QuotatoneCounterexamples.lean`](Papers/arxiv_2311_06969/QuotatoneCounterexamples.lean) | `quotatoneCounterVec1`, `limit1_stationary`, `quota1_eq_40`, `quota1_eq_30`, `quota1_not_isPropConsistent` |
| Section 4: Quotatone counterexample (`s ∈ [0, 1/2]` & Hill–Huntington) | [`QuotatoneLowerShift.lean`](Papers/arxiv_2311_06969/QuotatoneLowerShift.lean) | `quotatoneCounterVec2`, `limit2`, `limit2_stationary`, `limit2_hillHuntington`, `quota2_eq_175`, `quota2_eq_140`, `quota2_not_isPropConsistent`, `quota2_not_isPropConsistent_stationary`, `quota2_not_isPropConsistent_hillHuntington` |
| Root umbrella | [`Papers/arxiv_2311_06969/`](Papers/arxiv_2311_06969/) | Re-exports all modules in `Papers.arxiv_2311_06969` |
