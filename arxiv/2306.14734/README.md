# Parking Functions, Fubini Rankings, and Boolean Intervals in the Weak Order (`arxiv-2306.14734`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`, `module` system) formalization of Jennifer Elder,
Pamela E. Harris, Jan Kretschmann, and J. Carlos Martínez Mori,
*Parking functions, Fubini rankings, and Boolean intervals in the weak order of $\mathfrak{S}_n$*
(`arxiv_v2.tex`).

## Source & Attribution

- **Title**: *Parking functions, Fubini rankings, and Boolean intervals in the weak order of $\mathfrak{S}_n$*
- **Author(s)**: Jennifer Elder, Pamela E. Harris, Jan Kretschmann, J. Carlos Mart\'inez Mori
- **Source**: [https://arxiv.org/abs/2306.14734](https://arxiv.org/abs/2306.14734) (latest arXiv record: [`arXiv:2306.14734v2`](https://arxiv.org/abs/2306.14734v2), 2024-05-27); DOI: [10.4310/JOC.241216213152](https://doi.org/10.4310/JOC.241216213152)
- **Copyright**: Copyright © 2023–2024 Jennifer Elder, Pamela E. Harris, Jan Kretschmann, J. Carlos Mart\'inez Mori (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2306_14734/` and `Papers/arxiv_2306_14734/**/*.lean`) and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint: informal definitions, lemmas, and theorems were translated into Lean 4 declarations with machine-checked proofs. Nothing in this formalization implies endorsement by, or affiliation with, the original authors or copyright holders.

## Formalization Notes

None.

## Module Structure

- `Papers.arxiv_2306_14734.Defs`: core definitions (`IsFubiniRanking`, `IsUnitFubiniRanking`,
  `ascentSet`, `descentSet`, `IsBooleanPoset`, `IsBooleanPosetOfRank`, `IsNonconsecutive`,
  `simpleSetProd`, `IsWeakBooleanInterval`, `IsWeakBooleanIntervalOfRank`, `ufrLowerBound`,
  `ufrDelta`, `ufrDeltaSet`, `ufrOutcome`, `ufrFiber`) built on canonical `Mathlib`, `TauCeti`,
  and `PaperLib` carriers.
- `Papers.arxiv_2306_14734.FubiniRanking`: parking-outcome characterizations for unit interval
  parking functions, Fubini-ranking equivalence and permutation invariance (`Lemma 2.3`), and
  Figure 3 / small-length witnesses.
- `Papers.arxiv_2306_14734.UnitParkingBlocks`: break indices, block decomposition
  (`def: block structure`), internal block structure (`cor: block internals`), and order-respecting
  rearrangement characterization (`thm:upf_rearrangement`, part 2).
- `Papers.arxiv_2306_14734.UnitParking`: Bradt et al. multinomial rearrangement count
  (`thm:upf_rearrangement`, part 1), Hadaway–Harris bijection between unit interval parking
  functions and Fubini rankings, and Fubini-number formula (`eq:fubini numbers`).
- `Papers.arxiv_2306_14734.UnitFubiniRanking`: unit Fubini rankings `UFR_n`, block-length and
  multiplicity characterizations (`thm: intersection`, `lemma: ufr intersection`), and inequality
  description (`cor: characterization`).
- `Papers.arxiv_2306_14734.UnitFubiniFibonacci`: Fibonacci enumeration of weakly increasing unit
  Fubini rankings (`thm:fubFib`).
- `Papers.arxiv_2306_14734.PermWeakOrder`: permutation ascents/descents, right weak order
  lattice properties on `Equiv.Perm (Fin n)`, Boolean poset equivalences, and nonconsecutive
  transposition products.
- `Papers.arxiv_2306_14734.BooleanInterval`: full proofs of Tenner's characterization
  (`isWeakBooleanIntervalOfRank_iff`, `isWeakBooleanInterval_iff`,
  `isBooleanPoset_rightWeakIcc_iff_of_le`) and Figure 2 / $W(\mathfrak{S}_4)$ rank-2 examples.
- `Papers.arxiv_2306_14734.UnitFubiniDelta`: single-index and nonconsecutive-subset tie-forming
  operators `ufrDelta` and `ufrDeltaSet` (`def: delta`, `lem: commute`, `rem:nocommute`,
  `lem:composition`).
- `Papers.arxiv_2306_14734.FiberFibonacci`: maximal contiguous interval decomposition, Fibonacci
  fiber count `card_weakBooleanIntervalsFrom` (`thm: size of fiber`), Tenner's transposition
  special case (`Proposition 5.9`), nontrivial-interval corollary, and the `412356` witness.
- `Papers.arxiv_2306_14734.WeakOrderBijection`: parking-outcome map `ufrOutcome`, fiber
  characterization `mem_ufrFiber_iff_exists_isNonconsecutive` (`prop:fiberascents`), rank-preserving
  bijections `ufrEquivWeakBooleanInterval`, `ufrRankEquivWeakBooleanInterval`, and
  `ufrDistinctRanksEquivWeakBooleanInterval` (`thm:nkThm`), and the Figure 1 (`s6.pdf`) witness.
- `Papers.arxiv_2306_14734.RankEnumeration`: rank decomposition (`cor:ofmain`), closed rank-`k`
  formula `card_weakBooleanIntervalsOfRank_eq_div_mul` / `card_ufrDistinctRanks_eq`
  (`newFormulaThm`, `eq: f(n,k)`, `eq:864`), and $k = 0, 1, 2$ / `Nat.lahNumber` specializations.
- `Papers.arxiv_2306_14734.RecurrenceAndEGF`: second-order recurrence and small-`n` table
  (`thm: rec`, `eq: rec`, `tab: UFR_n`), and closed-form bivariate exponential generating function
  (`eq:gen_fun`, `unnamedThm2`).
- `Papers.arxiv_2306_14734` (`Papers/arxiv_2306_14734/`): umbrella module re-exporting the
  entire formalization.
