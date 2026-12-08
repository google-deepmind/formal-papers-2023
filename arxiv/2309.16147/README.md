# Rayleigh Waves in Isotropic Elastic Materials with Micro-Voids (`arXiv:2309.16147v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Rayleigh waves in isotropic elastic materials with micro-voids*
- **Author(s)**: Emilian Bulgariu, Ionel-Dumitrel Ghiba, Hassam Khan, Patrizio Neff
- **Copyright**: Copyright © 2023 Emilian Bulgariu, Ionel-Dumitrel Ghiba, Hassam Khan, Patrizio Neff (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.16147 (`arXiv:2309.16147v1`); arXiv math.AP
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory formalizes the mathematical theory of *Rayleigh waves in isotropic elastic materials with micro-voids* (`arXiv:2309.16147v1`, `waves-voids.tex`) in Lean 4 inside `namespace Papers.arxiv_2309_16147`, proved entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or `sorry`.

Every compiled mathematical definition, remark, lemma, proposition, and theorem across Sections 1–7 is formalized, together with an analytical certification of the Section 8 Structural Steel S235 benchmark (`structuralSteelS235_hasPositiveEnergy`, `structuralSteelS235_isWaveAdmissible`, `structuralSteelS235_existsUnique_subsonic_secular_root`, `structuralSteelS235_existsUnique_rayleighWave`). The numerical interpolation plots and floating-point approximations in Section 8 (Figures 1–3) are illustrative numerical computations and are not separately reproduced as floating-point tables.

Several compiled statements in `arXiv:2309.16147v1` (Footnote 2, Proposition 3.1, Theorem 5.2 items 3b/3d/4, Eq. (6.30) in the proof of Proposition 6.2, Proposition 6.5, and Theorem 7.1) require sharp boundary or constitutive refinements; for each discrepancy we prove both a compiling counterexample to the literal unguarded statement under standard Lean axioms and the sharp repaired theorem (details in [Formalization Notes](#formalization-notes)).

## Module Map

All declarations live in `namespace Papers.arxiv_2309_16147` under `Papers/arxiv_2309_16147/`:

| Module | Sections | Key Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2309_16147/Defs.lean` | §§1–2, 6–8 | Cartan decomposition, `antiMatrix`, `curlMatrix`, `RelaxedMicromorphicMedium`, `MicroVoidsMedium`, constitutive reduction `toMicroVoids`, energy density equivalence, `HasPositiveEnergy` $\leftrightarrow$ `HasDislocationPositivity`, `IsWaveAdmissible`, acoustic/Stroh matrices, wave speeds, `voidImpedanceMatrix`, `voidDecayMatrix`, and `structuralSteelS235`. |
| `Papers/arxiv_2309_16147/PlaneWaves.lean` | §3 | Complex plane-wave PDE equivalence, `SO(3)` rotational invariance and decoupling, sharp `admitsRealPlaneWaves_iff` (and boundary counterexample `not_isWaveAdmissible_of_admitsRealPlaneWaves_counterexample`), relaxed-micromorphic reformulation, Chiriţă–Ghiba strong ellipticity equivalence, and progressive wave speeds and polarizations. |
| `Papers/arxiv_2309_16147/RiccatiAnalysis.lean` | §5 | Definition 5.1 (`IsMatrixLimitingSpeed`), rotated Stroh positivity, Fu–Mielke Theorem 5.2 items 1–4 (`fuMielke_item1_quad_and_decay`, `fuMielke_item2_riccati_and_integral`, `fuMielke_item3_properties`, `fuMielke_item4_secular_unique`, `fuMielke_item4_secular_iff`), exponential decay of `NormedSpace.exp (-(k * x₂) • E)`, and counterexamples to unguarded items 3b, 3d, and 4. |
| `Papers/arxiv_2309_16147/LimitingSpeed.lean` | §§2, 6.2 | Stress-divergence PDE equivalence, Footnote 2 `(E, ν)` characterization (with zero-bulk counterexample), Lemma 6.1 (`voidT_posDef`, `voidQ_posDef`), Propositions 6.2–6.4 (`inPlaneQ2Tilde_posDef`, `directionalAcousticQ_posDef`, `subsonicAcousticQ_posDef`, `limitingSpeed_eq_sInf_subsonic_roots`), characteristic factorization and Chiriţă–Ghiba `T_{\mp}`, repaired Proposition 6.5 (`det_void_pencil_ne_zero_iff`), and counterexamples (`prop65_shear_counterexample`, `lims_unscaled_counterexample`). |
| `Papers/arxiv_2309_16147/HalfSpaceAnsatz.lean` | §§4, 6.1, 7.1 | Half-space `Σ = {x | 0 ≤ x 1}`, traction-free boundary conditions `IsTractionFreeHalfSpaceBC`, far-field decay `IsHalfSpaceDecay`, plane-strain equivalence, Rayleigh ansatz ODE/BC systems (`IsRawRayleighODE`, `IsNormRayleighODE`), exponential Riccati profile `expRayleighProfile`, and full 3D half-space Rayleigh wave reconstruction `rayleighWave_of_secular_kernel`. |
| `Papers/arxiv_2309_16147/StaticImpedance.lean` | §7 | Direct `v = 0` Stroh pencil positivity, exact closed-form static surface impedance matrix `voidImpedanceMatrix_zero_eq`, exact determinant `voidImpedanceMatrix_zero_det_eq`, unconditional positivity under `HasPositiveEnergy` (`HasPositiveEnergy.voidImpedanceMatrix_zero_posDef`), and negative-determinant counterexamples under `IsWaveAdmissible` alone. |
| `Papers/arxiv_2309_16147/RayleighExistence.lean` | §§7–8 | Subsonic impedance inertia and Riccati quadratic identity, transonic negativity `exists_subsonic_voidImpedanceMatrix_det_re_neg`, sharp repaired Theorem 7.1 (`existsUnique_subsonic_secular_root_iff`, `existsUnique_subsonic_secular_root_of_static_nonneg`, `HasPositiveEnergy.existsUnique_subsonic_secular_root`, `HasPositiveEnergy.existsUnique_rayleighWave`, `HasDislocationPositivity.existsUnique_subsonic_secular_root`, `HasDislocationPositivity.existsUnique_rayleighWave`), S235 certification, and two counterexamples to unguarded Theorem 7.1. |

Reusable paper-independent matrix and Stroh/surface-impedance foundations built for this formalization live in:

- `PaperLib/Analysis/Matrix/LyapunovInertia.lean`
- `PaperLib/Analysis/Matrix/StrohFamily.lean`
- `PaperLib/Analysis/Matrix/StrohIntegral.lean`
- `PaperLib/Analysis/Matrix/SurfaceImpedanceVelocity.lean`

## Formalization Notes

This section records mathematical discrepancies found in the compiled source of Emilian Bulgariu, Ionel-Dumitrel Ghiba, Hassam Khan, and Patrizio Neff, *Rayleigh waves in isotropic elastic materials with micro-voids* (`arXiv:2309.16147v1`, `waves-voids.tex`). Each substantive item below is paired with a compiling counterexample theorem and a sharp repaired theorem in `Papers/arxiv_2309_16147/`, all proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Standing admissibility and positive-energy hypotheses are jointly inhabited by the paper's benchmark material `Papers.arxiv_2309_16147.structuralSteelS235` (`structuralSteelS235_hasPositiveEnergy`, `structuralSteelS235_isWaveAdmissible`).

### 1. Footnote 2 (`waves-voids.tex:195–197`): Zero-Bulk-Modulus Boundary in the `(E, ν)` Reformulation

- **Compiled statement**: Footnote 2 states that `\mu_{\rm e} > 0, \lambda_{\rm e} + 2\mu_{\rm e} > 0` implies `(E < 0 \land \nu < -1) \lor (E > 0 \land (-1 < \nu < \frac{1}{2} \lor \nu > 1))`, where `E = \frac{\mu_{\rm e}(3\lambda_{\rm e} + 2\mu_{\rm e})}{\lambda_{\rm e} + \mu_{\rm e}}` and `\nu = \frac{\lambda_{\rm e}}{2(\lambda_{\rm e} + \mu_{\rm e})}`.
- **Discrepancy**: The implication omits the zero-bulk-modulus boundary `3\lambda_{\rm e} + 2\mu_{\rm e} = 0` (where `E = 0` and `\nu = -1`) as well as the denominator singularity `\lambda_{\rm e} + \mu_{\rm e} = 0`.
- **Counterexample**: `Papers.arxiv_2309_16147.footnote2_zero_bulk_counterexample` (`LimitingSpeed.lean`) exhibits a wave-admissible medium with `\mu_{\rm e} = 3, \lambda_{\rm e} = -2` satisfying `\lambda_{\rm e} + \mu_{\rm e} \neq 0`, `E = 0`, and `\nu = -1`.
- **Repair**: `Papers.arxiv_2309_16147.isWaveAdmissible_elastic_iff_young_poisson` (`LimitingSpeed.lean`) proves the exact equivalence under `\lambda_{\rm e} + \mu_{\rm e} \neq 0` and `3\lambda_{\rm e} + 2\mu_{\rm e} \neq 0`.

### 2. Proposition 3.1 (`waves-voids.tex:539–541`): Boundary Case in the Necessary Condition for Real Plane Waves

- **Compiled statement**: Proposition 3.1 asserts that real plane waves exist for all wave numbers `k > 0` if and only if the strict inequalities of Eq. (3.12) (`\mu_{\rm e} > 0`, `\lambda_{\rm e} + 2\mu_{\rm e} > 0`, `\alpha > 0`, and `(\lambda_{\rm e} + 2\mu_{\rm e})\xi > \beta^2`) hold.
- **Discrepancy**: For every `k > 0`, the determinant of `\widetilde{Q}(k)` is proportional to `(\lambda_{\rm e} + 2\mu_{\rm e})\alpha k^2 + ((\lambda_{\rm e} + 2\mu_{\rm e})\xi - \beta^2)`. Consequently, real plane waves still exist for all `k > 0` on the boundary `(\lambda_{\rm e} + 2\mu_{\rm e})\xi = \beta^2` whenever `\alpha > 0` (and likewise when `\alpha = 0` and `(\lambda_{\rm e} + 2\mu_{\rm e})\xi > \beta^2`).
- **Counterexample**: `Papers.arxiv_2309_16147.not_isWaveAdmissible_of_admitsRealPlaneWaves_counterexample` (`PlaneWaves.lean`) constructs a medium arising from `boundaryPlaneWaveRelaxed` with `a_2 = 1/2 > 0` (`\mu_{\rm e} = 1, \lambda_{\rm e} = 0, \alpha = 1, \xi = 2, \beta = -2`) that admits real plane waves in every direction for all `k > 0` while `(\lambda_{\rm e} + 2\mu_{\rm e})\xi = 4 = \beta^2`.
- **Repair**: `Papers.arxiv_2309_16147.MicroVoidsMedium.admitsRealPlaneWaves_iff` (`PlaneWaves.lean`) proves the exact necessary-and-sufficient characterization `\mu_{\rm e} > 0 \land \lambda_{\rm e} + 2\mu_{\rm e} > 0 \land \alpha \ge 0 \land \beta^2 \le (\lambda_{\rm e} + 2\mu_{\rm e})\xi \land (\alpha > 0 \lor \beta^2 < (\lambda_{\rm e} + 2\mu_{\rm e})\xi)`, while `admitsRealPlaneWaves_of_isWaveAdmissible` preserves sufficiency of the strict conditions in Eq. (3.12).

### 3. Theorem 5.2 (`waves-voids.tex:678–728`): Unguarded Claims in Items 3b, 3d, and 4

- **Compiled statement**: For positive-definite `\mathcal{X}, \mathcal{Y} \in \mathbb{R}^{3\times 3}`, arbitrary `\mathcal{Z} \in \mathbb{R}^{3\times 3}`, and limiting speed `\widehat{v} > 0`, Theorem 5.2 asserts for all `0 \le v < \widehat{v}` that: (3b) `\frac{d\mathcal{M}_v}{dv}` is negative definite; (3d) `\mathcal{M}_v` is positive definite for all `0 \le v < \widehat{v}`; and (4) `\det \mathcal{M}_v = 0` has a unique solution `0 \le v < \widehat{v}`.
- **Discrepancies**:
  1. **Item 3b at `v = 0`**: Since `\mathcal{M}_v` is a smooth function of `v^2`, `\frac{d\mathcal{M}_v}{dv}\big|_{v=0} = 0`, which is not negative definite. Negative definiteness holds for `k \neq 0` and `0 < v < \widehat{v}`.
  2. **Item 3d vs. Item 4**: Positive definiteness of `\mathcal{M}_v` for all `0 \le v < \widehat{v}` directly contradicts `\det \mathcal{M}_v = 0` at a subsonic root. In fact, on `[0, \widehat{v})`, a `3 \times 3` Hermitian matrix with positive-definite real part is positive definite if and only if `\mathrm{Re}(\det \mathcal{M}_v) > 0`.
  3. **Item 4 omitted boundary conditions**: For general `(\mathcal{X}, \mathcal{Y}, \mathcal{Z})`, uniqueness holds unconditionally, while existence of a subsonic root `v \in [0, \widehat{v})` holds if and only if `\mathrm{Re}(\det \mathcal{M}_0) \ge 0` and either `\mathrm{Re}(\det \mathcal{M}_0) = 0` or `\mathrm{Re}(\det \mathcal{M}_v) < 0` for some `v \in (0, \widehat{v})`.
- **Counterexamples** (`RiccatiAnalysis.lean`):
  - `Papers.arxiv_2309_16147.fuMielke_item3b_zero_counterexample`: `\mathcal{X} = \mathcal{Y} = I_3, \mathcal{Z} = 0, k = \widehat{v} = 1` gives `\frac{d\mathcal{M}_v}{dv}\big|_{v=0} = 0`.
  - `Papers.arxiv_2309_16147.fuMielke_item3d_and_item4_pos_no_root_counterexample`: Part 1 (`\mathcal{X} = \mathcal{Y} = I_3, \mathcal{Z} = 0`) has `\mathcal{M}_v = \sqrt{1 - v^2}\, I_3 \succ 0` and no root on `[0, 1)`; Part 2 exhibits `(\mathcal{X}_2, \mathcal{Y}_2, \mathcal{Z}_2)` with `\det \mathcal{M}_0 > 0` and `\det \mathcal{M}_{\sqrt{3}/2} = 0`, where `\mathcal{M}_{\sqrt{3}/2}` is not positive definite.
  - `Papers.arxiv_2309_16147.fuMielke_item4_neg_static_det_counterexample`: `\mathcal{X} = \mathcal{Y} = I_3` and skew `\mathcal{Z}` with `\mathcal{Z}_{01} = 2, \mathcal{Z}_{10} = -2` gives `\det \mathcal{M}_0 = -3 < 0`, `\neg \mathcal{M}_0 \succ 0`, and no root on `[0, 1)`.
- **Repairs** (`RiccatiAnalysis.lean`): `fuMielke_item3_properties`, `fuMielke_item4_secular_unique`, and `fuMielke_item4_secular_iff`.

### 4. Proof of Proposition 6.2 (Eq. (6.30), `waves-voids.tex:1054–1057`) and Proposition 6.5 (`waves-voids.tex:1116–1133`): Limiting Speed Formula and Angle Scaling

- **Compiled statements**:
  1. Equation (6.30) in the proof of Proposition 6.2 (`waves-voids.tex:1056`) writes `\widehat{v} = \inf_{\theta \in (-\pi/2, \pi/2)} v_\theta`, where `v_\theta = v\cos\theta` satisfies the directional dispersion relation `\det(\mathcal{Q}_\theta - k^2 v_\theta^2 \mathbb{I}) = 0`.
  2. Proposition 6.5 (`waves-voids.tex:1119, 1131`) states that the characteristic equation Eq. (6.12) has no real roots if and only if `v^2 < \min\{v_s^2, v_m^2\}` (with `v_s^2 = (2\mu_{\rm e} + \lambda_{\rm e})/\varrho_0`), and defines `\widehat{v} \equiv \min\{v_s^2, v_m^2\}`.
- **Discrepancies**:
  1. Because `v_\theta = v\cos\theta` solves `\det(\mathcal{Q}_\theta - k^2 v_\theta^2 \mathbb{I}) = 0`, the limiting wave speed is `\inf_{\theta \in (-\pi/2, \pi/2)} (v_\theta / \cos\theta)`, i.e. the infimum of `v > 0` solving `\det(\mathcal{Q}_\theta - k^2 v^2 \cos^2\theta\, \mathbb{I}) = 0`. Taking the infimum of unscaled `v_\theta` underestimates `\widehat{v}`.
  2. In Proposition 6.5's subsonic condition and limiting-speed definition, the transverse shear speed `v_t = \sqrt{\mu_{\rm e}/\varrho_0}` (from the factor `r^2 + 1 - v^2/v_t^2`) was replaced by the longitudinal speed `v_s = \sqrt{(2\mu_{\rm e} + \lambda_{\rm e})/\varrho_0}`, and the limiting-speed definition additionally omitted the square root. Because `v_m^2 \le v_s^2` always holds, `\min\{v_s^2, v_m^2\} = v_m^2` misses shear-limited media with `v_t < v_m`.
- **Counterexamples** (`LimitingSpeed.lean`):
  - `Papers.arxiv_2309_16147.lims_unscaled_counterexample`: under `HasPositiveEnergy` (`\mu_{\rm e} = 4, \lambda_{\rm e} = 1, \alpha = 1, \xi = 5, \beta = 0, \varrho_0 = \varkappa = 1, k = 1`), the unscaled infimum `\inf v_\theta` is `\le 3/2 < 2 = \widehat{v}(1)`.
  - `Papers.arxiv_2309_16147.prop65_shear_counterexample`: under `HasPositiveEnergy` (`\mu_{\rm e} = \lambda_{\rm e} = 1, \alpha = \xi = 4, \beta = 0, \varrho_0 = \varkappa = 1, k = 1`), `v = 3/2` satisfies `v^2 = 9/4 < 3 = \min\{v_s^2, v_m^2\}`, yet the real root `r = \sqrt{5}/2` makes `\det(r^2 \mathcal{T} + r(\mathcal{R}+\mathcal{R}^T) + \mathcal{Q} - k^2 v^2 \mathbb{I}) = 0`.
- **Repairs** (`LimitingSpeed.lean`): `MicroVoidsMedium.limitingSpeed_eq_sInf_subsonic_roots` and `MicroVoidsMedium.det_void_pencil_ne_zero_iff` with `M.limitingSpeed k = min M.shearSpeed (M.coupledVoidSpeed k)`.

### 5. Theorem 7.1 (`waves-voids.tex:1203–1210`) and Section 1 (Eq. (1.3), `waves-voids.tex:195–210`): Existence of a Subsonic Rayleigh Wave Speed

- **Compiled statement**: Theorem 7.1 claims that under wave admissibility Eq. (1.3) (`\mu_{\rm e} > 0, \lambda_{\rm e} + 2\mu_{\rm e} > 0, \alpha > 0, (\lambda_{\rm e} + 2\mu_{\rm e})\xi > \beta^2`) alone, the secular equation `\det \mathcal{M}_v = 0` has a unique admissible solution `0 \le v < \widehat{v}`.
- **Discrepancies**: Two distinct obstructions prevent unconditional existence under Eq. (1.3) alone:
  1. **Negative static impedance determinant outside positive-definite internal energy**: Under `IsWaveAdmissible` alone, the exact closed-form static determinant (`StaticImpedance.lean`, `voidImpedanceMatrix_zero_det_eq`) can be strictly negative—in both the `E > 0, \nu > 1` regime and the `E < 0, \nu < -1` regime (including relaxed-micromorphic reductions `R.toMicroVoids` with positive micro-scale and curvature moduli). By strict Loewner monotonicity of `v \mapsto \mathcal{M}_v`, `\mathrm{Re}(\det \mathcal{M}_v) < 0` on all of `[0, \widehat{v})`, so no subsonic secular root exists. Under `HasPositiveEnergy`, by contrast, `\mathrm{Re}(\det \mathcal{M}_0) > 0` holds unconditionally (`HasPositiveEnergy.voidImpedanceMatrix_zero_det_pos`).
  2. **Decoupled slow-void regime (`\beta = 0` and `v_m(k) < v_t`)**: Even under `HasPositiveEnergy`, when `\beta = 0` and `v_m(k) < v_t`, the void component decouples from the elastic `(u_1, u_2)` block and attains its limiting speed `v_m(k)` while the elastic Rayleigh block remains strictly positive definite on `[0, v_m(k))`; hence `\mathcal{M}_v \succ 0` and `\det \mathcal{M}_v \neq 0` throughout `[0, \widehat{v}(k))`.
- **Counterexamples** (`StaticImpedance.lean`, `RayleighExistence.lean`):
  - `Papers.arxiv_2309_16147.staticImpedance_neg_det_positiveYoung_poissonGtOne_counterexample`, `staticImpedance_neg_det_negativeYoung_poissonLtNegOne_counterexample`, `relaxedMicromorphic_staticImpedance_neg_det_counterexample`, and `theorem71_neg_static_det_counterexample` (all three regimes satisfy `IsWaveAdmissible`, have `\mathrm{Re}(\det \mathcal{M}_v) < 0` on `[0, \widehat{v}(1))`, and admit no subsonic root).
  - `Papers.arxiv_2309_16147.theorem71_hasPositiveEnergy_zero_beta_no_root_counterexample` (`\varrho_0 = \varkappa = \alpha = \xi = 1, \mu_{\rm e} = 4, \lambda_{\rm e} = 0, \beta = 0, k = 1`) satisfies `HasPositiveEnergy`, has `v_m(1) = \sqrt{2} < 2 = v_t`, and satisfies `\mathcal{M}_v \succ 0` with `\det \mathcal{M}_v \neq 0` on all of `[0, \sqrt{2})`.
- **Repairs** (`RayleighExistence.lean`):
  - Exact iff under `IsWaveAdmissible`: `MicroVoidsMedium.existsUnique_subsonic_secular_root_iff`.
  - Sharp sufficient condition under `IsWaveAdmissible` + `0 \le \mathrm{Re}(\det \mathcal{M}_0)` + `(\beta \neq 0 \lor v_t \le v_m(k))`: `MicroVoidsMedium.existsUnique_subsonic_secular_root_of_static_nonneg`.
  - Under `HasPositiveEnergy` + `(\beta \neq 0 \lor v_t \le v_m(k))`: `MicroVoidsMedium.HasPositiveEnergy.existsUnique_subsonic_secular_root` and `MicroVoidsMedium.HasPositiveEnergy.existsUnique_rayleighWave`.
  - Unconditional existence and uniqueness for the paper's relaxed-micromorphic dislocation-positivity model (where `\beta = -(2\mu_{\rm e} + 3\lambda_{\rm e}) < 0` automatically excludes `\beta = 0`): `RelaxedMicromorphicMedium.HasDislocationPositivity.existsUnique_subsonic_secular_root` and `RelaxedMicromorphicMedium.HasDislocationPositivity.existsUnique_rayleighWave`.

### 6. Minor Typographical Corrections and Strong-Ellipticity Clarification

The following typographical slips and quantifier adjustments in displayed equations conflict with the surrounding derivations in `waves-voids.tex` and are harmonized with the paper's intended expressions throughout the formalization:

- **Eq. (2.1)** (`waves-voids.tex:275`): `a_2 \|\skw \Curl P\|` omits the square exponent present in `waves-voids.tex:360, 396`; formalized with `‖infinitesimalRotation (curlMatrix P x)‖ ^ 2` in `Defs.lean`.
- **Eq. (3.15)–(3.16)** (`waves-voids.tex:553–560`, `PlaneWaves.lean`): Eq. (3.16) prints the coupling term of `W(X, c, b)` as `+ b \,\tr(X)\, c` instead of `+ \beta \,\tr(X)\, c`, and the strong-ellipticity condition in Eq. (3.15) restricts the quantifiers to simultaneously nonzero `m, \eta, \vartheta \in \mathbb{R}^3 \setminus \{0\}` (with `\theta \in \mathbb{R}`). Requiring `\vartheta \neq 0` and `m, \eta \neq 0` simultaneously prevents testing `(m \otimes \eta, \theta)` independently of `\vartheta`, so the literal condition still holds on the boundary `(\lambda_{\rm e} + 2\mu_{\rm e})\xi = \beta^2` with `\alpha > 0` (and when `\alpha = 0` with `(\lambda_{\rm e} + 2\mu_{\rm e})\xi > \beta^2`). Quantifying over all `m, \eta, b \in \mathbb{R}^3` and `c \in \mathbb{R}` with `(m \otimes \eta, c, b) \neq (0, 0, 0)` (with `\beta` in place of `b` in the coupling term) restores exact equivalence with Eq. (3.12) (`IsWaveAdmissible`), as formalized in `PlaneWaves.lean`.
- **Eq. (4.1)** (`waves-voids.tex:621`): writes `\sigma_{i3} = 0` on the plane `x_2 = 0` instead of `\sigma_{i2} = 0` (matching Eq. (4.5), `waves-voids.tex:653–655`).
- **Eq. (4.4)** (`waves-voids.tex:649`): the final term of the third PDE writes `-\beta \frac{\partial u_1}{\partial x_2}` instead of `-\beta \frac{\partial u_2}{\partial x_2}` (from `-\beta \operatorname{div} u` in Eq. (2.17)).
- **Eq. (6.17)** (`waves-voids.tex:991`): entry `(1,3)` of `Q_2(k)` prints `\beta k m a_1` instead of `\beta k m_1`.
- **Eq. (5.3)** (`waves-voids.tex:695, 701`) and **Section 7 Riccati equations** (`waves-voids.tex:1154, 1189`): Eq. (5.3) prints `\mathcal{R}^T` for `\mathcal{Z}^T` and `k v^2 \mathbb{I}` for `k^2 v^2 \mathbb{I}`, and the Section 7 Riccati equations similarly omit the exponent `2` on `k` (matching Eq. (5.2), Eq. (6.8), and the Section 7 integral formula); `voidImpedanceMatrix` uses `voidQ k - (k ^ 2 * v ^ 2) • 1`.
- **Section 8** (`waves-voids.tex:1223, 1231`): the symbolic formulas for `\lambda_{\text{macro}}` and `\mu_{\text{macro}}` are swapped relative to their printed numerical values (`121.154` GPa and `80.7692` GPa), and `\kappa\kappa_{\text{macro}}` is printed for `\kappa_{\text{macro}}`. The benchmark `structuralSteelS235Relaxed` in `Defs.lean` matches the exact rational values of the constitutive parameters `(7850, 1.5, 3150/13, 2100/13, 10, -12600/13, 75600/13)` used in Section 8.
