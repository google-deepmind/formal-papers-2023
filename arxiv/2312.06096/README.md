# Formalization of *On quotients of numerical semigroups for almost arithmetic progressions* (`arXiv:2312.06096`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record the compiled-source statement discrepancy and minor typographical note
identified while formalizing Feihu Liu, *On quotients of numerical semigroups for almost
arithmetic progressions* (`arXiv:2312.06096`, staged source
`main.tex`, dated `2023-12-11` in `SOURCE_LICENSE.txt`; no separate
`vN` revision tag is recorded). Only compiled TeX strictly preceding `\end{document}` (line 507)
is considered; `%`-commented lines are excluded.

### Statement Discrepancy (with Counterexamples and Adjusted formulation)

#### Section 1 / Section 3, Theorem  (`main.tex`, lines 176–193, proof lines 375–391, and line 400 specializations)

- **Compiled source statement**: Let $A = (a, ha + (K + 1)d, ha + (K + 2)d, \dots, ha + kd)$ with
  $\gcd(A) = 1$, $a, h, d, K, k, p \in \mathbb{P}$, $K \le \frac{k - 1}{2}$, $a \ge 2$, and
  $p \mid a$. In the $p \le K$ branch ($c := \lfloor K / p \rfloor \ge 1$), the theorem states:
  $$F\!\left(\frac{\langle A \rangle}{p}\right) = \left\lceil \frac{a + \lfloor K/p \rfloor p}{k} \right\rceil \frac{ha}{p} + \frac{a(d - 1)}{p} + \left\lfloor \frac{K}{p} \right\rfloor d,$$
  $$g\!\left(\frac{\langle A \rangle}{p}\right) = h\left(\sum_{r=1}^{\lfloor K/p \rfloor} \left\lceil \frac{a + rp}{k} \right\rceil + \sum_{r=\lfloor K/p \rfloor + 1}^{\frac{a}{p} - 1} \left\lceil \frac{rp}{k} \right\rceil\right) + \frac{(a - p)(d - 1)}{2p} + \left\lfloor \frac{K}{p} \right\rfloor d.$$
  Line 400 states the $p = 1$ (Liu–Xin) and $p = h = 1$ (Komatsu) specializations of the $p \le K$
  formulas.
- **Note**: In lines 375–390, the proof sets $c = \lfloor K/p \rfloor$ and partitions the
  nonzero residue indices $1 \le r \le \frac{a}{p} - 1$ into $\{1, \dots, c\}$ and
  $\{c + 1, \dots, \frac{a}{p} - 1\}$, taking $\max_{0 \le r \le a/p - 1} N_{dr,p} = N_{dc,p}$. That
  requires $c \le \frac{a}{p} - 1$, equivalently $\lfloor K/p \rfloor < a / p$, or $K < a$ (since
  $p \mid a$). When $a \le K$ (for example $a = K$), every residue $r \in \{1, \dots, a/p - 1\}$
  already satisfies $rp \le a - p < K$, so the nonzero residue index set stops at $r = a/p - 1$
  rather than reaching $c = \lfloor K/p \rfloor \ge a/p$: the actual Frobenius element is
  $N_{d(a/p - 1), p}$ and only $a/p - 1$ nonzero terms (not $c$) receive the $+ d \frac{a}{p}$
  offset in the genus sum. Consequently, the Liu–Xin ($p = 1$) and Komatsu ($p = h = 1$)
  specializations at line 400 also require $K < a$.
