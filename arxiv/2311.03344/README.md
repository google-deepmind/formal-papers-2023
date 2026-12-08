# Simple Proofs for Lattice Coverings and Sparse Tensors (`arXiv:2311.03344v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Thomas Karam's paper *"Simple proofs for lattice coverings and sparse tensors"* (`arXiv:2311.03344v1`, *European Journal of Combinatorics*, DOI `10.1016/j.ejc.2024.103975`), built on reusable slice-rank and coordinate-box covering infrastructure in `PaperLib.Combinatorics.SliceRank.{Basic,Covering,SawinTao}` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical statement discrepancies identified while formalizing Thomas Karam, *"Simple proofs for lattice coverings and sparse tensors"* (`arXiv:2311.03344v1`, `main.tex`), together with compiling counterexamples and repaired Lean 4 statements under standard Lean axioms.

### 1. Section 3.1, Lemma 3.1 (, `main.tex` lines 299–303)

- **Compiled statement**: Assuming $d, l \ge 1$, nonempty $M \subseteq \mathcal{P}([d])$, and $\mathrm{Mc}(A) \ge l$, the statement writes $I_M(A) \ge |A| / |M|$.
- **Note**: As the proof itself derives (`main.tex` line 307: $A \subseteq M(u^1) \cup \dots \cup M(u^t)$ with $\mathrm{Mc}(M(u^i)) \le |M|$, so $t \ge \mathrm{Mc}(A) / |M|$), the conclusion established is $I_M(A) \ge \mathrm{Mc}(A) / |M|$ (equivalently $\mathrm{Mc}(A) \le |M| \cdot I_M(A)$), rather than $|A| / |M|$.
- **Counterexample (`IndependentSubsets.lean`)**: `Papers.arxiv_2311_03344.exists_counterexample_lemma_3_1_literal` exhibits $d = 2$, $n_1 = n_2 = 2$, $M = \{\{1\}\}$ on $\mathrm{Fin}\ 2$ (corresponding to $\{\{2\}\}$ on $[2]$, with $|M| = 1$), and a single subspace $A \subseteq [2] \times [2]$ of cardinality $2$. All stated hypotheses hold with $l = 1$ ($\mathrm{Mc}(A) = 1 \ge 1$), yet $I_M(A) = 1 < 2 = |A| / |M|$.
- **Amended theorem (`IndependentSubsets.lean`)**: `Papers.arxiv_2311_03344.coveringNumber_le_card_mul_familyIndependenceNumber` proves $\mathrm{Mc}(A) \le |M| \cdot I_M(A)$, which yields $I_M(A) \ge l$ whenever $\mathrm{Mc}(A) \ge |M| l$ and powers all downstream proofs (Theorems 2.3 and 2.4).

### 2. Section 2, Example 2.6 (`main.tex` lines 234–236)

- **Compiled statement**: For $d, l \ge 1$ with $\min(n_1, \dots, n_d) \ge l$, $A = \{(i, \dots, i) : i \in [l]\}$, and nonempty $M \subseteq \mathcal{P}([d])$ with $[d] \notin M$, the example states that the number of $l$-tuples $(S_1, \dots, S_l)$ of $M$-subspaces covering $A$ equals $l! |M|^l$.
- **Note**: When $l = 1$ and $n_1 = \dots = n_d = 1$ (which satisfies $\min(n_1, \dots, n_d) = 1 \ge l$), the entire ambient lattice $[1]^d$ is a single point, so all $B$-subspaces ($B \in M$) coincide as subsets of $[1]^d$. Thus there is only $1$ covering $1$-tuple $(S_1)$ even when $|M| \ge 2$.
- **Counterexample (`Decompositions.lean`)**: `Papers.arxiv_2311_03344.exists_counterexample_example_2_6_l_eq_one` sets $d = 2$, $l = 1$, $n_1 = n_2 = 1$, and $M = \{\{1\}, \{2\}\}$ ($|M| = 2$, $[2] \notin M$), where the count of length-$1$ $M$-covering decompositions is $1 \neq 2 = 1! |M|^1$.
- **Amended theorems (`Decompositions.lean`)**: `Papers.arxiv_2311_03344.card_coveringDecompositions_diagonalLatticeSubset` establishes the exact count $l! |M|^l$ under the additional side condition $\min_i n_i \ge 2$ (which holds automatically whenever $l \ge 2$, as isolated in `card_coveringDecompositions_diagonalLatticeSubset_of_two_le`).

