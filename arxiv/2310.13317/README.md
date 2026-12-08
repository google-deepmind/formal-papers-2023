# Finite Sequences of Integers Expressible as Sums of Two Squares

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ajai Choudhry and Bibekananda Maji, *Finite sequences of integers expressible as sums of two squares* (`arXiv:2310.13317`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Finite sequences of integers expressible as sums of two squares*
- **Author(s)**: Ajai Choudhry, Bibekananda Maji
- **Copyright**: Copyright © 2023 Ajai Choudhry, Bibekananda Maji (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.13317 (`arXiv:2310.13317v2`, version v2, updated 2024-04-09); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all definitions, algebraic parameterizations, main theorems (Theorems 1–5), parametric specializations, and numerical examples from `arXiv:2310.13317`:

- **Section 1 (Introduction)**: Predicates `IsSumTwoSq` and `IsSumTwoNonzeroSq` for integers expressible as sums of squares of two (nonzero) integers, together with the modulo `4` obstruction showing that no integer congruent to `3` modulo `4` is a sum of two squares (`not_isSumTwoSq_of_mod_four_eq_three`) and that `n + 3` cannot be a sum of two squares whenever `n, n + 1, n + 2` are (`not_isSumTwoSq_add_three_of_consec`).
- **Section 2 (Theorem 1)**: Explicit constructive proof (`thm1_arbitrary_diffs`) that for any two integers `h` and `k` (positive, negative, or zero), there exist infinitely many integers `n` such that `n`, `n + h`, and `n + k` are all sums of squares of two nonzero integers, via the two determinantal ansätze of determinant `1` and `2`, parity/modulo-`4` divisibility across Cases (i), (ii), and (iii), and squared-factor extraction.
- **Section 3.1 (Theorem 2)**: Three-parameter family `(consecTripleX, consecTripleY, consecTripleN)` producing infinitely many triples of consecutive integers `n - 1, n, n + 1` expressible as sums of two squares (`thm2_three_consecutive`), together with the two specializations `p = 17m + 5` (`three_consecutive_nonzero_family1`) and `r = (r₁^2 + r₂^2)m` (`three_consecutive_nonzero_family2`, including `r = 5m`) in which all three consecutive integers are sums of two nonzero squares.
- **Section 3.2 (Theorem 3)**: Two-parameter polynomial family `(fourTermX, fourTermU, fourTermV, fourTermN)` solving `x^2 + 2 = u^2 + v^2` so that `n, n + 1, n + 2, n + 4` are all sums of two squares (`thm3_four_term`), and sums of two nonzero squares whenever `m` and `r` are multiples of `5` not both zero (`thm3_four_term_nonzero`) or multiples of any sum of two distinct nonzero squares `c = a^2 + b^2` with `x ≠ 0` (`thm3_four_term_nonzero_general`).
- **Section 3.3 (Theorem 4)**: Infinitely many integers `n` such that `n, n + 1, n + 2, n + 4, n + 5` are all sums of two nonzero squares (`thm4_five_term_1245`), constructed via powers `(1 + √2)^(2r - 1)` in `ℤ√2` solving the negative Pell equation `β^2 - 2α^2 = -1` with `α^2 ≡ 1 (mod 5)`, together with verification of all explicit numerical examples (`section3_3_numerical_examples`).
- **Section 3.4 (Theorem 5)**: Infinitely many integers `n` such that all five terms `n + 4j` (`j = 0, …, 4`) of the arithmetic progression with common difference `4` are sums of two nonzero squares (`thm5_five_term_ap4`), constructed via `(3 + 3√3)(2 + √3)^r` in `ℤ√3` solving the generalized Pell equation `β^2 - 3α^2 = -18` with `α^2 ≡ 7 (mod 37)`, together with verification of all three explicit numerical examples (`section3_4_numerical_examples`).

## Formalization Notes

A few implicit non-degeneracy side-conditions are made explicit in the Lean statements so that every summand in the resulting two-square representations is genuinely nonzero:

- **Theorem 3 (`thm3_four_term_nonzero`)**: The second part of Theorem 3 states that if `m` and `r` are both multiples of `5`, then `n, n + 1, n + 2, n + 4` are all sums of squares of two nonzero integers. At the degenerate parameter pair `(m, r) = (0, 0)`, however, `fourTermX 0 0 = 0` and `fourTermN 0 0 = 0`, which is not expressible as a sum of two nonzero squares. The Lean theorem `thm3_four_term_nonzero` supplies the hypothesis `m ≠ 0 ∨ r ≠ 0` (from which `fourTermX_ne_zero_of_five_dvd` establishes `fourTermX m r ≠ 0`).
- **Second specialization after Theorem 2 (`three_consecutive_nonzero_family2`)**: In Section 3.1, taking `p = q = 0` and `r = (r₁^2 + r₂^2) * m` for nonzero integers `r₁, r₂, m` rewrites `n - 1` via `(r₁^2 + r₂^2)^2 = (r₁^2 - r₂^2)^2 + (2 * r₁ * r₂)^2`. Ensuring that the first summand `r₁^2 - r₂^2` is nonzero requires `r₁^2 ≠ r₂^2`, which `three_consecutive_nonzero_family2` includes as an explicit hypothesis.
- **General divisor remark after Theorem 3 (`thm3_four_term_nonzero_general`)**: The remark following Theorem 3 observes that `m` and `r` may be taken as multiples of any integer `c = a^2 + b^2` expressible as a sum of two squares. To guarantee that both squares in `n = ((a^2 - b^2) * z)^2 + (2 * a * b * z)^2` as well as `n + 1 = x^2 + 1^2` and `n + 4 = x^2 + 2^2` are nonzero, `thm3_four_term_nonzero_general` supplies the explicit non-degeneracy hypotheses `a ≠ 0`, `b ≠ 0`, `a ^ 2 ≠ b ^ 2`, and `fourTermX m r ≠ 0`.

## Module Map

| Source Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Root export | `Papers/arxiv_2310_13317/` | Re-exports all modules in `Papers.arxiv_2310_13317` |
| Sections 1 & 2 | `Papers/arxiv_2310_13317/Defs.lean` | `IsSumTwoSq`, `IsSumTwoNonzeroSq`, `not_isSumTwoSq_of_mod_four_eq_three`, `xNum`, `yNum`, `linear_system_identities`, `det_ansatz1`, `det_ansatz2` |
| Section 2 (Theorem 1) | `Papers/arxiv_2310_13317/ArbitraryDiffs.lean` | `thm1_arbitrary_diffs` |
| Sections 3.1 & 3.2 (Theorems 2 & 3) | `Papers/arxiv_2310_13317/ConsecutiveAndFourTerm.lean` | `consecTripleN`, `thm2_three_consecutive`, `three_consecutive_nonzero_family1`, `three_consecutive_nonzero_family2`, `fourTermN`, `thm3_four_term`, `thm3_four_term_nonzero`, `thm3_four_term_nonzero_general` |
| Sections 3.3 & 3.4 (Theorems 4 & 5) | `Papers/arxiv_2310_13317/FiveTermSequences.lean` | `negPellSol`, `thm4_five_term_1245`, `section3_3_numerical_examples`, `genPellSol`, `thm5_five_term_ap4`, `section3_4_numerical_examples` |
