# Formalization of `arXiv:2312.17009`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Continued fractions for $q$-deformed real numbers,
$\{-1,0,1\}$-Hankel determinants, and Somos-Gale-Robinson sequences* (`arXiv:2312.17009v2`,
submitted `2023-12-28`, updated `2024-09-20`, `main.tex` dated `2024-09-19`; published in
*Advances in Applied Mathematics*, 2025, DOI `10.1016/j.aam.2024.102788`).

## Formalization Notes

Source examined: Valentin Ovsienko and Emmanuel Pedon, *Continued fractions for $q$-deformed real
numbers, $\{-1,0,1\}$-Hankel determinants, and Somos-Gale-Robinson sequences*, `arXiv:2312.17009v2`
(`main.tex`, dated `2024-09-19`, arXiv updated `2024-09-20`; published in *Advances in Applied
Mathematics*, 2025, DOI `10.1016/j.aam.2024.102788`).

The eight discrepancies below appear in the compiled LaTeX source and require modification of the
literal printed claims or formulas. For each item we formalize both a counterexample under the
paper's standing hypotheses and the repaired mathematical statement under standard Lean axioms.

1. **Gap theorem lower bound (`Theorem 2.4`, `main.tex:1023–1052`)**
   - *Compiled claim*: Assumes $k \le x < k + \frac{1}{n}$ ($k \in \mathbb{Z}_{\ge 0}$,
     $n \in \mathbb{Z}_{>0}$) and concludes
     $[x]_q = [k]_q + q^{k + n} + \kappa_{k + n + 1} q^{k + n + 1} + \cdots$, i.e. coefficient $+1$
     at $q^{k + n}$.
   - *Reason*: In the proof, inverting $-m - 1 \le y < -m$ via $x = -1/y$ yields
     $\frac{1}{m + 1} \le x < \frac{1}{m}$ rather than $0 \le x < \frac{1}{m}$. Whenever
     $k \le x < k + \frac{1}{n + 1}$, the coefficient of $q^{k + n}$ in $[x]_q$ is $0$ rather
     than $1$.
   - *Formal witness & repair* (`Papers/arxiv_2312_17009/GapTheorem.lean`):
     `Papers.arxiv_2312_17009.gapThm_counterexample_sqrt_two` witnesses $x = \sqrt{2}$ with
     $k = 1, n = 1$ ($1 \le \sqrt{2} < 2$, coefficient of $q^2$ in $[\sqrt{2}]_q$ is $0$);
     `Papers.arxiv_2312_17009.pow_dvd_qRealSeries_sub_polyQInt` proves the vanishing of all
     coefficients strictly below $q^{k + n}$ on $k \le x < k + \frac{1}{n}$, and
     `Papers.arxiv_2312_17009.coeff_qRealSeries_add_eq_one` proves coefficient $+1$ at
     $q^{k + n}$ on the sharp subinterval $k + \frac{1}{n + 1} \le x < k + \frac{1}{n}$.

2. **Sign of higher-degree coefficients in `Corollary 2.6` / `Eq. (2.11)` (`main.tex:1095–1104`)**
   - *Compiled claim*: States $\kappa_i \in \mathbb{Z}_{\ge 0}$ for all $i \ge 2n + 1$ in the
     expansion of $[y_n]_q$.
   - *Reason*: Even at $n = 1$ ($G(q)$) and $n = 2$ ($S(q)$), earlier displays (`Eq. (1.4)`,
     `Eq. (1.12)`) contain negative coefficients: $[q^3]G(q) = -1$ and $[q^6]S(q) = -2$.
   - *Formal witness & repair* (`Papers/arxiv_2312_17009/Metallic.lean`):
     `Papers.arxiv_2312_17009.metallicQSeries_neg_coeff_counterexample` proves both
     `coeff 3 (metallicQSeries 1) = -1` and `coeff 6 (metallicQSeries 2) = -2`; Corollary 2.6 is
     formalized with $\kappa_i \in \mathbb{Z}$.

