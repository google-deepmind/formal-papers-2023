# `arXiv:2310.07655` — On the Diameter of Semigroups of Transformations and Partitions

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of *On the diameter of semigroups of transformations and partitions*
by James East, Victoria Gould, Craig Miller, Thomas Quinn‐Gregson, and Nik Ruškuc, inside
`namespace Papers.arxiv_2310_07655`. Every result in the paper—all numbered lemmas, propositions,
theorems, corollaries, remarks, Table 1, and Table 2—is proved in full from **standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero `sorry`s.

## Formalization Notes

### Source Notes (`arXiv:2310.07655`)

All numbered definitions, lemmas, propositions, theorems, corollaries, Table 1, and Table 2 in
`arXiv:2310.07655` hold as stated and are formalized verbatim from standard Lean axioms.

During line-by-line formalization, one passing remark in connecting prose was found to require an
additional multiplicative-closure hypothesis:

### 1. Multiplicative Closure in the Prose Remark Before Theorem 4.14

- **Location**: Section 4 (`arXiv:2310.07655v2`), between Proposition 4.13 and Theorem 4.14:
  > *"Note that the set $\mathcal{S}\mathit{urj}_X \setminus \mathcal{DBL}_X$ is not a subsemigroup
  > of $\mathcal{S}\mathit{urj}_X$ (in contrast to the situation for $\mathcal{I}\mathit{nj}_X$,
  > where $\mathcal{I}\mathit{nj}_X \setminus \mathcal{BL}_X$ is a subsemigroup). However, for a
  > subsemigroup $S$ of $\mathcal{S}\mathit{urj}_X$, if $S \setminus \mathcal{DBL}_X$ is finite and
  > non-empty then it is a subgroup of $\mathcal{S}_X$."*

- **Counterexample under all standing hypotheses**: Let $X$ be any infinite set, pick distinct
  $x_0, x_1 \in X$, and partition $X \setminus \{x_1\} = \bigsqcup_{y \in X \setminus \{x_0\}} A_y$
  into pairwise disjoint subsets $A_y$ with $|A_y| = |X|$. Define $\alpha \in \mathcal{T}_X$ by
  $x_1 \alpha = x_0$ and $A_y \alpha = \{y\}$ for each $y \neq x_0$. Then:
  1. $x_0 \alpha^{-1} = \{x_1\}$ has cardinality $1 < |X|$ while $y \alpha^{-1} = A_y$ has
     cardinality $|X|$ for $y \neq x_0$, so $\alpha \in \mathcal{S}\mathit{urj}_X \setminus
     (\mathcal{DBL}_X \cup \mathcal{S}_X)$.
  2. $x_0 (\alpha^2)^{-1} = x_1 \alpha^{-1} = A_{x_1}$ has cardinality $|X|$, and for every
     $z \neq x_0$, picking $w \in A_z \setminus \{x_0\}$ yields $A_w \subseteq z (\alpha^2)^{-1}$
     of cardinality $|X|$; hence $\alpha^2 \in \mathcal{DBL}_X$.
  3. Because $\mathcal{DBL}_X$ is a two-sided ideal of $\mathcal{S}\mathit{urj}_X$ and
     $\alpha^2 \in \mathcal{DBL}_X$, the union $S = \{\alpha\} \cup \mathcal{DBL}_X$ is a
     subsemigroup of $\mathcal{S}\mathit{urj}_X$ whose complement $S \setminus \mathcal{DBL}_X =
     \{\alpha\}$ is finite (of cardinality $1$) and non-empty, yet $\alpha \notin \mathcal{S}_X$
     and $S \setminus \mathcal{DBL}_X$ is not closed under multiplication.

- **Impact on downstream results**: **None.** No numbered lemma, proposition, theorem, or corollary
  in `arXiv:2310.07655` invokes this prose remark; in particular, Theorem 4.14 explicitly assumes a
  finite subgroup $G \le \mathcal{S}_X$ and considers $G \cup \mathcal{DBL}_X$.

