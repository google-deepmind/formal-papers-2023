# Locating Complex Singularities of Burgers' Equation (`arXiv:2307.10508`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Christopher J. Lustri, Ines Aniceto,
Daniel J. VandenHeuvel, and Scott W. McCue, *"Locating complex singularities of Burgers' equation
using exponential asymptotics and transseries"* (`arXiv:2307.10508`, DOI
`10.1098/rspa.2023.0516`, *Proceedings of the Royal Society A*, 2023).

## Formalization Notes

The notes below record typographical and algebraic discrepancies identified in the LaTeX source
`main.tex` of Christopher J. Lustri, Ines Aniceto, Daniel J.
VandenHeuvel, and Scott W. McCue, *"Locating complex singularities of Burgers' equation using
exponential asymptotics and transseries"* (`arXiv:2307.10508`, DOI
`10.1098/rspa.2023.0516`). Each discrepancy below is accompanied by a compiling Lean 4
counterexample and a amended statement proved under standard Lean axioms in
`namespace Papers.arxiv_2307_10508`.

Equation numbers below follow the compiled numbering of `main.tex`,
and LaTeX  identifiers and line numbers refer directly to that file.

---

### 1. Statement Discrepancies in `main.tex`

#### 1.1 Eq. `(9)` (, `main.tex`, lines 200–205) — Missing factor $\mathrm{i}$ in $u_2(x)$ near $x = \mathrm{i}$

- **Source text**: From the small-time outer expansion $u(x, t) \sim u_0(x) + t u_1(x) + t^2 u_2(x)$,
  the leading singular behavior of $u_2(x)$ as $x \to \mathrm{i}$ is printed as
  $$u_2 \sim \left(\frac{1}{4} - \frac{5\mu}{2} - 6\mathrm{i}\mu^2\right) \frac{1}{(x - \mathrm{i})^5}.$$
- **Mathematical discrepancy and repair**: Direct evaluation of $(x - \mathrm{i})^5 u_2(x)$ at
  $x = \mathrm{i}$ from the explicit formula for $u_2(x)$ on line 197 yields
  $$\lim_{x \to \mathrm{i}} (x - \mathrm{i})^5 u_2(x) = \frac{\mathrm{i}}{4} - \frac{5\mu}{2} - 6\mathrm{i}\mu^2,$$
  which agrees with the matched inner expansion in Eq. `(12)` (,
  `main.tex` line 222).
- **Lean verification (`Papers/arxiv_2307_10508/Formulation.lean`)**:
  - Counterexample: `Papers.arxiv_2307_10508.not_tendsto_sub_I_pow_five_mul_outerCoeff2_source_literal`
    proves that for every $\mu \in \mathbb{C}$, $(x - \mathrm{i})^5 u_2(x)$ does not tend to
    $1/4 - 5\mu/2 - 6\mathrm{i}\mu^2$ as $x \to \mathrm{i}$.
  - Repair: `Papers.arxiv_2307_10508.tendsto_sub_I_pow_five_mul_outerCoeff2` proves convergence
    to $\mathrm{i}/4 - 5\mu/2 - 6\mathrm{i}\mu^2$.

#### 1.2 Eq. `(11)` (, `main.tex`, lines 217–219) — Advection factor $U$ instead of $\bar{U}$ in the rescaled PDE

- **Source text**: Under the inner change of coordinates $\xi = (x - \mathrm{i})/t^{1/2}$ and
  $u = t^{-1/2}\bar{U}(\xi, t)$, Burgers' equation is printed as
  $$t\frac{\partial \bar{U}}{\partial t} - \frac{1}{2}\bar{U} - \frac{1}{2}\xi\frac{\partial \bar{U}}{\partial \xi} + U\frac{\partial \bar{U}}{\partial \xi} = \mu\frac{\partial^2 \bar{U}}{\partial \xi^2}.$$
- **Mathematical discrepancy and repair**: Substituting $u(x, t) = t^{-1/2}\bar{U}((x - \mathrm{i})/t^{1/2}, t)$
  into $\partial_t u + u \partial_x u = \mu \partial_{xx} u$ produces the nonlinear advection term
  $\bar{U}\,\partial_\xi \bar{U}$ rather than $U\,\partial_\xi \bar{U}$ (before taking the
  leading-order limit $\bar{U} \sim U(\xi)$ as $t \to 0^+$).
