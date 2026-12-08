# Formalization of *Mapping properties of certain integral operators* (`arXiv:2305.08214v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

See `## Formalization Notes` for a detailed note on Section 3.2, Theorem 3 (`main.tex` lines 248 and 287), where the denominator in the first threshold branch is printed as $2s_1/p_2$ rather than $2s_1/p_1$, together with formal counterexamples in the $p_1 < p_2$ regime and the amended theorem.

This file records a single exponent-subscript discrepancy encountered while formalizing Victor
Polunin, Vladimir Vasilyev, and Nelly Erygina, *Mapping properties of certain integral operators*
(`arXiv:2305.08214v1`).

### 1. Section 3.2, Theorem 3 (`main.tex`, lines 248 and 287): First Threshold Term $1/q_1 - 2s_1/p_1$ vs. $1/q_1 - 2s_1/p_2$

* **Source location**: `arXiv:2305.08214v1` (`main.tex`),
  Section 3.2, Theorem 3 (line 248) and the equivalence in its proof at line 287 (see also the
  typographical subscript $p - 1$ for $p_1$ in $(1 + |y|)^{-2s_1/(p-1)}$ at line 279).
* **Printed statement**: Theorem 3 states that if $|K(x, y)| \sim (1 + |x| + |y|)^{-\varkappa}$,
  $1 < p_1, p_2 < \infty$, $1/p_1 + 1/q_1 = 1$, $s_1 < 0$, and
  $$\varkappa > \max\!\left\{\frac{1}{q_1} - \frac{2s_1}{p_2},\;
    \frac{1}{p_2} + \frac{1}{q_1} + \frac{2s_2}{p_2} - \frac{2s_1}{p_1}\right\},$$
  then $(Kf)(x) = \int_{-\infty}^{+\infty} K(x, y) f(y)\,dy$ defines a bounded linear operator
  $K \colon H^{p_1, s_1}(\mathbb{R}) \to H^{p_2, s_2}(\mathbb{R})$ with respect to the norm
  $\|f\|_{p, s} = \left(\int_{\mathbb{R}} |f(x)|^p (1 + |x|)^{2s}\,dx\right)^{1/p}$.
* **Mathematical explanation**: In the proof of Theorem 3 (lines 275–287), Hölder's inequality in
  $y$ introduces the factor $(1 + |y|)^{2s_1/p_1}$ so that
  $\|(1 + |\cdot|)^{2s_1/p_1} f\|_{L^{p_1}(\mathbb{R})} = \|f\|_{p_1, s_1}$, leaving the inner
  integral $\int_0^{+\infty} (1 + |x| + |y|)^{-q_1(2s_1/p_1 + \varkappa)}\,dy$. Convergence of this
  integral requires $-q_1(2s_1/p_1 + \varkappa) < -1$, which for $q_1 > 0$ is equivalent to
  $$\varkappa > \frac{1}{q_1} - \frac{2s_1}{p_1}.$$
  At line 287, the right-hand side of this equivalence is transcribed with denominator $p_2$
  ($\varkappa > 1/q_1 - 2s_1/p_2$) rather than $p_1$, and that expression appears in the hypothesis
  of Theorem 3 at line 248.
  * When $p_2 \le p_1$ (and $s_1 < 0$), one has $-2s_1/p_1 \le -2s_1/p_2$, so the printed hypothesis
    implies the amended condition (`Papers.arxiv_2305_08214.secondPowerKernelCLMOfLe`).
  * On the diagonal $p_1 = p_2 = p$ in Corollary 3 (lines 298–304), $2s/p_2 = 2s/p_1 = 2s/p$, so
    Corollary 3 holds verbatim as stated (`Papers.arxiv_2305_08214.secondPowerKernelEndCLM`).
  * When $p_1 < p_2$, however, $1/q_1 - 2s_1/p_2 < 1/q_1 - 2s_1/p_1$, and for $\varkappa$ between
    these two values (with $s_2$ chosen negative enough that the outer-integral bound is also below
    $\varkappa$) the inner integral fails to converge and the operator is unbounded even on
    compactly supported functions.
