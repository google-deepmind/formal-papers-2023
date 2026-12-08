# Deformations and Simultaneous Resolution of Determinantal Surfaces

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Brian Makonzi, *"Deformations and Simultaneous Resolution of Determinantal
Surfaces"* (`arXiv:2309.02982v2`, Q. J. Math. 2025, DOI `10.1093/qmath/haaf044`).

## Source & Attribution

- **Title**: *Deformations and Simultaneous Resolution of Determinantal Surfaces*
- **Author(s)**: Brian Makonzi
- **Copyright**: Copyright © 2025 Brian Makonzi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.02982 (`arXiv:2309.02982v2`); DOI: https://doi.org/10.1093/qmath/haaf044; Oxford University Press Mathematics (Q. J. Math.)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

All declarations in this formalization reside inside `namespace Papers.arxiv_2309_02982` and
are verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with
zero `sorry`s and zero additional axioms.

1. **Quiver Algebras, Deformation Space $\Delta$, and Invariant Theory (`§2`, `§3.3`, `§4.1–§4.2`)**:
   Defines the 3-arm star quiver $Q'$, its doubled quiver $Q$, the Ringel canonical algebra, the
   undeformed and deformed reconstruction algebras $\Lambda_{\boldsymbol{\gamma}}$, the deformation
   subspace $\Delta$ (`deltaSubspace`), the representation coordinate rings $\mathscr{R}$ and
   $k[\mathrm{Rep}(\Lambda_{\boldsymbol{\gamma}}, \delta)]$, emptiness of the representation
   locus off $\Delta$, and the vertex torus action $G = \prod_{q \in Q_0} k^\times$. Over any
   infinite field $k$ (and in weight zero over any commutative ring $k$), proves cycle generation
   and finite generation by $\mathscr{S}_1, \mathscr{S}_2, \mathscr{S}_3$, constructs the
   deformation base comorphism $\pi^* \colon k[\Delta] \to \mathscr{R}^G$, and proves exact
   weight-piece fiber base change above every $\boldsymbol{\gamma} \in \Delta$.
2. **GIT Moduli Spaces $\mathscr{M}_{\vartheta_0}$ and $\mathscr{M}_{\vartheta_0}(\Lambda_{\boldsymbol{\gamma}}, \delta)$ (`§3.2–§3.3`)**:
   Defines King's generic stability parameter $\vartheta_0$ and proves Wemyss's path-reachability
   criterion, constructs the GIT `Proj` moduli schemes `moduliRecon` and `moduliDeformed` and
   their standard open covers $\{V^k_{i,j}\}$, establishes the hypersurface presentation and
   smoothness of `moduliRecon`, and proves the 4-variable 2-relator presentation, smoothness of
   relative dimension $2$, Krull dimension $2$, and nonemptiness of `moduliDeformed`.
3. **Simultaneous Resolution Family (`§1.2`, `§4.3`)**:
   Constructs the universal relative chart isomorphism over $k[\Delta]$, proves flatness of
   $\pi \colon \mathrm{Spec}(k[\mathsf{w}, \mathsf{v}]/I_2(M)) \to \Delta$ and smoothness of
   relative dimension $2$ of $\varphi \colon \mathscr{M}_{\vartheta_0} \to \Delta$, identifies
   the scheme-theoretic fibers of $\pi$ and $\varphi$ above every $\boldsymbol{\gamma} \in \Delta$
   (and identifies the fiber of $\pi$ above $0 \in \Delta$ with the determinantal surface
   singularity $\mathrm{Spec}(R)$), and verifies joint non-vacuity of all hypotheses on
   $k = \mathbb{C}$ with arm lengths $p = (2, 2, 2)$.
4. **Determinantal Presentation (`§5.1`)**:
   Proves Proposition 5.1 (surjectivity of $\varphi$ onto $\mathscr{R}^G$ and vanishing of all
   $2 \times 2$ minors of matrix (5.A)) and proves Conjecture 5.2 in full:
   $\ker(\varphi) = I_2(M)$ (`phiBarToMathscrR_injective`), yielding the $k$-algebra isomorphism
   `phiBar_algEquiv_mathscrRWeightZero` over any commutative ring $k$ and
   `detQuotientRing_algEquiv_mathscrRG` onto $\mathscr{R}^G$ over any infinite field $k$.

