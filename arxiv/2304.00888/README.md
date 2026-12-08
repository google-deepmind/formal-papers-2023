# Local Differences Determined by Convex Sets (`arXiv:2304.00888v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Krishnendu Bhowmick, Miriam Patry, and
Oliver Roche-Newton, *Local differences determined by convex sets* (`arXiv:2304.00888v1`).

## Formalization Notes

The notes below record mathematical discrepancies identified in the compiled LaTeX source
`main.tex` (`arXiv:2304.00888v1`, Krishnendu Bhowmick, Miriam Patry,
and Oliver Roche-Newton, *Local differences determined by convex sets*), together with compiling Lean
counterexamples on canonical finite sets of reals and the amended theorems proved in the
formalization.

### 1. Recursive Definition of `k`-Convexity (Section 1, Definition 1.3, lines 238–240)

- **Source statement (`arXiv:2304.00888v1`, `main.tex` lines 238–240)**:
  Defines `S` to be a `k`-convex set if `D_1(S)` is `(k - 1)`-convex, with a convex set called
  `1`-convex, without requiring `S` itself to remain `1`-convex in the inductive step. Section 2
  (line 308) subsequently invokes the property that every `2`-convex set is convex (and thus
  satisfies `|D_3(S)| ≥ |S| + 2`).
- **Note**: Without requiring `S` itself to be convex in the recursive step, `D_1(S)` can be
  convex while `S` fails convexity (even though the differences `s_{i+1} - s_i` still form a convex
  set once sorted, because `D_1(S)` is an unordered set of consecutive differences).
- **Compiling Lean counterexample (`Papers/arxiv_2304_00888/Defs.lean`, in
  `namespace Papers.arxiv_2304_00888`)**:
  `naiveTwoConvexCounterexample = {0, 23, 40, 53, 63, 93}` satisfies:
  - `#naiveTwoConvexCounterexample = 6` (`card_naiveTwoConvexCounterexample`),
  - `#(localDiffUpTo 1 naiveTwoConvexCounterexample) = 5` and
    `(localDiffUpTo 1 naiveTwoConvexCounterexample).IsAddConvex`
    (`isAddConvex_localDiffUpTo_one_naiveTwoConvexCounterexample`, since
    `D_1(S) = {10, 13, 17, 23, 30}`),
  - `¬ naiveTwoConvexCounterexample.IsAddConvex` (`not_isAddConvex_naiveTwoConvexCounterexample`),
  - `#(localDiffUpTo 3 naiveTwoConvexCounterexample) = 7 < 6 + 2`
    (`card_localDiffUpTo_three_naiveTwoConvexCounterexample`).
- **Amended formalization**: `IsKAddConvex (k + 1) S` is defined as
  `S.IsAddConvex ∧ (localDiffUpTo 1 S).IsKAddConvex k` (matching Hanson–Roche-Newton–Rudnev),
  ensuring `IsKAddConvex.isAddConvex` for all `k ≥ 1` and preserving Theorems 1.4 and 1.5.

### 2. Cardinality of `D_{\{1,2,3,5\}}(S)` (Section 2, lines 321–326)

- **Source statement (`arXiv:2304.00888v1`, `main.tex` lines 321–326)**:
  For the `2`-convex set `S` constructed in the proof of Theorem 1.1 (`s_1 = 0, s_2 = 10, s_3 = 23,
  s_4 = 40`, `s_i = s_{i-1} + s_{i-2} - s_{i-4}` for `i ≥ 5`), the text states
  `|D_{\{1,2,3,5\}}(S)| = n + 4` and concludes that `|D_{\{1,2,3,5\}}(S')| ≥ n + 4` for every
  convex set `S'` of size `n` because the two largest elements of `D_{\{1,2,3,5\}}(S)` are not in
  `D_3(S)`.
- **Note**: From the gap recurrence `d_{k+3} = d_{k+1} + d_k` (`d_k = s_{k+1} - s_k`), the
  lag-`5` differences satisfy `s_{k+5} - s_k = d_{k+8} = s_{k+6} - s_{k+3} ∈ D_3(S)` for every
  `0 ≤ k ≤ n - 7`. Consequently, only the single largest lag-`5` difference `s_{n-1} - s_{n-6}`
  lies outside `D_3(S)` (when `n ≥ 6`; at `n = 5`, `D_{\{5\}}(S) = ∅`), giving
  `|D_{\{1,2,3,5\}}(S)| = n + 3` for all `n ≥ 6` (and `7` at `n = 5`).
