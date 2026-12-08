# Approximation-Free Control for Unknown Systems with Performance and Input Constraints (`arXiv:2304.11198v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Pankaj K Mishra and Pushpak Jagtap, *Approximation-free control
for unknown systems with performance and input constraints* (`arXiv:2304.11198v1`).

## Scope & Verification

All definitions, standing assumptions, recursive feasibility conditions, intermediate lemmas
(Lemmas 1–5), main prescribed-performance tracking theorem (Theorem 1), viable initial-state
space corollary (`feasibleInitialStateSet`), and Section V benchmark examples in the compiled LaTeX
source (`main.tex`) are formalized and proved under **standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s. Minor mathematical
discrepancies in the source text are documented collegially with compiling counterexamples and
proved repairs under [Formalization Notes](#formalization-notes) below.

## Source & Attribution

- **Title**: *Approximation-free control for unknown systems with performance and input constraints*
- **Author(s)**: Pankaj K Mishra, Pushpak Jagtap
- **Copyright**: Copyright © 2023 Pankaj K Mishra, Pushpak Jagtap (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11198 (`arXiv:2304.11198v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an
  AI-generated mathematical formalization adapted from the source preprint. No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Module Structure

- [`Papers/arxiv_2304_11198/`](Papers/arxiv_2304_11198/): top-level module re-exporting the four
  submodules below.
- [`Papers/arxiv_2304_11198/Controller.lean`](Papers/arxiv_2304_11198/Controller.lean): prescribed performance function
  $\psi_i(t)$, normalized auxiliary error $\theta_i = z_i / \psi_i$, approximation-free control
  law $\upsilon_i$, its analytical derivative $\phi_i$, bounds $\underline{\phi}_i, \bar{\phi}_i$,
  and Properties $(P1)$–$(P3)$.
- [`Papers/arxiv_2304_11198/System.lean`](Papers/arxiv_2304_11198/System.lean): pure-feedback $n$-th order system dynamics
  Eq. (1) on $[0, \infty)$, Assumptions 1–4, backstepping errors $z_i$, recursive feasibility
  parameters $(\delta_i, \varphi_i, r_i)$, feasibility conditions Eq. (16) and
  Eq. (20), parametrized initial bounds $p_i = |z_i(0)| + \Delta_i$, and closed-loop
  error derivatives Eqs. (21)–(22).
- [`Papers/arxiv_2304_11198/Stability.lean`](Papers/arxiv_2304_11198/Stability.lean): Lemmas 1–5, Theorem 1,
  and the viable initial-state set corollary (`feasibleInitialStateSet`,
  `theorem1_of_mem_feasibleInitialStateSet`).
- [`Papers/arxiv_2304_11198/Examples.lean`](Papers/arxiv_2304_11198/Examples.lean): verification of standing assumptions,
  recursive feasibility, viable initial-state sets $(C1)$–$(C2)$ in Eq. (63), and Theorem 1 for
  Section V Examples 1 and 2, an unconditional $n = 2$ joint-hypothesis witness
  (`theorem1_nonvacuity_witness`, `theorem1_nonvacuity_applied`), and compiling counterexamples
  supporting [Formalization Notes](#formalization-notes).

## Source-to-Lean Fidelity Table

| Source item (`main.tex` line) | Lean declaration(s) | Hypotheses: source vs Lean | Conclusion: source vs Lean | Definitions used | Fidelity rules checked | Verdict |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Eq. (1) (`main.tex:132-136`) | `IsPureFeedbackSolution`, `isPureFeedbackSolution_of_hasDerivAt` (`System.lean`) | System dimension `n : ℕ`, drift `f`, gain `g`, disturbance `d`, input `u`, state trajectory `ξ : ℝ → Fin n → ℝ`. | `ξ` is right-differentiable on `[0, ∞)` (`HasDerivWithinAt ... (Set.Ici 0) t`) and satisfies $\dot{\xi}_i = f_i(\bar{\xi}_i) + g_i(\bar{\xi}_i)\xi_{i+1} + d_i$ for $i < n - 1$ and $\dot{\xi}_{n-1} = f_{n-1}(\bar{\xi}_{n-1}) + g_{n-1}(\bar{\xi}_{n-1})u + d_{n-1}$. | `EuclideanSpace ℝ (Fin (i.1 + 1))`, `prefixVec`, `HasDerivWithinAt` | Canonical Euclidean prefix carriers; uses `[0, ∞)` domain derivative and corrects $f_i(\bar{\xi}_n) \mapsto f_n(\bar{\xi}_n)$ matching Eq. (22). | `FAITHFUL` |
| Assumption 1 (`main.tex:144-152`) | `HasLinearGrowthBound`, `linearGrowthBound_map_zero` (`System.lean`) | Known constants `k : Fin n → ℝ` and drift vector fields `f`. | $\lvert f_i(\bar{\xi}_i) \rvert \le k_i \Vert \bar{\xi}_i \Vert$ for all $i$ and $\bar{\xi}_i \in \mathbb{R}^{i+1}$ (implying $f_i(\bar{0}_i) = 0$). | `EuclideanSpace ℝ (Fin (i.1 + 1))`, `norm` | Exact Euclidean norm bound matching Assumption 1 and used in the Cauchy–Schwarz step of the stability analysis. | `FAITHFUL` |
| Assumption 2 (`main.tex:154-160`) | `HasGainBounds` (`System.lean`) | Known gain bounds `gLower gUpper : Fin n → ℝ` and gain fields `g`. | $0 \le \underline{g}_i \le g_i(\bar{\xi}_i) \le \bar{g}_i$ for all $i$ and $\bar{\xi}_i$. | `EuclideanSpace ℝ (Fin (i.1 + 1))` | Includes nonnegativity $0 \le \underline{g}_i$ explicitly so $\bar{g}_i = 0$ edge cases are non-vacuous. | `FAITHFUL` |
| Assumption 3 (`main.tex:162-167`) | `HasTrajectoryBounds`, `hasTrajectoryBounds_of_hasDerivAt` (`System.lean`) | Reference `yd`, derivative `yd'`, and bounds `vBar0 r0 : ℝ`. | `yd, yd'` continuous on `[0, ∞)`, `HasDerivWithinAt yd (yd' t) (Set.Ici 0) t`, $\lvert y_d(t) \rvert \le \bar{v}_0$, and $\lvert \dot{y}_d(t) \rvert \le r_0$ for $t \ge 0$. | `ContinuousOn`, `HasDerivWithinAt`, `Set.Ici` | Exact `[0, ∞)` domain differentiability without global `deriv` totalization artifacts. | `FAITHFUL` |
| Assumption 4 (`main.tex:169-174`) | `HasDisturbanceBounds` (`System.lean`) | Disturbances `d : Fin n → ℝ → ℝ` and bounds `dBar : Fin n → ℝ`. | $\lvert d_i(t) \rvert \le \bar{d}_i$ for all $i$ and $t \ge 0$. | `Set.Ici` | Exact uniform disturbance bound on `[0, ∞)`. | `FAITHFUL` |
| Eqs. (3)–(5) (`main.tex:185-199`) | `perfFun`, `perfFun_mem_Icc`, `deriv_perfFun_mem_Icc`, `deriv_perfFun_div_perfFun_mem_Icc` (`Controller.lean`) | $0 < q \le p$, $0 < \mu$, and $t \ge 0$. | $\psi(t) = (p - q)e^{-\mu t} + q \in [q, p]$, $\dot{\psi}(t) \in [-\mu(p - q), 0]$, and $\dot{\psi}(t)/\psi(t) \in [-\mu(p - q)/p, 0]$. | `Real.exp`, `Set.Icc`, `HasDerivAt`, `deriv` | Proved unconditionally on `[0, ∞)`; guards division by $\psi(t) > 0$ via `perfFun_pos`. | `FAITHFUL` |
| Eqs. (6), (9), and (23) (`main.tex:207-215, 389`) | `openUnitInterval`, `auxError`, `hasDerivAt_auxError`, `auxError_deriv_rewrite` (`Controller.lean`) | $z, \psi : \mathbb{R} \to \mathbb{R}$ differentiable at $t$ with $\psi(t) \ne 0$. | $\theta(t) = z(t)/\psi(t) \in (-1, 1) \iff \lvert z(t) \rvert < \psi(t)$ (for $\psi(t) > 0$) and $\dot{\theta}(t) = (\dot{z}(t) - \theta(t)\dot{\psi}(t))/\psi(t)$. | `Set.Ioo`, `HasDerivAt` | Exact quotient differentiation and equivalence between $\lvert z \rvert < \psi$ and $\theta \in (-1, 1)$. | `FAITHFUL` |
| Eqs. (2), (7), (10), and (12)–(15) (`main.tex:216-248`) | `backstepError`, `virtualInput`, `approxFreeCtrl`, `ctrlGain`, `phiLower`, `phiUpper`, `ctrlGain_mem_Icc`, `ctrlGain_mem_Ico_of_lt`, `ctrlGain_mem_Ioc_of_gt`, `ctrlGain_neg`, `abs_approxFreeCtrl_lt`, `tendsto_approxFreeCtrl_one`, `tendsto_approxFreeCtrl_neg_one` (`Controller.lean`, `System.lean`) | $\bar{v}_i > 0$, $c_i > 0$, and $\theta_i \in (-1, 1)$. | $\upsilon_i(\theta_i) = -\frac{2\bar{v}_i}{\pi}\arctan(\frac{\pi}{2c_i}\tan(\frac{\pi}{2}\theta_i))$ satisfies $(P1)$ $\phi_i(\theta_i) \in [\underline{\phi}_i, \bar{\phi}_i]$ (and sharp half-open/singleton images), $(P2)$ $\phi_i(\theta_i) < 0$, $(P3)$ $\lvert \upsilon_i(\theta_i) \rvert < \bar{v}_i$, and $\lim_{\theta_i \to \pm 1^\mp} \upsilon_i(\theta_i) = \mp \bar{v}_i$. | `Real.tan`, `Real.arctan`, `Real.cos`, `Set.Icc`, `Set.Ico`, `Set.Ioc`, `Filter.Tendsto`, `nhdsWithin` | Replaces erroneous left-open $(\underline{\phi}_i, \bar{\phi}_i]$ in Eq. (11) with sharp branch-wise intervals (Formalization Note 1). | `SOURCE_NOTE_REPAIRED (with counterexample in README.md ## Formalization Notes)` |
| Eqs. (16)–(22) (`main.tex:253-325`) | `feasibilityDelta`, `feasibilityPhi`, `feasibilityRate`, `IsFeasibleDesign`, `IsInitiallyWithinBounds`, `parametrizedP`, `virtualInputDeriv`, `backstepErrorDeriv`, `hasDerivWithinAt_backstepError_and_virtualInput`, `backstepErrorDeriv_of_lt`, `backstepErrorDeriv_last` (`System.lean`) | Standing parameters and right-differentiable solution `ξ` on `[0, ∞)` with $\theta_j(t) \in (-1, 1)$ for $j \le i$. | Defines $\delta_i, \varphi_i, r_i$, recursive feasibility $\varphi_i < (\bar{g}_i + \underline{g}_i)\bar{v}_i + \mu_i(q_i - p_i)$, initial bound $\lvert z_i(0) \rvert < p_i$, parametrized $p_i = \lvert z_i(0) \rvert + \Delta_i$, and proves $\dot{\upsilon}_i, \dot{z}_i$ match Eqs. (8) and (21)–(22). | `EuclideanSpace`, `Fin`, `HasDerivWithinAt` | Simultaneous structural induction on $i < n$ proves differentiability on `[0, ∞)` and exact derivative formulas. | `FAITHFUL` |
| Lemma 1 (`main.tex:327-357`) | `lemma1_signal_bounds` (`Stability.lean`) | Assumptions 1–4, design parameter positivity, `IsFeasibleDesign`, $\lvert z_j(t) \rvert < \psi_j(t)$ for $j \le i$. | $\lvert \upsilon_j(t) \rvert < \bar{v}_j$, $\lvert \xi_j(t) \rvert < p_j + \bar{v}_j$, and $\Vert \bar{\xi}_i(t) \Vert \le \Vert \delta_i \Vert$, plus uniform bounds on $f_i, g_i, \dot{z}_i, \dot{\theta}_i, \dot{\upsilon}_i$ on $[0, t^*)$. | `EuclideanSpace`, `norm_le_norm_of_abs_le` | Combines Property $(P3)$ with the error and state bounds on $[0, t^*)$. | `FAITHFUL` |
| Lemma 2 (`main.tex:362-383`) | `lemma2_bounds` (`Stability.lean`) | $0 < q_j \le p_j$, $\bar{v}_j > 0$, $\lvert y_d(t) \rvert \le \bar{v}_0$, and $\lvert z_j(t) \rvert < \psi_j(t)$ for $j \le i$. | $\lvert \xi_j(t) \rvert < p_j + \bar{v}_j$ for $j \le i$ and $\Vert \bar{\xi}_i(t) \Vert \le \Vert \delta_i \Vert$. | `EuclideanSpace`, `Finset.sum_le_sum` | Coordinatewise triangle inequalities lifted to Euclidean $L^2$ norm. | `FAITHFUL` |
| Lemma 3 (`main.tex:385-456`) | `lemma3_virtualInputDeriv_bound` (`Stability.lean`) | Assumptions 1–4, design parameter positivity, `IsFeasibleDesign`, `IsPureFeedbackSolution`, $\lvert z_j(t) \rvert < \psi_j(t)$ for $j \le i$. | $\lvert \dot{z}_i(t) \rvert \le \varphi_i$ and $\lvert \dot{\upsilon}_i(t) \rvert \le r_i$. | `HasDerivWithinAt`, `ctrlGain_neg`, `abs_ctrlGain_le_abs_phiLower` | Uses non-strict $\lvert \dot{z}_i(t) \rvert \le \varphi_i$ (Formalization Note 2) to deduce $\lvert \dot{\upsilon}_i(t) \rvert \le r_i$. | `SOURCE_NOTE_REPAIRED (with counterexample in README.md ## Formalization Notes)` |
| Lemma 4 (`main.tex:460-523`) | `lemma4_upper_transgression` (`Stability.lean`) | $t_1 > 0$, $\theta_i(0) \in (-1, 1)$, $\theta_i(t) < 1$ on $[0, t_1)$, $z_i(t_1) = \psi_i(t_1)$. | $\dot{z}_i(t_1) \ge \mu_i(q_i - p_i)$, arbitrarily close $\tau < t_1$ with $\dot{z}_i(\tau) > \mu_i(q_i - p_i)$, and $\limsup_{t \uparrow t_1} \dot{z}_i(t) \ge \mu_i(q_i - p_i)$. | `Filter.limsup`, `nhdsWithin`, `exists_hasDerivAt_eq_slope` | Mean Value Theorem on $[t', t_1)$ exhibits $\tau \in (t', t_1)$ with $\dot{z}_i(\tau) > \mu_i(q_i - p_i)$, matching Eq. (37). | `FAITHFUL` |
| Lemma 5 (`main.tex:491-515`) | `lemma5_lower_transgression` (`Stability.lean`) | $t_1 > 0$, $\theta_i(0) \in (-1, 1)$, $\theta_i(t) > -1$ on $[0, t_1)$, $z_i(t_1) = -\psi_i(t_1)$. | $\dot{z}_i(t_1) \le -\mu_i(q_i - p_i)$, arbitrarily close $\tau < t_1$ with $\dot{z}_i(\tau) < -\mu_i(q_i - p_i)$, and $\liminf_{t \uparrow t_1} \dot{z}_i(t) \le -\mu_i(q_i - p_i)$. | `Filter.liminf`, `nhdsWithin`, `exists_hasDerivAt_eq_slope` | Symmetric Mean Value Theorem argument matching Eq. (39) without assuming existence of $\lim_{t \uparrow t_1} \dot{z}_i(t)$ (the lower-boundary proof typos in Formalization Notes 6–7 occur in Section IV-B's proof of Theorem 1, not in Lemma 5 itself). | `FAITHFUL` |
| Theorem 1 & viable initial-state set (`main.tex:125, 159, 273-293, 517-589, 606-617`) | `theorem1_pic_tracking`, `feasibleInitialStateSet`, `theorem1_of_mem_feasibleInitialStateSet` (`Stability.lean`) | $n > 0$, Assumptions 1–4, parameter positivity, `IsFeasibleDesign` (or $x_0 \in \mathrm{feasibleInitialStateSet}$ with $\Delta_i \ge q_i$), `IsInitiallyWithinBounds`, `IsPureFeedbackSolution`. | For all $t \ge 0$ and $i < n$: $\lvert z_i(t) \rvert < \psi_i(t)$, $\lvert \upsilon_i(t) \rvert < \bar{v}_i$, $\lvert \xi_i(t) \rvert < p_i + \bar{v}_i$, and uniform bounds on all closed-loop signals. | `sInf`, `HasDerivWithinAt`, `Set.Ici` | Strong induction on $i < n$ using minimal-violation time $t_1 = \inf \{t \ge 0 \mid \lvert z_i(t) \rvert \ge \psi_i(t)\}$ and Lemmas 1–5 (incorporating the Section IV-B proof repairs in Formalization Notes 6–7). | `FAITHFUL` |
| Section V, Example 1: dynamics Eq. (62) & feasibility Eq. (63) (`main.tex:593-641`) | `exFeasibleCond1`, `exFeasibleCond2`, `mem_feasibleInitialStateSet_fin2_iff`, `ex1_hasLinearGrowthBound`, `ex1_hasGainBounds`, `ex1_hasTrajectoryBounds`, `ex1_hasDisturbanceBounds`, `ex1_isInitiallyWithinBounds`, `ex1_isFeasibleDesign`, `ex1_parametrizedP_eq`, `ex1_mem_feasibleInitialStateSet`, `ex1_theorem1_applied` (`Examples.lean`) | Inverted-pendulum system (Eq. (62), introduced as prose *Example 1* rather than a numbered Example environment) with $\xi(0) = (-0.5, 1)$, $k = (0, 9.8\sqrt{2})$, $\bar{v} = (4.5, 8)$, $p = (1, 1.4)$ (and exact $p_2 = 1.35$ for $\Delta_2 = 0.1$), $q = (0.05, 0.05)$, $\mu = (0.9, 1)$, $c = (\pi/2, \pi/2)$. | Verifies Assumptions 1–4, initial condition Eq. (20), recursive feasibility Eq. (63), membership in `feasibleInitialStateSet`, and Theorem 1 guarantees $\lvert z_1(t) \rvert < \psi_1(t)$, $\lvert \upsilon(t) \rvert < 8$. | `Real.sin`, `Real.cos`, `Real.sqrt`, `theorem1_pic_tracking` | Verifies both stated $p_2 = 1.4$ ($\Delta_2 = 0.15$) and exact $p_2 = 1.35$ ($\Delta_2 = 0.1$, Formalization Note 3). | `SOURCE_NOTE_REPAIRED (with counterexample in README.md ## Formalization Notes)` |
| Section V, Example 2: dynamics Eq. (64) & joint witness (`main.tex:643-655`) | `ex2_hasLinearGrowthBound`, `ex2_hasGainBounds`, `ex2_hasTrajectoryBounds`, `ex2_hasDisturbanceBounds`, `ex2_isInitiallyWithinBounds`, `ex2_isFeasibleDesign_stated`, `ex2_isFeasibleDesign_sharp`, `ex2_parametrizedP_eq`, `ex2_mem_feasibleInitialStateSet`, `ex2_theorem1_applied`, `theorem1_nonvacuity_witness`, `theorem1_nonvacuity_applied` (`Examples.lean`) | Second-order system (Eq. (64), introduced as prose *Example 2*) with $\xi(0) = (0.5, -0.8)$, $k = (0.5, \sqrt{2})$ (and stated $(0.5, 1)$), $\bar{v} = (1, 16)$, $p = (1, 0.4)$, $q = (0.08, 0.01)$, $\mu = (0.9, 0.5)$, $c = (\pi/2, \pi/2)$. | Verifies Assumptions 1–4, initial condition, recursive feasibility (both stated and sharp $k$), viable initial-state membership, Theorem 1 application, and an unconditional $n = 2$ non-vacuity witness. | `Real.sin`, `Real.cos`, `Real.sqrt`, `theorem1_pic_tracking` | Uses $p_2 = 0.4$ from $\psi_2(t)$ (Formalization Note 4) and sharp Euclidean $k_2 = \sqrt{2}$ (Formalization Note 5). | `SOURCE_NOTE_REPAIRED (with counterexample in README.md ## Formalization Notes)` |

## Formalization Notes

During formalization of `arXiv:2304.11198v1` (`main.tex`), we observed the
following minor mathematical and typographical discrepancies in the source preprint. Each
discrepancy is accompanied by a compiling counterexample (proved under standard Lean axioms) and
its sharp repair:

1. **Left-endpoint openness and $c_i = \pi/2$ degeneracy in Eq. (11) (`main.tex:241`, `arXiv:2304.11198v1`)**:
   - *Source statement*: Equation (11) states that for every $c_i > 0$ and
     $\theta_i \in (-1, 1)$, the control derivative
     $\phi_i(\theta_i) = -\frac{\pi \bar{v}_i}{2 c_i} \frac{\sec^2(\frac{\pi}{2}\theta_i)}{1 + (\frac{\pi}{2 c_i}\tan(\frac{\pi}{2}\theta_i))^2}$
     lies in the half-open interval $\Omega_i = (\underline{\phi}_i, \bar{\phi}_i]$.
   - *Discrepancy*: For $0 < c_i < \pi/2$, at $\theta_i = 0$ we have
     $\phi_i(0) = -\frac{\pi \bar{v}_i}{2 c_i} = \underline{\phi}_i \notin (\underline{\phi}_i, \bar{\phi}_i]$
     (when $c_i > \pi/2$, $\phi_i(0) = \bar{\phi}_i \in (\underline{\phi}_i, \bar{\phi}_i]$, whereas
     the minimum $\underline{\phi}_i$ is approached only in the limit $|\theta_i| \to 1^-$).
     Moreover, at $c_i = \pi/2$, $\underline{\phi}_i = \bar{\phi}_i = -\bar{v}_i$, so
     $(\underline{\phi}_i, \bar{\phi}_i] = \emptyset$ while $\phi_i(\theta_i) = -\bar{v}_i$ is
     constant on $(-1, 1)$.
   - *Counterexamples & repair*: Proved in
     `Papers.arxiv_2304_11198.counterexample_eq_vidrange_left_endpoint` ($\bar{v}=1, c=1, \theta=0$)
     and `Papers.arxiv_2304_11198.counterexample_eq_vidrange_degenerate`
     ($\bar{v}=1, c=\pi/2, \theta=0$). The sharp image interval is $[\underline{\phi}_i, \bar{\phi}_i)$
     for $0 < c_i < \pi/2$, $(\underline{\phi}_i, \bar{\phi}_i]$ for $c_i > \pi/2$, and $\{-\bar{v}_i\}$
     for $c_i = \pi/2$, all contained in $[\underline{\phi}_i, \bar{\phi}_i]$, formalized in
     `Papers.arxiv_2304_11198.ctrlGain_mem_Icc`,
     `Papers.arxiv_2304_11198.ctrlGain_mem_Ico_of_lt`, and
     `Papers.arxiv_2304_11198.ctrlGain_mem_Ioc_of_gt`.

2. **Strict vs. non-strict bound $|\dot{z}_i| \le \varphi_i$ in Eqs. (26) and (36) (`main.tex:393, 446`, `arXiv:2304.11198v1`)**:
   - *Source statement*: Equations (26) and (36) in the proof of Lemma 3 write the strict
     inequality $|\dot{z}_i| < \varphi_i$.
   - *Discrepancy*: Under the standing assumptions $0 \le \underline{g}_i \le g_i(\bar{\xi}_i) \le \bar{g}_i$
     and $|\upsilon_i| < \bar{v}_i$, if $\bar{g}_i = 0$ (or if the remaining terms vanish while
     $\bar{g}_i |\upsilon_i| < \bar{g}_i \bar{v}_i$ degenerates to $0 < 0$), equality
     $|\dot{z}_i| = \varphi_i$ holds.
   - *Counterexample & repair*: Proved in `Papers.arxiv_2304_11198.counterexample_strict_zdot_bound`
     for the zero $1$-dimensional system. The non-strict bound $|\dot{z}_i| \le \varphi_i$ holds
     unconditionally under all standing assumptions and is formalized in
     `Papers.arxiv_2304_11198.lemma3_virtualInputDeriv_bound` (Lemma 3), which suffices
     for Lemmas 4–5 and Theorem 1.

3. **Parametrized bound $p_2 = |z_2(0)| + \Delta_2$ in Example 1 (`main.tex:601`, `arXiv:2304.11198v1`)**:
   - *Source statement*: In Example 1 (`main.tex:600-601`), $\xi(0) = (-0.5, 1)$, $y_d(0) = 0$,
     $p_1 = 1$, $\bar{v}_1 = 4.5$, $c_1 = \pi/2$, and the prose writes *"where $p_2 = 1.4, q_2 = 0.05$
     and $\mu_2 = 1$. Here, $p_2$ is chosen as $p_2 = |z_2(0)| + \Delta_2$, with $\Delta_2 = 0.1$."*
   - *Discrepancy*: At $\xi(0) = (-0.5, 1)$, we have $\theta_1(0) = -0.5$,
     $\upsilon_1(0) = 2.25 = 9/4$, and $z_2(0) = 1 - 2.25 = -1.25$, so
     $|z_2(0)| + \Delta_2 = 1.25 + 0.1 = 1.35 = 27/20 \ne 1.4$ (whereas $p_2 = 1.4$ corresponds
     to rounding $1.35$ up or taking $\Delta_2 = 0.15$).
   - *Counterexample & repair*: Proved in `Papers.arxiv_2304_11198.counterexample_ex1_prose_p2`,
     `Papers.arxiv_2304_11198.ex1_parametrizedP_eq` ($p = (1, 27/20)$ at $\Delta = (0.5, 0.1)$), and
     `Papers.arxiv_2304_11198.ex1_parametrizedP_of_delta15` ($p = (1, 1.4)$ at $\Delta = (0.5, 0.15)$);
     both $p_2 = 1.35$ and $p_2 = 1.4$ satisfy $|z_2(0)| = 1.25 < p_2$ and Eq. (16)
     (`Papers.arxiv_2304_11198.ex1_mem_feasibleInitialStateSet`,
     `Papers.arxiv_2304_11198.ex1_isFeasibleDesign`).

4. **Prose parameter $p_2 = 0.3$ and initial point $(0.2, -0.8)$ in Example 2 (`main.tex:650`, `arXiv:2304.11198v1`)**:
   - *Source statement*: In Example 2, the initial state is $\xi(0) = [0.5, -0.8]^T$ and the
     performance function formula specifies $\psi_2(t) = (0.4 - 0.01)e^{-0.5 t} + 0.01$
     (corresponding to $p_2 = 0.4$), whereas the prose writes *"here $p_2 = 0.3$ is chosen in
     accordance with $\Delta_2 = 0.1$"* and later writes that the feasible set *"contains
     $(0.2, -0.8)$"*.
   - *Discrepancy*: At $\xi(0) = [0.5, -0.8]^T$ with $y_d(0) = 0$, $p_1 = 1$, $\bar{v}_1 = 1$, and
     $c_1 = \pi/2$, we have $z_1(0) = 0.5$, $\theta_1(0) = 0.5$, $\upsilon_1(0) = -0.5$, and
     $z_2(0) = \xi_2(0) - \upsilon_1(0) = -0.3$, so $|z_2(0)| = 0.3$ and
     $p_2 = |z_2(0)| + \Delta_2 = 0.3 + 0.1 = 0.4$ (while $|z_2(0)| < 0.3$ fails).
   - *Counterexample & repair*: Proved in `Papers.arxiv_2304_11198.counterexample_ex2_prose_p2`
     and verified with $\xi(0) = (0.5, -0.8)$ and $p_2 = 0.4$ in
     `Papers.arxiv_2304_11198.ex2_isInitiallyWithinBounds` and
     `Papers.arxiv_2304_11198.ex2_mem_feasibleInitialStateSet`.

5. **Stated Lipschitz constant $k_2 = 1$ in Example 2 (`main.tex:650`, `arXiv:2304.11198v1`)**:
   - *Source statement*: In Example 2 (`main.tex:646, 650`), $f_2(\xi_1, \xi_2) = \sin(\xi_1) + \xi_2$
     and the prose states $k_1 = 0.5, k_2 = 1$ for Assumption 1 (`main.tex:144-152`),
     which requires $|f_2(\bar{\xi}_2)| \le k_2 \|\bar{\xi}_2\|_2$.
   - *Discrepancy*: Under the Euclidean norm $\|\bar{\xi}_2\|_2 = \sqrt{\xi_1^2 + \xi_2^2}$, at
     $\bar{\xi}_2 = (\pi/2, \pi/2)^T$ we have
     $|f_2(\pi/2, \pi/2)| = 1 + \pi/2 > \pi/\sqrt{2} = 1 \cdot \|(\pi/2, \pi/2)^T\|_2$ (the sharp
     Euclidean bound is $|f_2(\bar{\xi}_2)| \le |\xi_1| + |\xi_2| \le \sqrt{2}\,\|\bar{\xi}_2\|_2$).
   - *Counterexample & repair*: Proved in `Papers.arxiv_2304_11198.counterexample_ex2_stated_k2`.
     Using the sharp Euclidean constant $k_2 = \sqrt{2}$ (`Papers.arxiv_2304_11198.ex2KSharp`),
     both Assumption 1 (`Papers.arxiv_2304_11198.ex2_hasLinearGrowthBound`) and recursive
     feasibility Eq. (16) (`Papers.arxiv_2304_11198.ex2_isFeasibleDesign_sharp`) hold.

6. **Omitted disturbance bound $-\bar{d}_i$ in lower derivative bound Eq. (42) (`main.tex:535`, `arXiv:2304.11198v1`)**:
   - *Source statement*: Equation (42) in Section IV-B (`main.tex:535`) writes
     $\dot{z}_i > -k_i \|\delta_i\| - \bar{g}_i p_{i+1} + g_i(\bar{\xi}_i)\upsilon_i - \dot{\upsilon}_{i-1}$.
   - *Discrepancy*: From Eq. (21) and $|d_i(t)| \le \bar{d}_i$, the lower bound carries an
     additional $-\bar{d}_i$ term (as written in Eq. (44) at `main.tex:540` and Eq. (54)
     at `main.tex:566`). Whenever $\bar{d}_i > 0$ and $d_i(t) = -\bar{d}_i$ while
     $f_i = z_{i+1} = \dot{\upsilon}_{i-1} = 0$, we have $\dot{z}_i = g_i \upsilon_i - \bar{d}_i < g_i \upsilon_i$.
   - *Counterexample & repair*: Proved in
     `Papers.arxiv_2304_11198.counterexample_prfl1_missing_dBar`; the corrected lower bound
     including $-\bar{d}_i$ is proved and used in
     `Papers.arxiv_2304_11198.theorem1_pic_tracking`.

7. **Typographical index and limit-notation typos (`main.tex:136, 556, 561`, `arXiv:2304.11198v1`)**:
   - Equation (1) (`main.tex:136`) prints $f_i(\bar{\xi}_n)$ in place of $f_n(\bar{\xi}_n)$
     in the $n$-th subsystem equation (corrected by the authors in Eq. (22) at
     `main.tex:311`).
   - In Section IV-B (Proof for Theorem 1), Eqs. (50) (`main.tex:556`)
     and (52) (`main.tex:561`) print the lower-boundary approach limit as
     $(z_i + \psi_i) \uparrow 0$ instead of $(z_i + \psi_i) \downarrow 0$ (as in Eq. (48)),
     and Eq. (50) prints a duplicate $\dot{z}_i$ factor before $\dot{\upsilon}_{i-1}$.

8. **Simulation plot files (`main.tex:618-641`, `arXiv:2304.11198v1`)**:
   - The compiled source `main.tex` references four MATLAB simulation plots (`feas.pdf`,
     `trackk.pdf`, `error.pdf`, `inp.pdf`) that are omitted from the `arXiv:2304.11198v1` LaTeX
     source archive. All mathematical definitions and benchmark claims in Section V—including the
     2D feasible initial-state region Eq. (63) and Examples 1 and 2—are fully stated in
     the LaTeX source and formalized directly.
