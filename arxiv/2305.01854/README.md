# Lean 4 Formalization: *The free Eggert-operad and an operadic description of groups* (`arXiv:2305.01854v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

None. All compiled mathematical definitions, hypotheses, statements, and proofs in `main.tex` (`arXiv:2305.01854v2`) are formalized faithfully under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *The free Eggert-operad and an operadic description of groups*
- **Author(s)**: Roman Haak
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2305.01854 (`arXiv:2305.01854v2`); arXiv math.KT (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

This formalization covers all compiled mathematical definitions, lemmas, propositions, theorems, examples, notations, and mathematical remarks in Sections 1–4 of `main.tex` (`arXiv:2305.01854v2`). All declarations are isolated inside `namespace Papers.arxiv_2305_01854` and proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero additional axioms.

Where standard upstream structures exist, statements use Mathlib and TauCeti carriers directly (`CategoryTheory.Category`, `CategoryTheory.MonoidalCategory`, `CategoryTheory.Functor.Monoidal`, `CategoryTheory.Quotient`, `CategoryTheory.Congruence`, `TauCeti.CategoryTheory.Quotient.HomRel.IsMonoidal`, `Group`, and `Equiv.Perm (Fin 3)`).

## Module Inventory & Source Correspondence

| Module | Paper Section | Core Declarations & Formalized Results |
|:--- |:--- |:--- |
| `Papers/arxiv_2305_01854/` | Root export | Public umbrella importing all nine modules of the formalization |
| `Preliminaries.lean` | §1 (Notation 1.1, Defs. 1.2–1.3, 1.7–1.9, 1.12–1.13; Exs. 1.4–1.6, 1.11; Rem. 1.10 prose) | `Tuple`, `BiindexedSet`, `Preoperad` (with `Category` and `MonoidalCategory` instances on `Preoperad.Obj`), `map0`, `map0Op`, `end0`, `PreoperadHom` (with `Functor.Monoidal`), `seMap`, `heMap`, `Preoperad.tensorPow`, `EggertOperad`, `end0Operad`, `EggertOperadHom`, `OperadAlgebra` |
| `Words.lean` | §2.1 (Defs. 2.1, 2.3–2.4; Rem. 2.2; Lemmas 2.5–2.6) | `Word`, `WordHom`, `WordsObj` (`Category`), `Word.stdPrefix` & uniqueness of standard decompositions, arity shifts `Word.shiftLeft`/`shiftRight`/`shiftBoth`, `Word.tensorPow`, elementary equivalences `elemRel`/`WordSim`, `WordApprox` (`N_{0, X}`), shift stability, `word_interchange_approx` |
| `FactorOperad.lean` | §3 (Defs. 3.1–3.3; Lemma 3.4) | `IsPreoperadCongruence`, `IsMultiplicativeCongruence`, `toHomRel` (`CategoryTheory.Congruence`, `HomRel.IsMonoidal`), `factorPreoperad`, `factorObjQuotientEquivalence`, `hatSet`, `equivGenSet`, `factorOperad`, `factorOperadBy`, `liftFactorOperadBy`, `existsUnique_factorOperadBy_lift`, `factorOperadByHomEquiv` |
| `FreeOperadBase.lean` | §2.2 (Defs. 2.7, 2.13, 2.15; Rems. 2.8, 2.10; Lemmas 2.9, 2.11–2.12, 2.14) | `FreePreHom`, `freePreoperad`, `freePreObjQuotientEquivalence`, zero-length word and tensor laws, braiding/branching lemmas, `freeStructHom`, `freeOperad` |
| `FreeOperad.lean` | §2.3 & §3 (Defs. 2.16, 3.5; Theorem 2.17) | `freeGen`, `freeIncl`, `evalWord`, `liftFreeOperad`, `existsUnique_freeOperad_lift`, `freeOperadHomEquiv`, `presentedOperad` (`op⟨X \| Y⟩`), `presentedOperadQuotHom`, `existsUnique_presentedOperad_lift` |
| `GroupOperad.lean` | §4 preamble & §4.1 (Defs. 4.1–4.2) | `GroupGen`, `groupGenSet`, `groupMulEnd`, `groupUnitEnd`, `groupInvEnd`, `fTwo`, `fZero`, `diagMap`, `constMap`, `groupRel1Lhs`..`groupRel5Rhs`, `groupRelSet`, `groupFpOperad` (`GROUP_0^fp`), and the five defining operadic group identities |
| `GroupAlgebra.lean` | §4.1 (Theorems 4.3–4.4) | `groupOfGroupFpHom`, `OperadAlgebra.toGroup`, `groupToGroupFpHom`, `groupToOperadAlgebra`, `existsUnique_groupFpHom_of_group`, `groupFpHomEquivGroup`, and the `Equiv.Perm (Fin 3)` witness proving `groupFpMul_ne_swap_comp_groupFpMul` and `groupFpInv_ne_id` |
| `GroupOperadProps.lean` | §4.2 (Lemmas 4.5–4.9; Rem. 4.10 prose) | `freeGroup_fTwo_*` and `groupFp_fTwo_*` identities, `groupFp_unit_unique`, `groupFp_inv_unique`, `groupFp_unit_comp_inv`, `groupFp_inv_comp_inv` |
| `GroupLeftPresentation.lean` | §4.2 (Def. 4.11; Lemma 4.12; Prop. 4.13; Rem. 4.14 prose) | `groupLeftRelSet` (`Z_G`), `groupLeftRelSet_subset_groupRelSet`, `equivGenSet_groupLeftRelSet_eq_groupRelSet`, `presentedOperad_groupRelSet_eq_groupLeftRelSet`, `groupFpOperad_eq_presentedOperad_groupLeftRelSet` |

Remarks 1.10, 4.10, and 4.14 in the source are expository remarks comparing Eggert-operads with Mac Lane PROPs and relating the operadic proofs to classical group-theoretic arguments; their mathematical assertions are covered by the corresponding definitions, lemmas, and propositions listed above.

## Build & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2305_01854'
lake exe axioms --module 'Papers.arxiv_2305_01854'
```
