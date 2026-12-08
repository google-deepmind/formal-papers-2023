# Formalization of `arXiv:2305.17136v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **A simple approach to nonlinear nonholonomic systems with several examples** by Federico Talamucci (`arXiv:2305.17136v1`).

## Source & Attribution

- **Title**: *A simple approach to nonlinear nonholonomic systems with several examples*
- **Author(s)**: Federico Talamucci
- **Copyright**: Copyright © 2023 Federico Talamucci (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.17136 (`arXiv:2305.17136v1`); arXiv physics.class-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

- **Source file formalized**: `nonolesempi.tex` (`arXiv:2305.17136v1`, 2,030 compiled lines), together with the four companion geometric diagrams (`example234.pdf`, `example5.pdf`, `example678.pdf`, `example9.pdf`). Prose-only expository narrative (Section 1 Introduction and Section 4 Conclusions) introduces no additional theorems beyond the formalized mathematical claims.
- **Namespace & shared carriers**: Every declaration lives strictly inside `namespace Papers.arxiv_2305_17136` and builds directly on canonical Euclidean, calculus, and dynamical-mechanics carriers from `Mathlib` and `PaperLib.Dynamics.Nonholonomic.{Basic,Nonlinear,IntegratingFactor}` plus `PaperLib.Dynamics.NoncanonicalPoisson.Basic`.
- **Axiom & build status**: Every module compiles with zero `sorry` **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems and zero open-conjecture axioms.
- **Statement discrepancies (repairs & counterexamples)**: Where the preprint prints local algebraic, sign, index, mass-factor, or omission discrepancies (such as missing explicit-time/affine terms in the linear Voronec equations, Eqs. (57)–(58); over-counted sums in the acceleration-vector coefficients, Eq. (66); omitted explicit-time terms in Eq. (72); extra/missing factors in Examples 10–15; even-$N$ 3D closure formulas in Example 4; Eq. (33) in Remark 2; Eq. (39) in Remark 4; and special form `(a)` in Section 3.2), the positive theorems prove the repaired equations while explicit genuine-carrier counterexamples under standard Lean axioms refute the literal printed expressions. See `## Formalization Notes` below.

## Module Map

| File | Scope & Source Sections |
| :--- | :--- |
| [`Papers/arxiv_2305_17136/`](Papers/arxiv_2305_17136/) | Root export module importing all 15 leaf modules |
| [`AmbientMechanics.lean`](Papers/arxiv_2305_17136/AmbientMechanics.lean) | §2.1 ambient $\mathbb{R}^{3N}$ particle system (Eqs. (1), (41)), holonomic parametrization (Eqs. (5)–(6)), constraint independence (Eqs. (3), (9)), §2.3 linear constraints (Eqs. (31)–(32)), Remark 4 degree-$p$ affine constraints (Eqs. (38)–(39)) |
| [`VirtualDisplacements.lean`](Papers/arxiv_2305_17136/VirtualDisplacements.lean) | §3 d'Alembert's principle (Eq. (40)), ideal constraints (Eq. (42)), `(HC)`/`(LNC)`/`(NNC)` virtual displacements (Eq. (43)), Četaev subspace pushforward/lift correspondence, Remark 5 (Eq. (44)), projected equations (Eq. (45)) |
| [`KineticProjection.lean`](Papers/arxiv_2305_17136/KineticProjection.lean) | §3.1 kinetic energy (Eq. (46), Remark 6 Eqs. (49)–(50)), restricted kinetic energy $T^*$ (Eqs. (48), (51)), Lagrangian projection identity (Eq. (47)) |
| [`VoronecEquations.lean`](Papers/arxiv_2305_17136/VoronecEquations.lean) | §3.1 derivative interrelations (Eq. (52)), $T \leftrightarrow T^*$ reduction (Eq. (53)), Proposition 1 (Eqs. (54)–(56)), expanded $B_r^\nu$ |
| [`SpecialForms.lean`](Papers/arxiv_2305_17136/SpecialForms.lean) | §3.2 linear Voronec equations (Eqs. (57)–(58)) and time/affine repair, stationary case, Čaplygin coefficient lemmas, special forms (`(a)` + `statementA_counterexample`, `(b)` velocity-only and diagonal quadratic kinetic energy reductions) |
| [`CaplyginSystems.lean`](Papers/arxiv_2305_17136/CaplyginSystems.lean) | §3.2 Čaplygin systems and Čaplygin equations with generalized-force independence and $(q_1, \dots, q_m)$ decoupling / invariance theorems |
| [`AccelerationEquations.lean`](Papers/arxiv_2305_17136/AccelerationEquations.lean) | §3.2 acceleration-vector coefficients (repaired Eq. (66)), second-derivative Voronec equations, Gibbs–Appell acceleration energy $S$ and equivalence, scleronomic/Cartesian reduction (repaired Eq. (72)) |
| [`VelocitySelection.lean`](Papers/arxiv_2305_17136/VelocitySelection.lean) | §3.2 coordinate-permutation framework, four-block velocity splitting, block-structured Jacobian (Eq. (80)), Proposition 2 (Eq. (81)) |
| [`NonlinearConstraintExamples.lean`](Papers/arxiv_2305_17136/NonlinearConstraintExamples.lean) | §2.2 Examples 1–5 (Eqs. (12)–(29), general graph curve $y = g(x)$), `printed_even_closure_counterexample` |
| [`QuadraticConstraints.lean`](Papers/arxiv_2305_17136/QuadraticConstraints.lean) | §2.2 unified homogeneous quadratic kinematic constraint class (Eq. (30)) via `Dynamics.quadraticVelConstraint` and `IsPositiveHomogeneousVel 2` |
| [`LinearConstraintExamples.lean`](Papers/arxiv_2305_17136/LinearConstraintExamples.lean) | §2.4 fixed-direction/two-point linearizations, Examples 6–8, Remark 2 (Eq. (33), `printed_twoPointRodParam_dist_sq_ne`), Example 9 (Eqs. (34)–(37), $h = 1, k = 1$ surface parametrization and flat-plane reductions) |
| [`NonholonomicChains.lean`](Papers/arxiv_2305_17136/NonholonomicChains.lean) | §3.2 nonholonomic chain remark, differentiated velocity equations, and $N = 3$ non-equivalence witness |
| [`MotionExamples.lean`](Papers/arxiv_2305_17136/MotionExamples.lean) | §3.2 worked motion equations: Examples 10–15 (equal-speed, parallel-velocity, perpendicular-velocity, nonholonomic pendulum ODEs, and constant-speed comparison) |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2305_17136/ErrataCounterexamples.lean) | Explicit genuine-carrier counterexamples under all standing hypotheses for even/odd Eq. (39) (Remark 4), Example 4 closure, Eqs. (57)–(58), and Examples 10–11 |
| [`WorkedExampleErrata.lean`](Papers/arxiv_2305_17136/WorkedExampleErrata.lean) | Explicit genuine-carrier counterexamples under all standing physical, rank, and regularity hypotheses for Examples 12–15, Eq. (66), and Eq. (72) |

