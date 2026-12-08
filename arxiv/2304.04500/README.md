# Liouville Integrable Binomial Hamiltonian System (`arXiv:2304.04500v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Liouville integrable binomial Hamiltonian system*
- **Author(s)**: Mustafa Mullahasanoglu
- **Copyright**: Copyright © 2023 Mustafa Mullahasanoglu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.04500 (`arXiv:2304.04500v1`); arXiv `nlin.SI` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers the mathematical definitions, identities, equations of motion, conservation laws, and Liouville involution results of `arXiv:2304.04500v1` (`main.tex`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Motzkin Polynomials and Motzkin Hamiltonian System (`Papers.arxiv_2304_04500.MotzkinSystem`)**:
   - Motzkin polynomial coefficients $t_{n,k} = \binom{n-2}{2k-2} C_{k-1}$ and their exact factorial relation $t_{n,k}(n - 2k)! k! (k - 1)! = (n - 2)!$ (`motzkinCoeff`, `motzkinCoeff_mul_factorials`, Eqs. (1)–(2)).
   - Two-variable Motzkin polynomials $P_n(\alpha, \beta)$, explicit formulas for $P_1, \dots, P_6$ (`motzkinPoly_one` through `motzkinPoly_six`, Eq. (3)), and specialization $P_n(1, 1) = M_{n-2}$ (`motzkinPoly_one_one`) connecting $P_n$ to `Nat.motzkin` (`PaperLib.Combinatorics.Enumerative.Motzkin`).
   - Reparametrization $\alpha = \pi\phi'$, $\beta = \pi + \phi'$ identifying $P_3$ with the Motzkin Hamiltonian density $\pi^2\phi' + \pi\phi'^2$ (`motzkinPoly_three_reparam`, Eq. (5)), together with the spatial flux expansions for the Motzkin equations of motion in canonical $(\pi, \phi')$ and hydrodynamic $(u, v)$ coordinates (`hasDerivAt_motzkin_pi_rhs`, `hasDerivAt_motzkin_phi'_rhs`, `hasDerivAt_motzkin_hydro_u`, `hasDerivAt_motzkin_hydro_v`, Eqs. (6)–(7)).

2. **Binomial Hamiltonian System and Conservation Laws (`Papers.arxiv_2304_04500.BinomialModel`)**:
   - Binomial Hamiltonian density $W = c\pi\phi' + a\pi + b\phi'$, integrals of motion $I_n = \int_{x_0}^{x_1} W^n\,dx$, and Hamiltonian $H = I_2$ (`binomialWeight`, `binomialIntegral`, `binomialHamiltonian`, Eqs. (8)–(11)).
   - Partial derivatives of $W^2$, canonical equations of motion $\dot{\pi} = 2[(c\pi + b)W]'$, $\dot{\phi'} = 2[(c\phi' + a)W]'$, hydrodynamic forms, and the $a = b = c = 1$ specialization (`IsBinomialEOM`, `hasDerivAt_binomialEOM_pi_expanded`, `hasDerivAt_binomialEOM_phi'_expanded`, `binomialEOM_one_pi_flux`, `binomialEOM_one_phi'_flux`, Eqs. (12)–(14)).
   - Pointwise time evolution $\partial_t W = (6c W + 4ab)\partial_x W$ and conservation-law flux identity $\partial_t(W^n) = \partial_x\big[\frac{6nc}{n+1} W^{n+1} + 4ab W^n\big]$ for all $n \in \mathbb{N}$ (`hasDerivAt_binomialWeight_time`, `hasDerivAt_binomialWeight_pow_flux`, Eq. (15)), integral conservation $\frac{d}{dt} I_n(t) = 0$ and $I_n(t_1) = I_n(t_0)$ under matching boundary flux (`hasDerivAt_binomialIntegral_zero`, `binomialIntegral_const`), and a non-trivial $2\pi$-periodic traveling-wave solution (`travelingWave_isBinomialEOM`, `travelingWave_hamiltonian_pos`).

3. **Variational Derivatives, Poisson Bracket, and Liouville Involution (`Papers.arxiv_2304_04500.PoissonInvolution`)**:
   - Variational derivatives $\frac{\delta I_n}{\delta \pi} = n W^{n-1}(c\phi' + a)$ and $\frac{\delta I_n}{\delta \phi} = -\frac{d}{dx}\big(n W^{n-1}(c\pi + b)\big)$ (`varDerivPi`, `varDerivPhi`).
   - Field-theoretic Poisson bracket $\{I_n, I_m\}$, antisymmetry, and exact pointwise total-derivative representation (`poissonBracket`, `poissonBracket_antisymm`, `poissonInvolutionFlux`, `hasDerivAt_poissonInvolutionFlux`, Eqs. (16)–(18)).
   - Complete Liouville involution $\{I_n, I_m\} = 0$ for all $n, m \ge 1$ under matching boundary flux (`poissonBracket_eq_zero`), instantiated on a non-trivial $2\pi$-periodic configuration at $a = b = c = 1$ (`periodicSinCos_poissonBracket_eq_zero`, `periodicSinCos_hamiltonian_pos`).

## Formalization Notes

- **Euler–Lagrange sign reconciliation between Eq. (16) and Eqs. (17)–(18)**: Since the densities $W^n$ depend on $\phi$ only through $\phi'$, the Euler–Lagrange variational derivative is $\frac{\delta I_m}{\delta \phi} = -\frac{d}{dx}\big(\frac{\partial (W^m)}{\partial \phi'}\big)$. Substituting this into the Poisson bracket of Eq. (16) yields an overall minus sign relative to the reduced integrand displayed in Eqs. (17)–(18). The formalization keeps both integrands explicit (`poissonBracketIntegrand` for Eq. (16) and `poissonBracketReducedIntegrand` for Eqs. (17)–(18)), proves `poissonBracketIntegrand_eq_neg_reduced`, and verifies via `hasDerivAt_poissonInvolutionFlux` that `poissonInvolutionFlux` differentiates to `poissonBracketReducedIntegrand`. Because the integral of the total derivative vanishes, this sign convention does not affect the involution result $\{I_n, I_m\} = 0$.
- **Boundary case $m = n = 1$ in Eq. (18)**: The second term of the total-derivative flux $\Psi_{n,m}(W)$ in Eq. (18) (`poissonInvolutionFlux`) has coefficient $\frac{(m - n) m n a b}{m + n - 2}$, which takes the indeterminate form $0/0$ when $m = n = 1$. Accordingly, `hasDerivAt_poissonInvolutionFlux` carries the guard `3 ≤ m + n`, while the main involution theorem `poissonBracket_eq_zero` covers all $n, m \ge 1$ by dispatching the diagonal case $m = n = 1$ directly via antisymmetry (`poissonBracket_self`).
- **Explicit analytic and boundary hypotheses**: To make the integral identities rigorous on a concrete spatial domain $[x_0, x_1]$, the conservation law `hasDerivAt_binomialIntegral_zero` explicitly assumes an ordered interval $x_0 \le x_1$, satisfaction of `IsBinomialEOM` on $I_t \times [x_0, x_1]$, interval integrability of the pointwise time derivative, a Leibniz differentiation-under-the-integral hypothesis (`hderiv_int`), and matching boundary flux at $x_0$ and $x_1$. Likewise, `poissonBracket_eq_zero` explicitly assumes $x_0 \le x_1$, differentiability of $\pi$ and $\phi'$ on $[x_0, x_1]$, interval integrability of `poissonBracketReducedIntegrand`, and matching boundary values $W(x_1) = W(x_0)$ (holding in particular for periodic or vanishing boundary conditions).

## Module Map

- `Papers/arxiv_2304_04500/`: Root umbrella module re-exporting all modules below.
- `Papers/arxiv_2304_04500/MotzkinSystem.lean`: Motzkin polynomial coefficients, Motzkin polynomials, connection to `Nat.motzkin`, and Motzkin equations of motion.
- `Papers/arxiv_2304_04500/BinomialModel.lean`: Binomial Hamiltonian system, equations of motion, conservation-law flux identities, integral conservation, and traveling-wave witness.
- `Papers/arxiv_2304_04500/PoissonInvolution.lean`: Variational derivatives, field-theoretic Poisson bracket, exact total-derivative expansion, complete Liouville involution, and periodic witness.
