# Linear-Time Computation of Generalized Minimal Absent Words for Multiple Strings (`arXiv:2307.01967`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Kouta Okabe, Takuya Mieno, Yuto Nakashima, Shunsuke Inenaga,
and Hideo Bannai, *"Linear-time computation of generalized minimal absent words for multiple
strings"* (`arXiv:2307.01967`).

All declarations live in `namespace Papers.arxiv_2307_01967`, exported by
`Papers/arxiv_2307_01967/`, and are proved under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s and zero megatheorem axioms.

**Scope summary:** Every compiled definition, example, and valid algorithmic theorem of
`arXiv:2307.01967` — **Definition 1**, **Introduction example**, **Example 1**, **Theorem 1**
(linear-time multi-string edge-sorted DAWG construction), **Lemma 1** (`B = 10`), **Lemma 2**
(`B = 11`), **Theorem 2** (`k = 2`), **Corollary 1** (intersection, symmetric difference, union),
and **Theorem 3** in both regimes with at most one zero bit (`B = 1^k` and `z = 1`) — is proved
unconditionally in the uniform deterministic width-blind Word-RAM model (`Cslib.WordRAM`). For
general nonzero bit vectors with `z ≥ 2` zero bits, the paper's Section 6 united-skip-link
algorithm (`main.tex:826-856`) is disproved unconditionally (`section6_algorithm_not_linear`), and
the claimed general-`B` bound of **Theorem 3** (`main.tex:858-863`) is conditionally refuted under
the Word-RAM Orthogonal Vectors Hypothesis (`theorem3_general_refutes_WordRAMOVH`).

## Source & Attribution

