# Sufficient Loading Conditions for Self-Organization in the $n$-Dimensional BML Model

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Valery V. Kozlov, Alexander G. Tatashev, and Marina V. Yashina, *"Sufficient Loading Conditions for Self-organization in the $n$-dimensional Version of BML Model with Stochastic Direction Choice"*, [`arXiv:2310.02291v1`](https://arxiv.org/abs/2310.02291) (`KTYA_01.tex`).

## Formalization Notes

Two statement discrepancies were identified while formalizing Section 4, Lemma 4 of Valery V. Kozlov, Alexander G. Tatashev, and Marina V. Yashina, *"Sufficient Loading Conditions for Self-organization in the $n$-dimensional Version of BML Model with Stochastic Direction Choice"* (`KTYA_01.tex`, `arXiv:2310.02291v1`). Both discrepancies are confined to the informal statement of Lemma 4; Theorem 1 (`theorem1_self_organization`) is true as stated.

### 1. Section 4, Lemma 4: Polarity Slip in Zero-Cluster Length (`"clusters of length less than 2"`)

- **Source location**: `KTYA_01.tex` (`arXiv:2310.02291v1`), Section 4, Lemma 4:
  > *If the system never results in the state of free movement, then, for any realization of the stochastic process, there exists a moment $t_0$ such that, for any $t \ge t_0$, the vector $X(t)$ does not contain clusters of length less than $2$.*
- **Note**: The phrase *"does not contain clusters of length less than $2$"* is a polarity slip for *"does not contain clusters of zeros of length not less than $2$"* (i.e., length $\ge 2$). Both the proof of Lemma 4 and the proof of Theorem 1 in `KTYA_01.tex` rely on the eventual absence of clusters of zeros of length $\ge 2$ (`"clusters of zeros of length not less 2"`). Literally, whenever $1 \le m < d$, any binary vector $X(t) \in \{0, 1\}^{\mathbb{Z}/d}$ with no zero cluster of length $\ge 2$ has all zero clusters of length $1 < 2$.
- **Compiling counterexample**: [`lemma4_literal_lt_two_counterexample`](Papers/arxiv_2310_02291/ErrataCounterexamples.lean) constructs `threeByThreeCounterState` on the $3 \times 3$ torus ($n = 2$, $N_1 = N_2 = 3$, $d = 3$, $m = 2 < 9$, $q = 0$, particles at $(0, 0)$ and $(0, 1)$ both with vertical direction $1$). All standing assumptions of the model hold, the deterministic trajectory `bmlDetStep^[t] threeByThreeCounterState` never enters `IsFreeMovement`, and at every step $t \in \mathbb{N}$ the vector `diagVec (bmlDetStep^[t] threeByThreeCounterState) t` contains a cyclic zero cluster of length $1 < 2$ (`HasZeroClusterLtTwo`).

### 2. Section 4, Lemma 4: Universal Quantifier over Stochastic Realizations (`"for any realization of the stochastic process"`)

- **Source location**: `KTYA_01.tex` (`arXiv:2310.02291v1`), Section 4, Lemma 4.
- **Note**: Even after replacing *"clusters of length less than $2$"* with *"clusters of zeros of length not less than $2$"* ($\ge 2$), the conclusion holds **almost surely** rather than for every positive-probability realization when $0 < q < 1$. By definition (`KTYA_01.tex`, Section 4), a configuration is a state of free movement only if all particles continue to move with probability $1$ over all future direction choices. When $0 < q < 1$, a trajectory can avoid collisions indefinitely along a specific sequence of direction choices without ever entering a state of free movement, so no particle experiences infinitely many delays along that sample path.
- **Compiling counterexample**: [`not_isFreeMovement_fiveByFive`](Papers/arxiv_2310_02291/ErrataCounterexamples.lean) and [`lemma4_all_realizations_counterexample`](Papers/arxiv_2310_02291/ErrataCounterexamples.lean) consider the $5 \times 5$ torus ($n = 2$, $N_1 = N_2 = 5$, $d = 5$) with $m = 3 < 25$ particles and direction-change probability $q = 1/2$:
  1. `not_isFreeMovement_fiveByFive` proves that **no** configuration $\sigma$ in the state space satisfies `IsFreeMovement`, so from every initial state the system never enters a state of free movement.
  2. `lemma4_all_realizations_counterexample` constructs an explicit trajectory $\omega : \mathbb{N} \to \mathrm{BMLState}\ ![5, 5]\ 3$ (starting at $(0, 0), (0, 1), (4, 3)$ with directions alternating between $(0, 1, 0)$ at even times and $(1, 0, 1)$ at odd times) such that every transition step has strictly positive probability (`0 < bmlStepPMF ... (ω t) (ω (t + 1))`), yet at every time $t \in \mathbb{N}$ the vector `diagVec (ω t) t` retains a cyclic zero cluster of length $2 \ge 2$ (`1 ≤ numZeroClustersGeTwo 5 (diagVec (ω t) t)`).

### Amended Statements in the Formalization

In [`Papers/arxiv_2310_02291/SelfOrganization.lean`](Papers/arxiv_2310_02291/SelfOrganization.lean):
- [`lemma4_deterministic`](Papers/arxiv_2310_02291/SelfOrganization.lean) establishes that for $q = 0$, if a trajectory never enters `IsFreeMovement`, then `numZeroClustersGeTwo (latticeGcd N) (diagVec (bmlDetStep^[t] σ₀) t) = 0` for all sufficiently large $t$.
- [`lemma4_almost_sure`](Papers/arxiv_2310_02291/SelfOrganization.lean) establishes that for any $0 \le q < 1$ and any initial state $\sigma_0$, for `markovChainLaw (Measure.dirac σ₀) (bmlKernel N m q hq0 hq1.le)`-almost every realization $\omega$, if $\omega$ never enters `IsFreeMovement`, then `numZeroClustersGeTwo (latticeGcd N) (diagVec (ω t) t) = 0` for all sufficiently large $t$.
- [`theorem1_self_organization`](Papers/arxiv_2310_02291/SelfOrganization.lean), [`theorem1_sup_meanHittingTime_lt_top`](Papers/arxiv_2310_02291/SelfOrganization.lean), [`theorem1_ae_self_organization`](Papers/arxiv_2310_02291/SelfOrganization.lean), and [`theorem1_hasLaw`](Papers/arxiv_2310_02291/SelfOrganization.lean) prove Theorem 1 unconditionally for all $m \le d / 2$ and $0 \le q < 1$.

## Source & Attribution

- **Title**: *Sufficient Loading Conditions for Self-organization in the $n$-dimensional Version of BML Model with Stochastic Direction Choice*
- **Author(s)**: Valery V. Kozlov, Alexander G. Tatashev, Marina V. Yashina
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2310.02291 (`arXiv:2310.02291v1`); arXiv math.OC (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, theorems, counterexamples, and non-vacuity witnesses are formalized **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms. All paper-specific declarations live inside `namespace Papers.arxiv_2310_02291`.

Two scope notes apply to the source preprint (`KTYA_01.tex`, `arXiv:2310.02291v1`):
1. The source archive comprises `KTYA_01.tex`, `arxiv.sty`, and the two illustrative figures (`Fig_01.jpg` and `Fig_02.jpg`, depicting $n = 2$ trajectories for $q = 0$ and $0 < q < 1$); the complete $n$-dimensional transition rules stated in Section 2 and illustrated in Figures 1--2 are formalized directly.
2. In Section 4 (`Lemma 4`), the printed statement contains a polarity slip (`"clusters of length less than 2"` instead of `"clusters of zeros of length not less than 2"`) and quantifies over *"any realization of the stochastic process"* where almost-sure validity holds for $0 < q < 1$. Both discrepancies are documented with compiling counterexamples in `## Formalization Notes` and [`Papers/arxiv_2310_02291/ErrataCounterexamples.lean`](Papers/arxiv_2310_02291/ErrataCounterexamples.lean), while the deterministic ($q = 0$) and almost-sure ($0 \le q < 1$) amended forms are proved in [`Papers/arxiv_2310_02291/SelfOrganization.lean`](Papers/arxiv_2310_02291/SelfOrganization.lean) and used to establish Theorem 1 unconditionally.

## Section-to-Module Mapping

| Source Section (`KTYA_01.tex`) | Mathematical Content | Lean Module | Key Declarations |
|:--- |:--- |:--- |:--- |
| Section 2 (Description of model) | $n$-dimensional torus $N_1 \times \dots \times N_n$, $m$ particles, sequential priority ECA-184 movement, stochastic direction update with probability $q \in [0, 1)$ | [`Papers/arxiv_2310_02291/Model.lean`](Papers/arxiv_2310_02291/Model.lean) | `Torus`, `unitStep`, `BMLState`, `subStep`, `posBeforeStep`, `movePos`, `Moves`, `dirStepPMF`, `bmlStepPMF`, `bmlKernel` |
| Section 3 (BML model in terms of Buslaev nets) | Buslaev net contour decomposition ($q = 0$) into $\prod_{j \ne i} N_j$ contours of type $i$ with priority conflict resolution | [`Papers/arxiv_2310_02291/Model.lean`](Papers/arxiv_2310_02291/Model.lean) | `ContourIndex`, `card_contourIndex`, `contourCell`, `contourCell_injective`, `contourCell_succ`, `existsUnique_contour_mem`, `subStep_contour_eca184` |
| Section 4 (Opening) | State of free movement and unit step velocity | [`Papers/arxiv_2310_02291/Model.lean`](Papers/arxiv_2310_02291/Model.lean) | `IsFreeMovement`, `isFreeMovement_iff_ae_forall`, `isFreeMovement_iff_forall_reaches`, `isFreeMovement_zero_iff`, `stepVelocity`, `stepVelocity_eq_one_of_isFreeMovement` |
| Section 4 (Diagonals & Lemmas 1–3) | Greatest common divisor $d = \gcd(N_1, \dots, N_n)$, diagonals $\bmod d$, phase $\phi_s(t)$, occupancy vector $X(t)$, zero-cluster monotonicity, alternating free-movement criterion | [`Papers/arxiv_2310_02291/Diagonals.lean`](Papers/arxiv_2310_02291/Diagonals.lean) | `latticeGcd`, `diagonal`, `statePhi`, `diagVec`, `lemma1_statePhi_of_moves`, `lemma1_statePhi_of_not_moves`, `lemma2_zero_cluster_step`, `IsZeroCluster`, `numZeroClustersGeTwo`, `lemma3_leftLimits_subset`, `lemma3_numZeroClustersGeTwo_le`, `exists_zeroClusterGeTwo_of_two_mul_lt`, `isFreeMovement_of_numZeroClustersGeTwo_eq_zero` |
| Section 4 (Lemma 4 & Theorem 1) | Amended Lemma 4 (deterministic & almost-sure), Theorem 1 ($m \le d/2 \implies$ finite expected hitting time to free movement), $4 \times 4$ non-vacuity witnesses | [`Papers/arxiv_2310_02291/SelfOrganization.lean`](Papers/arxiv_2310_02291/SelfOrganization.lean) | `zmod_cycle_surjective_of_delays`, `lemma4_deterministic`, `lemma4_almost_sure`, `reaches_freeMovement_of_two_mul_le`, `theorem1_self_organization`, `theorem1_sup_meanHittingTime_lt_top`, `theorem1_ae_self_organization`, `theorem1_hasLaw`, `intended_domain_nonvacuity` |
| Section 4 (Lemma 4 formalization notes) | Compiling counterexamples to literal Lemma 4 wording on $3 \times 3$ and $5 \times 5$ tori | [`Papers/arxiv_2310_02291/ErrataCounterexamples.lean`](Papers/arxiv_2310_02291/ErrataCounterexamples.lean) | `threeByThreeCounterState`, `lemma4_literal_lt_two_counterexample`, `not_isFreeMovement_fiveByFive`, `lemma4_all_realizations_counterexample` |
| Umbrella | Re-exports all modules of `Papers.arxiv_2310_02291` | [`Papers/arxiv_2310_02291/`](Papers/arxiv_2310_02291/) | `Papers.arxiv_2310_02291` |
