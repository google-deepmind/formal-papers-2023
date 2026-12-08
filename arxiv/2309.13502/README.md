# Globally Solving a Class of Bilevel Programs with Spatial Price Equilibrium Constraints (`arXiv:2309.13502v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Akshit Goyal and Jean-Philippe P. Richard, *"Globally Solving a Class of Bilevel Programs with Spatial Price Equilibrium Constraints"* (`arXiv:2309.13502v3`, `sn-article_normal.tex`).

All definitions, intermediate lemmas, propositions, theorems, applications, and counterexamples are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) inside namespace `Papers.arxiv_2309_13502`. Two statement discrepancies found in the source preprint—the follower potential formula `(4)` and the base-point hypothesis of Lemma 3—are formally counterexampled, amended, and logged in `## Formalization Notes`, with all downstream results proved on the amended formulations. Numerical solver benchmark tables and random-instance timing runs in Sections 4.1.1–4.1.3 and 4.2.1–4.2.2 are empirical experiments outside the formalization, while the analytical formulations, rounding heuristics, follower primal-dual quadratic programs, Section 3.3.2 toy example, and concrete network witnesses are formalized in full.

## Formalization Notes

Statement discrepancies and formalization repairs for Akshit Goyal and Jean-Philippe P. Richard,
*"Globally Solving a Class of Bilevel Programs with Spatial Price Equilibrium Constraints"*,
`arXiv:2309.13502v3` (`sn-article_normal.tex`), verified under
standard Lean axioms.

### 1. Follower Potential Formula `(4)` (`eq:OPT-follower`, `sn-article_normal.tex:482-487`, `493-496`)

- **Compiled source statement**: Under Assumptions 1 (`assump:JacobSymm`, `C¹` operator `Φ` with
  symmetric Jacobian `∇_y Φ`) and 2 (`assump:Unique`, global strict monotonicity of `Φ`), equation
  `(4)` (`eq:OPT-follower`, `sn-article_normal.tex:484-487`) defines the scalar follower objective
  $$\phi_{\mathrm{p}}(y) := \sum_{i \in [d_y]} \int_0^{y_i} \Phi_i(y_{-i}, u_i)\, du_i$$
  and states that `∇_y ϕ_p(y) = Φ(y)`, that `VI(Φ, Y(x))` (`eq:VI-follower`) is equivalent to
  minimizing `ϕ_p(y)` over `(y, w) ∈ Y(x)`, and in Remark 2 (`remark:CvxFollower`,
  `sn-article_normal.tex:493-496`) that `ϕ_p` is strictly convex.
- **Note**: Holding the off-diagonal coordinates `y_{-i}` at their endpoint values
  inside each coordinate integral double-counts off-diagonal cross terms whenever `∇_y Φ` has
  nonzero off-diagonal entries (whereas in Section 3.3.1, `sn-article_normal.tex:731`, the paper
  itself writes the true potential `ϕ_p(y) = (1/2) yᵀ R y + rᵀ y` for symmetric positive-definite
  `R`).
- **Counterexample under all standing assumptions**
  (`Papers/arxiv-2309.13502/ErrataCounterexamples.lean`): For the two-dimensional symmetric
  positive-definite affine operator `errata4Phi` (`Φ(y) = (2 y₀ - y₁, -y₀ + 2 y₁ + 1)ᵀ`, with
  `R = [[2, -1], [-1, 2]]`) coupled to the simplex follower set `Y(x) = {y ≥ 0 | y₀ + y₁ = x₀}`
  (`errata4Problem`), Assumptions 1–3 all hold (`hasSymmetricJacobian_errata4Phi`,
  `isStrictlyMonotonePhi_errata4Phi`, `errata4Problem_hasFollowerVISol`), yet the coordinatewise
  sum `literalCoordinatePotential errata4Phi y` evaluates to `(y₀ - y₁)² + y₁`
  (`literalCoordinatePotential_errata4Phi`):
  1. Its gradient at `(1, 1)` is `(0, 1) ≠ (1, 2) = Φ(1, 1)`
     (`not_hasGradientAt_literalCoordinatePotential_errata4Phi`).
  2. It is affine along `y₀ = y₁` and therefore not strictly convex on `ℝ²`
     (`not_strictConvexOn_literalCoordinatePotential_errata4Phi`).
  3. At `x = (1)`, the unique solution of `VI(Φ, Y(x))` is `y* = (2/3, 1/3)`
     (`errata4Problem_isFollowerVISol_iff`), whereas `literalCoordinatePotential` is uniquely
     minimized on `Y(x)` at `(5/8, 3/8) ≠ y*`
     (`errata4Problem_isMinOn_literalCoordinatePotential_iff`,
     `errata4Problem_not_isMinOn_literalCoordinatePotential_viSol`).
