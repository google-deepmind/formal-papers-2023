# Bagging Provides Assumption-free Stability (`arXiv:2301.12600v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, algorithms, resampling distributions,
theorems, corollaries, and proofs in Jake A. Soloff, Rina Foygel Barber, and Rebecca Willett,
*"Bagging Provides Assumption-free Stability"* (`arXiv:2301.12600v3`).

## Formalization Notes

All numbered theorems, corollaries, definitions, and proofs in Jake A. Soloff, Rina Foygel Barber,
and Rebecca Willett, *"Bagging Provides Assumption-free Stability"* (`arXiv:2301.12600v3`) hold as
stated under their standing conventions. Two minor prose display discrepancies in `src/body.tex` are
recorded below together with their compiling counterexamples and exact formalized statements.

### 1. Section 2 (`src/body.tex`, lines 101–105): Lipschitz Loss Stability Scaling

- **Source statement (`arXiv:2301.12600v3`, `src/body.tex`, lines 101–105)**: After defining
  average-case $(\varepsilon, \delta)$-stability with respect to a loss $\ell(\hat{f}(x), y)$ via
  $$\frac{1}{n}\sum_{i=1}^n \mathbb{P}_\xi\bigl\{\lvert \ell(\hat{f}(x), y) - \ell(\hat{f}^{\setminus i}(x), y)\rvert > \varepsilon\bigr\} \le \delta,$$
  the prose remarks that if $\mathcal{A}$ is $(\varepsilon, \delta)$-stable in the sense of
  Definition 4 (Section 2), then it is $(\varepsilon / L, \delta)$-stable
  with respect to any loss $\ell$ that is $L$-Lipschitz in its first argument.
- **Note**: Because $L$-Lipschitz continuity bounds loss differences by
  $\lvert \ell(u_1, y) - \ell(u_2, y)\rvert \le L \lvert u_1 - u_2\rvert$, controlling
  $\lvert \hat{f}(x) - \hat{f}^{\setminus i}(x)\rvert \le \varepsilon$ scales the loss threshold by
  a factor of $L$ rather than $1 / L$ (matching Corollary 16, Section 5.3.2, which
  uses the product $L \beta_{n,m,B}$). For $L = 2$, $\varepsilon = 1$, $\delta = 0$, $n = 2$, the
  deterministic $[0, 1]$-valued algorithm returning $1$ on datasets of size $2$ and $0$ on datasets
  of size $1$ is $(1, 0)$-stable, whereas for the nonnegative $2$-Lipschitz loss
  $\ell(u, y) = 2\lvert u\rvert$ we have $\lvert \ell(1, 0) - \ell(0, 0)\rvert = 2 > 1 / 2 = \varepsilon / L$.
- **Formalized resolution**:
  - Counterexample: `Papers.arxiv_2301_12600.not_isLossAverageCaseStable_div_lip` in
    `Papers/arxiv_2301_12600/Defs.lean`.
  - Sharp statement (`(L * ε, δ)`-stability for $L > 0$):
    `Papers.arxiv_2301_12600.IsAverageCaseStable.isLossAverageCaseStable` in
    `Papers/arxiv_2301_12600/Defs.lean`.

### 2. Section 5.2 (`src/body.tex`, lines 460–466): Boundary Case $\varepsilon = p$ for In-Sample Perturbations of $\mathcal{A}^\dagger$

- **Source statement (`arXiv:2301.12600v3`, `src/body.tex`, lines 460–466)**: For a dataset with
  pairwise distinct covariates $x_1, \dots, x_n$ and the covariate-memorizing base algorithm
  $\mathcal{A}^\dagger(\mathcal{D})(x) = \mathbf{1}\{\exists (\tilde{x}, \tilde{y}) \in \mathcal{D} : \tilde{x} = x\}$,
  the prose display writes
  $$\frac{1}{n}\sum_{i=1}^n \mathbf{1}\bigl\{\lvert \hat{f}_\infty^\dagger(x_i) - \hat{f}_\infty^{\dagger\setminus i}(x_i)\rvert > \varepsilon\bigr\} = \begin{cases} 1 & \text{if } \varepsilon \le p, \\ 0 & \text{if } \varepsilon > p. \end{cases}$$
- **Note**: For every $i \in [n]$, $\hat{f}_\infty^\dagger(x_i) = p$ and
  $\hat{f}_\infty^{\dagger\setminus i}(x_i) = 0$, so
  $\lvert \hat{f}_\infty^\dagger(x_i) - \hat{f}_\infty^{\dagger\setminus i}(x_i)\rvert = p$. At the
  boundary $\varepsilon = p$, the strict inequality $p > \varepsilon$ inside the indicator is false,
  so the indicator average equals $0$ rather than $1$.
