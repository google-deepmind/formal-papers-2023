# Branch-and-Bound versus Lift-and-Project Relaxations in Combinatorial Optimization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Gérard Cornuéjols and Yatharth Dubey,
*Branch-and-Bound versus Lift-and-Project Relaxations in Combinatorial Optimization*
(`arXiv:2311.00185`), proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) and zero external axiom dependencies.

## Formalization Notes

The notes below record minor boundary conditions, counting conventions, and quantifier refinements noted
while formalizing Gérard Cornuéjols and Yatharth Dubey, *Branch-and-Bound versus Lift-and-Project
Relaxations in Combinatorial Optimization* (`arXiv:2311.00185`), together with the corresponding
Lean 4 counterexamples and amended statements in `namespace Papers.arxiv_2311_00185`.

---

### 1. Section 1, Example 1 (`main.tex`, lines 148–154, `arXiv:2311.00185`) — Small-$n$ threshold ($n \ge 3$) on $K_n$

- **Source statement**: On the complete graph $K_n$, Example 1 states that the clique inequality
  $\sum_{v \in V} x_v \le 1$ is not valid for $SA^{n-3}(P)$, citing $\frac{1}{k+2}\mathbf{1} \in
  SA^k(P)$ for $1 \le k \le n - 2$ (and writes $P = \{x \in \mathbb{R}^n_+: x_u + x_v \le 1\
  \forall\ u, v \in V\}$, where distinct adjacent pairs $u \ne v$ in $[0, 1]^V$ are intended so
  binary stable-set indicators remain feasible).
- **Note**: When $|V| \le 2$, the fractional stable-set polytope of $K_V$
  (`edgeStableSetPolytope ⊤`) already coincides with its integer hull at round $0$, so
  $SA^k(P) = P_I$ and $\sum_{v \in V} x_v \le 1$ is valid at every level $k \in \mathbb{N}$
  (and $n - 3$ is negative for $n \le 2$; at $n = 3$, $SA^0(P) = P$ contains $(1/2, 1/2, 1/2)$ with
  sum $3/2 > 1$, while $1 \le k \le n - 2$ applies for $n \ge 4$).
- **Lean counterexample**: `edgeStableSetPolytope_top_eq_integerHull_of_card_le_two` and
  `completeGraph_sheraliAdams_eq_integerHull_of_card_le_two`
  (`Papers/arxiv_2311_00185/LiftAndProject.lean`).
- **Formalized statement**: `const_div_mem_sheraliAdams_completeGraph`,
  `completeGraph_sheraliAdams_not_sum_le_one`, and `completeGraph_sheraliAdams_ne_integerHull`
  (`3 ≤ Fintype.card V`, `Papers/arxiv_2311_00185/LiftAndProject.lean`).

---

### 2. Section 2.2, Theorem 2 (, `main.tex`, lines 240–248, and Section 4, line 400, `arXiv:2311.00185`) — Threshold $t \ge 2$ and active equality face $\{x \in (P^J)_I : c x = \delta\}$

- **Source statement**: Theorem 2 (`lines 240–248`) lets $P \subseteq [0, 1]^n$ be a polytope whose
  integer hull $P_I$ is full-dimensional with facet $c x \ge \delta$, lets $t \in [n - 1]$, and
  assumes that for every $J \subset [n]$ with $|J| = n - t$: (1) $\dim((P^J)_I) = n - |J| = t$,
  (2) $\{x \in P^J : c x \ge \delta\}$ is a facet of $(P^J)_I$, and (3) there exists $x^J \in P^J$
  with $c x^J < \delta$, concluding $L^{n-t}(P) \ne P_I$. In Section 4 (`line 400`), the proof of
  Theorem 6 cites Theorem 2 at $t = 1$ on the no-good polytope for
  $S = \{0\}$.