- **Lean verification (`Papers/arxiv_2307_10508/SingularityLocations.lean`, `Formulation.lean`)**:
  - Counterexample: `Papers.arxiv_2307_10508.not_source_literal_intermediate_pde` constructs the
    exact classical complex Burgers solution `outerFromInner Ubar` with
    $\bar{U}(\xi, t) = \frac{t}{t + 1}\xi$ on $\mathbb{C} \times (0, \infty)$ for $\mu = 1$ and
    proves that no time-independent function $U : \mathbb{C} \to \mathbb{C}$ satisfies the literal
    printed equation.
  - Repair: `Papers.arxiv_2307_10508.burgersResidualℂ_outerFromInner_eq` proves the exact
    transformed PDE identity with $\bar{U}\,\partial_\xi \bar{U}$.

#### 1.3 Eq. `(18)` (, `main.tex`, lines 293–295) — $\epsilon^2$ and $\epsilon^4$ coefficients in the rescaled series $V(z)$

- **Source text**: The algebraic power series $V(z) \sim \sum_{n=0}^{\infty} \epsilon^{2n} V_n(z)$
  is printed as
  $$V(z) \sim -\frac{\mathrm{i}}{2z} + \left(\frac{z - 2\mathrm{i}\mu}{2z^3}\right)\epsilon^2 + \left(\frac{3\mathrm{i}z^2 + 16\mu z - 36\mathrm{i}\mu^2}{6z^5}\right)\epsilon^4 + \ldots$$
- **Mathematical discrepancy and repair**: Solving the recurrence in Eq. `(17)` (,
  `main.tex` lines 288–291) starting from $V_0(z) = -\mathrm{i}/(2z)$ with $V_n(z) = o(|z|^{-1})$
  as $z \to -\mathrm{i}\infty$ gives homogeneous inverse-power terms
  $$V_1(z) = \frac{-1/4 - \mathrm{i}\mu}{z^3}, \qquad V_2(z) = \frac{\mathrm{i}/4 - 5\mu/2 - 6\mathrm{i}\mu^2}{z^5},$$
  consistent with the outer-inner matching expansion in Eq. `(12)`.
- **Lean verification (`Papers/arxiv_2307_10508/StokesAnalysis.lean`)**:
  - Counterexamples: `Papers.arxiv_2307_10508.not_vTerm_one_eq_source_literal` and
    `Papers.arxiv_2307_10508.not_vTerm_two_eq_source_literal` prove that the printed $\epsilon^2$
    and $\epsilon^4$ expressions disagree with `vTerm` and fail the recurrence in Eq. `(17)`
    (`V.recur`).
  - Repair: `Papers.arxiv_2307_10508.vTerm_one` and `Papers.arxiv_2307_10508.vTerm_two`
    establish the exact series terms.

#### 1.4 Eq. `(21)` (, `main.tex`, line 309) — Omitted prefactor $G$ in the $\mathcal{O}(V_n)$ prefactor ODE

- **Source text**: Matching at $\mathcal{O}(V_n)$ for the late-order ansatz
  $V_n(z) \sim G(z)\Gamma(n + \gamma)/\chi(z)^{n + \gamma}$ is printed as
  $$z\frac{\mathrm{d}G}{\mathrm{d}z} + G = \frac{\mathrm{i}}{z}\frac{\mathrm{d}\chi}{\mathrm{d}z} + 4\mu\frac{\mathrm{d}\chi}{\mathrm{d}z}\frac{\mathrm{d}G}{\mathrm{d}z} + 2\mu G\frac{\mathrm{d}^2\chi}{\mathrm{d}z^2}.$$
- **Mathematical discrepancy and repair**: The first term on the right-hand side comes from
  $2 V_0 V_n'$ with $V_0 = -\mathrm{i}/(2z)$ and therefore carries a factor of $G$:
  $$z\frac{\mathrm{d}G}{\mathrm{d}z} + G = \frac{\mathrm{i}}{z} G \frac{\mathrm{d}\chi}{\mathrm{d}z} + 4\mu\frac{\mathrm{d}\chi}{\mathrm{d}z}\frac{\mathrm{d}G}{\mathrm{d}z} + 2\mu G\frac{\mathrm{d}^2\chi}{\mathrm{d}z^2}.$$
  With this factor restored, $G(z) = \Lambda z^{-\mathrm{i}/(2\mu)}$ satisfies the equation for
  every constant $\Lambda \in \mathbb{C}$.