- **Formalized disproof and sharp repair** (`Papers/arxiv_2310_07655/SurjectiveLeftDiameter.lean`):
  - `exists_subsemigroup_le_surjSubmonoid_finite_diff_dualBaerLevi_not_sym`: constructs the
    subsemigroup $S = \{\alpha\} \cup \mathcal{DBL}_X \le \mathcal{S}\mathit{urj}_X$ on every
    `[Infinite X]`, with concrete instantiation `counterexample_surj_diff_dualBaerLevi_nat` on
    `X = ℕ`.
  - `mem_symSubmonoid_and_inv_mem_of_finite_mulClosed_diffDualBaerLevi`: proves from standard Lean
    axioms that if $S \le \mathcal{S}\mathit{urj}_X$ has $S \setminus \mathcal{DBL}_X$ finite,
    non-empty, **and closed under multiplication**, then $S \setminus \mathcal{DBL}_X$ is indeed a
    finite subgroup of $\mathcal{S}_X$ (by left cancellation in $\mathcal{S}\mathit{urj}_X$,
    `surjSubmonoid_mul_left_cancel`).

## Source & Attribution

- **Title**: *On the diameter of semigroups of transformations and partitions*
- **Author(s)**: James East, Victoria Gould, Craig Miller, Thomas Quinn‐Gregson, Nik Ruškuc
- **Copyright**: Copyright © 2023–2024 James East, Victoria Gould, Craig Miller, Thomas Quinn‐Gregson, Nik Ruškuc (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07655 (`arXiv:2310.07655v2`, 2023); published in *Journal of the London Mathematical Society* (2024), DOI: https://doi.org/10.1112/jlms.12944
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview & Canonical Carriers

For a semigroup $S$ with universal right congruence $\omega_S^r = S \times S$ and a generating set
$U \subseteq \omega_S^r$, the distance $d_r(a, b; U)$ between $a, b \in S$ is the minimum length of
a $U$-sequence connecting $a$ to $b$ in the right congruence generated by $U$. The relative right
diameter is $D_r(S, U) = \sup_{a, b \in S} d_r(a, b; U) \in \mathbb{N}_\infty$, and when
$\omega_S^r$ is finitely generated, the **right diameter** of $S$ is
$D_r(S) = \min \{ D_r(S, U) : U \subseteq \omega_S^r \text{ finite},\, \langle U \rangle_r = \omega_S^r \}$
(defaulting to $\top \in \mathbb{N}_\infty$ when $\omega_S^r$ is not finitely generated). Left
congruences, left distances, and the **left diameter** $D_l(S)$ are defined dually and related via
the opposite semigroup $S^{\mathrm{op}}$ (`MulOpposite S`).

Following the paper's diagrammatic left-to-right composition convention ($x(\alpha\beta) = (x\alpha)\beta$),
all carriers are built on canonical `Mathlib` and `PaperLib` structures:

- **Binary relations** $\mathcal{B}_X$: `BinaryRel X` (wrapping `SetRel X X` under `SetRel.comp` and
  converse involution `SetRel.inv`), with partial transformations $\mathcal{PT}_X$ as the submonoid
  `BinaryRel.PartialTransf X`.
- **Symmetric inverse monoid** $\mathcal{I}_X$: `InverseSemigroup.PartialPerm X` (wrapping `PEquiv X X`
  under diagrammatic `PEquiv.trans`).
- **Full transformation monoid** $\mathcal{T}_X$: `Transf X := (Function.End X)ᵐᵒᵖ`, so that
  `(α * β).toFn x = β.toFn (α.toFn x)`, embedding faithfully as a submonoid of `BinaryRel X`.
- **Submonoids and subsemigroups of $\mathcal{T}_X$**: $\mathcal{S}_X$ (`symSubmonoid`),
  $\mathcal{I}\mathit{nj}_X$ (`injSubmonoid`), $\mathcal{S}\mathit{urj}_X$ (`surjSubmonoid`),
  $\mathcal{F}_X$ (`finiteToOneSubmonoid`), $\mathcal{H}_X$ (`higginsSubmonoid`), $\mathcal{K}_X$
  (`kSubmonoid`), $\mathcal{T}_X \setminus \mathcal{I}\mathit{nj}_X$ (`nonInjSubsemigroup`),
  $\mathcal{T}_X \setminus \mathcal{S}\mathit{urj}_X$ (`nonSurjSubsemigroup`),
  $\mathcal{BL}_{X,q}$ / $\mathcal{BL}_X$ (`baerLeviSubsemigroup`, `baerLevi`),
  $\mathcal{BL}_X^1$, $G \cup \mathcal{BL}_X$, $\mathcal{S}_X \cup \mathcal{BL}_X$,
  $\mathcal{DBL}_{X,q}$ / $\mathcal{DBL}_X$ (`dualBaerLeviSubsemigroup`, `dualBaerLevi`),
  $\mathcal{DBL}_X^1$, $G \cup \mathcal{DBL}_X$, and $\mathcal{S}_X \cup \mathcal{DBL}_X$.
- **Partition and partial Brauer monoids** $\mathcal{P}_X$, $\mathcal{PB}_X$: `PartitionMonoid X`
  (wrapping `Setoid (X ⊕ X)` with three-row product graph $\Pi(\alpha, \beta)$ on `RowVertex X`,
  identity $\{\{x, x'\} : x \in X\}$, and upside-down `StarMul` involution) and
  `partialBrauerSubmonoid X` (blocks of cardinality at most `2`).

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2310_07655/` | Umbrella module re-exporting all submodules |
| `Papers/arxiv_2310_07655/Diameter.lean` | Section 2.1: right congruences, `USeq`, Lemma 2.1, `rightDist`, `rightDiamOf`, `rightDiameter` (Definition 2.2), Lemma 2.3, `MulEquiv` invariance, Dandan et al. Lemma 2.5 |
| `Papers/arxiv_2310_07655/DiameterDuals.lean` | Section 2.1: left congruences, `LSeq`, `MulOpposite` duality (`mulOpEquiv`), Lemma 2.4, Corollary 2.5, and left duals |
| `Papers/arxiv_2310_07655/DiagonalActs.lean` | Sections 2.1 & 2.3: $\mathcal{L}^*$- and $\mathcal{R}^*$-simplicity, Proposition 2.6, Remark 2.7 (group remark), diagonal acts, Proposition 2.10 |
| `Papers/arxiv_2310_07655/TransformationSemigroups.lean` | Section 2.2: `BinaryRel X`, `PartialTransf X`, `PartialPerm X`, `Transf X`, all classical transformation submonoids/subsemigroups, Clifford–Preston Theorem 8.2, Chen's Theorem 3, bisimplicity of $\mathcal{H}_X$ |
| `Papers/arxiv_2310_07655/ClassicalDiagonalActs.lean` | Sections 2.2 & 2.3: $\kappa$-transitivity (`IsCardTransitive`) and finite transitivity (`IsFinitelyTransitive`, Definition 2.8 & Remark 2.9), Gallagher–Ruškuc $\widehat{\alpha},\widehat{\beta},\widehat{\gamma}$ and $\widetilde{\alpha},\widetilde{\beta},\widetilde{\gamma}$, Table 2 |
| `Papers/arxiv_2310_07655/RightDiameter.lean` | Section 3 (part 1): Green's $\mathcal{R}(=\mathcal{J})$-order on $\mathcal{I}\mathit{nj}_X$, Theorem 3.1, Proposition 3.2, Theorem 3.3, Remark 3.4, Theorem 3.5, $(\widehat{\alpha},\widehat{\beta},k)$-inducing sequences (Definition 3.6, Lemma 3.7, Proposition 3.8), Theorem 3.9, Corollary 3.10 (Higgins universal embedding), Theorem 3.11 ($D_r(\mathcal{T}_X \setminus \mathcal{S}\mathit{urj}_X) = 2$), Lemma 3.12 |
| `Papers/arxiv_2310_07655/InjectiveRightDiameter.lean` | Section 3 (part 2): Proposition 3.13, Theorem 3.14, Proposition 3.15, Theorem 3.16, Theorem 3.17, Remark 3.18 on $\bigcup_{q \in I} \mathcal{BL}_{X,q}$ |
| `Papers/arxiv_2310_07655/LeftDiameter.lean` | Section 4 (part 1): Theorem 4.1, Proposition 4.2, Lemma 4.3, Theorem 4.4, Remark 4.5, $(\widetilde{\alpha},\widetilde{\beta},k)$-inducing sequences (Definition 4.6, Lemma 4.7, Proposition 4.8), Theorem 4.9 ($D_l(\mathcal{T}_X \setminus \mathcal{I}\mathit{nj}_X) = 2$), Lemma 4.10, Theorem 4.11 |
| `Papers/arxiv_2310_07655/SurjectiveLeftDiameter.lean` | Section 4 (part 2): Lemma 4.12, Proposition 4.13, counterexample & repair for the prose remark before Theorem 4.14, Theorem 4.14, Proposition 4.16, Theorem 4.17, Proposition 4.18 |
| `Papers/arxiv_2310_07655/PartitionMonoids.lean` | Section 5 & Table 1: `PartitionMonoid X`, `partialBrauerSubmonoid X`, Theorem 5.1, `table1_master_diameters`, concrete witnesses on `ℕ` and `Set ℕ` |

## Source-to-Lean Correspondence

| Paper Reference | Description | Lean Declaration(s) |
| :--- | :--- | :--- |
| Lemma 2.1 | $U$-sequence characterization of $\langle U \rangle_r$ | `mem_rightCongen_iff_exists_uSeq`, `mem_leftCongen_iff_exists_lSeq` |
| Lemma 2.3 | $S^r$ f.g. when $\omega_S^r$ is f.g. | `isRightIdealFG_of_isRightUniversalFG`, `isLeftIdealFG_of_isLeftUniversalFG` |
| Lemma 2.4 | Right/left ideal preservation & $+2$ diameter bound | `isRightUniversalFG_and_diameter_le_of_rightIdeal`, `isLeftUniversalFG_and_diameter_le_of_leftIdeal` |
| Corollary 2.5 | Left/right zeros imply $D_r(S) \le 2$ / $D_l(S) \le 2$ | `isRightUniversalFG_and_diameter_le_two_of_isLeftZero`, `isLeftUniversalFG_and_diameter_le_two_of_isRightZero` |
| Section 2.1 (Dandan et al., Lemma 2.5) | Finite $S$ has $D_r(S,U) < \top \iff \langle U \rangle_r = \omega_S^r$ | `rightDiamOf_lt_top_iff_of_finite`, `rightDiameter_le_one_of_finite` |
| Proposition 2.6 | $\mathcal{L}^*$- / $\mathcal{R}^*$-simple countability & finiteness equivalences | `countable_iff_isRightUniversalCG_of_isLStarSimple`, `countable_of_isLStarSimple_isRightUniversalFG`, `finite_iff_rightDiameter_lt_top_of_isLStarSimple` (+ duals) |
| Remark 2.7 | F.g. infinite group $G$ has $\omega_G^r$ f.g. and $D_r(G) = \top$ | `isRightUniversalFG_of_group_fg`, `rightDiameter_eq_top_of_infinite_group` |
| Section 2.2 | Clifford–Preston Thm. 8.2, Chen Thm. 3, Green's orders on $\mathcal{I}\mathit{nj}_X$ & $\mathcal{S}\mathit{urj}_X$, bisimplicity of $\mathcal{H}_X$ | `baerLeviSubsemigroup_properties`, `dualBaerLeviSubsemigroup_properties`, `injSubmonoid_rightIdeal_iff_card`, `baerLevi_minimal_rightIdeal_injSubmonoid`, `dualBaerLevi_minimal_leftIdeal_surjSubmonoid`, `isBisimple_higginsSubmonoid` |
| Proposition 2.10 | Diagonal act f.g. $\iff D_r(S) = 1$ (resp. $D_l(S) = 1$) | `isDiagonalRightFG_iff_rightDiameter_eq_one`, `isDiagonalLeftFG_iff_leftDiameter_eq_one` |
| Table 2 | Diagonal acts of all 10 classical families | `binaryRel_diagonalActs_and_diameters`, `partialTransf_diagonalActs_and_diameters`, `partialPerm_diagonalActs_and_diameters`, `transf_diagonalActs_and_diameters`, `finiteToOneSubmonoid_diagonalRight_and_diameter`, `not_isDiagonalActsFG_of_infinite_le_injSubmonoid`, `not_isDiagonalActsFG_of_infinite_le_surjSubmonoid`, `not_isDiagonalActsFG_nonInjSubsemigroup`, `not_isDiagonalActsFG_nonSurjSubsemigroup` |
| Theorem 3.1 | Finitely transitive $S \le \mathcal{T}_X \setminus \mathcal{I}\mathit{nj}_X \implies S^r$ not f.g. | `not_isRightIdealFG_of_isFinitelyTransitive_le_nonInj`, `nonInjSubsemigroup_not_isRightIdealFG` |
| Proposition 3.2 | $\omega_S^r$ generated by $U \times U \implies \exists \sigma \in \Sigma(U),\, 1_X \subseteq \sigma$ | `exists_sigmaRight_le_of_isRightUniversalSetGen` |
| Theorem 3.3 & Remark 3.4 | $\aleph_0$-transitive $S \le \mathcal{K}_X \implies \omega_S^r$ not c.g./f.g., $D_r(S) = \top$ | `not_isRightUniversalCG_of_aleph0_transitive_le_kSubmonoid`, `not_isRightUniversalFG_of_aleph0_transitive_le_kSubmonoid` |
| Theorem 3.5 | $S \le \mathcal{S}\mathit{urj}_X$ with $\omega_S^r$ f.g. is countable | `countable_of_le_surjSubmonoid_isRightUniversalFG`, `surjSubmonoid_not_isRightUniversalFG` |
| Lemma 3.7 & Proposition 3.8 | $(\widehat{\alpha},\widehat{\beta},k)$-inducing sequences & $D_r(S) \le n$ | `hasRightInducingSeq_iff_strictHatRightSeq`, `isRightUniversalGen_and_diameter_le_of_inducing` |
| Theorem 3.9 & Corollary 3.10 | Diagonal right act of $\mathcal{H}_X$ monogenic ($D_r(\mathcal{H}_X) = 1$) & universal embedding | `higginsSubmonoid_diagonalRight_and_diameter`, `exists_embedding_bisimple_monoid_diagonalRightMonogenic` |
| Theorem 3.11 | $D_r(\mathcal{T}_X \setminus \mathcal{S}\mathit{urj}_X) = 2$ | `rightDiameter_nonSurjSubsemigroup` |
| Lemma 3.12 | Length-$2$ $(\widehat{\alpha},\widehat{\beta})$-sequences in $\mathcal{BL}_X$ | `exists_strictHatRightSeq_two_baerLevi` |
| Proposition 3.13 | 4-way TFAE for $D_r(S) \in \{3, 4\}$ on $S \le \mathcal{I}\mathit{nj}_X$ | `injSubmonoid_subsemigroup_rightDiameter_tfae` |
| Theorem 3.14 | $D_r(S) = 3$ when $\mathcal{BL}_X \le S \le \mathcal{I}\mathit{nj}_X$ and $S \setminus \mathcal{BL}_X$ finite | `rightDiameter_eq_three_of_baerLevi_le_finite_diff`, `rightDiameter_baerLevi`, `rightDiameter_baerLeviWithOne`, `rightDiameter_groupUnionBaerLevi_of_finite` |
| Proposition 3.15 | Finitely transitive subsemigroup of $S \setminus \mathcal{BL}_X \implies D_r(S) \ge 4$ | `four_le_rightDiameter_of_diffBaerLevi_finitelyTransitive` |
| Theorem 3.16, Theorem 3.17 & Remark 3.18 | 4-way TFAE for $D_r(S) = 4$; $D_r(\mathcal{S}_X \cup \mathcal{BL}_X) = D_r(\mathcal{I}\mathit{nj}_X) = 4$ | `rightDiameter_eq_four_of_diffBaerLevi_cardTransitive_tfae`, `rightDiameter_eq_four_of_sym_le_inj_tfae`, `rightDiameter_symUnionBaerLevi`, `rightDiameter_injSubmonoid`, `unionBaerLeviSubsemigroup_rightDiameter_eq_four` |
| Theorem 4.1 | Finitely transitive $S \le \mathcal{T}_X \setminus \mathcal{S}\mathit{urj}_X \implies S^l$ not f.g. | `not_isLeftIdealFG_of_isFinitelyTransitive_le_nonSurj`, `nonSurjSubsemigroup_not_isLeftIdealFG` |
| Proposition 4.2 & Lemma 4.3 | $\Sigma'(U)$ criterion for non-c.g./non-f.g. $\omega_S^l$ | `exists_le_sigmaLeft_of_isLeftUniversalSetGen`, `not_isLeftUniversalCG_of_sigmaLeft_compl_infinite`, `not_isLeftUniversalFG_of_sigmaLeft_compl_infinite` |
| Theorem 4.4 & Remark 4.5 | $\aleph_0$-transitive $S \le \mathcal{H}_X \implies \omega_S^l$ not c.g./f.g., $D_l(S) = \top$ | `not_isLeftUniversalCG_of_aleph0_transitive_le_higginsSubmonoid`, `not_isLeftUniversalFG_of_aleph0_transitive_le_higginsSubmonoid`, `higgins_family_not_isLeftUniversalFG`, `dualBaerLeviSubsemigroup_not_isLeftUniversalFG_of_lt` |
| Lemma 4.7, Proposition 4.8 & Theorem 4.9 | $(\widetilde{\alpha},\widetilde{\beta},k)$-inducing sequences & $D_l(\mathcal{T}_X \setminus \mathcal{I}\mathit{nj}_X) = 2$ | `strictTildeLeftSeq_of_hasLeftInducingSeq`, `isLeftUniversalGen_and_diameter_le_of_inducing`, `leftDiameter_nonInjSubsemigroup` |
| Lemma 4.10 & Theorem 4.11 | Common $\mathcal{DBL}$-refinement & $D_l(\mathcal{DBL}_X) = 2$ | `exists_dblPartition_refining_pair`, `leftDiameter_dualBaerLevi`, `exists_strictTildeLeftSeq_two_dualBaerLevi` |
| Lemma 4.12 & Proposition 4.13 | Colarge fiber extensions & $D_l(S) \in \{3, 4\}$ for $\mathcal{DBL}_X^1 \le S \le \mathcal{S}\mathit{urj}_X$ | `subsingleton_not_isColarge_union_fiber`, `lem_colarge_iUnion_fiber`, `prop_dblWithOne_le_surjSubmonoid_leftDiameter` |
| Prose remark before Theorem 4.14 | Counterexample ($S = \{\alpha\} \cup \mathcal{DBL}_X$, $\alpha^2 \in \mathcal{DBL}_X$) & sharp repair | `exists_subsemigroup_le_surjSubmonoid_finite_diff_dualBaerLevi_not_sym`, `mem_symSubmonoid_and_inv_mem_of_finite_mulClosed_diffDualBaerLevi` (see `## Formalization Notes`) |
| Theorem 4.14 | $D_l(G \cup \mathcal{DBL}_X) = 3$ for finite $G \le \mathcal{S}_X$; $D_l(\mathcal{DBL}_X^1) = 3$ | `leftDiameter_groupUnionDualBaerLevi_of_finite`, `leftDiameter_dualBaerLeviWithOne` |
| Proposition 4.16 & Theorem 4.17 | $D_l(S) \ge 4$ when $\mathcal{S}_X \le S \le \mathcal{S}\mathit{urj}_X$; $D_l(\mathcal{S}_X \cup \mathcal{DBL}_X) = D_l(\mathcal{S}\mathit{urj}_X) = 4$ | `four_le_leftDiameter_of_symSubmonoid_le_surj`, `leftDiameter_eq_four_of_symUnionDualBaerLevi_le_surj`, `leftDiameter_symUnionDualBaerLevi`, `leftDiameter_surjSubmonoid` |
| Proposition 4.18 | $\mathcal{DBL}_X \subseteq S \iff \exists \alpha \in S,\, k(\alpha) = |X|$ | `dualBaerLevi_le_iff_exists_howieKCard_eq`, `surj_submonoid_diameter_implications` |
| Theorem 5.1 | Monogenic diagonal acts & $D_r = D_l = 1$ for $\mathcal{P}_X$ and $\mathcal{PB}_X$ | `partitionMonoid_diagonalActs_and_diameters`, `partialBrauerSubmonoid_diagonalActs_and_diameters` |
| Table 1 | Master Table 1 summary & concrete witnesses on `ℕ` and `Set ℕ` | `table1_master_diameters`, `table1_witness_nat`, `table1_witness_set_nat_strict_q` |
