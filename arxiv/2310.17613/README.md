# On The Toric Ideals of the Coloured Graphs of Reduced Words (`arXiv:2310.17613v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Praise Adeyemo, *"On The Toric Ideals of the Coloured Graphs of Reduced Words"* (`arXiv:2310.17613v1`), inside `namespace Papers.arxiv_2310_17613`.

## Formalization Notes

The notes below record statement discrepancies identified in the compiled LaTeX source `main.tex` (`arXiv:2310.17613v1`, lines 1–843) while formalizing Praise Adeyemo, *"On The Toric Ideals of the Coloured Graphs of Reduced Words"*. For each item below, the Lean 4 modules in `namespace Papers.arxiv_2310_17613` include both a compiling counterexample to the printed statement on canonical carriers and a proof of the repaired mathematical statement under standard Lean axioms.

---

### 1. Section 2, Equation (2.5) (`main.tex`, lines 330–332): Generating Function of Edge-Missing Polynomials

- **Printed statement**: For $P_{\ell(\lambda)}(e) = \sum_{k=1}^{\ell(\lambda)} (\ell(\lambda) + 1 - k) e^{\ell(\lambda) - k}$, Equation (2.5) writes
  $$\sum_{\ell(\lambda) \ge 2} P_{\ell(\lambda)}(e) z^{\ell(\lambda)} = \frac{z}{(1 - e)(1 - ez)^2}.$$
- **Note**: The denominator writes $(1 - e)$ in place of $(1 - z)$, and the left-hand sum starts at $\ell(\lambda) = 2$ while the numerator $z$ includes the $\ell(\lambda) = 1$ term $P_1(e) z = z$. Specializing to $e = 0$ and $z = 1/3$ gives $\sum_{\ell \ge 2} (1/3)^\ell = 1/6$, whereas $\frac{1/3}{(1 - 0)(1 - 0)^2} = 1/3$.
- **Lean counterexamples & amended theorems** (`StaircaseGraph.lean`):
  - Analytic counterexample at $e = 0, z = 1/3$: `hasSum_edgeMissingPoly_eval_zero_one_third` and `not_hasSum_edgeMissingPoly_eval_zero_printed_rhs`.
  - Formal power series counterexample over `Polynomial ℤ`: `edgeMissingPowerSeries_two_le_mul_ne_printed_rhs`.
  - Repaired bivariate generating functions:
    - `one_sub_X_mul_one_sub_C_X_mul_X_sq_mul_edgeMissingPowerSeries_one_le`: $(1 - z)(1 - ez)^2 \sum_{\ell \ge 1} P_\ell(e) z^\ell = z$.
    - `one_sub_X_mul_one_sub_C_X_mul_X_sq_mul_edgeMissingPowerSeries_two_le`: $(1 - z)(1 - ez)^2 \sum_{\ell \ge 2} P_\ell(e) z^\ell = z - (1 - z)(1 - ez)^2 z$.

---

### 2. Section 2, Theorem 2.7 & Corollary 2.8 (`main.tex`, lines 334–342 & 392): Edge Count and Cycle Qualification on $B_\lambda$

- **Printed statements**:
  1. Theorem 2.7 (`main.tex`, line 335) states that for $\ell(\lambda) \ge 3$, $B_\lambda$ has $\ell(\lambda)(\ell(\lambda) + 1)$ edges, summing $2 + 4 + \dots + 2(\ell(\lambda) - 1)$ to $\ell(\lambda)(\ell(\lambda) + 1)$ on line 338.
  2. Corollary 2.8 (`main.tex`, line 341) states $v + c - e = 1$ for "$c$ cycles", and line 392 remarks that "$B_\lambda$ admits only $4$-cycles".
- **Note**:
  1. Summing the inter-layer edge counts $2 + 4 + \dots + 2(\ell(\lambda) - 1) = 2 \sum_{j=1}^{\ell(\lambda)-1} j$ yields $\ell(\lambda)(\ell(\lambda) - 1)$, not $\ell(\lambda)(\ell(\lambda) + 1)$ (at $\ell(\lambda) = 3$, $B_{3,2,1}$ has $6$ edges rather than $12$).
  2. For $\ell(\lambda) \ge 4$, $B_\lambda$ contains simple cycles of length $\ge 6$ (for instance, the boundary $6$-cycle around two adjacent $4$-cycles in $B_{4,3,2,1}$); the planar Euler relation $v + c_4 - e = 1$ holds specifically when $c_4 = \binom{\ell(\lambda) - 1}{2}$ counts the bounded unit-square $4$-cycles:
     $$\binom{\ell + 1}{2} + \binom{\ell - 1}{2} - \ell(\ell - 1) = 1.$$
