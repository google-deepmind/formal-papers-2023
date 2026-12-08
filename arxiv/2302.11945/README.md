# Infinite-Dimensional Representations of Cubic and Quintic Algebras and Special Functions (`arXiv:2302.11945v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of all compiled mathematical definitions, algebras, differential-operator realizations, special-function separation theorems, and infinite-dimensional representation recurrences in Ian Marquette, Junze Zhang, and Yao-Zhong Zhang, *Infinite-dimensional representations of cubic and quintic algebras and special functions* (`arXiv:2302.11945v2`).

## Source & Attribution

- **Title**: *Infinite dimensional representations of cubic and quintic algebras and special functions*
- **Author(s)**: Ian Marquette, Junze Zhang, Yao-Zhong Zhang
- **Copyright**: Copyright © 2023 Ian Marquette, Junze Zhang, Yao-Zhong Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.11945 (`arXiv:2302.11945v2`); DOI: https://doi.org/10.1140/epjp/s13360-023-04155-2; European Physical Journal Plus, 138 (6) 537 (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) section are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Axioms**: Every theorem and counterexample in `Papers.arxiv_2302_11945` is proved strictly **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero custom axioms, and zero megatheorems.
- **Compiled TeX Coverage**: Covers 100% of the compiled mathematical statements in `Infinite_dimensional_representations_of_cubic_and_quintic_algebras_and_special_functions.tex` (lines 1–886 up to `\end{document}`):
  - **Section 2**: associative binomial commutator identities, eigenspace preservation, polynomial derivation calculus, smooth 2D differential operator algebra `SmoothSection U`, and ODE derivative reduction $P_n, Q_n$.
  - **Sections 3.1–3.4**: the cubic symmetry algebras of 2D Darboux spaces $D_{\mathrm{I}}$, $D_{\mathrm{II}}$, $D_{\mathrm{III}}$, and $D_{\mathrm{IV}}$ — universal quotient algebras, central Casimirs, smooth PDE realizations, Airy / Bessel / Whittaker / Gauss hypergeometric separations, induced cyclic representations, and concrete `ℕ →₀ k` / `ℤ →₀ ℂ` / `(ℕ × ℕ) →₀ ℂ` non-vacuous representations.
  - **Section 4**: the quintic symmetry algebra $\mathfrak{Q}(5)$ — universal algebra, central Casimir, 2D PDE realization via $\mathfrak{sl}_2$ normal form, Whittaker separation, Proposition 4.1, Corollary 4.2 ($V_{m,n} = W$), and concrete `ℕ →₀ ℝ` infinite-dimensional representation `quinticRep`.
