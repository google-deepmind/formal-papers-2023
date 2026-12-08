# Instantaneous Frequency Estimation in Unbalanced Systems Using Affine Differential Geometry

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the analytical theory, differential-geometric frequency estimators,
slow-modulation perturbation bounds, and closed-form ac voltage benchmarks from `arXiv:2310.12299v2`.

## Formalization Notes

During the formalization of Ali Alshawabkeh, Georgios Tzounas, Ángel Molina-García, and Federico
Milano, *"Instantaneous Frequency Estimation in Unbalanced Systems Using Affine Differential
Geometry"* (`arXiv:2310.12299v2`, compiled source `freqaffine.tex`),
four minor statement and sign-convention discrepancies were noted. None of them undermines the
paper's central estimator

$$\omega_a(t) = \sqrt{\frac{[\dot{\mathbf{v}}(t), \ddot{\mathbf{v}}(t)]}{[\mathbf{v}(t), \dot{\mathbf{v}}(t)]}}$$

(Eq. (22)): each discrepancy is documented below with its exact location in
`arXiv:2310.12299v2`, a compiling witness on smooth non-inflectional curves satisfying all standing
assumptions of the paper, and the corresponding repaired Lean theorem.

---

### 1. Collinearity vs. "Linearly Independent" in Section II (lines 159–160)

- **Compiled source location (`arXiv:2310.12299v2`)**: Section II, `freqaffine.tex` lines 154–164,
  between Eq. (6) and Eq. (8).
- **Source statement**: Differentiating the unit-bracket normalization
  $[\mathbf{x}'(\sigma), \mathbf{x}''(\sigma)] = 1$ (Eq. (5)) with respect to $\sigma$
  gives $[\mathbf{x}'(\sigma), \mathbf{x}'''(\sigma)] = 0$ (line 157). Lines 159–160 then state:
  *"This result implies that $\mathbf{x}'$ and $\mathbf{x}'''$ are linearly independent, leading to
  the relationship: $\mathbf{x}'''(\sigma) = -\kappa_a(\sigma)\,\mathbf{x}'(\sigma)$."*
- **Mathematical note**: For two vectors in $\mathbb{R}^2$ with $\mathbf{x}'(\sigma) \neq 0$,
  vanishing of the determinant $[\mathbf{x}'(\sigma), \mathbf{x}'''(\sigma)] = 0$ expresses
  **linear dependence** (collinearity), rather than linear independence; collinearity with the
  nonzero affine tangent $\mathbf{x}'(\sigma)$ is precisely what implies that $\mathbf{x}'''(\sigma)$
  is a scalar multiple $-\kappa_a(\sigma)\,\mathbf{x}'(\sigma)$.
- **Compiling witness**: `Papers.arxiv_2310_12299.not_linearIndependent_affineParamTangent_affineParamThirdDeriv`
  (in `Papers/arxiv_2310_12299/AffinePlaneCurve.lean`) proves `¬ LinearIndependent ℝ ![x', x''']`
  for every $C^3$ plane curve at any non-inflectional point $[\dot{\mathbf{x}}(t),
  \ddot{\mathbf{x}}(t)] \neq 0$, instantiated concretely on the smooth unit circle
  $t \mapsto (\cos t, \sin t)$ (which satisfies $[\dot{\mathbf{x}}, \ddot{\mathbf{x}}] \equiv 1$
  and $\kappa_a \equiv 1 > 0$ everywhere) in `Papers.arxiv_2310_12299.not_linearIndependent_planarUnitCircle_deriv_three`.
- **Formalized statement**: `Papers.arxiv_2310_12299.planarDetForm_affineParamTangent_affineParamThirdDeriv` and
  `Papers.arxiv_2310_12299.affineParamThirdDeriv_eq_neg_curvature_smul`.

---

### 2. Signed Affine Speed Orientation on Clockwise Ellipses and Single-Phase Lifts (Section III-A1, Eq. (18), lines 290–295, and Section III-B1, Eq. (26), lines 398–408)

- **Compiled source location (`arXiv:2310.12299v2`)**: Section III-A1,
  Eq. (18) (`freqaffine.tex` lines 290–295), and Section III-B1,
  Eqs. (25)–(26) (`freqaffine.tex` lines 392–408).
