# Class Number Formulas for Certain Biquadratic Fields (`arXiv:2309.04066v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

This document records verified mathematical discrepancies and typographical slips observed in the
compiled LaTeX source of Elizabeth Athaide, Emma Cardwell, and Christina Thompson, *Class
Number Formulas for Certain Biquadratic Fields* (`arXiv:2309.04066v1`, submission dated
2023-09-07; file `ATHAIDE_CARDWELL_THOMPSON.tex`), together
with the compiling genuine-carrier counterexamples and amended formulations proved under
standard Lean axioms in `Papers/arxiv_2309_04066/`.

### 1. Real quadratic base fields admitting a unit of norm `-1`

- **Compiled locations (`arXiv:2309.04066v1`)**: Section 1 (lines 91, 97–103), Section 2.1 (lines
  199, 283–295, 321–324), and Theorem 1.2 (lines 149–155).
- **Note**: Lines 91, 199, and 321 state that $\mathcal{O}_F^\times = \{\pm
  \varepsilon_F^j: j \in \mathbb{Z}\}$ and $[\mathcal{O}_F^\times: \mathcal{O}_F^{\times,+}]
  = 2$ for every real quadratic field $F$ with $h_F = 1$ and totally positive fundamental unit
  $\varepsilon_F > 1$. When $F$ admits a unit of norm $-1$, one has $[\mathcal{O}_F^\times:
  \mathcal{O}_F^{\times,+}] = 4$ instead, so the unguarded factor $\frac{2\omega_K R_F}{R_K
  [\mathcal{O}_F^\times: \mathcal{O}_F^{\times,+}]}$ equals $1/2$ rather than $1$, and the
  unguarded right-hand sides of Proposition 2.4, Theorem 1.1, and Theorem 1.2 equal $2 h_K$
  instead of $h_K$.
- **Compiling counterexample**: In `Papers/arxiv_2309_04066/Counterexamples.lean`, let
  $F_5 = \mathbb{Q}(\sqrt{5})$ (`F₅`) and $K_{5,7} = F_5(\sqrt{-7})$ (`K₅₇`, $p = 7$). All
  standing hypotheses hold (`classNumber_F5_eq_one`, `legendreSym_seven_five`), while
  `exists_norm_neg_one_F5` exhibits the norm-$-1$ fundamental unit, giving
  `unitSignIndex_F5_eq_four` ($[\mathcal{O}_{F_5}^\times : \mathcal{O}_{F_5}^{\times,+}] = 4$)
  and `classNumber_K57_eq_one` ($h_{K_{5,7}} = 1$). The theorems
  `erratum1_prop24_ne_classNumber`, `erratum1_thm11_ne_classNumber`, and
  `erratum1_thm12_ne_classNumber` prove that the unguarded right-hand sides of Proposition 2.4,
  Theorem 1.1, and Theorem 1.2 each evaluate to $2 \neq 1 = h_{K_{5,7}}$.
- **Formalization**: `unitSignIndex_eq_two_iff_not_exists_norm_neg_one` and
  `unitSignIndex_eq_four_of_exists_norm_neg_one` (`Units.lean`) establish the exact dichotomy
  $[\mathcal{O}_F^\times : \mathcal{O}_F^{\times,+}] \in \{2, 4\}$. The general theorems
  `unitSignIndex_mul_classNumber_eq_shintaniSum` (`ShintaniFormula.lean`),
  `unitSignIndex_mul_classNumber_eq_alternatingSum`, and
  `unitSignIndex_mul_classNumber_eq_orbitSum` (`MainTheorems.lean`) compute
  $[\mathcal{O}_F^\times : \mathcal{O}_F^{\times,+}] \cdot h_K$ unconditionally, and
  `classNumber_eq_shintaniSum`, `classNumber_eq_alternatingSum`, and `classNumber_eq_orbitSum`
  prove the exact paper formulas under the sharp hypothesis
  $\neg \exists u \in \mathcal{O}_F^\times,\, N_{F/\mathbb{Q}}(u) = -1$.

### 2. Trace exponent in the Bernoulli polynomial sum

