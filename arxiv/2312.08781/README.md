# The von Bahr–Esseen Type Inequality under Sub-Linear Expectations and Applications (`arXiv:2312.08781v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yi Wu and Xuejun Wang, *"The von Bahr-Esseen type inequality under
sub-linear expectations and applications"*, `arXiv:2312.08781v1` (2023).

## Formalization Notes

Source paper: Yi Wu and Xuejun Wang, *"The von Bahr-Esseen type inequality under sub-linear
expectations and applications"*, `arXiv:2312.08781v1` (2023).

Two auxiliary claims in Section 3 require local regularity or domain conditions beyond the paper's
standing assumptions. Neither affects the validity of any main theorem in Section 2 (Theorems
2.1–2.5), all of which hold as stated.

### 1. Reverse implication ($\Leftarrow$) of Lemma 3.2(i) (Section 3, p. 5, l. 299)

- **Source statement**: For $X \in \mathcal{H}$, $p > 0$, $\alpha > 0$, $c_0 > 0$, and a positive
  slowly varying function $l(x)$ on $\mathbb{R}^+$ ($\lim_{x \to \infty} l(\lambda x)/l(x) = 1$ for
  all $\lambda > 0$, p. 5, ll. 262–263),
  $$C_{\mathbb{V}}\!\left[|X|^p l(|X|^{1/\alpha})\right] < \infty
  \iff \sum_{n=1}^{\infty} n^{\alpha p - 1} l(n)\,\mathbb{V}(|X| > c_0 n^\alpha) < \infty.$$
- **Mathematical issue**: Slow variation at $+\infty$ places no growth bound on $l(u)$ as
  $u \to 0^+$, whereas the tail series $\sum_{n=1}^{\infty} n^{\alpha p - 1} l(n)\,
  \mathbb{V}(|X| > c_0 n^\alpha)$ samples $|X|$ only on $(c_0, \infty)$. On the classical Peng
  sublinear expectation space induced by Lebesgue measure on $(0, 1]$ with $X(\omega) = \omega$ and
  $$l(x) = \begin{cases} x^{-2}, & 0 < x < 1, \\ 1, & x \ge 1, \end{cases}$$
  $l$ is positive, Borel measurable, and slowly varying at $+\infty$ (identically $1$ on
  $[1, \infty)$). For $c_0 = 1$, $\mathbb{V}(|X| > n^\alpha) = 0$ for every $n \ge 1$, so the
  tail series equals $0 < \infty$, while on $(0, 1)$ one has
  $|X|^p l(|X|^{1/\alpha}) = \omega^{p - 2/\alpha}$, whose Choquet integral is $+\infty$ whenever
  $p - 2/\alpha \le -1$ (for instance $p = 1$, $\alpha = 1$).
- **Counterexample declaration**: `Papers.arxiv_2312_08781.lemma3_2_i_counterexample` in
  `Papers/arxiv_2312_08781/Lemmas.lean`.
- **Formalization**: Assuming local boundedness of $u \mapsto u^p l(u^{1/\alpha})$ on $(0, R]$ for
  some $R > 0$ (`BddAbove ((fun u ↦ u ^ p * l (u ^ (1 / α))) '' Set.Ioc 0 R)`) restores the reverse
  implication and full equivalence (`Papers.arxiv_2312_08781.lemma3_2_i_mpr_of_bddAbove`,
  `Papers.arxiv_2312_08781.lemma3_2_i_iff_of_bddAbove`). The forward implication ($\Rightarrow$)
  and the geometric series version Lemma 3.2(ii) — which are the directions invoked in Section 4 —
  hold unconditionally (`Papers.arxiv_2312_08781.lemma3_2_i_mp`,
  `Papers.arxiv_2312_08781.lemma3_2_ii`).

### 2. Observable-space membership in Lemma 3.3 for $0 < s < 1$ (Section 3, p. 6, ll. 314–315; applied in Section 4, p. 8, l. 406)

