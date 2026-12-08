# Formalization of *Assessment of cryptographic approaches for a quantum-resistant Galileo OSNMA* (`arXiv:2312.11080`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Assessment of cryptographic approaches for a quantum-resistant Galileo OSNMA* by Javier Junquera-Sánchez, Carlos Hernando-Ramiro, Óscar Gamallo-Palomares, and José-Antonio Gómez-Sánchez (`arXiv:2312.11080`, published in *NAVIGATION: Journal of the Institute of Navigation*, Jun 2024, 71(2), DOI `10.33012/navi.648`).

## Scope & Overview

The source manuscript is a prose cryptographic assessment of Galileo Open Service Navigation Message Authentication (OSNMA) against post-quantum threats and contains no formal LaTeX theorem environments. This package formalizes, entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorem axioms, the manuscript's explicit quantitative framing model, Appendix A ICD bit-budget formulas, post-quantum size feasibility and `BID`-extension conclusions (Research Questions 1 and 2), cryptographic agility counts, hybrid Merkle-tree / TESLA / truncated-MAC protocol architecture and attack analyses, and Grover/BBBV quantum search bounds.

Where NIST post-quantum standards, hash/MAC primitives, Merkle trees, and Grover's algorithm are already formalized upstream in `Cslib` and `CslibFrontier`, all bit-length characterizations and security reductions are derived directly from those canonical upstream definitions inside `namespace Papers.arxiv_2312_11080`.

## Source & Attribution