- **Adjusted formulation** (`Papers/arxiv-2309.13502/Potential.lean`, `Papers/arxiv-2309.13502/Defs.lean`):
  Replacing the coordinatewise sum by the Poincaré radial line integral
  `radialPotentialPhi Φ y = ∫ t in 0..1, ⟪Φ (t • y), y⟫_ℝ` restores `∇_y ϕ_p(y) = Φ(y)` for every
  `C¹` symmetric-Jacobian `Φ` (`hasGradientAt_radialPotentialPhi`), global strict convexity under
  strict monotonicity (`strictConvexOn_radialPotentialPhi`), equivalence `(2) ↔ (4)`
  (`BilevelSPEProblem.isFollowerVISol_iff_isMinOn`), reduction to the coordinatewise sum
  `∑ i, ∫ u in 0..y_i, Φ_i(u) du` when `Φ` is separable (`radialPotentialPhi_eq_separable`), and
  `(1/2) yᵀ R y + rᵀ y` when `Φ(y) = R y + r` (`radialPotentialPhi_affine`).

### 2. Ray Unboundedness Hypothesis in Lemma 3 (`lemma:Unbd_ReformI`, `sn-article_normal.tex:802-839`)

- **Compiled source statement**: For affine `Φ(y) = R y + r` with positive-definite `R`, Lemma 3
  (`lemma:Unbd_ReformI`, `sn-article_normal.tex:802-822`) assumes only that `(ż, ẋ) ∈ P̄` satisfies
  the leader box bounds `(6b)` (`0 ≤ (ż, ẋ) ≤ (z̄, x̄)`) and that a nonzero nonnegative vector
  `(ỹ, w̃, π̃, μ̃^y, μ̃^w, θ̃_↔^y, θ̃_↔^w)` with `ỹ_↔ = 0`, `w̃_↔ = 0` solves the homogeneous system
  `(17)` (`eq:SystemOfEqns_UnbdRay`) with `π̃₀ᵀ ẋ > 0`, concluding that `ϑ_KKT^relax = +∞`.
  (Line 804 also contains a minor typographical repetition `μ̃^w, μ̃^w` in place of `μ̃^y, μ̃^w`,
  clarified by `(17)` on line 812 and line 830.)
- **Note**: In the proof (`sn-article_normal.tex:824-835`), existence of a base
  solution `(ẏ, ẇ, π̇, μ̇, θ̇)` at `(ż, ẋ)` satisfying both `(14a)–(14c)` and `(6c)` (`π̇ ≥ 0`) is
  inferred from Assumptions 2 and 3. However, (a) Assumption 3 (`assump:FollowerFeas`, line 490)
  postulates follower feasibility only at mixed-integer leader-feasible `(z, x) ∈ P`, not at
  arbitrary relaxed points `(ż, ẋ) ∈ P̄`, and (b) even when `(ż, ẋ) ∈ P` is mixed-integer
  leader-feasible and the overall bilevel program `(1)` and KKT formulation `(5)` are feasible with
  finite optimal value, the follower KKT multipliers `π̇` at `ẋ` need not satisfy the leader
  nonnegativity constraint `π̇ ≥ 0` (`(6c)`, cf. Remark 1 on lines 464–468), so `(ż, ẋ)` may admit
  no relaxed-feasible base point onto which the ray can be added.
- **Counterexample under all standing assumptions**
  (`Papers/arxiv-2309.13502/ErrataCounterexamples.lean`): In `errataLemma3Problem` (`d_z = 1`,
  `d_x = 2`, `d_y = 4`, `P̄ = {(z, x) | x₀ = x₁}`, `z̄ = 1`, `x̄ = (1, 1)`, `c_z = 0`, `c_x = 0`,
  `ȳ = +∞`, `R = I₄`, `r = (0, 0, -1, 0)ᵀ`, `G₀ = [[1, -1, 0, 0], [0, 0, -1, -1]]`,
  `h₀ = (0, -1)ᵀ`):
  1. Standing Assumptions 1–3 hold (`hasSymmetricJacobian_errataLemma3Problem`,
     `isStrictlyMonotonePhi_errataLemma3Problem`, `errataLemma3Problem_hasFollowerVISol`), and the
     exact bilevel and single-level KKT problems are feasible at `(z, x) = (0, (0, 0))`
     (`errataLemma3Problem_isSingleLevelFeasible_zero`).
  2. At the mixed-integer leader-feasible point `(ż, ẋ) = (1, (1, 1)) ∈ P ⊆ P̄`, the nonzero
     nonnegative ray `ỹ = (1, 1, 0, 0)ᵀ`, `π̃₀ = (1, 0)ᵀ`, `μ̃^y = (2, 0, 0, 0)ᵀ` satisfies `(17)`
     and `π̃₀ᵀ ẋ = 1 > 0` (`errataLemma3Problem_unamended_ray_hypotheses`).
  3. Nevertheless, every relaxed single-level feasible point satisfies `y₂ = 1 + π₀,₁ + μ₂^y ≥ 1`
     and `y₂ + y₃ + x₁ = 1`, forcing `x = (0, 0)` and objective `0`; thus
     `errataLemma3Problem.kktRelaxOptVal = 0 ≠ ⊤` (`errataLemma3Problem_kktRelaxOptVal_eq_zero`,
     `errataLemma3Problem_kktRelaxOptVal_ne_top`).
