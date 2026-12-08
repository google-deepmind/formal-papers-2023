# Exponential Separations Using Guarded Extension Variables

> This formalization is of the published version of the paper (DOI `10.4230/LIPIcs.ITCS.2023.101`) — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then, e.g. in a subsequent revision or extended publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Emre Yolcu and Marijn J. H. Heule, *Exponential Separations Using Guarded Extension Variables*, LIPIcs ITCS 2023 (`doi:10.4230/LIPIcs.ITCS.2023.101`).

## Source & Attribution

- **Title**: *Exponential Separations Using Guarded Extension Variables*
- **Author(s)**: Emre Yolcu and Marijn J. H. Heule
- **Copyright**: Copyright © Emre Yolcu and Marijn J. H. Heule (retained under CC BY 4.0).
- **Source**: `lipics-itcs-2023-101`; DOI: https://doi.org/10.4230/LIPIcs.ITCS.2023.101; LIPIcs ITCS 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live in `namespace Papers.lipics_itcs_2023_101` under `Papers/lipics_itcs_2023_101/`:

| Module | Contents |
| :--- | :--- |
| `Basic.lean` | Literals, non-tautological `Clause`, `CNF`, partial assignments, restrictions, projections (`CNF.proj`, Def. 34), subsumption, redundancy, and equivalence bridge to `Cslib.Logic.PL.CNF`. |
| `Resolution.lean` | Resolution, weakening, `sizeRes` (Defs. 12–14), restriction closure (Lemma 15), unit propagation (Def. 16, Lemma 17), and simulation of unit propagation by resolution (Lemma 36). |
| `ExtendedResolution.lean` | Extension steps, extension sequences, `sizeER` (Defs. 18–20), soundness, and scoped WLOG normalization (`exists_min_scoped_erProof`). |
| `InferenceRules.lean` | `BC`, `RAT`, `SBC` and no-new-variables systems `BC⁻`, `RAT⁻`, `SBC⁻` (Defs. 21–23, 25), redundancy (Theorem 24), Example 1, Lemma 35, and subsumption monotonicity (Lemma 37). |
| `KernelGER.lean` | Blocked sets `B_V(Γ)`, `B⁻(Γ)`, Lemma 26, maximal blocked sequences and confluence of `kernel` (Defs. 27–28), `GER`/`GER⁻` (Defs. 29–30), Lemmas 31–33, and Buss–Thapen Lemma 3. |
| `PartialSimulation.lean` | Nonblocking CNF `NB_p^Γ(C)` (Def. 38), minimal satisfying clauses `μ(Γ)` (Example 39), and the `RAT⁻` to `BC⁻` translation (Theorem 40). |
| `Pigeonhole.lean` | Pigeonhole principle `PHP_n`, `kernel (PHP n) = PHP n`, and Cook's polynomial-size `ER` proof (`sizeER_PHP_le`). |
| `PigeonholeSBC.lean` | Polynomial-size `SBC⁻` proofs of `PHP_n` (`lemma49_sizeSBCMinus_PHP_le`, Lemma 49). |
| `PigeonholeLower.lean` | Self-contained Beame–Pitassi / Kullmann exponential resolution lower bound on `PHP_n ∪ B⁻(PHP_n)` (`kullmann_sizeRes_PHP_union_blocked`, `kullmann_sizeGERMinus_PHP`). |
| `BitPigeonhole.lean` | Bit pigeonhole principle `BPHP_{2^k}` and polynomial-size `ER` proof via binary-tree reduction to `PHP_{2^k}` (`sizeER_BPHP_le`, Buss–Thapen Thm. 4.4). |
| `BitPigeonholeLower.lean` | Self-contained Buss–Thapen exponential `RAT⁻` lower bound on `BPHP_{2^k}` (`bussThapen_sizeRATMinus_BPHP`, Buss–Thapen Thm. 5.4). |
| `GuardedG.lean` | `ExpSeparated`, guarded transformation `G(Γ)` (`guardG`), Lemmas 41–43, Theorem 44 (`RAT⁻` vs `GER⁻`), and `BC⁻` separation. |
| `GuardedH.lean` | Guarded transformation `H(Γ)` (`guardH`), Lemmas 45–46, Theorem 47 (`GER⁻` vs `RAT⁻`), `BC⁻` separation, and Theorem 2 (incomparability of `RAT⁻` and `GER⁻`). |
| `Separations.lean` | Lemma 48 (`size_{SBC⁻}(H(Γ)) ≤ 2 · size_ER(Γ)`), Theorem 4 (`SBC⁻` vs `RAT⁻`), Theorem 5 (`SBC⁻` vs `GER⁻`), `BC⁻` separation, and non-vacuity witnesses (`nonvacuity_guarded_separations`). |

