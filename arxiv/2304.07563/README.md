# Error estimates of invariant-preserving difference schemes for the rotation-two-component Camassa--Holm system with small energy (`arXiv:2304.07563v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Qifeng Zhang, Jiyuan Zhang, and Zhimin Zhang, *"Error estimates of invariant-preserving difference schemes for the rotation-two-component Camassa--Holm system with small energy"* (`arXiv:2304.07563v1`), proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, zero external megatheorems, and zero conjecture axioms.

## Source & Attribution

- **Title**: *Error estimates of invariant-preserving difference schemes for the rotation-two-component Camassa--Holm system with small energy*
- **Author(s)**: Qifeng Zhang, Jiyuan Zhang, Zhimin Zhang
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2304.07563 (`arXiv:2304.07563v1`, submitted 2023-04-15); arXiv math.NA (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Coverage

This formalization covers all mathematical definitions, lemmas, theorems, and analytical remarks in Sections 1–4 and the two-level linearized iteration scheme of Section 5 (`Manuscript.tex`, `arXiv:2304.07563v1`):

- **Section 1**: Periodic R2CH initial-boundary value problem (`IsExactR2CHSolution`), mixed partial smoothness $C^{p,q}(\mathbb{R} \times [0, T])$ (`IsMixedContDiff`), and exact conservation of continuous mass, momentum, and energy (`contMass_conserved`, `contMomentum_conserved`, `contEnergy_conserved`, `cMaxVal_le_c10Val`).
- **Section 2**: Discrete periodic spatial/temporal operators (`gridStep`, `timeStep`, `timeAvg`, `timeDiff`, `psiOp`, `gridInner`, `gradInner`, `gridNorm`, `gridSeminorm1`, `gridSupNorm`), discrete summation-by-parts identities (`lemma2_1`), discrete and continuous periodic $H^1 \hookrightarrow L^\infty$ Sobolev inequalities (`lemma2_2_gridSupNorm_sq_le`, `cont_periodic_sq_le`), temporal midpoint-product identity (`lemma2_3_timeDiff_inner_mul`), bilinear error decompositions, commutator bounds, and discrete Gronwall inequality (`discrete_gronwall_zero_init`).
- **Section 3.1**: Local truncation error residuals (`truncResidualQ`, `truncResidualR`) and second-order $O(\tau^2 + h^2)$ local truncation error bound for classical solutions $(u, \rho) \in C^{5,3} \times C^{3,3}$ (`exists_truncation_error_bound`), together with smooth periodic traveling-wave solutions (`isExactR2CHSolution_travelingWave_rho`).
- **Section 3.2**: Exact discrete conservation of energy $E^n$, momentum $H^n$, and mass $I^n$ (`theorem1_1_invariants_conserved`), resulting a priori $H^1$, $L^2$, and $L^\infty$ bounds (`remark3_2_h1_bound`, `remark3_2_rho_bound`, `remark3_2_sup_bound`), and shifted $(\rho^n - 1)$ conservation laws (`remark3_3_shifted_mass`, `remark3_3_shifted_energy`, `remark3_3_shifted_momentum`).
- **Section 3.3**: Finite-dimensional Browder theorem (`browder_theorem_of_radius`, `browder_theorem`) derived from Brouwer's fixed-point theorem, unconditional existence of solutions to the coupled nonlinear difference scheme (`exists_differenceSchemeStep`, `theorem2_1_existence`), and unique solvability vs. $M = 4$ singularity for the decoupled linear elevation step (`remark3_4_unique_rho_step`, `not_exists_decoupled_rho_step_four`).
- **Section 4.1**: Unconditional second-order convergence in $L^2$, $H^1$, and $L^\infty$ for zero rotation $\Omega = 0$ (`theorem4_1_zero_rotation`, `theorem4_1_zero_rotation_sup`) and a concrete nonzero exact/numerical witness (`nonvacuous_theorem4_1_zero_rotation`).
- **Section 4.2**: Unconditional second-order convergence in $L^2$, $H^1$, and $L^\infty$ under small initial energy $c_{10} < \frac{1}{2\Omega} - \kappa$ for $\Omega > 0$ using repaired constants (`theorem4_2_nonzero_rotation`, `theorem4_2_nonzero_rotation_sup`), Remark 4.1 equivalences (`remark4_1_small_energy_iff`, `remark4_1_velocity_bound`), errata counterexamples, and non-vacuity witnesses (`nonvacuous_theorem4_2_nonzero_rotation`, `nonvacuous_travelingWave_exact_and_scheme`).
- **Section 5 (Equation (5.1))**: Fixed-point consistency of the two-level linearized iteration scheme (`IsLinearizedIterStep`, `IsLinearizedIterSequence`, `isDifferenceSchemeStep_of_iterFixedPoint`). Purely numerical benchmark plots and tables in Examples 5.1–5.2 and the prose outlook in Section 6 carry no formal theorem obligations.

Four minor formula/superscript/step-elimination discrepancies identified in the source preprint—together with their verified standard-Lean-axioms counterexamples and repairs—are documented in [Formalization Notes](#formalization-notes).

## Module Map

| File | Description |
| :--- | :--- |
| [`Papers/arxiv_2304_07563/`](Papers/arxiv_2304_07563/) | Top-level umbrella module exporting all seven submodules |
| [`Papers/arxiv_2304_07563/Defs.lean`](Papers/arxiv_2304_07563/Defs.lean) | Continuous R2CH problem, mixed smoothness, grid operators, scheme, constants, and linearized iteration |
| [`Papers/arxiv_2304_07563/GridLemmas.lean`](Papers/arxiv_2304_07563/GridLemmas.lean) | Section 2 discrete/continuous lemmas, bilinear error identities, commutator bounds, and discrete Gronwall |
| [`Papers/arxiv_2304_07563/Conservation.lean`](Papers/arxiv_2304_07563/Conservation.lean) | Continuous and discrete conservation laws (Theorem 3.1, Remarks 3.2–3.3), `cMaxVal ≤ c10Val`, and Remark 3.3 counterexample |
| [`Papers/arxiv_2304_07563/Existence.lean`](Papers/arxiv_2304_07563/Existence.lean) | Browder theorem (Theorem 3.2), scheme existence (Theorem 3.3), decoupled linear step (Remark 3.4), and iteration fixed point |
| [`Papers/arxiv_2304_07563/TruncationError.lean`](Papers/arxiv_2304_07563/TruncationError.lean) | Exact grid MVT bounds, $O(\tau^2 + h^2)$ local truncation error bound (Section 3.1), and traveling-wave solutions |
| [`Papers/arxiv_2304_07563/ConvergenceZero.lean`](Papers/arxiv_2304_07563/ConvergenceZero.lean) | Zero-rotation ($\Omega = 0$) convergence estimates in $L^2$, $H^1$, and $L^\infty$ (Theorem 4.1) and non-vacuity witness |
| [`Papers/arxiv_2304_07563/ConvergenceNonzero.lean`](Papers/arxiv_2304_07563/ConvergenceNonzero.lean) | Nonzero-rotation ($\Omega > 0$) convergence estimates with repaired constants (Theorem 4.2, Remark 4.1), errata counterexamples, and witnesses |
| [Formalization Notes](#formalization-notes) | Formalization notes and counterexamples for source formula discrepancies |

## Formalization Notes

All formalization notes below pertain to `Manuscript.tex` (`arXiv:2304.07563v1`, *"Error estimates of invariant-preserving difference schemes for the rotation-two-component Camassa--Holm system with small energy"*, by Qifeng Zhang, Jiyuan Zhang, and Zhimin Zhang). Every counterexample and repaired theorem is proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Section 3.2, Remark 3.3 (`Manuscript.tex:507–511`): Right-hand-side superscript typo in shifted conservation identities

- **Source text (`Manuscript.tex:508, 511`)**: After writing $(\rho^n - 1, 1) = (\rho^0 - 1, 1)$, Remark 3.3 prints
  $$\tfrac{1}{2}\big[\|u^n\|^2 + |u^n|_1^2 + (1 - 2\Omega\kappa)\|\rho^n - 1\|^2\big] = \tfrac{1}{2}\big[\|u^0\|^2 + |u^0|_1^2 + (1 - 2\Omega\kappa)\|\rho^n - 1\|^2\big]$$
  and
  $$(u^n, 1) + \Omega\|\rho^n - 1\|^2 = (u^n, 1) + \Omega\|\rho^n - 1\|^2,$$
  with level superscript $n$ instead of level $0$ on the right-hand side.
- **Discrepancy & formalization**: Subtracting $(1 - 2\Omega\kappa)\|\rho^n - 1\|^2$ from the literal shifted-energy equality asserts $\|u^n\|^2 + |u^n|_1^2 = \|u^0\|^2 + |u^0|_1^2$, which need not hold when $\|\rho^n - 1\|^2 \ne \|\rho^0 - 1\|^2$. The theorem `Papers.arxiv_2304_07563.not_remark3_3_literal_shifted_energy` constructs an explicit single-step periodic solution on $M = 4$ ($L = 4, T = 1, \kappa = 0, \sigma = 1, \mu = 0, \Omega = 0$) satisfying `IsDifferenceSchemeSolution` for which the literal printed equality fails. The intended shifted conservation laws with level $0$ on the right-hand side are proved in `remark3_3_shifted_mass`, `remark3_3_shifted_energy`, and `remark3_3_shifted_momentum` (`Papers/arxiv_2304_07563/Conservation.lean`).

### 2. Section 3.3, Proof of Theorem 3.3 (, , `Manuscript.tex:626–633` and Remark 3.4 at `679–693`): Implicit elimination of $\rho$ in $\Theta(u)$

- **Source text (`Manuscript.tex:626–633`)**: The proof of Theorem 3.3 defines $\Theta : \mathcal{U}_h \to \mathcal{U}_h$ by eliminating $\rho$ from the linear equation $\frac{2}{\tau}(\rho_i - \rho_i^n) + \Delta_x(\rho u)_i = 0$ for arbitrary $u \in \mathcal{U}_h$. Remark 3.4 then notes that  has a unique solution $\rho$ when $\frac{\tau}{2h}\|u\|_\infty < 1$.
- **Discrepancy & formalization**: Without $\frac{\tau}{2h}\|u\|_\infty < 1$, the decoupled linear system  need not have a solution for arbitrary $u$ on the sphere $\|u\| = \alpha$ (especially when $\alpha$ grows with the initial energy). The theorem `Papers.arxiv_2304_07563.not_exists_decoupled_rho_step_four` exhibits an explicit $4$-periodic pair $(u, \rho^n)$ with $\frac{\tau}{2h}\|u\|_\infty = 1$ for which  has no $4$-periodic solution $\rho$ (`Papers/arxiv_2304_07563/Existence.lean`). Theorem 3.3 itself holds unconditionally when $1 - 2\Omega\kappa > 0$: applying Browder's acute-angle zero theorem (`browder_theorem_of_radius`) directly to the coupled map on $\mathbb{R}^M \oplus \mathbb{R}^M$ avoids inverting  and proves unconditional existence in `exists_differenceSchemeStep` and `theorem2_1_existence`. Unique solvability of  under $\frac{\tau}{2h}\|u\|_\infty < 1$ is also proved in `remark3_4_homogeneous_rho_zero` and `remark3_4_unique_rho_step`.

### 3. Section 4.2, Theorem 4.2 (, `Manuscript.tex:899–904, 1068–1116`): Constant formulas $c_4, \dots, c_9$ and coercivity denominator in $c_8$

- **Source text (`Manuscript.tex:900–902, 1071–1109`)**: Section 4.2 defines
  $$c_8 = \frac{1}{2}\max\left\{c_4,\, c_5,\, \frac{c_6 + 3c_0\Omega}{1 - 2\Omega(\kappa + c_0)}\right\}, \qquad c_9 = c_1 \exp(3c_8 T)\sqrt{\frac{L}{2}\cdot\frac{c_7}{c_8}},$$
  with $c_4 = \frac{1}{2}(3c_0 + \sigma c_0 + 1)$, $c_5 = \frac{c_0}{2}(4\sigma + 1 - 2\Omega\kappa + c_0)$, $c_6 = \frac{1}{2}[(2c_0+1)(1-2\Omega\kappa) + 2(c_0+c_{\max})\Omega]$, and $c_7 = \frac{1}{2}(2 - \Omega\kappa + 2\Omega c_0)$.
- **Discrepancy & formalization**:
  1. The printed denominator $1 - 2\Omega(\kappa + c_0)$ in $c_8$ uses $c_0$ (which bounds $|\rho|$ and derivatives) rather than the small-energy velocity threshold $c_{10}$ from $c_{10} < \frac{1}{2\Omega} - \kappa$. Under all standing assumptions ($\Omega \in (0, 1/4)$, $1 - 2\Omega\kappa > 0$) and Theorem 4.2 hypotheses ($c_{10} < \frac{1}{2\Omega} - \kappa$), the printed denominator $1 - 2\Omega(\kappa + c_0)$ can vanish or become strictly negative, as proved in `Papers.arxiv_2304_07563.printed_c8_denominator_zero_example` ($\kappa = 3, \Omega = 1/8, u \equiv 0, \rho \equiv 1$) and `Papers.arxiv_2304_07563.printed_c8_denominator_neg_example` ($\kappa = 7/2, \Omega = 1/8, u \equiv 0, \rho \equiv 1$).
  2. In the step estimate (`Manuscript.tex:1071–1097`), $P_9 = 2\Omega(f^{n+1/2}\Delta_x(\Pi^{n+1/2}U^{n+1/2}), e^{n+1/2})$ satisfies $|P_9| \le 2\Omega c_0(c_0 + c_{\max})\|f^{n+1/2}\|\|e^{n+1/2}\|$ (rather than $2\Omega c_0^2$), Young's inequality on $P_5$ pairs $\|f^{n+1/2}\|^2$ with $\|e^{n+1/2}\|^2$ (rather than $|e^{n+1/2}|_1^2$), the $\|R^{n+1/2}\|^2$ coefficient is $\frac{1}{2}(1 - 2\Omega\kappa + 2\Omega c_{\max})$ (giving $c_7^R = \frac{1}{2}\max\{1, 1 - 2\Omega\kappa + 2\Omega c_{\max}\}$), and the discrete Gronwall step (`Manuscript.tex:1101–1109`) gives $\sqrt{L \cdot c_7 / c_8}$ in $c_9$ (rather than $\sqrt{\frac{L}{2}\cdot\frac{c_7}{c_8}}$).
  3. The formalization preserves the literal printed constants `c4Val`–`c9Val` alongside the repaired constants `c4Repaired`–`c9Repaired` in `Papers/arxiv_2304_07563/Defs.lean`, and proves the full Section 4.2 error estimates in `nonzero_rotation_error_energy_step_le`, `theorem4_2_nonzero_rotation_energy_of_truncationBound`, `theorem4_2_nonzero_rotation_of_truncationBound`, `theorem4_2_nonzero_rotation`, and `theorem4_2_nonzero_rotation_sup` (`Papers/arxiv_2304_07563/ConvergenceNonzero.lean`), requiring strict $c_{10} < \frac{1}{2\Omega} - \kappa$ so the coercivity factor $1 - 2\Omega(\kappa + c_{10})$ is strictly positive.

### 4. Section 4.2, Remark 4.1 (, `Manuscript.tex:1128`): Omitted square root in the velocity-energy inequality

- **Source text (`Manuscript.tex:1127–1129`)**: Equation  prints
  $$c_{\max} < \frac{1 + \sqrt{1 + 4L^2}}{L} \cdot E(0) = \frac{1}{2\Omega} - \kappa,$$
  omitting the square root over $\frac{1 + \sqrt{1 + 4L^2}}{L} \cdot E(0)$ that appears in $c_{10} = \sqrt{\frac{1 + \sqrt{1 + 4L^2}}{L} \cdot E(0)}$.
- **Discrepancy & formalization**: For small energy $E(0) < 1$, the un-rooted quantity is strictly smaller than $\sqrt{\frac{1 + \sqrt{1 + 4L^2}}{L} E(0)}$ and does not bound $c_{\max}$. The theorem `Papers.arxiv_2304_07563.not_remark4_1_unrooted_velocity_bound` exhibits an explicit smooth periodic exact solution ($L = 1, T = 1, \kappa = 0, \sigma = 1, \mu = 0, \Omega = 1/8, u \equiv 1/10, \rho \equiv 1$) satisfying every standing hypothesis and $c_{10} < \frac{1}{2\Omega} - \kappa$, for which $c_{\max} = \frac{1}{10} \ge \frac{1 + \sqrt{5}}{200} = \frac{1 + \sqrt{1 + 4L^2}}{L} E(0)$. The valid rooted bound $c_{\max} \le c_{10} < \frac{1}{2\Omega} - \kappa$ is proved in `cMaxVal_le_c10Val` and `remark4_1_velocity_bound`, and the energy threshold  is proved in `remark4_1_small_energy_iff`.
