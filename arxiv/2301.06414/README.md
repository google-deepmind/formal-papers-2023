# A Conditional Bound on Sphere Tangencies in All Dimensions (`arXiv:2301.06414v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Conrad Crowley and Marco Vitturi, *A conditional bound on
sphere tangencies in all dimensions* (`arXiv:2301.06414v1`, submitted 2023-01-16).

## Source & Attribution

- **Title**: *A conditional bound on sphere tangencies in all dimensions*
- **Authors**: Conrad Crowley, Marco Vitturi (School of Mathematical Sciences, University College
  Cork, Ireland)
- **Copyright**: Copyright © 2023 Conrad Crowley, Marco Vitturi (retained under the license below)
- **Source**: https://arxiv.org/abs/2301.06414 (`arXiv:2301.06414v1`, submitted 2023-01-16; compiled
  LaTeX source `sphere_tangencies.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  canonical summary https://creativecommons.org/licenses/by/4.0/, full legal code
  https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The original work is provided "as-is" without warranties or
  representations of any kind, as set forth in Section 5 of CC BY 4.0
  (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2301_06414/` and
  `Papers/arxiv_2301_06414/*.lean`) together with `README.md` constitute an AI-generated
  formalization adapted and translated from the source preprint into machine-checked Lean 4
  definitions, theorem statements, and proofs. No endorsement by, or affiliation with, the
  original authors or copyright holders is implied.

## Scope

- **Mathematical scope**: Every compiled definition, geometric identity, intermediate bound,
  remark (`Remark 1` planar circle-tangency bound `O(N^{3/2})` under `NoThreeMutuallyTangent`), and
  theorem (`Theorem 1` for `n ≥ 3` and `Theorem 2` variety polynomial partitioning recall) of
  `sphere_tangencies.tex` (`arXiv:2301.06414v1`) is formalized `sorry`-free in
  `namespace Papers.arxiv_2301_06414` on canonical Euclidean spheres
  `EuclideanGeometry.Sphere (EuclideanSpace ℝ (Fin n))` and real multivariate polynomial zero loci
  `TauCeti.affineZeroLocus`.
- **Upstream foundations**: Guth's variety polynomial partitioning theorem
  (`MvPolynomial.guth_variety_polynomial_partitioning` in
  `PaperLib.Geometry.PolynomialPartitioning.VarietyPartitioning`) and the Milnor–Thom
  connected-component bound (`MvPolynomial.card_connectedComponents_eval_ne_zero_le_three_pow` in
  `PaperLib.Geometry.PolynomialPartitioning.MilnorThom`) are proved in Lean under standard Lean
  axioms. All sphere geometry, planar circle Bézout bounds, equator-avoiding rotations,
  tangent-hyperplane lifting, Jacobian smoothness, semialgebraic dimension, vertical tangent-space
  span, real sphere Nullstellensatz, and inductive recursion bounds are proved in
  `Papers/arxiv_2301_06414/` under standard Lean axioms.
- **Standing conventions**: Spheres in a collection $\mathscr{C}$ have positive radii
  (`0 < σ.radius`), and non-degeneracy parameters satisfy `0 < B ≤ 𝒞.card` (matching Definition 1
  and Theorem 1 of the paper).

## Formalization Notes

All main results of `sphere_tangencies.tex` (`arXiv:2301.06414v1`) —
including `Theorem 1` (`Papers.arxiv_2301_06414.main_theorem`), `Theorem 2`
(`Papers.arxiv_2301_06414.guth_variety_polynomial_partitioning`), and `Remark 1`
(`Papers.arxiv_2301_06414.circle_tangencies_bound`) — hold as stated and are proved
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Four
localized algebraic slips or boundary cases in intermediate expressions of `sphere_tangencies.tex`
(`arXiv:2301.06414v1`) are accompanied by machine-checked counterexamples and repaired statements:

1. **Real fiber over $X = x^\sigma$ and missing $+ 1$ term in Footnote 2 (`sphere_tangencies.tex:121`, `arXiv:2301.06414v1`)**:
   - Line 121 states that the real zero set
     $\beta[\sigma] = Z(S_{x^\sigma, r_\sigma}, Q_{x^\sigma, 1}, \dots, Q_{x^\sigma, n-1}) \subset \mathbb{R}^{2n-1}$
     is the union of two disjoint irreducible components, one of which is the vertical subspace
     $X = x^\sigma$. Over $\mathbb{R}$, for any sphere of positive radius $r_\sigma > 0$, setting
     $X = x^\sigma$ gives $S_{x^\sigma, r_\sigma}(x^\sigma) = r_\sigma^2 > 0$, so the real fiber
     $\{X = x^\sigma\}$ is disjoint from $\beta[\sigma]$
     (`Papers.arxiv_2301_06414.disjoint_center_fiber_beta`) and $\beta^*[\sigma] = \beta[\sigma]$
     (`Papers.arxiv_2301_06414.betaLift_eq_beta`).
   - Footnote 2 on line 121 writes $r_\sigma^2 - (X_n - x_n^\sigma)^2 \sum_{j=1}^{n-1} Y_j^2$ as
     a defining polynomial for $\beta^*[\sigma]$, omitting the $+ 1$ summand from
     $(X_n - x_n^\sigma)^2$. On any positive-radius sphere, that polynomial evaluates everywhere on
     $\beta[\sigma]$ to $(x_n - x_n^\sigma)^2 > 0$
     (`Papers.arxiv_2301_06414.eval_footnote2Poly_beta`), witnessed explicitly at the north pole
     $(0, 0, 1, 0, 0)$ of the unit sphere in $\mathbb{R}^3$ by
     `Papers.arxiv_2301_06414.counterexample_footnote2_unitSphere_fin_three` ($1 \neq 0$).
     Restoring $+ 1$ (`Papers.arxiv_2301_06414.correctedFootnotePoly`) cuts out $\beta[\sigma]$
     exactly (`Papers.arxiv_2301_06414.mem_beta_iff_correctedFootnotePoly`).

