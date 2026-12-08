# Computing Critical Angles Between Two Convex Cones (`arXiv:2310.00081v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Welington de Oliveira, Valentina Sessa, and David Sossa, *"Computing critical angles between two convex cones"* (`arXiv:2310.00081v1`, submitted 29 September 2023).

## Formalization Notes

The notes below record two mathematical statement discrepancies identified while formalizing Welington de Oliveira, Valentina Sessa, and David Sossa, *"Computing critical angles between two convex cones"* (`arXiv:2310.00081v1`, `main.tex`), together with their machine-checked counterexamples and adjusted formulations in `namespace Papers.arxiv_2310_00081`.

---

### 1. Upper Bound `β ≤ 1` on the Initial Trial Step Size in Algorithm 1 and Theorem 4

- **Source location**: Section 5, Algorithm 1 (, Step 0, `main.tex` line 844) and Theorem 4 (, `main.tex` lines 988–992).
- **Source statement**: Step 0 of Algorithm 1 specifies the initial trial step-size parameter only by `β > 0` (alongside `(x^0, y^0) ∈ Δ_{𝕏, 𝕐}`, `0 < α < 1`, `0 < ρ < 1`, and `μ₁, μ₂ ≥ 0`), and Step 3 sets `t_k := β ρ^{ℓ_k}` and `(x^{k+1}, y^{k+1}) := (x^k, y^k) + t_k (\tilde x^k - x^k, \tilde y^k - y^k)`. Theorem 4 states that every accumulation point `(x̄, ȳ)` of `{(x^k, y^k)}` is a stationary point of `(5)`, beginning its proof by invoking compactness of `Δ_{𝕏, 𝕐}` (Proposition 1) as if `(x^k, y^k) ∈ Δ_{𝕏, 𝕐}` holds for all `k`.
- **Note**: Because `Δ_{𝕏, 𝕐} = {(x, y) ∈ K_𝕏 × K_𝕐 : ⟨e_𝕏, x⟩ = 1, ⟨e_𝕐, y⟩ = 1}` is convex and bounded, the affine update `x^k + t_k (\tilde x^k - x^k) = (1 - t_k) x^k + t_k \tilde x^k` preserves the hyperplane `⟨e_𝕏, x⟩ = 1` for every `t_k ∈ ℝ`, but preserves cone membership `x^{k+1} ∈ K_𝕏` only when `t_k ≤ 1` (or when `x^{k+1}` happens not to cross the boundary of `K_𝕏`). When `β > 1` and `ℓ_k = 0` satisfies the Armijo inequality at iteration `k = 0`, `t_0 = β > 1` can carry `x^1` strictly outside `K_𝕏` (while keeping `G x^1 ≠ 0` so `Φ(x^1, y^1)` remains well-defined). Once `x^1 ∉ K_𝕏`, Lemma 5 (`L_1^k(\tilde x^k - x^k) ≤ -(μ₁ / 2) ‖\tilde x^k - x^k‖²`, whose proof relies on feasibility of `x^k ∈ Δ_𝕏` in `(26)`) fails: `L_1^1(\tilde x^1 - x^1)` can become strictly positive, turning `d^1` into an ascent direction for `Φ` so that no nonnegative integer `ℓ` satisfies the Armijo inequality in Step 3.
- **Machine-checked counterexample**: `Papers.arxiv_2310_00081.errata_beta_gt_one_counterexample` (`Papers/arxiv_2310_00081/AlgorithmConvergence.lean`) instantiates `𝕏 = 𝕐 = ℝ²` (`CommJordan.DiagJordan 2`) with `P = Q = ℝ²_+` (`G = H = id`), `β = 2 > 0`, `α = 1/4`, `ρ = 1/2`, `μ₁ = μ₂ = 1/10`, and feasible non-stationary initial pair `x^0 = (1/2, 1/2)`, `y^0 = (1, 0) ∈ Δ_{𝕏, 𝕐}`. At `k = 0`, the unique Step-2 solutions are `\tilde x^0 = (0, 1)` and `\tilde y^0 = y^0`, Step 3 accepts `ℓ_0 = 0` (`t_0 = 2`, since `Φ(x^1, y^0) = -1/√10 < 1/(2√2) = Φ(x^0, y^0) + α t_0 s_0`), and updates to `x^1 = (-1/2, 3/2) ∉ K_𝕏`. At `k = 1`, the unique Step-2 solutions remain `\tilde x^1 = (0, 1)` and `\tilde y^1 = y^0`, yielding `L_1^1(\tilde x^1 - x^1) = 3/10 > 0`: the stopping test fails (`L_1^1(d_1^1) ≠ 0`), yet no `ℓ ∈ ℕ` satisfies the Armijo inequality (and under the `sInf ∅ = 0` totalization of `armijoExp`, `srplIter` oscillates in the 2-cycle `(x^0, y^0) ↔ (x^1, y^0)` with non-stationary cluster point `(x^0, y^0)`).
- **Formalization**: Requiring `β ≤ 1` (so `0 < β ≤ 1`, matching standard feasible-direction Armijo step-size bounds on convex sets) ensures `t_k = β ρ^{ℓ_k} ∈ (0, 1]` (`armijoStep_mem_Ioc`), preserves `(x^k, y^k) ∈ Δ_{𝕏, 𝕐}` for all `k` (`IsSrplSequence.mem_spectraplexProd`), and yields full global subsequential convergence (`isMaxfracStationary_of_mapClusterPt`, `exists_mapClusterPt_isMaxfracStationary`, `isCriticalPair_of_mapClusterPt`).