## Key Formalized Results

### Section 2: Mathematical Model & Kinematic Constraint Classes

- **Holonomic reduction & rank theorem (Eq. (9))**: `Papers.arxiv_2305_17136.reducedConstraint`, `Papers.arxiv_2305_17136.velJacobian_reducedConstraint_eq_mul`, `Papers.arxiv_2305_17136.rank_velJacobian_reducedConstraint_eq`, `Papers.arxiv_2305_17136.rank_velJacobian_reducedConstraint_nonvacuity`.
- **Linear & affine degree-`p` explicit forms (Eqs. (31)–(32), Remark 4 Eqs. (38)–(39))**: `Papers.arxiv_2305_17136.explicitLinearAlpha_iff_linearConstraint`, `Papers.arxiv_2305_17136.affineDegreeConstraint_iff_decoupled`, `Papers.arxiv_2305_17136.affineDegreeConstraint_decoupled_iff`, `Papers.arxiv_2305_17136.affineDegreeConstraint_iff_root`.
- **Nonlinear examples (Examples 1–5, Eq. (30))**:
  - Example 1 (Eq. (12)): `Papers.arxiv_2305_17136.constSpeedConstraint_iff_explicit`, `Papers.arxiv_2305_17136.rank_velJacobian_constSpeedConstraint`.
  - Example 2 (Eqs. (13)–(14)): `Papers.arxiv_2305_17136.sameSpeedConstraint_iff_alpha`, `Papers.arxiv_2305_17136.rank_velJacobian_sameSpeedConstraint`.
  - Example 3 (Eqs. (15)–(18)): `Papers.arxiv_2305_17136.parallelVelConstraint_iff_crossProduct_zero`, `Papers.arxiv_2305_17136.parallelVelConstraint_iff_explicit`, `Papers.arxiv_2305_17136.rank_velJacobian_parallelVelConstraint`.
  - Example 4 (Eqs. (19)–(25)): `Papers.arxiv_2305_17136.rank_velJacobian_perpVelConstraint`, `Papers.arxiv_2305_17136.perpVelConstraint_even_closure_iff`, `Papers.arxiv_2305_17136.perpVelConstraint_odd_closure_iff`, `Papers.arxiv_2305_17136.planarPerpChain_even_closure`, `Papers.arxiv_2305_17136.planarPerpChain_odd_no_closure`.
  - Example 5 (Eqs. (26)–(29)): `Papers.arxiv_2305_17136.intersectionPoint_on_line_iff`, `Papers.arxiv_2305_17136.graphIntersectionConstraint`, `Papers.arxiv_2305_17136.normalLines_on_graph_iff`, `Papers.arxiv_2305_17136.nonolPendConstraint_iff_explicit`.
  - Quadratic class (Eq. (30), `QuadraticConstraints.lean`): `Papers.arxiv_2305_17136.sameSpeedConstraint_eq_quadraticVelConstraint`, `Papers.arxiv_2305_17136.parallelVelConstraint_eq_quadraticVelConstraint`, `Papers.arxiv_2305_17136.perpVelConstraint_eq_quadraticVelConstraint`, `Papers.arxiv_2305_17136.nonolPendConstraint_eq_quadraticVelConstraint`.
