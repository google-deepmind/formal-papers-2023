# Dynamic S-BOX using Chaotic Map for VPN Data Security (`arXiv:2310.05940`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical definitions, chaotic-map analysis, S-box
construction algorithms, cryptographic security theory, and concrete 8×8 S-box metric verification
from Kashif Ishaq, Khwaja Ahmad Hassan, and Yahya Tauqeer Bhatti,
*Dynamic S-BOX using Chaotic Map for VPN Data Security* (`arXiv:2310.05940`).

All declarations live in `namespace Papers.arxiv_2310_05940` and are proved strictly under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`, zero
`native_decide`, and zero external megatheorem axioms.

## Source & Attribution

- **Title**: *Dynamic S-BOX using Chaotic Map for VPN Data Security*
- **Author(s)**: Kashif Ishaq, Khwaja Ahmad Hassan, Yahya Tauqeer Bhatti
- **Copyright**: Copyright © 2023 Kashif Ishaq, Khwaja Ahmad Hassan, Yahya Tauqeer Bhatti (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.05940 (`arXiv:2310.05940v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Module Map

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2310_05940/` | Umbrella re-export module (`Papers.arxiv_2310_05940`) |
| `Papers/arxiv_2310_05940/ChaoticMaps.lean` | Section III.A (Equations 1–5): AHYB, logistic, and sine maps; branchwise derivatives; jump-discontinuity proofs; finite-time and asymptotic Lyapunov exponent theory |
| `Papers/arxiv_2310_05940/SBoxMetrics.lean` | Section IV general theory on `Cslib.BitString` / `Cslib.BooleanFunction`: Walsh-Hadamard spectrum, Nonlinearity (Eq. 6), Parseval bounds, Fixed Points, SAC, BIC-NL, Differential Uniformity / DP (Eq. 8), LP, and coordinate-permutation invariance |
| `Papers/arxiv_2310_05940/FastVerify.lean` | Pure-GMP SWAR kernel-verified engines (`allPow2`, `countPow2`, `sumPow2`, `packGrid8`, `getByte`, `packGrid12`, `swarFWHTMax`, `ddtRowMaxNat`) with soundness proofs under standard Lean axioms |
| `Papers/arxiv_2310_05940/Algorithms.lean` | Sections III.B, III.C, V.A: Algorithm 1 analysis and counterexample, Algorithm 2 hill-climbing invariants and literal-pseudocode no-op theorem, and Table 10 keyspace arithmetic |
| `Papers/arxiv_2310_05940/ProposedSBox.lean` | Exact verification of Tables 1–9 for the proposed 8×8 S-box (`proposedSBox` and `proposedSBoxColMajor`) and 128-bit SPN block-cipher instantiation via `Cslib.Crypto.SPN.spnNetworkEquiv` |

## Upstream Libraries Reused

- **`Cslib`**: `Cslib.BitString`, `Cslib.BooleanFunction` (`Cslib.Foundations.Data.BitString`).
- **`CslibFrontier`**:
  - `Cslib.BitString.equivFin`, `Cslib.BitString.add_self`, `Cslib.BitString.add_cancel_left`,
    `Cslib.BitString.add_cancel_right` (`CslibFrontier.Foundations.Data.BitString.Basic`);
  - `Cslib.parityOn`, `Cslib.parityOn_eq_sum`, `Cslib.card_filter_parityOn_eq`
    (`CslibFrontier.Foundations.Data.BitString.Parity`);
  - `Cslib.BitString.signVal`, `Cslib.BitString.signVal_xor`
    (`CslibFrontier.Foundations.Data.BitString.Sign`);
  - `Cslib.BitString.fourierCoeff`, `Cslib.BitString.chi`, `Cslib.BitString.fourierCoeff_signVal`,
    `Cslib.BitString.sum_fourierCoeff_sq_signVal`, `Cslib.BitString.fourierCoeff_comp_arrowCongr`
    (`CslibFrontier.Foundations.BooleanAnalysis.Fourier`);
  - `Cslib.BitString.influence`, `Cslib.BitString.influence_signVal`,
    `Cslib.BitString.influence_comp_arrowCongr`, `Cslib.BitString.influence_nonneg`,
    `Cslib.BitString.influence_signVal_le_one`
    (`CslibFrontier.Foundations.BooleanAnalysis.Influence`);
  - `Cslib.Crypto.SPN.SPNState`, `Cslib.Crypto.SPN.spnNetworkEquiv`,
    `Cslib.Crypto.SPN.bijective_spnNetworkEquiv`
    (`CslibFrontier.Crypto.Protocols.Cipher.FeistelNetworks`).
- **`Mathlib`**: real calculus (`HasDerivAt`, `HasDerivWithinAt`, `deriv`), special functions
  (`Real.rpow`, `Real.log`, `Real.sin`, `Real.cos`), Hamming distance (`hammingDist`), integer
  floor/fractional part (`Int.floor`, `Int.fract`), and bitwise arithmetic (`Nat.testBit`,
  `Nat.xor`).

## Source-to-Lean Correspondence

| Paper Item (`paper.md`) | Lean Declaration (`Papers.arxiv_2310_05940.*`) |
| :--- | :--- |
| Eq. (1) AHYB chaotic map (`paper.md:134-145`) | `ahybMap`, `ahybWrappedMap`, `ahybWrappedMap_mem_Ico`, `ahybMap_neg_of_three_le` |
| Eq. (2) Logistic map & bifurcation (`paper.md:154-160`) | `logisticMap`, `hasDerivAt_logisticMap`, `logisticMap_mapsTo_Icc`, `abs_deriv_logisticMap_fixedPoint_lt_one_iff`, `logisticMap_four_sin_sq` |
| Eq. (3) Sine map (`paper.md:161-167`) | `sineMap`, `hasDerivAt_sineMap`, `abs_sineMap_le`, `sineMap_mapsTo_Icc`, `sineMap_half` |
| Eq. (4) Lyapunov exponent (`paper.md:176-179`) | `lyapunovPartialSum`, `HasLyapunovExponent`, `lyapunovPartialSum_eq_log_abs_deriv_iterate`, `log_le_lyapunovPartialSum_of_le_abs_deriv`, `log_two_lt_lyapunovPartialSum_ahyb`, `ahyb_expanding_orbit_witness`, `hasLyapunovExponent_logisticMap_four_fixedPoint`, `hasLyapunovExponent_sineMap_zero` |
| Eq. (5) AHYB derivative (`paper.md:182-184`) | `ahybDeriv`, `hasDerivAt_ahybMap_low`, `hasDerivAt_ahybMap_mid`, `hasDerivAt_ahybMap_high`, `hasDerivWithinAt_ahybMap_three_halves`, `hasDerivWithinAt_ahybMap_three`, `not_differentiableAt_ahybMap_three_halves`, `not_differentiableAt_ahybMap_three`, `two_lt_abs_ahybDeriv_low`, `four_lt_abs_ahybDeriv_high`, `ahybDeriv_mid_bounds` |
| Algorithm 1 (`paper.md:186-213`) | `alg1BranchMap`, `alg1StepX`, `alg1SBox`, `ahybMap_lt_alg1BranchMap_of_three_le`, `not_bijective_alg1SBox_witness` |
| Algorithm 2 (`paper.md:214-248`) | `swapAt`, `alg2HillStep`, `alg2HillRun`, `alg2HillRun_bijective`, `score_le_alg2HillRun`, `score_lt_alg2HillRun_of_exists`, `alg2_literal_index_eq`, `alg2_literal_noop` |
| Section I SPN block cipher (`paper.md:17-18`) | `proposedSBox_bijective`, `proposedSBoxPerm`, `proposedSPNNetwork`, `proposedSPNNetwork_bijective` |
| Eq. (6), Tables 3–4 Nonlinearity (`paper.md:99, 276-291`) | `nonlinearity`, `nonlinearityNat`, `nonlinearityNat_le_affine_hammingDist`, `exists_affine_hammingDist_eq_nonlinearityNat`, `nonlinearityNat_le_120`, `nonlinearityNat_le_118_of_balanced`, `proposedSBox_component_nonlinearity`, `proposedSBox_nonlinearity_summary`, `proposedSBox_component_balanced_and_le_118` |
| Section IV.B Fixed points (`paper.md:293-295`) | `HasNoFixedPoints`, `HasNoOppositeFixedPoints`, `proposedSBox_hasNoFixedPoints`, `proposedSBox_hasNoOppositeFixedPoints`, `proposedSBoxColMajor_fixedPoint_iff` |
| Tables 1, 5 SAC (`paper.md:45, 303-317`) | `sacEntry`, `sacAverage`, `sacOffset`, `sacEntry_comp_perm`, `sacAverage_comp_perm`, `proposedSBoxColMajor_sacEntry`, `proposedSBox_sac_summary` |
| Tables 6–7 Initial & Final S-Boxes (`paper.md:327-371`) | `table6InitialSBox`, `table7FinalSBox`, `table6_eq_table7`, `proposedSBox`, `proposedSBoxColMajor`, `proposedSBoxColMajor_eq_comp_nibbleSwap` |
| Eq. (8), Tables 2, 9 DU & DP (`paper.md:72, 381-385, 409-429`) | `ddtEntry`, `ddtRowMax`, `differentialUniformity`, `differentialProb`, `even_ddtEntry`, `two_le_differentialUniformity`, `proposedSBoxColMajor_ddtRowMax_eq_table9`, `table9_last_entry`, `proposedSBox_differential_summary` |
| Tables 1, 8 BIC-NL (`paper.md:45, 389-405`) | `bicNLEntry`, `bicNLEntryNat`, `bicNLAverage`, `proposedSBox_bicNLEntry`, `proposedSBox_bicNLAverage` |
| Table 2 Linear approximation prob. (`paper.md:72`) | `linearBias`, `maxLinearWalsh`, `linearApproxProb`, `linearBias_eq_natAbs_walshCoeff_div`, `proposedSBox_linearApproxProb_summary` |
| Section V.A & Table 10 KeySpace (`paper.md:436-458`) | `table10KeySpaceProduct`, `table10KeySpaceProduct_eq`, `table10KeySpaceProduct_ne_claimed`, `keyspace_binary_brackets`, `table10_paramB_integer_count`, `corrected_keyspace_gt_two_pow_292` |

## Formalization Notes

1. **Piecewise branch endpoints and range of Equation (1) / Equation (5) (`paper.md:134-145, 182-184`, `arXiv:2310.05940`)**:
   - Equation (5) writes closed left endpoints $1.5 \le X_n < 3.0$ and $3.0 \le X_n < 4.0$ for
     $F'(X_n)$. For all $0 < A < 2$, Equation (1) has strict jump discontinuities at $x = 3/2$
     and $x = 3$, so it is neither continuous nor two-sided differentiable there
     (`not_continuousAt_ahybMap_three_halves`, `not_differentiableAt_ahybMap_three_halves`,
     `not_continuousAt_ahybMap_three`, `not_differentiableAt_ahybMap_three`). On the three open
     subintervals $(0, 3/2)$, $(3/2, 3)$, and $(3, 4)$, `ahybMap A` has exact two-sided derivative
     `ahybDeriv A x` (`hasDerivAt_ahybMap_low`, `hasDerivAt_ahybMap_mid`,
     `hasDerivAt_ahybMap_high`), and at $x = 3/2$ and $x = 3$ the formula holds as a right-hand
     derivative (`hasDerivWithinAt_ahybMap_three_halves`, `hasDerivWithinAt_ahybMap_three`).
   - On $[3, 4)$ with $A < 2$, raw Equation (1) takes strictly negative values
     (`ahybMap_neg_of_three_le`) and relies on modular wrapping (`ahybWrappedMap`,
     `ahybWrappedMap_mem_Ico`) to stay inside $[0, 4)$.
   - Similarly, Equation (3)'s sine map $S_\beta(x) = \beta \sin(\pi x)$ maps $[0, 1]$ into
     $[0, 1]$ for $\beta \in [0, 1]$ (`sineMap_mapsTo_Icc`), whereas for $\beta > 1$ (within the
     range $[0, 4]$ noted at `paper.md:167`) it leaves $[0, 1]$ at $x = 1/2$ (`sineMap_half`).
2. **Algorithm 1 third branch and duplicate rejection (`paper.md:186-213`, `arXiv:2310.05940`)**:
   - Line 207 of Algorithm 1 writes `X ← (A - X)` rather than Equation (1)'s `X * (A - X)`; for
     all $A < 2$ and $x \ge 3$ the two values strictly differ
     (`ahybMap_lt_alg1BranchMap_of_three_le`).
   - Algorithm 1 populates `S[Loc] ← V` without checking for duplicate values or orbit collapse to
     $0$; at valid input parameters $A = 1 \in (0, 2)$, $B = 2{,}000{,}000 \in (10^6, 10^9)$,
     $X = 1 \in (0, 4)$, every output entry is $0$ (`not_bijective_alg1SBox_witness`).
3. **Algorithm 2 index computation and Table 6 = Table 7 (`paper.md:214-248, 327-371`, `arXiv:2310.05940`)**:
   - Lines 230–234 of Algorithm 2 compute `I ← MOD(Round(X, 0), 256)`, update
     `X ← Abs(MOD(X, 256.0))`, compute `Y`, and then compute `J ← MOD(Round(X, 0), 256)` using `X`
     again instead of `Y`. Because rounding shifts equivariantly by multiples of $256$, we prove
     `I = J` identically for all $X \ge 0$ (`alg2_literal_index_eq`), so the literal pseudocode
     performs only self-swaps and returns the initial S-box unchanged (`alg2_literal_noop`). This
     matches the printed tables in `paper.md`, where Table 6 and Table 7 are entry-for-entry
     identical (`table6_eq_table7`).
   - When `J` is instead drawn from an arbitrary independent schedule (the intended swap
     hill-climber), we prove bijectivity preservation (`alg2HillRun_bijective`), non-decreasing
     score monotonicity (`score_le_alg2HillRun`), and strict improvement whenever an improving swap
     occurs (`score_lt_alg2HillRun_of_exists`).
4. **Row-major vs. column-major indexing of Table 7 (`paper.md:293-371, 409-429`, `arXiv:2310.05940`)**:
   - Under standard row-major indexing (`proposedSBox`: $S[16 r + c] = \mathrm{Table7}[r][c]$),
     the S-box is bijective with zero fixed points (`proposedSBox_hasNoFixedPoints`) and zero
     opposite fixed points (`proposedSBox_hasNoOppositeFixedPoints`), matching Section IV.B.
   - Under column-major indexing (`proposedSBoxColMajor`: $S_{\mathrm{col}}[16 c + r] =
     \mathrm{Table7}[r][c] = S(\mathrm{nibbleSwap}(x))$), the SAC dependency matrix matches all 64
     entries of Table 5 in exact row order (`proposedSBoxColMajor_sacEntry`) and the DDT row maxima
     for $\Delta x = 1, \dots, 255$ match all 255 nonzero entries of Table 9 in exact order
     (`proposedSBoxColMajor_ddtRowMax_eq_table9`), while $S_{\mathrm{col}}$ has the unique fixed
     point $205$ at row 13, col 12 (`proposedSBoxColMajor_fixedPoint_iff`).
   - Because `nibbleSwap` is a coordinate permutation on `Fin 8`, our general invariance theorems
     prove that `proposedSBox` and `proposedSBoxColMajor` share identical component nonlinearities
     (`[110, 110, 108, 110, 110, 110, 108, 110]`, average $219/2 = 109.5$), BIC-NL matrix (all 64
     entries of Table 8, average $1451/14 \approx 103.6429$), SAC average ($2051/4096 =
     0.500732421875$) and SAC offset ($3/4096 = 0.000732421875$), differential uniformity
     ($\mathrm{DU} = 10$, $\mathrm{DP} = 5/128 = 0.0390625$), and linear approximation probability
     ($\mathrm{LP} = 17/128 = 0.1328125$).
5. **Minor numerical and typographical clarifications (`paper.md:317, 385, 436-458`, `arXiv:2310.05940`)**:
   - Section IV.C prose (`paper.md:317`) writes `SAC Offset = 0.007`, whereas Table 1 (`paper.md:45`)
     correctly reports `0.0007` (exact value $3/4096 = 0.000732421875$, `proposedSBox_sac_summary`).
   - Section IV.D prose (`paper.md:385`) writes "DU value of 0.039", referring to the differential
     approximation probability $\mathrm{DP} = 10/256 = 5/128 = 0.0390625$ (Table 2: `0.0391`),
     whereas $\mathrm{DU} = 10$ (`proposedSBox_differential_summary`).
   - Section V.A (`paper.md:440`) writes $6 \cdot 10^{81} \sim 2^{272}$ for the product of the seven
     factors in Table 10 (`paper.md:446-458`), whereas their exact product is $8 \cdot 10^{81}$
     (`table10KeySpaceProduct_eq`, `table10KeySpaceProduct_ne_claimed`) with
     $6 \cdot 10^{81} < 2^{272} < 8 \cdot 10^{81} < 2^{273}$ (`keyspace_binary_brackets`). Moreover,
     row `B` ($10^6 < B < 10^9$) contains $998{,}999{,}999$ integers rather than $10^3$
     (`table10_paramB_integer_count`), yielding a keyspace exceeding $2^{292}$
     (`corrected_keyspace_gt_two_pow_292`).
6. **Scope**: Hardware timing simulations on Windows 8 (Section V prose) and comparative benchmark
   numbers cited from external papers (Section II and comparison rows of Tables 1–3) are empirical
   or external survey figures and are not formalized.
