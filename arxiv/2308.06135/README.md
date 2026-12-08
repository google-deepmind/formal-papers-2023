# A Note on Differential Equations of Logistic Type (`arXiv:2308.06135v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of G. Dattoli and R. Garra, *"A note on differential equations of logistic type"* (`Logistic_Laguerre.tex`, `arXiv:2308.06135v1`).

## Formalization Notes

The items below document statement discrepancies observed while formalizing G. Dattoli and R. Garra, *"A note on differential equations of logistic type"* (`arXiv:2308.06135v1`, `Logistic_Laguerre.tex`). Each entry includes an explicit Lean 4 counterexample on smooth, positive objects from the paper's domain together with the amended theorem.

### 1. Section 2, Eq. `(2.11)` (line 172): Right-hand side sign

- **Source statement (`arXiv:2308.06135v1`, `Logistic_Laguerre.tex`, lines 167–173)**: Starting from Eq. `(2.10)`,
  $$\left(\frac{d^2}{dx^2} + (r_1 + r_2)\frac{d}{dx}\right)\frac{1 - Z}{Z} = -r_1 r_2 \frac{1 - Z}{Z},$$
  the text writes Eq. `(2.11)` as
  $$Z'' + (r_1 + r_2)Z' - 2f(Z)Z' = -r_1 r_2 (1 - Z)Z, \qquad f(Z) = \frac{d}{dx}\ln(Z).$$
- **Note**: Writing $W(x) = \frac{1 - Z(x)}{Z(x)} = Z(x)^{-1} - 1$, one has $W' = -Z' / Z^2$ and $W'' = -Z'' / Z^2 + 2 (Z')^2 / Z^3 = -(Z'' - 2 f(Z) Z') / Z^2$. Substituting into Eq. `(2.10)` and multiplying by $-Z^2$ reverses the sign on the right-hand side and gives $+r_1 r_2 (1 - Z) Z$ rather than $-r_1 r_2 (1 - Z) Z$. (In contrast, for $P(x) = \cosh(rx)$ in Eq. `(2.6)`, $P'' = +r^2 P$, so multiplying by $-Z^2$ produces $-r^2 (1 - Z) Z$.)
- **Lean counterexample**: `Papers.arxiv_2308_06135.not_biExpLogisticFn_paper_ode` in [`Papers/arxiv_2308_06135/GeneralizedLogistic.lean`](Papers/arxiv_2308_06135/GeneralizedLogistic.lean) constructs the smooth, strictly positive, strictly decreasing characteristic $P(x) = \frac{1}{2} e^{-x} + \frac{1}{2} e^{-2x}$ ($\mu = 1, c_1 = c_2 = 1/2, r_1 = 1, r_2 = 2$), shows $0 < Z(x) < 1$ everywhere, and proves that the literal sign in Eq. `(2.11)` fails at $x = 0$.
- **Amended formalization**: `Papers.arxiv_2308_06135.biExpLogisticFn_ode` and `Papers.arxiv_2308_06135.biExpLogisticFn_ode_of_nonneg` prove the repaired ODE $Z'' + (r_1 + r_2) Z' - 2 f(Z) Z' = r_1 r_2 (1 - Z) Z$.

### 2. Section 4, Eq. `(4.2)` (lines 292–295): Evolution operator for the Laguerre diffusive PDE

- **Source statement (`arXiv:2308.06135v1`, `Logistic_Laguerre.tex`, lines 288–295)**: For the initial value problem
  $$\frac{\partial F}{\partial t} = {}_L\widehat{D}_x F = \frac{\partial}{\partial x} x \frac{\partial F}{\partial x}, \qquad F(x, 0) = g(x),$$
  Eq. `(4.2)` writes the operatorial solution as
  $$F(x, t) = e_0(t\, {}_L\widehat{D}_x) g(x).$$
