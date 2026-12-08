# An explicit Fourier-Klibanov method for an age-dependent tumor growth model of Gompertz type

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical model, Fourier–Klibanov basis construction, characteristic finite difference discretization, and discrete $2$-norm boundedness and stability analysis in Ngoc and Khoa (`arXiv:2304.13177`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All references below are to `prob.tex` (`arXiv:2304.13177`, submitted 2023-04-25). Compiling Lean counterexamples on genuine carriers for the quantitative discrepancies are located in `Papers/arxiv_2304_13177/ErrataCounterexamples.lean`.

### 1. Omitted $e^{\mathfrak{K}/\mathrm{d}}$ Factor in the Transformed Gompertz Reaction Term (Section 2.1, Eq. (2.3))

- **Source location**: `prob.tex`, Section 2.1, Eq. (2.3) (line 244), propagating to lines 251–253, Eq. (2.4) (line 259), Eq. (2.6) (line 314), Eq. (2.7) (line 324), and line 365.
- **Note**: Substituting $u = e^{\mathfrak{K}/\mathrm{d}} e^{\Pi(a) v}$ (line 235) into the Gompertz reaction term $\rho u \ln(u / e^{\mathfrak{K}/\mathrm{d}})$ yields
  $$\rho u \ln\left(\frac{u}{e^{\mathfrak{K}/\mathrm{d}}}\right) = \rho e^{\mathfrak{K}/\mathrm{d}} \Pi(a) e^{\Pi(a) v} v,$$
  whereas Eq. (2.3) omits the leading factor $e^{\mathfrak{K}/\mathrm{d}}$ and writes $\rho e^{\Pi(a) v} \ln(e^{\Pi(a) v}) = \rho e^{\Pi(a) v} \Pi(a) v$. Dividing by the common prefactor $e^{\mathfrak{K}/\mathrm{d}} \Pi(a) e^{\Pi(a) v}$ then produces the effective linear coefficient $\mu(a) - \rho e^{-\mathfrak{K}/\mathrm{d}}$ instead of $\mu(a) - \rho$.
- **Counterexample**: At $\mathfrak{K} = \mathrm{d} = \rho = \Pi(a) = v = 1$ (so $u = e^2 > 0$), the exact Gompertz reaction term equals $e^2$, whereas the displayed expression in Eq. (2.3) equals $e$ (`eq_2_4_missing_exp_counterexample` in `Papers/arxiv_2304_13177/ErrataCounterexamples.lean`).
- **Formalized statement**: Both the exact identity (`gompertz_reaction_exact`, `gompertz_transformed_pde_exact`) and the auxiliary third-order PDE parameterized by an arbitrary effective rate `ρ_eff` (`hasDerivAt_auxiliary_third_order_pde`, covering both $\rho_{\mathrm{eff}} = \rho$ and $\rho_{\mathrm{eff}} = \rho e^{-\mathfrak{K}/\mathrm{d}}$) are proved in `Papers/arxiv_2304_13177/GompertzTransformation.lean`.

### 2. Degree of the Polynomial Factor $P_n(x)$ in the Fourier–Klibanov Basis (Section 2.2, Line 276)

- **Source location**: `prob.tex`, Section 2.2, line 276.
- **Note**: Starting from the $1$-indexed generating functions $\varphi_n(x) = x^{n-1} e^x$ for $n \in \mathbb{N}^* = \{1, 2, \dots\}$ (lines 269–271), Gram–Schmidt orthonormalization produces $\Psi_n(x) = P_n(x) e^x$, where $P_n$ is a linear combination of $\{1, x, \dots, x^{n-1}\}$ with nonzero $x^{n-1}$-coefficient. Thus $\deg P_n = n - 1$, rather than degree $n$ as stated on line 276.
- **Counterexample**: For $1$-indexed $n = 1$ ($0$-indexed index `0`) on $(-\ell, \ell) = (-1, 1)$, $P_1(x)$ is a nonzero constant polynomial of degree $0 \ne 1$ (`fkPoly_degree_counterexample` in `Papers/arxiv_2304_13177/ErrataCounterexamples.lean`).
- **Formalized statement**: `fkPoly_natDegree` in `Papers/arxiv_2304_13177/FourierKlibanovBasis.lean` proves `(fkPoly ℓ n).natDegree = n` in $0$-indexed notation (equivalently $\deg P_n = n - 1$ for $1$-indexed $n \ge 1$).

### 3. Time-Axis Boundary Bound Typo in Theorem 1 (Section 3, Line 430)

- **Source location**: `prob.tex`, Section 3, Theorem 1, Eq. (3.5) (line 430).
- **Note**: Line 430 prints the two initial/boundary assumptions as $\max_{j \ge 0} |V_j^0|_2 \le C$ and $\max_{i \ge 0} |V_i^0|_2 \le C$, repeating the age-axis grid $V_j^0$ instead of the time-axis grid $V_0^i$ required in the $i \ge j$ unrolling estimate Eq. (3.9) (line 457, which uses $|V_0^{i-j}|_2 \le C$).
- **Formalized statement**: `uniform_discrete_bound` in `Papers/arxiv_2304_13177/StabilityAnalysis.lean` explicitly assumes both boundary bounds `∀ j ≤ K, ‖V 0 j‖ ≤ C` and `∀ i ≤ M, ‖V i 0‖ ≤ C`.

### 4. Linearized Discrete Grönwall Amplification Factor and Summed Boundary Term in Theorem 2 (Section 3, Lines 510 and 538)

- **Source location**: `prob.tex`, Section 3, Theorem 2 (lines 506–512) and proof step (line 538).
- **Note**:
  1. In the proof of Theorem 2 (`prob.tex`, line 538), applying the linear discrete Grönwall / Salem–Raslan inequality to $w_r \le w_0 + \sum_{s < r} \beta_s w_s$ replaces the exponential bound $w_0 \exp(\sum_{s < r} \beta_s) \le w_0 \exp((1 + 4C)\ln(\frac{C+1}{C+1/2})) = w_0 (\frac{C+1}{C+1/2})^{1+4C}$ by its first-order linearization $w_0 [1 + (1 + 4C)\ln(\frac{C+1}{C+1/2})]$. Because $e^x > 1 + x$ for all $x > 0$, the linearized factor underestimates the true growth along multi-step characteristics.
  2. In the unified statement of Theorem 2 (line 510), the right-hand side sums $|W_0^{i-j}|_2 + |W_{j-i}^0|_2$, even though $i - j$ and $j - i$ have opposite signs when $i \ne j$ and double-count $|W_0^0|_2$ when $i = j$.
- **Counterexample**: On the genuine $N = 1$ Fourier–Klibanov characteristic scheme with $S_1 = \mathrm{stiffnessMatrix}(1, 1) = [1]$, $C = 1/64$, $M = K = 2$, and $\Delta t = 1$, taking $V \equiv 0$ and $\tilde{V}$ with boundary value $\tilde{V}_0^0 = [1/64]$ satisfies every hypothesis of Theorem 1, while at $(i, j) = (2, 2)$ we have $\|W_2^2\|_2 = C(1 + L/2)^2 > C[1 + (1 + 4C)L] = \|W_0^0\|_2 [1 + (1 + 4C)\ln(\frac{C+1}{C+1/2})]$ (`theorem2_linearized_gronwall_counterexample` in `Papers/arxiv_2304_13177/ErrataCounterexamples.lean`).
- **Formalized statement**: `discrete_stability_ge`, `discrete_stability_lt`, and `discrete_stability_unified` in `Papers/arxiv_2304_13177/StabilityAnalysis.lean` prove the sharp exponential stability estimate
  $$\|W_j^i\|_2 \le \begin{cases} \|W_0^{i-j}\|_2 \left(\frac{C+1}{C+1/2}\right)^{1+4C} & \text{if } i \ge j, \\ \|W_{j-i}^0\|_2 \left(\frac{C+1}{C+1/2}\right)^{1+4C} & \text{if } i < j. \end{cases}$$

## Source & Attribution

- **Title**: *An explicit Fourier-Klibanov method for an age-dependent tumor growth model of Gompertz type*
- **Author(s)**: Nguyen Thi Yen Ngoc, Vo Anh Khoa
- **Copyright**: Copyright © 2023 Nguyen Thi Yen Ngoc, Vo Anh Khoa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.13177 (`arXiv:2304.13177v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all analytical derivations, algebraic/operator constructions, and stability theorems in `prob.tex` under standard Lean axioms:

1. **Age-Dependent Gompertz Model and Third-Order Auxiliary PDE (Section 1 & Section 2.1)**:
   - Exponential, Pearl–Verhulst logistic, and Gompertz proliferation laws (`exponentialGrowthLaw`, `pearlVerhulstGrowthLaw`, `gompertzGrowthLaw`), the age-structured Gompertz PDE residual (Eq. (1.1)), and initial/newborn boundary compatibility (Eqs. (1.3)–(1.4)).
   - Survival probability $\Pi(a) = \exp(-\int_0^a \mu(\sigma)\,d\sigma)$ (`survivalProbability`), positivity, derivative $\Pi'(a) = -\mu(a)\Pi(a)$, and mutual invertibility of the nonlinear logarithmic transformation $v = \ln(u / e^{\mathfrak{K}/\mathrm{d}}) / \Pi(a)$ (`gompertzLogTransform`, `gompertzInvTransform`).
   - Exact time, age, and first/second spatial partial derivative identities (Eqs. (2.1)–(2.2)), PDE residual factorization, spatial differentiation to the third-order auxiliary PDE (Eq. (2.4)), and equivalence of homogeneous Neumann boundary conditions (Eq. (1.2)).
   - Explicit survival probability $\Pi(a) = (a_\dagger - a)/a_\dagger$ for $\mu(a) = (a_\dagger - a)^{-1}$ and initial/newborn boundary compatibility for Examples 1–3 in Section 4.

2. **Fourier–Klibanov Orthonormal Basis and Galerkin System (Section 2.2)**:
   - Linear independence of $\varphi_{n+1}(x) = x^n e^x$ in $L^2(-\ell, \ell)$ (`MeasureTheory.Lp ℝ 2 (volume.restrict (Set.Ioc (-ℓ) ℓ))`) for every $\ell > 0$, and Gram–Schmidt orthonormalization to the Fourier–Klibanov basis $\{\Psi_n\}$ (`fkBasisL2`).
   - Smooth polynomial-exponential representation $\Psi_n(x) = P_n(x) e^x$ (`fkBasisFun`, `fkPoly`) with exact polynomial degree (`fkPoly_natDegree`), $\Psi_n \in C^\infty(\mathbb{R})$, $\Psi_n'(x) = \Psi_n(x) + P_n'(x) e^x$, and non-vanishing of $\Psi_n'$ on $(-\ell, \ell)$.
   - Proof that the stiffness matrix $S_N = (\langle \Psi_n', \Psi_m \rangle_{L^2(-\ell, \ell)})_{m,n=1}^N$ (`stiffnessMatrix`) is upper triangular with unit diagonal, $\det S_N = 1$, and invertible for every $N \ge 1$.
   - Galerkin projection (`galerkin_projection_transport_system`) of the truncated series (Eq. (2.5)) to the coupled nonlinear transport-like PDE system (Eq. (2.7)) and modal boundary projections (Eqs. (2.8)–(2.9)).

3. **Characteristic Finite Difference Scheme and $2$-Norm Stability (Section 2.3 & Section 3)**:
   - Time-age characteristic mesh $\Delta t = T/M$, directional finite difference identity along $t = a$, and explicit forward-Euler recurrence $S_N V_j^i = S_N V_{j-1}^{i-1} + \Delta t \mathbb{F}_{j-1}^{i-1}(V_{j-1}^{i-1})$ (`IsCharacteristicSchemeSolution`, Eq. (2.10)) on `EuclideanSpace ℝ (Fin N)` and `Matrix (Fin N) (Fin N) ℝ` (Frobenius norm).
   - Characteristic unrolling formulas (`characteristic_unroll_ge`, `characteristic_unroll_lt`, `characteristic_explicit_ge`, `characteristic_explicit_lt`, Eqs. (3.3)–(3.4)) and Euclidean $2$-norm / Frobenius norm growth and local Lipschitz bounds (`norm_schemeNonlinOp_le`, `norm_schemeNonlinOp_sub_le`, Eq. (3.9)).
   - Nonlinear Bihari–Gronwall–Bellman–Ou-Iang primitive $\Phi(f) = \ln(\frac{2f}{f+1})$ (`bihariPhi`, `bihariPhiInv`, `discrete_bihari_quadratic_bound`, Eq. (3.10)), **Theorem 1** (`uniform_discrete_bound`: $\|V_j^i\|_2 \le 2C$), and the sharp exponential **Theorem 2** stability estimate (`discrete_stability_ge`, `discrete_stability_lt`, `discrete_stability_unified`) with non-vacuity witness (`intended_domain_scheme_witness`).

4. **Out of Scope**:
   - Floating-point numerical simulations, trapezoidal quadrature approximations of $p(t)$, and empirical error tables/plots in Section 4 (`prob.tex`, Table 1 and Figures 4.1–4.7) are numerical experiments rather than mathematical theorems and are not formalized.

## Module Structure

| Module | Source Sections | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2304_13177/` | Entry module | Re-exports all paper modules |
| `Papers/arxiv_2304_13177/GompertzTransformation.lean` | §1, §2.1, §4 profiles | `gompertzGrowthLaw`, `survivalProbability`, `gompertzLogTransform`, `gompertzInvTransform`, `gompertz_transformed_pde_exact`, `hasDerivAt_auxiliary_third_order_pde`, `neumann_bc_transfer`, `survivalProbability_singular_mortality` |
| `Papers/arxiv_2304_13177/FourierKlibanovBasis.lean` | §2.2 | `fkGenL2_linearIndependent`, `fkBasisL2`, `fkBasisFun`, `fkPoly_natDegree`, `deriv_fkBasisFun_not_identically_zero`, `stiffnessMatrix`, `det_stiffnessMatrix`, `isUnit_stiffnessMatrix`, `galerkin_projection_transport_system` |
| `Papers/arxiv_2304_13177/CharacteristicScheme.lean` | §2.3, §3 setup | `characteristic_difference_identity`, `IsCharacteristicSchemeSolution`, `characteristic_unroll_ge`, `characteristic_unroll_lt`, `characteristic_explicit_ge`, `characteristic_explicit_lt`, `norm_schemeNonlinOp_le`, `norm_schemeNonlinOp_sub_le` |
| `Papers/arxiv_2304_13177/StabilityAnalysis.lean` | §3 (Thms. 1–2) | `bihariPhi`, `bihariPhiInv`, `discrete_bihari_quadratic_bound`, `uniform_discrete_bound`, `discrete_stability_ge`, `discrete_stability_lt`, `discrete_stability_unified`, `intended_domain_scheme_witness` |
| `Papers/arxiv_2304_13177/ErrataCounterexamples.lean` | §2.1, §2.2, §3 formalization notes | `eq_2_4_missing_exp_counterexample`, `fkPoly_degree_counterexample`, `theorem2_linearized_gronwall_counterexample` |
