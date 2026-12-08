# Generalized $t$-Edge Distance-Balanced Graphs (`arXiv:2312.14863v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Zohreh Aliannejadi, Mehdi Alaeiyan, and Alireza Gilani,
*Generalized $t$-Edge Distance-Balanced Graphs* (`arXiv:2312.14863v1`).

## Formalization Notes

The notes below record statement discrepancies found while formalizing the compiled text of
`template.tex` (`arXiv:2312.14863v1`) under the preprint's
standing assumptions (finite, connected, undirected simple graphs). Every item below includes
a compiling Lean counterexample on canonical `SimpleGraph` carriers and the corresponding
amended theorem proved under standard Lean axioms.

### Section 1

#### 1. Edge-shell `(0, 0)` remark (`template.tex:84`, `arXiv:2312.14863v1`)

* **Note**: States that for an edge $f = \alpha\beta \in E(A)$,
  $\acute{D}_0^0(f) = \phi$. Under the preprint's vertex--edge distance definition
  $d_A(v, \acute{f}) = \min\{d_A(v, \acute{\alpha}), d_A(v, \acute{\beta})\}$, the edge $f$
  itself has distance $0$ from both $\alpha$ and $\beta$, so $\acute{D}_0^0(f) = \{f\} \neq
  \emptyset$.
* **Counterexample**: `Papers.arxiv_2312_14863.edgeDistShell_zero_zero_ne_empty_c4` in
  [`StronglyBalanced.lean`](Papers/arxiv_2312_14863/StronglyBalanced.lean) verifies
  `(cycleGraph 4).edgeDistShell 0 1 0 0 = {⟨s(0, 1), _⟩} ≠ ∅`.
* **Formalized statement**: `SimpleGraph.edgeDistShell_zero_zero_eq_singleton` (in
  `PaperLib.Combinatorics.SimpleGraph.EdgeCloseness`) proves
  `G.edgeDistShell a b 0 0 = {⟨s(a, b), h⟩}` for every edge $a \sim b$, and
  `SimpleGraph.equidistEdgeSet_eq_insert_biUnion_edgeDistShell` isolates $\{f\}$ explicitly in the
  distance partition of $M_0^A(f)$.

#### 2. Definition of $SEDB$ (`template.tex:92–96, 337`, `arXiv:2312.14863v1`)

* **Note**: Defines a graph $A$ to be *strongly edge distance-balanced* ($SEDB$) by
  set equality $\acute{D}_{i-1}^i(f) = \acute{D}_i^{i-1}(f)$ for all $i \ge 1$ (and similarly
  omits cardinality bars in the proof of Example 4.4 at `template.tex:337`). Because
  $\acute{D}_i^{i-1}(f) \subseteq M_\alpha^A(f)$ and $\acute{D}_{i-1}^i(f) \subseteq
  M_\beta^A(f)$ under `template.tex:79` are disjoint whenever $i \ge 1$, literal set equality fails
  whenever any closer edge exists.
* **Counterexamples**: `Papers.arxiv_2312_14863.edgeDistShell_disjoint_pred` proves disjointness
  for all $i \ge 1$, and
  `Papers.arxiv_2312_14863.not_set_eq_stronglyEdgeDistBalanced_cycleGraph_four` in
  [`StronglyBalanced.lean`](Papers/arxiv_2312_14863/StronglyBalanced.lean) verifies that `cycleGraph 4` has
  `(cycleGraph 4).edgeDistShell 0 1 0 1 ≠ (cycleGraph 4).edgeDistShell 0 1 1 0` while satisfying
  cardinality equality.
* **Formalized statement**: `SimpleGraph.IsStronglyEdgeDistBalanced` (in
  `PaperLib.Combinatorics.SimpleGraph.EdgeDistanceBalanced`) uses shell cardinality
  $|\acute{D}_{i-1}^i(f)| = |\acute{D}_i^{i-1}(f)|$ (`edgeDistShellCard`), under which
  `SimpleGraph.IsStronglyEdgeDistBalanced.isEdgeDistBalanced` and
  `Papers.arxiv_2312_14863.isEdgeDistBalanced_of_isStronglyEdgeDistBalanced` prove
  $SEDB \implies EDB$.

