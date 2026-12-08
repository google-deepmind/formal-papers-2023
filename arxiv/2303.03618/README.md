# Demazure Product of Permutations and Hopping (`arXiv:2303.03618`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Tina Li, Suho Oh, Edward Richmond, Grace Yan, and
Kimberley You, *Demazure Product of Permutations and Hopping* (`arXiv:2303.03618`, *The Electronic
Journal of Combinatorics*, 2024).

## Formalization Notes

This section records mathematical discrepancies between statements in the compiled source
(`main.tex`, `arXiv:2303.03618`) and the exact results verified in
Lean 4.

### 1. Reduced-Expression Converse in Section 1 (`main.tex`, lines 254–255)

- **Compiled statement**: Item 1 of Lemma 1.1 (`main.tex`, lines
  254–255) states that for any sequence $(s_1, \ldots, s_k)$ of generators in $S$,
  $$s_1 \cdots s_k \le s_1 \star \cdots \star s_k$$
  with equality if and only if $(s_1, \ldots, s_k)$ is a reduced expression.
- **Counterexample**: In $S_3$ (`Equiv.Perm (Fin 3)` equipped with `TauCeti.permCoxeterSystem 3`),
  the non-reduced word $\omega = [0, 0, 0]$ has ordinary group product $s_0^3 = s_0$ and Demazure
  product $s_0 \star s_0 \star s_0 = s_0$, so equality holds even though $\omega$ is not reduced.
  Formalized in `Papers.arxiv_2303_03618.wordProd_eq_demazureProd_not_isReduced_counterexample`
  (`Papers/arxiv_2303_03618/Basic.lean`).
- **Resolution**: `Papers.arxiv_2303_03618.demazureProd_eq_wordProd_of_isReduced` proves the
  forward implication, and `Papers.arxiv_2303_03618.length_demazureProd_eq_length_iff_isReduced`
  proves the sharp equivalence `cs.length (cs.demazureProd ω) = ω.length ↔ cs.IsReduced ω`.

### 2. Equality Bound in Type-$A$ Commutation (`main.tex`, lines 430 and 450)

- **Compiled statements**: Lemma 2.2 (`main.tex`, line 430) states
  $s_i \cdot h_{t,L}(w) = h_{t, s_i(L)}(s_i \cdot w)$ for all $i \ge t$, and Corollary 2.3
  (`main.tex`, line 450) states
  $C_{a,b} h_{t,L}(w) = h_{t, C_{a,b}(L)} C_{a,b}(w)$ for all $a \ge t$.
- **Counterexamples**: In $S_3$ with $i = t = 0$, $L = [1]$, and $w = 1$ (in 0-based `Fin 3`,
  corresponding to $i = t = 1$, $L = [2]$, $w = id$ in 1-based notation), we have
  $s_0 \cdot h_{0,[1]}(1) = s_0^2 = 1 \ne s_0 = h_{0,[0]}(s_0 \cdot 1)$, and taking $a = t = 0$,
  $b = 1$ likewise breaks Corollary 2.3. Formalized in
  `Papers.arxiv_2303_03618.lem_transhop_eq_counterexample` and
  `Papers.arxiv_2303_03618.cor_shcomm_eq_counterexample` (`Papers/arxiv_2303_03618/TypeAHopping.lean`).
- **Resolution**: `Papers.arxiv_2303_03618.simple_mul_hopA` establishes commutation under the
  sharp strict inequality `t.val < i.val`, and `Papers.arxiv_2303_03618.cycA_mul_hopA`
  establishes cyclic-shift commutation under `t.val < a ∨ b = 0` (with `a + b < n ∨ b = 0`).

### 3. Equality and Wraparound Bounds in Type-$B$ Commutation (`main.tex`, lines 609 and 627–628)

- **Compiled statements**: Lemma 4.4 (`main.tex`, line 609) states
  $s_i \cdot h_{t,L}(w) = h_{t, s_i(L)}(s_i \cdot w)$ for all $i \ge t$, and Corollary 4.5
  (`main.tex`, lines 627–628) states
  $C^B_{a,b} \cdot h_{t,L}(w) = h_{t, C^B_{a,b}(L)}(C^B_{a,b} \cdot w)$ for all $a \le n$,
  $1 \le b \le 2n - a$, and $t \le a$.
