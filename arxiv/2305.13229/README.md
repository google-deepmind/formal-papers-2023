# On a Central Limit Theorem in Renewal Theory (`arXiv:2305.13229`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Svante Janson, *On a central limit theorem in renewal theory* (`arXiv:2305.13229`, dated 22 May 2023).

## Source & Attribution

- **Title**: *On a central limit theorem in renewal theory*
- **Author**: Svante Janson (Department of Mathematics, Uppsala University)
- **Source**: `arXiv:2305.13229v1` ([https://arxiv.org/abs/2305.13229](https://arxiv.org/abs/2305.13229)), `arXiv math.PR (2023)`, submitted 2023-05-22
- **Copyright**: Copyright © 2023 Svante Janson (retained by the author under the license)
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original work and this adaptation are provided as-is and without warranties of any kind (see Section 5 of CC BY 4.0; [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2305_13229/`, `Papers/arxiv-2305.13229/*.lean`, and `README.md`) is an AI-generated mathematical formalization adapted from `main.tex`.
- **Non-Endorsement**: No endorsement of or affiliation with this formalization by Svante Janson or the licensor is implied.

## Scope & Conventions

- **Canonical carriers & generality**: Sample spaces `(Ω : Type*) [MeasurableSpace Ω]` are universe-polymorphic, interarrival times are modeled on `ℝ≥0` via `TauCeti.Probability.arrival`, `TauCeti.Probability.renewalCountNat`, `MeasureTheory.Measure.renewalMeasure`, and `MeasureTheory.Measure.renewalFunction`, stopped cycle paths live in `ProbabilityTheory.SkorokhodSpace ℝ`, and Gaussian limits use `ProbabilityTheory.gaussianReal`.
- **Indexing convention**: Lean sequences are 0-indexed (`ξ 0, ξ 1, ...` and `renewalCountNat ξ t`), whereas `main.tex` indexes renewals starting at $1$ ($\xi_1, \xi_2, \dots$ and $\tau(t) = N(t) + 1$). Thus `Y (renewalCountNat T t ω) ω` in Lean corresponds to $Y_{N(t)+1} = Y_{\tau(t)}$ in the paper, and `M 0` (`regenCycleSup Z ξ 0`) corresponds to $M_1$.
- **Càdlàg regularity**: Following Remark 1.2 (`main.tex` lines 824–827), `HasRegenerativeIncrements` incorporates càdlàg paths (`IsCadlag`), which guarantees measurability of cycle suprema and finiteness $M_0 < \infty$ everywhere.
- **Uncompiled draft material**: Text appearing after `\end{document}` in `main.tex` (lines 1923–2013) is outside the compiled paper and excluded.

## Formalization Notes

- **Closed- vs. half-open cycle intervals (Remark 1.3)**: In `main.tex` (lines 835–844), the author notes a typographical discrepancy in Serfozo (2009, Definition 2.52), which used $0 \le t < \xi_n$ rather than $0 \le t \le \xi_n$. `HasRegenerativeIncrements` formalizes the closed-interval definition, and `serfozo_open_interval_remark` confirms that on $[0, \xi_n)$ any renewal-step process $Z(t) = X_{N(t)}$ has identically zero cycle fluctuations.
- **Automatic integrability consequences**: Because `HasRegenerativeIncrements` incorporates càdlàg paths, $M_0 < \infty$ holds everywhere. Consequently, $\mathbb{E}[Z(\xi_0)]$ is finite automatically whenever $\mathbb{E}[\xi_0] < \infty$ and $Z(\xi_0) - a\xi_0 \in L^2(P)$ (Theorem 1.4), or when $\mathbb{E}[M_0^r] < \infty$ for $r \ge 2$ (Theorem 3.1). In Example 5.7 (`MeanSharpness.lean`), integrability of $Z(t)$ is explicitly proved for $\beta < \alpha$ (which holds for $\beta = p/q$, $\alpha = \beta + 1 - r$).

## Section-to-Module Mapping

| Source Section | `main.tex` | Lean Module | Key Declarations |
|:--- |:--- |:--- |:--- |
| Umbrella export | Entire paper | `Papers.arxiv_2305_13229` | Re-exports all seven modules below |
| Section 1 (Definition 1.1, Remarks 1.2–1.3, Section 1.1) | Lines 745–948 | `Papers.arxiv_2305_13229.Basic` | `HasRegenerativeIncrements`, `regenCyclePath`, `regenCycleInc`, `regenCycleSum`, `regenCycleSup`, `regenCycleSupIco`, `regenMean`, `regenDrift`, `regenCentered`, `serfozo_open_interval_remark`, `HasRegenerativeIncrements.exists_witness` |
| Theorem 1.4 & Section 2 (Remark 2.1, Lemma 2.2) | Lines 881–910, 949–1164 | `Papers.arxiv_2305_13229.CentralLimitTheorem` | `ae_tendsto_div_sqrt_zero_iff_memLp_two`, `exists_pos_forall_measureReal_abs_eval_renewalCountNat_gt_lt`, `isTightFamily_eval_renewalCountNat`, `tendstoInMeasure_mul_eval_renewalCountNat_zero`, `tendsto_measureReal_abs_mul_eval_renewalCountNat_ge_zero`, `HasRegenerativeIncrements.tendstoInDistribution_sub_mul_div_sqrt`, `HasRegenerativeIncrements.tendstoInDistribution_sub_mul_div_sqrt_real`, `HasRegenerativeIncrements.exists_clt_witness` |
| Section 3 (Theorem 3.1, Corollary 3.2) | Lines 1166–1269 | `Papers.arxiv_2305_13229.MomentConvergence` | `HasRegenerativeIncrements.uniformIntegrable_rpow_abs_sub_mul_div_sqrt`, `HasRegenerativeIncrements.tendsto_integral_abs_rpow_sub_mul_div_sqrt`, `HasRegenerativeIncrements.tendsto_integral_pow_sub_mul_div_sqrt`, `HasRegenerativeIncrements.memLp_two`, `HasRegenerativeIncrements.integrable`, `HasRegenerativeIncrements.tendsto_sub_mul_div_sqrt_integral`, `HasRegenerativeIncrements.tendsto_variance_div`, `HasRegenerativeIncrements.tendstoInDistribution_sub_integral_div_sqrt_variance`, `HasRegenerativeIncrements.exists_moment_convergence_witness` |
| Section 4 (Theorem 4.1(i)–(ii), Remark 4.2) | Lines 1272–1391 | `Papers.arxiv_2305_13229.LawOfLargeNumbers` | `HasRegenerativeIncrements.ae_tendsto_arrival_renewalCountNat_div_regenDrift`, `HasRegenerativeIncrements.tendstoInMeasure_div_regenDrift`, `HasRegenerativeIncrements.tendstoInMeasure_div_regenDrift_real`, `HasRegenerativeIncrements.ae_tendsto_div_regenDrift_iff_integrable_regenCycleSup`, `HasRegenerativeIncrements.ae_tendsto_div_regenDrift_of_integrable_regenCycleSup`, `HasRegenerativeIncrements.ae_tendsto_div_regenDrift_real_of_integrable_regenCycleSup`, `HasRegenerativeIncrements.exists_slln_witness`, `HasRegenerativeIncrements.exists_wlln_not_slln_witness` |
| Section 5 (Theorems 5.3–5.4, Lemma 5.6) | Lines 1461–1685 | `Papers.arxiv_2305_13229.MeanRates` | `tendsto_integral_eval_renewalCountNat_div_rpow`, `HasRegenerativeIncrements.integrable_eval`, `HasRegenerativeIncrements.tendsto_integral_sub_mul_div_self`, `HasRegenerativeIncrements.tendsto_integral_sub_mul_div_rpow`, `HasRegenerativeIncrements.tendsto_integral_sub_mul_div_rpow_of_lp`, `HasRegenerativeIncrements.exists_mean_rates_witness` |
| Section 5 (Theorem 5.1) | Lines 1394–1459, 1746–1824 | `Papers.arxiv_2305_13229.MeanSecondOrder` | `HasRegenerativeIncrements.integrable_mul_regenCycleSup_of_memLp_two`, `HasRegenerativeIncrements.tendsto_integral_sub_mul_of_not_isLattice`, `HasRegenerativeIncrements.tendsto_integral_sub_mul_nat_mul_of_isLatticeSpan`, `HasRegenerativeIncrements.isBigO_integral_sub_mul`, `HasRegenerativeIncrements.exists_not_isLattice_second_order_witness`, `HasRegenerativeIncrements.exists_isLatticeSpan_second_order_witness` |
| Section 5 (Example 5.7 Pareto sharpness) | Lines 1688–1744 | `Papers.arxiv_2305_13229.MeanSharpness` | `paretoRenewalLaw`, `paretoRenewalMeasure`, `paretoInterarrival`, `paretoExampleProcess`, `hasRegenerativeIncrements_paretoExampleProcess`, `regenDrift_paretoExampleProcess_eq_zero`, `measureReal_paretoExampleProcess_gt_eq`, `exists_pos_integral_paretoExampleProcess_gt`, `exists_counterexample_mean_rpow_sharpness` |
