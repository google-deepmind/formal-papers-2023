# Formalization of *The asymptotic behavior of rarely visited edges of the simple random walk* (`arXiv:2310.16657v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of **The asymptotic behavior of rarely visited edges of the simple random walk** by Ze-Chun Hu, Xue Peng, Renming Song, and Yuan Tan (`Rarely-visited-edges_2026-1-19.tex`, `arXiv:2310.16657v2`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *The asymptotic behavior of rarely visited edges of the simple random walk*
- **Author(s)**: Ze-Chun Hu, Xue Peng, Renming Song, Yuan Tan
- **Copyright**: Copyright © 2023 Ze-Chun Hu, Xue Peng, Renming Song, Yuan Tan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.16657 (`arXiv:2310.16657v2`); arXiv math.PR (2026)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate propositions, lemmas, remarks, and main theorems of `Rarely-visited-edges_2026-1-19.tex` (Sections 1–3 and Appendix) are formalized in Lean 4 inside `namespace Papers.arxiv_2310_16657` on top of `Mathlib`, `TauCeti`, and `PaperLib` random-walk and local-CLT libraries. Open problems noted in Remark 1.4 (`Rarely-visited-edges_2026-1-19.tex`, lines 171–181) and the conjectural remark citing Feng and Hao (`arXiv:2511.21602v1`) in Remark 3.7 (lines 987–999) are explicitly posed as open questions/beliefs in the source preprint rather than claimed theorems.

## Module Map

