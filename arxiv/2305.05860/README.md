# Topology and Spectral Interconnectivities of Higher-Order Multilayer Networks

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Elkaïoum M. Moutuou, Obaï B. K. Ali, and Habib Benali, *"Topology and spectral interconnectivities of higher-order multilayer networks"*, `arXiv:2305.05860v2` (2023).

## Formalization Notes

During the formalization of Elkaïoum M. Moutuou, Obaï B. K. Ali, and Habib Benali, *"Topology and spectral interconnectivities of higher-order multilayer networks"* (`arXiv:2305.05860v2`, 2023), the following eleven statement, sign, index, caption, and numerical discrepancies were identified in the compiled LaTeX source. Each item is documented below together with its verified Lean 4 counterexample or exact calculation inside `namespace Papers.arxiv_2305_05860`.

---

### 1. Unit-Weight Top Inner Degree at Bidegree `(0, -1)` (`cross-hom.tex:63`)

- **Source statement**: `cross-hom.tex:63` states that under the unit weight `w ≡ 1`, `deg_{TI}(a)` equals the number of top cross-faces of `a`, which equals `k + 1` for every `(k, l)`-crossimplex `a ∈ X_{k,l}`.
- **Note**: When `k = 0` and `l = -1`, a `(0, -1)`-crossimplex `a = ({v}, ∅)` has empty bottom face `∅`, so deleting the unique vertex `v` would produce `(∅, ∅) ∉ X_{-1,-1} = ∅`. Thus `deg_{TI}(a) = 0 ≠ 0 + 1`. The identity `deg_{TI}(a) = k + 1` holds for all `k ≥ 1` and for `k = 0` with `l ≥ 0`.
- **Lean verification**:
  - Counterexample at `(k, l) = (0, -1)`: `CrossBicomplex.degTI_unitWeight_zero_neg_one` in [`CrossWeights.lean`](Papers/arxiv_2305_05860/CrossWeights.lean).
  - Exact unit-weight formulas for the valid regimes: `CrossBicomplex.degTI_unitWeight_succ` and `CrossBicomplex.degTI_unitWeight_zero_nonneg` in [`CrossWeights.lean`](Papers/arxiv_2305_05860/CrossWeights.lean).

---

### 2. Sign of `∂^{(2)}_{0,0}[v^1_0; v^2_0]` (`cross-hom.tex:100`)

- **Source statement**: `cross-hom.tex:100` writes the bottom `(0, 0)`-cross-boundary of a single cross-edge as `∂^{(2)}_{0,0}[v^1_0; v^2_0] = -[v^1_0] ∈ C_{0,-1}`.
- **Note**: By the alternating boundary definition (`cross-hom.tex:79–83`), deleting the `0`-th bottom vertex `v^2_0` carries sign `(-1)^0 = +1`, yielding `∂^{(2)}_{0,0}[v^1_0; v^2_0] = +[v^1_0]` (consistent with `∂^{(2)}_{1,0}[w^1_0, w^1_1; w^2_0] = +[w^1_0, w^1_1]` at `cross-hom.tex:110` and bisimplicial commutativity `∂^{(2)} ∘ ∂^{(1)} = ∂^{(1)} ∘ ∂^{(2)}`).
- **Lean verification**:
  - Exact evaluation and discrepancy witness: `botBoundary_zero_zero_single` and `botBoundary_zero_zero_ne_neg` in [`CrossChains.lean`](Papers/arxiv_2305_05860/CrossChains.lean).

---

### 3. Positive Definiteness Claim for `L^T_{k,l}` (`hodge.tex:77`)

