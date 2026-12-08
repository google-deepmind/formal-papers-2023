# Canonical Embedding of Lipschitz-Free $p$-Spaces (`arXiv:2311.02920v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

This section records the mathematical statement discrepancies found while formalizing Marek Cúth and Tomáš Raunig, *Canonical embedding of Lipschitz-free $p$-spaces* (`arXiv:2311.02920v1`, `pNorm_arxiv.tex`), together with the corresponding Lean 4 counterexamples and adjusted formulations proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Unordered-edge comprehension in `lem:allBases` / `eq:canonicalBasis` (`pNorm_arxiv.tex:220–224`, `arXiv:2311.02920v1`)

- **Note**: In `lem:allBases` (`eq:canonicalBasis`), the basis associated to a rooted tree $T = (V, E, 0) \in \TT(V, 0)$ is written as the unordered-edge comprehension
  \[
  \mathfrak{b}(T):= \Big\{\frac{e_i - e_j}{c_{i,j}}: \{e_i, e_j\} \in E\Big\}.
  \]
  Interpreted literally over unordered edges $\{e_i, e_j\} \in E$ without selecting a single orientation per edge, each edge contributes both $(e_i - e_j)/c_{i,j}$ and $(e_j - e_i)/c_{j,i}$, producing $2n$ linearly dependent elements whenever $n \ge 1$ and $c_{i,j} = c_{j,i}$.
- **Counterexample and formalization**: `Papers.arxiv_2311_02920.not_linearIndependent_unorderedTreeDiffSet_real` (`TreeAlgorithm.lean`) exhibits the complete two-vertex tree on `Bool` with unit denominators ($c_{i,j} = 1$), where the unordered comprehension evaluates to $\{1, -1\} \subseteq \mathbb{R}$ and is not linearly independent over $\mathbb{R}$.
- **Formalization**: Select one orientation `(x, y)` per undirected edge `{x, y} ∈ E` (matching `b(T)` as actually used at `pNorm_arxiv.tex:258–260`). Formalized in `Papers.arxiv_2311_02920.allBases_eq_treeBases` (`TreeAlgorithm.lean`).

---

### 2. Attainment of the minimum for infinite ambient spaces in `prop:addTooManyPoints(a)` (`pNorm_arxiv.tex:420–423`, `arXiv:2311.02920v1`)

- **Note**: Proposition `prop:addTooManyPoints(a)` states that for a general pointed $p$-metric space $\MM$ and finite $0 \in \NN \subset \MM$ with $|\NN| \ge 3$ and $|\MM \setminus \NN| > |\NN| - 2$,
  \[
  \norm{\sum_{x \in \NN \setminus \{0\}} a_x \delta(x)}_{\F_p(\MM)} = \min\Big\{\norm{\sum_{x \in \NN \setminus \{0\}} a_x \delta(x)}_{\F_p(F)}: \NN \subset F \subset \MM,\; |F \setminus \NN| = |\NN| - 2\Big\}.
  \]
  When $\MM$ is infinite, the infimum over finite supersets $F$ with $|F \setminus \NN| = |\NN| - 2$ equals the ambient norm, but the minimum need not be attained.
- **Counterexample and formalization**: `Papers.arxiv_2311_02920.not_isLeast_addTooManyPoints_infinite` (`AddTooManyPoints.lean`) constructs an explicit $(1/2)$-metric space `Fin 3 ⊕ ℕ` with $N = \mathrm{range}(\mathrm{Sum.inl})$ (`|N| = 3`) and coefficients $a_1 = a_2 = 1$ whose subspace norms on $N \cup \{\mathrm{inr}(m)\}$ strictly decrease as $m \to \infty$, proving that no $F$ with $|F \setminus N| = 1$ attains the infimum.
- **Formalization**: Formalized as `IsLeast` (minimum attained) when `[Finite M]` (`Papers.arxiv_2311_02920.addTooManyPoints_isLeast`) and as `sInf` for arbitrary pointed $p$-metric spaces (`Papers.arxiv_2311_02920.addTooManyPoints_norm`) in `AddTooManyPoints.lean`.

---