### Section 2

#### 3. Example 2.1 (`template.tex:103–109`, `arXiv:2312.14863v1`)

* **Note**: States that the complete bipartite graphs $K_{n, tn}$ are $Gt\text{-EDB}$ by
  computing $m_\alpha(f) = tn$ and $m_\beta(f) = n$ for an edge $f = \alpha\beta$. Under the
  preprint's definition of $d_A(v, \acute{f})$ and $M_\alpha(f)$, $f$ itself has distance $0$ from
  both $\alpha$ and $\beta$ and therefore belongs to $M_0(f)$ rather than $M_\alpha(f)$ or
  $M_\beta(f)$. Thus $m_\alpha(f) = tn - 1$ and $m_\beta(f) = n - 1$, so $K_{n, tn}$ fails to be
  $Gt\text{-EDB}$ whenever $n \ge 1$ and $t > 1$.
* **Counterexample**: `Papers.arxiv_2312_14863.not_isGenEdgeDistBalanced_completeBipartiteGraph_mul`
  (for all `1 ≤ n` and `1 < t`) and
  `Papers.arxiv_2312_14863.not_isGenEdgeDistBalanced_completeBipartiteGraph_two_four` ($K_{2,4}$)
  in [`CompleteBipartite.lean`](Papers/arxiv_2312_14863/CompleteBipartite.lean).
* **Formalized statement**:
  `Papers.arxiv_2312_14863.isNicelyGenEdgeDistBalanced_completeBipartiteGraph_repaired` and
  `Papers.arxiv_2312_14863.isGenEdgeDistBalanced_completeBipartiteGraph_repaired` prove that
  $K_{n, t(n-1)+1}$ is $Gt\text{-NEDB}$ and $Gt\text{-EDB}$ for all $n \ge 2$ and $t \in \mathbb{N}$.

#### 4. Proposition 2.2 and Equation (1) (`template.tex:111–123, 337, 347, 351`, `arXiv:2312.14863v1`)

* **Note**: Concludes that adjacent vertices $\alpha, \beta$ in a diameter-$2$ bipartite
  $Gt\text{-EDB}$ graph satisfy $\deg(\alpha) = t \deg(\beta)$ (up to orientation), because the
  proof counts $f = \alpha\beta$ in both closer-edge sets. In addition, the display before and in
  Equation (1) (`template.tex:118, 121`, and similarly `template.tex:347`) sums over
  $1 \le i \le d - 1$ instead of $1 \le i \le d$, omitting the $i = d$ shell when $d \ge 2$
  (nonempty, for instance, in $\overline{C_3 \sqcup C_4}$). Moreover, `template.tex:118, 121` swap
  $\acute{D}_{i-1}^i$ and $\acute{D}_i^{i-1}$ relative to `template.tex:79` and `template.tex:116`
  ($m_\alpha^A(f) = t m_\beta^A(f)$), whereas `template.tex:347, 351` follow the `template.tex:79`
  $\alpha$-on-LHS convention and thus reverse Equation `(1)` (`template.tex:121`) and the
  $Gt\text{-SEDB}$ definition (`template.tex:331`); similarly, `template.tex:122` (like
  `template.tex:337`, which also writes $t(n - 1)$ instead of $tn - 1$) mislabels the $i = 1$
  shells $\acute{D}_0^1(f)$ and $\acute{D}_1^0(f)$ of $K_{n, m}$ as $\acute{D}_1^2(f)$ and
  $\acute{D}_2^1(f)$, respectively (both empty in $K_{n, m}$).
* **Counterexample**:
  `Papers.arxiv_2312_14863.exists_bipartite_diam_two_isGenEdgeDistBalanced_degree_ne_mul` in
  [`CompleteBipartite.lean`](Papers/arxiv_2312_14863/CompleteBipartite.lean) exhibits $K_{2,3}$, which is connected,
  bipartite, diameter $2$, and $G2\text{-EDB}$, with adjacent vertex degrees $3$ and $2$.
