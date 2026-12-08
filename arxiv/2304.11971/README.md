# Switchover Phenomenon for General Graphs (`arXiv:2304.11971v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source file: `swtichover_2023_april.tex` (`arXiv:2304.11971v1`, Keliger–Lovász–Móri–Ódor, *"Switchover phenomenon for general graphs"*).

All three items below are minor boundary or sign discrepancies in intermediate statements; every downstream main theorem in the paper (Theorem 2.4, Corollary 2.6, Lemma 2.12, Theorem 2.14, Lemma 4.2, and Corollary 4.3) holds as stated and is proved in full under standard Lean axioms.

---

### 1. Theorem 2.3(b) (`THM:EXTREME`, `swtichover_2023_april.tex:337-339`)

- **Statement in source**: For a connected graph $G$ satisfying property $(*)$ and subsets $S_1, S_2 \subseteq V$ with $|S_1| = |S_2|$, if $|S_1 \cap Y| > |S_2 \cap Y|$ and $\beta$ is sufficiently close to $1$, then $\mathbb{E}(|G^\beta(S_1)|) < \mathbb{E}(|G^\beta(S_2)|)$.
- **Note**: For singleton seeds ($|S_1| = |S_2| = 1$), the stated `<` inequality holds: isolating the single seed in $Y$ drops the infected size from $n$ to $1$ (loss $n - 1$), whereas isolating a non-seed vertex in $Y$ drops it by $1$, and $n \ge 3$ under $(*)$. For $|S_1| = |S_2| \ge 2$, however, Eq. (2) (`eq:small_gamma`) gives
  $$\mathbb{E}_\beta(|G^\beta(S)|) = n - |Y \setminus S|\,\gamma^d + O(\gamma^{d+1}) = n - (|Y| - |S \cap Y|)\,\gamma^d + O(\gamma^{d+1}),$$
  so $|S_1 \cap Y| > |S_2 \cap Y|$ implies $|Y \setminus S_1| < |Y \setminus S_2|$ and therefore the **reverse** inequality $\mathbb{E}(|G^\beta(S_1)|) > \mathbb{E}(|G^\beta(S_2)|)$ near $\beta = 1$.
- **Counterexample (`WeakSwitchover.lean`)**: `Papers.arxiv_2304_11971.not_extreme_b_of_card_ge_two` exhibits the 4-vertex paw graph ($K_3$ with one pendant vertex attached), which is connected and satisfies property $(*)$ with $d = 1$ and $Y = \{3\}$, together with $S_1 = \{0, 3\}$ and $S_2 = \{1, 2\}$ ($|S_1| = |S_2| = 2$, $|S_1 \cap Y| = 1 > 0 = |S_2 \cap Y|$), where $\mathbb{E}(|G^\beta(S_1)|) < \mathbb{E}(|G^\beta(S_2)|)$ fails on every interval $(\beta_0, 1)$.
- **Adjusted formulation (`WeakSwitchover.lean`)**:
  - Singleton case ($|S_1| = |S_2| = 1$): `Papers.arxiv_2304_11971.exists_expectedInfected_lt_of_hasPropertyStar_singleton`.
  - Multi-seed case ($|S_1|, |S_2| \ge 2$): `Papers.arxiv_2304_11971.exists_expectedInfected_gt_of_hasPropertyStar` (and the equivalent `<` direction `Papers.arxiv_2304_11971.exists_expectedInfected_lt_of_hasPropertyStar`).
- **Downstream impact**: None. Theorem 2.4(b) and Corollary 2.6 already use the correct sign (derived directly from Eq. (2)).

---

### 2. Lemma 3.3 (`LEM:EXPAND`, `swtichover_2023_april.tex:690-701`)

