# Dynamic Compact Data Structure for Temporal Reachability with Unsorted Contact Insertions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Luiz Fernando Afra Brito, Marcelo Keese Albertini, Bruno Augusto Nassif Travençolo, and Gonzalo Navarro, *"Dynamic Compact Data Structure for Temporal Reachability with Unsorted Contact Insertions"* (`arXiv:2308.11734v1`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with explicit worst-case and potential-based amortized time accounting via `Cslib.Algorithms.Lean.TimeM`.

## Source & Attribution

- **Title**: *Dynamic Compact Data Structure for Temporal Reachability with Unsorted Contact Insertions*
- **Author(s)**: Luiz Fernando Afra Brito, Marcelo Keese Albertini, Bruno Augusto Nassif Travençolo, Gonzalo Navarro
- **Copyright**: Copyright © 2023 Luiz Fernando Afra Brito, Marcelo Keese Albertini, Bruno Augusto Nassif Travençolo, Gonzalo Navarro (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.11734v1 (`arXiv:2308.11734v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

All declarations live in `namespace Papers.arxiv_2308_11734` under [`Papers/arxiv_2308_11734/`](Papers/arxiv_2308_11734/).

| Module | Summary |
| :--- | :--- |
| [`BitVectorSpec.lean`](Papers/arxiv_2308_11734/BitVectorSpec.lean) | 1-indexed bit-vector semantics (`bvAccess`, `bvRank1`, `bvSelect1`, `bvUpdate`, `bvEnsureCapacity`, `bvUnsetOneRange`, `bvUnsetLoop`) and Galois / rank-shift laws. |
| [`IntervalSpec.lean`](Papers/arxiv_2308_11734/IntervalSpec.lean) | Non-nested time intervals (`TimeInterval`, `IsNonNested`, `insertNonNested`), `≤ τ` cardinality bound, and exact two-bitvector encoding `(D, A)`. |
| [`SparseBV.lean`](Papers/arxiv_2308_11734/SparseBV.lean) | Concrete sparse Prezza B+-tree bit-vector (`SparseBVTree`), height bound `≤ ⌊log₂ τ⌋ + 1`, and balanced `mergeOrSplitM`. |
| [`SparseBVQuery.lean`](Papers/arxiv_2308_11734/SparseBVQuery.lean) | Timed `accessM`, `rank1M`, `select1M`, and `ensureCapacityM` on `SparseBVTree` with exactness and `O(height)` bounds. |
| [`SparseBVUpdate.lean`](Papers/arxiv_2308_11734/SparseBVUpdate.lean) | Timed `update1M` (splitting) and `update0M` (sibling share/merge and root collapse) preserving `RootValid` in `O(height)` time. |
| [`Join.lean`](Papers/arxiv_2308_11734/Join.lean) | **Algorithm 4** (`joinM`, `mergeOrGrowM`), structural validity, and **Lemma 2** (`O(\|h₁ - h₂\| + 1)` time bound). |
| [`SplitUnset.lean`](Papers/arxiv_2308_11734/SplitUnset.lean) | **Algorithm 5** (`splitAtJthOneM`), **Lemma 3** (`O(log τ)` via exact height telescoping), repaired `unsetOneRangeM` with **Lemma 4** (`O(log τ)`), and the counterexample to the literal `j₂ - j₁` second-split index. |
| [`DenseBV.lean`](Papers/arxiv_2308_11734/DenseBV.lean) | Concrete dense Prezza B+-tree bit-vector (`DenseBVTree`), potential-based amortized `ensureCapacityM`, and the **Figure 2** concrete witness. |
| [`CompactIntervals.lean`](Papers/arxiv_2308_11734/CompactIntervals.lean) | **Algorithms 1–3**, **Theorem 1** (sparse worst-case and dense amortized `O((d + 1) log τ)`), fast sparse `insertFastM` with **Theorem 5** (`O(log τ)` independent of `d`), and the **Figures 3–4** witnesses. |
| [`TemporalReachability.lean`](Papers/arxiv_2308_11734/TemporalReachability.lean) | Section 2.1 temporal graphs, journeys, unsorted contact decomposition, and `CompactTTC` operations `canReachM`, `isConnectedM`, and unsorted `addContactM`. |
| [`JourneyReconstruction.lean`](Papers/arxiv_2308_11734/JourneyReconstruction.lean) | `CompactTTCWithSucc` with first-hop successor pointers, `reconstructJourneyM` (`O(k log τ)`), and the **Figure 1** concrete witness. |

## Formalized Results

All theorems below are in `namespace Papers.arxiv_2308_11734` and proved under standard Lean axioms with zero `sorry`. Theorem and lemma numbers follow the shared counter in `main.tex` (Theorem 1, Lemma 2, Lemma 3, Lemma 4, Theorem 5).

| Source Item (`main.tex`) | Lean Declaration(s) |
| :--- | :--- |
| Section 2.1: Temporal graph, journeys, reachability, `≤ τ` non-nested bound (`main.tex:260-318`) | `Contact`, `TemporalGraph`, `IsJourney`, `ReachableWithin`, `IsTemporallyConnected`, `IsNonNested.card_le_of_dep_bounds`, `reachableWithin_addContact_iff` |
| Section 2.1: `can_reach(u, v, t₁, t₂)` in `O(log τ)` (`main.tex:325, 340-341`) | `CompactTTC.canReachM`, `CompactTTC.canReachM_spec` |
| Section 2.1: `is_connected(t₁, t₂)` in `O(n² log τ)` (`main.tex:326, 342`) | `CompactTTC.isConnectedM`, `CompactTTC.isConnectedM_spec` |
| Section 2.1: Unsorted `add_contact(u, v, t)` in `O(n² log τ)` (`main.tex:324, 334-338`) | `CompactTTC.addContactM`, `CompactTTC.addContactM_spec`, `CompactTTCWithSucc.addContactM`, `CompactTTCWithSucc.addContactM_spec` |
| Section 2.1: `reconstruct_journey(u, v, t₁, t₂)` in `O(k log τ)` (`main.tex:327, 343-344`) | `CompactTTCWithSucc.reconstructJourneyM`, `CompactTTCWithSucc.reconstructJourneyM_spec` |
| Section 2.2: Dynamic Prezza B+-tree bit-vectors (dense & sparse, `main.tex:348-446`) | `DenseBVTree`, `DenseBVTree.ensureCapacityM_amortized`, `SparseBVTree`, `SparseBVTree.RootValid.height_le_log`, `SparseBVTree.{accessM_ret, accessM_time_le, rank1M_ret, rank1M_time_le, select1M_ret, select1M_time_le, ensureCapacityM_spec, ensureCapacityM_time_le, update1M_spec, update1M_time_le, update0M_spec, update0M_time_le}` |
| **Algorithm 1** (`main.tex:501-513`): `find_prev((D, A), t)` in `O(log τ)` | `CompactIntervalSet.findPrevM`, `CompactIntervalSet.findPrevM_spec`, `DenseCompactIntervalSet.findPrevM` |
| **Algorithm 2** (`main.tex:515-527`): `find_next((D, A), t)` in `O(log τ)` | `CompactIntervalSet.findNextM`, `CompactIntervalSet.findNextM_spec`, `CompactIntervalSet.exists_subInterval_iff_findNextM`, `DenseCompactIntervalSet.findNextM` |
| **Algorithm 3** (`main.tex:568-588`) & **Theorem 1** (`main.tex:590-598`): `insert((D, A), t₁, t₂)` in `O((d + 1) log τ)` | `CompactIntervalSet.insertNaiveM`, `CompactIntervalSet.insertNaiveM_spec`, `CompactIntervalSet.insertNaiveM_time_O_d_log`, `DenseCompactIntervalSet.insertM`, `DenseCompactIntervalSet.insertM_amortized_spec` |
| **Algorithm 4** (`main.tex:632-667`) & **Lemma 2** (`main.tex:669-677`): `join(N₁, N₂)` in `O(\|height(N₁) - height(N₂)\| + 1)` | `SparseBVTree.joinM`, `SparseBVTree.joinM_rootValid`, `SparseBVTree.joinM_time_le` |
| **Algorithm 5** (`main.tex:683-708`) & **Lemma 3** (`main.tex:710-716`): `split_at_jth_one(N, j)` in `O(log τ)` | `SparseBVTree.splitAtJthOneM`, `SparseBVTree.splitAtJthOneM_spec`, `SparseBVTree.splitAtJthOneM_time_le` |
| **Lemma 4** (`main.tex:606-629, 720-729`): `unset_one_range(B, j₁, j₂)` in `O(log τ)` (repaired) | `SparseBVTree.unsetOneRangeM`, `SparseBVTree.unsetOneRangeM_spec`, `SparseBVTree.unsetOneRangeM_time_le`, `SparseBVTree.unsetOneRange_literal_counterexample` |
| **Theorem 5** (`main.tex:731-738`): fast sparse `insert((D, A), t⁻, t⁺)` in `O(log τ)` independent of `d` | `CompactIntervalSet.insertFastM`, `CompactIntervalSet.insertFastM_spec`, `CompactIntervalSet.insertFastM_eq_insertNaiveM_intervals` |
| Concrete witnesses matching **Figures 1–4** (`main.tex:274-310, 362-399, 482-489, 538-548`) | `figure1_witness`, `DenseBVTree.figure2_witness`, `figure3_witness`, `figure4_witness` |

## Formalization Notes

1. **Second-split index in `unset_one_range(B, j₁, j₂)` (`main.tex:617, 726`, `arXiv:2308.11734v1`)**:
   - In Section 3.3 (`main.tex:616-617`), after splitting `B` at the `j₁`-th `1`-bit into `(N_left, N_tmp)` so that `N_tmp` starts at `select₁(B, j₁)`, the prose calls `split_at_jth_one(N_tmp, j₂ - j₁)` (and similarly writes `select₁(B, j₂ - 1) - select₁(B, j₁)` and `j₂ - j₁` `1`-bits in the proof of **Lemma 4** at `main.tex:726`).
   - Because `N_tmp` retains the `j₁`-th `1`-bit as its **first** `1`-bit (`1`-indexed rank `1` in `N_tmp`), splitting `N_tmp` at local rank `j₂ - j₁` yields only `(j₂ - j₁) - 1` `1`-bits in `N_ones` (so for `j₁ = 1, j₂ = 2`, `N_ones` is empty and no `1`-bits are cleared at all), disagreeing with both inclusive `[select₁(B, j₁), select₁(B, j₂)]` (`main.tex:468, 609`) and half-open `[select₁(B, j₁), select₁(B, j₂) - 1]` (`main.tex:617`). Moreover, clearing up to and including the last `1`-bit (`j₂ = ones(B)`) cannot split before a `(j₂ + 1)`-th `1`-bit.
   - `Papers.arxiv_2308_11734.SparseBVTree.unsetOneRange_literal_counterexample` gives a concrete `0`-sorry counterexample under standard Lean axioms on the valid sparse tree `B = [0, 1, 0, 1, 0, 1]` (`m = 4, l = 4`, `j₁ = 1, j₂ = 2`), proving that `unsetOneRangeLiteralM` leaves `B` unchanged and keeps `select₁(B, 1)` set to `1`.
   - `Papers.arxiv_2308_11734.SparseBVTree.unsetOneRangeM` implements the sharp repair for `1 ≤ j₁ ≤ j₂ ≤ ones(B)`: when `j₂ < ones(B)` it passes local rank `j₂ - j₁ + 2` to the second `splitAtJthOneM`, and when `j₂ = ones(B)` it replaces `N_tmp` directly with a zero leaf of length `N_tmp.bitLen`. Both **Lemma 4** (`unsetOneRangeM_spec`, `unsetOneRangeM_time_le`) and **Theorem 5** (`CompactIntervalSet.insertFastM_spec`) are proved unconditionally for this repaired implementation.

2. **Figure 1 caption vs. TikZ diagram (`main.tex:288, 308`, `arXiv:2308.11734v1`)**:
   - The TikZ graph of Figure 1 (`main.tex:288, 303-304`) labels edge `(b, d)` with timestamp `3`, yielding intervals `[3, 4]` on `(b, d)` and `[2, 4]` (dominating `[1, 4]`) on `(a, d)`; the caption text at `main.tex:308` prints `(b, d, 4)` in `𝒥₁, 𝒥₂` while still citing `[1, 4]` and `[2, 4]`. `fig1Graph` and `figure1_witness` follow the TikZ diagram `(b, d, 3)`, which is internally consistent with all six TTC edge labels shown on the right of Figure 1.
