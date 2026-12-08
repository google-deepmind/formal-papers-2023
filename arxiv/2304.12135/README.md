# Strongly Reduced Lattice Bases (`arXiv:2304.12135v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below document five minor notational or proof-step discrepancies found while formalizing the compiled source `main.tex` of Christian Porter, *Strongly Reduced Lattice Bases* (`arXiv:2304.12135v2`, lines 1–206). None of these affect the validity of the paper's main theorems (existence of strongly reduced bases, Theorem 1, four-vector exactness, and Theorem 2); each note is accompanied by a compiling Lean 4 witness inside `namespace Papers.arxiv_2304_12135`.

### 1. Transposed Gram–Schmidt subscripts in squared-norm expansions (lines 76 and 114)

- **Source (`arXiv:2304.12135v2`, lines 72, 76, 114)**: Line 72 defines $\mu_{i,j} = \langle \mathbf{b}_i, \mathbf{b}_j(j)\rangle / \|\mathbf{b}_j(j)\|^2$ for $1 \le j < i \le n$, and lines 118–122 correctly write $\mu_{i, i-1}, \dots, \mu_{j, 1}$ with first index greater than second index. However, the squared-norm identity on line 76 writes $\sum_{j=i+1}^n x_j \mu_{i,j}$ (and equation `\label{1}` on line 114 writes $\sum_{k=j+1}^i x_k^{(i)} \mu_{j,k}$), transposing the subscripts.
- **Clarification & Lean witness**: The correct inner sum is $\sum_{j=i+1}^n x_j \mu_{j,i}$ (proved unconditionally as `ZLattice.norm_sq_sum_zsmul_eq_sum_gsoVec`). Under the standard convention $\mu_{i,j} = 0$ for $i < j$, `Papers.arxiv_2304_12135.errata_transposed_gsoMu_counterexample` constructs the strongly reduced planar lattice basis $\mathbf{b}_0 = (2, 0)$, $\mathbf{b}_1 = (1, 2)$ (`errataShearedTwoBasis`), where at $x = (0, 1)$ the transposed sum evaluates to $4$ whereas $\|\mathbf{b}_1\|^2 = 5$.

### 2. Existential vs. universal quantifier in Condition 1 of strong reduction (line 101)

- **Source (`arXiv:2304.12135v2`, line 101)**: Condition 1 states *"For all $1 \le i \le n$, let $\mathbf{v}_i = \sum_{j=1}^n x_j^{(i)} \mathbf{b}_j$ for some $x_j^{(i)} \in \mathbb{Z}$ such that $\mathbf{v}_1, \dots, \mathbf{v}_n$ are linearly independent and $\|\mathbf{v}_i\| = \lambda_i$. Then $x_i^{(i)} \neq 0$ and $x_{i+1}^{(i)} = \dots = x_n^{(i)} = 0$."*
- **Clarification & Lean witness**: Both the existence proof (line 108) and the proof of Theorem 1 (line 112) construct a single successive-minima tuple $(\mathbf{v}_1, \dots, \mathbf{v}_n)$ satisfying these triangularity conditions (existential quantification over $(\mathbf{v}_1, \dots, \mathbf{v}_n)$). If Condition 1 were read universally over *every* linearly independent successive-minima tuple, even the standard lattice $\mathbb{Z}^2$ would admit no strongly reduced basis, because swapping the two basis vectors $(e_0, e_1) \mapsto (e_1, e_0)$ yields another linearly independent successive-minima tuple that cannot also be upper-triangular (`Papers.arxiv_2304_12135.not_forall_minima_triangular_int_lattice_two`).

### 3. Product index and range in Theorem 2 and $f_S(n)$ (lines 94 and 172)

- **Source (`arXiv:2304.12135v2`, `\label{orthogonalitydefect}` line 94 and line 172)**: The displayed bound of Theorem 2 and the summary formula for $f_S(n)$ write
  $$\max_{\alpha_n} \prod_{j=\alpha_n}^n \left(\frac{n - \alpha_n + 1}{4} + \frac{i}{16}\right)$$
  with an unbound summation/product index $i$, lower limit $j = \alpha_n$, and numerator $n - \alpha_n + 1$ (mixing $k$ with $\sigma = n - k = \alpha_n$).
