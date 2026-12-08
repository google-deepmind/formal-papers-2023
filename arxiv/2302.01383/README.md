# Limiting Sets in Digital Topology

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Laurence Boxer, *"Limiting Sets in Digital Topology"*, `arXiv:2302.01383v3`.

## Formalization Notes

The notes below record statement discrepancies and boundary notes encountered while formalizing Laurence Boxer, *"Limiting Sets in Digital Topology"*, `arXiv:2302.01383v3` (`main.tex`), together with the corresponding Lean 4 counterexamples and amended theorems in `namespace Papers.arxiv_2302_01383`.

---

### 1. Theorem 2.10, Second Bullet — Singleton Box Boundary Case (, `main.tex`, lines 362–375)

- **Source statement (`arXiv:2302.01383v3`, §2.4, lines 365–374)**: For $X = \prod_{i=1}^n [r_i, s_i]_{\mathbb{Z}}$ ($r_i \le s_i$ per line 95) and corner set $A = \prod_{i=1}^n \{r_i, s_i\}$, the second bullet states that $A$ is a freezing set for $(X, c_1)$ that is minimal for $n \in \{1, 2\}$.
- **Note**: When $r_i = s_i$ for every $i \in \{1, \dots, n\}$, the box $X = A = \{r\}$ is a singleton while $\emptyset \subsetneq \{r\}$ already freezes $(X, c_1)$, so $A$ is not a minimal freezing set. (Compare Theorem 4.1 on line 860, which explicitly includes $\#T > 1$, and Proposition 3.5 on line 495, whose $m = 0$ case gives $s_1 - r_1 > 0$.)
- **Lean counterexamples (`Preliminaries.lean`)**: `not_isMinimalFreezingSet_rectCorners_of_lower_eq_upper` and `not_isMinimalFreezingSet_singleton_interval_witness` (on $[0, 0]_{\mathbb{Z}}$ under $c_1$-adjacency).
- **Amended Lean statements (`Preliminaries.lean`)**: `isMinimalFreezingSet_rectCorners_iff` and `isMinimalFreezingSet_rectCorners_of_lt` establish that for $n \in \{1, 2\}$, the corner set of $R$ is a minimal freezing set under $c_1$-adjacency if and only if $\exists i,\ r_i < s_i$ (equivalently $\#X > 1$).

---

### 2. Example 3.4 — Unrestricted vs. Nonempty Subset Minimality on $([0, 1]_{\mathbb{Z}}, c_1)$ (`main.tex`, lines 465–474)

- **Source statement (`arXiv:2302.01383v3`, §3.1, lines 465–468)**: States that $\{0\}$ is a minimal $(0, 1)$-limiting set for $([0, 1]_{\mathbb{Z}}, c_1)$, while not $(0, 0)$-limiting.
- **Note**: Definition 3.2 (, lines 415–430) allows arbitrary subsets $A \subset X$ without requiring $A \neq \emptyset$ (matching Proposition 3.5 at $b - a \le m$ on lines 522–525 and Theorem 4.2 at $\#T = 2$ on lines 935–938, where $\emptyset$ is noted to be the minimal $(1, 1)$-limiting set). Since $\mathrm{diam}([0, 1]_{\mathbb{Z}}, c_1) = 1$, every self-map of $[0, 1]_{\mathbb{Z}}$ is already a $1$-map, so $\emptyset \subsetneq \{0\}$ is $(0, 1)$-limiting.
- **Lean counterexamples (`LimitingSets.lean`)**: `unitIntervalEmpty_isLimitingSet_zero_one` and `unitIntervalZero_not_isMinimalLimitingSet_zero_one`.
- **Amended Lean statements (`LimitingSets.lean`)**: `unitIntervalEmpty_isMinimalLimitingSet_zero_one` proves that $\emptyset$ is the minimal $(0, 1)$-limiting set under Definition 3.2, while `unitIntervalZero_minimal_nonempty_limitingSet` proves that $\{0\}$ is minimal among nonempty $(0, 1)$-limiting sets (alongside `unitIntervalZero_isLimitingSet_zero_one` and `unitIntervalZero_not_isLimitingSet_zero_zero`).

---

### 3. Theorem 5.2 — Corner $(m, m)$-Limitation on $n$-Cubes under $c_n$-Adjacency (, `main.tex`, lines 1010–1024)

- **Source statement (`arXiv:2302.01383v3`, §5.2, lines 1010–1017)**: For $X = \prod_{i=1}^n [a_i, b_i]_{\mathbb{Z}}$, corner set $A = \prod_{i=1}^n \{a_i, b_i\}$, and $m > 0$, asserts that if $f \in C(X, c_n)$ satisfies that $f|_A$ is an $m$-map, then $f$ is an $m$-map, so $(X, c_n)$ is $(A, m, m)$-limited.
- **Note**: The proof appeals to the $c_1$ argument of Theorem 5.1, which relies on the additivity of coordinate displacements in the $\ell_1$ metric $d_{(X, c_1)}$. Under $c_n$-adjacency, shortest-path distance on $X$ is the $\ell_\infty$ metric $\max_i |x_i - y_i|$, so a non-corner boundary point can move by $m + 1$ in one coordinate while remaining at $\ell_\infty$-distance $\le m$ from the image of an adjacent corner; Example 3.8 (, lines 562–582) of the same paper already exhibited this phenomenon on $([0, 2]_{\mathbb{Z}}^2, c_2)$ at $m = 1$. More generally, for every $n \ge 2$ and every $m \ge 1$, on $X = [0, m + 1]_{\mathbb{Z}}^n$ the $c_n$-continuous self-map sending $(1, 0, \dots, 0) \mapsto (1, m + 1, 0, \dots, 0)$ and clamping coordinate $1$ by $\min(x_1 + m, m + 1)$ elsewhere restricts to an $m$-map on $A$ while moving $(1, 0, \dots, 0)$ by $c_n$-distance $m + 1$.
- **Lean counterexamples (`TreesAndCubes.lean`)**: `cnCubeCounterexampleMap`, `cnCubeCounterexampleMap_isDigitalContinuous`, `cnCubeCounterexampleMap_isNMapOn_corners`, `cnCubeCounterexampleMap_not_isNMap`, `not_isLimitingSet_cnCubeCorners`, and `not_isLimitingSet_rectCorners_cuTop_of_sideLen`.
- **Amended Lean statements (`TreesAndCubes.lean`)**:
  1. Under $c_1$-adjacency in any dimension $n$, $(X, c_1)$ is $(A, m, m)$-limited for every $m \in \mathbb{N}$ (`isLimitingSet_rectCorners_cuOne`).
  2. Under $c_n$-adjacency, replacing the corner set $A$ by the digital boundary $\mathrm{Bd}(X)$ yields $(\mathrm{Bd}(X), m, m)$-limitation for every $m \in \mathbb{N}$ (`isLimitingSet_digitalBoundary_cuTop`).
  3. On cubes $X = [0, L]_{\mathbb{Z}}^n$ ($n \ge 2$, $m \ge 1$) under $c_n$-adjacency, the corner set $A$ is $(m, m)$-limiting if and only if $L \le m$ (`isLimitingSet_cubeCorners_cuTop_iff`).

---

### 4. Remark 5.4 — Side-Length Threshold for Coldness vs. Freezing of Corners under $c_n$-Adjacency (`main.tex`, lines 1036–1043)

- **Source statement (`arXiv:2302.01383v3`, §5.2, lines 1036–1043)**: States that $0$ cannot be included as a value of $m$ in Theorem 5.2 because, by Proposition 5.3, if $b_i - a_i > 2$ for some index $i$, then the corner set $A$ is not cold (`1`-cold) and therefore is not a freezing set for $(X, c_n)$.
- **Note**: At side length $b_i - a_i = 3 > 2$ (for example $X = [0, 3]_{\mathbb{Z}}^n$), every coordinate in $[0, 3]_{\mathbb{Z}}$ lies within distance $1$ of $\{0, 3\}$, so $A$ is $c_n$-dominating in $X$ (and in $\mathrm{Bd}(X)$) and is in fact a $1$-cold set for $(X, c_n)$. Likewise, if another coordinate has side length $1$ (such as $X = [0, 4]_{\mathbb{Z}} \times [0, 1]_{\mathbb{Z}}$), $A$ remains $1$-cold even when $b_1 - a_1 = 4$. Failure of $1$-coldness via Proposition 5.3 requires $n \ge 2$, $b_j - a_j \ge 2$ in every coordinate, and $b_i - a_i \ge 4$ in some coordinate, whereas failure of $(A, 0, 0)$-limitation (freezing) already holds whenever $n \ge 2$, $b_j > a_j$ for all $j$, and $b_i - a_i \ge 2$ for some $i$.
- **Lean counterexamples (`TreesAndCubes.lean`)**: `isColdSet_cubeThree_corners_cuTop` (on $[0, 3]_{\mathbb{Z}}^n$ for $n \ge 1$) and `isColdSet_four_by_one_corners_cuTop` (on $[0, 4]_{\mathbb{Z}} \times [0, 1]_{\mathbb{Z}}$).
- **Amended Lean statements (`TreesAndCubes.lean`)**: `isColdSet_rectCorners_cuTop_of_sideLen_le_three` (corners are $1$-cold whenever all side lengths are $\le 3$), `not_isColdSet_rectCorners_of_ge_four` (corners fail to be $1$-cold when $n \ge 2$, all side lengths are $\ge 2$, and some side length is $\ge 4$), and `not_isLimitingSet_zero_zero_rectCorners_cuTop_of_sideLen_ge_two` (corners fail to be $(0, 0)$-limiting whenever $n \ge 2$, all side lengths are $\ge 1$, and some side length is $\ge 2$).

---

### 5. Theorem 6.5 — Three-Point $(m, m)$-Limiting Sets on Digital Cycles (`main.tex`, lines 1143–1189)

- **Source statement (`arXiv:2302.01383v3`, §6, lines 1143–1158)**: For a digital simple closed curve $C_v$ ($v \ge 4$) covered by the unique shorter arcs $R_{ij}, R_{ik}, R_{jk}$ determined by $A = \{x_i, x_j, x_k\} \subset C_v$ and $0 \le m \le \min\{D(v), \mathrm{length}(R_{ij})/2, \mathrm{length}(R_{ik})/2, \mathrm{length}(R_{jk})/2\}$, states that $(C_v, \kappa)$ is $(A, m, m)$-limited.
- **Note**: Line 1163 invokes Proposition 6.3 to conclude that every $f \in C(C_v, \kappa)$ under consideration is surjective; however, Proposition 6.3 applies to global $D(v)$-maps on even cycles, whereas the hypothesis of $(A, m, m)$-limitation only assumes that the restriction $f|_A$ is an $m$-map on the $3$-point subset $A$. On the even cycle $C_8$ with $A = \{0, 3, 5\}$ and $m = 1$, the unique shorter arcs have lengths $3, 2, 3$ covering $C_8$, $D(8) = 1$, and $m = 1 \le \min\{1, 3/2, 2/2, 3/2\} = 1$, yet the non-surjective digitally continuous map $f = [1, 2, 3, 3, 4, 4, 3, 2]$ satisfies $d(a, f(a)) \le 1$ for every $a \in A$ while moving vertex $6$ to vertex $3$ at distance $3 > 1$.
- **Lean counterexamples (`Cycles.lean`)**: `cycleEightCounterexampleMap`, `not_isLimitingSet_cycleGraph_eight_counterexample`, and `not_isLimitingSet_triple_cycleGraph_of_le`.
- **Amended Lean statements (`Cycles.lean`)**: `isLimitingSet_triple_cycleGraph_of_two_mul_add_lt`, `isLimitingSet_triple_cycleGraph_iff`, and `isLimitingSet_triple_cycleGraph_iff_of_le_cycleBoundD` prove that for $v \ge 4$ and $m \le D(v)$ (more generally $m < \lfloor v / 2 \rfloor$), a shortest-arc-covering triple $A = \{x_i, x_j, x_k\}$ is $(m, m)$-limiting for $C_v$ if and only if $2m + 2\max(\mathrm{length}(R_{ij}), \mathrm{length}(R_{jk}), \mathrm{length}(R_{ki})) < v$.

---

### 6. Example 7.2 — Singleton-Retract Bound $h$ vs. $\mathrm{diam}(X, \kappa) \le 2h$ (, `main.tex`, lines 1240–1253)

- **Source statement (`arXiv:2302.01383v3`, §7, lines 1240–1253)**: For a finite connected digital image $(X, \kappa)$, $x_0 \in X$, $A = Y = \{x_0\}$, and $h = H_{d_{(X, \kappa)}}(X, Y) = \max_{x \in X} d_{(X, \kappa)}(x, x_0)$, notes that Theorem 7.1 gives $(A, 0, 3h)$-limitation, and states on line 1251 that $(X, \kappa)$ is $(A, 0, h)$-limited by Remark 3.3 (`\ref{elementaryProps}`).
- **Note**: Remark 3.3 (fourth bullet, lines 450–452) gives $(A, 0, \mathrm{diam}(X, \kappa))$-limitation rather than $(A, 0, h)$-limitation, and the eccentricity $h$ of $x_0$ can equal $\frac{1}{2}\mathrm{diam}(X, \kappa)$. On $X = [-1, 1]_{\mathbb{Z}}$ under $c_1$-adjacency with $x_0 = 0$, $h = 1$, while $f(x) = |x|$ (from Example 3.13 of the paper) is $c_1$-continuous, fixes $0$, and maps $-1 \mapsto 1$ at distance $2 > 1 = h$.
- **Lean counterexample (`RetractsProductsInfinite.lean`)**: `singletonRetract_not_isLimitingSet_hausdorff_witness`.
- **Amended Lean statements (`RetractsProductsInfinite.lean`)**: `singleton_isLimitingSet_zero_two_mul` and `singleton_isLimitingSet_zero_diam_and_two_mul_hausdorffDist` prove that $(X, \kappa)$ is both $(\{x_0\}, 0, \mathrm{diam}(X, \kappa))$-limited and $(\{x_0\}, 0, 2h)$-limited, with $\mathrm{diam}(X, \kappa) \le 2h$ strictly improving the retract bound $3h$ whenever $h > 0$.

---

### 7. Proposition 9.1 — Finite Subsets of Infinite Digital Images (`main.tex`, lines 1416–1443)

- **Source statement (`arXiv:2302.01383v3`, §9, lines 1416–1420)**: States that for any infinite subset $X \subset \mathbb{Z}^d$, $1 \le u \le d$, any $m, n \in \mathbb{N}^* = \{0, 1, 2, \dots\}$, and any finite $A \subset X$, $(X, c_u)$ is not $(A, m, n)$-limited.
- **Note**: The proof (lines 1422–1437) applies the coordinatewise clamping retraction $r_d : \mathbb{Z}^d \to [-k, k]_{\mathbb{Z}}^d$ of the ambient lattice $\mathbb{Z}^d$, which restricts to a self-map of $X$ only when $r_d(X) \subseteq X$. An arbitrary infinite $c_u$-connected digital image $X \subset \mathbb{Z}^d$ need not admit any retraction onto a finite subset: lifting the Fréchet–Kuratowski isometric embedding of a $21$-vertex tripartite step-cylinder on $\mathbb{Z}/3\mathbb{Z} \times \mathbb{Z}/7\mathbb{Z}$ along a ray $k \in \mathbb{N}$ produces an infinite $c_{22}$-connected subset `cylInfSet` of $\mathbb{Z}^{22}$ whose $7$-point base slice `cylFreezeSet` ($k = 0$) is a finite nonempty freezing set, making $(X, c_{22})$ $(A, 0, n)$-limited for every $n \in \mathbb{N}$.
- **Lean counterexamples (`RetractsProductsInfinite.lean`)**: `cylFreezeSet_isFreezingSet`, `cylInfGraph_isLimitingSet_zero`, and `exists_infinite_connected_cuAdj_limitingSet_counterexample`.
- **Amended Lean statements (`RetractsProductsInfinite.lean`)**: `ambientGrid_not_isLimitingSet` (proving the statement on the full grid $X = \mathbb{Z}^d$ for $0 < d$ and $1 \le u$), `infinite_cuAdj_not_isLimitingSet_of_finite_retract` (for infinite $c_u$-connected $X \subseteq \mathbb{Z}^d$ retracting onto a finite subset containing $A$), and `infinite_cuAdj_not_isLimitingSet_of_clamp_closed` (for infinite $c_u$-connected $X \subseteq \mathbb{Z}^d$ closed under coordinate clamping onto arbitrarily large cubes $[-k, k]_{\mathbb{Z}}^d$).

## Source & Attribution

- **Title**: *Limiting Sets in Digital Topology*
- **Author(s)**: Laurence Boxer
- **Copyright**: Copyright © 2023 Laurence Boxer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.01383 (`arXiv:2302.01383v3`); arXiv math.GN (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled mathematical definition, lemma, proposition, theorem, corollary, remark, and example in Sections 2–9 of `arXiv:2302.01383v3` (excluding uncompiled `\begin{comment}...\end{comment}` blocks on lines 242–249 and 1349–1409, and narrative prose in Sections 1 and 10) is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero imported megatheorems and zero open-conjecture hypotheses.

Digital images and graph adjacencies are modeled on `SimpleGraph V` together with integer-lattice subsets `Set (Fin n → ℤ)` equipped with `Combinatorics.Grid.cuAdjGraph n u`, integer intervals `Combinatorics.Grid.intInterval`, generalized axis-parallel boxes `Combinatorics.Grid.GenIntRect`, cycle graphs `SimpleGraph.cycleGraph`, and strong/generalized normal products. Where compiled statements in `arXiv:2302.01383v3` exhibit boundary or hypothesis discrepancies, both explicit counterexamples satisfying the paper's standing assumptions and sharp amended theorems are proved; see `## Formalization Notes`.

## Section-to-Module Mapping

| Paper Section (`arXiv:2302.01383v3`) | Lean Module | Principal Formalized Results |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2302_01383/` | Public re-export of all section modules for `Papers.arxiv_2302_01383`. |
| §2 Preliminaries (lines 91–390) | `Papers/arxiv_2302_01383/Preliminaries.lean` | $c_u$-neighborhoods and low-dimensional degrees (`cuAdjGraph_low_dim_degrees`), Rosenfeld boundary $\mathrm{Bd}(X)$ (`digitalBoundary`, `mem_digitalBoundary_genIntRect_iff`), coordinate projections (`coordProj`, `isDigitalContinuous_coordProj`), digital arcs and shortest-arc metric (`IsDigitalArc`, `dist_eq_sInf_isDigitalArc`), metric balls and diameter (`mem_metricBall_iff_dist_le`, `metricBall_one_eq_closedNeighborSet`, `exists_dist_eq_diam_of_connected`), cycle distance and unique shortest arcs (`cycleGraph_dist_eq`, `exists_unique_shortest_walk_cycleGraph`), and freezing sets for shortest paths, boxes, and cycles (`fixed_on_unique_shortest_walk`, `fixed_of_fixed_on_rectCorners`, `isFreezingSet_rectCorners_cuOne`, `isMinimalFreezingSet_rectCorners_iff`, `isMinimalFreezingSet_triple_cycleGraph`). |
| §3 $n$-limited sets (lines 391–850) | `Papers/arxiv_2302_01383/LimitingSets.lean` | $s$-cold sets (`IsSColdSet`, `IsColdSet`), $n$-maps and $(m, n)$-limiting sets (`IsNMapOn`, `IsNMap`, `IsLimitingSet`, `IsMinimalLimitingSet`), Remark 3.3 equivalences and composition (`isNMap_zero_iff_eq_id`, `isLimitingSet_zero_iff_isSColdSet`, `isLimitingSet_one_one_iff`, `isLimitingSet_diam`, `IsLimitingSet.mono_params`, `IsNMap.comp`), interval endpoint limitation (`intIntervalEndpoints_isLimitingSet`, `intIntervalEndpoints_isMinimalLimitingSet_iff`), planar $c_2$-cold boundary sets and Example 3.8 / Figure 1 (`rectBoundary_isColdSet_cuAdj_two`, `squareTwoExampleMap`, `squareTwoCorners_not_isLimitingSet_one_one`), isomorphism invariance (`IsDigitalIso.isLimitingSet_image`, `IsDigitalIso.isMinimalLimitingSet_image`), $(m + 2k)$ metric-cover and $(m + 2)$ dominating-set bounds (`isLimitingSet_add_two_mul_of_dist_cover`, `isLimitingSet_add_two_of_isDominatingSet`, `symmUnitIntervalAbsMap_witness`), ambient vs. induced diameter bounds (`dist_le_induce_dist`, `diam_sub_two_mul_le_extrinsicDiam_range`, `diam_sub_two_mul_le_induce_diam_range_of_isDigitalContinuous`), Hausdorff vs. Borsuk continuity metric (`hausdorffDist_le_digitalContinuityDist`, `graphHausdorffDist_le_digitalContinuityDist_le_of_isNMap`), and rigid digital images including the $10$-vertex double hexagon of Figure 2 (`IsRigidDigital.eq_id_of_isNMap_one`, `rigidFigureTwo_isRigidDigital`). |
| §4 Trees & §5 Rectangles with axis-parallel sides (lines 851–1044) | `Papers/arxiv_2302_01383/TreesAndCubes.lean` | Finite tree leaf sets (`treeLeaves`), minimal leaf freezing sets (`isMinimalFreezingSet_treeLeaves_of_nontrivial`), leaf $(m, m)$-limitation and `#T ≠ 2` minimality characterization (`isLimitingSet_treeLeaves`, `isMinimalLimitingSet_treeLeaves_one_iff`), $c_1$ corner $(m, m)$-limitation (`isLimitingSet_rectCorners_cuOne`, `rect2DCorners_isLimitingSet_cuOne`), counterexample and adjusted formulations for $c_n$ hypercubes (`not_isLimitingSet_cnCubeCorners`, `isLimitingSet_digitalBoundary_cuTop`, `isLimitingSet_cubeCorners_cuTop_iff`), non-dominating boundary non-coldness (`not_isColdSet_of_not_isDominatingSet_digitalBoundary`), and Remark 5.4 coldness/freezing thresholds (`isColdSet_cubeThree_corners_cuTop`, `not_isColdSet_rectCorners_of_ge_four`, `not_isLimitingSet_zero_zero_rectCorners_cuTop_of_sideLen_ge_two`). |
| §6 Simple closed curves (lines 1045–1190) | `Papers/arxiv_2302_01383/Cycles.lean` | Threshold $D(v)$ (`cycleBoundD`), cycle rotations and flip isomorphisms (`isDigitalIso_cycleRotate`, `cycleFlip`, `isDigitalIso_cycleFlip`), continuous self-map classification on $C_v$ (`cycleGraph_continuous_trichotomy`), discrete antipodal theorem on even cycles (`exists_antipodal_cuAdjOrEq`), non-surjective displacement lower bound (`exists_four_mul_dist_ge_of_not_surjective`, `not_isNMap_cycleBoundD_of_not_surjective`), rotation displacement (`dist_cycleRotate_eq`, `isNMap_cycleRotate`), and $3$-point $(m, m)$-limiting sets on $C_v$ (`not_isLimitingSet_cycleGraph_eight_counterexample`, `isLimitingSet_triple_cycleGraph_iff`, `isLimitingSet_triple_cycleGraph_iff_of_le_cycleBoundD`). |
| §7 Limiting sets and retracts, §8 Cartesian products & §9 Infinite $X$ (lines 1191–1485) | `Papers/arxiv_2302_01383/RetractsProductsInfinite.lean` | Retract extension bounds (`isLimitingSet_of_isDigitalRetraction`, `isLimitingSet_of_isDigitalRetraction_hausdorff`), singleton-retract analysis (`singleton_isLimitingSet_three_mul_hausdorffDist`, `singletonRetract_not_isLimitingSet_hausdorff_witness`, `singleton_isLimitingSet_zero_diam_and_two_mul_hausdorffDist`), binary and generalized normal products (`normalProd_adj_iff`, `genNormalProd`, `isDigitalContinuous_piMap_genNormalProd_top_iff`, `isLimitingSet_proj_genNormalProd_top`), infinite $c_{22}$-connected cylinder counterexample and repaired infinite non-limitation theorems (`cylInfGraph_isLimitingSet_zero`, `ambientGrid_not_isLimitingSet`, `infinite_cuAdj_not_isLimitingSet_of_finite_retract`, `infinite_cuAdj_not_isLimitingSet_of_clamp_closed`), and $(m, m)$-limitation of $m\mathbb{Z}$ in $(\mathbb{Z}, c_1)$ (`mulIntSet_isLimitingSet`). |
