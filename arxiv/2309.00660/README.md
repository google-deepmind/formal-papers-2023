# Forest Fire Spreading: A Nonlinear Stochastic Model Continuous in Space and Time (`arXiv:2309.00660v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Roberto Beneduci and Giovanni Mascali, *Forest fire spreading: a nonlinear stochastic model continuous in space and time*, `arXiv:2309.00660v1`.

## Formalization Notes

The notes below record six minor typographical and proof-step discrepancies encountered while formalizing Roberto Beneduci and Giovanni Mascali, *Forest fire spreading: a nonlinear stochastic model continuous in space and time*, `arXiv:2309.00660v1` (`Beneduci_Mascali_Manuscript_Arxiv.tex`), together with their compiling witnesses in `Papers/arxiv_2309_00660/Errata.lean` and the repairs adopted in the formalization.

---

### 1. Relative Wind Angle in the Firebrand Spotting Support Condition

- **Source location**: `Beneduci_Mascali_Manuscript_Arxiv.tex` (`arXiv:2309.00660v1`), Section 3, Eq. (18), lines 509–512 (and prose on line 519).
- **Observation**: Eq. (18) gates the angular factor $\exp(-1 / \cos(\varphi - \bar\varphi))$ by the condition $-\frac{\pi}{2} < \varphi < \frac{\pi}{2}$ rather than $-\frac{\pi}{2} < \varphi - \bar\varphi < \frac{\pi}{2}$ (i.e., $\cos(\varphi - \bar\varphi) > 0$), whereas the accompanying explanation on line 519 states that the landing probability *"has its maximum in the wind direction and approaches zero as the angle between $\mathbf{x} - \mathbf{y}$ and this direction goes to $\frac{\pi}{2}$"*. Under the Table 1 benchmark wind angle $\bar\varphi = \pi$ (wind pointing along the negative $x$-axis), the literal gate $-\frac{\pi}{2} < \varphi < \frac{\pi}{2}$ vanishes in the leeward wind direction $(-r, 0)$ ($\varphi = \pi$) and evaluates to $\exp(1) > 1$ in the upwind direction $(r, 0)$ ($\varphi = 0$).
- **Formal witness & repair**: `Papers.arxiv_2309_00660.printedAngularFactorLiteral_table1_discrepancy` (`Errata.lean`). In `SpreadingKernel.lean`, `firebrandAngularFactor` gates by $\cos(\varphi - \bar\varphi) > 0$ (shown equivalent on $[-\pi, \pi]$ to $-\frac{\pi}{2} < \varphi - \bar\varphi < \frac{\pi}{2}$ in `firebrandAngularFactorInterval_eq_of_sub_mem_Icc`).

---

### 2. Quadratic vs. Linear Orthogonal Exponent in the Firebrand Ignition Factor

- **Source location**: `Beneduci_Mascali_Manuscript_Arxiv.tex` (`arXiv:2309.00660v1`), Section 3, Eq. (18), line 510 and line 522 (with prose on lines 526–527 and 540–541).
- **Observation**: In Eq. (18) and the display on line 522, the longitudinal wind-aligned term in the ignition exponential is squared, $\frac{((\mathbf{x}-\mathbf{y})\cdot \mathbf{v}_w/|\mathbf{v}_w|)^2}{2\sigma_1^2}$, whereas the transverse orthogonal term is printed to the first power, $\frac{(\mathbf{x}-\mathbf{y})\cdot \mathbf{n}_w}{2\sigma_2^2}$, without a square. Lines 526–527 state that this ignition probability *"exponentially decreases with $\rho$"*, and lines 540–541 identify $\sigma_1$ and $\sigma_2$ as the standard deviations of the ignition probability in the wind direction and orthogonal direction. With a linear transverse exponent under the Table 1 parameters, the ignition factor exceeds $1$ at $(-1, 1)$ and the printed spotting kernel diverges to $+\infty$ along the leeward curve $(-r, r^3)$ as $r \to +\infty$ (violating uniform boundedness $W \le \overline{W}$ on unbounded $\mathbb{R}^2$, though remaining bounded on any bounded wildland domain of diameter $D$).
- **Formal witness & repair**: `Papers.arxiv_2309_00660.table1_spottingKernelPrinted_unbounded` (`Errata.lean`). `SpottingKernel.lean` formalizes both the Gaussian bivariate ignition kernel (`firebrandIgnitionGaussian`, `spottingKernel`, bounded globally on $\mathbb{R}^2$) and the literal printed formula (`firebrandIgnitionPrinted`, `spottingKernelPrinted`, bounded on any bounded domain via `table1KernelCoefficients_totalKernelPrinted_bounds`).