- **Compiling Lean counterexamples and universal negations**
  (`Papers/arxiv_2312_06096/InitialGapsExamples.lean`, all proved under standard Lean axioms):
  Each counterexample satisfies every printed standing and local hypothesis of 
  (`2 ≤ a`, `0 < h, d, K, k, p`, `K ≤ (k - 1) / 2`, `p ∣ a`, `p ≤ K`, `gcd(A) = 1`):
  - `Papers.arxiv_2312_06096.not_initialGaps_without_lt_two`: for $a = K = 2$,
    $h = d = p = 1$, $k = 5$ ($A = (2, 5, 6, 7)$), $\langle A \rangle / 1 = \{0, 2, 4, 5, 6, \dots\}$
    has actual Frobenius number $F = 3 \ne 4$ and genus $g = 2 \ne 4$ (and refutes the printed
    $p = h = 1$ Komatsu/Liu–Xin specialization without $K < a$).
  - `Papers.arxiv_2312_06096.not_initialGaps_without_lt_four`: for $a = K = 4$,
    $h = d = p = 1$, $k = 9$ ($A = (4, 9, 10, 11, 12, 13)$), $\langle A \rangle / 1$ has actual
    Frobenius number $F = 7 \ne 8$ and genus $g = 6 \ne 8$.
  - `Papers.arxiv_2312_06096.not_initialGaps_without_lt_four_p_two`: for $a = K = 4$,
    $h = d = 1$, $k = 9$, $p = 2$ ($1 < p \le K$), $\langle A \rangle / 2 = \langle 2, 5 \rangle$
    has actual Frobenius number $F = 3 \ne 4$ and genus $g = 2 \ne 4$.
  - `Papers.arxiv_2312_06096.not_forall_initialGaps_frobenius_without_lt` and
    `Papers.arxiv_2312_06096.not_forall_initialGaps_genus_without_lt`: universal negations of
    the unguarded $p \le K$ Frobenius and genus formulas without $K < a$.
- **Sharp amended theorems**
  (`Papers/arxiv_2312_06096/InitialGaps.lean` and `Papers/arxiv_2312_06096/InitialGapsExamples.lean`):
  - `Papers.arxiv_2312_06096.numericalFrobenius_numericalQuotient_initialGaps_gt` and
    `Papers.arxiv_2312_06096.numericalGenus_numericalQuotient_initialGaps_gt`: the $p > K$ branch
    holds unconditionally without $K < a$.
  - `Papers.arxiv_2312_06096.numericalFrobenius_numericalQuotient_initialGaps_le` and
    `Papers.arxiv_2312_06096.numericalGenus_numericalQuotient_initialGaps_le` (plus the piecewise
    combined theorems `Papers.arxiv_2312_06096.numericalFrobenius_numericalQuotient_initialGaps`
    and `Papers.arxiv_2312_06096.numericalGenus_numericalQuotient_initialGaps`): adding
    `hKa : K < a` yields the exact printed $p \le K$ and piecewise formulas.
  - `Papers.arxiv_2312_06096.numericalFrobenius_initialGaps`,
    `Papers.arxiv_2312_06096.numericalGenus_initialGaps`,
    `Papers.arxiv_2312_06096.numericalFrobenius_initialGaps_one`, and
    `Papers.arxiv_2312_06096.numericalGenus_initialGaps_one`: repaired $p = 1$ (Liu–Xin) and
    $p = h = 1$ (Komatsu) specializations under $K < a$, with boundary sharpness at $K = a - 1$
    verified in `Papers.arxiv_2312_06096.sharpness_initialGaps_le_K_eq_sub_one`
    ($a = 3, K = 2, k = 5, d = h = p = 1$).

### Minor Typographical Notes

- **Section 3 Example (`main.tex`, line 337, following )**: For
  $A = (84, 353, 454, 555, 656)$ ($a = 84, h = 3, d = 101, k = 4$), the sentence
  `"If $p=14$, then $F\left(\frac{\langle A\rangle}{21}\right)=823$ and $g\left(\frac{\langle A\rangle}{21}\right)=412$."`
  prints `/ 21` instead of `/ 14` in the display formula; the reported numerical values $823$ and
  $412$ are the exact Frobenius number and genus of $\langle A \rangle / 14$ (formalized in
  `Papers.arxiv_2312_06096.numericalFrobenius_numericalQuotient_almostArith_84_14` and
  `Papers.arxiv_2312_06096.numericalGenus_numericalQuotient_almostArith_84_14`), while the next
  sentence correctly evaluates $p = 21$ to $491$ and $249$
  (`Papers.arxiv_2312_06096.numericalFrobenius_numericalQuotient_almostArith_84_21` and
  `Papers.arxiv_2312_06096.numericalGenus_numericalQuotient_almostArith_84_21`).

## Source & Attribution

