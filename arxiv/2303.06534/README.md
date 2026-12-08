# Every Arithmetic Progression Contains Infinitely Many $b$-Niven Numbers

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Joshua Harrington, Matthew Litman, and Tony W. H. Wong
- **Publication**: *Bull. Aust. Math. Soc.* **109** (2024), 409–413 (DOI: `10.1017/S0004972723000758`)
- **e-Print**: `arXiv:2303.06534v1` (`arXiv:2303.06534v1`)
- **LaTeX Source**: `main.tex`
- **Umbrella Module**: [`Papers/arxiv_2303_06534/`](Papers/arxiv_2303_06534/) (`Papers.arxiv_2303_06534`)

## Source & Attribution

- **Title**: *Every arithmetic progression contains infinitely many $b$-Niven numbers*
- **Author(s)**: Joshua Harrington, Matthew Litman, Tony W. H. Wong
- **Copyright**: Copyright © 2023 Joshua Harrington, Matthew Litman, Tony W. H. Wong (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06534 (`arXiv:2303.06534v1`); DOI: https://doi.org/10.1017/S0004972723000758; Bull. Aust. Math. Soc. 109 (2024) 409-413
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every formalizable compiled mathematical definition, lemma, proposition, and theorem in
`main.tex`
(Sections 1 and 2, stopping at `\end{document}` and excluding commented-out `\iffalse...\fi` and
`%`-commented draft blocks) is formalized with zero `sorry`s.

## Section-to-Module Map

| Paper Location | Mathematical Content | Lean Module & Declarations |
| :--- | :--- | :--- |
| Section 1 | Base-$b$ digits, $s_b(n)$, and $b$-Niven numbers | [`Defs.lean`](Papers/arxiv_2303_06534/Defs.lean): `Papers.arxiv_2303_06534.IsNiven`, `Papers.arxiv_2303_06534.sum_digits_eq_sum_Icc_natFloor_logb`, `Papers.arxiv_2303_06534.eq_sum_Icc_natFloor_logb_digit` |
| Section 2 | Signed Frobenius coin representation | [`Defs.lean`](Papers/arxiv_2303_06534/Defs.lean): `Papers.arxiv_2303_06534.exists_nat_add_mul_eq_of_same_sign`, `Papers.arxiv_2303_06534.exists_add_mul_eq_of_coprime` |
| Section 2 | Congruence invariance $d \mid u \iff d \mid s_b(u)$ for $d \mid b - 1$ | [`Defs.lean`](Papers/arxiv_2303_06534/Defs.lean): `Papers.arxiv_2303_06534.dvd_iff_dvd_sum_digits_of_dvd_sub_one` |
| Section 2 | Ceiling-log digit-sum bound $s_b(n') \leq (b - 1)\lceil \log_b n \rceil$ | [`Defs.lean`](Papers/arxiv_2303_06534/Defs.lean): `Papers.arxiv_2303_06534.sum_digits_le_mul_ceil_logb`, `Papers.arxiv_2303_06534.sum_digits_le_mul_clog_of_one_le` |
| Section 2 ($\mathcal{S}_{m,r}$) | Positive arithmetic progressions $\{mx + r : x \in \mathbb{Z}_{>0}\}$ | [`Defs.lean`](Papers/arxiv_2303_06534/Defs.lean): `Papers.arxiv_2303_06534.arithProgPos` |
| Section 2 | Asymptotic threshold bound $k_0(b,m,r)$ | [`Existence.lean`](Papers/arxiv_2303_06534/Existence.lean): `Papers.arxiv_2303_06534.exists_threshold_clog_bound`, `Papers.arxiv_2303_06534.exists_threshold_ceil_logb_bound` |
| Section 2 | Existence of a $b$-Niven number when $\gcd(s_b(m), s_b(r)) = \gcd(s_b(m), s_b(r), b - 1)$ | [`Existence.lean`](Papers/arxiv_2303_06534/Existence.lean): `Papers.arxiv_2303_06534.radixSpread`, `Papers.arxiv_2303_06534.carryBreakStep`, `Papers.arxiv_2303_06534.exists_isNiven_in_arithProgPos_of_gcd_eq` |
| Section 2 | Product digit-sum carry identity $s_b(yn) = y s_b(n) + z(b - 1)$ | [`Defs.lean`](Papers/arxiv_2303_06534/Defs.lean): `Papers.arxiv_2303_06534.exists_int_sum_digits_mul_eq` |
| Section 2 | Existence of a positive multiple $\overline{m}$ reducing $\gcd(s_b(\overline{m}), s_b(r))$ to $d$ | [`Multiples.lean`](Papers/arxiv_2303_06534/Multiples.lean): `Papers.arxiv_2303_06534.exists_mul_gcd_sum_digits_eq`, `Papers.arxiv_2303_06534.propMultiple_overflow_counterexample` |
| Section 2 (Main Theorem) | Infinitely many $b$-Niven numbers in $\mathcal{S}_{m,r}$ | [`MainTheorem.lean`](Papers/arxiv_2303_06534/MainTheorem.lean): `Papers.arxiv_2303_06534.exists_isNiven_in_arithProgPos`, `Papers.arxiv_2303_06534.infinite_setOf_isNiven_in_arithProgPos`, witness theorems |

## Formalization Notes

All compiled theorem, proposition, and lemma statements in
`main.tex`
(`arXiv:2303.06534v1`) hold verbatim under the paper's standing assumptions ($b \ge 2$, $m > 0$,
$r > 0$) and are formalized without modification or additional hypotheses. One intermediate
construction step in the proof of Proposition  requires an additional
non-overflow bound:

- **Leading-digit carry overflow in the construction of $m^*$** (`main.tex:215–217`, `arXiv:2303.06534v1`, proof of ):
  Line 215 selects $m''$ solely as a multiple of $m'$ whose leading base-$b$ digit satisfies
  $\nu_b(m'', \lfloor \log_b m'' \rfloor) \ge b / 2$, sets $m^* = b^2 m'' + m'$, and concludes
  that $\nu_b(m^*, \lfloor \log_b m^* \rfloor) \ge b / 2$. When $m''$ is sufficiently close to the
  next power of $b$ and $m' \ge b^2$, adding $m'$ can generate a carry across the leading digits of
  $b^2 m''$ so that $\lfloor \log_b m^* \rfloor = \lfloor \log_b(b^2 m'') \rfloor + 1$ and the
  leading digit of $m^*$ drops strictly below $b / 2$. (Additionally, on line 217, choosing
  $j > 0$ rather than $j \ge 0$ guarantees $\overline{m} > 0$ even when $g = h = 0$ and
  $s_b(r) \mid y$.)
  - **Counterexample in Lean**: `Papers.arxiv_2303_06534.propMultiple_overflow_counterexample` in
    [`Multiples.lean`](Papers/arxiv_2303_06534/Multiples.lean) proves under standard Lean axioms that for
    $(b, m, a, m', m'') = (10, 101, 9, 909, 9999)$ — where $i_0 = 0$, $m' = 9 \cdot 101$ satisfies
    $\nu_{10}(909, 0) = 9 \ge 5$ and $\nu_{10}(909, 1) = 0 \ne 9$, and $m'' = 11 \cdot 909$ has
    leading digit $\nu_{10}(9999, 3) = 9 \ge 5$ — the integer
    $m^* = 10^2 \cdot 9999 + 909 = 1000809$ has leading base-$10$ digit
    $\nu_{10}(1000809, 6) = 1 < 5$.
  - **Repaired construction**: Choosing $K = \mathrm{len}_b(m')$ (so $m' < b^K$),
    $d_{\min} = \lceil b / 2 \rceil$, and $m'' = \lceil d_{\min} b^{K+1} / m' \rceil \cdot m'$
    ensures $d_{\min} b^{K+1} \le m'' < d_{\min} b^{K+1} + b^K$, so $m^* = b^2 m'' + m'$ satisfies
    $d_{\min} b^{K+3} \le m^* < (d_{\min} + 1) b^{K+3} \le b^{K+4}$ without leading-digit carry
    overflow (`exists_good_mStar` in [`Multiples.lean`](Papers/arxiv_2303_06534/Multiples.lean)). Together with $j > 0$,
    this proves  (`Papers.arxiv_2303_06534.exists_mul_gcd_sum_digits_eq`)
    unconditionally.