- **Errata and Repairs**: Where literal printed formulas in `arXiv:2302.11945v2` contain sign, index, scaling, or structural discrepancies (including Section 2 Lemma 2.1, Sections 3.1–3.4 PDE/ODE/representation identities, and Section 4 operators/Casimir/Proposition 4.1), this formalization proves explicit standard-Lean-axiom counterexamples to the literal printed expressions and establishes the sharp repaired statements and full downstream results. See [Formalization Notes](#formalization-notes) for the complete item-by-item log.
- **Non-theorem Prose & Uncompiled Draft Text**: Sections 1 (Introduction, lines 111–128), 5 (Conclusion, lines 865–876), and 6 (Acknowledgement, lines 877–879) are prose/acknowledgement sections with no formal theorem claims; draft text following `\end{document}` (lines 892–977) is uncompiled and outside scope.

## Canonical Upstream Carriers Reused

- **Special Functions**:
  - `Real.airyAi`, `Real.airyBi` (`PaperLib.Analysis.SpecialFunctions.Airy`)
  - `Real.besselJ` (`PaperLib.Analysis.SpecialFunctions.Bessel`)
  - `Real.besselY` (`PaperLib.Analysis.SpecialFunctions.BesselSecondKind`)
  - `Complex.kummerM` (`PaperLib.Analysis.SpecialFunctions.Hypergeometric.Kummer`)
  - `ordinaryHypergeometric` (`PaperLib.Analysis.SpecialFunctions.Hypergeometric.Gauss`)
- **Algebra, Lie Theory & Analysis (`Mathlib`, `TauCeti`)**: `FreeAlgebra`, `RingQuot`, `Module.End.eigenspace`, `Finsupp`, `ContDiffOn`, `Complex.slitPlane`, `Polynomial`, and `TauCeti.Algebra.Lie.AdjointAction.Basic`.

## Module Map

All declarations live strictly inside `namespace Papers.arxiv_2302_11945`.

| Module | Section | Summary of Contents |
| :--- | :--- | :--- |
| `Papers.arxiv_2302_11945` (`Papers/arxiv_2302_11945/`) | All | Root module re-exporting all 20 submodules |
| `Commutator` | Sec. 2 | Commutator/binomial expansions, eigenspace preservation, `polyDerive`, Lemma 2.1 counterexample |
| `DiffOps` | Sec. 2 | Smooth 2D differential operator algebra `SmoothSection U` and ODE derivative reduction `P_n, Q_n` |
| `Whittaker` | Secs. 3.3, 4 | Whittaker $M_{\kappa,\mu}, W_{\kappa,\mu}$ ODEs (`2 μ ∉ ℤ`), non-vanishing, exponential/affine radial reductions |
| `DarbouxOne` | Sec. 3.1 ($D_{\mathrm{I}}$) | Universal `DarbouxOneAlgebra`, central Casimir, Prop. 3.1, Cor. 3.2, Remark 3.3, `darbouxOneRep`, errata |
| `DarbouxOneAiry` | Sec. 3.1 ($D_{\mathrm{I}}$) | Airy PDE separation (eq. (8)), Laurenzi polynomials $P_n, Q_n$, $X^{(n)}$ expansion, errata |
| `DarbouxOnePDE` | Sec. 3.1 ($D_{\mathrm{I}}$) | Smooth 2D PDE realization on `darbouxOneDomain α β`, commutators, functional relation, errata |
| `DarbouxTwo` | Sec. 3.2 ($D_{\mathrm{II}}$) | Universal `DarbouxTwoAlgebra`, Casimir, tangent coefficients, Prop. 3.4, Remark 3.5, `darbouxTwoRep`, errata |
| `DarbouxTwoPDE` | Sec. 3.2 ($D_{\mathrm{II}}$) | Smooth 2D PDE realization, Casimir & eq. (11), Bessel separation (eq. (12)), errata |
| `DarbouxThree` | Sec. 3.3 ($D_{\mathrm{III}}$) | Universal `DarbouxThreeAlgebra`, Casimir, iterated commutators, Prop. 3.6, `darbouxThreeRep`, errata |
| `DarbouxThreePDE` | Sec. 3.3 ($D_{\mathrm{III}}$) | Smooth 2D PDE realization, Casimir identity, Whittaker separation & ODE solutions, errata |
| `DarbouxFour` | Sec. 3.4 ($D_{\mathrm{IV}}$) | Universal `DarbouxFourAlgebra`, central Casimir, complexified ladder operators `jPlus`/`jMinus` and `kVec` |
| `DarbouxFourHyperbolic` | Sec. 3.4 ($D_{\mathrm{IV}}$) | Hyperbolic companion algebra `DarbouxFourHyperbolicAlgebra`, Casimir, `(ℕ × ℕ) →₀ k` representation |
| `DarbouxFourRep` | Sec. 3.4 ($D_{\mathrm{IV}}$) | Concrete `ladderRep` on `(ℕ × ℕ) →₀ ℂ`, Jacobi obstruction & Casimir counterexamples |
| `DarbouxFourPDEAlgebra` | Sec. 3.4 ($D_{\mathrm{IV}}$) | Abstract associative-ring commutators, normal forms, and Casimir identity for $D_{\mathrm{IV}}$ PDE operators |
| `DarbouxFourPDE` | Sec. 3.4 ($D_{\mathrm{IV}}$) | Smooth 2D PDE realization, `pdeX₂Fix`/`pdeX₂Cosh`, third commutator, Casimir $K_4$, errata |
| `DarbouxFourGauss` | Sec. 3.4 ($D_{\mathrm{IV}}$) | Separation of the Schrödinger PDE (eq. (33)), line 696 parentheses erratum, and Gauss hypergeometric ${}_2F_1$ solution |
| `Quintic` | Sec. 4 ($\mathfrak{Q}(5)$) | Universal `QuinticAlgebra`, central Casimir, Prop. 4.1, Cor. 4.2 ($V_{m,n} = W$) |
| `QuinticPDEAlgebra` | Sec. 4 ($\mathfrak{Q}(5)$) | Abstract $\mathfrak{sl}_2$ normal-form reduction for quintic tuple relations and Casimir identity |
| `QuinticPDE` | Sec. 4 ($\mathfrak{Q}(5)$) | Smooth 2D PDE realization, `isQuinticTuple_pde`, `C_{(5)} = H_5^3`, Whittaker separation, errata |
| `QuinticRep` | Sec. 4 ($\mathfrak{Q}(5)$) | Concrete `quinticRep` on `ℕ →₀ ℝ`, triangularity & independence, non-vacuity, Sec. 4 errata |

## Formalization Notes

This section records the statement and typographical discrepancies identified during the Lean 4 formalization of:

> Ian Marquette, Junze Zhang, Yao-Zhong Zhang, *Infinite-dimensional representations of cubic and quintic algebras and special functions*, `arXiv:2302.11945v2` (European Physical Journal Plus 138(6) 537 (2023), DOI `10.1140/epjp/s13360-023-04155-2`).

All line citations below refer to the compiled LaTeX source `Infinite_dimensional_representations_of_cubic_and_quintic_algebras_and_special_functions.tex` (lines 1–886 up to `\end{document}`). Every discrepancy below is witnessed by a compiling, `0-sorry` counterexample theorem strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) alongside the sharp repaired mathematical result inside `namespace Papers.arxiv_2302_11945`.

Note on compiled LaTeX numbering: the source preamble shares a single per-section counter across theorems, lemmas, propositions, corollaries, and remarks. Below we cite each compiled item by its rendered theorem/equation number and source line number.

---

### Section 2: Binomial Power-Commutator Identity

1. **Lemma 2.1 (eq. (5), line 210) — double-sum commutator formula**
   - **Printed statement**:
     $$[A^n, B] = \sum_{\ell=0}^{n-1} \sum_{j=0}^{n-\ell} (-1)^j \binom{n}{j}\binom{j}{\ell} A^\ell \mathrm{ad}_A^{n-j}(B).$$
   - **Discrepancy**: The inner sum misses an overall sign/truncation and includes the $j = n$ ($\ell = 0$) term containing $\mathrm{ad}_A^0(B) = B$. Already at $n = 1$ the formula evaluates to $[A, B] - B$ rather than $[A, B]$, and at $n = 2$ it evaluates to $[A, [A, B]] - 2 A [A, B] - 2 [A, B] + B$.
   - **Counterexample**: `Papers.arxiv_2302_11945.erratum_lemma23_counterexample` (`Commutator.lean`) exhibits explicit $2 \times 2$ integer matrices disagreeing at $n = 1$ and $n = 2$.
   - **Repaired identities**: `comm_pow_left_eq_sum_adIter_left` and `comm_pow_left_eq_sum_range_left` (`Commutator.lean`) prove the exact alternating expansions $[A^n, B] = \sum_{k=1}^{n} (-1)^{k-1}\binom{n}{k} A^{n-k} \mathrm{ad}_A^k(B) = \sum_{\ell=0}^{n-1} (-1)^{n-\ell-1}\binom{n}{\ell} A^\ell \mathrm{ad}_A^{n-\ell}(B)$.

---

### Section 3.1: 2D Darboux Space $D_{\mathrm{I}}$

