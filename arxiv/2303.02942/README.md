# Formalization of arXiv:2303.02942v2 — Does the first-serving team have a structural advantage in pickleball?

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Daryl R. DeFord and Stewart N. Ethier,
*"Does the first-serving team have a structural advantage in pickleball?"* (`arXiv:2303.02942v2`).

## Source & Attribution

- **Title**: *Does the first-serving team have a structural advantage in pickleball?*
- **Author(s)**: Daryl R. DeFord, Stewart N. Ethier
- **Copyright**: Copyright © 2023 Daryl R. DeFord, Stewart N. Ethier (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.02942 (`arXiv:2303.02942v2`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

The formalization covers all theorem-level results and Markov-chain model specifications in
Sections 2–6 of `pickleball_math_2.tex`
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Section 2 (Methodology)**: Finite-state absorbing block chains (`Matrix.fromBlocks`,
  `Matrix.IsAbsorbingBlock`), Kemeny–Snell fundamental matrix `(1 - Q)⁻¹`, absorption
  probabilities, $L^2$ hitting-time integrability, expectation, variance, equivariance under state
  relabeling, Cramer adjugate ratios, and the `(m + 2)`-state `methodology_absorption_fin2` /
  `methodology_absorption` / `methodology_absorption_dist` specializations.
- **Section 3 (Side-out scoring, `n ≥ 1`)**: Exact `(4n^2 + 8)`-transient-state doubles Markov
  chain (`SideOutState`), block entry verification (`sideOutMatrix_*`), absorbing block verification
  for `pA + pB > 0` and non-absorption at `(0, 0)`, and Theorem 2:
  `sideOutAdvantage n hn` is a symmetric rational function on `[0, 1] × [0, 1] \ {(0, 0)}`
  satisfying `f_n(x, x) = 2 * P(first server wins) - 1` for `x ∈ (0, 1]`.
- **Section 4 (Modified rally scoring, `n ≥ 3`)**: Exact `(2n^2 + 4)`-transient-state Markov
  chain (`ModifiedRallyState`), absorbing block verification for `pA + pB > 0` and non-absorption
  at `(0, 0)`, and Theorem 3: `mrAdvantage n hn` is a symmetric
  rational function on `[0, 1] × [0, 1] \ {(0, 0)}` satisfying
  `f_n^*(x, x) = 2 * P(first server wins) - 1` for `x ∈ (0, 1]`.
- **Section 5 (Hybrid rally scoring, `n ≥ 3`)**: Exact `(4n^2 + 8)`-transient-state Markov chain
  (`HybridRallyState`) combining modified rally scoring with doubles server rotation, block entry
  verification (`hrMatrix_*`), absorbing block verification for `pA + pB > 0` and non-absorption
  at `(0, 0)`, and Theorem 4: `hrAdvantage n hn` is a symmetric
  rational function on `[0, 1] × [0, 1] \ {(0, 0)}` satisfying
  `f_n^\circ(x, x) = 2 * P(first server wins) - 1` for `x ∈ (0, 1]`.
- **Section 6 (Side-out scoring vs. modified rally scoring)**: Fair coin-toss initial distribution
  `coinTossInit` (`π = (1/2, 1/2)`), comparison statistics `P`/`P*` (win probability to `11` vs.
  `21`), `E`/`E*` (expected rally duration), and `SD`/`SD*` (standard deviation of rally duration),
  proving that each equals the symmetric average of Team-A-first and Team-B-first quantities (with
  second-moment averaging under `√(E[T^2] - E[T]^2)` for `SD`/`SD*`), plus rational-domain and
  small-`n` sanity witnesses (`n = 3` and `n = 4`).

In the source paper, the large *Mathematica* computer-algebra rational-function expansions for
`f_11`, `f_15`, `f_21^*(x, x)`, and `f_21^\circ(x, x)` (Sections 3.1, 3.2, Remarks in Sections 4–5,
and the Appendix), together with numerical root/extremum estimates, sign regions `D_1..D_3`,
`A_1..A_4`, and contour/function plots (Figures 3–9), are computational/graphical outputs rather
than formal mathematical proofs, and Sections 1 and 7 are prose introduction and conclusions.

## Module Mapping

| Source section / result | Lean module | Key declarations |
| :--- | :--- | :--- |
| Absorbing Markov chain theory | `PaperLib.Probability.AbsorbingMarkovChain.{Basic,Moments}`, `PaperLib.Probability.MarkovChain.AbsorbingMoments` | `Matrix.IsAbsorbingBlock`, `Matrix.absorbingFundamental`, `Matrix.transientInitMeasure`, `Matrix.inv_one_sub_mul_equiv`, `Matrix.inv_one_sub_mul_eq_adjugate_div_det` |
| Shared carriers & Section 2 | [`Papers/arxiv_2303_02942/Defs.lean`](Papers/arxiv_2303_02942/Defs.lean), [`Papers/arxiv_2303_02942/Common.lean`](Papers/arxiv_2303_02942/Common.lean) | `Outcome`, `DoublesServer`, `TeamServer`, `GameScore`, `IsSymmetricRationalOn`, `twoBranchQ`, `twoBranchS`, `methodology_absorption`, `methodology_absorption_fin2`, `methodology_absorption_dist`, `methodology_lemma_fromBlocks`, `methodology_nonvacuous_witness`, `coinTossInit` |
| Section 3 | [`Papers/arxiv_2303_02942/SideOutModel.lean`](Papers/arxiv_2303_02942/SideOutModel.lean), [`Papers/arxiv_2303_02942/SideOut.lean`](Papers/arxiv_2303_02942/SideOut.lean) | `SideOutState`, `sideOutQ`, `sideOutS`, `sideOutMatrix_*`, `isAbsorbingBlock_sideOut`, `not_isAbsorbingBlock_sideOut_zero_zero`, `sideOutAdvantage`, `thm_windiff_so` |
| Section 4 | [`Papers/arxiv_2303_02942/ModifiedRallyModel.lean`](Papers/arxiv_2303_02942/ModifiedRallyModel.lean), [`Papers/arxiv_2303_02942/ModifiedRally.lean`](Papers/arxiv_2303_02942/ModifiedRally.lean) | `ModifiedRallyState`, `mrQ`, `mrS`, `mrMatrix_*`, `isAbsorbingBlock_mr`, `not_isAbsorbingBlock_mr_zero_zero`, `mrAdvantage`, `thm_windiff_mr` |
| Section 5 | [`Papers/arxiv_2303_02942/HybridRallyModel.lean`](Papers/arxiv_2303_02942/HybridRallyModel.lean), [`Papers/arxiv_2303_02942/HybridRally.lean`](Papers/arxiv_2303_02942/HybridRally.lean) | `HybridRallyState`, `hrQ`, `hrS`, `hrMatrix_*`, `isAbsorbingBlock_hr`, `not_isAbsorbingBlock_hr_zero_zero`, `hrAdvantage`, `thm_windiff_hr`, `card_hybridRallyState_twentyOne` |
| Section 6 (`P`, `P*`, `E`, `E*`, `SD`, `SD*`) | [`Papers/arxiv_2303_02942/Comparison.lean`](Papers/arxiv_2303_02942/Comparison.lean) | `sideOutWinProbCoinToss`, `mrWinProbCoinToss`, `sideOutMeanDurCoinToss`, `mrMeanDurCoinToss`, `sideOutSDDurCoinToss`, `mrSDDurCoinToss`, `section6_comparison_formulas`, `section6_sanity_checks` |
| Package umbrella | [`Papers/arxiv_2303_02942/`](Papers/arxiv_2303_02942/) | Publicly re-exports all nine modules via the top-level chain |

## Formalization Notes

None.
