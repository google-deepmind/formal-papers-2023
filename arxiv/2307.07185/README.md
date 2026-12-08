# Conic Cancellation Laws and Some Applications (`arXiv:2307.07185v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Marius Durea and Elena-Andreea Florea, *"Conic cancellation
laws and some applications"* (`arXiv:2307.07185v1`), proved unconditionally under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Records mathematical statement discrepancies identified when formalizing Marius Durea and
Elena-Andreea Florea, *Conic cancellation laws and some applications* (`arXiv:2307.07185v1`,
`main.tex`).

### 1. Finite-Dimensional Conic Cancellation Without Polyhedrality or Boundedness (`Proposition 2.16`, `main.tex` lines 623–732)

#### Compiled Source Statement (`arXiv:2307.07185v1`)
In Section 2 (Proposition 2.16, lines 623–634 of `main.tex`),
under the standing assumption that $K \subset X$ is a closed convex pointed cone, the preprint
states:

> Suppose that $X$ is finite dimensional, $A, B, C \subset X$ are nonempty sets, $C$ is
> $K$-sequentially compact, and $A + C \subset C + B + K$. Then $A \subset \mathrm{conv}\,B + K$.

#### Formalization Note on the Proof Step and Counterexamples
In the induction step (`main.tex` lines 711–731), the proof passes from $C' \subset X$ to its
slice $C_1 = C' \cap Z$ in a supporting hyperplane $Z = x^\perp$ ($x \in K^+ \setminus \{0\}$)
and infers $d(k_n, K_1) \to 0$ (where $K_1 = K \cap Z$) from $d(k_n, Z) \to 0$ by invoking
bounded linear regularity results of Bauschke–Borwein (`[BB, Theorems 3.9, 3.17]`). When $C$ is
$K$-sequentially compact without being norm-bounded, the sequence $(k_n) \subset K$ need not be
bounded, so $d(k_n, Z) \to 0$ fails to imply $d(k_n, K \cap Z) \to 0$ when $K$ is non-polyhedral
and $Z$ meets $K$ tangentially along a proper face.

In `Papers/arxiv_2307_07185/ErrataCounterexamples.lean`, let
$X = \mathbb{R}^3$ (`WithLp 2 (WithLp 2 (ℝ × ℝ) × ℝ)`) ordered by the regular (closed, convex,
salient, solid) rotated second-order cone `ProperCone.rotatedSecondOrderCone ℝ`
$= \{((u, v), y) \mid u \ge 0,\; v \ge 0,\; y^2 \le 2 u v\}$:

1. **Counterexample with closed convex `B` (`Papers.arxiv_2307_07185.pr_Rad_finit_counterexample_closed`)**:
   With $A = \{0\}$ (`Papers.arxiv_2307_07185.errataA`), the closed convex set
   $B = \{((0, v), y) \mid y < 0,\; y v \ge 1\}$ (`Papers.arxiv_2307_07185.errataBClosed`), and
   $C = \{0\} \cup \{((0, (n+1)^4/2), n+1) : n \in \mathbb{N}\}$
   (`Papers.arxiv_2307_07185.errataCSeq`), $C$ is both $K$-compact (`isKCompact_errataCSeq`) and
   $K$-sequentially compact (`isKSeqCompact_errataCSeq`), and $A + C \subseteq C + B + K$
   (`errataA_add_errataCSeq_subset`), yet $0 \notin \mathrm{conv}\,B + K$
   (`not_errataA_subset_convexHull_errataBClosed_add_cone`). Moreover, for $x_0 = ((1, 0), 0) \in K^+ \setminus \{0\}$,
   $C \subseteq x_0^\perp$ while the slice $C \cap x_0^\perp$ fails $(K \cap x_0^\perp)$-sequential
   compactness (`Papers.arxiv_2307_07185.errata_induction_step_counterexample`).
2. **Counterexample with bounded convex `B` (`Papers.arxiv_2307_07185.pr_Rad_finit_counterexample_bounded`)**:
   With $A = \{0\}$, the bounded convex set $B = \{((0, -1), y) \mid -1 \le y < 0\}$
   (`Papers.arxiv_2307_07185.errataBBdd`), and the staircase set `Papers.arxiv_2307_07185.errataCBdd`,
   $C$ is $K$-compact and $K$-sequentially compact (`isKSeqCompact_errataCBdd`) and
   $A + C \subseteq C + B + K$ (`errataA_add_errataCBdd_subset`), yet $0 \notin \mathrm{conv}\,B + K$
   (`not_errataA_subset_convexHull_errataBBdd_add_cone`).

