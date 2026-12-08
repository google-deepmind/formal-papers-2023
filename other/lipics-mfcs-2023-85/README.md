# Exponential Lower Bounds for Threshold Circuits of Sub-Linear Depth and Energy

> This formalization is of the published version of the paper (DOI `10.4230/LIPIcs.MFCS.2023.85`) — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then, e.g. in a subsequent revision or extended publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Kei Uchizawa and Haruki Abe, *"Exponential Lower Bounds for Threshold Circuits of Sub-Linear Depth and Energy"* (LIPIcs MFCS 2023, DOI `10.4230/LIPIcs.MFCS.2023.85`). All definitions, theorems, corollaries, counterexamples, sharp repairs, and non-vacuity witnesses live in `namespace Papers.lipics_mfcs_2023_85` and are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Exponential Lower Bounds for Threshold Circuits of Sub-Linear Depth and Energy*
- **Author(s)**: Kei Uchizawa and Haruki Abe
- **Copyright**: Copyright © Kei Uchizawa and Haruki Abe (retained under CC BY 4.0).
- **Source**: `lipics-mfcs-2023-85`; DOI: https://doi.org/10.4230/LIPIcs.MFCS.2023.85; LIPIcs MFCS 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

- `Papers/lipics_mfcs_2023_85/` — root export module.
- `Papers/lipics_mfcs_2023_85/Defs.lean` — two-part threshold circuits on `Cslib.Circuits.Circuit WeightedThreshold.signature (2 * n) 1`, communication matrices via `Cslib.Communication.communicationMatrix`, `CD_n`, `EQ_n`, `DISJ_{n,k}`, selective neural sets, piecewise decompositions, silent ranges, `b`-bit discretizers, discretized circuits, `sigmoid`, and `relu`.
- `Papers/lipics_mfcs_2023_85/MatrixRank.lean` — matrix rank subadditivity and Hadamard-product submultiplicativity (Fact 1), exact rank of `DISJ_{n,k}` (Theorem 4), counterexample and exact rank `2^n - 1` of `CD_n` (Corollary 5), and exact rank `2^n` of `EQ_n`.
- `Papers/lipics_mfcs_2023_85/LowerBound.lean` — conjunction matrix rank bound (Claim 7), sharp level-wise inclusion-exclusion formula (Claim 8), general field rank-energy-depth bound and `F_2` specialization (Theorem 1 / Theorem 6), and exponential lower bounds for `CD_n` and `EQ_n` (Corollaries 9 and 10).
- `Papers/lipics_mfcs_2023_85/CircuitBuilders.lean` — topologically ordered sparse threshold-program constructor with weight and depth bounds.
- `Papers/lipics_mfcs_2023_85/LowerBoundWitnesses.lean` — concrete 3-gate counterexample to the literal `|T| ≤ e - 1` cutoff in Claim 8, and a 10-gate depth-2 energy-10 non-vacuity witness computing `CD_1`.
- `Papers/lipics_mfcs_2023_85/PiecewiseUpperBound.lean` — weight-1 selective neural set construction (Theorem 11), layered inhibition circuit builder, unconstrained-`z` counterexample to Lemma 12, and repaired Lemma 12.
- `Papers/lipics_mfcs_2023_85/UpperBound.lean` — small-`n` counterexamples and tight depth-`d` energy-`e` upper bounds for `CD_n` (Theorem 2 / Theorem 13) and `EQ_n` (Theorem 14) for all `(e - 1) * (d - 1) ≤ n`.
- `Papers/lipics_mfcs_2023_85/DiscretizedSim.lean` — constructive simulation of `b`-bit discretized `(δ ∘ φ)`-circuits with a silent range by threshold circuits via endpoint indicators, greedy binary extraction, and one-hot decoding (Section 5).
- `Papers/lipics_mfcs_2023_85/Discretized.lean` — rank-energy-depth bound for discretized circuits (Theorem 15), linear-partition sigmoid and ReLU discretizers with exact silent ranges (Section 2.1.2), Theorem 3 for discretized sigmoid circuits, ReLU corollary, and non-vacuity witness.

## Formalized Results

