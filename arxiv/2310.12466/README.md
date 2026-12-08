# Higher Level Completeness for Permutation Polynomials (`arXiv:2310.12466`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below refer to `main.tex` (`arXiv:2310.12466`).

1. **Theorem B (`main.tex`, Section 1, lines 116–118)**:
   - *Statement discrepancy*: Claims that every finite field of characteristic $p \ge 3$ admits
     nonlinear $(p - 2)$-complete permutation polynomials. Over a prime field $\mathbf{F}_p$
     ($p \ge 3$), however, every $(p - 2)$-complete polynomial $f \in \mathbf{F}_p[x]$ induces an
     affine map $x \mapsto x + f(0)$ (since $(f(x) - f(0))/x \in \mathbf{F}_p$ cannot take any of
     the $p - 1$ values $0, -1, \dots, -(p - 2)$ for $x \ne 0$). Consequently, no reduced polynomial
     of degree $1 < \deg(f) < p$ is $(p - 2)$-complete over $\mathbf{F}_p$, and no
     $(p - 2)$-complete polynomial over $\mathbf{F}_p$ fails to be an affine function.
   - *Lean counterexamples and repair*: Proved in general in
     `FiniteField.eval_eq_add_eval_zero_of_isCompleteToLevel_prime` and
     `FiniteField.natDegree_modByMonic_eq_one_of_isCompleteToLevel_prime`
     (`PaperLib/FieldTheory/Finite/CompletePermutation.lean`), specialized in
     `Papers.arxiv_2310_12466.not_exists_nonLinear_reduced_isCompleteToLevel_prime`,
     `Papers.arxiv_2310_12466.not_exists_nonAffine_isCompleteToLevel_prime`, and concretely over
     $\mathbf{F}_5$ in
     `Papers.arxiv_2310_12466.not_exists_nonLinear_reduced_isCompleteToLevel_zmod_five`.
     The repaired existence theorem for all non-prime finite fields of characteristic $p \ge 3$ is
     `Papers.arxiv_2310_12466.exists_nonLinear_isCompleteToLevel_of_nonPrime`.

2. **Parameter identity (`main.tex`, Section 2, line 132)**:
   - *Statement discrepancy*: Prints `"Note that $m+1 = q^n-1$"`, omitting the factor $(q - 1)$
     from the geometric-sum identity $(m + 1)(q - 1) = q^n - 1$ used later in the proof of
     Lemma 1 (`main.tex`, line 164). Whenever $q > 2$ and $n \ge 2$,
     $m + 1 < (m + 1)(q - 1) = q^n - 1$.
   - *Lean counterexample and repair*: Counterexample over $\mathbb{F}_{25} / \mathbb{F}_5$
     ($m + 1 = 6 \ne 24 = 5^2 - 1$) in
     `Papers.arxiv_2310_12466.mParam_add_one_ne_card_sub_one_example`; exact identity in
     `Papers.arxiv_2310_12466.mParam_add_one_mul_card_sub_one`.