- **Source statement**: `hodge.tex:77` states that `L^T_{k,l}` is represented by positive definite `N_{k,l} × N_{k,l}`-matrices.
- **Note**: Because `dim ker L^T_{k,l} = β^{(1)}_{k,l}(X; ℝ)` (`SI_harmonic_cross_forms.tex:60`), `L^T_{k,l}` is only positive semidefinite and fails to be positive definite whenever `0 < β^{(1)}_{k,l}(X; ℝ)`. For instance, on `fig3Bicomplex` at `(k, l) = (0, 0)` where `β^{(1)}_{0,0} = 3`, there exist nonzero cross-forms `φ ≠ 0` with `⟪L^T_{0,0} φ, φ⟫ = 0`. (The analogous remark holds for `L^B_{k,l}` whenever `0 < β^{(2)}_{k,l}`.)
- **Lean verification**:
  - General semidefiniteness failure when `0 < β`: `exists_ne_zero_inner_topCrossLaplacian_eq_zero_of_bettiTop_pos` and `exists_ne_zero_inner_botCrossLaplacian_eq_zero_of_bettiBot_pos` in [`CrossHodgeIsom.lean`](Papers/arxiv_2305_05860/CrossHodgeIsom.lean).
  - Concrete `fig3Bicomplex` witness: `fig3TopCrossLaplacian_not_posDef` in [`Fig3Spectra.lean`](Papers/arxiv_2305_05860/Fig3Spectra.lean).

---

### 4. Weight Factor on Diagonal Boundary Cross-Laplacians `L^B_{k,-1}` and `L^T_{-1,l}` (`hodge.tex:122`)

- **Source statement**: `hodge.tex:122` states that `L^B_{k,-1}` (resp. `L^T_{-1,l}`) is the diagonal matrix whose diagonal entries are the `BO` degrees (resp. `TO` degrees) of the `k`-simplices in the top complex (resp. `l`-simplices in the bottom complex).
- **Note**: For a general positive weight function `w`, `L^B_{k,-1}` and `L^T_{-1,l}` act on elementary forms `e_a` by `(w a)⁻¹ * deg_{BO}(a, w)` and `(w a)⁻¹ * deg_{TO}(a, w)`, matching `deg_{BO}` and `deg_{TO}` verbatim under unit weight `w ≡ 1`.
- **Lean verification**:
  - Exact weighted formulas: `topCrossLaplacian_neg_one_elemForm` and `botCrossLaplacian_neg_one_elemForm` in [`CrossLaplacian.lean`](Papers/arxiv_2305_05860/CrossLaplacian.lean).

---

### 5. Diagonal Overlap in Equation (10) for `L^B_{0,0}` (`hodge.tex:149–156`)

- **Source statement**: Equation (10) (`hodge.tex:149–156`) writes the `(a_i, a_j)`-entry of the unit-weight bottom `(0, 0)`-cross-Laplacian `L^B_{0,0}` as `deg_{BO}(a_i) + 1` if `i = j`, `1` if `[a_i] = [v^1_{i_0}; v^2_i]`, `[a_j] = [v^1_{i_0}; v^2_j]`, and `{v^1_{i_0}, v^2_i, v^2_j} ∉ X_{0,1}`, and `0` otherwise.
- **Note**: Unlike Equation (9) (`hodge.tex:133`), the second branch of Equation (10) (`hodge.tex:153`) omits `i ≠ j`. When `i = j`, `{v^1_{i_0}, v^2_i, v^2_i} = {v^1_{i_0}, v^2_i}` has only one bottom vertex and hence is not in `X_{0,1}`, so the literal second branch overlaps the diagonal branch whenever `deg_{BO}(a_i) ≠ 0`.
- **Lean verification**:
  - Witness of branch overlap: `eq10_literal_second_branch_overlap` in [`CrossLaplacianMatrix.lean`](Papers/arxiv_2305_05860/CrossLaplacianMatrix.lean).
  - Exact entrywise formula with `i ≠ j` on the off-diagonal branch: `botCrossLaplacianMatrix_unitWeight_zero_zero_eq` in [`CrossLaplacianMatrix.lean`](Papers/arxiv_2305_05860/CrossLaplacianMatrix.lean).

---

### 6. Missing Off-Diagonal Case in Equation (17) at Bidegree `(0, -1)` (`SI_matrices.tex:58–88`)

