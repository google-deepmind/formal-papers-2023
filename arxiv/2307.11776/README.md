# On Quasi-Periodicity in Proth–Gilbreath Triangles (`arXiv:2307.11776v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of **Raghavendra N. Bhat, Cristian Cobeli, and Alexandru Zaharescu**, *On Quasi-Periodicity in Proth-Gilbreath Triangles* (`arXiv:2307.11776v1`, `ACR_periodicity_arxiv.tex`), re-exported by `Papers.arxiv_2307_11776` (`Papers/arxiv_2307_11776/`).

## Formalization Notes

### Statement Notes and Formalization Repairs (`arXiv:2307.11776v1`)

This section records three local statement discrepancies found while formalizing Raghavendra N. Bhat, Cristian Cobeli, and Alexandru Zaharescu, *On Quasi-Periodicity in Proth-Gilbreath Triangles* (`arXiv:2307.11776v1`, `ACR_periodicity_arxiv.tex`), together with the corresponding Lean 4 counterexamples (proved under standard Lean axioms) and sharp amended formulations. None of these items affects any downstream theorem in the paper.

### 1. Theorem 5 (Section 4, `ACR_periodicity_arxiv.tex:1237-1248` and line `1230`)

- **Compiled statement**: For $\boldsymbol{\alpha} \in \mathcal{L}_2$, $\boldsymbol{\alpha}$ is ultimately identical with $\Psi(\boldsymbol{\alpha})$ if and only if there exist a positive integer $d$ and a polynomial $G(X) \in \mathbb{F}_2[X]$ such that
  $$\phi(\boldsymbol{\alpha}) = \frac{G(X)}{1 - X^{2^d - 1}} = G(X)\bigl(1 + X^{2^d - 1} + X^{2(2^d - 2)} + X^{3(2^d - 1)} + \cdots\bigr).$$
- **Analysis**:
  1. **Unrestricted converse ("if" direction)**: In the derivation immediately preceding Theorem 5 (Eq. (10)–Eq. (11), lines 1215–1228), $G(X)$ is constructed as $G(X) = P(X) H(X)$, where $H(X) \in \mathbb{F}_2[X]$ is the cofactor satisfying $X^{2^d - 1} - 1 = (X^r + X + 1) H(X)$ (or $(X^r(1 + X) + 1) H(X)$). When $G(X)$ is divisible by such a cofactor $H(X)$, canceling $H(X)$ recovers Theorem 2, so the converse holds. In Theorem 5 itself (lines 1237–1248), $G(X) \in \mathbb{F}_2[X]$ is existentially quantified without the cofactor divisibility condition $H(X) \mid G(X)$. Without that divisibility constraint, every eventually periodic binary sequence whose period divides $2^d - 1$ admits a representation $G(X) / (1 - X^{2^d - 1})$, including sequences that are not fixed points of $\widehat{\Psi}$:
     - For $d = 1$ ($2^1 - 1 = 1$) and $G(X) = 1$, the constant sequence $\boldsymbol{\alpha} = (1, 1, 1, \dots)$ satisfies $\phi(\boldsymbol{\alpha}) = 1 / (1 - X)$, whereas $\Psi(\boldsymbol{\alpha}) = (0, 0, 0, \dots) \not\asymp \boldsymbol{\alpha}$.
     - For $d = 3$ ($2^3 - 1 = 7$) and $G(X) = 1 + X^4$, the period-$7$ sequence $\boldsymbol{\gamma}$ of Section 7.2 satisfies $\phi(\boldsymbol{\gamma}) = (1 + X^4) / (1 - X^7)$, whereas $\Psi(\boldsymbol{\gamma}) \not\asymp \boldsymbol{\gamma}$ ($\boldsymbol{\gamma}$ is a $7$-leap fixed point, not a $1$-leap fixed point).
  2. **Geometric-series exponent misprint (line 1245)**: The third term in the displayed expansion writes $X^{2(2^d - 2)}$ instead of $X^{2(2^d - 1)}$.
