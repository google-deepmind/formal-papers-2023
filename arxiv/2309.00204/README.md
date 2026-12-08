# Analytic Shock-Fronted Solutions to a Reaction--Diffusion Equation with Negative Diffusivity

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Thomas Miller, Alexander K. Y. Tam, Robert Marangell, Martin Wechselberger,
and Bronwyn H. Bradshaw-Hajek, *Analytic shock-fronted solutions to a reaction--diffusion equation
with negative diffusivity* (`arXiv:2309.00204v2`).

All definitions, lemmas, propositions, theorems, and counterexamples are formalized strictly inside
`namespace Papers.arxiv_2309_00204` and proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with no extra axioms or axiomatized external theorems.

## Formalization Notes

The notes below record four mathematical discrepancies observed in the compiled LaTeX source
`ShockFrontedSolutions_R1.tex` (`arXiv:2309.00204v2`) during
formalization in Lean 4, together with the corresponding verified counterexamples and sharp
repairs inside `Papers.arxiv_2309_00204`.

### 1. Converse Equivalence of Equal-Area and `Φ'`-Continuity for Symmetric Diffusivities

- **Source location**: Section 3 (`section:Nonsymmetric_diffusion`), p. 17 (`L1307`).
- **Source statement**: After assuming `D(a) = D(b) = 0`, `D(u) < 0` on `(a, b)`, and symmetry of
  `D` about `(a + b) / 2`, the text concludes that the equal-area rule is equivalent to continuity
  of `Φ'(u) = D(u)` across the shock whenever `D` is symmetric about `(a + b) / 2`.
- **Note**: The forward direction (`IsEqualAreaShock → IsDiffContinuousShock`) holds for
  every symmetric diffusivity positive outside `[a, b]`. However, the converse direction requires
  `D` to be injective (or monotone) on `(b, ∞)` (and hence by symmetry on `(-∞, a)`). If `D` is
  non-monotone outside `[a, b]`, two asymmetric points `u_l < a < b < u_r` with `u_l + u_r ≠ a + b`
  can share both `Φ(u_l) = Φ(u_r)` and `D(u_l) = D(u_r)`, violating the equal-area condition.
- **Formal disproof (`EqualArea.lean`)**:
  - `nonMonoSymmD` defines a smooth even degree-6 polynomial diffusivity symmetric about `1 / 2`,
    with zeros at `2 / 5` and `3 / 5`, strictly negative on `(2 / 5, 3 / 5)`, and strictly positive
    everywhere outside `[2 / 5, 3 / 5]`.
  - `exists_diffContinuous_not_equalArea_nonMonoSymmD` proves the existence of shock endpoints
    `u_l ∈ (0, 2 / 5)` and `u_r ∈ (3 / 5, 1)` satisfying `IsDiffContinuousShock nonMonoSymmD 1 u_l u_r`
    while failing `IsEqualAreaShock nonMonoSymmD 1 u_l u_r` (having strictly negative equal-area
    integral).
- **Amended formulation (`EqualArea.lean`)**:
  - `isDiffContinuousShock_of_isEqualAreaShock_of_symm` proves the unconditional forward direction.
  - `isEqualAreaShock_iff_isDiffContinuousShock_of_symm_inj` proves the sharp equivalence under the
    explicit injectivity hypothesis `InjOn D (Ioi b)`.
  - `isEqualAreaShock_quadD_iff` applies this theorem to the quadratic diffusivity `quadD a b`.

### 2. Integrating Factor Exponent in the Sturm--Liouville Reduction

- **Source location**: Section 2.4.2 (`subsubsection:TWS_Stability`), Eq. (29) (preceding `eq:Sturm` at Eq. (30), `L1176`).
- **Source statement**: The text states that multiplying the linearised eigenvalue ODE by
  `D(ū)² exp(-k D(0) ∫ D(ū)⁻¹ dz)` (which equals the weight `S₁`) puts it into the
  Sturm--Liouville form `(S₁ p')' + S₂ p = λ S₃ p` (Eq. (30)).
