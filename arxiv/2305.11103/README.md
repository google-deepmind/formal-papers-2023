# Blockwise Inversion and Algorithms for Inverting Large Partitioned Matrices (`arXiv:2305.11103`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical and indexing discrepancies observed while formalizing the compiled body (prior to `\end{document}`, excluding `\iffalse ... \fi` blocks) of R. Thiru Senthil, *"Blockwise inversion and algorithms for inverting large partitioned matrices"* (`arXiv:2305.11103`, `invertorarticleJCAM.tex`, submitted `2023-05-18`). Routine implicit non-degeneracy hypotheses made explicit in Lean are noted only where a stated formula or rule requires modification to hold.

---

### Section 4 Discrepancies (`RecursiveProcedures.lean`)

#### 1. Operation-Count Exponentiation vs. Linear Recurrence Sums (Sections 4.1–4.3)
- **Source location**: `invertorarticleJCAM.tex`, Section 4.1 (lines 349–360), Section 4.2 (lines 405–409), Section 4.3 (lines 464–467).
- **Note**: For a $2^k \times 2^k$ matrix divided recursively down to $1 \times 1$ blocks (with $1 + 2^1 + \dots + 2^{k-1} = 2^k - 1$ recursive split calls for binary procedures), the preprint raises the per-call counts to the power $2^k - 1$ rather than multiplying by the number of recursive nodes, writing $6^{2^k-1}$ multiplications and $2^{2^k-1}$ reductions in Section 4.1, $6^{2^k-1}$ multiplications and $2^k$ reductions in Section 4.2, and $4^{2^k-1}$ multiplications in Section 4.3.
- **Formal counterexamples and amended statements** (`RecursiveProcedures.lean`):
  - For binary-branching `invertor_by_a` and `invertor_inplace_by_a`, the exact recursive totals are linear in the internal node count $2^k - 1$: $6 \cdot (2^k - 1)$ block multiplications (`mulCountA_dyadicBlockTree`) and $2 \cdot (2^k - 1)$ reductions (`redCountA_dyadicBlockTree`). Strict separation is proved for all $k \ge 2$ in `mulCountA_lt_paperExp`, `redCountA_lt_paperExp`, and `two_pow_lt_redCountA`.
  - For four-branching `invertor_by_ad` (involving recursive inversions of $A$, $D$, $S_A$, and $S_D$), the exact geometric sum over $k$ levels with per-node cost $c \in \{4, 6\}$ is $(c / 3) \cdot (4^k - 1)$, proved in `mulCountAD4_dyadicBlockTree`, `mulCountAD6_dyadicBlockTree`, and `redCountAD_dyadicBlockTree`, and strictly bounded below $4^{2^k-1}$ for all $k \ge 2$ in `mulCountAD4_lt_paperExp` and `mulCountAD6_lt_paperExp`.

#### 2. Closed Form for Additional Memory in `invertor_by_a` (Section 4.1)
- **Source location**: `invertorarticleJCAM.tex`, Section 4.1 (lines 364–367).
- **Note**: The geometric series for cumulative allocated entries down to $2 \times 2$ sub-blocks,
  $$7 \sum_{j=0}^{k-1} 2^{k-1-j} (2^j \cdot 2^j),$$
  is evaluated in the preprint as $7 \cdot 2^k \cdot 2^{k-1}$, omitting the $-1$ factor in the second term.
- **Formal counterexample and amended statement** (`RecursiveProcedures.lean`):
  - `memSumA_eq` proves that for all $k \ge 1$, the exact series equals $7 \cdot 2^{k-1} \cdot (2^k - 1)$ (agreeing identically with `memEntriesA (dyadicTree k)` in `memSumA_eq_memEntriesA`), and `memSumA_lt_paperBound` proves $7 \cdot 2^{k-1} \cdot (2^k - 1) < 7 \cdot 2^k \cdot 2^{k-1}$ for every $k \ge 1$ (e.g., $7$ vs. $14$ at $k = 1$). Note that the analogous memory series in Section 4.3 (`memSumAD`), $2^{k+1}(2^{k-1} - 1)$, is exact (`memSumAD_eq`).

