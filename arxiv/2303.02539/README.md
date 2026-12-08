# Maximum Inscribed and Minimum Enclosing Tropical Balls of Tropical Polytopes (`arXiv:2303.02539v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Maximum Inscribed and Minimum Enclosing Tropical Balls of Tropical Polytopes and Applications to Volume Estimation and Uniform Sampling* (`arXiv:2303.02539v1`, submitted 2023-03-04) by David Barnhill, Ruriko Yoshida, and Keiji Miura, compiled from main.tex and verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record minor statement discrepancies and typographical slips observed while formalizing David Barnhill, Ruriko Yoshida, and Keiji Miura, *Maximum Inscribed and Minimum Enclosing Tropical Balls of Tropical Polytopes and Applications to Volume Estimation and Uniform Sampling* (`arXiv:2303.02539v1`, 2023-03-04) from main.tex, together with the verified Lean 4 witnesses and repairs under standard Lean axioms.

1. **Definition of `i`-trunk requires cell closure (`arXiv:2303.02539v1`, Definition 2.16, `main.tex:380–385`)**
   * *Source statement*: `Tr_i(P)` is written as the union of relatively open covector cells `F ∈ \mathcal{F}_P` satisfying `F ⊆ G` for some `G ∈ \mathcal{F}_P` with `\dim(G) ≥ i` (omitting closure on `G`), while subsequent results treat `Tr_{e-1}(P)` as a closed tropical polytope (Remark 2.17, Section 4).
   * *Formal counterexample & repair*: Forming the union over `relOpenCovectorCells V` with bare `F ⊆ G` omits lower-dimensional boundary strata of `i`-dimensional cells and fails to be closed even when `(topTrunk (tconv V)).Nonempty` holds: for `e = 3`, `i = 2`, and the full-dimensional four-vertex set `V = {(0,0,0), (1,0,0), (0,1,0), (0,0,1)}`, `unclosedRelOpenTrunk_not_isClosed_example` in [TrunksAndTentacles.lean](Papers/arxiv_2303_02539/TrunksAndTentacles.lean) proves `(topTrunk (tconv V)).Nonempty` and `¬ IsClosed` for the unclosed `F ⊆ G` union. Taking `F ⊆ closure G` yields `iTrunk`, which matches the closed covector-cell union (`iTrunk_eq_biUnion_covectorDecomp`), equals `P` minus lower-dimensional tentacles (`iTrunk_eq_sdiff_tentacles`), coincides with `topTrunk P = closure (interior P)` at `i = e - 1` (`iTrunk_pred_eq_topTrunk`), and is a tropical polytope (`isTropicalPolytope_topTrunk`).

2. **Displayed tropical ball vertex formula includes a redundant center (`arXiv:2303.02539v1`, Section 3.1.1, `main.tex:672–680`)**
   * *Source statement*: After stating that a tropical ball `B_l(x₀)` is a tropical simplex with minimum vertex set `V'` of size `e`, the display writes `V' = {(x₀¹ - l, …, x₀ᵉ - l), (x₀¹ + l, x₀², …, x₀ᵉ), …, (x₀¹, …, x₀ᵉ + l)}`, which has `e + 1` listed vectors.
   * *Formal counterexample & repair*: Since `(x₀¹ - l, …, x₀ᵉ - l)` differs from `x₀` by `-l·1`, it projects to `x₀` itself in `ℝ^e / ℝ1`. Adjoining it to the `e` unit-shifted vertices `tropBallVertices x₀ l` yields a non-minimal `(e + 1)`-element generating set (`displayedBallSet_not_isMinVertexSet` in [InscribedBalls.lean](Papers/arxiv_2303_02539/InscribedBalls.lean)), whereas `tropBallVertices x₀ l` is minimal of cardinality `e` (`isMinVertexSet_tropBallVertices`, matching Example 3.7 where the first vertex is `(0, x₀¹ - l, x₀² - l) ≡ (l, x₀¹, x₀²)`).

3. **Printed center coordinates in Example 3.11 (`arXiv:2303.02539v1`, `main.tex:897`)**
   * *Source statement*: For `P_Δ = tconv{(0,0,0,0), (0,1,3,1), (0,1,2,5), (0,2,5,10)}`, the printed maximum inscribed ball center for radius `R = 0.5` is `x₀ = (0, 0.5, 2, 0.5)`.
   * *Formal counterexample & repair*: Checking the LP constraints displays a violation of `(x₀² + R) - x₀⁴ ≤ -4` (`(0.5 + 0.5) - 0.5 = 0.5 > -4`), and `mkProj ![0, 1/2, 2, 1/2]` does not lie in `P_Δ` (`ex311_printedCenter_not_feasible` in [InscribedBallsExamples.lean](Papers/arxiv_2303_02539/InscribedBallsExamples.lean)). The exact optimal centers of form `(0, 1/2, 2, t)` with `R = 1/2` are characterized by `t ∈ [5, 13/2]` (`ex311_isMaxInscribedBall_iff`, matching the center `(0, 1/2, 2, 6)` obtained under rounding in Example 4.10).

