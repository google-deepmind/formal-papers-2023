# A Study on the Negative Binomial Distribution Motivated by Chvátal's Theorem

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2311.06877v1`.

## Source & Attribution

- **Title**: *A study on the negative binomial distribution motivated by Chvátal's theorem*
- **Authors**: Zheng-Yan Guo, Ze-Yu Tao, and Ze-Chun Hu (College of Mathematics, Sichuan University)
- **Copyright**: Copyright © 2023 Zheng-Yan Guo, Ze-Yu Tao, and Ze-Chun Hu (retained under the source license)
- **Source**: https://arxiv.org/abs/2311.06877 (`arXiv:2311.06877v1`, 2023-11-12)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The source work is provided on an "as-is" and "as-available" basis without warranties of any kind, as set forth in Section 5 of `CC BY 4.0` (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2311_06877/` and `Papers/arxiv-2311.06877/*.lean`) and companion documentation (`README.md`) constitute an AI-generated formalization adapted from the `arXiv:2311.06877v1` preprint, translating its mathematical definitions, lemmas, and theorems into machine-checked Lean 4 proofs. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

Every mathematical definition, lemma, remark, and theorem in `arXiv:2311.06877v1` is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no additional axiomatized external results or conditional conjecture hypotheses.

The negative binomial distribution $NB(r, p)$ for real shape $r > 0$ and success probability $p \in (0, 1]$ is modeled directly by `TauCeti.Probability.negativeBinomialMeasure`, while the Pascal distribution $B^*(r, p)$ for positive integer $r$ is constructed explicitly from its binomial point masses $\binom{j - 1}{r - 1} (1 - p)^{j - r} p^r$ ($j \ge r$) as `Papers.arxiv_2311_06877.pascalMeasure` and proved equal in law to the shifted distribution $NB(r, p) + r$.

## Main Formalized Results

1. **Sharp infimum at the mean for the negative binomial distribution** (`Papers.arxiv_2311_06877.sInf_negativeBinomialMeasure_real_le_mean`, `Papers.arxiv_2311_06877.isGLB_negativeBinomialMeasure_real_le_mean`, `Papers.arxiv_2311_06877.iInf_negativeBinomialMeasure_real_le_mean`, `Papers.arxiv_2311_06877.sInf_cdf_map_cast_negativeBinomialMeasure_at_mean`, `Papers.arxiv_2311_06877.sInf_measureReal_le_expectation_of_hasLaw_negativeBinomialMeasure`):
   For every real $r > 0$,
   $$\inf_{0 < p \le 1} P\!\left(NB(r, p) \le \frac{r(1 - p)}{p}\right) = \left(\frac{r}{r + 1}\right)^r,$$
   together with the strict pointwise lower bound $(r / (r + 1))^r < P(NB(r, p) \le r(1 - p) / p)$ on $(0, 1]$ (`Papers.arxiv_2311_06877.lt_negativeBinomialMeasure_real_le_mean`, `Papers.arxiv_2311_06877.lt_measureReal_le_expectation_of_hasLaw_negativeBinomialMeasure`) and right-hand convergence as $p \to (r / (r + 1))^+$ (`Papers.arxiv_2311_06877.tendsto_negativeBinomialMeasure_real_le_mean_nhdsGT`).
2. **Affirmative resolution of the Pascal distribution conjecture** (`Papers.arxiv_2311_06877.sInf_pascalMeasure_real_le_mean`, `Papers.arxiv_2311_06877.isGLB_pascalMeasure_real_le_mean`, `Papers.arxiv_2311_06877.iInf_pascalMeasure_real_le_mean`, `Papers.arxiv_2311_06877.sInf_measureReal_le_expectation_of_hasLaw_pascalMeasure`):
   For every integer $r \ge 1$,
   $$\inf_{0 < p \le 1} P\!\left(B^*(r, p) \le \frac{r}{p}\right) = \left(\frac{r}{r + 1}\right)^r,$$
   resolving the conjecture posed in Li, Xu, and Hu (*Statistics and Probability Letters* 200 (2023), 109871), with explicit evaluations $1 / 2$, $4 / 9$, and $27 / 64$ for $r = 1, 2, 3$.
