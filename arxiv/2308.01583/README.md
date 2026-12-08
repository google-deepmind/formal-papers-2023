# Formalization of `arXiv:2308.01583v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Xiaoyu Liu and Xinhua Xiong, *Values and recurrence relations for
integrals of powers of arctan and logarithm and associated Euler-like sums*
(`1-6.05.tex`, `arXiv:2308.01583v1`).

## Formalization Notes

The notes below record mathematical statement discrepancies, sign slips, parameter shifts, and
convergence-domain nuances identified in Xiaoyu Liu and Xinhua Xiong, *Values and recurrence
relations for integrals of powers of arctan and logarithm and associated Euler-like sums*
(`1-6.05.tex`, `arXiv:2308.01583v1`) during formalization.

### 1. Sign of the $W(3)$ Constant Term in Lemma `PTH6`

- **Location**: `1-6.05.tex`, Lemma 6 (`PTH6`), (11) (line 404).
- **Source statement**: When substituting Lemma 5 (`PTH5`, (10), line 361) into
  $-2 \sum_{j=1}^{k+1} (-1)^{j+1} I(2k + 4 - 2j, 2, 1, 1)$ without outer brackets around the
  right-hand side of (10), line 404 prints
  $$+\frac{(-1)^{k+1-j}}{48}\bigl(3\pi^3 + 6\pi(\ln 2)^2 - 192 W(3)\bigr).$$
  (By contrast, Theorem 17 (`TH6`), (50) on lines 1098–1104 retains the outer
  brackets $-2\bigl[\sum \cdots + \frac{(-1)^{k+1-j}}{96}(\cdots)\bigr]$, which expands to the
  correct minus sign.)
- **Note**: Distributing $-2$ over $+\frac{(-1)^{k+1-j}}{96}(\cdots)$ yields a
  minus sign $-\frac{(-1)^{k+1-j}}{48}(\cdots)$. At $k = 0$, the literal printed right-hand side of
  (11) exceeds $I(4, 3, 1, 0) = \int_0^1 x (\arctan x)^3 \log x\,dx$ by
  $-6 \int_0^1 \frac{x \log x \arctan x}{1 + x^2}\,dx > 0$.
- **Lean formalization**: `lemma_PTH6` (`HigherClosedFormIntegrals.lean`) and `theorem_TH6`
  (`EulerLikeSumsII.lean`) prove the exact identities; `lemma_PTH6_source_rhs_zero_ne` proves
  non-equality of the literal printed right-hand side of (11) at $k = 0$.

### 2. Convergence Domain of the Double-Series Identities `CX1.1` and `DTTH`

- **Location**: `1-6.05.tex`, Theorem 1 (`CX1.1`, lines 183–190), Theorem 20 (`DTTH`, lines
  1370–1379), and the Example on lines 1391–1411.
- **Source statement**: Both theorems state the double-series identity unconditionally at $x = 1$
  for all $a, p, q, r \in \mathbb{N}$ with $a \ge 1$ (and $q = 0$ in `DTTH`), and the four worked
  examples on lines 1391–1411 specialize `DTTH` to $(a, p, r) \in \{(4, 2, 2), (5, 3, 3),
  (6, 4, 2), (7, 5, 2)\}$.
- **Note**: The proof relies on $(\arctan x / x)^p$ and $t_n(p - 1)$
  (requiring $1 \le p \le a$) and $\Gamma(r)$ in the denominator (requiring $1 \le r$). Moreover,
  the $(k, n)$ summand behaves asymptotically like
  $k^{r - 1} n^{-1/2} (2n + 2k + a + 1)^{-(q + 1)}$, so the unregularized double series is
  summable on $\mathbb{N} \times \mathbb{N}$ only when $r \le q$ (and conditionally convergent as
  an iterated series when $r = 1$ for all $q \in \mathbb{N}$). For $q = 0$ and $r \ge 2$ (including
  all four examples on lines 1391–1411), the terms at $x = 1$ do not tend to $0$ as $k \to \infty$.
