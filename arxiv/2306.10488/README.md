# Lean 4 Formalization of `arXiv:2306.10488`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Distributions of points on non-extensible closed curves in $\mathbb{R}^3$ realizing maximum energies* by Shiu-Yuen Cheng and Zhongzi Wang.

## Source & Attribution

- **Title**: *Distributions of points on non-extensible closed curves in ℝ³ realizing maximum energies*
- **Author(s)**: Shiu-Yuen Cheng, Zhongzi Wang
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2306.10488 (`arXiv:2306.10488v1`); DOI: https://doi.org/10.1007/s10711-023-00808-9
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

**Formalized arXiv version**: `arXiv:2306.10488v1` (submitted `2023-06-18`, single staged revision).

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** Conjecture 1.3 (label `large enough`, `Cheng-Wang_4.tex`, lines 198–200) is formalized as the `Prop` definition `Papers.arxiv_2306_10488.DoubleStraightArcConjecture` in `Energy.lean` rather than assumed as an axiom.

## Mathematical Scope

- **First-principles proofs:** Every declaration across all 21 modules is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms. Lükő's concave and quadratic step-chord inequalities are proved from first principles in `PaperLib.Geometry.Polygon.Chord.{Basic,Quadratic,Concave}` and instantiated in `LukoTheorems.lean`.
- **Canonical carriers:** Vertices and polygons are represented directly using `EuclideanSpace ℝ (Fin 3)`, `EuclideanSpace ℝ (Fin 2)`, and `Polygon` (`PaperLib.Geometry.Polygon`), alongside `NonExtensibleClosedCurve n` (`1`-Lipschitz `n`-periodic maps `ℝ → EuclideanSpace ℝ (Fin 3)`). Singular or zero-distance cases for potentials unbounded below (such as `α ≤ 0`) are guarded in `WithBot ℝ` via `pairEnergyWithBot` and `powerEnergyWithBot`.
- **Unconditional unpermuted Theorem 3.1 / Proposition 3.2(i)–(iv):** For arbitrary strictly increasing kernels `f : (0, ∞) → ℝ` and `2 ≤ n`, `thm_convex1`, `prop_convex2_part_iv`, `prop_convex2`, and `thm_convex1_curve` prove without any vertex-order permutation that every maximizer `G_n` (and `NonExtensibleClosedCurve n`) is a convex space `n`-gon (possibly degenerate collinear) with all edges of length `1` and straight line segments between consecutive vertices. In the general nondegenerate planar case, `nondegenerate_lift_of_isMax` ([NondegenerateLifting.lean](Papers/arxiv_2306_10488/NondegenerateLifting.lean)) supplies the inverse-permutation step omitted in `Cheng-Wang_4.tex` lines 520–547 via Claim (a) (`hyperplane_indices_cyclic_arc`) edge-arc decomposition and perimeter-sum rigidity.
- **Open Conjecture 1.3 (`DoubleStraightArcConjecture`):** Formalized as the `Prop` predicate `DoubleStraightArcConjecture` in `Energy.lean`; the `m = 1` (`n = 2`) and `m = 2` (`n = 4`) instances follow directly from `thm_global_two_polygon` and `thm_global_four_two_lt_polygon`.
- **Source discrepancies:** Four formula and statement discrepancies in Section 5 of `Cheng-Wang_4.tex` are repaired in the main statements and witnessed by formal counterexamples in `ErrataWitnesses.lean`; see [Formalization Notes](#formalization-notes).

## Module Inventory

All declarations reside in `namespace Papers.arxiv_2306_10488` under [Papers/arxiv_2306_10488/](Papers/arxiv_2306_10488/).

| Module | Contents & Source Correspondence |
| :--- | :--- |
| `Defs.lean` | `IsUnitBoundedEdges`, `IsUnitEdges`, `NonExtensibleClosedCurve`, curve-polygon bridge (`eq_lineMap_of_edgeLength_eq_one`, `exists_nonExtensibleClosedCurve_toPolygon_eq`), `unitRegularSpace`, `doubleStraightArcSpace`, `IsCollinearConvex`, `IsPlanarConvexPolygon`, `IsConvexSpacePolygon`, `IsCongruentToRegular`, `IsCongruentToDoubleArc` (§1.1, §3). |
| `Energy.lean` | `pairEnergyWithBot`, `pairEnergy`, `powerKernel`, `powerEnergyWithBot`, `powerEnergy`, `stepEnergy*`, `stepWeight`, `(5.1)`/`(5.2)` step decompositions, Remark 4.4 moment-of-inertia identities, §1.2 large-`α` diameter limit, Conjecture 1.3 (`DoubleStraightArcConjecture`). |
| `Existence.lean` | Section 2 existence: Theorem 2.1 (label `exist1`) and Corollary 2.2 (label `exist`) for both unit-bounded polygons and `NonExtensibleClosedCurve`. |
| `ConvexInequalities.lean` | Section 4.1: Lemma 4.1(1) equality Jensen (`jensen_concaveOn_eq_iff`), Lemma 4.1(2) Karamata endpoint criterion (`karamata_convexOn_*`), Lemma 4.2 power kernel concavity/convexity, and `powerKernel_sqrt_eq`. |
| `Reflection.lean` | Section 3: affine hyperplane reflection `reflectHyperplane`, distance expansion across separating hyperplanes, strict monotonicity of `pairEnergyWithBot`, and Claim (a) (`hyperplane_indices_cyclic_arc`). |
| `ExtremePolygon.lean` | Section 3: planar `90°` rotation helpers, convex-hull extreme-polygon extraction (`exists_strictlyPosConvex_extremePolygon`), and the cyclic-interval jumping lemma (`exists_supporting_line_split_of_not_all_mem`). |
| `Coplanarity.lean` | Section 3: Proposition 3.2(i) coplanarity (`maximizer_coplanar`) and Proposition 3.2(ii) boundary containment (`maximizer_mem_frontier_hull`). |
| `SmallCasesTwoThree.lean` | Section 1.1: orthonormal frame embeddings (`frameAffineMap`) and exact `n = 2, 3` energy maximizer classifications. |
| `SmallCases.lean` | Section 4.2: Proposition 4.3 (label `n=4`) classifications for `α < 2` (square), `α = 2` (constant `8` / unit rhombi), and `α > 2` (double straight arc). |
| `CollinearOrder.lean` | Section 3: non-constancy (`exists_ne_of_isMax`), planar `rotVec` rotation identities, discrete IVT helpers, and collinear boundary reordering (`collinear_boundary_order_unitBounded`). |
| `CollinearHinge.lean` | Section 3: hinge-rotation edge-length rigidity (`collinear_isUnitEdges_of_isMax`) in the degenerate collinear case of Proposition 3.2(iv). |
| `PlanarBoundaryOrder.lean` | Section 3: boundary-parameter ray geometry, Proposition 3.2(iii) (`nondegenerate_edge_adjacent_dist_le_one`), and nondegenerate planar boundary reordering (`nondegenerate_boundary_order_unitBounded`). |
| `PlanarHinge.lean` | Section 3: boundary-permuted nondegenerate planar hinge-rotation rigidity (`nondegenerate_isUnitEdges_of_isMax`, `nondegenerate_convex_unitEdges_of_isMax`). |
| `CycleLifting.lean` | Section 3: symmetry invariance (`rotate`, `reverse`, isometry) and exact cycle-lifting recovery for collinear (`collinear_lift_of_unitEdges`) and quadrilateral (`four_lift_of_unitEdges`) unit-edge reorderings. |
| `RegularLifting.lean` | Section 3 & §5: exact unpermuted cycle lifting when a boundary-reordered polygon is congruent to `Polygon.unitRegular n 0 0` (`regular_lift_of_unitEdges`, `space_regular_lift_of_unitEdges`). |
| `NondegenerateLifting.lean` | Section 3: unpermuted nondegenerate planar lifting (`nondegenerate_lift_of_isMax`) via Claim (a) edge-arc decomposition and perimeter equality. |
| `ConvexityReduction.lean` | Section 3: full unpermuted Proposition 3.2 (`prop_convex2_part_iii`, `prop_convex2_part_iv`, `prop_convex2`), full unpermuted Theorem 3.1 (`thm_convex1`, `thm_convex1_curve`, `thm_convex1_{collinear,two,three,four,regular}`), and straight-segment curve theorem. |
| `LukoTheorems.lean` | Section 5: repaired `halfPowerKernel`, Lükő Theorem II (`thm_luko_two_*`), Lükő Theorem III (`thm_luko_three_*`), and Lemma 5.4 affine-regular rigidity (`lemma_luko_affine_rigidity*`). |
| `MainTheorem.lean` | Section 5 & §1.1/§4.2: exact `unitRegularSpace` energy formula, Theorem 5.1 (`thm_main3_global_polygon`, `thm_convex1_power_le_two`, `thm_main3_curve`, `thm_main3_*_of_pos`), and global `n = 2, 3, 4` polygon and curve theorems. |
| `ErrataWitnesses.lean` | Formal counterexamples on `unitRhombus`, `nonRegularUnitHexagon`, and `unitRegularSpace 6` for Section 5 errata, plus joint non-vacuity and sharpness witnesses. |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2306_10488'
```

## Formalization Notes

Source formalized: Shiu-Yuen Cheng and Zhongzi Wang, *Distributions of points on non-extensible closed curves in $\mathbb{R}^3$ realizing maximum energies*, `arXiv:2306.10488v1` (submitted `2023-06-18`; file `Cheng-Wang_4.tex`).

This document records four concrete formula/statement discrepancies identified in Section 5 of `Cheng-Wang_4.tex`. Each discrepancy has a corresponding formal counterexample on canonical `Polygon` / `NonExtensibleClosedCurve` carriers in [ErrataWitnesses.lean](Papers/arxiv_2306_10488/ErrataWitnesses.lean).

---

### Erratum 1: Sign Error in the Exponent of $g_\alpha(x)$ for $\alpha < 0$ (`Cheng-Wang_4.tex`, line 753)

- **Source statement**: In the proof of Theorem 5.1 (label `main3`, Case (2), lines 749–758), the source defines:
  $$g_\alpha(x) = \begin{cases} x^{\alpha/2}, & \alpha > 0, \\ \frac{1}{2}\ln(x), & \alpha = 0, \\ -x^{-\alpha/2}, & \alpha < 0, \end{cases}$$
  and states on line 757 that $g_\alpha(x) = f_\alpha(\sqrt{x}) = c_\alpha f_{\alpha/2}(x)$, where $f_\alpha(x) = -x^\alpha$ for $\alpha < 0$ (equation `(1.2)`, line 159).
- **Discrepancy**: For $\alpha < 0$, one has $f_\alpha(\sqrt{x}) = -(\sqrt{x})^\alpha = -x^{\alpha/2}$, not $-x^{-\alpha/2}$. With the printed exponent $-\alpha/2 > 0$, the function $-x^{-\alpha/2}$ is strictly decreasing on $(0, \infty)$ rather than increasing and disagrees with $f_\alpha(\sqrt{x})$.
- **Formalization repair & witness**: `halfPowerKernel α x` ([LukoTheorems.lean](Papers/arxiv_2306_10488/LukoTheorems.lean)) is defined as `c_α * powerKernel (α / 2) x` (i.e. `-x ^ (α / 2)` for `α < 0`), satisfying `powerKernel_sqrt_eq`, `strictMonoOn_halfPowerKernel`, and `concaveOn_halfPowerKernel` for `α ≤ 2`. The counterexample `erratum_halfPowerKernel_neg_sign` ([ErrataWitnesses.lean](Papers/arxiv_2306_10488/ErrataWitnesses.lean)) verifies at `α = -2` that `-4^(-(-2)/2) = -4 < -1 = -1^(-(-2)/2)` and `-4 ≠ -1/4 = powerKernel (-2) (Real.sqrt 4) = halfPowerKernel (-2) 4`.

---

### Erratum 2: Omitted Factor $n$ in `(5.15)` and the Section 5 Energy Display (`Cheng-Wang_4.tex`, lines 773 and 776)

- **Source statement**: After establishing `(5.14)`, $E_{n,k}^\alpha(\Gamma_n) \le n g_\alpha(\sin^2\frac{k\pi}{n}/\sin^2\frac{\pi}{n})$ (line 771), equation `(5.15)` on line 773 writes:
  $$E_n^\alpha(\Gamma_n) = \sum_{k=1}^{[n/2]} \mu_{n,k} E_{n,k}^\alpha(\Gamma_n) \le \sum_{k=1}^{[n/2]} \mu_{n,k} g_\alpha\!\left(\sin^2\frac{k\pi}{n}\Big/\sin^2\frac{\pi}{n}\right),$$
  and the equality display in the text on line 776 also omits the factor $n$ inside the sum (whereas the preceding display on line 776 retains $n$).
- **Discrepancy**: Multiplying `(5.14)` by $\mu_{n,k}$ and summing via `(5.1)` preserves the factor $n$ in each summand; dropping $n$ underestimates $E_n^\alpha(\Gamma_n^o)$ by a factor of $n$ whenever the sum is positive.
- **Formalization repair & witness**: `powerEnergy_unitRegularSpace_eq` ([MainTheorem.lean](Papers/arxiv_2306_10488/MainTheorem.lean)) includes `(n : ℝ)` inside every summand. The witness `erratum_main3_dropped_n_factor` ([ErrataWitnesses.lean](Papers/arxiv_2306_10488/ErrataWitnesses.lean)) proves at `n = 6, α = 1` that `unitRegularSpace 6` is convex and unit-edged with `powerEnergy 1 (unitRegularSpace 6)` strictly greater than the `n`-omitted sum.

---

### Erratum 3: Additional Hypotheses Needed for the Equality Case of Lükő Theorem II (`Cheng-Wang_4.tex`, lines 682–687)

- **Source statement**: Theorem 5.2 (label `1`, citing Lükő, *On the mean length of the chords of a closed curve*, Israel J. Math. 4 (1966), Theorem II) states that for any convex unit-edge $n$-gon $\Gamma_n$ ($n \ge 4$), $1 \le k \le [n/2]$, and increasing concave $g : (0, \infty) \to \mathbb{R}$,
  $$\frac{1}{n}\sum_{i=1}^n g(|A_i A_{i+k}|^2) \le g\!\left(\sin^2\frac{k\pi}{n}\Big/\sin^2\frac{\pi}{n}\right),$$
  with equality if and only if $\Gamma_n = \Gamma_n^o$.
- **Discrepancy**: Three boundary/degeneracy hypotheses are omitted from the stated "if and only if" equality characterization:
  1. **$k = 1$**: For every convex unit-edge $n$-gon, $|A_i A_{i+1}| = 1 = \sin(\pi/n)/\sin(\pi/n)$, so equality holds identically for every convex unit-edge polygon (even non-regular ones and strictly increasing strictly concave $g$).
  2. **$n = 4, k = 2$ with weakly concave $g$**: By the parallelogram law, $|A_0 A_2|^2 + |A_1 A_3|^2 = 4$ for every unit-edge rhombus, so when $g$ is affine on $[0, 4]$ (e.g. $g = \mathrm{id}$), every non-square unit rhombus attains equality without being regular.
  3. **Weakly increasing $g$**: When $g$ is merely nondecreasing rather than strictly increasing (e.g. constant $g \equiv 0$), every convex unit-edge polygon attains equality.
- **Formalization repair & witnesses**: `thm_luko_two_eq_iff` ([LukoTheorems.lean](Papers/arxiv_2306_10488/LukoTheorems.lean)) states the equality characterization for `5 ≤ n`, `2 ≤ k ≤ n / 2`, `StrictMonoOn g (Set.Ioi 0)`, and `ConcaveOn ℝ (Set.Ioi 0) g`, while `thm_luko_two_eq_iff_four_two` handles `n = 4, k = 2` under `MonotoneOn g` and `StrictConcaveOn ℝ (Set.Ioi 0) g` (note that Theorem 5.1 only applies Lükő Theorem II at `k = 2` with `5 ≤ n` and `g = halfPowerKernel α`, where both `StrictMonoOn` and `ConcaveOn` hold). Three formal counterexamples on strictly convex, injective, unit-edge polygons in [ErrataWitnesses.lean](Papers/arxiv_2306_10488/ErrataWitnesses.lean) confirm all three omissions:
  - `erratum_luko_two_k_one_counterexample`: `unitRhombus` (`n = 4, k = 1`, `g = Real.log`);
  - `erratum_luko_two_four_two_weakly_concave_counterexample`: `unitRhombus` (`n = 4, k = 2`, `g = id`);
  - `erratum_luko_two_weakly_mono_counterexample`: `nonRegularUnitHexagon` (`n = 6, k = 2`, `g = 0`).

---

### Erratum 4: Omitted $k \ge 2$ Condition in the Equality Case of Lükő Theorem III (`Cheng-Wang_4.tex`, lines 689–695)

- **Source statement**: Theorem 5.3 (label `2`, citing Lükő 1966, Theorem III) states that for any convex unit-edge $n$-gon $\Gamma_n$ ($n \ge 4$) and $1 \le k \le [n/2]$,
  $$\sum_{i=1}^n |A_i - A_{i+k}|^2 \le \left(\sin\frac{k\pi}{n}\Big/\sin\frac{\pi}{n}\right)^2 \cdot n,$$
  with equality if and only if $\Gamma_n = \tau(\Gamma_n^o)$ for an affine transformation $\tau$ on $\mathbb{R}^2$.
- **Discrepancy**: At $k = 1$, every unit-edge convex $n$-gon satisfies $\sum_{i=1}^n |A_i - A_{i+1}|^2 = n = (\sin(\pi/n)/\sin(\pi/n))^2 \cdot n$, regardless of whether $\Gamma_n$ is an affine image of the regular $n$-gon $\Gamma_n^o$.
- **Formalization repair & witness**: `thm_luko_three_eq_iff` ([LukoTheorems.lean](Papers/arxiv_2306_10488/LukoTheorems.lean)) includes `2 ≤ k` alongside `4 ≤ n` and `k ≤ n / 2`. The counterexample `erratum_luko_three_k_one_counterexample` ([ErrataWitnesses.lean](Papers/arxiv_2306_10488/ErrataWitnesses.lean)) exhibits `nonRegularUnitHexagon` (`n = 6, k = 1`), which is strictly convex, injective, and unit-edged, attains `stepChordSqSum 1 = 6`, and satisfies `¬ ∃ τ, nonRegularUnitHexagon = (Polygon.unitRegular 6 0 0).map τ`.
