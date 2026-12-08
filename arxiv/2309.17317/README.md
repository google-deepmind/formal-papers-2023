# Groups $\Gamma_n^4$: algebraic properties (`arXiv:2309.17317v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of O. G. Styrt's paper *Groups $\Gamma_n^4$: algebraic properties* (`arXiv:2309.17317v1`), proving all definitions, lemmas, main theorem, and corollary under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2309_17317`.

## Source & Attribution

- **Title**: *Groups $\Gamma_n^4$: algebraic properties*
- **Author(s)**: O. G. Styrt
- **Copyright**: Copyright © 2023 O. G. Styrt (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.17317 (`arXiv:2309.17317v1`); arXiv math.AG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

None.

## Scope & Carrier Architecture

- Every compiled mathematical definition, relation, intermediate lemma (Lemmas 1–4), main theorem (Theorem 1), and corollary (Corollary 1) from `main.tex` (`arXiv:2309.17317v1`) is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Canonical carriers from Mathlib (`PresentedGroup`, `FreeGroup`, `Finset.powersetCard`, `Subgroup.centralizer`, `Subgroup.center`, `_root_.commutator`, `Group.IsNilpotent`, `IsPGroup`, `Multiplicative (ZMod 2)`) and TauCeti (`TauCeti.GroupTheory.ExponentPrime`) are reused directly.
- Non-vacuity is witnessed explicitly via `nontrivial_gamma4_of_four_le` and `nontrivial_gamma4_seven`, showing $\Gamma_n^4$ and $\Gamma_n^4 / (\Gamma_n^4)'$ are nontrivial for $n \ge 4$ (in particular $n = 7$).

## Module Map

- [Papers/arxiv_2309_17317/](Papers/arxiv_2309_17317/) — top-level umbrella module re-exporting all submodules.
- [Basic.lean](Papers/arxiv_2309_17317/Basic.lean) — generators `Gamma4Gen`, relators `Gamma4Rel` / `gamma4RelSet`, group `Gamma4`, support fibers `genSetOf`, Relations 1–4 (`pentagon_rel`, `pentagon_rel_alt`), cyclic pentagon equation `(1)` (`pentagon_cycle`), and generating set cardinality bound $|S| \le 3\binom{n}{4}$ (`finset_genSet_card_le`, `exists_finset_genSet_card_le`).
- [EquivalenceAndCentral.lean](Papers/arxiv_2309_17317/EquivalenceAndCentral.lean) — relation `conjRel` ($\sim_a$) and equivalence of conditions (1)–(4), Lemma 1 (`conjRel_of_mem_genSetOf_insert`, `conjRel_of_mem_iUnion_genSetOf`), Lemma 2 (`commElem`, `commElem_eq_commutator`, `commElem_mul_self`, `commElem_mem_center`), and central subgroup `centralCommSubgroup` ($H$).
- [QuotientCommutativity.lean](Papers/arxiv_2309_17317/QuotientCommutativity.lean) — commutator formulas for $[S_P, S_Q]$, Lemma 3 (`commute_quotHom_of_ne`), Lemma 4 (`commute_quotHom_of_mem_genSet`), commutativity of $\Gamma_n^4 / H$, and $(\Gamma_n^4)' = H$ (`commutator_eq_centralCommSubgroup`).
- [MainResults.lean](Papers/arxiv_2309_17317/MainResults.lean) — Theorem 1 (`commutator_le_center_and_elemAbelian`), Corollary 1 (`gamma4_nilpotent_finite_twoGroup`), individual component theorems, and non-triviality witnesses (`nontrivial_gamma4_of_four_le`, `nontrivial_gamma4_seven`).

## Formalized Results

| Source reference | Lean declaration(s) |
| :--- | :--- |
| Section 1: $\Gamma_n^4$, $S$, $S_P$, Relations 1–4, Eq. `(1)` | `Gamma4`, `gen`, `genSet`, `genSetOf`, `genSet_mul_self`, `commute_of_card_inter_le_two`, `gen_symm_left`, `gen_symm_right`, `gen_symm_swap`, `pentagon_rel`, `pentagon_rel_alt`, `pentagon_cycle`, `finset_genSet_card_le` |
| Section 2: equivalence $\sim_a$ | `conjRel`, `conjRel_iff_mem_centralizer`, `conjRel_iff_conj_eq`, `conjRel_iff_commutator_left`, `conjRel_iff_commutator_right`, `equivalence_conjRel` |
| Section 2, Lemma 1 (`\ref{eqv}`) | `conjRel_of_mem_genSetOf_insert`, `conjRel_of_mem_iUnion_genSetOf` |
| Section 2, Lemma 2 (`\ref{com}`) | `commElem`, `commElem_eq_commutator`, `commElem_inv`, `commElem_mul_self`, `commElem_mem_center` |
| Section 2: central subgroup $H$ | `centralCommSubgroup`, `centralCommSubgroup_le_center`, `centralCommSubgroup_normal`, `centralCommSubgroup_le_commutator`, `exists_finset_centralCommSubgroup_card_le` |
| Section 2, Lemma 3 (`\ref{codi}`) | `commutatorSet_genSetOf_of_card_inter_le_two`, `commutatorSet_genSetOf_of_card_inter_eq_three`, `commute_quotHom_of_ne`, `commutatorSet_quotHom_genSetOf_of_ne` |
| Section 2, Lemma 4 (`\ref{coal}`) | `commute_quotHom_of_mem_genSet` |
| Section 2: $H = (\Gamma_n^4)'$ | `isMulCommutative_quot_centralCommSubgroup`, `commutator_le_centralCommSubgroup`, `commutator_eq_centralCommSubgroup` |
| Theorem 1 (`\ref{main}`) | `commutator_le_center`, `exists_mulEquiv_commutator`, `exists_mulEquiv_quotient_commutator`, `commutator_le_center_and_elemAbelian` |
| Corollary 1 (`\ref{submain}`) | `gamma4_isNilpotent`, `gamma4_finite`, `gamma4_isPGroup`, `commutator_top_commutator_eq_bot`, `gamma4_pow_four_eq_one`, `gamma4_nilpotent_finite_twoGroup` |
| Non-triviality ($n \ge 4$, $n = 7$) | `nontrivial_gamma4_of_four_le`, `nontrivial_gamma4_seven` |
