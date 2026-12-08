# Õptimal Fault-Tolerant Reachability Labeling in Planar Graphs (`arXiv:2307.07222`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization of the single-vertex fault-tolerant reachability labeling scheme for directed planar graphs by Shiri Chechik, Shay Mozes, and Oren Weimann (*"Õptimal Fault-Tolerant Reachability Labeling in Planar Graphs"*, `arXiv:2307.07222`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero megatheorem axioms.

## Overview

Every finite directed planar graph $G = (V, E)$ admits a universal single-vertex fault-tolerant reachability labeling scheme in which each vertex receives a bitstring label of polylogarithmic length $O((\log |V| + 2)^9)$ such that, given only the three labels of $(s, t, f)$, a single universal decoder decides whether $t$ is reachable from $s$ in $G \setminus \{f\}$ in polynomial time in the label bit-length (hence polylogarithmic time in $|V|$), both on a deterministic multi-tape Turing machine (`Papers.arxiv_2307_07222.exists_polylogFTReachabilityScheme`) and on a uniform Word RAM over `Basis.additive` at logarithmic word size (`Papers.arxiv_2307_07222.exists_polylogFTReachabilityScheme_wordRAM`).

## Source & Attribution

- **Title**: *Õptimal Fault-Tolerant Reachability Labeling in Planar Graphs*
- **Author(s)**: Shiri Chechik, Shay Mozes, Oren Weimann
- **Copyright**: Copyright © 2023 Shiri Chechik, Shay Mozes, Oren Weimann (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.07222 (`arXiv:2307.07222v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Theorem Correspondence (`main.tex`)

| Paper Section / Claim (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2307_07222.*`) | Module |
| :--- | :--- | :--- |
| Abstract & §1 "Our results" (`main.tex:92–94, 135`): $\tilde{O}(1)$-bit labels & $\tilde{O}(1)$ query time | `exists_polylogFTReachabilityScheme`, `exists_polylogFTReachabilityScheme_wordRAM`, `fullQuery_correct`, `encFullLabel_length_le`, `fullDecode_polyTime`, `fullDecode_wordRAM_polylogTime` | `Main.lean`, `FullLabel.lean`, `LabelEncoding.lean`, `QueryTime.lean` |
| §2 Preliminaries (`main.tex:153–159`): Thorup 3-layer slice reduction & dipath spanning tree | `thorupSliceDigraph_isDirectedPlanar`, `thorupSliceDigraph_exists_dipathSpanningTree`, `ftReachable_iff_thorupSlice_zero`, `ftReachable_iff_thorupSlice_succ`, `reachableIn_univ_iff_thorupSlice_zero`, `reachableIn_univ_iff_thorupSlice_succ` | `DipathTree.lean`, `ThorupLayering.lean` |
| §2 Preliminaries (`main.tex:160–205`): planar triangulation, balanced cycle separator & $O(\log n)$-depth decomposition tree $\mathcal{T}$ | `exists_planarTriangulation`, `fundamentalCycle_strict_sliceCover`, `exists_decompTree`, `DecompTree.depth_le_two_mul_log`, `DecompTree.exists_sepPaths`, `DecompTree.exists_bdrySubPaths` | `Triangulation.lean`, `CycleSides.lean`, `DualCotree.lean`, `DecompositionTree.lean`, `DecompSepPaths.lean`, `BdrySubPaths.lean` |
| §2 Preliminaries (`main.tex:206–217`): Thorup non-faulty reachability labeling | `thorupQuery_correct`, `thorupQuery_univ_correct`, `thorupQuery_interior_correct` | `DecompHierarchy.lean` |
| §3.1 When $f \notin Q$ & **Corollary 1** (`\label{cor:4.1}`, `main.tex:230–308`) | `cor41Query_correct`, `ftReachable_iff_fNotInQ`, `singleSliceDirQuery_correct`, `singleSliceQuery_correct`, `singleSliceQueryNoFault_correct` | `Cor41.lean`, `SingleSlice.lean` |
| §3.2 When $f \in Q$ & **Claim 1** (`\label{claim:z}`, `main.tex:309–357`) | `claim_z_no_alternating_four`, `claim_z_two_intervals`, `entryQuery_correct`, `ftReachable_iff_fInQ` | `ClaimZ.lean`, `EntryRecovery.lean`, `FinQ.lean` |
| §4.1 Auxiliary procedure, **Claim 2** (`\label{claim:HP}`, `main.tex:369–375`), **Claim 3** (`main.tex:380–385`), & nested-detour labeling (`main.tex:387–400`) | `claim_HP`, `claim_detour_noncrossing`, `isStrictlyLaminar_detourIntervals`, `length_nestedChain_le`, `laminarQuery_spec`, `auxQuery_correct`, `auxRevQuery_correct` | `SinglePathAux.lean` |
| §4.2 Secondary labeling (bypass & byway dominance, 4 cases, `main.tex:402–444`) | `maxBypass_dominates`, `minByway_dominates`, `secondaryQuery_correct` | `SinglePathLabeling.lean` |
| Joint non-vacuity witness on a 5-vertex directed planar graph | `witnessDigraph5`, `witnessDigraph5_isDirectedPlanar`, `witnessDigraph5_ftReachable_avoid_1`, `witnessDigraph5_not_ftReachable_avoid_2`, `witnessDigraph5_nonempty_dipathTree`, `witnessDigraph5_joint_witness` | `Main.lean` |

## Module Structure

- [`Papers/arxiv_2307_07222/`](Papers/arxiv_2307_07222/): Barrel module exporting the full formalization.
- [`Defs.lean`](Papers/arxiv_2307_07222/Defs.lean): Canonical carriers (`IsDirectedPlanar`, `ReachableIn`, `FTReachable`, `DirectedPath`, `firstReach`, `lastReach`, `PolylogFTReachabilityScheme`) and reachability splitting lemmas.
- [`SinglePathAux.lean`](Papers/arxiv_2307_07222/SinglePathAux.lean): Section 4.1 auxiliary data structure, strictly laminar detour chains, `claim_HP`, `claim_detour_noncrossing`, `auxQuery_correct`, reversed variant `auxRevQuery_correct`, and `counterexample_literal_L430`.
- [`SinglePathLabeling.lean`](Papers/arxiv_2307_07222/SinglePathLabeling.lean): Section 4.2 secondary labeling on a known dipath (`SinglePathEmbed`, `maxBypass_dominates`, `minByway_dominates`, `secondaryQuery_correct`).
- [`DipathTree.lean`](Papers/arxiv_2307_07222/DipathTree.lean): 3-layer BFS dipath spanning trees (`DipathSpanningTree`) and minor planarity transfer.
- [`ThorupLayering.lean`](Papers/arxiv_2307_07222/ThorupLayering.lean): Thorup's 3-layer slicing reduction (`thorupSliceDigraph`, `ftReachable_iff_thorupSlice_zero`, `ftReachable_iff_thorupSlice_succ`).
- [`Triangulation.lean`](Papers/arxiv_2307_07222/Triangulation.lean): Planar triangulation with Tutte convex straight-line drawing (`PlanarTriangulation`, `exists_planarTriangulation`, Euler face count, dual incidence).
- [`CycleSides.lean`](Papers/arxiv_2307_07222/CycleSides.lean): Fundamental-cycle slice covers, planar inside/outside face partitions (`facesIn`, `facesOut`), and Jordan separation.
- [`DualCotree.lean`](Papers/arxiv_2307_07222/DualCotree.lean): Balanced cycle separator via dual cotree weights.
- [`DecompositionTree.lean`](Papers/arxiv_2307_07222/DecompositionTree.lean): $O(\log n)$-depth binary recursive decomposition tree (`DecompTree`, `exists_decompTree`).
- [`DecompSepPaths.lean`](Papers/arxiv_2307_07222/DecompSepPaths.lean): Separator dipath families (`SepPathEntry`, `DecompTree.exists_sepPaths`) and unique vertex home pieces.
- [`BdrySubPaths.lean`](Papers/arxiv_2307_07222/BdrySubPaths.lean): $O(1)$ boundary subpaths per piece (`BdrySubPathEntry`, `DecompTree.exists_bdrySubPaths`).
- [`DecompHierarchy.lean`](Papers/arxiv_2307_07222/DecompHierarchy.lean): Piece hierarchy selection (`selectHsf_spec`) and Thorup's non-faulty reachability labeling (`ThorupLabel`, `thorupQuery_correct`).
- [`Cor41.lean`](Papers/arxiv_2307_07222/Cor41.lean): Section 3.1 Corollary 1 first-reachable labeling (`Cor41SLabel`, `Cor41FLabel`, `cor41Query_correct`).
- [`ClaimZ.lean`](Papers/arxiv_2307_07222/ClaimZ.lean): Section 3.2 Claim 1 alternating-four obstruction and 2-interval partition (`claim_z_no_alternating_four`, `claim_z_two_intervals`).
- [`EntryRecovery.lean`](Papers/arxiv_2307_07222/EntryRecovery.lean): Section 3.2 entry/exit candidate recovery (`EntrySLabel`, `EntryFLabel`, `entryQuery_correct`).
- [`FinQ.lean`](Papers/arxiv_2307_07222/FinQ.lean): Section 3.2 $f \in Q$ characterization (`ftReachable_iff_fInQ`) and secondary-label payload attachment.
- [`SingleSlice.lean`](Papers/arxiv_2307_07222/SingleSlice.lean): Combined single-slice bidirectional fault-tolerant labeling (`SingleSliceDirLabel`, `SingleSliceLabel`, `singleSliceQuery_correct`, size bounds).
- [`FullLabel.lean`](Papers/arxiv_2307_07222/FullLabel.lean): Multi-component and multi-slice assembly (`FullVertexLabel`, `fullLabel`, `fullQuery`, `fullQuery_correct`, `fullLabel_bounds`).
- [`LabelEncoding.lean`](Papers/arxiv_2307_07222/LabelEncoding.lean): Injective binary encoding `encFullLabel`, total polynomial-time decoder `decFullLabel`, universal `fullDecode`, and explicit `10 ^ 16 * (Nat.log 2 |V| + 2) ^ 9` bit-length bound (`encFullLabel_length_le`).
- [`QueryTimeAux.lean`](Papers/arxiv_2307_07222/QueryTimeAux.lean): Polynomial-time multi-tape TM computability for all constituent sub-queries (`secondaryQuery_polyTime`, `thorupQuery_polyTime`, `cor41Query_polyTime`, `entryQuery_polyTime`).
- [`QueryTime.lean`](Papers/arxiv_2307_07222/QueryTime.lean): End-to-end multi-tape TM polynomial-time query bound (`fullDecode_polyTime`) and uniform Word RAM simulation (`fullDecode_wordRAM_polylogTime`).
- [`Main.lean`](Papers/arxiv_2307_07222/Main.lean): Top-level theorem packaging (`exists_polylogFTReachabilityScheme`, `exists_polylogFTReachabilityScheme_wordRAM`) and concrete 5-vertex planar joint witness (`witnessDigraph5_joint_witness`).

## Upstream Libraries Reused

- **`Mathlib`**: `SimpleGraph`, `SimpleGraph.Walk`, `SimpleGraph.IsTree`, `Relation.ReflTransGen`, `Fintype`, `Finset`, `Nat.log`, `Nat.size`, `Complex` plane geometry.
- **`TauCeti`**: `TauCeti.Digraph`, `TauCeti.Digraph.induce`, `TauCeti.Digraph.toSimpleGraphInclusive`, `TauCeti.ArrowWalk`.
- **`PaperLib`**: `SimpleGraph.IsTopologicallyPlanar`, `SimpleGraph.IsKuratowskiPlanar`, `SimpleGraph.isTopologicallyPlanar_iff_isKuratowskiPlanar` (`PaperLib.Combinatorics.StructuralDecomposition.PlanarColoring`), `SimpleGraph.isKuratowskiPlanar_triangularDipyramidGraph` (`PaperLib.Combinatorics.FrameworkGlobalRigidity.SphereTriangulation`), planar convex drawings (`PaperLib.Topology.JordanCurve.PlanarGraph.*`).
- **`Cslib` & `CslibFrontier`**: `Turing.MultiTapeTM.ComputableInPolyTime`, `Turing.MultiTapeTM.Decoder`, `Turing.MultiTapeTM.encNat`, `encPair`, `encList`, `encOption`, `encBits`, `Cslib.PolynomiallyBounded`, and `Cslib.WordRAM.UniformDecidableInTimeLogWord` / `uniformDecidableInTimeLogWord_of_decidableInTimeAndSpace`.

## Formalization Notes

- **Reversed auxiliary condition in Section 4.2 (`main.tex:430`, `arXiv:2307.07222`)**: When introducing the reversed auxiliary procedure for the case $b < f$, the text at `main.tex:430` states condition (1) as *"there exists a $u$-to-$v$ path in $G$ that does not touch $P$ before $v$"* (carrying over the phrasing from the forward procedure at `main.tex:367`) rather than *"does not touch $P$ after $u$"*. Under the literal wording *"before $v$"*, the resulting reversed auxiliary graph $H_P$ does not compute the earliest vertex reachable from $b$ via a path avoiding vertices $\ge f$ on $P$: `Papers.arxiv_2307_07222.counterexample_literal_L430` in `SinglePathAux.lean` constructs an explicit 4-vertex planar directed graph on a dipath $P$ demonstrating that the literal condition fails, while `Papers.arxiv_2307_07222.auxRevQuery_correct` formalizes the symmetric condition (*"does not touch $P$ after $u$"*, formalized as `IsDetourRev`) and establishes all downstream Section 4.2 and Section 3 results unconditionally.
