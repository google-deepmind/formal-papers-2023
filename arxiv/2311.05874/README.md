# Testing Dependency of Unlabeled Databases (`arXiv:2311.05874v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Vered Paslev and Wasim Huleihel, *"Testing Dependency of Unlabeled Databases"* (`arXiv:2311.05874v1`; journal version in *IEEE Transactions on Information Theory*, DOI [`10.1109/tit.2024.3442977`](https://doi.org/10.1109/tit.2024.3442977)).

## Formalization Notes

This note records mathematical discrepancies found in the compiled LaTeX source `main.tex` of Vered Paslev and Wasim Huleihel, *"Testing Dependency of Unlabeled Databases"* (`arXiv:2311.05874v1`), together with machine-checked counterexamples (all proved under standard Lean axioms in `Papers/arxiv_2311_05874/Errata.lean`) and adjusted formulations used in the formalization.

---

### 1. Section 2 prose: Total-variation limit for strong detection (`main.tex:215`)

- **Compiled text (`arXiv:2311.05874v1`, `main.tex:215`)**: States that average-case weak and strong detection are equivalent to $\liminf d_{\mathrm{TV}}(\mathbb{P}_{\mathcal{H}_0}, \mathbb{P}_{\mathcal{H}_1}) > 0$ and $\lim d_{\mathrm{TV}}(\mathbb{P}_{\mathcal{H}_0}, \mathbb{P}_{\mathcal{H}_1}) = 0$, respectively.
- **Note**: Since $\bar{\mathsf{R}}^\star = 1 - d_{\mathrm{TV}}(\mathbb{P}_{\mathcal{H}_0}, \mathbb{P}_{\mathcal{H}_1})$, strong detection ($\bar{\mathsf{R}}^\star \to 0$) is equivalent to $\lim d_{\mathrm{TV}}(\mathbb{P}_{\mathcal{H}_0}, \mathbb{P}_{\mathcal{H}_1}) = 1$, not $0$ (note that the displayed implications (4) and (5) on lines 216–222 use the correct total-variation limits).
- **Counterexample**: `Papers.arxiv_2311_05874.erratum_sec2_tv_limit_strong_detection` exhibits a correlated Bernoulli sequence (`n_k = 1`, `d_k = k + 1`, `p = τ = 1/2`) that is admissible for strong detection with $\bar{\mathsf{R}}^\star \to 0$ and $d_{\mathrm{TV}} \to 1 \neq 0$.

---

### 2. Section 3: Resolvent $\mathrm{trace}(\mathcal{L}^2 (\mathbf{I} - \mathcal{L}^2)^{-1})$ on the full space (`main.tex:268`)

- **Compiled text (`arXiv:2311.05874v1`, `main.tex:268`)**: Rewrites $\sum_{i \ge 1} \frac{\lambda_i^2}{1 - \lambda_i^2} = o(d^{-1})$ as $\mathrm{trace}(\mathcal{L}^2 \cdot (\mathbf{I} - \mathcal{L}^2)^{-1}) = o(d^{-1})$ on the full space $L^2(Q_Y)$.
- **Note**: Because $\lambda_0 = 1$ with constant eigenfunction $\mathbf{1}$ (Lemma 2), $(\mathbf{I} - \mathcal{L}^2)\mathbf{1} = 0$, so $\mathbf{I} - \mathcal{L}^2$ is not invertible on $L^2(Q_Y)$.
- **Counterexample**: `Papers.arxiv_2311_05874.erratum_full_space_resolvent_noninvertible` proves `(1 - likelihoodIntegralCLM hmem ^ 2) (constOneLp μ) = 0`, `constOneLp μ ≠ 0`, and `¬ IsUnit (1 - likelihoodIntegralCLM hmem ^ 2)` on correlated Bernoulli databases (`p = τ = 1/2`).
- **Formalization**: Restrict $\mathcal{L}$ to the invariant orthogonal complement $(\mathbb{R} \cdot \mathbf{1})^\perp$ (`orthSubmodule μ`), where $\mathbf{I} - \mathcal{L}_\perp^2$ is invertible whenever $\lambda_i^2 < 1$ for all $i \ge 1$; see `Papers.arxiv_2311_05874.spectralRatioSum_kernelSingVals_eq_operatorTrace_ringInverse`, `th_LB_operatorTrace`, `th_LB2_part2_operatorTrace`, and `th_LB2_part3_operatorTrace`.

