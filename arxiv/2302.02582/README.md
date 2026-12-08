# Analytical Detection of Stationary and Dynamic Patterns in a Prey–Predator Model with Reproductive Allee Effect in Prey Growth (`arXiv:2302.02582v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Subrata Dey, S Ghorai, and Malay Banerjee, *Analytical detection of stationary and dynamic patterns in a prey-predator model with reproductive Allee effect in prey growth* (`arXiv:2302.02582v1`). All declarations live strictly inside `namespace Papers.arxiv_2302_02582`.

## Formalization Notes

The notes below record statement and derivation discrepancies found when formalizing Subrata Dey, S Ghorai, and Malay Banerjee, *Analytical detection of stationary and dynamic patterns in a prey-predator model with reproductive Allee effect in prey growth*, `arXiv:2302.02582v1` (`main.tex`). Each item includes the source location, the precise discrepancy, a compiling Lean 4 counterexample under the paper's standing assumptions, and the proved repair.

---

### 1. Nondimensionalization Parameter $\sigma$ (§2, `main.tex`, line 165)

- **Source statement**: Under the rescaling $u = N / b$, $v = m P / (b d)$, $\tau = d t$, line 165 writes $\sigma = a b / d$.
- **Note**: Substituting $N = b u$ into the dimensional prey growth term $a N^2 (1 - N / b)$ produces $a b^2 u^2 (1 - u)$. Dividing the $N$-equation by $b d$ therefore gives $\sigma = a b^2 / d$, whereas $\sigma = a b / d$ omits a factor of $b$.
- **Counterexample**: `TemporalEquilibria.nondimensionalization_printed_sigma_counterexample` exhibits strictly positive dimensional parameters $(a, b, c, d, e, m, p, q, N, P) = (1, 2, 1, 1, 1, 1, 1, 1, 1, 0)$ for which `(dimensionalField ...).1 / (b * d) ≠ reactionF₁ (a * b / d) ...`.
- **Formalization**: `TemporalEquilibria.dimensionalField_eq_temporalField` and `TemporalEquilibria.hasDerivAt_dimensionalField_iff` establish exact equivalence between `(6)` and `(7)` with $\sigma = a b^2 / d$.

---

### 2. Reduced Coexistence Jacobian `(11)` (§2.1, `main.tex`, line 215)

- **Source statement**: Equation `(11)` writes the $(0, 0)$ entry of the coexistence Jacobian $J(E_*)$ as $a_{10} = -u_*(2u_* - 1)\sigma + v_* / (\beta v_* + \alpha + u_*)^2$, and §2.2.3 / §3.2 derive the Hopf threshold `hopfThresholdExpr` from its trace.
- **Note**: Differentiating $u(\sigma u(1-u) - \eta - v/(\alpha+u+\beta v))$ with respect to $u$ yields $\partial_u F_1(u_*, v_*) = -u_*(2u_*-1)\sigma + u_* v_*/(\beta v_* + \alpha + u_*)^2$, which differs from `(11)` by $-(1 - u_*) v_* / (\beta v_* + \alpha + u_*)^2 < 0$ (since $0 < u_* < 1$). Consequently, the printed `coexistenceJacobian` has a strictly larger trace and strictly smaller determinant than the true `equilibriumJacobian`.
- **Counterexample & comparison**: `TemporalEquilibria.equilibriumJacobian_ne_coexistenceJacobian`, `equilibriumJacobian_coexistence_trace_lt`, `equilibriumJacobian_coexistence_det_gt`, `HomogeneousStability.equilibriumJacobian_coexistence_relation`, and `SteadyStateOperator.equilibriumJacobian_entry_zero_zero_vs_coexistenceJacA10` formalize the exact entry gap. In particular, `HomogeneousStability.modalLinearMatrix_coexistence_hopfThresholdExpr_gap_counterexample` constructs rational parameters $(\alpha, \beta, \gamma, \eta, \sigma) = (7/100, 1/5, 6/5, 671/1800, 3)$ with $(u_*, v_*) = (3/5, 1/4)$ satisfying $\sigma < \mathrm{hopfThresholdExpr}$, where mode $0$ and all higher Neumann modes are nonetheless Hurwitz stable.
- **Formalization**: `TemporalHopf.equilibriumJacobian_trace_eq_zero_iff` and `HomogeneousStability.modalLinearMatrix_coexistence_zero_trace_pos_iff` give the exact zero-trace threshold for `equilibriumJacobian`, while `TemporalEquilibria.isLocallyAsymptoticallyStable_coexistence` proves that Hurwitz stability of the printed `coexistenceJacobian` still implies local asymptotic stability of `temporalField` at $E_*$.

---

### 3. Saddle-Node Jacobian Entry and Nullvectors (Theorem 1 proof, §2.2.1, `main.tex`, lines 241–253)