* **Amended statements**: `Papers.arxiv_2312_14863.degree_sub_one_eq_mul_of_isBipartite_diam_two`
  proves $\deg(a) - 1 = t(\deg(b) - 1) \lor \deg(b) - 1 = t(\deg(a) - 1)$, and
  `SimpleGraph.closerEdgeCard_eq_sum_edgeDistShell` gives the exact full-range decomposition over
  $1 \le i \le d$.

#### 5. Lemma 2.3 (`template.tex:125–131`, `arXiv:2312.14863v1`)

* **Note**: Deduces from Proposition 2.2 that any diameter-$2$ bipartite $Gt\text{-EDB}$
  graph can only be $K_{n, tn}$.
* **Counterexample**:
  `Papers.arxiv_2312_14863.exists_bipartite_diam_two_isGenEdgeDistBalanced_not_iso_mul` in
  [`CompleteBipartite.lean`](Papers/arxiv_2312_14863/CompleteBipartite.lean) shows that $K_{2,3}$ (connected, bipartite,
  diameter $2$, $G2\text{-EDB}$) has $5$ vertices and is not isomorphic to $K_{n, 2n}$ for any $n$.
* **Formalized statement**: `Papers.arxiv_2312_14863.isBipartite_diam_two_isGenEdgeDistBalanced_iff`
  proves that a finite connected bipartite graph of diameter $2$ is $Gt\text{-EDB}$ if and only if
  it is isomorphic to $K_{n, t(n-1)+1}$ for some $n \ge 2$.

#### 6. Proposition 2.4 (`template.tex:133–177`, `arXiv:2312.14863v1`)

* **Note**: States that a bipartite graph $A$ is $Gt\text{-EDB}$ if and only if
  $S_{z_e}(A) = t \frac{(tn + t + 1)^2 \cdot tn^2}{(t+1)^2}$ (where $n$ is an unbound parameter
  originating from $K_{n, tn}$ with shifted counts). Both directions fail as stated.
* **Counterexamples**:
  * Forward direction: `Papers.arxiv_2312_14863.not_edgeSzegedIndex_prop_two_four_k23` shows
    $K_{2,3}$ is bipartite $G2\text{-EDB}$ with $S_{z_e}(K_{2,3}) = 12$, so $9 \cdot 12 = 108$
    differs from $4n^2(2n + 3)^2$ for every $n \in \mathbb{N}$.
  * Converse direction:
    `Papers.arxiv_2312_14863.exists_bipartite_not_isGenEdgeDistBalanced_with_prop_two_four_rhs`
    constructs `Papers.arxiv_2312_14863.counterexampleGraph` ($K_{3,7}$ minus two disjoint
    edges), which is connected and bipartite with $S_{z_e} = 324$ (matching the right-hand side at
    $t = 2, n = 3$) yet fails to be $G2\text{-EDB}$.
* **Amended statements**: `Papers.arxiv_2312_14863.mul_sq_edgeSzegedIndex_of_isGenEdgeDistBalanced`
  gives the general identity $(t + 1)^2 S_{z_e}(G) = t \sum_{e \in E(G)} (|E(G)| - m_0(e))^2$,
  `Papers.arxiv_2312_14863.edgeSzegedIndex_completeBipartiteGraph_repaired` computes
  $S_{z_e}(K_{n, t(n-1)+1}) = tn(n - 1)^2 (t(n - 1) + 1)$, and
  `Papers.arxiv_2312_14863.four_mul_edgeSzegedIndex_iff_isEdgeDistBalanced` establishes the sharp
  $t = 1$ equivalence for edge distance-balanced graphs.

### Section 3

#### 7. Proposition 3.1 (`template.tex:197–243`, `arXiv:2312.14863v1`)

* **Note**: Claims that for connected graphs $A$ and $B$, $A \square B$ is $Gt\text{-EDB}$
  if and only if $A$ and $B$ are both $Gt\text{-EDB}$ and $Gt\text{-DB}$. In the backward
  direction, combining Equations (3)--(6) requires the vertex-closeness and edge-closeness
  $t$-ratios on each edge to occur in the same orientation (`IsCoorientedGenBalanced`). In the
  forward direction, $A \square B$ can be $Gt\text{-EDB}$ even when a finite, connected, bipartite,
  edge-nonempty factor is neither $Gt\text{-EDB}$ nor $Gt\text{-DB}$.