3. **Outer numerator sign in `Lemma 3.7` / `Eq. (3.7)` for $G^{(3)}(q)$ (`main.tex:1402–1415`)**
   - *Compiled claim*: Writes $+1$ as the outer numerator of the $2$-periodic H-fraction for
     $G^{(3)}(q)$.
   - *Reason*: An H-fraction with outer numerator $+1$ has constant term $+1$, whereas
     $G^{(3)}(q) = (G(q) - 1 - q^2)/q^3 = -1 + 2q - 4q^2 + \cdots$ has constant term $-1$ (and
     matches $\Delta_1^{(3)}(G) = -1$ in `Eq. (1.17)`).
   - *Formal witness & repair* (`Papers/arxiv_2312_17009/GoldenRatio.lean`):
     `Papers.arxiv_2312_17009.pos_hFraction_goldenShift3_eq_neg` proves the $+1$ H-fraction
     equals $-G^{(3)}(q)$, `Papers.arxiv_2312_17009.goldenShift_three_ne_pos_hFraction` proves
     it differs from $G^{(3)}(q)$, and `Papers.arxiv_2312_17009.goldenShift_three_eq_hFraction`
     establishes $G^{(3)}(q)$ with outer numerator $v_0 = -1$.

4. **Eighth companion polynomial $U_8$ in `Lemma 3.8` / `Eq. (3.11)` in proof (`main.tex:1476–1484`)**
   - *Compiled claim*: In the $8$-periodic H-fraction parameter table `Eq. (3.11)` for
     $S^{(1)}(q)$ (`main.tex:1479–1481`), prints $k_7 = 0$ together with the eighth companion
     polynomial $U_8(q) = q$ (0-indexed $U_7(q) = q$ in `silverShift1UPrinted`).
   - *Reason*: H-fraction admissibility requires $\deg(U_8) \le k_7 = 0$, and the eighth
     denominator of the display in Lemma 3.8 (`main.tex:1438`) is $1 + q^2 S^{(1)}(q) = 1 + q \cdot 0 +
     q^2 S^{(1)}(q)$ rather than $1 + q^2 + q^2 S^{(1)}(q)$, so setting the eighth polynomial to
     $q$ produces a series unequal to $S^{(1)}(q)$.
   - *Formal witness & repair* (`Papers/arxiv_2312_17009/SilverRatio.lean`):
     `Papers.arxiv_2312_17009.not_isHFractionAdmissible_silverShift1UPrinted` and
     `Papers.arxiv_2312_17009.silverShift_one_ne_hFraction_printed` refute admissibility and
     equality for the printed eighth entry $q$, and
     `Papers.arxiv_2312_17009.silverShift_one_eq_hFraction` establishes the $8$-periodic
     H-fraction with eighth entry $0$ (`silverShift1U 7 = 0`).

5. **Bottom denominator in `Lemma 4.6` (`main.tex:1843–1861`)**
   - *Compiled claim*: Prints two continued fractions for $B^{(1)}(q)$ whose bottom denominators
     are $1 + q^2 B^{(1)}(q)$ and $1 + q + q^3 B^{(2)}(q)$.
   - *Reason*: Since $B^{(1)}(q) = 1 + q B^{(2)}(q)$, substituting gives
     $1 + q^2 B^{(1)}(q) = 1 + q^2 + q^3 B^{(2)}(q) \neq 1 + q + q^3 B^{(2)}(q)$.
   - *Formal witness & repair* (`Papers/arxiv_2312_17009/BronzeRatio.lean`):
     `Papers.arxiv_2312_17009.bronzeShift_one_ne_unrepaired_flight_two` refutes the denominator
     $1 + q + q^3 B^{(2)}(q)$, while `Papers.arxiv_2312_17009.bronzeShift_one_eq_flight_self`
     and `Papers.arxiv_2312_17009.bronzeShift_one_eq_flight_two` prove the fixed-point form and
     repaired denominator $1 + q^2 + q^3 B^{(2)}(q)$.