- **Lean counterexamples & amended theorems** (`StaircaseParity.lean`):
  - Edge-count counterexamples: `card_edgeFinset_staircaseGraph_ne_mul_add_one` (for all $\ell \ge 1$) and `card_edgeFinset_staircaseGraph_three_ne_twelve` ($6 \ne 12$ at $\ell = 3$).
  - Simple $6$-cycle witness on $B_{4,3,2,1}$: `exists_sixCycle_staircaseGraph_four`.
  - Repaired counts and Euler identity: `card_verts_staircaseGraph`, `card_edgeFinset_staircaseGraph` ($\ell(\ell - 1)$), `card_fourCycleFinset_staircaseGraph` ($\binom{\ell - 1}{2}$), `card_braidMoveEdges_zPerm` ($r - 2 = \ell(\lambda) - 1$ in `ReducedWordGraph.lean`), and `euler_identity_staircaseGraph`.

---

### 3. Section 2, Corollary 2.14 (`main.tex`, lines 384–386): Modulo-$4$ Residues of Parity Pairs

- **Printed statement**: For a parity pair $(B_{\lambda^1}, B_{\lambda^2})$, both graphs have an even (resp. odd) number of vertices if and only if $\ell(\lambda^1) \equiv 1 \pmod 4$ (resp. $\ell(\lambda^1) \equiv 3 \pmod 4$).
- **Note**: Because $|V(B_{\lambda^1})| = \binom{\ell(\lambda^1) + 1}{2}$, when $\ell(\lambda^1) = 4q + 1$ the vertex count $(2q + 1)(4q + 1)$ is odd (e.g., $\ell = 1 \mapsto (1, 3)$ and $\ell = 5 \mapsto (15, 21)$), whereas when $\ell(\lambda^1) = 4q + 3$ the vertex count $(2q + 2)(4q + 3)$ is even (e.g., $\ell = 3 \mapsto (6, 10)$, the parity pair highlighted on `main.tex` line 365). Thus the residues $1 \pmod 4$ and $3 \pmod 4$ are transposed.
- **Lean counterexamples & amended theorems** (`StaircaseParity.lean`):
  - Counterexamples at $\ell = 3$ and $\ell = 5$: `isParityPair_staircasePartition_three_four_counterexample` and `isParityPair_staircasePartition_five_six_counterexample`.
  - Repaired characterizations: `IsParityPair.even_card_iff_mod_four_eq_three` and `IsParityPair.odd_card_iff_mod_four_eq_one`.

---

### 4. Section 3, Theorem 3.2 (`main.tex`, lines 430–506): Chromatic Polynomial of $B_\lambda$ for $\ell(\lambda) \ge 5$

- **Printed statement**: For $\ell(\lambda) \ge 3$, $\chi_{B_\lambda}(k) = k(k - 1)^3(k^2 - 3k + 3)^m$ where $m = \binom{\ell(\lambda) - 1}{2}$.
- **Note**: The proof applies the $4$-cycle ladder formula of Lemma 3.1 (`chromaticPolynomial_fourCycleLadder`), which holds when successive $4$-cycles are glued along single edges with no shared interior grid vertices. Every chromatic polynomial of a graph on $v$ vertices is monic of degree $v$. Here $v = \binom{\ell + 1}{2}$, whereas the printed polynomial has degree $4 + 2\binom{\ell - 1}{2} = \ell^2 - 3\ell + 6$. The two degrees agree only at $\ell = 3$ ($6 = 6$) and $\ell = 4$ ($10 = 10$); for every $\ell \ge 5$, $\binom{\ell + 1}{2} < \ell^2 - 3\ell + 6$. At $\ell = 5$ and $k = 3$ colours, $B_{5,4,3,2,1}$ has $8856$ proper $3$-colourings whereas $3 \cdot 2^3 \cdot 3^6 = 17496$.
- **Lean counterexamples & amended theorems** (`ChromaticAndMatrix.lean`):
  - Exact chromatic polynomials at $\ell = 2, 3, 4$: `chromaticPolynomial_staircaseGraph_two`, `chromaticPolynomial_staircaseGraph_three`, and `chromaticPolynomial_staircaseGraph_four`.
  - Counterexamples for all $\ell \ge 5$ and at $(\ell, k) = (5, 3)$: `chromaticPolynomial_staircaseGraph_ne_printed` and `eval_three_chromaticPolynomial_staircaseGraph_five` ($8856 \ne 17496$).
  - Sharp characterization for $\ell \ge 3$: `chromaticPolynomial_staircaseGraph_eq_printed_iff` ($\chi_{B_\lambda} = \text{printed formula} \iff \ell = 3 \vee \ell = 4$).

