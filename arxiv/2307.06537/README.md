# Optimal Parameterizing Manifolds for Anticipating Tipping Points and Higher-order Critical Transitions

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of M. D. Chekroun, H. Liu, and J. C. McWilliams, *Optimal Parameterizing
Manifolds for Anticipating Tipping Points and Higher-order Critical Transitions*
(`arXiv:2307.06537v2`, compiled from `OPM_transitions_arXiv_v2.tex`).

## Scope & Verification Summary

- **Axioms**: Every theorem in `Papers/arxiv_2307_06537/` is proved strictly under standard Lean
  axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external
  `megatheorem` axioms.
- **Namespace**: All declarations live in `namespace Papers.arxiv_2307_06537` and are exported
  via `Papers/arxiv_2307_06537/`.
- **Mathematical coverage**: Every compiled mathematical definition, lemma, theorem, remark,
  explicit closed-form derivation, and dynamical-system reduction in Sections 2–5 and Appendices
  A, B, and D of `OPM_transitions_arXiv_v2.tex` is formalized faithfully on canonical `Mathlib`
  and `TauCeti` carriers (`EuclideanSpace ℂ (Fin N)`, `ContinuousLinearMap`,
  `ContinuousMultilinearMap`, `NormedSpace.exp`, Bochner and interval integrals, Fréchet
  derivatives, `ContDiffAt`, `Asymptotics.IsLittleO`/`IsBigO`, `Matrix`, `MvPolynomial`,
  `TauCeti.Analysis.ODE.Inhomogeneous`). Five verified boundary discrepancies in `Eq_homological_NDS`
  and Theorem `Thm_BF` are documented with compiling counterexamples and adjusted formulations in
  [Formalization Notes](#formalization-notes).
- **Numerical experiments & figures**: Sections 4–5 and Appendices C–D also report numerical
  Euler–Maruyama and RK4 simulations, histograms, and power spectral density plots (Figs. 1–7,
  Tables 1–2); those empirical simulation plots and prose conclusions in Section 6 are not formal
  theorems, while all underlying analytical equations, steady-state multiplicity, coordinate
  transformations, and OPM/IM/FMT formulas are proved formally.

## Module Map

| Module | Source correspondence | Key declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2307_06537/` | Public umbrella | Re-exports all 11 submodules |
| `Papers/arxiv_2307_06537/Defs.lean` | Sections 2–3, Appendices B & D | `homologicalOp`, `opExp`, `bfBackwardSol`, `bfForwardSol`, `lyapunovPerronIntegral`, `paramDefect`, `normalizedParamDefect`, `paramCorrelation`, `opmCoeffD`, `opmCoeffU`, `opmCoeffV`, `opmQuadParam`, `opmTimeDepParam`, `imQuadParam`, `fmtQuadParam`, `IsBiorthogonalEigenbasis`, `SatisfiesNonResonance`, `SatisfiesSubsetNonResonance`, `SatisfiesFullNonResonance` |
| `Papers/arxiv_2307_06537/BackwardForward.lean` | Section 2, Section 3.1, Appendix A | `existsUnique_bfForward_ode`, `lemma_foundation_bf_sol`, `lemma_foundation_homological_pde`, `hasDerivAt_exogenousMemoryIntegral`, `timeMean_sq_dist_graph_le_sum_paramDefect`, `abs_paramCorrelation_le_one`, `homological_periodic_mode_eigenvalue` |
| `Papers/arxiv_2307_06537/SpectralSplitting.lean` | Section 2, Section 3.1 | `coarseLinearOp`, `smallLinearOp`, `smallPolyMap`, `IsBiorthogonalEigenbasis.adjoint_eigen`, `eq_h1_tau`, `opmMultiTauParam`, `opmMultiTauParam_eq_sum_mode_integral`, `lemma_foundation_homological_pde_tendsto` |
| `Papers/arxiv_2307_06537/ExplicitFormulas.lean` | Section 3.3, Remark `Rem_smallgap`, Appendix B | `bf_quad_const_forcing_eq_opmQuadParam`, `existsUnique_bf_quad_const_forcing_ode`, `existsUnique_bf_quad_timeDep_ode`, `norm_opmCoeffD_le_of_re_nonneg`, `tendsto_opmCoeffD_atTop`, `tendsto_opmCoeffU_atTop`, `tendsto_opmCoeffV_atTop`, `tendsto_opmLowOrderR_atTop`, `imQuadParam_eq_fmtQuadParam_of_zero_coarse` |
| `Papers/arxiv_2307_06537/LyapunovPerron.lean` | Section 3.2 (`Thm_BF`, `Eq_homoligical`, `Eq_PB_limit`, `Eq_LP_integral`) | `thm_bf_integrableOn_and_tendsto`, `thm_bf_integrableOn_and_tendsto_of_le_two`, `thm_bf_integrableOn_and_tendsto_of_zero_coarse_forcing`, `contDiff_lyapunovPerronIntegral_comp_coarseProj`, `thm_bf_homological_eq`, `thm_bf_homological_eq_within`, `lyapunovPerronIntegralUnforced_eq_sum` |
| `Papers/arxiv_2307_06537/TaylorHomological.lean` | Section 3.2 (Taylor-jet uniqueness) | `isLittleO_sub_taylor_sum_of_contDiffAt`, `iteratedFDeriv_update_eq_snoc`, `fderiv_taylorTerm_eq`, `homog_sum_eq_zero_of_isLittleO`, `homological_multilinear_eq_zero` |
| `Papers/arxiv_2307_06537/InvariantManifold.lean` | Section 3.2 (`Thm_BF` approx.), Remark `Rem_FMT`, Appendix D (`Eq_h2`, `Eq_FMT`) | `thm_bf_invariant_manifold_approx`, `thm_bf_invariant_manifold_approx_of_re_nonneg`, `smallOpInv`, `lyapunovPerronIntegralUnforced_sub_fmt_eq`, `lyapunovPerronIntegralUnforced_sub_fmt_isBigO`, `lyapunovPerronIntegralUnforced_quad_eq_imQuadParam`, `neg_smallOpInv_smallPolyMap_quad_eq_fmtQuadParam`, `witnessNSA_thm_bf_approx` |
| `Papers/arxiv_2307_06537/Models.lean` | Sections 4–5, Appendix D | `cessiRHS_taylor_expansion`, `cessi_exists_three_steady_states`, `cessiPhiInv_left_inv`, `cessiPhiInv_right_inv`, `cessi_reduced_coord_equiv`, `rbCoeffs_at_half`, `rbFullRHS_eq_linear_add_bilinear`, `rb_fluctuation_identity`, `eigenbasis_quad_system_coord`, `opm_reduced_quad_expansion` |
| `Papers/arxiv_2307_06537/CessiOPM.lean` | Sections 4–5 | `cessiLinearCLM`, `cessiG2CLM`, `cessiG3CLM`, `cessi_eigenbasis_system_eq`, `opmTimeDepParam_cessi`, `hasDerivAt_cessiMemory`, `cessiSlowRHS_eq_cessiRHS_fst`, `cessiRHS_drift_split`, `rbConductive_isBiorthogonalEigenbasis` |
| `Papers/arxiv_2307_06537/ModelRealizations.lean` | Non-self-adjoint realizations (Sections 3–5) | `nsaOp_ne_adjoint`, `nsa_lemma_foundation_realization`, `nsa_thm_bf_realization`, `nsa_explicit_formulas_realization`, `cessiReal_ne_adjoint`, `cessiReal_realization`, `rbConductive_ne_adjoint`, `rbConductive_realization` |
| `Papers/arxiv_2307_06537/ErrataWitnesses.lean` | Verified boundary counterexamples (see `## Formalization Notes`) | `witness1_not_integrableOn`, `witness1_forwardSol_norm_tendsto_atTop`, `witness2_not_isLittleO`, `witness3_not_isLittleO`, `witness4_homological_rhs_mismatch`, `witness5_homological_diverges` |

## Formalization Notes

This document records verified mathematical discrepancies found in the compiled LaTeX source
`OPM_transitions_arXiv_v2.tex` (`arXiv:2307.06537v2`, M. D. Chekroun,
H. Liu, and J. C. McWilliams, *Optimal Parameterizing Manifolds for Anticipating Tipping Points
and Higher-order Critical Transitions*). Each item below is accompanied by a compiling
counterexample theorem in `Papers/arxiv_2307_06537/ErrataWitnesses.lean` proved strictly under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), together with the repaired
theorem in `Papers/arxiv_2307_06537/`.