* **Counterexample**:
  `Papers.arxiv_2312_14863.isGenEdgeDistBalanced_boxProd_g420_g18_3` in
  [`Products.lean`](Papers/arxiv_2312_14863/Products.lean) (built from `Papers.arxiv_2312_14863.subsetComplementGraph` in
  [`SubsetComplement.lean`](Papers/arxiv_2312_14863/SubsetComplement.lean)): both $G_{4,20}$ and $G_{18,17,3}$ are finite,
  connected, bipartite, and edge-nonempty ($60$ and $918$ edges respectively), and
  $G_{4,20} \square G_{18,17,3}$ is $G2\text{-EDB}$ while $G_{18,17,3}$ is neither $G2\text{-EDB}$
  nor $G2\text{-DB}$.
* **Amended statements**: `Papers.arxiv_2312_14863.isGenEdgeDistBalanced_boxProd_iff`,
  `Papers.arxiv_2312_14863.isCoorientedGenBalanced_boxProd`, and
  `Papers.arxiv_2312_14863.isGenEdgeDistBalanced_boxProd_of_cooriented` in
  [`Products.lean`](Papers/arxiv_2312_14863/Products.lean) (witnessed on $G_{4,20} \square G_{4,20}$ via
  `Papers.arxiv_2312_14863.isGenEdgeDistBalanced_boxProd_g420_g420`).

#### 8. Proposition 3.2 (`template.tex:267–282`, `arXiv:2312.14863v1`)

* **Note**: States that $A[B]$ is $Gt\text{-EDB}$ if and only if $A$ is $Gt\text{-EDB}$
  and $B$ is an empty graph, writing $m_{(a_1, b_1)}^{A[B]}((a_1, b_1)(a_2, b_2)) =
  |V(B)| m_{a_1}^A(a_1 a_2)$. The exact closer-edge count for $B = E_{|W|}$ replaces $|W| m$ by
  $|W|^2 m + (|W| - 1) - |W|(|W| - 1)(\deg_A(a_1) - 1)$, and the proof also appeals to Lemma 2.3
  without a diameter-$2$ assumption. Both directions of the claimed equivalence fail on finite,
  connected, edge-nonempty base graphs $A$ with $|V(B)| \ge 2$ and $t > 1$.
* **Counterexamples**:
  * `Papers.arxiv_2312_14863.not_isGenEdgeDistBalanced_lexProd_k23_e2`: $K_{2,3}$ is
    $G2\text{-EDB}$ and $E_2$ is empty, yet $K_{2,3}[E_2]$ is not $G2\text{-EDB}$ (closer-edge
    counts $(5, 3)$).
  * `Papers.arxiv_2312_14863.not_isGenEdgeDistBalanced_lexProd_top_fin_two`: $K_2[H]$ is never
    $Gt\text{-EDB}$ for any $t > 1$ and $|V(H)| \ge 2$.
  * `Papers.arxiv_2312_14863.isGenEdgeDistBalanced_lexProd_p3_e2_not_left`: $P_3[E_2] \simeq_g
    K_{2,4}$ is $G3\text{-EDB}$ while $P_3$ is not $G3\text{-EDB}$.
* **Amended statements**: `Papers.arxiv_2312_14863.closerEdgeCard_lexProd_bot`,
  `Papers.arxiv_2312_14863.isGenEdgeDistBalanced_lexProd_bot_iff`, and
  `Papers.arxiv_2312_14863.isGenEdgeDistBalanced_lexProd_unique_right_iff` in
  [`Products.lean`](Papers/arxiv_2312_14863/Products.lean).

### Section 4

#### 9. Section 4 introductory remark (`template.tex:285`, `arXiv:2312.14863v1`)

