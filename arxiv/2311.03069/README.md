# Analytical approximations of Lotka-Volterra integrals

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of Niklas L. P. Lundström and Gunnar J. Söderbacka, *"Analytical approximations of Lotka-Volterra integrals"* (`LV_2024_05.tex`, `arXiv:2311.03069v2`, submitted 2023-11-06, revised 2024-05-12).

## Formalization Notes

All references below are to the compiled LaTeX source `LV_2024_05.tex` (lines 1–1483 before `\end{document}`) of Niklas L. P. Lundström and Gunnar J. Söderbacka, *"Analytical approximations of Lotka-Volterra integrals"* (`arXiv:2311.03069v2`, submitted 2023-11-06, revised 2024-05-12). During formalization, four localized formula and hypothesis discrepancies in the preprint were identified; each is documented below together with compiling Lean counterexamples and sharp repaired statements.

---

### 1. Intermediate inequality sign and removable $0/0$ indeterminacy in Theorem 2.2

- **Source location**: `LV_2024_05.tex`, lines 478 and 515 (Theorem 2.2).
- **Mathematical discrepancy**:
  1. On line 515 in the proof of Theorem 2.2, the intermediate ordering on $(1, e)$ is printed as $f_1(z) < \ln z < f_j(z)$ for $j = 2, 3$. Here all coefficients $a_i, c_i, d_i$ ($i = 1, 2, 3$) are strictly positive (`highPadeA₁_pos`, `highPadeA₂_pos`, `highPadeA₃_pos`, `highPadeC₁_pos`, `highPadeC₂_pos`, `highPadeC₃_pos`, `highPadeD₁_pos`, `highPadeD₂_pos`, `highPadeD₃_pos`); in particular,
     $$a_1 = 1 - \frac{e}{(e - 1)^2} = \frac{e^2 - 3e + 1}{(e - 1)^2} > 0, \qquad a_2 = \frac{3 - e}{2(e - 1)(e - 2)} > 0, \qquad a_3 = \frac{c_3 e - 1}{e^2 - 1} = \frac{3 - e}{e^2 - 2e + 3} > 0.$$
     For $g_i(z) = \ln z - f_i(z)$, we have $g_i(1) = g_i(e) = 0$ and $g_i'(z) = \frac{h_i(z)}{z(c_i z + d_i)^2}$ (`LV_2024_05.tex`, lines 526–535), where the cubic numerators factor as
     $$h_1(z) = -a_1 c_1 (z - 1)(z - r_1)(z - e), \quad h_2(z) = -a_2 c_2 (z - 1)^2 (z - r_2), \quad h_3(z) = -a_3 c_3 (z - r_3)(z - e)^2$$
     with interior roots $r_1 = \frac{d_1^2}{a_1 c_1 e} \in (1, e)$, $r_2 = \frac{d_2^2}{a_2 c_2} \in (1, e)$, and $r_3 = \frac{d_3^2}{a_3 c_3 e^2} \in (1, e)$. Because $a_i c_i > 0$, $h_1$ is negative on $(1, r_1)$ and positive on $(r_1, e)$, so $g_1(z) < 0$ on $(1, e)$, whereas for $j \in \{2, 3\}$, $h_j$ is positive on $(1, r_j)$ and negative on $(r_j, e)$, so $g_j(z) > 0$ on $(1, e)$ (matching the proof's own sign analysis on lines 540–552). Thus the true ordering on $(1, e)$ is $f_j(z) < \ln z < f_1(z)$ ($j = 2, 3$). Combined with strict monotonicity of $z \mapsto f_i(z)/z$ on $(0, e]$ and $Z(z) = (\ln z)/z$ on $[1, e]$, this gives $1 < \tilde{z}_1^{\mathrm{reg}}(Y) < z(y) < \tilde{z}_j^{\mathrm{reg}}(Y) < e$ ($j = 2, 3$), matching the theorem statement.
  2. On line 478, for each $i \in \{1, 2, 3\}$, the quadratic root formula
     $$\tilde{z}_i(Y) = \frac{1 - 2a_i - d_i Y - \sqrt{(1 - d_i Y)^2 - 4 Y (c_i - a_i(d_i + c_i))}}{2(c_i Y - a_i)}$$
     exhibits a removable $0/0$ indeterminacy at the point $Y = a_i / c_i \in (0, e^{-1})$ where $c_i Y - a_i = 0$ — which occurs inside $(0, e^{-1})$ for all three indices $i \in \{1, 2, 3\}$ ($a_1 / c_1 \approx 0.1431$, $a_2 / c_2 \approx 0.1858$, and $a_3 / c_3 \approx 0.1134$, all in $(0, e^{-1})$ with $e^{-1} \approx 0.3679$, each attained at a unique $y_i > 1$ satisfying $y_i e^{-y_i} = a_i / c_i$). Multiplying numerator and denominator by the positive conjugate $1 - 2a_i - d_i Y + \sqrt{\Delta_i} > 0$ (using $(1 - 2a_i - d_i Y)^2 - \Delta_i = 4(1 - a_i)(c_i Y - a_i)$) produces the rationalized formula
     $$\tilde{z}_i^{\mathrm{reg}}(Y) = \frac{2(1 - a_i)}{1 - 2a_i - d_i Y + \sqrt{(1 - d_i Y)^2 - 4 Y (c_i - a_i(d_i + c_i))}},$$
     which agrees with $\tilde{z}_i(Y)$ for every $Y \le e^{-1}$ with $c_i Y \ne a_i$ and extends smoothly across $[0, e^{-1}]$.
- **Lean formalization**:
  - Intermediate inequalities on $(1, e)$: `Papers.arxiv_2311_03069.highPadeApprox_ineq_Ioo` in [`Papers/arxiv_2311_03069/HigherOrderPade.lean`](Papers/arxiv_2311_03069/HigherOrderPade.lean).
  - Equivalence off $c_i Y = a_i$ and regularized bounds: `Papers.arxiv_2311_03069.highPadeLowerBound_eq_reg`, `Papers.arxiv_2311_03069.highPadeUpperBound₂_eq_reg`, `Papers.arxiv_2311_03069.highPadeUpperBound₃_eq_reg`, `Papers.arxiv_2311_03069.invIntegralFactor_high_bounds_reg`, and `Papers.arxiv_2311_03069.invIntegralFactor_high_bounds` in [`Papers/arxiv_2311_03069/HigherOrderPade.lean`](Papers/arxiv_2311_03069/HigherOrderPade.lean).

---

### 2. Domain restriction, reversed inequality signs, and $X = 0$ singularity in Corollaries 2.3 and 2.4

- **Source location**: `LV_2024_05.tex`, lines 647–665 (Corollary 2.3) and lines 720–741 (Corollary 2.4).
- **Mathematical discrepancy**:
  1. Both corollaries state inequalities for $W_0(X)$ without restricting $X$ to $[-e^{-1}, 0)$ and with reversed inequality directions:
     $$\mathcal{Z}_1(X) \le W_0(X) \le \mathcal{Z}_2(X) \le \mathcal{Z}_0(X) \quad\text{and}\quad \widetilde{\mathcal{Z}}_1(X) \le W_0(X) \le \widetilde{\mathcal{Z}}_i(X) \quad (i = 2, 3).$$
     Under the substitution $X = -Y$ with $y > 1$ and $Y = y e^{-y} \in (0, e^{-1})$, we have $X \in (-e^{-1}, 0)$. Letting $x(y) \in (0, 1)$ denote the unique solution of $x - \ln x = y - \ln y$ (whereas $-y < -1$ is the lower branch $W_{-1}(X)$), we have $x(y) = z(y) Y = -X z(y)$, so the principal branch satisfies $W_0(X) = -x(y) = X z(y) \in (-1, 0)$ (`LV_2024_05.tex`, lines 609–617 and 641). Multiplying $1 < z_1(-X) < z(y) < z_2(-X) < z_0(-X)$ and $1 < \tilde{z}_1^{\mathrm{reg}}(-X) < z(y) < \tilde{z}_j^{\mathrm{reg}}(-X)$ ($j = 2, 3$) by the negative number $X < 0$ reverses every inequality, yielding
     $$\mathcal{Z}_0(X) < \mathcal{Z}_2(X) < W_0(X) < \mathcal{Z}_1(X) < 0 \quad\text{and}\quad \widetilde{\mathcal{Z}}_j^{\mathrm{reg}}(X) < W_0(X) < \widetilde{\mathcal{Z}}_1^{\mathrm{reg}}(X) < 0 \quad (j = 2, 3)$$
     for $X \in (-e^{-1}, 0)$ (and $\widetilde{\mathcal{Z}}_j(X) < W_0(X) < \widetilde{\mathcal{Z}}_1(X) < 0$ whenever $c_i(-X) \ne a_i$ for $i = 1, 2, 3$), and non-strictly on $[-e^{-1}, 0]$ for $\mathcal{Z}_i(X)$ and $\widetilde{\mathcal{Z}}_i^{\mathrm{reg}}(X)$. For $X > 0$, the first-order approximants satisfy $0 < \mathcal{Z}_0(X) < \mathcal{Z}_2(X) < \mathcal{Z}_1(X) < W_0(X)$ (`lambertW_pade_bounds_pos`), and all six first- and higher-order approximants lie strictly below $W_0(X)$.
  2. In Corollary 2.4 (line 731), the literal denominator $2(c_i + a_i X^{-1})$ is undefined at $X = 0$ and has a removable $0/0$ indeterminacy at $X = -a_i / c_i \in (-e^{-1}, 0)$ where $c_i(-X) = a_i$ ($i = 1, 2, 3$). Defining $\widetilde{\mathcal{Z}}_i^{\mathrm{reg}}(X) = \tilde{z}_i^{\mathrm{reg}}(-X) X$ agrees with $\widetilde{\mathcal{Z}}_i(X)$ for every $X \in [-e^{-1}, 0)$ with $c_i(-X) \ne a_i$ and extends continuously across $[-e^{-1}, 0]$ with $\widetilde{\mathcal{Z}}_i^{\mathrm{reg}}(0) = 0 = W_0(0)$.
- **Lean counterexamples & repaired theorems** (in [`Papers/arxiv_2311_03069/LambertWBounds.lean`](Papers/arxiv_2311_03069/LambertWBounds.lean)):
  - Counterexamples: `Papers.arxiv_2311_03069.cor_lambert_neg_domain_counterexample` (at $X = -2e^{-2} \in (-e^{-1}, 0)$), `Papers.arxiv_2311_03069.cor_lambert_pos_domain_counterexample` (at $X = e > 0$), and `Papers.arxiv_2311_03069.cor_lambert_high_neg_domain_counterexample` (at $X = -2e^{-2} \in (-e^{-1}, 0)$, where $c_i(-X) \ne a_i$ for $i = 1, 2, 3$ so $\widetilde{\mathcal{Z}}_i(X) = \widetilde{\mathcal{Z}}_i^{\mathrm{reg}}(X)$).
  - Repaired theorems: `Papers.arxiv_2311_03069.lambertW_pade_bounds_Ioo`, `Papers.arxiv_2311_03069.lambertW_pade_bounds_Icc`, `Papers.arxiv_2311_03069.lambertW_pade_bounds_pos`, `Papers.arxiv_2311_03069.lambertW_high_pade_bounds_reg_Ioo`, `Papers.arxiv_2311_03069.lambertW_high_pade_bounds_reg_Icc`, and `Papers.arxiv_2311_03069.lambertW_high_pade_bounds_Ioo`.

---

### 3. Missing minus sign inside the principal Lambert $W$ argument and sign of $X_0/\overline{F}$ in Theorem 3.1

- **Source location**: `LV_2024_05.tex`, lines 952, 963, 969, and 1021 (Theorem 3.1 and Corollary 3.2).
- **Mathematical discrepancy**:
  1. In the derivation preceding Theorem 3.1 (line 952) and in the statement of Theorem 3.1 (line 963, where the upper-barrier scaling $y = X_0 / \overline{F} > 1$ from lines 921–940 requires $X_0 > \overline{F}$), the upper bound on the return value $X_1$ is printed as
     $$-\underline{F}\, W_0\!\left(-\frac{X_0}{\underline{F}} e^{-X_0/\underline{F}}\right) < X_1 < -\overline{F}\, W_0\!\left(\frac{X_0}{\overline{F}} e^{-X_0/\overline{F}}\right),$$
     omitting the minus sign inside the argument of $W_0$ on the right-hand side. Because $X_0 > \overline{F} > 0$, the quantity $\frac{X_0}{\overline{F}} e^{-X_0/\overline{F}}$ is strictly positive, so $W_0\!\left(\frac{X_0}{\overline{F}} e^{-X_0/\overline{F}}\right) > 0$ and $-\overline{F}\, W_0\!\left(\frac{X_0}{\overline{F}} e^{-X_0/\overline{F}}\right) < 0 < X_1$. Replacing the argument with $-\frac{X_0}{\overline{F}} e^{-X_0/\overline{F}} \in (-e^{-1}, 0)$ gives the true upper bound $X_1 < -\overline{F}\, W_0\!\left(-\frac{X_0}{\overline{F}} e^{-X_0/\overline{F}}\right)$.
  2. On lines 969 and 1021, the final two exponential factors are printed with $+X_0/\overline{F}$ (respectively $+x_{\max}/h(\lambda)$) in place of $-X_0/\overline{F}$ (respectively $-x_{\max}/h(\lambda)$). For $Y_{\mathrm{hi}} = (X_0/\overline{F}) e^{-X_0/\overline{F}}$ with $X_0/\overline{F} > 1$, the Padé upper chain gives the sharper negative-exponent bound $X_1 / X_0 < z_2(Y_{\mathrm{hi}}) e^{-X_0/\overline{F}} < z_0(Y_{\mathrm{hi}}) e^{-X_0/\overline{F}} < e^{1 - X_0/\overline{F}}$, which in turn implies the weaker positive-exponent inequalities printed on lines 969 and 1021 since $e^{-X_0/\overline{F}} < e^{X_0/\overline{F}}$; both chains are proved in Lean.
- **Lean counterexample & repaired theorems** (in [`Papers/arxiv_2311_03069/GeneralPredatorPrey.lean`](Papers/arxiv_2311_03069/GeneralPredatorPrey.lean)):
  - Counterexample: `Papers.arxiv_2311_03069.general_predator_intersection_upper_W_counterexample` (constructed via `ODE.globalSolution` on a classical Lotka–Volterra orbit).
  - Repaired theorems: `Papers.arxiv_2311_03069.general_predator_intersection_bounds` and `Papers.arxiv_2311_03069.general_predator_intersection_bounds_of_q`.

---

### 4. Omitted parameter condition $2\lambda + a \le 1$ in Corollary 3.2

- **Source location**: `LV_2024_05.tex`, lines 1010–1025 (Corollary 3.2; cf. line 1035).
- **Mathematical discrepancy**: Corollary 3.2 applies Theorem 3.1 to the nondimensionalized Rosenzweig–MacArthur system $s' = (h(s) - x)s$, $x' = m(s - \lambda)x$ with $h(s) = (1 - s)(s + a)$ ($a, m > 0$, $\lambda \in (0, 1)$) on an excursion where $s(\tau) \in (0, \lambda)$, taking $\underline{F} = a$ and $\overline{F} = h(\lambda) = (1 - \lambda)(\lambda + a)$ on the claim (line 1010) that $a < h(s) < h(\lambda)$ when $0 < s < \lambda$. Since
  $$h(s) - a = s(1 - a - s) \quad\text{and}\quad h(\lambda) - h(s) = (\lambda - s)(1 - a - \lambda - s),$$
  the lower inequality $a < h(s)$ holds for all $s \in (0, \lambda)$ if and only if $\lambda + a \le 1$, and the upper inequality $h(s) < h(\lambda)$ holds for all $s \in (0, \lambda)$ if and only if $2\lambda + a \le 1$. Because $\lambda > 0$, the joint two-sided bound $a < h(s) < h(\lambda)$ holds across $(0, \lambda)$ if and only if $2\lambda + a \le 1$ (`rmPreyResponse_bounds_Ioo_iff`). When $2\lambda + a > 1$ — for example, $a = 3$, $\lambda = 1/2 \in (0, 1)$, $m = 1$, $x_{\max} = x(0) = 4 > 7/4 = h(1/2)$, where $2\lambda + a = 4 > 1$ — the barrier ordering reverses to $h(1/2) = 7/4 < h(s) < 3 = a$ on $(0, 1/2)$, giving $z_2(x_{\max}/h(\lambda))\,e^{-x_{\max}/h(\lambda)} < e^{-x_{\max}/a} < z_1(x_{\max}/a)\,e^{-x_{\max}/a}$ so the two-sided Padé inequality chain of Corollary 3.2 fails. Likewise, the shrunk-region remark on lines 1028–1031 ($0 < s < \lambda^*$ with $0 < \lambda^* \le \lambda$) holds under $2\lambda^* + a \le 1$.
- **Lean counterexample & repaired theorems** (in [`Papers/arxiv_2311_03069/RosenzweigMacArthur.lean`](Papers/arxiv_2311_03069/RosenzweigMacArthur.lean) and [`Papers/arxiv_2311_03069/RosenzweigMacArthurWitness.lean`](Papers/arxiv_2311_03069/RosenzweigMacArthurWitness.lean)):
  - Parameter equivalence: `Papers.arxiv_2311_03069.rmPreyResponse_bounds_Ioo_iff`.
  - Counterexample: `Papers.arxiv_2311_03069.rosenzweigMacArthur_vanliga_counterexample` (constructed via `ODE.globalSolution` for $a = 3$, $\lambda = 1/2$, $m = 1$, $x(0) = 4$, $s(0) = 1/2$).
  - Repaired theorems & witness: `Papers.arxiv_2311_03069.rosenzweigMacArthur_predator_min_bounds`, `Papers.arxiv_2311_03069.rosenzweigMacArthur_shrunk_intersection_bounds`, and `Papers.arxiv_2311_03069.exists_rosenzweigMacArthur_min_witness` (constructed via `ODE.globalSolution` for $a = 1/4$, $\lambda = 1/4$, $m = 1$, $x(0) = 2$, $s(0) = 1/4$).

## Source & Attribution

- **Title**: *Analytical approximations of Lotka-Volterra integrals*
- **Author(s)**: Niklas L. P. Lundström, Gunnar J. Söderbacka
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2311.03069 (`arXiv:2311.03069v2`, submitted 2023-11-06, revised 2024-05-12); arXiv math.DS (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

All declarations live in `namespace Papers.arxiv_2311_03069` and are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Scope**: Covers every mathematical definition, analytical inequality, Padé approximation bound, Lambert $W$ corollary, ODE nondimensionalization, Lyapunov integral estimate, Rosenzweig–MacArthur trajectory bound, and multi-predator competitive-exclusion theorem across Sections 1–3 of the compiled LaTeX source (`LV_2024_05.tex`, lines 1–1483 before `\end{document}`, which comprises Sections 1–3 together with numerical and schematic plots in Figures 1–5).
- **Analytical refinements**: Four localized formula discrepancies in the preprint (an inverted intermediate inequality sign and removable $0/0$ indeterminacies at $c_i Y = a_i$ ($i = 1, 2, 3$) in Theorem 2.2, missing negative-domain restrictions, reversed inequality signs, and an $X = 0$ denominator singularity in Corollaries 2.3 and 2.4, a missing minus sign inside the principal Lambert $W$ argument and positive-exponent slip in Theorem 3.1, and the omitted parameter condition $2\lambda + a \le 1$ in Corollary 3.2) are documented in [Formalization Notes](#formalization-notes) with compiling Lean counterexamples (`cor_lambert_neg_domain_counterexample`, `cor_lambert_pos_domain_counterexample`, `cor_lambert_high_neg_domain_counterexample`, `general_predator_intersection_upper_W_counterexample`, `rosenzweigMacArthur_vanliga_counterexample`) and sharp repaired theorems.

## Canonical Upstream Carriers

- **Principal Lambert $W$ function and Maclaurin series**: `Real.lambertW` (`PaperLib.Analysis.SpecialFunctions.LambertW`) and `Real.lambertWSeriesTerm` (`PaperLib.Analysis.SpecialFunctions.LambertWSeries`).
- **Global ODE flows**: `ODE.globalSolution` (`TauCeti.Analysis.ODE.GlobalSolution`), used to construct genuine positive solution trajectories witnessing joint non-vacuity of the main dynamical bounds and counterexamples.

## Module & Source Mapping

- [`Papers/arxiv_2311_03069/`](Papers/arxiv_2311_03069/): Umbrella module publicly exporting all nine submodules.
- [`Papers/arxiv_2311_03069/Basic.lean`](Papers/arxiv_2311_03069/Basic.lean) (Sections 1–2, Eqs. (1.3) and (2.1)): Transcendental equation $x - \ln x = y - \ln y$, scaled form $x - a \ln x = y - a \ln y$, auxiliary function $Z(z) = (\ln z)/z$, and strictly decreasing factor $z(y) = e^{x(y)} = x(y) / (y e^{-y}) \in (1, e)$ for $y > 1$.
- [`Papers/arxiv_2311_03069/FirstOrderPade.lean`](Papers/arxiv_2311_03069/FirstOrderPade.lean) (Section 2, Theorem 2.1): First-order rational Padé approximations $f_0, f_1, f_2$ to $\ln z$ on $(1, e)$ and two-sided bounds $1 < z_1(Y) < z(y) < z_2(Y) < z_0(Y) < e$ for $Y = y e^{-y} \in (0, e^{-1})$.
- [`Papers/arxiv_2311_03069/HigherOrderPade.lean`](Papers/arxiv_2311_03069/HigherOrderPade.lean) (Section 2, Theorem 2.2): Higher-order rational Padé approximations $f_1, f_2, f_3$ to $\ln z$ on $(1, e)$, regularized quadratic root formulas removing the $0/0$ indeterminacies at $c_i Y = a_i$ ($i = 1, 2, 3$), and two-sided bounds $1 < \tilde{z}_1^{\mathrm{reg}}(Y) < z(y) < \tilde{z}_j^{\mathrm{reg}}(Y) < e$ ($j = 2, 3$).
- [`Papers/arxiv_2311_03069/LambertWBounds.lean`](Papers/arxiv_2311_03069/LambertWBounds.lean) (Section 2, Eq. ($\star$), Corollary 2.3, Eq. ($\star\star$), Eq. (ser), Corollary 2.4): Stewart's two-sided inequalities on $W_0(-y e^{-y})$ for $y > 1$, repaired first-order and higher-order Padé bounds on $[-e^{-1}, 0]$ (plus ordering on $(0, \infty)$ and counterexamples for the unguarded preprint inequalities), the Hoorfar–Hassani upper bound, and the Maclaurin series expansion of $W_0(X)$.
- [`Papers/arxiv_2311_03069/LotkaVolterraBounds.lean`](Papers/arxiv_2311_03069/LotkaVolterraBounds.lean) (Section 1, Eqs. (1.1)–(1.2) and (1.4)–(1.5)): Nondimensionalization of the classical two-species Lotka–Volterra predator–prey system, conservation of the Lyapunov invariant, return-map and extremal bounds for prey and predator populations, and an `ODE.globalSolution` witness.
- [`Papers/arxiv_2311_03069/GeneralPredatorPrey.lean`](Papers/arxiv_2311_03069/GeneralPredatorPrey.lean) (Section 3, Eqs. (3.1), (3.3)–(3.4), Theorem 3.1): Unit-$q$ rescaling of the general predator–prey system, generalized Lyapunov integral $V_c(X, S)$ and its orbital derivative along trajectories, repaired two-sided intersection bounds, and a counterexample for the unnegated upper $W_0$ argument.
- [`Papers/arxiv_2311_03069/RosenzweigMacArthur.lean`](Papers/arxiv_2311_03069/RosenzweigMacArthur.lean) & [`Papers/arxiv_2311_03069/RosenzweigMacArthurWitness.lean`](Papers/arxiv_2311_03069/RosenzweigMacArthurWitness.lean) (Section 3, Eqs. (3.6), (3.8), Corollary 3.2): Nondimensionalization of the Rosenzweig–MacArthur model, characterization $a < h(s) < h(\lambda)$ on $(0, \lambda) \iff 2\lambda + a \le 1$, repaired predator minimum bounds, concrete `ODE.globalSolution` trajectory witness, and counterexample when $2\lambda + a > 1$.
- [`Papers/arxiv_2311_03069/Coexistence.lean`](Papers/arxiv_2311_03069/Coexistence.lean) (Section 3, Eq. (3.9), Statement 3.3): Nondimensionalization of the multi-predator Holling type II system and proof of the Söderbacka–Petrov competitive-exclusion theorem showing exponential extinction of inferior predators.
