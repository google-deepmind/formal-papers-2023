# Graph Parameters, Implicit Representations and Factorial Properties (`arXiv:2303.04453v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Graph parameters, implicit representations and factorial properties* by
Bogdan Alecu, Vladimir E. Alekseev, Aistis Atminas, Vadim Lozin, and Viktor Zamaraev
(`arXiv:2303.04453v1`).

## Source & Attribution

- **Title**: *Graph parameters, implicit representations and factorial properties*
- **Author(s)**: Bogdan Alecu, Vladimir E. Alekseev, Aistis Atminas, Vadim Lozin, Viktor Zamaraev
- **Copyright**: Copyright © 2023 Bogdan Alecu, Vladimir E. Alekseev, Aistis Atminas, Vadim Lozin, Viktor Zamaraev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.04453 (`arXiv:2303.04453v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & External Dependencies

Every compiled definition, lemma, theorem, corollary, construction, and open conjecture in Sections
1–6 of `main.tex` (`arXiv:2303.04453v1`) is formalized in
`namespace Papers.arxiv_2303_04453` on canonical `SimpleGraph` and `BipartiteGraph` carriers and
exported via `Papers/arxiv_2303_04453/`.

## Formalization Notes

None.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** None introduced as kernel
  axioms; the three open conjectures (`SimpleGraph.SymmetricDiffP7BipartiteConjecture`,
  `SimpleGraph.BoundedSymmetricDiffImplicitConjecture`, and
  `SimpleGraph.HypercubeSubgraphSmallConjecture`) are formalized as `PaperLib` `: Prop`
  definitions and passed as explicit hypotheses.

## Open Conjectures

The three open conjectures formulated in `arXiv:2303.04453v1` are formalized as explicit `: Prop`
definitions in `PaperLib` (with zero conjecture axioms):

- `SimpleGraph.SymmetricDiffP7BipartiteConjecture` (`main.tex`, Conjecture 1): the class of
  $P_7$-free bipartite graphs has bounded symmetric difference (`Parameters.lean`:
  `conjecture_one_iff`, `conjecture_one_and_two_imp_p7FreeBipartite_implicit`).
- `SimpleGraph.BoundedSymmetricDiffImplicitConjecture` (`main.tex`, Conjecture 2): every
  hereditary graph class of bounded symmetric difference admits an implicit representation
  (`Parameters.lean`: `conjecture_two_iff`,
  `conjecture_one_and_two_imp_p7FreeBipartite_implicit`).
- `SimpleGraph.HypercubeSubgraphSmallConjecture` (`main.tex`, Section 5.1 & Section 6): the
  hereditary class of induced subgraphs of hypercubes is small, i.e., has speed at most $c^n n!$
  (`FactorialProperties.lean`: `conj_hypercube_small_iff`, `conj_hypercube_small_tfae`).

## Module Map & Source Correspondence

| Module | Source Section(s) | Main Formalized Results |
| :--- | :--- | :--- |
| `Papers/arxiv_2303_04453/Defs.lean` | Sections 1–5 | Forbidden families $F_{t,p}$, $F^1_{t,p}$, $D_k$, $Q$, $A$, $X$, $Y$, $Z$, $2C_4$, $2C_4^+$, universal & linked chain graphs, one-sided bipartite freeness, bi-codegree, degree difference, `hypercubeSubgraphClass` |
| `Papers/arxiv_2303_04453/Preliminaries.lean` | Section 2 | Local bounded coverings (`thm_local`, `thm_local_fin`), monogenic bipartite dichotomy (`lem_three_graphs`), bipartite complementation (`admitsImplicitRepresentation_bipartiteComplClass`) |
| `Papers/arxiv_2303_04453/Parameters.lean` | Sections 3.1–3.3 | Symmetric difference vs. contiguity (`thm_symdif`), $F_{t,t}$-free bound (`thm_ftt`), Conjectures 1 & 2 (`conjecture_one_and_two_imp_p7FreeBipartite_implicit`), chain & double-star partition characterizations (`thm_cpn`, `thm_dspn`) |
| `Papers/arxiv_2303_04453/PartialCovering.lean` | Section 2.2 | Partial graph & bipartite coverings (`thm_partial`, `thm_partial_bip`) and bounded degree/bi-codegree implicit representations (`admitsImplicitRepresentation_of_bipartite_deg_or_biCodegree`) |
| `Papers/arxiv_2303_04453/HIndex.lean` | Section 3.4 | Minimal hereditary classes of unbounded $H$-index (`thm_h_index`: cliques, bicliques, and star forests) |
| `Papers/arxiv_2303_04453/DoubleStarImplicit.lean` | Section 4.1 | Unbalanced double-star-free implicit representations (`lem_double_star_deg_or_biCodegree`, `cor_two_stars`), bounded double-star partition (`cor_dspn_implicit`), and bounded $h$-index (`cor_hIndex_implicit`) |
| `Papers/arxiv_2303_04453/ImplicitFtp.lean` | Sections 2.1 & 4.1 | $F^1_{t,t}$-free and $F_{t,p}$-free bipartite implicit representations (`lem_ftt_one`, `thm_ftt_zero`, `admitsImplicitRepresentation_ftpFree_bipartite`) and Theorem 1 (`thm_speed_dichotomy`, Section 2.1) |
| `Papers/arxiv_2303_04453/ImplicitOneSided.lean` | Section 4.2 | BFS distance-layer coverings and one-sided $F_{t,1}$-free / $F_{1,t}$-free bipartite implicit representations (`lem_oneSided_f1t1`, `lem_oneSided_f1_1t`, `thm_oneSided_ft1`, `thm_oneSided_f1t`) |
| `Papers/arxiv_2303_04453/ImplicitChordalBipartite.lean` | Section 4.3 | Superfactoriality of $S_{2,2,2}$-free bipartite graphs and implicit representation for $S_{2,2,2}$-free chordal bipartite graphs (`thm_s222_free_chordal_bipartite`) |
| `Papers/arxiv_2303_04453/LinkedChainUnicyclic.lean` | Section 4.3 | Linked chain graphs of unbounded symmetric difference (`unbounded_symmDiff_s222Free_chordalBipartite`), $D_k$-free (`thm_dk_free`), $Q$-free, $A$-free, and universal-chain-free (`thm_chain_free_chordal_bipartite`) chordal bipartite implicit representations |
| `Papers/arxiv_2303_04453/FactorialProperties.lean` | Sections 5.1–5.2 | Hypercube subgraph speed $2^{O(n \log n)}$ & factoriality (`thm_hypercube_speed_le`, `isFactorialGraphClass_hypercubeSubgraphClass`), factorial local coverings (`thm_factorial_covering`), forest-free (`thm_forest_free_chordal_bipartite`), and $X$-free (`thm_X`) chordal bipartite factoriality |
| `Papers/arxiv_2303_04453/ChordalBipartiteSubclasses.lean` | Section 5.2 | $Y$-free (`thm_Y`), $Z$-free (`thm_Z`, via maximal induced tree `claim_maximal_tree_Z_free`), and proper-induced-subgraph-of-$2C_4$/$2C_4^+$ chordal bipartite factoriality (`hasAtMostFactorialSpeed_proper_subgraph_twoC4_or_twoC4Plus`, `isFactorialGraphClass_proper_subgraph_twoC4_or_twoC4Plus`) |