- **Source statement**: At $E_{\mathrm{SN}} = (1/2, 0)$ and $\sigma = \sigma_{\mathrm{SN}} = 4\eta$, the proof of Theorem 1 writes the $(1,1)$ entry of $J(E_{\mathrm{SN}})$ as $2\gamma/(2\alpha+1) - 1$, chooses right zero eigenvector $\phi = [0, 1]^T$ and left zero eigenvector $\psi = [2(\gamma - \alpha) - 1, 1]^T$, and computes $\psi^T D^2F(E_{\mathrm{SN}}; \sigma_{\mathrm{SN}})(\phi, \phi) = -4\beta(-\gamma + 2\alpha + 1)/(2\alpha + 1)^2$.
- **Note**: Evaluating $\gamma u/(\alpha + u) - 1$ at $u = 1/2$ gives $\gamma/(2\alpha + 1) - 1$, not $2\gamma/(2\alpha + 1) - 1$. Since $J(E_{\mathrm{SN}})$ is upper triangular with $(0, 1)$ entry $-1/(2\alpha + 1) \neq 0$ and $(1, 1)$ entry $\gamma/(2\alpha + 1) - 1 > 0$ for $\gamma > 2\alpha + 1$, $[0, 1]^T$ is not a right zero eigenvector and $[2(\gamma-\alpha)-1, 1]^T$ is not a left zero eigenvector (for $\gamma \neq 0$).
- **Witnesses**: `TemporalBifurcation.equilibriumJacobian_saddleNode` establishes the exact Jacobian; `TemporalBifurcation.saddleNode_nullvectors` proves `J *ᵥ ![0, 1] ≠ 0` and `(γ ≠ 0 → Jᵀ *ᵥ ![2 * (γ - α) - 1, 1] ≠ 0)`; `TemporalBifurcation.saddleNode_printed_quadratic_term` confirms the printed quadratic expression arises solely from evaluating $D^2F$ on the mismatched pair.
- **Formalization**: `TemporalBifurcation.saddleNode_nullvectors` establishes the true nullvectors $\phi = [1, 0]^T$ and $\psi = [\gamma - 2\alpha - 1, 1]^T$; `saddleNode_sotomayor_transversality` verifies $\psi^T F_\sigma = (\gamma - 2\alpha - 1)/8 > 0$ and $\psi^T D^2F(\phi, \phi) = -4\eta(\gamma - 2\alpha - 1) < 0$; `exists_axial_saddleNode_supercritical` and `saddleNode_dynamical_unfolding` prove the full turning-point unfolding.

---

### 4. Transcritical Bifurcation $DF_\sigma$ and Quadratic Degeneracy (Theorem 2 proof, §2.2.2, `main.tex`, lines 280–285)

- **Source statement**: At $E_{\mathrm{TC}} = (u_{\mathrm{TC}}, 0)$ and $\sigma = \sigma_{\mathrm{TC}}$, the proof of Theorem 2 computes $\psi^T D F_\sigma(E_{\mathrm{TC}}; \sigma_{\mathrm{TC}})\phi \neq 0$ at the fixed state $E_{\mathrm{TC}}$ and writes $\psi^T D^2F(E_{\mathrm{TC}}; \sigma_{\mathrm{TC}})(\phi, \phi)$ with a $+\beta$ term inside the parenthesis, concluding it is always strictly positive.
- **Note**: Because $E_{\mathrm{TC}}$ is treated as constant in $\sigma$ rather than shifted along the moving axial branch $E_2(\sigma) = (u_2(\sigma), 0)$, the predator component of $F_\sigma(E_{\mathrm{TC}}; \sigma)$ is identically zero, so $\psi^T D F_\sigma(E_{\mathrm{TC}}; \sigma_{\mathrm{TC}})\phi = 0$. Moreover, the true second derivative $\psi^T D^2 F(E_{\mathrm{TC}}; \sigma_{\mathrm{TC}})(\phi, \phi)$ equals $\frac{2\gamma u_{\mathrm{TC}}}{(\alpha+u_{\mathrm{TC}})^2}\left(\frac{\alpha}{(\alpha+u_{\mathrm{TC}})\sigma_{\mathrm{TC}} u_{\mathrm{TC}}(1 - 2u_{\mathrm{TC}})} - \beta\right)$ with $-\beta$, which vanishes when $\beta$ equals that threshold.
- **Counterexample**: `TemporalBifurcation.transcritical_fixedPoint_sotomayor` computes the fixed-point Sotomayor terms, and `TemporalBifurcation.transcritical_quadratic_vanishes_counterexample` proves that at positive rational parameters $\alpha = 1/4, \beta = 3/4, \gamma = 2, \eta = 1$ (with $2\alpha + 1 < \gamma$), the fixed-point quadratic term vanishes identically.
- **Formalization**: `TemporalBifurcation.isCrandallRabinowitzAt_transcritical` and `isBifurcationPointAlong_transcritical` prove the Banach-space Crandall–Rabinowitz condition and bifurcation along $E_2(\sigma)$ unconditionally for all $\beta \in \mathbb{R}$; `exists_transcritical_coexistence_branch` constructs the smooth coexistence curve whenever $\beta$ avoids the single quadratic degeneracy value.

