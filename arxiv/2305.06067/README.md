# Pebble guided Treasure Hunt in Plane (`arXiv:2305.06067`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of *Pebble guided Treasure Hunt in Plane* by Adri Bhattacharya,
Barun Gorain, and Partha Sarathi Mandal (`arXiv:2305.06067`). All definitions, theorems, lemmas,
asymptotic remarks, and formalization-note counterexamples are proved entirely under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

Four statement and construction discrepancies in the source preprint are documented in
[Formalization Notes](#formalization-notes) below, each paired with a compiling counterexample
theorem and its sharp repaired result (`Lemma Box-correct`, `Lemma Box-complex`, Case-1 `p_T`
separation, and `Lemma NotBox-sector` / `Theorem 3` at `k = 9` vs. `k ≥ 10`).

## Source & Attribution

- **Title**: *Pebble guided Treasure Hunt in Plane*
- **Author(s)**: Adri Bhattacharya, Barun Gorain, Partha Sarathi Mandal
- **Copyright**: Copyright © 2023 Adri Bhattacharya, Barun Gorain, Partha Sarathi Mandal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.06067 (`arXiv:2305.06067v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2305_06067` and are re-exported by
`Papers/arxiv_2305_06067/`:

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2305_06067/Defs.lean` | Euclidean plane (`EuclideanSpace ℝ (Fin 2)`), `1`-separated pebble oracles (`IsSeparated`, `ValidOracle`), ray-casting first-encounter operational semantics (`IsRayHit`, `IsFirstHit`, `nextHit`), deterministic compass algorithms (`Algorithm`, `execStep`, `execN`, `FindsTreasureAtCost`), and translation invariance. |
| `Papers/arxiv_2305_06067/OnePebble.lean` | **Theorem 1**: impossibility of finite-cost treasure hunt using at most one pebble (`impossibility_one_pebble`, `no_one_pebble_treasure_hunt`). |
| `Papers/arxiv_2305_06067/TwoPebble.lean` | **Theorem 2**: two-pebble `O(D)` oracle and algorithm (`twoPebbleOracle_valid`, `twoPebble_finds_treasure_bound`, `twoPebble_cost_le_four_point_five`, `twoPebble_cost_isBigO`). |
| `Papers/arxiv_2305_06067/MultiPebble/Defs.lean` | Regions `B` (`unitBox`) and `B'` (`upperStrip`), `2^(k-8)` sector partition, fixed-width binary encoding/decoding, `k`-pebble oracle (`multiPebbleOracle`), unpatched comparison placements (`paperSquarePebbles`, `paperTargetFoot`), and uniform `k`-independent automaton (`multiPebbleAlg`). |
| `Papers/arxiv_2305_06067/MultiPebble/Geometry.lean` | **Lemma 1 (`noconflict`)**, generalized 4-region projection separation, `multiPebbleOracle_valid`, sector trigonometric bounds, and formalization-note counterexamples (`paper_case1_k9_collision`, `paper_case1_separation_counterexample`, `sector_cost_k9_counterexample`). |
| `Papers/arxiv_2305_06067/MultiPebble/Box.lean` | Repaired **Lemma 2 (`Box-correct`)** and **Lemma 3 (`Box-complex`)** (`box_finds_treasure_bound`, `box_cost_lt_fourteen`, `box_cost_le_linear_of_lower_bound`), plus formalization-note counterexamples (`paper_box_collision_counterexample`, `paper_box_cost_not_O_D`, `box_cost_not_O_D`). |
| `Papers/arxiv_2305_06067/MultiPebble/Encoding.lean` | **Lemma 4 (`NotBoxbit-cost`)** and **Lemma 5 (`NotBox-binary`)** (`notBox_bit_iteration`, `notBox_binary_decode`). |
| `Papers/arxiv_2305_06067/MultiPebble/Main.lean` | **Lemma 6 (`NotBox-Sectorcorrect`)**, **Lemma 7 (`NotBox-sector`)**, **Theorem 3** (`multiPebble_treasure_hunt`, `multiPebble_treasure_hunt_k9`, `theorem3_k9_asymptotic_counterexample`), **Remark 1** (`remark_ratio_tendsto_one`, `remark_cube_root_tendsto_one`), and non-degenerate joint witnesses (`witness_twoPebble_nontrivial`, `witness_multiPebble_example1`). |

## Correspondence with `arXiv:2305.06067`

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2305_06067` | Status |
| :--- | :--- | :--- |
| Theorem 1 (`main.tex:151–158`) | `impossibility_one_pebble`, `no_one_pebble_treasure_hunt` | Faithful |
| Theorem 2 (`main.tex:167–245`) | `twoPebbleOracle_valid`, `twoPebble_finds_treasure_bound`, `twoPebble_cost_le_four_point_five`, `twoPebble_finds_treasure_linear`, `twoPebble_cost_isBigO` | Faithful |
| Lemma 1 `noconflict` (`main.tex:647–660`) | `lemma_noconflict` | Faithful |
| Lemma 2 `Box-correct` (`main.tex:691–706`) | `box_finds_treasure_bound`, `squarePebbles_card_and_separated`, `paper_box_collision_counterexample` | Repaired (see Note 1) |
| Lemma 3 `Box-complex` (`main.tex:719–728`) | `box_cost_lt_fourteen`, `box_cost_le_linear_of_lower_bound`, `paper_box_cost_not_O_D`, `box_cost_not_O_D` | Repaired (see Note 2) |
| Lemma 4 `NotBoxbit-cost` (`main.tex:732–758`) | `notBox_bit_iteration` | Faithful |
| Lemma 5 `NotBox-binary` (`main.tex:761–768`) | `notBox_binary_decode` | Faithful |
| Lemma 6 `NotBox-Sectorcorrect` (`main.tex:787–811`) | `notBox_sector_travel`, `multiPebbleOracle_valid`, `paper_case1_separation_counterexample` | Repaired Case-1 flag (see Note 3) |
| Lemma 7 `NotBox-sector` (`main.tex:819–826`) | `notBox_sector_cost_bound`, `notBox_sector_cost_bound_k9`, `sector_cost_k9_counterexample` | Repaired to `k ≥ 10` (see Note 4) |
| Theorem 3 (`main.tex:846–848`) | `multiPebble_treasure_hunt`, `multiPebble_treasure_hunt_k9`, `theorem3_k9_asymptotic_counterexample` | Repaired to `k ≥ 10` (see Note 4) |
| Remark 1 (`main.tex:850–852`) | `remark_ratio_tendsto_one`, `remark_cube_root_tendsto_one` | Faithful |

## Modeling Conventions

- **Relative vs. absolute compass turns**: In Section 2 (`main.tex:165`) and Algorithms 4–7
  (`main.tex:529–620`), the paper writes turn angles in mixed interior/relative notation (for
  example, turning `π - π / 4` from `π / 4` yields due West `π`, and turning `π / 2` yields due
  South `3π / 2`; in `FindBit`, moving from `p_{b_j}` to `p₂`/`p₃` uses vector `∓(2j, -1)` and
  then `∓(1, 1)` toward `P`/`p₁`). Our formalization uses the exact absolute compass headings
  consistent with the geometric derivations in `main.tex:199–238, 258, 295, 678–681`.
- **Non-positive axes in Theorem 2**: `main.tex:163` splits into `x_T > 0 ∨ y_T > 0` versus
  `x_T < 0 ∧ y_T < 0`; we include the boundary rays `x_T ≤ 0 ∧ y_T ≤ 0` in the second branch
  (continuing South through `P` when `x_T = 0 ∧ y_T < 0`). As shown in `main.tex:240`, the exact
  bound `(√2 + 3) D + (√2 + 2)` yields `≤ 4.5 D` for `D ≥ 40` and `O(D)` as `D → ∞`.
- **Binary string length**: `main.tex:327, 449, 459, 766` contain typographical references to
  `⌊log k⌋ - ⌊log j⌋` zeros and length `k`; consistent with the `k`-pebble budget and Example 1
  (`main.tex:675–681`), `encodeBits` uses exact width `|μ| = (k - 8) + 1 = k - 7`.

## Formalization Notes

### 1. Case-2 Early Pebble Collision and Pebble Count (`Lemma Box-correct`, `main.tex:339–364, 691–706`)

In Case 2 (`T ∈ B = P + [-1, 1]²`), `main.tex:341` places `p₁ = P + (1, 0)` when `x_T > x_P` (and
symmetrically `p₀ = P, p₁ = P + (-1, 0)` when `x_T < x_P`). For `T = P + (1/2, -1/2) ∈ B`, the
line of slope `1` through `T` and `p₃ = s' = P + (7/3, 4/3)` passes through `p₁ = P + (1, 0)`
strictly before reaching `T`. Under `FindBit`, stopping at `p₁` causes the agent to interpret the
step as bit `0`, return to `P`, and diverge along the positive `x`-axis searching for a nonexistent
third pebble (`paper_box_collision_counterexample`). Moreover, the left-half placement (`x_T < x_P`,
`main.tex:354, 405–406`) uses `4` pebbles (`p₀, p₁, p₂, p₃`), rather than the `3` stated in
`Lemma Box-correct` (`main.tex:692`).

**Repair:** Shifting `p₁` from `P ± (1, 0)` to `P ± (3, 0)` in `squarePebbles` (keeping `p₂ = P ± (5, 0)`
and `p₃ = P ± s'`) prevents the ray `p₃ → T` from intersecting `p₁` (since `|x_T - y_T| ≤ 2 < 3`),
preserves pairwise pebble distance `≥ 1`, uses at most `4` pebbles (`3` when `x_T ≥ x_P`), and
works with the exact same `multiPebbleAlg` (`squarePebbles_card_and_separated`,
`box_finds_treasure_bound`).

### 2. Case-2 Cost Scaling as `D → 0` (`Lemma Box-complex`, `main.tex:719–728`)

`Lemma Box-complex` (`main.tex:720`) claims cost `O(D)` when `T ∈ B`, concluding from the lower
bound `D < |Ph| + |hs'| + |s'T|` (`main.tex:726`). Because `B` contains points arbitrarily close to
`P` (`D → 0⁺`) while off-axis points `T = P + (ε, ε)` travel distance `> 5` to reach `p₂` and `p₃`,
no constant `C` satisfies `cost(T) ≤ C * dist P T` uniformly on `B \ {P}`
(`paper_box_cost_not_O_D`, `box_cost_not_O_D`).

**Repair:** Inside `B`, the exact traversal cost is `O(1)`, bounded above by
`5 + 2√5 + (8/3)√2 < 14` (`box_finds_treasure_bound`, `box_cost_lt_fourteen`). This immediately
implies `cost(T) ≤ (14 / D₀) * D` whenever `0 < D₀ ≤ dist P T`
(`box_cost_le_linear_of_lower_bound`), and already fits inside the `O(k²)` term of Theorem 3 since
`14 < 2 k²` for every `k ≥ 9`.

### 3. Case-1 Separation Between `p_T` and `p₀ = P` (`main.tex:327–336, 389–398, 645`)

In Case 1 (`T ∉ B`), `main.tex:327` and Algorithm 1 (`main.tex:389, 410`) set `μ₁ = 0` (projecting
`T` onto `L_Δ`) only when `|x_T - x_P| ≤ 1` and `y_T - y_P > 1`, projecting onto `L_{Δ+1}`
otherwise. However, for `x_T - x_P > 1` and `y_T ≤ y_P`, projecting onto `L_{Δ+1}` can land within
distance `< 1` of `p₀ = P`: at `k = 9` and `T = P + (2, 0)`, the foot `paperTargetFoot 9 P T`
coincides with `P` (`paper_case1_k9_collision`), and for every `k ≥ 9` there exists `T ∉ B` with
`x_T - x_P > 1` such that `dist P (paperTargetFoot k P T) < 1`
(`paper_case1_separation_counterexample`).

**Repair:** Extending the `μ₁ = 0` (`L_Δ`) rule in `useUpperRay` to also cover `|x_T - x_P| > 1`
with `y_T ≤ y_P` guarantees `dist P (targetFoot k P T) > 1` and full `1`-separation of all `≤ k`
pebbles across the entire plane for every `k ≥ 9` (`targetFoot_geometry`, `multiPebbleOracle_valid`),
with no change to `multiPebbleAlg`.

### 4. Sector Cost Bound `D(sin θ' + cos θ')` at `k = 9` vs. `k ≥ 10` (`Lemma NotBox-sector` & `Theorem 3`, `main.tex:819–826, 846–848`)

`Lemma NotBox-sector` and `Theorem 3` are stated for `k > 8` (i.e. `k ≥ 9`) with sector cost
`D(sin θ' + cos θ')`, where `θ' = π / 2^(k - 8)`. At `k = 9`, `θ' = π / 2` gives
`sin θ' + cos θ' = 1`, whereas `γ ↦ sin γ + cos γ` attains its maximum `√2` at `γ = π / 4`. For
`T = P + (r, r)` (`r > 1`), the orthogonal path `P → F → T` has length `√2 * D > D`
(`sector_cost_k9_counterexample`), so no constant `C` bounds the `k = 9` total cost by
`C * 9² + D(sin (π / 2) + cos (π / 2))` (`theorem3_k9_asymptotic_counterexample`).

**Repair:** For all `k ≥ 10`, `θ' = π / 2^(k - 8) ≤ π / 4`, where `γ ↦ sin γ + cos γ` is
monotonically increasing on `[0, θ']`; hence the exact bound `2 k² + D(sin θ' + cos θ')` holds for
every `k ≥ 10` and every `T ∈ ℝ²` (`notBox_sector_cost_bound`, `multiPebble_treasure_hunt`). For
`k = 9`, we also prove the sharp companion bound `2 · 9² + √2 * D`
(`notBox_sector_cost_bound_k9`, `multiPebble_treasure_hunt_k9`).
