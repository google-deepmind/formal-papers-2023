# Comparison Theorem for Infinite-Dimensional Linear Impulsive Systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Comparison theorem for infinite-dimensional linear impulsive systems* by Vladyslav Bivziuk, Sergey Dashkovskiy, and Vitalii Slynko (`arXiv:2308.05615v1`, `math.DS`, submitted 2023-08-10; source: `revision.tex`).

## Formalization Notes

Source analyzed: `revision.tex` (*Comparison theorem for infinite-dimensional linear impulsive systems*, Vladyslav Bivziuk, Sergey Dashkovskiy, Vitalii Slynko, `arXiv:2308.05615v1`, submitted 2023-08-10).

All counterexamples below are verified in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with all standing hypotheses intact.

### 1. Base case of the unbounded nested commutator (`revision.tex:194`)

- **Note**: In Section 3 (`revision.tex:194`), the inductive definition of the unbounded nested commutators $\{B, A^m\}$ prints `"Let {B, A^0} := A."`, whereas the bounded prototype immediately above (`revision.tex:191`) uses $\{D, C^0\} := D$, and Lemma 1 (Eq. (6) at `revision.tex:220`, Eq. (7) at `revision.tex:230`, and the $N=0$ step at `revision.tex:274–277`) requires $\{B, A^0\} := B$ so that $B T_t x = T_t B x + \dots$ at $m = 0$.
- **Counterexample (`CommutatorAlgebra.lean`)**: `Papers.arxiv_2308_05615.erratum1_baseCase_A_counterexample` constructs $X = \mathbb{C}$, $A = -I$, and $B = 2I$, verifying every hypothesis of Lemma 1 (`IsPazySectorial`, closed $B$, $B D(A) \subseteq D(A)$, inductive commutators $Q_m$ starting from $Q_0 := A$, and the commutator resolvent bound Eq. (5)), yet at $t = 1$, $x = 1$:
  $$B(T_1 1) = 2e^{-1} \neq -e^{-1} = T_1 \sum_{m=0}^{\infty} \frac{1^m}{m!} Q_m 1.$$
- **Formalization**: Define `nestedCommutator A B 0 := B` (`CommutatorAlgebra.lean`), matching `revision.tex:191` and validating Lemma 1 (`hadamard_sectorial_formula`), Theorem 1 (`comparisonTheorem`), and Proposition 1 (`proposition1`).

### 2. Matrix norm $\lVert\mathbf{B}\mathbf{P}_0\rVert$ vs $\lVert\mathbf{B}^{\mathrm{T}}\mathbf{P}_0\rVert$ in Eq. (20) (`revision.tex:568`)

- **Note**: In Section 5 (`revision.tex:565–571`), the matrix inequality Eq. (20) prints the cross-term coefficient $2\omega\lVert\mathbf{B}\mathbf{P}_0\rVert$ (`printedMIneq`), whereas the Lyapunov jump calculation immediately following (`revision.tex:581, 584`) uses $2\omega\lVert\mathbf{B}^{\mathrm{T}}\mathbf{P}_0\rVert$ arising from $2\int_0^\ell (\mathbf{B}z)^{\mathrm{T}}\mathbf{P}_0(\mathbf{G}_k z)\,dy = 2\int_0^\ell z^{\mathrm{T}}(\mathbf{B}^{\mathrm{T}}\mathbf{P}_0)(\mathbf{G}_k z)\,dy$. When $\mathbf{B}$ and $\mathbf{P}_0$ do not commute, $\lVert\mathbf{B}\mathbf{P}_0\rVert$ can be strictly smaller than $\lVert\mathbf{B}^{\mathrm{T}}\mathbf{P}_0\rVert$, so the printed inequality fails to ensure jump decrease (`revision.tex:585`) or comparison-system stability (Eq. (16)–(17), Proposition 1).
- **Counterexamples (`ParabolicMatrix.lean`)**:
  - `Papers.arxiv_2308_05615.erratum2_jump_inequality_counterexample` constructs $2 \times 2$ real matrices $(\mathbf{A}, \mathbf{B}, \mathbf{P}_0, \mathbf{G})$ with $\mathbf{P}_0 \succ 0$ and $\lVert\mathbf{G}\rVert \le \omega$ satisfying `printedMIneq` for $\ell = \pi$, $\mu = 1$, $\theta = 1$, $\omega = 1/20$, yet $v^{\mathrm{T}}\mathbf{P}(\theta)v = e^2 < 121/16 = ((\mathbf{B} + \mathbf{G})v)^{\mathrm{T}}\mathbf{P}_0((\mathbf{B} + \mathbf{G})v)$, violating `revision.tex:585`.
  - `Papers.arxiv_2308_05615.erratum2_comparison_instability_counterexample` exhibits $2 \times 2$ parameters with $\lVert\mathbf{G}\rVert \le \omega(\mathbf{B}, \mathbf{A}, \chi_{\max})$ satisfying `printedMIneq` for which the discrete comparison map $\bigl((\mathbf{B} + \mathbf{G})\exp(\theta(\mathbf{A} - \frac{\pi^2\mu^2}{\ell^2}\mathbf{I}))\bigr)^k v$ diverges to $+\infty$ in norm as $k \to \infty$.