- **Compiling Lean counterexamples (`Papers/arxiv_2304_00888/Thm1.lean`, in
  `namespace Papers.arxiv_2304_00888`)**:
  - `counterexample_localDiffSet_1235_six`: `thm1Finset 6 ∈ convexFinsets 6`,
    `thm1Finset 6 ∈ twoConvexFinsets 6`, and `#(localDiffSet {1, 2, 3, 5} (thm1Finset 6)) = 9 ≠ 10`.
  - `not_forall_card_localDiffSet_1235_ge_add_four`: for every `n ≥ 5`,
    `¬ ∀ S ∈ convexFinsets n, n + 4 ≤ #(localDiffSet {1, 2, 3, 5} S)`.
- **Amended formalization (`Papers/arxiv_2304_00888/Thm1.lean`)**:
  - `IsAddConvex.card_add_three_le_card_localDiffSet_1235`: for every convex set `S` with
    `6 ≤ #S`, `#S + 3 ≤ #(localDiffSet {1, 2, 3, 5} S)`.
  - `minLocalDiffSet_1235`: for all `n ≥ 6`, `minLocalDiffSet {1, 2, 3, 5} n = n + 3`.

### 3. Unbounded Step Parameter `i` in Theorem 1.6 (Section 1, lines 265–269)

- **Source statement (`arXiv:2304.00888v1`, `main.tex` lines 265–269)**:
  States "For all `i ∈ ℕ`, `D_i(n) ≫ i^{3/2}`" without bounding `i ≤ n` (or `n ≥ 2`).
- **Note**: For any fixed set size `n`, `D_i(S)` only depends on `min i (n - 1)` and satisfies
  `D_i(n) ≤ n^2` for all `i ∈ ℕ`, so no uniform constant `C > 0` can satisfy `C · i^{3/2} ≤ D_i(n)`
  for all `n, i ∈ ℕ`. Moreover, at `n = 1` and `i = 1`, `D_1(1) = 0`.
- **Compiling Lean counterexamples (`Papers/arxiv_2304_00888/IncidenceAndRemarks.lean`, in
  `namespace Papers.arxiv_2304_00888`)**:
  - `not_exists_const_rpow_le_minLocalDiff_unbounded`:
    `¬ ∃ C > 0, ∀ (n i : ℕ), C * (i : ℝ) ^ (3 / 2 : ℝ) ≤ (minLocalDiff i n : ℝ)`.
  - `minLocalDiff_one_one`: `minLocalDiff 1 1 = 0`.
- **Amended formalization (`Papers/arxiv_2304_00888/IncidenceAndRemarks.lean`)**:
  - `IsAddConvex.exists_const_rpow_le_card_localDiffUpTo`: there exists `C > 0` such that
    `C * i ^ (3 / 2) ≤ #(localDiffUpTo i S)` for every convex set `S` with `2 ≤ #S` and every
    `i ≤ #S`.
  - `exists_const_rpow_le_minLocalDiff`: `C * i ^ (3 / 2) ≤ minLocalDiff i n` for all
    `2 ≤ n` and `i ≤ n`.

## Source & Attribution

