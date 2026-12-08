# Parametric "Non-nested" Discriminants for Multiplicities of Univariate Polynomials

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Parametric "Non-nested" Discriminants for Multiplicities of Univariate Polynomials*
- **Author(s)**: Hoon Hong, Jing Yang
- **Copyright**: Copyright © 2022 Hoon Hong, Jing Yang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.00315 (`arXiv:2301.00315v3`); DOI: https://doi.org/10.1007/s11425-023-2143-3; Science China Mathematics 67 (2024) 1911-1932
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all definitions, constructions, lemmas, theorems, remarks, and explicit examples from Hoon Hong and Jing Yang, *Parametric "Non-nested" Discriminants for Multiplicities of Univariate Polynomials* (`arXiv:2301.00315v3`, `SCM-2023-0009.tex`), under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

All project declarations live in `namespace Papers.arxiv_2301_00315` under [`Papers/arxiv_2301_00315/`](Papers/arxiv_2301_00315/) on standard `Mathlib` polynomial, partition, divided-difference, and matrix carriers (bridging conjugate multiplicity vectors to Young-diagram transposition via `PaperLib.Combinatorics.Young.RowLens`).

## Module Map

- [`Papers/arxiv-2301.00315/Partitions.lean`](Papers/arxiv_2301_00315/Partitions.lean) — Multiplicity vectors $\mathcal{M}(n)$ (Definition 2.3), equivalence with `Nat.Partition n`, root multiplicity vectors of univariate polynomials (Definition 2.1, Example 2.2, Example 2.4), conjugate multiplicity vectors $\boldsymbol{\mu}^*$ (Definition 3.4), involution and mutual-count duality (unnumbered lemma of Section 4), and strict lexicographic ordering on partitions (Section 4.3).
- [`Papers/arxiv-2301.00315/DividedDifference.lean`](Papers/arxiv_2301_00315/DividedDifference.lean) — Descending-order Vandermonde determinant $\Delta(\alpha_1,\dots,\alpha_n)$ (Notation 4.1), multivariate divided differences $f[\alpha_1,\dots,\alpha_m]$ and the Stoer–Bulirsch confluent limit formula (Lemma 4.4, Steps 4–8), confluent and derivative-confluent Vandermonde determinants, coefficient matrices, and determinant polynomials $\mathrm{dp}(P)$ (Definition 3.1).
- [`Papers/arxiv-2301.00315/Discriminant.lean`](Papers/arxiv_2301_00315/Discriminant.lean) — Block row counts, multiplicity discriminant polynomials $D(\boldsymbol{\gamma}; F)$ (Definition 3.2, Remark 3.7, Example 3.3), root-evaluation formula for augmented determinant polynomials (`eqs:dp_in_roots`), root-evaluation formula for $D(\boldsymbol{\gamma}; F)$ (Lemma 4.2, `eqs:discr_in_roots`), and divided-difference determinant formula for $D(\boldsymbol{\gamma}; F)$ (Lemma 4.4, `eq:div_diff_det`).
- [`Papers/arxiv-2301.00315/MainTheorem.lean`](Papers/arxiv_2301_00315/MainTheorem.lean) — Root derivative evaluation identities (`eqs:derivatives`), non-vanishing of $D(\boldsymbol{\mu}^*; F)$ via block-triangular reindexing (Lemma 4.5), vanishing of $D(\boldsymbol{\lambda}; F)$ for $\boldsymbol{\lambda} \prec_{\mathrm{lex}} \boldsymbol{\mu}^*$ (Lemma 4.6), lexicographic characterization of $\boldsymbol{\mu}^*$ (Section 4.3), complete multiplicity classification criterion (Theorem 3.5), and explicit degree-5 classification example (Example 3.6).
- [`Papers/arxiv-2301.00315/Comparison.lean`](Papers/arxiv_2301_00315/Comparison.lean) — All seven explicit quintic coefficient matrices of Example 3.3 (`example3_3_explicit_matrices`), and explicit matrix and polynomial expressions for YHZ (Yang–Hou–Zeng 1996), HY21 (Hong–Yang 2021), and HY22 for $n = 5$, $\boldsymbol{\mu} = (2, 2, 1)$ (Section 5.1), bridged to `TauCeti`'s `Polynomial.psc`, `Polynomial.subresultant`, and Mathlib's `Polynomial.resultant`.
- [`Papers/arxiv-2301.00315/HY21Discriminant.lean`](Papers/arxiv_2301_00315/HY21Discriminant.lean) — Generic degree-$n$ polynomial, general HY21 multiplicity discriminant, leading-coefficient divisibility (`Remark 5.2`), identification of $\mathrm{psc}_0(F, F')$ with `multiplicityDiscriminantDet F [n]`, and principal subresultant total-degree bounds (`Lemma 5.1(2)`).
- [`Papers/arxiv-2301.00315/DegreeComparison.lean`](Papers/arxiv_2301_00315/DegreeComparison.lean) — Universal polynomiality and exact degree $2n - 2$ for HY22 (`lemma5_1_hy22_exact_poly`), maximum total degree comparison $\max\deg(\mathrm{HY22}) < \max\deg(\mathrm{HY21}) \le \max\deg(\mathrm{YHZ})$ with strict exponential separation for $n \ge 4$ (`Lemma 5.1`), and exact maximal degree table over $\mathcal{M}(n)$ for $3 \le n \le 9$ (`Table 1` and `Figure 1`).
