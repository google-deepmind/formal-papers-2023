# Formalization of `arXiv:2310.16674`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

C. Quesne, *Connecting exceptional orthogonal polynomials of different kind*, J. Math. Phys. 65
(2024), `arXiv:2310.16674v2` (`main.tex`).

Every repair hypothesis added to a theorem signature in this formalization is paired with an exact
source citation, a mathematical counterexample, a compiling Lean 4 disproof satisfying all remaining
original hypotheses, and a sharp amended theorem.

---

### 1. Typographic Sign Discrepancy in Appendix C, Eq. (C.3)

1. **Source location**: `main.tex`, Appendix C, Eq. (C.3), line 920:
   $$\hat{P}_n^{(\mathrm{III},0)}(x;\alpha,\beta) = P_n^{(\alpha-1,\beta+1)}(x), \qquad n = 0, 1, 2, \ldots$$
2. **Counterexample**: Substituting $m = 0$ directly into the definition of
   $\hat{P}_n^{(\mathrm{III},m)}(x;\alpha,\beta)$ (Eq. (2.10), lines 260–270) gives, for
   $n \ge 1$ away from $\alpha + \beta + n - 1 = 0$,
   $$\hat{P}_n^{(\mathrm{III},0)}(x;\alpha,\beta)
     = \frac{\alpha + \beta + n - 1}{\alpha + \beta + n - 1} P_0^{(-\alpha,-\beta)}(x)
       P_n^{(\alpha-1,\beta-1)}(x)
     = P_n^{(\alpha-1,\beta-1)}(x),$$
   so the second shifted parameter is $\beta - 1$, not $\beta + 1$. At the strictly positive,
   non-degenerate parameters $\alpha = 2$, $\beta = 3$, $n = 1$ (where every Jacobi leading
   binomial coefficient is nonzero),
   $$\hat{P}_1^{(\mathrm{III},0)}(x; 2, 3) = P_1^{(1,2)}(x) = x - \frac{1}{5}
     \neq x - \frac{3}{7} = P_1^{(1,4)}(x).$$
3. **Lean 4 counterexample and formalization**:
   `Papers.arxiv_2310_16674.erratum_xJacobiIII_zero_codim_disproof`
   (`Papers/arxiv_2310_16674/AppendixCExamples.lean`).
4. **Sharp amended theorem**:
   `Papers.arxiv_2310_16674.xJacobiIII_zero_codim`
   (`Papers/arxiv_2310_16674/AppendixCExamples.lean`), proving
   `xJacobiIII K α β 0 n = monicJacobi K (α - 1) (β - 1) n` unconditionally for all `α, β : K` and
   `n : ℕ` (with `xJacobiIII_zero_codim_pole_degeneracy` witnessing that both sides vanish at the
   pole `α + β + n - 1 = 0` for `n ≥ 1`).

---

### 2. Formal-Parameter Poles in Monic Jacobi Normalization (Eq. (2.1))

1. **Source location**: `main.tex`, Section II, Eq. (2.1),
   lines 80–82 (with formal parameter convention stated on line 236):
   $$P_n^{(\alpha,\beta)}(x) \to \frac{\Gamma(2n+\alpha+\beta+1)}{2^n n! \Gamma(n+\alpha+\beta+1)} P_n^{(\alpha,\beta)}(x).$$
2. **Counterexample**: The classical Jacobi polynomial $P_n^{(\alpha,\beta)}(x)$ has leading
   coefficient $2^{-n} \binom{2n+\alpha+\beta}{n}$, which vanishes whenever
   $2n + \alpha + \beta \in \{0, -1, \dots, -(n-1)\}$ (so no monic scalar multiple exists), and the
   Gamma ratio additionally has poles when $n + \alpha + \beta + 1 \in -\mathbb{N}$ or
   $2n + \alpha + \beta + 1 \in -\mathbb{N}$. At $n = 1, \alpha = 0, \beta = -2$,
   $n + \alpha + \beta + 1 = 0$ so `Real.Gamma 0 = 0` annihilates the Gamma-scaled monic expression
   while `jacobiPoly ℝ 0 (-2) 1 = 1 ≠ 0`.