- **Title**: *Linear-time computation of generalized minimal absent words for multiple strings*
- **Author(s)**: Kouta Okabe, Takuya Mieno, Yuto Nakashima, Shunsuke Inenaga, Hideo Bannai
- **Copyright**: Copyright © 2023 Kouta Okabe, Takuya Mieno, Yuto Nakashima, Shunsuke Inenaga, Hideo Bannai (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.01967 (`arXiv:2307.01967`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

During formalization of `arXiv:2307.01967`, three statement and pseudocode discrepancies in the
compiled source were identified and verified by compiling Lean theorems under standard Lean axioms:

1. **Algorithm 1 for `B = 10` (`main.tex:595, 603-630`, `arXiv:2307.01967`) — repaired, Lemma 1
   proved unconditionally**:
   In `main.tex:595`, the skip list `schar(u)` is defined as `{b | Label(ub) = #_1}`, which is
   disjoint from `{b | Label(ub) = #_1#_2}` checked at line 7 of Algorithm 1 (`main.tex:617`);
   moreover `Char(au)` need not be a subset of `schar(u)`, so literal Algorithm 1 (which omits a
   `b̂ ≺ b` advance branch) can both miss Case (1) MAWs and stall on `b̂ ≺ b`. These two facts are
   certified by `Papers.arxiv_2307_01967.literal_algo1_line7_unreachable` and
   `Papers.arxiv_2307_01967.literal_algo1_counterexample` (`TwoStringTheory.lean`). Scanning
   `Char(au)` directly for Case (1) (`MawCase1Prog.lean`) and computing `schar(u) \ Char(au)` via
   the standard two-pointer sorted set-difference with all three comparison branches (`b̂ < b`,
   `b̂ = b`, `b̂ > b`, proved in `TwoStringTheory.lean` and `MawDiffLoopProg.lean`) yields an
   `O((c + 1) n + |MAW(𝒮_{10})|)`-time, `O(n)`-space Word-RAM algorithm establishing the exact
   statement of **Lemma 1** (`Papers.arxiv_2307_01967.lemma1_maw_B10`).

2. **Algorithm 2 substitution for `B = 11` (`main.tex:758-761`, `arXiv:2307.01967`) — repaired,
   Lemma 2, Theorem 2, and Corollary 1 proved unconditionally**:
   When `Label(au) = #_1#_2`, an outgoing edge `b ∈ Char(au)` can satisfy `Label(ub) = #_1` rather
   than `Label(ub) = #_1#_2`, so `Char(au) ⊆ schar''(u)` fails in general
   (`Papers.arxiv_2307_01967.not_char_subset_schar11` in `TwoStringTheory.lean`). Using the same
   three-branch sorted set-difference `schar''(u) \ Char(au)` establishes the exact statements of
   **Lemma 2** (`lemma2_maw_B11`), **Theorem 2** (`theorem2_two_strings`), and **Corollary 1**
   (`corollary1_two_strings_inter`, `corollary1_two_strings_symmDiff`,
   `corollary1_two_strings_union`).

3. **Section 6 united-skip-link algorithm and Theorem 3 for `z ≥ 2` (`main.tex:826-863`,
   `arXiv:2307.01967`) — sharp `z ≤ 1` vs. `z ≥ 2` dichotomy**:
   - **Why the Section 6 algorithm fails for `z ≥ 2`**: When `B` has at least two zero bits
     (already for `k = 3`, `B = 100`), a character `b ∈ unitedSchar(u)` (meaning `Label(ub)[i] = 1`
     for all `i` with `B[i] = 1`) with `b ∉ Char(au)` can simultaneously satisfy
     `Label(au)[j] = Label(ub)[j] = 1` for some `j` with `B[j] = 0`. In that case `aub` is in
     `MAW(S_j)` and is **not** output (Case (C') fails), so the `b̂ ≻ b` comparison cannot be
     charged to an output MAW or an outgoing edge of `au`. `Papers.arxiv_2307_01967.section6_algorithm_not_linear`
     (`GeneralKTheory.lean`, with concrete non-vacuity witness `Papers.arxiv_2307_01967.witness_section6_disproof`)
     unconditionally disproves the Section 6 united-skip-link algorithm (`main.tex:826-856`): for
     every constant `C : ℕ`, it constructs a valid 3-string family with unique end-markers, total
     length `n = 12 m + 3`, and bit vector `B = 100` such that `MAW(𝒮_{100}) = ∅` while the
     Section 6 united-skip-link scan performs at least `m² > 3 C n` (`m² = Θ(n²)`) discarded
     `b̂ ≻ b` comparisons.
   - **Why no Word-RAM algorithm can achieve Theorem 3's bound for general `B` under `WordRAMOVH`**:
     Given an Orthogonal Vectors instance `(A, B)` of `N` Boolean vectors in `{0, 1}^d`
     (`Cslib.Complexity.OV`), `ovStrings A B` constructs `k = d + 4` strings of total length
     `n = O(N d)` over an alphabet of size `O(N)` with `B = 1 0^{d+3}` (`z = d + 3 ≥ 2`) such that
     `MAW(𝒮_B)` is nonempty if and only if `(A, B) ∈ Cslib.Complexity.OV`
     (`Papers.arxiv_2307_01967.ov_reduction_mem_maw_iff`,
     `Papers.arxiv_2307_01967.ov_reduction_nonempty_iff` in `OVReduction.lean`, with concrete
     YES/NO witness `Papers.arxiv_2307_01967.witness_ov_reduction_yes_no`). Composing
     the `O(N d)`-time Word-RAM preprocessor `ovPrepProg` (`Papers.arxiv_2307_01967.ovPrepProg_spec`,
     `WordRAM/OVPrepProg.lean`) with a step-budgeted simulation of any program satisfying
     `Papers.arxiv_2307_01967.ClaimedTheorem3General` decides `Cslib.Complexity.OV` in `O(N d²)`
     time, conditionally refuting `Papers.arxiv_2307_01967.WordRAMOVH` via
     `Papers.arxiv_2307_01967.theorem3_general_refutes_WordRAMOVH` in
     `WordRAM/OVBarrierProg.lean`.
   - **Valid regimes (`z = 0` and `z = 1`)**: When `B` has zero `0`-bits (`B = 1^k`,
     `Papers.arxiv_2307_01967.theorem3_allOnes`) or exactly one `0`-bit (`z = 1`,
     `Papers.arxiv_2307_01967.theorem3_oneZero`), the bit-mask DAWG
     characterization eliminates discarded `b̂ ≻ b` comparisons completely, and the uniform
     Word-RAM program `generalKMawProg` (`WordRAM/GeneralKMawProg.lean`) achieves the full claimed
     `O((c + 1)(n + k) + (n + k) ⌈k / log₂(n + k + 2)⌉ + |MAW(𝒮_B)|)` time and
     `O((n + k) ⌈k / log₂(n + k + 2)⌉)` word-space bounds.
   - **Downstream results not formalized**: None (Section 7 contains only concluding discussion).

4. **Word-RAM model conventions**:
   All algorithmic theorems are stated for uniform, deterministic, width-blind Word-RAM programs
   over `Cslib.WordRAM.Basis.standard` (`¬prog.ReadsWidth ∧ prog.IsRandFree`), with the polynomial
   alphabet degree `c` (`σ ≤ (n + 1)^c`) reflected explicitly in the radix-sort factor `(c + 1)`
   and standard word-width `Fits w (...)` preconditions ensuring indices and alphabet symbols fit
   in `w`-bit machine words without modular wraparound.

## Source-to-Lean Correspondence

| Paper item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2307_01967` | Status |
| :--- | :--- | :--- |
| §2.1–2.2 Strings, `Substr`, `AW`, `MAW`, `non-MAW`, `MAW(𝒮_B)` (`227–322`) | `substrSet`, `substrSetFamily`, `totalLen`, `aw`, `maw`, `nonMaw`, `mawFamily`, `mem_maw_iff_dropLast_tail`, `mem_mawFamily_iff_substr_or_nonMaw`, `disjoint_mawFamily_of_ne` (`Defs.lean`) | Proved |
| Introduction example (`140–144`) | `introExampleS`, `introExample_maw` (`Defs.lean`) | Proved |
| Example 1 (`325–330`) | `example1S1`, `example1S2`, `example1_maw10`, `example1_maw01`, `example1_maw11` (`Defs.lean`) | Proved |
| Definition 1: Multi-string DAWG (`380–418`) | `endPos`, `endPosEquiv`, `endPosClass`, `dawgVertices`, `dawgEdges`, `dawgSuffixLinks`, `dawgLabel`, `HasUniqueEndMarkers` (`Defs.lean`, `ConcatDAWG.lean`) | Proved |
| Theorem 1 (`419–474`) | `theorem1_dawg_construction` (`WordRAM/DAWGProg.lean`), witness `witness_theorem1_dawg_construction` (`Witnesses.lean`) | Proved |
| §4–5 Two-string case table & skip-link theory (`487–762`) | `fig2Table`, `fig2_bitvec_classification`, `mem_maw10_cons_append_iff`, `mem_maw11_cons_append_iff`, `twoPointerDiff`, `twoPointerDiffSteps_le` (`TwoStringTheory.lean`), `literal_algo1_line7_unreachable`, `literal_algo1_counterexample`, `not_char_subset_schar11` | Proved (repaired pseudocode) |
| Lemma 1: `B = 10` (`703–708`) | `lemma1_maw_B10` (`WordRAM/TwoStringMawProg.lean`), witness `witness_lemma1_maw_B10` (`Witnesses.lean`) | Proved |
| Lemma 2: `B = 11` (`763–768`) | `lemma2_maw_B11` (`WordRAM/TwoStringMawProg.lean`), witness `witness_lemma2_maw_B11` (`Witnesses.lean`) | Proved |
| Theorem 2: `k = 2` (`775–782`) | `theorem2_two_strings` (`WordRAM/TwoStringMawProg.lean`), witness `witness_theorem2_two_strings` (`Witnesses.lean`) | Proved |
| Corollary 1: `∩`, `△`, `∪` (`785–794`) | `corollary1_two_strings_inter`, `corollary1_two_strings_symmDiff`, `corollary1_two_strings_union` (`WordRAM/TwoStringMawProg.lean`), witness `witness_corollary1_all` (`Witnesses.lean`) | Proved |
| §6 General `k` characterization (`802–825`) | `section6Cond`, `mem_mawFamily_cons_append_iff_section6`, `mem_mawFamily_allOnes_cons_append_iff`, `mem_mawFamily_oneZero_cons_append_iff` (`GeneralKTheory.lean`) | Proved |
| Theorem 3 (`858–863`), regimes `z = 0` and `z = 1` | `theorem3_allOnes`, `theorem3_oneZero` (`WordRAM/GeneralKMawProg.lean`), witnesses `witness_theorem3_allOnes`, `witness_theorem3_oneZero` (`Witnesses.lean`) | Proved |
| §6 algorithm (`826–856`) & Theorem 3 (`858–863`), `z ≥ 2` | `section6_algorithm_not_linear` (`GeneralKTheory.lean`), `ov_reduction_mem_maw_iff`, `ov_reduction_nonempty_iff` (`OVReduction.lean`), `theorem3_general_refutes_WordRAMOVH` (`WordRAM/OVBarrierProg.lean`), witnesses `witness_section6_disproof`, `witness_ov_reduction_yes_no` (`Witnesses.lean`) | Refuted |

## Module Structure

- **Combinatorial foundations & algorithm theory** (12 modules):
  - `Defs.lean`, `ConcatDAWG.lean`: MAWs, generalized `MAW(𝒮_B)`, `EndPos` equivalence classes,
    multi-string DAWG, concatenation isomorphism under unique end-markers, and paper examples.
  - `AlphabetReduce.lean`, `DC3.lean`, `LCPTreeDef.lean`, `LCPTree.lean`, `SuffixTreeDAWG.lean`,
    `SpinePruning.lean`: polynomial-alphabet radix reduction, linear-time DC3 suffix-array
    construction, Cartesian LCP-tree / suffix-tree isomorphism to the reversed-string DAWG, and
    spine pruning.
  - `TwoStringTheory.lean`, `TwoStringBridge.lean`, `GeneralKTheory.lean`, `OVReduction.lean`:
    case-table classification, repaired linear-time sorted set-difference, multi-string `z ≤ 1`
    characterization, unconditional Section 6 lower bound, and `Cslib.Complexity.OV` reduction.
- **Word-RAM implementations & complexity proofs** (37 modules in `WordRAM/`):
  - `Primitives`, `Kasai`, `RadixReduce`, `DC3{Down,Collect,Up,Prog}`, `CSRProg`, `EmitEdgesProg`,
    `PrimDFSProg`, `LCPTree{PopProg,Prog}`, `BFSReachProg`, `PrimParentsProg`,
    `DAWG{PostProg,CoreProg,Prog}`: end-to-end linear-time DAWG construction (**Theorem 1**).
  - `AppendSepsProg`, `TwoString{PreProg,SkipProg,FilterProg,EmitProg,MawProg}`, `MawEmitCore`,
    `MawCase1Prog`, `MawDiffLoopProg`, `MawDecode{Bridge,B10}`, `MawPipeline{s,B10}`:
    two-string MAW algorithms (**Lemmas 1–2**, **Theorem 2**, **Corollary 1**).
  - `GeneralK{BitOps,ClassifyProg,MaskProg,MawProg}`: packed-bitmask `O((n + k) ⌈k / log n⌉)`
    general-`k` MAW algorithm (**Theorem 3** for `z = 0` and `z = 1`).
  - `OVPrepKernels`, `OVPrepProg`, `OVBarrierProg`: `O(N d)` Word-RAM OV reduction preprocessor,
    step-budgeted program splicer, and conditional `WordRAMOVH` refutation of general-`B`
    **Theorem 3**.
- **Non-vacuity witnesses** (`Witnesses.lean`):
  Unconditional non-degenerate ground-instance witnesses discharging all hypotheses of every
  headline theorem and refutation simultaneously.

## Upstream Libraries Reused

- **`CslibFrontier`**:
  - `Cslib.WordRAM`: `Basis.standard`, `Program`, `Instr`, `Op`, `Cond`, `Data`, `State`, `Fits`,
    `InputFits`, `step`, `Next`, `Runs`, `Executes`, `ExecutesList`, `outputList`,
    `Program.ReadsWidth`, `Program.IsRandFree`.
  - `Cslib.WordRAM.Realization`: `Realizes`, `WordEncoding`, `wordWords`, `unitWords`,
    `memoryState`, `exists_standard_basis_init_program_state_from_words`.
  - `Cslib.DataStructure.Memory`: `Prog`, `State`, `spec`, `memoryCost`, `read`, `write`,
    `allocDirty`.
  - `Cslib.Algorithms.CountingSort`: `position`, `position_bijective`, `position_lt`.
  - `Cslib.Algorithms.Lean.SuffixArray`: `suffixArray`, `lcpArray`.
  - `Cslib.Complexity`: `OV`, `OV.dim`, `OV.Orthogonal`.
  - `Turing.MultiTapeTM.le_listMax`.
- **`Mathlib`**: `List.IsInfix`, `Set.ncard`, `symmDiff`, `Real.rpow`, `Finset`, `Fintype`,
  `Nat.log`.