- **Adjusted formulation** (`Papers/arxiv-2309.13502/AffineRelaxations.lean`): Adding the hypothesis that
  `(ż, ẋ)` admits a relaxed single-level feasible base point `(ẏ, ẇ, π̇, μ̇, θ̇)` (including
  `π̇ ≥ 0`) makes the ray construction `(ẏ + ρ ỹ, …)` feasible for all `ρ ≥ 0` and yields
  `ϑ_KKT^relax = +∞`, which applies directly to the Section 3.3.2 Toy Example.

## Source & Attribution

- **Title**: *Globally Solving a Class of Bilevel Programs with Spatial Price Equilibrium Constraints*
- **Author(s)**: Akshit Goyal, Jean-Philippe P. Richard
- **Copyright**: Copyright © 2023 Akshit Goyal, Jean-Philippe P. Richard (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.13502 (`arXiv:2309.13502`, formalized version `arXiv:2309.13502v3`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

- [`Papers/arxiv_2309_13502/`](Papers/arxiv_2309_13502/): Root umbrella importing all nine modules below.
- [`Potential.lean`](Papers/arxiv_2309_13502/Potential.lean): Matrix-vector helpers (`matVec`), extended upper-bound helpers (`untopZero`), symmetric-Jacobian and strictly monotone operator classes (`HasSymmetricJacobian`, `IsStrictlyMonotonePhi`, `phiInv`), and the Poincaré radial potential `radialPotentialPhi` with gradient, strict-convexity, separable, and affine specializations.
- [`Defs.lean`](Papers/arxiv_2309_13502/Defs.lean): Core `BilevelSPEProblem` structure (closed convex relaxation `closedLeaderSet`, integer-index sets, linear lower-level constraints, extended-real upper bounds), variational inequality equivalence `(2) ↔ (4)` (`isFollowerVISol_iff_isMinOn`), primal uniqueness (`eq_y_of_isFollowerVISol`), follower Lagrangian and dual function, KKT and SOS1 predicates, equilibrium-price selection model, optimistic bilevel program `bilevelOptVal`, KKT formulation `kktOptVal`, duality formulation `dualOptVal`, and continuous relaxations `kktRelaxOptVal` and `dualRelaxOptVal`.
- [`FollowerKKT.lean`](Papers/arxiv_2309_13502/FollowerKKT.lean): Follower Lagrangian weak duality, four-term complementarity slack identity, and Abadie–Farkas polyhedral KKT necessity and sufficiency for the follower VI and dual optimality.
- [`SingleLevelKKT.lean`](Papers/arxiv_2309_13502/SingleLevelKKT.lean): Uniqueness and strong Lagrangian duality under the standing assumptions (`existsUnique_y_isFollowerVISol_of_isLeaderFeasible`, `strongDuality_of_isLeaderFeasible`, `exists_isFollowerDualOptimal_of_isLeaderFeasible`), optimistic equivalence `(1) ↔ (5)` (`iSup_selectionOptVal_eq_bilevelOptVal`, `kktOptVal_eq_bilevelOptVal`), SOS1 equivalence `(6)` (`isFollowerKKT_iff_isFollowerSOS1`), polyhedrality of affine continuous relaxations (`isConvexPolyhedron_relaxedSingleLevelSet`), and bridge to `Optimization.Bilevel.ParamProgram`.
- [`DualReformulation.lean`](Papers/arxiv_2309_13502/DualReformulation.lean): Closed-form follower dual (`followerClosedDualObj`, Lemma 1), exactness of the duality-based single-level reformulation (`dualOptVal_eq_kktOptVal`, `dualOptVal_eq_bilevelOptVal`, Theorem 1), and continuous relaxation dominance (`dualRelaxOptVal_le_kktRelaxOptVal`, Lemma 2).
- [`AffineRelaxations.lean`](Papers/arxiv_2309_13502/AffineRelaxations.lean): Affine partitioned relaxations, homogeneous unboundedness ray certificate and repaired unboundedness theorem (`kktRelaxOptVal_eq_top_of_isAffineUnboundedRay`, Lemma 3), boundedness of the dual continuous relaxation for positive-definite affine and coercive operators when `h = 0` (`dualRelaxOptVal_lt_top_of_posDef_of_h_eq_zero`, `dualRelaxOptVal_lt_top_of_coercive`, Lemma 4, Remark 7, Remark 8 with `remark8Phi`), and the Section 3.3.2 toy example (`toyExampleProblem` with `kktRelaxOptVal = ⊤`, `dualRelaxOptVal < ⊤`, and `kktOptVal = dualOptVal = 345 / 32`).
- [`ErrataCounterexamples.lean`](Papers/arxiv_2309_13502/ErrataCounterexamples.lean): Counterexamples under all standing assumptions to the literal coordinatewise integral formula `(4)` (`errata4Problem`) and the unamended ray hypothesis in Lemma 3 (`errataLemma3Problem`), plus a nonnegative-price infeasibility witness (`remark1Problem`, Remark 1).
- [`EquilibriumFacilityLocation.lean`](Papers/arxiv_2309_13502/EquilibriumFacilityLocation.lean): Equilibrium facility location (`EFLNetwork`), KKT and duality embeddings into `BilevelSPEProblem`, diagonal affine follower primal-dual quadratic program duality and dual-relaxation boundedness, Algorithm 1 rounding heuristic feasibility (`eflRounding`), concrete 3-node / 3-arc network witness (`eflSampleNetwork`), and `toyExampleProblem.bilevelOptVal = 345 / 32`.
- [`RenewableGenerationPlanning.lean`](Papers/arxiv_2309_13502/RenewableGenerationPlanning.lean): Renewable generation unit planning in power distribution networks with Kirchhoff voltage law loop constraints (`RGUPNetwork`), unrestricted loop-multiplier bridge `α = α⁺ - α⁻` to `BilevelSPEProblem` for single scenarios and `K`-sample SAA, two-stage stochastic objective and empirical measure equivalence, SAA KKT/duality equivalence and relaxation boundedness, rounding heuristic (`rgupRounding`), follower primal-dual quadratic programs, and a concrete 3-bus / 6-arc / 1-loop / 2-sample witness (`threeBusRGUPNetwork`, `threeBus_strictlyNegativeAlpha_witness`, `threeBus_saa_theorems`).
- `## Formalization Notes`: Detailed statement discrepancies, counterexample witnesses, and adjusted formulations.

## Formalization Context

1. **General single-level reformulations (Sections 2–3)**: Under Assumptions 1–3 (`HasSymmetricJacobian`, `IsStrictlyMonotonePhi`, `HasFollowerVISol`), `DualReformulation.lean` and `SingleLevelKKT.lean` prove `dualOptVal = kktOptVal = bilevelOptVal` and `dualRelaxOptVal ≤ kktRelaxOptVal`.
2. **Relaxation strength and coercive extensions (Section 3.3)**: `AffineRelaxations.lean` proves unboundedness of the KKT relaxation from an unbounded ray anchored at a relaxed single-level feasible base point, boundedness (`< ⊤`) of `dualRelaxOptVal` when `h = 0` under positive-definite affine or coercive `Φ` (including the non-affine `remark8Phi` example), and the strict separation on `toyExampleProblem`.
3. **Network applications (Section 4 and Appendices A–B)**: Both `EFLNetwork` and `RGUPNetwork` embed cleanly into `BilevelSPEProblem`, inherit strong duality and bounded dual relaxations, admit certified rounding feasibility, and are inhabited by concrete non-degenerate network witnesses.
4. **Repaired discrepancies (`## Formalization Notes`)**:
   - Formula `(4)` (`eq:OPT-follower`) is replaced by the radial Poincaré potential `radialPotentialPhi`, with `ErrataCounterexamples.lean` disproving the literal coordinatewise sum (`errata4Problem`).
   - Lemma 3 (`lemma:Unbd_ReformI`) is amended by adding an explicit `IsRelaxedSingleLevelFeasible` base-point hypothesis, with `errataLemma3Problem` showing `kktRelaxOptVal = 0 ≠ ⊤` otherwise.
