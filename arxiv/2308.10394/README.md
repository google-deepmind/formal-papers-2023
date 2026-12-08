# Formalization of `arXiv:2308.10394v3` in Lean 4

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Small Representations of Permutation Groups by Embedding the Domain in an Ordered Set*
- **Author(s)**: Bernd Schröder
- **Copyright**: Copyright © 2023 Bernd Schröder (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.10394 (`arXiv:2308.10394v3`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory formalizes the mathematical definitions, constructions, main theorem (Theorem `repwithblocks`), cardinality formulas (Proposition `size`), and Section 3 discussion results of Bernd S. W. Schröder, *Small Representations of Permutation Groups by Embedding the Domain in an Ordered Set* (`arXiv:2308.10394v3`, `main.tex`).

- **Domain and notation conventions**: Statements that refer to a nonempty domain $\{1, \dots, n\}$, a distinguished block $B_1 \in \mathcal{B}$, or $3|G| < (n + 1)|G| + 3n$ carry the standard non-degeneracy hypothesis `hn : 0 < n`. The action kernel $N$ in Proposition `size` (`main.tex:1008`) is formalized as `partitionKernel G ℬ.toInvariantBlockSystem = {σ ∈ G | ∀ B ∈ ℬ.blocks, σ • B = B}` (matching the proof at `main.tex:1120-1122`, clarifying the index typo `i = 1, ..., m`). While `BlockPartition G` enforces `B ⊆ O_j` for each block as in Definition `blockpart`, `RepElem G p` and Theorem `repwithblocks` are formalized in full generality for arbitrary `Setoid.Partitions (Fin n)` and `InvariantBlockSystem G`.

## Module Map

| Module | Contents |
| :--- | :--- |
| [`Papers/arxiv_2308_10394/`](Papers/arxiv_2308_10394/) | Root module re-exporting all seven submodules |
| [`Fence.lean`](Papers/arxiv_2308_10394/Fence.lean) | Rigid $2n$-element fence poset `Fence n`, order/cover properties, `Aut(Fence n) = {1}` |
| [`BlockPartition.lean`](Papers/arxiv_2308_10394/BlockPartition.lean) | `InvariantBlockSystem`, `BlockPartition`, `OrbitPartition`, `restrictedSet` ($G\|_B$), `blockInducedGroup` ($G \circlearrowleft B$), `partitionInducedGroup` ($G \circlearrowleft \mathcal{B}$), `partitionKernel` ($N$), transitivity lemmas |
| [`PosetConstruction.lean`](Papers/arxiv_2308_10394/PosetConstruction.lean) | Representing poset `RepElem G p` ($U_{G \looparrowright \mathcal{B}}$), `RepElem.GenRel` equivalence, layers/antichains/chains, $U_{S_3}$ Figure 1 cardinality (`33`), subgroup maps |
| [`AutomorphismGroup.lean`](Papers/arxiv_2308_10394/AutomorphismGroup.lean) | `phiHom`, `restrictToPermHom`, layer-invariance lemmas, `repWithBlocksEquiv` (Theorem `repwithblocks`) |
| [`Cardinality.lean`](Papers/arxiv_2308_10394/Cardinality.lean) | `card_restrictedSet_eq`, general/transitive/bound formulas of Proposition `size`, `repElem_card_trivial` |
| [`Discussion.lean`](Papers/arxiv_2308_10394/Discussion.lean) | Compactness criteria ($< 2|G|$), `S₃` regular counterexample to $|G \circlearrowleft B_1|/|N| \le 1$, asymptotic imprimitive family `asympGroup` ($G_k$) with $|G_k| \to \infty$ and ratio $\to 1$ for any transitive block action, non-vacuity witness, trivial-partition summary |
| [`LatticeExtension.lean`](Papers/arxiv_2308_10394/LatticeExtension.lean) | Three-element extension `ExtendedRepElem` (with `ExtendedRepElem.GenRel` closure equivalence), cardinality $(n+1)|G|+3n+3$, lattice disproof, $\mathrm{Aut}(L) \simeq^* G$ for $n \ge 2$, $n = 1$ counterexample, non-vacuity witness |

## Source-to-Lean Correspondence

| Source Reference (`main.tex`) | Mathematical Item | Lean Declaration(s) (`Papers.arxiv_2308_10394.*`) |
| :--- | :--- | :--- |
| Sec. 1–2 (`L325-336`) | $G$-blocks, orbits, orbit partition | `MulAction.IsBlock`, `OrbitPartition`, `isPartition_orbitPartition` |
| Def. `blockpart` (`L371-393`) | Block partition $\mathcal{B}$, orbit cut, $m_j$, $G\|_B$ | `InvariantBlockSystem`, `BlockPartition`, `BlockPartition.ofOrbitCut`, `BlockPartition.exists_orbitCut`, `blockOrbitSize`, `restrictedSet`, `restrictedSet_range_mem_orbit` |
| Def. `nontrivblockrep` (`L396-462`) | $2n$-fence $F$, $D^\mu$, poset $U_{G \looparrowright \mathcal{B}}$ | `Fence`, `instUniqueOrderIsoFence`, `RepElem`, `instPartialOrderRepElem`, `repElem_le_iff_reflTransGen`, `isAntichain_groupSet`, `isAntichain_restrictSet`, `isAntichain_domSet` |
| Example + Fig. 1 `S3_repres` (`L465-680`) | Trivial partition $U_{G \looparrowright \{T\}}$, $S_3$ size `33`, $\Phi_\sigma$, subgroup deletion | `trivialBlockSystem`, `trivialPartition_restrictFiber_card`, `s3_trivial_repres_card`, `phiHom`, `repElemSubgroupGenRelEmb`, `repElemSubgroupFun_reflects_le_iff`, `not_orderEmbedding_repElemSubgroupFun_bot_top` |
| Theorem `repwithblocks` (`L706-944`) | $\mathrm{Aut}(U_{G \looparrowright \mathcal{B}}) \cong G$ via $\Psi \mapsto \Psi\|_T$ | `repWithBlocksEquiv`, `invariantBlockSystemRepEquiv`, `blockPartitionRepEquiv` |
| Def. (`L955-972`) | $G \circlearrowleft B$ and $G \circlearrowleft \mathcal{B}$ | `blockInducedGroup`, `partitionInducedGroup`, `partitionKernel`, `partitionQuotientEquiv` |
| Prop. `size` (1) (`L977-1003`) | $\|U_{G \looparrowright \mathcal{B}}\| = \|G\| + 3n + \sum_i \|B_i\| m_i^2 \|G \circlearrowleft B_i\|$ | `repElem_card_eq_orbitCut`, `repElem_card_eq_fin_orbitCut`, `repElem_card_eq_sum_orbit` |
| Prop. `size` (2) (`L1004-1035`) | Transitive $G \circlearrowleft \mathcal{B}$ exact formula | `repElem_card_of_isTransitiveOnBlocks_nat`, `repElem_card_of_isTransitiveOnBlocks`, `repElem_card_of_isTransitiveOnBlocks_real` |
| Prop. `size` (3) (`L1036-1053`) | Transitive $G$ upper bound | `repElem_card_le_of_isPretransitive`, `repElem_card_le_of_isPretransitive_real` |
| Sec. 3 (`L1238-1250`) | Prose bound $\|G \circlearrowleft B_1\| / \|N\| \le 1$ (counterexample) | `exists_transitive_blockPartition_blockInduced_gt_kernel`, `exists_transitive_blockPartition_blockInduced_div_kernel_gt_one` |
| Sec. 3 (`L1258-1293`) | Compactness criteria ($< 2\|G\|$) and non-vacuity witness | `card_lt_two_mul_of_sum_lt_one`, `card_lt_two_mul_of_isPretransitive`, `witness_compactness_and_pow_four` |
| Sec. 3 (`L1297-1349`) | Asymptotic imprimitive family $G_k$ ($\|G_k\| \to \infty$, $\|U_{G_k \looparrowright \mathcal{B}_k}\| / \|G_k\| \to 1$) & $\|N\| \ge k^4$ | `asympGroup`, `asympBlockPartition`, `card_asympBlock`, `card_asympBlockPartition_blocks`, `not_isPreprimitive_asympGroup`, `tendsto_card_asympGroup`, `asympGroup_card_ratio_bounds`, `tendsto_asympGroup_card_ratio_of_isPretransitive`, `tendsto_asympGroup_card_ratio`, `asymp_bound_of_pow_four_le_kernel`, `tendsto_one_add_mul_div_pow_four` |
| Sec. 3 (`L1352-1377`) | Trivial partition summary ($(n+1)\|G\|+3n > 3\|G\|$) | `repElem_card_trivial`, `trivial_rep_summary` |
| Sec. 3 (`L1386-1409`) | 3-element extension $L$: order closure, size, non-lattice, $\mathrm{Aut}(L)$ | `ExtendedRepElem`, `ExtendedRepElem.GenRel`, `extendedRepElem_le_iff_reflTransGen`, `card_extendedRepElem`, `extendedRepElem_not_isLUB`, `extendedRepElem_no_lattice`, `extendedRepElemAutEquiv`, `card_aut_n_one`, `no_mulEquiv_aut_n_one`, `witness_extendedRepElem_s3` |

## Formalization Notes

All main results of Section 2 (Definitions `blockpart` and `nontrivblockrep`, Theorem `repwithblocks`, and Proposition `size`) and the asymptotic compactness construction of Section 3 hold as stated and are proved in full under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Three isolated remarks in `main.tex` (`arXiv:2308.10394v3`) require minor qualifications or admit concrete counterexamples, each formalized with standard-Lean-axioms disproofs and sharp repairs:

1. **Three-element extension $L$ (`main.tex:1386-1409`, `arXiv:2308.10394v3`)**:
   - At the end of Section 3 (`Discussion`), the paper states that $U_{G \looparrowright \{\{1,\dots,n\}\}}$ can be turned into a lattice $L$ with $(n + 1)|G| + 3n + 3$ elements and the same automorphism property as in Theorem `repwithblocks` by adjoining a top element $\mathbf{1}$, a bottom element $\mathbf{0}$, and a center element $c$ satisfying $F < c < T$ and $\theta < c < T$ for all $\theta \in G$.
   - The resulting bounded ordered set `Papers.arxiv_2308_10394.ExtendedRepElem` (whose order is proved equal to the reflexive-transitive closure of these generating relations in `Papers.arxiv_2308_10394.extendedRepElem_le_iff_reflTransGen`) has cardinality $(n + 1)|G| + 3n + 3$ (`Papers.arxiv_2308_10394.card_extendedRepElem`), but it is **never** a lattice for any $n \ge 1$ and any $G \le S_n$: for $u_0 \in F$ and $1 \in G$, both $c$ and $(0, 1|_{\{0,\dots,n-1\}})$ are distinct incomparable minimal upper bounds of $\{u_0, 1\}$, so $\{u_0, 1\}$ has no least upper bound. Formalized disproofs: `Papers.arxiv_2308_10394.extendedRepElem_not_isLUB` and `Papers.arxiv_2308_10394.extendedRepElem_no_lattice` (with concrete non-vacuity witness `Papers.arxiv_2308_10394.witness_extendedRepElem_s3` at $n = 3$, $G = S_3$).
   - The automorphism property $\mathrm{Aut}(L) \cong G$ via restriction $\Psi \mapsto \Psi|_T$ holds sharply whenever $n \ge 2$ (`Papers.arxiv_2308_10394.extendedRepElemAutEquiv`), since then $c$ lies above all $n \ge 2$ upper fence elements whereas each $(j, \mu)$ lies above only $u_j$. At $n = 1$ and $G = S_1$, however, $c$ and $(0, \mathrm{id})$ have identical lower and upper covers and can be swapped, giving $|\mathrm{Aut}(L)| = 2 \neq 1 = |S_1|$ (`Papers.arxiv_2308_10394.swapCenterRestrict`, `Papers.arxiv_2308_10394.card_aut_n_one`, and `Papers.arxiv_2308_10394.no_mulEquiv_aut_n_one`). No downstream result depends on the lattice property.

2. **Prose inequality $|G \circlearrowleft B_1| / |N| \le 1$ (`main.tex:1238-1250`, `arXiv:2308.10394v3`)**:
   - In Section 3 (`Discussion`), the prose states that $|G \circlearrowleft B_1| / |N| \le 1$. Even for a transitive imprimitive group $G \le S_n$ with a nontrivial block partition $\mathcal{B}$ ($1 < |B_1| < n$), this quotient can exceed $1$: taking $G = S_3$ acting regularly on itself by left multiplication ($n = 6$) and the block partition into left cosets of $K = \{1, (0\ 1)\}$ (three blocks of size $2$) gives $|G \circlearrowleft B_1| = 2$ and trivial normal core $|N| = 1$, so $|G \circlearrowleft B_1| / |N| = 2 > 1$.
   - Formalized counterexamples: `Papers.arxiv_2308_10394.exists_transitive_blockPartition_blockInduced_gt_kernel` and `Papers.arxiv_2308_10394.exists_transitive_blockPartition_blockInduced_div_kernel_gt_one`. Proposition `size` does not use this inequality, and the compactness criteria (`Papers.arxiv_2308_10394.card_lt_two_mul_of_sum_lt_one`, `Papers.arxiv_2308_10394.card_lt_two_mul_of_isPretransitive`) hold under their explicit $< 1$ hypotheses (witnessed unconditionally at $k = 4$, $n = 16$ by `Papers.arxiv_2308_10394.witness_compactness_and_pow_four`).

3. **Subgroup deletion remark (`main.tex:499-505`, `arXiv:2308.10394v3`)**:
   - In the Example of Section 2, the paper remarks that for $G \le S_n$, $U_{G \looparrowright \{\{1,\dots,n\}\}}$ is obtained by deleting $\theta$ and $D^\theta$ for all $\theta \notin G$ from $U_{S_n \looparrowright \{\{1,\dots,n\}\}}$.
   - As an **induced subposet**, this fails when $G$ has strictly smaller orbits than $S_n$: for $G = \bot \le S_2$, $u_0 \le t_1$ holds in $U_{S_2}$ (via $(0\ 1)$) but not in $U_\bot$ (`Papers.arxiv_2308_10394.not_orderEmbedding_repElemSubgroupFun_bot_top`).
   - Sharp characterization and repair: deleting $\theta \notin G$ and $D^\theta$ from the **generating relations** (`Papers.arxiv_2308_10394.RepElem.GenRel`) and taking the reflexive-transitive closure yields $U_{G \looparrowright p}$ for every $G \le H$ (`Papers.arxiv_2308_10394.repElemSubgroupGenRelEmb`); as an induced subposet (`OrderEmbedding`), the inclusion reflects $\le$ if and only if $G$ and $H$ have identical orbits on `Fin n` (`Papers.arxiv_2308_10394.repElemSubgroupFun_reflects_le_iff`, `Papers.arxiv_2308_10394.repElemSubgroupEmb`, and `Papers.arxiv_2308_10394.repElemSubgroupEmbOfPretransitive`).

## Verification

Build, lint, and module-system checks for the entire formalization:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2308_10394'
```
