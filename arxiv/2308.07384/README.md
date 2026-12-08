# Representation of Convex Geometries of Convex Dimension 3 by Spheres (`arXiv:2308.07384`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Kira Adaricheva, Arav Agarwal, and Na'ama Nevo**, *"Representation of convex geometries of convex dimension 3 by spheres"*, `arXiv:2308.07384` (2023).

## Formalization Notes

Source: `arXiv:2308.07384v1` (`main.tex`, submitted 2023-08-14).

### 1. Section 3, Definitions 3.2–3.4 (`main.tex`, lines 412–442): Strict `<` vs. Weak `≤` in Displayed Lexicographic Order Formulas

- **Source location (`arXiv:2308.07384v1`)**: Section 3, Definition 3.2 (*`123`-lex-ordering*, lines 412–420), Definition 3.3 (*`231`-lex-ordering*, lines 424–432), and Definition 3.4 (*`312`-lex-ordering*, lines 434–442).
- **Observation**: In the displayed formulas of Definitions 3.2–3.4, the first two tie-breaking clauses are typeset with weak inequalities `≤` rather than strict inequalities `<`; for example, Definition 3.2 (`lines 415–417`) displays:
  $$(x_1, x_2, x_3) \preceq_1 (y_1, y_2, y_3) \iff x_1 \leq y_1 \;\text{ OR }\; (x_1 = y_1,\, x_2 \leq y_2) \;\text{ OR }\; (x_1 = y_1,\, x_2 = y_2,\, x_3 \leq y_3).$$
  Taken literally, the first clause $x_1 \leq y_1$ subsumes the remaining clauses and defines a pre-order on $\{0, \dots, n-1\}^3$ that fails antisymmetry whenever $n \ge 2$: for $x = (0, 1, 0)$ and $y = (0, 0, 1)$ in $\{0, 1\}^3$, both $x_1 \leq y_1$ ($0 \leq 0$) and $y_1 \leq x_1$ ($0 \leq 0$) hold while $x \neq y$.
- **Intended meaning in the paper**: The prose immediately following Definition 3.2 (`lines 419–420`: *"we prioritize the values of the first coordinates, and if those are equal then the second coordinate, and finally the third"*), the explicit 8-element chain diagram on $\mathbf{2}^3$ (`lines 444–473`, placing $(0,0,1) \prec_1 (0,1,0)$), and the proof of Proposition 3.7 (`line 503`) make clear that standard lexicographic orderings with strict `<` in the first two clauses are intended.
- **Lean formalization**:
  - Counterexample to antisymmetry of the literal `≤` display formula on `Fin 2 × Fin 2 × Fin 2`: `Papers.arxiv_2308_07384.not_antisymm_literalDisplayedLex123` (`Papers/arxiv_2308_07384/LexGeometry.lean`).
  - Repaired standard lexicographic relations and `LinearOrder` instances: `Papers.arxiv_2308_07384.lex123LE`, `Papers.arxiv_2308_07384.lex231LE`, `Papers.arxiv_2308_07384.lex312LE`, `Papers.arxiv_2308_07384.lex123LinearOrder`, `Papers.arxiv_2308_07384.lex231LinearOrder`, `Papers.arxiv_2308_07384.lex312LinearOrder`, and the $\mathbf{2}^3$ chain verification `Papers.arxiv_2308_07384.lex123_fin_two_chain` (`Papers/arxiv_2308_07384/LexGeometry.lean`).

## Source & Attribution

- **Title**: Representation of convex geometries of convex dimension 3 by spheres
- **Authors**: Kira Adaricheva (Hofstra University), Arav Agarwal (Bowdoin College), and Na'ama Nevo (Northeastern University)
- **Copyright**: Copyright © 2023 Kira Adaricheva, Arav Agarwal, and Na'ama Nevo (retained under the Creative Commons Attribution 4.0 International license)
- **Source**: https://arxiv.org/abs/2308.07384 (`arXiv:2308.07384v1`, submitted 2023-08-14; staged TeX source at `main.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (**CC BY 4.0**), https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is licensed "as-is" and without warranties of any kind, as set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2308_07384/` and `Papers/arxiv_2308_07384/*.lean`) and companion documentation (`README.md`) constitute an AI-generated machine-checked formalization adapted from `arXiv:2308.07384v1`, translating the paper's mathematical definitions, propositions, and theorems into Lean 4. No endorsement by, or affiliation with, the original authors or their institutions is implied.

## Conditional Hypotheses & Scope

- **Open conjecture / hypothesis (`Prop` predicate):** `Hypothesis 1.2` (every convex geometry of `cdim = 3` on a 6-element set is representable by circles in `ℝ²`) is formalized as the `Prop` definition `Papers.arxiv_2308_07384.SixElementPlaneCircleHypothesis` (`ClosureOperator.SixElementCdimThreeCircleHypothesis`) and is not assumed as an axiom.

### Scope Summary