*Indexing note*: In `DEFORMATIONS_AND_SIMULTANEOUS_RESOLUTION_OF_DETERMINANTAL_SURFACES.tex`
(§4.3 and §5.1), the generator list for $\mathsf{v}_{i,j}$ prints `1 < j ≤ p_i`, whereas the
adjacent formulas and matrix (5.A) use the full arm range `1 ≤ j ≤ p_i`. The formalization uses
the full arm arrow index type `StarArrow p` (`0 ≤ j < p_i` in 0-based indexing), matching the
formulas and matrix (5.A).

## Module Map

- [Papers/arxiv_2309_02982/](Papers/arxiv_2309_02982/): Umbrella module re-exporting all 11 modules below.
- [JacobianLemmas.lean](Papers/arxiv_2309_02982/JacobianLemmas.lean): Euler-type Jacobian identity, chart non-triviality, and general 1-relator / 2-relator Jacobian smoothness and Krull dimension 2 criteria.
- [QuiverAlgebras.lean](Papers/arxiv_2309_02982/QuiverAlgebras.lean): Star-shaped quiver $Q'$, doubled quiver $Q$, canonical and reconstruction algebras, deformed reconstruction algebras $\Lambda_{\boldsymbol{\gamma}}$, deformation subspace $\Delta$, representation coordinate rings, and vertex torus action.
- [InvariantRing.lean](Papers/arxiv_2309_02982/InvariantRing.lean): Torus character grading, invariant ring generation by cycles and $\mathscr{S}_1, \mathscr{S}_2, \mathscr{S}_3$, deformation base comorphism $\pi^*$, and weight-piece fiber base change.
- [DeterminantalQuotient.lean](Papers/arxiv_2309_02982/DeterminantalQuotient.lean): Determinantal quotient ring $k[\mathsf{w}, \mathsf{v}]/I_2(M)$, minor vanishing, unquotiented injectivity counterexample, injectivity of $\bar{\varphi}$ via a free $k[\mathsf{v}]$-basis, flatness over $k[\Delta]$, and central fiber isomorphism with $R$.
- [KingModuli.lean](Papers/arxiv_2309_02982/KingModuli.lean): Generic King stability $\vartheta_0$, path-reachability stability criterion, GIT `Proj` moduli schemes `moduliRecon` and `moduliDeformed`, and standard open chart covers.
- [ChartNormArrows.lean](Papers/arxiv_2309_02982/ChartNormArrows.lean): Normalized arrow coordinates and relations on the standard undeformed charts.
- [UndeformedCharts.lean](Papers/arxiv_2309_02982/UndeformedCharts.lean): Hypersurface coordinate ring presentations of the undeformed charts and smoothness of `moduliRecon`.
- [DeformedChartModels.lean](Papers/arxiv_2309_02982/DeformedChartModels.lean): Unified 4-variable 2-relator deformed chart model rings and forward quiver evaluation homomorphisms.
- [DeformedCharts.lean](Papers/arxiv_2309_02982/DeformedCharts.lean): 4-variable 2-relator presentation of the deformed charts, relative smoothness of dimension $2$, Krull dimension $2$, and nonemptiness of `moduliDeformed`.
- [UniversalDeformedCharts.lean](Papers/arxiv_2309_02982/UniversalDeformedCharts.lean): Universal relative chart isomorphism over $k[\Delta]$ and complex witness on $p = (2, 2, 2)$.
- [SimultaneousResolution.lean](Papers/arxiv_2309_02982/SimultaneousResolution.lean): Repaired quotient isomorphism onto $\mathscr{R}^G$, scheme-theoretic fiber pullbacks above $\Delta$, flatness of $\pi$, and smoothness of relative dimension $2$ for $\varphi$.

## Source Correspondence

Compiled source: `DEFORMATIONS_AND_SIMULTANEOUS_RESOLUTION_OF_DETERMINANTAL_SURFACES.tex` (`arXiv:2309.02982v2`).

