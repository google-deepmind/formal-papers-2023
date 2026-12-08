# Some characterizations of ergodicity in Riesz spaces (`arXiv:2312.12454`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Some characterizations of ergodicity in Riesz spaces*
- **Author(s)**: Youssef Azouzi, Marwa Masmoudi
- **Copyright**: Copyright © 2023 Youssef Azouzi, Marwa Masmoudi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.12454 (`arXiv:2312.12454v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization proves every numbered definition, lemma, theorem, and quantitative remark from the source paper inside `namespace Papers.arxiv_2312_12454` **strictly under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms. All prerequisites from Riesz space theory—including Freudenthal's spectral theorem, `E_e` functional calculus (`idealMul`, `idealRpow`), universal completion `E^u`, `L^1(T)`, `T`-universal completeness, `L^p(T)` and `L^\infty(T)` spaces, Hölder's inequality, and the `L^q(T) \to L^\infty(T)` norm identification theorem—are also proved unconditionally under standard Lean axioms.

Non-vacuity is witnessed across both the classical measure-theoretic setting (`boolSwap` on `Bool` with `uniformBoolMeasure`) and the Riesz-space setting (`fin2SwapSystem` on `Fin 2 → ℝ` with the coordinate-swap operator and two-point conditional expectation `avgFin2`).

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2312_12454/` | Root module re-exporting the entire paper formalization |
| `Papers/arxiv_2312_12454/ClassicalErgodicity.lean` | Theorem 5 (Section 3): classical measure-space characterizations of ergodicity + `Bool` non-vacuity witness |
| `Papers/arxiv_2312_12454/Preliminaries.lean` | Section 2 preliminaries (`CondExpPreservingSystem`), Definition 1 (`IsErgodic`), Lemma 2 (component characterization of ergodicity), Lemma 3 (`ST = T`), Lemma 4 (`Tp = p` for component `Tp`), `fin2SwapSystem`, and `fin2IdSystem` |
| `Papers/arxiv_2312_12454/ConditionalErgodicity.lean` | Theorem 7 (Section 3) and Remark 8(1) symmetric-difference comparison |
| `Papers/arxiv_2312_12454/ExtensionL1.lean` | Theorem 9 (Section 4): unique order-continuous Riesz homomorphism extension `extL1Op` to `L^1(T)` satisfying `extCondExp_extL1Op` |
| `Papers/arxiv_2312_12454/MaximalErgodic.lean` | Order-continuity helpers and the Maximal Ergodic Lemma (`maximal_ergodic_lemma`) |
| `Papers/arxiv_2312_12454/BirkhoffL1.lean` | Level-set orthogonal partition, uniform lateral bound, and invariant truncations of `cesaroLimsup`/`cesaroLiminf` |
| `Papers/arxiv_2312_12454/ErgodicityL1.lean` | Birkhoff Individual Ergodic Theorem on `L^1(T)` (`cesaroLimitL1`) and Theorem 10 (Section 4) |
| `Papers/arxiv_2312_12454/LpIsometry.lean` | Theorem 11 (Section 5): `L^q(T)` invariance and vector-valued norm isometry for `q ∈ [1, ∞]` |
| `Papers/arxiv_2312_12454/ErgodicEquivalences.lean` | Theorem 12 (Section 5): six-way characterization of ergodicity and pairwise equivalence corollaries |

## Source-to-Lean Correspondence

| Paper Result | Primary Lean Declaration(s) in `Papers.arxiv_2312_12454` |
|:--- |:--- |
| Definition 1 (Section 2: ergodicity of `(E, T, S, e)`) | `CondExpPreservingSystem`, `CondExpPreservingSystem.IsErgodic`, `CondExpPreservingSystem.isErgodic_iff_invariantSet_subset_range` |
| Lemma 2 (Section 2: component characterization of ergodicity) | `CondExpPreservingSystem.isErgodic_iff_forall_isFragment` |
| Lemma 3 (Section 2: `Sf = f` on `R(T)`) | `CondExpPreservingSystem.op_eq_self_of_mem_range`, `CondExpPreservingSystem.op_map` |
| Lemma 4 (Section 2: `Tp` component implies `Tp = p`) | `map_eq_self_of_isFragment_map` |
| Theorem 5 (Section 3: classical probability characterizations) | `theorem5_classical_ergodic_tfae`, `ergodic_iff_forall_symmDiff_measure_zero`, `ergodic_iff_forall_measure_iUnion_preimage_eq_one` |
| Theorem 7 (Section 3: Riesz-space component characterizations) | `CondExpPreservingSystem.theorem7_ergodic_tfae`, `CondExpPreservingSystem.isErgodic_iff_forall_isFragment_map_mul_eq_zero`, `CondExpPreservingSystem.isErgodic_iff_forall_isFragment_latticeSup_iterate_mem_range` |
| Remark 8(1) (Section 3: comparison with symmetric-difference vanishing) | `CondExpPreservingSystem.map_idealPosMul_sub_nonneg_left`, `CondExpPreservingSystem.map_idealPosMul_sub_nonneg_right`, `CondExpPreservingSystem.map_idealPosMul_sub_eq_zero_of_symmDiff` |
| Theorem 9 (Section 4: extension of `S` to `L^1(T)`) | `CondExpPreservingSystem.extL1Op`, `CondExpPreservingSystem.isLatticeHom_extL1Op`, `CondExpPreservingSystem.isOrderContinuous_extL1Op`, `CondExpPreservingSystem.extCondExp_extL1Op`, `CondExpPreservingSystem.extL1System`, `CondExpPreservingSystem.extL1Op_unique` |
| Theorem 10 (Section 4: Birkhoff ergodic characterization on `L^1(T)`) | `CondExpPreservingSystem.cesaroLimitL1`, `CondExpPreservingSystem.orderTendsto_cesaroMean_cesaroLimitL1`, `CondExpPreservingSystem.isErgodic_iff_forall_cesaroLimitL1_eq_extCondExp`, `CondExpPreservingSystem.isErgodic_iff_forall_orderTendsto_cesaroMean_extCondExp` |
| Theorem 11 (Section 5: `L^q(T)` invariance and isometry, `q ∈ [1, ∞]`) | `CondExpPreservingSystem.op_mem_lpSpace`, `CondExpPreservingSystem.extLpOp`, `CondExpPreservingSystem.lpNorm_extL1Op_eq`, `CondExpPreservingSystem.lpNorm_extLpOp_eq`, `CondExpPreservingSystem.op_mem_lInftySpace`, `CondExpPreservingSystem.extLInftyOp`, `CondExpPreservingSystem.lInftyNorm_extL1Op_eq`, `CondExpPreservingSystem.lInftyNorm_extLInftyOp_eq` |
| Theorem 12 (Section 5: six-way characterization of ergodicity) | `CondExpPreservingSystem.theorem12_ergodic_tfae`, `CondExpPreservingSystem.isErgodic_iff_forall_orderTendsto_extCondExp_mul`, `CondExpPreservingSystem.isErgodic_iff_forall_principalOrderIdeal_orderTendsto_map_idealMul`, `CondExpPreservingSystem.isErgodic_iff_forall_isFragment_orderTendsto_map_idealMul`, `CondExpPreservingSystem.isErgodic_iff_forall_principalOrderIdeal_orderTendsto_map_idealMul_self`, `CondExpPreservingSystem.isErgodic_iff_forall_isFragment_orderTendsto_map_idealMul_self` |

## Upstream Reusable Foundations

Shared Riesz-space, universal-completion, and commutative $f$-algebra and vector-valued $L^p(T)$ foundations supporting this paper live in:

- `PaperLib/Algebra/VectorLattice/{Freudenthal,OrderIdealMul,OrderIdealAlgebra,OrderIdealRpow,IdealRpowContinuity}.lean`
- `PaperLib/Probability/Ergodic/Riesz/{CondExp,OrthPartition,UniversalCompletion,UniversalCompleteness,UniversalEmbed,UniversalRpow,L1Space,TUniversalComplete,LpSpace,LInftySpace,LInftyIdentification}.lean`
