# Some Identities of Ramanujan's $q$-Continued Fractions of Order Fourteen and Twenty-Eight, and Vanishing Coefficients

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Shraddha Rajkhowa and Nipen Saikia, *Some Identities of Ramanujan's q-Continued Fractions of Order Fourteen and Twenty-Eight, and Vanishing Coefficients* (`arXiv:2305.14988v1`, 24 May 2023), verified entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record four statement discrepancies encountered in the compiled LaTeX source `main.tex` of Shraddha Rajkhowa and Nipen Saikia, *Some Identities of Ramanujan's q-Continued Fractions of Order Fourteen and Twenty-Eight, and Vanishing Coefficients* (`arXiv:2305.14988v1`, 24 May 2023). Each item below is accompanied by a compiling counterexample to the literal printed wording under the paper's standing hypotheses and a proof of the amended statement in `Papers/arxiv_2305_14988/`.

### 1. Terminating Condition for Ramanujan's Entry 12 (Section 1, line 166)

- **Source location**: `main.tex`, Section 1, line 166 (prose preceding equation `(1.9)`).
- **Note**: The prose states *"Suppose that $a$, $b$ and $q$ are complex numbers with $|ab| < 1$ and $|q| < 1$, or that $a = b^{2m+1}$ for some integer $m$."* The second clause omits the base factor $q$ from Berndt's *Ramanujan's Notebooks, Part III*, p. 24, Entry 12, whose terminating condition is $a = b q^{2m+1}$ (for $m \in \mathbb{Z}$, with $|q| < 1$ and nonvanishing denominators).
- **Counterexample**: At $m = 0$, $a = 1$, $b = 1$, and $q = 1/2$ (which satisfies $a = b^{2m+1}$ and $|q| < 1$), the infinite-product quotient on the left-hand side of `(1.9)` is strictly positive, whereas every partial denominator $1 - ab$ and $(1 - ab)(q^{2k} + 1)$ of the continued fraction vanishes identically. Formalized in `Papers.arxiv_2305_14988.entry12_prose_typo_counterexample` (`Papers/arxiv_2305_14988/Entry12Terminating.lean`).
- **Formalized statement**: The terminating case under $a = b q^{2m+1}$ (`entry12_terminating_cfDen_div_cfNum`, `entry12_terminating_cfDen_div_cfNum_int`) is proved in `Papers/arxiv_2305_14988/Entry12Terminating.lean`, and the analytic convergent limit under $|ab| < 1$, $|q| < 1$ (`entry12_tendsto_cfDen_div_cfNum`, `entry12_tendsto_inv_cfConv`, `entry12_tendsto_inv_cfConv_of_pos`) is proved in `Papers/arxiv_2305_14988/Entry12.lean`.

### 2. Denominator Sign in Theorem 2.1(viii) (Section 2, line 201)

- **Source location**: `main.tex`, Section 2, Theorem 2.1(viii) (line 201).
- **Note**: The displayed formula prints $\psi(q)$ in the denominator:
  $$\left(\frac{1}{S_1(q^2)} + S_1(q^2)\right)\left(\frac{1}{S_2(q^2)} + S_2(q^2)\right)\left(\frac{1}{S_3(q^2)} + S_3(q^2)\right) = \frac{\phi^3(-q^7)\psi(-q^7)}{q^{9/2}\psi^3(q^{14})\psi(q)}.$$
  Combining parts `(ii)`, `(iv)`, and `(vi)` of Theorem 2.1 with Berndt's Entry 18(v) (equation `(2.18)`) and Entry 18(iv) (equation `(2.17)`, with $q \mapsto q^2$) yields the ratio $\chi(q) / f(-q^2) = 1 / \psi(-q)$, so the final denominator factor is $\psi(-q)$ rather than $\psi(q)$. (Line 236 in the proof of `(vii)` also contains a minor cross-reference slip writing "(i), (iii) and (iv)" for "(i), (iii) and (v)", while equation `(2.15)` directly below uses `(i)`, `(iii)`, and `(v)`.)
- **Counterexample**: Since $\psi(-q) < \psi(q)$ for every real $0 < q < 1$ (`thetaPsi_neg_lt_thetaPsi`), the printed right-hand side differs from the left-hand side for all real $0 < q < 1$ (`Papers.arxiv_2305_14988.thm_2_1_viii_literal_false_for_all_pos`), and in particular at $q = 1/4$ (`thm_2_1_viii_literal_false_at_one_fourth`, in `Papers/arxiv_2305_14988/ThetaIdentities.lean`).
- **Formalized statement**: With $\psi(-q)$ in the denominator, the identity is proved over arbitrary complete normed fields in `thm_2_1_viii_repaired_root` and for real $0 < q < 1$ in `thm_2_1_viii_repaired` (`Papers/arxiv_2305_14988/ThetaIdentities.lean`).

