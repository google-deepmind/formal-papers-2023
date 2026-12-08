# Antimagic Labelings of Forests (`arXiv:2307.16836`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Johnny Sierra, Daphne Der-Fen Liu, and Jessica Toy, *Antimagic Labelings of Forests* (`arXiv:2307.16836`), under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Antimagic Labelings of Forests*
- **Author(s)**: Johnny Sierra, Daphne Der-Fen Liu, Jessica Toy
- **Copyright**: Copyright © 2023 Johnny Sierra, Daphne Der-Fen Liu, Jessica Toy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.16836 (`arXiv:2307.16836v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all compiled mathematical definitions, examples, figure constructions, lemmas, propositions, theorems, and open questions across Sections 1–4 of `arXiv:2307.16836` (`main.tex` and its included TikZ figures) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), stated directly on canonical `Mathlib` `SimpleGraph` carriers:

1. **Section 1 (Introduction)**: vertex-sums $\phi_f(u)$, magic labelings, the $3 \times 3$ magic square and magic labeling of $K_{3,3}$ (Figure 1), antimagic labelings (Definition 1.1), non-antimagicness of $K_2$, the Hartsfield–Ringel conjecture, and the Kaplan–Lev–Roditty and Liang–Wong–Zhu antimagic tree theorem for trees $T \neq K_2$ with at most one vertex of degree $2$ (Theorem 1.2).
2. **Section 2 (The Zero-Sum Partition Method)**: the two-row matrix and elementary $A$-, $B$-, and $C$-sets partitioning $[1, 2s + 6l]$ (Lemma 2.1), the $s = 5, l = 2, k = 22$ partition and Figures 2–6 (Example 2.2), the general zero-sum interval partition into parts of size $r_i \ge 2$ modulo $k + 1$ or $k$ (Corollary 2.3), incoming parent edges $e^v$, outgoing edge sets $E^+(v)$, outgoing degrees $n_v$, the edge-count identity $\sum_{n_v \ge 1} n_v = m$ (Equation 1), zero-sum labelings of rooted trees (Definition 2.7), existence of zero-sum antimagic labelings on even-size trees with at most one degree-$2$ vertex (Proposition 2.8), and the $23$-vertex, $22$-edge zero-sum antimagic tree construction of Figure 7.
3. **Section 3 (Main Theorem Proof)**: root identification combining a rooted forest $(F, \{w_1, \dots, w_s\})$ into a single rooted tree $(T, w)$ and pulling back zero-sum labelings across all five sub-cases for $s \ge 2$ component trees:
   - Sub-case 1.1 ($m$ odd, no degree-$2$ vertex; illustrated by Figure 8),
   - Sub-case 1.2 ($m$ odd, unique degree-$2$ vertex $v'$; illustrated by Figure 9),
   - Sub-case 2.1 ($m$ even, no degree-$2$ vertex),
   - Sub-case 2.2.1 ($m$ even, $s = 2$, unique degree-$2$ vertex; illustrated by Figure 10),
   - Sub-case 2.2.2 ($m$ even, $s \ge 3$, unique degree-$2$ vertex; illustrated by Figure 11),
   together with the resulting main forest antimagicness theorem (Theorem 1.3, formalized both without isolated vertices and with at most one isolated vertex) and the two-isolated-vertex sharpness bound (see [Formalization Notes](#formalization-notes)).
4. **Section 4 (Future Study)**: the Liang–Wong–Zhu theorem that the $1$-subdivision $T^*$ of a tree $T$ without degree-$2$ vertices is antimagic, and the open question asking whether $F^*$ is antimagic for every forest $F$ without degree-$2$ vertices or $K_2$ components.

## Formalization Notes

1. **Theorem 1.3 (`\label{thm:newresult}`, isolated-vertex condition)**: The statement of Theorem 1.3 in `main.tex` omits an explicit hypothesis on isolated vertices, though a forest containing two or more isolated vertices cannot be antimagic because every isolated vertex has vertex-sum $0$. In `Papers/arxiv_2307_16836/MainTheorem.lean`, `forest_isAntimagic_of_no_isolated_no_k2` treats forests with no isolated vertices, `theorem_newresult` adds the sharp hypothesis `{v : V | (F.neighborSet v).ncard = 0}.ncard ≤ 1` allowing at most one isolated vertex, and `not_isAntimagic_of_two_isolated` confirms necessity. (The open-question predicate `SubdivisionForestQuestion` in `Defs.lean` preserves the literal statement of the Section 4 Question without adding an isolated-vertex bound.)
2. **Section 3, Sub-case 2.2.1 (root-degree prose slip)**: In Sub-case 2.2.1 of `main.tex`, the parenthetical remark writes $\deg(w_1)=3$ where $w_2$ is the root of degree $\ge 3$ (the root $w_1 = u$ is the unique degree-$2$ vertex, while $w_2 \in V(T_2)$ has degree $\ge 3$ and uses a $C$-set when $\deg(w_2)=3$). In `Papers/arxiv_2307_16836/CaseAnalysis.lean`, `subcase_2_2_1_even_deg2_two_comp` implements the intended argument for `3 ≤ outDegree w₂` directly.

## Module Structure

- `Papers/arxiv_2307_16836/`: top-level umbrella module re-exporting all formalization modules for `arXiv:2307.16836`.
- `Papers/arxiv_2307_16836/Defs.lean`: Section 1, 2, and 4 definitions, examples, figures (`K_{3,3}` magic labeling, Example 2.2, Figure 7 zero-sum antimagic tree `fig7_isZeroSumLabeling_and_isAntimagicLabeling`), background theorems (`lemma_zerosum`, `corollary_part`, `proposition_even_tree_zeroSum_antimagic`, `tree_isAntimagic_of_ncard_degree_two_le_one`, `theorem_oneSubdivision_tree_antimagic`), and `SubdivisionForestQuestion`.
- `Papers/arxiv_2307_16836/CaseAnalysis.lean`: Section 3 component-tree helpers, root-identification pullback lemmas, and complete proofs of Sub-cases 1.1, 1.2, 2.1, 2.2.1, and 2.2.2 (`subcase_1_1_odd_no_deg2`, `subcase_1_2_odd_one_deg2`, `subcase_2_1_even_no_deg2`, `subcase_2_2_1_even_deg2_two_comp`, `subcase_2_2_2_even_deg2_three_plus_comp`).
- `Papers/arxiv_2307_16836/MainTheorem.lean`: Theorem 1.3 (`forest_isAntimagic_of_no_isolated_no_k2` and `theorem_newresult`), two-isolated-vertex non-antimagicness (`not_isAntimagic_of_two_isolated`), and concrete forest witnesses from Figures 8 and 10 (`fig8Forest_isAntimagic`, `fig10Forest_isAntimagic`).

### Supporting General Combinatorics Modules (`PaperLib/`)

- `PaperLib/Combinatorics/SimpleGraph/ZeroSumAntimagic/Partition.lean`: two-row matrix and elementary $A$-, $B$-, and $C$-set constructions, Kaplan–Lev–Roditty block partitions, and general zero-sum interval partitions modulo $k + 1$ and $k$.
- `PaperLib/Combinatorics/SimpleGraph/ZeroSumAntimagic/RootedLabeling.lean`: incoming parent edges, outgoing edge sets and out-degrees, zero-sum edge labelings on rooted trees and rooted forests, partition-to-labeling assembly lemmas, and root identification (`SimpleGraph.IsRootedForest.identifyRoots`) with pullback preserves-bijectivity and vertex-weight formulas.
- `PaperLib/Combinatorics/SimpleGraph/ZeroSumAntimagic/Trees.lean`: existence of zero-sum antimagic labelings on even-edge trees, the Kaplan–Lev–Roditty and Liang–Wong–Zhu antimagic tree theorem, and the Hartsfield–Ringel conjecture predicate (`SimpleGraph.HartsfieldRingelConjecture`).
- `PaperLib/Combinatorics/SimpleGraph/ZeroSumAntimagic/OneSubdivision.lean`: the $1$-subdivision operator `SimpleGraph.oneSubdivision` and the Liang–Wong–Zhu $1$-subdivision antimagicness theorem (`SimpleGraph.IsTree.isAntimagic_oneSubdivision_of_forall_degree_ne_two`).
