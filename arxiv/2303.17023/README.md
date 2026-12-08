# Experimenting with Standard Young Tableaux

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Shalosh B. Ekhad and Doron Zeilberger, *Experimenting with Standard Young Tableaux* (`arXiv:2303.17023v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record three statement discrepancies in the compiled text of Shalosh B. Ekhad and Doron Zeilberger, *Experimenting with Standard Young Tableaux* (`arXiv:2303.17023v1`, `main.tex`). Each item is accompanied by a compiling witness on canonical `YoungDiagram` carriers and by the corresponding amended statement proved under standard Lean axioms.

---

### 1. Rectangular Young–Frobenius Numerator (`main.tex`, lines 246 and 253)

- **Source location**: `main.tex`, lines 245–254 (`arXiv:2303.17023v1`).
- **Note**: Specializing the Young–Frobenius formula to the $k \times n$ rectangular shape $(n, \dots, n)$ ($k$ rows), line 246 writes $\frac{(k-1)!}{(n+1)_1 (n+1)_2 \cdots (n+1)_{k-1}} \cdot \frac{(nk)!}{n!^k}$ and line 253 writes $\frac{(nk)!(k-1)!}{n! \cdots (n+k-1)!}$. In the Young–Frobenius Vandermonde product $\prod_{1 \le i < j \le k} (j - i)$, the factor is the superfactorial $\prod_{m=0}^{k-1} m!$ rather than $(k - 1)!$. The two expressions coincide for $k \le 3$ (since $0! \cdot 1! = 1$), so all $k = 2$ and $k = 3$ formulas later in the paper are unaffected, whereas for $k \ge 4$ they differ by $\prod_{m=0}^{k-2} m!$.
- **Counterexample in Lean**: `Papers.arxiv_2303_17023.rectangular_erratum_four_two` in `Papers/arxiv_2303_17023/Basic.lean` verifies at $k = 4, n = 2$ that `standardCount (YoungDiagram.rectangle 4 2) = 14`, whereas $\frac{(4 \cdot 2)! (4 - 1)!}{2! \, 3! \, 4! \, 5!} = 7$.
- **Amended statement in Lean**: `Papers.arxiv_2303_17023.standardCount_rectangle_eq_superfactorial` in `Papers/arxiv_2303_17023/Basic.lean` proves both the factorial and ascending-Pochhammer forms with numerator $\prod_{m=0}^{k-1} m!$ for all $k, n \in \mathbb{N}$.

---

### 2. Prose Transcription of `MinPr([10, 4, 3])` (`main.tex`, line 373)

- **Source location**: `main.tex`, lines 367–374 (`arXiv:2303.17023v1`).
- **Note**: Line 371 displays the Maple output of `MinPr([10, 4, 3]);` as `1/273, {[[1, 5], [3, 1]]}`, while the accompanying prose sentence on line 373 writes $\frac{1}{127}$ instead of $\frac{1}{273}$ for the minimal absolute sorting probability among the $\binom{17}{2} = 136$ unordered pairs of cells.
- **Verification and counterexample in Lean**: `Papers.arxiv_2303_17023.sortingProb_tenFourThree_cell15_cell31`, `Papers.arxiv_2303_17023.minAbsSortingProb_tenFourThree`, `Papers.arxiv_2303_17023.minAbsSortingProb_tenFourThree_achievers`, and `Papers.arxiv_2303_17023.minAbsSortingProb_tenFourThree_ne_erratum` in `Papers/arxiv_2303_17023/SortingSymbolic.lean` prove on `shapeTenFourThree` that $\mathrm{SP}((10, 4, 3), [1, 5], [3, 1]) = -\frac{1}{273}$, that `minAbsSortingProb shapeTenFourThree = 1 / 273 ≠ 1 / 127`, and that $\{[1, 5], [3, 1]\}$ is the unique unordered pair attaining this minimum.

---

### 3. Row-Length Restatement of the First-Row Corner Condition (`main.tex`, lines 393–395)

- **Source location**: `main.tex`, lines 392–396 (`arXiv:2303.17023v1`).
- **Note**: When expanding $\Pr(T_{1, j} > T_{m_1, m_2})$ over possible occupants $r$ of $c_1 = [1, j]$, lines 393–394 specify subshapes $\nu$ with $r$ cells containing $c_1 = [1, j]$ as a corner (together with $c_2 = [m_1, m_2] \in \nu$), and line 395 restates this ("In other words...") as shapes $\nu$ with $r$ cells such that $\nu_1 = j$, $\nu$ has at least $m_1$ rows, and $m_2 \le \nu_{m_1}$. Having $[1, j]$ as a corner of $\nu$ is equivalent to $\nu_1 = j$ **and** $\nu_2 \le j - 1$. On two-rowed shapes ($k = 2$, where $r \le 2j - 1$), $\nu_1 = j$ and $|\nu| = r$ automatically imply $\nu_2 = r - j \le j - 1$, whereas for $k \ge 3$ rows a subshape of size $r \le k(j - 1) + 1$ can satisfy $\nu_1 = \nu_2 = j$, in which case $[2, j] \in \nu$ and $[1, j]$ is not a corner of $\nu$.
- **Counterexample in Lean**: `Papers.arxiv_2303_17023.firstRow_corner_rowLen_one_witness` in `Papers/arxiv_2303_17023/SortingSymbolic.lean` proves both that $\nu_2 \le j - 1$ is automatic when $k \le 2$ and $|\nu| \le 2j - 1$, and that for $\lambda = (3, 3, 3)$, $c_1 = [1, 2]$, $c_2 = [2, 1]$, and $r = 4 \le 3(2 - 1) + 1$, the subshape $\nu = (2, 2) \subseteq (3, 3, 3)$ satisfies $|\nu| = 4$, $\nu_1 = 2$, and $1 \le \nu_2 = 2$, while $[1, 2]$ is not a corner of $\nu$ (and including $\nu = (2, 2)$ in the sum would yield a nonzero value instead of the true sorting probability $0$).
- **Amended statements in Lean**: `Papers.arxiv_2303_17023.isCorner_firstRow_iff`, `Papers.arxiv_2303_17023.sortingGtCount_firstRow_eq_sum_Icc`, and `Papers.arxiv_2303_17023.sortingProb_firstRow_eq_sum_Icc` in `Papers/arxiv_2303_17023/SortingSymbolic.lean` retain the exact second-row corner bound `ν.rowLen 1 ≤ j` (`ν.IsCorner (0, j)`).

## Source & Attribution

- **Title**: *Experimenting with Standard Young Tableaux*
- **Author(s)**: Shalosh B. Ekhad, Doron Zeilberger
- **Copyright**: Copyright © 2023 Shalosh B. Ekhad, Doron Zeilberger (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.17023 (`arXiv:2303.17023v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers the mathematical definitions, combinatorial bijections, symbolic rational-function evaluations, propositions, asymptotic expansions, Gosper moment evaluations, and meta-limiting moment theorems in `main.tex` (`arXiv:2303.17023v1`, lines 1–577) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems or conditional hypotheses:

- **Cell occupants, sorting probabilities, and Young–Frobenius formulas (`Basic.lean`, `SymbolicOccupant.lean`)**:
  - 1-based cell occupants `occupant`, occupancy counts `occupantCount`, uniform rational occupancy probabilities `occupantProb`, pairwise comparison counts `sortingGtCount`, sorting probabilities `sortingProb`, and minimal absolute sorting probabilities `minAbsSortingProb` on canonical `YoungDiagram` and `TauCeti.StandardYoungTableau` carriers.
  - General lower and upper bounds on cell occupants (`occupant_lower_bound`, `occupant_upper_bound`) and exact achievability of the support $\{j, j+1, \dots, k(j-1)+1\}$ at first-row cell $[1, j]$ of a $k \times n$ rectangle (`occupant_mem_Icc_firstRow_rectangle`, `exists_occupant_eq_of_mem_firstRow_rectangle`).
  - Young–Frobenius formula (`standardCount_eq_youngFrobenius`), symbolic rational-times-multinomial form (`standardCount_ofRowLensFin_eq_rational_mul_multinomial`), repaired superfactorial rectangular formula (`standardCount_rectangle_eq_superfactorial`), and preface examples on $(2, 2, 1)$, $(4, 3, 2)$, and $(3, 3, 3)$.
- **Corner decomposition, Gessel–Zeilberger reflection, and symbolic occupancy (`SymbolicOccupant.lean`)**:
  - Subdiagram corner decomposition $S([i, j], r)$ (`occupantCount_eq_sum_cornerSubdiagrams`) and Gessel–Zeilberger reflection / falling-factorial determinant ratio formulas (`occupantProb_eq_sum_gesselZeilberger`, `occupantProb_eq_sum_det_ratio`), built on the reusable skew-tableau decomposition and lattice-walk reflection modules in `PaperLib`.
  - Exact rational-function occupancy probabilities for cell $[1, 3]$ with occupant $7$ on $(n, n, n)$ (`occupantProb_rectThree_cell13_seven`), cell $[3, 3]$ with occupant $13$ on $(n, n, n)$ for $n \ge 5$ (`occupantProb_rectThree_cell33_thirteen`, plus boundary analysis at $n = 4$), cell $[1, 2]$ with occupant $3$ on $(n_1, n_2, n_3)$ (`occupantProb_threeRow_cell12_three`), and the probability generating function at cell $[1, 2]$ on $(n, n, n)$ (`occupantPGF_rectThree_cell12`).
- **Symbolic sorting probabilities and minimal sorting champions (`SortingSymbolic.lean`)**:
  - Coordinatewise cell-order monotonicity (`sortingGtCount_mono`, `sortingProb_mono`), subdiagram corner expansion (`sortingGtCount_eq_sum_subdiagrams`), and first-row occupant decomposition (`sortingGtCount_firstRow_eq_sum_Icc`, `sortingProb_firstRow_eq_sum_Icc`).
  - Symbolic sorting probability of $[1, 3]$ vs $[2, 2]$ on $(n, n, n)$ (`sortingProb_rectThree_cell13_cell22`), and exact minimal absolute sorting probability $\frac{1}{273}$ on $(10, 4, 3)$ with unique achieving unordered pair $\{[1, 5], [3, 1]\}$ (`minAbsSortingProb_tenFourThree`, `minAbsSortingProb_tenFourThree_achievers`).
- **Catalan poset $(n, n)$ sorting bounds, limiting occupancy, and meta-limiting moments (`CatalanSorting.lean`, `CatalanLimits.lean`)**:
  - Closed-form finite-$n$ first-row occupancy distribution (`occupantProb_catalan_firstRow`), pointwise convergence as $n \to \infty$ to `catalanLimitProb` (`tendsto_occupantProb_catalan_firstRow`), and normalization (`sum_catalanLimitProb`).
  - Exact sorting probabilities and $O(1/n^4)$ asymptotic expansions for $[1, 3]$ vs $[2, 1]$ (`sortingProb_catalan_cell13_cell21`, `isBigO_sortingProb_catalan_cell13_cell21`) and $[1, 5]$ vs $[2, 2]$ (`sortingProb_catalan_cell15_cell22`, `isBigO_sortingProb_catalan_cell15_cell22`), establishing $\delta((n, n)) = O(1/n)$ (`isBigO_minAbsSortingProb_catalan`), together with the exhaustive `FindZero` characterization for $K = 100$ (`catalan_findZero_hundred`).
  - Convergence of finite-$n$ moments to limiting moments (`tendsto_catalanFiniteMean`, `tendsto_catalanFiniteVar`, `tendsto_catalanFiniteCentralMoment`), exact limiting expectation $2i + 2 - \frac{2 \cdot 4^{-i}(2i+1)!}{(i!)^2}$ (`catalanLimitMean_eq`), four-term asymptotic expansion to $O(i^{-7/2})$ (`isBigO_catalanLimitMean_asymptotics`), exact limiting variance (`catalanLimitVar_eq`), Gosper-telescoped third through sixth central moments (`catalanLimitCentralMoment_three_eq`–`catalanLimitCentralMoment_six_eq`), and meta-limiting ($i \to \infty$) skewness, kurtosis, scaled fifth moment, and scaled sixth moment (`tendsto_catalanLimitSkewness`, `tendsto_catalanLimitKurtosis`, `tendsto_catalanLimitScaledFifthMoment`, `tendsto_catalanLimitScaledSixthMoment`).

Non-theorem Maple package usage instructions, empirical Monte Carlo simulation runs (`GNW`, `SiOcGF`, `SiPr`), and external web output tables/plots referenced in `main.tex` are outside the scope of formal theorem statements. Statement discrepancies noted during formalization are documented in `## Formalization Notes`.

## Module Structure

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2303_17023/` | Umbrella module exporting all components of the formalization. |
| `Papers/arxiv_2303_17023/Basic.lean` | Cell occupants, occupancy and sorting probabilities, sharp occupant bounds, first-row rectangular support, Young–Frobenius formulas, and preface examples. |
| `Papers/arxiv_2303_17023/SymbolicOccupant.lean` | Corner decomposition, Gessel–Zeilberger ratio formulas, $(2, 2, 1)$ occupancy and minimal sorting probability, and symbolic rational functions `OcCs` / `OcGFs1`. |
| `Papers/arxiv_2303_17023/SortingSymbolic.lean` | Poset monotonicity, first-row sorting probability expansions, `PrS([n,n,n], 3, [2,2])`, and `MinPr([10, 4, 3]) = 1/273` with unique champion pair. |
| `Papers/arxiv_2303_17023/CatalanSorting.lean` | Finite-$n$ and limiting Catalan occupancy distributions, Propositions 1 and 2 with $O(1/n^4)$ expansions, $O(1/n)$ minimal sorting bound, and `FindZero` ($K = 100$). |
| `Papers/arxiv_2303_17023/CatalanLimits.lean` | Proposition 3 (limiting expectation, $O(i^{-7/2})$ asymptotics, limiting variance), Gosper central moments 3–6, and meta-limiting skewness, kurtosis, and scaled 5th/6th moments. |
| `PaperLib/Combinatorics/Young/SkewDecomposition.lean` | Skew standard Young tableau counts, 180-degree box complementation, and subdiagram corner decompositions for occupancy and order comparisons. |
| `PaperLib/Combinatorics/Young/SkewReflection.lean` | Lattice-walk bijection, Gessel–Zeilberger / André reflection formula, and falling-factorial determinant ratio identities for skew tableaux. |
| `PaperLib/Combinatorics/Enumerative/CentralBinomialAsymptotics.lean` | Effective finite-$n$ rational envelopes and multi-term asymptotic expansions for normalized central binomial coefficients. |
