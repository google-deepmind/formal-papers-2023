# An Imitation Model Based on the Majority (`arXiv:2307.01632v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hsin-Lun Li, *An imitation model based on the majority* (`arXiv:2307.01632v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record two statement discrepancies in Hsin-Lun Li, *An imitation model based on the majority* (`main.tex`, `arXiv:2307.01632v1`) identified during Lean 4 formalization, together with their exact repairs and compiling counterexamples.

### 1. Diagonal Offset in the Disagreement Potential (Equation (1) and Lemma 6)

- **Compiled location**: `main.tex`, Section 3, Lemma 6 (condition 3, line 141) and equation (1) (lines 147–151).
- **Note**: The potential function is defined in Lemma 3 (line 101) as
  $$Z_t = \sum_{i,j \in [n]} \bigl(\mathbb{1}\{x_i(t) \neq x_j(t)\} \vee \mathbb{1}\{(i,j) \notin E\}\bigr).$$
  In equation (1), the sum is rewritten as
  $$Z_t = \sum_{i=1}^n \sum_{j \in N_i} \mathbb{1}\{x_i(t) \neq x_j(t)\} + n(n-1) - 2|E|,$$
  and condition 3 of Lemma 6 states $Z_T = n(n-1) - 2|E|$ as equivalent to consensus. Because the social graph $G$ is loopless, each of the $n$ diagonal pairs $(i, i)$ satisfies $(i, i) \notin E$ and therefore contributes $1$ to $Z_t$. Summing over $j \in [n] \setminus (N_i \cup \{i\})$ gives $n - \deg_G(i) - 1$, whereas summing over all $j \notin N_i$ (including $j = i$) gives $n - \deg_G(i)$. Consequently, the exact constant offset is $n^2 - 2|E|$ rather than $n(n-1) - 2|E|$.
- **Counterexample**: `Papers.arxiv_2307_01632.disagreementPotential_complete_two_const_ne` in `Papers/arxiv_2307_01632/ConsensusProb.lean` constructs the connected complete graph $K_2$ on `Fin 2` ($n = 2$, $|E| = 1$) with the constant consensus configuration $x_0 = x_1 = +1$, where $Z(K_2, x) = 2 = 2^2 - 2 \cdot 1$, whereas $n(n-1) - 2|E| = 2(2-1) - 2 \cdot 1 = 0$.
- **Formalization**: `Papers.arxiv_2307_01632.disagreementPotential_eq_sum_add` (`Defs.lean`) establishes the exact identity $Z(G, x) = \sum_{i} |\{j \in N_i : x_i \neq x_j\}| + |V|^2 - 2|E|$, and `Papers.arxiv_2307_01632.isConsensus_iff_disagreementPotential_eq` (`Dynamics.lean`) proves that on a finite connected graph, consensus holds if and only if $Z(G, x) = |V|^2 - 2|E|$.

### 2. Unconditioned Initial-Time Converse on Cycles and Paths (Lemma 8)

- **Compiled location**: `main.tex`, Section 3, Lemma 8 (lines 170–179).
- **Note**: Lemma 8 states that for a cycle or path graph $G$ with $n \ge 4$, a consensus can be achieved if and only if no four consecutive vertices correspond to opinions $1, 1, -1, -1$ at the initial time $t = 0$. The forward implication holds: if four consecutive vertices of degree at most $2$ hold $(1, 1, -1, -1)$ at $t = 0$, they remain frozen forever and consensus is impossible. However, the converse fails as stated at $t = 0$: an initial configuration avoiding $(1, 1, -1, -1)$ can reach a frozen $(1, 1, -1, -1)$ block in a single imitation step, and can even do so deterministically under every selection sequence.
- **Counterexamples**:
  - `Papers.arxiv_2307_01632.pathGraph6_initial_avoiding_counterexample` (`SpecialGraphs.lean`) exhibits the initial configuration $x_0 = (1, 1, -1, 1, -1, -1)$ on the path graph $P_6$ ($n = 6 \ge 4$), which contains no four consecutive $(1, 1, -1, -1)$ block at $t = 0$, yet either stays fixed or transitions into a configuration containing $(1, 1, -1, -1)$ at step $1$, never reaching consensus under any selection sequence.
  - `Papers.arxiv_2307_01632.cycleGraph8_initial_avoiding_counterexample` (`SpecialGraphs.lean`) exhibits the initial configuration $y_0 = (1, 1, -1, 1, -1, -1, 1, -1)$ on the cycle graph $C_8$ ($n = 8 \ge 4$), which contains no four consecutive $(1, 1, -1, -1)$ block at $t = 0$, yet never reaches consensus under any selection sequence.
