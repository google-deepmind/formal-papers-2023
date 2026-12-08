# Formalization of *Analysis of Linux-PRNG (Pseudo Random Number Generator)* (`arXiv:2312.03369`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the Linux PRNG mixing function (`mix_pool_bytes`), its
Ethernet CRC-32 finite-field twist table, the symbolic `Entropy-Mixer` Tseitin CNF encodings for
Formula-1 and Formula-2, unconditional kernel-verified proofs of Formula-1 UNSAT up to 88 bytes
(with an explicit 128-byte collision witness under Linux kernel `rol32`), Formula-2 SAT and exact
model counting for all positive byte lengths (including `1 ≤ k ≤ 288`), Shannon and min-entropy
preservation, and fixed-point / return-chain analysis.

## Source & Attribution

- **Title**: *Analysis of Linux-PRNG (Pseudo Random Number Generator)*
- **Author(s)**: Ayush Bansal, Pramod Subramanyan, Satyadev Nandakumar
- **Copyright**: Copyright © 2023 Ayush Bansal, Pramod Subramanyan, Satyadev Nandakumar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.03369 (`arXiv:2312.03369v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2312_03369` and are exported via
`Papers/arxiv_2312_03369/`:

| Module | Contents |
| --- | --- |
| `Defs.lean` | `RotationMode` (`rol32` / `ror32`), `PoolParams` (`inputPoolParams`, `outputPoolParams`, `ValidTaps`), `EntropySample`, `EntropyStore`, `twistTable`, `twistStep`, `mixPoolByte`, `unmixPoolByte`, `mixPoolBytes`, `GF(2)`-linearity, `Formula1Sat`, `Formula2Sat`. |
| `CRCField.lean` | Ethernet CRC-32 polynomial `crc32Poly ∈ (ZMod 2)[X]`, `wordToPoly` isomorphism, `twistStep` as `X^3` multiplication mod `crc32Poly`, Rabin irreducibility (`irreducible_crc32Poly`), and maximality of `(crc32Poly)`. |
| `SymbolicMixer.lean` | Symbolic `Entropy-Mixer` engine (`BoolExpr`, `SymBitVec`, all 8 `BitVectorOperations`, `symMixPoolBytes`), Tseitin CNF encodings (`formula1CNF`, `formula2CNF`) via `Cslib.Logic.PL.Proposition.tseitinCNF`, and equisatisfiability theorems. |
| `AdjointReduction.lean` | Pure-`Nat` balanced dual-certificate tree (`CertTree`), adjoint evaluator (`evalCert`), and kernel-decidable verifier (`checkTree`). |
| `AdjointLinearity.lean` | `GF(2)` inner products (`xorRange`, `dotBV`), adjoint identities (`dotBV_twistAdj`, `dotBV_twistInvAdj`, `dotBV_rotateWord`, `dotBV_masked_window`), and packed multi-word expansion (`dotHist_mul_condWordMask`). |
| `AdjointSoundness.lean` | 88-byte output-pool word-history recurrence and master soundness theorem `not_formula1Sat_outputPool_88_of_checkTree`. |
| `CertRolLow.lean`, `CertRolHigh.lean` | Kernel-checked dual certificates (`decide`) for coordinates `0..447` under Linux kernel `rol32` (`RotationMode.left`). |
| `CertRorLow.lean`, `CertRorHigh.lean` | Kernel-checked dual certificates (`decide`) for coordinates `0..447` under literal `main.tex:276` `ror32` (`RotationMode.right`). |
| `EntropyAndChains.lean` | Pool bijectivity (`mixPoolBytesVec_bijective`), finite Shannon entropy (`shannonEntropy`) and min-entropy (`minEntropy`) preservation on Mathlib `PMF`, Formula-2 SAT & exact model count, Formula-1 algebraic reductions (`k ≤ p.poolWords`, `k > 4 * p.poolWords`), and return / fixed-point chains. |
| `Evaluation.lean` | Headline Formula-1 UNSAT (`k ≤ 88`), 128-byte collision witness (`rol32`) & `k ≥ 129` pigeonhole, Formula-2 SAT (`1 ≤ k ≤ 288` & all `k ≥ 1`), combined entropy preservation, and unconditional non-degenerate witnesses. |

## Paper-to-Lean Correspondence

| Paper Location (`main.tex`) | Informal Claim / Construction | Lean 4 Declaration (`Papers.arxiv_2312_03369.*`) |
| --- | --- | --- |
| §2 (`lines 186, 205–220`) | Input pool (128 words / 4096 bits), output pools (32 words / 1024 bits), `EntropySample`, `EntropyStore` | `inputPoolParams`, `outputPoolParams`, `EntropySample`, `EntropyStore` |
| §3.1 (`lines 250–295`) | `mix_pool_bytes`, tap polynomial offsets, `input_rotate`, `twist_table` | `mixPoolByte`, `mixPoolBytes`, `twistTable`, `twistStep`, `unmixPoolBytes_mixPoolBytes` |
| §3.1 (`lines 293–295`) | `twist_table` entries as monomials in `GF(2)[x]/(Q(x))` (`Q` Ethernet CRC-32) | `crc32Poly`, `wordToPoly_twistStep1_eq`, `quotient_wordToPoly_twistStep`, `quotient_wordToPoly_twistTable`, `irreducible_crc32Poly`, `isMaximal_span_crc32Poly` |
| §4.1 (`lines 312–345`) | `Entropy-Mixer` symbolic `BitVector`, 8 `BitVectorOperations`, Tseitin CNF generation | `SymBitVec`, `bitOr`, `bitAnd`, `bitXor`, `bitXnor`, `bitLeftShift`, `bitRightShift`, `expandBitVector`, `threeMux`, `symMixPoolBytes`, `formula1CNF`, `formula2CNF`, `satisfiable_formula1CNF_iff`, `satisfiable_formula2CNF_iff` |
| §4.2, §5 (`eq:1`, `lines 350, 361`) | Formula-1 UNSAT on the 32-word output pool for `k ≤ 88` input bytes | `formula1_unsat_outputPool_le_88`, `formula1CNF_unsat_outputPool_le_88` (both `rol32` & `ror32`), plus `formula1_unsat_inputPool_le_128` |
| §4.2, §5 (`eq:1` sharpness) | Sharpness of Formula-1 beyond 88 bytes (`k = 128` under `rol32`, `k ≥ 129` both modes) | `kernelWitness128`, `mixPoolBytesVec_kernelWitness128_eq_zero`, `formula1_sat_outputPool_128_rol32`, `formula1_sat_outputPool_ge_128_rol32`, `formula1_sat_outputPool_ge_129` |
| §4.2, §5 (`eq:2`, `lines 352, 362, 373`) | Formula-2 SAT on the 32-word output pool (`1 ≤ k ≤ 288` & all `k ≥ 1`), UNSAT at `k = 0`, exact model count | `not_formula2Sat_zero`, `formula2_sat_outputPool_1_to_288`, `formula2CNF_sat_outputPool_1_to_288`, `formula2CNF_sat_outputPool_of_pos`, `card_fiber_mixPoolBytesVec`, `card_formula2_solutions` |
| §1, §3 (`lines 155–167, 250`) | Mixing preserves pool entropy (and input entropy under injectivity) | `mixPoolBytesVec_bijective`, `shannonEntropy`, `minEntropy`, `entropy_mixPoolBytesVec_fixedInput`, `entropy_le_mixPoolBytesVec_independent`, `minEntropy_le_mixPoolBytesVec_independent`, `entropy_preservation_outputPool_le_88` |
| §1, §5 (`lines 173, 375`) | Fixed-point / longest-chain analysis (`f(x, bs) = x` and return chains) | `exists_unbounded_store_return_chain`, `exists_nontrivial_fixedPoint_one_byte`, `exists_nontrivial_pool_fixedPoint` |

## Upstream Declarations Reused

- `Cslib.Logic.PL.Proposition`, `Cslib.Logic.PL.CNF`, `Cslib.Logic.PL.Proposition.eval`,
  `Cslib.Logic.PL.Proposition.tseitinCNF`, `Cslib.Logic.PL.Proposition.satisfiable_tseitinCNF_iff`,
  `Cslib.Logic.PL.CNF.Satisfiable` (`Cslib`, `CslibFrontier.Logics.Propositional.*`).
- `Cslib.Probability.PMF.toReal_apply_le_one` (`CslibFrontier.Probability.PMF.ToReal`).
- `PMF`, `PMF.pure`, `PMF.bind`, `PMF.bind_comm` (`Mathlib.Probability.ProbabilityMassFunction.*`),
  `Real.log`, `Real.log_le_sub_one_of_pos` (`Mathlib.Analysis.SpecialFunctions.Log.Basic`),
  `FinEnum` (`Mathlib.Data.FinEnum`), `Polynomial`, `ZMod`, `Ideal.Quotient`, `AdjoinRoot`,
  `PrincipalIdealRing.isMaximal_of_irreducible` (`Mathlib`).

## Formalization Notes

- **Word-rotation formula discrepancy (`main.tex:275–276`, `arXiv:2312.03369`)**: In Section 3.1
  (`main.tex:275`), the prose refers to the Linux kernel left-rotation function `rol32(word, shift)`,
  whereas the displayed bitwise formula immediately following (`main.tex:276`) writes
  `(word >> shift) | (word << (32 - shift))`, which computes a 32-bit *right* rotation (`ror32`).
  The theorem `Papers.arxiv_2312_03369.rol32_ne_ror32` witnesses that these two operations differ
  (`rol32 1#32 7 ≠ ror32 1#32 7`). To preserve complete fidelity to both the Linux kernel
  implementation named in the prose and the literal equation printed in `main.tex:276`, the
  formalization parameterizes the mixing function by `RotationMode` (`RotationMode.left` for
  kernel `rol32`, `RotationMode.right` for literal `ror32`) and proves all main results —
  including the kernel-verified 88-byte Formula-1 UNSAT bound, Formula-2 SAT and exact model
  counts, entropy preservation, and fixed-point chains — for **both** rotation modes.
- **Sharpness at `k = 128` under Linux kernel `rol32`**: On the 32-word (1024-bit) output pool
  with initial `addPtr = 0` and `inputRotate = 0`, the linear mixing map at `k = 128` bytes
  (`1024` input bits to `1024` output bits) has rank `1022 < 1024` under Linux kernel `rol32`.
  `Papers.arxiv_2312_03369.formula1_sat_outputPool_128_rol32` constructs an explicit nonzero
  128-byte kernel witness (`kernelWitness128`) verified directly in Lean's kernel, showing that
  Formula-1 becomes SAT at `k = 128` under `rol32` (strictly below the `k = 129` pigeonhole
  threshold).
