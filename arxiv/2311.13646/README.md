# Four Sequences of Length 28 and the Gregorian Calendar (`arXiv:2311.13646v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The following minor typographical and table-encoding discrepancies were identified while formalizing Wolfdieter Lang, *Four Sequences of Length 28 and the Gregorian Calendar* (`arXiv:2311.13646v2`, source file `ArXivGregCalendarv2.tex`).

### 1. Table 3 encoding for $M(29, 5)$ (`ArXivGregCalendarv2.tex`, line 315)

- **Source statement**: In Table 3, the row for Friday (`5`) and $d = 29$ prints
  $$(24)100(7)4(11)97(17)100(16)99.$$
- **Note**: The fourth run length and final jump are shifted by one step at the non-leap century boundary $y = 300$: at index $y = 300$, $M(29, 5)[300] = 1$, whereas decoding $(24)100(7)4(11)97(17)100(16)99$ yields $2$ (and disagrees at 68 positions in $y \in [300, 399]$).
- **Formalization & adjusted formulation**:
  - Counterexample theorem: `Papers.arxiv_2311_13646.erratum_table3_29_5_counterexample` in `Papers/arxiv-2311.13646/CycleDecomposition.lean`.
  - Repaired encoding: `(24)100(7)4(11)97(17)99(17)100` (matching the $M(1, 5)$ encoding in Column 1), proved exact in `Papers.arxiv_2311_13646.table3_col_29`.

### 2. Table 3 encoding for $M(29, 6)$ (`ArXivGregCalendarv2.tex`, line 317)

- **Source statement**: In Table 3, the row for Saturday (`6`) and $d = 29$ prints
  $$(12)103(17)99(17)103(18)95.$$
- **Note**: The third run length and fourth jump overshot the century boundary $y = 300$: at index $y = 300$, $M(29, 6)[300] = 2$, whereas decoding $(12)103(17)99(17)103(18)95$ yields $1$ (and disagrees at 69 positions in $y \in [300, 399]$).
- **Formalization & adjusted formulation**:
  - Counterexample theorem: `Papers.arxiv_2311_13646.erratum_table3_29_6_counterexample` in `Papers/arxiv-2311.13646/CycleDecomposition.lean`.
  - Repaired encoding: `(12)103(17)99(17)98(17)100`, proved exact in `Papers.arxiv_2311_13646.table3_col_29`.

### 3. Table 3 encoding for $M(30, 6)$ (`ArXivGregCalendarv2.tex`, line 317)

- **Source statement**: In Table 3, the row for Saturday (`6`) and $d = 30$ prints
  $$(12)100(7)5(11)96(17)100(16)99.$$
- **Note**: As in Item 1, the fourth run length and final jump are shifted by one step at $y = 300$: at index $y = 300$, $M(30, 6)[300] = 1$, whereas decoding $(12)100(7)5(11)96(17)100(16)99$ yields $2$ (and disagrees at 62 positions in $y \in [300, 399]$).
- **Formalization & adjusted formulation**:
  - Counterexample theorem: `Papers.arxiv_2311_13646.erratum_table3_30_6_counterexample` in `Papers/arxiv-2311.13646/CycleDecomposition.lean`.
  - Repaired encoding: `(12)100(7)5(11)96(17)99(17)100`, proved exact in `Papers.arxiv_2311_13646.table3_col_30`.

### 4. Minor typographical cross-references (no impact on formulas or proofs)

- **Section 2 D (`ArXivGregCalendarv2.tex`, line 181)**: Refers to $S_{31}$ as shown in "Fig. 3" instead of "Fig. 4" (Equation (2.4) and Figure 4 both give the exact sequence `seq31`).
- **Table 1 (`ArXivGregCalendarv2.tex`, line 249)**: The row header for $d = 2$ prints `2 ( 9,16,27)` instead of `2 ( 9,16,23)` (all seven numerical totals `[684, 688, 684, 687, 685, 685, 687]` in that row are exact and verified in `Papers.arxiv_2311_13646.table1_row_2`).

## Source & Attribution

- **Title**: *Four Sequences of Length 28 and the Gregorian Calendar*
- **Author(s)**: Wolfdieter Lang
- **Copyright**: Copyright © 2023 Wolfdieter Lang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.13646 (`arXiv:2311.13646v2`); arXiv math.HO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This repository contains a Lean 4 formalization of Wolfdieter Lang's note *Four Sequences of Length 28 and the Gregorian Calendar* (`arXiv:2311.13646v2`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