- **Lean formalization**: `DoubleSeries.lean` proves `theorem_CX1_1_of_le` (unconditional double
  summability for $r \le q$), `theorem_CX1_1_of_r_eq_one` and `theorem_DTTH_of_r_eq_one` (iterated
  series for $r = 1$), and `theorem_CX1_1_abel`, `theorem_DTTH_abel`, and `example_DTTH_*` (radial
  Abel limits $x \to 1^-$ for all $1 \le p \le a$ and $1 \le r$).

### 3. Sharp Integrability and Quotient-Degree Bounds in Section 2 (`MT1`, `DTTH1`, `MT4`)

- **Location**: `1-6.05.tex`, Proposition 9 (`MT1`, line 560), Theorem 11 (`DTTH1`, lines
  681–739), and Theorem 12 (`MT4`, lines 749, 779–782).
- **Source statements & discrepancies**:
  - In Proposition 9 (`MT1`, line 560), $a = 2k - 1$ with $k \in \mathbb{N}$ includes $k = 0$
    ($a = -1$), where $\int_0^1 x^{-1} \log x / (1 + x^2)^r\,dx$ diverges at $0$;
    `proposition_MT1_odd` (`StructureTheorems.lean`) requires $1 \le k$.
  - In the proof of Theorem 11 (`DTTH1`, lines 681, 684, 701, 704), the partial-fraction
    steps for $x^3 / (1 + x^2)^{r+1}$ and $x^2 / (1 + x^2)^{r+1}$ print $+$ instead of $-$, and
    lines 736–739 write the polynomial quotient of $x^{2n-1}$ or $x^{2n}$ by $(1 + x^2)^r$ as a
    single symbolic monomial $\int_0^1 x^m \ln^q(x)\,dx$ rather than a $\mathbb{Q}$-linear
    combination of monomials. `StructureTheorems.lean` proves the exact integration-by-parts
    recurrences and full polynomial-quotient expansions.
  - In Theorem 12 (`MT4`, line 749), the condition $a - p < 2r$ admits the boundary case
    $a - p = 2r - 1$, where polynomial division leaves a remainder $x / (1 + x^2)$ whose integral
    involves $\frac{1}{2}\ln 2$ (for instance, at $a = 1, p = 0, r = 1$,
    $\int_0^1 \frac{x}{1 + x^2}\,dx = \frac{1}{2}\ln 2$). Furthermore, lines 779–782 omit the
    factor $(2r - 3)/(2r - 2)$ in the reduction recurrence for
    $\int_0^{\pi/4} \theta \cos^{2r-2}\theta\,d\theta$. `theorem_MT4` (`StructureTheorems.lean`)
    uses the sharp condition $\lfloor (a - p)/2 \rfloor + ((a - p) \bmod 2) < r$ (with $p \le a$)
    and the exact trigonometric recurrence.

### 4. Exponent Shift in $(\arctan x)^p = x^p (\arctan x / x)^p$ Across Section 3 (`TH1`–`TH8`)

- **Location**: `1-6.05.tex`, Section 3 ((43)–(54), lines 802–1332).
- **Source statement**: When rewriting $I(a, p, q, r) = \int_0^1 x^{a-p} (\ln x)^q (\arctan x)^p
  (1 + x^2)^{-r}\,dx$ via $(\arctan x)^p = x^p (\arctan x / x)^p$, the proofs on lines 827, 894,
  979, 1046, 1131, 1216, and 1332 retain $x^{a-p}$ instead of $x^a = x^{(a-p)+p}$, shifting the
  linear denominator parameter $2k$ in the $t_n$-series by $-4$ in `TH1`, `TH4`, `TH5`, `TH8`, by
  $-6$ in `TH2` and `TH6`, and by $-2$ in `TH7` (and omitting the factor $2$ on $n$ in
  (43) and (44), lines 802 and 810).
- **Lean formalization**: `theorem_TH1_1` through `theorem_TH8_2` (`EulerLikeSumsI.lean`,
  `EulerLikeSumsTH4TH5.lean`, `EulerLikeSumsII.lean`) prove the exact identities with the true
  denominators, while `theorem_TH*_source_*_ne*` prove strict inequality for every shifted source
  denominator.

### 5. Numerical Typographical Slips in Worked Examples (`TH5`, `TH7`, `TH8`)

- **Location**: `1-6.05.tex`, lines 1060, 1063, 1065 (Example after `TH5`), line 1244 (Example
  after `TH7`), and line 1359 (Example after `TH8`).
