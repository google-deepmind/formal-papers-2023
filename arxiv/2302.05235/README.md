# Multiple-Relaxation Runge Kutta Methods for Conservative Dynamical Systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2302.05235` (*Multiple-Relaxation Runge Kutta Methods for Conservative Dynamical Systems* by Abhijit Biswas and David I. Ketcheson).

## Formalization Notes

The notes below record mathematical and typographical discrepancies observed in the compiled TeX source `body.tex` (`arXiv:2302.05235`) during formalization in Lean 4, together with compiling counterexamples and amended statements in `Papers/arxiv_2302_05235/`.

### 1. Rank-1 Collapse of Embedded-RK Gradient–Direction Matrices for $\ell \ge 2$ (`body.tex:152, 172`)

- **Source statement**: Sections 3–4 define search directions from $\ell \ge 2$ embedded Runge–Kutta weight vectors $d_k^n = \sum_{j=1}^s b_j^k f(t_n + c_j \Delta t, g_j)$ (, `body.tex:152`) and then assume $\nabla G(u^{n+1}) \cdot D_n = B(u^n)\Delta t + \mathcal{O}(\Delta t^2)$ with nonsingular $B(u^n)$ (, `body.tex:172`).
- **Counterexample (`mrrkGradDir_det_eq_zero_of_two_le` in [`Obstructions.lean`](Papers/arxiv_2302_05235/Obstructions.lean))**: Whenever `d` is formed from embedded RK directions sharing a single node-consistent tableau and order-1 baseline (`T.mrrkDirection`), all columns satisfy $\Delta t^{-1} DG(u^{n+1}) d_i^n \to (\alpha_i - \beta_i) D^2 G(u^n)(f_0, f_0)$ as $\Delta t \to 0$ (where $\alpha_i = \sum_j b_{ij}$ and $\beta_i = \sum_j b_{ij} c_j$). Hence $B$ has rank at most $1$ (`Matrix.vecMulVec`), forcing `B.det = 0` for every $\ell \ge 2$.
- **Formalization**: [`existsUnique_mrrk_conservation_of_isUnit_det`](Papers/arxiv_2302_05235/Existence.lean) and [`mrrk_existence_conservation_accuracy`](Papers/arxiv_2302_05235/Convergence.lean) state existence, local uniqueness on `Metric.closedBall 0 r`, conservation, and order-$p$ accuracy for general base updates `uNext : ℝ → Euc m` and increment directions `d : ℝ → Fin ℓ → Euc m` satisfying `Δt • d Δt i = Δt • u'(t₀ + Δt) + O(Δt²)` and `mrrkGradDirMatrix (fderiv ℝ G (uNext Δt)) (d Δt) = Δt • B + O(Δt²)` with `IsUnit B.det`. For $\ell = 2$, [`existsUnique_mrrk_conservation_of_isUnit_det`](Papers/arxiv_2302_05235/Existence.lean) is inhabited using stage-difference directions `twoFreqOscillatorDir` (`twoFreqOscillator_joint_witness` in [`Obstructions.lean`](Papers/arxiv_2302_05235/Obstructions.lean), $\det B_2 = 3/2$), and the full combined theorem [`mrrk_existence_conservation_accuracy`](Papers/arxiv_2302_05235/Convergence.lean) (with order-$4$ conservation and shifted-time accuracy) is inhabited by `twoFreqOscillatorPerturbedDir` (`twoFreqOscillator_existence_conservation_accuracy` in [`AccuracyWitnesses.lean`](Papers/arxiv_2302_05235/AccuracyWitnesses.lean), $\det B = 1/2$).

### 2. Spurious Root $\vec{\gamma} = -\vec{e}_1$ Refuting Global Uniqueness (`body.tex:174`)

- **Source statement**: Lemma  (`body.tex:174`) states that for every $\Delta t \in [0, \Delta t^*]$ there is a unique vector $\vec{\gamma}$ solving `G(u^{n+1}_γ) = G(u^n)`.
- **Counterexample (`spurious_neg_single_zero_conservation`, `not_global_unique_mrrkConservation` in [`Obstructions.lean`](Papers/arxiv_2302_05235/Obstructions.lean))**: Without restricting $\vec{\gamma}$ to a neighborhood of $\vec{0}$, $\gamma = -\mathrm{Pi.single}\;0\;1$ (which has $\|\gamma\| = 1$ via `norm_toLp_neg_single_zero` and $\Gamma = -1$) gives $u^{n+1}_\gamma = u^n$ whenever `u^{n+1} = u^n + Δt • d 0`, hence solves $G(u^{n+1}_\gamma) = G(u^n)$ identically for every $\Delta t \in \mathbb{R}$.
- **Formalization**: [`existsUnique_mrrk_conservation`](Papers/arxiv_2302_05235/Existence.lean) proves uniqueness on `Metric.closedBall (0 : EuclideanSpace ℝ (Fin ℓ)) r` for a radius `r ∈ (0, 1)`, excluding the norm-1 spurious root.