---

### 3. Section 3, Example 2: Swapped branches in Bernoulli likelihood kernel (`main.tex:326–327`)

- **Compiled text (`arXiv:2311.05874v1`, `main.tex:324–328`)**: Writes $\mathcal{L}(0,0) = \frac{1-\tau}{1-\tau p}$ and $\mathcal{L}(x,y) = \frac{1-2\tau p+\tau^2 p}{(1-\tau p)^2}$ for $(x,y) \in \{(0,1),(1,0)\}$.
- **Note**: The $(0,0)$ and off-diagonal branches are swapped. The actual Radon–Nikodym ratio is $\mathcal{L}(0,0) = \frac{1-2\tau p+\tau^2 p}{(1-\tau p)^2}$ and $\mathcal{L}(0,1) = \mathcal{L}(1,0) = \frac{1-\tau}{1-\tau p}$ (matching the transition matrix $\mathcal{M}$ printed immediately below on lines 332–335).
- **Counterexample**: `Papers.arxiv_2311_05874.erratum_bernoulli_likelihoodKernel_swapped` verifies at $p = \tau = 1/2$ that $\mathcal{L}(0,0) = 10/9 \neq 2/3$ and $\mathcal{L}(0,1) = 2/3 \neq 10/9$.
- **Formalization**: `Papers.arxiv_2311_05874.likelihoodKernel_bernoulli` establishes all four branches accurately and recovers the spectrum $\{1, \rho\}$ and lower bounds in `BernoulliExamples.lean`.

---

### 4. Section 3, Theorem 4: Sum test normalization and missing $\mathrm{Var}_P$ term (`main.tex:381, 385, 392, 396`)

- **Compiled text (`arXiv:2311.05874v1`, `main.tex:381, 385, 392, 396`)**:
  1. Equation (30) (line 381) divides the double sum by $d n^2$ while Theorem 4 (line 392) sets $\tau_{\mathrm{sum}} = d n \cdot d_{\mathrm{SKL}}(P_{XY} \| Q_{XY})$; the proof (lines 1005–1084) thresholds the unnormalized sum $\sum_{i,j,\ell} \mathcal{K}(X_{i\ell}, Y_{j\ell}) \ge \tau_{\mathrm{sum}}$ with $d_{\mathrm{SKL}} = \frac{1}{2}(d_{\mathrm{KL}}(P\|Q) + d_{\mathrm{KL}}(Q\|P))$. (Also, equation (31) on line 385 prints $Y_{i\ell}$ for $Y_{j\ell}$ and $B \sim P_X$ for $B \sim P_Y$.)
  2. Line 396 states the non-asymptotic bound $\mathsf{R}(\phi_{\mathrm{sum}}) \le \frac{4 \mathrm{Var}_{Q_{XY}}(\mathcal{K})}{d \cdot d_{\mathrm{SKL}}^2}$, dropping the $\frac{\mathrm{Var}_{P_{XY}}(\mathcal{K})}{d n \cdot d_{\mathrm{SKL}}^2}$ term from the Type-II Chebyshev bound on line 1189 (and writing constant $4$ where summing lines 1076 and 1190 gives $3$ on $\mathrm{Var}_{Q_{XY}} / (d \cdot d_{\mathrm{SKL}}^2)$).
