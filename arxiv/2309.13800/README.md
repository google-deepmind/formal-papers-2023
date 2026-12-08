# Enumerating All Maximal Clique-Partitions of an Undirected Graph (`arXiv:2309.13800`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All items below refer to the compiled LaTeX source `FROM_Marin.tex` of Marin, Kutsia, Pau, and Rukhaia, *Enumerating All Maximal Clique-Partitions of an Undirected Graph* (`arXiv:2309.13800`, EPTCS 389, 2023).

### 1. Duplicate-Component Configurations in Lemma 3 and Corollary 2

- **Source location**: `FROM_Marin.tex`, Section 2, Lemma 3 (`\label{gambit}`, lines 231–234) and Section 3, Corollary 2 (lines 278–280).
- **Note**: Because configurations are defined as tuples $[C_1, \ldots, C_m]$ whose clique-cover representation is the *set* $\repr(\cvr) = \{C_i \mid 1 \le i \le m,\; C_i \neq \emptyset\}$ (line 134), two distinct clique indices $i \neq j$ can hold the same nonempty clique $C_i = C_j$. In that case $\repr(\cvr)$ can be a maximal clique-partition (so $\cvr \in \Pi_{\mathit{mcp}}(G)$ literally), even though no leaf of $\tT^S(G)$ assigns a shared vertex to more than one index. Thus the literal inclusions $\Pi_{\mathit{mcp}}(G) \subseteq \leaf(\tT^S(G))$ (Lemma 3) and $\leaf(\tT^S_{!(T_1)}(G)) = \Pi_{\mathit{mcp}}(G)$ (Corollary 2) do not hold without requiring component disjointness across distinct indices.
- **Machine-checked counterexample**: `lemma3_literal_counterexample` (`Prelims.lean`) and `corollary2_literal_counterexample` (`Pruning.lean`) on the 5-vertex path graph $P_5$ (`0-1-2-3-4`) with maximal cliques `[{0,1}, {1,2}, {2,3}, {3,4}]`, `S = [1, 2, 3]`, and `cfg = [{0,1}, {2}, {2}, {3,4}]`, proving `inPiMCP G clq cfg` while `¬ IsLeafSearchTree clq S cfg` and `¬ IsLeafT1Tree clq S cfg`.
- **Amended statements**: `lemma3_inPiMCP_subset_leafSearchTree` (`Prelims.lean`) and `corollary2_leafT1Tree_eq_inPiMCP` (`Pruning.lean`) add `IsPairwiseDisjointCfg cfg` (pairwise disjointness across `i ≠ j : Fin m`). Corollary 1 (`corollary1_exists_leaf_repr_of_isMaximalCliquePartition`) and Corollary 3 (`corollary3_existsUnique_leafT12Tree`, via `inPiMCPBang.isPairwiseDisjointCfg`) remain true without extra assumptions.

### 2. Printed Representations of $\cvr_1$ and $\cvr_5$ in Examples 2 and 3

