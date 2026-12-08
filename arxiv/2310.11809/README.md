# Characterizations of $p$-Groups Whose Power Graphs Satisfy Certain Connectivity Conditions

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ramesh Prasad Panda, *"Characterizations of $p$-groups whose power graphs satisfy certain connectivity conditions"*, `arXiv:2310.11809` (`2023-10-18` submission).

## Formalization Notes

The notes below record statement discrepancies encountered while formalizing Ramesh Prasad Panda, *"Characterizations of $p$-groups whose power graphs satisfy certain connectivity conditions"*, `arXiv:2310.11809` (`2023-10-18` preprint, `main.tex`). All numbered lemmas, main theorems (Theorems 1.1 and 1.2), and Remark 1.3 hold as stated for finite $p$-groups and are proved unconditionally under standard Lean axioms.

---

### 1. Inline Observation on $\partial(G) \ge 2$ (Section 1, `main.tex` line 84, `arXiv:2310.11809`)

#### Source Statement

In Section 1 (`main.tex`, line 84), immediately after introducing the difference number $\partial(G) = \max_{M, N \in \mathcal{M}(G)} \min\{|M \setminus N|, |N \setminus M|\}$, the preprint remarks:

> *"We observe that $\partial(G) \geq 1$ if and only if $G$ is non-cyclic. Whereas, $\partial(G) \geq 2$ if and only if $G$ has no maximal subgroup of order $2$."*

#### Note

The first observation ($\partial(G) \ge 1 \iff G \text{ is non-cyclic}$ for finite groups) holds without issue (`Papers.arxiv_2310_11809.one_le_differenceNumber_iff`). The second observation ($\partial(G) \ge 2$ iff $G$ has no maximal subgroup of order $2$) does not hold, even when restricted to finite $2$-groups of order $8$, under either natural interpretation of the phrase:

1. **Literal maximal-subgroup reading** (`∃ H : Subgroup G, IsCoatom H ∧ Nat.card H = 2`):
   In any group of order $8$, every maximal proper subgroup has index $2$ and therefore order $4$, so no group of order $8$ possesses a maximal subgroup of order $2$. Yet finite $2$-groups of order $8$ can have $\partial(G) = 0$ or $\partial(G) = 1$:
   - Cyclic $2$-group $\mathbb{Z}_8$ (`Multiplicative (ZMod 8)`): $\partial(\mathbb{Z}_8) = 0$ and no maximal subgroup has order $2$ (`Papers.arxiv_2310_11809.isPGroup_two_zmod_eight`, `Papers.arxiv_2310_11809.differenceNumber_zmod_eight`, `Papers.arxiv_2310_11809.not_exists_isCoatom_card_two_zmod_eight` in `Papers/arxiv_2310_11809/Examples.lean`).
   - Elementary abelian $2$-group $\mathbb{Z}_2^3$ (`Multiplicative (ZMod 2 × ZMod 2 × ZMod 2)`): $\partial(\mathbb{Z}_2^3) = 1$ and no maximal subgroup has order $2$ (`Papers.arxiv_2310_11809.differenceNumber_elementaryAbelian_two_three`, `Papers.arxiv_2310_11809.not_exists_isCoatom_card_two_elementaryAbelian_two_three` in `Papers/arxiv_2310_11809/Defs.lean`).
   - Non-abelian dihedral $2$-group $D_8$ (`DihedralGroup 4`): $\partial(D_8) = 1$ and no maximal subgroup has order $2$ (`Papers.arxiv_2310_11809.isPGroup_two_dihedralGroup_four`, `Papers.arxiv_2310_11809.differenceNumber_dihedralGroup_four`, `Papers.arxiv_2310_11809.not_exists_isCoatom_card_two_dihedralGroup_four` in `Papers/arxiv_2310_11809/Examples.lean`).