- **Title**: *On quotients of numerical semigroups for almost arithmetic progressions*
- **Author(s)**: Feihu Liu
- **Copyright**: Copyright © 2023 Feihu Liu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.06096 (`arXiv:2312.06096v1`); DOI: https://doi.org/10.1142/S0218196725500341; Published (math.NT, DOI 10.1142/S0218196725500341)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

- **Scope**: Formalizes every formalizable definition, lemma, proposition, theorem, corollary, worked example, specialization remark, and Section 4 concluding remark in the compiled body of `main.tex` (Sections 1–4, dated `2023-12-11` in `SOURCE_LICENSE.txt` with no separate `vN` revision tag recorded, stopping strictly at `\end{document}` at line 507 and excluding `%`-commented lines), building on canonical numerical-semigroup carriers in `PaperLib.NumberTheory.NumericalSemigroup.Apery` and `PaperLib.NumberTheory.NumericalSemigroup.PseudoFrobenius`.
- **Discrepancy, adjusted formulation, and typographical note**:
  - The `p ≤ K` branch of Theorem  (`main.tex`, lines 176–193 and proof lines 375–391) — and hence its Liu–Xin (`p = 1`) and Komatsu (`p = h = 1`) specializations at `line 400` — requires the upper bound `K < a` (so that `⌊K / p⌋ ≤ a / p - 1`). Without `K < a`, the `p ≤ K` formulas fail whenever `a ≤ K` (refuted for both `p = 1` and `1 < p ≤ K`), whereas the `p > K` branch holds unconditionally without `K < a`. Compiling counterexamples, universal negations, sharpness at `K = a - 1`, and the sharp amended theorems are documented in `## Formalization Notes`.
  - At `main.tex:337` (the worked example for ), the `p = 14` case prints `\langle A\rangle / 21` in the display formula for the values `823` and `412` (which are the exact values for `⟨A⟩ / 14`), before evaluating `p = 21` (`491` and `249`) in the following sentence; see `## Formalization Notes`.

## Section-to-Module Mapping

