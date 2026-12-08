# On the Metric Upper Density of Birkhoff Sums for Irrational Rotations

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Lorenz Frühwirth and Manuel Hauke, *"On the metric upper density of Birkhoff sums for irrational rotations"*, *Nonlinearity* (2023), DOI: https://doi.org/10.1088/1361-6544/ad086f (`arXiv:2303.15992`).

## Formalization Notes

**Source**: Lorenz Frühwirth and Manuel Hauke, *"On the metric upper density of Birkhoff sums for irrational rotations"*, *Nonlinearity* (2023), DOI `https://doi.org/10.1088/1361-6544/ad086f`, `arXiv:2303.15992v2` (`main.tex`).

During the Lean 4 formalization of `arXiv:2303.15992`, five statement discrepancies were identified in the compiled LaTeX source. In each case, the underlying mathematical method of Frühwirth and Hauke is sound; below we record the exact compiled source location, the formal counterexample witness to the literal printed wording, and the amended statement proved in `namespace Papers.arxiv_2303_15992`.

---

### 1. Normalized vs. Unnormalized Kronecker Discrepancy in Corollary 2

- **Source location**: `main.tex`, lines 148–149 and Corollary 2 (second bullet, line 191).
- **Note**: Line 148 defines the normalized discrepancy
  $$D_N((x_n)_{n \in \mathbb{N}}) := \sup_{0 \le a < b \le 1} \left\lvert \frac{\lvert \{1 \le n \le N : \{x_n\} \in [a, b)\} \rvert}{N} - (b - a) \right\rvert \in [0, 1],$$
  and line 191 writes that $\{N \in \mathbb{N} : D_N((n\alpha)_{n \in \mathbb{N}}) \ge \psi(\log N)\}$ has upper density $1$ for any monotone $\psi$ with $\sum_{k=1}^\infty 1/\psi(k) = \infty$ (citing Khintchine 1923, which studies the unnormalized discrepancy $N D_N$). Because $D_N((n\alpha)) \le 1$ for every $N \ge 1$, taking $\psi(x) = x$ makes $D_N((n\alpha)) < \log N$ for all $N \ge 3$, so the literal set has upper natural density $0$. Since $N D_N((n\alpha)) = \sup_{0 \le a < b \le 1} \lvert S_N(\mathbf{1}_{[a,b)}(\{\cdot\}) - (b - a), \alpha, 0) \rvert$, the intended statement is for the unnormalized discrepancy $N D_N((n\alpha)_{n \in \mathbb{N}}) \ge \psi(\log N)$.
- **Formal counterexample**: `upperNaturalDensity_kroneckerDiscrepancy_id_eq_zero` (`DiscontinuousMain.lean`).
- **Amended theorems**: `ae_restrict_Ico_natMul_kroneckerDiscrepancy_upperDensity_eq_one`, `ae_restrict_Ico_natMul_kroneckerDiscrepancy_upperDensity_eq_one_of_tendsto`, and `ae_restrict_Ico_natMul_kroneckerDiscrepancy_upperDensity_eq_one_of_eventually_le` (`DiscontinuousMain.lean`).

---

### 2. Orbit-Avoidance Shift and Variation Control in Proposition 1.5