#### Amended Statements (`Papers/arxiv_2307_07185/ErrataRepairs.lean`)
Each of the following additional hypotheses restores the cancellation conclusion
$A \subseteq \mathrm{conv}\,B + K$:
1. **Polyhedral cones (`Papers.arxiv_2307_07185.radstrom_cancel_finiteDim_of_isPolyhedral`)**: $K$ is
   finitely generated (`(K : PointedCone ℝ E).FG`), yielding a global linear error bound onto
   $K \cap x^\perp$ in the induction step.
2. **Norm-bounded `C` (`Papers.arxiv_2307_07185.radstrom_cancel_finiteDim_of_isBounded_isKSeqCompact`)**:
   $C$ is bounded as well as $K$-sequentially compact (which covers the $K = \{0\}$ compact base
   case cited from `[GKKU, Proposition 5.2]`).
3. **`K`-closed convex hull (`Papers.arxiv_2307_07185.radstrom_cancel_of_isKClosed_convexHull` and
   `Papers.arxiv_2307_07185.radstrom_cancel_finiteDim_of_isCompact_B`)**: $\mathrm{conv}\,B + K$ is
   closed (`K.IsKClosed (convexHull ℝ B)`), which holds in arbitrary real normed spaces whenever $C$
   is $K$-bounded (and in particular whenever $B$ is compact in finite dimension).

### 2. Codomain Unit Sphere Notation in $K$-Lipschitz Definition and Norm Bound (`Definition 3.11` and `Proposition 3.13`, `main.tex` lines 951 and 972)

#### Compiled Source Statement (`arXiv:2307.07185v1`)
In Section 3 (Definition 3.11 and Proposition 3.13, lines 951 and 972 of `main.tex`), for a set-valued map
$F : Z \rightrightarrows X$ between real normed spaces $Z$ and $X$ with ordering cone $K \subset X$,
the definition of $K$-Lipschitz continuity around $\overline{z} \in Z$ and the subsequent operator
norm bound write $e \in S_Z \cap K$ and conclude $\Vert T u \Vert \le \alpha \ell \Vert e \Vert$.

#### Formalization Note
Since $K \subset X$ and $F(z'') + \ell \Vert z'' - z' \Vert e \subset F(z') + K$ takes values in
the codomain $X$, the direction $e$ lies in the codomain unit sphere $S_X \cap K$
(`Metric.sphere (0 : X) 1 ∩ (K : Set X)`). In
`Papers/arxiv_2307_07185/SubdiffAndStability.lean`
(`Papers.arxiv_2307_07185.isKLipschitzAt_iff_paper` and
`Papers.arxiv_2307_07185.opNorm_apply_le_of_isKLipschitzAt`), $e$ is typed in
`Metric.sphere (0 : X) 1 ∩ (K : Set X)`.

## Source & Attribution

