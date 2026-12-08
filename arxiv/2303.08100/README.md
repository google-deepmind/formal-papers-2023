# Formalization of `arXiv:2303.08100v2` — *A short note on number fields defined by exponential Taylor polynomials*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All theorem and corollary statements in `arXiv:2303.08100v2` hold as stated without modification. In Section 2 (proof of Theorem 1.2, lines 344–346), when $p \mid n$ (for instance $n = 4, p = 2$), the smallest index $0 \le i \le n - 2$ satisfying $p \mid (n - i)$ is $i = 0$ rather than an index not divisible by $p$; the reduced upper factor $\overline{A}(x) = 1$ remains separable over $\mathbb{Z}/p\mathbb{Z}$, so the proof conclusion is unaffected. See [Formalization Notes](#formalization-notes) for details, Lean counterexamples (`Papers.arxiv_2303_08100.not_forall_isLeast_dvd_sub_not_dvd_four_two`, `Papers.arxiv_2303_08100.exists_isLeast_dvd_sub_and_dvd_of_dvd`), and the uniform separability theorem (`Papers.arxiv_2303_08100.separable_map_zmod_scaledExpTaylorUpper`).

All theorem and corollary statements in `arXiv:2303.08100v2` (Theorem 1.1, Theorem 1.2, and Corollary 1.3) hold as stated without modification. We record one boundary note in an intermediate step of the proof of Theorem 1.2:

1. **Section 2, proof of Theorem 1.2, `main.tex`, lines 344–346 (`arXiv:2303.08100v2`)**:
   - **Compiled source statement**: Assuming $p$ is a prime dividing $n!$ ($n \ge 1$) and letting $i$ ($0 \le i \le n - 2$) denote the smallest index such that $p \mid (n - i)$, lines 345–346 state: *"Note that $p$ can not divide $i$, because if $p$ divides $i$, then in view of $p|(n-i)$, we have $p|n$, which contradicts the definition of $i$. So keeping in mind that $p\nmid i$, the polynomial $x^i+\bar{n}x^{i-1} + \cdots +\overline{\frac{n!}{(n-i)!}}$ belonging to $\mathbb{Z}/p\mathbb{Z}[x]$ is a separable polynomial."*
   - **Boundary discrepancy**: The unique smallest nonnegative index $0 \le i \le n - 2$ satisfying $p \mid (n - i)$ is $i = n \bmod p$ (`Papers.arxiv_2303_08100.isLeast_dvd_sub_eq_mod`). When $p \nmid n$, one has $1 \le i < p$, so $p \nmid i$ holds (`Papers.arxiv_2303_08100.not_dvd_of_isLeast_dvd_sub_iff`). When $p \mid n$ (for instance $n = 4, p = 2$, which satisfies $n \ge 1$, $p$ prime, and $p \mid n!$), the index $j = 0$ already satisfies $0 \le 0 \le n - 2$ and $p \mid (n - 0)$, so the smallest such index is $i = 0$ itself rather than a positive index contradicted by $j = 0$, and $p \mid 0$ holds in standard arithmetic.
   - **Lean counterexamples (`Papers/arxiv-2303.08100/ModularFactorization.lean`)**:
     - `Papers.arxiv_2303_08100.not_forall_isLeast_dvd_sub_not_dvd_four_two`: concrete degree-$4$, prime-$2$ witness verifying `0 < 4 ∧ Nat.Prime 2 ∧ 2 ∣ (4 : ℕ).factorial` and `¬ ∀ i : ℕ, IsLeast {j : ℕ | j ≤ 4 - 2 ∧ 2 ∣ (4 - j)} i → ¬ 2 ∣ i`.
     - `Papers.arxiv_2303_08100.exists_isLeast_dvd_sub_and_dvd_of_dvd` and `Papers.arxiv_2303_08100.isLeast_dvd_sub_zero_of_dvd`: general witness for every prime $p$ dividing a positive integer $n$, establishing `p ∣ n.factorial` and exhibiting `i = 0` as the least element of `{j : ℕ | j ≤ n - 2 ∧ p ∣ (n - j)}` with `p ∣ i`.
   - **Amended statements (`Papers/arxiv-2303.08100/ModularFactorization.lean`)**:
     - `Papers.arxiv_2303_08100.not_dvd_of_isLeast_dvd_sub_iff`: for any prime $p \mid n!$ and the least index $i \in [0, n - 2]$ satisfying $p \mid (n - i)$, `¬ p ∣ i ↔ ¬ p ∣ n`.
     - `Papers.arxiv_2303_08100.separable_map_zmod_scaledExpTaylorUpper`: in both cases ($p \mid n$, where $i = 0$ and the upper factor reduces to the constant polynomial $1$, and $p \nmid n$, where $1 \le i < p$), the reduced upper factor $Q = \overline{A_{n, n \bmod p}} \in (\mathbb{Z}/p\mathbb{Z})[X]$ satisfies $Q - Q' = X^{n \bmod p}$ (`Papers.arxiv_2303_08100.sub_derivative_map_zmod_scaledExpTaylorUpper`) and $Q(0) \ne 0$ (`Papers.arxiv_2303_08100.coeff_zero_map_zmod_scaledExpTaylorUpper_ne_zero`), and is therefore separable over $\mathbb{Z}/p\mathbb{Z}$ for all $n \in \mathbb{N}$ and all primes $p$. Consequently, Theorem 1.2 and Corollary 1.3 are unaffected.