- **Counterexamples**:
  - `Papers.arxiv_2311_05874.erratum_sumTest_normalization_mismatch` shows that for correlated Bernoulli (`p = τ = 1/2`, `n = 33`, `d = 200`), the literal $(d n^2)^{-1}$-normalized test outputs $0$ identically and has worst-case risk $1$, strictly exceeding both the literal and amended Theorem 4 bounds.
  - `Papers.arxiv_2311_05874.erratum_thm4_literal_bound_false` shows that even for the unnormalized sum test `sumTest` at threshold $\tau_{\mathrm{sum}} = \frac{1}{2} d n \cdot \mathrm{symmKLDiv}(P, Q)$, at sparse correlated Bernoulli parameters $p = 2/10001$, $\tau = 10001/20000$ ($\tau p = 1/10000$, $\rho = 1/2$), $n = 1$, $d = 100$, the literal bound on line 396 equals $16/25 = 0.64$, whereas the actual worst-case risk is at least $49/50 = 0.98$.
- **Formalization**: `Papers.arxiv_2311_05874.worstCaseRisk_sumTest_le` proves the sharp bound
  $$\mathsf{R}(\phi_{\mathrm{sum}}) \le \frac{4 \mathrm{Var}_P(\mathcal{K})}{d n \cdot \mathrm{symmKL}^2} + \frac{12 \mathrm{Var}_Q(\mathcal{K})}{d \cdot \mathrm{symmKL}^2} = \frac{\mathrm{Var}_P(\mathcal{K})}{d n \cdot d_{\mathrm{SKL}}^2} + \frac{3 \mathrm{Var}_Q(\mathcal{K})}{d \cdot d_{\mathrm{SKL}}^2},$$
  together with the conditional corollary `worstCaseRisk_sumTest_le_of_variance_le` (when $\mathrm{Var}_P(\mathcal{K}) \le n \mathrm{Var}_Q(\mathcal{K})$) and strong/weak detection theorems `isStrongDetectionAdmissible_sumTest` and `isWeakDetectionAdmissible_sumTest`, which recover all Gaussian and bounded-marginal Bernoulli sum-test upper bounds.

---

### 5. Section 3, Example 3: Gaussian null CGF, $E_Q(0)$, and convergence domain (`main.tex:437, 441, 445, 450`)

- **Compiled text (`arXiv:2311.05874v1`, `main.tex:437, 441, 445, 450`)**: Prints
  - $\mathbb{E}_Q[\exp(\lambda \frac{-(x^2+y^2)\rho^2 + 2xy\rho}{2(1-\rho^2)})] = \frac{\sqrt{1-\rho^2}}{\sqrt{1-(1-2\lambda)^2\rho^2}}$ (line 437),
  - $\psi_Q(\lambda) = -\frac{\lambda-1}{2}\log(1-\rho^2) - \frac{1}{2}\log[1-(1-2\lambda^2)\rho^2]$ (line 441),
  - $E_Q(0) \ge -\psi_Q(1/2) = -\frac{1}{4}\log(1-\rho^2)$ (line 445),
  - convergence domain $-1/\rho^2 < \lambda < 1/\rho^2$ for $\psi_P(\lambda) = -\frac{\lambda}{2}\log(1-\rho^2) - \frac{1}{2}\log(1 - \lambda^2 \rho^2)$ (line 450).