- [`Papers/arxiv_2310_16657/`](Papers/arxiv_2310_16657/) — Root umbrella module re-exporting all formalization submodules.
- [`Papers/arxiv_2310_16657/Defs.lean`](Papers/arxiv_2310_16657/Defs.lean) — Simple symmetric random walk typeclasses (`IsSimpleSymmRandomWalkAt`, `IsSimpleSymmRandomWalk`), site and edge local times (`siteLocalTime`, `upcrossingCount`, `downcrossingCount`, `edgeLocalTime`), rarely visited sites and edges (`rarelyVisitedEdges`, `rarelyVisitedEdgeCount`, `posRarelyVisitedEdgeCount`, `negRarelyVisitedEdgeCount`), `k`-element subset counts (`rarelyVisitedEdgeSubsets`, `posRarelyVisitedEdgeSubsets`, `negRarelyVisitedEdgeSubsets`), and excursion/barrier events (`eventC1`, `eventC2Between`, `eventC2`, `eventD1`, `eventD2`).
- [`Papers/arxiv_2310_16657/PathLaw.lean`](Papers/arxiv_2310_16657/PathLaw.lean) — Prefix congruence, coordinate-walk factorization, sign-reflection and shift invariances, measurability, integrability, and law transfer to `TauCeti.Probability.markovChainLaw`.
- [`Papers/arxiv_2310_16657/Expectation.lean`](Papers/arxiv_2310_16657/Expectation.lean) — Exact expectation at horizon `1`, one-step difference identity, parity-split double-factorial recurrence, monotonicity of `n ↦ 𝔼[α(n)]`, and convergence `lim_{n → ∞} 𝔼[α(n)] = 2` (Section 1, Theorem 1.1; Section 2).
- [`Papers/arxiv_2310_16657/TwoBarrierReflection.lean`](Papers/arxiv_2310_16657/TwoBarrierReflection.lean) — Finite-horizon strip decomposition for `eventC1` and alternating two-barrier reflection identity expressing strip word counts in terms of second differences of binomial coefficients.
- [`Papers/arxiv_2310_16657/BridgeThetaKernel.lean`](Papers/arxiv_2310_16657/BridgeThetaKernel.lean) — Odd-square Jacobi theta kernel `thetaOdd` and derivative kernel `thetaOddNegDeriv`, modular transformation identity, first-order Taylor step approximation, and first-derivative estimates.
- [`Papers/arxiv_2310_16657/BridgeThetaRiemann.lean`](Papers/arxiv_2310_16657/BridgeThetaRiemann.lean) — Second-derivative Lipschitz estimates, global boundedness on `(0, 1]`, exponential tail bound for `thetaOddNegDeriv`, and uniform Riemann-sum convergence to `√(2 * π) / 4`.
- [`Papers/arxiv_2310_16657/BridgeLocalBounds.lean`](Papers/arxiv_2310_16657/BridgeLocalBounds.lean) — Local binomial second-difference Gaussian approximation (`single_term_secondDiff_sub_gaussian_le`), lattice Gaussian sum bounds, and iterated square-root grid truncation bounds (`fifthIterSqrt`, `card_near_pairs_le`).
- [`Papers/arxiv_2310_16657/BridgeGridBounds.lean`](Papers/arxiv_2310_16657/BridgeGridBounds.lean) — Discrete-to-Gaussian grid truncation, tail, and outside-region error bounds for the two-barrier bridge limit (`theta_tail_trunc_bound`, `near_pairs_err_bound`, `low_pairs_err_bound`, `far_pairs_err_bound`, `gout_pairs_err_bound`).
- [`Papers/arxiv_2310_16657/BridgeAsymptotics.lean`](Papers/arxiv_2310_16657/BridgeAsymptotics.lean) — Local Gaussian approximation of second-difference binomial sums yielding `lim_{t → ∞} t * ℙ(C₁(t)) = 1 / 4` (Section 3.1, equation `(3.1)`).
- [`Papers/arxiv_2310_16657/ExcursionLimits.lean`](Papers/arxiv_2310_16657/ExcursionLimits.lean) — Exact return/positivity identities `(3.2)`–`(3.3)` and asymptotic limits for `C₂(t)`, `D₁(t)`, and `D₂(r, t)` (Section 3.1, Lemma 3.2).
- [`Papers/arxiv_2310_16657/ExcursionDecomposition.lean`](Papers/arxiv_2310_16657/ExcursionDecomposition.lean) — Pathwise decomposition `α_k(n) = α⁺_k(n) + α⁻_k(n)` and independent excursion-block convolution bounds for `𝔼[α⁺_k(n)]` (Section 3.1, Lemma 3.1 setup).
- [`Papers/arxiv_2310_16657/SubsetMoments.lean`](Papers/arxiv_2310_16657/SubsetMoments.lean) — Asymptotic two-sided moment bounds for `𝔼[α⁺_k(n)]` and `𝔼[α_k(n)]` when `k ~ a log n` (Section 3.1, Lemma 3.1).
- [`Papers/arxiv_2310_16657/TailAsymptotics.lean`](Papers/arxiv_2310_16657/TailAsymptotics.lean) — Stirling-based binomial ratio bounds and logarithmic asymptotic estimates at scales `⌊b * log n⌋` and `⌊c * (log n)^2⌋`.
- [`Papers/arxiv_2310_16657/TailBounds.lean`](Papers/arxiv_2310_16657/TailBounds.lean) — Tail-part moment bounds (`lem_tail_part_estimates`), logarithmic upper and lower tail bounds `n ^ (-2 a - ε) < ℙ(α(n) > a (log n)^2) < n ^ (-2 a + ε)`, and the positive half-axis estimate (Section 1, Theorem 1.2; Section 3.1, Lemma 3.3; Section 3.2, Remark 3.6).
- [`Papers/arxiv_2310_16657/ZeroOneLimit.lean`](Papers/arxiv_2310_16657/ZeroOneLimit.lean) — Kolmogorov zero-one law showing `limsup_{n → ∞} α(n) / f(n) = C` almost surely for a deterministic `C ∈ [0, ∞]` whenever `f(n) → ∞` (Section 3.1, Lemma 3.4; Appendix).
- [`Papers/arxiv_2310_16657/StoppingTime.lean`](Papers/arxiv_2310_16657/StoppingTime.lean) — Bachelier–Lévy hitting-time tail bound and almost-sure stopping-time growth rate `σ_n / n^q → 0` for `q > 2`, plus disproof of the literal `= 1` slip (Section 3.1, Lemma 3.5; Appendix).
- [`Papers/arxiv_2310_16657/LimsupLaw.lean`](Papers/arxiv_2310_16657/LimsupLaw.lean) — Borel–Cantelli upper bound `C ≤ 1 / 2`, strong-Markov block independence lower bound `C ≥ 1 / 16` (hence `1 / 32 < C`), and the almost-sure limsup law `limsup_{n → ∞} α(n) / (log n)^2 = C` with `C ∈ (1 / 32, 1 / 2]` (Section 1, Theorem 1.3; Section 3.3).

