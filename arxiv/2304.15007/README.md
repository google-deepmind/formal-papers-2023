# Newton's Second Law as Limit of Variational Problems (`arXiv:2304.15007v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A complete Lean 4 formalization of Edoardo Mainini and Danilo Percivale, *"Newton's second law as limit of variational problems"* (`arXiv:2304.15007v1`, *Advances in Continuous and Discrete Models* (2023), 20:2023), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Mathematical Overview

For a particle of mass $m > 0$ moving in $\mathbb{R}^N$ (`EuclideanSpace ℝ (Fin N)`) with initial position $\mathbf{u}_0 \in \mathbb{R}^N$, initial velocity $\mathbf{v}_0 \in \mathbb{R}^N$, and external forces $\mathbf{f}_h \in L^\infty(\mathbb{R}^+; \mathbb{R}^N)$ ($h \in \mathbb{N}_+$), consider the exponentially weighted second-order variational functionals

$$\mathcal{J}_h(\mathbf{u}) := \frac{m}{2} \int_0^{+\infty} |\mathbf{u}''(t)|^2 e^{-t}\,dt - \frac{1}{h^2} \int_0^{+\infty} \mathbf{f}_h(h^{-1} t)\cdot \mathbf{u}(t)\,e^{-t}\,dt$$

on the admissible class $\mathcal{A} = \{\mathbf{u} \in W^{2,1}_{\mathrm{loc}}(\mathbb{R}^+; \mathbb{R}^N) : e^{-t/2}\mathbf{u}'' \in L^2(\mathbb{R}^+; \mathbb{R}^N)\}$ subject to $\mathbf{u}(0) = \mathbf{u}_0$ and $\mathbf{u}'(0) = h^{-1}\mathbf{v}_0$, together with their time-rescaled counterparts $\overline{\mathbf{y}}_h(t) := \overline{\mathbf{u}}_h(ht)$ minimizing

$$\mathcal{F}_h(\mathbf{y}) := \frac{m}{2 h^2} \int_0^{+\infty} |\mathbf{y}''(t)|^2 e^{-h t}\,dt - \int_0^{+\infty} \mathbf{f}_h(t)\cdot \mathbf{y}(t)\,e^{-h t}\,dt$$

subject to $\mathbf{y}(0) = \mathbf{u}_0$ and $\mathbf{y}'(0) = \mathbf{v}_0$.

The formalization establishes every step of the paper's variational derivation of Newton's second law:

1. **Exponentially weighted Sobolev inequalities (Lemma 2.1, ):** Every $\mathbf{u} \in \mathcal{A}$ satisfies $e^{-t/2}\mathbf{u}, e^{-t/2}\mathbf{u}' \in L^2(\mathbb{R}^+; \mathbb{R}^N)$ with the sharp weighted coercivity estimates (`\eqref{thefirst}`, `\eqref{thesecond}`).
2. **Existence, uniqueness, and time-scaling equivalence (Lemmas 2.2–2.3, `\eqref{pb1}`, ):** By strict convexity and norm coercivity in $L^2(\mathbb{R}^+, e^{-t}\,dt; \mathbb{R}^N)$, $\mathcal{J}_h$ admits a unique minimizer $\overline{\mathbf{u}}_h$, and $\overline{\mathbf{y}}_h(t) := \overline{\mathbf{u}}_h(ht)$ uniquely minimizes $\mathcal{F}_h$.
3. **Euler–Lagrange equation and uniform $W^{2,\infty}$ bounds (Lemma 3.1, ):** Testing the Euler–Lagrange equation (`\eqref{est10}`) against exponentially weighted double primitives and using the weighted $L^1$ decay estimate (`\eqref{est11}`) yields $\|\overline{\mathbf{y}}_h''\|_{L^\infty(\mathbb{R}^+)} \le m^{-1} \|\mathbf{f}_h\|_{L^\infty(\mathbb{R}^+)}$ (`\eqref{est16}`) and equiboundedness in $W^{2,\infty}((0, T); \mathbb{R}^N)$ for every $T > 0$ (`\eqref{est17*}`, `\eqref{est18*}`).
4. **Variational limit to Newton's second law (Theorem 1.1, ):** Whenever $\mathbf{f}_h \rightharpoonup \mathbf{f}$ weakly-$*$ in $L^\infty(\mathbb{R}^+; \mathbb{R}^N)$ as $h \to +\infty$, the Uniform Boundedness Principle (`banach_steinhaus`) and the integrated test identity (`\eqref{ultima}`) imply $\overline{\mathbf{y}}_h \rightharpoonup \overline{\mathbf{y}}$ weakly-$*$ in $W^{2,\infty}((0, T); \mathbb{R}^N)$ for every $T > 0$ (with $\overline{\mathbf{y}}_h \to \overline{\mathbf{y}}$ and $\overline{\mathbf{y}}_h' \to \overline{\mathbf{y}}'$ uniformly on $[0, T]$), where $\overline{\mathbf{y}}$ is the unique solution on $\mathbb{R}^+$ to the Newton Cauchy problem $m\mathbf{y}'' = \mathbf{f}$, $\mathbf{y}(0) = \mathbf{u}_0$, $\mathbf{y}'(0) = \mathbf{v}_0$ (`\eqref{newton0}`).

## Module Structure