- **Note**:
  1. At $t = 1$ ($n \ge 2$), hypotheses (1) and (3) of Theorem 2 cannot hold simultaneously on
     $P \subseteq [0, 1]^n$: for $|J| = n - 1$ with $\{r\} = [n] \setminus J$, the slice $P^J$ is
     contained in the segment $[0, e_r]$, so $\dim((P^J)_I) = 1$ forces both $0$ and $e_r$ into
     $(P^J)_I$ and therefore $P^J = [0, e_r] = (P^J)_I \subseteq P_I$, contradicting $c x^J <
     \delta$ under validity of $c x \ge \delta$ on $P_I$. On the no-good polytope for $S = \{0\}$
     (`line 400`), $0 \notin P$ gives $(P^J)_I = \{e_r\}$ of affine dimension $0$ rather than $1$;
     the conclusion $L^{n-1}(P) \ne P_I$ of Theorem 6 still holds unconditionally via a direct
     inductive witness (`noGoodWitnessPoint`). Theorem 2 holds for all $2 \le t \le n - 1$ (while
     Claim 1  holds for all $1 \le t \le n - 1$).
  2. In item 2 (`line 244`), the superlevel set $\{x \in P^J : c x \ge \delta\}$ equals $(P^J)_I$
     whenever $P = P_I$ and $c x \ge \delta$ is valid, whereas a facet must be a proper face; the
     intended active face is $\{x \in (P^J)_I : c x = \delta\}$, as written in the proof of Claim 1
     (`line 257`).
- **Lean counterexamples**: `lp_lower_bound_contradiction_at_t_eq_one` and
  `not_isFacet_superlevel_unitCube_fin2` (`Papers/arxiv_2311_00185/LiftAndProject.lean`), and
  `noGoodPolytope_zero_slice_affineDim_eq_zero`
  (`Papers/arxiv_2311_00185/NoGoodLowerBounds.lean`).
- **Amended statements**: `claim_smaller_J` ($1 \le t < |n|$),
  `exists_lt_on_iteratedLiftAndProject` and `iteratedLiftAndProject_ne_integerHull` ($2 \le t <
  |n|$, `Papers/arxiv_2311_00185/LiftAndProject.lean`), and
  `noGood_iteratedLiftAndProject_ne_integerHull_of_l1_isolated`
  (`Papers/arxiv_2311_00185/NoGoodLowerBounds.lean`).

---

### 3. Section 3.1, Proof of Theorem 4 (, `main.tex`, line 351, `arXiv:2311.00185`) — Single-row knapsack $P_{n, q}$ at $n = 1$

- **Source statement**: Theorem 4 states that for every integer $q \ge 3$, there exists a polytope
  $P \subseteq [0, 1]^n$ for which $\sum_{i \in [n]} x_i \le 2 - \frac{2}{q}$ is valid while
  $SA^{\lfloor n(q-2)/(q-1) \rfloor}(P) \ne P_I$. The proof on line 351 chooses the single-row
  knapsack polytope $P_{n, q} = \{x \in [0, 1]^n \mid \sum_{j \in [n]} q x_j \le 2(q - 1)\}$ and
  cites Theorem 5 of Karlin–Mathieu–Nguyen (2011) (whose degree-based level convention shifts rounds
  by $1$ relative to $SA^0(P) = P$).
- **Note**: At $n = 1$, $2(q - 1)/q \ge 4/3 > 1$ for every $q \ge 3$, so
  $P_{1, q} = [0, 1]^1 = (P_{1, q})_I$ and $SA^0(P_{1, q}) = (P_{1, q})_I$. On the single-row
  polytope $P_{n, q}$, the degree-$1$ truncated moment separation holds when $n \ge q$ (equivalently
  $t = \lfloor n(q-2)/(q-1) \rfloor \le n - 2$). Meanwhile, the existential statement of Theorem 4
  itself holds for **all** $n \ge 1$ and $q \ge 3$ (using $[0, 1/2]$ at $n = 1$ and
  $\{x \in [0, 1]^n \mid \frac{1}{2} \le \sum_i x_i \le 2 - \frac{2}{q}\}$ for $n \ge 2$).
