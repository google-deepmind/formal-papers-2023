# Quantum Forgery Attacks Against OTR Structures Based on Simon's Algorithm

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Quantum forgery attacks against OTR structures based on Simon's algorithm*
(`arXiv:2310.02924`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`),
with zero `sorry` and zero megatheorems.

## Source & Attribution

- **Title**: *Quantum forgery attacks against OTR structures based on Simon's algorithm*
- **Author(s)**: Wenjie Liu, Mengting Wang, Zixian Li
- **Copyright**: Copyright © 2023 Wenjie Liu, Mengting Wang, Zixian Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.02924 (`arXiv:2310.02924v1`); DOI: https://doi.org/10.1142/s021773232350092x
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Architecture

All declarations live in `namespace Papers.arxiv_2310_02924` and reuse canonical upstream
cryptographic and quantum query carriers directly:

- `Cslib.BitString` (`CslibFrontier.Foundations.Data.BitString.Basic`) and `AdjoinRoot` over
  `(ZMod 2)[X]` (`Mathlib.RingTheory.AdjoinRoot`) for `𝔽₂ⁿ` XOR and polynomial doubling mask
  arithmetic.
- `Cslib.Crypto.EvenMansour.evenMansourEncrypt`
  (`CslibFrontier.Crypto.Protocols.Cipher.EvenMansour`) for the Prøst-OTR-Even-Mansour block cipher.
- `Cslib.Quantum.simonAlg`, `simonInit`, `run`, `simonSolve`, `simonFound`,
  `simon_search_separation`, `hadamardTransform`, `valueOracle`, `addStep`, and `runValue`
  (`CslibFrontier.Computability.QueryComplexity.Quantum.{Simon,SimonSearch,ValueQuery}` and
  `CslibFrontier.Foundations.Quantum.HadamardTransform`) for Simon's quantum algorithm and the
  `2n`-qubit `1`-value-query Simon subroutine.

### Modules

- [`Papers/arxiv_2310_02924/`](Papers/arxiv_2310_02924/) — top-level export module.
- [`Papers/arxiv_2310_02924/Defs.lean`](Papers/arxiv_2310_02924/Defs.lean) — characteristic-2 binary-polynomial mask
  arithmetic (`gfCoeff`, `gfMask`, `natToGF2Poly`), canonical `BitString n ≃+ AdjoinRoot p` bridge,
  concrete finite field `AdjoinRoot gf32Poly` (`𝔽₃₂ = 𝔽₂[X] / (X⁵ + X² + 1)`) with bijective Gold
  APN cubic permutation `cubicPermGF32` (`x ↦ x³`), full-block OTR encryption/decryption/tag
  generation (`otrEncrypt`, `otrDecrypt`, `otrTag`, `otrTagFromCipher`), and Prøst-OTR-Even-Mansour
  (`prostOTREncrypt`, `prostOTRTag`).
- [`Papers/arxiv_2310_02924/SimonSubroutine.lean`](Papers/arxiv_2310_02924/SimonSubroutine.lean) — exact 5-step single-round
  `2n`-qubit `1`-value-query Simon subroutine (Section 2.2, Eqs. (1)–(4), Step (v)), exact Fourier
  orthogonality probability identity on `Cslib.Quantum.simonAlg`
  (`measureProb_simonAlg_orth_all_rows`), unconditional non-strict Simon recovery theorem
  (`le_measureProb_simonFound_of_periodic_sharp`, `le_measureProb_simonFound_of_periodic`,
  `shiSuccessProb_le_measureProb_simonFound`, `one_sub_two_pow_neg_le_measureProb_simonFound`), and
  recall of `Cslib.Quantum.simon_search_separation`.
- [`Papers/arxiv_2310_02924/OTRAttack.lean`](Papers/arxiv_2310_02924/OTRAttack.lean) — Section 3 quantum ciphertext-only
  forgery attack on OTR for `d > 4` and `d = 4`, compiling counterexamples to the literal `13δ` /
  decoupled-mask discrepancies, sharp `12δ` repairs (`otrSimonFunGt4`, `otrSimonFunFour`,
  `otrForgeGt4`, `otrForgeFour`), end-to-end quantum attacks (`otr_quantum_forgery_attack_gt4`,
  `otr_quantum_forgery_attack_four`), algebraic degree-4 collision bound
  (`card_cubic_otr_collisions_le_four`), and concrete `𝔽₃₂` non-vacuity witnesses
  (`otr_quantum_forgery_attack_gt4_witness`, `otr_quantum_forgery_attack_four_witness`).
- [`Papers/arxiv_2310_02924/ProstOTRAttack.lean`](Papers/arxiv_2310_02924/ProstOTRAttack.lean) — Section 4 four-stage
  quantum universal forgery attack on Prøst-OTR-Even-Mansour (`prostFc`, `prostFd`,
  `prostRecoverK2`, `prostOTR_universal_forgery`, `prostOTR_quantum_universal_forgery`), `d = 2`
  tag-mask discrepancy witness (`counterexample_prostOTR_tagMask_two_ne_16`), algebraic strict-Simon
  cubic differential theorem (`cubic_xor_diff_eq_iff`), and concrete `𝔽₃₂` non-vacuity witness
  (`prostOTR_quantum_universal_forgery_witness`).
- [`Papers/arxiv_2310_02924/PerformanceAnalysis.lean`](Papers/arxiv_2310_02924/PerformanceAnalysis.lean) — Section 5
  probability identity and bounds (`shiSuccessProb_eq_rpow`, `neg_logb_two_06454_bounds`,
  `one_sub_two_pow_neg_le_shiSuccessProb`, `tendsto_shiSuccessProb_one`), two-stage Attack 2
  combined bound (`one_sub_two_pow_neg_le_shiSuccessProb_sq`), Table 1 comparisons against Zheng's
  classical attacks (`zhengAttack1Prob_lt_shiSuccessProb`, `zhengAttack2Prob_lt_shiSuccessProb`,
  `attackQueryCount_isBigO_id`, `attackQueryCount_isLittleO_sq`), and Table 2 comparisons against
  Christoph et al.'s attack (`christophAttackProb_lt_shiSuccessProb`,
  `christophAttackProb_lt_shiSuccessProb_sq`).

## Statement Correspondence

| Source Reference (`main.tex`) | Formalized Declaration(s) |
| :--- | :--- |
| §2.1 OTR structure & `Tag_OTR = TE ⊕ TA` (`main.tex:78-82`) | `otrPairEncrypt`, `otrPairDecrypt`, `otrEncrypt`, `otrDecrypt`, `otrDecrypt_otrEncrypt`, `otrAuthTag_empty_ad` |
| §2.2 Simon's subroutine Eqs. (1)–(4), Step (v) & separation (`main.tex:95-120`) | `simonStep1State_apply`, `simonStep2State_apply`, `norm_simonCollapsedState`, `hadamard_simonCollapsedState`, `hadamard_simonCollapsedState_eq_zero_of_dot_true`, `runValue_simonOneRoundAlg_apply`, `simon_quantum_classical_separation` |
| §3 OTR decryption & tag Eqs. (5)–(9), (16) (`main.tex:125-150, 228-232`) | `otrDecrypt_block2_gt4`, `otrDecrypt_block4_gt4`, `otrDecrypt_block5_five`, `otrTagFromCipher_five`, `otrTagFromCipher_four` |
| §3 OTR Simon functions & repairs Eqs. (10)–(15) (`main.tex:152-223`) | `otrPaperFa_eq`, `otrPaperFa_periodic_of_mask_eq`, `otrPaperFbEq13_periodic`, `otrPaperFbActual_periodic`, `otrSimonFunGt4_periodic`, `otrSimonFunFour_periodic` |
| §3 OTR ciphertext forgeries & quantum Attack 1 (`main.tex:224-234`) | `otrTagFromCipher_otrForgeGt4`, `otrForgeGt4_ne`, `otrTagFromCipher_otrForgeFour`, `otrForgeFour_ne`, `otr_quantum_forgery_attack_gt4`, `otr_quantum_forgery_attack_four`, `otr_quantum_forgery_attack_gt4_witness`, `otr_quantum_forgery_attack_four_witness` |
| §4 Prøst-OTR-Even-Mansour Eqs. (17)–(24) & Attack 2 (`main.tex:245-314`) | `prostOTRTag_eq`, `prostOTRTag_four`, `prostOTRTag_two`, `prostFc_eq`, `prostFc_from_prostOTRTag`, `prostFc_periodic`, `prostFc_eq20_periodic`, `prostFc_otr_periodic`, `prostRecoverL_correct`, `prostFd_eq`, `prostFd_from_prostOTRTag_two`, `prostFd_periodic`, `prostRecoverK2_correct`, `prostRecoverK2_from_prostOTRTag`, `prostOTR_universal_forgery`, `prostOTR_quantum_universal_forgery`, `prostOTR_quantum_universal_forgery_witness` |
| §5 Approximate Simon bound & Eq. (25) (`main.tex:334-345`) | `measureProb_simonAlg_orth_all_rows`, `le_measureProb_simonFound_of_periodic`, `shiSuccessProb_le_measureProb_simonFound`, `one_sub_two_pow_neg_le_measureProb_simonFound`, `shiSuccessProb_eq_rpow`, `neg_logb_two_06454_bounds`, `one_sub_two_pow_neg_le_shiSuccessProb`, `tendsto_shiSuccessProb_one` |
| §5 Tables 1 & 2 attack comparisons (`main.tex:325, 349-381`) | `zhengAttack1Prob_lt_shiSuccessProb`, `zhengAttack2Prob_lt_shiSuccessProb`, `christophAttackProb_lt_shiSuccessProb`, `christophAttackProb_lt_shiSuccessProb_sq`, `attackQueryCount_isBigO_id`, `attackQueryCount_isLittleO_sq` |

## Formalization Notes

During formalization of `arXiv:2310.02924`, we identified several concrete algebraic and
typographical discrepancies in the source preprint's literal equations. In every case, the
underlying quantum forgery attacks remain valid after sharp repairs, and we include both compiling
counterexamples to the literal formulas (proved under standard Lean axioms on the genuine finite
field `𝔽₃₂ = 𝔽₂[X] / (X⁵ + X² + 1)` with bijective cubic cipher `E(x) = x³`) and complete proofs
of the repaired results:

1. **Section 2.2, Eqs. (3)–(4) (`main.tex:111`, `main.tex:115`)**: Eq. (3) writes the
   post-measurement collapsed state as `2^(-n/2) (|z⟩ + |z ⊕ s⟩)` instead of the unit-norm state
   `2^(-1/2) (|z⟩ + |z ⊕ s⟩)` (which Eq. (4) immediately uses); `norm_paperEq3State_ne_one` records
   that the literal Eq. (3) vector fails unit normalization for every `n ≥ 2` and `s ≠ 0`, while
   `norm_simonCollapsedState` verifies unit norm for `2^(-1/2)`. In Eq. (4), the second factor is
   printed as `(1 + (-1)^(y · z))` instead of `(1 + (-1)^(y · s))`; `hadamard_simonCollapsedState`
   establishes the exact formula with `y · s`.
2. **Section 3, Eqs. (10)–(12) (`main.tex:157-186`)**: In `𝔽₂ⁿ` polynomial-doubling arithmetic,
   `5δ = (α² + 1)δ`, `9δ = (α³ + 1)δ`, `12δ = (α³ + α²)δ`, and `13δ = (α³ + α² + 1)δ`, so
   `5δ ⊕ 13δ = 8δ ≠ 9δ` and `9δ ⊕ 13δ = 4δ ≠ 5δ` (the shift swapping `5δ` and `9δ` is `12δ`, not
   `13δ`). Moreover, holding `C[2] = α` and `C[4] = β` fixed leaves the outer masks `4δ ⊕ α` and
   `8δ ⊕ β` unswapped, so `f_a` fails both period `13δ ⊕ θ` (`counterexample_otrPaperFa_period_13`)
   and period `12δ ⊕ θ` (`counterexample_otrPaperFa_period_12`) unless `α ⊕ β = 12δ`. We prove
   both the sharp condition `otrPaperFa_periodic_of_mask_eq` (`α ⊕ β = 12δ`) and repaired
   single-oracle-query Simon functions `otrSimonFunGt4` (`d > 4`) and `otrSimonFunFour` (`d = 4`)
   that couple the first four ciphertext blocks and have unconditional period `12δ ⊕ θ`
   (`otrSimonFunGt4_periodic`, `otrSimonFunFour_periodic`).
3. **Section 3, Eqs. (13)–(15) (`main.tex:191-223`)**: Fixing `C[1] = χ` and `C[3] = ϖ` yields two
   distinct unknown values `μ₁ = E(5δ ⊕ χ)` and `μ₂ = E(9δ ⊕ ϖ)` rather than a single shared
   constant `μ`. Consequently, actual `Tag_OTR` evaluation does not generally have period `12δ ⊕ τ`
   (`counterexample_otrPaperFbActual_period_12`); its exact period is `12δ ⊕ μ₁ ⊕ μ₂ ⊕ τ`
   (`otrPaperFbActual_periodic`), while the simplified Eq. (13) expression with shared `μ` has
   period `12δ ⊕ τ` (`otrPaperFbEq13_periodic`). With the coupled `otrSimonFunGt4` /
   `otrSimonFunFour`, a single Simon execution already recovers `12δ` directly without needing `f_b`.
4. **Section 3, ciphertext forgery formulas (`main.tex:224`, `main.tex:234`)**: Because `5δ ⊕ 13δ ≠ 9δ`,
   the literal `13δ` shifts in lines 224 (`d > 4`) and 234 (`d = 4`, where the prose also writes
   `d > 4` and `d ≤ 4` for `d = 4` and `d < 4`) do not preserve the OTR tag
   (`counterexample_otrPaperForgeGt4`, `counterexample_otrPaperForgeFour`). Replacing `13δ` with
   `12δ` on all four leading blocks makes both forgeries universally valid for every cipher `E` and
   ciphertext `C` (`otrTagFromCipher_otrForgeGt4`, `otrTagFromCipher_otrForgeFour`), and strictly
   distinct (`C' ≠ C`) whenever the first two pairs are not already `12δ`-swapped (`otrForgeGt4_ne`,
   `otrForgeFour_ne`).
