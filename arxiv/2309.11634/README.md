# Conway and Doyle Can Divide by Three, But I Can't (`arXiv:2309.11634`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Patrick Lutz, *"Conway and Doyle Can Divide by Three, But I Can't"* (`arXiv:2309.11634`, DOI `10.1007/s00283-023-10296-0`), verified with zero `sorry`s under standard Lean axioms.

## Overview

The formalization captures both the type-level cardinal-arithmetic / bundle-theoretic constructions and the full metamathematical first-order Zermelo–Fraenkel (`zfTheory` in `FirstOrder.Language.setTheory`) provability and Cohen-symmetric-model independence results of the paper:

1. **Shoe Division (Theorem 1, `thm-shoe_division`)**:
   - Type-level (`CardinalDivision.lean`): `shoeDivision` proves `ShoeDivision n` for every `n ≥ 1` via choice-free finite cardinal division (`Equiv.fin_mul_cancel` from `PaperLib.SetTheory.Cardinal.FiniteDivision`).
   - First-order `ZF` (`ZFRecursion.lean`, `ZFCancellation.lean`, `ZFShoeDivision.lean`): choice-free internal Knaster–Tarski Cantor–Bernstein (`zf_cantor_bernstein`), finite-ordinal recursion (`zf_omega_rec`), cardinal swallowing (`SwallowsM`), Hilbert's hotel (`zf_swallows_iff_prod_omega`), Tarski–Lindenbaum subtraction, and Doyle–Qiu short-sequence cancellation (`zf_shortSeq_cancel`) yield both `provable_shoeDivision` (for each `n ≥ 1`) and `provable_shoeDivisionOmega` (for all nonzero `n ∈ ω`).
2. **Unprovability of Sock Division (Theorem 2, `thm-sock_division`)**:
   - Grid reduction (`CardinalDivision.lean`, `ZFReductions.lean`): for `n ≥ 1`, sock division by `n` implies countable choice for disjoint families of size `n` (`sockDivision_imp_countableChoiceForSize`, `provable_sockDivision_imp_countableChoice`) via the row/column partition of `⋃ i, A_i × n` and lexicographical selection on `ω × n`.
   - Symmetric model (`SymmetricPoset.lean`, `SymmetricNames.lean`, `SymmetricForcing.lean`, `SymmetricModel.lean`, `SymmetricIndependence.lean`, `MainTheorems.lean`): starting from a countable transitive ZFC ground model `M₀` (`exists_countable_transitive_isZFCModel`), Cohen's `n`-socks forcing poset `cohenSocksPoset n` with finitary symmetry group `GPerm n` yields a hereditarily symmetric submodel `symSubmodel n M₀ G` satisfying `zfTheory` (`symSubmodel_models_zfTheory`) in which `countableChoiceForSizeSentence n`, `sockDivisionSentence n`, and `mulEqRepeatedAddSentence n` fail for every `n > 1` (`not_provable_countableChoiceForSize`, `not_provable_sockDivision`, `not_provable_mulEqRepeatedAdd`).
   - Unconditional `n = 1` base case: `sockDivision_one`, `provable_sockDivision_one`, `allSockBundlesTrivializable_one`, `provable_allSockBundlesTrivializable_one`, `countableChoiceForSize_one`, and `provable_countableChoiceForSize_one`.
3. **Multiplication vs. Repeated Addition (Theorem 3, `thm-sock_multiplication`)**:
   - Type-level (`CardinalDivision.lean`): `sockDivision_iff_mulEqRepeatedAdd`.
   - First-order `ZF` (`ZFReductions.lean`, `ZFShoeDivision.lean`, `MainTheorems.lean`): `provable_sockDivision_iff_mulEqRepeatedAdd` (for each `n ≥ 1`) and `provable_sockDivision_iff_mulEqRepeatedAdd_omega` (universally over nonzero `n ∈ ω`).
4. **Sock Geometry and Divisibility (§3)**:
   - Sock bundles, projections, bundle isomorphisms, trivializations, and linearly ordered base spaces: `SockBundle`, `IsSockBundleIso`, `SockBundle.Trivializable`, `sockBundle_trivializable_of_linearOrder`, `zf_sockBundle_trivializable_of_linearOrder`, and `provable_sockDivision_imp_linearOrder_trivializable`.
   - Strong vs. weak divisibility: `IsStronglyDivisible.isWeaklyDivisible`, `provable_strongImpWeakDivisible`, `sockDivision_imp_strongIffWeakDivisible`, `provable_sockDivision_imp_strongIffWeakDivisible`, plus the Herrlich–Tachtsis independence results `not_isStronglyDivisibleM_unionName_symSubmodel`, `not_provable_weakImpStrongDivisible`, and `not_provable_strongIffWeakDivisible` for `n > 1`.
   - Open Questions (`q:sock_geometry`, `q:divisibility`): defined both at type level (`SockGeometryQuestion`, `DivisibilityQuestion`) and syntactically (`SockGeometryQuestionZF`, `DivisibilityQuestionZF`), with positive `n = 1` answers (`sockGeometryQuestion_one`, `sockGeometryQuestionZF_one`, `divisibilityQuestion_one`, `divisibilityQuestionZF_one`).

