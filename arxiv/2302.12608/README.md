# Formalization of `arXiv:2302.12608v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Roman Cherniha, *Comments on the paper "Solutions of Multitime Reaction-Diffusion PDE"* (`arXiv:2302.12608v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Comments on the paper "Solutions of Multitime Reaction-Diffusion PDE"*
- **Author(s)**: Roman Cherniha
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2302.12608 (`arXiv:2302.12608v1`); arXiv math.AP (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

Every formalizable mathematical definition, coordinate reduction, symmetry property, method-of-differential-constraints theorem, exact solution family, and Appendix two-time construction in `arXiv:2302.12608v1` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Canonical carriers**: Multitime domains are modeled on `TauCeti.CoordinateSpace m` (`EuclideanSpace ℝ (Fin m)`), first-order multitime partial derivatives on `TauCeti.coordinateDeriv`, and spatial jets $(u, \partial_x u, \dots, \partial_x^{n-1} u)$ via Mathlib's `iteratedDeriv` on `TauCeti.CoordinateSpace n`.
- **Canonical time reductions (Section 1 & Appendix)**:
  - General invertible differentiable time transformations $\tau = H(t)$ solving the decoupled linear transport system $\sum_{i=1}^m h^i(t)\,\partial_{t^i} H^j(t) = 1$, establishing two-way equivalence between variable-coefficient multitime reaction-diffusion-convection PDEs (and linear transport constraints) and their canonical constant-coefficient counterparts.
  - Separable antiderivative transformations $\tau^i = \int_{t_0^i}^{t^i} (h^i(s))^{-1}\,ds$ for nonvanishing continuous $h^i(t^i)$, including image openness and two-way equivalence for all four equations.
  - Two-time ($m = 2$) first-integral transformations $H^j(t) = H_0(t) + W^j(I(t))$ built from a unit-transport particular solution $H_0$ (including the characteristic-curve antiderivative construction $H_0(t) = F(t^1, I(t))$) and a first integral $I$ of $dt^1 / h^1(t) = dt^2 / h^2(t)$, together with characteristic-curve differentiation, the sharp Jacobian determinant non-degeneracy criterion $\det(\partial_{t^i} H^j) = ((W^2)'(I) - (W^1)'(I))\det(\partial_{t^i} H_0, \partial_{t^i} I)$, concrete logarithmic witnesses, and counterexamples to the Appendix linear-independence remark (see `## Formalization Notes`).
- **Method of differential constraints (Section 1)**:
  - Characteristic invariants $\omega_j = \tau^m - \tau^j$ ($j = 1, \dots, m - 1$), hyperplane section `charLift`, and final-time projection $\tau^m$, showing that $\tau^m$ solves $\sum_{i=1}^m \partial_{\tau^i} v = 1$ and every differentiable $\psi(\omega_1, \dots, \omega_{m-1})$ solves $\sum_{i=1}^m \partial_{\tau^i} w = 0$.
  - Moving-frame spatial-shift equivalence $u(\tau, x) = \phi(\tau, x + c(\tau))$ whenever $\sum_{i=1}^m \partial_{\tau^i} c(\tau) = k$, recovering Proposition 1 ($c(\tau) = k v(\tau) + P_1(\tau)$) and its two-way converse, the reduction of Proposition 2, the moving-frame rewrite $y = x + k\tau^m$, the two-way method-of-differential-constraints characterization via the reduced ODE $\mu Y^{(n)}(y) - k Y'(y) + f(Y, \dots, Y^{(n-1)}) = 0$, the exact solution families $u(\tau, x) = \psi(\omega_1, \dots, \omega_{m-1}, x + k\tau^m)$ and $u(\tau, x) = \phi(\tau, x + k\tau^m + P(\omega_1, \dots, \omega_{m-1}))$, and $m = 1$ traveling-wave reductions.
- **Multitime Huxley & FitzHugh–Nagumo equations (Section 2)**:
  - Two-way logarithmic reduction $\tau^i = \ln t^i$ on the positive orthant $t^i > 0$ and scaling reduction $u_* = (a/b) u$, $x_* = (|b|/\sqrt{\mu a}) x$, $\tau_*^i = (b^2/a) \tau^i$ ($\mu > 0$, $a > 0$, $b \neq 0$) to the normalized multitime Huxley PDE $\sum_{i=1}^m \partial_{\tau^i} u = \partial_x^2 u - u^3 + u^2$ (the $\delta = 0$ specialization of the FitzHugh–Nagumo equation), together with their composed two-way equivalence.
  - Spacetime translation and spatial reflection symmetry $u(\tau + \tau_0, \varepsilon x + x_0)$ ($\varepsilon^2 = 1$).
  - Exact multitime rational and logistic solutions parameterized by an arbitrary differentiable $P(\omega_1, \dots, \omega_{m-1})$, pullbacks to the original variable-coefficient PDE, $m = 1$ specializations (including global boundedness $0 < u < 1$ for $C > 0$), $\tanh$ / $\coth$ traveling-front identities (see `## Formalization Notes`), and non-degenerate witnesses.

## Formalization Notes

1. **Constant-scaling factor in the 1D traveling-front parameterization (`main.tex:293–297`, `arXiv:2302.12608v1`)**:
   - Starting from $u = \bigl(1 + C \exp(x/\sqrt{2} - \tau/2)\bigr)^{-1}$, the text sets $C = e^{x_0} > 0$ and writes
     $$u = \frac{1}{2}\Bigl(1 + \tanh\Bigl(\frac{-\sqrt{2}}{4}(x + x_0) + \frac{1}{4}\tau\Bigr)\Bigr)$$
     (and similarly with $\coth$ for $C < 0$).
   - Substituting $C = e^{x_0}$ into `\label{2-10}` yields $C \exp(x/\sqrt{2} - \tau/2) = \exp\bigl((x + \sqrt{2}\,x_0)/\sqrt{2} - \tau/2\bigr)$, so the spatial shift inside `\label{2-11}` is $x + \sqrt{2}\,x_0$ rather than $x + x_0$. At $x_0 = 1$, $\tau = 0$, $x = 0$, the left-hand side of `\label{2-10}` is $(1 + e)^{-1}$ whereas the right-hand side of `\label{2-11}` is $\frac{1}{2}\bigl(1 + \tanh(-\sqrt{2}/4)\bigr) = (1 + e^{1/\sqrt{2}})^{-1} \neq (1 + e)^{-1}$; this is formalized in `Papers.arxiv_2302_12608.huxleyLogisticSol1D_exp_counterexample` and `Papers.arxiv_2302_12608.not_forall_huxleyLogisticSol1D_exp_eq_tanh`.
   - Sharp repairs: keeping the spatial shift $x + x_0$ holds for $C = \pm e^{x_0/\sqrt{2}}$ (`Papers.arxiv_2302_12608.huxleyLogisticSol1D_eq_tanh`, `Papers.arxiv_2302_12608.huxleyLogisticSol1D_eq_coth`), while keeping $C = \pm e^{x_0}$ yields the spatial shift $x + \sqrt{2}\,x_0$ (`Papers.arxiv_2302_12608.huxleyLogisticSol1D_exp_eq_tanh`, `Papers.arxiv_2302_12608.huxleyLogisticSol1D_neg_exp_eq_coth`).
2. **Non-degeneracy condition for the Appendix two-time transformation (`main.tex:349–350`, `arXiv:2302.12608v1`)**:
   - The Appendix states that for $H^j(t) = H_0(t) + W^j(I(t))$ ($j = 1, 2$), the functions $W^1$ and $W^2$ should be linearly independent, "otherwise a degenerate transformation is obtained."
   - By the exact Jacobian identity (`Papers.arxiv_2302_12608.twoTimeFirstIntegralMap_jacobianDet`, `Papers.arxiv_2302_12608.twoTimeFirstIntegralMap_jacobianDet_ne_zero_iff`), local non-degeneracy at $t$ is governed by $(W^2)'(I(t)) - (W^1)'(I(t)) \neq 0$ (together with linear independence of $\nabla H_0(t)$ and $\nabla I(t)$), rather than linear independence of $W^1$ and $W^2$. In particular, on the positive quadrant for $h^i(t) = t^i$ with $H_0(t) = \ln t^1$ and $I(t) = \ln t^2 - \ln t^1$:
     - the nonzero linearly dependent pair $W^1(z) = z$, $W^2(z) = 2z$ yields a non-degenerate transformation with Jacobian determinant $(t^1 t^2)^{-1} \neq 0$ (`Papers.arxiv_2302_12608.twoTimeFirstIntegralMap_linDep_nondegenerate_counterexample`); and
     - the linearly independent pair $W^1(z) = z$, $W^2(z) = z + 1$ yields a degenerate transformation with identically zero Jacobian determinant (`Papers.arxiv_2302_12608.twoTimeFirstIntegralMap_linIndep_degenerate_counterexample`).

## Section-to-Module Map

| Source section & equations | Lean module | Main declarations |
| :--- | :--- | :--- |
| Root export | `Papers/arxiv_2302_12608/` | Re-exports all modules in `Papers.arxiv_2302_12608` |
| Section 1 | `Papers/arxiv_2302_12608/Operators.lean` | `spatialJet`, `multitimeTransportOp`, `canonicalMultitimeOp` |
| Section 1 (`\label{1}`–`\label{5}`) | `Papers/arxiv_2302_12608/Predicates.lean` | `IsMultitimeRDSolOn`, `IsCanonicalRDSolOn`, `IsConvectiveRDSolOn`, `IsHomogTransportSolOn`, `IsUnitTransportSolOn`, `IsReductionODESolOn` |
| Section 1 & Appendix (`\label{A-1}`–`\label{A-5}`) | `Papers/arxiv_2302_12608/TimeReduction.lean` | `isMultitimeRDSolOn_comp_timeMap_iff`, `integralTimeMap`, `isMultitimeRDSolOn_comp_integralTimeMap_iff`, `isMultitimeHomogTransportSolOn_comp_integralTimeMap_iff`, `isMultitimeUnitTransportSolOn_comp_integralTimeMap_iff`, `twoTimeFirstIntegralMap`, `isMultitimeUnitTransportSolOn_of_firstIntegral_antideriv`, `hasDerivAt_comp_characteristicCurve`, `twoTimeFirstIntegralMap_jacobianDet_ne_zero_iff`, `twoTimeFirstIntegralMap_log_witness`, `twoTimeFirstIntegralMap_linDep_nondegenerate_counterexample`, `twoTimeFirstIntegralMap_linIndep_degenerate_counterexample` |
| Section 1 | `Papers/arxiv_2302_12608/Characteristics.lean` | `lastTime`, `charCoords`, `charLift`, `charLift_charCoords`, `isUnitTransportSol_lastTime`, `isHomogTransportSol_comp_charCoords`, `canonicalMultitimeOp_comp_spatialShift` |
| Section 1 (`\label{6}`–`\label{12}`) | `Papers/arxiv_2302_12608/DifferentialConstraints.lean` | `isCanonicalRDSolOn_propositionOne_iff`, `isCanonicalRDSolOn_movingFrame_iff`, `isConvectiveRDSolOn_of_reductionODE`, `isConvectiveRDSolOn_of_reductionODE_iff`, `isCanonicalRDSolOn_methodOfConstraints_iff`, `isCanonicalRDSolOn_generalizedShift_iff`, `isCanonicalRDSolOn_propositionTwo_to_generalizedShift` |
| Section 2 (`\label{2-1}`–`\label{2-6}`) | `Papers/arxiv_2302_12608/HuxleyReduction.lean` | `isMultitimeHuxleySolOn_logTimeMap_iff`, `isCanonicalRDSolOn_huxleyScaleSol_iff`, `isMultitimeHuxleySolOn_reduce_std_iff`, `fitzHughNagumoReaction_zero`, `isCanonicalRDSolOn_huxleySymmetry_iff` |
| Section 2 (`\label{2-7}`–`\label{2-11}`) | `Papers/arxiv_2302_12608/HuxleySolutions.lean` | `isCanonicalRDSolOn_huxleyRationalSol`, `isCanonicalRDSolOn_huxleyLogisticSol`, `huxleyLogisticSol1D_mem_Ioo`, `isCanonicalRDSol_huxleyLogisticSol1D_of_pos`, `huxleyLogisticSol1D_eq_tanh`, `huxleyLogisticSol1D_exp_eq_tanh`, `huxleyLogisticSol1D_eq_coth`, `huxleyLogisticSol1D_exp_counterexample`, `not_forall_huxleyLogisticSol1D_exp_eq_tanh`, `isMultitimeHuxleySolOn_rational_pullback`, `isMultitimeHuxleySolOn_logistic_pullback`, `nonempty_multitimeHuxleySol_witness` |

## Building

```bash
lake build
```
