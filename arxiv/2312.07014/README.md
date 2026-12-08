# Swarmalators on a Ring with Uncorrelated Pinning (`arXiv:2312.07014v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Gourab Kumar Sar, Kevin O'Keeffe, and Dibakar Ghosh, *"Swarmalators on a
ring with uncorrelated pinning"*, `arXiv:2312.07014v1` (*Chaos* 33, 111103 (2023), DOI
`10.1063/5.0177024`), compiled against `revision-clean.tex`.

## Formalization Notes

This note documents source discrepancies found in the compiled LaTeX source
`revision-clean.tex` (`arXiv:2312.07014v1`, Gourab Kumar Sar,
Kevin O'Keeffe, Dibakar Ghosh, *"Swarmalators on a ring with uncorrelated pinning"*, *Chaos* 33,
111103 (2023)) during formalization in Lean 4. Every discrepancy below is formalized with a
compiling counterexample or refutation theorem strictly under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2312_07014`, alongside the
amended formulation and downstream theorems.

1. **Strict inequalities `0 < R_x, R_\theta < 1` on pinning order parameters
   (`revision-clean.tex:156`, `arXiv:2312.07014v1`)**
   - *Source statement*: Immediately after defining $Z_x = R_x e^{i\Psi_x}$ and
     $Z_\theta = R_\theta e^{i\Psi_\theta}$ in Eqs. `(4)`--`(5)` (`\eqref{order-par2}`,
     `\eqref{order-par3}`), the text writes *"By definition, $0 < R_x, R_\theta < 1$."*
   - *Discrepancy*: By definition $R_x = \left|\frac{1}{N} \sum_j e^{i(x_j - \alpha_j)}\right|$
     satisfies the non-strict bounds $0 \le R_x, R_\theta \le 1$, and both endpoints are attained
     (indeed, the paper itself states $(R_x, R_\theta) = (1, 1)$ for the pinned async state at
     `revision-clean.tex:180`).
   - *Formalization*: Strict universal inequalities have counterexamples formalized in
     `Papers.arxiv_2312_07014.not_forall_pinOrderX_strict_bounds`,
     `Papers.arxiv_2312_07014.not_forall_pinOrderTheta_strict_bounds`,
     `Papers.arxiv_2312_07014.not_forall_zero_lt_pinOrderX`, and
     `Papers.arxiv_2312_07014.not_forall_pinOrderX_lt_one` (via $N = 2$ witnesses
     `pinOrderX_two_pinned`, `pinOrderX_two_antipodal`, `pinOrderTheta_two_pinned`, and
     `pinOrderTheta_two_antipodal`), while the sharp bounds $0 \le R_x, R_\theta \le 1$ are proved
     in `pinOrderX_nonneg`, `pinOrderX_le_one`, `pinOrderTheta_nonneg`, and `pinOrderTheta_le_one`.

2. **Constant-phase degeneracy in the phase-wave characterization
   (`revision-clean.tex:151,182`, `arXiv:2312.07014v1`)**
   - *Source statement*: The prose states that $x_i = -\theta_i + C$ yields $(S_+, S_-) = (1, 0)$
     and $x_i = \theta_i + C$ yields $(S_+, S_-) = (0, 1)$, noting *"Otherwise $S_\pm < 1$."*
   - *Discrepancy*: When $\theta_i$ is constant (for example $\theta_i = 0$), $x_i = -\theta_i + C$
     reduces to the synchronized configuration $x_i = C$, giving $(S_+, S_-) = (1, 1)$ rather than
     $(1, 0)$ or $S_- < 1$.
   - *Formalization*: The constant-phase counterexample is proved in
     `Papers.arxiv_2312_07014.finite_phaseWave_const_theta_counterexample`, while genuine
     non-constant phase-wave configurations achieving $(1, 0)$ and $(0, 1)$ are exhibited in
     `Papers.arxiv_2312_07014.finite_antiPhaseWave_witness` and
     `Papers.arxiv_2312_07014.finite_inPhaseWave_witness`.

3. **Typographical left-hand side in Eq. `(12)`
   (`revision-clean.tex:225`, `\eqref{fpt}`, `arXiv:2312.07014v1`)**
   - *Source statement*: Eq. `(12)` prints $x_\alpha = \Gamma(\alpha) + \sin^{-1}(E)$ right
     after Eq. `(11)` ($x_\alpha = \alpha + \sin^{-1}(E)$, `revision-clean.tex:224`).
   - *Discrepancy*: Eq. `(12)` intends $\theta_\alpha = \Gamma(\alpha) + \sin^{-1}(E)$, matching
     both the continuum phase velocity Eq. `(9)` (`revision-clean.tex:214`) and the perturbed
     ansatz Eq. `(15)` (`revision-clean.tex:235`). Taken literally, Eq. `(12)` contradicts
     Eq. `(11)` whenever $\Gamma(\alpha) \neq \alpha$, while setting $\theta_\alpha = x_\alpha$
     fails to solve Eq. `(9)` when $\Gamma(\alpha) \neq \alpha$.
   - *Formalization*: Refuted in `Papers.arxiv_2312_07014.eq12_literal_contradicts_eq11`,
     `Papers.arxiv_2312_07014.eq12_literal_contradicts_eq11_linearPin` ($r \neq 2$), and
     `Papers.arxiv_2312_07014.eq12_literal_theta_eq_x_not_fixedPoint`; repaired via
     `asyncFixedTheta` and proved to satisfy the continuum fixed-point equations in
     `contXVel_asyncFixed_linearPin` and `contThetaVel_asyncFixed_linearPin`.

4. **Factor-of-2 coupling coefficient in the continuum potential Eq. `(13)`
   (`revision-clean.tex:229`, `\eqref{pot}`, `arXiv:2312.07014v1`)**
   - *Source statement*: Eq. `(13)` defines the potential with coupling coefficient $-K/(2\pi)$,
     whereas Eq. `(16)` (`\eqref{pot2}`, `revision-clean.tex:240`) substitutes the async ansatz
     and writes $-K/(4\pi)$.
   - *Discrepancy*: The gradient-flow relations $\delta P / \delta x_\alpha = -\dot{x}_\alpha$ and
     $\delta P / \delta \theta_\alpha = -\dot{\theta}_\alpha$ for Eqs. `(8)`--`(9)` require
     $-K/(4\pi)$ (since the symmetric double integral differentiates both the $\beta$ and $\alpha$
     arguments, producing an extra factor of $2$). With the literal $-K/(2\pi)$ factor, Eq. `(13)`
     disagrees with Eq. `(16)`, fails to satisfy gradient flow whenever $K \neq 0$, and shifts the
     predicted critical coupling at $E = 0$ from $K_c = 2$ to $K_c = 1$.
   - *Formalization*: Refuted in
     `Papers.arxiv_2312_07014.swarmalatorPotentialLiteral_not_gradient_flow` and
     `Papers.arxiv_2312_07014.secondVariationLiteral_unstable_inside_stable_regime` (at $E = 0$,
     $K = 3/2$ inside the stable regime); repaired in `swarmalatorPotential` with exact gradient
     flow proved in `swarmalatorPotential_hasDerivAt`, Eq. `(16)` proved in
     `perturbedPot_eq_pot2`, and Eq. `(18)` proved in `perturbedPot_hasSecondDeriv` and
     `perturbedPot2_hasSecondDeriv`.

5. **Omitted $r \neq 0$ hypothesis in Eq. `(19)`
   (`revision-clean.tex:254-258`, `\eqref{eq43}`, `arXiv:2312.07014v1`)**
   - *Source statement*: Eq. `(19)` states for $r \in \mathbb{Z}$ (`revision-clean.tex:253`) that
     $\int_0^{2\pi}\int_0^{2\pi} (\eta_\beta - \eta_\alpha)^2 \cos(r\beta - r\alpha)\,d\alpha\,d\beta
     = -2 \int_0^{2\pi}\int_0^{2\pi} \eta_\beta \eta_\alpha \cos(r\beta - r\alpha)\,d\alpha\,d\beta$.
   - *Discrepancy*: When $r = 0$, $\cos(0) = 1$ and the diagonal terms
     $\int_0^{2\pi}\int_0^{2\pi} (\eta_\beta^2 + \eta_\alpha^2)\,d\alpha\,d\beta =
     4\pi \int_0^{2\pi} \eta_\alpha^2\,d\alpha$ do not vanish unless $\eta = 0$ a.e.
   - *Formalization*: Counterexample at $r = 0$, $\eta(\alpha) = \cos\alpha$ (where LHS $= 4\pi^2$
     and RHS $= 0$) proved in `Papers.arxiv_2312_07014.eq19_false_at_zero`; amended theorem
     under $r \neq 0$ proved in `Papers.arxiv_2312_07014.integral_diff_sq_mul_cos_linearPin`.

6. **Omitted $1/(4\pi^2)$ factor in the intermediate step of Eq. `(23)`
   (`revision-clean.tex:283`, `\eqref{eq49}`, `arXiv:2312.07014v1`)**
   - *Source statement*: Eq. `(23)` writes
     $|\hat{\eta}_\alpha(-r)|^2 = \left|\frac{1}{2\pi}\int_0^{2\pi} \eta_\alpha e^{ir\alpha}\,d\alpha\right|^2
     = \left[\int_0^{2\pi} \eta_\alpha \cos(r\alpha)\,d\alpha\right]^2 +
     \left[\int_0^{2\pi} \eta_\alpha \sin(r\alpha)\,d\alpha\right]^2 = (\eta_\alpha \cdot \mu_\alpha)^2 +
     (\eta_\alpha \cdot \nu_\alpha)^2 = (p^2 + q^2)/2$.
   - *Discrepancy*: The middle square-bracket expression drops the $(1/(2\pi))^2 = 1/(4\pi^2)$
     normalization carried by the preceding and following expressions.
   - *Formalization*: Counterexample at $r = 1$, $\eta(\alpha) = \cos\alpha$ ($1/4 \neq \pi^2$)
     proved in `Papers.arxiv_2312_07014.eq23_middle_step_false`; the corrected chain of
     equalities is proved in `Papers.arxiv_2312_07014.contFourierCoeff_norm_sq_eq_half_pq`.

7. **Asymmetric condition $E < 1$ vs. $|E| \le 1$ for async fixed-point existence
   (`revision-clean.tex:327`, `arXiv:2312.07014v1`)**
   - *Source statement*: Section 4 writes *"Looking at the fixed points given by Eqs. (11)-(12),
     we can say that they exist when $E < 1$."*
   - *Discrepancy*: Real fixed points $x_\alpha = \alpha + \arcsin E$,
     $\theta_\alpha = \Gamma(\alpha) + \arcsin E$ solving $E + \sin(-\arcsin E) = 0$ exist on the
     closed symmetric interval $|E| \le 1$, including both boundaries $E = \pm 1$, and fail to
     exist for $E < -1$ (even though $E < 1$).
   - *Formalization*: Exact domain characterization $|E| \le 1 \leftrightarrow \exists \delta,\,
     E + \sin(-\delta) = 0$ is proved in
     `Papers.arxiv_2312_07014.abs_le_one_iff_exists_pin_eq_zero`, stationary witnesses at $E = 1$
     and $E = -1$ are proved in `contXVel_asyncFixed_one_witness` and
     `contXVel_asyncFixed_neg_one_witness`, and non-existence at $E = -2$ is proved in
     `Papers.arxiv_2312_07014.not_exists_async_stationary_neg_two`.

## Source & Attribution

- **Title**: *Swarmalators on a ring with uncorrelated pinning*
- **Author(s)**: Gourab Kumar Sar, Kevin O'Keeffe, Dibakar Ghosh
- **Copyright**: Copyright © 2023 Gourab Kumar Sar, Kevin O'Keeffe, Dibakar Ghosh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.07014 (`arXiv:2312.07014v1`); DOI: https://doi.org/10.1063/5.0177024; Chaos 33, 111103 (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization is complete for all analytical definitions, theorems, calculations, and formalization notes
repairs in `revision-clean.tex` (`arXiv:2312.07014v1`), proved
strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero
`sorry`s and zero extra axioms (`megatheorem`s). All declarations reside in
`namespace Papers.arxiv_2312_07014`.

- **Analytical coverage**: Finite-$N$ ODEs Eqs. `(1)`--`(2)`, $2\pi$-periodicity and Lipschitz
  well-posedness, $b = 1$ time rescaling, order parameters Eqs. `(3)`--`(5)` (`S_\pm`, `R_x`,
  `R_\theta`) on canonical `Dynamics.kuramotoMeanField` / `Dynamics.kuramotoOrderParam`,
  order-parameter reformulations Eqs. `(6)`--`(7)`, finite-$N$ collective-state witnesses,
  $E = 0$ phase-reflection symmetry and $E \neq 0$ symmetry breaking, mean-velocity lower bounds
  (`|E| > |b|`), continuum $N \to \infty$ ODEs and order parameters Eqs. `(8)`--`(10)`, async fixed
  points Eqs. `(11)`--`(12)` and $|E| \le 1$ domain, continuum gradient-flow potential Eqs. `(13)`
  and `(16)`, second variation Eq. `(18)` (both single-component `secondVariation` and
  two-component `secondVariationFull`), linear-pinning reduction Eq. `(19)`, Fourier separation and
  orthogonal decomposition in `AddCircle.haarAddCircle` $L^2(\mathbb{S}^1)$ Eqs. `(20)`--`(23)`,
  diagonalization Eq. `(24)`, and exact stability boundary $E_c(K) = \sqrt{1 - K^2 / 4}$
  ($K_c = 2$ at $E = 0$, $|E| < 1$ for $K \le 0$) in Eq. `(25)`.
- **Notation disambiguation (Eq. `(17)`)**: `revision-clean.tex:245` reuses the symbol $\Gamma(\eta)$
  for the second variation (written $\Omega(\eta)$ at line 249) and abbreviates $P(x_\alpha(\epsilon),
  \theta_\alpha(\epsilon))$ as $P(x_\alpha(\epsilon))$. The formalization uses distinct
  identifiers `perturbedPot`, `perturbedPot2`, `secondVariation`, and `secondVariationFull`.
- **Formalization notes repaired (`## Formalization Notes`)**: Seven source discrepancies in `revision-clean.tex` have
  explicit compiling counterexamples and amended formulations in `## Formalization Notes`.
