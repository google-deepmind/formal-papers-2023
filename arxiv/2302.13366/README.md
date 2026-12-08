# Formalization of `arXiv:2302.13366v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of S. M. Bakiev and A. A. Kon'kov, *"On the existence of solutions of the Dirichlet problem for $p$-Laplacian on Riemannian manifolds"* (`arXiv:2302.13366v1`).

## Formalization Notes

- **Proposition 1.1 domain-typo repair (`hasBoundaryTrace_iff_forall_isCompact_eqOnCompactTrace`)**: In `main.tex`, Proposition 1.1 states $u \in W_{p, loc}^1(\Omega)$ where $\Omega$ is unbound and condition (1.2) is defined on $M$. The formalization repairs this domain typo to $u \in W_{p, loc}^1(M)$ (`HasWeakMGradientLoc p u gu`) and generalizes $p > 1$ to $0 < p$.
- **Theorem 2.1 hypothesis generalization (`exists_isDirichletPLaplaceSolution_iff`)**: The formalization omits the unused `Oriented` and `CompleteSpace` assumptions from the paper's standing hypotheses while explicitly assuming `[T2Space M] [SecondCountableTopology M] [ConnectedSpace M]`, and similarly generalizes $p > 1$ to $1 \le p$ in Lemma 2.1 (`exists_poincare_subset_mean_le`) and Lemma 2.2 (`exists_poincare_mean_le`).

## Source & Attribution

- **Title**: *On the existence of solutions of the Dirichlet problem for $p$-Laplacian on Riemannian manifolds*
- **Author(s)**: S. M. Bakiev, A. A. Kon'kov
- **Copyright**: Copyright © 2023 S. M. Bakiev, A. A. Kon'kov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.13366 (`arXiv:2302.13366v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every numbered definition, proposition, capacity property, lemma, and theorem in `main.tex` (`arXiv:2302.13366v1`) is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on smooth Riemannian manifolds with boundary (`ChartedSpace (EuclideanHalfSpace (n + 1)) M`, `IsManifold (𝓡∂ (n + 1)) ∞ M`, `IsContMDiffRiemannianBundle`), using the canonical Riemannian volume `TauCeti.riemannianVolume (𝓡∂ (n + 1)) M`, manifold gradient `mgradient (𝓡∂ (n + 1))`, and `p`-Laplace vector operator `TauCeti.PDE.pLaplaceVec`.

Non-vacuity of the joint standing hypotheses and main theorem is verified explicitly on the compact flat Euclidean closed unit ball `TauCeti.Manifold.FlatClosedBall n`.

## Module Map

| Module | Paper Section / Results | Key Declarations (`namespace Papers.arxiv_2302_13366`) |
| --- | --- | --- |
| `Papers/arxiv-2302.13366/Defs.lean` | Section 1: Sobolev spaces, boundary traces (1.2), (1.4), PDE (1.1)–(1.3), Neumann space $\mathfrak{H}$ (1.5), relative capacity | `HasWeakMGradientLoc`, `MemW1pZeroRel`, `EqOnCompactTrace`, `HasBoundaryTrace`, `IsDirichletPLaplaceSolution`, `MemNeumannHarmonicSpace`, `compactRelCapacity`, `relCapacity`, `manifoldRelCapacity` |
| `Papers/arxiv-2302.13366/TraceAndCapacity.lean` | Section 1: Proposition 1.1 & Capacity Properties (a)–(c) | `hasBoundaryTrace_iff_forall_isCompact_eqOnCompactTrace`, `compactRelCapacity_mono`, `relCapacity_mono`, `manifoldRelCapacity_mono`, `compactRelCapacity_smul`, `relCapacity_smul`, `compactRelCapacity_add_rpow_inv_le`, `relCapacity_add_rpow_inv_le` |
| `Papers/arxiv-2302.13366/ChartDomains.lean` | Section 2: Chart half-ball unions, manifold exhaustions, pullback & gluing Poincaré lemmas | `IsChartHalfBall`, `IsChartHalfBallUnion`, `exists_exhaustion_isChartHalfBallUnion`, `exists_poincare_mean_le_of_isChartHalfBallUnion`, `exists_poincare_subset_mean_le_of_isChartHalfBallUnion` |
| `Papers/arxiv-2302.13366/Poincare.lean` | Section 2: Pre-compact Lipschitz domains, Lemma 2.2, Lemma 2.1, boundary Poincaré inequality | `IsPrecompactLipschitzDomain`, `isPrecompactLipschitzDomain_univ_of_compactSpace`, `exists_poincare_mean_le`, `exists_poincare_subset_mean_le`, `exists_poincare_zero_boundary_le` |
| `Papers/arxiv-2302.13366/Variational.lean` | Section 2: Mazur convex combinations, local-to-global `W_{p, loc}^1` completeness, variational principle | `exists_mazur_convex_combination_gradient_tendsto`, `exists_hasWeakMGradientLoc_of_cauchy_on_exhaustion`, `memNeumannHarmonicSpace_of_isMin_dirichlet`, `isWeakPLaplaceHarmonicInterior_of_isMin_dirichlet` |
| `Papers/arxiv-2302.13366/Necessity.lean` | Section 2: Theorem 2.1 (necessity, Cases 1 & 2) | `exists_memNeumannHarmonicSpace_manifoldRelCapacity_lt_top_of_isDirichletPLaplaceSolution` |
| `Papers/arxiv-2302.13366/Sufficiency.lean` | Section 2: Theorem 2.1 (sufficiency) | `exists_isDirichletPLaplaceSolution_of_memNeumannHarmonicSpace_manifoldRelCapacity_lt_top` |
| `Papers/arxiv-2302.13366/MainResult.lean` | Section 2: Theorem 2.1 & intended-domain witness | `exists_isDirichletPLaplaceSolution_iff`, `exists_isDirichletPLaplaceSolution_flatClosedBall` |
| `Papers/arxiv_2302_13366/` | Umbrella export | Re-exports all modules above |