---

### 3. Parenthesis Placement in the Rothermel/Trunfio Wind-Effect Packing Ratio

- **Source location**: `Beneduci_Mascali_Manuscript_Arxiv.tex` (`arXiv:2309.00660v1`), Section 3, unnumbered display on line 491 (citing Trunfio [29] / Rothermel [8]).
- **Observation**: Line 491 prints $|\mathbf{v}_w| = C(3.281\,\nu)^B (\beta / \beta_{\mathrm{op}}^{-E})$ with the exponent $-E$ inside the parentheses on $\beta_{\mathrm{op}}$ rather than outside on the ratio $(\beta / \beta_{\mathrm{op}})^{-E}$. Under $\beta / \beta_{\mathrm{op}}^{-E}$, at optimum packing $\beta = \beta_{\mathrm{op}} = 2$ with $E = 1$ and $C = 1, B = 0$, the packing factor evaluates to $4$ rather than the unit reference value $(\beta / \beta_{\mathrm{op}})^{-E} = 1$.
- **Formal witness & repair**: `Papers.arxiv_2309_00660.windEffectModulusPrinted_ne_windEffectModulus` (`Errata.lean`). `PlanarGeometry.lean` formalizes $(\beta / \beta_{\mathrm{op}})^{-E}$ in `windEffectModulus`.

---

### 4. Intermediate Outer-Modulus Step in the Memory Contraction Display

- **Source location**: `Beneduci_Mascali_Manuscript_Arxiv.tex` (`arXiv:2309.00660v1`), Appendix, Subsection *"Existence and uniqueness of solutions II"*, unnumbered display on lines 1305–1309.
- **Observation**: While estimating $|\widetilde{\psi}^F_2(t, \mathbf{x}) - \widetilde{\psi}^F_1(t, \mathbf{x})|$ for $(\psi^F_i, \psi^G_i) \in S$, lines 1306–1309 drop the factor $\eta(\tau, \mathbf{x})\pi(t - \tau) \in [0, 1]$ outside the absolute value of a signed integral, writing
  $$\left|\int_\Sigma \int_0^t W [\psi^G_2 \psi^F_2 - \psi^G_1 \psi^F_1]\,\eta\,\pi\,d\tau\,d^2\mathbf{y}\right| \le \left|\int_\Sigma \int_0^t W [\psi^G_2 \psi^F_2 - \psi^G_1 \psi^F_1]\,d\tau\,d^2\mathbf{y}\right|,$$
  and note that $\eta(\tau, \mathbf{x})$ also depends on the trajectory $(\psi^F_i, \psi^G_i)$ unless $t$ is small enough that $\eta_1 = \eta_2 = 1$. Even on a short window where $\eta_1 = \eta_2 \equiv 1$ on $[0, 1]$, when $\psi^G_2 \psi^F_2 - \psi^G_1 \psi^F_1$ changes sign in $\tau$, the unweighted integral on the right-hand side can cancel to $0$ while the $\pi(t - \tau)$-weighted integral on the left-hand side is strictly nonzero. The target contraction bound on lines 1315–1320 remains valid once the absolute value is brought inside the integral before bounding $|\eta\,\pi| \le 1$ on a window $[0, \overline{t}]$ with $2\overline{M}|\Sigma|\overline{W}\overline{t} < 1$ (where $\eta_1 = \eta_2 = 1$).
- **Formal witness & repair**: `Papers.arxiv_2309_00660.exists_admissible_pair_violating_outer_abs_bound` (`Errata.lean`, constructed on the 2D planar wildland `planarWildlandMeasure 1` with normalized initial probability $\int_\Sigma (\psi^G_0 + \psi^F_0)\,d\mu = 1$). `MemoryWindowContraction.lean` proves the contraction bound directly by placing the modulus inside the integral on each short window where the cutoff is inactive.

---

### 5. Derivative-Limit Step in the Asymptotic Extinction Proof