- **Counterexamples**:
  - At $i = t$ (both $i < n$ and $i = n$): in `SignedPerm 2`, both `(t = 0, i = 0, L = [1], w = 1)`
    and `(t = 1, i = 1, L = [2], w = 1)` fail commutation
    (`Papers.arxiv_2303_03618.lem_b_transhop_eq_counterexample`,
    `Papers.arxiv_2303_03618.lem_b_transhop_last_counterexample`).
  - For wraparound past $-t$: in `SignedPerm 3` with $t = 0$, $a = 1$, $b = 4$, $L = [1]$, $w = 1$,
    the cyclic block `cycB 3 1 4` wraps past `n - 1` back to `simpleB 3 0`, failing commutation even
    though `t.val < a` (`Papers.arxiv_2303_03618.cor_b_shcomm_wrap_counterexample`,
    `Papers/arxiv_2303_03618/TypeBHopping.lean`).
- **Resolution**: `Papers.arxiv_2303_03618.simpleB_mul_hopB` proves simple commutation under
  `t.val < i.val`, `Papers.arxiv_2303_03618.cycB_mul_hopB` proves cyclic-block commutation under
  `(t.val < a ∧ a + b < 2 * n - 1 - t.val) ∨ b = 0`, and
  `Papers.arxiv_2303_03618.cycSuffixB_mul_hopB` extends this to suffix products.

### 4. Hopping List for Type-$B$ Cyclic Blocks (`main.tex`, line 656)

- **Compiled statement**: Proposition 4.7 (`main.tex`, line 656) states that
  for all $v \in B_n$ and $i \le j \le 2n - 1$,
  $$(s_i s_{i+1} \cdots s_j) \star v = h_{i,[i+1,\ldots,j+1]}(s_i s_{i+1} \cdots s_j v),$$
  using the convention identifying $n + k$ with $-(n + 1 - k)$ (note also line 635 states
  $1 \le k < n$, omitting $k = n$ needed for $2n \leftrightarrow -1$).
- **Counterexamples** (`Papers/arxiv_2303_03618/TypeBCycleHop.lean`):
  - At $j = n$ (`i + b = n`, `i < n - 1`): in `SignedPerm 2`, `cycB 2 0 2 ⋆ 1 ≠ hopB 0 [1, 2]
    (cycB 2 0 2 * 1)` (`Papers.arxiv_2303_03618.prop_b_cyclehop_mid_counterexample`); the
    required final element of the list is `2n - 1 - i = 3` (`-1`), not `n = 2` (`-2`).
  - For wrapping blocks (`j > n`, `i < n - 1`): in `SignedPerm 2`, for `cycB 2 0 3`:
    - `[1, 2, 3]` fails at `v = simpleB 2 0 * simpleB 2 1` (`prop_b_cyclehop_wrap_counterexample`),
    - `leftSubwordB (cycB 2 0 3) 0 = [3, 1, 2]` fails at `v = simpleB 2 0 * simpleB 2 1 *
      simpleB 2 0 * simpleB 2 1` (`prop_b_cyclehop_leftSubwordB_counterexample`), and
    - no weakly increasing list `L : List (Fin 4)` works for all `v : SignedPerm 2`
      (`not_exists_sorted_list_demazureMul_cycB_finTwo`), whereas the non-monotone list
      `[1, 3, 2]` does satisfy the identity for all `v : SignedPerm 2`
      (`demazureMul_cycB_finTwo_wrap`).
- **Resolution**: Sharp formulas cover all regimes: `demazureMul_cycB_of_add_lt` (`i + b < n`),
  `demazureMul_cycB_of_add_le` (`i < n ∧ i + b ≤ n`, using `leftSubwordB (cycB n i b) i`),
  `demazureMul_cycB_of_ge_last` (`n - 1 ≤ i`), and the unconditional recursive list formula
  `Papers.arxiv_2303_03618.demazureMul_cycB_cycHopList` (`Papers/arxiv_2303_03618/TypeBMain.lean`)
  valid for all `i + b < 2 * n`.

### 5. Type-$B$ Main Theorem Statement and Worked Example Exponents (`main.tex`, lines 676 and 686)

