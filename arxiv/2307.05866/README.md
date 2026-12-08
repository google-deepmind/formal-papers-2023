# Somos-4 Equation and Related Equations

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Author**: Andrei K. Svinin
- **Title**: *Somos-4 equation and related equations*
- **Publication**: *Advances in Applied Mathematics*, February 2024 (DOI: `10.1016/j.aam.2023.102609`)
- **Identifier**: `arXiv:2307.05866`
- **Informal source**: `main.tex`
- **Package modules**: [`Papers/arxiv_2307_05866/`](Papers/arxiv_2307_05866/) (`Papers.arxiv_2307_05866`)

## Formalization Notes

Formalization notes and statement discrepancies observed in Andrei K. Svinin,
*Somos-4 equation and related equations* (`arXiv:2307.05866`, source
`main.tex`). Each entry records the
compiled source location, mathematical discrepancy, compiling Lean counterexample on genuine
solutions satisfying the paper's standing assumptions, and sharp amended Lean statement.

---

### 1. Missing $t_0$ in the denominator of $B$ in Theorem 1.2

- **Source location**: Section 1, Theorem 1.2, display after (1.10)
  (`main.tex`, line 112, `arXiv:2307.05866`).
- **Note**: The paper writes
  $$A = \frac{t_0}{\sigma(z_0)}, \qquad B = \frac{t_1 \sigma(z_0) \sigma(\kappa)}{\sigma(z_0 + \kappa)}.$$
  Substituting into $t_n = A B^n \sigma(z_0 + n\kappa) / \sigma(\kappa)^{n^2}$ at $n = 1$ gives
  $$A B \frac{\sigma(z_0 + \kappa)}{\sigma(\kappa)} = \frac{t_0}{\sigma(z_0)} \cdot \frac{t_1 \sigma(z_0) \sigma(\kappa)}{\sigma(z_0 + \kappa)} \cdot \frac{\sigma(z_0 + \kappa)}{\sigma(\kappa)} = t_0 t_1,$$
  which equals $t_1$ only when $t_0 = 1$ (or $t_1 = 0$).
- **Lean counterexample**: `Papers.arxiv_2307_05866.not_somosFour_sigma_solution_unrepaired_B` in
  [`EllipticSomos.lean`](Papers/arxiv_2307_05866/EllipticSomos.lean) constructs the genuine non-degenerate Somos-4
  sequence $t_n = 2 \cdot \mathrm{classicalSomosFour}_n$ ($\alpha = \beta = 1$, $t_k \neq 0$,
  $H = 4$, $g_2^3 - 27 g_3^2 = 37 \neq 0$) and proves that for every period pair `L : PeriodPair`
  and all $\kappa, z_0 \in \mathbb{C}$ with $\kappa, z_0, z_0 + \kappa \notin \Lambda_L$, the
  printed formula evaluates at $n = 1$ to $4 \neq 2 = t_1$.
- **Formalized statement**: With $B = \frac{t_1 \sigma(z_0) \sigma(\kappa)}{t_0 \sigma(z_0 + \kappa)}$,
  the representation holds for all nonzero Somos-4 sequences with $\alpha \neq 0$ and
  $g_2^3 - 27 g_3^2 \neq 0$, proved in `Papers.arxiv_2307_05866.somosFour_sigma_solution` and
  `Papers.arxiv_2307_05866.somosFour_sigma_solution_exists` ([`EllipticSomos.lean`](Papers/arxiv_2307_05866/EllipticSomos.lean)).

---

### 2. Variable mismatch ($r$ for $m$, $q$ for $u$) in Lucas's identity (4.2)

- **Source location**: Section 4, Remark 4.1, equation (4.2)
  (`main.tex`, lines 428–432, `arXiv:2307.05866`).