- **Lean counterexample**: `uniformKnapsack_fin1_sheraliAdams_eq_integerHull`
  (`Papers/arxiv_2311_00185/SkewedTrees.lean`).
- **Amended statements**: `exists_knapsack_sheraliAdams_ne_integerHull` (all $n \ge 1, q \ge 3$)
  and `uniformKnapsack_sheraliAdams_ne_integerHull` ($P_{n, q}$ for $3 \le q \le n$)
  (`Papers/arxiv_2311_00185/SkewedTrees.lean`).

---

### 4. Section 3.2, Theorem 5 (, `main.tex`, lines 370–372, `arXiv:2311.00185`) — Unit-cube bounds and threshold $n \ge 3(d + 1)$

- **Source statement**: Theorem 5 defines $P = \{x \in \mathbb{R}^n_+: x_u + x_v \le 1\ \forall\
  uv \notin E\}$ on an $n$-vertex graph $G$ of clique number $k$ and degeneracy $d$, and states
  $\mathcal{T}^{\pi, k}(P) = P_I$ while $SA^{\lfloor n/(d+1) - 3 \rfloor}(P) \ne P_I$.
- **Note**:
  1. Without the standing hypercube bounds $x \in [0, 1]^V$ of Section 2, any universal vertex of
     $G$ (such as on $K_2$) has no non-edges, so $\{x \in \mathbb{R}^n_+: x_u + x_v \le 1\ \forall\
     uv \notin E\}$ is unbounded rather than a polytope in $[0, 1]^n$.
  2. The Sherali–Adams lower bound $SA^{\lfloor n/(d+1) - 3 \rfloor}(P) \ne P_I$ requires
     $n \ge 3(d + 1)$ so that $\lfloor n/(d + 1) \rfloor \ge 3$: on the edgeless $2$-vertex graph
     $G = \bot$ on `Fin 2` ($n = 2, d = 0, k = 1$, where $n < 3(d + 1)$), the fractional clique
     polytope $\{x \in [0, 1]^2 \mid x_0 + x_1 \le 1\}$ is already integral, so $SA^t(P) = P_I$ for
     every $t \in \mathbb{N}$.
- **Lean counterexamples**: `not_isBounded_nonneg_fractionalCliqueSet_top_fin2` and
  `fractionalClique_bot_fin2_sheraliAdams_eq_integerHull`
  (`Papers/arxiv_2311_00185/SkewedTrees.lean`).
- **Amended statements**: `skewedKTree_hull_fractionalCliquePolytope` (unconditional on
  `fractionalCliquePolytope G ⊆ unitCube V`) and `fractionalClique_sheraliAdams_ne_integerHull`
  (under `3 * (G.degeneracy + 1) ≤ Fintype.card V`, `Papers/arxiv_2311_00185/SkewedTrees.lean`).

---

### 5. Section 4, Theorem 6 (, `main.tex`, line 392, `arXiv:2311.00185`) — Tree size bound $3 n |S|$ at $S = \emptyset$

- **Source statement**: Theorem 6 states that for any $S \subseteq \{0, 1\}^n$, the no-good polytope
  $P$ admits a branch-and-bound tree $\mathcal{T}$ of size at most $3 n |S|$ with
  $\mathcal{T}(P) = P_I$.
- **Note**: Every branch-and-bound tree has at least one node (`1 ≤ T.size`), whereas
  $3 n |S| = 0$ when $S = \emptyset$ (or $n = 0$). The pruned prefix tree constructed in the proof
  has at most $n |S|$ internal nodes and hence size at most $2 n |S| + 1$ for all $n$ and $S$, which
  satisfies $|\mathcal{T}| \le 3 n |S|$ whenever $n \ge 1$ and $S \ne \emptyset$.