- **Source statement**: Appendix B, Equation (17) (`SI_matrices.tex:58–88`) gives a piecewise entrywise formula for `(L^T_{k,l})_{a,b}` with off-diagonal branches only when `a` and `b` are both top-outer and top-inner adjacent, or top-inner adjacent and not top-outer adjacent.
- **Note**: The compiled formula omits the `a ≠ b` branch for crossimplices that are top-outer adjacent and *not* top-inner adjacent. At `(k, l) = (0, -1)`, distinct vertices `a, b ∈ X_{0,-1}` connected by a top edge `c ∈ X_{1,-1}` are top-outer adjacent without being top-inner adjacent (since `X_{-1,-1} = ∅`). Their true matrix entry is `-w(c) / w(a)`, whereas the compiled Equation (17) evaluates to `0`.
- **Lean verification**:
  - Exact formula at `(0, -1)` and general agreement away from `(0, -1)`: `topCrossLaplacianMatrix_zero_neg_one_of_adj` and `topCrossLaplacianMatrix_eq_compiledEq17_of_ne` in [`CrossLaplacianMatrix.lean`](Papers/arxiv_2305_05860/CrossLaplacianMatrix.lean).
  - Concrete counterexample on a 2-vertex top edge: `k2TopBicomplex` and `topCrossLaplacianMatrix_k2_ne_compiledEq17` in [`CrossLaplacianMatrix.lean`](Papers/arxiv_2305_05860/CrossLaplacianMatrix.lean).

---

### 7. Multi-Cone Cycle Non-Exactness in the Proof of Theorem A.1 (`SI_cones_kites.tex:39–43`)

- **Source statement**: In the proof of Theorem A.1, `SI_cones_kites.tex:39–43` asserts that for *any* `p` cones `(v^1_{i_1}, v^1_{i_2}, v^2_j), (v^1_{i_2}, v^1_{i_3}, v^2_j), …, (v^1_{i_{p-1}}, v^1_{i_p}, v^2_j)` with bases in `V_1` and vertex `v^2_j ∈ V_2`, and any `α_1, …, α_p` with `∑ α_r = 0`, the cross-cycle `b = ∑_{r=1}^p α_r [v^1_{i_r}; v^2_j]` satisfies `b ∉ im ∂^{(1)}_{1,0}`.
- **Note**: Consecutive triples being cones only rules out kite paths between consecutive vertices, not cross-triangles linking non-consecutive vertices. On `(Fin 4, Fin 1)` generated by the matching `{0, 2; 0}` and `{1, 3; 0}`, all pairs `(0, 1, 0), (1, 2, 0), (2, 3, 0), (3, 0, 0)` are genuine top cones, yet for `α = (1, 1, -1, -1)` (with `∑ α_r = 0` and all `α_r ≠ 0`), `b = [0; 0] + [1; 0] - [2; 0] - [3; 0] = -∂^{(1)}_{1,0}([0, 2; 0] + [1, 3; 0]) ∈ im ∂^{(1)}_{1,0}` is exact. (Theorem A.1 itself remains valid because the span/basis argument does not depend on this claim.)
- **Lean verification**:
  - Concrete counterexample: `multiConeCeBicomplex`, `isTopCone_multiConeCe_consecutive`, `multiConeCeCoeff_sum_eq_zero`, `multiConeCeCycle_ne_zero`, and `multiConeCeCycle_mem_ker_and_range` in [`CrossKitesCones.lean`](Papers/arxiv_2305_05860/CrossKitesCones.lean).

---

### 8. Single-Kite Boundary Ordering in the Proof of Theorem A.1 (`SI_cones_kites.tex:63–84`)