---

### 5. PDE Diffusion Term `(12b)` and Theorem 3(a) Positivity Hypothesis (§3.1, `main.tex`, lines 334, 349)

- **Source statement**: Equation `(12b)` prints $v_t = d\,\partial^2 u/\partial x^2 + F_2(u, v)$, and Theorem 3(a) concludes strict positivity $u(x, t) > 0, v(x, t) > 0$ for $t > 0$ from nonnegative initial data without requiring each component to be nontrivial.
- **Note**: In `(12b)`, predator diffusion is $d\,\partial^2 v/\partial x^2$ (as used in `(17)` and throughout §§3–5). In Theorem 3(a), if $v_0 \equiv 0$ (or $u_0 \equiv 0$) while the other component is nonzero, $(u_0, v_0) \not\equiv (0, 0)$ holds yet the absent species remains zero for all time.
- **Counterexample**: `GlobalWellPosedness.semiTrivial_axialRoot₁_positivity_counterexample` constructs for all $L > 0, \eta > 0, \sigma > 4\eta$ the constant classical solution $u(x, t) = u_1(\sigma, \eta) > 0$, $v(x, t) = 0$ satisfying `IsClassicalNeumannPDESolution` and $(u, v) \not\equiv (0, 0)$ with $v \equiv 0$.
- **Formalization**: `Defs.IsClassicalNeumannPDESolution` uses $d\,v_{xx}$ in `v_pde`; `GlobalWellPosedness.prey_positivity_dichotomy`, `predator_positivity_dichotomy`, and `joint_positivity_of_both_nontrivial` prove strict positivity assuming $u_0 \not\equiv 0$ and $v_0 \not\equiv 0$ separately.

---

### 6. Theorem 4(b)–(c) Homogeneous Stability Thresholds (§3.2, `main.tex`, lines 448–451, 483)

- **Source statement**: Theorem 4(b) asserts instability of $E_1 = (u_1, 0)$ whenever $\gamma > 1$ and $\sigma > \sigma_{\mathrm{TC}}$. Theorem 4(c) asserts stability of $E_*$ for $\sigma > \sigma_S$ without stating $1/2 < u_*$, and mode-`0` instability for $\sigma < \sigma_H$ using `hopfThresholdExpr` from `(11)`.
- **Note**:
  1. When $1 < \gamma \le \alpha + 1$, $E_1 = (u_1, 0)$ has $\gamma u_1 / (\alpha + u_1) - 1 < 0$ for all $u_1 \in (1/2, 1)$ (and $\sigma_{\mathrm{TC}}$ may even be negative), so $E_1$ is Hurwitz stable on all modes even when $\sigma > \sigma_{\mathrm{TC}}$.
  2. When $u_* \le 1/2$, $\sigma_S$ can be negative so $\sigma > \sigma_S$ holds trivially while higher modes $j \ge 1$ can exhibit Turing instability ($\det < 0$).
  3. Because of the omitted $u_*$ factor in `(11)`, mode-`0` instability occurs for $\sigma < (1 - \beta\gamma) v_* / (\gamma^2 u_*^2 (2 u_* - 1)) < \sigma_H$.
- **Counterexamples**:
  - `HomogeneousStability.modalLinearMatrix_axialRoot₁_stable_counterexample` at $(\alpha, \beta, \gamma, \eta, \sigma) = (1, 1, 3/2, 1, 5)$ ($\gamma > 1$, $\sigma_{\mathrm{TC}} = -1/2 < \sigma$, yet $E_1$ is Hurwitz stable on all $d, L > 0$ and $j \ge 0$).
  - `HomogeneousStability.modalLinearMatrix_coexistence_turing_counterexample_below_half` at $(\alpha, \beta, \gamma, \eta, \sigma) = (7/100, 1/5, 6/5, 1/10, 16625/31104)$, $(u_*, v_*) = (9/25, 1/100)$, $d = 100$, $L = 10\pi$ ($\sigma_S < \sigma$ holds, yet mode $j = 1$ has $\det < 0$).
  - `HomogeneousStability.modalLinearMatrix_coexistence_hopfThresholdExpr_gap_counterexample` ($\sigma = 3 < \sigma_H$ yet all modes are Hurwitz stable).