- **Title**: *Local differences determined by convex sets*
- **Authors**: Krishnendu Bhowmick, Miriam Patry, Oliver Roche-Newton
- **Copyright**: Copyright © 2023 the authors (retained under the Creative Commons license below)
- **Source**: [arXiv:2304.00888v1](https://arxiv.org/abs/2304.00888)
  (`https://arxiv.org/abs/2304.00888`, formalized version `arXiv:2304.00888v1`,
  compiled LaTeX source `main.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  `https://creativecommons.org/licenses/by/4.0/`
  (legal code: `https://creativecommons.org/licenses/by/4.0/legalcode`)
- **Disclaimer of Warranties**: The source preprint and adapted material are provided without
  warranties as described in Section 5 of the CC BY 4.0 license
  (`https://creativecommons.org/licenses/by/4.0/legalcode`).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2304_00888/`,
  `Papers/arxiv_2304_00888/*.lean`, and `README.md`) is an AI-generated adapted work
  translating and formalizing the mathematical definitions, theorems, and proofs of `arXiv:2304.00888v1`
  into Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

- **Zero `sorry`s & axiom status**: Every declaration in `Papers.arxiv_2304_00888` is proved
  under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) only, with zero `sorry`s
  and zero megatheorem axioms.
- **Compiled TeX coverage**: Covers all formalizable statements across Sections 1–3 of
  `main.tex` (excluding commented-out draft blocks and post-`\end{document}`
  material).
- **Exact scope notes**:
  - The planar incidence bounds ((11), Theorem 1.6, and the Section 3.1
    local sumset bound) build on the Szemerédi–Trotter theorem for translates of strictly convex
    curves and the Elekes–Nathanson–Ruzsa sumset theorem proved under standard Lean axioms in
    `PaperLib.Combinatorics.PlanarIncidence.ConvexTranslate`.
  - In Section 3.1 (`E_i(S)`), the formalization proves the exact disjoint-block sumset reduction
    `Papers.arxiv_2304_00888.sum_card_add_sub_le_card_localSumUpTo` and combines it unconditionally
    with Elekes–Nathanson–Ruzsa to obtain `|E_i(S)| ≫ |S| i^{1/2}`
    (`Papers.arxiv_2304_00888.IsAddConvex.exists_const_mul_rpow_half_le_card_localSumUpTo`). The
    paper's Section 1 literature citation of Rudnev–Stevens (`|S + S| ≫ n^{30/19} / (\log n)^c`) is
    not imported or assumed.
  - Small-cardinality boundary hypotheses (`n ≥ 3` for `D_2(n) = n` and `D_2^2(n) = n`;
    `n = 0 ∨ n ≥ 3` for Theorem 1.2; `n ≤ 1 ∨ n ≥ 3` for Theorem 1.5) are stated explicitly alongside
    exact small-`n` evaluations. Three statement discrepancies in `arXiv:2304.00888v1` are recorded
    with compiling counterexamples and amended statements in `## Formalization Notes`.

## Module Map

### Supporting Reusable Libraries (`PaperLib`)

| Module | Contents |
|:--- |:--- |
| `PaperLib.Combinatorics.Additive.ConvexFinset` | Additively convex finite sets `Finset.IsAddConvex`, gap monotonicity, interval gluing, strictly-convex real characterizations, and energy bounds |
| `PaperLib.Combinatorics.PlanarIncidence.ConvexTranslate` | Translates of strictly convex curves, Szemerédi–Trotter incidence bound (via Székely's Crossing Lemma), and Elekes–Nathanson–Ruzsa sumset/difference-set theorems |

### Paper Formalization (`Papers.arxiv_2304_00888`)

| Section in `arXiv:2304.00888v1` | Module | Key Declarations (`Papers.arxiv_2304_00888.*`) |
|:--- |:--- |:--- |
| §1 (`D_I`, `D_i`, `E_i`, (3), `k`-convexity, `D_1`, `D_2`) | [`Defs.lean`](Papers/arxiv_2304_00888/Defs.lean) | `localDiffSet`, `localDiffUpTo`, `localSumUpTo`, `IsKAddConvex`, `fibShiftFinset`, `minLocalDiff_one`, `minLocalDiff_two`, `minLocalDiffTwoConvex_two` |
| §1–§2 (Theorems 1.1 & 1.4, `D_{\{1,2,3,5\}}`) | [`Thm1.lean`](Papers/arxiv_2304_00888/Thm1.lean) | `IsAddConvex.card_add_two_le_card_localDiffUpTo_three`, `thm1Finset`, `minLocalDiff_three`, `minLocalDiffTwoConvex_three`, `minLocalDiffSet_1235` |
| §1–§2 (Theorems 1.2 & 1.5, `D_{\{1,2,4\}}`, `D_4(n) ≤ 2n - 2`) | [`Thm2And3.lean`](Papers/arxiv_2304_00888/Thm2And3.lean) | `IsAddConvex.card_localDiffSet_124_ge`, `IsAddConvex.card_localDiffUpTo_four_ge`, `minLocalDiff_four_bounds`, `IsKAddConvex.card_localDiffUpTo_four_ge`, `minLocalDiffTwoConvex_four_ge` |
| §1–§3 ((11), Theorem 1.6, `[RNW]`, §3.1 `E_i`, §3.2 `D_{\{2,3,4\}}`) | [`IncidenceAndRemarks.lean`](Papers/arxiv_2304_00888/IncidenceAndRemarks.lean) | `IsAddConvex.exists_const_le_card_indexPairDiffSet`, `exists_const_rpow_le_minLocalDiff`, `exists_isAddConvex_card_indexPairDiffSet_eq_one`, `IsAddConvex.exists_const_mul_rpow_half_le_card_localSumUpTo`, `card_localDiffSet_234_sec32Finset_le` |
| Root module | [`Papers/arxiv_2304_00888/`](Papers/arxiv_2304_00888/) | Re-exports all paper modules |
