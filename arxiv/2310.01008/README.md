# An Objective Improvement Approach to Solving Discounted Payoff Games (`arXiv:2310.01008`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of all definitions, observations, lemmas, theorems, and corollaries
in Daniele Dell'Erba, Arthur Dumas, and Sven Schewe, *An Objective Improvement Approach to Solving
Discounted Payoff Games* (`arXiv:2310.01008`, GandALF 2023 / EPTCS 390), proved unconditionally
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Source & Attribution

- **Title**: *An Objective Improvement Approach to Solving Discounted Payoff Games*
- **Author(s)**: Daniele Dell'Erba, Arthur Dumas, Sven Schewe
- **Copyright**: Copyright © 2023 Daniele Dell'Erba, Arthur Dumas, Sven Schewe (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.01008 (`arXiv:2310.01008v1`); DOI: https://doi.org/10.4204/EPTCS.390.13
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2310_01008` and are exported via
`Papers/arxiv_2310_01008/`:

- `Papers/arxiv_2310_01008/Defs.lean`: Discounted payoff games (`DiscountedPayoffGame`), infinite
  plays and discounted outcomes (`Play`, `Play.outcome`), positional strategies (`MinStrategy`,
  `MaxStrategy`, `JointStrategy`), Bellman contraction, unconditional positional determinacy,
  offsets (`offset`, `weightedOffset`), constraint system $H$ (`SatisfiesH`), objective functions
  (`objFun`, `weightedObjFun`), sharp edges (`sharpEdges`), and co-optimality characterizations.
- `Papers/arxiv_2310_01008/Polytope.lean`: Linear constraint functionals bridging $H$ to
  `TauCeti.polyhedron` and `TauCeti.activeSet`, bases of $H$ (`IsBasis`, `basisVal`), existence of
  optimal basic feasible solutions (`exists_isBasicOptimalVal`, via
  `CslibFrontier.Foundations.LinearAlgebra.Matrix.LinearProgramming`), sharpness (`IsSharp`),
  neighbouring bases (`IsNeighbourBasis`, `IsNeighbourVal`), and improving DPGs (`IsImproving`,
  `isImproving_of_isSharp`).
- `Papers/arxiv_2310_01008/ObjectiveImprovement.lean`: Algorithm 1 (`algNext`, `algStrategySeq`),
  Observations 1–3, Lemmas 1–2, Theorems 1–3, and Corollary 1.
- `Papers/arxiv_2310_01008/Perturbation.lean`: Strategy and game gaps (`strategyGap`, `gameGap`),
  weight-perturbation stability (Lemma 3), almost-sure sharpness under independent uniform weight
  noise via `MeasureTheory.Measure.pi` and `TauCeti.Probability.uniformMeasure` (Lemma 4 and
  Corollary 2), and almost-sure pairwise distinctness and improvingness under random positive offset
  factors (Theorem 4).
- `Papers/arxiv_2310_01008/Witnesses.lean`: Verified Section 3 Figure 1 running examples
  (`uniformExampleGame`, `motivatingGame`) and a joint non-vacuity witness
  (`joint_witness_main_theorems`) inhabiting all main theorem hypotheses simultaneously.

## Main Results

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2310_01008.*`) |
| :--- | :--- |
| Section 2 (`main.tex:150-177`): Positional determinacy & co-optimality | `DiscountedPayoffGame.positional_determinacy`, `DiscountedPayoffGame.eq_gameVal_of_satisfiesH_of_definesStrategies`, `DiscountedPayoffGame.isCoOptimal_iff_val_eq_gameVal`, `DiscountedPayoffGame.isCoOptimal_iff_offset_eq_zero` |
| Section 3 (`main.tex:184-265`): Figure 1 examples | `uniformExampleGame_gameVal`, `motivatingGame_gameVal`, `joint_witness_main_theorems` |
| Observation 1 (`obs:nonneg`, `main.tex:382-385`) | `DiscountedPayoffGame.obs_nonneg`, `DiscountedPayoffGame.obs_nonneg_weighted` |
| Observation 2 (`obs:0strategy`, `main.tex:391-394`) | `DiscountedPayoffGame.obs_zero_strategy`, `DiscountedPayoffGame.obs_zero_strategy_weighted` |
| Theorem 1 (`thm:main`, `main.tex:398-401`) | `DiscountedPayoffGame.thm_main`, `DiscountedPayoffGame.thm_main_weighted` |
| Corollary 1 (`main.tex:422-424`): Algorithm 1 termination & correctness | `DiscountedPayoffGame.cor_algorithm_terminates_correct`, `DiscountedPayoffGame.cor_algorithm_terminates_correct_weighted` |
| Lemma 1 (`lem:better`, `main.tex:454-457`) | `DiscountedPayoffGame.lem_better`, `DiscountedPayoffGame.lem_better_weighted` |
| Observation 3 (`obs:stalegame`, `main.tex:483-487`) | `DiscountedPayoffGame.obs_stalegame` |
| Lemma 2 (`lem:stale`, `main.tex:491-495`) | `DiscountedPayoffGame.lem_stale`, `DiscountedPayoffGame.lem_stale_default`, `DiscountedPayoffGame.lem_stale_weighted` |
| Theorem 2 (`theo:improve`, `main.tex:546-552`) | `DiscountedPayoffGame.thm_improve`, `DiscountedPayoffGame.thm_improve_default` |
| Lemma 3 (`lem9`, `main.tex:591-595`) | `DiscountedPayoffGame.lem_gap_perturbation` |
| Lemma 4 (`l10`, `main.tex:611-613`) | `DiscountedPayoffGame.lem_ae_sharp`, `DiscountedPayoffGame.ae_isSharp_perturbWeight` |
| Corollary 2 (`main.tex:629-631`) | `DiscountedPayoffGame.cor_gap_and_ae_sharp` |
| Theorem 3 (`main.tex:661-666`, biased offsets) | `DiscountedPayoffGame.thm_biased_improve`, `DiscountedPayoffGame.thm_biased_improve_default` |
| Theorem 4 (`t13`, `main.tex:672-676`) | `DiscountedPayoffGame.thm_ae_improving`, `DiscountedPayoffGame.thm_ae_improving_uniform` |

