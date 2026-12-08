# Elementary Proofs of Congruences for POND and PEND Partitions (`arXiv:2308.09999`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Elementary Proofs of Congruences for POND and PEND Partitions*
- **Author(s)**: James A. Sellers
- **Copyright**: Copyright © 2023 James A. Sellers (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09999 (`arXiv:2308.09999v1`); Journal of Integer Sequences 27 (2024), Article 24.4.7
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete Lean 4 formalization of James A. Sellers, *Elementary Proofs of Congruences for POND and PEND Partitions* (`arXiv:2308.09999`, *Journal of Integer Sequences* 27 (2024), Article 24.4.7), proved under standard Lean axioms.

The formalization defines POND partitions (`IsPondPartition`, `pond` — partitions of weight `n` in which no odd part appears with multiplicity `1`, OEIS A265256) and PEND partitions (`IsPendPartition`, `pend` — partitions of weight `n` in which no even part appears with multiplicity `1`, OEIS A265254) directly on `Nat.Partition n`, bridges their ordinary generating series (`pondSeries`, `pendSeries`) to infinite $q$-Pochhammer products $f_r = (X^r; X^r)_\infty$ (`fSeries`, `invFSeries`), proves all preliminary $3$-dissections and theta identities over arbitrary commutative rings, and establishes all sporadic, internal, and infinite-family Ramanujan-like congruences for $\mathrm{pond}(n)$ and $\mathrm{pend}(n)$.

All declarations live inside `namespace Papers.arxiv_2308_09999` under [`Papers/arxiv_2308_09999/`](Papers/arxiv_2308_09999/).

## Module Map

| Module | Paper Section | Key Formalized Results |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2308_09999/Defs.lean) | Section 1 & Section 2 | `IsPondPartition`, `pond`, `IsPendPartition`, `pend`, `pondSeries`, `pendSeries`, `pondSeries_eq_genFun`, `pendSeries_eq_genFun`, `fSeries`, `invFSeries`, and Lemma 14 (`binthm_divisibility`, `fSeries_pow_eq_in_zmod`, `fSeries_three_mul_zmod3`, `invFSeries_three_mul_zmod3`). |
| [`CubeRootNorm.lean`](Papers/arxiv_2308_09999/CubeRootNorm.lean) | Section 2 (3-dissection infrastructure) | Cubic cyclotomic ring `CubeRootRing`, `cubeRootNorm`, norm laws `cubeRootNorm_fSeries_three_mul` and `cubeRootNorm_fSeries_not_dvd`, and 3-dissection inversion formula `dissect3_inv_mul_eq`. |
| [`ThetaIdentities.lean`](Papers/arxiv_2308_09999/ThetaIdentities.lean) | Section 2 (Lemma 13 & theta identities) | Bilateral theta series `thetaSeries`, bilinear parity-splitting `thetaSeries_mul_thetaSeries`, Weierstrass's three-term identity `weierstrass_three_term`, Jacobi triple product `thetaSeries_eq_jacobi_tprod`, Lemma 13 (`H_22_7_5_mul`, `H_22_7_5`), and companion identities `theta_aux_f4_over_f1_a`, `theta_aux_f4_over_f1_b`. |
| [`Dissections.lean`](Papers/arxiv_2308_09999/Dissections.lean) | Section 2 (Lemmas 7–12 & Remarks 1–2) | `f2_over_f1f4` (Lemma 7), `f1f2` (Lemma 8), `one_over_f1f2` (Lemma 9), `f2squared_over_f1` (Lemma 10), `f2_over_f1squared` (Lemma 11), `f2_over_f1squared_eq_overpartitionSeries` (Remark 1), `f4_over_f1` (Lemma 12), and `f4_over_f1_eq_pedSeries` (Remark 2). |
| [`Pond.lean`](Papers/arxiv_2308_09999/Pond.lean) | Section 1 & Section 3 (`sec:pond`) | Theorem 15 (`pond_genfn`, `coeff_pond_genfn`), exact 3-dissections Eqs. (3.1)–(3.3) (`pond_dissect_zero`, `pond_dissect_one`, `pond_dissect_two`), mod-3 dissections Eqs. (3.4)–(3.5) (`pond_dissect_3n2_mod3`, `pond_dissect_9n8_mod3`, `pond_dissect_27n17_mod3`, `f1_pow8_add_two_X_f4_pow8_zmod3`), Theorem 1 (`pond_mod2`, `pond_mod3`, `pond_mod4`, `pond_congs`), Theorem 3 (`pond_internal`), Theorem 5 (`dvd_pond_shift`, `pond_infinite_family_congs`), and concrete OEIS A265256 values `pond_zero` through `pond_four`. |
| [`Pend.lean`](Papers/arxiv_2308_09999/Pend.lean) | Section 1 & Section 4 (`sec:pend`) | Theorem 16 (`pend_genfn`, `coeff_pend_genfn`), mod-3 dissections Eqs. (4.1)–(4.3) (`pend_dissect_3n1_mod3`, `pend_dissect_9n1_mod3`, `pend_dissect_27n10_mod3`), Theorem 2 (`pend_cong`), Theorem 4 (`pend_internal`), Theorem 6 (`dvd_pend_shift`, `pend_infinite_family_congs`), and concrete OEIS A265254 values `pend_zero` through `pend_four`. |