#### 3. Sign of the Sixth Multiplication in `invertor_inplace_by_a` (Section 4.2)
- **Source location**: `invertorarticleJCAM.tex`, Section 4.2 (line 398).
- **Note**: The sixth in-place multiplication step is listed as $(-A^{-1}B) * (-S_A^{-1})$, which computes $+A^{-1} B S_A^{-1}$ rather than the $-A^{-1} B S_A^{-1}$ upper-right block in Eq. `\ref{eq:a}` (`inv_fromBlocks_by_a`).
- **Formal counterexample and amended statement** (`RecursiveProcedures.lean`):
  - `invertorInplaceByALiteral_ne_inv` demonstrates that on the upper-unitriangular $2 \times 2$ matrix $\begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ over $\mathbb{Q}$ (where `HasInvertiblePivotA` holds), executing the literal sixth step $(-A^{-1}B) * (-S_A^{-1})$ yields $\begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix} \ne M^{-1}$.
  - Replacing the sixth step by $(-A^{-1}B) * S_A^{-1}$ (`QuadState.step6`) yields `invertorInplaceByA`, proved unconditionally equal to `invertorByA` (`invertorInplaceByA_eq_invertorByA`) and equal to $M^{-1}$ under `HasInvertiblePivotA` (`HasInvertiblePivotA.invertorInplaceByA_eq_inv`).

#### 4. Block Multiplication Count in `invertor_by_ad` (Section 4.3)
- **Source location**: `invertorarticleJCAM.tex`, Section 4.3 (lines 458–465).
- **Note**: The list of block multiplications for `invertor_by_ad` names four products ($-A^{-1}B$, $-D^{-1}C$, $(-D^{-1}C)S_D^{-1}$, $(-A^{-1}B)S_A^{-1}$), omitting the two products $C(-A^{-1}B)$ and $B(-D^{-1}C)$ required to form the Schur complements $S_A = D + C(-A^{-1}B)$ and $S_D = A + B(-D^{-1}C)$.
- **Formal counterexample and amended statement** (`RecursiveProcedures.lean`):
  - `schurA_not_in_addSubgroup_witness` constructs a concrete invertible $2 \times 2$ matrix over $\mathbb{Q}$ satisfying `HasInvertiblePivotsAD` with $A = D = [1]$ and $B = C = [1/2]$, showing that $S_A = [3/4]$ does not lie in the additive subgroup generated by $\{A, B, C, D, A^{-1}, D^{-1}, -A^{-1}B, -D^{-1}C\}$. Including those two products yields 6 block multiplications per recursive split and total count $2 \cdot (4^k - 1)$ (`mulCountAD6_dyadicBlockTree`).

---

### Section 5 Discrepancies (`BlockingPartition.lean`, `ParallelSchedule.lean`, `FusedUpDown.lean`)

#### 5. Off-by-One Bottom-Row Labels in `{2, 3, 4}` Partition Table (Section 5.1)
- **Source location**: `invertorarticleJCAM.tex`, Section 5.1, Table `\ref{tab:blocking}` (lines 657–659) and Fig. `\ref{fig:blocking}` caption (lines 674–675).
- **Note**: Using 0-based indices for $N_k$ diagonal blocks, the generic row lists $m_0, m_1, \dots, m_{N_k}$, which has $N_k + 1$ entries instead of $N_k$ entries $m_0, \dots, m_{N_k - 1}$ (similarly Eq. `\ref{eq:blocking}`, lines 617–621, mixes 0-based block superscripts $0 \dots k-1$ with 1-based size subscripts $m_1 \dots m_k$).
- **Repaired formalization** (`BlockingPartition.lean`): `blockSizes` indexes the $N_k$ blocks cleanly by `Fin (numBlocks m)` (i.e., $0, \dots, N_k - 1$) and satisfies $\sum_{i=0}^{N_k - 1} m_i = m$ (`sum_blockSizes_eq`).