* **Note**: States that every bipartite $Gt\text{-EDB}$ graph is $Gt\text{-NEDB}$.
* **Counterexample**:
  `Papers.arxiv_2312_14863.isGenEdgeDistBalanced_not_isNicelyGenEdgeDistBalanced_bipartite_boxProd`
  in [`NicelyBalanced.lean`](Papers/arxiv_2312_14863/NicelyBalanced.lean): $G_{4,20} \square G_{18,17,3}$ is finite,
  connected, bipartite, and $G2\text{-EDB}$ with strictly positive closer-edge counts $(16416, 8208)$
  on horizontal edges and $(5472, 2736)$ on vertical edges, so it is not $G2\text{-NEDB}$.

#### 10. Lemma 4.1 (`template.tex:287–292`, `arXiv:2312.14863v1`)

* **Note**: First states there are precisely $|E(A)| - (t + 1)\acute{\gamma}_A$ edges
  equidistant from $\alpha$ and $\beta$, and then states $m_0^A(f) = |E(A)| - (t + 1)\acute{\gamma}_A - 1$.
  Since $M_0^A(f) = \{\acute{f} \in E(A) \mid d_A(\alpha, \acute{f}) = d_A(\beta, \acute{f})\}$
  contains $f$ itself, $m_0^A(f) = |E(A)| - (t + 1)\acute{\gamma}_A$.
* **Counterexample**: `Papers.arxiv_2312_14863.not_equidistEdgeCard_eq_sub_one_k23` ($K_{2,3}$ has
  $m_0 = 3 \neq 2$) in [`NicelyBalanced.lean`](Papers/arxiv_2312_14863/NicelyBalanced.lean).
* **Amended statements**: `Papers.arxiv_2312_14863.equidistEdgeCard_eq_of_isNicelyGenEdgeDistBalanced`,
  `Papers.arxiv_2312_14863.unique_gamma_of_isNicelyGenEdgeDistBalanced`, and
  `Papers.arxiv_2312_14863.exists_edgeSzegedIndex_eq_of_isNicelyGenEdgeDistBalanced` in
  [`NicelyBalanced.lean`](Papers/arxiv_2312_14863/NicelyBalanced.lean).

#### 11. Lemma 4.3 (`template.tex:302–329`, `arXiv:2312.14863v1`)

* **Note**: States that $A \square B$ is $Gt\text{-NEDB}$ if and only if $A$ and $B$ are
  $Gt\text{-NEDB}$ and $|V(B)|\acute{\gamma}_A + |E(B)|\gamma_A = |V(A)|\acute{\gamma}_B + |E(A)|\gamma_B$,
  omitting the $Gt\text{-NDB}$ condition (even though the proof appeals to it) and co-orientation
  of vertex and edge $t$-ratios.
* **Counterexample**:
  `Papers.arxiv_2312_14863.not_isNicelyGenEdgeDistBalanced_boxProd_k23_k23` in
  [`NicelyBalanced.lean`](Papers/arxiv_2312_14863/NicelyBalanced.lean): $K_{2,3}$ is finite, connected, bipartite,
  edge-nonempty, and $G2\text{-NEDB}$ ($\acute{\gamma} = 1$), so taking $A = B = K_{2,3}$ satisfies
  the scalar balance equation identically for any $\gamma$, yet $K_{2,3} \square K_{2,3}$ has
  closer-edge counts $(28, 17)$ and is not $G2\text{-NEDB}$.
* **Amended statements**: `Papers.arxiv_2312_14863.isNicelyGenEdgeDistBalanced_boxProd_iff`,
  `Papers.arxiv_2312_14863.isNicelyGenEdgeDistBalanced_boxProd_of_cooriented_nicely` (witnessed
  on `Papers.arxiv_2312_14863.isNicelyGenEdgeDistBalanced_boxProd_g420_g420`), and
  `Papers.arxiv_2312_14863.isNicelyEdgeDistBalanced_boxProd_of_nicely` in
  [`NicelyBalanced.lean`](Papers/arxiv_2312_14863/NicelyBalanced.lean).

#### 12. Definition of $Gt\text{-SEDB}$, `t = 1` remark, Example 4.4, and Lemma 4.5 (`template.tex:331–363`, `arXiv:2312.14863v1`)