All mathematical definitions, examples, remarks, propositions, and theorems across Sections 1–4 of `arXiv:2308.07384v1` are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- Closure operator / closure space duality, anti-exchange vs. one-point upward extension equivalence, monotone (linear) convex geometries and their bijection with linear orders, the Edelman–Jamison join theorem (`Theorem 2.8`), convex dimension `cdim`, Euclidean convex-hull and shape-hull (`ch_s`) closure operators, Dushnik–Miller order dimension, down-set inclusion representations (`Example 2.15`), Birkhoff's representation theorem (`Theorem 2.16`), and the join-irreducible sphere/ellipsoid containment bridges (`Proposition 2.18` and its Section 4 ellipsoid counterpart).
- Exact Dushnik–Miller order dimension `posetDim (Fin n × Fin n × Fin n) = 3` (`n ≥ 2`), explicit sphere representations of 2-dimensional posets in `ℝ¹` and of `Fin 2 × Fin 2 × Fin 2` in `ℝ³`, the **Felsner–Fishburn–Trotter theorem** (`Theorem 2.21` and the negative resolution of `Question 2.19`, in `PaperLib.Order.Containment.FelsnerFishburnTrotter`), and the cyclic `123`-, `231`-, and `312`-lexicographic convex geometries `(CubePoset n, lexClosureOperator n)` with exact `convexDim = 3` (`n ≥ 2`), poset isomorphism `CubePoset n ≃o Ji(F)` (`Propositions 3.5–3.7`), `Theorem 3.1`, and the negative resolution of `Question 1.1`.
- **Kincses's ellipsoid representation theorem** (`Theorem 4.1`, Kincses 2017) — proved via diagonal rank-perturbation ellipsoids sandwiched between the unit ball `closedBall 0 1` and `closedBall 0 s` (`s > 1`) — and **Theorem 4.2**: every finite partially ordered set is an ellipsoid order.

## Module Overview & Section Correspondence

| Paper Section (`arXiv:2308.07384v1`) | Source Items | Lean Module | Key Declarations |
|:--- |:--- |:--- |:--- |
| Section 1 (*Introduction*) | Question 1.1; Hypothesis 1.2 | `Papers/arxiv_2308_07384/Preliminaries.lean` (resolution in `LexGeometry.lean`) | `Papers.arxiv_2308_07384.PolymathPlaneCircleQuestion`, `Papers.arxiv_2308_07384.SixElementPlaneCircleHypothesis`, `Papers.arxiv_2308_07384.not_polymathPlaneCircleQuestion` |
| Section 2 (*Terminology and Known Results*) | Definitions 2.1–2.5 (closure systems, closure spaces, convex geometries, monotone spaces); Remark 2.6 (linear geometries); Definition 2.7 (join); Theorem 2.8 (Edelman–Jamison); Definition 2.9 (convex dimension); Definitions 2.10–2.14 (`CH`, `ch_s`, chains, order dimension, inclusion representation); Example 2.15 (down-sets); Theorem 2.16 (Birkhoff); Definition 2.17 (sphere order); Proposition 2.18 (join-irreducible bridge); Question 2.19; Definition 2.20 (chain product); Theorem 2.21 (Felsner–Fishburn–Trotter) | `Papers/arxiv_2308_07384/Preliminaries.lean` (built on `PaperLib/Order/Containment/` and `PaperLib/Combinatorics/ConvexGeometry/`) | `Papers.arxiv_2308_07384.closureOperatorEquivClosureSpace`, `Papers.arxiv_2308_07384.isConvexGeometry_iff_upward`, `Papers.arxiv_2308_07384.linearOrderEquivLinearGeometry`, `Papers.arxiv_2308_07384.edelmanJamison_join`, `Papers.arxiv_2308_07384.edelmanJamison_monotone_join_decomposition`, `Papers.arxiv_2308_07384.sphereHullClosureOperator`, `Papers.arxiv_2308_07384.downSetInclusionRep`, `Papers.arxiv_2308_07384.birkhoffRepresentation`, `Papers.arxiv_2308_07384.supIrred_isSphereOrderIn_of_representedBySpheresIn`, `Papers.arxiv_2308_07384.posetDim_chainProdThree`, `Papers.arxiv_2308_07384.felsnerFishburnTrotter_chainProdThree`, `Papers.arxiv_2308_07384.not_brightwellWinklerDimThreeQuestion` |
| Section 3 (*Existence of Convex Geometry with cdim=3 Not Representable by Spheres*) | Theorem 3.1; Definitions 3.2–3.4 (`123`/`231`/`312`-lex) & `2³` chain diagram; Proposition 3.5 (`J(x)` intersection); Proposition 3.6; Proposition 3.7 | `Papers/arxiv_2308_07384/LexGeometry.lean` | `Papers.arxiv_2308_07384.lex123LinearOrder`, `Papers.arxiv_2308_07384.lex231LinearOrder`, `Papers.arxiv_2308_07384.lex312LinearOrder`, `Papers.arxiv_2308_07384.lex123_fin_two_chain`, `Papers.arxiv_2308_07384.lexClosureOperator`, `Papers.arxiv_2308_07384.lexSingletonClosure_eq_iInter`, `Papers.arxiv_2308_07384.lexSingletonClosure_mono`, `Papers.arxiv_2308_07384.lexSingletonClosure_incomparable`, `Papers.arxiv_2308_07384.lexSupIrredOrderIso`, `Papers.arxiv_2308_07384.convexDim_lexClosureOperator`, `Papers.arxiv_2308_07384.exists_not_representedBySpheres_lexClosureOperator`, `Papers.arxiv_2308_07384.exists_convexGeometry_convexDim_three_not_representedBySpheres` |
| Section 4 (*Ellipsoid Orders*) | Theorem 4.1 (Kincses); ellipsoid bridge; Theorem 4.2 (finite posets are ellipsoid orders) | `Papers/arxiv_2308_07384/EllipsoidOrders.lean` | `Papers.arxiv_2308_07384.kincses_ellipsoid_representation_close_to_sphere`, `Papers.arxiv_2308_07384.kincses_ellipsoid_representation_convexDim`, `Papers.arxiv_2308_07384.supIrred_isEllipsoidOrderIn_of_representedByEllipsoidsIn`, `Papers.arxiv_2308_07384.finite_poset_isEllipsoidOrder`, `Papers.arxiv_2308_07384.lexClosureOperator_representedByEllipsoidsIn_three` |
