# Extremes of regularly varying stochastic volatility fields

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

> Mads Stehr and Anders Rønn-Nielsen, *Extremes of regularly varying stochastic volatility fields*, `arXiv:2301.10113v1` (2023), https://arxiv.org/abs/2301.10113.

## Source & Attribution

- **Title**: *Extremes of regularly varying stochastic volatility fields*
- **Author(s)**: Mads Stehr, Anders Rønn-Nielsen
- **Copyright**: Copyright © 2023 Mads Stehr, Anders Rønn-Nielsen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.10113 (`arXiv:2301.10113v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Overview

This formalization covers all definitions, assumptions, lemmas, propositions, theorems, corollaries, and examples of `arXiv:2301.10113v1`:

- **Section 2 & 3 (Preliminaries, grid-box geometry, Assumptions 1–2, Theorem 1, Corollaries 1–4):** Box-separated strong mixing, spatial box approximations (`IsBoxApproxGeometry`), stochastic volatility field assumptions (`SatisfiesSVFieldAssumptions`), the spatial extremal functional `etaLimit`, conditional and unconditional extremal-value limits (`thm_maxTail`, `thm_maxTail_neg_log`, `thm_maxTail_unconditional`), box-exceedance sums (`cor_maxTail2`), the ergodic case and extremal index (`cor_maxTailErgodic`), the `m`-dependent approximating case (`cor_mDependence`), and the strongly mixing case (`cor_ZisStrongMixing`).
- **Section 4 & 6 (Cluster counting processes, Assumption 3, Theorems 2–3):** Scaled Jordan-measurable domains `D_n = c_n C ∩ ℤ^d`, box-based and proximity-based cluster counting measures (`boxClusterMeasure`, `proxClusterMeasure`), vague convergence to a Cox / Poisson cluster process on the rescaled domain (`thm_clusterConvergence_box`, `thm_clusterConvergence_prox`, plus ergodic specializations), and joint convergence on original-scale disjoint subsets satisfying Assumption 3 (`thm_originalScale_box`, `thm_originalScale_prox`, plus ergodic specializations).
- **Section 3 & 7 (Example 1: Moving averages):** Regularly varying infinite moving-average fields, finite truncations (`lem_MA1`), verification of Assumption 2 (`satisfiesSVFieldAssumptions_movingAverage`), and explicit computation of the extremal functional and ergodic extremal index (`lem_movingAverage_etaLimit`, `movingAverage_ergodic_eta_eq`, `movingAverage_ergodic_extremalIndex_eq`).
- **Section 3 & 8 (Example 2: GARCH(1,1) volatility):** Stationary causal GARCH(1,1) volatility fields with Kesten tail index `2α`, geometric `α`-mixing via Harris contraction, multivariate regular variation, verification of Assumption 2 (`satisfiesSVFieldAssumptions_garchVolField`, `exists_kestenExponent_satisfiesSVFieldAssumptions_garchVolField`), and explicit forward-product formula for the truncated extremal functional (`lem_garch_etaTrunc_eq`, `lem_garch_etaField_trunc_eq`, `lem_garch_etaTrunc_ergodic_eq`).
- **Appendices A, B, and C:** Spatial Tempelman ergodic theorem on regular Følner sequences (`lem_ergodicTheorem`), spectral cluster-moment limits (`lem_fixedY`, `lem_extremalIndexGivenYFixedM`), and block-approximation / mixing / representation lemmas (Lemmas 12–16).
- **Source Clarifications:** Six minor statement/proof discrepancies in `arXiv:2301.10113v1` are resolved with compiling intended-domain counterexamples in `Papers/arxiv_2301_10113/ErrataCounterexamples.lean` and `Papers/arxiv_2301_10113/MovingAverage.lean` and sharp repaired formulations throughout (see `## Formalization Notes`).

## Module Structure

All paper-specific declarations live inside `namespace Papers.arxiv_2301_10113` under `Papers/arxiv_2301_10113/`.

| Module | Paper Sections & Key Results |
| :--- | :--- |
| `Papers/arxiv_2301_10113/LatticeGeometry.lean` | Sections 2–3: coordinate-separated strong mixing (`AreCoordSeparated`, `IsStrongMixingField`), grid boxes, shrunk boxes, neighbor boxes, outer/inner box approximations, and repaired Følner boundary estimates |
| `Papers/arxiv_2301_10113/ClusterGeometry.lean` | Sections 3–4: Assumption 1 (`IsBoxApproxGeometry`), translation-invariant linear orders, `futureBox` / `futureLocalBox`, scaled Jordan sets (`isBoxApproxGeometry_scaledLatticeFinset`), and Assumption 3 (`IsClusterBoxGeometry`) |
| `Papers/arxiv_2301_10113/ModelAssumptions.lean` | Sections 3, 5 & Appendix A: box-separated strong mixing (`IsBoxSeparatedStrongMixing`), Assumption 2 (`SatisfiesSVFieldAssumptions`), spatial ergodic theorem (`lem_ergodicTheorem`), `lem_ratioBound`, and `lem_extremalApprox1` |
| `Papers/arxiv_2301_10113/SpectralLimit.lean` | Appendix B: `spectralClusterMoment`, `etaField`, `lem_fixedY`, and `lem_extremalIndexGivenYFixedM` |
| `Papers/arxiv_2301_10113/ExtremalApproximation.lean` | Appendix C (Lemmas 12–14): `lem_tailApprox`, `lem_expAppr0`, and `lem_approxMixing` |
| `Papers/arxiv_2301_10113/ExtremalRepresentation.lean` | Appendix C (Lemmas 15–16): `lem_maxVsJkasse` and `lem_JsetAndAset` |
| `Papers/arxiv_2301_10113/ExtremalFunctionalAux.lean` | Sections 3 & 5: truncation functions `truncFun`, `tailTruncFun`, extremal functional definitions (`etaLimit`, `etaErgodicConst`, `extremalIndex`), and conditional-expectation / tail-moment helpers |
| `Papers/arxiv_2301_10113/ExtremalFunctional.lean` | Sections 3 & 5: Lemmas 3–5, **Theorem 1** (`thm_maxTail`, `thm_maxTail_neg_log`, `thm_maxTail_unconditional`), and **Corollaries 1–4** (`cor_maxTail2`, `cor_maxTailErgodic`, `cor_mDependence`, `cor_ZisStrongMixing`) |
| `Papers/arxiv_2301_10113/ClusterDefinitions.lean` | Section 4: `boxClusterCount`, `boxClusterMeasure`, proximity clusters (`proxClusters`, `proxClusterCount`, `proxClusterMeasure`), `NoAdjacentBoxExceedance`, and Remark on `p`-convex / scaled Jordan subsets |
| `Papers/arxiv_2301_10113/ClusterCountingAux.lean` | Sections 4 & 6: index-set transfer helpers and Jordan-set expectation, void-probability, and adjacent-exceedance limits |
| `Papers/arxiv_2301_10113/ClusterCounting.lean` | Sections 4 & 6: countable rational box-union sandwiching and **Theorem 2** (`thm_clusterConvergence_box`, `thm_clusterConvergence_prox`, `thm_clusterConvergence_box_ergodic`, `thm_clusterConvergence_prox_ergodic`) |
| `Papers/arxiv_2301_10113/OriginalScaleApproximation.lean` | Sections 4 & 6: Poisson evaluation extensions, scaled cluster unit boxes, and fixed-resolution approximation bounds |
| `Papers/arxiv_2301_10113/OriginalScaleCluster.lean` | Sections 4 & 6: **Theorem 3** (`thm_originalScale_box`, `thm_originalScale_prox`, `thm_originalScale_box_ergodic`, `thm_originalScale_prox_ergodic`) |
| `Papers/arxiv_2301_10113/MovingAverage.lean` | Sections 3 & 7 (Example 1): `lem_MA1`, `satisfiesSVFieldAssumptions_movingAverage`, `lem_movingAverage_etaLimit`, `movingAverage_ergodic_eta_eq`, `movingAverage_ergodic_extremalIndex_eq`, and `counterexample_maSupCluster_sign_flip` |
| `Papers/arxiv_2301_10113/GarchVolatility.lean` | Sections 3 & 8 (Example 2): `satisfiesSVFieldAssumptions_garchVolField`, `exists_kestenExponent_satisfiesSVFieldAssumptions_garchVolField`, `lem_garch_etaTrunc_eq`, `lem_garch_etaField_trunc_eq`, and `lem_garch_etaTrunc_ergodic_eq` |
| `Papers/arxiv_2301_10113/ErrataCounterexamples.lean` | Compiling intended-domain counterexamples for the six source discrepancies in `## Formalization Notes` |

Reusable background modules added to `PaperLib/`:

- `PaperLib/Dynamics/TempelmanErgodic/RegularLattice.lean` — multidimensional Tempelman pointwise ergodic theorem on regular lattice sequences in `ℤ^d`
- `PaperLib/Probability/ExtremeValue/BreimanTail.lean` — two-sided Breiman tail asymptotics
- `PaperLib/Probability/ExtremeValue/MultivariateRegularVariation/{Basic,LinearTransform}.lean` — multivariate regular variation and linear-transformation spectral measures on sup-norm spaces
- `PaperLib/Probability/ExtremeValue/MovingAverageTail/{Basic,Asymptotics}.lean` — tail asymptotics of infinite moving-average fields
- `PaperLib/Probability/ExtremeValue/GarchVolatility/{Basic,PerpetuityTail,RegularVariation,GeometricMixing,ClusterFunctional}.lean` — GARCH(1,1) volatility recurrence, Kesten–Goldie perpetuity tail, multivariate regular variation, geometric `α`-mixing, and spectral cluster functional
- `PaperLib/Probability/MarkovChain/{HarrisContraction,CausalIterationMixing}.lean` — Hairer–Mattingly weighted oscillation contraction and geometric `α`-mixing for stationary causal random-iteration Markov chains
- `PaperLib/Probability/Renewal/TwoSidedRenewal.lean` — two-sided renewal theorem for Goldie implicit renewal equations
- `PaperLib/Probability/RandomMeasure/KallenbergSimple/{Basic,PoissonLimit}.lean` — Kallenberg's characterization and Poisson limit theorem for simple locally finite point processes

## Formalization Notes

The following minor statement/proof discrepancies were encountered and resolved while formalizing `arXiv:2301.10113v1` (`StehrRonnNielsenStochasticVol.tex`):

1. **Section 2 (`StehrRonnNielsenStochasticVol.tex:330-334`, coordinatewise vs. all-coordinate `h`-separation):** The source defines two subsets `A, B ⊆ ℤ^d` to be `h`-separated if `|b_ℓ - a_ℓ| > h_ℓ` for *all* `ℓ = 1, …, d`, which fails in `d ≥ 2` for adjacent shrunk grid boxes `J_z^{n,-}` and `J_{z+e_1}^{n,-}` sharing coordinates in directions `ℓ ≥ 2`. `Papers.arxiv_2301_10113.counterexample_allCoordSeparated_adjacent_gridBoxes` (`Papers/arxiv_2301_10113/ErrataCounterexamples.lean`) exhibits `d = 2`, `t ≥ 3`, and `γ = (1, 1)` where adjacent shrunk boxes satisfy coordinate separation (`AreCoordSeparated`, `∃ ℓ`) but fail `AreAllCoordSeparated` (`∀ ℓ`). The formalization defines both predicates and uses `AreCoordSeparated` in `LatticeGeometry.lean`.
2. **Section 3 & Section 7 (`StehrRonnNielsenStochasticVol.tex:649-665, 1348-1357`, moving-average extremal functional and extremal index):**
   - *(a) Missing Breiman tail denominator in the extremal index (`StehrRonnNielsenStochasticVol.tex:651-656`):* The printed formula omits the Breiman moment factor `E[(Y_0)_+^α] + ((1 - p)/p) E[(Y_0)_-^α]` from the denominator. `Papers.arxiv_2301_10113.counterexample_movingAverage_extremalIndex_formula` (`ErrataCounterexamples.lean`) shows on `d = 1, α = 1, p_ξ = 1, ψ = δ_0, Y_v ≡ 2` that the true extremal index is `θ = 1` whereas the printed expression gives `2 ≠ 1`.
   - *(b) Placement of the supremum (`StehrRonnNielsenStochasticVol.tex:652-655, 1350-1356`):* Placing `p_ξ (Y_v ψ_v)_+^α + (1 - p_ξ) (Y_v ψ_v)_-^α` inside a single `max_v` underestimates the functional whenever `p_ξ ∈ (0, 1)` and `Y_v ψ_v` changes sign. `Papers.arxiv_2301_10113.counterexample_maSupCluster_sign_flip` (`MovingAverage.lean`) shows on `d = 1, α = 1, p_ξ = 1/2, ψ = 1_0 - 1_1, y ≡ 1` that the true ratio is `1` while the printed expression gives `1/2`. `MovingAverage.lean` proves `lem_movingAverage_etaLimit`, `movingAverage_ergodic_eta_eq`, and `movingAverage_ergodic_extremalIndex_eq` with the repaired formula `p_ξ ⨆_v (Y_v ψ_v)_+^α + (1 - p_ξ) ⨆_v (Y_v ψ_v)_-^α` and Breiman denominator.
3. **Section 4 (`StehrRonnNielsenStochasticVol.tex:679-684`, monotonicity of `c_n` for regularity of `D_n = c_n C ∩ ℤ^d`):** Without coordinatewise monotonicity (or a comparable growth-regularity condition) on `(c_n)`, `D_n = c_n C ∩ ℤ^d` need not be regular (`IsRegularLatticeSeq`), as proved by `Papers.arxiv_2301_10113.counterexample_nonmonotone_scaledLatticeFinset_not_regular` (`ErrataCounterexamples.lean`) for `C = [0, 1]`, `c_n = n + 1` (even `n`), `c_n = (n + 1)^2` (odd `n`). `ClusterGeometry.lean` adds `∀ l, Monotone (fun n ↦ c n l)` and proves `isBoxApproxGeometry_scaledLatticeFinset`.
4. **Section 4 (`StehrRonnNielsenStochasticVol.tex:769-781`, swapped `limsup` and `liminf` in Assumption 3 `ass:geometry2`):** The printed `limsup_{n→∞} |{z : J̃_z^{n,k} ⊆ B_n}| ~ b k ~ liminf_{n→∞} |{z : J̃_z^{n,k} ∩ B_n ≠ ∅}|` permits subsequential alternation (e.g. a checkerboard subset on odd `n`), as verified by `Papers.arxiv_2301_10113.counterexample_clusterBoxGeometryLiteral_not_repaired` (`ErrataCounterexamples.lean`). `ClusterGeometry.lean` swaps `limsup`/`liminf` to the intended sandwich `IsClusterBoxGeometry` (preserving the literal statement as `IsClusterBoxGeometryLiteral`), under which `thm_originalScale_box` and `thm_originalScale_prox` are proved in `OriginalScaleCluster.lean`.
5. **Section 8 (`StehrRonnNielsenStochasticVol.tex:1456-1465`, GARCH(1,1) exponent and truncation indicator):** The lemma prints exponent `α` (rather than `2α`, the regular-variation index of `Z_v`) and outer truncation `1_{|Y_0| ≤ K}` (rather than per-index `1_{|Y_v| ≤ K}`). `ErrataCounterexamples.lean` constructs a concrete unit-variance Laplace GARCH(1,1) witness (`garchWitness_satisfies_example2`) and proves both `counterexample_garch_exponent_discrepancy` and `counterexample_garch_indicator_discrepancy`. `GarchVolatility.lean` proves `lem_garch_etaTrunc_eq`, `lem_garch_etaField_trunc_eq`, and `lem_garch_etaTrunc_ergodic_eq` with exponent `2α` and per-index truncation `garchTrunc K (Y v)`.
6. **Appendix A (`StehrRonnNielsenStochasticVol.tex:1553-1557`, boundary inclusion in `lem:ergodictheorem` proof):** The proof claims `D_n ∆ (D_n + e_ℓ) ⊆ E_n` where `E_n` is the union of `D_n^+ \ D_n^-` and its neighbors, which fails whenever `D_n` is an exact grid-box union (`E_n = ∅` while `D_n ∆ (D_n + e_ℓ) ≠ ∅`), refuted by `Papers.arxiv_2301_10113.counterexample_symmDiff_not_subset_neighborUnion` (`ErrataCounterexamples.lean`). The Følner property and `lem_ergodicTheorem` themselves hold and are proved directly via the `2`-thick inner-box face bound in `LatticeGeometry.lean` and `ModelAssumptions.lean`.