### 3. Inequality `|N \ {0}| ≤ n` vs. equality `|N \ {0}| = n` in `def:amen_p` (`pNorm_arxiv.tex:339`, `arXiv:2311.02920v1`) and downstream bounded estimates (`L635`, `L663`, `L677`, `L679`, `L705`)

- **Note**: In `def:amen_p` (`pNorm_arxiv.tex:339`), $\absamen_p^q(n, k)$ is defined with the inequality $|\NN \setminus \{0\}| \le n$ and $|\MM \setminus \{0\}| \le k$ rather than exact equality $|\NN \setminus \{0\}| = n$. Because $|\NN \setminus \{0\}|$ is allowed to be strictly smaller than $n$, an ambient space $\MM$ with $|\MM \setminus \{0\}| = k$ can contain a smaller subspace $\NN$ with $|\NN \setminus \{0\}| < n$ and strictly larger complement $|\MM \setminus \NN| > k - n$. This makes four downstream bounded claims false for the literal $\le n$ definition of $\absamen_p^q(n, k)$ (`absAmenBounded`), and makes the exact-leaf ($|\leaf(T)| = n$) Part 1 of `thm:reductionExamples` false for `absAmenBounded`:
  1. `thm:reductionExamples` Part 1 (`pNorm_arxiv.tex:635`) with literal $|\leaf(T)| = n$ inside the supremum for $\absamen_p^q(n, k)$ (`|N \ {0}| ≤ n`).
  2. `fact:upperEstimateOneMorPoint`, "In particular" (`pNorm_arxiv.tex:663`): $\absamen_p^q(n, n + 1) \le 2^{1/q}$ for $n \ge 2$.
  3. `prop:estimateOneMorePoint` (`pNorm_arxiv.tex:677, 679`): upper estimate $\absamen_p^q(n, n + 1) \le 2^{1/q}$ and $\sup_{n \in \mathbb{N}} \absamen_p^q(n, n + 1) = 2^{1/q}$.
  4. `thm:basso`, bullet 1 (`pNorm_arxiv.tex:705`): $\absamen_p^q(n, k) \le (k - n + 1)^{1/q}$ for $2 \le n < k$.
- **Formal refutations** (`Counterexamples.lean`):
  Using the two-level weighted tree $T_{25, 4}$ ($p = q = 1/2$, root-hub weight $4$, $1$ hub, $25$ branch vertices, $100$ leaves, $126$ non-root vertices), we prove `amenConst (1/2) d N > 4 = 2^(1/q)` (`four_lt_amenConst_twoLevel_25_4`), hence `4 < absAmenBounded (1/2) (1/2) 125 126` (`four_lt_absAmenBounded_half_125_126`, since $100 \le 125$) and `4 < absAmen (1/2) (1/2) 100` (`four_lt_absAmen_half_100`). Using $T_{100, 16}$ ($p = 1/2, q = 1$, root-hub weight $2$, $1$ hub, $100$ branch vertices, $1600$ leaves, $1701$ non-root vertices), we prove `amenConst (1/2) d N > 2 = 2^(1/q)` (`two_lt_amenConst_twoLevel_100_16`) and `2 < absAmen (1/2) 1 1600` (`two_lt_absAmen_half_one_1600`). These yield explicit refutations:
  - `Papers.arxiv_2311_02920.not_absAmenBounded_eq_sup_weightedTrees_exactLeaves` (`thm:reductionExamples` Part 1 with literal $|\leaf(T)| = n$ and `absAmenBounded`),
  - `Papers.arxiv_2311_02920.not_absAmenBounded_succ_le_rpow` (`fact:upperEstimateOneMorPoint` "In particular" and `prop:estimateOneMorePoint` upper estimate),
  - `Papers.arxiv_2311_02920.not_iSup_absAmenBounded_succ_eq_rpow` (`prop:estimateOneMorePoint` supremum),
  - `Papers.arxiv_2311_02920.not_absAmenBounded_le_basso` (`thm:basso` bullet 1).
  (Note: the same trees $T_{25, 4}$ and $T_{100, 16}$ also resolve Section 4 Question 1 negatively in `not_openQuestion1_diag` and `not_openQuestion1_one`.)