6. **Non-uniqueness of $12$-periodic Somos-6 recovery for $\ell = 1, 2$ (`Subsection 4.5(b)`, `main.tex:1939–1941`)**
   - *Compiled claim*: States that for the silver ratio $S(q)$ (rows $\ell \in \{0, 1, 2, 3\}$), the
     Somos-6 recurrence together with $12$-periodicity uniquely recovers the full Hankel sequence
     from its first $6$ terms.
   - *Reason*: Because consecutive zeros occur at spacing $6$ in rows $\ell = 1, 2$, dividing by
     $a_n = 0$ leaves free choices: distinct $12$-periodic $\{-1, 0, 1\}$-valued Somos-6 sequences
     match $\Delta_m^{(\ell)}(S)$ even for all $m < 8$ yet differ at $n = 8$.
   - *Formal witness & repair* (`Papers/arxiv_2312_17009/SilverRatio.lean`):
     `Papers.arxiv_2312_17009.somos6_silver_one_nonunique_counterexample` and
     `Papers.arxiv_2312_17009.somos6_silver_two_nonunique_counterexample` exhibit the explicit
     $12$-periodic $\{-1, 0, 1\}$-valued counterexamples for $\ell = 1, 2$; uniqueness holds for
     $\ell = 0, 3$ (`eq_hankelDet_silverQSeries_zero_of_somos6`,
     `eq_hankelDet_silverQSeries_three_of_somos6`) and is restored for $\ell = 1, 2$ by adding
     $a_8 = 1$ (`eq_hankelDet_silverQSeries_one_of_somos6`,
     `eq_hankelDet_silverQSeries_two_of_somos6`).

7. **Non-uniqueness of $40$-periodic Somos-10 recovery for $P(q)$ (`Subsection 4.5(d)`, `main.tex:1960–1961`)**
   - *Compiled claim*: States that for $y_4 = \sqrt{5} + 2$, the order-$10$ Gale-Robinson
     recurrence (Somos-10) together with $40$-periodicity recovers each of the six Hankel
     sequences $\Delta_n^{(\ell)}(P)$ ($\ell < 6$) from its $10$ initial values.
   - *Reason*: Consecutive zeros at spacing $10$ prevent Somos-10 steps from determining later
     entries even among $40$-periodic $\{-1, 0, 1\}$-valued sequences.
   - *Formal witness* (`Papers/arxiv_2312_17009/PlatinumRatio.lean`):
     `Papers.arxiv_2312_17009.somos10_platinum_nonunique_counterexample` constructs, for every
     $\ell < 6$, a $40$-periodic $\{-1, 0, 1\}$-valued Somos-10 sequence agreeing with
     $\Delta_m^{(\ell)}(P)$ for all $m < 10$ yet differing at some $m < 40$.

8. **Top numerator exponent in `Proposition 5.3(ii)` (`main.tex:2053–2069`)**
   - *Compiled claim*: Displays $q^n$ as the top numerator of the C-fraction for $[1/n]_q$.
   - *Reason*: By the proof formula $[1/n]_q = 1/[n]_{q^{-1}} = q^{n-1}/[n]_q$ and `Example 5.4`
     ($q^2, q^3, q^4$ for $n = 3, 4, 5$), the top numerator is $q^{n-1}$.
   - *Formal witness & repair* (`Papers/arxiv_2312_17009/RationalContinuedFractions.lean`):
     `Papers.arxiv_2312_17009.qRealSeries_one_div_nat_ne_printed_pow` (and
     `qRealSeries_one_third_ne_printed_pow` at $n = 3$) prove the printed $q^n$ expression differs
     from $[1/n]_q$ for every $n \ge 1$, while
     `Papers.arxiv_2312_17009.qRealSeries_one_div_nat_eq_finCFraction` proves the repaired
     C-fraction with top numerator $q^{n-1}$.

## Source & Attribution

