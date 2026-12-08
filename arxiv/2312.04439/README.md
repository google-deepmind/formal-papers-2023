# On Power Monoids and their Automorphisms (`arXiv:2312.04439v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Salvatore Tringali and Weihao Yan,
*On Power Monoids and their Automorphisms* (`arXiv:2312.04439v2`).

## Formalization Notes

The notes below record the mathematical statement discrepancy identified in the compiled `v2` source of Salvatore Tringali and Weihao Yan, *On Power Monoids and their Automorphisms* (`arXiv:2312.04439v2`; compiled sources `{main.tex,sect_1.tex,sect_2.tex}`), together with historical `v1` draft notes retained in `Papers/arxiv-2312.04439/Errata.lean` (inside `namespace Papers.arxiv_2312_04439`).

### 1. Reversal Composition Identity (`sect_2.tex:193–195`, Eq. `equ:involutive-behavior`)

- **Source statement**: In the proof of Lemma `lem:reversion`, the reversal of an automorphism $f \in \mathrm{Aut}(\mathcal{P}_{\mathrm{fin},0}(\mathbb{N}))$ is defined by $f^\ast(X) := \max X - f(X)$ (`sect_2.tex:180`), and Eq. `equ:involutive-behavior` writes
  $$f^\ast(f^\ast(X)) = \max f^\ast(X) - f^\ast(X) = \max f(X) - (\max X - f(X)) = f(X),$$
  concluding $f^\ast \circ f^\ast = f$.
- **Note**: Evaluating $f^\ast$ at $f^\ast(X)$ yields $\max f^\ast(X) - f(f^\ast(X))$, rather than $\mathrm{rev}(f^\ast(X)) = \max f^\ast(X) - f^\ast(X)$. When $f = \mathrm{rev}$ (`reversion`), we have $f^\ast = \mathrm{id}$, so $f^\ast(f^\ast(X)) = X$, which differs from $f(X) = \mathrm{rev}(X)$ whenever $X$ is not symmetric.
- **Lean counterexample**: `Papers.arxiv_2312_04439.reversal_apply_self_counterexample` exhibits $f = \mathrm{reversion}$ and $X = \{0, 1, 3\}$ (`zeroOneThree`), for which `reversal f (reversal f X) = {0, 1, 3} ≠ {0, 2, 3} = f X`.
- **Formalization**: The middle expression $\max f^\ast(X) - f^\ast(X)$ equals $\mathrm{rev}(f^\ast(X)) = f(X)$ (`Papers.arxiv_2312_04439.reversion_reversal_apply`), which suffices for bijectivity of $f^\ast$ since $\mathrm{rev}$ is an involution. Separately, the map $f \mapsto f^\ast$ on $\mathrm{Aut}(\mathcal{P}_{\mathrm{fin},0}(\mathbb{N}))$ is itself an involution (`Papers.arxiv_2312_04439.reversal_involutive`).

### Historical `v1` Draft Notes (Resolved/Omitted in `arXiv:2312.04439v2`)

The compiled `v2` source `{main.tex,sect_1.tex,sect_2.tex}` already fixes or omits the following two items from an earlier draft (`v1`); the corresponding Lean lemmas are retained in `Papers/arxiv-2312.04439/Errata.lean` for completeness:

- **Interval shift step in Lemma `lem:max-delta-preserving` (`v1` draft)**: An earlier draft used $h = d - 2$ (where $d := \mathrm{max\:gap}(f(X)) \ge 2$), for which $f(X) + \llbracket 0, d - 2 \rrbracket < \llbracket 0, d - 2 + \max f(X) \rrbracket$ holds strictly (`maxGap_sub_two_add_natIcc_lt`, `maxGap_sub_two_shift_counterexample`). The compiled `v2` `sect_2.tex` already uses $h = d - 1$ throughout (`maxGap_sub_one_shift_repaired`), matching `Papers.arxiv_2312_04439.natMaxGap_aut`.
- **Max-shifted map (`v1` draft Eq. `equ:injective-need-not-be-measure-preserving`)**: An earlier draft included a Section 3 remark claiming that $X \mapsto \{0, \max f(X)\} + f(X)$ is an injective endomorphism whenever $f$ is an injective endomorphism; this map is injective (`injective_pair_natMax_add`) but fails additivity (`pair_natMax_add_not_addMonoidHom_counterexample`). That remark is omitted in the compiled `v2` `sect_2.tex`.

## Source & Attribution

