# Sensor Fault Detection and Isolation in Autonomous Nonlinear Systems Using Neural Network-Based Observers

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the analytical theory in `arXiv:2304.08837v2`.

## Formalization Notes

The analytical results of John Cao, Muhammad Umar B. Niazi, Matthieu Barreau, and Karl Henrik
Johansson, *"Sensor Fault Detection and Isolation in Autonomous Nonlinear Systems Using Neural
Network-Based Observers"* (`arXiv:2304.08837v2`, <https://arxiv.org/abs/2304.08837>), formalize
cleanly in Lean 4 using standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with
two minor algebraic adjustments recorded below (retention of $\ell_\eta$ on the forced
observer-error term and $\psi(\bar{w})$ under noisy KKL tracking in Proposition 2 / Eq. (8) /
Eq. (9), and origin-shift normalization in Remark 2), each supported by compiling counterexamples
and sharp amended theorems.

---

### 1. Inverse-Network Lipschitz Factor $\ell_\eta$ and Noisy State Deviation in Proposition 2 and Threshold $\tau_i$

- **Source location (`arXiv:2304.08837v2`)**: Section III-A, Proposition 2 (Eq. (8)) and
  Section III-B, asymptotic `limsup` inequality and detection threshold $\tau_i$ (Eq. (9)).
- **Note**:
  1. *Factor $\ell_\eta$ on the forced observer-error term*: In the proof of Proposition 2,
     the intermediate bound
     $$r_i(t) \le \bar{v} + \ell_{h_i}\bigl[\|\xi^*(z(t))\| + \ell_\eta \|z(t) - \hat{z}(t)\|\bigr]$$
     is combined with Lemma 1:
     $$\|z(t) - \hat{z}(t)\| \le \|\tilde{z}_0\| \kappa(V) e^{-c t} + \frac{\kappa(V)}{c}\|B\|(1 - e^{-c t})\bigl[\ell_h \psi(\bar{w}) + \sqrt{n_y}\,\bar{v}\bigr].$$
     Distributing $\ell_\eta$ across $\|z(t) - \hat{z}(t)\|$ multiplies both summands by
     $\ell_\eta$. Eq. (8) retains $\ell_\eta$ on the transient term
     $\kappa(V) e^{-c t} \|\tilde{z}_0\|$ but omits $\ell_\eta$ on the forced term
     $\frac{\kappa(V)}{c}\|B\|(1 - e^{-c t})(\ell_h \psi(\bar{w}) + \sqrt{n_y}\,\bar{v})$, and
     the subsequent unnumbered steady-state `limsup` inequality and Eq. (9) likewise omit
     $\ell_\eta$ in the steady-state limit. Whenever $\ell_\eta \le 1$, the displayed unscaled
     bound remains valid; for general $\ell_\eta > 1$ (which Proposition 2 is designed to
     accommodate), the factor $\ell_\eta$ must be retained.
  2. *Reference trajectory $\bar{x}(t)$ vs. noisy trajectory $x(t)$*: In Section III-A,
     the reference latent state $z(t)$ in Lemma 1 satisfies
     $\dot{z}(t) = A z(t) + B h(\bar{x}(t))$ driven by the noise-free state trajectory
     $\bar{x}(t) = x(t; x_0, 0)$, so an exact left inverse satisfies
     $\mathcal{T}^*(z(t)) = \bar{x}(t)$. When process noise is nonzero ($x(t) \ne \bar{x}(t)$),
     bounding $\|x(t) - \hat{x}(t)\| \le \|x(t) - \bar{x}(t)\| + \|\bar{x}(t) - \hat{x}(t)\|$ via
     Assumption 1(ii) adds $\psi(\bar{w})$ inside $\ell_{h_i}[\cdots]$.