### 3. Color Multiplicity on Parts Congruent to $14 \pmod{28}$ in Theorems 3.1 and 3.2 (Section 3, lines 298–330)

- **Source location**: `main.tex`, Section 3, Theorem 3.1 (lines 298–306) and Theorem 3.2 (lines 325–330).
- **Note**: Section 3 defines $(q^{r\pm}; q^t)_\infty := (q^r, q^{t-r}; q^t)_\infty$ for $0 < r < t$ (line 295). At the self-inverse residue $r = 14$, $t = 28$, this evaluates to
  $$(q^{14\pm}; q^{28})_\infty = (q^{14}, q^{14}; q^{28})_\infty = (q^{14}; q^{28})_\infty^2,$$
  so the squared factor $(q^{14\pm}; q^{28})_\infty^2$ appearing in the generating functions `(3.5)` (line 305) and `(3.7)` (line 329) equals $(q^{14}; q^{28})_\infty^4$. Consequently, the generating functions assign **4 colors**—not 2 colors—to parts congruent to $14 \pmod{28}$ in $C_1(n)$, $C_2(n)$, $D_1(n)$, and $D_2(n)$. (In line 304, the prose also prints $(q^{14\pm}, q^{48})_\infty^2$ as a typographical slip for $(q^{14\pm}; q^{28})_\infty^2$.)
- **Counterexamples**: Under the literal two-color wording (`C1Literal`, `C2Literal`, `D1Literal`, `D2Literal`), both identities agree with the four-color counts for all $n < 14$ (including Tables 1 and 2 at $n = 7$ and $n = 6$), and both fail first at $n = 14$:
  - Theorem 3.1: $C_1^{\mathrm{lit}}(14) = 9$, $C_2^{\mathrm{lit}}(13) = 4$, and $C_3(14) = 7$, giving $C_1^{\mathrm{lit}}(14) - C_2^{\mathrm{lit}}(13) - C_3(14) = -2 \ne 0$ (`C1Literal_fourteen_sub_C2Literal_sub_C3`, `C1Literal_fourteen_sub_ne_zero`).
  - Theorem 3.2: $D_1^{\mathrm{lit}}(14) = 37$, $D_2^{\mathrm{lit}}(8) = 1$, and $D_3(14) = 38$, giving $D_1^{\mathrm{lit}}(14) - D_2^{\mathrm{lit}}(8) - D_3(14) = -2 \ne 0$ (`D1Literal_fourteen_sub_D2Literal_sub_D3`, `D1Literal_fourteen_sub_ne_zero`), all in `Papers/arxiv_2305_14988/Partitions.lean`.
- **Amended statements**: Assigning 4 colors to parts congruent to $14 \pmod{28}$ (`C1`, `C2`, `D1`, `D2`) matches the generating functions `(3.5)` and `(3.7)` identically, gives $C_1(14) = 11 = 4 + 7$ and $D_1(14) = 39 = 1 + 38$, and yields $C_1(n) - C_2(n-1) - C_3(n) = 0$ for all $n \ge 1$ (`C1_sub_C2_sub_C3_eq_zero`) and $D_1(n) - D_2(n-6) - D_3(n) = 0$ for all $n \ge 6$ (`D1_sub_D2_sub_D3_eq_zero`) in `Papers/arxiv_2305_14988/Partitions.lean`.

### 4. Sixth Term of the 7-Dissection Equation `(3.11)` in the Proof of Theorem 3.3 (Section 3, line 380)

- **Source location**: `main.tex`, Section 3, equation `(3.11)` (lines 379–380) in the proof of Theorem 3.3.
- **Note**: After multiplying `(3.10)` by $(q^7; q^{14})_\infty^2 / (q^{14}; q^{14})_\infty^2$ and dropping the vanishing $j = 5$ term, the $j = 6$ term simplifies via $(q^{112}; q^{98})_\infty = (q^{14}; q^{98})_\infty / (1 - q^{14})$ and $(q^{-14}; q^{98})_\infty = -q^{-14}(1 - q^{14})(q^{84}; q^{98})_\infty$ to
  $$-q^4 \frac{(q^7, q^{21}, q^{77}, q^{91}; q^{98})_\infty (q^{35}, q^{49}, q^{63}; q^{98})_\infty^2}{(q^{14}, q^{84}; q^{98})_\infty (q^{28}, q^{42}, q^{56}, q^{70}; q^{98})_\infty^2}.$$
  Line 380 instead prints $+q^4$ (positive sign), omits $(q^7, q^{21}, q^{77}, q^{91}; q^{98})_\infty$ from the numerator, and repeats $q^{84}$ in place of $q^{28}$ in the squared denominator factor $(q^{42}, q^{56}, q^{70}, q^{84}; q^{98})_\infty^2$. Because the $j = 6$ term still lies in the residue class $4 \pmod 7$, the headline vanishing theorem Theorem 3.3 `(i)`–`(vi)` itself is unaffected and holds as stated.