- **Source statement**: Appendix A (`SI_cones_kites.tex:63–84`, proof of Theorem A.1) asserts that a `(0, 0)`-cross-cycle `b'` lies in `im ∂^{(1)}_{1,0}` if and only if for each bottom vertex `r` there exists a single permutation `τ_r` of the `M_r` incident top vertices forming a kite, and also contains index typos in Equations (A5)–(A6) (`\sum_{r=1}^{M_r - 1}` and `M_2` instead of `M_r`).
- **Note**: On a star graph `K_{1,3}` connected to a single bottom vertex `v^2_0`, the boundary `∂^{(1)}_{1,0}([0,1;0] + [0,2;0] + [0,3;0])` is supported on all 4 top vertices, yet no permutation of `{0, 1, 2, 3}` forms a single kite (since `K_{1,3}` has no Hamiltonian path). The concluding span claim (`SI_cones_kites.tex:84`) — that `im ∂^{(1)}_{1,0}` is the linear span of kite boundaries — and Theorem A.1 itself both hold without extra hypotheses.
- **Lean verification**:
  - Counterexample to single-kite ordering: `k13StarBicomplex`, `k13StarBadBoundary_mem_range`, `k13StarBadBoundary_support_all`, and `not_isTopKite_k13StarBicomplex_perm` in [`CrossKitesCones.lean`](Papers/arxiv_2305_05860/CrossKitesCones.lean).
  - Exact span and Theorem A.1 proofs: `range_topIncBoundary_zero_zero_eq_span_kite`, `topCrossHomology_zero_zero_eq_span_cones`, and `bettiTop_zero_zero_eq_sum_fiber` in [`CrossKitesCones.lean`](Papers/arxiv_2305_05860/CrossKitesCones.lean).

---

### 9. Downward Closure of Diffusion Bicomplex `(0, 1)`-Cells (`mplex.tex:30–34`)

- **Source statement**: `mplex.tex:30–34` defines the diffusion bicomplex `X^{s→t}` by taking `(v^s_i, v^t_j) ∈ X^{s→t}_{0,0}` when `i < j` and `{i, j} ∈ E_s`, and taking `(v^s_i, v^t_j, v^t_k) ∈ X^{s→t}_{0,1}` when `i` is adjacent to both `j` and `k` in `Γ^s` and `{j, k} ∈ E_t` (without stating `i < j` and `i < k`).
- **Note**: Without requiring `i < j` and `i < k` on `(0, 1)`-crossimplices, the downward-closure face `({i}, {j})` of `({i}, {j, k})` fails to lie in `X^{s→t}_{0,0}` whenever `i > j`.
- **Lean verification**:
  - Witness on the complete 2-layer multiplex on `Fin 3`: `diffusionBicomplex_literal_not_downward_closed_on_K3` in [`Multiplex.lean`](Papers/arxiv_2305_05860/Multiplex.lean).
  - Repaired downward-closed definition (including `i < j` and `i < k`): `diffusionBicomplex` in [`Multiplex.lean`](Papers/arxiv_2305_05860/Multiplex.lean).

---

### 10. Omitted Top Edge `[v^1_3, v^1_4]` in Figure 3 Caption (`cross-hom.tex:249`)

- **Source statement**: The caption of Figure 3 (`cross-hom.tex:249`) lists the maximal top intralayer edges as `[v^1_0, v^1_1], [v^1_1, v^1_2], [v^1_1, v^1_3], [v^1_2, v^1_3]`, omitting `[v^1_3, v^1_4]`.
- **Note**: The TikZ drawing (`cross-hom.tex:221`: `\draw (u0) -- (u1) -- (u2) -- (u3) -- (u4);`) explicitly draws `[v^1_3, v^1_4]`, and the main text (`cross-hom.tex:253`) relies on it both for the count of 6 uncovered top edges (`β^{(2)}_{1,-1} = 6`) and for the interlayer cycle `v^1_2 - v^1_3 - v^1_4 - v^2_1 - v^1_2`.
- **Lean verification**:
  - Including `[v^1_3, v^1_4]` in `fig3Bicomplex` ([`Multiplex.lean`](Papers/arxiv_2305_05860/Multiplex.lean)) reproduces all five cross-Betti vectors reported at `cross-hom.tex:253` in [`Fig3CrossBetti.lean`](Papers/arxiv_2305_05860/Fig3CrossBetti.lean).

---

### 11. `L∞` vs. `L¹` Intensity, Tabulated `ω_2` Rounding, and Truncated `√5` in Figure 3 Spectra (`hodge.tex:170–172, 316`, `tables/SI_harmonic-xcycles.tex:17`)

