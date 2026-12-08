# Composable Coresets for Determinant Maximization: Greedy is Almost Optimal

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Siddharth Gollapudi, Sepideh Mahabadi, and Varun Sivashankar,
*Composable Coresets for Determinant Maximization: Greedy is Almost Optimal* (`arXiv:2309.15286`).

## Source & Attribution

- **Title**: *Composable Coresets for Determinant Maximization: Greedy is Almost Optimal*
- **Author(s)**: Siddharth Gollapudi, Sepideh Mahabadi, Varun Sivashankar
- **Copyright**: Copyright © 2023 Siddharth Gollapudi, Sepideh Mahabadi, Varun Sivashankar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.15286 (`arXiv:2309.15286v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This package formalizes all definitions, algorithms, lemmas, remarks, and theorems in
`main.tex` under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s and zero megatheorem axioms.

Every valid mathematical statement in the paper is proved in full:
- **Definition 1** (`IsLocallyOptimal`), **Algorithm 1** (`IsGreedySeq`, `IsStrictGreedySeq`,
  `IsGreedyOutput`), and **Algorithm 2** (`LocalSearchStep`, `IsLocalSearchOutput`, and finite
  termination `exists_isLocalSearchOutput`).
- **Theorem 2 & Remark 3** (`locally_optimal_composable_coreset` and
  `local_search_composable_coreset`): for all `ε ≥ 0`, local search yields a
  `(2k(1 + ε))^{2k}`-composable coreset for determinant maximization under the standing full-rank
  assumption `0 < maxDet k (P i)`, together with a concrete non-degenerate standing-hypothesis
  witness (`local_search_composable_coreset_witness`).
- **Lemma 6** (`matrix_determinant_lemma`): the Matrix Determinant Lemma, proved by direct recall
  of `PaperLib.LinearAlgebra.Matrix.Woodbury` (`Matrix.det_add_vecMulVec`).
- **Theorem 9** (`greedy_local_optimality_lower_bound`): tightness lower bound showing that for
  every `k ≥ 1`, there exists a `(k + 1)`-point set where a single swap multiplies the volume of a
  greedy output by `√k`.
- **Remark 11** (`prod_one_add_sqrt_lt_two_pow_mul_sqrt_factorial`): the elementary bound
  `∏_{i=2}^k (1 + √i) < 2^k √(k!)`, proved for all `k ≥ 1` (generalizing `k ≥ 7`).

The five central claims asserting polynomial local optimality and `k^{O(k)}` composable-coreset /
offline approximation bounds for the greedy algorithm (**Theorem 4**, **Theorem 5**, **Claim 7**,
**Claim 8**, and **Theorem 10**) do not hold as stated. Each is unconditionally disproved under
all standing hypotheses by an explicit counterexample in Lean 4, and
`greedy_composable_coreset_exponential_lower_bound` further establishes a `2^{Ω(k²)}` distortion
lower bound for greedy composable coresets for every `k ≥ 1`.

## Formalization Notes

Each of the five affected claims below is unconditionally disproved under **standard Lean axioms**
satisfying all standing hypotheses (`1 ≤ k ≤ d`, `1 ≤ m`, `k ≤ (P i).card`, full rank
`0 < maxDet k (P i)`, existence of a greedy output, and strict violation for every valid greedy
output on the constructed point set). No downstream results were omitted due to these
counterexamples, as all five affected claims are directly disproved below.

1. **Shared linear-algebra step in Claims 7 and 8 and Theorem 5 (`main.tex:253-258`, `main.tex:303-308`, `main.tex:385`, `main.tex:398-403`, `main.tex:478`, `arXiv:2309.15286`)**:
   In the proof of Claim 7 (`main.tex:385`), the inequality
   `λ_max((Eᵀ)⁻¹ D⁻¹ E⁻¹) ≤ λ_max(D⁻¹)` is applied to a non-symmetric unit lower-triangular matrix
   `E` whose eigenvalues are all `1`. Likewise, in the proof of Claim 8 (`main.tex:478`), the
   bound `|1 + xᵀ (C')⁻¹ e₁| ≤ 1 + √k · λ_max((C')⁻¹)` uses the largest eigenvalue `1` of the
   non-symmetric unit lower-triangular matrix `(C')⁻¹` in place of its operator norm `‖(C')⁻¹‖₂`.
   Because unit lower-triangular matrices with subdiagonal entries `-c` have inverses whose entries
   grow exponentially as `c (1 + c)^{r - 2}`, both intermediate bounds fail already at `k = 3`
   with `c = 9/10`, `ε = 1/10`:
   - `Papers.arxiv_2309_15286.refute_zero_claim` (Claim 8, `main.tex:398-403`) and
     `Papers.arxiv_2309_15286.refute_local_optimality_theorem` (Theorem 5, `main.tex:253-258`)
     use the 4-point set in `ℝ³` (`k = 3`, `d = 3`, `i = 0`)
     `v₁ = (1, 0, 0)`, `v₂ = (-9/10, 1/10, 0)`, `v₃ = (-9/10, -9/100, 1/100)`,
     `v₄ = (9/10, 9/100, 9/1000)`, where `(v₁, v₂, v₃)` is the strict unique greedy sequence,
     `v₄' = 0`, and replacing `v₁` by `v₄` multiplies the volume by `3.249 > 1 + √3`.
   - `Papers.arxiv_2309_15286.refute_nonzero_claim` (Claim 7, `main.tex:303-308`) embeds the same
     vectors into `ℝ⁴` (`k = 3`, `d = 4`, `i = 0`) with fourth coordinate `1/10000` on `v₄`,
     giving `v₄' ≠ 0`, the same strict unique greedy sequence, and ratio `> 3.249 > √4 = 2`.