3. **Theorem 2 (`main.tex`, Section 2, lines 247–261)**:
   - *Statement discrepancy*: States that $f_{c*}(x)$ is $(p - 2)$-complete over $\mathbf{F}_{q^n}$
     for every $c \in \mathbf{F}_q \setminus \{1\}$. In the proof, $k x + f_{c*}(x) = (k + 1) f_{c'*}(x)$
     with $c' = c / (k + 1)$ requires $c' \ne 1$ in order to invoke Lemma 2, which fails
     whenever $c = k + 1 \in \{2, \dots, p - 1\} \subseteq \mathbf{F}_p$. Whenever $n = [L : K] \ge 2$
     and $c = a' \in \{2, \dots, p - 1\}$, at $k = a' - 1$ the polynomial $f_{a'*}(x) + (a' - 1)x$
     vanishes on both $0$ and $L \setminus K$, so $f_{a'*}$ is complete only up to level $a' - 2$
     and fails at level $a' - 1$ (for $c = 2$, it is not even $1$-complete).
   - *Lean counterexamples and repair*: Counterexample over $\mathbf{F}_{25} / \mathbf{F}_5$ at
     $c = 2$ in `Papers.arxiv_2310_12466.mulPoly_completeToLevel_counterexample` (plus general
     failure thresholds `mulPoly_not_isCompleteToLevel_of_natCast` and
     `mulPoly_not_isCompletePermutation_two`). Sharp repaired characterization in
     `Papers.arxiv_2310_12466.mulPoly_isCompleteToLevel_iff` and
     `Papers.arxiv_2310_12466.mulPoly_isCompleteToLevel_of_natCast`.

4. **Theorem 3 (`main.tex`, Section 2, lines 269–295)**:
   - *Statement discrepancy*: Assumes only that $b$ lies in some middle subfield and $c$ lies in
     any proper subfield of the ambient finite field, omitting three necessary conditions:
     (i) $b$ must lie outside the prime subfield $\mathbf{F}_p$;
     (ii) $c$ must lie in the *same* middle subfield $E$ relative to which $f_{c+}$ or $f_{c*}$ is
     defined; and
     (iii) for $b f_{c*}(x)$, one additionally needs $b(c - 1) \notin \mathbf{F}_p$ (in particular
     $c \ne 1$, and $c = 1 + k / b$ fails at level $k$).
   - *Lean counterexamples and repair*: Three concrete counterexamples over
     $\mathbf{F}_{81} = \mathrm{GF}(3, 4)$ with quadratic middle subfield $E \cong \mathbf{F}_9$ in
     `Papers.arxiv_2310_12466.maxcpp_counterexample_base_in_prime`,
     `Papers.arxiv_2310_12466.maxcpp_counterexample_mismatched_subfields`, and
     `Papers.arxiv_2310_12466.maxcpp_counterexample_mul_bad_c`. Sharp amended theorems in
     `Papers.arxiv_2310_12466.C_mul_addPoly_isMaximallyComplete` and
     `Papers.arxiv_2310_12466.C_mul_mulPoly_isMaximallyComplete_iff` (and corollary
     `Papers.arxiv_2310_12466.C_mul_mulPoly_isMaximallyComplete_of_mem_range`).

5. **Proof of Theorem 4, part (ii) (`main.tex`, Section 2, lines 328–334)**:
   - *Statement discrepancy*: Writes the compositional inverse of $f_{c*}(x)$ on
     $x \in \mathbf{F}_{q^n} \setminus \mathbf{F}_q$ as $c x / (c - 1)$. Here $d = c / (c - 1)$ is
     the inverse parameter of $c$ in the circle group so that $f_{c*}^{-1} = f_{d*}$; evaluating
     $f_{d*}(x)$ outside $\mathbf{F}_q$ multiplies $x$ by $1 - d = 1 / (1 - c)$, giving
     $f_{c*}^{-1}(x) = x / (1 - c)$ rather than $c x / (c - 1)$.
   - *Lean counterexample and repair*: Counterexample over $\mathbf{F}_{25} / \mathbf{F}_5$ at
     $c = 2$ in `Papers.arxiv_2310_12466.groupstructure_inv_counterexample`; corrected inverse
     formula and group-inverse identity in `Papers.arxiv_2310_12466.eval_mulPoly_toEquiv_symm`
     and `Papers.arxiv_2310_12466.mulPoly_toEquiv_inv`.

6. **Concrete Examples (`main.tex`, Section 2, lines 347–355)**:
   - *Statement discrepancy*: Claims that $f_{4*}(x) \in \mathbf{F}_{25}[x]$ is $3$-complete and
     $f_{6*}(x) \in \mathbf{F}_{49}[x]$ is $5$-complete. As instances of item 3 above, $f_{4*}$
     over $\mathbf{F}_{25}$ ($p = 5$, $a' = 4$) is $2$-complete and not $3$-complete, and $f_{6*}$
     over $\mathbf{F}_{49}$ ($p = 7$, $a' = 6$) is $4$-complete and not $5$-complete.
   - *Lean counterexamples and repair*: Exact polynomial expansions and sharp completeness levels in
     `Papers.arxiv_2310_12466.example_mulPoly_f25_level2_not_3` and
     `Papers.arxiv_2310_12466.example_mulPoly_f49_level4_not_5`.

## Source & Attribution

- **Title**: *Higher Level Completeness for Permutation Polynomials*
- **Author(s)**: S. Rajagopal, P. Vanchinathan
- **Copyright**: Copyright © 2023 S. Rajagopal, P. Vanchinathan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.12466 (`arXiv:2310.12466v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all definitions, lemmas, theorems, examples, and group-structure
isomorphisms in `main.tex` (`arXiv:2310.12466`), verified entirely
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and no unproven
axioms or conditional conjecture hypotheses.

Six statement discrepancies in the source preprint—covering prime-field rigidity in Theorem B,
the omitted $(q - 1)$ factor in the parameter note $m + 1 = q^n - 1$ (`main.tex:132`),
prime-subfield parameter exceptions in Theorem 2 and the $\mathbb{F}_{25}$ and
$\mathbb{F}_{49}$ multiplicative examples, missing subfield/parameter hypotheses in Theorem 3,
and the compositional inverse formula in the proof of Theorem 4(ii)—are documented with explicit
Lean counterexamples and sharp repaired theorems in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2310_12466/`](Papers/arxiv_2310_12466/): Root umbrella re-exporting all
  paper modules.
- [`Defs.lean`](Papers/arxiv_2310_12466/Defs.lean): Extension parameter `mParam`, additive and multiplicative polynomial
  families `addPoly` and `mulPoly`, piecewise evaluation formulas, degrees and non-affinity,
  permutation proofs, cycle orders and fixed-point counts, and middle subfields
  `IsMiddleSubfield`.
- [`Completeness.lean`](Papers/arxiv_2310_12466/Completeness.lean): Affine completeness thresholds, $(p - 2)$-completeness
  of `addPoly`, sharp repaired $(p - 2)$-completeness characterization of `mulPoly`, repaired maximal
  completeness constructions over middle subfields, composite-degree existence (Theorem A), repaired
  non-prime existence and prime-field rigidity (Theorem B), counterexamples, and concrete
  $\mathbb{F}_{25}$ and $\mathbb{F}_{49}$ polynomial expansions and completeness levels.
- [`GroupStructure.lean`](Papers/arxiv_2310_12466/GroupStructure.lean): Circle group `CircleUnit K` on $K \setminus \{1\}$
  isomorphic to $K^\times$, abelian permutation subgroups `addPermSubgroup K L` and
  `mulPermSubgroup K L` isomorphic to $(K, +)$ and $K^\times$, corrected inverse formula for
  `mulPoly` with counterexample, and the evaluation linking identity.
- Shared finite-field theory used by this formalization lives in
  [`PaperLib/FieldTheory/Finite/CompletePermutation.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/FieldTheory/Finite/CompletePermutation.lean)
  (`Polynomial.IsCompletePermutation`, `Polynomial.IsCompleteToLevel`,
  `Polynomial.IsMaximallyComplete`, characteristic-2 collapse, affine completeness thresholds, and
  prime-field rigidity) and
  [`PaperLib/FieldTheory/Finite/SubfieldLattice.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/FieldTheory/Finite/SubfieldLattice.lean)
  (`IntermediateField.intermediateFieldEquivDivisors`, `IntermediateField.frobeniusPow`).

## Section Correspondence

| Source Section / Label | Key Lean Declarations (`Papers.arxiv_2310_12466`) |
|:--- |:--- |
| Section 1, Defs 1–2 & basic properties | `Polynomial.IsCompletePermutation`, `Polynomial.IsCompleteToLevel`, `Polynomial.IsMaximallyComplete`, `FiniteField.isCompleteToLevel_iff_isCompletePermutation_of_char_two`, `Polynomial.IsCompleteToLevel.mono` |
| Section 1, affine example | `linearPoly_isMaximallyComplete_of_notMem_range`, `linearPoly_isCompleteToLevel_iff_of_natCast`, `example_neg_X_add_C_not_isCompletePermutation` |
| Section 1, Theorem A | `exists_nonLinear_isMaximallyComplete_of_composite`, `exists_nonLinear_isMaximallyComplete_galoisField` |
| Section 1, Theorem B (repaired + rigidity) | `exists_nonLinear_isCompleteToLevel_of_nonPrime`, `not_exists_nonLinear_reduced_isCompleteToLevel_prime`, `not_exists_nonAffine_isCompleteToLevel_prime` |
| Section 2, parameter $m$ & Lemma 1 | `mParam`, `addPoly`, `eval_addPoly_mem`, `eval_addPoly_notMem`, `addPoly_isPermutation`, `orderOf_addPoly_toEquiv`, `natCard_fixedPoints_addPoly` |
| Section 2, Lemma 2 | `mulPoly`, `eval_mulPoly_mem`, `eval_mulPoly_notMem`, `mulPoly_isPermutation`, `orderOf_mulPoly_toEquiv`, `natCard_fixedPoints_mulPoly` |
| Section 2, Theorem 1 | `addPoly_isCompleteToLevel`, `addPoly_not_isMaximallyComplete`, `addPoly_nonLinear_isCompleteToLevel` |
| Section 2, Theorem 2 (repaired) | `mulPoly_isCompleteToLevel_iff`, `mulPoly_isCompleteToLevel_of_natCast`, `mulPoly_not_isCompleteToLevel_of_natCast`, `mulPoly_completeToLevel_counterexample` |
| Section 2, middle subfields & Theorem 3 (repaired) | `IsMiddleSubfield`, `exists_isMiddleSubfield_iff_composite`, `C_mul_addPoly_isMaximallyComplete`, `C_mul_mulPoly_isMaximallyComplete_iff`, `maxcpp_counterexample_*` |
| Section 2, Theorem 4 & Lemma 3 | `CircleUnit`, `circleUnitMulEquiv`, `multiplicativeEquivAddPermSubgroup`, `unitsEquivMulPermSubgroup`, `eval_mulPoly_toEquiv_symm`, `groupstructure_inv_counterexample`, `X_mul_addPoly_sub_X_add_one` |
| Section 2, Examples | `example_addPoly_f25_eq`, `example_addPoly_f25_complete`, `example_mulPoly_f25_eq`, `example_mulPoly_f25_level2_not_3`, `example_addPoly_f49_eq`, `example_addPoly_f49_complete`, `example_mulPoly_f49_eq`, `example_mulPoly_f49_level4_not_5` |
