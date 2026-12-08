# Value sets of non-permutation polynomials over the residue class rings of integers (`arxiv-2310.20226`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system, `0` `sorry`, standard Lean axioms `[propext, Classical.choice, Quot.sound]`) formalization of:

> Shikui Shang, *Value sets of non-permutation polynomials over the residue class rings of integers*, `arXiv:2310.20226v1` (2023 preprint; published in *The Ramanujan Journal* (2025), DOI `10.1007/s11139-025-01066-x`).

## Formalization Notes

Every formalizable definition, lemma, theorem, corollary, and remark in the compiled source holds as stated under the paper's standing assumptions ($p$ prime in Sections 1–3, $m \ge 1$ for $N(f, m)$, and $m \ge 2$ with nonempty prime factorization for $M(m)$ in Sections 1 and 4). Routine prose typos inside intermediate proof lines of `main.tex` (writing $f(b + l p^{r-s})$ for $f(a + l p^{r-s})$ at line 150, omitting the factor $p^{r-s}$ in $f'(a)l \equiv 0 \pmod{p^{r+1}}$ at line 163, writing the inclusive bound $0 \le l \le p^{r-2}$ instead of $0 \le l < p^{r-2}$ in $S_r(a_0)$ at line 206, and writing `-p` for `+p` in the proof of Lemma 3.4 at lines 250 and 254) do not affect any theorem statement or validity. Note also that the LaTeX source labels Theorem 4.1 as `thm:4.2`, which compiles as Theorem 4.1 in Section 4.

## Source & Attribution

