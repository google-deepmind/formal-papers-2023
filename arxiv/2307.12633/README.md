# Commuting and Product-Zero Probability in Finite Rings (`arXiv:2307.12633v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A complete Lean 4 formalization of Pavel Shumyatsky and Matteo Vannacci, *Commuting and
product-zero probability in finite rings* (`arXiv:2307.12633v1`), proved under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical statement discrepancies identified between the compiled LaTeX
source `main.tex` (`arXiv:2307.12633v1`, Pavel Shumyatsky and
Matteo Vannacci, *Commuting and product-zero probability in finite rings*) and their exact
formalizations in `Papers/arxiv_2307_12633/`.

### 1. Gustafson's $5/8$ Threshold in the Introduction (`main.tex`, lines 102--104)

- **Compiled source statement**: In the Introduction (`main.tex`, lines 102--104), Gustafson's
  theorem is stated with a non-strict inequality: *"Let $G$ be a finite group such that
  $\mathrm{cp}(G) \ge 5/8$. Then, $G$ is abelian."*
- **Note**: Equality $\mathrm{cp}(G) = 5/8$ is attained by non-abelian finite
  groups (specifically, finite groups $G$ with central quotient $G / Z(G) \cong C_2 \times C_2$,
  such as the dihedral group $D_4$ of order $8$ and the quaternion group $Q_8$). Gustafson's
  theorem requires the strict inequality $\mathrm{cp}(G) > 5/8$.
- **Formalization & counterexample**:
  - `Papers.arxiv_2307_12633.gustafson_isMulCommutative_of_five_eighths_lt` proves the sharp
    strict bound `5 / 8 < commProb G → IsMulCommutative G`.
  - `Papers.arxiv_2307_12633.dihedralGroup_four_ge_five_eighths_not_isMulCommutative` exhibits
    `DihedralGroup 4` ($D_4$) as a finite non-abelian counterexample satisfying
    `5 / 8 ≤ commProb (DihedralGroup 4)` (in fact `commProb (DihedralGroup 4) = 5 / 8`) and
    `¬ IsMulCommutative (DihedralGroup 4)`.
  - This discrepancy does not affect any subsequent theorem in the paper, as Theorem 1.1,
    Corollary 1.2, and Theorem 1.3 do not invoke Gustafson's theorem.

### 2. One-Sided vs. Two-Sided Annihilator Index Bounds (`main.tex`, lines 183, 185--195, 216)

- **Compiled source statement**: Section 3 (`main.tex`, line 183) defines $\mathrm{Ann}(S) =
  \{y \in R \mid s y = 0 \text{ for all } s \in S\}$ as the *right* annihilator. Proposition 3.1
  (`main.tex`, lines 185--187) then states: *"Let $R$ be a ring such that the index of
  $\mathrm{Ann}(x)$ in $R$ is at most $n$ for all $x \in R$. Then $R^2$ has $n$-bounded order."*
  In the proof (`main.tex`, line 190), writing $a R = \{a b_1, \dots, a b_n\}$ and setting
  $C = \mathrm{Ann}(b_1, \dots, b_n)$, the text asserts that $x \in C$ implies $(a + x) b_i = a b_i$,
  and the remark at `main.tex`, line 216 asserts that right-annihilators have $n$-bounded index if
  and only if left-annihilators have $n$-bounded index.
- **Note**: Because $C = \mathrm{Ann}_{\mathrm{R}}(b_1, \dots, b_n)$ means
  $b_i x = 0$ rather than $x b_i = 0$, the product $(a + x) b_i = a b_i + x b_i$ need not equal
  $a b_i$ in a non-commutative ring. Consequently, neither a right-annihilator index bound alone nor
  a left-annihilator index bound alone controls $|R^2|$ or the opposite-sided annihilator indices,
  even for finite associative rings.
- **Formalization & counterexample**:
  - For each $N \in \mathbb{N}$, `Papers.arxiv_2307_12633.RightBoundedUnboundedSquareRing N`
    constructs the finite associative non-unital ring on $(\mathbb{F}_2^N \times \mathbb{F}_2, +)$
    with multiplication $(u, c) \cdot (v, d) = (d \cdot u, c \cdot d)$ (realized concretely by
    $(N+1) \times (N+1)$ matrices $\bigl(\begin{smallmatrix} 0 & u^T \\ 0 & c \end{smallmatrix}\bigr)$
    over $\mathbb{F}_2$). Its cardinality is $2^{N+1}$, every element $x$ satisfies
    $[R : \mathrm{Ann}_{\mathrm{R}}(x)] \le 2$
    (`rightAnnihilator_index_le_two_rightBoundedUnboundedSquareRing`), yet $|R^2| = 2^{N+1}$
    (`card_ringSquareSet_rightBoundedUnboundedSquareRing`) and
    $[R : \mathrm{Ann}_{\mathrm{L}}((0, 1))] = 2^{N+1}$
    (`leftAnnihilator_index_rightBoundedUnboundedSquareRing`) grow without bound as $N \to \infty$.
  - `Papers.arxiv_2307_12633.counterexample_right_only_prop_bounded_square_ring` (and its dual
    `counterexample_left_only_prop_bounded_square_ring`) provides a formal counterexample to the one-sided statement
    of Proposition 3.1 and the symmetry claim at `main.tex`, line 216 for every candidate bound
    function.
  - `Papers.arxiv_2307_12633.prop_bounded_square_ring` and `prop_bounded_square_ring_finite`
    prove the amended Proposition 3.1 (`|R^2| ≤ n ^ (n ^ n + 1)`) when both left and right
    annihilators of singletons have index at most $n$.
  - **Theorem 1.3 (`thm_zero_exists_bound`, `thm_zero_ring`) holds unconditionally as stated**:
    because $\mathrm{zp}(R)$ counts ordered pairs $(x, y)$ with $x y = 0$, the fiberwise sum
    $|R|^2\,\mathrm{zp}(R) = \sum_x |\mathrm{Ann}_{\mathrm{R}}(x)| = \sum_y |\mathrm{Ann}_{\mathrm{L}}(y)|$
    is symmetric between left and right annihilators, yielding an additive subgroup $B$ of
    $\varepsilon$-bounded index on which *both* left and right annihilators have $\varepsilon$-bounded
    index.

