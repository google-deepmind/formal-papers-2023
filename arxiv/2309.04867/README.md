# Finite-Sample Analysis of Rotation Operator Under $\ell_2$ and $\ell_\infty$ Norms (`arXiv:2309.04867v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record the mathematical discrepancies encountered when formalizing the compiled LaTeX source `root.tex` (`arXiv:2309.04867v1`, lines 1–741). Every discrepancy below is backed by a Lean theorem or constructive counterexample verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Missing Absolute Value at $\theta = \pi$ under the $\ell_2$ Norm (`root.tex` line 183)

- **Source statement**: In Section 2.2 (Theorem 3, `root.tex` line 183), the specialization of the $\ell_2$ bound to $\theta = \pi$ is written as
  $$\|x_k - x^*\| \le (1 - 2\alpha)^{k - 1} D$$
  for constant step size $\alpha \in (0, 1)$.
- **Note**: Evaluating $g(\pi, \alpha) = (\alpha - 1)^2 + 2\alpha(1 - \alpha)(-1) + \alpha^2 = (1 - 2\alpha)^2$ gives $\sqrt{g(\pi, \alpha)}^{k-1} = |1 - 2\alpha|^{k - 1}$. When $\alpha \in (1/2, 1)$ and $k$ is even (for example $\alpha = 3/4$, $x_1 = (1, 0)^\top$, $k = 2$), $(1 - 2\alpha)^{k - 1} D = -1/2 < 0 < 1/2 = \|x_2 - x^*\|_2$.
- **Lean repair & witness**:
  - Sharp bound with absolute value: `l2_finite_sample_bound_pi` (and exact formula `l2_finite_sample_eq_pi`).
  - Un-absoluted bound under $0 < \alpha \le 1/2$: `l2_finite_sample_bound_pi_of_le_half`.
  - Constructive counterexample: `not_l2_pi_bound_without_abs_witness` (`L2Analysis.lean`).

### 2. Missing Step-Size Condition and Absolute Value at $\theta \in \{\pi, \pi/2\}$ under the $\ell_\infty$ Norm (`root.tex` lines 309, 313–321, 358)

- **Source statement**: In Section 2.3 (Theorem 6, Eq. (13), `root.tex` lines 313–321), the finite-sample bound for $\theta \in \Theta = \{\pi/2, \pi\}$ is stated as
  $$\|x_k - x^*\|_\infty \le \begin{cases} (1 - 2\alpha)^{k - 1} D, & \theta = \pi, \\ (0.5)^{\lfloor (k - 1) / 2 \rfloor} D, & \theta = \pi / 2. \end{cases}$$
- **Discrepancies**:
  1. For $\theta = \pi$, as in Item 1, $(1 - 2\alpha)^{k - 1}$ omits the absolute value $|1 - 2\alpha|^{k - 1}$ (similarly `root.tex` line 309 writes $\|P_k\|_\infty = 1 - 2\alpha < 1$). At $\alpha = 3/4$, $x_1 = (1, 0)^\top$, $k = 2$, $\|x_2\|_\infty = 1/2 > -1/2$.
  2. For $\theta = \pi / 2$, the rate $(0.5)^{\lfloor(k-1)/2\rfloor} D$ requires fixing $\alpha = 1/2$ (note that lines 354–364 deduce $\|P^2\|_\infty = 1/2$ only for $\alpha = 1/2$; line 358 also prints $P^k x_1$ instead of $P^{k-1} x_1$). For general $\alpha \in (0, 1)$, the two-step $\ell_\infty$ operator norm is $|1 - 2\alpha| + 2\alpha(1 - \alpha)$; at $\alpha = 1/4$, $x_1 = (1, 1)^\top$, $k = 3$, one has $\|x_3\|_\infty = 7/8 > 1/2$.
- **Lean repair & witnesses**:
  - Sharp bounds for $\theta = \pi$: `linf_finite_sample_bound_pi` and `linf_finite_sample_bound_pi_of_le_half`, with counterexample `not_linf_pi_bound_without_abs_witness` (`LinfBasic.lean`).
  - General and $\alpha = 1/2$ bounds for $\theta = \pi / 2$ (and $3\pi / 2$): `linf_finite_sample_bound_pi_div_two`, `linf_finite_sample_bound_pi_div_two_half`, `linf_finite_sample_bound_three_pi_div_two`, and `linf_finite_sample_bound_three_pi_div_two_half`, with counterexample `not_linf_pi_div_two_half_bound_witness` (`LinfBasic.lean`).

