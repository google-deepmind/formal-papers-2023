# Characterizations of the set of integer points in an integral bisubmodular polyhedron

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yuni Iwamasa, *"Characterizations of the set of integer points in an
integral bisubmodular polyhedron"* (`arXiv:2303.06320v1`,
`arxiv.tex`).

## Source & Attribution

- **Title**: *Characterizations of the set of integer points in an integral bisubmodular polyhedron*
- **Author(s)**: Yuni Iwamasa (Department of Communications and Computer Engineering, Graduate
  School of Informatics, Kyoto University)
- **Copyright**: Copyright © 2023 Yuni Iwamasa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06320 (`arXiv:2303.06320v1`, publication date
  2023-03-11; staged from `arxiv.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules under `Papers/arxiv_2303_06320/` and
  `Papers/arxiv_2303_06320/`, together with this `README.md`, are an
  AI-generated mathematical formalization adapted from the source preprint. No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: All definitions, structural lemmas, cited prerequisites (including the tangent-cone
  characterization, Bouchet–Cunningham Corollary 5.4 on integrality of integral bisubmodular
  polyhedra, the jump-system/bisubmodular-polyhedron correspondence, the basic step criteria, and
  the Appa–Kotnyek half-integrality theorem for bidirected standard-form linear programs), and the
  main equivalence theorem `(a) ⇔ (b) ⇔ (c)` in the compiled `arXiv:2303.06320v1` source
  (`arxiv.tex`) are formalized and proved.
- **Generality**: Whereas the preprint assumes `V` is a nonempty finite set, the formalization
  drops `Nonempty V` and proves the statements over any finite type `V` (`[Fintype V]`).
- **Source adjustments**: Three minor typographical statement discrepancies in `arXiv:2303.06320v1`
  (`arxiv.tex:270`, `arxiv.tex:621`, `arxiv.tex:719`) are resolved to their intended mathematical
  statements with compiling counterexamples documented under `## Formalization Notes` below.

## Formalization Notes

All entries below refer to the compiled source `arxiv.tex`
(`arXiv:2303.06320v1`). Each is a minor typographical discrepancy repaired in the formalization and
verified with compiling counterexamples and all downstream proofs intact:

1. **Ambient domain of $\mathrm{P}(f)$ (`arxiv.tex:270`, `arXiv:2303.06320v1`, Section 2)**:
   The displayed definition prints $\mathrm{P}(f) \coloneqq \{ p \in \mathbf{Z}^V \mid \langle p, x \rangle \le f(x)\ (\forall x \in \{-1, 0, 1\}^V) \}$,
   writing $\mathbf{Z}^V$ in place of $\mathbf{R}^V$, whereas lines 272–285 immediately treat
   $\mathrm{P}(f) \subseteq \mathbf{R}^V$ (taking conjugates over $p \in \mathbf{R}^V$, tangent
   cones in $\mathbf{R}^V$, and writing $\mathrm{P}(f) \cap \mathbf{Z}^V$). If restricted to
   $\mathbf{Z}^V$, convexity and the positive-ray tangent-cone property fail, as witnessed by
   `Papers.arxiv_2303_06320.not_convex_intBisubmodularPolyhedron_inter_intPoints_unit` and
   `Papers.arxiv_2303_06320.not_exists_pos_ray_intPoints_unitSimplex` (`ExchangeAxioms.lean`).
   The formalization defines `Papers.arxiv_2303_06320.bisubmodularPolyhedron` and
   `Papers.arxiv_2303_06320.intBisubmodularPolyhedron` (`Bisubmodular.lean`) in `V → ℝ`.
2. **Coordinate index on $s_v$ in Lemma 6 (2) (`arxiv.tex:621`, `arXiv:2303.06320v1`, Section 3.2)**:
   The printed hypothesis reads "$u, v \in V$ with $u \neq v$, $s_u \in \{\pm \chi_u\}$, and
   $s_v \in \{\pm \chi_u\}$", using $\chi_u$ instead of $\chi_v$ for $s_v$. With
   $s_v \in \{\pm \chi_u\}$, the equivalence $s_u + s_v \in \Phi_B(p) \iff p + \varepsilon(s_u + s_v) \in \mathrm{P}(f) \text{ for some } \varepsilon > 0 \iff -s_v \preceq \mathrm{dep}(p, s_u)$
   fails, as witnessed by `Papers.arxiv_2303_06320.lemBasic_printed_witness_fin2`
   (`BasicSteps.lean`, where $s_u = -\chi_0$, $s_v = +\chi_0$, $s_u + s_v = 0 \notin \Phi_B(p)$).
   The formalization proves the intended statement with $s_v \in \{\pm \chi_v\}$ in
   `Papers.arxiv_2303_06320.basic_pair_mem_feasibleStepSet_tfae` (`BasicSteps.lean`).
3. **Row summation limit in bidirected LP half-integrality (`arxiv.tex:719`, `arXiv:2303.06320v1`, Section 3.2)**:
   For $A = (a_{ij}) \in \mathbf{Z}^{m \times n}$, the columnwise $\ell^1$ condition is printed
   as $\sum_{i=1}^n |a_{ij}| \le 2$ with upper limit $n$ instead of $m$. When $m > n$, rows
   $i > n$ are unconstrained and half-integrality of optimal LP solutions fails, as witnessed by
   `Papers.arxiv_2303_06320.line719_matrix_dim_witness_fin3x2` and
   `Papers.arxiv_2303_06320.line719_printed_lp_counterexample_fin3x2` (`Witnesses.lean`).
   The formalization requires the full row sum `∑ i : m, (A i j).natAbs ≤ 2` in
   `Papers.arxiv_2303_06320.IsBidirectedMatrix` (`BidirectedMatrix.lean`) and proves
   `Papers.arxiv_2303_06320.exists_halfIntegral_isPrimalOptimal_of_isBidirectedMatrix`
   (`BidirectedHalfIntegrality.lean`).

## Module Structure

All declarations live strictly inside `namespace Papers.arxiv_2303_06320`:

| Module | Summary |
| :--- | :--- |
| [`Papers.arxiv_2303_06320`](Papers/arxiv_2303_06320/) | Umbrella module re-exporting all fifteen formalization submodules |
| [`StepSets.lean`](Papers/arxiv_2303_06320/StepSets.lean) | Hole-freeness (`IsHoleFree`), polyhedral tangent cone (`polyTangentCone`), and step sets (`rootStepSet`, `dirStepSet`, `feasibleDirStepSet`, `feasibleStepSet`) |
| [`Bisubmodular.lean`](Papers/arxiv_2303_06320/Bisubmodular.lean) | Signed ternary operations (`vecSqcap`, `vecSqcup`, `SignVecLe`, `setSqcap`), `IsBisubmodular`, `IsIntBisubmodular`, `bisubmodularPolyhedron`, `intBisubmodularPolyhedron`, `IsBSConvexSet`, `activeSignSet`, and `depSign` |
| [`ExchangeAxioms.lean`](Papers/arxiv_2303_06320/ExchangeAxioms.lean) | Exchange axioms (`HasJumpExchange`, `HasDeltaExchange`, `IsDeltaMatroid`, `HasBSExchange`), `{0, 2}` counterexample (`pairZeroTwo`), Lemma 5 (`dirViolation`), and line 270 witnesses |
| [`BidirectedMatrix.lean`](Papers/arxiv_2303_06320/BidirectedMatrix.lean) | Half-integral vectors (`IsHalfIntegralVec`), bidirected matrices (`IsBidirectedMatrix`), and nonsingular square bidirected systems |
| [`BidirectedHalfIntegrality.lean`](Papers/arxiv_2303_06320/BidirectedHalfIntegrality.lean) | Appa–Kotnyek half-integrality of bidirected standard-form linear programs (`exists_halfIntegral_isPrimalOptimal_of_isBidirectedMatrix`), with odd-cycle and rectangular witnesses |
| [`PolyhedronNonemptiness.lean`](Papers/arxiv_2303_06320/PolyhedronNonemptiness.lean) | Nonemptiness of bisubmodular polyhedra, integer-point existence, and rational polyhedrality |
| [`TangentCone.lean`](Papers/arxiv_2303_06320/TangentCone.lean) | Lemma 1 (`polyTangentCone_bisubmodularPolyhedron_eq`) and polar-cone characterization |
| [`BasicSteps.lean`](Papers/arxiv_2303_06320/BasicSteps.lean) | Lemma 6 (`depSign` basic step criteria), `cone(Φ_B(p))`, Lemma 7 (step cancellation), and line 621 witness |
| [`ChainMaximization.lean`](Papers/arxiv_2303_06320/ChainMaximization.lean) | Signed support function `jumpSupportFun` and simultaneous chain maximization on finite jump systems |
| [`JumpSystemPolyhedron.lean`](Papers/arxiv_2303_06320/JumpSystemPolyhedron.lean) | Integer bisubmodularity of `jumpSupportFun` and Proposition 2 forward (`convexHull_eq_intBisubmodularPolyhedron_of_isJumpSystem`) |
| [`BSConvexToTangentCone.lean`](Papers/arxiv_2303_06320/BSConvexToTangentCone.lean) | Theorem 3 `(a) ⇒ (c)` via the violation LP and bidirected half-integrality, plus Proposition 2 converse |
| [`ExchangeCycle.lean`](Papers/arxiv_2303_06320/ExchangeCycle.lean) | Lemma 4 (`HasDeltaExchange.exists_zero_sum_steps`) alternating zero-sum walk |
| [`ExchangeToBSConvex.lean`](Papers/arxiv_2303_06320/ExchangeToBSConvex.lean) | Theorem 3 `(b) ⇒ (a)` via hole-freeness, Theorem 3 (`characterization_tfae`), and Proposition 2 hole-free equivalence |
| [`IntegralPolyhedron.lean`](Papers/arxiv_2303_06320/IntegralPolyhedron.lean) | Bouchet–Cunningham Corollary 5.4: integer-point support attainment, `jumpSupportFun (P(f) ∩ ℤ^V) = f`, `intBisubmodularPolyhedron_eq_integerHull`, and `extremePoints_intBisubmodularPolyhedron_subset_intPoints` |
| [`Witnesses.lean`](Papers/arxiv_2303_06320/Witnesses.lean) | Line 719 counterexamples plus nontrivial `Fin 2` simplex (`unitSimplexSetFin2`) and `Fin 3` half-integral `(BS-EXC)` sharpness (`oddCycleHalfWitnessFin3`) witnesses |

## Source-to-Lean Mapping

| Source item (`arxiv.tex`, `arXiv:2303.06320v1`) | Lean declaration(s) |
| :--- | :--- |
| Section 2, line 270: Bisubmodular polyhedron `P(f)` & BS-convex set | `Papers.arxiv_2303_06320.bisubmodularPolyhedron`, `Papers.arxiv_2303_06320.intBisubmodularPolyhedron`, `Papers.arxiv_2303_06320.IsBSConvexSet` |
| Section 2, line 279: **Lemma 1** | `Papers.arxiv_2303_06320.polyTangentCone_bisubmodularPolyhedron_eq` |
| Section 2, line 284: Integral polyhedron property of `P(f)` (`\cite[Corollary~5.4]{SIDMA/BC95}`) | `Papers.arxiv_2303_06320.intBisubmodularPolyhedron_eq_integerHull`, `Papers.arxiv_2303_06320.extremePoints_intBisubmodularPolyhedron_subset_intPoints`, `Papers.arxiv_2303_06320.jumpSupportFun_intBisubmodularPolyhedron_eq`, `Papers.arxiv_2303_06320.exists_mem_intBisubmodularPolyhedron_dotProduct_eq`, `Papers.arxiv_2303_06320.exists_mem_intBisubmodularPolyhedron_dotProduct_ge_of_eq_top` |
| Section 2, lines 304–318: Jump system `(J-EXC)` & `{0, 2}` non-hole-free example | `Combinatorics.IsJumpSystem`, `Papers.arxiv_2303_06320.HasJumpExchange`, `Papers.arxiv_2303_06320.hasJumpExchange_iff_isJumpSystem`, `Papers.arxiv_2303_06320.pairZeroTwo`, `Papers.arxiv_2303_06320.isJumpSystem_pairZeroTwo`, `Papers.arxiv_2303_06320.not_isHoleFree_pairZeroTwo` |
| Section 2, line 322: **Proposition 2** (`\label{prop:jump system}`, forward & converse) | `Papers.arxiv_2303_06320.isIntBisubmodular_jumpSupportFun_of_isJumpSystem`, `Papers.arxiv_2303_06320.convexHull_eq_intBisubmodularPolyhedron_of_isJumpSystem`, `Papers.arxiv_2303_06320.isIntegralBisubmodularPolyhedron_convexHull_of_isJumpSystem`, `Papers.arxiv_2303_06320.IsIntBisubmodular.isJumpSystem_polyhedron_inter_intPoints` |
| Section 2, lines 330–331: Hole-free jump system equivalence | `Papers.arxiv_2303_06320.isBSConvexSet_iff_isJumpSystem_and_isHoleFree`, `Papers.arxiv_2303_06320.isBSConvexSet_iff_isJumpSystem_of_isHoleFree` |
| Section 3, lines 346–368: Axioms `(Δ-EXC)`, delta-matroids, and `(BS-EXC)` | `Papers.arxiv_2303_06320.HasDeltaExchange`, `Papers.arxiv_2303_06320.IsDeltaMatroid`, `Papers.arxiv_2303_06320.HasBSExchange`, `Papers.arxiv_2303_06320.HasBSExchange.hasDeltaExchange` |
| Section 3, line 371: **Theorem 3** | `Papers.arxiv_2303_06320.characterization_tfae`, `Papers.arxiv_2303_06320.isBSConvexSet_iff_hasDeltaExchange`, `Papers.arxiv_2303_06320.isBSConvexSet_iff_hasBSExchange`, `Papers.arxiv_2303_06320.hasDeltaExchange_iff_hasBSExchange`, `Papers.arxiv_2303_06320.IsBSConvexSet.hasBSExchange`, `Papers.arxiv_2303_06320.HasDeltaExchange.isBSConvexSet` |
| Section 3.1, line 437: **Lemma 4** | `Papers.arxiv_2303_06320.HasDeltaExchange.exists_zero_sum_steps` |
| Section 3.1, lines 392–546: Proof of `(b) ⇒ (a)` | `Papers.arxiv_2303_06320.HasDeltaExchange.isHoleFree`, `Papers.arxiv_2303_06320.HasDeltaExchange.isBSConvexSet` |
| Section 3.2, line 562: **Lemma 5** | `Papers.arxiv_2303_06320.dirViolation_add_lt_of_exists_mul_neg`, `Papers.arxiv_2303_06320.dirViolation_add_eq_of_forall_mul_nonneg` |
| Section 3.2, line 612: **Lemma 6** | `Papers.arxiv_2303_06320.basic_single_mem_feasibleStepSet_tfae`, `Papers.arxiv_2303_06320.basic_pair_mem_feasibleStepSet_tfae` |
| Section 3.2, lines 632–649: Equality `cone(Φ_B(p)) = T_{P(f)}(p)` | `Papers.arxiv_2303_06320.cone_feasibleStepSet_eq_polyTangentCone` |
| Section 3.2, line 656: **Lemma 7** | `Papers.arxiv_2303_06320.mem_feasibleStepSet_of_add_neg_single`, `Papers.arxiv_2303_06320.pair_or_singles_mem_feasibleStepSet_of_cancel` |
| Section 3.2, lines 717–725: Bidirected standard-form LP half-integrality | `Papers.arxiv_2303_06320.exists_halfIntegral_isPrimalOptimal_of_isBidirectedMatrix`, `Papers.arxiv_2303_06320.IsBSConvexSet.hasBSExchange` |