- **Source location**: `FROM_Marin.tex`, Section 3, Example 2 (`\label{ex:dumbo}`, line 301) and Section 4, Example 3 (line 463).
- **Note**: For the 7-vertex graph of Example 2 with $\oC_1=\{1,2,3\}$, $\oC_2=\{2,3,4\}$, $\oC_3=\{4,5,6\}$, $\oC_4=\{5,6,7\}$, lines 299 and 364 define $\cvr_1 = [\oC_1, \{4\}, \emptyset, \oC_4]$ and $\cvr_5 = [\oC_1, \emptyset, \{4\}, \oC_4]$, and Section 4 (line 372) states $\repr(\cvr_1) = \repr(\cvr_5) = \{\{1,2,3\}, \{4\}, \{5,6,7\}\}$. However, line 301 prints $\repr(\cvr_1) = \repr(\cvr_5) = \{\{1,2,3\}, \{4,5,6\}, \{7\}\}$ (matching $\repr(\cvr_2)$), and line 463 again prints $\repr(\cvr_5) = \{\{1,2,3\}, \{4,5,6\}, \{7\}\}$ (duplicating line 462's $\repr(\cvr_2)$) while omitting $\{\{1,2,3\}, \{4\}, \{5,6,7\}\}$ from the listed representations.
- **Machine-checked witness**: `dumbo_cfg1_repr_eq_cfg5_repr` (`Examples.lean`, in 0-indexed coordinates `0..6` for vertices `1..7`) proves that `cfg₁` and `cfg₅` are distinct leaves of `\mathbb{T}^S_{!(T1)}(dumboGraph)` satisfying `cfgRepr cfg₁ = cfgRepr cfg₅ = {{0, 1, 2}, {3}, {4, 5, 6}}` and `cfgRepr cfg₁ ≠ {{0, 1, 2}, {3, 4, 5}, {6}}`.

### 3. Section 6 Pseudocode (`findNextClique` and Array Overwriting)

- **Source location**: `FROM_Marin.tex`, Section 6 (`\label{sect:algo}`, `findNextClique()`, lines 571–596).
- **Discrepancies**:
  1. **Empty shared-vertex list ($s = 0$)**: Line 572 branches on `if s > 0`; when $s = 0$ (no vertex lies in more than one maximal clique), control falls through to `cfg[1] := null` (line 596), so `initSearch()` terminates immediately with `hasNext() == false` and misses the unique maximal clique-partition $\{\oC_1, \ldots, \oC_m\}$.
  2. **In-place mutation of `cfg[ℓ]`**: Inside the `while` loop at depth $\ell$, line 582 overwrites `cfg[ℓ]` in place when testing the first candidate $i \in V_\ell$ (removing $v_\ell$ from all cliques $\cliques(v_\ell) - \{i\}$ of `cfg[ℓ]`). When that branch is later pruned or backtracks to $\ell$ for a second candidate $i' > i$, $v_\ell$ has already been deleted from component $i'$ of `cfg[ℓ]`, causing subsequent iterations to drop $v_\ell$ from every component of the configuration.
- **Machine-checked counterexamples**: `PaperSearchState`, `paperInitSearch`, and `paperRunSearch` (`Algorithm.lean`) transcribe lines 554–610 of `FROM_Marin.tex`, and prove:
  - `paper_s_zero_counterexample`: on the complete graph $K_3$ ($S = []$), `paperInitSearch` sets `hasNull = true` and `paperRunSearch` returns `[]`, whereas `enumerateMCP` returns `[{Finset.univ}]`.
  - `paper_inplace_mutation_counterexample`: on the 3-vertex path $P_3$ (`0-1-2`, $S = [1]$), `paperRunSearch` emits the non-cover `{{0}, {2}}` and omits the valid maximal clique-partition `{{0}, {1, 2}}`, whereas `enumerateMCP` emits `[{{0, 1}, {2}}, {{0}, {1, 2}}]`.
- **Formalized statement**: `enumerateConfigs` / `enumerateMCP` and the explicit stack machine `RepairedSearchState` (`Algorithm.lean`), which preserves the parent configuration `cfg` on each `SearchFrame` and handles `S = []` directly, are proved sound, complete, duplicate-free, and equal (`runRepairedSearch_eq_enumerateMCP`).

### 4. Benchmark Count for $H_{11}$ in Section 7

- **Source location**: `FROM_Marin.tex`, Section 7, benchmark table for $H_n$ (line 795).
- **Note**: Row $H_{11}$ of the table prints `2094082` ($= 2 \cdot 4^{10} - 2^{11} + 2$) maximal clique-partitions. For $n \ge 2$, $H_n$ has $4^n - 2^{n+1} + 2$ maximal clique-partitions, so for $n = 11$ the count is $4^{11} - 2^{12} + 2 = 4190210$.
- **Machine-checked witness**: `card_maximalCliquePartitions_hnGraph` proves `Nat.card { P // IsMaximalCliquePartition (hnGraph n) P } = 4 ^ n - 2 ^ (n + 1) + 2` for all `n ≥ 2`, `hnGraph_table_values` confirms all table rows for $H_4$ through $H_{10}$, and `H11_count_ne_paper_table` (`Examples.lean`) proves that the count for `hnGraph 11` equals `4190210` and `≠ 2094082`.

## Source & Attribution

- **Title**: *Enumerating All Maximal Clique-Partitions of an Undirected Graph*
- **Author(s)**: Mircea Marin, Temur Kutsia, Cleo Pau, Mikheil Rukhaia
- **Copyright**: Copyright © 2023 Mircea Marin, Temur Kutsia, Cleo Pau, Mikheil Rukhaia (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.13800 (`arXiv:2309.13800v1`); DOI: https://doi.org/10.4204/EPTCS.389.6; EPTCS 389, 2023, pp. 65-79
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Formalization Scope

This folder contains a formalization of Mircea Marin, Temur Kutsia, Cleo Pau, and Mikheil Rukhaia, *Enumerating All Maximal Clique-Partitions of an Undirected Graph* (FROM 2023, EPTCS 389, pp. 65–79, `arXiv:2309.13800`), compiled under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using `SimpleGraph`, `Finset`, and `Nat.card` from Mathlib.

- **Exact scope**: Every formalizable mathematical definition, lemma, proposition, theorem, corollary, search-tree pruning construction, enumeration algorithm, complexity upper bound, tightness family, and graph family (`G_n`, `H_n`, `G_{m,n}`) from Sections 2–7 of `FROM_Marin.tex` (`arXiv:2309.13800`) is formalized and verified under standard Lean axioms.
- **Explicit non-formalized / structural boundaries**:
  - Empirical Java and Mathematica wall-clock runtimes (`Runtime` columns in Section 7 tables, `FROM_Marin.tex` L694–708, L784–797, L916–938) and the external online visualization link (L942) are empirical measurements outside mathematical proof scope.
  - For the two-parameter benchmark family $G_{m,n}$, `isMaximalCliqueEnum_gmnGraph` verifies the maximal-clique structure for all $m \ge 2$, $n \ge 1$, and `card_maximalCliquePartitions_gmnGraph_3_2`, `_3_3`, `_3_4` verify the small tabulated counts ($4, 5, 7$) via `enumerateMCP_length_eq_card`; larger tabulated instances ($G_{4,5}$ through $G_{12,8}$) are covered structurally by `isMaximalCliqueEnum_gmnGraph` and `enumerateMCP_length_eq_card` without invoking kernel `decide` on multi-million-state enumerations.
  - Four statement discrepancies in the compiled preprint (`FROM_Marin.tex`) are documented with machine-checked counterexamples and amended formulations in `## Formalization Notes`.

## Module Structure

| Module | Source Sections | Key Formalized Contents |
|:--- |:--- |:--- |
| `Papers.arxiv_2309_13800` (`Papers/arxiv_2309_13800/`) | Overview | Public umbrella re-exporting all five paper modules |
| `Prelims` (`Prelims.lean`) | Section 2 (`sect:prelim`) | Cliques, maximal cliques, covers, clique-partitions, maximal clique-partitions, configurations, `cfgRepr`, `inPiCP`, `inPiMCP`, `applyDecision`, `InSearchTree`, `IsLeafSearchTree`, Lemma 1, Lemma 2, amended Lemma 3 (`IsPairwiseDisjointCfg`) + `lemma3_literal_counterexample`, Corollary 1, `card_leafSearchTree_eq_prod` |
| `Pruning` (`Pruning.lean`) | Sections 3–5 & §6 `isT1orT2` | `IsT1Node`, `InT1Tree`, `IsLeafT1Tree`, Proposition 1, amended Corollary 2 + `corollary2_literal_counterexample`, Lemma 4, `IsT2Node`, `InT12Tree`, `IsLeafT12Tree`, `inPiMCPBang`, Lemma 5, Lemma 6, Corollary 3, `IsIncrementalT1OrT2`, `isT1orT2`, equivalence with `IsT1Node ∨ IsT2Node` |
| `Algorithm` (`Algorithm.lean`) | Section 6 (`sect:algo`) | Computable helpers (`cliquesOfVertexExec`, `cliquesOfSetExec`, `rigidCliquesExec`, `algoIsT1OrT2Exec`), recursive DFS enumerators (`enumerateConfigs`, `enumerateMCP`) proved sound, complete, duplicate-free (`Nodup`), and exact in count, explicit stack machine `RepairedSearchState` (`runRepairedSearch_eq_enumerateMCP`), and `PaperSearchState` counterexamples (`paper_s_zero_counterexample`, `paper_inplace_mutation_counterexample`) |
| `ComplexityAndExamples` (`ComplexityAndExamples.lean`) | Section 7 (`sect:complexity`, L617–708) | Theorem 1 (`theorem1_card_maximalCliquePartitions_le_prod`), tightness graph `truthGraph n` (`2 ^ n`), and benchmark family `G_n` (`gnGraph n`, `2 ^ n - n` for `n ≥ 2`, plus table values `G_4`–`G_{25}`) |
| `Examples` (`Examples.lean`) | Sections 2–4 & 7 (`empi`, `ex:dumbo`, `H_n`, `G_{m,n}`) | Family `H_n` (`4 ^ n - 2 ^ (n + 1) + 2` for `n ≥ 2`, `H_4..H_{10}` table, and `H11_count_ne_paper_table`), family `G_{m,n}` (`isMaximalCliqueEnum_gmnGraph`, `G_{3,2}, G_{3,3}, G_{3,4}`), Example 1 (`empiGraph`), and Examples 2–3 (`dumboGraph`, `dumbo_T1_counts`, `dumbo_T12_counts`, `dumbo_cfg1_repr_eq_cfg5_repr`) |

## Main Results

- **Soundness, Completeness, and Uniqueness of Enumeration**:
  - `enumerateMCP_iff_isMaximalCliquePartition`: a vertex-set family belongs to `enumerateMCP clq S` if and only if it is a maximal clique-partition of `G`.
  - `enumerateMCP_nodup` and `enumerateMCP_length_eq_card`: `enumerateMCP clq S` emits each maximal clique-partition at most once, so its length equals `Nat.card { P // IsMaximalCliquePartition G P }`.
  - `runRepairedSearch_eq_enumerateMCP`: the explicit stack-based incremental enumerator `RepairedSearchState` outputs the exact same list of maximal clique-partitions as `enumerateMCP`.
- **Complexity Bound and Tightness**:
  - `theorem1_card_maximalCliquePartitions_le_prod`: the number of maximal clique-partitions of any finite graph is at most `∏ v, cliqueMult clq v`.
  - `card_maximalCliquePartitions_truthGraph_eq_bound`: `truthGraph n` attains this product bound (`2 ^ n`) for every `n : ℕ`.
- **Graph Family Formulas**:
  - `card_maximalCliquePartitions_gnGraph`: `gnGraph n` (`n ≥ 2`) has `2 ^ n - n` maximal clique-partitions.
  - `card_maximalCliquePartitions_hnGraph`: `hnGraph n` (`n ≥ 2`) has `4 ^ n - 2 ^ (n + 1) + 2` maximal clique-partitions.
