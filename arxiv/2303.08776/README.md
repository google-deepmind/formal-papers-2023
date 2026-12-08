# Cooperative coloring of matroids (`arXiv:2303.08776v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Cooperative coloring of matroids** by Tomasz Bartnicki, Sebastian
Czerwiński, Jarosław Grytczuk, and Zofia Miechowicz (`arXiv:2303.08776v1`).

## Formalization Notes

- **Authors**: Tomasz Bartnicki, Sebastian Czerwiński, Jarosław Grytczuk, Zofia Miechowicz
- **Source**: `arXiv:2303.08776v1` (https://arxiv.org/abs/2303.08776)

None.

## Source & Attribution

- **Title**: *Cooperative coloring of matroids*
- **Author(s)**: Tomasz Bartnicki, Sebastian Czerwiński, Jarosław Grytczuk, Zofia Miechowicz
- **Copyright**: Copyright © 2023 Tomasz Bartnicki, Sebastian Czerwiński, Jarosław Grytczuk, Zofia Miechowicz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.08776 (`arXiv:2303.08776v1`, `arXiv:2303.08776v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All proved theorems, corollaries, examples, and cited background results (including Edmonds'
matroid partitioning formula, Seymour's matroid choosability theorem, Lasoń's 2014 theorem on
indicated coloring of matroids, Lasoń's 2017 theorem on `2`-coverings in the matroid coloring game,
and Lasoń and Lubawski's 2017 theorem on online painting of a single `k`-colorable matroid) are
established strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`),
with zero external megatheorems.

In Section 3 (`Open problems`), the open online cooperative painting problem for systems of `t ≥ k`
finite `k`-colorable matroids (`\label{Conjecture Online}` in light of the `t`-matroid definition in
Section 3) is represented as the `Prop` predicate `Matroid.CooperativePaintingConjecture`
(and carrier-polymorphic `Matroid.CooperativePaintingConjectureFor`). Both special cases highlighted
in Section 3 — the equal-count specialization `t = k` (`hasCooperativePainting_fin_eq_of_colorable`)
and the identical-matroid specialization `M₁ = ⋯ = Mₜ = M` for all `t ≥ k`
(`hasCooperativePainting_const_of_colorable`, `hasCooperativePainting_of_eq_const`) — are proved
unconditionally under standard Lean axioms.

## Module Structure

### Shared `PaperLib` Modules

- `PaperLib/Combinatorics/Matroid/Coloring.lean`: matroid coloring extensions
  (`Matroid.colorable_iff_exists_pairwiseDisjoint_indep`, `Matroid.Colorable.restrict`), Edmonds'
  rank criterion and min–max ceiling formula, Seymour's single-matroid list-coloring theorem
  (`Matroid.Colorable.isChoosable`, `Matroid.listChromaticNumber_eq_chromaticNumber`) on the
  canonical carriers in `PaperLib/Combinatorics/MatroidColoring/ListColoring.lean`, the
  cooperative coloring predicate (`Matroid.IsCooperativeColoring`, `Matroid.HasCooperativeColoring`),
  and graph arboricity bridges to graphic cycle matroids (`SimpleGraph.EdgeForestColorable`,
  `SimpleGraph.chromaticNumber_cycleMatroid_eq_arboricity`) on `SimpleGraph.arboricity` from
  `PaperLib/Combinatorics/ForestArboricity/Basic.lean`.
- `PaperLib/Combinatorics/Matroid/ColoringGame.lean`: two-player sequential coloring games on
  matroid systems (`Matroid.HasCooperativeIndicatedColoring`,
  `Matroid.HasCooperativeGameColoring`), equivalence with explicit history-dependent strategies,
  Lasoń's 2014 theorem (`Matroid.hasCooperativeIndicatedColoring_iff_hasCooperativeColoring`),
  Lasoń's 2017 `2`-covering theorem (`Matroid.hasCooperativeGameColoring_of_two_cover`), and a
  `4`-element sharpness counterexample separating cooperative game coloring from cooperative and
  indicated coloring.
- `PaperLib/Combinatorics/Matroid/Painting.lean`: the online cooperative painting game on
  matroid systems (`Matroid.IsFeasiblePaintPick`, `Matroid.PaintingWins`,
  `Matroid.HasCooperativePainting`), Lasoń and Lubawski's 2017 theorem for a single `k`-colorable
  matroid (`Matroid.Colorable.hasCooperativePainting_const`), and the open conjecture predicate
  `Matroid.CooperativePaintingConjecture`.

### Paper Modules (`namespace Papers.arxiv_2303_08776`)

- `Papers/arxiv_2303_08776/`: top-level umbrella module.
- `Papers/arxiv_2303_08776/SystemListColoring.lean`:
  - Section 1 (`main.tex:88–96`): `chromaticNumber_cycleMatroid_eq_arboricity`,
    `isGreatest_ceil_div_rk_chromaticNumber`, `chromaticNumber_eq_sSup_ceil_div_rk`,
    `listChromaticNumber_eq_chromaticNumber`.
  - Theorem 1 (`\label{Theorem MUT}`, `main.tex:108–109`): `matroid_union_rk_isLeast`,
    `matroid_union_rk_eq`.
  - Corollary 1 (`\label{Corollary MUT}`, `main.tex:112–117`):
    `chromaticNumber_le_iff_ncard_le_mul_rk`, `chromaticNumber_le_iff_inv_mul_ncard_le_rk`.
  - Theorem 2 (`\label{Theorem Matorid System}`, `main.tex:121–149`): `IsSystemListColoring`,
    `exists_system_list_coloring`, `exists_system_list_coloring_of_pos`,
    `exists_system_list_coloring_ambient`.
  - Corollary 2 (`\label{Corollary Matroid System}`, `main.tex:151–156`):
    `hasCooperativeColoring_of_colorable`, `hasCooperativeColoring_of_chromaticNumber_le`.
  - Arboricity & edge-permutation example (`main.tex:157`):
    `exists_acyclic_compl_perm_of_arboricity_le_two`,
    `exists_acyclic_compl_perm_of_arboricity_eq_two`,
    `exists_acyclic_edgePartition_of_arboricity_le`,
    `exists_acyclic_edgePartition_of_arboricity_eq`.
- `Papers/arxiv_2303_08776/CooperativeGames.lean`:
  - Corollary 3 (`\label{Corollary Indicated}`, `main.tex:163–165`):
    `hasCooperativeIndicatedColoring_of_colorable`,
    `exists_indicated_coloring_strategy_of_colorable`.
  - Corollary 4 (`\label{Corollary Game}`, `main.tex:171–176`):
    `exists_exact_two_covering_of_colorable`, `hasCooperativeGameColoring_of_colorable`,
    `exists_game_coloring_strategy_of_colorable`, plus sharpness
    `exists_colorable_system_not_hasCooperativeGameColoring`.
  - Conjecture 1 & online painting remarks (`\label{Conjecture Online}`, `main.tex:184–189`):
    `hasCooperativePainting_of_conjecture`, `exists_systemListColoring_of_hasCooperativePainting`,
    `hasCooperativePainting_fin_eq_of_colorable`, `hasCooperativePainting_const_of_colorable`,
    `hasCooperativePainting_of_eq_const`, `isChoosable_of_forall_hasCooperativePainting_const`,
    `isListColorable_of_forall_hasCooperativePainting_const`,
    `listChromaticNumber_eq_chromaticNumber_of_const_painting`.
