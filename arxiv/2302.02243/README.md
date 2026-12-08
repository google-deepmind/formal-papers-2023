# Divisibility Properties for Integer Sequences (`arXiv:2302.02243`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Divisibility Properties of Integer Sequences*
- **Author(s)**: Daniel B. Shapiro
- **Copyright**: Copyright © 2023 Daniel B. Shapiro (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.02243 (`arXiv:2302.02243v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

*(Note: the manuscript LaTeX title in `main.tex` reads "Divisibility Properties for Integer Sequences", while the arXiv record uses "Divisibility Properties of Integer Sequences".)*

## Overview & Verification Scope

This directory contains a Lean 4 formalization of Daniel B. Shapiro's preprint (`arXiv:2302.02243`), proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2302_02243`.

Every sound definition, construction, lemma, proposition, theorem, corollary, and separation example in `main.tex` is proved in full, with three statement discrepancies documented in [Formalization Notes](#formalization-notes):

1. **Refuted result (Subsection 4.3 Theorem, `main.tex:1159-1161`)**: The claimed classification of degree $\le 2$ binomid polynomials with $f(1) = 1$ omits $f(x) = -2x^2 + 3x$. We prove a public disproof and non-vacuity witness under standard Lean axioms (see [Formalization Notes](#formalization-notes) below); no other claims in the paper depend on this theorem.
2. **Repaired result (Subsection 4.4 Proposition `degenerate`, `main.tex:1190-1193`)**: The literal statement is refuted by the geometric solution $f(n) = 2^n$ of $f(n+2) = 5 f(n+1) - 6 f(n)$, and the sharp repaired theorem is proved under the non-degeneracy hypothesis $f(1)^2 - P f(1) f(0) + Q f(0)^2 \ne 0$.
3. **Coprime-parameter condition for Lucas GCD sequences (Subsections 4.1 & 4.4, `main.tex:1049, 1180`)**: We prove that never-zero Lucas sequences $U_{P,Q}$ are GCD sequences when $\gcd(P, Q) = 1$, and give the explicit counterexample $U_{4,2}$ when $\gcd(P, Q) > 1$.

## Module Map

| File | Paper section | Key contents |
| :--- | :--- | :--- |
| [`Papers/arxiv_2302_02243/`](Papers/arxiv_2302_02243/) | Barrel export | Re-exports all seven modules |
| [`Defs.lean`](Papers/arxiv_2302_02243/Defs.lean) | Definitions (`§1–§4`) | `IsNeverZero`, `binomidFactorial` (`StrongDivisibility.corial`), `binomidCoeff`, `binomidInt` (`StrongDivisibility.cnomial`), `IsBinomid`, `rowSeq`, `colSeq`, `binomidPyramid`, `IsBinomidAtLevel`, `IsBinomidAtEveryLevel`, `IsDivisorChain`, `IsDivisible`, `divProd`, `IsDivisorProd`, `IsGCDSeq` (`StrongDivisibility.IsStrongDivisibilitySeq`), `IsComboSum` |
| [`BinomidTriangle.lean`](Papers/arxiv_2302_02243/BinomidTriangle.lean) | Section 1 (`main.tex:182-548`) | Pascal's triangle $\Delta(I)$, Lemma `bin-basic` (1)--(4), v. Zeipel / Gessel--Viennot determinant `det_choose_eq_binomidCoeff_pascalCol`, `isBinomid_pascalCol`, Proposition `every_level_1`, Remark `log-bin` (1)--(2), level-2 counterexamples (`triangularSeq`, `exLevel2Seq`) |
| [`BinomidPyramid.lean`](Papers/arxiv_2302_02243/BinomidPyramid.lean) | Section 2 (`main.tex:551-705`) | Lemma `symmetry` (3-fold rotational symmetry), Proposition `ColRow` and its note (`binomidCoeffQ_colSeqQ_eq_rowSeqQ`), Corollary `ColRowBin` (`all_cols_isIntBinomid_iff_all_rows`, `isBinomidAtEveryLevel_iff_pyramid_int`), cross-section corollaries |
| [`DivisorProducts.lean`](Papers/arxiv_2302_02243/DivisorProducts.lean) | Section 3 (`main.tex:710-1017`) | Homogeneous cyclotomic factorization of $G_{a,b}$, Lemma `DP_basics` (1)--(5), multiplicative Möbius inversion (`divProdQ_inversion`, `isDivisorProd_iff_mobius_int`), Theorem `DP_Bin` (`IsDivisorProd.isBinomidAtEveryLevel`), Lemma `lucas` (`lucasU_eq_divProd`, `isDivisorProd_lucasU`, `isBinomidAtEveryLevel_fib`), multiplicative divisibility sequences & Euler's totient, Remark/Aside characterizations, separation examples (`almostConstSeq`, `exH`) |
| [`GcdAndComboSum.lean`](Papers/arxiv_2302_02243/GcdAndComboSum.lean) | Subsections 4.1--4.2 (`main.tex:1024-1126`) | Theorem `GCD-divprod` (`IsGCDSeq.isDivisorProd`), GCD closure under `gcd` and composition, $2^{F_n} - 1$ (`isGCDSeq_powFibSubOne`), Lemma `bin_recurse` (`binomidCoeff_recurse`), Bézout characterization `isComboSum_iff_bezout`, Proposition `gcd-criterion` (`IsComboSum.isBinomid`), `IsComboSum.isDivisible`, separation witness `almostConstTwo` |
| [`PolynomialSeqs.lean`](Papers/arxiv_2302_02243/PolynomialSeqs.lean) | Subsection 4.3 (`main.tex:1130-1166`) | Bridge `exists_intValued_of_intValuedAtPos` to `Polynomial.intValued ℤ ℚ`, divisibility rigidity (`eq_C_mul_X_pow_of_dvd_two_mul_infinite`), Pascal column and Hoggatt polynomials (`pascalColPoly`, `hoggattPoly`), and refutation of the degree $\le 2$ binomid polynomial classification (`not_deg_le_two_binomid_classification`, `not_deg_le_two_binomid_classification_complex`) |
| [`LinearRecurrences.lean`](Papers/arxiv_2302_02243/LinearRecurrences.lean) | Subsection 4.4 (`main.tex:1169-1223`) | Order-2 recurrences with $f(0) = 0$ (`orderTwo_properties_of_zero`, `isGCDSeq_lucasU_of_isCoprime`, `not_isGCDSeq_lucasU_four_two`), $Q = 0$ reduction (`orderTwo_zero_right`), Hall's identity `orderTwo_two_mul_add_pow_mul_zero` and bound `dvd_pow_mul_zero_of_isDivisible`, counterexample `not_prop_degenerate_literal` and repaired `isOfFinOrder_ratio_of_orderTwo_isDivisible` via `TauCeti.hasFiniteNondegenerateSolutions_of_fg`, and order-3 witness `triangularSeq_openQuestion_two` |

## Upstream Canonical Carriers Reused

- `StrongDivisibility.IsStrongDivisibilitySeq`, `StrongDivisibility.apparition`, `StrongDivisibility.corial`, `StrongDivisibility.cnomial` (`PaperLib.NumberTheory.StrongDivisibility.Basic`)
- `ArithmeticFunction.moebius` (`Mathlib.NumberTheory.ArithmeticFunction.Moebius`) and `padicValInt` / `padicValRat` (`Mathlib.NumberTheory.Padics.PadicVal.Basic`)
- `TauCeti.homogeneousCyclotomic` (`TauCeti.RingTheory.Polynomial.Cyclotomic.Homogeneous`) and `MvPolynomial.esymmAlgEquiv` (`Mathlib.RingTheory.MvPolynomial.Symmetric.FundamentalTheorem`)
- `Matrix.det_vandermonde` (`Mathlib.LinearAlgebra.Vandermonde`)
- `LucasSequence.lucasU`, `LucasSequence.lucasV` (`PaperLib.NumberTheory.LucasSequence.Basic`) and `LinearRecurrence.orderTwo` (`PaperLib.Algebra.LinearRecurrence.Lucas`)
- `Polynomial.intValued` (`PaperLib.RingTheory.Polynomial.IntValued`)
- `TauCeti.hasFiniteNondegenerateSolutions_of_fg` (`PaperLib.NumberTheory.DiophantineApproximation.SUnitEquation`)

## Formalization Notes

### Formalization Errata and Statement Notes (`arXiv:2302.02243`)

Source: Daniel B. Shapiro, *Divisibility Properties for Integer Sequences* (`arXiv:2302.02243`, compiled LaTeX in `main.tex`).

The formalization surfaced three mathematical statement discrepancies in `main.tex`. Every counterexample, disproof, and repair below is proved in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Subsection 4.3 Theorem (Theorem 25): Degree $\le 2$ Binomid Polynomials (`main.tex:1159-1161`)

- **Compiled statement**: For an integer-valued binomid polynomial $f$ with $f(1) = 1$ and $\deg(f) \le 2$, the theorem asserts that $f$ is one of $1$, $x$, $\binom{x+1}{2}$, $x^2$, or $\binom{2x}{2}$.
- **Discrepancy**: The list omits the degree-$2$ integer-valued polynomial
  $$f(x) = -2x^2 + 3x = x(3 - 2x),$$
  whose values on $n \ge 1$ are $1, -2, -9, -20, -35, \dots$ (never zero, with $f(1) = 1$). Its $f$-factorials satisfy
  $$\langle m \rangle_f! \cdot 2^{m - 1} = (-1)^{m - 1} m (2m - 2)! \qquad (m \ge 1),$$
  and for all $a, b \ge 1$ its nomid coefficients are the exact integers
  $$\binom{a + b}{a}_f = -\left((2a - 1)\binom{2a + 2b - 2}{2a} + (2b - 1)\binom{2a + 2b - 2}{2b}\right) \in \mathbb{Z}.$$
  Hence $f$ satisfies every standing and local hypothesis of the theorem (including non-vanishing on $\mathbb{Z}^+$ and $f(1) = 1$), yet $f(2) = -2$ distinguishes it from all five listed polynomials.
- **Formalization**:
  - Counterexample and binomidity proof: `Papers.arxiv_2302_02243.binomidPolyCounterexample`, `Papers.arxiv_2302_02243.binomidFactorial_binomidPolyCounterexample`, `Papers.arxiv_2302_02243.binomidCoeff_binomidPolyCounterexample`, `Papers.arxiv_2302_02243.isBinomid_binomidPolyCounterexample`.
  - Public disproofs: `Papers.arxiv_2302_02243.not_deg_le_two_binomid_classification` (over `Polynomial.intValued ℤ ℚ`) and `Papers.arxiv_2302_02243.not_deg_le_two_binomid_classification_complex` (over `Polynomial ℂ`).
  - Public non-vacuity witness: `Papers.arxiv_2302_02243.nonvacuity_deg_le_two_binomid_poly` (exhibiting both $x^2$ inside the list and $-2x^2 + 3x$ outside it).
  - Downstream impact: No subsequent claims in `arXiv:2302.02243` depend on this theorem.

### 2. Subsection 4.4 Proposition : Divisible Order-2 Recurrences (`main.tex:1190-1193`)

- **Compiled statement**: If $f$ satisfies $f(n + 2) = P f(n + 1) - Q f(n)$ ($n \ge 1$) with characteristic polynomial $(x - \alpha)(x - \beta) = x^2 - Px + Q$, $Q f(0) \ne 0$, and $f$ is divisible, then $\alpha / \beta$ is a root of unity.
- **Discrepancy**: As stated, the proposition omits two necessary conditions that are used implicitly in the proof via Hall's identity and Ward's theorem:
  1. The recurrence must hold starting at $n = 0$ (otherwise $f(0)$ is unconstrained by $(f_n)_{n \ge 1}$ and Hall's identity $f(2n) + Q^n f(0) = V_n f(n)$ does not hold).
  2. Even when the recurrence holds for all $n \ge 0$, the initial values $(f(0), f(1))$ must not kill one of the two characteristic roots in Binet's formula: taking $P = 5$, $Q = 6$, $\alpha = 3$, $\beta = 2$, and $f(n) = 2^n$ satisfies $f(n + 2) = 5 f(n + 1) - 6 f(n)$ for all $n \ge 0$, $Q f(0) = 6 \ne 0$, and $f$ is divisible (even a divisor-product), yet $\alpha / \beta = 3/2$ is not a root of unity.
- **Sharp repair**: Requiring the recurrence for all $n \ge 0$ (`(LinearRecurrence.orderTwo P Q).IsSolution f`) together with the exact non-degeneracy condition
  $$f(1)^2 - P f(1) f(0) + Q f(0)^2 \ne 0$$
  (equivalently, both Binet coefficients $f(1) - \beta f(0)$ and $f(1) - \alpha f(0)$ are nonzero) excludes single-root geometric solutions and makes the conclusion true.
- **Formalization**:
  - Counterexample and disproof of the literal statement: `Papers.arxiv_2302_02243.prop_degenerate_counterexample`, `Papers.arxiv_2302_02243.not_prop_degenerate_literal`.
  - Sharp repaired theorem (proved via Hall's bound `Papers.arxiv_2302_02243.dvd_pow_mul_zero_of_isDivisible` and the finitely generated $S$-unit equation theorem `TauCeti.hasFiniteNondegenerateSolutions_of_fg`): `Papers.arxiv_2302_02243.isOfFinOrder_ratio_of_orderTwo_isDivisible`, `Papers.arxiv_2302_02243.exists_pow_eq_one_ratio_of_orderTwo_isDivisible`.

### 3. Subsections 4.1 and 4.4 Prose Remarks: Lucas Sequences as GCD Sequences (`main.tex:1049`, `main.tex:1180`)

- **Compiled statement**: The prose in `main.tex:1049` (citing Carmichael) and `main.tex:1180` states that every Lucas sequence $U_{P,Q}$ (and every order-2 solution with $f(0) = 0$) is a GCD sequence without stating $\gcd(P, Q) = 1$.
- **Discrepancy**: When $\gcd(P, Q) > 1$, $U_{P,Q}$ need not be a GCD sequence even when never zero: for $P = 4$, $Q = 2$, the sequence $U_{4,2} = (1, 4, 14, 48, \dots)$ is strictly increasing and never zero on $n \ge 1$, yet $\gcd(U_2, U_3) = \gcd(4, 14) = 2 \ne 1 = |U_1|$.
- **Sharp repair**: Adding the standard coprimality hypothesis $\gcd(P, Q) = 1$ (`IsCoprime P Q`) yields the GCD property (while the divisor-product, divisibility, ComboSum, and binomid-at-every-level properties hold for all never-zero $U_{P,Q}$ without coprimality).
- **Formalization**:
  - Counterexample: `Papers.arxiv_2302_02243.not_isGCDSeq_lucasU_four_two`.
  - Repaired theorems: `Papers.arxiv_2302_02243.gcd_lucasU_of_isCoprime`, `Papers.arxiv_2302_02243.isGCDSeq_lucasU_of_isCoprime`, `Papers.arxiv_2302_02243.orderTwo_properties_of_zero`.
