# Formalization of arXiv:2301.06726

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical definitions, theorems, derivations, and
numerical verification foundations in:

> Kotaro Sakuraba, Wataru Kurebayashi, Masato Hisakado, and Shintaro Mori,
> *Self-exciting negative binomial distribution process and critical properties of intensity distribution*,
> `arXiv:2301.06726` (`arXiv:2301.06726v2`, `20230501.v2.2.tex`, May 2023).

## Source & Attribution

- **Title**: Self-exciting negative binomial distribution process and critical properties of intensity distribution
- **Authors**: Kotaro Sakuraba, Wataru Kurebayashi, Masato Hisakado, Shintaro Mori
- **Copyright**: Copyright © 2023 the authors (Kotaro Sakuraba, Wataru Kurebayashi, Masato Hisakado, Shintaro Mori), retained under the source license.
- **Source**: [https://arxiv.org/abs/2301.06726](https://arxiv.org/abs/2301.06726) (`arXiv:2301.06726`, compiled TeX source `20230501.v2.2.tex`, May 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (full legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source paper is provided without warranties, as set forth in Section 5 of CC BY 4.0 ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2301_06726/`, `Papers/arxiv-2301.06726/*.lean`, and `Papers/arxiv-2301.06726/README.md`) is an AI-generated adapted work translating the definitions, theorems, and proofs of the preprint into Lean 4, with four local source-to-formalization notes documented below under `## Formalization Notes`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Coverage

All declarations reside in namespace `Papers.arxiv_2301_06726.HawkesNBD`:

- **Section 2 (Model)**: Discrete-time SE-NBD stochastic difference equation (`dtExcessComponent`,
  `dtIntensity`), canonical Ionescu–Tulcea process (`dtSeNbdMeasure`), conditional expectation
  recurrence and subcritical/critical-or-supercritical phase transition at branching ratio $n = 1$,
  multi-term Pólya urn double-scaling convergence (`betaBinomialMeasure` → `negativeBinomialMeasure`)
  and Pearson intra-class correlation, $\omega \to 0^+$ Poisson limit, continuous-time multi-exponential
  kernel (`contMemoryKernel`) and discrete-to-continuous normalization limit
  (`tendsto_discreteExpKernel_zero_div_dt`, `tendsto_discreteExpKernel_div_dt`), NBD Lévy noise
  compound Poisson representation (`nbdMarkPMF`, `nbdArrivalRate`), and infinitesimal transition
  rates.
- **Section 3 (Master equation, Laplace PDE, and critical exponents)**:
  - Trajectory and Volterra SDE representation (`markedExcessPath`, `markedIntensityPath`),
    infinitesimal generator (`hawkesGenerator`), state-space master operator (`hawkesMasterOp`),
    `C¹` regularity and positivity of `densityLaplace`, and integration-by-parts duality with the
    $K$-dimensional Laplace master PDE (`multiLaplace`, `densityLaplace_steadyState_pde`).
  - Exact `K = 1` Laplace ODE solution (`singleExpExactLaplace`), non-vacuous $K$-dimensional and
    $K = 2$ steady-state Laplace PDE witnesses (`kDimLaplacePDE_exact_witness`,
    `lagrangeCharpit_steadyState_exact_witness`), second-order Gamma approximation
    (`singleExpGammaLaplace`, `gammaPDFReal`), power-law exponent `singleExpExcessExponent`, cutoff
    scale `singleExpCutoffScale`, and $\omega \to 0^+$, $\omega \to \infty$, $n \to 1^-$ limits.
  - `K = 2` (`doubleExpMatrixH`) and general finite-$K$ (`expKernelMatrixH`) Lagrange–Charpit
    systems, symmetrization and positive-(semi)definiteness (`expKernelSymS`), subcritical
    diagonalization and boundary normalization, critical transcritical normal form (`alpha = ∑ n_k τ_k`),
    explicit quantitative Taylor remainder bounds (`abs_critical_transcritical_remainder_le`,
    `abs_critical_transcritical_remainder_K_le`) and renormalized $\varepsilon \to 0^+$ CGF limits
    justifying the small-$s$ logarithmic Laplace asymptotics (`tendsto_criticalLogQ_div_log`,
    `tendsto_criticalLogQ_K_div_log`), and Carr–Chmaj / Ikehara–Delange Tauberian bridges to the
    steady-state intensity PDF scaling $\lambda^{-1 + 2\nu_0\alpha/(\omega+1)}$.
  - Continuous exponential superpositions (`contSuperpositionKernel`) via Tonelli/Fubini and the
    inverse-gamma power-law memory kernel (`powerLawMemoryKernel`, $\alpha(\gamma) = 1/(\gamma - 1)$
    for $\gamma > 1$, with sharpness failure for $\gamma \le 1$).
- **Section 4 (Numerical verification & time-rescaling)**:
  - Cumulative time-rescaling compensator (`markedCompensator`) and exact inter-jump root equation
    (`hawkesInterarrivalTarget`, `hawkesInterarrivalStep`).
  - Formalization of Algorithm 1 (`algJumpTime`, `algCountingMeasure`) on the canonical product
    probability measure `hawkesSamplingMeasure ω`, proving almost-sure strict monotonicity and
    non-explosion across all branching regimes via the Strong Law of Large Numbers and Chernoff
    bounds, exact identification with `invRescaleTime`, and the Brown–Barbieri–Ventura–Kass–Frank
    time-rescaling theorem (`isPoissonRandomMeasure_timeRescaled_hawkesSamplingMeasure`,
    `isStochasticIntensity_and_timeRescaled_fixedMarks`).
  - Section 4.d `K = 100`, $\gamma = 11$ midpoint inverse-gamma quantile grid (`invGammaQuantileGrid`),
    midpoint-quantile quadrature convergence (`tendsto_expKernelAlpha_invGammaQuantileGrid`,
    `tendsto_contMemoryKernel_invGammaQuantileGrid`, `section4d_invGamma11_quadrature_witness`),
    and exact rational + decimal verification of all 36 power-law exponents in the captions of
    Figures 2–5 (the paper's Julia 1.7.3 runtime/hardware logs are empirical execution metadata).
- **Appendices A & B**:
  - Method of characteristics for the Ornstein–Uhlenbeck characteristic function PDE Eq. (A.1),
    Lagrange–Charpit invariant ratios, constancy of the first integrals `charInvariantU` and
    `charInvariantV`, explicit (`charGeneralSolution_pde`) and implicit `f(u, v) = 0`
    (`lagrangeCharpit_implicit_charFunPDE`, `ouCharFun_implicit_charFunPDE_witness`) general
    solutions, and verification on the canonical Gaussian transition law `ouTransitionMeasure`.
  - Exact first and second moments $\mathrm{E}[m] = \omega / \ln(\omega + 1)$ and
    $\mathrm{E}[m^2] = \omega(\omega + 1)/\ln(\omega + 1)$ of `nbdMarkPMF ω`, Kanazawa–Sornette
    unit-mean normalization correspondence, compiling counterexamples to the Appendix B `-1 - a` sign
    discrepancy, and the repaired steady-state Gamma density (see `## Formalization Notes` below).

## Formalization Notes

All downstream results in `20230501.v2.2.tex` (`arXiv:2301.06726v2`) are formalized in full; four
local discrepancies in the compiled TeX source are refuted in literal form and proved in sharp
repaired form under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Operator ordering in Eq. (14) (`laplace:master`, `20230501.v2.2.tex`, line 490) and Section 3.A (line 504)**:
   - *Literal TeX statement*: Line 490 prints $(\nu_0 - \sum_{k=1}^K \partial_{s_k})(\mathrm{e}^{-\boldsymbol{h}\cdot\boldsymbol{s}} - 1)\tilde{P}_t(\boldsymbol{s})$ (repeated for $K = 1$ at line 504, which also prints $\lambda_0$ for $\nu_0$ and $nk$ for $nm$, matching $h_1 = n_1 m / \tau_1$ at line 474).
   - *Mathematical analysis*: Taking the $K$-dimensional Laplace transform of Eq. (11) (`master`, lines 470–473) sends $(\nu_0 + \sum_k z_k) P_t(\boldsymbol{z})$ to $(\nu_0 - \sum_{k=1}^K \partial_{s_k})\tilde{P}_t(\boldsymbol{s})$ and shifts $P_t(\boldsymbol{z} - \boldsymbol{h})$ by $\mathrm{e}^{-\boldsymbol{h}\cdot\boldsymbol{s}}$, producing the commuted operator order $(\mathrm{e}^{-\boldsymbol{h}\cdot\boldsymbol{s}} - 1)(\nu_0 - \sum_{k=1}^K \partial_{s_k})\tilde{P}_t(\boldsymbol{s})$ (matching Eqs. (17)–(19), lines 526–528). Applying $(\nu_0 - \sum_k \partial_{s_k})$ to the product adds $+\frac{\sum_{k=1}^K n_k / \tau_k}{(\omega + 1)\exp(\sum_{k=1}^K (n_k / \tau_k)s_k) - \omega}\tilde{P}_t(\boldsymbol{s}) > 0$ (and evaluates to $+(\sum_k n_k/\tau_k)\tilde{P}_t(0) > 0$ at $\boldsymbol{s} = 0$, violating probability conservation).
   - *Formal disproofs & repairs*: `Papers.arxiv_2301_06726.HawkesNBD.hawkesLaplaceMasterLiteral_eq`, `Papers.arxiv_2301_06726.HawkesNBD.laplaceMaster_literal_operator_order_counterexample`, and `Papers.arxiv_2301_06726.HawkesNBD.singleExp_laplaceMaster_operator_order_counterexample` prove the discrepancy; `Papers.arxiv_2301_06726.HawkesNBD.integral_exp_neg_dotProduct_hawkesMasterOp`, `Papers.arxiv_2301_06726.HawkesNBD.densityLaplace_steadyState_pde`, `Papers.arxiv_2301_06726.HawkesNBD.singleExp_laplaceMaster_iff`, and `Papers.arxiv_2301_06726.HawkesNBD.singleExp_steadyState_laplace_of_generator` formalize the commuted form.

2. **Eigenvalue ordering in Section 3.B.a (`20230501.v2.2.tex`, line 564)**:
   - *Literal TeX statement*: Line 564 denotes the eigenvalues $\beta_1, \beta_2$ of $\boldsymbol{H} = \begin{pmatrix} (1 - n_1)/\tau_1 & -n_2/\tau_2 \\ -n_1/\tau_1 & (1 - n_2)/\tau_2 \end{pmatrix}$ as $\beta_1 \ge \beta_2$.
   - *Mathematical analysis*: Under standing assumptions $\tau_1, \tau_2 > 0$ and $n_1, n_2 > 0$, the characteristic discriminant is strictly positive, so $\beta_1 < \beta_2$, consistent with lines 568 and 635 ($\beta_1 = 0 < \beta_2 = (n_1\tau_1 + n_2\tau_2)/(\tau_1\tau_2)$ at criticality $n_1 + n_2 = 1$) and lines 616--619 ($\beta_2 / \beta_1 > 1$).
   - *Formal disproof & repairs*: `Papers.arxiv_2301_06726.HawkesNBD.doubleExp_eigenvalue_ordering_counterexample` disproves $\beta_2 \le \beta_1$ generally and on the Section 4.b parameters; `Papers.arxiv_2301_06726.HawkesNBD.doubleExpEigSmall_le_doubleExpEigLarge`, `Papers.arxiv_2301_06726.HawkesNBD.doubleExpEigSmall_lt_doubleExpEigLarge`, and `Papers.arxiv_2301_06726.HawkesNBD.doubleExpEigMat_inv_mul_doubleExpMatrixH_mul_doubleExpEigMat` use the consistent ordering $\beta_1 \le \beta_2$ ($\beta_1 < \beta_2$).

3. **Initial step in Algorithm 1, Step 3 (`20230501.v2.2.tex`, line 800)**:
   - *Literal TeX statement*: Step 2 draws $\Lambda' \sim \mathrm{Ex}(1)$ and Step 3 sets $t_1 \leftarrow \Lambda' / \nu_0$.
   - *Mathematical analysis*: For $0 \le s < t_1$, $\hat{\lambda}(s) = \nu_0$, so by Eq. (7) (`eq:intensity`, line 425) the jump arrival rate is $\hat{\nu}(s) = \frac{\ln(\omega + 1)}{\omega}\nu_0$. Consistent with Eq. (30) (`eq:solve`, lines 785–786) at $\hat{z}_k(0) = 0$, solving $\int_0^{t_1} \hat{\nu}(s)\,ds = \Lambda'$ yields $t_1 = \frac{\omega \Lambda'}{\nu_0 \ln(\omega + 1)}$, whereas literal $t_1 = \Lambda' / \nu_0$ gives rescaled first waiting time $\frac{\ln(\omega + 1)}{\omega}\Lambda' < \Lambda'$ with mean $\ln(\omega + 1)/\omega < 1$.
   - *Formal disproof & repairs*: `Papers.arxiv_2301_06726.HawkesNBD.algorithm1_step3_literal_counterexample` proves the pathwise and distributional discrepancy; `Papers.arxiv_2301_06726.HawkesNBD.algJumpTime_zero`, `Papers.arxiv_2301_06726.HawkesNBD.algJumpTime_zero_eq_div_nbdArrivalRate`, `Papers.arxiv_2301_06726.HawkesNBD.integral_markedArrivalRatePath_algJumpTime_zero`, `Papers.arxiv_2301_06726.HawkesNBD.map_rescaledInterarrival_hawkesSamplingMeasure`, and `Papers.arxiv_2301_06726.HawkesNBD.isPoissonRandomMeasure_timeRescaled_hawkesSamplingMeasure` implement the exact step.

4. **Sign discrepancy in Appendix B (`20230501.v2.2.tex`, lines 1067 and 1077)**:
   - *Literal TeX statement*: Appendix B prints $P_{SS}(\nu) \propto \nu^{-1 - a}$ with $a = \frac{2\tau\nu_0}{\mathrm{E}[m^2]/\mathrm{E}[m]} = \frac{2\tau\nu_0}{\omega + 1}$.
   - *Mathematical analysis*: Under $\nu_0, \tau, \omega > 0$, we have $a > 0$, so $-1 - a < -1$ and $\nu \mapsto c\,\nu^{-1 - a}\mathrm{e}^{-r\nu}$ ($c \ne 0$) is non-integrable near $\nu = 0$ on $(0, \infty)$ (unlike Section 3.A Eq. (16) (`power-law_exponent:1`, line 508) and Section 4.a (line 827), which give $\lambda^{-1 + a}\mathrm{e}^{-r\lambda}$). The moment ratio $\mathrm{E}[m^2]/\mathrm{E}[m] = \omega + 1$ in lines 1072–1077 is exact.
   - *Formal disproofs & repair*: `Papers.arxiv_2301_06726.HawkesNBD.not_integrableOn_appendixB_literal_density` and `Papers.arxiv_2301_06726.HawkesNBD.appendixB_fig2h_counterexample` prove non-integrability of the literal $-1 - a$ form; `Papers.arxiv_2301_06726.HawkesNBD.appendixB_repaired_steadyState_density` proves integrability, unit normalization, power-law exponent $-1 + a$, and Laplace-transform agreement for `gammaPDFReal a r`.

5. **Minor typographical slips in `20230501.v2.2.tex`**:
   - Line 443 (Eq. (8), `SDE2`) omits the differential `d` on the left-hand side (`\hat{z}_k(t)` for `d\hat{z}_k(t)`); formalized via the exact integral solution and jump-drift generator in `TrajectorySDE.lean` and `MasterEquation.lean`.
   - Line 908 (Figure 3 caption) prints `n=0.0` where the text at line 879 specifies `(n_1, n_2) = (0.5, 0.4)` (`n = 0.9`), and line 952 (Figure 4 caption) prints `"double exponential case K=3"` for the triple exponential case `K = 3`; both are verified with their intended parameter grids in `fig3_doubleExp_caption_exponents` and `fig4_tripleExp_caption_exponents`.

## Module Structure

| Paper section / component | Lean module |
| :--- | :--- |
| Beta–Binomial correlation & double-scaling limits (reusable probability infrastructure) | [`PaperLib/Probability/Distributions/BetaBinomialLimit.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Distributions/BetaBinomialLimit.lean) |
| Positive orthant & cone homogeneity (reusable functional-equation infrastructure) | [`PaperLib/Analysis/FunctionalEquation/ConeHom.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/FunctionalEquation/ConeHom.lean) |
| Bandlimited Laplace kernel & Tauberian bridges (reusable analysis infrastructure) | [`PaperLib/Analysis/LaplaceTransform/WienerIkehara/Kernel.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/LaplaceTransform/WienerIkehara/Kernel.lean), [`CarrChmaj.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/LaplaceTransform/WienerIkehara/CarrChmaj.lean), [`IkeharaDelange.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/LaplaceTransform/WienerIkehara/IkeharaDelange.lean) |
| Stochastic-intensity counting-process time-rescaling theorem (reusable probability infrastructure) | [`PaperLib/Probability/PointProcess/TimeRescaling/Theorem.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/PointProcess/TimeRescaling/Theorem.lean) |
| Midpoint Riemann sums for monotone functions and quantiles (reusable calculus infrastructure) | [`PaperLib/Analysis/Calculus/MonotoneRiemannSum.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Calculus/MonotoneRiemannSum.lean) |
| Top-level paper umbrella | [`Papers/arxiv_2301_06726/`](Papers/arxiv_2301_06726/) |
| Section 2 (discrete): DT-SE-NBD, Ionescu–Tulcea measure, phase transition, Pólya urn & Poisson limits | [`Papers/arxiv-2301.06726/DiscreteModel.lean`](Papers/arxiv_2301_06726/DiscreteModel.lean) |
| Section 2 (continuous): continuous multi-exponential kernel, NBD Lévy noise, compound Poisson & mark PMF | [`Papers/arxiv-2301.06726/Model.lean`](Papers/arxiv_2301_06726/Model.lean) |
| Section 3 (trajectories): marked Hawkes excess/intensity paths, noise measure, Volterra SDE | [`Papers/arxiv-2301.06726/TrajectorySDE.lean`](Papers/arxiv_2301_06726/TrajectorySDE.lean) |
| Section 3 (master PDE): generator, master operator, `densityLaplace` regularity, Laplace PDE duality | [`Papers/arxiv-2301.06726/MasterEquation.lean`](Papers/arxiv_2301_06726/MasterEquation.lean) |
| Sections 3.A & 4.a: single exponential kernel (`K = 1`) exact/Gamma Laplace ODEs & asymptotics | [`Papers/arxiv-2301.06726/SingleExponential.lean`](Papers/arxiv_2301_06726/SingleExponential.lean) |
| Section 3.B (core): `K = 2` Lagrange–Charpit, subcritical diagonalization, critical normal form | [`Papers/arxiv-2301.06726/DoubleExponentialCore.lean`](Papers/arxiv_2301_06726/DoubleExponentialCore.lean) |
| Section 3.B (Tauberian): critical Gamma CGF scaling, Carr–Chmaj & Ikehara–Delange bridges, witnesses | [`Papers/arxiv-2301.06726/DoubleExponential.lean`](Papers/arxiv_2301_06726/DoubleExponential.lean) |
| Section 3.C: finite-`K` matrix symmetrization, critical slow-fast normal form, triple-exp witness | [`Papers/arxiv-2301.06726/FiniteSuperposition.lean`](Papers/arxiv_2301_06726/FiniteSuperposition.lean) |
| Section 3.D: continuous exponential superposition & inverse-gamma power-law memory kernel | [`Papers/arxiv-2301.06726/GeneralSuperposition.lean`](Papers/arxiv_2301_06726/GeneralSuperposition.lean) |
| Section 4 (compensator): cumulative compensator Eq. (29) & inter-jump root Eq. (30) | [`Papers/arxiv-2301.06726/TimeRescalingCompensator.lean`](Papers/arxiv_2301_06726/TimeRescalingCompensator.lean) |
| Section 4 (Algorithm 1): recursive jump-time sampler & `invRescaleMeasure` identification | [`Papers/arxiv-2301.06726/TimeRescalingAlgorithm.lean`](Papers/arxiv_2301_06726/TimeRescalingAlgorithm.lean) |
| Section 4 (sampling & quadrature): `hawkesSamplingMeasure`, non-explosion, time-rescaling, `InvGamma(11,1)` grid & quadrature | [`Papers/arxiv-2301.06726/TimeRescalingSampling.lean`](Papers/arxiv_2301_06726/TimeRescalingSampling.lean) |
| Section 4 captions (Figs. 2–5), Appendix A (characteristics & OU law), Appendix B (moments & addendum repair) | [`Papers/arxiv-2301.06726/CharacteristicsAndAddendum.lean`](Papers/arxiv_2301_06726/CharacteristicsAndAddendum.lean) |

## Verification

Build the full formalization and run module/axiom/linter checks from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2301_06726'
```
