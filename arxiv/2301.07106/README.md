# Formalization of `arXiv:2301.07106`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Tristram de Piro, *"Non Oscillatory Functions and A Fourier Inversion Theorem for Some Functions of Very Moderate Decrease"*, under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), isolated inside `namespace Papers.arxiv_2301_07106`.

## Formalization Notes

### Statement Discrepancies and Repairs (`arXiv:2301.07106`)

This section records statement discrepancies encountered while formalizing Tristram de Piro, *"Non Oscillatory Functions and A Fourier Inversion Theorem for Some Functions of Very Moderate Decrease"* (`main.tex`, `arXiv:2301.07106v1`, dated 2023-01-17). Each entry cites the compiled source label and line range, summarizes the discrepancy, names the compiling Lean 4 counterexample on genuine mathematical carriers satisfying every stated hypothesis, and describes the repaired formalization.

1. **Definition 0.3, item `(iv)` (`main.tex`, lines 221--222)**
   - **Note**: The left-tail integral in item `(iv)` is written as $\int_{-m - 1/m}^{m} |f_m(x)|\,dx \le D/m$ (upper limit $m$ instead of $-m$), and the right-tail integral $\int_{m}^{m + 1/m} |f_m(x)|\,dx \le D/m$ reuses $D$ instead of $E$ despite introducing $\{D, E\} \subset \mathbb{R}_{>0}$ and writing $(D + E)/m$ in the proof of Lemma 0.4 (line 249).
   - **Counterexample**: Under the literal predicate `IsApproxSeqLiteral`, for $f(x) = (1 + x^2)^{-1}$ (which is $C^3(\mathbb{R})$, of very moderate decrease, and has bounded derivatives up to order $3$), any function agreeing with $f$ on $[-m, m]$ satisfies $\int_{-m-1/m}^{m} |f_m(x)|\,dx \ge \int_0^1 (1 + x^2)^{-1}\,dx \ge 1/2$, contradicting the $D / m$ bound for $m > 2D$. Formally verified in `erratum_approx_literal_empty` (`Papers.arxiv_2301_07106.ErrataHermiteWitnesses`).
   - **Formalization**: `IsApproxSeq` (`Defs.lean`) uses the intended upper limit `-m` on the first strip and separate positive constants `D, E > 0` for the left and right transition strips.

2. **Lemma 0.5 (`main.tex`, lines 265--279)**
   - **Note**: For general boundary data $(a_0, a_1, a_2)$ and $m > 0$, a polynomial $h$ matching $(a_0, a_1, a_2)$ at $m$ and $(0, 0, 0)$ at $m + 1/m$ need not have sign-definite third derivative $h'''$ on $[m, m + 1/m]$, nor satisfy $\int_{m}^{m + 1/m} |h'''(x)|\,dx = |a_2|$. Specifically, when $(a_0, a_1, a_2) = (1, 0, 0)$, integrating by parts against $\frac{1}{2}(m + 1/m - x)^2$ gives $\int_m^{m + 1/m} \frac{1}{2}(m + 1/m - x)^2 h'''(x)\,dx = -1$ whereas $\int_m^{m + 1/m} h'''(x)\,dx = 0$, forcing $2m^2 \le \int_m^{m + 1/m} |h'''(x)|\,dx$ and forcing $h'''$ to take both positive and negative values on $[m, m + 1/m]$.
   - **Counterexamples**: Verified generally for every polynomial matching `(1, 0, 0)` at `m` and `(0, 0, 0)` at `m + 1/m` in `erratum_polynomial2_obstructed`, and jointly instantiated on `hermiteQuinticPoly m 1 0 0` (`m ≥ 1`) in `erratum_polynomial2_quintic_witness` (`Papers.arxiv_2301_07106.ErrataHermiteWitnesses`).
   - **Formalization**: `hermiteQuinticPoly` and `polynomial2` (`HermiteQuintic.lean`) prove the degree `≤ 5` matching conditions, the uniform `L^∞` bound $10|a_0| + 4|a_1| + \frac{1}{2}|a_2|$ for $m \ge 1$, and the exact `L¹` third-derivative bound $\int_m^{m + 1/m} |h'''(x)|\,dx \le 780 m^2 |a_0| + 408 m |a_1| + 75 |a_2|$.

3. **Lemma 0.6 (`main.tex`, lines 374--388)**
   - **Note**: Under $(a_0, a_1, a_2, a_3) = (1, 0, 0, 1)$, the same integration-by-parts obstruction holds for any $h \in C^3(\mathbb{R})$ matching $(1, 0, 0)$ at $m$ and $(0, 0, 0)$ at $m + 1/m$: $2m^2 \le \int_m^{m + 1/m} |h'''(x)|\,dx \neq |a_2| = 0$, and $h'''$ cannot remain nonnegative or nonpositive on $[m, m + 1/m]$.
   - **Counterexamples**: Verified generally for any $h \in C^3(\mathbb{R})$ in `erratum_differentialequation_obstructed`, and jointly instantiated on the globally `C³` septic transition function `hermiteSeptic m 1 0 0 1` (`m ≥ 1`) in `erratum_differentialequation_septic_witness` (`Papers.arxiv_2301_07106.ErrataHermiteWitnesses`).
   - **Formalization**: `hermiteSeptic` and `differentialequation` (`HermiteSeptic.lean`) provide the globally `C³` transition function matching `(a₀, a₁, a₂, a₃)` at `m`, vanishing on `[m + 1/m, ∞)`, bounded uniformly by $35|a_0| + 15|a_1| + \frac{5}{2}|a_2| + \frac{1}{6}|a_3|$ on $[m, m + 1]$, and satisfying $\int_m^{m + 1/m} |h'''(x)|\,dx \le 18480 m^2 |a_0| + 9600 m |a_1| + 2040 |a_2| + 192 |a_3| / m$.

