# Commutative Unital Rings Elementarily Equivalent to Prescribed Product Rings

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Paola D'Aquino and Angus Macintyre, *Commutative unital rings elementarily equivalent to prescribed product rings* (`arXiv:2307.10465`, *Fundamenta Mathematicae*, DOI `10.4064/fm232-8-2023`).

All definitions, lemmas, propositions, theorems, and corollaries in the compiled paper (`UnitalRingsFinal.tex`) are formalized and proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axiom extensions.

## Source & Attribution

- **Title**: *Commutative unital rings elementarily equivalent to prescribed product rings*
- **Author(s)**: Paola D'Aquino, Angus Macintyre
- **Copyright**: Copyright © 2023 Paola D'Aquino, Angus Macintyre (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.10465 (`arXiv:2307.10465v1`); DOI: https://doi.org/10.4064/fm232-8-2023; Fundamenta Mathematicae
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Complete formalization of Sections 1, 2, and 3 of `UnitalRingsFinal.tex`, including the first-order theory of Boolean algebras and Tarski's elementary embedding criterion for atomic Boolean algebras (`PaperLib.Order.BooleanAlgebra.FirstOrder`), the one-sorted interpretation of the Boolean algebra of idempotents, the stalk isomorphisms and atom–connectedness equivalence, Axioms 1–5 and their verification on products of connected commutative unital rings, the uniform effective Feferman–Vaught reduction (Theorem `FVunital`), the elementary equivalence `R ≡ ∏_e R_e` (Corollary `corFVunital`) and its converse characterization, the $\Delta_0$ Chinese Remainder Theorem in models of Peano Arithmetic, and the elementary equivalence `M / nM ≡ ∏_{q ∈ Q} M / qM` for any nonzero `n` in a compatible model `M ⊨ PA` (Theorem `main`).

## Module Map

- `Papers/arxiv_2307_10465/`: Top-level export module re-exporting all submodules below.
- `Papers/arxiv_2307_10465/Defs.lean`: Scoped first-order structures (`Language.ring`, `Language.booleanAlgebra`), idempotent Boolean algebra `IdemBool R`, stalks `Stalk R e`, examples of connected rings (Section 1), Boolean ring operations, one-sorted translation of `L_B` into `L_ring` (Remark `onesort`), stalk isomorphisms (Lemma `localized` and its Corollary), atomic joins (Lemma `vee`), Boolean partitions, `partFormula`, `starFormula`, and Axioms 1–5.
- `Papers/arxiv_2307_10465/BooleanValues.lean`: Boolean truth value preservation (Lemmas `conjunction`, `negation`, `disjunction`), DNF partition sequences, verification of Axioms 1–5 for products of connected commutative unital rings (including Lemma `axiom5`), and first-order definability and elementary invariance of Axioms 1–5.
- `Papers/arxiv_2307_10465/FefermanVaught.lean`: Effective uniform Feferman–Vaught reduction (Theorem `FVunital`), canonical elementary embedding `IdemBool R ↪ₑ IdemBool (∏_e R_e)`, Corollary `corFVunital` (`R ≡ ∏_e R_e`), the necessary and sufficient characterization of models of Axioms 1–5, and a non-vacuity witness on `ℕ → ℤ`.
- `Papers/arxiv_2307_10465/ArithmeticBasic.lean`: Order, truncated subtraction, Euclidean division, strong definable induction, primes, coprimality, Bézout's identity, prime powers, maximal prime powers `maxPrimePowers n`, definable products, and $\Delta_0$-CRT in compatible models of Peano Arithmetic.
- `Papers/arxiv_2307_10465/ResidueRing.lean`: Associated ring `PAIntRing M`, residue ring `PAQuotRing M n`, interval representation `IntervalResidue M n` and ring isomorphism `paQuotRingEquivInterval`, localness and connectedness of `PAQuotRing M q` for prime powers `q`, idempotent and atom characterization, Axiom 1 for `PAQuotRing M n`, and stalk isomorphisms `(M / nM)_e ≃+* M / q_e M`.
- `Papers/arxiv_2307_10465/ArithmeticAxioms.lean`: Uniform $\Delta_0$-relativization `modRingFormula` of `Language.ring` formulas to `PAQuotRing M q`, verification of Axioms 2–5 for `PAQuotRing M n`, and the product stalk isomorphism `(∏_e (M / nM)_e) ≃+* (∏_{q ∈ Q} M / qM)`.
- `Papers/arxiv_2307_10465/ArithmeticMain.lean`: Theorem `main` (`PAQuotRing M n ≡ ∏_{q ∈ Q} PAQuotRing M q` and the `IntervalResidue M n` counterpart) and concrete non-vacuity witnesses on `ℕ` at `n = 12`.
- `PaperLib/Order/BooleanAlgebra/FirstOrder.lean`: Reusable first-order language `FirstOrder.Language.booleanAlgebra`, Givant–Halmos atomic characterization, extended-natural atom counting, and Tarski's back-and-forth elementary embedding and elementary equivalence theorems for atomic Boolean algebras.

