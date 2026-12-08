# Poisson-like Cohomologies Associated with Some Lie Superalgebras (`arXiv:2306.17409v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Poisson-like cohomologies associated with some Lie superalgebras*
- **Author(s)**: Kentaro Mikami, Tadayoshi Mizutani, Hajime Sato
- **Copyright**: Copyright © 2023 Kentaro Mikami, Tadayoshi Mizutani, Hajime Sato (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.17409 (`arXiv:2306.17409v1`); arXiv math.DG (2023-06-30)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of `arXiv:2306.17409v1` (`Poisson-like-va.tex`), verified strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no additional axioms or external hypotheses. All paper declarations reside in `namespace Papers.arxiv_2306_17409` under `Papers/arxiv_2306_17409/`.

Three minor typographical discrepancies in the compiled source of `arXiv:2306.17409v1` (one coefficient typo in Example 4.1 and two typos in Example 4.2) are documented with formal counterexamples and sharp repairs in [Formalization Notes](#formalization-notes).

## Reusable Library Modules

Paper-independent algebraic and differential-geometric foundations developed for this formalization live in:

- `PaperLib.Algebra.LieSuperalgebra.ExteriorSchouten` — Schouten–Nijenhuis bracket on `ExteriorAlgebra R L`, Gerstenhaber and graded Lie superalgebra structures, multivector wedge formula, and positive-degree grading.
- `PaperLib.Algebra.LieSuperalgebra.ExteriorPairing` — exterior interior contraction, nondegenerate pairing between `ExteriorAlgebra R (Dual R V)` and `ExteriorAlgebra R V`, top-form duality, and transposed coboundary operator `dualOp`.
- `PaperLib.Algebra.LieSuperalgebra.ChevalleyEilenbergAlgebra` — Chevalley–Eilenberg differential `d` on `ExteriorAlgebra R (Dual R L)` for a finite-rank Lie algebra `L`, `d² = 0`, commutative DG algebra structure, and abelianity criterion.
- `PaperLib.Geometry.Manifold.SmoothFormAlgebra` — smooth differential form algebra on a smooth manifold `M` with exterior derivative and commutative DG algebra structure.

## Paper Module Map

| Module | Paper Section | Contents |
| --- | --- | --- |
| `Papers/arxiv_2306_17409/` | All | Umbrella module re-exporting all 14 leaf modules |
| `CoboundaryCohomology.lean` | Sec. 1–2 | Def. 2.1 (graded Lie superalgebra / Jacobi equivalence), Rem. 2.1, Prop. 2.1 (`d_π² = 0` for odd `π` with `[π, π] = 0`), Rem. 2.3 (even-degree non-nilpotency), Def. 1 (`IsCoboundaryOp`, `GeneralizedPoissonCohomology`, rank-nullity Betti formula) |
| `AlternatingBetti.lean` | Sec. 2 | Thm. 2.1 (alternating block-sum Betti invariance for all `p : ℤ` under finite support), Rem. 2.4 (`p = 1` Euler characteristic invariance), degree-3 witness |
| `TypeOneLieAlgebra.lean` | Sec. 2.1 | Ex. 2.1: 4D Type `[1]` Lie algebra (`[y₂, y₄] = y₁`, `[y₃, y₄] = y₂`), `(1/2)[π, π]_S`, Poisson locus `c₅ = c₆ = 0`, `π ∧ π`, `d_π` basis actions, and `2×2` submatrix rank regimes |
| `TypeOneCohomology.lean` | Sec. 2.1 | Ex. 2.1 & Rem. 2.5: positive-degree multivector complex, Euler number `1`, explicit coboundary matrices `A(1,2)`, `A(2,3)`, `A(3,4)`, and Betti triples `(2,2,2,1)`, `(4,6,4,1)`, `(3,4,3,1)` |
| `DifferentialFormCohomology.lean` | Sec. 3 | CDGA super-bracket `[α, β] = (-1)^a d(α ∧ β)`, `-(a+1)` vs. `a+1` grading isomorphism, Prop. 3.1 (1)–(2) on `SmoothFormAlgebra` including comparison with `TauCeti.deRhamCohomology`, Ex. 3.2 (`dim 𝔪 ≤ 4` 2-forms) |
| `DualLieFormExamples.lean` | Sec. 3 | Ex. 3.1: 4D Type `[12]` Lie algebra, Chevalley–Eilenberg differential `d`, `[φ, φ] = 0`, `d_φ²(1) = -2(c₁² + c₂²) z₁₂₃₄`, integrability `c₁² + c₂² = 0`, matrices, and Betti sequences `(1,4,6,4,1)`, `(1,2,6,2,1)`, `(1,2,5,2,0)` |
| `TypeEightFormExample.lean` | Sec. 3 | Ex. 3.3: 5D Type `[8]` Lie algebra with parameter `u`, integrability `2(1+u)(c₁c₈ - c₂c₆ + c₃c₅) = 0`, `1+u = 0` and `1+u ≠ 0` matrices, and generic (`c₈ ≠ 0`) ranks `(1, 2, 1)` |
| `DualCoboundaryExamples.lean` | Sec. 4 | Dual operator `δ_π` via `\eqref{eqn:Couple}`, Ex. 4.1 (Type `[1]` dual complex, Erratum #1 counterexample and repaired `δ_π(z₁₂) = -c₃ z₃ + c₂ z₄`, Betti table `(1, 4-r, 2(3-r), 4-r, 1)`, double complex `δ ∘ d = d ∘ δ = 0`) |
| `TypeTwoDualExample.lean` | Sec. 4 | Ex. 4.2: 4D Type `[2]` Lie algebra (`TypeTwoLieAlgebra a`), Errata #2–#3 counterexamples and repairs, 5-case Poisson classification, Case 1 explicit `d_π`, `δ_π`, `d ∘ δ_π`, `δ_π ∘ d`, Case 4 commutation, and Cases 2/3/5 non-commutation |
| `PolynomialMultivector.lean` | Sec. 4.1 | Bi-graded polynomial multivectors `C^m_k` and differential forms `ℭ^m_k` on `ℝⁿ`, Prop. 4.1 (`dim = C(n, m) C(n - 1 + k, n - 1)` and vanishing), exterior derivative `d`, Rem. 4.2 (`m + k` invariance), Euler homotopy `dK + Kd = (m + k) id` |
| `PolynomialSchouten.lean` | Sec. 4.1 | Polynomial Schouten bracket on `PolyMultivector R n`, Gerstenhaber and graded Lie superalgebra structures, Prop. 4.2 (`d_π(C^m_k) ⊂ C^{m+1}_{h+k-1}`), Rem. 4.3 (`m + k` at `h = 0`, `m - k` at `h = 2`) |
| `PolynomialVolumeDuality.lean` | Sec. 4.1 | Def. 4.1 (`Vol`, `⟨Vol, ·⟩ : C^m_k ≃ ℭ^{n-m}_k`, dual operator `δ_π`, chain complex & cohomology isomorphism), 60-parameter `C^2_2(ℝ⁴)`, 6-parameter Poisson family, target Poisson bivector `(4.5)` (`targetPolyPoisson C₇`), Rem. 4.4 (`[π, π]_S = 0` and `π ∧ π`) |
| `PolynomialFourDimRanks.lean` | Sec. 4.1 | Exact coboundary ranks `(3, 15, 10, 0)` of `d_π` on `C^1_0 → C^2_1 → C^3_2 → C^4_3` at `C₇ = 0` |
| `PolynomialFourDimCohomology.lean` | Sec. 4.1 | Contragredient `GL_4(ℝ)` shear equivalence `targetShearEquiv C₇`, full left (`d_π`) and right (`δ_π`) cohomology tables (dims `(4, 24, 40, 20)`, ranks `(3, 15, 10, 0)`, Betti `(1, 6, 15, 10)`) for all `C₇ : ℝ`, and polynomial de Rham acyclicity on `0 → ℭ^0_3 → ℭ^1_2 → ℭ^2_1 → ℭ^3_0 → 0` |

## Formalization Notes

This file records mathematically false printed formulas in the compiled source of Kentaro Mikami, Tadayoshi Mizutani, and Hajime Sato, *Poisson-like cohomologies associated with some Lie superalgebras*, `arXiv:2306.17409v1` (`Poisson-like-va.tex`), each accompanied by a formally verified counterexample and the repaired statement proved in this formalization.

### 1. Example 4.1: Coefficient Typo in $\delta_{\pi}(z_1 \wedge z_2)$

- **Location**: Section 4, Example 4.1 (`Poisson-like-va.tex`, line 1562, `arXiv:2306.17409v1`).
- **Printed statement**: For the Type `[1]` Lie algebra (`[y_2, y_4] = y_1`, `[y_3, y_4] = y_2`) and Poisson bivector $\pi = c_1 y_1 \wedge y_2 + c_2 y_1 \wedge y_3 + c_3 y_1 \wedge y_4 + c_4 y_2 \wedge y_3$, the dual operator $\delta_{\pi}$ defined by $\langle \delta_{\pi}\Omega, U \rangle = \langle \Omega, d_{\pi} U \rangle$ (equation `(4.1)`) is printed on $2$-forms as
  $$\delta_{\pi}(z_1 \wedge z_2) = -c_3 z_3 + c_4 z_4.$$
- **Discrepancy and counterexample**: Since $d_{\pi}(y_4) = c_2 y_1 \wedge y_2 + c_4 y_1 \wedge y_3$, pairing $z_1 \wedge z_2$ against $d_{\pi}(y_4)$ yields coefficient $c_2$ (not $c_4$) on $z_4$. At $(c_1, c_2, c_3, c_4) = (0, 1, 0, 0)$, the bivector $\pi = y_1 \wedge y_3$ satisfies $[\pi, \pi]_S = 0$ and $\delta_{\pi}(z_1 \wedge z_2) = z_4 \neq (-0)z_3 + 0\cdot z_4$. Verified in `Papers.arxiv_2306_17409.typeOne_dual_z12_erratum_counterexample` (`DualCoboundaryExamples.lean`).
- **Repair**: The exact dual action is $\delta_{\pi}(z_1 \wedge z_2) = -c_3 z_3 + c_2 z_4$, proved in `Papers.arxiv_2306_17409.dualCoboundaryOp_typeOnePoisson_on_basis2`. The subsequent dimension/rank/Betti table `(1, 4 - r, 2(3 - r), 4 - r, 1)` (with $r = \operatorname{rank} \begin{bmatrix} c_2 & c_3 \\ c_4 & 0 \end{bmatrix}$) and the double-complex identities $\delta_{\pi} \circ d = d \circ \delta_{\pi} = 0$ hold verbatim under the repaired formula (`typeOne_dual_table`, `dualCoboundaryOp_comp_diff_typeOnePoisson`, `diff_comp_dualCoboundaryOp_typeOnePoisson`).

### 2. Example 4.2: Misprinted Bracket $[y_3, y_4]$ for Type `[2]` Lie Algebra

- **Location**: Section 4, Example 4.2 (`Poisson-like-va.tex`, line 1620, `arXiv:2306.17409v1`).
- **Printed statement**: The 4-dimensional Type `[2]` Lie algebra is introduced with brackets $[y_1, y_4] = a y_1$, $[y_2, y_4] = y_2$, and $[y_3, y_4] = y_1 + y_2$, followed immediately on lines 1624–1626 by the Chevalley–Eilenberg differential $d(z_1) = -a z_1 \wedge z_4$, $d(z_2) = -z_2 \wedge z_4 - z_3 \wedge z_4$, $d(z_3) = -z_3 \wedge z_4$, $d(z_4) = 0$.
- **Discrepancy and counterexample**: Under the literally printed bracket $[y_3, y_4] = y_1 + y_2$, no Lie bracket has a $y_3$-component, so $d(z_3) = 0 \neq -z_3 \wedge z_4$ (and $d(z_1) = -a z_1 \wedge z_4 - z_3 \wedge z_4$). Verified on the literal Lie algebra `TypeTwoMisprintedLieAlgebra a` for every $a \in \mathbb{R}$ in `Papers.arxiv_2306_17409.typeTwo_bracket_typo_counterexample` (`TypeTwoDualExample.lean`).
- **Repair**: The intended Type `[2]` Lie algebra (matching Ghanam–Thompson [MR3030954] as well as lines 1624–1639 and all subsequent Schouten and dual-coboundary calculations in Example 4.2) has bracket $[y_3, y_4] = y_2 + y_3$. Formalized as `Papers.arxiv_2306_17409.TypeTwoLieAlgebra a`, on which every Chevalley–Eilenberg formula (`diff_typeTwoZ`, `diff_typeTwo_basis2`, `diff_typeTwo_basis3`, `diff_typeTwo_z1234`) holds verbatim.

### 3. Example 4.2: Missing Factor of $2$ in the Display Formula for $[\pi, \pi]_S$

- **Location**: Section 4, Example 4.2 (`Poisson-like-va.tex`, lines 1654–1661, `arXiv:2306.17409v1`).
- **Printed statement**: For a general bivector $\pi = \sum_{1 \le i < j \le 4} C_k y_i \wedge y_j$ on the Type `[2]` Lie algebra, the display writes $[\pi, \pi]_S$ equal to the expression whose $y_2 \wedge y_3 \wedge y_4$-coefficient is $C_6^2$ (omitting the overall factor of $2$, i.e., displaying $\tfrac{1}{2}[\pi, \pi]_S$ rather than $[\pi, \pi]_S$).
- **Discrepancy and counterexample**: At $C = (0, 0, 0, 0, 0, 1)$, i.e., $\pi = y_3 \wedge y_4$, the Schouten bracket satisfies $[\pi, \pi]_S = 2 [y_3, y_4] \wedge y_3 \wedge y_4 = 2 y_2 \wedge y_3 \wedge y_4 \neq 1 \cdot y_2 \wedge y_3 \wedge y_4$. Verified for every $a \in \mathbb{R}$ in `Papers.arxiv_2306_17409.typeTwo_schouten_factor_two_counterexample` (`TypeTwoDualExample.lean`).
- **Repair**: The printed right-hand side equals $\tfrac{1}{2}[\pi, \pi]_S$, proved in `Papers.arxiv_2306_17409.half_schoutenBracket_typeTwoBivector`. Because the scalar factor $2 \neq 0$ in $\mathbb{R}$, the resulting Poisson equations $[\pi, \pi]_S = 0$ and the five-case solution classification (`schoutenBracket_typeTwoBivector_eq_zero_iff`) are unaffected.