- **Note**: The true denominator factor in $\psi_Q(\lambda)$ is $1 - (1-\lambda)^2 \rho^2$ on $|1-\lambda|\cdot|\rho| < 1$ (consistent with $\psi_P(\lambda) = \psi_Q(\lambda+1)$ on line 449, whose true convergence domain is $|\lambda| < 1/|\rho|$, not $1/\rho^2$). Consequently, $-\psi_Q(1/2) = -\psi_P(-1/2) = -\frac{1}{4}\log(1-\rho^2) + \frac{1}{2}\log(1-\rho^2/4)$, and for small $|\rho|$ even the supremum $E_Q(0)$ is strictly smaller than $-\frac{1}{4}\log(1-\rho^2)$ (since $E_Q(0) = \frac{1}{8}\rho^2 + O(\rho^4)$ whereas $-\frac{1}{4}\log(1-\rho^2) = \frac{1}{4}\rho^2 + O(\rho^4)$).
- **Counterexample**: `Papers.arxiv_2311_05874.erratum_gaussian_cgf_and_chernoff_zero` refutes all four claims simultaneously at $\rho = 1/2$ (including proving strictly $(E_Q(0)) < -\frac{1}{4}\log(3/4)$ and $2 \notin \mathrm{integrableExpSet}(\mathscr{L}, P)$ despite $|2| < 1/\rho^2 = 4$).
- **Formalization**: `Papers.arxiv_2311_05874.cgf_gaussianLLR_Q`, `cgf_gaussianLLR_P`, `cramerRate_gaussian_Q_zero_ge`, and `eighth_sq_le_cramerRate_gaussian_zero` establish the exact CGFs and sharp lower bounds $E_Q(0) = E_P(0) \ge -\frac{1}{4}\log(1-\rho^2) + \frac{1}{2}\log(1-\rho^2/4) \ge \frac{1}{8}\rho^2$, recovering all stated Gaussian asymptotic upper bounds (`gaussian_glrt_strong_detection` for $d\rho^2 = \omega(\log n)$ and `gaussian_count_strong_detection` for $\rho^2 = 1 - o(n^{-4/d})$).

---

### 6. Section 3, Example 4: Fixed-$d$ Bernoulli count-test remark (`main.tex:472`)

- **Compiled text (`arXiv:2311.05874v1`, `main.tex:472`)**: Remarks that for fixed $d \in \mathbb{N}$ in the Bernoulli setting, *"the count test achieves strong detection if the same condition as in the Gaussian case holds"* (i.e., $\rho^2 = 1 - o(n^{-4/d})$ as $n \to \infty$).
- **Note**:
  1. For every binary joint law $P_{XY}$ on $\{0, 1\}^2$, $D_{\mathrm{KL}}(P_{XY} \| Q_{XY}) = I(X; Y) \le \log 2$, so for every admissible threshold $\tau \in [-D_{\mathrm{KL}}(Q\|P), D_{\mathrm{KL}}(P\|Q)]$, $E_Q(\tau) \le \log 2$. Hence Theorem 5's hypothesis (37a) ($E_Q(\tau_{\mathrm{count}}) = \omega(\log n^{1/d})$) can never hold for fixed $d$ as $n \to \infty$.
  2. Moreover, directly for `countTest` itself at fixed $d = 1$ with fair marginals ($\tau_k p_k = 1/2$) and $\rho_k = \sqrt{1 - n_k^{-5}}$ (which satisfies $1 - \rho_k^2 = o(n_k^{-4/1})$), the worst-case risk of `countTest` is at least $1/4$ for every $k$ and every choice of threshold $\tau_c(k) \in \mathbb{R}$.
- **Counterexamples**: Proved in `Papers.arxiv_2311_05874.erratum_bernoulli_count_test_cramer_cap` (via `cramerRate_bernoulli_Q_le_log_two`) and `Papers.arxiv_2311_05874.erratum_bernoulli_count_test_fixed_d_fails`.

---

### 7. Section 4, Lemma 2 proof (`main.tex:612`)

- **Compiled text (`arXiv:2311.05874v1`, `main.tex:612`)**: The continuous-case proof of $|\lambda| \le 1$ takes a pointwise maximizer $x^\star \in \mathcal{X}$ attaining $|f_\lambda(x^\star)| = \max_{x \in \mathcal{X}} |f_\lambda(x)|$ for an arbitrary $L^2(Q_Y)$ eigenfunction $f_\lambda$.
- **Note**: General $L^2(\mu)$ eigenfunctions need not be bounded or attain a pointwise maximum. The statement of Lemma 2 itself is true; `Papers.arxiv_2311_05874.abs_inner_likelihoodIntegralCLM_le` and `Papers.arxiv_2311_05874.lem_eigen` prove $|\lambda| \le 1$ unconditionally for all $f \in L^2(\mu)$ via Cauchy–Schwarz under the joint law $P$.

