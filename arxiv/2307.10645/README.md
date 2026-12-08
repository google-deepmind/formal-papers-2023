# Cantor's List of Real Algebraic Numbers of Heights 1 to 7

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Wolfdieter Lang, *"Cantor's List of Real Algebraic Numbers of Heights 1 to 7"* (`arXiv:2307.10645v1`).

## Formalization Notes

All items below refer to the source preprint of Wolfdieter Lang, *"Cantor's List of Real Algebraic Numbers of Heights 1 to 7"* (`arXiv:2307.10645v1`, `CantorAlgNr.tex`). Every item is accompanied by explicit Lean 4 counterexamples (where applicable) and verified formulations proved under standard Lean axioms in `Papers/arxiv_2307_10645/`.

1. **Section 1, Remark (b) — Cubic factorization typo (`CantorAlgNr.tex:138`)**
   - **Printed claim**: Writes $P(3, x) = x^3 + x^2 - x - 1 = (x - 1)(x - 1)^2$ while listing the roots with multiplicity as $1, -1, -1$.
   - **Note**: $(x - 1)(x - 1)^2 = (x - 1)^3 \ne x^3 + x^2 - x - 1$ (their difference evaluates to $8$ at $x = -1$). The true integer factorization matching the stated roots $1, -1, -1$ is $(x - 1)(x + 1)^2$.
   - **Counterexample and formalization**: `Papers.arxiv_2307_10645.remarkBPoly_ne_printed_factor` and `Papers.arxiv_2307_10645.remarkBPoly_eq_factor` in [Descartes.lean](Papers/arxiv_2307_10645/Descartes.lean).

2. **Section 2, Example 2 ($n = 7, k = 2$) — Printed composition `[2, 3, 1]` instead of `[2, 1, 3]` (`CantorAlgNr.tex:221`)**
   - **Printed claim**: Lists $[2, 3, 1]$ alongside $[1, 2, 3]$, $[3, 1, 2]$, and $[3, 2, 1]$ as having complex conjugate roots for $(+, +), (-, +)$ and factorizing for $(+, -), (-, -)$.
   - **Note**: $[2, 3, 1]$ gives $2x^2 \pm 3x + 1 = (2x \pm 1)(x \pm 1)$, which is reducible over $\mathbb{Z}$ with only real roots for $(+, +)$ and $(-, +)$, whereas $2x^2 \pm 3x - 1 \in \mathrm{cantorPolySet}(7, 2)$ is irreducible with $2$ real roots for $(+, -)$ and $(-, -)$. The missing fourth all-complex/reducible composition at $n = 7, k = 2$ is `[2, 1, 3]`.
   - **Counterexample and formalization**: `Papers.arxiv_2307_10645.example2_printed_231_counterexample` and `Papers.arxiv_2307_10645.example2_height_seven_deg_two` in [Section2Examples.lean](Papers/arxiv_2307_10645/Section2Examples.lean).

3. **Section 2, Example 2 ($n = 7, k = 4$) — Number of non-real roots stated as 2 instead of 4 (`CantorAlgNr.tex:223`)**
   - **Printed claim**: States that `[2, 1, 0, 0, 1]`, `[2, 0, 1, 0, 1]`, `[2, 0, 0, 1, 1]`, `[1, 1, 0, 0, 2]`, `[1, 0, 1, 0, 2]`, and `[1, 0, 0, 1, 2]` each lead to "a pair of complex conjugate $\omega$s" for signs $(+, +)$ and $(-, +)$.
   - **Note**: Each of these $12$ irreducible quartics has **zero** real roots (Sturm count $0$) and therefore **$4$** distinct non-real complex roots (two conjugate pairs, not one pair of $2$ roots).
   - **Counterexample and formalization**: `Papers.arxiv_2307_10645.example2_height_seven_deg_four_pos_const` in [Section2Examples.lean](Papers/arxiv_2307_10645/Section2Examples.lean).