- **Repairs**:
  - In `thm:reductionExamples` Part 1, using $|\leaf(T)| \le n$ gives the exact identity `Papers.arxiv_2311_02920.absAmenBounded_eq_sup_weightedTrees` (`TreeReduction.lean`), while for $\absamen_p^q(n)$ the exact-leaf condition $|\leaf(T)| = n$ holds via `Papers.arxiv_2311_02920.absAmen_eq_sup_weightedTrees_exact` (`TreeReductionExact.lean`).
  - Introducing the exact-cardinality variant `absAmenBoundedExact p q n k` (`|N \ {o}| = n`, `|M \ {o}| ≤ k`) restores `Papers.arxiv_2311_02920.absAmenBoundedExact_succ_le_rpow` (`fact:upperEstimateOneMorPoint`), `Papers.arxiv_2311_02920.iSup_absAmenBoundedExact_succ_eq_rpow` (`prop:estimateOneMorePoint`), and `Papers.arxiv_2311_02920.absAmenBoundedExact_le_basso` (`thm:basso` bullet 1) in `Estimates.lean`, while `thm:basso` bullet 2 (`absAmen_le_rpow`) holds unconditionally as stated.

---

### 4. Omitted exponent `1/p` in Section 4 Question 2 (`pNorm_arxiv.tex:803`, `arXiv:2311.02920v1`)

- **Note**: Section 4 Question 2 asks whether
  \[
  \absamen_p(2) = \frac{4}{4 + 2^p(2^p - 2)} \qquad \text{for every } p \in (0, 1),
  \]
  omitting the outer exponent $1/p$ from the $p$-th-power ratio in `prop:estimateTwoPoints` (`pNorm_arxiv.tex:758, 783–784`). Because $4/(4 + 2^p(2^p - 2)) > 1$ and $1/p > 1$ for all $p \in (0, 1)$, `estimateTwoPoints_diag_rpow` gives the strict inequality $\absamen_p(2) \ge \bigl(4/(4 + 2^p(2^p - 2))\bigr)^{1/p} > 4/(4 + 2^p(2^p - 2))$ for every $p \in (0, 1)$ (while the weaker lower inequality printed in `prop:estimateTwoPoints` at `pNorm_arxiv.tex:760` remains true).
- **Counterexample and formalization**: `Papers.arxiv_2311_02920.not_openQuestion2` (`Estimates.lean`, instantiated at `p = 1 / 2` via `lt_absAmen_diag_of_pos_lt_one`) proves $\neg \mathrm{OpenQuestion2}$.
- **Formalization**: The intended open question restoring the $1/p$ exponent is formalized as `Papers.arxiv_2311_02920.OpenQuestion2Sharp` (`Estimates.lean`).

---

### 5. Non-complementability remark on $([0, 1], |\cdot|^{1/p})$ (`pNorm_arxiv.tex:734–736`, `arXiv:2311.02920v1`)

- **Note**: The unlabelled remark immediately following `thm:metricSolution` (`pNorm_arxiv.tex:734–736`) asserts that for the snowflaked unit interval $T = ([0, 1], |\cdot|^{1/p})$ ($0 < p < 1$), because $\mathcal{F}_p(T) \equiv L_p([0, 1])$ has trivial continuous dual $\mathcal{F}_p(T)^* = \{0\}$, $\mathcal{F}_p(T)$ has no complemented subspaces and therefore no subset $S \subset T$ with $|S| \ge 2$ can be complementably $p$-amenable in $T$. While $\mathcal{F}_p(T)^* = \{0\}$ rules out nontrivial finite-rank complemented subspaces (continuous linear functionals into $\mathbb{R}$), it does not rule out infinite-dimensional complemented subspaces such as $L_p([0, 1/2]) \hookrightarrow L_p([0, 1])$.
- **Formal refutation** (`MetricSolution.lean`): For every $p \in (0, 1]$, the nontrivial proper subinterval $S = [0, 1/2] \subsetneq [0, 1]$ admits the $1$-Lipschitz retraction $r(x) = \min(x, 1/2)$ onto $S$, yielding `IsPAmenableWith p d S 1` together with a norm-$1$ linear projection $P : \mathcal{F}_p(T) \to \mathcal{F}_p(S)$ satisfying $P \circ L_j = \mathrm{id}$ for every basepoint $o \in S$ (`Papers.arxiv_2311_02920.isPAmenableWith_one_subinterval_unitInterval_rpow`), providing a counterexample to the literal remark under standard Lean axioms (`Papers.arxiv_2311_02920.not_unitInterval_rpow_no_complementably_pAmenable`).