- **Counterexamples in Lean**:
  - [`Papers.arxiv_2304_08837.erratum1_satisfies_all_assumptions`](Papers/arxiv_2304_08837/ErrataCounterexamples.lean),
    [`Papers.arxiv_2304_08837.erratum1_refutes_prop2_at_one`](Papers/arxiv_2304_08837/ErrataCounterexamples.lean), and
    [`Papers.arxiv_2304_08837.erratum1_refutes_limsup_and_threshold`](Papers/arxiv_2304_08837/ErrataCounterexamples.lean)
    construct a smooth autonomous system on $n_x = 1$, $n_y = 1$, $n_z = n_y(2 n_x + 1) = 3$ with
    compact sets $\mathcal{X} \subset \mathbb{R}^1$ and $\mathcal{Z} = \mathcal{T}(\mathcal{X})
    \subset \mathbb{R}^3$, Hurwitz diagonal matrix $A = \mathrm{diag}(-1, -2, -3)$, controllable
    pair $(A, B)$, exact neural-network approximations ($\hat{\mathcal{T}}_\theta = \mathcal{T}$,
    $\hat{\mathcal{T}}^*_\eta = \mathcal{T}^*$, $\xi \equiv 0$, $\xi^* \equiv 0$), zero process
    noise ($x(t) = \bar{x}(t) = 0$, $\bar{w} = 1/100 > 0$), constant fault-free measurement noise
    $v(t) = 1$ ($\bar{v} = 1 > 0$), and $\ell_\eta = 10$, for which every standing and local
    assumption holds while $r_0(1) = 10(1 - e^{-1}) - 1 > 5$ and $\lim_{t \to \infty} r_0(t) = 9$
    strictly exceed the unscaled bounds in Eq. (8) and Eq. (9) ($< 3$).
  - [`Papers.arxiv_2304_08837.exists_counterexample_prop2_noisy_latent_mismatch`](Papers/arxiv_2304_08837/Thresholds.lean)
    exhibits an explicit $2$-dimensional Hurwitz controllable KKL system with $\ell_\eta = 1$,
    zero approximation error, and nonzero bounded process noise ($\bar{w} = 2$, $\psi(r) = r / 2$)
    whose asymptotic residual $\limsup_{t \to \infty} r_0(t) = 2/3$ strictly exceeds the bound
    without the $\psi(\bar{w})$ state-deviation term ($< 4/7$).
- **Amended statements in Lean**:
  - [`Papers.arxiv_2304_08837.sensorResidual_general_le_pointwise`](Papers/arxiv_2304_08837/ResidualBounds.lean),
    [`Papers.arxiv_2304_08837.sensorResidual_general_ae_le`](Papers/arxiv_2304_08837/ResidualBounds.lean),
    [`Papers.arxiv_2304_08837.theoreticalThreshold`](Papers/arxiv_2304_08837/Thresholds.lean), and
    [`Papers.arxiv_2304_08837.limsup_sensorResidual_le`](Papers/arxiv_2304_08837/Thresholds.lean) prove the repaired
    bound with $\ell_\eta$ multiplying the entire observer-error bound (when
    $x(t) = \mathcal{T}^*(z(t))$), together with the $\ell_\eta \le 1$ specialization
    [`Papers.arxiv_2304_08837.sensorResidual_general_le_of_lipschitz_le_one`](Papers/arxiv_2304_08837/ResidualBounds.lean).
  - [`Papers.arxiv_2304_08837.sensorResidual_general_noisy_le_pointwise`](Papers/arxiv_2304_08837/ResidualBounds.lean),
    [`Papers.arxiv_2304_08837.sensorResidual_general_noisy_ae_le`](Papers/arxiv_2304_08837/ResidualBounds.lean),
    [`Papers.arxiv_2304_08837.noisyTheoreticalThreshold`](Papers/arxiv_2304_08837/Thresholds.lean), and
    [`Papers.arxiv_2304_08837.limsup_sensorResidual_le_noisyTheoreticalThreshold`](Papers/arxiv_2304_08837/Thresholds.lean)
    prove the corresponding general bound when $\bar{x}(t) = \mathcal{T}^*(z(t))$ under nonzero
    process noise.

---

### 2. Origin-Shift Normalization in Remark 2 (`arXiv:2304.08837v2`)

- **Source location (`arXiv:2304.08837v2`)**: Section II, Remark 2.
- **Note**: To illustrate why the approximation error
  $\|\mathcal{T}(x) - \hat{\mathcal{T}}_\theta(x)\|$ is bounded on a compact state set
  $\mathcal{X}$, Remark 2 writes
  $$\|\mathcal{T}(x) - \hat{\mathcal{T}}_\theta(x)\| \le \|\mathcal{T}(x)\| + \|\hat{\mathcal{T}}_\theta(x)\| \le \rho^*(\|x\|) + \ell_\theta \|x\|.$$
  The second inequality implicitly normalizes $\mathcal{T}(0) = 0$ and
  $\hat{\mathcal{T}}_\theta(0) = 0$; at $x = 0$ its right-hand side vanishes whereas affine shifts
  satisfy Assumption 2 with $\|\mathcal{T}(0) - \hat{\mathcal{T}}_\theta(0)\| > 0$. The remark's
  substantive conclusion — finiteness and uniform boundedness of the approximation errors over
  compact domains — holds unconditionally by anchoring at any basepoint $x_0 \in \mathcal{X}$.