## Correspondence to Source Paper

| Paper Item (`UnitalRingsFinal.tex`) | Lean Declaration (`namespace Papers.arxiv_2307_10465`) |
|---|---|
| Examples of connected rings (Sec. 1, L215–219) | `connectedSpace_primeSpectrum_of_isDomain`, `isIdempotentElem_eq_zero_or_one_of_isLocalRing`, `connectedSpace_primeSpectrum_of_isLocalRing'` |
| Remark `onesort` (Sec. 2.1, L277–280) | `isIdemFormula`, `translateBoolTerm`, `translateBoolFormula`, `realize_translateBoolFormula` |
| Lemma `localized` (Sec. 2.1, L285–290) | `quotStalkEquivCornerStalk`, `cornerStalkEquivStalk`, `quotStalkEquivStalk` |
| Corollary to Lemma `localized` (Sec. 2.1, L309–311) | `isAtom_iff_connectedSpace_primeSpectrum_stalk` |
| Axiom 1 (Sec. 2.1, L331) | `HasAxiom1`, `hasAxiom1_pi`, `hasAxiom1_paQuotRing` |
| Lemma `vee` (Sec. 2.1, L358–362) | `isAtomic_idemBool_tfae`, `isLUB_atoms_le_idem` |
| Axiom 2 (Sec. 2.2, L396–397) | `HasAxiom2`, `boolVal`, `hasAxiom2_pi`, `hasAxiom2_paQuotRing` |
| Lemma `conjunction` (Sec. 2.3, L433–437) | `boolVal_inf` |
| Lemma `negation` (Sec. 2.3, L451–455) | `boolVal_not` |
| Lemma `disjunction` (Sec. 2.3, L475–480) | `boolVal_sup` |
| Axiom 3 & Product Lemma (Sec. 2.3, L489–496) | `HasAxiom3`, `hasAxiom3_pi`, `hasAxiom3_paQuotRing` |
| Axiom 4 (Sec. 2.4, L527–528) | `HasAxiom4`, `hasAxiom4_pi`, `hasAxiom4_paQuotRing` |
| DNF partition construction (Sec. 2.5, L588–604) | `dnfPartitionFormulas`, `dnfPartitionBoolFormula`, `isPartitionOnRing_dnfPartitionFormulas`, `realize_dnfPartitionBoolFormula` |
| Axiom 5 & Lemma `axiom5` (Sec. 2.5, L630–649) | `HasAxiom5`, `hasAxiom5_pi`, `hasAxiom5_paQuotRing` |
| Theorem `FVunital` (Sec. 2.5, L712–720) | `fefermanVaughtReduction`, `fefermanVaughtReduction_isPartition`, `fefermanVaughtReduction_realize`, `theorem_fefermanVaught` |
| Elementary embedding `F : B ↪ₑ B_∏` (Sec. 2.5, L753–764) | `idemBoolElementaryEmbeddingProd`, `idemBoolElementaryEmbeddingProd_boolVal_sentence` |
| Corollary `corFVunital` & Converse (Sec. 2.5, L775–778; Sec. 1, L206) | `corollary_elementarilyEquivalent_prod_stalks`, `satisfiesFefermanVaughtAxioms_iff_exists_elementarilyEquivalent_prod` |
| $\Delta_0$-CRT Theorem (Sec. 3.2, L850–853) | `thm_delta0_crt`, `crt_maxPrimePowers` |
| Residue ring & stalk structure (Sec. 3.2, L856–893) | `paQuotRingEquivInterval`, `isLocalRing_paQuotRing_of_isPrimePowerM`, `isIdempotentElem_paQuotRing_iff`, `atomIdemEquivMaxPrimePowers`, `paQuotStalkEquiv` |
| Axioms 1–5 for `M / nM` (Sec. 3.2, L885–946) | `hasAxiom1_paQuotRing`, `hasAxiom2_paQuotRing`, `hasAxiom3_paQuotRing`, `hasAxiom4_paQuotRing`, `hasAxiom5_paQuotRing`, `satisfiesFefermanVaughtAxioms_paQuotRing` |
| Theorem `main` (Sec. 3.2, L954–957) | `theorem_paQuotRing_elementarilyEquivalent_prod`, `theorem_intervalResidue_elementarilyEquivalent_prod` |

## Formalization Notes

Source: Paola D'Aquino and Angus Macintyre, *Commutative unital rings elementarily equivalent to prescribed product rings* (`arXiv:2307.10465`, *Fundamenta Mathematicae*, DOI `10.4064/fm232-8-2023`), `UnitalRingsFinal.tex`.
