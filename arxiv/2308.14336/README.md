# Generalized Deterministic-Random Tradeoff in Integrated Sensing and Communications: The Sensing-Optimal Operating Point

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2308.14336v1`, verified in Lean under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

This section records five formalization notes for `arXiv:2308.14336v1` (`sync_icassp.tex`): three
minor typographical discrepancies in displayed equations of Section 3, the implicit false-alarm
threshold $0 < P_{\mathrm{FA}} < e^{-2}$ governing the two-point regime in Section 3.2, and a
boundary clarification for Lemma 1 in Appendix A (together with three minor typographical slips in
its equations/proof). Each note is accompanied by compiling Lean 4 witnesses and amended theorems.

---

### 1. Inflection Point Formula for $f(P)$ (Section 3.2, Eq. (29), `sync_icassp.tex` lines 328–332)

#### Source Statement (`arXiv:2308.14336v1`, Eq. (29), `sync_icassp.tex` lines 328–332)

For the maximum fixed-power detection probability curve (Eq. (28))
$$f(P) = P_{\mathrm{FA}}^{(1 + \alpha P)^{-1}} = \exp\left(\frac{\ln P_{\mathrm{FA}}}{1 + \alpha P}\right), \qquad \alpha = \frac{\overline{A^2} T}{N_0}\lambda_{\max}(\mathbf{H}_{\mathrm{s}}^{\mathrm{H}}\mathbf{H}_{\mathrm{s}}) > 0, \quad 0 < P_{\mathrm{FA}} < 1,$$
Eq. (29) (lines 328–332) states that $f$ is convex when
$$P < -\frac{\ln P_{\mathrm{FA}}}{2\alpha^3} - \frac{1}{\alpha} = P_*,$$
and concave when $P > P_*$.

#### Clarification

Differentiating $f(P)$ twice with respect to $P > -1/\alpha$ gives
$$f'(P) = -\frac{\alpha \ln P_{\mathrm{FA}}}{(1 + \alpha P)^2} f(P),$$
$$f''(P) = \frac{\alpha^2 (-\ln P_{\mathrm{FA}}) f(P)}{(1 + \alpha P)^4} \bigl(-\ln P_{\mathrm{FA}} - 2(1 + \alpha P)\bigr).$$
Because the positive factor $\alpha^2 (-\ln P_{\mathrm{FA}}) f(P) / (1 + \alpha P)^4 > 0$ cancels
when solving $f''(P) = 0$, the inflection threshold is
$$P_* = -\frac{\ln P_{\mathrm{FA}}}{2\alpha} - \frac{1}{\alpha},$$
with $\alpha$ rather than $\alpha^3$ in the denominator of the first term. When $\alpha = 1$ (as in
the numerical case study of Figure 2 on line 404), $\alpha^3 = \alpha = 1$ so the two expressions
coincide (`Papers.arxiv_2308_14336.paperInflectionThreshold_eq_inflectionThreshold_of_eq_one`). For
$\alpha \ne 1$, however, the displayed expression $-\frac{\ln P_{\mathrm{FA}}}{2\alpha^3} -
\frac{1}{\alpha}$ does not coincide with the sign change of $f''(P)$.

#### Compiling Witness and Amended Theorems (`Papers.arxiv_2308_14336.OptimalWaveform`)

- **Witness**:
  `Papers.arxiv_2308_14336.erratum1_not_concave_above_paperInflectionThreshold` proves that for
  $\alpha = 2 > 0$ and $P_{\mathrm{FA}} = e^{-8} \in (0, 1)$, the displayed threshold in Eq. (29) is
  `paperInflectionThreshold (Real.exp (-8)) 2 = 0`, whereas the true inflection threshold is
  `inflectionThreshold (Real.exp (-8)) 2 = 3 / 2`. At $P = 1 > 0$, $f''(1) > 0$, $f$ is strictly
  convex on $[0, 3/2]$, and `¬ ConcaveOn ℝ (Set.Ioi (paperInflectionThreshold (Real.exp (-8)) 2)) (maxDetectionCurve (Real.exp (-8)) 2)`.
- **Amended Theorems**:
  `Papers.arxiv_2308_14336.maxDetectionCurveDeriv2_pos_iff`,
  `Papers.arxiv_2308_14336.maxDetectionCurveDeriv2_neg_iff`,
  `Papers.arxiv_2308_14336.maxDetectionCurveDeriv2_eq_zero_iff`,
  `Papers.arxiv_2308_14336.strictConvexOn_maxDetectionCurve_Icc`, and
  `Papers.arxiv_2308_14336.strictConcaveOn_maxDetectionCurve_Ici` establish that $f''(P) > 0$ iff
  $P < -\frac{\ln P_{\mathrm{FA}}}{2\alpha} - \frac{1}{\alpha}$ (strict convexity on $[0, P_*]$) and
  $f''(P) < 0$ iff $P > -\frac{\ln P_{\mathrm{FA}}}{2\alpha} - \frac{1}{\alpha}$ (strict concavity
  on $[\max(0, P_*), \infty)$).

---

### 2. Two-Point Weights and High-Power Branch in the Sensing-Optimal Distributions (Section 3.2, Eqs. (32)–(34), `sync_icassp.tex` lines 341–376)

#### Source Statement (`arXiv:2308.14336v1`, Eqs. (32)–(34), `sync_icassp.tex` lines 341–376)

In the general two-point tangent specialization of Section 2 (Eq. (16), lines 214–220) with contact
points $\xi_1 < \xi_2$, the paper derives the probability weights $p_1 = \frac{\xi_2 - C}{\xi_2 - \xi_1}$
on $\delta(c(\mathbf{X}) - \xi_1)$ and $p_2 = \frac{C - \xi_1}{\xi_2 - \xi_1}$ on
$\delta(c(\mathbf{X}) - \xi_2)$. When specializing to the MIMO radar detection problem in
Section 3.2 with $\xi_1 = 0$, $\xi_2 = P_{\mathrm{t}}$, and power budget $P$:

1. In the $P \le P_{\mathrm{t}}$ branch of Eq. (32) (line 346), Eq. (33) (lines 359–360), and
   Eq. (34) (lines 371–372), the displayed formulas attach
   the weight $\frac{P_{\mathrm{t}} - P}{P_{\mathrm{t}}}$ to the nonzero atom at $P_{\mathrm{t}}$
   (or $P_{\mathrm{t}}\mathbf{u}_{\max}\mathbf{u}_{\max}^{\mathrm{H}}$) and the weight
   $\frac{P}{P_{\mathrm{t}}}$ to the zero atom at $0$ (or $\mathbf{0}$).
2. In the $P \ge P_{\mathrm{t}}$ branch of Eq. (32) (line 347) and Eq. (33) (lines 361–362), the
   displayed formulas write $\delta(\mathrm{Tr}(\mathbf{R}_{\mathbf{X}}) - P_{\mathrm{t}})$ and
   $\mathbf{P}_{P_{\mathrm{t}}}$ (clamped at $P_{\mathrm{t}}$), whereas the multiplicity-$1$
   equation Eq. (34) (line 373) and Figure 2(d) (line 398, $P = 15 > P_{\mathrm{t}}$) place the
   Dirac atom at the full available power $P$.

#### Clarification

1. Placing weight $\frac{P_{\mathrm{t}} - P}{P_{\mathrm{t}}}$ at $P_{\mathrm{t}}$ and weight
   $\frac{P}{P_{\mathrm{t}}}$ at $0$ yields expected transmit power
   $$\frac{P_{\mathrm{t}} - P}{P_{\mathrm{t}}} \cdot P_{\mathrm{t}} + \frac{P}{P_{\mathrm{t}}} \cdot 0 = P_{\mathrm{t}} - P,$$
   which equals the target power $P$ only at the midpoint $P = P_{\mathrm{t}}/2$ and exceeds the
   power constraint $\mathbb{E}\{\mathrm{Tr}(\mathbf{R}_{\mathbf{X}})\} \le P$ whenever
   $P < P_{\mathrm{t}}/2$. As plotted in Figures 2(b) and 2(c) (`prho_snr_1.eps` and
   `prho_snr_7.eps`), the intended weights from Section 2 (Eq. (16), lines 214–220) with $\xi_1 = 0$
   and $\xi_2 = P_{\mathrm{t}}$ are $p_1 = \frac{P_{\mathrm{t}} - P}{P_{\mathrm{t}}}$ on the zero
   atom $\delta(\mathrm{Tr}(\mathbf{R}_{\mathbf{X}}))$ and $p_2 = \frac{P}{P_{\mathrm{t}}}$ on the
   nonzero atom $\delta(\mathrm{Tr}(\mathbf{R}_{\mathbf{X}}) - P_{\mathrm{t}})$.
2. Because $\widetilde{\mathcal{G}} = \{0\} \cup [P_{\mathrm{t}}, \infty)$ (Eq. (30), line 334) and
   $f(P)$ is strictly increasing on $[0, \infty)$, any power budget $P \ge P_{\mathrm{t}}$ belongs
   to $\widetilde{\mathcal{G}}$ (Case 1 of Proposition 1, Eq. (9), line 136), so the sensing-optimal
   power distribution for $P \ge P_{\mathrm{t}}$ is $\delta(\mathrm{Tr}(\mathbf{R}_{\mathbf{X}}) - P)$
   (as in Eq. (34) line 373 and Figure 2(d)), achieving $f(P) > f(P_{\mathrm{t}})$ for $P > P_{\mathrm{t}}$.

#### Compiling Witnesses and Amended Theorems (`Papers.arxiv_2308_14336.OptimalWaveform`, `MimoOptimalDist`, `NumericalCaseStudy`)

- **Witnesses**:
  - `Papers.arxiv_2308_14336.expectedResourceCost_erratum2DisplayedLowPowerSnrDist` and
    `Papers.arxiv_2308_14336.expectedResourceCost_erratum2DisplayedLowPowerSnrDist_eq_iff` prove that
    the displayed low-power distribution has mean power $P_{\mathrm{t}} - P$, which equals $P$ iff
    $P = P_{\mathrm{t}}/2$.
  - On the Figure 2(b) benchmark ($\alpha = 1, P_{\mathrm{FA}} = 10^{-5}, P = 1 < P_{\mathrm{t}}
    \approx 9.4070$),
    `Papers.arxiv_2308_14336.erratum2_not_isSensingCostFeasible_displayedLowPowerSnrDist_power1` and
    `Papers.arxiv_2308_14336.erratum2_not_isSensingOptimalDist_displayedLowPowerSnrDist_power1`
    (together with the $2 \times 2$ MIMO covariance counterpart
    `Papers.arxiv_2308_14336.erratum2_displayedLowPowerCovMixture_trace_gt_budget_power1`) prove that
    the displayed swapped-weight distribution has expected power $P_{\mathrm{t}} - 1 > 8.406 > 1$
    and violates the power budget constraint.
  - On the Figure 2(c) benchmark ($P = 7 < P_{\mathrm{t}}$),
    `Papers.arxiv_2308_14336.erratum2_not_isSensingOptimalDist_displayedLowPowerSnrDist_power7`
    proves that the displayed swapped-weight distribution is budget-feasible (mean
    $P_{\mathrm{t}} - 7 < 7$) but achieves strictly lower expected detection probability than the
    repaired two-point distribution.
  - On the Figure 2(d) benchmark ($P = 15 > P_{\mathrm{t}}$),
    `Papers.arxiv_2308_14336.erratum2_not_isSensingOptimalDist_clampedHighPowerSnrDist_power15`,
    `Papers.arxiv_2308_14336.erratum2_clampedHighPowerCov_detectionProb_lt_power15`, and
    `Papers.arxiv_2308_14336.erratum2_not_isSensingOptimalDist_clampedHighPowerCov_power15` prove that
    clamping the Dirac atom at $P_{\mathrm{t}}$ yields detection probability
    $f(P_{\mathrm{t}}) < f(15)$ and is strictly suboptimal on both `Set.Ici 0` and `psdCovSet 2`.
- **Amended Theorems**:
  `Papers.arxiv_2308_14336.isSensingOptimalDist_optimalPowerDist_of_le`,
  `Papers.arxiv_2308_14336.isSensingOptimalDist_optimalPowerDist_of_ge`,
  `Papers.arxiv_2308_14336.isSensingOptimalDist_generalOptimalCovDist_of_le`,
  `Papers.arxiv_2308_14336.isSensingOptimalDist_generalOptimalCovDist_of_ge`,
  `Papers.arxiv_2308_14336.isSensingOptimalDist_optimalRankOneCovDist_of_le`,
  `Papers.arxiv_2308_14336.isSensingOptimalDist_optimalRankOneCovDist_of_ge`, and
  `Papers.arxiv_2308_14336.isSensingOptimalDist_optimalRankOneWaveformDist` prove global sensing
  optimality of the repaired two-point distribution
  $\frac{P_{\mathrm{t}} - P}{P_{\mathrm{t}}}\delta_0 + \frac{P}{P_{\mathrm{t}}}\delta_{P_{\mathrm{t}}}$
  for $0 \le P \le P_{\mathrm{t}}$ and the full-budget Dirac distribution at $P$ for $P \ge P_{\mathrm{t}}$.

---

### 3. Noise Power $N_0$ in $\mathbb{E}[Z \mid \mathcal{H}_1]$ (Section 3.1, `sync_icassp.tex` line 253)

#### Source Statement (`arXiv:2308.14336v1`, `sync_icassp.tex` lines 252–254)

Under Rayleigh target scattering $A e^{j\theta} \sim \mathcal{CN}(0, \overline{A^2})$ and additive
white complex Gaussian receiver noise $\mathbf{W}_{i,t} \sim \mathcal{CN}(0, N_0)$, the unnumbered
display at lines 252–254 writes:
$$\mathbb{E}[Z \mid \mathcal{H}_1] = \overline{A^2} T^2 \mathrm{Tr}^2(\mathbf{H}_{\mathrm{s}}\mathbf{R}_{\mathbf{X}}\mathbf{H}_{\mathrm{s}}^{\mathrm{H}}) + T \mathrm{Tr}(\mathbf{H}_{\mathrm{s}}\mathbf{R}_{\mathbf{X}}\mathbf{H}_{\mathrm{s}}^{\mathrm{H}}),$$
$$\mathbb{E}[Z \mid \mathcal{H}_0] = T N_0 \mathrm{Tr}(\mathbf{H}_{\mathrm{s}}\mathbf{R}_{\mathbf{X}}\mathbf{H}_{\mathrm{s}}^{\mathrm{H}}).$$

#### Clarification

From the signal model $\mathbf{Y}_{\mathrm{s}} = A e^{j\theta}\mathbf{H}_{\mathrm{s}}\mathbf{X} + \mathbf{W}$
(Eq. (18)) with independent entries $\mathbf{W}_{i,t} \sim \mathcal{CN}(0, N_0)$ and
$A e^{j\theta} \sim \mathcal{CN}(0, \overline{A^2})$, the matched-filter inner product
$\mathrm{Tr}(\mathbf{Y}_{\mathrm{s}}^{\mathrm{H}}\mathbf{H}_{\mathrm{s}}\mathbf{X})$ under
$\mathcal{H}_1$ is proper complex Gaussian with variance equal to the sum of the signal-term
variance $\overline{A^2} T^2 \mathrm{Tr}^2(\mathbf{H}_{\mathrm{s}}\mathbf{R}_{\mathbf{X}}\mathbf{H}_{\mathrm{s}}^{\mathrm{H}})$
and the noise-term variance $\mathbb{E}[Z \mid \mathcal{H}_0] = T N_0 \mathrm{Tr}(\mathbf{H}_{\mathrm{s}}\mathbf{R}_{\mathbf{X}}\mathbf{H}_{\mathrm{s}}^{\mathrm{H}})$:
$$\mathbb{E}[Z \mid \mathcal{H}_1] = \overline{A^2} T^2 \mathrm{Tr}^2(\mathbf{H}_{\mathrm{s}}\mathbf{R}_{\mathbf{X}}\mathbf{H}_{\mathrm{s}}^{\mathrm{H}}) + T N_0 \mathrm{Tr}(\mathbf{H}_{\mathrm{s}}\mathbf{R}_{\mathbf{X}}\mathbf{H}_{\mathrm{s}}^{\mathrm{H}}) = (1 + \rho)\,\mathbb{E}[Z \mid \mathcal{H}_0].$$
Line 253 omits the noise variance factor $N_0$ in the second term; by contrast, lines 265 and 270
include the factor $N_0$ in the denominator of $P_{\mathrm{d}} = \exp(-\lambda / \mathbb{E}[Z \mid \mathcal{H}_1]) = P_{\mathrm{FA}}^{1/(1+\rho)}$.
The two expressions agree when $N_0 = 1$ (as in the Figure 2 normalization), and differ whenever
$N_0 \ne 1$ with $\mathrm{Tr}(\mathbf{H}_{\mathrm{s}}\mathbf{R}_{\mathbf{X}}\mathbf{H}_{\mathrm{s}}^{\mathrm{H}}) > 0$.

#### Compiling Witnesses and Amended Theorems (`Papers.arxiv_2308_14336.MimoDetection`, `NumericalCaseStudy`)

- **Witnesses**:
  - `Papers.arxiv_2308_14336.erratum3_testStatMeanH1_missing_N0` proves for $\mathbf{H}_{\mathrm{s}} = \mathbf{I}_2$,
    $\mathbf{X} = \mathbf{I}_2$, $\overline{A^2} = 1$, $T = 2$, and $N_0 = 2$ that the true Rayleigh
    expectation $\int Z\,\mathrm{d}\mathbb{P}_{\mathcal{H}_1}$ equals `testStatMeanH1 1 2 2 tr`
    and strictly exceeds `paperTestStatMeanH1 1 2 tr`.
  - `Papers.arxiv_2308_14336.erratum3_fig2BenchmarkChannel_missing_N0_at_noise2` proves the same
    strict separation on `fig2BenchmarkChannel` with `rankOneOptWaveform 1 fig2PrincipalEigenvector` at
    $N_0 = 2$ (`6` vs. `4`).
- **Amended Theorems**:
  `Papers.arxiv_2308_14336.integral_cfarTestStatistic_H1`,
  `Papers.arxiv_2308_14336.integral_cfarTestStatistic_H1_gt_paperTestStatMeanH1`,
  `Papers.arxiv_2308_14336.testStatMeanH1_eq_one_add_radarSNR_mul_testStatMeanH0`, and
  `Papers.arxiv_2308_14336.prob_gt_H1_eq_detectionProb_prob_gt_H0` derive the exact conditional
  expectation $\mathbb{E}[Z \mid \mathcal{H}_1]$ with $N_0$ restored and the exact exponential tail
  relation $P_{\mathrm{d}} = P_{\mathrm{FA}}^{1/(1+\rho)}$.

---

### 4. Implicit False-Alarm Threshold $0 < P_{\mathrm{FA}} < e^{-2}$ in Section 3.2 (Eqs. (29)–(34), `sync_icassp.tex` lines 328–379)

#### Source Statement (`arXiv:2308.14336v1`, Eqs. (29)–(34), `sync_icassp.tex` lines 328–379)

Section 3.2 treats the detection curve $f(P) = P_{\mathrm{FA}}^{(1 + \alpha P)^{-1}}$ (Eq. (28)) as
having a positive convex region $[0, P_*]$ followed by a concave region $[P_*, \infty)$ (Eq. (29)),
a unique positive origin-tangent point $P_{\mathrm{t}} > 0$ solving Eq. (31)
($f'(P_{\mathrm{t}})P_{\mathrm{t}} + f(0) = f(P_{\mathrm{t}})$), a split scalarized domain
$\widetilde{\mathcal{G}} = \{0\} \cup [P_{\mathrm{t}}, \infty)$ (Eq. (30)), and two-point
sensing-optimal mixtures for $0 \le P \le P_{\mathrm{t}}$ (Eqs. (32)–(34)).

#### Clarification

From the exact inflection threshold $P_* = -\frac{\ln P_{\mathrm{FA}}}{2\alpha} - \frac{1}{\alpha}
= \frac{-\ln P_{\mathrm{FA}} - 2}{2\alpha}$ (Note 1), positivity $P_* > 0$ holds if and only if
$$0 < P_{\mathrm{FA}} < e^{-2} \approx 0.1353,$$
which holds in standard radar CFAR settings (for example, $P_{\mathrm{FA}} = 10^{-5}$ in Figure 2).
In the complementary high-false-alarm regime $e^{-2} \le P_{\mathrm{FA}} < 1$:

- $P_* \le 0$, so $f(P)$ is strictly concave on the entire nonnegative half-line $[0, \infty)$;
- Eq. (31) has no positive solution $P_{\mathrm{t}} > 0$ (strict concavity gives
  $f(0) < f(P) - P f'(P)$ for every $P > 0$);
- $\widetilde{\mathcal{G}} = [0, \infty)$ rather than $\{0\} \cup [P_{\mathrm{t}}, \infty)$; and
- for every power budget $P \ge 0$, the unique sensing-optimal power distribution is the
  deterministic Dirac atom $\delta_P$ (no two-point power randomization occurs).

#### Formalized Regime Split (`Papers.arxiv_2308_14336.OptimalWaveform`, `MimoOptimalDist`)

- **Two-Point Regime ($0 < P_{\mathrm{FA}} < e^{-2}$)**:
  `Papers.arxiv_2308_14336.inflectionThreshold_pos`,
  `Papers.arxiv_2308_14336.existsUnique_isTangentPoint`,
  `Papers.arxiv_2308_14336.detectionScalarizedDomain_eq`,
  `Papers.arxiv_2308_14336.eq_optimalPowerDist_of_isSensingOptimalDist`,
  `Papers.arxiv_2308_14336.eq_optimalRankOneCovDist_of_isSensingOptimalDist`, and
  `Papers.arxiv_2308_14336.isSensingOptimalDist_optimalRankOneWaveformDist` make the exact
  threshold `pFA < Real.exp (-2)` explicit.
- **Global-Concavity Dirac Regime ($e^{-2} \le P_{\mathrm{FA}} < 1$)**:
  `Papers.arxiv_2308_14336.inflectionThreshold_nonpos_of_exp_neg_two_le`,
  `Papers.arxiv_2308_14336.strictConcaveOn_maxDetectionCurve_Ici_of_exp_neg_two_le`,
  `Papers.arxiv_2308_14336.detectionScalarizedDomain_eq_Ici_of_exp_neg_two_le`,
  `Papers.arxiv_2308_14336.isSensingOptimalDist_dirac_of_exp_neg_two_le`,
  `Papers.arxiv_2308_14336.eq_dirac_of_isSensingOptimalDist_of_exp_neg_two_le`,
  `Papers.arxiv_2308_14336.isSensingOptimalDist_principalEigenspaceDiagDist_of_exp_neg_two_le`,
  `Papers.arxiv_2308_14336.isSensingOptimalDist_dirac_rankOneOptCov_of_exp_neg_two_le`,
  `Papers.arxiv_2308_14336.eq_dirac_rankOneOptCov_of_isSensingOptimalDist_of_exp_neg_two_le`,
  `Papers.arxiv_2308_14336.isSensingOptimalDist_dirac_rankOneOptWaveform_of_exp_neg_two_le`, and
  `Papers.arxiv_2308_14336.map_sampleCovariance_eq_dirac_rankOneOptCov_of_isSensingOptimalDist_of_exp_neg_two_le`
  establish full optimality and uniqueness in the complementary regime.

---

### 5. Lemma 1 Non-Differentiable Kink Clarification and Minor Appendix A Typos (Appendix A, Eqs. (44a)–(44d) and Lemma 1, `sync_icassp.tex` lines 497–521)

#### Source Statement (`arXiv:2308.14336v1`, Appendix A, `sync_icassp.tex` lines 497–521)

For a monotonically decreasing front $\tilde{g}(\xi)$ and supporting tangent parameters
$(\lambda, \mu)$ satisfying Eqs. (44a)–(44d) (lines 499–502), Lemma 1 (lines 506–519) states that
exactly one of the following holds:

1. $\mathcal{S}[\tilde{g}, C] = \{C\}$ and $\tilde{g}(\xi)$ is not differentiable at $\xi = C$;
2. there exists a unique pair $(\lambda, \mu)$ satisfying Eqs. (44a)–(44d).

Line 521 then concludes that in either case the contact set $\mathcal{S}[\tilde{g}, C]$ is unique.

#### Clarification

1. **Non-differentiable kinks with adjacent affine segments ($C \in D$)**: When $C$ lies in the
   domain $D$ at a non-differentiable kink flanked by linear pieces of $-\tilde{g}$, multiple pairs
   $(\lambda, \mu)$ satisfy Eqs. (44a)–(44d) and can produce distinct contact sets rather than all
   yielding $\{C\}$. For the concrete antitone front $g(\xi) = -\min(\xi, 1)$ on $D = [0, 2]$ at
   $C = 1$, the pairs $(\lambda, \mu) = (0, 1)$, $(1, 0)$, and $(1/2, 1/2)$ all satisfy
   `IsTangentSupport g D 1 lam mu` with three distinct contact sets $[0, 1]$, $[1, 2]$, and $\{1\}$.
   What always holds when $(\lambda, \mu)$ is non-unique (under standard closedness, lower
   semicontinuity, boundedness below, straddling $a < C \le b$, and $C \in D \to D \in \mathcal{N}(C)$)
   is that $C \in D$, $g$ is not differentiable at $C$, and there *exists* a supporting line (such
   as the midpoint of any two distinct supporting lines) whose contact set is exactly $\{C\}$.
2. **Proposition 1 Case 3 is unaffected**: In Appendix A (line 483), Proposition 1 invokes Lemma 1
   strictly in Case 3, where $C \notin \widetilde{\mathcal{G}}$ (so $C \notin D$). Whenever
   $C \notin \mathcal{S}[\tilde{g}, C]$ (in particular whenever $C \notin D$), both the supporting
   line $(\lambda, \mu)$ and the contact set $\mathcal{S}[\tilde{g}, C]$ are unconditionally unique,
   and the interior condition $C \in D \to D \in \mathcal{N}(C)$ is vacuous.
3. **Minor typographical slips in lines 502 and 513–515**:
   - Eq. (44d) (line 502) writes $P$ in place of the Section 2 resource budget $C$ (matching
     Eq. (11d) on line 156);
   - line 513 writes $\mu = \tilde{g}'(C)$ and $\tilde{g}(C) = \tilde{g}'(C) C + \lambda$ with a
     sign slip relative to $-\tilde{g}(\xi) \le \lambda + \mu \xi$ in Eq. (44b) (differentiating
     $-\tilde{g}(\xi) - (\lambda + \mu \xi) \le 0$ at $C$ gives $\mu = -\tilde{g}'(C)$ and
     $\lambda = -\tilde{g}(C) + \tilde{g}'(C) C$);
   - line 515 omits the leading minus sign in the second equation, writing
     $-\tilde{g}(\xi_1) = \lambda + \mu \xi_1, \; \tilde{g}(\xi_2) = \lambda + \mu \xi_2$ instead
     of $-\tilde{g}(\xi_2) = \lambda + \mu \xi_2$.

#### Compiling Witness and Amended Theorems (`Papers.arxiv_2308_14336.SupportingTangents`)

- **Witness**:
  `Papers.arxiv_2308_14336.antitone_kink_nonunique_tangentContactSet` certifies the $g(\xi) =
  -\min(\xi, 1)$ kink on $[0, 2]$ at $C = 1$ with supporting pairs $(0, 1)$, $(1, 0)$, and
  $(1/2, 1/2)$ achieving contact sets $[0, 1]$, $[1, 2]$, and $\{1\}$.
- **Amended Theorems**:
  `Papers.arxiv_2308_14336.lemma_uniqueness2_isSupportingLine` and
  `Papers.arxiv_2308_14336.lemma_uniqueness2_dichotomy` prove the exact `Xor` dichotomy with
  existential `{C}`-contact in Case 1; `Papers.arxiv_2308_14336.unique_supportingLine_of_not_mem`
  proves unconditional uniqueness of $(\lambda, \mu)$ and $\mathcal{S}[g, C]$ whenever
  $C \notin \mathcal{S}[g, C]$ (covering Proposition 1 Case 3);
  `Papers.arxiv_2308_14336.unique_supportingLine_of_hasDerivAt` and
  `Papers.arxiv_2308_14336.unique_line_of_two_mem_tangentContactSet` verify the corrected signs in
  lines 513–515.

## Source & Attribution

- **Title**: Generalized Deterministic-Random Tradeoff in Integrated Sensing and Communications: The Sensing-Optimal Operating Point
- **Authors**: Yifeng Xiong, Fan Liu, and Marco Lops
- **Copyright**: Copyright © 2023 Yifeng Xiong, Fan Liu, and Marco Lops (retained under the Creative Commons Attribution 4.0 International license)
- **Source**: https://arxiv.org/abs/2308.14336 (formalized version: `arXiv:2308.14336v1`, submitted 2023-08-28)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, https://creativecommons.org/licenses/by/4.0/, full legal code at https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Pursuant to Section 5 of the Creative Commons Attribution 4.0 International Public License (https://creativecommons.org/licenses/by/4.0/legalcode), the original work is provided "as-is" and "as-available" without representations or warranties of any kind.
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2308_14336/` and `Papers/arxiv-2308.14336/*.lean`, together with this `README.md`, are an AI-generated formalization adapted and translated from the source preprint `arXiv:2308.14336v1`. Mathematical definitions, optimization formulations, propositions, lemmas, and numerical analyses have been expressed and verified in Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all mathematical definitions, optimization problems, propositions, lemmas,
remarks, analytical derivations, and the Figure 2 numerical case study in Sections 1, 2, 3, and
Appendix A of `arXiv:2308.14336v1` (`sync_icassp.tex`). All theorems are proved under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`). Section 3 displayed-equation typographical
discrepancies, the implicit Section 3.2 false-alarm threshold $0 < P_{\mathrm{FA}} < e^{-2}$, and
the Appendix A Lemma 1 kink clarification are documented with compiling Lean 4 witnesses and amended
theorems in `## Formalization Notes`.

