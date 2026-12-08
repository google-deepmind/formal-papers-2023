# Deterministic Treasure Hunt and Rendezvous in Arbitrary Connected Graphs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Debasish Pattanayak and Andrzej Pelc, *Deterministic Treasure Hunt and
Rendezvous in Arbitrary Connected Graphs* (`arXiv:2310.01136`). All results are proved
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Deterministic Treasure Hunt and Rendezvous in Arbitrary Connected Graphs*
- **Author(s)**: Debasish Pattanayak, Andrzej Pelc
- **Copyright**: Copyright © 2023 Debasish Pattanayak, Andrzej Pelc (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.01136 (`arXiv:2310.01136v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

The paper studies deterministic mobile-agent **treasure hunt** and **synchronous rendezvous** in
arbitrary undirected connected anonymous port-labeled graphs whose vertices may have finite or
countably infinite degree (and may include self-loops and parallel edges). Every pair of nodes
`(u, v)` is assigned a character `c(u, v)` and weight `w(u, v) = val(c(u, v))`, where
`val(x, y) = y · 2^y · x^y`, together with the symmetric weight `W(u, v) = max(w(u, v), w(v, u))`.

- **Universal Treasure Hunt (Section 2):** Algorithm `UTH` enumerates finite port sequences in
  non-decreasing order of `val(τ(π))` (breaking ties lexicographically by type and then by port
  sequence) and finds the treasure from any base `b` to any target `t` in at most `2 w(b, t)`
  edge traversals. On the infinite tree `T` all of whose nodes have countably infinite degree,
  every universal treasure hunt algorithm has instances of arbitrarily large weight requiring at
  least `w(b, t) / 4` edge traversals.
- **Universal Rendezvous (Section 3):** Algorithm `URV` combines a self-synchronizing periodic
  label tape `Tape(ℓ)` of segment length `O(log ℓ)` (constructed explicitly via a
  Manchester-framed encoding `trans ℓ` of length `2 |bits(ℓ)| + 12 ≤ 16 ⌊log₂ L⌋` with a direct
  non-domination proof in `Tape.lean`, proving Theorem 3.1 unconditionally without axiomatizing
  the cited construction of Bhagat and Pelc, DISC 2022), the `UTH` path ordering, and the quadratic
  round schedule `a_i = 3 i²` to achieve rendezvous in every connected graph within
  `12288 · (W(v₁, v₂) · log₂ L)³` rounds (polynomial in `max(W(v₁, v₂), log₂ L)`). Conversely,
  no universal rendezvous algorithm can beat `Θ(max(W(v₁, v₂), log L))` rounds, witnessed on both
  the two-node graph `K₂` (for `log L`) and the infinite-degree tree `T` (for both `log L` and
  `W(v₁, v₂)`).

## Main Results

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2310_01136.*`) | Statement summary |
| :--- | :--- | :--- |
| Section 1.2–1.3 (`main.tex:192-246`) | `PortGraph`, `PortGraph.ValidPath`, `PortGraph.revPath`, `pathType`, `pairVal`, `PortGraph.character`, `PortGraph.weight`, `PortGraph.symWeight`, `terminology_example` | Undirected port-labeled multigraphs (degrees in `ℕ∞`), paths/reverses, character/weight, and the worked example (`val = 128`, `c = (4, 2)`). |
| Algorithm 1 `UTH` (`main.tex:322-358`) | `pathsOfType`, `pathsOfType_length`, `uthPath`, `uthPath_lt_iff`, `uthAlg` | Exact `Π(m, δ)` cardinality `m^δ - (m - 1)^δ`, 3-clause UTH path ordering, and Algorithm `UTH` (with `x ≥ 1`; see Formalization Notes). |
| Theorem 2.1 (`\label{thm:uth}`, `main.tex:371-374`) | `uthAlg_finds_treasure_le`, `uthAlg_universal` | `uthAlg` finds the treasure in every connected graph in at most `2 * w(b, t)` edge traversals. |
| Proposition 2.1 (`\label{lb}`, `main.tex:399-402`) | `SymInfTree`, `treasureHunt_lower_bound`, `treasureHunt_lower_bound_real` | On the infinite-degree tree `SymInfTree`, every universal treasure hunt algorithm has instances of arbitrarily large weight needing `≥ w(b, t) / 4` edge traversals. |
| Section 3 `URV` (`main.tex:418-461`) | `trans`, `trans_length_le_log`, `tape`, `tape_not_dominated`, `bitDur`, `cumDur_eq`, `urvAlg` | Explicit `O(log L)` self-synchronizing tape `Trans(ℓ)`/`Tape(ℓ)`, exact `∑_{j=1}^n 3 j² = n(n+1)(2n+1)/2`, and Algorithm `URV`. |
| Theorem 3.1 (`main.tex:463-466`) | `urvAlg_rendezvous_time`, `urvAlg_rendezvous_time_real`, `urvAlg_universal` | `urvAlg` accomplishes rendezvous in every connected graph in `≤ 12288 * (W(v₁, v₂) * log₂ L)^3 ≤ 12288 * (max(W(v₁, v₂), log₂ L))^6` rounds. |
| Proposition 3.1 (`main.tex:489-491`) | `K2`, `rendezvous_lower_bound_logL_K2`, `rendezvous_lower_bound_logL_tree`, `rendezvous_lower_bound_weight_tree`, `rendezvous_lower_bound_max` | Every universal rendezvous algorithm needs `≥ ⌈log₂ L⌉` rounds on `K₂` and `SymInfTree`, and `≥ max(W(v₁, v₂), log₂ L) / 4` rounds for arbitrarily large weights on `SymInfTree`. |
| Joint non-vacuity witnesses | `nonvacuity_treasureHunt`, `nonvacuity_rendezvous` | Concrete intended-domain inhabitation of `PortGraph.Connected`, `IsUniversalTreasureHunt`, and `IsUniversalRendezvous` on `SymInfTree` and `K₂`. |

## Formalization Notes

1. **Port lower bound `m ≥ 2` / `x ≥ 2` in Algorithm 1 (`UTH`, `main.tex:326, 338, 351, 388`, `arXiv:2310.01136`):**
   The pseudocode and surrounding text of Section 2 state `m ≥ 2` and `x ≥ 2`, while `main.tex:337`
   starts phases at `j = 2 = val(1, 1)` and the telescoping sum in `main.tex:383` starts at
   `i = 1`. With literal `x ≥ 2`, all sequences consisting solely of port `1` are omitted from the
   enumeration (`Papers.arxiv_2310_01136.uthPathLiteral_omits_portOne`), and the `O(w(b, t))`
   time bound fails: `Papers.arxiv_2310_01136.uthLiteral_not_O_weight` proves that for every
   constant `C : ℕ`, there is an instance `(b, t)` on the connected infinite-degree rooted tree
   `RootedInfTree` where the literal `x ≥ 2` variant (`uthLiteralAlg`) performs strictly more than
   `C * w(b, t)` edge traversals before reaching `t`. Relaxing the bound to `x ≥ 1` restores full
   enumeration of all nonempty finite port sequences (`uthPath_uthIndex`, `uthPath_lt_iff`) and
   yields the exact `2 * w(b, t)` upper bound (`uthAlg_finds_treasure_le`).

2. **Critical path definition in the analysis of `URV` (`main.tex:445, 481`, `arXiv:2310.01136`):**
   Section 3 defines the critical path from `v₁` to `v₂` as the lexicographically smallest
   *shortest* path (`main.tex:445`) and then asserts that its index `k*` in the `UTH` ordering
   satisfies `k* ≤ w(v₁, v₂) ≤ W(v₁, v₂)` (`main.tex:481`). Because a shortest path may use a very
   large port number while a longer path uses small port numbers, the UTH index of the shortest
   path can exceed `W(v₁, v₂)` arbitrarily: `Papers.arxiv_2310_01136.shortestPath_uthIndex_gt_symWeight`
   constructs for every `M ≥ 2` a 4-vertex connected graph `ShortcutGraph M` with `W(0, 2) ≤ 8`
   whose unique shortest path `[M + 1]` from `0` to `2` has 1-based UTH index `k* ≥ M + 1`.
   Algorithm `URV` itself does not depend on the definition of critical path; in our proof of
   Theorem 3.1, taking the critical path to be a weight-minimizing path achieving `w(v₂, v₁)` (or
   `w(v₁, v₂)`) satisfies `k* < w(v₂, v₁) ≤ W(v₁, v₂)` (`uthIndex_succ_lt_pairVal`) and establishes
   Theorem 3.1 unconditionally.

## Module Structure

- `Papers/arxiv_2310_01136/`: Root module re-exporting all submodules.
- `Papers/arxiv_2310_01136/Defs.lean`: `PortGraph`, paths/reverses, `pathType`, `pairVal`,
  `character`, `weight`, `symWeight`, `TreasureHuntAlg`, and `RendezvousAlg`.
- `Papers/arxiv_2310_01136/PathOrder.lean`: `pathsOfType`, `uthPath`, `uthIndex`, 3-clause UTH
  ordering, cumulative traversal-cost bound, and literal `x ≥ 2` enumeration.
- `Papers/arxiv_2310_01136/TreasureHunt.lean`: Algorithm `UTH`, Theorem 2.1, `SymInfTree`,
  Proposition 2.1, `RootedInfTree`, and the literal `x ≥ 2` counterexample.
- `Papers/arxiv_2310_01136/Tape.lean`: Self-synchronizing `trans`/`tape`, non-domination theorem,
  and quadratic bit-schedule sums `cumDur`.
- `Papers/arxiv_2310_01136/Rendezvous.lean`: Algorithm `URV`, Theorem 3.1, `K2`, Proposition 3.1,
  `ShortcutGraph` counterexample, and joint non-vacuity witnesses.
