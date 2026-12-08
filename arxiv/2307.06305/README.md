# Formalization of `arxiv-2307.06305`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Paper**: Jens Saak and Jonas Schulze, *Diagonally-Addressed Matrix Nicknack: How to improve SpMV performance* (`arXiv:2307.06305v1`).

## Formalization Notes

Source: Jens Saak and Jonas Schulze, *Diagonally-Addressed Matrix Nicknack: How to improve SpMV performance* (`arXiv:2307.06305v1`).

All three imprecise boundary or pattern statements in the informal source are documented below: exact source location, mathematical counterexample, compiling Lean disproof on genuine carriers, and sharp amended theorem.

---

### Note 1: Strict Row-Pointer Inequality $0 \le \texttt{rowptr}[r] < \mathrm{nnz}$ (`DAMN-SpMV/body.tex:108–113`)

1. **Source location**: `DAMN-SpMV/body.tex`, Section 2, lines 108–113:
   > "The $r$th entry $0 \leq \texttt{rowptr[}r\texttt{]} < \mathrm{nnz}$ is the index into `colids` and `values` corresponding to the first non-zero of row $r$, $0 \leq r \leq \mathrm{nrows}$."
   > Footnote 1: "The final entry `rowptr[nrows]` is set to `nnz` for ease of use."
2. **Counterexample**:
   - **(a) Terminal sentinel $r = \mathrm{nrows}$**: On *every* CSR and DA-CSR matrix, Footnote 1 sets $\texttt{rowptr}[\mathrm{nrows}] = \mathrm{nnz}$, which violates $\texttt{rowptr}[r] < \mathrm{nnz}$ at $r = \mathrm{nrows}$.
   - **(b) Interior row indices $0 \le r < \mathrm{nrows}$ with empty trailing rows**: Consider the strict, row-sorted $2 \times 2$ CSR matrix representing $\mathrm{diag}(1, 0) \in M_{2 \times 2}(\mathbb{Z})$ with $\mathrm{nnz} = 1$, $\texttt{rowptr} = (0, 1, 1)$, $\texttt{colids} = (0)$, and $\texttt{values} = (1)$. Row $r = 1 < 2 = \mathrm{nrows}$ is empty and satisfies $\texttt{rowptr}[1] = 1 = \mathrm{nnz} \not< \mathrm{nnz}$.
3. **Compiling Lean disproofs** (`Papers/arxiv-2307.06305/Storage.lean`):
   - `Matrix.CSR.erratum_not_forall_rowptr_lt_nnz`
   - `Matrix.DACSR.erratum_not_forall_rowptr_lt_nnz`
   - `Matrix.CSR.erratum_exists_strict_csr_rowptr_castSucc_eq_nnz`
