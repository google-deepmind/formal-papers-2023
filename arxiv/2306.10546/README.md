# Correction Factor of FWER for Normal Distribution in Nearly Independent Setup

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nabaneet Das and Subir K. Bhandari, *Correction Factor of FWER for Normal Distribution in Nearly Independent Setup* (`arXiv:2306.10546v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical statement discrepancies identified in the compiled LaTeX source `main.tex` (`arXiv:2306.10546v1`, Nabaneet Das and Subir K. Bhandari, *Correction Factor of FWER for Normal Distribution in Nearly Independent Setup*), together with compiling counterexamples on genuine carriers satisfying all standing paper assumptions and the corresponding amended theorems.

### 1. Section 3 (lines 120–123): Intermediate Lower Bound and $\mathrm{FWER} \le \alpha(1 - \rho)$ for the Block-Equicorrelated Model

- **Source location**: `main.tex` (`arXiv:2306.10546v1`), Section 3, lines 120–123.
- **Note**: For the $n^2 \times n^2$ block-diagonal correlation matrix $\Sigma_n(\rho)$ consisting of $n$ independent equicorrelated $n \times n$ blocks $M_n(\rho)$ ($\rho \in [0, 1)$) at Bonferroni level $\alpha / n^2$, the text writes
  $$1 - \mathrm{FWER} \ge \left(\left(1 - \frac{\alpha}{n^2}\right) - (1 - \rho)\left[\left(1 - \frac{\alpha}{n^2}\right) - \left(1 - \frac{\alpha}{n^2}\right)^n\right]\right)^n \to e^{-\alpha(1 - \rho)}$$
  and deduces $\mathrm{FWER} \le \alpha(1 - \rho)$ asymptotically. While the displayed product expression (`blockDisplayedLowerBound n α ρ`) converges to $e^{-\alpha(1 - \rho)}$ (`tendsto_blockDisplayedLowerBound`), in the subcritical regime $0 \le \rho < 1/3$ the true family-wise error rate satisfies $\mathrm{FWER}(\Sigma_n(\rho), c_{n^2}(\alpha)) \to 1 - e^{-\alpha}$ (`tendsto_fwer_blockEquicorrMatrix_of_lt_one_third`), so $1 - \mathrm{FWER} \to e^{-\alpha} < e^{-\alpha(1 - \rho)}$ whenever $0 < \rho < 1/3$ and $\alpha > 0$.
- **Compiling counterexamples (`Papers/arxiv-2306.10546/BlockCounterexample.lean`)**:
  - `not_eventually_one_sub_fwer_ge_blockDisplayedLowerBound`: for every $\alpha > 0$ and $0 < \rho < 1/3$, for all sufficiently large $n$, $\Sigma_n(\rho)$ is a strictly positive-definite correlation matrix satisfying $1 - \mathrm{FWER}(\Sigma_n(\rho), c_{n^2}(\alpha)) < \mathrm{blockDisplayedLowerBound}(n, \alpha, \rho)$.
  - `errata_blockEquicorr_counterexample`: at $\rho = 1/4$ and $\alpha = 1/10$, $\Sigma_n(1/4)$ is a strictly positive-definite correlation matrix for every $n$, yet $\mathrm{FWER}(\Sigma_n(1/4), c_{n^2}(1/10)) > (1/10)(1 - 1/4)$ for all sufficiently large $n$.
- **Formalized statement**: For $1/2 < \rho \le 1$ and $\alpha > 0$, $\mathrm{FWER}(\Sigma_n(\rho), c_{n^2}(\alpha)) \to 0 \neq 1 - e^{-\alpha}$ (`tendsto_fwer_blockEquicorrMatrix_zero_of_half_lt_le`, `not_tendsto_fwer_blockEquicorrMatrix_indep_of_half_lt`), while $\mathrm{RMS}(\Sigma_n(\rho)) \to 0$ and $\mathrm{meanAbsCorr}(\Sigma_n(\rho)) = O(1/n)$ (`tendsto_rmsCorr_blockEquicorrMatrix_zero`, `isBigO_meanAbsCorr_blockEquicorrMatrix`), establishing the intended Section 3 counterexample against $\mathrm{RMS}$-based correlation penalties.

### 2. Section 4 (Theorem 4.1, lines 132–138 and 270–274): Literal Fixed-$K$ Asymptotic Equivalence as $n \to \infty$

- **Source location**: `main.tex` (`arXiv:2306.10546v1`), Section 4, Theorem 4.1 (lines 132–138) and its restatement (lines 270–274).
- **Note**: Theorem 4.1 fixes a positive integer $K$ and writes
  $$\mathrm{FWER}(\Sigma) \sim \sum_{i=1}^K \frac{(-1)^{i-1}\alpha^i}{i!} + \frac{c^2 \bar{\rho}}{2}\sum_{i=2}^K (-1)^{i-1}\frac{\alpha^i}{(i-2)!}$$
  in the nearly independent setup. Under $n Q(c_n) \to \alpha > 0$ and $\rho_{ij} = O(n^{-\beta})$ ($\beta > 0$), one has $c_n^2 \bar{\rho}_n \to 0$, so the right-hand side (`fwerApproxFormula K α (c n) (R n)`) converges to the finite degree-$K$ polynomial `fwerIndepPoly K α`, whereas $\mathrm{FWER}(R_n, c_n) \to 1 - e^{-\alpha}$ (`tendsto_fwer_nearlyIndependent`). Because `fwerIndepPoly K α ≠ 1 - Real.exp (-α)` for every fixed $K \in \mathbb{N}$ and $\alpha > 0$ (`fwerIndepPoly_ne_one_sub_exp_neg`), the ratio does not tend to $1$ and literal asymptotic equivalence `~` as $n \to \infty$ fails for every nearly independent sequence.
- **Compiling counterexamples (`Papers/arxiv-2306.10546/CorrectionFactor.lean`)**:
  - `not_isEquivalent_fwer_fwerApproxFormula_fixed_K`: for every fixed $K \in \mathbb{N}$, $\alpha > 0$, $\beta \in \mathbb{R}$, nearly independent sequence $(R_n)$, and threshold sequence $(c_n)$ with $n Q(c_n) \to \alpha$, $\mathrm{FWER}(R_n, c_n)$ is not asymptotically equivalent to `fwerApproxFormula K α (c n) (R n)`.
  - `errata_thm41_fixed_K_counterexample`: concrete instantiation on the strictly positive-definite equicorrelated family $R_n = M_n(n^{-\beta})$ ($\beta > 0$) with Bonferroni thresholds $c_n = c_n(\alpha)$ and strictly positive mean correlation for $n \ge 2$.
- **Amended theorems**:
  - First-order equivalence to independence: $\mathrm{FWER}(R_n, c_n) \sim \mathrm{FWER}(I_n, c_n) \to 1 - e^{-\alpha}$ (`isEquivalent_fwer_nearlyIndependent_indep`, `tendsto_fwer_nearlyIndependent`).
  - Fixed-$K$ residual limit and vanishing iterated $(n \to \infty, K \to \infty)$ envelope: $\mathrm{FWER}(R_n, c_n) - \mathrm{fwerApproxFormula}_K(\alpha, c_n, R_n) \to 1 - e^{-\alpha} - \mathrm{fwerIndepPoly}_K(\alpha)$, bounded in modulus by $\alpha^{K+1}/(K+1)!$ and converging to $0$ as $K \to \infty$ (`tendsto_fwer_sub_fwerApproxFormula`, `abs_one_sub_exp_neg_sub_fwerIndepPoly_le`, `tendsto_one_sub_exp_neg_sub_fwerIndepPoly_zero`).
  - Second-order correlation expansion for the $K$-truncated inclusion-exclusion sum `fwerTruncated` (`fwerTruncated_sub_indep_isLittleO_nearlyIndependent`).

### 3. Section 4 (lines 257–259): Finite-$n$ Factorial Discretization Shift for $\beta \ge 1$

- **Source location**: `main.tex` (`arXiv:2306.10546v1`), Section 4, lines 257–259.
- **Note**: Replacing $\binom{n}{i}(\alpha/n)^i$ by $\alpha^i / i!$ in the independence part of the $K$-truncated sum introduces an $O(1/n)$ discretization term (`fwerTruncated_one_sub_fwerIndepPoly_isBigO`). When $0 < \beta < 1$, this $O(1/n)$ shift is $o(c_n^2 n^{-\beta})$, so the expanded factorial approximation holds up to $o(c_n^2 n^{-\beta})$ (`fwerTruncated_sub_fwerApproxFormula_isLittleO_of_beta_lt_one`). When $\beta \ge 1$, however, the $O(1/n)$ discretization term can dominate the $O((\log n) n^{-\beta})$ correlation correction.
- **Compiling counterexample (`Papers/arxiv-2306.10546/CorrectionFactor.lean`)**:
  - `errata_thm41_discretization_dominates_beta_two`: at $\beta = 2$ and $K = 2$ on the strictly positive-definite equicorrelated family $R_n = M_n(n^{-2})$ with Bonferroni thresholds $c_n = c_n(\alpha)$ ($\alpha > 0$), `IsNearlyIndependentSeq R 2` holds, yet $\mathrm{fwerTruncated}_2(R_n, c_n) - \mathrm{fwerApproxFormula}_2(\alpha, c_n, R_n) \sim \alpha^2 / (2n)$.
- **Formalized statement**: Relative to exact finite-$n$ independence `fwerTruncated K 1 (c n)`, the second-order correlation correction $\frac{1}{2} c_n^2 \bar{\rho}_n\,\mathrm{fwerCorrectionPoly}_K(\alpha)$ holds with remainder $o(c_n^2 \max_{i \neq j}|(R_n)_{ij}|)$ for all $\beta > 0$ (`fwerTruncated_sub_indep_isLittleO_nearlyIndependent`).

## Source & Attribution

- **Title**: *Correction Factor of FWER for Normal Distribution in Nearly Independent Setup*
- **Author(s)**: Nabaneet Das, Subir K. Bhandari
- **Copyright**: Copyright © 2023 Nabaneet Das, Subir K. Bhandari (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.10546 (`arXiv:2306.10546v1`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all mathematical definitions, propositions, lemmas, and theorems in Sections 2–4 of `arXiv:2306.10546v1`, together with Savage's multivariate Mills' ratio theorem (1962) developed as a reusable prerequisite:

- **Reusable library prerequisite (`PaperLib/Probability/GaussianTail/MultivariateMills.lean`)**: Savage's strict two-sided multivariate Mills' ratio bounds for centered multivariate Gaussians on `EuclideanSpace ℝ ι`, shifted positive-orthant integral representation, identity-covariance product factorization, principal-submatrix marginalization, sharpness counterexamples for $\iota \neq \emptyset$ and $\Delta_i > 0$, and an explicit correlated bivariate benchmark.
- **Section 2 (`Papers/arxiv-2306.10546/ProblemSetup.lean`)**: canonical correlation matrices (`ProbabilityTheory.IsCorrelationMatrix` from `PaperLib.Probability.GaussianComparison.Slepian`), equicorrelation matrices $M_n(\rho)$ (`equicorrMatrix`), off-diagonal summary statistics (`offDiagSum`, `meanCorr`, `meanAbsCorr`, `meanSqCorr`, `rmsCorr`, `maxOffDiagAbs`), nearly independent sequences (`IsNearlyIndependentSeq`), family-wise error rate (`fwer`) bridged to `Statistics.fwer` (`PaperLib.Statistics.MultipleTesting.EValue`), exact independence formula `fwer_one`, Bonferroni critical thresholds (`bonferroniThreshold`), and $K$-truncated Bonferroni inclusion-exclusion (`fwerTruncated`) with alternating odd/even bounds and subset-pair double counting.
- **Section 3 (`Papers/arxiv-2306.10546/BlockCounterexample.lean`)**: the $n^2 \times n^2$ block-equicorrelated model $\Sigma_n(\rho)$ (`blockEquicorrMatrix`), exact $O(1/n)$ decay of `meanAbsCorr` and `meanSqCorr` (`rmsCorr → 0`), exact block-product identity $1 - \mathrm{FWER}(\Sigma_n(\rho), c) = (1 - \mathrm{FWER}(M_n(\rho), c))^n$, the subcritical limit $\mathrm{FWER}(\Sigma_n(\rho), c_{n^2}(\alpha)) \to 1 - e^{-\alpha}$ for $0 \le \rho < 1/3$ (with counterexample `errata_blockEquicorr_counterexample` to the intermediate bound $\mathrm{FWER} \le \alpha(1 - \rho)$), and the supercritical vanishing theorem $\mathrm{FWER}(\Sigma_n(\rho), c_{n^2}(\alpha)) \to 0 \neq 1 - e^{-\alpha}$ for $1/2 < \rho \le 1$, confirming the paper's counterexample against $\mathrm{RMS}$-based correlation penalties.
- **Section 4, Part 1 (`Papers/arxiv-2306.10546/MainApproximation.lean`)**: Savage's multivariate Mills' ratio reduction, threshold scaling $c_n^2 = O(\log n)$ and $c_n^2 \max_{i \neq j} |(R_n)_{ij}| \to 0$, small-perturbation linear algebra on correlation matrices, and uniform Lemma 4.3 over all $k$-element coordinate subsets.
- **Section 4, Part 2 (`Papers/arxiv-2306.10546/JointTailExpansion.lean`)**: non-asymptotic Radon–Nikodym joint upper-tail expansion (`multivariateGaussianQ_div_pow_sub_one_sub_offDiag_le`) and first- and second-order uniform joint upper-tail asymptotics over $k$-element coordinate subsets.
- **Section 4, Part 3 (`Papers/arxiv-2306.10546/CorrectionFactor.lean`)**: independence and correlation-correction polynomials (`fwerIndepPoly`, `fwerCorrectionPoly`, `fwerApproxFormula`), first-order asymptotic equivalence $\mathrm{FWER}(R_n, c_n) \sim \mathrm{FWER}(I_n, c_n) \to 1 - e^{-\alpha}$, fixed-$K$ discrepancy counterexamples (`errata_thm41_fixed_K_counterexample`, `errata_thm41_discretization_dominates_beta_two`), sharp finite-$K$ Bonferroni envelope and vanishing iterated $(n \to \infty, K \to \infty)$ limit, exact second-order correlation correction on truncated $\mathrm{FWER}$ (`fwerTruncated_sub_indep_isLittleO_nearlyIndependent` for all $\beta > 0$ and `fwerTruncated_sub_fwerApproxFormula_isLittleO_of_beta_lt_one` for $0 < \beta < 1$), and a concrete intended-domain joint witness (`intendedDomain_nearlyIndependent_witness`).

### Scope Notes

- **Section 5 simulations**: Section 5 of `arXiv:2306.10546v1` reports Monte Carlo tables ($n = 5000$, $10{,}000$ replications, $K = 15$) rather than mathematical theorems and is not formalized (the truncation order $K = 15$ is exercised analytically in `intendedDomain_nearlyIndependent_witness`).
- **Theorem 4.1 formulation**: Literal fixed-$K$ asymptotic equivalence `~` as $n \to \infty$ does not hold because $\mathrm{fwerIndepPoly}_K(\alpha) \neq 1 - e^{-\alpha}$ for $\alpha > 0$; see `## Formalization Notes` for full details and the exact amended formulations proved in `CorrectionFactor.lean`.

## Module Map

| Module | Source section | Role |
|:--- |:--- |:--- |
| `PaperLib/Probability/GaussianTail/MultivariateMills.lean` | Savage (1962), cited in §4 | Multivariate Gaussian upper orthant tail, precision drift, Savage's two-sided Mills' ratio bounds, sharpness & bivariate benchmark |
| `Papers/arxiv-2306.10546/ProblemSetup.lean` | §2 (and §3–§4 setup) | Correlation matrices, summary statistics, `IsNearlyIndependentSeq`, `fwer`, `bonferroniThreshold`, `fwerTruncated` |
| `Papers/arxiv-2306.10546/BlockCounterexample.lean` | §3 | $n^2 \times n^2$ block-equicorrelated model, $O(1/n)$ $\mathrm{RMS}$ decay, subcritical vs. supercritical regimes |
| `Papers/arxiv-2306.10546/MainApproximation.lean` | §4 (Lemma 4.3) | Small-perturbation matrix bounds and uniform Lemma 4.3 |
| `Papers/arxiv-2306.10546/JointTailExpansion.lean` | §4 (tail expansion) | Non-asymptotic Radon–Nikodym expansion and first- and second-order joint tail expansions |
| `Papers/arxiv-2306.10546/CorrectionFactor.lean` | §4 (Theorem 4.1 & remarks) | First-order equivalence, fixed-$K$ residual envelope, second-order correlation correction, joint witness |
| `Papers/arxiv_2306_10546/` | All | Root umbrella exporting all formalized paper modules |

## Key Declarations

- `ProbabilityTheory.savage_multivariate_mills_ratio` (`PaperLib/Probability/GaussianTail/MultivariateMills.lean`)
- `Papers.arxiv_2306_10546.IsNearlyIndependentSeq`, `Papers.arxiv_2306_10546.fwer`, `Papers.arxiv_2306_10546.fwer_eq_statistics_fwer`, `Papers.arxiv_2306_10546.fwerTruncated` (`ProblemSetup.lean`)
- `Papers.arxiv_2306_10546.tendsto_fwer_blockEquicorrMatrix_of_lt_one_third`, `Papers.arxiv_2306_10546.tendsto_fwer_blockEquicorrMatrix_zero_of_half_lt_le`, `Papers.arxiv_2306_10546.not_tendsto_fwer_blockEquicorrMatrix_indep_of_half_lt` (`BlockCounterexample.lean`)
- `Papers.arxiv_2306_10546.isEquivalent_jointTail_mills`, `Papers.arxiv_2306_10546.tendsto_jointTail_div_mills_one_uniform` (`MainApproximation.lean`)
- `Papers.arxiv_2306_10546.multivariateGaussianQ_div_pow_sub_one_sub_offDiag_le`, `Papers.arxiv_2306_10546.isEquivalent_subsetJointTail_pow_div_nearlyIndependent`, `Papers.arxiv_2306_10546.isEquivalent_subsetJointTail_pow_div_corr_nearlyIndependent`, `Papers.arxiv_2306_10546.subsetJointTail_div_gaussianQ_pow_uniform_nearlyIndependent` (`JointTailExpansion.lean`)
- `Papers.arxiv_2306_10546.tendsto_fwer_nearlyIndependent`, `Papers.arxiv_2306_10546.isEquivalent_fwer_nearlyIndependent_indep`, `Papers.arxiv_2306_10546.tendsto_fwer_sub_fwerApproxFormula`, `Papers.arxiv_2306_10546.fwerTruncated_sub_indep_isLittleO_nearlyIndependent`, `Papers.arxiv_2306_10546.fwerTruncated_sub_fwerApproxFormula_isLittleO_of_beta_lt_one`, `Papers.arxiv_2306_10546.intendedDomain_nearlyIndependent_witness` (`CorrectionFactor.lean`)
