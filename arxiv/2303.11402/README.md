# Formalization of `arXiv:2303.11402v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Phase transition in percolation games on rooted Galton-Watson trees* (`arXiv:2303.11402v2`).

## Formalization Notes

Compiled source reviewed: `Paper_draft_4.tex` (lines 1–855, up to `\end{document}`).

None.

## Source & Attribution

- **Title**: *Phase transition in percolation games on rooted Galton-Watson trees*
- **Author(s)**: Sayar Karmakar, Moumanti Podder, Souvik Roy, Soumyarup Sadhukhan
- **Copyright**: Copyright © 2023 Sayar Karmakar, Moumanti Podder, Souvik Roy, Soumyarup Sadhukhan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.11402 (`arXiv:2303.11402v2`); arXiv math.PR (2023-03-20)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every compiled definition, lemma, proposition, remark, and theorem in `Paper_draft_4.tex` (lines 1–855, up to `\end{document}`; uncompiled post-`\end{document}` draft text on lines 856–912 is excluded) is proved unconditionally in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems and no unproven conjecture hypotheses.

All declarations live in `namespace Papers.arxiv_2303_11402` and are built directly on canonical Galton–Watson tree, probability generating function, probability distribution, and maximal-coupling infrastructure from `Mathlib`, `TauCeti`, and `PaperLib`.

## Module Map

| Module | Source Coverage | Key Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2303_11402/`](Papers/arxiv_2303_11402/) | Full compiled paper (`arXiv:2303.11402v2`) | Top-level umbrella exporting all 9 submodules |
| [`Defs.lean`](Papers/arxiv_2303_11402/Defs.lean) | §1.2, §2 (including Lemma 2.1), §2.1 | `MemGameParams`, `labelMeasure`, `bondPlayStep`, `bondWin`, `bondLose`, `bondDraw`, `bondDuration`, `iUnion_bondWinBy_eq_bondWin`, `bondDraw_eq_compl` |
| [`SiteGame.lean`](Papers/arxiv_2303_11402/SiteGame.lean) | §1.2, §3 | `sitePlayStep`, `siteWin`, `siteLose`, `siteDraw`, `siteDuration`, `sitePlayOutcome_eq_bondPlayOutcome`, `iUnion_siteWinBy_eq_siteWin` |
| [`Measures.lean`](Papers/arxiv_2303_11402/Measures.lean) | §1.2–§1.3, §2 (Lemma 2.1), §3 | `bondGameMeasure`, `siteGameMeasure`, `gwGameMap`, `bondWinByProb_tendsto`, `siteWinByProb_tendsto` |
| [`Recurrence.lean`](Papers/arxiv_2303_11402/Recurrence.lean) | §1.3 (Theorems 1.1–1.2), §2.1–§2.3 (Lemma 2.2), §3–§3.1, §4.1 (Lemma 4.1, Theorem 4.2) | `bondWinByProb_succ`, `bondLoseByTrans_succ`, `gwFixedPoint`, `main_gw_bond`, `edgeToSiteLabels`, `siteWinProb_eq_bondWinTrans`, `main_gw_site`, `unique_fixedPoint_of_deriv_le_one`, `bondDrawProb_eq_zero_iff_of_inflection` |
| [`PhaseTransition.lean`](Papers/arxiv_2303_11402/PhaseTransition.lean) | §1.3 (Theorems 1.3–1.4), §4.2 (including Remark 4.3 on the d-regular tree case π = 1), §4.3 | `binomialInflection`, `binomial_bondDrawProb_eq_zero_iff`, `regular_bondDrawProb_eq_zero_iff`, `poissonInflection`, `poisson_bondDrawProb_eq_zero_iff` |
| [`NegativeBinomial.lean`](Papers/arxiv_2303_11402/NegativeBinomial.lean) | §1.3 (Theorems 1.5–1.6), §4.4 (including Remark 4.4 on the Geometric case r = 1), §4.5 | `negBinInflection`, `negativeBinomial_bondDrawProb_eq_zero_iff`, `geometric_bondDrawProb_eq_zero`, `twoPointOffspringMeasure`, `twoPoint_bondDrawProb_eq_zero_iff` |
| [`Automaton.lean`](Papers/arxiv_2303_11402/Automaton.lean) | §5.1 (Definition 5.1), §5.2 | `RegTreeGen`, `ProbTreeAutomaton`, `tvNorm`, `tvNorm_eq_sInf_coupling`, `ProbTreeAutomaton.IsErgodic`, `bondGamePTA` |
| [`Ergodicity.lean`](Papers/arxiv_2303_11402/Ergodicity.lean) | §5.2–§5.3 (Theorem 5.2) | `bondRootLaw`, `bondGamePTA_mixtureRootLaw_bondRootLaw`, `coupledGenConfig`, `bondDrawProb_eq_zero_iff_isErgodic`, `bondGamePTA_isErgodic_iff` |
| [`ExpectedDuration.lean`](Papers/arxiv_2303_11402/ExpectedDuration.lean) | §1.3 (Theorem 1.7), §6 | `measurable_bondDuration`, `ae_bondDuration_lt_top_iff_bondDrawProb_eq_zero`, `integral_bondDuration_eq`, `expected_bondDuration_lt_top`, `expected_bondDuration_lt_top_dirac_two` |