---

### 1. Missing small-scale projector $\Pi_{\mathfrak{s}}$ in the formal limit equation `Eq_homological_NDS`

- **Location**: `OPM_transitions_arXiv_v2.tex`, lines 359–361 (,
  Section 3.1).
- **Published statement**: As $\tau \to \infty$ under bounded $F(t)$ and
  $\operatorname{Re}\sigma(A_{\mathfrak{s}}) < 0$, Eq. `Eq_invariance_NDS` is written as
  reducing to
  $$(\partial_t + \mathcal{L}_A)\Phi(X,t) = G_k(X) + \Pi_{\mathfrak{s}} F(t).$$
- **Note**: In Eq. `Eq_invariance_NDS` (line 335), the nonlinear forcing term is projected
  onto $H_{\mathfrak{s}}$ as $\Pi_{\mathfrak{s}} G_k(X) - e^{\tau A_{\mathfrak{s}}}
  \Pi_{\mathfrak{s}} G_k(e^{-\tau A_{\mathfrak{c}}} X)$. Taking $\tau \to \infty$ therefore
  yields $\Pi_{\mathfrak{s}} G_k(X) + \Pi_{\mathfrak{s}} F(t)$, not $G_k(X) + \Pi_{\mathfrak{s}}
  F(t)$, whenever $G_k(X)$ has a nonzero coarse-scale component $\Pi_{\mathfrak{c}} G_k(X) \neq 0$.
