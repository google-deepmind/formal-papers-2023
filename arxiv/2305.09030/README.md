# Generalized Dyck Paths and Their Areas (`arXiv:2305.09030`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of AJ Bu and Doron Zeilberger, *Using Symbolic Computation to Explore Generalized Dyck Paths and Their Areas* (`arXiv:2305.09030`, dated May 15, 2023).

## Source & Attribution

- **Title**: *Using Symbolic Computation to Explore Generalized Dyck Paths and Their Areas*
- **Author(s)**: AJ Bu, Doron Zeilberger
- **Copyright**: Copyright © 2023 AJ Bu, Doron Zeilberger (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.09030v1 (`arXiv:2305.09030v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, constructions, functional equations, algebraic elimination identities, closed-form coefficient theorems, initial coefficient tables, and algebraicity / D-finiteness / P-recursiveness results in `main.tex` are formalized under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`, zero custom axioms, and no external axiom pillars or conditional conjecture hypotheses.

Notes on source correspondence:

- In `main.tex` (line 577), the displayed expansion around $q = 1$ contains the single-character typographical misprint $(q - i)^i$ in place of $(q - 1)^i$ (matching line 239 and the accompanying $O((q - 1)^{k+1})$ remainder on line 577); the formalization uses the intended $(q - 1)^i$ expansion throughout.
- The external Maple script and precomputed text files referenced in the Sample Output section (`GDW.txt`, `oGDW1.txt`, `oGDW2.txt`, `oGDW3.txt`, `oGDW7.txt`, `oGDW8.txt`) are external links not included in the arXiv LaTeX source (`main.tex`). The general theorems `isAlgebraic_straightF`, `isDFinite_straightF`, `isAlgebraic_taylorF`, `isDFinite_taylorF`, `isAlgebraic_areaPowerMoment`, and `isDFinite_areaPowerMoment` hold uniformly for every finite integer step set `S : Finset ℤ`.

## Module Architecture

Reusable foundation module added alongside this formalization:

- `PaperLib/RingTheory/Derivation/JacobianAlgebraic.lean` — multivariate polynomial chain rule for derivations, characteristic-zero Jacobian criterion for Kähler vanishing and algebraicity, derivative stability of finitely generated power-series adjunctions, and linearized higher-order lifting.

Paper modules (all declarations inside `namespace Papers.arxiv_2305_09030`, exported by [`Papers/arxiv_2305_09030/`](Papers/arxiv_2305_09030/)):

- [`Walks.lean`](Papers/arxiv_2305_09030/Walks.lean) — `GenDyckWalk`, `StrictGenDyckWalk`, trapezoidal and intermediate-height `area`, canonical equivalences to Mathlib's `DyckWord` (`dyckEquivDyckWord`) and PaperLib's `MotzkinPath` (`motzkinEquivLukasiewiczMotzkin`, `motzkinEquivLatticeMotzkinPath`), and the unrestricted Laurent constant-term identity (`card_unrestrictedWalk_eq_laurentPolynomial_coeff`).
- [`WalkOps.lean`](Papers/arxiv_2305_09030/WalkOps.lean) — empty walk, length/bound casts, append, take/drop, vertical shift `lift`/`lower`, `cons`/`snoc`, and `posSteps`/`negSteps`.
- [`Decomp.lean`](Papers/arxiv_2305_09030/Decomp.lean) — first-return and last-visit bijections (`decompPosPos`, `decompPosZero`, `decompZeroPos`, `decompZeroZeroSuccNotMem`, `decompZeroZeroSuccMem`) and their `twiceArea` identities.
- [`StrictDecomp.lean`](Papers/arxiv_2305_09030/StrictDecomp.lean) — endpoint-step bijections (`strictDecompZeroPos`, `strictDecompPosZero`, `strictDecompZeroZero`) and their `twiceArea` identities.
- [`EliminationExamples.lean`](Papers/arxiv_2305_09030/EliminationExamples.lean) — Buchberger degree-12 elimination (`buchberger_ideal_mem`, `buchberger_elim`, `buchberger_witness_one_zero_zero`), `S = {1, 2, -1, -2}` straight elimination (`elim_1212_of_isRegular`), and `S = {2, 1, 0, -1, -2}` straight and `4 × 4` matrix determinant sum-of-areas elimination (`elim_21012_straight_of_isRegular`, `elim_21012_sumArea`).
- [`StraightEnumeration.lean`](Papers/arxiv_2305_09030/StraightEnumeration.lean) — `straightF` / `straightG`, trivial step-set cases (`posSteps S = ∅` or `negSteps S = ∅`), all eight straight recurrence equations, closed polynomial system (`straightSystem`, `constantCoeff_jacobiDet_straightSystem`), `isAlgebraic_straightF`, `isDFinite_straightF`, `exists_pRecursive_straightF`, Catalan/Motzkin bridges (`straightF_dyck_eq_subst_catalanSeries`, `straightF_motzkin_eq_motzkinSeries`), and `straightF_12m1m2_quartic`.
- [`AreaFunctional.lean`](Papers/arxiv_2305_09030/AreaFunctional.lean) — `areaF` / `areaG` (`u = Polynomial.X` for $q^{1/2}$), `areaF00` / `areaG00` (`q = Polynomial.X`), `map_areaF00_eq_areaF`, all eight `(t, q^{1/2})` functional equations, classical Dyck and Motzkin `(t, q)` functional equations, non-algebraicity of Dyck `areaF00` (`not_isDFinite_eval_dyck_areaF00`, `not_isAlgebraic_dyck_areaF00`, `not_isAlgebraic_map_ratFunc_dyck_areaF00`), and `area_system_21012`.
- [`TaylorMoments.lean`](Papers/arxiv_2305_09030/TaylorMoments.lean) — `swapPowerSeries`, `qShift`, `rescaleOneAddY`, `simpleLemma`, `uSeries = (1 + Y)^{1/2}`, `areaFTaylorSeries` / `areaGTaylorSeries`, `taylorF` / `taylorG`, lifted functional equations, `areaPowerMoment`, `eulerQDeriv` / `eulerOneAddY`, Stirling conversion (`areaPowerMoment_eq_sum_stirlingSecond_taylorF`), `taylorSol_mem_adjoin`, `isAlgebraic_taylorF`, `isDFinite_taylorF`, `isAlgebraic_areaPowerMoment`, `isDFinite_areaPowerMoment`, and `exists_pRecursive_areaPowerMoment`.
- [`AreaAlgebraic.lean`](Papers/arxiv_2305_09030/AreaAlgebraic.lean) — `sumAreaF` / `sumAreaG`, dual-number first-order extraction, `strict_dyck_sumAreaG_eq`, `shapiro_rogers_woan` ($4^{n-1}$ for $0 < n$), `dyck_sumAreaF_eq`, `strict_motzkin_sumAreaG_eq`, `strict_motzkin_sumArea_closed_form` (OEIS A015518), `motzkin_sumAreaF_eq`, `sumAreaPoly21012_sumAreaF_21012`, `coeff_sumAreaF_21012_eq` (all 30 initial coefficients), and algebraicity / D-finiteness / P-recursiveness corollaries.

## Verification

```bash
lake build --no-ansi -q PaperLib.RingTheory.Derivation.JacobianAlgebraic 'Papers.arxiv_2305_09030'
lake exe runLinter --no-build PaperLib.RingTheory.Derivation.JacobianAlgebraic 'Papers.arxiv_2305_09030'
lake exe module-system PaperLib.RingTheory.Derivation.JacobianAlgebraic 'Papers.arxiv_2305_09030'
lake exe axioms --module PaperLib.RingTheory.Derivation.JacobianAlgebraic
lake exe axioms --module 'Papers.arxiv_2305_09030'
```