- **Title**: *Conic cancellation laws and some applications*
- **Author(s)**: Marius Durea, Elena-Andreea Florea
- **Copyright**: Copyright © 2023 Marius Durea, Elena-Andreea Florea (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.07185 (`arXiv:2307.07185v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Module Organization

All paper-specific declarations live inside `namespace Papers.arxiv_2307_07185` and build directly
on canonical `Mathlib` and `PaperLib` carriers (`ProperCone`, `Metric.setExcess`,
`ProperCone.gerstewitz`, `SetValuedMap.conicFrechetSubdiff`,
`SetValuedMap.conicUpperFrechetSubdiff`, `SetValuedMap.IsKLipschitzAt`, `tangentConeAt`, and
`ProperCone.rotatedSecondOrderCone`):

- [`Papers/arxiv_2307_07185/`](Papers/arxiv_2307_07185/): root export module importing all
  five formalization modules below.
- [`Papers/arxiv_2307_07185/Cancellation.lean`](Papers/arxiv_2307_07185/Cancellation.lean):
  Section 2 infinite-dimensional conic Rådström cancellation laws (Propositions 2.1–2.3,
  Example 2.4, Lemma 2.5, Proposition 2.6, Remark 2.7, Proposition 2.8, Corollary 2.9,
  Proposition 2.10, Remark 2.11, Example 2.12, Theorem 2.13, Lemma 2.14, Proposition 2.15).
- [`Papers/arxiv_2307_07185/ErrataCounterexamples.lean`](Papers/arxiv_2307_07185/ErrataCounterexamples.lean):
  explicit counterexamples in `WithLp 2 (WithLp 2 (ℝ × ℝ) × ℝ)` ordered by
  `ProperCone.rotatedSecondOrderCone ℝ` disproving unguarded finite-dimensional conic cancellation
  (Proposition 2.16) and its supporting-hyperplane induction step (see
  `## Formalization Notes`).
- [`Papers/arxiv_2307_07185/ErrataRepairs.lean`](Papers/arxiv_2307_07185/ErrataRepairs.lean):
  repaired finite-dimensional and general normed conic cancellation theorems under polyhedrality,
  boundedness of `C`, `K`-closedness of `convexHull ℝ B`, or compactness of `B` in finite
  dimension.
- [`Papers/arxiv_2307_07185/ExcessInvariance.lean`](Papers/arxiv_2307_07185/ExcessInvariance.lean):
  Section 3, Part 1 one-sided Hausdorff excess finiteness, closure/cone identities, excess
  invariance under weakly `K`-compact and `K`-bounded translations, and commutative cancellative
  semigroup laws modulo `+ interior K` and `+ K`.
- [`Papers/arxiv_2307_07185/SubdiffAndStability.lean`](Papers/arxiv_2307_07185/SubdiffAndStability.lean):
  Section 3, Part 2 conic Fréchet lower/upper subdifferentials, constant-set additivity
  invariance, operator-norm bounds for subgradients of `K`-Lipschitz maps, global and local sharp
  weak minima with Bouligand tangent-cone necessary optimality conditions, scalar and product
  order-interval subdifferential characterizations, perturbation stability error bounds, and a
  concrete joint intended-domain witness.

## Source Correspondence

| Source label (file:line) | Lean declaration(s) | Hypotheses: source vs Lean | Conclusion: source vs Lean | Definitions used | Fidelity rules checked | Verdict |
|:--- |:--- |:--- |:--- |:--- |:--- |:--- |
| Section 1, eqs. (1.1)–(1.2) (`main.tex:146-160`) | `Metric.setExcess`, `Metric.setExcess_eq_sInf_ball`, `Metric.setExcess_eq_sInf_closedBall`, `Metric.setExcess_closure` | Nonempty subsets $A, B$ of a real normed space $X$ vs `A B : Set E` in `[NormedAddCommGroup E] [NormedSpace ℝ E]` | $e(A, B) = \sup_{x \in A} d(x, B) = \inf\{\alpha > 0 \mid A \subset B + \alpha B_X\} = \inf\{\alpha > 0 \mid A \subset B + \alpha D_X\}$ and closure invariance | `Metric.setExcess` in `ℝ≥0∞` | Extended-real `ℝ≥0∞` formulation captures $+\infty$ without truncation | FAITHFUL |
| Proposition 2.1 (`main.tex:167-170`) | `Papers.arxiv_2307_07185.radstrom_cancel_of_isBounded` | $A, B, C \subset X$ nonempty, $B$ closed and convex, $C$ bounded, $A + C \subset C + B$ vs `IsClosed B`, `Convex ℝ B`, `C.Nonempty`, `Bornology.IsBounded C`, `A + C ⊆ C + B` | $A \subset B$ vs `A ⊆ B` | Pointwise set addition `+` on `Set E` | Direct specialization of conic cancellation at `K = ⊥` (`{0}`) | FAITHFUL |
| Proposition 2.2 (`main.tex:194-205`) | `Papers.arxiv_2307_07185.radstrom_cancel_closure_convex_cone` | $A, B, C \subset X$ nonempty, $C$ $K$-bounded, $A + C \subset C + B + K$ vs `hC : K.IsKBounded C`, `hsub : A + C ⊆ C + B + (K : Set E)` | $A \subset \operatorname{cl}\operatorname{conv}(B + K)$ vs `A ⊆ closure (convexHull ℝ (B + (K : Set E)))` | `ProperCone ℝ E`, `ProperCone.IsKBounded`, `convexHull ℝ`, `closure` | Nonemptiness of `C` is bundled in `K.IsKBounded C`; empty `A` holds vacuously | FAITHFUL |
| Proposition 2.3 (`main.tex:240-251`) | `Papers.arxiv_2307_07185.radstrom_cancel_weaklyCompact_open` | $A, B, C \subset X$ nonempty, $C$ weakly compact, $B$ open, $A + C \subset C + B$ vs `C.Nonempty`, `IsCompact (toWeakSpace ℝ E '' C)`, `IsOpen B`, `A + C ⊆ C + B` | $A \subset \operatorname{conv} B$ vs `A ⊆ convexHull ℝ B` | `WeakSpace ℝ E`, `toWeakSpace ℝ E`, `convexHull ℝ` | Proved via geometric Hahn–Banach separation on `convexHull ℝ B` | FAITHFUL |
| Example 2.4 (`main.tex:289-324`) | `Papers.arxiv_2307_07185.closedBall_nonnegL2Cone_isWeaklyKCompact_not_isKCompact` | $X = \ell^2$, $K = \ell^2_+$, closed unit ball $D_{\ell^2}$ vs `lp (fun _ : ℕ ↦ ℝ) 2`, `ProperCone.nonnegL2Cone`, `Metric.closedBall 0 1` | $D_{\ell^2}$ is weakly $K$-compact and neither $K$-sequentially compact nor $K$-compact | `ProperCone.nonnegL2Cone`, `IsWeaklyKCompact`, `IsKSeqCompact`, `IsKCompact` | Concrete infinite-dimensional Hilbert witness verifying strictness of weak `K`-compactness | FAITHFUL |
| Lemma 2.5 (`main.tex:326-329`) | `Papers.arxiv_2307_07185.exists_isMinOn_strongDual_of_isWeaklyKCompact` | $x^* \in K^+$, $A$ weakly $K$-compact vs `hA : K.IsWeaklyKCompact A`, `hx : xstar ∈ K.strongDual` | $x^*$ attains its minimum on $A$ vs `∃ a ∈ A, IsMinOn xstar A a` | `ProperCone.strongDual`, `ProperCone.IsWeaklyKCompact`, `IsMinOn` | Uses weak-open sublevel cover extraction on `WeakSpace ℝ E` | FAITHFUL |
| Proposition 2.6 (`main.tex:367-378`) | `Papers.arxiv_2307_07185.radstrom_cancel_solid_weaklyKCompact` | $K$ solid, $C$ weakly $K$-compact, $A + C \subset C + B + \operatorname{int} K$ vs `K.IsSolid`, `K.IsWeaklyKCompact C`, `A + C ⊆ C + B + interior (K : Set E)` | $A \subset \operatorname{conv} B + \operatorname{int} K$ vs `A ⊆ convexHull ℝ B + interior (K : Set E)` | `ProperCone.IsSolid`, `interior`, `convexHull ℝ` | Nonemptiness of `C` bundled in `K.IsWeaklyKCompact C` | FAITHFUL |
| Remark 2.7 (`main.tex:407-416`) | `Papers.arxiv_2307_07185.convexHull_add_interior_eq_of_isKConvex`, `Papers.arxiv_2307_07185.add_subset_add_interior_of_subset` | $B$ $K$-convex; $A \subset B + \operatorname{int} K$ vs `K.IsKConvex B`, `A ⊆ B + interior (K : Set E)` | $\operatorname{conv} B + \operatorname{int} K = B + \operatorname{int} K$ and $A + C \subset C + B + \operatorname{int} K$ | `ProperCone.IsKConvex`, `interior` | Exact two-part correspondence with Remark 2.7 | FAITHFUL |
| Proposition 2.8 (`main.tex:420-431`) | `Papers.arxiv_2307_07185.radstrom_cancel_open_weaklyKCompact` | $C$ weakly $K$-compact, $B$ open, $A + C \subset C + B + K$ vs `K.IsWeaklyKCompact C`, `IsOpen B`, `A + C ⊆ C + B + (K : Set E)` | $A \subset \operatorname{conv} B + K$ vs `A ⊆ convexHull ℝ B + (K : Set E)` | `ProperCone.IsWeaklyKCompact`, `convexHull ℝ` | Works without solidity of `K` | FAITHFUL |
| Corollary 2.9 (`main.tex:445-456`) | `Papers.arxiv_2307_07185.not_add_subset_add_cone_of_not_subset` | $C$ weakly $K$-compact, $B$ open and convex, $A \not\subset B + K$ vs `K.IsWeaklyKCompact C`, `IsOpen B`, `Convex ℝ B`, `¬ A ⊆ B + (K : Set E)` | $A + C \not\subset C + B + K$ vs `¬ A + C ⊆ C + B + (K : Set E)` | `ProperCone.IsWeaklyKCompact`, `Convex ℝ` | Contrapositive of Proposition 2.8 under convexity of `B` | FAITHFUL |
| Proposition 2.10 (`main.tex:465-476`) | `Papers.arxiv_2307_07185.radstrom_cancel_open_weaklyKCompact_pontryagin` | $D$ weakly $K$-compact, $B$ open, $A + C \subset D + B + K$ vs `K.IsWeaklyKCompact D`, `IsOpen B`, `A + C ⊆ D + B + (K : Set E)` | $A + (C \overset{\bullet}{-} D) \subset \operatorname{conv} B + K$ vs `A + C.pontryaginSub D ⊆ convexHull ℝ B + (K : Set E)` | `Set.pontryaginSub` (`{x \mid x +ᵥ D ⊆ C}`) | Canonical Pontryagin set difference `Set.pontryaginSub` | FAITHFUL |
| Remark 2.11 (`main.tex:486-490`) | `Papers.arxiv_2307_07185.zero_mem_pontryaginSub_iff_subset`, `Papers.arxiv_2307_07185.radstrom_cancel_open_weaklyKCompact_of_pontryagin` | $D \subset C$ vs `hDC : D ⊆ C` | $0 \in C \overset{\bullet}{-} D \iff D \subset C$ and recovery of Proposition 2.8 | `Set.pontryaginSub` | Exact deduction of Proposition 2.8 from Proposition 2.10 | FAITHFUL |
| Example 2.12 (`main.tex:496-501`) | `Papers.arxiv_2307_07185.planarRay_counterexample_drop_convexHull` | $X = \mathbb{R}^2$, $K = [0, \infty) \times \{0\}$, $A = \{0\}$, $C = \{(1, 2), (2, 1)\}$, $B = \{(0, -1), (-2, 1)\} + B(0, 10^{-1})$ | $A + C \subset C + B + K$ and $A \subset \operatorname{conv} B + K$, yet $A \not\subset B + K$ | `EuclideanSpace ℝ (Fin 2)`, `ProperCone.planarRay` | Concrete planar counterexample showing `convexHull` cannot be omitted | FAITHFUL |
| Theorem 2.13 (`main.tex:518-537`) | `Papers.arxiv_2307_07185.gerstewitz_properties`, `Papers.arxiv_2307_07185.gerstewitz_properties_of_isSalient` | Solid proper cone $K$ ($K \neq \top$ / $K$ salient), $e \in \operatorname{int} K$ vs `hK : K ≠ ⊤` (or `hK : K.IsSalient`), `he : e ∈ interior (K : Set E)` | Continuity, sublinearity, strict $(\operatorname{int} K)$-monotonicity, $K$-monotonicity, closed/open sublevels, translation invariance along $e$ | `ProperCone.gerstewitz` | Explicit `K ≠ ⊤` guard excludes degenerate `K = ⊤` where `gerstewitz = -∞` | FAITHFUL |
| Lemma 2.14 (`main.tex:539-542`) | `Papers.arxiv_2307_07185.exists_isMinOn_gerstewitz_of_isWeaklyKCompact`, `Papers.arxiv_2307_07185.exists_isMinOn_gerstewitz_of_isSalient` | $A$ weakly $K$-compact, $K$ solid ($K \neq \top$ / salient), $e \in \operatorname{int} K$ | $\varphi_{K, e}$ attains its minimum on $A$ vs `∃ a ∈ A, IsMinOn (K.gerstewitz e) A a` | `ProperCone.gerstewitz`, `ProperCone.IsWeaklyKCompact` | Proved via weak-open sublevel cover extraction | FAITHFUL |
| Proposition 2.15 (`main.tex:578-592`) | `Papers.arxiv_2307_07185.radstrom_cancel_gerstewitz` | $B$ $K$-compact, $e \in \operatorname{int} K$, $A \not\subset B + K$ vs `hB : K.IsKCompact B`, `he : e ∈ interior (K : Set E)`, `hnot : ¬ A ⊆ B + (K : Set E)` | $\exists \rho > 0$ such that for all weakly $K$-compact $C \subset (\rho e - K) \cap (-\rho e + K)$, $A + C \not\subset C + B + K$ | `ProperCone.IsKCompact`, `ProperCone.IsWeaklyKCompact`, `ProperCone.gerstewitz` | Nonconvex cancellation without `convexHull` on `B` | FAITHFUL |
| Proposition 2.16 (`main.tex:623-732`) | `pr_Rad_finit_counterexample_closed`, `pr_Rad_finit_counterexample_bounded`, `errata_induction_step_counterexample`, `radstrom_cancel_finiteDim_of_isPolyhedral`, `radstrom_cancel_finiteDim_of_isBounded_isKSeqCompact`, `radstrom_cancel_of_isKClosed_convexHull`, `radstrom_cancel_finiteDim_of_isCompact_B` | Unguarded finite-dimensional $K$-sequential compactness of $C$ fails for non-polyhedral cones (`ProperCone.rotatedSecondOrderCone ℝ` in $\mathbb{R}^3$); repaired under polyhedral $K$, bounded $C$, `K`-closed `convexHull ℝ B`, or compact $B$ | Disproof of unguarded statement + proof of $A \subseteq \operatorname{conv} B + K$ under each amended hypothesis | `ProperCone.rotatedSecondOrderCone ℝ`, `PointedCone.FG`, `ProperCone.IsKSeqCompact` | Full counterexamples (closed `B` and bounded `B`) + 4 amended theorems in `## Formalization Notes` | SOURCE_ERRATA_REPAIRED (with counterexample in `## Formalization Notes`) |
| Remark 3.1 (`main.tex:741-760`) | `Papers.arxiv_2307_07185.setExcess_add_cone_lt_top_of_isKBounded`, `Papers.arxiv_2307_07185.setExcess_add_cone_identities` | $A$ $K$-bounded, $B$ nonempty vs `K.IsKBounded A`, `B.Nonempty` | $e(A + K, B + K) < +\infty$ and $e(A, B + K) = e(A + K, B + K) = e(A, \operatorname{cl}(B + K)) = e(A, \operatorname{cl} B + K) = e(\operatorname{cl} A + K, \operatorname{cl} B + K)$ | `Metric.setExcess`, `ProperCone.IsKBounded` | Complete finiteness and 5-term excess chain | FAITHFUL |
| Proposition 3.2 (`main.tex:764-771`) | `Papers.arxiv_2307_07185.setExcess_add_cone_add_eq_of_isWeaklyKCompact` | $A, B, C \subset X$ nonempty, $C$ weakly $K$-compact, $\operatorname{cl} B$ $K$-convex | $e(A, B + K) = e(A + C, B + K + C)$ vs `Metric.setExcess (A + C) (B + (K : Set E) + C) = Metric.setExcess A (B + (K : Set E))` | `Metric.setExcess`, `ProperCone.IsWeaklyKCompact`, `ProperCone.IsKConvex` | Handles both finite and `= ⊤` excess values uniformly | FAITHFUL |
| Remark 3.3 (`main.tex:793-797`) | `Papers.arxiv_2307_07185.convex_closure_iff_convex_add_ball`, `Papers.arxiv_2307_07185.isKConvex_add_ball_of_isKConvex_closure`, `Papers.arxiv_2307_07185.isKConvex_closure_iff_isKConvex_add_ball` | $\alpha > 0$, $B \subset X$ vs `0 < α`, `B : Set E` | $\operatorname{cl} B$ is convex iff $B + \alpha B_X$ is convex for every $\alpha > 0$ (plus conic counterpart) | `Metric.ball`, `Convex ℝ`, `ProperCone.IsKConvex` | Proves both directions and conic counterpart | FAITHFUL |
| Corollary 3.4 & Remark 3.5 (`main.tex:804-830`) | `Papers.arxiv_2307_07185.cancel_add_interior_cone_eq`, `Papers.arxiv_2307_07185.setExcess_add_interior_cone_add_eq`, `Papers.arxiv_2307_07185.semigroup_embeddability_weaklyKCompact_interior` | $K$ solid, $A, B, C \subset X$ nonempty, weakly $K$-compact, and $K$-convex | (i) $A + C + \operatorname{int} K = C + B + \operatorname{int} K \implies A + \operatorname{int} K = B + \operatorname{int} K$; (ii) excess invariance; (iii) commutative cancellative semigroup laws | `ProperCone.IsSolid`, `ProperCone.IsWeaklyKCompact`, `ProperCone.IsKConvex`, `Metric.setExcess` | Covers both parts of Corollary 3.4 and Remark 3.5 | FAITHFUL |
| Proposition 3.6 (`main.tex:837-844`) | `Papers.arxiv_2307_07185.setExcess_add_cone_add_eq_of_isKBounded` | $A, B, C$ nonempty, $C$ $K$-bounded, $B + \alpha D_X$ $K$-convex and $K$-closed for all $\alpha > 0$ | $e(A, B + K) = e(A + C, C + B + K)$ | `Metric.setExcess`, `Metric.closedBall`, `ProperCone.IsKBounded`, `ProperCone.IsKConvex`, `ProperCone.IsKClosed` | Uses `radstrom_cancel_closure_convex_cone` across all $\alpha > 0$ | FAITHFUL |
| Remark 3.7 & Corollary 3.8 (`main.tex:860-873`) | `Papers.arxiv_2307_07185.isKConvex_and_isKClosed_add_closedBall`, `Papers.arxiv_2307_07185.cancel_add_cone_eq_of_isKSeqCompact`, `Papers.arxiv_2307_07185.setExcess_add_cone_add_eq_of_isKSeqCompact` | $A, B, C$ nonempty, $K$-sequentially compact, $K$-convex, and $D_X$ $K$-closed | Preservation of $K$-convexity/$K$-closedness of $B + \alpha D_X$, (i) $A + C + K = C + B + K \implies A + K = B + K$, (ii) $e(A + K, B + K) = e(A + C + K, B + C + K)$ | `ProperCone.IsKSeqCompact`, `ProperCone.IsKConvex`, `ProperCone.IsKClosed`, `Metric.closedBall` | Exact formalization of Remark 3.7 and Corollary 3.8 | FAITHFUL |
| Definition 3.9 & scalar remark (`main.tex:883-927`) | `mem_conicFrechetSubdiff_iff_quotient`, `mem_conicFrechetSubdiff_iff_ball_inclusion`, `mem_conicUpperFrechetSubdiff_iff_quotient`, `mem_conicFrechetSubdiff_scalar_iff` | Set-valued map $F : Z \rightrightarrows X$, $\overline{z} \in Z$, $T \in B(Z, X)$ vs `F : Z → Set X`, `zbar : Z`, `T : Z →L[ℝ] X` | Equivalence of quotient-limit definition (3.1), ball-inclusion characterization (3.2), upper subdifferential (3.3), and scalar Fréchet subdifferential | `SetValuedMap.epigraphMap`, `SetValuedMap.conicFrechetSubdiff`, `SetValuedMap.conicUpperFrechetSubdiff`, `VariationalAnalysis.frechetSubdiff` | Exact equivalence across quotient, ball, and scalar formulations | FAITHFUL |
| Proposition 3.10 (`main.tex:932-937`) | `Papers.arxiv_2307_07185.conicFrechetSubdiff_add_const_eq`, `Papers.arxiv_2307_07185.conicUpperFrechetSubdiff_add_const_eq` | $A \subset X$ nonempty weakly $K$-compact, $\operatorname{cl} F(\overline{z})$ $K$-convex | $\widehat{\partial}(F(\cdot) + A)(\overline{z}) = \widehat{\partial} F(\overline{z})$ (and upper counterpart when $\operatorname{cl} F(z)$ is $K$-convex) | `SetValuedMap.conicFrechetSubdiff`, `SetValuedMap.conicUpperFrechetSubdiff`, `ProperCone.IsWeaklyKCompact` | Handles empty values via `Metric.setExcess_empty_right` | FAITHFUL |
| Definition 3.11 (`main.tex:949-969`) | `Papers.arxiv_2307_07185.isKLipschitzAt_iff_paper` | $F : Z \rightrightarrows X$ $K$-Lipschitz around $\overline{z}$ with $\ell > 0$ and $e \in S_X \cap K$ | Local inclusion $F(z'') + \ell \Vert z'' - z'\Vert e \subset F(z') + K$ | `SetValuedMap.IsKLipschitzAt`, `Metric.sphere` | Documents source notation slip $e \in S_Z \cap K$ for $e \in S_X \cap K$ | FAITHFUL |
| Proposition 3.12 (`main.tex:949-969`) | `Papers.arxiv_2307_07185.isNormal_iff_norm_bound` | Cone $K$ normal | Normality characterization $\exists \alpha > 0, \forall z, y \in K, y - z \in K \implies \Vert z\Vert \leq \alpha \Vert y\Vert$ | `ProperCone.IsNormal` | Exact norm-bound characterization of normal cones | FAITHFUL |
| Proposition 3.13 (`main.tex:971-981`) | `Papers.arxiv_2307_07185.opNorm_apply_le_of_isKLipschitzAt` | $F$ $K$-Lipschitz around $\overline{z}$ with $(\ell, e)$, weakly $K$-compact nonempty values near $\overline{z}$, $K$ normal | $\exists \alpha > 0$ (normality constant) such that $\forall T \in \widehat{\partial} F(\overline{z})$ and $u \in S_Z \cap T^{-1}(K \cup (-K))$, $\Vert T u\Vert \leq \alpha \ell \Vert e\Vert$ | `SetValuedMap.IsKLipschitzAt`, `SetValuedMap.conicFrechetSubdiff`, `ProperCone.IsNormal` | Full homogeneity argument on unit sphere $S_Z$ | FAITHFUL |
| Definition 3.15 (`main.tex:1037-1124`) | `Papers.arxiv_2307_07185.IsSharpWeakMinOn` | $K$ solid, $\overline{z} \in M$, $e \in K \setminus \{0\}$, $\mu > 0$ | $\forall z \in M,\; F(\overline{z}) \not\subset F(z) - \mu \Vert z - \overline{z}\Vert e + \operatorname{int} K$ | `ProperCone.IsSolid`, `interior` | Exact global sharp weak minimum definition | FAITHFUL |
| Proposition 3.16 (`main.tex:1037-1124`) | `Papers.arxiv_2307_07185.not_mem_sub_interior_of_isSharpWeakMinOn`, `Papers.arxiv_2307_07185.not_mem_sub_interior_of_isSharpWeakMinOn_seq` | $K$ solid, $\overline{z} \in M$ sharp weak minimum for $F$ on $M$ with $(\mu, e)$ | $\forall T \in \widehat{\partial}^+ F(\overline{z})$ and $u \in T_B(M, \overline{z})$, $T(u) \notin \mu \Vert u\Vert e - \operatorname{int} K$ | `tangentConeAt ℝ≥0 M zbar`, `SetValuedMap.conicUpperFrechetSubdiff`, `ProperCone.IsSolid` | Covers both `tangentConeAt ℝ≥0` and sequential Bouligand curves without requiring `IsClosed M` | FAITHFUL |
| Remark 3.17 (`main.tex:1037-1124`) | `Papers.arxiv_2307_07185.IsLocalSharpWeakMinOn`, `Papers.arxiv_2307_07185.not_mem_sub_interior_of_isLocalSharpWeakMinOn`, `Papers.arxiv_2307_07185.not_mem_sub_interior_of_isLocalSharpWeakMinOn_seq` | $K$ solid, $\overline{z} \in M$ local sharp weak minimum for $F$ on $M$ with $(\mu, e)$ | Local sharp weak minimum necessary condition for `tangentConeAt ℝ≥0` and sequential Bouligand curves | `tangentConeAt ℝ≥0 M zbar`, `SetValuedMap.conicUpperFrechetSubdiff`, `ProperCone.IsSolid` | Covers local counterpart of Definition 3.15 and Proposition 3.16 | FAITHFUL |
| Remark 3.18 (`main.tex:1126-1163`) | `conicFrechetSubdiff_inter_upper_Icc_eq_singleton`, `mem_conicFrechetSubdiff_prod_Icc_iff`, `mem_conicUpperFrechetSubdiff_prod_Icc_iff` | Univariate interval map $[f(z), g(z)]$ ($f \leq g$) with $f$ Fréchet differentiable at $\overline{z}$; bivariate product interval map $[f_1(z), g_1(z)] \times [f_2(z), g_2(z)]$ relative to $\mathbb{R}^2_+$ | $\{\nabla f(\overline{z})\} = \widehat{\partial} F(\overline{z}) \cap \widehat{\partial}^+ F(\overline{z})$, and componentwise subdifferential characterization for product intervals | `Set.Icc`, `ProperCone.positive`, `HasFDerivAt`, `VariationalAnalysis.frechetSubdiff` | Complete formalization of both interval examples in Remark 3.18 | FAITHFUL |
| Proposition 3.19 (`main.tex:1172-1196`) | `Papers.arxiv_2307_07185.norm_sub_le_of_perturbation_stability`, `Papers.arxiv_2307_07185.sharpWeakMin_and_perturbation_joint_witness` | $e \in \operatorname{int} K$, $0 < L < \mu$, $\varepsilon > 0$, $\overline{z}, z_\varepsilon \in M$ satisfying (i)–(iii), $F(z_\varepsilon)$ nonempty $K$-convex, $H(\overline{z})$ nonempty weakly $K$-compact | $\Vert z_\varepsilon - \overline{z}\Vert \leq \frac{\varepsilon}{\mu - L}$, plus joint intended-domain non-vacuity witness | `SetValuedMap`, `ProperCone.IsKConvex`, `ProperCone.IsWeaklyKCompact` | Includes explicit joint witness verifying all hypotheses simultaneously | FAITHFUL |
