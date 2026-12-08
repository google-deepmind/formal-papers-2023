# Formalization of `arXiv:2312.15227v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Aled Williams and Daiki Haijima, *Considering a Classical Upper Bound on the Frobenius Number* (`arXiv:2312.15227v2`).

All definitions, propositions, lemmas, corollaries, and theorems in `Papers/arxiv-2312.15227/` (exported via `Papers/arxiv_2312_15227/` in `namespace Papers.arxiv_2312_15227`) and the supporting library module `PaperLib/NumberTheory/GaussSum/FourierDedekind.lean` are proved completely (`0` `sorry`s) under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or megatheorems.

## Formalization Notes

The notes below record verified mathematical discrepancies found in the compiled LaTeX source `main.tex` of Aled Williams and Daiki Haijima, *Considering a Classical Upper Bound on the Frobenius Number* (`arXiv:2312.15227v2`), together with compiling counterexamples and adjusted formulations proved under standard Lean axioms in `Papers/arxiv-2312.15227/`.

The two main upper-bound theorems — **Theorem 1** (`Corrected_Beck_bound`, `main.tex:247–255`) and **Theorem 2** (`Original_Corrected_Beck_bound`, `main.tex:259–264`) — are valid as stated (with the tacit dimension condition $n \ge 3$ required for $a_3$ to appear).

### 1. Boundary and Equality Cases in Theorem 3 (`UB2_vs_UB1_Finite_Cases`, `main.tex:298–308`)

**Source statement (`main.tex:298–308`, `arXiv:2312.15227v2`)**: Theorem 3 assumes that $\mathbf{a} = (a_1, \dots, a_n)^\top$ satisfies the pairwise-coprime condition (2) with non-strict ordering $a_1 \le a_2 \le \dots \le a_n$, and states that $UB_2(\mathbf{a})$ is sharper than $UB_1(\mathbf{a})$ only when $(a_1, a_2, a_3)$ lies in an explicit 30-element set `sharper30Triples` (including $(1, 2, 25)$).

**Discrepancies**:
1. **Infinite $a_1 = a_2 = 1$ family**: Because condition (2) allows $a_1 = a_2 = 1$ (since $\gcd(1, 1) = 1$) and Theorem 3 uses non-strict ordering $a_1 \le a_2 \le \dots \le a_n$, every vector $(1, 1, k)^\top$ with $k \ge 1$ satisfies all stated hypotheses of Theorem 3 and has $UB_2(1, 1, k) < UB_1(1, 1, k)$, yet $(1, 1, k)$ does not belong to the 30-element list.
   - Compiling witness: `Papers.arxiv_2312_15227.erratum_theorem3_one_one_counterexample`.
2. **Exact equality at $(1, 2, 25)$**: The triple $(1, 2, 25)$ listed at `main.tex:303` satisfies
   $$1 \cdot 2 \cdot 25 \cdot (1 + 2 + 25) = 1400 = 1^2 + 2^2 + 25^2 + 10(2 + 50 + 25),$$
   so $UB_2(1, 2, 25) = UB_1(1, 2, 25)$ rather than $UB_2(1, 2, 25) < UB_1(1, 2, 25)$.
   - Compiling witness: `Papers.arxiv_2312_15227.erratum_theorem3_equality_one_two_twentyFive`.

**Adjusted formulation**:
- Under the strict initial ordering $a_1 < a_2$ (which, together with condition (2) and $a_1 \le a_2 \le \dots \le a_n$, forces $a_1 < a_2 < a_3$), $UB_2(\mathbf{a}) \le UB_1(\mathbf{a})$ holds if and only if $(a_1, a_2, a_3) \in \text{sharper30Triples}$ (30 triples), and strict sharpness $UB_2(\mathbf{a}) < UB_1(\mathbf{a})$ holds if and only if $(a_1, a_2, a_3) \in \text{strictSharper29Triples}$ (the 29 triples excluding $(1, 2, 25)$). Formalized in `Papers.arxiv_2312_15227.ub2_vs_ub1_finite_cases`.
- Under the unamended non-strict ordering $a_1 \le a_2 \le \dots \le a_n$, the exact characterization adjoins the branch $a_1 = a_2 = 1$ to both equivalences. Formalized in `Papers.arxiv_2312_15227.ub2_vs_ub1_finite_cases_monotone`.

### 2. Sign and Radicand Coefficients in the Section 4 Difference Formula (`main.tex:350–354`)

**Source statement (`main.tex:350–354`, `arXiv:2312.15227v2`)**: The displayed equation writes
$$UB_1(\mathbf{a}) - UB_2(\mathbf{a}) = \frac{1}{2}\Bigl(\sqrt{a_1 a_2 a_3(a_1+a_2+a_3)} - \sqrt{\tfrac{1}{3} a_1 a_2 a_3(a_1+a_2+a_3) + (a_1+a_2+a_3)^2 + \tfrac{8}{3}(a_1 a_2 + a_2 a_3 + a_3 a_1)}\Bigr).$$

