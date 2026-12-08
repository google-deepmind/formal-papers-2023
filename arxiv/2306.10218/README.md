# Bounds for Orders of Zeros of a Class of Eisenstein Series and Their Applications on Dual Pairs of Eta Quotients (`arXiv:2306.10218`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Amir Akbary and Zafer Selcuk Aygin, *Bounds for orders of zeros of a class of Eisenstein series and their applications on dual pairs of eta quotients*, proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero extra axioms.

All declarations are isolated inside `namespace Papers.arxiv_2306_10218` and stated directly on canonical `Mathlib` and `TauCeti` modular-form carriers (`ModularForm ((CongruenceSubgroup.Gamma0 N).map (Matrix.SpecialLinearGroup.mapGL ℝ)) k`, `TauCeti.ModularForm.CuspTranslationOrbit`, `TauCeti.ModularForm.orderAtCuspTranslationOrbit`, `ModularForm.eta`, `ModularForm.E`, `EisensteinSeries.E2`, and `Derivative.normalizedDerivOfComplex`).

## Scope and Verified Formalization Notes

Every compiled definition, lemma, proposition, theorem, and corollary in `main.tex` (Sections 1–4) is formalized faithfully, including complete self-contained proofs of the external results invoked in the text (Ligozat's cusp-order formula, the prime-power valence sum for eta quotients, the Ramanujan and Williams weight-2 Eisenstein product identities, and all 16 explicit Eisenstein–eta identities). Four discrepancies in the source statements were identified and resolved with compiling counterexamples documented in [Formalization Notes](#formalization-notes):

1. **Theorem 1.1 ($m = 0$)**: For $N = 1$, $\mathcal{O}_k(1) = \emptyset$, so $0 \in \mathcal{P}_k(1)$ literally (and $\mathcal{P}_2(1) = \{0\}$); the formalization states `theorem_1_1` with the explicit hypothesis `f ≠ 0` (and `theorem_1_1_pos` without it for $m \ge 1$).
2. **Corollary 1.4(1)** (`main.tex`, line 345): The first generator is printed as $\eta^8(z)/\eta^4(z) = \eta^4(z)$ instead of $\eta^8(z)/\eta^4(2z)$; we prove `eta_pow_four_not_mem_eisensteinSpace` and classify using the repaired generator $\eta^8(z)/\eta^4(2z)$.
3. **Corollary 1.5** (`main.tex`, lines 383–409): Trivial extensions $f^\ell(tz)$ require $\ell \in \mathbb{Z} \setminus \{0\}$ (not merely $\ell \in \mathbb{N}$), and unrestricted integer exponents $r_t \in \mathbb{Z}$ also admit fractional-$q$-order roots of five of the printed generators; we prove both the unrestricted classification (`corollary_1_5_repaired`) and the primitive integer-$q$-order classification (`corollary_1_5_paper_list_of_primitive_intOrder`), together with counterexamples for both points.
4. **Theorem 1.6** (`main.tex`, lines 422, 435, 929, 937): The expansion of $D^2(f)/f$ omits $+\frac{1}{6} r_1 r_4$ from the coefficient of $E_4(z)$; restoring it yields three additional primitive level-4 solutions ($\eta^4(z)\eta^4(4z)/\eta^{10}(2z)$, $\eta^2(z)/\eta^4(2z)$, and $\eta^2(2z)/(\eta^2(z)\eta^2(4z))$), of which $\eta^4(z)\eta^4(4z)/\eta^{10}(2z)$ even satisfies $24 \mid \sum t r_t$ with $D^2(f) = -4\,\eta^{12}(z)\eta^{12}(4z)/\eta^{18}(2z)$. We prove the complete repaired classification (`theorem_1_6_exact`, `theorem_1_6_repaired`, `theorem_1_6_repaired_intOrder`) and compiling disproofs showing none of the three is a trivial extension of $\eta^2(2z)/\eta^4(z)$.

## Theorem Correspondence

| Paper Result (`main.tex`) | Lean Declaration (`Papers.arxiv_2306_10218`) | Module | Status |
|:--- |:--- |:--- |:--- |
| Eq. (1.1), spaces $\mathcal{E}_k, \mathcal{O}_k, \mathcal{P}_k$, $\#R(p^m)$ | `eisensteinSeries`, `eisensteinSpace`, `oldSpace`, `primitiveSpace`, `card_cuspTranslationOrbit_Gamma0_prime_pow` | `Defs.lean` | Faithful |
| Eq. (1.2), operator $D$, $D(f)/f$ | `etaQuotient`, `etaWeight`, `etaQOrder24`, `ramanujanDeriv`, `ramanujanDeriv_etaQuotient_div` | `EtaBasics.lean` | Faithful |
| Lemma 2.1, Eqs. (2.11) and (3.2) | `eisensteinSeries_scale_slash_hasSum`, `eisensteinSpace_cusp_expansion`, `eisensteinSpace_cusp_qExpansion_coeff`, `cuspExpMult_prime_pow` | `CuspExpansion.lean` | Faithful |
| Valence sum (Choi–Kim–Lim, Lemma 2.1) & Ligozat cusp order | `sum_orderAtCuspTranslationOrbit_of_ne_zero_prime_pow`, `etaQuotient_weight_eq`, `etaQuotient_orderAtCuspTranslationOrbit`, `etaQuotient_orderAtCuspTranslationOrbit_prime_pow` | `EtaCuspOrder.lean` | Faithful |
| Lemma 3.1 | `lemma_3_1` | `VanishingBound.lean` | Faithful |
| Remark 1.2(1) | `orderAtCuspTranslationOrbit_le_one_of_mem_primitiveSpace` | `VanishingBound.lean` | Faithful |
| Theorem 1.1 | `theorem_1_1`, `theorem_1_1_pos` (plus `zero_mem_primitiveSpace_one`) | `VanishingBound.lean` | Repaired ([Formalization Notes](#formalization-notes) §1) |
| Theorem 1.3 | `theorem_1_3`, `theorem_1_3_etaQuotient` | `EtaCandidateElim.lean` | Faithful |
| 16 explicit Eisenstein–eta identities | `etaW4_1MF`–`etaW4_4MF`, `etaW2_1MF`–`etaW2_7MF`, `etaW2_9MF`–`etaW2_12MF`, `etaNineMF` | `EtaIdentitiesPwr2.lean`, `EtaIdentityNine.lean` | Faithful |
| Corollary 1.4 | `corollary_1_4_part1_forward`, `corollary_1_4_part1_backward`, `corollary_1_4_part2_forward`, `corollary_1_4_part2_backward`, `corollary_1_4_part3` | `EtaClassification.lean` | Repaired ([Formalization Notes](#formalization-notes) §2) |
| Corollary 1.5 | `corollary_1_5_repaired`, `corollary_1_5_paper_list_of_primitive_intOrder` | `EtaClassification.lean` | Repaired ([Formalization Notes](#formalization-notes) §3) |
| Lemma 4.2 (Eqs. (4.1)–(4.2)) | `ramanujanDeriv_two_div_SL_smul`, `ramanujanDeriv_two_div_SL_smul_of_sq` | `SecondDerivativeCore.lean` | Faithful |
| Proposition 4.1 | `proposition_4_1` | `SecondDerivativeCore.lean` | Faithful |
| Eqs. (4.6)–(4.11) | `eisensteinSeries_two_sq`, `eisensteinSeries_two_mul_two`, `eisensteinSeries_two_mul_four`, `eisensteinSeries_two_mul_two_four` | `SecondDerivativeCore.lean` | Faithful |
| Theorem 1.6 | `theorem_1_6_exact`, `theorem_1_6_repaired`, `theorem_1_6_repaired_intOrder` | `SecondDerivative.lean` | Repaired ([Formalization Notes](#formalization-notes) §4) |

## Module Overview

- [`Papers/arxiv_2306_10218/`](Papers/arxiv_2306_10218/): top-level barrel exporting all modules.
- [`Defs.lean`](Papers/arxiv_2306_10218/Defs.lean): Eisenstein series `E_k`, spaces `ℰ_k(N)` / `𝒪_k(N)` / `𝒫_k(N)`, cusp bijection and prime-power cusp count, and trivial extension definitions.
- [`EtaBasics.lean`](Papers/arxiv_2306_10218/EtaBasics.lean): eta quotients, Ramanujan derivative `D`, logarithmic derivative, and 24th-power / root-of-unity transformation laws on `Γ₀(N)`.
- [`CuspExpansion.lean`](Papers/arxiv_2306_10218/CuspExpansion.lean): Section 2 cusp expansions, coefficient extraction, non-cuspidality, and coefficient uniqueness in `ℰ_k(p^m)`.
- [`EtaCuspOrder.lean`](Papers/arxiv_2306_10218/EtaCuspOrder.lean): `SL(2, ℤ)` multiplier homomorphism for `η^2`, valence sum for nonvanishing forms, weight identification, and Ligozat's cusp-order formula.
- [`VanishingBound.lean`](Papers/arxiv_2306_10218/VanishingBound.lean): Section 3 cusp-order bounds (Lemma 3.1, Remark 1.2(1), Theorem 1.1) and primitive descent.
- [`EtaCandidateElim.lean`](Papers/arxiv_2306_10218/EtaCandidateElim.lean): Theorem 1.3 and complete Ligozat exponent classification on all six surviving pairs `(k, p^m)`.
- [`EtaIdentitiesPwr2.lean`](Papers/arxiv_2306_10218/EtaIdentitiesPwr2.lean): proofs of all 15 power-of-2 Eisenstein–eta identities and the `η^8(z)/η^4(z)` formalization note witness.
- [`EtaIdentityNine.lean`](Papers/arxiv_2306_10218/EtaIdentityNine.lean): proof of the level-9 weight-2 Eisenstein–eta identity via the Serre-derivative ODE and Sturm bound.
- [`EtaClassification.lean`](Papers/arxiv_2306_10218/EtaClassification.lean): prime-power scaling/level descent, Corollaries 1.4 and 1.5, and formalization notes counterexamples.
- [`SecondDerivativeCore.lean`](Papers/arxiv_2306_10218/SecondDerivativeCore.lean): Lemma 4.2, Proposition 4.1, Ramanujan/Williams identities, and corrected level-4 `D^2(f)/f` expansion.
- [`SecondDerivative.lean`](Papers/arxiv_2306_10218/SecondDerivative.lean): classification of nonvanishing forms in `ℰ_4(4)`, amended Theorem 1.6, and counterexamples for all three omitted families.

## Building

```bash
lake build
```

## Formalization Notes

This section documents four discrepancies found while formalizing the compiled LaTeX source `main.tex` of Amir Akbary and Zafer Selcuk Aygin, *Bounds for orders of zeros of a class of Eisenstein series and their applications on dual pairs of eta quotients* (`arXiv:2306.10218v1`, DOI: https://doi.org/10.1090/proc/16533). Each item cites the exact compiled location, explains the discrepancy, and points to a compiling Lean 4 counterexample and amended statement proved under standard Lean axioms.

---

### 1. Theorem 1.1 ($m = 0$): Zero Form Belongs to $\mathcal{P}_k(1)$

- **Location**: `main.tex`, lines 202–207 and 211–221 (Theorem 1.1).
- **Source statement**: For a prime $p$, $m \in \mathbb{N}_0$, even $k \ge 2$, and $f \in \mathcal{P}_k(p^m) := \mathcal{E}_k(p^m) \setminus \mathcal{O}_k(p^m)$, the theorem states $\sum_{r \in R(p^m)} v_r(f) < 1$ when $p^m = 1$ (i.e., $m = 0$).
- **Note**: For $m = 0$ ($N = 1$), there is no divisor $d > 1$ of $1$, so $\mathcal{O}_k(1) = \emptyset$ and $\mathcal{P}_k(1) = \mathcal{E}_k(1)$. Consequently, the zero modular form $0$ belongs to $\mathcal{P}_k(1)$ for every even $k \ge 2$ (and in fact $\mathcal{P}_2(1) = \mathcal{E}_2(1) = \{0\}$). Mathematically, $v_\infty(0) = +\infty$, which violates the strict bound $< 1$ (and for $m \ge 1$ the exclusion $0 \notin \mathcal{P}_k(p^m)$ holds automatically because $0 \in \mathcal{O}_k(p^m)$).
- **Lean witness**:
  - `Papers.arxiv_2306_10218.oldSpace_one_eq_empty` (`VanishingBound.lean`)
  - `Papers.arxiv_2306_10218.zero_mem_primitiveSpace_one` (`VanishingBound.lean`)
  - `Papers.arxiv_2306_10218.primitiveSpace_two_one_eq_singleton_zero` (`VanishingBound.lean`)
- **Formalization**: Add the nonvanishing hypothesis `hf0 : f ≠ 0` in `Papers.arxiv_2306_10218.theorem_1_1` (`VanishingBound.lean`), and provide `Papers.arxiv_2306_10218.theorem_1_1_pos` without `hf0` for all $m \ge 1$.

---

### 2. Corollary 1.4(1): Misprint in the First Weight-2 Generator

- **Location**: `main.tex`, line 345 (Corollary 1.4, part (1)).
- **Source statement**: The first element of the 12-element set of weight-2 eta quotients generating $\mathcal{E}_2(p^m)$ is printed as $\eta^8(z) / \eta^4(z)$.
- **Note**: $\eta^8(z) / \eta^4(z) = \eta^4(z)$ has leading $q$-exponent $4/24 = 1/6 \notin \mathbb{Z}$, violating Newman's $24 \mid \sum_{t \mid N} t r_t$ condition for modular eta quotients on $\Gamma_0(p^m)$; hence it never lies in $\mathcal{E}_2(p^m)$ for any prime power $p^m$. The intended level-4 generator is $\eta^8(z) / \eta^4(2z) = -8 E_2(z) + 48 E_2(2z) - 64 E_2(4z) \in \mathcal{E}_2(4)$.
- **Lean witness**:
  - `Papers.arxiv_2306_10218.eta_pow_four_not_mem_eisensteinSpace` (`EtaIdentitiesPwr2.lean`): proves that for every prime $p$ and $m \in \mathbb{N}$, no $f \in \mathcal{E}_2(p^m)$ equals $\eta^8(z) / \eta^4(z)$.
  - `Papers.arxiv_2306_10218.etaW2_1MF_eq_etaQuotient` and `etaW2_1MF_mem_eisensteinSpace` (`EtaIdentitiesPwr2.lean`): prove $\eta^8(z) / \eta^4(2z) = -8 E_2(z) + 48 E_2(2z) - 64 E_2(4z) \in \mathcal{E}_2(4)$.
- **Formalization**: Replace the first generator by $\eta^8(z) / \eta^4(2z)$ in `Papers.arxiv_2306_10218.cor14Weight2List` and prove both directions of Corollary 1.4(1) (`corollary_1_4_part1_forward`, `corollary_1_4_part1_backward` in `EtaClassification.lean`).

---

### 3. Corollary 1.5: Exponent Domain $\ell \in \mathbb{Z} \setminus \{0\}$ and Fractional-$q$-Order Roots

- **Location**: `main.tex`, lines 239–244 (Eq. (1.2)) and lines 383–409 (Corollary 1.5 and the definition of trivial extensions).
- **Source statement**: Corollary 1.5 states that the 12 printed eta quotients generate all prime-power level eta quotients whose Ramanujan derivative $D(f)$ is a nonzero constant multiple of an eta quotient, up to trivial extensions $f^\ell(tz)$ with $t, \ell \in \mathbb{N}$.
- **Note**: Two refinements are needed for the statement to be exact:
  1. **Negative exponents ($\ell \in \mathbb{Z} \setminus \{0\}$)**: Since $D(f^{-1}) = -f^{-2} D(f)$, the reciprocal of any solution is again a solution (preserving $24 \mid \sum_{t \mid N} t r_t$). In particular, the reciprocal of the second printed generator,
     $$f(z) = \frac{\eta^2(z)\eta(4z)}{\eta^3(2z)},$$
     has $\sum_{t \mid 4} t r_t = 2 - 6 + 4 = 0$ (divisible by $24$) and $D(f)/f = -\eta^8(4z)/\eta^4(2z)$, yet cannot be written as $g_i(tz)^\ell$ for any printed generator $g_i$, $t \ge 1$, and positive $\ell \in \mathbb{N}$.
  2. **Primitive roots under unrestricted integer exponents**: Under Eq. (1.2) (which imposes only $r_t \in \mathbb{Z}$ without requiring $24 \mid \sum_{t \mid N} t r_t$), five of the twelve printed generators have nontrivial integer roots whose exponents are coprime ($\gcd = 1$), such as the $8$-th root of the first generator:
     $$f(z) = \frac{\eta(z)\eta^2(4z)}{\eta^3(2z)},$$
     which satisfies $D(f) = \frac{1}{8}\, f(z) \cdot \eta^8(z)/\eta^4(2z)$, yet is not $g_i(tz)^\ell$ for any printed generator $g_i$, $t \ge 1$, and $\ell \in \mathbb{Z} \setminus \{0\}$. (Note also that scaling a primitive root by $t = 8$ produces $\eta(8z)\eta^2(32z)/\eta^3(16z)$, which even satisfies $24 \mid \sum_{t \mid 32} t r_t$ while not being a power of a printed generator.)
- **Lean witnesses**:
  - `Papers.arxiv_2306_10218.cor15_reciprocal_counterexample` (`EtaClassification.lean`)
  - `Papers.arxiv_2306_10218.cor15_root_counterexample` (`EtaClassification.lean`)
- **Formalization**: We allow $\ell \in \mathbb{Z} \setminus \{0\}$ in `IsTrivialDerivExt` and prove both:
  - `Papers.arxiv_2306_10218.corollary_1_5_repaired` (`EtaClassification.lean`): exact bidirectional classification for unrestricted $a : \mathbb{N} \to \mathbb{Z}$ in terms of the 12 primitive ($\gcd = 1$) generators `cor15PrimList`.
  - `Papers.arxiv_2306_10218.corollary_1_5_paper_list_of_primitive_intOrder` (`EtaClassification.lean`): exact recovery of the paper's 12 printed generators `cor15PaperList` (with $\ell \in \mathbb{Z} \setminus \{0\}$) when $a(1) \neq 0$ and $24 \mid \sum_{t \mid p^m} t a(t)$.

---

### 4. Theorem 1.6: Omitted $+\frac{1}{6} r_1 r_4$ Term and Three Additional Primitive Level-4 Solutions

- **Location**: `main.tex`, lines 422, 435, 929, and 937 (Theorem 1.6 and its proof in Section 4).
- **Source statement**: In the expansion of $D^2(f)/f$ for $f(z) = \eta(z)^{r_1} \eta(2z)^{r_2} \eta(4z)^{r_4}$ using Eqs. (4.6)–(4.11), the coefficient of $E_4(z)$ is written as $\frac{5}{12} r_1^2 + \frac{1}{3} r_1 r_2$, and Theorem 1.6 states that up to trivial extensions $f(tz)$, $\eta^2(2z)/\eta^4(z)$ is the only level-4 eta quotient whose second derivative is a nonzero constant multiple of an eta quotient.
- **Note**: In the expansion of $(-r_1 E_2(z) - 2 r_2 E_2(2z) - 4 r_4 E_2(4z))^2$, the cross term $8 r_1 r_4 E_2(z) E_2(4z)$ contributes $8 r_1 r_4 \cdot \frac{1}{48} E_4(z) = \frac{1}{6} r_1 r_4 E_4(z)$ via Eq. (4.8) (line 897). Thus the true coefficient of $E_4(z)$ is
  $$s_1 = \frac{5}{12} r_1^2 + \frac{1}{3} r_1 r_2 + \frac{1}{6} r_1 r_4.$$
  Solving the corrected quadratic system across all six nonvanishing rays in $\mathcal{E}_4(4)$ yields **six** level-4 solutions in total, forming **four** primitive families (plus the $z \mapsto 2z$ scalings of the two level-2 families):
  1. $\eta^2(2z)/\eta^4(z)$ (`(-4, 2, 0)`, in the paper): $D^2(f) = 4\,\eta^{18}(2z)/\eta^{12}(z)$, with $\sum t r_t = 0$.
  2. $\eta^4(z)\eta^4(4z)/\eta^{10}(2z)$ (`(4, -10, 4)`, **omitted**): $D^2(f) = -4\,\eta^{12}(z)\eta^{12}(4z)/\eta^{18}(2z)$, with $\sum t r_t = 4 - 20 + 16 = 0$ (satisfies $24 \mid \sum t r_t$ and has an integer multiplier).
  3. $\eta^2(z)/\eta^4(2z)$ (`(2, -4, 0)`, **omitted**): $D^2(f) = \frac{1}{16}\,\eta^{18}(z)/\eta^{12}(2z)$, with $\sum t r_t = -6$.
  4. $\eta^2(2z)/(\eta^2(z)\eta^2(4z))$ (`(-2, 2, -2)`, **omitted**): $D^2(f) = \frac{1}{16}\,\eta^{42}(2z)/(\eta^{18}(z)\eta^{18}(4z))$, with $\sum t r_t = -6$.
- **Lean witnesses**:
  - `Papers.arxiv_2306_10218.ramanujanDeriv_two_etaQuotient_four_div` (`SecondDerivativeCore.lean`): proves the corrected expansion with `secondDerivCoeffs4`.
  - `secDerivExp2_identity`, `secDerivExp2_etaQOrder24`, `secDerivExp2_not_trivialExt_secDerivExp1` (`SecondDerivative.lean`).
  - `secDerivExp3_identity`, `secDerivExp3_not_trivialExt_secDerivExp1` (`SecondDerivative.lean`).
  - `secDerivExp4_identity`, `secDerivExp4_not_trivialExt_secDerivExp1` (`SecondDerivative.lean`).
- **Formalization**: We prove the complete classification in `Papers.arxiv_2306_10218.theorem_1_6_exact` (all 6 level-4 exponent triples), `theorem_1_6_repaired` (4 primitive families up to `IsTrivialSecondDerivExt`, allowing the second derivative to be an eta quotient of any level $N_2 > 0$), and `theorem_1_6_repaired_intOrder` (2 primitive families under $24 \mid \sum_{t \mid 4} t r_t$).

## Source & Attribution

- **Title**: *Bounds for orders of zeros of a class of Eisenstein series and their applications on dual pairs of eta quotients*
- **Authors**: Amir Akbary, Zafer Selcuk Aygin
- **Journal**: Proceedings of the American Mathematical Society (2023), DOI: https://doi.org/10.1090/proc/16533
- **arXiv**: `arXiv:2306.10218v1` (https://arxiv.org/abs/2306.10218v1; compiled source snapshot stored in `main.tex` as described in `NOTICE`)
- **Copyright & License**: Original paper copyright (c) 2023 Amir Akbary and Zafer Selcuk Aygin, licensed under Creative Commons Attribution 4.0 International (CC BY 4.0, https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode), provided without warranties.
- **Adaptation Notice**: This Lean 4 formalization is an AI-generated adapted work translating and formalizing the mathematical definitions, statements, and proofs of the source paper (with the documented clarifications and repairs in [Formalization Notes](#formalization-notes)). No endorsement by the original authors is implied.
