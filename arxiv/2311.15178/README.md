# Combinatorial Analysis of Coded Caching Schemes

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of the combinatorial theory of optimal placement delivery arrays (PDAs) and restricted placement delivery arrays (RPDAs) from Ruizhong Wei, *"Combinatorial Analysis of Coded Caching Schemes"* (`arXiv:2311.15178v2`).

## Formalization Notes

The following discrepancies were identified while formalizing the compiled text of `optimal-4.tex` (`arXiv:2311.15178v2`, Ruizhong Wei, *"Combinatorial Analysis of Coded Caching Schemes"*). Each item cites the exact location and compiled environment/figure numbering in `arXiv:2311.15178v2` and points to both the compiling Lean counterexample and the sharp amended statement.

### 1. Row-position table entry for symbol `5` in Remark 3.13

- **Source location**: Section 3, Remark 3.13 (line 679 of `optimal-4.tex`, `arXiv:2311.15178v2`).
- **Note**: In the table listing the 1-based row positions of elements $1, \dots, \binom{F}{3}$ in the $\mathrm{RPDA}(F, \binom{F}{2}, 2)$ from Construction 3.12, the entry for element `5` (0-based symbol index `4`) is printed as `F - 4, F - 1, F - 2`. For $F = 5$, that triple is $\{1, 4, 3\} = \{1, 3, 4\}$ (which duplicates the row set of element `7`), whereas in Construction 3.12 — and in Example 3.14 (lines 696–705) immediately below Remark 3.13 — element `5` occurs in rows $\{1, 4, 5\}$, i.e., $\{F - 4, F - 1, F\}$ in 1-based indexing (`{F - 5, F - 2, F - 1}` in 0-based indexing).
- **Lean witness & sharp statement**: In [`GeneralRPDA.lean`](Papers/arxiv_2311_15178/GeneralRPDA.lean), `Papers.arxiv_2311_15178.symRows_generalRPDA_5_2_four` proves that for `F = 5`, `symRows (generalRPDA 5 2) ⟨4, _⟩ = {0, 3, 4}` and `symRows (generalRPDA 5 2) ⟨4, _⟩ ≠ {0, 2, 3}`, while `Papers.arxiv_2311_15178.generalRPDA_two_symRows_triples` establishes the corrected general row-triple formula `{F - 5, F - 2, F - 1}` for all $F \ge 5$.

### 2. Literal printed grids in Example 4.4 and Figure 4 violating condition 4 of Definition 2.1

- **Source location**: Section 4.1, Example 4.4 (left $5 \times 5$ array, lines 967–979) and Figure 4 ($5 \times 3$ and $5 \times 4$ arrays, lines 1144–1172) of `optimal-4.tex` (`arXiv:2311.15178v2`).
- **Note**: All three printed arrays place symbol `1` at $(1, 1)$ and $(5, 3)$ (0-based $(0, 0)$ and $(4, 2)$) while placing symbol `3` at $(1, 3)$ (0-based $(0, 2)$). Condition 4 of Definition 2.1 requires the opposite corner $(1, 3)$ to be empty, so the literal arrays as typeset are not valid PDAs. The optimal values claimed in Example 4.4 and Lemma 4.7 ($s(5, 5, 3) = 4$, $s(5, 3, 3) = 3$, and $s(5, 4, 3) = 3$) remain true and are achieved by valid replacement arrays.
- **Lean counterexamples & replacements**:
  - In [`SmallF.lean`](Papers/arxiv_2311_15178/SmallF.lean), `Papers.arxiv_2311_15178.not_isPDA_example44LeftRaw` provides a counterexample to the literal $5 \times 5$ grid (`example44LeftRaw`), while `example44Left` (`isPDA_example44Left`) and `minPackets_five_five_three` prove $s(5, 5, 3) = 4$.
  - In [`SmallFFive.lean`](Papers/arxiv_2311_15178/SmallFFive.lean), `Papers.arxiv_2311_15178.not_isPDA_fig2Grid2` and `Papers.arxiv_2311_15178.not_isPDA_fig2Grid3` refute the literal $5 \times 3$ and $5 \times 4$ grids (`fig2Grid2`, `fig2Grid3`), while `small53Grid3`, `small53Grid4`, and `minPackets_five_three_le_ten` prove $s(5, 3, 3) = 3$ and $s(5, 4, 3) = 3$.

