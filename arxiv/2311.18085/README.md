# Formalization of `arXiv:2311.18085`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Shubham Gandhi, Om Khare, Mihika Dravid, Mihika Sanghvi,
Sunil Mane, Aadesh Gajaralwar, and Saloni Gandhi, *Leveraging a Randomized Key Matrix to Enhance
the Security of Symmetric Substitution Ciphers* (`arXiv:2311.18085`).

All formalized definitions and theorems are verified under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s and zero megatheorem axioms, building on
`Mathlib`, `Cslib`, and `CslibFrontier`. Because the source preprint is primarily an applied
cryptography paper whose nine illustration figures (`Images/*.png`) are absent from the staged TeX
archive and whose Sections IV-C, IV-D, and IV-H report empirical benchmarks (laptop timing graphs,
empirical character histograms, and BERT experiments), this formalization covers the paper's
mathematical specification (§3), encryption/decryption correctness and information-theoretic
security analysis (§3–§4.4), keyspace combinatorics (§4.5, Table 1), Kasiski periodicity and
numerical verification (§4.6), and Shannon entropy analysis (§4.7, Eq. 2).

## Source & Attribution

- **Title**: *Leveraging a Randomized Key Matrix to Enhance the Security of Symmetric Substitution Ciphers*
- **Author(s)**: Shubham Gandhi, Om Khare, Mihika Dravid, Mihika Sanghvi, Sunil Mane, Aadesh Gajaralwar, Saloni Gandhi
- **Copyright**: Copyright © 2023 the authors (source TeX footer also carries `978-1-6654-5305-9/22/$31.00 © 2023 IEEE`; arXiv distribution licensed under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2311.18085 (`arXiv:2311.18085v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

- [`Papers/arxiv_2311_18085/`](Papers/arxiv_2311_18085/): top-level umbrella module re-exporting
  all paper modules inside `namespace Papers.arxiv_2311_18085`.
- [`Papers/arxiv_2311_18085/Defs.lean`](Papers/arxiv_2311_18085/Defs.lean): `KeyMatrix`, `RowKey`, `keyIdentifier`,
  `substBlock`, `encryptBlocks`, `encryptList`, `encryptAlphabet`, `recoverRowKey`, `decodeBlock`,
  `decryptBlocksOption`, `decryptBlocksTotal`, `decryptList`, `decryptListFromKeyId`,
  `decryptAlphabet`, `cyclicKeyMatrix`, and the `95 × 94` `asciiKeyMatrix`.
- [`Papers/arxiv_2311_18085/CipherCorrectness.lean`](Papers/arxiv_2311_18085/CipherCorrectness.lean): key-identifier
  injectivity and recovery, block/list/alphabet round-trip invertibility, `Cslib.Crypto.Cipher` and
  `Cslib.Crypto.Protocols.PerfectSecrecy.EncScheme` bridges, equality-pattern leakage and Shannon
  keyspace lower bounds, the exact perfect-secrecy dichotomy (`L ≤ 1`) for `cyclicKeyMatrix`, and
  the `95 × 94` intended-domain witness `asciiKeyMatrix_nonvacuity_witness`.
- [`Papers/arxiv_2311_18085/KeySpace.lean`](Papers/arxiv_2311_18085/KeySpace.lean): keyspace carriers and cardinalities for
  Caesar (`25`), Playfair (`25!`), and RKM across ordered, variable-length, distinct-row, and
  unordered models, Table 1 comparison hierarchy, the exact `k ≥ 13` Playfair threshold, and the
  Table 1 `10⁶` magnitude discrepancy theorem.
- [`Papers/arxiv_2311_18085/KasiskiEntropy.lean`](Papers/arxiv_2311_18085/KasiskiEntropy.lean): `listGcd`,
  `distancesFromFirst`, aligned-block Kasiski divisibility, exact §4.6 numerical verification and
  constructive single-character counterexample on `asciiKeyMatrix`, and Shannon entropy analysis
  via `Cslib.Probability.PMF.entropy` (Eq. 2), including entropy preservation under fixed-key block
  encryption, maximum uniform block entropy `k * log₂ r` under random keys, and rigorous bounds on
  the 94- and 95-character ASCII entropy ceilings around the §4.7 empirical value `6.495`.

## Upstream Libraries Reused

- `Cslib.Crypto.Protocols.PerfectSecrecy.EncScheme` and
  `EncScheme.perfectlySecret_keySpace_ge` (`Cslib.Crypto.Protocols.PerfectSecrecy.Basic`)
- `Cslib.Crypto.Protocols.PerfectSecrecy.EncScheme.ciphertextDist_ofPure` and
  `ciphertextIndist_ofPure_uniformOfFintype_of_existsUnique`
  (`CslibFrontier.Crypto.Protocols.PerfectSecrecy.Characterization`)
- `Cslib.Crypto.Cipher` and `Cipher.Correct` (`CslibFrontier.Crypto.Computational.Encryption.Cipher`)
- `Cslib.Probability.PMF.uniformOfFintype` (`Cslib.Probability.PMF`)
- `Cslib.Probability.PMF.entropy`, `entropy_nonneg`, `entropy_le_log_card`, `entropy_uniform`, and
  `entropy_map_of_injective` (`CslibFrontier.Probability.Entropy`)
- `Matrix`, `Equiv.Perm`, `ZMod`, `Finset.powersetCard`, `Nat.descFactorial`, `Real.logb` (`Mathlib`)

## Formalization Notes

1. **Missing figure assets and general key-matrix specification (§3.1–§3.4, `main.tex:166-205`):**
   The staged source `main.tex` refers to nine external PNG figures (`Images/table.png`,
   `Images/key.png`, `Images/finalenc2.png`, `Images/decrypt.png`, `Images/e_speed.png`,
   `Images/d_speed.png`, `Images/Freq_analysis.png`, `Images/kai.png`, `Images/entropy.png`) that
   are not included in the staged archive. In particular, §3.1 (`main.tex:169`) describes the
   `95 × 94` key matrix as having a constant first row, sequentially populated subsequent rows, and
   unique initial-character row identifiers without writing out the entry formula in text. Rather
   than hardcoding an undocumented entry table, `Papers.arxiv_2311_18085.KeyMatrix` captures the
   exact invariants stated in prose (unique row identifiers and pairwise distinct row entries), and
   `asciiKeyMatrix` (`cyclicKeyMatrix 95 94`) supplies a concrete `95 × 94` intended-domain witness.

2. **Table 1 keyspace magnitude (`main.tex:245-264`, Table 1):**
   Table 1 reports keyspaces of `25` (Caesar), `1.55 × 10²⁵` (Playfair, matching
   `25! = 15,511,210,043,330,985,984,000,000`), and `4.40 × 10²⁵` (Randomized Key Matrix), without
   writing an explicit formula for the third entry. For ordered 16-row keys drawn from 95 rows, the
   exact keyspace is `95¹⁶ = 44,012,666,865,176,569,775,543,212,890,625 ≈ 4.401 × 10³¹`
   (`rkmKeySpace_95_16_exact`, `rkmKeySpace_95_16_bounds`), which shares the reported mantissa
   `4.40` while exceeding `4.40 × 10²⁵` by at least a factor of `10⁶`
   (`rkmKeySpace_95_16_exceeds_table1_by_million`). In addition, `rkmKeySpace_gt_playfair_iff`
   establishes that `95ᵏ > 25!` holds if and only if `k ≥ 13`, while at the §4.2 evaluation length
   `k = 8` (`main.tex:213`) one has `95⁸ < 25!` (`rkmKeySpace_95_8_lt_playfair`), and unordered row
   selection up to length 16 also remains below `25!` (`rkmUnorderedKeySpace_95_16_lt_playfair`).

3. **Block equality leakage, single-character Kasiski behavior, and perfect secrecy (§3.2–§3.4,
   §4.4, §4.6):**
   Under a fixed key of length `k > 0`, `substBlock` is injective (`substBlock_injective`) and
   repeated plaintext symbols produce identical `k`-character ciphertext blocks at offsets spaced by
   multiples of `k` (`encryptBlocks_eq_iff`, `encryptList_repeated_char_block_distance`,
   `kasiski_aligned_blocks_gcd_dvd`). Consequently, for `cyclicKeyMatrix` with `2 ≤ c ≤ r`,
   information-theoretic perfect secrecy holds if and only if `L ≤ 1`
   (`cyclicKeyMatrix_perfectlySecret_iff`), and Shannon's keyspace lower bound independently rules
   out perfect secrecy at the paper's `95 × 94` parameters (`k ≤ 16`) for every `L ≥ 17`
   (`asciiKeyMatrix_not_perfectlySecret_of_length_ge_17`). By contrast, single-character occurrences
   inside `k`-character blocks can fall at arbitrary residues modulo `k`, yielding GCD `1 ≠ 6` as
   verified both on the paper's §4.6 trace (`paperKasiskiGcd_eq_one`) and constructively on
   `asciiKeyMatrix` (`asciiKeyMatrix_singleChar_kasiski_gcd_one`).

4. **Empirical evaluations outside formal scope (§4.3–§4.4, §4.8):**
   Computational speed benchmarks on a 2.80 GHz CPU (`Eq. (1)`, `main.tex:229-233`), empirical
   frequency histograms (§4.4), and BERT training experiments on 1,000 plaintext–ciphertext pairs
   (§4.8) are experimental observations and are not formalized as Lean theorems.
