# Para-Sasaki-like Manifolds with Generalized Symmetric Metric Connection (`arXiv:2304.00911v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Para-Sasaki-like Manifolds with Generalized Symmetric Metric Connection* by Şenay Bulut and Pınar İnselöz (`arXiv:2304.00911v1`, math.DG, 2023).

All compiled definitions, constructions, propositions, theorems, examples, and remarks in the preprint are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) strictly inside `namespace Papers.arxiv_2304_00911`, with three localized formula discrepancies in the preprint documented with formal counterexamples and adjusted formulations in [Formalization Notes](#formalization-notes).

## Module Overview

- [`Papers/arxiv_2304_00911/`](Papers/arxiv_2304_00911/): umbrella export of all modules below.
- [`Defs.lean`](Papers/arxiv_2304_00911/Defs.lean): Section 2 almost paracontact almost paracomplex Riemannian (`apapR`) manifolds (`IsApapR`, odd dimension `2n + 1`, equal `±1`-eigenspace dimensions), the associated pseudo-Riemannian metric `g̃(x, y) = g(x, φ y) + η(x) η(y)` of signature `(n + 1, n)` (`associatedMetric`, `signature_associatedMetric`), para-Sasaki-like identities (Eqs. `(1)`–`(5)`), and Section 3 definition, metric compatibility, torsion, smoothness, and existence/uniqueness of the generalized symmetric metric connection `∇̅` (`genSymConn`, `exists_unique_genSymConn`, Theorem 1).
- [`Curvature.lean`](Papers/arxiv_2304_00911/Curvature.lean): Section 3 Proposition 2 (`prop1_covDerivPhi`, `prop1_covDerivξ`, `prop1_covDerivEta_repaired`, and `prop1_covDerivEta_literal_counterexample`), Proposition 3 (`prop2_curvatureTensor`, full 24-term formula for smooth `α, β : M → ℝ`), constant-parameter curvature formulas Eqs. `(19)`, `(20)`, `(21)` (`curvatureTensor_genSymConnConst`, `curvatureTensor_genSymConnConst_ξ_right`, `curvatureTensor_genSymConnConst_ξ_left_right`), generalized Ricci tensor Theorem 4 (`ricciTensor_genSymConnConst`, Eq. `(23)`), and scalar curvature Theorem 5 (`scalarCurvature_genSymConnConst`, Eq. `(24)`).
- [`Operators.lean`](Papers/arxiv_2304_00911/Operators.lean): Section 3 Theorem 6 for generalized divergence, Hessian, and Laplace–Beltrami operators (`genDiv_eq`, `genHess_eq`, `genLaplacian_eq`, Eqs. `(25)`–`(28)`), together with Section 4 metric Lie derivatives along `ξ` and collinear fields `k • ξ` (Eqs. `(32)`, `(34)`, `(35)`, and the exact Theorem 9 proof identity `genLieDerivMetric_smul_ξ_eq`).
- [`Solitons.lean`](Papers/arxiv_2304_00911/Solitons.lean): Section 4 para-Einstein-like, `η`-Einstein, Einstein, and para-Ricci-like soliton predicates (Eqs. `(29)`, `(31)`, `(33)`), Theorem 7 (`thm1_paraEinsteinLike_genSymConnConst`, Eq. `(30)`), Theorem 8 (`thm2_paraRicciLikeSoliton_ξ_genSymConnConst`, Eq. `(36)`), Theorem 9 (`thm3_collinear_coeff_eq_neg` proving `k = -b` via the contracted second Bianchi identity, `thm3_paraRicciLikeSoliton_collinear_repaired`, and `thm3_literal_counterexample`), and the Section 4 remark (`remark_arbitrary_potential_counterexample`, witnessed on `TauCeti.Sol` with `v = ξ + ∂_x`).
- [`Example1.lean`](Papers/arxiv_2304_00911/Example1.lean): Section 5.1 3-dimensional solvable Lie group `TauCeti.Sol` equipped with its left-invariant orthonormal frame `{e₀, e₁, e₂}`, Lie brackets Eq. `(39)`, paracontact structure Eq. `(40)`, Levi-Civita connection, curvature, Ricci tensor, and `(ℒ_ξ g)` Eq. `(41)`, generalized connection components Eq. `(42)`, curvature Eq. `(43)`, Ricci tensor Eq. `(44)`, scalar curvature, para-Einstein-like parameters Eq. `(45)`, generalized Lie derivative Eq. `(46)`, repaired soliton constants Eq. `(47)` (`ex1_isParaRicciLikeSoliton_repaired`), consistency with Theorems 7 and 8, standing-hypothesis witness (`ex1_standing_hypotheses_witness`), and disproof of the literal Eq. `(47)` formula (`ex1_eq41_literal_counterexample`).
- [`Example2.lean`](Papers/arxiv_2304_00911/Example2.lean): Section 5.2 5-dimensional solvable Lie group family `Ex2Group p q` (`ℝ⁴ ⋊ ℝ`, arbitrary `p, q : ℝ`) with its left-invariant Riemannian metric and orthonormal frame `{e₀, …, e₄}`, Lie brackets, `apapR` and para-Sasaki-like structure (Eq. `(48)`), Levi-Civita connection via the Koszul formula (Eq. `(49)`), curvature Eq. `(50)`, Ricci tensor (`η`-Einstein `(0, 0, -4)`), para-Ricci-like soliton `(0, -1, 5)`, generalized connection `∇̅` (Eq. `(51)`), all 18 generalized curvature identities (Eq. `(52)`), generalized Ricci tensor Eq. `(53)`, scalar curvature `4(β² - 3α² - 1)`, generalized Lie derivative Eq. `(54)`, para-Einstein-like Eq. `(55)` and para-Ricci-like soliton Eq. `(56)` parameters, and consistency with Theorems 7 and 8.

## Scope

- **Canonical carriers**: Built directly on `AlmostParacontactMetricStructure`, `IsParaSasakian`, `ContMDiffNondegenerateMetric`, `CovariantDerivative.connectionWithTorsion`, `TauCeti.Sol`, and `TauCeti.SemidirectProdR`.
- **Formalization notes**: Three localized formula discrepancies in `arXiv:2304.00911v1` (Proposition 2, Eq. `(16)`; Theorem 9, Eqs. `(37)`–`(38)`; and Example 1, Eq. `(47)`) are counterexampled on `TauCeti.Sol` and amended; see [Formalization Notes](#formalization-notes).

## Formalization Notes

Source: Şenay Bulut and Pınar İnselöz, *Para-Sasaki-like Manifolds with Generalized Symmetric Metric Connection* (`arXiv:2304.00911v1`).

All counterexamples and repairs below are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on the canonical 3-dimensional para-Sasaki-like `apapR` manifold `TauCeti.Sol` (Example 1 of the paper), whose standing hypotheses are witnessed jointly by `Papers.arxiv_2304_00911.ex1_standing_hypotheses_witness`.

### 1. Section 3, Proposition 2 — Missing factor `α` in `(∇̅_x η) y` (Eq. `(16)`)

- **Compiled statement (Proposition 2, Eq. `(16)`)**:
  `(\overline{\nabla}_x \eta) y = (1 - \beta) g(\varphi x, y) - \alpha g(x, y) + \eta(x)\eta(y)`.
- **Note**: From `(∇_x η) y = g(x, φ y)` and `∇̅_x y = ∇_x y + α(g(x, y)ξ - η(y)x) + β(g(φ x, y)ξ - η(y)φ x)`, applying `η` gives
  `(\overline{\nabla}_x \eta) y = (1 - \beta) g(\varphi x, y) - \alpha g(x, y) + \alpha \eta(x)\eta(y)`.
  The printed formula omits the factor `α` in front of `η(x) η(y)`.
- **Formal counterexample**: `Papers.arxiv_2304_00911.prop1_covDerivEta_literal_counterexample` (`Curvature.lean`), evaluated on `TauCeti.Sol` (`IsApapR` witnessed by `Papers.arxiv_2304_00911.isApapR_solParaSasakianStructure`) at `α = 0`, `β = 0`, `x = y = ξ`, where `(∇̅_ξ η) ξ = 0 ≠ 1`.
- **Formalization**: `Papers.arxiv_2304_00911.prop1_covDerivEta_repaired` (`Curvature.lean`).

### 2. Section 4, Theorem 9 — Collinear-potential soliton constants and Lie derivative identity (Eqs. `(37)`–`(38)`)

- **Compiled statement (Theorem 9, Eq. `(37)` and proof Eq. `(38)`)**:
  For a para-Ricci-like soliton with collinear potential `v = k ξ` and constants `(a, b, c)`, the proof writes
  `(\overline{\mathcal{L}}_v g)(x, y) = (\mathcal{L}_v g)(x, y) + 2\alpha k \eta(x)\eta(y) - 2\alpha k g(x, y) - 2\beta g(x, \varphi y)`
  and the theorem states the generalized soliton constants
  - `λ = a + α b - β² + β + (2n - 1) α²`,
  - `μ = b + β b + (α - α β)(2n - 2)`,
  - `ν = α b - (2n + 1) β + β² + (1 - 2n) α² + c - β b + (α β - α)(2n - 2)`.
- **Note**: Two sign/factor slips occur in the derivation:
  1. In Eq. `(38)`, the last term is `-2 β k g(x, φ y)` rather than `-2 β g(x, φ y)` (missing the factor `k`).
  2. By the contracted second Bianchi identity (`Papers.arxiv_2304_00911.thm3_collinear_coeff_eq_neg`), any `(2n + 1)`-dimensional (`n > 0`) `apapR` para-Sasaki-like manifold admitting an `(a, b, c)` para-Ricci-like soliton with differentiable collinear potential `v = k ξ` satisfies `k = -b` (not `k = b`). Substituting `k = -b` and the exact Lie derivative formula into the generalized soliton equation yields
     - `λ = a - α b - β² + β + (2n - 1) α²`,
     - `μ = b - β b + (α β - α)(2n - 2) - α`,
     - `ν = c + α b + β b + α + (α - α β)(2n - 2) - (2n + 1) β + β² + (1 - 2n) α²`,
     which also agrees with Theorem 8 when `k = 1`, `b = -1`.
- **Formal counterexample**: `Papers.arxiv_2304_00911.thm3_literal_counterexample` (`Solitons.lean`), evaluated on `TauCeti.Sol` (`n = 1`, `k ≡ 1`, `(a, b, c) = (0, -1, 3)`, `(α, β) = (1, 0)`), where all standing hypotheses hold yet the literal printed constants `(λ, μ, ν) = (0, -1, 1)` fail the generalized soliton equation.
- **Adjusted formulations**: `Papers.arxiv_2304_00911.genLieDerivMetric_smul_ξ_eq` (`Operators.lean`) and `Papers.arxiv_2304_00911.thm3_paraRicciLikeSoliton_collinear_repaired` (`Solitons.lean`), which holds for all `n : ℕ`.

### 3. Section 5.1, Example 1 — Sign slip in `ν` in Eq. `(47)`

- **Compiled statement (Example 1, Eq. `(47)`)**:
  For the 3-dimensional Lie group `L` (`n = 1`, Levi-Civita para-Ricci-like soliton constants `(a, b, c) = (0, -1, 3)`), the generalized soliton constants are printed as
  `λ = α² + α + β - β²`, `μ = β - α - 1`, `ν = (β - 1)(β + 3) - α²`.
- **Note**: Expanding Theorem 8 at `n = 1`, `(a, b, c) = (0, -1, 3)` (or substituting Eqs. `(44)` and `(46)` directly into the generalized soliton equation) gives
  `ν = β² - α² - 4 β + 3 = (β - 1)(β - 3) - α²`,
  which differs from the printed `(β - 1)(β + 3) - α²` by `6(β - 1)`.
- **Formal counterexample**: `Papers.arxiv_2304_00911.ex1_eq41_literal_counterexample` (`Example1.lean`), proving on `TauCeti.Sol` that for every `(α, β)` with `β ≠ 1` the literal printed constants fail the generalized soliton equation along `(ξ, ξ)`.
- **Formalization**: `Papers.arxiv_2304_00911.ex1_isParaRicciLikeSoliton_repaired` (`Example1.lean`), verified consistent with Theorem 8 in `Papers.arxiv_2304_00911.ex1_thm2_consistency`.

## Source & Attribution

- **Title**: *Para-Sasaki-like Manifolds with Generalized Symmetric Metric Connection*
- **Author(s)**: Şenay Bulut, Pınar İnselöz
- **Source**: https://arxiv.org/abs/2304.00911v1 (`arXiv:2304.00911v1`); arXiv math.DG (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Formalization Authors**: Google DeepMind
- **Formalization License**: Apache-2.0
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