**Discrepancy**: Comparing against the definitions of $UB_1$ and $UB_2$ (`main.tex:279–294`), the right-hand side has the opposite sign (corresponding to $UB_2(\mathbf{a}) - UB_1(\mathbf{a})$, consistent with the surrounding prose on `main.tex:312, 348–359` and the diagonal formula on `main.tex:357`) and writes $\frac{1}{3} a_1 a_2 a_3(a_1 + a_2 + a_3) + (a_1 + a_2 + a_3)^2$ in place of $\frac{2}{3} a_1 a_2 a_3(a_1 + a_2 + a_3) + \frac{1}{3}(a_1 + a_2 + a_3)^2$.
- Compiling witness (at $(2, 3, 5)$): `Papers.arxiv_2312_15227.erratum_section4_diff_formula_false`.

**Adjusted formulation**:
- Exact identity for $UB_2(a_1, a_2, a_3) - UB_1(a_1, a_2, a_3)$: `Papers.arxiv_2312_15227.ub2Triple_sub_ub1Triple_eq`.
- Diagonal specialization at $a_1 = a_2 = a_3 = x > 0$, recovering $\frac{1}{2} x^2 (\sqrt{3} - \sqrt{2 + 11/x^2})$ from `main.tex:357`: `Papers.arxiv_2312_15227.ub2Triple_sub_ub1Triple_diag`.

### Minor Typographical Notes in Proofs

The following local typographical slips appear inside proofs in `main.tex` without affecting the validity of the proved theorems (our formal proofs use the algebraically exact intermediate steps):
- **Section 5 (`main.tex:394, 421–424`)**: The dimension reduction writes $F^*(\mathbf{a}) \le F^*(a_1, a_2, a_3) + a_3 + a_4 + \dots + a_n$ with an extra $+ a_3$, and `main.tex:422` omits the factor $\frac{1}{2}$ on $a_1 + a_2 + a_3$; the exact reduction is $F^*(\mathbf{a}) \le F^*(a_1, a_2, a_3) + \sum_{i \ge 4} a_i$ (`Papers.arxiv_2312_15227.posFrobenius_le_first_three_add_tail`), which yields Theorem 1 cleanly.
- **Section 5 (`main.tex:399–400`)**: The intermediate expansion of $-\sum_{m=0}^{c-1} ((m/c))^2 - \frac{1}{4c}$ drops a leading minus sign on `main.tex:399` and a factor of $6$ in the denominator of $\frac{(2c-1)(c-1)c}{6c^2}$ on `main.tex:400`, while the resulting lower bound $-\frac{c}{12} - \frac{5}{12c}$ on `main.tex:401` is exact (`GaussSum.neg_le_re_fourierDedekindSum_two`).
- **Section 6 (`main.tex:524, 559`)**: On `main.tex:524`, the right-hand side writes $UB_2(2, 3, 5) \le UB_2(2, 3, 5)$ instead of $UB_2(2, 3, 5) \le UB_2(2, 3, a_3)$; on `main.tex:559`, $(3 - 1)(5 - 1) - 1$ is printed as $9$ instead of $7$ (both $7$ and $9$ lie strictly below $UB_2(3, 5, 7) \approx 12.343135$).

## Source & Attribution

