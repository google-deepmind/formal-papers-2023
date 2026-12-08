# Explorable Families of Graphs (`arXiv:2303.10394`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A Lean 4 formalization of Andrzej Pelc, *"Explorable families of graphs"* (`arXiv:2303.10394`), proved completely and unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Explorable families of graphs*
- **Author(s)**: Andrzej Pelc
- **Copyright**: Copyright © 2023 Andrzej Pelc (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.10394 (`arXiv:2303.10394v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Upstream Carriers

This formalization models finite connected undirected port-numbered graphs directly over `Cslib.Distributed.LocalGraph.PortNumbering` and `PortCovering` (from `CslibFrontier.Computability.Distributed.LocalGraph.Basic`), Mathlib's `SimpleGraph`, `SimpleGraph.Connected`, and `SimpleGraph.IsTree`, and Mathlib's computability framework (`Primcodable`, `Primrec`, `Computable`, `ComputablePred`, and Kleene's Recursion Theorem `Nat.Partrec.Code.fixed_point₂`).

All definitions, lemmas, examples, theorems, and Section 4 undecidability remarks in `main.tex` are proved unconditionally under standard Lean axioms inside `namespace Papers.arxiv_2303_10394` and exported via [Papers/arxiv_2303_10394/](Papers/arxiv_2303_10394/).

## Module Structure

| Module | Contents |
| :--- | :--- |
| [PortGraph.lean](Papers/arxiv_2303_10394/PortGraph.lean) | Port traversal on `PortNumbering`, `PortIso`, concrete `FinPortGraph`, `Primcodable FinPortGraph`, size-then-lexicographic `LinearOrder`, `exists_finPortGraph_portIso`. |
| [CanonEnum.lean](Papers/arxiv_2303_10394/CanonEnum.lean) | Canonical representatives (`IsCanonical`, `CanonGraph`, `canonRep`), `allGraphsEnum`, and canonical enumerations (`canonEnum`) of infinite families. |
| [ViewsAndExploration.lean](Papers/arxiv_2303_10394/ViewsAndExploration.lean) | Truncated views (`truncatedView`, `allWalksView`), deterministic mobile agents (`ExplorationAlg`, `runState`, `IsExplorable`), Yamashita–Kameda indistinguishability, and bounded-size exploration (`boundedSizeExplore`, `isExplorable_of_finite`). |
| [Characterization.lean](Papers/arxiv_2303_10394/Characterization.lean) | Condition `C` (`SatisfiesConditionC`), necessity (Lemma 2.1), dedicated algorithm `exploAlg` and sufficiency (Lemma 2.2), and characterization (Theorem 2.1). |
| [Examples.lean](Papers/arxiv_2303_10394/Examples.lean) | Introductory examples: clockwise rings (`ringFamily_not_explorable`) and all trees (`treeFamily_isExplorable`). |
| [OracleModel.lean](Papers/arxiv_2303_10394/OracleModel.lean) | Oracle-assisted mobile agents (`OracleAlg`, `runOracle`, `ExploresGraphOracle`) and view-and-oracle indistinguishability (`runOracle_eq_of_view_and_oracle_agree`). |
| [UniversalOracle.lean](Papers/arxiv_2303_10394/UniversalOracle.lean) | Yes/no oracle universal exploration algorithm (`universalExplorationAlg`) and its correctness (Theorem 3.1). |
| [GadgetGraphs.lean](Papers/arxiv_2303_10394/GadgetGraphs.lean) | Lollipop rings `C_k` (`lollipopRing`), marked rings `D_j` (`markedRing`), view separation bounds, and depth-`3j` local view agreement (`truncatedView_lollipopRing_three_eq_markedRing`). |
| [Impossibility.lean](Papers/arxiv_2303_10394/Impossibility.lean) | Theorem 3.2 (`no_universal_enum_oracle_alg`), recursive-family variant (`no_universal_dec_oracle_alg`), white-box program-code impossibility (`no_universal_code_alg`), `pelcOriginalFamily_not_explorable`, `repairedFamily_isExplorable`, Section 4 undecidability, and joint non-vacuity witnesses. |

## Paper-to-Lean Result Mapping

| Paper item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2303_10394` |
| :--- | :--- |
| Clockwise rings not explorable (Section 1, `main.tex:116-120`) | `ringFamily_infinite`, `ringFamily_not_explorable` |
| Finite families are explorable (Section 1, `main.tex:121-123`) | `boundedSizeExplore_explores`, `isExplorable_of_finite` |
| Family of all trees is explorable (Section 1, `main.tex:123-125`) | `treeFamily_infinite`, `treeFamily_satisfiesConditionC`, `treeFamily_isExplorable` |
| Truncated view & view indistinguishability (Section 2, `main.tex:189-192`) | `truncatedView`, `truncatedView_eq_iff_allWalksView_eq`, `runState_eq_of_truncatedView_eq` |
| Canonical enumeration (Section 2, `main.tex:194`) | `CanonGraph`, `canonRep`, `canonEnum`, `canonEnum_strictMono`, `canonEnum_eq_of_strictMono` |
| Condition `C` (Section 2, `main.tex:196-201`) | `SatisfiesConditionC` |
| Lemma 2.1 /  (Section 2, `main.tex:205-207`) | `not_isExplorable_of_not_conditionC` |
| Lemma 2.2 /  (Section 2, `main.tex:279-281`) | `exploAlg`, `exploAlg_explores` |
| Theorem 2.1 (Section 2, `main.tex:289-291`) | `isExplorable_iff_conditionC` |
| Theorem 3.1 (Section 3, `main.tex:353-355`) | `YesNoQuery`, `yesNoOracle`, `universalExplorationAlg`, `universalExplorationAlg_correct` |
| Theorem 3.2 /  (Section 3, `main.tex:365-367`) | `no_universal_enum_oracle_alg`, `no_universal_code_alg` |
| Recursive-family impossibility (Section 3, `main.tex:434-436`) | `no_universal_dec_oracle_alg` |
| Undecidability of explorability (Section 4, `main.tex:443`) | `not_exists_oracle_explorability_decider`, `not_exists_code_explorability_decider` |

## Formalization Notes

1. **Intermediate family $\mathcal{F}^*$ in the proof of Theorem `\ref{no-univ}` (`main.tex:385-427`, `arXiv:2303.10394`)**:
   Theorem `\ref{no-univ}` itself holds and is proved unconditionally in `Papers.arxiv_2303_10394.no_universal_enum_oracle_alg` (as well as the recursive-family variant `no_universal_dec_oracle_alg` and the white-box program-code strengthening `no_universal_code_alg`). However, the intermediate family
   $$\mathcal{F}^* = \{C_3, \dots, C_{r+2}, D_{r+1}, D_{r+2}, \dots\}$$
   constructed during the proof at `main.tex:385-386` is not explorable whenever $r \ge 1$. Because $\mathcal{F}^*$ simultaneously contains $G_1 = C_3$ and $D_j$ for every $j > r$, the antipodal vertex $3j$ of $D_j$ agrees in truncated view with the degree-$3$ vertex $0$ of $C_3$ up to depth $3j$ (`Papers.arxiv_2303_10394.truncatedView_lollipopRing_three_eq_markedRing`). Consequently, no pair $(k, m)$ separates $(C_3, 0)$ from all later graphs in $\mathcal{F}^*$, violating Condition `C`. We commit a compiling public disproof under standard Lean axioms in `Papers.arxiv_2303_10394.pelcOriginalFamily_not_explorable` (with non-vacuity witness `Papers.arxiv_2303_10394.pelcOriginalFamily_nonvacuous_witness`). (Additionally, the loop body of Procedure `Go around` at `main.tex:399` lists two `take port 1` moves rather than the three needed to step between consecutive degree-$3$ nodes on $R_{6j}$, and Algorithm $\mathcal{A}(\mathcal{F}^*)$ at `main.tex:419-420` only walks $r + 1$ steps clockwise before invoking $\mathcal{A}(\mathcal{F})$, which does not detect the degree-$4$ vertex of $D_j$ for large $j$.)

   To complete the proof of Theorem `\ref{no-univ}` and the recursive-family variant cleanly, we replace $\mathcal{F}^*$ with `Papers.arxiv_2303_10394.repairedFamily`: it keeps $C_3, \dots, C_{r+2}$ at indices $0 \le i < r$, inserts only the single marked ring $D_m$ (with $m = \max(k, r) + 1$) at index $i = r$, and fills all indices $i > r$ with larger lollipop rings $C_{8m + i + 3}$. This family has strictly increasing graph sizes, agrees with `baseFamily` on all enumeration indices $< r$ and on all membership queries of size $< r + 4$, has both a computable canonical enumeration and a computable membership predicate, satisfies Condition `C` (`Papers.arxiv_2303_10394.repairedFamily_satisfiesConditionC`), and is therefore explorable (`Papers.arxiv_2303_10394.repairedFamily_isExplorable`). Meanwhile, `pelcOriginalFamily` directly serves as the non-explorable family in the Section 4 undecidability proofs (`not_exists_oracle_explorability_decider` and `not_exists_code_explorability_decider`).

2. **Truncated view definition (`main.tex:189-192`, `arXiv:2303.10394`)**:
   Line 189 informally refers to "all simple paths of length at most $k$", while line 190 states equivalence to Yamashita and Kameda `[YK]` and line 430 asserts $\mathcal{V}(v, G_1, k) = \mathcal{V}(w, H_m, k)$ for arbitrarily large $k$ on the $4$-vertex graph $G_1 = C_3$. Following `[YK]` and its use throughout Sections 2–3, `Papers.arxiv_2303_10394.truncatedView` formalizes the standard port-coded non-backtracking walk tree (proved equivalent to the full walk tree in `Papers.arxiv_2303_10394.truncatedView_eq_iff_allWalksView_eq`), which satisfies view indistinguishability (`runState_eq_of_truncatedView_eq`) and the depth-$3j$ view agreement between $C_3$ and $D_j$.

3. **Bounded-size graph exploration subroutine (`main.tex:122, 257-258`, `arXiv:2303.10394`)**:
   Where the paper cites Reingold's universal exploration sequences `[Re]` for exploring any connected graph of size at most $N$ with termination, our formalization uses a self-contained bounded-depth DFS agent `Papers.arxiv_2303_10394.boundedSizeExplore` (`boundedSizeExplore_explores`), since the model assumes a computationally unbounded agent and only termination/visit completeness is required.