- **Formalization**: `HomogeneousStability.modalLinearMatrix_axialRoot₁_not_isHurwitzStable_of_transcritical` (requiring $2\alpha + 1 < \gamma$), `modalLinearMatrix_coexistence_isHurwitzStable` (requiring $1/2 < u_*$), and `modalLinearMatrix_coexistence_zero_not_isHurwitzStable`.

---

### 7. Proposition 1 Pointwise Predator Bound and Appendix A Energy Bound `(18)` (§3.3.1 & Appendix A, `main.tex`, lines 516, 528–529, 569, 1054)

- **Source statement**: Proposition 1 (line 516) states the pointwise bound $v(x) < M^* = \gamma u_1(\sigma/4 - \eta)$ for all $x \in [0, L]$ (dropping $+1/d$ from $\gamma u_1(\sigma/4 - \eta + 1/d)$ between lines 528 and 529). Appendix A (line 1054) and inequality `(18)` (line 569) bound $I_1$ by $u_1(2 - u_2)\int_\Omega (u - \bar{u})^2\,dx$, omitting $\sigma$.
- **Note**: Integrating `(17)` over $[0, L]$ proves the spatial average $\frac{1}{L}\int_0^L v(x)\,dx < M^*$, whereas the pointwise maximum of a spatially non-constant solution can exceed $M^*$ when $d$ is large. In Appendix A, $I_1$ includes the reaction coefficient $\sigma$, so the upper bound on $I_1$ is $\sigma u_1(2 - u_2)\int_\Omega (u - \bar{u})^2\,dx$; without $\sigma$, inequality `(18)` fails for large $\sigma$.
- **Counterexamples**:
  - `SteadyStateBoundsCounterexample.exists_coexisting_neumannSteadyState_gt_predatorBound` and `not_forall_coexisting_neumannSteadyState_lt_predatorBound` construct a strictly positive non-constant $C^2$ solution of `IsNeumannSteadyState` via a Banach contraction fixed point in `CosSeq³` ($\sigma = 4, \eta = 1 - 10^{-16}, \alpha = 1/2 - 10^{-10}, \beta = 1, \gamma = 2, d = 800, L = 80000\pi$) satisfying $M^* < v(0)$ and $\exists x \in (0, L), M^* < v(x)$.
  - `SteadyStateNonexistence.not_forall_steadyState_energy_without_sigma` refutes the $\sigma$-omitted inequality `(18)` using a positive Crandall–Rabinowitz steady-state branch.
- **Formalization**: `SteadyStateNonexistence.coexisting_neumannSteadyState_bounds` proves the pointwise Lou–Ni bound $\gamma u + d v \le \gamma d u_1(\sigma/4 - \eta + 1/d)$, the nullcline bound $v < ((\gamma - 1)u_1 - \alpha)/\beta$, and the spatial-average bound $\frac{1}{L}\int_0^L v < M^*$; `SteadyStateNonexistence.steadyStateI₁_le`, `steadyState_prey_energy_le`, and `eq_const_of_isNeumannSteadyState_of_dStar_lt` establish Appendix A and Theorem 5 with the restored factor $\sigma$.

---

### 8. Lemma 6 Mode $j = 0$ Index Contribution and Theorem 7 Uniqueness / Persistence (§3.3.2, `main.tex`, lines 611–613, 622–679)

- **Source statement**: Lemma 6 states $\mathcal{H}(k_j, d) \neq 0$ for all $j \ge 1$ and computes the Leray–Schauder local index from negative dispersion modes with $j \ge 1$ only. Theorem 7 asserts existence of a non-constant positive steady state under `(22)` and `(23)` (`Odd (n₂ - n₁)`) without stating uniqueness of $E_*$ or uniform boundary persistence on $\partial \mathbb{B}(\tilde{M})$ across the diffusion homotopy.
- **Note**: At mode $j = 0$ ($k_0 = 0$), $\mathcal{H}(0, d) = \det J(E_*) / d$, so whenever $\det J(E_*) < 0$ the $j = 0$ mode contributes a factor $(-1)$ to the local index even if $\mathcal{H}(k_j, d) > 0$ for all $j \ge 1$. In Theorem 7, if multiple positive interior equilibria exist, the equal-diffusion start operator can admit additional constant fixed points in $\mathbb{B}(\tilde{M})$ (so the global degree does not equal the single-equilibrium index at $E_*$), and uniform persistence bounds along the homotopy are required to keep fixed points off $\partial \mathbb{B}(\tilde{M})$.
- **Counterexamples**:
  - `SteadyStateExistence.lemma6_missing_mode_zero_counterexample` at $(\sigma, \eta, \alpha, \beta, \gamma, d, L) = (10, 1/2, 9/110, 5/22, 2, 11, 1)$ and $(u_*, v_*) = (3/10, 24/25)$ exhibits $\det J(E_*) = -12/55 < 0$, $\mathcal{H}(k_0, d) < 0$, and $\mathcal{H}(k_j, d) > 0$ for all $j \ge 1$, giving local index $-1$ rather than $1$.
  - `SteadyStateExistence.three_interiorEquilibria_turing_counterexample` at $(\sigma, \eta, \alpha, \beta, \gamma, d, L) = (10, 1/2, 9/110, 5/22, 2, 11, 4)$ exhibits three distinct interior equilibria $E_1, E_2, E_3$ where $E_1$ satisfies `(22)` and `(23)` ($n_1 = 0, n_2 = 1$) while uniqueness fails (indices $-1, +1, +1$).