4. **Section 2, Example 3 ($n = 5, k = 2$) — Printed `[1, 2, 1]` for unrecorded quadratic signatures (`CantorAlgNr.tex:228`)**
   - **Printed claim**: Cites $n = 5$, $k = 2$, composition $[1, 2, 1]$ with signatures $(-, +)$ and $(+, +)$ as giving a complex conjugate pair.
   - **Note**: $[1, 2, 1]$ with signs $(-, +)$ and $(+, +)$ yields $x^2 - 2x + 1 = (x - 1)^2$ and $x^2 + 2x + 1 = (x + 1)^2$, both reducible over $\mathbb{Z}$ with real roots $\pm 1$ and zero non-real roots. The corresponding complex-conjugate examples in adjacent heights are $[1, 1, 1]$ ($n = 4$) and $[3, 1, 1]$ ($n = 6$), each giving $2$ non-real roots for $(s_1, +1)$.
   - **Counterexample and formalization**: `Papers.arxiv_2307_10645.example3_printed_121_counterexample` in [Section2Examples.lean](Papers/arxiv_2307_10645/Section2Examples.lean).

5. **Section 2, Table 3, row `c = 95` ($n = 6, k = 3$, `[1, 0, 2, 1]`) — Opposite sign `(−, −)` (`CantorAlgNr.tex:410`)**
   - **Printed claim**: Assigns signs $(-, -)$ to $\omega(95) = +0.4533976515\dots$ under composition $[1, 0, 2, 1]$.
   - **Note**: Signs $(-, -)$ define $x^3 - 2x - 1 = (x + 1)(x^2 - x - 1)$, which factorizes over $\mathbb{Z}$ (hence is not in $\mathrm{cantorPolySet}(6, 3)$) and does not vanish on $(0.4533976515, 0.4533976516)$. The correct signature is $(+, -)$, defining $x^3 + 2x - 1 \in \mathrm{cantorPolySet}(6, 3)$ with unique real root in $(0.4533976515, 0.4533976516)$.
   - **Counterexample and formalization**: `Papers.arxiv_2307_10645.table3_row95_printed_sign_counterexample` in [LowHeightTables.lean](Papers/arxiv_2307_10645/LowHeightTables.lean).

6. **Section 2, Table 4, rows `c = 132..135` ($n = 7, k = 2$, `[5, 1]` and `[1, 5]`) — Wrong `(+)` signs and swapped root formulas (`CantorAlgNr.tex:470-473`)**
   - **Printed claim**: Pairs `[5, 1]` with signs $(+)$ and $(-)$ and values $\mp(-1 + 2\varphi)$, and pairs `[1, 5]` with signs $(+)$ and $(-)$ and values $\mp(-1 + 2\varphi)/5$.
   - **Note**: For $k = 2$ and $a_1 = 0$, the $(+)$ signature polynomials $5x^2 + 1$ and $x^2 + 5$ have no real roots. Under the true $(-)$ signature, the printed roots are swapped between the two compositions: $5x^2 - 1$ (`[5, 1]`, $(-)$) has roots $\mp(-1 + 2\varphi)/5 = \mp 1/\sqrt{5}$, whereas $x^2 - 5$ (`[1, 5]`, $(-)$) has roots $\mp(-1 + 2\varphi) = \mp\sqrt{5}$. (Evaluating $5x^2 - 1$ at $\mp(-1 + 2\varphi)$ gives $24 \ne 0$.)
   - **Counterexample and formalization**: `Papers.arxiv_2307_10645.table4_rows132_135_counterexample`, `Papers.arxiv_2307_10645.table4_rows132_135_repaired`, and `Papers.arxiv_2307_10645.batchRoots_batch72` in [HeightSevenTable.lean](Papers/arxiv_2307_10645/HeightSevenTable.lean).