2. **Double-counting in Equation `\eqref{eq:I_3_sum}` (`sphere_tangencies.tex:204-206`, `arXiv:2301.06414v1`)**:
   - Equation `\eqref{eq:I_3_sum}` writes an equality
     $|I_3| = 2 \sum_{\sigma \in \mathscr{C} \setminus \mathscr{C}_{Z(P)}} |\{\beta' \in \beta[\mathscr{C}] : \beta' \neq \beta^*[\sigma] \text{ and } \beta^*[\sigma] \cap \beta' \in Z(P)\}|$.
     When an incident pair $(\beta^*[\sigma_1], \beta^*[\sigma_2]) \in I_3$ has both
     $\sigma_1, \sigma_2 \in \mathscr{C} \setminus \mathscr{C}_{Z(P)}$, both ordered pairs lie in
     $I_3$ ($2$ pairs) and both $\sigma_1$ and $\sigma_2$ appear in the sum ($1 + 1 = 2$), so
     multiplying by $2$ yields $4 > 2$ (`Papers.arxiv_2301_06414.counterexample_eq_I3_sum`).
     Replacing $=$ by $\le$ holds unconditionally by the union bound
     (`Papers.arxiv_2301_06414.card_I3_le_two_mul_sum`), preserving the subsequent bound
     $|I_3| \le 2 B |\mathscr{C} \setminus \mathscr{C}_{Z(P)}|$ on line 221
     (`Papers.arxiv_2301_06414.card_I3_le`).

3. **Subscript typo $|\mathscr{C}_{k+1} \setminus \mathscr{C}_{k+1}|$ in Section 3.2 (`sphere_tangencies.tex:241`, `arXiv:2301.06414v1`)**:
   - Line 241 prints $|I(\mathscr{C}_k) \setminus I(\mathscr{C}_{k+1})| \le 2 B |\mathscr{C}_{k+1} \setminus \mathscr{C}_{k+1}|$, whose right-hand side is identically $0$
     (`Papers.arxiv_2301_06414.counterexample_line241_typo`), whereas line 248 uses the intended
     telescoping summand $2 B |\mathscr{C}_k \setminus \mathscr{C}_{k+1}|$. Both the one-step
     inequality (`Papers.arxiv_2301_06414.card_sdiff_spheresOnZeroLocus_le`) and the telescoped
     bound $|I_4| \le 2 B |\mathscr{C}_1| + D^2$
     (`Papers.arxiv_2301_06414.card_liftedIncidencePairs_spheresOnZeroLocus_le`) are proved with
     $|\mathscr{C}_k \setminus \mathscr{C}_{k+1}|$.

4. **Exponent sign slips and small-$B$ regime $0 < B < 1$ in Section 3.3 (`sphere_tangencies.tex:272-277`, `arXiv:2301.06414v1`)**:
   - Lines 272–273 write $D^{-2n}$ and $D^{1-2n}$ in the upper bounds for
     $(C_4 D^{2n-1})^k C_3^{-2} D^{2n} B^2$, inverting the sign of the exponent on $D$
     (`Papers.arxiv_2301_06414.counterexample_line272_neg_pow`,
     `Papers.arxiv_2301_06414.counterexample_line273_neg_pow`). Retaining $D^{2n}$ and
     $D^{2n+1}$ (`Papers.arxiv_2301_06414.line272_corrected_bound`,
     `Papers.arxiv_2301_06414.line273_corrected_bound`) leaves the conclusion unchanged since
     $D = D(\epsilon, n)$ is absorbed into the implicit constant
     (`Papers.arxiv_2301_06414.asymptotic_bound_of_recurrence`).
   - Line 277 bounds the remaining two terms of `\eqref{eq:recursion_end}` by similar arguments; for
     Term 3, $D^2 (C_4 D^{2n-1})^k$, substituting $(C_3 D^{-n})^{k+1} N < B$ introduces $B^{-2}$
     and requires $B \ge 1$ (`Papers.arxiv_2301_06414.counterexample_small_B_term3_diverges`,
     `Papers.arxiv_2301_06414.exists_small_B_term3_gt` for $0 < B < 1$ and $\epsilon < 2$).
     Geometrically, for $0 < B < 1$, $(B, D)$-non-degeneracy forces every hyperplane slice of a
     sphere ($n \ge 2, D \ge 1$) to contain at most $\lfloor B \rfloor = 0$ tangency points, so
     `tangentPairs 𝒞 = ∅` (`Papers.arxiv_2301_06414.tangentPairs_eq_empty_of_isNonDegenerate_lt_one`)
     and `Papers.arxiv_2301_06414.main_theorem` holds across the full range $0 < B \le N$.

## Section-to-Module Mapping

| Module | Source section (`sphere_tangencies.tex`) | Key declarations (`Papers.arxiv_2301_06414.*`) |
| :--- | :--- | :--- |
| `PaperLib/Geometry/PolynomialPartitioning/MilnorThom.lean` | Section 3.1 Milnor–Thom bound (line 174) | `MvPolynomial.finset_card_le_of_jacobianDet_ne_zero`, `MvPolynomial.card_connectedComponents_eval_ne_zero_le_three_pow` |
| `PaperLib/Geometry/PolynomialPartitioning/VarietyPartitioning.lean` | Section 3.1 Theorem 2 (, lines 170–172) | `MvPolynomial.guth_variety_polynomial_partitioning`, `MvPolynomial.guth_variety_polynomial_partitioning_with_component_bound` |
| [`SphereGeometry.lean`](Papers/arxiv_2301_06414/SphereGeometry.lean) | Section 1 Definition 1 (lines 89–91), Section 2 preliminaries (lines 114–129) | `spherePoly`, `AreTangentAt`, `AreTangent`, `areTangentAt_iff_ext_or_int`, `tangentPairs`, `NoThreeMutuallyTangent`, `IsAlgebraicSubvarietyOfDegree`, `IsNonDegenerate`, `tangentPairs_eq_empty_of_isNonDegenerate_lt_one` |
| [`SphereNullstellensatz.lean`](Papers/arxiv_2301_06414/SphereNullstellensatz.lean) | Section 1 Remark 1 (lines 104–106), Section 3.2 Footnote 4 (line 244) | `irreducible_spherePoly`, `spherePoly_dvd_of_subset_zeroLocus`, `two_mul_card_le_totalDegree_of_forall_subset`, `card_inter_circle_zeroLocus_le`, `isNonDegenerate_of_noThreeMutuallyTangent_fin2` |
| [`SphereRotation.lean`](Papers/arxiv_2301_06414/SphereRotation.lean) | Section 2 rotation avoidance (line 122) | `mapSphere`, `mapSphereFinset`, `IsNonDegenerate.mapSphereFinset`, `exists_linearIsometryEquiv_avoiding_coord`, `exists_linearIsometryEquiv_avoiding_equator` |
| [`SphereLifting.lean`](Papers/arxiv_2301_06414/SphereLifting.lean) | Section 2 lifting & smoothness (lines 114–134) | `xIdx`, `yIdx`, `splitX`, `splitY`, `joinXY`, `liftSpherePoly`, `liftTangentPoly`, `liftPolyFamily`, `beta`, `betaLift`, `betaLift_eq_beta`, `mem_betaLift_iff`, `surjective_jacobiMatrixAt_liftPolyFamily`, `isManifold_beta`, `semialgebraicDim_beta` |
| [`TangentSpan.lean`](Papers/arxiv_2301_06414/TangentSpan.lean) | Section 2 `\eqref{eq:tangency_to_incidence}`, `\eqref{eq:geometric_fact}` (lines 122–162); Section 3.2 (lines 224–230) | `beta_injective`, `subsingleton_inter_betaLift`, `liftedFinset`, `liftedIncidencePairs`, `card_tangentPairs_eq_card_liftedIncidencePairs`, `tangencyPoint`, `tangentSpaceBeta`, `tangentSpaceBeta_eq_ker`, `vertical_mem_sup_tangentSpaceBeta`, `eval_pderiv_yIdx_eq_zero_of_beta_subset_zeroLocus` |
| [`IncidencePartition.lean`](Papers/arxiv_2301_06414/IncidencePartition.lean) | Section 3.1 partition, `Theta`, and `\tilde{P}_\sigma` (lines 175–220) | `liftedIncidencePairsOnZeroLocus`, `spheresOnZeroLocus`, `spheresNotOnZeroLocus`, `Theta`, `theta_eq_sSup_liftedIncidencePairs`, `clearedLiftPoly`, `totalDegree_clearedLiftPoly_le`, `isAlgebraicSubvarietyOfDegree_clearedLiftPoly` |
| [`IncidenceBounds.lean`](Papers/arxiv_2301_06414/IncidenceBounds.lean) | Sections 3.1–3.2 cellular, non-degeneracy & algebraic bounds (, lines 167–250) | `guth_variety_polynomial_partitioning` (`Theorem 2`), `guthConst`, `exists_partitioning_poly_I1_bound`, `exists_partitioning_poly_I1_trivial_bound`, `card_I3_le`, `card_sdiff_spheresOnZeroLocus_le`, `card_liftedIncidencePairs_spheresOnZeroLocus_le` |
| [`IncidenceErrata.lean`](Papers/arxiv_2301_06414/IncidenceErrata.lean) | Sections 2, 3.1, and 3.2 statement counterexamples, repairs & sharpness witnesses | `disjoint_center_fiber_beta`, `footnote2Poly`, `correctedFootnotePoly`, `counterexample_footnote2_unitSphere_fin_three`, `counterexample_totalDegree_clearedLiftPoly_gt`, `counterexample_eq_I3_sum`, `counterexample_line241_typo` |
| [`Recursion.lean`](Papers/arxiv_2301_06414/Recursion.lean) | Section 3.3 inductive recurrence & critical exponent (`\eqref{eq:recursion_end}`, `\eqref{eq:critical_k}`, lines 252–278) | `iterated_recurrence_sum_bound`, `iterated_recurrence_bound`, `exists_critical_exponent_k`, `asymptotic_bound_of_recurrence`, `exists_even_degree_and_const_of_recurrence`, `zero_le_asymptotic_rhs` |
| [`RecursionErrata.lean`](Papers/arxiv_2301_06414/RecursionErrata.lean) | Section 3.3 statement counterexamples & repaired bounds (lines 272–277) | `line272_corrected_bound`, `line273_corrected_bound`, `counterexample_line272_neg_pow`, `counterexample_line273_neg_pow`, `counterexample_small_B_term3_diverges`, `exists_small_B_term3_gt` |
| [`MainTheorem.lean`](Papers/arxiv_2301_06414/MainTheorem.lean) | Section 1 `Theorem 1` (, lines 96–99) & `Remark 1` (lines 104–106); Section 3.3 conclusion | `theta_recurrence_step`, `sphere_tangencies_bound_ge_two`, `main_theorem` (`Theorem 1`), `circle_tangencies_bound` (`Remark 1`), `nonvacuity_main_theorem_three_spheres_fin3`, `nonvacuity_circle_tangencies_fin2` |
| [`Papers/arxiv_2301_06414/`](Papers/arxiv_2301_06414/) | Paper umbrella (`'Papers.arxiv_2301_06414'`) | Re-exports all 11 paper modules |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2301_06414'
```