4. **Lemma 0.7 (`main.tex`, lines 645--649)**
   - **Note**: Assuming only $f \in C^3(\mathbb{R})$ with $f, f', f'', f'''$ bounded (the hypotheses of Definition 0.3), the $O(m / |k|^3)$ decay estimate $|\mathcal{F}(f_m)(k)| \le C m / |k|^3$ does not hold uniformly for sufficiently large $m$ and $|k| > 1$. When $f \equiv 1$, any approximating sequence satisfies $|\mathcal{F}(f_m)(k) - \mathcal{F}_m(1)(k)| \le K / m$, while choosing $m = n^4$ and $k = (2\pi n^7 + \pi/2)/n^4 \asymp n^3$ yields $|\mathcal{F}_m(1)(k)| = 2 c_0 / k$, producing $2 c_0 \le (10 K + C)/n$ for all sufficiently large $n$.
   - **Counterexample**: `erratum_approx1_counterexample` (`Papers.arxiv_2301_07106.ErrataHermiteWitnesses`).
   - **Formalization**: Assuming `IsVeryModerateDecrease f` (which guarantees $m^2 |f(\pm m)| \le C_0 m$ in the `L¹` transition-strip estimate for `hermiteSeptic'''`) yields `O(m / |k|³)` Fourier decay for all `m ≥ 1` and `k ≠ 0` (`approx1` in `Approximation.lean`).

5. **Lemma 0.15, Part 2 (`main.tex`, lines 877--882)**
   - **Note**: In Part 2, assuming $f \in C^1(\mathbb{R})$ of very moderate decrease with $df/dx$ oscillatory and of *very moderate* decrease ($|df/dx| \le C / |x|$ for $|x| > 1$) is insufficient to deduce $df/dx \in L^1(\mathbb{R})$ (as assumed in the proof at line 923) or convergence of the improper Fourier integral at $k = 2$. Defining $g(t) = (|\lfloor t / \pi \rfloor| + 1)^{-1} \sin(2t)$ and $f(x) = \int_0^x g(t)\,dt$ yields $f \in C^1(\mathbb{R})$ of very moderate decrease (`|f(x)| ≤ π / (|x| / π + 1)`) with $f' = g$ oscillatory (monotone on each quarter-period $(i\pi/4, (i+1)\pi/4)$) and of very moderate decrease, yet $g \notin L^1(\mathbb{R})$ and $\operatorname{Re} \mathcal{F}_{N\pi}(f)(2) \le -\frac{c_0 \pi}{4} \sum_{k=0}^{N-1} \frac{1}{k+1} \to -\infty$.
   - **Counterexample**: `erratum_riemannlebesgue5new_part2_counterexample` (`Papers.arxiv_2301_07106.ErrataOscillatoryWitness`).
   - **Formalization**: Strengthening the decay hypothesis on `deriv f` to `IsModerateDecrease (deriv f)` restores `deriv f ∈ L¹(ℝ)`, improper Fourier convergence for every `k ≠ 0`, `O(1 / |k|²)` decay, and `improperFourier f ∈ L¹(ℝ; ℂ)` (`riemannlebesgue5new_part2` in `GeneralizedDecay.lean`).