- **Counterexample**: On $\mathbb{C}^2$ with $A = \operatorname{diag}(1, -1)$, $m_c = 1$,
  $G_2(y) = y_0^2 e_0$, and $F = 0$, all standing hypotheses hold
  (`Papers.arxiv_2307_06537.witness4_standing_hypotheses`), and the $\tau \to \infty$ limit of
  $(\partial_t + \mathcal{L}_A)\Phi_\tau(e_0, t)$ equals $\Pi_{\mathfrak{s}} G_2(e_0) = 0 \neq
  e_0 = G_2(e_0)$ (`Papers.arxiv_2307_06537.witness4_homological_rhs_mismatch`).
- **Formalization**: Retain the small-scale projector $\Pi_{\mathfrak{s}}$ on $G_k(X)$; proved in
  `Papers.arxiv_2307_06537.lemma_foundation_homological_pde_tendsto`
  (`Papers/arxiv_2307_06537/SpectralSplitting.lean`).

---

### 2. Divergence of the forced Lyapunov–Perron integral `Eq_h1_withforcing` for $k \ge 3$ and $\Pi_{\mathfrak{c}} F \neq 0$ under `Eq_NR` alone

- **Location**: `OPM_transitions_arXiv_v2.tex`, Theorem `Thm_BF` (lines 397–421), referencing
  `Eq_h1_withforcing`, `Eq_p_soln` (lines 388–394), `Eq_NR` (lines 402–405), and `Eq_PB_limit`
  (line 418).