The paper studies the annual multiplicity sequences $M(d, D)$ of length $400$ giving the number of times an admissible day of the month $d \in \{1, \dots, 31\}$ falls on a given day of the week $D \in \{0, 1, \dots, 6\}$ (`0 = Sunday`, ..., `6 = Saturday`) across each year $y \in \{0, 1, \dots, 399\}$ of a 400-year Gregorian cycle, and proves that every one of these sequences can be assembled from cyclic contiguous blocks of one of four length-28 sequences $S_1, S_{29}, S_{30}, S_{31}$.

## Module Structure

- [`Papers/arxiv_2311_13646/`](Papers/arxiv_2311_13646/): Root module re-exporting all declarations in `namespace Papers.arxiv_2311_13646`.
- [`Papers/arxiv-2311.13646/Calendar.lean`](Papers/arxiv_2311_13646/Calendar.lean):
  - Gregorian leap-year predicate `isLeapYear`, indicator `leapIndicator`, month lengths `monthDays`, and admissible calendar dates `IsAdmissibleDate`.
  - Zeller-type day-of-week congruence `dayOfWeek : ℕ → ℕ → ℕ → Fin 7` (Equation (1.1)), rational floor equivalence `floor_rational_month_term`, Gregorian inception check `dayOfWeek_gregorian_start` (Friday, October 15, 1582), and year-`0` monthly first-day weekdays `yearZero_first_months`.
  - 400-year periodicity `dayOfWeek_add_400` and cycle counts (`97` leap years, `303` ordinary years, `146097 = 7 * 20871` total days, and `4800`, `4497`, `4400`, `2800` appearances for $d \le 28$, $d = 29$, $d = 30$, $d = 31$).
- [`Papers/arxiv-2311.13646/Multiplicity.lean`](Papers/arxiv_2311_13646/Multiplicity.lean):
  - Annual multiplicity `yearMultiplicity`, length-400 sequence `multiplicitySeq`, and periodic extension `periodicMultiplicity`.
  - Complete verification of Table 1 (`cycleWeekdayTotal`, `sum_cycleWeekdayTotal_eq_appearances`, `table1_row_1` through `table1_row_31`), including the $7 \times 7$ symmetric Toeplitz sub-matrix (`table1_toeplitz_symmetry`) and weekday maxima (`table1_max_le_7`, `table1_max_29`, `table1_max_30`, `table1_max_31`).
  - Residue representative `modSevenRep` ($\bar d \in \{1, \dots, 7\}$), Toeplitz shift `toeplitzShift` ($T_7(\bar d, D) = (D + 1 - \bar d) \bmod 7$), and the reduction `multiplicitySeq_toeplitz` ($M(d, D) = M(\bar d, D) = M(1, T_7(\bar d, D))$ for $1 \le d \le 28$), together with Table 2 (`table2_matrix`) and the worked example $M(17, 4) = M(3, 4) = M(1, 2)$ (`table2_example_17_4`).
- [`Papers/arxiv-2311.13646/CycleDecomposition.lean`](Papers/arxiv_2311_13646/CycleDecomposition.lean):
  - The four length-28 cyclic sequences `seq1`, `seq29`, `seq30`, `seq31` (Equations (2.1)–(2.4) and Figures 1–4) and their realization as the first 28 entries of $M(1, 0), M(29, 0), M(30, 0), M(31, 0)$ (`seq1_eq_take_28`, `seq29_eq_take_28`, `seq30_eq_take_28`, `seq31_eq_take_28`).
  - Cyclic slicing (`cyclicRun`, `clockInterval`) and jump-and-length decoding (`decodeCyclic`).
  - Complete verification of Section 2 A–D worked decompositions (`exampleA_encoded`, `exampleA_explicit`, `exampleB_encoded`, `exampleB_explicit`, `exampleC_encoded`, `exampleC_explicit`, `exampleD_encoded`, `exampleD_explicit`, matching Equations (2.5)–(2.12)).
  - Complete verification of all 28 entries of Table 3 (`table3_col_1`, `table3_col_29`, `table3_col_30`, `table3_col_31`) and the unified theorem `every_multiplicitySeq_from_four_sequences` covering all $31 \times 7 = 217$ pairs $(d, D)$.
  - Formal year-300 counterexamples (`erratum_table3_29_5_counterexample`, `erratum_table3_29_6_counterexample`, `erratum_table3_30_6_counterexample`) paired with repaired Table 3 encodings; see `## Formalization Notes`.
