# Formalization of `arXiv:2307.06786`: *Notes for Neighborly Partitions*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Kathleen O'Hara and Dennis Stanton, *Notes for Neighborly Partitions*
(`arXiv:2307.06786v1`, `math.CO`, 2023), in namespace `Papers.arxiv_2307_06786`.

All declarations and proofs are verified under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) with zero `sorry`s.

## Scope & Results Formalized

Every compiled definition, proposition, theorem, remark, and worked example in
`main.tex` is formalized faithfully on canonical `Mathlib` and
`PaperLib` carriers (`Nat.Partition`, `SimpleGraph`, `PowerSeries`, `Polynomial`,
`QAnalogue.qPochhammer`, `PowerSeries.gordonProduct`, `PowerSeries.andrewsH`,
`PowerSeries.andrewsJ`):

- **Section 1 (Introduction)**: Unconditional proof of **Theorem 1.1** (without
  assuming the Rogers–Ramanujan identities), both the infinite product (`mmthm_tprod`) and
  unilateral series (`mmthm_tsum_unilateral`), and Goal (2)'s simplification of the Mohsen–Mourtada
  double sum to signed admissible neighborly partitions (`gfNeighborlySignature_eq_gfAdmissible`).
- **Section 2 (Neighborly partitions)**: Definitions 2.1, 2.3, 2.5, 2.7, 2.13; ordered-pair
  bijection (`neighborlyPartitionEquiv`); **Equation (2.1)** (`chainPolySeries_mul_denom`),
  binomial formula (`chainPoly_eq_sum_choose`), **Proposition 2.8** (`chainSign_eq_ite`),
  **Proposition 2.11** (`graphSignature_Icc_one`), **Theorem 2.16**
  (`NeighborlyPair.signature_eq_zero_iff`, `NeighborlyPair.signature_eq_sign_of_isAdmissible`),
  **Remarks 2.10, 2.15, 2.17**, and **Examples 2.2, 2.4, 2.6, 2.9, 2.12, 2.14**.
- **Section 3 (Admissible neighborly partitions)**: Definitions 3.1, 3.3; **Proposition 3.4**
  (`mmrr14_tprod`, `mmrr14_tsum_bilateral`); **Examples 3.2 and 3.5** (`N = 8`).
- **Section 4 (Generating functions)**: Definition 4.1 (`gfParts`, `gfBivariate`);
  **Proposition 4.2** (`gfParts_ourgnrecur`); Ramanujan's functional equation
  (`ramanujan_functional_eq_andrewsJ`, `mainRhsSeries_functional_eq`), **Equation (4.1)**
  (`mainRhsCoeff_rrrecur`), and **Theorem 4.3** (`ourmainthm`, `ourmainthm_eq_one_add_tsum`).