- **Published statement**: Assuming $F$ is constant, $A$ is diagonalizable with eigenvalues
  ordered by $\operatorname{Re}(\lambda_n) \ge \operatorname{Re}(\lambda_{n+1})$ (line 187),
  $\operatorname{Re}(\lambda_{m_c+1}) < \operatorname{Re}(\lambda_{m_c})$,
  $\operatorname{Re}\sigma(A_{\mathfrak{s}}) < 0$, and the degree-$k$ non-resonance condition
  `Eq_NR`:
  $$G^n_{j_1 \cdots j_k} \neq 0 \implies \operatorname{Re}\!\left(\lambda_n - \sum_{p=1}^k
  \lambda_{j_p}\right) < 0,$$
  Theorem `Thm_BF` asserts that $\mathfrak{J}_F(X) = \int_{-\infty}^0 e^{-s A_{\mathfrak{s}}}
  (\Pi_{\mathfrak{s}} G_k(p(s)) + \Pi_{\mathfrak{s}} F)\,\mathrm{d}s$ is well defined and equals
  $\lim_{\tau \to \infty} q_{X,\tau}(0)$.
- **Note**: When $\Pi_{\mathfrak{c}} F \neq 0$, each coarse coordinate $p_j(s)$ in
  `Eq_p_soln` contains a constant shift (for $\lambda_j \neq 0$) or a linear term in $s$ (for
  $\lambda_j = 0$) in addition to the exponential $e^{s \lambda_j}$. Expanding $G_k(p(s))$
  produces exponentials $e^{s(\sum_{p \in S} \lambda_{j_p} - \lambda_n)}$ for every *proper
  subset* $S \subsetneq \{1,\dots,k\}$ of factors as well as $S = \{1,\dots,k\}$. For $k \le 2$,
  every proper subset has $|S| \le 1$, so small-scale stability ($\operatorname{Re}(\lambda_n) < 0$)
  and eigenvalue separation ($\operatorname{Re}(\lambda_n) < \operatorname{Re}(\lambda_j)$) already
  force $\operatorname{Re}(\sum_{p \in S} \lambda_{j_p} - \lambda_n) > 0$. For $k \ge 3$ and
  $\Pi_{\mathfrak{c}} F \neq 0$, however, a subset $S$ of size $2$ with negative coarse
  eigenvalues can satisfy $\operatorname{Re}(\sum_{p \in S} \lambda_{j_p} - \lambda_n) < 0$ even
  while the full sum satisfies `Eq_NR`, causing the improper integral to diverge.
- **Counterexample**: On $\mathbb{C}^3$ with $A = \operatorname{diag}(5, -2, -3)$, $m_c = 2$,
  symmetric cubic nonlinearity $G_3(y) = y_0 y_1^2 e_2$, constant forcing $F = e_0$, and
  $X = e_1 \in H_{\mathfrak{c}}$, all standing hypotheses including `Eq_NR` hold
  ($\lambda_2 - (\lambda_0 + 2\lambda_1) = -3 - 1 = -4 < 0$,
  `Papers.arxiv_2307_06537.witness1_standing_hypotheses`), yet the subset $S = \{1, 2\}$ gives
  exponent $\lambda_1 + \lambda_1 - \lambda_2 = -4 - (-3) = -1 < 0$. Consequently the integrand is
  not integrable on $(-\infty, 0]$ (`Papers.arxiv_2307_06537.witness1_not_integrableOn`) and
  $\|q_{X,\tau}(0)\| \to +\infty$ as $\tau \to \infty$
  (`Papers.arxiv_2307_06537.witness1_forwardSol_norm_tendsto_atTop`).
- **Formalization**: Require subset non-resonance (`Papers.arxiv_2307_06537.SatisfiesSubsetNonResonance`),
  i.e., $\operatorname{Re}(\lambda_n - \sum_{p \in S} \lambda_{j_p}) < 0$ for every subset
  $S \subseteq \{1,\dots,k\}$ whenever $G^n_{j_1\cdots j_k} \neq 0$. This condition holds
  automatically whenever $k \le 2$ (`Papers.arxiv_2307_06537.satisfiesSubsetNonResonance_of_le_two`),
  or whenever all coarse eigenvalues have $\operatorname{Re}(\lambda_j) \ge 0$
  (`Papers.arxiv_2307_06537.satisfiesSubsetNonResonance_of_re_nonneg`), and is unnecessary when
  $\Pi_{\mathfrak{c}} F = 0$. All three cases are proved in
  `Papers.arxiv_2307_06537.thm_bf_integrableOn_and_tendsto`,
  `Papers.arxiv_2307_06537.thm_bf_integrableOn_and_tendsto_of_le_two`, and
  `Papers.arxiv_2307_06537.thm_bf_integrableOn_and_tendsto_of_zero_coarse_forcing`
  (`Papers/arxiv_2307_06537/LyapunovPerron.lean`).

