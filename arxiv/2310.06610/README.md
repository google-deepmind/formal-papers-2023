# Formalization of *On variations of Yama Nim and Triangular Nim* (`arXiv:2310.06610v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of every definition, game ruleset, theorem, proposition, corollary, remark, and concrete example in *On variations of Yama Nim and Triangular Nim* (`arXiv:2310.06610v1`, 2023-10-10) by Shun-ichi Kimura and Takahiro Yamashita, verified completely inside `namespace Papers.arxiv_2310_06610` under **standard Lean axioms** (`[propext, Classical.choice, Quot.sound]`) with zero external axioms or conjectures.

> **Important Scope & Refuted / Repaired Literal Statements**: Several definitions, remarks, corollaries, and theorem statements in `arXiv:2310.06610v1` require formal correction or are refuted as literally written. In every case, this formalization proves explicit Lean disproofs/counterexamples on the paper's genuine objects and proves the exact sharp amended results (see `## Formalization Notes` for line-by-line analysis and `main.tex` line references). In particular:
> - **Triangular Nim universal misère admissibility (`main.tex:255,259`)**: The source corollary claims that Triangular Nim is *"not universally admissible"*, citing `(1, 3)` as a counterexample. Both `(2, 1)` (`g = 0`) and `(2, 0)` (`g = 1`) lie in the final phase, so `(1, 3)` satisfies condition `(iii)` (`Papers.arxiv_2310_06610.triangularNim_one_three_cond_iii`), and Triangular Nim **is** universally misère-admissible (`Papers.arxiv_2310_06610.cor_tri_universallyMisereAdmissible`, refuting `Papers.arxiv_2310_06610.not_cor_tri_not_universallyAdmissible`).
> - **Three-heap ruleset `(6)` (`main.tex:441`)**: No well-founded game matching ruleset `(6)` on positive triples has the stated sorted P-position set (`Papers.arxiv_2310_06610.not_thm_ruleset6_forall_wellFounded`), because `(1, 2, 3)` has unique move `(2, 3, 0)` while neither `(1, 2, 3)` nor `(0, 2, 3)` belongs to `ruleset6PSetPaperSorted`. Two concrete continuations (`threeHeapRuleset6Sink` and `threeHeapRuleset6Removal`) are analyzed in detail.

## Formalization Notes

All references below cite compiled `main.tex` (`arXiv:2310.06610v1`, 2023-10-10) by Shun-ichi Kimura and Takahiro Yamashita, together with verified Lean 4 counterexamples and amended theorems in `namespace Papers.arxiv_2310_06610` under standard Lean axioms (`[propext, Classical.choice, Quot.sound]`).

### 1. Universal Misère Admissibility Definition (`main.tex:145-146`)

- **Compiled text**: Conditions `(i)` and `(ii)` write:
  - `(i)` *"If $m\in X$ has Grundy number $1$ and in the normal phase, for any option $m'\in f(m)$ with $g(m)=0$, $m$ is in the normal phase."*
  - `(ii)` *"If $m\in X$ has Grundy number $0$ and in the final phase, for any option $m'\in f(m)$ with $g(m)=1$, $m$ is in the final phase."*
- **Note**: In both clauses the target is `m'`, not `m` (`g(m') = 0`, `m'` normal in `(i)`; `g(m') = 1`, `m'` final in `(ii)`). As literally printed, `g(m) = 0` contradicts `g(m) = 1` in `(i)` and `g(m) = 1` contradicts `g(m) = 0` in `(ii)`, rendering both clauses vacuously satisfied.
- **Lean witness**: `IsUniversallyMisereAdmissibleLiteral` and `Papers.arxiv_2310_06610.exists_fin_five_literalUniversal_not_universal` construct a well-founded out-locally finite game digraph on `Fin 5` satisfying the literal definition while failing `Digraph.IsUniversallyMisereAdmissible` (vertex `4` is normal with `g = 1` and moves to final sink `0` with `g = 0`).

### 2. Remark `\ref{misere2}` Non-Sink Hypothesis (`main.tex:153`)