## Source-to-Lean Correspondence

| Paper Item (`Rarely-visited-edges_2026-1-19.tex`) | Lean Declaration (`Papers.arxiv_2310_16657.*`) | Module |
| :--- | :--- | :--- |
| Simple symmetric random walk `{S_n}_{n ≥ 0}` started at `x` or `0` (lines 77–79, 193–215) | `IsSimpleSymmRandomWalkAt`, `IsSimpleSymmRandomWalk`, `instIsSimpleSymmRandomWalkAt_infinitePi`, `instIsSimpleSymmRandomWalkAt_markovChainLaw` | `Defs.lean` |
| Favorite sites and favorite edges (lines 85–88, 101–104) | `IsFavoriteSite`, `IsFavoriteEdge`, `isFavoriteSite_iff_eq_iSup`, `isFavoriteEdge_iff_eq_iSup` | `Defs.lean` |
| Rarely visited sites `f_1(n)` (`(1.1)`, lines 113–121) | `IsRarelyVisitedSite`, `rarelyVisitedSites`, `rarelyVisitedSiteCount` | `Defs.lean` |
| Local times `ξ`, `L^U`, `L^D`, `L`, rarely visited edges `𝒜_n`, `α(n)` (`(1.2)`, lines 82–133) | `siteLocalTime`, `upcrossingCount`, `downcrossingCount`, `edgeLocalTime`, `IsRarelyVisitedEdge`, `rarelyVisitedEdgeSites`, `rarelyVisitedEdges`, `rarelyVisitedEdgeCount` | `Defs.lean` |
| Theorem 1.1(i) (lines 136–143) | `integral_rarelyVisitedEdgeCount_one`, `integral_rarelyVisitedEdgeCount_succ_of_odd`, `integral_rarelyVisitedEdgeCount_succ_of_even` | `Expectation.lean` |
| Theorem 1.1(ii) & monotonicity (lines 144, 165–166) | `monotone_integral_rarelyVisitedEdgeCount`, `tendsto_integral_rarelyVisitedEdgeCount` | `Expectation.lean` |
| Theorem 1.2 (lines 148–153) | `thm_inequality_of_alpha` | `TailBounds.lean` |
| Theorem 1.3 (lines 155–161) | `thm_limitation_of_alpha`, `thm_limitation_of_alpha_ae` | `LimsupLaw.lean` |
| Section 2 identities `(2.10)`–`(2.12)` (lines 304–323) | `integral_rarelyVisitedEdgeCount_succ_sub`, `prob_nonneg_and_eq_zero_of_odd`, `prob_nonneg_and_eq_zero_of_even` | `Expectation.lean` |
| Equation `(3.1)` (lines 388–392) | `tendsto_mul_prob_eventC1` | `BridgeAsymptotics.lean` |
| Equations `(3.2)`–`(3.3)` (lines 398–404) | `prob_eq_zero_even`, `prob_strict_pos_even`, `prob_nonneg_even` | `ExcursionLimits.lean` |
| Lemma 3.1 (lines 421–428) | `lemma_main_pos`, `lemma_main` | `SubsetMoments.lean` |
| Lemma 3.2 (lines 440–446) | `prob_eventC1_succ`, `tendsto_mul_prob_eventC2`, `tendsto_sqrt_mul_prob_eventD1`, `prob_eventD2_eq`, `tendsto_sqrt_mul_prob_eventD2_zero`, `tendsto_sqrt_sub_mul_prob_eventD2` | `ExcursionLimits.lean` |
| Definitions of `𝒜⁺_n`, `𝒜⁻_n`, `α⁺_k(n)`, `α⁻_k(n)` (`(3.4)`, lines 488–509) | `posRarelyVisitedEdges`, `negRarelyVisitedEdges`, `posRarelyVisitedEdgeCount`, `negRarelyVisitedEdgeCount`, `posRarelyVisitedEdgeSubsets`, `negRarelyVisitedEdgeSubsets` | `Defs.lean` |
| Lemma 3.3 (lines 653–664) | `lem_tail_part_estimates` | `TailBounds.lean` |
| Lemma 3.4 (lines 739–743; Appendix, lines 1022–1067) | `exists_nonneg_ereal_limsup_rarelyVisitedEdgeCount_div`, `exists_nonneg_ereal_ae_limsup_rarelyVisitedEdgeCount_div` | `ZeroOneLimit.lean` |
| Lemma 3.5 (lines 749–752; Appendix, lines 1070–1096) | `lem_stopping_time`, `lem_stopping_time_ae`, `lem_stopping_time_literal_disproof`, `lem_stopping_time_witness` | `StoppingTime.lean` |
| Remark 3.6 (lines 875–885) | `rem_alpha_positive` | `TailBounds.lean` |

