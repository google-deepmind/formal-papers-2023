# Formalization of Denissov–Klyachko (`arXiv:2308.06837v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *The centre of a finitely generated strongly verbally closed group is almost always pure*
- **Author(s)**: Filipp D. Denissov, Anton A. Klyachko
- **Copyright**: Copyright © 2023 Filipp D. Denissov, Anton A. Klyachko (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.06837 (`arXiv:2308.06837v1`); DOI: https://doi.org/10.1093/qmath/haae038; Quarterly Journal of Mathematics, 75:3 (2024), 1149-1156
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Verification Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of Denissov–Klyachko
(`arXiv:2308.06837v1`), proved entirely **under standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`) with no external axiomatized pillars.

Every compiled definition, lemma, theorem, corollary, cited supporting result used in the paper's
proofs (Schanuel's prime-power extension of Chevalley's theorem `[Sch74]`, Oger's equivalence
`[O95]` for the maximality condition on direct factors, Theorem KMO `[KMO23]`, Schur's transfer
homomorphism `[Sch04]`, the Schur–Neumann equivalence `[Sch04]`/`[Neu51]`, and torsion-freeness of
Artin braid groups), and concrete non-strongly-verbally-closed example family in Sections 1–4 of
`SVC-CE-E.TEX` is formalized inside `namespace Papers.arxiv_2308_06837`. Open questions posed
for future research in Section 1 (whether the centre of every finitely generated strongly verbally
closed group is a direct factor, and whether a finitely generated non-abelian nilpotent strongly
verbally closed group exists) and historical survey citations in Section 1 not used in the paper's
proofs are outside the scope of proved theorems.

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2308_06837/` | Top-level umbrella importing all modules below. |
| `Papers/arxiv_2308_06837/Basic.lean` | Definitions of verbally closed, algebraically closed (`TauCeti.GroupAlgGeom.GX`/`V`), strongly verbally closed groups; pure (`p`-pure) and isolated subgroups; prime-power purity criterion; commuting subgroup products, direct factors, direct-factor heredity of strong verbal closedness, and infinite decomposability. |
| `Papers/arxiv_2308_06837/FunctionLemma.lean` | Schanuel's theorem (`[Sch74]`), explicit construction of `S = (ℤ/p^kℤ)^m \ p(ℤ/p^kℤ)^m` and low-degree zero-constant-term polynomial subgroup `F`, the Function Lemma, and the sharp constant-term power bound `k ≤ p^(k - 1)`. |
| `Papers/arxiv_2308_06837/SemidirectConstruction.lean` | Semidirect product `(S → H) ⋊ F`, diagonal embedding, free-group exponent-sum reduction via Nielsen transvections, the Verbal-closedness lemma, and the Algebraic-non-closedness lemma. |
| `Papers/arxiv_2308_06837/MainTheorem.lean` | Full Main Theorem (Section 2), simplified Main Theorem (Section 1), isolatedness under central torsion, and nontrivial strongly verbally closed witnesses `Multiplicative (ZMod p)` for every prime `p`. |
| `Papers/arxiv_2308_06837/DirectDecompositions.lean` | Central quotient decomposition of infinitely decomposable groups, Oger's equivalence (`SatisfiesMaxCondDirectFactors ↔ HasFiniteIndecomposableDecomp` when `Abelianization G` is finitely generated), solvable-group direct-factor ACC, and Corollary 1 (maximality, finite indecomposable, and solvable forms). |
| `Papers/arxiv_2308_06837/FiniteCenterSplitting.lean` | Pure subgroup splitting in finite abelian groups, Theorem KMO (`[KMO23]`), Schur's transfer homomorphism (`[Sch04]`), Schur–Neumann equivalence (`[Sch04]`/`[Neu51]`), and Corollary 2 (both finite-commutator and finite-index-centre forms). |
| `Papers/arxiv_2308_06837/BraidTorsionFree.lean` | Finite generation and torsion-freeness of Artin braid groups `TauCeti.BraidGroup n` via Garside central localization and the Brieskorn–Saito lattice order. |
| `Papers/arxiv_2308_06837/Examples.lean` | Concrete non-strongly-verbally-closed examples from Section 1: Klein-bottle group (`TauCeti.SurfaceGroup.Nonorientable 2 0` and presentation `⟨a, b | a^2 = b^2⟩`), all non-abelian braid groups `B_n` (`n ≥ 3`), `SL_n(ℤ)` for even `n ≥ 2` (with indecomposability of `PSL_n(ℤ)`), and finite nilpotent non-abelian groups. |

## Main Results Correspondence (`SVC-CE-E.TEX`, `arXiv:2308.06837v1`)

| Paper result | Lean declaration (`Papers.arxiv_2308_06837.*`) |
| :--- | :--- |
| Section 1, Algebraic closedness implies verbal closedness | `IsAlgebraicallyClosedIn.isVerballyClosed` |
| Section 1, Theorem KMO (`[KMO23]`) | `theorem_KMO` |
| Section 1, Finite nilpotent non-abelian groups not SVC | `finite_nilpotent_nonabelian_not_isStronglyVerballyClosed` |
| Section 1, Purity iff isolatedness (central torsion) | `isPure_center_iff_isIsolated` |
| Section 1, Main theorem (simplified form) | `main_theorem_simplified` |
| Section 1, Central quotient of infinitely decomposable group | `centralQuotient_decomp_of_isInfinitelyDecomposable` |
| Section 1, Oger's equivalence (`[O95]`) | `satisfiesMaxCondDirectFactors_iff_hasFiniteIndecomposableDecomp` |
| Section 1, Corollary 1 (general & solvable) | `corollary1_maxCond`, `corollary1_finiteIndecomposable`, `corollary1_solvable` |
| Section 1, Klein-bottle group not SVC | `kleinBottle_not_isStronglyVerballyClosed`, `kleinBottlePresented_not_isStronglyVerballyClosed` |
| Section 1, Non-abelian braid groups not SVC | `braidGroup_not_commutative_iff`, `braidGroup_not_isStronglyVerballyClosed` |
| Section 1, `SL_n(ℤ)` (even `n ≥ 2`) not SVC & `PSL_n(ℤ)` indecomposable | `psl_int_isIndecomposable`, `sl_int_not_isStronglyVerballyClosed` |
| Section 1, Schur–Neumann equivalence (`[Sch04]`/`[Neu51]`) | `finite_commutator_iff_finiteIndex_center` |
| Section 1 & Section 4, Corollary 2 | `corollary2`, `corollary2_of_finiteIndex_center` |
| Section 2, Abelian subgroup pure iff `p`-pure for all primes `p` | `isPure_iff_forall_prime_isPPure` |
| Section 2, Main theorem (full form) | `main_theorem`, `main_theorem_escapeSet_not_subset_center` |
| Sections 2 & 3, Verbal-closedness lemma | `verbal_closedness_lemma` |
| Sections 2 & 3, Algebraic-non-closedness lemma | `algebraic_non_closedness_lemma` |
| Sections 2 & 3, Function lemma & Schanuel's theorem (`[Sch74]`) | `function_lemma`, `schanuel_exists_nonzero_bool_root` |
| Section 4, Schur's transfer homomorphism (`[Sch04]`) | `transferPowHom`, `transferPowHom_apply` |
| Section 4, Direct factors of SVC groups are SVC | `IsStronglyVerballyClosed.of_mulEquiv_prod_left`, `IsStronglyVerballyClosed.of_mulEquiv_prod_right` |

## Formalization Notes

See [Formalization Notes](#formalization-notes) for formalization notes on `arXiv:2308.06837v1`.

All theorem, lemma, and corollary statements in Filipp D. Denissov and Anton A. Klyachko,
*The centre of a finitely generated strongly verbally closed group is almost always pure*
(`arXiv:2308.06837v1`, `SVC-CE-E.TEX`), hold verbatim and are
formalized as stated under standard Lean axioms.

### 1. Strict vs. non-strict inequality in the proof of the Function Lemma

- **Source location**: `SVC-CE-E.TEX` (`arXiv:2308.06837v1`),
  Section 3 (*Proof of the function lemma*), line 736.
- **Discrepancy**: Given a prime $p$ and a positive integer $k \in \mathbb{N}$ (where Section 1
  defines $\mathbb{N}$ as the set of positive integers), the proof takes a polynomial
  $g \in \mathbb{Z}[x_1, \dots, x_n]$ with $g(0) \in p\mathbb{Z}_{p^k}$ and writes that
  $g^{p^{k-1}}$ takes value $0$ at $0$ in $\mathbb{Z}_{p^k}$ *"because $p^{k-1} > k$"*. The strict
  inequality $p^{k-1} > k$ does not hold when $k = 1$ (for any prime $p$, $p^{1-1} = 1 = k$) or
  when $(p, k) = (2, 2)$ ($2^{2-1} = 2 = k$).
- **Counterexample in Lean**: `Papers.arxiv_2308_06837.not_lt_prime_pow_pred_counterexamples`
  (`Papers/arxiv_2308_06837/FunctionLemma.lean`), verifying
  `∀ p : ℕ, p.Prime → ¬ (1 < p ^ (1 - 1))` and `¬ (2 < 2 ^ (2 - 1))`.
- **Sharp repair**: The non-strict inequality $p^{k-1} \ge k$ holds for every prime $p$ and every
  integer $k \ge 1$ (`Papers.arxiv_2308_06837.le_prime_pow_pred`), and already implies
  $a^{p^{k-1}} = 0$ in $\mathbb{Z}/p^k\mathbb{Z}$ for every multiple $a$ of $p$
  (`Papers.arxiv_2308_06837.pow_prime_pow_pred_eq_zero_of_dvd`). In the formalization of
  `lowDegZeroConstPolySubgroup_exists_eq_one`, the lifted polynomial $g$ is moreover constructed
  directly with zero constant term, so the Function Lemma and all downstream results are
  completely unaffected.