- **Title**: *Continued fractions for $q$-deformed real numbers, $\{-1,0,1\}$-Hankel determinants, and Somos-Gale-Robinson sequences*
- **Author(s)**: Valentin Ovsienko, Emmanuel Pedon
- **Copyright**: Copyright © 2023–2025 Valentin Ovsienko, Emmanuel Pedon (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.17009 (`arXiv:2312.17009v2`); DOI: https://doi.org/10.1016/j.aam.2024.102788; Advances in Applied Mathematics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized definitions, theorems, propositions, lemmas, corollaries, and experimental facts are
proved inside `namespace Papers.arxiv_2312_17009` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with zero `sorry`s and zero extra axioms. Unproved Conjecture 1.9
is formalized as the `Prop` predicate `MetallicGaleRobinsonConjecture` together
with unconditional machine-checked proofs for $k \in \{1, 2, 3, 4\}$.

Note two documented mathematical caveats relative to the compiled LaTeX source (`main.tex`):
- Eight compiled claims/displays in `arXiv:2312.17009` require repairs as printed (detailed in
  `## Formalization Notes`), for each of which we commit both a formal counterexample to
  the literal printed version and a proof of the amended version.
- The remark in Section 2.2 noting complex analytic / convergence radius properties of $[x]_q$
  (attributing Morier-Genoud–Ovsienko and Leclere–Morier-Genoud–Ovsienko–Veselov) lies outside the
  formal power-series results proved in this paper; the algebraic, continued-fraction, $\mathrm{PSL}(2,\mathbb{Z})$-invariance, gap, metallic, Hankel-determinant, and Somos/Gale-Robinson results are formalized in full.

## Module Map

| Module | Paper Sections | Contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2312_17009/` | Umbrella | Re-exports all 11 paper modules |
| `Papers/arxiv_2312_17009/QReal.lean` | §§1.2, 2.1, 2.2 | $[n]_q$, $[x]_q$ formal power series, Farey/continued-fraction recurrence, golden & silver expansions |
| `Papers/arxiv_2312_17009/ModularInvariance.lean` | §§2.1, 2.2 | $\mathrm{PSL}(2,\mathbb{Z})$ action $(R_q, S_q, T_q)$, Burau/matrix invariants, modular invariance of $[x]_q$ |
| `Papers/arxiv_2312_17009/GapTheorem.lean` | §2.3 | Gap theorem (`Theorem 2.4`) sharp interval characterization + $\sqrt{2}$ counterexample |
| `Papers/arxiv_2312_17009/Metallic.lean` | §§1.2, 2.1, 2.4 | Metallic irrationals $y_n$, functional equations, `metallicQSeries`, signed gap coefficients (`Eq. (2.11)` counterexample) |
| `Papers/arxiv_2312_17009/SuperDeltaMetallic.lean` | §§1.2, 3.2, 4.1 | `1`-periodic super $\delta$-fractions for all $[y_n]_q$ (`Theorem 3.2`) and shifted Hankel relation (`Proposition 4.1`) |
| `Papers/arxiv_2312_17009/GoldenRatio.lean` | §§1.2–1.4, 3.3, 4.2, 4.5a | $G(q)$ C/J/H-fractions, $\Delta_n^{(\ell)}(G)$ ($\ell \le 4$), uniqueness (`Theorem 1.7`), Somos-4 recovery, $G^{(3)}$ sign repair |
| `Papers/arxiv_2312_17009/SilverRatio.lean` | §§1.3–1.4, 3.4, 4.3, 4.5b, 5.1–5.2 | $S(q)$ H/J/7-glide C-fractions, $\Delta_n^{(\ell)}(S)$ ($\ell \le 4$), Somos-6 recovery & $\ell=1,2$ counterexamples, $U_8$ repair |
| `Papers/arxiv_2312_17009/BronzeRatio.lean` | §§4.4, 4.5c | $B(q) = [y_3]_q$ 14-periodic H-fraction, Lemma 4.6 denominator repair, $\Delta_n^{(\ell)}(B)$ ($\ell \le 5$), order-8 Gale-Robinson |
| `Papers/arxiv_2312_17009/PlatinumRatio.lean` | §§4.4, 4.5d | $P(q) = [y_4]_q$ 20-periodic H-fraction, $\Delta_n^{(\ell)}(P)$ ($\ell < 6$), order-10 Gale-Robinson, Somos-10 non-uniqueness counterexamples |
| `Papers/arxiv_2312_17009/RationalContinuedFractions.lean` | §§5.3, 5.4 | C-fractions for $[n]_q$ and $[1/n]_q$ (exponent $q^{n-1}$ repair + examples) and $q$-rationals $[2/5]_q, [3/5]_q$ |
| `Papers/arxiv_2312_17009/GaleRobinsonConjecture.lean` | §§1.1, 1.3, 1.4 | Catalan & Motzkin C/J-fractions & Hankels, general Somos-4 map, Conjecture 1.9 verified for $k \in \{1, 2, 3, 4\}$ |

Upstream paper-independent library additions:
- `PaperLib.RingTheory.PowerSeries.HankelFraction`: head-unrestricted periodic `cfLimit`,
  C/S/J/super-$\delta$/H-fractions, Han's Hankel determinant formula, and Catalan/Motzkin Hankel API.