- **Formalization**: `SteadyStateExistence.leraySchauderIndex_steadyStateCompactMap_eq` includes mode $j = 0$; `exists_nonconstant_positive_neumannSteadyState` repairs Theorem 7 with explicit uniqueness `huniq` and homotopy boundary persistence `hpers`, both constructively verified in `energy_persistence_lemma` and `theorem7_joint_nonvacuity_witness` at $(\sigma, \eta, \alpha, \beta, \gamma, d, L) = (6, 1, 1/2, 625/16172, 2, 200, 10)$.

---

### 9. Traveling-Wave Wedge Face $C_4$, Proposition 3(i), and Jacobians $J(\mathcal{E}_1), J(\mathcal{E}_*)$ (§5.1 & §5.1.1, `main.tex`, lines 853, 859, 872, 883)

- **Source statement**: Line 853 prints boundary face $C_4$ with $0 \le Y$. Proposition 3(i) (line 859) states unconditionally for $c \ge 2d\sqrt{M}$ that system `(31)` has a positive heteroclinic trajectory connecting $\mathcal{E}_1$ to $\mathcal{E}_*$. In §5.1.1, $J(\mathcal{E}_1)$ (line 872) prints entry $(3, 2)$ (0-indexed) as $j_3$ with $j_3 = \frac{1}{d}\!\left(\frac{\gamma u_1}{\alpha + u_1} - 1\right) = M$ (line 874), and $J(\mathcal{E}_*)$ (line 883) writes $a_{10}$ from `(11)` in entry $(1, 0)$.
- **Note**:
  1. On $X = 0$, the first equation $X' = c^2(X - Y) = -c^2 Y$ is negative on $Y > 0$ (exit face $B_4$) and nonnegative on $Y \le 0$ (inward face $C_4$); printing $0 \le Y$ on $C_4$ overlaps $B_4$.
  2. $c \ge 2d\sqrt{M}$ alone does not ensure $M > 0$, existence/uniqueness of $E_*$, the Huang prey-barrier hypotheses, or Lyapunov/Goh–Volterra dissipation at $\mathcal{E}_*$; without stability/dissipation hypotheses, $\mathcal{E}_*$ can be a 4D source admitting no trajectory tending to $\mathcal{E}_*$ as $t \to +\infty$.
  3. Differentiating $Z' = F_2(X, W)$ with respect to $W$ at $\mathcal{E}_1$ gives $(3, 2)$ Jacobian entry $b_3 = \gamma u_1 / (\alpha + u_1) - 1 = d\,j_3 = d M$ rather than $j_3$ (so $\lambda^2 - (c^2/d)\lambda + (c^2/d)b_3 = \lambda^2 - (c^2/d)\lambda + c^2 j_3$, matching the printed roots $\lambda_{3,4}$ and $c_{\min} = 2d\sqrt{j_3}$), and $J(\mathcal{E}_*)$ has true $(1, 0)$ entry $a'_{10} = -u_*(2u_* - 1)\sigma + u_* v_* / (\beta v_* + \alpha + u_*)^2 = a_{10} + (u_* - 1) v_* / D_*^2$ rather than $a_{10}$.