2. **Offline greedy approximation bound (Theorem 10, `main.tex:501-506`, `arXiv:2309.15286`)**:
   Theorem 10 deduces `vol(greedy(P)) ≥ maxvol_k(P) / ∏_{i=2}^k (1 + √i)` from Theorem 5. In
   `Papers.arxiv_2309_15286.refute_greedy_offline_approx_theorem` (`k = 8`, `d = 8`), we
   construct a 16-point set in `ℝ⁸` combining scaled basis vectors `100⁻ʲ eⱼ` with scaled rows of
   the `8 × 8` Sylvester–Hadamard matrix `H₃` (`Matrix.sylvesterHadamard` from
   `PaperLib.LinearAlgebra.Matrix.WalshHadamard`), yielding strict unique greedy volume `100⁻²⁸`
   and optimum volume at least `(99/100)⁸ · 4096 · 100⁻²⁸`, with ratio
   `(99/100)⁸ · 4096 > ∏_{i=2}^8 (1 + √i)`.

3. **Composable coreset bound for greedy (Theorem 4, `main.tex:196-201`, `arXiv:2309.15286`)**:
   Theorem 4 applies Theorem 2 with `ε = √k` via Theorem 5 to conclude a
   `(2k(1 + √k))^{2k} = k^{O(k)}`-composable coreset guarantee for Algorithm 1. In
   `Papers.arxiv_2309_15286.greedy_composable_coreset_exponential_lower_bound`, we construct for
   every `k ≥ 1` a family of `k` full-rank point sets in `ℝ^{2k}` built from Householder-rotated,
   recursively scaled Kahan blocks padded with distinct orthogonal tail vectors. Every `P_r` has a
   strict unique greedy output lying in a coordinate box whose union `maxDet_k` is bounded via
   Cauchy–Binet (`Matrix.det_mul_eq_sum_fin_orderEmb`) and Hadamard's inequality
   (`Matrix.norm_det_le_prod_norm_col`), while the unpicked vectors form a lower-triangular matrix
   whose Gram determinant exceeds the greedy union bound by at least
   `(9/10)^{2(k-1)} · (19/10)^{k(k-1)} / (4k)^k = 2^{Ω(k²)}`. Instantiating at `k = 30`,
   `m = 30`, `d = 60` yields `Papers.arxiv_2309_15286.refute_main_composable_coreset_theorem`.