#### 6. Level Subproblem Count and Overlapping Quadrant Offsets (Section 5.2)
- **Source location**: `invertorarticleJCAM.tex`, Section 5.2 (lines 702, 711, 718, 727, 731–765).
- **Note**: For $2^k$ diagonal blocks at merge level $j < k$ (combining pairs of $[2^j \times 2^j]$ diagonal blocks into $[2^{j+1} \times 2^{j+1}]$ blocks), the text writes $k/(2^1)$ at level $0$ and $2^{(k/j)}$ (or $k/j$) subproblems at level $j$, whereas the number of pairs is $2^k / 2^{j+1} = 2^{k - j - 1}$. In addition, the 0-based block offsets $l \cdot 2^j$ and $(l+1) \cdot 2^j$ for $A^l, B^l, C^l, D^l$ assign overlapping indices between consecutive subproblems $l$ and $l + 1$ (e.g., $D^{l}$ at $(l+1) \cdot 2^j + r$ coincides with $A^{l+1}$).
- **Formal counterexample and amended statement** (`BlockingPartition.lean`):
  - `naiveQuadrantOffset_overlap` proves the collision $(0 + 1) \cdot 2^0 + 0 = 1 \cdot 2^0 + 0$ between $l = 0$ and $l = 1$.
  - `quadrantIdxA` ($2l \cdot 2^j + r$) and `quadrantIdxD` ($(2l + 1) \cdot 2^j + r$) over `l : Fin (2 ^ (k - j - 1))` and `r : Fin (2 ^ j)` are proved injective (`quadrantIdxA_inj`, `quadrantIdxD_inj`), pairwise disjoint (`quadrantIdxA_ne_quadrantIdxD`), and an exact partition of `Fin (2 ^ k)` (`quadrantPartitionEquiv`).

#### 7. `loopid` Scanning Direction, Recurrence Index, and `tab:complete` Entries (Section 5.4)
- **Source location**: `invertorarticleJCAM.tex`, Section 5.4, text bullets (lines 981–1016) and Table `\ref{tab:complete}` (lines 1039–1077).
- **Discrepancies**:
  1. Lines 981 and 1008 write "first non-zero element" where the schedule reads from the right (the **last** nonzero element of `loopid`, matching Table `\ref{tab:complete}` col. 2 and lines 892–896, 1022). Line 1004 states the iterative `↑↓` continuation condition as $p_{i+1} = p_i$ rather than the consecutive increment $p_{i+1} = p_i + 1$ shown in Table `\ref{tab:map}` and lines 1134–1135.
  2. In Table `\ref{tab:complete}`, rows `stepid = 5, 6, 9, 10, N_s - 2, N_s - 1` list source matrix $M$ instead of the Schur-complement buffer $T_{p_1 - 1}$ (e.g., $T_2$ at steps `5, 6` and $T_3$ at steps `9, 10`), and rows `6, 7` record last-nonzero locations `1, 2` instead of `2, 3`.
- **Formal verification and repaired schedule** (`ParallelSchedule.lean`):
  - `decodeStepOp`, `decodeStepOp_odd`, `decodeStepOp_even`, and `arrowLevelsFromList_eq_range'` formalize the exact governing rules from `loopid` (`setBitPosDesc`), and `tabComplete_discrepancies_k3` establishes the exact decoded source matrices, target buffers, and last-nonzero locations across all $15$ steps for $k = 3$ ($N_k = 8$).

#### 8. Swapped `B^l` / `C^l` Order Description in Section 5.5 and Typo in Section 5.6
- **Source location**: `invertorarticleJCAM.tex`, Section 5.5 (lines 1108–1112) and Section 5.6 (line 1157).
- **Note**: Lines 1109–1111 state that the row-orders of $A^l$ and $D^l$ match the column-orders of $B^l$ and $C^l$ respectively; in $X^l = \begin{pmatrix} A^l & B^l \\ C^l & D^l \end{pmatrix}$ with diagonal blocks $A^l$ of order $m_{A^l} \times m_{A^l}$ and $D^l$ of order $m_{D^l} \times m_{D^l}$, $B^l$ has order $m_{A^l} \times m_{D^l}$ (matching the row/column order of $A^l$ on the left and $D^l$ on the right) and $C^l$ has order $m_{D^l} \times m_{A^l}$ (matching the row/column order of $D^l$ on the left and $A^l$ on the right). In Section 5.6 (line 1157), the blockorder $[2^{x-1} \times 2^{x-2}]$ is a typographical slip for $[2^{x-1} \times 2^{x-1}]$.
- **Repaired formalization** (`BlockingPartition.lean`): `subblockA`, `subblockB`, `subblockC`, and `subblockD` carry exact heterogeneous types (`BlockMatrix (sizesA ...) (sizesD ...) R` for `B^l` and `BlockMatrix (sizesD ...) (sizesA ...) R` for `C^l`), and `fox_rightArrow_mul_eq`, `fox_leftArrow_mul_eq`, `fox_schurD_eq`, `fox_schurA_eq`, `fox_upArrow_mul_eq`, and `fox_downArrow_mul_eq` verify heterogeneous block-multiplication compatibility.

