# Full Characterization of Color Degree Sequences in Complete Graphs Without Tricolored Triangles (`arXiv:2304.14579`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) of Anton Trygub's paper characterizing all color degree sequences arising from Gallai
(rainbow-triangle-free) edge colorings of complete graphs $K_n$.

## Formalization Notes

The notes below record two boundary statement/proof discrepancies encountered when formalizing
Anton Trygub, *Full Characterization of Color Degree Sequences in Complete Graphs Without
Tricolored Triangles* (`arXiv:2304.14579v1`, compiled source `main.tex`).

### 1. First Bullet of the Vertex-Duplication Lemma at $n = 1$

- **Source location**: `main.tex`, Lemma 5.1,
  lines 393–401 (proof lines 403–411), `arXiv:2304.14579v1`.
- **Note**: Lemma 5.1 states that if $d_1, \dots, d_n$ is a valid color degree sequence for
  $K_n$, then for any vertex $v$ both $(d_1, \dots, d_v, d_v, \dots, d_n)$ and
  $(d_1, \dots, d_v + 1, d_v + 1, \dots, d_n)$ are valid color degree sequences for $K_{n+1}$.
  For $n = 1$, the sequence $(0)$ is a valid color degree sequence of $K_1$, and the second bullet
  correctly produces $(1, 1)$ for $K_2$. However, the first bullet produces $(0, 0)$, which is not
  a valid color degree sequence of $K_2$ because every vertex of $K_2$ has an incident edge and
  therefore color degree at least $1$. The proof step at line 408 chooses $c(v, v_1)$ among the
  colors of edges incident to $v$, which requires $v$ to have at least one incident edge (i.e.,
  $n \ge 2$, equivalently $d_v \ge 1$).
- **Counterexample**: Formalized as
  `Papers.arxiv_2304_14579.erratum_constructor_fin1_counterexample`, showing that `(0)` is a
  valid color degree sequence for `K₁` while `duplicateSeq ![0] 0 0 = ![0, 0]` is not valid for
  `K₂`.
- **Formalized statement**: Formalized as
  `Papers.arxiv_2304_14579.isValidColorDegreeSeq_duplicate_same` under the sharp condition
  `2 ≤ n` (while the second bullet `isValidColorDegreeSeq_duplicate_succ` holds for all `n ≥ 1`).

### 2. Even-$m$ Reduction Step in the Proof of Sufficiency when $t = 1$

- **Source location**: `main.tex`, proof of Theorem 1.4,
  lines 431–434, `arXiv:2304.14579v1`.
- **Note**: The statement of Theorem 1.4 (lines 228–235) holds unconditionally
  as stated. However, in the inductive proof for $n \ge 3$ with $t = d_n$ and $m$ occurrences of
  $t$, the proof asserts that whenever $m$ is even, the sequence
  $(d_1, \dots, d_{n-m}, t - 1, t, \dots, t)$ (with $m - 2$ copies of $t$) is valid for $n - 1$.
  When $t = 1$ and $m = n$ is even (for instance $n = 4$ and $d = (1, 1, 1, 1)$), all hypotheses of
  the theorem are satisfied, yet $t - 1 = 0$, so the proposed sequence for $K_3$ is $(0, 1, 1)$,
  which fails the positivity hypothesis $0 < d'_1$ and is not a valid color degree sequence of
  $K_3$.
- **Counterexample**: Formalized as
  `Papers.arxiv_2304_14579.erratum_mainB_even_m_t1_counterexample`, verifying that
  `d = ![1, 1, 1, 1]` satisfies every hypothesis of Theorem 1.4 for `n = 4`, whereas
  `![0, 1, 1]` is not a valid color degree sequence of `K₃`.
- **Formalization**: In the inductive step of
  `Papers.arxiv_2304_14579.isValidColorDegreeSeq_of_tail_sum_ge_one`, the case `t = 1` (in which
  `d i = 1` for all `i`) is handled directly by a monochromatic coloring of `Kₙ`; for `t ≥ 2`,
  `t - 1 ≥ 1` and the even-`m` reduction proceeds as in the paper.

## Source & Attribution