4. **Printed fourth generator in Example 3.15 (`arXiv:2303.02539v1`, `main.tex:978–980`)**
   * *Source statement*: The generator list prints `(0, 1, 1)` as the fourth vertex, whereas the next sentence computes `d_tr((0, -2, 5), (0, 1, 0)) = 8` and concludes `r ≥ 4`.
   * *Formal counterexample & repair*: For the literally printed set `planarQuadPrintedVertices` using `(0, 1, 1)`, the maximum pairwise tropical distance is `7` and the minimum enclosing radius is `7/2 < 4` (`isMinEnclosingBall_tconv_planarQuadPrintedVertices`, `minEnclosingRadius_planarQuadPrintedVertices_lt_four` in [EnclosingBalls.lean](Papers/arxiv_2303_02539/EnclosingBalls.lean)). Replacing `(0, 1, 1)` by `(0, 1, 0)` (`planarQuadVertices`) recovers diameter `8` and minimum enclosing radius `4` (`isMinEnclosingBall_tconv_planarQuadVertices`).

5. **Dimension label and five-coordinate printed center in Example 3.16 (`arXiv:2303.02539v1`, `main.tex:991–995`)**
   * *Source statement*: The introductory sentence refers to `ℝ^3 / ℝ1` immediately before defining a polytope in `ℝ^4 / ℝ1`, and prints the enclosing ball center with five coordinates `y₀ = (0, 0, 2, 3.333, 1.667)` alongside the rounded radius `r = 3.333`.
   * *Formal repair*: Formalized in `TropProjTorus 4` (`ℝ^4 / ℝ1`) with the exact four-coordinate center `mkProj ![0, 2, 10 / 3, 5 / 3]` and exact minimum enclosing radius `10 / 3` (`isMinEnclosingBall_tconv_spatialQuadVertices` in [EnclosingBalls.lean](Papers/arxiv_2303_02539/EnclosingBalls.lean)).

6. **Printed volume entry for `n = 3, l = 2` in Table 1 (`arXiv:2303.02539v1`, `main.tex:1034`)**
   * *Source statement*: Table 1 prints `Vol(B₂(x₀)) = 6` for `n = 3`.
   * *Formal witness & repair*: Equation (18) evaluates to `n · l^{n-1} = 3 · 2² = 12`, formalized generally in `tropVol_tropBall` and proved specifically for `n = 3, l = 2` in `tropVol_tropBall_dim3_rad2` and `tropVol_tropBall_dim3_rad2_ne_six` ([EnclosingBalls.lean](Papers/arxiv_2303_02539/EnclosingBalls.lean)).

7. **Hyperplane-count definition of pseudo-vertices vs. Example 4.10 (`arXiv:2303.02539v1`, Definition 4.8 & Example 4.10, `main.tex:1183–1220`)**
   * *Source statement*: Definition 4.8 defines a pseudo-vertex of `P` as a point `x ∈ P` lying in at least `e - 1` min-tropical hyperplanes of `\mathcal{A}^{min}(V)`, while Example 4.10 enumerates `8` points (`ex410PseudoVertices`) as the pseudo-vertices defining `Tr_{e-1}(P_Δ)` via double description on `h*(P_Δ)`.
   * *Formal witness & repair*: Because a single min-tropical hyperplane contains higher-codimension faces (including its apex), extreme points of `Tr_{e-1}(P_Δ)` are `0`-dimensional covector cells of `\mathcal{C}_P` (`singleton_mem_covectorDecomp_of_mem_extremePoints_topTrunk` in [VolumeAndRounding.lean](Papers/arxiv_2303_02539/VolumeAndRounding.lean)) that need not lie on `e - 1` distinct min-tropical hyperplanes of `\mathcal{A}^{min}(V)`. All `8` points in `ex410PseudoVertices` are exact classical extreme points and `0`-dimensional covector cells of `topTrunk (tconv ex311Vertices)` (`extremePoints_topTrunk_ex311_eq`, `ex410PseudoVertices_singleton_mem_covectorDecomp`), whereas `4` of them lie in fewer than `3` hyperplanes of `minHyperplaneArrangement ex311Vertices` (e.g. `(0, 1, 2, 5)` lies in only `1`, proved in `ex410_not_all_isPseudoVertex`).

## Source & Attribution