### 3. Value of $s(5, 7, 2)$ in Lemma 4.9 vs. Theorem 4.10

- **Source location**: Section 4.1, Lemma 4.9 (line 1214) and Figure 5 ($5 \times 7$ array at lines 1273–1286), compared with Theorem 4.10 (lines 1293–1301) of `optimal-4.tex` (`arXiv:2311.15178v2`).
- **Note**: Lemma 4.9 states $s(5, 7, 2) = 10$ (matching the 10-symbol $\mathrm{PDA}(5, 7, 2)$ in Figure 5), whereas Theorem 4.10 gives $s(5, 7, 2) = 7 + 2 = 9$ for $K = 7 \equiv 7 \pmod{10}$. The sharp minimum is $s(5, 7, 2) = 9$.
- **Lean counterexample & sharp statement**: In [`SmallFFive.lean`](Papers/arxiv_2311_15178/SmallFFive.lean), `Papers.arxiv_2311_15178.pda572Grid` (`isPDA_pda572Grid`) constructs an explicit $9$-$\mathrm{PDA}(5, 7, 2)$, and `Papers.arxiv_2311_15178.minPackets_five_seven_two` (together with `minPackets_five_two_le_ten` and `minPackets_five_two`) proves $s(5, 7, 2) = 9$, confirming Theorem 4.10 for all $K$.

### 4. Value of $s(7, 4, 3)$ in Lemma 4.14

