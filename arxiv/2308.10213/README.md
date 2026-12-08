# Formalization of *The boundary of Rauzy fractal and discrete tilings*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Woojin Choi, Hyosang Kang, Jeonghoon Lee (arXiv metadata: Jeonghoon Rhee),
and Youchan Oh, *The boundary of Rauzy fractal and discrete tilings*, `arXiv:2308.10213v1`.

## Source & Attribution

- **Title**: *The boundary of Rauzy fractal and discrete tilings*
- **Author(s)**: Woojin Choi, Hyosang Kang, Jeonghoon Rhee, Youchan Oh
- **Copyright**: Copyright © 2023 Woojin Choi, Hyosang Kang, Jeonghoon Rhee, Youchan Oh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.10213 (`arXiv:2308.10213v1`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

*(Bibliographic note: the compiled LaTeX source `rauzy-fractal.tex` lists the third author as Jeonghoon Lee, while the arXiv submission metadata records Jeonghoon Rhee.)*

## Scope

- All formalized theorems are proved unconditionally in **Lean 4 (`v4.36.0`) with standard axioms** (`propext`, `Classical.choice`, `Quot.sound`), exported through [`Papers/arxiv_2308_10213/`](Papers/arxiv_2308_10213/) under `namespace Papers.arxiv_2308_10213`.
- **Covered**: All formalizable mathematical definitions, lemmas, propositions, and main theorems across Sections 2–5 of `rauzy-fractal.tex` (`arXiv:2308.10213v1`), together with explicit Lean counterexamples and repaired statements for each mathematical discrepancy recorded in [Formalization Notes](#formalization-notes).
- **Outside formal scope**: Section 1 cites the Pisot conjecture and the pure discrete spectrum conjecture purely as background motivation and proves nothing from them; decimal approximations printed in Tables 1–2 and Section 5 (used for visualization) are replaced by exact algebraic/Perron characterizations; heuristic boundary-rasterization commentary in Section 3 (such as discarding ancestor cells to plot fractal boundaries and visual "estuaries") is informal visualization guidance rather than a formal theorem.

## Section-to-Module Mapping

| Source Section / Content | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| Section 2: word vectors, substitutions `σ₀`–`σ₃`, Pisot matrices, Perron eigenvector limit, contracting plane, Pisot domains, 2D Gram–Schmidt coordinates | [`Basic.lean`](Papers/arxiv_2308_10213/Basic.lean) | `wordVec`, `substMatrix`, `IsPisotSubst`, `sigma0`–`sigma3`, `tribonacciWord`, `tribonacciWord_succ_succ_succ`, `rauzyPisot`, `tendsto_normalized_wordVecReal_of_isPrimitive`, `contractingPlane`, `contractingProj`, `pisotDomainAt`, `pisotDomain`, `gramSchmidtBasis3`, `planeCoords`, `uVecOf` |
| Section 3 preliminaries: tribonacci lengths & infinite word, explicit eigenvector `[λ^2, λ, 1]`, `ℤ^3` projection injectivity, Rauzy points, unique word length, shifted-prefix addition | [`RauzyWord.lean`](Papers/arxiv_2308_10213/RauzyWord.lean) | `tribonacciLen`, `tribonacciInf`, `isPrefix_tribonacciWord_iff`, `rauzyEigenvector`, `rauzyCoords`, `rauzyCoords_intVec_injective`, `tendsto_normalized_wordVecReal_tribonacci`, `rauzyPoint`, `rauzyDomainAt2D`, `rauzySet`, `rauzyPoint_injective`, `rauzyLength`, `rauzyLength_add`, `rauzyPoint_add_tribonacciLen_of_lt`, `add_rauzyPoint_tribonacciLen_mem_rauzySet` |
| Section 3 (`\label{thm:main-1}`, Figures 3–5): base points `b_n` and `b_i^(j)`, A-layers `V_i` and sublayers `V_i^(j)`, hexagonal cells, Theorem 1 (`R = ⋃_{i ∈ ℤ} V_i`), Section 3 errata | [`ConstructionA.lean`](Papers/arxiv_2308_10213/ConstructionA.lean) | `rauzyU`, `rauzyBasePoint`, `rauzyLayerBase`, `aLayerPart`, `aLayer`, `aChild`, `aCell`, `mem_aLayer_iff_tribonacciLen`, `iUnion_Icc_aLayer_eq`, `aLayer_eq_sdiff`, `aLayer_pairwise_disjoint`, `rauzySet_eq_iUnion_aLayer` |
| Section 4 (`\label{thm:main-2}`, Figure 6): B-vectors `s_i^(j)`, closed forms & partial sums, B-layers `W_i`, trimmed concatenation of `[a_6]`, sharp sandwiching `V_i ⊂ W_i ⊆ V_i ∪ V_{i+1}^(0)`, Theorem 2 (`R = ⋃_{i ∈ ℤ} W_i`), Section 4 errata | [`ConstructionB.lean`](Papers/arxiv_2308_10213/ConstructionB.lean) | `bVec`, `bVecSum`, `bLayer`, `bChild`, `bCell`, `bCell_eq_aCell`, `tribonacciWord_six_eq_trimmed_concat`, `bMaxLen`, `aLayer_ssubset_bLayer`, `bLayer_subset_aLayer_union_succ_zero`, `rauzySet_eq_iUnion_bLayer` |
| Section 5 (`\label{sec_discrete_tiling_plane}`, Table 2, `\begin{conj*}`): replicate words, `IsSelfReplicating`, Table 2 witnesses, B-type domains `W`, tiling translates, conjecture & disproof | [`SelfReplicating.lean`](Papers/arxiv_2308_10213/SelfReplicating.lean) | `replicateWord`, `IsSelfReplicating`, `repMatrix`, `isSelfReplicating_of_isPrimitive`, `word0120`–`word2010`, `selfRepS`, `selfRepLayer`, `selfRepDomain`, `tilingVec01`–`tilingVec02`, `tilingTranslate`, `SelfReplicatingDiscreteTilingConjecture`, `tilingTranslate_one_one_zero_eq_zero_zero_one`, `countable_selfRepDomain`, `not_selfReplicatingDiscreteTilingConjecture` |
| Top-level package export | [`Papers/arxiv_2308_10213/`](Papers/arxiv_2308_10213/) | Re-exports all five modules above |

## Typographical Clarifications in `arXiv:2308.10213v1`

In addition to the mathematical statement discrepancies analyzed in [Formalization Notes](#formalization-notes), the following typographical slips in `rauzy-fractal.tex` (`arXiv:2308.10213v1`) were resolved directly during formalization:

- **Equations (7)–(8) (`\label{eqn:pisot-examples-3}`–`\label{eqn:pisot-examples-4}`, lines 182–183)**: the second and third columns print `\sigma_1` and `\sigma_2` where `\sigma_2` and `\sigma_3` are intended; all three substitutions `\sigma_1, \sigma_2, \sigma_3` share `[1] \mapsto [2]` and `[2] \mapsto [0]`, matching Table 1.
- **Line 566 vs. line 571 (Figure 5 caption vs. body text)**: the caption refers to "first 43 Rauzy points" while the text writes "first 51 Rauzy points"; Figure 5 actually depicts the origin `x` together with `x_0, \dots, x_{42}` (`44` points), while Figure 6b depicts `x` together with `x_0, \dots, x_{50}` (`52` points).
- **Line 617**: prints `x \in V_{i-1}` in the proof setup where `x \in V_{i-2}` (line 577, giving `L(x) < L(b_{i-1}^{(0)})`) is intended.
- **Line 770**: prints `\mathbf x^{(6)}` where `\mathbf x^{(5)}` (Equation `\eqref{eqn:points-vi-6}`) is intended.
- **Lines 1004–1005**: prints `(i-1)`-layer / `i`-layer "of type A" where "of type B" is intended.
- **Equations (56)–(58) (`\label{eqn:ui-self}`, lines 1145–1154)**: print `n` where the alphabet size `d` is intended, and print indices `\mathbf u_j` and `a_j` where `\mathbf u_{w_j}` and `w_j` (`w.get j`) are intended.

## Formalization Notes

This document records mathematical statement discrepancies found while formalizing the compiled LaTeX source (`rauzy-fractal.tex`, `arXiv:2308.10213v1`, strictly before `\end{document}`) of Woojin Choi, Hyosang Kang, Jeonghoon Lee (arXiv metadata: Jeonghoon Rhee), and Youchan Oh, *The boundary of Rauzy fractal and discrete tilings*. Each entry cites the exact compiled location, summarizes the discrepancy, gives the Lean 4 counterexample proving the falsity of the printed statement under the paper's standing conventions, and identifies the repaired theorem proved in Lean 4.

---

### 1. Table 1 (`\label{tab:pisot-mat}`, lines 218–250): Matrix Transpose Convention for `\sigma_1, \sigma_2, \sigma_3`

- **Compiled source (`arXiv:2308.10213v1`, `rauzy-fractal.tex`, lines 206–250)**: Equation `\eqref{eqn:an1m}` defines the substitution matrix `M` associated with a substitution `\sigma` by `\mathbf v_{n+1} = M \mathbf v_n` on column word vectors `\mathbf v_n`. While Table 1 lists this column-action matrix for `\sigma_0`, the `3 × 3` matrices printed in Table 1 for `\sigma_1`, `\sigma_2`, and `\sigma_3` are the transposes of `substMatrix sigma_i` (satisfying row-vector action rather than `\mathbf v_{n+1} = M \mathbf v_n`).
- **Lean counterexamples (`Papers/arxiv_2308_10213/Basic.lean`)**:
  - `table1Matrix1_eq_transpose`, `table1Matrix2_eq_transpose`, `table1Matrix3_eq_transpose`: each printed Table 1 matrix equals `(substMatrix sigma_i)ᵀ`.
  - `table1Matrix1_mulVec_ne`, `table1Matrix2_mulVec_ne`, `table1Matrix3_mulVec_ne`: left-multiplying the word vector `wordVec [0] = (1, 0, 0)ᵀ` by `table1Matrix{1,2,3}` disagrees with `wordVec (sigma_i.expand [0])`. (Transposition preserves the characteristic polynomials and Pisot numbers listed in Table 1.)
- **Repaired statements (`Basic.lean`)**: `substMatrix_sigma1`, `substMatrix_sigma2`, `substMatrix_sigma3`, and `wordVec_iterWord_succ` (`wordVec (σ.iterWord a (n + 1)) = substMatrix σ *ᵥ wordVec (σ.iterWord a n)`).

---

### 2. Section 3, Equation `\eqref{eqn:vir}` (line 527): Cumulative vs. Single-Layer Characterization of `V_i`

- **Compiled source (`arXiv:2308.10213v1`, `rauzy-fractal.tex`, lines 525–528)**: Claims that for all `i ≥ 0`,
  $$V_i = R_{3i+3} - \{\mathbf b_{3i+3}\}.$$
- **Discrepancy**: By Equation `\eqref{eqn:rn}`, `\mathbf 0 \in R_{3i+3}`, and `\mathbf b_{3i+3} \ne \mathbf 0`, so `\mathbf 0 \in R_{3i+3} \setminus \{\mathbf b_{3i+3}\}`. However, by Equations `\eqref{eqn:vi-layer-1}`–`\eqref{eqn:vi-layer-6}`, every point in `V_i` (`i \ge 0`) has word length at least `L(\mathbf b_{3i}) \ge 1`, so `\mathbf 0 \notin V_i` (and more generally, points of earlier layers `V_k` for `-1 \le k < i` are missing from `V_i`). The proof itself implicitly reflects this at line 700, writing `V_i^{(0)} \cup V_i^{(1)} \cup V_i^{(2)} \subset (R_{3i+3} - \{\mathbf b_{3i+3}\}) - (R_{3i} - \{\mathbf b_{3i}\})`.
- **Lean counterexample (`Papers/arxiv_2308_10213/ConstructionA.lean`)**:
  - `aLayer_ne_sdiff (i : ℕ) : aLayer (i : ℤ) ≠ rauzyDomainAt2D (3 * i + 3) \ {rauzyBasePoint (3 * i + 3)}` (holds for every `i : ℕ`).
- **Repaired statements (`ConstructionA.lean`)**:
  - `iUnion_Icc_aLayer_eq (n : ℕ)`: `\bigcup_{k=-1}^n V_k = R_{3n+3} \setminus \{\mathbf b_{3n+3}\}`.
  - `aLayer_eq_sdiff (i : ℕ)`: `V_i = (R_{3i+3} \setminus \{\mathbf b_{3i+3}\}) \setminus (R_{3i} \setminus \{\mathbf b_{3i}\})`.

---

### 3. Section 3 Proof-Step Length Bounds (`\eqref{eqn:lw-6}`, `\eqref{eqn:lw-7}`, and line 655)

- **Compiled source (`arXiv:2308.10213v1`, `rauzy-fractal.tex`, lines 627, 632, 655)**:
  1. Line 627: writes `L(\mathbf x_4) < L(\mathbf b_{3i-3}) + L(\mathbf b_{3i-1}) + L(\mathbf b_{3i-3}) \le L(\mathbf b_{3i-1}) + L([\mathbf a_{3i-2}])`. In fact, `2 L(\mathbf b_{3i-3}) > L(\mathbf b_{3i-2})` already at `i = 2` (`2 \cdot 7 = 14 > 13`), and the outer inequality `L(\mathbf x_4) \le L(\mathbf b_{3i-1}) + L(\mathbf b_{3i-2})` fails at `i = 3` for `\mathbf x = \mathbf x_{43} \in V_1` (`L(\mathbf x_4) = 43 + 44 + 149 = 236 > 230 = 149 + 81`).
  2. Line 632: writes `L(\mathbf x_5) \le L(\mathbf b_{3i-6}) + L(\mathbf b_{3i-1}) + L(\mathbf b_{3i-2})`. At `i = 2` with `\mathbf x = \mathbf x_6 \in V_0`, `L(\mathbf x_5) = 6 + 13 + 24 = 43 > 38 = 1 + 24 + 13 = L(\mathbf b_0) + L(\mathbf b_5) + L(\mathbf b_4)`.
  3. Line 655: writes `L(\mathbf x_j) \le L(\mathbf b_{i-1}^{(2)}) + L(\mathbf b_i^{(0)})` for `0 \le j \le 9`. At `i = 2`, `j = 9`, with `\mathbf x = \mathbf x_6 \in V_0`, `\mathbf x_9 = \mathbf x_2 + \mathbf b_2^{(0)} = \mathbf x_{70}` has length `70 > 68 = 24 + 44 = L(\mathbf b_5) + L(\mathbf b_6)`.
- **Lean counterexamples (`Papers/arxiv_2308_10213/ConstructionA.lean`)**:
  - `not_two_tribonacciLen_3_le_4`
  - `not_lw6_at_three`
  - `not_lw7_at_two`
  - `not_xj_bound_at_two`
- **Repaired proof (`RauzyWord.lean`, `ConstructionA.lean`)**: `mem_aLayer_iff_tribonacciLen` and `rauzySet_eq_iUnion_aLayer` (Theorem 1) are proved without those intermediate inequalities via `rauzyPoint_add_tribonacciLen_of_lt` (handling all `l < L_n`, together with the `L_{3i+2}` decomposition for `\mathbf x^{(2)}` when `l > L_{3i-1}`).

---

### 4. Section 4, Equation `\eqref{eqn:viwi}` (line 1052): Upper Inclusion `W_i \subset V_{i+1}^{(0)}`

- **Compiled source (`arXiv:2308.10213v1`, `rauzy-fractal.tex`, lines 1050–1053)**: States that for all `i \ge 0`,
  $$V_i \subset W_i \subset V_{i+1}^{(0)}.$$
- **Discrepancy**: The strict lower inclusion `V_i \subset W_i` holds for all `i \ge 0`, since `\mathbf b_{i+1}^{(0)} \in W_i \setminus V_i`. However, `W_i \subset V_{i+1}^{(0)}` is false for every `i \ge 0`: `\mathbf b_i^{(0)} \in V_i \subset W_i` has word length `L(\mathbf b_{3i}) < L(\mathbf b_{3i+3})`, whereas every point of `V_{i+1}^{(0)}` has word length at least `L(\mathbf b_{3i+3})`.
- **Lean counterexample (`Papers/arxiv_2308_10213/ConstructionB.lean`)**:
  - `not_bLayer_subset_aLayerPart_succ_zero (i : ℕ) : ¬ (bLayer (i : ℤ) ⊆ aLayerPart (i + 1) 0)` (holds for every `i : ℕ`).
- **Repaired statements (`ConstructionB.lean`)**:
  - `aLayer_ssubset_bLayer (i : ℕ)`: `V_i \subset W_i`.
  - `bLayer_subset_aLayer_union_succ_zero (i : ℕ)`: `W_i \subseteq V_i \cup V_{i+1}^{(0)}`.
  - `iUnion_bLayer_eq_iUnion_aLayer` and `rauzySet_eq_iUnion_bLayer` (`R = \bigcup_{i \in \mathbb Z} W_i`, proving Theorem 2 cleanly from the repaired sandwiching).

---

### 5. Section 4, Equation `\eqref{eq-sn1-bn}` (lines 1094 and 1098): Induction-Step Identities

- **Compiled source (`arXiv:2308.10213v1`, `rauzy-fractal.tex`, lines 1093–1102)**:
  - Line 1094 prints `\mathbf s_{k+1}^{(0)} = \mathbf s_{k+1}^{(2)} = \mathbf s_{k+1}^{(4)} + \mathbf s_{k+1}^{(6)} = \mathbf b_k^{(0)} + \mathbf b_k^{(1)} + \mathbf b_k^{(2)} = \mathbf b_{k+1}^{(0)}` (printing `+` where `=` is intended).
  - Line 1098 prints `\mathbf s_{k+1}^{(1)} = \mathbf s_{k+1}^{(5)} = \mathbf b_k^{(1)} + \mathbf b_k^{(2)} = \mathbf b_{k+1}^{(0)} - \mathbf b_{k+1}^{(0)}` (printing `\mathbf b_{k+1}^{(0)} - \mathbf b_{k+1}^{(0)}` where `\mathbf b_{k+1}^{(1)} - \mathbf b_{k+1}^{(0)}` is intended).
- **Discrepancy**: Since `\mathbf s_{k+1}^{(4)} = \mathbf s_{k+1}^{(6)} = \mathbf b_{k+1}^{(0)} \ne \mathbf 0`, their sum equals `2 \mathbf b_{k+1}^{(0)} \ne \mathbf b_{k+1}^{(0)}`; and `\mathbf b_{k+1}^{(0)} - \mathbf b_{k+1}^{(0)} = \mathbf 0`, whereas `\mathbf s_{k+1}^{(1)} = \mathbf b_{k+1}^{(1)} - \mathbf b_{k+1}^{(0)} \ne \mathbf 0` by injectivity of `rauzyPoint`.
- **Lean counterexamples (`Papers/arxiv_2308_10213/ConstructionB.lean`)**:
  - `bVec_succ_four_add_six_ne (k : ℕ)` (holds for every `k : ℕ`).
  - `bVec_succ_one_ne_sub_self (k : ℕ)` (holds for every `k : ℕ`).
- **Repaired identities (`ConstructionB.lean`)**: `bVec_apply_zero`–`bVec_apply_six`.

---

### 6. Section 5 Conjecture (`\begin{conj*}`, lines 1257–1266): Discrete Tiling by `\mathbb Z^3`-Translates of `W`

- **Compiled source (`arXiv:2308.10213v1`, `rauzy-fractal.tex`, lines 1257–1266)**: Conjectures that for every self-replicating word `[\mathbf w]` on three letters, defining `W` by `\eqref{eqn:w-self}` and `W_{\mathbf c} = W + c_{01}\mathbf u_{01} + c_{12}\mathbf u_{12} + c_{02}\mathbf u_{02}` for `\mathbf c \in \mathbb Z^3` (with `\mathbf u_{ij} = \mathbf u_i - \mathbf u_j` from `\eqref{eqn:u01}`), one has `W_{\mathbf c_1} \cap W_{\mathbf c_2} = \emptyset` for `\mathbf c_1 \ne \mathbf c_2` and `\mathbb R^2 = \bigcup_{\mathbf c \in \mathbb Z^3} W_{\mathbf c}`.
- **Discrepancies**: The conjecture as stated fails for two independent structural reasons:
  1. *Linear dependence among the three translation vectors*: Because `\mathbf u_{01} + \mathbf u_{12} = (\mathbf u_0 - \mathbf u_1) + (\mathbf u_1 - \mathbf u_2) = \mathbf u_0 - \mathbf u_2 = \mathbf u_{02}`, the translates for `\mathbf c_1 = (1, 1, 0)` and `\mathbf c_2 = (0, 0, 1)` coincide identically (`W_{(1,1,0)} = W_{(0,0,1)}`, and likewise `\overline{W_{(1,1,0)}} = \overline{W_{(0,0,1)}}` after taking topological closures). Since `\mathbf 0 \in W_{-1} \subseteq W`, these two translates are never disjoint (even after closure). To avoid redundant translates, the lattice must be indexed by a two-generator basis such as `\mathbb Z \mathbf u_{01} + \mathbb Z \mathbf u_{12}` (with `6`-neighbor adjacency `±\mathbf u_{01}, ±\mathbf u_{12}, ±(\mathbf u_{01}+\mathbf u_{12})`).
  2. *Countability*: By `\eqref{eqn:wiwi-1}` and `\eqref{eqn:w-self}`, `W = \bigcup_{i=-1}^\infty W_i` is a countable set of discrete points, so `\bigcup_{\mathbf c \in \mathbb Z^3} W_{\mathbf c}` is countable and cannot cover the uncountable Euclidean plane `\mathbb R^2`. (A genuine covering statement would require taking the topological closure `\overline{W}` or ambient fractal tile, together with a non-redundant 2D lattice.)
- **Lean counterexamples (`Papers/arxiv_2308_10213/SelfReplicating.lean`)**:
  - `tilingTranslate_one_one_zero_eq_zero_zero_one` and `not_disjoint_tilingTranslate_one_one_zero_zero_zero_one`
  - `closure_tilingTranslate_one_one_zero_eq_zero_zero_one` and `not_disjoint_closure_tilingTranslate_one_one_zero_zero_zero_one`
  - `countable_selfRepDomain`, `countable_iUnion_tilingTranslate`, `iUnion_tilingTranslate_ne_univ`
  - `exists_tiling_obstruction_word0120` (instantiated on `word0120`, `"0120"` from Table 2, with rigorously proved primitive replication matrix and strictly positive unit limit `vInf`)
  - `not_selfReplicatingDiscreteTilingConjecture : ¬ SelfReplicatingDiscreteTilingConjecture`
