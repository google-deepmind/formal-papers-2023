# Twisted Recurrence for Dynamical Systems with Exponential Decay of Correlations

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Jiajie Zheng, *"Twisted recurrence for dynamical systems with exponential decay of correlations"* (`arXiv:2301.04736v1`, submitted `2023-01-11`), carried out on the canonical unit interval `I := Set.Icc (0 : ℝ) 1`.

## Formalization Notes

All items below refer to Jiajie Zheng, *"Twisted recurrence for dynamical systems with exponential decay of correlations"* (`main.tex`, `arXiv:2301.04736v1`, submitted `2023-01-11`). Each item is accompanied by a compiling Lean 4 counterexample in [Errata.lean](Papers/arxiv_2301_04736/Errata.lean) constructed on canonical `[0, 1]` systems satisfying every standing and local assumption of the paper, together with the amended result used in the formalization.

### 1. Radius argument $r_n(x)$ vs. $r_n(f(x))$ in $R_n$, Theorem 1, and Theorem 2

- **Source location**: `main.tex` (`arXiv:2301.04736v1`), Section 1 (line 85, Theorem 1 lines 126–128, Theorem 2 lines 132–143) and Section 3 (line 201, Lemma 7 lines 243–247).
- **Note**: The defining displays in Section 1 (line 85) and the start of Section 3 (line 201) write the twisted recurrence event as
  $$R_n(\{M_n\}_n, f) := \{x \in X : T^n x \in B(f(x), r_n(x))\}.$$
  However, the proofs in Sections 3 and 4 define $Y_n := \{(x, y) : y \in B(f(x), r_n(f(x)))\}$ (line 222) and rely on the identity $\mu(B(f(x), r_n(f(x)))) = M_n$. When $\mu$ is non-uniform, $r_n(x)$ and $r_n(f(x))$ differ systematically, so Lemma 7, Theorem 1, and Theorem 2 all fail for the literal set `twistedRecurrenceSetSource` defined with $r_n(x)$:
  1. **Measure estimate (Lemma 7, lines 243–247)**: With Lebesgue measure `restrictIccVolume`, the doubling map `betaMapI 2`, correlation decay rate `p n = 2 * 2⁻¹ ^ n`, constant twist `f ≡ 0`, and `M ≡ 1 / 4`, we have $\mu(R_{10}^{\mathrm{source}}) \le \frac{3}{16} + \frac{3}{2} p(10)$ while $M_{10} = \frac{1}{4}$, so `3 * p 10 < |μ.real (twistedRecurrenceEventSource T μ M f 10) - M 10|` (`exists_abs_measureReal_twistedRecurrenceEventSource_sub_gt` in [Errata.lean](Papers/arxiv_2301_04736/Errata.lean)).
  2. **Convergence case (Theorem 1, lines 126–128)**: With pushforward measure $\mu = (u \mapsto u^2)_* \lambda$ (`restrictIccVolume.map sqMapI`), conjugate doubling map $T(x) = (\beta_2(\sqrt{x}))^2$, constant twist $f \equiv 0$, and summable $M_n = \frac{1}{4(n+2)^2}$, all hypotheses of Theorem 1 hold (including exponential $L^1$-vs-`BV` decay $p(n) = 2 \cdot 2^{-n}$ and upper Ahlfors $\frac{1}{2}$-regularity), yet $\mu(R^{\mathrm{source}}) \ge \frac{1}{4} > 0$ (`exists_twistedRecurrenceSetSource_measure_ne_zero` in [Errata.lean](Papers/arxiv_2301_04736/Errata.lean)).
  3. **Divergence case (Theorem 2, lines 132–143)**: With pushforward measure $\mu = (u \mapsto \sqrt{u})_* \lambda$ (`restrictIccVolume.map sqrtMapI`), conjugate doubling map $T(x) = \sqrt{\beta_2(x^2)}$, constant twist $f \equiv 0$, and $M_n = \frac{1}{10(n+2)^{2/3}}$ (satisfying the logarithmic-tail divergence condition), all hypotheses of Theorem 2 hold (including upper Ahlfors $1$-regularity), yet $\mu(R^{\mathrm{source}}) \le \frac{1}{16} < 1$ (`exists_twistedRecurrenceSetSource_measure_ne_one` in [Errata.lean](Papers/arxiv_2301_04736/Errata.lean)).
