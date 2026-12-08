# Disentangling Hype from Practicality: On Realistically Achieving Quantum Advantage

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical crossover model, classical and
fault-tolerant quantum hardware throughput derivations, Table 1 and Table 2 quantitative bounds,
I/O bandwidth bottleneck analysis, parallelism worst-case bound, and quantum query complexity
implications of Torsten Hoefler, Thomas Häner, and Matthias Troyer,
*Disentangling Hype from Practicality: On Realistically Achieving Quantum Advantage*
(`arXiv:2307.00523`).

All results are proved without `sorry` strictly under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`), building on `Mathlib` and upstream quantum
circuit and query complexity formalizations in `CslibFrontier`.

## Source & Attribution

- **Title**: *Disentangling Hype from Practicality: On Realistically Achieving Quantum Advantage*
- **Author(s)**: Torsten Hoefler, Thomas Haener, Matthias Troyer
- **Copyright**: Copyright © 2023 Torsten Hoefler, Thomas Haener, Matthias Troyer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.00523 (`arXiv:2307.00523v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Modules

The package exports all declarations inside `namespace Papers.arxiv_2307_00523` through
`Papers/arxiv_2307_00523/`:

- `Papers/arxiv_2307_00523/CrossoverModel.lean` — General polynomial `N ^ k` speedup runtime
  model (`T_c = N ^ k · M · t_c`, `T_q = N · M · t_q`, `main.tex:443`), exact crossover query
  window `(t_q / t_c) ^ (1 / (k - 1)) ≤ N ≤ T_max / (t_q · M)` (`hasPracticalSpeedup_iff`,
  `main.tex:447`), exact oracle operation budget `M ≤ T_max · (t_c / t_q ^ k) ^ (1 / (k - 1))`
  (`exists_practicalSpeedup_iff`, `main.tex:451`), throughput forms and closed-form expressions
  for `k = 2, 3, 4`, asymptotic dominance `T_q / T_c → 0` for all `k > 1`
  (`tendsto_quantumTime_div_classicalTime`, `main.tex:439`), monotonicity in the speedup degree
  `k`, hardware scaling laws (`maxOracleOps_scale_quantum`, `maxOracleOps_scale_classical`),
  and the I/O bandwidth bottleneck theorem (`io_bottleneck_eliminates_speedup`, `main.tex:340`).
- `Papers/arxiv_2307_00523/HardwareModels.lean` — Architectural models for the reference
  NVIDIA A100 GPU (`main.tex:390`), special-purpose dataflow ASICs (`AsicSpec`,
  `main.tex:392-407`), Gidney's sequential `N`-bit controlled-adder multiplier (`2 N ^ 2` CCZ
  states, `5 N - 1` / `5 N` work qubits, `main.tex:410-412`), Gidney–Fowler surface-code
  CCZ magic-state factory overhead at distance `d = 31` (`gidney_fowler_factory_overhead`,
  `main.tex:414-416`), the hypothetical 10,000-logical-qubit quantum chip (`QuantumUnitSpec`,
  `quantumFp16Spec`, `quantumInt32Spec`, `quantumBinarySpec`, `main.tex:420-426`), invariance
  of the integer unit counts `(21, 17, 23)` under exact `5 N - 1` and unrounded factory qubit
  accounting (`quantum_parallelUnits_exact_invariance`), the exact `1 Gbit/s` quantum I/O
  bandwidth and `10,000x` classical-to-quantum I/O ratio (`quantumChipIOBandwidth_eq`,
  `ioBandwidth_ratio_eq`, `main.tex:340, 454`), and verification of the 3-qubit, 0-ancilla
  Toffoli gate (`toffoli_eval_ket`, `toffoli_computes_and`, `main.tex:424`) via upstream
  `Cslib.Quantum.Gate.toffoli`.
- `Papers/arxiv_2307_00523/TableBounds.lean` — Verified interval bounds for every entry of
  Table 2 (`main.tex:348-361`) across fp16 (`0.2`, `45,800`, `2,800,000`), int32 (`0.003`,
  `1,630`, `130,000`), and binary (`68`, `12,500,000`, `712,000,000`); formal impossibility
  of quadratic speedup within `10 ^ 6` seconds for any `M ≥ 1` fp16 or int32 operation against
  both the ASIC and the A100 GPU (`table2_fp16_quadratic_impractical`,
  `table2_int32_quadratic_impractical`, `main.tex:363`); sharpness of the `M ≤ 68` integer
  binary oracle bound (`table2_binary_quadratic_nat_le_68`,
  `table2_binary_quadratic_nat_68_achievable`); the 2 GHz serial-execution parallelism bound
  (`serial_gpu_fp16_slowdown_and_budget`, `main.tex:430`); and internal arithmetic consistency
  theorems (`binary_table1_literal_discrepancy`, `methods_total_ops_1e6_discrepancy`).