- **Source statement**: Suppose $X \in \mathcal{H}$, $0 < \mu < 1$, $\alpha > 0$, $p > 0$, and
  $g \in C_{l,\mathrm{Lip}}(\mathbb{R})$ satisfies $0 \le g \le 1$, $g(x) = 1$ for $|x| \le \mu$,
  and $g(x) = 0$ for $|x| > 1$. If $C_{\mathbb{V}}[|X|^p l(|X|^{1/\alpha})] < \infty$, then for any
  $s > p$,
  $$\sum_{n=1}^{\infty} n^{\alpha p - \alpha s - 1} l(n)\,
  \hat{\mathbb{E}}\!\left[|X|^s g\!\left(\frac{\mu X}{n^\alpha}\right)\right] < \infty.$$
- **Mathematical issue**: By Section 1 (p. 2, ll. 150–155), the Peng sublinear expectation
  $\hat{\mathbb{E}}$ is defined on a linear space $\mathcal{H}$ closed under composition with
  polynomial-growth locally Lipschitz functions $C_{l,\mathrm{Lip}}(\mathbb{R}^n)$ (with canonical
  minimal choice $\mathcal{H} = C_{l,\mathrm{Lip}}(\mathbb{R})$ on $\Omega = \mathbb{R}$). When
  $0 < p < s < 1$ (as in Case 1 of Theorem 2.4, p. 8, l. 406, where $0 < p < q' < 1$), the test
  function $\varphi_{n,s}(x) = |x|^s g(\mu x / n^\alpha)$ equals $|x|^s$ on
  $[-\mu^{-1} n^\alpha \mu, \mu^{-1} n^\alpha \mu] \supseteq [-1, 1]$ and has unbounded difference
  quotients $|\varphi_{n,s}(x) - \varphi_{n,s}(0)| / |x| = |x|^{s - 1} \to +\infty$ as $x \to 0$.
  Hence $\varphi_{n,s} \notin C_{l,\mathrm{Lip}}(\mathbb{R})$, and on
  $\mathcal{H} = C_{l,\mathrm{Lip}}(\mathbb{R})$ with $X = \mathrm{id}$ (equipped with the genuine
  credal sublinear expectation over $\{\frac{1}{2}(\delta_{-1} + \delta_1),\,
  \frac{1}{2}(\delta_{-2} + \delta_2)\}$), $|X|^s g(\mu X / n^\alpha) \notin \mathcal{H}$ for every
  $n \ge 1$.
- **Counterexample declaration**: `Papers.arxiv_2312_08781.lemma3_3_counterexample` in
  `Papers/arxiv_2312_08781/SmoothCutoffs.lean`.
- **Adjusted formulations**:
  1. Whenever $|X|^s g(\mu X / n^\alpha) \in \mathcal{H}$ for all $n \ge 1$ (for example on bounded
     or moment-integrable credal domains), the series converges as stated
     (`Papers.arxiv_2312_08781.lemma3_3_general_of_mem`,
     `Papers.arxiv_2312_08781.lemma3_3_of_mem`).
  2. Whenever $s \ge 1$, $x \mapsto |x|^s \in C_{l,\mathrm{Lip}}(\mathbb{R})$, so membership in
     every Peng observable space $\mathcal{H}$ holds automatically and Lemma 3.3 holds
     unconditionally (`Papers.arxiv_2312_08781.lemma3_3_general_of_one_le`,
     `Papers.arxiv_2312_08781.lemma3_3_of_one_le`).
  3. For arbitrary $0 < p < s$ (including $0 < p < s < 1$), replacing $|X|^s$ by the smooth-at-zero
     majorant $\max(|X|, 1)^s \in C_{l,\mathrm{Lip}}(\mathbb{R})$ yields
     $\max(|X|, 1)^s g(\mu X / n^\alpha) \in \mathcal{H}$ unconditionally and
     $\sum_{n=1}^{\infty} n^{\alpha p - \alpha s - 1} l(n)\,
     \hat{\mathbb{E}}[\max(|X|, 1)^s g(\mu X / n^\alpha)] < \infty$
     (`Papers.arxiv_2312_08781.lemma3_3_general_max_abs_one`,
     `Papers.arxiv_2312_08781.lemma3_3_max_abs_one`), which dominates $|X|^s g(\mu X / n^\alpha)$
     pointwise and proves Case 1 of Theorems 2.4 and 2.5 unconditionally on every Peng sublinear
     expectation space (`Papers.arxiv_2312_08781.complete_conv_lt_one`,
     `Papers.arxiv_2312_08781.thm2_4`, `Papers.arxiv_2312_08781.thm2_5`).

## Source & Attribution

- **Title**: *The von Bahr-Esseen type inequality under sub-linear expectations and applications*
- **Author(s)**: Yi Wu, Xuejun Wang
- **Copyright**: Copyright © 2023 Yi Wu, Xuejun Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.08781 (`arXiv:2312.08781v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Shared Mathematical Foundations (`PaperLib`)

Paper-independent carriers and background results used by this formalization live in:

- `PaperLib.Analysis.Asymptotics.RegularVariation` and
  `PaperLib.Analysis.Asymptotics.DyadicSlowVariation`: Karamata slow variation
  (`Asymptotics.IsSlowlyVarying`), Potter bounds, dyadic ratio asymptotics, positive/negative
  exponent dyadic geometric sum bounds, and `Asymptotics.isSlowlyVarying_log_max_two`.
- `PaperLib.Probability.SublinearExpectation.PengTestSpace`: polynomial-growth locally Lipschitz
  test functions $C_{l,\mathrm{Lip}}(\mathbb{R}^n)$ (`ProbabilityTheory.IsPengLocalLip`), bounded
  Lipschitz test functions $C_{b,\mathrm{Lip}}(\mathbb{R}^n)$
  (`ProbabilityTheory.IsPengBoundedLip`), clamping, and radial/annulus cutoffs
  (`ProbabilityTheory.pengRadialCutoff`, `ProbabilityTheory.radialAnnulusCutoff`).
- `PaperLib.Probability.SublinearExpectation.PengSpace` and
  `PaperLib.Probability.SublinearExpectation.PengCredal`: Peng observable spaces and sublinear
  expectations (`ProbabilityTheory.IsPengObservableSpace`,
  `ProbabilityTheory.IsPengSublinearExpectation`), conjugate lower expectations
  (`ProbabilityTheory.pengLowerExpectation`), induced upper/lower capacities
  (`ProbabilityTheory.pengUpperCapacity`, `ProbabilityTheory.pengLowerCapacity`), and credal
  representations (`ProbabilityTheory.credalPengUpperExpectation`).
- `PaperLib.Probability.SublinearExpectation.Choquet` and
  `PaperLib.Probability.SublinearExpectation.ChoquetEND`: Choquet integrals with respect to
  general set functions (`ProbabilityTheory.choquetIntegralPos`, `ProbabilityTheory.choquetIntegral`,
  `ProbabilityTheory.ChoquetIntegrable`), Peng identical distribution
  (`ProbabilityTheory.HasPengSameDist`), and upper/lower/two-sided extended negative dependence
  (`ProbabilityTheory.IsUpperENDWith`, `ProbabilityTheory.IsLowerENDWith`,
  `ProbabilityTheory.IsENDWith`) with infinite-product credal models
  (`ProbabilityTheory.infinitePiSymmetricCredal`).

## Module Map & Source Correspondence

All paper-specific declarations reside in `namespace Papers.arxiv_2312_08781` and are re-exported
by `Papers/arxiv_2312_08781/`:

| Paper item (`arXiv:2312.08781v1`) | Module | Lean declaration(s) |
|:--- |:--- |:--- |
| Section 1 defs (Peng space, capacities, Choquet integral, END, identical dist.) | `PaperLib/Probability/SublinearExpectation/*` | `IsPengSublinearExpectation`, `pengUpperCapacity`, `pengLowerCapacity`, `ChoquetIntegrable`, `HasPengSameDist`, `IsUpperENDWith`, `IsLowerENDWith`, `IsENDWith` |
| Theorem 2.1 (`(M1)`, `(M2)`, `(P1)`–`(P3)`): bounded von Bahr–Esseen inequality | `Papers/arxiv_2312_08781/VonBahrEsseen.lean` | `thm2_1_upper`, `thm2_1`, `exists_thm2_1_witness` |
| Theorem 2.2 (`(M3)`, `(M4)`, `(P4)`–`(P6)`): unbounded von Bahr–Esseen inequality | `Papers/arxiv_2312_08781/VonBahrEsseen.lean` | `thm2_2_upper`, `thm2_2_upper_toReal`, `thm2_2`, `thm2_2_toReal`, `exists_thm2_2_witness` |
| Theorem 2.3 (`(M5)`): Kolmogorov-type weak law of large numbers | `Papers/arxiv_2312_08781/WeakLaw.lean` | `thm2_3`, `thm2_3_lowerCapacity`, `exists_thm2_3_witness`, `exists_thm2_1_2_3_sharp_K2_witness` |
| Theorem 2.4 (`(M6)`, `(M7)`): weighted complete convergence ($\alpha p > 1$) | `Papers/arxiv_2312_08781/CompleteConvergence.lean` | `thm2_4_upper`, `thm2_4`, `exists_thm2_4_witness_lt_one`, `exists_thm2_4_witness_p_one`, `exists_thm2_4_witness_gt_one` |
| Theorem 2.5 (`(M8)` & two-sided): critical weighted complete convergence ($\alpha = 1/p$) | `Papers/arxiv_2312_08781/CompleteConvergence.lean` | `thm2_5_upper`, `thm2_5`, `exists_thm2_5_witness` |
| Lemma 3.1(i)–(iii): slowly varying dyadic limits & geometric series | `Papers/arxiv_2312_08781/Lemmas.lean` | `lemma3_1_i`, `lemma3_1_ii`, `lemma3_1_iii` |
| Lemma 3.2(i)–(ii): Choquet integrability & tail series (+ near-$0^+$ formalization note) | `Papers/arxiv_2312_08781/Lemmas.lean` | `lemma3_2_ii`, `lemma3_2_i_mp`, `lemma3_2_i_counterexample`, `lemma3_2_i_mpr_of_bddAbove`, `lemma3_2_i_iff_of_bddAbove` |
| Cutoff bounds `(L1)`–`(L3)` & Lemma 3.3 (+ $0 < s < 1$ cusp formalization note) | `Papers/arxiv_2312_08781/SmoothCutoffs.lean` | `cutoff_sandwich_L1`, `pengRadialCutoff_sandwich_L1`, `radialAnnulusCutoff_le_indicator_L2`, `rpow_mul_cutoff_le_sum_Icc_L3`, `rpow_mul_pengRadialCutoff_le_sum_Icc_L3`, `max_abs_one_rpow_mul_cutoff_le`, `lemma3_3_counterexample`, `lemma3_3_general_of_mem`, `lemma3_3_general_of_one_le`, `lemma3_3_general_max_abs_one`, `lemma3_3_of_mem`, `lemma3_3_of_one_le`, `lemma3_3_max_abs_one` |
| Section 4 truncation & centering reductions (`I₁`, `I₂`, `I₃`, `(P7)`) | `Papers/arxiv_2312_08781/{WeightedTruncation,CenteringDecay}.lean` | `complete_conv_tail_I2_summable`, `complete_conv_lt_one`, `complete_conv_ge_one_of_centering`, `centering_gt_one`, `centering_eq_one`, `centering_critical` |
