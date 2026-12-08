# Extraction Algorithm of Hom-Lie Algebras Based on Solvable and Nilpotent Groups

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the paper *Extraction Algorithm of Hom-Lie Algebras Based on Solvable and Nilpotent Groups* (`arXiv:2303.14826v2`) by Shadi Shaqaqha and Nadeen Kdaisat.

## Source & Attribution

- **Title**: Extraction Algorithm of Hom-Lie Algebras Based on Solvable and Nilpotent Groups
- **Authors**: Shadi Shaqaqha and Nadeen Kdaisat
- **Copyright**: Copyright © 2023 Shadi Shaqaqha and Nadeen Kdaisat (retained by the authors under the source license)
- **Source**: [arXiv:2303.14826](https://arxiv.org/abs/2303.14826) (`arXiv:2303.14826v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — <https://creativecommons.org/licenses/by/4.0/> ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Provided without warranties of any kind under Section 5 of CC BY 4.0 ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2303_14826/*.lean` and `README.md`) is an AI-generated formalization adapted from `arXiv:2303.14826v2`. All mathematical definitions, examples, theorems, and proofs have been translated and formalized in Lean 4; one statement discrepancy in Section 4 is noted and repaired under [Formalization Notes](#formalization-notes). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Formalizes all mathematical definitions, examples, lemmas, theorems, and corollaries in Sections 2–4 of `arXiv:2303.14826v2` (Section 1 is prose introduction; Sections 5–6 are open research questions and prose conclusion).
- **Standing non-triviality hypothesis**: The corollaries characterizing solvability class `1` and nilpotency class `1` as abelianness, as well as the strict-length central series characterization (`L_k = {0}` with `L_{k-1} ≠ {0}`), carry the explicit standing non-triviality assumption `[Nontrivial L]` (`L ≠ {0}`), since `{0}` is abelian of class `0`.

## Formalization Notes

- **Nilpotency class of the `n`-dimensional (`n ≥ 5`) zero-twist Hom-Lie algebra** (`main.tex:358-368`, `arXiv:2303.14826v2`):
  - For the `n`-dimensional (`n ≥ 5`) multiplicative Hom-Lie algebra `(L, [·, ·], 0)` with basis `{e_1, ..., e_n}` (`[e_i, e_j] = e_{i-1}` for `1 < i < j ≤ n`, `[e_1, e_j] = 0`), the unlabelled Section 4 Example states `L^{n-3} = {e_1, e_2}` and `L^{n-2} = {0}`, concluding that `L` is nilpotent of class `n - 2`.
  - Since `L^{n-3} = Span{e_1, e_2}` (`0`-indexed `Span{e_0, e_1}`) and `[e_2, e_n] = e_1` (`0`-indexed `[e_1, e_{n-1}] = e_0` for `n ≥ 5`), we instead have `L^i = Span{e_1, ..., e_{n - 1 - i}}` for `1 ≤ i ≤ n - 1`, `L^{n-2} = [L, L^{n-3}] = Span{e_1} ≠ {0}`, and `L^{n-1} = [L, L^{n-2}] = {0}`, so `L` is nilpotent of class `n - 1` rather than `n - 2`.
  - Formalized in `Papers/arxiv_2303_14826/Nilpotent.lean`: exact lower central series `Papers.arxiv_2303_14826.nilTestHomLie_lowerCentralSeries`, non-vanishing witness `Papers.arxiv_2303_14826.nilTestHomLie_lcs_sub_two_ne_bot`, universal refutation `Papers.arxiv_2303_14826.nilTestHomLie_not_nilpotentOfClass_sub_two`, concrete rational counterexample `Papers.arxiv_2303_14826.nilTestHomLie_five_rat_not_nilpotentOfClass_three`, and repaired nilpotency class `Papers.arxiv_2303_14826.nilTestHomLie_isNilpotentOfClass_sub_one`.

## Module Structure

All paper-specific declarations live inside `namespace Papers.arxiv_2303_14826` on top of the reusable Hom-Lie algebra modules `PaperLib.Algebra.HomLie.{Basic,Subalgebra,Quotient,Solvable,Nilpotent}`:

- [`Papers/arxiv_2303_14826/`](Papers/arxiv_2303_14826/) — Top-level paper export.
- [`Papers/arxiv_2303_14826/Preliminaries.lean`](Papers/arxiv_2303_14826/Preliminaries.lean) — Section 2: Hom-Lie algebras, morphisms, canonical constructions (`lieAlgebraHomLie`, `zeroTwistHomLie`, `abelianHomLie`, `finDirectSumHomLie`), 2D complex algebra `complexTwoHomLie`, 2×2 matrix algebra `matrixTwoHomLie`, polynomial algebra `polyHomLie` on `ℝ[X]` with non-Lie witness `96 X^3 ≠ 0`, quotient Hom-Lie algebras, the ideal-bracket theorem, and the 4-dimensional non-surjective twist counterexample `nonSurjIdealCounterexHomLie` showing `[H, K]` need not be an ideal of `L` when `α` is not surjective.
- [`Papers/arxiv_2303_14826/Solvable.lean`](Papers/arxiv_2303_14826/Solvable.lean) — Section 3: Derived series, metabelian algebras with non-abelian witness `complexTwoHomLie`, `nilTestHomLie` (`n ≥ 5`) non-Lie Jacobi witness and solvability classes `n / 2` (even) and `(n + 1) / 2` (odd), abelian quotient and solvable series characterizations, morphism functoriality, isomorphism `matrixTwoHomLie ≃ complexTwoHomLie` of solvability class `2`, subalgebra/quotient closure, extensions, product quotients, and product bounds.
- [`Papers/arxiv_2303_14826/Nilpotent.lean`](Papers/arxiv_2303_14826/Nilpotent.lean) — Section 4: Lower central series, `nilTestHomLie` (`n ≥ 5`) lower central series counterexample `L^{n-2} ≠ {0}` and repaired nilpotency class `n - 1`, central series and strict-length central series characterizations, non-nilpotency of `ℂ²` and `matrixTwoHomLie`, 2-dimensional non-nilpotent extension of nilpotent algebras, product nilpotency class `max m k`, and nilpotency implies solvability.
- [`Papers/arxiv_2303_14826/PolynomialExamples.lean`](Papers/arxiv_2303_14826/PolynomialExamples.lean) — Section 4 final two examples: explicit bracket formulas and exact stabilized derived/lower central series for `deg ≤ 3` and `deg ≤ 4` subalgebras of `ℝ[X]`, showing solvability does not imply nilpotency and `polyHomLie` is neither solvable nor nilpotent.
