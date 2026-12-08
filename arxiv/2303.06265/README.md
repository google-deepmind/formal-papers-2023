# A Geometric Approach to Second-Order Differentiability of Convex Functions (`arXiv:2303.06265v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A geometric approach to second-order differentiability of convex functions*
- **Authors**: Daniel Azagra, Anthony Cappello, and Piotr Hajłasz
- **Source**: `arXiv:2303.06265v2` (<https://arxiv.org/abs/2303.06265>)
- **Journal Publication**: *Proceedings of the American Mathematical Society, Series B* **10** (2023), 382–397, DOI: [10.1090/bproc/190](https://doi.org/10.1090/bproc/190)
- **Copyright**: Copyright © 2023 Daniel Azagra, Anthony Cappello, Piotr Hajłasz (retained under CC BY 4.0).
- **Source License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, <https://creativecommons.org/licenses/by/4.0/>; legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>). Provided without warranties of any kind (see Section 5 of the CC BY 4.0 legal code for the disclaimer of warranties and limitation of liability).
- **Adaptation & Modification Notice**: The Lean 4 modules under `Papers/arxiv_2303_06265/`, the umbrella file `Papers/arxiv_2303_06265/`, and the companion `README.md` constitute an AI-generated formalization adapted from the source preprint `arXiv:2303.06265v2`.
- **Non-Endorsement**: Nothing in this formalization implies endorsement by Daniel Azagra, Anthony Cappello, Piotr Hajłasz, or the American Mathematical Society.

## Formalization Notes

None.

## Mathematical Scope

This directory contains a complete, unconditional Lean 4 formalization of `arXiv:2303.06265v2` in `namespace Papers.arxiv_2303_06265` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom megatheorems and zero open-conjecture hypotheses.

All sections of the paper (Sections 1–7), including every theorem, proposition, lemma, corollary, and formalizable remark, are proved directly on Euclidean spaces `EuclideanSpace ℝ (Fin n)` equipped with Lebesgue `volume`, normalized Euclidean Hausdorff measure `μHE[d]`, canonical Hilbert metric projection `Optimization.metricProj`, canonical convex-body predicate `Convex.IsConvexBody`, and canonical subdifferential `TauCeti.subdifferential`:

1. **Inner Rolling-Ball Approximation of Convex Bodies (Theorem 1.4)**: Every compact convex body $K \subset \mathbb{R}^n$ ($n \ge 1$) is approximated from inside by the union $K(\delta)$ of closed balls of radius $\delta > 0$ contained in $K$, which is a compact convex body with $C^{1,1}$ boundary satisfying $\mathcal{H}^{n-1}(\partial K \triangle \partial K(\delta)) < \varepsilon$ for all sufficiently small $\delta > 0$. Both directions of the rolling-ball characterization of $C^{1,1}$ boundaries of compact convex bodies (Lemma 3.8) are proved.
2. **Alexandrov's Second-Order Differentiability Theorems (Theorems 1.1 and 1.2)**: Following the paper's geometric proof, truncating the epigraph of a convex function $f \colon \mathbb{R}^n \to \mathbb{R}$ and applying inner rolling-ball approximation yields a convex $C^{1,1}$ majorant $g \ge f$ on $B^n(0, R)$ that agrees with $f$ outside a set of measure $< \varepsilon$ (Corollary 3.10). Combining Rademacher's theorem for $Dg$ with Lebesgue density points of $\{f = g\}$ (Lemma 4.1) yields Alexandrov's classical second-order Taylor theorem almost everywhere (Theorem 1.1), from which subdifferential differentiability (Theorem 1.2) follows as a direct corollary. In addition, the paper's Rademacher-free geometric proof of almost-everywhere first-order differentiability with quadratic $O(|y - x|^2)$ control (Corollary 3.6) is formalized.
3. **Smooth Maximum, $C^{1,1}$ Convex Extension, and Lusin Approximation on Finite-Measure Sets (Theorem 1.3)**: Using Azagra's $C^\infty$ convex smooth maximum $\mathcal{M}(x, y) = \frac{1}{2}(x + y + \theta(x - y))$ (Lemma 6.1), any convex $h \in C^{1,1}_{\mathrm{loc}}(B^n(0, R))$ extends from $\overline{B}^n(0, r)$ ($0 < r < R$) to a globally convex $H \in C^{1,1}(\mathbb{R}^n)$ (Proposition 6.2, along with its $C^k$ counterpart in Remark 6.3), giving global $C^{1,1}(\mathbb{R}^n)$ Lusin approximation on any finite-measure subset $A \subset \mathbb{R}^n$.
4. **Global $C^{1,1}_{\mathrm{loc}}$ Lusin Approximation on $\mathbb{R}^n$, Convex Hypersurfaces, and Open Convex Domains (Theorems 1.5, 1.6, and 1.8, and Remark 1.7)**: Including full self-contained proofs of the Kirchheim–Kristensen / Azagra $C^{1,1}_{\mathrm{loc}}$ regularity of the convex envelope (Lemma 7.2), the equivalence between essential coercivity and line-free epigraphs, Minkowski-gauge coarea slicing, half-cylinder projection surjectivity, and lineality rigidity for convex functions and hypersurfaces.

## Section-to-Module Mapping

All paper declarations live in `namespace Papers.arxiv_2303_06265`.

| Paper Section & Results | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| Umbrella export | `Papers/arxiv_2303_06265/` | Re-exports all 15 paper modules |
| §1–§3, §7 definitions & §2 preliminaries (Equations (4), (5), (6), Lemma 2.1) | `Papers/arxiv_2303_06265/Defs.lean` | `IsC11On`, `IsC11LocOn`, `abs_sub_sub_fderiv_le_of_isC11On`, `dist_metricProj_eq_infDist`, `lipschitzWith_one_metricProj`, `IsClosedConvexBody`, `IsConvexHypersurface`, `HasC11LocGraph`, `innerParallelBody`, `ballUnionBody`, `HasSecondOrderTaylorAt`, `ContainsLine`, `IsEssentiallyCoercive`, `epigraphOn`, `graphOn`, `convexEnvelope` |
| §3 Part 1: Inner parallel bodies, McMullen's lemma & quadratic touch (Lemmas 3.1, 3.2, 3.3, 3.5, Corollary 3.6) | `Papers/arxiv_2303_06265/InnerParallel.lean` | `convex_innerParallelBody`, `euclideanHausdorffMeasure_frontier_innerParallelBody_le`, `tendsto_euclideanHausdorffMeasure_frontier_sdiff_ballUnionBody`, `ae_frontier_exists_closedBall_subset`, `differentiableAt_and_isBigO_of_le_isC11On`, `ae_differentiableAt_and_isBigO_of_convexOn` |
| §3 Part 2: Rolling-ball characterization of $C^{1,1}$ boundaries (Lemma 3.8) & epigraph/sublevel bridges | `Papers/arxiv_2303_06265/C11Boundary.lean`, `Papers/arxiv_2303_06265/C11BoundaryBridge.lean` | `hasC11LocGraph_frontier_of_ballUnionBody_eq`, `exists_ballUnionBody_eq_of_hasC11LocGraph_frontier`, `hasC11LocGraph_frontier_iff_exists_ballUnionBody_eq`, `isC11LocOn_inf_epigraph_of_hasC11LocGraph`, `hasC11LocGraph_frontier_sublevel_of_isC11LocOn` |
| §3 Part 3: $C^{1,1}$ approximation of convex bodies & local Lusin majorants (Theorem 1.4, Corollary 3.10) | `Papers/arxiv_2303_06265/BodyApprox.lean` | `exists_ballUnionBody_c11_symmDiff_lt`, `exists_convexBody_c11_symmDiff_lt`, `exists_convex_isC11On_ball_ge_and_volume_lt` |
| §4: Density-point touching & Alexandrov's theorem (Lemma 4.1, Theorem 1.1) | `Papers/arxiv_2303_06265/Alexandrov.lean` | `hessianMatrix`, `ae_hasSecondOrderTaylorAt_of_le_isC11On`, `ae_exists_hasSecondOrderTaylorAt` |
| §5: Subdifferential form of Alexandrov's theorem (Theorem 1.2) | `Papers/arxiv_2303_06265/SubdiffAlexandrov.lean` | `tendsto_sSup_subdifferential_div_norm`, `eventually_forall_mem_subdifferential_norm_sub_div_le`, `tendsto_subgradient_selection_div_norm` |
| §6 Part 1: Smooth absolute value & smooth maximum (Lemma 6.1, Equation (14)) | `Papers/arxiv_2303_06265/SmoothMax.lean` | `smoothAbsInf`, `smoothMaxInf`, `smoothMaxInf_eq_max_of_le_abs`, `convexOn_smoothMaxInf_comp`, `exists_lipschitzOnWith_fderiv_smoothMaxInf_comp` |
| §6 Part 2: Global $C^{1,1}(\mathbb{R}^n)$ convex extension from balls (Proposition 6.2 & Remark 6.3) | `Papers/arxiv_2303_06265/Extension.lean` | `exists_convex_isC11On_univ_eqOn_closedBall`, `exists_convex_contDiff_univ_eqOn_closedBall` |
| §6 Part 3: Global $C^{1,1}(\mathbb{R}^n)$ Lusin approximation on finite-measure sets (Theorem 1.3) | `Papers/arxiv_2303_06265/GlobalFiniteMeasure.lean` | `exists_convex_isC11On_univ_volume_inter_lt` |
| §7 Part 1: Convex envelope $C^{1,1}_{\mathrm{loc}}$ regularity, essential coercivity & line rigidity (Lemma 7.2) | `Papers/arxiv_2303_06265/ConvexEnvelopeReg.lean` | `isC11LocOn_convexEnvelope_and_second_diff`, `isEssentiallyCoercive_iff_not_containsLine_epigraph`, `eqOn_of_containsLine_graphOn_of_volume_lt_top`, `annulusBarrier` |
| §7 Part 2: Coercive & essentially coercive global Lusin approximation (Theorems 7.1 & 1.5) | `Papers/arxiv_2303_06265/GlobalCoercive.lean` | `exists_convex_isC11LocOn_univ_ge_and_volume_lt_of_coercive`, `exists_convex_isC11LocOn_univ_ge_and_volume_lt_of_isEssentiallyCoercive`, `forall_exists_isC11LocOn_volume_lt_iff_isEssentiallyCoercive` |
| §7 Part 3: Unbounded line-free convex bodies, convex hypersurfaces & arbitrary open convex domains (Remark 1.7, Theorems 1.6 & 1.8) | `Papers/arxiv_2303_06265/ConvexBodyApprox.lean`, `Papers/arxiv_2303_06265/ConvexHypersurface.lean` | `exists_closedConvexBody_c11_subset_symmDiff_lt`, `forall_exists_c11_convexHypersurface_symmDiff_lt_iff_not_containsLine`, `exists_convex_isC11LocOn_ge_and_volume_lt_of_not_containsLine_graphOn`, `forall_exists_isC11LocOn_volume_inter_lt_iff_not_containsLine_graphOn` |
| Non-degenerate intended-domain joint-hypothesis witnesses on $\mathbb{R}^2$ | `Papers/arxiv_2303_06265/Witnesses.lean` | `witness_unitClosedBall_c11`, `witness_symmUnitCube_not_c11`, `witness_norm_not_c11Loc_essentiallyCoercive`, `witness_normSq_c11_secondOrderTaylor`, `witness_normSq_coercive_secondDiff_and_ball` |

## Verification

Build and check from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system Papers.arxiv_2303_06265
```
