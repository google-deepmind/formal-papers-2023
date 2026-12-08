# Lean 4 Formalization of Garra–Maltese (`arXiv:2309.13400`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Roberto Garra and Francesco Maltese, *"A note on nonlinear diffusive equations on Poincar\'e half plane"*, `arXiv:2309.13400` (`math.AP`, 2023).

All definitions, propositions, theorems, and geometric realizations in this formalization are proved in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axioms or megatheorems. All compiled results of Sections 1–2 are formalized faithfully on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers, with the Laguerre / Bessel–Clifford $C_0$ example (Eq. (2.8), `main.tex:195-205`) resolved via a formal disproof of the literal sign and sharp repairs in [`LaguerreCase.lean`](Papers/arxiv_2309_13400/LaguerreCase.lean) and [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *A note on nonlinear diffusive equations on Poincar\'e half plane*
- **Author(s)**: Roberto Garra, Francesco Maltese
- **Copyright**: Copyright © 2023 Roberto Garra, Francesco Maltese (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.13400 (`arXiv:2309.13400v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- [`Papers/arxiv_2309_13400/`](Papers/arxiv_2309_13400/): root export module (`Papers.arxiv_2309_13400`).
- [`RadialHyperbolic.lean`](Papers/arxiv_2309_13400/RadialHyperbolic.lean): defines the radial hyperbolic Laplacian `radialHyperbolicLaplacian` ($\Delta_H$), proves its basic algebraic API and action on $\{1, \ln(\tanh(\eta/2)), \ln(\sinh \eta)\}$, constructs the 3-dimensional invariant subspace `hyperbolicInvariantSubspace` ($W^3$) under $u \mapsto u\,\Delta_H u$, and proves the geometric bridge `hyperbolicLaplacian_comp_dist_eq_neg_radialHyperbolicLaplacian` equating $\Delta_H$ with $-\Delta_{\mathbb{H}}$ (`ModularForm.hyperbolicLaplacian`) on radial functions over `UpperHalfPlane`.
- [`FirstCase.lean`](Papers/arxiv_2309_13400/FirstCase.lean): formalizes Subsection 2.1 ("A first interesting case"), including Theorem 1 (`theorem_one_separable_solution`, `theorem_one_separable_solution_nat`, `theorem_one_linearMap_solution`), the Caputo time-fractional Mittag-Leffler solution (`caputo_mittagLeffler_solution`, `caputo_mittagLeffler_solution_pos`, `caputo_mittagLeffler_solution_upperHalfPlane`), the classical exponential specialization (`classical_exp_solution`), and Proposition 1 (`prop_one_periodic_solution`, `prop_one_periodic_solution_nat`, `prop_one_solution_periodic`), together with non-vacuity witnesses.
- [`LaguerreCase.lean`](Papers/arxiv_2309_13400/LaguerreCase.lean): defines `laguerreDeriv` and `besselCliffordZero` ($C_0(t) = {}_0F_1(; 1; t)$), establishes bridges to `Real.besselI` and `Real.besselJ`, proves $D_L C_0(t) = +C_0(t)$, refutes the literal sign in Eq. (2.8) (`eq_c0_literal_disproof`, `eq_c0_literal_counterexample`, `eq_c0_hypotheses_nonvacuous`), and proves the sharp repairs via $C_0(-t)$ (`laguerre_besselClifford_neg_solution`, `laguerre_besselClifford_neg_solution_nat`) and $+u$ (`laguerre_besselClifford_plus_sign_solution`).
- [`SecondCase.lean`](Papers/arxiv_2309_13400/SecondCase.lean): formalizes Subsection 2.2 ("The second case"), including Theorem 2 (`theorem_two_invariant_subspace_solution`, `theorem_two_linearMap_solution`), the invariant-subspace remark (`theorem_two_invariant_subspace_remark`), the classical rational blow-up solution (`classical_second_case_solution`, `classical_second_case_solution_upperHalfPlane`), and a non-vacuity witness (`theorem_two_nonvacuity`).
- [Formalization Notes](#formalization-notes): detailed note on the sign discrepancy in Eq. (2.8).

## Source Correspondence

| Source Item (`main.tex`) | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Radial $\Delta_H$ (`main.tex:107-116, 133-135`) | `radialHyperbolicLaplacian`, `hyperbolicLaplacian_comp_dist_eq_neg_radialHyperbolicLaplacian` | [`RadialHyperbolic.lean`](Papers/arxiv_2309_13400/RadialHyperbolic.lean) |
| Theorem 1, Eqs. (2.1)–(2.2) (`main.tex:133-167`) | `theorem_one_separable_solution`, `theorem_one_separable_solution_nat`, `theorem_one_linearMap_solution` | [`FirstCase.lean`](Papers/arxiv_2309_13400/FirstCase.lean) |
| Caputo solution, Eqs. (1.1), (2.4)–(2.5) (`main.tex:107-109, 169-182`) | `caputo_mittagLeffler_solution`, `caputo_mittagLeffler_solution_pos`, `caputo_mittagLeffler_solution_upperHalfPlane` | [`FirstCase.lean`](Papers/arxiv_2309_13400/FirstCase.lean) |
| Classical $\beta = 1$, Eqs. (2.6)–(2.7) (`main.tex:183-190`) | `classical_exp_solution` | [`FirstCase.lean`](Papers/arxiv_2309_13400/FirstCase.lean) |
| Laguerre / $C_0$, Eqs. (2.8)–(2.10) (`main.tex:192-206`) | `laguerreDeriv`, `besselCliffordZero`, `eq_c0_literal_disproof`, `eq_c0_literal_counterexample`, `laguerre_besselClifford_neg_solution`, `laguerre_besselClifford_neg_solution_nat`, `laguerre_besselClifford_plus_sign_solution` | [`LaguerreCase.lean`](Papers/arxiv_2309_13400/LaguerreCase.lean) |
| Proposition 1, Eqs. (2.11)–(2.12) (`main.tex:208-218`) | `prop_one_periodic_solution`, `prop_one_periodic_solution_nat`, `prop_one_solution_periodic` | [`FirstCase.lean`](Papers/arxiv_2309_13400/FirstCase.lean) |
| Theorem 2, Eqs. (2.13)–(2.16) (`main.tex:224-265`) | `theorem_two_invariant_subspace_solution`, `theorem_two_linearMap_solution` | [`SecondCase.lean`](Papers/arxiv_2309_13400/SecondCase.lean) |
| Remark on invariant subspace $W^3$ (`main.tex:266-268`) | `hyperbolicInvariantSubspace`, `finrank_hyperbolicInvariantSubspace`, `mul_radialHyperbolicLaplacian_mem_hyperbolicInvariantSubspace`, `theorem_two_invariant_subspace_remark` | [`RadialHyperbolic.lean`](Papers/arxiv_2309_13400/RadialHyperbolic.lean), [`SecondCase.lean`](Papers/arxiv_2309_13400/SecondCase.lean) |
| Classical blow-up solution, Eqs. (2.21)–(2.22) (`main.tex:272-282`) | `classical_second_case_solution`, `classical_second_case_solution_upperHalfPlane` | [`SecondCase.lean`](Papers/arxiv_2309_13400/SecondCase.lean) |

## Formalization Notes

Reference source: Roberto Garra and Francesco Maltese, *"A note on nonlinear diffusive equations on Poincar\'e half plane"*, `arXiv:2309.13400` (`main.tex`).

### 1. Sign Discrepancy in the Laguerre / Bessel–Clifford $C_0$ Specialization (Eq. (2.8), `main.tex:195-205`)

- **Compiled source statement (`main.tex:192-206`)**: Setting the time operator to the Laguerre derivative $\widehat{O}_t = \frac{\partial}{\partial t}\bigl(t \frac{\partial}{\partial t}\bigr)$, the text states that
  $$u(\eta, t) = C_0(t)\sqrt[n]{c_1 \ln\!\left(\tanh\frac{\eta}{2}\right) + c_2}, \qquad C_0(t) = \sum_{k=0}^\infty \frac{t^k}{(k!)^2},$$
  solves the nonlinear diffusion equation with $-u$ reaction term:
  $$\frac{\partial}{\partial t}\left(t \frac{\partial u}{\partial t}\right) = \frac{1}{\sinh \eta}\frac{\partial}{\partial \eta}\left(\sinh \eta\,\frac{\partial u^n}{\partial \eta}\right) - u, \qquad n > 1.$$
- **Statement discrepancy**: Applying Theorem 1 (Section 2.1, Eq. (2.2), `main.tex:139-148`) requires the temporal factor $f(t)$ to satisfy $\widehat{O}_t f(t) = -f(t)$. However, differentiating the power series $C_0(t) = \sum_{k=0}^\infty t^k / (k!)^2 = {}_0F_1(; 1; t)$ shows that
  $$\frac{\mathrm{d}}{\mathrm{d}t}\left(t \frac{\mathrm{d}}{\mathrm{d}t} C_0(t)\right) = \sum_{k=0}^\infty \frac{(k+1)^2}{(k+1)!^2} t^k = +C_0(t)$$
  for all $t \in \mathbb{R}$ (`Papers.arxiv_2309_13400.laguerreDeriv_besselCliffordZero`). Since $\Delta_H(u^n) = 0$ on the spatial profile, the left-hand side evaluates to $+u(\eta, t)$ while the right-hand side evaluates to $-u(\eta, t)$. Because $C_0(t) = I_0(2\sqrt{t}) > 0$ for every $t \ge 0$ (`Papers.arxiv_2309_13400.besselCliffordZero_pos_of_nonneg`), $u(\eta, t) > 0$ and the literal equation fails whenever $t \ge 0$, $n > 1$, $\eta > 0$, and $c_1 \ln(\tanh(\eta / 2)) + c_2 > 0$.
- **Disproof, witness, and non-vacuity (under standard Lean axioms)**:
  - `Papers.arxiv_2309_13400.eq_c0_literal_disproof` in [LaguerreCase.lean](Papers/arxiv_2309_13400/LaguerreCase.lean): proves $\frac{\partial}{\partial t}(t\partial_t u) \neq \Delta_H(u^n) - u$ under all standing hypotheses ($n > 1$, $t \ge 0$, $\eta > 0$, $c_1 \ln(\tanh(\eta / 2)) + c_2 > 0$).
  - `Papers.arxiv_2309_13400.eq_c0_literal_counterexample` in [LaguerreCase.lean](Papers/arxiv_2309_13400/LaguerreCase.lean): concrete counterexample at $n = 2$, $c_1 = 0$, $c_2 = 1$, $\eta = 1$, $t = 0$, where the left-hand side equals $1$ and the right-hand side equals $-1$.
  - `Papers.arxiv_2309_13400.eq_c0_hypotheses_nonvacuous` in [LaguerreCase.lean](Papers/arxiv_2309_13400/LaguerreCase.lean): confirms joint satisfiability of the standing hypotheses.
- **Sharp formalization repairs (in [LaguerreCase.lean](Papers/arxiv_2309_13400/LaguerreCase.lean))**:
  1. **Flipped argument $C_0(-t)$ (`laguerre_besselClifford_neg_solution`, `laguerre_besselClifford_neg_solution_nat`)**: Because $\frac{\mathrm{d}}{\mathrm{d}t}\bigl(t \frac{\mathrm{d}}{\mathrm{d}t} C_0(-t)\bigr) = -C_0(-t)$ (`laguerreDeriv_besselCliffordZero_neg`), replacing $C_0(t)$ with $C_0(-t) = \sum_{k=0}^\infty \frac{(-t)^k}{(k!)^2} = J_0(2\sqrt{t})$ yields an exact positive solution of $\partial_t(t\,\partial_t u) = \Delta_H(u^n) - u$ for all real $n > 1$ on $t \in [0, 1]$ (where $C_0(-t) > 0$ via `besselCliffordZero_neg_pos_of_mem_Icc`) and for all natural $n > 1$ on every $t \in \mathbb{R}$.
  2. **Sign-adjusted reaction term $+u$ (`laguerre_besselClifford_plus_sign_solution`)**: Keeping $C_0(t)$ unflipped solves $\partial_t(t\,\partial_t u) = \Delta_H(u^n) + u$ for all real $n > 1$ and $t \ge 0$.