- **Formalization**: `repairedMIneq` (`ParabolicMatrix.lean`) replaces $\lVert\mathbf{B}\mathbf{P}_0\rVert$ with $\lVert\mathbf{B}^{\mathrm{T}}\mathbf{P}_0\rVert$, matching `revision.tex:581, 584` and proving `jump_quadratic_strict_lt_of_repairedMIneq`, `repairedMIneq_implies_spectralRadius_lt`, `comparison_asympStable_of_repairedMIneq`, `proposition1`, and the `2 × 2` example `ex_repairedMIneq` (where $\mathbf{P}_0 = \mathbf{I}$, so both expressions coincide).

### 3. Contour ray $\Gamma_1$ parameterization in the proof of Lemma 1 (`revision.tex:242`)

- **Note**: In the proof of Lemma 1, the contour $\Gamma(r, \psi) = \Gamma_1 \cup \Gamma_2 \cup \Gamma_3$ (`revision.tex:241–246`) writes $\Gamma_1(r, \psi) = \{\lambda = -s e^{i\psi} \mid s \in (-\infty, -r]\}$ alongside $\Gamma_3(r, \psi) = \{s e^{i\psi} \mid s \in (r, \infty)\}$. Because $-s \ge r > 0$ for $s \in (-\infty, -r]$, the printed expression $-s e^{i\psi}$ lies on the closed upper ray $\{u e^{i\psi} \mid u \ge r\}$ rather than the intended lower ray $\{u e^{-i\psi} \mid u \ge r\}$ actually used in the integral estimate at `revision.tex:322`.
- **Counterexample (`Sectorial.lean`)**: `Papers.arxiv_2308_05615.erratum3_gamma1_ray_counterexample` proves that for every $r > 0$ and $\psi \in (\pi/2, \pi)$, every point $-s e^{i\psi}$ ($s \le -r$) equals `Complex.sectorRay ψ (-s)` with strictly positive imaginary part, whereas the lower ray `Complex.sectorRay (-ψ) u` ($u \ge r$) has strictly negative imaginary part and the lower arc endpoint `gammaArcPt r (-ψ)` ($= r e^{-i\psi}$) does not lie on the printed set $\Gamma_1$.
- **Formalization**: `gammaTruncIntegral` and `gammaIntegral` (`Sectorial.lean`) parameterize $\Gamma_1$ as the lower ray `Complex.sectorRay (-ψ) s` ($= s e^{-i\psi}$, $s \in [r, \infty)$), matching `revision.tex:322` and yielding `dunfordTaylorOp_eq_semigroupOfPazy`.

## Source & Attribution

