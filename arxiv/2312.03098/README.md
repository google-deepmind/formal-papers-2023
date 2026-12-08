# Formalization of *ST-Distributive and ST-Modular Lattices* (`arXiv:2312.03098v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of M. R. Emamy-K. and Gustavo A. Meléndez Ríos, *"ST-distributive and ST-modular Lattices"* (`arXiv:2312.03098v1`).

## Formalization Notes

Source inspected: M. R. Emamy-K. and Gustavo A. Meléndez Ríos, *"ST-distributive and ST-modular Lattices"*, `arXiv:2312.03098v1` (`ST-distr_and_ST-mod_paper_v3.tex`).

In Subsection 2.5, three intermediate statements omit a local non-degeneracy hypothesis that is already present in the accompanying table or proof in `arXiv:2312.03098v1`. The main classification (Theorem 1) and enumeration (Corollary 1) are unaffected and hold exactly as stated.

### 1. Proposition 4 (`ST-distr_and_ST-mod_paper_v3.tex` line 906)

- **Compiled statement (`arXiv:2312.03098v1`)**: *"Let $l, x \in L_1$ where $l$ is the link. If $S = \{l\}$ and $T = L_2 \cup \{x\}$, then $(S, T)$ is a maximal $ST$-pair of $\mathbf{M}_{n,n}$."*
- **Note**: The one-line statement omits the condition $x \neq l$ (which is stated explicitly in Remark 1, line 526 as *"one more element in this link's level"*, in Table 4, lines 977–979 as $i \neq 1$ and $i \neq n$, and in the proof on line 908 where $(l, x, y)$ is taken to be a three-element antichain). When $x = l$, $l \in S \cap T$ so $S$ and $T$ are not disjoint; moreover, even if $T$ is replaced by $L_2$, the pair $(\{l\}, L_2)$ is strictly contained in $(\{l\}, L_2 \cup \{x'\})$ for any $x' \in L_1 \setminus \{l\}$.
- **Lean counterexample on $\mathbf{M}_{3,3}$**: `Papers.arxiv_2312_03098.s_link_not_maximal_when_eq_link_mnn3` in `Papers/arxiv_2312_03098/MnnClassification.lean`.
- **Amended Lean theorems**: `Papers.arxiv_2312_03098.s_link_isConstrainedMaximalSTPair_a`, `Papers.arxiv_2312_03098.s_link_isConstrainedMaximalSTPair_b`, and `Papers.arxiv_2312_03098.type2SLink_isConstrainedMaximalSTPair` in `Papers/arxiv_2312_03098/MnnClassification.lean`.

### 2. Proposition 6 (`ST-distr_and_ST-mod_paper_v3.tex` line 926)

- **Compiled statement (`arXiv:2312.03098v1`)**: *"Let $l, x \in L_1$ where $l$ is the link. If $S = L_2$ and $T = \{l, x\}$, then $(S, T)$ is a maximal $ST$-pair of $\mathbf{M}_{n,n}$."*
- **Note**: As in Proposition 4, the statement omits $x \neq l$ (explicit in Remark 1, line 528 as *"two elements in the other level, one of which must be its link"* and in Table 4, lines 991–993 as $i \neq n$ and $i \neq 1$). When $x = l$, $T = \{l, l\} = \{l\}$ is a singleton chain, so $(L_2, \{l\})$ is a feasible $ST$-distributive pair of $\mathbf{M}_{n,n}$ (`n ≥ 3`), but it is not maximal: $T$ extends strictly to $\{l, x'\}$ for any $x' \in L_1 \setminus \{l\}$, and $S$ extends strictly to $\mathbf{M}_{n,n}^* \setminus \{l\}$.
- **Lean counterexample on $\mathbf{M}_{3,3}$**: `Papers.arxiv_2312_03098.s_level_not_maximal_when_eq_link_mnn3` in `Papers/arxiv_2312_03098/MnnClassification.lean`.
- **Amended Lean theorems**: `Papers.arxiv_2312_03098.s_level_isConstrainedMaximalSTPair_a`, `Papers.arxiv_2312_03098.s_level_isConstrainedMaximalSTPair_b`, and `Papers.arxiv_2312_03098.type4SLevel_isConstrainedMaximalSTPair` in `Papers/arxiv_2312_03098/MnnClassification.lean`.

### 3. Lemma 2 (`ST-distr_and_ST-mod_paper_v3.tex` line 948)

- **Compiled statement (`arXiv:2312.03098v1`)**: *"If $S, T \subseteq \mathbf{M}_{n,n}^*$ are disjoint subsets such that $\mathbf{M}_{n,n}$ is $ST$-distributive, then $T$ cannot contain four elements, two from each level of $\mathbf{M}_{n,n}$."*
- **Note**: Under Problem 1 (lines 392–403), constrained $ST$-search considers nonempty subsets $S, T \subseteq \mathbf{M}_{n,n}^*$, and the proof of Lemma 2 invokes $S \neq \emptyset$ explicitly at line 951 (*"This implies that $S = \emptyset$; contradiction"*), but $S \neq \emptyset$ is omitted from the lemma hypothesis on line 948. When $S = \emptyset$, $\mathbf{M}_{3,3}$ is vacuously $ST$-distributive for $T = \{a_1, a_2, b_1, b_2\}$, which contains two distinct elements from each level.
- **Lean counterexample on $\mathbf{M}_{3,3}$**: `Papers.arxiv_2312_03098.t_restrict_counterexample_empty_mnn3` in `Papers/arxiv_2312_03098/MnnClassification.lean`.
- **Amended Lean theorem**: `Papers.arxiv_2312_03098.t_restrict` (adding `S.Nonempty`) in `Papers/arxiv_2312_03098/MnnClassification.lean`.

## Source & Attribution

- **Title**: *ST-Distributive and ST-Modular Lattices*
- **Author(s)**: M. R. Emamy-K., Gustavo A. Meléndez Ríos (`Gustavo A. Melendez Rios`)
- **Copyright**: Copyright © 2023 M. R. Emamy-K., Gustavo A. Melendez Rios (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.03098 (`arXiv:2312.03098v1`); arXiv `math.CO` (2023), `ST-distr_and_ST-mod_paper_v3.tex`
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, example, algorithm, lemma, proposition, theorem, and corollary in Sections 2 and 3 of `arXiv:2312.03098v1` is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axiom extensions or unproved hypotheses. All paper-specific declarations reside in `namespace Papers.arxiv_2312_03098` under `Papers/arxiv_2312_03098/`.

## Section-to-Module Mapping

| Paper section (`arXiv:2312.03098v1`) | Lean module | Mathematical content |
|:--- |:--- |:--- |
| §2.1 Basic Definitions | `Papers/arxiv_2312_03098/STDistributive.lean` | `IsSTMeetDistrib`, `IsSTJoinDistrib`, `IsSTDistrib`, `isDistribLattice_iff_isSTDistrib_univ`, seven-element non-modular `CounterexLattice`, `IsMaximalSTPair`, and examples on $\mathbf{N}_5$, $\mathbf{M}_3$, and `CounterexLattice` |
| §2.2 Basic Properties | `Papers/arxiv_2312_03098/STDistributive.lean` | Order-theoretic `efficiency_criteria`, adjoining $\bot,\top$ (`isSTDistrib_union_bot_top_iff`), chain criterion (`isSTDistrib_of_isChain`), union closure (`IsSTDistrib.union_left`), complete Boolean lattice $\mathcal{S}(L, T)$ (`STDistribSet`), and preservation under sublattices, products, homomorphisms, and duals |
| §2.3 Constrained Search & Algorithm | `Papers/arxiv_2312_03098/STDistributive.lean` | Non-identity set $L^* = L \setminus \{\bot,\top\}$ (`nonIdentityElems`), `IsSearchFeasiblePair`, `IsConstrainedMaximalSTPair`, candidate operator `algoCandidateS`, executable search `stSearchAlgo`, and soundness/completeness (`mem_stSearchAlgo_iff`) |
| §2.4 Lattice Family $\mathbf{M}_{n,n}$ | `Papers/arxiv_2312_03098/Mnn.lean` | $(2n + 2)$-element bounded modular lattice `Mnn n`, covering characterization `Mnn.covBy_iff`, levels (`levelA`, `levelB`, `IsLevel`), links (`linkA`, `linkB`, `IsLink`), sublattice copies of $\mathbf{M}_n$ (`lowerCopyMnOrderIso`, `upperCopyMnOrderIso`), $\mathbf{M}_{1,1} \cong \mathbf{4}$ (`mnnOneOrderIso`), $\mathbf{M}_{2,2} \cong \mathbf{2} \times \mathbf{3}$ (`mnnTwoOrderIso`), and `mnn_isDistribLattice_iff` |
| §2.5 Preliminaries: MCCD & Antichains | `Papers/arxiv_2312_03098/Mnn.lean` | Modular Comparability Criteria for Distributivity (`mccd`, `mccd_of_not_isAntichain`), non-distributivity of three-element antichains in $\mathbf{M}_{n,n}$ (`antichains_not_distrib_mnn`), and $ST$-breaking antichains (`IsSTBreakingAntichain`, `isSTDistrib_mnn_iff_not_breaking`) |
| §2.5 Five Types & Classification | `Papers/arxiv_2312_03098/MnnClassification.lean` | Five structural pair types (`IsType1TChain`, `IsType2SLink`, `IsType3STwoLinks`, `IsType4SLevel`, `IsType5SLevelMinusLink`), constrained maximality of each type for $n \ge 3$, two-level restriction `t_restrict`, and complete classification `isConstrainedMaximalSTPair_mnn_iff` |
| §2.5 Combinatorial Enumeration | `Papers/arxiv_2312_03098/MnnCounts.lean` | Pairwise disjointness `types_pairwise_disjoint_mnn`, per-type cardinalities $4n - 1$, $2n - 2$, $n^2 - 2n + 1$, $2n - 2$, $2n - 2$, and total count $n^2 + 8n - 6$ (`card_stSearchAlgo_mnn`, `natCard_constrainedMaximalSTPair_mnn`), specializing to $27$ (`card_stSearchAlgo_mnn3`) and $42$ (`card_stSearchAlgo_mnn4`) |
| §2.6 Distributive Elements | `Papers/arxiv_2312_03098/STDistributive.lean` | Birkhoff distributive, meet-distributive, and join-distributive elements (`IsDistribElem`, `distrSet`, `IsMeetDistribElem`, `mDistrSet`, `IsJoinDistribElem`, `jDistrSet`), distributivity of $\bot$ and $\top$, $\mathbf{N}_5$/$\mathbf{M}_3$ separation witnesses, and $(\mathrm{Distr}\;L)L$-distributivity |
| §2.7 Supersolvable Lattices | `Papers/arxiv_2312_03098/STDistributive.lean` | Stanley's SS-lattices (`IsSSLattice`), $\Delta K$- and $K\Delta$-distributivity for chains $K$, $\mathbf{M}_3$ witness (`diamondM3_isSSLattice`), and strict extension witnesses |
| §3.1 $ST$-Modular Lattices | `Papers/arxiv_2312_03098/STModularConvex.lean` | `IsSTMeetModular`, `IsSTJoinModular`, `IsSTModular`, `isModularLattice_iff_isSTModular_univ`, implication `IsSTDistrib.isSTModular`, and separation examples on `CounterexLattice` |
| §3.2 Application to Convex Sets & Polytopes | `Papers/arxiv_2312_03098/STModularConvex.lean` | Complete lattice `ConvexSet E` (`EuclideanConvexSet d`) and non-modularity for $d \ge 1$, affine intersection identity `affine_inter_convexHull_union`, $ST$-meet modularity of affine sets (`convexSet_isSTMeetModular_affine`), and proofs via $ST$-meet modularity and geometric Hahn–Banach separation of the finiteness/polytopality of polytope faces and the vertex convex-hull theorem (`polytope_supportingHyperplaneFaces_finite_and_isPolytope`, `polytope_faces_finite_and_isPolytope`, `polytope_eq_convexHull_supportingHyperplaneVertices`, `polytope_eq_convexHull_vertices`) |
