# A Simple Polynomial for a Transposition over Finite Fields

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of Amr Ali Abdulkader Al-Maktry, *"A simple polynomial for a transposition over
finite fields"*, `arXiv:2312.08921v1` (`Carlpol.tex`), proved
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Formalized source: Amr Ali Abdulkader Al-Maktry, *"A simple polynomial for a transposition over
finite fields"*, `arXiv:2312.08921v1` (`Carlpol.tex`).

### 1. Statement Discrepancy in Corollary 3 (containing Eq. (8), lines 127–133)

- **Source location**: `Carlpol.tex` (`arXiv:2312.08921v1`), lines 127–133 (Corollary 3 and
  Eq. `(8)`), under the standing assumptions of line 92 ($R$ a finite commutative
  local ring with maximal ideal $M \neq \{0\}$ and residue field $R / M = \mathbb{F}_q$, where
  $q > 2$ from Theorem 1).
- **Note**: Corollary 3 asserts that for any $a, b \in R$ with $a \not\equiv b \pmod{M}$
  and any $g, l \in R[x]$ satisfying $g(r) \not\equiv 0 \pmod{M}$ for every $r \in R$, the
  polynomial in Eq. `(8)`,
  $$h(x) = f_{a,b}(x) + (f'_{a,b}(x) + g(x))(x^q - x) + p l(x),$$
  represents an *odd* permutation of $R$. While Proposition 2 (Eq. `(7)`) guarantees that
  $h$ induces a permutation of $R$ whose reduction modulo $M$ is the transposition
  $(a + M\;\;b + M)$ on $R / M$ (an odd permutation of $R / M$), the lifted permutation on $R$
  itself need not be odd; its sign depends on $g$ and $R$.
- **Lean counterexample** (`Papers/arxiv_2312_08921/PermutationGroupAndErrata.lean`):
  - Take $R = \mathbb{Z}/9\mathbb{Z}$, a finite commutative local ring with nonzero maximal ideal
    $M = 3\mathbb{Z}/9\mathbb{Z} \neq \{0\}$ (`zmod_nine_maximalIdeal_ne_bot`) and residue field
    $\mathbb{F}_3$ of cardinality $q = 3 > 2$ (`zmod_nine_residueField_card`) and characteristic
    $p = 3$ (`zmod_nine_residueField_ringChar`).
  - Take $a = 0$, $b = 1$ (`zmod_nine_res_zero_ne_one`), $g(x) = 1$ (so $g(r) = 1 \notin M$ for
    all $r \in R$), and $l(x) = 0$.
  - Here $f_{0,1}(x) = 2x + 1$, $f'_{0,1}(x) = 2$, and $3(x^3 - x) = 0$ on $\mathbb{Z}/9\mathbb{Z}$,
    so $h(x) = 2x + 1 + 3(x^3 - x)$ evaluates identically to $2x + 1$ (`cor3LiftPoly_zmod_nine_eval`).
  - Its cycle decomposition on $\mathbb{Z}/9\mathbb{Z}$ is $(0\;1\;3\;7\;6\;4)(2\;5)(8)$, a
    product of a $6$-cycle and a $2$-cycle, which has even sign $+1 \neq -1$
    (`cor3LiftPoly_zmod_nine_sign`, `not_forall_cor3_odd_perm`).
  - Conversely, keeping all other data fixed and setting $g(x) = 2$ yields $h(x) = 4x^3 - 2x + 1$,
    which induces the $6$-cycle $(0\;1\;3\;4\;6\;7)$ of odd sign $-1$
    (`cor3LiftPoly_zmod_nine_two_sign`), demonstrating that parity on $R$ depends on $g$.
- **Amended formalization**:
  - `cor3LiftPoly_isPermutation`: $h$ is a permutation polynomial on $R$.
  - `toEquiv_map_residue_cor3LiftPoly` and `sign_residue_toEquiv_cor3LiftPoly`: the induced map on
    the residue field $R / M$ is the transposition $\mathrm{swap}(\bar{a}, \bar{b})$, which is
    always an odd permutation of $R / M$ (`Equiv.Perm.sign = -1`).

## Source & Attribution

- **Title**: *A simple polynomial for a transposition over finite fields*
- **Author(s)**: Amr Ali Abdulkader Al-Maktry
- **Copyright**: Copyright © 2023 Amr Ali Abdulkader Al-Maktry (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.08921 (`arXiv:2312.08921v1`); arXiv math.AC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Status

All formalizable definitions, theorems, lemmas, propositions, corollaries, examples, and the
closing open question from the compiled source (`arXiv:2312.08921v1`) are formalized in Lean with
standard axioms:

- **Degree-$(q - 2)$ transposition polynomials over finite fields**: Carlitz's degree-$(q - 2)^3$
  polynomial, Zieve's triple-composite construction, Martin's prime-field polynomial, the linear-factor
  product identity $\prod_{c \in \mathbb{F}_q \setminus \{0,1\}} (X - c) = \sum_{k=0}^{q-2} X^k$,
  and Theorem 1 (Eq. `(6)`) establishing that $f_{a,b}$ has
  degree $q - 2$ and induces the transposition $(a\;b)$ over any finite field of cardinality
  $q > 2$.
- **Permutation criteria and lifting over finite commutative local rings**: Lemma 1
  (Nöbauer–Nechaev derivative criterion) for finite commutative local rings with nonzero maximal ideal
  (alongside a `ZMod 3` sharpness witness for $M = \{0\}$), and Proposition 2
  (Eq. `(7)`) constructing permutation polynomials $f(x) + (f'(x) + g(x))(x^q - x) + p l(x)$.
- **Lifted transpositions, permutation groups, and Question 1**: lifted transposition polynomials
  `cor3LiftPoly`, amended Corollary 3 (and its defining Eq. `(8)`) proving permutation on $R$ and
  odd transposition action on $R / M$ together with the `ZMod 9` counterexample showing the lifted
  permutation on $R$ itself need not be odd (see `## Formalization Notes`), the polynomial permutation group
  $\mathcal{P}(R)$ and its characterization $\mathcal{P}(R) = S_R \iff M = \{0\}$, generation of
  $\mathcal{P}(\mathbb{F}_q)$ by $f_{a,b}$, general non-lifting obstruction `not_isSwap_cor3LiftPoly`
  and cycles of length $> 2$ for $2x + 1$ over $\mathbb{Z}/3^n\mathbb{Z}$ ($n \ge 2$), and the open
  generation predicate `cor3GenerationQuestion` (Question 1).

## Module Map

| Source section / result | Lean module | Key declarations |
|:--- |:--- |:--- |
| Abstract, Intro, Eq. `(1)`–`(6)`, Theorem 1 | `Papers/arxiv_2312_08921/TranspositionPoly.lean` | `transpositionZeroOnePoly`, `fieldTranspositionPoly`, `prod_erase_zero_erase_one_X_sub_C`, `eval_transpositionZeroOnePoly_eq_swap`, `eval_fieldTranspositionPoly_eq_swap`, `natDegree_fieldTranspositionPoly`, `carlitzPoly`, `zievePoly`, `martinPoly` |
| Standing local-ring setup, Lemma 1, Proposition 2 (Eq. `(7)`) | `Papers/arxiv_2312_08921/LocalRingCriterion.lean` | `exists_ne_zero_mem_maximalIdeal_mul_eq_zero`, `isPermutation_iff_residue_isPermutation_and_derivative_ne_zero`, `isPermutation_perturbation_construct`, `pow_residueCard_sub_self_mem_maximalIdeal` |
| Corollary 3, Eq. `(8)`, $\mathcal{P}(R)$, $\mathbb{Z}/3^n\mathbb{Z}$ remark, Question 1 | `Papers/arxiv_2312_08921/PermutationGroupAndErrata.lean` | `localTranspositionPoly`, `cor3LiftPoly`, `cor3LiftPoly_isPermutation`, `sign_residue_toEquiv_cor3LiftPoly`, `cor3LiftPoly_zmod_nine_sign`, `not_forall_cor3_odd_perm`, `polyPermSubgroup`, `polyPermSubgroup_eq_top_iff_maximalIdeal_eq_bot`, `not_isSwap_cor3LiftPoly`, `linear_two_x_add_one_cycle_zmod_three_pow`, `cor3GeneratorSet`, `cor3GenerationQuestion` |
| Top-level umbrella export | `Papers/arxiv_2312_08921/` | Re-exports all three paper modules |
