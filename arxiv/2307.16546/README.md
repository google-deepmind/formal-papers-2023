# Formalization of *An Overconstrained Vertical Darboux Mechanism* (`arXiv:2307.16546v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *An Overconstrained Vertical Darboux Mechanism*
- **Author(s)**: Johannes Siegele, Martin Pfurner
- **Copyright**: Copyright © 2023 Johannes Siegele, Martin Pfurner (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.16546 (`arXiv:2307.16546v1`); arXiv cs.RO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory formalizes the mathematical definitions, motion-polynomial factorizations, closure
eliminations, operation-mode decompositions, and concrete parameter regimes of `arXiv:2307.16546v1`
(`4rc.tex`, Sections 2–4) inside `namespace Papers.arxiv_2307_16546`.

## Shared Mathematical Carriers

- **Shared mathematical carriers**: Built on canonical dual quaternions `ℍ[R[ε]]`, spatial
  rotations on `EuclideanSpace ℝ (Fin 3)`, dual quaternion motion polynomials, projective/affine
  Study kinematics, and vertical Darboux motion polynomials in:
  - `PaperLib.Algebra.Quaternion.DualQuaternion` (`Quaternion.dualNumberEquiv`, Study's quadric),
  - `PaperLib.Algebra.Quaternion.SpatialRotation` (`Quaternion.mkVec`, `Quaternion.vecPart`,
    `Quaternion.ofVec`, `Quaternion.rotateVec`),
  - `PaperLib.Algebra.Quaternion.MotionPolynomial` (`Quaternion.conjPoly`, `Quaternion.normPoly`,
    `Quaternion.evalPoly`, `Quaternion.IsMotionPolynomial`, `Quaternion.projPointEmbed`,
    `Quaternion.studyAct`, `Quaternion.studyActAffine`, `Quaternion.isMotionPolynomial_X_sub_C_iff`,
    `Quaternion.linearMotionPoly_rotation_fixes_plucker_axis`,
    `Quaternion.linearMotionPoly_translation_eq`),
  - `PaperLib.Algebra.Quaternion.DarbouxMotion` (`Quaternion.verticalDarbouxPoly`,
    `Quaternion.studyActAffine_verticalDarbouxPoly`,
    `Quaternion.verticalDarbouxPoly_planar_trajectory`,
    `Quaternion.verticalDarbouxPoly_eq_mul_three_motion_iff`,
    `Quaternion.verticalDarbouxPoly_not_mul_three_motion`).

## Module Guide

| File | Coverage (`4rc.tex`) | Highlights |
| :--- | :--- | :--- |
| `Papers/arxiv_2307_16546/Defs.lean` | §§3.1, 4.1–4.2 | Dual quaternion constructor `dqMk`, factors `P4Poly`, `QPoly` (`QPaperPoly`), `y1Coeff`, `y2Coeff`, `P3Poly`, `TPoly`, generic/special `(P₁, P₂)`, `cJointElem`, `couplerEval`, `chainEval`, `FirstClosureCondition`, `SecondClosureCondition`, and coordinate/evaluation APIs. |
| `Papers/arxiv_2307_16546/Factorization.lean` (`Factorization/{DarbouxDecomp,RightSquareFactor,QuotientQ,FactorTP3,CircularUniqueness,GenericFactors,SpecialFactors,InitialMode}.lean`) | §3 & §3.1 (lines 240–326) | Translation–rotation decomposition of `verticalDarbouxPoly`, uniqueness of the repeated right factor `P₄` (`right_square_factor_verticalDarbouxPoly_eq_P4Poly`) + monic linear `b = c = 0` sharpness witness (`exists_right_square_factor_degenerate`), quotient `Q` and circular translation `T` uniqueness (`y1_y2_unique_of_circular_translation`), generic and special 5-factor identities `(X^2 + 1) M = P₁ P₂ P₃ P₄^2`, and initial 4RC operation mode (`verticalDarboux_initial_operation_mode`). |
| `Papers/arxiv_2307_16546/FirstAssemblyMode.lean` (`FirstAssemblyMode/{Helpers,ResultantF,Mode2DarbouxDef,Polynomials,TProd,Elimination,Mode1,Mode2Polys,Mode2CJoint,Mode2Solution,Classification}.lean`) | §4.1 (lines 349–403) | Closure elimination (`v₁ = v₂`, `τ`, `s`, `(v₁ - v₃) F = 0`), Mode 1 vertical Darboux motion, Mode 2 necessity and complete generic classification (`firstClosure_mode2_necessity_generic`, `firstClosure_generic_iff`), vertical Darboux × quadratic rotation decomposition (`mode2_cJoint_eq_darboux_mul_rot`, `firstMode_secondSolution_generic`, `firstMode_secondSolution_special`), and Figure 1 (left) witness (`firstMode_fig1_left_witness`). |
| `Papers/arxiv_2307_16546/Mode2Trajectory.lean` | §4.1 (line 391) | Reduced degree-six rational point trajectories of Mode 2 (`mode2TrajDen`, `mode2TrajNum0`, `mode2TrajNum1`, `mode2TrajNum2`, `mode2_trajectory_degree_six`) with coprimality (`IsCoprime`) and exact `natDegree = 6` off the third axis. |
| `Papers/arxiv_2307_16546/FirstAssemblySpecial.lean` | §4.1 (lines 404–430) | Special locus `b^2 + c^2 = 4(q₁^2 + q₂^2)`: factorization of `firstModeF` (`firstModeF_special_eq`, `firstModeF_special_eq_zero_iff`), Modes 3 and 4 vertical-axis rotations and complete special-locus classification (`firstClosure_special_modes34`, `firstClosure_special_modes34_necessity`, `firstClosure_special_mode2_necessity`, `firstClosure_special_iff`), reduction of Mode 2 to `conjPoly (mode2DarbouxPoly b c)` (`mode2_special_reduces_to_darboux`), and four-mode Figure 1 (right) witness (`firstMode_fig1_right_witness`). |
| `Papers/arxiv_2307_16546/SecondAssemblyMode.lean` (`SecondAssemblyMode/{CircleCondition,SpecialElimination,Modes12,Mode12Factorization,Mode12Parts,Mode12Coords,Mode12Trajectory,Mode3Classification}.lean`) | §4.2 (lines 434–504) | Third-axis reversal (`secondClosureCondition_reverses_third_axis`), circle-condition necessity (`secondClosure_forces_circle_condition`, `secondClosure_forces_circle_condition_witness`, `secondClosure_existence_necessity_generic`), elimination (`v₂ = -1/v₁`, `τ`, `s`, `(bv₄ - c)(v₃^2 - 2v₃v₄ - 1) = 0`), Modes 1 and 2 quadratic roots and horizontal circular coupler motion (`couplerEval_mode12_circular_trajectory`), Mode 3 biquadratic equation (`secondClosure_mode3_iff`), `(q₁, q₂)`-invariance (`secondClosure_special_indep_q`), and Figure 2 witnesses (`fig2_left_witness`, `fig2_right_witness`). |
| `Papers/arxiv_2307_16546/` | Umbrella export | Re-exports all six modules of `Papers.arxiv_2307_16546`. |

## Formalization Notes

This section records minor typographical sign, exponent, and scalar-factor notes encountered while
formalizing `4rc.tex` (Johannes Siegele and Martin Pfurner, *An
Overconstrained Vertical Darboux Mechanism*, `arXiv:2307.16546v1`), along with the corresponding
Lean 4 declarations inside `namespace Papers.arxiv_2307_16546`.

---

### 1. Dual `j`-Component Sign in the Degree-3 Quotient `Q` (`4rc.tex`, line 274, `arXiv:2307.16546v1`)

- **Printed formula (`4rc.tex:274`)**: After dividing `(t^2 + 1) M` on the right by
  `P₄^2 = (t - k - ε(q₁ i + q₂ j))^2`, the quotient is displayed as
  $$Q = (t^2 + 1)(t + \mathbf{k}) + \varepsilon\bigl(bt - c + 2t(q_1 t + q_2)\mathbf{i} - 2t(q_2 t + q_1)\mathbf{j} - t(bt - c)\mathbf{k}\bigr).$$
- **Formalization note**: Expanding `P₄(t)^2 = (t^2 - 1) - 2t k - 2ε t(q₁ i + q₂ j)` (so the
  `(i, j)` dual part of `(t^2 + 1)(t + k) * (-2ε t(q₁ i + q₂ j))` equals
  `-2ε t(t^2 + 1)((q₁ t - q₂) i + (q₂ t + q₁) j)`) gives `Q` the dual `j`-component
  `+ 2t(q₂ t - q₁) j` rather than `- 2t(q₂ t + q₁) j` (the `t^2 j` coefficient has the opposite sign
  when `q₂ ≠ 0`).
- **Lean declarations (`Factorization/QuotientQ.lean`, `Defs.lean`)**:
  - `QPoly` uses `+ 2t(q₂ t - q₁) j` and satisfies `(X^2 + 1) * verticalDarbouxPoly b c = QPoly b c q₁ q₂ * P4Poly q₁ q₂ ^ 2` unconditionally (`mul_P4Poly_sq_eq`).
  - `QPaperPoly` encodes the literal printed expression; `QPaperPoly_mul_P4Poly_sq_iff` proves that
    `(X^2 + 1) * verticalDarbouxPoly b c = QPaperPoly b c q₁ q₂ * P4Poly q₁ q₂ ^ 2` holds if and
    only if `q₂ = 0`, and `QPaperPoly_erratum_counterexample` exhibits non-degenerate parameters
    `(b, c, q₁, q₂) = (1, 2, 0, 1)` where equality fails.

---

### 2. Sign Convention for `z` in `[z₁, z₂]` on `b^2 + c^2 - 4q₁^2 - 4q₂^2 = 0` (`4rc.tex`, lines 313, 317, and 461, `arXiv:2307.16546v1`)

- **Printed formulas (`4rc.tex:313, 317, 461`)**: On the special locus `b^2 + c^2 - 4q₁^2 - 4q₂^2 = 0`,
  line 313 parametrizes `[z₁, z₂] = z [b q₂ + c q₁, -b q₁ + c q₂]` in
  `P₂ = t + 2((bq₁ - cq₂) i + (bq₂ + cq₁) j)/(b^2 + c^2) - ε(z₁ i + z₂ j + z₃ k)`, line 317 writes
  the dual `(i, j)` part of `P₁` as `-ε ((b^2 + c^2) z - 2c)/(b^2 + c^2) ((bq₂ + cq₁) i - (bq₁ - cq₂) j)`,
  and line 461 writes the second assembly-mode shift as
  `s = (z(b^2 + c^2)(v₁^2 + 1) + 2bv₁ - 2c) / (2(v₁^2 + 1))`.
- **Formalization note**: In `P₁(t) P₂(t)`, the linear dual coefficient in `t` equals `d_{P₁} + d_{P₂}`.
  For `d_{P₁} + d_{P₂}` to be independent of the free parameter `z` (matching `TPoly`), the `z`
  terms in `d_{P₁}` and `-ε(z₁ i + z₂ j + z₃ k)` must cancel, which requires `[z₁, z₂] = -z [b q₂ + c q₁, -b q₁ + c q₂]`. Under this negated `[z₁, z₂]` convention, both the displayed formula for `P₁`
  (line 317) and the displayed formula for `s` (line 461) hold as printed.
- **Lean declarations (`Defs.lean`, `Factorization/SpecialFactors.lean`, `SecondAssemblyMode/SpecialElimination.lean`)**:
  - `z1Special` and `z2Special` define `z₁ = -z(bq₂ + cq₁)` and `z₂ = -z(-bq₁ + cq₂)`, for which
    `P1SpecialPoly_mul_P2SpecialPoly`, `secondClosure_elimination`, and
    `secondModeS_corrected_consistency` hold.
  - `z1SpecialPaper` and `z2SpecialPaper` retain the unnegated `[z₁, z₂]` of line 313;
    `P1SpecialPoly_erratum_counterexample` refutes `P₁ P₂ = TPoly` at
    `(b, c, q₁, q₂, z, z₃) = (3, 4, 3/2, 2, 1, 5)`, and `secondModeS_erratum_counterexample`
    refutes `SecondClosureCondition` with `secondModeS` at
    `(b, c, q₁, q₂, z, z₃) = (3, 4, 3/2, 2, 5, 1)` and `(v₁, v₂, v₃, v₄) = (-1, 1, 2, 4/3)`.

---

### 3. Quadratic Term `b t^2` in the Mode 2 Rotation Polynomial (`4rc.tex`, line 398, , `arXiv:2307.16546v1`)

- **Printed formula (`4rc.tex:398`)**: Equation `(2)` displays the
  quadratically parametrized rotation around the third coordinate axis in the second operation mode
  of the first assembly as
  $$-(bt - 2ct - b)(b^2 + c^2 + 4q_1^2 + 4q_2^2) + (ct^2 + 2bt - c)(b^2 + c^2 - 4q_1^2 - 4q_2^2)\mathbf{k}.$$
- **Formalization note**: The first factor omits the exponent `2` on `bt`, which should read
  `bt^2 - 2ct - b` so that the polynomial has degree `2` in `t` with orthogonal quadratic factors
  `bt^2 - 2ct - b` and `ct^2 + 2bt - c`.
- **Lean declarations (`FirstAssemblyMode/{Polynomials,Mode2Solution,Classification}.lean`)**:
  - `mode2RotPoly` uses `-(b t^2 - 2 c t - b)(b^2 + c^2 + 4q₁^2 + 4q₂^2) + ...` and satisfies
    `mode2_cJoint_eq_darboux_mul_rot`, `firstMode_secondSolution_generic`, and
    `firstMode_secondSolution_special`.
  - `mode2RotPaperPoly` encodes the literal `bt - 2ct - b` expression, and
    `mode2RotPaperPoly_erratum_counterexample` proves at
    `(b, c, q₁, q₂, z₁, z₂, v₁) = (1, 2, 1, 0, 0, 0, 3)` that neither scalar proportionality with
    `cJointElem` nor conjugate scalar proportionality with `couplerEval` holds.

---

### 4. Scalar Factor `2(b^2 + c^2)` in the Special-Locus Resultant Factor `F` (`4rc.tex`, line 407, `arXiv:2307.16546v1`)

- **Printed formula (`4rc.tex:407`)**: Substituting `b^2 + c^2 - 4q₁^2 - 4q₂^2 = 0` into `F`
  (, lines 362–372), line 407 writes
  $$F = (b v_1^2 - 2 c v_1 - b)(c v_1 v_3 + b v_1 + b v_3 - c).$$
- **Formalization note**: Substituting `4(q₁^2 + q₂^2) = b^2 + c^2` directly into the polynomial
  `F` of lines 362–372 (`firstModeF`) produces the constant factor `2(b^2 + c^2)`, which is divided
  off implicitly when describing the zero set `F = 0` for `(b, c) ≠ (0, 0)`.
- **Lean declarations (`FirstAssemblySpecial.lean`)**:
  - `firstModeF_special_eq` proves the exact polynomial identity
    `firstModeF b c q₁ q₂ v₁ v₃ = 2 * (b^2 + c^2) * (b v₁^2 - 2 c v₁ - b) * (c v₁ v₃ + b v₁ + b v₃ - c)`.
  - `firstModeF_special_eq_zero_iff` proves equivalence of the zero sets whenever `b ≠ 0 ∨ c ≠ 0`,
    and `firstModeF_special_paper_counterexample` records that the unscaled polynomials differ as
    functions at `(b, c, q₁, q₂, v₁, v₃) = (3, 4, 3/2, 2, 0, 0)`.