7. **Section 1, Remark (j) and Table 5, rows `c = 172..175` ($n = 7, k = 3$, `[3, 0, 1, 1]`) — First-root ordering exception (`CantorAlgNr.tex:189-192, 524-527`)**
   - **Printed claim**: Remark (j) states that different signatures for a given composition are ordered by increasing first $\omega$, except where arranging $-|\omega|$ immediately before $+|\omega|$ is possible; Table 5 then lists `[3, 0, 1, 1]` with $(+, +), (+, -)$ ($\omega(172) = -0.5365651646\dots$, $\omega(173) = +0.5365651646\dots$) before $(-, +), (-, -)$ ($\omega(174) = -0.8513830728\dots$, $\omega(175) = +0.8513830728\dots$).
   - **Note**: Both pairs already satisfy $-|\omega|$ followed by $+|\omega|$, yet their first roots appear in decreasing order ($-0.5365651646\dots > -0.8513830728\dots$), reversing the increasing first-root rule stated in Remark (j) (under which $(-, +), (-, -)$ would precede $(+, +), (+, -)$).
   - **Formalization**: `Papers.arxiv_2307_10645.remarkJ_reflection_pairs` verifies sign-reflection pairing uniformly across all $17$ active batches, and `Papers.arxiv_2307_10645.remarkJ_firstRoot_order` verifies strictly increasing first roots across collapsed reflection pairs for every composition group in heights $1 \le n \le 7$ with an explicit disjunctive clause documenting Table 5's `[3, 0, 1, 1]` ordering (`ω(172)..ω(175)`) in [CantorList.lean](Papers/arxiv_2307_10645/CantorList.lean).

## Source & Attribution