- **Note**: Substituting $s = 0$ and $m = 1$ into (4.1) (line 424) yields
  $Q^{u - 1} D_{n - u} D_{n + u} = D_u^2 D_{n - 1} D_{n + 1} - D_{u - 1} D_{u + 1} D_n^2$.
  The text instead writes "$s = 0$ and $r = 1$" (no variable $r$ appears in (4.1))
  and prints $q$ in place of $u$ on the powers of $Q$ and $D$ in
  $$Q^{q - 1} D_{n - u} D_{n + u} = D_q^2 D_{n - 1} D_{n + 1} - D_{u - 1} D_{u + 1} D_n^2.$$
- **Lean counterexample**: `Papers.arxiv_2307_05866.lucasD_lucas_identity_printed_ne` in
  [`LucasVajda.lean`](Papers/arxiv_2307_05866/LucasVajda.lean) evaluates the printed display on the Fibonacci sequence
  ($P = 1, Q = -1$) at $n = 4, u = 2, q = 3$, obtaining $8 \neq 22$.
- **Formalized statement**: `Papers.arxiv_2307_05866.lucasD_lucas_identity` in [`LucasVajda.lean`](Papers/arxiv_2307_05866/LucasVajda.lean)
  proves $Q^{u - 1} D_{n - u} D_{n + u} = D_u^2 D_{n - 1} D_{n + 1} - D_{u - 1} D_{u + 1} D_n^2$
  for all $u, n \in \mathbb{Z}$ and any commutative ring $R$ with `IsUnit Q`.

---

### 3. Cube-root denominator $\sqrt[3]{Q}$ in the Section 4 formula for $W_4$

- **Source location**: Section 4, unlabelled display for $W_2, W_3, W_4$
  (`main.tex`, line 522, `arXiv:2307.05866`).
- **Note**: Line 522 prints
  $$W_4 = -\mathcal{I}\sqrt{\alpha} = \frac{P(P^2 - 2Q)}{\sqrt[3]{Q}},$$
  using $\sqrt[3]{Q} = Q^{1/3}$ in place of $Q^{3/2} = q^3$ (where $q^2 = Q$), as required by
  $-\mathcal{I}\sqrt{\alpha} = \frac{P^2 - 2Q}{Q} \cdot \frac{P}{Q^{1/2}}$ and by the formula
  $W_n = D_n / Q^{(n-1)/2}$ on line 526.
- **Lean counterexample**: `Papers.arxiv_2307_05866.lucasW_four_cube_root_denom_ne` in
  [`LucasVajda.lean`](Papers/arxiv_2307_05866/LucasVajda.lean) verifies both at $(P, Q, q) = (1, 4, 2)$ that $W_4 = -7/8$
  ($4 \neq 8^3$) and at $(P, Q, q, c) = (1, 64, 8, 4)$ ($q^2 = 64 = c^3$) that
  $W_4 = -127/512 \neq -127/4 = P(P^2 - 2Q)/c$.
- **Formalized statement**: `Papers.arxiv_2307_05866.lucasW_four` in [`LucasVajda.lean`](Papers/arxiv_2307_05866/LucasVajda.lean) proves
  $W_4 = P(P^2 - 2Q) q^{-3}$ for any commutative ring $R$ with `IsUnit q` ($q^2 = Q$), matching
  `Papers.arxiv_2307_05866.companionEDS` via `Papers.arxiv_2307_05866.lucasW_eq_companionEDS`.

---

### 4. Parameter choice $q = p + 1$ in the odd van der Poorten–Swart identity

- **Source location**: Section 5, prose and second display following Theorem 5.1
  (`main.tex`, lines 618–625, `arXiv:2307.05866`).
- **Note**: The text states that taking $N = 2p$ and $N = 2p + 1$, "with $q = p + 1$ in
  both cases", in (5.1) yields both van der Poorten–Swart relations. For
  $N = 2p + 1$ and $q = p + 1$, however, $N - p - q = 0$ and $W_0 = 0$, so (5.1)
  collapses identically to $0 = 0$ rather than yielding
  $W_1 W_2 t_{n-p} t_{n+p+1} = W_p W_{p+1} t_{n-1} t_{n+2} - W_{p-1} W_{p+2} t_n t_{n+1}$.