- **Formalized resolution**:
  - Unconditional counterexample (on $\mathcal{X} = \mathbb{R}$, $\mathcal{Y} = \mathbb{R}$,
    $n = 2$, symmetric nondegenerate 1-element subbagging with $p = 1 / 2$, and distinct covariates,
    showing the indicator average at $\varepsilon = p$ equals $0 \ne 1$):
    `Papers.arxiv_2301_12600.exists_memorizingAlg_inSample_avg_at_inclusionProb_ne_one` in
    `Papers/arxiv_2301_12600/HardnessAndAlternatives.lean`.
  - General boundary evaluation at $\varepsilon = p$:
    `Papers.arxiv_2301_12600.memorizingAlg_inSample_avg_at_inclusionProb_eq_zero` in
    `Papers/arxiv_2301_12600/HardnessAndAlternatives.lean`.
  - Exact indicator average (`1` if $\varepsilon < p$ and `0` if $\varepsilon \ge p$):
    `Papers.arxiv_2301_12600.memorizingAlg_inSample_avg` in
    `Papers/arxiv_2301_12600/HardnessAndAlternatives.lean`.

## Source & Attribution

- **Title**: *Bagging Provides Assumption-free Stability*
- **Author(s)**: Jake A. Soloff, Rina Foygel Barber, Rebecca Willett
- **Copyright**: Copyright © 2023 Jake A. Soloff, Rina Foygel Barber, Rebecca Willett (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.12600 (`arXiv:2301.12600v3`); arXiv stat.ML (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical coverage**: All definitions, algorithms, resampling schemes in Table 1, main and
  appendix theorems, and corollaries in `arXiv:2301.12600v3` are formalized inside
  `namespace Papers.arxiv_2301_12600`. Empirical simulation plots in Section 6 and literature
  discussion in Section 7 contain no formal theorem statements and are outside formalization scope.
- **Source notes**: Two minor prose formula discrepancies in `src/body.tex` (the Lipschitz scaling
  remark in Section 2 and the $\varepsilon = p$ boundary case of the in-sample display in
  Section 5.2) are documented in `## Formalization Notes` with compiling counterexamples and exact
  amended statements.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2301_12600/` | Top-level umbrella re-exporting all modules of the formalization. |
| `Papers/arxiv-2301.12600/Defs.lean` | Uniform seed measure `unitUniform`, `LearningAlg`, `bagDataset`, `looDataset`, `replaceOneDataset`, `genericBagging` (Algorithm 1), `derandBagging` (Algorithm 2), and stability definitions (Definitions 1, 3, 4, 11, loss stability, expectation stability, random hypothesis stability, and replace-one hypothesis stability). |
| `Papers/arxiv-2301.12600/Resampling.lean` | Permutation-invariant resampling (`IsSymmetricResampling`, Assumption 5), parameters `inclusionProb` ($p$) and `negInclusionCov` ($q$, bridged to `ProbabilityTheory.covariance`, Definition 6), nondegeneracy (`IsNondegenerateResampling`, Assumption 7), conditional resampling `condResampling` ($\mathcal{Q}_{n-1}$, Equation (6)), leave-one-out expectation identity, signed indicator variance identity, and $q \le p(1 - p)/(n - 1)$. |
| `Papers/arxiv-2301.12600/BoundedStability.lean` | Worst-case $(p, \delta)$-stability (Theorem 14(i)), bounded-output average-case stability of derandomized bagging (Theorem 8 and Footnote 5), finite-$B$ Hoeffding/McDiarmid concentration and stability of generic bagging (Theorem 9), and $\ell_k$-norm interpolation for all $k > 0$ (Theorem 18). |
| `Papers/arxiv-2301.12600/ResamplingSchemes.lean` | Concrete resampling distributions from Table 1 (`subbaggingResampling`, `bernoulliSubbaggingResampling`, `classicalBaggingResampling`, `poissonizedBaggingResampling`), exact $(p, q)$ formulas, symmetry, nondegeneracy, conditional closure of subbagging, and pushforward to `TauCeti.Probability.hypergeometricMeasure`. |
| `Papers/arxiv-2301.12600/Tightness.lean` | Subbagging stability guarantees (Theorem 2 and finite-$B$ bag-count specialization) and tightness lower bound via the threshold algorithm $\mathcal{A}^\sharp$ (`sharpAlg`) and the hypergeometric distribution (Theorem 10). |
| `Papers/arxiv-2301.12600/UnboundedExtensions.lean` | Unbounded-output $(\varepsilon, \delta, \mathcal{R}^*)$-stability and empirical-range bounds (Theorem 12, including unconditional finite-support specialization), adaptively clipped bagging (Algorithm 3 and Theorem 13), observed response-range clipping $[\min_i Y_i, \max_i Y_i]$ with $\delta_I = 2/n$, and finite-$B$ unbounded and adaptively clipped guarantees (Theorems 19 and 20, Appendix B). |
| `Papers/arxiv-2301.12600/HardnessAndAlternatives.lean` | Worst-case hardness via the covariate-memorizing algorithm $\mathcal{A}^\dagger$ (`memorizingAlg`, Theorem 14(ii)) and in-sample perturbation analysis, stability in expectation at level $\beta_{n,m,B}$ (Corollary 15), random hypothesis stability at level $L\beta_{n,m,B}$ (Corollary 16), random replace-one hypothesis stability at level $2L\beta_{n,m,B}$ (Corollary 17, Section 5.3.3), and joint intended-domain non-vacuity witnesses. |

## Source-to-Lean Correspondence

| Source item (`arXiv:2301.12600v3`) | Lean declaration(s) |
|:--- |:--- |
| Definition 1 (Section 1.1) | `IsDetAverageCaseStable`, `isAverageCaseStable_det_iff` |
| Theorem 2 (Section 1.1) | `subbagging_derand_averageCaseStable`, `subbagging_generic_averageCaseStable`, `subbagging_generic_averageCaseStable_of_bags_ge` |
| Definition 3 (Section 2) | `IsWorstCaseStable`, `IsDerandBaggingWorstCaseStable` |
| Definition 4 (Section 2) | `IsAverageCaseStable`, `IsBaggingAverageCaseStable`, `IsDerandBaggingAverageCaseStable` |
| Algorithm 1 (Section 3.1) | `genericBagging` |
| Algorithm 2 (Section 3.1) | `derandBagging` |
| Assumption 5 (Section 3.2) | `IsSymmetricResampling` |
| Definition 6 (Section 3.2) | `inclusionProb`, `negInclusionCov`, `IsSymmetricResampling.negInclusionCov_eq_neg_covariance` |
| Table 1 (Section 3.2) | `subbaggingResampling`, `bernoulliSubbaggingResampling`, `classicalBaggingResampling`, `poissonizedBaggingResampling` (+ `inclusionProb_*`, `negInclusionCov_*`, `isNondegenerateResampling_*`) |
| Assumption 7 (Section 3.2) | `IsNondegenerateResampling` |
| Equation (6) (Section 3.2) | `condResampling` |
| Theorem 8 (Section 4.1) & Footnote 5 | `derandBagging_isDerandBaggingAverageCaseStable`, `derandBagging_isDerandBaggingAverageCaseStable_of_le`, `derandBagging_avg_ge_le` |
| Theorem 9 (Section 4.1) | `genericBagging_isBaggingAverageCaseStable` |
| Theorem 10 (Section 4.2) | `not_isDerandBaggingAverageCaseStable_sharpAlg`, `exists_alg_not_subbagging_averageCaseStable` |
| Definition 11 (Section 5.1) | `IsScaleAverageCaseStable`, `IsDerandBaggingScaleAverageCaseStable`, `IsBaggingScaleAverageCaseStable` |
| Theorem 12 (Section 5.1) | `derandBagging_isDerandBaggingScaleAverageCaseStable`, `unboundedStdScale_le_empRange`, `derandBagging_isDerandBaggingScaleAverageCaseStable_of_support_finite` |
| Algorithm 3 (Section 5.1.1) | `clipInterval`, `clippedGenericBagging`, `clippedDerandBagging` |
| Theorem 13 (Section 5.1.1) | `clippedDerandBagging_isScaleAverageCaseStable`, `clippedDerandBagging_observedResponseInterval_stable` |
| Theorem 14 (Section 5.2) | `derandBagging_isWorstCaseStable`, `derandBagging_worstCaseStable_of_inclusionProb_eq_one`, `not_isDerandBaggingWorstCaseStable_memorizing`, `exists_alg_not_isDerandBaggingWorstCaseStable` |
| Corollary 15 (Section 5.3.1) | `genericBagging_isBaggingExpectationStable` |
| Corollary 16 (Section 5.3.2) | `genericBagging_isRandomHypothesisStable` |
| Corollary 17 (Section 5.3.3, unlabelled) | `genericBagging_isReplaceOneHypothesisStable` |
| Theorem 18 (Appendix A) | `stabilityConst`, `derandBagging_lp_mean_le` |
| Theorem 19 (Appendix B) | `supInfRange`, `genericBagging_isBaggingScaleAverageCaseStable` |
| Theorem 20 (Appendix B, unlabelled finite-$B$ clipped) | `clippedGenericBagging_isScaleAverageCaseStable`, `clippedGenericBagging_observedResponseInterval_stable` |
