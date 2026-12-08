# On Relaxations of the Max $k$-Cut Problem Formulations (`arXiv:2308.01361v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical definitions, formulations, remarks,
lemmas, theorems, and corollaries of *On relaxations of the max $k$-cut problem formulations*
(`arXiv:2308.01361v1`).

## Source & Attribution

- **Title**: *On relaxations of the max $k$-cut problem formulations*
- **Authors**: Ramin Fakhimi, Hamidreza Validi, Illya V. Hicks, Tamás Terlaky, Luis F. Zuluaga
- **Copyright**: Copyright © 2023 Ramin Fakhimi, Hamidreza Validi, Illya V. Hicks, Tamás Terlaky,
  Luis F. Zuluaga (retained under the license below).
- **Source**: https://arxiv.org/abs/2308.01361v1 (`arXiv:2308.01361v1`, submitted 2023-08-02;
  compiled source in `article.tex`).
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  https://creativecommons.org/licenses/by/4.0/ (full legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: The original work is provided on an "as-is" basis, without
  warranties or conditions of any kind, as set forth in Section 5 of CC BY 4.0
  (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2308_01361/` and
  `Papers/arxiv_2308_01361/*.lean`) and companion markdown files (`README.md`)
  constitute an AI-generated formalization adapted from the source preprint by translating its
  mathematical definitions, statements, and proofs into Lean 4. No endorsement by, or affiliation
  with, the original authors or copyright holders is implied.

## Scope

- **Formalized scope**: Every mathematical formulation, remark, lemma, theorem, and corollary in
  Sections 1–3 of `arXiv:2308.01361v1` is formalized on canonical `Mathlib` carriers
  (`SimpleGraph V`, `Sym2 V`, `Finset V`, `Matrix V V ℝ`, and `Matrix.PosSemidef`) inside
  `namespace Papers.«arxiv_2308_01361».SimpleGraph.MaxKCut`, exported via
  [`Papers/arxiv_2308_01361/`](Papers/arxiv_2308_01361/).
  Section 4 (*Computational Experiments*, lines 937–1043) reports empirical solver benchmarks using
  Gurobi 10.0.0 and MOSEK 10.0.27 on 97 test instances and contains no formal mathematical
  statements.
- **Standing conventions**: Throughout the preprint, $k \ge 2$ (`2 ≤ k`) is the standing partition
  bound, and the strict inclusion $\mathcal{R}^y_{\mathrm{BQO}} \subset \mathcal{R}_{\mathrm{V\text{-}MILO}}$
  in Section 3.1 (whose variables $y \in \mathbb{R}^m$ are indexed by edges $m = \lvert E\rvert$)
  holds precisely when the graph has at least one edge (`G.edgeSet.Nonempty`, characterized in
  `bqoYRelaxation_ssubset_vmiloRelaxation_iff`), while the weak inclusion
  `bqoYRelaxation G k ⊆ vmiloRelaxation G k` holds unconditionally for all simple graphs.
- **Formalization notes**: `None.` (see `## Formalization Notes`).

## Formalization Notes

None. All definitions, formulations, remarks, lemmas, theorems, and corollaries in Sections 1–3 of
`arXiv:2308.01361v1` are formalized faithfully under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Section-to-Module Mapping

| Module | Source section (`article.tex`) | Main Lean declarations |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2308_01361/Defs.lean) | Section 2 (formulations (1)–(5), Remark 1) & Section 3 (lifted sets, Remark 2) | `OffDiagSym2`, `maxKCutWeight`, `bqoFeasible`, `bqoObj`, `vmiloFeasible`, `vmiloObj`, `emiloFeasible`, `emiloObj`, `misdoIFeasible`, `misdoIObj`, `misdoIIFeasible`, `misdoIIObj`, `misdoEquiv`, `mem_misdoIIFeasible_misdoIToII_iff`, `misdoIIObj_misdoIToII`, `bqoRelaxation`, `bqoYRelaxation`, `snd_mem_Icc_of_mem_bqoYRelaxation`, `vmiloRelaxation`, `bqoZPairRelaxation`, `emiloRelaxation`, `bqoZLift`, `misdoIRelaxation`, `bqoZBarLift`, `misdoIIRelaxation` |
| [`BQORelaxation.lean`](Papers/arxiv_2308_01361/BQORelaxation.lean) | Section 2 (Carlson–Nemhauser rounding & Theorem 1) | `bqoObj_bqoUpdateRow`, `exists_bqoFeasible_bqoObj_ge_of_mem_bqoRelaxation`, `exists_bqoFeasible_isMaxOn_and_bqoObj_eq_of_isMaxOn_bqoRelaxation`, `isMaxOn_bqoRelaxation_of_isMaxOn_bqoFeasible`, `mem_bqoRelaxation_and_isMaxOn_of_mem_bqoFeasible`, `isGreatest_bqoObj_bqoRelaxation_iff_bqoFeasible`, `sSup_image_bqoObj_bqoFeasible_eq_bqoRelaxation` |
| [`LinearRelaxations.lean`](Papers/arxiv_2308_01361/LinearRelaxations.lean) | Section 3.1 (Lemma 1, Theorem 2, Remark 3) & Section 3.2 (Theorem 3) | `pairProdSum`, `one_sub_sum_add_pairProdSum_nonneg`, `bilinear_valid_inequality`, `bqoYRelaxation_subset_vmiloRelaxation`, `bqoYRelaxation_ssubset_vmiloRelaxation`, `bqoYRelaxation_ssubset_vmiloRelaxation_iff`, `isGreatest_vmiloObj_vmiloRelaxation`, `sSup_image_vmiloObj_vmiloRelaxation`, `snd_image_bqoZPairRelaxation_subset_emiloRelaxation`, `snd_image_bqoZPairRelaxation_ssubset_emiloRelaxation`, `snd_image_bqoZPairRelaxation_eq_emiloRelaxation_fin_two` |
| [`SemidefiniteRelaxations.lean`](Papers/arxiv_2308_01361/SemidefiniteRelaxations.lean) | Section 3.3 (Theorem 4 & Corollary 1) | `mul_sum_sq_sub_sq_sum_eq_sum_offDiagSym2`, `snd_image_bqoZLift_subset_misdoIRelaxation`, `allOnesMatrix_le_smul_iff`, `snd_image_bqoZBarLift_subset_misdoIIRelaxation`, `misdoIIObj_bqoZBarMatrix`, `snd_image_bqoZLift_ssubset_misdoIRelaxation_fin3_two`, `snd_image_bqoZBarLift_ssubset_misdoIIRelaxation_fin3_two` |
| [`ObjectiveBounds.lean`](Papers/arxiv_2308_01361/ObjectiveBounds.lean) | Sections 1–3 synthesis (relaxation upper-bound hierarchy & strict separation) | `sSup_bqoRelaxation_le_sSup_vmiloRelaxation`, `sSup_bqoRelaxation_le_sSup_emiloRelaxation`, `sSup_bqoRelaxation_le_sSup_misdoIRelaxation`, `sSup_bqoRelaxation_le_sSup_misdoIIRelaxation`, `sSup_misdoIIRelaxation_eq_sSup_misdoIRelaxation`, `strict_relaxation_hierarchy_top_fin5_two`, `strict_relaxation_separation_top_fin3_two` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system PaperLib
lake exe axioms --module Papers.arxiv_2308_01361
```