- **Lean verification (`Papers/arxiv_2307_10508/StokesAnalysis.lean`)**:
  - Counterexample: `Papers.arxiv_2307_10508.not_stokesPrefactor_ode_source_literal` refutes the
    literal printed equation at $\Lambda = 2, \mu = 1, z = 1$.
  - Repair: `Papers.arxiv_2307_10508.stokesPrefactor_ode` proves the repaired ODE on
    `Complex.slitPlane` for all $\Lambda \in \mathbb{C}$ and $\mu \neq 0$.

#### 1.5 Eq. `(34)` (unlabelled display, `main.tex`, lines 397–399) — Unscaled variable $\theta$ instead of $\vartheta$ in the local Stokes-multiplier derivative

- **Source text**: Setting $\theta = \epsilon\vartheta$ near $\theta = 0$, the local equation for
  $\mathrm{d}\mathcal{S}/\mathrm{d}\vartheta$ is printed as
  $$\frac{\mathrm{d}\mathcal{S}}{\mathrm{d}\vartheta} \sim \frac{\mathrm{i}\sqrt{2\pi r}}{\epsilon^{2\gamma}} \exp\left(-\frac{r\theta^2}{2}\right) \quad \mathrm{as} \quad \epsilon \to 0.$$
- **Mathematical discrepancy and repair**: Expanding $(r/\epsilon^2)(\mathrm{e}^{\mathrm{i}\theta} - 1 - \mathrm{i}\theta)$
  with $\theta = \epsilon\vartheta$ gives $-r\vartheta^2/2 + \mathcal{O}(\epsilon\vartheta^3)$, so the
  Gaussian exponent is $-r\vartheta^2/2$ (matching the integrated form in Eq. `(35)` on line 402).
- **Lean verification (`Papers/arxiv_2307_10508/StokesAnalysis.lean`)**:
  - Counterexample: `Papers.arxiv_2307_10508.not_tendsto_stokesMultiplier_local_source_literal`
    proves that for every $r > 0$ and $\vartheta \neq 0$, replacing $\vartheta$ by $\epsilon\vartheta$
    in the exponent fails to converge to $\mathrm{i}\sqrt{2\pi r}\exp(-r\vartheta^2/2)$ as
    $\epsilon \to 0^+$.
  - Repair: `Papers.arxiv_2307_10508.tendsto_stokesMultiplier_local_deriv` proves convergence to
    $\mathrm{i}\sqrt{2\pi r}\exp(-r\vartheta^2/2)$.

#### 1.6 Eq. `(44)` (, `main.tex`, lines 456–459) — Missing exponent $n$ on $K_1$ in the WKB prefactor recurrence

- **Source text**: For $n > 1$, the WKB dominant-balance solution $U_n \sim K_n \xi^{1 - n(1 + \mathrm{i}/(2\mu))}$
  is printed with $K_n = (-1)^{n+1} K_1$.
- **Mathematical discrepancy and repair**: Dominant balance in Eq. `(42)` (, line
  449) requires $(n - 1) K_n + \sum_{j=1}^{n-1} K_j K_{n-j} = 0$, whose solution for $n \ge 1$ is
  $K_n = (-1)^{n+1} K_1^n$.
- **Lean verification (`Papers/arxiv_2307_10508/Transseries.lean`)**:
  - Counterexample: `Papers.arxiv_2307_10508.not_wkbPrefactorLiteral_dominant_balance` refutes
    $K_n = (-1)^{n+1} K_1$ at $n = 2, K_1 = 2$.
  - Repair: `Papers.arxiv_2307_10508.wkbPrefactor_dominant_balance` proves the dominant-balance
    identity for $K_n = (-1)^{n+1} K_1^n$ for all $K_1 \in \mathbb{C}$ and $n \ge 2$.

#### 1.7 Eq. `(61)` (, `main.tex`, line 537) — Index $k$ instead of $k + 1$ in $-\tau\,\mathrm{d}A_{k+1}/\mathrm{d}\tau$

- **Source text**: For $k \ge 1$, the transasymptotic ODE for $A_{k+1}(\tau)$ is printed as
  $$A_{k+1} - 2\mu(2k - 1) A_k - \sum_{m=0}^{k+1} A_m A_{k+1-m} - \tau\frac{\mathrm{d}A_k}{\mathrm{d}\tau} - (\mathrm{i} + 2\mu)\tau\frac{\mathrm{d}A_k}{\mathrm{d}\tau} = 0.$$
- **Mathematical discrepancy and repair**: Collecting powers of $\xi^{-2k}$ in Eq. `(57)` via Eq. `(58)` pairs $-\tau\,\mathrm{d}A_{k+1}/\mathrm{d}\tau$
  with $-(\mathrm{i} + 2\mu)\tau\,\mathrm{d}A_k/\mathrm{d}\tau$.