2. **Contextual maximal-cyclic-subgroup reading** (`∃ M ∈ Group.maximalCyclicSubgroups G, Nat.card M = 2`):
   Both implications fail on finite $2$-groups of order $8$:
   - **Forward implication fails** on $\mathbb{Z}_4 \times \mathbb{Z}_2$ (`Multiplicative (ZMod 4 × ZMod 2)`): the maximal cyclic subgroups $\langle (1, 0) \rangle$ and $\langle (1, 1) \rangle$ of order $4$ intersect in $\{(0, 0), (2, 0)\}$ of order $2$, yielding $\partial(\mathbb{Z}_4 \times \mathbb{Z}_2) = 2 \ge 2$, while $\langle (0, 1) \rangle$ is a maximal cyclic subgroup of order $2$ (`Papers.arxiv_2310_11809.isPGroup_two_zmod_four_prod_zmod_two`, `Papers.arxiv_2310_11809.differenceNumber_zmod_four_prod_zmod_two`, `Papers.arxiv_2310_11809.exists_maximalCyclicSubgroup_card_two_zmod_four_prod_zmod_two` in `Papers/arxiv_2310_11809/Defs.lean` and `Papers/arxiv_2310_11809/Examples.lean`).
   - **Converse implication fails** on $\mathbb{Z}_8$ (`Multiplicative (ZMod 8)`): its unique maximal cyclic subgroup is $\mathbb{Z}_8$ itself of order $8$, so it has no maximal cyclic subgroup of order $2$, yet $\partial(\mathbb{Z}_8) = 0 < 2$ (`Papers.arxiv_2310_11809.not_exists_maximalCyclicSubgroup_card_two_zmod_eight`, `Papers.arxiv_2310_11809.differenceNumber_zmod_eight` in `Papers/arxiv_2310_11809/Examples.lean`).

#### Amended Statement & Downstream Impact

For any finite group $G$, the sharp necessary and sufficient condition for $\partial(G) \ge 2$ is that $G$ possesses at least two distinct maximal cyclic subgroups of order strictly greater than $2$:

- `Papers.arxiv_2310_11809.two_le_differenceNumber_iff` (`Papers/arxiv_2310_11809/Defs.lean`):
  $$2 \le \partial(G) \iff \exists M, N \in \mathcal{M}(G),\ M \ne N \land |M| > 2 \land |N| > 2.$$

This inline remark is independent of the rest of the paper; none of Lemmas 2.1–2.7, Theorems 1.1–1.2, or Remark 1.3 invoke it.

## Source & Attribution

