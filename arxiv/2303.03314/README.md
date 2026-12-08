# Efficiency of the Multisection Method (`arXiv:2303.03314v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of J. S. C. Prentice, *Efficiency of the Multisection Method*, dated
`20 February 2023` (`arXiv:2303.03314v1`, compiled source
`N_Section_efficiency_arXiv.tex`).

## Source & Attribution

- **Title**: *Efficiency of the Multisection Method*
- **Author(s)**: J. S. C. Prentice
- **Copyright**: Copyright © 2023 J. S. C. Prentice (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.03314 (`arXiv:2303.03314v1`); DOI: https://doi.org/10.1016/j.jcmds.2024.100106; Journal of Computational Mathematics and Data Science 13 (2024) 100106
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

Every theorem in the formalization is proved in namespace `Papers.arxiv_2303_03314` under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero
non-standard axioms.

**Included (Sections 2–6):**

- **Section 2 (Multisection and Lambert $W$ foundations):** bisection ($N = 2$) and general
  $N$-section ($N \ge 2$) bracket contraction, equispaced nodes, and intermediate-value root
  containment; solution of $y e^y = x$ ($x > 0$) via the principal Lambert $W$ branch and
  $e^{W_0(x)} = x / W_0(x)$.
- **Section 3 (Efficiency theory):** exact least integer iteration counts `minIterations` and
  binary64 precision $\mu = 2^{-52}$; strict monotonicity of evaluation-count cost $T_f(N)$
  making bisection optimal for $T_f$; continuous and discrete global minimization of physical time
  $T_t(N) = (m N + c) \ln((b - a) / \mu) / \ln N$, recovery of $T_f$ at $m = 1, c = -1$ and strict
  monotonicity (no interior minimum) when $m + c \le 0$, optimality at
  $N_{\min}(R) = R / W_0(R e^{-1}) > e > 2$ ($R = c / m > 0$), unconditional superiority of
  trisection ($N = 3$) over bisection ($N = 2$), existence of a discrete integer minimizer
  $N^* \ge 3$ over $\mathbb{N}_{\ge 2}$, relative efficiency
  $\mathrm{RelEff}(R) = T_t(N_{\min}) / T_t(2) < 1$, full monotonicity and limiting behavior as
  $R \to 0^+$ and $R \to +\infty$, and quantitative Figure 1–2 range bounds over
  $R \in [10^{-2}, 10^4]$ (`figure1_figure2_range_bounds`).
- **Sections 4 & 5 (Numerical benchmarks and conclusions):** analytical verification of all six
  Table 1 test functions on their respective brackets (continuity, strict endpoint sign change,
  unique root, and $N$-section convergence for every $N \ge 2$); rigorous bounds on
  $N_{\min}(R)$ and $\mathrm{RelEff}(R)$ at the printed ratios
  $R \in \{273, 217, 551, 360, 118, 144\}$ together with discrete integer optimality
  ($N^* \ge 42$, $\mathrm{RelEff} \in (0.17, 0.25)$). Notice that the printed Table 1 integers
  $67$ and $49$ (and $\mathrm{RelEff} = 0.236$) for rows 2 and 6 arise from unrounded fitted
  ratios near $216.6$ and $143.6$ whose three-significant-figure display values are
  $2.17 \times 10^2$ and $1.44 \times 10^2$; both exact and three-significant-figure sensitivity
  bounds are formalized.
- **Section 6 (Appendix):** linear convergence of the bisection error bound
  $B_{i+1} \le \frac{1}{2} B_i \to 0$, arbitrary prescribed precision, exact nonvanishing
  $(b - a) / 2^z > 0$ over $\mathbb{R}$ contrasted with IEEE-754 binary64 exponent overflow
  at $z = 1024$ and round-to-nearest-even midpoint collapse (`FloatingPoint.rnBinade`), concrete
  instantiation of the Cheng--Lu (1985) counterexample on $f(x) = x - \sum_{k=1}^{\infty} 2^{-k^2}$
  with 15-decimal root verification ($|p - 0.564468413605939| < 5 \cdot 10^{-16}$), binary64
  midpoint collapse witness at $k = 54$ (`chengLuFn_midpoint_collapses_at_54`), and the
  constant-ratio $1/2$ witness $f(x) = x - 1/3$.

**Empirical / hardware measurements:**

- Platform-specific MATLAB R2022b wall-clock loop timings, graphical rendering of Figures 1–4,
  and empirical least-squares goodness-of-fit coefficients ($r^2$) in Section 4 are hardware
  measurements rather than deductive mathematical statements.

## Module Map

| Paper section | Lean module | Namespace | Highlights |
| :--- | :--- | :--- | :--- |
| Umbrella | `Papers/arxiv_2303_03314/` | `Papers.arxiv_2303_03314` | Re-exports all modules |
| Sections 2–3 | `Papers/arxiv_2303_03314/EfficiencyModel.lean` | `Papers.arxiv_2303_03314` | `minIterations`, `evalCost`, `physicalTime`, `optimalSections`, `strictMonoOn_physicalTime_of_add_nonpos`, `isMinOn_physicalTime_optimalSections` |
| Section 3 | `Papers/arxiv_2303_03314/RelativeEfficiency.lean` | `Papers.arxiv_2303_03314` | `relEff`, `physicalTime_three_lt_two`, `exists_isMinOn_nat_physicalTime`, `figure1_figure2_range_bounds`, `table1_sin_cos_witness` |
| Section 4 (defs) | `Papers/arxiv_2303_03314/BenchmarkFunctions.lean` | `Papers.arxiv_2303_03314` | `benchSinCos` .. `benchLogSqSubSeven`, `benchSinCos_spec` .. `benchLogSqSubSeven_spec` |
| Sections 4–5 | `Papers/arxiv_2303_03314/NumericalBenchmarks.lean` | `Papers.arxiv_2303_03314` | Table 1 enclosures, rounded sensitivity, `table1_summary_benchmarks` |
| Section 6 | `Papers/arxiv_2303_03314/Appendix.lean` | `Papers.arxiv_2303_03314` | `bisection_error_bound_convergence`, `binary64MaxNormal_lt_two_pow_1024`, `bisection_midpoint_collapses_binary64`, `chengLuFn`, `chengLuRoot_digits_15`, `chengLuFn_midpoint_collapses_at_54`, `subOneThird_linear_convergence_witness` |
| Reusable prerequisites | `PaperLib/NumericalAnalysis/Multisection/{Basic,BisectionRatio}.lean`, `PaperLib/NumericalAnalysis/FloatingPoint/Binade.lean`, `PaperLib/Analysis/SpecialFunctions/{LambertW,LogarithmicMean}.lean` | `NumericalAnalysis`, `FloatingPoint`, `Real` | General $N$-section iteration, ceiling step counts, `multisectionBound`, Cheng--Lu theory, binary64 rounding, Lambert $W$, logarithmic mean |

## Formalization Notes

### 1. Infimum and non-attainment of a minimum for $N_{\min}(R)$ (Section 3, `N_Section_efficiency_arXiv.tex:219`, `arXiv:2303.03314v1`)

- **Source statement (`N_Section_efficiency_arXiv.tex:219`, `arXiv:2303.03314v1`):**
  *"The minimum value of $N_{\min}$ is $2.73$."*
- **Mathematical note:** For $R = c / m > 0$ ($m, c > 0$), the optimal real section count
  $$N_{\min}(R) = \frac{R}{W_0(R e^{-1})} = \exp\bigl(W_0(R e^{-1}) + 1\bigr)$$
  is strictly increasing on $(0, \infty)$ with right-hand limit
  $\lim_{R \to 0^+} N_{\min}(R) = e \approx 2.718281828\ldots$ and $N_{\min}(R) > e$ for every
  $R > 0$. At the left endpoint $R = 10^{-2}$ of Figure 1's plotted domain $[10^{-2}, 10^4]$,
  $N_{\min}(1 / 100) \approx 2.72826 \in (2.728, 2.729)$, which rounds to $2.73$ at two decimal
  places. Consequently, $N_{\min}$ has infimum $e < 2.73$ and attains no minimum on $(0, \infty)$,
  and even on $[10^{-2}, \infty)$ or $[10^{-2}, 10^4]$ the value $N_{\min}(1 / 100)$ is strictly
  below $2.73$. All downstream conclusions of Section 3 remain unaffected because $e > 2$ still
  strictly exceeds bisection ($N = 2$).
- **Lean counterexample & sharp repaired statements**
  (`Papers/arxiv_2303_03314/EfficiencyModel.lean` and
  `Papers/arxiv_2303_03314/RelativeEfficiency.lean`, namespace `Papers.arxiv_2303_03314`,
  standard Lean axioms only):
  - `Papers.arxiv_2303_03314.exp_one_lt_optimalSections`: strict lower bound $e < N_{\min}(R)$
    for all $R > 0$.
  - `Papers.arxiv_2303_03314.strictMonoOn_optimalSections`,
    `Papers.arxiv_2303_03314.tendsto_optimalSections_nhdsGT_zero`, and
    `Papers.arxiv_2303_03314.sInf_optimalSections_Ioi`: strict monotonicity on $(0, \infty)$,
    $\lim_{R \to 0^+} N_{\min}(R) = e$, and $\inf_{R > 0} N_{\min}(R) = e$.
  - `Papers.arxiv_2303_03314.not_exists_isLeast_optimalSections`: no attained minimum exists in
    `optimalSections '' Set.Ioi 0`.
  - `Papers.arxiv_2303_03314.optimalSections_point_zero_one_lt`,
    `Papers.arxiv_2303_03314.not_isLeast_optimalSections_273_div_100`, and
    `Papers.arxiv_2303_03314.figure1_figure2_range_bounds`: explicit disproof showing
    $2.728 < N_{\min}(1 / 100) < 2.729 < 2.73$ and that $273 / 100$ is not the least value on
    either $(0, \infty)$ or $[1 / 100, \infty)$.

## Verification

Build the paper umbrella and verify axioms and module hygiene from the repository root:

```bash
lake build
lake exe runLinter --no-build \
  'Papers.arxiv_2303_03314.EfficiencyModel' \
  'Papers.arxiv_2303_03314.RelativeEfficiency' \
  'Papers.arxiv_2303_03314.BenchmarkFunctions' \
  'Papers.arxiv_2303_03314.NumericalBenchmarks' \
  'Papers.arxiv_2303_03314.Appendix'
lake env .lake/build/bin/module-system 'Papers.arxiv_2303_03314' \
  'Papers.arxiv_2303_03314.EfficiencyModel' \
  'Papers.arxiv_2303_03314.RelativeEfficiency' \
  'Papers.arxiv_2303_03314.BenchmarkFunctions' \
  'Papers.arxiv_2303_03314.NumericalBenchmarks' \
  'Papers.arxiv_2303_03314.Appendix'
```