---

### 5. Section 3, Theorem 3.7 (`main.tex`, lines 591–601): Parity-Pair Domain of the $\mathrm{GL}_2(\mathbb{C})$ Correspondence

- **Printed statement**: Line 591 introduces $\mathcal{V}$ as "the collection $\mathcal{V}$ of parity pairs in $\mathcal{B}$", whereas the displayed set-builder in Theorem 3.7 (`main.tex`, line 595) writes $\mathcal{V} = \{(B_{\lambda^1}, B_{\lambda^2}) \in \mathcal{B} \times \mathcal{B} : \ell(\lambda^1) \text{ is odd}\}$ without repeating the consecutiveness / parity-pair condition on $B_{\lambda^2}$.
- **Note**: On the unconstrained product $\{(B_{\lambda^1}, B_{\lambda^2}) : \ell(\lambda^1) \text{ odd}\}$, the matrix assignment depends only on $k = \lceil \ell(\lambda^1)/2 \rceil$, so $(B_{3,2,1}, B_{4,3,2,1})$ and $(B_{3,2,1}, B_{5,4,3,2,1})$ map to the same matrix while $|V(B_{5,4,3,2,1})| = 15 \ne 2(2)^2 + 2 = 10$. Requiring `IsParityPair` (equivalently consecutive staircase pairs with $\ell(\lambda^1)$ odd) matches both the prose on line 591 and the proof on lines 599–601.
- **Lean counterexample & amended theorems** (`ChromaticAndMatrix.lean`):
  - Counterexample on unconstrained pairs: `unconstrained_oddFirst_staircase_counterexample`.
  - Equivalence with consecutive odd-first pairs and $\mathrm{GL}_2(\mathbb{C})$ bijection: `isParityPair_iff_isConsecutiveStaircase_and_odd`, `parityPair_matrix_bijection`, `parityPair_matrix_bijection_complex`, and `parityPair_matrix_det_and_col_sums`.

---

### 6. Section 4, Conjecture I & Remark 4.2 (`main.tex`, lines 701–711): Monomial-Map Toric Ideal vs. Parity-Subidentity Ideal

- **Printed statement**: For $\mathcal{A} = (1\ 2\ \dots\ \ell(\lambda)\ |\mu|\ |\kappa|) \in \mathbb{Z}^{1 \times (\ell(\lambda) + 2)}$ and $\ell(\lambda) \ge 5$, Conjecture I states that the toric ideal $\mathcal{I}_{\mathcal{A}}$ has degree $\lceil \ell(\lambda)/2 \rceil \cdot \lfloor \ell(\lambda)/2 \rfloor$ and dimension $\ell(\lambda)$ and equals the ideal generated by the two primitive parity-subidentity binomials; Remark 4.2 states that these two binomials minimally generate $\ker(x_i \mapsto t^{a_i})$ and correspond to the Graver basis $\mathrm{Gr}(\mathcal{A})$.
- **Note**: Because $\mathcal{A}$ is a nonzero $1 \times (\ell + 2)$ matrix of rank $1$, the monomial homomorphism $K[x_1, \dots, x_\ell, x_{|\mu|}, x_{|\kappa|}] \to K[t]$ ($x_i \mapsto t^{a_i}$) is surjective onto $K[t]$ (since $a_1 = 1$), so its kernel $\mathcal{I}_{\mathcal{A}}$ has quotient isomorphic to $K[t]$ of Krull dimension $1 \ne \ell(\lambda)$, contains the quadric $x_1^2 - x_2$ (which does not lie in the two-binomial ideal), and $\mathrm{Gr}(\mathcal{A})$ strictly contains the four signed parity-subidentity vectors via $2 e_0 - e_1$. Conversely, the displayed two-binomial ideal itself has quotient isomorphic to $K[x_1, \dots, x_\ell]$ of Krull dimension $\ell(\lambda)$, is minimally generated by the two displayed binomials, and has generator total-degree product $\lceil \ell(\lambda)/2 \rceil \cdot \lfloor \ell(\lambda)/2 \rfloor$.
- **Lean counterexamples & companion theorems** (`PartitionIdentity.lean`, `ToricIdeals.lean`):
  - Disproofs for `cspiToricIdeal` and `graverBasis`: `cspiQuadricRelation_mem_cspiToricIdeal`, `cspiQuadricRelation_notMem_cspiSubidentityIdeal`, `cspiSubidentityIdeal_ne_cspiToricIdeal`, `cspiToricQuotientAlgEquiv`, `ringKrullDim_quotient_cspiToricIdeal`, `cspiTwoOneGraverVec_mem_graverBasis_sdiff`, and `graverBasis_cspiMatrix_ne_subidentities`.
  - Positive theorems for `cspiSubidentityIdeal` and Graver membership: `cspiSubidentityQuotientAlgEquiv`, `ringKrullDim_quotient_cspiSubidentityIdeal`, `cspiEvenBinomial_notMem_span_cspiOddBinomial`, `cspiOddBinomial_notMem_span_cspiEvenBinomial`, `mul_totalDegree_cspiBinomials`, `cspiOddGraverVec_mem_graverBasis`, and `cspiEvenGraverVec_mem_graverBasis`.