- **Clarification & Lean witness**: In the proof of Theorem 2 (lines 147–166), the author maximizes $f(n, k) = \prod_{i=0}^{k-1} \left(\frac{n - k + 1}{4} + \frac{i}{16}\right)$ in the variable $\sigma = n - k$. Substituting $\alpha_n = \sigma \in \{\lfloor \beta_n \rfloor, \lceil \beta_n \rceil\}$ and reindexing $j = \alpha_n + 1 + i$ ($0 \le i < n - \alpha_n$) gives
  $$f_S(n) = \max_{\alpha_n \in \{\lfloor \beta_n \rfloor, \lceil \beta_n \rceil\}} \prod_{j = \alpha_n + 1}^n \left(\frac{\alpha_n + 1}{4} + \frac{j - \alpha_n - 1}{16}\right)$$
  (`Papers.arxiv_2304_12135.strongDefectFactor`), which agrees identically with $f(n, (n - \alpha_n)^+)$ and reproduces all ten numerical values of $f_S(n)$ in Table 1. By contrast, `Papers.arxiv_2304_12135.errata_literal_theorem2_counterexample_d4` shows on a strongly reduced basis $B$ of the checkerboard root lattice $D_4 \subseteq \mathbb{R}^4$ (where $\Delta(B) \ge 4$, $\beta_4 = 4$, and $\gamma_4^4 < 6$) that the literal display starting at $j = \alpha_4 = 4$ with numerator $n - \alpha_4 + 1 = 1$ evaluates to $\frac{1}{4}\gamma_4^4 < \frac{3}{2} < \Delta(B)$ (reading $i = j - \alpha_4$) and $\frac{1}{2}\gamma_4^4 < 3 < \Delta(B)$ (reading $i = j$).

### 4. Intermediate all-index max product in the proof of Theorem 2 (lines 139 and 143)

- **Source (`arXiv:2304.12135v2`, lines 139 and 143)**: The proof of Theorem 2 inserts Theorem 1 at every index $1 \le i \le n$ to write $\prod_{i=1}^n \max\bigl\{1, \frac{i - k_i}{4} + \frac{k_i}{16}\bigr\} = \prod_{i=4}^n \bigl(\frac{i - k_i}{4} + \frac{k_i}{16}\bigr)$ before reducing to the $k$-factor product $f(n, k)$ over the $k$ indices where $\|\mathbf{b}_i\| > \lambda_i$.
- **Clarification & Lean witness**: Whenever $\|\mathbf{b}_i\| = \lambda_i$, one must use the exact ratio $\|\mathbf{b}_i\|^2 / \lambda_i^2 = 1$ directly rather than Theorem 1's looser upper bound $\frac{i - k_i}{4} + \frac{k_i}{16}$ (which exceeds $1$ for $i \ge 5$), so that the product is restricted to the strict-excess subset $T = \{i : \|\mathbf{b}_i\| > \lambda_i\}$ (`IsStronglyReduced.prod_norm_sq_div_successiveMin_sq_le_strongDefectFactor`). On a strongly reduced basis of $\mathbb{Z} \oplus D_5^* \subseteq \mathbb{R}^6$ where only the sixth vector exceeds its successive minimum ($k_i = 0$ for all $i$), the all-index max product evaluates to $\frac{5}{4} \cdot \frac{6}{4} = \frac{15}{8} > \frac{105}{64} = f_S(6)$ (`Papers.arxiv_2304_12135.errata_intermediate_max_prod_gt_strongDefectFactor_rank_six`).

### 5. Decimal truncation of $f_H(15)$ in Table 1 (line 185)

- **Source (`arXiv:2304.12135v2`, `\label{table}` line 185)**: The entry for $f_H(15) = \prod_{i=1}^{15} \frac{i + 3}{4}$ is printed as `993779.193`.
- **Clarification & Lean witness**: The exact rational value is $f_H(15) = 32564156625 / 32768 = 993779.193878173828125$ (`Papers.arxiv_2304_12135.hkzDefectFactor_fifteen`), so the printed value is truncated at the third decimal place rather than rounded to `993779.194` (with absolute error $< 10^{-3}$, proved as `Papers.arxiv_2304_12135.hkzDefectFactor_fifteen_approx`).