### 3. Component Subscript Typo in `accuracy_diff_G` (`body.tex:191`)

- **Source statement**: Equation  (`body.tex:191`) prints $G(u^{n+1}) - G(u^n) = G(u(t_{n+1}) + \mathcal{O}(\Delta t^{p+1})) - G_i(u(t_n))$.
- **Formalization note**: $G$ maps into $\mathbb{R}^\ell$ while $G_i$ denotes a scalar component; the second term is $G(u(t_n))$, matching line 192. Formalized directly as `G (uNext Δt) - G (u t₀)` in `invariant_defect_bigO_of_hasLocalOrderAt` ([`Existence.lean`](Papers/arxiv_2302_05235/Existence.lean)).

### 4. Unneeded Sign Assumption $\lambda, \mu, \nu > 0$ in 3D Lotka–Volterra (`body.tex:404`)

- **Source statement**: Section 5.2 (`body.tex:404`) requires $\lambda, \mu, \nu > 0$, $abc = -1$, and $\nu = \mu b - \lambda a b$, and then selects parameters $(a, b, c, \lambda, \mu, \nu) = (-1, -1, -1, 0, 1, -1)$.
- **Counterexample (`lotkaVolterra_paper_witness` in [`ODEExamples.lean`](Papers/arxiv_2302_05235/ODEExamples.lean))**: The chosen parameter tuple satisfies $abc = -1$ and $\nu = \mu b - \lambda a b$, yet violates $\lambda > 0$ and $\nu > 0$ since $\lambda = 0$ and $\nu = -1 < 0$.
- **Formalization**: `lotkaVolterraH1_isConservedInvariantOn`, `lotkaVolterraH2_isConservedInvariantOn`, and `lotkaVolterra_conserves_invariants` ([`ODEExamples.lean`](Papers/arxiv_2302_05235/ODEExamples.lean)) drop the sign condition on $\lambda, \mu, \nu$ and establish exact conservation on the positive orthant under $abc = -1$ and $\nu = \mu b - \lambda ab$ alone, including the paper's parameter tuple (`lotkaVolterra_paper_conserves_on_Icc`).

### 5. Force–Potential Coefficient Mismatch in Perturbed Kepler (`body.tex:484-491`)

- **Source statement**: Section 5.3.2 prints the perturbation force $-\mu \frac{q}{r^5}$ in equations `(18c)–(18d)` (`body.tex:484-485`) alongside the Hamiltonian $H(q, p) = \frac{1}{2}(p_1^2 + p_2^2) - \frac{1}{r} - \frac{\mu}{2 r^3}$ in `(19a)` (`body.tex:491`).
- **Counterexample (`not_isConservedInvariantOn_perturbedKeplerH_paperRHS` in [`ODEExamples.lean`](Papers/arxiv_2302_05235/ODEExamples.lean))**: Since $\nabla_q(-\mu/(2r^3)) = \frac{3}{2}\mu \frac{q}{r^5}$, the directional derivative of literal `(19a)` along literal `(18)` equals $\frac{\mu(q_1 p_1 + q_2 p_2)}{2 r^5}$ (`perturbedKeplerH_fderiv_paperRHS`), which is nonzero at $(q_1, q_2, p_1, p_2) = (1, 0, 1, 0)$ whenever $\mu \ne 0$.
- **Formalization**: Both mutually consistent Hamiltonian pairs are proved conserved on `keplerDomain` in [`ODEExamples.lean`](Papers/arxiv_2302_05235/ODEExamples.lean): `(perturbedKeplerRHS μ, perturbedKeplerH μ)` using force $-\frac{3}{2}\mu \frac{q}{r^5}$ with `(19a)`, and `(perturbedKeplerPaperRHS μ, perturbedKeplerPaperH μ)` using literal `(18)` with $H = \frac{1}{2}|p|^2 - \frac{1}{r} - \frac{\mu}{3 r^3}$.

### 6. Unstrided Summation Index in Discrete Whitham Quadrature (`body.tex:705`)