- **Note**: Since ${}_L\widehat{D}_t \bigl(t^k / (k!)^2\bigr) = t^{k-1} / ((k-1)!)^2$ for $k \ge 1$, the Tricomi evolution $e_0(t\, {}_L\widehat{D}_x) g(x)$ solves the Laguerre-time equation ${}_L\widehat{D}_t F = {}_L\widehat{D}_x F$ (cf. reference `[Dattoli]`), whereas the first-order-in-time Eq. `(4.1)` $\partial_t F = {}_L\widehat{D}_x F$ requires the exponential evolution $\exp(t\, {}_L\widehat{D}_x) g(x) = \sum_{k \ge 0} \frac{t^k}{k!}\,{}_L\widehat{D}_x^k g(x)$.
- **Lean counterexamples**: Both `Papers.arxiv_2308_06135.not_tricomiEvolutionPoly_eq_4_1` (smooth polynomial data $g(x) = x^2$, yielding $e_0(t\,{}_L\widehat{D}_x)(x^2) = x^2 + 4tx + t^2$ with $\partial_t F(0, 1) = 2 \ne 4 = {}_L\widehat{D}_x F(0, 1)$) and `Papers.arxiv_2308_06135.not_tricomiLaguerreEigenSol_eq_4_1` (smooth positive separated eigenfunction $e_0(t) e_0(x)$ at $(0, 1)$, giving $e_1(1) \ne e_0(1)$) in [`Papers/arxiv_2308_06135/LaguerrePDE.lean`](Papers/arxiv_2308_06135/LaguerrePDE.lean) prove that Eq. `(4.2)` solves ${}_L\widehat{D}_t F = {}_L\widehat{D}_x F$ while failing Eq. `(4.1)`.
- **Amended formalization**: `Papers.arxiv_2308_06135.laguerreEvolutionPoly_pde` and `Papers.arxiv_2308_06135.expLaguerreEigenSol_pde` prove that $\exp(t\,{}_L\widehat{D}_x) P(x)$ and $c e^{\lambda t} e_0(\lambda x)$ solve Eq. `(4.1)`.

### 3. Section 4, Eq. `(4.6)` (line 312): Outer `\partial_x` bracketing in Hopf–Cole intermediate step

- **Source statement (`arXiv:2308.06135v1`, `Logistic_Laguerre.tex`, lines 309–313)**: Substituting $\partial_x F = u F$ into Eq. `(4.4)` and Eq. `(4.5)` (lines 302–308), Eq. `(4.6)` writes
  $$\frac{\partial u}{\partial t} = \frac{1}{F}\left(\frac{\partial}{\partial x}\left(\frac{\partial}{\partial x}(x u F) - u_L \frac{\partial}{\partial x} x \frac{\partial F}{\partial x}\right)\right).$$
- **Note**: Alongside the stray subscript on $u_L$, enclosing the second term $u\,\partial_x(x \partial_x F)$ inside the outer $\frac{\partial}{\partial x}(\cdots)$ differentiates $-u\,{}_L\widehat{D}_x F$ with respect to $x$; the quotient rule `(4.4)` yields $\frac{1}{F}\bigl(\partial_x(\partial_x(x u F)) - u\,\partial_x(x \partial_x F)\bigr)$, from which the subsequent Burgers equation `(4.7)` follows correctly.
- **Lean counterexample**: `Papers.arxiv_2308_06135.not_hopfCole_literal_eq_4_6` in [`Papers/arxiv_2308_06135/LaguerrePDE.lean`](Papers/arxiv_2308_06135/LaguerrePDE.lean) evaluates both sides on the smooth positive solution $F(x, t) = e^t e_0(x)$ at $(x, t) = (0, 0)$, obtaining $1 / 2 \ne 0 = \partial_t u(0, 0)$.
- **Amended formalization**: `Papers.arxiv_2308_06135.hopfCole_intermediate_eq` proves the corrected identity, and `Papers.arxiv_2308_06135.hopfCole_laguerreBurgers_pde` derives Eq. `(4.7)` verbatim.

### 4. Section 5, Eq. `(5.4)` (lines 345–348): Richards equation linearization factor

- **Source statement (`arXiv:2308.06135v1`, `Logistic_Laguerre.tex`, lines 345–348)**: For Richards' growth equation $\tilde{F}' = r(1 - \tilde{F}^n)\tilde{F}$ (Eq. `(2.2)`), the text states: "By taking $\tilde{F} = 1 / E^n$ and introducing $Y = E^n$, we get indeed"
  $$Y' = -\frac{r}{n}(Y - 1).$$
- **Note**: For the intended power substitution $Y = \tilde{F}^{-n}$ (i.e., $\tilde{F} = Y^{-1/n}$), differentiating $Y$ yields
  $$Y' = -n \tilde{F}^{-n - 1} \tilde{F}' = -n r (\tilde{F}^{-n} - 1) = -n r (Y - 1),$$
  with factor $-n r$ instead of $-r / n$. Under the literal combination $\tilde{F} = 1 / E^n$ and $Y = E^n$ (so $Y = \tilde{F}^{-1}$), one obtains $Y' = -r (Y - Y^{1-n})$, which also differs from $-\frac{r}{n}(Y - 1)$ when $n \ne 1$.