- **Empirical / numerical simulation content**: Time-integrated trajectories, Monte Carlo ensemble
  averages, bifurcation mesh diagrams, and hysteretic transition plots in Sections 3.1, 3.2, and
  4 (Figs. 1--5) are numerical simulation experiments outside formal theorem scope; the analytical
  quantities illustrated in those figures (`E_c(K)`, `K_c = 2`, `|E| ≤ 1`, and `⟨V⟩ > 0`) are
  formally proved.

## Module Architecture

| File | Paper Scope | Key Declarations |
|:--- |:--- |:--- |
| [Papers/arxiv_2312_07014/](Papers/arxiv_2312_07014/) | Public root module | Re-exports all eight formalization leaves |
| [FiniteEnsemble.lean](Papers/arxiv_2312_07014/FiniteEnsemble.lean) | Sec. 2, Eqs. `(1)`--`(7)` | `swarmalatorXVel`, `swarmalatorThetaVel`, `IsSwarmalatorSolution`, `lipschitzWith_swarmalatorField`, `orderParamPlus`/`Minus`, `pinOrderX`/`Theta`, `swarmalatorXVel_eq_polar`, `not_forall_pinOrderX_strict_bounds` |
| [CollectiveStates.lean](Papers/arxiv_2312_07014/CollectiveStates.lean) | Secs. 2--4 collective states & symmetries | `isSwarmalatorSolution_timeRescale`, `finite_antiPhaseWave_witness`, `finite_inPhaseWave_witness`, `finite_mixed_state_witness`, `finite_unpinned_async_witness`, `isSwarmalatorSolution_neg_theta`, `reflection_symmetry_breaking_witness`, `meanVelocity`, `not_stationary_of_abs_lt` |
| [ContinuumModel.lean](Papers/arxiv_2312_07014/ContinuumModel.lean) | Sec. 3.1, Eqs. `(8)`--`(10)` | `contOrderMeanPlus`/`Minus`, `contOrderParamPlus`/`Minus`, `contXVel`, `contThetaVel`, `contXVel_eq_complex`, `contThetaVel_eq_complex`, `contXVel_eq_polar`, `contThetaVel_eq_polar`, dominated-differentiation lemmas |
| [AsyncFixed.lean](Papers/arxiv_2312_07014/AsyncFixed.lean) | Secs. 3.1 & 4, Eqs. `(11)`--`(12)` | `asyncFixedX`, `asyncFixedTheta`, `contOrderParamPlus_asyncFixed_linearPin`, `contOrderParamMinus_asyncFixed_linearPin`, `contXVel_asyncFixed_linearPin`, `contThetaVel_asyncFixed_linearPin`, `abs_le_one_iff_exists_pin_eq_zero`, `eq12_literal_contradicts_eq11_linearPin`, `not_exists_async_stationary_neg_two` |
| [ContinuumPotential.lean](Papers/arxiv_2312_07014/ContinuumPotential.lean) | Sec. 3.1, Eqs. `(13)`--`(16)` | `swarmalatorPotential`, `swarmalatorPotentialLiteral`, `perturbedPot`, `perturbedPot2`, `swarmalatorPotential_hasDerivAt`, `swarmalatorPotentialLiteral_not_gradient_flow`, `perturbedPot_eq_pot2`, `perturbedPot_hasDerivAt_zero_of_linearPin` |
| [SecondVariation.lean](Papers/arxiv_2312_07014/SecondVariation.lean) | Sec. 3.1, Eqs. `(17)`--`(18)` | `secondVariation`, `secondVariationFull`, `secondVariationLiteral`, `perturbedPot2_hasSecondDeriv`, `perturbedPot_hasSecondDeriv`, `secondVariationFull_linearPin`, `secondVariationFull_linearPin_int` |
| [CircleFourier.lean](Papers/arxiv_2312_07014/CircleFourier.lean) | Sec. 3.1, Eqs. `(20)`--`(23)` | `CircleL2`, `cosModeL2`, `sinModeL2`, `constOneL2`, `toCircleL2`, `contFourierCoeff`, `integral_mul_cos_sub_eq_fourier`, `modeCoordP`, `modeCoordQ`, `modePerp`, `circleL2_orthogonal_decomp`, `circleL2_norm_sq_decomp`, `contFourierCoeff_norm_sq_eq_half_pq`, `eq23_middle_step_false` |
| [LinearStability.lean](Papers/arxiv_2312_07014/LinearStability.lean) | Secs. 3.1 & 4, Eqs. `(19)`, `(24)`--`(25)` | `integral_diff_sq_mul_cos_linearPin`, `eq19_false_at_zero`, `secondVariationL2`, `secondVariation_linearPin_eq_diag`, `criticalDriving`, `secondVariationL2_pos_iff`, `secondVariation_linearPin_pos_iff`, `secondVariationFull_linearPin_pos_iff`, `stability_boundary_iff_criticalDriving`, `stability_boundary_nonpos_coupling`, `stability_boundary_at_zero_driving`, `secondVariationLiteral_unstable_inside_stable_regime`, `pinned_async_stability_joint_witness` |

## Verification

Verified on a frozen commit with standard Lean axioms only:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2312_07014'
lake exe axioms --module 'Papers.arxiv_2312_07014'
```