- **Compiled text**: *"Assume that for any position $m\in X$ with $g(m)=0$, there exists some option $m'\in f(m)$ with $g(m')=1$."*
- **Note**: Every nonempty well-founded digraph has a terminal sink `m`, which satisfies `g(m) = 0` and has no options (`f(m) = ∅`), making the literal premise false on every nonempty game.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2310_06610.not_remark_misere2_literal` proves the literal hypothesis false on every nonempty well-founded out-locally finite digraph. Adding the non-sink guard `¬ G.IsSink s` recovers the statement (`Papers.arxiv_2310_06610.remark_misere2_repaired`, invoking `Digraph.isFinalPhase_of_forall_grundy_eq_zero` and `Digraph.IsMisereAdmissible.isUniversallyMisereAdmissible_of_forall_grundy_eq_zero`), matching the intended applications in Sections 2 and 4.

### 3. Corollary `\ref{yama2}` on Yama Nim (`main.tex:181`)

- **Compiled text**: *"When $(x, y)$ has some option with its Grundy number $0$, then there is an option $(x', y')$ with the Grundy number $1$."*
- **Note**: At `(0, 2)` (`g = 1`), the unique option in `yamaNim` is `(1, 0)` (which has `g = 0`), and there is no option of Grundy number `1`.
- **Lean 4 counterexample and formalization**: `yamaNim_adj_zero_two_iff` and `Papers.arxiv_2310_06610.not_cor_yama2_literal` disprove the literal statement at `(0, 2)`. Following the paper's proof (`main.tex:183`), replacing *"has some option with Grundy number `0`"* by *"`g(x, y) = 0` and non-empty options (`¬ yamaNim.IsSink`)"* makes the step hold (`Papers.arxiv_2310_06610.cor_yama2_step_repaired`), giving `cor_yama2_finalPhase`, `cor_yama2_universallyMisereAdmissible`, and `cor_yama2_miserePPosition`.

### 4. Triangular Nim Universal Misère Admissibility (`main.tex:255,259`)

- **Compiled text**: The Corollary asserts *"Triangular Nim is admissible, but is not universally admissible."* Its proof (`main.tex:259`) writes: *"From $(1,3)$, the options are $\{(2, 1), (2, 0), (3, 0)\}$. $(2, 1)$ is in the final phase with Grundy number $0$, $(2, 1)$ is in the final phase with Grundy number $1$, and $(3, 0)$ has Grundy number $2$, so it is not universally admissible."*
- **Note**: Alongside repeating `(2, 1)` where `(2, 0)` (`g = 1`, final phase) was meant, the argument draws the opposite conclusion from condition `(iii)` of universal admissibility (`main.tex:147`): condition `(iii)` requires `g(s) > 1` positions to admit options `t₀` (`g = 0`) and `t₁` (`g = 1`) in the **same** phase (both normal or both final). Here `(2, 1)` (`g = 0`) and `(2, 0)` (`g = 1`) are **both** in the final phase, so `(1, 3)` satisfies condition `(iii)` rather than violating it, and Triangular Nim is in fact universally misère-admissible.
- **Lean 4 counterexample and formalization**: `triangularNim_adj_one_three_iff` verifies the three options of `(1, 3)`, `triangularNim_one_three_cond_iii` verifies condition `(iii)` at `(1, 3)`, `Papers.arxiv_2310_06610.cor_tri_universallyMisereAdmissible` proves full universal misère admissibility of `triangularNim`, and `Papers.arxiv_2310_06610.not_cor_tri_not_universallyAdmissible` provides an explicit counterexample to the source's negative claim.

### 5. Definition of `$ab$-Triangular Nim` & Proof of `\ref{abyama}` (`main.tex:269,280,282`)

- **Compiled text (`main.tex:269`)**: Second option set writes `{(x + b, y - i) | a ≤ i ≤ y, b ≤ j < i}` instead of `{(x + j, y - i) | a ≤ i ≤ y, b ≤ j < i}`.
- **Note**: Under the literal `(x + b, y - i)` move (`abTriangularNimLiteral`), at `a = 2, b = -1`, the position `(0, 4)` has no legal moves (`x = 0 < 2` and `0 + (-1) < 0` on `ℕ × ℕ`), so `(0, 4)` is a sink and P-position outside `⋃ k, abRectangle 2 (-1) k`.
- **Lean 4 counterexample and formalization**: `abTriangularNimLiteral_two_negOne_isSink` and `Papers.arxiv_2310_06610.exists_counterexample_abTriangularNimLiteral` disprove the characterization for `abTriangularNimLiteral`. Using the intended `(x + j, y - i)` (`abTriangularNim`) proves `\label{abyama}` for all `0 < a` and `b < a` (`Papers.arxiv_2310_06610.thm_abyama_abTriangular`), while `thm_abyama_abYama` holds for `0 ≤ b < a` and `exists_counterexample_abYamaNim_of_neg` confirms sharpness at `a = 2, b = -1, (0, 4)`.
- **Proof discrepancy (`main.tex:280,282`)**: In the `b < 0` domination proof (`main.tex:280`), when `k(a - b) + a ≤ x`, the text moves `(x, y)` to `(x + b, k(a - b))`, which violates `k(a - b) ≤ x + b` whenever `x + b < k(a - b)` (and is negative when `k = 0` and `a + b < 0`, e.g. `a = 2, b = -5, (2, 2)`). `AbVariations.lean` replaces this step with `(k(a - b) + a - 1, k(a - b))`, which always lies in `ℕ × ℕ ∩ abRectangle a b k`. Line `282` also prints `y' ≤ y + a` where `y' ≤ y - a` is meant.

### 6. Section 4 Remark on Yama Nim with `c`-Wythoff Twist (`main.tex:313-316`)

- **Compiled text**: *"The set of $\mathcal{P}$-positions for Yama Nim with $c$-Wythoff twist is, when $c=0$, $\{(0,2),(1,1),(2,0),(2,3),(3,2)\}\cup\{(x,3)\mid x\ge 6\}\cup\{(3,y)\mid y\ge 6\}$, and for $c\ge 1$, $\{(0,2),(1,1),(2,0)\}\cup\{(x,2)\mid x\ge 5+c\}\cup\{(2,y)\mid y\ge 5+c\}$."*
- **Note**: The word *"misère"* (or *"Grundy-`1`"* ) is omitted: under normal play, `(1, 1)` belongs to the stated set (`one_one_mem_yamaWythoffMiserePSet`), yet moves via `1`-Wythoff move to the sink `(0, 0)`, so `(1, 1)` is a normal-play N-position (`(0, 0), (0, 1), (1, 0), ...` are the normal P-positions in `prop_yamaWythoff_isPPosition`).
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2310_06610.not_remark_yamaWythoff_normalP` disproves `(1, 1)` as a normal-play P-position, while `remark_yamaWythoff_grundy_eq_one_iff` and `Papers.arxiv_2310_06610.remark_yamaWythoff_miserePPosition_iff` verify that `yamaWythoffMiserePSet c` characterizes both `g = 1` and misère P-positions for all `c : ℕ`.

