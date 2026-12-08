# Boundary Control and Observer Design Via Backstepping for a Coupled Parabolic-Elliptic System

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2309.00093v1` (2023-08-31) in `namespace Papers.arxiv_2309_00093`, proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All references below refer strictly to the compiled text of `autosam.tex` (`arXiv:2309.00093v1`, 2023-08-31, lines 1–1252). Each mathematical discrepancy under the paper's standing assumptions is accompanied by a compiling Lean 4 counterexample and an amended theorem in `namespace Papers.arxiv_2309_00093`.

---

### 1. Uncontrolled Stability Criterion: Missing Sign Conditions (`0 < γ`, `0 ≤ α * β`)

- **Source location**: Section 2, Corollary 2.3 (eq. (14), `autosam.tex:203–210`).
- **Source statement**: Under the standing assumptions $\rho, \alpha, \beta, \gamma \in \mathbb{R}$, $\alpha, \beta \neq 0$, and $\gamma \neq -(n\pi)^2$ ($n \in \mathbb{N}$), the uncontrolled system (1)–(4) is asserted to be exponentially stable if and only if $\rho > \alpha\beta / \gamma$, with decay rate bounded by $\rho - \alpha\beta / \gamma$.
- **Note**: The condition $\rho > \alpha\beta / \gamma$ is equivalent only to $\lambda_0 < 0$ for the zeroth eigenvalue $\lambda_n = -\rho + \frac{\alpha\beta}{\gamma + (n\pi)^2} - (n\pi)^2$. Without sign restrictions on $\gamma$ and $\alpha\beta$, $\lambda_0$ need not be the supremum $\max_n \lambda_n$:
  1. When $\gamma > 0$ and $\alpha\beta < 0$, the term $\frac{\alpha\beta}{\gamma + (n\pi)^2}$ increases toward $0$ as $n$ grows. Taking $\rho = -150, \alpha = 1, \beta = -1000, \gamma = 1$ gives $\lambda_0 = -850 < 0$ ($\rho > \alpha\beta / \gamma$) while $\lambda_1 = 150 - \frac{1000}{1+\pi^2} - \pi^2 > 34 > 0$, so `coupledSemigroup` is not uniformly exponentially stable (`cor2_counterexample_neg_coupling`).
  2. When $\gamma < 0$ and $\alpha\beta > 0$, choosing $\gamma$ slightly above $-\pi^2$ makes $\gamma + \pi^2 > 0$ small. Taking $\rho = 0, \alpha = 1, \beta = 1, \gamma = -9.85$ gives $\gamma \neq -(n\pi)^2$ for all $n \in \mathbb{N}$ and $\lambda_0 = -\frac{1}{9.85} < 0$ ($\rho > \alpha\beta / \gamma$), while $\lambda_1 = \frac{1}{-9.85 + \pi^2} - \pi^2 > 2 > 0$, so `coupledSemigroup` is not uniformly exponentially stable (`cor2_counterexample_neg_gamma`).
- **Formalization**:
  - General spectral characterization (no sign assumptions): `coupledSemigroup_isUniformlyExponentiallyStable_iff` ($\forall n \in \mathbb{N},\ \lambda_n < 0$).
  - Repaired explicit criterion under `0 < γ` and `0 ≤ α * β`: `coupledSemigroup_isUniformlyExponentiallyStable_iff_of_pos`.
- **Minor notation slips in Section 2**:
  - `autosam.tex:156` prints $\gamma \neq -n\pi^2$ in prose (whereas lines 163 and 168 state the correct $\gamma \neq -(n\pi)^2$).
  - `autosam.tex:208–209` refers to $\rho - \alpha\beta/\gamma$ as "the maximum eigenvalue", whereas the decay rate is $-\lambda_0 = \rho - \alpha\beta/\gamma$ (the maximum eigenvalue is $\lambda_0 = -\rho + \alpha\beta/\gamma$).

---

### 2. State-Feedback Stabilization: Omitted Hypothesis `0 < γ`

- **Source location**: Section 3, Theorem 3.6 (eq. (34), `autosam.tex:391–396`) and Theorem 3.7 (eq. (41), `autosam.tex:440–450`).
- **Source statement**: Whereas Lemma 3.5 (`autosam.tex:372`) explicitly assumes $\gamma > 0$, Theorem 3.6 and Theorem 3.7 drop $\gamma > 0$ from their statements and state the conditions $c_2 + \rho > \frac{|\alpha\beta|}{\gamma}(1 + \|\ell^a\|)(1 + \|k^a\|)$ and (41) with $\gamma$ (not $|\gamma|$) in the denominator.
- **Note**: For $\gamma < 0$, $\frac{|\alpha\beta|}{\gamma} \le 0$, so both printed inequalities hold whenever $c_2 + \rho > 0$, even for unstable open- and closed-loop systems. For $\rho = 0, \alpha = 1, \beta = -10, \gamma = -1, c_2 = 1/100$, all standing assumptions and both printed gain inequalities hold strictly, yet neither `targetCtrlSemigroup` nor `feedbackCtrlSemigroup` is uniformly exponentially stable (`thmStab_counterexample_neg_gamma`).
- **Formalization**: Requiring `0 < γ` in `targetCtrlSemigroup_hasGrowthBound_of_cond`, `targetCtrlSemigroup_isUniformlyExponentiallyStable_of_cond`, and `feedbackCtrlSemigroup_isUniformlyExponentiallyStable_of_erfi_cond`.

---

### 3. Two-Measurement Observer: Missing Sign Conditions (`0 < o₂ + γ`, `0 ≤ α * β`)

- **Source location**: Subsection 4.1, Theorem 4.3 (eq. (63), `autosam.tex:741–747`).
- **Source statement**: With $o_2 > 0$ and $o_2 + \gamma \neq -(n\pi)^2$, the two-measurement error dynamics (45) are asserted to be exponentially stable if and only if $(o_2 + \rho)(o_2 + \gamma) > \alpha\beta$.
- **Note**: The target error dynamics (46) coincide with (1)–(4) with parameters $(o_2 + \rho, \alpha, \beta, o_2 + \gamma)$, so the same spectral caveat as in Section 2 applies:
  1. When $o_2 + \gamma < 0$ and $\alpha\beta > 0$, taking $\rho = -3, \alpha = 1, \beta = 1, \gamma = -2, o_2 = 1$ satisfies $o_2 > 0$, $\gamma \neq -(n\pi)^2$, $o_2 + \gamma = -1 \neq -(n\pi)^2$, and $(o_2 + \rho)(o_2 + \gamma) = 2 > 1 = \alpha\beta$, yet $\tilde{\lambda}_0 = 1 > 0$ (`obs2_counterexample_neg_shifted_gamma`).
  2. When $o_2 + \gamma > 0$ and $\alpha\beta < 0$, taking $\rho = -151, \alpha = 1, \beta = -1000, \gamma = 1, o_2 = 1$ satisfies $0 < o_2, 0 < \gamma, 0 < o_2 + \gamma$, and $(o_2 + \rho)(o_2 + \gamma) = -300 > -1000 = \alpha\beta$, yet $\tilde{\lambda}_1 > 49 > 0$ (`obs2_counterexample_neg_coupling`).
- **Formalization**:
  - General spectral equivalence: `obs2ErrSemigroup_isUniformlyExponentiallyStable_iff`.
  - Amended inequality under `0 < o₂ + γ` and `0 ≤ α * β`: `obs2ErrSemigroup_isUniformlyExponentiallyStable_iff_of_pos`.
- **Minor typographical slips in Subsection 4.1**:
  - `autosam.tex:650` prints $\eta_1(x) = k^b_y(x, 1)$ in the proof step after (57), whereas the theorem statement (48) (line 596) and (57) (line 648) correctly use $\eta_1(x) = -k^b_y(x, 1)$.
  - `autosam.tex:672` refers to "the elliptic equation (46c)" (actually (46b)), and `autosam.tex:738` writes $e^{\tilde{v}}(0, t) = e^v(0, t)$ at $x=1$ instead of $e^{\tilde{v}}(1, t) = e^v(1, t)$ from $k_2(1,1)$ / upper Volterra integral $\int_1^1 = 0$.
  - `autosam.tex:748` retains the placeholder citation `Corollary 2 (of a previous draft)` referring to Corollary 2.3.

---

### 4. Single-Measurement Observer: Omitted `0 < γ` and Factor $\sqrt{o_2 \pi / 2}$ vs $\sqrt{o_2 \pi / 8}$

- **Source location**: Subsection 4.2, Theorem 4.5 (eq. (75), `autosam.tex:885–891`), Corollary 4.7 (`autosam.tex:1003–1010`), Theorem 4.8, and Subsection 4.3 (`autosam.tex:1089–1091`).
- **Discrepancy (a) — Omitted `0 < γ`**: Like Section 3, Theorem 4.5 (eq. (75)), Corollary 4.7, and Theorem 4.8 omit $\gamma > 0$ while keeping $\frac{|\alpha||\beta|}{\gamma}$ signed. For $\rho = 2, \alpha = 1, \beta = -10, \gamma = -1, o_2 = 1/100$, all standing assumptions and both (75) and the Corollary 4.7 inequality hold, yet neither `obs1TargetSemigroup` nor `obs1ErrSemigroup` is uniformly exponentially stable (`obs1_counterexample_neg_gamma`).
- **Discrepancy (b) — Looser constant $\sqrt{o_2 \pi / 2}$ in Corollary 4.7 and Subsection 4.3 simulation parameters**: Corollary 4.7 (`autosam.tex:1007`) prints $\sqrt{o_2 \pi / 2}$ rather than $\sqrt{o_2 \pi / 8}$ from Lemma 3.4 (eqs. (30)–(31)). Although the literal printed Corollary 4.7 inequality remains a valid sufficient condition when $0 < \gamma$ and $0 < o_2$ (proved in `obs1ErrSemigroup_isUniformlyExponentiallyStable_of_erfi_norm_cond`, and with $\|k^a_x(1, \cdot)\|$ substituted by the $M_x$ bound in `obs1ErrSemigroup_isUniformlyExponentiallyStable_of_erfi_cond`, inhabited at $\rho = 2$ by `obs1_erfi_witness`), Subsection 4.3 (`autosam.tex:1090`) states that the simulation parameters $\gamma = 1, \rho = 1, \alpha = 0.5, \beta = 0.5, o_2 = 0.5$ satisfy Corollary 4.7. In Lean (`obs1_cor_c3w1_discrepancy_at_sim_params`), we prove that the literal printed Corollary 4.7 bound fails at those parameters because $(1/4)(1 + \sqrt{\pi/4}\,(\mathrm{erfi}(1/2)\,\mathrm{erf}(1/2))^{1/2})^2 + 1 > 25/16 > 3/2 = o_2 + \rho$; however, the tighter operator-norm condition (75) does hold there and yields uniform exponential stability (`obs1_sim_witness`).
- **Formalization**: `obs1ErrSemigroup_isUniformlyExponentiallyStable_of_cond`, `obs1ErrSemigroup_isUniformlyExponentiallyStable_of_erfi_norm_cond`, and `obs1ErrSemigroup_isUniformlyExponentiallyStable_of_erfi_cond` explicitly require `0 < γ` (with `0 < o₂` in the `erfi`/`erf` criteria).

---

### 5. Output Feedback: Inherited Omitted Hypothesis `0 < γ`

- **Source location**: Section 5, Theorem 5.1 (`autosam.tex:1162–1167`).
- **Source statement**: Combines state-feedback condition (41) (carrying $0 < c_2$ from Lemma 3.1 and omitting $0 < \gamma$ from Lemma 3.5) with the two-measurement observer condition (63) (carrying $0 < o_2$ from Lemma 4.1), without stating $0 < \gamma$.
- **Note**: When $0 < \gamma$ is omitted, one can take $\gamma < -o_2 < 0$ so that $o_2 + \gamma < 0$ and (41) holds trivially due to $\gamma < 0$ while (63) fails to yield observer stability. Specifically, for $\rho = -3, \alpha = 1, \beta = 1, \gamma = -2, c_2 = 4, o_2 = 1$ ($0 < c_2$, $0 < o_2$, $o_2 + \gamma = -1 < 0$), both (41) and (63) hold strictly, yet $\tilde{\lambda}_0 = 1 > 0$ and `outputFeedbackSemigroup` is unstable (`outputFeedback_counterexample_neg_shifted_gamma`). By contrast, once $0 < \gamma$ is restored alongside standing $0 < c_2$ and $0 < o_2$, one automatically obtains $0 < o_2 + \gamma$, and the combined bounds (41) and (63) rule out unstable negative-coupling modes for all $\alpha, \beta \in \mathbb{R}$ without requiring $0 \le \alpha\beta$.
- **Formalization**: `outputFeedbackSemigroup_isUniformlyExponentiallyStable_of_cond` assumes `0 < γ`, `hγ`, `ho₂γ`, `hctrl`, and observer spectral negativity `hobs`; `outputFeedbackSemigroup_isUniformlyExponentiallyStable_of_erfi_and_pos` assumes `0 < γ`, `0 < c₂`, `0 < o₂`, (41), and (63) (without restricting the sign of `α * β`).

## Source & Attribution

- **Title**: *Boundary Control and Observer Design Via Backstepping for a Coupled Parabolic-Elliptic System*
- **Author(s)**: Ala' Alalabi, Kirsten Morris
- **Copyright**: Copyright © 2023 Ala' Alalabi, Kirsten Morris (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00093 (`arXiv:2309.00093`, formalized version `arXiv:2309.00093v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Notes

