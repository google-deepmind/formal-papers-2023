# Exponential Approximation Space Reconstruction WENO Scheme for Dispersive PDEs (`arXiv:2309.09926`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Exponential approximation space reconstruction WENO scheme for dispersive PDEs*
- **Author(s)**: Lavanya V Salian, Samala Rathan
- **Copyright**: Copyright © 2023 Lavanya V Salian, Samala Rathan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.09926 (`arXiv:2309.09926v1`); DOI: https://doi.org/10.1002/mma.9720
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope

All formalization modules live inside `namespace Papers.arxiv_2309_09926` and are verified with
zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), reusing
canonical shared carriers from:

- `PaperLib.NumericalAnalysis.FiniteVolume.WENO` (`wenoZWeight`, `wenoZBlend`,
  `abs_wenoZWeight_sub_linear_le`)
- `PaperLib.NumericalAnalysis.TimeIntegration.RungeKutta` (`shuOsherRK3Tableau`,
  `shuOsherStages`, `shuOsherRK3_strong_stability`, `shuOsherRK3Tableau_isOrderThree`)
- `PaperLib.Analysis.PrioriEstimatesKortewegde.ConservationLaws` (`TauCeti.IsKdVSolution`,
  `TauCeti.kdvSoliton`)
- `PaperLib.NumericalAnalysis.FiniteDifference.Weno` (`NumericalAnalysis.lfFluxPos`,
  `NumericalAnalysis.lfFluxNeg`, `NumericalAnalysis.lfFluxPos_add_lfFluxNeg`)
- `PaperLib.NumericalAnalysis.FiniteDifference.Stencil`
  (`NumericalAnalysis.lagrangeInterpLinearMap`, `NumericalAnalysis.polynomial_eval_add_eq_sum_derivative`)

