# Longest Common Subsequence with Gap Constraints (`arXiv:2304.05270`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Duncan Adamson, Maria Kosche, Tore Koß, Florin Manea, and
Stefan Siemer, *"Longest Common Subsequence with Gap Constraints"* (`arXiv:2304.05270`), using
the standard-basis unit-cost Word-RAM model (`Cslib.WordRAM`) and `Cslib`'s longest common
subsequence length (`Cslib.Algorithms.Lean.EditDistance.lcsLength`).

All definitions, lemmas, and theorems live in `namespace Papers.arxiv_2304_05270`, re-exported
by `Papers/arxiv_2304_05270/`. Every compiled original result of `arXiv:2304.05270` is
proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`),
with zero `sorry`s, zero megatheorem axioms, and concrete non-degenerate joint non-vacuity
witnesses for every main theorem.

## Source & Attribution

- **Title**: *Longest Common Subsequence with Gap Constraints*
- **Author(s)**: Duncan Adamson, Maria Kosche, Tore Koß, Florin Manea, Stefan Siemer
- **Copyright**: Copyright © 2023 Duncan Adamson, Maria Kosche, Tore Koß, Florin Manea, Stefan Siemer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.05270v1 (`arXiv:2304.05270v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Proof Strategy for Theorem 5 (`thm:lcs_b`)

In Section 4 (`main.tex:508-529`), the source preprint cites the SODA 2021 alignment oracle of
Charalampopoulos et al. (`thm:oracle`, `main.tex:508-511`) as an external black box to obtain an
`O(N B^{o(1)})` algorithm for `LCS-BR` (`thm:lcs_b`, `main.tex:526-529`). Rather than assuming
`thm:oracle` as an axiom, this formalization proves Theorem 5 (`thm:lcs_b`) unconditionally under
standard Lean axioms by implementing a self-contained `O(N (log₂ B + 1))` Word-RAM algorithm
(`lcsBRProgram`) built from Tiskin's seaweed combing (`Seaweed.lean`) and monotone-minima search
on the resulting Monge/quadrangle-inequality matrix (`LCSBRMonge.lean`, `LCSBRTwoPtr.lean`,
`LCSBRBlock.lean`, `LCSBR.lean`), together with the explicit asymptotic bound
`lcsBR_log_subpolynomial` showing `O(N (log₂ B + 1)) ⊆ O(N B^ε)` for every `ε > 0`.

## Paper-to-Lean Mapping

All Lean identifiers below are in `namespace Papers.arxiv_2304_05270`. Throughout, `m = |v|`,
`n = |w|`, and `N = m * n`.