4. **Notation clarification on `\vol(S)` (`main.tex:121`, `arXiv:2309.15286`)**:
   Line 121 verbally writes "the volume squared of a set `S`, denoted by `\vol(S)`", whereas
   all formulas throughout the paper (`main.tex:133, 152, 162, 265, 311, 494`) use `\vol(S)` for
   the parallelotope volume (`√det(Gram)`) satisfying `\maxvol_k² = \maxdet_k`. The formalization
   follows the formulas consistently (`finsetVol` for `\vol`, `finsetDet` for `\vol²`).

## Paper-to-Lean Mapping

| Source item (`main.tex`) | Status | Lean declaration(s) (`Papers.arxiv_2309_15286.*`) |
| :--- | :--- | :--- |
| Definition 1 (`L159-164`) | Formalized | `IsLocallyOptimal` |
| Theorem 2 (`L170-176`) | Proved | `locally_optimal_composable_coreset`, `local_search_composable_coreset`, `local_search_composable_coreset_witness` |
| Remark 3 (`L178-180`) | Proved | Proved for all `ε ≥ 0` in `locally_optimal_composable_coreset` & `local_search_composable_coreset` |
| Theorem 4 (`L196-201`) | Refuted | `refute_main_composable_coreset_theorem`, `greedy_composable_coreset_exponential_lower_bound` |
| Algorithm 1 (`L210-226`) | Formalized | `IsGreedySeq`, `IsStrictGreedySeq`, `IsGreedyOutput`, `exists_isGreedyOutput` |
| Algorithm 2 (`L230-247`) | Formalized | `LocalSearchStep`, `IsLocalSearchOutput`, `exists_isLocalSearchOutput` |
| Theorem 5 (`L253-258`) | Refuted | `refute_local_optimality_theorem` |
| Lemma 6 (`L296-301`) | Proved | `matrix_determinant_lemma` |
| Claim 7 (`L303-308`) | Refuted | `refute_nonzero_claim` |
| Claim 8 (`L398-403`) | Refuted | `refute_zero_claim` |
| Theorem 9 (`L487-495`) | Proved | `greedy_local_optimality_lower_bound` |
| Theorem 10 (`L501-506`) | Refuted | `refute_greedy_offline_approx_theorem` |
| Remark 11 (`L525-528`) | Proved | `prod_one_add_sqrt_lt_two_pow_mul_sqrt_factorial` |

## Module Structure & Upstream Reuse

- [`Papers/arxiv_2309_15286/`](Papers/arxiv_2309_15286/): Top-level export module.
- [`Papers/arxiv_2309_15286/Defs.lean`](Papers/arxiv_2309_15286/Defs.lean): Parallelotope volume/determinant (`finsetVol`,
  `finsetDet`, `maxVol`, `maxDet`), local optimality, greedy and local-search algorithms,
  termination, and Gram–Schmidt notation. Reuses `PaperLib.Geometry.Euclidean.MinHeight`.
- [`Papers/arxiv_2309_15286/LocalSearchCoreset.lean`](Papers/arxiv_2309_15286/LocalSearchCoreset.lean): Matrix Determinant
  Lemma (`PaperLib.LinearAlgebra.Matrix.Woodbury`), Theorem 2 + Remark 3 for all `ε ≥ 0`, Theorem 9,
  Remark 11, and standing-hypothesis witness.
- [`Papers/arxiv_2309_15286/LocalOptimalityRefutation.lean`](Papers/arxiv_2309_15286/LocalOptimalityRefutation.lean):
  Coordinate-prefix projection machinery and unconditional refutations of Claim 8, Theorem 5,
  Claim 7, and Theorem 10 (reusing `PaperLib.LinearAlgebra.Matrix.WalshHadamard`).
- [`Papers/arxiv_2309_15286/ComposableCoresetRefutation.lean`](Papers/arxiv_2309_15286/ComposableCoresetRefutation.lean):
  Householder-rotated Kahan block construction, strict greedy uniqueness, Cauchy–Binet
  (`PaperLib.LinearAlgebra.Matrix.Adjugate`) and Hadamard
  (`PaperLib.LinearAlgebra.Matrix.GramCauchySchwarz`) box bound, exponential `2^{Ω(k²)}` lower
  bound, and unconditional refutation of Theorem 4.
