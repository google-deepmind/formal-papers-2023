# Hydrodynamic Limit of the Schelling Model with Spontaneous Glauber and Kawasaki Dynamics (`arXiv:2302.09866v4`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

> Florent Barret and Niccolò Torri, *"Hydrodynamic limit of the Schelling model with spontaneous Glauber and Kawasaki dynamics"*, `arXiv:2302.09866v4` (published in *Electronic Journal of Probability* 29 (2024), Paper no. 72, DOI: https://doi.org/10.1214/24-ejp1078).

## Scope

Every compiled definition, lemma, proposition, theorem, corollary, and mathematical remark of `arXiv:2302.09866v4` (`schelling_arxiv_jan2024.tex`) is formalized inside `namespace Papers.arxiv_2302_09866` and proved completely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero external megatheorems, and zero unproved conjecture hypotheses.

- **Main hydrodynamic limit (Section 3.1 & Section 7.2)**: `schelling_hydrodynamic_limit` (`HydrodynamicLimit.lean`) proves Theorem 3.1 across all spatial dimensions $d \ge 1$ (without needing the one-dimensional negative-half-line restriction $\mathcal{V}_N \subset \mathbb{Z} \setminus \mathbb{N}$ of Assumption 1(2), while `schelling_hydrodynamic_limit_dim1_isNegHalfLine` provides the direct specialization), together with the subsequential hydrodynamic limit without uniqueness (`schelling_hydrodynamic_limit_subseq`, Remark 3.3), the finite-neighborhood-$K$ companion (`schelling_hydrodynamic_limit_const_card`), and an end-to-end threshold-crossing $C^\infty$ joint witness (`exists_hydrodynamicLimit_threshold_crossing_witness`).
- **Phase-diagram potential and gradient-flow structures (Section 3.2 & Figure 1)**: Section 3.2 discusses a heuristic dynamical phase-transition picture through the piecewise-quadratic effective potential $\gamma_{\infty, \beta}$ (`Model.lean`) and two formal gradient-flow structures (`GradientFlows.lean`): the $L^2(\mathbb{T}^d)$ free energy $\mathcal{F}(u)$ and the Wasserstein-like entropy potential $\mathcal{H}(u)$ with mobility operator $\mathcal{K}(u)$. All mathematical claims stated in Section 3.2 and Figure 1 — the critical-point and global-minimizer classification across the mixing $(0, p^\ell)$, metastable $(p^\ell, p^m)$, and segregated $(p^m, 1/2)$ regimes, $L^2$ energy dissipation, positive-definiteness of $\mathcal{K}(u)$, the three-way mixing-regime equivalence $\gamma'_{\infty, \beta}(u) / \log(2u) > 0 \iff p_0(T) < p^\ell(\beta) \iff \beta > p_0(T) / (1 - 2p_0(T))$, and exponential decay of $\mathcal{H}(u(t))$ at rate $c = \beta - p_0(T) / (1 - 2p_0(T))$ along smooth positive solutions — are proved under standard Lean axioms.
- **Formalization notes & counterexamples**: Twelve mathematical discrepancies in compiled formulas or hypotheses of `arXiv:2302.09866v4` are documented in `## Formalization Notes`, each paired with a machine-checked counterexample on the canonical carriers in `ErrataWitnesses.lean` and the sharp amended statement proved in the corresponding module.

## Module Map

Exported via the umbrella module `Papers/arxiv_2302_09866/`:

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv-2302.09866/DiscreteRates.lean` | Effective thresholds $p_0(T)$ and $\rho(T)$, integer cutoff $\kappa(K, T)$, site observables $\rho_i(\eta)$ and $r_i(\eta)$, polynomial expansions of $c_0^\pm(\eta)$, product Bernoulli profile measures $\nu_u$, discrete drifts $G(i, u)$ and $H(i, v)$, and discrete-to-continuum torus embedding (Section 2, Section 4, Appendix B). |
| `Papers/arxiv-2302.09866/Nonlinearities.lean` | Binomial drift $g_K$, discontinuous limit $g_\infty$, Hoeffding exponential approximation (Proposition B.2), centered drifts $h_K, h_\infty, h_\infty^+$, convex potential $H_\infty$ and its subdifferential $\partial H_\infty$, and inhomogeneous neighborhood convergence (Proposition B.3, Corollary B.4, Lemma B.5). |
| `Papers/arxiv-2302.09866/Model.lean` | Schelling stability predicates, Glauber/Kawasaki/combined jump rates and Feller Markov semigroup (`schellingLaw`), scaling assumptions (`IsLogBoundedRadius`, `HasUniformDensityMargin`, `HasUniformDiscreteGradBound`, `HasSubvolumeInitEntropy`), empirical and profile measures $\pi^N, u^N$, and phase-diagram classification of $\gamma_{\infty, \beta}$ across $p^\ell < p^m < p^c < p^r$ (Sections 2–3). |
| `Papers/arxiv-2302.09866/GradientFlows.lean` | $L^2(\mathbb{T}^d)$ free energy $\mathcal{F}(u)$, Wasserstein-like entropy functional $\mathcal{H}(u)$, mobility weight and operator $\mathcal{K}(u)$, three-way mixing-regime equivalence, and linear entropy dissipation inequality (Section 3.2, Remark 3.4). |
| `Papers/arxiv-2302.09866/RelativeEntropy.lean` | Centered fluctuations $\omega_i, \omega_i^+, \theta_i^+$, Kawasaki and Glauber $\nu_u$-adjoint operators (Section 4.1.1), relative-entropy current decomposition $\mathcal{J}_t$ and Yau's inequality (Proposition 4.3), chromatic cylinder concentration, and mesoscopic box-average bound (Lemma 4.6). |
| `Papers/arxiv-2302.09866/FlowEstimates.lean` | Two-site product-Bernoulli integration by parts, moving-particle bound against the Kawasaki carré du champ, smoothed lattice flow divergence replacement, and Lemma 4.7 in all dimensions $d \ge 1$ with 1D `IsNegHalfLine` specialization. |
| `Papers/arxiv-2302.09866/CurrentBounds.lean` | Origin-outflow lower bound for $\Phi_\ell$, shifted-flow proof of Theorem 4.5 for all $d \ge 1$, spin-flip transfer to $-V^-$ (Remark 4.3), Kawasaki quadratic fluctuation bound (Section 4.1.3), and combined current bound for $\mathcal{J}_t$. |
| `Papers/arxiv-2302.09866/DiscretePDE.lean` | Global well-posedness of the discrete reaction-diffusion ODE (Sections 4 and 7.1), parabolic comparison principle (Proposition 5.1), sharp invariant density margin up to $p^\ell(\beta) = \beta / (1 + 2\beta)$ (Proposition 5.2), discrete Duhamel formulas, and $O(1 / (N\sqrt{t}))$ discrete gradient bound (Proposition 5.3). |
| `Papers/arxiv-2302.09866/EntropyMethod.lean` | Differential and Grönwall relative-entropy bounds (Section 4), sub-volume relative entropy Theorem 4.2, Birgé–Kipnis–Landim event inequality (Section 4), product-Bernoulli Hoeffding tail (Section 4), and discrete-measure hydrodynamic approximation Theorem 4.1. |
| `Papers/arxiv-2302.09866/TorusDampedSemigroup.lean` | Periodic projection $\mathbb{R}^d \to \mathbb{T}^d$, damped torus heat semigroup $S_t^{\lambda, \gamma}$, $L^\infty$ contractivity, semigroup law, and spatial gradient estimates (Section 6). |
| `Papers/arxiv-2302.09866/DuhamelModulus.lean` | Continuum Duhamel operator `torusDuhamel`, Fubini time-shift identity (Section 6.1), and space-time log-Lipschitz modulus of continuity (Proposition 6.1). |
| `Papers/arxiv-2302.09866/HeatSemigroup.lean` | Spatial Fréchet differentiability and $C^1$ regularity of `torusDampedSemigroup` and `torusDuhamel` on $\mathbb{T}^d$ (Section 6.2.2). |
| `Papers/arxiv-2302.09866/ApproxMildPDE.lean` | Global existence, uniqueness, and $[-1, 1]$ / $[0, 1]$ invariance of mild solutions $(v_K, u_K)$ to the $K$-approximated continuum PDE (Proposition 6.2, Section 6.1). |
| `Papers/arxiv-2302.09866/LimitPDEExistence.lean` | Subdifferential mild solution predicates (Definition 6.1), Arzelà–Ascoli + weak-$L^2$/Mazur global existence (Proposition 6.3), three-solution non-uniqueness example (Remark 6.1), and monotone envelope iterations (Remark 6.2). |
| `Papers/arxiv-2302.09866/LimitPDERegularity.lean` | Transversality predicate `IsRegularAtLevel`, $C^1$ spatial regularity of subdifferential mild solutions, and continuous-part decomposition of $\partial H_\infty$ (Section 6.2.2). |
| `Papers/arxiv-2302.09866/LimitPDELevelSet.lean` | Coarea/mean-value level-set measure bounds and singular heat-kernel integral estimates near threshold level sets (Lemma 6.5, Section 6.2.2). |
| `Papers/arxiv-2302.09866/LimitPDEUniqueness.lean` | Short-time uniqueness, null threshold-hit property, and direct $h_\infty$ / $g_\infty$ Duhamel formulation (Proposition 6.4, Section 6.2.2). |
| `Papers/arxiv-2302.09866/DiscreteConvergence.lean` | Multilinear torus interpolation, discrete damped semigroup $S_t^{N, \lambda, \gamma}$, discrete mild representation (Definition 7.1), and drift monotonicity/oscillation bounds (Section 7.1). |
| `Papers/arxiv-2302.09866/DiscretePDELimit.lean` | Continuum-kernel intermediate approximation Lemma 7.2, Theorem 7.1 for $|\mathcal{V}_N| \to \infty$, and finite-$K$ companion (Section 7.1). |
| `Papers/arxiv-2302.09866/HydrodynamicLimit.lean` | Main hydrodynamic limit Theorem 3.1, subsequential Remark 3.3, finite-$K$ companion, and threshold-crossing $C^\infty$ joint non-vacuity theorem (Sections 3.1 & 7.2). |
| `Papers/arxiv-2302.09866/ErrataWitnesses.lean` | Machine-checked counterexamples on the canonical carriers for all twelve entries in `## Formalization Notes`. |

### Reusable `PaperLib` Prerequisite Modules

- `PaperLib/Probability/Concentration/SubgaussianProduct.lean` — sub-Gaussian square/product MGF bounds and chromatic/block-independent sum concentration (Appendix A).
- `PaperLib/Probability/InteractingParticleSystem/LatticeFlow/Basic.lean` — canonical directed lattice flow $\Psi_\ell$ and smoothed flow $\Phi_\ell = \Psi_\ell + \Psi_\ell * p_\ell$ with exact discrete divergence $\delta_0 - p_\ell * p_\ell$.
- `PaperLib/Probability/InteractingParticleSystem/LatticeFlow/Energy.lean` — Jara–Menezes dimension gauge $g_d(\ell)$ and $\ell^2$ edge-energy bounds for $\Phi_\ell$.
- `PaperLib/Probability/InteractingParticleSystem/YauEntropy.lean` — finite-state CTMC jump generators, $\nu$-adjoints, carré du champ operators, and Yau's relative-entropy inequality.
- `PaperLib/Probability/RandomWalk/LatticeWalk/TorusHeatKernel.lean` — continuous-time simple random walk heat kernel on $(\mathbb{Z}/N\mathbb{Z})^d$, Duhamel formulas, and discrete Nash/De Giorgi gradient bound.
- `PaperLib/Probability/RandomWalk/LatticeWalk/TorusLocalLimit.lean` — $L^1(\mathbb{T}^d)$ local central limit theorem comparing rescaled discrete and continuum torus heat kernels.

## Formalization Notes

Source: Florent Barret and Niccolò Torri, *"Hydrodynamic limit of the Schelling model with spontaneous Glauber and Kawasaki dynamics"*, `arXiv:2302.09866v4` (published in *Electronic Journal of Probability* 29 (2024), Paper no. 72, DOI: `10.1214/24-ejp1078`), compiled file `schelling_arxiv_jan2024.tex`.

Every item below records a mathematical discrepancy in the compiled statements or formulas of `arXiv:2302.09866v4` under the paper's standing assumptions, together with its machine-checked counterexample on the canonical model carriers in `Papers/arxiv-2302.09866/ErrataWitnesses.lean` and the amended formulation proved in this formalization.

---

### 1. Integer Cutoff $\kappa_N(T)$: Floor vs. Ceiling Formula

- **Compiled location**: Section 4 (definition of $\kappa_N$, repeated in Appendix B) vs. Section 4 ($c_0^\pm$ indicator formulas) and Appendix B of `arXiv:2302.09866v4`.
- **Statement in source**: Line 631 defines
  $$\kappa_N(T) := \min\bigl\{\lfloor K_N T \rfloor - 1,\; \lfloor K_N(1 - T) \rfloor\bigr\},$$
  and line 634 asserts $c_0(\eta) = \mathbf{1}\{r_0(\eta) \le \kappa_N / K_N\}$ for the instability indicator $c_0(\eta) = \mathbf{1}\{r_0(\eta) < T,\; r_0(\eta) \le 1 - T\}$ from Section 2 (line 331). Line 2402 instead writes $\kappa(K, T) = \min\{\lceil K T \rceil - 1, \lfloor K(1 - T) \rfloor\}$.
- **Note**: Because $K_N r_0(\eta) \in \{0, \dots, K_N\}$ is an integer, the strict inequality $K_N r_0(\eta) < K_N T$ is equivalent to $K_N r_0(\eta) \le \lceil K_N T \rceil - 1$, not $\lfloor K_N T \rfloor - 1$. Whenever $K_N T \notin \mathbb{Z}$, $\lfloor K_N T \rfloor - 1 = \lceil K_N T \rceil - 2$ excludes the boundary count $k = \lfloor K_N T \rfloor$. For $d = 1$, $N = 4$, $\mathcal{V} = \{1, 2, 3\}$ ($K_N = 3$, $0 \notin \mathcal{V}$), $T = 1/2$, and $\eta = \mathbf{1}_{\{0, 1\}}$, site $0$ has $r_0(\eta) = 1/3 < 1/2 = T$ and $r_0(\eta) \le 1/2 = 1 - T$ (`cFlipConfig V (1/2) 0 η = 1`), whereas $\min\{\lfloor 3/2 \rfloor - 1, \lfloor 3/2 \rfloor\} = 0$ gives $\mathbf{1}\{r_0(\eta) \le 0/3\} = 0$.
- **Lean counterexample**: `Papers.arxiv_2302_09866.errata_cutoff_floor_vs_ceil` (`ErrataWitnesses.lean`).
- **Formalized statement**: `schellingKappa` (`DiscreteRates.lean`) uses the ceiling formula $\min\{\lceil K T \rceil - 1, \lfloor K(1 - T) \rfloor\} \in \mathbb{Z}$ from line 2402, for which `int_le_schellingKappa_iff` and `cFlipConfig_eq` hold for all $K \ge 1$ and $T \in \mathbb{R}$.

---

### 2. Extraneous $(1 - \eta_0)$ and $\eta_0$ Prefactors in $c_0^\pm(\eta)$ Polynomials

- **Compiled location**: Section 4, Remark 4.2 vs. Section 4 ($c_0^\pm$ definitions) of `arXiv:2302.09866v4`.
- **Statement in source**: Lines 637–638 define $c_0^+(\eta) := \mathbf{1}\{\rho_0(\eta) \ge 1 - \kappa_N / K_N\}$ and $c_0^-(\eta) := \mathbf{1}\{\rho_0(\eta) \le \kappa_N / K_N\}$ (which depend only on $(\eta_j)_{j \in \mathcal{V}_N}$ and satisfy $c_0(\eta) = c_0^+(\eta)(1 - \eta_0) + c_0^-(\eta)\eta_0$). Lines 737 and 743 then write $c_0^+(\eta) = (1 - \eta_0) \sum_{A \subset \mathcal{V}_N, |A| \le \kappa_N} c_A^+(\eta)$ and $c_0^-(\eta) = \eta_0 \sum_{A \subset \mathcal{V}_N, |A| \le \kappa_N} c_A^-(\eta)$.
- **Note**: Including $(1 - \eta_0)$ in $c_0^+(\eta)$ and $\eta_0$ in $c_0^-(\eta)$ forces $c_0^+(\eta) = 0$ whenever $\eta_0 = 1$ and $c_0^-(\eta) = 0$ whenever $\eta_0 = 0$, contradicting lines 637–638 (and changing their product-Bernoulli expectations $c_0^\pm(u)$ in line 652 by factors of $(1 - u_0)$ and $u_0$). On $(\mathbb{Z}/3\mathbb{Z})^1$ with $\mathcal{V} = \{1\}$ and $T = 1/2$, $\eta \equiv 1$ gives $c_0^+(\eta) = 1 \ne 0$ and $\eta \equiv 0$ gives $c_0^-(\eta) = 1 \ne 0$.
- **Lean counterexample**: `Papers.arxiv_2302_09866.errata_remark_cPlus_cMinus_extraneous_factor` (`ErrataWitnesses.lean`).
- **Formalized statement**: `cPlusConfig_zero_eq_sum` and `cMinusConfig_zero_eq_sum` (`DiscreteRates.lean`) omit the $(1 - \eta_0)$ and $\eta_0$ prefactors, preserving $c_0(\eta) = c_0^+(\eta)(1 - \eta_0) + c_0^-(\eta)\eta_0$ (`cFlipConfig_eq`).

---

### 3. Strict vs. Non-Strict Upper Tail in the Binomial Drift $g_K(p)$

- **Compiled location**: Appendix B (definition of $g_K(p)$) and Section 6 vs. Appendix B (expression for $G(u)$) of `arXiv:2302.09866v4`.
- **Statement in source**: Line 2390 writes $G(u) = (1 - u_0)\mathbb{P}_{\nu_u}[\rho_0(\eta) \ge 1 - \kappa_N / K_N] - u_0 \mathbb{P}_{\nu_u}[\rho_0(\eta) \le \kappa_N / K_N]$, whereas lines 2405 and 2412 define the homogeneous restriction $g_K(p) := (1 - p)\mathbb{P}_p[X > K - \kappa(K, T)] - p\mathbb{P}_p[X \le \kappa(K, T)] = (1 - p)\mathbb{P}_{1 - p}[X < \kappa(K, T)] - p\mathbb{P}_p[X \le \kappa(K, T)]$ with strict inequality in the first term.
- **Note**: For $u \equiv p$ and $X = K_N \rho_0(\eta) \sim \mathrm{Binomial}(K_N, p)$, the event $\rho_0(\eta) \ge 1 - \kappa / K$ is $X \ge K - \kappa$ (equivalently $K - X \le \kappa$ under $\mathrm{Binomial}(K, 1 - p)$). Dropping the boundary atom $X = K - \kappa$ breaks both $G(\mathrm{const}\ p) = g_{K_N}(p)$ and particle-hole antisymmetry $g_K(1 - p) = -g_K(p)$: at $K = 2$, $T = 1/2$ ($\kappa(2, 1/2) = 0$), and $p = 1/2$, $G(\mathrm{const}\ 1/2) = 0$ whereas the strict-tail formula evaluates to $-1/8 \ne 0$.
- **Lean counterexample**: `Papers.arxiv_2302_09866.errata_schellingG_strict_upper_tail` (`ErrataWitnesses.lean`).
- **Formalized statement**: `schellingG` (`Nonlinearities.lean`) uses the non-strict binomial tail `(1 - p) * binomCdf K (1 - p) (schellingKappa K T) - p * binomCdf K p (schellingKappa K T)`, satisfying `schellingDrift_const` ($G(i, \mathrm{const}\ p) = g_{|V|}(p)$) and `schellingG_one_sub` ($g_K(1 - p) = -g_K(p)$).

---

### 4. Left-Branch Sign of $H_\infty(q)$ and $[-1, 1]$-Restricted Subdifferential

- **Compiled location**: Section 6.2.1 of `arXiv:2302.09866v4`.
- **Statement in source**: Line 1832 defines $H_\infty(q) = -q + 2\rho + 2\rho^2$ for $q \le -2\rho$, $q^2 / 2$ for $-2\rho < q \le 2\rho$, and $q - 2\rho + 2\rho^2$ for $q > 2\rho$, and line 1836 defines $\partial H_\infty(q) := \{w \in \mathbb{R} : \forall q' \in [-1, 1],\; H_\infty(q') - H_\infty(q) \ge w(q' - q)\} = \{-1\}$ for $q < -2\rho$, $[-1, -2\rho]$ at $q = -2\rho$, $\{q\}$ on $(-2\rho, 2\rho)$, $[2\rho, 1]$ at $q = 2\rho$, and $\{1\}$ for $q > 2\rho$.
- **Note**:
  1. At $q = -2\rho$ with $\rho = \rho(T) > 0$, $-q + 2\rho + 2\rho^2 = 4\rho + 2\rho^2 \ne 2\rho^2 = (-2\rho)^2 / 2$, creating a jump discontinuity of $4\rho > 0$ at $q = -2\rho$ (e.g., $9/8 \ne 1/8$ at $T = 1/4$, $q = -1/2$) so $H_\infty$ is neither continuous nor convex. The antiderivative matching $H_\infty(-2\rho^+) = 2\rho^2$ and $H_\infty(-q) = H_\infty(q)$ is $-q - 2\rho + 2\rho^2$.
  2. Restricting test points $q'$ to $[-1, 1]$ instead of $\mathbb{R}$ adds the normal cone of $[-1, 1]$ at the endpoints $q = \pm 1$: at $q = -1$ (with $T = 1/4$), every $w \le -1$ (such as $w = -2$) satisfies $H_\infty(q') - H_\infty(-1) \ge w(q' + 1)$ for all $q' \in [-1, 1]$, contradicting the singleton $\{-1\}$ stated on line 1836.
- **Lean counterexample**: `Papers.arxiv_2302_09866.errata_schellingPotential_left_branch_and_subdiff` (`ErrataWitnesses.lean`).
- **Formalized statement**: `schellingPotential` (`Nonlinearities.lean`) uses $-q - 2\rho(T) + 2\rho(T)^2$ for $q \le -2\rho(T)$, and subdifferentials are taken over all $q' \in \mathbb{R}$ via `TauCeti.subdifferential`, for which `mem_subdifferential_schellingPotential_iff` matches $[h_\infty(q), h_\infty^+(q)]$ everywhere on $\mathbb{R}$.

---

### 5. Jump-Point and Constant-$K$ Exclusions in Corollary B.4

- **Compiled location**: Appendix B, Corollary B.4 (referencing Proposition B.3) of `arXiv:2302.09866v4`.
- **Statement in source**: Under $u : (\mathbb{Z}/N\mathbb{Z})^d \to [0, 1]$ with $\|\nabla u\|_\infty \le C_0 / N$ and $u_0 \to v_0 \in [0, 1]$, Corollary B.4 states that $G(u)$ and $g_{K_N}(v_0)$ both converge to $g_\infty(v_0)$ as $N \to +\infty$.
- **Note**:
  1. At the jump points $v_0 \in \{p_0(T), 1 - p_0(T)\}$, $g_K(v_0)$ does not converge to $g_\infty(v_0)$ even as $K \to \infty$: for $T = 1/2$ and $v_0 = p_0(1/2) = 1/2$, antisymmetry gives $g_K(1/2) = 0$ for all $K \ge 1$, whereas $g_\infty(1/2) = -1/2 \ne 0$.
  2. Proposition B.3 and Assumption 1 allow bounded neighborhood cardinality $K_N = |\mathcal{V}_N|$ (e.g., $\mathcal{V}_N = \{1\}$ for $N \ge 2$, $K_N = 1$), for which $G(\mathrm{const}\ 1/4) = g_1(1/4) = 0$ at $T = 1/2$ while $g_\infty(1/4) = -1/4 \ne 0$ even away from the jump locus.
- **Lean counterexample**: `Papers.arxiv_2302_09866.errata_cor_conv_rho_jump_and_const_K` (`ErrataWitnesses.lean`).
- **Formalized statement**: `tendsto_schellingDrift_and_schellingG` (`Nonlinearities.lean`) assumes $v_0 \notin \{p_0(T), 1 - p_0(T)\}$, $K_N = |\mathcal{V}_N| \to \infty$, and vanishing rescaled neighborhood radius.

---

### 6. Omitted Linear $(t - s)$ Term in the Duhamel Modulus Bound

- **Compiled location**: Section 6, Proposition 6.1 (modulus of continuity estimate) of `arXiv:2302.09866v4`.
- **Statement in source**: For $v(t, x) = S_t^{\lambda, \gamma} v_0(x) + \int_0^t S_{t - u}^{\lambda, \gamma} g(u, \cdot)(x)\,\mathrm{d}u$, line 1593 states that for all $s < t$ in $[\tau^{-1}, \tau]$ and $x, y \in \mathbb{T}^d$, $|v(t, x) - v(s, y)| \le C(\|v_0\|_\infty + \|g\|_\infty)\bigl((t - s)|\log(t - s)| + \|x - y\|\bigr)$.
- **Note**: At $t - s = 1$ and $x = y$ (for instance $s = 1/2, t = 3/2 \in [1/2, 2]$ with $\tau = 2$, or $s = 0, t = 1$), $(t - s)|\log(t - s)| + \|x - y\| = 1 \cdot |\log 1| + 0 = 0$, forcing $v(t, x) = v(s, x)$. Yet for $\lambda = \gamma = 1$, $v_0 \equiv 1$, and $g \equiv 0$, $v(t, x) = e^{-t}$ has $|v(3/2, 0) - v(1/2, 0)| = e^{-1/2}(1 - e^{-1}) > 0$. (Lines 1656–1661 of the proof obtain both $O(t - s)$ and $O((t - s)|\log(t - s)|)$ terms before absorbing $t - s$ into $(t - s)|\log(t - s)|$, which is only valid for $t - s$ bounded away from $1$.)
- **Lean counterexample**: `Papers.arxiv_2302_09866.errata_modofcont_missing_linear_term` (`ErrataWitnesses.lean`).
- **Formalized statement**: `exists_abs_torusDuhamel_sub_le` (`DuhamelModulus.lean`) includes $(t - s)\bigl(1 + |\log(t - s)|\bigr) + \mathrm{dist}(x, y)$.

---

### 7. Pairwise Diameter vs. Origin-Centered Radius $\ell_{\mathcal{V}}$ in Assumption 1 and Lemma 4.6

- **Compiled location**: Section 3, Assumption 1 and Section 4.1.1, Lemma 4.6 of `arXiv:2302.09866v4`.
- **Statement in source**: Assumption 1 defines $\ell_{\mathcal{V}}$ as the diameter of $\mathcal{V}_N$, and Lemma 4.6 states $\int V^{+,\ell} f\,\nu_u(\mathrm{d}\eta) \le C_1 \ell_{\mathcal{V}}^{d/2}\bigl(\mathcal{H}(f\nu_u \mid \nu_u) + N^d / \ell^d\bigr)$.
- **Note**: Any singleton neighborhood $\mathcal{V}_N = \{s\}$ ($s \ne 0$) has pairwise diameter $0$, making the right-hand side of Lemma 4.6 vanish identically for every $C_1$ and every positive exponent on $\ell_{\mathcal{V}}$, whereas the block-independence spacing $\ell_{\mathcal{V}} + 2\ell$ in the proof requires $\max_{s \in \mathcal{V}_N} |s|_\infty \ge 1$. On $(\mathbb{Z}/6\mathbb{Z})^1$ with $\mathcal{V} = \{-1\} \subset \mathbb{Z} \setminus \mathbb{N}$, $\ell = 1$, $T = 1/2$, $u \equiv 1/2$, and $f = 64 \cdot \mathbf{1}_{\{\eta \equiv 1\}}$, $\int V^{+, 1} f\,\mathrm{d}\nu_u = 3 > 0$ while $\mathrm{diam}(\mathcal{V}) = 0$.
- **Lean counterexample**: `Papers.arxiv_2302_09866.errata_diameter_vs_origin_radius` (`ErrataWitnesses.lean`).
- **Formalized statement**: `torusBoxRadius` (`Model.lean`) defines $\ell_{\mathcal{V}} = \max_{s \in \mathcal{V}} \max_k |s_k|_{\mathbb{Z}/N\mathbb{Z}}$, and `integral_schellingVPlusAvg_mul_le` (`RelativeEntropy.lean`) uses $\max(1, \ell_{\mathcal{V}})^{d/2}$.

---

### 8. Minimum vs. Maximum in the Interior Density Margin Norm $|||u|||_\infty$

- **Compiled location**: Section 4.1, Theorem 4.5 of `arXiv:2302.09866v4`.
- **Statement in source**: Theorem 4.5 defines $|||u|||_\infty := \min\{\|u\|_\infty, \|1 - u\|_\infty\} < 1$ and $\varepsilon := 1 - |||u|||_\infty > 0$, claiming an upper bound with constants $C_1(d, \varepsilon, C_0, \delta)$ and $C_2(d, \varepsilon, C_0, \delta)$ depending on $u$ only through $\varepsilon$ and $C_0$.
- **Note**: For $u_p \equiv p \in (0, 1/4)$ on $(\mathbb{Z}/4\mathbb{Z})^1$ with $\mathcal{V} = \{-1\}$ and $T = 1/2$, $\min\{\|u_p\|_\infty, \|1 - u_p\|_\infty\} = p$, so $1 - \min\{\|u_p\|_\infty, \|1 - u_p\|_\infty\} = 1 - p \ge 3/4$ stays uniformly bounded away from $0$ as $p \to 0^+$ and $\|\nabla u_p\|_\infty = 0$. Taking $f_p = p^{-4} \mathbf{1}_{\{\eta \equiv 1\}}$, particle conservation gives $\Gamma_N^{\mathcal{K}}(\sqrt{f_p}) \equiv 0$ and $\mathcal{H}(f_p \nu_{u_p} \mid \nu_{u_p}) = 4 \log(1/p)$, whereas $\int V^+(u_p, \eta) f_p(\eta)\,\nu_{u_p}(\mathrm{d}\eta) = 4(1 - p)^2 / p \to +\infty$ outgrows $C_1 \log(1/p) + C_2$ as $p \to 0^+$. Matching Assumption 2(1) ($u_i \in [\varepsilon, 1 - \varepsilon]$) and line 1113 ($\chi(u_i) > \varepsilon / 2$), the intended quantity is $\max\{\|u\|_\infty, \|1 - u\|_\infty\}$.
- **Lean counterexample**: `Papers.arxiv_2302_09866.errata_triple_norm_min_vs_max` (`ErrataWitnesses.lean`).
- **Formalized statement**: `exists_integral_schellingVPlus_mul_le` (`CurrentBounds.lean`) hypotheses `∀ i, u i ∈ Set.Icc ε (1 - ε)` (`0 < ε`).

---

### 9. Sign of the Kawasaki Quadratic Term $V(u, \eta)$ and $V^-$ Spin-Flip Transfer

- **Compiled location**: Section 4.1, Proposition 4.4 and Remark 4.3 of `arXiv:2302.09866v4`.
- **Statement in source**: Proposition 4.4 writes $\mathcal{J}_t = (\text{PDE residual}) - V(u, \eta) + V^+(u, \eta) - V^-(u, \eta)$ while defining $V(u, \eta) := -\alpha N^2 \sum_{|i - j| = 1} (u_i - u_j)^2 \omega_j \omega_i$; and Remark 4.3 writes $\int V^-(u, \eta) f(\eta)\,\nu_u(\mathrm{d}\eta) = -\int V^+(1 - u, 1 - \eta) f(\eta)\,\nu_u(\mathrm{d}\eta) = \int V^+(1 - u, \eta) f(1 - \eta)\,\nu_{1 - u}(\mathrm{d}\eta)$, omitting the minus sign in the last equality.
- **Note**:
  1. Multiplying the Kawasaki adjoint identity (Section 4.1.1, derived from Lemma 2.4 of [FT19], coefficient $-\frac{1}{2}\sum_{|i - j| = 1}(u_i - u_j)^2 \omega_j \omega_i$) by $2\alpha N^2$ produces $-\alpha N^2 \sum_{|i - j| = 1}(u_i - u_j)^2 \omega_j \omega_i$; subtracting $V(u, \eta)$ with a second minus sign inside the definition of $V$ flips the sign whenever that quadratic sum is nonzero.
  2. Pushforward under the measure-preserving involution $\eta \mapsto 1 - \eta$ from $\nu_u$ to $\nu_{1 - u}$ preserves signs, so $-\int V^+(1 - u, 1 - \eta) f(\eta)\,\mathrm{d}\nu_u = -\int V^+(1 - u, \xi) f(1 - \xi)\,\mathrm{d}\nu_{1 - u}$; the upper bound transfers to $\int (-V^-(u, \eta)) f(\eta)\,\mathrm{d}\nu_u$, which is the term $-V^-$ appearing in $\mathcal{J}_t$.
- **Lean counterexample**: `Papers.arxiv_2302_09866.errata_kawasaki_V_double_negation_and_VMinus_sign` (`ErrataWitnesses.lean`).
- **Formalized statement**: `schellingVKawasaki`, `schellingCurrent_eq_of_discretePDE` (`RelativeEntropy.lean`), and `integral_neg_schellingVMinus_mul_eq`, `exists_integral_neg_schellingVMinus_mul_le`, `exists_integral_neg_schellingVKawasaki_mul_le` (`CurrentBounds.lean`).

---

### 10. Non-Vanishing Origin Outflow of the Smoothed Lattice Flow $\Phi_\ell$ in Remark 4.4

- **Compiled location**: Section 4.1.2, Remark 4.4 of `arXiv:2302.09866v4`.
- **Statement in source**: Line 1106 defines the smoothed flow $\Phi_\ell = \Psi_\ell + \Psi_\ell * p_\ell$ satisfying $\mathrm{div}\,\Phi_\ell = \delta_0 - p_\ell * p_\ell$. Lines 1251–1257 then write $\Phi_\ell = \Psi_\ell * p_\ell$ (dropping the unconvolved $\Psi_\ell$ term) to claim $\sum_{|j| \le 2\ell_{\mathcal{V}}} |\Phi_\ell(j, j + e_k)| = O(\ell_{\mathcal{V}}^d / \ell^{d - 1}) \to 0$ as $\ell \to \infty$ in dimension $d \ge 2$.
- **Note**: Because $\Psi_\ell$ is supported on $\{0, \dots, \ell - 1\}^d$, incoming edges $(0 - e_k, 0)$ carry zero $\Phi_\ell$-flow, so the divergence identity at $0$ forces $\sum_{k = 1}^d \Phi_\ell(0, e_k) = \mathrm{div}\,\Phi_\ell(0) = 1 - \ell^{-2d}$. Thus $\sum_{k = 1}^d \sum_{|j| \le 2\ell_{\mathcal{V}}} |\Phi_\ell(j, j + e_k)| \ge 1 - \ell^{-2d} \to 1 \ne 0$ as $\ell \to \infty$ for every $d \ge 1$.
- **Lean counterexample**: `Papers.arxiv_2302_09866.errata_smoothedLatticeFlow_origin_outflow` (`ErrataWitnesses.lean`; cf. `sum_abs_smoothedLatticeFlow_origin_ge` in `CurrentBounds.lean`).
- **Formalized statement**: `exists_integral_schellingVPlus_mul_le` (`CurrentBounds.lean`) shifts $\omega_i^+$ to $\omega_{i + s_0}^+$ with $s_0 = (\ell_{\mathcal{V}} + 2) e_0$ via the moving-particle bound (`sum_integral_sq_sub_swapCoord_shift_le` in `FlowEstimates.lean`) before applying $\Phi_\ell$, proving Theorem 4.5 across all dimensions $d \ge 1$ without `IsNegHalfLine`.

---

### 11. Invariant-Interval Margin Bound $\varepsilon < 2\delta$ vs. Sharp $\varepsilon \le p^\ell(\beta)$ in Proposition 5.2

- **Compiled location**: Section 5, Proposition 5.2 of `arXiv:2302.09866v4`.
- **Statement in source**: For $\beta > 0$ with $\delta = \frac{\beta}{1 + 4\beta} < \frac{1}{4e}$, $4\delta \le T \le 1 - 4\delta$, $0 \le \varepsilon < 2\delta$, and $K_N > |\log(\varepsilon / 2)| / \varepsilon^2$, Proposition 5.2 claims that $u_0^N \in [\varepsilon, 1 - \varepsilon]^{\mathbb{T}_N^d}$ implies $u^N(t) \in [\varepsilon, 1 - \varepsilon]^{\mathbb{T}_N^d}$ for all $t \ge 0$.
- **Note**: The equilibrium of the low-density drift $p \mapsto \beta(1 - 2p) - p$ is $p^\ell(\beta) = \frac{\beta}{1 + 2\beta}$, which satisfies $p^\ell(\beta) < \frac{2\beta}{1 + 4\beta} = 2\delta$ for every $\beta > 0$. Whenever $\varepsilon \in (p^\ell(\beta), 2\delta)$ and $\varepsilon < p_0(T)$, as $K_N \to \infty$ one has $g_{K_N}(\varepsilon) \to -\varepsilon$, so the spatially homogeneous discrete PDE velocity at $u \equiv \varepsilon$ converges to $\beta(1 - 2\varepsilon) - \varepsilon = (1 + 2\beta)(p^\ell(\beta) - \varepsilon) < 0$ and the solution immediately exits $[\varepsilon, 1 - \varepsilon]$ below $\varepsilon$ (illustrated at $\beta = 1/20$, $\delta = 1/24 < 1/(4e)$, $T = 1/2$, $\varepsilon = 1/16 \in (1/22, 1/12)$, $K_N = 2000$).
- **Lean counterexample**: `Papers.arxiv_2302_09866.errata_discretePDE_invariant_interval_two_delta` (`ErrataWitnesses.lean`).
- **Formalized statement**: `schellingDiscreteSol_mem_Icc` and `schellingDiscreteSol_mem_Ioo_of_hasUniformDensityMargin` (`DiscretePDE.lean`) prove that $[\varepsilon, 1 - \varepsilon]$ is positively invariant for all $0 \le \varepsilon \le p^\ell(\beta) = \frac{\beta}{1 + 2\beta}$, unconditionally in $\beta > 0$, $T \in \mathbb{R}$, and nonempty $\mathcal{V}$.

---

### 12. Growing Neighborhood Cardinality $|\mathcal{V}_N| \to \infty$ and Equation Cross-Reference in Theorem 7.1

- **Compiled location**: Section 7.1, Theorem 7.1 of `arXiv:2302.09866v4`.
- **Statement in source**: Theorem 7.1 states that any accumulation point $v_\infty$ of the discrete PDE solutions $(v^N)$ is a subdifferential mild solution of the limiting subdifferential PDE, and adds *"whenever the solution of the discrete centered ODE is a.e. unique, $v_\infty$ is also (the) mild solution of the limiting PDE and the whole sequence $v^N$ converges to $v_\infty$"* without assuming $K_N = |\mathcal{V}_N| \to \infty$.
- **Note**:
  1. Assumptions 1 and 2 permit constant neighborhood cardinality $K_N = |\mathcal{V}_N| = K$ (e.g., $\mathcal{V}_1 = \emptyset$, $\mathcal{V}_N = \{1\}$ for $N \ge 2$ in $d = 1$), in which case $(u^N)$ converges to the smooth $g_K$-reaction-diffusion solution rather than the limiting subdifferential PDE. At $T = 1/2$, $\alpha = 1$, $\beta = 1/2$, and $u_0^N \equiv 1/4$, one has $u^N(t, i) = \frac{1}{2} - \frac{1}{4}e^{-t}$ for all $N \ge 2$, which is not a subdifferential mild solution on $[0, \tau]$ for any $\tau > 0$ (whose unique mild solution from $1/4 = p^\ell(1/2)$ is the stationary profile $u \equiv 1/4$).
  2. The reference to the discrete centered ODE is a label typo for the limiting subdifferential PDE: for every fixed $N$, the finite-dimensional Lipschitz ODE always has a unique global solution (`eq_schellingDiscreteSol_of_isDiscretePDESolution`), whereas full-sequence convergence requires uniqueness of the limiting continuum subdifferential mild solution, which can be non-unique (`nonUniqueSol_strict_order` in `LimitPDEExistence.lean`).
- **Lean counterexample**: `Papers.arxiv_2302_09866.errata_discrconv_const_K_not_subdiffMild` (`ErrataWitnesses.lean`).
- **Formalized statement**: `exists_subseq_isGlobalSubdiffMildSolution_schellingCenteredDiscreteSol`, `tendstoUniformlyOn_schellingDiscreteSol_of_unique`, and `tendsto_integral_discreteProfileMeasure_schellingDiscreteSol_of_unique` (`DiscretePDELimit.lean`) require `Tendsto (fun N : ℕ+ ↦ (V N).card) atTop atTop` and uniqueness of the limiting mild solution, while `tendstoUniformlyOn_schellingDiscreteSol_of_card_eq` establishes the companion convergence to `schellingApproxDensitySol K` when `(V N).card = K` eventually.

## Source & Attribution

- **Title**: *Hydrodynamic limit of the Schelling model with spontaneous Glauber and Kawasaki dynamics*
- **Author(s)**: Florent Barret, Niccolò Torri
- **Copyright**: Copyright © 2024 Florent Barret, Niccolò Torri (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.09866 (`arXiv:2302.09866v4`); DOI: https://doi.org/10.1214/24-ejp1078; *Electronic Journal of Probability* 29 (2024), Paper no. 72.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