- **Title**: *On power monoids and their automorphisms*
- **Author(s)**: Salvatore Tringali, Weihao Yan
- **Copyright**: Copyright © 2025 Salvatore Tringali, Weihao Yan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.04439v2 (`arXiv:2312.04439v2`); DOI: https://doi.org/10.1016/j.jcta.2024.105961; Journal of Combinatorial Theory, Series A 209 (2025), #105961
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2312_04439/`, `Papers/arxiv-2312.04439/*.lean`) and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: All definitions, propositions, lemmas, theorems, corollaries, remarks, and open-problem formulations in Sections 1–4 of the compiled `v2` LaTeX source (`{main.tex,sect_1.tex,sect_2.tex}`) are formalized inside `namespace Papers.arxiv_2312_04439`:
  - Theorem `thm:main` (`aut_eq_refl_or_reversion`): $\mathrm{Aut}(\mathcal{P}_{\mathrm{fin},0}(\mathbb{N})) = \{\mathrm{id}, \mathrm{rev}\}$, together with the group isomorphism `autMulEquivZModTwo` to `ZMod 2` and `natCard_aut_eq_two`.
  - Section 4 open problems: the numerical monoid trivial-automorphism conjecture (`NumericalMonoidAutTrivialConjecture`, with non-degeneracy witness for $\langle 2, 3 \rangle$) and the automorphism-group realization question (`HasPowerMonoidAutGroup`, witnessed unconditionally at `PUnit` and `Multiplicative (ZMod 2)` via `Multiplicative ℕ`).
  - The compiled `v2` proof discrepancy (`equ:involutive-behavior`) and two historical `v1` draft notes are proved with explicit genuine-carrier counterexamples and sharp amended statements in `Papers/arxiv-2312.04439/Errata.lean` and documented in `## Formalization Notes`. In the induction proof of `thm:main`, all first-difference endpoint orderings (`x_v < y_v`, `y_v < x_v`, and `u = r`) are handled directly rather than invoking an inverse swap `f ↔ f⁻¹` when `b.dim(X) < b.dim(f(X))`.

## Module Structure & Source Mapping

Supporting reusable library modules used:

- `PaperLib.Algebra.Group.Pointwise.PowerMonoid.Basic` (`ReducedFinPowerMonoid`, `ReducedFinAddPowerMonoid`, `pair`, `mulAutHom`, `addAutHom`)
- `PaperLib.Combinatorics.Additive.NathansonStructure` (Nathanson's Fundamental Theorem of Additive Combinatorics and asymptotic sumset stabilization)
- `PaperLib.Combinatorics.Additive.BoxingDimension` (`Set.boxingDim`, `Finset.boxingDim`, `Set.IsWellSeparated`, unique ordered interval decompositions)

Paper modules exported by `Papers/arxiv_2312_04439/` (all declarations in `namespace Papers.arxiv_2312_04439`):

| Module | Source Location | Key Declarations |
|:--- |:--- |:--- |
| `Papers.arxiv_2312_04439.Reversion` | `sect_1.tex:24–51`, `sect_2.tex:1–44` | `toFinset`, `ofFinset`, `natMax`, `natIcc`, `natTwoInterval`, `reversion`, `addEquiv_nat_eq_refl`, `reversion_notMem_range_addAutHom`, `eq_zero_of_isAddIdempotentElem_nat`, `toAddMonoidHomOfNatPower`, `fixedPointsSubmonoid`, `fixedPointsAddSubmonoid` |
| `Papers.arxiv_2312_04439.Characterization` | `sect_2.tex:49–197` | `ftac_decomposition`, `aut_pair_exists_pos`, `aut_ncard_eq_two`, `endo_add_nsmul_pair_one`, `natMax_endo`, `endo_aut_tfae`, `natMax_aut`, `aut_natIcc`, `aut_pair`, `aut_zeroTwoThree`, `reversal` |
| `Papers.arxiv_2312_04439.GapSet` | `sect_2.tex:199–218` | `intGapSet`, `intMaxGap`, `natGapSet`, `natMaxGap`, `pair_le_add_natIcc`, `add_natIcc_le_natIcc`, `add_natIcc_lt_natIcc_iff`, `natMaxGap_aut` |
| `Papers.arxiv_2312_04439.ThreeSets` | `sect_2.tex:222–306` | `sum_natTwoInterval_succ_eq`, `one_mem_aut_of_one_mem`, `aut_natTwoInterval_succ`, `aut_natTwoInterval_sum_bound` |
| `Papers.arxiv_2312_04439.BoxingIntervals` | `sect_2.tex:311–325`, `sect_2.tex:337–467` | `boxingDimNat`, `boxingDimNat_eq_one_iff`, `boxingDimNat_reversion`, `exists_ordered_nat_intervals`, `add_natIcc_merge_boxingDimNat_le`, `union_natTwoInterval_tail_boxingDimNat_le`, `caseB2_elim`, `reversion_first_hi_eq` |
| `Papers.arxiv_2312_04439.MainTheorem` | `sect_2.tex:329–470`, `sect_2.tex:486, 499` | `aut_eq_refl_of_fix_zeroTwoThree`, `aut_eq_refl_or_reversion`, `surjective_endo_eq_id_or_reversion`, `autMulEquivZModTwo`, `natCard_aut_eq_two`, `addAutHom_nat_not_surjective` |
| `Papers.arxiv_2312_04439.Prospects` | `sect_2.tex:317`, `sect_2.tex:472–497` | `dilateHom`, `dilateHom_injective`, `injective_dilateHom_comp`, `NumericalMonoidAutTrivialConjecture`, `HasPowerMonoidAutGroup`, `hasPowerMonoidAutGroup_punit`, `hasPowerMonoidAutGroup_zmod_two`, `sampleFourSet_sanity` |
| `Papers.arxiv_2312_04439.Errata` | `sect_2.tex:193–195` (and `v1` draft notes) | `reversal_apply_self_counterexample`, `reversion_reversal_apply`, `maxGap_sub_two_add_natIcc_lt`, `maxGap_sub_two_shift_counterexample`, `maxGap_sub_one_shift_repaired`, `injective_pair_natMax_add`, `pair_natMax_add_not_addMonoidHom_counterexample` |