| Source section / label | Mathematical content | Lean module / declarations |
|:--- |:--- |:--- |
| Section 1 (`lines 134–150`), Section 2 (, `lines 221–236`) | Quotient numerical semigroups `S / p`, proportionally modular semigroups `S(a, b, c)`, two-generator quotient formulas, Apéry elements `aperyElem`, and coprime residue-class Selmer–Brauer–Shockley formulas | [`Quotient.lean`](Papers/arxiv_2312_06096/Quotient.lean) (`numericalQuotient`, `propModSemigroup`, `numericalQuotient_closure_pair`, `numericalFrobenius_numericalQuotient_closure_pair`, `numericalGenus_numericalQuotient_closure_pair`, `aperyElem`, `numericalFrobenius_eq_sup_aperyElem_mul`, `numericalGenus_cast_rat_eq_aperyElem_mul`) |
| Section 2, Section 4 (`lines 449–451`) | Guarded minimum coefficient-sum problem `O_B(M)` over `ℤ` and `ℕ`, intermediate candidate `N_{dr,p}(m)`, and Apéry-set reduction over `ℤ` (`d ≠ 0, ha + d bᵢ > 0`) and `ℕ` | [`Reduction.lean`](Papers/arxiv_2312_06096/Reduction.lean) (`minIntCoeffSum`, `minCoeffSum`, `quotientAperyCand`, `natQuotientAperyCand`, `isLeast_aperyElem_numericalQuotient_int`, `isLeast_aperyElem_numericalQuotient`) |
| Section 2, Section 4 (`lines 449–451`) | Multiplier scaling theorems for `⟨a, d b₁, …, d bₖ⟩ / p`, `p = 1` specialization, and negative-`d` counterexamples showing failure of the positive-`d` almost arithmetic progression formula | [`Scaling.lean`](Papers/arxiv_2312_06096/Scaling.lean) (`aperyElem_numericalQuotient_closure_mul`, `numericalFrobenius_numericalQuotient_closure_mul`, `numericalGenus_numericalQuotient_closure_mul`, `numericalFrobenius_closure_mul`, `numericalGenus_closure_mul`, `not_almostArith_frobenius_neg_one`, `not_almostArith_frobenius_neg_p_gt_one`) |
| Sections 1 & 3 (, , Ex. `line 337`, `line 343`) | Quotients of almost arithmetic progressions `⟨a, ha + d, …, ha + kd⟩ / p`, `h = 1, p ∣ a` partial solution to Open Problem , `a = 84` worked examples (`p = 14, 21`), and Selmer (`p = 1`) / Roberts–Brauer (`p = h = 1`) specializations | [`AlmostArith.lean`](Papers/arxiv_2312_06096/AlmostArith.lean) (`minCoeffSum_range_succ`, `aperyElem_numericalQuotient_almostArith`, `numericalFrobenius_numericalQuotient_almostArith`, `numericalGenus_numericalQuotient_almostArith`, `numericalFrobenius_numericalQuotient_arith`, `numericalGenus_numericalQuotient_arith`) |
| Sections 1 & 3 (, `lines 176–193, 347–392`) | Almost arithmetic progressions with initial gaps `⟨a, ha + (K + 1) d, …, ha + kd⟩ / p`, `O_B(M)` evaluation, unconditional `p > K` branch, and sharp repaired `p ≤ K` and piecewise formulas under `K < a` | [`InitialGaps.lean`](Papers/arxiv_2312_06096/InitialGaps.lean) (`minCoeffSum_initialGaps`, `numericalFrobenius_numericalQuotient_initialGaps_gt`, `numericalGenus_numericalQuotient_initialGaps_gt`, `numericalFrobenius_numericalQuotient_initialGaps_le`, `numericalGenus_numericalQuotient_initialGaps_le`, `numericalFrobenius_numericalQuotient_initialGaps`, `numericalGenus_numericalQuotient_initialGaps`) |
| Sections 1 & 3 (, Ex. `lines 395–398`, `line 400`) | Counterexamples (`p = 1` and `p = 2`) and universal negations without `K < a`, standing-hypothesis non-vacuity checks, `a = 86` & `a = 300` examples, Liu–Xin & Komatsu specializations (under `K < a`), and `K = a - 1` sharpness witness | [`InitialGapsExamples.lean`](Papers/arxiv_2312_06096/InitialGapsExamples.lean) (`not_initialGaps_without_lt_two`, `not_initialGaps_without_lt_four`, `not_initialGaps_without_lt_four_p_two`, `not_forall_initialGaps_frobenius_without_lt`, `not_forall_initialGaps_genus_without_lt`, `exists_initialGaps_standing_hypotheses_gt`, `exists_initialGaps_standing_hypotheses_le`, `numericalQuotient_initialGaps_example_gt`, `numericalQuotient_initialGaps_example_le`, `numericalFrobenius_initialGaps`, `numericalFrobenius_initialGaps_one`, `sharpness_initialGaps_le_K_eq_sub_one`) |
| Sections 1 & 3 (, Ex. `line 416`) | Symmetric-pair quotients `⟨a, ha - d, ha + d⟩ / p`, `O_B(M)` for `B = (-1, 1)`, rational and cleared-denominator genus identities, and `a = 1120` worked example | [`SymmetricPair.lean`](Papers/arxiv_2312_06096/SymmetricPair.lean) (`minIntCoeffSum_symm_pair`, `aperyElem_numericalQuotient_symm_pair`, `numericalFrobenius_numericalQuotient_symm_pair`, `numericalGenus_numericalQuotient_symm_pair`, `two_mul_mul_numericalGenus_numericalQuotient_symm_pair`, `example_numericalQuotient_symm_pair`) |
| Sections 1 & 3 (, Ex. `line 445`) | Odd-term almost arithmetic progression quotients `⟨a, ha + d, ha + 3d, …, ha + (2k + 1)d⟩ / p` and `a = 33` worked example | [`OddTerms.lean`](Papers/arxiv_2312_06096/OddTerms.lean) (`minCoeffSum_odd_terms`, `aperyElem_numericalQuotient_odd_terms`, `numericalFrobenius_numericalQuotient_odd_terms_eq_div`, `numericalFrobenius_numericalQuotient_odd_terms`, `example_numericalQuotient_odd_terms`) |
| Umbrella | Public re-export of all paper modules | [`Papers/arxiv_2312_06096/`](Papers/arxiv_2312_06096/) |

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2312_06096'
lake exe axioms --module 'Papers.arxiv_2312_06096'
```
