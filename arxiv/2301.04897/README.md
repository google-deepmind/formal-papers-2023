# Geometrical Properties of a Point-like Global Monopole Spacetime (`arXiv:2301.04897v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Absos Ali Shaikh, Faizuddin Ahmed, and
Biswa Ranjan Datta, *"Geometrical Properties of a Point-like Global Monopole Spacetime"*
(`arXiv:2301.04897v2`).

**Verification scope**: All declarations in `Papers.arxiv_2301_04897` compile with zero `sorry`
and pass axiom auditing strictly under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`), with no megatheorems or conjecture axioms. Every formalizable compiled claim in
Sections 1–5 of `main.tex` is proved faithfully on the smooth
`4`-dimensional connected Lorentzian manifold `(pgmOpen, pgmMetric α hα)`, together with formal
standard-Lean-axioms refutations and adjusted formulations (detailed in `## Formalization Notes`) for the
paper's sign convention shift (`-I_R` vs. Section 2's `I_R`), missing `π` factor in Section 4
displays, literal Chaki `g`-orthogonal GQE claim, literal projective compatibility slot order,
omitted `"2-forms"` in Proposition 3.2(ii), Remark (iv), and display typos. Section 6 is a
prose conclusion with no additional theorems.

## Formalization Notes

All formal refutations, counterexamples, and amended statements below are proved strictly under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) in `namespace
Papers.arxiv_2301_04897` on the genuine smooth `4`-dimensional connected Lorentzian point-like
global monopole (PGM) manifold `(pgmOpen, pgmMetric α hα)`.

### 1. Curvature Sign Convention (`I_R` vs. `-I_R`) in Sections 1, 3, 4, and 5

Section 2 of `main.tex` (`arXiv:2301.04897v2`, ll. 120, 128) defines
the curvature operator and lowered Riemann tensor by
$$\mathcal{I}_R(\eta_1, \eta_2) = [\nabla_{\eta_1}, \nabla_{\eta_2}] - \nabla_{[\eta_1, \eta_2]}, \qquad I(\iota_1, \iota_2, \iota_3, \iota_4) = g(\mathcal{I}(\iota_1, \iota_2)\iota_3, \iota_4).$$
This convention agrees with the `(1, 3)` curvature displays Eq. (5.1) (,
`main.tex:767`) and Eq. (5.2) (, `main.tex:784–786`) as well as the sign `-1/3` in
`P · ζ = -(1/3) Q(S, ζ)` (`main.tex:442, 497, 556, 611–615`). However, the explicit `(0, 4)`, Ricci,
scalar-curvature, and pseudosymmetric factor expressions in Section 1 (`main.tex:98`), Section 3
(`main.tex:311, 316–317, 321, 327, 329, 344–348, 353–355, 360–361, 367–374, 423–430, 442, 451–453, 459–466, 497, 505–506, 511–516, 556, 577–604, 633`), Section 4 (`main.tex:701, 705–706, 723–724, 733–737`), and Section 5 (`main.tex:754, 792, 807–818, 831–835`) instead use `-I_R`. Under the Section 2 `I_R` definition:

- `R_{3434} = -(1 - α²) r² sin² θ`, `S_{33} = 1 - α²`, `S_{44} = (1 - α²) sin² θ`, and `κ = 2(1 - α²)/r²`
  (`Spacetime.lean`: `riemannTensor_pgmCoordVec_two_three`, `ricciTensor_pgmCoordVec_two_two`,
  `ricciTensor_pgmCoordVec_three_three`, `scalarCurvature_pgmMetric`).
  - Refutation of Eq. (3.2) (`main.tex:311`):
    `Papers.arxiv_2301_04897.riemannTensor_pgmCoordVec_two_three_ne_paper_display` (`Spacetime.lean:770`).
- `S² = ((1 - α²)/r²) S` and `R = (r² / (2(1 - α²))) S ∧ S` for `α² ≠ 1`
  (`PseudosymmetricCurvature.lean`: `ricciPower_two_pgmMetric`, `riemannTensor_eq_smul_kulkarniNomizu_ricci`).
  - Refutations of Proposition 3.1(i),(iii) and Theorem 3.1(x) (`main.tex:327, 329, 633`):
    `Papers.arxiv_2301_04897.ricciPower_two_ne_paper_display` (`PseudosymmetricCurvature.lean:126`) and
    `Papers.arxiv_2301_04897.riemannTensor_ne_paper_kulkarni_ricci` (`PseudosymmetricCurvature.lean:442`).