## Formalization Notes

None.

## Source Correspondence

| Source Location (`conway_dividing.tex`) | Content | Lean Declaration(s) | Module |
| --- | --- | --- | --- |
| Def. (lines 95–97) | Shoe division by `n` | `ShoeDivision`, `shoeDivisionSentence`, `shoeDivisionOmegaSentence` | `Defs`, `ZFSentences` |
| Thm. 1 (`thm-shoe_division`, lines 55–58) | `ZF` proves shoe division for `n > 0` | `shoeDivision`, `zf_shoeDivision`, `provable_shoeDivision`, `provable_shoeDivisionOmega` | `CardinalDivision`, `ZFShoeDivision` |
| Def. (lines 99–101) | Sock division by `n` | `SockBundle`, `SockDivision`, `SockBundleM`, `sockDivisionSentence` | `Defs`, `ZFSentences` |
| §2 (line 109) | Unconditional `n = 1` base case | `sockDivision_one`, `provable_sockDivision_one`, `allSockBundlesTrivializable_one`, `provable_allSockBundlesTrivializable_one` | `CardinalDivision`, `ZFReductions`, `MainTheorems` |
| Thm. 2 (`thm-sock_division`, lines 111–153 & figs. `socks_1`–`socks_6`) | Unprovability of sock division for `n > 1` via countable choice | `sockDivision_imp_countableChoiceForSize`, `provable_sockDivision_imp_countableChoice`, `not_countableChoiceForSize_symSubmodel`, `not_provable_countableChoiceForSize`, `not_sockDivision_symSubmodel`, `not_provable_sockDivision` | `CardinalDivision`, `ZFReductions`, `SymmetricIndependence`, `MainTheorems` |
| Def. (lines 190–192) | Multiplication equals repeated addition | `MulEqRepeatedAdd`, `mulEqRepeatedAddSentence` | `Defs`, `ZFSentences` |
| Thm. 3 (`thm-sock_multiplication`, lines 196–216) | `ZF` proves `SockDivision n ↔ MulEqRepeatedAdd n` (`n > 0`) | `sockDivision_iff_mulEqRepeatedAdd`, `zf_sockDivision_iff_mulEqRepeatedAdd`, `provable_sockDivision_iff_mulEqRepeatedAdd`, `provable_sockDivision_iff_mulEqRepeatedAdd_omega` | `CardinalDivision`, `ZFReductions`, `ZFShoeDivision`, `MainTheorems` |
| §3 Defs. (lines 224–245) | Sock geometry (`TotalSpace`, `proj`, bundle iso, trivializable) | `SockBundle.TotalSpace`, `SockBundle.proj`, `IsSockBundleIso`, `SockBundle.trivial`, `SockBundle.Trivializable`, `AllSockBundlesTrivializable`, `TrivializableSockBundleM` | `Defs`, `ZFSentences` |
| Problem 4 (`q:sock_geometry`, lines 249–252) | Does `ZF` prove sock division trivializes all bundles? | `SockGeometryQuestion`, `SockGeometryQuestionZF`, `sockGeometryQuestion_one`, `sockGeometryQuestionZF_one` | `Defs`, `ZFSentences`, `MainTheorems` |
| §3 Prop. (line 254) | Linearly ordered base spaces trivialize under sock division | `sockBundle_trivializable_of_linearOrder`, `zf_sockBundle_trivializable_of_linearOrder`, `provable_sockDivision_imp_linearOrder_trivializable` | `CardinalDivision`, `ZFReductions` |
| Def. (lines 262–264) | Strong & weak divisibility by `n` | `IsStronglyDivisible`, `IsWeaklyDivisible`, `StrongIffWeakDivisible`, `IsStronglyDivisibleM`, `IsWeaklyDivisibleM` | `Defs`, `ZFSentences` |
| §3 Obs. (line 268) | Strong `→` weak; weak `↛` strong in `ZF` (Herrlich–Tachtsis); sock division `→` equivalence | `IsStronglyDivisible.isWeaklyDivisible`, `provable_strongImpWeakDivisible`, `sockDivision_imp_strongIffWeakDivisible`, `provable_sockDivision_imp_strongIffWeakDivisible`, `not_isStronglyDivisibleM_unionName_symSubmodel`, `not_provable_weakImpStrongDivisible`, `not_provable_strongIffWeakDivisible` | `CardinalDivision`, `ZFReductions`, `SymmetricIndependence` |
| Problem 5 (`q:divisibility`, lines 270–273) | Does `ZF` prove strong↔weak divisibility implies sock division? | `DivisibilityQuestion`, `DivisibilityQuestionZF`, `divisibilityQuestion_one`, `divisibilityQuestionZF_one` | `Defs`, `ZFSentences`, `MainTheorems` |

