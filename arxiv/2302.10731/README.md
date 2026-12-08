# Real roots of real cubics and optimization (`arXiv:2302.10731v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Heinz H. Bauschke, Manish Krishan Lal, and Xianfu Wang,
*Real roots of real cubics and optimization* (`arXiv:2302.10731v1`, staged
`230220.tex`, dated February 20, 2023).

## Formalization Notes

All entries below refer to the compiled LaTeX source `230220.tex`
(`arXiv:2302.10731v1`, dated February 20, 2023). Each item documents a statement discrepancy in
Section 4 together with its compiling Lean counterexample and repaired
theorem in [`ConvexQuartic.lean`](Papers/arxiv_2302_10731/ConvexQuartic.lean).

### 1. Radicand exponent in Proposition `\label{p:Fenchelquartic}`

- **Source location**: `230220.tex`, Section 4, Proposition `\label{p:Fenchelquartic}`, line 1270.
- **Note**: In the proposition statement, the radicand is printed as
  `Δ := (p / 3)^2 + (q / 2)^2` (exponent `2` on `p / 3`), whereas the proof (line 1325) uses the
  Cardano radicand `Δ := (p / 3)^3 + (q / 2)^2` (exponent `3` on `p / 3`).
- **Counterexample**: [`Papers.arxiv_2302_10731.quarticFenchelPrinted_counterexample`](Papers/arxiv_2302_10731/ConvexQuartic.lean)
  evaluates `α = 1, β = 0, γ = 2, δ = 0, ε = 0, y = 8` (so `h(x) = x⁴ + 2x²`, `p = 1`, `q = -2`,
  satisfying all standing hypotheses `α > 0` and `8αγ ≥ 3β²`). The true Fenchel conjugate is
  `h⋆(8) = 5` (attained at `x = 1`), whereas substituting `Δ_printed = (1/3)² + (-1)² = 10/9` into
  the printed expression yields `8 x_printed - h(x_printed) < 5`.
- **Formalized statement**: [`Papers.arxiv_2302_10731.fenchelConjugate_quarticEReal`](Papers/arxiv_2302_10731/ConvexQuartic.lean)
  uses `quarticFenchelDelta p q := (p / 3) ^ 3 + (q / 2) ^ 2` and holds for all convex quartics and
  all `y : ℝ`.

### 2. Missing factor of `3` in `Δ` in Example `\label{ex:geoquart}`

- **Source location**: `230220.tex`, Section 4, Example `\label{ex:geoquart}`, equation
  `\label{e:221220b}` (lines 1406 and 1408), and the corresponding intermediate computation in the
  proof (lines 1429, 1435, 1437, 1440, and 1442).
- **Note**: For `h(x) = x⁴ + x³ + x² + x + 1`, the parameters are `p = 5/16` and
  `q = -(y - 5/8)/4`. When substituting `p` into `Δ = (p / 3)^3 + (q / 2)^2`, the division by `3`
  on `p` is omitted, giving `5^3 / 16^3 = (5 / 4)^3 / 64` instead of
  `(5 / 48)^3 = (5 / 12)^3 / 64`, so the constant term printed under the inner square root in
  `\label{e:221220b}` is `(5 / 4)^3` rather than `(5 / 12)^3`.
- **Counterexample**: [`Papers.arxiv_2302_10731.unitQuarticFenchelPrinted_counterexample`](Papers/arxiv_2302_10731/ConvexQuartic.lean)
  takes `y = 13 / 8` and proves that evaluating `y * x_printed - h(x_printed)` at the printed
  `(5 / 4)^3` expression produces a value strictly smaller than the true Fenchel conjugate
  `h⋆(13 / 8)`.
- **Formalized statement**: [`Papers.arxiv_2302_10731.fenchelConjugate_unitQuarticEReal`](Papers/arxiv_2302_10731/ConvexQuartic.lean)
  proves the amended formula with `(5 / 12) ^ 3` inside the inner square root for all `y : ℝ`.

## Source & Attribution

- **Title**: Real roots of real cubics and optimization
- **Authors**: Heinz H. Bauschke, Manish Krishan Lal, Xianfu Wang
- **Copyright**: Copyright © 2023 Heinz H. Bauschke, Manish Krishan Lal, Xianfu Wang (retained by
  the authors under the source license)
