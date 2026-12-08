# A New Family of Fractional Counting Probability Distributions

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nick Laskin, *A New Family of Fractional Counting Probability Distributions* (`arXiv:2301.07100v2`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record the statement discrepancies and typographical slips identified in `main.tex` (Nick Laskin, *A New Family of Fractional Counting Probability Distributions*, `arXiv:2301.07100v2`), together with compiling Lean 4 counterexamples and the amended statements formalized in `Papers/arxiv_2301_07100/`.

---

### 1. Missing $\Gamma(\nu)$ prefactor in the interarrival density Eq. (48) (Section 5)

1. **Source location**: `main.tex` (`arXiv:2301.07100v2`), Section 5, Eq. (48).
2. **Discrepancy explanation**: Eqs. (46) and (47) define the interarrival density as $\psi_{\mu,\nu}^{\gamma,\sigma}(\tau) = -\frac{d}{d\tau} P_{\mu,\nu}^{\gamma,\sigma}(\tau)$ with survival function $P_{\mu,\nu}^{\gamma,\sigma}(\tau) = \Gamma(\nu) E_{\mu,\nu}^\gamma(-\lambda_\sigma \tau^\sigma)$. Using Eq. (18) ($\frac{d}{dz} E_{\mu,\nu}^\gamma(z) = \gamma E_{\mu,\nu+\mu}^{\gamma+1}(z)$), differentiation yields
   $$\psi_{\mu,\nu}^{\gamma,\sigma}(\tau) = \Gamma(\nu)\,\gamma\,\sigma\,\lambda_\sigma\,\tau^{\sigma - 1} E_{\mu,\nu+\mu}^{\gamma+1}(-\lambda_\sigma \tau^\sigma).$$
   The printed right-hand side of Eq. (48) omits the factor $\Gamma(\nu)$, leaving $\int_0^\infty \psi_{\mu,\nu}^{\gamma,\sigma}(\tau)\,d\tau = \Gamma(\nu)^{-1} \neq 1$ whenever $\Gamma(\nu) \neq 1$ (e.g., at the valid parameters $\mu = 1/2$, $\nu = 3$, $\gamma = 2$, $\sigma = 1$, $\lambda_1 = 1$, where $\Gamma(3) = 2$ and the unscaled integral equals $1/2 \neq 1$).
3. **Compiling Lean counterexample** (`Papers/arxiv_2301_07100/Interarrival.lean`):
   - `Papers.arxiv_2301_07100.unrepaired_frGenInterarrivalPDF_integral_ne_one` proves that omitting `Real.Gamma ν` at $\mu = 1/2, \nu = 3, \gamma = 2, \sigma = 1, \lambda = 1$ yields an improper integral over $(0, \infty)$ unequal to $1$.
4. **Amended theorem** (`Papers/arxiv_2301_07100/Interarrival.lean`):
   - `Papers.arxiv_2301_07100.frGenInterarrivalPDF` includes `Real.Gamma ν`, `hasDerivAt_frGenInterarrivalTail` proves $\frac{d}{d\tau} P_{\mu,\nu}^{\gamma,\sigma}(\tau) = -\psi_{\mu,\nu}^{\gamma,\sigma}(\tau)$, and `integral_Ioi_frGenInterarrivalPDF_eq_one` / `isProbabilityMeasure_frGenInterarrivalMeasure` prove unit normalization for all standing parameters.

---

### 2. Extraneous square on $2^{2/\sigma}\sigma$ in the stretched exponential variance Eq. (55) (Subsection 5.1)

1. **Source location**: `main.tex` (`arXiv:2301.07100v2`), Subsection 5.1, Eq. (55).
2. **Discrepancy explanation**: Substituting the Legendre duplication formula $\Gamma(2z) = \pi^{-1/2} 2^{2z-1} \Gamma(z) \Gamma(z + 1/2)$ at $z = 1/\sigma$ into Eq. (54) gives
   $$\mathrm{Var}_\sigma = \frac{\Gamma^2(1/\sigma)}{\sigma^2 \lambda_\sigma^{2/\sigma}} \left\{ \frac{2^{2/\sigma} \sigma}{\mathrm{B}(1/\sigma, 1/2)} - 1 \right\}.$$
   Eq. (55) prints $(2^{2/\sigma}\sigma)^2$ in the numerator inside the braces instead of $2^{2/\sigma}\sigma$. At the exponential specialization $\sigma = 1, \lambda_1 = 1$, $\mathrm{B}(1, 1/2) = 2$ and the true variance is $1$, whereas the printed expression evaluates to $\frac{(2^2 \cdot 1)^2}{2} - 1 = 7 \neq 1$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2301_07100/Interarrival.lean`):
   - `Papers.arxiv_2301_07100.variance_stretchedExpMeasure_ne_unrepaired_at_one` proves that the variance of the stretched exponential measure at $\sigma = 1, \lambda = 1$ is not equal to the printed expression with $(2^{2/\sigma}\sigma)^2$.
4. **Amended theorem** (`Papers/arxiv_2301_07100/Interarrival.lean`):
   - `Papers.arxiv_2301_07100.variance_stretchedExpMeasure_eq_realBeta` proves the amended identity with linear numerator `2 ^ (2 / σ) * σ` for all $\sigma > 0$ and $\lambda > 0$.

---

### Typographical and Notational Clarifications

The following minor typographical slips in `main.tex` (`arXiv:2301.07100v2`) are resolved cleanly in the formalization:

- **Intermediate evaluation point in Eq. (20) (Section 2)**: prints $z = -\lambda_\mu t^\mu$ on the evaluation bar before writing $-\lambda_\sigma t^\sigma$ in the immediately following unnumbered display (`frGenCountProb_eq_prabhakar_shift` uses `-(lam * t ^ σ)`).
- **Subscripts in Section 4 unnumbered displays (following Eq. (45))**: writes $\langle (n_{\mu,\nu}^{\gamma,\sigma})^2 \rangle$ and $\langle n_{\mu,\nu}^{\gamma,\sigma} \rangle$ in the $\mu = \nu = \gamma = 1$ specialization (`integral_natCast_sq_frGenCountMeasure_one_one_one`, `variance_natCast_frGenCountMeasure_one_one_one`).
- **Exponent typo in Eq. (47) (Section 5)**: prints $-\lambda_\sigma^\sigma \tau^\sigma$ instead of $-\lambda_\sigma \tau^\sigma$ (`frGenInterarrivalTail` uses `-(lam * τ ^ σ)`).
- **Unsubstituted $x^n$ at $x = 1$ in Eq. (69) (Subsection 6.2)**: retains $x^n$ inside the summand after setting $x = 1$ (`hasSum_frGenBellNumber` evaluates at $x = 1$).
- **Outer sum bound in Eq. (86) (Subsection 6.3)**: prints $\sum_{l=0}^m \sum_{m=l}^\infty$ (`hasSum_frGenBellEGF_bivariate` and `hasSum_frGenBellEGF_bivariate_shifted` formalize the exact $\sum_{m=0}^\infty \sum_{l=0}^m$ and $\sum_{l=0}^\infty \sum_{k=0}^\infty$ sums).
- **Section 6.4 coherent-state typos**: Eq. (95) prints $E_{\mu,\nu}^{\gamma^{(n)}}(z)$ inside $\frac{d^n}{dz^n}$; Eq. (107) omits $\Gamma(\nu)$ from Eq. (76) (`inner_frGenCoherentState_numberEvolutionOp` includes `Real.Gamma ν`); Eq. (110) prints $|\varsigma|^\sigma$ instead of $|\varsigma|^{2\sigma}$ (`inner_stretchedCoherentState_numberEvolutionOp` uses `‖ς‖ ^ (2 * σ)`); Eq. (115) switches the dummy index to $m = 0$ while keeping $n$ in the summand; Eq. (118) writes $\sqrt{n!}$ instead of $n!$ (`hasSum_stretchedCoherentState_creation_vacuum` uses `n.factorial`); and the unnumbered mean-photon-number display following Eq. (120) places `= \sigma` inside the ket subscript.

## Source & Attribution

- **Title**: *A New Family of Fractional Counting Probability Distributions*
- **Author(s)**: Nick Laskin
- **Copyright**: Copyright © 2023 Nick Laskin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.07100 (`arXiv:2301.07100v2`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all compiled mathematical definitions, series expansions, generating functions, moments, variances, and applications in Sections 2–6 of `main.tex` (`arXiv:2301.07100v2`) under standard Lean axioms, with zero `sorry`s and zero custom axioms:

- **Fractional generalized counting distribution (Sections 2–4)**: Constructed via `Real.prabhakar`, complete monotonicity `Real.isCompletelyMonotone_prabhakar_neg`, `PMF ℕ`, and `MeasureTheory.Measure ℕ`, including Poisson, fractional Poisson, and non-homogeneous stretched Poisson specializations, probability and moment generating functions, and closed-form mean, second moment, and variance.
- **Interarrival time distribution (Section 5 & Subsection 5.1)**: Survival function, probability density function, `MeasureTheory.Measure ℝ` carrier on `(0, ∞)`, normalization via the improper fundamental theorem of calculus, specializations, and raw moments and variance of the stretched exponential (Weibull) distribution.
- **Fractional generalized compound process (Subsection 6.1)**: Compound random variable $X_{\mu,\nu}^{\gamma,\sigma}(t) = \sum_{i=0}^{N(t)-1} Y_i$ on canonical `MeasureTheory`/`ProbabilityTheory` spaces, closed Prabhakar moment generating function, higher-order moment recovery, Wald-type mean identity, and an explicit non-Poisson Rademacher product-space witness.
- **Fractional generalized Bell polynomials, Bell numbers, and Stirling numbers of the second kind (Subsections 6.2, 6.3 & 6.3.1)**: Polynomials in `Polynomial ℝ`, Dobiński-type single and double series, univariate and bivariate exponential generating functions, classical reductions, and Bell–Stirling expansions of raw counting moments.
- **Fractional generalized and stretched quantum coherent states (Subsection 6.4)**: States $|\varsigma\rangle_{\mu,\nu}^{\gamma,\sigma}$ and $|\varsigma\rangle_\sigma$ in $\ell^2(\mathbb{N}, \mathbb{C})$ (`lp (fun _ : ℕ ↦ ℂ) 2`), photon-counting distributions, Mandel $Q$-parameter, fractional Bell-polynomial expectations, unitary number-evolution matrix elements, overcompleteness inner products, and unitary `FockSpace` Weyl/Baker–Campbell–Hausdorff identities for the stretched displacement operator $D_\sigma(\varsigma)$.

## Module Map

| Module | Source sections | Main declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2301_07100/`](Papers/arxiv_2301_07100/) | Sections 2–6 | Top-level export of all formalization modules |
| [`Distribution.lean`](Papers/arxiv_2301_07100/Distribution.lean) | Sections 2–4 (Eqs. (1)–(45)) | `frGenCountProb`, `frGenDistProb`, `frGenCountPMF`, `frGenCountMeasure`, `pgf_frGenCountMeasure`, `mgf_neg_natCast_frGenCountMeasure`, `integral_natCast_frGenCountMeasure`, `variance_natCast_frGenCountMeasure` |
| [`Interarrival.lean`](Papers/arxiv_2301_07100/Interarrival.lean) | Section 5 (Eqs. (46)–(55)) | `frGenInterarrivalTail`, `frGenInterarrivalPDF`, `frGenInterarrivalMeasure`, `integral_Ioi_frGenInterarrivalPDF_eq_one`, `integral_id_stretchedExpMeasure`, `variance_stretchedExpMeasure`, `variance_stretchedExpMeasure_eq_realBeta` |
| [`BellStirling.lean`](Papers/arxiv_2301_07100/BellStirling.lean) | Subsections 6.2–6.3 (Eqs. (65)–(90)) | `frGenStirlingSecond`, `frGenBellPoly`, `frGenBellNumber`, `hasSum_frGenBellPoly_eval`, `frGenBellEGF`, `frGenBellNumberEGF`, `frGenStirlingGenFun`, `iteratedDeriv_bivariate_frGenBellEGF_zero` |
| [`CompoundProcess.lean`](Papers/arxiv_2301_07100/CompoundProcess.lean) | Subsections 6.1 & 6.3.1 (Eqs. (56)–(64), (91)–(92)) | `frGenCompoundRV`, `mgf_frGenCompoundRV`, `iteratedDeriv_mgf_frGenCompoundRV_zero`, `integral_frGenCompoundRV_eq`, `compoundWitnessMeasure`, `integral_natCast_pow_eq_frGenBellPoly_eval`, `integral_natCast_pow_eq_sum_frGenStirlingSecond` |
| [`CoherentStates.lean`](Papers/arxiv_2301_07100/CoherentStates.lean) | Subsection 6.4 (Eqs. (93)–(127)) | `FockSpace`, `numberState`, `annihilation`, `creation`, `frGenCoherentState`, `mandelQ_frGenCoherentState`, `numberEvolutionOp`, `inner_frGenCoherentState_numberEvolutionOp`, `stretchedCoherentState`, `weylDisplacementOp`, `stretchedDisplacementOp`, `stretchedDisplacementOp_numberState_zero`, `hasSum_stretchedDisplacementOp_normal_ordered` |