## Source Correspondence

| Paper Item | LaTeX Label | Lean Declaration(s) |
|:--- |:--- |:--- |
| Definitions of POND / PEND partitions | Section 1 | `IsPondPartition`, `pond`, `IsPendPartition`, `pend`, `pondSeries`, `pendSeries` |
| Theorem 1 (Eqs. 1.1–1.3) | `thm:pond_congs`, `pond_mod2`, `pond_mod3`, `pond_mod4` | `pond_congs`, `pond_mod2`, `pond_mod3`, `pond_mod4` |
| Theorem 2 | `thm:pend_cong` | `pend_cong` |
| Theorem 3 | `thm:pond_internal` | `pond_internal` |
| Theorem 4 | `thm:pend_internal` | `pend_internal` |
| Theorem 5 | `thm:pond_infinite_family_congs` | `dvd_pond_shift`, `pond_infinite_family_congs` |
| Theorem 6 | `thm:pend_infinite_family_congs` | `dvd_pend_shift`, `pend_infinite_family_congs` |
| Lemma 7 | `f2_over_f1f4` | `f2_over_f1f4` |
| Lemma 8 | `f1f2` | `f1f2` |
| Lemma 9 | `1_over_f1f2` | `one_over_f1f2` |
| Lemma 10 | `f2squared_over_f1` | `f2squared_over_f1` |
| Lemma 11 | `f2_over_f1squared` | `f2_over_f1squared` |
| Remark 1 | Section 2 | `f2_over_f1squared_eq_overpartitionSeries` |
| Lemma 12 | `f4_over_f1` | `f4_over_f1` |
| Remark 2 | Section 2 | `f4_over_f1_eq_pedSeries` |
| Lemma 13 | `H_22.7.5` | `H_22_7_5_mul`, `H_22_7_5` |
| Lemma 14 | `lemma:binthm_divisibility` | `binthm_divisibility`, `fSeries_pow_eq_in_zmod` |
| Theorem 15 | `thm:pond_genfn` | `pond_genfn`, `coeff_pond_genfn` |
| Equations (3.1)–(3.3) | `pond3n0_genfn`–`pond3n2_genfn` | `pond_dissect_zero`, `pond_dissect_one`, `pond_dissect_two` |
| Equations (3.4)–(3.5) | `3n2_mod3`, `27n17_mod3` | `pond_dissect_3n2_mod3`, `pond_dissect_9n8_mod3`, `pond_dissect_27n17_mod3` |
| Theorem 16 | `thm:pend_genfn` | `pend_genfn`, `coeff_pend_genfn` |
| Equations (4.1)–(4.3) | `3n1_genfn`, `9n1_genfn`, `27n10_genfn` | `pend_dissect_3n1_mod3`, `pend_dissect_9n1_mod3`, `pend_dissect_27n10_mod3` |
| Low-weight witnesses | OEIS A265256 & A265254 | `pond_zero`..`pond_four` (`1, 0, 2, 1, 4`), `pend_zero`..`pend_four` (`1, 1, 1, 2, 3`) |