---

### 3. Invariant manifold leading-order approximation $\|\mathfrak{J}_F(X) - h(X)\| = o(\|X\|^k)$ fails when $F \neq 0$

- **Location**: `OPM_transitions_arXiv_v2.tex`, Theorem `Thm_BF` (lines 412–415).
- **Published statement**: Under the assumptions of Theorem `Thm_BF` (allowing general constant
  forcing $F$), the forced Lyapunov–Perron integral $\mathfrak{J}_F$ is claimed to satisfy
  $$\|\mathfrak{J}_F(X) - h(X)\|_{H_{\mathfrak{s}}} = o(\|X\|_{H_{\mathfrak{c}}}^k), \qquad
  X \in H_{\mathfrak{c}}.$$
- **Note**: When $\Pi_{\mathfrak{s}} F \neq 0$, evaluating at $X = 0$ gives
  $\mathfrak{J}_F(0) = -A_{\mathfrak{s}}^{-1} \Pi_{\mathfrak{s}} F$ (plus higher-order terms if
  $\Pi_{\mathfrak{c}} F \neq 0$), which only solves the *linearized* equilibrium equation
  $-A_{\mathfrak{s}} \psi(0) = \Pi_{\mathfrak{s}} F$. In contrast, an invariant manifold $h_0$ of
  the unforced system satisfies $h_0(0) = 0 \neq \mathfrak{J}_F(0)$, while an invariant manifold
  $h_{\mathrm{eq}}$ of the forced system satisfies the *nonlinear* equilibrium equation
  $A_{\mathfrak{s}} h_{\mathrm{eq}}(0) + \Pi_{\mathfrak{s}} G(h_{\mathrm{eq}}(0)) +
  \Pi_{\mathfrak{s}} F = 0$, which differs from $-A_{\mathfrak{s}}^{-1} \Pi_{\mathfrak{s}} F$
  at $X = 0$ by a nonzero constant whenever $\Pi_{\mathfrak{s}} G(h_{\mathrm{eq}}(0)) \neq 0$.
  Hence $\|\mathfrak{J}_F(X) - h(X)\|$ does not even vanish as $X \to 0$, let alone decay as
  $o(\|X\|^k)$.
- **Counterexample**: On $\mathbb{C}^2$ with $A = \operatorname{diag}(1, -1)$, $m_c = 1$,
  symmetric quadratic $G_2(y) = y_1^2 e_1$, and constant forcing $F = \frac{3}{16} e_1$
  ($\Pi_{\mathfrak{c}} F = 0$, `Papers.arxiv_2307_06537.witness2_standing_hypotheses`), we have
  $\mathfrak{J}_F(X) = \frac{3}{16} e_1$ identically on $H_{\mathfrak{c}}$
  (`Papers.arxiv_2307_06537.witness2_lyapunovPerronIntegral_eq`). Both the forced-equilibrium
  invariant manifold $h_{\mathrm{eq}}(X) = \frac{1}{4} e_1$ (since $-\frac{1}{4} + (\frac{1}{4})^2
  + \frac{3}{16} = 0$) and the unforced invariant manifold $h_0(X) = 0$ are $C^\infty$ invariant
  manifolds (`Papers.arxiv_2307_06537.witness2_manifolds_properties`), yet
  $\|\mathfrak{J}_F(X) - h(X)\| \neq o(\|X\|^2)$ as $X \to 0$ in $H_{\mathfrak{c}}$ for both
  (`Papers.arxiv_2307_06537.witness2_not_isLittleO`).