- **Linear examples (Examples 6–9, Remark 2 Eq. (33), Eqs. (34)–(37), Section 3.2 nonholonomic chains)**:
  - Examples 6–8 & rod parametrization (Remark 2, Eq. (33)): `Papers.arxiv_2305_17136.ex6_I`–`ex6_III`, `Papers.arxiv_2305_17136.twoPointRodParam_dist_sq`, `Papers.arxiv_2305_17136.ex7_I`–`ex7_IV`, `Papers.arxiv_2305_17136.ex8_I`–`ex8_III`.
  - Example 9 (spatial & surface pursuit, Eqs. (34)–(37)): `Papers.arxiv_2305_17136.freePursuitConstraint_iff_explicitLinearAlpha`, `Papers.arxiv_2305_17136.surfacePursuit_iff_purssupexpl`, `Papers.arxiv_2305_17136.det_surfacePursuitVelMatrix_pursuitProj_eq_zero`, `Papers.arxiv_2305_17136.surfacePursuit_param_reduction_g2`, `Papers.arxiv_2305_17136.surfacePursuit_param_reduction_g1`, `Papers.arxiv_2305_17136.surfacePursuit_flat_plane_constraints`, `Papers.arxiv_2305_17136.surfacePursuit_flat_plane_param`.
  - Nonholonomic chains (Section 3.2, `NonholonomicChains.lean`): `Papers.arxiv_2305_17136.nonholonomicChainConstraints_orthogonality`, `Papers.arxiv_2305_17136.deriv_chain_orthogonality_eq`, `Papers.arxiv_2305_17136.nonholonomicChain_olprob_not_imp_ichain`.

### Section 3: Equations of Motion & Worked Examples

- **Virtual displacements & d'Alembert equations (Eqs. (40)–(45))**: `Papers.arxiv_2305_17136.partialDeriv_explicitVel_eq_nncTangentVec`, `Papers.arxiv_2305_17136.pushforward_mem_cetaevSubspace_eq_nncVirtualDisp`, `Papers.arxiv_2305_17136.baralphaalpha_iff_vel_mem_nncVirtualDisp`, `Papers.arxiv_2305_17136.hcEquationsOfMotion_of_newton`, `Papers.arxiv_2305_17136.lncEquationsOfMotion_of_newton`, `Papers.arxiv_2305_17136.nncEquationsOfMotion_of_newton`.
- **Kinetic projection & Proposition 1 (Eqs. (46)–(56))**: `Papers.arxiv_2305_17136.restrictedKineticEnergy_eq_quadratic`, `Papers.arxiv_2305_17136.dotProduct_deriv_momentum_nncTangentVec_eq`, `Papers.arxiv_2305_17136.velPartial_eq_partialDeriv_restrictedFn_sub`, `Papers.arxiv_2305_17136.posPartial_eq_partialDeriv_restrictedFn_sub`, `Papers.arxiv_2305_17136.voronecEquations_of_newton`, `Papers.arxiv_2305_17136.voronecCoeff_eq_expanded`.
- **Linear, Čaplygin, and special forms (Section 3.2, Eqs. (57)–(58))**: `Papers.arxiv_2305_17136.linearVoronecEquations_of_newton`, `Papers.arxiv_2305_17136.linearHomogStationaryVoronecEquations_of_newton`, `Papers.arxiv_2305_17136.caplyginReducedLHS_eq`, `Papers.arxiv_2305_17136.caplyginEquations_of_newton`, `Papers.arxiv_2305_17136.caplyginEquations_invariant_natAdd`, `Papers.arxiv_2305_17136.voronecLHS_eq_statementA_iff`, `Papers.arxiv_2305_17136.voronecEquations_velOnly_of_newton`, `Papers.arxiv_2305_17136.deriv_partialDeriv_restrictedFn_sub_eq`, `Papers.arxiv_2305_17136.diagQuad_voronecEquations_of_newton`.
- **Acceleration equations, Gibbs–Appell, and Cartesian reduction (Section 3.2, Eqs. (66), (72))**: `Papers.arxiv_2305_17136.accelVoronecEquations_of_newton`, `Papers.arxiv_2305_17136.gibbsAppellEquations_iff_nncEquations`, `Papers.arxiv_2305_17136.gibbsAppellEquations_of_newton`, `Papers.arxiv_2305_17136.accelCoeffG_cartesian`, `Papers.arxiv_2305_17136.accelCoeffG_cartesian_scleronomic`.
- **Selection of independent velocities (Proposition 2, Eqs. (80)–(81))**: `Papers.arxiv_2305_17136.velChangeJacobianT_reindex_eq_fromBlocks`, `Papers.arxiv_2305_17136.permutedNNC_equations_eq_mulVec`, `Papers.arxiv_2305_17136.voronecEquationsResidual_permuted_eq_mulVec`.
- **Worked motion examples (Examples 10–15)**: `Papers.arxiv_2305_17136.ex10_equationsOfMotion`, `Papers.arxiv_2305_17136.ex11_equationsOfMotion`, `Papers.arxiv_2305_17136.ex12SameSpeed_equationsOfMotion`, `Papers.arxiv_2305_17136.ex12Parallel_equationsOfMotion`, `Papers.arxiv_2305_17136.ex13_equationsOfMotion`, `Papers.arxiv_2305_17136.ex14_equationsOfMotion`, `Papers.arxiv_2305_17136.ex15_equationsOfMotion_via_accel`, `Papers.arxiv_2305_17136.ex15_equationsOfMotion_via_voronec`.