- **Counterexample and amended statements in Lean**:
  - [`Papers.arxiv_2304_08837.exists_remark2_nonzero_origin_counterexample`](Papers/arxiv_2304_08837/ApproxAndWitnesses.lean)
    gives an affine shift on compact $\mathcal{X} = \overline{B}(0, 1) \subset \mathbb{R}^1$ and
    $\mathcal{Z} = \mathcal{T}(\mathcal{X}) \subset \mathbb{R}^3$ satisfying Assumption 2 with
    $\rho^*(0) + \ell_\theta \|0\| = 0 < 1 = \|\mathcal{T}(0) - \hat{\mathcal{T}}_\theta(0)\|$.
  - [`Papers.arxiv_2304_08837.norm_approxError_le_of_map_zero`](Papers/arxiv_2304_08837/ApproxAndWitnesses.lean) proves
    the exact displayed inequality under $\mathcal{T}(0) = 0$ and $\hat{\mathcal{T}}_\theta(0) = 0$,
    while [`Papers.arxiv_2304_08837.exists_bound_approxError_of_isBounded`](Papers/arxiv_2304_08837/ApproxAndWitnesses.lean),
    [`Papers.arxiv_2304_08837.exists_bound_invApproxError_of_isBounded`](Papers/arxiv_2304_08837/ApproxAndWitnesses.lean), and
    [`Papers.arxiv_2304_08837.exists_bound_invApproxError_on_image_of_isBounded`](Papers/arxiv_2304_08837/ApproxAndWitnesses.lean)
    establish uniform boundedness on arbitrary bounded (hence compact) sets without origin
    vanishing.

## Source & Attribution