*(Additional notes: In Lemma 0.12 Part 4, the non-constancy hypothesis $f|_{|x| > a} \neq c$ is superfluous and `analyticOn_abs_gt_deriv_analyticAtInfinity_isEventuallyMonotone` omits it. In Lemma 0.16, working with the canonical $L^2(\mathbb{R}; \mathbb{C})$ Plancherel Fourier representative `l2Fourier f hf` introduced in Lemma 0.13 / Remark 0.14 establishes `l2Fourier f hf ∈ L¹(ℝ; ℂ)` and everywhere inversion under just `Differentiable ℝ f`, `IsVeryModerateDecrease f`, and `IsVeryModerateDecrease (deriv f)` without needing `f ∈ C³`, decay or boundedness of higher derivatives, or oscillation of `deriv f`.)*

## Source & Attribution

- **Title**: *Non Oscillatory Functions and A Fourier Inversion Theorem for Some Functions of Very Moderate Decrease*
- **Author(s)**: Tristram de Piro
- **Copyright**: Copyright © 2023 Tristram de Piro (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.07106 (`arXiv:2301.07106v1`, dated 2023-01-17); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification Status

All compiled definitions, lemmas, and corollaries in `main.tex` (`arXiv:2301.07106v1`) are formalized and machine-checked under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, building on canonical Fourier analysis infrastructure (`MeasureTheory.bochnerFourier`, `MeasureTheory.bochnerFourierInv`, `MeasureTheory.Lp.bochnerPlancherelEquiv`) from `PaperLib.Analysis.Fourier.BochnerPlancherel` and monotone oscillatory integral bounds from `PaperLib.Analysis.Fourier.OscillatoryMonotone`:

- **Core predicates & improper Fourier transform (`Defs.lean`)**: `IsVeryModerateDecrease`, `IsModerateDecrease`, `IsPiecewiseMonotoneOn`, `IsNonOscillatory`, `IsOscillatory` (Definition 0.1); `symmTruncFourier`, `HasImproperFourierAt`, `improperFourier`; repaired and literal approximating sequences `IsApproxSeq` / `IsApproxSeqLiteral` (Definition 0.3); `IsAnalyticAtInfinity` and `IsEventuallyMonotone` (Definition 0.10).
- **Oscillatory bounds & Riemann--Lebesgue decay (`OscillatoryBounds.lean`, `RiemannLebesgue.lean`)**: second-mean-value-style oscillatory integral bounds for monotone weights (`norm_integral_mul_exp_neg_mul_I_le_*`), convergence of `improperFourier` for eventually monotone functions of very moderate decrease, uniform tail bounds, improper integration by parts (`improperFourier_deriv_eq`), and boundedness + `O(1 / |k|²)` decay (`riemannlebesgue5` for Lemma 0.2).
- **Uniform convergence & continuity (`Sequences.lean`)**: uniform `O(1 / m)` approximation of `symmTruncFourier f m` (`bochnerFourier_sub_symmTruncFourier_norm_le`), uniform convergence on `{k | k₀ ≤ |k|}` for `k₀ > 0`, pointwise convergence on `ℝ \ {0}`, and continuity of `improperFourier f` on `ℝ \ {0}` (`tendstoUniformlyOn_bochnerFourier_of_isApproxSeq`, `continuousOn_improperFourier_ne_zero`, `sequences` for Lemma 0.4).
- **Hermite transitions & approximating sequences (`HermiteQuintic.lean`, `HermiteSeptic.lean`, `Approximation.lean`)**: `C³` piecewise gluing (`contDiff_three_ite_le`), repaired quintic and septic Hermite transition constructions (`hermiteQuinticPoly`, `polynomial2` for Lemma 0.5; `hermiteSeptic`, `differentialequation` for Lemma 0.6), explicit compactly supported `C³` approximating sequences `approxSeq f`, and `O(m / |k|³)` Bochner--Fourier decay under `IsVeryModerateDecrease f` (`approxSeq_isApproxSeq`, `approx1` for Lemma 0.7).
- **Everywhere Fourier inversion (`Inversion.lean`, `InversionWitness.lean`)**: `L²` Plancherel + decay inversion bridge (`inversion_of_ae_l2_of_decay`), everywhere Fourier inversion (`inversion` for Lemma 0.8), and the explicit non-`L¹` intended-domain witness `x ↦ x / (1 + x²)` (`inversion_witness_rational`).
- **Analytic-at-infinity criteria (`AnalyticAtInfinity.lean`)**: all four parts of Lemma 0.12 (`analytic_analyticAtInfinity_finite_zeroes`, `analytic_deriv_analyticAtInfinity_isNonOscillatory`, `analyticOn_abs_gt_analyticAtInfinity_finite_zeroes`, `analyticOn_abs_gt_deriv_analyticAtInfinity_isEventuallyMonotone`, `finitely`), strictly generalizing Part 4 by omitting the redundant non-constancy hypothesis on `{x | a < |x|}`.
- **$L^2$ Plancherel limit, generalized decay & improved inversion (`L2Fourier.lean`, `GeneralizedDecay.lean`, `Improvement.lean`)**: the canonical $L^2(\mathbb{R}; \mathbb{C})$ representative `l2Fourier` (Lemma 0.13 / Remark 0.14), dyadic-rate a.e. subsequence convergence (`limit`), generalized Riemann--Lebesgue decay (`riemannlebesgue5new_part1` and repaired `riemannlebesgue5new_part2` for Lemma 0.15), the strictly generalized $H^1(\mathbb{R})$ Fourier inversion theorem (`improvement` for Lemma 0.16, proved on `l2Fourier f hf` under just `Differentiable ℝ f`, `IsVeryModerateDecrease f`, and `IsVeryModerateDecrease (deriv f)` without higher-derivative or oscillation hypotheses), `improperFourier` inversion corollaries (`improvement_part1_improper`, `improvement_part2_improper`), and the non-`L¹` witness `improvement_witness_rational`.
- **Statement discrepancies & counterexamples (`ErrataHermiteWitnesses.lean`, `ErrataOscillatoryWitness.lean`, `## Formalization Notes`)**: five statement discrepancies in the source preprint are documented in [Formalization Notes](#formalization-notes), each accompanied by a compiling Lean 4 counterexample on genuine canonical objects and a repaired formalization.

## Module Overview

| Module | Source correspondence | Role |
|:--- |:--- |:--- |
| `Defs.lean` | Definition 0.1, Definition 0.3, Definition 0.10 | Core predicates, `symmTruncFourier`, `improperFourier`, approximating sequence definitions |
| `OscillatoryBounds.lean` | Supporting estimates | Monotone-weight oscillatory integral bounds against `e^{-iyk}` |
| `RiemannLebesgue.lean` | Lemma 0.2 | Improper Fourier convergence, uniform tail bounds, IBP, `O(1 / |k|²)` decay |
| `Sequences.lean` | Lemma 0.4 | Uniform convergence of approximating sequences on `{k | k₀ ≤ |k|}` and continuity on `ℝ \ {0}` |
| `HermiteQuintic.lean` | Lemma 0.5 | `C³` gluing and repaired quintic transition polynomial |
| `HermiteSeptic.lean` | Lemma 0.6 | Repaired globally `C³` septic transition function |
| `Approximation.lean` | Lemma 0.7 | Explicit `C³` compactly supported `approxSeq` and repaired `O(m / |k|³)` decay |
| `Inversion.lean` | Lemma 0.8 | Plancherel + decay bridge and everywhere Fourier inversion |
| `InversionWitness.lean` | Witness for Lemma 0.8 | Non-`L¹` rational witness `x / (1 + x²)` |
| `ErrataHermiteWitnesses.lean` | Definition 0.3, Lemma 0.5, Lemma 0.6, Lemma 0.7 | Compiling counterexamples on `(1+x²)⁻¹`, Hermite matching, and `f = 1` |
| `ErrataOscillatoryWitness.lean` | Lemma 0.15, Part 2 | Compiling counterexample `oscSaw` with `deriv f ∉ L¹(ℝ)` and divergent improper Fourier integral |
| `AnalyticAtInfinity.lean` | Lemma 0.12 | Zero-finiteness, non-oscillation, and generalized eventual monotonicity criteria |
| `L2Fourier.lean` | Lemma 0.13, Remark 0.14 | Canonical `L²` Plancherel transform `l2Fourier` and dyadic-rate a.e. subsequence convergence |
| `GeneralizedDecay.lean` | Lemma 0.15 | `C²` decay and repaired oscillatory-derivative `O(1 / |k|²)` decay |
| `Improvement.lean` | Lemma 0.16 | Generalized `H¹(ℝ)` everywhere Fourier inversion, `improperFourier` corollaries, and rational witness |
| `Papers/arxiv_2301_07106/` | Full paper | Top-level umbrella export |