| Source item | Lean declaration(s) in `Papers.arxiv_2309_02982` |
| :--- | :--- |
| §1.2 Determinantal surface $R$ | `detSurfaceMatrix`, `detSurfaceIdeal`, `detSurfaceRing`, `detQuotientRing_fiberAtZero_equiv_detSurfaceRing` |
| Theorem 1.1 | `thm_simRes_smoothOfRelativeDimension`, `thm_simRes_smooth`, `thm_simRes_flat_pi`, `thm_simRes_witness_two_two_two` |
| Definition 2.1 | `canonicalAlgebra`, `reconstructionAlgebra`, `reconRelatorSet` |
| §3.1 Representation variety & torus action | `mathscrR`, `TorusG`, `torusMathscrRHom`, `instMulSemiringActionMathscrR` |
| §3.2 Moduli $\mathscr{M}_{\vartheta_0}$ & opens $V^k_{i,j}$ | `kingWeight`, `moduliRecon`, `ChartIndex`, `chartOpenRecon` |
| Lemma 3.1 | `isKingStable_iff_exists_nonzero_path_from_top`, `lemma_cover_moduliRecon`, `exists_chartIndex_of_isKingStable` |
| Proposition 3.2 | `undeformedChartPoly`, `undeformedChartRing`, `prop_hypersurfaces_chartEquiv` |
| Corollary 3.3 | `hypersurfacePoly_smoothOfRelativeDimension`, `cor_moduliRecon_smoothOfRelativeDimension`, `cor_moduliRecon_smooth` |
| Definition 3.4 | `DeformParams`, `deformedReconIdeal`, `deformedReconstructionAlgebra` |
| Notation 3.5 | `deltaSubspace`, `DeltaCoordRing`, `deltaUniversalParams` |
| Lemma 3.6 | `lemma_delta_third_relation` |
| Remark 3.7 | `subsingleton_deformedRepCoordRing_of_notMem_deltaSubspace`, `not_exists_quiverRep_one_of_notMem_deltaSubspace` |
| Proposition 3.8 | `lemma_cover_moduliDeformed`, `deformedChartModelRing`, `prop_deformedChart_algEquiv` |
| Lemma 3.9 | `eulerProdPoly`, `jacobian_euler_identity` |
| Lemma 3.10 | `deformedRel1`, `deformedRel2`, `f2_quotient_nontrivial`, `deformedChart_quotient_nontrivial` |
| Corollary 3.11 | `cor_moduliDeformed_smoothOfRelativeDimension`, `cor_moduliDeformed_smooth`, `cor_moduliDeformed_topologicalKrullDim_eq_two`, `cor_moduliDeformed_nonempty` |
| Lemma 4.1 | `mathscrRWeightZero_eq_adjoin_cycles`, `lemma_cycles_generate_invariantRing` |
| Proposition 4.2 | `genSetS1`, `mathscrRWeightZero_eq_adjoin_S1`, `prop_invariantRing_generated_by_S1` |
| Lemma 4.3 | `genSetS2`, `genSetS3`, `lemma_adjoin_S3_eq_S2`, `lemma_adjoin_S2_eq_S1`, `mathscrRG_eq_adjoin_S3` |
| §4.3 Morphism $\pi \colon \mathscr{R}^G \to \Delta$ | `piComorphism`, `piToMathscrR`, `deltaToDetQuot`, `piSpec` |
| Remark 4.4 | `deformedRepWeightZero_algEquiv_quotient`, `isPullback_piSpec_fiber`, `isPullback_piSpec_fiber_mathscrRG`, `detSurfaceSpecIsoFiberAtZero`, `isPullback_piSpec_zero_detSurface`, `moduliRecon_fiber_isPullback` |
| Theorem 4.5 | `universalReconChart_algEquiv`, `smoothOfRelativeDimension_deltaToReconChartAway`, `thm_simRes_flat_pi`, `thm_simRes_smoothOfRelativeDimension`, `thm_simRes_smooth` |
| Proposition 5.1 (matrix (5.A)) | `detMatrix`, `phiToMathscrR`, `detMinorIdeal_le_ker_phiToMathscrR`, `prop_phiToMathscrR_range_eq_weightZero`, `prop_phiToMathscrR_range_eq_mathscrRG` |
| Conjecture 5.2 | `phiBarToMathscrR_injective`, `phiBar_algEquiv_mathscrRWeightZero`, `detQuotientRing_algEquiv_mathscrRG` |

## Formalization Notes

This section records formalization details for Brian Makonzi, *"Deformations and Simultaneous
Resolution of Determinantal Surfaces"* (`arXiv:2309.02982v2`, Q. J. Math. 2025, DOI
`10.1093/qmath/haaf044`) in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

