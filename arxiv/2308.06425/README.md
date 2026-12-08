# Formalization of `arXiv:2308.06425v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Shane Chern, Robson da Silva, and James A. Sellers, *"Elementary Proofs of Arithmetic Properties for Schur-Type Overpartitions Modulo Small Powers of 2"* (`arXiv:2308.06425v1`).

## Scope

All definitions, lemmas, and theorems of `arXiv:2308.06425v1` (Sections 1–5) are formally proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2308_06425`:

- **Section 1**: Combinatorial definition of Schur-type overpartitions $S(n)$ via `Nat.Partition.overpartitions` and the difference matrix $\overline{A}_{3,1}$, together with the infinite product generating function and eta-quotient identity $\sum_{n \ge 0} S(n)\, q^n = f_2 f_3 / (f_1 f_6^2)$.
- **Section 2**: Preliminary $2$-dissection identities (Lemmas 1–4) and the Alaca–Alaca–Williams eta parameterization (Lemma 5), backed by reusable library modules `PaperLib.NumberTheory.QSeries.AlacaParameterization` and `PaperLib.NumberTheory.QSeries.TwoDissectionEta`.
- **Section 3**: Complete $2$-, $4$-, and $8$-dissections of $\sum_{n \ge 0} S(n)\, q^n$ over arbitrary commutative rings (Theorems 6–8).
- **Section 4**: Base congruences $S(32n + 31) \equiv S(128n + 123) \equiv S(512n + 491) \equiv 0 \pmod{16}$ (Theorem 9), internal congruence $S(256n + 171) \equiv S(64n + 43) \pmod{16}$ via the Alaca–Alaca–Williams parameterization (Theorem 10), and the infinite family $S(2^{5+2\alpha} n + (2^{5+2\alpha} - (2^{2+2\alpha} - 1)/3)) \equiv 0 \pmod{16}$ for all $\alpha, n \ge 0$ (Theorem 11).
- **Section 5**: Internal congruences $S(64n + 43) \equiv S(16n + 11) \pmod{8}$ and $S(64n + 59) \equiv S(16n + 15) \pmod{8}$ (Theorem 12).
- **Section 6**: The closing open conjecture modulo $32$ (`Conjecture 1`) is stated formally as `internalMod32Conjecture : Prop` and is left unproved, matching the paper.

See `## Formalization Notes` for three unnumbered intermediate proof-display typographical slips identified in `arXiv:2308.06425v1`; every numbered lemma and theorem holds verbatim.

## Module Map

- `Papers/arxiv_2308_06425/` — Top-level umbrella importing all modules below.
- `Papers/arxiv_2308_06425/SchurOverpartition.lean` — Definition of $S(n)$ and proof of $\sum_{n \ge 0} S(n)\, q^n = f_2 f_3 / (f_1 f_6^2)$.
- `Papers/arxiv_2308_06425/EtaPreliminaries.lean` — Section 2 lemmas (Lemmas 1–5) and dissection/Frobenius helpers.
- `Papers/arxiv_2308_06425/Dissections.lean` — Section 3 $2$-, $4$-, and $8$-dissections (Theorems 6–8).
- `Papers/arxiv_2308_06425/Mod16Base.lean` — Section 4 base congruences modulo $16$ (Theorem 9) and dissections Eq. (4.4) and Eq. (4.5).
- `Papers/arxiv_2308_06425/AlacaIdentity.lean` — Alaca–Alaca–Williams residual identity for $L(q)$ modulo $16$ and statement of `internalMod32Conjecture`.
- `Papers/arxiv_2308_06425/InternalMod16.lean` — Internal congruence modulo $16$ (Theorem 10) and infinite family modulo $16$ (Theorem 11).
- `Papers/arxiv_2308_06425/InternalMod8.lean` — Internal congruences modulo $8$ (Theorem 12).
- `Papers/arxiv_2308_06425/Errata.lean` — Formal counterexamples to the three unnumbered proof-display slips in `arXiv:2308.06425v1`.

## Formalization Notes

Every numbered lemma, theorem, and numbered equation in Shane Chern, Robson da Silva, and James A. Sellers, *"Elementary Proofs of Arithmetic Properties for Schur-Type Overpartitions Modulo Small Powers of 2"* (`arXiv:2308.06425v1`), holds verbatim. Three unnumbered intermediate display equations inside proofs contain minor typographical slips that make those printed intermediate displays not holding as written; each is easily repaired without affecting any downstream step or theorem.