- **Compiled statements**:
  1. Theorem 4.8 (`main.tex`, line 676) writes
     $w \star v = h_{n-1,w_{\nwarrow n-1}} \cdots h_{2,w_{\nwarrow 2}} h_{1,w_{\nwarrow 1}}(wv)$
     (omitting the $n$-th factor $h_{n, w_{\nwarrow n}}$, which is applied as $h_{5,[-5]}$ in line
     690) and asserts the equality unconditionally for all $w, v \in B_n$.
  2. Line 686 writes the cyclic-block decomposition of $w = [-5, 3, 1, -2, 4] \in B_5$ as
     $w = C^B_{5,9} C^B_{4,4} C^B_{3,1} C^B_{2,6} C^B_{1,2}$ (reading off the 0-based positions
     $(2, 6, 1, 4, 9)$ of $1, \ldots, 5$ in $\mathrm{unfold}(w)$ rather than shift counts, with
     $a = 5, b = 9$ exceeding $2n - a = 5$).
- **Counterexamples** (`Papers/arxiv_2303_03618/TypeBMain.lean`):
  - Omitted $n$-th factor: in `SignedPerm 2`, `w = simpleB 2 1` satisfies the no-inner-betweenness
    hypothesis, yet omitting the $n$-th hopping operator fails at `v = simpleB 2 1`
    (`Papers.arxiv_2303_03618.thm_b_main_missing_last_hop_counterexample`).
  - Unrestricted statement (even with all $n$ factors `hopProdB`): fails in `SignedPerm 2` at
    `w = simpleB 2 0 * simpleB 2 1 * simpleB 2 0`, `v = simpleB 2 0 * simpleB 2 1 * simpleB 2 0 *
    simpleB 2 1` (`Papers.arxiv_2303_03618.thm_b_main_finTwo_counterexample`), and on the paper's
    own `B_5` element `w = [-5, 3, 1, -2, 4]` with `v = [1, 2, 3, -4, -5]`
    (`Papers.arxiv_2303_03618.thm_b_main_finFive_counterexample`). (Note that the condition is
    sufficient rather than strictly necessary for every $w$: e.g., `w = [-1, -2] ∈ B_2` violates
    the bound yet satisfies `w ⋆ v = hopProdB w (w * v)` for all `v`.)
- **Resolution**:
  - `Papers.arxiv_2303_03618.demazureMul_signedPerm_eq_hopListB` and
    `Papers.arxiv_2303_03618.demazureMul_signedPerm_eq_foldB_hopProdA` provide unconditional
    type-$B$ Demazure formulas for all `w, v : SignedPerm n`.
  - `Papers.arxiv_2303_03618.cycProdB_bound_iff_no_inner_between`,
    `Papers.arxiv_2303_03618.demazureMul_signedPerm_eq_hopProdB`, and
    `Papers.arxiv_2303_03618.demazureMul_signedPerm_eq_hopProdB_of_no_inner` establish the
    repaired `hopProdB` formula under the sufficient condition `∀ r, r.val + j r ≤ n`
    (equivalently, no index `x ∈ (a, 2n - 1 - a)` lies strictly between `Fin.rev a` and `a` in
    `unfoldB n w`), which is sharp for blockwise `cycHopList`/`leftSubwordB` matching, including
    all positive signed permutations (`demazureMul_signedPerm_eq_hopProdB_of_sign_false`).
  - `Papers.arxiv_2303_03618.cycProdB_example_finFive` proves that the unique valid 0-based
    cyclic-block exponents for `w = [-5, 3, 1, -2, 4]` are `![2, 5, 1, 1, 1]`, corresponding to
    $C^B_{5,1} C^B_{4,1} C^B_{3,1} C^B_{2,5} C^B_{1,2}$.

## Source & Attribution

