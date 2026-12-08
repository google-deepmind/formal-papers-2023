# Formalization of *Estimating Parameters of Large CTMP from Single Trajectory with Application to Stochastic Network Epidemics Models*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Statement discrepancies identified in the compiled LaTeX source
(`Network_Process_Estimation_format.tex`, `arXiv:2303.08323v1`)
during formalization in Lean 4:

1. **Section 4.1, Lemma 4.1 (, lines 817–826) — Necessity of `|S(x)| = |S(x')|` and `\sum_{k \in S(x)} m_k = \sum_{k \in S(x')} m_k`**:
   - **Compiled claim**: For the contact process, two different configurations $x$ and $x'$ belong to the same holding class if and only if $|\mathcal{S}(x)| = |\mathcal{S}(x')|$ and $\sum_{k \in \mathcal{S}(x)} m_k = \sum_{k \in \mathcal{S}(x')} m_k$.
   - **Note**: The "if" (sufficiency) direction holds unconditionally, whereas the "only if" (necessity) direction requires linear independence of the parameter combinations $(N - s)\mu + s\beta + m\delta$ over integer differences $\Delta s, \Delta m \in \mathbb{Z}$ (specifically, $\Delta s (\beta - \mu) + \Delta m \delta = 0 \implies \Delta s = \Delta m = 0$). For degenerate nonnegative (and even strictly positive) rates $(\mu, \beta, \delta)$, distinct pairs $(s, m)$ can yield equal departure rates.
   - **Counterexample (`Papers/arxiv_2303_08323/ContactProcess.lean`, `contactProcess_sameHoldingClass_not_iff_unconditional`)**: On the 3-vertex path graph $0 - 1 - 2$ with $(\mu, \beta, \delta) = (2, 3, 1)$, configurations $x = [1, 0, 1]$ ($|\mathcal{S}(x)| = 1$, $\sum m_k = 2$) and $x' = [0, 0, 0]$ ($|\mathcal{S}(x')| = 3$, $\sum m_k = 0$) both have departure rate $9$, so $q(x, x) = q(x', x') = -9$, even though $|\mathcal{S}(x)| \neq |\mathcal{S}(x')|$.
   - **Formalization repair**: Sufficiency is proved unconditionally (`contactProcess_sameHoldingClass_of_invariants`), and the full equivalence is proved under the exact nondegeneracy hypothesis (`contactProcess_sameHoldingClass_iff_of_nondegenerate`).

2. **Section 4.1, Lemma 4.2 (lines 910–915) — Exact count `K = N + 1` on complete graphs**:
   - **Compiled claim**: On a complete graph $G(V, E)$ with $|V| = N$, the number of holding classes is $K = N + 1$.
   - **Note**: For a complete graph, $\sum_{k \in \mathcal{S}(x)} m_k = s(N - s)$ depends only on $s = |\mathcal{S}(x)|$, so $K \le N + 1$ holds unconditionally. Equality $K = N + 1$ holds if and only if the level departure rates $\varphi(s) = (N - s)\mu + s\beta + s(N - s)\delta$ are pairwise distinct on $\{0, 1, \dots, N\}$.
   - **Counterexample (`Papers/arxiv_2303_08323/JointNonVacuity.lean`, `completeTwoDegenerate_sameHoldingClass`, `completeTwoDegenerate_numHoldingClasses_lt`)**: On the complete graph $K_2$ ($N = 2$) with strictly positive parameters $(\mu, \beta, \delta) = (1, 1, 1)$, the all-susceptible configuration $[0, 0]$ ($s = 2$) and the all-infected configuration $[1, 1]$ ($s = 0$) both have departure rate $2$, giving $K < 3 = N + 1$.
   - **Formalization repair**: We prove the unconditional upper bound `contactProcess_numHoldingClasses_top_le` ($K \le N + 1$) and the exact characterization `contactProcess_numHoldingClasses_top_eq_iff` ($K = N + 1$ iff $\varphi$ is injective on $\{0, \dots, N\}$).

3. **Section 5.1, Lemma 5.1 (, , lines 963–972) — Set vs. multiset of `{m_k : k \in S(x)}` and necessity**:
   - **Compiled claim**: For the reversible contact process, two different configurations $x$ and $x'$ belong to the same holding class if and only if $|\mathcal{S}(x)| = |\mathcal{S}(x')|$ and $\{m_k : k \in \mathcal{S}(x)\} = \{m_k : k \in \mathcal{S}(x')\}$, stating explicitly that equality is set equality.
   - **Discrepancy (a — set vs. multiset)**: Set equality of $\{m_k : k \in \mathcal{S}(x)\}$ ignores multiplicities of each degree value $d$ in the proof's expansion $\sum_{d} |\{s \in \mathcal{S}(x) : m_s = d\}| \beta \delta^d$, and is insufficient even when $|\mathcal{S}(x)| = |\mathcal{S}(x')|$ and $\mu, \beta, \delta > 0$.
   - **Counterexample (a) (`Papers/arxiv_2303_08323/ReversibleContactProcess.lean`, `revContactProcess_finset_eq_not_sufficient`)**: On the 4-vertex path $0 - 1 - 2 - 3$ with $(\mu, \beta, \delta) = (1, 1, 2)$, configurations $x = [1, 0, 0, 0]$ (susceptible neighbor counts $[1, 0, 0]$) and $x' = [0, 1, 0, 0]$ (susceptible neighbor counts $[1, 1, 0]$) both have $|\mathcal{S}| = 3$ and underlying set $\{0, 1\}$, yet their departure rates are $1 + (2^1 + 2^0 + 2^0) = 5$ and $1 + (2^1 + 2^1 + 2^0) = 6$.
   - **Discrepancy (b — necessity for degenerate parameters)**: Even after replacing set equality with multiset equality `susceptibleNeighborMultiset G x = susceptibleNeighborMultiset G x'`, the "only if" direction fails for degenerate strictly positive parameters (e.g., $\delta = 1$ with $\mu = \beta = 1$).
   - **Counterexample (b) (`Papers/arxiv_2303_08323/ReversibleContactProcess.lean`, `revContactProcess_sameHoldingClass_not_iff_unconditional`)**: On the 3-vertex path $0 - 1 - 2$ with $(\mu, \beta, \delta) = (1, 1, 1)$, configurations $[0, 0, 0]$ and $[1, 0, 0]$ both have departure rate $3$, yet have susceptible multisets $[0, 0, 0]$ and $[1, 0]$.
   - **Formalization repair**: Sufficiency is proved unconditionally using multiset equality (`revContactProcess_sameHoldingClass_of_multiset_eq`), which cleanly supports Theorem 5.1 and Corollary 5.1.

## Source & Attribution

- **Title**: *Estimating Parameters of Large CTMP from Single Trajectory with Application to Stochastic Network Epidemics Models*
- **Author(s)**: Seyyed A. Fatemi, June Zhang
- **Copyright**: Copyright © 2023 Seyyed A. Fatemi, June Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.08323 (`arXiv:2303.08323v1`); arXiv stat.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all compiled mathematical definitions, lemmas, theorems, corollaries, estimator constructions, and error metrics in `Network_Process_Estimation_format.tex` (`arXiv:2303.08323v1`) under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms. Where the compiled paper omits nondegeneracy or multiset hypotheses (documented in `## Formalization Notes`), both the sharp amended statements and explicit counterexamples are formalized. Experimental simulation plots (Section 6 holding-class counts on Erdős–Rényi/Watts–Strogatz graphs and Sections 7.1–7.2 Monte Carlo trajectories on Erdős–Rényi and IEEE 118-bus power grid graphs) are empirical figures outside the theorem/definition scope, while the Section 7 evaluation metrics (MAE via `ProbabilityTheory.sampleMAE` and SMAPE) are formalized.

## Module Map

| Module | Source Sections / Labels | Key Declarations |
|:--- |:--- |:--- |
| `Papers.arxiv_2303_08323.MarkovHoldingClasses` (`Papers/arxiv_2303_08323/MarkovHoldingClasses.lean`) | Section 3: , , , , , , , , , ,  | `holdingSetoid`, `holdingClass`, `holdingClasses`, `numHoldingClasses`, `holdingClasses_isPartition`, `numHoldingClasses_le_card_image_of_factor`, `HasLinearHoldingRates`, `Trajectory`, `transitionRateMLE`, `stateHoldingRateMLE`, `stateHoldingRateMLE_eq_sum_transitionRateMLE`, `holdingClassRateMLE`, `holdingClassRateUMVUE`, `weightedLeastSquaresLoss`, `weightedLeastDeviationLoss`, `IsWLSSolution`, `isWLSSolution_iff_sqrt`, `IsLADSolution`, `closedFormWLS`, `isWLSSolution_closedFormWLS`, `observedHoldingClasses`, `observedFeatureMatrix`, `observedClassRatesMLE`, `estimateThetaWLS`, `estimateThetaWLS_eq_of_exact_rates` |
| `Papers.arxiv_2303_08323.ContactProcess` (`Papers/arxiv_2303_08323/ContactProcess.lean`) | Section 4: , , , Lemma 4.1, Theorem 4.1, Corollary 4.1, Lemma 4.2 | `Config`, `susceptibleSet`, `healFlip`, `infectFlip`, `infectedNeighborCount`, `totalSusceptibleInfectedNeighbors`, `contactProcessGenerator`, `contactProcessGenerator_isMarkovGenerator`, `contactProcessGenerator_departureRate`, `contactFeatureMatrix`, `contactProcess_hasLinearHoldingRates`, `contactProcess_sameHoldingClass_of_invariants`, `contactProcess_sameHoldingClass_iff_of_nondegenerate`, `contactProcess_sameHoldingClass_not_iff_unconditional`, `contactProcess_numHoldingClasses_le`, `contactProcess_numHoldingClasses_le_of_degree_le`, `degreeBounded_holdingClass_bound_le`, `totalSusceptibleInfectedNeighbors_top`, `contactProcess_numHoldingClasses_top_le`, `contactProcess_numHoldingClasses_top_eq_iff` |
| `Papers.arxiv_2303_08323.ReversibleContactProcess` (`Papers/arxiv_2303_08323/ReversibleContactProcess.lean`) | Section 5: , , Lemma 5.1, Theorem 5.1, Corollary 5.1; Section 7 error metrics | `revContactProcessGenerator`, `revContactProcessGenerator_isMarkovGenerator`, `revContactEquilibriumWeight`, `revContactProcessGenerator_detailedBalance`, `revContactProcessGenerator_departureRate_eq_sum_degree`, `revContactFeatureMatrix`, `revContactLiftedParam`, `revContactProcess_hasLinearHoldingRates`, `susceptibleNeighborMultiset`, `revContactProcess_sameHoldingClass_of_multiset_eq`, `revContactProcess_finset_eq_not_sufficient`, `revContactProcess_sameHoldingClass_not_iff_unconditional`, `revContactProcess_numHoldingClasses_le`, `revContactProcess_numHoldingClasses_le_of_degree_le`, `revContactProcess_numHoldingClasses_le_split_factorial`, `ProbabilityTheory.sampleMAE`, `symmetricMeanAbsolutePercentageError`, `symmetricMeanAbsolutePercentageError_le_hundred` |
| `Papers.arxiv_2303_08323.JointNonVacuity` (`Papers/arxiv_2303_08323/JointNonVacuity.lean`) | Intended-domain non-vacuity and complete-graph counterexample | `completeThreeContactGenerator_isMarkovGenerator`, `completeThreeContactGenerator_numHoldingClasses`, `irrationalRates_nondegenerate`, `completeThreeRevContactGenerator_hasLinearHoldingRates`, `completeTwoDegenerate_sameHoldingClass`, `completeTwoDegenerate_numHoldingClasses_lt`, `sampleTrajectory_mle_zero_one`, `sampleTrajectory_holdingClassRateMLE`, `sampleTrajectory_holdingClassRateUMVUE`, `sampleTrajectory_estimateThetaWLS_eq`, `sampleClosedFormWLS_isWLSSolution`, `sampleLAD_isLADSolution`, `sampleMAE_and_SMAPE_witness` |
| `Papers.arxiv_2303_08323` (`Papers/arxiv_2303_08323/`) | Umbrella module | Re-exports all four paper modules |

## Verification

- `lake build`
- `lake exe runLinter --no-build`
- `lake exe module-system 'Papers.arxiv_2303_08323'`
- `lake exe axioms --module 'Papers.arxiv_2303_08323'`