- **Source location**: `Beneduci_Mascali_Manuscript_Arxiv.tex` (`arXiv:2309.00660v1`), Appendix, Subsection *"Asymptotic behaviour"*, proof of Theorem 4.4, lines 1345–1347.
- **Observation**: From $\frac{\partial \psi^F}{\partial t} + \frac{\partial \psi^G}{\partial t} = -\beta \psi^F \le 0$ and the existence of a finite non-negative limit $\lim_{t \to \infty} (\psi^F + \psi^G)(t, \mathbf{x})$, lines 1345–1346 infer directly that $\lim_{t \to \infty} (\frac{\partial \psi^F}{\partial t} + \frac{\partial \psi^G}{\partial t}) = 0$. For a general differentiable nonincreasing positive function $h : \mathbb{R} \to \mathbb{R}$ with a finite non-negative limit at $+\infty$, $h'(t)$ need not converge to $0$ (narrow smooth downward steps of unit slope and summable widths $2^{-k}$ keep $h'(t_k) = -1$ along $t_k \to +\infty$). However, for every admissible solution $(\psi^F, \psi^G) \in S$ of the Appendix memory integral system (Eq. (20), repeating Eqs. (13)–(14)) with $\pi(t) = e^{-\beta t}$ ($\beta > 0$), $\psi^G(\cdot, \mathbf{x})$ is also separately nonincreasing and non-negative, so $\lim_{t \to \infty} \psi^F(t, \mathbf{x}) = \lim_{t \to \infty} (\psi^F + \psi^G)(t, \mathbf{x}) - \lim_{t \to \infty} \psi^G(t, \mathbf{x})$ already exists; integrability of $\beta \psi^F(\cdot, \mathbf{x})$ on $[0, \infty)$ then forces both $\lim_{t \to \infty} \psi^F(t, \mathbf{x}) = 0$ and $\lim_{t \to \infty} \partial_t(\psi^F + \psi^G)(t, \mathbf{x}) = 0$.
- **Formal witness & repair**: `Papers.arxiv_2309_00660.exists_antitone_nonneg_tendsto_not_deriv_tendsto_zero` (`Errata.lean`), and the full proof of Theorem 4.4 and its derivative limit in `tendsto_memory_exp_firing_atTop_nhds_zero` and `tendsto_memory_exp_sum_deriv_atTop_nhds_zero` (`AsymptoticBehaviour.lean`).

---

### 6. Non-Integrable Burning Rate Condition in Memoryless Asymptotic Extinction

- **Source location**: `Beneduci_Mascali_Manuscript_Arxiv.tex` (`arXiv:2309.00660v1`), Appendix, Subsection *"Asymptotic behaviour"*, Theorem 4.5, lines 1352–1354 (referencing the memoryless integral system, Eq. (8), on lines 360–366, repeated as Eq. (19) in the Appendix, and the Appendix I standing assumptions on lines 884–890).
- **Observation**: Theorem 4.5 states that as $t \to \infty$, $\psi^F(t, \mathbf{x}) \to 0$ for every $\mathbf{x} \in \Sigma$ and any solution of the memoryless integral system (Eq. (8)). While this holds without additional rate hypotheses for a strictly memoryless constant burning rate $\alpha \equiv \beta > 0$ (Section 2.1, line 261), Eq. (8) and Appendix I allow time-dependent rates $\alpha(t, \mathbf{x}) \ge 0$ subject only to $\int_{kT}^{(k+1)T} \alpha(\tau, \mathbf{x})\,d\tau \le \frac{1}{2}$. If $\int_0^\infty \alpha(\tau, \mathbf{x})\,d\tau < \infty$ — for example $\alpha(t, \mathbf{x}) = \frac{1}{4} e^{-t} > 0$ on the 2D planar wildland `planarWildlandMeasure 1` with `table1PlanarKernel` and normalized initial densities $f \equiv M$, $g \equiv 0$ ($\int_\Sigma (g + f)\,d\mu = 1$) — all standing assumptions of Appendix I hold, yet the unique global solution satisfies $\psi^F(t, \mathbf{x}) = M \exp(-\frac{1}{4}(1 - e^{-t})) \to M e^{-1/4} > 0$.
- **Formal witness & repair**: `Papers.arxiv_2309_00660.exists_memorylessGlobalSol_not_tendsto_zero_of_integrable_alpha` (`Errata.lean`). `AsymptoticBehaviour.lean` proves Theorem 4.5 under the sharp divergence condition $\int_0^t \alpha(\tau, \mathbf{x})\,d\tau \to +\infty$ (`tendsto_memoryless_firing_atTop_nhds_zero_of_integral_atTop`), with specializations to uniformly lower-bounded rates $\alpha(t, \mathbf{x}) \ge \beta > 0$ (`tendsto_memoryless_firing_atTop_nhds_zero`) and constant memoryless rates $\alpha \equiv \beta > 0$ (`tendsto_memoryless_firing_atTop_nhds_zero_of_const_rate`).

