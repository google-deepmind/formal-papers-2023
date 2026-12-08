# 3D Genome Reconstruction from Partially Phased Hi-C Data (`arXiv:2301.11764v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical model, identifiability theorems, optimization objectives,
symmetry-breaking clustering algorithm, and evaluation metrics from *3D genome reconstruction from
partially phased Hi-C data* (`arXiv:2301.11764v2`).

## Formalization Notes

- **Title**: *3D genome reconstruction from partially phased Hi-C data*
- **Authors**: Diego Cifuentes, Jan Draisma, Oskar Henriksson, Annachiara Korchmaros, Kaie Kubjas
- **Source Version**: `arXiv:2301.11764v2` (*Bulletin of Mathematical Biology* 86, 33 (2024), DOI: `10.1007/s11538-024-01263-7`)

None.

## Source & Attribution

- **Title**: *3D genome reconstruction from partially phased Hi-C data*
- **Author(s)**: Diego Cifuentes, Jan Draisma, Oskar Henriksson, Annachiara Korchmaros, Kaie Kubjas
- **Copyright**: Copyright © 2023 Diego Cifuentes, Jan Draisma, Oskar Henriksson, Annachiara Korchmaros, Kaie Kubjas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.11764 (`arXiv:2301.11764v2`); DOI: https://doi.org/10.1007/s11538-024-01263-7; Bulletin of Mathematical Biology 86, 33 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Open conjecture (`§3.2`, Conjecture 3.4)**: The seven-anchor unique identifiability conjecture
  at conversion exponent $\alpha = -2$ is formalized as the explicit proposition
  `Papers.arxiv_2301_11764.SevenAnchorUniqueIdentifiabilityConjecture`, accompanied by
  unconditional theorems establishing ground-truth inclusion
  (`sevenAnchor_groundTruth_subset`), cardinality two of the swapped ground-truth pair when
  $x^* \neq y^*$ (`sevenAnchor_groundTruth_ncard_eq_two`), generic finiteness of the seven-anchor
  solution set (`sevenAnchor_finite_identifiability`), and the conditional cardinality-two
  corollary (`sevenAnchor_ncard_eq_two_of_conjecture`).
- **Informal and computational remarks (`§3.2`, `§3.3`, `§4.2`)**: Informal prose remarks outside
  the paper's proved $\alpha < 0$ and $\alpha = -2$ theorems — specifically the prose sketch for
  extending six-anchor identifiability to $\alpha > 2$ (Remark 3.3) and numerical
  `HomotopyContinuation.jl` monodromy / BKK root-count observations ($> 1000$ orbits in Remark 3.7
  and $80$ / $1280$ paths in Section 4.2) — are non-theorem prose and numerical observations.
- **Experimental plots and runtime comparisons (`§5`, Appendix)**: All mathematical formulas,
  invariance properties, and preprocessing identities in Section 5 and the Appendix (uniform
  multiplicative noise model, Procrustes RMSD, homolog bipartite index, locus unambiguity quotient,
  and Patski read reassignment) are formalized in `EvaluationMetrics.lean`; numerical experiments,
  software benchmarks, and plotted figures in Section 5 and the Appendix are empirical
  illustrations rather than mathematical theorems.

## Module Map

All declarations reside inside `namespace Papers.arxiv_2301_11764` and are exported by
`Papers/arxiv_2301_11764/`:

1. `Papers/arxiv_2301_11764/ContactModel.lean` (`§2.1–§2.2`): Diploid bead indexing on
   `Fin (2 * n)`, locus partitions `IsLocusPartition U A`, contact count matrices `C^U`, `C^P`,
   `C^A`, the power-law relation $c^U_{i,j} = \gamma d_{i,j}^\alpha$, and Euclidean isometry,
   homolog-swap, and positive-scaling properties of `SatisfiesFullContactSystem`.
2. `Papers/arxiv_2301_11764/DistanceGeometry.lean` (`§3.1`): Gram and centered Gram matrices,
   Young–Householder double-centering identity $-\frac{1}{2} H D H$, positive semidefiniteness and
   $\mathrm{rank} \le 3$ bounds, sorted spectral classical multidimensional scaling
   (`cmdsReconstruction`), and unambiguous point-cloud recovery up to Euclidean rigid
   transformations (`forall_norm_sub_eq_iff_exists_isometryEquiv`).
3. `Papers/arxiv_2301_11764/PartiallyAmbiguousBranches.lean` (`§3.2`): Real and complex carriers
   for six- and seven-anchor partial contact systems, the complex branched cover `CoverRing`, and
   formal binomial power-series branches around the unit-cube configuration.