---

### 7. Section 4, Cartoon Diagram Edge Count (`main.tex`, line 713): Layer Indexing Convention

- **Printed statement**: Line 713 states that for $3 \le k \le \ell(\lambda)$, the disjoint vertex subsets $V_k$ and $V_{k-1}$ have $2(k - 1)$ edges between them.
- **Note**: In Equation (2.3) (`main.tex`, lines 286–290), $V_1, \dots, V_{\ell(\lambda)}$ are indexed from longest anti-diagonal to shortest ($|V_i| = \ell(\lambda) + 1 - i$), under which the number of edges between $V_k$ and $V_{k-1}$ is $2(\ell(\lambda) + 1 - k)$ (at $\ell = 5, k = 3$, there are $6 \ne 4$ edges between $V_3$ and $V_2$). In the cartoon diagram (`main.tex`, Figure 6, lines 715–753), nodes are instead labelled by their cardinality weight $w = |V_{\ell(\lambda) + 1 - w}| = w$, and the weight-$k$ and weight-$(k - 1)$ layers indeed share $2(k - 1)$ edges.
- **Lean counterexample & amended theorem** (`ToricIdeals.lean`):
  - Counterexample under Equation (2.3) indexing at $\ell = 5, k = 3$: `card_interLayerEdges_five_two_ne`.
  - Exact count under weight indexing: `card_interLayerEdges_weight_layer` (together with `card_interLayerEdges_staircaseGraph` in `StaircaseGraph.lean`).

---

### 8. Section 4, Monomial Map vs. Equation (4.3) (`main.tex`, lines 757–761 & 772): Cartoon Quadric Ideal $\mathcal{I}_{\mathcal{C}}$

