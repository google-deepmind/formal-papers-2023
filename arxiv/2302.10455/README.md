# A Deforestation of Reducts: Refocusing (`arXiv:2302.10455`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Olivier Danvy, *"A Deforestation of Reducts: Refocusing"*
(`arXiv:2302.10455`), verified under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

## Source & Attribution

- **Title**: *A Deforestation of Reducts: Refocusing*
- **Author(s)**: Olivier Danvy
- **Copyright**: Copyright © 2023 Olivier Danvy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.10455 (`arXiv:2302.10455v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

The paper develops a derivation of leftmost-innermost Structural Operational Semantics (SOS)
for a language of arithmetic expressions over natural numbers with addition, subtraction, and
numerical-underflow errors, moving stepwise from direct style through continuation-passing and
context-based representations to a simple inductive proof of the refocusing theorem connecting
reduction-based and reduction-free normalization.

All declarations live in `namespace Papers.arxiv_2302_10455` and are re-exported by
`Papers/arxiv_2302_10455/`.

## Module Structure

| Module | Paper Section(s) | Key Definitions and Theorems |
| :--- | :--- | :--- |
| `Papers/arxiv_2302_10455/Syntax.lean` | Sections 1–2 | `Operator`, `Term`, `Value`, `PotentialRedex`, `ContractumOrError`, `contract`, `Result`, `ValueOrTermOrStuck`, `termOfValue`, `termOfPotentialRedex`, `reduceD`, `reduceDAlt`, `reduceD_eq_reduceDAlt`, `numOperators_reduceD_term`, `normalizeD`, `normalizeD_terminates` |
| `Papers/arxiv_2302_10455/ContinuationSOS.lean` | Sections 3–5 | `reduce3C'`, `reduce3C`, `reduceD_eq_reduce3C`, `ValueOrTerm`, `reduce2C'`, `reduce2C`, `reduceD_eq_reduce2C`, `ValueOrDecompositionCC`, `decomposeTermCC`, `decomposeCC`, `thereAndBackCC_value`, `thereAndBackCC_decomp`, `reduceCC`, `reduceD_eq_value_decomposeTermCC`, `reduceD_eq_term_decomposeTermCC`, `reduceD_eq_stuck_decomposeTermCC`, `reduceD_eq_reduceCC`, `normalizeCC`, `normalizeD_eq_normalizeCC`, `iterateCCRB`, `normalizeCCRB`, `normalizeD_eq_normalizeCCRB`, `iterateCCRF`, `normalizeCCRF` |
| `Papers/arxiv_2302_10455/ContextSOS.lean` | Section 7 | `ControlFrame`, `Context`, `recomposeIO`, `recomposeOI`, `recomposeIO_eq_recomposeOI_reverse`, `ValueOrDecompositionOI`, `decomposeOI`, `decomposeCK_eq_decomp_iff_decomposeOI`, `ValueOrDecompositionCK`, `decomposeTermCK`, `decomposeCK`, `thereAndBackCK_value`, `thereAndBackCK_decomp`, `Corr`, `Corr.unique`, `decomposeCK_yields_corr`, `reduceCK`, `reduceD_eq_reduceCK`, `iterateCKRB`, `normalizeCKRB`, `normalizeD_eq_normalizeCKRB`, `iterateCKRF`, `normalizeCKRF` |
| `Papers/arxiv_2302_10455/Refocusing.lean` | Sections 8, 5.4, 1.2, 10.1 | `refocusing_corr`, `refocusing_aux`, `refocusing`, `iterateCKRB_eq_iterateCKRF_of_corr`, `iterateCKRB_eq_iterateCKRF`, `normalizeCKRB_eq_normalizeCKRF`, `normalizeD_eq_normalizeCKRF`, `ValueOrDecompositionCK.toCC`, `refocusing_cc`, `iterateCCRB_eq_iterateCCRF`, `normalizeCCRB_eq_normalizeCCRF`, `normalizeD_eq_normalizeCCRF`, `example1_reduction_sequence`, `example2_reduction_sequence`, `refocusing_aux_nonvacuity` |
| `Papers/arxiv_2302_10455/Defunctionalization.lean` | Appendix A, Section 3 | `valueOrTermOrStuckEquivSum`, `valueOrTermOrStuckArrowEquiv` (via `Mathlib`'s `Equiv.sumArrowEquivProdArrow`), `TermArrowTerm`, `applyTermArrowTerm`, `ValueOrDecompositionCCDef`, `decomposeTermCCDef`, `decomposeCCDef`, `reduceCCDef`, `termArrowTermEquivContext`, `applyTermArrowTerm_eq_recomposeIO`, `reduceD_eq_reduceCCDef` |
| `Papers/arxiv_2302_10455/` | Top-level export | Re-exports all five modules above |

## Correspondence with Source Claims

| Paper Item (`main.tex`) | Lean Declaration |
| :--- | :--- |
| Section 2 (`NORMALIZE_D_TERMINATES`, line 824) | `Papers.arxiv_2302_10455.normalizeD_terminates` |
| Section 2 (`reduce_d` variation, lines 804–807) | `Papers.arxiv_2302_10455.reduceD_eq_reduceDAlt` |
| Section 3 (`REDUCE_D_AND_REDUCE3_C_ARE_EQUIVALENT`, line 936) | `Papers.arxiv_2302_10455.reduceD_eq_reduce3C` |
| Section 3 (continuation splitting, lines 948–949) | `Papers.arxiv_2302_10455.valueOrTermOrStuckArrowEquiv` |
| Section 4 (`REDUCE_D_AND_REDUCE2_C_ARE_EQUIVALENT`, line 1072) | `Papers.arxiv_2302_10455.reduceD_eq_reduce2C` |
| Section 5.1 (`THERE_AND_BACK_KK`, line 1134) | `Papers.arxiv_2302_10455.thereAndBackCC_value`, `thereAndBackCC_decomp` |
| Section 5.2 (`ABOUT_REDUCE_D_AND_DECOMPOSE_TERM_KK_*`, lines 1163–1185) | `Papers.arxiv_2302_10455.reduceD_eq_value_decomposeTermCC`, `reduceD_eq_term_decomposeTermCC`, `reduceD_eq_stuck_decomposeTermCC` |
| Section 5.2 (`REDUCE_D_AND_REDUCE_KK_ARE_EQUIVALENT`, line 1194) | `Papers.arxiv_2302_10455.reduceD_eq_reduceCC` |
| Section 5.2 (`NORMALIZE_D_AND_NORMALIZE_KK_ARE_EQUIVALENT`, line 1198) | `Papers.arxiv_2302_10455.normalizeD_eq_normalizeCC` |
| Section 5.3 (`NORMALIZE_D_AND_NORMALIZE_KK_RB_ARE_EQUIVALENT`, line 1228) | `Papers.arxiv_2302_10455.normalizeD_eq_normalizeCCRB` |
| Section 5.4 (`ITERATE_KK_RB_AND_ITERATE_KK_RF_ARE_EQUIVALENT`, line 1254) | `Papers.arxiv_2302_10455.iterateCCRB_eq_iterateCCRF`, `normalizeCCRB_eq_normalizeCCRF` |
| Section 5.4 (`WANTED`, line 1258) | `Papers.arxiv_2302_10455.refocusing_cc` |
| Section 7.2 (`ABOUT_RECOMPOSING_IO_AND_RECOMPOSING_OI`, line 1408) | `Papers.arxiv_2302_10455.recomposeIO_eq_recomposeOI_reverse`, `recomposeOI_eq_recomposeIO_reverse` |
| Section 7.2 (recursive outside-in decomposition, lines 1414–1430) | `Papers.arxiv_2302_10455.decomposeCK_eq_value_iff_decomposeOI`, `decomposeCK_eq_decomp_iff_decomposeOI` |
| Section 7.3 (`THERE_AND_BACK_KC`, line 1457) | `Papers.arxiv_2302_10455.thereAndBackCK_value`, `thereAndBackCK_decomp` |
| Section 7.3 (`DECOMPOSE_KC_YIELDS_CORR`, line 1467) | `Papers.arxiv_2302_10455.decomposeCK_yields_corr` |
| Section 7.4 (`REDUCE_D_AND_REDUCE_KC_ARE_EQUIVALENT`, line 1517) | `Papers.arxiv_2302_10455.reduceD_eq_reduceCK` |
| Section 7.5 (`NORMALIZE_D_AND_NORMALIZE_KC_RB_ARE_EQUIVALENT`, line 1537) | `Papers.arxiv_2302_10455.normalizeD_eq_normalizeCKRB` |
| Section 7.6 & 8 (`ITERATE_KC_RB_AND_ITERATE_KC_RF_ARE_EQUIVALENT`, lines 1567, 1645–1647) | `Papers.arxiv_2302_10455.iterateCKRB_eq_iterateCKRF`, `normalizeCKRB_eq_normalizeCKRF`, `normalizeD_eq_normalizeCKRF` |
| Section 8 (`REFOCUSING_AUX`, lines 1621–1636) | `Papers.arxiv_2302_10455.refocusing_aux` |
| Section 8 (`REFOCUSING` / `REFOCUSING_WITH_A_STRIPPED_PROOF`, lines 1589, 1643) | `Papers.arxiv_2302_10455.refocusing` |
| Appendix A (`REDUCE_D_AND_REDUCE_CC_DEF_ARE_EQUIVALENT`, line 2397) | `Papers.arxiv_2302_10455.reduceD_eq_reduceCCDef` |
| Appendix A (`term_arrow_term ≃ Context`, lines 636–637, 2399–2405) | `Papers.arxiv_2302_10455.termArrowTermEquivContext`, `applyTermArrowTerm_eq_recomposeIO` |