2. **Commutation relations eq. (6) (line 254) — signs on $[X_1, F]$ and $[X_2, F]$**
   - **Printed statement**: $[\hat{X}_1, \hat{F}] = +\frac{\alpha}{2} \hat{\mathcal{H}}_1$ and $[\hat{X}_2, \hat{F}] = -2 \hat{X}_1^3 + \beta \hat{\mathcal{H}}_1 \hat{X}_1 - c_1 \hat{X}_1$.
   - **Discrepancy**: Evaluating $\hat{X}_1 = \partial_y$ and $\hat{X}_2$ from lines 248–249 yields $[\hat{X}_1, \hat{F}] = -\frac{\alpha}{2} \hat{\mathcal{H}}_1$ and $[\hat{X}_2, \hat{F}] = +2 \hat{X}_1^3 + (c_1 - \beta \hat{\mathcal{H}}_1) \hat{X}_1$ (both right-hand sides carry the opposite overall sign from the printed eq. (6), which in `DarbouxOneAlgebra` corresponds to `[x₁, f] = A` and `[x₂, f] = -2 x₁³ - d x₁` with $A = \frac{\alpha}{2} E$ and $d = c_1 - \beta E$).
   - **Counterexamples**: `DarbouxOne.erratum_eqa_X₁_F` and `DarbouxOne.erratum_eqa_X₂_F` (`DarbouxOnePDE.lean`) disprove the literal signs in `Module.End ℝ (SmoothSection (darbouxOneDomain 1 0))`.
   - **Repaired identities**: `DarbouxOne.comm_pdeX₁_pdeF` and `DarbouxOne.comm_pdeX₂_pdeF` (`DarbouxOnePDE.lean`).

3. **Functional relation eq. (7) (line 258) and Casimir $K_1$ (line 260) — sign on $\alpha \hat{\mathcal{H}}_1 \hat{X}_2$ and $\hat{X}_1^4, d\hat{X}_1^2$**
   - **Printed statement**: $\hat{F}^2 + \hat{X}_1^4 + d \hat{X}_1^2 - \alpha \hat{\mathcal{H}}_1 \hat{X}_2 = 0$ (line 258), whereas line 260 defines the Casimir $K_1 = \hat{F}^2 - \alpha \hat{\mathcal{H}}_1 \hat{X}_2 - d \hat{X}_1^2 - \hat{X}_1^4$.
   - **Discrepancy**: In the PDE realization (`DarbouxOnePDE.lean`), $\hat{F}^2 + \hat{X}_1^4 + d \hat{X}_1^2 + \alpha \hat{\mathcal{H}}_1 \hat{X}_2 = 0$ holds (the sign before $\alpha \hat{\mathcal{H}}_1 \hat{X}_2$ in eq. (7) is $+$, while both `paperEqC1PDE` and line 260's `paperK₁` fail in the PDE realization). In the abstract algebra `DarbouxOneAlgebra` with `[x₁, f] = A` and `[x₂, f] = -2 x₁³ - d x₁`, the central Casimir is `casimir = F² - 2 A X₂ - d X₁² - X₁⁴` (matching line 260), whereas line 258's `paperEqC1LHS = F² - 2 A X₂ + d X₁² + X₁⁴` fails to be central.
   - **Counterexamples**: `DarbouxOne.erratum_eqC1_not_central` (`DarbouxOne.lean`), `DarbouxOne.erratum_eqc1_PDE` (`DarbouxOnePDE.lean`), and `DarbouxOne.erratum_paperK₁_not_commute` (`DarbouxOnePDE.lean`).
   - **Repaired identities**: `DarbouxOne.pde_functional_relation` (`DarbouxOnePDE.lean`) and `DarbouxOne.DarbouxOneAlgebra.casimir_mem_center` (`DarbouxOne.lean`).

4. **Airy separated solution eq. (8) (lines 264–265) and operator actions (lines 271–272)**
   - **Printed statements**:
     - Line 264–265 prints scaling $E^{-2/3} z(x)$ with $z(x) = \alpha x + \beta - r^2/E$.
     - Line 271 prints $\hat{F}\Psi_r = -\sqrt{r} \alpha \sqrt{E} X' Y - \frac{\alpha E y}{2} X Y$.
     - Line 272 prints $\hat{X}_2 \Psi_r = \alpha \sqrt{E}(\sqrt{r} y + \frac{1}{2}) X' Y + (x r^2 - \frac{\alpha y^2 E}{2}) X Y$.
   - **Discrepancies**:
     - The Airy ODE $\partial_x^2 X + (\alpha E x + \beta E - r - c_1) X = 0$ requires argument $u(x) = \kappa (\alpha x + \beta - (r + c_1)/E)$ with $\kappa^3 = -E / \alpha^2$ (missing $\alpha^{-2/3}$, wrong power sign on $E$, $r^2$ in place of $r$, and omitted $c_1$).
     - In line 271, $\hat{F} \Psi_r = +\sqrt{r} X' Y - \frac{\alpha E y}{2} X Y$.
     - In line 272, $\hat{X}_2 \Psi_r = (\sqrt{r} y + \frac{1}{2}) X' Y + (-x r - \frac{\alpha y^2 E}{4}) X Y$ (where $-\frac{\alpha y^2 E}{4} - x r$ differs from $+x r^2 - \frac{\alpha y^2 E}{2}$, and there is no $\alpha \sqrt{E}$ factor on the $X' Y$ term).
   - **Counterexamples**: `DarbouxOne.erratum_eq30_scaling`, `DarbouxOne.erratum_eq30_alpha_scaling`, `DarbouxOne.erratum_eq30_shift`, `DarbouxOne.erratum_line271_F_sign`, and `DarbouxOne.erratum_line272_X₂_coeffs` (`DarbouxOneAiry.lean`).
   - **Repaired theorems**: `DarbouxOne.darbouxOne_airy_ode`, `DarbouxOne.darbouxOne_airy_separation_pde`, `DarbouxOne.darbouxOne_airy_F_apply`, and `DarbouxOne.darbouxOne_airy_X₂_apply` (`DarbouxOneAiry.lean`).