### 3. Quantifier Domain in the Proof of Lemma 3.2 (`main.tex`, line 210)

- **Compiled source statement**: In the proof of Lemma 3.2 (`main.tex`, line 210), when testing
  whether a right ideal $B$ of $R$ is already a two-sided ideal, the text states: *"If $B$ is a
  two-sided ideal, we have nothing to prove so assume that there is $y \in B$ such that
  $y B \not\subseteq B$."*
- **Note**: A right ideal $B$ is closed under $B \cdot B \subseteq B \cdot R \subseteq B$,
  so $y B \subseteq B$ holds automatically for all $y \in B$; being a two-sided ideal requires
  $y B \subseteq B$ for all $y \in R$, so the existential witness must be $y \in R$ with
  $y B \not\subseteq B$.
- **Formalization**: `Papers.arxiv_2307_12633.lem_two_sided_right` (and `lem_two_sided_left`)
  formalizes Lemma 3.2 under the exact compiled hypotheses ($[R : B] \le n$ and $|B^2| \le n$),
  using `y : R` with `∃ b ∈ B, y * b ∉ B` and the direct ideal-square bound
  $|(B + y B)^2| \le |B^2|^4$ to complete the inductive enlargement cleanly.

## Source & Attribution

- **Title**: *Commuting and product-zero probability in finite rings*
- **Author(s)**: Pavel Shumyatsky, Matteo Vannacci
- **Copyright**: Copyright © 2023 Pavel Shumyatsky, Matteo Vannacci (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.12633 (`arXiv:2307.12633v1`); arXiv math.RA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

For a finite associative ring $R$ (or finite Lie ring $L$), the **commuting probability**
$\mathrm{cp}(R)$ is the proportion of ordered pairs $(x, y) \in R \times R$ satisfying
$[x, y] = x y - y x = 0$, and the **product-zero probability** $\mathrm{zp}(R)$ is the proportion
of ordered pairs $(x, y) \in R \times R$ satisfying $x y = 0$. Extending Peter M. Neumann's 1989
theorem on finite groups with bounded-away-from-zero commuting probability, Shumyatsky and Vannacci
establish structural analogues for finite Lie rings and finite associative rings:

1. **Theorem 1.1 (`thm_commuting_exists_bound`, `thm_commuting_explicit`)**: If $L$ is a finite
   Lie ring with $\mathrm{cp}(L) = \varepsilon$, there exists a Lie ideal $D \trianglelefteq L$
   such that both the additive index $[L : D]$ and the order $|[D, D]|$ of the commutator ideal are
   bounded explicitly in terms of $\varepsilon$.
2. **Corollary 1.2 (`cor_commuting_exists_bound`, `cor_commuting_explicit`)**: Applying Theorem 1.1
   to the commutator Lie ring $(R, [\cdot, \cdot])$ of a finite associative ring $R$ with
   $\mathrm{cp}(R) = \varepsilon$ yields a Lie ideal $D \subseteq R$ of $\varepsilon$-bounded
   additive index with $|[D, D]|$ $\varepsilon$-bounded.
3. **Theorem 1.3 (`thm_zero_exists_bound`, `thm_zero_ring`)**: If $R$ is a finite associative ring
   with $\mathrm{zp}(R) = \varepsilon$, there exists a two-sided ideal $D \trianglelefteq R$ such
   that the additive index $[R : D]$, the cardinality $|D^2|$ of the set of pairwise products
   $d_1 d_2$ ($d_1, d_2 \in D$), and the cardinality of the two-sided ideal generated by $D^2$ are
   all bounded explicitly in terms of $\varepsilon$.

## Module Map

- **`Papers/arxiv_2307_12633/`**: Top-level umbrella importing both paper modules below.
- **`Papers/arxiv_2307_12633/CommutingProbability.lean`**:
  - Gustafson's $5/8$ theorem (`gustafson_isMulCommutative_of_five_eighths_lt`) and the `DihedralGroup 4`
    sharpness witness at $\mathrm{cp}(D_4) = 5/8$ (`dihedralGroup_four_ge_five_eighths_not_isMulCommutative`).
  - P. M. Neumann's 1989 theorem for finite groups (`pNeumann_finite_group_explicit`,
    `pNeumann_finite_group_exists_bound`), proved via Eberhard's generation lemma and B. H.
    Neumann's bounded-centralizer theorem.
  - Proposition 2.1 (`finite_and_natCard_commutator_top_le_of_forall_index_centralizer_le`,
    `natCard_commutator_top_le_of_forall_index_centralizer_le`), Lemma 2.2
    (`eberhard_addSubgroup_closure_eq_nsmul`, `eberhard_subgroup_closure_eq_pow`), Theorem 1.1
    (`thm_commuting_explicit`, `thm_commuting_exists_bound`), Corollary 1.2
    (`cor_commuting_nonUnital_explicit`, `cor_commuting_explicit`, `cor_commuting_exists_bound`),
    quantitative converses (`lieRing_commProb_ge_of_ideal_index_and_commutator_le`,
    `ring_commProb_ge_of_lieIdeal_index_and_commutator_le`), and a non-abelian finite witness on
    $M_2(\mathbb{F}_2)$ (`matrix_fin_two_zmod_two_commProb_witness`).