- **Compiled locations (`arXiv:2309.04066v1`)**: Proposition 2.4 (line 286),
  Section 3 (lines 486, 510), and Section 4.3 (lines 838, 860).
- **Note**: The cited displays write $\mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F)^{l_2 - 1}$
  instead of $\mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F^{l_2 - 1})$ (correctly written in lines
  316, 332, 346, and 871). At $l_2 = 1$, $(\mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F))^0 = 1$,
  whereas $\mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F^0) = \mathrm{Tr}_{F/\mathbb{Q}}(1) = 2$;
  at $l_2 = 0$, $(\mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F))^{-1} \neq
  \mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F^{-1}) = \mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F)$
  since $\mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F) > 2$.
- **Compiling counterexample**: `trace_pow_zero_ne_trace_one` (`Counterexamples.lean`) proves
  $\mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F)^{1 - 1} = 1 \neq 2 =
  \mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F^{1 - 1})$ for every standing real quadratic field $F$;
  `erratum2_F5` instantiates this on $F_5$, and `erratum2_bernoulliSum_ne_on_F5` verifies that
  the full $l_1 + l_2 = 2$ Bernoulli inner sum differs at $(r_1, r_2) = (1/7, 0)$ on $F_5$.
- **Formalization**: `bernoulliShintaniTerm_eq_sum_fin` (`ShintaniFormula.lean`) uses the intended
  exponent inside the trace, $\mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F^{l_2 - 1})$.

### 3. Unequal Shintani cycle lengths when `t > 1` (Lemma 4.7 and Theorem 1.2)

- **Compiled locations (`arXiv:2309.04066v1`)**: Section 1 (Theorem 1.2, lines 149–155),
  Section 4.2 (Lemma 4.7, lines 746–760; Lemma 4.8, lines 762–815; Lemma 4.9, lines 819–833),
  and Section 4.3 (lines 854, 860, 868, 880–899).