## Source & Attribution

- **Title**: *Strongly Reduced Lattice Bases*
- **Author(s)**: Christian Porter
- **Copyright**: Copyright © 2023 Christian Porter (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.12135 (`arXiv:2304.12135v2`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization proves every compiled definition, theorem, remark, comparison inequality, and numerical table entry in Christian Porter's *Strongly Reduced Lattice Bases* (`arXiv:2304.12135v2`, `main.tex`, lines 1–206) unconditionally **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

All paper-specific declarations live inside `namespace Papers.arxiv_2304_12135` and are stated directly on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`Submodule ℤ E`, `IsZLattice`, `Module.Basis`, `ZLattice.euclideanSuccessiveMin`, `ZLattice.gsoVec`, `ZLattice.gsoMu`, `ZLattice.orthogonalityDefect`, `ZLattice.hermiteConstant`). General rank-`n` discrete sublattices in arbitrary finite-dimensional real inner product spaces (including $\mathbb{R}^m$ with $n \le m$) are handled explicitly via isometric restriction to the real span `ambientSpan L`.

A few notational and proof-step clarifications in `arXiv:2304.12135v2`—each accompanied by a compiling Lean witness—are documented in `## Formalization Notes`. Note also that for the informal remark on critical-lattice optimality (line 172), we prove that for every $n \ge 1$ there exists a unimodular lattice $L \subseteq \mathbb{R}^n$ whose every $\mathbb{Z}$-basis has orthogonality defect at least $\gamma_n^n$, and that for every $1 \le n \le 4$ a strongly reduced basis of $L$ attains $\Delta(B) = \gamma_n^n$ exactly (minimal among all bases of $L$).

## Module Guide

- **`Papers/arxiv_2304_12135/`**: Top-level import hub re-exporting all four paper modules.
- **`Papers/arxiv_2304_12135/DefectPolynomial.lean`**: Rising-step product $f(n, k)$ (`strongDefectProd`), telescoping ratio identity, quartic polynomial and unique positive root $\beta_n$ (`strongDefectBeta`), unimodal maximization factor $f_S(n)$ (`strongDefectFactor`), subset-product maximization (`prod_subset_le_strongDefectFactor`), strict comparison $f_S(n) < f_H(n)$ for $n \ge 2$, and exact rational plus decimal error bounds for all ten ranks $n \in \{4, 5, 6, 7, 8, 9, 10, 15, 20, 30\}$ in Table 1.
- **`Papers/arxiv_2304_12135/StronglyReduced.lean`**: Definition and linear-isometry invariance of strongly reduced bases (`IsStronglyReduced`), unconditional existence (`exists_isStronglyReduced`), `GL_n(ℤ)` basis transformation (`exists_gl_isStronglyReduced`), successive-minima length bound (`IsStronglyReduced.norm_sq_le_max_mul_successiveMin_sq`, Theorem 1), and four-vector exactness (`IsStronglyReduced.norm_eq_successiveMin_of_lt_four`).
- **`Papers/arxiv_2304_12135/SharpnessWitnesses.lean`**: Rank-5 half-integer lattice $D_5^*$ witness certifying sharpness of both the four-vector exactness threshold and the $5/4$ length bound at index 5 (`isStronglyReduced_halfIntFiveBasis`, `norm_sq_last_halfIntFiveBasis`), plus counterexamples for the transposed Gram–Schmidt subscripts and universal Condition 1 reading (`errata_transposed_gsoMu_counterexample`, `not_forall_minima_triangular_int_lattice_two`).
- **`Papers/arxiv_2304_12135/OrthogonalityDefect.lean`**: Hermite-constant Minkowski second theorem on arbitrary inner product spaces, orthogonality defect upper bound $\Delta(B) \le \gamma_n^n f_S(n)$ (`IsStronglyReduced.orthogonalityDefect_le_hermiteConstant_pow_mul_strongDefectFactor`, Theorem 2), explicit Blichfeldt corollary $\Delta(B) \le (n/8 + 6/5)^n f_S(n)$, HKZ comparison, general rank-`n` sublattice versions in ambient spaces (`IsStronglyReducedRank`, `exists_isStronglyReducedRank`, `IsStronglyReducedRank.norm_sq_le_max_mul_successiveMin_sq`, `IsStronglyReducedRank.orthogonalityDefect_le_hermiteConstant_pow_mul_strongDefectFactor`), critical-lattice optimality (`exists_covolume_one_forall_basis_hermiteConstant_pow_le_orthogonalityDefect`, `exists_stronglyReduced_orthogonalityDefect_eq_hermiteConstant_pow_of_le_four`), and counterexamples on $D_4$ and $\mathbb{Z} \oplus D_5^*$ (`errata_literal_theorem2_counterexample_d4`, `errata_intermediate_max_prod_gt_strongDefectFactor_rank_six`).

## Source-to-Lean Correspondence

| Source (`main.tex`, `arXiv:2304.12135v2`) | Lean declaration(s) (in `Papers.arxiv_2304_12135` unless prefixed) |
|:--- |:--- |
| Section 1, lines 58–62 (rank-$n$ lattices, successive minima $\lambda_i$) | `ZLattice.euclideanSuccessiveMin`, `ambientSpan`, `sublatticeSuccessiveMin`, `sublatticeSuccessiveMin_le_iff` |
| Section 1, lines 68–85 (GSO $\mathbf{b}_i(j)$, squared-norm identity, $\Delta(B)$) | `ZLattice.gsoPartialVec`, `ZLattice.norm_sq_sum_zsmul_eq_sum_gsoVec`, `ZLattice.orthogonalityDefect` |
| Section 2, lines 99–103 (definition of strong reduction, full-rank reduction) | `IsStronglyReduced`, `isStronglyReduced_iff_repr`, `isStronglyReduced_mapLinearIsometryEquiv_iff`, `IsStronglyReducedRank` |
| Section 2, lines 104–109 (existence & $GL_n(\mathbb{Z})$ equivalence) | `exists_isStronglyReduced`, `exists_gl_isStronglyReduced`, `exists_isStronglyReducedRank`, `exists_gl_isStronglyReducedRank` |
| Theorem 1 (`\label{successiveminima}`, lines 88–90, 111–129) | `IsStronglyReduced.gsoVec_norm_sq_le_quarter_of_lt`, `IsStronglyReduced.norm_sq_le_max_mul_successiveMin_sq`, `IsStronglyReducedRank.norm_sq_le_max_mul_successiveMin_sq` |
| Four-vector exactness remark (line 130) & sharpness | `IsStronglyReduced.norm_eq_successiveMin_of_lt_four`, `IsStronglyReducedRank.norm_eq_successiveMin_of_lt_four`, `isStronglyReduced_halfIntFiveBasis`, `norm_sq_last_halfIntFiveBasis` |
| Theorem 2 (`\label{orthogonalitydefect}`, lines 91–97, 132–167) | `strongDefectBeta`, `strongDefectFactor`, `IsStronglyReduced.orthogonalityDefect_le_hermiteConstant_pow_mul_strongDefectFactor`, `IsStronglyReduced.orthogonalityDefect_le_blichfeldt_mul_strongDefectFactor`, `IsStronglyReducedRank.orthogonalityDefect_le_hermiteConstant_pow_mul_strongDefectFactor` |
| HKZ comparison & critical-lattice remark (lines 168–172) | `hkzDefectFactor`, `strongDefectFactor_lt_hkzDefectFactor`, `hermiteConstant_pow_mul_strongDefectFactor_lt_hkz`, `exists_covolume_one_forall_basis_hermiteConstant_pow_le_orthogonalityDefect`, `exists_stronglyReduced_orthogonalityDefect_eq_hermiteConstant_pow_of_le_four` |
| Table 1 (`\label{table}`, lines 173–190) | `strongDefectFactor_{four..thirty}`, `hkzDefectFactor_{four..thirty}`, and `*_approx` bounds |
