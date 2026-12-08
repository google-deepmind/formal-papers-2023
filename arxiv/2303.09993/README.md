# Bounds for the Competition-Independence Game on Trees (`arXiv:2303.09993`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jan Petr and Julien Portier, *Bounds for the Competition-Independence game
on trees* (`arXiv:2303.09993`, *Discrete Mathematics* 2024,
DOI `https://doi.org/10.1016/j.disc.2023.113827`).

## Formalization Notes

All theorem, lemma, strategy, question, and conjecture statements in Jan Petr and Julien Portier,
*Bounds for the Competition-Independence game on trees* (`arXiv:2303.09993`, *Discrete Mathematics*
2024, DOI `https://doi.org/10.1016/j.disc.2023.113827`), hold as stated without modification. One
intermediate arithmetic bound inside the proof of Lemma 3.3 in Appendix A is
noted below.

### 1. Appendix A, Proof of Lemma 3.3, Item (XIII.) (`main.tex`, line 425)

- **Source text (`main.tex`, line 425, `arXiv:2303.09993`)**:
  In the case analysis for $(1 - \beta) k_i + v_i - \alpha e_i \le 2\beta$ with $\alpha = 3 / 8$
  and $\beta = 13 / 8$, item `(XIII.)` considers $l = 0$ and $p = 0$ ($v_i^D(w_i^D) = 1$ and
  $e_i^D(w_i^D) = 0$) and states that by Lemma 3.6(6), either
  $(1 - \beta) k_i + v_i - \alpha e_i \le 3 - \alpha = \frac{21}{8} \le 2\beta$ or
  $(1 - \beta) k_i + v_i - \alpha e_i \le -(1 - \beta) + 2 = \frac{21}{8} \le 2\beta$.
- **Note**:
  When $l = 0$ and $p = 0$, Diminisher's move $w_i^D$ is an isolated vertex in $F_i^S$, so
  $k_i^D(w_i^D) = -1$ rather than $0$. Consequently
  $m_i^D(w_i^D) = (1 - \beta) k_i^D(w_i^D) + v_i^D(w_i^D) - \alpha e_i^D(w_i^D) = -(1 - \beta) + 1 = \frac{13}{8} = \beta$,
  adding $-(1 - \beta) = \frac{5}{8}$ to both subcases of Lemma 3.6(6). The sharp upper bound in
  both subcases of `(XIII.)` is therefore $\frac{21}{8} + \frac{5}{8} = \frac{13}{4} = 2\beta$,
  rather than $\frac{21}{8}$.
- **Verified counterexamples on genuine carriers (`Papers/arxiv-2303.09993/LowerBound.lean`)**:
  - `Papers.arxiv_2303_09993.case_xiii_counterexample_pathGraph_four`: on the $4$-vertex path tree
    $T = P_4$ (`SimpleGraph.pathGraph 4`), every vertex has move score $\frac{5}{4}$, so Sweller's
    choice $w_1^S = 1$ satisfies `IsGreedySwellerMove`; Diminisher's unique reply $w_1^D = 3$ in
    $T - N_T[1]$ has $l = 0$ and $p = 0$, and the resulting round score is
    $(1 - \beta) k_1 + v_1 - \alpha e_1 = \frac{23}{8} > \frac{21}{8}$.
  - `Papers.arxiv_2303_09993.case_xiii_sharp_counterexample_forest`: on the $3$-vertex forest
    $F = P_2 \sqcup P_1$ (`Fin 3` with single edge $\{0, 1\}$), every vertex has move score
    $\frac{13}{8}$, so $w_1^S = 0$ satisfies `IsGreedySwellerMove`; Diminisher's unique reply
    $w_1^D = 2$ has $l = 0$ and $p = 0$, and $(1 - \beta) k_1 + v_1 - \alpha e_1 = \frac{13}{4} = 2\beta > \frac{21}{8}$,
    witnessing equality in the amended bound.
- **Resolution**:
  Replacing $\frac{21}{8}$ by $\frac{13}{4} = 2\beta$ in item `(XIII.)` preserves the target
  inequality $(1 - \beta) k_i + v_i - \alpha e_i \le 2\beta$ (`roundMoveScore_le_two_mul_swellerBeta_of_isGreedySwellerMove`),
  so Lemma 3.3, Theorem 3.1, and Theorem 1.3
  are proved in full generality as stated in the paper.

## Source & Attribution