- **Counterexample**: For every real $0 < q < 1$, both the printed sixth term and the magnitude of the true sixth term are strictly positive, so the printed right-hand side (`printedDissRHS`) strictly exceeds $\sum_{n=0}^\infty \alpha_n q^n$ (`Papers.arxiv_2305_14988.printedDissRHS_ne_tsum_alphaCoeff_of_real_pos`, and explicitly at $q = 1/2$ in `printedDissRHS_half_ne_tsum_alphaCoeff`; see also `alphaCoeff_four` showing $\alpha_4 = -1$, all in `Papers/arxiv_2305_14988/VanishingCoeffs.lean`).
- **Formalized statement**: The corrected 7-dissection is proved in `eq_diss_repaired`, and all six parts of Theorem 3.3 are proved in `alphaCoeff_seven_mul_add_one` through `gammaPrimeCoeff_fourteen_mul_add_eleven` (`Papers/arxiv_2305_14988/VanishingCoeffs.lean`).

## Source & Attribution

- **Title**: *Some Identities of Ramanujan's q-Continued Fractions of Order Fourteen and Twenty-Eight, and Vanishing Coefficients*
- **Author(s)**: Shraddha Rajkhowa, Nipen Saikia
- **Copyright**: Copyright © 2023 Shraddha Rajkhowa, Nipen Saikia (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.14988 (`arXiv:2305.14988`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Compiled source coverage**: All definitions, identities, and theorems proved in `main.tex` (`arXiv:2305.14988v1`) are formalized in `namespace Papers.arxiv_2305_14988`:
  - Section 1: Ramanujan's theta functions `(1.2)`–`(1.7)` and Jacobi's triple product; Ramanujan's Entry 12 general $q$-continued fraction `(1.9)` (both the terminating case $a = b q^{2m+1}$ and the analytic convergent limit for $|ab| < 1, |q| < 1$); and the six continued fractions $S_1(q), S_2(q), S_3(q)$ of order fourteen `(1.10)`–`(1.12)` and $V_1(q), V_2(q), V_3(q)$ of order twenty-eight `(1.13)`–`(1.15)` proved both analytically (over complete normed fields and over $\mathbb{R}$) and in the formal power series ring $A\llbracket X \rrbracket$. (Equation `(1.8)` for the Rogers–Ramanujan continued fraction $R(q)$ is cited only as historical motivation in the introduction and is not used in the paper's proofs.)
  - Section 2: Berndt's Entry 30 and Entry 18 theta-function prerequisites, Theorem 2.1 `(i)`–`(viii)` (both for general complete normed fields via $q = r^4$ and for real $0 < q < 1$, with `(viii)` repaired), Theorem 2.2 `(i)`–`(viii)`, and Theorem 2.3 `(i)`–`(iii)`.
  - Section 3: Colored partition counts $p_r(n)$, $p_2(3) = 10$, generating functions `(3.1)`–`(3.3)`, Theorems 3.1 and 3.2 (derived directly from Theorems 2.1(i) and 2.2(i), with the multiplicity of colors on $14 \pmod{28}$ repaired) along with Tables 1 and 2, the Andrews–Bressoud $p$-dissection formula (proved from Ramanujan's ${}_1\psi_1$ summation and the Jordan–Kronecker identity), the 7-dissection of $1/S_1^*(q)$ (repaired), Theorem 3.3 `(i)`–`(vi)` on vanishing coefficients, and non-vanishing benchmark coefficients.
- **Statement discrepancies**: Four statement discrepancies found in `arXiv:2305.14988v1` are repaired and accompanied by compiling counterexamples in the Lean development; see `## Formalization Notes`.

## Module Map

| Module | Contents | Source correspondence (`main.tex`) |
|:--- |:--- |:--- |
| `Papers/arxiv_2305_14988/` | Top-level import umbrella exporting all ten modules | Full paper |
| `Papers/arxiv_2305_14988/ThetaDefs.lean` | `ramanujanTheta`, `thetaPhi`, `thetaPsi`, `thetaFNeg`, `thetaChi`, Jacobi triple product, `S1Root`–`S3Root`, `S1Real`–`S3Real`, `V1`–`V3` | Section 1, `(1.1)`–`(1.7)`, `(1.10)`–`(1.15)` |
| `Papers/arxiv_2305_14988/Entry12.lean` | `entry12Den`, `entry12Num`, analytic convergence of Ramanujan's Entry 12 (`entry12_tendsto_cfDen_div_cfNum`, `entry12_tendsto_inv_cfConv`, `entry12_tendsto_inv_cfConv_of_pos`) | Section 1, `(1.9)` (lines 165–169) |
| `Papers/arxiv_2305_14988/Entry12Terminating.lean` | Terminating case $a = b q^{2m+1}$ of Entry 12 (`entry12_terminating_cfDen_div_cfNum`, `entry12_terminating_cfDen_div_cfNum_int`), counterexample `entry12_prose_typo_counterexample` | Section 1, `(1.9)` (lines 165–169) |
| `Papers/arxiv_2305_14988/ContinuedFractions.lean` | Shift simplifications, `S1CfDen`–`V3CfNum`, analytic convergence `S1Root_tendsto_cf`–`V3_tendsto_cfConv_real`, formal power-series identities `entry12_cfLimit`, `S1Series_eq_cfLimit`–`V3Series_eq_cfLimit` | Section 1, `(1.10)`–`(1.15)` (lines 171–187) |
| `Papers/arxiv_2305_14988/ThetaTools.lean` | Berndt Entry 30 (`ramanujanTheta_two_dissect`, `ramanujanTheta_mul_thetaPsi`, `ramanujanTheta_mul_neg`, `ramanujanTheta_sq_eq`, `thetaQuot_inv_sub`, `thetaQuot_inv_add`) and Entry 18 (`theta_septic_prod_pos`, `theta_septic_prod_neg`, `theta_septic_prod_odd`) | Section 2, `(2.2)`–`(2.19)` |
| `Papers/arxiv_2305_14988/ThetaIdentities.lean` | `thm_2_1_i_root`–`thm_2_1_viii_repaired_root`, `thm_2_1_i`–`thm_2_1_viii_repaired`, counterexamples `thm_2_1_viii_literal_false_for_all_pos` & `thm_2_1_viii_literal_false_at_one_fourth`, `thm_2_2_i`–`thm_2_2_viii`, `thm_2_3_i`–`thm_2_3_iii` | Section 2, Theorems 2.1, 2.2, 2.3 |
| `Papers/arxiv_2305_14988/PartitionsBasic.lean` | `colorPartitionCount`, `twoColorPartitionsThree`, `colorPartitionCount_two_three`, `congrPartitionCount`, generating functions, `qPochhammerPair`, weighted-partition sum API | Section 3, `(3.1)`–`(3.3)` (lines 285–296) |
| `Papers/arxiv_2305_14988/Partitions.lean` | Generating-function bridge from `thm_2_1_i_root` and `thm_2_2_i`, `C1`–`C3` (`C1_sub_C2_sub_C3_eq_zero`), `D1`–`D3` (`D1_sub_D2_sub_D3_eq_zero`), Tables 1–2, literal-wording counterexamples at $n = 14$ | Section 3, Theorems 3.1 and 3.2, Tables 1–2 (lines 298–357) |
| `Papers/arxiv_2305_14988/AndrewsBressoud.lean` | Ramanujan's ${}_1\psi_1$ (`tsum_ramanujan_one_psi_one_cleared`), Jordan–Kronecker identity (`tsum_jordanKronecker`), Andrews–Bressoud $p$-dissection (`tsum_andrewsBressoud_dissection`) | Section 3, `(3.9)` (lines 368–371) |
| `Papers/arxiv_2305_14988/VanishingCoeffs.lean` | Formal series `invS1StarSeries`–`V3StarSeries`, coefficient sequences `alphaCoeff`–`gammaPrimeCoeff`, analytic bridges, `eq_p1_dissection`, `eq_diss_repaired`, counterexamples `printedDissRHS_ne_tsum_alphaCoeff_of_real_pos` & `printedDissRHS_half_ne_tsum_alphaCoeff`, Theorem 3.3 `(i)`–`(vi)`, benchmark coefficients | Section 3, Theorem 3.3, `(3.10)`–`(3.11)` (lines 358–382) |

## Key Formalization Notes

- **Canonical carriers**: Infinite $q$-products use `TauCeti.qPochhammerInf` and finite $q$-Pochhammer symbols use `TauCeti.qPochhammer`; continued-fraction convergents and formal limits use `PowerSeries.cfConv`, `PowerSeries.cfNum`, `PowerSeries.cfDen`, and `PowerSeries.cfLimit`; colored partitions use `Combinatorics.ColoredPartition` and `Combinatorics.weightedPartitionCount` over `ℕ`.
- **Fractional powers of $q$**: For $S_1(q), S_2(q), S_3(q)$ and Theorem 2.1, identities are proved first over an arbitrary complete normed field `𝕜` in the fourth-root parameter $r$ ($q = r^4$, avoiding branch-cut ambiguity for $q^{1/4}$), and then specialized directly to positive real $0 < q < 1$ via `Real.rpow` (`S1Real`–`S3Real`, `thm_2_1_i`–`thm_2_1_viii_repaired`).
- **Building**:
  ```bash
  lake build
  ```