* **Lean counterexamples (`Papers/arxiv_2305_08214/SecondVariantCounterexample.lean`)**:
  Take $(p_1, q_1, p_2, s_1, s_2, \varkappa) = (2, 2, 4, -2, -10, 2)$ and the canonical positive
  kernel $K(x, y) = (1 + |x| + |y|)^{-2}$ (`Papers.arxiv_2305_08214.modelPowerKernel ℝ 2`).
  1. `Papers.arxiv_2305_08214.unedited_secondPowerKernel_hypotheses_witness` verifies all standing
     and printed hypotheses of Theorem 3 simultaneously: $1 < 2$, $1 < 4$, $1/2 + 1/2 = 1$,
     $-2 < 0$, $\max\{1/2 - 2(-2)/4,\; 1/4 + 1/2 + 2(-10)/4 - 2(-2)/2\} = \max\{3/2, -9/4\} =
     3/2 < 2$, and `IsPowerEquivKernel (modelPowerKernel ℝ 2) 2` ($c_1 = c_2 = 1$).
  2. **Pointwise integral divergence**:
     `Papers.arxiv_2305_08214.memLp_one_add_abs_second_two_neg_two` proves that $f(y) = 1 + |y|$
     belongs to $H^{2, -2}(\mathbb{R})$ ($\int_{\mathbb{R}} (1 + |y|)^2 (1 + |y|)^{-4}\,dy = 2 <
     \infty$), while `Papers.arxiv_2305_08214.not_integrable_modelPowerKernel_two_mul_one_add_abs`
     proves that for every $x \in \mathbb{R}$, $y \mapsto K(x, y) f(y) = (1 + |x| + |y|)^{-2}(1 +
     |y|)$ is not Lebesgue integrable on $\mathbb{R}$.
  3. **Unboundedness on compactly supported integrable functions and direct disproof**: for the
     compactly supported truncations $f_n(y) = (1 + |y|)\mathbf{1}_{[0, n]}(y)$
     (`Papers.arxiv_2305_08214.secondCounterexampleSeq`), every fiber $y \mapsto K(x, y) f_n(y)$
     is Lebesgue integrable on $\mathbb{R}$, $\|f_n\|_{2, -2} \le \sqrt{2}$ uniformly in $n$, and
     $Kf_n \in H^{4, -10}(\mathbb{R})$, yet
     `Papers.arxiv_2305_08214.not_exists_norm_bound_secondCounterexampleSeq`,
     `Papers.arxiv_2305_08214.not_exists_clm_agreeing_on_secondCounterexampleSeq`, and
     `Papers.arxiv_2305_08214.not_unedited_secondPowerKernel_bounded` prove under standard Lean
     axioms that $\|Kf_n\|_{4,-10}$ is unbounded relative to $\|f_n\|_{2,-2}$, that no continuous
     linear operator $T \colon H^{2, -2}(\mathbb{R}) \to H^{4, -10}(\mathbb{R})$ agrees almost
     everywhere with $x \mapsto \int_{\mathbb{R}} K(x, y) f_n(y)\,dy$ for all $n \in \mathbb{N}$,
     and that the unedited universally quantified Theorem 3 statement is false.
* **Amended statement (`Papers/arxiv_2305_08214/SecondVariant.lean`)**: Replacing $2s_1/p_2$ with
  $2s_1/p_1$ yields the sharp condition
  $$\varkappa > \max\!\left\{\frac{1}{q_1} - \frac{2s_1}{p_1},\;
    \frac{1}{p_2} + \frac{1}{q_1} + \frac{2s_2}{p_2} - \frac{2s_1}{p_1}\right\},$$
  proved in `Papers.arxiv_2305_08214.secondPowerKernelCLM` (with function-level weighted integral
  estimate `Papers.arxiv_2305_08214.exists_secondPowerKernel_integral_rpow_le`).

## Source & Attribution

- **Title**: *Mapping properties of certain integral operators*
- **Author(s)**: Victor Polunin, Vladimir Vasilyev, Nelly Erygina
- **Source**: https://arxiv.org/abs/2305.08214 (`arXiv:2305.08214v1`, submitted 2023-05-14)
- **Copyright**: Copyright © 2023 Victor Polunin, Vladimir Vasilyev, Nelly Erygina (retained under CC BY 4.0).
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The source work is provided without warranties of any kind, as set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2305_08214/`, `Papers/arxiv_2305_08214/`, and `README.md` constitute an AI-generated formalization adapted from the source preprint; mathematical definitions, statements, and proofs have been translated and formalized in Lean 4 (including a repaired exponent denominator in Section 3.2, Theorem 3 documented in `## Formalization Notes`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all mathematical definitions, theorems, and corollaries in Sections 2 and 3 of `arXiv:2305.08214v1` over scalar fields $\mathbb{K} \in \{\mathbb{R}, \mathbb{C}\}$ (`[RCLike 𝕜]`). All paper declarations live inside `namespace Papers.arxiv_2305_08214`. Section 1 of `arXiv:2305.08214v1` provides background motivation from pseudo-differential boundary value problems in a plane quadrant and contains no formal theorem statements.