- **Printed statement**: Lines 757–761 introduce the monomial homomorphism $x_i \mapsto t^i$ on $\mathbb{C}[x_0, \dots, x_\ell]$ and write Equation (4.3) for $\mathcal{I}_{\mathcal{C}} = \langle x_{\ell-2-i} x_{\ell-i} - x_{\ell-1-i}^2 : 0 \le i \le \ell - 2 \rangle$, followed by Conjecture 2 (`main.tex`, line 772) stating that $\mathcal{I}_{\mathcal{C}}$ is $2$-dimensional, generated by $\ell - 1$ quadrics, and of degree $2^{\ell - 1}$.
- **Note**: While $\mathcal{I}_{\mathcal{C}} \subseteq \ker(x_i \mapsto t^i)$, for every $\ell \ge 3$ this inclusion is strict: the cross-quadric $x_0 x_\ell - x_1 x_{\ell-1}$ vanishes under $x_i \mapsto t^i$ (cutting out the $1$-dimensional rational normal curve of degree $\ell$ in $\mathbb{P}^\ell$) yet does not belong to $\mathcal{I}_{\mathcal{C}}$ (witnessed at $(1, 0, \dots, 0, 1)$). Conjecture 2 holds unconditionally for the explicit quadric ideal $\mathcal{I}_{\mathcal{C}}$ defined by Equation (4.3) itself.
- **Lean counterexample & unconditional proof of Conjecture 2** (`ToricIdeals.lean`):
  - Containment and strictness for $\ell \ge 3$: `cartoonIdeal_le_ker_aeval`, `crossQuadric_mem_ker_aeval_sdiff_cartoonIdeal`, `range_rationalNormalCurve_subset_cartoonZeroLocus`, and `range_rationalNormalCurve_ssubset_cartoonZeroLocus` (`[1, 0, …, 0, 1]` lies in `cartoonZeroLocus` outside the rational normal curve).
  - Unconditional proof of Conjecture 2 for `cartoonIdeal`: `isGroebnerBasis_cartoonIdeal`, `cartoonQuadric_notMem_span_others` (minimal generation by $\ell - 1$ quadrics), `ringKrullDim_cartoonAlgebra` (Krull dimension $2$ of $\mathbb{K}[x_0, \dots, x_\ell]/\mathcal{I}_{\mathcal{C}}$), `cartoonHilbertPoly_natDegree` (projective dimension $1$), `cartoonHilbertPoly_leadingCoeff` (degree $2^{\ell - 1}$), and `finrank_cartoonHomogeneousIdeal_quotientGrading_eq_eval`.

## Source & Attribution

