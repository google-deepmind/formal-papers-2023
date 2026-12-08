# A Note on Property Testing of the Binary Rank

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Nader H. Bshouty, *"A Note on Property Testing of the Binary Rank"* (`arXiv:2301.04406`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *A Note on Property Testing of the Binary Rank*
- **Author(s)**: Nader H. Bshouty
- **Copyright**: Copyright © 2023 Nader H. Bshouty (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.04406 (`arXiv:2301.04406v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This package formalizes all compiled definitions, lemmas, claims, algorithms, and theorems in `main.tex` (Sections 1–5) under standard Lean axioms. Sections wrapped in `\ignore{...}` (`main.tex:577-608` and `main.tex:642-686`) are not part of the compiled document.

The property-testing model is built directly on upstream `Cslib.ProbOracleComp` (worst-case query complexity via `Cslib.ProbOracleComp.IsQueryBounded`) and `Cslib.Code.nonadaptive` (for genuinely non-adaptive testers whose queried coordinates depend solely on private randomness), together with Mathlib's Harris–Kleitman inequality (`IsLowerSet.le_card_inter_finset`) for Sgall's intersection theorem and Mathlib's harmonic-number bound (`harmonic_le_one_add_log`) for the hyperbolic query count.

Two minor statement discrepancies discovered in the compiled preprint (both repairable without affecting the main Theorems 1 and 2) are accompanied by compiling counterexamples and sharp repairs; see [Formalization Notes](#formalization-notes).

## Modules

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2301_04406/Defs.lean` | `(0, 1)`-matrices, `s`-binary covers and rank (`sBinaryRank`), `binomLe`, `rowCount`/`colCount`, `IsNewRow`/`IsNewCol`, `HasDistinctRowsOn`/`HasDistinctColsOn`, and matrix property testing (`MatrixTester`, `acceptProb`, `matrixDist`, `IsClose`, `IsFar`, `IsOneSidedMatrixTester`, `IsNonAdaptiveMatrixTester`). |
| `Papers/arxiv_2301_04406/BinaryRankBounds.lean` | Sections 2–3: factorization characterization (Lemma 1 / `\ref{DDD}`), row/column count bounds (Lemma 2 / `\ref{drc}`), new row/column equivalence (Lemma 3 / `\ref{ngivesn}`), Sgall's bound via Harris–Kleitman (Lemma 6 / `\ref{kkeeyy}`), `r(M) c(M) ≤ \binom{d}{\le s} 2^d` (Lemma 4 / `\ref{rank}`), and sharpness matrix (Lemma 5 / `\ref{Eq}`). |
| `Papers/arxiv_2301_04406/SubmatrixExtension.lean` | Section 4.1 structural claims: submatrix retraction claim (`main.tex:412-425`) and the `\varepsilon/3` extension trichotomy (Claim `\ref{ranks}`, `main.tex:428-439`). |
| `Papers/arxiv_2301_04406/AdaptiveCore.lean` | Section 4.1 algorithm `Adaptive-Test-Rank` (Figure 1), non-adaptive `d = 0` tester (`zeroMatrixTester`), repaired worst-case query bound `3 \binom{d}{\le s} 2^d t + 1`, and `StateInv` (Distinctness Claim, `main.tex:398-405`). |
| `Papers/arxiv_2301_04406/AdaptiveAnalysis.lean` | Section 4.1 completeness (`main.tex:386-407`), soundness (`main.tex:441-457`), and adaptive rank-at-most-`d` tester (`adaptiveAtMostTester`, Theorem 1 `\le d` half). |
| `Papers/arxiv_2301_04406/AdaptiveCounterexample.lean` | Explicit `(3t+1) × (3t+1)` rank-`1` counterexample showing `Adaptive-Test-Rank` makes `9t + 1` pairwise distinct queries `> 8t = 2 \binom{1}{\le 1} 2^1 t` (`main.tex:346-348`). |
| `Papers/arxiv_2301_04406/NonAdaptiveSchedule.lean` | Section 4.2 hyperbolic query set, harmonic bound `\sum_{i=1}^T \lfloor T/i \rfloor \le T(1 + \log T)`, Lemma `\ref{TDR}` tape-cursor bounds, hyperbolic table adequacy (`main.tex:566-570`), and deterministic table-vs-full-matrix tape equivalence. |
| `Papers/arxiv_2301_04406/NonAdaptiveTester.lean` | Section 4.2 distributional tape-to-online coupling, `Non-Adaptive-Test-Rank` (Figure 2) via `Cslib.Code.nonadaptive`, exact acceptance-probability equivalence with `Adaptive-Test-Rank`, and non-adaptive rank-at-most-`d` tester (`nonAdaptiveAtMostTester`, Theorem 2 `\le d` half). |
| `Papers/arxiv_2301_04406/ExactRank.lean` | Section 5: single-row/column rank perturbation (Lemma `\ref{ChRC}`), counterexample to unguarded Lemma `\ref{EEE}` and exact-rank reduction, repaired Lemma `\ref{EEE}` under `d \le \min(n, m)`, `fullQueryExactTester`, repaired exact-rank testers (`adaptiveExactTester`, `nonAdaptiveExactTester`), full headline Theorems 1–2 (`\ref{TH1}`, `\ref{TH2}`), and `4 × 4` joint non-vacuity witness. |
| `Papers/arxiv_2301_04406/` | Root export module re-exporting all submodules. |

## Compiled Result Mapping

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2301_04406` |
| :--- | :--- |
| Theorem 1 (`\label{TH1}`, `main.tex:127-129`) | `theorem_TH1_atMost`, `theorem_TH1_exact` |
| Theorem 2 (`\label{TH2}`, `main.tex:131-133`) | `theorem_TH2_atMost`, `theorem_TH2_exact`, `nonAdaptiveAtMostQueryBound_le` |
| Lemma 1 (`\label{DDD}`, `main.tex:180-194`) | `hasSBinaryRankLe_iff_exists_mul`, `isLeast_sBinaryRank_mul` |
| Lemma 2 (`\label{drc}`, `main.tex:197-202`) | `rowCount_mul_le`, `colCount_mul_le` |
| Lemma 3 (`\label{ngivesn}`, `main.tex:208-215`) | `not_isNewRow_insert_iff_not_isNewCol_insert` |
| Lemma 4 (`\label{rank}`, `main.tex:220-223`) | `rowCount_mul_colCount_le` |
| Lemma 5 (`\label{Eq}`, `main.tex:224-226`) | `exists_matrix_sBinaryRank_eq_and_rowCount_mul_colCount_eq` |
| Lemma 6 (`\label{kkeeyy}`, `main.tex:230-232`, Sgall 1999) | `sgall_cross_inter_card_mul_le` |
| Figure 1 (`Adaptive-Test-Rank`, `main.tex:267-335`) & query bound (`main.tex:346-348`) | `adaptiveTestRankCore`, `isQueryBounded_adaptiveTestRankCore` (repaired), `not_isQueryBounded_two_mul_adaptiveTestRankCore` (counterexample) |
| Distinctness Claim (`main.tex:398-405`) & completeness (`main.tex:386-407`) | `StateInv`, `acceptProb_adaptiveTestRankCore_eq_one` |
| Retraction Claim (`main.tex:412-425`) | `rowCount_colCount_sBinaryRank_of_retracts` |
| Extension Trichotomy Claim (`\label{ranks}`, `main.tex:428-439`) | `far_submatrix_extension_trichotomy` |
| Soundness (`main.tex:441-457`) | `acceptProb_adaptiveTestRankCore_le`, `acceptProb_adaptiveTestRankCore_le_one_third` |
| Figure 2 (`Non-Adaptive-Test-Rank`, `main.tex:472-495`), Lemma `\ref{TDR}` (`main.tex:498-562`), & query bound (`main.tex:566-575`) | `nonAdaptiveTestRankCore`, `isNonAdaptive_nonAdaptiveTestRankCore`, `rowTapeUpper_and_colTapeUpper_le_paper`, `hyperbolic_step_bound`, `hyperbolicQueryCount_le`, `acceptProb_nonAdaptiveTestRankCore_eq` |
| Lemma `\ref{ChRC}` (`main.tex:613-618`) | `sBinaryRank_le_add_one_of_diff_one_row`, `abs_sub_sBinaryRank_le_one_of_diff_one_row`, `abs_sub_sBinaryRank_le_one_of_diff_one_col`, `abs_sub_sBinaryRank_le_matrixDist` |
| Lemma `\ref{EEE}` (`main.tex:620-628`) & exact-rank reduction (`main.tex:631-637`) | `isClose_sBinaryRank_eq_of_isClose_le`, `isFar_sBinaryRank_le_of_isFar_eq`, `lemma_EEE_counterexample_of_gt_min` (counterexample), `fullQueryExactTester`, `adaptiveExactTester`, `nonAdaptiveExactTester` |

## Formalization Notes

1. **Worst-case query constant of `Adaptive-Test-Rank` (`main.tex:346-348`, `arXiv:2301.04406`)**:
   The query-complexity calculation in Section 4.1 states an upper bound of $2 \binom{d}{\le s} 2^d t$ queries. However, when the final iteration fails both the row search and the column search and proceeds to the pair search, the cumulative number of distinct matrix-entry queries can exceed $2 \binom{d}{\le s} 2^d t$. Specifically, for $d = 1, s = 1$ (where $2 \binom{1}{\le 1} 2^1 t = 8t$) and every $t \ge 1$, on the $(3t + 1) \times (3t + 1)$ rank-$1$ $(0, 1)$-matrix `Papers.arxiv_2301_04406.counterexampleMatrix`, `Adaptive-Test-Rank` has a supported accepting execution making $9t + 1$ pairwise distinct queries (`Papers.arxiv_2301_04406.exists_distinct_query_run_exceeding_two_mul`, `Papers.arxiv_2301_04406.not_isQueryBounded_two_mul_adaptiveTestRankCore`). Because all $9t + 1$ queried entries are pairwise distinct and no sampled index repeats a row in $X$ or column in $Y$, the discrepancy persists even under query memoization or sampling without replacement from $[n] \setminus X$ and $[m] \setminus Y$. We prove the sharp worst-case bound $3 \binom{d}{\le s} 2^d t + 1$ (`Papers.arxiv_2301_04406.isQueryBounded_adaptiveTestRankCore`), which preserves the $O(\binom{d}{\le s} 2^d d / \varepsilon)$ bound of Theorem 1 (`\ref{TH1}`).

2. **Dimension hypothesis $d \le \min(n, m)$ in Lemma `\ref{EEE}` and the exact-rank reduction (`main.tex:620-637`, `arXiv:2301.04406`)**:
   The proof of Lemma `\ref{EEE}` overwrites the top-left $d \times d$ submatrix of $H$ with the identity matrix $I_d$, which requires $d \le \min(n, m)$. Without this hypothesis, at $n = 1, m = 100, d = 2, s = 1, \varepsilon = 1/2$, the zero matrix $M = 0$ satisfies $nm = 100 \ge 16 = 2 d^2 / \varepsilon$ and is $\varepsilon$-close to $\mathrm{br}_1 \le 2$, yet no $1 \times 100$ matrix has $1$-binary rank $2$; consequently $M$ is not $(\varepsilon + d^2 / (nm))$-close to $\mathrm{br}_1 = 2$ and is $\varepsilon$-far from $\mathrm{br}_1 = 2$, while running the rank-at-most-$d$ tester at proximity $\varepsilon / 2 = 1/4$ accepts $M$ with probability $1$ (`Papers.arxiv_2301_04406.lemma_EEE_counterexample_of_gt_min`). We prove the repaired Lemma `\ref{EEE}` under $0 < n$, $0 < m$, and $d \le \min(n, m)$ (`Papers.arxiv_2301_04406.isClose_sBinaryRank_eq_of_isClose_le`, `Papers.arxiv_2301_04406.isFar_sBinaryRank_le_of_isFar_eq`), and prepend a $0$-query non-adaptive rejection guard when $\min(n, m) < d$ in `Papers.arxiv_2301_04406.adaptiveExactTester` and `Papers.arxiv_2301_04406.nonAdaptiveExactTester`. Both Theorems 1 and 2 (`\ref{TH1}`, `\ref{TH2}`) hold unconditionally for all $n, m, d \in \mathbb{N}$, $s \ge 1$, and $\varepsilon > 0$.

3. **Explicit constants, sampling alignment, and boundary cases**:
   - Both `Adaptive-Test-Rank` and `Non-Adaptive-Test-Rank` draw independent uniform row and column indices with replacement (`Cslib.ProbComp.unifFin`), giving exact equality of acceptance probabilities (`Papers.arxiv_2301_04406.acceptProb_nonAdaptiveTestRankCore_eq`) for every $t \ge 2$ with table size $T = 4 \binom{d}{\le s} 2^d t^2$ via the tight shifted tape-cursor bounds `rowTapeUpper` and `colTapeUpper` (which also imply the paper's verbatim Lemma `\ref{TDR}` bounds in `Papers.arxiv_2301_04406.rowTapeUpper_and_colTapeUpper_le_paper`).
   - Explicit concrete trial counts $t = \lceil 9 d / \varepsilon \rceil$ (adaptive) and $t = \max(2, \lceil 9 d / \varepsilon \rceil)$ (non-adaptive) yield the concrete soundness bound $4^d e^{-3d} \le (4/13)^d \le 1/3$ for all $d \ge 1$.
   - The boundary cases $n = 0$, $m = 0$, and $d = 0$ are handled explicitly, using `Papers.arxiv_2301_04406.zeroMatrixTester` ($\lceil 2 / \varepsilon \rceil$ non-adaptive queries) for $d = 0$.
   - Non-vacuity of all four headline theorems is witnessed on concrete $4 \times 4$ matrices in `Papers.arxiv_2301_04406.joint_nonvacuity_witness`.