| Paper Item | Lean Declaration (`Papers.lipics_mfcs_2023_85.*`) | Notes |
| :--- | :--- | :--- |
| Fact 1 (i)–(ii) | `fact1_rank_add_le`, `fact1_rank_hadamard_le`, `rank_hadamardList_le` | Proved over any field `K` |
| Theorem 4 | `theorem4_rank_kDisjointnessMatrix`, `theorem4_rank_kDisjointnessMatrix_zmod2`, `theorem4_rank_disjointnessMatrix_zmod2` | Exact rank `∑_{i=0}^k C(n, i)` over any field |
| Corollary 5 | `cor5_rank_coincidenceDetectionMatrix_zmod2`, `cor5_literal_counterexample` | Repaired exact rank `2^n - 1` (see Formalization Notes) |
| Claim 7 | `claim7_rank_conjunctionMatrix_le` | Rank bound `≤ 2 * n * w + 1` over any field |
| Claim 8 | `claim8_profileIndicator_eq_hadamardList`, `claim8_literal_counterexample` | Repaired cutoff `\|T\| ≤ e` (see Formalization Notes) |
| Theorem 1 / Theorem 6 | `theorem1_rank_log_bound`, `theorem6_rank_log_bound_field`, `two_mul_rank_circuitCommMatrix_le` | Proved verbatim (`2 * rk(M_C) ≤ (s * n * w)^(e * d)`) |
| Corollary 9 | `cor9_cd_lower_bound`, `cor9_cd_size_lower_bound` | Proved verbatim (`n ≤ e * d * (log₂ s + log₂ w + log₂ n)`) |
| Corollary 10 | `cor10_eq_lower_bound`, `cor10_eq_size_lower_bound` | Proved verbatim (`n ≤ e * d * (log₂ s + log₂ w + log₂ n)`) |
| Theorem 11 | `theorem11_selectiveNeuralSet` | Weight-1 selective neural set of `2^n` distinct gates |
| Lemma 12 | `lemma12_piecewise_circuit`, `lemma12_piecewise_circuit_of_dvd`, `lemma12_unconstrained_z_counterexample` | Repaired for `1 ≤ z ≤ (e - 1) * (d - 1)` (see Formalization Notes) |
| Theorem 2 / Theorem 13 | `theorem2_cd_upper_bound`, `theorem13_cd_upper_bound`, `theorem13_small_n_counterexample` | Repaired for `(e - 1) * (d - 1) ≤ n` (see Formalization Notes) |
| Theorem 14 | `theorem14_eq_upper_bound`, `theorem14_small_n_counterexample` | Repaired for `(e - 1) * (d - 1) ≤ n` (see Formalization Notes) |
| Section 5 simulation | `exists_thresholdCircuit_simulating_discretized` | Self-contained binary-extraction + one-hot simulation |
| Theorem 15 | `theorem15_discretized_rank_bound` | Explicit constant `K = 300` over `F_2` |
| Section 2.1.2 silent ranges | `hasSilentRange_linearPartitionDiscretizer_sigmoid`, `hasSilentRange_reluDiscretizer_relu` | Exact intervals `(-∞, ln(1/(2^b - 1))]` and `(-∞, 0]` |
| Theorem 3 | `theorem3_discretized_sigmoid_rank_bound`, `cor_discretized_relu_rank_bound` | Discretized sigmoid (and ReLU) rank-energy-depth bounds |
| Non-vacuity witnesses | `lowerBound_nonvacuity_witness`, `discretized_sigmoid_nonvacuity_witness` | Concrete non-degenerate circuits for Theorems 1, 3, 6, 9, 15 |

## Formalization Notes

During formalization of Uchizawa and Abe (LIPIcs MFCS 2023, `doi:10.4230/LIPIcs.MFCS.2023.85`), five minor boundary conditions in stated intermediate and upper-bound claims required small adjustments; each literal boundary case is witnessed by a compiling counterexample under standard Lean axioms together with its sharp repair and full downstream consequences:

1. **Corollary 5 (Section 2.2) — rank of `M_{CD_n}` is `2^n - 1` rather than `2^n`**:
   Because row `0` (where `a = 0`) of `M_{CD_n}` is identically zero, `rk(M_{CD_n})` cannot equal `2^n` (for any `n`, including `n = 1` where `M_{CD_1}` has rank `1 ≠ 2`).
   - Counterexamples: `cor5_literal_counterexample` and `cor5_literal_counterexample_one` in `MatrixRank.lean`.
   - Sharp repair: `cor5_rank_coincidenceDetectionMatrix` and `cor5_rank_coincidenceDetectionMatrix_zmod2` establish the exact rank `2^n - 1` over every field.
   - Downstream impact: none — `two_mul_rank_circuitCommMatrix_le` gives `2 * rk(M_C) ≤ (s * n * w)^(e * d)`, and `2 * (2^n - 1) ≥ 2^n` for `1 ≤ n`, so Corollary 9 (`cor9_cd_lower_bound`, `cor9_cd_size_lower_bound`) holds verbatim.

