# Formalization of *New Hindman spaces* (`arxiv-2308.14396`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of:

> Rafał Filipów, Krzysztof Kowitz, Adam Kwela, and Jacek Tryba, *New Hindman spaces*, `arXiv:2308.14396v1`.

## Source & Attribution

- **Title**: *New Hindman spaces*
- **Author(s)**: Rafał Filipów, Krzysztof Kowitz, Adam Kwela, and Jacek Tryba
- **Source**: [https://arxiv.org/abs/2308.14396v1](https://arxiv.org/abs/2308.14396v1) (version `v1`, 2023-08-28); DOI: [10.1090/proc/15720](https://doi.org/10.1090/proc/15720); Journal reference: Proc. Amer. Math. Soc. 150 (2022), 891-902
- **Copyright**: Copyright © 2023 Rafa{\l} Filip\'ow, Krzysztof Kowitz, Adam Kwela, Jacek Tryba (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2308_14396/` and `Papers/arxiv-2308.14396/**/*.lean`) and accompanying `README.md` is a modified, adapted work generated autonomously by AI from the source preprint: informal definitions, lemmas, and theorems were translated into Lean 4 declarations with machine-checked proofs (and any formalization discrepancies recorded in `## Formalization Notes`). Nothing in this formalization implies endorsement by, or affiliation with, the original authors or copyright holders.

## Conditional Hypotheses

- **Continuum Hypothesis (`Cardinal.ContinuumHypothesis`)**: Following the source paper explicitly, the transfinite $\omega_1$-construction (Theorem 2.5) and its `CH` corollaries — Corollary 2.8 (where under `(hCH : Cardinal.ContinuumHypothesis)` `Papers.arxiv_2308_14396.exists_isHindmanSpace_not_isIdealSpace_iff_not_isKatetovLE` gives `(∃ X, IsHindmanSpace X ∧ ¬ IsIdealSpace I X) ↔ ¬ IsKatetovLE I hindmanIdeal`), Jones's `CH` reduction (`Papers.arxiv_2308_14396.exists_isHindmanSpace_not_isVanDerWaerdenSpace_iff_not_isKatetovLE`), and Theorem 3.2(2) answering Flašková's question — take the explicit hypothesis `(hCH : Cardinal.ContinuumHypothesis)` from `PaperLib.SetTheory.BanachBiorthogonalConsistency.MartinsAxiom` (`Cardinal.continuum.{0} = Cardinal.aleph 1`).
- **Unconditional results (standard Lean axioms)**: All other results in the paper are proved unconditionally under standard Lean axioms without `Cardinal.ContinuumHypothesis`:
  - Proposition 1.1 (`Papers.arxiv_2308_14396.IsMrowkaSpace.not_isHindmanSpace`)
  - Proposition 2.1 (`Papers.arxiv_2308_14396.hasUniqueSeqLimits_iff_hasUniqueIPLimits`)
  - Lemmas 2.2–2.4 (`Infinite.exists_subset_isVerySparseFS`, `IsVerySparseFS.exists_infinite_finiteSums_sdiff_subset`, `Infinite.exists_infinite_finiteSums_disjoint`)
  - Proposition 2.6 (`IsHindmanSpace.isIdealSpace_of_isPPlusIdeal`, `IsHindmanSpace.isIdealSpace_of_isFSigmaIdeal`)
  - Example 2.7 (`Papers.arxiv_2308_14396.folkmanIdeal`, `Papers.arxiv_2308_14396.IsHindmanSpace.isIdealSpace_folkmanIdeal`)
  - Object-level implications for Corollary 2.8 (`not_isKatetovLE_of_isHindmanSpace_not_isIdealSpace` proving `IsHindmanSpace X ∧ ¬ IsIdealSpace I X → ¬ IsKatetovLE I hindmanIdeal`, and `exists_isHindmanSpace_not_isIdealSpace` giving `(1) → (2)`)
  - Lemma 3.1 (`Papers.arxiv_2308_14396.IsVerySparseFS.exists_finiteSums_sdiff_subset`)
  - Theorem 3.2(1) ($\mathcal{I}_{1/n} \not\le_K \mathcal{H}$, `Papers.arxiv_2308_14396.not_isKatetovLE_summableIdeal_hindmanIdeal`)

## Module Structure & Source Correspondence

All paper-specific declarations live inside `namespace Papers.arxiv_2308_14396`.

| Module | Main Contents | Source Location (`paper.tex`) |
|:--- |:--- |:--- |
| `Papers/arxiv-2308.14396/Ideals.lean` | `IsFreeIdeal`, `IsKatetovLE`, `IsPPlusIdeal`, `IsFSigmaIdeal`, `IsFSigmaIdeal.isPPlusIdeal`, `summableIdeal` ($\mathcal{I}_{1/n}$), `vanDerWaerdenIdeal` ($\mathcal{W}$), `IsIdealSpace`, `IsVanDerWaerdenSpace`, `HasUniqueSeqLimits` | Intro (lines 180–212), Proposition 2.6 prerequisites (lines 579–590) |
| `Papers/arxiv-2308.14396/SparseSums.lean` | `finiteSums` ($\mathrm{FS}(D)$), `IsIPSet`, `IsSparseFS`, `IsVerySparseFS`, `Infinite.exists_subset_isVerySparseFS`, `IsVerySparseFS.exists_infinite_finiteSums_sdiff_subset`, `Infinite.exists_infinite_finiteSums_disjoint`, `IsVerySparseFS.exists_finiteSums_sdiff_subset`, `IsIPSet.exists_homogeneity_map`, `exists_fin_disjoint_finsets_mono` | Intro (line 194), Lemma 2.2 (lines 351–375), Lemma 2.3 (lines 377–391), Lemma 2.4 (lines 393–400), homogeneity (line 431), Example 2.7 block sums (line 596), Lemma 3.1 (lines 630–642) |
| `Papers/arxiv-2308.14396/HindmanSpaces.lean` | `hindmanIdeal` ($\mathcal{H}$), `ipFilter`, `TendstoIP`, `TendstoIPSeq`, `IsHindmanSpace`, `HasUniqueIPLimits`, `hasUniqueSeqLimits_iff_hasUniqueIPLimits`, `IsMrowkaSpace`, `not_isHindmanSpace_onePoint_psiSpace`, `IsMrowkaSpace.not_isHindmanSpace`, `IsHindmanSpace.isIdealSpace_of_isPPlusIdeal`, `IsHindmanSpace.isIdealSpace_of_isFSigmaIdeal`, `folkmanIdeal` ($\mathcal{F}$) | Intro (lines 194–206), Proposition 1.1 (lines 237–310), Proposition 2.1 (lines 324–348), Proposition 2.6 (lines 581–593), Example 2.7 (lines 595–600) |
| `Papers/arxiv-2308.14396/KatetovConstruction.lean` | `exists_t1Space_separableSpace_isHindmanSpace_not_isIdealSpace`, `exists_isHindmanSpace_not_isIdealSpace`, `not_isKatetovLE_of_isHindmanSpace_not_isIdealSpace`, `exists_isHindmanSpace_not_isIdealSpace_iff_not_isKatetovLE`, `not_isKatetovLE_vanDerWaerdenIdeal_of_isHindmanSpace`, `exists_isHindmanSpace_not_isVanDerWaerdenSpace_iff_not_isKatetovLE` | Abstract item 1 (lines 156–158), Theorem 2.5 (lines 406–575), Corollary 2.8 & Jones's question (lines 605–619) |
| `Papers/arxiv-2308.14396/SummableHindman.lean` | `not_isKatetovLE_summableIdeal_hindmanIdeal`, `not_exists_preimage_mem_hindmanIdeal_of_mem_summableIdeal`, `not_summableIdeal_le_hindmanIdeal`, `exists_isFSigmaIdeal_not_isKatetovLE_hindmanIdeal`, `exists_t1_separable_isHindmanSpace_not_summableIdeal`, `exists_isHindmanSpace_not_summableIdeal` | Abstract item 2 (lines 159–160), Theorem 3.2(1)–(2) (lines 625–833) |
| `Papers/arxiv_2308_14396/` | Umbrella module re-exporting all five modules | Whole paper |

## Formalization Notes

No substantive mathematical divergences from the source preprint (`arXiv:2308.14396v1`):

- **Corollary 2.8(3) (metatheoretic consistency)**: Condition `(3)` of Corollary 2.8 ("it is consistent that there is a Hindman space which is not an $\mathcal{I}$-space") is metatheoretic and therefore cannot be stated directly as a single object-level Lean proposition; the object-level implications `not_isKatetovLE_of_isHindmanSpace_not_isIdealSpace` and `exists_isHindmanSpace_not_isIdealSpace_iff_not_isKatetovLE` (under `Cardinal.ContinuumHypothesis`) capture all object-level content, while `(3) → (1)` follows metatheoretically via Shoenfield $\Sigma^1_2$ absoluteness.
- **Ideals on `ℕ`**: Following the paper's convention (`\I` is an ideal on $\omega$), `IsFreeIdeal` bundles properness and containment of all finite subsets of `ℕ`, and `summableIdeal` ($\mathcal{I}_{1/n}$) uses `1 / ((n : ℝ) + 1)` on `n : ℕ`.