### 3. Product Indexing and Conditional Nature of the $T$-Step Lower Bound in Lemma 3 (`root.tex` lines 392–398, 467–471)

- **Source statement**: Lemma 3 (`root.tex` lines 395–397) states that for all $i > 0$ and $\theta \in (0, \pi / 2)$ with pseudo-period $T$,
  $$\beta_l \|x_i\|_\infty \le \|x_{i+T}\|_\infty = \|P_{i+T} \cdots P_i x_i\|_\infty \le \beta_u \|x_i\|_\infty,$$
  where $\beta_l = \frac{1}{2}\bigl(1 + \tan(\frac{\pi}{4} - \frac{\theta}{2})\bigr)$.
- **Discrepancies**:
  1. **Index count**: Advancing from $x_i$ to $x_{i+T}$ applies $T$ operators $P_{i+T-1} \cdots P_i x_i$, rather than $T + 1$ operators $P_{i+T} \cdots P_i x_i$.
  2. **Unconditional $T$-step lower bound**: Because the iteration can cross a corner of the $\ell_\infty$ square before step $i + T - 1$ (and shrink below $\beta_l \|x_i\|_\infty$ across multiple steps), the inequality $\beta_l(\theta) \|x_i\|_\infty \le \|x_{i+T}\|_\infty$ does not hold unconditionally for all $x_i$ and $\theta \in (0, \pi / 2)$. For example, at $\theta = 5\pi / 12$ ($T = 3$), $x_1 = (1, 0)^\top$, and $i = 1$, we have $\|x_4\|_\infty < 1/2 < \beta_l(5\pi / 12) \|x_1\|_\infty$.
     The lower bound $\beta_l \|x_i\|_\infty \le \|x_{i+T}\|_\infty$ holds conditionally when the orbit has not yet shrunk prior to step $i + T - 1$ ($\|x_{i+T-1}\|_\infty = \|x_i\|_\infty$), while unconditionally $\beta_l$ is a 1-step lower bound ($\beta_l \|x\|_\infty \le \|P_{1/2} x\|_\infty$, yielding $\beta_l^T \|x_i\|_\infty \le \|x_{i+T}\|_\infty$).
- **Lean repair & witness**:
  - Unconditional 1-step and $T$-step lower bounds: `linfBetaL_mul_norm_le_kmLinfStep`, `linfBetaL_pow_mul_norm_le_iterate`, `linfBetaL_pow_le_linfBetaU` (`LinfRates.lean`).
  - Conditional $T$-step lower bound: `norm_kmLinfSeq_add_pseudoPeriod_ge_of_eq` (`LinfRates.lean`).
  - Constructive counterexample at $\theta = 5\pi / 12$: `not_linf_lemma3_general_lower_bound_witness` (`LinfCounterexamples.lean`).

### 4. Rounding Direction in Table 1 (`root.tex` lines 452–465)

