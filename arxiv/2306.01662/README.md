# A fixed point theorem for COFEs (`arXiv:2306.01662`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 (`v4.36.0`) formalization of Stephen Dolan, *A fixed point theorem for COFEs* (`arXiv:2306.01662`), proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *A fixed point theorem for COFEs*
- **Author(s)**: Stephen Dolan
- **Copyright**: Copyright © 2023 Stephen Dolan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.01662 (`arXiv:2306.01662v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live inside `namespace Papers.arxiv_2306_01662` under `Papers/arxiv_2306_01662/`:

- `Papers/arxiv_2306_01662/Defs.lean`: ordered families of equivalences (`OFE`), coherent sequences (`OFE.IsCoherent`), OFE limits (`OFE.IsLimit`) and uniqueness (`OFE.IsLimit.unique`), OFE Cauchy sequences and convergence (`OFE.IsCauchy`, `OFE.ConvergesTo`), complete OFEs (`COFE`), contractive maps (`IsContractive`), and maps contractive on fixed points (`IsContractiveOnFixedPoints`).
- `Papers/arxiv_2306_01662/Metric.lean`: the 1-bounded bisected ultrametric distance `ofeDist` and `AsMetric` wrapper (`MetricSpace`, `IsUltrametricDist`, `CompleteSpace`), the converse construction `OFE.ofBisectedUltrametric`, equivalence of coherent completeness with Cauchy completeness and Mathlib's `CompleteSpace`, equivalence of `IsContractive` with Mathlib's `ContractingWith (1 / 2)`, and the ultrametric characterization of `IsContractiveOnFixedPoints`.
- `Papers/arxiv_2306_01662/FixedPoint.lean`: the paper's constructive three-step proof of Dolan's fixed-point theorem (`exists_unique_fixedPt_of_isContractiveOnFixedPoints`), the Di Gianantonio–Miculan / Banach fixed-point theorem for COFEs (`exists_unique_fixedPt_of_isContractive`), and agreement with Mathlib's `ContractingWith.fixedPoint`.
- `Papers/arxiv_2306_01662/Example.lean`: the prefix-agreement COFE on `ℕ → α`, the Krstić–Matthews operator `krsticMatthewsOp`, proof that it is not contractive, the partial fixed-point lemma (`krsticMatthewsOp_partialFixedPt_eq_zero`), proof that it is contractive on fixed points with unique fixed point `fun _ ↦ 0`, strict separation of contractivity on fixed points from contractivity, and concrete non-degenerate witnesses.

## Correspondence with the Source Paper

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2306_01662.*`) |
| :--- | :--- |
| Section 2, OFE & COFE (`L268-282`) | `OFE`, `OFE.IsCoherent`, `OFE.IsLimit`, `OFE.IsLimit.unique`, `COFE`, `COFE.existsUnique_isLimit` |
| Section 2, OFEs as 1-bounded bisected ultrametric spaces (`L284-296`) | `ofeDist`, `ofeDist_le_one`, `ofeDist_bisected`, `ofeDist_triangle_max`, `AsMetric.instMetricSpace`, `AsMetric.instIsUltrametricDist`, `OFE.ofBisectedUltrametric`, `ofeDist_ofBisectedUltrametric` |
| Section 2, Cauchy vs. coherent completeness (`L298-312`) | `OFE.IsCauchy`, `OFE.ConvergesTo`, `OFE.IsCoherent.isCauchy`, `OFE.IsCauchy.exists_coherent_subseq`, `OFE.IsLimit.convergesTo`, `OFE.IsCoherent.isLimit_of_convergesTo`, `OFE.IsCauchy.convergesTo_of_subseq_isLimit`, `OFE.cauchyComplete_iff_coherentComplete`, `isOfeCauchy_iff_cauchySeq`, `ofeConvergesTo_iff_tendsto`, `completeSpace_asMetric_iff_coherentComplete`, `AsMetric.instCompleteSpace` |
| Section 2, Contractive functions & Banach theorem (`L316-332`) | `IsContractive`, `isContractive_iff_contractingWith`, `exists_unique_fixedPt_of_isContractive`, `fixedPt_eq_banach_fixedPoint` |
| Section 3, Contractive on fixed points (`L336-345`) | `IsContractiveOnFixedPoints`, `isContractiveOnFixedPoints_iff_partialFixedPoints`, `IsContractive.isContractiveOnFixedPoints`, `exists_isContractiveOnFixedPoints_not_isContractive` |
| Section 3, Theorem (, cf. Fisher, `L346-371`) | `IsContractiveOnFixedPoints.partialFixedPt_succ`, `IsContractiveOnFixedPoints.isCoherent_iterate`, `IsContractiveOnFixedPoints.isFixedPt_of_isLimit_iterate`, `IsContractiveOnFixedPoints.fixedPt_unique`, `exists_unique_fixedPt_of_isContractiveOnFixedPoints` |
| Section 4, Prefix COFE & Krstić–Matthews operator (`L374-410`) | `instCOFENatFun`, `natFun_equiv_iff`, `krsticMatthewsOp`, `not_isContractive_krsticMatthewsOp`, `krsticMatthewsOp_partialFixedPt_eq_zero`, `isContractiveOnFixedPoints_krsticMatthewsOp`, `krsticMatthewsOp_unique_fixedPt` |
| Section 5, Ultrametric relation to Fisher's condition (`L411-424`) | `isContractiveOnFixedPoints_iff_ofeDist` |

## Formalization Notes

- Every definition, lemma, theorem, and example in `main.tex` (`arXiv:2306.01662`) formalizes directly as stated, with no source discrepancies.
- To avoid global typeclass diamonds with existing `MetricSpace` instances (such as on `ℕ → ℕ`), the induced 1-bounded bisected ultrametric space is packaged on the one-field wrapper `AsMetric A` while `ofeDist` is also exposed directly on `A`.
- The `COFE` class takes completeness in `Prop` (`∀ x, OFE.IsCoherent x → ∃ a, OFE.IsLimit x a`), matching both the paper's prose definition and Mathlib's `CompleteSpace` convention; in particular, the three-step fixed-point proof in `FixedPoint.lean` requires no classical choice.