- **Source statement**: `hodge.tex:170–172` defines harmonic cross-hubness as the sum over incident cross-edges of the `L¹` cross-edge intensities `∑_{m=1}^3 |ω_m(v^1_i, v^2_j)|`, reports `2.6177` for `v^2_1` (and `1.4070` for `v^2_4` in `tables/SI_harmonic-xcycles.tex:17`, tabulating three vectors `ω_1, ω_2, ω_3`), and `hodge.tex:316` reports `2.2360` for the principal cross-hubness `√5` of `v^2_1`.
- **Note**: On the three tabulated rounded harmonic vectors `ω_1, ω_2, ω_3`, `ω_2` prints `-0.28721` at `[v^1_2; v^2_1]` alongside `-0.2872` at `[v^1_0; v^1_1], [v^1_1; v^2_1]`, leaving a `10⁻⁵` rounding residual (`(L^T_{0,0} ω_2)_0 = -1/100000 ≠ 0`). Furthermore, the sums of `L∞` (maximum-coordinate) intensities `max_{m ∈ {1,2,3}} |ω_m(v^1_i, v^2_j)|` equal `2.61761` (printed as `2.6177`) for `v^2_1` and `1.4070` for `v^2_4`, whereas the sums of `L¹` intensities equal `3.68601` and `1.5490`. Finally, `√5 = 2.236067977…` rounds to `2.2361` at four decimal places rather than `2.2360`.
- **Lean verification**:
  - Rounding residual witness and exact `L∞`/`L¹` harmonic hubness and exact `√5` principal hubness: `topCrossLaplacian_fig3HarmonicOmega_one_ne_zero`, `topCrossHubnessLInf_fig3HarmonicOmega_one`, `topCrossHubnessLInf_fig3HarmonicOmega_four`, `topCrossHubnessL1_fig3HarmonicOmega_one`, `topCrossHubnessL1_fig3HarmonicOmega_four`, and `topSimpleCrossHubness_fig3Bicomplex_five_one` in [`Fig3Hubs.lean`](Papers/arxiv_2305_05860/Fig3Hubs.lean).

## Source & Attribution