- **Title**: *Full Characterization of Color Degree Sequences in Complete Graphs Without Tricolored Triangles*
- **Author(s)**: Anton Trygub
- **Copyright**: Copyright © 2023 Anton Trygub (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.14579 (`arXiv:2304.14579v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All compiled theorems, lemmas, and corollaries in `main.tex`
(`arXiv:2304.14579v1`) are formalized and proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms:

- **Gallai's Partition Theorem (1967)** (Theorem 1.1): proved from scratch in
  `PaperLib.Combinatorics.EdgeColoring.GallaiColoring` (`SimpleGraph.TopEdgeLabeling.IsGallaiColoring.exists_isGallaiPartition`) on canonical `SimpleGraph.TopEdgeLabeling` carriers and bridged in `Papers.arxiv_2304_14579.Setup`.
- **Color Degrees**: stated on the canonical carrier `SimpleGraph.EdgeLabeling.colorDegree` from
  `PaperLib.Combinatorics.EdgeColoring.LocalEdgeColoring`; the tournament acyclicity step in
  Section 4 uses `Digraph.IsTournament` and `Digraph.IsTournament.toLinearOrder` from
  `PaperLib.Combinatorics.Digraph.Tournament`.
- **Main Results**:
  - Theorem 1.5 (`sum_inv_two_pow_colorDegree_ge_one`): $\sum_{v \in V} 2^{-d(v)} \ge 1$ for every
    Gallai coloring of $K_V$ ($V$ finite nonempty).
  - Theorem 1.2 (`exists_colorDegree_le_log2`): $\exists v \in V,\; d(v) \le \log_2 |V|$
    (Fujita–Li–Zhang 2018, Theorem 3).
  - Theorem 1.3 (`tail_sum_inv_two_pow_ge_one`): necessary tail-sum inequalities
    $\sum_{i=k}^{n} 2^{-(d(i) - d(k-1))} \ge 1$ for sorted color degree sequences.
  - Theorem 1.4 (`isValidColorDegreeSeq_of_tail_sum_ge_one`): sufficiency of the tail-sum
    inequalities for positive non-decreasing integer sequences.
  - Combined characterization (`isValidColorDegreeSeq_iff_tail_sum`): necessary and sufficient
    characterization for all $n \ge 2$.
- **Boundary Notes**: Two minor boundary discrepancies in Section 5 (the first bullet of
  Lemma 5.1 at $n = 1$, and the even-$m$ reduction step in the proof of Theorem 1.4 when
  $t = 1$ and $m = n$) are documented with compiling Lean counterexamples and adjusted formulations in
  `## Formalization Notes`.

## Module Structure

| Paper section / results | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 1 (Theorem 1.1) & Section 2 (Corollary 2.1, Lemma 2.2) | `Papers/arxiv_2304_14579/Setup.lean` | `gallai_partition_theorem`, `exists_disconnected_color_of_three_colors`, `color_eq_of_mem_connectedComponent`, `prevDegree`, `IsValidColorDegreeSeq` |
| Section 3 (Theorem 1.5) & Section 1.2 (Theorem 1.2) | `Papers/arxiv_2304_14579/MainInequality.lean` | `sum_inv_two_pow_colorDegree_ge_one`, `exists_two_pow_colorDegree_le_card`, `exists_colorDegree_le_log2` |
| Section 4 (Lemma 4.1, Theorem 1.3) | `Papers/arxiv_2304_14579/Necessity.lean` | `colorDegree_perm_of_exists_eq_card_sub_one`, `exists_ne_colorDegree_eq_card_sub_one`, `tail_sum_inv_two_pow_ge_one`, `tail_sum_inv_two_pow_nat_ge_one` |
| Section 5 (Lemma 5.1) | `Papers/arxiv_2304_14579/Constructor.lean` | `duplicateSeq`, `isValidColorDegreeSeq_duplicate_same`, `isValidColorDegreeSeq_duplicate_succ`, `isValidColorDegreeSeq_const_one`, `erratum_constructor_fin1_counterexample` |
| Section 5 (Theorem 1.4, characterization) | `Papers/arxiv_2304_14579/Sufficiency.lean` | `isValidColorDegreeSeq_of_tail_sum_ge_one`, `isValidColorDegreeSeq_iff_tail_sum`, `erratum_mainB_even_m_t1_counterexample`, `nonvacuity_fin_four_three_colors` |
| Umbrella export | `Papers/arxiv_2304_14579/` | Re-exports all five paper modules |
