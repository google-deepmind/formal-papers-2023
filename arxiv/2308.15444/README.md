# On the Hardness of Inclusion-wise Minimal Separators Enumeration (`arXiv:2308.15444v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Caroline Brosse, Oscar Defrain, Kazuhiro Kurita, Vincent Limouzy, Takeaki Uno, and Kunihiro Wasa**, *On the hardness of inclusion-wise minimal separators enumeration*, `arXiv:2308.15444v2` (2023).

## Source & Attribution

- **Title**: *On the hardness of inclusion-wise minimal separators enumeration*
- **Author(s)**: Caroline Brosse, Oscar Defrain, Kazuhiro Kurita, Vincent Limouzy, Takeaki Uno, Kunihiro Wasa
- **Copyright**: Copyright © 2023 Caroline Brosse, Oscar Defrain, Kazuhiro Kurita, Vincent Limouzy, Takeaki Uno, Kunihiro Wasa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.15444 (`arXiv:2308.15444v2`); arXiv cs.DM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, graph constructions, figures, lemmas, corollaries, and theorems of `arXiv:2308.15444v2` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with all paper-specific declarations placed inside `namespace Papers.arxiv_2308_15444`:

- **Section 2 — Preliminaries (`Preliminaries.lean`, `OutputPoly.lean`, `Hardness.lean`)**:
  - Vertex separators (`IsSeparator`), minimal separators (`SimpleGraph.IsMinimalSeparator`), inclusion-wise minimal separators (`IsInclMinimalSeparator`), and the inclusion `IsInclMinimalSeparator.isMinimalSeparator`.
  - The banner graph (`bannerGraph`, Figure 1), where $\{b, d\}$ is a minimal $a$–$c$ separator properly containing the inclusion-wise minimal separator $\{d\}$ (`bannerGraph_isMinVertexSep_bd`, `bannerGraph_isInclMinimalSeparator_d`, `bannerGraph_not_isInclMinimalSeparator_bd`).
  - Footnote 1 on the 5-vertex path (`p5Graph`, `p5SepS ⊂ p5SetS' ⊂ p5SepS''`) and the single-vertex-removal characterization (`isInclMinimalSeparator_iff_forall_sdiff_singleton`), together with polynomial-time recognition on `SimpleGraph.FinGraph` of vertex separation (`finGraphIsSepBool`, `computableInPolyTime_finGraphIsSepBool`), inclusion-wise minimal separators (`finGraphIsInclMinSepBool`, `finGraphIsInclMinSepBool_eq_true_iff_isInclMinimalSeparator`, `computableInPolyTime_finGraphIsInclMinSepBool`), and size $\ge 4$ inclusion-wise minimal separators (`finGraphIsInclMinSepGeFourBool`, `finGraphIsInclMinSepGeFourBool_eq_true_iff_isInclMinimalSeparator`, `computableInPolyTime_finGraphIsInclMinSepGeFourBool`).
  - Equivalence between input+output size and input+cardinality polynomial enumeration for inclusion-wise minimal separator bitstrings (`outputPolyTimeEnumerableOn_inclMinSepBitstrings_of_outputSize`), matching the polynomial solution-size bound $|V| \le |V|^2$.
  - The melon graph (`melonGraph`, Figure 2) on $3n + 2$ vertices with at least $3^n$ inclusion-wise minimal separators (`three_pow_le_card_inclMinimalSeparators_melonGraph`).
  - Pendant-extended graphs (`pendantExtend`), proving that adding a pendant neighbor to every vertex of a connected graph $G$ on $V$ yields exactly $|V|$ inclusion-wise minimal separators (the singletons $\{\mathrm{inl}(v)\}$) while preserving all minimal separators of $G$, giving an exponential separation between minimal separators and inclusion-wise minimal separators (`melonGraph_pendantExtend_exponential_gap`).