- **Lean counterexample**: `no_bbTree_size_le_three_mul_empty`
  (`Papers/arxiv_2311_00185/NoGoodLowerBounds.lean`).
- **Amended statements**: `exists_noGood_bbTree_add_one` (unconditional $|\mathcal{T}| \le
  2 |n| |S| + 1$) and `exists_noGood_bbTree` ($|\mathcal{T}| \le 3 |n| |S|$ for nonempty $n$ and
  $S$, `Papers/arxiv_2311_00185/NoGoodLowerBounds.lean`).

---

### 6. Section 6, Theorem 8, Lemma 3, Lemma 4, and Remark 5 (`main.tex`, lines 517–550, `arXiv:2311.00185`) — Non-strict universal squeeze vs existential strictness, and ordering alignment in Remark 5

- **Source statements**: Theorem 8 (`lines 518–519`), Lemma 3 (`line 530`), and Lemma 4 (`line 542`)
  write strict inclusions $L^k(P) \subsetneq T^k(P) \subsetneq B^k(P)$ universally for all polytopes
  $P \subseteq [0, 1]^n$ and all $k \in [n]$. Remark 5 (`line 524`) exhibits
  $T^k(P) \subsetneq \mathcal{T}^{\pi, k}(P)$ via the singleton
  $P = \{x \mid x_1, \dots, x_k = 1,\; x_{k+1}, \dots, x_n = 1/2\}$.