| Source item (`main.tex`) | Lean module(s) | Main Lean declaration(s) | Summary |
| :--- | :--- | :--- | :--- |
| Section 2 definitions (`sec:prel`, `main.tex:200-270`) | `Defs.lean` | `GapConstraint`, `IsGCSubseq`, `lcsMCLength`, `IsIncreasingGC`, `IsConstantGC`, `IsSynchronizedGC`, `IsPartitionSynchronizedGC`, `lcsAlphaRLength`, `lcsAlphaLLength`, `lcsAlphaLength`, `lcsBRLength`, `lcsMCLength_trivial_eq_lcsLength`, `defs_nonvacuity_witness` | All gap-constrained LCS definitions and equivalence of trivial constraints with `lcsLength`. |
| Synchronized tuple example (`main.tex:224`) | `Defs.lean` | `synchronizedGC_paper_example` | Verification that `[(0,5),(0,1),(0,2),(0,3),(0,1),(0,5),(0,3),(0,4)]` is synchronized. |
| Lemma 1 (`lem:specc`, `main.tex:291-293`) | `LCSMCModel.lean`, `LCSMCKernels.lean`, `LCSMC.lean` | `lcsmcProgram`, `computesInTime_lcsmcProgram`, `uniformComputableInTime_lcsMCLength`, `uniformComputableInTime_lcsMCLength_pos`, `lcsmc_nonvacuity_witness` | `LCS-MC` solved in `O((N + m + n + 1)(k + 1))` time unconditionally and `O(Nk)` time for `m, n, k ≥ 1` via 2D sliding-window sums `A, B`. |
| Lemma 2 (`lem:2DSegmentTrees`, `main.tex:311-317`) | `SegTree2D.lean` | `segQueryVal`, `segUpdateTable`, `seg2DUpdateCode`, `exec_seg2DUpdate`, `seg2DQueryCode`, `exec_seg2DQuery`, `segTree2D_leafOnlyQuery_counterexample` | 2D range-max-update / point-query segment tree with `O(log m log n)` update and repaired `O(log m log n)` query, plus counterexample to the leaf-only `O(log m)` query bound (see Formalization Notes). |
| Lemma 3 (`lem:inc`, `main.tex:343-345`) | `LCSMCInc.lean` | `lcsmcIncProgram`, `computesInTime_lcsmcIncProgram`, `uniformComputableInTime_lcsMCInc`, `uniformComputableInTime_lcsMCInc_pos`, `lcsmcInc_nonvacuity_witness` | `LCS-MC-INC` solved in `O(m n (log m + 1)(log n + 1) + m + 1)` and `O(N log² N)` time (`N ≥ 2`). |
| Theorem 1 (`main.tex:368-370`) | `LCSMCInc.lean` | `theorem_1_lcsmc_and_lcsmcInc` | Combined Word-RAM statement of Lemma 1 (`LCS-MC` in `O(Nk)`) and Lemma 3 (`LCS-MC-INC` in `O(N log² N)`). |
| Lemma 4 (`lem:maxdeq`, `main.tex:378-391`) | `MaxDeque1D.lean`, `MaxDeque2DKernels.lean`, `MaxDeque.lean` | `MonotoneDeq`, `maxDeq2DCode`, `exec_maxDeq2D` | 2D sliding-window maximum deque executing the row-major recurrence for any `O(1)` predicate `Ψ` in `O(N)` amortized Word-RAM time. |
| Theorem 2 (`main.tex:393-395`) | `MaxDeque.lean` | `lcs1CProgram`, `computesInTime_lcs1CProgram`, `uniformComputableInTime_lcs1C`, `uniformComputableInTime_lcs1C_pos`, `lcs1C_nonvacuity_witness` | `LCS-1C` solved in `O(N)` time (`≤ 262 * N` instructions for `m, n ≥ 1`). |
| Theorem 3 (`thm:sync`, `main.tex:404-406`) | `LCSSyncModel.lean`, `LCSSyncPhaseA.lean`, `LCSSyncKernels.lean`, `LCSSync.lean` | `lcsSyncProgram`, `computesInTime_lcsSyncProgram`, `uniformComputableInTime_lcsSync`, `uniformComputableInTime_lcsSync_pos`, `lcsSync_nonvacuity_witness` | `LCS-O(1)C-SYNC` solved in `O(h N)` time (`≤ 800 * h * N` for `m ≥ 2`), linear in the number `h` of distinct constraints. |
| Partition-synchronized generalization (`main.tex:407`) | `LCSPartSync.lean` | `LCSPartSyncInstance`, `lcsPartSyncProgram`, `computesInTime_lcsPartSyncProgram`, `uniformComputableInTime_lcsPartSync`, `uniformComputableInTime_lcsPartSync_pos`, `lcsPartSync_nonvacuity_witness` | Extension of Theorem 3 to any `h`-class partition-synchronized constraint tuple in `O(h N)` time. |
| Section 3.3 `LCS-ΣR` & `LCS-ΣL` (`sec:alphc`, `main.tex:493-497`) | `SquareSparse2D.lean`, `LCSAlphaModel.lean`, `LCSAlphaRSparse.lean`, `LCSAlphaRDeq.lean`, `LCSAlphaOneSide.lean` | `lcsAlphaRProgram`, `uniformComputableInTime_lcsAlphaR`, `uniformComputableInTime_lcsAlphaR_pos`, `lcsAlphaLProgram`, `uniformComputableInTime_lcsAlphaL`, `uniformComputableInTime_lcsAlphaL_pos`, `lcsAlphaR_nonvacuity_witness`, `lcsAlphaL_nonvacuity_witness` | `LCS-ΣR` and `LCS-ΣL` solved in `O(N min(log N + 1, σ))` time, combining both the 2D max-deque (`O(N σ)`) and dynamic 2D square sparse-table (`O(N log N)`) approaches. |
| Section 3.3 `LCS-Σ` (`sec:alphc`, `main.tex:493-497`) | `LCSAlphaTwoSparse.lean`, `LCSAlphaTwoDeqStep.lean`, `LCSAlphaTwoDeq.lean`, `LCSAlpha.lean` | `lcsAlphaProgram`, `computesInTime_lcsAlphaProgram`, `uniformComputableInTime_lcsAlpha`, `uniformComputableInTime_lcsAlpha_pos`, `lcsAlpha_nonvacuity_witness` | `LCS-Σ` solved in `O(N σ min(log N + 1, σ))` time, combining both the `O(N σ²)` deque and `O(N σ log N)` dynamic 2D sparse-table algorithms. |
| Section 4 `2B`-block covering (`sec:bwin`, `main.tex:516-518`) | `Seaweed.lean`, `LCSBRTwoPtr.lean` | `brOverlapBlock`, `lcsBRLength_eq_sup_overlapBlocks`, `lcsBRLength_eq_sup_block_factors` | Reduction of `LCS-BR` to overlapping `2B`-length blocks covering every `B`-factor pair. |
| Theorem 5 (`thm:lcs_b`, `main.tex:526-529`) | `Seaweed.lean`, `LCSBRKernels.lean`, `LCSBRMonge.lean`, `LCSBRTwoPtr.lean`, `LCSBRBlock.lean`, `LCSBR.lean` | `lcsBRProgram`, `computesInTime_lcsBRProgram`, `uniformComputableInTime_lcsBR`, `uniformComputableInTime_lcsBR_pos`, `lcsBR_log_subpolynomial`, `lcsBR_nonvacuity_witness` | Unconditional `O(N (log₂ B + 1))` Word-RAM algorithm for `LCS-BR` (hence `O(N B^ε)` for every `ε > 0`, establishing `O(N B^{o(1)})`). |
| Section 4 `O(N)` `1/3`-approximation (`main.tex:531-533`) | `Seaweed.lean`, `LCSBRSweep.lean` | `lcsBRLength_overlap_approx_three`, `lcsBRLength_disjoint_approx_three`, `lcsBRApproxProgram`, `computesInTime_lcsBRApproxProgram`, `uniformComputableInTime_lcsBRApprox`, `lcsBRApprox_nonvacuity_witness` | Both the overlapping-block `1/3`-approximation sandwich (`main.tex:533` verbatim) and an `O(N)` Word-RAM `1/3`-approximation algorithm via disjoint `B`-blocks. |

