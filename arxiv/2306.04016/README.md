# Formalization of *On seeded subgraph-to-subgraph matching: The ssSGM Algorithm and matchability information theory* (`arXiv:2306.04016v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of the mathematical definitions, equivalences, lemmas, algorithms, and theorems of Lingyao Meng, Mengqi Lou, Jianyu Lin, Vince Lyzinski, and Donniell E. Fishkind, *"On seeded subgraph-to-subgraph matching: The ssSGM Algorithm and matchability information theory"* (`arXiv:2306.04016v2`, `ssSGM.tex`), proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or `sorry`.

The empirical synthetic experiments (Section 4, `fig:synth`, `fig:runtime`, `fig:diff-size`), real-data Wikipedia experiments (`Mathwiki` in Section 5, `fig:real`, and web-crawl experiments in `fig:real2`), stochastic block model and correlated Bernoulli simulations (Appendix C, `fig:sbm`, `fig:cor-ber`), and `±1` vs. `{0, 1}` SGM comparisons (Appendix D, `fig:SGM_adj`) are simulation/experimental evaluations and are outside formal proof scope; the underlying equal-size and unequal-size correlated Erdős–Rényi random graph models of Section 4 (`erdosRenyiParams`, `erdosRenyiRectParams`) and explicit infinite sequence realizations witnessing `ConsistencyAssumptions` (for both constant and vanishing `q(𝔫)`) are formalized in `ConsistencyProof.lean`.

## Source & Attribution

