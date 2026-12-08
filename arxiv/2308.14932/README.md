# Generalized Loewy Length of Cohen–Macaulay Local and Graded Rings

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Notes on statement discrepancies encountered when formalizing Richard F. Bartels, *Generalized Loewy length of Cohen-Macaulay local and graded rings* (`arXiv:2308.14932v3`), together with compiling counterexamples and amended statements.

1. **Lemma 3.11 (`arXiv:2308.14932v3`, `main.tex`, lines 218–221; citing `[2, Proposition 3.4.1]`)**:
   - **Statement discrepancy (a)**: Assertion (1) is printed as "$g$ is a primitive root modulo $p$ and $g^{p-1} \neq 1 \bmod p$" rather than "$g^{p-1} \not\equiv 1 \pmod{p^2}$". By Fermat's little theorem, every primitive root modulo a prime $p$ satisfies $g^{p-1} \equiv 1 \pmod{p}$, so assertion (1) as printed cannot hold for any prime $p$ and integer $g$, whereas assertion (2) ($g$ is a primitive root modulo $p^2$) holds for $p = 5$ and $g = 2$.
     - *Counterexample*: `Papers.arxiv_2308_14932.not_isPrimitiveRootMod_and_pow_pred_ne_one` and `Papers.arxiv_2308_14932.isPrimitiveRootMod_sq_mod_prime_counterexample` (`Papers/arxiv_2308_14932/CyclotomicPrimitiveRoot.lean`).
   - **Statement discrepancy (b)**: The printed lemma omits the oddness hypothesis $p > 2$. When $p = 2$ and $g = 3$, $g$ is a primitive root modulo $4 = 2^2$ with $3^{2-1} \equiv 3 \not\equiv 1 \pmod{4}$, whereas $g$ is not a primitive root modulo $8 = 2^3$ (and for no $i \ge 3$, since $(\mathbb{Z}/2^i\mathbb{Z})^\times$ is non-cyclic for $i \ge 3$).
     - *Counterexample*: `Papers.arxiv_2308_14932.isPrimitiveRootMod_prime_two_counterexample` (`Papers/arxiv_2308_14932/CyclotomicPrimitiveRoot.lean`).
   - **Formalized statement**: `Papers.arxiv_2308_14932.primitiveRootMod_prime_pow_tfae` (`Papers/arxiv_2308_14932/CyclotomicPrimitiveRoot.lean`) establishes the three-way equivalence for odd primes $p > 2$ with $(g : \mathrm{ZMod}\,(p^2))^{p-1} \neq 1$ in assertion (1). Proposition 3.12 assumes $p > 3$ and primitive roots modulo $p$ (when $m = 1$) or modulo $p^2$ (when $m \ge 2$), so it is unaffected.

## Source & Attribution