## Formalization Notes

This section records the statement discrepancies and minor typographical or index variations observed between the compiled preprint `nonolesempi.tex` (`arXiv:2305.17136v1`, Federico Talamucci, *A simple approach to nonlinear nonholonomic systems with several examples*) and the verified Lean 4 formalization in `namespace Papers.arxiv_2305_17136`.

Every discrepancy listed below is a localized statement or transcription issue: all positive propositions, derivations, and worked motion equations of the paper hold in repaired form and are proved in full under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), accompanied by explicit, standard-Lean-axiom counterexamples constructed on genuine carriers satisfying all standing hypotheses of the paper.

### Part 1: Statement Discrepancies with Counterexamples & Repairs

1. **Even-`N` 3D perpendicular-chain closure formulas (`nonolesempi.tex:550-556`, Example 4, `arXiv:2305.17136v1`)**:
   - *Printed statement*: For even $N \ge 4$, lines 551–556 print
     $$\dot{y}_N = \dot{x}_N \frac{\dot{z}_1 \dot{x}_{N-1} - \dot{x}_1 \dot{z}_{N-1}}{\dot{y}_1 \dot{z}_{N-1} - \dot{y}_N \dot{z}_{N-1}}, \qquad \dot{z}_N = \dot{x}_N \frac{\dot{y}_1 \dot{x}_{N-1} - \dot{x}_1 \dot{y}_{N-1}}{\dot{y}_1 \dot{z}_{N-1} - \dot{y}_N \dot{z}_{N-1}},$$
     using $\dot{y}_N \dot{z}_{N-1}$ in both denominators and the negated numerator $\dot{y}_1 \dot{x}_{N-1} - \dot{x}_1 \dot{y}_{N-1}$ for $\dot{z}_N$.
   - *Repaired statement*: The cross-product linear system $(\dot{P}_1 \times \dot{P}_{N-1})_0 = \dot{y}_1 \dot{z}_{N-1} - \dot{z}_1 \dot{y}_{N-1} \neq 0$ yields denominator $\dot{y}_1 \dot{z}_{N-1} - \dot{z}_1 \dot{y}_{N-1}$ and numerator $\dot{x}_1 \dot{y}_{N-1} - \dot{y}_1 \dot{x}_{N-1}$ for $\dot{z}_N$ (`Papers.arxiv_2305_17136.perpVelConstraint_even_closure_iff` in `NonlinearConstraintExamples.lean`).
   - *Counterexamples*: `Papers.arxiv_2305_17136.printed_even_closure_counterexample` (`NonlinearConstraintExamples.lean`) and `Papers.arxiv_2305_17136.ex4_closure_formula_counterexample` (`ErrataCounterexamples.lean`, with all particle velocities nonzero, $(\dot{P}_1 \times \dot{P}_3)_0 \neq 0$, and nonzero printed denominator).

2. **Planar perpendicular-chain closure vs. dimension reduction (`nonolesempi.tex:568`, Example 4, `arXiv:2305.17136v1`)**:
   - *Printed statement*: Discussion at line 568 (following line 565) notes the failure of $\dot{P}_{2j-1} \wedge \dot{P}_{2j+1} \neq \mathbf{0}$ for planar chains and states that even-$N$ closure is automatically fulfilled.
   - *Formalization note*: In the planar $y = 0$ chain with even $N \ge 4$ and nonzero velocities, $(\dot{P}_1 \times \dot{P}_3)_0 = 0$ indeed holds and closure $\dot{P}_1 \cdot \dot{P}_N = 0$ holds automatically across a one-parameter family scaling $\dot{P}_N$, so the independent velocity count remains $m = N + 1$ with no dimension reduction (`Papers.arxiv_2305_17136.planarPerpChain_even_closure` and `Papers.arxiv_2305_17136.ex4_planar_closure_no_dim_drop`).