- `C · ζ = ((-1 + α²)/(6 r²)) Q(g, ζ)`, `W · ζ = ((-1 + α²)/(6 r²)) Q(g, ζ)`, and
  `K · ζ = ((-1 + α²)/(2 r²)) Q(g, ζ)` for `ζ ∈ {R, S, C, W, P, K}` (`PseudosymmetricAlgebra.lean`)
  and `ζ = T` (`EnergyMomentum.lean`), opposite in sign to the printed `-((-1 + α²)/(6 r²))` and
  `-((-1 + α²)/(2 r²))` factors.
  - Refutations of Propositions 3.3–3.5 and Theorem 3.1(i)–(iii) (`main.tex:442, 497, 556, 577–604`):
    `Papers.arxiv_2301_04897.not_isPseudosymmetric04_props_33_to_35_paper_sign` (and specialized
    companions `not_isPseudosymmetric04_weylEndo_riemann_paper_sign`,
    `not_isPseudosymmetric04_weylEndo_weyl_paper_sign`,
    `not_isPseudosymmetric04_concircularEndo_riemann_paper_sign`,
    `not_isPseudosymmetric04_conharmonicEndo_riemann_paper_sign`, `PseudosymmetricAlgebra.lean:1258–1342`).
  - Refutations of Theorem 4.1(i)–(iii) (`main.tex:733, 735, 737`):
    `Papers.arxiv_2301_04897.not_isPseudosymmetric02_weylEndo_pgmStressEnergyTensor_paper_sign`,
    `Papers.arxiv_2301_04897.not_isPseudosymmetric02_concircularEndo_pgmStressEnergyTensor_paper_sign`, and
    `Papers.arxiv_2301_04897.not_isPseudosymmetric02_conharmonicEndo_pgmStressEnergyTensor_paper_sign`
    (`EnergyMomentum.lean:848–880`).
- In Section 5, `(£_{∂_θ} S)_{44} = +(1 - α²) sin(2θ)` agrees with contracting Eq. (5.2)
  `(£_{∂_θ} R̃)^3_{434} = (1 - α²) sin(2θ)` (`main.tex:784–786`), whereas Eq. (5.3) (,
  `main.tex:792`) prints `-(1 - α²) sin(2θ)`. Likewise the `(0, 4)` Lie-derivative displays
  (`main.tex:807–818, 831–835`) negate `I_R`, while the inheritance ratios `2/r`, `2 cot θ`, and
  `2(λ + μ r cot θ)/r` are unchanged (`Collineations.lean:547–655`).
  - Refutation of Eq. (5.3) (`main.tex:792`):
    `Papers.arxiv_2301_04897.lieDeriv02_ricci_pgmTheta_three_three_ne_eq53` (`Collineations.lean:448`),
    repaired by `lieDeriv02_ricci_pgmTheta_three_three` (`Collineations.lean:441`).

All Section 3–5 theorems are formalized consistently under Section 2's `I_R`.

### 2. Chaki Mutually `g`-Orthogonal Generalized Quasi-Einstein Claim (Definition 2.2, Proposition 3.1(ii), Theorem 3.1(xi))

Definition 2.2 (, `main.tex:179–184`) defines a generalized quasi-Einstein
manifold via Chaki's decomposition $S = \alpha g + \beta\,\Theta \otimes \Theta + \gamma\,(\Theta \otimes \Sigma + \Sigma \otimes \Theta)$ with **mutually $g$-orthogonal** `1`-forms $\Theta$ and $\Sigma$ ($g(\Theta^\sharp, \Sigma^\sharp) = 0$). Proposition 3.1(ii) (`main.tex:328`) and Theorem 3.1(xi) (`main.tex:638–639`) state that PGM spacetime satisfies this definition and give explicit expressions for $(\alpha, \beta, \gamma, \Theta, \Sigma)$.