- **Title**: *Value sets of non-permutation polynomials over the residue class rings of integers*
- **Author**: Shikui Shang
- **Copyright**: Copyright © 2023 Shikui Shang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.20226 (`arXiv:2310.20226v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from Shikui Shang's source paper (`arXiv:2310.20226v1`). No endorsement by or affiliation with Shikui Shang or any copyright holder is implied.

## Scope

Every formalizable definition, lemma, theorem, corollary, and remark across Sections 1–4 of `main.tex` is formalized unconditionally under standard Lean axioms:
- Value sets `Polynomial.valueSet` over arbitrary semirings, modular value sets `Polynomial.valueSetMod` and sizes `Polynomial.valueSetCard` ($N(f, m)$), and the maximal non-permutation value-set size `ZMod.maxNonPermValueSetCard` ($M(m)$).
- Congruence preservation, Hasse-derivative Taylor expansion over $\mathbb{Z}$, the prime-power permutation criterion (Theorem 2.1, Corollary 2.1), Rivest's $p = 2$ linear criterion, generalized Hensel congruence lifting via `emultiplicity` (Lemma 2.1), and the base-condition counterexample $X^2 + p(p - 1)X$.
- Prime-power non-permutation upper bounds (Lemma 3.1, Lemma 3.2), lifting of the extremal size from $p^3$ (Lemma 3.3), the extremal family $X^{2p-1} + pX$ (Lemma 3.4), and the exact formula for $M(p^r)$ (Theorem 1.1).
- Chinese Remainder Theorem bijections and multiplicativity (Lemma 4.1), simultaneous coefficient lifting (Lemma 4.2), the prime-factor bound `Nat.primeFactorValueBound` ($m(p)$), the composite classification $M(m)$ including the exceptional family $m = 2^r \cdot 3$ ($r \ge 2$) (Theorem 4.1), and explicit evaluations on `ZMod 4`, `ZMod 6`, `ZMod 8`, `ZMod 9`, `ZMod 12`, `ZMod 15`, and `ZMod 24`.

All declarations live inside `namespace Papers.arxiv_2310_20226` (organized under `Polynomial`, `ZMod`, and `Nat` subnamespaces) and build directly on `Polynomial.IsPermutation`, `ZMod.prodEquivPi`, `ZMod.equivPi`, `Polynomial.taylor`, `Polynomial.hasseDeriv`, and `emultiplicity`.

## Module Architecture

| Module | Lines | Scope |
|:--- | ---: |:--- |
| `Papers/arxiv_2310_20226/Defs.lean` | 293 | Value sets `valueSet`, `valueSetMod`, `valueSetCard` ($N(f, m)$), `maxNonPermValueSetCard` ($M(m)$), polynomial realization over `ZMod p`, and $M(p) = p - 1$ |
| `Papers/arxiv_2310_20226/HenselLifting.lean` | 583 | Congruence and Taylor expansion, Theorem 2.1, Corollary 2.1, Rivest's $p = 2$ criterion, Lemma 2.1 (`emultiplicity` lifting), and Remark 1 counterexample |
| `Papers/arxiv_2310_20226/PrimePowerBounds.lean` | 799 | Critical lift partition `ZMod.criticalLiftFinset`, Lemmas 3.1–3.4, and Theorem 1.1 ($M(p^r)$) |
| `Papers/arxiv_2310_20226/ValueSetCRT.lean` | 398 | CRT value-set bijections (`valueSetModCoprimeEquivPi`, `valueSetModEquivPi`), Lemma 4.1, permutation CRT criterion, and Lemma 4.2 |
| `Papers/arxiv_2310_20226/CompositeBounds.lean` | 692 | Prime-factor bound $m(p)$ (`Nat.primeFactorValueBound`), reduction of $M(m)$ to $\max_{p \mid m} m(p)$, Theorem 4.1 (`maxNonPermValueSetCard_composite`, rational and product forms), and concrete witnesses |
| `Papers/arxiv_2310_20226/` | — | Pure re-export umbrella module |

## Section-to-Module Mapping

| Source Location (`main.tex`) | Statement | Lean Declarations | Module |
|:--- |:--- |:--- |:--- |
| Sec. 1 (`lines 53–56`) | Value set $V(f)$ | `Polynomial.valueSet`, `Polynomial.valueSet_eq_univ_iff_surjective`, `Polynomial.isPermutation_iff_valueSet_eq_univ` | `Defs.lean` |
| Sec. 1 (`lines 68–76`) | $V(f \bmod m)$, $N(f, m)$, $M(m)$ | `Polynomial.valueSetMod`, `Polynomial.valueSetCard`, `Polynomial.isPermutation_map_zmod_iff_valueSetCard_eq`, `ZMod.maxNonPermValueSetCard`, `ZMod.maxNonPermValueSetCard_mem`, `ZMod.maxNonPermValueSetCard_lt` | `Defs.lean` |
| Sec. 1 & 3 (`lines 79–81, 278–287`) | Theorem 1.1 | `ZMod.exists_poly_map_eval_eq`, `ZMod.maxNonPermValueSetCard_prime`, `ZMod.maxNonPermValueSetCard_prime_pow` | `Defs.lean`, `PrimePowerBounds.lean` |
| Sec. 2 (`lines 90–102`) | Congruence & Taylor | `Polynomial.eval_modEq_of_modEq`, `Polynomial.eval_add_eq_sum_hasseDeriv`, `Polynomial.factorial_mul_eval_hasseDeriv`, `Polynomial.eval_add_sub_eval_sub_deriv_dvd_sq` | `HenselLifting.lean` |
| Sec. 2 (`lines 105–110`) | Theorem 2.1 | `Polynomial.isPermutation_zmod_prime_pow_iff`, `Polynomial.isPermutation_zmod_prime_pow_iff_zmod` | `HenselLifting.lean` |
| Sec. 2 (`line 112`) | Corollary 2.1 | `Polynomial.isPermutation_zmod_prime_pow_iff_sq` | `HenselLifting.lean` |
| Sec. 2 (`lines 116–122`) | Remark (Rivest's $p = 2$ criterion) | `Polynomial.isPermutation_zmod_two_pow_iff` | `HenselLifting.lean` |
| Sec. 2 (`lines 130–140`) | Lemma 2.1 | `Polynomial.eval_modEq_of_modEq_of_le`, `Polynomial.eval_modEq_of_modEq_of_emultiplicity_eq`, `Polynomial.modEq_iff_eval_modEq_of_base`, `Polynomial.modEq_iff_eval_modEq_of_base_of_emultiplicity_eq`, `Polynomial.modEq_iff_eval_modEq_of_emultiplicity_eq_zero` | `HenselLifting.lean` |
| Sec. 2 (`lines 171–172`) | Remark (1) | `Polynomial.exists_counterexample_hensel_base` | `HenselLifting.lean` |
| Sec. 3 (`lines 183–194`) | Lemma 3.1 | `Polynomial.valueSetCard_prime_pow_le_of_not_isPermutation` | `PrimePowerBounds.lean` |
| Sec. 3 (`lines 196–214`) | Lemma 3.2 | `ZMod.criticalLiftFinset`, `ZMod.card_criticalLiftFinset`, `Polynomial.valueSetCard_prime_pow_le_of_deriv_dvd` | `PrimePowerBounds.lean` |
| Sec. 3 (`lines 219–244`) | Lemma 3.3 | `Polynomial.valueSetCard_prime_pow_eq_of_cube` | `PrimePowerBounds.lean` |
| Sec. 3 (`lines 246–272`) | Lemma 3.4 | `Polynomial.valueSetCard_X_pow_add_prime_mul_X` | `PrimePowerBounds.lean` |
| Sec. 4 (`lines 300–318`) | Lemma 4.1 | `Polynomial.valueSetModCoprimeEquivPi`, `Polynomial.valueSetModEquivPi`, `Polynomial.valueSetCard_prod_of_coprime`, `Polynomial.valueSetCard_eq_prod_primeFactors`, `Polynomial.isPermutation_zmod_prod_iff_of_coprime`, `Polynomial.isPermutation_zmod_iff_forall_primeFactors` | `ValueSetCRT.lean` |
| Sec. 4 (`lines 323–327`) | Lemma 4.2 | `Polynomial.exists_int_poly_map_zmod_eq_of_coprime`, `Polynomial.exists_valueSetModCoprimeEquivPi`, `Polynomial.exists_valueSetCard_eq_prod_of_coprime`, `Polynomial.exists_int_poly_map_zmod_eq_primeFactors`, `Polynomial.exists_valueSetModEquivPi_primeFactors`, `Polynomial.exists_valueSetCard_eq_prod_primeFactors` | `ValueSetCRT.lean` |
| Sec. 4 (`lines 333–348`) | $m(p)$ & Theorem 4.1 | `Nat.primeFactorValueBound`, `Nat.primeFactorValueBound_cast_rat`, `Nat.primeFactorValueBound_lt_of_lt`, `ZMod.maxNonPermValueSetCard_eq_sup_primeFactors`, `ZMod.maxNonPermValueSetCard_two_pow_mul_three`, `ZMod.maxNonPermValueSetCard_eq_primeFactorValueBound_max'`, `ZMod.maxNonPermValueSetCard_composite`, `ZMod.maxNonPermValueSetCard_composite_rat`, `ZMod.maxNonPermValueSetCard_prod_prime_pow`, concrete `ZMod` witnesses (`4, 6, 8, 9, 12, 15, 24`) | `CompositeBounds.lean` |
