# Fuss–Catalan Triangles (`arXiv:2310.07317v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Francesca Aicardi, *"Fuss-Catalan Triangles"* (`arXiv:2310.07317v2`,
2023/2024).

## Formalization Notes

All references below are to the compiled LaTeX source
`fusscatalantrianglesK.tex` (`arXiv:2310.07317v2`).

### 1. Section 2: Definition (`E2`) at $p = 1$, Identity (`E4`) at $m = 0$, and $p = 5$ Table

- **Location**: `fusscatalantrianglesK.tex`, lines 163, 177–181, and 219.
- **Note**:
  1. Equation (`E2`) writes the summand weight as $\binom{k - j + p - 2}{p - 2}$, which has
     negative lower index $p - 2 = -1$ at $p = 1$. Under the convention $\binom{m}{-1} = 0$,
     (`E2`) would yield $T^1(n, 0) = 0$ for $n > 0$ (and under truncated natural-number
     subtraction it yields $1 \ne 0$ at $n = 2, k = 1$), conflicting with (`E3`) and the
     Section 2 remark stating $T^1(n, 0) = 1$ for $n > 0$ and $T^1(n, k) = 0$ for $k > 0$.
  2. The proof of Proposition `the2` displays binomial identity (`E4`),
     $$\binom{m+h}{h} = \sum_{r=1}^{h+1} (-1)^{r-1} \binom{h+1}{r} \binom{m+h-r}{h},$$
     without restricting $m \ge 1$ and applies it with $h = p - 2$ and $m = k - j$ across
     $0 \le j \le k$. At $m = 0$ (corresponding to $j = k$), the left-hand side is
     $\binom{h}{h} = 1$ for $h \ge 0$, while on the right-hand side the summands $1 \le r \le h$
     have $0 \le h - r < h$ (hence vanish) and the final summand $r = h + 1$ has upper index
     $h - r = -1 < 0$. Under the nonnegative-upper-index convention $\binom{n}{h} = 0$ for $n < 0$,
     the right-hand sum equals $0 \ne 1$ for every $h \ge 0$ (and at $p = 1$, $h = -1$ is also
     negative). Under the polynomial binomial convention $\binom{-1}{h} = (-1)^h$, (`E4`)
     holds at $m = 0$, yet applying (`E4`) directly still does not explain why the $j = k$ term
     $T^p(n - 1, k)$ separates outside $\sum_{r=1}^{h+1} (-1)^{r-1}\binom{h+1}{r} T^p(n, k - r)$
     (whose (`E2`) expansions only sum over $0 \le j \le k - r < k$).
  3. In the $p = 5$ table (line 219), row $n = 10$ stops at column $k = 9$, omitting the trailing
     diagonal zero $T^5(10, 10) = 0$ printed in rows $1 \le n \le 9$.
- **Lean formalization & counterexamples**:
  - `fussCatalanTriangle` in `Papers/arxiv_2310_07317/Triangle.lean` uses
    `Nat.multichoose (p - 1) (k - j)`, which equals $\binom{k - j + p - 2}{p - 2}$ for all
    $p \ge 2$ (`fussCatalanTriangle_succ_eq_sum_choose`) and $\delta_{k, j}$ at $p = 1$, matching
    (`E3`) (`fussCatalanTriangle_succ_eq_add_sub`) and the $p = 1$ remark
    (`fussCatalanTriangle_one_zero`, `fussCatalanTriangle_one_of_pos`).
    `fussCatalanTriangle_one_choose_ne` exhibits both the $\binom{m}{-1} = 0$ conflict at
    $(n, k) = (1, 0)$ ($0 \ne 1$) and the truncated-subtraction conflict at $(n, k) = (2, 1)$
    ($1 \ne 0$).
  - `binom_finite_diff_eq` requires `1 ≤ m`, `binom_finite_diff_zero_ne` proves $1 \ne 0$ at
    $m = 0$ for every $h \in \mathbb{N}$ under $\binom{n}{h} = 0$ for $n < 0$, and
    `fussCatalanTriangle_succ_eq_add_sub` separates the $j = k$ term directly as $T^p(n, k)$
    before applying `binom_finite_diff_eq` to $0 \le j < k$.
  - `triangle_five_rows` in `Papers/arxiv_2310_07317/SignedSums.lean` verifies all rows
    $0 \le n \le 10$ including the diagonal zero `T^5(10, 10) = 0`.