- **Source statement**: Equation `(26)` (, `body.tex:705`) writes $\eta_2 := 2\frac{\Delta x}{3}[U_1^3 + \sum_{j=2}^{N-1}(4 U_j^3 + 2 U_{j+1}^3) + U_{N+1}^3] - \frac{\Delta x}{3}[\cdots]$, incrementing $j$ by $1$ instead of stepping by $2$ across two-subinterval Simpson panels.
- **Counterexample (`eta2Printed_fin4_const_ne_eta2Simpson` in [`KdVApplications.lean`](Papers/arxiv_2302_05235/KdVApplications.lean))**: On `N = 4` (`2M = 4`, $5$ nodes) with constant data $U \equiv 1$ and $V \equiv 0$, the literal printed sum `eta2Printed` evaluates to $\frac{28}{3}\Delta x$, whereas true composite Simpson quadrature `eta2Simpson` gives $8\Delta x$, differing whenever $\Delta x \ne 0$.
- **Formalization**: [`compositeSimpson`](Papers/arxiv_2302_05235/KdVApplications.lean) implements the even-stride $2M$-panel Simpson formula on `Fin (2 * M + 1)` and matches `Quadrature.simpsonAvg` on `M = 1` (`compositeSimpson_one_eq_mul_simpsonAvg`).

### 7. Appendix A Butcher Tableau Discrepancies (`body.tex:804, 806, 823, 896, 900`)

- **`Heun(3,3)` primary weights (`body.tex:823`, `\ref{tab:BT_heun33}`)**: Prints $\vec{b}^{\,1} = (1/4, 0, 1/4)$, whose entries sum to $1/2 \ne 1$ and fail order 1 (`not_heun33PrintedTableau0_isOrderOne` in [`Tableaus.lean`](Papers/arxiv_2302_05235/Tableaus.lean)). Repaired to $(1/4, 0, 3/4)$ in `heun33Embedded`, which achieves order 3 (`heun33Embedded_toButcherTableau_zero_hasOrder_three`).
- **`DP(7,5)` embedded vector $\vec{b}^{\,3}$ (`body.tex:335, 896, 900`, `\ref{tab:BT_dp54}`)**: Describes $(A, \vec{b}^{\,3})$ as a 4th-order embedded method, but the printed 15-digit vector `b^2` (`dp75Embedded.weights 2`) deviates from the order-4 condition $\sum b_i c_i^3 = 1/4$ by $> 0.01$ (`dp75Embedded_weights_two_orderFour_defect`) and therefore fails `IsClassicalOrderFour` (`not_dp75Embedded_toButcherTableau_two_isClassicalOrderFour`), while satisfying order-3 conditions within $10^{-14}$ (`dp75Embedded_weights_two_orderThree_residual`).
- **`SSPRK(3,3)` 15-digit weights (`body.tex:804, 806`, `\ref{tab:BT_ssprk33}`)**: The printed 15-digit rounded vectors $\vec{b}^{\,2}, \vec{b}^{\,3}$ sum to $1 - 10^{-15}$ and $1 + 10^{-15}$ rather than exact $1$ (`ssprk33Embedded_weights_one_sum_ne_one`, `ssprk33Embedded_weights_two_sum_ne_one`), matching order-2 moments within $10^{-15}$ (`ssprk33Embedded_weights_sum_sub_one_le`, `ssprk33Embedded_weights_nodes_sum_sub_half_le`). (In `Fehlberg(6,4)`, the 15-digit rounded vectors $\vec{b}^{\,3}, \vec{b}^{\,4}$ likewise satisfy order-3 moments within $10^{-14}$, proved in `fehlberg64Embedded_weights_orderThree_residual`.)

### 8. Appendix B 3-Soliton Hyperbolic Function Typos (`body.tex:920`)

