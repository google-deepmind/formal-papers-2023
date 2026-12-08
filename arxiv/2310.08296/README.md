# Construction of Integrable Generalised Travelling Wave Models and Analytical Solutions Using Lie Symmetries (`arXiv:2310.08296v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2310.08296v2`, *Construction of integrable generalised travelling
wave models and analytical solutions using Lie symmetries*, by Johannes G. Borgqvist, Fredrik
Ohlsson, Xingjian Zhou, and Ruth E. Baker.

## Formalization Notes

The notes below record minor statement discrepancies and typographical expressions encountered while
formalizing `arXiv:2310.08296v2` (*Construction of integrable generalised travelling wave models and
analytical solutions using Lie symmetries*, by Johannes G. Borgqvist, Fredrik Ohlsson, Xingjian
Zhou, and Ruth E. Baker; source file
`2023_Borgqvist_Ohlsson_Zhou_Baker_travelling_wave_arXiv_version.tex`), together with the
corresponding Lean 4 counterexamples and amended theorems.

---

### 1. Corollary 2 (`thm:travelling_wave`, Eq. `eq:limit_TW`, lines 288–295): Positivity of the Integration Constant $\Upsilon > 0$ for the $z \to +\infty$ Limit

#### Source statement (`arXiv:2310.08296v2`, lines 288–295)

In Theorem 1 (`thm:analytical_solution`, lines 267–280), the analytical solution family is given by
$$u(z) = \left(\frac{1}{(K\omega)^{1/(Kp)}}\right)
  \left(\frac{1}{(1 + \Upsilon \exp(pz))^{1/(Kp)}}\right),$$
where $\Upsilon \in \mathbb{R}$ is an arbitrary integration constant. Corollary 2
(`thm:travelling_wave`, lines 288–295) states that if the parameters $K, p$ as well as the root
$\omega$ are positive, then the analytical solutions satisfy
$$\lim_{z \to -\infty} u(z) = \frac{1}{(K\omega)^{1/(Kp)}}, \qquad
  \lim_{z \to \infty} u(z) = 0.$$

#### Mathematical note

While the left-hand limit $\lim_{z \to -\infty} u(z) = (K\omega)^{-1/(Kp)}$ holds for every real
integration constant $\Upsilon \in \mathbb{R}$ when $K, p, \omega > 0$ (since $\exp(pz) \to 0$ as
$z \to -\infty$), the right-hand limit $\lim_{z \to +\infty} u(z) = 0$ and global positivity of the
denominator $1 + \Upsilon \exp(pz)$ on $\mathbb{R}$ require $\Upsilon > 0$:

* When $\Upsilon = 0$, $u(z) = (K\omega)^{-1/(Kp)} > 0$ is a constant global solution of the ODE, so
  $\lim_{z \to +\infty} u(z) = (K\omega)^{-1/(Kp)} \neq 0$.
* When $\Upsilon < 0$ (which also arises after applying the generalised symmetry transformation
  $\Gamma_\epsilon^G : \Upsilon \mapsto \Upsilon - p K \epsilon$ of Eq. `eq:Gamma_G_param` with
  $\epsilon > \Upsilon / (p K)$), the denominator $1 + \Upsilon \exp(pz)$ vanishes at
  $z_0 = \frac{1}{p}\ln(-1/\Upsilon)$ and the solution exceeds $(K\omega)^{-1/(Kp)}$ on
  $(-\infty, z_0)$, diverging to $+\infty$ as $z \to z_0^-$.

#### Lean 4 counterexamples and amended statements (`Papers/arxiv-2310.08296/AnalyticalSolutionProperties.lean`)

* **Unconditional $z \to -\infty$ limit for arbitrary $\Upsilon \in \mathbb{R}$**:
  `Papers.arxiv_2310_08296.tendsto_analyticalSolution_atBot`
* **Amended $z \to +\infty$ limit and global monotonicity for $\Upsilon > 0$**:
  `Papers.arxiv_2310_08296.tendsto_analyticalSolution_atTop`,
  `Papers.arxiv_2310_08296.analyticalSolution_lt_carryingCapacity`,
  `Papers.arxiv_2310_08296.strictAnti_analyticalSolution`
* **Counterexamples and finite-point blowup for $\Upsilon = 0$ and $\Upsilon < 0$**:
  `Papers.arxiv_2310_08296.analyticalSolution_zero_upsilon_eq_carryingCapacity`,
  `Papers.arxiv_2310_08296.not_tendsto_analyticalSolution_zero_upsilon_atTop`,
  `Papers.arxiv_2310_08296.exists_singularity_of_upsilon_neg`,
  `Papers.arxiv_2310_08296.tendsto_analyticalSolution_atTop_nhdsWithin_of_upsilon_neg`

---

### 2. Theorem 1 (`thm:analytical_solution`, lines 267–280) & Section 3.2.1 (`eq:roots_RD`, lines 316–320): Positivity Condition $K\omega > 0$

#### Source statement (`arXiv:2310.08296v2`, lines 267–280 and 316–320)

Theorem 1 states that whenever $\omega \neq 0$ solves $0 = F_{zG}(\omega) - (Kp + 1)\omega^2$,
the analytical solution formula
$$u(z) = \left(\frac{1}{(K\omega)^{1/(Kp)}}\right)
  \left(\frac{1}{(1 + \Upsilon \exp(pz))^{1/(Kp)}}\right)$$
solves the autonomous ODE class. In Section 3.2.1 (`eq:roots_RD`, lines 316–320), for
$F_{zG}(r_1) = a > 0$ with $K, p > 0$, both signs $\omega = \pm\sqrt{a / (Kp + 1)}$ are listed as
defining analytical solutions via this formula.

#### Mathematical note