- **Source location**: `main.tex`, Proposition 1.5 (lines 294–319).
- **Note**:
  1. Line 297 requires $x_1 \in A_N \subseteq [0, 1)$ and $\{q + n\alpha - x_1\} \notin A_N$ for $1 \le n \le N$. In the proof (lines 314–319), $\tilde{f}$ zeroes $f$ on $A_N$, which agrees with $f(n\alpha + q)$ when $\{q + n\alpha\} \notin A_N$ (not $\{q + n\alpha - x_1\} \notin A_N$). If $x_1 = 1/2$ and $A_1 = (1/4, 3/4)$, then $\{\alpha - 1/2\} \notin A_1$ holds for irrational $\alpha$ arbitrarily close to $x_1 = 1/2$, where $\lvert S_1(f, \alpha, 0)\rvert = \lvert f(\alpha)\rvert$ is unbounded while the right-hand side stays bounded.
  2. Applying the classical Denjoy–Koksma inequality to $\tilde{f}$ yields $\mathrm{Var}_{[0,1]}(\tilde{f}) \sum_{i=0}^{K(N)-1} b_i + N \lvert \int_{A_N} f \rvert$. Bounding $\mathrm{Var}_{[0,1]}(\tilde{f})$ by $O_f(\sup_{[0,1) \setminus A_N} \lvert f \rvert)$ requires bounded variation away from $A_N$ (which holds automatically for every logarithmic observable of Definition 1.2, as used in Theorem 3(i) and Theorem 6, whereas an arbitrary $1$-periodic integrable function with a single singularity at $x_1$ can oscillate with infinite variation away from $x_1$).
- **Formal counterexample**: `not_denjoyKoksma_singularity_of_shifted_avoidance` (`Defs.lean`).
- **Amended theorems**: `denjoyKoksma_singularity_cutoff`, `denjoyKoksma_singularity_bv_controlled`, `denjoyKoksma_singularity_log_observable`, and `denjoyKoksma_singularity_log_observable_max` (`Defs.lean`).

---

### 3. Tail-Sum vs. Prefix-Sum Jump Weights and Rational Translation in Lemma 3.1 and Theorems 7–8

- **Source location**: `main.tex`, Lemma 3.1 (lines 393–425), Theorem 7 (lines 429–439), Theorem 8 (lines 442–458), and line 857.
- **Note**:
  1. In the proof of Lemma 3.1 (lines 413–414), summation by parts rewrites $\sum_{i=1}^\nu A_i (\mathbf{1}_{[0, x_i)}(x) - x_i)$ using $[0, x_i) = \bigsqcup_{k=1}^i [x_{k-1}, x_k)$ ($x_0 := 0$), which gives the **tail sum** $d_k = \sum_{i=k}^\nu A_i$ on $[x_{k-1}, x_k)$, not the printed prefix sum $c_k = \sum_{j=1}^k A_j$. Whenever $\sum_{i=1}^\nu A_i \ne 0$ or $x_1 = 0$ (so $A_1 \ne 0$ at $0$), the prefix-sum model $g_{\mathrm{lit}}$ differs from the true step–sawtooth model by a non-smooth step indicator whose Birkhoff sums are unbounded a.e. Even when $\sum A_i = 0$ and $x_1 = 0$ — notably for the $1/2$-discrepancy function $f(x) = \mathbf{1}_{[0, 1/2)}(\{x\}) - \mathbf{1}_{[1/2, 1)}(\{x\})$ of Corollary 2 ($x_1 = 0, x_2 = 1/2$, $A_1 = -2, A_2 = 2$) — the printed prefix-sum moment vanishes ($c_1(x_1 - 0) + c_2(x_2 - x_1) = 0$), whereas the tail-sum moment is $\sum_{k=1}^\nu d_k(x_k - x_{k-1}) = \sum_{i=1}^\nu A_i x_i = 1 \ne 0$.
  2. Line 405 asserts that $\sum_{i=1}^\nu A_i \ne 0$ or $\sum_{i=1}^\nu c_i(x_i - x_{i-1}) \ne 0$ is invariant under translation $f_y(x) := f(x + y)$ for all $y \in [0, 1)$, and line 857 uses this to reduce $q \in \mathbb{Q}$ to $q = 0$ in Theorems 7 and 8. Because translating across $0 \equiv 1 \pmod 1$ adds $A_i$ each time a breakpoint wraps around $0$, neither the prefix-sum moment nor the repaired tail-sum moment is translation-invariant when $\sum A_i = 0$: for the symmetric observable $h = \mathbf{1}_{[1/5, 2/5]} - \mathbf{1}_{[3/5, 4/5]}$ of Proposition 3.4, setting $f(x) := h(x - 1/5)$ gives $\sum A_i x_i \ne 0$ at $q = 0$, yet at $q = -1/5 \in \mathbb{Q}$ one has $S_N(f, \alpha, -1/5) = S_N(h, \alpha, 0)$, whose exceedance sets have upper density $\le 1 - \delta < 1$ by Proposition 3.4. When $\sum A_i \ne 0$, at $q = 0$, or whenever $\nu \le 2$, the condition holds automatically.