- **Source statement**: For stationary elliptical voltages
  $v_1(t) = V_1 \cos(\omega_0 t + \theta_0)$, $v_2(t) = V_2 \sin(\omega_0 t + \theta_0)$ with
  $\omega_0 > 0$, Eq. (14) writes $\dot{\sigma} = [\mathbf{v}, \dot{\mathbf{v}}]^{1/3}
  = (\omega_0 V_1 V_2)^{1/3}$ and Eq. (18) writes
  $\omega_0 = \sqrt{\kappa_a}\,\dot{\sigma} = \sqrt{[\dot{\mathbf{v}}, \ddot{\mathbf{v}}] /
  [\mathbf{v}, \dot{\mathbf{v}}]}$. In Section III-B1, lifting $v(t) = V \cos(\omega_0 t + \theta_0)$
  via $v_1 = v$, $v_2 = \dot{v}$ (Eq. (23)) yields $v_2(t) = -\omega_0 V \sin(\omega_0 t +
  \theta_0)$ (Eq. (25)), after which lines 398–408 substitute $V_1 = V$ and
  $V_2 = +\omega_0 V$ to state $\dot{\sigma} = (\omega_0 V)^{2/3}$ (Eq. (26)) and
  invoke Eq. (18).
- **Mathematical note**: Over $\mathbb{R}$, the real odd cube root $w \mapsto \mathrm{sgn}(w)\,
  |w|^{1/3}$ (`Real.signedCbrt`) preserves the sign of $[\mathbf{v}, \dot{\mathbf{v}}] =
  \omega_0 V_1 V_2$. Whenever $V_1 V_2 < 0$ (clockwise elliptical traversal) — and in particular for
  every nonzero stationary single-phase cosine lift, where $V_1 = V$ and $V_2 = -\omega_0 V$ have
  opposite signs so $[\mathbf{v}, \dot{\mathbf{v}}] = -\omega_0^2 V^2 < 0$ — the signed affine speed
  is negative, $\dot{\sigma} = -((\omega_0 V)^2)^{1/3} < 0$, and therefore
  $\sqrt{\kappa_a}\,\dot{\sigma} = -\omega_0 < 0$ rather than $+\omega_0$. Because both brackets
  $[\mathbf{v}, \dot{\mathbf{v}}] = -\omega_0^2 V^2$ and $[\dot{\mathbf{v}}, \ddot{\mathbf{v}}] =
  -\omega_0^4 V^2$ are negative, their ratio is positive and the bracket-quotient estimator
  $\omega_a = \sqrt{[\dot{\mathbf{v}}, \ddot{\mathbf{v}}] / [\mathbf{v}, \dot{\mathbf{v}}]}$ cancels
  the orientation sign and still recovers $+\omega_0$ identically.
- **Compiling witness**: `Papers.arxiv_2310_12299.singlePhaseStationary_signedAffineSpeed_counterexample` (in
  `Papers/arxiv_2310_12299/SinglePhaseEstimation.lean`) evaluates the smooth non-inflectional
  stationary single-phase trajectory at $V = 12$, $\omega_0 = 100\pi$ (`Papers.arxiv_2310_12299.gridOmega`), and
  $\theta_0 = 0$, proving both $\dot{\sigma}(t) \neq ((\omega_0 V)^2)^{1/3}$ and
  $\sqrt{\kappa_a(t)}\,\dot{\sigma}(t) \neq \omega_0$; see also
  `Papers.arxiv_2310_12299.sqrt_curvature_mul_signedAffineSpeed_stationaryEllipticPosition_of_neg` in
  `Papers/arxiv_2310_12299/FrequencyEstimation.lean`.
- **Amended statements**: `Papers.arxiv_2310_12299.signedAffineSpeed_singlePhaseStationary` ($\dot{\sigma} =
  -((\omega_0 V)^2)^{1/3}$), `Papers.arxiv_2310_12299.equiaffineSpeed_singlePhaseStationary` ($|\dot{\sigma}| =
  ((\omega_0 V)^2)^{1/3}$), `Papers.arxiv_2310_12299.affineParamCurvature_singlePhaseStationary`,
  `Papers.arxiv_2310_12299.sqrt_curvature_mul_equiaffineSpeed_stationaryEllipticPosition`
  ($\sqrt{\kappa_a}\,|\dot{\sigma}| = \omega_0$ for all $V_1, V_2 \neq 0$),
  `Papers.arxiv_2310_12299.sqrt_curvature_mul_signedAffineSpeed_stationaryEllipticPosition_of_pos`
  ($\sqrt{\kappa_a}\,\dot{\sigma} = \omega_0$ when $V_1 V_2 > 0$),
  `Papers.arxiv_2310_12299.affineInstFreq_stationaryEllipticVoltage`, and
  `Papers.arxiv_2310_12299.affineInstFreq_singlePhaseDerivativeLift_cos`.

