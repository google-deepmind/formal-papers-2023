# An Overview of Recent Developments in 'Big' Boolean Equations (`arXiv:2302.09118`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Ali Muhammad Ali Rushdi, *An Overview of Recent Developments in
'Big' Boolean Equations* (`arXiv:2302.09118v1`), proved unconditionally under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, zero `admit`s, and zero
megatheorem axioms.

## Source & Attribution

- **Title**: *An Overview of Recent Developments in Big Boolean Equations*
- **Author(s)**: Ali Muhammad Ali Rushdi
- **Copyright**: Copyright © 2023 Ali Muhammad Ali Rushdi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.09118 (`arXiv:2302.09118v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Formalization Code License**: Apache License 2.0 (`Apache-2.0`, https://www.apache.org/licenses/LICENSE-2.0) applies to the Lean 4 formalization code and companion documentation, alongside the `CC-BY-4.0` source-paper license and attribution above.
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live under `namespace Papers.arxiv_2302_09118` and are re-exported by
[`Papers/arxiv_2302_09118/`](Papers/arxiv_2302_09118/).

| Module | Contents |
| :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2302_09118/Defs.lean) | Minterm canonical form (`mcf`, `IsBooleanFunc`, `BoolExpr`, Eqs. 7–9), finite atom-counting & generator bounds (`2^k`, `⌈log₂ K⌉`), free Boolean algebra `FreeBoolAlg k` on `Cslib.BooleanFunction k` (Eq. 10), and principal-ideal collapsed algebra `CollapsedAlg c`. |
| [`UnificationAndSuppression.lean`](Papers/arxiv_2302_09118/UnificationAndSuppression.lean) | Equation unification (`unifyEqOne`, `unifyEqZero`, Eqs. 1–3), Brown's variable suppression and duality (`suppressZero`, `suppressOne`, Eqs. 4–5), Jevons's inverse problem and Ledley's three antecedent/consequent problems (Section 2, Fig. 2), and VEKM decomposition & map folding (Section 4). |
| [`ParametricSolutions.lean`](Papers/arxiv_2302_09118/ParametricSolutions.lean) | Atomic discriminant decomposition (Eq. 11), permutative-additive reconstruction (Eq. 30), exact unconditional and conditional solution counting (Eqs. 12–15), orthonormal tag systems and parametric solutions (Eqs. 16–18), and shared vs. independent parameter counts & expansion-tree bounds (Eqs. 19–20, Sections 3.3, 3.5–3.6). |
| [`SubsumptiveSolutions.lean`](Papers/arxiv_2302_09118/SubsumptiveSolutions.lean) | Incompletely-specified / don't-care characterization (Eqs. 27–29), successive disjunctive elimination (Eqs. 21a–21c), basic subsumptive general solution (Eqs. 22a–22b), double-inequality and don't-care subsumptive bounds (Eqs. 23–26), and reproductive parametric conversion (Section 3.4). |
| [`IllustrativeExample.lean`](Papers/arxiv_2302_09118/IllustrativeExample.lean) | Figure 1 collapse (`B₁₆ → B₈`), Goodstein's illustrative equation over `B₂₅₆ → B₁₂₈` (Section 5, Eqs. 31–46, Figs. 3–7), compiling witnesses for minor typographical discrepancies in Eqs. 19, 38b, and 44b, and an unconditional non-degenerate witness on `B₁₂₈`. |

## Upstream Mathlib and Cslib Reuse

The formalization directly builds on canonical upstream types and results rather than redefining
them:

- `Cslib.BitString` and `Cslib.BooleanFunction` (`Cslib.Foundations.Data.BitString`), realizing
  bitstrings `{0, 1}ⁿ` and the free Boolean algebra `FreeBoolAlg k := Cslib.BooleanFunction k`.
- `BooleanAlgebra`, `CompleteAtomicBooleanAlgebra`, `CompleteAtomicBooleanAlgebra.toSetOfIsAtom`,
  `Fintype.toCompleteAtomicBooleanAlgebra`, `IsAtom`, `BooleanSubalgebra`, `symmDiff`, `bihimp`,
  and `Nat.clog` from `Mathlib`.

## Source-to-Lean Correspondence

Section, equation, and figure references below refer to `arXiv:2302.09118v1`. Every declaration
name below lives in `namespace Papers.arxiv_2302_09118`.

| Paper section / equation / figure | Lean declaration(s) |
| :--- | :--- |
| §1: Finite Boolean algebra cardinality & generator bounds | `Atom`, `card_eq_two_pow_card_atoms`, `card_atoms_le_two_pow_of_closure_eq_top`, `exists_generators_card_clog`, `pow_pred_clog_lt_and_le` |
| §1, Fig. 1: `B₁₆ = FB(a, b)` collapse to `B₈`, both requiring `≥ 2` generators | `B16`, `B8`, `card_B16`, `card_atoms_B16`, `card_B8`, `card_atoms_B8`, `no_single_generator_B8` |
| §2, Fig. 2: Jevons's inverse problem & Ledley's Type 1 / 2 / 3 (and sneaky) problems | `jevons_inverse_iff`, `ledley_type1_unique`, `ledley_type2_exists_iff`, `ledley_type3_iff_suppressed_eq`, `ledley_type3_sneaky_iff` |
| §3.1, Eqs. (1a)–(3b): Unification of simultaneous equations & XOR/XNOR duality | `unifyEqOne`, `unifyEqZero`, `unifyEqOne_eq_top_iff`, `unifyEqZero_eq_bot_iff`, `compl_unifyEqOne_eq_unifyEqZero`, `compl_unifyEqZero_eq_unifyEqOne`, `compl_bihimp_eq_symmDiff`, `toDual_symmDiff_eq_bihimp` |
| §3.2, Eqs. (4a)–(5b): Brown's variable suppression (`f(X, Z) = 0`, `g(X, Z) = 1`) | `suppressZero`, `suppressOne`, `suppressZero_eq_bot_iff`, `suppressOne_eq_top_iff`, `compl_suppressOne_eq_suppressZero`, `compl_suppressZero_eq_suppressOne`, `suppressZero_freeBoolAlg_iff`, `suppressOne_freeBoolAlg_iff` |
| §3.3, Eqs. (6)–(10): Minterm canonical form (MCF), Boolean functions, `FB(X₁, …, Xₖ)` | `literal`, `minterm`, `BoolExpr`, `mcf`, `IsBooleanFunc`, `isBooleanFunc_iff_exists_boolExpr`, `FreeBoolAlg`, `freeGen`, `freeAtom`, `minterm_freeGen_eq_freeAtom`, `card_freeBoolAlg`, `liftToFreeBoolAlg`, `liftToFreeBoolAlg_isBooleanFunc` |
| §3.3, Eqs. (11)–(15): Atomic decomposition, appearance counts, unconditional & conditional `N` | `atomIndicator`, `discriminant_eq_sup_atoms`, `atomAppearances`, `atomAppearances_eq_sum`, `consistencyElem`, `solEquivAtomChoice`, `card_solutions_eq_prod`, `collapsedSolEquivAtomChoice`, `card_collapsed_solutions_eq_prod`, `exists_sol_iff_consistencyElem_eq_top` |
| §3.3, Eqs. (16)–(18): Orthonormal tags, parameter count `⌈log₂ nᵢ⌉`, parametric formula | `IsOrthonormalTags`, `not_orthonormal_if_diag_bot`, `minAtomParams`, `auxFunc`, `parametricSol`, `parametricSol_sound`, `parametricSol_surjective`, `partitionTags`, `exists_shared_parametric_solution` |
| §3.3 & §3.5, Eqs. (19)–(20), (30): Shared vs. independent parameter counts `E'`, `E` & listing | `sharedParamCount`, `sharedParamCount_eq_clog_sup`, `sharedParamCount_le_of_parametric_surjective`, `indepParamCount`, `sharedParamCount_le_indepParamCount`, `indepParamCount_le_mul_sharedParamCount`, `indepParamCount_lt_mul_sharedParamCount`, `card_collapsed_solutions_le_two_pow_indep`, `exists_binary_parametric_surjection`, `eq_sup_atomContrib` |
| §3.4, Eqs. (21a)–(22b): Disjunctive elimination & basic subsumptive general solution | `disjElimStep`, `totalEliminant`, `disjElim`, `BasicSubsumptive`, `eq_top_iff_basicSubsumptive`, `exists_sol_iff_totalEliminant_eq_top` |
| §3.4, Eqs. (23a)–(29): Double-inequality & don't-care subsumptive solutions, parametric conversion | `SatisfiesDontCare`, `satisfiesDontCare_bool_iff`, `exists_fun_dontCare_iff`, `SubsumptiveBounds`, `SatisfiesBounds`, `ValidDoubleIneqBounds`, `ValidDontCareBounds`, `validDoubleIneqBounds_iff_dontCare`, `eq_top_iff_satisfiesBounds`, `subsumptiveToParametric`, `subsumptiveToParametric_sound`, `subsumptiveToParametric_reproductive` |
| §4: Algebraic cell-wise operations, VEKM partitions & map folding | `mcf_sup`, `mcf_inf`, `mcf_compl`, `mcf_symmDiff`, `mcf_bihimp`, `card_vekm_partitions`, `vekm_expansion`, `vekm_empty_eq`, `foldSup`, `foldInf`, `foldSup_isBooleanFunc`, `foldInf_isBooleanFunc` |
| §5, Eqs. (31)–(36), Fig. 3: Goodstein's equation, Boole–Shannon expansion, `B₂₅₆ → B₁₂₈`, `N = 3072`, `E' = 2` | `goodsteinF`, `goodsteinG`, `compl_goodsteinF`, `goodsteinG_booleShannon`, `goodsteinG_discriminants`, `goodsteinG_consistency_iff`, `B256`, `B128`, `card_B256`, `card_B128`, `goodsteinG256_atomAppearances`, `goodsteinG256_unconditional_card`, `goodsteinG256_conditional_card`, `goodsteinG256_sharedParamCount` |
| §5.1, Eqs. (37)–(40), Fig. 4: Direct symmetric parametric solution | `symParamX`, `symParamY`, `eq_37a_simplifies_to_38a`, `eq_37b_simplifies_to_38b`, `eq_39_substitution`, `eq_40_substitution`, `symParam_complete_iff`, `eq_38b_middle_typo_counterexample` |
| §5.2, Eqs. (41)–(44), Fig. 5: Subsumptive & asymmetric parametric solutions | `goodsteinSubsumptiveBounds`, `goodsteinSubsumptiveBounds_valid`, `goodsteinSubsumptive_iff`, `asymParam1X`, `asymParam1Y`, `eq_42b_algebra`, `eq_43_substitution`, `asymParam1_complete_iff`, `asymParam2X`, `asymParam2Y`, `eq_44b_algebra`, `eq_44_substitution`, `asymParam2_complete_iff`, `eq_44b_trailing_typo_counterexample` |
| §5.3, Eqs. (45)–(46), Figs. 6–7: 12-binary-parameter permutative-additive solution | `goodsteinG256_indepParamCount`, `eq_19_literal_index_discrepancy`, `goodsteinBinaryParam`, `goodsteinBinaryParam_sound`, `goodsteinBinaryParam_surjective`, `eq_45_particular_solution`, `eq_46_particular_solution`, `nonvacuity_big_boolean_equation` |

## Formalization Notes

During formalization of `arXiv:2302.09118v1`, four localized typographical discrepancies in printed
equations were identified, witnessed under standard Lean axioms, and repaired so that every
downstream theorem holds verbatim:

1. **Orthonormality disjointness index guard in Eq. (17b) (Section 3.3, `arXiv:2302.09118v1`)**:
   Equation (17b) prints $t_{j_1} \wedge t_{j_2} = 0\;\forall j_1, j_2 \in \{1, 2, \ldots, n_i\}$
   without the off-diagonal condition $j_1 \neq j_2$. Taken literally, setting $j_1 = j_2$ forces
   every tag $t_j = 0$, contradicting Eq. (17a) ($\bigvee t_j = 1$) in every nontrivial Boolean
   algebra; this is witnessed by `Papers.arxiv_2302_09118.not_orthonormal_if_diag_bot`. We
   formalize `Papers.arxiv_2302_09118.IsOrthonormalTags` with the standard pairwise-disjointness
   guard `i ≠ j` matching Rushdi's usage in Figs. 4 and 6.
2. **Summation index range in Eq. (19) (Section 3.3, `arXiv:2302.09118v1`)**:
   Equation (19) prints $E = \sum_{i=1}^{k} \lceil \log_2(n_i) \rceil$ (upper bound $k$, the number
   of input variables) rather than summing over all asserted atoms $0 \le i \le K - 1$ with
   $n_i \neq 0$ (where $K = 2^k$). In Section 5.3, where $k = 3$ and $K = 8$ with 7 asserted atoms
   of multiplicities $(4, 3, 4, 2, 4, 2, 4)$, the paper computes $E = 12$; summing over any 3 atoms
   yields at most $6 < 12$, witnessed by
   `Papers.arxiv_2302_09118.eq_19_literal_index_discrepancy`. We formalize
   `Papers.arxiv_2302_09118.indepParamCount` over `assertedAtoms g`, matching both Section 5.3
   (`goodsteinG256_indepParamCount : indepParamCount goodsteinG256 = 12`) and the expansion-tree
   bounds of Section 3.5 (`card_collapsed_solutions_le_two_pow_indep`).
3. **Intermediate simplification term in Eq. (38b) (Section 5.1, `arXiv:2302.09118v1`)**:
   Equation (38b) prints
   $Y = v(\bar{b} c \bar{u} \vee \bar{c}(\bar{u} \vee u)) = v(\bar{a}\bar{u} \vee \bar{c})$, where
   the middle term has $\bar{b}$ instead of $\bar{a}$ (the final formula $v(\bar{a}\bar{u} \vee \bar{c})$
   is correct). Even over `B₁₂₈` where $abc = 0$, the literal middle expression disagrees with
   $v(\bar{a}\bar{u} \vee \bar{c})$, witnessed by
   `Papers.arxiv_2302_09118.eq_38b_middle_typo_counterexample`. The true simplification from
   Eq. (37b) to Eq. (38b) is proved in `Papers.arxiv_2302_09118.eq_37b_simplifies_to_38b`, and
   full soundness/completeness in `symParam_complete_iff`.
4. **Trailing formula in Eq. (44b) (Section 5.2, `arXiv:2302.09118v1`)**:
   Equation (44b) prints $X = u(\bar{c} \vee \bar{b}\bar{Y}) = u(\bar{c} \vee \bar{b}\bar{v} \vee a\bar{b}) = v(\bar{c} \vee \bar{a}\bar{u} \vee \bar{a}b)$,
   where the trailing equality repeats Eq. (42b) for $Y$. Over `B₁₂₈` with $abc = 0$,
   $u(\bar{c} \vee \bar{b}\bar{v} \vee a\bar{b}) \neq v(\bar{c} \vee \bar{a}\bar{u} \vee \bar{a}b)$,
   witnessed by `Papers.arxiv_2302_09118.eq_44b_trailing_typo_counterexample`. Using the valid
   expression `asymParam2X a b c u v`, `eq_44b_algebra`, `eq_44_substitution`, and
   `asymParam2_complete_iff` prove exact algebraic simplification, substitution, and completeness.

Minor typesetting artifacts in non-theorem prose/tables (e.g., `g₁(X) = ... = 0` for `= 1` in the
Section 5.2 / Fig. 5 discussion, repeated `ā b c̄` in Eq. (45), and Fig. 6 cell typos in
Section 5.3) are resolved silently in the corresponding formalizations. Unconditional
non-degenerate satisfiability of the full hypothesis stack on the non-free 128-element Boolean
algebra `B₁₂₈` is witnessed by `Papers.arxiv_2302_09118.nonvacuity_big_boolean_equation`.
