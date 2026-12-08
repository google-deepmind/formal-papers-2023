# Duality of Lattices Associated to Left and Right Quotients

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Jason Bell, Daniel Smertnig, and Hellis Tamm,
*"Duality of Lattices Associated to Left and Right Quotients"* (`arXiv:2306.02491v2`,
DOI `10.4204/EPTCS.386.5`).

All definitions, intermediate lemmas, propositions, corollaries, main duality theorems,
and concrete examples from the paper are formalized completely without `sorry` under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Duality of Lattices Associated to Left and Right Quotients*
- **Author(s)**: Jason Bell, Daniel Smertnig, Hellis Tamm
- **Copyright**: Copyright © 2023 Jason Bell, Daniel Smertnig, Hellis Tamm (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.02491 (`arXiv:2306.02491v2`); DOI: https://doi.org/10.4204/EPTCS.386.5
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Results

Every compiled claim in the source paper (`main.tex`) is formalized in
`namespace Papers.arxiv_2306_02491` (universe-polymorphic over any alphabet type `α : Type u`,
including the empty regular language `L = ⊥`):

| Paper item (`main.tex`) | Lean declaration(s) | Module |
| :--- | :--- | :--- |
| **Theorem 1** (`thm:main`, L321–329) | `main_duality_theorem`, `unionLatticeDualIso`, `interLatticeDualIso`, `unionLatticeDualIso_lattice_axioms`, `interLatticeDualIso_lattice_axioms` | `LatticeDuality.lean` |
| **Proposition 2** (`thm:Brz`, L392–396) | `brzozowski_determinize_isMinimal`, `brzozowski_determinize_isMinimal_of_partialDeterministic`, `brzozowski_double_reversal_isMinimal` | `AutomataAndAtoms.lean` |
| **Proposition 3** (`prop:atoms-rquot`, L581–595) | `atoms_and_quotients_automata`, `rightQuotientEquivLeftAtom`, `leftQuotientEquivRightAtom`, `atomatonIsoMinDFARDR`, `atomaton_reverse_isDeterministic` | `AutomataAndAtoms.lean` |
| **Proposition 6** (`prop:r-quot`, L715–721) | `rightQuotient_eq_biSup_rightAtom`, `leftQuotient_eq_biSup_leftAtom`, `leftAtomOf_le_leftQuotient_iff` | `AutomataAndAtoms.lean` |
| **Lemma 7** (`prop:U-V`, L735–744) | `biSup_rightQuotient_of_not_le`, `biInf_rightQuotient_of_le`, `biSup_leftQuotient_of_not_le`, `biInf_leftQuotient_of_le` | `AutomataAndAtoms.lean` |
| **Lemma 8** (`lem:inverse`, L826–828) | `psi'_psi`, `psi_psi'` | `LatticeDuality.lean` |
| **Lemma 9** (`prop:inclusion`, L841–850) | `psi_le_psi_iff`, `psi_sup`, `psi_inf` | `LatticeDuality.lean` |
| **Lemma 10** (`lem:inverse2`, L904–906) | `phi'_phi`, `phi_phi'` | `LatticeDuality.lean` |
| **Lemma 11** (`prop:inclusion2`, L912–921) | `phi_le_phi_iff`, `phi_inf`, `phi_sup` | `LatticeDuality.lean` |
| Self-duality of finite Boolean semimodules (Section 7, L978) | `BooleanSemiring`, `AsJoinSemilattice`, `OfJoinSemilattice`, `finiteBooleanSemimoduleDualIso` | `Semimodules.lean` |
| **Proposition 12** (L1015–1022) | `imKhovanovPairing`, `orthCompl`, `psi_eq_biSup_imKhovanov`, `phi_eq_biSup_orthCompl` | `Semimodules.lean` |
| **Proposition 13** (L1048–1050) & Section 4 transpose (L776) | `quotientAtomMatrix`, `rightQuotientAtomMatrix`, `quotientAtomMatrix_apply_eq_imKhovanov`, `rightQuotientAtomMatrix_eq_transpose` | `Semimodules.lean` |
| **Proposition 14** (`prop:union-complexity`, L1068–1073) | `card_leftUnionLattice_eq_two_pow_iff`, `card_leftUnionLattice_le_two_pow_min` | `Complexity.lean` |
| **Proposition 15** (`prop:intersec-complexity`, L1089–1094) | `card_leftInterLattice_eq_two_pow_iff`, `card_leftInterLattice_le_two_pow_min` | `Complexity.lean` |
| **Corollary 16** (`cor:cor`, L1107–1114) | `extremalAtomicInters`, `maximal_complexity_iff_extremal_atoms`, `card_extremalAtomicInters_eq_two_mul` | `Complexity.lean` |

### Generalizations Noted During Formalization

- **Empty regular languages and arbitrary alphabets**: The duality isomorphisms
  (`unionLatticeDualIso`, `interLatticeDualIso`), the atom–quotient characterizations
  (`atoms_and_quotients_automata`, `leftAtomOf_le_leftQuotient_iff`), and the Boolean
  semimodule / Im–Khovanov identities hold for every language `L : Language α` (without
  requiring `L ≠ ⊥` or finite `α`); finiteness hypotheses are used only where lattice
  or quotient cardinalities are invoked.
- **Lemma 7 (1) and (3)**: `biSup_rightQuotient_of_not_le` and
  `biSup_leftQuotient_of_not_le` hold for arbitrary languages `X, Y : Language α`, not only
  unions of left or right atoms.
- **Proposition 2**: `brzozowski_determinize_isMinimal_of_partialDeterministic` generalizes
  Brzozowski's theorem to NFAs with no empty states whose reversal is partially
  deterministic, specializing to `brzozowski_determinize_isMinimal`.

## Examples and Non-Vacuity Witnesses

`Examples.lean` verifies concrete non-degenerate instances of the main definitions and
theorems:

- **Running example `L = {ε, a, a², ba}` (Figures 1–5)**: `exampleLang`, minimal 5-state
  DFA `exampleDFA` (`exampleDFA_isMinimal`), exact quotient counts (`5` left quotients,
  `4` right quotients in `card_leftQuotient_exampleLang` and
  `card_rightQuotient_exampleLang`), exact lattice sizes (`5` for union lattices and `6`
  for intersection lattices in `card_unionLattices_exampleLang` and
  `card_interLattices_exampleLang`), and an instantiation of Brzozowski's theorem on the
  átomaton (`exampleAtomaton_brzozowski_witness`).
- **Maximal-complexity witness (`n = 3 > 2`)**: `maxComplexLang` with `3` left quotients,
  `|Latt(L, ∪, L)| = |Latt(L, ∩, L)| = 8 = 2³`, and `6 = 2·3` distinct extremal left atoms
  witnessing Propositions 14–15 and Corollary 16 (`maxComplexLang_witness`).

## Upstream Libraries Used

- `Mathlib.Computability.Language`, `Mathlib.Computability.DFA`,
  `Mathlib.Computability.NFA`, `Mathlib.Computability.MyhillNerode` (`Language`,
  `Language.IsRegular`, `Language.leftQuotient`, `Language.reverse`, `Language.toDFA`,
  `DFA`, `NFA`, `NFA.reverse`, `NFA.toDFA`)
- `Mathlib.Order.OrderDual`, `Mathlib.Order.Hom.Basic`, `Mathlib.Order.Hom.Lattice`
  (`OrderDual`, `OrderIso`, complete lattices)
- `Mathlib.Algebra.Order.Kleene`, `Mathlib.Data.Matrix.Basic`,
  `Mathlib.LinearAlgebra.Dual.Defs` (`IdemCommSemiring`, `Matrix`, `Module.Dual`)

## Structure

- [Papers/arxiv_2306_02491/](Papers/arxiv_2306_02491/) — root re-export module
- [Papers/arxiv_2306_02491/Defs.lean](Papers/arxiv_2306_02491/Defs.lean) — quotients, the four complete quotient lattices, automata
  predicates, atoms, and the átomaton
- [Papers/arxiv_2306_02491/AutomataAndAtoms.lean](Papers/arxiv_2306_02491/AutomataAndAtoms.lean) — Brzozowski's theorem (Proposition 2),
  átomaton and atom–quotient bijections (Proposition 3), atomic decompositions
  (Proposition 6), and Lemma 7
- [Papers/arxiv_2306_02491/LatticeDuality.lean](Papers/arxiv_2306_02491/LatticeDuality.lean) — explicit maps `Ψ`, `Ψ'`, `Φ`, `Φ'`,
  Lemmas 8–11, and Theorem 1
- [Papers/arxiv_2306_02491/Semimodules.lean](Papers/arxiv_2306_02491/Semimodules.lean) — Boolean semiring, self-duality of finite Boolean
  semimodules, Im–Khovanov pairing, Proposition 12, and Proposition 13
- [Papers/arxiv_2306_02491/Complexity.lean](Papers/arxiv_2306_02491/Complexity.lean) — cardinality bounds, Propositions 14–15, and
  Corollary 16
- [Papers/arxiv_2306_02491/Examples.lean](Papers/arxiv_2306_02491/Examples.lean) — running example `L = {ε, a, a², ba}` and maximal
  complexity witness for `n = 3`