- **Formalized version**: `autosam.tex` (`arXiv:2309.00093v1`, 2023-08-31, lines 1–1252).
- **Axiom profile**: Every theorem across all modules holds strictly **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms or external axiomatized pillars.
- **Coverage**: All 19 compiled mathematical statements and proofs (2 corollaries, 6 lemmas, 11 theorems) across Sections 2–5 (`Well-posedness and stability of system`, `Stabilization`, `Observer design`, and `Output feedback`), together with the Volterra kernel PDEs, uniqueness, reciprocity, Hilbert–Schmidt norm estimates, Sobolev $L^2/H^1/H^2$ transformations, and analytical stability witnesses for the numerical simulation parameter regimes in Subsections 3.1, 4.3, and 5.1.
- **Source discrepancies & numerical plots**: Several stability criteria in `arXiv:2309.00093v1` omit sign hypotheses (`0 < γ` across Sections 2, 3, Subsection 4.2, and Section 5; `0 < o₂ + γ` in Subsection 4.1; and `0 ≤ α * β` in Section 2 and Subsection 4.1), and Corollary 4.7 prints $\sqrt{o_2 \pi / 2}$ instead of $\sqrt{o_2 \pi / 8}$, which fails at the Subsection 4.3 simulation parameters. Each discrepancy is documented with compiling counterexamples and amended theorems in `## Formalization Notes`. Finite-element COMSOL simulations and the `.eps` plots (`Figure1.eps`–`Figure21.eps`, not included in the staged LaTeX bundle) are outside formal deduction; the exact simulation parameter values and analytical stability conditions used in those examples are verified in `stabilization_sim_witness`, `obs2_sim_witness`, `obs1_sim_witness`, and `outputFeedback_sim_witness`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2309_00093/` | Public umbrella importing all five section modules |
| `Papers/arxiv_2309_00093/WellPosedness.lean` | Section 2 umbrella re-exporting `WellPosedness.*` |
| `Papers/arxiv_2309_00093/WellPosedness/Operators.lean` | Canonical `L2Unit`, `H1Unit`, `H2Unit`, `L2Time`, cosine Hilbert basis, Neumann Laplacian, `ellipticOp`, `ellipticOpInv`, `coupledOp` |
| `Papers/arxiv_2309_00093/WellPosedness/Stability.lean` | `coupledSemigroup`, spectrum `coupledOp_spectrum_eq`, stability criterion & counterexamples |
| `Papers/arxiv_2309_00093/WellPosedness/BoundaryControl.lean` | Salamon–Weiss `inputMap`, `mildState`, `outputMap` across all 4 endpoint configurations |
| `Papers/arxiv_2309_00093/WellPosedness/CoupledWellPosedness.lean` | Green's kernel `ioKernel`, causal `ioMap`, output-feedthrough cocycle `output_mildState_shift` |
| `Papers/arxiv_2309_00093/WellPosedness/ClassicalSolutions.lean` | Boundary lifting, differentiable Duhamel, `classicalCoupledPDESolution`, `coupledSystem_wellPosed` |
| `Papers/arxiv_2309_00093/Kernels.lean` | Kernel umbrella re-exporting `Kernels.*` |
| `Papers/arxiv_2309_00093/Kernels/Basic.lean` | `Real.erfi`/`TauCeti.Real.erf` Gaussian & Taylor bounds, `kernelKa`, `kernelLa`, `kernelKb`, `kernelLb`, Bessel `I₁`/`J₁`, Goursat PDEs |
| `Papers/arxiv_2309_00093/Kernels/PDE.lean` | $C^2$ Goursat uniqueness on `triangleA`/`triangleB`, Volterra kernel reciprocity |
| `Papers/arxiv_2309_00093/Kernels/Operators.lean` | Hilbert–Schmidt $L^2(0, 1)$ Volterra equivalences and `erfi`/`erf` norm bounds |
| `Papers/arxiv_2309_00093/Kernels/SobolevH1.lean` | Variable-endpoint Leibniz differentiation and $H^1(0, 1)$ Volterra equivalences |
| `Papers/arxiv_2309_00093/Kernels/SobolevH2.lean` | Second-order integration by parts and $H^2(0, 1)$ Volterra equivalences |
| `Papers/arxiv_2309_00093/Stabilization.lean` | Section 3 state-feedback stabilization, elliptic bound, stability theorems, counterexample, Subsection 3.1 witness |
| `Papers/arxiv_2309_00093/Observer.lean` | Section 4 umbrella re-exporting `Observer.*` |
| `Papers/arxiv_2309_00093/Observer/RobinLaplacian.lean` | 1D Robin Laplacian generator $\Delta_\kappa$ and Lumer–Phillips $C_0$-semigroup |
| `Papers/arxiv_2309_00093/Observer/TwoMeasurements.lean` | Subsection 4.1 two-measurement observer, intertwining, stability criterion, counterexamples, Subsection 4.3 witness |
| `Papers/arxiv_2309_00093/Observer/SingleMeasurement.lean` | Subsection 4.2 single-measurement observer, intertwining, Lyapunov stability, counterexample, Subsection 4.3 witness & Corollary 4.7 check |
| `Papers/arxiv_2309_00093/OutputFeedback.lean` | Section 5 umbrella re-exporting `OutputFeedback.*` |
| `Papers/arxiv_2309_00093/OutputFeedback/Domain.lean` | `OutputFeedbackState`, `outputFeedbackDomain`, elliptic recovery, `outputFeedbackOp`, `outputFeedbackCoordEquiv` |
| `Papers/arxiv_2309_00093/OutputFeedback/Semigroup.lean` | Closed-loop generation (`outputFeedbackSemigroup`) and `outputFeedback_classicalPDESolution` |
| `Papers/arxiv_2309_00093/OutputFeedback/Stability.lean` | Closed-loop exponential stability, instability of nonnegative observer modes, counterexample, Subsection 5.1 witness |

## Source Correspondence

- **Section 2 (Well-posedness and uncontrolled stability)**:
  - Theorem 2.1: `coupledSemigroup`, `existsUnique_semigroup_coupledOp`, `inputMap`, `outputMap`, `ioMap`, `classicalCoupledPDESolution`, `coupledSystem_wellPosed`
  - Theorem 2.2 (eq. (6)): `coupledEigenvalue`, `coupledOp_cosineBasisFun`, `coupledOp_eigenvalue_iff`, `coupledOp_spectrum_eq`
  - Corollary 2.3 (eq. (14)): `coupledSemigroup_isUniformlyExponentiallyStable_iff`, `coupledSemigroup_isUniformlyExponentiallyStable_iff_of_pos`, `cor2_counterexample_neg_coupling`, `cor2_counterexample_neg_gamma`
- **Section 3 (State-feedback stabilization)**:
  - Lemma 3.1 (eqs. (15)–(16)): `kernelKa`, `kernelKa_eq_besselI`, `kernelKa_pde`, `kernelKa_bc_y_zero`, `kernelKa_bc_diag`, `eqOn_kernelKa_of_pde`
  - Lemma 3.2 (eqs. (18)–(20)): `kernelLa`, `kernelLa_eq_besselJ`, `kernelLa_pde`, `eqOn_kernelLa_of_pde`, `kernelLa_sub_kernelKa_eq_integral_ka_la`, `backsteppingEquivL2`, `backsteppingEquivH1`, `backsteppingEquivH2`
  - Theorem 3.3 (eqs. (21)–(25)): `ctrlFeedbackFunctional`, `feedbackCtrlOp`, `targetCtrlOp`, `backstepping_intertwines_feedbackCtrlOp`, `feedbackCtrlSemigroup`, `backstepping_ctrl_classicalSolution`
  - Lemma 3.4 (eqs. (30)–(31)): `norm_volterraKaCLM_le`, `norm_volterraLaCLM_le`, `norm_volterraKbCLM_le`, `norm_volterraLbCLM_le`
  - Lemma 3.5 (eq. (32)): `norm_ellipticTarget_le_of_pos`
  - Theorem 3.6 (eq. (34)) & Theorem 3.7 (eqs. (40)–(41)): `targetCtrlSemigroup_hasGrowthBound_of_cond`, `targetCtrlSemigroup_isUniformlyExponentiallyStable_of_cond`, `feedbackCtrlSemigroup_isUniformlyExponentiallyStable_of_erfi_cond`, `thmStab_counterexample_neg_gamma`, `stabilization_sim_witness`
- **Section 4 (Observer design)**:
  - Lemma 4.1 (eq. (43)): `kernelKb`, `kernelLb`, `kernelKb_eq_besselI`, `kernelLb_eq_besselJ`, `kernelKb_pde`, `eqOn_kernelKb_of_pde`, `kernelLb_sub_kernelKb_eq_integral_kb_lb`, `observerBacksteppingEquivL2`, `observerBacksteppingEquivH1`, `observerBacksteppingEquivH2`
  - Theorem 4.2 (eqs. (48)–(49)): `obs2InjectionFun`, `obs2InjectionL2`, `obs2BdryGain`, `obs2ErrOp`, `observerBackstepping_intertwines_obs2ErrOp`, `obs2_classicalSolution_correspondence`
  - Theorem 4.3 (eq. (63)): `obs2ErrSemigroup_isUniformlyExponentiallyStable_iff`, `obs2ErrSemigroup_isUniformlyExponentiallyStable_iff_of_pos`, `obs2_counterexample_neg_shifted_gamma`, `obs2_counterexample_neg_coupling`, `obs2_sim_witness`
  - Theorem 4.4 (eqs. (68)–(70)): `obs1BdryGain`, `obs1ErrOp`, `obs1ErrSemigroup`, `obs1TargetFunctional`, `obs1TargetOp`, `backstepping_intertwines_obs1ErrOp`, `obs1_classicalSolution_correspondence`
  - Lemma 4.6 (eq. (82)): `pderivX_kernelKa_eq`, `abs_pderivX_kernelKa_at_one_le`, `kernelKaDerivXAtOneL2`, `norm_kernelKaDerivXAtOneL2_le`
  - Theorem 4.5 (eq. (75)), Corollary 4.7 & Theorem 4.8: `obs1ErrSemigroup_isUniformlyExponentiallyStable_of_cond`, `obs1ErrSemigroup_isUniformlyExponentiallyStable_of_erfi_norm_cond`, `obs1ErrSemigroup_isUniformlyExponentiallyStable_of_erfi_cond`, `obs1_counterexample_neg_gamma`, `obs1_sim_witness`, `obs1_cor_c3w1_discrepancy_at_sim_params`, `obs1_erfi_witness`
- **Section 5 (Output feedback)**:
  - Theorem 5.1: `OutputFeedbackState`, `outputFeedbackDomain`, `outputFeedbackOp`, `outputFeedbackCoordEquiv`, `outputFeedbackSemigroup`, `existsUnique_outputFeedbackSemigroup`, `outputFeedback_classicalPDESolution`, `outputFeedbackSemigroup_isUniformlyExponentiallyStable_of_cond`, `outputFeedbackSemigroup_isUniformlyExponentiallyStable_of_erfi_and_pos`, `outputFeedback_counterexample_neg_shifted_gamma`, `outputFeedback_sim_witness`

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2309_00093
```