---

### 2. Typographical Factor of `2` in the 1-Based Row Index Formula in Section 6.3

- **Source location**: Section 6.3 (*Critical angles between the SDP cone and the cone of nonnegative matrices*, `main.tex` line 1272).
- **Source statement**: For `N = n(n + 1)/2` and `k = 1, ..., N`, the column-major bijection `H(e_k) = E_{i_k, j_k}` onto the upper-triangular basis `{E_{i, j}}_{1 ≤ i ≤ j ≤ n}` of `𝒮^n` is written on line 1272 as
  `i_k := 2k - ℓ_k(ℓ_k - 1)/2` and `j_k := argmin_{1 ≤ ℓ ≤ n} {ℓ(ℓ + 1)/2 : ℓ(ℓ + 1)/2 ≥ k}` (writing `ℓ_k` for `j_k`).
- **Note**: With `j_k` (or `ℓ_k := j_k`) equal to the smallest `ℓ ∈ {1, ..., n}` satisfying `k ≤ ℓ(ℓ + 1)/2`, the preceding `j_k - 1` columns contain `j_k(j_k - 1)/2` upper-triangular entries, so the 1-based row index within column `j_k` is `k - j_k(j_k - 1)/2`, not `2k - j_k(j_k - 1)/2`. For instance, when `n = 3` (the illustrative example immediately following on `main.tex` lines 1279–1288):
  - at `k = 1`, `j_1 = 1`, and `2k - j_1(j_1 - 1)/2 = 2 > j_1 = 1` (violating `i_k ≤ j_k`, whereas line 1283 places `y_1` at `(1, 1)`);
  - at `k = 3`, `j_3 = 2`, and `2k - j_3(j_3 - 1)/2 = 5 > 3` (exceeding the matrix order `n = 3`, whereas line 1283 places `y_3` at `(2, 2)`).
