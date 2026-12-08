# Koopman Embedding and Super-Linearization Counterexamples with Isolated Equilibria (`arXiv:2306.15126v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete `sorry`-free Lean 4 formalization of Philip Arathoon and Matthew D. Kvalheim,
*Koopman Embedding and Super-Linearization Counterexamples with Isolated Equilibria*,
`arXiv:2306.15126v2` (`2023-06-26`, compiled source `bridge.tex`,
lines 138–384; no external figure files are included in the source archive). All theorems are
proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

No mathematical statement discrepancies or formalization notes were required when formalizing Philip Arathoon
and Matthew D. Kvalheim, *Koopman Embedding and Super-Linearization Counterexamples with Isolated
Equilibria*, `arXiv:2306.15126v2` (`2023-06-26`, compiled source
`bridge.tex`, lines 138–384). Every proposition, theorem, example,
and remark in the compiled source holds verbatim as formalized.

### Minor Formalization Realization Notes

1. **Explicit `C^∞` bridge transition functions (`HyperbolicSaddleBridge.lean`)**:
   In `bridge.tex` (lines 214–218 and 229–231), the connecting curve `γ` in the plane `y = 0`
   between adjacent levels `z = m` and `z = m + 1` is described qualitatively via standard smooth
   cutoff functions (Lee 2013, Ch. 2). In `HyperbolicSaddleBridge.lean`, `γ` is
   realized explicitly using `Real.smoothTransition` (`smoothBlend`, `bridgeWave`, `cellDrop`),
   yielding explicit `C^∞` formulas whose derivatives and range bounds are verified analytically.
2. **Explicit positive constant `M` in Theorem 1 (`GeneralPolynomialTaming.lean`)**:
   In `bridge.tex` (lines 290–296), `M` is chosen as any positive constant strictly larger than
   `max_{(x, z) ∈ R} |x · Q_l'(z)|` on a closed rectangle `R` in `y = 0` with `|x| < 1` containing
   all turns of `γ`. Because `|x| ≤ 1` on the bridge turns (`|bridgeWave l s| ≤ 1`),
   `GeneralPolynomialTaming.lean` instantiates this bound explicitly as
   `M = (⨆ z ∈ Set.Icc (0 : ℝ) (l - 1), |deriv (bridgeTurnPoly l) z|) + 1`.

## Source & Attribution

