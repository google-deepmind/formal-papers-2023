# Quantum Circuits for Fixed Substring Matching Problems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Domenico Cantone, Simone Faro, Arianna Pavone, and Caterina Viola,
*Quantum Circuits for Fixed Substring Matching Problems* (`arXiv:2308.11758v1`, 2023).

Every compiled definition, combinatorial lemma, observation, worked example, elementary quantum
operator, full binary and general-alphabet quantum circuit, exact measurement probability theorem,
and asymptotic depth and qubit-count bound in `main.tex` (`arXiv:2308.11758v1`) is
formalized and proved strictly under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with zero `sorry`, zero `admit`, zero `native_decide`, and zero megatheorem or
conjecture axioms.

## Source & Attribution

- **Title**: *Quantum Circuits for Fixed Substring Matching Problems*
- **Author(s)**: Domenico Cantone, Simone Faro, Arianna Pavone, Caterina Viola
- **Copyright**: Copyright © 2023 Domenico Cantone, Simone Faro, Arianna Pavone, Caterina Viola (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.11758v1 (`arXiv:2308.11758v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

All declarations live in `namespace Papers.arxiv_2308_11758` and are re-exported by the umbrella
module `Papers/arxiv_2308_11758/`. The quantum circuit semantics build directly on upstream
`Cslib.Quantum` declarations from `CslibFrontier.Computability.Circuit.Quantum.{Basic,Code,Classical,Controlled,PhaseGates}`
(`Qubits`, `ket`, `Gate`, `PlacedGate`, `Circuit`, `GateCode`, `IsClassical`, `classicalRun`,
`measure`, `measureProb`) together with standard `Mathlib` analysis, asymptotics, and combinatorics
libraries.

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2308_11758/` | Public umbrella re-exporting all six submodules |
| `Papers/arxiv_2308_11758/Combinatorics.lean` | `FPM`, `FFM`, `SFSC`, sentinel padding & circular reduction, power-based decomposition, `λ^i` matching vectors, Lemma 1, Algorithm FSM & Observation 2, alphabet compression & Observation 3 bit-width witness, Examples 1–3 & Fig. 2 |
| `Papers/arxiv_2308_11758/LayeredCircuit.lean` | Layered parallel reversible circuit model over `Cslib.Quantum`, intrinsic ASAP DAG depth, `Z = H X H`, `SWAP`, Fredkin (`CSWAP`), zero-ancilla `O(log k)` `FANOUT`, clean-ancilla `O(log k)` multi-controlled `NOT` (`MCX`) |
| `Papers/arxiv_2308_11758/ShiftOperators.lean` | Constant-depth register reversal (`REV`, `≑`), constant-depth circular shift (`ROT_k`), and logarithmic-depth controlled circular shift (`CTRL-ROT_k`) |
| `Papers/arxiv_2308_11758/LogicOperators.lean` | Constant-depth binary `M`, logarithmic-depth multi-bit `M`, constant-depth `EXT_i`, logarithmic-depth controlled conjunction (`∧`), copy with reversal control (`C`), and register disjunction (`∨`) |
| `Papers/arxiv_2308_11758/FSMCircuit.lean` | Complete binary FSM quantum circuit (`FPM`, `FFM`, `SFSC`), clean ancilla restoration, exact output measurement probabilities (`1` / `0` and `≥ 9/10`), `O((log n)²) ⊆ O((log n)³)` layered and ASAP depth, `O(n log n)` qubits, and concrete binary witness |
| `Papers/arxiv_2308_11758/FSMGeneral.lean` | General-alphabet FSM circuits for arbitrary injective encodings and effective-alphabet compression (`O((log n)²) ⊆ O((log n)⁴)` layered and ASAP depth, `O(n log n)` qubits for Observations 1 & 3), plus concrete witness on Example 3 / Fig. 2 |

## Formalized Results

All Lean names below are inside `Papers.arxiv_2308_11758`.

| Paper item (`main.tex`) | Lean declaration(s) | Summary |
| :--- | :--- | :--- |
| §1 (`main.tex:109–120`) | `SubstrMatch`, `FPM`, `FFM`, `SFSC`, `fpm_iff_ffm_zero` | Fixed Prefix Matching, Fixed Factor Matching, Shared Fixed Substring Checking, and `FPM ↔ FFM 0` |
| §2.1 (`main.tex:168–172`) | `LayeredCircuit`, `layeredDepth`, `asapDepth`, `asapDepth_flatten_le_depth`, `fsmCircuit_measureProb_sfsc_ge` | Parallel circuit depth, intrinsic ASAP DAG depth upper bound, and `≥ 9/10` success probability |
| §2.2 (`main.tex:178–208`, Fig. 1) | `pauliZ_eq_hadamard_not_hadamard`, `swapCircuit`, `fredkinCircuit`, `fanoutCircuit`, `mcnotCircuit` | `Z = H X H`, depth-3 `SWAP` and Fredkin, `0`-ancilla `O(log k)` `FANOUT`, clean-ancilla `O(log k)` `MCX` |
| §3 (`main.tex:289–293`) | `paddedLength`, `padSentinelX`, `padSentinelY`, `circSubstrMatch_iff_of_sentinel`, `fsm_padSentinel_iff` | Power-of-two padding (`≤ 2n`) with distinct sentinels and equivalence of linear and circular matching |
| §3.1 (`main.tex:301–321`, Eq. (1)) | `matchVec`, `matchVec_eq_true_iff`, `matchVec_zero`, `matchVec_succ` | Matching substring vectors `λ^i` and recursive characterization |
| Example 1 (`main.tex:324–334`) | `ex1X`, `ex1Y`, `example1_matchVec` | Verified `λ^0, λ^1, λ^2, λ^3` on `cgaactta` and `ctacctta` |
| §3.1 (`main.tex:338–349`, Eq. (2)) | `partialBitSum`, `activeBitPositions`, `powerDecomp`, `powerDecomp_flatten`, `length_powerDecomp_piece` | Reverse binary partial sums `d̄[0:m]` and power-based substring decomposition |
| Example 2 (`main.tex:352–356`) | `example2_powerDecomp` | Power-based decompositions for `d = 5` (`cgaac`) and `d = 11` (`cgaacttacgt`) |
| Lemma 1 (`main.tex:362–378`, Eq. (3)) | `lemma_bms` | `SubstrMatch x y j d ↔ ∀ i ∈ S, matchVec x y i (j + d̄[0:i-1]) = true` |
| Example 3 & Fig. 2 (`main.tex:381–383`, `413–444`) | `ex3X`, `ex3Y`, `example3_fig2_trace`, `example3_general_fsm_quantum_witness` | Classical trace (`λ^0, λ^1, λ^2`, `D^0, D^1, D^2`) and full quantum circuit witness on `n = 16, d = 5` |
| §3.2, Observation 2, Fig. 3 (`main.tex:386–470`, Eqs. (4)–(5)) | `initFPM`, `initFFM`, `initSFSC`, `fsmIter_spec`, `fsmAlg_correct`, `fsmAlg_fpm`, `fsmAlg_ffm`, `fsmAlg_sfsc` | Exact invariant for `D^i` and unified correctness of Algorithm FSM for FPM, FFM, and SFSC |
| §4.1 (`main.tex:490–514`) | `rotCircuit`, `rotCircuit_depth_le`, `ctrlRotCircuit`, `ctrlRotCircuit_depth_le`, `readBit_classicalRun_ctrlRotCircuit` | Depth-`≤ 6` circular shift `ROT_k` and logarithmic-depth controlled circular shift `CTRL-ROT_k` |
| §4.2 (`main.tex:517–641`, Fig. 4) | `matchCircuit`, `matchGeneralCircuit`, `extCircuit`, `matchCircuit_depth`, `extCircuit_depth` | Depth-`4` binary `M`, depth-`O(log w)` multi-bit `M`, and depth-`2` extension `EXT_i` |
| §4.3 (`main.tex:644–660`) | `revCircuit`, `revCircuit_depth_le`, `readBit_classicalRun_revCircuit` | Depth-`≤ 3` register reversal `≑` |
| §4.4 (`main.tex:663–709`, Fig. 5) | `ctrlAndCircuit`, `ctrlAndCircuit_depth_le`, `readBit_classicalRun_ctrlAndCircuit` | `O(log m)`-depth controlled bitwise conjunction `∧` |
| §4.5 (`main.tex:710–750`, Fig. 5) | `crcCircuit`, `crcCircuit_depth_le`, `readBit_classicalRun_crcCircuit` | `O(log m)`-depth copy operator with reversal control `C` |
| §4.6 (`main.tex:752–784`, Fig. 6) | `disjCircuit`, `disjCircuit_depth_le`, `readBit_classicalRun_disjCircuit` | `O(log m)`-depth register disjunction `∨` |
| §4.7 (`main.tex:787–865`, Fig. 7) | `fsmCircuit`, `fsmCircuit_run_ket`, `fsmCircuit_measureProb_{fpm,ffm,sfsc}`, `fsmCircuit_depth_isBigO_log_sq`, `fsmCircuit_depth_isBigO_log_cube`, `fsmCircuit_asapDepth_isBigO_log_cube`, `fsmTotalQubits_isBigO`, `binary_fsm_quantum_witness` | Full binary quantum circuit with clean ancilla uncomputation, exact measurement probabilities `1`/`0`, `O((log n)²) ⊆ O((log n)³)` depth, and `O(n log n)` qubits |
| Observations 1 & 3 (`main.tex:295–298`, `866–869`) | `fsmGeneralCircuit`, `fsmGeneralCircuit_measureProb_{fpm,ffm,sfsc}`, `fsmCompressedCircuit`, `fsmCompressed_measureProb_{fpm,ffm,sfsc}`, `fsmCompressed_depth_isBigO_log_sq`, `fsmCompressed_depth_isBigO_log_pow_four`, `fsmCompressed_asapDepth_isBigO_log_pow_four`, `fsmCompressed_totalQubits_isBigO` | General-alphabet circuits for any injective encoding and effective-alphabet compression with `O((log n)²) ⊆ O((log n)⁴)` depth and `O(n log n)` qubits |

## Formalization Notes

During formalization of `main.tex` (`arXiv:2308.11758v1`), three
localized mathematical details in the exposition required precise refinement; each is accompanied
by a compiling theorem under standard Lean axioms and a verified repair preserving all main
results:

1. **Parallel layering of `EXT_i` (`main.tex:575`, §4.2).** The text describes implementing `EXT_i`
   in two parallel Toffoli layers by grouping even positions `j` in the first layer and odd
   positions `j` in the second. For `i = 2` (stride `2^(i - 1) = 2`), the even positions `j = 0`
   and `j = 2` both use qubit `inOff + 2` as a control wire (`0 + 2 = 2`), so they cannot execute
   in the same parallel layer. This collision is proved in
   `Papers.arxiv_2308_11758.ext_even_odd_layer_conflict`. Grouping gates by the parity of
   `j / 2^(i - 1)` instead yields two conflict-free parallel layers (`extCircuit`), preserving the
   claimed constant depth `2` (`extCircuit_depth`, `extCircuit_isClassicalLayered`).

2. **Upper index in the register-reversal swap product (`main.tex:655` vs. `main.tex:658`, §4.3).**
   The displayed tensor product at `main.tex:655` writes `i = 0 .. ⌊n/2⌋` (inclusive), whereas
   `main.tex:658` states that `⌊n/2⌋` swaps are applied. When `n = 2k` is even, the extra index
   `i = k` swaps `(k, k - 1)`, which duplicates the pair `(k - 1, k)` already swapped at `i = k - 1`
   (recorded in `Papers.arxiv_2308_11758.rev_upper_limit_even_note`). Indexing over
   `0 ≤ i < ⌊n/2⌋` (`revCircuit`) yields exact register reversal in constant depth `≤ 3`.

3. **Bit-width for effective-alphabet compression in Observation 3 (`main.tex:867`).**
   Observation 3 states that each character of two length-`n` strings over an alphabet of size
   `σ > 2` can be represented using `min(log σ, log n)` bits. Because two strings of length `n`
   can together contain up to `2n` distinct symbols, there is no injection from `Fin (2 * n)` into
   `Fin (Nat.log 2 n) → Bool` (since `2^(Nat.log 2 n) ≤ n < 2n`), proved in
   `Papers.arxiv_2308_11758.alphabet_compression_bits_lower_bound`. Encoding the active symbols
   into `genCompressedWidth n = max 1 (Nat.clog 2 (2 * n)) ≤ Nat.log 2 n + 2` bits
   (`fsmCompressedCircuit`) resolves the off-by-one/two bit count without changing the asymptotic
   depth `O((log n)²) ⊆ O((log n)⁴)` or qubit count `O(n log n)`.

In addition, a few minor typographical conventions in `main.tex` are resolved in agreement with the
paper's own equations and circuit diagrams:
- In §4.4 (`main.tex:667`), the prose mentions applying `∧` when `|c⟩ = |0⟩`, whereas Eq. at
  `main.tex:672`, Fig. 5, and Fig. 7 use positive control `|c⟩ = |1⟩` (and `C` in §4.5 uses
  inverted control `|c⟩ = |0⟩`); `ctrlAndCircuit` follows Eq. `main.tex:672` and Fig. 7.
- In §3.2 (`main.tex:407` and Fig. 3 line 2, `main.tex:458`), the `d̄[i] = 0` identity branch
  `D^i ← D^{i-1}` is omitted for `i = 0` and in the displayed equation, whereas Fig. 2, Fig. 3
  line 6, and Fig. 7 include it for every `i`; `fsmStep` and `fsmDStepCircuit` include the
  `d̄[i] = 0` copy branch uniformly.
- In Example 3 (`main.tex:382`), the matching length-`5` substring starting at index `7` is
  `x[7..11] = y[7..11]` (written `x[7..12]` in text); `example3_fig2_trace` verifies the exact
  five-character match and the full Fig. 2 trace.
- In §4.6 (`main.tex:762`), the prose refers to a "fanout operator" whereas Fig. 6 (`main.tex:770–777`)
  depicts a multi-controlled `NOT` (`M-CNOT`) conjugated by `X` gates; `disjCircuit` implements
  Fig. 6 using `mcnotCircuit`.
- For substring start bounds, §1 (`main.tex:113–116`) writes `0 ≤ j < n - d` while §3
  (`main.tex:293`) writes `0 ≤ j ≤ n - d`; `SubstrMatch` uses `j + d ≤ n` (so `FPM` works even at
  `d = n`), and `substrMatch_lt_sub_of_sentinel` proves equivalence with `j < n - d` under the
  paper's distinct-sentinel assumption (`x[n - 1] ≠ y[n - 1]`, `d > 0`).
- Because `revCircuit` and `rotCircuit` execute in constant depth (`≤ 3` and `≤ 6`), `ctrlRotCircuit`
  runs in `O(log n)` depth rather than `O((log n)²)`. Consequently, the formalized binary circuit
  achieves `O((log n)²)` depth (`fsmCircuit_depth_isBigO_log_sq`), which directly implies the
  paper's stated `O((log n)³)` bound (`fsmCircuit_depth_isBigO_log_cube`), and the compressed
  general-alphabet circuit achieves `O((log n)²)` depth (`fsmCompressed_depth_isBigO_log_sq`),
  which directly implies the paper's `O((log n)⁴)` bound (`fsmCompressed_depth_isBigO_log_pow_four`).
