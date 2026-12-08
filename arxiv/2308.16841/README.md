# The degrees of the orientation-preserving automorphism groups of toroidal maps and hypermaps (`arXiv:2308.16841`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of *The degrees of the orientation-preserving automorphism groups of toroidal maps and hypermaps* by Maria Elisa Fernandes and Claudio Alexandre Piedade (`arXiv:2308.16841`). Every theorem and construction in the formalization is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

1. **Section 5, Theorem 5.4 (`ChiralToroidalMaps.tex`, line 451, `arXiv:2308.16841`) — Omission of the regular degree `24` for `(s₁, s₂) ∈ {(0, 2), (2, 0)}`**:
   - **Source statement**: For the rotational group $G$ of $\{3,6\}_{(s_1,s_2)}$ with $(s_1, s_2) \in \{(0, 2), (2, 0)\}$, Theorem 5.4 states that the set of all possible degrees of a faithful transitive permutation representation of $G$ is $\{6, 8, 12\}$.
   - **Note**: For $(s_1, s_2) \in \{(0, 2), (2, 0)\}$, the translation subgroup $T$ has order $s_1^2 + s_1 s_2 + s_2^2 = 4$ and the rotational group $G$ has order $6 \cdot 4 = 24$. Every finite group $G$ admits a faithful transitive left-regular permutation representation of degree $|G|$ (corresponding to the trivial core-free subgroup $\{1\} \le G$), so $24$ is also a faithful transitive permutation degree of $G$. The complete degree set is $\{6, 8, 12, 24\}$.
   - **Formalized counterexamples and amended theorem**:
     - Counterexamples: `Papers.arxiv_2308_16841.twentyFour_mem_faithfulTransitiveDegrees_model36_two_zero` and `Papers.arxiv_2308_16841.twentyFour_mem_faithfulTransitiveDegrees_model36_zero_two` in `Papers/arxiv-2308.16841/Toroidal36.lean` prove `24 ∈ faithfulTransitiveDegrees (Model36 s₁ s₂)` and `24 ∉ ({6, 8, 12} : Set ℕ)` for `(s₁, s₂) = (2, 0)` and `(0, 2)`.
     - Amended statement: `Papers.arxiv_2308_16841.faithfulTransitiveDegrees_model36_special` proves `faithfulTransitiveDegrees (Model36 s₁ s₂) = {6, 8, 12, 24}` whenever `(s₁, s₂) ∈ {(0, 2), (2, 0)}`.

## Source & Attribution