## Source & Attribution

- **Title**: *Canonical embedding of Lipschitz-free $p$-spaces*
- **Author(s)**: Marek Cúth, Tomáš Raunig
- **Copyright**: Copyright © 2023 Marek Cúth, Tomáš Raunig (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.02920 (`arXiv:2311.02920v1`); DOI: https://doi.org/10.1007/s43037-024-00339-9; Banach J. Math. Anal., 18 (2) (2024), Paper No. 33
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, lemmas, propositions, theorems, corollaries, remarks, and open problems in `pNorm_arxiv.tex` (`arXiv:2311.02920v1`), including formal counterexamples and repairs for statement discrepancies and the unlabelled remark (`## Formalization Notes`). All declarations in `Papers/arxiv_2311_02920/` live inside `namespace Papers.arxiv_2311_02920` and compile unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no extra axioms or unproved hypotheses.

- **Unconditional real-tree extension and metric-space `p`-amenability (including the sharp `7 * 12 ^ (1 / p - 1)` constant)**:
  - Using `PaperLib.Analysis.MetricGraph.RealTreeExtension` (`Metric.IsRealTree.exists_lipschitz_extension_pBanach_const`, constant `Metric.IsRealTree.bimaTreeExtensionConst p = 16 ^ (1 / p) * 36`), we prove `thm:bima` (`lipschitz_extension_isRealTree_pBanach`), `thm:metricSolution` (`absAmen_one_le_bimaTreeExtensionConst`, `bddAbove_range_absAmen_one`, `iSup_absAmen_one_le_bimaTreeExtensionConst`), `thmx:main` (`isPAmenableWith_of_metricSpace`, `isLinearIsomorphicEmbeddingWith_inclusionLinearization_of_metricSpace`), and `prop:nets` (`isCrudelyFinitelyRepresentable_lipschitzFreeP_net_space`, `isCrudelyFinitelyRepresentable_lipschitzFreeP_space_net`) unconditionally.
  - Using the three-atom quasihyperbolic discrete `1`-Wasserstein retraction proved unconditionally in `PaperLib.Analysis.MetricGraph.SharpTreeExtension` (`PaperLib.Metric.IsRealTree.exists_lipschitz_extension_pBanach_sharp`, constant `(2727 / 400) * 9 ^ (1 / p - 1) ≤ 7 * 12 ^ (1 / p - 1)`, and `PaperLib.Metric.IsRealTree.exists_lipschitz_extension_pBanach_bimaConst`, which also unconditionally discharges `Metric.IsRealTree.BimaQuantitativeExtensionHypothesis`), we prove the sharper `7 * 12 ^ (1 / p - 1)` constant of `thm:bima`, `thm:metricSolution`, and `thmx:main` unconditionally for all `0 < p ≤ 1` (`lipschitz_extension_isRealTree_pBanach_quantitative`, `amenConst_weightedTree_le_of_bimaQuantitative`, `absAmen_one_le_of_bimaQuantitative`, `iSup_absAmen_one_le_of_bimaQuantitative`, `isPAmenableWith_of_metricSpace_of_bimaQuantitative`, and `isLinearIsomorphicEmbeddingWith_inclusionLinearization_of_metricSpace_of_bimaQuantitative`).
- **Source discrepancies, repairs, and open questions**: Five statement discrepancies identified during formalization (the unordered-edge basis comprehension in `lem:allBases` / `eq:canonicalBasis`, attainment of `min` for infinite `M` in `prop:addTooManyPoints(a)`, the `|N \ {0}| ≤ n` vs `|N \ {0}| = n` inequality in `def:amen_p` affecting `thm:reductionExamples`, `fact:upperEstimateOneMorPoint`, `prop:estimateOneMorePoint`, and `thm:basso` bullet 1, the false unlabelled `remark` claiming no nontrivial proper subset of `([0, 1], |·| ^ (1 / p))` is complementably `p`-amenable, and the omitted `^(1 / p)` exponent in Section 4 Question 2) are formally shown not to hold as stated via counterexample theorems under standard Lean axioms (and proved in sharp amended form for the four repairable items); see [Formalization Notes](#formalization-notes). In addition, the finite weighted-tree constructions `T_{25, 4}` (`p = q = 1 / 2`, `amenConst > 4`) and `T_{100, 16}` (`p = 1 / 2, q = 1`, `amenConst > 2`) resolve Section 4 Question 1 (`OpenQuestion1`) negatively (`not_openQuestion1_diag`, `not_openQuestion1_one`).

## Module Map

### Paper Modules (`Papers.arxiv_2311_02920`)

- `Papers/arxiv_2311_02920/` — Root import module re-exporting all sections below.
- `Papers/arxiv_2311_02920/TreeAlgorithm.lean` — Finite exhaustion (`fact:wlogFinite`), rooted-tree definitions (`def:trees`, `c_T`, `T(a)`), `p`-convex ball basis minimization (`lem:pConvexHullBall`), tree-basis classification (`lem:allBases`, plus `not_linearIndependent_unorderedTreeDiffSet_real`), telescoping coefficient formula (`lem:coefficients`), and main algorithm (`thm:algorithm`).
- `Papers/arxiv_2311_02920/TreeApplications.lean` — Three-point norm formula (`cor:twoPointsFormula`), positive-coefficient `ℓ^p`-isometry equivalence (`thm:positiveCoef`), and discrete `0/1` metric specialization (`rem:amenability`).
- `Papers/arxiv_2311_02920/Amenability.lean` — `p`-amenability and constants (`def:amen_p`), basepoint invariance (`fact:choiceOfZero`), attainment (`fact:attainMin`), and point-omission reductions (`lem:removeNullVertex`, `prop:omitPoints`).
- `Papers/arxiv_2311_02920/AddTooManyPoints.lean` — Excess-point elimination (`prop:addTooManyPoints(a)`), infinite counterexample (`not_isLeast_addTooManyPoints_infinite`), `absAmen p q n = absAmenBounded p q n (2 * n - 1)`, and binary Steiner tree reduction (`prop:addTooManyPoints(b)`).
- `Papers/arxiv_2311_02920/ThreePointAmenability.lean` — Technical three-point inequality (`lem:technical`), optimal single-point extension (`prop:optimalAddPoint`), and isometric `p`-amenability characterization (`thm:isomAmen`).
- `Papers/arxiv_2311_02920/TreeReduction.lean` — Weighted trees, `d_{w,p}`, `d_{T,q}`, metric-to-tree lifting (`lem:modifySubspace`), tree splitting (`lem:splitTheTree`), leaf-subspace reduction (`prop:leafesInSubspace`), and `absAmenBounded` / `absAmen` tree suprema (`thm:reductionExamples`).
- `Papers/arxiv_2311_02920/TreeReductionExact.lean` — Exact-leaf weighted-tree characterization of `absAmen p q n` (`thm:reductionExamples`, "In particular").
- `Papers/arxiv_2311_02920/Counterexamples.lean` — Explicit two-level trees `T_{25, 4}` and `T_{100, 16}` refuting `fact:upperEstimateOneMorPoint` "In particular", `prop:estimateOneMorePoint` upper/supremum bounds, `thm:basso` bullet 1, the literal exact-leaf `absAmenBounded` equation, and Section 4 Question 1 (`OpenQuestion1`).
- `Papers/arxiv_2311_02920/Estimates.lean` — Sharp exact-cardinality repairs (`absAmenBoundedExact`) for `fact:upperEstimateOneMorPoint`, `prop:estimateOneMorePoint`, and `thm:basso` bullet 1; unconditional `absAmen p q n ≤ n ^ (1 / q)` (`thm:basso` bullet 2); three-point lower estimates (`prop:estimateTwoPoints`); and Section 4 Questions 2–3 (`OpenQuestion2`, `not_openQuestion2`, `OpenQuestion2Sharp`, `OpenQuestion3`).
- `Papers/arxiv_2311_02920/MetricSolution.lean` — Metric-graph realization of weighted trees, `thm:bima`, `thm:metricSolution`, `thmx:main` (both `16 ^ (1 / p) * 36` and sharp `7 * 12 ^ (1 / p - 1)` forms, proved unconditionally), `prop:nets`, and counterexamples (`isPAmenableWith_one_subinterval_unitInterval_rpow`, `not_unitInterval_rpow_no_complementably_pAmenable`) refuting the unlabelled remark (`pNorm_arxiv.tex:734–736`).

### Reusable Shared Modules

- `PaperLib.Analysis.LipschitzFreeP.PMetricSpace` — `Metric.IsPMetric`, `Metric.isPMetric_one_iff`, `NormedSpace.IsPBanachSpace`, `MeasureTheory.QuasiMetric.minDistLipschitzConst` calculus (`Metric.IsPMetric.minDistLipschitzConst_id_eq_one`).
- `PaperLib.Analysis.LipschitzFreeP.PConvexHull` — `Convex.IsPConvex`, `Convex.pConvexHull`, `p`-Carathéodory basis norm infimum.
- `PaperLib.Analysis.LipschitzFreeP.MolecularSpace` — `NormedSpace.MolecularSpace`, `delta`, intrinsic `p`-norm via rooted-tree cancellation.
- `PaperLib.Analysis.LipschitzFreeP.FreeSpace` — `NormedSpace.LipschitzFreeP`, `lift`, `canonicalLinearization`, `inclusionLinearization`, `changeRoot`.
- `PaperLib.Analysis.LipschitzFreeP.FiniteSubspaceEmbedding` — `IsLinearIsomorphicEmbeddingWith`, `IsCrudelyFinitelyRepresentable`, finite-dimensional perturbation stability.
- `PaperLib.Topology.MetricSpace.BassoRetraction` — `Metric.IsSetRetraction`, `Metric.powDist`, `Metric.IsPMetric.exists_retraction`, `Metric.IsPMetric.exists_lipschitz_extension`.
- `PaperLib.Analysis.MetricGraph.RealTreeExtension` — `Metric.IsRealTree.bimaTreeExtensionConst`, `Metric.IsRealTree.exists_lipschitz_extension_pBanach_const`, `Metric.IsRealTree.BimaQuantitativeExtensionHypothesis`.
- `PaperLib.Analysis.MetricGraph.SharpTreeExtension` — `PaperLib.Metric.IsRealTree.exists_lipschitz_extension_pBanach_sharp`, `PaperLib.Metric.IsRealTree.exists_lipschitz_extension_pBanach_bimaConst`, `PaperLib.Metric.IsRealTree.bimaQuantitativeExtensionHypothesis` (unconditional standard-Lean-axioms proof of the `(2727 / 400) * 9 ^ (1 / p - 1) ≤ 7 * 12 ^ (1 / p - 1)` real-tree extension constant).

## Selected Source Correspondence

| Source item (`pNorm_arxiv.tex`) | Primary Lean declarations (`Papers.arxiv_2311_02920.*`) |
|:--- |:--- |
| `fact:wlogFinite` (L142–146) | `wlogFinite_finset`, `wlogFinite`, `wlogFinite_deltaSum` |
| `def:trees` (L152–170), Notation (L183–188) | `RootedTree`, `treeDesc`, `treePred`, `treeLeaves`, `subtreeVertices`, `treeFunctional` |
| `thm:algorithm` (L174–179) | `isLeast_treeFunctional`, `norm_eq_sInf_treeFunctional` |
| `lem:pConvexHullBall` (L194–198) | `pConvexHullBall_basis_isLeast`, `pConvexHullBall_basis_formula` |
| `lem:allBases` (L215–228) | `allBases_eq_treeBases`, `not_linearIndependent_unorderedTreeDiffSet_real` |
| `lem:coefficients` (L232–237) | `treeBasis_coefficients`, `treeBasis_coefficients_sum` |
| `cor:twoPointsFormula` (L278–284) | `twoPointsFormula_of_eq`, `twoPointsFormula_finset` |
| `thm:positiveCoef` (L290–320), `rem:amenability` (L322–324) | `positiveCoef_tfae`, `discreteMetric_fin_positiveCoef_properties` |
| `def:amen_p` (L328–344), `fact:choiceOfZero`, `fact:attainMin` | `IsPAmenableWith`, `amenConst`, `absAmenSpace`, `absAmenBounded`, `absAmen`, `amenConst_independent_of_basepoint`, `exists_deltaSum_eq_amenConst` |
| `lem:removeNullVertex`, `prop:omitPoints` (L377–413) | `removeNullVertex_le`, `isLeast_omitPoints`, `norm_deltaSum_eq_sInf_omitPoints` |
| `prop:addTooManyPoints` (L417–443) | `addTooManyPoints_isLeast`, `addTooManyPoints_norm`, `not_isLeast_addTooManyPoints_infinite`, `absAmen_eq_absAmenBounded_two_mul_sub_one`, `addTooManyPoints_binarySteinerTrees` |
| `lem:technical`, `prop:optimalAddPoint`, `thm:isomAmen` (L448–532) | `threePointAuxBound_le_norm_rpow`, `norm_optimalAddDist_rpow_eq`, `isomAmen` |
| `lem:modifySubspace`, `lem:splitTheTree`, `prop:leafesInSubspace` (L550–625) | `amenConst_le_treeMetric`, `splitTheTree`, `exists_proper_subspace_amenConst_le_of_treeLeaves_ne` |
| `thm:reductionExamples` (L633–655) | `absAmenBounded_eq_sup_weightedTrees`, `absAmen_eq_sup_weightedTrees_exact`, `not_absAmenBounded_eq_sup_weightedTrees_exactLeaves` |
| `fact:upperEstimateOneMorPoint`, `prop:estimateOneMorePoint`, `thm:basso` (L660–714) | `absAmenBoundedExact_succ_le_rpow`, `iSup_absAmenBoundedExact_succ_eq_rpow`, `absAmenBoundedExact_le_basso`, `absAmen_le_rpow`, `not_absAmenBounded_succ_le_rpow`, `not_iSup_absAmenBounded_succ_eq_rpow`, `not_absAmenBounded_le_basso` |
| `thm:bima`, `thm:metricSolution`, `thmx:main` (L113–114, L720–732) | `lipschitz_extension_isRealTree_pBanach`, `lipschitz_extension_isRealTree_pBanach_quantitative`, `iSup_absAmen_one_le_bimaTreeExtensionConst`, `iSup_absAmen_one_le_of_bimaQuantitative`, `isPAmenableWith_of_metricSpace`, `isPAmenableWith_of_metricSpace_of_bimaQuantitative`, `isLinearIsomorphicEmbeddingWith_inclusionLinearization_of_metricSpace`, `isLinearIsomorphicEmbeddingWith_inclusionLinearization_of_metricSpace_of_bimaQuantitative` |
| Unlabelled `remark` (L734–736) | `isPAmenableWith_one_subinterval_unitInterval_rpow`, `not_unitInterval_rpow_no_complementably_pAmenable` |
| `prop:nets` (L740–748) | `isCrudelyFinitelyRepresentable_lipschitzFreeP_net_space`, `isCrudelyFinitelyRepresentable_lipschitzFreeP_space_net` |
| `prop:estimateTwoPoints` (L755–788) | `estimateTwoPoints_general`, `estimateTwoPoints_diag_rpow`, `estimateTwoPoints_diag`, `one_lt_absAmen_two_thirds_one_two` |
| Section 4 Questions 1–3 (`sec:open`, L796–808) | `OpenQuestion1`, `not_openQuestion1_diag`, `not_openQuestion1_one`, `OpenQuestion2`, `not_openQuestion2`, `OpenQuestion2Sharp`, `OpenQuestion3` |