- **Title**: *Comparison theorem for infinite-dimensional linear impulsive systems*
- **Author(s)**: Vladyslav Bivziuk, Sergey Dashkovskiy, Vitalii Slynko
- **Copyright**: Copyright © 2023 Vladyslav Bivziuk, Sergey Dashkovskiy, Vitalii Slynko (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.05615v1 (`arXiv:2308.05615v1`, submitted 2023-08-10); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: All mathematical definitions, constructions, lemmas, propositions, theorems, remarks, and the `2 × 2` numerical example from Sections 2–5 (`revision.tex:139–609`) are formalized inside `namespace Papers.arxiv_2308_05615` with zero `sorry`s. Section 6 (*Conclusion*, `revision.tex:611–614`) is prose-only commentary on future research directions ($C_0$-semigroup extensions and weaker commutator conditions) and adds no formal claims.
- **Generalization in Proposition 1**: In Section 5 (`revision.tex:590`), Proposition 1 lists both the spectral-radius bound $r_\sigma(\mathbf{B}e^{\theta\mathbf{A}}) < e^{\pi^2 \mu^2 \theta / \ell^2}$ and the matrix inequality Eq. (20). Because `repairedMIneq_implies_spectralRadius_lt` derives that spectral-radius bound directly from `repairedMIneq`, `proposition1` omits the redundant spectral-radius hypothesis while proving it holds in `parabolicNumericalExample_unstable_subsystems`.
- **Formalization notes**: Three statement/proof discrepancies identified in `revision.tex` are documented with verified counterexamples and repairs in `## Formalization Notes`.

## Module Map

Package modules: [Papers/arxiv_2308_05615/](Papers/arxiv_2308_05615/)

| Module | Source Section | Key Declarations |
|:--- |:--- |:--- |
| [Sectorial.lean](Papers/arxiv_2308_05615/Sectorial.lean) | §2–§3 (`revision.tex:159–178, 234–250`) | `pazySector`, `IsPazySectorial`, `semigroupOfPazy`, `dunfordTaylorOp`, `dunfordTaylorOp_eq_semigroupOfPazy`, `erratum3_gamma1_ray_counterexample` |
| [ImpulsiveSystems.lean](Papers/arxiv_2308_05615/ImpulsiveSystems.lean) | §2, §4 (`revision.tex:142–157, 464–470`) | `IsADTSchedule`, `IsADTPlusSchedule`, `chiSeq`, `JumpPreservesDomain`, `tvImpulsiveSol`, `impulsiveSol`, `IsImpulsiveAsympStable` |
| [CommutatorAlgebra.lean](Papers/arxiv_2308_05615/CommutatorAlgebra.lean) | §3 (`revision.tex:181–226, 257–288`) | `boundedNestedCommutator`, `hadamard_exp_formula`, `nestedCommutator`, `HasNestedCommutators`, `HasNestedCommutatorBound`, `erratum1_baseCase_A_counterexample` |
| [CommutatorContour.lean](Papers/arxiv_2308_05615/CommutatorContour.lean) | §3 (`revision.tex:208–364`) | `closed_apply_gammaIntegral`, `dunford_resolvent_pow_eq`, `hadamard_finite_expansion_zero`, `hadamard_remainder_tendsto_zero`, `hadamard_sectorial_formula` (**Lemma 1**) |
| [ComparisonJump.lean](Papers/arxiv_2308_05615/ComparisonJump.lean) | §4 (`revision.tex:367–439`) | `nestedCommutatorSemigroupOp`, `nestedCommutator_domain_eq_top_of_bound`, `comparisonConvergenceCond`, `HadamardSeriesWellPosed`, `hadamardSeriesOp`, `comparisonJumpSeq`, `comparisonPlusJumpSeq` |
| [ComparisonTheorem.lean](Papers/arxiv_2308_05615/ComparisonTheorem.lean) | §4 (`revision.tex:379–458`) | `comparison_stability_core`, `comparisonTheorem` (**Theorem 1**) |
| [ComparisonRemark.lean](Papers/arxiv_2308_05615/ComparisonRemark.lean) | §4 Remark (`revision.tex:460–478`) | `comparisonTheorem_adtPlus`, `hadamardSeriesWellPosed_of_group`, `comparisonTheorem_group` |
| [ParabolicMatrix.lean](Papers/arxiv_2308_05615/ParabolicMatrix.lean) | §5 (`revision.tex:513–609`) | `matL2Norm`, `matNestedCommutator`, `matOmega`, `parabolicMatrixFlow`, `hasDerivAt_parabolicMatrixFlow`, `repairedMIneq`, `repairedMIneq_implies_spectralRadius_lt`, `erratum2_jump_inequality_counterexample`, `erratum2_comparison_instability_counterexample`, `exA_not_hurwitz`, `exB_not_schur`, `ex_repairedMIneq` |
| [ParabolicSpaces.lean](Papers/arxiv_2308_05615/ParabolicSpaces.lean) | §5 (`revision.tex:480–504, 538–546`) | `ParabolicL2Space`, `ParabolicComplexL2`, `realEmbL2`, `conjL2`, `matLpOp`, `matComplexLpOp`, `vecDirichletLaplacianL2`, `isSelfAdjoint_vecDirichletLaplacianL2`, `poincare_vecDirichletLaplacianL2` |
| [ParabolicOperator.lean](Papers/arxiv_2308_05615/ParabolicOperator.lean) | §5 (`revision.tex:480–519`) | `parabolicRealOp`, `parabolicComplexOp`, `isPazySectorial_parabolicComplexOp`, `nestedCommutator_parabolicComplexOp`, `hasNestedCommutatorBound_parabolicComplexOp`, `comparisonConvergenceCond_parabolicComplexOp`, `hadamardMatrixTail`, `hadamardSeriesOp_parabolicComplexOp_apply` |
| [ParabolicLyapunov.lean](Papers/arxiv_2308_05615/ParabolicLyapunov.lean) | §5 (`revision.tex:520–588`) | `exists_uniform_rho_of_repairedMIneq`, `parabolicRealLyapunov`, `parabolicLyapunov`, `exists_coercivity_parabolicLyapunov`, `parabolicLyapunov_semigroup_le`, `comparison_asympStable_of_repairedMIneq` |
| [ParabolicStability.lean](Papers/arxiv_2308_05615/ParabolicStability.lean) | §5 (`revision.tex:480–609`) | `parabolicRealSemigroup`, `parabolicRealSemigroup_generator_eq`, `proposition1_complex`, `proposition1` (**Proposition 1**), `parabolicNumericalExample_asympStable`, `parabolicNumericalExample_unstable_subsystems`, `parabolicNumericalExample_nonvacuous` |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2308_05615
lake exe axioms --module Papers.arxiv_2308_05615
```