- **Lean declarations**:
  - Forward implication (with corrected geometric series $\sum_{m \ge 0} X^{m(2^d - 1)}$): `Papers.arxiv_2307_11776.theoremSeries_forward`.
  - Counterexamples and disproof of the unrestricted biconditional: `Papers.arxiv_2307_11776.not_theoremSeries_literal_iff`, `Papers.arxiv_2307_11776.not_isPGFixedPoint_allOnesSeq`, `Papers.arxiv_2307_11776.not_isPGFixedPoint_seqGamma`, and `Papers.arxiv_2307_11776.not_mersenneGeomSeries_coeff_typo` (with non-vacuity witness `Papers.arxiv_2307_11776.theoremSeries_nonvacuous`).
  - Sharp repaired biconditional (restoring $G(X) = P(X) H(X)$ from Eq. (10)–Eq. (11)): `Papers.arxiv_2307_11776.theoremSeries_repaired`.

### 2. Theorem 6 (Section 5, `ACR_periodicity_arxiv.tex:1340-1350`) at $l = 0$

- **Compiled statement**: For an integer $l \ge 0$ and $\boldsymbol{\alpha} \in \mathcal{L}_2$, $\boldsymbol{\alpha}$ is an $l$-leap fixed point if and only if there exist an integer $r \ge 0$ and $P_l(X) \in \mathbb{F}_2[X]$ such that
  $$\phi(\boldsymbol{\alpha}) = \frac{P_l(X)}{(1 + X)^l + X^r} \quad \text{or} \quad \phi(\boldsymbol{\alpha}) = \frac{P_l(X)}{X^r(1 + X)^l + 1}.$$
- **Analysis**:
  - The cleared-denominator belonging relation derived just before Theorem 6 (lines 1329–1332 with $X^{l+r}$ / $X^{r-l}$, and after the exponent shift on lines 1334–1348: $((1 + X)^l + X^r) \phi(\boldsymbol{\alpha}) \in \mathbb{F}_2[X]$ or $(X^r(1 + X)^l + 1) \phi(\boldsymbol{\alpha}) \in \mathbb{F}_2[X]$) holds for all $l \ge 0$, because at $(l, r) = (0, 0)$ we have $(1 + X)^0 + X^0 = 1 + 1 = 0 \in \mathbb{F}_2[X]$.
  - Dividing by $(1 + X)^l + X^r$ or $X^r(1 + X)^l + 1$ to form a rational function requires $l \ge 1$: at $l = 0$, every binary sequence $\boldsymbol{\alpha} \in \mathcal{L}_2$ satisfies $\Psi^{[0]}(\boldsymbol{\alpha}) = \boldsymbol{\alpha}$, whereas $(1 + X)^0 + X^0 = 0$ vanishes for $r = 0$, and for every $r \ge 1$ the denominator $1 + X^r$ generates only ultimately periodic sequences, excluding non-periodic binary sequences such as the dyadic indicator $u_n = \mathbf{1}_{\exists m,\, n = 2^m}$. For all $l \ge 1$ and $r \ge 0$, both denominators $(1 + X)^l + X^r$ and $X^r(1 + X)^l + 1$ are nonzero in $\mathbb{F}_2[X]$, and the rational-function equivalence holds without exception. All downstream uses in Section 6 (Theorem 3 and Theorem 4) assume $l \ge 1$ and $l = \gcd(l_1, \dots, l_m) \ge 1$.
- **Lean declarations**:
  - Cleared-denominator characterization for all $l \ge 0$: `Papers.arxiv_2307_11776.theoremSeriesFP2_poly`.
  - Sharp rational-function characterization for all $l \ge 1$: `Papers.arxiv_2307_11776.theoremSeriesFP2`.
  - Boundary counterexample at $l = 0$: `Papers.arxiv_2307_11776.not_theoremSeriesFP2_rational_zero` and `Papers.arxiv_2307_11776.not_isPolySeries_mul_phiF2_dyadicIndicatorSeq_of_pos` (with non-vacuity witness for $l \ge 1$ given by `Papers.arxiv_2307_11776.isLeapFixedPoint_three_seqDelta` and `Papers.arxiv_2307_11776.phiF2_seqDelta_laurent`).