## Source & Attribution

- **Title**: *Testing Dependency of Unlabeled Databases*
- **Author(s)**: Vered Paslev, Wasim Huleihel
- **Copyright**: Copyright © 2023 Vered Paslev, Wasim Huleihel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.05874 (`arXiv:2311.05874v1`); arXiv cs.LG; published in *IEEE Transactions on Information Theory* (DOI: https://doi.org/10.1109/tit.2024.3442977)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Verification

- **Axioms**: Every theorem, lemma, example, and formalization notes counterexample is proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms and zero `sorry`s. In particular, the cited external result of Arratia and Tavaré (1992, Theorem 2) on Poisson approximation of random-permutation cycle counts (Lemma 3) is proved directly from first principles in `PaperLib/Probability/Combinatorics/RandomPermutation/`.
- **Coverage**: All compiled mathematical definitions, remarks, lemmas, theorems, and examples in `main.tex` (`arXiv:2311.05874v1`) are formalized. Verified mathematical discrepancies in the source preprint—including the Theorem 4 normalization and missing $\mathrm{Var}_P$ term, the swapped off-diagonal/zero branches in Example 2, the Gaussian null CGF/Chernoff algebra in Example 3, and the Example 4 fixed-$d$ Bernoulli count-test remark—are documented in [Formalization Notes](#formalization-notes), proved false by explicit counterexamples in `Papers/arxiv_2311_05874/Errata.lean`, and accompanied by sharp amended statements for every repairable result.
- **Numerical illustrations**: Figure 2 (`Comp1.eps`, `Comp2.eps`) in Section 3 presents Monte Carlo empirical risk plots for illustration rather than mathematical theorems and is not formalized.

## Module Map

### Paper Modules (`Papers/arxiv_2311_05874/`)

| Module | Contents |
|---|---|
| `Papers/arxiv_2311_05874/` | Top-level umbrella importing all modules below |
| `Papers/arxiv_2311_05874/ModelAndRisk.lean` | Database pair model, null/alternative/mixture measures, risks, Definition 1 (weak/strong admissibility), TV and second-moment lower bounds |
| `Papers/arxiv_2311_05874/PoissonSecondMoment.lean` | Spectral sums (`eigPowSum`, `spectralRatioSum`), Poisson cycle-product expectation, Lemma 4 |
| `Papers/arxiv_2311_05874/KernelSpectrum.lean` | Hilbert–Schmidt likelihood kernel operator, self-adjoint spectral decomposition, Lemma 2, orthogonal-complement resolvent traces |
| `Papers/arxiv_2311_05874/SecondMomentFormula.lean` | Radon–Nikodym factorization, Remark 1, cycle-orbit independence, Lemma 1, cycle-count second-moment formula |
| `Papers/arxiv_2311_05874/AsymptoticCycleMoments.lean` | Lemma 3 bridge and Lemma 5 (all four regimes) |
| `Papers/arxiv_2311_05874/LowerBounds.lean` | Theorem 1 and Theorem 2 (parts 1–3) with operator-trace forms |
| `Papers/arxiv_2311_05874/ChernoffExponents.lean` | Symmetric KL divergence, LLR cumulant-generating functions, Cramér rates $E_Q, E_P$, Legendre identities, Stirling's bound, empirical-mean Chernoff bounds |
| `Papers/arxiv_2311_05874/LikelihoodRatioTests.lean` | GLRT statistic and test (`glrtTest`), Theorem 3 |
| `Papers/arxiv_2311_05874/SumTest.lean` | Centered LLR kernel (`centeredLLR`), sum test (`sumTest`), null/alternative variance decompositions, sharp amended Theorem 4 |
| `Papers/arxiv_2311_05874/CountTest.lean` | Pair-count statistic and test (`countTest`), Theorem 5 |
| `Papers/arxiv_2311_05874/GaussianExamples.lean` | Example 1 (Mehler kernel, Hermite eigenbasis, Gaussian lower bounds) and Example 3 (Gaussian CGFs, Chernoff rates, GLRT/sum/count upper bounds) |
| `Papers/arxiv_2311_05874/BernoulliExamples.lean` | Example 2 (correlated Bernoulli kernel, transition matrix, spectrum, lower bounds) and Example 4 (Bernoulli sum test upper bound, $\log 2$ KL/Cramér cap) |
| `Papers/arxiv_2311_05874/Errata.lean` | Genuine-carrier counterexamples for all verified discrepancies in `## Formalization Notes` |

### Reusable Library Modules (`PaperLib/`)

| Module | Contents |
|---|---|
| `PaperLib/Probability/Combinatorics/RandomPermutation/CycleCount.lean` | Cycle-length counts $C_k(\sigma)$ on `Equiv.Perm (Fin n)`, exact joint falling-factorial moments, and prefix laws |
| `PaperLib/Probability/Combinatorics/RandomPermutation/AvoidCyclesAsymptotics.lean` | Probability of avoiding short cycles ($p_m(n)$) and Buchstab/Arratia–Tavaré tail decay bounds |
| `PaperLib/Probability/Combinatorics/RandomPermutation/PoissonApproximation.lean` | Arratia–Tavaré (1992) Theorem 2 total-variation bound between uniform random-permutation cycle-count prefixes and independent Poisson laws |

## Correspondence to Paper Results (`arXiv:2311.05874v1`)

| Paper Item (`main.tex`) | Primary Lean Declaration(s) |
|---|---|
| Definition 1 (Strong & weak admissibility, L203–213) | `Papers.arxiv_2311_05874.IsStrongDetectionAdmissible`, `Papers.arxiv_2311_05874.IsWeakDetectionAdmissible` |
| TV & second-moment risk relations (L216–222) | `Papers.arxiv_2311_05874.tendsto_minimaxRisk_one_of_tendsto_probTvDist_zero`, `Papers.arxiv_2311_05874.not_isWeakDetectionAdmissible_of_tendsto_integral_sq_rnDeriv_one`, `Papers.arxiv_2311_05874.not_isStrongDetectionAdmissible_of_eventually_integral_sq_rnDeriv_le` |
| Theorem 1 (Weak detection lower bound, L234–245) | `Papers.arxiv_2311_05874.th_LB`, `Papers.arxiv_2311_05874.th_LB_operatorTrace` |
| Theorem 2 (Strong detection lower bounds, L247–265) | `Papers.arxiv_2311_05874.th_LB2_part1`, `Papers.arxiv_2311_05874.th_LB2_part1_operatorTrace`, `Papers.arxiv_2311_05874.th_LB2_part2`, `Papers.arxiv_2311_05874.th_LB2_part2_operatorTrace`, `Papers.arxiv_2311_05874.th_LB2_part3`, `Papers.arxiv_2311_05874.th_LB2_part3_operatorTrace` |
| Example 1 (Gaussian databases, L276–308) | `Papers.arxiv_2311_05874.hasSum_gaussianLikelihoodKernel`, `Papers.arxiv_2311_05874.likelihoodIntegralCLM_gaussianHermite`, `Papers.arxiv_2311_05874.kernelSingVals_gaussianJointMeasure`, `Papers.arxiv_2311_05874.gaussian_weak_detection_lower_bound`, `Papers.arxiv_2311_05874.gaussian_strong_detection_lower_bound_const_d` |
| Example 2 (Bernoulli databases, L310–346) | `Papers.arxiv_2311_05874.bernoulli_pearson_corr`, `Papers.arxiv_2311_05874.likelihoodKernel_bernoulli`, `Papers.arxiv_2311_05874.bernoulliTransitionMatrix_trace`, `Papers.arxiv_2311_05874.kernelSingVals_bernoulli`, `Papers.arxiv_2311_05874.bernoulli_weak_detection_lower_bound`, `Papers.arxiv_2311_05874.bernoulli_strong_detection_lower_bound_const_d` |
| Theorem 3 (GLRT strong detection, L369–378) | `Papers.arxiv_2311_05874.tendsto_worstCaseRisk_glrtTest_zero`, `Papers.arxiv_2311_05874.isStrongDetectionAdmissible_glrtTest` |
| Theorem 4 (Sum test, L389–407; adjusted formulation) | `Papers.arxiv_2311_05874.worstCaseRisk_sumTest_le`, `Papers.arxiv_2311_05874.worstCaseRisk_sumTest_le_of_variance_le`, `Papers.arxiv_2311_05874.isStrongDetectionAdmissible_sumTest`, `Papers.arxiv_2311_05874.isWeakDetectionAdmissible_sumTest` |
| Theorem 5 (Count test strong detection, L413–422) | `Papers.arxiv_2311_05874.tendsto_worstCaseRisk_countTest_zero`, `Papers.arxiv_2311_05874.isStrongDetectionAdmissible_countTest` |
| Example 3 (Gaussian upper bounds, L426–465) | `Papers.arxiv_2311_05874.cgf_gaussianLLR_Q`, `Papers.arxiv_2311_05874.cgf_gaussianLLR_P`, `Papers.arxiv_2311_05874.gaussian_glrt_strong_detection`, `Papers.arxiv_2311_05874.gaussian_sum_strong_detection`, `Papers.arxiv_2311_05874.gaussian_count_strong_detection` |
| Example 4 (Bernoulli upper bounds, L466–473) | `Papers.arxiv_2311_05874.centeredLLR_bernoulli`, `Papers.arxiv_2311_05874.variance_centeredLLR_bernoulli_Q_div_symmKLDiv_sq`, `Papers.arxiv_2311_05874.bernoulli_sum_strong_detection`, `Papers.arxiv_2311_05874.bernoulli_sum_strong_detection_of_bounded_marginals` |
| Remark 1 (Permutation invariance of cycle-orbit product, L560–562) | `Papers.arxiv_2311_05874.integral_sq_rnDeriv_avgAlt_eq_perm_sum`, `Papers.arxiv_2311_05874.integral_sq_rnDeriv_avgAlt_eq_integral_exp` |
| Lemma 1 (Second moment per cycle orbit, L568–587) | `Papers.arxiv_2311_05874.lem_secoLOrbit`, `Papers.arxiv_2311_05874.integral_sq_rnDeriv_avgAlt_eq_perm_sum`, `Papers.arxiv_2311_05874.integral_sq_rnDeriv_avgAlt_eq_integral_exp` |
| Lemma 2 (Largest eigenvalue of $\mathcal{L}$, L599–624) | `Papers.arxiv_2311_05874.lem_eigen`, `Papers.arxiv_2311_05874.abs_eigenvalue_le_one` |
| Lemma 3 (Arratia–Tavaré Poisson approximation, L628–634) | `Papers.arxiv_2311_05874.lem_PoisApp` (from `Equiv.Perm.probTvDist_cyclePrefixLaw_poissonCycleProduct_le`) |
| Lemma 4 (Poisson cycle-product second-moment bound, L637–705) | `Papers.arxiv_2311_05874.lem_PoisSecond_d_one`, `Papers.arxiv_2311_05874.lem_PoisSecond`, `Papers.arxiv_2311_05874.lem_PoisSecond_le_poissonMomentBound`, `Papers.arxiv_2311_05874.eventually_le_poissonMomentBound_tendsto_one` |
| Lemma 5 (Asymptotic cycle-moment bounds, L711–880) | `Papers.arxiv_2311_05874.limsup_permCycleMoment_le_one_of_tendsto_zero`, `Papers.arxiv_2311_05874.eventually_permCycleMoment_le_one_add_mul_poissonMomentBound`, `Papers.arxiv_2311_05874.eventually_permCycleMoment_le_one_add_mul_poissonMomentBound_const`, `Papers.arxiv_2311_05874.permCycleMoment_le_exp` |