- **Source statements & discrepancies**:
  - Line 1060 (`TH5`, $k = 1$) omits the trailing digit `8` in `12288 W(3)`, printing `1228 W(3)`
    (`example_TH5_one_source_1228_ne`).
  - Line 1063 (`TH5`, $k = 2$) prints $(2n + 2j + 2)^2$ instead of $(2n + 2j + 7)^2$.
  - Line 1065 (`TH5`, $k = 2$) transposes two digits in `4608 \beta(4)`, printing `4068 \beta(4)`
    (`example_TH5_two_source_4068_ne`).
  - Line 1244 (`TH7`, $k = 2$ odd) prints an overall prefactor $1 / 13824$ instead of $1 / 6912$
    (`example_TH7_2_two_source_13824_ne`).
  - Line 1359 (`TH8`, $k = 2$ even) transposes two digits in the rational constant `30481`,
    printing `30841` (`example_TH8_1_two_source_30841_ne`).

### 6. Boundary Evaluations at $x = \sqrt{3}$ and $x = 1$ in Section 4 (`QZ1`–`QZ5`, `HDS`)

- **Location**: `1-6.05.tex`, Section 4 (lines 1433–1502).
- **Source statements & discrepancies**:
  - Substituting $x = \sqrt{3}$ ($x^2 = 3 > 1$) into (56)–(60) (lines 1433,
    1441, 1448, 1455, 1462) or into (61)–(62) (lines 1492, 1499) yields
    alternating series whose $n$-th term grows like $3^n / n^2$ and therefore diverges; the
    closed forms represent the analytic continuation of $(\arctan x / x)^p$ to $x = \sqrt{3}$.
  - Termwise differentiating (56)–(60) and evaluating at $x = 1$ or $x = \sqrt{3}$
    (lines 1437–1438, 1444–1445, 1451–1452, 1458–1459, 1465–1466) produces divergent series whose
    $n$-th terms do not approach $0$; at $x = 1$, the stated values hold as radial Abel limits
    $\lim_{r \to 1^-}$.
  - On line 1502, the prefactor $3$ outside the sum cancels one factor of $3$ in $3^{n+1}$, giving
    $\frac{1}{4}\sum_{n=0}^\infty \frac{(-1)^n}{(n + 3/2)3^n} t_n(2) = \frac{\sqrt{3}\pi^3}{216}$
    (`tsum_three_mul_nested_oddHarmonic_div_three_pow_eq` in `SeriesExpansions.lean`).
  - `SeriesExpansions.lean` proves both the convergent identities (`eq_QZ1`–`eq_QZ5`,
    `tendsto_sum_eq_QZ1`–`tendsto_sum_eq_QZ5`, `tendsto_abel_diff_milgram_*`, `proposition_HDS_1`,
    `proposition_HDS_2`) and the divergence theorems (`not_tendsto_sum_*`) at $x = 1$ and
    $x = \sqrt{3}$.

## Source & Attribution

- **Title**: *Values and recurrence relations for integrals of powers of arctan and logarithm and
  associated Euler-like sums*
- **Author(s)**: Xiaoyu Liu, Xinhua Xiong
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain
  Dedication.