3. **Two-point planar rod parametrization (`nonolesempi.tex:761`, Remark 2, Eq. (33), `arXiv:2305.17136v1`)**:
   - *Printed statement*: Eq. (33) (line 761) prints $y_1 = q_2 + \frac{\ell}{2} \cos q_3$ instead of $y_1 = q_2 + \frac{\ell}{2} \sin q_3$.
   - *Repaired statement*: Replacing $\cos q_3$ by $\sin q_3$ in $y_1$ preserves $|P_1 - P_2|^2 = \ell^2$ (`Papers.arxiv_2305_17136.twoPointRodParam`, `Papers.arxiv_2305_17136.twoPointRodParam_dist_sq` in `LinearConstraintExamples.lean`).
   - *Counterexample*: `Papers.arxiv_2305_17136.printed_twoPointRodParam_dist_sq_ne` (`LinearConstraintExamples.lean`).

4. **Affine degree-`p` explicit constraint (`nonolesempi.tex:975`, Remark 4, Eq. (39), `arXiv:2305.17136v1`)**:
   - *Printed statement*: Eq. (39) in Remark 4 prints $\dot{q}_{m+\nu}^p = (\pm 1)^{p+1}(\dots)^{1/p}$, leaving exponent $p$ on the left-hand side and writing sign factor $(\pm 1)^{p+1}$ (which yields $\pm 1$ for even $p$, where the discrepancy is the leftover $p$-th power on the left-hand side, and collapses to $+1$ for odd $p$, failing on negative $\dot{q}_{m+\nu}$ and negative right-hand sides).
   - *Repaired statement*: For Eq. (38) with an invertible dependent $\zeta$-block, the solved explicit velocity satisfies $\dot{q}_{m+\nu} = \pm (\dots)^{1/p}$ for even $p$ and $\dot{q}_{m+\nu} = \mathrm{sgn}(\dots) |\dots|^{1/p}$ for odd $p$ (`Papers.arxiv_2305_17136.affineDegreeConstraint_iff_decoupled`, `Papers.arxiv_2305_17136.affineDegreeConstraint_decoupled_iff`, and `Papers.arxiv_2305_17136.affineDegreeConstraint_iff_root` in `AmbientMechanics.lean`).
   - *Counterexamples*: `Papers.arxiv_2305_17136.constrexplaff_counterexample` ($p = 2$) and `Papers.arxiv_2305_17136.constrexplaff_odd_counterexample` ($p = 3$) in `ErrataCounterexamples.lean`.

5. **Linear Voronec equations (`nonolesempi.tex:1288-1304`, Section 3.2, Eqs. (57)–(58), `arXiv:2305.17136v1`)**:
   - *Printed statement*: Eq. (57) drops the $t$-argument from $b_{r,j}^\nu(q_1, \dots, q_n)$, and Eq. (58) omits both the explicit time-derivative term $\partial_t \alpha_{\nu,r}$ (present in $B_r^\nu$ at line 1285) and the affine shift $\beta_\nu$ contributions from Eq. (32).
   - *Repaired statement*: The full rheonomic affine `(LNC)` Voronec equations are proved in `Papers.arxiv_2305_17136.linearVoronecEquations_of_newton`, and the literal Eq. (58) display is proved verbatim in the homogeneous stationary case (`Papers.arxiv_2305_17136.linearHomogStationaryVoronecEquations_of_newton`, `SpecialForms.lean`).
   - *Counterexamples*: `Papers.arxiv_2305_17136.voronec_literal_time_counterexample` (time-dependent homogeneous `(LNC)` system) and `Papers.arxiv_2305_17136.voronec_literal_affine_counterexample` (stationary affine `(LNC)` system) in `ErrataCounterexamples.lean`.

6. **Example 10 restricted kinetic energy and second motion equation (`nonolesempi.tex:1317, 1333-1334`, `arXiv:2305.17136v1`)**:
   - *Printed statement*: Line 1317 omits mass $M_2$ on the second term $\frac{1}{2}(1 + \alpha_{2,2}^2)\dot{q}_2^2$ of $T^*$; lines 1333–1334 print an extra factor $M_2$ and $\dot{q}_1^2$ in $-M_2 \frac{1}{q_1 - q_2} M_2 (1 + \alpha_{2,2}^2) \dot{q}_1^2$.
   - *Repaired statement*: Including $M_2$ in $T^*$ (`Papers.arxiv_2305_17136.ex10_restrictedKineticEnergy`) and replacing the second term by $-M_2 \frac{1+\alpha_{2,2}^2}{q_1 - q_2} \dot{q}_1 \dot{q}_2$ (`Papers.arxiv_2305_17136.ex10_equationsOfMotion` in `MotionExamples.lean`) restores exact agreement with Newton's laws.
   - *Counterexamples*: `Papers.arxiv_2305_17136.ex10_restrictedKE_literal_counterexample` and `Papers.arxiv_2305_17136.ex10_eq2_literal_counterexample` (`ErrataCounterexamples.lean`).