- **Title**: *Maximum Inscribed and Minimum Enclosing Tropical Balls of Tropical Polytopes and Applications to Volume Estimation and Uniform Sampling*
- **Author(s)**: David Barnhill, Ruriko Yoshida, Keiji Miura
- **Copyright**: Copyright © 2023 David Barnhill, Ruriko Yoshida, Keiji Miura (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.02539 (`arXiv:2303.02539v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Overview

Every formalizable definition, proposition, theorem, algorithmic invariant, worked example, and numerical table entry in `main.tex` is formalized inside `namespace Papers.arxiv_2303_02539` and verified under standard Lean axioms (zero custom axioms):

* **Tropical projective torus & metric geometry** ([TropicalTorus.lean](Papers/arxiv_2303_02539/TropicalTorus.lean)): max-plus and min-plus semiring/matrix identities on upstream `MaxTropical`/`MinTropical`, `TropProjTorus e := (Fin e → ℝ) ⧸ diagSubmodule e`, coordinate normalization charts (`chartLinearEquiv`, `chartContinuousLinearEquiv`), the generalized Hilbert projective metric `tropDist`, closed and open tropical balls, tropical convexity (`IsTropConvex`, `tconv`), minimal generating sets (`IsMinVertexSet`), polytropes (`IsPolytrope`), diameter attainment (`isGreatest_tropDist_tconv`), and nearest-point tropical projection (`tropProj`).
* **Tropical hyperplanes, covector decompositions & trunks** ([HyperplanesAndTrunks.lean](Papers/arxiv_2303_02539/HyperplanesAndTrunks.lean), [TrunksAndTentacles.lean](Papers/arxiv_2303_02539/TrunksAndTentacles.lean), [TrunkExamples.lean](Papers/arxiv_2303_02539/TrunkExamples.lean)): max/min hyperplanes (Definition 2.10), open/closed sectors (Definition 2.11), arrangements (Definition 2.12), difference-bound polyhedra bridging to upstream `TauCeti.IsConvexPolyhedron`, covector decompositions and the bounded subcomplex theorem (Theorem 2.15), tropical affine dimension `tropDim`, relatively open covector cells, `i`-tentacles and closed `i`-trunks (Definition 2.16), polytope closure of `topTrunk` (`isTropicalPolytope_topTrunk`), pseudo-vertices (Definition 4.8), and worked Example 2.18 (Figure 2).
* **Maximum inscribed tropical balls** ([InscribedBalls.lean](Papers/arxiv_2303_02539/InscribedBalls.lean), [InscribedBallsExamples.lean](Papers/arxiv_2303_02539/InscribedBallsExamples.lean)): tropical simplices, minimal `e`-vertex representation of tropical balls (`tropBallVertices`), tropical determinant `tropDet`/`realTropDet`, column reordering and Kleene star `$h^*$-representations` (Definition 3.3), LP equivalence and optimal existence for simplices, tropical simplicial complex decompositions (Definition 3.9), existence of maximum inscribed balls for general tropical polytopes (`exists_isMaxInscribedBall_of_powersetCard`), and worked examples in dimensions 3 and 4 (Examples 3.5, 3.6, 3.8, 3.10, and 3.11).
* **Minimum enclosing tropical balls & ball volumes** ([EnclosingBalls.lean](Papers/arxiv_2303_02539/EnclosingBalls.lean)): minimax enclosing ball LP equivalence and existence (`exists_isMinEnclosingBall_tconv`), half-diameter lower bound (Proposition 3.12), planar and spatial examples (Examples 3.13–3.16), chart-invariant Euclidean volume `tropVol`, exact ball volume formula `tropVol (tropBall x₀ l) = (d + 1) * l^d` (Equation (18)), and all dimensions/radii in Table 1.
* **Volume estimation & tropical simplex rounding** ([VolumeAndRounding.lean](Papers/arxiv_2303_02539/VolumeAndRounding.lean)): enclosing upper bound (Proposition 4.2), inscribed lower bound and tentacle measure-nullity (Proposition 4.3, `tropVol_topTrunk_tconv`), Monte Carlo estimator invariants (Section 4.2 volume estimation algorithm), acceptance-rate lower bound `(R / r)^d` (Proposition 4.4), worked benchmarks (Examples 4.5, 4.6, and 4.7), and simplex rounding via extreme points / `0`-dimensional covector cells (Section 4.3 rounding algorithm, Example 4.10).
* **Uniform sampling from simplex decompositions** ([UniformSamplingAndHAR.lean](Papers/arxiv_2303_02539/UniformSamplingAndHAR.lean), [UniformSamplingEx51.lean](Papers/arxiv_2303_02539/UniformSamplingEx51.lean), [UniformSamplingEx52.lean](Papers/arxiv_2303_02539/UniformSamplingEx52.lean)): canonical Borel measure `tropMeasure`, conditional uniform probability measure `uniformMeasureOn`, nullness of codimension-`≥ 2` intersections (`tropMeasure_inter_tconv_eq_zero_of_tropDim_lt`), exact equality of simplex-weighted mixtures with uniform measure on `topTrunk` (`simplexMixtureMeasure_eq_uniformOnTopTrunk`), and exact proportions `12/19, 7/19` (Example 5.1, compare empirical `0.62, 0.38`) and `376/403, 27/403` (Example 5.2, compare empirical `0.97, 0.03`).
* **Vertex Hit-and-Run with Extrapolation** ([HARExtrapolation.lean](Papers/arxiv_2303_02539/HARExtrapolation.lean)): extrapolated opposite-face projection, tropical line segments, descending-difference bend points and piecewise Euclidean linearity, min-hyperplane distance translation invariance, the Appendix A boundary truncation and HAR transition algorithm, and the Appendix A worked truncation example.

### Notes on Non-Theorem Material

* **Missing external figure files**: The `\includegraphics` image assets (`*.pdf`, `*.png`) referenced by `main.tex` are absent from the staged TeX directory; all mathematical objects and inline TikZ figures (Figures 2, 3, and 4) plus tabular matrices in `main.tex` are inspected and formalized directly.
* **Complexity remarks, open problems & MCMC execution**: Cited NP/`#P`-hardness background (`Remark 4.1`), the two open complexity questions (`Problem 6.1`, `Problem 6.2`), and stochastic runtime/acceptance table columns are empirical or open-problem commentary; the formalization verifies the deterministic volume, acceptance-rate, measure-equivalence, and segment-truncation theorems underlying the algorithms.
* **Statement discrepancies**: Documented with compiling formal witnesses in `## Formalization Notes`.

## Module Map

| Module | Coverage |
|:--- |:--- |
| [Papers/arxiv_2303_02539/](Papers/arxiv_2303_02539/) | Top-level re-export umbrella for all 12 submodules |
| [TropicalTorus.lean](Papers/arxiv_2303_02539/TropicalTorus.lean) | Section 2: semiring ops, `TropProjTorus`, `tropDist`, balls, `tconv`, `tropProj` |
| [HyperplanesAndTrunks.lean](Papers/arxiv_2303_02539/HyperplanesAndTrunks.lean) | Section 2: hyperplanes, sectors, arrangements, covector cells, Theorem 2.15, `tropDim` |
| [TrunksAndTentacles.lean](Papers/arxiv_2303_02539/TrunksAndTentacles.lean) | Sections 2 & 4.3: dimension interior theorem, `iTrunk`, `topTrunk`, `IsPseudoVertex` |
| [TrunkExamples.lean](Papers/arxiv_2303_02539/TrunkExamples.lean) | Section 2 (Example 2.18, Figure 2): worked 3D trunk vs. 1D tentacle example |
| [InscribedBalls.lean](Papers/arxiv_2303_02539/InscribedBalls.lean) | Section 3.1: tropical simplices, `tropDet`, Kleene stars, `$h^*$-rep`, max-ball LP |
| [InscribedBallsExamples.lean](Papers/arxiv_2303_02539/InscribedBallsExamples.lean) | Section 3.1: worked inscribed ball examples in dimensions 3 and 4 |
| [EnclosingBalls.lean](Papers/arxiv_2303_02539/EnclosingBalls.lean) | Sections 3.2 & 4.1: min enclosing ball LP, Proposition 3.12, `tropVol`, Table 1 |
| [VolumeAndRounding.lean](Papers/arxiv_2303_02539/VolumeAndRounding.lean) | Sections 4.2 & 4.3: volume bounds, MC estimator, acceptance rate, rounding |
| [UniformSamplingAndHAR.lean](Papers/arxiv_2303_02539/UniformSamplingAndHAR.lean) | Section 5: `tropMeasure`, `uniformMeasureOn`, simplex mixture equivalence |
| [UniformSamplingEx51.lean](Papers/arxiv_2303_02539/UniformSamplingEx51.lean) | Section 5 (Example 5.1): exact 3D volume proportions `12/19`, `7/19` |
| [UniformSamplingEx52.lean](Papers/arxiv_2303_02539/UniformSamplingEx52.lean) | Section 5 (Example 5.2): exact 4D volume proportions `376/403`, `27/403` |
| [HARExtrapolation.lean](Papers/arxiv_2303_02539/HARExtrapolation.lean) | Appendix A: extrapolated projection, tropical line segments, min-hyperplane distance invariance, boundary truncation, and worked example |