## Formalization Notes

- **Lemma 2 (`lem:2DSegmentTrees`, `main.tex:311-317`, `arXiv:2304.05270`)**:
  The statement of Lemma 2 lists `O(log n log m)` time for range-maximum updates and `O(log m)`
  time for point queries on a 2D segment tree. In a standard 2D segment tree where each
  `update(i', i'', j', j'', x)` updates only the `O(log m log n)` canonical outer/inner node
  pairs (without propagating values down to outer leaves), a point query that inspects only the
  outer leaf corresponding to row `i` (running in `O(log n)` or `O(log m)` time) can miss
  updates stored at internal outer-tree ancestors. We prove this concretely on a `2 × 2` grid in
  `Papers.arxiv_2304_05270.segTree2D_leafOnlyQuery_counterexample` (`SegTree2D.lean`): after
  `update([0, 2) × [0, 2), 1)`, the exact query returns `1` on every cell while the leaf-only
  outer query returns `0`. Traversing all `O(log m)` outer ancestors and all `O(log n)` inner
  ancestors restores exactness in `O(log m log n)` query time (`exec_seg2DQuery`), and because
  Lemma 3 (`lem:inc`, `main.tex:343-345`) already performs an `O(log m log n)` update at every
  grid cell, the downstream `O(N log² N)` bound of Lemma 3 and Theorem 1 holds unchanged.

## Upstream Declarations Reused

This formalization builds directly on the following upstream `CslibFrontier` / `Cslib` modules
(in addition to `Mathlib`):

- `CslibFrontier.Algorithms.Lean.EditDistance.LCS`: `Cslib.Algorithms.Lean.EditDistance.lcsLength`
  and its specification lemmas (`isGreatest_lcsLength`, `lcsLength_le_left`,
  `length_le_lcsLength`, `lcsLength_nil_left`, `lcsLength_nil_right`).
- `CslibFrontier.Computability.WordRAM.{Allocation,CountingLoop,Function,Heap,InputArray,Notation,Subroutine}`
  and `CslibFrontier.Computability.WordRAM.SymbolicExec.Call`: `Cslib.WordRAM` standard-basis
  programs (`Program`, `Code`, `ExecWithin`, `Executes`, `Program.ComputesInTime`,
  `UniformComputableInTime`, `InputFits`, `InputAdmissible`, `Fits`, `Block`, `Modifies`,
  `Data`, `ram[...]`, `wram_exec`).

## Module Organization

- `RAMUtil.lean`: Shared Word-RAM array/matrix/3D-tensor memory framing and encoding helpers.
- `Defs.lean`: Section 2 definitions and combinatorial properties.
- `LCSMCModel.lean`, `LCSMCKernels.lean`, `LCSMC.lean`: Lemma 1 (`LCS-MC`).
- `SegTree2D.lean`, `LCSMCInc.lean`: Lemma 2, Lemma 3, and Theorem 1 (`LCS-MC-INC`).
- `MaxDeque1D.lean`, `MaxDeque2DKernels.lean`, `MaxDeque.lean`: Lemma 4 and Theorem 2 (`LCS-1C`).
- `LCSSyncModel.lean`, `LCSSyncPhaseA.lean`, `LCSSyncKernels.lean`, `LCSSync.lean`,
  `LCSPartSync.lean`: Theorem 3 (`LCS-O(1)C-SYNC`) and partition-synchronized generalization.
- `SquareSparse2D.lean`, `LCSAlphaModel.lean`, `LCSAlphaRSparse.lean`, `LCSAlphaTwoSparse.lean`,
  `LCSAlphaRDeq.lean`, `LCSAlphaTwoDeqStep.lean`, `LCSAlphaTwoDeq.lean`, `LCSAlphaOneSide.lean`,
  `LCSAlpha.lean`: Section 3.3 (`LCS-ΣR`, `LCS-ΣL`, `LCS-Σ`).
- `Seaweed.lean`, `LCSBRKernels.lean`, `LCSBRMonge.lean`, `LCSBRTwoPtr.lean`, `LCSBRBlock.lean`,
  `LCSBRSweep.lean`, `LCSBR.lean`: Section 4 (`LCS-BR` exact `O(N log B) ⊆ O(N B^{o(1)})`
  algorithm and `O(N)` `1/3`-approximation).