- **Statement in source**: If $G$ has edge-expansion $(a, q)$ (defined at `swtichover_2023_april.tex:434-438` with the strict lower bound $qn < |X| \le n/2$) with $a > 1$ and $q < 1/3$, and $H$ is a largest connected component of $G^\beta$, then $\mathbb{P}(|H| \le (1 - q)n) \le \rho^n$ where $\rho = (e(1-\beta)^a / q)^q$.
- **Note**: When $|H| = (1 - q)n$ with $qn \in \mathbb{N}$, Claim 1 (`CLAIM:LARGE-COMP`) extracts a cut $X$ of size $|X| = qn$, which falls outside the strict range $qn < |X| \le n/2$ constrained by Definition 2.10.
- **Counterexample (`Expansion.lean`)**: `Papers.arxiv_2304_11971.not_expand_le_of_strictEdgeExpansion` exhibits the 12-vertex graph $\overline{K}_3 \sqcup K_9$ with $a = 2 > 1$, $q = 1/4 < 1/3$, and $\beta = 3/4 \in (0, 1)$. Every subset $X$ with $3 < |X| \le 6$ has edge boundary at least $2|X|$, so strict edge-expansion holds, yet $|H| \le 9 = (1 - q)\cdot 12$ holds deterministically with probability $1 > \rho^{12}$.
- **Adjusted formulation (`Expansion.lean`)**:
  - Under literal strict edge-expansion (`HasEdgeExpansion`), the strict event satisfies `Papers.arxiv_2304_11971.bondMeasure_real_largestCompSize_lt_le_pow`: $\mathbb{P}(|H| < (1 - q)n) \le \rho^n$.
  - Under non-strict edge-expansion (`HasNonStrictEdgeExpansion`, requiring $qn \le |X| \le n/2$), the non-strict event satisfies `Papers.arxiv_2304_11971.bondMeasure_real_largestCompSize_le_le_pow`: $\mathbb{P}(|H| \le (1 - q)n) \le \rho^n$.
- **Downstream impact**: None. Lemma 2.12 (`LEM:LARGE-BETA-STRONG`) only needs $|H^C| \ge (1 - q)r$ on the complement of the bad event, which is supplied directly by the strict-event repair `bondMeasure_real_largestCompSize_lt_le_pow`.

---

### 3. Claim 2 (`c:degrees`, `swtichover_2023_april.tex:881-885`)

- **Statement in source**: If $H$ is a graph on $N$ nodes with edge-expansion $(a, q)$ ($a \ge 1$, $0 < q < 1/2$), then $\overline{\deg}(H) \ge 2a\frac{N - 1}{N + 1}$.
- **Note**: For odd $N = 2m + 1$, the double-counting proof evaluates edge-expansion on $m$-element subsets, which requires $qN < m = \lfloor N/2 \rfloor$. Whenever $\lfloor N/2 \rfloor / N \le q < 1/2$, no integer cardinality lies in $(qN, N/2]$, so Definition 2.10 holds vacuously even for the empty graph.
- **Counterexample (`Expansion.lean`)**: `Papers.arxiv_2304_11971.not_avgDeg_ge_of_hasEdgeExpansion_small_odd` exhibits the empty graph on 3 vertices with $a = 1$ and $q = 2/5 \in (1/3, 1/2)$, which satisfies `HasEdgeExpansion` vacuously while $\overline{\deg}(H) = 0 < 2 \cdot 1 \cdot \frac{3 - 1}{3 + 1} = 1$.
- **Adjusted formulation (`Expansion.lean`)**:
  - General $N \ge 2$ with the sharp threshold $qN < \lfloor N/2 \rfloor$: `Papers.arxiv_2304_11971.avgDeg_ge_of_hasEdgeExpansion`.
  - Even $N \ge 2$ (where $q < 1/2$ automatically gives $qN < N/2 = \lfloor N/2 \rfloor$): `Papers.arxiv_2304_11971.avgDeg_ge_of_hasEdgeExpansion_even`.
- **Downstream impact**: None. In Theorem 2.14 (`t:main`), Claim 2 is applied with fixed $q = 1/4$ as $|C_m| \to \infty$, where $q|C_m| < \lfloor |C_m|/2 \rfloor$ holds for all $|C_m| \ge 4$.

## Source & Attribution

