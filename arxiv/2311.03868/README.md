# Formalization of `arXiv:2311.03868` — *The matroid of a graphing*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`, `module` system) formalization of László Lovász,
*The matroid of a graphing* (`arXiv:2311.03868`), proved under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) using zero `megatheorem` axioms and zero
open-conjecture or conditional hypotheses.

## Formalization Notes

None. (See `## Formalization Notes`.)

## Source & Attribution

- **Title**: *The matroid of a graphing*
- **Author**: László Lovász (Alfréd Rényi Institute of Mathematics)
- **Copyright**: Copyright © 2023–2024 László Lovász (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2311.03868](https://arxiv.org/abs/2311.03868) (`arXiv:2311.03868v1`, staged source `main.tex`; published in *Journal of Combinatorial Theory, Series B*, 2024, DOI: [https://doi.org/10.1016/j.jctb.2024.08.001](https://doi.org/10.1016/j.jctb.2024.08.001))
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), canonical URL [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/), full legal code [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is licensed "as-is" without warranties or conditions of any kind, as set forth in Section 5 of CC BY 4.0 ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2311_03868/`, `Papers/arxiv_2311_03868/`, and `Papers/arxiv_2311_03868/README.md` constitute an AI-generated formalization adapted from the source paper by translating its definitions, theorems, examples, and proofs into machine-checked Lean 4. No endorsement by or affiliation with the original author or copyright holder is implied.

## Mathematical Scope

Every definition, lemma, theorem, corollary, and numbered example in the compiled LaTeX source
`main.tex` (`arXiv:2311.03868`) is formalized in Lean with standard
axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Reusable graphing infrastructure (`PaperLib.Combinatorics.Graphing`)**:
  - `PaperLib/Combinatorics/Graphing/Basic.lean`: bounded-degree Borel graphings
    (`SimpleGraph.Graphing`) on standard Borel spaces, vertex/set/edge degrees, unnormalized and
    normalized symmetric Borel edge measures (`unnormEdgeMeasure`, `edgeMeasure`), symmetric Borel
    edge sets (`IsBorelEdgeSet`), subgraphings (`subgraphing`) and edge-measure scaling, and uniform
    finite graphings (`Graphing.ofFiniteGraph`).
  - `PaperLib/Combinatorics/Graphing/MassTransport.lean`: measure preservation of Borel partial
    bijections, countable Borel partial-bijection decomposition of reachability, the Mass Transport
    Principle (`Graphing.massTransportPrinciple`), measurability of rooted closed `r`-ball
    isomorphism classes (`Graphing.measurableSet_ballClass_eq`), and Benjamini–Schramm local
    convergence (`SimpleGraph.LocallyConvergesTo`).
- **Paper formalization (`Papers/arxiv_2311_03868/`)**:
  - **Section 2.1 (`BorelPartitions.lean`)**: Borel partitions (`Papers.arxiv_2311_03868.IsBorelPartition`), join and
    countable-meet closure (`LEM:JOIN-B`), Borel measurability of intersection cardinalities
    $|P \cap A| = k$ for $k \in \mathbb{N} \cup \{\infty\}$ (`LEM:FIN-PART`), and Borel
    finite-class representatives (`LEM:REPRESENTATIVE`).
  - **Section 2.2 (`Rerandomization.lean`)**: re-randomization measures and Markov kernels
    (`Papers.arxiv_2311_03868.rerandMeasure`, `Papers.arxiv_2311_03868.rerandKernel`), the re-randomizing property
    (`Papers.arxiv_2311_03868.HasRerandomizingProperty`), zero-mean integration (`LEM:RRAND-INT`), the Lebesgue
    counterexample on $[0, 1]$ (`EXA:NOT-RERAND`), finite-class refinement closure
    (`LEM:REFINE-RESAMPLE`), and join closure (`LEM:LOR-RESAMPLE`).
  - **Section 3 (`PartitionSupermod.lean`)**: the functional
    $\psi(\mathcal{P}) = \int_J |\mathcal{P}_x|^{-1}\,d\pi(x)$ (`Papers.arxiv_2311_03868.psi`), its finite uniform
    evaluation (`EQ:FIN-P`), finite partition quotient supermodularity, and general supermodularity
    $\psi(\mathcal{R}) + \psi(\mathcal{P} \lor \mathcal{Q}) \ge \psi(\mathcal{P}) + \psi(\mathcal{Q})$
    (`LEM:PSI-SUPERMOD`).
  - **Sections 4.1–4.2 (`CycleMatroid.lean`)**: Borel-partition and re-randomizing properties of
    connected components of a graphing (`LEM:RESAMPLE`), the cycle matroid rank function
    $\rho_{\mathbf{G}}(X) = 1 - \psi(\mathcal{P}^X)$ (`Papers.arxiv_2311_03868.matroidRank`), linear
    edge-measure bounds $\frac{\overline{d}}{1 + D}\eta(X) \le \rho(X) \le \overline{d}\eta(X)$
    (`LEM:RHO-ETA`), and monotonicity, submodularity, strong boundedness, continuity from above, and
    $\eta$-absolute continuity of $\rho_{\mathbf{G}}$ (`COR:PSI-SUPERMOD`).
  - **Section 4.3 (`SpanningForests.lean`, `BernoulliTree.lean`)**: automatic countable additivity
    of minorizing charges (`Papers.arxiv_2311_03868.IsMinorizingCharge.hasSum_iUnion`), hyperfinite graphings
    (`Papers.arxiv_2311_03868.IsHyperfinite`), linearity $\rho(U) = (\overline{d}/2)\eta(U)$ on hyperfinite acyclic
    graphings (`LEM:FORESTS`), extremal minorizing measures induced by hyperfinite spanning
    subforests (`COR:FORESTS`), and an explicit construction under standard Lean axioms of the
    $D$-regular Bernoulli tree graphing over $(\mathbb{Z}/2\mathbb{Z})^{*D}$ decomposed into $D$
    Borel matchings, proving non-additivity $\rho(U) + \rho(W) \ge 2 - 2/r > 1 = \rho(U \cup W)$ and
    non-hyperfiniteness for $D = 2r - 1$, $r \ge 3$ (`EXA:TREE-NONADD`).
  - **Section 4.4 (`LocalEstimation.lean`)**: total rank $\overline{\rho}(\mathbf{G})$
    (`Papers.arxiv_2311_03868.totalRank`, `Papers.arxiv_2311_03868.finiteTotalRank`), local estimability from independent
    random rooted $r$-balls (`Papers.arxiv_2311_03868.isLocallyEstimable_totalRank`, `THM:LOC-EST` (a)), and
    convergence $\overline{\rho}(G_n) \to \overline{\rho}(\mathbf{G})$ under Benjamini–Schramm local
    convergence (`Papers.arxiv_2311_03868.tendsto_finiteTotalRank_of_locallyConvergesTo`, `THM:LOC-EST` (b)).

## Section-to-Module Mapping

| Paper Section & Item (`main.tex`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Sec. 2.1, Lemma 2.1 (`LEM:JOIN-B`, `EQ:PPQQB`) | `Papers/arxiv_2311_03868/BorelPartitions.lean` | `Papers.arxiv_2311_03868.IsBorelPartition`, `Papers.arxiv_2311_03868.isBorelPartition_sup`, `Papers.arxiv_2311_03868.saturation_inf_eq_iUnion`, `Papers.arxiv_2311_03868.isBorelPartition_inf_of_countable` |
| Sec. 2.1, Lemma 2.2 (`LEM:FIN-PART`) | `Papers/arxiv_2311_03868/BorelPartitions.lean` | `Papers.arxiv_2311_03868.measurableSet_encard_inter_ge`, `Papers.arxiv_2311_03868.measurableSet_encard_inter_eq`, `Papers.arxiv_2311_03868.IsBorelPartition.measurable_encard_equivClass`, `Papers.arxiv_2311_03868.IsBorelPartition.measurableSet_finiteClassUnion` |
| Sec. 2.1, Lemma 2.3 (`LEM:REPRESENTATIVE`) | `Papers/arxiv_2311_03868/BorelPartitions.lean` | `Papers.arxiv_2311_03868.IsFiniteClassRep`, `Papers.arxiv_2311_03868.IsBorelPartition.exists_isFiniteClassRep` |
| Sec. 2.2, Lemma 2.4 (`LEM:RRAND-INT`) | `Papers/arxiv_2311_03868/Rerandomization.lean` | `Papers.arxiv_2311_03868.rerandMeasure`, `Papers.arxiv_2311_03868.rerandKernel`, `Papers.arxiv_2311_03868.HasRerandomizingProperty`, `Papers.arxiv_2311_03868.integral_eq_zero_of_hasRerandomizingProperty` |
| Sec. 2.2, Example 2.5 (`EXA:NOT-RERAND`) | `Papers/arxiv_2311_03868/Rerandomization.lean` | `Papers.arxiv_2311_03868.unitIntervalProbMeasure`, `Papers.arxiv_2311_03868.unitIntervalPairPartition`, `Papers.arxiv_2311_03868.not_hasRerandomizingProperty_unitIntervalPairPartition` |
| Sec. 2.2, Lemma 2.6 (`LEM:REFINE-RESAMPLE`) | `Papers/arxiv_2311_03868/Rerandomization.lean` | `Papers.arxiv_2311_03868.hasRerandomizingProperty_of_split_finite` |
| Sec. 2.2, Lemma 2.7 (`LEM:LOR-RESAMPLE`) | `Papers/arxiv_2311_03868/Rerandomization.lean` | `Papers.arxiv_2311_03868.hasRerandomizingProperty_sup` |
| Sec. 3, Eqs. (`EQ:PSI`, `EQ:FIN-P`) & Lemma 3.1 (`LEM:PSI-SUPERMOD`, `EQ:MAIN-SUPER`) | `Papers/arxiv_2311_03868/PartitionSupermod.lean` | `Papers.arxiv_2311_03868.invClassCard`, `Papers.arxiv_2311_03868.psi`, `Papers.arxiv_2311_03868.psi_finite_uniform`, `Papers.arxiv_2311_03868.fin_card_quotient_supermod`, `Papers.arxiv_2311_03868.psi_supermod` |
| Sec. 4.1, Graphing basics (`EQ:AB-BA`, `EQ:ETA-PI2`, `EQ:EDGE-SUB`) | `PaperLib/Combinatorics/Graphing/Basic.lean`, `Papers/arxiv_2311_03868/CycleMatroid.lean` | `SimpleGraph.Graphing`, `SimpleGraph.Graphing.averageDegree`, `SimpleGraph.Graphing.edgeMeasure`, `SimpleGraph.Graphing.subgraphing`, `Papers.arxiv_2311_03868.edgeMeasure_subgraphing_eq_div_averageDegree` |
| Sec. 4.2, Lemma 4.1 (`LEM:RESAMPLE`) | `Papers/arxiv_2311_03868/CycleMatroid.lean`, `Papers/arxiv_2311_03868/LocalEstimation.lean` | `Papers.arxiv_2311_03868.isBorelPartition_reachableSetoid`, `Papers.arxiv_2311_03868.hasRerandomizingProperty_reachableSetoid`, `Papers.arxiv_2311_03868.isBorelPartition_and_hasRerandomizingProperty_reachableSetoid` |
| Sec. 4.2, Rank & Lemma 4.2 (`EQ:RHO-EXPECT`, `EQ:PSI-GRAPHING`, `LEM:RHO-ETA`) | `Papers/arxiv_2311_03868/CycleMatroid.lean` | `Papers.arxiv_2311_03868.matroidRank`, `Papers.arxiv_2311_03868.subgraphing_matroidRank_eq`, `Papers.arxiv_2311_03868.matroidRank_bounds`, `Papers.arxiv_2311_03868.matroidRank_bounds_of_symm` |
| Sec. 4.2, Theorem 4.3 (`COR:PSI-SUPERMOD`, `EQ:GR-SUPER`) | `Papers/arxiv_2311_03868/CycleMatroid.lean` | `Papers.arxiv_2311_03868.psi_compPartition_supermod`, `Papers.arxiv_2311_03868.matroidRank_mono`, `Papers.arxiv_2311_03868.matroidRank_submod`, `Papers.arxiv_2311_03868.isStronglyBounded_matroidRank`, `Papers.arxiv_2311_03868.isContinuousFromAbove_matroidRank`, `Papers.arxiv_2311_03868.isAbsolutelyContinuousEdge_matroidRank`, `Papers.arxiv_2311_03868.matroidRank_properties` |
| Sec. 4.3, Minorizing charges & Lemma 4.4 (`LEM:FORESTS`) | `Papers/arxiv_2311_03868/SpanningForests.lean` | `Papers.arxiv_2311_03868.IsMinorizingCharge`, `Papers.arxiv_2311_03868.IsMinorizingCharge.hasSum_iUnion`, `Papers.arxiv_2311_03868.IsHyperfinite`, `Papers.arxiv_2311_03868.matroidRank_eq_half_averageDegree_mul_edgeMeasure`, `Papers.arxiv_2311_03868.totalRank_eq_half_averageDegree` |
| Sec. 4.3, Corollary 4.5 (`COR:FORESTS`) | `Papers/arxiv_2311_03868/SpanningForests.lean` | `Papers.arxiv_2311_03868.IsSpanningSubforest`, `Papers.arxiv_2311_03868.forestMinorizingMeasure`, `Papers.arxiv_2311_03868.forestMinorizingMeasure_le_and_eq_totalRank` |
| Sec. 4.3, Example 4.6 (`EXA:TREE-NONADD`) | `Papers/arxiv_2311_03868/BernoulliTree.lean`, `Papers/arxiv_2311_03868/SpanningForests.lean` | `Papers.arxiv_2311_03868.bernoulliTreeGraphing`, `Papers.arxiv_2311_03868.bernoulliTreeMatching`, `Papers.arxiv_2311_03868.not_isHyperfinite_bernoulliTreeGraphing`, `Papers.arxiv_2311_03868.bernoulliTreeGraphing_nonadditive_of_three_le` |
| Sec. 4.4, Theorem 4.7 (`EQ:RK-DEF`, `EQ:RANK-EST`, `THM:LOC-EST`, `REM:GRAPHING`) | `Papers/arxiv_2311_03868/LocalEstimation.lean` | `Papers.arxiv_2311_03868.totalRank`, `Papers.arxiv_2311_03868.finiteTotalRank`, `Papers.arxiv_2311_03868.IsLocallyEstimable`, `Papers.arxiv_2311_03868.isLocallyEstimable_totalRank`, `Papers.arxiv_2311_03868.tendsto_finiteTotalRank_of_locallyConvergesTo` |