2. **Claim 8 (Section 3) — inclusion-exclusion cutoff `|T| ≤ e` instead of `|T| ≤ e - 1`**:
   For an arbitrary input pair `(a, b)` where the output classifier `g^{clf}(a, b) = 0`, all `e` active gates of the circuit can lie in the same internal level `l`, so an inclusion-exclusion truncated at `|T| ≤ e - 1` omits the size-`e` subset and fails to match the indicator of `G_l(a, b) = G`.
   - Counterexample: `claim8_literal_counterexample` in `LowerBoundWitnesses.lean` constructs a concrete 3-gate, depth-2, energy-2, weight-1 circuit where the `|T| ≤ e - 1` formula evaluates to `0` instead of `1` at `(1, 1)` for `G = ∅`.
   - Sharp repair: `claim8_profileIndicator_eq_hadamardList` in `LowerBound.lean` uses the sharp cutoff `|T| ≤ e` (which holds unconditionally for every input `(a, b)` since at most `e` gates fire overall, and recovers `|T| ≤ e - 1` whenever `g^{clf}(a, b) = 1`).
   - Downstream impact: none — Theorems 1 and 6 (`theorem1_rank_log_bound`, `theorem6_rank_log_bound_field`) and Corollaries 9–10 hold verbatim under the paper's exact bounds `2 ≤ s, d`, `10 ≤ e`, `1 ≤ w`.

3. **Lemma 12 (Section 4.2) — upper bound `1 ≤ z ≤ (e - 1) * (d - 1)` and ceiling `⌈n / z⌉`**:
   The stated lemma takes `z` as an arbitrary number of piecewise blocks without stating `z ≤ (e - 1) * (d - 1)` or rounding `n / z` up when `z ∤ n`. When `z > (e - 1) * (d - 1)`, the available `d - 1` internal layers with at most `e - 1` blocks per layer cannot accommodate `z` blocks; for example, `CD_{1000}` with `e = 10`, `d = 2`, `z = 1000` has a trivial weight-1 1-gate selective set per coordinate (total size `1001`), yet Corollary 9 rules out any depth-2, energy-10, weight-2 circuit of size `≤ 1001`.
   - Counterexample: `lemma12_unconstrained_z_counterexample` in `PiecewiseUpperBound.lean`.
   - Sharp repair: `lemma12_piecewise_circuit` proves the layered inhibition construction for all `2 ≤ e`, `2 ≤ d`, `1 ≤ z ≤ (e - 1) * (d - 1)` with weight bound `2 * ⌈n / z⌉ * w'` (and `lemma12_piecewise_circuit_of_dvd` matches `(2 * n / z) * w'` when `z ∣ n`).

4. **Theorem 2 / Theorem 13 (Sections 1 and 4.2) — parameter condition `(e - 1) * (d - 1) ≤ n`**:
   When `1 ≤ n < (e - 1) * (d - 1)`, the stated weight bound `w ≤ (n / ((e - 1) * (d - 1))) ^ 2 < 1` forces integer weight `w = 0`, under which every threshold circuit computes a constant function and cannot compute `CD_n`.
   - Counterexample: `theorem13_small_n_counterexample` in `UpperBound.lean`.
   - Sharp repair: `theorem13_cd_upper_bound` and `theorem2_cd_upper_bound` prove the stated size, exact depth `d`, energy `≤ e`, and weight bounds for ALL integers `2 ≤ e`, `2 ≤ d`, and `(e - 1) * (d - 1) ≤ n` (without requiring `(e - 1) * (d - 1) ∣ n`, using a balanced block partition together with a weight-1 `2^m - 1` neural set when `⌊n / z⌋ = 1` and a weight-2 `2^(m - 1)` neural set when `⌊n / z⌋ ≥ 2`).

5. **Theorem 14 (Section 4.2) — parameter condition `(e - 1) * (d - 1) ≤ n`**:
   By the same arithmetic boundary, when `1 ≤ n < (e - 1) * (d - 1)`, the stated weight bound `w ≤ n / ((e - 1) * (d - 1)) < 1` forces integer weight `w = 0`, so no threshold circuit can compute `EQ_n`.
   - Counterexample: `theorem14_small_n_counterexample` in `UpperBound.lean`.
   - Sharp repair: `theorem14_eq_upper_bound` proves the stated size, exact depth `d`, energy `≤ e`, and weight bounds for ALL integers `2 ≤ e`, `2 ≤ d`, and `(e - 1) * (d - 1) ≤ n`.