- **Lean counterexample**: `Papers.arxiv_2307_05866.vanDerPoortenSwart_odd_literal_q_eq_succ` in
  [`EllipticSomos.lean`](Papers/arxiv_2307_05866/EllipticSomos.lean) proves that $(N, q) = (2p + 1, p + 1)$ reduces both
  sides of (5.1) to $0$ identically for all fields and sequences, whereas on
  `classicalSomosFour` at $p = 1, n = 0$ the target left-hand side evaluates to
  $W_1 W_2 t_{-1} t_2 = 2 \neq 0$.
- **Formalized statement**: Substituting $(N, p, q, n) \mapsto (2p + 1, p - 1, p, n - p)$ into
  (5.1) gives the displayed odd identity, proved in `Papers.arxiv_2307_05866.vanDerPoortenSwart_odd`
  ([`EllipticSomos.lean`](Papers/arxiv_2307_05866/EllipticSomos.lean)).

---

### 5. Stray `= 0`, sign of $\beta_d$, and $W_d \neq 0$ in the subsequence corollary

- **Source location**: Section 5, Corollary 5.2 (5.3), its proof, display (5.4),
  and the $d = 2, 3$ examples (`main.tex`, lines 641–660,
  `arXiv:2307.05866`).
- **Note**:
  1. Line 641 appends a stray `= 0` at the end of
     $W_d^2 t_n t_{n+4d} = W_{2d}^2 t_{n+d} t_{n+3d} - W_d W_{3d} t_{n+2d}^2 = 0$.
  2. Line 645 ((5.4)) omits the minus sign and the nonvanishing condition $W_d \neq 0$,
     writing $\beta_d = W_{3d} / W_d$ rather than $\beta_d = -W_{3d} / W_d$ (so that line 641
     rewrites into the $+\beta_d t_{d, n+2}^2$ convention of (5.3)).
  3. Consequently, the explicit formulas for $d = 2$ (line 653) and $d = 3$ (line 658) print
     $+\beta(\mathcal{I}^2 + \mathcal{J})$ and $+\alpha^2 \mathcal{I}^3(\mathcal{I}^2 + \mathcal{J}) + \mathcal{J}^3$
     with the opposite sign.
- **Lean counterexamples**: In [`EllipticSomos.lean`](Papers/arxiv_2307_05866/EllipticSomos.lean):
  - `Papers.arxiv_2307_05866.classicalSomosFour_subsequence_mul_sq_ne_zero` shows $W_1^2 t_0 t_4 = 2 \neq 0$ on
    `classicalSomosFour`, giving a counterexample to the trailing `= 0` on line 641.
  - `Papers.arxiv_2307_05866.not_isSomosFour_classicalSomosFour_subsequence_two_pos_sign` shows that the
    positive-sign parameter $\beta_2 = +W_6/W_2 = 29$ fails on `classicalSomosFour`
    ($59 \neq 291$).
  - `Papers.arxiv_2307_05866.not_isSomosFour_classicalSomosFour_subsequence_three_pos_sign` shows that
    $\beta_3 = +W_9/W_3 = 3689$ fails on `classicalSomosFour` ($83313 \neq 444835$).
- **Amended statements**: `Papers.arxiv_2307_05866.somosFour_subsequence_mul_sq` (division-free),
  `Papers.arxiv_2307_05866.somosFour_subsequence` ($\beta_d = -W_{3d}/W_d$ assuming $W_d \neq 0$),
  `Papers.arxiv_2307_05866.somosFour_subsequence_two` ($\beta_2 = -\beta(\mathcal{I}^2 + \mathcal{J})$), and
  `Papers.arxiv_2307_05866.somosFour_subsequence_three`
  ($\beta_3 = -(\alpha^2 \mathcal{I}^3(\mathcal{I}^2 + \mathcal{J}) + \mathcal{J}^3)$) in
  [`EllipticSomos.lean`](Papers/arxiv_2307_05866/EllipticSomos.lean).