- **Amended formalization**: Using $B(f(x), r_n(f(x)))$ (`twistedRecurrenceEvent` and `twistedRecurrenceSet` in [Defs.lean](Papers/arxiv_2301_04736/Defs.lean)), the measure estimate holds in `abs_measureReal_twistedRecurrenceEvent_sub_le` ([Convergence.lean](Papers/arxiv_2301_04736/Convergence.lean)), and Theorems 1 and 2 hold in `measure_twistedRecurrenceSet_eq_zero` and `measure_twistedRecurrenceSet_eq_one` ([MainTheorems.lean](Papers/arxiv_2301_04736/MainTheorems.lean)).

### 2. Divergence condition in Corollary 3(2)

- **Source location**: `main.tex` (`arXiv:2301.04736v1`), Section 1 (Corollary 3(2), lines 152–155).
- **Note**: Part (2) of Corollary 3 states the divergence hypothesis as $\limsup_N \sum_{n=\lfloor q\log N\rfloor}^N M_n = \infty$ for an unspecified sequence $\{M_n\}_n$ rather than $\sum_{n=\lfloor q\log N\rfloor}^N \psi(n)^\delta$, decoupling the divergence condition from $\psi$. On `(restrictIccVolume, betaMapI 2)` (Ahlfors $1$-regular) with `f = id`, $\psi(n) = (1/4)^{n+1}$, and $M_n = \frac{1}{3(n+2)}$, all stated hypotheses of Corollary 3(2) hold while $\mu(R(\psi, f)) = 0 \neq 1$ (`exists_ahlfors_metricRecurrenceSet_eq_zero_of_divergent_M` in [Errata.lean](Papers/arxiv_2301_04736/Errata.lean)).
- **Amended formalization**: `measure_metricRecurrenceSet_eq_one_of_ahlfors` ([MainTheorems.lean](Papers/arxiv_2301_04736/MainTheorems.lean)) states the logarithmic-tail divergence hypothesis directly in terms of $\psi(n)^\delta$.

### 3. Missing support assumption $f(x) \in \mathrm{supp}(\mu)$ a.e. in Corollary 3(2)

- **Source location**: `main.tex` (`arXiv:2301.04736v1`), Section 1 (Corollary 3(2), lines 148–156).
- **Note**: In the definition of Ahlfors $\delta$-regularity (line 88), the lower bound $\frac{1}{c} r^\delta \le \mu(B(x, r))$ holds for centers $x \in \mathrm{supp}(\mu)$, whereas a general piecewise Lipschitz and piecewise monotone map $f : [0, 1] \to [0, 1]$ can map into $[0, 1] \setminus \mathrm{supp}(\mu)$. On the middle-third Cantor system `(middleThirdCantorMeasure, betaMapI 3)` (Ahlfors $(\log 2 / \log 3)$-regular) with constant twist $f \equiv 1/2$ and $\psi \equiv 1/10$, all hypotheses including $\limsup_N \sum_{n=\lfloor q\log N\rfloor}^N \psi(n)^\delta = \infty$ hold, yet every ball $B(1/2, 1/10)$ lies in $(1/3, 2/3)$ and has Cantor measure $0$, giving $\mu(R(\psi, f)) = 0 \neq 1$ (`exists_ahlfors_divergent_psi_pow_metricRecurrenceSet_eq_zero` in [Errata.lean](Papers/arxiv_2301_04736/Errata.lean)).
- **Amended formalization**: `measure_metricRecurrenceSet_eq_one_of_ahlfors` ([MainTheorems.lean](Papers/arxiv_2301_04736/MainTheorems.lean)) includes `hf_supp : ∀ᵐ x ∂μ, f x ∈ μ.support` (which holds automatically when $\mathrm{supp}(\mu) = [0, 1]$ and for support-preserving twists such as $x \mapsto 1 - x$ on the middle-third Cantor set in `measure_metricRecurrenceSet_cantor_symm_eq_one` in [Examples.lean](Papers/arxiv_2301_04736/Examples.lean)).

### 4. Exterior-limit extension formula in Section 2