| Source Section / Result | Lean Module | Key Declarations |
|---|---|---|
| Section 2, Lemma 2.1 (, `\eqref{thefirst}`, `\eqref{thesecond}`) | [`Papers/arxiv_2304_15007/WeightedSobolev.lean`](Papers/arxiv_2304_15007/WeightedSobolev.lean) | `expWeightMeasure`, `IsW21Loc`, `w21Rep`, `w21FirstDerivRep`, `w21SecondDeriv`, `w21TraceZero`, `w21DerivTraceZero`, `IsAdmissible`, `IsAdmissible.integral_norm_w21FirstDerivRep_sq_mul_exp_le`, `IsAdmissible.integral_norm_w21Rep_sq_mul_exp_le` |
| Section 1–2, variational functionals & admissible sets | [`Papers/arxiv_2304_15007/VariationalDefs.lean`](Papers/arxiv_2304_15007/VariationalDefs.lean) | `rescaledEnergyVal`, `rescaledEnergy`, `admissibleSet`, `physicalEnergyVal`, `physicalEnergy`, `physicalAdmissibleSet` |
| Section 2, Lemmas 2.2–2.3 (`\eqref{pb1}`, ) | [`Papers/arxiv_2304_15007/VariationalProblems.lean`](Papers/arxiv_2304_15007/VariationalProblems.lean) | `rescaledMinimizer`, `existsUnique_rescaledMinimizer`, `physicalMinimizer`, `physicalMinimizer_isMinOn`, `physicalMinimizer_unique` |
| Section 1, Cauchy problem (`\eqref{newton0}`) | [`Papers/arxiv_2304_15007/NewtonCauchy.lean`](Papers/arxiv_2304_15007/NewtonCauchy.lean) | `IsNewtonCauchySolution`, `newtonCauchySolution`, `newtonCauchySolution_isW2InfOn`, `isNewtonCauchySolution_unique`, `existsUnique_newtonCauchySolution` |
| Section 1 & 3, weak-$*$ topologies & Banach–Steinhaus | [`Papers/arxiv_2304_15007/WeakStar.lean`](Papers/arxiv_2304_15007/WeakStar.lean) | `w2InfRepOn`, `w2InfFirstDerivRepOn`, `w2InfSecondDerivOn`, `TendstoWeakStarLInfIoi`, `TendstoWeakStarLInfOn`, `TendstoWeakStarW2InfOn`, `exists_uniform_bound_of_tendstoWeakStarLInfIoi` |
| Section 3, Euler–Lagrange equation (`\eqref{est10}`) | [`Papers/arxiv_2304_15007/EulerLagrange.lean`](Papers/arxiv_2304_15007/EulerLagrange.lean) | `isMinOn_physicalEnergyVal_eulerLagrange`, `physicalMinimizer_eulerLagrange` |
| Section 3, Lemma 3.1 (, `\eqref{est11}`–`\eqref{est18*}`) | [`Papers/arxiv_2304_15007/Equibound.lean`](Papers/arxiv_2304_15007/Equibound.lean) | `integral_norm_doublePrimitive_mul_exp_le`, `physicalMinimizer_secondDeriv_eLpNorm_top_le`, `physicalMinimizer_isW2InfOn`, `norm_w21FirstDerivRep_physicalMinimizer_le`, `norm_physicalMinimizer_le`, `physicalMinimizer_equibounded_W2Inf` |
| Section 3, distributional test identities (`\eqref{ultima}`) | [`Papers/arxiv_2304_15007/TestIdentities.lean`](Papers/arxiv_2304_15007/TestIdentities.lean) | `physicalMinimizer_secondDeriv_test_identity`, `physicalMinimizer_test_identity` |
| Section 3, weak-$*$ second-derivative convergence | [`Papers/arxiv_2304_15007/SecondDerivConvergence.lean`](Papers/arxiv_2304_15007/SecondDerivConvergence.lean) | `physicalMinimizer_secondDeriv_eLpNorm_top_le_inv_mul`, `tendsto_integral_inner_secondDeriv` |
| Section 1 & Section 3, Theorem 1.1 | [`Papers/arxiv_2304_15007/MainTheorem.lean`](Papers/arxiv_2304_15007/MainTheorem.lean) | `tendstoWeakStarW2InfOn_physicalMinimizer`, `newton_second_law_variational_limit`, `newton_second_law_variational_limit_nonempty_witness` |
| Root export module | [`Papers/arxiv_2304_15007/`](Papers/arxiv_2304_15007/) | Imports and re-exports all modules above |

Reusable half-line Sobolev and interval smooth-approximation foundations are factored into `PaperLib/Analysis/Sobolev/ExpWeightMeasure.lean`, `PaperLib/Analysis/Sobolev/HalfLineW21/Basic.lean`, `PaperLib/Analysis/Sobolev/HalfLineW21/Calculus.lean`, and `PaperLib/Analysis/Sobolev/IntervalSmoothApprox.lean`.

## Formalization Notes

None.

## Source & Attribution

- **Title:** Newton's second law as limit of variational problems
- **Authors:** Edoardo Mainini, Danilo Percivale
- **Copyright:** Copyright © 2023 Edoardo Mainini and Danilo Percivale (retained under CC BY 4.0)
- **Source:** [arXiv:2304.15007v1](https://arxiv.org/abs/2304.15007) (`arXiv:2304.15007v1`); published in *Advances in Continuous and Discrete Models* (2023), 20:2023, DOI: [10.1186/s13662-023-03766-4](https://doi.org/10.1186/s13662-023-03766-4)
- **License:** [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties:** In accordance with Section 5 of the CC BY 4.0 license, the original work and this formalization are provided as-is without warranties of any kind.
- **Adaptation Notice:** The Lean 4 formalization files (`Papers/arxiv_2304_15007/` and `Papers/arxiv_2304_15007/*.lean`) and `README.md` are an AI-generated formalization adapted from the source paper above.
- **Non-Endorsement:** Neither Edoardo Mainini nor Danilo Percivale has reviewed or endorsed this Lean 4 formalization.