- **Witnesses & counterexample**: `TravelingWave.huangWedgeC₄_printed_typo_witness` proves `ODE.huangWedgeB₄ m ⊂ printedC₄` and the exit sign $(X' < 0)$ on `B₄`; `TravelingWave.not_exists_heteroclinic_travWave_counterexample` proves at $(\sigma, \eta, \alpha, \beta, \gamma, c, d) = (9/2, 1, 15/32, 1/4, 2, 4, 1)$ that all standing positivity hypotheses, $4\eta < \sigma$, unique $E_* = (1/2, 1/8)$, $M > 0$, and $c \ge 2d\sqrt{M}$ hold, yet no trajectory connects $\mathcal{E}_1$ at $-\infty$ to $\mathcal{E}_*$ at $+\infty$. `TravelingWave.hasFDerivAt_travWaveField_equilibrium₁`, `travWaveJacobianE₁_entries_sign`, and `hasFDerivAt_travWaveField_equilibriumCoexist` establish the exact Jacobian entries.
- **Formalization**: `TravelingWave.travWaveWedge_boundary_subsets` uses `ODE.huangWedgeC₄` ($Y \le 0$); `TravelingWave.exists_heteroclinic_travelingWave` and `exists_travWave_rational_witness` prove heteroclinic existence under explicit Huang wedge barriers and Goh–Volterra dissipation hypotheses, jointly inhabited on explicit positive rational parameters.

---

### 10. Appendix C Holling Type-II ($\beta = 0$) Coexistence Stability Dependence on $\sigma$ (Appendix C, `main.tex`, line 1136)

- **Source statement**: For $\beta = 0$ (Holling type-II functional response), Appendix C (line 1136) states that the system has at most one coexisting equilibrium $E_*$ whose feasibility comes from a transcritical bifurcation, asserts that the stability of $E_*$ is independent of $\sigma$, and states that for $\gamma = 1.11$ the unique coexisting equilibrium $E_*$ is asymptotically stable whenever it exists for all values of $\sigma$.
- **Note**: Although $u_* = \alpha / (\gamma - 1)$ is unique and independent of $\sigma$, with $v_* = \gamma u_* (\sigma u_* (1 - u_*) - \eta) > 0 \iff \sigma > \sigma_{\mathrm{TC}}$ and $\det J(E_*) > 0$, the reproductive Allee prey kinetics give $\operatorname{tr} J(E_*) = (\sigma u_* (\gamma + 1 - (2\gamma + 1) u_*) - \eta) / \gamma$, which depends explicitly on $\sigma$. At the Appendix C figure parameters $(\alpha, \beta, \gamma, \eta) = (7/100, 0, 111/100, 1/10)$ ($u_* = 7/11$), $\gamma + 1 - (2\gamma + 1) u_* = 67/1100 > 0$, so $E_*$ is Hurwitz stable at $\sigma = 2$ ($\operatorname{tr} J(E_*) = -136/67155 < 0$) but loses stability across $\sigma = 1210/469$ and is unstable at $\sigma = 3$ ($\operatorname{tr} J(E_*) = 197/13431 > 0$).
- **Counterexample**: `TemporalEquilibria.hollingTypeII_stability_sigma_dependent_counterexample` proves at $(\alpha, \beta, \gamma, \eta) = (7/100, 0, 111/100, 1/10)$ that the unique interior coexistence equilibrium is locally asymptotically stable at $\sigma = 2$ and Lyapunov unstable at $\sigma = 3$.
- **Formalization**: `TemporalEquilibria.isInteriorEquilibrium_zero_beta_iff` and `isInteriorEquilibrium_zero_beta_subsingleton` prove uniqueness and $\sigma > \sigma_{\mathrm{TC}}$ feasibility; `TemporalEquilibria.isHurwitzStable_zero_beta_forall_sigma` establishes unconditional Hurwitz stability for all $\sigma > \sigma_{\mathrm{TC}}$ under the sharp condition $(\gamma + 1)/(2\gamma + 1) \le \alpha / (\gamma - 1)$; and `HomogeneousStability.modalLinearMatrix_zero_beta_isHurwitzStable` proves that $\beta = 0$ precludes Turing instability on every spatial mode $j \ge 0$.

## Source & Attribution

- **Title**: *Analytical detection of stationary and dynamic patterns in a prey-predator model with reproductive Allee effect in prey growth*
- **Author(s)**: Subrata Dey, S Ghorai, Malay Banerjee
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2302.02582 (`arXiv:2302.02582v1`); DOI: https://doi.org/10.1007/s00285-023-01957-x; Springer Mathematics Journals
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Coverage

This formalization proves every analytical theorem, lemma, proposition, and derivation in `arXiv:2302.02582v1` (Theorems 1–7, Lemma 6, Propositions 1–3, Remark 1, §1–§5.1, Appendix A, and the analytical functional-response reductions of Appendix C), together with constructive counterexamples and repairs for statement discrepancies documented in `## Formalization Notes`. Numerical bifurcation plots, Turing-mode simulations, moving-pulse graphics, and spatiotemporal chaos figures in §§4.1, 5.1.2, 5.2, 5.3, and Appendices B–C contain no formal theorem statements; the functional-response reductions and analytical claims in Appendix C ($\alpha = 0$ and $\beta = 0$) are formalized in `TemporalEquilibria.lean` and `HomogeneousStability.lean`.

All 14 modules depend strictly on **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

| Module | Coverage |
|:--- |:--- |
| `Papers/arxiv_2302_02582/` | Root module re-exporting all 14 paper modules |
| `Papers/arxiv_2302_02582/Defs.lean` | Dimensional and dimensionless reaction kinetics, nullclines, equilibria, Jacobians, bifurcation thresholds, PDE and steady-state structures, spectral dispersion quantities, 4D traveling-wave field and wedge sets |
| `Papers/arxiv_2302_02582/TemporalEquilibria.lean` | §1–§2.1 Allee parameterizations, nondimensionalization (`σ = ab²/d`), $\alpha = 0$ and $\beta = 0$ reductions, full equilibrium classification, Jacobian identities, nonlinear stability and saddle/source instability |
| `Papers/arxiv_2302_02582/TemporalBifurcation.lean` | §2.2.1 Theorem 1 (saddle-node Sotomayor transversality, supercritical unfolding, branch stability) and §2.2.2 Theorem 2 (unconditional Crandall–Rabinowitz along `axialEquilibrium₂`, predator-nullcline coexistence curve, fixed-point counterexample) |
| `Papers/arxiv_2302_02582/TemporalHopf.lean` | §2.2.3 Hopf zero-trace threshold, purely imaginary eigenvalues, implicit coexistence curve, local stability exchange for both `coexistenceJacobian` and `equilibriumJacobian`, rational witnesses |
| `Papers/arxiv_2302_02582/GlobalWellPosedness.lean` | §3.1 Theorem 3 global `C^{2,1}` classical existence, uniqueness, invariant box, componentwise positivity dichotomies, sub-Allee extinction, predator decay and scalar convergence (`γ < 1`), total-population `limsup` bounds |
| `Papers/arxiv_2302_02582/HomogeneousStability.lean` | §3.2 Theorem 4(a)–(c) modal stability/instability on `E₀`, `E₁`, `E₂`, `E_*` (with counterexamples to omitted hypotheses in (b) and (c)) and §4 stationary 4D matrix `B`, fourfold symmetry, Turing/Belyakov–Devaney double-root criteria |
| `Papers/arxiv_2302_02582/SteadyStateNonexistence.lean` | §3.3.1 Proposition 1 dichotomy and bounds (including spatial-average `< M*`), Appendix A energy identities and bounds `I₁, I₂, I₃` (with `σ`-omission counterexample), Theorem 5 nonexistence for `d* < d < 1`, Remark 1 witness |
| `Papers/arxiv_2302_02582/WienerCosineAlgebra.lean` | Wiener `ℓ¹(ℕ)` cosine sequence algebra `CosSeq`, cosine convolution, `C²` evaluation, and spectral diagonal operators |
| `Papers/arxiv_2302_02582/SteadyStateBoundsContraction.lean` | Rational center profile, spectral preconditioner, and contraction/Lipschitz setup on `CosSeq³` for the Proposition 1 counterexample |
| `Papers/arxiv_2302_02582/SteadyStateBoundsCounterexample.lean` | Banach fixed-point construction of a strictly positive non-constant `C²` coexisting steady state refuting Proposition 1's printed pointwise bound `v(x) < M*` |
| `Papers/arxiv_2302_02582/SteadyStateOperator.lean` | Banach-space fixed-point operator `steadyStateCompactMap` on `C([0, L], ℝ)²`, compactness, admissible homotopy, fixed-point equivalence, and Fréchet linearization |
| `Papers/arxiv_2302_02582/SteadyStateExistence.lean` | §3.3.2 Lemma 6 Leray–Schauder local index (`j = 0` counterexample), amended Theorem 7 existence of non-constant positive steady states, multi-equilibrium counterexample, energy persistence lemma, and joint witness |
| `Papers/arxiv_2302_02582/TravelingWaveLyapunov.lean` | §5.1 four-dimensional Goh–Volterra Lyapunov functional `gohVolterraLyapunov`, dissipation bounds, wedge lower bound, second-derivative bounds, and Barbalat convergence `Φ(t) → ℰ_*` |
| `Papers/arxiv_2302_02582/TravelingWave.lean` | §5.1 `(30) ↔ (31)` equivalence, Proposition 2 comparison manifold, wedge faces and `C₄` repair, Proposition 3(i) heteroclinic existence, joint witness and unconditional counterexample, Proposition 3(ii) subcritical nonexistence, §5.1.1 `J(ℰ₁)` and `J(ℰ_*)` eigenvalue criteria |

## Source-Statement Map

| Source Reference (`main.tex`) | Primary Lean Declaration(s) |
|:--- |:--- |
| §1–§2.1 Eqs. `(1)`–`(11)` | `TemporalEquilibria.twoSexAlleeGrowth_eq_reproductiveAlleeGrowth`, `dimensionalField_eq_temporalField`, `hasDerivAt_dimensionalField_iff`, `isTemporalEquilibrium_axial_iff_of_gt_four_mul`, `isInteriorEquilibrium_iff_cubic`, `exists_isInteriorEquilibrium_of_gt_transcritical`, `equilibriumJacobian_coexistence_rel`, `isLocallyAsymptoticallyStable_coexistence_true` |
| §2.2.1 Theorem 1 (Saddle-node) | `TemporalBifurcation.equilibriumJacobian_saddleNode`, `saddleNode_nullvectors`, `saddleNode_sotomayor_transversality`, `exists_axial_saddleNode_supercritical`, `saddleNode_dynamical_unfolding` |
| §2.2.2 Theorem 2 (Transcritical) | `TemporalBifurcation.isCrandallRabinowitzAt_transcritical`, `isBifurcationPointAlong_transcritical`, `exists_transcritical_coexistence_branch`, `transcritical_fixedPoint_sotomayor` |
| §2.2.3 Hopf bifurcation | `TemporalHopf.coexistenceTrace_eq_zero_iff_hopfThresholdExpr`, `equilibriumJacobian_trace_eq_zero_iff`, `planar_charpoly_roots_of_trace_zero_det_pos`, `exists_interiorEquilibrium_curve_at_det_pos`, `hopf_stability_above_threshold`, `hopf_true_stability_exchange` |
| §3.1 Theorem 3 | `GlobalWellPosedness.global_classical_solution_unique`, `global_classical_solution_exists`, `joint_positivity_of_both_nontrivial`, `subAllee_uniform_extinction`, `predator_exp_decay_of_gamma_lt_one`, `tendsto_scalarAlleeSteadyState_of_gamma_lt_one`, `prey_asymptotic_upper_bound`, `total_populations_limsup_bounds` |
| §3.2 Theorem 4 (Homogeneous stability) | `HomogeneousStability.modalLinearMatrix_trivial_isHurwitzStable`, `modalLinearMatrix_axialRoot₂_not_isHurwitzStable`, `modalLinearMatrix_axialRoot₁_not_isHurwitzStable_of_transcritical`, `modalLinearMatrix_coexistence_isHurwitzStable`, `modalLinearMatrix_coexistence_zero_not_isHurwitzStable` |
| §3.3.1 Proposition 1 | `SteadyStateNonexistence.neumannSteadyState_dichotomy`, `coexisting_neumannSteadyState_bounds`, `SteadyStateBoundsCounterexample.exists_coexisting_neumannSteadyState_gt_predatorBound` |
| §3.3.1 Theorem 5 & Remark 1 | `SteadyStateNonexistence.eq_const_of_isNeumannSteadyState_of_dStar_lt`, `not_exists_nonconstant_neumannSteadyState_of_mem_Ioo`, `remark1_nonexistenceThresholdDStar_lt_one` |
| Appendix A & Eq. `(18)` | `SteadyStateNonexistence.steadyState_prey_energy_eq`, `steadyState_predator_energy_eq`, `steadyStateI₁_le`, `steadyStateI₂_le`, `steadyStateI₃_le` |
| §3.3.2 Lemma 6 | `SteadyStateExistence.leraySchauderIndex_steadyStateCompactMap_eq`, `leraySchauderIndex_steadyStateCompactMap_of_pos_det` |
| §3.3.2 Theorem 7 | `SteadyStateExistence.exists_nonconstant_positive_neumannSteadyState`, `energy_persistence_lemma`, `theorem7_joint_nonvacuity_witness` |
| §4 Stationary 4D matrix `B` | `HomogeneousStability.isNeumannSteadyState_iff_fourDimFirstOrder`, `stationaryLinearMatrixB_charpoly_fourfold_symmetry`, `stationaryLinearMatrixB_turing_double_imaginary_roots`, `stationaryLinearMatrixB_bd_double_real_roots`, `stationaryLinearMatrixB_mode_branchPoint_iff` |
| §5.1 Proposition 2 | `TravelingWave.exists_linearComparison_stableManifold`, `ODE.huangLinearWedge_backward_invariant` |
| §5.1 Proposition 3(i) & (ii) | `TravelingWave.exists_heteroclinic_travelingWave`, `exists_travWave_rational_witness`, `exists_heteroclinic_travelingWave_rational`, `not_exists_subcritical_travWaveProfile`, `not_exists_subcritical_travWaveTrajectory` |
| §5.1.1 Jacobians & wave speed | `TravelingWave.hasFDerivAt_travWaveField_equilibrium₁`, `travWaveJacobianE₁_entries_sign`, `det_sub_travWaveJacobianE₁`, `travWaveJacobianE₁_eigenvalues_real_iff`, `hasFDerivAt_travWaveField_equilibriumCoexist` |
| Appendix C ($\alpha = 0$, $\beta = 0$) | `TemporalEquilibria.isInteriorEquilibrium_zero_alpha_iff`, `isInteriorEquilibrium_zero_beta_iff`, `isInteriorEquilibrium_zero_beta_subsingleton`, `hollingTypeII_stability_sigma_dependent_counterexample`, `isHurwitzStable_zero_beta_forall_sigma`, `HomogeneousStability.modalLinearMatrix_zero_beta_isHurwitzStable` |
