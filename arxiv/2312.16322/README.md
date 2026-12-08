# Blockchain-Envisioned Post-Quantum Secure Sanitizable Signature for Audit Logs Management

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of `arXiv:2312.16322` (*Blockchain-Envisioned Post-Quantum Secure Sanitizable Signature for Audit Logs Management* by Vikas Srivastava, Paresh Baidya, Sihem Mesnager, Debasish Roy, and Sumit Kumar Debnath).

Every formalizable mathematical definition, protocol construction, correctness statement, security proof (Theorems 1–5, including the underlying Brzuska et al. 2009 accountability-implies-unforgeability reduction), and efficiency count in `main.tex` is proved completely without `sorry`, strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), building directly on `Mathlib` and `CslibFrontier` (`Cslib`).

## Source & Attribution

- **Title**: *Blockchain-Envisioned Post-Quantum Secure Sanitizable Signature for Audit Logs Management*
- **Author(s)**: Vikas Srivastava, Paresh Baidya, Sihem Mesnager, Debasish Roy, Sumit Kumar Debnath
- **Copyright**: Copyright © 2023 Vikas Srivastava, Paresh Baidya, Sihem Mesnager, Debasish Roy, Sumit Kumar Debnath (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.16322 (`arXiv:2312.16322v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Module Map

All declarations live in `namespace Papers.arxiv_2312_16322` under `Papers/arxiv_2312_16322/`:

1. **`Papers/arxiv_2312_16322/Multivariate.lean`**:
   - Definition 1 (`main.tex:118-120`): the Multivariate Quadratic (`MQ`) problem (`MQSystem`, `MQSystem.IsSolution`), bridged to `Cslib.MultivariateQuadraticMap.ofMatrices`.
   - Section 2.1 (`main.tex:101-112`): generic multivariate trapdoor key pairs (`MultivariateKeyPair` with `P = S₁ ∘ F ∘ S₂`, `sign`, `verify`), correctness (`verify_sign`), quadratic degree preservation under affine transformations (`publicMap_eq_eval_publicSystem`), and exact reduction of signature verification to solving the shifted `MQ` system (`verify_eq_true_iff_mqSolution`).
   - Section 6 / Table 1 (`main.tex:467-490`): inhomogeneous degree-`≤ 2` monomial counts (`card_degreeLeTwoMonomials`), public-key and signature field-element counts (`publicKey_fieldElement_count`, `signature_fieldElement_count`, `privateKey_linear_fieldElement_count`), and the `GF(16)` (`Cslib.Crypto.UOV.F16`) UOV parameter specialization (`uov_f16_instantiation_counts`).
   - Non-vacuity witness over `GF(16)`: `triangularQuadraticWitness`, `triangularQuadraticWitness_nonvacuous`.
2. **`Papers/arxiv_2312_16322/SanitizableDefs.lean`**:
   - Section 2.3 & Section 3 admissibility abstraction (`main.tex:124-285`): `Origin`, `AdmSystem` (with concrete non-degenerate polynomial-time bitmask witness `bitMaskAdmSystem` / `bitMaskAdmSystem_nondegenerate`), and `SanitizableSignatureScheme` (six algorithms with strict uniform polynomial-time certificates matching `Cslib.Crypto.WordSignatureScheme`).
   - Definitions 2–5 and Figures 1–5 (`main.tex:155-267`): `Unforgeable` / `unforgeabilityGame`, `Immutable` / `immutabilityGame`, `Private` / `privacyGame` / `privacyBitGame`, `SignerAccountable` / `signerAccGame`, and `SanitizerAccountable` / `sanitizerAccGame`.
3. **`Papers/arxiv_2312_16322/MulSAN.lean`**:
   - Section 3 Protocol 1 (`main.tex:289-350`): domain-separated encodings `encFixedMsg` (`0 || msg_fix || AD || pk_sanit`) and `encFullMsg` (`1 || msg || pk_sanit || pk_sign`), the `Mul-SAN` construction (`mulSANPair S_sign S_sanit A` and single-scheme `mulSAN S A := mulSANPair S S A`) with strict uniform PPT / polynomial-time certificates.
   - Remark 1 (`main.tex:353-354`): signing, sanitization, and judge correctness (`mulSANPair_verify_sign`, `mulSANPair_verify_sanitize`, `mulSANPair_judge_sanitize`, `mulSAN_verify_sign`, `mulSAN_verify_sanitize`) plus the multivariate hash-and-sign realization (`mvMulSANVerify`, `mvMulSAN_correctness`) and end-to-end non-vacuity witness (`mulSAN_inhabited_witness`).
4. **`Papers/arxiv_2312_16322/Privacy.lean`**:
   - Theorem 2 (`main.tex:391-395`): exact distributional identity of `LoRSanit` for challenge bits `b = false` and `b = true` (`eval_lorSanitOracle_mulSANPair_eq`), zero guessing advantage for arbitrary adversaries (`guessingAdvantage_privacyGame_mulSANPair_eq_zero`), and computational privacy (`theorem_2_mulSANPair_privacy`, `theorem_2_mulSAN_privacy`).
   - Compiling witnesses for the formalization notes (`not_negligible_privacyGame_succProbability`, `mvSanitize_fails_of_fixed_ne`).
5. **`Papers/arxiv_2312_16322/Immutability.lean`**:
   - Theorem 1 (`main.tex:359-388`): shared `Mul-SAN.Signature` oracle simulator (`mulSANSignSimHandler`, `eval_run_mulSANSignSimHandler`), strict oracle-PPT reduction `immutabilityForger`, concrete advantage bound `succProbability_immutabilityGame_le`, and `theorem_1_mulSANPair_immutable` / `theorem_1_mulSAN_immutable`.
6. **`Papers/arxiv_2312_16322/Accountability.lean`**:
   - Theorem 3 (`thm:sanacc`, `main.tex:397-427`): strict oracle-PPT reduction `sanitizerAccForger` reusing `mulSANSignSimHandler`, advantage bound `succProbability_sanitizerAccGame_le`, and `theorem_3_mulSANPair_sanitizerAccountable` / `theorem_3_mulSAN_sanitizerAccountable`.
   - Theorem 4 (`thm:signacc`, `main.tex:430-436`): `Mul-SAN.Sanitization` oracle simulator `mulSANSanitSimHandler`, strict oracle-PPT reduction `signerAccForger`, advantage bound `succProbability_signerAccGame_le`, and `theorem_4_mulSANPair_signerAccountable` / `theorem_4_mulSAN_signerAccountable`.
7. **`Papers/arxiv_2312_16322/Unforgeability.lean`**:
   - Brzuska et al. (2009) implication (`main.tex:442`): `unforgeToSanitAcc`, `unforgeToSignerAcc`, concrete bound `succProbability_unforgeabilityGame_le`, and general theorem `SanitizableSignatureScheme.unforgeable_of_accountable` proving that signer accountability plus sanitizer accountability implies unforgeability for every sanitizable signature scheme.
   - Theorem 5 (`main.tex:437-443`): `theorem_5_mulSANPair_unforgeable` and `theorem_5_mulSAN_unforgeable`.

## Upstream Libraries Reused

- **`CslibFrontier` / `Cslib`**: `Cslib.Crypto.WordSignatureScheme`, `Cslib.Crypto.WordSignatureScheme.EUFCMA`, `Cslib.Crypto.Game.Indistinguishable`, `Cslib.Crypto.Game.succProbability`, `Cslib.Crypto.Game.guessingAdvantage`, `Cslib.Crypto.Negligible`, `Cslib.IsOraclePPT`, `Cslib.IsOraclePPTOn`, `Cslib.ProbOracleComp.run_interpret_map_state`, `Cslib.MultivariateQuadraticMap`, and `Cslib.Crypto.UOV.F16`.
- **`Mathlib`**: `MvPolynomial`, `AffineEquiv`, `Sym2`, `Fintype.card`, `PMF`, and `ENNReal`/`NNReal` measure/summation lemmas.

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration(s) | Notes |
| :--- | :--- | :--- |
| Sec 2.1 (`main.tex:101-112`) | `MultivariateKeyPair`, `verify_sign`, `publicMap_eq_eval_publicSystem`, `verify_eq_true_iff_mqSolution` | Generic `P = S₁ ∘ F ∘ S₂` signature scheme and `MQ` verification equivalence |
| Def 1 (`main.tex:118-120`) | `MQSystem`, `MQSystem.eval`, `MQSystem.IsSolution`, `MQSystem.ofMatrices` | Multivariate Quadratic (`MQ`) problem, bridged to `Cslib.MultivariateQuadraticMap` |
| Sec 2.3 & Sec 3 (`main.tex:124-141, 271-285`) | `Origin`, `AdmSystem`, `bitMaskAdmSystem`, `SanitizableSignatureScheme` | Six-algorithm sanitizable signature scheme with strict uniform PPT certificates |
| Def 2 / Fig 4 (`main.tex:210-231`) | `SanitizableSignatureScheme.unforgeabilityGame`, `Unforgeable` | Existential unforgeability against chosen-message and sanitization queries |
| Def 3 / Fig 3 (`main.tex:191-201, 236-238`) | `SanitizableSignatureScheme.immutabilityGame`, `Immutable` | Immutability against malicious sanitizers modifying fixed message parts |
| Def 4 / Fig 5 (`main.tex:244-261`) | `SanitizableSignatureScheme.privacyGame`, `Private` | Indistinguishability advantage `|Pr[EXP-Privacy = 1] - 1/2|`; see Formalization Notes |
| Def 5 / Figs 1–2 (`main.tex:155-183, 265-267`) | `SanitizableSignatureScheme.signerAccGame`, `SignerAccountable`, `sanitizerAccGame`, `SanitizerAccountable` | Signer and sanitizer accountability games |
| Protocol 1 (`main.tex:292-350`) | `encFixedMsg`, `encFullMsg`, `mulSANPair`, `mulSAN`, `mvMulSANVerify` | `Mul-SAN` construction from arbitrary `WordSignatureScheme` + `AdmSystem` |
| Remark 1 (`main.tex:353-354`) | `mulSANPair_verify_sign`, `mulSANPair_verify_sanitize`, `mulSAN_verify_sign`, `mulSAN_verify_sanitize`, `mvMulSAN_correctness` | Signing, sanitization, and judge correctness |
| Theorem 1 (`main.tex:359-388`) | `theorem_1_mulSANPair_immutable`, `theorem_1_mulSAN_immutable` | Immutability from `S_sign.EUFCMA` via `immutabilityForger` |
| Theorem 2 (`main.tex:391-395`) | `guessingAdvantage_privacyGame_mulSANPair_eq_zero`, `theorem_2_mulSANPair_privacy`, `theorem_2_mulSAN_privacy` | Perfect (`0` advantage) and computational privacy of `Mul-SAN` |
| Theorem 3 (`thm:sanacc`, `main.tex:397-427`) | `theorem_3_mulSANPair_sanitizerAccountable`, `theorem_3_mulSAN_sanitizerAccountable` | Sanitizer accountability from `S_sign.EUFCMA` via `sanitizerAccForger` |
| Theorem 4 (`thm:signacc`, `main.tex:430-436`) | `theorem_4_mulSANPair_signerAccountable`, `theorem_4_mulSAN_signerAccountable` | Signer accountability from `S_sanit.EUFCMA` via `signerAccForger` |
| Brzuska et al. 2009 (`main.tex:442`) | `SanitizableSignatureScheme.unforgeable_of_accountable` | General reduction: signer + sanitizer accountability implies unforgeability |
| Theorem 5 (`main.tex:437-443`) | `theorem_5_mulSANPair_unforgeable`, `theorem_5_mulSAN_unforgeable` | Unforgeability of `Mul-SAN` from Theorems 3 and 4 |
| Sec 6 / Table 1 (`main.tex:467-490`) | `card_degreeLeTwoMonomials`, `publicKey_fieldElement_count`, `signature_fieldElement_count`, `privateKey_linear_fieldElement_count`, `uov_f16_instantiation_counts` | Public-key, private-key, signature sizes and `GF(16)` UOV instantiation counts |

## Formalization Notes

During formalization of `arXiv:2312.16322` (`main.tex`), two literal wording discrepancies in the preprint were resolved to match the standard Brzuska et al. (PKC 2009) framework used by the paper's own proofs, and each is accompanied by a compiling Lean witness proved under standard Lean axioms:

1. **Definition 4 (`main.tex:244-246`, `arXiv:2312.16322`) — Privacy winning probability vs. indistinguishability advantage**:
   The text of Definition 4 states that *"the success probability of $\mathcal{G}$ in the security game [Figure 5] is negligible"*. In the uniform-bit `EXP-Privacy` experiment (`b ← {0, 1}`, return `b = a`), however, any adversary that ignores its oracle and outputs a fixed bit (`constFalsePrivacyAdversary`) wins with probability exactly `1 / 2` for every sanitizable signature scheme, which is non-negligible. This is formalized in `Papers.arxiv_2312_16322.not_negligible_privacyGame_succProbability`. As noted in the paper's proof of Theorem 2 (`main.tex:394`), the intended Brzuska et al. (2009) privacy condition is that the guessing advantage $|\Pr[\text{EXP-Privacy} = 1] - 1/2|$ is negligible (`Game.guessingAdvantage`, formalized in `SanitizableSignatureScheme.Private`), under which Theorem 2 holds with advantage identically `0` (`guessingAdvantage_privacyGame_mulSANPair_eq_zero`, `theorem_2_mulSAN_privacy`).

2. **Section 3 (`main.tex:284`, `arXiv:2312.16322`) — Admissible modification fixed-part invariance**:
   Line 284 writes $\mathrm{FIXED}_{\mathrm{AD}}(\mathrm{msg}') \neq \mathrm{FIXED}_{\mathrm{AD}}(\mathrm{msg})$ for admissible modifications $\mathrm{msg}' = \mathrm{MODIFY}(\mathrm{msg})$, whereas the Brzuska et al. (2009) fixed-part convention requires equality $\mathrm{FIXED}_{\mathrm{AD}}(\mathrm{msg}') = \mathrm{FIXED}_{\mathrm{AD}}(\mathrm{msg})$ so that the untouched signer signature $\sigma_1$ on $(0 \parallel \mathrm{msg}_{\mathrm{fix}} \parallel \mathrm{AD} \parallel \mathrm{pk}_{\mathrm{sanit}})$ continues to verify on $\mathrm{msg}'$. Under the literal inequality and any collision-free hash function, the sanitized fixed-part check fails (`Papers.arxiv_2312_16322.mvSanitize_fails_of_fixed_ne`). Remark 1 (`main.tex:353`), Theorem 1's proof (`main.tex:383`), and Theorem 2 (`main.tex:394`) all use the standard equality characterization (`AdmSystem.fixed_applyMod` and `AdmSystem.exists_adm_of_fixed_eq`).

Minor typographical conventions in the preprint were likewise aligned with the paper's proofs without changing the mathematical claims: the six-algorithm interface follows Section 3 (`main.tex:287`, omitting the optional `Proof` algorithm mentioned in passing at `main.tex:124`); Figure 1 (`main.tex:159`), Figure 2 (`main.tex:179`), and Figure 4 (`main.tex:217`) use the intended oracle keys and `Judge = Sig` check matching the proofs at `main.tex:419, 434`; and the `Mul-SAN.Verification` step (`main.tex:335-338`) checks `msg` directly without requiring an unused `MODIFY` input.

## Scope Notes

- Section 5 (`main.tex:446-463`) describes a blockchain-envisioned system architecture for audit-log storage rather than mathematical theorems; its cryptographic security guarantees are precisely Theorems 1–5 formalized above.
- Table 1 (`main.tex:467-490`) records algebraic field-element counts for `Mul-SAN` (formalized in `Multivariate.lean`) alongside descriptive comparison entries from cited prior schemes.