- **Section 5 (Another realization of `sign(λ)`)**: Chain edge-deletion rules and **Definition 5.1**
  (`reducedGraph`, $G'_\lambda$), **Example 5.2**, **Proposition 5.3**
  (`sign_eq_neg_one_pow_reducedGraph_edges`), **Proposition 5.4** (`sixprop`),
  and the six-case first-component decomposition proving Proposition 4.2 and its two-variable
  vertex-edge refinement (`gfVertexEdge_recurrence`).
- **Section 6 (Remarks)**: **Proposition 6.1** (`mmrr23_tprod`, `mmrr23_tsum_unilateral`),
  **Proposition 6.2** (`edgevertex_even`, `edgevertex_odd`, together with the formal counterexample
  `gfVertexEdge_odd_literal_sign_counterexample` to the sign typo in `main.tex:556`), and
  **Equation (6.1)** (`gfBivariate_eq_qPochXQInf_mul_rogersRamanujanBivariate`).

See `## Formalization Notes` for two local source discrepancies (the sign prefactor in
Proposition 6.2(2) and the $n = 6m + 4$ midpoint index in Section 5) and their formal resolutions.

## Module Map

- `Papers/arxiv_2307_06786/`: Umbrella export module.
- `Papers/arxiv_2307_06786/Defs.lean`: Core definitions (§§2–4) and worked Examples 2.2, 2.4, 2.6,
  2.14, 3.2, 3.5.
- `Papers/arxiv_2307_06786/Signature.lean`: Ordered-pair equivalence, chain polynomial $B_n(x)$,
  Proposition 2.8, Proposition 2.11, Theorem 2.16, Remark 2.17, and Section 3 Goal (2) reduction.
- `Papers/arxiv_2307_06786/ReducedGraph.lean`: Edge-deletion rules (with formal counterexample
  `literal_chain_deletion_6m4_counterexample` to the `n = 6m + 4` index slip in `main.tex:431`),
  $G'_\lambda$ (Definition 5.1), Example 5.2, Proposition 5.3, and Proposition 5.4.
- `Papers/arxiv_2307_06786/Recurrence.lean`: Shift bijection, six-case decomposition, Proposition
  4.2, and the two-variable vertex-edge recurrence (`gfVertexEdge_recurrence`).
- `Papers/arxiv_2307_06786/GeneratingFunctions.lean`: $H(x, q)$, Ramanujan's functional equation,
  Equation (4.1), Theorem 4.3, Proposition 3.4, and Theorem 1.1.
- `Papers/arxiv_2307_06786/Remarks.lean`: Proposition 6.1, Equation (6.1), and
  Proposition 6.2 with its sign-prefactor counterexample and repair.

## Formalization Notes

The following discrepancies and minor typographical notes in the compiled source `main.tex`
(`arXiv:2307.06786v1`, Kathleen O'Hara and Dennis Stanton) were identified and formally resolved
during verification:

### 1. Sign prefactor in Proposition 6.2(2) (`main.tex:556`)

- **Compiled statement (`main.tex:554-557`)**: Proposition 6.2(2) states that the generating
  function for signed admissible neighborly partitions $\lambda$ whose reduced graph $G'_\lambda$
  has $2n + 1$ vertices and $n + j + 1$ edges is
  $$(-1)^{n+j}\frac{(-q;q^2)_{n-j}(q^{2n-2j-1};q^{-2})_j}{(q^2;q^2)_{2j+1}(q^2;q^2)_{n-2j-1}}
    q^{2(n-j)^2+4j^2+6j+2}.$$
- **Note**: By Proposition 5.3 (`main.tex:467-471`), every admissible neighborly partition
  $\lambda$ whose reduced graph $G'_\lambda$ has $n + j + 1$ edges contributes sign
  $\mathrm{sign}(\lambda) = (-1)^{n+j+1}$, opposite to the printed prefactor $(-1)^{n+j}$.
- **Counterexample**: At $n = 1, j = 0$ ($2n + 1 = 3$ vertices, $n + j + 1 = 2$ edges) and weight
  $N = 4$, the unique admissible neighborly partition with $3$ parts of weight $4$ is
  $\lambda = ((1, 2), (1))$, which has $\mathrm{sign}(\lambda) = (-1)^2 = +1$. Thus the
  coefficient of $q^4$ in the true generating function is $+1$, whereas the literal formula in
  `main.tex:556` gives $-1$. This is formally proved in
  `Papers.arxiv_2307_06786.edgevertex_odd_literal_sign_counterexample` and
  `Papers.arxiv_2307_06786.gfVertexEdge_odd_literal_sign_counterexample`
  (`Papers/arxiv_2307_06786/Remarks.lean`).
- **Formalization**: Replacing the prefactor $(-1)^{n+j}$ by $(-1)^{n+j+1}$ yields the exact identity
  proved in `Papers.arxiv_2307_06786.edgevertex_odd` (`Papers/arxiv_2307_06786/Remarks.lean`).

### 2. Edge-deletion rule for chains of length $n = 6m + 4$ (`main.tex:431`)

- **Compiled statement (`main.tex:431`)**: Item 3 of the chain edge-deletion rule writes
  "delete edges $\{e_3, e_6, \dots, e_{3m}\} \cup \{e_{3m+2}, \dots, e_{6m+2}\}$ if $n = 6m + 4$."
- **Note**: For $m = 0$ ($n = 4$), the first set $\{e_3, \dots, e_0\}$ is empty and the
  second set starts at $e_{3\cdot 0 + 2} = e_2$, which deletes the second edge $e_2$ rather than
  the third edge $e_3$. This contradicts:
  1. Example 5.2 (`main.tex:447-449`), where on the length-$4$ subchain
     $1 \leftrightarrow 1 \leftrightarrow 2 \leftrightarrow 3 \leftrightarrow 3$ of
     $\lambda = ((1,2,3,4,5,6,7), (1,3,6))$, the third edge $e_3 = 2 \leftrightarrow 3$ is deleted
     (whereas the literal rule deletes $e_2 = 1 \leftrightarrow 2$);
  2. the authors' own summary (`main.tex:463`: "the third edge is deleted, along with every next
     third edge, except for the middle");
  3. the first-component decomposition in the Proof of Proposition 4.2 (`main.tex:509-515`): on
     $\lambda = ((1,2,3), (1,3))$, deleting $e_2 = 1 \leftrightarrow 2$ yields first component
     $1 \leftrightarrow 1$ while vertex $2 < 3$ remains (contradicting Case 1, `main.tex:509`),
     and on $\lambda = ((1,2,3,4,5), \emptyset)$, deleting $e_2 = 2 \leftrightarrow 3$ yields first
     component $1 \leftrightarrow 2$ while vertex $3 < 4$ remains (contradicting Case 2,
     `main.tex:511`).
- **Counterexample**: All three contradictions for $n = 4$ are formally proved under standard Lean
  axioms in `Papers.arxiv_2307_06786.literal_chain_deletion_6m4_counterexample`
  (`Papers/arxiv_2307_06786/ReducedGraph.lean`), comparing the literal predicate
  `isDeletedChainEdgeIndexLiteral` (`reducedGraphLiteral`) against the amended rule.
- **Formalization**: Shifting the midpoint split by one step of $3$, i.e.
  $$\{e_3, e_6, \dots, e_{3m+3}\} \cup \{e_{3m+5}, e_{3m+8}, \dots, e_{6m+2}\}$$
  for $n = 6m + 4$, still deletes $2m + 1$ edges (leaving $4m + 3$ edges, matching `main.tex:479`),
  deletes $e_3$ for $n = 4$ (matching Example 5.2 and `main.tex:463`), preserves all hanging edges,
  and makes Propositions 5.3, 5.4, 4.2, and 6.2 hold for every admissible neighborly partition.

### 3. Minor parenthesization and API alignment notes

- **Theorem 1.1 (`main.tex:78`)**: The printed unilateral sum writes $q^{5k^2-k/2}$ without
  parentheses around the numerator, meaning $q^{(5k^2-k)/2}$ (matching Theorem 4.3,
  `main.tex:396`). `mmthm_tsum_unilateral` uses the intended pentagonal exponent
  `((5 * (k + 1) ^ 2 - (k + 1)) / 2)`.
- **Recurrence helper alignment**: `gfVertexEdge_recurrence` retains the `_hV : 1 ≤ V` parameter
  to match the signature of `edgevertexClosedForm_recurrence` (for $V = 0$, the identity
  degenerates to `0 = 0`).

## Source & Attribution

- **Title**: *Notes for Neighborly Partitions*
- **Author(s)**: Kathleen O'Hara, Dennis Stanton
- **Copyright**: Copyright © 2023 Kathleen O'Hara, Dennis Stanton (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.06786v1 (`arXiv:2307.06786v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
