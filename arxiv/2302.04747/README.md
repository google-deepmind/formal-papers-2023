# An $O(\log k)$-Approximation for Directed Steiner Tree in Planar Graphs (`arXiv:2302.04747`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Zachary Friggstad and Ramin Mousavi, *"An $O(\log k)$-Approximation for Directed Steiner Tree in Planar Graphs"* (`arXiv:2302.04747v1`).

All 14 compiled definitions, lemmas, theorems, corollaries, and Algorithm 1 of `main.tex` — together with the node-weighted planar DST and MR-DST extensions from the Abstract and Section 1, an unconditional proof of Thorup's three-path planar separator (Theorem 3), and end-to-end deterministic multi-tape Turing machine polynomial-time certificates under `Turing.MultiTapeTM.ComputableInPolyTime` — are formalized inside `namespace Papers.arxiv_2302_04747` with zero `sorry` and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *An $O(\log k)$-Approximation for Directed Steiner Tree in Planar Graphs*
- **Author(s)**: Zachary Friggstad, Ramin Mousavi
- **Copyright**: Copyright © 2023 Zachary Friggstad, Ramin Mousavi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.04747 (`arXiv:2302.04747v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Results

Every compiled statement in `main.tex` (up to `\end{document}`, excluding commented-out draft text) is formalized under `namespace Papers.arxiv_2302_04747`:

| Paper Item (`main.tex`) | Mathematical Statement | Lean Declaration(s) |
| :--- | :--- | :--- |
| **Theorem 1** (Section 1) | Polynomial-time $O(\log k)$-approximation for planar Directed Steiner Tree | `Papers.arxiv_2302_04747.planar_dst_approximation`, `Papers.arxiv_2302_04747.planar_dst_approximation_logb`, `Papers.arxiv_2302_04747.computableInPolyTime_planar_dst_approx`, `Papers.arxiv_2302_04747.computableInPolyTime_planar_dst_approx_logb` |
| **Node-Weighted Planar DST** (Abstract & Section 1) | Polynomial-time $O(\log k)$-approximation for node-weighted planar DST | `Papers.arxiv_2302_04747.planar_nodeWeighted_dst_approximation`, `Papers.arxiv_2302_04747.computableInPolyTime_planar_nodeWeighted_dst_approx` |
| **Theorem 2** (Section 1) | Polynomial-time $O(R + \log k)$-approximation for Multi-Rooted planar DST | `Papers.arxiv_2302_04747.planar_mrdst_approximation`, `Papers.arxiv_2302_04747.planar_mrdst_approximation_logb`, `Papers.arxiv_2302_04747.computableInPolyTime_planar_mrdst_approx`, `Papers.arxiv_2302_04747.computableInPolyTime_planar_mrdst_approx_logb` |
| **Node-Weighted Planar MR-DST** (Abstract & Section 1) | Polynomial-time $O(R + \log k)$-approximation for node-weighted planar MR-DST | `Papers.arxiv_2302_04747.planar_nodeWeighted_mrdst_approximation`, `Papers.arxiv_2302_04747.computableInPolyTime_planar_nodeWeighted_mrdst_approx` |
| **Theorem 3** (Section 2) | Thorup's balanced three-path planar separator relative to a spanning tree $T$ (existential; see Formalization Notes) | `Papers.arxiv_2302_04747.thorup_planar_separator` |
| **Corollary 4** (Section 2) | Directed planar separator via at most 3 shortest paths from $r$ (existential and polynomial-time) | `Papers.arxiv_2302_04747.directed_separator`, `Papers.arxiv_2302_04747.findDirectedSeparator_spec`, `Papers.arxiv_2302_04747.computableInPolyTime_findDirectedSeparator`, `Papers.arxiv_2302_04747.findSingleRootSep_spec` |
| **Lemma 5** (Section 2 & Appendix A) | Distance-scaling reduction to positive integer costs with $O(k \cdot n / \varepsilon)$ shortest paths | `Papers.arxiv_2302_04747.poly_bounded_distances`, `Papers.arxiv_2302_04747.scaleMRDSTInstance_spec` |
| **Definition 6** (Section 3) | Induced single-rooted planar DST subinstances after contracting separator $S$ | `Papers.arxiv_2302_04747.DSTInstance.inducedSubinstance` |
| **Lemma 7** (Section 3) | Merging subinstance solutions with separator paths preserves feasibility and cost | `Papers.arxiv_2302_04747.merged_solution_single_root`, `Papers.arxiv_2302_04747.buildSubInsts_merge_spec` |
| **Algorithm 1** (Section 3.2) | Recursive planar DST and MR-DST approximation algorithm | `Papers.arxiv_2302_04747.dstAlg`, `Papers.arxiv_2302_04747.mrdstAlg`, `Papers.arxiv_2302_04747.algo1Scheme`, `Papers.arxiv_2302_04747.planarDSTApproxMask`, `Papers.arxiv_2302_04747.planarMRDSTApproxMask` |
| **Lemma 8** (Section 3.3) | Single-rooted cost $(6\ell + 1) \cdot \mathrm{opt}$ and $O(k \cdot \mathrm{est}^2)$ recursive calls | `Papers.arxiv_2302_04747.dstAlg_cost_and_calls`, `Papers.arxiv_2302_04747.algo1Scheme_approx_single` |
| **Definition 9** (Section 4) | Multi-rooted partial arborescence with vertex-disjoint shortest-path components | `Papers.arxiv_2302_04747.MultiRootedPartialArborescence` |
| **Definition 10** (Section 4) | Induced multi-rooted planar MR-DST subinstances after contracting separator $S$ | `Papers.arxiv_2302_04747.MRDSTInstance.inducedSubinstance` |
| **Lemma 11** (Section 4) | Merging multi-rooted subinstance solutions with separator paths | `Papers.arxiv_2302_04747.merged_solution_multi_root`, `Papers.arxiv_2302_04747.buildSubInsts_merge_spec` |
| **Lemma 12** (Section 4) | Multi-rooted directed planar separator: $\le 4$ paths, $\le k/2$ terminals, $\sum R_i \le R + 1$ | `Papers.arxiv_2302_04747.multiRooted_structured_separator_core`, `Papers.arxiv_2302_04747.multiRooted_structured_separator`, `Papers.arxiv_2302_04747.findMultiRootSep_spec` |
| **Lemma 13** (Section 4) | Multi-rooted cost $(8(R + \ell) + 1) \cdot \mathrm{opt}$ and $O(k \cdot \mathrm{est}^2)$ recursive calls | `Papers.arxiv_2302_04747.mrdstAlg_cost_and_calls`, `Papers.arxiv_2302_04747.algo1Scheme_approx_multi` |
| **Joint Non-Vacuity Witnesses** | Concrete genus-zero planar digraphs inhabiting all main-theorem hypotheses | `Papers.arxiv_2302_04747.witnessDST_joint_nonvacuous`, `Papers.arxiv_2302_04747.witnessMRDST_joint_nonvacuous`, `Papers.arxiv_2302_04747.witnessNodeWeighted_joint_nonvacuous`, `Papers.arxiv_2302_04747.witnessNatDST_joint_nonvacuous`, `Papers.arxiv_2302_04747.witnessNatMRDST_joint_nonvacuous`, `Papers.arxiv_2302_04747.witnessNatNodeWeighted_joint_nonvacuous` |

## Upstream Libraries and Carriers Used

This formalization builds directly on canonical upstream carriers from `Mathlib`, `Cslib`, and `CslibFrontier` (with zero duplicated graph, planarity, or complexity-theory foundations):

- **Directed multigraphs & topological planarity (`Cslib`, `CslibFrontier`)**:
  - `Cslib.Complexity.Graph` (`Cslib.Complexity.Graph.Basic`) as the underlying graph carrier.
  - `Cslib.Complexity.Graph.PolygonalDrawing.IsEmbedding` (`CslibFrontier.Computability.Complexity.Problems.Graph.PlanarEmbedding`) and genus-zero rotation-system equivalence (`CslibFrontier.Computability.Complexity.Problems.Graph.RotationSystem.{Basic,Certificate,Euler,Equiv,Surgery}`) for topological planarity and edge deletion/contraction closure.
- **Deterministic polynomial-time complexity (`CslibFrontier`)**:
  - `Turing.MultiTapeTM.ComputableInPolyTime`, framed tuple/list/binary encodings (`encNat`, `encUnary`, `encBool`, `encPair`, `encList`, `encOption`, `encGraph`, `enc_structure`), and the `polytime` tactic (`CslibFrontier.Computability.Machines.Turing.MultiTape.*`, `CslibFrontier.Tactic.PolyTime`).
  - Explicit-stack recursion and polynomial-time certification (`Cslib.Algorithms.StackRecursion.Scheme`, `Scheme.certificate_le`, `Cslib.GenericRAM.NativeCertificate.polyTime`, `Cslib.Complexity.PolyBounded`).

## Module Structure

- `Papers/arxiv_2302_04747/`: Root export module re-exporting all 24 submodules.
- `Papers/arxiv_2302_04747/Defs.lean`: Valid directed multigraphs, topological planarity (`IsPlanar`), directed walks/paths, arborescences, `DSTInstance`, `MRDSTInstance`, `NodeWeightedMRDSTInstance`, and the planarity-preserving node-weighted to edge-weighted reduction.
- `Papers/arxiv_2302_04747/PlanarMinor.lean`, `PlanarTriangulation.lean`, `PlanarSeparator.lean`: Planarity preservation under edge deletion/contraction and vertex-splitting, triangulation, and the unconditional proof of Thorup's three-path planar separator (**Theorem 3**).
- `Papers/arxiv_2302_04747/DirectedSeparator.lean`: Shortest-path arborescences, the directed separator (**Corollary 4**), and `MultiRootedPartialArborescence` (**Definition 9**).
- `Papers/arxiv_2302_04747/MultiRootedSeparator.lean`, `Subinstances.lean`: Spanning-tree extension, induced subinstances (**Definitions 6 & 10**), solution merging (**Lemmas 7 & 11**), and the multi-rooted structured planar separator (**Lemma 12**).
- `Papers/arxiv_2302_04747/DistanceScaling.lean`, `Preprocessing.lean`: Distance-scaling reduction (**Lemma 5**) and distance-bound pruning (`MRDSTInstance.pruneByDist`).
- `Papers/arxiv_2302_04747/Algorithm.lean`: Mathematical formalization of **Algorithm 1**, **Lemmas 8 & 13**, edge-weighted **Theorems 1 & 2**, and node-weighted planar DST & MR-DST.
- `Papers/arxiv_2302_04747/ComputableBase.lean`, `ComputableBFS.lean`, `ComputableTrace.lean`, `ComputableComps.lean`, `ComputableScale.lean`, `ComputableSep.lean`, `ComputableKruskal.lean`, `ComputableMerge.lean`, `ComputableMultiSepCore.lean`, `ComputableMultiSep.lean`: Computable polynomial-time primitives for Dijkstra/BFS shortest paths, separator enumeration, distance scaling, weak components, Kruskal spanning-tree extension, and single- and multi-rooted structured separators.
- `Papers/arxiv_2302_04747/PolyTimeRec.lean`, `PolyTimeApprox.lean`, `PolyTime.lean`: Explicit-stack encoding of Algorithm 1 (`algo1Scheme`), polynomial call-count and stack-frame bounds, approximation analysis, and end-to-end `Turing.MultiTapeTM.ComputableInPolyTime` certificates for edge-weighted and node-weighted planar DST and MR-DST.
- `Papers/arxiv_2302_04747/Witnesses.lean`: Concrete genus-zero planar digraph witnesses (verified via `RotationCertificate.verifyGenusZero`) establishing joint-hypothesis non-vacuity for all main mathematical and polynomial-time theorems.

## Formalization Notes

- **Thorup's planar separator (Theorem 3)**: `Papers.arxiv_2302_04747.thorup_planar_separator` formalizes the existential three-path planar separator of Theorem 3 without its linear-time complexity bound. Polynomial-time constructibility for the paper's algorithms is proved directly via `Papers.arxiv_2302_04747.findDirectedSeparator` (`computableInPolyTime_findDirectedSeparator`, `findDirectedSeparator_spec`) for Corollary 4 (and via `findMultiRootSep` for Lemma 12), yielding end-to-end deterministic polynomial-time certificates for Theorems 1 and 2.
- **Positive integer costs in distance scaling (Lemma 5 / Appendix A)**: In `main.tex` (Appendix A), edge costs are rounded via $\lceil c_e \cdot n / (\varepsilon \Delta) \rceil$, which maps zero-cost edges to $0$. Our formalization uses $\lfloor c_e \cdot n' / (\varepsilon \Delta) \rfloor + 1 \ge 1$, preserving the exact additive-one bound $c_e \cdot n' / (\varepsilon \Delta) \le c'_e \le c_e \cdot n' / (\varepsilon \Delta) + 1$ while ensuring strictly positive integer costs $c'_e \ge 1$ on every edge (including $c_e = 0$), so Lemma 5 holds verbatim.
- **Empty-terminal components in Algorithm 1**: Components $C_i$ of $G - S$ containing no terminals ($C_i \cap X = \emptyset$) require no recursive subcalls and contribute $\emptyset$ to the merged solution, matching the recursion analysis for components with $|X_i| \ge 1$.
- **Node-weighted planar DST and MR-DST**: Because standard node-splitting can break planarity, we formalize the exact graph-preserving reduction assigning each directed edge $(u, v)$ weight $0$ if $v \in R \cup X$ and $\mathrm{nodeCost}(v)$ otherwise on the identical planar graph $G$. Since minimal feasible solutions are branchings (every vertex has in-degree at most $1$), this preserves planarity and exact optimal cost.
- **Polynomial-time model**: The `ComputableInPolyTime` theorems formalize the complete end-to-end algorithm on binary-encoded natural-number edge and node costs (`NatMRDSTInstance`, `NatNodeWeightedMRDSTInstance`), choosing $\varepsilon = 1/2$ to obtain explicit deterministic polynomial-time approximation ratios $\tfrac{3}{2}(6 \lceil \log_2 k \rceil + 1) \le 9 \log_2 k + \tfrac{21}{2}$ (Theorem 1) and $\tfrac{3}{2}(8(R + \lceil \log_2 k \rceil) + 1) \le 12 R + 12 \log_2 k + \tfrac{27}{2}$ (Theorem 2).