In real arithmetic, the fractional power $(K\omega)^{-1/(Kp)}$ requires $K\omega > 0$ (and the
denominator factor requires $1 + \Upsilon\exp(pz) > 0$). When $K > 0$ and $\omega < 0$ (for
example, the negative root $\omega_- = -\sqrt{a / (Kp + 1)}$ in Section 3.2.1), one has
$K\omega < 0$: for non-integer exponents such as $1/(Kp) = 1/2$, no real $y$ solves
$y^{Kp} = 1 / (K\omega)$, while for even integer exponents such as $1/(Kp) = 2$ (e.g., $K = 1$,
$p = 1/2$, $F_{zG}(r) = -(3/2)r$, $\omega = -1$, $\Upsilon = 2 > 0$), the real power formula
produces a globally smooth positive function $u(z) = (1 + 2\exp(z/2))^{-2} > 0$ on $\mathbb{R}$
whose first-order invariant $r_1(u(0), u'(0)) = 1 = -\omega \neq \omega$ fails the ODE at $z = 0$.

#### Lean 4 counterexamples and amended statements (`AnalyticalSolutions.lean`, `AnalyticalSolutionProperties.lean` & `FisherKPPModels.lean`)

* **Amended Theorem 1 and reaction-diffusion ODE theorems under $K\omega > 0$**
  (`Papers/arxiv-2310.08296/AnalyticalSolutions.lean`,
  `Papers/arxiv-2310.08296/FisherKPPModels.lean`):
  `Papers.arxiv_2310_08296.satisfiesAutonomousClassAt_analyticalSolution`,
  `Papers.arxiv_2310_08296.rdPositiveRoot_solves_rd_ode`,
  `Papers.arxiv_2310_08296.rdPositiveRoot_satisfiesAutonomousClass`
* **Counterexamples for $K\omega < 0$**
  (`Papers/arxiv-2310.08296/AnalyticalSolutionProperties.lean`,
  `Papers/arxiv-2310.08296/FisherKPPModels.lean`):
  `Papers.arxiv_2310_08296.not_satisfiesAutonomousClassAt_analyticalSolution_neg_omega`,
  `Papers.arxiv_2310_08296.not_exists_real_rpow_rdNegativeRoot`

---

### 3. Section 2.3 (Eqs. `eq:class_fibre` and `eq:nu`, lines 188–196): Integrating Factor $\nu$ in the Numerator of the Fibre-Preserving ODE Class

#### Source statement (`arXiv:2310.08296v2`, Section 2.3, lines 188–196)

For a fibre-preserving generator $X_G = \xi(z)\partial_z + f(z)u\partial_u$, Eq. `eq:class_fibre`
(Eq. (16), line 188) writes the general invariant second-order ODE class as
$$u_{zz} + \xi^{-1}(\xi_z - 2f)u_x + \xi^{-2}(f^2 - \xi f_z)u = \frac{H(r, v)}{\nu \xi^2},
  \qquad \nu = \exp\left(\int \frac{f}{\xi}\right)$$
(with $u_x$ for $u_z$ on the left-hand side).

#### Mathematical note

For $X_G = -K\exp(pz)\partial_z + u\exp(pz)\partial_u$, one has $f(z) / \xi(z) = -1 / K$ and
$\nu(z) = \exp(-z / K)$. Acting with $X_G^{(2)}$ on the left-hand side multiplies it by
$f - 2\xi_z = (2Kp + 1)\exp(pz)$, which matches $X_G(\mu(z)) = \xi(z)\mu'(z)$ when
$\mu(z) = \nu(z) / \xi(z)^2 = \frac{\exp(-z / K)}{K^2\exp(2pz)}$, i.e., with $\nu(z)$ in the
numerator rather than the denominator. Placing $\nu(z)$ in the numerator restores exact
$X^{(2)}$-invariance for every $C^2$ fibre-preserving generator and bridges Eq. (16)
(`eq:class_fibre`) directly to Section 3.1 Eq. (21) (`eq:general_class_autonomous`, line 225) upon
substituting $H(r_2, v) = K^2 r_2^{2Kp + 1} F_{zG}(v)$, where all exponential factors cancel to
yield $u^{2Kp + 1} F_{zG}(v)$.

#### Lean 4 counterexample and amended statements (`Papers/arxiv-2310.08296/IntegrableClassClassification.lean`)

* **Repaired general $C^2$ and specialised fibre-preserving ODE class invariance and specialization to
  $w = F_{zG}(r_1)$**:
  `Papers.arxiv_2310_08296.prolongation2_fibrePreservingClass_general_onShell`,
  `Papers.arxiv_2310_08296.prolongation2_fibrePreservingClass_onShell`,
  `Papers.arxiv_2310_08296.fibrePreservingClassRHS_generalised`
* **Counterexample with $\nu$ in the denominator**:
  `Papers.arxiv_2310_08296.prolongation2_fibrePreservingClass_counterexample`

---

### 4. Figure 1(B) Caption (`fig:Fisher`, lines 707–712): Sign of $\epsilon = -0.05$ for the Plotted Curve

#### Source statement (`arXiv:2310.08296v2`, Supplementary Material Section 4.2, Figure 1, lines 707–712, caption line 710)

The caption of Figure 1(B) (line 710) states that the light green transformed curve depicts the
action of the generalised symmetry $\Gamma_\epsilon^G$ with $\epsilon = 0.05$ on the classical
Fisher–KPP front with $\Upsilon = 0.01$ ($p = 1/\sqrt{6}$, $K = \sqrt{3/2}$, $pK = 1/2$).

#### Mathematical note

Under $\Gamma_\epsilon^G : \Upsilon \mapsto \Upsilon - pK\epsilon$ (Eq. `eq:Gamma_G_param`),
$\epsilon = 0.05$ yields $\hat{\Upsilon} = 0.01 - 0.025 = -0.015 < 0$, which already exceeds the
carrying capacity $1$ at $z = 0$ ($u(0) = (200/197)^2 > 1$) and has a vertical singularity at
$z_0 = \sqrt{6}\ln(200/3) \approx 10.29 \in (0, 20)$. In the plotted Panel (B) of Figure 1, the
solid light green curve remains bounded in $(0, 1)$ on $[0, 20]$ and lies slightly below the dark
green untransformed curve ($u(0) = (200/207)^2 < (100/101)^2$), corresponding to $\epsilon = -0.05$
and $\hat{\Upsilon} = 0.01 + 0.025 = 0.035 = 7/200 > 0$.

#### Lean 4 verification (`Papers/arxiv-2310.08296/SymmetryAction.lean`)

* **Caption $\epsilon = 0.05$ ($\hat{\Upsilon} = -3/200$) exceeding $1$ and singularity in $(0, 20)$**:
  `Papers.arxiv_2310_08296.fisherKPP_generalisedParamAction_panelB`,
  `Papers.arxiv_2310_08296.fisherKPP_panelB_caption_at_zero_gt_one`,
  `Papers.arxiv_2310_08296.fisherKPP_panelB_caption_singularity`
* **Plotted Panel (B) $\epsilon = -0.05$ ($\hat{\Upsilon} = 7/200$) curve transformation and ordering**:
  `Papers.arxiv_2310_08296.fisherKPP_generalisedParamAction_panelB_plotted`,
  `Papers.arxiv_2310_08296.fisherKPP_generalisedSymmetry_panelB_plotted_curve`,
  `Papers.arxiv_2310_08296.fisherKPP_panelB_plotted_at_zero_order`

---

### 5. Section 3.2 Prose Remark (line 299): Growth Condition for Root Existence when $F_{zG}$ Is Continuous with $F_{zG}(0) > 0$

#### Source statement (`arXiv:2310.08296v2`, line 299)

Following Corollary 2, the text remarks that under $K, p > 0$, all continuous functions
$F_{zG} : \mathbb{R} \to \mathbb{R}$ satisfying $F_{zG}(0) > 0$ intersect the parabola
$(K p + 1)\omega^2$ at some positive $\omega \in \mathbb{R}_+$ and therefore admit analytical
travelling-wave solutions of the form of Eq. `eq:analytical_solution`.

#### Mathematical note

By the intermediate value theorem, a continuous function $F_{zG} : \mathbb{R} \to \mathbb{R}$ with
$F_{zG}(0) > 0$ intersects $(K p + 1)\omega^2$ for some $\omega > 0$ provided there exists at least
one $\omega_0 > 0$ such that $F_{zG}(\omega_0) \le (K p + 1)\omega_0^2$ (for example, whenever
$F_{zG}$ is bounded above on $[0, \infty)$, as in the constant reaction-diffusion profile
$F_{zG}(r_1) = a > 0$ of Section 3.2.1). Without an upper growth condition, a continuous function
such as $F_{zG}(\omega) = 1 + (K p + 1)\omega^2$ satisfies $F_{zG}(0) = 1 > 0$ while
$F_{zG}(\omega) - (K p + 1)\omega^2 = 1 \neq 0$ for all $\omega \in \mathbb{R}$.

#### Lean 4 counterexample and amended statements (`Papers/arxiv-2310.08296/AnalyticalSolutionProperties.lean`)

* **Amended intermediate-value existence theorems**:
  `Papers.arxiv_2310_08296.exists_pos_isParameterRoot_of_continuous_le`,
  `Papers.arxiv_2310_08296.exists_pos_isParameterRoot_of_continuous_bddAbove`
* **Counterexample without an upper growth bound**:
  `Papers.arxiv_2310_08296.not_exists_isParameterRoot_shiftedQuadratic`

---

### 6. Supplementary Material Section 3 (line 605): Integration-Constant Reparameterization $\Upsilon = K p \tilde{\Upsilon}$

#### Source statement (`arXiv:2310.08296v2`, Supplementary Material Section 3, Eqs. `eq:solution_1`–`eq:solution_2`, Eqs. (57)–(58), and line 605)

After integrating the canonical-coordinate ODE in Eqs. `eq:solution_1`–`eq:solution_2`
(Eqs. (57)–(58)),
$$r_2 = \left(\frac{1}{(K\omega)^{1/(Kp)}(Kp)^{1/(Kp)}}\right)
  \left(\frac{1}{(s_2 + \tilde{\Upsilon})^{1/(Kp)}}\right),$$
line 605 states that substituting $s_2(z) = \frac{1}{Kp}\exp(-pz)$ and
$r_2(z, u) = u\exp(z / K)$ yields Eq. `eq:analytical_solution` with
$\Upsilon = \tilde{\Upsilon} / (K p)$.

#### Mathematical note

Expanding the product $(K p)(s_2(z) + \tilde{\Upsilon})$ gives
$$(K p)\left(\frac{1}{K p}\exp(-p z) + \tilde{\Upsilon}\right)
  = \exp(-p z)\left(1 + (K p \tilde{\Upsilon})\exp(p z)\right),$$
so the transformed solution matches Eq. `eq:analytical_solution` with
$\Upsilon = K p \tilde{\Upsilon}$ rather than $\tilde{\Upsilon} / (K p)$ whenever $K p \neq \pm 1$
(for instance, in the Fisher–KPP specialization where $K p = 1/2$).

#### Lean 4 counterexample and amended statement (`Papers/arxiv-2310.08296/AnalyticalSolutions.lean`)

* **Exact canonical-coordinate transformation with $\Upsilon = K p \tilde{\Upsilon}$**:
  `Papers.arxiv_2310_08296.canonicalR2Solution_to_analyticalSolution`
* **Discrepancy for $\Upsilon = \tilde{\Upsilon} / (K p)$ when $K p \neq 1$**:
  `Papers.arxiv_2310_08296.canonicalR2Solution_paperReparam_ne`

---

### 7. Supplementary Material Section 1 (Eq. `eq:w_eq_new`, Eq. (45), line 515): Constant Term $-2p / K$ in the Characteristic Equation for $w$

#### Source statement (`arXiv:2310.08296v2`, Supplementary Material Section 1, Eqs. `eq:w_eq`–`eq:w_eq_new`, Eqs. (43)–(45), lines 505–516)

Substituting $\frac{u_z}{u} = v u^{Kp} - \frac{1}{K}$ (Eq. `eq:v_subs`, Eq. (44)) into the
characteristic ODE
$$\frac{\mathrm{d}u_{zz}}{\mathrm{d}u}
  = p^2 + p(2 + Kp)\frac{u_z}{u} + (2Kp + 1)\frac{u_{zz}}{u} \qquad (\text{Eq. \texttt{eq:w_eq}}, \text{ Eq. (43)})$$
is written in Eq. `eq:w_eq_new` (Eq. (45), line 515) as
$$\frac{\mathrm{d}u_{zz}}{\mathrm{d}u}
  = -\frac{2p^2}{K} + p v(2 + Kp)u^{Kp} + (2Kp + 1)\frac{u_{zz}}{u}.$$

#### Mathematical note

Combining the $u$-independent terms yields
$$p^2 - \frac{p(2 + Kp)}{K} = p^2 - \frac{2p}{K} - p^2 = -\frac{2p}{K},$$
with a first power of $p$ in the numerator rather than $p^2$. The resulting second-order
differential invariant $w$ in Eq. `eq:w_sol` (Eq. (46), line 519) is unaffected and satisfies
$X_G^{(2)}(w) = 0$ identically.

#### Lean 4 counterexample and verification (`Papers/arxiv-2310.08296/DifferentialInvariants.lean`)

* **Amended characteristic substitution identity**:
  `Papers.arxiv_2310_08296.characteristic_slope_uzz_subst`
* **Counterexample to the printed display at $K = 1, p = 2, u = 1, u_z = 0, u_{zz} = 0$**:
  `Papers.arxiv_2310_08296.characteristic_slope_uzz_paperDisplay_ne`
* **Exact second-order differential invariance of $w$**:
  `Papers.arxiv_2310_08296.prolongation2_generalisedGenerator_invariantW`

---

### 8. Section 1 Introductory Review (lines 104, 108): Exponent Rate $b$ and Sign of $\Upsilon$ in the Aronson–Newman Example, and Liénard Parameter Notation

#### Source statement (`arXiv:2310.08296v2`, Section 1, lines 104 and 108)

In the literature overview of Section 1 (line 104), the travelling-wave ODE
$$0 = \frac{\mathrm{d}}{\mathrm{d}z}\left(D(u) u_z\right) + (\mu(u) + c)u_z + g(u)$$
with $D(u) = u^{-1}$, $\mu(u) = 0$, and $g(u) = u(1 - u)$ is stated to admit the analytical solution
$u(z) = (1 + \Upsilon \exp(b z))^{-1}$ for an arbitrary integration constant $\Upsilon$ where
$b = 2(c + \sqrt{c^2 + 2})$. On line 108, the Liénard reaction term writes $\lambda_1 u$ while
listing the parameter tuple as $k_1, k_2, k_3, k_4, \lambda$.

#### Mathematical note

For $u(z) = (1 + \Upsilon \exp(b z))^{-1}$ with $\Upsilon > 0$, one has
$u_z = -b u(1 - u)$ and $\frac{\mathrm{d}}{\mathrm{d}z}(u^{-1} u_z) = -b^2 u(1 - u)$, so the ODE
residual is
$$\frac{\mathrm{d}}{\mathrm{d}z}\left(u^{-1} u_z\right) + c u_z + u(1 - u)
  = (1 - c b - b^2) u(1 - u).$$
Accordingly, $u(z) = (1 + \Upsilon \exp(b z))^{-1}$ solves the ODE if and only if
$b^2 + c b - 1 = 0$, i.e. $b = \frac{-c \pm \sqrt{c^2 + 4}}{2}$, whereas the printed expression
$b = 2(c + \sqrt{c^2 + 2})$ gives $1 - c b - b^2 \neq 0$ (for example, at $c = 0$,
$b = 2\sqrt{2}$ yields $1 - b^2 = -7 \neq 0$). Moreover, as in Corollary 2, global non-singularity
and decay $\lim_{z \to \infty} u(z) = 0$ require $\Upsilon > 0$: at $\Upsilon = 0$ one obtains
$u \equiv 1$, while for $\Upsilon < 0$ the denominator $1 + \Upsilon \exp(bz)$ vanishes at
$z_0 = \frac{1}{b}\ln(-1/\Upsilon)$ with blowup as $z \to z_0^-$.

#### Lean 4 counterexamples and repaired characterization (`Papers/arxiv-2310.08296/ClassicTravellingWaveModels.lean`)

* **Exact residual and quadratic characterization $b^2 + c b - 1 = 0$**:
  `Papers.arxiv_2310_08296.aronsonNewmanSolution_ode_residual`,
  `Papers.arxiv_2310_08296.travellingWaveODE_aronsonNewmanSolution_iff`,
  `Papers.arxiv_2310_08296.travellingWaveODE_aronsonNewmanSolution_of_quadratic`,
  `Papers.arxiv_2310_08296.travellingWaveODE_aronsonNewmanSolution_of_quadratic_neg`
* **Counterexamples for $b = 2(c + \sqrt{c^2 + 2})$ and $\Upsilon \le 0$**:
  `Papers.arxiv_2310_08296.not_travellingWaveODE_aronsonNewman_paperRate`,
  `Papers.arxiv_2310_08296.not_tendsto_aronsonNewmanSolution_zero_upsilon_atTop`,
  `Papers.arxiv_2310_08296.exists_aronsonNewman_singularity_of_upsilon_neg`,
  `Papers.arxiv_2310_08296.tendsto_aronsonNewmanSolution_atTop_nhdsWithin_of_upsilon_neg`

---

### 9. Section 1 Kaliappan Solution (Eq. `eq:kalliappan_solution`, lines 97–102): Sign of $\Upsilon < 0$ for Boundedness and Decay

#### Source statement (`arXiv:2310.08296v2`, Section 1, lines 97–102)

Kaliappan's analytical solution for $D(u) = 1$, $\mu(u) = 0$, $g(u) = u - u^k$ ($k > 1$) is
written in Eq. `eq:kalliappan_solution` as
$$u(z) = \left(\frac{1}{1 - \Upsilon \exp(m z)}\right)^{2/(k - 1)}, \qquad
  m = \frac{k - 1}{\sqrt{2(k + 1)}}, \quad c = \frac{k + 3}{\sqrt{2(k + 1)}},$$
describing $\Upsilon$ as an arbitrary integration constant while stating that for $k > 1$ these
solutions are bounded and satisfy $\lim_{z \to \infty} u(z) = 0$ and $\lim_{z \to -\infty} u(z) = 1$.

#### Mathematical note

Because of the minus sign in $1 - \Upsilon \exp(m z)$, global boundedness $0 < u(z) < 1$ and the
right-hand limit $\lim_{z \to \infty} u(z) = 0$ require $\Upsilon < 0$:

* When $\Upsilon = 0$, $u(z) \equiv 1$ globally, so $\lim_{z \to \infty} u(z) = 1 \neq 0$.
* When $\Upsilon > 0$, the denominator $1 - \Upsilon \exp(m z)$ vanishes at
  $z_0 = \frac{1}{m}\ln(1/\Upsilon)$ and $u(z) > 1$ on $(-\infty, z_0)$, diverging to $+\infty$ as
  $z \to z_0^-$.

#### Lean 4 counterexamples and amended statements (`Papers/arxiv-2310.08296/TravellingWaveReduction.lean`)

* **Boundedness and travelling-wave limits for $k > 1$ and $\Upsilon < 0$**:
  `Papers.arxiv_2310_08296.kaliappanSolution_pos`,
  `Papers.arxiv_2310_08296.kaliappanSolution_lt_one`,
  `Papers.arxiv_2310_08296.tendsto_kaliappanSolution_atTop`,
  `Papers.arxiv_2310_08296.tendsto_kaliappanSolution_atBot`
* **Counterexamples for $\Upsilon = 0$ and $\Upsilon > 0$**:
  `Papers.arxiv_2310_08296.kaliappanSolution_zero_upsilon_eq_one`,
  `Papers.arxiv_2310_08296.not_tendsto_kaliappanSolution_zero_upsilon_atTop`,
  `Papers.arxiv_2310_08296.exists_kaliappan_singularity_of_upsilon_pos`,
  `Papers.arxiv_2310_08296.one_lt_kaliappanSolution_of_upsilon_pos`,
  `Papers.arxiv_2310_08296.tendsto_kaliappanSolution_atTop_nhdsWithin_of_upsilon_pos`

## Source & Attribution

* **Title**: Construction of integrable generalised travelling wave models and analytical solutions
  using Lie symmetries
* **Authors**: Johannes G. Borgqvist, Fredrik Ohlsson, Xingjian Zhou, Ruth E. Baker
* **Copyright**: Copyright (c) 2023 Johannes G. Borgqvist, Fredrik Ohlsson, Xingjian Zhou,
  Ruth E. Baker (retained under the Creative Commons Attribution 4.0 International license)
* **Source**: [https://arxiv.org/abs/2310.08296](https://arxiv.org/abs/2310.08296), formalized
  version `arXiv:2310.08296v2` (submitted 2023-10-12, updated 2023-10-14)
* **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (full legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
* **Disclaimer of Warranties**: The original work is provided by its authors "as-is" and without
  representations or warranties of any kind, as set forth in Section 5 of the
  [CC BY 4.0 Legal Code](https://creativecommons.org/licenses/by/4.0/legalcode).
* **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2310_08296/` and
  `Papers/arxiv-2310.08296/`, together with `Papers/arxiv-2310.08296/README.md` and
  `## Formalization Notes`, constitute an AI-generated formalization adapted from the
  `arXiv:2310.08296v2` preprint by translating its mathematical definitions, derivations, theorems,
  and examples into formal Lean 4 statements and machine-checked proofs. No endorsement by, or
  affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope & Verification Summary

Every section of the main article and Supplementary Material of `arXiv:2310.08296v2` is formalized
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms,
zero megatheorems, and zero unproven conjecture assumptions, on the domain of positive solution
values $u > 0$, non-degenerate parameters ($K \neq 0$, $p \neq 0$, $K\omega > 0$), and
non-singular denominators $1 + \Upsilon\exp(pz) > 0$ (making local $C^1$/$C^2$ differentiability
explicit wherever derivatives are taken):

1. **Travelling-Wave Reduction and Classic Analytical Models
   (`Papers/arxiv-2310.08296/TravellingWaveReduction.lean` and
   `Papers/arxiv-2310.08296/ClassicTravellingWaveModels.lean`)**:
   * Formalizes the one-dimensional autonomous reaction-diffusion-advection PDE (Eq. (1),
     `eq:PDE_general`) and proves its equivalence under the travelling-wave coordinate $z = x - c t$
     to the autonomous second-order ODE (Eq. (2), `eq:ODE_general`,
     `Papers.arxiv_2310_08296.reactionDiffusionAdvectionPDE_travellingWave_iff`).
   * Formalizes Kaliappan's generalised Fisher–KPP analytical travelling-wave solution (Eq. (3),
     `eq:kalliappan_solution`, `Papers.arxiv_2310_08296.kaliappanSolution`) for $D(u) = 1$,
     $\mu(u) = 0$, $g(u) = u - u^k$ ($k > 1$), proving that it satisfies the reduced second-order
     ODE (`Papers.arxiv_2310_08296.kaliappanSolution_solves_ode`) and PDE
     (`Papers.arxiv_2310_08296.reactionDiffusionAdvectionPDE_kaliappanSolution`) and fulfills the
     boundedness $0 < u(z) < 1$ and boundary conditions $\lim_{z \to \infty} u(z) = 0$ and
     $\lim_{z \to -\infty} u(z) = 1$ for $\Upsilon < 0$
     (`Papers.arxiv_2310_08296.tendsto_kaliappanSolution_atTop`,
     `Papers.arxiv_2310_08296.tendsto_kaliappanSolution_atBot`), alongside $\Upsilon \ge 0$
     counterexamples (`Papers.arxiv_2310_08296.not_tendsto_kaliappanSolution_zero_upsilon_atTop`,
     `Papers.arxiv_2310_08296.exists_kaliappan_singularity_of_upsilon_pos`).
   * Formalizes the Aronson–Newman density-dependent diffusion solution
     $u(z) = (1 + \Upsilon\exp(b z))^{-1}$ for $D(u) = u^{-1}$, $\mu(u) = 0$, $g(u) = u(1 - u)$
     (Section 1, line 104), proving the exact ODE and PDE verification, the quadratic wave-rate
     criterion $b^2 + c b - 1 = 0$
     (`Papers.arxiv_2310_08296.travellingWaveODE_aronsonNewmanSolution_iff`), and counterexamples
     for the printed rate and $\Upsilon \le 0$
     (`Papers.arxiv_2310_08296.not_travellingWaveODE_aronsonNewman_paperRate`).
   * Formalizes the five-parameter Liénard-type oscillatory ODE (Section 1, lines 108–109),
     bridging it to `ODE.IsLienardSol` (`Papers.arxiv_2310_08296.isLienardSol_iff_travellingWaveODE_of_c2`,
     `Papers.arxiv_2310_08296.isLienardSol_kaliappanSolution`).

2. **Planar Infinitesimal Generators and the Fibre-Preserving Lie Algebra
   (`Papers/arxiv-2310.08296/PlanarVectorFields.lean` and
   `Papers/arxiv-2310.08296/PlanarLieAlgebra.lean`)**:
   * Formalizes planar infinitesimal generators $X = \xi(z, u)\partial_z + \eta(z, u)\partial_u$
     (Eq. (5), `eq:X`) directly on the canonical carrier `Manifold.PointVectorField 1` from
     `PaperLib.Geometry.Manifold.JetBundle.OdeSymmetry`
     (`Papers.arxiv_2310_08296.planarField`, `Papers.arxiv_2310_08296.planarXi`,
     `Papers.arxiv_2310_08296.planarEta`, `Papers.arxiv_2310_08296.planarAct`), and proves
     equivalence of `Manifold.PointVectorField.lieBracket` with Mathlib's
     `VectorField.lieBracket ℝ` (`Papers.arxiv_2310_08296.planarToVectorField_lieBracket`) and
     the commutator action $[X, Y](F) = X(Y(F)) - Y(X(F))$ on $C^2$ functions
     (`Papers.arxiv_2310_08296.planarAct_lieBracket`).
   * Formalizes fibre-preserving generators $X_G = \xi(z)\partial_z + f(z)u\partial_u$ (Eq. (15),
     `eq:fibre_preserving`), Gungor's fibre-preserving second-order ODE left-hand operator and
     integrating factor $\nu(z) = \exp(-z / K)$ bridged to `QCalculus.IsClassicalIntegratingFactor`
     (`Papers.arxiv_2310_08296.isClassicalIntegratingFactor_fibrePreserving`), the translation
     generator $X_z = \partial_z$ (`Manifold.PointVectorField.paramTrans 1`), and the generalised
     generator $X_G = -K\exp(pz)\partial_z + u\exp(pz)\partial_u$ (Eqs. (19)–(20),
     `eq:generalised_generator`), proving $[X_z, X_G] = p X_G$
     (`Papers.arxiv_2310_08296.lieBracket_translation_generalised`).
   * Proves exponential uniqueness
     (`Papers.arxiv_2310_08296.fibrePreservingGenerator_eq_of_lieBracket_eq_smul`), explicit
     bracket closure (`Papers.arxiv_2310_08296.lieBracket_span_translation_generalised`), and
     constructs the abstract Mathlib `LieRing` / `LieAlgebra ℝ` realization
     `Papers.arxiv_2310_08296.TravellingWaveLieAlg` with abelian ideal
     `Papers.arxiv_2310_08296.gIdeal`, `LieAlgebra.IsSolvable`, and faithful realization
     `Papers.arxiv_2310_08296.toPointVectorField_lieBracket`.

3. **Jet Prolongations, Differential Invariants, Classification, and Necessity
   (`Papers/arxiv-2310.08296/JetProlongations.lean`,
   `Papers/arxiv-2310.08296/DifferentialInvariants.lean`,
   `Papers/arxiv-2310.08296/AutonomousODEClass.lean`,
   `Papers/arxiv-2310.08296/IntegrableClassClassification.lean`, and
   `Papers/arxiv-2310.08296/IntegrableClassNecessity.lean`)**:
   * Defines first and second prolonged infinitesimals $\eta^{(1)}$, $\eta^{(2)}$ and prolongation
     operators $X^{(1)}$, $X^{(2)}$ directly via `Manifold.PointVectorField.{prolong1Coeff,
     prolong2Coeff, prolong1Action, prolong2Action}`, proves their coordinate expansions
     (`Papers.arxiv_2310_08296.prolongedEta1_eq_coord_sum`,
     `Papers.arxiv_2310_08296.prolongedEta2_eq_coord_sum`), and bridges to
     `Manifold.IsSecondOrderOdeSymmetryOn`
     (`Papers.arxiv_2310_08296.isSecondOrderOdeSymmetryOn_iff_satisfiesLinearisedSymmetry`).
   * Derives the closed-form prolonged infinitesimals of $X_G$ (Supplementary Material Eqs. (37)–(38),
     `Papers.arxiv_2310_08296.prolongedEta1_generalisedGenerator`,
     `Papers.arxiv_2310_08296.prolongedEta2_generalisedGenerator`) and the differential invariants
     $r_2(z, u) = u\exp(z / K)$,
     $r_1(u, u_z) = \frac{1}{u^{Kp}}\left(\frac{u_z}{u} + \frac{1}{K}\right)$, and
     $w(u, u_z, u_{zz}) = \frac{1}{u^{2Kp + 1}}\left(u_{zz} + \frac{2 + Kp}{K}u_z +
     \frac{1 + Kp}{K^2}u\right)$, proving characteristic ODE first-integral checks and invariance
     under $X_z$ and $X_G$.
   * Proves sufficiency and necessity for the invariant ODE representations: linearised symmetry
     invariance of the general $C^2$ fibre-preserving ODE class (`prolongation2_fibrePreservingClass_general_onShell`,
     `prolongation2_fibrePreservingClass_onShell`) and its specialization to $w = F_{zG}(r_1)$
     (`fibrePreservingClassRHS_generalised`), state-shift conjugation (Footnote 1,
     `shiftedGeneralisedGenerator`), necessity of $\partial_s G = 0$ for invariant ODEs
     $w = G(s, r, v)$ (`deriv_eq_zero_of_isInvariant_generalODE`), necessity of the autonomous class
     $w = F_{zG}(r_1)$ for simultaneous $X_z$- and $X_G$-invariance on $\{u > 0\}$
     (`exists_function_of_invariant_translation_generalised`), and the Liénard-type oscillatory
     specialization (`satisfiesAutonomousClassAt_oscillatoryModelF_iff_travellingWaveODE`).

4. **Canonical Coordinates, Two-Step Reduction, and Quadrature
   (`Papers/arxiv-2310.08296/SubalgebraCanonicalCoords.lean`,
   `Papers/arxiv-2310.08296/CanonicalCoordinates.lean`, and
   `Papers/arxiv-2310.08296/CanonicalQuadrature.lean`)**:
   * Formalizes the canonical coordinates $s_2(z) = \frac{1}{Kp}\exp(-pz)$ and
     $r_2(z, u) = u\exp(z / K)$ of $X_G$ proving $X_G(s_2) = 1$ and $X_G(r_2) = 0$
     (`Papers.arxiv_2310_08296.generalisedGenerator_act_canonicalS2`,
     `Papers.arxiv_2310_08296.generalisedGenerator_act_invariantR2`), inverse coordinate and
     derivative formulas (Supplementary Material Section 5.1), canonical-coordinate expressions
     `canonicalV` and `canonicalW`, and the compatibility relation
     $w = (Kp + 1)v^2 - \frac{1}{K r_2^{Kp}}\frac{\mathrm{d}v}{\mathrm{d}s_2}$
     (`Papers.arxiv_2310_08296.canonicalW_eq_canonicalV_sub_deriv`).
   * Formalizes the reduced translation generator $\tilde{X}_z = \frac{1}{K}r_2\partial_{r_2}$ and
     full-algebra canonical coordinates $s_1(r_2) = K\ln(r_2)$, $r_1 = v$ (`reducedTranslationGenerator`,
     `canonicalS1`), proving `lonely_term_eq_neg_mul_deriv_s1` and the inverse-function-theorem
     equivalence (`HasStrictDerivAt.localInverse`) with the autonomous first-order ODE
     $K r_1 \frac{\mathrm{d}r_1}{\mathrm{d}s_1} = F_{zG}(r_1) - (Kp + 1)r_1^2$
     (`Papers.arxiv_2310_08296.satisfiesAutonomousClassAt_iff_satisfiesReducedFirstOrderODE`, plus
     degenerate locally zero-$r_1$ branch and isolated-critical-point counterexample).
   * Derives and proves ODE uniqueness for the integrated canonical-coordinate solution
     (`Papers.arxiv_2310_08296.canonicalR2Solution`,
     `Papers.arxiv_2310_08296.canonicalV_canonicalR2Solution`,
     `Papers.arxiv_2310_08296.unique_canonicalS2_of_r2`,
     `Papers.arxiv_2310_08296.unique_canonicalR2Solution`).

5. **Analytical Travelling-Wave Solutions and Fisher–KPP Specializations
   (`Papers/arxiv-2310.08296/AnalyticalSolutions.lean`,
   `Papers/arxiv-2310.08296/AnalyticalSolutionProperties.lean`, and
   `Papers/arxiv-2310.08296/FisherKPPModels.lean`)**:
   * Proves Theorem 1 (`thm:analytical_solution`, Eqs. (27)–(28),
     `Papers.arxiv_2310_08296.satisfiesAutonomousClassAt_analyticalSolution`,
     `Papers.arxiv_2310_08296.satisfiesAutonomousClass_analyticalSolution`,
     `Papers.arxiv_2310_08296.exists_analyticalSolution_of_exists_isParameterRoot`), canonical
     pull-back with integration-constant reparameterization $\Upsilon = K p \tilde{\Upsilon}$
     (`Papers.arxiv_2310_08296.canonicalR2Solution_to_analyticalSolution`), uniqueness from
     constant $r_1 = \omega$ (`Papers.arxiv_2310_08296.exists_analyticalSolution_of_invariantR1_eq`),
     and Remark 1 for the $\omega = 0$ exponential family
     (`Papers.arxiv_2310_08296.satisfiesAutonomousClassAt_zeroRootSolution`).
   * Proves Corollary 2 (`thm:travelling_wave`, Eq. (29),
     `Papers.arxiv_2310_08296.tendsto_analyticalSolution_atBot`,
     `Papers.arxiv_2310_08296.tendsto_analyticalSolution_atTop`,
     `Papers.arxiv_2310_08296.strictAnti_analyticalSolution`), Remark 2 (`carryingCapacity`),
     intermediate-value root-existence theorems (`exists_pos_isParameterRoot_of_continuous_le`,
     `exists_pos_isParameterRoot_of_continuous_bddAbove`), and sharp counterexamples for
     $\Upsilon = 0$, $\Upsilon < 0$, $K\omega < 0$, and unbounded continuous $F_{zG}$.
   * Formalizes Section 3.2.1 (`rdPositiveRoot`, `rdPositiveRoot_solves_rd_ode`,
     `rdPositiveRoot_satisfiesAutonomousClass`), reconciles Kaliappan's generalised Fisher–KPP model
     (`analyticalSolution_kaliappan_eq_kaliappanSolution`), verifies the classical Fisher–KPP
     travelling-wave ODE and full reaction-diffusion PDE (`fisher_analyticalSolution_solves_ode`,
     `fisher_analyticalSolution_solves_pde`), and instantiates `TauCeti.PDE.IsTravelingFront`
     (`isTravelingFront_fisher_analyticalSolution`).

6. **Lie Symmetry Flows and Curve Actions
   (`Papers/arxiv-2310.08296/SymmetryFlows.lean` and
   `Papers/arxiv-2310.08296/SymmetryAction.lean`)**:
   * Formulates the flow IVP system on `Manifold.PointVectorField 1` (`SatisfiesFlowODEAt`,
     `SatisfiesFlowIVP`), proving both existence and uniqueness for the one-parameter Lie group
     flows $\Gamma_\epsilon^z$ (`satisfiesFlowIVP_translationSymmetry`,
     `unique_flowIVP_translationSymmetry`) and $\Gamma_\epsilon^G$ (`satisfiesFlowIVP_generalisedSymmetry`,
     `generalisedSymmetry_add`, `unique_flowIVP_generalisedSymmetry`).
   * Proves parameter equivariance on analytical solution curves
     (`translationSymmetryU_analyticalSolution_eq`, `generalisedSymmetryU_analyticalSolution_eq`),
     general $C^2$ curve-invariance of $r_1$, $w$, and `SatisfiesAutonomousClassAt` under both
     finite symmetry transformations (`invariantR1_generalisedTransformedCurve`,
     `invariantW_generalisedTransformedCurve`, `satisfiesAutonomousClassAt_comp_translation`,
     `satisfiesAutonomousClassAt_comp_generalised`), Figure 1 (`fig:Fisher`) checks for both the
     caption parameter $\epsilon = 0.05$ and the plotted curve $\epsilon = -0.05$, and the joint
     intended-domain non-vacuity witness (`intendedDomain_nonvacuity_witness`).

## Section-to-Module Mapping

| Paper Section / Material | Lean 4 Module |
|:--- |:--- |
| Root export module | `Papers/arxiv_2310_08296/` |
| Section 1 (PDE/ODE reduction, Kaliappan's Eq. (3)) | `Papers/arxiv-2310.08296/TravellingWaveReduction.lean` |
| Section 1 (Aronson–Newman model, 5-parameter Liénard ODE bridge) | `Papers/arxiv-2310.08296/ClassicTravellingWaveModels.lean` |
| Section 2 (Planar vector fields, Lie brackets, fibre-preserving operators) | `Papers/arxiv-2310.08296/PlanarVectorFields.lean` |
| Section 2.3 (Exponential uniqueness & 2D solvable Lie algebra $\mathcal{L}$) | `Papers/arxiv-2310.08296/PlanarLieAlgebra.lean` |
| Section 2 & Supplementary Material Section 1 (Jet prolongations, $X_G^{(1)}, X_G^{(2)}$) | `Papers/arxiv-2310.08296/JetProlongations.lean` |
| Section 3.1 & Supplementary Material Section 1 (Differential invariants $r_2, r_1, w$) | `Papers/arxiv-2310.08296/DifferentialInvariants.lean` |
| Section 3.1 (Autonomous ODE class Eq. (21) & oscillatory specialization) | `Papers/arxiv-2310.08296/AutonomousODEClass.lean` |
| Section 2.3 & Section 3.1 (General $C^2$ fibre-preserving ODE class) | `Papers/arxiv-2310.08296/IntegrableClassClassification.lean` |
| Section 2.1, Section 2.3 Footnote 1 & Section 3.1 (State shift & necessity theorems) | `Papers/arxiv-2310.08296/IntegrableClassNecessity.lean` |
| Section 3.2 & Supplementary Material Sections 2.1 and 5.1 (Canonical $(s_2, r_2)$) | `Papers/arxiv-2310.08296/SubalgebraCanonicalCoords.lean` |
| Section 3.2 & Supplementary Material Sections 2.2 and 5.2 (Canonical $(s_1, r_1)$ & reduction) | `Papers/arxiv-2310.08296/CanonicalCoordinates.lean` |
| Supplementary Material Section 3 (Canonical quadrature & ODE uniqueness) | `Papers/arxiv-2310.08296/CanonicalQuadrature.lean` |
| Section 3.2 (Theorem 1, Remark 1) & Supplementary Material Section 3 | `Papers/arxiv-2310.08296/AnalyticalSolutions.lean` |
| Section 3.2 (Corollary 2, Remark 2, line 299 IVT existence & domain counterexamples) | `Papers/arxiv-2310.08296/AnalyticalSolutionProperties.lean` |
| Section 3.2.1 & Supplementary Material Section 4.2 (Generalised & classical Fisher–KPP) | `Papers/arxiv-2310.08296/FisherKPPModels.lean` |
| Section 2, Section 3.3 & Supplementary Material Section 4.1 (Lie group flow IVPs & uniqueness) | `Papers/arxiv-2310.08296/SymmetryFlows.lean` |
| Section 3.3, Figure 1 & Supplementary Material Section 4.2 (Symmetry action on curves & non-vacuity) | `Papers/arxiv-2310.08296/SymmetryAction.lean` |
| Statement discrepancies, counterexamples & amended theorems | `## Formalization Notes` |