7. **Special form statement `(a)` (`nonolesempi.tex:1423-1425`, Section 3.2, `arXiv:2305.17136v1`)**:
   - *Printed statement*: Asserts that $T = T(\dot{q}_1, \dots, \dot{q}_n)$ alone eliminates $-\sum_{\nu=1}^k \frac{\partial T^*}{\partial q_{m+\nu}} \frac{\partial \alpha_\nu}{\partial \dot{q}_r}$ from Eq. (54) (Proposition 1).
   - *Repaired statement*: Because $T^*$ substitutes $q$-dependent functions $\alpha_\nu(q, \dot{q}_1, \dots, \dot{q}_m, t)$, $\partial_{q_{m+\nu}} T^*$ vanishes in general only when $\alpha_\nu$ is also independent of $q_{m+\nu}$ (exact iff condition in `Papers.arxiv_2305_17136.voronecLHS_eq_statementA_iff` and sufficient condition in `Papers.arxiv_2305_17136.voronecLHS_statementA_of_indep_natAdd`, `SpecialForms.lean`).
   - *Counterexample*: `Papers.arxiv_2305_17136.statementA_counterexample` (`SpecialForms.lean`).

8. **Example 11 prescribed-speed equations (`nonolesempi.tex:1498-1501, 1504`, `arXiv:2305.17136v1`)**:
   - *Printed statement*: Lines 1498 and 1501 print right-hand sides $\pm g \dot{q}_1 R$ and $\pm g \dot{q}_2 R$ (for $R = C^2 - \dot{q}_1^2 - \dot{q}_2^2$), and line 1504 writes multiplication factor $R^2/M$.
   - *Repaired statement*: Multiplying the diagonal quadratic Voronec equations in Section 3.2 by $R / M$ yields right-hand sides $\pm g \dot{q}_1 \sqrt{R}$ and $\pm g \dot{q}_2 \sqrt{R}$ (`Papers.arxiv_2305_17136.ex11_equationsOfMotion` in `MotionExamples.lean`).
   - *Counterexample*: `Papers.arxiv_2305_17136.ex11_rhs_literal_counterexample` (`ErrataCounterexamples.lean`).

9. **Example 12 equal-speed second equation (`nonolesempi.tex:1519-1520`, Section 3.2, `arXiv:2305.17136v1`)**:
   - *Printed statement*: Line 1519 omits mass $M^{(r)}$ in $-\frac{\dot{q}_r}{R^{(r)}} \frac{dR^{(r)}}{dt}$ for $r = 4, \dots, 2N + 1$, and line 1520 writes generalized force index $q_{2N+r}$.
   - *Repaired statement*: Retaining $M^{(r)}$ in the second left-hand-side term and indexing the coupled dependent coordinate $q_{2N + 2 + j}$ with 0-based offset $j = \lfloor (r - 4)/2 \rfloor$ (equivalently $q_{2N + \lfloor r/2 \rfloor}$) yields the exact equations (`Papers.arxiv_2305_17136.ex12SameSpeed_equationsOfMotion` in `MotionExamples.lean`).
   - *Counterexample*: `Papers.arxiv_2305_17136.ex12_samevel_eq2_literal_counterexample` (`WorkedExampleErrata.lean`).

10. **Example 13 two-particle perpendicular-velocity equations (`nonolesempi.tex:1614-1621`, `arXiv:2305.17136v1`)**:
    - *Printed statement*: Equations 2–5 repeat $\mathcal{F}^{(q_1)}$ on the right-hand side (with $\mathcal{F}^{(_6)}$ at line 1621), and equation 3 prints $+M_2 \frac{\alpha_1}{\dot{q}_3} \frac{d\alpha_1}{dt}$ on the left-hand side.
    - *Repaired statement*: Equation $r$ ($r = 1, \dots, 5$) has active force $\mathcal{F}^{(q_r)}$ on the right-hand side, and equation 3 has $-M_2 \frac{\alpha_1}{\dot{q}_3} \frac{d\alpha_1}{dt}$ (`Papers.arxiv_2305_17136.ex13_equationsOfMotion` in `MotionExamples.lean`).
    - *Counterexample*: `Papers.arxiv_2305_17136.ex13_literal_counterexample` (`WorkedExampleErrata.lean`).

