# On edge-girth-regular graphs: lower bounds and new families

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of István Porupsánszki, *On edge-girth-regular graphs: lower bounds and new families* (`arXiv:2305.17014`), verified entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorem axioms.

## Source & Attribution

- **Title**: *On edge-girth-regular graphs: lower bounds and new families*
- **Author(s)**: István Porupsánszki
- **Copyright**: Copyright © 2023 István Porupsánszki (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.17014 (`arXiv:2305.17014v1`); arXiv math.CO
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Overview

All definitions, constructions, lemmas, propositions, theorems, and corollaries in `main.tex` are formalized inside `namespace Papers.arxiv_2305_17014` on canonical `SimpleGraph`, `Configuration.ProjectivePlane`, `Configuration.IsGeneralizedQuadrangle`, `Projectivization`, `QuadraticMap`, and spectral graph theory carriers from `Mathlib` and `PaperLib`, and exported through `Papers/arxiv_2305_17014/`.

Notes on non-theorem remarks:
- **Remarks 1.4, 3.15, and 4.5** are qualitative asymptotic / comparative remarks on the order of magnitude of the lower bounds.
- **Remark 2.7 and Remark 2.9**: The simplified DFJR lower bounds $2(q^3 - 6q + 10)$ and $2(q^3 - 5q + 8)$ hold for $q \ge 5$ and $q \ge 4$, respectively; exact evaluations of the DFJR ceiling formula for smaller $q$ ($q \in \{2, 3, 4\}$ and $q = 3$) are also proved explicitly.
- **Remark 3.10**: The four-eigenvalue extremality converse is stated and proved for connected bipartite $\mathrm{egr}(n, k, 4, \lambda)$ graphs.
- **Remark 4.2**: Sharpness of Lemma 4.1 is proved explicitly for the Petersen graph (both as the Kneser graph $K(5, 2)$ and as the generalized Petersen graph $GP(5, 2)$); the Hoffman–Singleton graph sharpness mention is not instantiated separately.

## Module Map

| Module | Paper Section & Results |
|:--- |:--- |
| `Papers/arxiv_2305_17014/` | Public umbrella exporting all 14 modules below. |
| `Papers/arxiv_2305_17014/Defs.lean` | §1: Definition 1.1 (`IsEGR`, `IsBipartiteEGR`, `IsExtremalEGR`, `IsExtremalBipartiteEGR`, `extremalOrder`, `extremalBipartiteOrder`), Theorem 1.2 (Moore bound), vertex distance spheres. |
| `Papers/arxiv_2305_17014/LowerBounds.lean` | §1: Theorem 1.3 (DFJR lower bound, odd girth). |
| `Papers/arxiv_2305_17014/EdgeDistSpheres.lean` | §1: Edge distance spheres supporting even-girth bounds. |
| `Papers/arxiv_2305_17014/EvenLowerBounds.lean` | §1: Theorem 1.3 (DFJR lower bound, even girth and bipartite) and $K_{3,3}$ benchmark. |
| `Papers/arxiv_2305_17014/BiaffinePlanes.lean` | §2: Definition 2.1 (biaffine planes of Types 1 and 2), Theorem 2.2 (Araujo-Pardo–Leemans), Theorem 2.3 (Type 2 extremality), prime-power existence, and $q = 3$ benchmarks. |
| `Papers/arxiv_2305_17014/QuadrangleTypeOne.lean` | §2: Lemma 2.4, Theorem 2.5 (Type 1 deleted generalized quadrangle graphs), Remark 2.7 (DFJR lower bound and excess), and $W(2)$ witness. |
| `Papers/arxiv_2305_17014/SymplecticQuadrangle.lean` | §2: Symplectic generalized quadrangles $W(F)$ over finite fields (Corollary 2.6) and simultaneous ovoids and spreads in $W(2^r)$ (Remark 2.9). |
| `Papers/arxiv_2305_17014/QuadrangleOvoidSpread.lean` | §2: Corollary 2.6 (prime-power Type 1 existence), Theorem 2.8 (Kiss–Miklavič–Szőnyi ovoid–spread deletion), $W(2^r)$ and $W(4)$ witnesses, and Remark 2.9. |
| `Papers/arxiv_2305_17014/EllipticQuadrics.lean` | §2: Theorem 2.10 (pencil of $q + 1$ pairwise disjoint elliptic quadrics covering $\mathrm{PG}(3, q)$) and ovoid/tangent-plane properties. |
| `Papers/arxiv_2305_17014/TangentPlaneGraph.lean` | §2 & §3: Theorem 2.11 (bipartite tangent-plane $\mathrm{egr}$ graphs), Remark 2.12, Theorem 3.7 (extremality), and Corollary 3.9 (exact spectrum). |
| `Papers/arxiv_2305_17014/SpectralGirthFour.lean` | §3: Definition 3.1, Proposition 3.2, Theorem 3.3, Theorem 3.4, Theorem 3.5 (girth-$4$ spectral bounds), Corollary 3.6 ($K_{k, k}$ extremality), Theorem 3.8 (equality-case spectrum). |
| `Papers/arxiv_2305_17014/EvenGirthBounds.lean` | §3: Remark 3.10 (four-eigenvalue extremality), Definition 3.11, Proposition 3.12, Remark 3.13 (tree-walk polynomials $c(2s, k)$ and Catalan leading coefficients), Theorem 3.14 (even-girth spectral bounds). |
| `Papers/arxiv_2305_17014/OddGirthCycles.lean` | §4: Lemma 4.1 (upper bound on $(g + 1)$-cycles through a vertex) and Remark 4.2 (Petersen graph sharpness). |
| `Papers/arxiv_2305_17014/OddGirthBounds.lean` | §4: Proposition 4.3 (odd-girth spectral lower bound) and Corollary 4.4 (Petersen graph extremality as $\mathrm{egr}(10, 3, 5, 4)$). |

## Source Correspondence

- **Definition 1.1** (`main.tex:40-43`): `IsEGR`, `IsBipartiteEGR`, `IsExtremalEGR`, `IsExtremalBipartiteEGR`, `extremalOrder`, `extremalBipartiteOrder` (`Defs.lean`).
- **Theorem 1.2** (`main.tex:45-52`): `mooreOrderBound`, `mooreOrderBound_le_card`, `mooreOrderBound_real_le_card` (`Defs.lean`).
- **Theorem 1.3** (`main.tex:56-65`): `IsEGR.dfjr_odd_le_order`, `dfjr_odd_le_extremalOrder` (`LowerBounds.lean`); `IsEGR.dfjr_even_le_order`, `dfjr_even_real_ceil_le_extremalOrder`, `IsBipartiteEGR.dfjr_bipartite_le_order`, `dfjr_bipartite_real_ceil_le_extremalBipartiteOrder` (`EvenLowerBounds.lean`).
- **Definition 2.1** (`main.tex:72-74`): `BiaffinePoint`, `BiaffineLine`, `IsBiaffineType1`, `IsBiaffineType2`, `biaffineGraph` (`BiaffinePlanes.lean`).
- **Theorem 2.2** (`main.tex:76-78`): `isBipartiteEGR_biaffineGraph_type1`, `isExtremalBipartiteEGR_biaffineGraph_type1`, `isExtremalEGR_biaffineGraph_type1_of_odd`, `exists_extremalBipartiteEGR_biaffine_type1` (`BiaffinePlanes.lean`).
- **Theorem 2.3** (`main.tex:80-88`): `isBipartiteEGR_biaffineGraph_type2`, `isExtremalBipartiteEGR_biaffineGraph_type2`, `isExtremalEGR_biaffineGraph_type2_of_not_four_dvd`, `exists_extremalBipartiteEGR_biaffine_type2` (`BiaffinePlanes.lean`).
- **Lemma 2.4** (`main.tex:90-96`): `gqDeletedGraph`, `gqDeletedGraph_card`, `gqDeletedGraph_isRegularOfDegree`, `gqDeletedGraph_girth` (`QuadrangleTypeOne.lean`).
- **Theorem 2.5** (`main.tex:97-115`): `edgeCycleCount_gqDeletedGraph`, `isBipartiteEGR_gqDeletedGraph`, `exists_bipartiteEGR_of_generalizedQuadrangle`, `exists_egr_of_generalizedQuadrangle` (`QuadrangleTypeOne.lean`).
- **Corollary 2.6** (`main.tex:116-118`): `exists_generalizedQuadrangle_of_isPrimePow` (`SymplecticQuadrangle.lean`); `exists_bipartiteEGR_gq_type1_of_isPrimePow`, `exists_egr_gq_type1_of_isPrimePow` (`QuadrangleOvoidSpread.lean`).
- **Remark 2.7** (`main.tex:119-123`): `dfjr_bipartite_gq_type1_eq`, `gq_type1_excess_eq`, `dfjr_bipartite_gq_type1_small_eq`, `extremalBipartiteOrder_gq_type1_bounds` (`QuadrangleTypeOne.lean`).
- **Theorem 2.8** (`main.tex:124-126`): `gqOvoidSpreadGraph`, `isBipartiteEGR_gqOvoidSpreadGraph`, `exists_bipartiteEGR_of_ovoid_and_spread`, `exists_egr_of_ovoid_and_spread` (`QuadrangleOvoidSpread.lean`).
- **Remark 2.9** (`main.tex:127-131`): `exists_ovoid_and_spread_symplectic_two_pow` (`SymplecticQuadrangle.lean`); `exists_bipartiteEGR_ovoidSpread_two_pow`, `dfjr_bipartite_gq_ovoidSpread_eq`, `gq_ovoidSpread_excess_eq`, `dfjr_bipartite_gq_ovoidSpread_three_eq`, `extremalBipartiteOrder_gq_ovoidSpread_two_pow_bounds` (`QuadrangleOvoidSpread.lean`).
- **Theorem 2.10** (`main.tex:133-135`): `ellipticPencilQuadric`, `pairwise_disjoint_ellipticPencilQuadric`, `iUnion_ellipticPencilQuadric`, `ncard_ellipticPencilQuadric`, `no_three_collinear_ellipticPencilQuadric` (`EllipticQuadrics.lean`).
- **Theorem 2.11** (`main.tex:137-149`): `tangentPlaneGraph`, `isBipartiteEGR_tangentPlaneGraph`, `exists_bipartiteEGR_tangentPlane` (`TangentPlaneGraph.lean`).
- **Remark 2.12** (`main.tex:150-154`): `dfjr_bipartite_tangentPlane_eq`, `dfjr_bipartite_tangentPlane_le_extremalBipartiteOrder` (`TangentPlaneGraph.lean`).
- **Definition 3.1 & Proposition 3.2** (`main.tex:157-167`): `SimpleGraph.adjMatrix` (`Mathlib`), `sum_adjEigenvalues_zero`, `sum_adjEigenvalues_sq`, `sum_adjEigenvalues_pow_eq_closedWalkCount` (`SpectralGirthFour.lean`).
- **Theorem 3.3** (`main.tex:169-173`): `abs_smallestAdjEigenvalue_le_largestAdjEigenvalue`, `isBipartite_of_connected_of_neg_smallest_eq_largest`, `isBipartite_iff_spectrum_symm`, `isBipartite_iff_spectrumMultiset_neg` (`SpectralGirthFour.lean`).
- **Theorem 3.4** (`main.tex:174-177`): `largestAdjEigenvalue_eq_of_isRegularOfDegree`, `eigenspace_regular_const_on_component`, `eigenvalueMultiplicity_regular_eq_card_components`, `eigenvalueMultiplicity_regular_eq_one_of_connected` (`SpectralGirthFour.lean`).
- **Theorem 3.5** (`main.tex:179-205`): `IsEGR.order_ge_spectral_four`, `IsEGR.order_gt_spectral_four`, `extremalOrder_ge_spectral_four`, `IsBipartiteEGR.order_ge_bipartite_spectral_four`, `extremalBipartiteOrder_ge_spectral_four` (`SpectralGirthFour.lean`).
- **Corollary 3.6** (`main.tex:206-212`): `isBipartiteEGR_completeBipartiteGraph`, `isExtremalBipartiteEGR_completeBipartiteGraph`, `extremalBipartiteOrder_completeBipartiteGraph` (`SpectralGirthFour.lean`).
- **Theorem 3.7** (`main.tex:213-219`): `isExtremalBipartiteEGR_tangentPlaneGraph`, `exists_extremalBipartiteEGR_tangentPlane`, `extremalBipartiteOrder_tangentPlane` (`TangentPlaneGraph.lean`).
- **Theorem 3.8** (`main.tex:220-232`): `IsBipartiteEGR.adjEigenvalues_sq_eq_of_order_eq`, `IsBipartiteEGR.spectrumMultiset_of_order_eq` (`SpectralGirthFour.lean`).
- **Corollary 3.9** (`main.tex:233-236`): `spectrumMultiset_tangentPlaneGraph` (`TangentPlaneGraph.lean`).
- **Remark 3.10** (`main.tex:237-239`): `IsBipartiteEGR.order_eq_of_card_spectrum_le_four`, `IsBipartiteEGR.isExtremalBipartiteEGR_of_card_spectrum_eq_four` (`EvenGirthBounds.lean`).
- **Definition 3.11, Proposition 3.12 & Remark 3.13** (`main.tex:241-265`): `acyclicClosedWalkCount`, `treeWalkPoly`, `treeWalkCount`, `natDegree_treeWalkPoly_two_mul`, `leadingCoeff_treeWalkPoly_two_mul`, `catalan_mul_le_treeWalkCount_two_mul`, `treeWalkCount_two_mul_le_catalan_mul`, `IsEGR.acyclicClosedWalkCount_eq_treeWalkCount`, `treeWalkPoly_two`, `treeWalkPoly_four`, `treeWalkPoly_six`, `treeWalkPoly_eight` (`EvenGirthBounds.lean`).
- **Theorem 3.14** (`main.tex:267-297`): `IsEGR.order_ge_spectral_mod_four_zero`, `extremalOrder_ge_spectral_mod_four_zero`, `IsBipartiteEGR.order_ge_bipartite_spectral_mod_four_zero`, `extremalBipartiteOrder_ge_spectral_mod_four_zero`, `IsEGR.order_ge_spectral_mod_four_two`, `extremalOrder_ge_spectral_mod_four_two`, `IsBipartiteEGR.order_ge_bipartite_spectral_mod_four_two`, `extremalBipartiteOrder_ge_spectral_mod_four_two` (`EvenGirthBounds.lean`).
- **Lemma 4.1** (`main.tex:306-325`): `IsEGR.vertexCycleCount_succ_le_real`, `IsEGR.vertexCycleCount_succ_le_of_odd`, `IsEGR.two_mul_vertexCycleCount_succ_le_of_odd` (`OddGirthCycles.lean`).
- **Remark 4.2** (`main.tex:326-328`): `isEGR_kneser_five_two`, `isEGR_generalizedPetersen_five_two`, `vertexCycleCount_six_kneser_five_two_eq_bound`, `vertexCycleCount_six_generalizedPetersen_five_two_eq_bound` (`OddGirthCycles.lean`).
- **Proposition 4.3** (`main.tex:330-349`): `oddGirth_denom_pos`, `IsEGR.order_ge_spectral_odd`, `extremalOrder_ge_spectral_odd` (`OddGirthBounds.lean`).
- **Corollary 4.4** (`main.tex:350-357`): `spectral_odd_five_eq`, `IsEGR.order_ge_spectral_five`, `isExtremalEGR_kneser_five_two`, `isExtremalEGR_generalizedPetersen_five_two`, `extremalOrder_three_five_four` (`OddGirthBounds.lean`).

## Verification

Verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):
```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2305_17014'
lake exe axioms --module 'Papers.arxiv_2305_17014'
```