## Module Structure

- `Papers/arxiv_2309_11634/` — Thin umbrella re-exporting all modules in `Papers.arxiv_2309_11634`.
- `Papers/arxiv_2309_11634/Defs.lean` — Type-level definitions of `ShoeDivision`, `SockBundle`, `SockDivision`, `MulEqRepeatedAdd`, `CountableChoiceForSize`, `IsStronglyDivisible`, `IsWeaklyDivisible`, and open questions.
- `Papers/arxiv_2309_11634/CardinalDivision.lean` — Type-level proofs of Theorem 1, `n = 1` sock division, Theorem 2 grid reduction, Theorem 3, linearly ordered base trivialization, and divisibility implications.
- `Papers/arxiv_2309_11634/ZFFormulas.lean` — Syntactic bounded formulas and basic `KP`/`ZF` axioms in `Language.setTheory`.
- `Papers/arxiv_2309_11634/ZFTheory.lean` — Full `zfTheory` and `acSentence`, `Language.set` ↔ `Language.setTheory` bridge, `ZFSet.classSubstructure` reflection, and `exists_countable_transitive_isZFCModel`.
- `Papers/arxiv_2309_11634/ZFSentences.lean` — First-order formulas and sentences for every division, bundle, and divisibility principle.
- `Papers/arxiv_2309_11634/ZFRecursion.lean` — Internal set builders, `ω_M`-induction, internal Cantor–Bernstein (`zf_cantor_bernstein`), and finite-ordinal recursion (`zf_omega_rec`).
- `Papers/arxiv_2309_11634/ZFCancellation.lean` — Choice-free cardinal swallowing (`SwallowsM`), Hilbert's hotel, and Tarski–Lindenbaum finite-multiplier cancellation in `zfTheory`.
- `Papers/arxiv_2309_11634/ZFShoeDivision.lean` — Choice-free Doyle–Qiu short-sequence cancellation (`zf_shortSeq_cancel`), Theorem 1 (`provable_shoeDivision`, `provable_shoeDivisionOmega`), and Theorem 3 backward direction.
- `Papers/arxiv_2309_11634/ZFReductions.lean` — Unconditional `n = 1` `ZF` theorems, Theorem 3 forward direction, Theorem 2 grid reduction, linearly ordered bundle trivialization, and divisibility in `zfTheory`.
- `Papers/arxiv_2309_11634/SymmetricPoset.lean` — Cohen's `n`-socks forcing poset `cohenSocksPoset n`, finitary symmetry group `GPerm n`, group actions, `IsHS n`, and `swapPerm`.
- `Papers/arxiv_2309_11634/SymmetricNames.lean` — Internal `StDef` definability and `M₀`-closure for `GPerm n`, finite supports, `actCond`, `actName`, and `IsHS n`.
- `Papers/arxiv_2309_11634/SymmetricForcing.lean` — Symmetric submodel `symSubmodel n M₀ G`, `ForcesHS`, definability in `M₀`, Symmetric Truth Lemma, and `GPerm n`-invariance (`forcesHS_actName`).
- `Papers/arxiv_2309_11634/SymmetricModel.lean` — Proof that `symSubmodel n M₀ G` satisfies Comprehension, Power Set, Rudimentary Closure, and Replacement, modeling `zfTheory`.
- `Papers/arxiv_2309_11634/SymmetricIndependence.lean` — Generic `n`-sock bundle (`bundleName n`, `unionName n`) and refutation of countable choice (`not_provable_countableChoiceForSize`) and weak-implies-strong divisibility (`not_provable_weakImpStrongDivisible`, `not_provable_strongIffWeakDivisible`) for `n > 1`.
- `Papers/arxiv_2309_11634/MainTheorems.lean` — Top-level synthesis proving `not_provable_sockDivision`, `not_provable_mulEqRepeatedAdd`, the full syntactic Theorem 3 biconditional, `n = 1` base cases, and sharpness/consistency witnesses.

## Source & Attribution

- **Title**: *Conway and Doyle Can Divide by Three, But I Can't*
- **Author(s)**: Patrick Lutz
- **Copyright**: Copyright © 2023 Patrick Lutz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.11634 (`arXiv:2309.11634v1`); DOI: https://doi.org/10.1007/s00283-023-10296-0; Springer Mathematics Journals (Rank #176)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