### 1. Proof of Conjecture 5.2 (Section 5.1)

In Section 5.1 of `DEFORMATIONS_AND_SIMULTANEOUS_RESOLUTION_OF_DETERMINANTAL_SURFACES.tex`, the
paper defines the homomorphism from the free polynomial ring $\mathbb{C}[\mathsf{w}, \mathsf{v}]$
to the invariant ring $\mathscr{R}^G$:
$$\varphi \colon \mathbb{C}[\mathsf{w}, \mathsf{v}] \longrightarrow \mathscr{R}^G = \mathrm{Rep}(\mathbb{C}Q/I, \delta) /\!\!/ \mathrm{GL},$$
sending $\mathsf{w}_1 \mapsto D_1U_2 + I$, $\mathsf{w}_2 \mapsto D_2U_1 + I$,
$\mathsf{w}_3 \mapsto -D_2U_3 + I$, and $\mathsf{v}_{i,j} \mapsto d_{ij}u_{ij} + I$. Proposition 5.1
proves that $\varphi$ is surjective and sends all $2 \times 2$ minors of the $2 \times 3$ matrix
(5.A),
$$M = \begin{pmatrix} \mathsf{w}_2 & \mathsf{w}_3 & v_{2,1}\cdots v_{2,p_2} \\ v_{1,1}\cdots v_{1,p_1} & \mathsf{w}_3 + v_{3,1}\cdots v_{3,p_3} & \mathsf{w}_1 \end{pmatrix},$$
to zero. Conjecture 5.2 then asks that the kernel of $\varphi$ is given by the ideal $I_2(M)$
generated by the $2 \times 2$ minors of $M$.

We prove Conjecture 5.2 in full under standard Lean axioms across
`Papers/arxiv_2309_02982/DeterminantalQuotient.lean` and
`Papers/arxiv_2309_02982/SimultaneousResolution.lean`:

* `Papers.arxiv_2309_02982.phiBarToMathscrR_injective`: proves injectivity of
  `phiBarToMathscrR k p : detQuotientRing k p →ₐ[k] mathscrR k p` for any commutative ring `k`
  and `hp : ∀ i, 0 < p i`, by constructing an explicit free `k[v]`-module basis
  (`detBasis k p hp`) of `detQuotientRing k p` and testing linear independence via specialization
  into the localization $k[\mathsf{v}][z, z^{-1}, (1 - z)^{-1}]$.
* `Papers.arxiv_2309_02982.phiBar_algEquiv_mathscrRWeightZero`: constructs the explicit
  `k`-algebra isomorphism `detQuotientRing k p ≃ₐ[k] mathscrRWeightZero k p hp` over any
  commutative ring `k` with `∀ i, 0 < p i`, intertwining `deltaToDetQuot` and `piComorphism`
  (`phiBarToWeightZero_comp_deltaToDetQuot`).
* `Papers.arxiv_2309_02982.detQuotientRing_algEquiv_mathscrRG`: constructs the explicit
  `k`-algebra isomorphism `detQuotientRing k p ≃ₐ[k] mathscrRG k p` onto the torus invariant ring
  $\mathscr{R}^G$ over any infinite field `k` (including $k = \mathbb{C}$).

For completeness, `Papers.arxiv_2309_02982.outerMinor_ne_zero`,
`Papers.arxiv_2309_02982.not_injective_phiToMathscrR`, and
`Papers.arxiv_2309_02982.not_bijective_phiToMathscrR` also verify that the unquotiented map
`phiToMathscrR k p` has nontrivial kernel (containing the outer minor
$\mathsf{w}_2\mathsf{w}_1 - V_2 V_1$) over any nontrivial commutative ring `k`.

### 2. Intended-Domain Witness

Joint satisfiability of all standing and local hypotheses of the paper on the intended complex
domain $k = \mathbb{C}$ and $p = (2, 2, 2)$ is verified under standard Lean axioms by
`Papers.arxiv_2309_02982.thm_simRes_witness_two_two_two` (`SimultaneousResolution.lean`) and
`Papers.arxiv_2309_02982.deformedModuli_witness_two_two_two` (`UniversalDeformedCharts.lean`).

As noted in the paper (§1.2 and §5), Section 5 is logically independent of the simultaneous
resolution theorem (Theorem 4.5), and all results of Sections 1–5 are formalized in full.