- **Title**: *Generalized Loewy length of Cohen-Macaulay local and graded rings*
- **Author(s)**: Richard F. Bartels
- **Copyright**: Copyright © 2024 Richard F. Bartels (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.14932 (`arXiv:2308.14932v3`); DOI: https://doi.org/10.1016/j.jalgebra.2024.05.003; *Journal of Algebra* (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory formalizes Richard F. Bartels's *Generalized Loewy length of Cohen-Macaulay local and graded rings* (`arXiv:2308.14932v3`) in Lean 4 (`module` system), under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All definitions and theorems are stated on canonical commutative-algebraic, multivariate formal power series (`MvPowerSeries (Fin 2) k`), associated graded (`Ideal.AssociatedGraded`), positively-graded $k$-algebra, bivariate polynomial quotient, and numerical semigroup subalgebra (`k[H] ⊆ k[t]`) carriers, including complete proofs of every cited prerequisite result used in dimension one (Kobayashi's parameter-ideal criterion, Ding's trace-ideal inequality $\mathrm{index}(R) \le \mathrm{g}\ell\ell(R)$, Ding's hypersurface index theorem $\mathrm{index}(k\llbracket x, y\rrbracket/(f)) = e(R) = \mathrm{ord}_S(f)$, cyclotomic factorization over prime fields, and prime-power primitive-root equivalences).

## Verification & Scope

- **Axioms**: Every module compiles cleanly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms.
- **Scope note**: In Section 1, Kobayashi's parameter-ideal lemma and Ding's inequality $\mathrm{index}(R) \le \mathrm{g}\ell\ell(R)$ are proved for one-dimensional Cohen–Macaulay local rings (matching the dimension-one scope used throughout Sections 2 and 3), while Auslander's $\delta$-invariant, the Auslander index, and $\mathrm{g}\ell\ell(R)$ (including evaluation of $\delta_R$, $\mathrm{index}(R)$, and $\mathrm{g}\ell\ell(R)$ on regular local rings, together with properties (ii)–(iii) and direct-sum subadditivity of $\delta_R$) are formalized in arbitrary Krull dimension. All results of Sections 2, 3, and 4 are formalized in full, including the amended form of Lemma 3.11 and explicit counterexamples to two minor transcription slips in the printed statement of Lemma 3.11 in `arXiv:2308.14932v3` (see `## Formalization Notes`).

## Section-to-Module Map

| Source Reference | Summary | Module | Key Declarations |
| --- | --- | --- | --- |
| Sec. 1, Def. 3.2 | Auslander $\delta$-invariant, index, $\mathrm{g}\ell\ell(R)$, Kobayashi criterion, Ding's inequality ($\dim R = 1$) | [`AuslanderIndex.lean`](Papers/arxiv_2308_14932/AuslanderIndex.lean) | `auslanderDelta`, `auslanderIndex`, `gll`, `IsGllWitness`, `IsCMCanonicalModule`, `exists_span_singleton_isSystemOfParameters_of_auslanderDelta_pos`, `hasFiniteAuslanderIndex_and_le_gll_of_maximalIdeal_le_traceIdeal` |
| Sec. 2 (Lem. 2.1–2.2, Thm. 2.3, Def. 2.4, Cor. 2.5) | Graded multiplication splitting, principal-sum lemma, $\mathrm{g}\ell\ell(R) \le \mathrm{index}(R) + t - 1$ | [`DimensionOneBounds.lean`](Papers/arxiv_2308_14932/DimensionOneBounds.lean) | `gradedPieceMulMap`, `quotient_sup_span_linearEquiv`, `span_singleton_eq_of_sup_eq_of_not_isPrincipal`, `gll_le_auslanderIndex_add_sub_one`, `auslanderIndex_le_gll_and_gll_le_add_sub_one_of_isIwanagaGorenstein` |
| Sec. 3 (Lem. 3.9–3.11, Prop. 3.5 & 3.12 algebraic core) | Cyclotomic factorization, prime-power primitive roots (repaired + counterexamples), bivariate homogenization & regularity | [`CyclotomicPrimitiveRoot.lean`](Papers/arxiv_2308_14932/CyclotomicPrimitiveRoot.lean) | `IsPrimitiveRootMod`, `cyclotomic_factorization_zmod`, `cyclotomic_prime_pow_eq_sum`, `primitiveRootMod_prime_pow_tfae`, `homogenizeFin2`, `exists_homogeneous_quad_regular_quotient_linearProduct`, `isRegular_quad_quotient_fermatHypersurface_zmod2` |
| Sec. 1 & 3 (Ding [5, Thm. 3.3]) | Bivariate hypersurface tangent cone, multiplicity, $\mathrm{index}(k\llbracket x, y\rrbracket/(f)) = \mathrm{ord}_S(f)$ | [`HypersurfaceIndex.lean`](Papers/arxiv_2308_14932/HypersurfaceIndex.lean) | `maximalOrder`, `isLocalRing_hypersurface`, `ringKrullDim_hypersurface_eq_one`, `hypersurfaceAssociatedGradedEquiv`, `hasFiniteAuslanderIndex_hypersurface`, `auslanderIndex_hypersurface_eq` |
| Sec. 3 (Lem. 3.1, 3.4, Prop. 3.5, 3.7, Cor. 3.8, Prop. 3.12) | Wiebe colon order bound, no-linear-nzd obstruction, Fermat telescoping in char $\ne 2$ | [`HypersurfaceOrder.lean`](Papers/arxiv_2308_14932/HypersurfaceOrder.lean) | `colon_pair_eq_of_isWeaklyRegular`, `order_add_le_succ_of_maximalIdeal_pow_le_span_pair`, `not_maximalIdeal_pow_quotient_le_span_singleton_of_forall_linear_not_isSMulRegular`, `maximalIdeal_pow_fermatHypersurface_eq`, `maximalIdeal_pow_fermatHypersurface_charP_eq` |
| Sec. 3 (Lem. 3.1, Prop. 3.3, Lem. 3.4, Prop. 3.5, Rem. 3.6, Prop. 3.7, Cor. 3.8, Prop. 3.12) | Full $\mathrm{g}\ell\ell$ theorems on bivariate hypersurfaces and Hashimoto–Shida example | [`HypersurfaceExamples.lean`](Papers/arxiv_2308_14932/HypersurfaceExamples.lean) | `initialForm`, `maximalOrder_le_succ_of_le_span_singleton`, `gll_hypersurface_eq_of_initialForm_isRegular`, `lt_gll_of_forall_linear_not_isSMulRegular`, `gll_linearProduct_eq`, `gll_hashimoto_shida_zmod2_eq`, `gll_fermatHypersurface_of_not_ringChar_dvd`, `gll_fermatHypersurface_charP_eq`, `gll_fermatHypersurface_zmod2_eq`, `gll_fermatHypersurface_zmod2_five` |
| Sec. 4 (Def. 4.1, Prop. 4.2–4.4, Cor. 4.5, Prop. 4.6, Def. 4.7) | Graded $\mathbf{ggl}(R)$ and $\mathrm{g}\ell\ell(R)$, plane curve hypersurfaces, generator-degree bounds, numerical semigroup rings, graded reductions | [`GradedSemigroup.lean`](Papers/arxiv_2308_14932/GradedSemigroup.lean) | `gradedTailIdeal`, `IsHomogeneousSOP`, `gradedGgl`, `gradedGll`, `gradedGll_quotient_form_eq`, `gradedGgl_bounds_of_adjoin`, `gradedGgl_semigroupRing_eq`, `gradedGgl_twoGenSemigroupRing_eq`, `exists_span_eq_pow_of_isGradedGglWitness_twoGen`, `IsGradedReduction`, `isGradedReduction_semigroupRing_minGen` |
| Umbrella export | Re-exports all seven modules | [`Papers/arxiv_2308_14932/`](Papers/arxiv_2308_14932/) | — |