- **Formal counterexamples**: `not_periodicBirkhoffSum_sub_literalModel_bdd`, `ralston_half_discrepancy_moments`, `not_translationInvariant_aiciCondition`, `not_translationInvariant_tailMomentCondition` (`RepresentationCounterexamples.lean`), and `counterexample_thm7_prefixMoment_at_zero`, `not_thm7_prefixMoment_at_zero`, `counterexample_thm7_unshifted_moment`, `not_thm7_unshifted_moment_for_all_rat` (`DiscontinuousMain.lean`).
- **Amended theorems**: `exists_abs_periodicBirkhoffSum_sub_ratDiscModel_le_ae` (`Representation.lean`), `ae_restrict_Ico_ratDisc_upperNaturalDensity_eq_one_of_shifted` (with unconditional specializations `_zero`, `_of_totalBreakJump_ne_zero`, `_of_le_two`), `ae_restrict_Ico_ratDisc_upperNaturalDensity_pos`, and `forall_Ioo_exists_const_ae_restrict_Ico_ratDisc_koksma_ge_of_shifted` (`DiscontinuousRefined.lean`).

---

### 4. Parity Indicator in Lemma 3.6

- **Source location**: `main.tex`, Lemma 3.6 (lines 582–592).
- **Note**: Lines 587–589 display
  $$S_{b q_{k-1}}(\mathbf{1}_{[r_1/s_1, r_2/s_2]}, \alpha) = b \left( \left\{\frac{r_1}{s_1} q_{k-1}\right\} + (-1)^{k-1}\mathbf{1}_{\{s_1 \mid q_{k-1}\}} - \left\{\frac{r_2}{s_2} q_{k-1}\right\} - (-1)^{k-1}\mathbf{1}_{\{s_2 \mid q_{k-1}\}} \right).$$
  The proof (lines 594–616) treats odd $k$, where $\delta_{k-1} = q_{k-1}\alpha - p_{k-1} > 0$ shifts a boundary hit $n/q_{k-1} = r_i/s_i$ slightly right; for even $k$, $\delta_{k-1} < 0$ shifts the boundary point slightly left (so $r_1/s_1$ exits $[r_1/s_1, r_2/s_2]$ while $r_2/s_2$ stays inside, contributing $0$ rather than $(-1)^{k-1} = -1$). For example, on $[0, 1/2]$ ($r_1/s_1 = 0/1, r_2/s_2 = 1/2$) with even $k$ and odd $q_{k-1}$, the printed formula gives $b(-1 - 1/2) = -3b/2$, whereas the true Birkhoff sum is $-b/2$. Replacing $(-1)^{k-1}\mathbf{1}_{\{s_i \mid q_{k-1}\}}$ by $\mathbf{1}_{\{\text{$k$ odd} \wedge s_i \mid q_{k-1}\}}$ for the half-open indicator $\mathbf{1}_{[r_1/s_1, r_2/s_2)}$ (and adding the exact single-endpoint correction $\mathbf{1}_{\{\text{$k$ even} \wedge s_2 \mid q_{k-1}\}} - \mathbf{1}_{\{\text{$k$ odd} \wedge s_1 \mid q_{k-1}\}}$ for closed $[r_1/s_1, r_2/s_2]$) makes Lemma 3.6 exact for all $k \ge 1$ and leaves all downstream proofs (Lemmas 3.7–3.8 and Proposition 3.2) unchanged.