- **Formalization**:
  - `Papers.arxiv_2307_01632.cycleGraph_not_isConsensus_of_fourConsecutiveAlternating` and `Papers.arxiv_2307_01632.pathGraph_not_isConsensus_of_fourConsecutiveAlternating` (`SpecialGraphs.lean`) formalize the valid implication from an initial $(1, 1, -1, -1)$ block to permanent non-consensus.
  - `Papers.arxiv_2307_01632.cycleGraph_isConsensus_iff_not_fourConsecutiveAlternating_of_locallyStable` and `Papers.arxiv_2307_01632.pathGraph_isConsensus_iff_not_fourConsecutiveAlternating_of_locallyStable` (`SpecialGraphs.lean`) establish the exact biconditional for locally majority-stable configurations (which hold almost surely at the stabilization time $T$ by `ae_stabilization_isLocallyMajorityStable`).

## Source & Attribution

- **Title**: *An imitation model based on the majority*
- **Author(s)**: Hsin-Lun Li
- **Copyright**: Copyright © 2023 Hsin-Lun Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.01632v1 (`arXiv:2307.01632v1`, submitted 2023-07-04); arXiv `math.PR`, `math.DS` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Formalization License**: Apache License 2.0 (`Apache-2.0`)
- **Formalization Authors**: Google DeepMind
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all definitions, lemmas, theorems, and corollaries of `main.tex` (`arXiv:2307.01632v1`) on finite simple graphs `SimpleGraph V`:

1. **Model & Canonical Probability Space (`Papers.arxiv_2307_01632.Defs`)**:
   - Binary spin representation `spinVal : Bool → ℤ` (`true ↦ 1`, `false ↦ -1`), single-step majority-based imitation update `majorityUpdate`, discrete-time trajectories `imitationTrajectory`, disagreement potential `disagreementPotential` ($Z_t$), earliest stabilization time `stabilizationTime` ($T$), consensus predicate `IsConsensus`, and consensus event `consensusEvent` ($\mathscr{C}$).
   - Canonical product probability measure `canonicalMeasure` realizing i.i.d. $\mathrm{Bernoulli}(p)$ initial opinions (`canonicalInitOpinions_iIndepFun`, `canonicalInitOpinions_prob_true`) and independent uniform oriented-edge selections (`canonicalSelection_iIndepFun`, `canonicalSelection_pos_prob`, `canonicalSelection_ae_mem_neighbor`).

2. **Potential Monotonicity, Stabilization & Consensus Equivalences (`Papers.arxiv_2307_01632.Dynamics`)**:
   - Exact one-step potential drop `disagreementPotential_step_sub` and nonincreasing monotonicity `disagreementPotential_antitone` (Lemma 3).
   - Deterministic and almost-sure finite-time stabilization `eventually_imitationTrajectory_eq` and `ae_eventually_imitationTrajectory_eq` (Lemma 4), together with the expected potential bound `integral_disagreementPotential_stabilization_le` ($\mathbb{E}[Z_T] \le \mathbb{E}[Z_0]$).
   - Almost-sure local majority stability `ae_stabilization_isLocallyMajorityStable` at the stabilization time $T$ via the second Borel–Cantelli lemma (Lemma 5).
   - Equivalence of global consensus, edge agreement, and minimal potential $|V|^2 - 2|E|$ on finite connected graphs (`isConsensus_iff_adj_eq`, `isConsensus_iff_disagreementPotential_eq`, Lemma 6).

3. **Complete Graphs, Bounded-Degree Paths, Cycles & Paths (`Papers.arxiv_2307_01632.SpecialGraphs`)**:
   - Complete-graph consensus under local majority stability (`complete_isConsensus_of_locallyStable`, Lemma 7).
   - Invariance of four consecutive vertices of degree at most $2$ carrying opinions $(1, 1, -1, -1)$ (`fourConsecutiveAlternating_deg_le_two_invariant`, `not_isConsensus_of_fourConsecutiveAlternating_deg_le_two`, Lemma 9).
   - Locally majority-stable consensus characterizations on cycle and path graphs of length $n \ge 4$ (`cycleGraph_isConsensus_iff_not_fourConsecutiveAlternating_of_locallyStable`, `pathGraph_isConsensus_iff_not_fourConsecutiveAlternating_of_locallyStable`, Lemma 8), together with explicit counterexamples (`pathGraph6_initial_avoiding_counterexample`, `cycleGraph8_initial_avoiding_counterexample`) showing that avoiding $(1, 1, -1, -1)$ at $t = 0$ does not suffice without local stability (see `## Formalization Notes`).

