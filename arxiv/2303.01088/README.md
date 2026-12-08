# The Asymptotic Relation Between the First Crossing Point and the Last Exit Time of Gaussian Order Statistics Sequences (`arXiv:2303.01088v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Zhijun Ning and Zhongquan Tan, *The asymptotic relation between the first crossing point and the last exit time of Gaussian order statistics sequences* (`arXiv:2303.01088v1`). All compiled definitions, lemmas, theorems, and corollaries are formalized inside `namespace Papers.arxiv_2303_01088` and exported via `Papers/arxiv_2303_01088/`, proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external megatheorem axioms.

## Source & Attribution

- **Title**: *The asymptotic relation between the first crossing point and the last exit time of Gaussian order statistics sequences*
- **Author(s)**: Zhijun Ning (spelled Zijun Ning in the TeX source), Zhongquan Tan
- **Copyright**: Copyright © 2023 Zhijun Ning, Zhongquan Tan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.01088 (`arXiv:2303.01088v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

### Paper Modules (`Papers/arxiv-2303.01088/`)

- `Papers/arxiv_2303_01088/`: Top-level umbrella re-exporting all paper modules.
- `Papers/arxiv-2303.01088/Defs.lean`: Stationary standard Gaussian sequences (`IsStationaryStdGaussianSeq`), independent-copy Gaussian arrays (`IsIndepCopyGaussianArray`), `r`-th order statistics (`orderStatSeq`, backed by `TauCeti.orderStatistic`), first crossing point (`firstCrossing`), last exit time (`lastExit`), almost-sure finiteness, all normalization functions (`normA`, `normUWeak`, `normRho`, `normB`, `normUStrongOne`, `normUStrongFull`, `maxNormA`, `maxNormBLiteral`, `maxNormBRepaired`), and Gaussian tail/Mills-ratio asymptotics.
- `Papers/arxiv-2303.01088/IidLimits.lean`: Lemma 3.2 (joint and marginal Gumbel limits for i.i.d. Gaussian order statistics) and equicorrelated window helpers.
- `Papers/arxiv-2303.01088/EquicorrelatedLimits.lean`: Lemma 3.3 (parts 1 and 2, plus literal sign-typo counterexample), Lemma 3.4 (strong-dependence tail truncation for `r = 1` and `r = d`), and Lemma 3.5 (very-strong-dependence equicorrelated window limit).
- `Papers/arxiv-2303.01088/WeakDependenceBounds.lean`: Lemma 3.1 (quantitative Gaussian order-statistic comparison inequality), literal counterexample, and weak-dependence block comparison bounds.
- `Papers/arxiv-2303.01088/WeakDependence.lean`: Theorem 2.1 (joint and marginal asymptotic independence under Berman's condition `r_n ln n → 0`) and Corollary 2.1(1).
- `Papers/arxiv-2303.01088/MaximaLimit.lean`: Theorem 1.1 (weak-dependence Gumbel limit for running maxima of Gaussian order statistics under the repaired normalization), literal counterexample to Eq. `(Th1.3)`, and a genuinely correlated non-vacuity witness.
- `Papers/arxiv-2303.01088/StrongDependence.lean`: Theorem 2.2 (parts 1 and 2, joint and marginal limits for `r = 1` and `r = d` under `r_n ln n → γ > 0`) and Corollary 2.1(2).
- `Papers/arxiv-2303.01088/VeryStrongTruncation.lean`: Lemma 3.6 (window truncation under convex very strong dependence) and Mittal–Ylvisaker convex-correlation block decomposition.
- `Papers/arxiv-2303.01088/VeryStrongUpperBound.lean`: Paley–Zygmund second-moment upper bound for Theorem 2.3.
- `Papers/arxiv-2303.01088/VeryStrongDependence.lean`: Theorem 2.3 (joint convergence to `Φ(min(x, y))` under convexity and `(r_n ln n)⁻¹ → 0` monotone), literal counterexample to the `u_β(x)` vs `u_β(y)` typo in Lemma 3.6, and non-vacuity witnesses for Theorems 2.1–2.3, Corollary 2.1, and Lemma 3.1.

### Supporting Reusable Library Modules (`PaperLib/Probability/Gaussian/`)

- `PaperLib/Probability/Gaussian/BivariateComparison.lean`: Integrated Plackett identities, bivariate normal upper-tail bounds, multivariate Stein's identity, and smooth Gaussian interpolation.
- `PaperLib/Probability/Gaussian/PolyaKernel.lean`: Discrete Pólya positive-definiteness criterion for convex correlation sequences tending to `0`, convex-truncated correlation kernels, strict sub-unit off-diagonal correlation bound, and concrete `invSqrtLogCorr` kernel.
- `PaperLib/Probability/Gaussian/OrderStatSlepian.lean`: Smooth Gaussian approximation of order-statistic events and Slepian's inequality for Gaussian vectors and independent-column Gaussian order statistics.
- `PaperLib/Probability/Gaussian/OrderStatComparison.lean`: Quantitative normal comparison inequality for order statistics of independent-column Gaussian arrays.

## Main Results

| Source Result (`main.tex`) | Lean Declaration (`Papers.arxiv_2303_01088.*`) |
| --- | --- |
| Theorem 1.1 (`main.tex:96-110`) | `theorem_1_1` (repaired normalization), `theorem_1_1_literal_counterexample`, `nonvacuity_theorem_1_1` |
| Theorem 2.1 (`main.tex:136-159`) | `theorem_2_1`, `theorem_2_1_marginal_firstCrossing`, `theorem_2_1_marginal_lastExit`, `nonvacuity_theorem_2_1` |
| Theorem 2.2(1) (`main.tex:163-186`) | `theorem_2_2_part1`, `theorem_2_2_part1_marginal_firstCrossing`, `theorem_2_2_part1_marginal_lastExit`, `nonvacuity_theorem_2_2` |
| Theorem 2.2(2) (`main.tex:187-206`) | `theorem_2_2_part2`, `theorem_2_2_part2_marginal_firstCrossing`, `theorem_2_2_part2_marginal_lastExit`, `nonvacuity_theorem_2_2` |
| Corollary 2.1 (`main.tex:210-225`) | `corollary_2_1_part1`, `corollary_2_1_part2`, `nonvacuity_corollary_2_1` |
| Theorem 2.3 (`main.tex:230-240`) | `theorem_2_3`, `theorem_2_3_of_mul_log`, `nonvacuity_theorem_2_3` |
| Lemma 3.1 (`main.tex:257-276`) | `lemma_3_1`, `lemma_3_1_literal_counterexample`, `nonvacuity_lemma_3_1` |
| Lemma 3.2 (`main.tex:301-308`) | `lemma_3_2`, `lemma_3_2_marginal_firstCrossing`, `lemma_3_2_marginal_lastExit` |
| Lemma 3.3 (`main.tex:401-420`) | `lemma_3_3_part1`, `lemma_3_3_part2`, `lemma_3_3_part2_literal_counterexample` |
| Lemma 3.4 (`main.tex:501-508`) | `lemma_3_4_part1`, `lemma_3_4_part2` (plus `_neg` and `_pos` marginals) |
| Lemma 3.5 (`main.tex:641-651`) | `lemma_3_5` |
| Lemma 3.6 (`main.tex:685-693`) | `lemma_3_6`, `lemma_3_6_literal_counterexample` |

## Formalization Notes

Four minor repairable discrepancies in the compiled `arXiv:2303.01088v1` manuscript (`main.tex`) were identified, witnessed by verified counterexamples under standard Lean axioms, and repaired sharply with all downstream results proved:

1. **Theorem 1.1 scaling factor (`main.tex:96-110`, Eq. `(Th1.3)`)**: With $a_n = (2 r \ln n)^{1/2}$, the literal centering sequence $b_n = a_n / r + a_n^{-1} \ln(a_n^{-r} C_d^r (2\pi)^{-r/2})$ omits the factor $r^{-1}$ inside the $r$-th power of $a_n$. Because the threshold satisfies $u_n \sim a_n / r$, the literal sequence produces the limit $\exp(-r^r e^{-x})$ rather than $\exp(-e^{-x})$ whenever $r \ge 2$. `Papers.arxiv_2303_01088.theorem_1_1_literal_counterexample` proves that for $d = 2$, $r = 2$, $x = 0$, and an i.i.d. standard Gaussian array, the literal probability converges to $\exp(-4) \ne \exp(-1)$. Replacing $a_n^{-r}$ by $(a_n / r)^{-r}$ (`maxNormBRepaired`) restores the Gumbel limit $\exp(-e^{-x})$ for all $1 \le r \le d$ (`Papers.arxiv_2303_01088.theorem_1_1`).
2. **Lemma 3.1 omitted hypotheses (`main.tex:257-276`)**: The literal statement of Lemma 3.1 asserts the quantitative comparison bound for arbitrary real thresholds $u_1, \ldots, u_n \in \mathbb{R}$, without requiring joint Gaussianity of the arrays $\mathcal{Y}$ and $\mathcal{Z}$, positivity $u_i > 0$, or a uniform upper bound $\sigma_{i,j} \le \delta < 1$ governing the constant $K$. When $r \ge 2$, taking $u_1 = -1$ and $u_2 = 1$ makes $(u_1 u_2)^{r-1} < 0$, yielding a strictly negative right-hand side for any $K > 0$ (`Papers.arxiv_2303_01088.lemma_3_1_literal_counterexample`). Under joint Gaussianity, $u_i > 0$, and uniform $\sigma_{i,j} \le \delta < 1$ (matching the paper's actual applications in Theorems 1.1, 2.1, and 2.2), the inequality holds with an explicit constant $K = K(d, r, \delta) > 0$ (`Papers.arxiv_2303_01088.lemma_3_1`).
3. **Lemma 3.3(2) exponent sign typo (`main.tex:413-419`, Eq. `(Le3.4.1)`)**: The displayed limit in Lemma 3.3(2) writes $e^{\sqrt{2 d^{-1}\gamma}(x - \sum_{j=1}^d z_j)}$ with a missing minus sign in the inner exponent, contradicting both the proof of Lemma 3.3(2) at `main.tex:491, 496` and Theorem 2.2(2) at `main.tex:191`. `Papers.arxiv_2303_01088.lemma_3_3_part2_literal_counterexample` verifies that the two integrals are strictly unequal at $d = 1$, $\gamma = 1/2$, $x = y = 1$. Restoring the minus sign yields the true limit proved in `Papers.arxiv_2303_01088.lemma_3_3_part2`.
4. **Lemma 3.6 threshold-argument typo (`main.tex:685-693`, Eq. `(Le3.6.1)`)**: The first probability in Lemma 3.6 writes $\tau(X) \le u_\beta(x)$ instead of $\tau(X) \le u_\beta(y)$ (and the second window writes $u_\beta(y) \le i < u_\beta(y) + [\beta^{-1}]$ with index variable $i$ instead of $j$). Whenever $y < x$, the literal difference converges to $\Phi(x) - \Phi(y) > 0$ rather than $0$, as proved for $x = 1$, $y = 0$ under all hypotheses of Theorem 2.3 in `Papers.arxiv_2303_01088.lemma_3_6_literal_counterexample`. Using $\tau(X) \le u_\beta(y)$ and index $j$ yields the repaired truncation limit (`Papers.arxiv_2303_01088.lemma_3_6`) used in `Papers.arxiv_2303_01088.theorem_2_3`.
