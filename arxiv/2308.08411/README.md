# The Probabilistic Scaling Paradigm (`arXiv:2308.08411v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *The Probabilistic Scaling Paradigm* by Yu Deng, Andrea R. Nahmod, and Haitian Yue (`arXiv:2308.08411v1`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *The probabilistic scaling paradigm*
- **Author(s)**: Yu Deng, Andrea R. Nahmod, Haitian Yue
- **Copyright**: Copyright © 2023 Yu Deng, Andrea R. Nahmod, Haitian Yue (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.08411 (`arXiv:2308.08411v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers 100% of the quantitative scaling formulas, criticality characterizations, high-high-to-low (`HHL`) threshold comparisons, Gibbs measure derivative margins, wave turbulence kinetic time scales, and dispersive/hyperbolic lattice-point counting estimates (Remark 2.1, Lemma 3.1, and Lemma 3.2) in `arXiv:2308.08411v1`:

- **Section 2 (`Criticality.lean`)**: Spatial regularity levels $s = \alpha + 1 - d/2$ (`regularityLevel`, `regularityEquiv`), Gaussian free field regularity $s_G = 1 - d/2$ (`gibbsRegularity`), subcritical/critical/supercritical regime trichotomy, second-iteration norm exponents, probabilistic criticality thresholds $s_{pr}$ (`heatProbCritical`, `waveProbCritical`, `nlsProbCritical`), and deterministic scaling thresholds $s_{cr}$ (`nlsDetCritical`, `waveDetCritical`, Remark 2.1) for the stochastic heat equation, semilinear wave equation, and semilinear Schrödinger equation on $\mathbb{T}^d$.
- **Sections 3.1.1, 3.2, and 3.3 (`Interactions.lean`)**: High-high-to-low criticality thresholds $s_{hhl}$ (`heatHhlCritical`, `waveHhlCritical`, `nlsHhlCritical`), complete regime comparisons $s_{pr} \ge s_{hhl}$ (Table 1), all 18 high-high-to-high and 18 high-high-to-low Gibbs measure derivative margins $\beta$ (Tables 2 and 3), and wave turbulence kinetic (Van Hove) time scales $T_{\mathrm{kin}}$ (`unrescaledTimeScaleExp`, `kineticTimeScaleExp`).
- **Section 3.1.2 (`LatticeBounds.lean`, `WaveGeometry.lean`, `WaveSumCounting.lean`, `WaveDiffTwoDim.lean`, `WaveDiffCounting.lean`, `NlsUnrestricted.lean`, `Counting.lean`)**:
  - Canonical Euclidean lattice and dyadic frequency annulus carriers on `EuclideanSpace ℝ (Fin d)`, polynomial divisor growth bound $d(n) \le C_\delta n^\delta$ (`nat_divisors_card_le_rpow`), and Gaussian-integer sum-of-two-squares bound (`card_sq_add_sq_eq_le`).
  - Complete unconditional proofs under standard Lean axioms of all four parts of **Lemma 3.1** (`lemma_3_1_wave_counting`):
    1. `wave_counting_diff` ((3.1), $d \ge 3$): $\sup_{m \in \mathbb{Z}} \#\{n \in \mathbb{Z}^d : |n| \sim N,\ |\langle a + n \rangle - \langle n \rangle - m| \le 1\} \le C \min(A, N)^{-1} N^d$ for $|a| \sim A$.
    2. `wave_counting_sum` ((3.2), $d \ge 3$): $\sup_{m \in \mathbb{Z}} \#\{n \in \mathbb{Z}^d : |n| \sim N,\ |\langle a + n \rangle + \langle n \rangle - m| \le 1\} \le C N^{d - 1}$.
    3. `wave_counting_diff_two_dim_general`, `wave_counting_diff_two_dim_of_le`, and `wave_counting_diff_two_dim` ((3.3), $d = 2$): sharp universal bound $\sup_{m \in \mathbb{Z}} \#\{n \in \mathbb{Z}^2 : |n| \sim N,\ |\langle a + n \rangle - \langle n \rangle - m| \le 1\} \le C \min(A, N)^{-1/2} N^2$ for all $A, N \ge 1$ and $|a| \sim A$, yielding $\le C N^{3/2}$ for all $|a| \ge N / 2$ (in particular $|a| \sim N$), together with the explicit small-$A$ counterexample `waveDiffCount_two_dim_unit_shift_ge` / `not_wave_counting_diff_two_dim_all_A`.
    4. `wave_counting_one_dim` ((3.4), $d = 1$): $\sup_{m \in \mathbb{Z}} \#\{n \in \mathbb{Z} : |n| \sim N,\ |\langle a + n \rangle - \langle n \rangle - m| \le 1\} \le 7 N$.
  - Complete unconditional proofs under standard Lean axioms of both parts of **Lemma 3.2** (`lemma_3_2_nls_counting`):
    1. `nls_counting_diff` ((3.5), $d \ge 1$, $a \ne 0$): $\sup_{m \in \mathbb{Z}} \#\{n \in \mathbb{Z}^d : |n| \sim N,\ \big||a + n|^2 - |n|^2 - m\big| \le 1\} \le 3 \cdot 7^{d - 1} N^{d - 1}$.
    2. `nls_counting_sum_one_dim` ($d = 1$) and `nls_counting_sum_unrestricted` ((3.6), $d \ge 2$, arbitrary $a \in \mathbb{Z}^d$ without size restriction, plus relative-shift version `nls_counting_sum`): $\sup_{m \in \mathbb{Z}} \#\{n \in \mathbb{Z}^d : |n| \sim N,\ \big||a + n|^2 + |n|^2 - m\big| \le 1\} \le C N^{d - 2 + \varepsilon}$.
  - Exact exponent correspondences `waveCountingEstimate_matches_exponents` and `nlsCounting_matches_exponents` connecting Lemmas 3.1–3.2 to Sections 2.2.2–2.2.3 and 3.1.1.

## Module Structure

- `Papers/arxiv_2308_08411/` — Root module importing and exporting all sub-modules.
- `Papers/arxiv-2308.08411/Criticality.lean` — Section 2 regularity levels, criticality regimes, and second-iteration scaling exponents.
- `Papers/arxiv-2308.08411/Interactions.lean` — Sections 3.1.1, 3.2, and 3.3 high-high-to-low thresholds, Gibbs margins, and kinetic time scales.
- `Papers/arxiv-2308.08411/LatticeBounds.lean` — Canonical lattice/dyadic-shell definitions, polynomial divisor growth bound, and Gaussian-integer sum-of-two-squares bound.
- `Papers/arxiv-2308.08411/WaveGeometry.lean` — Geometric volume-packing, 1D convex/piecewise-monotone fiber derivative bounds, and triangle-altitude/gradient estimates.
- `Papers/arxiv-2308.08411/WaveSumCounting.lean` — Cylinder-plus-fiber intersection lattice bound (`card_cylinder_inter_fiber_le`) and proof of Lemma 3.1(2) (`wave_counting_sum`).
- `Papers/arxiv-2308.08411/WaveDiffTwoDim.lean` — Sharp universal 2D wave difference bound (`wave_counting_diff_two_dim_general`), $O(N^{3/2})$ corollaries (`wave_counting_diff_two_dim_of_le`, `wave_counting_diff_two_dim`), and counterexample (`not_wave_counting_diff_two_dim_all_A`) for Lemma 3.1(3).
- `Papers/arxiv-2308.08411/WaveDiffCounting.lean` — Proof of Lemma 3.1(1) (`wave_counting_diff`, $d \ge 3$).
- `Papers/arxiv-2308.08411/NlsUnrestricted.lean` — Unrestricted proof of Lemma 3.2(2) (`nls_counting_sum_unrestricted`, $d \ge 2$).
- `Papers/arxiv-2308.08411/Counting.lean` — Section 3.1.2 consolidated theorems (`lemma_3_1_wave_counting`, `lemma_3_2_nls_counting`) and exponent matches.

## Formalization Notes

Three minor source discrepancies in `ProbabilisticScaling_Kenig-revision.tex` (`arXiv:2308.08411v1`) are recorded with explicit Lean counterexamples and sharp repairs under standard Lean axioms:

1. **Section 2.2.2 (`ProbabilisticScaling_Kenig-revision.tex:292`, `arXiv:2308.08411v1`)**: For $(d, p) = (2, 2)$ in the semilinear wave equation, line 292 repeats the $(d, p) = (1, 2)$ display $|X_k| \lesssim N^{-p(\alpha + 1) + d(p - 1)/2 - 1}$ before stating the threshold $s = -5/4$. Applying the 2D wave counting bound $N^{3/2}$ from Lemma 3.1(3) in (2.14) gives $|X_k| \lesssim N^{-p(\alpha + 1) + d(p - 1)/2 - 5/4}$, which matches $s = -5/4$ (whereas $-1$ yields $s = -1$): formalized in `Papers.arxiv_2308_08411.waveModeAmplitudeExp_two_two` and `Papers.arxiv_2308_08411.wave_two_two_display_offset_discrepancy`.
2. **Section 3.1.1 (`ProbabilisticScaling_Kenig-revision.tex:360`, `arXiv:2308.08411v1`)**: For the quadratic wave equation ($p = 2$) with $\mathcal{N}_2(u) = u^2$, line 360 states $s_{pr} \ge s_{hhl}$ for $d \ge 5$, whereas Table 1 (line 368) has $s_{pr} = -3/2$ ($d \ge 3$) and $s_{hhl} = -d/4$, giving $-3/2 \ge -d/4 \iff d \ge 6$ (with $s_{pr} = -3/2 < -5/4 = s_{hhl}$ at $d = 5$, while $d \ge 5$ is the sharp threshold for the non-$u^2$ branch $s_{hhl} = -(d + 1)/4$): formalized in `Papers.arxiv_2308_08411.waveHhlCritical_two_true_le_waveProbCritical_iff`, `Papers.arxiv_2308_08411.waveProbCritical_five_two_lt_waveHhlCritical`, and `Papers.arxiv_2308_08411.waveHhlCritical_two_false_le_waveProbCritical_iff`.
3. **Section 3.1.2, Lemma 3.1(3) (`ProbabilisticScaling_Kenig-revision.tex:389, 397-400`, `arXiv:2308.08411v1`)**: Under the standing header quantifying over arbitrary dyadic $A, N$ with $|a| \sim A$, item (3) states $\#\{n \in \mathbb{Z}^2 : |n| \sim N,\ |\langle a + n \rangle - \langle n \rangle - m| \le 1\} \lesssim N^{3/2}$ without restricting $A \gtrsim N$ or including a $\min(A, N)^{-1/2}$ factor. At $A = 1$, $a = (1, 0)$, and $m = 0$, every $n$ in the annulus satisfies $|\langle a + n \rangle - \langle n \rangle| \le 1$, giving a lower bound of $(1/4) N^2$ for $N \ge 4$ and refuting an unrestricted $O(N^{3/2})$ bound (`Papers.arxiv_2308_08411.waveDiffCount_two_dim_unit_shift_ge`, `Papers.arxiv_2308_08411.not_wave_counting_diff_two_dim_all_A`). The sharp universal bound for all $A, N \ge 1$ and $|a| \sim A$ is $C \min(A, N)^{-1/2} N^2$ (`Papers.arxiv_2308_08411.wave_counting_diff_two_dim_general`), which yields $O(N^{3/2})$ whenever $|a| \ge N / 2$ — in particular in the high-high-to-high regime $|a| \sim N$ used in Section 2.2.2 (`Papers.arxiv_2308_08411.wave_counting_diff_two_dim_of_le`, `Papers.arxiv_2308_08411.wave_counting_diff_two_dim`).
