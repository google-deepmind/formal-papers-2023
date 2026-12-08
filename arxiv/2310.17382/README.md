# Formulae for the Number of Non-Negative Integer Solutions of Linear Diophantine Equation and Inequality

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Eteri Samsonadze's paper (`arXiv:2310.17382v1`), proved unconditionally in
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Formulae for the number of non-negative integer solutions of linear Diophantine equation and inequality*
- **Author(s)**: Eteri Samsonadze
- **Copyright**: Copyright © 2023 Eteri Samsonadze (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.17382 (`arXiv:2310.17382v1`, formalized version `arXiv:2310.17382v1`); English translation of *Proc. Tbilisi State University*, 239 (1983), 36–42.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, intermediate proof identities, main enumeration formulae,
remarks, and worked examples in `arXiv:2310.17382v1` under standard Lean axioms, with zero
imported external axioms or open-conjecture hypotheses:

- **Linear Diophantine equation formula (Equations (1)–(5) and remarks)**: For $n \ge 1$, strictly
  positive integer coefficients $a_1, \dots, a_n$, non-negative integer target $b$, and
  $M = \mathrm{lcm}(a_1, \dots, a_n)$ (as well as any positive common multiple $M$ of
  $a_1, \dots, a_n$), the number $P(b)$ of non-negative integer solutions to
  $\sum_{i=1}^n a_i x_i = b$ (`Nat.linearDenumerant a b`) satisfies
  $$P(b) = \sum_{t_1=0}^{d_1 - 1} \cdots \sum_{t_n=0}^{d_n - 1} C(f(t_1, \dots, t_n) + 1; n - 1),$$
  where $d_i = M / a_i$, $f(t_1, \dots, t_n) = \frac{1}{M}(b - \sum_{i=1}^n a_i t_i) \in \mathbb{Q}$,
  and $C(k, l) = \frac{1}{l!} k(k+1)\cdots(k+l-1)$ when $k$ is a positive integer (`IsPosNatRat k`)
  and $0$ otherwise. All intermediate Kronecker-symbol series steps (Equation (3) and Euclidean
  residue splitting), the unit-coefficient decomposition (Equation (4)), Gelfond's rising-product
  summation identity, the weak-composition rising-factorial formula (Equation (5)), summand-count
  independence of $b$, and the sharp non-negativity threshold $b \ge n M - \sum_{i=1}^n a_i$ are
  proved in full.
- **Linear Diophantine inequality formula (Formula (6))**: Via the slack-variable bijection between
  non-negative integer solutions of $\sum_{i=1}^n a_i x_i \le b$ and
  $x_{n+1} + \sum_{i=1}^n a_i x_i = b$, the solution count $Q(b)$ (`ineqDenumerant a b`) is
  expressed as a residue-box sum over $\prod_{i=1}^n \{0, \dots, d_i - 1\} \times \{0, \dots, M - 1\}$
  using the $(n + 1)$-variable quotient
  $f(t_1, \dots, t_{n+1}) = \frac{1}{M}(b - \sum_{i=1}^n a_i t_i - t_{n+1})$.
- **Residue-slice reduction and worked parity example (Formula (7), System (8), and Example)**:
  Grouping residue-box tuples by $c = \sum_{j=1}^n a_j t_j = r + (i - 1)M$ ($r = b \bmod M$,
  $b' = \lfloor b / M \rfloor$) yields the $n$-term formula
  $$P(b) = \sum_{i=1}^n l_i \, C(b' + 2 - i; n - 1),$$
  where $l_i = P'(r + (i - 1)M)$ counts residue-box solutions (`Nat.boundedDenumerant`) and depends
  only on $(a_1, \dots, a_n)$ and $b \bmod M$. The comparison $P'(c) \le P(c)$, vanishing of
  $P'(c)$ for $c > n M - \sum_{j=1}^n a_j$, and the worked example
  $x_1 + \dots + x_{n-1} + 2 x_n = b$ ($M = 2$, $P'(c) = \binom{n - 1}{c}$, and explicit parity
  formulae for even and odd $b$) are formalized together with concrete multi-variable evaluations.

### Formalization Notes on Typographical Conventions in `main.tex`

Consistent with standard Russian terminology and the abstract (`a_i > 0, b >= 0`) and Example
(`m > 0`), "natural number" in `main.tex` denotes a strictly positive integer. Routine typographical
slips in the English translation—`n >= a` on line 67 (proved here for all $1 \le n$, generalizing
$2 \le n$ on line 111), the duplicated `\sum_{t_n=0}^{d_n-1}` in display (4) on line 100, the
argument list `f(t_1, ..., t_n)` on line 127 clarified immediately by `where f(t_1, ..., t_{n+1}) = ...`
on line 129, and `c <= t_j` for `0 <= t_j` in prose on line 165—are normalized to their clear
intended mathematical meaning.

## Module Map

| Module | Source lines (`main.tex`) | Main declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2310_17382/EquationFormula.lean` | Lines 59–131 (Equations (1)–(6) and remarks) | `IsPosNatRat`, `risingCoeff`, `blockQuotient`, `kroneckerSym`, `linearDenumerant_eq_tsum_kroneckerSym`, `tsum_kroneckerSym_eq_tsum_sum_range`, `unitSumCount`, `linearDenumerant_eq_sum_unitSumCount`, `sum_Icc_risingProd_eq`, `unitSumCount_natCast_eq_risingProd`, `linearDenumerant_eq_sum_risingCoeff_of_dvd`, `linearDenumerant_eq_sum_risingCoeff`, `blockQuotient_nonneg_of_ge`, `ineqDenumerant`, `ineqSlackEquiv`, `ineqDenumerant_eq_linearDenumerant_snoc_one`, `ineqDenumerant_eq_sum_risingCoeff` |
| `Papers/arxiv_2310_17382/ResidueReduction.lean` | Lines 133–182 (Formula (7), System (8), remarks, and Example) | `mem_boundedDenumerantSet_div_iff`, `boundedDenumerant_le_linearDenumerant`, `boundedDenumerant_div_eq_zero_of_gt`, `boundedDenumerant_lcm_eq_zero_of_gt`, `residueSliceCount`, `linearDenumerant_eq_sum_Icc_residueSliceCount_of_dvd`, `linearDenumerant_eq_sum_Icc_residueSliceCount`, `linearDenumerant_eq_sum_Icc_of_modEq`, `unitThenTwoCoeffs`, `boundedDenumerant_unitThenTwoCoeffs`, `linearDenumerant_unitThenTwoCoeffs_of_even`, `linearDenumerant_unitThenTwoCoeffs_of_odd`, `samsonadze_witness_two_three_five`, `unitThenTwoCoeffs_four_witness` |
| `Papers/arxiv_2310_17382/` | Paper umbrella | Re-exports `EquationFormula` and `ResidueReduction` |
