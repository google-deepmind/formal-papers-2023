# Quantum Blockchain Miners Provide Massive Energy Savings (`arXiv:2306.03321`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Quantum Blockchain Miners Provide Massive Energy Savings* by Joseph Kearney
and Carlos A Perez-Delgado (`arXiv:2306.03321v1`), proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) using canonical quantum-circuit, Grover-search, entropy, and
SHA-256 primitives from `CslibFrontier` and `Mathlib`.

## Source & Attribution

- **Title**: *Quantum Blockchain Miners Provide Massive Energy Savings*
- **Author(s)**: Joseph Kearney, Carlos A Perez-Delgado
- **Copyright**: Copyright © 2023 Joseph Kearney, Carlos A Perez-Delgado (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.03321 (`arXiv:2306.03321v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Map

All declarations live inside `namespace Papers.arxiv_2306_03321` and are re-exported by
`Papers/arxiv_2306_03321/`.

| Module | Paper Coverage (`main.tex`) | Key Formalized Results |
| :--- | :--- | :--- |
| `Landauer.lean` | §1 (`L79`), §3 Eq. (1) (`L157–163`, `L185–186`) | Landauer bound `k_B T ln 2 * B`; temperature-independent ratio cancellation; zero von Neumann entropy erasure for unitary `Cslib.Quantum.Circuit` execution; `q`-qubit register reset bound `≤ q` (tight on the maximally mixed state); classical reversible zero-erasure and exact uniform 2-input NAND erasure `(3 / 4) * log₂ 3 > 1 > 0.625`. |
| `ErrorCorrection.lean` | §2 (`L101–103`), §3 Eq. (2) (`L190–218`) | Methodology target count `M = maxTarget / D`, Grover iteration budget `t = √(N / M)`, Eq. (2) `ECSteps = √(N / (maxTarget / D)) * g * d`, `n`-layer bit erasure `ECSteps * c^n + q`, exact 9-qubit Shor `[[9, 1, 3]]` block failure probability `p₁(p) ≤ 36 p²`, doubly exponential suppression `p_L(p) ≤ (1 / 36) (36 p)^(2^L)` below `1 / 36`, and Bernoulli union bound. |
| `QuantumMining.lean` | Appendix A Algorithm 1 (`L272–311`), §3–4 (`L146,188–201,249`) | 9-field `BlockInput` and Bitcoin double-SHA256 instantiation (`Cslib.Crypto.SHA2.sha256`); Step 5 `H^{⊗n}|0^n⟩` circuit realization (`Cslib.Quantum.hadamardCodes`); Step 6(b)–(d) diffusion identity `H^{⊗n} R₀ H^{⊗n} = 2|s⟩⟨s| - I` intertwined with `Cslib.Quantum.diffusion`; exact multi-solution Grover PoW success `sin²((2k+1)θ)`, near-certain mining `≥ 1 - M / N` in `≤ (π / 4) √(N / M) < √(N / M)` iterations, tunable partial-iteration quadratic amplification, and BBBV lower bound (`Cslib.Quantum.card_sub_two_le`). |
| `EnergyComparison.lean` | Abstract (`L52`), §1 (`L71,83–86`), §2 (`L97–138`), §3 (`L149–226`), §4 (`L231–234`) | Parametrized `MiningEnergyModel`; matched-inefficiency advantage equals `B_cl / B_q`; break-even inefficiency criterion `η * E_q_min < E_cl_act ↔ η < E_cl_act / E_q_min`; exact four-architecture strict hierarchy (`non-ECC < 1-ECC < 2-ECC < Classical`) and reverse break-even hierarchy; annual network energy savings `E_net * (1 - 1 / A)`. |
| `BitcoinBenchmark.lean` | Table 1 (`L110–124`) & Table 2 (`L168–182`), §2–4 | Concrete Bitcoin / Antminer S19 XP instantiation, joint non-vacuity witnesses (`bitcoinMiningModel_nonvacuous`, `powGrover_nonvacuous_witness`), verified table bounds, annual savings exceeding `126.699999` TWh/yr (above Norway's `124.3` TWh/yr), and compiling witnesses for the formalization notes below. |

## Upstream Declarations Reused

- **Quantum circuits & Hadamard transforms (`CslibFrontier`)**: `Cslib.Quantum.Qubits`,
  `Cslib.Quantum.Circuit`, `Cslib.Quantum.Circuit.matrix`, `Cslib.Quantum.Circuit.run`,
  `Cslib.Quantum.Circuit.norm_run`, `Cslib.Quantum.hadamardTransform`,
  `Cslib.Quantum.hadamardCodes`, `Cslib.Quantum.eval_hadamardCodes_ket`.
- **Grover search & query lower bounds (`CslibFrontier`)**: `Cslib.Quantum.State`,
  `Cslib.Quantum.uniform`, `Cslib.Quantum.diffusion`, `Cslib.Quantum.grover`,
  `Cslib.Quantum.searchAngle`, `Cslib.Quantum.run`, `Cslib.Quantum.regProb`,
  `Cslib.Quantum.run_grover_of_weight`, `Cslib.Quantum.card_sub_two_le`.
- **Quantum & classical entropy (`CslibFrontier`)**: `Cslib.Quantum.IsDensityMatrix`,
  `Cslib.Quantum.pureState`, `Cslib.Quantum.vonNeumannEntropy`,
  `Cslib.Quantum.vonNeumannEntropy_conj_isometry`, `Cslib.Quantum.vonNeumannEntropy_pureState`,
  `Cslib.Quantum.vonNeumannEntropy_le_logb_card`, `Cslib.Quantum.vonNeumannEntropy_maximallyMixed`,
  `Cslib.Probability.PMF.entropy`, `Cslib.Probability.PMF.entropy_map_le`,
  `Cslib.Probability.PMF.entropy_map_of_injective`, `Cslib.Probability.PMF.entropy_uniform`.
- **Cryptography & bit-string encodings (`CslibFrontier`)**: `Cslib.Crypto.SHA2.sha256`,
  `Cslib.Crypto.SHA2.sha256Bytes`, `Cslib.Crypto.SHA2.ValidSHA256Input`,
  `Cslib.Crypto.FixedBytes`, `Cslib.Crypto.bytesToBitsBE`, `Cslib.Crypto.natToFixedBytesBE`,
  `Cslib.BitString.weight`, `Cslib.BitString.equivFin`, `Cslib.BitString.binaryValue`,
  `Cslib.BitString.signVal`.

## Formalization Notes

The general thermodynamic, information-theoretic, Grover-amplification, and energy-comparison
theorems hold verbatim for all positive parameterizations. Auditing the compiled source
(`main.tex`, `arXiv:2306.03321v1`) identified seven local arithmetic or formula discrepancies;
each is documented below with a compiling witness theorem proved under standard Lean axioms:

1. **Manufacturer energy per 10-minute block (`main.tex:118,154`)**:
   Section 3 states that an Antminer S19 XP rated at `3.010 kW` consumes `502 W/block` (listed as
   `502 J` in Table 1, yielding the `1:379` efficiency ratio). Because a 10-minute block
   lasts `600 s` (`1/6 h`), `3010 W / 6 ≈ 501.67 Wh/block`, which in Joules is
   `3010 * 600 = 1,806,000 J` (`1806 kJ`, off by `3600 s/h`), giving a manufacturer ratio above
   `1.36 × 10⁶` relative to `1.324 J`. Witness:
   `Papers.arxiv_2306_03321.discrepancy_manufacturer_energy_per_block`.
2. **Classical erased bits per block (`main.tex:162–163`)**:
   Multiplying `84,000 TH` (`8.4 × 10¹⁶` hashes/block) by `8588 * 0.625 = 5367.5` bits/hash
   (rounded to `5368`) gives `4.5087 × 10²⁰` bits (unrounded) or `4.50912 × 10²⁰` bits (rounded),
   both below the `4.72 × 10²⁰` bits reported on `main.tex:163` (giving `≈ 1.2625 J` at
   `2.8 × 10⁻²¹ J/bit` rather than `1.324 J`). Witness:
   `Papers.arxiv_2306_03321.discrepancy_classical_bits_erased`.
3. **Non-ECC NISQ miner energy at ratio `1:1706` (`main.tex:119,186` vs. `main.tex:132`)**:
   Multiplying `512 * 2.8 × 10⁻²¹ = 1.4336 × 10⁻¹⁸ J` by `1706` yields `2.4457216 × 10⁻¹⁵ J`,
   which matches Section 2 (`main.tex:132`), whereas Table 1 (`main.tex:119`) prints
   `1.43 × 10⁻¹⁵ J` and Section 3 (`main.tex:186`) prints `1.4 × 10⁻¹⁵ J` (differing by a factor
   of `1.706`). Witness: `Papers.arxiv_2306_03321.discrepancy_nonEcc_ratio1706_entry`.
4. **1-Layer ECC column-2 entry in Table 2 (`main.tex:177` vs. `main.tex:120,220`)**:
   From `ECSteps = 1.1159814903 × 10¹⁰`, `c = 12`, `q = 512`, and `2.8 × 10⁻²¹ J/bit`, the
   1-layer Landauer minimum is `≈ 3.7497 × 10⁻¹⁰ J` (matching Table 1 `main.tex:120`,
   text `main.tex:220`, and the `1:6.02 × 10¹²` break-even ratio in Table 2
   `main.tex:177`). The `2.5 × 10⁻¹⁰ J` entry in column 2 of Table 2 (`main.tex:177`)
   conflicts with its own break-even ratio column (since `2258.69 / 2.5 × 10⁻¹⁰ > 9.03 × 10¹²`).
   Witness: `Papers.arxiv_2306_03321.discrepancy_oneLayer_table2_entry`.
5. **2-Layer ECC absolute break-even ratio vs. ratio relative to classical inefficiency
   (`main.tex:126,130,178,225`)**:
   The figure `5.02 × 10¹¹` (`2258.69 / 4.4996 × 10⁻⁹`) is the *absolute* inefficiency ratio
   relative to the quantum miner's Landauer minimum (Table 2, `main.tex:178,225`).
   Relative to the classical miner's inefficiency ratio (`1706`), the allowable margin is
   `(2258.69 / E₂_min) / 1706 ≈ 2.942 × 10⁸`, matching `main.tex:126` rather than the
   "higher than a classical computer" phrasing on `main.tex:130` (and clarifying the factor vs.
   orders-of-magnitude wording on `main.tex:233`). Witness:
   `Papers.arxiv_2306_03321.discrepancy_twoLayer_absolute_vs_relative_ratio`.
6. **Algorithm 1 Step 2 target formula (`main.tex:298` vs. `main.tex:192`)**:
   Methodology (`main.tex:192`) uses the standard inverse-difficulty target count
   `M = maxTarget / Difficulty` (positive for all `Difficulty > 0`), whereas Algorithm 1 Step 2
   (`main.tex:298`) writes `2^256 - (D * 2^32)`, which becomes non-positive for `D ≥ 2^224` and
   disagrees with `maxTarget / D` for Bitcoin's `maxTarget = (2^16 - 1) * 2^208` at `D = 1`.
   Witnesses: `Papers.arxiv_2306_03321.algorithmTargetExpr_nonpos_of_ge` and
   `Papers.arxiv_2306_03321.algorithmTargetExpr_ne_methodologyTargetCount`.
7. **9-qubit Shor single-block pseudo-threshold vs. `p = 0.1` (`main.tex:101–103`)**:
   Under the standard independent-error 9-qubit Shor `[[9, 1, 3]]` block model, single-block
   logical failure is `p₁(p) = 1 - (1 - p)^9 - 9 p (1 - p)^8`. At `p = 0.1` (`main.tex:101`),
   `p₁(0.1) > 0.22 > 0.1` and `p₂(0.1) > 0.63 > p₁(0.1)`, so `p = 0.1` lies above the
   single-block pseudo-threshold (`≈ 0.0323`). Below the `1 / 36` threshold, concatenation does
   deliver doubly exponential suppression (`shorConcatFail_le_doubly_exp`,
   `shor_subthreshold_suppression`). Witness:
   `Papers.arxiv_2306_03321.shor_pointOne_exceeds_pseudothreshold`.