### 2. Section 2: Domain Hypotheses in Remark `formul`

- **Location**: `fusscatalantrianglesK.tex`, lines 222–225.
- **Note**: Remark `formul` states
  $$T^p(n, k) = \frac{(p - 1)(n - k)}{(p - 1) n + k} \binom{(p - 1) n + k}{k}$$
  and identifies it with the number of simple lattice paths from $(0, 0)$ to $((p - 1) n - 1, k)$
  staying below $x = (p - 1) y$, without requiring $p \ge 2$ and $n \ge 1$. At $n = k = 0$ and at
  $p = 1, k = 0$, the denominator $(p - 1) n + k$ vanishes (while $T^p(n, 0) = 1$ by
  `fussCatalanTriangle_zero_right`), and the target lattice point
  $((p - 1) n - 1, k) = (-1, 0)$ lies to the left of $(0, 0)$, admitting zero East–North paths.
- **Lean formalization & counterexamples**: In `Papers/arxiv_2310_07317/TriangleFormula.lean`, the
  denominator-free multiplicative identity `mul_fussCatalanTriangle_eq` holds unconditionally for
  all $p \ge 1$ and $k \le n$, while `fussCatalanTriangle_eq_div`,
  `cast_fussCatalanTriangle_eq_rat`, and `card_isSlopeSubdiagonal_eq_fussCatalanTriangle` include
  `2 ≤ p` and `1 ≤ n`. `card_isSlopeSubdiagonal_formul_boundary_ne` and
  `rat_formul_boundary_nonunique` witness failure of both the lattice-path count (`0 ≠ 1`) and
  denominator invertibility / quotient uniqueness at $(p, n, k) = (2, 0, 0)$ and $(1, 1, 0)$.

### 3. Section 3.1: Equation (`incon`) and Figure 2 (`F2`) Extension Count