- **Note**: Expanding `(S₁ p')' + S₂ p` yields `S₃ L(ū) p`, where
  `S₃ = D(ū) exp(-k D(0) ∫ D(ū)⁻¹ dz)` has prefactor `D(ū)` rather than `D(ū)²`. Multiplying by
  `S₁ = D(ū) S₃` yields `D(ū) (S₁ p')' + D(ū) S₂ p = λ D(ū) S₃ p`, differing from Eq. (30) by
  an extra factor of `D(ū) < 1`.
- **Formal disproof (`LinearisedOperator.lean`)**:
  - `quadD_twProfile_lt_one` proves `0 < D(ū(z)) < 1` everywhere on `(-∞, 0]`.
  - `integrating_factor_square_mismatch` proves
    `(slWeightS1 a b k z : ℂ) * twLinExpr a b k p p₁ p₂ z ≠ (slWeightS3 a b k z : ℂ) * twLinExpr a b k p p₁ p₂ z`
    for every `z ≤ 0` whenever `L(ū) p(z) ≠ 0`.
- **Amended formulation (`LinearisedOperator.lean`)**:
  - `sturm_liouville_identity` establishes the exact differential identity
    `(S₁ p₁)' + S₂ p = S₃ L(ū) p` away from the shock `z_s`, using the integrating factor `S₃`.

### 3. Boundedness of the Sturm--Liouville Weight `S₃` on `(-∞, 0)`

- **Source location**: Section 2.4.2 (`subsubsection:TWS_Stability`), `L1196`.
- **Source statement**: Following the Sturm--Liouville definitions, the text notes that `S₃` is a
  "positive, bounded, continuous function" on `(-∞, 0)`.
- **Note**: Because `D(ū(z)) → D(1) > 0` and `-k D(0) < 0` as `z → -∞`, the exponential
  factor `exp(-k D(0) ∫_0^z D(ū(s))⁻¹ ds)` grows exponentially as `z → -∞`, so `S₃(z) → +∞`
  exponentially and is unbounded on `(-∞, 0)`. (The subsequent sentence at `L1200` uses this
  exact exponential growth rate `k D(0) / D(1)` to verify weighted `L²_{S₃}` membership for
  eigenfunctions in `Ω`.)
- **Formal disproof (`LinearisedOperator.lean`)**:
  - `slWeightS3_asymp` establishes two-sided bounds
    `c₁ exp(-(k D(0) / D(1)) z) ≤ S₃(z) ≤ c₂ exp(-(k D(0) / D(1)) z)` for `z ≤ 0`.
  - `slWeightS3_unbounded_atBot` proves `Tendsto (slWeightS3 a b k) atBot atTop`.
- **Amended argument (`AsymptoticODE.lean`, `EnergyIntegral.lean`)**:
  - Weighted `L²_{S₃}` integrability holds directly because any `λ ∈ Ω` satisfies
    `2 Re(r₊(λ)) - k D(0) / D(1) > 0` (`charRoot_re_of_mem_omegaRegion`) and eigenfunctions
    decay at rate `Re(r₊(λ))` (`eigenfunction_omegaRegion_exp_decay`), yielding
    `sturm_liouville_eigenvalue_identity` and `eigenvalue_omegaRegion_im_eq_zero` without assuming
    boundedness of `S₃`.

### 4. Fredholm Index of `L(ū) - λ` for `λ ∈ B`

- **Source location**: Section 2.4.2 (`subsubsection:TWS_Stability`), Remark 3 (`L1168`).
- **Source statement**: Remark 3 states that for `λ ∈ B` (`leftRegion`), the Fredholm index of
  `L(ū) - λ` is `2`.
- **Note**: As established in the preceding paragraph (`L1156`), both asymptotic characteristic
  roots `r_±(λ)` have positive real part for `λ ∈ B`, so the two-dimensional ODE solution space on
  `(-∞, 0]` decays to `0` as `z → -∞`. Imposing the single homogeneous Dirichlet condition `p(0) = 0`
  of the perturbation space `H²((-∞, 0)) ∩ H¹₀((-∞, 0))` cuts the kernel down to dimension `1`,
  while variation of parameters from `z = 0` yields a right inverse on all of `L²((-∞, 0))`
  (codimension `0`). Hence the Fredholm index on `L²₀((-∞, 0))` is `1 - 0 = 1` rather than `2`.
  (The value `2` applies to the problem without the `p(0) = 0` boundary condition.)