- **Source statement**: Appendix B `(c)` (`body.tex:920`) prints $\beta_3 \operatorname{csch}^2(\xi_3)$ in the numerator of the first upper term and $\sqrt{2\beta_1}\coth(\xi_1)$ in the last denominator term (`kdvThreeSolitonPrinted`).
- **Counterexample (`exists_kdvResidual_kdvThreeSolitonPrinted_ne_zero`, `not_isKdVSolution_kdvThreeSolitonPrinted`, `kdvThreeSolitonPrinted_params_refuted` in [`KdVApplications.lean`](Papers/arxiv_2302_05235/KdVApplications.lean))**: For any $0 < \beta_1 < \beta_2 < \beta_3$ and $t > 0$ (in particular the paper's values $\beta_1 = 0.4, \beta_2 = 0.7, \beta_3 = 1$ at $t = 1$), the $\operatorname{csch}^2(\xi_3)$ factor induces a double pole along $\xi_3 = 0$ where the KdV residual cannot vanish on any neighborhood.
- **Formalization**: Replacing $\operatorname{csch}^2(\xi_3)$ with $\operatorname{sech}^2(\xi_3)$ and $\coth(\xi_1)$ with $\tanh(\xi_1)$ yields `kdvThreeSolitonCorrected`, which satisfies the KdV equation `kdvResidual u t x = 0` everywhere on its open regular locus (`kdvResidual_kdvThreeSolitonCorrected_eq_zero`), including infinitely many points at $t = 0$ for $(\beta_1, \beta_2, \beta_3) = (2/5, 7/10, 1)$ (`eventually_isThreeSolitonRegularAt_zero`, `exists_regular_kdvThreeSolitonCorrected_params`).

## Source & Attribution

- **Title**: *Multiple-Relaxation Runge Kutta Methods for Conservative Dynamical Systems*
- **Author(s)**: Abhijit Biswas, David I. Ketcheson
- **Copyright**: Copyright © 2023 Abhijit Biswas, David I. Ketcheson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.05235 (`arXiv:2302.05235v1`); DOI: https://doi.org/10.1007/s10915-023-02312-4; Journal of Scientific Computing
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in [`Papers/arxiv_2302_05235/`](Papers/arxiv_2302_05235/) and `Papers/arxiv_2302_05235/` live inside `namespace Papers.arxiv_2302_05235` and are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, megatheorems, or external hypotheses.

Scope notes:
- All theoretical results, definitions, step equations, order profiles, analytical ODE/KdV conservation laws, exact soliton solutions, and printed Butcher tableaus in Sections 1–6 and Appendices A–B of `body.tex` (`arXiv:2302.05235`) are formalized, together with compiling counterexamples and repairs documented in `## Formalization Notes`.
- Empirical figure trajectories, Python/SciPy numerical root-finding/reference tolerances (`fsolve`, `brute`, `fmin`, `dopri5`), and three cited external schemes whose coefficients are omitted from `body.tex` (`Fehlberg(6,5)` from Fehlberg 1969; `ARK3(2)4L[2]SA` and `ARK4(3)6L[2]SA` from Kennedy–Carpenter 2003, Appendix C) are not plotted/re-entered; general IMEX–MRRK linear/affine invariance (`imexMRRKUpdate_preserves_linear`) and split-form KdV discrete mass preservation (`imexMRRKUpdate_preserves_eta0`) are proved for arbitrary IMEX Butcher tableaus and instantiated on `ARS(1,1,1)` and `ARS(4,4,3)`.
- In Section 5.1 (`body.tex:351`), the Jacobi elliptic functions `sn(t, 0.51)`, `cn(t, 0.51)`, `dn(t, 0.51)` follow the parameter convention $m = k^2 = 0.51$ (elliptic modulus $k = \sqrt{0.51}$), verified in `rigidBodyExactSol_isODEIVP`.

## Module Map

| File | Paper Coverage & Contents |
|:--- |:--- |
| [`Papers/arxiv_2302_05235/`](Papers/arxiv_2302_05235/) | Public umbrella re-exporting all nine paper modules. |
| [`Defs.lean`](Papers/arxiv_2302_05235/Defs.lean) | Sections 1–3 & Section 4 setup: ODE IVPs (`IsODEIVP`), conserved quantities (`IsConservedInvariantOn`), RRK updates (`rrkUpdate`, `rrkTime`), MRRK conservation (`HasMRRKConservation`), `ℓ = 1` RRK reduction, linear/affine/space–time preservation, and divided differences (`mrrkDivDiff`, `mrrkDivDiffEuc`). |
| [`Existence.lean`](Papers/arxiv_2302_05235/Existence.lean) | Section 4 existence lemma: baseline invariant defect `O(Δt^{p+1})` (`invariant_defect_bound_of_order`, `invariant_defect_bigO_of_hasLocalOrderAt`, `explicitStepNonauto_invariant_defect_bigO`), Banach-contraction existence and `closedBall 0 r` uniqueness (`existsUnique_mrrk_conservation`, `existsUnique_mrrk_conservation_of_isUnit_det`), and `Δt → 0` divided-difference limit and Fréchet derivative (`tendsto_mrrkDivDiffEuc_zero`, `hasFDerivAt_mrrkDivDiffLimit_zero`). |
| [`Obstructions.lean`](Papers/arxiv_2302_05235/Obstructions.lean) | Section 4 obstructions and joint witnesses: spurious `-Pi.single 0 1` root (`spurious_neg_single_zero_conservation`, `not_global_unique_mrrkConservation`), `ℓ ≥ 2` rank-1 collapse (`mrrkDirOp_zero_apply`, `mrrkGradDir_coeff_matrix_eq`, `mrrkGradDir_det_eq_zero_of_two_le`), and joint `ℓ = 1, 2` harmonic-oscillator witnesses (`planarOscillator_joint_witness`, `twoFreqOscillator_joint_witness`). |
| [`Accuracy.lean`](Papers/arxiv_2302_05235/Accuracy.lean) | Section 4 accuracy theorem & Section 2 order specializations: increment expansion, tangent/shifted Taylor expansions, local order `p - 1` at `t₀ + Δt` and `p` at `t₀ + (1 + Γ) Δt` for general step updates (`mrrkStepUpdate_accuracy_of_local`) and embedded RK (`mrrkUpdate_accuracy`, `rrkUpdate_accuracy`), and order-drop sharpness (`not_mrrkStepUpdate_hasLocalOrderAt_step_of_lowerBound`, `not_mrrkUpdate_hasLocalOrderAt_step_of_lowerBound`). |
| [`AccuracyWitnesses.lean`](Papers/arxiv_2302_05235/AccuracyWitnesses.lean) | Section 4–5 harmonic-oscillator accuracy and conservation witnesses: 3rd-order Shu–Osher order-drop sharpness (`planarOscillator_step_order_drops`), 4th-order `rk4Tableau` RRK conservation (`planarOscillator_conservation_order_four`), and 4th-order `ℓ = 2` two-frequency witness (`twoFreqOscillatorPerturbedDir`, `twoFreqOscillator_existence_conservation_accuracy`). |
| [`Convergence.lean`](Papers/arxiv_2302_05235/Convergence.lean) | Sections 2, 4, and 5 combined existence–conservation–accuracy for general increment directions `d : ℝ → Fin ℓ → Euc m` (`mrrk_existence_conservation_accuracy`) and RRK (`rrk_existence_conservation_accuracy`), plus fixed/adapted discrete Grönwall global error bounds (`norm_rrkFixed_iterate_sub_le_gronwallEnvelope`, `norm_mrrkSeq_sub_le_gronwallEnvelope`, `norm_mrrkAdapted_sub_le_gronwallEnvelope`). |
| [`Tableaus.lean`](Papers/arxiv_2302_05235/Tableaus.lean) | Appendix A Butcher tableaus (`ssprk22Embedded`, `ssprk33Embedded`, `heun33Embedded`, `rk44Embedded`, `fehlberg64Embedded`, `dp75Embedded`) with order/consistency proofs and printed-tableau discrepancy witnesses, plus Sections 5–6 IMEX–MRRK linear/affine invariance (`imexMRRKUpdate_preserves_linear`, `ars111Tableau_imexMRRKUpdate_preserves_linear`, `ars443Tableau_imexMRRKUpdate_preserves_linear`). |
| [`ODEExamples.lean`](Papers/arxiv_2302_05235/ODEExamples.lean) | Section 5 conservative ODE benchmarks: Euler rigid body (`(12)`–`(13)`), Jacobi elliptic exact solution `rigidBodyExactSol_isODEIVP`, bi-Hamiltonian 3D Lotka–Volterra (`(14)`–`(15)`), planar Kepler two-body (`(16)`–`(17)`, invariants `H, L, V, A`), and perturbed Kepler (`(18)`–`(19)`). |
| [`KdVApplications.lean`](Papers/arxiv_2302_05235/KdVApplications.lean) | Section 6 & Appendix B: periodic KdV PDE invariants (`(22)`–`(23)`), split-form SBP semi-discretization (`(24)`–`(25)`) with RRK/MRRK/IMEX–MRRK mass conservation (`imexMRRKUpdate_preserves_eta0`) and exact discrete energy conservation (`eta1_eq_on_uIcc`), composite Simpson vs. printed `(26)` (`eta2Printed_fin4_const_ne_eta2Simpson`), and 1-, 2-, and corrected 3-soliton solutions plus printed 3-soliton refutation. |

## Verification

Verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) via scoped `lake build`, `lake exe runLinter --no-build`, `lake exe module-system 'Papers.arxiv_2302_05235'`, and `lake exe axioms --module 'Papers.arxiv_2302_05235'`.