- **Title**: *Cantor's List of Real Algebraic Numbers of Heights 1 to 7*
- **Author(s)**: Wolfdieter Lang
- **Copyright**: Copyright © 2023 Wolfdieter Lang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.10645 (`arXiv:2307.10645`, version formalized: `arXiv:2307.10645v1`, `CantorAlgNr.tex`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: All declarations live strictly inside `namespace Papers.arxiv_2307_10645`.
- **Coverage**: Formalizes Section 1 (Eqs. (1)–(3), countability, height-degree enumeration, and Remarks (a)–(j)) and Section 2 (Examples 1–4, all 291 entries $\omega(1)\dots\omega(291)$ across Tables 1–7 with closed forms and 10-digit isolating intervals, the unique-address theorem for height $n \le 7$, and Table 9 counts $\Phi(n,k)$ and $\Phi(n)$ for $n = 1\dots 7$). The source paper omits "Table 8" in numbering and prints `\omega(0) = 0` at Section 2 line 206 where Table 1 defines $\omega(1) = 0$; `cantorOmega` uses 1-based indices $1 \le c \le 291$ (returning `0` outside that range), and OEIS A-number labels printed in the last column are outside the mathematical scope.
- **Formalization notes**: Six mathematical discrepancies in `arXiv:2307.10645v1` are disproved with explicit counterexamples and formalized in amended form, and the Remark (j) first-root ordering exception in Table 5 (rows `c = 172..175`) is documented; see `## Formalization Notes`.

## Canonical Shared Carriers Reused

- `Polynomial` (`ℤ[X]`, `ℚ[X]`, `ℝ[X]`, `ℂ[X]`), `Polynomial.l1Norm`, `Polynomial.signVariations` (Mathlib / TauCeti)
- `TauCeti.primitiveMinpoly`, `TauCeti.naiveHeight`, `TauCeti.Polynomial.finite_setOf_natDegree_le_abs_intCoeff_le` (`TauCeti`)
- `TauCeti.Sturm` and `PaperLib.NumberTheory.AlgebraicIntegers.RealSturm` (`Polynomial.intListToPoly`, `polySturmSeq`, `polySignVarBot`, `polySignVarTop`)
- `UniqueFactorizationMonoid.radical`, `Real.goldenRatio`, `Composition`, `Nat.Partition` (Mathlib)

## Module Map

- [Papers/arxiv_2307_10645/](Papers/arxiv_2307_10645/) — root export importing all 12 submodules.
- [Height.lean](Papers/arxiv_2307_10645/Height.lean) — Section 1 Eqs. (1)–(3) (`cantorK`, `cantorHeightPoly`, `cantorHeight`, `cantorPolySet`, `cantorRealDegreeSet`, `cantorRealSet`, `phiCount`, `phiTotal`), finiteness, countability (`countable_real_algebraic`), and height-degree bijection (`exists_cantor_height_bijection`).
- [Descartes.lean](Papers/arxiv_2307_10645/Descartes.lean) — Remark (b) Descartes' rule of signs (`descartes_pos_le`, `descartes_pos_even_sub`, `descartes_neg_le`, `descartes_neg_even_sub`), complex conjugate pairing (`complex_conj_isRoot_iff`, `even_natDegree_sub_roots_card`), Example 2(iii) constant-term sign-flip theorem (`roots_pos_countP_eq_one_of_leading_pos_eval_zero_neg`), and cubic `remarkBPoly` (`remarkBPoly_eq_factor`, `remarkBPoly_ne_printed_factor`).
- [DegreeQuadratic.lean](Papers/arxiv_2307_10645/DegreeQuadratic.lean) — Remark (c) (`k = 1`, `n = 1` and `n ≥ 2`), Remark (d)(i) (`k = 2`, `a₁ = 0`, squarefree-kernel condition, `q = 2` and `q = 13` examples), and Remark (d)(ii) (Eq. (4) quadratic theory `quadCandPoly`, `quadDiscrim`).
- [DegreeBounds.lean](Papers/arxiv_2307_10645/DegreeBounds.lean) — Remark (d)(ii) `n = 4` golden-ratio example (`Φ(4, 2) = 8`), Remark (e) (`k = n`), and Remark (f) (`k = n - 1` for `n ≥ 3`).
- [PolynomialIrredCert.lean](Papers/arxiv_2307_10645/PolynomialIrredCert.lean) — Exhaustive candidate generator `cantorLists` and decidable small-degree irreducibility verifier `isIrredSmallBool` (`k ≤ 5`).
- [PolynomialCert.lean](Papers/arxiv_2307_10645/PolynomialCert.lean) — Decidable Sturm root counter `sturmRootCount`, isolating-interval verifier `checkBracketsList`, root extractor `bracketRoot`, and degree-batch verifier `checkDegreeBatchBool`.
- [TableCert.lean](Papers/arxiv_2307_10645/TableCert.lean) — Bridge from `checkDegreeBatchBool` to `cantorRealDegreeSet` and `phiCount`, closed-form rational/quadratic/golden/radical certificates (`checkRatInt`, `checkQuadSurdInt`, `checkGoldenSurdInt`, `checkPureRootPosInt`, `checkPureRootNegInt`), and 10-digit sub-interval checks.
- [LowHeightTables.lean](Papers/arxiv_2307_10645/LowHeightTables.lean) — Certification of `n = 1..6` (`ω(1)..ω(119)`, batches `batch11..batch64`), `cantorListHeight1To6`, `iUnion_cantorRealSet_one_to_six`, `nodup_cantorListHeight1To6`, all `87` closed forms, all `32` ten-digit decimal intervals, and Table 3 row `c = 95` counterexample (`table3_row95_printed_sign_counterexample`).
- [HeightSevenTable.lean](Papers/arxiv_2307_10645/HeightSevenTable.lean) — Certification of `n = 7` (`ω(120)..ω(291)`, batches `batch71..batch75`), `cantorRealSet_seven`, `phiTotal_seven`, all `56` closed forms, all `116` ten-digit decimal intervals, and Table 4 rows `c = 132..135` counterexample and repair (`table4_rows132_135_counterexample`, `table4_rows132_135_repaired`).
- [Compositions.lean](Papers/arxiv_2307_10645/Compositions.lean) — Remark (a) relatively prime partitions/compositions (`IsRelPrimePartition`, `IsRelPrimeComposition`, A000837/A000740 initial terms, `polyRelPrimeComposition`), Remark (g) (`recordedComposition`), Remark (h) (`sorted_real_roots_pairwise_lt`), Remark (i) (`compOrderLe`), and Remark (j) (`signReflectPoly`, `omega_40_to_43_signature_order`).
- [Section2Examples.lean](Papers/arxiv_2307_10645/Section2Examples.lean) — Section 2 Examples 1–4 and formalization notes counterexamples/repairs for `[2, 3, 1]` (`example2_printed_231_counterexample`), `n = 7, k = 4` complex-root count (`example2_height_seven_deg_four_pos_const`), and `[1, 2, 1]` (`example3_printed_121_counterexample`).
- [CantorList.lean](Papers/arxiv_2307_10645/CantorList.lean) — Unified 291-entry sequence `cantorOmegaList`, 1-based lookup `cantorOmega`, Tables 1–7 segment lengths (`[43, 40, 42, 42, 44, 46, 34]`), `nodup_cantorOmegaList`, `existsUnique_address_of_cantorHeight_le_seven`, Table 9 counts (`[1, 2, 4, 12, 28, 72, 172]`), and batch-wide verification of Remarks (g)–(j).