- **Source location**: `main.tex` (`arXiv:2301.04736`), Section 2 (lines 179–184).
- **Note**: To extend $f$ from a piece $X_i = (a_i, b_i)$ where $f$ is Lipschitz and monotone to $[0, 1]$, the display on lines 179–184 sets $f_i(x) = \lim_{t \to a_i^-} f(t)$ for $x \le a_i$ and $f_i(x) = \lim_{t \to b_i^+} f(t)$ for $x \ge b_i$. Because $f$ may jump across $a_i$ or $b_i$, these exterior limits need not match the interior limits $\lim_{t \to a_i^+} f(t)$ and $\lim_{t \to b_i^-} f(t)$, so $f_i$ need not be continuous or Lipschitz. For the piecewise constant function $f(x) = \mathbf{1}_{[1/2, 1]}(x)$ and $X_0 = (1/4, 1/2)$, both exterior limits exist ($0$ and $1$), yet the glued map $f_0$ has a jump at $b = 1/2$ and is neither continuous nor Lipschitz (`exists_section2_exterior_limit_extension_not_continuous` in [Errata.lean](Papers/arxiv_2301_04736/Errata.lean)).
- **Amended formalization**: `exists_lipschitz_monotone_extension` ([MainTheorems.lean](Papers/arxiv_2301_04736/MainTheorems.lean)) extends $f|_u$ from any nonempty order-connected set $u \subseteq [0, 1]$ by clamping via $\sup\{f(y) : y \in u, y \le x\}$ and $\inf\{f(y) : y \in u\}$ (and the conjugate construction via $x \mapsto 1 - x$ in the antitone case), preserving both monotonicity/antitonicity and the exact Lipschitz constant $C$.

### 5. Finite-$k$ slice indicator identity in Section 3

- **Source location**: `main.tex` (`arXiv:2301.04736v1`), Section 3 (Lemma 7 proof, lines 273–279).
- **Note**: In the proof of Lemma 7, the approximation $F_{n,k}(x, y) := \min\{1, k\, d((x, y), \partial Y_n)\}$ inside $Y_n$ ($0$ outside) is claimed at lines 273–279 to satisfy $F_{n,k}(x, y_h) = \chi_{\{x : d(f(x), y_h) < r_n(f(x))\}}(x)$ for each finite $k$, and $\|F_{n,k}(\cdot, y_h)\|_{\mathrm{BV}} \le 3$ is deduced from that identity. At finite $k$, however, $F_{n,k}(x, y_h)$ takes intermediate values strictly between $0$ and $1$ whenever $0 < k\, d((x, y_h), \partial Y_n) < 1$: for `(restrictIccVolume, id)`, $m = 1/2$, $k = 1$, and $(x, y) = (1/2, 1/2) \in Y_n$, the indicator equals $1$ while `approxTargetIndicator restrictIccVolume (1 / 2) id 1 (1 / 2, 1 / 2) ≤ 1 / 4 < 1` (`approxTargetIndicator_slice_ne_indicator` in [Errata.lean](Papers/arxiv_2301_04736/Errata.lean)).
- **Amended formalization**: `bvNorm_approxTargetIndicator_slice_le_three` ([Convergence.lean](Papers/arxiv_2301_04736/Convergence.lean)) establishes $\|F_{n,k}(\cdot, y_0)\|_{\mathrm{BV}} \le 3$ directly for every finite $k$ by proving that $x \mapsto F_{n,k}(x, y_0)$ is unimodal on $[0, 1]$ with values in $[0, 1]$ whenever $f$ is continuous and monotone or antitone (`bvNorm_le_three_of_unimodal` in [Defs.lean](Papers/arxiv_2301_04736/Defs.lean)), without relying on $F_{n,k}(\cdot, y_h)$ being $\{0, 1\}$-valued.

## Source & Attribution

