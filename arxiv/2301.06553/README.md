# Realization of an Arbitrary Structure of Perfect Distinguishability of States in General Probability Theory

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Realization of an arbitrary structure of perfect distinguishability of states in general probability theory*
- **Author(s)**: Mihály Weiner
- **Copyright**: Copyright © 2023 Mihály Weiner (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.06553 (`arXiv:2301.06553v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification Status

This formalization covers all definitions, constructions, propositions, corollaries, and main realization theorems of Mihály Weiner's preprint `arXiv:2301.06553v1` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms.

### Overview of the Formalized Mathematics

1. **Affine Hyperplane and Simplex Projections (Section 2.1)**:
   - The unit-sum affine hyperplane $\mathbb{R}^n_1 = \{t \in \mathbb{R}^n \mid \sum_{i=1}^n t_i = 1\}$ (`unitSumHyperplane`, `unitSumAffineSubspace`) and the standard $n$-simplex $\Delta_n \subset \mathbb{R}^n_1$ (`simplexSet`), together with an explicit affine isomorphism `stdSimplexEquivSimplexSet` to Mathlib's `Convexity.StdSimplex ℝ ι`.
   - The orthogonal simplex projections `subsetSimplexProj` (onto any nonempty subset $H \subseteq \iota$) and `orthoSimplexProj` ($\pi_{n,m} : \mathbb{R}^n_1 \to \mathbb{R}^m_1$ for $m \le n$), proving that $\pi_{n,m}$ is affine, maps $\Delta_n$ onto $\Delta_m$ (`image_orthoSimplexProj_simplexSet`), and satisfies the Euclidean orthogonal projection characterization (`orthoSimplexProj_eq_iff_orthogonal`).

2. **General Probability Theory and Joint Perfect Distinguishability (Sections 2.2–2.3)**:
   - State spaces modeled as real convex spaces `X` (or convex subsets `S` of a real vector space via `ConvexSpace.subtype`) and $k$-outcome measurements modeled as affine maps $\Phi : X \to \Delta_k$ under the no-restriction principle.
   - A finite family of states $(s_j)_{j \in H}$ is *jointly perfectly distinguishable* (`IsJPD`, `SetIsJPD`) if there exist $k > 0$, an injection $\iota : H \hookrightarrow \mathrm{Fin}\,k$, and an affine map $\Phi : X \to \Delta_k$ with $(\Phi(s_j))_{\iota(j)} = 1$ for all $j \in H$.
   - Equivalence with $H$-outcome measurements `X → Δ_H` (`isJPD_iff_exists_affineMap_stdSimplex`, `isJPD_fin_iff`), coordinatewise affine maps on convex subsets (`setIsJPD_iff_exists_affine_fun`), downward closure under subset inclusion (`IsJPD.comp_injective`, `IsJPD.prefix_le`), and the theorem that the j.p.d. subsets of any finite collection of states form an independence system (`isIndepSystem_jpdSubsets`).

3. **Explicit State Space Construction and Realization Theorems (Section 3)**:
   - Given an independence system $\mathcal{A}$ on $[n]$ ($n > 1$) with minimally dependent subsets $\mathcal{O}_{\mathcal{A}}$ (`IsMinimallyDependent`, `minDependentSets`), perturbation points $q_H^{(j)} \in \mathbb{R}^n_1 \setminus \Delta_n$ (`perturbPoint`, with scale $\varepsilon = 1/(3n^2)$) are adjoined to the standard simplex vertices $s_1, \ldots, s_n$ (`basisVertex`) to form the compact convex state space $S = \mathrm{Conv}(\{s_j\} \cup \{q_H^{(j)} \mid H \in \mathcal{O}_{\mathcal{A}},\, j \in H\})$ (`stateSpace`).
   - **Proposition 1 (`not_isJPD_of_isMinimallyDependent`)**: Every affine map on $S$ extends uniquely to $\mathbb{R}^n_1$ (`affineMap_unitSumHyperplane_eq`), forcing any measurement attempting to distinguish $(s_j)_{j \in H}$ for $H \in \mathcal{O}_{\mathcal{A}}$ to assign a negative weight at some $q_H^{(j)}$.
   - **Proposition 2 (`isJPD_of_mem_indepSystem`)**: For any $H \in \mathcal{A}$, all four coordinate regimes of $\pi_H(q_K^{(j)})$ ($K \in \mathcal{O}_{\mathcal{A}}, j \in K$) are nonnegative, so $\pi_H(S) \subseteq \Delta_H$ and $(s_j)_{j \in H}$ is j.p.d. in $S$.
   - **Corollary & Main Realization Theorems**: $(s_j)_{j \in H}$ is j.p.d. in $S$ if and only if $H \in \mathcal{A}$ (`isJPD_iff_mem_indepSystem`), establishing that every independence system on `Fin n` (for `0 < n` via `exists_convexStateSpace_realizing_indepSystem`, and for all `n : ℕ` via `exists_convexSpace_realizing_indepSystem`) and on any nonempty finite type `ι` (`exists_convexStateSpace_realizing_fintype_indepSystem`) is realized by a compact convex state space.

## Section-to-Module Mapping

| Source Section / Result | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 2.1, Eq. (127)–(131): Hyperplane $\mathbb{R}^n_1$ and simplex $\Delta_n$ | `SimplexProjection.lean` | `unitSumHyperplane`, `unitSumAffineSubspace`, `simplexSet`, `stdSimplexEquivSimplexSet` |
| Section 2.1, Eq. (138): Orthogonal simplex projections $\pi_{n,m}$ and $\pi_H$ | `SimplexProjection.lean` | `subsetSimplexProj`, `stdSimplexSubsetProj`, `orthoSimplexProj`, `zeroPadEmbedding`, `image_orthoSimplexProj_simplexSet`, `orthoSimplexProj_eq_iff_orthogonal` |
| Sections 2.2–2.3: GPT measurements and j.p.d. families | `Distinguishability.lean` | `IsJPD`, `SetIsJPD`, `isJPD_iff_exists_affineMap_stdSimplex`, `isJPD_fin_iff`, `setIsJPD_iff_exists_affine_fun`, `IsJPD.comp_injective`, `IsJPD.prefix_le`, `not_isJPD_of_eq` |
| Sections 1 & 3: Independence systems and minimally dependent sets $\mathcal{O}_{\mathcal{A}}$ | `Distinguishability.lean` | `IsIndepSystem`, `isIndepSystem_jpdSubsets`, `IsMinimallyDependent`, `minDependentSets`, `two_le_card_of_isMinimallyDependent`, `exists_minDependent_subset_of_notMem` |
| Section 3, Eq. (185)–(201): Perturbation points $q_H^{(j)}$ and state space $S$ | `Construction.lean` | `basisVertex`, `indicatorVec`, `constructionEps`, `perturbPoint`, `perturbPoint_mem_unitSumHyperplane`, `perturbPoint_notMem_simplexSet`, `perturbPoint_notMem_lt_mem_erase`, `stateSpace`, `convex_stateSpace`, `isCompact_stateSpace` |
| Section 3, Proposition 1: Non-distinguishability of minimally dependent sets | `Construction.lean` | `affineMap_unitSumHyperplane_eq`, `not_isJPD_of_isMinimallyDependent` |
| Section 3, Proposition 2: Distinguishability of independent sets | `Realization.lean` | `subsetSimplexProj_perturbPoint_nonneg_of_mem`, `subsetSimplexProj_perturbPoint_pos_of_notMem_of_two_le`, `subsetSimplexProj_perturbPoint_pos_of_notMem_of_subset`, `subsetSimplexProj_perturbPoint_pos_of_notMem_of_not_subset`, `subsetSimplexProj_stateSpace_subset_simplexSet`, `isJPD_of_mem_indepSystem` |
| Section 3, Corollary & Abstract / Section 1 Main Theorems | `Realization.lean` | `isJPD_iff_mem_indepSystem`, `exists_convexStateSpace_realizing_indepSystem`, `exists_convexSpace_realizing_indepSystem`, `exists_convexStateSpace_realizing_fintype_indepSystem` |
| Section 1: Concrete 3-state separation examples | `Realization.lean` | `pairwiseIndepThree`, `setIsJPD_pair_pairwiseIndepThree`, `not_setIsJPD_univ_pairwiseIndepThree`, `edgeForbidIndepThree`, `setIsJPD_pair_edgeForbidIndepThree`, `not_setIsJPD_pair_edgeForbidIndepThree` |
| Umbrella Re-export | `Papers/arxiv_2301_06553/` | Re-exports `SimplexProjection`, `Distinguishability`, `Construction`, `Realization` |

## Verification

To build and verify the modules and axiom usage from the repository root:

```bash
lake build
lake exe axioms --module 'Papers.arxiv_2301_06553'
```