## Section-to-Module Mapping

| Source Section (`sync_icassp.tex`, `arXiv:2308.14336v1`) | Lean Module | Key Declarations (`namespace Papers.arxiv_2308_14336`) |
|:--- |:--- |:--- |
| Section 1, Section 2 & KKT Duality (Appendix A): Generic ISAC tradeoff Eq. (1), Markov-kernel distortion reduction, canonical `Matrix.sampleCovariance` Jensen DRT, deterministic vs. `Multiobjective.IsEfficient` equivalence (Eqs. (3)–(6)), Figure 1 convex-hull achievable region, $\widetilde{\mathcal{G}}$ (Eq. (13)), $\tilde{g}$ (Eq. (12)), Eq. (41), and KKT sufficiency (Eqs. (36a)–(40); lines 52–118, 160–174, 416–474) | `Papers.arxiv_2308_14336.GeneralTradeoff` | `expectedSensingMetric`, `expectedResourceCost`, `IsISACFeasible`, `IsSensingCostFeasible`, `IsSensingOptimalDist`, `conditionalSensingMetric`, `expectedDistortion_eq_expectedSensingMetric`, `expectedDistortion_le_iff_expectedSensingMetric_le`, `meanSampleCovariance`, `convex_metric_jensen_drt_measure`, `exists_waveform_sampleCovariance_eq_of_posSemidef`, `IsDetSensingOpt`, `isEfficient_iff_isDetSensingOpt_and_minCost`, `expectedCostMetric_mem_closure_convexHull`, `exists_finiteMixture_realizing_convexHull`, `scalarizedObj`, `IsScalarizedOpt`, `optSliceSet`, `scalarizedDomain`, `paretoFrontFn`, `isEfficient_of_isScalarizedOpt_pos`, `antitoneOn_paretoFrontFn`, `paretoFrontFn_eq_sInf_le`, `KKTConditions`, `isSensingOptimalDist_of_kkt` |
| Section 2 & Appendix A: Supporting tangent lines (Eqs. (11a)–(11d), (44a)–(44d)), contact set $\mathcal{S}[g, C]$, existence from antitonicity, and Lemma 1 exact `Xor` dichotomy & kink witness (Note 5; lines 150–158, 497–521) | `Papers.arxiv_2308_14336.SupportingTangents` | `tangentContactSet`, `IsSupportingLine`, `IsTangentSupport`, `unique_supportingLine_of_two_contacts`, `unique_supportingLine_of_not_mem`, `unique_supportingLine_of_hasDerivAt`, `exists_isSupportingLine_of_antitone`, `exists_isTangentSupport_of_antitone`, `lemma_uniqueness2_isSupportingLine`, `lemma_uniqueness2_dichotomy`, `antitone_kink_nonunique_tangentContactSet` |
| Section 2 & Appendix A: Conditional input kernel disintegration (Eqs. (7)–(8)), Proposition 1 (Eqs. (9)–(13)) sufficiency and converse, certificate-free compact + Slater existence/disintegration, and two-point tangent specialization (Eq. (16); lines 119–183, 213–220, 415–536) | `Papers.arxiv_2308_14336.SensingOptimalDist` | `condInputKernel`, `condInputKernel_comp_map`, `ae_condInputKernel_mem_optSliceSet`, `measurable_paretoFrontFn_of_isCompact`, `ae_mem_optSliceSet_bind_of_ae`, `isSensingOptimalDist_of_mem_scalarizedDomain`, `isSensingOptimalDist_of_ge_max_scalarizedDomain`, `isSensingOptimalDist_of_tangent_support`, `ae_mem_tangentContactSet_of_isSensingOptimalDist`, `twoPointWeight₁`, `twoPointWeight₂`, `unique_two_point_prob_weights`, `twoPointMixtureMeasure`, `isSensingOptimalDist_twoPoint_mixture`, `exists_isGreatest_scalarizedDomain_of_isCompact`, `exists_dual_line_and_isSensingOptimalDist_of_isCompact`, `proposition_1_of_isCompact`, `proposition_1_disintegration_of_isCompact` |
| Section 1 & Section 2: Channel-state mutual information, chain-rule decomposition (Eq. (14), lines 185–191), `ℝ≥0∞` rate functionals $R_{\mathrm{SC}}, R_{\mathrm{ISAC}}, R_{\max}$ (Eqs. (1), (15a)–(15b)), strict DRT rate loss, and complete `sensingOptimalRate` (`sSup`) characterizations across Cases 1–3 (Eqs. (16)–(17); lines 55–63, 184–229) | `Papers.arxiv_2308_14336.CommunicationRate` | `condStateMutualInfo`, `condStateCostMutualInfo`, `condStateSliceMutualInfo`, `condStateMutualInfo_eq_cost_add_lintegral_cond`, `commRateFunctional`, `isacAchievableRate`, `sensingOptimalRate`, `unconstrainedRate`, `isISACFeasible_of_isSensingOptimalDist`, `sensingOptimalRate_le_isacAchievableRate`, `isacAchievableRate_le_unconstrainedRate`, `sensingOptimalRate_le_unconstrainedRate`, `sensingOptimalRate_lt_of_exists_feasible_gt`, `sensingOptimalRate_toReal_lt_of_exists_feasible_gt`, `sensingOptimalRate_eq_sSup_slice_of_mem_scalarizedDomain`, `sensingOptimalRate_eq_sSup_slice_of_contact_singleton`, `sensingOptimalRate_eq_sSup_slice_of_ge_max`, `sensingOptimalRate_eq_sSup_slice_of_isCompact_of_ge_max`, `sensingOptimalRate_eq_sSup_twoPoint_kernel`, `sensingOptimalRate_eq_sSup_twoPoint_kernel_of_isCompact`, `exists_strict_drt_rate_loss_witness` |
| Section 3.1 & Section 3.2 (first half): Colocated MIMO radar signal model (Eq. (18)), complex Gaussian noise, uniform-phase LRT (`Real.besselI 0`), CFAR detector Eq. (19), Rayleigh exponential laws, $\mathbb{E}[Z \mid \mathcal{H}_{0,1}]$, SNR $\rho$, $P_{\mathrm{FA}}$, $P_{\mathrm{d}} = P_{\mathrm{FA}}^{1/(1+\rho)}$, Note 3, and fixed-power covariance maximization using `Matrix.IsHermitian.maxEigenvalue` (Eqs. (21)–(25), lines 230–303) | `Papers.arxiv_2308_14336.MimoDetection` | `mimoRadarReceivedSignal`, `cfarTestStatistic`, `cfarDetectorDecision`, `whiteNoiseVecCov`, `hasLaw_mimoRadarReceivedSignal_cond`, `besselI_zero_left_eq_integral_exp_mul_cos`, `strictMonoOn_besselI_zero`, `likelihoodRatioIntegrand`, `integral_uniformMeasure_complexGaussianPDFReal_ratio`, `cfarDetectorDecision_iff_marginalLikelihoodRatio_ge`, `mul_trace_channel_sampleCovariance_re`, `testStatMeanH0`, `testStatMeanH1`, `paperTestStatMeanH1`, `radarSNR`, `falseAlarmProb`, `detectionProbFromThreshold`, `detectionProb`, `hasLaw_cfarTestStatistic_H0`, `hasLaw_cfarTestStatistic_H1`, `integral_cfarTestStatistic_H1`, `prob_gt_H1_eq_detectionProb_prob_gt_H0`, `erratum3_testStatMeanH1_missing_N0`, `fixedPowerCovSet`, `maximizes_detectionProb_iff_maximizes_channelTrace`, `trace_mul_re_le_maxEigenvalue_mul_trace`, `trace_mul_re_eq_maxEigenvalue_mul_trace_iff`, `eigenspaceCov`, `maximizes_detectionProb_eigenspaceCov`, `rankOneOptCov`, `eq_rankOneOptCov_of_unique_maxEigenvalue`, `principalEigenspaceDiagDist`, `ae_mem_optSliceSet_principalEigenspaceDiagDist` |
| Section 3.2 (1D curve & power optimization): Maximum-eigenvalue detection curve $f(P)$ (Eq. (28)), inflection threshold $P_*$ and Note 1 (Eq. (29), line 330), tangent point Eq. (31) (line 338), scalarized domain $\widetilde{\mathcal{G}} = \{0\} \cup [P_{\mathrm{t}}, \infty)$ (Eq. (30), line 334), optimal 1D power distribution & uniqueness on `Set.Ici 0` (Eq. (32), Note 2), and global-concavity regime $e^{-2} \le P_{\mathrm{FA}} < 1$ (Note 4; lines 304–380) | `Papers.arxiv_2308_14336.OptimalWaveform` | `maxChannelGain`, `maxDetectionCurve`, `strictMonoOn_maxDetectionCurve`, `detectionProb_le_maxDetectionCurve`, `exists_cov_detectionProb_eq_maxDetectionCurve`, `maxDetectionCurveDeriv`, `maxDetectionCurveDeriv2`, `inflectionThreshold`, `paperInflectionThreshold`, `strictConvexOn_maxDetectionCurve_Icc`, `strictConcaveOn_maxDetectionCurve_Ici`, `erratum1_not_concave_above_paperInflectionThreshold`, `IsTangentPoint`, `tangentResidual`, `existsUnique_isTangentPoint`, `tangentEnvelopeLine`, `maxDetectionCurve_le_tangentEnvelopeLine`, `maxDetectionCurve_eq_tangentEnvelopeLine_iff`, `detectionScalarizedDomain`, `detectionScalarizedDomain_eq`, `detectionTangentContactSet_eq_pair`, `optimalPowerDist`, `isSensingOptimalDist_optimalPowerDist_of_le`, `isSensingOptimalDist_optimalPowerDist_of_ge`, `eq_optimalPowerDist_of_isSensingOptimalDist`, `strictConcaveOn_maxDetectionCurve_Ici_of_exp_neg_two_le`, `isSensingOptimalDist_dirac_of_exp_neg_two_le`, `eq_dirac_of_isSensingOptimalDist_of_exp_neg_two_le` |
| Section 3.2 (Covariance & Waveform optimality): Unclamped PSD covariance optimization on `psdCovSet`, general-multiplicity Eq. (33), multiplicity-1 Eq. (34), Remark 2 support shrinkage & uniqueness, global-concavity Dirac optimality (Note 4), and waveform Problem (20) on `Matrix (Fin M) (Fin T) ℂ` via `Matrix.sampleCovariance` (lines 276–278, 341–379) | `Papers.arxiv_2308_14336.MimoOptimalDist` | `psdCovSet`, `covPowerResource`, `covSensingCost`, `neg_covSensingCost_le_maxDetectionCurve`, `generalOptimalCovDist`, `isSensingOptimalDist_generalOptimalCovDist_of_le`, `isSensingOptimalDist_generalOptimalCovDist_of_ge`, `ae_eigenspace_of_isSensingOptimalDist_cov`, `optimalRankOneCovDist`, `isSensingOptimalDist_optimalRankOneCovDist_of_le`, `isSensingOptimalDist_optimalRankOneCovDist_of_ge`, `eq_optimalRankOneCovDist_of_isSensingOptimalDist`, `waveformDetectionCost`, `waveformPowerCost`, `rankOneOptWaveform`, `optimalRankOneWaveformDist`, `isSensingOptimalDist_optimalRankOneWaveformDist`, `isSensingOptimalDist_map_sampleCovariance_of_waveform`, `exists_waveform_sampleCovariance_eq_eigenspaceCov` |
| Section 3.2 Numerical Results & Figure 2: Concrete $2 \times 2$ MIMO radar witness with $\alpha = 1$ and $P_{\mathrm{FA}} = 10^{-5}$, rigorous enclosure $P_{\mathrm{t}} \in (9.406, 9.408)$ ($P_{\mathrm{t}} \approx 9.4070$), multi-level optimality at $P \in \{1, 7, 15\}$, and Note 2 & Note 3 witnesses (lines 381–409) | `Papers.arxiv_2308_14336.NumericalCaseStudy` | `fig2BenchmarkChannel`, `fig2PrincipalEigenvector`, `fig2BenchmarkChannel_maxEigenvalue`, `fig2BenchmarkChannel_maxChannelGain`, `fig2BenchmarkChannel_unique_maxEigenvalue`, `fig2FalseAlarmProb`, `fig2DetectionCurve`, `fig2InflectionPoint`, `fig2InflectionPoint_bounds`, `exists_fig2TangentPoint_mem_Ioo`, `existsUnique_fig2TangentPoint_pos`, `fig2TangentPoint_mem_Ioo_of_isTangentPoint`, `fig2OptimalSnrDist`, `fig2_power1_weight1_bounds`, `fig2_power7_weight1_bounds`, `fig2_power1_optimal`, `fig2_power7_optimal`, `fig2_power15_optimal`, `erratum2DisplayedLowPowerSnrDist`, `erratum2_not_isSensingCostFeasible_displayedLowPowerSnrDist_power1`, `erratum2_not_isSensingOptimalDist_displayedLowPowerSnrDist_power7`, `erratum2_not_isSensingOptimalDist_clampedHighPowerSnrDist_power15`, `erratum2_not_isSensingOptimalDist_clampedHighPowerCov_power15`, `erratum3_fig2BenchmarkChannel_missing_N0_at_noise2` |
