# The Wigner Function of a Semiconfined Harmonic Oscillator Model with a Position-Dependent Effective Mass

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

* **Authors:** S. M. Nagiyev, A. M. Jafarova, E. I. Jafarov
* **Title:** *The Wigner function of a semiconfined harmonic oscillator model with a position-dependent effective mass*
* **Journal:** *Journal of Mathematical Physics* **65**, 012107 (2024)
* **Source:** [`arXiv:2302.12673v5`](https://arxiv.org/abs/2302.12673) (`smn_amj_eij_wigner_jmp_v2.tex`), DOI [`10.1063/5.0160514`](https://doi.org/10.1063/5.0160514)

## Overview

This formalization establishes the complete phase-space theory of the one-dimensional non-relativistic semiconfined harmonic oscillator with position-dependent effective mass $M(x) = \frac{a m_0}{a + x}$ for $x > -a$ and $M(x) = +\infty$ for $x \le -a$ ($a > 0$), both in the absence ($g = 0$) and presence ($g \in \mathbb{R}$) of an external homogeneous field $V^{\mathrm{ext}}(x) = g x$:

1. **General Wigner & Weyl Formalism (`WignerTransform`, `WignerGaussian`):**
   - Configuration-space Wigner quasiprobability distribution $W(p, x)$, $L^2(\mathbb{R})$ integrability of the shifted product kernel, reality ($\operatorname{Im} W = 0$), momentum parity ($W(-p, x) = W(p, x)$ for real wavefunctions), and uniform phase-space bound $|W(p, x)| \le (\pi \hbar)^{-1}$.
   - Canonical position and momentum operators on Schwartz space $\mathcal{S}(\mathbb{R}, \mathbb{C})$ satisfying $[\hat{p}, \hat{x}] = -i\hbar$, Weyl displacement operators, Stone generator derivative, and equivalence between the Weyl characteristic Fourier transform and the configuration-space Wigner integral.
   - Momentum-space Fourier duality, `TauCeti.Symbol.wignerTau` bridge, phase-space marginals, Moyal norm identity, and strict positivity for Gaussian states.

2. **Canonical Harmonic Oscillator Benchmark (`CanonicalOscillator`):**
   - Stationary wavefunctions $\psi_{Nn}^g(x)$ and $\psi_{Nn}^0(x)$, BenDaniel–Duke / constant-mass Schrödinger ODE, $L^2(\mathbb{R})$ orthonormality, and Schwartz membership.
   - Exact Wigner distributions $W_{Nn}^g(p, x)$, $W_{Nn}^0(p, x)$, ground-state Gaussians $W_{N0}^g(p, x)$ and $W_{N0}^0(p, x)$, strict ground-state positivity, and momentum differential-operator representation.

3. **Semiconfined Wavefunctions & Support-Truncated Wigner Integral (`SemiconfinedWavefun`, `SemiconfinedGroundWigner`, `SemiconfinedExcitedWigner`):**
   - Position-dependent effective mass $M(x)$, stationary wavefunctions $\psi_n^{SC}(x)$, $\psi_n^{gSC}(x)$, normalization constants, BenDaniel–Duke Schrödinger ODE, $g = 0$ energy isospectrality, and $L^2((-a, +\infty))$ orthonormality.
   - Formal proof that the naive half-line Wigner integral over $(-a/2, +\infty)$ diverges (`not_integrableOn_untruncatedWignerKernel_Ioi`), and derivation of the exact support-restricted integrals (`\label{wigf-1}`–`\label{wigf-4}`).
   - Ground-state evaluation via Maclaurin series, Gamma/Pochhammer ratios, Legendre duplication, regularized hypergeometric function ${}_0\tilde{F}_1$ (`\label{wigfg0-1}`–`\label{wigfg0-14}`), and Prudnikov integral `(2.3.5.3)` into Bessel form $W_0^g(p, x)$ and $W_0^0(p, x)$.
   - Arbitrary excited-state evaluation via Bailey's Laguerre product identity into finite sums of Bessel functions and generalized Laguerre polynomials (`\label{wigf-5}`–`\label{wigf-8}`).

4. **Phase-Space Properties & Continuum Limit (`PhaseSpaceProperties`, `GroundAsymptotics`, `ExcitedAsymptotics`):**
   - Support vanishing for $x \le -a$, momentum parity $W_n^g(-p, x) = W_n^g(p, x)$, uniform bound $|W_n^g(p, x)| \le (\pi\hbar)^{-1}$, central-lobe positivity for $2(|p|/\hbar)(x+a) < \pi/2$, and oscillatory Bessel tail negativity (Figure 1).
   - Large-confinement ($a \to \infty$) asymptotic expansions via Stirling's formula and Debye's Bessel asymptotics, proving $\lim_{a \to \infty} W_0^g(p, x) = W_{N0}^g(p, x)$ along with all momentum derivatives $\partial_p^j W_0^g(p, x) \to \partial_p^j W_{N0}^g(p, x)$.
   - Excited-state generalized Laguerre momentum differential-operator representation and unconditional continuum recovery $\lim_{a \to \infty} W_n^g(p, x) = W_{Nn}^g(p, x)$ for all $n \in \mathbb{N}$ and $(g, p, x) \in \mathbb{R}^3$ via the Laguerre-to-Hermite polynomial limit.

## Modules

### Paper Modules (`Papers/arxiv_2302_12673/`)
- `Papers/arxiv_2302_12673/` — Top-level umbrella re-exporting all modules in `namespace Papers.arxiv_2302_12673`.
- [`WignerTransform.lean`](Papers/arxiv_2302_12673/WignerTransform.lean) — Configuration-space Wigner transform, uniform bound, and Weyl characteristic equivalence.
- [`WignerGaussian.lean`](Papers/arxiv_2302_12673/WignerGaussian.lean) — Momentum representation, `TauCeti.Symbol.wignerTau` bridge, marginals, and Gaussian Wigner functions.
- [`CanonicalOscillator.lean`](Papers/arxiv_2302_12673/CanonicalOscillator.lean) — Canonical harmonic oscillator eigenfunctions, Wigner distributions, and Hermite differential operators.
- [`SemiconfinedWavefun.lean`](Papers/arxiv_2302_12673/SemiconfinedWavefun.lean) — Position-dependent effective mass, semiconfined eigenfunctions, BenDaniel–Duke ODE, and orthonormality.
- [`SemiconfinedGroundWigner.lean`](Papers/arxiv_2302_12673/SemiconfinedGroundWigner.lean) — Support-cutoff Wigner integrals and ground-state hypergeometric and Bessel closed forms.
- [`SemiconfinedExcitedWigner.lean`](Papers/arxiv_2302_12673/SemiconfinedExcitedWigner.lean) — Bailey Laguerre product expansion and excited-state Bessel–Laguerre Wigner formulas.
- [`PhaseSpaceProperties.lean`](Papers/arxiv_2302_12673/PhaseSpaceProperties.lean) — Central-lobe positivity, oscillatory negativity, branch-cut analysis, and Debye Bessel scaling.
- [`GroundAsymptotics.lean`](Papers/arxiv_2302_12673/GroundAsymptotics.lean) — Zero-field isospectrality, large-`a` asymptotic expansions, and ground-state continuum limit with all `p`-derivatives.
- [`ExcitedAsymptotics.lean`](Papers/arxiv_2302_12673/ExcitedAsymptotics.lean) — Excited-state Laguerre differential-operator identity and general-$n$ continuum limit.

### Reusable `PaperLib/` Leaf Modules
- `PaperLib.Analysis.ODE.PolynomialDiffOp` — Polynomial differential operators `Polynomial.evalDiffOp`, composition, exponential/integral action, and coefficient-to-operator limits.
- `PaperLib.Analysis.OrthogonalPolynomials.Laguerre.BaileyProduct` — Bailey's finite-sum identity for products of generalized Laguerre polynomials.
- `PaperLib.Analysis.OrthogonalPolynomials.Laguerre.HermitePairIntegral` — Shifted physicists' Hermite-pair Gaussian Fourier integral in terms of `genLaguerre ℝ 0 n`.
- `PaperLib.Analysis.OrthogonalPolynomials.Laguerre.HermiteLimit` — Laguerre-to-Hermite scaling limit and bounded-degree polynomial pointwise-to-coefficient convergence.
- `PaperLib.Analysis.SpecialFunctions.BesselBetaTransform` — Symmetric Beta-monomial moments, Gamma–Pochhammer identities, and Prudnikov integral `(2.3.5.3)`.
- `PaperLib.Analysis.SpecialFunctions.BesselDebyeAsymptotics` — Debye uniform asymptotic approximation `Real.debyeBesselApprox` for $J_\alpha(z)$ as $\alpha \to +\infty$.

## Source-to-Lean Equation Map

| Source Label / Location | Description | Lean Declaration(s) |
| --- | --- | --- |
| `\label{wf-nc}` (`smn_amj_eij_wigner_jmp_v2.tex:84`) | Weyl characteristic Wigner definition | `Papers.arxiv_2302_12673.wignerFunction_eq_weylCharacteristic` |
| `[\hat{p}, \hat{x}] = -i\hbar` (`smn_amj_eij_wigner_jmp_v2.tex:88`) | Canonical commutation relation | `Papers.arxiv_2302_12673.momentumOp_comm_positionOp` |
| `\label{wf-gen}` (`smn_amj_eij_wigner_jmp_v2.tex:91`) | Configuration-space Wigner integral & bound | `Papers.arxiv_2302_12673.wignerFunction_def`, `norm_wignerFunction_le_of_norm_sq_eq_one` |
| `\label{wf-gh}` (`smn_amj_eij_wigner_jmp_v2.tex:98`) | Shifted canonical oscillator wavefunctions | `Papers.arxiv_2302_12673.canonicalWavefun`, `integral_canonicalWavefun_mul` |
| `\label{wif-gh}` (`smn_amj_eij_wigner_jmp_v2.tex:111`) | Shifted canonical oscillator Wigner function | `Papers.arxiv_2302_12673.wignerFunction_canonicalWavefun` |
| `\label{wif-h}` (`smn_amj_eij_wigner_jmp_v2.tex:120`) | Zero-field canonical Wigner function | `Papers.arxiv_2302_12673.wignerFunction_canonicalWavefun_zero_field` |
| `\label{wf-h}` (`smn_amj_eij_wigner_jmp_v2.tex:127`) | Zero-field canonical wavefunctions | `Papers.arxiv_2302_12673.canonicalWavefun_zero_field` |
| `\label{wif0-gh}`, `\label{wif0-h}` (`smn_amj_eij_wigner_jmp_v2.tex:134-137`) | Canonical ground-state Gaussians & positivity | `Papers.arxiv_2302_12673.wignerFunction_canonicalGroundState`, `wignerFunction_canonicalGroundState_re_pos` |
| `\label{mx}` (`smn_amj_eij_wigner_jmp_v2.tex:146`) | Position-dependent effective mass $M(x)$ | `Papers.arxiv_2302_12673.effectiveMass`, `effectiveMass_tendsto` |
| `\label{wf-sc-0}`, `\label{c-n}` (`smn_amj_eij_wigner_jmp_v2.tex:157-164`) | Zero-field semiconfined wavefunctions & norm | `Papers.arxiv_2302_12673.semiconfinedWavefun_zero_field`, `semiconfinedNorm` |
| `\label{wf-gsc}`, `\label{c-ng}` (`smn_amj_eij_wigner_jmp_v2.tex:170-177`) | Field-shifted semiconfined wavefunctions & norm | `Papers.arxiv_2302_12673.semiconfinedWavefun`, `semiconfinedFieldNorm` |
| Orthonormality & ODE (`smn_amj_eij_wigner_jmp_v2.tex:154, 188`) | BenDaniel–Duke ODE & $(-a, \infty)$ orthonormality | `Papers.arxiv_2302_12673.semiconfinedWavefun_benDanielDuke_ode`, `integral_Ioi_semiconfinedWavefun_mul` |
| Half-line divergence (`smn_amj_eij_wigner_jmp_v2.tex:192, 210`) | Divergence on $(-a/2, +\infty)$ without cutoff | `Papers.arxiv_2302_12673.not_integrableOn_untruncatedWignerKernel_Ioi` |
| `\label{wigf-1}`–`\label{wigf-4}` (`smn_amj_eij_wigner_jmp_v2.tex:197-229`) | Support-cutoff & rescaled `[-1, 1]` integrals | `Papers.arxiv_2302_12673.semiconfinedWigner_eq_integral_x'`, `_eq_integral_y`, `_eq_intervalIntegral_t` |
| `\label{wigfg0-1}`–`\label{wigfg0-14}` (`smn_amj_eij_wigner_jmp_v2.tex:235-300`) | Ground-state series & ${}_0\tilde{F}_1$ closed form | `Papers.arxiv_2302_12673.semiconfinedWigner_zero_eq_intervalIntegral`, `_eq_tsum_pochhammer`, `_eq_regularizedHGFun` |
| `\label{wigfg0-2}`, `\label{wigf00-2}` (`smn_amj_eij_wigner_jmp_v2.tex:314-329`) | Ground-state Bessel closed forms & Prudnikov `(2.3.5.3)` | `Papers.arxiv_2302_12673.semiconfinedWigner_zero_eq_besselJ`, `_eq_besselJ_abs`, `_zeroField_eq_besselJ` |
| `\label{pr-lp}` (`smn_amj_eij_wigner_jmp_v2.tex:335`) | Bailey Laguerre product expansion | `Papers.arxiv_2302_12673.semiconfined_laguerre_product_eq_sum` |
| `\label{wigf-5}`–`\label{wigf-8}` (`smn_amj_eij_wigner_jmp_v2.tex:342-368`) | Excited-state Bessel–Laguerre Wigner formulas | `Papers.arxiv_2302_12673.semiconfinedWigner_eq_sum_regularizedHGFun`, `_eq_sum_besselJ`, `_zeroField_eq_sum_besselJ` |
| `\label{fig.1}` (`smn_amj_eij_wigner_jmp_v2.tex:375-412`) | Central-lobe positivity & oscillatory tail sign | `Papers.arxiv_2302_12673.semiconfinedWigner_zero_re_pos_of_abs_p_lt`, `semiconfinedWigner_zero_re_neg_at_three_pi_div_four` |
| Asymptotics (`smn_amj_eij_wigner_jmp_v2.tex:416-445`) | Stirling & Debye–Bessel large-`a` asymptotics | `Papers.arxiv_2302_12673.tendsto_semiconfined_gamma_stirling`, `tendsto_semiconfined_bessel_asymp` |
| `\label{wf0-lim}` (`smn_amj_eij_wigner_jmp_v2.tex:450`) | Ground-state $a \to \infty$ continuum limit | `Papers.arxiv_2302_12673.tendsto_semiconfinedWigner_zero`, `tendsto_iteratedDeriv_semiconfinedWigner_zero_p` |
| `\label{wfn-fd}` (`smn_amj_eij_wigner_jmp_v2.tex:457`) | Canonical Hermite differential operator form | `Papers.arxiv_2302_12673.wignerFunction_canonicalWavefun_eq_evalDiffOp` |
| `\label{wfc-fd}` (`smn_amj_eij_wigner_jmp_v2.tex:464`) | Semiconfined Laguerre differential operator form | `Papers.arxiv_2302_12673.semiconfinedWigner_eq_evalDiffOp` |
| `\label{wfn-lim}` (`smn_amj_eij_wigner_jmp_v2.tex:476`) | General-$n$ $a \to \infty$ continuum limit | `Papers.arxiv_2302_12673.tendsto_semiconfinedWigner`, `tendsto_semiconfinedWigner_zeroField` |

## Formalization Notes

1. **Zero-field value of $g_0$ (`smn_amj_eij_wigner_jmp_v2.tex:325`, `arXiv:2302.12673v5`):**
   In the prose following `(\ref{pbm1})`, the paper states *"Therefore, for the case of the absence of the external field, the parameter $g_0$ becomes zero"* before writing `(\ref{wigf00-2})`. By the definition $g_0 = \sqrt{1 + 2 x_0 / a}$ (`smn_amj_eij_wigner_jmp_v2.tex:182`), setting $g = 0$ ($x_0 = 0$) yields $g_0 = 1$ (as used correctly on lines 185 and 363), whereas $g_0 = 0$ would make `(\ref{wigfg0-2})` vanish identically while $W_0^0(0, 0) \neq 0$. Formalized in `Papers.arxiv_2302_12673.semiconfinedFieldFactor_zero` and `Papers.arxiv_2302_12673.semiconfinedFieldFactor_zero_eq_one_and_wigner_ne_zero`.

2. **Momentum sign and principal complex branches (`smn_amj_eij_wigner_jmp_v2.tex:315,322,329,359,367`, `arXiv:2302.12673v5`):**
   Equations `(\ref{wigfg0-2})`, `(\ref{pbm1})`, `(\ref{wigf00-2})`, `(\ref{wigf-7})`, and `(\ref{wigf-8})` write $((x + a)/p)^{\nu + 1/2} J_{\nu + 1/2}(2 \frac{p}{\hbar}(x + a))$ (and $(2a/\lambda)^{\beta - 1/2} J_{\beta - 1/2}(a\lambda)$ in `(\ref{pbm1})`). For $p > 0$ ($\lambda > 0$), this real expression is exact. For $p < 0$, evaluating $z^{\nu + 1/2}$ and $J_{\nu + 1/2}(z)$ on their principal complex branches introduces an uncompensated phase factor $e^{2\pi i (\nu + 1/2)} = -e^{2\pi i \nu}$ (for instance, at $m_0 = \omega = \hbar = 1$, $a = 2$, $g = 0$, $x = 0$, $p = -1/4$, the principal-branch expression evaluates to $-W_0^0(-1/4, 0) \neq W_0^0(-1/4, 0)$), and at $p = 0$ division by $p$ is undefined unless written via $|p|$ (`p ≠ 0`) or via the entire regularized hypergeometric function ${}_0\tilde{F}_1$. Formalized in `Papers.arxiv_2302_12673.semiconfinedWigner_zero_complex_branch_neg_quarter`, `Papers.arxiv_2302_12673.semiconfinedWigner_zero_eq_regularizedHGFun`, and `Papers.arxiv_2302_12673.semiconfinedWigner_zero_eq_besselJ_abs`.

3. **Sign of the finite-$a$ ground-state Wigner distribution (`smn_amj_eij_wigner_jmp_v2.tex:411`, `arXiv:2302.12673v5`):**
   Discussing Figure 1, the text states that the ground-state semiconfined Wigner distributions $W_0^g(p, x)$ and $W_0^0(p, x)$ *"are definitely positive"*. Strict positivity holds throughout the central phase-space region $2(|p|/\hbar)(x + a) < \pi/2$ (including $p = 0$) and in the $a \to \infty$ Gaussian limit, but for any finite $a > 0$ the Bessel factor $J_{\nu + 1/2}(2 \frac{p}{\hbar}(x + a))$ oscillates across its positive zeros; in particular, for the Figure 1 parameters ($m_0 = \omega = \hbar = 1, a = 2, g = 0$) at $(p, x) = (3\pi/4, 0)$, $W_0^0(3\pi/4, 0) < 0$ (below the lowest `<0.035` contour threshold shown in Figure 1). Formalized in `Papers.arxiv_2302_12673.semiconfinedWigner_zero_re_pos_of_abs_p_lt`, `Papers.arxiv_2302_12673.semiconfinedWigner_zero_re_pos_at_zero_p`, and `Papers.arxiv_2302_12673.semiconfinedWigner_zero_re_neg_at_three_pi_div_four`.

4. **Debye Bessel asymptotic prefactor and exponent (`smn_amj_eij_wigner_jmp_v2.tex:421,444`, `arXiv:2302.12673v5`):**
   Line 421 prints the Debye prefactor as $\frac{1}{\pi\sqrt{2}\sqrt[4]{\alpha^2 - z^2}}$ rather than $\frac{1}{\sqrt{2\pi}\sqrt[4]{\alpha^2 - z^2}}$ (differing by $\sqrt{\pi}$; line 444 uses the $\sqrt{2\pi}$ factor), and line 444 prints $-\nu = -\lambda_0^2 a^2$ in the exponent of $J_{\nu + 1/2}(2\frac{p}{\hbar}(x + a))$ where $+\nu = +\lambda_0^2 a^2$ gives the convergent asymptotic ratio. Formalized in `Papers.arxiv_2302_12673.tendsto_semiconfined_bessel_div_debyeApprox`, `Papers.arxiv_2302_12673.not_tendsto_semiconfined_bessel_div_pi_sqrt_two_debye`, `Papers.arxiv_2302_12673.tendsto_semiconfined_bessel_asymp`, and `Papers.arxiv_2302_12673.not_tendsto_semiconfined_bessel_asymp_neg_nu`.

## Source & Attribution

- **Original Work:** S. M. Nagiyev, A. M. Jafarova, E. I. Jafarov, *"The Wigner function of a semiconfined harmonic oscillator model with a position-dependent effective mass"*, *Journal of Mathematical Physics* **65**, 012107 (2024), [`https://arxiv.org/abs/2302.12673`](https://arxiv.org/abs/2302.12673) (`arXiv:2302.12673v5`), DOI [`10.1063/5.0160514`](https://doi.org/10.1063/5.0160514).
- **Copyright & License:** Original paper copyright (c) 2024 the author(s), distributed under the Creative Commons Attribution 4.0 International License ([CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), legal code: [`https://creativecommons.org/licenses/by/4.0/legalcode`](https://creativecommons.org/licenses/by/4.0/legalcode)), provided without warranties (Section 5 of the CC BY 4.0 license).
- **Adaptation Notice:** This directory is an AI-authored Lean 4 formalization and translation of the mathematical definitions, identities, and proofs of the source paper. No endorsement by the original authors is implied.
