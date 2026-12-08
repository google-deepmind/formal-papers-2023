# Formalization of Igor S. Sergeev, *An explicit finite $B_k$-sequence*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

* **Title**: *An explicit finite $B_k$-sequence*
* **Author**: Igor S. Sergeev (`isserg@gmail.com`)
* **Copyright**: Copyright © 2023 Igor S. Sergeev (retained under the Creative Commons Attribution 4.0 International license; no separate copyright banner appears inside the preprint TeX source beyond authorship and arXiv submission metadata)
* **Source**: [arXiv:2304.03988](https://arxiv.org/abs/2304.03988) (`arXiv:2304.03988v1`, 2023-04-08 preprint, `math.CO`, `main.tex`)
* **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), canonical URL `https://creativecommons.org/licenses/by/4.0/` ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
* **Disclaimer of Warranties**: The source work and this formalization are provided on an "AS IS" basis without warranties or conditions of any kind (see Section 5 of `https://creativecommons.org/licenses/by/4.0/legalcode`).
* **Modifications & Adaptation Notice**: These Lean 4 modules, umbrella module `Papers/arxiv_2304_03988/`, and `README.md` are an AI-generated adapted work translating and formalizing the mathematical definitions, statements, and proofs of the source preprint into Lean 4.
* **Non-Endorsement Notice**: No endorsement by, sponsorship by, or affiliation with Igor S. Sergeev or any copyright holder is implied.

## Formalization Notes

None.

## Scope & Standing Conventions

* **Namespace & Carriers**: Every declaration resides strictly inside `namespace Papers.arxiv_2304_03988` and is stated on canonical `Mathlib` / `TauCeti` / `PaperLib` carriers (`Set.IsAddSidonOfOrder`, `Set.IsMulSidonOfOrder`, `Set.IsAddSidon`, `ZMod`, `Finset`, `TauCeti.ZMod.unitsTwoPowEquiv`, `Turing.FinTM2` / `Computability.ComputableInPolyTime`, `Computability.evalBits`, `Computability.normBits`, `Computability.encodeBinaryNatList`) with zero `sorry`s and concrete intended-domain witnesses.
* **Coverage**: All formalizable mathematical definitions, examples, classical constructions, main construction $H[n, k]$, density bounds, polynomial-time explicitness bounds, and concluding notes from the compiled source (`arXiv:2304.03988v1`, before `\end{document}`) are formalized.
* **Base-$2$ Logarithm**: Throughout the source preprint (`r = 1 + \lceil k \log p_n \rceil` and `2^{r-2} < p_n^k < (2 n \log (n + 2))^k`), `\log` denotes the base-$2$ logarithm (`Real.logb 2`, matching `1 + Nat.clog 2 (p_n^k)`).
* **Parameter Ranges**: Bose–Chowla $D[q, k]$ (`BoseChowla.lean`) requires extension degree `2 ≤ k`; Sergeev's construction `H[n, k]` (`SergeevConstruction.lean`) achieves cardinality `n` and strict modulus bounds for `1 ≤ k` (and `1 ≤ n`).

## Section-to-Module Mapping

All declarations below are in `namespace Papers.arxiv_2304_03988`.