- **Title**: *Twisted recurrence for dynamical systems with exponential decay of correlations*
- **Author(s)**: Jiajie Zheng
- **Copyright**: Copyright © 2023 Jiajie Zheng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.04736 (`arXiv:2301.04736v1`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, main convergence and divergence theorems, Ahlfors-regular corollaries, concrete symbolic/interval dynamical system witnesses, and formalization notes counterexamples are formalized on `I := Set.Icc (0 : ℝ) 1` **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axiom pillars.

Where the literal TeX source contains a mathematical gap or typographical mismatch (such as writing $r_n(x)$ in place of $r_n(f(x))$ in the definition of $R(\{M_n\}_n, f)$, writing $\sum M_n$ and omitting $f(x) \in \mathrm{supp}(\mu)$ a.e. in Corollary 3(2), using exterior limits in the Section 2 extension formula, or claiming $F_{n,k}(\cdot, y_h)$ is $\{0,1\}$-valued at finite $k$ in Section 3), the main theorems formalize the faithful amended statements corresponding to the paper's actual proofs, while `Papers.arxiv_2301_04736.Errata` proves compiling counterexamples showing each discrepancy. See `## Formalization Notes` for complete details.

## Module Structure and Source Mapping

| Module | Source Section(s) | Key Formalized Results |
|:--- |:--- |:--- |
| [Papers/arxiv_2301_04736/](Papers/arxiv_2301_04736/) | All | Top-level umbrella re-exporting all submodules |
| [Defs.lean](Papers/arxiv_2301_04736/Defs.lean) | Section 1 (Definition 1, upper Ahlfors regularity, Remark 1), Section 3 (Lemma 5) | `bvNorm`, `HasL1BVCorrelationDecay`, `measureReal_preimage_iterate_inter_le_of_hasL1BVCorrelationDecay`, `IsUpperAhlforsRegular`, `IsAhlforsRegular`, `HasBallRadiusProperty`, `targetRadius`, `lipschitzWith_targetRadius`, `metricRecurrenceSet`, `twistedRecurrenceSet`, `twistedRecurrenceSetSource`, `IsPiecewiseLipschitz`, `IsPiecewiseMonotone` |
| [Convergence.lean](Papers/arxiv_2301_04736/Convergence.lean) | Section 3 (Lemma 6, Lemma 7, Lemma 4 convergence part) | `targetOpenRegion`, `isOpen_targetOpenRegion`, `approxTargetIndicator`, `lipschitzWith_approxTargetIndicator`, `tendsto_approxTargetIndicator`, `bvNorm_approxTargetIndicator_slice_le_three`, `abs_measureReal_twistedRecurrenceEvent_sub_le`, `measure_twistedRecurrenceSet_eq_zero_of_lipschitz_monotone` |
| [Divergence.lean](Papers/arxiv_2301_04736/Divergence.lean) | Section 4 (Lemma 8, Lemma 9 / Chung–Erdős inequality, Lemma 4 divergence part) | `exists_measureReal_twistedRecurrenceEvent_inter_le`, `chungErdos_union_le`, `measure_twistedRecurrenceSet_eq_one_of_lipschitz_monotone` |
| [MainTheorems.lean](Papers/arxiv_2301_04736/MainTheorems.lean) | Section 1 (Theorem 1, Theorem 2, Corollary 3, Remark 2), Section 2 (Lemma 4) | `exists_lipschitz_monotone_extension`, `lemma1_monotone_lipschitz`, `measure_twistedRecurrenceSet_eq_zero`, `measure_twistedRecurrenceSet_eq_one`, `measure_metricRecurrenceSet_eq_zero_of_ahlfors`, `measure_metricRecurrenceSet_eq_one_of_ahlfors`, `exists_irrational_rotation_metricRecurrenceSet_eq_one` |
| [SymbolicModels.lean](Papers/arxiv_2301_04736/SymbolicModels.lean) | Concrete models (Section 1 background) | `betaMapI`, `restrictIccVolume`, `measurePreserving_betaMapI_restrictIccVolume`, `hasL1BVCorrelationDecay_restrictIccVolume_betaMapI`, `digitMapGen`, `symbolicMeasure`, `measurePreserving_betaMapI_symbolicMeasure`, `hasL1BVCorrelationDecay_symbolicMeasure` |
| [BernoulliMap.lean](Papers/arxiv_2301_04736/BernoulliMap.lean) | Concrete models (Cantor & biased Bernoulli) | `dyadicBernoulliMeasure`, `isUpperAhlforsRegular_dyadicBernoulliMeasure`, `middleThirdCantorMeasure`, `isAhlforsRegular_middleThirdCantorMeasure` |
| [Examples.lean](Papers/arxiv_2301_04736/Examples.lean) | Non-vacuity witnesses for Theorem 1, Theorem 2, Corollary 3 | Non-monotone piecewise-regular `tentTwist`; zero-one law witnesses on Lebesgue `(restrictIccVolume, betaMapI 2)`, biased Bernoulli `(dyadicBernoulliMeasure (1 / 3), betaMapI 2)`, and Cantor `(middleThirdCantorMeasure, betaMapI 3)` with `unitInterval.symm` |
| [Errata.lean](Papers/arxiv_2301_04736/Errata.lean) | Section 1–4 statement & proof discrepancies | Seven compiling counterexamples on `[0, 1]` corresponding to `## Formalization Notes` |