---

### 3. Coriolis Factor $2$ and Second-Coordinate Signs in the Unnumbered $\ddot{\mathbf{v}}$ Display (Section III-A2, lines 335–352)

- **Compiled source location (`arXiv:2310.12299v2`)**: Section III-A2, unnumbered
  display on `freqaffine.tex` lines 335–352 following Eq. (21).
- **Source statement**: For $\mathbf{v}(t) = V_1(t)\cos\vartheta(t)\,\mathbf{e}_1 +
  V_2(t)\sin\vartheta(t)\,\mathbf{e}_2$ (Eq. (19)), lines 328–331 state
  $\dot{\mathbf{v}} = (\dot{V}_1\cos\vartheta - \dot{\vartheta}V_1\sin\vartheta)\mathbf{e}_1 +
  (\dot{V}_2\sin\vartheta + \dot{\vartheta}V_2\cos\vartheta)\mathbf{e}_2$, and lines 337–350 write
  $$\ddot{\mathbf{v}} = -\bigl(\ddot{\vartheta}V_1\sin\vartheta + \dot{\vartheta}^2 V_1\cos\vartheta + \dot{\vartheta}\dot{V}_1\sin\vartheta - \ddot{V}_1\cos\vartheta\bigr)\mathbf{e}_1 + \bigl(\ddot{\vartheta}V_2\cos\vartheta + \dot{\vartheta}^2 V_2\sin\vartheta + \dot{\vartheta}\dot{V}_2\cos\vartheta - \ddot{V}_2\sin\vartheta\bigr)\mathbf{e}_2.$$
- **Mathematical note**: Differentiating $\dot{\mathbf{v}}$ once more by the product rule produces a
  factor of $2$ on both Coriolis terms ($\dot{\vartheta}\dot{V}_1\sin\vartheta$ and
  $\dot{\vartheta}\dot{V}_2\cos\vartheta$), and in the $\mathbf{e}_2$ component gives
  $-\dot{\vartheta}^2 V_2\sin\vartheta + \ddot{V}_2\sin\vartheta$ rather than
  $+\dot{\vartheta}^2 V_2\sin\vartheta - \ddot{V}_2\sin\vartheta$ (in particular, for constant
  $V_2$ and constant $\dot{\vartheta} = \omega_0$, the $\mathbf{e}_2$ component must reduce to
  $-\omega_0^2 V_2\sin\vartheta$ as in Eq. (16)).
- **Compiling witness**: `Papers.arxiv_2310_12299.printedTransientDeriv2_ne_deriv2` (in
  `Papers/arxiv_2310_12299/FrequencyEstimation.lean`) compares the printed expression
  `Papers.arxiv_2310_12299.printedTransientDeriv2` against the true second derivative on the paper's smooth,
  non-inflectional slow-modulation benchmark Case E2 ($V_1(t) = V_2(t) = 12 + 3\sin(\pi t)$,
  $\vartheta(t) = 100\pi t$) at $t = 1 / 200$, proving strict inequality in **both** coordinates.
- **Formalized statement**: `Papers.arxiv_2310_12299.deriv2_transientEllipticVoltage` establishes
  $$\ddot{\mathbf{v}} = -\bigl(\ddot{\vartheta}V_1\sin\vartheta + \dot{\vartheta}^2 V_1\cos\vartheta + 2\dot{\vartheta}\dot{V}_1\sin\vartheta - \ddot{V}_1\cos\vartheta\bigr)\mathbf{e}_1 + \bigl(\ddot{\vartheta}V_2\cos\vartheta - \dot{\vartheta}^2 V_2\sin\vartheta + 2\dot{\vartheta}\dot{V}_2\cos\vartheta + \ddot{V}_2\sin\vartheta\bigr)\mathbf{e}_2,$$
  which underpins the exact frequency-modulated theorem
  `Papers.arxiv_2310_12299.affineInstFreq_transientEllipticVoltage_const_amp` and the slow-modulation error bounds
  `Papers.arxiv_2310_12299.abs_affineInstFreq_transientEllipticVoltage_sub_le` and
  `Papers.arxiv_2310_12299.abs_affineInstFreq_transientEllipticVoltage_sub_le_of_avg`.