4. `Papers/arxiv_2301_11764/PartiallyAmbiguousCover.lean` (`§3.2`): Nonsingularity of the
   $6 \times 6$ unit-cube Jacobian across all $n^{12}$ root-of-unity branches via Archimedean
   dyadic $\ell_\infty$ contraction ($0 < 2^{(\alpha - 2)/2} < 1/2$), character-orthogonality
   injectivity, transcendence-basis elimination, generic complex fiber finiteness
   (`complex_partial_contact_fiber_finite`, Remark 3.2), and Galois norm descent.
5. `Papers/arxiv_2301_11764/PartiallyAmbiguousIdentifiability.lean` (`§3.2`): Generic finite
   identifiability on Zariski-open dense and Euclidean-open dense parameter sets in both the
   noiseless setting (`noiseless_finite_identifiability`, Theorem 3.1) and the noisy setting
   (`noisy_finite_identifiability`, Corollary 3.5) for all negative rational $\alpha < 0$ (both
   guarded and unguarded/totalized), non-vacuity witnesses, and the seven-anchor conjecture
   (`SevenAnchorUniqueIdentifiabilityConjecture`, Conjecture 3.4).
6. `Papers/arxiv_2301_11764/AmbiguousGaugeSlice.lean` (`§3.3`): `12`-locus diploid configurations
   `Config12`, the $\alpha = -2$ ambiguous contact map on the $66$ strict upper-triangular locus
   pairs, equivalence modulo full Euclidean isometries (`rigidSetoid12`) and proper rigid motions
   $SO(3, \mathbb{R}) \ltimes \mathbb{R}^3$ (`properRigidSetoid12`), and the $66$-dimensional
   linear gauge slice (`sliceEmbed`, `exists_rigidEquiv12_sliceEmbed`).
7. `Papers/arxiv_2301_11764/AmbiguousSliceJacobian.lean` (`§3.3`): Explicit non-coplanar integer
   `12`-locus configuration `witnessConfig12` and exact modulo-$71$ certification that its
   $66 \times 66$ cleared-denominator slice Jacobian has nonzero integer determinant
   (`det_clearedWitnessJacMatInt_ne_zero`).
8. `Papers/arxiv_2301_11764/AmbiguousIdentifiability.lean` (`§3.3`): Generic finite
   identifiability up to Euclidean and proper rigid motions from $66$ unphased $\alpha = -2$
   contact counts in both the noisy (`ambiguous_noisy_finite_identifiability`) and noiseless
   (`ambiguous_noiseless_finite_identifiability`) regimes (Theorem 3.6), non-vacuity on
   non-coplanar configurations, and the $\alpha = 2$ midpoint decomposition and infinite-orbit
   counterexample (`ambiguousPosTwo_infinite_orbits`,
   `witnessConfig12_ambiguousPosTwo_infinite_orbits`, Remark 3.8).
9. `Papers/arxiv_2301_11764/ReconstructionObjectives.lean` (`§4.1–§4.3`): ChromSDE objective
   (`chromSdeObjective`), real and complex cleared-denominator six-anchor polynomial systems
   (`SatisfiesClearedPolySystem`, `SatisfiesComplexClearedPolySystem`) with generic finiteness
   bridges from `§3.2`, approximately-real homotopy filtering and multi-system consensus
   dispersion minimization (`consensusDispersion`, `exists_consensusDispersion_minimizer`), and
   the global local-refinement objective (`localOptimizationObjective`).
10. `Papers/arxiv_2301_11764/ClusteringDecomposition.lean` (`§4.4`): Adjacent polymer squared
    distance objective (`clusteringObjective`), homolog-swap sign parameterization (`signedX`,
    `signedY`, `isHomologSwapAssignment_iff_exists_signVec`), inner-product edge weights
    `clusteringWeight`, and exact contiguous-chunk cost decomposition
    (`clusteringObjective_eq_sum_chunkCost`).
11. `Papers/arxiv_2301_11764/ClusteringOptimality.lean` (`§4.4`): Forward/backward linear-time
    sign recurrences (`optimalClusteringSigns`), unconditional chunk-wise and global optimality
    over all $2^{|A|}$ homolog-swap assignments (`le_chunkWeightSum_optimal`,
    `clusteringObjective_optimal_le`, Lemma 4.2), and an explicit `n = 6` three-regime witness
    (`witness6_strict_clustering_improvement`).
12. `Papers/arxiv_2301_11764/EvaluationMetrics.lean` (`§5.1, §5.2`, Appendix): Multiplicative
    uniform noise bounds (`multiplicativeNoisyContact`), scale-invariant Procrustes RMSD
    (`procrustesRmsd`), homolog separation `bipartiteIndex`, locus `unambiguityQuotient`, and
    contact-count conservation for Patski preprocessing (`reassignedCU`, `reassignedCP`,
    `reassignedCA`).
