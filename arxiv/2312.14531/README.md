# Bounds for the Quartic Weyl Sum (`arXiv:2312.14531`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of D. R. Heath-Brown's unconditional improvement of the Weyl bound for
quartic exponential sums at quadratic irrational arguments:
$$
  S_4(\alpha, N) = \sum_{1 \le n \le N} e(\alpha n^4) \ll_{\varepsilon, \alpha} N^{5/6 + \varepsilon}
$$
for every real quadratic irrational $\alpha \in \mathbb{R} \setminus \mathbb{Q}$ and every
$\varepsilon > 0$.

## Formalization Notes

This section records statement discrepancies identified in the LaTeX source
`main.tex` (`arXiv:2312.14531v3`) together with formal
counterexamples (proved under standard Lean axioms) and the amended statements used in the
formalization.

### 1. Missing Factor of 2 in the Quartic Difference Identity (Section 2–3)

- **Source locations (`arXiv:2312.14531v3`, `main.tex`)**:
  - Section 2, proof of Lemma 1 (`main.tex`, line 185): claims
    $$(n + 2 h_1 q_1)^4 - (n + 2 h_2 q_1)^4 = (m + h q_1)^4 - (m - h q_1)^4 = 4 h q_1 (m^3 + h^2 q_1^2 m)$$
    with $m = n + (h_1 + h_2) q_1$ and $h = h_1 - h_2$.
  - Section 2, Lemma 1 (`main.tex`, lines 159, 190, and 194): carries the factor `4` into
    $\Sigma(q_2; 4 a h, 4 a h^3 q_1^2; I)$ and $e_{q_2}(4 a h (m^3 + h^2 q_1^2 m))$.
  - Section 3, Eq. (4) (`main.tex`, lines 201–205): carries the factor `4` into
    $d = (q_2, 4 h)$, $4 a h = d u$, $4 a h^3 q_1^2 = d v$, and
    $\Sigma(q_2; 4 a h, 4 a h^3 q_1^2; I) = \Sigma(r; u, v; I)$.
  - Section 3, proof of Theorem 2 (`main.tex`, line 266): carries the factor `4` into
    $r = q_2 / (q_2, 4 h)$.

- **Note**:
  By the binomial expansion,
  $$(m + h q_1)^4 - (m - h q_1)^4 = 2 (4 m^3 h q_1 + 4 m h^3 q_1^3) = 8 h q_1 (m^3 + h^2 q_1^2 m),$$
  which differs from the printed right-hand side by a factor of $2$.

- **Formal counterexamples (standard Lean axioms)**:
  - `Papers.arxiv_2312_14531.erratum_diff_pow_four_identity_false`
    (`Papers/arxiv_2312_14531/Defs.lean`): refutes the universal identity
    `(m + h * q₁) ^ 4 - (m - h * q₁) ^ 4 = 4 * h * q₁ * (m ^ 3 + h ^ 2 * q₁ ^ 2 * m)` at
    `m = 1`, `h = 1`, `q₁ = 1` (LHS $= 16 \ne 8 =$ RHS).
  - `Papers.arxiv_2312_14531.erratum_exp_step_false`
    (`Papers/arxiv_2312_14531/Defs.lean`): refutes the resulting exponential equality
    $e_{q_1 q_2}(a((n + 2 h_1 q_1)^4 - (n + 2 h_2 q_1)^4)) = e_{q_2}(4 a h (m^3 + h^2 q_1^2 m))$
    at `q₁ = 1`, `q₂ = 16`, `a = 1`, `n = 0`, `h₁ = 2`, `h₂ = 1` (LHS $= 1 \ne -1 =$ RHS).
  - Standing-hypothesis non-vacuity is witnessed by
    `Papers.arxiv_2312_14531.genthm_hypotheses_nonempty`.

- **Repair and downstream impact**:
  - `Papers.arxiv_2312_14531.diff_pow_four_eq` and `Papers.arxiv_2312_14531.quartic_shift_diff_eq`
    establish the exact identity with factor `8`.
  - `Papers.arxiv_2312_14531.lemma1_explicit` and `Papers.arxiv_2312_14531.lemma1` prove
    Lemma 1 with `maxCubicIntervalSum q₂ (8 * a * h) (8 * a * h ^ 3 * q₁ ^ 2) N`.
  - `Papers.arxiv_2312_14531.reduction_B2` performs the Eq. (4) reduction with
    `d = Nat.gcd q₂ (8 * h)`, `r = q₂ / d`, `u = (8 * a * h) / d`, and
    `v = (8 * a * h ^ 3 * q₁ ^ 2) / d`.
  - Because $\gcd(q_2, 8 h)^{1/3} \le 2 \gcd(q_2, h)^{1/3}$, the extra constant factor is absorbed
    into the implied constant of Theorem 2 (`Papers.arxiv_2312_14531.theorem2`), and both
    Theorem 2 and Theorem 1 (`Papers.arxiv_2312_14531.theorem1`) hold exactly as stated.

