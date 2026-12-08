# Formalization of `arXiv:2302.13767v3`

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of every definition, lemma, proposition, theorem, and corollary in
Yujie Du and Philip B. Zhang, *Enumerations of some pattern-avoiding Fishburn permutations*
(*On enumeration of pattern-avoiding Fishburn permutations* in
`Fishburn.tex`, `arXiv:2302.13767v3`), proved under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external axiomatized theorems and no
`sorry`s.

## Source & Attribution

- **Title**: *Enumerations of some pattern-avoiding Fishburn permutations*
- **Author(s)**: Yujie Du, Philip B. Zhang
- **Copyright**: Copyright © 2023 Yujie Du, Philip B. Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.13767 (`arXiv:2302.13767v3`); arXiv math.CO
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All 35 compiled theorems, propositions, lemmas, and corollaries in
  `Fishburn.tex` (Sections 1–4 and the Appendix) are formalized and
  verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).
- Permutations are represented on `Equiv.Perm (Fin n)` and `PatternPerm`, reusing `Nat.pell`,
  `Nat.fib`, Fishburn pattern avoidance (`Equiv.Perm.IsFishburn`), `(231, 321)`-avoiding block
  decompositions (`Equiv.Perm.avoids231And321DecompEquiv`), and Simion–Schmidt enumerations.
- All paper-specific declarations live inside `namespace Papers.arxiv_2302_13767`, exported by
  [Papers/arxiv_2302_13767/](Papers/arxiv_2302_13767/).

## Reusable Library Modules (`PaperLib/`)

- `PaperLib.Combinatorics.Enumerative.PellNumber` (`PaperLib/Combinatorics/Enumerative/PellNumber.lean`):
  shifted recurrence, monotonicity, zero/positivity characterizations, parity, consecutive-sum
  divisibility, and addition formula extending `Nat.pell`.
- `PaperLib.Combinatorics.PermutationPattern.Fishburn` (`PaperLib/Combinatorics/PermutationPattern/Fishburn.lean`):
  `ContainsFishburn`, `IsFishburn`, `prependZero`, `insertMin`, `deleteMin`, `prependZeroEquiv`,
  and `directSum` pattern preservation.
- `PaperLib.Combinatorics.PermutationPattern.BlockDecomp` (`PaperLib/Combinatorics/PermutationPattern/BlockDecomp.lean`):
  `castPerm`, `headLastPerm`, prefix structure, and `avoids231And321DecompEquiv` for
  `S_n(231, 321)`.
- `PaperLib.Combinatorics.PermutationPattern.SimionSchmidt` (`PaperLib/Combinatorics/PermutationPattern/SimionSchmidt.lean`):
  block-avoidance criteria and bijective Simion–Schmidt / Mansour enumerations of
  `S_n(231, 321)`, `S_n(231, 321, 132)`, `S_n(231, 321, 213)`, `S_n(231, 321, 312)`, and
  `S_n(231, 321, 2143)`.

## Module Map (`Papers/arxiv_2302_13767/`)