- **Title**: *Characterizations of $p$-groups whose power graphs satisfy certain connectivity conditions*
- **Author(s)**: Ramesh Prasad Panda
- **Copyright**: Copyright © 2023 Ramesh Prasad Panda (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.11809 (`arXiv:2310.11809v2`, `2023-10-18`); arXiv math.GR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every definition, lemma, main theorem, remark, and concrete group-theoretic example in the compiled preprint (`main.tex`) is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axiomatized pillars and no unproved hypotheses. All paper-specific declarations reside in `namespace Papers.arxiv_2310_11809` and are exported via the umbrella module `Papers/arxiv_2310_11809/` (`Papers.arxiv_2310_11809`).

### Main Formalized Results

Let $p$ be a prime (`hp : p.Prime`) and let $G$ be a finite $p$-group (`[Group G] [Finite G]`, `hG : IsPGroup p G`). Denote by $\mathcal{P}(G)$ (`Group.powerGraph G`) the undirected power graph of $G$, by $\mathcal{P}_e(G)$ (`Group.enhancedPowerGraph G`) the enhanced power graph of $G$, by $\mathcal{M}(G)$ (`Group.maximalCyclicSubgroups G`) the set of maximal cyclic subgroups of $G$, and by

$$\partial(G) = \max_{M, N \in \mathcal{M}(G)} \min\{|M \setminus N|, |N \setminus M|\}$$

the subgroup difference number (`differenceNumber G`).

1. **Cyclic Separability of Power Graphs of Finite $p$-Groups (Theorem 1.1)**:
   `isCyclicallySeparable_powerGraph_tfae`, `isCyclicallySeparable_powerGraph_iff_three_le_differenceNumber`, and `isCyclicallySeparable_powerGraph_iff` (`Papers/arxiv_2310_11809/CyclicSeparability.lean`) prove that the following are equivalent:
   - $\mathcal{P}(G)$ is cyclically separable (`IsCyclicallySeparable (Group.powerGraph G)`), i.e., admits a vertex cutset $S$ such that $\mathcal{P}(G) - S$ has at least two connected components containing cycles;
   - $3 \le \partial(G)$ (`3 ≤ differenceNumber G`);
   - either (a) $p > 3$ and $G$ is non-cyclic, (b) $p = 3$ and $G$ has at least two maximal cyclic subgroups of order $> 3$, or (c) $p = 2$ and $G$ either has at least two maximal cyclic subgroups of order $> 4$ or has at least two maximal cyclic subgroups of order $> 2$ with trivial intersection ($M \cap N = \{1\}$).

2. **Equality of Vertex Connectivity and Cyclic Vertex Connectivity (Theorem 1.2)**:
   For every simple graph $\Gamma$, $\kappa(\Gamma) \le c\kappa(\Gamma)$ (`vertexConnectivity_le_cyclicVertexConnectivity` in `Papers/arxiv_2310_11809/Defs.lean`). On finite $p$-groups, `vertexConnectivity_powerGraph_eq_cyclicVertexConnectivity_iff` and `vertexConnectivity_powerGraph_eq_cyclicVertexConnectivity_tfae` (`Papers/arxiv_2310_11809/EqualConnectivities.lean`) prove that $\kappa(\mathcal{P}(G)) = c\kappa(\mathcal{P}(G))$ (in $\mathbb{N}_\infty$, and in fact both equal $1$) if and only if:
   - $p > 3$ and $G$ is non-cyclic, or
   - $p \in \{2, 3\}$ and $G$ has at least two maximal cyclic subgroups of order $> p$ with trivial intersection.

3. **Enhanced Power Graph Consequences (Remark 1.3)**:
   `isCyclicallySeparable_enhancedPowerGraph_tfae`, `isCyclicallySeparable_enhancedPowerGraph_iff`, `vertexConnectivity_enhancedPowerGraph_eq_cyclicVertexConnectivity_iff`, and `vertexConnectivity_enhancedPowerGraph_eq_cyclicVertexConnectivity_tfae` transfer Theorems 1.1 and 1.2 to $\mathcal{P}_e(G)$ for every finite $p$-group $G$.

4. **Supporting Structural Lemmas & Concrete Group Examples**:
   - Sufficiency of $3 \le \partial(G)$ on arbitrary finite groups (Lemma 2.3, `isCyclicallySeparable_powerGraph_of_three_le_differenceNumber`), together with the dihedral counterexample $D_{40}$ (`DihedralGroup 20`, order $40$) showing that the converse fails outside $p$-groups (`isCyclicallySeparable_powerGraph_dihedralGroup_twenty`, `differenceNumber_dihedralGroup_twenty`, `exists_finite_group_isCyclicallySeparable_powerGraph_and_differenceNumber_lt_three`).
   - Generalized quaternion $2$-groups (`IsGeneralizedQuaternionGroup`), maximal cyclic subgroups of `QuaternionGroup (2 ^ k)` ($2^k + 1$ in total, $3$ for $Q_8$) and $\partial(G) = 2$, nontrivial finite $p$-groups with a unique subgroup of order $p$ (Lemma 2.5, `existsUnique_subgroup_card_eq_prime_iff_isCyclic_or_isGeneralizedQuaternionGroup`), connectedness of the proper power graph $\mathcal{P}(G^*)$ (Lemma 2.6, `connected_properPowerGraph_iff`), and the exact count of $p - 1$ elements of order $p$ per component of $\mathcal{P}(G^*)$ (Lemma 2.7, `ncard_orderOf_eq_prime_in_properPowerGraph_component`).
   - Concrete finite $p$-group witnesses across all prime regimes, including $\mathbb{Z}_5 \times \mathbb{Z}_5$, $\mathbb{Z}_9 \times \mathbb{Z}_9$, $\mathbb{Z}_4 \times \mathbb{Z}_4$, and the strict separation witnesses $\mathbb{Z}_9 \times \mathbb{Z}_3$ ($p = 3$) and $\mathbb{Z}_8 \times \mathbb{Z}_2$ ($p = 2$) whose power graphs are cyclically separable yet satisfy $\kappa(\mathcal{P}(G)) \ne c\kappa(\mathcal{P}(G))$.

## Section-to-Module Mapping

| Source Section / Result | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1: $\kappa(\Gamma)$, $c\kappa(\Gamma)$, cyclic edge connectivity, $\partial(G)$, $\mathcal{P}_e(G) = \mathcal{P}(G)$; Section 2: Lemmas 2.1–2.2 | `Papers/arxiv_2310_11809/Defs.lean` | `IsVertexCutset`, `IsCyclicVertexCutset`, `IsCyclicallySeparable`, `cyclicVertexConnectivity`, `vertexConnectivity_le_cyclicVertexConnectivity`, `IsCyclicEdgeCutset`, `cyclicEdgeConnectivity`, `subgroupDiffCard`, `differenceNumber`, `one_le_differenceNumber_iff`, `two_le_differenceNumber_iff`, `properPowerGraph`, `generatorSet`, `powerGraph_eq_top_iff_isCyclic_and_card_eq_prime_pow`, `not_powerGraph_adj_of_mem_sdiff`, `enhancedPowerGraph_eq_powerGraph_iff` |
| Section 1: Theorem 1.1 & Remark 1.3 (part 1); Section 2: Lemmas 2.3–2.4 | `Papers/arxiv_2310_11809/CyclicSeparability.lean` | `isCyclicallySeparable_powerGraph_of_three_le_differenceNumber`, `three_le_differenceNumber_of_maxCyclic_conditions`, `maxCyclic_conditions_of_isCyclicallySeparable_powerGraph`, `isCyclicallySeparable_powerGraph_tfae`, `isCyclicallySeparable_powerGraph_iff`, `isCyclicallySeparable_enhancedPowerGraph_tfae` |
| Section 1: $Q_8$ example; Section 2: Lemmas 2.5–2.7 & generalized quaternion structure | `Papers/arxiv_2310_11809/ProperPowerGraph.lean` | `IsGeneralizedQuaternionGroup`, `mem_maximalCyclicSubgroups_quaternionGroup_two_pow_iff`, `ncard_maximalCyclicSubgroups_quaternionGroup_two`, `differenceNumber_quaternionGroup_two`, `existsUnique_subgroup_card_eq_prime_iff_isCyclic_or_isGeneralizedQuaternionGroup`, `ncard_orderOf_eq_prime_in_properPowerGraph_component`, `connected_properPowerGraph_iff`, `vertexConnectivity_powerGraph_eq_one_of_not_isCyclic_not_isGeneralizedQuaternionGroup` |
| Section 1: Theorem 1.2 & Remark 1.3 (part 2); prime-regime witnesses | `Papers/arxiv_2310_11809/EqualConnectivities.lean` | `vertexConnectivity_powerGraph_eq_cyclicVertexConnectivity_iff`, `vertexConnectivity_powerGraph_eq_cyclicVertexConnectivity_tfae`, `cyclicVertexConnectivity_powerGraph_eq_one_iff`, `vertexConnectivity_enhancedPowerGraph_eq_cyclicVertexConnectivity_iff` |
| Section 1: $\mathbb{Z}_2^3$ & order-$8$ $2$-group examples; Section 2: $D_{40}$ example | `Papers/arxiv_2310_11809/Examples.lean` | `mem_maximalCyclicSubgroups_dihedralGroup_iff`, `differenceNumber_dihedralGroup`, `isCyclicallySeparable_powerGraph_dihedralGroup_twenty`, `ncard_maximalCyclicSubgroups_elementaryAbelian_two_three`, `differenceNumber_zmod_four_prod_zmod_two`, `differenceNumber_zmod_eight`, `differenceNumber_dihedralGroup_four` |