All theoretical constructions, analytical derivations, theorems (Theorems 4.1 and 4.2, Algorithm 1,
Remarks 4.3–4.6), exact PDE benchmarks (Examples 5.1–5.6), Lipschitz continuity, 2D dimension-by-dimension
extension, Appendix A parameter classifications, and Appendix B matrix equations from
`Dispersive_LR.tex` are formalized in full,
along with compiling counterexamples and repaired statements for eight statement discrepancies
documented in [Formalization Notes](#formalization-notes). Empirical runtime floating-point simulation tables
(Tables 1–5 and Appendix A tables) and simulation plots (Figures 2–13) are numerical experiments rather
than mathematical theorems; the mathematical framework underlying them (discrete $L^\infty$/$L^1$
norms, CFL step bounds, SSP-RK3 stepping, exact benchmark solutions, and rigorous fifth-order
spatial convergence theorems) is verified here.

## Module Overview

Entry module: [`Papers/arxiv_2309_09926/`](Papers/arxiv_2309_09926/).

1. [`MeshAndSpaces.lean`](Papers/arxiv_2309_09926/MeshAndSpaces.lean) — Uniform mesh (`gridNode`, `gridInterface`,
   `gridCell`), triple sliding average `tripleAvg` and conservative third-derivative splitting via
   `secondCentralDiff`, and exponential polynomial spaces `gamma5` and `gamma7`.
2. [`TripleIntegralsHaar.lean`](Papers/arxiv_2309_09926/TripleIntegralsHaar.lean) — Closed-form triple sliding integrals on
   exponential and trigonometric basis functions, complex imaginary-frequency span equivalence,
   Rolle-theoretic Haar non-singularity of `evalMatrix`, and Note 1 counterexamples.
3. [`VandermondeDivDiff.lean`](Papers/arxiv_2309_09926/VandermondeDivDiff.lean) — Generalized undivided differences
   `divDiff3` and `divDiff4`, factorial Vandermonde systems, Taylor convergence (Theorem 4.1), and
   $\mathcal{O}(\Delta x^6)$ expansions.
4. [`SmoothnessWeights.lean`](Papers/arxiv_2309_09926/SmoothnessWeights.lean) — $L^1$ smoothness indicators `betaIndicator`
   and `zetaIndicator`, nonlinear WENO-E weights `wenoEWeight`, Notes 4–5 disproofs and repairs,
   Theorem 4.2 ($\omega_m - d_m = \mathcal{O}(\Delta x^3)$ unconditionally for $C^5$ functions),
   critical-point witness $x^6$, and WENO-Z ideal weights `wenoZIdealWeights`.
5. [`DispersivePDEs.lean`](Papers/arxiv_2309_09926/DispersivePDEs.lean) — 1D/2D prototype dispersive PDEs, KdV and
   Rosenau–Hyman $K(n,n)$ predicates, method-of-lines `molSemidiscreteRhs`, SSP-RK3 time stepper
   `sspRk3Step` (with order-3 and convex-combination stability bridges), CFL time-step bound,
   discrete $L^\infty$/$L^1$ norms, and Appendix A tension categories.
6. [`LinearKdVBenchmarks.lean`](Papers/arxiv_2309_09926/LinearKdVBenchmarks.lean) — Analytical PDE verifications,
   periodicity, decay, and continuity/discontinuity results for Examples 5.1–5.4.
7. [`CompactonBenchmarks.lean`](Papers/arxiv_2309_09926/CompactonBenchmarks.lean) — Rosenau–Hyman $K(2,2)$ and $K(3,3)$
   compacton solutions, edge non-differentiability, split/collision initial data, dispersion
   relations, and Note 7 speed correction (Examples 5.5–5.6).
8. [`FluxSystems.lean`](Papers/arxiv_2309_09926/FluxSystems.lean) — $7 \times 7$ and $5 \times 5$ collocation matrices,
   exact flux coefficient solvers `fluxCoeffs7` and `fluxCoeffs5`, exact reproduction on
   `gamma7`/`gamma5`, partition-of-unity sum, scaling, and Note 6 Appendix B repair.
9. [`FluxAsymptotics.lean`](Papers/arxiv_2309_09926/FluxAsymptotics.lean) — Eighth- and sixth-order Taylor expansions of
   `fluxCoeffs7` and `fluxCoeffs5`, $\lambda \to 0$ polynomial WENO-Z limits, and Note 2 sign
   corrections.
10. [`ShiftedIndicators.lean`](Papers/arxiv_2309_09926/ShiftedIndicators.lean) — Shifted-interface undivided difference
    and weight asymptotics, monotone–antitone dispersion flux splitting via `lfFluxPos`/`lfFluxNeg`,
    univariate Jiang–Shu indicator and parameterized WENO-Z weights `wenoZSchemeWeight`, and
    Algorithm 1 uniform step and final-time clamping.
11. [`IdealWeights.lean`](Papers/arxiv_2309_09926/IdealWeights.lean) — Exponential ideal weights `idealWeights`, exact
    stencil decomposition `gHat7_eq_sum_idealWeights_mul_gHat5`, Remark 4.3 polynomial limit
    identity, sixth-order asymptotics, and eventual simplex positivity.
12. [`FluxTruncation.lean`](Papers/arxiv_2309_09926/FluxTruncation.lean) — Local conservative derivative bridge, eighth-order
    central-difference Taylor expansions, seventh-/fifth-order truncation expansions for `gHat7`
    and `gHat5`, and $\mathcal{O}(\Delta x^5)$ smoothness indicator bounds on `tripleAvg Δx h`.
13. [`ConvectionWenoZ.lean`](Papers/arxiv_2309_09926/ConvectionWenoZ.lean) — Remark 4.3 five-point Lagrange substencil
    interpolants `wenoZSubstencilPoly`, polynomial WENO-Z dispersion flux `wenoZDispersionFluxHalf`,
    and Remark 4.4 / Algorithm 1 Step 2(b) fifth-order WENO-Z convection flux `weno5ConvLFHalf` with
    fifth-order spatial convergence `weno5ConvOp_isBigO`.
14. [`WenoEScheme.lean`](Papers/arxiv_2309_09926/WenoEScheme.lean) — Full conservative WENO-E dispersive flux
    `wenoEFluxHalf` (unified on the 7-point stencil via `wenoEFluxHalfStencil`), wired MOL
    semidiscretization `wenoESemidiscreteRhs`, sign-flip and mirror symmetries, fifth-order spatial
    convergence (`wenoEDispersionOp_tripleAvg_isBigO`, `wenoEDispersionOp_direct_isBigO`,
    `wenoESemidiscreteRhs_isBigO`), Remark 4.3 $\lambda \to 0$ flux convergence, Note 3
    counterexamples, and end-to-end 1D instantiations on Airy, KdV soliton, and $K(2,2)$ compacton
    PDEs.
15. [`WenoE2DAndLipschitz.lean`](Papers/arxiv_2309_09926/WenoE2DAndLipschitz.lean) — Global and local bounded-ball
    Lipschitz continuity of the 7-point dispersion fluxes (including coordinatewise argument bounds),
    Note 8 variable-count and constant-consistency proof, dimension-by-dimension 2D WENO-E
    operator `wenoEDispersionOp2D` and `wenoESemidiscreteRhs2D` (Remark 4.6), anisotropic and
    isotropic fifth-order spatial convergence, and end-to-end Example 5.2 (`airySol2D`) verification.

## Formalization Notes

Formalization notes documenting mathematical and typographical discrepancies found between the
compiled preprint `Dispersive_LR.tex`
(`arXiv:2309.09926`) and the formalized results in `Papers.arxiv_2309_09926`. Each item is
accompanied by compiling counterexamples and repaired theorems verified under standard Lean axioms.

1. **Extended Tchebysheff / non-singularity conditions for $\Gamma_7$ and $\Gamma_5$ (Section 2.2, Equations (2.9)–(2.13); `Dispersive_LR.tex`, lines 227, 234–237, 251)**
   - **Printed statement**: Equations (2.9)–(2.13) allow $\lambda \in \mathbb{R}$ or $\lambda \in i\mathbb{R}$ without restricting $\lambda \neq 0$ or the stencil span, and assert globally on $\mathbb{R}$ that $\Gamma_7$ and $\Gamma_5$ form extended Tchebysheff systems with nonsingular evaluation matrices on every stencil.
   - **Formalization note & counterexamples**:
     - When $\lambda = 0$, the basis elements $1$ and $e^{\lambda x}$ coincide, making the evaluation matrices of both $\Gamma_5$ (`det_evalMatrix_expBasis5_zero_of_lam_zero`) and $\Gamma_7$ (`det_evalMatrix_expBasis7_zero_of_lam_zero`) singular on every stencil.
     - For real $\lambda \neq 0$ without a stencil-span bound, $\Gamma_7$ can fail unisolvency on strictly increasing stencils: at $\lambda = \pi$ and $s_i = i - 2$, $\sin(\lambda s_i) = 0$ at all seven points (`det_evalMatrix_expBasis7_zero_of_sin_vanish` in `TripleIntegralsHaar.lean`).
     - For purely imaginary $\lambda = i$ in the five-point complex space, on $s_i = (i - 2) \cdot 2\pi$, $e^{\pm i s_i} = 1$ at every node, making the complex evaluation matrix singular (`det_evalMatrix_cexpBasis5_zero_of_imaginary_period` in `TripleIntegralsHaar.lean`).
   - **Repaired formulation**: `det_evalMatrix_expBasis5_ne_zero` holds on all strictly monotone stencils whenever $\lambda \in \mathbb{R} \setminus \{0\}$, and `det_evalMatrix_expBasis7_ne_zero` holds on strictly monotone stencils satisfying $|\lambda|(s_6 - s_0) \le \pi$ (sufficient for uniform meshes with $|\lambda \Delta x| \le \pi / 6$).

2. **Sign typos in the 7-point flux coefficient expansions (Section 3.1, Equation (3.6) and the following display; `Dispersive_LR.tex`, lines 288–300)**
   - **Printed statement**: Equation (3.6) (lines 288 and 290) and the following expanded display (lines 298–299) print $C_3 = -\frac{23}{12} - \frac{65\lambda^4 \Delta x^4}{9072} + \mathcal{O}(\Delta x^8)$ and $C_6 = -\frac{7}{120} + \frac{103\lambda^4 \Delta x^4}{113400} + \mathcal{O}(\Delta x^8)$.
   - **Formalization note & counterexample**: Using these printed signs (`printedFluxCoeffs7Approx`) fails zero-sum consistency at $\lambda \Delta x = 0$ ($\sum_{j=0}^6 C_j^{\mathrm{printed}}(0) = -7/60 \neq 0$) and fails $\mathcal{O}(z^8)$ accuracy at both $j = 3$ and $j = 6$ (`fluxCoeffs7_erratum2` in `FluxAsymptotics.lean`).
   - **Repaired formulation**: Exact solution of the collocation system gives $+\frac{65\lambda^4 \Delta x^4}{9072}$ in $C_3$ and $+\frac{7}{120}$ in $C_6$ (`fluxCoeffs7Approx`), satisfying `sum_fluxCoeffs7` ($\sum_j C_j = 0$) and eighth-order asymptotics (`fluxCoeffs7_taylor8`).

3. **Interface indexing, error factorization, and $\mathcal{O}(\Delta x^2)$ necessity in Section 3.3 (Equations (3.19) and (3.23)–(3.25); `Dispersive_LR.tex`, lines 475, 501, 505–511)**
   - **Printed statements & formalization notes**:
     - Equation (3.19) (line 475) writes $\hat{G}_{i \pm 1/2} = \sum_{m=0}^2 \omega_m^\pm \hat{G}_{i + 1/2}^{(m)}$ with index $i + 1/2$ on the right-hand side for both signs; evaluating at $0$ versus $-\Delta x$ yields distinct fluxes ($3 \neq -3$ in the WENO-Z limit, and strict inequality for exponential averages of $e^{\lambda t}$: `wenoEFlux_gnw_erratum3` in `WenoEScheme.lean`).
     - Equation (3.24) (line 501) factors a common $\mathcal{O}(\Delta x^3)$ out of $\sum_m (\omega_m^+ - d_m) - \sum_m (\omega_m^- - d_m)$ and writes $\Delta x^2 \sum_m \mathcal{B}_m (\omega_m^+ - \omega_m^-)$; for $h(x) = x^6 / 720$, $\omega^+ = (0,0,1)$, and $\omega^- = (1,0,0)$, both normalized sums vanish and $\mathcal{B}_m = 0$ for all $m$, yet the divided difference retains a nonzero $\frac{3}{8}\Delta x^3$ error term (`wenoEWeighted_remainder_erratum3`).
     - Equation (3.25) (lines 505–511) states $\omega_m^\pm - d_m = \mathcal{O}(\Delta x^2)$ as a necessary condition for fifth-order convergence, whereas $\omega_m(\lambda,\Delta x) = d_m(\lambda,\Delta x) + \Delta x \cdot (1, 0, -1)_m$ violates $\mathcal{O}(\Delta x^2)$ on $m \in \{0, 2\}$ while still achieving unconditional $\mathcal{O}(\Delta x^5)$ convergence for all $h \in C^8$ (`fifthOrder_without_sq_weight_rate_erratum3`).
   - **Repaired formulation**: Using separate $\mathcal{O}(\Delta x^6)$ expansions at $i+1/2$ and $i-1/2$ together with the sufficient rate $\omega_m^\pm - d_m = \mathcal{O}(\Delta x^3)$ yields full fifth-order convergence (`wenoEDispersionOp_tripleAvg_isBigO` and `wenoEDispersionOp_direct_isBigO`).

4. **Sign assumptions in smoothness indicator Taylor expansions (`Dispersive_LR.tex`, lines 580–585)**
   - **Printed statement**: Lines 580–583 state $\beta_0 = |g^{(3)}|\Delta x^3 + |g^{(4)}|\Delta x^4 - \frac{3}{8}|g^{(5)}|\Delta x^5 + \frac{7}{24}|g^{(6)}|\Delta x^6 - \frac{187}{1920}|g^{(7)}|\Delta x^7 + \mathcal{O}(\Delta x^8)$ (and similarly for $\beta_1, \beta_2, \zeta$) unconditionally for smooth $g$.
   - **Formalization note & counterexamples**:
     - For $F(x) = x^5 / 120$ at $x_0 = 0, \Delta x = 1$, the printed formula evaluates to $-3/8 < 0$ whereas $\beta_0 = 5/8 > 0$ and $\zeta = 7/4 \neq 1$ (`betaIndicator_zero_pow5_counterexample` in `SmoothnessWeights.lean`).
     - For $F(x) = x^3/6 - x^4/24 + x^5/120$ at $x_0 = 0, \Delta x = 1/10$, opposite signs of $F^{(3)}(0)$ and $F^{(4)}(0)$ falsify the printed $\beta_0$ formula (`betaIndicator_zero_mixedSigns_counterexample`).
   - **Repaired formulation**: Under a shared strict sign hypothesis on $F^{(3)}, \dots, F^{(7)}$, lines 580–582 hold to $\mathcal{O}(\Delta x^8)$ on $\mathcal{N}_>(0)$ (`betaIndicator_sub_betaExpr_isBigO_pow_eight`) and line 583 holds to $\mathcal{O}(\Delta x^9)$ (`zetaIndicator_sub_asymp_isBigO_pow_nine`). Moreover, the weaker bound $\zeta = \mathcal{O}(\Delta x^5)$ holds unconditionally for every $F \in C^5$ (`zetaIndicator_isBigO_pow_five`).

5. **Branch omissions and $d_m \leftrightarrow \omega_m$ swap in nonlinear weight proof (`Dispersive_LR.tex`, lines 588–595)**
   - **Printed statement**: Lines 588–591 only analyze the cases $g^+_{xxx} \neq 0$ and $g^+_{xxx} = 0, g^+_{xxxx} \neq 0$ (omitting higher critical points where both third and fourth derivatives vanish), and line 595 writes $d_m = \frac{1}{1 + \zeta/(\beta_m + \Delta x^2)} \omega_m (1 + \mathcal{O}(\Delta x^3)) \sum_{m=0}^2 d_m$ with $d_m$ and $\omega_m$ interchanged.
   - **Repaired formulation**: `wenoEWeight_sub_linear_isBigO` (`SmoothnessWeights.lean`) establishes $\omega_m - d_m = \mathcal{O}(\Delta x^3)$ unconditionally for all $F \in C^5$ using $\zeta = \mathcal{O}(\Delta x^5)$ and `NumericalAnalysis.FiniteVolume.abs_wenoZWeight_sub_linear_le`, including critical points where derivatives up to order 5 vanish (`criticalPoint_pow6_iteratedDeriv`, `wenoEWeight_pow6_sub_linear_isBigO`).

6. **Matrix entry typo in Appendix B (`Dispersive_LR.tex`, line 1401, row 5, column 4)**
   - **Printed statement**: For row $x = 2\Delta x$, the $(5,4)$ entry prints $-\frac{4e^{2\lambda\Delta x}\sinh(2\lambda\Delta x / 2)}{\lambda^3\Delta x^3} + \frac{4e^{2\lambda\Delta x}\cosh(2\lambda\Delta x)\sinh(\lambda\Delta x / 2)}{\lambda^3\Delta x^3}$.
   - **Formalization note & counterexample**: By Equation (3.4) (line 274), the $\sinh$ and $\cosh$ arguments should be $\lambda\Delta x/2$ and $\lambda\Delta x$. At $\lambda = 2\log 2, \Delta x = 1$, the printed entry evaluates to $(531/2)/\lambda^3$ whereas the true triple average of $e^{\lambda\theta}$ equals $54/\lambda^3$ (`appendixBMatrix_erratum6` in `FluxSystems.lean`).
   - **Repaired formulation**: `repairedAppendixBMatrix_eq_fluxMatrix7` proves equality with `fluxMatrix7` for all $\lambda \neq 0, \Delta x \neq 0$.

7. **Compacton wave speeds vs. initial centers in Example 5.6 (`Dispersive_LR.tex`, line 1245)**
   - **Printed statement**: For the three colliding $K(3,3)$ compactons with initial amplitudes $\sqrt{3}, 3/2, \sqrt{3/2}$ centered at $x_0 = 10, 25, 40$, line 1245 describes them as "three compactons with different speeds ($c = 10, 25, 40$)", conflating the initial centers $x_0$ with the propagation speeds.
   - **Formalization note & counterexample**: By `travelingCosK33_pde_iff` (`CompactonBenchmarks.lean`), a traveling cosine wave $A\cos((x - x_0 - ct)/3)$ solves $u_t + (u^3)_x + (u^3)_{xxx} = 0$ if and only if $c = 2A^2/3$. Thus the true speeds are $c = 2, 3/2, 1$, whereas $c = 10, 25, 40$ fail the PDE on each compacton's interior at $t = 0$ (`compactonK33Collision_erratum7`).

8. **Variable count and constant-state consistency for the numerical dispersion flux (`Dispersive_LR.tex`, line 184)**
   - **Printed statement**: Line 184 states that $\hat{G}_{i+1/2} = \hat{G}(u_{i-r},\dots,u_{i+s})$ depends on $(r+s)$ variables and is consistent with the physical flux $\hat{G}(u,\dots,u) = g(u)$.
   - **Formalization note & counterexample**: For $r = 2, s = 4$, the discrete stencil $\{u_{i-2},\dots,u_{i+4}\}$ has $r + s + 1 = 7$ variables rather than $r + s = 6$. Moreover, because $(\hat{G}_{i+1/2} - \hat{G}_{i-1/2})/\Delta x^3$ approximates $g(u)_{xxx}$ (Equations (2.3) and (2.6)), a constant state $u_k \equiv u$ yields $G \equiv 0$, forcing $\hat{G}(u,\dots,u) = 0$ rather than $g(u)$ (`wenoEFlux_consistency_erratum8` in `WenoE2DAndLipschitz.lean`, falsifying $\hat{G}(u,\dots,u) = g(u)$ whenever $g(u) \neq 0$, e.g. $g = \mathrm{id}, u = 1$).
   - **Repaired formulation**: Formulated on the 7-variable stencil `Fin 7 → ℝ` (`wenoEFluxHalfStencil`), satisfying constant-state annihilation $\hat{G}(c,\dots,c) = 0$ (`wenoEFluxHalfStencil_const`, `wenoEFluxSplitHalfGrid_const`) and local Lipschitz continuity in each of the seven arguments (`lipschitzOnWith_wenoEFluxHalfStencil`, `lipschitzOnWith_wenoEFluxHalfStencil_update`).