### 3. Section 2, Theorem 2.7 (, `main.tex` lines 244–248 and line 390)

- **Compiled statement**: For $d, l \ge 1$ and nonempty $M \subseteq \mathcal{P}([d])$, any $A$ with $\mathrm{Mc}(A) \ge l$ admits coordinate subsets $X_1 \subseteq [n_1], \dots, X_d \subseteq [n_d]$ each of size at most $O(\max(|M|, d)^{d l})$ (with $d, M$ fixed and $l$ large) such that $\mathrm{Mc}(A(X_1 \times \dots \times X_d)) \ge l$.
- **Note**: When $d = 1$ and $M = \{\emptyset\}$, we have $|M| = 1$ and $d = 1$, so $\max(|M|, d)^{d l} = 1^{1 \cdot l} = 1$ for all $l \ge 1$. However, $A = [l] \subseteq [l]$ has $\{\emptyset\}$-covering number $l$, and any restriction $A(X_1)$ with $\{\emptyset\}$-covering number at least $l$ must satisfy $|X_1| \ge |A \cap X_1| \ge l$, which cannot be bounded by $C \cdot 1$ for large $l$. (In the proof at `main.tex` line 390, the base value $J(1, l, M') = l$ is not $O(1^l)$.)
- **Counterexample (`SameCovering.lean`)**: `Papers.arxiv_2311_03344.exists_counterexample_theorem_2_7_d_eq_one` proves that for every $C, L_0 \in \mathbb{N}$, taking $d = 1$, $l = \max(C + 1, L_0, 1)$, $n_1 = l$, $M = \{\emptyset\}$, and $A = [l]$ gives $l \ge L_0$ and $\mathrm{Mc}(A) \ge l$, while no $X_1$ with $|X_1| \le C \cdot \max(|M|, 1)^{1 \cdot l}$ satisfies $\mathrm{Mc}(A(X_1)) \ge l$.
- **Amended theorems (`SameCovering.lean`)**: For $d \ge 2$, `Papers.arxiv_2311_03344.exists_boxRestrict_same_coveringNumber_ge` proves the bound $C_d \max(|M|, d)^{d l}$ for all $l \ge 1$ with $C_d$ depending only on $d$. For $d = 1$, `Papers.arxiv_2311_03344.exists_boxRestrict_same_coveringNumber_ge_d_eq_one` establishes the sharp bound $|X_1| \le l$.

### 4. Minor Notation Notes

- In Section 2, Corollary 2.8(iii) (`main.tex` line 269), the bound retains the symbol $|M|$ from Theorem 2.7 (`O(\max(|M|, d)^{dl})`). For the slice covering family $M_{\mathrm{slice}}$, $|M_{\mathrm{slice}}| = d$ (and $d \ge 2$ in Corollary 2.8), so $\max(|M_{\mathrm{slice}}|, d)^{d l} = d^{d l}$; `Papers.arxiv_2311_03344.exists_boxRestrict_same_sliceRank_ge` states the bound directly as $C_d d^{d l}$.

## Source & Attribution

- **Title**: *Simple proofs for lattice coverings and sparse tensors*
- **Author(s)**: Thomas Karam
- **Copyright**: Copyright © 2025 Thomas Karam (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.03344 (`arXiv:2311.03344v1`); DOI: https://doi.org/10.1016/j.ejc.2024.103975; European Journal of Combinatorics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Every definition, proposition, lemma, theorem, example, and corollary in `main.tex` (Sections 1–4) is formalized faithfully. Section 5 (*Further directions*) consists of two open research questions (Questions 5.1–5.2) rather than theorem statements.
- **Statement discrepancies**: Three boundary/typo discrepancies in `arXiv:2311.03344v1` (Lemma 3.1, Example 2.6 at $l = 1, n_i = 1$, and Theorem 2.7 at $d = 1, M = \{\emptyset\}$) are documented in `## Formalization Notes`, together with compiling counterexamples and adjusted formulations.

## Module Map

### Reusable Foundation (`PaperLib.Combinatorics.SliceRank.*`)

- [`PaperLib/Combinatorics/SliceRank/Basic.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Additive/SliceRank/Basic.lean): tensor supports (`tensorSupport`), coordinate restrictions (`tensorRestrict`), coordinate equivalences (`tensorCongrEquiv`), partition-indexed rank (`partitionRank`), slice partitions (`slicePartitions`), slice rank (`sliceRank`), and rank-`0`/rank-`1` witnesses.
- [`PaperLib/Combinatorics/SliceRank/Covering.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Additive/SliceRank/Covering.lean): coordinate-constant sets (`IsCoordConstantOn`), coordinate-box subspaces (`IsBoxSubspace`, `boxSubspace`), $M$-covering numbers (`coveringNumber`), box restrictions (`boxRestrict`, `boxRestrictSubtype`), embedding/reindexing invariances, slice covering numbers (`sliceCoveringNumber`), and Boolean-cube witnesses.
- [`PaperLib/Combinatorics/SliceRank/SawinTao.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Additive/SliceRank/SawinTao.lean): non-pivot coordinate codimension (`card_nonPivotSet_add_finrank`), Sawin--Tao annihilating subspaces (`exists_annihilating_subspaces_of_hasSliceRankLe`), universal upper bound $\mathrm{sr}(T) \le \mathrm{sc}(\mathrm{supp}(T))$, the Sawin--Tao antichain identity (`sliceRank_eq_sliceCoveringNumber_tensorSupport`), and realization/sharpness witnesses.

### Paper Formalization (`Papers.arxiv_2311_03344.*`)

- [`Papers/arxiv_2311_03344/`](Papers/arxiv_2311_03344/): root umbrella exporting all paper modules.
- [`Basic.lean`](Papers/arxiv_2311_03344/Basic.lean): diagonal-sum additivity (Proposition 2.1, `coveringNumber_union_of_isDiagonalSum`), covering numbers of $B$-subspaces (Proposition 2.2(i), `coveringNumber_of_isBoxSubspace`), and family-meet submultiplicativity (Proposition 2.2(ii), `coveringNumber_familyMeet_le`).
- [`IndependentSubsets.lean`](Papers/arxiv_2311_03344/IndependentSubsets.lean): $M$-independence number `familyIndependenceNumber`, amended bound $\mathrm{Mc}(A) \le |M| \cdot I_M(A)$ and literal counterexample (Lemma 3.1), linear restriction bound (Theorem 2.3), probabilistic off-diagonal restriction (Lemma 3.2), and off-diagonal linear restriction bound (Theorem 2.4).
- [`LowerOrderBounds.lean`](Papers/arxiv_2311_03344/LowerOrderBounds.lean): lower-order family `lowerOrderFamily` ($C^*$) and descending-subspaces size bound (Proposition 4.1, `card_le_pow_mul_coveringNumber_of_subspace_bound`).
- [`Decompositions.lean`](Papers/arxiv_2311_03344/Decompositions.lean): length-$l$ covering decomposition count bound $(|M| l^d)^l$ (Theorem 2.5, `card_coveringDecompositions_le`), diagonal lattice subset count $l! |M|^l$ for $\min_i n_i \ge 2$ / $l \ge 2$ (Example 2.6), and the $l = 1, n_i = 1$ boundary counterexample.
- [`TreeRestriction.lean`](Papers/arxiv_2311_03344/TreeRestriction.lean): recursive tree restriction construction (`exists_boxRestrict_same_coveringNumber_treeSizeBound`) preserving covering numbers.
- [`SameCovering.lean`](Papers/arxiv_2311_03344/SameCovering.lean): asymptotic same-covering restriction bound $C_d \max(|M|, d)^{d l}$ for $d \ge 2$ (Theorem 2.7), sharp $d = 1$ bound $|X_0| \le l$, and the $d = 1, M = \{\emptyset\}$ counterexample.
- [`SparseTensors.lean`](Papers/arxiv_2311_03344/SparseTensors.lean): Sawin--Tao antichain bridge (Proposition 1.3), sparse-tensor slice-rank restrictions (Corollary 2.8(i)–(iii)), and a joint realization witness over `ℚ` (`exists_witness_corollary_2_8_antichain`).

## Statement Correspondence

| Source Result (`main.tex`) | Lean Declaration (`Papers.arxiv_2311_03344.*` / `Combinatorics.*`) | Notes |
|:--- |:--- |:--- |
| Definition 1.1 (`B`-subspace, $\mathrm{Mc}$) | `Combinatorics.IsBoxSubspace`, `Combinatorics.coveringNumber` | In `SliceRank/Covering.lean` |
| Definition 1.2 (`R`-rank, slice rank) | `Combinatorics.partitionRank`, `Combinatorics.sliceRank` | In `SliceRank/Basic.lean` |
| Proposition 1.3 (Sawin--Tao connection) | `sliceRank_eq_sliceCoveringNumber_of_subset_antichain` | Proved via `SawinTao.lean` |
| Proposition 2.1 (Diagonal sum) | `coveringNumber_union_of_isDiagonalSum` | Additivity when `Finset.univ ∉ M` |
| Proposition 2.2(i) (Subspace covering) | `coveringNumber_of_isBoxSubspace`, `coveringNumber_of_isBoxSubspace_const_card` | Exact product & equal-size formulas |
| Proposition 2.2(ii) (Family meet) | `coveringNumber_familyMeet_le` | Submultiplicativity under `familyMeet` |
| Theorem 2.3 (Linear restriction bound) | `exists_boxRestrict_coveringNumber_ge` | Coordinate sizes `≤ l` |
| Theorem 2.4 (Off-diagonal restriction) | `exists_pairwiseDisjoint_boxRestrict_coveringNumber_ge` | Pairwise-disjoint coordinate subsets |
| Theorem 2.5 (Decomposition count) | `card_coveringDecompositions_le` | Bound `≤ (|M| l^d)^l` |
| Example 2.6 (Diagonal lattice count) | `card_coveringDecompositions_diagonalLatticeSubset`, `_of_two_le` | See `## Formalization Notes` for $l=1, n_i=1$ |
| Theorem 2.7 (Same-covering restriction) | `exists_boxRestrict_same_coveringNumber_ge`, `_d_eq_one` | See `## Formalization Notes` for $d=1$ |
| Corollary 2.8(i)–(iii) (Sparse tensors) | `exists_boxRestrict_sliceRank_ge`, `exists_pairwiseDisjoint_boxRestrict_sliceRank_ge`, `exists_boxRestrict_same_sliceRank_ge` | Over arbitrary fields for $d \ge 2$ |
| Lemma 3.1 ($M$-independence bound) | `coveringNumber_le_card_mul_familyIndependenceNumber` | See `## Formalization Notes` (`Mc(A)` vs `\|A\|`) |
| Lemma 3.2 (Off-diagonal probabilistic) | `exists_pairwiseDisjoint_card_boxRestrict_ge` | Double-counting over colorings |
| Proposition 4.1 (Bounded size) | `card_le_pow_mul_coveringNumber_of_subspace_bound` | Descending-subspaces induction |