3. **Lean 4 counterexample and formalization**:
   `Papers.arxiv_2310_16674.jacobiPoly_gamma_pole_disproof`
   (`Papers/arxiv_2310_16674/ExceptionalHermite.lean`) and
   `Polynomial.monicJacobi_eq_zero_of_choose_eq_zero`
   (`PaperLib/Analysis/OrthogonalPolynomials/MonicClassical.lean`).
4. **Sharp amended theorems**:
   `Polynomial.jacobiPoly_eq_choose_div_two_pow_mul_monicJacobi` (algebraic form over any
   characteristic-zero field) and `Polynomial.jacobiPoly_eq_gamma_mul_monicJacobi` (Gamma form away
   from nonpositive integer Gamma poles) in
   `PaperLib/Analysis/OrthogonalPolynomials/MonicClassical.lean`.

---

### 3. Formal-Parameter Poles in $X_m$-Laguerre Type II (Eq. (2.4)) and Odd-$m$ $X_m$-Hermite

1. **Source location**: `main.tex`, Section II.1 (Eq. (2.2),
   lines 90–99), Section II.2 (Eq. (2.4), lines 134–137, 151, 176–178, 236), and Section III.B
   (Eqs. (3.8)–(3.9), lines 529–541).
2. **Counterexamples**:
   - Line 236 states that $\alpha$ is treated formally without restriction in Section II.2, whereas
     $\hat{L}_n^{(\mathrm{II},m)}(x;\alpha)$ divides by $\alpha + n - m$. At $m = 0, n = 1,
     \alpha = -1$, $\alpha + n - m = 0$, so `xLaguerreII K (-1) 0 1 = 0` fails to be monic of
     degree $n + m = 1$.
   - Lines 90 and 529 restrict type-III $X_m$-Hermite polynomials and their Hermite confluence
     limits to even codimension $m$; at odd $m = 1, n = 2$, `xHermiteIII 1 2` has leading
     coefficient $-1 \neq 1$, and the rescaled type-III Jacobi and Laguerre polynomials converge to
     $-\hat{H}_2^{(\mathrm{III},1)}(x) \neq \hat{H}_2^{(\mathrm{III},1)}(x)$.
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2310_16674.xLaguerreII_pole_sharpness` (`ExceptionalLaguerre.lean`);
   - `Papers.arxiv_2310_16674.xHermiteIII_odd_not_monic` (`ExceptionalHermite.lean`),
     `tendsto_xJacobiIII_odd_codim_sharpness`, and `tendsto_xLaguerreIII_odd_codim_sharpness`
     (`HermiteConfluenceLimits.lean`).
4. **Sharp amended theorems**:
   `Papers.arxiv_2310_16674.monic_xLaguerreII`, `natDegree_xLaguerreII`
   (`ExceptionalLaguerre.lean`), `liawLaguerreII_eq_xLaguerreII` (`ExceptionalLaguerreTypeIII.lean`),
   `monic_xHermiteIII`, `natDegree_xHermiteIII` (`ExceptionalHermite.lean`),
   `tendsto_xJacobiIII_to_xHermiteIII`, and `tendsto_xLaguerreIII_to_xHermiteIII`
   (`HermiteConfluenceLimits.lean`).

---

### 4. Formal-Parameter and Binomial Poles in $X_m$-Jacobi, Miki Operators, and Appendix B

1. **Source location**: `main.tex`, Section II.3
   (Eqs. (2.8)–(2.10), Miki operator forms, Eqs. (2.11)–(2.12),
   lines 244–306, 322–358) and Appendix B (lines 849–898).
2. **Counterexamples**:
   - The rational prefactors $(\beta + n - m)^{-1}$, $(m - n - \alpha)^{-1}$, and
     $(\alpha + \beta + n - 2m - 1)^{-1}$ in Eqs. (2.8)–(2.10) and the constituent
     monic Jacobi leading binomial coefficients vanish on isolated parameter hyperplanes, causing
     degree drop or vanishing.
   - The Miki differential-operator representations (lines 278–306) rely on Eqs. (A.8) and
     (A.9), which fail when the monic Jacobi binomial coefficients vanish.
   - Identity (Eq. (2.12), line 354 / Appendix B) fails at $m = 1, \alpha = 0, \beta = 0$
     where $\binom{2m-\alpha+\beta-2}{m} = \binom{0}{1} = 0$: the left-hand side equals $1 - x$
     while the right-hand side is $0$.
   - The Gómez-Ullate–Marcellán–Milson conversion (Eq. (2.11), lines 322–328) fails at
     $\alpha = 1, \beta = 1, m = 1, n = 1$ where $\binom{2m-\alpha+\beta-2}{m} = 0$ annihilates the
     monic conversion factor while $\hat{P}_{1,1}^{(1,1)}(x) \neq 0$ ($P_1^{(-3,1)}(x) = -2$).
3. **Compiling Lean disproofs** (`Papers/arxiv_2310_16674/ExceptionalJacobiDefs.lean`,
   `ExceptionalJacobiOperators.lean`):
   - `Papers.arxiv_2310_16674.xJacobiI_pole_sharpness`, `xJacobiII_pole_sharpness`,
     `xJacobiIII_pole_sharpness`;
   - `Papers.arxiv_2310_16674.xJacobiI_miki_pole_sharpness`,
     `xJacobiII_miki_pole_sharpness`, `xJacobiIII_miki_pole_sharpness`;
   - `Papers.arxiv_2310_16674.monicJacobi_eq_identity_pole_disproof`;
   - `Papers.arxiv_2310_16674.gomezUllateJacobi_pole_disproof`.
4. **Sharp amended theorems** (`Papers/arxiv_2310_16674/ExceptionalJacobiDefs.lean`,
   `ExceptionalJacobiOperators.lean`):
   `monic_xJacobiI`, `natDegree_xJacobiI`, `monic_xJacobiII`, `natDegree_xJacobiII`,
   `monic_xJacobiIII`, `natDegree_xJacobiIII`, `xJacobiI_eq_miki_operator`,
   `xJacobiII_eq_miki_operator`, `xJacobiIII_eq_miki_operator`, `monicJacobi_eq_identity`,
   `gomezUllateJacobi_eq_xJacobiII_algebraic`, and `gomezUllateJacobi_eq_xJacobiII`.

---

### 5. Monic Jacobi Derivative and Contiguous Relation Poles in Appendix A (Eqs. (A.8)–(A.12))

1. **Source location**: `main.tex`, Appendix A, Eqs. (A.8)–(A.12) (lines 821–845).
2. **Counterexamples**: Rewriting classical Jacobi differential and contiguous relations in monic
   form divides by $\binom{2k+\alpha+\beta}{k}$ for each monic Jacobi term appearing in the
   identity. At parameters where one term hits a degree-reduction pole while another remains monic
   (e.g. $n = 1, \alpha = 0, \beta = -2$ for A.8; $n = 1, \alpha = 0, \beta = -1$ for A.9;
   $n = 1, \alpha = -1, \beta = -1$ for A.10; $n = 1, \alpha = 1, \beta = -2$ for A.11;
   $n = 1, \alpha = 0, \beta = -1$ for A.12), the unguarded monic equations fail.
3. **Compiling Lean disproofs** (`PaperLib/Analysis/OrthogonalPolynomials/MonicClassical.lean`):
   - `Polynomial.derivative_monicJacobi_pole_sharpness`,
   - `Polynomial.one_sub_X_sq_mul_derivative_monicJacobi_pole_sharpness`,
   - `Polynomial.monicJacobi_contiguous_one_sub_X_pole_sharpness`,
   - `Polynomial.monicJacobi_contiguous_alpha_sub_pole_sharpness`,
   - `Polynomial.monicJacobi_contiguous_beta_sub_alpha_sub_pole_sharpness`.
4. **Sharp amended theorems** (`PaperLib/Analysis/OrthogonalPolynomials/MonicClassical.lean`):
   `Polynomial.derivative_monicJacobi`, `Polynomial.one_sub_X_sq_mul_derivative_monicJacobi`,
   `Polynomial.monicJacobi_contiguous_one_sub_X`, `Polynomial.monicJacobi_contiguous_alpha_sub`,
   and `Polynomial.monicJacobi_contiguous_beta_sub_alpha_sub`.

---

### 6. Removable-Factor and Binomial Poles in Appendix C Reductions and Cubic Formulas

1. **Source location**: `main.tex`, Appendix C, lines 913–919
   (codimension-$0$ reductions) and lines 938–967 (explicit degree-$3$ expansions).
2. **Counterexamples**:
   - Setting $m = 0$ in Eqs. (2.4), (2.8), and (2.9) cancels
     $(\alpha + n)/(\alpha + n)$, $(\beta + n)/(\beta + n)$, and $(-n - \alpha)/(-n - \alpha)$ and
     uses monic Jacobi identities requiring $\binom{\alpha+\beta+2n}{n} \neq 0$. At $\alpha = 0,
     n = 0$ (or $\beta = 0, n = 0$, or $n = 1, \alpha = 0, \beta = -2$), the left-hand and
     right-hand polynomials disagree.
   - Expanding $\hat{L}_2^{(\mathrm{II},1)}(x;\alpha)$, $\hat{P}_2^{(\mathrm{I},1)}(x;\alpha,\beta)$,
     $\hat{P}_2^{(\mathrm{II},1)}(x;\alpha,\beta)$, and
     $\hat{P}_3^{(\mathrm{III},2)}(x;\alpha,\beta)$ into explicit monic cubics cancels removable
     factors ($\alpha + 1 = 0$ at $\alpha = -1$; $\beta + 1 = 0$ at $\alpha = 2, \beta = -1$;
     $\alpha + 1 = 0$ at $\alpha = -1, \beta = 2$; $\alpha + \beta = 0$ at $\alpha = 1, \beta = -1$)
     not visible in the displayed denominators.
3. **Compiling Lean disproofs** (`Papers/arxiv_2310_16674/AppendixCExamples.lean`):
   - `Papers.arxiv_2310_16674.xLaguerreII_zero_codim_pole_disproof`,
     `xJacobiI_zero_codim_pole_disproof`, `xJacobiII_zero_codim_pole_disproof`;
   - `Papers.arxiv_2310_16674.xLaguerreII_one_two_pole_disproof`,
     `xJacobiI_one_two_pole_disproof`, `xJacobiII_one_two_pole_disproof`,
     `xJacobiIII_two_three_pole_disproof`.
4. **Sharp amended theorems** (`Papers/arxiv_2310_16674/AppendixCExamples.lean`):
   `xLaguerreII_zero_codim`, `xJacobiI_zero_codim`, `xJacobiII_zero_codim`,
   `xLaguerreII_one_two`, `xJacobiI_one_two`, `xJacobiII_one_two`, and `xJacobiIII_two_three`.

## Source & Attribution

- **Title**: *Connecting exceptional orthogonal polynomials of different kind*
- **Author(s)**: C. Quesne
- **Copyright**: Copyright © 2023 C. Quesne (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.16674 (`arXiv:2310.16674v2`); DOI: https://doi.org/10.1063/5.0186779; Journal of Mathematical Physics 65 (2024) 043501
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Architecture

This directory provides a complete, `sorry`-free Lean 4 (`v4.36.0`, `module` system)
formalization under standard Lean axioms of every definition, identity, asymptotic confluence limit,
quadratic transformation, literature conversion, and concrete example in `arXiv:2310.16674`
(`main.tex`):

### Shared Orthogonal Polynomial Foundations (`PaperLib/Analysis/OrthogonalPolynomials/`)
- `MonicClassical.lean` (`namespace Polynomial`): monic Hermite (`monicHermite`), monic generalized
  Laguerre (`monicLaguerre`), and monic Jacobi (`monicJacobi`) polynomials over commutative rings /
  characteristic-zero fields, exact normalization bridges to `Polynomial.physicistsHermite`,
  `Polynomial.genLaguerre`, and `Polynomial.jacobiPoly` (including the `Real.Gamma` bridge),
  derivative/raising/three-term/contiguous relations (Eqs. (A.1)–(A.12)), the mixed
  parameter-shift identity, classical Hermite–Laguerre quadratic transformations
  (Eqs. (4.1)–(4.2)), and cleared symmetric Jacobi recurrences.
- `AskeyLimits.lean` (`namespace Polynomial`): pointwise Askey-scheme confluence limits (`Filter.Tendsto`
  along `Filter.atTop`) connecting monic Jacobi, Laguerre, and Hermite polynomials in both positive
  and negated parameter regimes (Eqs. (3.1)–(3.3) and (3.7)), together with parameter-shifted
  variants and uncentered divergence sharpness witnesses.

### Paper Formalization Modules (`Papers/arxiv_2310_16674/`, `namespace Papers.arxiv_2310_16674`)
- `ExceptionalHermite.lean`: Section II.1 Gamma-ratio monic Jacobi pole disproof (Eq. (2.1)),
  type-III $X_m$-Hermite polynomials (Eq. (2.2)), monicity and degree theorems (including
  odd-`m` sharpness), Miki–Tsujimoto differential-operator representation, and the Marquette–Quesne
  conversion over `ℂ[X]` and `ℝ[X]`.
- `ExceptionalLaguerre.lean`: Section II.2 definitions of type I, II, and III $X_m$-Laguerre
  polynomials (Eqs. (2.3)–(2.6)) over arbitrary characteristic-zero fields `K[X]`,
  together with monicity, degree, Miki–Tsujimoto operator representation, and Liaw et al. conversions
  (Eq. (2.7)) for types I and II.
- `ExceptionalLaguerreTypeIII.lean`: type-II Liaw conversion proof (`liawLaguerreII_eq_xLaguerreII`),
  type-III $X_m$-Laguerre monicity, degree, Miki–Tsujimoto operator representation, two-term bracket
  identity (Eq. (2.6)), and type-III Liaw conversion (Eq. (2.7)).
- `ExceptionalJacobiDefs.lean`: Section II.3 definitions of type I, II, and III $X_m$-Jacobi
  polynomials (Eqs. (2.8)–(2.10)), reflection symmetry between types I and II, and
  sharp monicity and degree theorems with pole counterexamples.
- `ExceptionalJacobiOperators.lean`: Miki–Tsujimoto differential-operator representations for type I,
  II, and III $X_m$-Jacobi polynomials, the Appendix B mixed parameter-shift identity
  (Eq. (2.12)), and the Gómez-Ullate–Marcellán–Milson conversion (Eq. (2.11)) in
  both algebraic and `Real.Gamma` forms.
- `JacobiLaguerreLimits.lean`: classical monic confluence baselines and Section III.A $X_m$-Jacobi
  to $X_m$-Laguerre confluence limits of types I, II, and III (Eqs. (3.4)–(3.6)).
- `HermiteConfluenceLimits.lean`: Section III.B symmetric type-III $X_m$-Jacobi and $X_m$-Laguerre
  confluence limits to $X_m$-Hermite for even codimension `m` (Eqs. (3.8)–(3.9),
  plus real-model, complex-argument, and odd-`m` sharpness theorems).
- `AppendixCExamples.lean`: Appendix C codimension-`0` reductions (including the Eq. (C.3) typo
  disproof and repair), all seven explicit cubic EOP formulas, five concrete limit examples, and
  the joint intended-domain non-vacuity witness `intended_domain_joint_nonvacuity_witness` at
  positive codimension `m = 2, n = 4, α = 3/2`.
- `QuadraticTransformations.lean`: Section IV even-degree quadratic transformation
  `\widehat{H}_{2n}^{(\mathrm{III},2m)}(X) = \widehat{L}_n^{(\mathrm{III},m)}(X^2; 1/2)`
  (Eqs. (4.3)–(4.4)), odd-degree Hermite and Laguerre quadratic bracket
  decompositions, the lowest odd degree (`n = m ≥ 1`) collapse to
  `X * \widehat{L}_m^{(\mathrm{III},m-1)}(X^2; -3/2)`, positive-codimension witness at `m = 1, n = 2`,
  and the algebraic obstruction proving that `\widehat{H}_5^{(\mathrm{III},2)}(X)` admits no
  factorization `c * X * \widehat{L}_2^{(\mathrm{III},m')}(X^2; α)` for any `c, α : ℂ` and `m' : ℕ`.
- Umbrella export: `Papers/arxiv_2310_16674/` (`Papers.arxiv_2310_16674`).