5. **Laurenzi polynomials $P_n, Q_n$ and $X^{(n)}$ expansion (lines 276–291)**
   - **Printed statements**: $X^{(n)} Y = P_n(z(x)) X Y + \alpha \sqrt{E} Q_n(z(x)) X' Y$ (line 276), and $Q_n(x)$ displays exponent $x^{3m-n}$ (line 291).
   - **Discrepancies**: The exponent in $Q_n(x)$ is $x^{3m + 1 - n}$ (for $n=3, x=2$, line 291 gives $1$ instead of $2$), and the iterated-derivative formula requires evaluation at the Airy variable $u(x) = \kappa (\alpha x + \beta - (r+c_1)/E)$ with $\kappa^3 = -E/\alpha^2$ and $(\alpha \kappa)^{-1}$ scaling on $Q_n$ rather than $\alpha \sqrt{E}$ at $z(x)$.
   - **Counterexamples**: `DarbouxOne.erratum_laurenziQ_exponent` and `DarbouxOne.erratum_line276_laurenzi` (`DarbouxOneAiry.lean`).
   - **Repaired theorems**: `DarbouxOne.laurenziQ_eq_sum` and `DarbouxOne.darbouxOne_airy_iteratedDeriv` (`DarbouxOneAiry.lean`).

6. **Proof of Proposition 3.1 (line 326) — power-commutator sign**
   - **Printed statement**: Line 326 prints $[\hat{X}_1^n, \hat{X}_2] = -\frac{\alpha}{2} \binom{n}{n-2} \hat{\mathcal{H}}_1 \hat{X}_1^{n-2} + n \hat{F} \hat{X}_1^{n-1}$ (in the PDE sign convention).
   - **Discrepancy**: In the abstract convention $[x_1, x_2] = f, [x_1, f] = A$, $[x_1^n, x_2] = n f x_1^{n-1} + \binom{n}{2} A x_1^{n-2}$ (plus sign $+\binom{n}{2} A x_1^{n-2}$ when $x_1^{n-1}$ stands to the right of $f$, whereas $n x_1^{n-1} f - \binom{n}{2} A x_1^{n-2}$ has the minus sign when $x_1^{n-1}$ stands to the left of $f$).
   - **Counterexample**: `DarbouxOne.erratum_line326_comm_X₁_pow_X₂` (`DarbouxOne.lean`).
   - **Repaired theorem**: `DarbouxOne.comm_X₁_pow_X₂` (`DarbouxOne.lean`).

7. **Corollary 3.2 (lines 378–383) — generator and Casimir actions**
   - **Printed statements**: Corollary 3.2 prints $\hat{F} \psi_{m+1} = E \psi_{m+2}$ (line 378), $\hat{X}_1 \psi_{m+1} = (m - 1) \frac{\alpha E}{2} \psi_m + \sqrt{r} \psi_{m+1}$ (line 379), and $K_1 \psi_{m+1} = -2(r^2 + d r) \psi_{m+1}$ (line 382).
   - **Discrepancies**: In the abstract convention $[x_1, x_2] = f, [x_1, f] = A$:
     - $\hat{F} \psi_{m+1} = \psi_{m+2}$ (no factor $E$).
     - $\hat{X}_1 \psi_{m+1} = m A \psi_m + \sqrt{r} \psi_{m+1}$ ($m$, not $m - 1$).
     - Because $K_1$ is central, $K_1 \psi_{m+1} = k_1 \psi_{m+1}$ where $k_1$ is the Casimir eigenvalue on $\Psi_r$ (in `darbouxOneRep`, `K₁` acts by the arbitrary parameter $k_1$; for $k_1 = 0$ — matching the vanishing functional relation in the PDE realization — `erratum_cor36_K₁_val` witnesses $0 \neq -2(r^2 + dr)$).
   - **Counterexamples**: `DarbouxOne.erratum_cor36_F_factor`, `DarbouxOne.erratum_cor36_X₁_shift`, and `DarbouxOne.erratum_cor36_K₁_val` (`DarbouxOne.lean`).
   - **Repaired theorems**: `DarbouxOne.psiSeq_F`, `DarbouxOne.psiSeq_X₁`, and `DarbouxOne.darbouxOneRep_casimir` (`DarbouxOne.lean`).

---

### Section 3.2: 2D Darboux Space $D_{\mathrm{II}}$

8. **Linear integral $\hat{X}_1$ (line 409)**
   - **Printed statement**: $\hat{X}_1 = \partial_x$, while $\varphi_2(x) = \frac{x^2}{a_2 - a_1 x^2}$.
   - **Discrepancy**: $\partial_x$ fails to commute with $\hat{\mathcal{H}}_2$; the symmetry integral is $\hat{X}_1 = \partial_y$.
   - **Counterexample**: `DarbouxTwo.erratum_pdeX₁Paper_not_commute` (`DarbouxTwoPDE.lean`).
   - **Repaired theorem**: `DarbouxTwo.ham2_comm_pdeX₁Fix` (`DarbouxTwoPDE.lean`).

9. **Separated $X$-ODE and Bessel solution eq. (12) (lines 425–428)**
   - **Printed statements**:
     - Line 425: $X^{(2)} - \left(\frac{E}{x^2} - (t + a_1 E - c_2)\right) X = 0$.
     - Line 427: Bessel argument $\sqrt{t} x$.
     - Line 428: order $\mu = \frac{1}{2} \sqrt{1 - 4 c_2 + 4 E a_2}$.
   - **Discrepancies**: Separating $\frac{x^2}{a_2 - a_1 x^2}(\partial_x^2 + \partial_y^2 + c_2)\Psi = E\Psi$ with $Y'' - t Y = 0$ gives $X'' + (t + a_1 E + c_2 - \frac{a_2 E}{x^2}) X = 0$: line 425 omits $a_2$ in the centrifugal term and mis-signs $c_2$; line 427 omits $a_1 E + c_2$ under $\sqrt{t + a_1 E + c_2}$; and line 428 adds a stray $-4 c_2$ to the true order $\mu = \frac{1}{2} \sqrt{1 + 4 a_2 E}$.
   - **Counterexamples**: `DarbouxTwo.erratum_bessel_ode_line425`, `DarbouxTwo.erratum_bessel_ode_line425_missing_a2`, `DarbouxTwo.erratum_bessel_arg_line427`, and `DarbouxTwo.erratum_bessel_order_line428` (`DarbouxTwoPDE.lean`).
   - **Repaired theorems**: `DarbouxTwo.darbouxTwo_bessel_ode` and `DarbouxTwo.darbouxTwo_bessel_separation_pde` (`DarbouxTwoPDE.lean`).