- **Note**: In the proof of Lemma 4.7 (lines 757–759), from
  $\varepsilon_F^{M'} \equiv 1 \pmod{p\mathcal{O}_F}$ and $M =
  \mathrm{ord}_{(\mathcal{O}_F/p\mathcal{O}_F)^\times}(\varepsilon_F)$, the text infers $M'
  \mid M$ rather than $M \mid M'$. When $t > 1$ in $\varepsilon_F = s + t\theta_F$, the quotient
  map $\pi$ equates multiplication by $\varepsilon_F^M - 1$ on $\frac{1}{p}\mathcal{O}_F /
  \mathbb{Z}[\varepsilon_F]$ with $0$ only if $(\varepsilon_F^M - 1) r \in
  \mathbb{Z}[\varepsilon_F]$, which fails for some $r \in R_{F,p} \setminus \mathcal{O}_F$
  whenever $\varepsilon_F^M - 1 \notin t p \mathcal{O}_F$. Consequently, nontrivial cycles can
  have different lengths (all multiples of $M$), the base-$\varepsilon_F$ period $\ell_{F,p}$
  of $1/p$ need not equal $M$, and replacing each orbit length $|C_r|$ by $\ell_{F,p}$ in
  Theorem 1.2 alters the sum.
- **Compiling counterexample**: In `Counterexamples.lean`, let $F_{47} = \mathbb{Q}(\sqrt{47})$
  (`F₄₇`) and $K_{47,7} = F_{47}(\sqrt{-7})$ (`K₄₇₇`, $p = 7$). All standing hypotheses hold,
  including `classNumber_F47_eq_one` ($h_{F_{47}} = 1$), `no_norm_neg_one_F47` (no unit of norm
  $-1$), and `legendreSym_seven_fortySeven`, with $\varepsilon_{F_{47}} = 48 + 7\sqrt{47}$
  ($t = 7$). Then `erratum3_lemma47_counterexample` proves that $M = 2$ (`epsModOrder_F47_seven`),
  $\ell_{F_{47},7} = |C_{1/7}| = 14$ (`invPBasePeriod_F47_seven`), and $r_0 = \frac{1}{49} +
  \frac{1}{49}\varepsilon_{F_{47}} \in R_{F_{47},7} \setminus \ker(\pi)$ has cycle length
  $|C_{r_0}| = 2 \neq 14$. Furthermore, `erratum3_thm12_ne_classNumber` proves that for every
  complete cycle representative set $L$, the literal Theorem 1.2 right-hand side satisfies
  $\mathrm{litRHS} - h_{K_{47,7}} = 4110 \neq 0$.
- **Formalization**: Unconditionally for every $t \ge 1$, `epsModOrder_dvd_card_cycle` proves
  $M \mid |C_r|$, `card_cycle_eq_minimalBasePeriod` proves $|C_r| = P_r$,
  `sum_coords_shintaniCycle_eq_card` proves $\sum_{r' \in C_r}(r_1' + r_2') = |C_r|$
  (`ShintaniCycles.lean`), and `classNumber_eq_orbitSum` (`MainTheorems.lean`) establishes the
  unconditional orbit-sum form of Theorem 1.2 (summing $1 \le i \le |C_r|$ per cycle). The
  uniform period-$\ell_{F,p}$ form holds under the sharp sufficient condition $\varepsilon_F^M - 1
  \in t p \mathcal{O}_F$ (`card_cycle_eq_epsModOrder_of_pow_sub_one_mem_span_tp`,
  `classNumber_eq_cyclePeriodSum_of_pow_sub_one_mem_span_tp`), and in particular whenever
  $|t| = 1$ (`classNumber_eq_cyclePeriodSum_of_coordT_natAbs_eq_one`).

### 4. Typographical slips in Example 1 and Section 5

- **Compiled locations (`arXiv:2309.04066v1`)**: Example 1 (lines 108, 110–111, 119) for $F =
  \mathbb{Q}(\sqrt{3})$, $p = 7$, $\rho_{F,7} = 6 + \sqrt{3}$; and Table 1 (line 932) for $p = 19$,
  $\rho_{F,19} = 1 + 4\sqrt{3}$.
- **Discrepancies**:
  - Line 108 prints $D_{F,7} = -12$ and lines 110–111 print denominators $33z^2 + 12z + 1$,
    whereas $D_{F,7} = 2a + b \cdot \mathrm{Tr}_{F/\mathbb{Q}}(\sqrt{3}) = 12$ and the
    denominator is $33z^2 - 12z + 1$ (which is correctly displayed in Table 1, line 930, and
    matches the listed series coefficients $6z + 39z^2 + 270z^3 + 1953z^4 + \cdots$ and $z +
    12z^2 + 111z^3 + 936z^4 + \cdots$).
  - Line 119 prints $y_1(2) = -4$, whereas $(x_1(2), y_1(2)) = (-5, 3)$, matching the summand
    $4(-5)^2 + 4(-5)(3) + 4(3)^2 = +76$ at $m = 2$ in line 126.
  - Line 932 (Table 1, $p = 19$, $\rho_{F,19} = 1 + 4\sqrt{3}$) prints $X_{F,19}(z) = \frac{6z +
    47z^2}{-47z^2 - 12z + 1}$ and denominator $-47z^2 - 12z + 1$ in $Y_{F,19}(z)$, whereas Eqs.
    (3)–(6) give $C_{F,19} = -47$, $D_{F,19} = 2$, $X_{F,19}(z) = \frac{z +
    47z^2}{-47z^2 - 2z + 1}$, and denominator $-47z^2 - 2z + 1$ (which is used in the listed
    alternating sum $-364 + 252 - \cdots + 3892 = 11552 = 2 \cdot 5776$).
- **Lean verification**: `coeffD_six_one_sqrtThree`, `genSeriesDenom_six_one_sqrtThree`,
  `initial_coeffs_genSeriesX_six_one`, `initial_coeffs_genSeriesY_six_one`, and
  `subSeq_six_one_table` in `Papers/arxiv_2309_04066/Examples.lean`.

### 5. Additional formalization notes on definitions and proofs

- **Lines 71–74 ($\theta_F$ piecewise definition)**: The piecewise formula for $\theta_F$ omits
  squarefree $d \equiv 2 \pmod 4$, which also uses $\theta_F = \sqrt{d}$; `thetaF` (`Defs.lean`)
  handles both $d \equiv 2, 3 \pmod 4$ uniformly via `d % 4 ≠ 1`.
- **Line 207 (proof step in Lemma 2.1)**: The statement $\mathcal{O}_K^\times =
  \mathcal{O}_F^\times$ is true and proved in `units_ringOfIntegers_eq_range` (`Units.lean`),
  while the intermediate proof assertion on line 207 that $\varepsilon_K \in i\mathbb{R}
  \setminus \mathbb{R}$ and $N_{K/\mathbb{Q}}(\varepsilon_K) = \pm 1$ imply $\varepsilon_K =
  \pm i$ is repaired using $p\mathcal{O}_F$-adic valuation parity.
- **Line 277 (second remark in Section 2.1)**: Line 277 writes $u \in K$ and $\mathfrak{a}
  \subset \mathcal{O}_K$ for the unit-invariance of $\chi_{K/F}$; `heckeCharKF_span_unit_mul`
  and `heckeCharKF_span_singleton_mul_unit` (`Discriminant.lean`) formalize the intended
  statement for $u \in \mathcal{O}_F^\times$ and ideals $\mathfrak{a} \subset \mathcal{O}_F$.

## Source & Attribution

- **Title**: *Class Number Formulas for Certain Biquadratic Fields*
- **Author(s)**: Elizabeth Athaide, Emma Cardwell, Christina Thompson
- **Copyright**: Copyright © 2023 Elizabeth Athaide, Emma Cardwell, Christina Thompson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.04066 (`arXiv:2309.04066`, formalized from `arXiv:2309.04066v1`, submission 2023-09-07); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete Lean 4 formalization of the definitions, intermediate lemmas,
propositions, main theorems (Theorems 1.1 and 1.2), remarks, and worked `p = 7` examples from
*Class Number Formulas for Certain Biquadratic Fields* (`arXiv:2309.04066v1`,
`ATHAIDE_CARDWELL_THOMPSON.tex`), proved entirely under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms.

All paper declarations live in `namespace Papers.arxiv_2309_04066` and use canonical number
field, unit, class group, conductor, Hecke $L$-function, Shintani cone, and Pisot greedy
expansion carriers from `Mathlib`, `TauCeti`, and `PaperLib`.

### Scope Notes & Source Discrepancies

- **Verified source discrepancies (`## Formalization Notes`)**: Three mathematical discrepancies in
  `arXiv:2309.04066v1` affect unguarded statements in the preprint when specialized to arbitrary
  real quadratic fields $F = \mathbb{Q}(\sqrt{d})$ with $h_F = 1$:
  1. When $F$ admits a unit of norm $-1$ (e.g., $F = \mathbb{Q}(\sqrt{5})$), $[\mathcal{O}_F^\times
: \mathcal{O}_F^{\times,+}] = 4$ rather than $2$. The general theorems compute
     $[\mathcal{O}_F^\times : \mathcal{O}_F^{\times,+}] \cdot h_K$, and the exact paper formulas
     hold under the sharp hypothesis $\neg \exists u \in \mathcal{O}_F^\times,\, N_{F/\mathbb{Q}}(u)
     = -1$.
  2. Several intermediate displays write $\mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F)^{l_2 - 1}$ in
     place of $\mathrm{Tr}_{F/\mathbb{Q}}(\varepsilon_F^{l_2 - 1})$.
  3. In Theorem 1.2 and Lemma 4.7, when $t > 1$ in $\varepsilon_F = s + t\theta_F$,
     nontrivial Shintani cycles can have distinct lengths (all multiples of the order $M$ of
     $\varepsilon_F$ modulo $p\mathcal{O}_F$, not necessarily equal to $\ell_{F,p}$, e.g., $F =
     \mathbb{Q}(\sqrt{47}), p = 7$). The unconditional orbit-sum form `classNumber_eq_orbitSum`
     holds for all $t \ge 1$, while the uniform period-$\ell_{F,p}$ form holds under the sharp
     condition $\varepsilon_F^M - 1 \in t p \mathcal{O}_F$ (and in particular whenever $|t| = 1$).
  Genuine-carrier counterexamples for all three discrepancies and typographical slips in Example 1
  and Table 1 are proved in `Counterexamples.lean` and documented in [Formalization Notes](#formalization-notes).
- **Worked numerical tables (Section 5)**: The general formulas for $F = \mathbb{Q}(\sqrt{3})$
  and all inert primes $p \ge 7$ with $p \equiv 3 \pmod 4$ (`classNumber_eq_alternatingSum_sqrtThree`,
  `invPBasePeriod_eq_epsModOrder_sqrtThree`, `classNumber_eq_cyclePeriodSum_sqrtThree`) and the
  full Examples 1–2 computations at $p = 7$ ($h_{\mathbb{Q}(\sqrt{3},\sqrt{-7})} = 2$) are proved in
  `Examples.lean`; the higher-prime summary rows ($p \in \{19, 31, 43, 67, 79\}$) in Tables 1–2
  are instances of those general theorems and are not tabulated term-by-term.

## Module Map

- [Papers/arxiv_2309_04066/](Papers/arxiv_2309_04066/) — Umbrella entry point re-exporting all
  paper modules.
- [Defs.lean](Papers/arxiv_2309_04066/Defs.lean) — Standing algebraic setup $F = \mathbb{Q}(\sqrt{d})$, $K = F(\sqrt{-p})$,
  roots of unity $\mu_K = \{\pm 1\}$ (`torsionOrder_K_eq_two`), relative conjugation `conjKF`, and
  integral generator `thetaF` ($\mathcal{O}_F = \mathbb{Z}[\theta_F]$).
- [Units.lean](Papers/arxiv_2309_04066/Units.lean) — Totally positive unit subgroup `posUnitsSubgroup`, totally positive
  fundamental unit `fundPosUnit` ($\varepsilon_F = s + t\theta_F$), exact index dichotomy
  `unitSignIndex` $\in \{2, 4\}$, inertness of $p\mathcal{O}_F$, equality $\mathcal{O}_K^\times =
  \mathcal{O}_F^\times$ (`units_ringOfIntegers_eq_range`), unit index $Q(K) = 1$, and binary
  quadratic form `quadFormF`.
- [Discriminant.lean](Papers/arxiv_2309_04066/Discriminant.lean) — Relative $\mathcal{O}_F$-basis
  $\{1, \frac{1+\sqrt{-p}}{2}\}$ (`basisHalfGenKF`), relative discriminant `relDiscr_eq_span_p`
  ($\mathfrak{D}_{K/F} = p\mathcal{O}_F$), regulator relation `regulator_eq_two_mul_regulator`
  ($R_K = 2 R_F$), conductor of `abelianConductor F K`, and primitive quadratic Hecke character
  `heckeCharKF` with unit invariance (`heckeCharKF_span_unit_mul`).
- [ShintaniSet.lean](Papers/arxiv_2309_04066/ShintaniSet.lean) — Shintani set $R_{F,p}$ (`shintaniSet`), integer
  coordinate characterization (`mem_shintaniSet_iff_natCoords`, $|R_{F,p}| = |t|p^2$),
  $\mathbb{Z}[\varepsilon_F]$-module projection `shintaniProj` onto $\mathcal{O}_F / p\mathcal{O}_F$,
  kernel characterization $\ker(\pi) = R_{F,p} \cap \mathcal{O}_F$, and $|t|$-element kernel
  enumeration (`kerShintaniProjEquivFin`).
- [ShintaniFormula.lean](Papers/arxiv_2309_04066/ShintaniFormula.lean) — Integral multiple `shintaniMulP`, degree-$2$
  Bernoulli sum `bernoulliShintaniTerm`, and Shintani class number formula
  (`unitSignIndex_mul_classNumber_eq_shintaniSum`, `classNumber_eq_shintaniSum`).
- [RationalGenerating.lean](Papers/arxiv_2309_04066/RationalGenerating.lean) — Multiplicative generator
  `IsMulGenQuotSpanP` ($\rho_{F,p} = a + b\theta_F$), invariants $C_{F,p}, D_{F,p}$, rational
  generating series `genSeriesX`, `genSeriesY`, Shintani coset sequences `subSeqX`, `subSeqY`,
  bijection onto $R_{F,p} \setminus \ker(\pi)$ (`cosetElemEquivNonKer`), and alternating Hecke
  character evaluation $(-1)^m$.
- [ShintaniCycles.lean](Papers/arxiv_2309_04066/ShintaniCycles.lean) — Action of $\mathcal{O}_F^{\times,+}$ on $R_{F,p}$,
  `shintaniCoord₁_fundPosUnitPos_smul`, $\lceil \varepsilon_F \rceil = \mathrm{Tr}(\varepsilon_F)$,
  base-$\varepsilon_F$ greedy expansions (`mem_adjoin_of_finite_base_expansion`,
  `periodSeq_posUnit_smul_cyclic_shift`), equivariance of $\pi$, cycle-length divisibility and
  uniform-period criteria, orbit coordinate sum, and character orthogonality.
- [MainTheorems.lean](Papers/arxiv_2309_04066/MainTheorems.lean) — **Theorem 1.1** (`classNumber_eq_alternatingSum` and
  `unitSignIndex_mul_classNumber_eq_alternatingSum`) and **Theorem 1.2** (unconditional orbit-sum
  `classNumber_eq_orbitSum` and uniform-period `classNumber_eq_cyclePeriodSum_*`).
- [PrimeDensity.lean](Papers/arxiv_2309_04066/PrimeDensity.lean) — Natural and Dirichlet density $1/4$ for inert primes
  $p \equiv 3 \pmod 4$ with $\left(\frac{d}{p}\right) = -1$ (Section 1, Remark).
- [Examples.lean](Papers/arxiv_2309_04066/Examples.lean) — Section 5 specializations for $F = \mathbb{Q}(\sqrt{3})$ and
  full Examples 1 and 2 calculations at $p = 7$ ($h_{\mathbb{Q}(\sqrt{3},\sqrt{-7})} = 2$).
- [Counterexamples.lean](Papers/arxiv_2309_04066/Counterexamples.lean) — Compiling genuine-carrier counterexamples on
  $F = \mathbb{Q}(\sqrt{5}), p = 7$ and $F = \mathbb{Q}(\sqrt{47}), p = 7$.

### Supporting Paper-Independent `PaperLib` Modules

- `PaperLib/NumberTheory/AlgebraicIntegers/PisotExpansion/{Basic,QuadraticUnit}.lean`: greedy
  base-$\beta$ expansions for Pisot units and quadratic algebraic integers.
- `PaperLib/NumberTheory/LSeries/DirichletZero.lean`: functional-equation $L(0, \chi)$
  evaluations.
- `PaperLib/NumberTheory/LSeries/ShintaniCone/{Basic,Continuation,Evaluation,Mellin}.lean`:
  Shintani cone zeta series, analytic continuation, Mellin transform, and zero-value Bernoulli
  evaluation.

## Statement Correspondence

| Paper Item (compiled `.tex` lines) | Lean Declaration(s) |
|:--- |:--- |
| Standing setup & $\theta_F$ (Sec. 1, L69–76; Sec. 2.1, L190–200) | `thetaF`, `basisThetaF`, `torsionOrder_K_eq_two` (`Defs.lean`) |
| Eqs. (3)–(6), $Q_F$ (Sec. 1, L79–95) | `coeffC`, `coeffD`, `genSeriesX`, `genSeriesY` (`RationalGenerating.lean`), `quadFormF` (`Units.lean`) |
| **Theorem 1.1** (L97–103; Sec. 3, L448–569) | `unitSignIndex_mul_classNumber_eq_alternatingSum`, `classNumber_eq_alternatingSum` (`MainTheorems.lean`) |
| Remark: density $1/4$ (Sec. 1, L104–105) | `hasNaturalDensity_inertThreeModFourPrimes`, `hasDirichletDensity_inertThreeModFourPrimes` (`PrimeDensity.lean`) |
| **Example 1** ($F=\mathbb{Q}(\sqrt{3}), p=7$, L107–128) | `classNumber_eq_two_of_sqrt_neg_seven`, `classNumber_biquadThreeSeven`, `subSeq_six_one_table` (`Examples.lean`) |
| Shintani set & action (L132–148, L354–356, L584–605) | `shintaniSet` (`ShintaniSet.lean`), `instMulActionPosUnitsShintaniSet`, `shintaniStep` (`ShintaniCycles.lean`) |
| **Theorem 1.2** (L149–155; Sec. 4.3, L835–899) | `unitSignIndex_mul_classNumber_eq_orbitSum`, `classNumber_eq_orbitSum`, `classNumber_eq_cyclePeriodSum_of_pow_sub_one_mem_span_tp` (`MainTheorems.lean`) |
| **Example 2** ($F=\mathbb{Q}(\sqrt{3}), p=7$, L157–171) | `invPBasePeriod_sqrtThree_seven`, `isShintaniCycleReps_shintaniRepsSeven`, `classNumber_biquadThreeSeven_example2` (`Examples.lean`) |
| Lemma 2.1 (L201–208) | `units_ringOfIntegers_eq_range`, `unitIndex_K_eq_one` (`Units.lean`) |
| Lemma 2.2 (L224–238) | `regulator_eq_two_mul_regulator` (`Discriminant.lean`) |
| Lemma 2.3 (L248–263) | `basisHalfGenKF`, `relDiscr_eq_span_p` (`Discriminant.lean`) |
| Remarks in Sec. 2.1 (L273–278) | `abelianConductor_finitePart_eq`, `heckeCharKF_span_unit_mul` (`Discriminant.lean`) |
| Proposition 2.4 (L283–352) | `unitSignIndex_mul_classNumber_eq_shintaniSum`, `classNumber_eq_shintaniSum` (`ShintaniFormula.lean`) |
| Lemma 2.6 (L367–394) | `mem_shintaniSet_iff_natCoords`, `card_shintaniSet` (`ShintaniSet.lean`) |
| Proposition 2.7 & Remark (L400–414) | `instModuleShintaniSet`, `shintaniProj`, `surjective_shintaniProj`, `shintaniProjQuotKerLinearEquiv` (`ShintaniSet.lean`) |
| Lemma 2.8 (L415–422) | `mem_ker_shintaniProj_iff` (`ShintaniSet.lean`) |
| Lemma 2.9 (L425–446) | `kappaElem`, `kerShintaniProjEquivFin`, `card_ker_shintaniProj` (`ShintaniSet.lean`) |
| Lemma 4.1 (L587–603) | `invPQuotientMulAction`, `instMulActionPosUnitsShintaniSet` (`ShintaniCycles.lean`) |
| Lemma 4.2 (L618–635) | `mem_adjoin_of_finite_base_expansion` (`ShintaniCycles.lean`) |
| Proposition 4.3 (L636–644) | `periodSeq_posUnit_smul_cyclic_shift` (`ShintaniCycles.lean`) |
| Lemma 4.4 (L645–663) | `shintaniCoord₁_fundPosUnitPos_smul`, `shintaniCoord₂_fundPosUnitPos_smul`, `fundPosUnitPos_smul_shift_unique` (`ShintaniCycles.lean`) |
| Lemma 4.5 (L666–685) | `ceil_emb_fundPosUnit_eq_trace` (`ShintaniCycles.lean`) |
| Lemma 4.6 (L737–744) | `shintaniProj_posUnit_smul` (`ShintaniCycles.lean`) |
| Lemma 4.7 (L746–760) | `epsModOrder_dvd_card_cycle`, `card_cycle_eq_epsModOrder_of_pow_sub_one_mem_span_tp` (`ShintaniCycles.lean`) |
| Lemma 4.8 (L762–815) | `card_cycle_eq_minimalBasePeriod`, `minimalBasePeriod_eq_epsModOrder_of_coordT_natAbs_eq_one` (`ShintaniCycles.lean`) |
| Lemma 4.9 (L819–833) | `sum_coords_shintaniCycle_eq_card` (`ShintaniCycles.lean`) |
| Section 5 (L900–990) | `classNumber_eq_alternatingSum_sqrtThree`, `classNumber_eq_cyclePeriodSum_sqrtThree`, `greedyDigits_fundPosUnit_sqrtThree_one_div_seven` (`Examples.lean`) |