- **Location**: `fusscatalantrianglesK.tex`, lines 260–274 (`F^n_0 = 1` and Figure `F2`).
- **Note**:
  1. Immediately after stating that a diagram with $n > 0$ points and zero boxes does not exist
     (and right before writing $F'(n, n) = 0$), equation (`incon`) prints `F^0_0 = 1, F^n_0 = 1`.
     For every $n > 0$, the true value is $F^n_0 = 0$.
  2. The proof via Figure 2 (`F2`) states that a $j$-box diagram in $\mathcal{P}\mathcal{P}_{n-1}$
     extends to $j - k + 2$ distinct $k$-box diagrams in $\mathcal{P}\mathcal{P}_n$ by adding a
     solid arc and/or dotted ties from a subset of the $j$ outer boxes to the new vertex $n$.
     However, connecting two distinct outer boxes of $P_2$ to vertex $n$ merges their blocks in
     $P_2$, so restricting the resulting diagram back to $[n - 1]$ leaves those boxes merged rather
     than separate. Concretely, for $n = 4$, $j = 3$, and $k = 1$, the unique $3$-box diagram
     $D_0 = (\bot, \bot) \in \mathcal{P}\mathcal{P}_3$ has `boxCount D₀ = 3`, yet only `2`
     extensions to a $1$-box diagram in $\mathcal{P}\mathcal{P}_4$ (adding either the solid arc
     $(0, 3)$ or the dotted tie $(0, 3)$) rather than $j - k + 2 = 4$.
- **Lean formalization & counterexamples**:
  - `card_doublePlanarPartition_boxCount_zero_of_pos` in
    `Papers/arxiv_2310_07317/DoublePlanarPartitions.lean` proves $F^n_0 = 0$ for all $n > 0$.
  - `boxCount_bot_three` and `card_doublePlanarPartition_four_restrict_bot` prove that
    $D_0 = (\bot, \bot)$ has $3$ boxes and exact extension fiber cardinality `2` (disproving `4`)
    inside `DoublePlanarPartition 4`.
  - The Proposition itself (`card_doublePlanarPartition_boxCount_eq` and
    `card_doublePlanarPartition_boxCount_add_eq`) holds unconditionally and is proved in
    `Papers/arxiv_2310_07317/FirstBoxSplitting.lean` and
    `Papers/arxiv_2310_07317/DoublePlanarPartitions.lean` via first-box interval splitting
    (`firstBoxSplitEquiv`, `firstBoxSplitBoxEquiv`) and generating-function inversion
    (`oneBoxSeries_eq_X_mul_sq`).

### 4. Section 3.2: Starting Index of the Signed-Sum Sequences

- **Location**: `fusscatalantrianglesK.tex`, lines 282–325.
- **Note**: The heading introduces the sequences
  $\sum_{k=0}^n (-1)^{n+k+1} T^p(n, k)$ for `1 ≤ p ≤ 10, n ≥ 0`, but all ten printed 20-term
  lists begin with `1, ...`, which are the values for $1 \le n \le 20$ rather than $n \ge 0$.
  At $n = 0$, the sum evaluates to $(-1)^{0+0+1} T^p(0, 0) = -1$ for every $p$.
- **Lean formalization & counterexample**: In `Papers/arxiv_2310_07317/SignedSums.lean`,
  `signedSum_zero` proves `signedSum p 0 = -1` for every `p`, `signedSum_one` proves
  `signedSum p 1 = 1`, and `signedSum_seq_1` through `signedSum_seq_10` verify all 200 printed
  values for $1 \le p \le 10$ and $1 \le n \le 20$.

## Source & Attribution

- **Title**: *Fuss-Catalan Triangles*
- **Author(s)**: Francesca Aicardi
- **Copyright**: Copyright © 2023 Francesca Aicardi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07317 (`arXiv:2310.07317v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

This package formalizes all definitions, recurrences, propositions, remarks, numerical tables,
and diagram constructions in `fusscatalantrianglesK.tex`
(`arXiv:2310.07317v2`, latest version on arXiv as of staging) inside
`namespace Papers.arxiv_2310_07317`. Every theorem is proved under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and no additional axioms.

Four minor statement and proof discrepancies in the source preprint are documented and repaired
(with compiling Lean counterexamples) in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2310_07317/` — Top-level umbrella module exporting all paper modules.
- `Papers/arxiv_2310_07317/Triangle.lean` — Definition of `fussCatalanTriangle` $T^p(n, k)$
  via (`E0`) and (`E2`) (plus `p = 1` counterexample `fussCatalanTriangle_one_choose_ne`),
  finite-difference identity (`E4`) (`binom_finite_diff_eq`, plus `binom_finite_diff_zero_ne` at
  $m = 0$), Proposition `the2` recurrence (`E3`) (`fussCatalanTriangleRecZ`,
  `fussCatalanTriangleRecZ_eq`), the $p = 2$ Catalan triangle equivalence (`tr1`)–(`tr3`), and the
  $p = 1$ specialization.
- `Papers/arxiv_2310_07317/TriangleFormula.lean` — Power-series representation
  $T^p(n, k) = [X^k] G_p(X)^{(p-1)(n-k)}$, Proposition `P3` row-sum identity (`f3`),
  Remark `formul` explicit binomial formulas, slope-$1/(p-1)$ lattice-path enumeration, boundary
  counterexamples (`card_isSlopeSubdiagonal_formul_boundary_ne`,
  `rat_formul_boundary_nonunique`), and the `Nat.raneyCatalan` / `Nat.fussCatalan` identity.
- `Papers/arxiv_2310_07317/ArcDiagrams.lean` — Standard arc diagrams (`standardArcs`),
  edge–block count identity $m + b = n$, noncrossing arc characterization of
  `TauCeti.NoncrossingPartition`, double planar partitions `DoublePlanarPartition` with
  $|\mathcal{P}\mathcal{P}_n| = A^3_n$, diagrams of solid arcs and dotted ties (`diagramArcs`,
  `diagramTies`), exposed points, boxes (`diagBoxes`, `boxCount`), outer-block bijection, and the
  explicit 3-box witness for Figure 1 (`fig1Diagram`).
- `Papers/arxiv_2310_07317/FirstBoxSplitting.lean` — Monotone-embedding restriction
  (`restrictDoublePlanarByEmb`, `restrictDoublePlanar`) and first-box interval splitting
  equivalences (`firstBoxSplitEquiv`, `firstBoxSplitBoxEquiv`).
- `Papers/arxiv_2310_07317/DoublePlanarPartitions.lean` — Generating-function proof of the
  Section 3.1 Proposition (`card_doublePlanarPartition_boxCount_eq`,
  `card_doublePlanarPartition_boxCount_add_eq`), the $A^3_n$ sum corollary
  (`sum_card_doublePlanarPartition_boxCount`), and Lean counterexamples for (`incon`) and
  Figure 2 (`F2`) (`card_doublePlanarPartition_boxCount_zero_of_pos`, `boxCount_bot_three`,
  `card_doublePlanarPartition_four_restrict_bot`).
- `Papers/arxiv_2310_07317/SignedSums.lean` — Section 3.2 alternating row sums `signedSum p n`,
  evaluation at $n = 0$ and $p = 1$, general convolution recurrence with $A^p_n$, the $p = 2$
  Fine-number recurrence (`OEIS A000957`), linear-step row dynamic program, exact verification of
  all ten 20-term sequences (`1 ≤ p ≤ 10`, `1 ≤ n ≤ 20`), and verification of the Section 2
  $p = 5$ table (`triangle_five_rows`).

## Summary of Formalized Results

1. **Sections 1–2 (Triangles, Row Sums, and Lattice Paths)**:
   - `fussCatalanTriangle p n k` satisfies (`E0`)–(`E3`) and coincides at $p = 2$ with
     `Nat.catalanTriangle (n - 1) k` for $n > 0$ (`fussCatalanTriangle_two_eq_catalanTriangle`),
     with row sums equal to `catalan n` (`sum_fussCatalanTriangle_two_eq_catalan`).
   - Generating-function proof of Proposition `P3` (`sum_fussCatalanTriangle_eq_raneyCatalan`)
     and Remark `formul` (`mul_fussCatalanTriangle_eq`, `cast_fussCatalanTriangle_eq_rat`,
     `card_isSlopeSubdiagonal_eq_fussCatalanTriangle` using `Combinatorics.IsSlopeSubdiagonal`).
2. **Section 3.1 (Double Planar Partitions and Boxes)**:
   - Bijection between `DoublePlanarPartition n` and monotone maps `Fin 2 →o NoncrossingPartition`
     yields `Fintype.card (DoublePlanarPartition n) = Nat.raneyCatalan 3 n`
     (`card_doublePlanarPartition`).
   - Diagram components bordering the unbounded region (`BoxRel`, `diagBoxes`) coincide with
     interval hulls of outer blocks of $P_2$ (`diagBoxes_eq_image_outerBlocks`), proving
     $1 \le \text{boxCount}(D) \le n$ for $n > 0$ (`one_le_boxCount_and_le`).
   - First-box splitting (`firstBoxSplitBoxEquiv`) gives $B(X) = X F(X)^2$ and
     `card_doublePlanarPartition_boxCount_eq` ($|\{D \in \mathcal{P}\mathcal{P}_n:
     \text{boxCount}(D) = n - k\}| = T^3(n, k)$).
3. **Section 3.2 (Signed Sums)**:
   - General identity `signedSum_add_two_mul_conv_eq_raneyCatalan` and Fine-number recurrence
     `signedSum_two_add_two_mul_succ`, plus all ten 20-term tables (`signedSum_seq_1` ..
     `signedSum_seq_10`).
