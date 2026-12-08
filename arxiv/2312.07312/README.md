# Formalization of *Inflationary scenarios in an effective polynomial affine model of gravity*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Oscar Castillo-Felisola, Bastian Grez, José
Perdiguero, and Aureliano Skirzewski, *Inflationary scenarios in an effective polynomial affine
model of gravity* ([arXiv:2312.07312v1](https://arxiv.org/abs/2312.07312)).

## Source & Attribution

- **Title**: *Inflationary scenarios in an effective polynomial affine model of gravity*
- **Author(s)**: Oscar Castillo-Felisola, Bastian Grez, Jose Perdiguero, Aureliano Skirzewski
- **Copyright**: Copyright © 2023 Oscar Castillo-Felisola, Bastian Grez, Jose Perdiguero, Aureliano Skirzewski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.07312 (`arXiv:2312.07312v1`); arXiv gr-qc (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical coverage**: All definitions, reductions, coordinate-free cosmological
  identities, vacuum and scalar-coupled analytic solutions, the Appendix A characterization,
  and the Section 4 strict solution-space hierarchy (Eq. (54)) from the preprint are
  formalized faithfully on canonical manifold and special-function carriers (`Mathlib`,
  `TauCeti`, and `PaperLib`).
- **Numerical plots & remarks**: Figures 1–4 and the numerical-methods remark for the
  `n = 2` quadratic potential (§3.2.3) illustrate numerical trajectories rather than theorem
  statements; the exact ODEs they plot and the simplified `n = 2` `A`-ODE are formalized
  analytically.
- **Formalization notes**: Seven minor typographical and algebraic discrepancies in
  `arXiv:2312.07312v1` are explicitly disproved on canonical witnesses, sharply repaired,
  and carried through all downstream theorems. See [Formalization Notes](#formalization-notes)
  for the full item-by-item log and exact Lean theorem references.

## Module Map

| File | Sections / Content |
| :--- | :--- |
| [Papers/arxiv_2312_07312/](Papers/arxiv_2312_07312/) | Root import umbrella re-exporting all modules in `Papers.arxiv_2312_07312` |
| [Setup.lean](Papers/arxiv_2312_07312/Setup.lean) | §2 irreducible connection decomposition (Eq. (1)), 4D Levi-Civita symbols, Codazzi tensor `S` (Eq. (10)), and general inclusions `M_(i) ⊆ M_(ii) ⊆ M_(iii)` |
| [CosmologicalAnsatz.lean](Papers/arxiv_2312_07312/CosmologicalAnsatz.lean) | §2 & Appendix A coordinate-free cosmological product connection on `ℝ × Σ`, Ricci curvature, `isoHomogBilin`, FRW metric, and global witnesses (`ℝ × ℝ³`, `ℝ × S³`, `ℝ × ℍ³`) |
| [PolarChart.lean](Papers/arxiv_2312_07312/PolarChart.lean) | §2 spherical-polar chart `(t, r, θ, φ)`, spatial Christoffel/Ricci components, polar `S`-tensor identities, and Note 1 (Eq. (16)) |
| [VacuumVanishing.lean](Papers/arxiv_2312_07312/VacuumVanishing.lean) | §3.1.1 vanishing-Ricci ODEs, `C^1` classification, FRW reduction, and Note 2 (Eq. (18)) |
| [VacuumParallel.lean](Papers/arxiv_2312_07312/VacuumParallel.lean) | §3.1.2 non-FRW parallel-Ricci ODEs, `c₀ > 0` / `c₀ < 0` emergent-metric witnesses, and Notes 2 & 3 (Eq. (25)) |
| [VacuumParallelFRW.lean](Papers/arxiv_2312_07312/VacuumParallelFRW.lean) | §3.1.2 Table 1 FRW vacuum classification, impossible negative-Λ cases, analytic `sinh` branch, and Note 4 (§3.1.2, Eq. (28)) |
| [VacuumHarmonic.lean](Papers/arxiv_2312_07312/VacuumHarmonic.lean) | §3.1.3 harmonic-curvature ODE, constant-`h₀` classification, proper `ℝ × S³` witness, and FRW reduction (Eq. (30)) |
| [ScalarFieldParallel.lean](Papers/arxiv_2312_07312/ScalarFieldParallel.lean) | §3.2.1–§3.2.3 vanishing/parallel/Codazzi `S`, Einstein & Klein–Gordon bridge, and Note 5 (Eq. (35)) |
| [ScalarFieldCodazziParallelR.lean](Papers/arxiv_2312_07312/ScalarFieldCodazziParallelR.lean) | §3.2.3 (covariantly constant Ricci tensor) parallel-Ricci Codazzi-`S` reductions, power-law, quintessence, Starobinsky (`Real.lambertW`) witnesses, and Note 6 (Eq. (40)) |
| [ScalarFieldCodazziAnsatz.lean](Papers/arxiv_2312_07312/ScalarFieldCodazziAnsatz.lean) | §3.2.3 (`S`-tensor ansatz, Eq. (46)), power-law `n = 0, 1, 2` solutions (exponential, `Real.parabolicCylinderD` `C > 0` classification, `Complex.weberV`/`weberU` `C < 0`, hyperbolic `n = 2`), and Note 7 (Eqs. (49), (52)) |
| [SolutionHierarchy.lean](Papers/arxiv_2312_07312/SolutionHierarchy.lean) | §4 (Eq. (54)) strict hierarchies `M_(i) ⊂ M_(ii) ⊂ M_(iii)` for both vacuum `R` (`ℝ × S³`) and scalar-coupled `S` (`ℝ × ℝ³`) |

### Reusable Library Support (`PaperLib/`)

- `PaperLib/Analysis/SpecialFunctions/ParabolicCylinderExt.lean`: defines the real Weber
  parabolic cylinder function `Real.parabolicCylinderD` ($p < 0$) via its Laplace–Gaussian
  integral representation, proving strict positivity, $C^\infty$-smoothness, the Weber ODE,
  positive Wronskian, unique basis classification of global $C^2$ solutions, and $D_{-1}(0) =
  \sqrt{\pi/2}$.
- Additional existing `PaperLib` modules used: `WeberAsymptotics`, `LambertW`,
  `LambertWBranches`, `HarmonicCurvature`, `ContractedBianchi`, and `Curvature`.

## Formalization Notes

This section logs all mathematical discrepancies identified between the preprint
`arXiv:2312.07312v1` (Oscar Castillo-Felisola, Bastian Grez, José Perdiguero, and Aureliano
Skirzewski, *Inflationary scenarios in an effective polynomial affine model of gravity*) and
the verified Lean 4 formalization in `Papers.arxiv_2312_07312`.

Each discrepancy below is a minor typographical or algebraic slip whose intended correction holds
under the paper's assumptions. Every item is explicitly disproved in Lean 4 under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), sharply repaired, and carried through all
downstream derivations.

---

### 1. Missing $1 / \mathcal{V}(\phi)$ Factor in Eq. (16) (§2)

- **Printed claim (Eq. (16))**: After defining
  $\mathcal{S}_{\nu\gamma} = (\mathcal{R}_{\nu\gamma} - C\,\partial_\nu \phi \partial_\gamma \phi) / \mathcal{V}(\phi)$
  in Eq. (10), Eq. (16) prints
  $$\mathcal{S}_{tt} = -3(\dot{h} + h^2) - C(\dot{\phi})^2, \qquad \mathcal{S}_{ij} = (\dot{g} + g h + 2\kappa) S_{ij},$$
  omitting the overall factor $1 / \mathcal{V}(\phi)$ (effectively setting $\mathcal{V}(\phi) = 1$).
- **Disproof**: At $\mathcal{V}(\phi) = 2$ on `polarSpacetimeWitness`, Eq. (10) gives
  $\mathcal{S}_{00} = -2 \neq -4$ and $\mathcal{S}_{11} = 4/3 \neq 8/3$, proved in
  `Papers.arxiv_2312_07312.erratum_S_tensor_components_zero_zero_at_two` and
  `Papers.arxiv_2312_07312.erratum_S_tensor_components_succ_succ_at_two` (`PolarChart.lean`).
- **Repair**: Dividing both components by $\mathcal{V}(\phi(t))$ matches Eq. (10) globally
  (`Papers.arxiv_2312_07312.codazziTensorS_polarAnsatzRicci_eq` in `PolarChart.lean`;
  `Papers.arxiv_2312_07312.scalarFieldBilin_apply` in `ScalarFieldParallel.lean`).

---

### 2. Sign Error in Eq. (18) (§3.1.1) and Eq. (25) ($c_0 = 0$, §3.1.2)

- **Printed claim (Eqs. (18), (25))**: For $h(t) = 1 / (t - t_0)$, the source prints
  $$g(t) = -\frac{g_0 - t \kappa (t - 2 t_0)}{t - t_0}.$$
- **Disproof**: For any $\kappa \neq 0$ and $t \neq t_0$, this formula leaves residual $4\kappa$ in
  $\dot{g} + g h + 2\kappa$ (Eq. (17)) and residuals $-4\kappa/(t - t_0)$ and
  $8\kappa/(t - t_0)$ in Eqs. (22)–(23). Proved in
  `Papers.arxiv_2312_07312.vanishingRicciODEs_paper_sol_residual`,
  `Papers.arxiv_2312_07312.not_vanishingRicciODEs_paper_sol`, and
  `Papers.arxiv_2312_07312.not_vanishingRicciODEs_paper_sol_witness` (`VacuumVanishing.lean`),
  and `Papers.arxiv_2312_07312.parallelRicciODEs_zero_paper_residual` and
  `Papers.arxiv_2312_07312.not_parallelRicciODEs_zero_paper_sol` (`VacuumParallel.lean`).
- **Repair**: Changing the sign in the numerator to
  $g(t) = -\frac{g_0 + t \kappa (t - 2 t_0)}{t - t_0}$ solves both the vanishing-Ricci and
  $c_0 = 0$ parallel-Ricci equations for all $t \neq t_0$
  (`Papers.arxiv_2312_07312.vanishingRicciODEs_repair`,
  `Papers.arxiv_2312_07312.vanishingRicciODEs_classify_ne_zero` in `VacuumVanishing.lean`;
  `Papers.arxiv_2312_07312.parallelRicciODEs_zero_repair` in `VacuumParallel.lean`).

---

### 3. Constant-`h` Parallel-Ricci Branch in Eq. (25) ($c_0 = h_0^2$, §3.1.2) Requires $\kappa = 0$

- **Printed claim (Eq. (25))**: For $h(t) = h_0$ ($c_0 = h_0^2$), the source lists
  $g(t) = g_0 e^{2 h_0 t} + \kappa / h_0$ for general $\kappa$.
- **Disproof**: While this solves Eqs. (21)–(22), it leaves residual $6 \kappa h_0$ in
  Eq. (23) whenever $\kappa \neq 0$ and $h_0 \neq 0$; in fact, no differentiable
  function $g$ satisfies the parallel-Ricci system with constant $h = h_0 \neq 0$ when $\kappa \neq 0$.
  Proved in `Papers.arxiv_2312_07312.parallelRicciODEs_const_paper_residual`,
  `Papers.arxiv_2312_07312.not_parallelRicciODEs_const_paper_sol`,
  `Papers.arxiv_2312_07312.not_parallelRicciODEs_const_paper_witness`,
  `Papers.arxiv_2312_07312.not_parallelRicciODEs_const_on`, and
  `Papers.arxiv_2312_07312.not_parallelRicciODEs_const` (`VacuumParallel.lean`).
- **Repair**: The exponential solution $g(t) = g_0 e^{2 h_0 t}$ is an exact parallel-Ricci
  solution when $\kappa = 0$ (`Papers.arxiv_2312_07312.parallelRicciODEs_const_kappa_zero` in
  `VacuumParallel.lean`), matching the specialization later chosen in §3.2.3.

---

### 4. FRW Vacuum Spatial-Curvature Restriction (§3.1.2) and Eq. (28)

- **Printed claim (§3.1.2, Eq. (28))**: The text immediately following Eq. (27) states that
  "the only real and nontrivial scale factor requires that $\kappa = -1$", and Eq. (28) prints
  $a(t) = 0$ for $\kappa = 0$.
- **Disproof**: Both claims conflict with Table 1 in the same section, which exhibits smooth
  everywhere-positive solutions for $\kappa = 1$ ($a(t) = \cosh(qt)/q$ when $\Lambda > 0$) and
  $\kappa = 0$ ($a(t) = 1$ for $\Lambda = 0$ and $a(t) = e^{qt}$ for $\Lambda > 0$; these
  branches are omitted from the $c_1 \neq 0$, $\kappa \le 0$ parametrization in Eq. (27)).
  Proved in `Papers.arxiv_2312_07312.not_only_kappa_neg_one_frwParallelRicciODEs` and
  `Papers.arxiv_2312_07312.not_kappa_zero_frwParallelRicciODEs_only_zero`
  (`VacuumParallelFRW.lean`).
- **Repair**: All six valid entries of Table 1 (`frwParallelRicciODEs_table1_*`), the two
  impossible negative-cosmological-constant branches (`not_frwParallelRicciODEs_kappa_*`), and the
  analytic `sinh` solution (`frwParallelRicciODEs_sinh_sol`) are proved in
  `VacuumParallelFRW.lean`.

---

### 5. Denominator Exponent in Eq. (35) (§3.2.1)

- **Printed claim (Eq. (35))**: In the Riemannian FRW reduction of the
  $\mathcal{S} = 0$ case, the second equation of Eq. (35) prints
  $$\ddot{a} = -2 \frac{\dot{a}^2 + \kappa}{a^2}.$$
- **Disproof**: For $a(t) = 2 e^{-t^2/4}$, $\phi(t) = t/2$, $C = 6$, and $\kappa = 1$ at $t = 0$,
  the FRW connection is Levi-Civita and `vanishingSODEs` holds, yet $\ddot{a}(0) = -1 \neq -1/2$
  and substituting the printed formula leaves residual $1 \neq 0$ in $\dot{g}(0) + g(0) h(0) + 2\kappa$.
  Proved in `Papers.arxiv_2312_07312.erratum_vanishing_s_a_printed` and
  `Papers.arxiv_2312_07312.erratum_vanishing_s_a_residual` (`ScalarFieldParallel.lean`).
- **Repair**: The denominator is $a$ rather than $a^2$, i.e.
  $a \ddot{a} + 2(\dot{a}^2 + \kappa) = 0$ (`Papers.arxiv_2312_07312.vanishingSODEs_frw_iff` and
  `Papers.arxiv_2312_07312.scalarFieldBilin_eq_zero_frw_iff` in `ScalarFieldParallel.lean`).

---

### 6. Scalar-Field Equation with Parallel Ricci Tensor (§3.2.3, Eq. (40))

- **Printed claim (§3.2.3, Eq. (40))**: The displayed equation preceding Eq. (40) prints
  $C \mathcal{V}(\phi)\phi^2 + 3 h_0 \mathcal{V}'(\phi)\dot{\phi} = 0$, and
  Eq. (40) prints
  $$\dot{\phi} + \frac{C}{3 h_0} \left(\frac{\mathcal{V}(\phi)}{\mathcal{V}'(\phi)}\right) \phi^2 = 0.$$
  (Note that the subsequent equations Eqs. (41)–(45) for power-law, quintessence, and
  Starobinsky potentials already use the intended corrected relation.)
- **Disproof**: With $\mathcal{V}(x) = e^{-x}$, $C = 3$, $h_0 = 1$, $g_0 = 1$, and $\phi(t) = t$,
  all field equations, parallel-Ricci equations, and Codazzi-$\mathcal{S}$ equations hold globally
  on $\mathbb{R} \times \mathbb{R}^3$, yet the printed LHSs evaluate to $-3 \neq 0$ and $1 \neq 0$
  at $t = 0$ and also fail at $t = 2$ where $\phi(2) = 2 \neq 0$. Proved in
  `Papers.arxiv_2312_07312.codazziParallelR_printed_eqs_residuals_at_zero` and
  `Papers.arxiv_2312_07312.not_codazziParallelR_printed_eqs` (`ScalarFieldCodazziParallelR.lean`).
- **Repair**: The exact non-trivial ($\dot{\phi} \neq 0$) relation is
  $C \mathcal{V}(\phi)\dot{\phi} + 3 h_0 \mathcal{V}'(\phi) = 0$, or
  $\dot{\phi} + \frac{3 h_0}{C}\frac{\mathcal{V}'(\phi)}{\mathcal{V}(\phi)} = 0$
  (`Papers.arxiv_2312_07312.codazziSODE_parallel_R_const_nontrivial_iff` and
  `Papers.arxiv_2312_07312.codazziSODE_parallel_R_const_quotient_iff` in
  `ScalarFieldCodazziParallelR.lean`).

---

### 7. Omitted $2\kappa$ Terms in Eq. (49) and Eq. (52) (§3.2.3)

- **Printed claim (Eqs. (49), (52))**: Eq. (49) prints
  $\dot{g} + g h = A \mathcal{V}(\phi)$ (omitting $+ 2\kappa$ on the LHS), and consequently
  Eq. (52) prints $\ddot{A} - A(h_0^2 + \mathcal{S}_0 \mathcal{V}(\phi)) = 0$
  (omitting $+ 2\kappa \mathcal{S}_0$). Both formulas hold verbatim when $\kappa = 0$.
- **Disproof**: On the global $\mathbb{R} \times S^3$ witness with $\kappa = 1$, $\mathcal{S}_0 = 1$,
  $C = 1$, $\mathcal{V} = 1$, $h = 0$, $\phi = \mathrm{id}$, $A = 2$, and $g = 0$, all exact
  ansatz compatibility conditions, `codazziSODE`, and global `IsCodazziBilin` hold on
  $\mathbb{R} \times S^3$, yet printed Eq. (49) fails at $t = 0$ with residual
  $-2\kappa = -2$ (`0 ≠ 2`) and printed Eq. (52) fails at $t = 0$ with residual
  $-2\kappa \mathcal{S}_0 = -2$ (`-2 ≠ 0`). Proved in
  `Papers.arxiv_2312_07312.codazziSCompt2_printed_residual`,
  `Papers.arxiv_2312_07312.codazziSEqnA_printed_residual`,
  `Papers.arxiv_2312_07312.not_codazziSCompt2_printed`, and
  `Papers.arxiv_2312_07312.not_codazziSEqnA_printed` (`ScalarFieldCodazziAnsatz.lean`).
- **Repair**: Restoring the spatial-curvature terms gives
  $\dot{g} + g h + 2\kappa = A \mathcal{V}(\phi)$ and
  $\ddot{A} - A(h_0^2 + \mathcal{S}_0 \mathcal{V}(\phi)) + 2\kappa \mathcal{S}_0 = 0$
  for arbitrary $\kappa \in \mathbb{R}$
  (`Papers.arxiv_2312_07312.codazziSAnsatzODEs`,
  `Papers.arxiv_2312_07312.isCodazziBilin_scalarFieldBilin_ansatz_iff`,
  `Papers.arxiv_2312_07312.deriv_deriv_A_of_codazziSAnsatzODEs`, and
  `Papers.arxiv_2312_07312.codazziSAnsatzODEs_of_eqn_A` in `ScalarFieldCodazziAnsatz.lean`).