- **Formalization**: Restrict the leading-order local invariant-manifold approximation around the origin
  $0$ to the unforced case $F = 0$ (where $0$ is an equilibrium, $h(0) = 0$, $Dh(0) = 0$); proved
  in `Papers.arxiv_2307_06537.thm_bf_invariant_manifold_approx`
  (`Papers/arxiv_2307_06537/InvariantManifold.lean`).

---

### 4. Non-uniqueness of the degree-$k$ Taylor jet of $h(X)$ when $F = 0$ under sparse non-resonance `Eq_NR` alone

- **Location**: `OPM_transitions_arXiv_v2.tex`, Theorem `Thm_BF` (lines 401–415).
- **Published statement**: Condition `Eq_NR` only imposes
  $\operatorname{Re}(\lambda_n - \sum_{p=1}^k \lambda_{j_p}) < 0$ for tuples $(j_1,\dots,j_k)$
  with nonzero interaction coefficient $G^n_{j_1 \cdots j_k} \neq 0$, and places no non-resonance
  condition on tuples where $G^n_{j_1 \cdots j_k} = 0$ or on lower homogeneous degrees
  $2 \le m < k$ (degree $m = 1$ is already fixed by tangency $Dh(0) = 0$ and spectral separation
  $\operatorname{Re}(\lambda_n) < \operatorname{Re}(\lambda_j)$).
- **Note**: Even for $F = 0$ and $G = G_k$, if there exists a resonant tuple with
  $G^n_{j_1 \cdots j_k} = 0$ and $\sum_{p=1}^k \lambda_{j_p} - \lambda_n = 0$, then the
  corresponding monomial lies in the kernel of the homological operator $\mathcal{L}_A$ and can be
  added to $\mathfrak{J}_0(X)$ to produce a smooth invariant manifold $h(X)$ tangent to
  $H_{\mathfrak{c}}$ at $0$ whose degree-$k$ jet differs from $\mathfrak{J}_0(X)$.
- **Counterexample**: On $\mathbb{C}^3$ with $A = \operatorname{diag}(-1, -2, -3)$, $m_c = 2$,
  symmetric quadratic $G_2(y) = y_0^2 e_2$, and $F = 0$, all standing hypotheses including `Eq_NR`
  hold ($\lambda_2 - 2\lambda_0 = -1 < 0$, while $G^2_{0,1} = G^2_{1,0} = G^2_{1,1} = 0$,
  `Papers.arxiv_2307_06537.witness3_standing_hypotheses`). Yet the holomorphic map
  $h(X) = (X_0^2 + X_0 X_1) e_2$ satisfies $h(0) = 0$, $Dh(0) = 0$, and the exact invariance PDE
  everywhere on $H_{\mathfrak{c}}$ because $\lambda_0 + \lambda_1 - \lambda_2 = -1 - 2 + 3 = 0$
  (`Papers.arxiv_2307_06537.witness3_manifold_invariant`), while
  $\mathfrak{J}_0(t(e_0 + e_1)) = t^2 e_2$ and $h(t(e_0 + e_1)) = 2 t^2 e_2$
  (`Papers.arxiv_2307_06537.witness3_lyapunovPerronIntegralUnforced_ray`), disproving
  $\|\mathfrak{J}_0(X) - h(X)\| = o(\|X\|^2)$ (`Papers.arxiv_2307_06537.witness3_not_isLittleO`).
- **Formalization**: Impose full non-resonance (`Papers.arxiv_2307_06537.SatisfiesFullNonResonance`),
  i.e., $\sum_{p=1}^m \lambda_{j_p} - \lambda_n \neq 0$ for all degrees $2 \le m \le k$ and all
  coarse tuples $(j_1,\dots,j_m) \in \{1,\dots,m_c\}^m$, $n \ge m_c + 1$ (which holds automatically
  whenever $\operatorname{Re}(\lambda_j) \ge 0$ for all coarse modes and
  $\operatorname{Re}(\lambda_n) < 0$ for all small modes). Both the general full-non-resonance
  theorem and the $\operatorname{Re}(\lambda_j) \ge 0$ corollary are proved in
  `Papers.arxiv_2307_06537.thm_bf_invariant_manifold_approx` and
  `Papers.arxiv_2307_06537.thm_bf_invariant_manifold_approx_of_re_nonneg`
  (`Papers/arxiv_2307_06537/InvariantManifold.lean`).

