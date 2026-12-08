# Neighborhood Variants of the KKM Lemma, Lebesgue Covering Theorem, and Sperner's Lemma on the Cube (`arXiv:2306.12593`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jason Vander Woude, Peter Dixon, A. Pavan, Jamie Radcliffe, and N. V. Vinodchandran, *"Neighborhood Variants of the KKM Lemma, Lebesgue Covering Theorem, and Sperner's Lemma on the Cube"* (`arXiv:2306.12593`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All counterexamples and corrected proofs described below are formalized and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in [ErrataCounterexamples.lean](Papers/arxiv_2306_12593/ErrataCounterexamples.lean) and [BrunnMinkowskiLemmas.lean](Papers/arxiv_2306_12593/BrunnMinkowskiLemmas.lean).

1. **Omitted `Y.Nonempty` hypothesis in `outer-measure-brunn-minkowsi-bound` and `outer-measure-brunn-minkowsi-bound-l-infty`** (`2_proof.tex:16-18` and `99_appendix.tex:283-285`, `arXiv:2306.12593`):
   - **Statement issue**: Both statements let $Y \subseteq \mathbb{R}^d$ be an arbitrary subset without assuming $Y \neq \emptyset$, even though `generalized-brunn-minkowski-inequality` (`99_appendix.tex:271`) explicitly requires nonemptiness and the proof (`99_appendix.tex:302`) applies it to $Y + B(0, \epsilon - \epsilon')$.
   - **Counterexample**: When $Y = \emptyset$ (for any $d \ge 1$ and $\epsilon > 0$, e.g. $d = 1, \epsilon = 1$), $Y + B^\circ(0, \epsilon) = \emptyset$ has Lebesgue measure $0$, whereas $(m_{\mathrm{out}}(\emptyset)^{1/d} + 2\epsilon)^d = (2\epsilon)^d > 0$ (equal to $2$ when $d = 1, \epsilon = 1$). Formalized as `Papers.arxiv_2306_12593.erratum_empty_set_outer_measure_bound`, `erratum_empty_set_outer_measure_bound_general`, and `erratum_empty_set_outer_measure_bound_arbitrary_norm`.
   - **Formalization**: Adding the explicit hypothesis `Y.Nonempty` (together with `1 ≤ d`, reflecting the paper's positive-integer convention for `ℕ`) makes both bounds hold unconditionally (`outer_measure_brunn_minkowski_bound_repaired` and `outer_measure_brunn_minkowski_bound_linfty_repaired` in [BrunnMinkowskiLemmas.lean](Papers/arxiv_2306_12593/BrunnMinkowskiLemmas.lean)). In the main proof (`2_proof.tex`), empty color classes $Y_c = \emptyset$ already satisfy $m(Y_c + B_{\vec{v}}) \ge 0 = m_{\mathrm{out}}(Y_c)(1 + \frac{\epsilon}{1+\epsilon})^d$ trivially (`kkm_lebesgue_subclaim_3`).

2. **Convex vs. concave terminology slip in the proof of `brunn-minkowski-bound-lemma`** (`99_appendix.tex:191, 209`, `arXiv:2306.12593`):
   - **Proof-step issue**: After computing $\frac{d^2}{dx^2} f(x) \le 0$ on $(0, \infty)$ for $f(x) = (x^{1/d} + \alpha)^d - x(1 + \alpha)^d$, the proof writes that $f$ is *convex* on $[0, 1]$ (`99_appendix.tex:191, 209`) and argues that because $f$ is convex on $[0, 1]$ and nonnegative at $x = 0$ and $x = 1$, $f$ is nonnegative on all of $[0, 1]$.
   - **Counterexamples**: Convexity together with endpoint nonnegativity on $[0, 1]$ does not imply interior nonnegativity—for instance, $g(x) = x(x - 1)$ is convex on $[0, 1]$ with $g(0) = g(1) = 0$ yet $g(1/2) = -1/4 < 0$ (`erratum_convex_endpoints_not_nonneg`). Furthermore, for $d = 2, \alpha = 1$, $f(x) = (x^{1/2} + 1)^2 - 4x$ is not convex on $[0, 1]$, since $f(1/4) = 5/4 > 3/4 = \frac{3}{4}f(0) + \frac{1}{4}f(1)$ (`erratum_brunn_minkowski_aux_not_convex`).
   - **Formalization**: The condition $\frac{d^2}{dx^2} f(x) \le 0$ implies that $f$ is *concave*, and concavity together with $f(0), f(1) \ge 0$ validly yields $f(x) \ge 0$ on $[0, 1]$ (`erratum_brunn_minkowski_aux_concave`, `erratum_brunn_minkowski_aux_nonneg`); the general statement `brunn-minkowski-bound-lemma` is also proved directly algebraically for all $d \ge 1, x \in [0, 1], \alpha \ge 0$ in `rpow_add_le_mul_one_add_pow`.

## Source & Attribution

- **Title**: *Neighborhood Variants of the KKM Lemma, Lebesgue Covering Theorem, and Sperner's Lemma on the Cube*
- **Author(s)**: Jason Vander Woude, Peter Dixon, A. Pavan, Jamie Radcliffe, N. V. Vinodchandran
- **Copyright**: Copyright © 2023 Jason Vander Woude, Peter Dixon, A. Pavan, Jamie Radcliffe, N. V. Vinodchandran (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.12593v1 (`arXiv:2306.12593v1`); arXiv math.CO
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled definition, lemma, proposition, theorem, and corollary in `arXiv:2306.12593` (Sections 1–4, Table 1, and Appendices A–B) is formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms or open-conjecture hypotheses. In particular:

- The classical cubical KKM lemma and Lebesgue covering theorem, the additive Brunn–Minkowski inequality in $\mathbb{R}^d$ under arbitrary norms and additive Haar measures, and both secluded half-open unit-cube partitions cited from Vander Woude–Dixon–Pavan–Radcliffe–Vinodchandran (`geometry_of_rounding` Theorem 7.20 and `FOCS23_submission` Theorem 1.9) are all proved unconditionally.
- Two minor discrepancies in the source TeX (an omitted `Y.Nonempty` hypothesis in `outer-measure-brunn-minkowsi-bound` / `outer-measure-brunn-minkowsi-bound-l-infty` and a `"convex"`-for-`"concave"` slip in the proof of `brunn-minkowski-bound-lemma`) are documented in `## Formalization Notes`, accompanied by compiling counterexamples and adjusted formulations in `ErrataCounterexamples.lean` and `BrunnMinkowskiLemmas.lean`.
- Where the paper treats $\mathbb{N}$ as positive integers ($\mathbb{Z}_{\ge 1}$) in dimensional denominators (`brunn-minkowski-bound-lemma`, `outer-measure-brunn-minkowsi-bound`, secluded partitions), theorems explicitly take `1 ≤ d` (and `1 ≤ n`), while the main neighborhood KKM-Lebesgue and neighborhood Sperner theorems hold for all `d : ℕ`, all `C : Type*` (both finite and infinite ranges), and all `ε > 0`.

Supporting reusable foundations reside in `PaperLib`:

- `PaperLib.MeasureTheory.Measure.HaarBrunnMinkowski`: additive Haar Brunn–Minkowski inequality and open-ball enlargement bounds in finite-dimensional real normed spaces.
- `PaperLib.Topology.FixedPoint.CubicalKKM`: the unit cube `[0, 1]^d ⊆ (Fin d → ℝ)`, faces, `smallestFace`, opposite faces, `IsLebesgueCover`, `IsKKMCover`, `lebesgue_covering_theorem`, and `cubical_kkm_lemma`.

All paper-specific declarations live inside `namespace Papers.arxiv_2306_12593` under `Papers/arxiv_2306_12593/`.

## Module & Theorem Map

| Source item (`arXiv:2306.12593`) | Module | Lean declaration(s) |
|:--- |:--- |:--- |
| Section 1, opposite-face / SLKKM defs | `Defs.lean` | `NoOppositeFaces`, `IsSLKKMColoring`, `IsFiniteSLKKMColoring`, `centeredCube`, `openBallColors`, `closedBallColors` |
| Section 1.2, Defn. 2 (`defn:proximate`), Rems. | `Defs.lean` | `IsProximate`, `isProximate_iff_inter_closedBall_nonempty`, `isProximate_iff_subset_iUnion_closedBall`, `isProximate_iff_subset_add_closedBall`, `IsProximate.vertexVec_mem`, `proximateGrid`, `orthantColoring` |
| Section 1 (`kkm-lebesgue-variant`) | `NeighborhoodKKM.lean` | `neighborhood_kkm_lebesgue_theorem`, `neighborhood_kkm_lebesgue_theorem_finset`, `neighborhood_kkm_lebesgue_full`, `neighborhood_kkm_lebesgue_theorem_half`, `neighborhood_kkm_lebesgue_two_pow` |
| Section 1, Footnotes 2–3 | `NeighborhoodKKM.lean` | `tendsto_one_add_div_pow_exp`, `half_mul_le_log_one_add`, `eps_le_three_log_div_dim` |
| Section 1.1 (`corollary:neighborhood-lebesgue`, `corollary:neighborhood-kkm`) | `NeighborhoodKKM.lean` | `neighborhood_lebesgue_theorem`, `neighborhood_lebesgue_theorem_half`, `neighborhood_kkm_theorem`, `neighborhood_kkm_theorem_half` |
| Section 1.2 & Section 3 (`sperner-variant`, Claim A, Claim B) | `NeighborhoodSperner.lean` | `isProximate_half_of_le`, `neighborhood_sperner_of_le_min`, `spernerExtension`, `spernerExtension_isSLKKMColoring`, `spernerExtension_openBallColors_subset`, `neighborhood_sperner_lemma`, `neighborhood_sperner_lemma_half`, `neighborhood_sperner_two_pow`, `neighborhood_kkm_lebesgue_of_neighborhood_sperner` |
| Section 2 (`smaller-ceiling`, `brunn-minkowski-bound-lemma`, `outer-measure-brunn-minkowsi-bound-l-infty`) & Appendix A.2 | `BrunnMinkowskiLemmas.lean` | `exists_lt_ceil_eq`, `rpow_add_le_mul_one_add_pow`, `add_ball_zero_eq_iUnion_ball`, `ball_zero_add_ball_zero`, `ball_inter_nonempty_iff_mem_add`, `generalized_brunn_minkowski_inequality`, `outer_measure_brunn_minkowski_bound_repaired`, `outer_measure_brunn_minkowski_bound_linfty_repaired`, `orthantBall`, `volume_add_orthantBall_ge` |
| Section 2 (`kkm-lebesgue-variant-subclaim-1`–`4`) | `NeighborhoodKKM.lean` | `clampHalf`, `clampHalfVec`, `extendedCube`, `extendedColoring`, `kkm_lebesgue_subclaim_1`, `kkm_lebesgue_subclaim_2`, `kkm_lebesgue_subclaim_3`, `kkm_lebesgue_subclaim_4` |
| Section 2 & Appendix B (`lower-bound-cover-number-Rd`, multiplicity bounds) | `MeasureMultiplicity.lean` | `interchange_of_countable_sums`, `exact_measure_of_multiplicity`, `upper_bound_measure_of_multiplicity`, `lower_bound_cover_number`, `lower_bound_cover_number_infinite_sum`, `harmonic_cover_counterexample`, `continuous_multi_pigeonhole`, `continuous_multi_pigeonhole_infinite` |
| Section 4 secluded partitions (`geometry_of_rounding` Thm. 7.20, `FOCS23_submission` Thm. 1.9) | `SecludedPartitions.lean` | `halfOpenCube`, `secludedShift`, `secludedTile`, `existsUnique_mem_secludedTile`, `secludedTile_ball_encard_le`, `secludedBlockShift`, `secludedBlockTile`, `secludedBlockTile_ball_encard_le`, `secludedTile_cube_inter_cards` |
| Section 4 & Table 1 (`K^\circ`, `\overline{K}`, bounds, gaps, continuity, `c < 1.42`, KKM recovery) | `DiscussionBounds.lean` | `optimalOpenBallColors`, `optimalClosedBallColors`, `optimalOpenBallColors_spec`, `dim_add_one_le_optimalOpenBallColors`, `optimalOpenBallColors_eq_two_pow_of_half_lt`, `optimalClosedBallColors_eq_two_pow_of_half_le`, `optimalOpenBallColors_eq_dim_add_one`, `optimalClosedBallColors_le_block_bound`, `hammingColoring`, `optimalOpenBallColors_half_le`, `not_mem_range_optimalOpenBallColors_between`, `tendsto_optimalOpenBallColors_nhdsLT`, `tendsto_optimalClosedBallColors_nhdsLT`, `optimalClosedBallColors_const_on_Ioo`, `const_lt_of_ceil_one_add_mul_le`, `kkm_lebesgue_of_forall_eps_openBall` |
| Appendix A.1 (`subsec:kkm-lebesgue-coloring-equivalence`) | `Equivalence.lean` | `kkm_lebesgue_implies_cubical_kkm`, `kkm_lebesgue_implies_lebesgue_covering`, `lebesgue_covering_implies_kkm_lebesgue`, `cubical_kkm_implies_open_nhd_multiplicity`, `cubical_kkm_implies_kkm_lebesgue`, `kkm_lebesgue_theorem`, `lebesgue_covering_theorem`, `cubical_kkm_lemma`, `not_kkm_lebesgue_id` |
| Formalization notes witnesses & repairs | `ErrataCounterexamples.lean` | `erratum_empty_set_outer_measure_bound`, `erratum_empty_set_outer_measure_bound_general`, `erratum_empty_set_outer_measure_bound_arbitrary_norm`, `erratum_convex_endpoints_not_nonneg`, `erratum_brunn_minkowski_aux_not_convex`, `erratum_brunn_minkowski_aux_concave`, `erratum_brunn_minkowski_aux_nonneg` |