- **Title**: *On seeded subgraph-to-subgraph matching: The ssSGM Algorithm and matchability information theory*
- **Author(s)**: Lingyao Meng, Mengqi Lou, Jianyu Lin, Vince Lyzinski, Donniell E. Fishkind
- **Copyright**: Copyright © 2023 Lingyao Meng, Mengqi Lou, Jianyu Lin, Vince Lyzinski, Donniell E. Fishkind (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.04016 (`arXiv:2306.04016v2`); arXiv math.OC (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

None.

## Module Map

- `Papers/arxiv_2306_04016/`: top-level barrel re-exporting all submodules.
- `Papers/arxiv_2306_04016/Defs.lean`: adjacency matrices (`paramAdjMatrix`, `signedAdjMatrix`, `zeroDiagSignedAdjMatrix`), matrix polytopes (`partialPermMatrices`, `doublySubstochasticFixedSum`, `canonicalCoreMatrix`, `seedDirectSum`), objective functions (`matchingTraceObj`, `seededMatchingObj`, `glapObj`), `ssSGM`/`GLAP` operators, and the correlated Bernoulli model (`CorrelatedBernoulliParams`, `IsCorrelatedBernoulliGraphs`, `correlatedBernoulliSampleMeasure`, `ConsistencyAssumptions` with sequence `q : ℕ → ℝ`).
- `Papers/arxiv_2306_04016/ObjectiveEquivalences.lean`: Frobenius, disagreeing-pair, and trace equivalences, `{0, 1}`-adjacency counterexample, seeded reduction, and diagonal shift invariance.
- `Papers/arxiv_2306_04016/PolytopeAndAssignment.lean`: Lemma 1 (`convexHull_partialPermMatrices`) via Mathlib's Birkhoff–von Neumann theorem (`Mathlib.Analysis.Convex.Birkhoff`), and Lemma 2 (`upperLeft_isMaxOn_glapObj_of_augmented_isMaxOn`, `glapSolve` optimality) via `PaperLib.Optimization.Combinatorial.Hungarian`.
- `Papers/arxiv_2306_04016/AlgorithmFrankWolfe.lean`: Frank-Wolfe quadratic expansion, exact 1D line search, monotone iterate feasibility and objective ascent (`Algorithm 1`), Frobenius projection, `GLAP` subroutine (`Algorithm 2`), and decoded vertex bijection `ssSgmDecode`.
- `Papers/arxiv_2306_04016/BernoulliConcentration.lean`: three-Bernoulli coupling joint law, realization of `IsCorrelatedBernoulliGraphs`, uniqueness of the joint graph-pair law, and Lemma 4 (`bernoulli_bounded_differences_tail`).
- `Papers/arxiv_2306_04016/ConsistencyBounds.lean`: fixed-pair discrepancy decomposition and cardinality bounds (`\label{eqn:four}`–`\label{eqn:gamma}`).
- `Papers/arxiv_2306_04016/ConsistencyExpectation.lean`: edge-coordinate reductions and strict expectation gap `(eqn:fifteen)` (`integral_discrepancyRV_gt`).
- `Papers/arxiv_2306_04016/ConsistencyTailBound.lean`: active coordinate compression, `L = 8` bounded differences, and exponential tail bound `(eqn:eighteen)` (`discrepancyRV_tail_le`).
- `Papers/arxiv_2306_04016/ConsistencyProof.lean`: counting bound `(eqn:seventeen)`, union bound `(eqn:nineteen)`, Lemma 3 (`bilinear_unique_maximizer_almost_always`), Theorem 1 (`argmax_partialPerm_and_relaxed_eq_singleton_almost_always`), `-1`-diagonal corollary, Section 4 Erdős–Rényi models (`erdosRenyiParams`, `erdosRenyiRectParams`), and standing-hypothesis non-vacuity (`exists_consistencyAssumptions_and_realization`, `exists_consistencyAssumptions_decaying_q`).

## Source-to-Lean Correspondence

| Paper reference (`ssSGM.tex`, `arXiv:2306.04016v2`) | Lean declaration(s) (`Papers.arxiv_2306_04016.*`) |
|:--- |:--- |
| Section 2 (`\label{sec:gmp}`, lines 132–177): graph matching, `(δ₁, δ₂, δ₃)` Frobenius equivalence | `disagreeingPairCount`, `paramAdjMatrix`, `frobeniusNormSq_paramAdjMatrix_sub_conj`, `isMinOn_frobeniusNormSq_paramAdjMatrix_iff` |
| Section 2.1 (`\label{sec:ssgmp}`, lines 179–249): subgraph-subgraph matching, `Π_{c,d,e}`, `±1` trace equivalence, `{0, 1}` counterexample | `partialPermMatrices`, `signedAdjMatrix`, `frobeniusNormSq_sub_conj_eq_disagreeingPairCount`, `frobeniusNormSq_sub_conj_eq_trace`, `isMaxOn_matchingTraceObj_iff_isMinOn_frobeniusNormSq`, `isMaxOn_matchingTraceObj_matrixOfSubgraphBijection_iff`, `exists_counterexample_zeroOneAdj_trace_not_equiv_subgraphMatching` |
| Section 2.1 (`\label{sssmp}`, lines 228–241): seeded subgraph-subgraph matching | `seedDirectSum`, `seededMatchingObj`, `reindex_seedDirectSum_mem_partialPermMatrices_iff`, `isMaxOn_matchingTraceObj_fixingSeeds_iff` |
| Section 3.1, Lemma 1 (`\label{lemma:hull}`, lines 272–274): `conv(Π_{c,d,e}) = 𝒟_{c,d,e}` | `doublySubstochasticFixedSum`, `convexHull_partialPermMatrices`, `isMaxOn_glapObj_doublySubstochasticFixedSum_iff` |
| Section 3.1 & Appendix B, Lemma 2 (`\label{lemma:assign}`, lines 292–298, 1106–1128): GLAP-to-LAP reduction | `glapObj`, `augmentedAssignmentMatrix`, `upperLeft_isMaxOn_glapObj_of_augmented_isMaxOn`, `exists_isMaxOn_glapObj_partialPermMatrices`, `glapSolve_mem_partialPermMatrices`, `isMaxOn_glapObj_glapSolve` |
| Section 3.2 & Algorithms 1–2 (`\label{section:fwm}`, lines 303–426) | `fwInitMatrix_mem_doublySubstochasticFixedSum`, `seededMatchingObj_add_eq`, `seededMatchingObj_line_eq`, `isMaxOn_fwLineSearchCoeff`, `ssSgmIter_mem_doublySubstochasticFixedSum`, `seededMatchingObj_ssSgmIter_mono`, `isMinOn_ssSgmProject`, `ssSgmDecode`, `ssSgmDecode_apply_iff`, `ssSgmDecode_inl`, `card_ssSgmSupports_eq_K` |
| Section 4 (`\label{sec:exp}`, lines 428–604): correlated Erdős–Rényi random graphs | `erdosRenyiParams`, `erdosRenyiRectParams`, `correlatedBernoulliSeqMeasure`, `seqGraphG`, `seqGraphH`, `isCorrelatedBernoulliGraphs_seqGraph`, `exists_consistencyAssumptions_and_realization`, `exists_consistencyAssumptions_decaying_q` |
| Section 6.1 (`\label{section:model}`, lines 691–746): correlated Bernoulli model, standing assumptions (`q` as function of `𝔫`), diagonal shift invariance | `CorrelatedBernoulliParams`, `IsCorrelatedBernoulliGraphs`, `zeroDiagSignedAdjMatrix`, `ConsistencyAssumptions`, `matchingTraceObj_zeroDiag_eq_sub`, `isMaxOn_matchingTraceObj_zeroDiag_iff` |
| Section 6, Theorem 1 (`\label{thm:main}`, lines 748–751, 764–770): almost-always unique core recovery over `Π_{m,n,K}` and `𝒟_{m,n,K}` | `argmax_partialPerm_and_relaxed_eq_singleton_almost_always`, `argmax_signedAdjMatrix_partialPerm_eq_singleton_almost_always` |
| Section 6, Lemma 3 (`\label{lemma:main}`, lines 757–760) | `bilinear_unique_maximizer_almost_always` |
| Appendix A (`\label{appendixA}`, lines 828–855): 3-Bernoulli coupling & cell probabilities | `correlatedEdgeCellProb`, `correlatedBernoulliSampleMeasure`, `couplingGraphG`, `couplingGraphH`, `correlatedEdgeCellProb_covariance`, `isCorrelatedBernoulliGraphs_coupling`, `map_pair_eq_coupling_of_isCorrelatedBernoulliGraphs` |
| Appendix A, Lemma 4 (`\label{thm:bound}`, lines 857–863): Kim–Sudakov–Vu (2002) Bernoulli bounded-differences inequality | `bernoulli_bounded_differences_tail`, `bernoulli_bounded_differences_tail_fintype` |
| Appendix A, Proof of Lemma 3 (`\label{appendixA}`, Equations `(eqn:sum)`–`(eqn:nineteen)`, lines 867–1102) | `discrepancyRV`, `discrepancyRV_eq_diff_sdiff`, `card_setSI_sdiff_bounds`, `card_setSPQ_sdiff_bounds`, `beta_pos_and_gamma_le_two_beta`, `integral_discrepancyRV_gt`, `discrepancyRV_tail_le` |