- **Title**: *Considering a Classical Upper Bound on the Frobenius Number*
- **Author(s)**: Aled Williams, Daiki Haijima
- **Copyright**: Copyright © 2023 Aled Williams, Daiki Haijima (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.15227 (`arXiv:2312.15227v2`); arXiv math.NT
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Notes

- **Canonical carriers**: The Frobenius number $F(\mathbf{a})$ is formalized using the canonical integer-valued `Nat.genFrobenius a 0` from `PaperLib.NumberTheory.Diophantine.GeneralizedFrobenius`. Sawtooth sums, Fourier–Dedekind sums $\sigma_t(a, b; c)$, strictly positive denumerants $p'_A(b)$, and the Beck–Diaz–Robins three-variable positive denumerant formula are formalized in `PaperLib.NumberTheory.GaussSum.FourierDedekind`.
- **Repaired minor source discrepancies**: Two minor discrepancies in Section 4 (the $a_1 = a_2 = 1$ boundary case and $(1, 2, 25)$ equality case in Theorem 3, and the printed formula for $UB_1(\mathbf{a}) - UB_2(\mathbf{a})$) are documented with compiling standard-Lean-axioms witnesses and adjusted formulations in `## Formalization Notes`.
- **Empirical plots & prose conclusion**: Section 4 includes Monte Carlo simulation scatter plots (Figures 1–4) illustrating $UB_2(\mathbf{a}) - UB_1(\mathbf{a})$, and Section 7 (*Conclusions and Future Work*) is prose-only; neither contains formal theorem statements.

## Module Structure

- `Papers/arxiv_2312_15227/`: public umbrella exporting all paper modules.
- `Papers/arxiv-2312.15227/Basic.lean`: Sections 1–2 (conditions (1)–(2), knapsack polytope $P(\mathbf{a}, b)$, $(6, 10, 15)^\top$ witness, Sylvester's formula (3), Propositions 1–2, Lemmas 1–2, Corollary 1).
- `Papers/arxiv-2312.15227/CorrectedBound.lean`: Sections 3 and 5 ($UB_1$, $UB_2$, Proposition 3 with $(3, 6, 19)^\top$ and $(2, 4, 6, a_4, \dots, a_n)^\top$, strictly positive Frobenius number $F^*(\mathbf{a})$, quadratic denumerant lower bound, Theorem 1).
- `Papers/arxiv-2312.15227/OriginalBound.lean`: Sections 3 and 6 (Proposition 4, Eq. (9) polynomial equivalence, $a_1 a_2 < 33$ reduction, cases (i)–(v), Theorem 2).
- `Papers/arxiv-2312.15227/Comparison.lean`: Section 4 (`sharper30Triples`, `strictSharper29Triples`, Theorem 3 under both $a_1 < a_2$ and full monotonicity, exact difference identity and diagonal specialization, compiling formalization notes witnesses).
- `PaperLib/NumberTheory/GaussSum/FourierDedekind.lean`: reusable sawtooth kernel $((x))$, Fourier–Dedekind sums $\sigma_t((c_i); c)$, periodic sawtooth representation (Eq. (8)), Cauchy–Schwarz lower bound $-c/12 - 5/(12c)$, and Beck–Diaz–Robins exact formula for $p'_{\{a,b,c\}}(t)$.

## Paper-to-Lean Correspondence

| Paper Result (`main.tex`, `arXiv:2312.15227v2`) | Lean Declaration (`Papers.arxiv_2312_15227.*`) |
| --- | --- |
| Conditions (1) & (2) (`main.tex:75, 93`) | `IsPrimitiveVec`, `IsPairwiseCoprimeVec`, `isPairwiseCoprimeVec_iff_isPrimitiveVec_two` |
| Knapsack polytope $P(\mathbf{a}, b)$ (`main.tex:84–87`) | `knapsackPolytope`, `isGreatest_noIntPoint_knapsackPolytope`, `exists_isGreatest_noIntPoint_knapsackPolytope_iff` |
| Witness $(6, 10, 15)^\top$ (`main.tex:96`) | `isPrimitiveVec_six_ten_fifteen`, `not_isPairwiseCoprimeVec_six_ten_fifteen` |
| Eq. (3) Sylvester $n = 2$ (`main.tex:102–107`) | `frobenius_pair_eq` |
| Proposition 1 (`Proposition_ODD_Exists`, `main.tex:152`) | `exists_odd_of_isPrimitiveVec` |
| Proposition 2 (`Proposition_Lower_Bound`, `main.tex:162`) | `leastOdd`, `leastOdd_sub_two_le_frobenius` |
| Lemma 1 (`dependency_on_maximum`, `main.tex:173`) | `no_upper_bound_independent_of_max` |
| Lemma 2 (`Upper_Bound_from_Sylvester`, `main.tex:187`) | `frobenius_le_sylvester_pair` |
| Corollary 1 (`Improved_Upper_Bound_from_Sylvester`, `main.tex:204`) | `frobenius_le_sylvester_first_two`, `sylvester_first_two_le_pair` |
| Proposition 3 & Eqs. (5)–(6) (`main.tex:223–241`) | `exists_counterexample_ub2_of_isPrimitiveVec`, `counterexample_three_six_nineteen`, `counterexample_two_four_six`, `exists_explicit_counterexample_two_four_six` |
| Theorem 1 (`Corrected_Beck_bound`, `main.tex:247`, §5) | `posFrobenius`, `posFrobenius_le_first_three_add_tail`, `posDenumerant_three_lower_bound`, `posFrobenius_three_le`, `frobenius_le_ub1` |
| Theorem 2 (`Original_Corrected_Beck_bound`, `main.tex:259`, §6) | `ub2Triple_le_ub1Triple_iff`, `mul_lt_33_of_ub2Triple_le_ub1Triple`, `sylvester_lt_ub2Triple_of_mul_lt_33`, `frobenius_le_ub2` |
| Theorem 3 (`UB2_vs_UB1_Finite_Cases`, `main.tex:298`, repaired) | `sharper30Triples`, `strictSharper29Triples`, `ub2_vs_ub1_finite_cases`, `ub2_vs_ub1_finite_cases_monotone` |
| Section 4 difference & diagonal formula (`main.tex:350–358`, repaired) | `ub2Triple_sub_ub1Triple_eq`, `ub2Triple_sub_ub1Triple_diag` |
| Proposition 4 (`increasing_upper_bound`, `main.tex:463`) | `hasDerivAt_ub2Triple_third`, `deriv_ub2Triple_third_pos`, `ub2Triple_strictMonoOn_third`, `ub2Triple_lt_of_lt_third`, `ub2Triple_le_of_le_third` |
