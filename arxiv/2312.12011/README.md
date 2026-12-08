# Arithmetic Properties Modulo Powers of 2 for Overpartition $k$-Tuples with Odd Parts

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Manjil P. Saikia, Abhishek Sarma, and James A. Sellers,
*Arithmetic properties modulo powers of $2$ for overpartition $k$-tuples with odd parts*,
`arXiv:2312.12011v2` (`main.tex`).

All compiled definitions, constructions, lemmas, propositions, and theorems in
`main.tex` are formalized unconditionally in `namespace Papers.arxiv_2312_12011`
using standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and no
megatheorem axioms. Additionally, Section 8 Conjecture 8.1 is formalized
verbatim together with a public refutation at $i = 1, r = 1, n = 0$ (where
$\overline{OPT}_2(4) = 32 \not\equiv 0 \pmod{64}$) and verified proofs of its first and fifth
congruences (as noted in Section 8 Remark 8.2).

## Source & Attribution

- **Title:** Arithmetic properties modulo powers of $2$ for overpartition $k$-tuples with odd parts
- **Authors:** Manjil P. Saikia, Abhishek Sarma, James A. Sellers
- **Source:** [arXiv:2312.12011](https://arxiv.org/abs/2312.12011) (`arXiv:2312.12011v2`, math.NT, 2023)
- **License:** CC0 1.0 Universal Public Domain Dedication (`CC0-1.0`) —
  [license summary](https://creativecommons.org/publicdomain/zero/1.0/) and
  [legal code](https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Adaptation notice:** AI-authored Lean 4 adaptation formalized from the source paper under
  CC0 1.0, provided without warranties (§5 / CC0 disclaimer of warranties); no endorsement by
  the original authors is implied.

## Modules

- `Papers/arxiv_2312_12011/` — Top-level umbrella re-exporting all paper modules.
- `Papers/arxiv_2312_12011/Preliminaries.lean` — Section 1 definitions
  (`oddOverpartitionTripleCount`, `oddOverpartitionTripleSeries`), concrete examples
  (`exampleMultiOverpartitionThreeFifteen`), generating-function identities (Equation (1)),
  Nayaka--Naika prime-power congruence (Lemma 1.1), parity congruences (Section 1), and dyadic
  binomial lemma (Lemma 2.7).
- `Papers/arxiv_2312_12011/Dissections.lean` — Section 3 Ramanujan $\varphi$-dissection
  (Lemma 3.1), Hirschhorn--Sellers infinite theta product (Theorem 3.2), Baruah--Das
  $2$- and $3$-dissections (Lemma 3.3), Cui--Gu prime dissection of $f_1$
  (Lemma 3.4), Ahmed--Baruah prime dissection of $f_1^3$ (Lemma 3.5), and shared
  dissection composition and modular extraction helpers.
- `Papers/arxiv_2312_12011/SmallModuli.lean` — General $(2^m r)$-tuple congruences modulo
  $2^{m+1}$ (Theorem 2.6), odd-tuple modulo-$4$ reduction (Theorem 2.8), quadratic
  nonresidue congruences modulo $4$ (Theorem 2.9), and the modulo-$4$ infinite
  family for $\overline{OPT}(n)$ (Theorem 2.1).
- `Papers/arxiv_2312_12011/TripleModuli.lean` — Infinite congruence families modulo $8$
  (Theorem 2.2) and modulo $16$ (Theorem 2.3) for $\overline{OPT}(n)$,
  and the Drema--Saikia remark (Remark 2.4, `main.tex:226–232`).
- `Papers/arxiv_2312_12011/InfiniteFamilies.lean` — Prime-power infinite congruence families
  modulo $4$ and $8$ for $\overline{OPT}(n)$ (Theorem 2.5: Equations (5) and (6))
  and modulo $4$ for $\overline{OPT}_{2k+1}(n)$ (Theorem 2.12).
- `Papers/arxiv_2312_12011/EvenAndModEightTuples.lean` — $8$-dissection lemma (Lemma 6.1)
  and modulo-$8$/$16$ congruences for $\overline{OPT}_{2k+1}(8n + j)$ (Theorem 2.10),
  prime-power infinite family modulo $16$ for $\overline{OPT}_4(n)$ (Theorem 2.11),
  first and fifth congruences of Conjecture 8.1 (Section 8 Remark 8.2), and
  disproof of Conjecture 8.1 (`not_conjecture_conj2i_fourth`, `not_conjecture_conj2i`).

Reusable paper-independent theory added to `PaperLib/`:

- `PaperLib/Combinatorics/Overpartition/MultiOverpartition.lean` — `MultiOverpartition`,
  `OddMultiOverpartition`, counting functions `overpartitionMultiCount` and
  `oddOverpartitionMultiCount`, generating series, Hirschhorn--Sellers infinite theta product,
  and the complete unconditional modulo-$4$ characterization of `oddOverpartitionCount`.
- `PaperLib/NumberTheory/QSeries/ThetaDissections.lean` — Ramanujan's general bilateral
  theta series `PowerSeries.ramanujanTheta`, prime-power Euler congruences, Baruah--Das $2$- and
  $3$-dissections, and the Cui--Gu odd-prime dissection of `pentagonalSeries`.
- `PaperLib/NumberTheory/QSeries/PrimeDissections.lean` — Shift-unrestricted `dissect`
  projection laws, Cui--Gu non-congruences and extractions for $f_1$ and $f_1 f_2$, and the
  Ahmed--Baruah odd-$p$ dissection and prime-slice extraction for $f_1^3$.

## Statement Mapping

| Source item (`main.tex`) | Lean 4 declaration (`namespace Papers.arxiv_2312_12011`) |
|---|---|
| §1 `lines 146–155`: $\overline{p}(3)=8$, examples, Equation (1) | `overpartitionCount_three_eq_eight`, `exampleMultiOverpartitionThreeFifteen`, `oddOverpartitionTripleCount`, `oddOverpartitionTripleSeries`, `oddOverpartitionTripleSeries_mul_pentagonalSeries_pow`, `oddOverpartitionTripleSeries_eq_ringInverse`, `oddOverpartitionTripleSeries_eq_tprod` |
| §1 `lines 157–162`: Nayaka--Naika Lemma 1.1 | `nayaka_naika_pentagonal_pow_modEq`, `zmod_nayaka_naika_pentagonal_pow` |
| §1 `lines 167–184`: parity congruences | `oddOverpartitionTripleSeries_zmod_two`, `oddOverpartitionTripleCount_mod_two_of_pos`, `oddOverpartitionTripleCount_two_mul_add_one_mod_two`, `overpartitionCount_mod_two_of_pos` |
| §1 `lines 188–196`: $\overline{p}_k$, $\overline{OPT}_k$, $\overline{p}_o$ | `overpartitionMultiSeries_eq_ringInverse`, `oddOverpartitionMultiSeries_eq_ringInverse`, `oddOverpartitionMultiCount_one_eq_oddOverpartitionCount` |
| §2 Theorem 2.1 (`lines 206–211`, §4 `lines 442–473`) | `oddOverpartitionTripleCount_two_pow_mul_four_mul_add_three_mod_four` |
| §2 Theorem 2.2 (`lines 213–218`, §4 `lines 475–570`) | `oddOverpartitionTripleCount_two_pow_mul_eight_mul_add_five_mod_eight` |
| §2 Theorem 2.3 (`lines 220–225`, §4 `lines 571–638`) | `oddOverpartitionTripleCount_two_pow_mul_eight_mul_add_seven_mod_sixteen` |
| §2 Remark 2.4 (`lines 226–232`, Drema--Saikia) | `oddOverpartitionTripleCount_sixteen_mul_add_fourteen_mod_eight` |
| §2 Theorem 2.5 Part 1 (Equation (5), `lines 240–243`, §5 `lines 645–696`) | `oddOverpartitionTripleCount_prime_inffam_mod_four` |
| §2 Theorem 2.5 Part 2 (Equation (6), `lines 245–249`, §5 `lines 698–763`) | `oddOverpartitionTripleCount_prime_inffam_mod_eight`, `oddOverpartitionTripleCount_prime_inffam_mod_eight_of_legendreSym` |
| §2 Theorem 2.6 (`lines 256–261`, `lines 271–283`) | `oddOverpartitionMultiCount_two_pow_mul_modEq_zero` |
| §2 Lemma 2.7 (`lines 264–269`) | `choose_two_pow_mul_two_pow_modEq_zero` |
| §2 Theorem 2.8 (`lines 288–303`) | `oddOverpartitionMultiCount_two_mul_add_one_mod_four` |
| §2 Theorem 2.9 (`lines 306–326`) | `oddOverpartitionMultiCount_two_mul_add_one_nonresidue_mod_four`, `oddOverpartitionMultiCount_two_mul_add_one_not_isSquare_mod_four` |
| §2 Theorem 2.10 (`lines 329–340`, §6 `lines 836–849`) | `oddOverpartitionMultiCount_two_mul_add_one_eight_mul_add_mod` |
| §2 Theorem 2.11 (`lines 345–351`, §7 `lines 855–885`) | `oddOverpartitionMultiCount_four_prime_inffam_mod_sixteen` |
| §2 Theorem 2.12 (`lines 353–359`, §7 `lines 887–898`) | `oddOverpartitionMultiCount_two_mul_add_one_prime_inffam_mod_four` |
| §3 Lemma 3.1 (`lines 377–382`) | `ramanujanPhi_two_dissect` |
| §3 Theorem 3.2 (`lines 384–389`) | `oddOverpartitionSeries_hirschhorn_sellers_hasProd`, `oddOverpartitionSeries_hirschhorn_sellers_tprod` |
| §3 Lemma 3.3 (`lines 394–404`) | `bar_das_dissect_f1_sq`, `bar_das_dissect_inv_f1_sq`, `bar_das_dissect_f1_pow_four`, `bar_das_dissect_inv_f1_pow_four`, `bar_das_dissect_f1_f2`, `bar_das_dissect_f1_cube` |
| §3 Lemma 3.4 (`lines 407–424`) | `cuiGu_pentagonal_dissect`, `cuiGu_pentagonal_non_cong` |
| §3 Lemma 3.5 (`lines 426–435`) | `ahmedBaruah_cube_dissect`, `ahmedBaruah_tri_non_cong` |
| §6 Lemma 6.1 (`lines 768–835`) | `ramanujanPhi_mul_expand_two_mul_expand_four_sq_pow_odd` |
| §8 Conjecture 8.1 (`lines 906–917`) | `ConjectureConj2iStatement`, refuted by `not_conjecture_conj2i_fourth` and `not_conjecture_conj2i` (non-vacuity `conjecture_conj2i_nonvacuity`) |
| §8 Remark 8.2 (`lines 919–921`, 1st & 5th congruences) | `oddOverpartitionMultiCount_two_pow_mul_eight_mul_add_one`, `oddOverpartitionMultiCount_two_pow_mul_eight_mul_add_five` |

## Formalization Notes

1. **Counterexample to Conjecture 8.1 (`main.tex:906–917`, `arXiv:2312.12011v2`)**:
   The fourth congruence of Conjecture 8.1 (`main.tex:912`) asserts
   $\overline{OPT}_{2^i r}(8n + 4) \equiv 0 \pmod{2^{2i + 4}}$ for all $i \ge 1$, $n \ge 0$, and odd
   $r$. At $i = 1, r = 1, n = 0$, the exact value is $\overline{OPT}_2(4) = 32 \not\equiv 0 \pmod{64}$
   (verified in `Nat.Partition.oddOverpartitionMultiCount_two_four`), refuting this fourth
   congruence (`Papers.arxiv_2312_12011.not_conjecture_conj2i_fourth`) and the full conjunction
   (`Papers.arxiv_2312_12011.not_conjecture_conj2i`), alongside the non-vacuity witness
   `Papers.arxiv_2312_12011.conjecture_conj2i_nonvacuity`. Note that this is an open conjecture
   in Section 8 rather than a theorem, so no downstream theorem depends on it; Section 8
   Remark 8.2's first and fifth congruences are proved unconditionally.
2. **Sign notation in Section 5 (Theorem 2.5 Part 2, `main.tex:736,754`, `arXiv:2312.12011v2`)**:
   In the intermediate induction identities Equations (43) and (47),
   $(-1)^{\pm \delta (p - 1)/3}$ represents $(-1)^{\delta ((\pm p - 1)/3)} = (-1)^{2\delta r_0(p)} = 1$,
   where $r_0(p) = (\pm p - 1)/6 \in \mathbb{Z}$ is the Cui--Gu pivot. Both sides of
   Equations (43) and (47) carry $(-1)^\alpha 6 f_1 f_2$ /
   $(-1)^\alpha 6 f_p f_{2p}$ in `(ZMod 8)⟦X⟧`, and Theorem 2.5 (Part 2) holds
   as stated.
3. **Intermediate series indices in Section 7 (Theorem 2.11, `main.tex:862,866,870`, `arXiv:2312.12011v2`)**:
   The intermediate modulo-$16$ odd-part expressions written as $8 f_{32}$, $8 f_{16}$, and $8 f_2^3$
   in the proof of Theorem 2.11 come from evaluating $\sum_{n \ge 0} \overline{OPT}_4(n) q^n
   = 1 + 8 q f_8^3 \pmod{16}$ (`oddOverpartitionMultiSeries_four_zmod_sixteen`), which yields
   $\overline{OPT}_4(2m) \equiv 0 \pmod{16}$ for all $m \ge 1$ directly (`oddOverpartitionMultiCount_four_two_mul_mod_sixteen`)
   and implies Theorem 2.11 (`oddOverpartitionMultiCount_four_prime_inffam_mod_sixteen`)
   as stated.
4. **Conventions in Theorems 2.6, 2.8, and 2.12**:
   The Lean statements quantify over `k : ℕ` (covering `k ≥ 1` as well as `k = 0`) and omit redundant
   parity restrictions where the proof holds without them (e.g., `oddOverpartitionMultiCount_two_pow_mul_modEq_zero`
   and `oddOverpartitionMultiCount_two_pow_mul_eight_mul_add_one` hold for every `r : ℕ`, including
   odd `r`; `oddOverpartitionMultiCount_two_mul_add_one_mod_four` and
   `oddOverpartitionMultiCount_two_mul_add_one_prime_inffam_mod_four` hold for `k = 0` as well as
   `k ≥ 1`).