3. **Analytic and combinatorial lemmas**:
   - Incomplete-Beta integral representation of the boundary sequence $a_r(n)$ (`Papers.arxiv_2311_06877.negBinomBoundary_sum_eq_one_div_beta_mul_integral`, `Papers.arxiv_2311_06877.rpow_mul_sum_choose_one_sub_pow_eq_one_div_beta_mul_integral`, `Papers.arxiv_2311_06877.sum_Icc_choose_add_sub_one_mul_choose`).
   - Exact improper integral evaluation on $((n + 1 + r) / r, \infty)$ (`Papers.arxiv_2311_06877.integral_Ioi_sub_one_pow_mul_rpow_mul_div_sub_one`) paired with its `IntegrableOn` proof (`Papers.arxiv_2311_06877.integrableOn_Ioi_sub_one_pow_mul_rpow_mul_div_sub_one`).
   - Strict monotonicity $a_r(n) < a_r(n + 1)$ for all $n \in \mathbb{N}$ and $r > 0$ (`Papers.arxiv_2311_06877.negBinomBoundarySeq_lt_succ`, `Papers.arxiv_2311_06877.strictMono_negBinomBoundarySeq`).

## Section-to-Module Mapping

| Source section (`arXiv:2311.06877v1`) | Lean module | Key declarations |
|:--- |:--- |:--- |
| Section 1: Pascal distribution $B^*(r, p)$, negative binomial PMF `(1.1-b)`, Remark 1.2, and `(2.15)` | `Papers/arxiv-2311.06877/Pascal.lean` | `Papers.arxiv_2311_06877.pascalMeasure`, `Papers.arxiv_2311_06877.integral_id_map_cast_pascalMeasure`, `Papers.arxiv_2311_06877.map_add_negativeBinomialMeasure_eq_pascalMeasure`, `Papers.arxiv_2311_06877.negativeBinomialMeasure_real_le_mean_eq_pascalMeasure_real_le_mean`, `Papers.arxiv_2311_06877.negativeBinomialMeasure_real_singleton_eq_choose_neg` |
| Section 2: Beta/Gamma preliminaries, Lemma 2.1 `(2.1)`–`(2.6)`, Lemma 2.2 `(2.8)`–`(2.11)`, $u = 1/x$ substitution, and bound `(2.22)` | `Papers/arxiv-2311.06877/BetaIntegrals.lean` | `Papers.arxiv_2311_06877.negBinomBoundary_sum_eq_one_div_beta_mul_integral`, `Papers.arxiv_2311_06877.sum_Icc_choose_add_sub_one_mul_choose`, `Papers.arxiv_2311_06877.integral_Ioi_sub_one_pow_mul_rpow_mul_div_sub_one`, `Papers.arxiv_2311_06877.integral_rpow_sub_one_mul_one_sub_pow_eq_integral_Ioi`, `Papers.arxiv_2311_06877.integral_sub_one_pow_succ_mul_rpow_lt` |
| Sections 1 & 2: Sequence $a_r(n)$, strict monotonicity `(2.18)`, interval infimum `(2.17)`, Theorem 1.1 `(1.2)`, and Conjecture `(1.1)` | `Papers/arxiv-2311.06877/MainTheorem.lean` | `Papers.arxiv_2311_06877.negBinomBoundarySeq`, `Papers.arxiv_2311_06877.strictMono_negBinomBoundarySeq`, `Papers.arxiv_2311_06877.sInf_negativeBinomialMeasure_real_le_mean`, `Papers.arxiv_2311_06877.sInf_pascalMeasure_real_le_mean` |
| Paper umbrella | `Papers/arxiv_2311_06877/` | Re-exports `BetaIntegrals`, `Pascal`, and `MainTheorem` |
