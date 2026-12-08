# Long chains in the Rudin-Frolík order for uncountable cardinals (`arXiv:2303.14252v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A `sorry`-free Lean 4 formalization of Klaas Pieter Hart, *Long chains in the Rudin-Frolík order
for uncountable cardinals*, proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

## Source & Attribution

- **Title**: Long chains in the Rudin-Frolík order for uncountable cardinals
- **Author**: Klaas Pieter Hart
- **Copyright**: Copyright © 2023 Klaas Pieter Hart (retained under the Creative Commons license
  below)
- **Source**: [https://arxiv.org/abs/2303.14252](https://arxiv.org/abs/2303.14252)
  (`arXiv:2303.14252v1`, dated `2023-03-24` in the staged LaTeX source)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legalcode:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work and this formalization are provided as-is without
  warranties of any kind (see Section 5 of CC BY 4.0).
- **Modifications / Adaptation Notice**: The Lean 4 formalization modules
  (`Papers/arxiv_2303_14252/`, `Papers/arxiv_2303_14252/*.lean`, and the supporting modules
  `PaperLib/SetTheory/Cardinal/IndependentMatrix.lean`,
  `PaperLib/Order/Filter/RudinFrolik.lean`, and
  `PaperLib/Order/Filter/StratifiedMatrix.lean`), together with this `README.md`, are an
  AI-generated formalization adapted from the source preprint. No endorsement by or affiliation with
  the original author or licensor is implied.

## Scope

All formal definitions, lemmas, recursive constructions, and main chain theorems in
`main.tex` (`arXiv:2303.14252v1`, dated `2023-03-24`) are
formalized in Lean 4 on canonical `Ultrafilter`, `StoneCech`, `Filter`, `Set`, and
`Ordinal.ToType` types under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
See `## Formalization Notes` below for the sharp domain clarification on Section 1.1 (lines 93–96)
concerning principal points of $\beta\omega_0$. The bibliography entries are references rather than
formal claims in the source.

## Module Overview & Section Mapping

### Supporting General Infrastructure

- `PaperLib/SetTheory/Cardinal/IndependentMatrix.lean` — Independent matrices of
  full-cardinality partitions (`Set.IsIndependentMatrix`, `Section 1.3` / `\label{subsec.matrix}`)
  and Engelking–Karłowicz's existence theorem (`Set.exists_isIndependentMatrix`,
  `Cardinal.exists_isIndependentMatrix`).
- `PaperLib/Order/Filter/RudinFrolik.lean` — Generalized Fréchet filters
  (`Filter.uniformFilter`), uniform filters and ultrafilters (`Filter.IsUniform`,
  `Ultrafilter.IsUniform`), $\kappa$-discrete families (`Ultrafilter.IsKappaDiscrete`,
  `StoneCech.IsKappaDiscrete`), Frolík sums (`Ultrafilter.frolikSum`, `StoneCech.frolikSum`), the
  Rudin–Frolík order (`Ultrafilter.RudinFrolikLe`, `Ultrafilter.RudinFrolikLt`,
  `StoneCech.RudinFrolikLe`, `StoneCech.RudinFrolikLt`), and the Stone–Čech homeomorphism
  (`StoneCech.ultrafilterHomeomorph`), covering `Section 1.1`.
- `PaperLib/Order/Filter/StratifiedMatrix.lean` — Stratified filter and ultrafilter matrices
  (`Filter.IsStratifiedFilterMatrix`, `Ultrafilter.IsStratifiedUltrafilterMatrix`), uniformity of
  non-maximal rows (`Filter.IsStratifiedFilterMatrix.isUniform_of_lt`,
  `Filter.IsStratifiedFilterMatrix.isUniform`), $\kappa$-discreteness of uniform rows
  (`Ultrafilter.IsStratifiedUltrafilterMatrix.isKappaDiscrete`), single-subset stratified
  refinement (`Filter.exists_stratified_refining`, `Section 3` / `\label{lemma.refining}`),
  transfinite $2^\kappa$ extension (`Ultrafilter.exists_stratified_ultrafilter_matrix`,
  `Ultrafilter.exists_stratified_uniform_ultrafilter_matrix`), and concrete witnesses on
  `Fin 2 × ℕ` (`Filter.natStratifiedMatrix`), covering `Section 1.2` and `Section 3`.

### Paper Modules (`namespace Papers.arxiv_2303_14252`)

- `Papers/arxiv_2303_14252/RudinFrolikOrder.lean` — `Section 1.1` ("The Rudin-Frolík order",
  lines 86--110): $\kappa$-discreteness (`IsKappaDiscrete`, `StoneCechIsKappaDiscrete`),
  countably infinite discrete sets in $\beta\omega_0$ vs $\omega_0$-discreteness
  (`isKappaDiscrete_implies_discreteTopology`, `stoneCechIsKappaDiscrete_implies_discreteTopology`,
  `not_isKappaDiscrete_pure_nat`, `not_stoneCechIsKappaDiscrete_stoneCechUnit`,
  `not_exists_enum_stoneCechIsKappaDiscrete_range_stoneCechUnit`,
  `isKappaDiscrete_nat_iff_discreteTopology_of_isFree`,
  `stoneCechIsKappaDiscrete_nat_iff_discreteTopology_of_isFree`), Frolík sums and homeomorphisms
  onto closures (`frolikSum`, `frolikSumHomeomorphClosure`, `stoneCech_frolikSumHomeomorphClosure`,
  `stoneCechFrolikSumHomeomorphClosure`), and the Rudin–Frolík partial order on Rudin–Keisler
  types (`RudinFrolikLe`, `RudinFrolikLt`, `rudinKeislerEquiv_rudinFrolikLe_congr_left`,
  `rudinKeislerEquiv_rudinFrolikLe_congr_right`, `rudinKeislerSetoid`,
  `rudinFrolikPartialOrderOnTypes`, `rudinFrolikLe_partialOrder_on_types`,
  `rudinFrolikLe_stoneCech_partialOrder`).