---

### 6. Typographical index $k$ in the recurrence for $e_{n, j}$

- **Source location**: Section 8, unlabelled display for $e_{n, j}$
  (`main.tex`, line 891, `arXiv:2307.05866`).
- **Note**: Line 891 prints
  $$e_{n, j} = (j + 1) e_{n - 1, k} + (2n - 4j) e_{n - 1, j - 1},$$
  with an undefined index $k$ in place of $j$ in the first term $e_{n - 1, j}$.
- **Lean counterexample**: `Papers.arxiv_2307_05866.eulerianGammaCoeff_three_one_printed_ne` in
  [`MaclaurinEulerian.lean`](Papers/arxiv_2307_05866/MaclaurinEulerian.lean) evaluates the printed expression at
  $n = 3, j = 1, k = 0$, obtaining $4 \neq 2 = e_{3, 1}$ and showing that the resulting
  $\gamma$-polynomial $(1 + X)^2 + 4 X$ differs from the Eulerian polynomial $A_3(X)$.
- **Formalized statement**: `Papers.arxiv_2307_05866.eulerianGammaCoeff_succ_succ` and
  `Papers.arxiv_2307_05866.hirzebruchEulerianPoly_eq_sum_eulerianGammaCoeff` in
  [`MaclaurinEulerian.lean`](Papers/arxiv_2307_05866/MaclaurinEulerian.lean) establish the corrected recurrence
  $e_{n, j} = (j + 1) e_{n - 1, j} + (2n - 4j) e_{n - 1, j - 1}$ and the $\gamma$-expansion
  identity (line 904) over any commutative ring.

## Source & Attribution