- **Source location**: Section 4.2, Lemma 4.14 (line 1359; proof case $F = 7$, lines 1372–1395; and Figure 6, lines 1484–1500) of `optimal-4.tex` (`arXiv:2311.15178v2`).
- **Note**: Lemma 4.14 states $s(7, 4, 3) = 8$. In the case analysis for $F = 7$ (lines 1375–1391), the proof considers two rows of $3$ elements sharing one symbol ($5$ distinct symbols in those two rows) and concludes $a_3 \le 1$; however, sharing symbol `1` across columns $1$ and $2$ in the first two rows while placing frequency-$3$ symbols `2` and `3` in rows $3$–$7$ still allows frequency distribution $(a_1, a_2, a_3) = (0, 5, 2)$, realizing a valid $7$-$\mathrm{PDA}(7, 4, 3)$. The sharp minimum is $s(7, 4, 3) = 7$.
- **Lean counterexample & sharp statement**: In [`LargeF.lean`](Papers/arxiv_2311_15178/LargeF.lean), `Papers.arxiv_2311_15178.pda743OptGrid` (`isPDA_pda743OptGrid`) constructs an explicit $7$-$\mathrm{PDA}(7, 4, 3)$ (while `fig4Grid7` verifies that Figure 6's printed array is a valid $8$-$\mathrm{PDA}(7, 4, 3)$). Combined with the empty-cell sharing lower bound, `Papers.arxiv_2311_15178.minPackets_seven_four_three` proves $s(7, 4, 3) = 7$ and `Papers.arxiv_2311_15178.minPackets_seven_four_three_ne_eight` proves $s(7, 4, 3) \ne 8$. All other values in Lemma 4.14 ($s(4, 4, 3) = 1$, $s(5, 4, 3) = 3$, $s(6, 4, 3) = 4$, $s(8, 4, 3) = 10$, $s(9, 4, 3) = 12$) and all downstream results in Section 4.2 (Lemma 4.16 and Theorem 4.17) hold as stated.

## Source & Attribution

- **Title**: *Combinatorial Analysis of Coded Caching Schemes*
- **Author(s)**: Ruizhong Wei
- **Copyright**: Copyright © 2023 Ruizhong Wei (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.15178 (`arXiv:2311.15178v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized version**: `arXiv:2311.15178v2` (compiled text of `optimal-4.tex` through `\end{document}`).
- **Coverage**: Every definition, theorem, lemma, corollary, construction, remark, and concrete array example in Sections 2–4 is formalized unconditionally with zero `sorry`s.
- **Axioms**: Every theorem is proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no additional axioms or external assumptions. In particular, Theorem 4.13 ($s(\binom{K}{t}, K, \binom{K-1}{t-1}) = \binom{K}{t+1}$), whose preprint proof appeals to the Maddah-Ali–Niesen rate optimality result, is given a self-contained combinatorial proof via row-empty double counting and rational convexity.
- **Source discrepancies**: Four discrepancies in `arXiv:2311.15178v2` (a table entry in Remark 3.13, three literal printed grids in Example 4.4 and Figure 4, the value of $s(5, 7, 2)$ in Lemma 4.9 vs. Theorem 4.10, and the value of $s(7, 4, 3)$ in Lemma 4.14) are documented in `## Formalization Notes` with compiling Lean counterexamples and sharp amended theorems.

## Module Structure

All paper declarations live in `namespace Papers.arxiv_2311_15178` under [`Papers/arxiv_2311_15178/`](Papers/arxiv_2311_15178/).

| Module | Paper Sections | Core Content |
| --- | --- | --- |
| [`Defs.lean`](Papers/arxiv_2311_15178/Defs.lean) | §2–§4 foundations | `IsPDA`, `HasPDA`, `minPackets` ($s(F, K, Z)$), `IsOptimalPDA`, `IsRegularPDA`, `exists_regular_equiv`, `IsRPDA`, `usedSymbols`, `symFreq`, `freqCount`, double-counting identities, and array operations (`permuteRows`, `permuteCols`, `subCols`, `subRows`, `hConcat`, `diagBlowup`, `transposePDA`). |
| [`BasicBounds.lean`](Papers/arxiv_2311_15178/BasicBounds.lean) | §2 (PDAs) | Boundary formulas (`minPackets_zero`, `minPackets_self`, `minPackets_sub_one`, `minPackets_sub_of_mul_le`), Example 2.5, regular upper-subarray disjointness, $s(F, 2, Z)$ (`minPackets_two`), ceiling lower bound (`ceil_div_le_minPackets`, `natCeil_le_minPackets`), RPDA optimality (`isOptimalPDA_of_isRPDA`), `diagOnePDA` ($s(F, F, 1) = F(F-1)/2$), and Example 2.12. |
| [`RPDA.lean`](Papers/arxiv_2311_15178/RPDA.lean) | §3 (first half) | Necessary inequality for RPDAs (`rpda_necessary_K`, `rpda_necessary_K_rat`), Niu–Cao recursive lower bound (`niuCaoBound`, `niuCaoBound_le_minPackets`), exact-division binomial divisibility $\binom{F}{Z} \mid K$ (`dvd_choose_of_isPDA_eq_div`), baseline families, column replication/deletion (`exists_isRPDA_mul`, `exists_isRPDA_sub`), and $\mathrm{RPDA}(4, 6\ell, 2)$, $\mathrm{RPDA}(4, 6\ell - 1, 2)$. |
| [`GeneralRPDA.lean`](Papers/arxiv_2311_15178/GeneralRPDA.lean) | §3 (second half) & §4.2 Lemma 4.12 | TB and BT combination bijections (`tbOrderEquiv`, `btOrderEquiv`), general construction `generalRPDA` ($\mathrm{RPDA}(F, \binom{F}{Z}, Z)$), recursive block decomposition, low-$Z$ constructions and examples (`example311`, `example314`, `example316`), Remark 3.13 row-triple formulas, $s(F, \ell\binom{F}{Z} - x, Z) = \ell\binom{F}{Z + 1}$ (`minPackets_mul_choose_sub_ceil`), and transpose `isPDA_transpose_generalRPDA`. |
| [`SmallF.lean`](Papers/arxiv_2311_15178/SmallF.lean) | §4.1 ($Z = 1$, $F = 4$) | Empty-cell sharing bounds (`card_sharedSymbols_le`), exact formula $s(F, \ell F + i, 1)$ (`minPackets_z_one`), maximum-frequency lower bound (`card_ge_of_symFreq_eq_succ`), Example 4.4 (`not_isPDA_example44LeftRaw`, `minPackets_five_five_three`, `minPackets_six_four_three`), and complete determination of $s(4, K, 2)$ (`minPackets_four_two`). |
| [`SmallFFive.lean`](Papers/arxiv_2311_15178/SmallFFive.lean) | §4.1 ($F = 5$) | Figure 4 grid audit and valid replacements (`not_isPDA_fig2Grid2`, `not_isPDA_fig2Grid3`, `small53Grid3`, `small53Grid4`), exact determination of $s(5, K, 3)$ (`minPackets_five_three`), explicit $9$-$\mathrm{PDA}(5, 7, 2)$ (`pda572Grid`, `minPackets_five_seven_two`), and exact determination of $s(5, K, 2)$ (`minPackets_five_two`). |
| [`LargeF.lean`](Papers/arxiv_2311_15178/LargeF.lean) | §4.2 (large $F$) | Row-frequency bound (`symFreq_le_succ_rowEmpty`), full-row bound for $F > KZ$ (`card_fullRows_ge`), Theorem 4.13 (`minPackets_choose_largeF`), Figure 6 & Figure 7 grids, optimal $7$-$\mathrm{PDA}(7, 4, 3)$ (`pda743OptGrid`, `minPackets_seven_four_three`), Remark 4.15 on $\mathrm{PDA}(8, 4, 2)$ (`isPDA_fig4Grid9Sub8`), exact $s(F, 4, 3)$ for $4 \le F \le 12$, and $s(F, 4, 3) = 4F - 30$ for $F \ge 12$ (`minPackets_four_three_ge_twelve`). |
| [`SquarePDA.lean`](Papers/arxiv_2311_15178/SquarePDA.lean) | §4.3 ($F = K$, doubling) | Sub-PDA frequency-reduction bound (`card_ge_succ_minPackets_of_symFreq`), $s(3t, 3t, 3t - 2) = 3$ (`minPackets_three_mul`), $6$-$\mathrm{PDA}(4t, 4t, 4t - 3)$ and $s(8, 8, 5) = s(12, 12, 9) = 6$, recursive determination $s(F, F, 2) = 3F - 8 + s(F - 3, F - 3, 2)$ (`minPackets_square_two_rec`), exact tables for $F = K \in \{6, 7\}$, Example 4.28 distinct frequency distributions, and doubling (`exists_isPDA_twice`, `minPackets_twice_of_isRPDA`, $s(8, 12, 6) = 4$, $s(10, 20, 8) = 5$). |

## Main Formalized Theorems

- **Ceiling lower bound & RPDA optimality** (Theorem 2.10): `ceil_div_le_minPackets`, `natCeil_le_minPackets`, `isOptimalPDA_of_isRPDA` (`BasicBounds.lean`).
- **Exact-division divisibility** (Theorem 3.4): `dvd_choose_of_isPDA_eq_div` (`RPDA.lean`) — if $|S|(Z + 1) = K(F - Z)$ with $Z < F$, then $\binom{F}{Z} \mid K$.
- **General binomial-column RPDA & column deletion** (Theorems 3.17–3.18, Corollary 3.19): `isRPDA_generalRPDA`, `exists_isRPDA_mul_choose_sub_ceil`, `minPackets_mul_choose_sub_ceil` (`GeneralRPDA.lean`).
- **Exact $Z = 1$, $F = 4$, and $F = 5$ classifications** (Theorems 4.2, 4.6, 4.8, 4.10): `minPackets_z_one`, `minPackets_four_two` (`SmallF.lean`), `minPackets_five_three`, `minPackets_five_two` (`SmallFFive.lean`).
- **Transposed MN-parameter optimality & $s(F, 4, 3)$** (Theorems 4.13, 4.17): `minPackets_choose_largeF`, `minPackets_four_three_ge_twelve` (`LargeF.lean`).
- **Square families, $s(F, F, 2)$ recursion, and doubling** (Lemma 4.19, Theorem 4.25, Lemmas 4.26–4.27, Corollary 4.30): `minPackets_three_mul`, `minPackets_square_two_rec`, `minPackets_six_six`, `minPackets_seven_seven_three`, `minPackets_seven_seven_four`, `minPackets_seven_seven_five`, `minPackets_twice_of_isRPDA` (`SquarePDA.lean`).