| Module | Content | Main declarations |
|:--- |:--- |:--- |
| [Patterns.lean](Papers/arxiv_2302_13767/Patterns.lean) | Classical patterns, direct sums, sum-indecomposability | `perm2134`, `perm1324`, `perm14253`, `perm21354`, `perm31452`, `perm31524`, `perm41523`, `IsSumIndecomposable` |
| [Defs.lean](Papers/arxiv_2302_13767/Defs.lean) | Section 1 reductions and auxiliary classes | `fishburnAvoiding`, `fishburnAvoidingPos1`, `fishburnAvoidingPos2`, `lem_12`, `lem_classical_pattern`, `lem_321_132`, `lem_321_213`, `lem_321_312`, `lem_3142` |
| [InsertionHelpers.lean](Papers/arxiv_2302_13767/InsertionHelpers.lean) | Insertion, deletion, active sites, `2 1`-prepending | `insertAt`, `deleteAt`, `activeSites`, `activeSitesEquiv`, `containsPattern_directSum_iff`, `prependTwoOne`, `prependTwoOneEquiv` |
| [PellAppendix.lean](Papers/arxiv_2302_13767/PellAppendix.lean) | Companion `Q_n` and Appendix Pell identities | `pellQ`, `lem_pn_sum`, `cor_Qn_sum`, `lem_k_pn_sub_k`, `eq_q_add_kp`, `eq_pellQ_double_sum` |
| [SizeFourSingleQuad.lean](Papers/arxiv_2302_13767/SizeFourSingleQuad.lean) | Subsections 2.1–2.2 (`1243`, `2134`) | `prop_1243_2`, `thm_1243`, `prop_2134_2`, `thm_2134` |
| [SizeFourSingle1324.lean](Papers/arxiv_2302_13767/SizeFourSingle1324.lean) | Subsection 2.3 (`1324`) | `prop_321_1324_2`, `thm_1324` |
| [SizeFourBinomFirst.lean](Papers/arxiv_2302_13767/SizeFourBinomFirst.lean) | Subsections 3.1–3.2 (`1423, 2143` and `3142, 2143`) | `prop_1423_2143_1`, `prop_1423_2143_2`, `thm_1423_2143`, `thm_3142_2143` |
| [SizeFourBinomSecond.lean](Papers/arxiv_2302_13767/SizeFourBinomSecond.lean) | Subsections 3.3–3.4 (`2143, 3124` and `2143, 4123`) | `prop_2143_3124_p2`, `thm_2143_3124`, `prop_2143_4123_2`, `thm_2143_4123` |
| [SizeFourFibFirst.lean](Papers/arxiv_2302_13767/SizeFourFibFirst.lean) | Subsection 3.5 (`1423, 3124`) and Fibonacci helpers | `paperFib`, `threeOnePrefix`, `prop_1423_3124_2`, `thm_1423_3124` |
| [SizeFourFibSecond.lean](Papers/arxiv_2302_13767/SizeFourFibSecond.lean) | Subsections 3.6–3.7 (`1423, 4123` and `3124, 4123`) | `prop_1423_4123_1`, `prop_1423_4123_2`, `thm_1423_4123`, `prop_3124_4123_2`, `thm_3124_4123` |
| [SizeFiveLtrMax.lean](Papers/arxiv_2302_13767/SizeFiveLtrMax.lean) | Subsection 4.1 left-to-right maxima bijection on `F_n(321, 3142)` | `IsLeftToRightMax`, `leftToRightMaxima`, `fishburn3142LeftToRightMaximaEquiv`, `ltr_max_paper_example_fin7` |
| [SizeFive14253.lean](Papers/arxiv_2302_13767/SizeFive14253.lean) | Subsection 4.1 (`14253`) | `thm_321_14253`, `thm_321_14253_int` |
| [SizeFive21354Prefix.lean](Papers/arxiv_2302_13767/SizeFive21354Prefix.lean) | Subsection 4.2 prefix classes and collapse equivalence | `fishburn21354Prefix`, `fishburn21354NotPrefix`, `card_fishburn21354Prefix_full`, `card_fishburn21354Prefix_top`, `card_fishburn21354NotPrefix_collapse` |
| [SizeFive21354NotTwoB.lean](Papers/arxiv_2302_13767/SizeFive21354NotTwoB.lean) | Subsection 4.2 (`21354`, `π₃ = k + 1` subcase) | `card_notTwo_caseB_21354` |
| [SizeFive21354.lean](Papers/arxiv_2302_13767/SizeFive21354.lean) | Subsection 4.2 (`21354`, main enumeration) | `card_fishburn21354NotPrefix_two`, `card_fishburn21354NotPrefix`, `card_fishburn21354Prefix_one`, `thm_321_21354`, `thm_321_21354_int` |
| [SizeFivePell31452.lean](Papers/arxiv_2302_13767/SizeFivePell31452.lean) | Subsection 4.3 (`31452`) | `card_fishburnAvoidingPos1_perm31452`, `card_fishburnAvoidingPos2_perm31452`, `thm_321_31452`, `thm_321_31452_rat` |
| [SizeFivePell31524.lean](Papers/arxiv_2302_13767/SizeFivePell31524.lean) | Subsection 4.4 (`31524`) | `card_fishburnAvoiding_perm321_perm31524_eq_pellQ`, `thm_31524`, `thm_31524_rat` |
| [SizeFivePell41523.lean](Papers/arxiv_2302_13767/SizeFivePell41523.lean) | Subsection 4.5 (`41523`) | `card_fishburnAvoidingPos1_perm41523`, `card_fishburnAvoidingPos2_perm41523`, `thm_321_41523`, `thm_321_41523_rat` |