- **Title**: *Bounds for the competition-independence game on trees*
- **Author(s)**: Jan Petr, Julien Portier
- **Copyright**: Copyright © 2023 Jan Petr, Julien Portier (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.09993 (`arXiv:2303.09993v1`); DOI: https://doi.org/10.1016/j.disc.2023.113827; *Discrete Mathematics* (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Open conjectures & questions**:
  - Conjecture 1.1 ($I_s(T) \ge \frac{3}{7} n$ for trees of order $n$) is
    explicitly **disproved** (`not_forall_isTree_compIndepSweller_ge_three_sevenths` and
    `exists_arbitrarily_large_isTree_compIndepSweller_lt_three_sevenths`), following Section 2.
  - Question 4.1 defines the infimum constant
    $c = \inf \{ I_s(T) / |V(T)| : T \text{ is a tree} \}$ (`optimalTreeSwellerConstant`) together
    with its forest counterpart (`optimalForestSwellerConstant`), proving
    $\frac{5}{13} \le c \le \frac{5}{12}$ (`optimalTreeSwellerConstant_mem_Icc`).
  - Conjecture 4.2 (Goddard and Henning's open conjecture that $I_d(T) \le \frac{3}{4} n$ for every
    tree $T$ of order $n \ge 2$) is represented as the canonical `Prop` definition
    `SimpleGraph.GoddardHenningCompIndepConjecture` in
    `PaperLib/Combinatorics/Domination/GoddardHenning.lean` and passed as an explicit hypothesis
    in `compIndep_bounds_of_isTree_of_goddardHenning`.
- **Source notes**: See `## Formalization Notes` for a minor arithmetic note in
  Appendix A, item `(XIII.)` (`main.tex` line 425), which leaves Lemma 3.3 and all main theorems
  unchanged.

## Module Structure

All paper-specific declarations reside inside `namespace Papers.arxiv_2303_09993` and are
re-exported by `Papers/arxiv_2303_09993/`:

| Module | Paper Coverage | Main Declarations |
|:--- |:--- |:--- |
| `PaperLib/Combinatorics/Domination/CompetitionIndependence.lean` | Competition-independence numbers $I_s(G)$ and $I_d(G)$ | `SimpleGraph.compIndepSweller`, `SimpleGraph.compIndepDiminisher`, `SimpleGraph.compIndepSwellerFrom`, `SimpleGraph.compIndepDiminisherFrom` |
| `PaperLib/Combinatorics/Domination/GoddardHenning.lean` | Goddard–Henning tree Diminisher-start conjecture & small/star trees | `SimpleGraph.GoddardHenningCompIndepConjecture`, `SimpleGraph.compIndepDiminisher_starGraph_le_three_quarters` |
| `Papers/arxiv-2303.09993/Defs.lean` | Section 3.1 quantities & Strategy 3.2 | `isolatedCount`, `removedVertices`, `removedEdges`, `isolatedIncrement`, `moveScore`, `IsGreedySwellerMove`, `greedySwellerMove`, `roundMoveScore` |
| `Papers/arxiv-2303.09993/UpperBound.lean` | Section 1 (Conjecture 1.1, Theorem 1.2), Section 2 & Figure 1 | `subdividedThreeStar`, `petrPortierTree`, `exists_isTree_compIndepSweller_le`, `exists_arbitrarily_large_isTree_compIndepSweller_le`, `not_forall_isTree_compIndepSweller_ge_three_sevenths` |
| `Papers/arxiv-2303.09993/LocalMoves.lean` | Section 3.2 Lemmas 3.4–3.6 | `exists_sweller_move_key_lemma`, `exists_sweller_move_copy_move`, `exists_sweller_move_special_case_one`..`exists_sweller_move_special_case_six` |
| `Papers/arxiv-2303.09993/PlayTrace.lean` | Sections 3.1 & 3.3 play traces & telescoping equations (1)–(3) | `CompIndepPlay`, `CompIndepPlay.IsGreedySwellerPlay`, `sum_removedVertices_eq_nat_card`, `sum_removedEdges_eq_sub_connectedComponent`, `sum_isolatedIncrement_le_zero`, `exists_isGreedySwellerPlay_le_compIndepSweller` |
| `Papers/arxiv-2303.09993/LowerBound.lean` | Section 1 (Theorem 1.3), Section 3 (Theorem 3.1, Lemma 3.3), Section 4 & Appendix A (Figure 2) | `CompIndepPlay.roundScore_le_two_mul_swellerBeta`, `compIndepSweller_ge_of_isAcyclic`, `compIndepSweller_ge_of_isTree`, `optimalTreeSwellerConstant_mem_Icc`, `compIndep_bounds_of_isTree_of_goddardHenning` |