- **Title**: *Switchover phenomenon for general graphs*
- **Author(s)**: Dániel Keliger, László Lovász, Tamás Móri, Gergely Ódor
- **Copyright**: Copyright © 2023 Dániel Keliger, László Lovász, Tamás Móri, Gergely Ódor (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11971 (`arXiv:2304.11971v1`); published in *Journal of Graph Theory* (2024-10-08), DOI: https://doi.org/10.1002/jgt.23184
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint `swtichover_2023_april.tex`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers **all** compiled definitions, lemmas, claims, theorems, corollaries, and remarks of Keliger–Lovász–Móri–Ódor (`swtichover_2023_april.tex`, `arXiv:2304.11971v1`) inside `namespace Papers.arxiv_2304_11971`, built on canonical `SimpleGraph`, `SimpleGraph.bondMeasure`, `SimpleGraph.edgeBoundarySet`, `ProbabilityTheory.chungLuMeasure`, `MeasureTheory`, and hypergeometric sampling carriers.

- **Axioms**: Every theorem and lemma is proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no external megatheorem or conjecture axioms.
- **Formalization notes**: Three minor boundary/direction discrepancies in intermediate statements (Theorem 2.3(b) for $|S| \ge 2$, Lemma 3.3 strict vs. non-strict boundary, and Claim 2 for small odd $N$) are formalized with concrete finite-graph counterexamples and adjusted formulations in [Formalization Notes](#formalization-notes). Every downstream theorem (Theorem 2.4, Corollary 2.6, Lemma 2.12, Theorem 2.14, Lemma 4.2, and Corollary 4.3) is completely sound and proved in full.
- **Non-vacuity**: Joint hypotheses of both main theorems are witnessed on explicit, non-degenerate graph families: `exists_nontrivial_strongSwitchover_witness` (bounded-degree expander cores on `Fin (10 * (m + 1))` for Theorem 2.14) and `chungLu_switchover_aas_witness` (power-law Chung–Lu graphs $\mathcal{CL}(5/2)$ with $c_n = n^{-1/4}$, $\beta_n = 1/2$ for Corollary 4.3).
- **Figures & Expository Sections**: Figure 1 (`conf_vs_gen.pdf`) is an illustrative phase diagram comparing the parameter region in Eq. (19) with the heuristic claim in Eq. (17), and Section 5 (*Concluding remarks*) is expository discussion.

## Module Map

| Module | Contents |
|---|---|
| `Papers/arxiv_2304_11971/` | Root export module re-exporting all nine submodules |
| `Papers/arxiv_2304_11971/Basic.lean` | Section 2.1 notation (`infectedSet`, `interedgesCount`, `avgDeg`, `avgSqDeg`, `uniSubsetMeasure`, `expectedInfected`, `expectedInfectedRand`), Definitions 2.1, 2.2, 2.10, property `(*)`, Remark 2.11, and Lemma 3.1 |
| `Papers/arxiv_2304_11971/Asymptotics.lean` | Boundary limits ($\beta \to 0, 1$), small-$\beta$ expansion Eq. (1), and large-$\beta$ expansion Eq. (2) under property `(*)` (both $|S| \ge 2$ and singleton $|S| = 1$) |
| `Papers/arxiv_2304_11971/WeakSwitchover.lean` | Theorem 2.3 (a), (b) singleton case, multi-seed repair, and 4-vertex counterexample; Theorem 2.4 (a), (b); Remark 2.5; Corollary 2.6 |
| `Papers/arxiv_2304_11971/SmallBeta.lean` | Lemma 3.2 (`LEM:SMALL-BETA-STRONG-X`), Lemma 2.7 (`LEM:SMALL-BETA-STRONG`), Corollary 2.8 (`COR:SMALL-BETA-MAIN`), and Remark 2.9 |
| `Papers/arxiv_2304_11971/Expansion.lean` | Claim 1 (`CLAIM:LARGE-COMP`), Lemma 3.3 (`LEM:EXPAND`, both strict and non-strict versions + 12-vertex counterexample), and Claim 2 (`c:degrees` + even case + 3-vertex counterexample) |
| `Papers/arxiv_2304_11971/LargeBeta.lean` | Lemma 2.12 (`LEM:LARGE-BETA-STRONG`) and Remark 2.13 (`r:large_beta`) |
| `Papers/arxiv_2304_11971/MainTheorem.lean` | Theorem 2.14 (`t:main`) and bounded-degree expander non-vacuity witness (`exists_nontrivial_strongSwitchover_witness`) |
| `Papers/arxiv_2304_11971/ChungLu.lean` | Definition 4.1 (`def:CL`) via `ProbabilityTheory.chungLuMeasure`, total-weight asymptotic Eq. (18), Lemma 4.2 (`lem:CL`), and asymptotic average-degree bound |
| `Papers/arxiv_2304_11971/ChungLuSwitchover.lean` | Corollary 4.3 (`corollary:CL`) and concrete witness (`chungLu_switchover_aas_witness`) |

## Source-to-Lean Correspondence

All declarations below are in `namespace Papers.arxiv_2304_11971`.

| Paper Item | Source Location | Lean Declaration(s) |
|---|---|---|
| Section 2.1 notation | `swtichover_2023_april.tex:201-242` | `infectedSet`, `interedgesCount`, `avgDeg`, `avgSqDeg`, `uniSubsetMeasure`, `expectedInfected`, `expectedInfectedRand` (`Basic.lean`) |
| Definition 2.1 (`def:weak-swichover`) | `swtichover_2023_april.tex:245-257` | `IsWeakSwitchover` (`Basic.lean`) |
| Definition 2.2 (`def:strong_switchover`) | `swtichover_2023_april.tex:266-280` | `IsStrongSwitchover` (`Basic.lean`) |
| Boundary limits ($\beta \to 0, 1$) | `swtichover_2023_april.tex:285-288` | `expectedInfected_tendsto_card`, `expectedInfected_tendsto_card_univ` (`Asymptotics.lean`) |
| Eq. (1) (`eq:small_beta_original`) | `swtichover_2023_april.tex:296-299` | `abs_expectedInfected_sub_smallBeta_le`, `expectedInfected_sub_smallBeta_isBigO` (`Asymptotics.lean`) |
| Property `(*)` | `swtichover_2023_april.tex:306-307` | `HasPropertyStar` (`Basic.lean`) |
| Eq. (2) (`eq:small_gamma`) | `swtichover_2023_april.tex:320-322` | `abs_expectedInfected_sub_largeBeta_le`, `expectedInfected_sub_largeBeta_isBigO`, `abs_expectedInfected_sub_largeBeta_singleton_le` (`Asymptotics.lean`) |
| Theorem 2.3 (`THM:EXTREME`) | `swtichover_2023_april.tex:326-340` | `exists_expectedInfected_gt_of_edgeBoundary_gt`, `exists_expectedInfected_gt_of_interedgesCount_gt`, `exists_expectedInfected_lt_of_hasPropertyStar_singleton`, `exists_expectedInfected_lt_of_hasPropertyStar`, `exists_expectedInfected_gt_of_hasPropertyStar`, `not_extreme_b_of_card_ge_two` (`WeakSwitchover.lean`; see `## Formalization Notes`) |
| Theorem 2.4 (`THM:CENTRAL-EXTREME`) | `swtichover_2023_april.tex:345-365` | `exists_expectedInfectedRand_gt_of_avgDeg_gt`, `exists_expectedInfectedRand_lt_of_hasPropertyStar` (`WeakSwitchover.lean`) |
| Remark 2.5 | `swtichover_2023_april.tex:366-373` | `one_le_centralExtreme_ratio`, `centralExtreme_ratio_sub_one_le`, `avgDeg_gt_implies_centralExtreme_cond` (`WeakSwitchover.lean`) |
| Corollary 2.6 (`COR:CENTRAL-EXTREME`) | `swtichover_2023_april.tex:374-377` | `isWeakSwitchover_of_centralExtreme` (`WeakSwitchover.lean`) |
| Lemma 2.7 (`LEM:SMALL-BETA-STRONG`) | `swtichover_2023_april.tex:393-403` | `abs_expectedInfectedRand_sub_smallBeta_le` (`SmallBeta.lean`) |
| Corollary 2.8 (`COR:SMALL-BETA-MAIN`) | `swtichover_2023_april.tex:409-422` | `expectedInfectedRand_sub_ge_of_smallBeta`, `expectedInfectedRand_sub_ge_of_smallBeta_density` (`SmallBeta.lean`) |
| Remark 2.9 | `swtichover_2023_april.tex:424-428` | `smallBeta_uniform_deg_cond_of_avgDeg_sub` (`SmallBeta.lean`) |
| Definition 2.10 | `swtichover_2023_april.tex:434-438` | `HasEdgeExpansion`, `HasNonStrictEdgeExpansion` (`Basic.lean`) |
| Remark 2.11 | `swtichover_2023_april.tex:440-442` | `HasEdgeExpansion.mono`, `HasNonStrictEdgeExpansion.mono` (`Basic.lean`) |
| Lemma 2.12 (`LEM:LARGE-BETA-STRONG`) | `swtichover_2023_april.tex:448-460` | `expectedInfectedRand_sub_ge_of_largeBeta` (`LargeBeta.lean`) |
| Remark 2.13 (`r:large_beta`) | `swtichover_2023_april.tex:462-475` | `exists_largeBeta_gap_param`, `eventually_expectedInfectedRand_sub_ge_of_largeBeta` (`LargeBeta.lean`) |
| Theorem 2.14 (`t:main`) | `swtichover_2023_april.tex:481-496` | `isStrongSwitchover_of_edgeExpansion`, `exists_nontrivial_strongSwitchover_witness` (`MainTheorem.lean`) |
| Lemma 3.1 (`l:V_minus_S`) | `swtichover_2023_april.tex:507-518` | `integral_interedgesCount_compl_uniSubsetMeasure`, `integral_ncard_edgeBoundarySet_uniSubsetMeasure`, `interedgesCount_self_coeff_le_avgDeg`, `interedgesCount_self_coeff_lt_avgDeg` (`Basic.lean`) |
| Lemma 3.2 (`LEM:SMALL-BETA-STRONG-X`) | `swtichover_2023_april.tex:569-580` | `expectedInfectedRand_smallBeta_rem_bounds` (`SmallBeta.lean`) |
| Lemma 3.3 (`LEM:EXPAND`) | `swtichover_2023_april.tex:690-701` | `bondMeasure_real_largestCompSize_lt_le_pow`, `bondMeasure_real_largestCompSize_le_le_pow`, `not_expand_le_of_strictEdgeExpansion` (`Expansion.lean`; see `## Formalization Notes`) |
| Claim 1 (`CLAIM:LARGE-COMP`) | `swtichover_2023_april.tex:708-712` | `exists_cut_of_largestCompSize_le`, `exists_cut_of_largestCompSize_lt` (`Expansion.lean`) |
| Claim 2 (`c:degrees`) | `swtichover_2023_april.tex:881-885` | `avgDeg_ge_of_hasEdgeExpansion`, `avgDeg_ge_of_hasEdgeExpansion_even`, `not_avgDeg_ge_of_hasEdgeExpansion_small_odd` (`Expansion.lean`; see `## Formalization Notes`) |
| Definition 4.1 (`def:CL`) | `swtichover_2023_april.tex:947-954` | `chungLuWeight`, `chungLuTotalWeight`, `coe_chungLuClampedProb_chungLuWeight`, `powerLawChungLuMeasure` (specializing `ProbabilityTheory.chungLuMeasure`), `chungLuCentral` (`ChungLu.lean`) |
| Eq. (18) (`eq:constant_deg`) | `swtichover_2023_april.tex:963-967` | `tendsto_chungLuTotalWeight_div` (`ChungLu.lean`) |
| Lemma 4.2 (`lem:CL`) | `swtichover_2023_april.tex:973-979` | `chungLu_hasEdgeExpansion_aas` (`ChungLu.lean`) |
| Corollary 4.3 (`corollary:CL`) | `swtichover_2023_april.tex:984-996` | `chungLu_switchover_aas`, `chungLu_switchover_aas_witness` (`ChungLuSwitchover.lean`) |