- **Counterexample and formalization**:
  - `Papers.arxiv_2301_04897.not_isChakiGeneralizedQuasiEinstein_pgmMetric`
    (`PseudosymmetricCurvature.lean:231`) proves that whenever $\alpha^2 \neq 1$, no smooth
    scalars $(a, b, c)$ and mutually $g$-orthogonal $1$-forms $(\Theta, \Sigma)$ can satisfy
    $S = a g + b\,\Theta \otimes \Theta + c\,(\Theta \otimes \Sigma + \Sigma \otimes \Theta)$ at
    `pgmEquatorialPt` (exhausting all cases $a = 0$, $a \neq 0, \lambda$, and $a = \lambda$).
  - `Papers.arxiv_2301_04897.not_thm31_xi_chaki_gqe_pgmMetric`
    (`PseudosymmetricCurvature.lean:854`) proves for every $\alpha \neq 0$ that the specific tuple
    listed in Theorem 3.1(xi) (`main.tex:638–639`) fails **both** mutual $g$-orthogonality
    $g(\Theta^\sharp, \Sigma^\sharp) = 0$ and the Ricci tensor equation at `pgmEquatorialPt`.
- **Repairs**:
  - `Papers.arxiv_2301_04897.isOrthogonalGeneralizedQuasiEinstein_pgmMetric`
    (`PseudosymmetricCurvature.lean:350`) proves PGM spacetime is generalized quasi-Einstein in
    Shaikh's orthogonal sense (cited at `main.tex:186`): $S = 0 \cdot g + (1 - \alpha^2)\,\mathrm{d}\theta \otimes \mathrm{d}\theta + (1 - \alpha^2)\sin^2\theta\,\mathrm{d}\phi \otimes \mathrm{d}\phi$ with $g$-orthogonal $1$-forms $\mathrm{d}\theta, \mathrm{d}\phi$.
  - `Papers.arxiv_2301_04897.pgmRicci_nonOrthogonal_null_chaki_decomposition`
    (`PseudosymmetricCurvature.lean:368`) gives a valid Chaki-type algebraic decomposition using
    **non-orthogonal** null $1$-forms $\Theta = \mathrm{d}t - \alpha^{-1}\mathrm{d}r$ and $\Sigma = \mathrm{d}t + \alpha^{-1}\mathrm{d}r$ ($g^{-1}(\Theta, \Sigma) = -2 \neq 0$).
  - `Papers.arxiv_2301_04897.isMQuasiEinstein_two_pgmMetric` (`PseudosymmetricCurvature.lean:142`)
    confirms the `2`-quasi-Einstein part of Proposition 3.1(ii) for $\alpha^2 \neq 1$.

### 3. Projective Compatibility Slot Placement (Definition 2.7, Proposition 3.1(iv), Theorem 3.1(xii), Theorem 4.1(iv))

Definition 2.7 (`main.tex:236`) writes the $\zeta$-compatibility condition for a symmetric $(0, 2)$ tensor $\nu$ (with raised endomorphism $\mathcal{I}_\nu$) as
$$\zeta(\mathcal{I}_\nu \eta_1, \iota, \eta_2, \eta_3) + \zeta(\mathcal{I}_\nu \eta_2, \iota, \eta_3, \eta_1) + \zeta(\mathcal{I}_\nu \eta_3, \iota, \eta_1, \eta_2) = 0.$$
When $\zeta$ is pair-symmetric ($\zeta(a, b, c, d) = \zeta(c, d, a, b)$, as holds for $R, C, W, K$), this condition (`IsCompatibleBilin04`) is equivalent to Mantica–Molinari first-pair compatibility (`IsFirstPairCompatibleBilin04`, placing $(\mathcal{I}_\nu \eta_i, \iota)$ in the last two slots $\zeta(\eta_j, \eta_k, \mathcal{I}_\nu \eta_i, \iota)$). For the non-pair-symmetric projective tensor $P$, literal Definition 2.7 fails for both $S$ and $T$ when $\alpha^2 \neq 1$ (and $\tau \neq 0$).