- **Formal verification (`GreenResolvent.lean`)**:
  - `leftRegion_eigenspace_finrank_eq_one` proves `Module.finrank ℂ (ker (L(ū) - λ)) = 1`.
  - `leftRegion_surjective` proves `Function.Surjective (L(ū) - λ)` onto `L²((-∞, 0); ℂ)`.
  - `leftRegion_fredholm_dims` combines both results (`dim ker = 1` and `range = ⊤`).

## Source & Attribution

- **Title**: *Analytic shock-fronted solutions to a reaction-diffusion equation with negative diffusivity*
- **Author(s)**: Thomas Miller, Alexander K. Y. Tam, Robert Marangell, Martin Wechselberger, Bronwyn H. Bradshaw-Hajek
- **Copyright**: Copyright © 2023 Thomas Miller, Alexander K. Y. Tam, Robert Marangell, Martin Wechselberger, Bronwyn H. Bradshaw-Hajek (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00204 (`arXiv:2309.00204v2`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all mathematical constructions, theorems, propositions, lemmas, and
remarks in `ShockFrontedSolutions_R1.tex` (`arXiv:2309.00204v2`):

- **Nonclassical symmetry, quadratic diffusivity, and shock insertion (Sections 1, 2, 2.1)**:
  Kirchhoff flux potential `Φ(u) = ∫_{u*}^u D(s) ds`, nonclassical symmetry reaction law
  `R(u) = (A / D(u) + κ) Φ(u)`, Helmholtz reduction, cubic potential `quadPhi` for
  `D(u) = (u - a)(u - b)`, exact parameter region `b < (a + 2)/3`, three-branch multi-valued
  locus, unique shock endpoints `u_l`, `u_r` preserving `Φ`, `D`, `R`, `u_x`, and `u_t`, positivity
  threshold `b < a(2 + √3)`, and smooth branch inverses.
- **Analytic time-dependent and colliding-wave solutions (Section 2.2, Fig. 5 in Section 2.3)**:
  Single-valued shock-inserted solutions `u(x, t)`, PDE verification away from the shock,
  reciprocal Stefan-like moving-boundary condition `u_x(L(t), t) = (-k²) Φ(0) / L'(t)`, receding
  solutions (`c₁ < 0, c₂ = -c₁`) with `L'(t) → 0` and `-D(0) u_x(L(t), t) → +∞` as `t → +∞`, and
  colliding waves (`c₁ < 0, c₂ < 0`) with smooth sub-critical regime, finite-time extinction `t_ext`,
  and extinction-limit asymptotics `L_-'(t) → +∞`, `L_+'(t) → -∞`, and boundary fluxes `→ 0`.
- **Receding travelling wave and phase-plane walls (Section 2.3)**:
  Receding wave speed `c = -k D(0) < 0`, shock coordinate `z_s < 0`, profile `ū(z)`, piecewise
  monotonicity, exponential convergence `ū(z) → 1` as `z → -∞`, sharp-fronted and smooth-fronted
  Li et al. (2021) integral conditions, phase-plane walls of singularities at `u = a, b`, and
  absence of holes in the walls.
- **Constant-state linearisation and spectral stability (Section 2.4 intro & Section 2.4.1)**:
  Gateaux derivative recovering `L(ū) p = (D(ū) p)_{xx} + R'(ū) p`, self-adjointness and exact
  `L²(ℝ; ℂ)` spectra of the constant-state operators via Plancherel conjugation, spectral
  stability of `u = 0`, and the `a + b < 1` vs. `a + b > 1` stability/long-wavelength-instability
  dichotomy at `u = 1`.
- **Spectral stability of the receding travelling wave (Section 2.4.2, Theorem 2.1)**:
  Unbounded operator `L(ū)` (`twLinOp`) on `L²((-∞, 0); ℂ)` with `H² ∩ H¹₀` domain (`p(0) = 0`, `C¹`
  matching across `z_s`), parabolic dispersion curve separating regions `B` and `Ω`, Sturm--Liouville
  weights and Abel Wronskian constancy, `closure B ⊆ σ(L(ū))`, Fredholm kernel/range dimensions in
  `B`, variation-of-parameters Green's function resolvent via Schur's test giving
  `Ω ∩ σ(L(ū)) = Ω ∩ σ_p(L(ū))`, reality and negativity of eigenvalues in `Ω` via split-domain
  energy integration, Remarks 1 and 2, and a joint non-vacuity certificate at `(a, b) = (1/5, 2/5)`
  for every `k > 0`. Illustrative numerical parameter sweeps (Figure 8) and preliminary finite-volume
  experiments noted in Section 4 are non-theorem computations outside the formalization scope.
- **Equal-area rule, jump-length maximality, and non-symmetric quartic diffusivity (Sections 3 & 4)**:
  Equivalence between `Φ'`-continuity and the equal-area rule for symmetric diffusivities injective
  on `(b, ∞)`, smooth non-monotone symmetric polynomial counterexample (`nonMonoSymmD`) showing that
  symmetry alone is insufficient for the converse, strict maximality of shock jump length at the
  `Φ'`-continuous shock, and existence, uniqueness, and separation of the `Φ'`-continuous and
  equal-area shocks for the non-symmetric quartic diffusivity `(a, b, c, d) = (1/5, 2/5, 3/5, 1/5)`.

## Modules

| Module | Contents | Source Sections |
|:--- |:--- |:--- |
| [`Papers/arxiv_2309_00204/`](Papers/arxiv_2309_00204/) | Top-level export module | All |
| [`Basic.lean`](Papers/arxiv_2309_00204/Basic.lean) | Kirchhoff potential, symmetry PDE, quadratic diffusivity, shock insertion, branch inverses | Secs. 1, 2, 2.1 |
| [`TimeDependent.lean`](Papers/arxiv_2309_00204/TimeDependent.lean) | Receding and colliding time-dependent solutions, Stefan condition, Figure 5 flux/speed limits | Secs. 2.2, 2.3 |
| [`TravellingWave.lean`](Papers/arxiv_2309_00204/TravellingWave.lean) | Travelling wave profile `ū`, ODE/PDE, far-field asymptotics, Li et al. integral, phase plane | Sec. 2.3 |
| [`ConstantStability.lean`](Papers/arxiv_2309_00204/ConstantStability.lean) | Gateaux linearisation and `L²(ℝ; ℂ)` Fourier spectra for `u = 0` and `u = 1` | Secs. 2.4, 2.4.1 |
| [`LinearisedOperator.lean`](Papers/arxiv_2309_00204/LinearisedOperator.lean) | `twLinOp` (`L(ū)`), dispersion curve, regions `B` and `Ω`, Sturm--Liouville weights | Sec. 2.4.2 |
| [`AsymptoticODE.lean`](Papers/arxiv_2309_00204/AsymptoticODE.lean) | Piecewise ODE propagation, Abel's identity, `closure B ⊆ σ(L(ū))`, `Ω` asymptotics | Sec. 2.4.2 |
| [`GreenResolvent.lean`](Papers/arxiv_2309_00204/GreenResolvent.lean) | Schur-test Green's function resolvent in `Ω` and `B` Fredholm dimensions (`index = 1`) | Sec. 2.4.2 |
| [`EnergyIntegral.lean`](Papers/arxiv_2309_00204/EnergyIntegral.lean) | Weighted Sturm--Liouville reality, split energy integral, Remarks 1--2, `(1/5, 2/5)` check | Sec. 2.4.2 |
| [`SpectralStability.lean`](Papers/arxiv_2309_00204/SpectralStability.lean) | Full spectrum decomposition, main stability theorem (`twLinOp_spectrally_stable`), non-vacuity | Sec. 2.4.2 |
| [`EqualArea.lean`](Papers/arxiv_2309_00204/EqualArea.lean) | Symmetric equal-area equivalence & counterexample, jump maximality, quartic separation | Secs. 3, 4 |

## Verification

Build and check axioms for the full paper umbrella with:

```bash
lake build
lake exe axioms --module Papers.arxiv_2309_00204
```
