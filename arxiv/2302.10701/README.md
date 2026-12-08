# Scalable Infomin Learning (`arXiv:2302.10701v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, theoretical results, and algorithmic update
trajectories from Yanzhi Chen, Weihao Sun, Yingzhen Li, and Adrian Weller, *"Scalable Infomin
Learning"* (`arXiv:2302.10701v1`). All theorems and proofs are verified under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Scalable Infomin Learning*
- **Author(s)**: Yanzhi Chen, Weihao Sun, Yingzhen Li, Adrian Weller
- **Copyright**: Copyright © 2023 Yanzhi Chen, Weihao Sun, Yingzhen Li, Adrian Weller (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.10701 (`arXiv:2302.10701v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalized Results

1. **Rényi Maximal Correlation & Sliced Rényi Correlation (`Papers/arxiv_2302_10701/Defs.lean`)**:
   - Formalizes Rényi's maximal correlation `renyiMaxCorr` ($\rho^*(Z, T)$, Eq. (9)) and sliced
     Rényi correlation `slicedRenyiCorr` ($SI(Z; T)$, Eq. (3)) over unit sphere directions
     `θ ∈ Metric.sphere 0 1`, `φ ∈ Metric.sphere 0 1` in `EuclideanSpace ℝ (Fin D)` and
     `EuclideanSpace ℝ (Fin d)` and square-integrable non-constant Borel test functions.
   - Proves `[0, 1]` range bounds, symmetry, data-processing monotonicity
     (`renyiMaxCorr_comp_left_le`), extremal correlation `1` under almost-sure functional
     agreement (`renyiMaxCorr_eq_one_of_ae_eq`), and vanishing under statistical independence.
   - Formalizes the infomin representation learning objective (`infominObjective`, Eq. (1)),
     sliced infomin objective (`sliceInfominObjective`, Eq. (3)), and discrete-time iterative
     trajectories for Adversarial Infomin Learning (`advInfominRun`, Algorithm 1) and Slice
     Infomin Learning (`sliceInfominRun`, Algorithm 2).
2. **Characterization of Independence via Sliced Rényi Correlation (`Papers/arxiv_2302_10701/SlicedIndependence.lean`)**:
   - Proves **Theorem 1** (`theorem_one_slicedRenyiCorr_eq_zero_iff_indepFun`): for
     `AEMeasurable` Euclidean random vectors `Z` and `T` on a probability space,
     `slicedRenyiCorr Z T μ = 0 ↔ Z ⟂ᵢ[μ] T`. The proof reduces zero sliced Pearson correlation
     to zero covariance on sinusoidal projections `cos(vᵀ Z), sin(wᵀ T)` and applies characteristic
     function product factorization (`ProbabilityTheory.indepFun_iff_charFun_prod`).
   - Derives `renyiMaxCorr_eq_zero_iff_indepFun` and downstream post-processing uninformativeness
     `indepFun_comp_of_slicedRenyiCorr_eq_zero` (`(F_pred ∘ Z) ⟂ᵢ[μ] T`).
3. **Polynomial Slice Features & Joint CCA Upper Bound (`Papers/arxiv_2302_10701/JointCCA.lean`)**:
   - Proves `abs_tanh_le_one` (`|Real.tanh x| ≤ 1`) and `memLp_jointPolyFeature_tanh`, verifying
     that all `K`-order polynomial features in `Real.tanh` belong to `L²(μ)` under any finite
     measure without moment assumptions on `Z` or `T`.
   - Constructs block-sparse weight injection `blockEmbedWeights` and proves **Theorem 2**
     (`empiricalPolySlicedRenyiCorr_le_jointSlicedRenyiCorr` and
     `theorem_two_joint_cca_upper_bound`): `jointSlicedRenyiCorr σ K Θ Φ Z T μ ≤ ε` implies
     `empiricalPolySlicedRenyiCorr σ K Θ Φ Z T μ ≤ ε`.
   - Proves the exact cross-covariance matrix bilinear expansion
     `covariance_jointPolyFeature_eq_dotProduct` underlying the analytic CCA eigendecomposition,
     as well as step recurrences for Algorithms 1 and 2 (`advInfominRun_succ`,
     `sliceInfominRun_succ`).
4. **Domain Witnesses (`Papers/arxiv_2302_10701/Witnesses.lean`)**:
   - Constructs non-degenerate two-dimensional Rademacher random vectors in
     `EuclideanSpace ℝ (Fin 2)` verifying joint hypothesis satisfiability, vanishing sliced
     correlation for independent vectors, unit sliced correlation for dependent vectors, and
     multi-slice dependence detection when a single coordinate projection has zero correlation.

*Boundary note*: Empirical benchmark tables and neural network training curves in Section 5 of
the preprint are experimental evaluations rather than mathematical theorems and are outside the
scope of this formalization.

## Module Map

- `Papers/arxiv_2302_10701/` — Top-level module exporting all paper declarations.
- `Papers/arxiv_2302_10701/Defs.lean` — Core correlation definitions, polynomial slice features,
  learning objectives, and algorithm trajectories.
- `Papers/arxiv_2302_10701/SlicedIndependence.lean` — Proof of Theorem 1 and post-processing
  independence corollaries.
- `Papers/arxiv_2302_10701/JointCCA.lean` — Proof of Theorem 2, `Real.tanh` `L²` guarantees,
  cross-covariance bilinear form, and algorithm recurrences.
- `Papers/arxiv_2302_10701/Witnesses.lean` — Concrete two-dimensional Rademacher random vector
  witnesses.
- `## Formalization Notes` — Statement discrepancy log (`None.`).