---

### 5. Missing non-resonance requirement in the $\tau \to \infty$ homological PDE limit `Eq_homological_NDS`

- **Location**: `OPM_transitions_arXiv_v2.tex`, lines 354–361 (,
  Section 3.1).
- **Published statement**: Assuming only bounded $F(t)$ (with $\Pi_{\mathfrak{c}} F = 0$ from
  Lemma `Lemma_foundation`) and $\operatorname{Re}\sigma(A_{\mathfrak{s}}) < 0$, Eq.
  `Eq_invariance_NDS` is stated to reduce in the formal limit $\tau \to \infty$ to
  `Eq_homological_NDS`.
- **Note**: In Eq. `Eq_invariance_NDS` (line 335), the nonlinear boundary term is
  $e^{\tau A_{\mathfrak{s}}} \Pi_{\mathfrak{s}} G_k(e^{-\tau A_{\mathfrak{c}}} X)$.
  While $\operatorname{Re}\sigma(A_{\mathfrak{s}}) < 0$ suffices to damp the forcing boundary
  term $e^{\tau A_{\mathfrak{s}}} \Pi_{\mathfrak{s}} F(t - \tau)$, when coarse modes have
  negative real parts $\operatorname{Re}(\lambda_j) < 0$, the backward factor
  $e^{-\tau A_{\mathfrak{c}}} X$ grows exponentially in $\tau$ and produces modes
  $e^{\tau(\lambda_n - \sum_{p=1}^k \lambda_{j_p})}$ whenever $G^n_{j_1\cdots j_k} \neq 0$.
  Without the non-resonance condition `Eq_NR`
  ($\operatorname{Re}(\lambda_n - \sum_{p=1}^k \lambda_{j_p}) < 0$), this boundary term and
  $(\partial_t + \mathcal{L}_A)\Phi_\tau(X, t)$ can diverge as $\tau \to \infty$ even when
  $\Pi_{\mathfrak{s}} G_k(X) = G_k(X)$.
- **Counterexample**: On $\mathbb{C}^2$ with $A = \operatorname{diag}(-2, -3)$, $m_c = 1$,
  symmetric quadratic $G_2(y) = y_0^2 e_1$, $F = 0$, and $X = e_0 \in H_{\mathfrak{c}}$, all
  standing assumptions of `Eq_homological_NDS` hold and
  $\Pi_{\mathfrak{s}} G_2(e_0) = G_2(e_0) = e_1 \neq 0$
  (`Papers.arxiv_2307_06537.witness5_standing_hypotheses`), yet
  $e^{\tau A_{\mathfrak{s}}} \Pi_{\mathfrak{s}} G_2(e^{-\tau A_{\mathfrak{c}}} e_0) = e^\tau
  e_1$, so both the boundary term and $(\partial_t + \mathcal{L}_A)\Phi_\tau(e_0, t)$ diverge
  and fail to converge to any limit as $\tau \to \infty$
  (`Papers.arxiv_2307_06537.witness5_homological_diverges`).
- **Formalization**: Require `SatisfiesNonResonance` alongside small-scale stability
  $\operatorname{Re}\sigma(A_{\mathfrak{s}}) < 0$ in addition to retaining $\Pi_{\mathfrak{s}}$
  on $G_k(X)$; proved in
  `Papers.arxiv_2307_06537.lemma_foundation_homological_pde_tendsto`
  (`Papers/arxiv_2307_06537/SpectralSplitting.lean`).

## Source & Attribution

- **Title**: *Optimal Parameterizing Manifolds for Anticipating Tipping Points and Higher-order Critical Transitions*
- **Author(s)**: Mickaël D. Chekroun, Honghu Liu, James C. McWilliams
- **Copyright**: Copyright © 2023 Mickaël D. Chekroun, Honghu Liu, James C. McWilliams (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.06537 (`arXiv:2307.06537v2`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