## Main Results

- **Example 1**: `Papers.lipics_itcs_2023_101.example1_bc_properties`
- **Lemma 3** (Buss–Thapen effective simulation of `ER` by `BC⁻`): `Papers.lipics_itcs_2023_101.lemma3_bcMinus_of_erProof`
- **Lemmas 15, 17, 26, 32, 33, 35**: `sizeRes_restrict_le`, `upDerivesLitSet_restrict`, `lemma26_blockedSet_anti`, `lemma32_sizeGERMinus_eq`, `lemma33_sizeRes_le_sizeBCMinus`, `lemma35_isBlockedFor_iff`
- **Example 39 & Theorem 40** (`RAT⁻` to `BC⁻` partial simulation): `example39_minSatClauses`, `theorem40_rat_to_bcMinus_deriv`, `exists_bcMinus_of_ratMinus`
- **Lemmas 41–43 & Theorem 44** (`RAT⁻` exponentially separated from `GER⁻` and `BC⁻`): `lemma41_sizeRATMinus_guardG_le`, `lemma42_sizeRes_le_sizeBCMinus_guardG`, `lemma43_sizeRes_le_sizeGERMinus_guardG`, `theorem44_ratMinus_sep_gerMinus`, `ratMinus_sep_bcMinus`
- **Lemmas 45–46, Theorem 47, & Theorem 2** (`GER⁻` exponentially separated from `RAT⁻` and `BC⁻`; incomparability of `RAT⁻` and `GER⁻`): `lemma45_sizeGERMinus_guardH_le`, `lemma46_sizeRATMinus_le_mul_guardH`, `theorem47_gerMinus_sep_ratMinus`, `gerMinus_sep_bcMinus`, `theorem2_ratMinus_gerMinus_incomparable`
- **Lemma 48 & Theorem 4** (`SBC⁻` exponentially separated from `RAT⁻`): `lemma48_sizeSBCMinus_guardH_le`, `theorem4_sbcMinus_sep_ratMinus`
- **Lemma 49 & Theorem 5** (`SBC⁻` exponentially separated from `GER⁻` and `BC⁻`): `lemma49_sizeSBCMinus_PHP_le`, `theorem5_sbcMinus_sep_gerMinus`, `sbcMinus_sep_bcMinus`

## Formalization Notes

During formalization against `paper.md` (LIPIcs ITCS 2023, `doi:10.4230/LIPIcs.ITCS.2023.101`), four minor boundary-case discrepancies were identified in intermediate statements. None affects any downstream proof or main separation theorem; in each case we prove both a compiling counterexample to the literal boundary case and the sharp repaired statement used in the remainder of the formalization.

1. **Theorem 24 (`paper.md:262`, RAT deletion clause)**: The statement asserts that if `C` is a BC, RAT, or SBC with respect to `Γ`, then `Γ \ {C} ≡_sat Γ ≡_sat Γ ∪ {C}`. While addition (`Γ ≡_sat Γ ∪ {C}`) holds unconditionally for all three rules (`IsRAT.equisatisfiable_insert`) and full redundancy (`Γ \ {C} ≡_sat Γ ≡_sat Γ ∪ {C}`) holds unconditionally for BC and SBC (`IsBlocked.redundant`, `IsSetBlocked.redundant`), the deletion half `Γ \ {C} ≡_sat Γ` for RAT requires `C` to be a RAT with respect to `Γ \ {C}` (rather than `Γ`, where unit propagation can use `C` itself). For `Γ = {{x}, {¬x}}` and `C = {x}`, `C` is a RAT with respect to `Γ` (`Γ ⊢₁ ⊥`), yet `Γ` is unsatisfiable while `Γ \ {C} = {{¬x}}` is satisfiable.
   - Counterexample: `Papers.lipics_itcs_2023_101.theorem24_rat_erase_counterexample`
   - Sharp repair: `Papers.lipics_itcs_2023_101.IsRAT.equisatisfiable_erase_of_erase`

