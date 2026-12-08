# The Degree and Codegree Threshold for Generalized Triangle and Some Trees Covering (`arXiv:2307.01647`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the hypergraph covering degree and codegree threshold results in
`arXiv:2307.01647v1`, built on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers inside
`namespace Papers.arxiv_2307_01647`.

## Source & Attribution

- **Title**: *The degree and codegree threshold for generalized triangle and some trees covering*
- **Author(s)**: Ran Gu, Shuaichao Wang
- **Copyright**: Copyright © 2023 Ran Gu, Shuaichao Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.01647 (`arXiv:2307.01647v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every compiled definition, construction, observation, lemma, claim, theorem, corollary, and
  proposition in `document.tex` is formalized with zero `sorry`s.
- All proofs depend solely on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`),
  with zero external megatheorem axioms or conjecture axioms.
- Four literal statement discrepancies in the source preprint (Observation 3 / Theorem 2(i)
  at $n = 7$, Theorem 6 & Corollary 1 at $n = 7$, Theorem 12 without $\delta \ge 2$, and
  Observation 8 / Proposition 2(i) lower bound) are formally refuted via concrete
  counterexamples under standard Lean axioms and accompanied by sharp repaired theorems; see
  [Formalization Notes](#formalization-notes).
- The uncompiled duplicate TeX file under
  `The_degree_and_codegree_threshold_for_generalized_triangle_and_stars/`
  is excluded from compilation in the source archive and is not formalized.

## Module Structure

- [`Papers/arxiv_2307_01647/`](Papers/arxiv_2307_01647/): Top-level umbrella re-exporting all
  six submodules.
- [`Defs.lean`](Papers/arxiv_2307_01647/Defs.lean): Core covering predicates (`HasCoveringAt`, `HasCovering`), thresholds
  $c_1(n, F)$ (`coveringDegThreshold`) and $c_2(n, F)$ (`coveringCodegThreshold`), pattern
  $3$-graphs (`genTriangle`, `HasGenTrianglePos1`/`2`/`3`, `starHypergraph`,
  `HasStarCenterCoveringAt`, `linearPath` bridged to `loosePath 3 k`, `HasLinearPathPos2At`),
  `linkGraph`, `bookGraphMinus`, and extremal constructions `constG1`–`constG9` (plus
  `constG3Balanced`, `constG8Repaired`, and `fin7S3Counterexample`).
- [`GeneralizedTriangle.lean`](Papers/arxiv_2307_01647/GeneralizedTriangle.lean): Section 2 generalized triangle covering
  constructions, observations, exact codegree threshold $c_2(n, T)$, degree threshold $c_1(n, T)$,
  and position-specific $T^1, T^2, T^3$ covering theorems.
- [`Stars.lean`](Papers/arxiv_2307_01647/Stars.lean): Section 3.1 star covering constructions, $P_2$/$S_2$ thresholds,
  $3$-matching-free structure theorem (`bookGraph_or_bookGraphMinus_of_no_three_matching`),
  repaired $S_3$-covering (`n ≥ 8`), repaired cycle-length lemma (`2 ≤ δ(G)`), $S_3$-center
  covering, Erdős–Gallai matching theorem, and general $S_k$ degree/codegree bounds.
- [`Paths.lean`](Papers/arxiv_2307_01647/Paths.lean): Section 3.2 linear path covering constructions, $P_3$ exact codegree
  and degree bounds, position-2 $P_3$ covering, and general $P_k$ upper/degree bounds.
- [`Errata.lean`](Papers/arxiv_2307_01647/Errata.lean): Concrete counterexamples and standard-Lean-axiom refutations for
  Observation 3, Theorem 2(i), Theorem 6, Corollary 1, and Theorem 12.
- [`ErrataPaths.lean`](Papers/arxiv_2307_01647/ErrataPaths.lean): Concrete counterexamples, refutations, and sharp repairs
  for Observation 8 and Proposition 2(i), plus `standing_hypotheses_nonvacuous`.

## Source-to-Lean Result Index

All declarations live in `namespace Papers.arxiv_2307_01647`.

| Paper Item (`document.tex`) | Lean Declaration(s) | Module |
|---|---|---|
| Construction 1 & Observation 1 (`L383-389`) | `constG1`, `constG1_minCodegree`, `constG1_not_hasCoveringAt`, `one_le_coveringCodegThreshold_genTriangle` | `Defs`, `GeneralizedTriangle` |
| Construction 2 & Observation 2 (`L392-477`) | `constG2`, `constG2_minCodegree`, `constG2_not_hasCoveringAt_none`, `two_le_coveringCodegThreshold_genTriangle` | `Defs`, `GeneralizedTriangle` |
| Construction 3 & Observation 3 (`L480-516`) | `constG3`, `constG3Balanced`, `obs_nnn_literal_false`, `constG3_minDegree_ge_div_of_dvd`, `constG3Balanced_minDegree_ge` | `Defs`, `GeneralizedTriangle`, `Errata` |
| Theorem 1 (`L223-231`) | `coveringCodegThreshold_genTriangle_eq` | `GeneralizedTriangle` |
| Theorem 2(i) (`L237`) | `thm_ccc_i_lower_literal_false`, `repaired_coveringDegThreshold_genTriangle_bounds`, `coveringDegThreshold_genTriangle_le` | `GeneralizedTriangle`, `Errata` |
| Theorem 2(ii) (`L239`) | `hasGenTrianglePos1_or_pos2_of_minDegree_gt` | `GeneralizedTriangle` |
| Theorem 2(iii) (`L241`) | `hasGenTrianglePos1_and_pos2_of_minDegree_gt` | `GeneralizedTriangle` |
| Theorem 2(iv) (`L243`) | `hasGenTrianglePos1_pos2_pos3_of_minDegree_gt`, `exists_isBigO_genTriangle_pos1_pos2_pos3` | `GeneralizedTriangle` |
| Construction 4 & Observation 4 (`L618-646`) | `constG4`, `constG4_minDegree_eq_three`, `constG4_not_hasCoveringAt` | `Defs`, `Stars` |
| Construction 5 & Observation 5 (`L648-665`) | `constG5`, `constG5_minCodegree_eq_one`, `constG5_not_hasStarCenterCoveringAt` | `Defs`, `Stars` |
| Construction 6 & Observation 6 (`L667-686`) | `constG6`, `constG6_minCodegree_eq_two`, `constG6_not_hasStarCenterCoveringAt` | `Defs`, `Stars` |
| Theorem 3 (`L272-274`) | `coveringCodegThreshold_linearPathTwo_eq_zero`, `coveringCodegThreshold_starTwo_eq_zero` | `Stars` |
| Theorem 4 (`L275-277`) | `coveringDegThreshold_linearPathTwo_eq_three`, `coveringDegThreshold_starTwo_eq_three` | `Stars` |
| Theorem 5 (`L279-281`) | `hasStarCenterCoveringAt_two_of_minCodegree_ge_two` | `Stars` |
| Theorem 11 (`L716-747`) | `bookGraph_or_bookGraphMinus_of_no_three_matching` | `Stars` |
| Theorem 6 & Corollary 1 (`L304-310`) | `thm_s32_literal_false`, `cor_s32_literal_false`, `hasCovering_starThree_of_minCodegree_ge_two`, `coveringCodegThreshold_starThree_le_one` | `Stars`, `Errata` |
| Theorem 12 (`L760-762`) | `thm_girth_literal_false`, `cycle_length_ge_minDegree_add_one` | `Stars`, `Errata` |
| Claim 1 & Theorem 7 (`L312-314, L771-790`) | `longest_cycle_eq_four_of_minCodegree_ge_three`, `hasStarCenterCoveringAt_three_of_minCodegree_ge_three` | `Stars` |
| Theorem 13 (`L794-796`) | `erdosGallai_noMatching_card_edgeFinset_le` | `Stars` |
| Proposition 1 (`L318-325`) | `hasStarCenterCoveringAt_of_minCodegree_gt`, `coveringCodegThreshold_star_le`, `coveringDegThreshold_star_le` | `Stars` |
| Construction 7 & Observation 7 (`L823-845`) | `constG7`, `constG7_minCodegree_eq_one`, `constG7_minDegree_eq`, `constG7_not_hasCoveringAt_three` | `Defs`, `Paths` |
| Construction 8 & Observation 8 (`L846-865`) | `constG8`, `constG8Repaired`, `obs_lower_pk2_literal_false`, `constG8Repaired_minCodegree_ge`, `constG8Repaired_not_hasCovering` | `Defs`, `ErrataPaths` |
| Construction 9 & Observation 9 (`L866-879`) | `constG9`, `constG9_minDegree_eq`, `constG9_not_hasCovering` | `Defs`, `Paths` |
| Theorem 8 (`L356-358`) | `hasCovering_linearPathThree_of_two_le_minCodegree`, `coveringCodegThreshold_linearPathThree_eq_one` | `Paths` |
| Lemma 1 & Theorem 9 (`L359-361, L892-928`) | `hasStarCenterCoveringAt_two_of_minDegree_ge`, `hasCovering_linearPathThree_of_minDegree_ge`, `coveringDegThreshold_linearPathThree_bounds` | `Paths` |
| Theorem 10 (`L363-365`) | `hasLinearPathPos2At_of_minCodegree_ge_three` | `Paths` |
| Proposition 2(i) (`L371`) | `prop_pk2_i_lower_literal_false`, `coveringCodegThreshold_linearPath_le`, `repaired_coveringCodegThreshold_linearPath_bounds` | `Paths`, `ErrataPaths` |
| Proposition 2(ii) (`L372`) | `hasCovering_linearPath_of_minDegree_ge`, `coveringDegThreshold_linearPath_bounds` | `Paths` |
| Non-vacuity witness | `standing_hypotheses_nonvacuous` | `ErrataPaths` |

## Formalization Notes

This document records factual discrepancies between the literal compiled statements in
`document.tex` (`arXiv:2307.01647v1`, Ran Gu and Shuaichao Wang,
2023) and what holds mathematically under all standing assumptions of the paper. Each discrepancy
below is backed by a concrete counterexample, a formal refutation proved under standard Lean axioms,
and a sharp repaired statement.

### 1. Generalized-Triangle Degree Lower Bound (Observation 3, Theorem 2(i))

- **Source location**: `document.tex:237` (Theorem 2(i)), `document.tex:480-482`
  (Construction 3), and `document.tex:504-516` (Observation 3).
- **Discrepancy**:
  - Construction 3 sets $|A_1| = |A_2| = \lceil n / 3 \rceil$ and
    $|B| = n - 1 - 2\lceil n / 3 \rceil$, and Observation 3 asserts
    $\delta_1(G_3) \ge n^2 / 9$ for all $n \ge 5$. When $n = 7$, $\lceil 7 / 3 \rceil = 3$, so
    $|B| = 0$ and every vertex in $A_1 \cup A_2$ has degree $3 < 49 / 9$.
  - Moreover, the literal lower bound $n^2 / 9 \le c_1(n, T)$ in Theorem 2(i) fails at
    $n = 7$: every $7$-vertex $3$-graph with $\delta_1(H) \ge 6$ admits a $T$-covering, so
    $c_1(7, T) \le 5 < 49 / 9$.
- **Formal refutation** (`Papers/arxiv_2307_01647/Errata.lean`):
  - `Papers.arxiv_2307_01647.constG3_seven_minDegree` ($\delta_1(G_3(7)) = 3$) and
    `Papers.arxiv_2307_01647.obs_nnn_literal_false`.
  - `Papers.arxiv_2307_01647.coveringDegThreshold_seven_genTriangle_le_five`
    ($c_1(7, T) \le 5$) and `Papers.arxiv_2307_01647.thm_ccc_i_lower_literal_false`.
- **Sharp repair** (`Papers/arxiv_2307_01647/GeneralizedTriangle.lean`):
  - Using the balanced partition `constG3Balanced n` ($|A_1| = \lfloor n / 3 \rfloor$,
    $|A_2| = \lfloor (n + 1) / 3 \rfloor$), we prove
    $\lfloor n / 3 \rfloor^2 \le c_1(n, T)$ and $n - 2 \le c_1(n, T)$ for all $n \ge 5$, together
    with the literal bound $n^2 / 9 \le c_1(n, T)$ whenever $3 \mid n$, and the full upper bound
    $c_1(n, T) \le \frac{n^2}{6} + \frac{5}{6} n - 3$ for all $n \ge 5$:
    `Papers.arxiv_2307_01647.repaired_coveringDegThreshold_genTriangle_bounds` and
    `Papers.arxiv_2307_01647.sq_div_nine_le_coveringDegThreshold_genTriangle_of_dvd`.

### 2. `3`-Star Covering at `n = 7` (Theorem 6 and Corollary 1)

- **Source location**: `document.tex:304-310` (Theorem 6 and Corollary 1) and
  `document.tex:749-755` (proof of Theorem 6).
- **Discrepancy**:
  - Theorem 6 claims that every $n$-vertex $3$-graph with $n \ge 7$ and
    $\delta_2(H) \ge 2$ has an $S_3$-covering, and Corollary 1 concludes $c_2(n, S_3) \le 1$ for
    $n \ge 7$. However, the proof applies Theorem 11 (which requires $|V(G)| \ge 7$) to
    the link graph $G_u$ on $n - 1$ vertices, requiring $n \ge 8$.
  - At $n = 7$, there is a concrete $7$-vertex $3$-graph `fin7S3Counterexample` with
    $\delta_2(H) = 2$ that contains no copy of $S_3$ at all, hence $c_2(7, S_3) \ge 2$.
- **Formal refutation** (`Papers/arxiv_2307_01647/Errata.lean`):
  - `Papers.arxiv_2307_01647.fin7S3Counterexample_minCodegree`,
    `Papers.arxiv_2307_01647.fin7S3Counterexample_not_embeds`,
    `Papers.arxiv_2307_01647.fin7S3Counterexample_not_hasCovering`,
    `Papers.arxiv_2307_01647.thm_s32_literal_false`, and
    `Papers.arxiv_2307_01647.cor_s32_literal_false`.
- **Sharp repair** (`Papers/arxiv_2307_01647/Stars.lean`):
  - Both results hold for all $n \ge 8$:
    `Papers.arxiv_2307_01647.hasCovering_starThree_of_minCodegree_ge_two` and
    `Papers.arxiv_2307_01647.coveringCodegThreshold_starThree_le_one`.

### 3. Missing Minimum-Degree Hypothesis in Cycle-Length Lemma (Theorem 12)

- **Source location**: `document.tex:760-762` (Theorem 12).
- **Discrepancy**:
  - The literal statement asserts that every simple graph $G$ with minimum degree $\delta$ contains
    a cycle of length at least $\delta + 1$, omitting the condition $\delta \ge 2$. The complete
    graph $K_2$ has $\delta(K_2) = 1$ and is acyclic.
- **Formal refutation** (`Papers/arxiv_2307_01647/Errata.lean`):
  - `Papers.arxiv_2307_01647.thm_girth_literal_false`.
- **Sharp repair** (`Papers/arxiv_2307_01647/Stars.lean`):
  - Adding the standard hypothesis $2 \le \delta(G)$ yields
    `Papers.arxiv_2307_01647.cycle_length_ge_minDegree_add_one`, which suffices for the proof of
    Theorem 7 (where $\delta(H_u) \ge 3$).

### 4. Linear `k`-Path Codegree Lower Bound (Observation 8, Proposition 2(i))

- **Source location**: `document.tex:371` (Proposition 2(i)), `document.tex:846-848`
  (Construction 8), and `document.tex:849-865` (Observation 8).
- **Discrepancy**:
  - Construction 8 defines $G_8$ as the complete bipartite $3$-graph on $(A, B)$ with
    $|A| = k - 2$ and $|B| = n - (k - 2)$ (every triple meeting both $A$ and $B$). For
    $v_1, v_2 \in B$, every vertex of $A$ is a co-neighbor, so $d_{G_8}(\{v_1, v_2\}) = k - 2$
    (not $k - 3$), giving $\delta_2(G_8) = k - 2$.
  - Furthermore, because $P_k$ has vertex cover number $\lceil k / 2 \rceil \le k - 2$ for
    $k \ge 4$, $G_8$ actually admits a $P_k$-covering for every $k \ge 4$ and $n \ge 2k + 1$.
  - The stated lower bound $k - 3 \le c_2(n, P_k)$ in Proposition 2(i) is itself false:
    at $k = 10$ and $n = 200{,}000$, every $3$-graph with $\delta_2(H) \ge 7$ has a
    $P_{10}$-covering, yielding $c_2(200{,}000, P_{10}) \le 6 < 7 = k - 3$.
- **Formal refutation** (`Papers/arxiv_2307_01647/ErrataPaths.lean`):
  - `Papers.arxiv_2307_01647.constG8_minCodegree_eq`,
    `Papers.arxiv_2307_01647.constG8_hasCovering_linearPath`, and
    `Papers.arxiv_2307_01647.obs_lower_pk2_literal_false`.
  - `Papers.arxiv_2307_01647.coveringCodegThreshold_200000_linearPath_10_le_6` and
    `Papers.arxiv_2307_01647.prop_pk2_i_lower_literal_false`.
- **Sharp repair** (`Papers/arxiv_2307_01647/ErrataPaths.lean` and
  `Papers/arxiv_2307_01647/Paths.lean`):
  - Replacing $|A| = k - 2$ by $|A| = \lfloor (k - 1) / 2 \rfloor$ (`constG8Repaired n k`) yields
    $\delta_2(G_8') = \lfloor (k - 1) / 2 \rfloor$ and no $P_k$-covering
    (`Papers.arxiv_2307_01647.constG8Repaired_minCodegree_ge`,
    `Papers.arxiv_2307_01647.constG8Repaired_not_hasCovering`), giving the repaired two-sided
    bound $\lfloor (k - 1) / 2 \rfloor \le c_2(n, P_k) \le 2k - 2$ for all $k \ge 4$ and
    $n \ge 2k + 1$ (`Papers.arxiv_2307_01647.repaired_coveringCodegThreshold_linearPath_bounds`).

### Standing-Hypothesis Non-Vacuity

`Papers.arxiv_2307_01647.standing_hypotheses_nonvacuous` (in
`Papers/arxiv_2307_01647/ErrataPaths.lean`) certifies that the standing degree, codegree,
matching-free, and covering hypotheses of the paper hold jointly on concrete finite graphs and
$3$-graphs (`constG3Balanced 6`, `constG2 4`, `SimpleGraph.bookGraph 5`, and `complete 3 (Fin 8)`).
