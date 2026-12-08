# Words fixing the kernel network and maximum independent sets in graphs (`arXiv:2307.05216v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Maximilien Gadouleau and David C. Kutner, *"Words fixing the kernel network and maximum independent sets in graphs"* (`arXiv:2307.05216v1`, `short_version.tex`).

## Source & Attribution

- **Title**: *Words fixing the kernel network and maximum independent sets in graphs*
- **Author(s)**: Maximilien Gadouleau, David C. Kutner
- **Copyright**: Copyright © 2023 Maximilien Gadouleau, David C. Kutner (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.05216 (`arXiv:2307.05216v1`); arXiv cs.DM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage & Repairs**: Every formalizable compiled claim in `short_version.tex` (Theorems 1–6, Propositions 1–6, Corollaries 1–2, Lemma 1, Appendices A–D, and formal definitions for Open Questions 1–2) is formalized. Two statement discrepancies in `arXiv:2307.05216v1`—Proposition 3 (`proposition:suffix`) for non-vertex-cover words and the Section 4 remark asserting that interval graphs are comparability graphs—have verified Lean counterexamples and sharp repairs documented in [Formalization Notes](#formalization-notes).
- **Note on Theorem 3 (`theorem:complexity_fixing_set`)**: The paper states *"Fixing Set is NP-hard"* via a polynomial-time many-one reduction from `Non-Dominion` (`coNP`-complete). Under polynomial-time Turing/Cook reductions, `fixingSetLanguage` is unconditionally Turing-`NP`-hard (`theorem_complexity_fixing_set_turing`); under polynomial-time many-one (Karp) reductions, it is unconditionally `coNP`-complete (`fixingSetLanguage_isCoNPComplete`) and Karp-`NP`-hard iff `NP ⊆ coNP` on `GraphSubsetInstance` (`isNPHard_fixingSetLanguage_iff_inNP_subset_inCoNP`).

## Module Map

- [`Papers/arxiv_2307_05216/`](Papers/arxiv_2307_05216/): Top-level umbrella module exporting the full formalization in `namespace Papers.arxiv_2307_05216`.
- [`KernelNetwork.lean`](Papers/arxiv_2307_05216/KernelNetwork.lean): Boolean configurations (`ones`, `zeros`, `ofSet`), sequential updates (`updateVertex`, `updateWord`, `fixedPoints`, `Fixes`), the kernel network (`kernelNet`), maximal independent set characterization (`fixedPoints_kernelNet`), prefixing/suffixing words, Proposition 1 (`proposition_prefix_and_suffix`), Proposition 2 (`proposition_prefix`), $P_3$ examples, `IsPermis`, `HasPermis`, and isomorphism invariance (`Iso.hasPermis_iff`).
- [`ColonyDominion.lean`](Papers/arxiv_2307_05216/ColonyDominion.lean): Colonies, dominions, strong dominions, and non-dominions (`IsColony`, `IsDominion`, `IsStrongDominion`, `IsNonDominion`, `IsStrongNonDominion`), `IsCoNPHard`/`IsCoNPComplete`, canonical graph-subset encoding (`GraphSubsetInstance`, `encodeGraphSubset`), and polynomial-time Karp reductions proving Theorem 5 (`theorem_complexity_colony`) and Theorem 6 (`theorem_complexity_dominion`, `nonDominionLanguage_isCoNPComplete`).
- [`FixingWords.lean`](Papers/arxiv_2307_05216/FixingWords.lean): Repaired Proposition 3 (`suffixes_iff_isStrongNonDominion`, `suffixes_iff_isNonDominion_of_isVertexCover`, counterexample `erratum_proposition_suffix_counterexample`), Proposition 4 (`proposition_fixing_sets`), canonical graph-word encoding (`GraphWordInstance`, `encodeGraphWord`), Corollary 1 (`corollary_complexity_prefix`), and Theorem 2 (`theorem_complexity_suffix`).
- [`FixingSets.lean`](Papers/arxiv_2307_05216/FixingSets.lean): Fixing sets (`IsFixingSet`, `fixingSetLanguage`), `InCoNP` membership (`fixingSetLanguage_inCoNP`), Appendix B reduction (`fixingSetGadgetGraph`, `nonDominionToFixingSet`), Karp `coNP`-completeness (`fixingSetLanguage_isCoNPComplete`), and Theorem 3 Turing `NP`-hardness (`theorem_complexity_fixing_set_turing`).
- [`FixingComplexity.lean`](Papers/arxiv_2307_05216/FixingComplexity.lean): Theorem 1 (`theorem_complexity_fixing_word_K`), Question 1 (`shortestFixingWordLength` and bounds `shortestFixingWordLength_le_two_mul_card`, `shortestFixingWordLength_le_card_of_hasPermis`), Question 2 (`permisLanguage`), and concrete yes/no decision witnesses.
- [`PermisBasic.lean`](Papers/arxiv_2307_05216/PermisBasic.lean): Appendix C proofs of Theorem 4(2)–(4): Lemma 1 (`lemma_simplicial_MIS`), simplicial domination (`hasPermis_of_isDominatingSet_isSimplicial`) and corona graphs (`hasPermis_corona_unit`, `hasPermis_cycleGraph_seven_corona_unit`), comparability graphs (`hasPermis_comparabilityGraph`, `hasPermis_of_isComparabilityGraph`, complete and bipartite cases), and graph composition (`substWord`, `hasPermis_subst`, `hasPermis_sum`, `hasPermis_join`).
- [`BadCycles.lean`](Papers/arxiv_2307_05216/BadCycles.lean): Section 4 and Appendix D: single-pass permutation update recurrence, orientation case analysis, Proposition 5 (`proposition_bad_cycles` for odd holes $C_{2k+1}$, $2k+1 \ge 7$), tethered sets (`IsTethered`), Proposition 6 (`proposition_blocking_set`), Corollary 2 (`corollary_bad_wheels` for wheel graphs $W_{2k+2}$, $2k+2 \ge 8$), and joins with $C_7$ (`not_hasPermis_cycleGraph_seven_join`).
- [`SmallGraphStruct.lean`](Papers/arxiv_2307_05216/SmallGraphStruct.lean): Small-graph structural reductions (`|V| ≤ 2`, disjoint/complete cuts, high-degree, twins, degree-`1` hereditary reduction) and Section 4 interval-graph non-comparability counterexample (`erratumIntervalGraph`, `erratum_interval_not_comparability`).
- [`PathCycleDegreeTwo.lean`](Papers/arxiv_2307_05216/PathCycleDegreeTwo.lean): Disconnected/co-disconnected reductions and classification of connected graphs with maximum degree `≤ 2` as paths or cycles.
- [`SmallGraphCases.lean`](Papers/arxiv_2307_05216/SmallGraphCases.lean): Strict-`Bool` kernel checkers (`|V| ≤ 5`), `P_5ᶜ`/`C_5ᶜ` permis witnesses, hereditary `Fin 4`/`Fin 5` checks, and `hasPermis_of_card_le_five`.
- [`SmallGraphSix.lean`](Papers/arxiv_2307_05216/SmallGraphSix.lean): `Fin n` neighbor-front permutation, BFS reachability, `P_6ᶜ`/`C_6ᶜ` witnesses, and `hasPermis_of_card_le_six`.
- [`SevenVerticesCheck.lean`](Papers/arxiv_2307_05216/SevenVerticesCheck.lean): Tail-sorting equivalence (`exists_tailSortEquiv`), `Fin 7` structural checkers (`isConn7`, `hasTwin7Adj`, `hasSimpDom7Adj`, `minDeg2_7_d2`, `hasDeg3_7_d2`, `minDeg3_7_d3`), and `P_7ᶜ`/`C_7ᶜ` permis proofs.
- [`SevenVertices.lean`](Papers/arxiv_2307_05216/SevenVertices.lean): Exhaustive `Fin 7` verification (`hasPermis_fin_seven`, `hasPermis_of_card_le_seven`), Theorem 4(1) classification (`hasPermis_iff_not_iso_cycleGraph_seven_of_card_le_seven`), unified Theorem 4 (`theorem_good_graphs`), permutation/complete comparability (`IsPermutationGraph`, `isComparabilityGraph_top`), and Section 4 induced-$C_7$ witness (`exists_induced_cycleGraph_seven_hasPermis`).

## Source-to-Lean Inventory

| Source label (`short_version.tex`) | Lean declaration(s) | Status |
| :--- | :--- | :--- |
| Thm 1 (`theorem:complexity_fixing_word_K`, L271) | `theorem_complexity_fixing_word_K` | Proved (`IsCoNPComplete`) |
| Prop 1 (`proposition_prefix_and_suffix`, L290) | `proposition_prefix_and_suffix` | Proved |
| Prop 2 (`proposition:prefix`, L325) | `proposition_prefix` | Proved |
| Cor 1 (`corollary:complexity_prefix`, L337) | `corollary_complexity_prefix` | Proved (`InP`) |
| Prop 3 (`proposition:suffix`, L360) | `suffixes_iff_isStrongNonDominion`, `suffixes_iff_isNonDominion_of_isVertexCover`, `erratum_proposition_suffix_counterexample` | Counterexample + sharp repair |
| Thm 2 (`theorem:complexity_suffix`, L375) | `theorem_complexity_suffix` | Proved (`IsCoNPComplete`) |
| Prop 4 (`proposition:fixing_sets`, L387) | `proposition_fixing_sets`, `proposition_fixing_sets_of_finite` | Proved (3-way TFAE) |
| Thm 3 (`theorem:complexity_fixing_set`, L408) | `theorem_complexity_fixing_set_turing`, `fixingSetLanguage_isCoNPComplete` | Proved (Turing `NP`-hard & Karp `coNP`-complete) |
| Question 1 (`question:complexity_shortest_fixing_word_K`, L431) | `shortestFixingWordLength`, `shortestFixingWordLength_le_two_mul_card` | Target & bounds defined |
| §4 comparability remark (L448) | `isComparabilityGraph_top`, `IsPermutationGraph.isComparabilityGraph`, `erratum_interval_not_comparability` | Complete/bipartite/perm proved; interval refuted |
| Thm 4 (`theorem:good_graphs`, L458) | `theorem_good_graphs`, `hasPermis_of_card_le_seven`, `hasPermis_of_isComparabilityGraph`, `hasPermis_of_isDominatingSet_isSimplicial`, `hasPermis_subst` | Proved (all 4 items + kernel-verified `\|V\| ≤ 7`) |
| Prop 5 (`proposition:bad_cycles`, L525) | `proposition_bad_cycles`, `not_hasPermis_cycleGraph_odd` | Proved |
| Prop 6 (`proposition:blocking_set`, L685) | `proposition_blocking_set`, `updateWord_kernelNet_induce_of_isTethered` | Proved |
| Cor 2 (`corollary:bad_wheels`, L697) | `corollary_bad_wheels`, `not_hasPermis_wheelGraph_odd` | Proved |
| §4 induced-$C_7$ remarks (L703) | `not_hasPermis_cycleGraph_seven_join`, `exists_induced_cycleGraph_seven_hasPermis` | Proved |
| Question 2 (`question:permis`, L709) | `permisLanguage` | Decision language defined |
| Thm 5 (`theorem:complexity_colony`, L809) | `theorem_complexity_colony` | Proved (`IsNPComplete`) |
| Thm 6 (`theorem:complexity_dominion`, L842) | `theorem_complexity_dominion`, `nonDominionLanguage_isCoNPComplete` | Proved (`IsNPComplete` / `IsCoNPComplete`) |
| Lem 1 (`lemma:simplicial_MIS`, L894) | `lemma_simplicial_MIS` | Proved |

## Formalization Notes

The items below record concrete discrepancies observed while formalizing Maximilien Gadouleau and David C. Kutner, *"Words fixing the kernel network and maximum independent sets in graphs"* (`arXiv:2307.05216v1`, `short_version.tex`). All counterexamples and repairs below are proved in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Proposition 3 (Suffixing Words, `short_version.tex:360–364`)

- **Statement in `arXiv:2307.05216v1`**: *"Let $G$ be a graph. Then the word $w$ suffixes $\mathrm{K}(G)$ if and only if $[w]$ is a non-dominion of $G$."*
- **Discrepancy**: In the forward proof (`short_version.tex:367`), given an independent set $I$ of $G - v$ with $v \notin [w]$ and $W = [w] \cap N(v) \subseteq N(I)$, the proof sets $x_I = 1$ and $x_{V \setminus I} = 0$ and asserts $y_{N[v]} = 0$ after updating $w$. That assertion requires $I \cap N(v) = \emptyset$ (equivalently, $I \cap N[v] = \emptyset$), which does not follow when $[w]$ is not a vertex cover.
- **Verified Lean counterexample**: On $G = K_3$ (`⊤ : SimpleGraph (Fin 3)`) and $w = [1]$, the visited set $\{1\}$ is a dominion (witnessed by $v = 0 \notin \{1\}$ and $I = \{2\}$, which is independent in $K_3 - 0$ and covers $\{1\} \cap N(0) = \{1\}$), yet $[1]$ suffixes $\mathrm{K}(K_3)$. This is proved by `Papers.arxiv_2307_05216.erratum_proposition_suffix_counterexample` in `Papers/arxiv_2307_05216/FixingWords.lean`.
- **Sharp repair & downstream impact**:
  - Defining a **strong dominion** (`Papers.arxiv_2307_05216.IsStrongDominion`) via an independent set $I$ disjoint from $N[v]$ and covering $[w] \cap N(v)$ yields the exact unconditional equivalence `Papers.arxiv_2307_05216.suffixes_iff_isStrongNonDominion`: `Suffixes G w ↔ IsStrongNonDominion G (visited w)`.
  - Whenever $[w]$ is a vertex cover of $G$, strong dominions coincide with dominions (`Papers.arxiv_2307_05216.isStrongDominion_iff_isDominion_of_isVertexCover`), recovering the paper's equivalence `Papers.arxiv_2307_05216.suffixes_iff_isNonDominion_of_isVertexCover`. All downstream results (Proposition 4, Theorem 2, and Theorem 1) apply Proposition 3 solely to vertex covers, so their conclusions hold unmodified.

### 2. Section 4 Comparability Remark (`short_version.tex:448`)

- **Statement in `arXiv:2307.05216v1`**: *"The following are comparability graphs: complete graphs, bipartite graphs, permutation graphs, and interval graphs."*
- **Discrepancy**: Complete graphs, bipartite graphs, and permutation graphs are comparability graphs (`isComparabilityGraph_top`, `isComparabilityGraph_of_isIndepSet_compl`, `IsPermutationGraph.isComparabilityGraph`), whereas interval graphs in general need not admit a transitive orientation.
- **Verified Lean counterexample**: The `7`-vertex closed-interval graph `Papers.arxiv_2307_05216.erratumIntervalGraph` generated by the intervals $[0,6]$, $[4,10]$, $[8,14]$, $[0,2]$, $[3,7]$, $[7,11]$, $[12,14]$ satisfies `erratumIntervalGraph.IsIntervalGraph ∧ ¬ erratumIntervalGraph.IsComparabilityGraph`, proved in `Papers.arxiv_2307_05216.erratum_interval_not_comparability` (`Papers/arxiv_2307_05216/SmallGraphStruct.lean`).
- **Downstream impact**: None; Theorem 4(2) applies directly to comparability graphs (and hence to complete, bipartite, and permutation graphs).