- **Lean verification (`Papers/arxiv_2307_10508/Transseries.lean`)**:
  - Counterexample: `Papers.arxiv_2307_10508.not_resumA2_ode_source_literal` proves that the
    literal printed equation fails for $(A_0, A_1, A_2)$ at $k = 1, \mu = 1, \tau = 1$.
  - Repair: `Papers.arxiv_2307_10508.resumA2_ode` proves the repaired $k = 1$ ODE with
    $-\tau\,\mathrm{d}A_2/\mathrm{d}\tau$.

#### 1.8 Eq. `(66)` (unlabelled display before Eq. `(67)`, , `main.tex`, lines 558–560) — Leading constant in the small-$\tau$ expansion of $A_1(\tau)$

- **Source text**: The small-$\tau$ matching condition $A_1(\tau) \sim a_1^{(0)} + \tau a_1^{(1)} + \mathcal{O}(\tau^2)$
  is printed as
  $$A_1(\tau) \sim 1 + \left(\frac{\mathrm{i}}{2} + \frac{1}{8\mu}\right)\tau \quad \mathrm{as} \quad \tau \to 0.$$
- **Mathematical discrepancy and repair**: From Eq. `(48)` and Eq. `(51)`, $a_1^{(0)} = -\mathrm{i}/2$ (whereas $a_0^{(1)} = 1$), so
  $A_1(\tau) \sim -\mathrm{i}/2 + (\mathrm{i}/2 + 1/(8\mu))\tau$, matching Eq. `(67)` at $\tau = 0$.
- **Lean verification (`Papers/arxiv_2307_10508/Transseries.lean`)**:
  - Counterexamples: `Papers.arxiv_2307_10508.not_resumA1_zero_eq_one` and
    `Papers.arxiv_2307_10508.not_resumA1_sub_source_literal_tendsto_zero` prove $A_1(0) \neq 1$
    and refute $A_1(\tau) - (1 + (\mathrm{i}/2 + 1/(8\mu))\tau) \to 0$ as $\tau \to 0$.
  - Repair: `Papers.arxiv_2307_10508.resumA1_zero` and
    `Papers.arxiv_2307_10508.resumA1_sub_taylor2_isBigO` establish the $-\mathrm{i}/2$ expansion.

#### 1.9 Eq. `(68)` (, `main.tex`, lines 566–568) — Denominator factor $(1 + \tau^3)$ instead of $(1 + \tau)^3$ in $A_2(\tau)$

- **Source text**: The closed-form solution for $A_2(\tau)$ is printed with prefactor
  $-\frac{1}{128\mu^2(1 + \tau^3)}$.
- **Mathematical discrepancy and repair**: Solving the repaired $k = 1$ ODE for $A_2(\tau)$ with
  initial value $A_2(0) = a_2^{(0)} = -1/4 - \mathrm{i}\mu$ yields denominator $128\mu^2(1 + \tau)^3$
  (with a triple pole at $\tau = -1$ matching $A_0$ and $A_1$).
- **Lean verification (`Papers/arxiv_2307_10508/Transseries.lean`)**:
  - Counterexamples: `Papers.arxiv_2307_10508.resumA2Literal_one_one_ne_resumA2` and
    `Papers.arxiv_2307_10508.not_resumA2Literal_ode` prove that the $(1 + \tau^3)$ formula
    differs from $A_2$ and fails the repaired $k = 1$ ODE at $\mu = 1, \tau = 1$.
  - Repair: `Papers.arxiv_2307_10508.resumA2_ode` proves that $(1 + \tau)^3$ solves the ODE and
    matches the small-$\tau$ Taylor expansion through $\mathcal{O}(\tau^2)$.

#### 1.10 Eq. `(90)` (, `main.tex`, lines 675–677) — Spurious constant offset $-6\mu\pi\mathrm{i} + 4\mu\log 2$ in the zero-location inversion formula

- **Source text**: Inverting Eq. `(87)` (, `main.tex` lines 661–663) in terms of
  $r_{\mathrm{z}} = \log(2\sigma) + (2M - 1/2)\pi\mathrm{i}$ is printed as
  $$\xi^2 \sim 4\mu r_{\mathrm{z}} - 2(\alpha - 2)\mu\log(4\mu r_{\mathrm{z}}) - 6\mu\pi\mathrm{i} + 4\mu\log 2 \quad \mathrm{as} \quad |\xi| \to \infty.$$