## Formalization Notes

- **Unconditional preliminaries:** Positional determinacy of discounted payoff games (cited to
  Zwick & Paterson 1996 in Section 2) and existence of optimal basic feasible solutions to the
  objective-improvement LP (Section 4) are proved unconditionally under standard Lean axioms using
  Mathlib's `ContractingWith` Banach fixed-point theorem, `TauCeti.polyhedron`, and
  `CslibFrontier.Foundations.LinearAlgebra.Matrix.LinearProgramming`.
- **Standing non-termination assumption in Section 5.3:** Theorems 2 (`theo:improve`,
  `main.tex:546-552`) and 3 (`main.tex:661-666`) carry the standing assumption of Section 5.3
  (`main.tex:517,523`) that `val` does not yet define strategies for both players
  (`¬ G.DefinesStrategies val`), since when `val` already defines strategies we have
  `f_σ(val) = 0` and no feasible valuation can strictly decrease a non-negative objective.
- **Adequate stale edge sets:** Lemma 2 (`lem_stale`) and Theorems 2–3 (`thm_improve`,
  `thm_biased_improve`) are proved for any edge set $E_{\mathrm{val}}^\sigma$ satisfying
  `IsAdequateStaleEdgeSet` (strictly generalizing the statement once $E_{\mathrm{val}}^\sigma$ is
  given), together with `_default` variants (`lem_stale_default`, `thm_improve_default`,
  `thm_biased_improve_default`) taking `HasNoLocalImprovement` and instantiating the canonical set
  $E_{\mathrm{val}} \cup \{(v, \sigma(v)) \mid v \in V\}$.
- **Sharpness and improvingness:** In `Polytope.lean`, `isImproving_of_isSharp` establishes that
  primal non-degeneracy (`IsSharp`) already guarantees a strictly improving single base change at
  every non-optimal feasible basis; in `Perturbation.lean`, `thm_ae_improving` and
  `thm_ae_improving_uniform` additionally formalize the paper's exact argument (`main.tex:678-697`)
  that independent atomless positive offset factors almost surely yield pairwise distinct objective
  values across all distinct feasible bases for every strategy.