11. **Acceleration-vector coefficients (`nonolesempi.tex:1678-1694`, Section 3.2, Eq. (66), `arXiv:2305.17136v1`)**:
    - *Printed statement*: Single-index sums (`g_{r,m+\nu}\partial_{\dot{q}_j}\alpha_\nu + g_{m+\nu,j}\partial_{\dot{q}_r}\alpha_\nu` in $C_r^j$, `2\xi_{j,m+\nu,m+\mu}\alpha_\nu + g_{m+\nu,m+\mu}\partial_{q_j}\alpha_\nu + 2\eta_{j,m+\mu}` in $E_r^j$, and `2\eta_{m+\nu,m+p}\alpha_\nu + g_{m+\nu,m+p}\partial_t\alpha_\nu + \zeta_{m+p}` in $G_r$) are enclosed inside multi-index sums $\sum_{\nu,\mu=1}^k$ or $\sum_{\nu,\mu,p=1}^k$, over-counting by factors $k$ or $k^2$ when $k \ge 2$.
    - *Repaired statement*: Separating single-sum and double-sum contributions yields `Papers.arxiv_2305_17136.accelCoeffC`, `Papers.arxiv_2305_17136.accelCoeffE`, and `Papers.arxiv_2305_17136.accelCoeffG` (`AccelerationEquations.lean`), proven equivalent to d'Alembert and Gibbs–Appell (`Papers.arxiv_2305_17136.accelVoronecEquations_of_newton`).
    - *Counterexample*: `Papers.arxiv_2305_17136.coeffcdef_literal_overcount_counterexample` (`WorkedExampleErrata.lean`, $k = 2$).

12. **Cartesian acceleration remainder coefficient (`nonolesempi.tex:1752-1755`, Section 3.2, Eq. (72), `arXiv:2305.17136v1`)**:
    - *Printed statement*: Omits $\sum_{\nu=1}^k M^{(m+\nu)} (\partial_t \alpha_\nu) (\partial_{\dot{q}_r} \alpha_\nu)$ from $G_r$.
    - *Repaired statement*: `Papers.arxiv_2305_17136.accelCoeffG_cartesian` includes the explicit time-derivative term, and `Papers.arxiv_2305_17136.accelCoeffG_cartesian_scleronomic` verifies the printed expression when $\partial_t \alpha_\nu = 0$ (`AccelerationEquations.lean`).
    - *Counterexample*: `Papers.arxiv_2305_17136.coeffrid_time_counterexample` (`WorkedExampleErrata.lean`).

13. **Example 14 nonholonomic pendulum `\Psi` (`nonolesempi.tex:1795`, `arXiv:2305.17136v1`)**:
    - *Printed statement*: Line 1795 omits the factor $\dot{q}_3$ multiplying $(b\dot{q}_1 - a\dot{q}_2)(\dots)$ and prints $D - \frac{N}{D}\dot{q}_3$ inside the inner parentheses.
    - *Repaired statement*: Multiplying $(b\dot{q}_1 - a\dot{q}_2)(\dots)$ by $\dot{q}_3$ and replacing $D - \frac{N}{D}\dot{q}_3$ by $D + \frac{N^2}{D}$ (`Papers.arxiv_2305_17136.ex14Psi`, `Papers.arxiv_2305_17136.ex14_equationsOfMotion` in `MotionExamples.lean`) yields the exact second-order ODEs.
    - *Counterexample*: `Papers.arxiv_2305_17136.ex14_psi_literal_counterexample` (`WorkedExampleErrata.lean`).

14. **Example 15 constant-speed comparison (`nonolesempi.tex:1810, 1825`, Section 3.2, `arXiv:2305.17136v1`)**:
    - *Printed statement*: Line 1810 prints an extra mass factor $M$ in the numerator of $C_i^i = M\left(1 + \frac{M\dot{q}_i^2}{C^2 - \dot{q}_1^2 - \dot{q}_2^2}\right)$, and line 1825 repeats $\mathcal{F}^{(q_1)}$ on the right-hand side of equation 2 of the constant-speed system.
    - *Repaired statement*: $C_i^i = M(1 + \dot{q}_i^2 / R)$ and equation 2 has $\mathcal{F}^{(q_2)}$ on the right-hand side (`Papers.arxiv_2305_17136.ex15_cartesianCoeffC`, `Papers.arxiv_2305_17136.ex15_equationsOfMotion_via_accel` in `MotionExamples.lean`).
    - *Counterexample*: `Papers.arxiv_2305_17136.ex15_literal_counterexample` (`WorkedExampleErrata.lean`).

### Part 2: Typographical & Notation Notes

The following localized index, subscript, or prose typos in `nonolesempi.tex` (`arXiv:2305.17136v1`) do not affect the formalized definitions or theorem statements, which follow the intended meanings:

- `nonolesempi.tex:282`: prose writes "the last $h$ are purely kinematic" (meaning $k = r - h$).
- `nonolesempi.tex:340`: prose writes "selection of $n - k$ variables" (meaning $k = n - m$ dependent velocities).
- `nonolesempi.tex:371-372`: writes $-C(t)$ for $-C^2(t)$ and $m = 1$ for $m = 2$ (Example 1).
- `nonolesempi.tex:423, 427`: Eq. (14) (Example 2) prints $\dot{y}_7^2$ and $\dot{y}_{2N+1}^2$ for $\dot{q}_7^2$ and $\dot{q}_{2N+1}^2$ (repaired in `Papers.arxiv_2305_17136.sameSpeedConstraint_iff_alpha`).
- `nonolesempi.tex:459`: prints $k = 2(N-2)$ and $3N - 2(N-2) = N + 2$ (meaning $k = 2(N-1)$ as at line 465, Example 3).
- `nonolesempi.tex:581`: lists $\dot{y}_1$ for $\dot{z}_1$ among independent velocities of the planar $y = 0$ chain (Example 4).
- `nonolesempi.tex:659`: subscript $f_{h+1}$ instead of $f_{h+j}$ (Section 2.3).
- `nonolesempi.tex:817`: writes "statement $III$ fails" in the translational discussion where statement $IV$ is meant (Example 7).
- `nonolesempi.tex:1084`: the mobility-free comparison expression derived from Eq. (11) minus $\partial_t \mathbf{X}$ misprints $\partial \alpha_\nu / \partial \dot{q}_r$ (with unbound index $r$) instead of $\alpha_\nu$ (Remark 5, Eq. (44)).
- `nonolesempi.tex:1111, 1120`: subscript $\dot{q}_\nu$ instead of $\dot{q}_{m+\nu}$ in Eq. (45).
- `nonolesempi.tex:1132`: prose $T = \sum_{i=1}^N m_i \dot{\mathbf{x}}_i^2$ omits the factor $1/2$ (present in Eq. (46) at line 1135).
- `nonolesempi.tex:1166-1167`: lists $(\dot{q}_1, \dots, \dot{q}_n)$ instead of $(\dot{q}_1, \dots, \dot{q}_m)$ as velocity arguments to $\alpha_1, \dots, \alpha_k$ in Eq. (48).
- `nonolesempi.tex:1254, 1469`: prints $\dot{q}_{k+1}, \dots, \dot{q}_n$ instead of $\dot{q}_{m+1}, \dots, \dot{q}_n$.
- `nonolesempi.tex:1284`: summation index $\sum_{r=1}^m b_{r,j}^\nu \dot{q}_j$ instead of $\sum_{j=1}^m$ (Section 3.2).
- `nonolesempi.tex:1309, 1314`: prints $y_2 = \_4$ for $y_2 = q_4$ and $k - 2$ for $k = 2$ (Example 10).
- `nonolesempi.tex:1355, 1361`: second component of the nonholonomic chain constraints and first line of the following system (Section 3.2) print $(x_i - x_{i-1})$ instead of $(x_i - x_{i+1})$ (repaired in `Papers.arxiv_2305_17136.nonholonomicChainCoeff` in `NonholonomicChains.lean`).
- `nonolesempi.tex:1482`: subscript $M^{(\nu)} \alpha_\nu^2$ instead of $M^{(m+\nu)} \alpha_\nu^2$ in the Cartesian restricted kinetic energy expression (Section 3.2).
- `nonolesempi.tex:1510`: cites Eq. (18) instead of Eq. (14) (Example 12).
- `nonolesempi.tex:1595`: prints $\mathcal{F}^{(q{N+1+j})}$ missing the subscript underscore (Example 12).
- `nonolesempi.tex:1736`: prints $= 1, \dots, m$ omitting $r$ (Section 3.2).
- `nonolesempi.tex:1763`: omits velocity dots in $(b q_1 - a q_2)$ inside $N$ and $D$ (Example 14; repaired in `Papers.arxiv_2305_17136.nonolPendN`, `Papers.arxiv_2305_17136.nonolPendD`).
- `nonolesempi.tex:1807, 1830`: prints lowercase $m$ alongside $M$ for the single-particle mass (Example 15).
- `nonolesempi.tex:1833`: prints $\frac{\partial^2 \alpha_1}{\partial \dot{q}_i^2} \ddot{q}_1$ instead of $\frac{\partial^2 \alpha_1}{\partial \dot{q}_i \partial \dot{q}_1} \ddot{q}_1$ (Example 15; repaired in `Papers.arxiv_2305_17136.ex15_equationsOfMotion_via_voronec`).
- `nonolesempi.tex:1877`: the four-block velocity splitting (Section 3.2) prints $\alpha_{\sigma_{h+1}}^{(\sigma)}, \dots, \alpha_{\sigma_k}^{(\sigma)}$ with extraneous $\sigma$ subscripts (repaired in `Papers.arxiv_2305_17136.velChangeMap_eq_of_le`).
- `nonolesempi.tex:1926`: Eq. (81) (Proposition 2) writes $\sum_{i=1}^m$ instead of $\sum_{r=1}^m$ on the right-hand side (repaired in `Papers.arxiv_2305_17136.voronecEquationsResidual_permuted_eq`).
