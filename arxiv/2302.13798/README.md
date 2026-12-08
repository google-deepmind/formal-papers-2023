# An algorithm for geo-distributed and redundant storage in Garage

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mendes Oulamara and Alex Auvolat, *"An algorithm for geo-distributed and
redundant storage in Garage"* (`arXiv:2302.13798`), verified strictly under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *An algorithm for geo-distributed and redundant storage in Garage*
- **Author(s)**: Mendes Oulamara, Alex Auvolat
- **Copyright**: Copyright © 2023 Mendes Oulamara, Alex Auvolat (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.13798 (`arXiv:2302.13798v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This package formalizes all four propositions and all four algorithms of `arXiv:2302.13798` on top
of the network-flow, Dinitz blocking-flow, and minimum-cost flow libraries in
`CslibFrontier.Algorithms.Lean.MaxFlow.{Basic, Dinitz, MinCostFlow}`:

- **`Papers/arxiv_2302_13798/Defs.lean`**: Cluster specification `Cluster Node Zone Part`
  (`1 ≤ rhoZ ≤ rhoN`), partition load `nodeLoad`, realizability `Cluster.IsRealizable`, optimal
  integer partition size `Cluster.IsOptimalPartitionSize`, symmetric-difference transfer distance
  `assignmentDist`, layered flow network `G(s)` (`Cluster.flowNetwork`), restricted network
  `G_{|α'}` (`Cluster.restrictedNetwork`), residual weighted graph `G_f`
  (`Cluster.resGraphWeight`, `Cluster.cycleWeight`), and unit cycle augmentation
  `Cluster.pushCycle`.
- **`Papers/arxiv_2302_13798/FlowCharacterization.lean`**: **Proposition 1**
  (`Cluster.proposition_one`) characterizing realizable assignments via full-value maximum flows
  (`ρ_N · P`) in `G(s)`, antitonicity and dichotomy upper bound
  (`Cluster.not_isRealizable_upper_bound`), and embedding of restricted flows from `G_{|α'}` into
  `G(s)` (`Cluster.embedRestrictedFlow`).
- **`Papers/arxiv_2302_13798/TransferLoad.lean`**: Bridge between the paper's residual graph `G_f`
  and `CostNetwork.ofNetwork` with per-unit cost `Cluster.transferCost`, proving
  **Proposition 2** (`Cluster.proposition_two`, `Cluster.proposition_two_flow`) and
  **Proposition 3** (`Cluster.proposition_three`, `Cluster.proposition_three_flow`) via Klein's
  negative-cycle optimality theorem.
- **`Papers/arxiv_2302_13798/PathLength.lean`**: **Proposition 4** on simple path lengths in `G`
  and `G_f` — proves the exact `≤ 4` bound on `G` (`Cluster.forwardSimplePath_length_le_four`),
  provides compiling counterexamples to the literal `≤ 4N` claim on `G_f`
  (`counterexample_prop4_general`, `counterexample_prop4_equal_factors`,
  `proposition_four_literal_false`, `proposition_four_literal_false_of_rhoZ_eq_rhoN`), and proves
  the sharp repaired bounds `≤ 6N + 4` in general
  (`Cluster.residualSimplePath_length_le_six_mul_add_four`) and `≤ 4N + 2` when `ρ_Z = ρ_N`
  (`Cluster.residualSimplePath_length_le_four_mul_add_two_of_eq`), together with `≤ 6N` / `≤ 4N`
  bounds on negative simple cycles (`Cluster.neg_residualSimpleCycle_length_le_six_mul`).
- **`Papers/arxiv_2302_13798/Algorithms.lean`**: Executable implementations and correctness proofs
  for Dinitz from an arbitrary starting flow (`dinitzFromFlow_correct`,
  `dinitzFromFlow_zero_eq_dinitzDense`), **Compute Partition Size**
  (`Cluster.computePartitionSize_correct`), **Compute Candidate Assignment**
  (`Cluster.computeCandidateFlow_isMaxFlow`), **`O(N)`-round Bellman–Ford & Minimize Transfer
  Load** (`Cluster.findNegCycleOrPotentialBounded_spec`, `Cluster.minimizeTransferLoad_correct`),
  end-to-end **Compute Layout** (`Cluster.computeLayout_correct`), and the Figure 1 joint
  non-vacuity witness (`garage_nonvacuity_witness`).
- **`Papers/arxiv_2302_13798/`**: Public entry module re-exporting all submodules.

## Statement Correspondence

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2302_13798.*`) | Notes |
| :--- | :--- | :--- |
| `(OPT)` & distance (`L95–L114`) | `Cluster.isRealizable_iff_opt_bound`, `assignmentDist_eq_card_pairs` | Exact integer partition-size & transfer-distance model |
| Proposition 1 (`L166–L173`) | `Cluster.proposition_one` | Faithful iff characterization (`s > 0`) |
| Algorithm `Compute Partition Size` (`L179–L204`) | `Cluster.computePartitionSize`, `Cluster.computePartitionSize_correct` | Executable Dinitz binary search on `[1, 1 + C / ρ_N]` |
| Algorithm `Compute Candidate Assignment` & Remark (`L223–L233`) | `Cluster.computeCandidateFlow`, `Cluster.computeCandidateFlow_isMaxFlow`, `dinitzFromFlow_zero_eq_dinitzDense` | Executable two-phase Dinitz starting from `G_{\|\alpha'}` |
| Proposition 2 (`L256–L282`) | `Cluster.proposition_two`, `Cluster.proposition_two_flow` | Faithful (`d(f + γ, f') - d(f, f') = w(γ)`) |
| Proposition 3 (`L286–L298`) | `Cluster.proposition_three`, `Cluster.proposition_three_flow` | Faithful negative-cycle optimality criterion |
| Proposition 4 (`L325–L330`) | `Cluster.forwardSimplePath_length_le_four`, `Cluster.residualSimplePath_length_le_six_mul_add_four`, `Cluster.residualSimplePath_length_le_four_mul_add_two_of_eq`, `proposition_four_literal_false`, `proposition_four_literal_false_of_rhoZ_eq_rhoN` | Exact `≤ 4` on `G`; sharp repaired `≤ 6N + 4` (`≤ 4N + 2` for `ρ_Z = ρ_N`) on `G_f` with counterexamples (see Formalization Notes) |
| Algorithm `Minimize Transfer Load` & adapted Bellman–Ford (`L303–L335`) | `Cluster.findNegCycleOrPotentialBounded_spec`, `Cluster.minimizeTransferLoad_correct` | Executable `(6N + 4)`-round (`4N + 2` for `ρ_Z = ρ_N`) Bellman–Ford cycle canceling in `≤ d(f₀, α') ≤ 2 ρ_N P` iterations |
| Algorithm `Compute Layout` (`L124–L133`) | `Cluster.computeLayout`, `Cluster.computeLayout_correct` | End-to-end optimal `(s*, α*)` |

## Formalization Notes

- **Proposition 4 (`main.tex:325–330`, `arXiv:2302.13798`) — simple path length bound in `G_f`**:
  The source statement asserts that all simple paths in `G_f` (and `G`) have length at most `4N`,
  arguing that no edge leaves `s` in `G_f` and at most `4` arcs separate successive node vertices.
  In `G(s)` itself, every simple path indeed has length at most `4`
  (`Cluster.forwardSimplePath_length_le_four`, hence `≤ 4N` for `N ≥ 1`). In `G_f`, however, even
  when `f` is a maximal flow of value `ρ_N · P` (so `s` has no outgoing arcs in `G_f`) and all
  standing assumptions hold (`P = 2^k`, `1 ≤ ρ_Z ≤ ρ_N`, surjective zone map, positive capacities,
  optimal `s*`), the literal `≤ 4N` bound admits counterexamples for two structural reasons:
  1. When `ρ_Z < ρ_N`, a simple path can traverse both `p+` and `p-` inside the same partition
     gadget (`n_i → x_{p, z_1} → p+ → x_{p, z_2} → p- → x_{p, z_3} → n_{i+1}`), placing up to `6`
     arcs between successive node vertices and up to `5` arcs before the first and after the last
     node vertex. `counterexample_prop4_general` (`N = 3`, `Z = 3`, `P = 4 = 2^2`, `ρ_N = 2`,
     `ρ_Z = 1`, `s* = 1`) constructs an explicit simple path in `G_f` of length `22 = 6·3 + 4 > 12`,
     refuting the literal bound (`proposition_four_literal_false`).
  2. Even when `ρ_Z = ρ_N` (so `p-` has no incident arcs and at most `4` arcs separate successive
     node vertices), up to `3` arcs can still precede the first node vertex and follow the last
     node vertex. `counterexample_prop4_equal_factors` (`N = 2`, `Z = 2`, `P = 4 = 2^2`,
     `ρ_N = ρ_Z = 1`, `s* = 1`) constructs a simple path in `G_f` of length `10 = 4·2 + 2 > 8`,
     refuting the literal bound even in the equal-factor case
     (`proposition_four_literal_false_of_rhoZ_eq_rhoN`).

  The sharp repaired upper bounds are `6N + 4` in general
  (`Cluster.residualSimplePath_length_le_six_mul_add_four`) and `4N + 2` when `ρ_Z = ρ_N`
  (`Cluster.residualSimplePath_length_le_four_mul_add_two_of_eq`), while negative-weight simple
  cycles have length at most `6N` (resp. `4N` when `ρ_Z = ρ_N`;
  `Cluster.neg_residualSimpleCycle_length_le_six_mul`). Using `6N + 4` relaxation rounds (`4N + 2`
  when `ρ_Z = ρ_N`) in the adapted Bellman–Ford step (`Cluster.findNegCycleOrPotentialBounded_spec`,
  `Cluster.minimizeTransferLoad_correct`) remains `O(N)` and preserves the paper's `O(N² P)`
  cycle-detection and `O(N² P²)` overall complexity conclusions.