4. **Sharp amended theorems**:
   - `Matrix.CSR.rowptr_le_nnz` and `Matrix.CSR.rowptr_lt_nnz_iff` (`PaperLib/NumericalAnalysis/LinearAlgebra/CompressedSparseRow.lean`), and `Matrix.DACSR.rowptr_le_nnz` and `Matrix.DACSR.rowptr_lt_nnz_iff` (`Papers/arxiv-2307.06305/Storage.lean`): $\texttt{rowptr}[r] \le \mathrm{nnz}$ holds unconditionally for all $0 \le r \le \mathrm{nrows}$, and $\texttt{rowptr}[r] < \mathrm{nnz}$ holds if and only if there exists a row $r' \ge r$ (`r' < nrows`) containing at least one stored slot ($\texttt{rowptr}[r'] < \texttt{rowptr}[r' + 1]$).

---

### Note 2: DA-CSR Offset Range $[-w, w]$ Under Explicitly Stored Pattern Zeros (`DAMN-SpMV/body.tex:117–129` vs `191–192`)

1. **Source location**: `DAMN-SpMV/body.tex`, Section 2, Equation (2) and lines 127–129, juxtaposed with Example 2 Footnote 2 (lines 191–192):
   > Equation (2) & lines 127–129: "$w := \max\{ \lvert c - r\rvert : a_{rc} \neq 0 \}$ ... For DA-CSR storage, $\texttt{colids}[i] = c_i - r_i$, which instead lies in the range $[-w, w]$."
   > Footnote 2 (`lines 191–192`): "Technically, `nnz` refers to the number of pattern entries, which contains non-zeros as well as explicitly stored zeros."
2. **Counterexample**: Consider the row-sorted $2 \times 2$ pattern DA-CSR representation over $\mathbb{Z}$ with $\mathrm{nnz} = 2$, $\texttt{rowptr} = (0, 2, 2)$, $\texttt{dcolids} = (0, 1)$, and $\texttt{values} = (1, 0)$. Its reconstructed matrix is $\mathrm{diag}(1, 0)$, whose numerical bandwidth $w = \max\{\lvert c - r\rvert : a_{rc} \ne 0\}$ equals $0$, whereas slot $i = 1$ stores an explicit off-diagonal zero at $(0, 1)$ with offset $\texttt{dcolids}[1] = 1 \notin [-0, 0]$.
3. **Compiling Lean disproof** (`Papers/arxiv-2307.06305/Storage.lean`):
   - `Matrix.DACSR.erratum_exists_pattern_offset_not_mem_Icc_rectBandwidth`
4. **Sharp amended theorems** (`Papers/arxiv-2307.06305/Storage.lean`):
   - `Matrix.DACSR.IsStrict.dcolids_mem_Icc_rectBandwidth` and `Matrix.DACSR.IsStrict.patternBandwidth_eq_rectBandwidth`: whenever the DA-CSR representation is strict (`∀ i, values i ≠ 0`), every stored offset lies in $[-w(A), w(A)]$.
   - `Matrix.DACSR.dcolids_mem_Icc_patternBandwidth`: for arbitrary pattern DA-CSR representations permitting explicit stored zeros, every stored offset lies unconditionally in $[-\mathrm{patternBandwidth}(D), \mathrm{patternBandwidth}(D)]$, where $\mathrm{patternBandwidth}(D) = \max_i \lvert \texttt{dcolids}[i] \rvert \ge w(D.\mathrm{toMatrix})$.

---

### Note 3: Boundary $n = 2^{15}$ for Signed 16-Bit CSR Column Indices and Remark 5 Count (`DAMN-SpMV/body.tex:297–298` and `500`)

1. **Source location**: `DAMN-SpMV/body.tex`, Section 3, lines 297–298, and Section 4.2, Remark 5, line 500:
   > Lines 297–298: "Only 993 of these matrices (72.6%) have a dimension less than $2^{15}$, i.e. fit into CSR using 16 bit column indices."
   > Line 500 (Remark 5): "Recall that 933 matrices have a direct representation in CSR using smaller column indices."
2. **Counterexamples**:
   - **(a) Boundary dimension $n = 2^{15} = 32768$**: Because $0$-based CSR column indices lie in $[0, \mathrm{ncols}) = \{0, \dots, n - 1\}$ (`DAMN-SpMV/body.tex:126`), at $n = 2^{15} = 32768$ the identity matrix $I_{32768} \in M_{32768 \times 32768}(\mathbb{Z})$ has full structural rank, fits signed 32-bit CSR, and fails $n < 2^{15}$, yet every CSR column index lies in $[0, 32767] \subseteq [-32768, 32767]$ and therefore *does* fit in signed 16-bit two's-complement (`int16_t`).
   - **(b) Digit transposition in Remark 5**: Section 3 reports `993` out of `1367` matrices (`993 / 1367 ≈ 0.7264`, i.e. `72.6%`), whereas Remark 5 writes `933` (`933 / 1367 ≈ 0.6825`, i.e. `68.3%`, differing from `72.6%` by more than `4.3` percentage points).
3. **Compiling Lean disproofs** (`Papers/arxiv-2307.06305/SpMV.lean`):
   - `Matrix.erratum_dim_two_pow_fifteen_csr_fits_int16`
   - `Matrix.erratum_remark_five_933_vs_993`
4. **Sharp amended theorems**:
   - `Matrix.HasFullStructuralRank.forall_toStrictCSR_colids_memSignedTwosComp_iff` (`Papers/arxiv-2307.06305/Storage.lean`): for any square $n \times n$ matrix $A$ with full structural rank and $1 \le b$, every CSR column index of `A.toStrictCSR` fits in signed $b$-bit two's-complement if and only if $n \le 2^{b - 1}$.
   - `Matrix.HasFullStructuralRank.forall_colids_and_dim_memSignedTwosComp_iff` (`Papers/arxiv-2307.06305/SpMV.lean`): every CSR column index *together with* the dimension $n$ itself fits in signed $b$-bit two's-complement if and only if $n < 2^{b - 1}$.
   - `Matrix.suitesparse_selection_ratios` (`Papers/arxiv-2307.06305/Storage.lean`): verifies the Section 3 ratios `993 / 1367 ≈ 72.6%`, `1302 / 1367 ≈ 95.2%`, and `1300 / 1367 ≈ 95.1%`.

## Source & Attribution

- **Title**: *Diagonally-Addressed Matrix Nicknack: How to improve SpMV performance*
- **Author(s)**: Jens Saak, Jonas Schulze
- **Copyright**: Copyright © 2023 Jens Saak, Jonas Schulze (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.06305 (`arXiv:2307.06305`); DOI: https://doi.org/10.1002/pamm.202300228
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Layout

### Layer 3 (`PaperLib`) Infrastructure
- `PaperLib.NumericalAnalysis.LinearAlgebra.CompressedSparseRow` (`PaperLib/NumericalAnalysis/LinearAlgebra/CompressedSparseRow`):
  - Rectangular matrix bandwidth (`Matrix.HasRectBandwidth`, `Matrix.rectBandwidth`), attainment on nonzero matrices, dimensional upper bounds, algebraic closure, and square equivalences with `Matrix.HasBandwidth`, `Matrix.IsBanded`, and `Matrix.nonzeroDiagSet`.
  - Full structural rank (`Matrix.HasFullStructuralRank`), bijective `Matrix.nnz` invariance (`Matrix.nnz_submatrix_equiv`), symmetric permutation covariance of linear systems over arbitrary semirings (`Matrix.submatrix_perm_mulVec_eq_iff`), Leibniz determinant/unit bridges (`Matrix.IsUnit.hasFullStructuralRank`), nonsingularity separation, and symmetric-permutation bandwidth reduction.
  - Compressed Sparse Row storage (`Matrix.CSR`, `Matrix.StrictCSR`), disjoint row-slice partitions (`CSR.rowSlice`, `CSR.rowOfIdx`), canonical matrix bijection (`StrictCSR.equivMatrix`), and exact Sparse Matrix-Vector Multiplication (`CSR.mulVec`, `CSR.spmv`) over arbitrary (not necessarily commutative) semirings.

### Layer 4 (`Papers/arxiv-2307.06305`) Modules
- `Papers/arxiv_2307_06305/`: top-level umbrella re-exporting all paper modules.
- `Papers/arxiv-2307.06305/Storage.lean`:
  - Diagonally-Addressed CSR (`Matrix.DACSR` and canonical `Matrix.StrictDACSR`), lossless equivalences `CSR.equivDACSR`, `StrictDACSR.equivStrictCSR`, and `StrictDACSR.equivMatrix`.
  - Pattern bandwidth vs numerical rectangular bandwidth, signed $b$-bit two's-complement representability (`Matrix.MemSignedTwosComp`), the sharp offset interval bound $w < 2^{b-1}$ (`forall_Icc_memSignedTwosComp_iff_lt`), symmetric necessity (`IsSymm.forall_toStrictDACSR_dcolids_memSignedTwosComp_iff`), and CSR column-index bounds (`HasFullStructuralRank.forall_toStrictCSR_colids_memSignedTwosComp_iff`).
  - Dense-diagonal DIA scalar padding comparison (`Matrix.diaScalarSlots`, `Matrix.nnz_le_diaScalarSlots`, `Matrix.nnz_lt_diaScalarSlots_of_exists_offDiag_ne_zero`, `Matrix.nnz_eq_diaScalarSlots_iff`).
  - Example 1 (`exists_example_one_rainbow_dacsr`), symmetric permutation bandwidth reduction (`perm_preserves_nnz_structuralRank_and_reduces_dacsr_bitwidth`, `exists_large_bw_perm_fits_signed_bits`), `ldoor` and `Bump_2911` bit-width bounds, and SuiteSparse selection ratios.
- `Papers/arxiv-2307.06305/Traffic.lean`:
  - Memory-bound Roofline performance model (`Matrix.opPerf`, `Matrix.opThroughput`, `Matrix.memory_bound_perf_ratio`, `Matrix.memory_bound_speedup_gt_one_iff_traffic_lt`).
  - Bookkeeping and matrix-related byte traffic (`Matrix.bookkeepingTraffic`, `Matrix.matrixTraffic`, `Matrix.bookkeepingTraffic_half_iindex_ratio`, `Matrix.bookkeepingTraffic_half_iindex_bounds`, `Matrix.bookkeepingTraffic_half_iindex_le_half_add`).
  - `Janna/Bump_2911` exact byte and rounded-MiB reductions, asymptotic (`sizeof(oindex_t) = 0`) Figure 3 transition ratios across `(IndexFmt, ScalarFmt)`, scalar-halving monotonicity toward $1/2$, multi-precision $3/2\times$, $5/3\times$, and $6/5\times$ Roofline speedups, SpMV work $W = 2\,\mathrm{nnz} + 2\,\mathrm{nrows}$, full vector-inclusive SpMV traffic (`spmvTotalTraffic` and `spmvTotalTrafficRW`), relative throughput scaling, slight throughput-drop speedup (`spmv_speedup_of_slight_throughput_drop`), and the $47/48$ large-cache benchmark identity (`spmv_large_cache_benchmark_47_48`).
- `Papers/arxiv-2307.06305/SpMV.lean`:
  - Algebraic DA-CSR SpMV (`DACSR.mulVec`, `DACSR.spmv`, `StrictDACSR.spmv`) over arbitrary non-commutative semirings (`exists_noncomm_dacsr_spmv_witness`).
  - Bounds-checked shifted-pointer C kernel (`derefVec`, `shiftPtr`, `xshiftPtr`, `xshiftDeref`, `DACSR.rowAccumShifted`, `DACSR.spmvShifted`), pointer associativity, Remark 4 tall-matrix (`nrows > ncols`) direct-dereference fault vs unconditional inner-loop safety (`forall_xshiftDeref_zero_isSome_iff`, `DACSR.xshiftDeref_dcolids_of_mem_rowSlice`, `exists_tall_dacsr_spmvShifted_witness`), and reduction of address additions from `nnz` to `nrows`.
  - DA-CSR traffic and work APIs, unconditional work equality $W_{\text{candidate}} = W_{\text{baseline}}$, Remark 5 / Section 5 iso-type Roofline parity (`CSR.iso_type_dacsr_roofline_parity`), DIA diagonal-index count bound `card_nonzeroDiagSet_le_nnz`, `ldoor` average-entry bounds, end-to-end bandwidth-to-Roofline speedup (`dacsr_spmv_roofline_speedup_of_perm_bandwidth_lt`), and symbolic joint non-vacuity on the $40{,}000 \times 40{,}000$ real tridiagonal matrix (`exists_real_banded_40000_dacsr_roofline_witness`).
