# Formalization of `arXiv:2307.02428v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Sampling lattice points in a polytope: a Bayesian biased algorithm with random updates*
- **Author(s)**: Miles Bakenhus, Sonja Petrović
- **Copyright**: Copyright © 2023 Miles Bakenhus, Sonja Petrović (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.02428 (`arXiv:2307.02428v1`); DOI: https://doi.org/10.2140/astat.2024.15.61; Alg. Stat. 15 (2024) 61-83
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers the mathematical definitions, constructions, algebraic-statistics examples, Bayesian conjugacy and moment identities, and asymptotic fiber-discovery convergence theorems of `arXiv:2307.02428v1` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Polytopes, fibers, lattice bases & Markov bases (Introduction, Section 1, Appendix)**: `polytope`, `fiber`, `IsLatticeBasis`, `IsMinimalLatticeBasis`, `fiberGraph`, `IsMarkovBasis`, finiteness criteria (`finite_fiber_of_isBounded_polytope`, `isBounded_polytope_of_pos_row_comb`, `finite_fiber_of_ker_inter_nonneg_eq_zero`), the connectivity characterization (`isMarkovBasis_iff_connected`), and the $2 \times 4$ twisted cubic separation witness (`twistedCubic_latticeBasis_not_markovBasis`) illustrating why a minimal lattice basis need not form a Markov basis.
- **Skellam proposal distribution, Gamma–Poisson conjugacy & algorithms (Section 2, Appendix)**: `skellamVecMeasure`, `skellamVecMeasure_singleton_pos`, `integral_skellamVecMeasure`, `variance_skellamVecMeasure`, `poissonBatchKernel`, `gammaPosteriorKernel`, `posterior_poissonBatchKernel_gammaMeasure`, `integral_gammaPosteriorKernel`, `sampleLoop` (Algorithm 2.1), `updateLoop` (Algorithm 2.2), `rumbaSelectMeasure` (Equation (1)), `rumbaStepKernel` and `rumbaChainLaw` (Algorithm 2.3), `integral_candidate_updateLoop_symmetric` (conditional expectation centroid identity), and `twistedCubic_sampleSingleStep_connects`.
- **Convergence in probability to the fiber (Section 2, Subsection 2.1, & Section 4, Subsection 4.1)**:
  - Theorem 2.1: `sampleLoop_not_mem_prob` and `tendsto_sampleLoop_discovered_eq_fiber` ($\mathrm{P}(\mathcal{F}_{t,i} = \mathcal{F}_A(u)) \to 1$ as $J \to \infty$).
  - Corollary 2.2: `updateStepKernel`, `updateChainLaw`, and `tendsto_updateChain_discovered_eq_fiber` ($\mathrm{P}(\mathcal{F}_{t,I} = \mathcal{F}_A(u)) \to 1$ as $I \to \infty$).
  - Theorem 2.3: `tendsto_rumbaChain_discovered_eq_fiber` ($\mathrm{P}(\mathcal{F}_T = \mathcal{F}_A(u)) \to 1$ as $T \to \infty$), and `tendsto_rumbaChain_defaultParams` for the Subsection 4.1 default hyperparameters $\alpha^\pm_{0,k} = 1/K, \beta^\pm_{0,k} = 1$.
- **Algebraic-statistics models & benchmark fibers (Section 3, Subsections 3.1–3.3)**: `indepMatrix`, `indepLatticeBasis`, the Diaconis–Sturmfels $4 \times 4$ table (`ds98Table`, `ds98Marginal`, `ds98Table_mem_fiber`, Figure 5), `noThreeFactorMatrix`, `noThreeFactorLatticeBasis`, and the Hemmecke–Windisch segmented-fiber family $A_k$ (`hwMatrix`, `hwTarget`, `card_fiber_hwMatrix`, `card_fiber_hwMatrix_ten` giving $2^{10+1} = 2048$ fiber elements at $k = 10$, `hwBridgeMove_unique_between_segments`, `hwFiberGraph_bridge_unique`).

Empirical runtime timings and simulation figures from Section 3 (Figures 4–12) are experimental benchmarks and are not formalized.

## Module Structure

| Source Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Introduction, Section 1, Appendix | `Papers/arxiv_2307_02428/Fiber.lean` | `polytope`, `fiber`, `IsLatticeBasis`, `IsMinimalLatticeBasis`, `fiberGraph`, `IsMarkovBasis`, `isMarkovBasis_iff_connected`, `twistedCubic_latticeBasis_not_markovBasis` |
| Section 3 (Subsections 3.1–3.3) | `Papers/arxiv_2307_02428/Models.lean` | `indepMatrix`, `indepLatticeBasis`, `ds98Table`, `ds98Table_mem_fiber`, `noThreeFactorMatrix`, `noThreeFactorLatticeBasis`, `hwMatrix`, `card_fiber_hwMatrix_ten`, `hwFiberGraph_bridge_unique` |
| Section 2 (Algorithms 2.1–2.2), Appendix | `Papers/arxiv_2307_02428/BayesianUpdate.lean` | `skellamVecMeasure`, `integral_skellamVecMeasure`, `variance_skellamVecMeasure`, `posterior_poissonBatchKernel_gammaMeasure`, `integral_gammaPosteriorKernel`, `sampleLoop`, `updateLoop`, `integral_candidate_updateLoop_symmetric` |
| Section 2, Subsection 2.1 (Theorem 2.1, Corollary 2.2) | `Papers/arxiv_2307_02428/SampleConvergence.lean` | `sampleBatchMeasure`, `singleHitProb_pos`, `sampleLoop_not_mem_prob`, `tendsto_sampleLoop_discovered_eq_fiber`, `updateStepKernel`, `updateChainLaw`, `tendsto_updateChain_discovered_eq_fiber` |
| Section 2 (Equation (1), Algorithm 2.3, Theorem 2.3), Section 4, Subsection 4.1 | `Papers/arxiv_2307_02428/RumbaConvergence.lean` | `uniformFinsetMeasure`, `mixtureSelectMeasure`, `rumbaSelectMeasure`, `rumbaStepKernel`, `rumbaChainLaw`, `tendsto_rumbaChain_discovered_eq_fiber`, `defaultAlpha`, `defaultBeta`, `tendsto_rumbaChain_defaultParams` |
| Umbrella re-export | `Papers/arxiv_2307_02428/` | Imports and re-exports all five modules above |