### 3. Section 7.2 Example $\boldsymbol{\gamma}$ (`ACR_periodicity_arxiv.tex:1449-1480`)

- **Compiled statement**: Lines 1450–1451 introduce $\boldsymbol{\gamma} = (1,1,0,0,0,1,1,1,1,0,0,0,1,1,\dots)$ (`seqGammaInit`), whereas lines 1455–1479 display the $7$-cycle starting from $(1,0,0,0,1,0,0)$ (`seqGamma`) and write $\phi(\boldsymbol{\gamma}) = (1 + X^4) / (1 + X^7) = (1 + X + X^2 + X^3) / ((1 + X)^7 + X^7)$.
- **Analysis**: Applying $\Psi$ to `seqGammaInit` and shifting by $4$ produces the $7$-cycle `seqGamma` (`absDiffNextRow_seqGammaInit_add_four`). The stated rational formulas hold for `seqGamma` (`phiF2_seqGamma_laurent`), whereas for `seqGammaInit` itself the series begins $1 + X + X^5 + X^6 + \cdots$ and differs from $(1 + X^4)/(1 + X^7)$ at the coefficient of $X$.
- **Lean declarations**:
  - Counterexample for `seqGammaInit`: `Papers.arxiv_2307_11776.not_phiF2_seqGammaInit_eq_gamma_laurent`.
  - Pre-row bridge and $7$-cycle results for `seqGamma`: `Papers.arxiv_2307_11776.absDiffNextRow_seqGammaInit_add_four`, `Papers.arxiv_2307_11776.isLeapFixedPoint_seven_seqGamma`, and `Papers.arxiv_2307_11776.phiF2_seqGamma_laurent`.

## Source & Attribution