- **Formal counterexample**: `not_periodicBirkhoffSum_indicator_eq_neg_one_pow_formula` (`DiscontinuousBlock.lean`).
- **Amended theorems**: `periodicBirkhoffSum_indicator_rat_Ico_mul_convDen`, `periodicBirkhoffSum_indicator_rat_Icc_mul_convDen`, `periodicBirkhoffSum_centered_indicator_rat_Ico_mul_convDen`, and `periodicBirkhoffSum_centered_indicator_rat_Icc_mul_convDen` (`DiscontinuousBlock.lean`).

---

### 5. Marginal Congruence Weight in Lemma 3.10

- **Source location**: `main.tex`, Lemma 3.10 (lines 757–763).
- **Note**: The displayed congruence-mixing estimate in Lemma 3.10 writes the limiting conditional probability of $q_{m+p}(\alpha) \equiv u \pmod v$ as $\frac{1}{k(v)} \mathbb{P}[\alpha \in E]$, where $k(v) = \lvert \{(u_1, u_2) \in \{0, \dots, v-1\}^2 : \gcd(u_1, u_2, v) = 1\} \rvert$. By Kesten (1962) and Szüsz (1961), the pair $(q_{n-1} \bmod v, q_n \bmod v)$ equidistributes asymptotically with respect to Gauss measure (and conditional Lebesgue measure) over the $k(v)$ admissible pairs, each with weight $1/k(v)$. Projecting onto the second coordinate $q_n \equiv u \pmod v$ sums over the fiber $m(u, v) := \lvert \{u_1 \in \{0, \dots, v-1\} : \gcd(u_1, u, v) = 1\} \rvert \ge 1$, giving limiting weight $m(u, v)/k(v)$ rather than $1/k(v)$ (for instance, at $u = 1$, $m(1, v) = v > 1$ for every $v \ge 2$). Because $1/k(v) \le m(u, v)/k(v) \le v/k(v)$ depends only on $(u, v)$ and cancels identically in the Erdős–Rényi Paley–Zygmund ratio of Lemma 3.12, Lemma 3.12 holds verbatim without modification.
- **Formal counterexample**: `not_kesten_uniform_inv_weight` (`RefinedBorelBernstein.lean`, using `GenContFract.exists_tendsto_measureReal_convDen_mod_ne_inv`).
- **Amended theorems**: `kesten_convDen_mod_mixing_rpow_sqrt` and `kesten_convDen_mod_mixing` (`RefinedBorelBernstein.lean`).

---

### Proof-Method Note: Bypassing the Super-$K \log K$ Growth-Reduction Step

In the proofs of Theorem 7 (line 857) and Theorem 3(i) (line 1298), `main.tex` remarks that one may assume without loss of generality that $\lim_{K \to \infty} \psi(K)/(K \log K) = \infty$ by monotonicity. For pathological monotone $\psi$ built from constant plateaus along a super-exponential tower, no monotone majorant $\varphi \ge \psi$ can simultaneously satisfy $\varphi(K)/(K \log K) \to \infty$ and $\sum_{k=1}^\infty 1/\varphi(k) = \infty$ (`not_wlog_super_klogk_majorant` and `not_wlog_super_klogk_loglogk_majorant` in `GrowthReduction.lean`). Nevertheless, every monotone $\psi$ with $\sum_{k=1}^\infty 1/\psi(k) = \infty$ *does* admit the linear majorant $g(k) = \max(\psi(k), M k)$ (`not_summable_max_linear` in `BorelCantelliQuant.lean`). Combining quantitative Borel–Bernstein avoidance (`ae_restrict_Ico_infinite_mod_avoidBad`) with $L^2$ Ostrowski-remainder bounds (`OstrowskiSawtoothL2.lean`, `OstrowskiComboDensity.lean`, `OstrowskiLogSawtoothL2.lean`, `LogRemainderDet.lean`, `LogRemainderL2.lean`) proves all divergent statements in Theorem 1, Corollary 2, Theorem 3(i), Theorem 7, Proposition 3.2, and Remark 1.3(1) **unconditionally** for every monotone positive $\psi$ with $\sum_{k=1}^\infty 1/\psi(k) = \infty$.

