# Near-Optimal Fault Tolerance for Efficient Batch Matrix Multiplication via an Additive Combinatorics Lens

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Keren Censor-Hillel, Yuka Machino, and Pedro Soto, *"Near-Optimal Fault Tolerance for Efficient Batch Matrix Multiplication via an Additive Combinatorics Lens"* (`arXiv:2312.16460`), proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Near-Optimal Fault Tolerance for Efficient Batch Matrix Multiplication via an Additive Combinatorics Lens*
- **Author(s)**: Keren Censor-Hillel, Yuka Machino, Pedro Soto
- **Copyright**: Copyright © 2023 Keren Censor-Hillel, Yuka Machino, Pedro Soto (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.16460 (`arXiv:2312.16460v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

In master-worker distributed batch matrix multiplication, a master holds $n$ pairs of matrices $\{(A_i, B_i)\}_{0 \le i < n}$ and delegates matrix-polynomial evaluations $\tilde A(x) = \sum_{i} A_i x^{p_i}$ and $\tilde B(x) = \sum_{j} B_j x^{q_j}$ to workers. A **Rook Code** is specified by exponent sequences $P = (p_0, \dots, p_{n-1})$ and $Q = (q_0, \dots, q_{n-1})$ satisfying the decodability property ($p_k + q_k = p_i + q_j \iff i = k \land j = k$), and its recovery threshold is $\mathrm{Recovery}_{\text{Rook-Codes}}(n) = \min_{P,Q} |P + Q|$.

This formalization establishes all compiled definitions, properties, lemmas, and theorems of `arXiv:2312.16460` under standard Lean axioms, building directly on Mathlib's Ruzsa triangle inequality, Plünnecke–Ruzsa inequality, Szemerédi-regularity Triangle Removal Lemma, `TripartiteFromTriangles` graph API, Behrend 3-AP-free set construction, and Lagrange interpolation:

- **Super-linear lower bound (`LowerBound.lean`)**: Every Rook Code of size $n$ satisfies $|P + Q| = \omega(n)$ and hence $\mathrm{Recovery}_{\text{Rook-Codes}}(n) = \omega(n)$, via Ruzsa–Plünnecke sumset bounds, a modular Freiman-like hash $\phi_\lambda$, a pigeonhole subset $T'$ of size $\ge n/4$, and a locally linear tripartite graph on $(\mathbb{Z}/N\mathbb{Z})^3$ analyzed with the Triangle Removal Lemma.
- **Near-linear upper bound (`UpperBound.lean`)**: Inverting Behrend's 3-AP-free lower bound produces an explicit Rook Code family achieving $\mathrm{Recovery}_{\text{Rook-Codes}}(n) \le 2 n e^{36 \sqrt{\log n}} = n^{1 + o(1)}$, with $\lim_{n \to \infty} \log(\mathrm{Recovery}_{\text{Rook-Codes}}(n)) / \log n = 1$.
- **Encoding complexity & comparison codes (`EncodingComplexity.lean`)**: Formalizes $\delta(P, Q)$ as the minimum length of an addition chain / multiplicative straight-line program computing all exponent gap powers $\{x^{p_i - p_{i-1}}\} \cup \{x^{q_i - q_{i-1}}\}$, proves that Horner's rule locally encodes $(\tilde A(x), \tilde B(x))$ in at most $\delta(P, Q) + (\chi + \upsilon)\zeta n$ scalar multiplications, proves $\delta(P_n, Q_n) = O(n \sqrt{\log n})$ for the Behrend Rook Code family, and verifies the algebraic correctness of Lagrange Coded Computation (LCC) and Cross Subspace Alignment (CSA).

## Module Structure

- `Papers/arxiv_2312_16460/`: Root re-export module for `Papers.arxiv_2312_16460`.
- `Papers/arxiv_2312_16460/Defs.lean`: Core definitions (`IsRookCode`, `IsRookCodeInt`, `rookLoad`, `rookRecoveryThreshold`, `encodeMatrixPoly`, `IsArithProg`), matrix-polynomial decodability equivalence, baseline Polynomial and Base-3 Rook Codes, and exact small-$n$ values ($n = 0, 1, 2$).
- `Papers/arxiv_2312_16460/LowerBound.lean`: Additive combinatorics prerequisites (`ruzsa_triangle_inequality`, `pluennecke_ruzsa_inequality`, `card_sum_sub_le`), Triangle Removal Lemma (`triangle_removal_lemma`, `triangle_removal_asymptotic`), modular hash properties (`modHash_linear_combination`, `exists_good_subset_quad_bound`), and the super-linear lower bounds (`sumset_superlinear`, `rookRecoveryThreshold_superlinear`).
- `Papers/arxiv_2312_16460/UpperBound.lean`: Quantitative Behrend inversion (`behrend_threeAPFree_exists`), explicit Behrend Rook Code (`behrendRookP`, `isRookCode_behrendRook`), and upper bounds (`rookRecoveryThreshold_upper_bound`, `rookRecoveryThreshold_subpolynomial`, `tendsto_log_rookRecoveryThreshold_div_log`).
- `Papers/arxiv_2312_16460/EncodingComplexity.lean`: Addition chains and multiplicative straight-line programs (`IsAddChain`, `MulSLP`, `rookDelta`), Horner matrix encoding (`hornerMatrixEval`, `rook_encoding_mults_le`), Behrend gap-power complexity (`behrend_rookDelta_isBigO`), and LCC/CSA algebraic verification (`lccEncodeMatrixPoly_mul_eval`, `lccEncodeMatrixPoly_mul_natDegree_le`, `csa_product_decomposition`).

## Statement Correspondence

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2312_16460.*`) |
| :--- | :--- |
| Eq. (1) & decodability equivalence (`main.tex:169-182`) | `encodeMatrixPoly`, `encodeMatrixPoly_mul_support_subset`, `isRookCode_iff_forall_coeff_mul_eq` |
| Property 1 (`property:decodability`, `main.tex:179-182`) | `IsRookCode`, `IsRookCodeInt` |
| Recovery threshold (`main.tex:185`) | `rookLoad`, `rookRecoveryThreshold`, `rookRecoveryThreshold_two` |
| Polynomial & Base-3 Rook Codes (`main.tex:188-198`) | `isRookCode_polyRook`, `rookRecoveryThreshold_le_sq`, `isRookCode_base3`, `rookRecoveryThreshold_two_pow_le` |
| Theorem 1.1 (`thm:x`, `main.tex:216-220`) | `rookRecoveryThreshold_gt_linear`, `rookRecoveryThreshold_superlinear` |
| Theorem 1.2 (`theorem:lower`, `main.tex:226-229`) | `sumset_superlinear`, `sumset_superlinear_zero_mem` |
| Theorem 1.3 (`thm:y`, `main.tex:241-245`) | `rookRecoveryThreshold_le_exp`, `rookRecoveryThreshold_upper_bound`, `rookRecoveryThreshold_subpolynomial`, `tendsto_log_rookRecoveryThreshold_div_log` |
| Theorem 3.1 (`thm:ruzsa`, `main.tex:288-292`) | `ruzsa_triangle_inequality` |
| Theorem 3.2 (`thm:PR`, `main.tex:295-301`) | `pluennecke_ruzsa_inequality` |
| Lemma 3.3 (`lemma:size_bound`, `main.tex:305-328`) | `card_sum_sub_le` |
| Theorem 3.4 (`theorem:triangleRemoval`, `main.tex:332-335`) | `triangle_removal_lemma`, `triangle_removal_asymptotic` |
| Property 2 (`property:sum`, `main.tex:353-356`) | `modHash_linear_combination` |
| Property 3 (`property:set`, `main.tex:369-374`) | `exists_good_subset_quad_bound` |
| Definition 1 (`def:AP`, `main.tex:403-406`) | `IsArithProg`, `IsNontrivialArithProg`, `threeAPFree_iff_no_nontrivial_threeAP` |
| Theorem 4.1 (`thm:behrend`, `main.tex:410-413`) | `behrend_threeAPFree_exists` |
| LCC & CSA comparison (`main.tex:428-443`) | `lccEncodeMatrixPoly_mul_eval`, `lccEncodeMatrixPoly_mul_natDegree_le`, `csa_product_decomposition` |
| Lemma 5.1 (`lemma:rook_comp`, `main.tex:482-491`) | `rookDelta`, `hornerMatrixEval_eq`, `rook_encoding_mults_le` |
| Lemma 5.2 (`main.tex:494-524`) | `behrend_rookDelta_le`, `behrend_rookDelta_isBigO` |