- **Mathematical discrepancy and repair**: Because $r_{\mathrm{z}} = \log\sigma + 2M\pi\mathrm{i} - \log(\mathrm{i}/2)$
  already incorporates $\log(\tau_1) = \log(\mathrm{i}/2) = \frac{\pi\mathrm{i}}{2} - \log 2$, substituting
  $\xi^2 = 4\mu r_{\mathrm{z}} - 2(\alpha - 2)\mu\log(4\mu r_{\mathrm{z}}) + c_2$ into Eq. `(87)` gives
  $c_2 = 0$. Including $-6\mu\pi\mathrm{i} + 4\mu\log 2$ leaves a nonzero constant residual
  $\frac{3}{2}\pi\mathrm{i} - \log 2$ in Eq. `(87)`.
- **Lean verification (`Papers/arxiv_2307_10508/LeadingSingularityAsymptotics.lean`)**:
  - Counterexamples: `Papers.arxiv_2307_10508.tendsto_zeroLogResidual_zeroXiSqLiteral` and
    `Papers.arxiv_2307_10508.not_tendsto_zeroLogResidual_zeroXiSqLiteral_zero` prove that
    substituting `zeroXiSqLiteral` into the logarithmic residual yields the nonzero limit
    $\frac{3}{2}\pi\mathrm{i} - \log 2$ as $M \to +\infty$ for any $\mu > 0$.
  - Repair: `Papers.arxiv_2307_10508.zeroXiSqAsymp` ($\xi^2 \sim 4\mu r_{\mathrm{z}} - 2(\alpha - 2)\mu\log(4\mu r_{\mathrm{z}})$)
    drives the logarithmic residual to $0$ (`exists_norm_zeroLogResidual_le`) and matches the
    exact parabolic cylinder zeros (`RoucheLocalization.lean`).

---

### 2. Prose Sector-Interval Notes

In two prose passages of `main.tex` summarizing Figure 2
(`Fig_Stokes.pdf`, ), the angular intervals of Sectors ② and ① are
written with typographical endpoint slips:

- **`main.tex` line 418**: Sectors ② and ④ (`\ding{173}` and `\ding{175}`) are described as
  $\arg(\xi) \in (0, \pi/2)$ or $(3\pi/4, \pi)$; as stated on lines 355, 357, and 506 and shown in
  Figure 2, Sector ② is $\arg(\xi) \in (0, \pi/4)$ (bounded above by the anti-Stokes ray
  $\arg(\xi) = \pi/4$).
- **`main.tex` line 506**: Sector ① is described as $\arg(\xi) \in (-\pi, \pi)$; as shown in
  Figure 2 (`Fig_Stokes.pdf`) and stated on line 441 ($\arg(\xi) \in (-3\pi/4, -\pi/4)$ for the
  Stokes-free sector), Sector ① is the lower half-plane $\arg(\xi) \in (-\pi, 0)$ (or
  $\arg(\xi) \in (-5\pi/4, 0)$ on the extended sheet).

## Source & Attribution