- **Title**: *Topology and spectral interconnectivities of higher-order multilayer networks*
- **Author(s)**: Elkaïoum M. Moutuou, Obaï B. K. Ali, Habib Benali
- **Copyright**: Copyright © 2023 Elkaïoum M. Moutuou, Obaï B. K. Ali, Habib Benali (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.05860 (`arXiv:2305.05860v2`); arXiv math.AT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

- **Axioms**: Every formalized mathematical theorem, proposition, lemma, corollary, and Figure 3 / Figure 6 calculation is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry` placeholders and zero external axioms.
- **Formalization boundaries**: Schematic Figure 1 and Table `SI_cross_Betti_table.tex` (`intro.tex:16`, `tables/SI_cross_Betti_table.tex`, whose underlying 30-node simplicial incidence list is omitted from the source) and the 450-airport empirical ATN dataset (`mplex.tex:44-55`, `SI_ATN_PCH.tex`, `SI_ATN_ranking.tex`, derived from external airline data) lie outside the source mathematical specifications; the abstract `CrossMulticomplex`, `crossBettiTable`, `diffusionBicomplex`, and tie-broken spectral persistence score (`topPersistenceScore`, `botPersistenceScore`) definitions are formalized in full.
- **Namespace**: All declarations are isolated inside `namespace Papers.arxiv_2305_05860` and exported via [`Papers/arxiv_2305_05860/`](Papers/arxiv_2305_05860/).
- **Canonical carriers**: Built directly over `AbstractSimplicialComplex` and `OrderedSimplicialChain` (`TauCeti.AlgebraicTopology.SimplicialComplex`), `SimpleGraph` and clique complexes (`Mathlib.Combinatorics.SimpleGraph`, `PaperLib.AlgebraicTopology.SimplicialComplex.CliqueComplex`), inner-product spaces and self-adjoint endomorphisms (`Mathlib.Analysis.InnerProductSpace`), and `HodgeLaplacian` (`TauCeti.Analysis.InnerProductSpace.HodgeLaplacian`, `PaperLib.AlgebraicTopology.SimplicialComplex.Hodge`).
- **Source notes**: Eleven statement, sign, index, caption, and numerical discrepancies in the compiled TeX of `arXiv:2305.05860v2` are documented with verified counterexamples and exact Lean calculations in `## Formalization Notes`.

## Module Overview

| Module | Paper Section / Appendix | Mathematical Content |
|:--- |:--- |:--- |
| [`Bicomplex.lean`](Papers/arxiv_2305_05860/Bicomplex.lean) | `csmc.tex` | Crossimplicial bicomplexes (`CrossBicomplex`), order isomorphism with `AbstractSimplicialComplex` on `V₁ ⊕ V₂`, transpose duality `swap`, intralayer complexes and cross-fibers, dimension and `n`-skeleta, two-layered networks, cross-clique bicomplexes, and crossimplicial multicomplexes (`CrossMulticomplex`). |
| [`CrossWeights.lean`](Papers/arxiv_2305_05860/CrossWeights.lean) | `csmc.tex`, `cross-hom.tex` | Positive weight functions, horizontal faces, top/bottom crossface maps, outer/inner crossimplex adjacencies, weighted `TO`/`TI`/`BO`/`BI` degrees, and unit-weight degree formulas (including the `(0, -1)` boundary case). |
| [`CrossChains.lean`](Papers/arxiv_2305_05860/CrossChains.lean) | `cross-hom.tex` | Cross-chain modules `C_{k,l}(X; R)`, top/bottom alternating cross-boundary operators `∂^(1)` and `∂^(2)`, `∂² = 0`, bisimplicial commutativity `∂^(2) ∘ ∂^(1) = ∂^(1) ∘ ∂^(2)`, chain equivalences with `TauCeti.OrderedSimplicialChain` on horizontal complexes, and explicit `(0, 0)`-boundary computations. |
| [`CrossHomology.lean`](Papers/arxiv_2305_05860/CrossHomology.lean) | `cross-hom.tex` | Top and bottom cross-homology `H^(1)_{k,l}(X)` and `H^(2)_{k,l}(X)`, swap duality, cross-Betti vectors `(β^(1)_{k,l}, β^(2)_{k,l})`, cross-Betti tables, and combinatorial formulas for `β_{0,-1}`, `β_{-1,0}`, `β_{1,-1}`, and `β_{-1,1}`. |
| [`CrossKitesCones.lean`](Papers/arxiv_2305_05860/CrossKitesCones.lean) | `SI_cones_kites.tex` (Thm. A.1) | Top and bottom kites, kite cross-chains, closed and open cones, fiber-reachability criteria, cone cycles, Theorem A.1 (`topCrossHomology_zero_zero_eq_span_cones`, `bettiTop_zero_zero_eq_sum_fiber`, and bottom duals), the `K_{1,3}` single-kite counterexample, and the multi-cone cycle counterexample. |
| [`CrossLaplacian.lean`](Papers/arxiv_2305_05860/CrossLaplacian.lean) | `hodge.tex` | Weighted `(k, l)`-cross-form Hilbert spaces `C^{k,l}(X, w)`, coboundaries `δ^(1)`, `δ^(2)` and weighted adjoints, outer/inner/total cross-Laplacians `L^T_{k,l}` and `L^B_{k,l}` built on `ContinuousLinearMap.hodgeLaplacian`, unitary equivalences with `AbstractSimplicialComplex.hodgeLaplacian`, and diagonal boundary operators `L^B_{k,-1}` and `L^T_{-1,l}`. |
| [`CrossLaplacianMatrix.lean`](Papers/arxiv_2305_05860/CrossLaplacianMatrix.lean) | `hodge.tex` (Eqs. 9–10), `SI_matrices.tex` (Eq. 17) | Elementary and orthonormal matrix representations of `L^{TO}`, `L^{TI}`, `L^T` and bottom duals, universal `∂² = 0` opposite-orientation lemma, Eq. (17) entrywise formulas (plus `(0, -1)` discrepancy), weighted symmetry, and unit-weight `(0, 0)`-cross-Laplacian formulas. |
| [`Multiplex.lean`](Papers/arxiv_2305_05860/Multiplex.lean) | `mplex.tex`, `cross-hom.tex` (Fig. 3), `tikz/SI_kites_cones.tex` (Fig. 6) | Multiplex networks, diffusion bicomplexes `X^{s→t}`, `(0, 0)`-cross-edge bijection with `E_s`, layer-order asymmetry, downward-closed generator constructors, and the concrete bicomplexes `fig3Bicomplex` (14 nodes) and `fig6Bicomplex` (12 nodes). |
| [`CrossHodgeIsom.lean`](Papers/arxiv_2305_05860/CrossHodgeIsom.lean) | `hodge.tex`, `SI_harmonic_cross_forms.tex` (Lem. B.1) | Harmonic cross-form subspaces `ker L^T_{k,l}` and `ker L^B_{k,l}`, three-way orthogonal Hodge decompositions, real cross-cohomology isomorphisms, Lemma B.1 (`H^(1)_{k,l}(X) ≃ₗ[ℝ] ker L^T_{k,l}` and bottom dual), weight-independent harmonic dimensions `dim ker L^s_{k,l} = β^(s)_{k,l}`, and kernel/semidefiniteness characterizations. |
| [`SpectralHubs.lean`](Papers/arxiv_2305_05860/SpectralHubs.lean) | `hodge.tex` (Eq. 11) | Symmetry and nonnegativity of cross-Laplacian eigenvalues, eigenvector coordinate relations (Eq. 11), spectral cross-hubs (SCHs), harmonic cross-hubs (HCHs) and cone characterization, `L¹`/`L∞` cross-edge intensities and hubness, principal cross-hubs (PCHs), and spectral persistence bars and scores. |
| [`Fig6Examples.lean`](Papers/arxiv_2305_05860/Fig6Examples.lean) | `tikz/SI_kites_cones.tex` (Fig. 6) | Explicit verification of every kite, sub-kite, closed cone, open cone, and the `(0, 0)`-cross-Betti vector `β_{0,0} = (3, 1)` on the 12-node Figure 6 bicomplex `fig6Bicomplex`. |
| [`Fig3CrossBetti.lean`](Papers/arxiv_2305_05860/Fig3CrossBetti.lean) | `cross-hom.tex` (Fig. 3) | Exact cross-Betti vectors of `fig3Bicomplex`: `(2, 3)` at `(0, -1)`, `(2, 1)` at `(-1, 0)`, `(1, 6)` at `(1, -1)`, `(5, 0)` at `(-1, 1)`, and `(3, 2)` at `(0, 0)`. |
| [`Fig3Spectra.lean`](Papers/arxiv_2305_05860/Fig3Spectra.lean) | `hodge.tex` (`L^T_{0,0}`, `L^B_{0,0}`, spectra) | Exact `9 × 9` matrices `L^T_{0,0}` and `L^B_{0,0}`, exact eigenvalues (`{0,1,2,3,5}` and `{0,1,2,4}`), max eigenvalues (`5`, `4`), and concrete `fig3Bicomplex` positive-definiteness counterexample (`hodge.tex:77`). |
| [`Fig3Hubs.lean`](Papers/arxiv_2305_05860/Fig3Hubs.lean) | `hodge.tex` (Figs. 3–4), `tables/SI_harmonic-xcycles.tex`, `tables/SI_principal_eigenvector.tex` | Harmonic cross-hubs (`{v^2_1, v^2_4}` and `{v^1_4, v^1_6}`), top `L∞`/`L¹` harmonic cross-hubness, bottom `L¹`/`L∞` harmonic cross-hubness (`v^1_6`: `2 > √2`), PCHs (`v^2_1` with `√5`, `v^1_6` with `2`), and spectral persistence counts `(4,2,1,1,0,0)` and `(3,2,1,1,1,0,0,0)`. |