#### 9. Sub-Block Settlement Stage vs. Bit-Weight Grid in `fig:updownmap` (Section 5.6)
- **Source location**: `invertorarticleJCAM.tex`, Section 5.6 (lines 1137–1195) and Fig. `\ref{fig:updownmap}` (lines 1197–1250).
- **Note**: Fig. `\ref{fig:updownmap}` displays $1 + \operatorname{popcount}(i \oplus j)$ (`upDownIterCount i j`) on each sub-block $(i, j)$ of the $8 \times 8$ block grid and describes the entries as "the number of iterations required to get each sub-block" in the column-wise fused `◇`/`↑↓` pass. In the column-wise recurrence (`fusedUpDown`), off-diagonal block $(i, c)$ accumulates products over all rows $t$ satisfying $t \oplus c < 2^b$ with $b = \lfloor \log_2(i \oplus c) \rfloor$; those intermediate rows finish settling at iteration $b + 1$, so block $(i, c)$ settles at iteration $2 + \lfloor \log_2(i \oplus c) \rfloor$ (`upDownSettleIter i c`) rather than $1 + \operatorname{popcount}(i \oplus c)$ whenever $i \oplus c$ is not of the form $2^m - 1$. Both quantities share the exact worst-case bound $k + 1$ on $2^k \times 2^k$ grids (`upDownIterCount_le_add_one`, `upDownSettleIter_le_add_one`), so total completion after $k + 1$ iterations is unaffected.
- **Formal counterexample and amended statements** (`FusedUpDown.lean`):
  - `upDownIterCount_le_upDownSettleIter` proves `upDownIterCount i j ≤ upDownSettleIter i j` for all `i, j : ℕ`, with equality whenever `i ^^^ j = 2 ^ m - 1` (`upDownIterCount_eq_upDownSettleIter_of_two_pow_sub_one`).
  - `fusedUpDown_settle_of_le` proves that block $(i, c)$ of `fusedUpDown` agrees with `seqUpDown` for every iteration `iter ≥ upDownSettleIter i.val c.val`, yielding exact full-matrix equivalence at iteration `k + 1` (`fusedUpDown_eq_seqUpDown`, `execOp_diagAndUpDown_eq_fusedUpDown`).
  - `figUpDownMap_settle_counterexample` constructs an explicit $4 \times 4$ ($k = 2$) lower-unitriangular block matrix $M$ over $\mathbb{Q}$ satisfying `HasDyadicInvertiblePivotsAD M` such that at final step `stepid = 7`, `upDownIterCount 2 0 = 2 < 3 = upDownSettleIter 2 0`, block `(2, 0)` of `fusedUpDown` at iteration `2` equals `-1 ≠ 0 = M⁻¹[2, 0]`, and at iteration `3 = k + 1` the entire `fusedUpDown` output equals `M⁻¹`.

## Source & Attribution