## Source & Attribution

- **Title**: *Forest fire spreading: a nonlinear stochastic model continuous in space and time*
- **Author(s)**: Roberto Beneduci, Giovanni Mascali
- **Copyright**: Copyright © 2023 Roberto Beneduci, Giovanni Mascali (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00660 (`arXiv:2309.00660v1`); arXiv q-bio.PE (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All mathematical definitions, derivations, properties, and theorems of `arXiv:2309.00660v1` are formalized inside `namespace Papers.arxiv_2309_00660` and proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero additional axioms or external hypotheses:

- **Section 2 (*The Probabilistic Model*)**:
  - Burning-time cumulative distribution $F(t)$, survival function $\pi(t)$, Bayes conditional burning probability, conditional hazard rate $\alpha(t) = p(t)/\pi(t)$, exponential burning distribution $p(t) = \lambda e^{-\lambda t}$ with constant hazard rate $\lambda$, mean burning time $1/\lambda$, memoryless shift invariance, and cumulative burnt-tree density $\psi^B(t, \mathbf{x})$.
  - Footnote 1 Radon–Nikodym interpretation of the transition kernel $W(\tau, \mathbf{x}, \mathbf{y})$ via `Measure.withDensity` and absolute continuity with respect to the green-tree regional measure $\psi^G(\tau, \mathbf{x})\,d\mu(\mathbf{x})$.
  - Memoryless balance equations, total sub-probability conservation $\int_\Sigma (\psi^F + \psi^G + \psi^B)\,d\mu = \int_\Sigma (\psi^G_0 + \psi^F_0)\,d\mu = 1$, equivalence between the $|\psi^F|$ and signed integral systems for non-negative solutions, and Fundamental Theorem of Calculus equivalence between the integral and integro-differential systems.
  - Memory model with general survival probability $\pi(t)$, Volterra survival integral equations, total mass conservation, Volterra–Leibniz differentiation to the memory integro-differential system, and exact reduction to the constant-rate memoryless system when $\pi(t) = e^{-\lambda t}$.
- **Section 3 (*Numerical simulations*)**:
  - Two-dimensional Euclidean wildland geometry (`EuclideanSpace ℝ (Fin 2)`), polar angles, resultant wind-slope vector $\mathbf{v} = \mathbf{v}_w + \mathbf{v}_s$, and Rothermel/Trunfio empirical wind and terrain-slope moduli.
  - Analytical transition kernels $W_1$ (anisotropic radiation/convection) and $W_2$ (Poisson firebrand emission, lognormal radial landing factor, leeward angular wind factor, and Gaussian/printed ignition profiles), total kernel $W = W_1 + W_2$, Table 1 benchmark coefficients, uniform upper bounds, and analytical river-jumping spotting positivity across a non-inflammable strip.
  - *Numerical simulations (Figures 3–14)*: the discrete $251 \times 121$ grid fourth-order Runge–Kutta simulation snapshots plotted in Figures 3–14 are empirical numerical illustrations rather than theorem statements; the underlying continuous kernels, Table 1 parameter values, river-barrier geometry, and planar wildland global solution instantiations are formalized analytically.
- **Appendix**:
  - **Existence, uniqueness, and positivity I (memoryless model)**: Banach space `lp (fun _ : X ↦ (Icc a b →ᵇ ℝ)) ∞` with product max sup-norm, closed invariant subset $S_{[a, b]}$, $7/8$-contraction via Banach's fixed-point theorem, strict contradiction proof of non-negativity $\psi^F(t, \mathbf{x}) \ge 0$, inductive window continuation across $[nT, (n+1)T]$, and global existence and uniqueness on $[0, \infty) \times X$.
  - **Existence and uniqueness II (memory model, Properties 4.1–4.2 & Theorem 4.3)**: cutoff time $T(\mathbf{x}) \in \mathrm{WithTop}\,\mathbb{R}$, cutoff indicator $\eta(t, \mathbf{x})$, operators $R_G, R_F, \mathcal{T}$, equivalence between fixed points of $\mathcal{T}$ in $S$ and global solutions of the memory integral system, Properties 4.1 and 4.2, invariance $\mathcal{T}(S) \subseteq S$, local Banach contraction with Volterra history, and inductive global existence and uniqueness on $[0, \infty) \times X$ with zero time-continuity assumptions on $W$.
  - **Asymptotic behaviour (Theorems 4.4 & 4.5)**: pointwise extinction $\lim_{t \to \infty} \psi^F(t, \mathbf{x}) = 0$ (with zero time-continuity assumptions on $W$ or $\alpha$) for every admissible global solution of the memory system with exponential survival $\pi(t) = e^{-\beta t}$ ($\beta > 0$) and for every non-negative bounded solution of the memoryless system under any non-integrable burning rate $\int_0^t \alpha(\tau, \mathbf{x})\,d\tau \to +\infty$ (including $\alpha(t, \mathbf{x}) \ge \beta > 0$ and constant $\alpha \equiv \beta > 0$).

See `## Formalization Notes` and `Papers/arxiv_2309_00660/Errata.lean` for formalization notes and counterexamples on six minor typographical and proof-step discrepancies in `arXiv:2309.00660v1`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2309_00660/` | Top-level umbrella re-exporting all modules of the formalization |
| `Papers/arxiv_2309_00660/PlanarGeometry.lean` | Planar Euclidean distance, polar angles/frames, wind-slope vector, Rothermel/Trunfio moduli |
| `Papers/arxiv_2309_00660/BurningProcess.lean` | Section 2.0–2.1 burning distribution, survival $\pi$, hazard rate $\alpha$, exponential law, $\psi^B$ |
| `Papers/arxiv_2309_00660/BanachFieldSpace.lean` | Banach space $\mathcal{L}^\infty([a, b])$, Carathéodory measurability, Volterra continuity |
| `Papers/arxiv_2309_00660/SpreadingKernel.lean` | Section 3 radiation kernel $W_1$, Poisson emission, lognormal landing, leeward angular factor |
| `Papers/arxiv_2309_00660/SpottingKernel.lean` | Section 3 spotting kernel $W_2$, total kernel $W$, Table 1 coefficients, river-jumping positivity |
| `Papers/arxiv_2309_00660/MemorylessModel.lean` | Section 2.2 Radon–Nikodym transition measure, balance laws, integro-differential equivalence |
| `Papers/arxiv_2309_00660/MemoryModel.lean` | Section 2.3 Volterra memory model, Volterra–Leibniz derivative, memoryless exponential reduction |
| `Papers/arxiv_2309_00660/MemorylessOperators.lean` | Appendix I operators $\hat{F}, \hat{F}_{[a,b]}$, windowed assumptions, closed invariant set $S_{[a,b]}$ |
| `Papers/arxiv_2309_00660/ExistenceMemoryless.lean` | Appendix I self-map bounds, regularity, $7/8$-contraction, local Banach fixed point |
| `Papers/arxiv_2309_00660/PositiveDefiniteness.lean` | Appendix non-negativity $\psi^F \ge 0$, signed equations, total active mass bound |
| `Papers/arxiv_2309_00660/GlobalMemorylessExistence.lean` | Appendix I inductive window pasting and global memoryless solution on $[0, \infty) \times X$ |
| `Papers/arxiv_2309_00660/GlobalMemorylessUniqueness.lean` | Appendix I global uniqueness across windows and bundled global existence-uniqueness theorems |
| `Papers/arxiv_2309_00660/MemoryOperators.lean` | Appendix II admissible set $S$, cutoff time $T(\mathbf{x})$, indicator $\eta$, operator $\mathcal{T}$ |
| `Papers/arxiv_2309_00660/MemoryInvariance.lean` | Appendix II Properties 4.1–4.2, regularity of $R_G, R_F$, and invariance $\mathcal{T}(S) \subseteq S$ |
| `Papers/arxiv_2309_00660/MemoryWindowContraction.lean` | Appendix II shifted local Banach contraction with Volterra history |
| `Papers/arxiv_2309_00660/GlobalMemorySolution.lean` | Appendix II inductive continuation and Theorem 4.3 global existence and uniqueness in $S$ |
| `Papers/arxiv_2309_00660/AsymptoticBehaviour.lean` | Appendix Theorems 4.4 and 4.5 asymptotic extinction $\lim_{t \to \infty} \psi^F(t, \mathbf{x}) = 0$ |
| `Papers/arxiv_2309_00660/BenchmarkWitness.lean` | Planar 2D wildland instantiations for Table 1 with exponential and Erlang-2 survival laws |
| `Papers/arxiv_2309_00660/Errata.lean` | Compiling formal witnesses for the statement and proof-step notes in `## Formalization Notes` |