10. **Proposition 3.4 (eqs. (13)–(14), lines 444–461) and tangent-coefficient proof (lines 474–509)**
    - **Printed statements**:
      - Line 447: $\hat{X}_1 \psi_{m+1} = t \psi_{m+1} - \sum_{\ell=0}^{m-1} \Xi_\ell \psi_{\ell+1}$.
      - Line 452: $a = -2(a_2 \hat{\mathcal{H}}_2 + c_2)$.
      - Lines 455 & 508: $a^{(k)}(p+1) = 2k(2k-1) a^{(k-1)}(p) + 2(2k+1)^2 a^{(k)}(p) + (2k+3) a^{(k+1)}(p)$, with $a^{(0)}(p+1) = 2^{2p+1}$ / $2^{2p}$.
      - Lines 475, 478: leading monomial in $\mathrm{ad}_F^{2p}(X_1)$ written as $X_1^{2p}$.
    - **Discrepancies**:
      - Line 447 writes eigenvalue $t$ instead of $\sqrt{t}$ (failing already at $m = 0, 1$).
      - Line 452 prints $a_2$ in place of $a_1$ ($a = -2(a_1 E + c_2)$).
      - Lines 455/508 omit the factor $(2k + 2)$ on the last term $(2k + 2)(2k + 3) a^{(k+1)}(p)$, and $a^{(0)}(p)$ obeys the tangent-number recurrence $(2, 16, 272, \dots)$, not $2^{2p}$.
      - Line 475/478 misprints the leading power as $X_1^{2p}$ instead of $X_1^{2p+1}$.
    - **Counterexamples**: `DarbouxTwo.erratum_darbouxTwo_a_param`, `DarbouxTwo.erratum_darbouxTwo_a0_formula`, `DarbouxTwo.erratum_darbouxTwo_rec_missing_factor`, `DarbouxTwo.erratum_darbouxTwo_leading_deg`, and `DarbouxTwo.erratum_darbouxTwo_prop33_sqrt_t` (`DarbouxTwo.lean`).
    - **Repaired theorems**: `DarbouxTwo.tanCoeffA`, `DarbouxTwo.tanCoeffB`, `DarbouxTwo.adIter_f_even_of_triple`, `DarbouxTwo.prop33_X₁`, `DarbouxTwo.prop33_X₂_recurrence`, `DarbouxTwo.submodule_monomials_eq_cyclic`, `DarbouxTwo.darbouxTwoEigRep_casimir`, and `DarbouxTwo.darbouxTwoEigRep_nonvacuity` (`DarbouxTwo.lean`).

---

### Section 3.3: 2D Darboux Space $D_{\mathrm{III}}$

11. **Hamiltonian $\hat{\mathcal{H}}_3$ (line 584) and Casimir constant (line 592)**
    - **Printed statements**: Line 584 prints $+ c_3 \cos(u) \varphi_3(u)$ in $\hat{\mathcal{H}}_3$; line 592 prints $K_3 - \alpha^2 \hat{\mathcal{H}}_3^2 + (\frac{\beta}{4} - c_3 \alpha)\hat{\mathcal{H}}_3 - \frac{c_3^2}{16} = 0$.
    - **Discrepancies**: The potential is $+\frac{c_3}{\beta e^v - 2\alpha}$ (the printed $u$-dependent potential fails $[\hat{\mathcal{H}}_3, \hat{X}_1] = 0$), and the constant term in line 592 is $-\frac{c_3^2}{4}$ rather than $-\frac{c_3^2}{16}$.
    - **Counterexamples**: `DarbouxThree.erratum_paperHam3_not_commute_X₁`, `DarbouxThree.erratum_line592_pde_casimir_const` (`DarbouxThreePDE.lean`), and `DarbouxThree.erratum_line592_casimir_const` (`DarbouxThree.lean`).
    - **Repaired theorems**: `DarbouxThree.ham3_comm_pdeX₁`, `DarbouxThree.pde_casimir_eq` (`DarbouxThreePDE.lean`), and `DarbouxThree.casimirParamVal` (`DarbouxThree.lean`).