- `Papers/arxiv_2307_00523/QuantumQueryBridge.lean` — Direct bridges to upstream
  `CslibFrontier` quantum query complexity theorems cited by the paper:
  - Grover's algorithm (`grover_query_bound`, `grover_quadratic_query_relation`, recalling
    `Cslib.Quantum.grover_success`, `main.tex:346`),
  - BBBV unstructured search lower bounds (`bbbv_search_practical_speedup_bound`,
    `unstructured_search_practical_speedup_bound`, recalling `Cslib.Quantum.card_sub_two_le`
    and `Cslib.Quantum.card_le_sixteen_mul_sq_of_threshold_one_right`), yielding end-to-end
    hardware impossibility on the int32 ASIC (`unstructured_search_int32_asic_impossible`) and
    oracle bound `M < 3.2` on the fp16 ASIC (`unstructured_search_fp16_asic_bound`),
  - the Aaronson–Ben-David–Kothari–Rao–Tal (2021) quartic bound for all total Boolean
    functions (`aaronson_quartic_query_bound`, `unstructured_blackbox_practical_speedup_bound`,
    `unstructured_blackbox_int32_asic_ceiling`, recalling
    `Cslib.Quantum.complexity_le_mul_pow_four`, `main.tex:369`), and
  - a joint non-vacuity witness (`paper_models_joint_nonvacuous`).

Qualitative application-domain commentary in the article (prose discussion of chemistry,
materials science, machine learning, and climate modeling) is outside formal theorem scope.

## Formalization Notes

During formal verification of the compiled `arXiv:2307.00523` text (`main.tex`),
three small internal numerical discrepancies between Table 1, Table 2, and the *Methods*
section were observed and formalized under standard Lean axioms:

1. **Quantum binary throughput in Table 1 (`main.tex:333`) vs. *Methods* (`main.tex:424, 435`)
   and Table 2 (`main.tex:356`)**: Applying the paper's pipelined unit derivation (`main.tex:416,
   422, 424`) to a 3-qubit Toffoli gate (`1` CCZ cycle, `3 + 5.5 · 77 = 426.5` logical qubits
   per unit on a `10,000`-logical-qubit chip at `10 μs` cycle time) gives `⌊10,000 / 426.5⌋ = 23`
   integer units (`23.45` fractional), corresponding to `2.3` Mop/s (`2,300` kop/s) integer-unit
   throughput and `≈ 2,345` kop/s (`≈ 2,350` kop/s) fractional throughput
   (`Papers.arxiv_2307_00523.quantumBinarySpec_metrics`). Table 1 (`main.tex:333`) prints
   `235 kop/s` (a factor of `10` lower), whereas `main.tex:435` reports `2,350 Gop` in `10 ^ 6`
   seconds and Table 2's binary row (`68`, `12,500,000`, `712,000,000`) matches the `2.3` Mop/s
   rate against the exact `77.43` Pop/s binary ASIC (`68.32`, `12,535,485`, `712,311,626`,
   verified in `table2_binary_quadratic_bounds`, `table2_binary_cubic_bounds`,
   `table2_binary_quartic_bounds`). Substituting the printed `235 kop/s` into the Table 2
   formula yields `M_max < 0.72` (`k = 2`), `< 411,000` (`k = 3`), and `< 34,100,000` (`k = 4`),
   proved in `Papers.arxiv_2307_00523.quantumBinarySpec_throughput_vs_table1_literal` and
   `Papers.arxiv_2307_00523.binary_table1_literal_discrepancy`.
2. **Quantum operation totals over `10 ^ 6` seconds (`main.tex:435`)**: Multiplying Table 1's
   fp16 (`10.5` kop/s) and int32 (`0.83` kop/s) quantum rates by `10 ^ 6` s yields `10.5` Gop
   and `0.83` Gop, whereas `main.tex:435` lists `7, 4, 2,350 Gop`. This is recorded in
   `Papers.arxiv_2307_00523.methods_total_ops_1e6_discrepancy`.
3. **ASIC-over-GPU raw speedup range (`main.tex:407`)**: `main.tex:407` summarizes the ASIC raw
   speedup over the A100 GPU as "between roughly 2 and 15x". For fp16 (`2.84x`) and binary
   (`15.51x`) this matches closely, while for 32-bit integers (`215.08 Top/s` vs. `9.75 Top/s`)
   the ratio lies in `(22.0, 22.1)`, proved in
   `Papers.arxiv_2307_00523.asic_over_gpu_speedup_bounds`.