---

### 4. Exact Constancy vs. Bounded Envelope Perturbation of $\omega_a$ on Amplitude-Modulated Cases E2 and E4 (Section IV-A, lines 478 and 515)

- **Compiled source location (`arXiv:2310.12299v2`)**: Section IV-A,
  `freqaffine.tex` line 478 (balanced Case E2) and line 515 (unbalanced Cases E3–E5).
- **Source statement**:
  - For balanced benchmarks E1 ($V_i = 12\;\mathrm{kV}$) and E2
    ($V_i(t) = 12 + 3\sin(\pi t)\;\mathrm{kV}$, $\phi_i = 0$, $\omega_0 = 100\pi\;\mathrm{rad/s}$),
    line 478 states that *"the curve in the plane $(\alpha, \beta)$ is a circle"* and that both
    geometric estimators *"return, as expected, a constant frequency ($\omega_a = \omega_\kappa =
    1\;\mathrm{pu}$, $\forall t$)"*.
  - For unbalanced benchmarks E3, E4 ($V_{\mathrm{a}}(t) = V_{\mathrm{c}}(t) = 12 + 3\sin(\pi t)\;
    \mathrm{kV}$, $V_{\mathrm{b}}(t) = 8 + 2\sin(2\pi t)\;\mathrm{kV}$, $\phi_i = 0$), and E5, line
    515 states that *"in all three examples, the curves in the $(\alpha, \beta)$ plane are ellipses"*
    and that *"Eq. (22) returns a constant $\omega_a$ equal to $\omega_0$ (in pu)"*.
- **Mathematical note**: On E1, E3, and E5 (where all phase amplitudes are constant), the Clarke
  trajectory is indeed a circle or stationary ellipse and $\omega_a(t) = \omega_0$ holds identically
  (`Papers.arxiv_2310_12299.affineInstFreq_clarkeCaseE1`, `Papers.arxiv_2310_12299.affineInstFreq_clarkeCaseE3`,
  `Papers.arxiv_2310_12299.affineInstFreq_clarkeCaseE5`); likewise $\omega_\kappa(t) = \omega_0$ holds identically on
  E2 because radial scaling cancels out of $[\mathbf{v}, \dot{\mathbf{v}}] / \|\mathbf{v}\|^2$
  (`Papers.arxiv_2310_12299.frenetInstFreq_clarkeCaseE2`). However, when the amplitude envelopes vary in time:
  - On E2, the $(\alpha, \beta)$ trajectory has time-varying Euclidean norm $\sqrt{3 / 2}\,V(t)$
    (a breathing spiral rather than a circle of fixed radius) and satisfies the exact identity
    $$\omega_a(t)^2 = \omega_0^2 + \frac{2\dot{V}(t)^2 - V(t)\ddot{V}(t)}{V(t)^2}$$
    (`Papers.arxiv_2310_12299.affineInstFreq_sq_clarkeThreePhaseWaveform_balanced_zero_phase`). In particular, at
    $t = 0$ one has $\omega_a(0) = \pi\sqrt{10000 + 1 / 8} > 100\pi$, whereas at $t = 1 / 2$ one has
    $\dot{V}(1 / 2) = 0$ and $\ddot{V}(1 / 2) = -3\pi^2 < 0$, so $\omega_a$ is not literally
    constant, although its relative deviation from $1\;\mathrm{pu}$ never exceeds $10^{-4}\;
    \mathrm{pu}$ (visually indistinguishable from $1\;\mathrm{pu}$ in Figure 1).
  - On E4, unequal $1\;\mathrm{Hz}$ and $2\;\mathrm{Hz}$ amplitude modulations make both
    $[\mathbf{v}(t), \dot{\mathbf{v}}(t)]$ and $\omega_a(t)$ time-varying (with $\omega_a(0) <
    \omega_0 < \omega_a(1 / 2)$), while the trajectory remains globally non-inflectional
    ($[\mathbf{v}(t), \dot{\mathbf{v}}(t)] > 0$ for all $t \in \mathbb{R}$) and $\omega_a(t) /
    \omega_0$ stays uniformly within $1 / 50\;\mathrm{pu}$ of $1\;\mathrm{pu}$ as predicted by the
    slow-modulation regime Eq. (21).