### 7. Geometric and Sub-Geometric Twist Definitions (`main.tex:350-352`)

- **Compiled text**: The `d`-geometric and `d`-sub-geometric move conditions literally write `i ≤ 2j - 2` and `j ≤ 2i - 2` (`main.tex:350`), and `i ≤ 2j - 1` and `j ≤ 2i - 1` (`main.tex:352`), hardcoding `2` in place of `d`.
- **Note**: For any `d > 2` (in particular `d = 3`), the literal definitions freeze the game to `d = 2`: `(1, 1)` is a sink P-position of `triangularGeometricLiteral` outside `geomPSet 3`, and `(1, 3)` is a P-position of `triangularSubGeometricLiteral` outside `subGeomPSet 3` (whose first positive pair is `(1, 4)`).
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2310_06610.triangularGeometricLiteral_one_one_disproof` and `Papers.arxiv_2310_06610.triangularSubGeometricLiteral_one_three_disproof` establish these `d = 3` counterexamples, while `thm_triangularGeometric` and `thm_triangularSubGeometric` prove the general theorems for all `d ≥ 2` using `i + 2 ≤ d * j, j + 2 ≤ d * i` and `i + 1 ≤ d * j, j + 1 ≤ d * i`.

### 8. Three-Heap Ruleset `(3)` (`main.tex:435`)

- **Compiled text**: Lists the sorted P-positions as `{(x, y, z) | z ≤ 1} ∪ {(1, 1, 2)} ∪ {(0, y, y) | y ≥ 0}`.
- **Note**: Omits `(2, 2, 2)`. Every legal move from `(2, 2, 2)` removes `2` tokens from one heap and returns `1` token across the other two (`1 ≤ j + k < 2`), yielding a permutation of `(0, 2, 3)`, which moves to `(1, 1, 2)` or `(0, 2, 2)` (both in `P`); thus `(2, 2, 2)` is itself a P-position.
- **Lean 4 counterexample and formalization**: `threeHeapRuleset3_isPPosition_two_two_two` and `Papers.arxiv_2310_06610.not_thm_ruleset3_literal` prove `(2, 2, 2)` is a P-position absent from `ruleset3PSetPaperSorted`, and `Papers.arxiv_2310_06610.thm_ruleset3_repaired` proves `ruleset3PSetPaperSorted ∪ {(2, 2, 2)}` is the exact sorted P-position set.

### 9. Three-Heap Ruleset `(5)` (`main.tex:439`)

- **Compiled text**: Lists the sorted P-positions as `{(x, y, z) | z ≤ 1} ∪ {(0, 0, z) | z ≥ 0} ∪ {(1, y, y) | y ≥ 1} ∪ {(1, 1, 2)} ∪ {(x, x, 2x - 1) | x ≥ 1}`.
- **Note**: Omits all equal triples `(a, a, a)` with `a ≥ 2`. From `(a, a, a)` (`a ≥ 2`), every move gives `(a - i, a, a + j)` (`2 ≤ i ≤ a, 1 ≤ j < i`), which always has a reply in P: to `(0, 0, a + j + 1)` if `a - i = 0`, and to `(a, a, 1)` (sorted `(1, a, a)`) via `i' = a + j - 1, j' = i` if `a - i ≥ 1`.
- **Lean 4 counterexample and formalization**: `threeHeapRuleset5_isPPosition_triple` proves `(a, a, a)` is a P-position for every `a ≥ 2`, `Papers.arxiv_2310_06610.not_thm_ruleset5_literal` provides a counterexample to the literal formula at `(2, 2, 2)`, and `Papers.arxiv_2310_06610.thm_ruleset5_repaired` proves `ruleset5PSetPaperSorted ∪ {(a, a, a) | 2 ≤ a}` is the exact sorted P-position set.

### 10. Three-Heap Ruleset `(6)` (`main.tex:441`)

- **Compiled text**: Lists the sorted P-positions as `{(x, y, z) | z ≤ 2} ∪ {(2, 2, 3)} ∪ {(0, 0, z) | z ≥ 0} ∪ {(1, y, y) | y ≥ 1}`.
- **Discrepancy (universal impossibility)**: No well-founded game digraph `G` on `ℕ × ℕ × ℕ` agreeing with ruleset `(6)` on triples of three positive heaps (`threePositiveHeapRuleset6Adj`) can have `sort3 t ∈ ruleset6PSetPaperSorted` as its P-positions (`Papers.arxiv_2310_06610.not_thm_ruleset6_forall_wellFounded`). Indeed, from `(1, 2, 3)`, the sole legal move takes `3` tokens from the third heap and returns `(1, 1)` to the first two, reaching `(2, 3, 0)`; hence `(1, 2, 3)` is a P-position iff `(2, 3, 0)` is an N-position, yet neither `(1, 2, 3)` nor `sort3 (2, 3, 0) = (0, 2, 3)` belongs to `ruleset6PSetPaperSorted`.
- **Lean continuations**:
  - `threeHeapRuleset6Sink` (no moves once any heap reaches `0`): P-positions are `{t | (sort3 t).1 = 0 ∨ (sort3 t).2.2 ≤ 2}` (`thm_ruleset6Sink`).
  - `threeHeapRuleset6Removal` (remaining two positive heaps play two-heap removal Triangular Nim): both `(1, 2, 3)` (`threeHeapRuleset6Removal_isPPosition_one_two_three`) and `(1, 3, 4)` (`threeHeapRuleset6Removal_isPPosition_one_three_four`) are P-positions outside `ruleset6PSetPaperSorted`.

### 11. Transfinite Wythoff Definition & Transfinite Yama/Triangular Theorem (`main.tex:450,464-465`)

- **Diagonal condition in Transfinite Wythoff Nim (`main.tex:450`)**: The diagonal move `(α, β) → (α', β')` specifies only `α + β' = β + α'` (using natural sum) without requiring `α' # β' < α # β` (contrast `main.tex:462`), which creates a self-loop `(0, 0) → (0, 0)` and breaks well-foundedness (`transfiniteWythoffLiteralAdj`, `Papers.arxiv_2310_06610.not_wellFounded_transfiniteWythoffLiteral`). Adding `Ordinal.nadd α' β' < Ordinal.nadd α β` (equivalently `α' < α ∧ β' < β`, `transfiniteWythoff_diag_iff`) restores well-founded termination (`transfiniteWythoff_wellFounded_flip`, `thm_transfiniteWythoff`).
- **Transfinite Yama Nim and Triangular Nim (`main.tex:465`)**: States that `(α, β)` is a P-position iff `α + 1 = β` or `β + 1 = α`, omitting `α = β`. Every diagonal pair `(α, α)` — both the terminal sink `(0, 0)` and non-sink limit pairs such as `(ω, ω)` — has no move preserving `|α - β| ≤ 1` in the natural-sum difference sense (`transfiniteDiffLeOne`) and is therefore a P-position.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2310_06610.not_thm_transfiniteYama_literal`, `Papers.arxiv_2310_06610.not_thm_transfiniteTriangular_literal`, `exists_counterexamples_transfiniteYama_literal`, and `exists_counterexamples_transfiniteTriangular_literal` formalize both the `(0, 0)` sink witness and the `(ω, ω)` non-sink witness; restoring `α = β` (`transfiniteDiffLeOne`) yields `thm_transfiniteYama_repaired` and `thm_transfiniteTriangular_repaired`.

### Minor Proof & Display Notes

The source also contains minor typographical slips that do not affect the intended proofs once read in context and are handled directly in the Lean formalization:
- `main.tex:118` (`S ∈ X` for `S ⊆ X`), `129` (`m' ∈ m` for `m' ∈ f(m)`), `158` (*"disjoint sum"* for disjunctive sum).
- `main.tex:241-242` (`S_3` example drops `(3, 1), (4, 0)` and repeats `V_2`), `245` (`(x + i y - j)` missing comma).
- `main.tex:307` (`(0, y - 1 - c)` can be negative when `y ≤ c`; `(0, 0)` or `(0, 1)` handles `x = 1, y ≤ 2 + c`), `324` (`a_{[c], k+1)}` stray parenthesis), `342` (`y ≤ a_k - (x - a_k)` for `y ≤ a_{k+1} - (x - a_k)`).
- `main.tex:364,370,379,383,398` (Section 5 arithmetic sign/index slips: `di - 2 ≤ j` reversed, `d = 2, x = 1` sign, `ℓ = 1` vs `ℓ = 0` at `(2, 3)`, `di - 2 - j` formula vs `j`, and `c^{k-1}/c^k` for `d^{k-1}/d^k`).
- `main.tex:464` (`\omega^{a_s}` typo for `\omega^{b_s}` in the Cantor normal form expansion of `β`).

## Source & Attribution

- **Title**: *On variations of Yama Nim and Triangular Nim*
- **Author(s)**: Shun-ichi Kimura, Takahiro Yamashita
- **Copyright**: Copyright © 2023 Shun-ichi Kimura, Takahiro Yamashita (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.06610 (`arXiv:2310.06610v1`, 2023-10-10); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Canonical Infrastructure

- **Canonical carriers**: Games are modeled as `Digraph V` with `WellFounded (flip G.Adj)` and `G.IsOutLocallyFinite` from `PaperLib.Combinatorics.ImpartialGame.{Remoteness,Grundy,Misere,Wythoff,Yamasaki}`, `(c + 3)`-gonal numbers use `Nat.polygonalNumber` from `PaperLib.NumberTheory.PolygonalNumber.Defs`, and transfinite games use universe-polymorphic `Ordinal.{u}` with Cantor normal form and Hessenberg natural sums from `PaperLib.SetTheory.Ordinal.{CantorNormalForm,Hessenberg}`.

## Module Map

- [Papers/arxiv_2310_06610/](Papers/arxiv_2310_06610/) — root export importing all paper modules.
- [Preliminaries.lean](Papers/arxiv_2310_06610/Preliminaries.lean) — Section 1 (`Preliminary`): `prop_grundy`, `remark_misere1`, `not_remark_misere2_literal`, `remark_misere2_repaired`, `prop_misereP`, and `exists_fin_five_literalUniversal_not_universal`.
- [YamaNim.lean](Papers/arxiv_2310_06610/YamaNim.lean) — Section 2 (Yama Nim): `yamaNim`, `yamaGrundy`, `thm_yama1`, `not_cor_yama2_literal`, `cor_yama2_step_repaired`, `cor_yama2_universallyMisereAdmissible`, `cor_yama2_miserePPosition`.
- [TriangularNim.lean](Papers/arxiv_2310_06610/TriangularNim.lean) — Section 2 (Triangular Nim): `triangularNim`, `triGrundy1`, `triGrundy2`, `thm_tri1`, `thm_tri2`, `tri_grundy_table_16`, `triangularNim_isFinalPhase_iff`, `cor_tri_miserePPosition`, `cor_tri_universallyMisereAdmissible`, `not_cor_tri_not_universallyAdmissible`.
- [AbVariations.lean](Papers/arxiv_2310_06610/AbVariations.lean) — Section 3: `abYamaNim`, `abTriangularNim`, `abTriangularNimLiteral`, `abRectangle`, `thm_abyama_abTriangular`, `thm_abyama_abYama`, `exists_counterexample_abTriangularNimLiteral`, `exists_counterexample_abYamaNim_of_neg`.
- [WythoffTwist.lean](Papers/arxiv_2310_06610/WythoffTwist.lean) — Section 4: `yamaWythoff`, `prop_yamaWythoff_isPPosition`, `cor_yamaWythoff_universallyMisereAdmissible`, `not_remark_yamaWythoff_normalP`, `remark_yamaWythoff_miserePPosition_iff`, `triangularWythoff`, `thm_triangularWythoff`, `triGrundyEval_eq_grundy`, `remark_triangularWythoff_concrete`.
- [GeometricTwist.lean](Papers/arxiv_2310_06610/GeometricTwist.lean) — Section 5: `triangularGeometric`, `triangularSubGeometric`, `thm_triangularGeometric`, `thm_triangularSubGeometric`, `isPPosition_triangularSubGeometric_two_mersenne`, `triangularGeometricLiteral_one_one_disproof`, `triangularSubGeometricLiteral_one_three_disproof`.
- [ThreeHeaps.lean](Papers/arxiv_2310_06610/ThreeHeaps.lean) — Section 6 (rulesets `(1)–(4)`): `sort3`, `symSet`, `thm_ruleset1`, `thm_ruleset2`, `not_thm_ruleset3_literal`, `thm_ruleset3_repaired`, `thm_ruleset4`.
- [ThreeHeapsRemoval.lean](Papers/arxiv_2310_06610/ThreeHeapsRemoval.lean) — Section 6 (rulesets `(5)–(6)`): `not_thm_ruleset5_literal`, `thm_ruleset5_repaired`, `not_thm_ruleset6_forall_wellFounded`, `thm_ruleset6Sink`, `threeHeapRuleset6Removal_isPPosition_one_two_three`, `threeHeapRuleset6Removal_isPPosition_one_three_four`.
- [TransfiniteNim.lean](Papers/arxiv_2310_06610/TransfiniteNim.lean) — Section 7 (`Ordinal.{u}`): `not_wellFounded_transfiniteWythoffLiteral`, `thm_transfiniteWythoff`, `not_thm_transfiniteYama_literal`, `not_thm_transfiniteTriangular_literal`, `thm_transfiniteYama_repaired`, `thm_transfiniteTriangular_repaired`.
- Reusable upstream library module added for Section 1/2/4: `PaperLib.Combinatorics.ImpartialGame.Yamasaki`.
