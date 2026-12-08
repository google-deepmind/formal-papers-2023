# Formalization of "The Membership Problem for Hypergeometric Sequences with Quadratic Parameters" (`arXiv:2303.09204`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This package formalizes all compiled mathematical results of George Kenison, Klara Nosan, Mahsa Shirmohammadi, and James Worrell, *"The Membership Problem for Hypergeometric Sequences with Quadratic Parameters"* (`arXiv:2303.09204`), in Lean 4 (`v4.36.0`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero megatheorem axioms.

## Source & Attribution

- **Title**: *The Membership Problem for Hypergeometric Sequences with Quadratic Parameters*
- **Author(s)**: George Kenison, Klara Nosan, Mahsa Shirmohammadi, James Worrell
- **Copyright**: Copyright © 2023 George Kenison, Klara Nosan, Mahsa Shirmohammadi, James Worrell (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.09204 (`arXiv:2303.09204v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Main Results

All declarations live in `namespace Papers.arxiv_2303_09204` under `Papers/arxiv_2303_09204/`. Decidability statements (`IsDecidableOn`) are formalized via genuine partial-recursive functions (`Partrec`) on `Primcodable` encodings of hypergeometric inputs.

| Source Item (`main.tex`) | Lean Declaration (`Papers.arxiv_2303_09204.*`) | Module | Notes |
| :--- | :--- | :--- | :--- |
| Theorem 1 (`thm:pnt`, `main.tex:263-267`) | `thm_pnt` | `StrongPNT.lean` | Strong PNT `π(x) = x / log x + O(x / log² x)` via Perron contour shift |
| Proposition 2 (`prop:apostol_primes_beta`, `main.tex:280-286`) | `prop_apostol_primes_beta` | `QuadResMertens.lean` | Mertens estimate for quadratic-residue primes (`quadResMertens_effective`) |
| Theorem 3 (Hensel's Lemma, `main.tex:329-337`) | `hensel_lemma` | `HenselMoll.lean` | Hensel lifting of coprime factorizations modulo `p^e` |
| Proposition 4 (`prop:moll`, `main.tex:360-377`) | `prop_moll` | `HenselMoll.lean` | Effective Moll bounds on `v_p(∏_{k=1}^n f(k))` |
| Theorem 5 (`theo:bigprimespolyT`, `main.tex:452-456`) | `theo_bigprimespolyT`, `theo_bigprimespolyT_effective` | `LargePrimeDivisors.lean` | Large prime divisors `p > M n` of `F_n = ∏_{k ∈ I(n)} (k² + β)` |
| Claim 6 (`claim:sizefunnyQ`, `main.tex:480-483`) | `claim_sizefunnyQ_counterexample`, `claim_sizefunnyQ_repaired` | `LargePrimeDivisorsAux.lean` | Repaired linear-error constant `2 A n log n - C n ≤ log |F_n|` (see below) |
| Equation (`eq:BOUND`, `main.tex:515-518`, `1170-1204`) | `eq_BOUND` | `LargePrimeDivisorsAux.lean` | Effective valuation bound `e_p ≤ 2 A n / (p - 1) + ε₂ log n / log p` |
| Claim 7 (`claim-small-prime-F`, `main.tex:490-496`) | `claim_small_prime_F`, `claim_small_prime_F_effective` | `LargePrimeDivisors.lean` | Small-prime sum `∑_{p < n} v_p(F_n) log p ≤ A n log n + ε n` |
| Claim 8 (`claim-average-prime`, `main.tex:551-559`) | `claim_average_prime`, `claim_average_prime_effective` | `LargePrimeDivisors.lean` | Medium-prime sum `∑_{n ≤ p ≤ M n} v_p(F_n) log p ≤ ε n` |
| Lemma 9 (`lem-p-assym`, `main.tex:620-624`) | `lem_p_assym` | `PAsymmetry.lean` | Decidability for `p`-asymmetric recurrences (`pAsymmCert`) |
| Theorem 10 (`theo-split-prime`, `main.tex:663-667`) | `theo_split_prime` | `DistinctSplittingFields.lean` | Bauer's Theorem via `TauCeti` Chebotarev density |
| Theorem 11 (`theo-distinctsplit`, `main.tex:670-674`) | `theo_distinctsplit` | `DistinctSplittingFields.lean` | Decidability for recurrences with distinct splitting fields |
| Example 1 (`exam-rec-1`, `main.tex:689-735`) | `exam_rec_1` | `ExampleOne.lean` | Equal splitting fields `ℚ(√2, i)` with `7`-asymmetry |
| Theorem 12 (`thm:quadratic`, `main.tex:755-763`) | `thm_quadratic` | `QuadraticRoots.lean` | Ring of integers `𝓞 ℚ(√β) = ℤ[θ]` via `TauCeti` quadratic models |
| Theorem 13 (`theo-decide-quad`, `main.tex:767-773`) | `theo_decide_quad` | `QuadraticDecidability.lean` | Decidability for monic quadratic-split recurrences |
| Example 2 (`ex:example2`, `main.tex:1053-1119`) | `ex_example2` | `QuadraticExamples.lean` | Worked example `f = x² - x - 1`, `g = x² + 2x - 4`, `p = 1481`, `n = 61` |

## Module Overview

- `Defs.lean`: hypergeometric inputs, sequence semantics, standard form, `Primcodable` instances, quadratic residues, Hensel primes, `p`-asymmetry, splitting fields, and `IsDecidableOn`.
- `Computability.lean`: primitive recursive integer and polynomial-list arithmetic, exact sequence evaluation, and the refutation-certificate merger `isDecidableOn_of_refutation_certificate`.
- `StandardForm.lean`: quasi-standard form reduction and the `Primrec₂` refutation certificate `nonStdCert`.
- `HenselMoll.lean`: Hensel's Lemma (Theorem 3) and effective Moll valuation bounds (Proposition 4).
- `KroneckerCert.lean` & `QuadResMertens.lean`: primitive recursive non-vanishing certificates for `L(1, χ)` and the effective Mertens estimate for quadratic-residue primes (Proposition 2).
- `ZetaStripBounds.lean` & `StrongPNT.lean`: zero-free region, log-derivative estimates, Perron contour shift, and Strong PNT (Theorem 1).
- `LargePrimeDivisorsAux.lean` & `LargePrimeDivisors.lean`: repaired Claim 6, Equation (`eq:BOUND`), Claims 7–8, and effective Theorem 5 (`bigPrimesBoundNat`).
- `PAsymmetry.lean`, `DistinctSplittingFields.lean`, & `ExampleOne.lean`: Lemma 9 (`pAsymmCert`), Bauer's Theorem (Theorem 10), Theorem 11, and Example 1.
- `QuadraticRoots.lean`, `QuadraticValuation.lean`, `QuadraticDecidability.lean`, & `QuadraticExamples.lean`: Theorem 12, root partitions, balanced telescoping (`balancedRatFunCert`), unbalanced prime-valuation bounds (`unbalancedQuadCert`), Theorem 13, Example 2, and non-vacuity witnesses (`quad_split_nonvacuity`).

## Formalization Notes

1. **Claim 6 (`claim:sizefunnyQ`, `main.tex:480-483` in `arXiv:2303.09204`)**: The literal inequality `log(F_n) ≥ 2 A (n log n - n)` does not hold uniformly for small `b`: when `b < 1`, the omitted `2 A n log b` term in Stirling's approximation is negative and exceeds `-2 A n` for `b < 1/e`. The theorem `Papers.arxiv_2303_09204.claim_sizefunnyQ_counterexample` verifies under all standing hypotheses of Section 3.3 (`main.tex:436-441`) that for `β = 1`, `a = 0`, `b = 1/100`, `c = 1`, `d = 0`, and every `n ≥ 100`, `log |F_n| < 2 A (n log n - n)`. In `Papers.arxiv_2303_09204.claim_sizefunnyQ_repaired`, we establish the sharp repaired bound `2 A n log n - C_low n ≤ log |F_n|` with an explicit computable constant `sizeLowConst β b c d`, which suffices unchanged for Theorem 5 (`Papers.arxiv_2303_09204.theo_bigprimespolyT`).