## Formalization Notes

- **Source**: Ze-Chun Hu, Xue Peng, Renming Song, and Yuan Tan, *The asymptotic behavior of rarely visited edges of the simple random walk*, `arXiv:2310.16657v2` (`Rarely-visited-edges_2026-1-19.tex`).
- **Typographical slip in Lemma 3.5 (`Rarely-visited-edges_2026-1-19.tex:751`, `arXiv:2310.16657v2`)**: The displayed formula in the statement of Lemma 3.5 omits `= 0` inside the probability, literally printing `ℙ(lim_{n → +∞} σ_n / n^q) = 1` instead of `ℙ(lim_{n → +∞} σ_n / n^q = 0) = 1` (the intended `= 0` limit is proved in the Appendix at line 1095 and used in `(3.32)` at line 942). Under standard Lean axioms alone, `Papers.arxiv_2310_16657.lem_stopping_time_literal_disproof` verifies that for every `q > 2` the literal display with limit `1` has probability `0` (and hence is not `1`), `Papers.arxiv_2310_16657.lem_stopping_time` and `Papers.arxiv_2310_16657.lem_stopping_time_ae` prove the sharp repaired conclusion `σ_n / n^q → 0` almost surely (and all `σ_n` finite), and `Papers.arxiv_2310_16657.lem_stopping_time_witness` provides a standing-hypothesis non-vacuity witness on canonical path space.
- **Sharper intermediate lower bound in Theorem 1.3 and generality of Lemmas 3.3–3.4**: Using `k²`-length excursion blocks and Lemma 3.5, the proof of `Papers.arxiv_2310_16657.thm_limitation_of_alpha` establishes `1 / 16 ≤ C ≤ 1 / 2` internally (exposing `0 < C ∧ 1 / 32 < C ∧ C ≤ 1 / 2` in the public statement to match Theorem 1.3). Similarly, `Papers.arxiv_2310_16657.lem_tail_part_estimates` (Lemma 3.3) holds for all `δ > 0` (subsuming `δ ∈ (0, 1 / 2)`), and `Papers.arxiv_2310_16657.exists_nonneg_ereal_limsup_rarelyVisitedEdgeCount_div` (Lemma 3.4) holds for any real sequence `f(n) → ∞` (subsuming `0 < f(n) < n`, so `n ↦ (Real.log n)^2` applies directly).
- **Open questions and remarks**: Remark 1.4 (`Rarely-visited-edges_2026-1-19.tex`, lines 171–181) poses open questions on the exact value of `C` and its comparison with the rarely visited sites constant. Separately, Remark 2.1 (lines 358–373, contrasting `𝔼[f₁(n)] ≡ 2` with non-constant `𝔼[α(n)]`, witnessed by `𝔼[α(1)] = 1` vs `lim 𝔼[α(n)] = 2`), Remark 3.7 (lines 987–999, discussing `[FH25]` `arXiv:2511.21602v1` and conjecturing `C = 1 / 16`), and Remark 3.8 (lines 1001–1015, comparing with Major `[Ma88]`) are prose remarks/conjectures rather than claimed theorems.
