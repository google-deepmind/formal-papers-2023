# Formalization of *Correlation-Based And-Operations Can Be Copulas: A Proof* (`arXiv:2301.05507v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Correlation-Based And-Operations Can Be Copulas: A Proof*
- **Author(s)**: Enrique Miralles-Dolz, Ander Gray, Edoardo Patelli, Scott Ferson, Vladik Kreinovich, Olga Kosheleva
- **Copyright**: Copyright © 2023 Enrique Miralles-Dolz, Ander Gray, Edoardo Patelli, Scott Ferson, Vladik Kreinovich, Olga Kosheleva (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.05507 (`arXiv:2301.05507v1`); arXiv stat.OT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory formalizes the entire mathematical content of `arXiv:2301.05507v1` in Lean 4 on top of `Mathlib` and the shared bivariate copula framework (`ProbabilityTheory.IsCopula`, `ProbabilityTheory.Copula`, and `ProbabilityTheory.rectVolOn`), proving the paper's main proposition and every step of its proof unconditionally **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

Specifically, for every correlation parameter $\rho \in [-1, 1]$, the Fréchet-clamped correlation-based and-operation
$$f_\rho(a, b) = T_{a,b}\!\left(a \cdot b + \rho \sqrt{a(1 - a)b(1 - b)}\right)$$
defines a valid bivariate copula `Papers.arxiv_2301_05507.corrCopula` on `[0, 1]²`.

## Module Map

### Shared Copula Background (`PaperLib`)

- `PaperLib/Probability/Copula/TwoIncreasing.lean`: General bivariate rectangle volume `ProbabilityTheory.rectVolOn`, finite grid additivity (`rectVolOn_sum_grid`), uniform-mesh reduction (`rectVolOn_nonneg_of_uniform_grid`), continuous extension from `[ε, 1 - ε]²` to `[0, 1]²` (`rectVolOn_nonneg_of_interior_eps`), the Durante–Jaworski smooth mixed-derivative criterion (`rectVolOn_nonneg_of_mixedDeriv_nonneg`), and top-edge slope comparison (`rectVolOn_nonneg_of_deriv_le_one`).

### Paper Formalization (`Papers/arxiv_2301_05507/`)

- `Papers/arxiv_2301_05507/Defs.lean`: Section 1 definitions (`rawCorrAnd`, `frechetLowerBound`, `frechetUpperBound`, three-branch `truncOp`, `corrAnd`), symmetry, Fréchet bounds, joint continuity on `[0, 1]²`, groundedness, uniform margins, exact recovery of `Copula.indep`, `Copula.frechetUpper`, and `Copula.frechetLower` at `ρ = 0, 1, -1`, and the `a = b = 0.1, ρ = -1` counterexample showing `rawCorrAnd (-1)` is not a copula.
- `Papers/arxiv_2301_05507/InteriorCalculus.lean`: Parts 2°–4° (`rawCorrAndDerivA`, `rawCorrAndMixedDeriv`, derivative formulas on `(0, 1)²`, nonnegativity of the mixed partial derivative throughout the untruncated interior for both `ρ > 0` and `ρ < 0`, and two-increasingness on interior untruncated rectangles).
- `Papers/arxiv_2301_05507/BoundaryPos.lean`: Parts 5°–6° (`0 < ρ ≤ 1`: boundary curves `posUpperBdry` and `posLowerBdry`, strict monotonicity, fixed points at `0` and `1`, explicit `ε²(1 - ρ²)` diagonal separation on `[ε, 1 - ε]`, slope-`1` crossing boxes, `3 × 3` crossing-grid decomposition, and full two-increasingness on `[0, 1]²`).
- `Papers/arxiv_2301_05507/BoundaryNeg.lean`: Part 7° (`-1 ≤ ρ < 0`: involutive decreasing boundary curves `negLowerBdry` and `negUpperBdry`, anti-diagonal separation on `[ε, 1 - ε]`, crossing boxes for `a + b ≤ 1` and `a + b ≥ 1`, `3 × 3` crossing-grid decomposition, and full two-increasingness on `[0, 1]²`).
- `Papers/arxiv_2301_05507/Main.lean`: Part 8° and main proposition (`rectVolOn_corrAnd_nonneg`, `isCopula_corrAnd`, `corrCopula`), coordinate symmetry (`swap_corrCopula`), survival self-duality (`survival_corrCopula`), endpoint copula identifications, and non-vacuity separation witnesses (`exists_corrCopula_distinct`).
- `Papers/arxiv_2301_05507/`: Top-level module re-exporting all paper modules.
