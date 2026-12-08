# Finite-Dimensional Nilpotent Lie Superalgebras of Class Two and Skew-Supersymmetric Bilinear Maps (`arXiv:2303.15088v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *"Finite-dimensional nilpotent Lie superalgebras of class two and skew-supersymmetric bilinear maps"* by Ibrahem Yakzan Hasan and Rudra Narayan Padhan (`arXiv:2303.15088v1`).

## Source & Attribution

- **Title**: *Finite-dimensional nilpotent Lie superalgebras of class two and skew-supersymmetric bilinear maps*
- **Author(s)**: Ibrahem Yakzan Hasan, Rudra Narayan Padhan
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2303.15088 (`arXiv:2303.15088v1`); arXiv math.RA (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Module Layout

Every compiled definition, lemma, proposition, theorem, and corollary of `main.tex` is formalized in `namespace Papers.arxiv_2303_15088`, exported by `Papers/arxiv_2303_15088/`, building on general Lie superalgebra foundations added to `PaperLib/Algebra/LieSuperalgebra/`.

### Shared Foundations (`PaperLib/Algebra/LieSuperalgebra/`)

- `HomQuotient.lean`: quotient universal properties (`mkQ`, `quotientLift`, `quotientKerEquivRange`), direct products, subalgebras, abelian/class-two nilpotency, central extensions, capability, and epicenters on canonical `LieSuperalgebra.Equiv` and `LieSuperalgebra.quotientLieSuperalgebra`.
- `FreePresentation.lean`: free Lie superalgebras (`LieSuperalgebra.FreeLieSuperalgebra`), free presentations, and Hopf-style central ideal kernels.
- `SchurMultiplier.lean`: Schur multiplier `M(L)` of a Lie superalgebra via free presentations and functoriality.
- `Heisenberg.lean`: Heisenberg and generalized Heisenberg Lie superalgebras, together with the canonical even-center models `H(m, n)` (`evenHeisenbergModel`) and odd-center models `H_m` (`oddHeisenbergModel`).

### Paper Modules (`Papers/arxiv-2303.15088/`)

- `HeisenbergDecomposition.lean`, `HeisenbergClassification.lean`, `HeisenbergCapability.lean`: classification of even- and odd-center Heisenberg Lie superalgebras (Theorems 1.1, 1.2) and capability criteria for abelian and Heisenberg Lie superalgebras (Theorems 1.4, 1.5, 1.6).
- `RankOneDecomposition.lean`, `RankOneCapabilityModels.lean`, `RankOneStructure.lean`: structure and capability of finite-dimensional nilpotent Lie superalgebras with one-dimensional derived subalgebra (Theorem 1.7).
- `CNilpotentMultiplier.lean`: relative lower central series, `c`-nilpotent multipliers, and the exact sequences of Lemma 1.8.
- `GaneaTensorExtension.lean`, `GaneaSequence.lean`, `EpicenterCharacterization.lean`: central-ideal exact sequences (Lemma 1.9), the Ganea-type exact sequence for class-two nilpotent Lie superalgebras (Theorem 1.10), and the epicenter characterization (Lemma 1.11, Corollary 1.12, Theorem 1.14).
- `CategoryEquivalenceDefs.lean`, `CategoryEquivalence.lean`: the categories `𝒮𝒩₂` and `𝒮𝒮𝒦ℰ`, the functor `B : 𝒮𝒩₂ → 𝒮𝒮𝒦ℰ`, fullness, essential surjectivity, isomorphism reflection, and dimension-graded restrictions (Definition 2.2, Theorems 2.3, 2.5, and Corollaries 2.4, 2.6).
- `SuperExteriorMultiplier.lean`, `DecomposableJacobiator.lean`, `SSKEMultiplierEpicenter.lean`: super-exterior wedge product, Jacobiator submodule `J(f)`, Schur multiplier and epicenter of an `SSKEObj`, and identification `Z*(L) ≅ Z*(B(L))` (Definition 3.2, Proposition 3.3, Lemma 3.5 and corollaries).
- `MaximalRankHeisenberg.lean`: generalized Heisenberg criterion via maximal rank of skew-supersymmetric bilinear maps (Theorem 3.7 and Corollaries 3.8, 3.9).
- `CentralSumSSKE.lean`: central sums `L = H ⋄ K`, correspondence with decomposable bilinear maps (Theorem 3.10), and epicenter bounds for decomposable maps (Lemmas 3.13, 3.15, 3.16).
- `RankOneSSKE.lean`: rank-one skew-supersymmetric bilinear maps and their epicenters (Theorem 3.11).
- `CentralSumRankTwoSSKE.lean`, `CentralSumRankTwo.lean`: central-sum decomposition criteria for rank-two generalized Heisenberg Lie superalgebras (Lemma 3.14), epicenter decomposition for rank-two decomposable maps (Theorem 3.17), and Theorem 3.18 classifying `Z*(L)` and direct-product structure for central sums `L = H ⋄ K` (`final_theorem_centralSum_rank_two`), together with concrete non-vacuity witnesses.

## Formalization Notes

During formalization of `main.tex` (`arXiv:2303.15088v1`), five groups of compiled statements required additional sharp hypotheses or refinements to hold as stated, and two minor typographical slips in the source preprint were repaired. For each substantive adjustment below, we provide both a formal counterexample to the unamended statement (proved under standard Lean axioms) and a complete proof of the sharp repaired statement and all downstream results:

1. **Classification of even-center Heisenberg Lie superalgebras (Theorem 1.1, `main.tex:144–149`) and downstream scope**: Classifying every even-center Heisenberg Lie superalgebra up to isomorphism as `H(m, n)` requires the base field `F` to be quadratically closed (`∀ a : F, ∃ b : F, b * b = a`) in addition to `char F ≠ 2`, since the odd symmetric bilinear form cannot otherwise be diagonalized to standard unit squares. Over `ℝ`, a `(1 | 2)`-dimensional form of indefinite signature yields an even-center Heisenberg Lie superalgebra not isomorphic to any `H(m, n)`: formalized in `Papers.arxiv_2303_15088.counterexample_evenHeisenberg_classification_real`, with the sharp classification over quadratically closed fields proved in `Papers.arxiv_2303_15088.evenHeisenberg_classification`. Downstream, this quadratic-closure hypothesis is also inherited by the even-center classification and capability statements in Theorem 1.7 (`rank_one_nilpotent_iso_evenHeisenberg_prod_abelian`, `rank_one_nilpotent_classification_and_capable`), Theorem 3.11(1, 3) (`the3_14_part1`, `the3_14_part3`), Theorem 3.17 (`the3_20`), and Theorem 3.18 (`final_theorem_centralSum_rank_two_part2`, `final_theorem_centralSum_rank_two`).
2. **Decomposability, the functor `B : 𝒮𝒩₂ → 𝒮𝒮𝒦ℰ`, and parameter bounds (Definition 2.2, `main.tex:459–462`; Theorem 2.3, `main.tex:539–548`; Corollary 2.4; Theorem 2.5 and Corollary 2.6, `main.tex:600–626`)**:
   - Without requiring `W₁` and `W₂` to be nontrivial (or nondegeneracy of `f`), a decomposable map can have a trivial target summand `W₂ = 0`; see `Papers.arxiv_2303_15088.exists_isDecomposableSSKE_subsingleton_W₂`.
   - The functor `B : 𝒮𝒩₂ → 𝒮𝒮𝒦ℰ` is full (`Papers.arxiv_2303_15088.functorB_full`), essentially surjective (`Papers.arxiv_2303_15088.functorB_essSurj`), and reflects isomorphisms (`Papers.arxiv_2303_15088.functorB_reflectsIsomorphisms`, yielding the isomorphism-class bijection `Papers.arxiv_2303_15088.nonempty_iso_iff_functorB`, and similarly for the dimension-graded restriction), but it is not faithful on morphisms because distinct Lie superalgebra homomorphisms differing by a central shift `L/L² → L²` induce the same morphism in `𝒮𝒮𝒦ℰ`: formalized in `Papers.arxiv_2303_15088.not_faithful_functorB` (and `Papers.arxiv_2303_15088.not_faithful_restrictedFunctorB`).
   - For the dimension-graded restriction (Theorem 2.5, `main.tex:600`), the source writes `1 ≤ r < m` and `1 ≤ s < n`, excluding purely even or purely odd derived subalgebras (`r = 0` or `s = 0`). The formalization uses the exact non-emptiness conditions `r ≤ m` and `s ≤ n` in `restrictedFunctorL` and `restrictedFunctorB_essSurj`.
3. **Maximal-rank criterion for even-target bilinear maps (Corollary 3.8, `main.tex:838–840`)**: The maximal-rank bound forcing `L_f` to be generalized Heisenberg requires `m ≠ 1` (at superdimension `(1 | 1)`, `dim(V₀ ∧ V₀) + dim(S² V₁) = 0 + 1 = 1` does not force nondegeneracy on `V₀`): formalized in `Papers.arxiv_2303_15088.counterexample_evenMaxRank_one_one`, with the sharp repaired corollary requiring `m ≠ 1` proved in `Papers.arxiv_2303_15088.isGeneralizedHeisenberg_ofSSKEObj_of_isEvenSSKE`.
4. **Jacobiator submodule of rank-one decomposable maps (Theorem 3.11(3), `main.tex:980`)**: Over a quadratically closed field (`char F ≠ 2, 3`), the literal claim that `X_f = D₂ ⊗ W` whenever `dim D₁ ∈ {(2 | 0), (1 | 1), (0 | 2)}` fails for both `(0 | 2)` and `(1 | 1)`:
   - For `dim D₁ = (0 | 2)`, `H(0, 2) × A(1 | 0)` (with `dim W = (1 | 0)`) has `X_f = ⊤ ≠ D₂ ⊗ W` (non-capable): formalized in `Papers.arxiv_2303_15088.counterexample_the3_14_zero_two`.
   - For `dim D₁ = (1 | 1)`, `H₁ × A(1 | 0)` (with `dim W = (0 | 1)`) has `X_f = ((V₁ ∩ D₁) ⊕ D₂) ⊗ W`, strictly between `D₂ ⊗ W` and `⊤`: formalized in `Papers.arxiv_2303_15088.counterexample_the3_14_one_one`.
   Additionally, `U ⊗ W` in the final sentence of Theorem 3.11(3) is a typographical slip for `V ⊗ W` (formalized as `⊤ : Submodule F (A.V ⊗[F] A.W)`). The sharp classification of `X_f` across all cases is proved in `Papers.arxiv_2303_15088.the3_14_part3`.
5. **Central sums of generalized Heisenberg Lie superalgebras (Lemma 3.14, `main.tex:1064–1070`)**: For a generalized Heisenberg Lie superalgebra `L = H ⋄ K` of rank at least `2`:
   - Part (1) (`H` and `K` are generalized Heisenberg) requires `H ∩ K ≤ [H, H] ∩ [K, K]`; without it, `L = H(1, 0) × H(1, 0)` over `ℚ` with `H = H(1, 0) × Z(H(1, 0))` and `K = 0 × H(1, 0)` gives non-central summands where `H` is not generalized Heisenberg: formalized in `Papers.arxiv_2303_15088.counterexample_lem3_15_part1`, with the sharp repaired statement proved in `Papers.arxiv_2303_15088.lem3_15_part1`.
   - Part (2) (`f_L` is a decomposable nondegenerate object of `𝒮𝒮𝒦ℰ`) requires both summands to be non-central (`¬ H ≤ Z(L) ∧ ¬ K ≤ Z(L)`); even nontrivial `H = L` and `K = Z(L)` on the indecomposable rank-`2` generalized Heisenberg algebra `L_f` over `ℚ` satisfy `L = H ⋄ K` while `f_L` is indecomposable: formalized in `Papers.arxiv_2303_15088.counterexample_lem3_15_part2`, with the sharp repaired statement proved in `Papers.arxiv_2303_15088.lem3_15_part2`.
6. **Typographical slip in Lemma 1.9(2) (`main.tex:259`)**: The source states `H ⊆ Z^*(H)` in part (2), which is a typographical slip for `H ⊆ Z^*(L)` (`H ≤ epicenter.{u} ℒ`); this is formalized in `Papers.arxiv_2303_15088.centralIdeal_le_epicenter_iff_range_centralExtensionMap_eq_bot` and `Papers.arxiv_2303_15088.centralIdeal_exact_seq_and_epicenter`.
