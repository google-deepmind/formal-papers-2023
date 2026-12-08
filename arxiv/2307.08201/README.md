# Reducing Trust in Automated Certificate Authorities via Proofs-of-Authentication

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, cryptographic constructions, and security
arguments from Zachary Newman, *Reducing Trust in Automated Certificate Authorities via
Proofs-of-Authentication* (`arXiv:2307.08201`). All proofs are verified unconditionally under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on top of `Mathlib`, `Cslib`,
and `CslibFrontier`.

## Source & Attribution

- **Title**: *Reducing Trust in Automated Certificate Authorities via Proofs-of-Authentication*
- **Author(s)**: Zachary Newman
- **Copyright**: Copyright © 2023 Zachary Newman (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08201 (`arXiv:2307.08201v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Structure

All declarations live inside `namespace Papers.arxiv_2307_08201` and are exported via
`Papers/arxiv_2307_08201/`:

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2307_08201/GuillouQuisquater.lean` | Single-round and `k`-fold parallel Guillou–Quisquater (GQ) identification Sigma protocol on `(ZMod N)ˣ`, Bézout witness extraction and polynomial-time realization `gqExtractNat`, perfect special HVZK, commitment min-entropy, `1 / e` and `1 / e ^ k` knowledge soundness bounds, and `λ / lg(e)` repetition amplification. |
| `Papers/arxiv_2307_08201/Models.lean` | Appendix A abstract OIDC and automated CA security games (`Complete`, `Unforgeable`, `ReplayProtected`), the insecure bearer-token strawman CA analysis, the self-signed certificate transplant attack, and JWK Ledger adjacent-entry timestamp resolution and prefix consistency. |
| `Papers/arxiv_2307_08201/GQProofOfAuth.lean` | Concrete RSA-signed OIDC model (`RSADesc`), Fiat–Shamir `k`-fold parallel GQ Proof-of-Authentication CA in the random-oracle model, proofs of completeness, forking-lemma unforgeability, exact and adaptive pre-query replay protection, and asymptotic `Negligible` security theorems. |
| `Papers/arxiv_2307_08201/SecurityAnalysis.lean` | Section 5 multi-CA proof-of-authentication audience (`aud`) replay separation and party-compromise matrix theorems (Table 1). |
| `Papers/arxiv_2307_08201/Witnesses.lean` | Concrete non-degenerate multi-modulus RSA (`N = 55`, `N = 85`, `e = 3`), GQ extraction, multi-CA audience separation, asymptotic `k(λ) = λ` family, strawman, and JWK Ledger joint-satisfiability witnesses. |

## Source Correspondence (`arXiv:2307.08201`)

| Source location (`main.tex`) | Mathematical concept / claim | Lean declaration(s) in `Papers.arxiv_2307_08201` |
| :--- | :--- | :--- |
| §4.1 (`main.tex:396-400`, `495`) | Insecure strawman CA: complete & unforgeable, but fails replay protection | `strawmanCA`, `strawmanCA_complete`, `strawmanCA_unforgeability_le_oidcForge`, `strawmanCA_replay_succProbability_eq_one`, `strawmanCA_not_replayProtected` |
| §4.1 (`main.tex:419-422`) | Guillou–Quisquater PoK of RSA signature (`1 / e` soundness, `k ≥ λ / lg(e)` parallel repetitions) | `gqRelation`, `gqSigma`, `gqSigma_complete`, `gqSigma_specialSoundness`, `gqSigma_specialHVZK`, `gqExtractNat_eq_gqExtract_val`, `computableInPolyTime_gqExtractNat`, `gqSigma_directAttack_le`, `gqParallel`, `gqParallel_directAttack_le`, `two_pow_le_pow_of_log_le`, `negligible_gqParallel_soundness_error` |
| §4.1 (`main.tex:424-427`) | Self-signed certificate transplant attack (why a CA is still required) | `selfSignedTransplantGame`, `selfSignedTransplant_succProbability_eq_one` |
| §4.3 (`main.tex:451-469`) | JWK Ledger adjacent-entry timestamp resolution & log prefix consistency | `JWKLedger`, `JWKLedger.jwkLedger_adjacentBracket_unique`, `JWKLedger.jwkLedger_adjacentBracket_is_latest`, `JWKLedger.jwkLedger_closedBracket_cases`, `JWKLedger.jwkLedger_prefix_preserves_bracket` |
| §5 Table 1 (`main.tex:506-544`) | Compromise of IdP, CA (token replay), and CA + JWK Ledger + Witnesses | `compromisedIdP_forges_caCert_prob_one`, `compromisedCA_replays_oidcToken_prob_one`, `compromisedCAAndLedger_forges_prob_one` |
| §5 (`main.tex:564-568`) | Cross-CA proof-of-authentication replay rejected by `aud` check | `gqCA_crossCAReplay_rejected_with_aud`, `gqCA_crossCAReplay_succeeds_without_aud` |
| Appendix A (`main.tex:673-766`) | Formal OIDC & automated CA models; completeness, unforgeability, and replay-protection games | `OIDCScheme`, `CAScheme`, `CAScheme.Complete`, `CAScheme.Unforgeable`, `CAScheme.ReplayProtected` |
| Appendix A (`main.tex:770`) | Completeness of the GQ Proof-of-Authentication CA | `gqCA_complete` |
| Appendix A (`main.tex:772-776`) | Unforgeability of the GQ Proof-of-Authentication CA via PoK extraction & RSA/OIDC unforgeability | `gqUnforgeExtractor`, `gqCA_unforgeability_le`, `gqCA_unforgeable_asymptotic` |
| Appendix A (`main.tex:778-787`) | Replay protection of the GQ Proof-of-Authentication CA via GQ zero-knowledge | `gqReplaySimulator`, `gqCA_replay_eq_oidcTargetForge`, `gqCA_adaptiveReplay_le`, `gqCA_replayProtected_asymptotic`, `gqCA_adaptiveReplayProtected_asymptotic` |

## Upstream Libraries Reused

- `Cslib.Crypto.Negligible` and `CslibFrontier.Crypto.Negligible.Basic` (`Negligible`, `negligible_geometric`, `not_negligible_const`, `Negligible.polynomiallyBounded_mul`, `Negligible.sqrt`).
- `CslibFrontier.Crypto.Computational.RSATrapdoor` (`RSADesc`, `RSAPublicKey`, `rsa_pow_mul_modEq`, `rsaEval_bijective_units`).
- `CslibFrontier.Crypto.Protocols.SigmaProtocol.{Basic,Composition,Identification,ForkingReduction}` (`SigmaProtocol`, `Complete`, `SpecialSoundness`, `SpecialHVZK`, `parallelRepetition`, `succProbability_directAttack_le`, `ForkingReduction.toReal_le_add_sqrt_fork_of_le`, `ForkingReduction.exists_of_mem_support_fork`).
- `CslibFrontier.Crypto.Protocols.Signature.RandomOracle` (`ROMSignature.oracle`, `ForgerSpec`, `hashCost`) and `CslibFrontier.Languages.Probabilistic.{Forking,QueryCount,Simulation,Sum,RandomOracle.Programming}`.
- `CslibFrontier.Computability.Machines.Turing.MultiTape.Complexity.PolyTime.Nat.{Gcd,PowMod}` (`BinaryGcd.modInv`, `powMod`, `ComputableInPolyTime.binary_modInv'`, `computableInPolyTime_powMod`).

## Formalization Notes

- **Scope boundary**: The proof-of-concept Go implementation for Sigstore Fulcio and Cosign (§6, `main.tex:570-584`) and systems/related-work discussion (§7, `main.tex:585-645`) are software engineering artifacts outside mathematical formalization scope. Similarly, the alternative constant-round CRS batching optimization cited from Boneh–Bünz–Fisch under the adaptive root assumption (`main.tex:422`) is noted as related work; this formalization proves the paper's primary `k`-fold parallel Guillou–Quisquater construction unconditionally under standard Lean axioms.
- **Replay-protection simulator formulation (Appendix A, `main.tex:778-787`)**: In the informal replay-protection proof sketch, `main.tex:783-786` describes an adversary `A'` that simulates GQ signatures, while `main.tex:784` briefly writes "issues a certificate using a signed token requested from the OIDC signing oracle." As Section 5 (`main.tex:496`) clarifies, replay protection holds because the simulator produces valid GQ transcripts *without* seeing the underlying RSA signature. In `gqReplaySimulator` and `gqCA_replay_eq_oidcTargetForge`, the reduction receives only `pk_idp`, generates the unsigned JWT body locally, runs the perfect special-HVZK simulator `parallelSimulate (gqSimulate N e) k`, programs the random oracle at `hashPoint (body, t)`, and signs the simulated certificate with a freshly generated `sk_ca`—making zero OIDC signing queries and yielding an exact distributional equality with the real replay-protection game.
- **Random-oracle binding and concrete vs. asymptotic bounds**: In the Fiat–Shamir GQ construction (`GQProofOfAuth.lean`), the random oracle is queried at an injective embedding `hashPoint (body, t)` of both the JWT header+body and the commitment tuple `t`, ensuring that a successful Bellare–Neven fork yields two distinct accepting challenges for the *same* JWT body and commitment tuple. Both concrete finite-parameter reductions (`gqCA_unforgeability_le`, `gqCA_replay_eq_oidcTargetForge`, `gqCA_adaptiveReplay_le`) and asymptotic `Negligible` consequences (`gqCA_unforgeable_asymptotic`, `gqCA_replayProtected_asymptotic`, `gqCA_adaptiveReplayProtected_asymptotic`) are proved, together with deterministic polynomial-time computability of the natural-number Bézout extractor (`computableInPolyTime_gqExtractNat`).
- **JWK Ledger timestamp bracketing (`main.tex:466-468`)**: Both half-open bracketing (`t_i ≤ t < t_{i+1}`, which uniquely identifies the active key set at `t` in `jwkLedger_adjacentBracket_unique`) and non-strict closed bracketing (`t_i ≤ t ≤ t_{i+1}`, which is unique away from exact key-rotation timestamps and allows only the two adjacent entries at an exact rotation instant in `jwkLedger_closedBracket_cases`) are formalized.