## Source & Attribution

- **Title**: *A short note on number fields defined by exponential Taylor polynomials*
- **Author(s)**: Anuj Jakhar and Srinivas Kotyada
- **Source**: https://arxiv.org/abs/2303.08100 (`arXiv:2303.08100v2`, March 10, 2023; `main.tex`)
- **Copyright**: Copyright © 2023 Anuj Jakhar and Srinivas Kotyada (retained under the Creative Commons Attribution 4.0 International license).
- **Source Paper License**: CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is provided "as-is" and without warranties of any kind, as set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2303_08100/` and `Papers/arxiv-2303.08100/*.lean`) and companion documentation (`README.md`) are an AI-generated formalization adapted from the source preprint, translating its definitions, theorem statements, and proofs into Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory provides a complete, unconditional formalization of `arXiv:2303.08100v2` in Lean 4 (`v4.36.0`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero megatheorem axioms, and zero conditional or open-conjecture hypotheses. All declarations in `Papers/arxiv-2303.08100/` reside strictly inside `namespace Papers.arxiv_2303_08100`.

All external results cited in the paper are proved from first principles in the dependency stack:
- **Schur–Coleman irreducibility and discriminant of exponential Taylor polynomials** (Schur 1930; Coleman 1987): proved via $p$-adic Newton polygons, Dumas's primitive lattice-multiplicity decomposition, Lucas's congruence, and Sylvester resultants in `PaperLib.NumberTheory.NewtonPolygon.ExponentialTaylor`.
- **Dedekind's index criterion and the discriminant–index formula** (Dedekind 1878; Cohen 1993, Theorem 6.1.4): imported from `TauCeti.NumberTheory.NumberField.Index.DedekindCriterion` and `TauCeti.NumberTheory.NumberField.Index.Discriminant` and bridged to relative additive subgroup indices in `K`.

## Mathematical Overview

Let $n \ge 1$ be an integer, let
$$
f_n(x) = 1 + x + \frac{x^2}{2!} + \cdots + \frac{x^n}{n!} \in \mathbb{Q}[x]
$$
denote the $n$-th exponential Taylor polynomial (`Polynomial.expTaylor ℚ n`), and let $K = \mathbb{Q}(\theta)$ be an algebraic number field (`[Field K] [NumberField K]` with `IntermediateField.adjoin ℚ {θ} = ⊤`) generated by a root $\theta \in K$ of $f_n(x)$. Multiplying $f_n(x)$ by $n!$ gives the monic integer polynomial
$$
F_n(x) = n!\,f_n(x) = \sum_{k=0}^n \frac{n!}{k!} x^k \in \mathbb{Z}[x]
$$
(`Polynomial.scaledExpTaylor ℤ n`), showing that $\theta$ is an algebraic integer with minimal polynomial $F_n(x)$ over $\mathbb{Z}$ and $[K : \mathbb{Q}] = n$. Inside $K$, the ring of algebraic integers $\mathbb{Z}_K$ is `integralClosure ℤ K` (canonically isomorphic to `𝓞 K`), the monogenic order $\mathbb{Z}[\theta]$ is `Algebra.adjoin ℤ ({θ} : Set K)`, and the subgroup index $[\mathbb{Z}_K : \mathbb{Z}[\theta]]$ is modeled directly as the relative additive subgroup index
$$
(\mathrm{Algebra.adjoin}\;\mathbb{Z}\;\{\theta\}).\mathrm{toSubring.toAddSubgroup.relIndex}\;(\mathrm{integralClosure}\;\mathbb{Z}\;K).\mathrm{toSubring.toAddSubgroup}.
$$

### Convention Note on Polynomial Discriminants (Equation 2.2)

Following Coleman (1987, p. 184), Equation (2.2) records the root-difference discriminant $\prod_{i < j} (\alpha_i - \alpha_j)^2 = (-1)^{n(n-1)/2} (n!)^n$ of $f_n$, which coincides with the resultant-based polynomial discriminant `Polynomial.discr` of the monic integer polynomial $F_n(x) = n!\,f_n(x) = \mathrm{minpoly}_{\mathbb{Z}}(\theta)$ to which Equation (2.1) is applied in Section 2. Mathlib's `Polynomial.discr` weights non-monic polynomials of degree $n$ by $a_n^{2n - 2}$, giving `(expTaylor ℚ n).discr = (-1) ^ (n * (n - 1) / 2) * (n.factorial : ℚ) ^ (2 - (n : ℤ))`. All three identities (`Polynomial.discr_scaledExpTaylor`, `Polynomial.discrSqrt_sq_expTaylor_rat`, and `Polynomial.discr_expTaylor_rat`) are proved in `PaperLib.NumberTheory.NewtonPolygon.ExponentialTaylor`.

## Source-to-Lean Correspondence

| Paper Item (`main.tex`) | Module | Lean Declarations |
|:--- |:--- |:--- |
| Sec. 1, Irreducibility of $f_n(x)$ over $\mathbb{Q}$ (line 297) | `PaperLib.NumberTheory.NewtonPolygon.ExponentialTaylor` | `Polynomial.irreducible_expTaylor_rat`, `Polynomial.irreducible_scaledExpTaylor_int`, `PowerSeries.irreducible_trunc_exp_rat` |
| Sec. 1, Theorem 1.1 (Dedekind Criterion, lines 300–314) | `Papers/arxiv-2303.08100/DedekindIndex.lean` | `Papers.arxiv_2303_08100.dedekindQuotient`, `Papers.arxiv_2303_08100.C_mul_dedekindQuotient`, `Papers.arxiv_2303_08100.not_dvd_relIndex_adjoin_iff_dedekind_criterion`, `Papers.arxiv_2303_08100.not_dvd_relIndex_adjoin_iff_dedekind_criterion_of_map_rat`, `Papers.arxiv_2303_08100.not_dvd_relIndex_adjoin_iff_of_C_mul_eq` |
| Sec. 1 & 2, Theorem 1.2 (lines 318–320, 341–348) | `Papers/arxiv-2303.08100/PrimeIndexDivisors.lean` | `Papers.arxiv_2303_08100.not_dvd_relIndex_adjoin_of_aeval_expTaylor_iff`, `Papers.arxiv_2303_08100.dvd_relIndex_adjoin_of_aeval_expTaylor_iff`, `Papers.arxiv_2303_08100.not_dvd_index_adjoin_ringOfIntegers_of_aeval_expTaylor_iff`, `Papers.arxiv_2303_08100.not_dvd_relIndex_adjoin_iff_lt_two_mul` |
| Sec. 1, Corollary 1.3 (lines 325–328) | `Papers/arxiv-2303.08100/PrimeIndexDivisors.lean` | `Papers.arxiv_2303_08100.two_dvd_relIndex_adjoin_of_aeval_expTaylor`, `Papers.arxiv_2303_08100.not_exists_integralBasis_pow_of_aeval_expTaylor`, `Papers.arxiv_2303_08100.span_pow_ne_top_of_aeval_expTaylor`, `Papers.arxiv_2303_08100.adjoin_ne_integralClosure_of_aeval_expTaylor`, `Papers.arxiv_2303_08100.span_pow_ne_integralClosure_of_aeval_expTaylor`, `Papers.arxiv_2303_08100.not_exists_ratBasis_pow_integralBasis_of_aeval_expTaylor` |
| Sec. 2, Equation (2.1) (lines 333–335) | `Papers/arxiv-2303.08100/DedekindIndex.lean` | `Papers.arxiv_2303_08100.discr_minpoly_eq_relIndex_adjoin_sq_mul_discr`, `Papers.arxiv_2303_08100.not_dvd_relIndex_adjoin_of_not_dvd_discr_minpoly` |
| Sec. 2, Equation (2.2) (lines 336–339, 344) | `PaperLib.NumberTheory.NewtonPolygon.ExponentialTaylor`, `Papers/arxiv-2303.08100/RootField.lean` | `Polynomial.discr_scaledExpTaylor`, `Polynomial.natAbs_discr_scaledExpTaylor_int`, `Polynomial.discrSqrt_sq_expTaylor_rat`, `Polynomial.discr_expTaylor_rat`, `Papers.arxiv_2303_08100.relIndex_adjoin_sq_mul_discr_of_aeval_expTaylor`, `Papers.arxiv_2303_08100.not_dvd_relIndex_adjoin_of_not_dvd_factorial` |
| Sec. 2, Modular factorization & separability mod $p$ (lines 344–347) | `Papers/arxiv-2303.08100/ModularFactorization.lean`, `Papers/arxiv-2303.08100/DedekindIndex.lean` | `Papers.arxiv_2303_08100.isLeast_dvd_sub_eq_mod`, `Papers.arxiv_2303_08100.not_dvd_of_isLeast_dvd_sub_iff`, `Papers.arxiv_2303_08100.scaledExpTaylorUpper`, `Papers.arxiv_2303_08100.scaledExpTaylorDedekindM`, `Papers.arxiv_2303_08100.scaledExpTaylor_eq_X_pow_mul_add_C_mul`, `Papers.arxiv_2303_08100.separable_map_zmod_scaledExpTaylorUpper`, `Papers.arxiv_2303_08100.X_dvd_map_zmod_scaledExpTaylorDedekindM_iff`, `Papers.arxiv_2303_08100.not_dvd_relIndex_adjoin_iff_of_minpoly_eq_X_pow_mul_add_C_mul` |
| Canonical number-field realization & non-vacuity witnesses ($n = 3, 4, 6$) | `Papers/arxiv-2303.08100/RootField.lean`, `Papers/arxiv-2303.08100/PrimeIndexDivisors.lean` | `Papers.arxiv_2303_08100.ExpTaylorField`, `Papers.arxiv_2303_08100.ExpTaylorField.root`, `Papers.arxiv_2303_08100.exists_numberField_aeval_expTaylor`, `Papers.arxiv_2303_08100.relIndex_adjoin_eq_one_of_aeval_expTaylor_of_le_three`, `Papers.arxiv_2303_08100.ExpTaylorField.exists_integralBasis_pow_three`, `Papers.arxiv_2303_08100.ExpTaylorField.discr_three_eq`, `Papers.arxiv_2303_08100.ExpTaylorField.prime_dvd_relIndex_root_four_iff`, `Papers.arxiv_2303_08100.ExpTaylorField.prime_dvd_relIndex_root_six_iff`, `Papers.arxiv_2303_08100.dedekind_criterion_witness_quartic`, `Papers.arxiv_2303_08100.exists_nonMonogenic_expTaylor_witness` |

## Module Breakdown

- `Papers/arxiv-2303.08100/DedekindIndex.lean`: Subgroup-index bridge between `AddSubgroup.relIndex` in $K$, `AddSubgroup.index` in `𝓞 K`, and `IntegralPrimitiveElement.index`; explicit quotient polynomial `Papers.arxiv_2303_08100.dedekindQuotient`; Dedekind's criterion (Theorem 1.1); discriminant–index identity (Equation (2.1)); and the monomial-times-separable Dedekind reduction lemma.
- `Papers/arxiv-2303.08100/ModularFactorization.lean`: Least-index characterization $i = n \bmod p$ ($0 \le i \le n - 2$, with $p \nmid i \iff p \nmid n$), decomposition $F_n(X) = X^{n-i} A(X) + p M(X)$, modulo-$p$ derivative identity $\overline{A} - \overline{A}' = X^i$ and separability of $\overline{A}$, and equivalence $X \mid \overline{M}(X) \iff p^2 \mid n!$.
- `Papers/arxiv-2303.08100/RootField.lean`: Integrality, minimal polynomials over $\mathbb{Z}$ and $\mathbb{Q}$, field degree $[K : \mathbb{Q}] = n$, power integral basis characterization of index $1$, and the canonical number-field construction `Papers.arxiv_2303_08100.ExpTaylorField n` for all $n \ge 1$.
- `Papers/arxiv-2303.08100/PrimeIndexDivisors.lean`: Proof of the main prime index-divisor theorem (Theorem 1.2), evenness of $[\mathbb{Z}_K : \mathbb{Z}[\theta]]$ and failure of $\{1, \theta, \dots, \theta^{n-1}\}$ to form an integral basis for $n \ge 4$ (Corollary 1.3), monogenicity and exact field discriminant $(-1)^{n(n-1)/2} (n!)^n$ for $1 \le n \le 3$, and concrete degree-$3$, degree-$4$, and degree-$6$ non-vacuity witnesses.
- `Papers/arxiv_2303_08100/`: Root umbrella re-exporting all four paper modules.