## Source & Attribution

- **Title**: *On the metric upper density of Birkhoff sums for irrational rotations*
- **Author(s)**: Lorenz Frühwirth, Manuel Hauke
- **Copyright**: Copyright © 2023 Lorenz Frühwirth, Manuel Hauke (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.15992 (`arXiv:2303.15992`); DOI: https://doi.org/10.1088/1361-6544/ad086f; Nonlinearity
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, lemma, proposition, theorem, corollary, and mathematical remark in the compiled source (`arXiv:2303.15992`) is formalized in Lean 4 inside `namespace Papers.arxiv_2303_15992` and exported by `Papers/arxiv_2303_15992/`.

- **Canonical Prerequisites**: Paper-independent continued-fraction and circle-rotation background is proved under standard Lean axioms in `PaperLib/Algebra/GeneralisedGaussKuzmin/{ModuloState,SkewProductBV,SkewSpectralGap,KestenMixing,DiamondVaaler,KhintchineLevy}.lean` and `PaperLib/Dynamics/Circle/{DenjoyKoksma,SmoothDerivBirkhoff}.lean`, building on upstream `Mathlib`, `TauCeti`, `PaperLib.Dynamics.Circle.{Ostrowski,OstrowskiBirkhoff,ConvergentError}`, `PaperLib.Dynamics.LinearDynamics.UpperDensity.Basic`, and `PaperLib.Algebra.ContinuedFractions.BorelBernstein`.
- **Formalization Notes & Statement Discrepancies**: Five statement discrepancies in `arXiv:2303.15992` (normalized vs. unnormalized Kronecker discrepancy in Corollary 2, orbit-avoidance shift in Proposition 1.5, tail-sum vs. prefix-sum jump weights and translation invariance in Lemma 3.1/Theorems 7–8, even-`k` parity indicator in Lemma 3.6, and marginal congruence weight in Lemma 3.10) are documented with formal counterexamples and sharp amended theorems in `## Formalization Notes`. All divergent Khintchine upper-density theorems hold unconditionally for every monotone positive `ψ` with `∑ 1 / ψ(k + 1) = ∞`.

## Module Map

| Module (`Papers/arxiv_2303_15992/`) | Mathematical Content |
|:--- |:--- |
| `Defs.lean` | Piecewise smooth observables with rational discontinuities (Definition 1.1), smooth observables with rational logarithmic singularities (Definition 1.2), exceedance sets, Ostrowski scales, and Proposition 1.5. |
| `DensityWindows.lean` | Ostrowski top-digit window cardinality bounds and subsequence lower bounds for `Dynamics.upperNaturalDensity`. |
| `GrowthReduction.lean` | Affine rescaling of divergent/convergent monotone series, monotone benchmark majorant constructions, and super-exponential plateau counterexamples to proof-step WLOG reductions. |
| `RefinedBorelBernstein.lean` | Lemma 3.9 (Erdős–Rényi Borel–Cantelli), Lemma 3.10 and Szüsz exponential mixing, and Lemma 3.12 with strengthened Borel–Bernstein dichotomy. |
| `BorelCantelliQuant.lean` | Quantitative congruence-refined Borel–Bernstein theorem with bad-event avoidance (`ae_restrict_Ico_infinite_mod_avoidBad`) and linear majorant preservation `max(φ(k), M · k)` (`not_summable_max_linear`). |
| `OstrowskiCounting.lean` | Exact Ostrowski representation bijections and uniform first/second-moment bounds for Ostrowski digit counts over `{0, ..., q_{K-1} - 1}`. |
| `SawtoothRemainderDet.lean` | Deterministic single-block sawtooth Birkhoff-sum decomposition into explicit floor/gcd terms plus `O(1)` error at all scales. |
| `OstrowskiSawtoothL2.lean` | Gauss-measure `L²` bound and bad-set avoidance (`exists_badSawtoothSet_bounds`) for lower-scale Ostrowski sawtooth remainders. |
| `OstrowskiComboDensity.lean` | Unconditional upper-density-`1` and positive-upper-density engines for finite linear combinations of shifted sawtooth observables. |
| `OstrowskiLogSawtoothL2.lean` | Gauss-measure `L²` bound and bad-set avoidance (`exists_badLogSawtoothSet_bounds`) for `log q_ℓ`-weighted Ostrowski sawtooth remainders. |
| `Representation.lean` | Repaired step–sawtooth Decomposition Lemma (Lemma 3.1) via Fourier/bounded-variation derivative control and rational-translation closure of `HasRatBreakDecomp`. |
| `RepresentationCounterexamples.lean` | Counterexamples to the literal prefix-sum formula and rational-translation invariance in Lemma 3.1, plus moment evaluation on the `1/2`-discrepancy function. |
| `DiscontinuousBlock.lean` | Sawtooth block asymptotics (Lemma 3.5) and rational-interval indicator block evaluation (Lemma 3.6). |
| `SingleBlock.lean` | Single convergent-block evaluation and cancellation at coprime denominators for step–sawtooth observables. |
| `DiscontinuousCases.lean` | Preparatory window estimates for upper density `1` (Lemma 3.7) and positive upper density (Lemma 3.8). |
| `DiscontinuousRefined.lean` | Unconditional refined Khintchine upper-density theorem (Theorem 7) and refined Denjoy–Koksma sharpness theorem (Theorem 8). |
| `DiscontinuousMain.lean` | Unconditional discontinuous upper-density dichotomy (Theorem 1), Corollary 2, Denjoy–Koksma sharpness (Theorem 4), Corollary 5, and Theorem 7 jump-moment counterexamples. |
| `DiscontinuousAppendix.lean` | Unconditional upper density `1` for contiguous rational-interval differences (Proposition 3.2) and the `[1/4, 1/2] - [1/2, 3/4]` benchmark remark. |
| `DiscontinuousCounterexample.lean` | Symmetric rational-interval differences with upper density at most `1 - δ < 1` (Proposition 3.4). |
| `LogAsymmetricPrep.lean` | Euler–Maclaurin logarithmic comparison (Proposition 4.1), rational-shift Diophantine distance (Proposition 4.2), error estimate (Proposition 4.3), and main-term estimate (Lemma 4.4). |
| `LogSymmetricPrep.lean` | Single-block symmetric logarithmic bounds and non-resonant remainder control for Lemma 4.5. |
| `LogSymmetricMiddle.lean` | Resonant middle-block cancellation for `x ↦ log ‖x - r/s‖` along continued-fraction scales. |
| `LogSymmetric.lean` | Full `O((log N)^2 log(log N))` bound for symmetric logarithmic singularities (Lemma 4.5 and Theorem 3(ii)). |
| `LogRemainderDet.lean` | Multi-scale deterministic bounds for symmetric logarithmic kernels and `1`-periodic BV functions, plus Ostrowski-sawtooth comparison for `x ↦ log {x - q}` remainders. |
| `LogRemainderL2.lean` | Unconditional two-sided upper-density-`1` engine (`ae_restrict_Ico_asymLog_add_symLogs_add_bv_eq_one_zero`) for asymmetric logarithmic singularities plus symmetric logarithmic kernels and BV remainders. |
| `LogMain.lean` | Unconditional divergent Khintchine-type upper density `1` for asymmetric logarithmic singularities (Theorem 3(i)) and asymmetric-vs.-symmetric oscillation separation. |
| `LogConvergent.lean` | Convergent Khintchine-type finiteness (Theorem 3(i)) and unconditional extension to composite sums of asymmetric logarithmic, symmetric logarithmic, and piecewise smooth observables (Remark 1.3(1)). |
| `LogKoksmaSharp.lean` | Asymptotic sharpness of the Denjoy–Koksma inequality with singularity for asymmetric logarithmic observables (Theorem 6). |

## Main Formalized Declarations

- **Function classes** (`Defs.lean`):
  `HasRatBreakDecomp`, `IsPiecewiseSmoothRatDisc`, `IsSmoothLogSingularity`, `IsSymmetricLogSingularity`, `IsAsymmetricLogSingularity`.
- **Theorem 1 & Corollary 2** (`DiscontinuousMain.lean`):
  `ae_restrict_Ico_piecewiseSmoothRatDisc_upperNaturalDensity_pos`, `ae_restrict_Ico_piecewiseSmoothRatDisc_upperNaturalDensity_pos_of_tendsto`, `ae_restrict_Ico_piecewiseSmoothRatDisc_upperNaturalDensity_pos_of_eventually_le`, `exists_const_ae_restrict_Ico_piecewiseSmoothRatDisc_finite`, `ae_restrict_Ico_sawtooth_upperNaturalDensity_eq_one`, `ae_restrict_Ico_localDiscrepancy_Icc_upperNaturalDensity_eq_one`, `ae_restrict_Ico_ralston_upperNaturalDensity_eq_one`, `ae_restrict_Ico_natMul_kroneckerDiscrepancy_upperDensity_eq_one`.
- **Theorem 3 & Remark 1.3** (`LogRemainderL2.lean`, `LogMain.lean`, `LogConvergent.lean`, `LogSymmetric.lean`):
  `ae_restrict_Ico_asymLog_add_symLogs_add_bv_eq_one_zero`, `ae_restrict_Ico_asymLog_upperNaturalDensity_eq_one`, `ae_restrict_Ico_asymLog_upperNaturalDensity_eq_one_of_eventually_le`, `exists_const_ae_restrict_Ico_asymLog_finite`, `ae_restrict_Ico_symLogSingularity_bigO`, `ae_restrict_Ico_symLogSingularity_isBigO`, `ae_restrict_Ico_asymLog_vs_symLog_separation`, `ae_restrict_Ico_sum_asym_sym_ratDisc_upperNaturalDensity_eq_one`, `exists_const_ae_restrict_Ico_sum_asym_sym_ratDisc_finite`.
- **Theorem 4, Corollary 5, Proposition 1.5 & Theorem 6** (`DiscontinuousMain.lean`, `Defs.lean`, `LogKoksmaSharp.lean`):
  `ae_restrict_Ico_koksma_sharp_piecewiseSmoothRatDisc`, `ae_restrict_Ico_koksma_dens1_sawtooth`, `ae_restrict_Ico_koksma_dens1_localDiscrepancy_Icc`, `ae_restrict_Ico_koksma_dens1_ralston`, `denjoyKoksma_singularity_cutoff`, `denjoyKoksma_singularity_log_observable`, `exists_const_fn_ae_restrict_Ico_forall_Ioo_asymLog_koksma_sharp`, `forall_Ioo_exists_const_ae_restrict_Ico_asymLog_koksma_sharp`, `ae_restrict_Ico_forall_Ioo_exists_const_asymLog_koksma_sharp`.
- **Theorems 7 & 8, Propositions 3.2 & 3.4, and Quantitative Borel–Bernstein** (`DiscontinuousRefined.lean`, `DiscontinuousAppendix.lean`, `DiscontinuousCounterexample.lean`, `RefinedBorelBernstein.lean`, `BorelCantelliQuant.lean`):
  `ae_restrict_Ico_ratDisc_upperNaturalDensity_eq_one_of_shifted`, `ae_restrict_Ico_ratDisc_upperNaturalDensity_pos`, `forall_Ioo_exists_const_ae_restrict_Ico_ratDisc_koksma_ge_of_shifted`, `ae_restrict_Ico_adjRatIntervalDiff_upperNaturalDensity_eq_one`, `exists_psi_upperNaturalDensity_symRatIntervalDiff_le`, `erdosRenyi_borelCantelli`, `kesten_convDen_mod_mixing_rpow_sqrt`, `ae_restrict_Ico_infinite_mod_cfPartQuotNat`, `ae_restrict_Ico_infinite_mod_avoidBad`.