- **Title**: *Koopman Embedding and Super-Linearization Counterexamples with Isolated Equilibria*
- **Author(s)**: Philip Arathoon, Matthew D. Kvalheim
- **Copyright**: Copyright © 2023 Philip Arathoon, Matthew D. Kvalheim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.15126 (`arXiv:2306.15126v2`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  (including Formalization Notes) are an AI-generated mathematical formalization adapted from the source
  preprint. No endorsement by or affiliation with the original authors or copyright holders is
  implied.

## Mathematical Scope

This formalization covers every definition, proposition, theorem, example, and remark in
`arXiv:2306.15126v2`:

1. **Linearizing, super-linearizing, and graphlike embeddings & Koopman eigenfunctions**
   (general foundations in `PaperLib.Dynamics.Flow.{KoopmanLinearization,KoopmanObstructions,GraphlikeEmbedding,PolynomialTaming}`):
   - Smooth flows `_root_.Flow ℝ M`, equivariant maps (`IsEquivariantFlow`), smooth conjugacy
     (`IsSmoothConjugacy`), linearizing embeddings (`IsLinearizingEmbeddingIn`,
     `IsLinearizingEmbedding`), super-linearizing embeddings (`IsSuperLinearizingEmbedding`,
     `IsGlobalSuperLinearizingEmbedding`), and graphlike embeddings (`IsGraphlikeEmbedding`,
     `IsGlobalGraphlikeEmbedding`).
   - Remark 1 (`bridge.tex` lines 188–190): diffeomorphism invariance of linearizability vs.
     non-invariance of super-linearizability (`exists_diffeomorph_not_superLinearizingForm`), and
     equivalence of graphlike linearizability up to smooth conjugacy
     (`exists_globalSmoothConjugacy_globalSuperLinearizing_of_transverseLinearSlice`).
   - Koopman eigenfunctions (`IsKoopmanEigenfunction`), finite-dimensional Koopman-invariant
     subspaces (`IsKoopmanInvariantSubspace`, `linearizingPullbackSubspace`), and dynamical
     obstructions (`not_isLinearizingEmbeddingIn_of_connectingOrbit`,
     `not_isLinearizingEmbeddingIn_of_two_locallyAttracting`, `bridge.tex` lines 315–324).
   - Veronese polynomial embedding `veroneseDelta d m : (Fin d → ℝ) → SymPolySpace d m` (`Δ^m`),
     `GL`-equivariance (`isEquivariantFlow_veroneseDelta`), polynomial taming (`IsPolynomiallyTamed`),
     and Proposition 1 (`only_prop`,
     `isPolynomiallyTamed_iff_exists_transverseLinearSlice_veroneseDelta`).

2. **Stacked saddle-center bridge flows (`Papers.arxiv_2306_15126`)**:
   - **Example 1 (`first_example`) & Remark 2 (`extended`)**: 3D linear
     saddle-center generator `saddleCenterGen3` (`ẋ = y, ẏ = x, ż = 0`) and smooth stacked bridge
     surfaces `Σ^l` (`bridgeEmbed l : ℝ^2 → ℝ^3` for `l ≥ 2`) and `Σ^∞` (`bridgeEmbedInf`),
     yielding `C^∞` planar flows `planarMultiEquilibriaFlow`, `planarTwoEquilibriaFlow`, and
     `planarCountableEquilibriaFlow` with `l` (respectively countably infinitely many) isolated
     equilibria `(2j - 1, 0)` and global `C^∞` Koopman eigenfunctions
     (`koopmanEigenfunctions_planarTwoEquilibriaFlow`).
   - **Remark 3 (`big_dim`)**: suspensions `suspendedMultiEquilibriaFlow` and
     `suspendedCountableEquilibriaFlow` on `ℝ^{2 + d}` (`ẇ = w`) preserving isolated equilibria
     and linearizing embeddings.
   - **Example 2 (`second_example`)**: degree-3 polynomial taming of `Σ^2` by
     `q(x, y, z) = y` and `p(x, y, z) = (z - 1/2)(x + 1 + y^2)`, giving a global smooth conjugacy
     of `planarTwoEquilibriaFlow` to a planar system with a global super-linearizing embedding
     into `P^3((ℝ^3)^*) ≅ ℝ^{20}` (`exists_superLinearizing_planarTwoEquilibriaFlow`).
   - **Remark 4 (`bridge.tex` lines 309–311)**: proof via the Fundamental Theorem of Algebra that
     `Σ^∞ ∩ {y = 0}` cannot be tamed by any polynomial (`not_exists_polyTaming_bridgeInfSliceZero`).
   - **Theorem 1 (`claim`, `bridge.tex` lines 193–195 and 284–302)**: degree-`(2l - 1)`
     polynomial taming of `Σ^l` (`isPolynomiallyTamed_bridgeEmbed`), base cases `n = 0`
     (`zeroEquilibriaFlow`) and `n = 1` (`oneEquilibriumFlow`), general `n ≥ 2` suspension
     (`exists_globalSuperLinearizing_isolatedEquilibria_ge_two`), unified Theorem 1
     (`exists_globalSuperLinearizing_isolatedEquilibria`), and master synthesis theorem
     (`arxiv_2306_15126_main_results`).

## Module Map

- `Papers/arxiv_2306_15126/`: root entrypoint exporting all ten paper modules.
- `Papers/arxiv-2306.15126/HyperbolicSaddleBridge.lean`: 3D saddle-center system
  `saddleCenterGen3`, first integral `x^2 - y^2`, smooth cutoff blending `smoothBlend`, bridge
  wave `bridgeWave`, cell transitions `cellDrop`, and surface parametrization `bridgeEmbed l`.
- `Papers/arxiv-2306.15126/PlanarBridgeFlow.lean`: symmetry, strict monotonicity, roots, and range
  analysis of `bridgeWave l`.
- `Papers/arxiv-2306.15126/PlanarBridgeEmbedding.lean`: proof that `bridgeEmbed l` is a `C^∞`
  closed smooth embedding of `ℝ^2` into `ℝ^3` (`isSmoothEmbedding_bridgeEmbed`).
- `Papers/arxiv-2306.15126/PlanarBridgeInvariance.lean`: flow invariance of `Σ^l` under
  `linearFlow saddleCenterGen3` (`range_bridgeEmbed_invariant`) and smooth pullback flow
  `pullbackLinearFlow`.
- `Papers/arxiv-2306.15126/PlanarBridgeMultiEquilibria.lean`: `planarMultiEquilibriaFlow` (`l ≥ 2`),
  `planarTwoEquilibriaFlow` (`l = 2`), exact isolated equilibrium sets, and global `C^∞` Koopman
  eigenfunctions (Example 1, `first_example`).
- `Papers/arxiv-2306.15126/InfiniteAndSuspendedBridges.lean`: infinite bridge `bridgeEmbedInf`,
  `planarCountableEquilibriaFlow` (Remark 2, `extended`), and `ℝ^{2 + d}` suspensions
  `suspendedMultiEquilibriaFlow` and `suspendedCountableEquilibriaFlow` (Remark 3,
  `big_dim`).
- `Papers/arxiv-2306.15126/PolynomialTamingExamples.lean`: 2D transverse slice criterion and
  degree-3 polynomial taming of `Σ^2` into `P^3((ℝ^3)^*) ≅ ℝ^{20}` (Example 2,
  `second_example`).
- `Papers/arxiv-2306.15126/InfiniteBridgeNonTamability.lean`: sign-alternation proof that
  `Σ^∞ ∩ {y = 0}` cannot be tamed by any polynomial (Remark 4).
- `Papers/arxiv-2306.15126/GeneralPolynomialTaming.lean`: degree-`(2l - 1)` polynomial taming of
  `Σ^l` for all `l ≥ 2` and planar super-linearization (`bridge.tex` lines 284–302).
- `Papers/arxiv-2306.15126/MainTheorem.lean`: `n = 0` and `n = 1` base cases, Theorem 1
  (`claim`) for all `k ≥ 2` and `n ≥ 0` (`exists_globalSuperLinearizing_isolatedEquilibria`),
  and full paper synthesis (`arxiv_2306_15126_main_results`).

## Key Formalized Statements (`namespace Papers.arxiv_2306_15126`)

| Source Result (`bridge.tex`) | Lean Declaration |
|:--- |:--- |
| Proposition 1 (`only_prop`, lines 261–263) | `Dynamics.Flow.isPolynomiallyTamed_iff_exists_transverseLinearSlice_veroneseDelta` |
| Example 1 (`first_example`, lines 197–219) | `isLinearizingEmbeddingIn_planarMultiEquilibriaFlow`, `planarTwoEquilibriaFlow_fixed_iff`, `koopmanEigenfunctions_planarTwoEquilibriaFlow` |
| Remark 2 (`extended`, lines 229–231) | `isLinearizingEmbeddingIn_planarCountableEquilibriaFlow`, `planarCountableEquilibriaFlow_fixed_iff`, `isolated_fixed_planarCountableEquilibriaFlow` |
| Remark 3 (`big_dim`, lines 233–235) | `suspendedMultiEquilibriaFlow`, `suspendedCountableEquilibriaFlow` |
| Example 2 (`second_example`, lines 268–276) | `isPolynomiallyTamed_bridgeEmbed_two`, `exists_superLinearizing_planarTwoEquilibriaFlow` |
| Remark 4 (lines 309–311) | `not_exists_polyTaming_bridgeInfSliceZero` |
| Theorem 1 (`claim`, lines 193–195, 284–302) | `isPolynomiallyTamed_bridgeEmbed`, `exists_globalSuperLinearizing_isolatedEquilibria` |
| Full paper synthesis | `arxiv_2306_15126_main_results` |