- `Papers/arxiv_2303_14252/Stratified.lean` — Recalls and instantiates `Section 1.2`
  (`IsStratifiedFilterMatrix`, `IsStratifiedUltrafilterMatrix`, `isUniform_of_lt`, `isUniform`,
  `isKappaDiscrete`) and `Section 3` (`exists_stratified_refining`,
  `exists_stratified_ultrafilter_matrix`, `exists_stratified_uniform_ultrafilter_matrix`, and
  concrete witnesses on `Fin 2 × ℕ`) inside `namespace Papers.arxiv_2303_14252`.
- `Papers/arxiv_2303_14252/RowGenerator.lean` — `Section 2` ("The construction", lines 247--342):
  the four generator families `rowGeneratorSet` and `rowFilterGenerator`, properness
  (`rowFilterGenerator_neBot`), uniformity (`rowFilterGenerator_isUniform`), Cases 1–6
  stratification (`isStratifiedFilterMatrix_rowFilterGenerator`), and the Frolík sum recursion law
  (`frolikSum_eq_of_le_rowFilterGenerator`).
- `Papers/arxiv_2303_14252/Construction.lean` — `Section 1.3` (`IsIndependentMatrix`,
  `exists_isIndependentMatrix`, `cardinal_exists_isIndependentMatrix`) and `Section 2` ("The
  construction", lines 208--237): base-step row existence (`exists_base_row_rudinFrolik`),
  initial-segment embeddings (`nonempty_embedding_toType_lt_set`), the transfinite triangular array
  theorem `exists_triangularArray_rudinFrolik`, and witnesses on `ℕ` and `ℵ₁`.
- `Papers/arxiv_2303_14252/MainTheorem.lean` — Abstract, Introduction, and `Section 2` main chain
  theorems: ordinal-shift embeddings (`shiftOrd`, `exists_eq_shiftOrd`), families of $(2^{\#K})^+$
  distinct $(2^{\#K})^+$-long chains (`exists_rudinFrolik_chain_family`,
  `exists_rudinFrolik_chain_family_stoneCech`), single chain theorems
  (`exists_rudinFrolik_chain_ultrafilter`, `exists_rudinFrolik_chain_stoneCech`), infinite and
  uncountable cardinal forms (`exists_rudinFrolik_chain_of_aleph0_le`,
  `exists_rudinFrolik_chain_stoneCech_of_aleph0_le`, `exists_rudinFrolik_chain_uncountable`,
  `exists_rudinFrolik_chain_stoneCech_uncountable`), quotient-order descent
  (`exists_rudinFrolik_chain_on_types`, `exists_rudinFrolik_chain_on_types_of_aleph0_le`,
  `exists_rudinFrolik_chain_on_types_uncountable`), and concrete instantiations on `ℵ₁` and `ℕ`.
- `Papers/arxiv_2303_14252/` — Umbrella module exporting all paper submodules.

## Formalization Notes

- **Section 1.1, $\kappa = \omega_0$ discreteness vs. relative discreteness
  (`main.tex:93-96`, `arXiv:2303.14252v1`)**: The source remarks that for $\kappa = \omega_0$,
  $\omega_0$-discreteness coincides with relative discreteness in $\beta\omega_0$, appealing to
  separation by pairwise disjoint open sets in Hausdorff spaces. In Lean, $\omega_0$-discreteness
  unconditionally implies injectivity and relative discreteness (`DiscreteTopology (Set.range X)`,
  `Papers.arxiv_2303_14252.stoneCechIsKappaDiscrete_implies_discreteTopology`). However, the
  converse does not hold for all injective discrete sequences in `StoneCech ℕ`: the principal
  sequence `stoneCechUnit : ℕ → StoneCech ℕ` is injective with discrete range in `StoneCech ℕ`
  yet fails `StoneCechIsKappaDiscrete` because any pairwise disjoint separating sets $U_n$ with
  $n \in U_n$ must equal $\{n\}$, violating $|U_n| = \aleph_0$
  (`Papers.arxiv_2303_14252.not_stoneCechIsKappaDiscrete_stoneCechUnit`). When restricted to
  free ultrafilters in $\beta\omega_0 \setminus \omega_0$ (using the regularity/zero-dimensionality
  of compact Hausdorff `StoneCech ℕ`, since general non-regular Hausdorff spaces need not separate
  countable discrete subsets by pairwise disjoint open sets), the equivalence holds cleanly and is
  proved in `Papers.arxiv_2303_14252.stoneCechIsKappaDiscrete_nat_iff_discreteTopology_of_isFree`
  and `Papers.arxiv_2303_14252.isKappaDiscrete_nat_iff_discreteTopology_of_isFree`. All main
  constructions and chain theorems in Sections 2 and 3 construct uniform (hence free) ultrafilters
  and are unaffected.
