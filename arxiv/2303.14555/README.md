# Area Formula for Spherical Polygons via Prequantization (`arXiv:2303.14555v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Albert Chern and Sadashige Ishida, *Area formula for spherical polygons via prequantization* (`arXiv:2303.14555v3`, DOI `10.1137/23m1565255`).

## Source & Attribution

- **Title**: *Area formula for spherical polygons via prequantization*
- **Author(s)**: Albert Chern, Sadashige Ishida
- **Copyright**: Copyright © 2024 Albert Chern, Sadashige Ishida (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.14555v3 (`arXiv:2303.14555v3`); DOI: https://doi.org/10.1137/23m1565255; *SIAM Journal on Applied Algebra and Geometry*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace isolation**: All paper-specific declarations live inside `namespace Papers.arxiv_2303_14555`.
- **Mathematical coverage**: All definitions, propositions, lemmas, theorems, corollaries, remarks, and Appendix A proofs from Sections 1–4 of `main.tex` are formalized on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`Metric.sphere`, `Circle`, `AddCircle (4 * Real.pi)`, `Matrix.specialOrthogonalGroup (Fin 3) ℝ`, `TauCeti.sphereAreaForm`, `TauCeti.circleAngularForm`, `TauCeti.pathIntegral`, `TauCeti.integralTopForm`). For Section 5 (*Numerical examples*), Lean formalizes the exact parametric curves (planar and spherical cardioid, figure-eight knot, trefoil knot, and non-Frenet exponential-spiral space curve), smoothness and regularity theorems, cusp asymptotics (`-cos(4π/n) → -1`), infinite Frenet oscillation, uniform polygon discretizations, smooth/polygonal total torsion, and the Hopf total-torsion formulas; the floating-point convergence plots (Figure 5.2) and decimal approximations (`-0.5423`, `2.2250`) reported in Section 5 are numerical experiments in the article rather than mathematical theorems.
- **Statement discrepancies**: Five statement discrepancies in the compiled source text (and their sharp repaired formulations plus compiling counterexamples) are documented in [Formalization Notes](#formalization-notes).

## Module Map

### Supporting Reusable Library Modules (`PaperLib/Geometry/Lie/`)

- `PaperLib.Geometry.Lie.SpecialOrthogonalGroup` ([SpecialOrthogonalGroup.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Lie/SpecialOrthogonalGroup.lean)): Smooth real Lie group structure on `Matrix.specialOrthogonalGroup n ℝ` via left-translated Cayley charts respecting Mathlib's product topology on matrices (scoped under `Matrix.SpecialOrthogonalGroup.CayleyManifold`), universal $C^r$ smoothness criteria, and tangent range $P\mathfrak{so}(n)$.
- `PaperLib.Geometry.Lie.SpinorCover` ([SpinorCover.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Lie/SpinorCover.lean)): Scoped three-dimensional manifold and Lie group structure on `SO(3)` (`Matrix.SpecialOrthogonalGroup.SO3Manifold`), cross-product Lie algebra isomorphism $\mathbb{R}^3 \simeq \mathfrak{so}(3)$, smooth two-sheeted quaternionic spinor double cover `Quaternion.sphereToSO3 : S³ → SO(3)`, and smooth diffeomorphism `UT(S²) ≃ₘ SO(3)`.

### Paper Modules (`Papers/arxiv_2303_14555/`)

- [Papers/arxiv_2303_14555/](Papers/arxiv_2303_14555/): Root umbrella importing all twelve paper modules.
- [PrequantumBundle.lean](Papers/arxiv_2303_14555/PrequantumBundle.lean): Smooth principal `Circle`-bundles (`IsSmoothPrincipalCircleBundle`), fundamental vertical fields, `Circle`-connection `1`-forms (`IsCircleConnectionOneForm`), horizontal curves (`IsHorizontalCurve`), and prequantum circle bundles (`IsPrequantumBundle`).
- [LiftedGreen.lean](Papers/arxiv_2303_14555/LiftedGreen.lean): Oriented closed unit disk (`unitDiskOrientation`), lifted Green's theorem (`IsPrequantumBundle.lifted_greens_theorem`), planar prequantum benchmark on `TrivialCircleBundle ℂ`, and planar polygonal shoelace identity + unit-square sign discrepancy (`sum_pathIntegral_complexXDy_unitSquare`).
- [Dihedral.lean](Papers/arxiv_2303_14555/Dihedral.lean): Quaternionic Hopf map (`hopfMap`), `hopfCircleAction`, `fiberRatio`, minimal-rotation dihedral quaternions (`dihedralSphere`), unique rotation axis (`exp_half_dihedralAxis`, `dihedralAxis_unique`), global piecewise lift (`choiceOfLift`), and exact three-dihedral product identity.
- [HopfPrequantum.lean](Papers/arxiv_2303_14555/HopfPrequantum.lean): Quaternion dot-cross formula for `TauCeti.sphereAreaForm`, non-exactness on `S²` (`not_exists_mextDeriv_eq_sphereAreaForm`), smooth principal `Circle`-bundle structure of `hopfMap`, and prequantum curvature identity $d\alpha = \pi^* \sigma$ (`mextDeriv_hopfOneForm`, `isPrequantumBundle_hopf`).
- [SegmentIntegral.lean](Papers/arxiv_2303_14555/SegmentIntegral.lean): Geodesic great-circle arcs (`greatCircleArc`), unique horizontal lifts (`horizontalLiftArc`, `eq_horizontalLiftArc_of_isHorizontalCurve`), Hopf segment integral modulo `4π` (`pathIntegral_hopfOneForm_lift_mod_four_pi`), branch-cut real formula, and winding-lift counterexample (`exists_lift_pathIntegral_hopfOneForm_ne_two_mul_arg`).
- [SO3Prequantum.lean](Papers/arxiv_2303_14555/SO3Prequantum.lean): Principal `Circle`-bundle structure on `so3Proj : SO(3) → S²`, prequantum connection `1`-form `so3OneForm` (`mextDeriv_so3OneForm`, `isPrequantumBundle_so3`), exterior angles (`exteriorAngle`), geodesic Darboux frames (`geodesicSO3Frame`), and corner-sum integral `-∑ᵢ ϑᵢ`.
- [Cardioid.lean](Papers/arxiv_2303_14555/Cardioid.lean): Stereographic spherical cardioid cusp tangent reversal, superlinear edge decay, `-cos(4π / n) → -1` normal dot product (`tendsto_inner_normalized_cross_sphericalCardioid_cusp`), and non-Frenet exponential-spiral curve with infinite transverse sign changes (`exists_infinite_sign_changes_nonFrenetUnitVelocity`).
- [SphericalPolygon.lean](Papers/arxiv_2303_14555/SphericalPolygon.lean): Oriented spherical polygons (`SphericalPolygon`), smooth piecewise geodesic loops (`polygonLoop`), existence of smooth spanning disks (`exists_isSpanningSurface`), well-defined signed area modulo `4π` (`signedArea`), and prequantum loop formulas (`signedArea_eq_sum_pathIntegral_hopfOneForm`).
- [GirardExcess.lean](Papers/arxiv_2303_14555/GirardExcess.lean): Spinor pullback `π₁^* η = α` (`mpullback_sphereToSO3_so3OneForm`), Girard spherical excess theorem (`two_mul_arg_fiberRatio_three_dihedral_eq_girard`), pole-lift decomposition, and unsigned triangle area sign-error counterexamples (`paperUnsignedTriangleArea_ne_girardUnsignedArea_wedge`, `octant_barycenter_paperPoleSum_ne_mod_four_pi`).
- [HopfAreaFormula.lean](Papers/arxiv_2303_14555/HopfAreaFormula.lean): Main Hopf fibration polygon area formula (`SphericalPolygon.signedArea_eq_sum_two_mul_arg_dihedral`), continuous mod-`4π` group homomorphism (`doubleArgModFourPi`) and vertex-gauge invariance (`sum_doubleArgModFourPi_smul_eq`), global lift (`signedArea_eq_sum_choiceOfLift`), horizontal-lift holonomy (`signedArea_eq_two_mul_arg_horizontalLift`), Girard pole recovery (`signedArea_eq_sum_girardUnsignedArea`), and octant/collapsed-digon benchmarks.
- [TotalTorsion.lean](Papers/arxiv_2303_14555/TotalTorsion.lean): Uniform curve discretization (`discretizeSphericalCurve`, `discretizeSpaceCurve`), smooth spherical-curve area, space-curve total torsion (`totalTorsionCurve`), polygonal total torsion (`SpacePolygon.totalTorsion`), planar square benchmark, regularity of figure-eight and trefoil knots, and Hopf total-torsion formulas (`SpacePolygon.totalTorsion_eq_two_pi_sub_sum_dihedral`).
- [GaussBonnetSpinor.lean](Papers/arxiv_2303_14555/GaussBonnetSpinor.lean): Smooth `SO(3)` Darboux loop (`darbouxSO3Loop`), `±1` spinor monodromy dichotomy (`darbouxSpinorStep_len_eq_or_neg`), half-fiber `2π` jump (`pathIntegral_darbouxSpinor_neg_monodromy_jump`), Gauss–Bonnet formula under `-1` monodromy (`signedArea_eq_two_pi_sub_sum_exteriorAngle_of_neg_monodromy`, instantiated on `octantPolygon`), and rational figure-eight `+1`-monodromy counterexample (`figEightPolygon_ne_gaussBonnet_formula`).

## Key Statement Summary

| Source Statement | Lean 4 Declaration | Notes |
| :--- | :--- | :--- |
| Def. 2.1 (Prequantum bundle) | `IsPrequantumBundle` | Explicit `Circle`-action, `c • α` connection form, `dα = π^* β` |
| Prop. 2.2 (Lifted Green's theorem) | `IsPrequantumBundle.lifted_greens_theorem` | Stokes lift on oriented disk `D²` |
| Prop. 2.3 (Hopf prequantum bundle) | `isPrequantumBundle_hopf` | Proved via quaternion calculus (`dα = π^* σ`) |
| Cor. 2.4 (Hopf line-integral area) | `SphericalPolygon.signedArea_eq_sum_pathIntegral_hopfOneForm` | Spanning disk constructed via radial-dihedral lift |
| Prop. 3.2 (Horizontal lift on `S³`) | `isHorizontalCurve_horizontalLiftArc`, `eq_horizontalLiftArc_of_isHorizontalCurve` | Exponential `exp(vt/2) q` horizontal lift & uniqueness |
| Lem. 3.3 (Hopf segment integral) | `pathIntegral_hopfOneForm_lift_mod_four_pi` | Repaired modulo `4π`; real version with branch-cut guard ([Formalization Notes](#formalization-notes) §2) |
| Thm. 3.4 (Hopf polygon area formula) | `SphericalPolygon.signedArea_eq_sum_two_mul_arg_dihedral` | Modulo `4π` in `AddCircle (4 * Real.pi)` |
| Cor. 3.5 (Horizontal-lift area formula) | `SphericalPolygon.signedArea_eq_two_mul_arg_horizontalLift` | Single closing fiber-ratio holonomy |
| Prop. 4.1 (`SO(3)` prequantum bundle) | `isPrequantumBundle_so3` | `dη = π₂^* σ` on `SO(3)` |
| Eq. (1.1) (Gauss–Bonnet formula) | `signedArea_eq_two_pi_sub_sum_exteriorAngle_of_neg_monodromy` | Requires `-1` spinor monodromy ([Formalization Notes](#formalization-notes) §3) |
| Eq. (4.5) (Pole-triangulation formula) | `SphericalPolygon.signedArea_eq_sum_girardUnsignedArea` | Uses `2π - ∑ ϑᵢ` Girard excess ([Formalization Notes](#formalization-notes) §4–5) |
| Sec. 5.1–5.3 (Curves & Total Torsion) | `Cardioid.lean`, `TotalTorsion.lean` | Analytical properties + Hopf total-torsion bridge |

## Verification

Verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with `lake build`, `lake exe runLinter`, `lake exe module-system`, and `lake exe axioms` scoped to `Papers.arxiv_2303_14555` and the supporting `PaperLib.Geometry.Lie` modules.

## Formalization Notes

This section records five mathematical statement discrepancies identified while formalizing
Albert Chern and Sadashige Ishida, *Area formula for spherical polygons via prequantization*
(`arXiv:2303.14555v3`, DOI `https://doi.org/10.1137/23m1565255`; compiled TeX source `main.tex`).
Each item cites the exact compiled location, summarizes the mathematical discrepancy, states the
compiling Lean 4 counterexample on genuine domain objects satisfying all standing assumptions, and
notes the sharp corrected theorem formalized in `Papers/arxiv_2303_14555/`.

---

### 1. Orientation Sign in the Planar Polygonal Area Formula

- **Source location**: Section 1, Equation (1.3) (`main.tex:84–91`).
- **Discrepancy**: For a planar polygon $\Gamma_{\mathbb{R}^2} = ((x_0, y_0), \dots, (x_{n-1}, y_{n-1}))$ traversed counterclockwise, Equation (1.3) writes
  $$\operatorname{Area}(\Gamma_{\mathbb{R}^2}) = \sum_i \frac{1}{2}(x_{i+1} y_i - x_i y_{i+1}).$$
  Under the standard positive orientation $dx \wedge dy = d(x\,dy)$ on $\mathbb{R}^2 \cong \mathbb{C}$, Green's theorem along a positively oriented (counterclockwise) polygon gives
  $$\oint_{\partial \Gamma_{\mathbb{R}^2}} x\,dy = \sum_i \frac{1}{2}(x_i y_{i+1} - x_{i+1} y_i),$$
  which has the opposite sign (the source formula matches clockwise orientation or $\oint (-x\,dy)$).
- **Lean counterexample & repair** (`Papers/arxiv_2303_14555/LiftedGreen.lean`):
  - `Papers.arxiv_2303_14555.sum_pathIntegral_complexXDy_segment` proves the exact shoelace integral identity $\sum_i \int_{\gamma_i} x\,dy = \sum_i (x_i y_{i+1} - x_{i+1} y_i)/2$ for every planar `n`-gon `z : Fin n → ℂ`.
  - `Papers.arxiv_2303_14555.sum_pathIntegral_complexXDy_unitSquare` verifies on the counterclockwise unit square `![0, 1, 1 + Complex.I, Complex.I]` that $\sum_i \int_{\gamma_i} x\,dy = +1$, whereas the source sum $\sum_i (x_{i+1} y_i - x_i y_{i+1})/2$ evaluates to `-1`.

---

### 2. Omitted `mod 4π` Reduction in the Single-Edge Hopf Segment Integral

- **Source location**: Section 3, Lemma 3.3 (`main.tex:307–315`).
- **Discrepancy**: Lemma 3.3 asserts the unreduced real equality
  $$\int_{\tilde\gamma} \alpha = 2 \arg\!\bigl(\bar{q}_1 \operatorname{Dihedral}(p_0, p_1) q_0\bigr)$$
  for *any* lift $\tilde\gamma : [0, 1] \to \mathbb{S}^3$ of the great-circle arc $\gamma$ joining non-antipodal points $p_0, p_1 \in \mathbb{S}^2$, with $q_0 = \tilde\gamma(0)$ and $q_1 = \tilde\gamma(1)$. Because $\arg$ takes values in $(-\pi, \pi]$, modifying $\tilde\gamma$ by a smooth vertical gauge loop $t \mapsto \tilde\gamma_H(t) e^{-2\pi i k t}$ ($k \in \mathbb{Z}$) leaves $p_0, p_1, q_0, q_1$ unchanged while shifting $\int_{\tilde\gamma} \alpha$ by $4\pi k$.
- **Lean counterexample & repair** (`Papers/arxiv_2303_14555/SegmentIntegral.lean`):
  - `Papers.arxiv_2303_14555.exists_lift_pathIntegral_hopfOneForm_ne_two_mul_arg` constructs a smooth ($C^\infty$) lift $\gamma : \mathbb{R} \to \mathbb{S}^3$ of the great-circle arc from `sphereI` to `sphereJ` wrapping once around the Hopf fiber ($u(t) = e^{2\pi i t}$), proving that $\int_0^1 \gamma^* \alpha = 4\pi$ whereas $2 \arg(\bar{q}_1 \operatorname{Dihedral}(p_0, p_1) q_0) = 0$.
  - `Papers.arxiv_2303_14555.pathIntegral_hopfOneForm_lift_mod_four_pi` proves the unconditional congruence in `AddCircle (4 * Real.pi)` for every $C^1$ lift, and `Papers.arxiv_2303_14555.pathIntegral_hopfOneForm_lift_eq_two_mul_arg` establishes the exact real-valued equality under the explicit branch-cut avoidance condition that the relative fiber ratio `fiberRatio (horizontalLiftArc p₀ p₁ (γ 0) t) (γ t)` avoids `-1` on `[0, 1]`.

---

### 3. Omitted `-1` Spinor Monodromy Hypothesis in the Gauss–Bonnet Formula

- **Source location**: Section 1, Equation (1.1) (`main.tex:67–69`) and Section 4 (`main.tex:441–443`).
- **Discrepancy**: Equation (1.1) and Section 4 (`main.tex:441–443`) state unconditionally for every spherical polygon $\Gamma = (p_0, \dots, p_{n-1})$ with exterior angles $\vartheta_i$ that
  $$\operatorname{Area}(\Gamma) = 2\pi - \sum_i \vartheta_i \pmod{4\pi},$$
  asserting that the Darboux tangent loop $\tilde\gamma : \mathbb{S}^1 \to \mathrm{SO}(3)$ is non-contractible and its spinor lift $\hat\gamma$ to $\mathbb{S}^3$ always exhibits a $\pi$-angle fiber discontinuity ($2\pi$ jump in $\int \alpha$). In fact, lifting the discrete Darboux tangent frame along $\pi_1 : \mathbb{S}^3 \to \mathrm{SO}(3)$ yields a $\pm 1$ spinor monodromy dichotomy $q_n \in \{q_0, -q_0\}$: polygons with $-1$ spinor monodromy ($q_n = -q_0$, corresponding to non-contractible $\tilde\gamma$ in $\mathrm{SO}(3)$) satisfy $\operatorname{Area}(\Gamma) = 2\pi - \sum_i \vartheta_i \pmod{4\pi}$, whereas polygons with $+1$ spinor monodromy ($q_n = q_0$, corresponding to contractible $\tilde\gamma$) satisfy $\operatorname{Area}(\Gamma) = -\sum_i \vartheta_i \pmod{4\pi}$.
- **Lean counterexample & repair** (`Papers/arxiv_2303_14555/GaussBonnetSpinor.lean`):
  - `Papers.arxiv_2303_14555.darbouxSpinorStep_len_eq_or_neg` establishes the `±1` spinor monodromy dichotomy for every non-folding spherical polygon; `signedArea_eq_two_pi_sub_sum_exteriorAngle_of_neg_monodromy` recovers Equation (1.1) under `-1` spinor monodromy (instantiated on `octantPolygon` by `octant_spinor_monodromy_neg_one` and `octantPolygon_gauss_bonnet`), while `signedArea_eq_neg_sum_exteriorAngle_of_pos_monodromy` proves $-\sum_i \vartheta_i \pmod{4\pi}$ under `+1` spinor monodromy.
  - On the symmetric rational figure-eight spherical `4`-gon `figEightPolygon` with vertices `(2/3, ±2/3, ±1/3)` (all consecutive vertices distinct, pairwise non-antipodal, and non-folding), `signedArea_figEightPolygon` proves `figEightPolygon.signedArea = 0` and `sum_exteriorAngle_figEightPolygon` proves $\sum_i \vartheta_i = 0$. Hence `figEightPolygon_ne_gaussBonnet_formula` shows `0 ≠ 2π` in `AddCircle (4 * Real.pi)`, and `figEight_spinor_monodromy_pos_one` proves that every initial spinor lift has `+1` monodromy (`q_4 = q_0`).

---

### 4. Sign Error on `π` in the Unsigned Spherical Triangle Area Formula

- **Source location**: Section 4, Equation (4.6) (`main.tex:451–453`).
- **Discrepancy**: Equation (4.6) defines the unsigned area of a spherical triangle $(x_0, x_1, x_2)$ by
  $$\operatorname{UnsignedArea}(x_0, x_1, x_2) = -\pi + \sum_{i \in \mathbb{Z}_3} \arccos\!\left(\frac{x_{i-1} \times x_i}{|x_{i-1} \times x_i|} \cdot \frac{x_i \times x_{i+1}}{|x_i \times x_{i+1}|}\right).$$
  Because the normalized edge-normal dot product $\frac{x_{i-1} \times x_i}{|x_{i-1} \times x_i|} \cdot \frac{x_i \times x_{i+1}}{|x_i \times x_{i+1}|}$ has cosine equal to $\cos \vartheta_i$ where $\vartheta_i = \pi - \alpha_i \in (0, \pi)$ is the *exterior* angle (rather than the interior angle $\alpha_i$), Girard's spherical excess theorem $(\alpha_0 + \alpha_1 + \alpha_2) - \pi$ equals
  $$\operatorname{GirardUnsignedArea}(x_0, x_1, x_2) = 2\pi - \sum_{i \in \mathbb{Z}_3} \vartheta_i.$$
  The expression $-\pi + \sum_{i \in \mathbb{Z}_3} \vartheta_i$ in Equation (4.6) instead evaluates to $\pi - \operatorname{GirardUnsignedArea}(x_0, x_1, x_2)$.
- **Lean counterexamples & repair** (`Papers/arxiv_2303_14555/GirardExcess.lean`, `Papers/arxiv_2303_14555/HopfAreaFormula.lean`):
  - `Papers.arxiv_2303_14555.paperUnsignedTriangleArea_add_girardUnsignedArea` proves the exact complementary relation `paperUnsignedTriangleArea + girardUnsignedArea = π`.
  - `Papers.arxiv_2303_14555.paperUnsignedTriangleArea_ne_girardUnsignedArea_wedge` proves on the non-degenerate octant-wedge triangle `(sphereI, wedgeX₁, sphereK)` with `wedgeX₁ = (3/5, 4/5, 0)` that `det3 > 0`, `girardUnsignedArea = arccos (3/5)`, and `paperUnsignedTriangleArea = π - arccos (3/5) ≠ arccos (3/5)`.
  - `Papers.arxiv_2303_14555.octant_barycenter_paperPoleSum_ne_mod_four_pi` shows that subdividing `octantPolygon` from its interior barycenter `octantBarycenter = (1/√3, 1/√3, 1/√3)` yields three positively oriented sub-triangles whose `girardUnsignedArea` sum equals `π / 2`, whereas the source formula Equation (4.5) + Equation (4.6) sums to `5π / 2`, which differs from `π / 2` even modulo `4π` in `AddCircle (4 * Real.pi)`.
  - Replacing Equation (4.6) with `girardUnsignedArea` (`2π - ∑ ϑᵢ`) proves the pole-triangulation formula `SphericalPolygon.signedArea_eq_sum_girardUnsignedArea`.

---

### 5. Reference Fiber Basepoint in the Pole-Triangulation Lift

- **Source location**: Section 4 (`main.tex:455–456`).
- **Discrepancy**: To recover Equation (4.5) from Theorem 3.4, Section 4 (`main.tex:455–456`) defines vertex lifts in shorthand as `q_i := Dihedral(Z, p_i)` for an arbitrary pole $Z \in \mathbb{S}^2$. Since the Hopf projection $\pi(q) = q \mathbf{i} \bar{q}$ maps the identity quaternion $1 \in \mathbb{S}^3$ to $\mathbf{i} = (1, 0, 0)$ (`sphereI`), the dihedral quaternion $\operatorname{Dihedral}(Z, p_i)$ satisfies $\pi(\operatorname{Dihedral}(Z, p_i)) = p_i$ when $Z = \mathbf{i}$, whereas for $Z \neq \mathbf{i}$ it rotates $\mathbf{i}$ rather than $Z$ unless right-multiplied by a lift $q_Z \in \pi^{-1}(Z)$.
- **Lean counterexample & repair** (`Papers/arxiv_2303_14555/HopfAreaFormula.lean`):
  - `Papers.arxiv_2303_14555.hopfMap_dihedralSphere_sphereK_self` verifies `hopfMap (dihedralSphere sphereK sphereK _) = sphereI ≠ sphereK` when `Z = p_i = sphereK`.
  - `Papers.arxiv_2303_14555.SphericalPolygon.signedArea_eq_sum_poleLift_three_dihedral` uses `q_i = dihedralSphere Z p_i _ * q_Z ∈ π⁻¹(p_i)` for any pole `Z` non-antipodal to the polygon vertices and any `q_Z ∈ π⁻¹(Z)`, recovering `Dihedral(sphereI, p_i)` when `Z = sphereI` and `q_Z = 1`.