- **Note**:
  1. Universally over $P \subseteq [0, 1]^n$ and $k \in [n]$, the valid inclusions are non-strict
     ($L^k(P) \subseteq T^k(P) \subseteq B^k(P)$): at $k = 1$, $L^1(P) = T^1(P) = B^1(P)$ holds for
     every $P$ (as noted in Lemma 4's proof on line 545 and on line 275); at $k = n$,
     $L^n(P) = T^n(P) = B^n(P) = P_I$ holds for every $P \subseteq [0, 1]^n$; and on $P = [0, 1]^n$
     (or any integral polytope), all three operators equal $P$ for every $k \le n$. Strictness holds
     existentially across all intermediate levels $2 \le k \le n - 1$ ($n \ge 3$).
  2. In Remark 5, the unpermuted singleton $P = \{x \mid x_1, \dots, x_k = 1,\; x_{k+1}, \dots,
     x_n = 1/2\}$ assumes $\pi = \mathrm{id}$: if $\pi$ branches on one of $\{k + 1, \dots, n\}$
     among its first $k$ variables (for instance $n = 2, k = 1, \pi = (1\ 2)$), then
     $\mathcal{T}^{\pi, k}(P) = \emptyset = T^k(P)$. Setting the first $k$ variables in ordering
     $\pi$ to $1$ and the remaining $n - k$ variables to $1/2$ yields
     $T^k(P) = \emptyset \subsetneq P = \mathcal{T}^{\pi, k}(P)$ for every $\pi$ and $1 \le k < n$.
- **Lean counterexamples**: `not_iteratedLiftAndProject_one_ssubset_heightOp_one`,
  `not_heightOp_one_ssubset_bccOp_one`, `operators_card_eq_integerHull`, `operators_unitCube_eq`,
  and `remark5_unpermuted_singleton_eq_empty_of_swap`
  (`Papers/arxiv_2311_00185/BoundedHeight.lean`).
- **Amended statements**: `operator_squeeze_chain`, `exists_polytope_heightOp_strictSubset_bccOp`,
  `exists_polytope_lp_strictSubset_heightOp`, `bounded_height_main`, and
  `exists_polytope_heightOp_strictSubset_skewedKTree`
  (`Papers/arxiv_2311_00185/BoundedHeight.lean`).

## Source & Attribution

- **Title**: *Branch-and-Bound versus Lift-and-Project Relaxations in Combinatorial Optimization*
- **Author(s)**: Gérard Cornuéjols, Yatharth Dubey
- **Copyright**: Copyright © 2025 Gérard Cornuéjols, Yatharth Dubey (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.00185 (`arXiv:2311.00185v1`); DOI: https://doi.org/10.1007/s10107-025-02248-7; Mathematical Programming (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, lemmas, propositions, theorems, corollaries, examples, and formalizable remarks in
Sections 1–6 of `arXiv:2311.00185` are formalized under standard Lean axioms inside
`namespace Papers.arxiv_2311_00185`:

1. **Variable-disjunction branch-and-bound and Balas extended formulations (Sections 1 & 2.1)**:
   binary enumeration trees `BBTree`, leaf atoms $P_v = P \cap \{x : C_v\}$, branch-and-bound hulls
   $\mathcal{T}(P) = \mathrm{conv}(\bigcup_{v \in \mathrm{leaves}(\mathcal{T})} P_v)$, simple-tree
   height and leaf bounds, Balas's linear extended formulation of $\mathcal{T}(P)$ with
   $O(|\mathcal{T}|(n + 1))$ auxiliary variables and $O(|\mathcal{T}| m)$ linear constraints, and
   the linear-size spine tree solving the fractional stable-set polytope of $K_n$.
2. **Lift-and-project hierarchies and rank lower bounds (Sections 1 & 2.2)**:
   iterated canonical lift-and-project $L^k(P)$ and coordinate-slice commutation, the
   Dash–Günlük–Molinaro height lemma, the zero-slice facet lower-bound theorem for $L^{n-t}(P)$
   ($2 \le t < n$), Balas–Ceria–Cornuéjols sequential convexification $B^k(P)$, the Sherali–Adams
   hierarchy $SA^k(P)$ with its explicit truncated-moment extended formulation
   ($\sum_{s=0}^{\min(k+1, n)} \binom{n}{s}$ auxiliary moment variables and
   $2n + 2 + \sum_{s=0}^{\min(k+1, n)} 2^s \binom{n}{s} + m \sum_{s=0}^{\min(k, n)} 2^s \binom{n}{s}$
   linear inequalities, making explicit the $k$- and $m$-factors suppressed in Remark 1's
   $O(\binom{n}{k})$ asymptotic summary) and $SA^k(P) \subseteq L^k(P) \subseteq B^k(P)$ relaxation
   chain, and Laurent's pseudo-moment lower bound showing $SA^{n-3}(P) \ne P_I$ on $K_n$ for
   $n \ge 3$.
3. **Skewed $k$-trees and polynomial-size branch-and-bound vs exponential Sherali–Adams (Section 3)**:
   construction and leaf structure of skewed $k$-trees $\mathcal{T}^{\pi, k}$ of size
   $2 \sum_{s=0}^{\min(k, n)} \binom{n}{s} - 1 = n^{O(k)}$, general exactness on $k$-ones-integral
   polytopes, uniform small-capacity knapsack ($\mathcal{T}^{\pi, k}(P) = P_I$ vs
   $SA^{\lfloor n(q-2)/(q-1) \rfloor}(P) \ne P_I$ for all $n \ge 1, q \ge 3$), and maximum clique on
   $d$-degenerate graphs ($\omega(G) \le d + 1$, $\mathcal{T}^{\pi, \omega(G)}(P) = P_I$, and
   $SA^{\lfloor n/(d+1) - 3 \rfloor}(P) \ne P_I$ for $n \ge 3(d + 1)$).
4. **No-good constraints and exponential lower bounds for branch-and-bound (Sections 4 & 5)**:
   pruned prefix trees of size $\le 2 n |S| + 1$ ($\le 3 n |S|$ for $n \ge 1, S \ne \emptyset$)
   recovering $P_I$ on no-good polytopes while $SA^{n-1}(P) \ne P_I$ for $|S| = 1$ and
   $L^{n-1}(P) \ne P_I$ whenever $S$ has an $\ell_1$-isolated binary point; and the disjoint
   triangles construction for $6 \mid (n - 1)$ satisfying
   $P_I = L^2(P) \subsetneq \bigcap_{\mathcal{T} \in \mathbb{T}^\ell_{2^{(n-1)/6}}} \mathcal{T}(P)$.
5. **Bounded-height branch-and-bound operator $T^k(P)$ (Section 6)**:
   the universal squeeze $L^k(P) \subseteq T^k(P) \subseteq B^k(P)$ (with $L^1(P) = T^1(P) = B^1(P)$
   and $L^n(P) = T^n(P) = B^n(P) = P_I$), sharp existential strict separations
   $L^k(P) \subsetneq T^k(P)$ and $T^k(Q) \subsetneq B^k(Q)$ for all $n \ge 3$ and
   $2 \le k \le n - 1$, $P_I = L^2(P) \subsetneq T^{n-1}(P)$, linear-height separations
   $P_I = L^2(P) \subsetneq T^{(n-1)/6}(P) \subseteq B^{(n-1)/6}(P)$ for $6 \mid (n - 1)$,
   incomparability between $T^k$ and $\mathcal{T}^{\pi, k}$, and domination of height-$k$
   branch-and-bound relaxations by $SA^k(P)$.

Minor boundary conditions and universal-versus-existential quantifier refinements noted during
formalization are documented with compiling counterexamples in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper section | Module | Key Lean declarations |
|:--- |:--- |:--- |
| Umbrella | `Papers/arxiv_2311_00185/` | Re-exports all five modules below |
| §1 (Example 1, BB) & §2.1 | `Papers/arxiv_2311_00185/BranchAndBound.lean` | `unitCube`, `cubePolytope`, `IsExtendedFormulation`, `BBTree`, `BBTree.hull`, `BBTree.exists_extendedFormulation_cubePolytope`, `completeGraphSpineTree`, `exists_completeGraph_bb_extendedFormulation` |
| §1 (Example 1, SA) & §2.2 | `Papers/arxiv_2311_00185/LiftAndProject.lean` | `liftAndProject`, `iteratedLiftAndProject`, `iteratedLiftAndProject_inter_coord_eq`, `height_lemma`, `claim_smaller_J`, `iteratedLiftAndProject_ne_integerHull`, `bccOp`, `sheraliAdams`, `sheraliAdams_exists_extendedFormulation`, `completeGraph_sheraliAdams_ne_integerHull` |
| §3, §3.1, §3.2 | `Papers/arxiv_2311_00185/SkewedTrees.lean` | `skewedKTree`, `skewedKTree_size_le`, `skewedKTree_existsUnique_leaf_oneVars`, `skewedKTree_leaf_card_oneVars_or_univ`, `skewedKTree_hull_eq_integerHull_of_sum_le`, `exists_knapsack_sheraliAdams_ne_integerHull`, `cliqueNum_le_degeneracy_add_one`, `skewedKTree_hull_fractionalCliquePolytope`, `fractionalClique_sheraliAdams_ne_integerHull` |
| §4 & §5 | `Papers/arxiv_2311_00185/NoGoodLowerBounds.lean` | `noGoodPolytope`, `noGoodTree`, `exists_noGood_bbTree`, `noGood_sheraliAdams_ne_integerHull_of_card_one`, `noGood_iteratedLiftAndProject_ne_integerHull_of_l1_isolated`, `boundedLeafTrees`, `exists_polytope_lp_two_strictSubset_boundedLeafTrees` |
| §6 | `Papers/arxiv_2311_00185/BoundedHeight.lean` | `boundedHeightTrees`, `heightOp`, `heightOp_one_eq_liftAndProject`, `iteratedLiftAndProject_subset_heightOp_of_le_card`, `heightOp_subset_bccOp`, `lemma3Polytope`, `exists_polytope_heightOp_strictSubset_bccOp`, `remark6Polytope`, `exists_polytope_lp_strictSubset_heightOp`, `bounded_height_main`, `sSup_extendedFormulation_sheraliAdams_le_bb` |