- **Title**: *Demazure Product of Permutations and Hopping*
- **Author(s)**: Tina Li, Suho Oh, Edward Richmond, Grace Yan, Kimberley You
- **Copyright**: Copyright © 2023 Tina Li, Suho Oh, Edward Richmond, Grace Yan, Kimberley You (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.03618 (`arXiv:2303.03618v1`); DOI: https://doi.org/10.37236/11983; The Electronic Journal of Combinatorics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, lemmas, propositions, theorems, corollaries, and worked examples from
Sections 1–4 of `main.tex` (`arXiv:2303.03618`) are formalized in
`namespace Papers.arxiv_2303_03618` on canonical Coxeter, 0-Hecke, permutation, and signed
permutation carriers from `Mathlib`, `TauCeti`, and `PaperLib`, and verified under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Several statements in the paper require
tightened index/wraparound hypotheses or recursive hopping lists; sharp amended theorems and
compiling counterexamples to the literal statements are documented in
[Formalization Notes](#formalization-notes). The two open research problems at the end of Section 4 (regarding
type-$D$ hopping and recovering the Billey–Weaver parabolic-coset algorithm) are open questions
rather than claims proved in the paper.

## Module Map

- **`Papers/arxiv_2303_03618/`**: top-level umbrella re-exporting all six submodules.
- **`Papers/arxiv_2303_03618/Basic.lean`** (Section 1 & Section 3 setup): Coxeter monoid
  properties (`wordProd_bruhatLE_demazureProd`, `demazureProd_eq_wordProd_of_isReduced`,
  `length_demazureProd_eq_length_iff_isReduced`, `simple_demazureMul_eq_ite`), Bruhat lower
  interval product characterization (`bruhatLE_demazureMul_iff`), $S_4$ illustration
  (`permCoxeterSystem4_demazureMul_example`), type-$A$ cyclic shifts `cycA`, and inversion-sequence
  decomposition (`invSeqA`, `suffixCycA`, `prefixCycA`, `prefixCycA_zero`, `prefixCycA_lt_iff`).
- **`Papers/arxiv_2303_03618/TypeAHopping.lean`** (Sections 2–3): type-$A$ hopping operator
  `hopStepA` and `hopA`, worked $S_9$ examples, sharp commutation with simple transpositions and
  cyclic shifts (`simple_mul_hopA`, `cycA_mul_hopA`), cyclic-shift hopping (`demazureMul_cycA`),
  left subwords `leftSubwordA`, the main type-$A$ Demazure hopping theorem
  (`demazureMul_perm_eq_hopProdA`), and the worked $S_7$ example.
- **`Papers/arxiv_2303_03618/SignedPermCoxeter.lean`** (Section 4, Part 1): type-$B_n$ simple
  reflections `simpleB`, centrosymmetric unfolding `unfoldB` and folding `foldB`, conjugated
  Coxeter system `signedPermCoxeterSystem` on `SignedPerm n`, Demazure unfolding identity
  (`unfoldB_demazureMul`, `demazureMul_signedPerm_eq_foldB`), and unique type-$B$ cyclic-block
  decomposition (`foldIdxB`, `cycB`, `cycProdB`, `cycSuffixB`, `existsUnique_cycProdB`).
- **`Papers/arxiv_2303_03618/TypeBHopping.lean`** (Section 4, Part 2): type-$B$ hopping operator
  `hopStepB`, `hopUnfoldStep`, `hopUnfoldB`, `hopB`, worked $B_5$ example (`hopB_example`), and
  sharp commutation laws (`simpleB_mul_hopB`, `cycB_mul_hopB`, `cycSuffixB_mul_hopB`).
- **`Papers/arxiv_2303_03618/TypeBCycleHop.lean`** (Section 4, Part 3): type-$B$ simple-reflection
  hopping (`demazureMul_simpleB_lt`, `demazureMul_simpleB_last`, `demazureMul_simpleB_foldIdxB`),
  type-$B$ left subwords `leftSubwordB`, sharp cyclic-block Demazure formulas
  (`demazureMul_cycB_of_add_lt`, `demazureMul_cycB_of_add_le`, `demazureMul_cycB_of_ge_last`), and
  $B_2$ wrapping-block counterexamples and non-monotone solution (`demazureMul_cycB_finTwo_wrap`).
- **`Papers/arxiv_2303_03618/TypeBMain.lean`** (Section 4, Part 4): type-$B$ hopping product
  `hopProdB`, unconditional recursive hopping-list formula (`cycHopList`, `hopListFromB`,
  `demazureMul_signedPerm_eq_hopListB`), type-$A$ unfolding reduction
  (`demazureMul_signedPerm_eq_foldB_hopProdA`), repaired type-$B$ main theorem under the
  sufficient no-inner-betweenness condition (sharp for blockwise `cycHopList`/`leftSubwordB`
  matching; `cycProdB_bound_iff_no_inner_between`, `demazureMul_signedPerm_eq_hopProdB`,
  `demazureMul_signedPerm_eq_hopProdB_of_no_inner`, `demazureMul_signedPerm_eq_hopProdB_of_sign_false`),
  formalization note counterexamples in $B_2$ and $B_5$, and worked $B_5$ examples.
- **`## Formalization Notes`**: formalization notes and statement discrepancies in
  `arXiv:2303.03618` accompanied by compiling counterexamples.