| Source Section | Module | Main Formalized Results |
| :--- | :--- | :--- |
| **Abstract & Introduction** | [`BkSequence.lean`](Papers/arxiv_2304_03988/BkSequence.lean) | Multiset characterization `isAddSidonOfOrder_one_iff_multiset_eq`, homomorphism transfer & `ZMod` lifting (`isAddSidonOfOrder_of_zmod_natCast_lt`), packing bound `card_add_sub_one_choose_le_of_isAddSidonOfOrder_zmod`, and exponential example `expBkFinset` / `intExpBkFinset` (`{k, k^2, ..., k^n}`). |
| **History (Bose–Chowla, Bose, Alekseev–Ruzsa)** | [`BoseChowla.lean`](Papers/arxiv_2304_03988/BoseChowla.lean) | Bose–Chowla (1962) `boseChowlaFinset` (`D[q, k]`) & `exists_boseChowla_sidonOfOrder` / `_of_isPrimePow`, Bose (1942) `bose_sidon_of_boseChowla` & `exists_bose_sidon` / `_of_isPrimePow`, and Alekseev (1981) / Ruzsa (1993) `alekseevRuzsaFinset` & `exists_alekseevRuzsa_sidon`. |
| **History (Singer)** | [`Singer.lean`](Papers/arxiv_2304_03988/Singer.lean) | Singer (1938) trace-zero Sidon set `singerFinset` of cardinality `q + 1` in `ZMod (q ^ 2 + q + 1)` (`card_singerFinset`, `isAddSidon_singerFinset`, `exists_singer_sidon`, `exists_singer_sidon_of_isPrimePow`). |
| **Construction ($\mathbb{Z}^*_{2^r}$ Structure)** | [`TwoPowUnits.lean`](Papers/arxiv_2304_03988/TwoPowUnits.lean) | Odd-residue unit characterization (`isUnit_zmod_two_pow_iff_odd`), direct-product decomposition of `(ZMod (2 ^ r))ˣ`, unique `(-1)^j * 5^h` representation (`existsUnique_sign_pow_five_of_three_le`, `existsUnique_sign_pow_five_of_odd`), and order-`2` generator `five_pow_two_pow_sub_three` (`5 ^ (2 ^ (r - 3)) = 2 ^ (r - 1) + 1`). |
| **Construction (Binary Discrete Log)** | [`DiscreteLog.lean`](Papers/arxiv_2304_03988/DiscreteLog.lean) | Sequential binary Pohlig–Hellman discrete logarithm `twoPowDLog5Steps` in `ZMod (2 ^ r)` (`twoPowDLog5Steps_eq_some_iff`, `twoPowDLog5Steps_or_neg_eq_some_twoPowUnitLog5`) and `O(r^2)` operation bound (`twoPowDLog5OpCount_le`). |
| **Construction ($H[n, k]$)** | [`SergeevConstruction.lean`](Papers/arxiv_2304_03988/SergeevConstruction.lean) | `sergeevBitLen`, `sergeevTerm`, `sergeevZModFinset`, `sergeevFinset`, `intSergeevFinset`, cardinality `n`, $B_k[1]$-property via unique prime factorization, and concrete witnesses at `(2, 2)` and `(3, 2)`. |
| **Construction (Density & Asymptotics)** | [`DensityBounds.lean`](Papers/arxiv_2304_03988/DensityBounds.lean) | Chebyshev prime bound `nth_prime_lt_two_mul_logb`, double inequality `sergeevModulus_lt_pow_lt` (`2^{r-2} < p_n^k < (2 n \log_2 (n + 2))^k`), and $n^{k + o(k)}$ density `sergeev_density_asymptotic` / `intSergeev_density_asymptotic`. |
| **Explicitness (Binary Encoding)** | [`BinaryEncoding.lean`](Papers/arxiv_2304_03988/BinaryEncoding.lean) | Bridges for canonical `PaperLib` prefix-free binary encoding `Computability.encodeBinaryNatList`, `Computability.evalBits`, and `Computability.normBits` (`length_encodeBinaryNatList`, `evalBits_normBits`), plus `Turing.FinTM2` polynomial-time fixed-width `r`-bit `toBits`. |
| **Explicitness (Bit Modular Arithmetic)** | [`PolyTimeBitArith.lean`](Papers/arxiv_2304_03988/PolyTimeBitArith.lean) | Polynomial-time `r`-bit modular addition `bitsAddMod`, negation `bitsNegMod`, multiplication `bitsMulMod`, repeated squaring `bitsSqPowMod`, and equality `bitsModEq`. |
| **Explicitness (Sieve of Eratosthenes)** | [`PolyTimeSieve.lean`](Papers/arxiv_2304_03988/PolyTimeSieve.lean) | Polynomial-time Sieve of Eratosthenes `eratosthenesSieve` (`eratosthenesSieve_getD_eq_prime`, `computableInPolyTime_eratosthenesSieve`) and odd-prime extraction `nthOddPrimeSieve`. |
| **Explicitness (Binary Discrete Log)** | [`PolyTimeDLog.lean`](Papers/arxiv_2304_03988/PolyTimeDLog.lean) | Polynomial-time `r`-bit inverse of `5` (`bitsInvFive`), binary Pohlig–Hellman discrete log `bitsDLog5`, and raw sequence builder `sergeevRawList` (`computableInPolyTime_sergeevRawList`). |
| **Explicitness (Equivalence & Binary Size)** | [`Explicitness.lean`](Papers/arxiv_2304_03988/Explicitness.lean) | Equivalence `sergeevRawList_eq_sergeevList`, bit-width bounds `sergeevBitLen_sub_two_ge_k` / `sergeevBitLen_sub_two_le`, encoded length bound `length_encodeBinaryNatList_sergeevList_le`, and end-to-end explicitness `sergeevList_explicit_construction`. |
| **Notes (Odd Prime-Power Moduli)** | [`PrimePowerNotes.lean`](Papers/arxiv_2304_03988/PrimePowerNotes.lean) | Cyclic unit groups `(ZMod (p ^ r))ˣ` of order `(p - 1) * p ^ (r - 1)`, discrete-log transfer `isAddSidonOfOrder_unitDLog`, and explicit generator `2` for `(ZMod (3 ^ r))ˣ` (`orderOf_unitTwoThreePow`, `zpowers_unitTwoThreePow_eq_top`). |
| **Notes (Pairwise Coprime Factor Bases)** | [`CoprimeBaseNotes.lean`](Papers/arxiv_2304_03988/CoprimeBaseNotes.lean) | Pairwise coprime multiplicative $B_k$-sets (`isMulSidonOfOrder_of_pairwise_coprime`), `twoPowUnitLog5` transfer, and density non-improvement bounds (`nth_prime_le_max'_of_pairwise_coprime_odd`, `clog_nth_prime_pow_le_clog_max'_pow_of_pairwise_coprime_odd`). |
| **Umbrella Export** | [`Papers/arxiv_2304_03988/`](Papers/arxiv_2304_03988/) | Re-exports all fourteen modules for `Papers.arxiv_2304_03988`. |