- **Counterexample and formalization**:
  - `Papers.arxiv_2301_04897.not_isCompatibleBilin04_ricci_projective_pgmMetric`
    (`PseudosymmetricCurvature.lean:655`, evaluating at $(\partial_\theta, \partial_t, \partial_\theta, \partial_t)$ on `pgmEquatorialPt`, where the cyclic sum is $-(1 - \alpha^2)^2 / 3 \neq 0$).
  - `Papers.arxiv_2301_04897.not_isCompatibleBilin04_stressEnergy_projective_pgmMetric`
    (`EnergyMomentum.lean:1076`) and `projectiveTensor_metricOp_stressEnergy_equatorial_cyclic`
    (`EnergyMomentum.lean:1057`, evaluating at $(\partial_t, \partial_\theta, \partial_\theta, \partial_t)$, where the cyclic sum is $-(1 - \alpha^2)^2 / (3\tau) \neq 0$).
- **Repairs**:
  - `Papers.arxiv_2301_04897.isFirstPairCompatibleBilin04_ricci_projective_pgmMetric`
    (`PseudosymmetricCurvature.lean:637`) and
    `Papers.arxiv_2301_04897.isFirstPairCompatibleBilin04_stressEnergy_projective_pgmMetric`
    (`EnergyMomentum.lean:1043`), together with both slot-order forms for $R, C, W, K$.

### 4. Proposition 3.2(ii) Omitted `"2-forms"` (`main.tex:383`)

Proposition 3.2(ii) (, `main.tex:383`) reads `"its conformal curvature C is recurrent for the 1-form {0, 1/r, 0, 0}"`, omitting `"2-forms"` (whereas Remark (i) at `main.tex:665` states $C$ is not recurrent, and Theorem 3.1(vi) at `main.tex:622` specifies `"its conformal curvature 2-forms are recurrent"`).

- **Counterexample and formalization**: `Papers.arxiv_2301_04897.not_isRecurrent04_weyl_pgmMetric`
  (`PseudosymmetricCurvature.lean:702`), showing $(\nabla_{\partial_\theta} C)(\partial_t, \partial_r, \partial_t, \partial_\theta) = (1 - \alpha^2)/2 \neq 0$ while $C(\partial_t, \partial_r, \partial_t, \partial_\theta) = 0$ whenever $\alpha^2 \neq 1$.
- **Formalization**: `Papers.arxiv_2301_04897.isRecurrentCurvatureTwoForm04With_weyl_pgmMetric`
  (`PseudosymmetricCurvature.lean:765`), proving the conformal curvature `2`-forms are recurrent for `(pgmR x)⁻¹ • pgmCoordForm 1 x`.

### 5. Remark (iv) on Ricci-Generalized Pseudosymmetry (`main.tex:675`)

Remark (iv) (`main.tex:675`) asserts `"it is not Ricci generalized pseudosymmetric (i.e., R·R and Q(S,R) are not linearly independent)"`. Because PGM spacetime is semisymmetric (`R · R = 0`, `isCurvatureSemiSymmetric_pgmMetric`) and `Q(S, R) = 0` identically (`tachibana04_ricci_riemann_pgmMetric_eq_zero`), the condition `R · R = f̃ Q(S, R)` holds for **every** scalar function `f̃` on `pgmOpen`.

- **Formal proof**: `Papers.arxiv_2301_04897.isPseudosymmetric04_ricci_curvature_riemann_pgmMetric`
  (`PseudosymmetricAlgebra.lean:673`).

### 6. Missing Factor of `π` in Section 4 Displays (`main.tex:699–725`)

Section 4 (`main.tex:699`) specifies $\tau = 8\pi G / c^4$ with natural units $c = G = 1$ ($\tau = 8\pi$), yet the component displays for $T_{11}, T_{22}$ (`main.tex:701`), $\nabla T$ (`main.tex:705–706`), and $\mathcal{C}^1, \mathcal{W}^1, \mathcal{K}^1, \mathcal{Q}^1$ (`main.tex:711–724`) replace $\tau = 8\pi$ by $8$ (in addition to the `-I_R` sign in $T, \nabla T, \mathcal{Q}^1$).

- **Refutations** (`τ = pgmPhysicalTau = 8 * Real.pi`, `α ≠ 0`, `α² ≠ 1`):
  `Papers.arxiv_2301_04897.pgmStressEnergyTensor_00_ne_paper_display` and
  `Papers.arxiv_2301_04897.pgmStressEnergyTensor_11_ne_paper_display` (`EnergyMomentum.lean:223, 241`).