1. **Section 3, proof of Theorem 8 (Eq. (3.7) and Eq. (3.11)), `main.tex` line 321**:
   - **Printed display**: The substituted Lemma 4 factor prints $q \frac{f_4^5 f_{24}^6}{f_2^4 f_6^2 f_8^2 f_{12}}$ with exponent $f_{24}^6$ instead of $f_{24}^2$.
   - **Counterexample**: `Papers.arxiv_2308_06425.erratum_line321_printed_display_ne` (`Papers/arxiv_2308_06425/Errata.lean`) proves that the printed display disagrees with $\sum_{n=0}^{\infty} S(4n)\, q^n$ in $\mathbb{Z}[[q]]$ (their difference is nonzero at $q^{25}$, since $f_{24}^4 - 1 = -4q^{24} + O(q^{48})$).
   - **Formalization**: Replacing $f_{24}^6$ with $f_{24}^2$ (as given by Lemma 4) restores exact equality; lines 325–326 of `main.tex` already propagate the corrected exponent, and `Papers.arxiv_2308_06425.dissect_eight_zero_schurSeries` and `Papers.arxiv_2308_06425.dissect_eight_four_schurSeries` (`Papers/arxiv_2308_06425/Dissections.lean`) prove Eq. (3.7) and Eq. (3.11) verbatim.

2. **Section 4, proof of Theorem 9 (Eq. (4.1)), `main.tex` lines 371, 374, and 375**:
   - **Printed display**: Line 371 carries an extraneous factor $f_{24}$ in the second term $-4q \frac{f_4^8 f_{12}^3 f_{24}}{f_2^4 f_8^2}$, which becomes $-4 f_2^2 f_6^3 f_{12}$ on line 375 after replacing $q^2$ by $q$ and reducing modulo $16$.
   - **Counterexample**: `Papers.arxiv_2308_06425.erratum_line375_printed_display_ne` (`Papers/arxiv_2308_06425/Errata.lean`) proves that the line-375 display disagrees with $\sum_{n=0}^{\infty} S(16n + 15)\, q^n$ in $(\mathbb{Z}/16\mathbb{Z})[[q]]$ (differing by $-4 \equiv 12 \pmod{16}$ at $q^{12}$).
   - **Formalization**: Dropping the extraneous $f_{24}$ (and then $f_{12}$) yields $\sum_{n=0}^{\infty} S(16n + 15)\, q^n \equiv 2 \frac{f_4^2 f_6^3}{f_2^2} - 4 f_2^2 f_6^3 \pmod{16}$, which remains a function of $q^2$. This repaired congruence and Eq. (4.1) are proved in `Papers.arxiv_2308_06425.dissect_sixteen_fifteen_schurSeries_zmod16` and `Papers.arxiv_2308_06425.schurCount_32n_add_31_mod16` (`Papers/arxiv_2308_06425/Mod16Base.lean`).

3. **Section 4, proof of Theorem 9 (Eq. (4.3)), `main.tex` line 425**:
   - **Printed display**: The first term on line 425 prints $8 q^2 f_2 f_6^3 f_{24}^3$ instead of $8 q^2 f_2 f_6^3 f_{12}^3$.
   - **Counterexample**: `Papers.arxiv_2308_06425.erratum_line425_printed_display_ne` (`Papers/arxiv_2308_06425/Errata.lean`) proves that the printed display disagrees with $\sum_{n=0}^{\infty} S(32n + 11)\, q^n$ in $(\mathbb{Z}/16\mathbb{Z})[[q]]$ (differing by $8 \pmod{16}$ at $q^{14}$).
   - **Formalization**: Replacing $f_{24}^3$ with $f_{12}^3$ restores the exact congruence modulo $16$; this term is still a function of $q^2$ and drops out when extracting the odd part on line 429. The repaired congruence and Eq. (4.3) are proved in `Papers.arxiv_2308_06425.dissect_thirtytwo_eleven_schurSeries_zmod16` and `Papers.arxiv_2308_06425.schurCount_512n_add_491_mod16` (`Papers/arxiv_2308_06425/Mod16Base.lean`).

## Source & Attribution

- **Title**: *Elementary Proofs of Arithmetic Properties for Schur-Type Overpartitions Modulo Small Powers of 2*
- **Author(s)**: Shane Chern, Robson da Silva, James A. Sellers
- **Copyright**: Copyright © 2023 Shane Chern, Robson da Silva, James A. Sellers (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.06425 (`arXiv:2308.06425v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