* **Discrepancies**:
  1. As written without orientation symmetry, $|\acute{D}_{i-1}^i(f)| = t|\acute{D}_i^{i-1}(f)| + (t - 1)$
     cannot hold for any connected graph of diameter at least $2$ when $t > 1$.
  2. Even with orientation symmetry, restricting $i$ to $1 \le i \le d - 1$ omits the outer shell
     $i = d$. At $t = 1$, `template.tex:331` states *"Let $t = 1$. Then graph $A$ is a $SEDB$ graph"*,
     which fails whenever the outer $i = d$ shell is unbalanced (e.g. $\overline{C_3 \sqcup C_4}$,
     which is connected, $4$-regular, diameter $2$, and satisfies `IsStronglyGenEdgeDistBalanced 1`
     since $m_\alpha$ and $m_\beta$ have $i = 1$ shell size $3$, yet fails both `SEDB` and `EDB`
     at $i = 2$).
  3. Under the orientation-symmetric $+(t - 1)$ shell condition (`IsStronglyGenEdgeDistBalanced t`),
     Example 4.4 holds ($K_{n, tn}$ satisfies `IsStronglyGenEdgeDistBalanced t` and has diameter $2$),
     which directly contradicts Lemma 4.5: $K_{n, tn}$ ($n \ge 1, t > 1$) has diameter $2$ and is
     $Gt\text{-SEDB}$, yet is not $Gt\text{-EDB}$. Conversely, $K_{2,3}$ has diameter $2$ and is
     $G2\text{-EDB}$, yet fails `IsStronglyGenEdgeDistBalanced 2`.
* **Counterexamples** (in [`StronglyBalanced.lean`](Papers/arxiv_2312_14863/StronglyBalanced.lean)):
  * `Papers.arxiv_2312_14863.not_unoriented_stronglyGenEdgeDistBalanced`: impossibility of the
    unoriented definition when $d \ge 2$ and $t > 1$.
  * `Papers.arxiv_2312_14863.c3c4Compl_stronglyGen_one_not_sedb_not_edb` on
    `Papers.arxiv_2312_14863.c3c4Compl` ($\overline{C_3 \sqcup C_4}$): refutes `t = 1 → SEDB`
    (and `→ EDB`) over $1 \le i \le d - 1$.
  * `Papers.arxiv_2312_14863.isStronglyGenEdgeDistBalanced_completeBipartiteGraph_mul`,
    `Papers.arxiv_2312_14863.exists_diam_two_isStronglyGenEdgeDistBalanced_not_isGenEdgeDistBalanced`,
    and `Papers.arxiv_2312_14863.k24_diam_two_isStronglyGenEdgeDistBalanced_not_isGenEdgeDistBalanced`
    ($K_{2,4}$).
  * `Papers.arxiv_2312_14863.k23_diam_two_isGenEdgeDistBalanced_not_isStronglyGenEdgeDistBalanced`
    ($K_{2,3}$).
* **Amended statements**: Replacing the shifted $+(t - 1)$ shell equation on $1 \le i \le d - 1$
  with the unshifted full-range shell ratio `IsStronglyRatioEdgeDistBalanced t` ($1 \le i \le d$)
  restores both Example 4.4
  (`Papers.arxiv_2312_14863.isStronglyRatioEdgeDistBalanced_completeBipartiteGraph_repaired` for
  $K_{n, t(n-1)+1}$) and Lemma 4.5 for arbitrary diameter $d$
  (`Papers.arxiv_2312_14863.isGenEdgeDistBalanced_of_isStronglyRatioEdgeDistBalanced`, alongside
  the $t = 1$ implication `Papers.arxiv_2312_14863.isEdgeDistBalanced_of_isStronglyEdgeDistBalanced`).

## Source & Attribution

