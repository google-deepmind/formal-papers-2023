# New Infinite Families of Congruences Modulo Powers of 2 for 2-Regular Partitions with Designated Summands (`arXiv:2306.15130v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Every theorem, lemma, and corollary statement in James A. Sellers, *New Infinite Families of Congruences Modulo Powers of 2 for 2--Regular Partitions with Designated Summands* (`main.tex`, `arXiv:2306.15130v1`, dated 2023-06-26; published in *INTEGERS* **24** (2024), Article A16), holds as stated and is proved unconditionally in `Papers.arxiv_2306_15130`.

While formalizing the intermediate generating-function steps in Sections 4 and 5 of `arXiv:2306.15130v1` (strictly prior to `\end{document}` at line 831), three typographical discrepancies were noted in intermediate proof display equations. None of the three affects the downstream odd-part extraction or the theorem statements proved in those sections. Each item below cites the exact compiled location in `arXiv:2306.15130v1`, exhibits a compiling counterexample on the paper's formal power-series carriers in [`Papers/arxiv_2306_15130/Errata.lean`](Papers/arxiv_2306_15130/Errata.lean), and identifies the repaired power-series identity.

---

## Source & Attribution

- **Title:** *New Infinite Families of Congruences Modulo Powers of 2 for 2--Regular Partitions with Designated Summands*
- **Author / Creator:** James A. Sellers (Department of Mathematics and Statistics, University of Minnesota Duluth)
- **Source & Publication:** `arXiv:2306.15130v1` (dated 2023-06-26; [https://arxiv.org/abs/2306.15130](https://arxiv.org/abs/2306.15130); compiled TeX source `main.tex`), published in *INTEGERS* **24** (2024), Article A16
- **Copyright:** Copyright © 2023 James A. Sellers (retained under CC BY 4.0)
- **Source Paper License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`), canonical URL [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/), legal code [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties:** Provided without warranties under Section 5 of CC BY 4.0 ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice:** The Lean 4 formalization modules (`Papers/arxiv_2306_15130/`, `Papers/arxiv_2306_15130/*.lean`, and supporting infrastructure in `PaperLib/Combinatorics/DesignatedPartition/` and `PaperLib/NumberTheory/QSeries/TwoDissection.lean`) together with `README.md` are an AI-generated formalization adapted from the source preprint.
- **Non-Endorsement Notice:** No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

- Verified in Lean 4 (`v4.36.0`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) only, with zero `sorry`s, zero custom axioms, and zero unproven external pillars. All paper declarations live inside `namespace Papers.arxiv_2306_15130`.
- Covers the entire compiled mathematical body of `main.tex` (`arXiv:2306.15130v1`, Sections 1–5, lines 1–831 prior to `\end{document}`; uncompiled material after `\end{document}` and `%`-commented draft lines are excluded).
- Of the five arithmetic progressions in Herden et al.'s motivating open conjecture (Conjecture 1.1, lines 81–91; stated canonically as `Nat.Partition.HerdenConjecture`), the four progressions resolved by the paper ($16n + 12$, $24n + 20$, $32n + 24$, and $48n + 26$) are proved unconditionally, reducing `HerdenConjecture` to the remaining progression $25n + 5$ (`Papers.arxiv_2306_15130.herdenConjecture_iff_mod25`).
- Every theorem, lemma, and corollary statement in `arXiv:2306.15130v1` holds as stated. Three typographical discrepancies in intermediate display equations inside the proofs of Theorem 4.4 and the closing Theorem 5.1 are documented with compiling power-series counterexamples and amended identities in `## Formalization Notes` and the numbered notes below.

## Module Organization

### Reusable Combinatorial and $q$-Series Infrastructure (`PaperLib`)

| Module | Contents |
|:--- |:--- |
| `PaperLib.Combinatorics.DesignatedPartition.Basic` | Andrews–Lewis–Lovejoy partitions with designated summands `Nat.Partition.DesignatedPartition` on Mathlib's `Nat.Partition n`, subset-restricted (`designatedRestricted`), $k$-regular (`kRegularDesignated`, `kRegularDesignatedCount`), and odd-part (`oddDesignated`, `oddDesignatedCount`) counts, fiber-sum multiplicity product formulas, `PDO(n) = PD_2(n)`, and small-weight evaluations ($PD(4) = 10$, $PDO(4) = PD_2(4) = 5$) |
| `PaperLib.Combinatorics.DesignatedPartition.GeneratingSeries` | Formal power series generating functions (`designatedSeries`, `kRegularDesignatedSeries`, `oddDesignatedSeries`), single-part factorization $S_m(X)(1 - X^m)(1 - X^{2m})(1 - X^{3m}) = 1 - X^{6m}$, infinite Euler products in `PowerSeries.WithPiTopology`, and the rational pentagonal product formulas $\sum PD(n) X^n = \frac{f_6}{f_1 f_2 f_3}$, $\sum PD_k(n) X^n = \frac{f_6 f_k f_{2k} f_{3k}}{f_1 f_2 f_3 f_{6k}}$, and $\sum PD_2(n) X^n = \frac{f_4 f_6^2}{f_1 f_3 f_{12}}$ |
| `PaperLib.Combinatorics.DesignatedPartition.HerdenConjecture` | Canonical `Prop` definition `Nat.Partition.HerdenConjecture` of the five-progression modulo-$4$ conjecture of Herden et al. (2023), together with `herdenConjecture_def`, `herdenConjecture_mod25`, and `herdenConjecture_of_parts` |
| `PaperLib.NumberTheory.QSeries.TwoDissection` | Theta and Euler-product $2$-dissections over arbitrary commutative rings (`1 / f_1^4`, `f_1^2`, `f_1 f_3`, `1 / (f_1 f_3)`), prime-power Frobenius congruences $f_m^{p^j k} \equiv f_{pm}^{p^{j-1} k} \pmod{p^j}$ over `ZMod (p ^ j)` and `ℤ`, scalar-lifting lemmas, and Frobenius sharpness counterexample |

### Paper Modules (`Papers.arxiv_2306_15130`)

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2306_15130/` | Umbrella module re-exporting all five paper modules |
| `Papers/arxiv_2306_15130/Defs.lean` | Transparent aliases and 1-to-1 recalls in `namespace Papers.arxiv_2306_15130` for Section 1 definitions/examples and Section 2 generating functions (Eq. (1)), $2$-dissections (Lemmas 2.1–2.3), and prime-power Frobenius congruences (Lemma 2.4) |
| `Papers/arxiv_2306_15130/Dissections.lean` | Section 2 exact formal power-series $2$-dissections (Theorem 2.5) and $4$-dissections (Theorem 2.6 and Eq. (2)) of `kRegularDesignatedSeries R 2` over arbitrary commutative rings `R`, nested dissection composition lemmas, and modular congruence extraction helpers |
| `Papers/arxiv_2306_15130/CongruencesMod4.lean` | Sections 1, 3, and 5 modulo-$4$ dissections over `ZMod 4`, direct proof of $\sum PD_2(n) X^n \equiv (f_2^3 / f_6)^2 + X f_{12}^2 \pmod{4}$ and the internal congruence $PD_2(4n) \equiv PD_2(n) \pmod{4}$, infinite families $PD_2(2^\alpha(4n + 3)) \equiv 0 \pmod{4}$ and $PD_2(4^\alpha(6n + 5)) \equiv 0 \pmod{4}$, closing congruence $PD_2(48n + 26) \equiv 0 \pmod{4}$, reduction of `HerdenConjecture` to `25n + 5`, and non-vacuity checks |
| `Papers/arxiv_2306_15130/CongruencesMod8.lean` | Sections 1 and 4 modulo-$8$ dissections over `ZMod 8`, base congruences at $8n + 7$, $16n + 14$, $32n + 28$, and $64n + 56$, internal congruence $PD_2(16n) \equiv PD_2(4n) \pmod{8}$, main infinite family $PD_2(2^\alpha(8n + 7)) \equiv 0 \pmod{8}$, and non-vacuity checks |
| `Papers/arxiv_2306_15130/Errata.lean` | Compiling formal power-series counterexamples and amended identities for the three intermediate proof-display typos in Section 4 (lines 667–669) and Section 5 (lines 738–740 and 742) |

## Source-to-Lean Correspondence

All paper declarations below live in `namespace Papers.arxiv_2306_15130`.

| Source Item (`main.tex`, `arXiv:2306.15130v1`) | Lean Declaration(s) (in `Papers.arxiv_2306_15130`) | Status |
|:--- |:--- |:--- |
| Sec. 1, Definitions & Examples $PD(4) = 10$, $PDO(4) = 5$, $PDO(n) = PD_2(n)$ (L60–75) | `DesignatedPartition`, `designatedCount`, `kRegularDesignatedCount`, `oddDesignatedCount`, `oddDesignatedCount_eq_kRegularDesignatedCount_two`, `designatedCount_four`, `oddDesignatedCount_four`, `kRegularDesignatedCount_two_four` | Faithful |
| Sec. 1, Conjecture 1.1 (L81–91; 4 proved progressions + reduction to $25n + 5$) | `HerdenConjecture`, `herdenConjecture_iff_mod25`, `kRegularDesignatedCount_two_sixteen_mul_add_twelve_mod_four`, `kRegularDesignatedCount_two_twentyFour_mul_add_twenty_mod_four`, `kRegularDesignatedCount_two_thirtyTwo_mul_add_twentyFour_mod_four`, `kRegularDesignatedCount_two_fortyEight_mul_add_twentySix_mod_four` | Faithful (4 of 5 proved unconditionally; reduces full conjecture to $25n + 5$) |
| Sec. 1, Theorem 1.2 (L94–98) | `kRegularDesignatedCount_two_two_pow_mul_four_mul_add_three_mod_four` | Faithful |
| Sec. 1, Theorem 1.3 (L101–105) | `kRegularDesignatedCount_two_two_pow_mul_eight_mul_add_seven_mod_eight` | Faithful |
| Sec. 2, Eq. (1) (L116–120) | `kRegularDesignatedSeries_two_mul_pentagonal`, `kRegularDesignatedSeries_two_eq_mul_ringInverse`, `oddDesignatedSeries_eq_mul_ringInverse` | Generalizes (arbitrary `CommRing R`) |
| Sec. 2, Lemma 2.1 (L124–132) | `inv_pentagonalSeries_pow_four_two_dissection` | Generalizes (arbitrary `CommRing R`) |
| Sec. 2, Lemma 2.2 (L138–144) | `pentagonalSeries_sq_two_dissection` | Generalizes (arbitrary `CommRing R`) |
| Sec. 2, Lemma 2.3 (L153–160) | `inv_pentagonalSeries_mul_expand_three_two_dissection`, `pentagonalSeries_mul_expand_three_two_dissection` | Generalizes (arbitrary `CommRing R`) |
| Sec. 2, Lemma 2.4 (L192–196) | `expand_pentagonalSeries_pow_prime_pow_zmod`, `ringInverse_expand_pentagonalSeries_pow_prime_pow_zmod`, `coeff_expand_pentagonalSeries_pow_prime_pow_modEq`, `coeff_ringInverse_expand_pentagonalSeries_pow_prime_pow_modEq` | Faithful |
| Sec. 2, Theorem 2.5 (L200–211) | `dissect_two_zero_kRegularDesignatedSeries_two`, `dissect_two_one_kRegularDesignatedSeries_two` | Generalizes (arbitrary `CommRing R`) |
| Sec. 2, Theorem 2.6 (L215–273) | `dissect_four_zero_kRegularDesignatedSeries_two`, `dissect_four_one_kRegularDesignatedSeries_two`, `dissect_four_two_kRegularDesignatedSeries_two`, `dissect_four_three_kRegularDesignatedSeries_two` | Generalizes (arbitrary `CommRing R`) |
| Sec. 2, Eq. (2) (in proof of Theorem 2.6, L242–249) | `dissect_two_zero_kRegularDesignatedSeries_two_two_dissection` | Generalizes (arbitrary `CommRing R`) |
| Sec. 3, Theorem 3.1 (L280–287) | `dissect_two_zero_kRegularDesignatedSeries_two_zmod4`, `dissect_two_one_kRegularDesignatedSeries_two_zmod4` | Faithful |
| Sec. 3, Corollary 3.2 (L308–316) | `kRegularDesignatedCount_two_four_mul_add_three_mod_four`, `kRegularDesignatedCount_two_six_mul_add_three_mod_four`, `kRegularDesignatedCount_two_six_mul_add_five_mod_four` | Faithful |
| Sec. 3, Theorem 3.3 (including Eq. (3), L325–333) | `dissect_four_zero_kRegularDesignatedSeries_two_zmod4`, `dissect_four_two_kRegularDesignatedSeries_two_zmod4` | Faithful |
| Sec. 3, Corollary 3.4 (L376–379) | `kRegularDesignatedCount_two_eight_mul_add_six_mod_four` | Faithful |
| Sec. 3, Corollary 3.5 (L388–396) | `dissect_eight_zero_kRegularDesignatedSeries_two_zmod4`, `dissect_eight_four_kRegularDesignatedSeries_two_zmod4` | Faithful |
| Sec. 3, Corollary 3.6 (L406–409) | `kRegularDesignatedCount_two_sixteen_mul_add_twelve_mod_four` | Faithful |
| Sec. 3, Theorem 3.7 (L424–433) | `kRegularDesignatedSeries_two_zmod4`, `dissect_four_zero_eq_self_kRegularDesignatedSeries_two_zmod4`, `kRegularDesignatedCount_two_four_mul_modEq` | Faithful |
| Sec. 3, Theorem 3.8 (L449–453) | `kRegularDesignatedCount_two_four_pow_mul_six_mul_add_five_mod_four` | Faithful |
| Sec. 4, Theorem 4.1 (L462–484) | `dissect_four_three_kRegularDesignatedSeries_two_zmod8`, `kRegularDesignatedCount_two_eight_mul_add_seven_mod_eight` | Faithful |
| Sec. 4, Theorem 4.2 (L487–523) | `dissect_eight_six_kRegularDesignatedSeries_two_zmod8`, `kRegularDesignatedCount_two_sixteen_mul_add_fourteen_mod_eight` | Faithful |
| Sec. 4, Theorem 4.3 (L526–603) | `dissect_eight_four_kRegularDesignatedSeries_two_zmod8`, `dissect_sixteen_twelve_kRegularDesignatedSeries_two_zmod8`, `dissect_thirtyTwo_twentyEight_kRegularDesignatedSeries_two_zmod8`, `kRegularDesignatedCount_two_thirtyTwo_mul_add_twentyEight_mod_eight` | Faithful |
| Sec. 4, Eqs. (5) and (6) (in proof of Theorem 4.3, L532–538) | `dissect_four_zero_kRegularDesignatedSeries_two_zmod8` | Faithful |
| Sec. 4, Theorem 4.4 (L606–672) | `dissect_sixteen_eight_kRegularDesignatedSeries_two_zmod8`, `dissect_thirtyTwo_twentyFour_kRegularDesignatedSeries_two_zmod8`, `kRegularDesignatedCount_two_sixtyFour_mul_add_fiftySix_mod_eight` | Faithful (proof-display note at L667–669 in `## Formalization Notes`) |
| Sec. 4, Eq. (7) (in proof of Theorem 4.4, L621–629) | `dissect_eight_zero_kRegularDesignatedSeries_two_zmod8` | Faithful |
| Sec. 4, Theorem 4.5 (L674–697) | `dissect_sixteen_zero_eq_four_zero_kRegularDesignatedSeries_two_zmod8`, `kRegularDesignatedCount_two_sixteen_mul_modEq_four_mul` | Faithful |
| Sec. 5, Theorem 5.1 ($PD_2(48n + 26) \equiv 0 \pmod{4}$, L718–764) | `dissect_eight_two_kRegularDesignatedSeries_two_zmod4`, `dissect_sixteen_ten_kRegularDesignatedSeries_two_zmod4`, `kRegularDesignatedCount_two_fortyEight_mul_add_twentySix_mod_four` | Faithful (proof-display notes at L738–742 in `## Formalization Notes`) |

## Concrete Sanity and Non-Vacuity Witnesses

- **Combinatorial carrier benchmarks (`Defs.lean`, `PaperLib.Combinatorics.DesignatedPartition.Basic`):** `designatedCount_four` ($PD(4) = 10$), `oddDesignatedCount_four` and `kRegularDesignatedCount_two_four` ($PDO(4) = PD_2(4) = 5$), `designatedCount_four_ne_oddDesignatedCount_four` ($PD(4) \ne PDO(4)$), `exists_designatedPartition_ne_of_same_partition` (distinct designated partitions of $2$ sharing underlying partition $(1, 1)$), and `exists_mem_kRegularDesignated_and_not_four` ($[3, 1]$ vs $[4]$ in `kRegularDesignated 2 4`).
- **Arithmetic congruence non-vacuity (`CongruencesMod4.lean`, `CongruencesMod8.lean`):** `kRegularDesignatedCount_two_four_not_mod_four` ($PD_2(4) = 5 \not\equiv 0 \pmod{4}$), `kRegularDesignatedCount_two_four_not_mod_eight` ($PD_2(4) = 5 \not\equiv 0 \pmod{8}$), `kRegularDesignatedCount_two_sixteen_mod_four` ($PD_2(16) \equiv 1 \pmod{4}$), and `kRegularDesignatedCount_two_sixteen_mod_eight` ($PD_2(16) \equiv 5 \pmod{8}$), confirming that `kRegularDesignatedCount 2` is non-constant modulo $4$ and modulo $8$ while vanishing modulo $4$ and $8$ along the proved infinite families.

## 1. Unadjusted Exponent $q^{2n+1}$ on the Left-Hand Side in the Proof of Theorem 4.4

- **Source location:** `main.tex` (`arXiv:2306.15130v1`), Section 4, proof of Theorem 4.4, lines 667–669:
  $$\sum_{n=0}^{\infty} PD_2(32n + 24) q^{2n+1} \equiv 4 \frac{f_6^2 f_8}{f_2} \pmod{8}.$$
- **Formalization note:** In lines 658–664, the proof establishes $\sum_{n=0}^{\infty} PD_2(32n + 24) q^{2n+1} \equiv 4q \frac{f_{12}^2 f_{16}}{f_4} \pmod{8}$. In lines 667–669, the right-hand side is divided by $q$ and has $q^2$ replaced by $q$ to yield $4 \frac{f_6^2 f_8}{f_2}$, while the left-hand side retains $q^{2n+1}$ instead of $q^n$. With $q^{2n+1}$ on the left-hand side, the constant term is $0$, whereas the constant term of $4 \frac{f_6^2 f_8}{f_2}$ in $(\mathbb{Z}/8\mathbb{Z})\llbracket q \rrbracket$ is $4 \not\equiv 0 \pmod{8}$.
- **Counterexample (`Papers/arxiv_2306_15130/Errata.lean`):** `Papers.arxiv_2306_15130.line667_oddShift_ne_rhs_zmod8` proves in `(ZMod 8)⟦X⟧` that `X * expand 2 _ (dissect 32 24 (kRegularDesignatedSeries (ZMod 8) 2)) ≠ 4 * (f_6^2 * f_8 * Ring.inverse f_2)` by evaluating the $X^0$ coefficient ($0 \neq 4$).
- **Amended identities (`Papers/arxiv_2306_15130/CongruencesMod8.lean`, `Papers/arxiv_2306_15130/Errata.lean`):**
  - `Papers.arxiv_2306_15130.dissect_thirtyTwo_twentyFour_kRegularDesignatedSeries_two_zmod8` and `Papers.arxiv_2306_15130.dissect_thirtyTwo_twentyFour_kRegularDesignatedSeries_two_zmod8_repaired`: replacing $q^{2n+1}$ by $q^n$ gives $\sum_{n=0}^{\infty} PD_2(32n + 24) q^n \equiv 4 \frac{f_6^2 f_8}{f_2} \pmod{8}$, from which Theorem 4.4 ($PD_2(64n + 56) \equiv 0 \pmod{8}$) follows directly.
  - `Papers.arxiv_2306_15130.line667_lhs_mod_eight_repaired`: retaining $q^{2n+1}$ on the left-hand side matches the unreduced right-hand side $4q \frac{f_{12}^2 f_{16}}{f_4} \pmod{8}$ from line 664.

---

## 2. Extraneous Outer Square on the $2$-Dissection of $f_1^2$ in Section 5

- **Source location:** `main.tex` (`arXiv:2306.15130v1`), Section 5, proof of Theorem 5.1 ($PD_2(48n + 26) \equiv 0 \pmod{4}$), lines 738–740:
  $$2(f_1 f_3) f_1^2 = 2\left(\frac{f_2 f_8^2 f_{12}^4}{f_4^2 f_6 f_{24}^2} - q \frac{f_4^4 f_6 f_{24}^2}{f_2 f_8^2 f_{12}^2}\right)\left(\frac{f_2 f_8^5}{f_4^2 f_{16}^2} - 2q \frac{f_2 f_{16}^2}{f_8}\right)^2 \equiv 2\left(\frac{f_2 f_8^2 f_{12}^4}{f_4^2 f_6 f_{24}^2} - q \frac{f_4^4 f_6 f_{24}^2}{f_2 f_8^2 f_{12}^2}\right)\left(\frac{f_2 f_8^5}{f_4^2 f_{16}^2}\right)^2 \pmod{4}.$$
- **Formalization note:** By Lemma 2.2 (line 142), $\frac{f_2 f_8^5}{f_4^2 f_{16}^2} - 2q \frac{f_2 f_{16}^2}{f_8}$ is already equal to $f_1^2$. Raising that parenthesized expression to the power $2$ in lines 738 and 740 produces $2(f_1 f_3)(f_1^2)^2 = 2 f_1^5 f_3$ rather than $2 f_1^3 f_3$; at degree $2$, $[q^2](2 f_1^5 f_3) \equiv 2 \not\equiv 0 \equiv [q^2](2 f_1^3 f_3) \pmod{4}$. Note that in the next step (line 742), the product is expanded using the unsquared factor $\frac{f_2 f_8^5}{f_4^2 f_{16}^2}$.
- **Counterexamples (`Papers/arxiv_2306_15130/Errata.lean`):** `Papers.arxiv_2306_15130.line738_spurious_square_ne_zmod4`, `Papers.arxiv_2306_15130.line738_spurious_square_folded_ne_zmod4`, `Papers.arxiv_2306_15130.line740_spurious_square_ne_zmod4`, and `Papers.arxiv_2306_15130.line740_spurious_square_folded_ne_zmod4` establish the inequality in `(ZMod 4)⟦X⟧` at coefficient $X^2$.
- **Amended identities (`Papers/arxiv_2306_15130/Errata.lean`):** `Papers.arxiv_2306_15130.line738_repaired_zmod4`, `Papers.arxiv_2306_15130.line738_repaired_folded_zmod4`, `Papers.arxiv_2306_15130.line740_repaired_zmod4`, and `Papers.arxiv_2306_15130.line740_repaired_folded_zmod4` verify the exact identity and modulo-$4$ congruence once the extraneous outer exponent $2$ is omitted.

---

## 3. Omitted $f_{16}^2$ Factor in the Even-Part Denominator in Section 5

- **Source location:** `main.tex` (`arXiv:2306.15130v1`), Section 5, proof of Theorem 5.1 ($PD_2(48n + 26) \equiv 0 \pmod{4}$), line 742:
  $$2\frac{f_2^2 f_8^7 f_{12}^4}{f_4^4 f_6 f_{24}^2} - 2q \frac{f_2 f_4^4 f_6 f_8^5 f_{24}^2}{f_2 f_4^2 f_8^2 f_{12}^2 f_{16}^2} \pmod{4}.$$
- **Formalization note:** Distributing $\frac{f_2 f_8^5}{f_4^2 f_{16}^2}$ across the two summands of the $(f_1 f_3)$ dissection produces $f_4^4 f_6 f_{16}^2 f_{24}^2$ in the denominator of the first (even-degree) summand, whereas line 742 omits the factor $f_{16}^2$ in that first denominator while retaining it in the second (odd-degree) summand. Without $f_{16}^2$ in the first denominator, congruence modulo $4$ with $2 f_1^3 f_3$ fails at degree $32$. Because line 746 extracts only the odd-degree summand (which retains $f_{16}^2$), the resulting `(16, 10)`-dissection $\sum_{n=0}^{\infty} PD_2(16n + 10) q^n \equiv 2 f_3 f_6^2 \pmod{4}$ and Theorem 5.1 ($PD_2(48n + 26) \equiv 0 \pmod{4}$) are unaffected.
- **Counterexample (`Papers/arxiv_2306_15130/Errata.lean`):** `Papers.arxiv_2306_15130.line742_missing_f16_sq_ne_zmod4` proves in `(ZMod 4)⟦X⟧` that the literal expression in line 742 differs from `2 * (f_1^3 * f_3)` at the $X^{32}$ coefficient ($2 \neq 0$).
- **Amended identity (`Papers/arxiv_2306_15130/Errata.lean`):** `Papers.arxiv_2306_15130.line742_repaired_zmod4` proves the congruence in `(ZMod 4)⟦X⟧` with $f_{16}^2$ restored to the first denominator.