- **Title**: *Locating complex singularities of Burgers' equation using exponential asymptotics and transseries*
- **Author(s)**: Christopher J. Lustri, Ines Aniceto, Daniel J. VandenHeuvel, Scott W. McCue
- **Copyright**: Copyright © 2023 Christopher J. Lustri, Ines Aniceto, Daniel J. VandenHeuvel, Scott W. McCue (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.10508 (`arXiv:2307.10508v1`); DOI: https://doi.org/10.1098/rspa.2023.0516; Proceedings of the Royal Society A
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

- **Axioms and namespace isolation**: Every declaration in `Papers/arxiv_2307_10508/` is scoped inside
  `namespace Papers.arxiv_2307_10508` and proved **under standard Lean axioms** (`propext`,
  `Classical.choice`, `Quot.sound`), with zero custom `axiom` declarations, zero `sorry`, and zero
  external megatheorem axioms.
- **Analytical derivations and rigorous Rouché localization**: The source preprint uses formal
  matched-asymptotic-expansion and transasymptotic-summation steps (such as optimal-truncation
  ansatzes and exchanging summation order in divergent transseries) to derive the asymptotic pole
  and zero locations of the inner ODE solution $U(\xi)$. In Lean, we formalize:
  1. Every algebraic, differential, recurrence, Stokes-jump, inner-outer $\Lambda$-matching,
     transseries, resummation, and logarithmic-inversion theorem across Sections 1–7 and Appendices
     A–B of `main.tex` with explicit analytic hypotheses.
  2. Unconditional rigorous existence, uniqueness, sector localization, radial interlacing, and
     small-time PDE singularity propagation for the exact parabolic cylinder solution
     `exactInnerSol μ` of Eqs. `(2)–(3)` (`eq.z0ODE`–`eq.farfield`) via Rouché's theorem
     (`TauCeti.rouche`) and parabolic cylinder connection/asymptotic expansions
     (`PaperLib.Analysis.SpecialFunctions.ParabolicCylinder`).
- **Numerical figures**: Numerical root-finding plots and graphical comparisons across the paper
  (`Figure 1` in §2.3, `Figure 3` in §3.2, `Figures 4–5` in §7, and `Figure 6` in Appendix B of
  `main.tex`; `Figure 2` maps the Stokes/anti-Stokes sector geometry formalized in
  `StokesAnalysis.lean`) are illustrative numerical experiments rather than mathematical theorems;
  the qualitative phenomena illustrated in those figures (pole-zero pairing, radial interlacing,
  sector confinement, and $\mathcal{O}(t^{-1/2})$ PDE singularity propagation) are proved
  rigorously in `SingularityLocations.lean` and `LambdaCalculation.lean`.
- **Formalization notes**: Ten typographical/algebraic discrepancies in `main.tex`
  are shown not to hold as stated via compiling Lean counterexamples and repaired in the formalization; see
  `## Formalization Notes` and `## Source Discrepancies` below.

## Module Map

| Module | Source Sections | Summary of Formalized Content |
|:--- |:--- |:--- |
| `Papers/arxiv_2307_10508/` | All | Root module re-exporting all 10 formalization modules in `Papers.arxiv_2307_10508`. |
| `Papers/arxiv_2307_10508/Formulation.lean` | §§1–2.2, §4.1 | Complexified Burgers PDE (`burgersResidualℂ`, `IsClassicalBurgersℂOn`), rational IC $(1 + x^2)^{-1}$, 3-term outer expansion `uApprox2`, similarity coordinates `innerXi` / `outerFromInner`, equivalence between `IsInnerODESolOn` and `IsInnerRiccatiSolOn`, 3-term inner matching `innerMatching3`, and Note 1 counterexample. |
| `Papers/arxiv_2307_10508/ExactSolution.lean` | §2.3 | Exact parabolic cylinder ratio `exactInnerSol` (Eq. `(13)`, `eq:exactsoln`), simple zeros/poles, satisfaction of `IsInnerRiccatiSolOn` / `IsInnerODESolOn` / `IsClassicalBurgersℂOn`, 3-term far-field asymptotic, exact Stokes multiplier `exactLambda` and `exactSigma`, and order-$N$ upper/lower Stokes expansions. |
| `Papers/arxiv_2307_10508/StokesAnalysis.lean` | §§3.1–3.4 | Rescaled ODE `rescaledInnerODEResidual`, algebraic series `vSeriesCoeff` / `vTerm`, late-order ansatz (`stokesSingulant`, `stokesPrefactor`, `lateOrderGammaExp`), Stokes & anti-Stokes curves, local Gaussian jump integral `integral_stokesJump_gaussian`, $\epsilon$-cancellation in $U_{\mathrm{exp}}$, and Formalization notes 3–5 counterexamples. |
| `Papers/arxiv_2307_10508/LambdaCalculation.lean` | Appendix B | Inner-outer pole rescaling `innerHatV` (Eq. `(98)`, `eq.Vinn`), series recurrence `vHatGenTerm_recur`, unique determination $\hat{V}_0 = -\mathrm{i}/(4\sqrt{\mu})$ (`vHat0_factorial_growth_iff`), unconditional proof of the Appendix B matching limit `tendsto_vHatCoeff_mul_div_Gamma_eq_exactLambda` (Eq. `(101)`, `eq.Vcomp`), and consecutive-ratio asymptotic `tendsto_vHatCoeff_ratio` (Eq. `(102)`). |
| `Papers/arxiv_2307_10508/Transseries.lean` | §§4.1–4.2 | Multi-instanton transseries hierarchy `IsTransseriesHierarchyOn`, WKB dominant balance (`wkbPrefactor_dominant_balance`), two-index transseries coefficients `transCoeff`, transasymptotic resummations `resumA0`, `resumA1`, `resumA2`, $\mathcal{O}(\Vert\xi\Vert^{-2})$ Riccati residual bound, and Formalization notes 6–9 counterexamples. |
| `Papers/arxiv_2307_10508/TransasymptoticTauSeries.lean` | §§5.1, 6.1 | Simple-pole and simple-zero $\tau$-series corrections (`poleTau1`, `poleTau2`, `zeroTau1`, `zeroTau2`), Laurent/Taylor matching characterizations, and exact agreement with parabolic cylinder Stokes coefficients. |
| `Papers/arxiv_2307_10508/TransasymptoticInversion.lean` | §§5.2, 6.2 | Quadrant-1 and Quadrant-2 index parameters (`poleParam`, `poleParamQ2`, `zeroParam`, `zeroParamQ2`), $\xi^2$-inversions (`poleXiSqAsymp`, `zeroXiSqAsymp`), exponential-phase bridges, and quantitative sectorial residual bounds (`exists_norm_poleLogResidual_le`, `exists_norm_zeroLogResidual_le`). |
| `Papers/arxiv_2307_10508/LeadingSingularityAsymptotics.lean` | §§5.2, 6.2 | Leading-order $\pm\sqrt{8\mu\mathrm{i}M\pi}$ anti-Stokes ray asymptotics (`tendsto_poleXiAsympQ1_sub_leading`, `tendsto_poleXiAsympQ2_sub_leading`, `tendsto_zeroXiAsympQ1_sub_leading`, `tendsto_zeroXiAsympQ2_sub_leading`) and Note 10 counterexample. |
| `Papers/arxiv_2307_10508/RoucheLocalization.lean` | §§5–6 | Rouché existence, uniqueness, and $|M|^{-1}$-ball localization of exact simple poles (`exactPoleQ1`, `exactPoleQ2`) and simple zeros (`exactZeroQ1`, `exactZeroQ2`) of `exactInnerSol μ`, plus asymptotic convergence to `leadingSingularityLoc` and interlacing difference limits. |
| `Papers/arxiv_2307_10508/SingularityLocations.lean` | §§2, 6–7 | Parameter offsets (`zeroParam_sub_poleParam`), Quadrant-1/2 radial interlacing and sector separation (`eventually_norm_exactPoleQ1_interlacing`, `eventually_exactPoleQ1_mem_sector3`, `eventually_exactZeroQ1_mem_sector2`), far-field pole-freeness (`exists_smallTime_burgers_pole_free_halfPlane`), $\mathcal{O}(t^{-1/2})$ PDE singularity trajectories (`isBigO_deriv_pdeSingularityPath`, `tendsto_sub_mul_outerFromInner_exactInnerSol_pole`), and Note 2 counterexample. |

### Supporting Library Modules

- `PaperLib/Analysis/SpecialFunctions/ParabolicCylinder/{Basic,Integral,Asymptotics}.lean`
  (with 1-to-1 blueprint fragments in `PaperLib/Analysis/SpecialFunctions/ParabolicCylinder/`):
  defines Whittaker's parabolic cylinder function $U(a, z)$ (`Complex.parabolicCylinderU`) via
  confluent hypergeometric functions, proves entireness, Weber's ODE, Wronskians, connection
  formulas, half-line $(0, \infty)$ and rotated-ray ($|\varphi| < \pi/4$) Laplace–Gaussian integral
  representations, and sectorial Poincaré/Stokes asymptotic expansions.

## Key Theorem Correspondence

| Source Reference (`main.tex`) | Lean Declaration(s) in `Papers.arxiv_2307_10508` |
|:--- |:--- |
| Eqs. `(2)–(3)` (`eq.z0ODE`, `eq.farfield`) | `IsInnerODESolOn`, `IsInnerRiccatiSolOn`, `isInnerODESolOn_of_isInnerRiccatiSolOn`, `isInnerRiccatiSolOn_of_isInnerODESolOn` |
| Eqs. `(7)–(9)` (`e:IC`, `eq.smalltimeseries`, `eq:innerofouter`) | `burgersIC`, `outerCoeff0`, `outerCoeff1`, `outerCoeff2`, `uApprox2`, `isBigO_burgersResidualℂ_uApprox2`, `tendsto_sub_I_pow_five_mul_outerCoeff2` |
| Eqs. `(10)–(12)` (`eq.innervariables`, `e.intermediate`, `eq:3termfarfield`) | `innerXi`, `outerFromInner`, `burgersResidualℂ_outerFromInner_eq`, `innerMatching3`, `tendsto_sqrt_mul_uApprox2_nhdsGT` |
| Eq. `(13)` (`eq:exactsoln`) | `exactInnerSol`, `isInnerRiccatiSolOn_exactInnerSol`, `isInnerODESolOn_exactInnerSol`, `isClassicalBurgersℂOn_exactInnerSol`, `isBigO_exactInnerSol_sub_innerMatching3` |
| Eqs. `(14)–(18)` (`eq.zeODE`–`eq.powerseries`) | `outerRescaledU`, `rescaledInnerODEResidual`, `vSeriesCoeff`, `vTerm`, `vTerm_one`, `vTerm_two` |
| Eqs. `(19)–(23)` (`e:lateorder_intro`–`eq.VLOT2`) | `stokesSingulant`, `stokesPrefactor`, `lateOrderGammaExp`, `vLateOrderTerm`, `stokesSingulant_ode`, `stokesPrefactor_ode`, `vLateOrderTerm_eq_of_re_pos` |
| Eqs. `(24)–(25)` (`e:Stokes_def`, `eq.antistokes`) | `IsStokesCurveAt`, `IsAntiStokesCurveAt` |
| Eqs. `(26)–(38)` (`eq.VserN`–`eq.Uexp`) | `optimalTruncN`, `tendsto_stokesMultiplier_local_deriv`, `integral_stokesJump_gaussian`, `outerRescaledU_exp_eq` |
| Eqs. `(39)–(53)` (`eq.z2ODE`–`eq.a02`) | `IsTransseriesHierarchyOn`, `riccatiResidual_transseriesPartialSum`, `wkbPrefactor_dominant_balance`, `transTau`, `transCoeff`, `transDoublePartialSum` |
| Eqs. `(54)–(69)` (`eq.transseries2`–`eq.Fs`) | `resumA0`, `resumA1`, `resumA2`, `resumA0_ode`, `resumA1_ode`, `resumA2_ode`, `transasymptoticApprox2`, `isBigO_riccatiResidual_transasymptoticApprox2` |
| Eqs. `(71)–(77)` (`eq.Fs0`–`e.tau2`) | `poleTau1`, `poleTau2`, `poleTau1_eq_denomExpCoeff_sub_algCoeff`, `tendsto_resumA1_pole_cancel_iff`, `tendsto_resumA2_pole_cancel_iff` |
| Eqs. `(80)–(84)` (`eq.poleleading`–`e:poleloc`) | `poleParam`, `poleParamQ2`, `poleXiSqAsymp`, `poleXiAsympQ1`, `poleXiAsympQ2`, `exists_norm_poleLogResidual_le`, `tendsto_poleXiAsympQ1_sub_leading`, `tendsto_poleXiAsympQ2_sub_leading` |
| Eqs. `(85)–(90)` (`eq.tauzer`–`e:zeroloc`) | `zeroTau1`, `zeroTau2`, `zeroParam`, `zeroParamQ2`, `zeroXiSqAsymp`, `zeroXiAsympQ1`, `zeroXiAsympQ2`, `exists_norm_zeroLogResidual_le`, `tendsto_zeroXiAsympQ1_sub_leading`, `tendsto_zeroXiAsympQ2_sub_leading` |
| Exact Rouché pole & zero localization (§§5–7) | `existsUnique_exactInnerDenom_eq_zero_Q1`, `existsUnique_exactInnerDenom_eq_zero_Q2`, `existsUnique_exactInnerNum_eq_zero_Q1`, `existsUnique_exactInnerNum_eq_zero_Q2`, `exactPoleQ1`, `exactPoleQ2`, `exactZeroQ1`, `exactZeroQ2` |
| Pole-zero interlacing, sectors & PDE trajectories (§§2, 7) | `zeroParam_sub_poleParam`, `eventually_norm_exactPoleQ1_interlacing`, `eventually_exactPoleQ1_mem_sector3`, `eventually_exactZeroQ1_mem_sector2`, `exists_smallTime_burgers_pole_free_halfPlane`, `pdeSingularityPath`, `isBigO_deriv_pdeSingularityPath`, `tendsto_sub_mul_outerFromInner_exactInnerSol_pole`, `eventually_burgers_pole_Q1`, `eventually_burgers_zero_Q1` |
| Eqs. `(98)–(102)` (`eq.Vinn`–`eq.Vcomp`, Appendix B) | `innerHatV`, `rescaledInnerODEResidual_innerHatV_eq`, `vHatGenTerm_recur`, `vHat0_factorial_growth_iff`, `tendsto_vHatCoeff_mul_div_Gamma_eq_exactLambda`, `tendsto_vHatCoeff_ratio` |