- **Compiling witnesses**:
  - Case E2 (`Papers/arxiv_2310_12299/CaseStudies.lean`): `Papers.arxiv_2310_12299.norm_clarkeCaseE2_not_const`,
    `Papers.arxiv_2310_12299.affineInstFreq_clarkeCaseE2_zero_eq`,
    `Papers.arxiv_2310_12299.affineInstFreq_clarkeCaseE2_zero_ne_gridOmega`, and
    `Papers.arxiv_2310_12299.affineInstFreq_clarkeCaseE2_not_const`.
  - Case E4 (`Papers/arxiv_2310_12299/CaseStudies.lean` and
    `Papers/arxiv_2310_12299/TransientBenchmarks.lean`): `Papers.arxiv_2310_12299.planarDetForm_clarkeCaseE4_pos`
    (global non-inflectionality), `Papers.arxiv_2310_12299.planarDetForm_clarkeCaseE4_not_const`,
    `Papers.arxiv_2310_12299.affineInstFreq_clarkeCaseE4_zero_lt_gridOmega`,
    `Papers.arxiv_2310_12299.affineInstFreq_clarkeCaseE4_zero_ne_gridOmega`, and
    `Papers.arxiv_2310_12299.affineInstFreq_clarkeCaseE4_not_const`.
- **Amended statements**: `Papers.arxiv_2310_12299.frenetInstFreq_clarkeCaseE2`,
  `Papers.arxiv_2310_12299.affineInstFreq_sq_clarkeThreePhaseWaveform_balanced_zero_phase`,
  `Papers.arxiv_2310_12299.abs_affineInstFreq_clarkeCaseE2_pu_sub_one_le`
  ($|\omega_a(t) / \omega_0 - 1| \le 1 / 10000$ for all $t \in \mathbb{R}$), and
  `Papers.arxiv_2310_12299.abs_affineInstFreq_clarkeCaseE4_pu_sub_one_le`
  ($|\omega_a(t) / \omega_0 - 1| \le 1 / 50$ for all $t \in \mathbb{R}$).

## Source & Attribution

- **Title**: *Instantaneous Frequency Estimation in Unbalanced Systems Using Affine Differential Geometry*
- **Authors / Creators**: Ali Alshawabkeh, Georgios Tzounas, Ángel Molina-García, and Federico Milano
- **Source Preprint**: https://arxiv.org/abs/2310.12299 (`arXiv:2310.12299v2`, posted 2023-10-18)
- **Copyright Notice**: Copyright © 2023 Ali Alshawabkeh, Georgios Tzounas, Ángel Molina-García, and Federico Milano (retained under the license below; the source preprint acknowledges support from Sustainable Energy Authority of Ireland Grant No. RDD/00681 and Seneca Foundation Grant No. 22213/EE/23).
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — canonical license URL: https://creativecommons.org/licenses/by/4.0/ ; full legal code: https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: In accordance with Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode), the original work is licensed "as-is" and "as-available", without warranties or representations of any kind.
- **Adaptation / Modification Notice**: The Lean 4 source files (`Papers/arxiv_2310_12299/` and `Papers/arxiv_2310_12299/*.lean`) together with `README.md` are an AI-generated formalization adapted from `arXiv:2310.12299v2`.
- **Non-Endorsement**: Nothing in this adapted work implies endorsement by, or affiliation with, the original authors or their institutions.

## Scope

All Lean declarations in `Papers.arxiv_2310_12299` compile without `sorry` in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), using no additional axioms or unproved hypotheses.