- **Title**: *On Quasi-Periodicity in Proth-Gilbreath Triangles*
- **Author(s)**: Raghavendra N Bhat, Cristian Cobeli, Alexandru Zaharescu
- **Copyright**: Copyright © 2023 Raghavendra N Bhat, Cristian Cobeli, Alexandru Zaharescu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.11776 (`arXiv:2307.11776v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) documentation are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every theorem, proposition, lemma, definition, remark, and explicit case study in `arXiv:2307.11776v1` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Open conjectures**: Conjecture 1 (Section 1, lines 572–577) is formalized as the proposition `Nat.ProthGilbreathRayModFourConjecture` in `PaperLib.NumberTheory.ProthGilbreath.RayDistribution`, accompanied by a proof under standard Lean axioms that every interior-ray entry ($r \ge 1, k \ge 1$) lies in $\{0, 2\} \pmod{4}$ (`conjectureRay_mod_four_mem`) and a conditional deduction on ray $r = 1$ from `Nat.ProthGilbreathConjecture` and `Nat.ProthGilbreathRayUniformityConjecture` (`conjectureRay_one_of_uniformity`).
- **Cited square-prime result**: Theorem 1 (Section 1, lines 441–447, citing Bhat–Cobeli–Zaharescu 2023) is proved from scratch under standard Lean axioms via Pell equation replication and a two-column bordering construction in `PaperLib.NumberTheory.ProthGilbreath.SquarePrime` and exposed in `Papers.arxiv_2307_11776` (`theoremGPSP`, `theoremGPSP_subseq`).
- **Statement repairs**: Three local statement discrepancies in Section 4 (Theorem 5, unrestricted converse and an exponent typo on line 1245), Section 5 (Theorem 6, rational-function division at the boundary $l = 0$), and Section 7.2 ($\boldsymbol{\gamma}$ pre-row vs. $7$-cycle representative) are documented in `## Formalization Notes` along with compiling counterexamples and sharp amended formulations. None of the downstream results in Sections 6–7 is affected.
- **Numerical figures and tables**: Figures 1–4 and Table 1 are numerical illustrations; the explicit list of $21$ square-primes $\le 100$ (lines 387–390) and the $64$-element exponent set $\mathcal{M} \subset [0, 126]$ underlying Figure 3 (Eq. (2), lines 672–745 and Section 7.4) are verified in Lean.

## Module Overview

- `Papers/arxiv_2307_11776/Defs.lean`: binary sequences (`IsBinary`), shift-tail equivalence $\mathbf{a} \asymp \mathbf{b}$ (`PiNat.ShiftTailEquiv`, `PiNat.shiftTailEquivSetoid` from `PaperLib.SetTheory.Descriptive.ShiftMarker`), quotient space $\widehat{\mathcal{L}}$ and induced Proth–Gilbreath operator $\widehat{\Psi}$ (`PGQuot`, `pgQuotOp`, `IsPGQuotBinary`), fixed points (`IsPGFixedPoint`), and $l$-leap fixed points (`IsLeapFixedPoint`, `isLeapFixedPoint_gcd`).
- `Papers/arxiv_2307_11776/FixedPointSeries.lean`: formal power series $\phi(\mathbf{a})$ over $\mathbb{Z}$ and $\mathbb{F}_2$ (`phiInt`, `phiF2`), polynomial-series bridge over `AlgebraicGeometry.IsPolySeries` (`PaperLib.AlgebraicGeometry.TangentPositivity.GradedTrace`), the operator identity $\phi(\Psi(\boldsymbol{\alpha})) = ((1 + X)\phi(\boldsymbol{\alpha}) - \alpha_0) / X$ (`X_mul_phiF2_absDiffNextRow`, `coe_phiF2_absDiffNextRow`), Lemma 1 (`lemmaEquivalence_int`, `lemmaEquivalence_f2`), Theorem 2 (`theoremSeriesFP_poly`, `theoremSeriesFP`), and Remark 1 (`remarkTh2_hinge`, `theoremSeriesFP_of_zpow`).
- `Papers/arxiv_2307_11776/FibonacciAndIntro.lean`: ordered enumeration $s_n$ of square-primes (`squarePrimeSeq`), the $21$ square-primes $\le 100$ (`mem_squarePrimesUpTo100_iff`), Theorem 1 (`theoremGPSP`, `theoremGPSP_subseq`), Conjecture 1 results (`conjectureRay_mod_four_mem`, `conjectureRay_one_of_uniformity`), scaled dyadic sequences and Fibonacci triangles (`scaledTwoPow`, `fibSeq`), Proposition 1 (`propositionF_fibonacci`, `propositionF_two_pow`), and Section 3.3 binary Fibonacci and $\mathbf{T}$ series (`phiF2_fibMod2Seq_laurent`, `not_exists_trinomial_ratio_seqT`).
- `Papers/arxiv_2307_11776/MersenneSeries.lean`: trinomials $f_r(X) = X^r + X + 1$ and $X^r(1 + X) + 1$ (`trinomialPoly`, `recipTrinomialPoly`), Lemma 2 (`separable_trinomialPoly`, `lemmaRoots`), splitting-field Mersenne divisibility (`trinomialPoly_dvd_X_pow_mersenne_sub_one`, `recipTrinomialPoly_dvd_X_pow_mersenne_sub_one`), and Theorem 5 (`theoremSeries_forward`, `not_theoremSeries_literal_iff`, `not_mersenneGeomSeries_coeff_typo`, `theoremSeries_repaired`).
- `Papers/arxiv_2307_11776/LeapFixedPoints.lean`: iterated row remainder polynomials and Lemma 3 (`apartPoly`, `lemmaApart`, `lemmaApart_all`), Theorem 6 (`theoremSeriesFP2_poly`, `theoremSeriesFP2`, `not_theoremSeriesFP2_rational_zero`), Remark 2 (`remarkLink`, `remarkLink_leapFixedPoint`), Theorem 3 (`theoremRationalFunctions1_poly`, `theoremRationalFunctions1`), and Theorem 4 (`theoremRationalFunctions2_poly`, `theoremRationalFunctions2`).
- `Papers/arxiv_2307_11776/Examples.lean`: Section 7.1 (`seqDelta`, row period $15$, minimal leap period $3$, `phiF2_seqDelta_laurent`), Section 7.2 (`seqGamma`, `seqGammaInit`, row period $7$, `not_isPGFixedPoint_seqGamma`, `not_phiF2_seqGammaInit_eq_gamma_laurent`, `phiF2_seqGamma_laurent`), Section 7.3 (`seqNu`, pre-cycle property, `not_exists_leap_ratio_seqNu`), and Section 1 / Section 7.4 (`setM`, `seqIota`, `polyQ`, `phiF2_seqIota_laurent`, `phiF2_seqIota_eqPolyP1`, `phiF2_seqIota_eqPolyP2`, `polyQ_factorization`).
- Companion shared modules:
  - `PaperLib/NumberTheory/ProthGilbreath/SquarePrime.lean`: square-prime numbers (`ProthGilbreath.IsSquarePrime`), Pell replication of dyadic square-prime gaps (`ProthGilbreath.infiniteSquarePrimeGaps_two_pow`), two-column bordering (`ProthGilbreath.borderTwoStep_of_eqOn`), and `ProthGilbreath.exists_strictMono_squarePrime_absDiffLeftEdge_odd_eq_one`.
  - `PaperLib/NumberTheory/ProthGilbreath/RayDistribution.lean`: `Nat.ProthGilbreathRayModFourConjecture`, interior-ray evenness (`Nat.absDiffRay_nth_prime_even`, `Nat.absDiffRay_nth_prime_mod_four_mem`), boundary witnesses, and `Nat.prothGilbreathRayModFourConjecture_one_of_uniformity`.

## Source-to-Lean Mapping

| Paper item (`ACR_periodicity_arxiv.tex`) | Lean declaration(s) in `Papers.arxiv_2307_11776` (or `PaperLib`) |
|:--- |:--- |
| Triangle `(P-G)` (Section 1, lines 325–345) | `Nat.absDiffEntry`, `Nat.absDiffNextRow`, `Nat.absDiffLeftEdge`, `Nat.absDiffRay` |
| Square-primes $S\mathcal{P}$ & $21$ values $\le 100$ (lines 378–390) | `ProthGilbreath.IsSquarePrime`, `squarePrimeSeq`, `squarePrimesUpTo100`, `card_squarePrimesUpTo100`, `mem_squarePrimesUpTo100_iff` |
| Theorem 1 (Section 1, lines 441–447) | `theoremGPSP`, `theoremGPSP_subseq`, `ProthGilbreath.exists_strictMono_squarePrime_absDiffLeftEdge_odd_eq_one` |
| Conjecture 1 (Section 1, lines 572–577) | `Nat.ProthGilbreathRayModFourConjecture`, `conjectureRay_mod_four_mem`, `conjectureRay_one_of_uniformity` |
| Theorem 2 (Eq. (1), lines 597–614) | `theoremSeriesFP_poly`, `theoremSeriesFP` |
| Theorem 3 (Section 1, lines 620–640) | `theoremRationalFunctions1_poly`, `theoremRationalFunctions1` |
| Theorem 4 (Section 1, lines 642–662) | `theoremRationalFunctions2_poly`, `theoremRationalFunctions2` |
| Intro / §7.4 Example $\boldsymbol{\iota}$ (Eq. (2)–Eq. (4), lines 667–745, 1517–1553) | `setM`, `card_setM`, `seqIota`, `polyQ`, `natDegree_polyQ`, `phiF2_seqIota_mersenne`, `phiF2_seqIota_laurent`, `phiF2_seqIota_eqPolyP1`, `phiF2_seqIota_eqPolyP2`, `polyQ_factorization` |
| Proposition 1 (Section 2, lines 875–883) | `propositionF_fibonacci`, `propositionF_two_pow`, `absDiffNextRow_scaledTwoPow`, `absDiffNextRow_fibSeq_succ` |
| Equivalence $\asymp$ & quotient $\widehat{\Psi}$ (§3.1, lines 905–971) | `IsBinary`, `PiNat.ShiftTailEquiv`, `PGQuot`, `pgQuotOp`, `IsPGQuotBinary`, `phiInt`, `phiF2`, `X_mul_phiF2_absDiffNextRow`, `coe_phiF2_absDiffNextRow` |
| Lemma 1 (Eq. (7), lines 984–993) | `lemmaEquivalence_int`, `lemmaEquivalence_f2` |
| Remark 1 (Section 3.2, lines 1063–1078) | `remarkTh2_hinge`, `theoremSeriesFP_of_zpow` |
| §3.3 Fibonacci mod $2$ & sequence $\mathbf{T}$ (Eq. (5), lines 949–959, 1084–1151) | `fibMod2Seq`, `fibMod2Seq1`, `fibMod2Seq2`, `isPGFixedPoint_fibMod2Seq`, `phiF2_fibMod2Seq_laurent`, `phiF2_fibMod2Seq1_laurent`, `phiF2_fibMod2Seq2_laurent`, `seqT`, `absDiffNextRow_iterate_four_seqT`, `not_isPGFixedPoint_seqT`, `phiF2_seqT_laurent`, `not_exists_trinomial_ratio_seqT` |
| Lemma 2 (Eq. (10), lines 1177–1218) | `separable_trinomialPoly`, `lemmaRoots`, `trinomialPoly_dvd_X_pow_mersenne_sub_one`, `recipTrinomialPoly_dvd_X_pow_mersenne_sub_one` |
| Theorem 5 (Section 4, lines 1237–1248) | `theoremSeries_forward`, `theoremSeries_repaired` (counterexamples: `not_theoremSeries_literal_iff`, `not_mersenneGeomSeries_coeff_typo`; see `## Formalization Notes`) |
| Lemma 3 (Eq. (12), lines 1256–1265) | `apartPoly`, `X_pow_mul_phiF2_iterate`, `lemmaApart`, `lemmaApart_all` |
| Theorem 6 (Section 5, lines 1340–1350) | `theoremSeriesFP2_poly` ($l \ge 0$), `theoremSeriesFP2` ($l \ge 1$; $l = 0$ counterexample: `not_theoremSeriesFP2_rational_zero`; see `## Formalization Notes`) |
| Remark 2 (Section 6, lines 1357–1363) | `remarkLink`, `remarkLink_leapFixedPoint` |
| §7.1 Example $\boldsymbol{\delta}$ (Eq. (14), lines 1401–1445) | `seqDelta`, `absDiffNextRow_iterate_15_seqDelta`, `absDiffNextRow_iterate_ne_seqDelta_of_lt_15`, `isLeapFixedPoint_three_seqDelta`, `not_isLeapFixedPoint_one_seqDelta`, `not_isLeapFixedPoint_two_seqDelta`, `phiF2_seqDelta_laurent` |
| §7.2 Example $\boldsymbol{\gamma}$ (lines 1449–1480) | `seqGamma`, `seqGammaInit`, `absDiffNextRow_seqGammaInit_add_four`, `absDiffNextRow_iterate_seven_seqGamma`, `isLeapFixedPoint_seven_seqGamma`, `not_isPGFixedPoint_seqGamma`, `not_phiF2_seqGammaInit_eq_gamma_laurent`, `phiF2_seqGamma_laurent` (see `## Formalization Notes`) |
| §7.3 Example $\boldsymbol{\nu}$ (lines 1483–1514) | `seqNu`, `absDiffNextRow_seqNu`, `not_isLeapFixedPoint_seqNu`, `phiF2_seqNu_laurent`, `not_exists_leap_ratio_seqNu` |