- **Title**: Sensor Fault Detection and Isolation in Autonomous Nonlinear Systems Using Neural Network-Based Observers
- **Authors**: John Cao, Muhammad Umar B. Niazi (M. Umar B. Niazi), Matthieu Barreau, and Karl Henrik Johansson
- **Copyright**: Copyright © 2023 John Cao, Muhammad Umar B. Niazi, Matthieu Barreau, and Karl Henrik Johansson (retained under the source license)
- **Source**: [https://arxiv.org/abs/2304.08837](https://arxiv.org/abs/2304.08837) (formalized version: `arXiv:2304.08837v2`, submitted 2023-04-18)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — canonical summary [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/), full legal code [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Pursuant to Section 5 of the CC BY 4.0 license ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)), the original work is provided "as-is" and "as-available", without warranties or representations of any kind, express, implied, statutory, or otherwise.
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2304_08837/` and `Papers/arxiv_2304_08837/*.lean`) and companion documentation (`README.md`) are an AI-generated formalization adapted from the source preprint `arXiv:2304.08837v2`, translating its mathematical definitions, propositions, lemmas, and analytical remarks into machine-checked Lean 4 statements and proofs (including two minor algebraic refinements documented in [Formalization Notes](#formalization-notes)). No endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope

- **Formalized analytical scope**:
  - **Section II ([`Defs.lean`](Papers/arxiv_2304_08837/Defs.lean), [`ApproxAndWitnesses.lean`](Papers/arxiv_2304_08837/ApproxAndWitnesses.lean))**: autonomous nonlinear state-output systems $\dot{x} = f(x) + w$, $y = \phi[h(x) + v + \zeta]$ on `EuclideanSpace ℝ (Fin d)` with complete-failure ($\phi_i(t) \in \{0, 1\}$) and degradation ($\zeta(t) \in \mathbb{R}^{n_y}$) sensor faults; Assumption 1 ($L^\infty$ essential boundedness via `MeasureTheory.eLpNorm` and class-$\mathcal{K}_\infty$ bounded noise effect); NN-KKL observer dynamics $\dot{\hat{z}} = A\hat{z} + B y$, $\hat{x} = \hat{\mathcal{T}}_\eta^*(\hat{z})$, $\hat{y} = h(\hat{x})$; Assumption 2 (Lipschitz neural networks and class-$\mathcal{K}$ uniform injectivity) and Remark 2 (boundedness of approximation errors $\xi, \xi^*$ on bounded/compact sets); sensor residuals $r_i(t)$ and finite-difference differentiated residuals $\tilde{r}_i(t_k)$.
  - **Section III-A & III-B and Appendices A & B ([`ExpDecay.lean`](Papers/arxiv_2304_08837/ExpDecay.lean), [`ResidualBounds.lean`](Papers/arxiv_2304_08837/ResidualBounds.lean), [`Thresholds.lean`](Papers/arxiv_2304_08837/Thresholds.lean), [`ErrataCounterexamples.lean`](Papers/arxiv_2304_08837/ErrataCounterexamples.lean))**: Lemma 2 (matrix-exponential norm decay $\|\exp(A t)\| \le \kappa(V) e^{-c t}$ and integrated forcing bound $\int_0^t \|\exp(A\tau)B\|\,\mathrm{d}\tau \le \frac{\kappa(V)}{c}\|B\|(1 - e^{-c t})$ for real Hurwitz matrices diagonalizable over $\mathbb{C}$ with spectral abscissa gap $c = \min_{\lambda \in \mathrm{eig}(A)} |\mathrm{Re}(\lambda)|$ and Euclidean spectral condition number $\kappa(V) = \|V\|_2 \|V^{-1}\|_2$); Carathéodory variation-of-constants error inequality; Proposition 1 (contraction-based residual upper bound); Lemma 1 (observer latent-error bound); amended Proposition 2, steady-state thresholds $\tau_i$, asymptotic `limsup` bounds along both `Filter.atTop` and `Filter.atTop ⊓ MeasureTheory.ae volume`, and contrapositive fault-detection soundness; test-set error maxima $\hat{\epsilon}, \hat{\epsilon}^*$.
  - **Section III-C ([`Defs.lean`](Papers/arxiv_2304_08837/Defs.lean))**: finite-sample empirical differentiated-residual threshold $r_\Delta$ (`empiricalDiffThreshold`, Eq. (10)) and its supremum/order characterizations.
  - **Section IV & Remark 3 ([`Kuramoto.lean`](Papers/arxiv_2304_08837/Kuramoto.lean))**: product-of-spectral-norms Lipschitz and strict-contraction bounds for multi-layer ReLU artificial neural networks (`NeuralNetwork.ANN`); smoothness ($C^\infty$) and global Lipschitz continuity of the $n$-oscillator Kuramoto vector field $\dot{\theta}_i = \omega_i + \sum_j a_{ij}\sin(\theta_i - \theta_j)$ (Eq. (11)) and $1$-Lipschitz sensor coordinate projections; Kronecker observer matrices $A = \Lambda \otimes I_{n_y}$ and $B = \Gamma \otimes I_{n_y}$ (Hurwitz stability equivalence, Popov–Belevitch–Hautus controllability under distinct diagonal entries of $\Lambda$, exact Euclidean operator norm $\|B\|_2 = \sqrt{m}$, and specialization to the $10$-node, $5$-sensor, $105$-state setup).
- **Out-of-scope empirical/numerical material**: Runge–Kutta-4 trajectory simulations, Latin hypercube random sampling, neural-network weight training runs, and empirical performance plots in Section IV-B and IV-C (Figs. 1–2), together with the qualitative discussion of abrupt vs. smooth fault spikes in Section III-C beyond Eq. (10), are numerical/empirical demonstrations rather than analytical theorems and are not formalized.

## Section-to-Module Mapping

| Paper Section / Result (`arXiv:2304.08837v2`) | Lean Module | Key Declarations (`Papers.arxiv_2304_08837.*`) |
|:--- |:--- |:--- |
| Sec. II, System & Fault Model (Eqs. (1), (1a)–(1b)) | [`Defs.lean`](Papers/arxiv_2304_08837/Defs.lean) | `IsSystemTrajectory`, `IsFaultIndicator`, `IsFaultFreeAt`, `IsFaultFree`, `measuredOutput`, `measuredOutput_of_isFaultFreeAt` |
| Sec. II, Assumption 1 | [`Defs.lean`](Papers/arxiv_2304_08837/Defs.lean) | `IsEssBounded`, `IsCoordEssBounded`, `HasBoundedNoiseEffect`, `IsCoordEssBounded.ae_norm_le_sqrt_mul` |
| Sec. II, NN-KKL Observer, Assumption 2 & Remark 2 (Eqs. (2), (2a)–(2c)) | [`Defs.lean`](Papers/arxiv_2304_08837/Defs.lean), [`ApproxAndWitnesses.lean`](Papers/arxiv_2304_08837/ApproxAndWitnesses.lean) | `IsObserverTrajectory`, `IsUniformlyInjectiveOn`, `approxError`, `invApproxError`, `norm_approxError_le_of_map_zero`, `exists_bound_approxError_of_isBounded`, `exists_bound_invApproxError_of_isBounded`, `exists_bound_invApproxError_on_image_of_isBounded`, `exists_remark2_nonzero_origin_counterexample` |
| Sec. II, Residuals (Eqs. (3)–(4)) | [`Defs.lean`](Papers/arxiv_2304_08837/Defs.lean) | `sensorResidual`, `sensorResidual_eq_of_isFaultFreeAt`, `diffResidual`, `diffResidual_le_add_div` |
| Sec. III-A & App. A, Proposition 1 (Eqs. (5)–(7)) | [`ResidualBounds.lean`](Papers/arxiv_2304_08837/ResidualBounds.lean) | `sensorResidual_le_of_isFaultFreeAt`, `norm_state_sub_estimate_le`, `norm_latent_sub_estimate_le`, `norm_state_sub_estimate_contraction_le`, `sensorResidual_contraction_le_pointwise`, `sensorResidual_contraction_ae_le` |
| Sec. III-A, Remark 3 (ReLU ANN Lipschitz & Contraction) | [`Kuramoto.lean`](Papers/arxiv_2304_08837/Kuramoto.lean) | `lipschitzWith_relu_scalar`, `annWeightNormProd`, `norm_realize_relu_sub_le`, `norm_realizeEuclidVec_relu_sub_le`, `annWeightNormProd_lt_one_of_forall_lt_one` |
| Sec. III-A & App. B, Lemma 1 & Lemma 2 (Eqs. (15)–(18)) | [`ExpDecay.lean`](Papers/arxiv_2304_08837/ExpDecay.lean), [`ResidualBounds.lean`](Papers/arxiv_2304_08837/ResidualBounds.lean) | `spectralAbscissaGap`, `norm_exp_smul_le_of_diag`, `integral_norm_exp_smul_mul_le_of_diag`, `norm_sol_le_variationOfConstants`, `norm_sol_le_of_diag_of_ae_bound`, `ae_norm_sigma_le`, `norm_observer_error_le` |
| Sec. III-A & III-B, Proposition 2 & Detection Threshold $\tau_i$ (Eqs. (8)–(9)) | [`ResidualBounds.lean`](Papers/arxiv_2304_08837/ResidualBounds.lean), [`Thresholds.lean`](Papers/arxiv_2304_08837/Thresholds.lean), [`ErrataCounterexamples.lean`](Papers/arxiv_2304_08837/ErrataCounterexamples.lean), [`ApproxAndWitnesses.lean`](Papers/arxiv_2304_08837/ApproxAndWitnesses.lean) | `sensorResidual_general_le_pointwise`, `sensorResidual_general_ae_le`, `sensorResidual_general_le_of_lipschitz_le_one`, `sensorResidual_general_noisy_le_pointwise`, `testApproxErrorMax`, `testInvApproxErrorMax`, `theoreticalThreshold`, `noisyTheoreticalThreshold`, `limsup_sensorResidual_le`, `limsup_ae_sensorResidual_le`, `exists_fault_of_sensorResidual_gt_general_bound`, `not_isFaultFree_of_frequently_gt_theoreticalThreshold`, `erratum1_refutes_prop2_at_one`, `erratum1_refutes_limsup_and_threshold`, `exists_counterexample_prop2_noisy_latent_mismatch`, `exists_joint_residual_bounds_witness` |
| Sec. III-C, Empirical Isolation Threshold $r_\Delta$ (Eq. (10)) | [`Defs.lean`](Papers/arxiv_2304_08837/Defs.lean) | `empiricalDiffThreshold`, `le_empiricalDiffThreshold`, `empiricalDiffThreshold_le_iff` |
| Sec. IV-A & IV-B, Kuramoto Dynamics & Kronecker Observer (Eq. (11)) | [`Kuramoto.lean`](Papers/arxiv_2304_08837/Kuramoto.lean) | `kuramotoVectorField`, `contDiff_kuramotoVectorField`, `norm_kuramotoVectorField_sub_le`, `kuramotoOutputMap`, `observerStateMatrix`, `observerInputMatrix`, `isHurwitzStable_observerStateMatrix_iff`, `opNorm_observerInputMatrix`, `isControllable_observerPair_of_injective`, `kuramotoLambda_min_abs`, `isHurwitzStable_kuramotoObserverA`, `isControllable_kuramotoObserverPair`, `opNorm_kuramotoObserverB` |