- **Title**: *Assessment of cryptographic approaches for a quantum-resistant Galileo OSNMA*
- **Author(s)**: Javier Junquera-Sánchez, Carlos Hernando-Ramiro, Óscar Gamallo-Palomares, José-Antonio Gómez-Sánchez
- **Copyright**: Copyright © 2023 Javier Junquera-Sánchez, Carlos Hernando-Ramiro, Óscar Gamallo-Palomares, José-Antonio Gómez-Sánchez (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.11080 (`arXiv:2312.11080v2`); DOI: https://doi.org/10.33012/navi.648
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- `Papers/arxiv_2312_11080/`: top-level re-export module for `Papers.arxiv_2312_11080`.
- `Papers/arxiv_2312_11080/Framing.lean`: Galileo I/NAV subframe timing and bit budgets (§2.1, Tables 1–2), parameterized `DsmFraming` model and ceiling-division equivalence, Appendix A Table 6 ICD formulas ($l_{DP}$, $l_{DK}$, $n_t$), exact maximum public-key and signature capacities, and reserved `NPKT`/`KS`/`TS` code-point counts (§2.3, §5, §6).
- `Papers/arxiv_2312_11080/PqcFeasibility.lean`: upstream-derived Table 4 bit lengths for ML-DSA-44 (Dilithium2), SLH-DSA-128s (SPHINCS+-SHAKE-128s), and Falcon-512; current-OSNMA positive witnesses for ECDSA P-256 and P-521; RQ1 impossibility theorem for all NIST PQC DSA finalists and XMSS/LMS; RQ2 minimum `BID`-width optimality (`b = 7` for Falcon-512 under a fixed 120-bit HKROOT frame); and compiling witnesses for the arithmetic discrepancies noted below.
- `Papers/arxiv_2312_11080/ProtocolSecurity.lean`: 16-leaf 1024-bit Merkle-tree authentication and collision reduction (§2.2, §4.1, §4.3, §5), TESLA reverse hash-chain verification and collision reduction (§2.2, §4.1, §4.3), four-stage OSNMA verification with concrete SHA-256 / HMAC-SHA256 non-vacuity, public-key compromise forgery (§5, §6), offline post-disclosure forgery (§6.1, §7), truncated-tag uniform brute-force probability (§4.3, §6.1), and Grover/BBBV quantum search upper and lower bounds justifying key-length doubling (§1, §6.1).

## Source-to-Lean Correspondence

| Source location (`main.tex`) | Mathematical content | Lean declaration(s) (`Papers.arxiv_2312_11080.*`) |
| :--- | :--- | :--- |
| §2.1 (L279–281), Tables 1–2 (L341–391) | I/NAV subframe budget (`15 × 40 = 600 = 120 + 480` bits; `30s` subframe, `720s` frame) | `osnmaBits_per_subframe`, `hkroot_add_mack_eq_subframe`, `seconds_per_subframe`, `seconds_per_frame`, `osnmaFraming` |
| §2.3 (L339–354), §6.3 (L612) | Parameterized DSM framing, `Nat.ceil` block count, capacity iff characterizations | `DsmFraming`, `DsmFraming.blocksNeeded_eq_ceil`, `DsmFraming.fits_iff_blocksNeeded_le`, `DsmFraming.fits_iff_dsmLength_le` |
| Appendix A Table 6 (L667–668) | DSM-PKR length $1352 \le l_{DP} \le 1664$ and max key capacity `624` (`1648` without Merkle path) | `dsmPkrLength`, `dsmPkrLength_eq_ceil`, `dsmPkrLength_bounds`, `dsmPkrLength_endpoints`, `dsmPkr_fits_iff`, `dsmPkr_fits_without_merkle_iff` |
| Appendix A Table 6 (L670–673) | DSM-KROOT length $728 \le l_{DK} \le 1456$ and max signature capacity `1304` at $l_K = 256$ | `dsmKrootLength`, `dsmKrootLength_eq_ceil`, `dsmKrootLength_bounds`, `dsmKrootLength_endpoints`, `dsmKroot_fits_iff`, `dsmKroot_fits_256_iff` |
| Appendix A Table 6 (L675) | MACK tag count $4 \le n_t \le 10$ for $96 \le l_K \le 256$, $20 \le l_T \le 40$ | `mackTagCount`, `mackTagCount_eq_floor`, `mackTagCount_bounds`, `mackTagCount_endpoints` |
| §2.3 (L359, L368–369), §5 (L552), §6 (L574) | Cryptographic agility reserved code points (`13` `NPKT`, `7` `KS`, `11` `TS`) | `card_npktReserved`, `card_ksReserved`, `card_tsReserved` |
| §4.2 Table 4 (L501–512) | Upstream-derived PQC bit lengths: Dilithium2, SPHINCS+-128s, Falcon-512 | `mldsa44_publicKey_bits`, `mldsa44_signature_bits_formula`, `slhdsa128s_publicKey_bits`, `slhdsa128s_signature_bits`, `falcon512_publicKey_bits` |
| §4.2 (L497), §6.2–6.3 (L596–624), Tables 4–5 | ECDSA P-256/P-521 feasibility; RQ1 impossibility for all NIST PQC finalists & XMSS/LMS | `ecdsaP256_fitsCurrentOsnma`, `ecdsaP521_fitsCurrentOsnma`, `sphincs128s_fitsPkr`, `falcon512_not_fitsPkrNoMerkle`, `no_nist_pqc_fits_current_osnma`, `falcon512_minimizes_pqc_sizes` |
| §6.3 (L626–628) | RQ2 optimal `BID` bit-width extension under a fixed 120-bit HKROOT frame (`b = 7` for Falcon-512, `b = 6` signature-only, `b = 8` Dilithium2, `b = 10` SPHINCS+) | `extendedOsnmaFraming`, `falcon512_min_bid_bits`, `falcon512_sig_only_min_bid_bits`, `dilithium2_and_sphincs_min_bid_bits` |
| §2.2 (L314), §4.1 (L461, L471), §4.3 (L533), §5 (L546) | 16-leaf OSNMA Merkle tree (`1024`-bit path), honest verification, collision extraction, position binding | `osnmaMerkleDepth`, `osnma_merklePath_total_bits`, `osnma_merkle_honest_verify`, `osnma_merkle_forgery_gives_collision`, `osnma_merkle_position_binding` |
| §2.2 (L303–305), §4.1 (L473–475), §4.3 (L527–529) | TESLA reverse hash-chain forward verification, transitivity, preimage & collision reductions | `teslaKey`, `teslaRoot`, `teslaKey_step`, `teslaKey_forward_verify`, `teslaKey_verify_root`, `teslaKey_verify_root_via_earlier`, `tesla_preimage_of_future_key`, `tesla_chain_collision_of_distinct_verified` |
| §4.3 (L519–535), §5 (L546), §6 (L576), §6.1 (L588), §7 (L647) | Full OSNMA verification, SHA-256 / HMAC-SHA256 witness, PKC-compromise forgery, offline post-disclosure forgery | `OsnmaCryptoScheme`, `OsnmaBroadcast`, `OsnmaCryptoScheme.osnma_honest_verify`, `osnma_sha256_hmac_nonvacuity`, `OsnmaCryptoScheme.pkc_compromise_forges_osnma`, `OsnmaCryptoScheme.disclosed_tesla_key_forges_offline` |
| §1 (L205), §4.3 (L525), §6.1 (L582, L584), §7 (L648) | Uniform truncated-tag brute-force probability (`2^20` vs `2^40`), Grover upper bound & BBBV lower bound for doubled key lengths | `uniformTag_hit_prob`, `uniformTag_finset_hit_prob`, `exhaustive_tag_search_guaranteed`, `osnma_tag_search_space_comparison`, `grover_symmetric_key_search`, `quantum_search_key_doubling_lower_bound`, `osnma_256bit_key_quantum_lower_bound` |

## Upstream Libraries Used

- `Cslib.Probability.PMF` (`Cslib.Probability.PMF.uniformOfFintype`, `uniformOfFintype_apply`)
- `CslibFrontier.Crypto.Computational.MLDSA.FIPS204` (`encodePublic`, `length_encodePublic`, `digestBytes`, `Level.mlDSA44`, `Params.mldsa44`)
- `CslibFrontier.Crypto.Primitives.SLHDSA.Parameters` & `WOTS.Digits` (`SecurityBytes.bytes16`, `ParameterShape.small`, `totalHeight_eq_layers_mul_xmssHeight`, `WOTS.len`)
- `CslibFrontier.Crypto.Computational.Falcon.Verification` (`Falcon.VerificationParams.falcon512`)
- `CslibFrontier.Crypto.Computational.MerkleTree.Binding` (`merkleVerify`, `merkleRoot`, `merklePath`, `merkleVerify_merklePath_of_clog_eq`, `isCollision_of_merkleVerify_merklePath`, `merklePositionBinding_of_hashFamily`)
- `CslibFrontier.Crypto.Primitives.Hash.SHA2` & `HMAC` (`SHA2.sha256`, `SHA2.sha256Bytes`, `HMAC.hmacSHA256`)
- `CslibFrontier.Computability.QueryComplexity.Quantum.Grover` & `Search` (`grover_success`, `card_sub_two_le`)

## Formalization Notes

Several intermediate numerical calculations in `arXiv:2312.11080` differ slightly from the exact values implied by the paper's own ICD framing equations in Table 1 and Appendix A Table 6, while leaving the paper's qualitative conclusions unchanged. Each discrepancy is witnessed by a compiling theorem under standard Lean axioms in `Papers/arxiv_2312_11080/PqcFeasibility.lean`:

1. **DSM-PKR available bit budget (§6.3 Use Case 1, `main.tex:L618`)**: From `16` DSM blocks of `104` bits (`1664` bits total), subtracting `16` bits of metadata leaves `1648` bits (rather than `1632`), and subtracting the `1024`-bit Merkle authentication path leaves `624` bits (`39` bits per block, rather than `608` bits or `32` bits per block; note `608 / 16 = 38`). Transmitting a `7176`-bit Falcon-512 public key with `1040`-bit overhead in `104`-bit blocks requires `⌈8216 / 104⌉ = 79` blocks (or `69` blocks without overhead), rather than `71` blocks. Witness: `note_dsmPkr_arithmetic_discrepancy`.
2. **DSM-KROOT available bit budget (§6.3 Use Case 2, `main.tex:L622`)**: Subtracting `104` bits of metadata and a `256`-bit TESLA root key from `1664` bits leaves `1304` bits for the digital signature `DS` (the printed figure `1727` exceeds the `1664`-bit total capacity of `16` blocks). Carrying a `5328`-bit Falcon-512 signature with `360` bits of metadata and `KROOT` in `104`-bit blocks requires `⌈5688 / 104⌉ = 55` blocks rather than `67`. Witness: `note_dsmKroot_arithmetic_discrepancy`.
3. **Extended `BID` bit accounting and transmission duration (§6.3, `main.tex:L626`)**: Enlarging `BID` from `4` to `7` bits requires `3` additional bits (rather than `4`). Subtracting those `3` bits from each `104`-bit DSM block leaves `101` bits per block and `2^7 × 101 = 12928` bits of capacity (whereas `13312 = 128 × 104` keeps the block payload unreduced); nevertheless, `b = 7` remains the exact minimum `BID` width accommodating Falcon-512 (`falcon512_min_bid_bits`). Furthermore, because one HKROOT block is transmitted per `30`-second subframe (rather than per `2`-second page), `79` blocks take `2370` seconds (`71 × 2 = 142` seconds uses the page duration). Witness: `note_bid_extension_discrepancy`.
4. **MACK tag-count floor versus nearest-integer rounding (Appendix A Table 6, `main.tex:L675`)**: Table 6 prints $4 \le \lfloor (480 - l_K) / (l_T + 16) \rceil \le 10$ with mixed floor/ceiling delimiters. At the valid endpoint $l_K = 96, l_T = 20$, the exact ratio is $384 / 36 = 32 / 3$, whose floor is `10` (satisfying `≤ 10`) whereas nearest-integer rounding gives `11 > 10`. We formalize `mackTagCount` using integer floor division as specified by the OSNMA ICD and witness the rounding discrepancy in `note_table6_rounding_counterexample`.
5. **Table 3 key-length bound and §5 signature ratio (`main.tex:L486, L564, L671`)**: Table 3 lists $l_K \le 512$ bits, which exceeds the `480`-bit MACK message size (Table 6 restricts $96 \le l_K \le 256$). In §5 (`main.tex:L564`), the comparison stating SPHINCS+ signatures are roughly `238` times larger than ECDSA P-256 signatures reflects `62848 / 264 ≈ 238.06` (dividing by the `264`-bit P-256 public-key size), whereas the signature-to-signature ratio is `62848 / 512 = 491 / 4 = 122.75`. Witness: `note_table3_and_ratio_discrepancies`.