- **Title**: *The degrees of the orientation-preserving automorphism groups of toroidal maps and hypermaps*
- **Author(s)**: Maria Elisa Fernandes, Claudio Alexandre Piedade
- **Copyright**: Copyright © 2025 Maria Elisa Fernandes, Claudio Alexandre Piedade (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.16841 (`arXiv:2308.16841v1`); DOI: https://doi.org/10.1007/s10801-025-01418-2; Journal of Algebraic Combinatorics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Main Results

All declarations live inside `namespace Papers.arxiv_2308_16841` and are re-exported by `Papers.arxiv_2308_16841` (`Papers/arxiv_2308_16841/`):

- **Faithful transitive degrees & imprimitivity** (`CoreFreeImprimitivity.lean`):
  - Characterization of `faithfulTransitiveDegrees G` via injective transitive homomorphisms `G →* Equiv.Perm (Fin n)` (`mem_faithfulTransitiveDegrees_iff_perm`) and finite-index core-free subgroups `H.normalCore = ⊥` (`mem_faithfulTransitiveDegrees_iff_normalCore`).
  - Block imprimitivity for normal subgroups `T ⊴ G`, wreath-product embeddings (`orbitToWreathProduct_injective`), block-size divisibility (`imprimitive_wreath_and_block_divisibility`), and two-orbit inversion rigidity (`card_orbit_eq_card_of_two_orbits_of_conj_inv`).
- **Translation lattices, semidirect product models & presentations** (`TranslationLattices.lean`, `Presentations.lean`):
  - Planar lattices `squareLattice s₁ s₂` (index `s₁² + s₂²`) and `hexLattice s₁ s₂` (index `s₁² + s₁ s₂ + s₂²`), mirror-symmetry criteria (`swap_mem_squareLattice_iff`, `swap_mem_hexLattice_iff`), and semidirect product models `Model44 s₁ s₂`, `Model36 s₁ s₂`, and `Model333 s₁ s₂` satisfying the Table 1 conjugation relations.
  - Explicit group isomorphisms (`presentedGroup44EquivModel44`, `presentedGroup36EquivModel36`, `presentedGroup63EquivModel36`, `presentedGroup333EquivModel333`) between the two-generator rotational presentations and the semidirect product models, including `{6,3}_{(s₁,s₂)}`–`{3,6}_{(s₁,s₂)}` duality.
- **Toroidal maps `{4,4}_{(s₁,s₂)}`** (`Toroidal44.lean`):
  - Core-free subgroups $\langle a \rangle$, $\langle b \rangle$, $\langle ab \rangle$, $\langle u^{s_1/d} v^{s_2/d} \rangle$, and $\langle a^2, u^{s_1/d} v^{s_2/d} \rangle$ for $s_1 + s_2 > 2$ (`normalCore_zpowers_model44A_eq_bot`, `normalCore_subgroup44Div_eq_bot`, `normalCore_subgroup44Semidirect_eq_bot`).
  - Exact classification `faithfulTransitiveDegrees_model44` for $s_1 + s_2 > 2$ and `faithfulTransitiveDegrees_model44_special` (`{8, 16}`) for $(s_1, s_2) \in \{(0, 2), (2, 0)\}$.
- **Toroidal maps `{3,6}_{(s₁,s₂)}` and `{6,3}_{(s₁,s₂)}`** (`Toroidal36.lean`):
  - Core-free subgroups $\langle a \rangle$, $\langle b \rangle$, $\langle ab \rangle$, $\langle u^{s_1/d} v^{s_2/d} \rangle$, and $\langle b^3, u^{s_1/d} v^{s_2/d} \rangle$ for $s_1 + s_2 > 2$, and two-orbit rigidity `card_orbit_eq_card_model36T_of_two_orbits`.
  - Exact classification `faithfulTransitiveDegrees_model36` (and dual `faithfulTransitiveDegrees_presentedGroup63_of_two_lt_add`) for $s_1 + s_2 > 2$, together with the repaired classification `faithfulTransitiveDegrees_model36_special` (`{6, 8, 12, 24}`) for $(s_1, s_2) \in \{(0, 2), (2, 0)\}$ (see `## Formalization Notes`).
- **Toroidal hypermaps `(3,3,3)_{(s₁,s₂)}`** (`Toroidal333.lean`):
  - Core-free subgroups $\langle a \rangle$, $\langle b \rangle$, $\langle ab \rangle$, and $\langle u^{s_1/d} v^{s_2/d} \rangle$ (`normalCore_subgroup333Div_eq_bot`) and exact degree classification `faithfulTransitiveDegrees_model333` for $(s_1, s_2) \notin \{(0, 0), (1, 0), (0, 1), (1, 1)\}$.
- **Schreier coset graphs & concrete minimal-degree examples** (`SchreierGraphs.lean`):
  - Right-coset Schreier graph properties on `Graph.cosetSchreier` and `SimpleGraph.cosetSchreier`, plus explicit minimal-degree faithful transitive representations for `{4,4}_{(2,1)}` (degree `5`) and `(3,3,3)_{(3,2)}` (degree `19`).

## Section-to-Module Mapping

| Paper Section (`ChiralToroidalMaps.tex`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1 (Introduction) | `CoreFreeImprimitivity.lean` | `IsFaithfulTransitive`, `faithfulTransitiveDegrees`, `mem_faithfulTransitiveDegrees_iff_normalCore` |
| Section 2 (Toroidal maps and hypermaps, Table 1) | `TranslationLattices.lean`, `Presentations.lean` | `squareLattice`, `hexLattice`, `Model44`, `Model36`, `Model333`, `presentedGroup44EquivModel44`, `presentedGroup36EquivModel36`, `presentedGroup63EquivModel36`, `presentedGroup333EquivModel333` |
| Section 3 (Preliminary Results: Prop. 3.1, Lemma 3.2) | `CoreFreeImprimitivity.lean` | `exists_pow_mul_pow_of_mem_closure`, `imprimitive_wreath_and_block_divisibility` |
| Section 4 (Toroidal Maps of type `{4,4}`: Props. 4.1–4.2, Thm. 4.3) | `Toroidal44.lean` | `normalCore_zpowers_model44A_eq_bot`, `normalCore_subgroup44Div_eq_bot`, `normalCore_subgroup44Semidirect_eq_bot`, `faithfulTransitiveDegrees_model44`, `faithfulTransitiveDegrees_model44_special` |
| Section 5 (Toroidal Maps `{3,6}`: Props. 5.1–5.3, Thm. 5.4) | `Toroidal36.lean` | `normalCore_zpowers_model36A_eq_bot`, `normalCore_subgroup36Div_eq_bot`, `normalCore_subgroup36Semidirect_eq_bot`, `card_orbit_eq_card_model36T_of_two_orbits`, `faithfulTransitiveDegrees_model36`, `faithfulTransitiveDegrees_model36_special` |
| Section 6 (Toroidal Hypermaps `(3,3,3)`: Prop. 6.1, Thm. 6.2) | `Toroidal333.lean` | `normalCore_subgroup333Div_eq_bot`, `faithfulTransitiveDegrees_model333` |
| Section 7 (Schreier coset graphs, Figs. 3–4) | `SchreierGraphs.lean` | `isFaithfulTransitive_op_rightRel_of_normalCore_eq_bot`, `five_mem_faithfulTransitiveDegrees_model44_two_one`, `nineteen_mem_faithfulTransitiveDegrees_model333_three_two` |