- **Title**: *Generalized T-Edge Distance-Balanced Graphs*
- **Author(s)**: Zohreh Aliannejadi, Mehdi Alaeiyan, Alireza Gilani
- **Copyright**: Copyright © 2023 Zohreh Aliannejadi, Mehdi Alaeiyan, Alireza Gilani (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.14863 (`arXiv:2312.14863v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

All Lean 4 theorems are proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with no `sorry`, no external megatheorems, and no open-conjecture or preprint
hypotheses. General graph-theoretic prerequisites (edge-pair distances, vertex and edge closeness
cardinalities, distance-partition edge shells, Szeged and edge-Szeged indices, classical
`IsDistBalanced` / `IsEdgeDistBalanced` / `IsNicelyEdgeDistBalanced` /
`IsStronglyEdgeDistBalanced` predicates, Cartesian product closeness decompositions, and
lexicographic product metrics and invariants) are developed on canonical `Mathlib` `SimpleGraph`
carriers in `PaperLib.Combinatorics.SimpleGraph.EdgeCloseness`,
`PaperLib.Combinatorics.SimpleGraph.EdgeDistanceBalanced`, and
`PaperLib.Combinatorics.SimpleGraph.LexProduct`.

All paper-specific definitions, constructions, lemmas, propositions, examples, amended statements,
and counterexamples live inside `namespace Papers.arxiv_2312_14863` and cover Sections 1--4 of
`arXiv:2312.14863v1` (`template.tex`); see
`## Formalization Notes` for statement discrepancies and formalization notes.

## Module Map

| Source section | Lean module | Contents |
|:--- |:--- |:--- |
| Section 1 & Section 4 predicates | [`Defs.lean`](Papers/arxiv_2312_14863/Defs.lean) | Generalized `t`-balanced predicates (`IsGenDistBalanced`, `IsGenEdgeDistBalanced`, `IsNicelyGenDistBalanced`, `IsNicelyGenEdgeDistBalanced`, `IsCoorientedGenBalanced`, `IsStronglyGenEdgeDistBalanced`, `IsStronglyRatioEdgeDistBalanced`), `t = 1` reductions, isomorphism invariance, and base `K_{a,b}` / `C_4` witnesses |
| Section 2 (Ex. 2.1, Prop. 2.2, Lem. 2.3, Prop. 2.4) | [`CompleteBipartite.lean`](Papers/arxiv_2312_14863/CompleteBipartite.lean) | Repaired family $K_{n, t(n-1)+1}$, diameter-`2` bipartite classification, adjacent-degree relation $\deg(a) - 1 = t(\deg(b) - 1)$, edge-Szeged identities, and `counterexampleGraph` ($K_{3,7}$ minus two disjoint edges) |
| Section 3 & Section 4 bipartite realizations | [`SubsetComplement.lean`](Papers/arxiv_2312_14863/SubsetComplement.lean) | Bipartite `subsetComplementGraph` family ($G_{4,20}$ and $G_{18,17,3}$), connectivity, bipartiteness, edge count, and exact vertex/edge closeness formulas |
| Section 3 (Prop. 3.1, Eq. (3)--(6), Lex distances, Prop. 3.2) | [`Products.lean`](Papers/arxiv_2312_14863/Products.lean) | Cartesian product characterization, co-orientation sufficiency proof, lexicographic vertex and edge-pair distance formulas, and edgeless-right-factor closeness formulas and counterexamples |
| Section 4 `Gt-NEDB` (Intro remark, Lem. 4.1--4.3) | [`NicelyBalanced.lean`](Papers/arxiv_2312_14863/NicelyBalanced.lean) | Bipartite `Gt-EDB` vs `Gt-NEDB` counterexamples, equidistant edge counts, closed-form edge-Szeged index, diameter bound, and `Gt-NEDB` Cartesian products |
| Section 1 shell notes & Section 4 `Gt-SEDB` (Ex. 4.4, Lem. 4.5) | [`StronglyBalanced.lean`](Papers/arxiv_2312_14863/StronglyBalanced.lean) | Edge-shell `(0, 0)` and disjointness witnesses, `c3c4Compl` ($\overline{C_3 \sqcup C_4}$) counterexample at `t = 1`, and shifted vs full-range ratio `Gt-SEDB` theory |
| Paper umbrella export | [`Papers/arxiv_2312_14863/`](Papers/arxiv_2312_14863/) | Re-exports all paper modules under `namespace Papers.arxiv_2312_14863` |

## Verification

* Build: `lake build`
* Linter: `lake exe runLinter --no-build`
* Module system: `lake exe module-system 'Papers.arxiv_2312_14863'`
* Axioms: `lake exe axioms --module 'Papers.arxiv_2312_14863'`