5. **Section 4, Eqs. (17)–(19) and line 294 (`main.tex:248-262`, `main.tex:294`)**: In `𝔽₂ⁿ`
   arithmetic, the OTR tag mask `3 L* ⊕ L` with `L* = (2^(⌈d/2⌉ + 1) ⊕ 1) L` evaluates to
   `14 L = (α³ + α² + α) L` for `d = 2` and `26 L = (α⁴ + α³ + α) L` for `d = 4` (giving difference
   `14 L ⊕ 26 L = 20 L`), whereas Eq. (18) writes `16 L` (matching integer evaluation `3(4+1)+1 = 16`,
   giving `16 L ⊕ 26 L = 10 L`; see `counterexample_prostOTR_tagMask_two_ne_16`), and line 294
   prints the exponent `⌈d/2⌉ - 1` instead of `⌈d/2⌉ + 1`. Because Stage 1 works for any two
   distinct tag masks, `prostFc_periodic`, `prostRecoverL_correct`, and
   `prostOTR_quantum_universal_forgery` are formalized for arbitrary distinct mask indices
   `(idx₂, idx₄)` with `gfCoeff α (idx₂ ^^^ idx₄) ≠ 0`, specializing directly to both `(16, 26)`
   (`prostFc_eq20_periodic`) and `(14, 26)` (`prostFc_otr_periodic`).
6. **Section 5, Attack 2 success probability (`main.tex:368`)**: Attack 2 invokes Simon's algorithm
   twice (once on `f_c` to recover `L`, and once on `f_d` to recover `k₁`). Each call succeeds with
   probability at least `shiSuccessProb n c = 1 - 2^n * (0.6454)^(c*n)`, and the joint two-stage
   success probability is at least `(shiSuccessProb n c)^2 ≥ 1 - 2 * 2^n * (0.6454)^(c*n)`, which
   still satisfies `≥ 1 - 2^(-n) > 2^(-n/2)` for all `c ≥ 4` and `n ≥ 2`
   (`one_sub_two_pow_neg_le_shiSuccessProb_sq`, `christophAttackProb_lt_shiSuccessProb_sq`,
   `prostOTR_quantum_universal_forgery`).