- **Formalization**: Section 4 results are proved parametrically for arbitrary $\tau \neq 0$ (`pgmStressEnergyTensor_eq`, `pgmStressEnergyTensor_pgmCoordVec`, `derivBilinearTensor_pgmStressEnergyTensor_pgmCoordVec`, `tachibana02_pgmStressEnergyTensor_pgmCoordVec`, `endoDeriv02_*_pgmStressEnergyTensor_pgmCoordVec`, `pgmEnergyMomentumProperties`, `pgmEnergyMomentum_benchmark_half`).

### 7. Coordinate-Display Sign and Index Typos in Sections 3 and 5

- **`\mathcal{V}^5_{2323,2}` (`main.tex:513`)**: printed as $-(1 + 1/\alpha^2)/r$ instead of $(\alpha^2 - 1)/(r\alpha^2)$. Refuted by `Papers.arxiv_2301_04897.derivFourTensor_conharmonicTensor_2323_2_ne_paper_display` (`EinsteinAndTensors.lean:987`) and repaired in `derivFourTensor_conharmonicTensor_pgmCoordVec` (`EinsteinAndTensors.lean:959`).
- **`\mathcal{Z}^5 = P \cdot W` (`main.tex:480, 483, 485`)**: sign discrepancies $\mathcal{Z}^5_{1224,14} = +\mathcal{Z}^5_{1214,42}$ (printed with `-`), $\mathcal{Z}^5_{2434,23} = +\mathcal{Z}^5_{2334,42}$ (printed with `-`), and index typo $\mathcal{Z}^5_{2334,23}$ (zero) for $\mathcal{Z}^5_{2334,24}$. Refuted by `Papers.arxiv_2301_04897.endoDeriv04_projectiveCurvature_concircular_Z5_typos` (`PseudosymmetricAlgebra.lean:1067`) and repaired in `endoDeriv04_projectiveCurvature_concircular_pgmCoordVec`.
- **`\mathcal{Z}^8 = P \cdot P` (`main.tex:537` vs. `539`)**: `main.tex:537` prints `Z^8_{3432,24}` in an equality chain equal to `-(-1+α²)² sin² θ / (9 α²)`, whereas `main.tex:539` prints `+(-1+α²)² sin² θ / (9 α²)` for `Z^8_{3432,24}` (matching the first-pair antisymmetric partner `Z^8_{3432,42}` in `537`). Refuted by `Papers.arxiv_2301_04897.endoDeriv04_projectiveCurvature_projective_Z8_typo` (`PseudosymmetricAlgebra.lean:1205`) and repaired in `endoDeriv04_projectiveCurvature_projective_pgmCoordVec`.
- **Eq. (5.1) (`main.tex:768`)**: prints $\widetilde{R}^3_{334} = -(1 - \alpha^2)$ instead of $\widetilde{R}^4_{334} = -(1 - \alpha^2)$. Refuted by `Papers.arxiv_2301_04897.curvatureTensor_pgmCoordVec_two_three_two_ne_eq51` (`Collineations.lean:278`) and proved accurately in `curvatureTensor_pgmCoordVec_two_three_two` (`Spacetime.lean:738`).

## Source & Attribution