- **Source statement**: Table 1 (`root.tex` lines 452–465) reports five four-decimal values for $\beta_u(\theta)$ computed by brute-force search over a lateral face with stated precision `0.0001`: `0.8974` ($\theta = \pi / 12$), `0.8211` ($\theta = \pi / 6$), `0.7504` ($\theta = \pi / 4$), `0.6830` ($\theta = \pi / 3$), and `0.5` ($\theta = \pi / 2$).
- **Note**: While all five entries agree with $\beta_u(\theta)$ within the stated `0.0001` search tolerance (`0.5` is exact at $\theta = \pi / 2$, and `0.8974` at $\theta = \pi / 12$ rounds upward above $\beta_u(\pi / 12) \approx 0.897394$), the three rounded-down four-decimal entries `0.8211`, `0.7504`, and `0.6830` are strictly smaller than $\beta_u(\theta)$ and therefore fail as strict upper bounds on $\beta_u(\theta)$ unless augmented by the `0.0001` tolerance:
  - At $\theta = \pi / 3$ ($T = 3$), $x_1 = (1, \sqrt{3} - 2)^\top \in \mathrm{lateralLinf2}$ gives $\|x_4\|_\infty \ge (1 + \sqrt{3}) / 4 \approx 0.6830127 > 0.6830$.
  - At $\theta = \pi / 4$ ($T = 4$), $x_1 = (1, 501 / 1000)^\top \in \mathrm{lateralLinf2}$ maintains $x_2, x_3, x_4$ on the upper edge $y = 1501 / 2000 = 0.7505$ and gives $\|x_5\|_\infty > 0.7504$.
  - At $\theta = \pi / 6$ ($T = 6$), $x_1 = (1, 803 / 1250)^\top \in \mathrm{lateralLinf2}$ maintains $x_2, \dots, x_6$ on the upper edge $y = 2053 / 2500 = 0.8212$ and gives $\|x_7\|_\infty > 0.82116 > 0.8211$.
- **Lean witnesses**: `not_table1_pi_div_three_bound_witness`, `not_table1_pi_div_four_bound_witness`, `not_table1_pi_div_six_bound_witness`, and `linfBetaU_pi_div_two` (`LinfCounterexamples.lean`).

## Source & Attribution