- **Section 3 — 3-CNF Reduction Graph and Satisfiability Equivalence (`ReductionGraph.lean`, `ReductionFinGraph.lean`)**:
  - Construction of the 3-CNF reduction graph $G(\Phi)$ (`reductionGraph Φ` on `ReductionVert Φ`) partitioned into $\{a, b\}$, $V_1$ ($10m$ clause-gadget vertices), $V_2$ (conflict vertices connecting conflicting pairs $(u_i^j, w_{i'}^{j'})$ across distinct clauses $j \ne j'$), and $V_3$ (pendant vertices attached to $a$, $b$, middle vertices $v_i^j \in V_1$, and all vertices in $V_2$), together with the Figure 3 formula and witness (`fig3Formula`, `fig3Assignment`, `fig3Formula_clause0_traversable`, `fig3Formula_clause1_not_traversable`, `fig3Formula_isSatisfiable`, `fig3Formula_assignmentSep_isInclMinimalSeparator_and_ncard`).
  - **Lemma 3.1 (, `lemma_sep`)**: every inclusion-wise minimal separator $S$ of $G(\Phi)$ of size at least $4$ satisfies $S \subseteq \{c_j, u_i^j, w_i^j\}$, is a minimal $a$–$b$ separator (`isMinVertexSep_a_b_of_isInclMinimalSeparator`), and implies that $\Phi$ is satisfiable.
  - **Lemma 3.2 (, `lemma_sat`)**: for any 3-CNF formula $\Phi$ with $m \ge 2$ clauses, every satisfying truth assignment $I$ yields an inclusion-wise minimal separator $S = T(I) \cup F(I) \cup \{c_j : j \in J\}$ of size at least $4$, where $J$ is the set of traversable clauses (`traversableClauses`), establishing `exists_isInclMinimalSeparator_ncard_ge_four_iff_isSatisfiable`.
  - Graph-isomorphism invariance (`Iso.isInclMinimalSeparator_iff`), 2-clause padding (`padToTwoClauses`), explicit `Fin`-indexing (`reductionVertEquivFin`), and polynomial-time multi-stack Turing machine compilation of the reduction graph (`reductionFinGraph`, `reductionGraphIsoFinGraph`, `threeSATToInclMinSepFinGraph`, `computableInPolyTime_threeSATToInclMinSepFinGraph`).

- **Section 3 — $\mathrm{NP}$-Completeness and Enumeration Hardness (`Hardness.lean`, `OutputPoly.lean`)**:
  - Connectedness alignment (`connected_of_mem_hasInclMinSepAtLeastFourLanguage`) and **Corollary 3.3 (`hasInclMinSepAtLeastFourLanguage_isNPComplete`, `inP_hasInclMinSepAtLeastFourLanguage_iff_pEqNP`)**: deciding whether a graph $G$ has an inclusion-wise minimal separator of size at least $4$ is $\mathrm{NP}$-complete, belonging to `InP SimpleGraph.encodeFinGraph` if and only if `Computability.PEqNP`.
  - **Theorem 3.4**: combining the cubic upper bound $\binom{n}{1} + \binom{n}{2} + \binom{n}{3} \le n^3$ on inclusion-wise minimal separators of size $< 4$ in connected $n$-vertex graphs (`card_inclMinSepBitstrings_le_cube_of_forall_lt_four`) with the $(n + m + n^3 + 1)^c$ polynomial-time cutoff simulation (`exists_polyTime_decider_of_outputPolyNMDTimeEnumerable`, `exists_polyTime_decider_of_outputPolyTimeEnumerableOn_connected`), there is no unrestricted `Turing.FinTM2` output-polynomial time algorithm for **Inclusion-wise Minimal Separators Enumeration** unless `Computability.PEqNP`:
    - unrestricted `Turing.FinTM2` $(n + m + d)^c$ time (`no_output_poly_nmd_time_enum_inclMinimalSeparators_unless_p_eq_np`), general output-polynomial time on connected graphs and all graphs (`no_output_poly_time_enum_connected_inclMinimalSeparators_unless_p_eq_np`, `no_output_poly_time_enum_inclMinimalSeparators_unless_p_eq_np`), and duplicate-free output-size-polynomial time (`no_output_size_poly_time_enum_connected_inclMinimalSeparators_unless_p_eq_np`, `no_output_size_poly_time_enum_inclMinimalSeparators_unless_p_eq_np`);
    - output-polynomial-state stateful enumeration corollaries (`no_output_poly_nmd_enum_inclMinimalSeparators_unless_p_eq_np`, `no_output_poly_enum_inclMinimalSeparators_unless_p_eq_np`) and polynomial-delay enumeration corollary (`no_poly_delay_enum_inclMinimalSeparators_unless_p_eq_np`).

## Module Structure

| Module | Paper Section | Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2308_15444/Preliminaries.lean` | Section 2 (Figures 1 & 2, Footnote 1) | `IsSeparator`, `IsInclMinimalSeparator`, single-vertex-removal characterization, banner graph, melon graph ($3^n$ bound), pendant-extended exponential gap |
| `Papers/arxiv_2308_15444/OutputPoly.lean` | Sections 2 & 3 | Cubic bound $\binom{n}{1} + \binom{n}{2} + \binom{n}{3} \le n^3$, polynomial-time verifiers (`finGraphIsSepBool`, `finGraphIsInclMinSepBool`, `finGraphIsInclMinSepGeFourBool`), stateful (`OutputPolyNMDEnumerable`, `OutputPolyEnumerable`) and unrestricted `Turing.FinTM2` (`OutputPolyNMDTimeEnumerable`, `OutputPolyTimeEnumerableOn`) cutoff simulations |
| `Papers/arxiv_2308_15444/ReductionGraph.lean` | Section 3 (Figure 3, Lemmas 3.1 & 3.2) | 3-CNF reduction graph `reductionGraph Φ`, vertex partitions $V_1, V_2, V_3, \{a, b\}$, Figure 3 witness (`fig3Formula`, `fig3Formula_isSatisfiable`), Lemma 3.1 (`lemma_sep`), Lemma 3.2 (`lemma_sat`), satisfiability equivalence |
| `Papers/arxiv_2308_15444/ReductionFinGraph.lean` | Section 3 | Isomorphism invariance of inclusion-wise minimal separators, 2-clause padding (`padToTwoClauses`), explicit `Fin`-indexing (`reductionVertEquivFin`), polynomial-time reduction `threeSATToInclMinSepFinGraph` |
| `Papers/arxiv_2308_15444/Hardness.lean` | Section 3 (Corollary 3.3 & Theorem 3.4) | Connectedness alignment, Corollary 3.3 (`hasInclMinSepAtLeastFourLanguage_isNPComplete`, `inP_hasInclMinSepAtLeastFourLanguage_iff_pEqNP`), input+output vs. input+#sols equivalence (`outputPolyTimeEnumerableOn_inclMinSepBitstrings_of_outputSize`), unrestricted `Turing.FinTM2` and stateful/poly-delay Theorem 3.4 hardness results under `Computability.PEqNP` |
| `Papers/arxiv_2308_15444/` | Umbrella | Public re-export of all paper modules |

## Formalization Notes

None.