- **Lean counterexample**: `Papers.arxiv_2308_06135.not_eq_5_4_paper_formula` in [`Papers/arxiv_2308_06135/FinalComments.lean`](Papers/arxiv_2308_06135/FinalComments.lean) tests the smooth positive solution $\tilde{F}(x) = (1 + e^{-2x})^{-1/2}$ (`richardsLogisticFn 2 1 1`, with $n = 2, r = 1$) at $x = 0$, giving a counterexample to $-\frac{r}{n}(Y - 1)$ for both $Y = \tilde{F}^{-2}$ and $Y = \tilde{F}^{-1}$.
- **Amended formalization**: `Papers.arxiv_2308_06135.richardsLogistic_linearize`, `Papers.arxiv_2308_06135.richardsLogistic_of_linear`, and `Papers.arxiv_2308_06135.richardsLogistic_linearize_iff` prove the exact equivalence between $\tilde{F}' = r(1 - \tilde{F}^n)\tilde{F}$ and $Y' = -n r (Y - 1)$ under $Y = \tilde{F}^{-n}$.

### 5. Section 5, Eqs. `(5.7)`–`(5.8)` (lines 361–368): Quadratic Fisher travelling wave prefactor and velocity sign

- **Source statement (`arXiv:2308.06135v1`, `Logistic_Laguerre.tex`, lines 361–368)**: For the quadratic Fisher reaction-diffusion equation $\partial_t f - \alpha \partial_{xx} f = \mu f (1 - f)$ (from Eq. `(5.5)` with reaction $G(u) = \mu u (1 - u)$ and diffusion coefficient written as $\alpha$), the text writes
  $$f(x, t) = \frac{1}{k^2}\left(\frac{1}{1 + e^{-\xi}}\right)^2, \qquad \xi = k(x - V t), \qquad k = \pm \sqrt{\frac{\mu}{6\alpha}}, \qquad V = \pm 5 \alpha k.$$
- **Note**: Substituting $f(x, t) = A\bigl(1 + e^{-k(x - V t)}\bigr)^{-2}$ into $\partial_t f - \alpha \partial_{xx} f = \mu f (1 - f)$ and matching the powers of $\tilde{F}(\xi) = (1 + e^{-\xi})^{-1}$ yields:
  1. $A = 1$ (not $1 / k^2$), from matching the $\tilde{F}^4$ term $-6 \alpha k^2 A = -\mu A^2$ with $6 \alpha k^2 = \mu$;
  2. $V = -5 \alpha k$ (not independent $\pm 5 \alpha k$), from the $\tilde{F}^3$ cancellation $2 k V + 10 \alpha k^2 = 0$;
  3. $k^2 = \mu / (6\alpha)$ (so both signs $k = \pm \sqrt{\mu / (6\alpha)}$ remain valid provided $V$ is locked to $-5 \alpha k$).
- **Lean counterexample**: `Papers.arxiv_2308_06135.not_fisherQuadWave_paper_prefactor_or_sign` in [`Papers/arxiv_2308_06135/FinalComments.lean`](Papers/arxiv_2308_06135/FinalComments.lean) sets $\alpha = 1$, $\mu = 24$, and $k = 2 = \sqrt{\mu / (6\alpha)}$, proving at $(x, t) = (0, 0)$ that $A = 1 / k^2$ fails for both $V = -5 \alpha k$ and $V = +5 \alpha k$, and that even with $A = 1$ the branch $V = +5 \alpha k$ fails.
- **Amended formalization**: `Papers.arxiv_2308_06135.fisherQuadWave_pde` and `Papers.arxiv_2308_06135.fisherQuadWave_pde_of_sqrt` prove that $f(x, t) = \bigl(1 + e^{-k(x - V t)}\bigr)^{-2}$ solves $\partial_t f - \alpha \partial_{xx} f = \mu f(1 - f)$ for $k = \pm \sqrt{\mu / (6\alpha)}$ and $V = -5 \alpha k$.

### Minor Typographical Notes

The following harmless typographical features in `Logistic_Laguerre.tex` were handled directly in the formalization without constituting mathematical discrepancies:

- **Section 5, unnumbered display at line 379**: The initial conditions for the linear FEL equation `(5.10)` print $a|_{\tau = 0} = 1$, $\partial_\tau a|_{\tau = 0} = \partial_\tau a|_{\tau = 0} = 0$, duplicating $\partial_\tau a|_{\tau=0}$ where the second-order condition $\partial_\tau^2 a|_{\tau = 0} = 0$ is intended (`exists_felLinearOp_solution` establishes all three initial values $a(0) = 1$, $a'(0) = 0$, $a''(0) = 0$).
- **Section 5, lines 352 vs. 367**: Eq. `(5.5)` denotes the diffusion coefficient by $\lambda$, whereas Eqs. `(5.7)`–`(5.8)` switch notation to $\alpha$ (both parameterizations are formalized faithfully with explicit variables `lam` and `α`).

## Source & Attribution

- **Title**: *A note on differential equations of logistic type*
- **Author(s)**: G. Dattoli, R. Garra
- **Copyright**: Copyright © 2023 G. Dattoli, R. Garra (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.06135 (`arXiv:2308.06135v1`, 2023-08-11); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations live in `namespace Papers.arxiv_2308_06135` and are proved unconditionally in Lean 4 (`v4.36.0`) using only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Every equation, theorem, remark, and caption formula across Sections 1–5 of the compiled TeX source (`Logistic_Laguerre.tex`, lines 1–485) is formalized.

Five equations in `arXiv:2308.06135v1` contain mathematical statement discrepancies (Section 2 Eq. `(2.11)`, Section 4 Eq. `(4.2)` and Eq. `(4.6)`, and Section 5 Eq. `(5.4)` and Eqs. `(5.7)`–`(5.8)`). For each of those five equations, the formalization provides both the sharp amended theorem and a compiling Lean counterexample on genuine smooth, positive objects from the paper's domain; see `## Formalization Notes` for details. In addition, the unnumbered initial-condition display on line 379 repeats $\partial_\tau a|_{\tau=0} = \partial_\tau a|_{\tau=0} = 0$ as a minor typographical duplication for the second-derivative condition $\partial_\tau^2 a|_{\tau=0} = 0$, and `exists_felLinearOp_solution` proves all three initial conditions $a(0) = 1$, $a'(0) = 0$, and $a''(0) = 0$.

The source distribution provides `Logistic_Laguerre.tex` without standalone image files for `fig1` and `fig2`. The mathematical behaviors described in their captions—opposite-rate decay vs. same-sign saturation in Figure 1, and the carrying-capacity Laguerre logistic functions $E(x)$, $F(x)$, and $FN(x)$ in Figure 2—are formalized analytically in `Papers/arxiv_2308_06135/ClassicalLogistic.lean` and `Papers/arxiv_2308_06135/LaguerreLogistic.lean`.

## Module Structure

| Paper Section | Source Lines | Lean Module | Summary |
|:--- |:--- |:--- |:--- |
| Umbrella export | 1–485 | [`Papers/arxiv_2308_06135/`](Papers/arxiv_2308_06135/) | Re-exports all five sections |
| Section 1 | 51–107 | [`Papers/arxiv_2308_06135/ClassicalLogistic.lean`](Papers/arxiv_2308_06135/ClassicalLogistic.lean) | Classical Verhulst, normalized, and bi-rate logistic ODEs and asymptotics |
| Section 2 | 108–179 | [`Papers/arxiv_2308_06135/GeneralizedLogistic.lean`](Papers/arxiv_2308_06135/GeneralizedLogistic.lean) | Richards, Birch, general LC second-order framework, $\cosh$, and two-exponential logistics (repaired Eq. `(2.11)`) |
| Section 3 | 181–283 | [`Papers/arxiv_2308_06135/LaguerreLogistic.lean`](Papers/arxiv_2308_06135/LaguerreLogistic.lean) | Laguerre derivatives, Tricomi functions $e_0, e_\nu$, stretched Korf ODE, and Laguerre logistic Theorems 3.1–3.2 |
| Section 4 | 284–327 | [`Papers/arxiv_2308_06135/LaguerrePDE.lean`](Papers/arxiv_2308_06135/LaguerrePDE.lean) | Laguerre diffusive PDE, polynomial/eigenfunction evolutions (repaired Eq. `(4.2)`), Hopf–Cole Burgers reduction (repaired Eq. `(4.6)`), and $u = \ln F$ linearization |
| Section 5 | 328–397 | [`Papers/arxiv_2308_06135/FinalComments.lean`](Papers/arxiv_2308_06135/FinalComments.lean) | Riccati linearizations, time-dependent solutions, repaired Richards linearization (`(5.4)`), Fisher travelling waves (repaired `(5.7)`–`(5.8)`), and third-order FEL ODE |

## Main Declarations and Source Correspondence

- **Section 1 (Eqs. `(1.1)`–`(1.7)` & Fig. 1)**: `logisticFn`, `logisticAlpha`, `exp_mul_eq_logisticAlpha_mul_div`, `neg_mul_div_eq_deriv_logisticFn_div_sq`, `deriv_logisticFn`, `logisticMu`, `normLogisticFn`, `logisticFn_div_eq_normLogisticFn`, `deriv_normLogisticFn`, `biRateLogisticFn`, `biRateDelta`, `deriv_biRateLogisticFn`, `tendsto_biRateLogisticFn_atTop_zero_of_mul_neg`, and `tendsto_biRateLogisticFn_atTop_one_of_pos`.
- **Section 2 (Eqs. `(2.1)`–`(2.11)`)**: `richardsLogisticFn`, `deriv_richardsLogisticFn`, `birchLogisticFn`, `deriv_birchLogisticFn`, `charLogisticFn`, `logDerivReal`, `charLogisticFn_secondOrder_ode`, `coshLogisticFn`, `coshLogisticFn_ode`, `biExpChar`, `biExpLogisticFn`, `biExpChar_eigen_ode`, `biExpLogisticFn_ratio_ode`, repaired `biExpLogisticFn_ode`, and counterexample `not_biExpLogisticFn_paper_ode`.
- **Section 3 (Eqs. `(3.1)`–`(3.12)`, Theorems 3.1–3.2, Fig. 2 caption)**: `laguerreDeriv`, `genLaguerreDeriv`, `tricomiExp0`, `tricomiExp`, `hasSum_tricomiExp`, `tricomiExp0_eq_besselI`, `tricomiExp_contiguous`, `hasDerivAt_tricomiExp`, `tricomiExp0_inv_ne_neg_at_one`, `laguerreDeriv_tricomiExp0_mul`, `genLaguerreDeriv_tricomiExp_mul`, `stretchedTricomiExp`, `stretchedTricomiExp_ode`, `laguerreCarryingFn`, `genLaguerreCarryingFn`, `laguerreLogisticFn`, `genLaguerreLogisticFn`, `laguerreLogisticCoeff`, `laguerreLogisticFn_ode`, and `genLaguerreLogisticFn_ode`.
- **Section 4 (Eqs. `(4.1)`–`(4.8)`)**: `partialX`, `partialT`, `laguerreSpatialDeriv`, `partialT_partialX_eq_partialX_partialT`, `iteratedLaguerreDeriv`, `polyLaguerreDeriv`, `laguerreEvolutionPoly_pde`, `tricomiEvolutionPoly_laguerreTime_pde`, `expLaguerreEigenSol_pde`, `tricomiLaguerreEigenSol_laguerreTime_pde`, counterexamples `not_tricomiEvolutionPoly_eq_4_1` and `not_tricomiLaguerreEigenSol_eq_4_1`, `hopfColeTransform`, `hopfCole_partialT_eq`, `hopfCole_intermediate_eq`, `not_hopfCole_literal_eq_4_6`, `hopfCole_laguerreBurgers_pde`, `expLaguerreEigenSol_hopfCole_solves_laguerreBurgers`, `logBurgers_pde_iff_of_pos`, `exp_solves_laguerrePDE_iff_logBurgers`, and `log_expLaguerreEigenSol_solves_logBurgers`.
- **Section 5 (Eqs. `(5.1)`–`(5.12)`)**: `logisticRiccati_linearize_iff`, `linear_to_logisticRiccati_iff`, `timeDepLinearLogisticSol`, `timeDepLogisticSol`, `deriv_timeDepLogisticSol`, `deriv_timeDepLogisticSol_carrying`, `timeDepLogisticSol_const`, repaired `richardsLogistic_linearize` / `richardsLogistic_of_linear` / `richardsLogistic_linearize_iff`, `not_eq_5_4_paper_formula`, `fisherTravellingWave_pde`, repaired `fisherQuadWave_pde` / `fisherQuadWave_pde_of_sqrt`, `not_fisherQuadWave_paper_prefactor_or_sign`, `felLinearOp`, `felLogisticFn`, `felNormLogisticFn`, `felAmpConst`, `felLogCoeff`, `felAmpConst_mul_div_eq`, `felNormLogisticFn_ode`, `exists_felLinearOp_solution`, and `exists_felNormLogisticFn_ode_solution`.