- **Title**: *Finite-sample analysis of rotation operator under $l_2$ norm and $l_\infty$ norm*
- **Author(s)**: Mi Zhou
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2309.04867 (`arXiv:2309.04867v1`); arXiv cs.DM (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification Status

This formalization covers all compiled mathematical definitions, lemmas, propositions, and theorems in `root.tex` (`arXiv:2309.04867v1`, lines 1–741):

- **Section 2.1 (Preliminaries)**: $\ell_2$ and $\ell_\infty$ norms on $\mathbb{R}^n$ and $\mathbb{R}^2$, norm equivalence, induced $\ell_\infty$ matrix operator norm, non-expansive / quasi-nonexpansive / asymptotically non-expansive operator classes, Krasnoselskii–Mann (KM) averaging fixed-point invariance, and uniqueness of the zero fixed point for 2D rotations with $\theta \in (0, 2\pi)$.
- **Section 2.2 (Deterministic $\ell_2$ Analysis)**: Non-expansiveness of $R(\theta)$ under $\|\cdot\|_2$, exact finite-sample convergence identities and bounds for constant step size $\alpha \in (0, 1)$, global optimality of $\alpha = 1/2$, and the sharp $\theta = \pi$ bound with $|1 - 2\alpha|^{k - 1}$.
- **Section 2.3 (Deterministic $\ell_\infty$ Analysis)**: Non-expansiveness classification of the normalized rotation $R_{\infty,\theta}$ ($\Theta = \{\pi/2, \pi\}$ on $(0, \pi]$ and $\{\pi/2, \pi, 3\pi/2\}$ on $(0, 2\pi)$), global quasi-nonexpansiveness of the averaged operator $P_\alpha$, global geometric convergence for $\theta \in (0, 2\pi)$ and $\alpha \in (0, 1)$, sharp bounds at $\theta \in \{\pi/2, \pi, 3\pi/2, 3\pi/4\}$, one-step contraction for $\theta \in (\pi/2, \pi)$, pseudo-period $T(\theta) = \lceil \pi / \theta \rceil_+$, self-similarity and compactness attainment of $\beta_u(\theta)$, proof that $\beta_u(\theta) < 1$ for all $\theta \in (0, \pi/2)$, finite-sample bounds for all non-exceptional angles $\theta \in (0, \pi) \setminus \{\pi/2\}$, exact evaluation $\beta_u(\pi/2) = 1/2$, and explicit counterexamples to the unguarded lower-bound and numerical table assertions (see `## Formalization Notes`).
- **Section 3.1 (Stochastic $\ell_2$ Analysis)**: Affine-variance martingale-difference noise assumption (`HasAffineNoiseBound`), conditional and unconditional mean-square recursions, finite-sample mean-square error bounds for both $B > 0$ (`stoch_l2_finite_sample_bound`) and $B \ge 0$ (`stoch_l2_finite_sample_bound_of_nonneg_B`, matching the $B = 0$ setting illustrated in Section 4.3), and an explicit nontrivial probability-space witness (`exists_nontrivial_stoch_l2_witness`).

Section 4 of `root.tex` presents empirical simulation plots rather than formal theorems, and commented-out draft passages (`root.tex` lines 536–553, 615–653, and 726–728) are outside the compiled document. All Lean declarations are isolated inside `namespace Papers.arxiv_2309_04867` and are verified with zero `sorry` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Structure

All modules live under `Papers/arxiv_2309_04867/` (`Papers.arxiv_2309_04867`):

| Module | Mathematical Content |
|:--- |:--- |
| `Papers/arxiv_2309_04867/Preliminaries.lean` | Canonical $\ell_2$ / $\ell_\infty$ spaces (`Euclid2`, `Linf2`), norm equivalence, matrix operator norm, non-expansive hierarchy, KM averaging, `rotL2`, `rotLinf`, fixed-point uniqueness |
| `Papers/arxiv_2309_04867/L2Analysis.lean` | Normalized $\ell_2$ KM sequence, `opNorm_rotL2_eq_one`, `l2ContractionFactor`, optimality of $\alpha = 1/2$, finite-sample $\ell_2$ formulas/bounds, $\theta = \pi$ witness |
| `Papers/arxiv_2309_04867/LinfBasic.lean` | `gammaLinf`, `rotLinfNormed`, `kmLinfStep`, `kmLinfSeq`, non-expansiveness classification, quasi-nonexpansiveness, special angles ($\pi, \pi/2, 3\pi/2, 3\pi/4$) and witnesses |
| `Papers/arxiv_2309_04867/StochasticL2.lean` | `HasAffineNoiseBound`, `stochKmL2Seq`, $L^2$ / adaptedness proofs, conditional expectation recursion, Theorem 9 (`stoch_l2_finite_sample_bound`), `Bool` probability-space witness |
| `Papers/arxiv_2309_04867/LinfConvergence.lean` | `lateralLinf2`, quarter-turn symmetry, global geometric convergence (`tendsto_kmLinfSeq_zero`), obtuse-angle contraction `linfObtuseFactor` and sharpness witness |
| `Papers/arxiv_2309_04867/LinfRates.lean` | `pseudoPeriod`, `linfBetaL`, `linfBetaU`, compactness attainment, self-similarity (`linfBetaU_eq_sSup_sphere`), unconditional 1-step and conditional $T$-step lower bounds |
| `Papers/arxiv_2309_04867/LinfFiniteSample.lean` | Proof of `linfBetaU_lt_one` for $\theta \in (0, \pi/2)$, non-exceptional finite-sample bounds (`linf_finite_sample_bound_not_mem_Theta`, `linf_finite_sample_bound_rat_mul_pi`), non-vacuity witness |
| `Papers/arxiv_2309_04867/LinfCounterexamples.lean` | Exact evaluation `linfBetaU (π / 2) = 1 / 2`, Lemma 3 $5\pi/12$ counterexample, Table 1 counterexamples at $\pi/3$, $\pi/4$, and $\pi/6$ |

## Source-to-Lean Correspondence

| Compiled Source Item (`root.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Sec. 2.1, Defs. 1–3 (`L101–121`) | `Euclid2`, `Linf2`, `norm_euclideanSpace_eq`, `norm_piLp_top_eq_iSup`, `toLinf2`, `linf_mulVec_norm_le`, `matrix_linftyOpNorm_fin2` |
| Sec. 2.1, Def. 4 (`L122–130`) | `IsNonexpansiveOn`, `IsQuasiNonexpansiveOn`, `IsAsymptoticallyNonexpansiveOn`, `IsAsymptoticallyQuasiNonexpansive`, hierarchy implications |
| Sec. 2.1, Def. 5 & Lem. 1 (`L132–143`) | `krasnoselskiiMann`, `krasnoselskiiMann_const_eq_iterate`, `fixedPoints_krasnoselskiiAvg` |
| Sec. 2.1, Thm. 1 (`L144–150`) | `rotMatrix`, `rotL2`, `rotLinf`, `fixedPoints_rotL2_eq_zero`, `fixedPoints_rotLinf_eq_zero` |
| Sec. 2.2, Eq. (3) (`L153–169`) | `kmL2NormalizedStep`, `kmL2NormalizedStep_eq_krasnoselskiiAvg`, `kmL2Seq`, `kmL2Seq_eq_krasnoselskiiMann` |
| Sec. 2.2, Thm. 2 (`L170–176`) | `opNorm_rotL2_eq_one`, `rotL2_nonexpansive` |
| Sec. 2.2, Thm. 3 (`L177–229`) | `l2ContractionFactor`, `l2ContractionFactor_ge_one_half`, `l2_finite_sample_eq`, `l2_finite_sample_bound`, `l2_finite_sample_bound_fixedPt`, `l2_finite_sample_bound_pi`, `not_l2_pi_bound_without_abs_witness` |
| Sec. 2.3, Lem. 2 (`L238–273`) | `isNonexpansive_rotLinfNormed_iff_of_mem_Ioc`, `isNonexpansive_rotLinfNormed_iff_of_mem_Ioo`, `not_isNonexpansive_rotLinfNormed_pi_div_four` |
| Sec. 2.3, Thm. 4 (`L274–286`) | `norm_kmLinfStep_le`, `fixedPoints_kmLinfStep_eq_zero`, `isQuasiNonexpansive_kmLinfStep` |
| Sec. 2.3, Thm. 5 (`L288–311`) | `gammaLinf_bounds`, `tendsto_kmLinfSeq_zero`, `tendsto_kmLinfSeq_zero_of_mem_Ioo`, `tendsto_kmLinfSeq_fixedPt` |
| Sec. 2.3, Thm. 6 & `3π/4` (`L313–376`) | `linf_finite_sample_bound_pi`, `linf_finite_sample_bound_pi_div_two`, `linf_finite_sample_bound_pi_div_two_half`, `linf_finite_sample_bound_three_pi_div_two`, `linf_finite_sample_bound_three_pi_div_four`, `not_linf_pi_bound_without_abs_witness`, `not_linf_pi_div_two_half_bound_witness` |
| Sec. 2.3, Thm. 7 (`L378–391`) | `linfBetaU_lt_one`, `linf_finite_sample_bound_acute`, `linf_finite_sample_bound_obtuse`, `linf_finite_sample_bound_not_mem_Theta` (generalizing to all real $\theta \in (0, \pi) \setminus \{\pi/2\}$), `linf_finite_sample_bound_rat_mul_pi`, `exists_nontrivial_linf_rates_witness` |
| Sec. 2.3, Lem. 3 & Def. 6 (`L392–471`) | `pseudoPeriod`, `linfBetaL`, `linfBetaU`, `linfBetaU_eq_sSup_sphere`, `norm_kmLinfSeq_add_pseudoPeriod_le`, `linfBetaL_mul_norm_le_kmLinfStep`, `linfBetaL_pow_mul_norm_le_iterate`, `norm_kmLinfSeq_add_pseudoPeriod_ge_of_eq`, `not_linf_lemma3_general_lower_bound_witness` |
| Sec. 2.3, Table 1 (`L446–465`) | `linfBetaU_pi_div_two`, `not_table1_pi_div_three_bound_witness`, `not_table1_pi_div_four_bound_witness`, `not_table1_pi_div_six_bound_witness` |
| Sec. 2.3, Thm. 8 (`L493–535`) | `linfObtuseFactor`, `norm_kmLinfStep_obtuse_le`, `norm_kmLinfSeq_succ_obtuse_le`, `norm_kmLinfStep_obtuse_sharp`, `linf_finite_sample_bound_obtuse` |
| Sec. 3.1, Assump. 1 (`L558–566`) | `HasAffineNoiseBound`, `stronglyMeasurable_stochKmL2Seq`, `memLp_stochKmL2Seq` |
| Sec. 3.1, Thm. 9 (`L582–613`) | `l2ContractionFactor`, `condExp_norm_sq_succ_ae_le`, `integral_norm_sq_succ_le`, `stoch_l2_finite_sample_bound`, `stoch_l2_finite_sample_bound_of_nonneg_B`, `exists_nontrivial_stoch_l2_witness` |