- **`Papers/arxiv_2307_12633/ZeroProbability.lean`**:
  - Product-square sets `ringSquareSet` and generated two-sided ideals
    (`twoSidedIdeal_span_ringSquareSet_eq_addSubgroup_closure`,
    `twoSidedIdeal_span_ringSquareSet_card_le`).
  - Proposition 3.1 for rings with bounded left and right annihilator indices
    (`prop_bounded_square_ring`, `prop_bounded_square_ring_finite`).
  - Lemma 3.2 one-sided to two-sided ideal promotion (`lem_two_sided_right`, `lem_two_sided_left`),
    Theorem 1.3 (`thm_zero_explicit`, `thm_zero_exists_bound`, `thm_zero_ring`), quantitative
    converses (`ring_zeroProb_ge_of_twoSidedIdeal_index_and_square_le`), and concrete finite ring
    witnesses (`zmod_four_zeroProb_witness`, `strictlyUpperTriangular2ZMod2_zeroProb_witness`,
    `mat2_zmod2_zeroProb_witness`).
- **`Papers/arxiv_2307_12633/ZeroProbabilityCounterexamples.lean`**:
  - Explicit family `RightBoundedUnboundedSquareRing N` of finite associative non-unital rings of
    cardinality `2 ^ (N + 1)` refuting one-sided annihilator index versions of Proposition 3.1
    (`counterexample_right_only_prop_bounded_square_ring`,
    `counterexample_left_only_prop_bounded_square_ring`).

## Paper-to-Lean Correspondence

| Compiled Source (`main.tex`) | Lean Declaration (`Papers.arxiv_2307_12633`) |
|:--- |:--- |
| Introduction: Gustafson's theorem (`main.tex:102--104`) | `gustafson_isMulCommutative_of_five_eighths_lt`, `dihedralGroup_four_ge_five_eighths_not_isMulCommutative` |
| Introduction: P. M. Neumann's theorem (`main.tex:107--109`) | `pNeumann_finite_group_explicit`, `pNeumann_finite_group_exists_bound` |
| Section 1: Theorem 1.1 | `thm_commuting_explicit`, `thm_commuting_exists_bound`, `thm_commuting_exists_bound_ge` |
| Section 1: Corollary 1.2 | `cor_commuting_nonUnital_explicit`, `cor_commuting_explicit`, `cor_commuting_exists_bound` |
| Section 1: Theorem 1.3 | `thm_zero_explicit`, `thm_zero_exists_bound`, `thm_zero_ring` |
| Section 1: Generated two-sided ideal remark (`main.tex:136`) | `twoSidedIdeal_span_ringSquareSet_eq_addSubgroup_closure`, `twoSidedIdeal_span_ringSquareSet_card_le` |
| Section 1: Converse remark (`main.tex:139`) | `lieRing_commProb_ge_of_ideal_index_and_commutator_le`, `ring_commProb_ge_of_lieIdeal_index_and_commutator_le`, `ring_zeroProb_ge_of_twoSidedIdeal_index_and_square_le` |
| Section 2: Proposition 2.1 | `finite_and_natCard_commutator_top_le_of_forall_index_centralizer_le`, `natCard_commutator_top_le_of_forall_index_centralizer_le` |
| Section 2: Lemma 2.2 | `eberhard_addSubgroup_closure_eq_nsmul`, `eberhard_subgroup_closure_eq_pow` |
| Section 3: Proposition 3.1 | `prop_bounded_square_ring`, `prop_bounded_square_ring_finite`, `counterexample_right_only_prop_bounded_square_ring` |
| Section 3: Lemma 3.2 | `lem_two_sided_right`, `lem_two_sided_left` |