- **Source**: https://arxiv.org/abs/2308.01583 (`arXiv:2308.01583v1`); arXiv math.NT (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication
  (https://creativecommons.org/publicdomain/zero/1.0/, legal code:
  https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of
  CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All 22 core theorems, lemmas, and propositions and all 8 worked examples across Sections 1–4 of
`1-6.05.tex` (`arXiv:2308.01583v1`, lines 125–1506) are formalized and proved in Lean 4 under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero additional axioms or
placeholders. All declarations live inside `namespace Papers.arxiv_2308_01583` and build on
canonical `Mathlib`, `TauCeti` (complex polylogarithms), and `PaperLib` carriers (Dirichlet
beta function, Catalan constant, Milgram arctangent power-series coefficients, generalized odd
harmonic numbers, digamma/polygamma functions, and multiple polylogarithms).

Where display equations in `arXiv:2308.01583v1` contain typographical parameter shifts, sign
slips, or unregularized divergent series at boundary points ($x = 1$ or $x = \sqrt{3}$), the
formalization proves the sharp corrected identities, records compiling counterexamples to the
literal unedited formulas, and documents each discrepancy in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2308_01583/` — root umbrella module re-exporting all 16 submodules.
- `Papers/arxiv_2308_01583/Defs.lean` — core integral family $I(a, p, q, r)$ (`paperI`), polylog
  constant $W(3)$ (`paperW3`), fractional harmonic numbers $H_x$ (`fracHarmonic`), and Section 1
  identities (`1-6.05.tex`, lines 125–180).
- `Papers/arxiv_2308_01583/PolylogBase.lean` — special evaluations of $\mathrm{Li}_2((1+i)/2)$,
  $\mathrm{Li}_3(1/2)$, $\mathrm{Li}_3(-1)$, $\mathrm{Li}_3(i)$, $\mathrm{Li}_4(-1)$,
  $\mathrm{Li}_4(i)$, quarter-point Hurwitz zeta differences, and quarter-circle log-trigonometric
  integrals.
- `Papers/arxiv_2308_01583/LogIntegrals.lean` — unit-interval logarithmic polylogarithm integrals
  and quarter-sector Cauchy contour identities.
- `Papers/arxiv_2308_01583/WeightedIntegrals.lean` — explicit evaluations of nine weighted
  arctan–logarithmic unit-interval integrals supporting Section 2.
- `Papers/arxiv_2308_01583/ArctanLogIntegrals.lean` — closed-form evaluations of
  $\int_0^1 \frac{x \log x \arctan x}{1 + x^2}\,dx$ and $\int_0^{\pi/4} (\log(2\cos u))^2\,du$.
- `Papers/arxiv_2308_01583/ArctanLogSqSector.lean` — complex branch-cut identities and the
  quarter-sector contour identity for $(\log x)^2$ integrals.
- `Papers/arxiv_2308_01583/ArctanLogSqIntegrals.lean` — closed-form evaluations of
  $\int_0^1 \frac{\arctan x (\log x)^2}{1 + x^2}\,dx$ and
  $\int_0^1 \frac{x \arctan x (\log x)^2}{1 + x^2}\,dx$ (`1-6.05.tex`, lines 481–485).
- `Papers/arxiv_2308_01583/ClosedFormIntegrals.lean` — partial-fraction decompositions and Lemma
  `PTH1` (`1-6.05.tex`, lines 213–251).
- `Papers/arxiv_2308_01583/MixedClosedFormIntegrals.lean` — Lemmas `PTH2`, `PTH4`, and `PTH5`
  (`1-6.05.tex`, lines 254–379).
- `Papers/arxiv_2308_01583/HigherClosedFormIntegrals.lean` — Lemmas `PTH6`, `PTH7`, and `PTH8`
  (`1-6.05.tex`, lines 381–552), including the sharp correction and $k = 0$ counterexample for
  `PTH6`.
- `Papers/arxiv_2308_01583/StructureTheorems.lean` — Propositions `MT1` and `MT2` and Theorems
  `DTTH1` and `MT4` (`1-6.05.tex`, lines 557–795).
- `Papers/arxiv_2308_01583/DoubleSeries.lean` — Theorems `CX1.1` (`1-6.05.tex`, lines 183–210)
  and `DTTH` (`1-6.05.tex`, lines 1370–1389) and all four worked examples (`1-6.05.tex`, lines
  1391–1411).
- `Papers/arxiv_2308_01583/EulerLikeSumsI.lean` — Theorems `TH1` and `TH2` and their worked
  examples at $k = 1, 2$ (`1-6.05.tex`, lines 799–927).
- `Papers/arxiv_2308_01583/EulerLikeSumsTH4TH5.lean` — Theorems `TH4` and `TH5` and their worked
  examples (`1-6.05.tex`, lines 930–1076).
- `Papers/arxiv_2308_01583/EulerLikeSumsII.lean` — Theorems `TH6`, `TH7`, and `TH8` and their
  worked examples (`1-6.05.tex`, lines 1079–1367).
- `Papers/arxiv_2308_01583/SeriesExpansions.lean` — Section 4 Milgram power-series identities
  `QZ1`–`QZ5`, special evaluations at $x = 1$ and $x = \sqrt{3}/3$, Proposition `HDS`
  (`HD1`–`HD2`), and odd-harmonic series (`1-6.05.tex`, lines 1414–1506).

## Main Results Correspondence

| Source (`1-6.05.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Section 1 (`I(a,p,q,r)`, `W(3)`, `H_x`) | `paperI`, `paperW3`, `fracHarmonic` (`Defs.lean`) |
| Theorem `CX1.1` (lines 183–210) | `theorem_CX1_1_abel`, `theorem_CX1_1_of_le`, `theorem_CX1_1_of_r_eq_one` (`DoubleSeries.lean`) |
| Lemma `PTH1` (lines 213–251) | `lemma_PTH1_even`, `lemma_PTH1_odd` (`ClosedFormIntegrals.lean`) |
| Lemma `PTH2` (lines 254–288) | `lemma_PTH2_even`, `lemma_PTH2_odd` (`MixedClosedFormIntegrals.lean`) |
| Lemma `PTH4` (lines 291–344) | `lemma_PTH4_even`, `lemma_PTH4_odd` (`MixedClosedFormIntegrals.lean`) |
| Lemma `PTH5` (lines 347–379) | `lemma_PTH5` (`MixedClosedFormIntegrals.lean`) |
| Lemma `PTH6` (lines 381–431) | `lemma_PTH6` (`HigherClosedFormIntegrals.lean`) |
| Lemma `PTH7` (lines 432–488) | `lemma_PTH7_even`, `lemma_PTH7_odd` (`HigherClosedFormIntegrals.lean`) |
| Lemma `PTH8` (lines 491–552) | `lemma_PTH8_even`, `lemma_PTH8_odd` (`HigherClosedFormIntegrals.lean`) |
| Proposition `MT1` (lines 557–592) | `proposition_MT1_odd`, `proposition_MT1_even` (`StructureTheorems.lean`) |
| Proposition `MT2` (lines 594–614) | `proposition_MT2_odd`, `proposition_MT2_even` (`StructureTheorems.lean`) |
| Theorem `DTTH1` (lines 649–745) | `theorem_DTTH1_odd`, `theorem_DTTH1_even_odd_q`, `theorem_DTTH1_even_even_q` (`StructureTheorems.lean`) |
| Theorem `MT4` (lines 748–795) | `theorem_MT4_integral`, `theorem_MT4` (`StructureTheorems.lean`) |
| Theorem `TH1` & Example (lines 799–853) | `theorem_TH1_1`, `theorem_TH1_2`, `example_TH1_*` (`EulerLikeSumsI.lean`) |
| Theorem `TH2` & Example (lines 855–927) | `theorem_TH2_1`, `theorem_TH2_2`, `example_TH2_*` (`EulerLikeSumsI.lean`) |
| Theorem `TH4` & Example (lines 930–1006) | `theorem_TH4_1`, `theorem_TH4_2`, `example_TH4_*` (`EulerLikeSumsTH4TH5.lean`) |
| Theorem `TH5` & Example (lines 1009–1076) | `theorem_TH5`, `example_TH5_one`, `example_TH5_two`, `example_TH5_three` (`EulerLikeSumsTH4TH5.lean`) |
| Theorem `TH6` & Example (lines 1079–1160) | `theorem_TH6`, `example_TH6_zero`, `example_TH6_one`, `example_TH6_two` (`EulerLikeSumsII.lean`) |
| Theorem `TH7` & Example (lines 1162–1247) | `theorem_TH7_1`, `theorem_TH7_2`, `example_TH7_*` (`EulerLikeSumsII.lean`) |
| Theorem `TH8` & Example (lines 1250–1367) | `theorem_TH8_1`, `theorem_TH8_2`, `example_TH8_*` (`EulerLikeSumsII.lean`) |
| Theorem `DTTH` & Example (lines 1370–1411) | `theorem_DTTH_abel`, `theorem_DTTH_of_r_eq_one`, `example_DTTH_*` (`DoubleSeries.lean`) |
| Section 4 (`QZ1`–`QZ5`, `HDS`, Example) | `eq_QZ1`–`eq_QZ5`, `proposition_HDS_1`, `proposition_HDS_2`, `tsum_*` (`SeriesExpansions.lean`) |