- **Title**: *Blockwise inversion and algorithms for inverting large partitioned matrices*
- **Author(s)**: R. Thiru Senthil
- **Copyright**: Copyright © 2023 R. Thiru Senthil (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.11103 (`arXiv:2305.11103v2`, `invertorarticleJCAM.tex`, submitted `2023-05-18`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of the mathematical theory, recursive block-inversion procedures, combinatorial schedule, and parallel inversion algorithm from R. Thiru Senthil's preprint `arXiv:2305.11103`, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All mathematical statements in Sections 3–5 of `invertorarticleJCAM.tex` (up to `\end{document}`) are formalized at full algebraic generality over commutative rings `[CommRing α]` with finite decidable index types, complemented by Carlson–Markham strict row diagonal-dominance pivot sufficiency over `[NormedField K]` (`PaperLib.LinearAlgebra.Matrix.DiagDominant`) and concrete non-degenerate matrix witnesses over `ℚ` and `ℝ` (including dense `m = 9, 15, 21` matrices partitioned into heterogeneous `{2, 3, 4}` diagonal blocks):

- **Included**: all `2 × 2` principal-diagonal and counter-diagonal block-inversion formulas and Schur-complement transition identities (Section 3); all three recursive blockwise inversion procedures (`invertor_by_a`, `invertor_inplace_by_a`, `invertor_by_ad`), exact binary-tree operation counts, and additional-memory series (Sections 4.1–4.3); the `{2, 3, 4}` blocking scheme, provisional buffer layout, `stepid`/`loopid` parallel schedule, heterogeneous Fox block multiplication, explicit multi-buffer barrier-step parallel state machine, thread-disjointness / RAW-hazard freedom, end-to-end inversion correctness, and column-wise fused `◇`/`↑↓` update equivalence (Sections 5.1–5.6).
- **Excluded (non-formal experimental sections and uncompiled draft text)**: empirical C/OpenMP runtime timing graphs and complexity-slope fits on laptop and cluster hardware (Sections 4.4 and 5.7), and uncompiled `\iffalse ... \fi` draft blocks in `invertorarticleJCAM.tex`.
- **Source note**: the source archive provides `invertorarticleJCAM.tex` and `SOURCE_LICENSE.txt` (`2023-05-18`) without an explicit `vN` tag or companion external figure files; verified statement and indexing discrepancies in `invertorarticleJCAM.tex` are documented with compiling Lean counterexamples and amended theorems in `## Formalization Notes`.

## Module Structure

| Module | Source Section(s) | Main Formalized Content |
|:--- |:--- |:--- |
| `BlockInversion.lean` | Section 3 | Principal-diagonal (`eq:a`, `eq:d`, `eq:ad`) and counter-diagonal (`eq:matx1`, `eq:b`, `eq:c`, `eq:bc`) block inverses, determinant/unit characterizations, Woodbury Schur-complement identities, permutation and heterogeneous `ℚ` witnesses. |
| `RecursiveProcedures.lean` | Sections 4.1–4.3 | Binary partition trees `BlockTree`, recursive `invertorByA`, 6-step sequential `QuadState` / `invertorInplaceByA`, symmetric `invertorByAD`, exact operation-count and memory closed forms on dyadic trees, `4 × 4` and `3 × 3` witnesses, and Section 4 formalization notes proofs. |
| `BlockingPartition.lean` | Sections 5.1, 5.3, 5.5 | `{2, 3, 4}` blocking (`numBlocks`, `blockSizes`, `sum_blockSizes_eq`), binary bit-weight / trailing-zero utilities, provisional buffer specification (`ProvisionalSpec`), heterogeneous `BlockGrid` / `BlockMatrix` Fox multiplication, and disjoint dyadic quadrant partitioning. |
| `ParallelSchedule.lean` | Sections 5.3, 5.4, 5.6 | `stepCount`, descending set-bit positions `setBitPosDesc`, `loopId` schedule invariants, decoded operations `decodeStepOp` (`diagAndUpDown` / `computeLRS`), `k = 3` table verification, and `fig:updownmap` iterative accumulation count `upDownIterCount`. |
| `DyadicBlockTree.lean` | Section 5.2 | Heterogeneous dyadic block-partition trees `hetDyadicTree`, recursive dyadic pivot invertibility `HasDyadicInvertiblePivotsAD`, equivalence with `HasInvertiblePivotsAD`, and dyadic step identity `dyadicInvertorByAD_succ`. |
| `ParallelStateMachine.lean` | Sections 5.3–5.4 | Multi-buffer `ProvisionalBuffer` and `ParallelState`, step execution `execStep` over `1 .. stepCount k`, end-to-end runner `runBlockedParallelInversion`, and barrier-step write/read disjointness and RAW-hazard freedom. |
| `ParallelCorrectness.lean` | Sections 5.4–5.5 | Inductive schedule shift/lifting lemmas and end-to-end correctness `HasDyadicInvertiblePivotsAD.runParallelInversion_eq_inv` and `runBlockedParallelInversion_eq_inv` for every `m : ℕ`. |
| `FusedUpDown.lean` | Section 5.6 | Column-wise fused `◇`/`↑↓` pass `fusedUpDown`, exact equivalence `fusedUpDown_eq_seqUpDown` and `execOp_diagAndUpDown_eq_fusedUpDown`, settlement stage `upDownSettleIter` vs. `upDownIterCount` (`figUpDownMap_settle_counterexample`), strict row diagonal-dominance sufficiency, and dense `{2, 3, 4}`-blocked `ℝ` witnesses for `m = 9, 15, 21`. |

## Verification

- All declarations are inside `namespace Papers.arxiv_2305_11103` and exported via `Papers/arxiv_2305_11103/`.
- Every module compiles with zero `sorry`s and depends solely on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
