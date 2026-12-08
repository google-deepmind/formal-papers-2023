# Formalization of arXiv:2309.11785

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Satoshi Kamei, *Cheeger type inequalities for high dimensional simplicial
complexes* (`arXiv:2309.11785v1`, submitted 2023-09-21).

All definitions, lemmas, claims, theorems, and worked examples in the compiled source
(`cheeger_complex.tex`) are proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`). Two minor arithmetic slips in Example 4.2 (`cheeger_complex.tex:366`,
`cheeger_complex.tex:379`) are formally disproved and corrected; see `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2309_11785/` — Umbrella module re-exporting all submodules.
- `Papers/arxiv_2309_11785/Defs.lean` — Core definitions and structural lemmas:
  - Graph cut ratio `graphCutRatio`, graph Cheeger constant `graphCheegerConst` (**Definition 2.1**),
    Hoory–Linial–Wigderson edge-expansion constant `hlwExpansionConst` (using the standard
    $0 < |A| \le |V|/2$ convention from [HLW]), and second largest adjacency eigenvalue
    `adjSecondLargestEigenvalue`.
  - Simplicial complex face sets `facesOfDim`, face degree `faceDegree`, codimension-one
    regularity `IsCodimOneRegular` (constant degree $D$), vertex codimension-one degree
    `vertexCodimOneDegree` ($\delta(v)$) and minimum `minVertexCodimOneDegree` ($\delta_{\min}$),
    crossing $n$-faces `crossingFaces` ($F(A, V \setminus A)$), simplicial cut ratio
    `simplicialCutRatio`, and simplicial Cheeger constant `simplicialCheegerConst`
    (**Definition 1.1**, $H(X)$).
  - Embedded graph `EmbeddedVertex`, `embeddedGraph`, and its $(n \cdot D)$-regularity
    (`isRegularOfDegree_embeddedGraph`).
- `Papers/arxiv_2309_11785/GraphCheeger.lean` — Section 2 graph Cheeger inequalities:
  - Comparison between $\phi(G)$ and $h(G)$ (`hlwExpansionConst_le_graphCheegerConst`,
    `graphCheegerConst_le_two_mul_hlwExpansionConst`) and the [HLW] Cheeger inequality
    (`hlw_cheeger_inequality`).
  - **Theorem 2.2** (`theorem_2_2`): $d - \lambda \le h(G) \le 2\sqrt{2d(d - \lambda)}$ for finite
    connected $d$-regular graphs.
  - General regular lower bound `graphCheeger_lower_bound_of_regular`: $d - \lambda \le h(G)$ for
    any finite $d$-regular graph with $|V| \ge 2$ (covering disconnected embedded graphs via
    `adjSecondLargestEigenvalue_eq_degree_of_not_connected`).
- `Papers/arxiv_2309_11785/TwoDim.lean` — Section 3 and **Theorem 1.2**:
  - **Lemma 3.1** (`lemma_3_1`): any minimizing cut $A$ induces a connected subgraph of the
    1-skeleton.
  - **Lemma 3.2** (`lemma_3_2`): construction of $B \subset W$ with $0 < |B| < |W|$,
    $|E(B, W \setminus B)| / 2 \le |F(A, V \setminus A)|$, $|A| \le |B|$, and
    $|V \setminus A| \le 2 |W \setminus B| / \delta_{\min}$.
  - **Theorem 1.2** (`theorem_1_2`):
    $\frac{|V| \cdot \delta_{\min} \cdot (2D - \lambda)}{4 |W|} \le H(X)$.
- `Papers/arxiv_2309_11785/HighDim.lean` — Section 4 and **Theorem 1.3**:
  - **Claim 4.1** (`claim_4_1`): any bipartition of an $n$-simplex ($n \ge 2$) yields $n$ or
    $n + 1$ crossing $(n - 1)$-faces.
  - **Lemma 4.2** (`lemma_4_2`): construction of $B \subset W$ with $1 \le |B| < |W|$,
    $|E(B, W \setminus B)| \le k(n + 1 - k)|F(A, V \setminus A)|$ ($k = \lfloor (n + 1) / 2 \rfloor$),
    and $|V \setminus A| \le n |W \setminus B| / \delta_{\min}$.
  - **Theorem 1.3** (`theorem_1_3`): for $n > 2$,
    $\frac{2 \delta_{\min} \cdot (nD - \lambda)}{|W| \cdot n \cdot k \cdot (n + 1 - k)} \le H(X)$.
- `Papers/arxiv_2309_11785/Examples.lean` — Section 5 Examples 4.1–4.2 and Theorem 1.3 witness:
  - **Example 4.1**: single 2-simplex (`example1Complex`), proving $H = 3/2$, $\lambda = -1$, and
    exact equality in Theorem 1.2 (`example1Complex_equality`).
  - **Example 4.2**: 2-skeleton of the 4-simplex (`example2Complex`), isomorphism to the paper's
    $10 \times 10$ adjacency matrix (`example2_embeddedGraph_iso`), $\lambda = 1$, exact
    $H = 15/2$ (`example2Complex_cheegerConst`) with disproof `example2Complex_cheegerConst_ne_five`,
    and exact Theorem 1.2 lower bound $5/2$ (`example2Complex_theorem_1_2_rhs`) with disproof
    `example2Complex_theorem_1_2_rhs_ne_two`.
  - **Theorem 1.3 non-vacuity witness**: 3-simplex $\Delta^3$ (`simplex3Complex`, $n = 3$, $D = 1$,
    $\delta_{\min} = 3$, $|W| = 4$, $\lambda = -1$).
- `Papers/arxiv_2309_11785/Example3.lean` — Section 5 **Example 4.3**:
  - 8-vertex bicapped octahedron (`example3Complex`), isomorphism to the paper's $18 \times 18$
    adjacency matrix (`example3_embeddedGraph_iso`), $H = 3$ (`example3Complex_cheegerConst`),
    $\lambda = 1 + \sqrt{5}$ (`example3Complex_secondEigenvalue`), and Theorem 1.2 lower bound
    $(3 - \sqrt{5})/3$ (`example3Complex_theorem_1_2_rhs`).

## Formalization Notes

Compiled source: `cheeger_complex.tex` (`arXiv:2309.11785v1`, submitted
2023-09-21).

All main theorems (Theorems 1.2, 1.3, 2.2), lemmas (Lemmas 3.1, 3.2, 4.2), Claim 4.1, and Examples
4.1 and 4.3 hold as stated. Two minor arithmetic slips occur in the numerical evaluation of Example
4.2; Theorem 1.2 continues to hold for Example 4.2 with the corrected values ($5/2 \le 15/2$).

1. **Example 4.2 — simplicial Cheeger constant $H(X)$** (`cheeger_complex.tex:366`,
   `arXiv:2309.11785v1`):
   - **Compiled claim**: For the 2-skeleton of the 4-simplex ($|V| = 5$, 10 edges of degree
     $D = 3$, 10 triangles), the paper writes $H = \frac{5 \cdot 6}{2 \cdot 3} = 5$.
   - **Issue & corrected value**: Any partition of the 5 vertices into subsets of sizes 2 and 3 has
     only 1 triangle completely inside the 3-vertex side and 0 inside the 2-vertex side, leaving
     $|F(A, V \setminus A)| = 10 - 1 = 9$ crossing triangles (not $6$), giving cut ratio
     $\frac{5 \cdot 9}{2 \cdot 3} = \frac{15}{2}$. Any partition of sizes 1 and 4 has
     $|F(A, V \setminus A)| = \binom{4}{2} = 6$ crossing triangles, also giving cut ratio
     $\frac{5 \cdot 6}{1 \cdot 4} = \frac{15}{2}$. Thus $H(X) = \frac{15}{2} \ne 5$.
   - **Formalization**: Proved under standard Lean axioms in
     `Papers.arxiv_2309_11785.example2Complex_cheegerConst` ($H(X) = 15/2$) and disproved in
     `Papers.arxiv_2309_11785.example2Complex_cheegerConst_ne_five` ($H(X) \ne 5$).

2. **Example 4.2 — Theorem 1.2 lower bound substitution** (`cheeger_complex.tex:379`,
   `arXiv:2309.11785v1`):
   - **Compiled claim**: Evaluating the Theorem 1.2 right-hand side for Example 4.2, the paper
     writes $\frac{|V| \cdot \delta_{\min}}{4 |W|}(2D - \lambda) = \frac{4 \cdot 4}{4 \cdot 10}(2 \cdot 3 - 1) = 2$.
   - **Issue & corrected value**: Since $|V| = 5$ (not $4$), $\delta_{\min} = 4$, $|W| = 10$,
     $D = 3$, and $\lambda = 1$, the lower bound evaluates to
     $\frac{5 \cdot 4}{4 \cdot 10}(2 \cdot 3 - 1) = \frac{5}{2} \ne 2$.
   - **Formalization**: Proved under standard Lean axioms in
     `Papers.arxiv_2309_11785.example2Complex_theorem_1_2_rhs` (value $5/2$) and disproved in
     `Papers.arxiv_2309_11785.example2Complex_theorem_1_2_rhs_ne_two` (value $\ne 2$).

## Source & Attribution

- **Title**: *Cheeger type inequalities for high dimensional simplicial complexes*
- **Author(s)**: Satoshi Kamei
- **Copyright**: Copyright © 2023 Satoshi Kamei (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.11785 (`arXiv:2309.11785v1`, submitted 2023-09-21); arXiv math.CO
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