The paper's three families of power-weighted function spaces on $\mathbb{R}$ are modeled directly as `MeasureTheory.Lp` Banach and Hilbert spaces over the weighted Lebesgue measure `powerWeightMeasure r = volume.withDensity (fun x ↦ ENNReal.ofReal ((1 + |x|) ^ r))`, and the linear integral operator
$$(Kf)(x) = \int_{-\infty}^{+\infty} K(x, y) f(y)\,dy$$
is realized as a continuous linear map (`→L[𝕜]`) acting almost everywhere as the Bochner integral against Lebesgue measure on $\mathbb{R}$, supported by general off-diagonal $(p_1, q_1, p_2)$ mixed-norm Hille–Tamarkin operator theory in `PaperLib.Analysis.IntegralOperator.MixedHilleTamarkin`.

## Section-to-Module Mapping

All declarations below are in `namespace Papers.arxiv_2305_08214`.

| Paper Section (`arXiv:2305.08214v1`) | Lean Module | Main Formalized Results |
|:--- |:--- |:--- |
| Sections 2, 3.1, 3.2 (weighted spaces $H^s(\mathbb{R})$, $H^{s,p}(\mathbb{R})$, $H^{p,s}(\mathbb{R})$, $p = 2$ identifications, kernel condition `(1)`) | `Papers/arxiv_2305_08214/Defs.lean` | `powerWeightMeasure`, `powerWeightLpIsometry`, `powerWeightL2Isometry`, `WeightedSobolevH`, `WeightedSobolevFirst`, `WeightedSobolevSecond`, `weightedSobolevFirstTwoIso`, `weightedSobolevSecondTwoIso`, `weightedSobolevSecondEquivFirst`, `IsPowerBoundedKernel`, `IsPowerEquivKernel`, `modelPowerKernel` |
| Section 2 (Theorem 1 & Corollary 1: boundedness on $H^s(\mathbb{R})$) | `Papers/arxiv_2305_08214/HilbertSpace.lean` | `ae_integrable_hilbertPowerKernel_mul`, `hilbertPowerKernelCLM`, `coeFn_hilbertPowerKernelCLM`, `hilbertPowerKernelCLMOfEquiv`, `exists_hilbertPowerKernel_norm_sq_le`, `hilbertPowerKernelEndCLM`, plus non-vacuity and $s_1 < 0$ sharpness witnesses |
| Section 3.1 (Theorem 2 & Corollary 2: first variant $H^{s,p}(\mathbb{R})$) | `Papers/arxiv_2305_08214/FirstVariant.lean` | `ae_integrable_firstPowerKernel_mul`, `firstPowerKernelCLM`, `coeFn_firstPowerKernelCLM`, `firstPowerKernelCLMOfEquiv`, `exists_firstPowerKernel_integral_rpow_le`, `firstPowerKernelEndCLM`, plus off-diagonal ($p_2 < p_1$) and diagonal non-vacuity witnesses |
| Section 3.2 (Theorem 3 & Corollary 3: second variant $H^{p,s}(\mathbb{R})$) | `Papers/arxiv_2305_08214/SecondVariant.lean` | `ae_integrable_secondPowerKernel_mul`, `secondPowerKernelCLM` (repaired $2s_1/p_1$ threshold), `secondPowerKernelCLMOfLe` (printed threshold when $p_2 \le p_1$), `exists_secondPowerKernel_integral_rpow_le`, `secondPowerKernelEndCLM`, and non-vacuity witnesses |
| Section 3.2 (Theorem 3 unedited $2s_1/p_2$ counterexamples) | `Papers/arxiv_2305_08214/SecondVariantCounterexample.lean` | `unedited_secondPowerKernel_hypotheses_witness`, `not_integrable_modelPowerKernel_two_mul_one_add_abs`, `secondCounterexampleSeq`, `not_exists_norm_bound_secondCounterexampleSeq`, `not_exists_clm_agreeing_on_secondCounterexampleSeq`, `not_unedited_secondPowerKernel_bounded` |
| Paper umbrella | `Papers/arxiv_2305_08214/` | Re-exports all paper modules |