## Source & Attribution

- **Title**: *Bounds for the quartic Weyl sum*
- **Author(s)**: D. R. Heath-Brown
- **Copyright**: Copyright © 2023–2024 D. R. Heath-Brown (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.14531v3 (`arXiv:2312.14531v3`, originally posted 2023, revised 2024); DOI: https://doi.org/10.1016/j.jnt.2024.01.015; *Journal of Number Theory* (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled mathematical claims in `main.tex` (Theorems 1, 2,
and 3; Lemmas 1 and 2; and the coefficient reduction identity in Eq. (4)) are formalized and
proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
In particular, the cited external prerequisites—Hua's 1940 and 1957 bounds for complete cubic
exponential sums and Heath-Brown's 2010 smooth-denominator rational approximation theorem for
real quadratic irrationals—are proved directly in Lean under standard Lean axioms rather than
assumed.

Section 5 (*Addendum*, `main.tex:316-331`) consists solely of expository commentary on higher
degrees $k \ge 5$ conditional on the $abc$-conjecture and contains no numbered claims.

A minor factor-of-2 arithmetic misprint (`4` in place of `8`) in the quartic difference
identity of Section 2 (`main.tex`, line 185), propagating to the intermediate statement of
Lemma 1 and the coefficient reduction in Eq. (4), is documented with formal counterexamples
and repaired in [Formalization Notes](#formalization-notes); both Theorem 1 and Theorem 2
hold without modification.

## Module Structure

All paper-specific declarations live in `namespace Papers.arxiv_2312_14531` and are built on
the canonical shared carriers `CircleMethod.weylSum`, `CircleMethod.stdExp`,
`Real.IsQuadraticIrrational`, `ExponentialSum.cubicCompleteSum`, and `Nat.smoothNumbers`.

- **`Papers/arxiv_2312_14531/`**: Root module exporting all submodules below.
- **`Papers/arxiv_2312_14531/Defs.lean`**: Cubic interval exponential sums
  `cubicIntervalSum` ($\Sigma(q; u, v; I)$) and `maxCubicIntervalSum` over sub-intervals of
  $(0, N]$, exact quartic difference identities (`diff_pow_four_eq`, `quartic_shift_diff_eq`),
  formal counterexamples for the Section 2 factor-of-2 misprint
  (`erratum_diff_pow_four_identity_false`, `erratum_exp_step_false`), and standing-hypothesis
  non-vacuity (`genthm_hypotheses_nonempty`).
- **`Papers/arxiv_2312_14531/AProcess.lean`**: Partial summation (`partial_summation_weylSum4`),
  rational van der Corput $A$-process (`weylSum4_rat_sq_le`), and Lemma 1 (`lemma1_explicit`,
  `lemma1`, with repaired exact factor `8`).
- **`Papers/arxiv_2312_14531/BProcess.lean`**: Coefficient reduction for Eq. (4)
  (`reduction_B2`), Fourier completion identity (`completion_identity`), Lemma 2 (`lemma2`)
  via Hua's 1940 and 1957 bounds, and Theorem 2 (`theorem2`).
- **`Papers/arxiv_2312_14531/MainTheorem.lean`**: Theorem 3 (`theorem3`), greedy prime-factor
  splitting (`exists_smooth_factorization`), and Theorem 1 (`theorem1`, `theorem1_real`, and
  the concrete instantiation `theorem1_sqrt_two` at $\alpha = \sqrt{2}$).

### Supporting Shared Modules

- **`PaperLib.NumberTheory.ExponentialSum.CubicCompleteSum`**: Complete cubic exponential
  sums $\Sigma(q; u, v)$, Chinese Remainder Theorem multiplicativity, Bombieri–Weil prime
  bound, quadratic Gauss sum evaluation, and full proofs of Hua's 1940
  ($\ll_\varepsilon q^{2/3 + \varepsilon}$) and 1957
  ($\ll_\varepsilon q^{1/2 + \varepsilon}(q, v)$) estimates.
- **`PaperLib.NumberTheory.DiophantineApproximation.SmoothQuadratic`**: Full proof of
  Heath-Brown's (2010) Theorem 3 on smooth-denominator rational approximations to real
  quadratic irrationals via Pell's equation in $\mathbb{Z}[\sqrt{d}]$, palindromic cyclotomic
  factorization, and the divergence of $\sum_p 1/p$.