12. **Separated Schrödinger PDE and Whittaker parameters (lines 597–602)**
    - **Printed statements**: Line 597 prints $\beta \exp(-v) - 2\alpha$ in the denominator; line 599 drops signs/factors in the separated ODEs; lines 601–602 print Whittaker index $2\alpha / (\pm \sqrt{\beta E})$ and argument $z(u) = 4 \sqrt{-\beta E} \exp(v)$.
    - **Discrepancies**: The true denominator is $\beta \exp(v) - 2\alpha$, the separated ODEs are $U'' + \kappa^2 U = 0$ and $V'' + (c_3 e^v - \kappa^2 - E(\beta e^{2v} - 2\alpha e^v)) V = 0$ (matching line 597's corrected PDE), and the Whittaker solution uses $z(v) = 2 \sqrt{\beta E} \exp(v)$ and first index $\kappa_W = (2\alpha E + c_3) / (2\sqrt{\beta E})$.
    - **Counterexamples**: `DarbouxThree.erratum_line597_pde_and_line599_ode` and `DarbouxThree.erratum_line601_whittaker_arg` (`DarbouxThreePDE.lean`).
    - **Repaired theorems**: `DarbouxThree.darbouxThree_separation_pde`, `DarbouxThree.darbouxThree_whittaker_ode`, `DarbouxThree.darbouxThree_whittaker_pde_solution` (`DarbouxThreePDE.lean`).

13. **Proposition 3.6 (lines 609–641) and iterated commutators eqs. (29)–(31) (lines 653–664)**
    - **Printed statements**: Line 612 writes $\hat{F} h_{n+1,m+1} = \kappa E h_{n+1,m+2}$; line 639 writes $K_3 h_{n+1,m+1} = [\frac{c_3^2}{16} - (c_3 \alpha - \frac{\beta}{4})] h_{n+1,m+1}$; lines 619–624 and 633–638 invert commutator signs for $\hat{X}_1 h_{n+1,m+1}$ and $\hat{X}_2 h_{n+1,m+1}$; lines 653–664 mis-index parity and signs in $\mathrm{ad}_{X_2}^{j+1}(X_1)$, $\mathrm{ad}_F^{j+1}(X_1)$, and $\mathrm{ad}_F^{j+1}(X_2)$.
    - **Discrepancies**: $\hat{F} h_{n+1,m+1} = h_{n+1,m+2}$; $K_3 = \alpha^2 E^2 + (c_3 \alpha - \beta/4) E + c_3^2 / 4$; the commutator formulas obey $[A, B^n]$-repaired signs and alternating $(\beta \hat{\mathcal{H}}_3)^p$ parities.
    - **Counterexamples**: `DarbouxThree.erratum_prop35_F_factor`, `DarbouxThree.erratum_prop35_K3_val`, `DarbouxThree.erratum_ad_X₂_X₁`, `DarbouxThree.erratum_ad_F_X₁`, `DarbouxThree.erratum_ad_F_X₂`, `DarbouxThree.erratum_prop35_X₁_formula`, and `DarbouxThree.erratum_prop35_X₂_formula` (`DarbouxThree.lean`).
    - **Repaired theorems**: `DarbouxThree.hVec_F`, `DarbouxThree.hVec_X₁`, `DarbouxThree.hVec_X₂`, `DarbouxThree.hVec_casimir`, `DarbouxThree.submodule_hVec_invariant`, and `DarbouxThree.adIter_*` (`DarbouxThree.lean`).

---

### Section 3.4: 2D Darboux Space $D_{\mathrm{IV}}$

14. **Potential sign in $\hat{X}_2$ (line 683), commutators eq. (32) (line 687), operator identity (line 689), and Casimir $K_4$ (line 691)**
    - **Printed statements**:
      - Line 683: $\hat{X}_2 = X_2 + \frac{4 c_4 e^{-v}}{\beta - 2\alpha \cos u}$.
      - Line 687 (eq. (32)): $[\hat{X}_1, \hat{F}] = -\hat{X}_2$ and $[\hat{X}_2, \hat{F}] = 4\hat{X}_1^3 - 2\beta \hat{\mathcal{H}}_4 \hat{X}_1 + (\frac{1}{2} - 2\alpha c_4)\hat{X}_1$.
      - Line 689: $-\frac{1}{2}\{\hat{X}_2, \hat{F}\} + \hat{\mathcal{H}}_4^2 + \beta \hat{\mathcal{H}}_4 \hat{X}_1^2 + \hat{X}_1^4 + \beta \hat{\mathcal{H}}_4 + (5 + 4 c_4)\hat{X}_1^2 + 4 c_4 = 0$.
      - Line 691: $K_4 = -\frac{1}{2}\{\hat{X}_2, \hat{F}\} + \beta \hat{\mathcal{H}}_4 \hat{X}_1^2 + \hat{X}_1^4 + (5 + 4 c_4) \hat{X}_1^2$.
    - **Discrepancies**:
      - The potential term in $\hat{X}_2$ that commutes with $\hat{\mathcal{H}}_4$ is $-\frac{\alpha c_4 e^{-v}}{\beta - 2\alpha \cos u}$ (not $+4 c_4 \dots$).
      - In the differential-operator realization on $e^{-v}$, $[\partial_v, \hat{X}_2^{\mathrm{fix}}] = -\hat{X}_2^{\mathrm{fix}}$ and $[\hat{X}_2^{\mathrm{fix}}, [\hat{X}_1, \hat{X}_2^{\mathrm{fix}}]] = 0$; passing to the $\cosh$-type operator gives $[\partial_v, \hat{F}^{\cosh}] = +\hat{X}_2^{\cosh}$ and $[\hat{X}_2^{+}, -\hat{X}_2^{\mathrm{fix}}] = 4\hat{X}_1^3 - 2\beta \hat{\mathcal{H}}_4 \hat{X}_1 + (\frac{1}{2} + 2 c_4)\hat{X}_1$ (linear coefficient $\frac{1}{2} + 2 c_4$, not $\frac{1}{2} - 2\alpha c_4$).
      - Line 689 fails on `SmoothSection (darbouxFourDomain 0 1)`; the exact PDE identity is $\frac{1}{2}\{\hat{X}_2^+, -\hat{X}_2^{\mathrm{fix}}\} + \hat{X}_1^4 + (\frac{5}{4} + c_4)\hat{X}_1^2 - \beta \hat{\mathcal{H}}_4 \hat{X}_1^2 + \alpha^2 \hat{\mathcal{H}}_4^2 - \frac{\beta}{4}\hat{\mathcal{H}}_4 + \frac{c_4}{4} = 0$ (equivalently $-\frac{1}{4}((\hat{X}_2^{\cosh})^2 - (\hat{F}^{\cosh})^2) + \dots = 0$).
      - Line 691's $K_4$ fails to commute with $\hat{X}_1$ and $\hat{X}_2$ in both `DarbouxFourAlgebra` and `SmoothSection (darbouxFourDomain 0 1)`; the true central Casimir is $X_2^2 + F^2 + 2 X_1^4 + (q - 2) X_1^2$ (and `pdeCasimir = -α² H₄² + (β/4) H₄ - c₄/4` on `SmoothSection`).
    - **Counterexamples**: `DarbouxFour.erratum_pdeX₂Paper_not_commute`, `DarbouxFour.erratum_eq44_PDE`, `DarbouxFour.erratum_line689_operator_identity_PDE`, `DarbouxFour.erratum_line691_casimir_PDE` (`DarbouxFourPDE.lean`), `DarbouxFour.erratum_darbouxFour_paperCasimir_not_central`, and `DarbouxFour.erratum_darbouxFour_paperCasimir_not_mem_center` (`DarbouxFourRep.lean`).
    - **Repaired theorems**: `DarbouxFour.ham4_comm_pdeX₂Fix`, `DarbouxFour.comm_pdeX₁_pdeFCosh`, `DarbouxFour.comm_pdeX₂Plus_neg_pdeX₂Fix`, `DarbouxFour.comm_pdeX₂Cosh_pdeFCosh`, `DarbouxFour.pde_operator_identity`, `DarbouxFour.pde_cosh_operator_identity`, `DarbouxFour.pdeCasimir_eq`, `DarbouxFour.pdeCasimir_comm_generators` (`DarbouxFourPDE.lean`), and `DarbouxFour.DarbouxFourAlgebra.casimir_mem_center` (`DarbouxFour.lean`).

15. **Separated $U$-ODE parentheses (line 696)**
    - **Printed statement**: $\sin^2 u\, U'' - [(E(\beta - 2\alpha)\cos u - c_4) - s \sin^2 u] U = 0$.
    - **Discrepancy**: Misplaced parentheses around $\beta - 2\alpha$: the coefficient from eq. (33) is $E(\beta - 2\alpha \cos u) - c_4$.
    - **Counterexample**: `DarbouxFour.erratum_darbouxFour_separated_ode_parens` (`DarbouxFourGauss.lean`).
    - **Repaired theorems**: `DarbouxFour.darbouxFour_separation_ode` and `DarbouxFour.darbouxFour_hypergeometric_ode_solution` (`DarbouxFourGauss.lean`).

16. **Proposition 3.7 (line 713) — $X_1$-eigenvalue hypothesis on $X_2^n F^m \Psi_s$**
    - **Printed statement**: Sets $k_{n+1, m+1} = \hat{X}_2^n \hat{F}^m \Psi_s$ and claims $\hat{X}_1 k_{n+1,m+1} = (\sqrt{s} - (n+m)) k_{n+1,m+1}$.
    - **Discrepancy**: Under the defining commutator relations `[X₁, X₂] = F`, `[X₁, F] = -X₂`, $\hat{X}_2$ and $\hat{F}$ do not map $X_1$-eigenvectors to $X_1$-eigenvectors; moreover, simultaneously imposing the hyperbolic eigenvalue relations $[x_1, x_2] = -x_2$ and $[x_1, f] = -f$ with $[x_2, f] = 4 x_1^3 + q x_1$ forces $4 x_1^3 + q x_1 = 0$ by the Jacobi identity. Diagonalizing $\mathrm{ad}_{X_1}$ over $\mathbb{C}$ via $J_\pm = X_2 \pm i F$ yields `[X₁, J_+] = -i J_+` and `[X₁, J_-] = +i J_-`, giving exact ladder eigenvectors $k_{n,m} = J_+^n J_-^m \Psi_s$ with eigenvalues $s + i(m - n)$ (while the real hyperbolic companion algebra yields real eigenvalues $s - n + m$).
    - **Counterexamples**: `DarbouxFour.erratum_darbouxFour_not_eigenvector`, `DarbouxFour.erratum_darbouxFour_X₂_not_eigenvector`, and `DarbouxFour.erratum_darbouxFour_paper_hypotheses_inconsistent` (`DarbouxFourRep.lean`).
    - **Repaired theorems**: `DarbouxFour.kVec_jPlus`, `DarbouxFour.kVec_X₁`, `DarbouxFour.kVec_jMinus`, `DarbouxFour.kVec_X₂`, `DarbouxFour.kVec_F` (`DarbouxFour.lean`), `DarbouxFour.ladderRep` (`DarbouxFourRep.lean`), and `DarbouxFour.hyperbolicRep` (`DarbouxFourHyperbolic.lean`).

---

### Section 4: Quintic Algebra $\mathfrak{Q}(5)$

17. **Differential operators $\hat{Y}_2, \hat{K}$ (lines 745–746)**
    - **Printed statements**: Line 745 labels the lower-order operator $\hat{Y}_2$ and line 746 labels the $L_6/L_3$ operator $\hat{K}$ while printing $\{\hat{Y}_1, y \hat{\mathcal{H}}_5\}$ (using $y$ instead of $y^2$).
    - **Discrepancy**: Line 746's literal $\hat{K}$ fails to commute with $\hat{\mathcal{H}}_5$ because of $y$ instead of $y^2$; furthermore, lines 745 and 746 swap the roles of $\hat{Y}_2$ and $\hat{K}$ relative to $[\hat{Y}_1, \hat{Y}_2] = \hat{K}$ (`isQuinticTuple_pde`).
    - **Counterexamples**: `Quintic.erratum_line746_not_commute_ham5` and `Quintic.erratum_line745_746_swap` (`QuinticPDE.lean`).
    - **Repaired definitions and theorems**: `Quintic.pdeY₂Fix`, `Quintic.pdeKFix`, and `Quintic.isQuinticTuple_pde` (`QuinticPDE.lean`).

18. **Commutator relation (line 756) and functional relation (line 804)**
    - **Printed statements**: Line 756 prints `- d₂ H₅ Y₁⁵ - c₀ H₅ Y₂ - (3/2) c₁ {Y₁², Y₂} - d₁ H₅ Y₁ + (3/2) c₀ c₁ H₅ Y₁ + (7/2) c₁² Y₁³`; line 804 prints `H₅ - c₂² Y₁⁶ + d₁ H₅² Y₁² + (d₂/2) H₅ Y₁⁴ - 3 c₀ c₁ H₅ Y₁² - 4 c₁² Y₁⁴`.
    - **Discrepancies**: In the PDE realization (`isQuinticTuple_pde`, `pdeAlgebraHom_casimir_eq`), with $r_5 = 3 c_2^2$, $d_1 = (c_0^3 c_2^2 - 2 c_1^3)/(c_0 c_1^2)$, and $d_2 = 2(2 c_0^3 c_2^2 - c_1^3)/(c_0^2 c_1)$, the exact commutator and functional identities are:
      - $[\hat{Y}_2, \hat{K}] = r_5 \hat{Y}_1^5 - c_0 \hat{\mathcal{H}}_5 \hat{Y}_2 - \frac{3}{2} c_1 \{\hat{Y}_1^2, \hat{Y}_2\} + d_1 \hat{\mathcal{H}}_5^2 \hat{Y}_1 + d_2 \hat{\mathcal{H}}_5 \hat{Y}_1^3 + \frac{3}{2} c_0 c_1 \hat{\mathcal{H}}_5 \hat{Y}_1 + \frac{7}{2} c_1^2 \hat{Y}_1^3$.
      - $\hat{K}^2 - c_0 \hat{\mathcal{H}}_5 \{\hat{Y}_1, \hat{Y}_2\} - c_1 \{\hat{Y}_1^3, \hat{Y}_2\} = \hat{\mathcal{H}}_5^3 - \frac{r_5}{3} \hat{Y}_1^6 - d_1 \hat{\mathcal{H}}_5^2 \hat{Y}_1^2 - \frac{d_2}{2} \hat{\mathcal{H}}_5 \hat{Y}_1^4 - 3 c_0 c_1 \hat{\mathcal{H}}_5 \hat{Y}_1^2 - 4 c_1^2 \hat{Y}_1^4$ (matching $C_{(5)} = \hat{\mathcal{H}}_5^3$).
    - **Counterexamples**: `Quintic.erratum_line756_comm_Y₂_K` and `Quintic.erratum_line804_eq55` (`QuinticPDE.lean`).
    - **Repaired theorems**: `Quintic.isQuinticTuple_pde` and `Quintic.pdeAlgebraHom_casimir_eq` (`QuinticPDE.lean`).

19. **Casimir operator $C_{(5)}$ (lines 760–763)**
    - **Printed statement**: $C_{(5)} = \hat{K}^2 - c_1\{\hat{Y}_1^3, \hat{Y}_2\} - c_0 \hat{\mathcal{H}}_5\{\hat{Y}_1, \hat{Y}_2\} + c_2^2 \hat{Y}_1^6 + \frac{1}{2}(\frac{7}{2} c_1^2 - d_2 \hat{\mathcal{H}}_5 + 3 c_1 c_0 \hat{\mathcal{H}}_5)\hat{Y}_1^4 + (3 c_0 c_1 \hat{\mathcal{H}}_5 - d_1 \hat{\mathcal{H}}_5^2)\hat{Y}_1^2$.
    - **Discrepancy**: `paperCasimir` fails to commute with $\hat{Y}_2$ in `quinticRep`; the central Casimir is $K^2 - c_1(Y_1^3 Y_2 + Y_2 Y_1^3) - c_0 H(Y_1 Y_2 + Y_2 Y_1) + \frac{r_5}{3} Y_1^6 + 4 c_1^2 Y_1^4 + \frac{d_2}{2} H Y_1^4 + 3 c_0 c_1 H Y_1^2 + d_1 H^2 Y_1^2$.
    - **Counterexample**: `Quintic.erratum_paperCasimir_not_central` (`QuinticRep.lean`).
    - **Repaired definition and theorem**: `Quintic.QuinticAlgebra.casimir` and `Quintic.QuinticAlgebra.casimir_mem_center` (`Quintic.lean`).

20. **Schrödinger PDE and Whittaker parameters (lines 766–769)**
    - **Printed statements**: Line 766 prints $(c_2/c_0)^2 (c_2 + c_1 x)^2 (\partial_x^2 + \partial_y^2)\Psi = E\Psi$; line 768 prints $\mu = \frac{\sqrt{4 + c_0^2}}{2 c_0}$; line 769 prints $z(x) = \frac{4 a_2 E \sqrt{\lambda}}{c_1} + 2 x \sqrt{\lambda}$.
    - **Discrepancies**: The Hamiltonian prefactor from line 741 is $(c_0 / c_1)^2 (c_2 + c_1 x)^2$; the true Whittaker order is $\mu = \frac{\sqrt{c_0^2 + 4 E}}{2 c_0}$ (depending on $E$); and the argument is $z(x) = 2\sqrt{-\lambda}(x + c_2/c_1)$.
    - **Counterexample**: `Quintic.erratum_line766_769_whittaker` (`QuinticPDE.lean`).
    - **Repaired theorems**: `Quintic.quintic_separation_pde`, `Quintic.quintic_whittaker_ode`, `Quintic.quintic_whittaker_pde_solution`, and `Quintic.quintic_whittaker_psi_eigen` (`QuinticPDE.lean`).

21. **Proposition 4.1 (lines 772–795) and commutator formulas (lines 807–814)**
    - **Printed statements**:
      - Line 810: $[\hat{Y}_1^n, \hat{K}]\Psi_\lambda = n(c_0 \hat{\mathcal{H}}_5 \lambda^n + c_1 \lambda^{n+2})$.
      - Line 814: $\mathrm{ad}_K^p(Y_1) = (-1)^p ((c_0 \hat{\mathcal{H}}_5)^p Y_1 + \dots + c_1^p Y_1^{2p+1})$ (omitting $(2k+1)$ factors).
      - Lines 778, 787: $\hat{Y}_1 \psi_{m+1} = \sqrt{\lambda}\psi_{m+1} - \sum_{\ell=0}^{m-1} \Upsilon_\ell \psi_{\ell+1}$ with $\Upsilon_\ell$ lacking the alternating sign/parity and $(2t+1)!!$ factors.
      - Lines 781, 792, 807: $\rho_2 = 2 c_0 E \sqrt{\lambda}$ (omitting $+ 2 c_1 \lambda^{3/2}$), $\rho_3$ using wrong signs/parameters, line 807 sign errors, and reversed signs on the LHS/RHS of the $\hat{Y}_2$ recurrence.
    - **Counterexamples**: `Quintic.erratum_line810_814_commutators`, `Quintic.erratum_line778_787_prop41_Y1`, and `Quintic.erratum_line781_794_prop41_Y2` (`QuinticRep.lean`).
    - **Repaired theorems**: `Quintic.adIter_K_Y₁_on_eigenspace`, `Quintic.prop41_Y₁`, `Quintic.prop41_Y₂_base`, `Quintic.prop41_Y₂_recurrence`, and `Quintic.submodule_monomials_eq_cyclic` (`Quintic.lean`), instantiated non-vacuously by `Quintic.quinticRep_nonvacuity` (`QuinticRep.lean`).

---

### Prose and Uncompiled Draft Scope Notes

- **Sections 1 (Introduction, lines 111–128), 5 (Conclusion, lines 865–876), and 6 (Acknowledgement, lines 877–879)** contain prose overview and grant acknowledgements without new formal mathematical statements.
- **Lines 892–977** sit after `\end{document}` (line 886) and are uncompiled draft text outside the compiled document scope.