- **Machine-checked counterexample & adjusted formulation**: `Papers.arxiv_2310_00081.symmTriIdxEquiv_one_based` (`Papers/arxiv_2310_00081/ConeFamilies.lean`) and `Papers.arxiv_2310_00081.errata_row_index_formula_counterexample` (`Papers/arxiv_2310_00081/AlgorithmConvergence.lean`) verify both `n = 3` discrepancies on `nonnegSymmMap 3` / `Matrix.SymmFrobenius (Fin 3)` and prove that the amended formula `i_k = k - j_k(j_k - 1)/2` satisfies `1 ≤ i_k ≤ j_k ≤ n` for all `n` and `k`, matching the explicit `n = 3` formulas for `H(y)` and `H^T(X)` on `main.tex` lines 1280–1288 (`nonnegSymmMap_and_adjoint_three`).

## Source & Attribution

- **Title**: *Computing critical angles between two convex cones*
- **Author(s)**: Welington de Oliveira, Valentina Sessa, David Sossa
- **Copyright**: Copyright © 2023 Welington de Oliveira, Valentina Sessa, David Sossa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.00081 (`arXiv:2310.00081v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every mathematical definition, example, remark, lemma, proposition, theorem, corollary, algorithm specification, and Section 6 cone-specialization formula in `main.tex` is formalized in `namespace Papers.arxiv_2310_00081` and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no extra axioms and no external conjecture or preprint hypotheses.

In Section 6 (*Computational experiments*), all mathematical constructions, cone representations, adjoint maps, copositive bounds, and subproblem projection formulas are formalized; empirical solver runtime tables (`IPOPT` vs. MATLAB wall-clock statistics across random trials in Tables 1–6) and box-plot figures (`Fig/poly_boxplot.pdf`, `Fig/elli_boxplot.pdf`) are experimental benchmarks rather than mathematical theorems, and literature background values cited without proof from prior work in Section 6.3 (`Θ(𝒫_n, 𝒩_n)` for `n ≥ 3` and as `n → ∞`) are not part of the paper's proved claims (the `n = 2` value `Θ(𝒫_2, 𝒩_2) = 3π/4` and the general bound `Θ(𝒫_n, 𝒩_n) ≤ Θ(𝒞_n, 𝒞_n)` are proved directly). Two minor statement discrepancies in `arXiv:2310.00081v1` (`β ≤ 1` in Algorithm 1 Step 0 / Theorem 4 and a typographical factor of `2` in the 1-based row index formula of Section 6.3) are documented with machine-checked counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

All modules live under `Papers/arxiv_2310_00081/`:

| Module | Paper Sections | Main Formalized Content |
|:--- |:--- |:--- |
| `Papers/arxiv_2310_00081/Stationarity.lean` | Section 2 | Nontrivial closed convex cones `IsNontrivialCone` `(1)`, unit slices `unitSlice` / `unitSliceProd`, maximal angle `maxAngle` (`(2)`–`(3)`), antipodal and critical pairs (`Definition 1`, `(4)`), general conic-equality model `(6)`, Lagrangian / KKT / Clarke normal-cone stationarity (`Definition 2`, `(7)`, `Theorem 1`, `(8)`), and equivalence of stationary points of `(3)` with critical pairs (`Corollary 1`, `(7) ↔ (4)`). |
| `Papers/arxiv_2310_00081/LiscCones.lean` | Section 3 | Symmetric cone `symmetricCone` of a finite-dimensional Euclidean Jordan algebra (`Definition 3`: self-duality, salience, regularity, Jordan-frame conic hull), LISC representations `IsLiscRep` and cones `IsLiscCone` (`Definition 4`, `(A1)`–`(A2)`), strict inner-product positivity (`Lemma 1`) and image non-vanishing (`Lemma 2`), `spectraplex` / `spectraplexProd` ray generation and compactness (`Proposition 1`), `κ`-scalarizable EJAs (`Subsection 3.2`), `orderedEigvals`, `IsSpectralSet`, and scaled-simplex projection reduction (`Proposition 2`). |
| `Papers/arxiv_2310_00081/PolyhedralCones.lean` | Section 3, Section 6.1 | Uniqueness of Hilbert-space convex projection, `1`-scalarizability and water-filling simplex projection on `CommJordan.DiagJordan n` (`Examples 1(a), 3(a)`), positively linearly independent polyhedral LISC cones (`Example 2(a)`), and the Schur cone `schurCone n` with generator representation `schurMap n`. |
| `Papers/arxiv_2310_00081/JordanSpin.lean` | Section 3 | Jordan spin algebra `JordanSpin m`, Lorentz cone `lorentzCone m` and bridge to `ProperCone.secondOrderCone` (`Example 1(b)`), primitive idempotent classification, `jordanRank = 2`, `(1/2)`-scalarizability, and closed-form spectraplex projection `projSpectraplexSpin` (`Example 3(b)`). |
| `Papers/arxiv_2310_00081/JordanSymm.lean` | Section 3 | Symmetric matrix Jordan algebra `JordanSymm n` over `Matrix.SymmFrobenius n` (`Matrix.symmJordanMul`), identification with `ProperCone.psdCone n` (`Example 1(c)`), and spectral SDP spectraplex projection `sdpSpectraplex` via orthonormal eigenbases (`Example 3(c)`). |
| `Papers/arxiv_2310_00081/ConeFamilies.lean` | Section 3, Sections 6.2–6.3 | Ellipsoidal cones `ellipsoidalCone` via `CFC.sqrt` (`Example 2(b)`, Section 6.2), Loewnerian cones `loewnerianCone` (`Example 2(c)`), nonnegative symmetric matrices `nonnegSymmCone`, column-major bijection `symmTriIdxEquiv`, `nonnegSymmMap` and `nonnegSymmMapAdjoint` (with explicit `n = 3` formulas), `copositiveCone`, `Θ(𝒫_n, 𝒩_n) ≤ Θ(𝒞_n, 𝒞_n)`, and `Θ(𝒫_2, 𝒩_2) = 3π/4`. |
| `Papers/arxiv_2310_00081/FractionalProgram.lean` | Section 4 | Spherical LISC program `(15)` (`maxpolObj`, `IsMaxpolStationary`, `Lemma 3`, `Proposition 3`), fractional spectraplex program `(5)` (`fracObj`, Fréchet gradients `(18a)`–`(18b)`, `Lemma 4`), and bidirectional correspondence of stationary points and global solutions with critical and antipodal pairs (`Theorem 2`, `Corollary 2`). |
| `Papers/arxiv_2310_00081/DinkelbachBcp.lean` | Section 5 | Dinkelbach parametric biconvex program `BCP_δ` `(23)` (`bcpObj`), componentwise convexity for `δ ≤ 0` (`Remark 1`), partial and joint gradients `(24a)`–`(24b)`, variational inequality characterizations, and equivalence with `(5)` and critical/antipodal pairs (`Theorem 3`, `Corollary 3`). |
| `Papers/arxiv_2310_00081/PartialLinearization.lean` | Sections 5 and 6 | Proximal linearized subproblems `(26)`–`(27)` (`subprobObjX`, `subprobObjY`), projection reformulations `(36)` and Section 6 specializations (`DiagJordan`, `JordanSpin`, `JordanSymm`, `nonnegSymmMap`), directional derivative identities (`Comment (iv)`), `Lemma 5`, descent direction (`Proposition 4`), stopping optimality (`Proposition 5`), and subproblem fixed-point stationarity (`Proposition 6`). |
| `Papers/arxiv_2310_00081/AlgorithmConvergence.lean` | Sections 5 and 6.1 | Algorithm 1 (`IsArmijoStep`, `armijoExp`, `armijoStep`, `IsSrplStop`, `IsSrplSequence`, `srplIter`), Armijo termination, global subsequential convergence to stationary points and critical pairs under `0 < β ≤ 1` (`Theorem 4` and asymptotic critical-pair corollary), `## Formalization Notes` counterexamples, and end-to-end `n = 5` polyhedral convergence witness. |