- **In scope**: every analytical definition, moving-frame identity, invariant frequency formula, slow-modulation error regime, and closed-form three-phase and single-phase test signal in Sections II, III, and IV of `arXiv:2310.12299v2` (including the quarter-period transport-delay quadrature construction $t \mapsto (v(t), v(t - \tau))$ in Section IV-D).
- **Outside analytical scope**: empirical 10.25 kHz stator voltage dip recordings from a 690 V, 2.0 MW doubly-fed induction generator (DFIG) post-processed with second-order Butterworth and IIR digital filters in Section IV-C and Figure 5b, as well as time-domain synchronous reference frame phase-locked loop (SRF-PLL) and finite-difference numerical simulation traces in Section IV whose controller transfer-function gains and sampling discretizations are not specified as closed-form equations in `freqaffine.tex`.

## Section-to-Module Mapping

| Paper section (`arXiv:2310.12299v2`) | Lean module | Mathematical content |
|:--- |:--- |:--- |
| Section II | `Papers.arxiv_2310_12299.AffinePlaneCurve` | Signed affine speed $\dot{\sigma} = [\dot{\mathbf{x}}, \ddot{\mathbf{x}}]^{1/3}$ and arc length $\sigma(t)$, chain-rule affine moving frame $(\mathbf{x}', \mathbf{x}'')$, unit-bracket identity $[\mathbf{x}', \mathbf{x}''] = 1$, collinearity $[\mathbf{x}', \mathbf{x}'''] = 0$ and third-order Frenet equation $\mathbf{x}''' = -\kappa_a \mathbf{x}'$, reparameterization and $\mathrm{SL}_2(\mathbb{R})$ invariance, constant-Wronskian formulas, and conic curvature trichotomy ($\kappa_a = 0$ parabola, $\kappa_a > 0$ ellipse, $\kappa_a < 0$ hyperbola). |
| Section III intro (Eqs. (9)–(12)) & Section IV Frenet estimator | `Papers.arxiv_2310_12299.ClarkeTransform` | Faraday flux–voltage velocity identification $\mathbf{v} = -\dot{\boldsymbol{\varphi}} = \dot{\mathbf{x}}$, power-invariant Clarke transform $T_{\alpha\beta} : \mathbb{R}^3 \to \mathbb{R}^2$ (coisometry, zero-sequence kernel, Pythagorean norm decomposition, Cauchy–Binet cyclic phase-pair bracket identity), affine estimator $\omega_a(\mathbf{v}) = \sqrt{[\dot{\mathbf{v}}, \ddot{\mathbf{v}}] / [\mathbf{v}, \dot{\mathbf{v}}]}$ ($\mathrm{GL}_2(\mathbb{R})$ invariance), and Frenet estimator $\omega_\kappa(\mathbf{v}) = [\mathbf{v}, \dot{\mathbf{v}}] / \|\mathbf{v}\|^2$ (radial modulation invariance and Euclidean Frenet curvature bridge $\|\dot{\mathbf{x}}\|\,\kappa_x = |\omega_\kappa(\dot{\mathbf{x}})|$). |
| Section III-A | `Papers.arxiv_2310_12299.FrequencyEstimation` | Flux–position–voltage derivative bridges, exact recovery $\omega_a = \omega_0$ and $\sqrt{\kappa_a}\,|\dot{\sigma}| = \omega_0$ on stationary unbalanced ellipses ($V_1, V_2 \neq 0$), exact recovery $\omega_a(t) = \dot{\vartheta}(t)$ under constant amplitudes and $C^2$ phase modulation, quantitative $O(\varepsilon \omega_0)$ slow-modulation tracking bounds matching Eqs. (20)–(21), and fifth-harmonic inflection sign-change witnesses. |
| Section III-B & Section IV-D (Eq. (32)) | `Papers.arxiv_2310_12299.SinglePhaseEstimation` | Single-phase derivative-quadrature lift $\mathbf{v}(t) = (v(t), \dot{v}(t))$, stationary cosine/sine affine invariants and exact $\omega_a = \omega_0$ recovery, $C^3$ slow-modulation $O(\varepsilon \omega_0)$ tracking bounds matching Eq. (29), and global non-inflectionality plus exponential tracking bound $\le \frac{1}{10}\omega_0 e^{-t}$ on the damped phase-oscillation signal Eq. (32). |
| Section IV-A, IV-B, IV-D | `Papers.arxiv_2310_12299.CaseStudies` | General unbalanced three-phase waveform family and Clarke projection, exact stationary unbalanced recovery $\omega_a = \omega_0$ whenever $\sum_{\mathrm{cyc}} V_i V_j \sin\Delta\theta_{ij} \neq 0$, balanced radial-modulation identities, benchmarks E1–E7 definitions and stationary/balanced/Frenet-ripple properties, and quarter-period transport-delay quadrature lift `Papers.arxiv_2310_12299.delayQuadratureLift`. |
| Section IV-A, IV-B | `Papers.arxiv_2310_12299.TransientBenchmarks` | Exact synchronous phase-modulation recovery $\omega_a(t) = \omega_0 + \dot{\varphi}(t)$ (cancellation of $\ddot{\varphi}$ in $[\dot{\mathbf{v}}, \ddot{\mathbf{v}}]$) and Case E6 identity $\omega_a = \omega_\kappa$, Case E4 non-constancy and global $1 / 50\;\mathrm{pu}$ accuracy bound, and Case E7 uniform $\frac{1}{40}\omega_0$ tracking bound for $\omega_a$ alongside Frenet estimator overshoot $\omega_\kappa(5 / 4) > \omega_0$ at stationary phase instants. |

## Key Formalized Results

- **Invariance of the affine estimator (`Papers.arxiv_2310_12299.affineInstFreq_linear_comp`)**: for every invertible linear transformation $A \in \mathrm{GL}_2(\mathbb{R})$ and twice-differentiable planar signal $\mathbf{v} : \mathbb{R} \to \mathbb{R}^2$, $\omega_a(A \circ \mathbf{v})(t) = \omega_a(\mathbf{v})(t)$ because $\det A \neq 0$ factors out identically from both $[\mathbf{v}, \dot{\mathbf{v}}]$ and $[\dot{\mathbf{v}}, \ddot{\mathbf{v}}]$.
- **Unbalanced stationary and synchronous three-phase exactness (`Papers.arxiv_2310_12299.affineInstFreq_stationary_clarkeThreePhaseWaveform`, `Papers.arxiv_2310_12299.affineInstFreq_synchronous_clarkeThreePhaseWaveform`)**: for arbitrary constant phase magnitudes $(V_{\mathrm{a}}, V_{\mathrm{b}}, V_{\mathrm{c}})$, arbitrary phase displacements $(\zeta_{\mathrm{b}}, \zeta_{\mathrm{c}})$ with nonzero oriented Clarke ellipse area, and any $C^2$ common phase swing $\varphi(t)$ with $\omega_0 + \dot{\varphi}(t) > 0$, the angular acceleration $\ddot{\varphi}(t)$ cancels out of $[\dot{\mathbf{v}}, \ddot{\mathbf{v}}]$ and $\omega_a(\mathbf{v})(t) = \omega_0 + \dot{\varphi}(t)$ holds with zero error (instantiated on Cases E1, E3, E5, and E6).
- **Quantitative slow-modulation approximations (`Papers.arxiv_2310_12299.abs_affineInstFreq_transientEllipticVoltage_sub_le`, `Papers.arxiv_2310_12299.abs_affineInstFreq_transientEllipticVoltage_sub_le_of_avg`, `Papers.arxiv_2310_12299.abs_affineInstFreq_singlePhaseDerivativeLift_cos_sub_le`, `Papers.arxiv_2310_12299.abs_affineInstFreq_singlePhaseDerivativeLift_cos_sub_le_of_avg`)**: explicit non-asymptotic $O(\varepsilon \omega_0)$ error bounds turning the asymptotic conditions Eqs. (20), (21), and (29) into concrete inequalities for both three-phase ($C^2$) and single-phase ($C^3$) modulated waveforms.
- **Analytical benchmark comparisons (Cases E1–E7 and Eq. (32))**: complete characterization of all seven three-phase test cases and the single-phase test case, including periodic $2\omega_0$ ripple of $\omega_\kappa$ on stationary unbalanced Cases E3 and E5, uniform perturbation bounds on amplitude-modulated Cases E2 ($\le 10^{-4}\;\mathrm{pu}$) and E4 ($\le 1 / 50\;\mathrm{pu}$), uniform tracking within $\frac{1}{40}\omega_0$ versus Frenet overshoot at $t = 5 / 4$ on unequal-frequency Case E7, and uniform $\frac{1}{10}\omega_0 e^{-t}$ tracking on Eq. (32).

See `## Formalization Notes` for formalization notes on four minor statement and sign-convention discrepancies identified in `arXiv:2310.12299v2`.