4. **Consensus Probability Bounds & Corollaries (`Papers.arxiv_2307_01632.ConsensusProb`)**:
   - Almost-sure consensus and unit consensus probability $P(\mathscr{C}) = 1$ on complete graphs (`ae_complete_isConsensus`, `consensusEvent_prob_complete`, Theorem 1, first part).
   - General lower bound $P(\mathscr{C}) \ge 1 - 2p(1 - p)|E|$ on all finite connected social graphs (`consensusEvent_prob_ge`, Theorem 1, second part).
   - Tree edge-count characterization `isTree_iff_card_edgeFinset_eq` ($|E| + 1 = |V|$ for connected graphs) and lower bounds $P(\mathscr{C}) \ge \frac{1}{2|E|}$ for $p \le \frac{1}{2|E|}$ (`consensusEvent_prob_ge_inv_two_mul_edges`) and $P(\mathscr{C}) \ge \frac{1}{2(n - 1)}$ for trees with $n \ge 2$ and $p \le \frac{1}{2(n - 1)}$ (`consensusEvent_prob_ge_inv_two_mul_verts_sub_one_of_isTree`, Corollary 2).

## Module Map

| File | Summary |
|:--- |:--- |
| `Papers/arxiv_2307_01632/` | Root umbrella importing all modules in `Papers.arxiv_2307_01632` |
| `Papers/arxiv_2307_01632/Defs.lean` | Spin values, update rule, trajectories, potential $Z_t$, stabilization time $T$, and canonical product measure |
| `Papers/arxiv_2307_01632/Dynamics.lean` | Potential drop identity, finite-time stabilization, Borel–Cantelli local stability, and consensus equivalences |
| `Papers/arxiv_2307_01632/SpecialGraphs.lean` | Complete graphs, bounded-degree $(1, 1, -1, -1)$ invariant, cycle/path theorems, and $t = 0$ counterexamples |
| `Papers/arxiv_2307_01632/ConsensusProb.lean` | Theorem 1 (`P(𝒞) = 1` on complete graphs, `P(𝒞) ≥ 1 - 2p(1-p)|E|`), Corollary 2, and $K_2$ potential counterexample |

## Source Correspondence

| Compiled TeX Location | Lean Declaration(s) |
|:--- |:--- |
| Section 1, imitation mechanism display | `majorityUpdate`, `majorityUpdate_self_ne_iff` |
| Section 2, consensus event $\mathscr{C}$ | `IsConsensus`, `consensusEvent`, `isConsensus_iff_sup_spin_diff_eq_zero` |
| Section 2, Theorem 1 | `consensusEvent_prob_complete`, `consensusEvent_prob_ge` |
| Section 2, tree characterization & Corollary 2 | `isTree_iff_card_edgeFinset_eq`, `consensusEvent_prob_ge_inv_two_mul_edges`, `consensusEvent_prob_ge_inv_two_mul_verts_sub_one_of_isTree` |
| Section 3, Lemma 3 | `disagreementPotential_step_sub`, `disagreementPotential_antitone` |
| Section 3, Lemma 4 | `eventually_imitationTrajectory_eq`, `ae_eventually_imitationTrajectory_eq` |
| Section 3, stabilization time $T$ | `stabilizationTime`, `stabilizationTime_spec` |
| Section 3, Lemma 5 | `IsLocallyMajorityStable`, `ae_stabilization_isLocallyMajorityStable` |
| Section 3, Lemma 6 & equation (1) | `disagreementPotential_eq_sum_add`, `isConsensus_iff_adj_eq`, `isConsensus_iff_disagreementPotential_eq` |
| Section 3, Lemma 7 | `complete_isConsensus_of_locallyStable`, `ae_complete_isConsensus` |
| Section 3, Lemma 8 | `cycleGraph_not_isConsensus_of_fourConsecutiveAlternating`, `pathGraph_not_isConsensus_of_fourConsecutiveAlternating`, `cycleGraph_isConsensus_iff_not_fourConsecutiveAlternating_of_locallyStable`, `pathGraph_isConsensus_iff_not_fourConsecutiveAlternating_of_locallyStable` |
| Section 3, Lemma 9 | `fourConsecutiveAlternating_deg_le_two_invariant`, `not_isConsensus_of_fourConsecutiveAlternating_deg_le_two` |
| Section 3, Proof of Theorem 1 | `integral_disagreementPotential_stabilization_le`, `integral_disagreementPotential_init`, `consensusEvent_prob_ge` |