2. **Lemma 31 (`paper.md:298`, forward direction when `Λ` overlaps `Γ`)**: The statement characterizes `Λ` being a blocked extension for `Γ` via an ordering of `Λ ∪ (Γ \ Γ')` for some `Γ' ⊆ Γ`. The reverse direction holds unconditionally (`lemma31_isBlockedExtension_of_ordering`), and both directions hold whenever `Λ` and `Γ` are disjoint (`lemma31_isBlockedExtension_iff_of_disjoint`). Without disjointness, taking `Γ = {{x}, {¬x}}` and `Λ = {{x}}` yields `ker(Γ ∪ Λ) = ker(Γ) = Γ`, yet `Λ ∪ (Γ \ Γ')` always contains `{x}` and cannot be generated by blocked additions from any `Γ' ⊆ Γ`. Replacing `Λ ∪ (Γ \ Γ')` by `(Γ ∪ Λ) \ Γ'` yields an unconditional equivalence.
   - Counterexample: `Papers.lipics_itcs_2023_101.lemma31_forward_counterexample`
   - Sharp repairs: `Papers.lipics_itcs_2023_101.lemma31_isBlockedExtension_iff` and `Papers.lipics_itcs_2023_101.lemma31_isBlockedExtension_iff_of_disjoint`

3. **Lemma 36 (`paper.md:318`, size bound when `C` uses only fresh variables)**: The statement bounds the resolution derivation length of `C` from `Γ` (given `Γ ⊢₁ C`) by `N ≤ |var(Γ)| + 1`. For `Γ = {⊥}` (`|var(Γ)| = 0`) and a nonempty clause `C = {x}` disjoint from `var(Γ)`, deriving `C` requires a weakening step (`N ≥ 2 > 1`). The general sharp bound is `N ≤ |var(Γ) \ var(C)| + 2`, which tightens to the paper's exact `N ≤ |var(Γ)| + 1` whenever `C = ⊥` or `var(C) ∩ var(Γ)` is nonempty — in particular in every no-new-variables call site (`var(C) ⊆ var(Γ)`), including Theorem 40 and Lemma 46.
   - Counterexample: `Papers.lipics_itcs_2023_101.lemma36_counterexample`
   - Sharp repairs: `Papers.lipics_itcs_2023_101.exists_resDeriv_of_upDerivesClause_sharp` and `Papers.lipics_itcs_2023_101.exists_resDeriv_of_upDerivesClause`

4. **Lemma 37 (`paper.md:322`, BC and SBC under subsumption)**: The statement claims that if `Γ ⊆ Δ` and `Γ ⊒ Δ`, then any BC, RAT, or SBC with respect to `Γ` remains a BC, RAT, or SBC with respect to `Δ`. This holds unconditionally for RAT (`lemma37_isRATFor_of_subsumes`, `lemma37_isRAT_of_subsumes`), which is the only case invoked in the paper (Theorem 40 and Lemma 46). For BC and SBC, however, adding a subsumed clause containing `p̄` can break syntactic blocking: for `Γ = {{y}}`, `Δ = {{y}, {¬x, y}}`, and `C = {x}`, we have `Γ ⊆ Δ` and `Γ ⊒ Δ`, and `C` is both BC and SBC with respect to `Γ`, yet neither BC nor SBC with respect to `Δ`.
   - Counterexample: `Papers.lipics_itcs_2023_101.lemma37_bc_sbc_counterexample`
   - Sharp RAT theorem: `Papers.lipics_itcs_2023_101.lemma37_isRATFor_of_subsumes` and `Papers.lipics_itcs_2023_101.lemma37_isRAT_of_subsumes`
