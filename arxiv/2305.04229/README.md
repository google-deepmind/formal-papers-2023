# Formalization of `arXiv:2305.04229`: *New vistas on the Laplace–Runge–Lenz vector*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *New vistas on the Laplace-Runge-Lenz vector*
- **Author(s)**: Davide Batic, Marek Nowakowski, Aya Mohammad Abdelhaq
- **Copyright**: Copyright © 2023 Davide Batic, Marek Nowakowski, Aya Mohammad Abdelhaq (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.04229 (`arXiv:2305.04229v1`); DOI: https://doi.org/10.1016/j.revip.2023.100084; *Reviews in Physics* 10, 100084 (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

All declarations live in `namespace Papers.arxiv_2305_04229`, exported through [`Papers/arxiv_2305_04229/`](Papers/arxiv_2305_04229/). The formalization covers every mathematical claim, ODE reduction, elliptic-integral trajectory, relativistic metric derivation, dissipative system, and multipole expansion across Sections 1–4 and Appendices A–C of `Marek_main5.tex` (up to `\end{document}` at line 2560; Section 5 Conclusions consists of prose outlook with no theorem statements).

All proofs, counterexamples, and sharp repairs are verified on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers:
- `Vec3 := EuclideanSpace ℝ (Fin 3)` and `Vec4 := EuclideanSpace ℝ (Fin 4)` with `TauCeti.PDE.crossVec3`, `TauCeti.effectivePotential`, `TauCeti.rungeLenz`, `TauCeti.Manifold.schwarzschildLapse`, `TauCeti.Manifold.minkowskiBilin4`, and `PaperLib.Dynamics.Kepler.Basic`;
- `TauCeti.Real.legendreF`, `TauCeti.Real.legendrePi`, `TauCeti.Real.jacobiSn`, `TauCeti.Real.jacobiCn`, `TauCeti.Real.jacobiDn`, `TauCeti.Real.jacobiAm`, `Real.sineIntegral`, `Real.cosineIntegral`, and `PaperLib.Analysis.SpecialFunctions.SphericalHarmonics.Legendre`;
- `PaperLib.Analysis.Real.CardanoCubic`, `PaperLib.Analysis.Polynomial.CubicRoots.Basic`, `PaperLib.Algebra.Polynomial.QuarticDiscriminant`, and `PaperLib.Algebra.Polynomial.QuarticResolvent`.

All minor typographical, sign, prefactor, exponent, and parameter-regime discrepancies encountered in the preprint are repairable; each has a formally verified counterexample (`erratum_*`) alongside a sharply repaired identity or theorem, documented in [Formalization Notes](#formalization-notes).

## Module Map

| Module | Paper Coverage (`Marek_main5.tex`) | Summary |
| :--- | :--- | :--- |
| [`Papers/arxiv_2305_04229/`](Papers/arxiv_2305_04229/) | Full paper | Public re-export of all 16 leaf modules |
| [`Basic.lean`](Papers/arxiv_2305_04229/Basic.lean) | Secs. 2–3 | Conservation of energy & angular momentum, polar kinematics, `rPerp`, standard & alternative LRL `altLRL`, radial Laplace equivalence, 3D circular Kepler witness |
| [`EllipticIntegrals.lean`](Papers/arxiv_2305_04229/EllipticIntegrals.lean) | App. C & Secs. 4.3/4.4.1/4.4.2/4.7/4.8 | `Si`/`Ci` asymptotic series, Legendre `F`/`Π` radial derivatives and special cases, endpoint-singular definite integrals, `erratum_legendrePi_one_neg_*`, `erratum_cosineIntegral_asymptotic_sign`, `erratum_dS_deriv_legendreF_neg` |
| [`GeneralAnsatz.lean`](Papers/arxiv_2305_04229/GeneralAnsatz.lean) | Sec. 4 & Table 1 | General `(S, P)` and `(g, h)` ansatz `genLRL`, `(e1)`–`(e6)` decoupling, `odeP1`/`odeP2`/`gFromH`, general modulus & orbit equation, constant-`h` Kepler check, Table 1, unit-vector & row-4 errata |
| [`KeplerHarmonic.lean`](Papers/arxiv_2305_04229/KeplerHarmonic.lean) | Secs. 4.1–4.2 | Kepler and isotropic harmonic oscillator LRL branches, magnitudes, polar trajectories, Fig. 1–3 parameter checks, circular radius and sign errata |
| [`CubicInversePotential.lean`](Papers/arxiv_2305_04229/CubicInversePotential.lean) | Sec. 4.3 (Part 1) | `V(r) = -k/r - B/r³`, effective potential extrema & Cases 1–3, turning-point cubic & Vieta roots, Case 1/2 & Vieta errata |
| [`CubicInverseLRL.lean`](Papers/arxiv_2305_04229/CubicInverseLRL.lean) | Sec. 4.3 (Part 2) | Decoupled ODE, Riccati ansatz, elliptic `(h, g)` & conserved LRL modulus `‖𝒜‖ = ℓ`, Jacobi `jacobiSn` trajectory `r(φ)`, Fig. 4 energy-sign erratum |
| [`CosmologicalAdSRoots.lean`](Papers/arxiv_2305_04229/CosmologicalAdSRoots.lean) | Sec. 4.4.1 (Part 1) | Anti-de Sitter potential `V(r) = -k/r + |λ|r²`, quartic discriminants, Bronshtein–Ferrari minimum `r_min`, turning points `0 < r_A < r_min < r_B`, real/complex quartic factorizations & root errata |
| [`CosmologicalAdSIntegral.lean`](Papers/arxiv_2305_04229/CosmologicalAdSIntegral.lean) | Sec. 4.4.1 (Part 2) | Lawden quadratic-pencil reduction, poles `τ₁ < 0 < τ₂`, Möbius map `t(r)`, elliptic/arctan phase `ℐ(r)` & radial derivative, partial-fraction & prefactor errata |
| [`CosmologicalAdSLRL.lean`](Papers/arxiv_2305_04229/CosmologicalAdSLRL.lean) | Sec. 4.4.1 (Part 3) | Zero-energy AdS ODE decoupling, Riccati factorization, `(h_ads, g_ads)`, LRL conservation & modulus `‖𝒜‖ = ℓ`, 3D orbit witness, boxed sign/bound errata |
| [`CosmologicaldSRoots.lean`](Papers/arxiv_2305_04229/CosmologicaldSRoots.lean) | Sec. 4.4.2 (Part 1) | de Sitter potential `V(r) = -k/r - λr²`, extrema `(r_m, r_M)`, four-root & critical double-root factorizations, discriminant errata |
| [`CosmologicaldSAsymptotics.lean`](Papers/arxiv_2305_04229/CosmologicaldSAsymptotics.lean) | Sec. 4.4.2 (Part 2) | Small-`λ` expansions (`O(λ)` in `𝓝[>] 0`), higher-order asymptotic repairs, numerical root brackets for the de Sitter comparison plots (`1468–1480`, `1553`) |
| [`CosmologicaldSLRL.lean`](Papers/arxiv_2305_04229/CosmologicaldSLRL.lean) | Sec. 4.4.2 (Part 3) | de Sitter Riccati ansatz, elliptic phases `XiHat_ds`/`XiTilde_ds`, `(h_ds, g_ds)` conservation & modulus, bounded trajectories, critical & circular orbits, phase-space witness |
| [`RelativityLRL.lean`](Papers/arxiv_2305_04229/RelativityLRL.lean) | Secs. 4.5–4.6 & App. A | Schwarzschild GR effective potential & LRL, photon sphere `r_ph = 3 G_N M / c²`, Minkowski SR Coulomb LRL, Einstein–Λ tensor, FLRW equations, Kottler/SdS & SAdS potentials, Kottler `(2201)` & SR `(1652)` errata |
| [`FrictionLRL.lean`](Papers/arxiv_2305_04229/FrictionLRL.lean) | Sec. 4.7 | Linear & quadratic drag dynamics, linear-drag exponential decay, conserved Hamiltonian vector & repaired LRL `u × ℓ̂`, `Si`/`Ci` closed form, finite-angle crash limit `r → 0`, Fig. 8 witnesses |
| [`CornellPotential.lean`](Papers/arxiv_2305_04229/CornellPotential.lean) | Sec. 4.8 | Cornell potential `-a/r + b r`, `r_min`, hyperbolic/Vieta cubic roots `r₀ < 0 < r₁ < r_min < r₂`, Riccati & elliptic `(h, g)`, LRL modulus `‖𝒜‖ = ℓ`, root-sign/Vieta/prefactor errata |
| [`GravityMultipoles.lean`](Papers/arxiv_2305_04229/GravityMultipoles.lean) | App. B | Axisymmetric Legendre multipoles, equatorial reflection symmetry, oblate spheroid flattening & leading `J₂ = 2ε/5`, quadrupole-to-cubic-inverse reduction, ring & Gauss orbit-averaged potentials, multipole errata |

## Figures, Numerical Plots, and Witnesses

The preprint's EPS plots (`potential.eps`, `Fig1c1m.eps`, `Fig1c1p.eps`, `Fig2rm.eps`, `Fig2rp.eps`, `Fig3c1.eps`, `Fig3c2.eps`, `10rev.eps`, `20rev.eps`, `40rev.eps`, `dS1.eps`, `dS2.eps`, `Majestic.eps`, `Friction1.eps`, `Friction2.eps`) illustrate Maple numerical integrations and effective potential regimes. Every underlying analytical and parametric regime is verified formally, including:
- Figure 1 & Figure 3 parameters (`KeplerHarmonic.lean`: `kepler_figure1_eccentricity`, `harmonic_figure3_params`);
- Figure 4 (`CubicInverseLRL.lean`: `erratum_cubicInv_fig4_energy_sign`, certifying the negative-energy parameter regime yielding three positive turning points summing to `100`);
- de Sitter numerical comparison plots (`CosmologicaldSAsymptotics.lean`: `figureNM_ds_witness`, `erratum_figureNMM_kepler_eccentricity`, `figureN_ds_witness`);
- Figure 8 quadratic-drag finite-angle crash (`FrictionLRL.lean`: `quadDrag_fig8_witnesses`);
- Concrete 3D Euclidean phase-space witnesses inhabiting all conservation and modulus theorems (`Basic.lean`: `circularKepler3D_witness`; `CosmologicalAdSLRL.lean`: `ads_lrl_orbit_witness`; `CosmologicaldSLRL.lean`: `deSitter_lrl_nonvacuity_witness`; `CornellPotential.lean`: `cornell_witness_one`).

## Formalization Notes

During formalization of Davide Batic, Marek Nowakowski, and Aya Mohammad Abdelhaq, *"New vistas on the Laplace–Runge–Lenz vector"* (`arXiv:2305.04229`, *Reviews in Physics* 10, 100084 (2023)), a number of minor typographical, sign, prefactor, exponent, and regime discrepancies were identified in `Marek_main5.tex`. Every discrepancy listed below is repairable: each has a formally verified counterexample in `namespace Papers.arxiv_2305_04229` proved under standard Lean axioms alongside its sharp repaired theorem or identity, enabling all downstream derivations to proceed rigorously.

### Section 4 and Table 1 (`GeneralAnsatz.lean`)

- **Unit-vector LRL prefactor (`Marek_main5.tex:546` and boxed LRL displays)**: Rewriting `(r g(r)) r̂ + (ℓ ṙ h(r)) r̂_⊥` drops the `1/r` cancellation in the second term, leaving an extraneous factor `r` on the `r̂_⊥` unit vector whenever `‖r‖ ≠ 1`. Refuted in `Papers.arxiv_2305_04229.erratum_boxed_LRL_extra_r`; exact identity proved in `Papers.arxiv_2305_04229.genLRL_eq_unit_form`.
- **Table 1, row 4 (`h(r) = a √r`, `Marek_main5.tex:507`, Table 1)**: The printed radial function `g(r) = c₁/r - 2 a ℓ² / √r` lacks a factor `r⁻¹` in the second term (`r^(-3/2)` is required by `(4.23)`), and `V_eff(r)` retains an unmatched mass symbol `m` (already normalized to `m = 1`). Refuted in `Papers.arxiv_2305_04229.erratum_table1_row4_g_and_Veff`; sharply repaired in `Papers.arxiv_2305_04229.table1_row4_repaired`.

### Sections 4.1–4.2: Kepler and Isotropic Harmonic Oscillator (`KeplerHarmonic.lean`)

- **Kepler circular-orbit radius (`Marek_main5.tex:529`)**: At the minimum energy `ℰ = -k² / (2 ℓ²)`, the circular radius is `k / (2 |ℰ|) = ℓ² / k`, not `k / |ℰ| = 2 ℓ² / k`. Refuted and repaired in `Papers.arxiv_2305_04229.erratum_kepler_circular_radius`.
- **Kepler second-branch `g₂` sign (`Marek_main5.tex:569` and boxed `Marek_main5.tex:593`)**: The printed positive sign `+c₂ ℓ² √(2 ℰ r² + 2 k r - ℓ²) / r²` violates `(4.16)` and `(4.17)` whenever `c₂ ≠ 0` and `k r ≠ ℓ²`. Refuted in `Papers.arxiv_2305_04229.erratum_kepler_g2_sign`; repaired with leading minus sign in `g2_kepler` (`g2_kepler_e1_e2`).
- **Harmonic oscillator second-branch `g₂` sign (`Marek_main5.tex:630`)**: Printed `+(2 ℰ - 2 k r₂²) √(r₂² - r²) / r²` violates both `(4.16)` and `(4.17)` on `(r₁, r₂)`. Refuted in `Papers.arxiv_2305_04229.erratum_harmonic_g2_sign`; repaired with leading minus sign in `g2_harmonic` (`g2_harmonic_e1_e2`).
- **Harmonic oscillator boxed `g(r)` (`Marek_main5.tex:657`)**: The boxed combination omits the overall factor `1/r` and flips the `c₂` sign. Refuted in `Papers.arxiv_2305_04229.erratum_harmonic_boxed_missing_inv_r`; repaired in `g1_harmonic`, `g2_harmonic`, and `hasDerivAt_genLRL_harmonic1_zero` / `hasDerivAt_genLRL_harmonic2_zero`.

### Section 4.3: Cubic Inverse Potential (`CubicInversePotential.lean`, `CubicInverseLRL.lean`)

- **Turning-point regimes in Cases 1 and 2 (`Marek_main5.tex:705`)**: In Case 2 (`0 < α < 1`), `V_eff` is strictly increasing with at most one positive turning point (`discr < 0`) and no bounded orbits; in Case 1 (`1 < α < 4/3`) with `V_eff(r_max) < ℰ < 0`, only one positive turning point exists (`discr < 0`). Proved in `Papers.arxiv_2305_04229.erratum_cubicInv_case2_no_turning_points`, `Papers.arxiv_2305_04229.erratum_cubicInv_case1_energy_gt_vmax`, and `Papers.arxiv_2305_04229.erratum_cubicInv_case1_witness`.
- **Second Vieta identity (`Marek_main5.tex:771`)**: Printed `r₀ r₁ + r₀ r₂ + r₁ r₂ = ℓ² / |ℰ|` misses a factor `1/2`; the true sum is `ℓ² / (2 |ℰ|)`. Refuted in `Papers.arxiv_2305_04229.erratum_cubicInv_vieta_second`; proved in `cubicInv_roots_of_energy_mem`.
- **Vieta trigonometric angle formula (`Marek_main5.tex:721–725`, `816–825`)**: Using `cos ψ = |q| / |p|^(3/2)` instead of `sgn(q) |q| / |p|^(3/2)` (equivalently `q / |p|^(3/2)`) fails to produce cubic roots whenever `q > 0`. Refuted in `Papers.arxiv_2305_04229.erratum_cubicInv_vieta_abs_q` and `Papers.arxiv_2305_04229.erratum_cubicInv_vieta_abs_q_witness`; repaired in `Papers.arxiv_2305_04229.cubicInv_vieta_repaired`.
- **Coefficient `P₁` in decoupled ODE (`Marek_main5.tex:727`)**: Printed numerator lacks a factor `2` relative to `odeP1`. Refuted in `Papers.arxiv_2305_04229.erratum_cubicInv_P1_missing_two`; repaired in `P1_repaired_cubicInv` (`P1_repaired_eq_odeP1`).
- **Jacobi elliptic trajectory argument (`Marek_main5.tex:785`)**: Omitting `√2` in the `jacobiSn` argument doubles `(dr/dφ)²` to `4 r⁴ (ℰ - V_eff) / ℓ²`. Refuted in `Papers.arxiv_2305_04229.erratum_cubicInv_traj_missing_sqrt2`; repaired in `r_sec43_eq_of_omega`.
- **Figure 4 energy sign (`Marek_main5.tex:794`, Fig. 4)**: Positive energy `ℰ > 0` with `B > 0` admits no triple of positive turning points; the figure parameters (`k = 1/10, ℓ = 2, B = 1`) correspond to `ℰ = -1/1000`. Proved in `Papers.arxiv_2305_04229.erratum_cubicInv_fig4_energy_sign`.
- **Boxed `g(r)` sign (`Marek_main5.tex:803`)**: Printed `(ℓ/r)(c₁ sin Ω + c₂ cos Ω)` swaps the signs needed for `(4.17)`; repaired in `gLin_repaired_cubicInv` and refuted in `Papers.arxiv_2305_04229.erratum_cubicInv_boxed_g_sign`.

### Section 4.4.1: Anti-de Sitter Potential (`CosmologicalAdSRoots.lean`, `CosmologicalAdSIntegral.lean`, `CosmologicalAdSLRL.lean`)

- **Extremum quartic discriminant and bound (`Marek_main5.tex:868, 872`, Eq. (4.96))**: For `2 |λ| r⁴ + k r - ℓ² = 0`, the true depressed quartic discriminant is `-(512 |λ| ℓ⁶ + 27 k⁴) / (16 |λ|⁴) < 0` unconditionally for all `|λ|, k, ℓ > 0`, rather than `(512 |λ| ℓ⁶ - 27 k⁴)/(16 |λ|⁴)`, so the extra bound `|λ| < 27 k⁴/(512 ℓ⁶)` is unnecessary. Proved in `Papers.arxiv_2305_04229.erratum_ads_868_and_bound2`.
- **Bronshtein cubic coefficients (`Marek_main5.tex:954`, Eq. (4.115))**: Printed coefficients `-(8 k/|λ|)^(2/3)` and `2 (2 k/|λ|)^(4/3)` fail to reduce under the translation shift; true coefficients `-6 (2 k/|λ|)^(2/3)` and `(3/2)(2 k/|λ|)^(4/3)` reduce identically. Proved in `Papers.arxiv_2305_04229.erratum_ads_954_and_repaired`.
- **Turning-point hyperbolic cosine argument (`Marek_main5.tex:973, 1222`)**: Printed denominator `32 ℓ³ √|λ|` should be `8 ℓ³ √|λ|`. Refuted and repaired in `Papers.arxiv_2305_04229.erratum_ads_973_and_repaired`.
- **Factored quartic normalization (`Marek_main5.tex:1020`)**: Printed factorization equals `-2 r² V_eff(r)`, missing division by `2 r²`. Proved in `Papers.arxiv_2305_04229.erratum_ads_1020_missing_div`.
- **Lawden partial-fraction identity (`Marek_main5.tex:1122`)**: Printed decomposition omits `t` in the numerator of the second term. Refuted and repaired in `Papers.arxiv_2305_04229.erratum_ads_1122_and_repaired`.
- **Arctangent prefactor `Ψ(r)` and parameter difference `γ - b̃²` (`Marek_main5.tex:1152, 1156, 1216`)**: The printed expression for `γ - b̃²` strictly exceeds `1` (whereas true `0 < γ - b̃² < 1`), and the resulting `(1152)`/`(1216)` prefactor differs from the true ratio `(X + 8k) / (X - 8k)`. Refuted in `Papers.arxiv_2305_04229.erratum_ads_1156` and `Papers.arxiv_2305_04229.ads_Psi_sq_eq_and_erratum_1152`.
- **Boxed `g(r)` sign (`Marek_main5.tex:1201`)**: Printed `(ℓ/r)(c₁ sin ℐ + c₂ cos ℐ)` drops the minus sign on `c₁ sin ℐ`. Refuted and repaired in `Papers.arxiv_2305_04229.erratum_ads_1201_and_repaired`.
- **Boxed AdS bound and LRL vector (`Marek_main5.tex:1197`)**: Printed bound `λ < -27 k² / (512 ℓ⁶)` has both a `k²` exponent typo (for `k⁴`) and a reversed inequality sign, and the boxed unit-vector display includes an extraneous `r` on `r̂_⊥`. Proved in `Papers.arxiv_2305_04229.erratum_ads_1197`.

### Section 4.4.2: de Sitter Potential (`CosmologicaldSRoots.lean`, `CosmologicaldSAsymptotics.lean`, `CosmologicaldSLRL.lean`, `EllipticIntegrals.lean`)

- **Critical Bronshtein cubic discriminant (`Marek_main5.tex:1320–1322`)**: Printed denominator `11059 λ⁴` omits a trailing digit (`110592 λ⁴`), and `D = q² + p³ > 0` (not `< 0`) under `0 < λ < 27 k⁴ / (512 ℓ⁶)`. Proved in `Papers.arxiv_2305_04229.erratum_crit_ds_cubic_disc_denom_and_sign`.
- **Quartic resolvent discriminant sign (`Marek_main5.tex:1345`)**: Printed `+ 32 A_± y₁ (k/λ)^(1/3)` has the opposite sign of the true `- 32 A_± y₁ (k/λ)^(1/3)`. Proved in `Papers.arxiv_2305_04229.erratum_ds_delta_sign`.
- **Complex solution ansatz `h_{±,ℂ}` (`Marek_main5.tex:1427`, Section 4.4.2)**: Printed `r exp(π i XiHat) / √Q` inserts a spurious factor `π` in the exponent, failing `(4.26)`. Refuted in `Papers.arxiv_2305_04229.erratum_XidS_pi_factor`; repaired in `hComplex_ds_solves_equah`.
- **Coefficient of `h(r)` in `g(r)` (`Marek_main5.tex:1437`)**: Printed `(ℓ² - 2 k r - 2 λ r⁴) / r²` instead of `(-ℓ² + k r - 2 λ r⁴) / r²`. Refuted in `Papers.arxiv_2305_04229.erratum_gFromH_ds_formula`; repaired in `gFromH_ds_eq`.
- **Legendre `F` radial derivative sign (`Marek_main5.tex:1441`)**: Printed `-1/2` prefactor should be `+1/2` (`dF/dr > 0` on `(r₁, r₂)`). Refuted in `Papers.arxiv_2305_04229.erratum_dS_deriv_legendreF_neg`; repaired in `hasDerivAt_legendreF_quartic_ds` (`EllipticIntegrals.lean`).
- **Second branch `g₂(r)` and boxed `g(r)` sign (`Marek_main5.tex:1448, 1569`)**: Printed `+(ℓ/r)(c₁ sin XiHat + c₂ cos XiHat)` has the wrong sign on `c₂ cos XiHat`. Refuted in `Papers.arxiv_2305_04229.erratum_g2_and_boxed_g_ds_sign`; repaired in `g2_ds`, `g_ds`, and `e1_e2_g_h_ds`.
- **de Sitter comparison plot Kepler eccentricity (`Marek_main5.tex:1480`, Section 4.4.2)**: For `k = ℓ = 1` and `ℰ = -0.182`, Kepler eccentricity is `√0.636 < 0.8`, not `1.168`. Proved in `Papers.arxiv_2305_04229.erratum_figureNMM_kepler_eccentricity`.
- **Small-`λ` higher-order asymptotic expansions (`Marek_main5.tex:1513, 1517, 1531, 1532`)**:
  - `r₀` expansion (`1513`): `λ^(1/3)` and `λ^(2/3)` coefficients are `-1/216` and `-5/3888` vs true `+5/72` and `+73/1296`. Refuted in `Papers.arxiv_2305_04229.erratum_rCrit0_ds_asymptotic`; repaired in `rCrit0_ds_asymptotic`.
  - `r_M / r₀` expansion (`1517`): `λ^(2/3)` coefficient `53/432` vs true `5/48 = 45/432`. Refuted in `Papers.arxiv_2305_04229.erratum_rMax_div_rCrit0_asymptotic`; repaired in `rMax_div_rCrit0_asymptotic`.
  - `√((r_M + |r₀|) / (r_M - r₁))` expansion (`1531`): `λ^(2/3)` coefficient `157 √3 / 324` vs true `17 √3 / 36 = 153 √3 / 324`. Refuted in `Papers.arxiv_2305_04229.erratum_sqrt_ratio_crit_ds_asymptotic`; repaired in `sqrt_ratio_crit_ds_asymptotic`.
  - `ξ̂` expansion (`1532`): `λ^(1/3)` and `λ^(2/3)` coefficients `425/972` and `-39829/34992` vs true `+49/108` and `+907/1944`. Refuted in `Papers.arxiv_2305_04229.erratum_xiHat_crit_ds_asymptotic`; repaired in `xiHat_crit_ds_asymptotic`.
- **Special Legendre `Π(δ, 1, ξ)` evaluation (`Marek_main5.tex:1537`)**: Printed `arctan(|ξ| sin δ)` omits the square root inside `arctan(√(-ξ) sin δ)` for `ξ < 0`. Refuted in `Papers.arxiv_2305_04229.erratum_legendrePi_one_neg_ne` and `Papers.arxiv_2305_04229.erratum_legendrePi_one_neg_formula_false`; repaired in `legendrePi_one_neg_eq` (`EllipticIntegrals.lean`).

### Sections 4.6–4.8: Special Relativity, Friction, and Cornell Potential (`RelativityLRL.lean`, `FrictionLRL.lean`, `CornellPotential.lean`)

- **Four-velocity derivative order (`Marek_main5.tex:1652`, Section 4.6)**: Prints `p^μ = m₀ u^μ = m₀ d²x^μ/dτ²` instead of `m₀ dx^μ/dτ`. Refuted in `Papers.arxiv_2305_04229.erratum_sr_fourVelocity_not_second_deriv`.
- **Damped LRL vector (`Marek_main5.tex:1817`)**: Printed `u × ℓVec` (with time-varying `ℓVec = ℓ • ℓ̂`) is not conserved when `ℓ' ≠ 0`; the conserved vector is `u × ℓ̂`. Refuted in `Papers.arxiv_2305_04229.erratum_frictionLRL_paper_not_conserved`; repaired in `frictionLRL` (`hasDerivAt_frictionHamiltonianVec_and_LRL_zero`).
- **Quadratic-drag radial integral (`Marek_main5.tex:1865`, Section 4.7)**: Printed integral omits the multiplicative parameter `μ`. Refuted and repaired in `Papers.arxiv_2305_04229.erratum_quadDragZ_missing_mu`.
- **Cornell potential factorization (`Marek_main5.tex:1909`)**: Printed `(b/r)(r - r₀)(r - r₁)(r₂ - r)` misses a factor `r⁻¹` relative to `b / r²`. Refuted and repaired in `Papers.arxiv_2305_04229.erratum_cornell_1909_and_repaired`.
- **Cornell Vieta formulas (`Marek_main5.tex:1923–1929`, `2004–2012`)**: Using `sgn(q) √|p|` instead of `q / √(|p|³)` swaps `r₀` and `r₂` when `q < 0` and gives `0/0` at `q = 0`. Refuted in `Papers.arxiv_2305_04229.erratum_cornell_vieta_sgn_q` and `Papers.arxiv_2305_04229.erratum_cornell_vieta_sgn_q_witnesses`; repaired in `Papers.arxiv_2305_04229.cornell_vieta_repaired`.
- **Cornell ODE denominators (`Marek_main5.tex:1933–1934`)**: Printed denominators ending in `- 3 a` instead of `+ ℓ²` violate `odeP1` and `odeP2`. Refuted in `Papers.arxiv_2305_04229.erratum_cornell_P1_P2`; repaired in `P1_cornell_eq_odeP1` and `P2_cornell_eq_odeP2`.
- **Cornell root-sign inequality (`Marek_main5.tex:1957`)**: Since `r₀ r₁ r₂ = -ℓ²/(2b) < 0` with `r₁, r₂ > 0`, `r₀ < 0` rather than `0 < r₀ < r₁ < r₂`. Proved in `Papers.arxiv_2305_04229.erratum_cornell_root_signs`.
- **Cornell turning-point factor `(r - r₂)` (`Marek_main5.tex:1964, 1968, 1969`, Section 4.8)**: Printed `(r - r₂)` inside `gFromH`, `dΠ/dr`, and radicands makes the cubic product negative on `(r₁, r₂)`. Refuted and repaired in `Papers.arxiv_2305_04229.erratum_cornell_1964_and_repaired`, `Papers.arxiv_2305_04229.erratum_cornell_1968_and_repaired`, and `Papers.arxiv_2305_04229.erratum_cornell_1969_and_repaired`.
- **Cornell boxed `g(r)` sign (`Marek_main5.tex:1994`)**: Printed `(ℓ/r)(c₁ sin Σ + c₂ cos Σ)` omits the minus sign on `c₁ sin Σ`. Refuted and repaired in `Papers.arxiv_2305_04229.erratum_cornell_1994_and_repaired`.

### Appendices A–C (`RelativityLRL.lean`, `GravityMultipoles.lean`, `EllipticIntegrals.lean`)

- **Kottler effective potential (`Marek_main5.tex:2201`, Appendix A)**: Printed term `-r_s L² / (2 r³)` differs from the exact equatorial geodesic term `-r_s L² / r³`. Refuted in `Papers.arxiv_2305_04229.erratum_kottler_Ueff_half_factor`; repaired in `kottler_radial_eq_repaired`.
- **Equatorial multipole symmetry, polar force, and acceleration (`Marek_main5.tex:2273, 2277, 2279`)**:
  - `L2273`: Odd-`n` multipoles yield nonzero `F_θ` at `θ = π/2` without equatorial reflection symmetry (`erratum_legendre_equatorial_odd_nonzero`).
  - `L2277`: Expanded polar force drops `r⁻¹` (`erratum_polar_force_missing_inv_r`).
  - `L2279`: Polar acceleration prints `r θ̇ + 2 ṙ θ̈` instead of `r θ̈ + 2 ṙ θ̇` (`erratum_spherical_accel_theta_typo`).
- **Oblate spheroid projections, multipole series, and `J_n` (`Marek_main5.tex:2304, 2310, 2314`, Appendix B)**:
  - `(2304)`: Printed outer term carries an extra factor `r²` (`erratum_projections_2304_extra_r`).
  - `(2310)`: Printed `(R/r)` omits exponent `n + 1` (`erratum_multipole_2310_missing_exponent`).
  - `(2314)`: Integrating `θ` on `[0, 2π]` vanishes identically (`erratum_zonalJ_integral_two_pi_zero`) and radial integrand `r^{2+n} / r^{3+n} = r⁻¹` diverges at `0` (`erratum_zonalJ_radial_integrand_diverges`); repaired on `[0, π]` with `r^{2+n} / R^{3+n}` in `zonalJ` (`zonalJ_leading_order`).
- **Ring potential exponents (`Marek_main5.tex:2331, 2336`, Appendix B)**: Printed series have exponent `n + 1` instead of `n`. Refuted in `Papers.arxiv_2305_04229.erratum_ringPot_exponent_n_plus_one`; repaired in `ringPotOuter` and `ringPotInner`.
- **Cosine integral asymptotic sign (`Marek_main5.tex:2394`)**: Printed leading asymptotic `cos x / x² - sin x / x` has the opposite sign of true `sin x / x - cos x / x²`. Refuted in `Papers.arxiv_2305_04229.erratum_cosineIntegral_asymptotic_sign`; repaired in `cosineIntegralAsymp` (`isBigO_cosineIntegral_sub_asymptotic`).