- **Title**: *Somos-4 equation and related equations*
- **Author(s)**: Andrei K. Svinin
- **Copyright**: Copyright © 2023 Andrei K. Svinin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.05866 (`arXiv:2307.05866v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all formalizable definitions, lemmas, propositions, theorems,
corollaries, and the Section 9 conjecture across Sections 1–9 of `arXiv:2307.05866`, proved
in Lean 4 using only the standard axioms (`propext`, `Classical.choice`, `Quot.sound`), with no
unproven conjectures or additional axioms.

Highlights include:

1. **Somos-4 recurrence, first integral, companion elliptic sequence, and Ward's theorem**:
   translation invariance of the first integral $H$, explicit Weierstrass invariants $g_2, g_3$
   and auxiliary invariants $\mathcal{I}, \mathcal{J}$, the companion elliptic sequence $W_n$
   built on Mathlib's `normEDS` (`companionEDS`, closed forms $W_0,\dots,W_9$), Ward's
   integrality/divisibility theorem and its converse, and the Laurent property of the universal
   Somos-4 sequence over $\mathbb{Z}[\alpha, \beta, t_0^{\pm 1}, t_1^{\pm 1}, t_2^{\pm 1}, t_3^{\pm 1}]$.
2. **Weierstrass $\sigma$-function parametrization and Gale–Robinson theorem**:
   construction of the Weierstrass $\sigma$-function `PeriodPair.weierstrassSigma` in the
   reusable module [`PaperLib.Analysis.SpecialFunctions.WeierstrassSigma`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/WeierstrassSigma.lean),
   derivation of the analytic $\sigma$-solution for Somos-4 and $W_n$, transfer of Riemann's
   three-term addition formula to the general Gale–Robinson identity (Theorem 5.1)
   over $\mathbb{C}$ and arbitrary fields and integral domains via real-box polynomial vanishing,
   van der Poorten–Swart specializations, and arithmetic-progression subsequence closure
   ($d = 2, 3$ and general $d$).
3. **Second-order linear sequences and Vajda identities**:
   bi-infinite extensions of Lucas sequences $(D_n)$ and general second-order sequences $(T_n)$
   over commutative rings with invertible $Q$, Vajda's identities, cyclic $d$-term and
   four-linear identities, Lucas's identity, degenerate Somos-4 solutions, coincidence of
   $D_n / q^{n-1}$ with `companionEDS`, and degenerate elliptic-curve factorization.
4. **Somos-$N$, the Volterra lattice, and Riccati–Lucas solutions**:
   invariants $H_N, \beta_N, \mathcal{I}_N$, the 2-integral $\alpha_{N, n}$, correspondence
   between 2-periodic non-autonomous Somos-$N$ sequences and the Volterra-consistent discrete
   equation, the Hirota bilinear transformation for the Volterra lattice $Y_n' = Y_n(Y_{n+1} - Y_{n-1})$,
   Riccati–Lucas $\tau$-functions $\tau_n(x) = (T_n - T_{n-1} B(x)) e^{nx}$, and an explicit
   globally positive solution on $[0, \infty)$ at $(P, Q, t_0, t_1) = (3, 2, 3, 4)$.
5. **Eulerian $\gamma$-expansion, Riccati Maclaurin series, and Section 9 conjecture**:
   the triangle $e_{n, j}$ (OEIS A101280) and $\gamma$-expansion of Eulerian polynomials,
   formal and analytic Riccati Maclaurin series matching $B^{(k)}(0)$, and an unconditional
   ring-theoretic proof of Svinin's Section 9 conjecture that $(X^2 - P X + Q)^{r+1}$
   annihilates $(\tau_{n, r})_{n \in \mathbb{Z}}$.

## Section-to-Module Map

| Source section(s) | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 1 (recurrences, $H, g_2, g_3, W_n$, Ward's theorem) & Section 6 defs | [`Basic.lean`](Papers/arxiv_2307_05866/Basic.lean) | `Papers.arxiv_2307_05866.IsSomosFour`, `Papers.arxiv_2307_05866.somosFourInvariant`, `Papers.arxiv_2307_05866.companionEDS`, `Papers.arxiv_2307_05866.ward_eds_normEDS_int`, `Papers.arxiv_2307_05866.ward_eds_normEDS_dvd`, `Papers.arxiv_2307_05866.ward_eds_of_isEllipticSequence`, `Papers.arxiv_2307_05866.ward_eds_converse`, `Papers.arxiv_2307_05866.classicalSomosFour` |
| Section 1 (Laurent property) | [`SomosLaurent.lean`](Papers/arxiv_2307_05866/SomosLaurent.lean) | `Papers.arxiv_2307_05866.SomosFourLaurentRing`, `Papers.arxiv_2307_05866.somosFourUniversal_mem_laurent`, `Papers.arxiv_2307_05866.somosFourUniversal_eval_unit`, `Papers.arxiv_2307_05866.classicalSomosFour_mem_range_intCast`, `Papers.arxiv_2307_05866.mvPolynomial_eq_zero_of_eval_on_box` |
| Sections 2–4 (Lucas sequences, Vajda, four-linear, degenerate curves) | [`LucasVajda.lean`](Papers/arxiv_2307_05866/LucasVajda.lean) | `Papers.arxiv_2307_05866.lucasD`, `Papers.arxiv_2307_05866.linearSeqT`, `Papers.arxiv_2307_05866.lucasD_vajda`, `Papers.arxiv_2307_05866.linearSeqT_vajda`, `Papers.arxiv_2307_05866.lucasD_cyclic_sum`, `Papers.arxiv_2307_05866.lucasD_four_linear`, `Papers.arxiv_2307_05866.lucasD_lucas_identity`, `Papers.arxiv_2307_05866.linearSeqT_isSomosFour`, `Papers.arxiv_2307_05866.lucasW_eq_companionEDS`, `Papers.arxiv_2307_05866.somosFourCurve_factor_linearSeqT` |
| Section 1 ($\sigma$-solution) & Section 5 (Gale–Robinson, subsequences) | [`EllipticSomos.lean`](Papers/arxiv_2307_05866/EllipticSomos.lean) | `Papers.arxiv_2307_05866.companionEDS_eq_weierstrassSigma_div`, `Papers.arxiv_2307_05866.somosFour_sigma_solution`, `Papers.arxiv_2307_05866.galeRobinson_companionEDS_complex`, `Papers.arxiv_2307_05866.galeRobinson_companionEDS`, `Papers.arxiv_2307_05866.vanDerPoortenSwart_even`, `Papers.arxiv_2307_05866.vanDerPoortenSwart_odd`, `Papers.arxiv_2307_05866.somosFour_subsequence`, `Papers.arxiv_2307_05866.somosFour_subsequence_two`, `Papers.arxiv_2307_05866.somosFour_subsequence_three` |
| Section 6 (Somos-$N$ invariants, 2-integrals, Volterra correspondence) | [`SomosNSVolterra.lean`](Papers/arxiv_2307_05866/SomosNSVolterra.lean) | `Papers.arxiv_2307_05866.somosNInvariant`, `Papers.arxiv_2307_05866.nonAutonSomosNInvariant`, `Papers.arxiv_2307_05866.IsRelatedVolterra`, `Papers.arxiv_2307_05866.relatedVolterraBeta`, `Papers.arxiv_2307_05866.relatedVolterraCalI`, `Papers.arxiv_2307_05866.IsProdFactorEq`, `Papers.arxiv_2307_05866.somosNAlphaTwoIntegral`, `Papers.arxiv_2307_05866.isRelatedVolterra_of_isNonAutonSomosN` |
| Section 7 (Volterra lattice, Hirota bilinear form, Riccati–Lucas $\tau$) | [`VolterraRiccati.lean`](Papers/arxiv_2307_05866/VolterraRiccati.lean) | `Papers.arxiv_2307_05866.IsVolterraSolOn`, `Papers.arxiv_2307_05866.IsHirotaBilinearOn`, `Papers.arxiv_2307_05866.isVolterraSolOn_of_isHirotaBilinearOn`, `Papers.arxiv_2307_05866.volterraTau`, `Papers.arxiv_2307_05866.isHirotaBilinearOn_volterraTau`, `Papers.arxiv_2307_05866.volterraTauY_cauchy`, `Papers.arxiv_2307_05866.volterraWitness_physical_pos` |
| Sections 8–9 (Eulerian $\gamma$-triangle, Riccati Maclaurin, Conjecture) | [`MaclaurinEulerian.lean`](Papers/arxiv_2307_05866/MaclaurinEulerian.lean) | `Papers.arxiv_2307_05866.eulerianGammaCoeff`, `Papers.arxiv_2307_05866.hirzebruchEulerianPoly_eq_sum_eulerianGammaCoeff`, `Papers.arxiv_2307_05866.riccatiAPowerSeries`, `Papers.arxiv_2307_05866.riccatiBPowerSeries`, `Papers.arxiv_2307_05866.iteratedDeriv_riccati_eq_of_hasDerivAt`, `Papers.arxiv_2307_05866.tauMaclaurinCoeff`, `Papers.arxiv_2307_05866.tauMaclaurinCoeff_charPoly_pow_annihilates` |

## Companion Library Modules

* [`PaperLib.Analysis.SpecialFunctions.WeierstrassSigma`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/WeierstrassSigma.lean):
  unconditional complex Weierstrass $\sigma$-function $\sigma_L(z)$ for arbitrary period pairs,
  lattice zero locus, quasi-periodicity, Riemann three-term addition identity, and $\wp$
  difference formulas.
* [`PaperLib.Combinatorics.Derangements.EulerianSeries`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Derangements/EulerianSeries.lean):
  `Polynomial.hirzebruchEulerianPoly`, Worpitzky's identity, and the Hirzebruch differential
  recurrence.
