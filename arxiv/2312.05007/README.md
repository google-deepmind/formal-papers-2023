# Invariant Idempotent *-Measures

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Invariant idempotent $\ast$-measures* (`arXiv:2312.05007`).

## Formalization Notes

Source: Nataliya Mazurenko, Khrystyna Sukhorukova, and Mykhailo Zarichnyi,
*Invariant idempotent $\ast$-measures*, [`arXiv:2312.05007`](https://arxiv.org/abs/2312.05007)
(2023-12-08; staged TeX source in main.tex).

None.

## Source & Attribution

- **Title**: *Invariant idempotent $\ast$-measures*
- **Authors / Creators**: Nataliya Mazurenko, Khrystyna Sukhorukova, Mykhailo Zarichnyi
- **Copyright**: Copyright © 2023 Nataliya Mazurenko, Khrystyna Sukhorukova, and Mykhailo Zarichnyi (retained under the source license).
- **Source**: [`arXiv:2312.05007v1`](https://arxiv.org/abs/2312.05007) (dated `2023-12-08`, category `math.DS`; staged source in main.tex).
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — canonical URL: https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode.
- **Disclaimer of warranties**: Per Section 5 of CC BY 4.0, the source work and this adaptation are provided as-is without warranties of any kind.
- **Modification notice**: The Lean 4 formalization modules and accompanying documentation (`README.md`) are an AI-generated adaptation derived from the preprint cited above.
- **Non-endorsement**: This formalization does not imply endorsement by the original authors or by arXiv.

## Scope

This formalization covers every formalizable definition, lemma, and theorem in **Section 2 (`Preliminaries`)** and **Section 3 (`Iterated Function Systems`)** of `arXiv:2312.05007`, together with concrete non-degenerate invariant $\ast$-measure and attractor witnesses on `[0, 1]` for the product, Łukasiewicz, and Gödel continuous triangular norms (addressing the Section 4 question of finding examples beyond the product t-norm). Section 1 (introduction) and Section 4 remarks on infinite iterated function systems are narrative prose.

All results are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), without additional axioms or conditional hypotheses. The standard tacit assumption that the compact metric space $X$ is nonempty (`[Nonempty X]`) is stated explicitly in the existence and uniqueness theorems (`M^*(\emptyset) = \bar{M}(\emptyset) = \emptyset$).

## Modules

- Package modules: [Papers/arxiv_2312_05007/](Papers/arxiv_2312_05007/) (`Papers.arxiv_2312_05007`)
- Section 2 formalization: [Preliminaries.lean](Papers/arxiv_2312_05007/Preliminaries.lean) (`Papers.arxiv_2312_05007.Preliminaries`)
- Section 3 formalization & `[0, 1]` Cantor IFS witnesses: [InvariantMeasures.lean](Papers/arxiv_2312_05007/InvariantMeasures.lean) (`Papers.arxiv_2312_05007.InvariantMeasures`)
- Formalization notes: `## Formalization Notes` (`None.`)

Reusable supporting library modules imported by this formalization:
- `PaperLib.Order.Lattice.TriangularNormDuality` (continuous t-norms on `[0, 1]` and `product` / `lukasiewicz` / `godel` instances)
- `PaperLib.Topology.Hyperspace.Vietoris` (Vietoris topology basis on `TopologicalSpace.NonemptyCompacts`)
- `PaperLib.MeasureTheory.StarMeasure` (`Basic`, `SaturatedHyperspace`, `Representation`: $M^\ast(X)$, $\bar{M}(X)$, projection bound, and Sukhorukova's functorial isomorphism $\bar{M} \cong M^\ast$)
- `PaperLib.Dynamics.IteratedFunctionSystem.Hutchinson` (hyperbolic IFS compact attractors)

## Source-to-Declaration Mapping

| Source section / statement (`main.tex`) | Lean declaration(s) | Module |
|:--- |:--- |:--- |
| §2.1 T-norms and idempotent $\ast$-measures $M^\ast(X)$ (ll. 132–143) | `TNorm`, `TNorm.smulCMap`, `MeasureTheory.IsIdempotentStarMeasure`, `MeasureTheory.IdempotentStarMeasure` | `Preliminaries` |
| §2.1 Weak* basic open neighborhoods & basis (ll. 147–150) | `MeasureTheory.weakStarBasicOpen_eq`, `MeasureTheory.weakStarBasicOpen_eq_dist`, `MeasureTheory.weakStarBasicOpen_isBasis`, `MeasureTheory.weakStarBasicOpen_isBasis_pos` | `Preliminaries` |
| §2.1 Compact Hausdorffness & covariant functor $M^\ast$ (ll. 153–161) | `MeasureTheory.starMeasure_compactHausdorff`, `MeasureTheory.starMeasure_map_functorial` | `Preliminaries` |
| §2.2 Vietoris basis & Hausdorff metric on $\exp X$ (ll. 163–170) | `Metric.nonemptyCompacts_vietorisBasic_eq`, `Metric.nonemptyCompacts_vietorisBasic_isBasis`, `Metric.nonemptyCompacts_metricTopology_eq_vietoris`, `Metric.nonemptyCompacts_dist_eq`, `Metric.nonemptyCompacts_hausdorffDist_eq` | `Preliminaries` |
| **Lemma 2.1** (`\label{prod}`, ll. 172–175) | `Metric.hausdorffDist_le_diam_of_image_snd_eq`, `Metric.dist_le_diam_of_image_snd_eq` (+ `Metric.hausdorffDist_unitInterval_pair_witness`, `Metric.not_hausdorffDist_le_diam_of_image_snd_ne`) | `Preliminaries` |
| §2.2 Hyperspace pushforward $\exp f$ (l. 185) | `MeasureTheory.nonemptyCompacts_map_functorial` | `Preliminaries` |
| §2.2 Saturated hyperspace $\bar{M}(X)$ & functor $\bar{M}$ (ll. 192–204) | `MeasureTheory.saturatedHyperspace_axioms_iff`, `MeasureTheory.saturatedHyperspace_map_functorial` | `Preliminaries` |
| §2.2 Functorial isomorphism $\bar{M} \cong M^\ast$ & scaling $r \bar{\ast} A$ (ll. 206–209) | `MeasureTheory.starMeasure_iso_saturatedHyperspace`, `MeasureTheory.smulTNorm_eq`, `MeasureTheory.smulTNorm_zero_mem_and_saturated` | `Preliminaries` |
| §3 Contractions & finite common contraction constant (l. 216) | `MeasureTheory.IsContraction`, `MeasureTheory.isContraction_iff_exists_contractingWith`, `MeasureTheory.exists_common_contraction_const`, `MeasureTheory.isHyperbolicIFS_of_isContraction` | `InvariantMeasures` |
| §3 IFS operators $\Psi : \bar{M}(X) \to \bar{M}(X)$ & $\Psi^\ast : M^\ast(X) \to M^\ast(X)$ (ll. 224–232) | `MeasureTheory.ifsPsi`, `MeasureTheory.continuous_ifsPsi`, `MeasureTheory.ifsPsiMeasure`, `MeasureTheory.toIdempotentStarMeasure_ifsPsi`, `MeasureTheory.toSaturatedHyperspace_ifsPsiMeasure` | `InvariantMeasures` |
| **Lemma 3.1** (`\label{subset}`, ll. 235–242) | `MeasureTheory.saturatedOfSubset`, `MeasureTheory.ifsPsi_saturatedOfSubset_le`, `MeasureTheory.exists_ifsPsi_subset_of_fintype`, `MeasureTheory.exists_ifsPsi_subset` | `InvariantMeasures` |
| **Theorem 3.2** Existence, word expansion, Hausdorff contraction & uniqueness on $\bar{M}(X)$ and $M^\ast(X)$ (ll. 247–266) | `MeasureTheory.iInterIterateIfsPsi`, `MeasureTheory.ifsPsi_iInterIterateIfsPsi`, `MeasureTheory.iterate_ifsPsi_eq`, `MeasureTheory.hausdorffDist_iterate_ifsPsi_le`, `MeasureTheory.existsUnique_invariant_saturatedHyperspace_of_fintype`, `MeasureTheory.existsUnique_invariant_saturatedHyperspace`, `MeasureTheory.tendsto_iterate_ifsPsi_invariant`, `MeasureTheory.existsUnique_invariant_idempotentStarMeasure_of_fintype`, `MeasureTheory.existsUnique_invariant_idempotentStarMeasure`, `MeasureTheory.tendsto_iterate_ifsPsiMeasure_invariant` | `InvariantMeasures` |
| §4 Concrete invariant $\ast$-measure witnesses (l. 272) | `MeasureTheory.cantorIFS`, `MeasureTheory.cantorWeights`, `MeasureTheory.cantorIFS_attractor_nondegenerate`, `MeasureTheory.cantorIFS_invariant_witnesses`, `MeasureTheory.cantorIFS_measure_nondegenerate` | `InvariantMeasures` |