- **Title**: *Geometrical Properties of a Point-like Global Monopole Spacetime*
- **Author(s)**: Absos Ali Shaikh, Faizuddin Ahmed, Biswa Ranjan Datta
- **Copyright**: Copyright © 2023 Absos Ali Shaikh, Faizuddin Ahmed, Biswa Ranjan Datta (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.04897 (`arXiv:2301.04897v2`); arXiv gr-qc (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

- [`Papers/arxiv_2301_04897/`](Papers/arxiv_2301_04897/) — Root entry point re-exporting all six submodules.
- [`Spacetime.lean`](Papers/arxiv_2301_04897/Spacetime.lean) — Regular spherical coordinate domain `pgmOpen` (`PgmManifold`), monopole parameter `pgmAlpha`, metric `pgmMetric α hα`, orthonormal frame, Lorentzian signature & time orientation, Christoffel symbols `pgmChristoffel`, Levi-Civita connection, `(1, 3)`/`(0, 4)` Riemann curvature, Ricci tensor/operator, and scalar curvature (`Eqs. (1.1), (3.1)–(3.3), (5.1)`).
- [`EinsteinAndTensors.lean`](Papers/arxiv_2301_04897/EinsteinAndTensors.lean) — Orthogonal metric splitting `pgmBilin0 + pgmBilin1`, covariant derivatives (`∇Ric, ∇Rm, ∇C, ∇W, ∇K, ∇P`), Chaki pseudosymmetry and weak symmetry of `Rm`, Chaki pseudo-Ricci symmetry and recurrent `1`-forms of `Ric`, and component displays `V¹..V⁵`.
- [`PseudosymmetricAlgebra.lean`](Papers/arxiv_2301_04897/PseudosymmetricAlgebra.lean) — Algebraic `endoDeriv04` / `endoDeriv02` master engine for `(C, W, K, P)` on `Rm, Ric, C, W, K, P`, semisymmetry (`R · R = 0`), Remark (iv) refutation (`R · R = f • Q(S, R)`), `H¹..H⁶` / `Z¹..Z⁸` coordinate displays, and Propositions 3.3–3.5 with `-I_R` refutations.
- [`PseudosymmetricCurvature.lean`](Papers/arxiv_2301_04897/PseudosymmetricCurvature.lean) — Proposition 3.1 (`Ein(2)`, `2`-quasi-Einstein, orthogonal GQE & null Chaki repairs, `R = (r²/(2(1-α²))) S ∧ S`, Roter type, compatibility), Proposition 3.2, Theorem 3.1 (`pgmCurvatureProperties` + explicit `(xi)` refutation), Corollary, Remarks (i)–(vi), and `α = 1/2` benchmark.
- [`EnergyMomentum.lean`](Papers/arxiv_2301_04897/EnergyMomentum.lean) — General pseudo-Riemannian `stressEnergyTensor`, PGM `pgmStressEnergyTensor`, exact algebraic formula, `∇T`, `C · T`, `W · T`, `K · T`, `Q(g, T)`, Theorem 4.1 (`pgmEnergyMomentumProperties`), missing-`π`/sign/compatibility refutations, and `α = 1/2, τ = 8π` benchmark.
- [`Collineations.lean`](Papers/arxiv_2301_04897/Collineations.lean) — `(0, 4)` generalized curvature inheritance (Definition 2.13), Killing/non-Killing coordinate fields, `(1, 3)` and Ricci collineations, non-inheritance along `∂_θ`, `(0, 4)` inheritance along `∂_r, ∂_θ, λ ∂_r + μ ∂_θ`, Theorem 5.1, Remark 5.3 inequivalence, and Eq. (5.1)/(5.3) refutations.

Built atop canonical `TauCeti` (`ContMDiffNondegenerateMetric`, `CovariantDerivative`) and
reusable `PaperLib` modules:
- `PaperLib.Geometry.Lorentzian.Basic`
- `PaperLib.Geometry.PseudoRiemannian.ContractedBianchi`
- `PaperLib.Geometry.PseudoRiemannian.Conformal.WeylCurvature`
- `PaperLib.Geometry.Riemannian.Pseudosymmetry`
- `PaperLib.Geometry.PseudoRiemannian.Pseudosymmetry`
- `PaperLib.Geometry.PseudoRiemannian.RecurrentCurvature`
- `PaperLib.Geometry.PseudoRiemannian.CurvatureInheritance`

## Coordinate Chart & Conventions

- **Domain and index convention**: `pgmOpen = {x ∈ EuclideanSpace ℝ (Fin 4) | 0 < x 1 ∧ x 2 ∈ (0, π)}` models the regular smooth connected coordinate chart (`r > 0`, `0 < θ < π`, avoiding the coordinate singularities at `r = 0` and `θ ∈ {0, π}`, rather than restricting to `0 ≤ θ ≤ π/2` as written in `main.tex:98`), with zero-based coordinate indices `0 = t, 1 = r, 2 = θ, 3 = φ` matching the paper's `1 = t, 2 = r, 3 = θ, 4 = φ`.
- **Defect parameter**: Theorems are proved for arbitrary `α ≠ 0` (and `α² ≠ 1` for non-Minkowski / division-by-`1 - α²` statements), strictly generalizing `α = √(1 - 8 π η₀²) ∈ (0, 1)` (`pgmAlpha η₀`, proved in `Spacetime.lean` for `0 < 8 π η₀² < 1`).
- **Curvature convention**: Follows Section 2 (`main.tex:120, 128`) directly:
  $\mathcal{I}_R(X, Y) = [\nabla_X, \nabla_Y] - \nabla_{[X, Y]}$ and $R(X, Y, Z, W) = g(\mathcal{I}_R(X, Y) Z, W)$.

## Source Correspondence

| Source (`main.tex`) | Description | Formalization (`Papers.arxiv_2301_04897`) |
|:--- |:--- |:--- |
| Eq. (1.1), ll. 95–98 | PGM metric `ds²`, defect parameter `α` | `pgmOpen`, `pgmAlphaSq`, `pgmAlpha`, `pgmMetric`, `isLorentzianMetric_pgmMetric`, `pgmTimeOrientation` |
| Defs. 2.1–2.9, ll. 154–256 | Pseudosymmetry, Chaki/orthogonal GQE, `Ein(2)`, Roter, weak/Chaki symmetry, compatibility, recurrent forms, Venzi spaces | `PaperLib.Geometry.{Riemannian.Pseudosymmetry,PseudoRiemannian.{Pseudosymmetry,RecurrentCurvature}}` |
| Defs. 2.10–2.13, ll. 260–283 | Motions, `(1, 3)` & Ricci inheritance/collineation, `(0, 4)` generalized curvature inheritance | `PaperLib.Geometry.PseudoRiemannian.CurvatureInheritance`, `IsGeneralizedCurvatureInheritance04`, `IsCurvatureInheritance04`, `IsCurvatureCollineation04` |
| Eq. (3.1), ll. 295–303 | Metric components & Christoffel symbols | `pgmMetric_pgmCoordVec`, `pgmChristoffel`, `leviCivitaConnection_pgmCoordVec` |
| Eqs. (3.2)–(3.3), ll. 311–321 | Curvature `Rm`, Ricci `S`, scalar curvature `κ` | `riemannTensor_pgmMetric_apply`, `ricciTensor_pgmMetric_apply`, `scalarCurvature_pgmMetric` |
| Prop. 3.1, ll. 323–337 | Not Einstein / quasi-Einstein; `Ein(2)`; `2`-quasi-Einstein; orthogonal GQE & non-orthogonal null Chaki repairs; `R = (r²/(2(1-α²))) S ∧ S`; Roter type; compatibility (repaired) | `not_isEinstein_pgmMetric`, `not_isQuasiEinstein_pgmMetric`, `isEin2_pgmMetric`, `isMQuasiEinstein_two_pgmMetric`, `isOrthogonalGeneralizedQuasiEinstein_pgmMetric`, `pgmRicci_nonOrthogonal_null_chaki_decomposition`, `riemannTensor_eq_smul_kulkarniNomizu_ricci`, `isRoterType_pgmMetric`, `isGeneralizedRoterType_pgmMetric`, `isCompatibleBilin04_ricci_*`, `isFirstPairCompatibleBilin04_ricci_projective_pgmMetric` |
| Displays `V¹, V², C, P, V³`, ll. 341–375 | Components of `∇Rm, ∇Ric, C, P, ∇C` | `derivFourTensor_riemannTensor_pgmCoordVec`, `derivRicciTensor_pgmCoordVec`, `weylTensor_pgmCoordVec`, `projectiveTensor_pgmCoordVec`, `derivFourTensor_weylTensor_pgmCoordVec` |
| Prop. 3.2, ll. 378–392 | Recurrent Ricci `1`-forms, Weyl `2`-forms (repairing `(ii)`), Venzi `R`-space, Chaki pseudosymmetry, semisymmetry & `0`-pseudosymmetry | `prop32_pgmCurvatureProperties`, `isCurvatureSemiSymmetric_pgmMetric`, `isSemiAndZeroPseudosymmetric_all_pgmMetric` |
| Displays `Z¹..Z³, H¹..H³`, Prop. 3.3, ll. 401–444 | Weyl & projective pseudosymmetry relations and components | `isPseudosymmetric04_endo_*`, `isPseudosymmetric04_projectiveCurvature_all_pgmMetric`, `tachibana04_*_pgmCoordVec`, `endoDeriv04_weylEndo_*_pgmCoordVec`, `endoDeriv04_projectiveCurvature_weyl_pgmCoordVec` |
| Displays `W, V⁴, Z⁴, Z⁵, H⁴`, Prop. 3.4, ll. 449–499 | Concircular components, `∇W`, `W · R`, `P · W` (with `Z⁵` typos repaired) | `concircularTensor_pgmCoordVec`, `derivFourTensor_concircularTensor_pgmCoordVec`, `endoDeriv04_concircularEndo_riemann_pgmCoordVec`, `endoDeriv04_projectiveCurvature_concircular_pgmCoordVec` |
| Displays `K, V⁵, Z⁶..Z⁸, H⁵, H⁶`, Prop. 3.5, ll. 503–558 | Conharmonic components, `∇K` (`V⁵_{2323,2}` repaired), `K · R`, `P · K`, `P · P` (`Z⁸` typo repaired) | `conharmonicTensor_pgmCoordVec`, `derivFourTensor_conharmonicTensor_pgmCoordVec`, `endoDeriv04_conharmonicEndo_riemann_pgmCoordVec`, `endoDeriv04_projectiveCurvature_{conharmonic,projective}_pgmCoordVec` |
| Thm. 3.1, Cor., ll. 567–655 | Complete curvature properties `(i)–(xii)` (repaired `(xi)–(xii)`) and Tamássy–Binh weak symmetry | `pgmCurvatureProperties`, `cor_chaki_and_weaklySymmetric_pgmMetric` |
| Remark (i)–(vi), ll. 660–684 | Non-recurrence, non-Codazzi / non-cyclic-parallel, non-Venzi, Remark (iv) refutation (`R · R = f • Q(S, R)`), non-Einstein, non-`2`-form recurrence | `remark_pgmCurvatureProperties`, `isPseudosymmetric04_ricci_curvature_riemann_pgmMetric` |
| Sect. 4 & Thm. 4.1, ll. 695–743 | Stress energy-momentum `T`, `∇T`, `C · T`, `W · T`, `K · T`, `Q(g, T)`, compatibility of `T` | `stressEnergyTensor`, `pgmStressEnergyTensor_eq`, `pgmStressEnergyTensor_pgmCoordVec`, `derivBilinearTensor_pgmStressEnergyTensor_pgmCoordVec`, `tachibana02_pgmStressEnergyTensor_pgmCoordVec`, `endoDeriv02_*_pgmStressEnergyTensor_pgmCoordVec`, `pgmEnergyMomentumProperties` |
| Sect. 5, Thm. 5.1 & Rems. 5.1–5.3, ll. 752–868 | Killing fields `∂_t, ∂_φ`, non-Killing `∂_r, ∂_θ`, `(1, 3)`/`(0, 4)` collineations & inheritances, `(1, 3)` vs. `(0, 4)` inequivalence | `isKillingField_*`, `not_isKillingField_*`, `isCurvatureCollineation13_pgmR`, `isRicciCollineation_pgmR`, `not_exists_is{Curvature,Ricci}Inheritance*`, `isCurvatureInheritance04_*`, `not_isCurvatureCollineation04_pgmR`, `pgmSymmetryProperties`, `curvatureInheritance_13_vs_04_inequivalent` |

## Formalization Context

- `pgmAlpha_benchmark_half` (`Spacetime.lean:177`): constructs `η₀ = √(3 / (32π))` yielding `α = 1/2`, `0 < 8π η₀² < 1`, and `α² ≠ 1`.
- `pgmCurvature_benchmark_half` (`PseudosymmetricCurvature.lean:1439`): verifies jointly at `α = 1/2` and `pgmEquatorialPt` that `IsEin2`, `IsRoterType`, `IsCurvatureSemiSymmetric`, `S₂₂ = 3/4 ≠ 0`, `R₂₃₂₃ = -3/4 ≠ 0`, `Z¹₀₂₀₃₂₃ = -3/32 ≠ 0`, Remark (iv) (`R · R = f • Q(S, R)`), and the literal Section 3 refutations all hold together.
- `pgmEnergyMomentum_benchmark_half` (`EnergyMomentum.lean:1134`): verifies at `α = 1/2`, `τ = 8π`, and `pgmEquatorialPt` that `T₀₀ = 3/(32π) ≠ 0`, `(C · T)₀₂₀₂ = 3/(256π) ≠ 0`, and literal projective compatibility fails.

See `## Formalization Notes` for the full list of verified statement discrepancies, standard-Lean-axioms refutation theorems, and amended formulations.