- **Title**: *On The Toric Ideals of the Coloured Graphs of Reduced Words*
- **Author(s)**: Praise Adeyemo
- **Copyright**: Copyright © 2023 Praise Adeyemo (`\copyrightinfo{}{}` in `main.tex`, retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2310.17613 (`arXiv:2310.17613v1`); arXiv `math.CO` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint (`arXiv:2310.17613v1`). Mathematical statements and proofs have been translated and formalized in Lean 4, including formal counterexamples and sharp repaired statements documented in `## Formalization Notes`. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope & Verification

All definitions, constructions, lemmas, propositions, theorems, corollaries, remarks, and concrete examples in the compiled portion of `main.tex` (`arXiv:2310.17613v1`, lines 1–843 up to `\end{document}`) are formalized **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero external or custom axioms:

- **Section 2 (Staircase Partitions, Reduced-Word Graphs, and Parity Pairs)**:
  - Proposition 2.1, Equation (2.1), the $5$-vertex/$5$-edge graph $\mathcal{G}_{35124}$ (Figure 2), Lemma 2.2 ($\ell(\sigma) = r + 1$), Proposition 2.3, Figure 3 ($\mathcal{G}_{4231} \cong B_{3,2,1}$), Propositions 2.4–2.5 (both the fiberwise graph isomorphism $\mathcal{G}_\sigma \cong B_\lambda$ and the family bijection `staircaseFamilyEquivZIndex` with pairwise graph non-isomorphism), Example 2.6 / Figure 4, Equation (2.3), Equation (2.4), Proposition 2.9, Definitions 2.10–2.12, and Theorem 2.13 are proved directly as stated.
  - Equation (2.5), the total edge count in Theorem 2.7 (together with the cycle qualification in Corollary 2.8), and the modulo-$4$ residues in Corollary 2.14 have statement discrepancies in `arXiv:2310.17613v1`; each is formalized with both a concrete counterexample to the printed formula and a proof of the sharp mathematical identity (see `## Formalization Notes`).
- **Section 3 (Chromatic Polynomials, Two-Colour Separations, and $\mathrm{GL}_2(\mathbb{C})$ Matrices)**:
  - Lemma 3.1 (the $4$-cycle ladder $C_4^{2d+2}$ on `Combinatorics.Grid.rectGridGraph`), Corollary 3.3 ($\chi(B_\lambda) = 2$), Equations (3.1)–(3.2), Proposition 3.4, Proposition 3.5, Remark 3.6, and Example 3.9 are proved under standard Lean axioms.
  - Theorem 3.2 is proved for $\ell(\lambda) \in \{3, 4\}$ and shown to hold for $\ell(\lambda) \ge 3$ if and only if $\ell(\lambda) \in \{3, 4\}$, with explicit counterexamples for all $\ell(\lambda) \ge 5$ (including $\chi_{B_{5,4,3,2,1}}(3) = 8856 \ne 17496$). Theorem 3.7 is proved on `IsParityPair` (resolving the omitted consecutiveness condition in the displayed set-builder; see `## Formalization Notes`).
- **Section 4 (Colour Separation Partition Identities and Cartoon Toric/Quadric Ideals)**:
  - Equations (4.1)–(4.2), Lemma 4.1, non-primitivity of the colour separation partition identity, and primitivity of its two parity subidentities are proved.
  - For **Conjecture I** and **Remark 4.2**, we formalize both the monomial-map toric ideal $\mathcal{I}_{\mathcal{A}} = \ker(x_i \mapsto t^{a_i})$ (`cspiToricIdeal`, isomorphic quotient $K[t]$ of Krull dimension $1$, containing $x_1^2 - x_2$) and the displayed two-binomial parity-subidentity ideal (`cspiSubidentityIdeal`, isomorphic quotient $K[x_1, \dots, x_\ell]$ of Krull dimension $\ell$, minimally $2$-generated with generator total-degree product $\lceil \ell/2 \rceil \cdot \lfloor \ell/2 \rfloor$), and show that the Graver basis $\mathrm{Gr}(\mathcal{A})$ contains both primitive subidentity vectors strictly (`2 e_0 - e_1` lies outside them).
  - Equation (4.5) and **Conjecture 2** (`main.tex` lines 766–772) are formalized and **proved unconditionally** under standard Lean axioms for the cartoon quadric ideal $\mathcal{I}_{\mathcal{C}} = \langle x_{\ell-2-i} x_{\ell-i} - x_{\ell-1-i}^2 : 0 \le i \le \ell - 2 \rangle$ and its projective zero locus `cartoonZeroLocus` in $\mathbb{P}^{\ell(\lambda)}$: via a degree-reverse-lexicographic Gröbner basis (`isGroebnerBasis_cartoonIdeal`), $\mathcal{I}_{\mathcal{C}}$ is minimally generated by the $\ell - 1$ quadrics (`cartoonQuadric_notMem_span_others`), `cartoonAlgebra K ℓ` has Krull dimension $2$ (`ringKrullDim_cartoonAlgebra`, cutting out a projective curve in $\mathbb{P}^\ell$ strictly containing the rational normal curve for $\ell \ge 3$), and its graded Hilbert polynomial $P_{\mathcal{C}}(t) = 2^{\ell-1}(t+1) - (\ell-1)2^{\ell-2}$ has degree $1$ and projective multiplicity $2^{\ell-1}$ (`finrank_cartoonHomogeneousIdeal_quotientGrading_eq_eval`).

## Module Map

| Module | Lines | Mathematical Contents |
|:--- | ---: |:--- |
| `Papers/arxiv_2310_17613/` | 75 | Top-level umbrella re-exporting all seven modules in `namespace Papers.arxiv_2310_17613`. |
| `Papers/arxiv-2310.17613/StaircaseGraph.lean` | 1,123 | Triangular numbers, `IsStaircase`, `staircasePartition`, Proposition 2.1, Eq. (2.1), grid/Ferrers graphs `natGridGraph`, `ferrersGraph`, `partitionGraph`, `staircaseGraph` on `Combinatorics.Grid.gridGraphZ2`, anti-diagonal layers `diagonalLayer` (Eq. (2.3)), and `edgeMissingPoly` (Eqs. (2.4)–(2.5)). |
| `Papers/arxiv-2310.17613/ReducedWords.lean` | 1,440 | Permutation family `zPerm` (`r ≥ 4`) on `TauCeti.permCoxeterSystem`, Coxeter length $r + 1$ (Lemma 2.2), explicit inductive reduced words `tCellWord` / `zCellWord`, and the $5$-vertex/$5$-edge graph $\mathcal{G}_{35124}$ on `CoxeterSystem.reducedWordGraph` (Figure 2). |
| `Papers/arxiv-2310.17613/ReducedWordGraph.lean` | 1,419 | Bijection between `(TauCeti.permCoxeterSystem r).ReducedWord (zPerm r hr)` and staircase Ferrers cells (Proposition 2.3), graph isomorphism `reducedWordGraphIsoStaircaseGraph`, family bijection `staircaseFamilyEquivZIndex` with pairwise non-isomorphism (Propositions 2.4–2.5 & Figures 3–4), and exact length-three braid-move edge count $r - 2$ on `CoxeterSystem.IsBraidMoveOfLen` (Theorem 2.7). |
| `Papers/arxiv-2310.17613/StaircaseParity.lean` | 1,378 | $4$-cycle enumeration `fourCycleFinset`, vertex/edge/$4$-cycle counts (Theorem 2.7), Euler relation $v + c_4 - e = 1$ (Corollary 2.8), subgraph poset (Proposition 2.9), `IsConsecutiveStaircase`, `IsParityPair`, Theorem 2.13, Corollary 2.14, and $2$-colour separations `μCard` / `κCard` / `colorBalance` (Propositions 3.4–3.5 & Remark 3.6). |
| `Papers/arxiv-2310.17613/ChromaticAndMatrix.lean` | 1,429 | Ladder graph `fourCycleLadder` on `Combinatorics.Grid.rectGridGraph` and Lemma 3.1, staircase chromatic polynomials (Theorem 3.2 for $\ell = 3, 4$ and disproof for $\ell \ge 5$), Corollary 3.3 (`chromaticNumber = 2`), and $\mathrm{GL}_2(\mathbb{C})$ parity-pair correspondence (Theorem 3.7 & Example 3.9). |
| `Papers/arxiv-2310.17613/PartitionIdentity.lean` | 1,163 | `PartitionIdentity`, `IsPrimitive`, `cspiIdentity`, Lemma 4.1 (`nodup_cspiParts`), primitive subidentities `cspiOddSubidentity` / `cspiEvenSubidentity`, and comparison of `cspiToricIdeal` with `cspiSubidentityIdeal` (Conjecture I & Remark 4.2). |
| `Papers/arxiv-2310.17613/ToricIdeals.lean` | 1,389 | Graver basis analysis on `Matrix.graverBasis` (Remark 4.2), cartoon diagram edge counts, `cartoonQuadric` / `cartoonIdeal` / `cartoonAlgebra` / `cartoonZeroLocus` (Eqs. (4.3)–(4.6)), and unconditional Gröbner/Krull/Hilbert proof of Conjecture 2. |

## Canonical Upstream Carriers Used

- **Partitions & Young Diagrams**: `Nat.Partition`, `YoungDiagram`, `YoungDiagram.staircase`, `Nat.Partition.IsSelfConjugate`, `Nat.Partition.selfConjugateEquivOddFinset` (`PaperLib.Combinatorics.Young.SelfConjugate`).
- **Planar & Rectangular Grids**: `Combinatorics.Grid.gridGraphZ2` (`PaperLib.Combinatorics.Grid.Polyomino`), `Combinatorics.Grid.rectGridGraph` (`PaperLib.Combinatorics.Grid.RectGrid`).
- **Coxeter Systems, Reduced Words & Symmetric Groups**: `Equiv.Perm (Fin r)`, `TauCeti.permCoxeterSystem`, `CoxeterMatrix.A`, `CoxeterSystem.ReducedWord`, `CoxeterSystem.reducedWordGraph`, `CoxeterSystem.IsBraidMoveOfLen` (`PaperLib.GroupTheory.Coxeter.ReducedWordGraph.Basic`, `TauCeti.GroupTheory.Coxeter.{BraidEquivalence,Matrix}`, `TauCeti.GroupTheory.Perm.Coxeter`).
- **Graphs & Chromatic Polynomials**: `SimpleGraph`, `SimpleGraph.Subgraph`, `SimpleGraph.Walk.IsCycle`, `SimpleGraph.chromaticNumber`, `SimpleGraph.chromaticPolynomial` (`PaperLib.Combinatorics.SimpleGraph.ChromaticPolynomial`).
- **Linear Groups**: `Matrix (Fin m) (Fin n) R`, `GL (Fin 2) K`, `GL (Fin 2) ℂ` (`Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs`).
- **Commutative Algebra, Toric Ideals, Projective Zero Loci, Graver & Gröbner Bases**: `TauCeti.toricIdeal`, `Matrix.graverBasis` (`PaperLib.Optimization.IntegerProgramming.GraverBasis`), `TauCeti.MonomialOrder.degRevLex`, `MonomialOrder.IsGroebnerBasis`, `HomogeneousIdeal.quotientGrading`, `ringKrullDim`, `MvPolynomial.hankelQuadric`, `Projectivization.zeroLocus`, and `Projectivization.rationalNormalCurve` (`PaperLib.AlgebraicGeometry.ProjectiveEmbeddings.RationalNormalCurve`).