- **Source**: [https://arxiv.org/abs/2302.10731](https://arxiv.org/abs/2302.10731)
  (`arXiv:2302.10731v1`, staged `230220.tex`, February 20, 2023;
  posted February 21, 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work is provided as-is without warranties of any kind
  (see Section 5 of CC BY 4.0 at
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2302_10731/`,
  `Papers/arxiv_2302_10731/*.lean`, `Papers/arxiv_2302_10731/README.md`, and
  `## Formalization Notes`) is an AI-generated adaptation translating and formalizing
  the mathematical definitions, propositions, theorems, corollaries, and examples of the preprint
  into Lean 4, making routine domain and positivity hypotheses explicit and documenting two
  Section 4 formula discrepancies in `## Formalization Notes`.
- **Non-endorsement**: No endorsement by, or affiliation with, the original authors or copyright
  holders is implied.

## Scope

All eight mathematical sections (Sections 1.2 through 8) of `230220.tex` are formalized under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero
additional axioms. Non-formal visual figures (`Figure 1`–`Figure 3`) and external literature
remarks (polynomial root continuity in Rahman–Schmeisser and Maple/web references) lie outside
formal proof scope. Routine standing hypotheses from the paper (`0 < α`, `0 < β`, `0 < γ`, `z ≠ 0`)
are stated explicitly in the Lean theorem signatures, and Section 7 projections are proved for
arbitrary real inner product spaces (`[NormedAddCommGroup X] [InnerProductSpace ℝ X]`),
generalizing real Hilbert spaces without requiring completeness.

## Section-to-Module Map

| Source section (`230220.tex`) | Lean module | Contents |
|:--- |:--- |:--- |
| §1.2 | [`Facts.lean`](Papers/arxiv_2302_10731/Facts.lean) | Root multiplicities (`IsSimpleRoot`, `IsDoubleRoot`, `IsTripleRoot`), iterated-derivative criterion, complex Vieta formulas, and real-cubic root trichotomy. |
| §2 | [`DepressedCubicBasic.lean`](Papers/arxiv_2302_10731/DepressedCubicBasic.lean) | Radicand, Cardano/trigonometric definitions, `primCubeRoot`, derivatives, unique inflection point at `0`, Case 1 monotonicity, `g(z_-)g(z_+) = 4Δ`, and `0 < Δ` root theorem. |
| §2 | [`DepressedCubic.lean`](Papers/arxiv_2302_10731/DepressedCubic.lean) | Full depressed-cubic root-classification cases (`p < 0`, `p = 0`, `0 < p`), Viète trigonometric branch, complex conjugate multiplicities, and trichotomy. |
| §3 | [`GeneralCubicBasic.lean`](Papers/arxiv_2302_10731/GeneralCubicBasic.lean) | Inflection shift `x = z + x₀` (`x₀ = -b/(3a)`), preserved multiplicities, derivatives, unique inflection point, and Case 1 critical-point monotonicity. |
| §3 | [`GeneralCubic.lean`](Papers/arxiv_2302_10731/GeneralCubic.lean) | All root-classification cases (`\label{t:genroots1a}`–`\label{t:genroots3}`) and exact trichotomy corollary for general real cubics. |
| §4 | [`ConvexQuartic.lean`](Papers/arxiv_2302_10731/ConvexQuartic.lean) | Quartic convexity iff `0 < α ∧ 3β² ≤ 8αγ`, Fenchel conjugates and proximal maps for general quartics, `x⁴ + x³ + x² + x + 1`, and `αx⁴`, plus printed-formula counterexamples. |
| §5 | [`ReciprocalProx.lean`](Papers/arxiv_2302_10731/ReciprocalProx.lean) | Properness, convexity, lsc, and Fenchel conjugate of `α/x` on `(0, ∞)`, plus three-regime closed-form proximal mapping. |
| §6 | [`ParabolaEpigraphProj.lean`](Papers/arxiv_2302_10731/ParabolaEpigraphProj.lean) | Closedness, convexity, unique nearest point, and explicit cubic/trigonometric Euclidean projection onto `epi(α‖·‖²)`. |
| §7 | [`HyperbolicParaboloidProj.lean`](Papers/arxiv_2302_10731/HyperbolicParaboloidProj.lean) | Weighted Hilbert product norm on `X × X × ℝ` and explicit singleton projections `P_S(z, -z, γ)` and `P_S(z, z, γ)`. |
| §8 | [`PerspectiveProx.lean`](Papers/arxiv_2302_10731/PerspectiveProx.lean) | Conjugate/biconjugate identification of `perspectiveClosureFun` and closed-form proximal mapping across all parameter regimes. |
| Umbrella | [`Papers/arxiv_2302_10731/`](Papers/arxiv_2302_10731/) | Public re-export of all ten paper modules. |
| Formalization Notes | `## Formalization Notes` | Statement discrepancies in Section 4 (`230220.tex`), compiling counterexamples, and amended statements. |
