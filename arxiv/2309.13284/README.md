# Strong Resolving Graph of the Intersection Graph in Commutative Rings (`arXiv:2309.13284v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of E. Dodongeh, A. Moussavi, and R. Nikandish, *"Strong resolving graph of the intersection graph in commutative rings"* (`arXiv:2309.13284v1`), proved completely under standard Lean axioms (`[propext, Classical.choice, Quot.sound]`, zero `sorry`s, and zero extra axioms).

## Formalization Notes

The following discrepancies were identified while formalizing E. Dodongeh, A. Moussavi, and R. Nikandish, *"Strong resolving graph of the intersection graph in commutative rings"* (`arXiv:2309.13284v1`, `main.tex`).

### 1. Mixed-Product Zero-Free Clique Size and `m = 1, n₁ = 1` Boundary Case (Section 3, Lemmas 3.4–3.6 and Proof of Theorem 3.2)

- **Source location (`arXiv:2309.13284v1`)**: `main.tex`, Section 3, Lemma 3.4(1) (line 426), Lemma 3.5 (lines 435–438), Lemma 3.6 (lines 442–446), and the proof of Theorem 3.2 (lines 457–462).
- **Note**:
  Let $R \cong \bigl(\prod_{i=1}^m R_i\bigr) \times \bigl(\prod_{j=1}^n \mathbb{F}_j\bigr)$ with $m, n \ge 1$, each $R_i$ a local Artinian PIR that is not a field ($n_i = |\mathrm{Id}^*(R_i)|$), and each $\mathbb{F}_j$ a field.
  1. **Zero-free clique cardinality in Lemma 3.5**: Each field factor $\mathbb{F}_j$ has only $1$ nonzero ideal ($\mathbb{F}_j$ itself), and $R$ itself is excluded from $\mathrm{Id}^*(R)$. Therefore, the set $A_0$ of proper nonzero ideals of $R$ having no zero coordinate has cardinality
     $$|A_0| = \prod_{i=1}^m (n_i + 1) - 1,$$
     rather than $\prod_{i=1}^m (n_i + 1) 2^n$ (which counts zero components in the field factors as well and does not subtract $1$ for $R$ itself).
  2. **Boundary case $m = 1, n_1 = 1$ in Lemmas 3.4(1), 3.5, and 3.6**: Whenever $\prod_{i=1}^m (n_i + 1) \ge 3$, we have $|A_0| \ge 2$, so every element of $A_0$ has another partner in $A_0$ at mutual maximal distance. However, when $m = 1$ and $n_1 = 1$ (e.g., $R_1 = \mathbb{Z}/4\mathbb{Z}$ and $\mathbb{F}_1 = \mathbb{Z}/2\mathbb{Z}$, so $R = (\mathbb{Z}/4\mathbb{Z}) \times (\mathbb{Z}/2\mathbb{Z})$), $|A_0| = 1$. Its unique element $I_0 = (2\mathbb{Z}/4\mathbb{Z}) \times (\mathbb{Z}/2\mathbb{Z})$ is adjacent to every other vertex of $G(R)$, while every other vertex $J \in V(G(R)) \setminus A_0$ has a zero-coordinate complement $J^c$ at distance $2 > 1 = d(I_0, J)$ from $J$. Thus $I_0$ has no mutually maximally distant partner in $G(R)$:
     - $V(G(R)_{SR}) = V(G(R)) \setminus A_0 \neq V(G(R))$ (counterexample to Lemma 3.4(1)),
     - $G(R)_{SR} \simeq_g H$ (on $3$ vertices) rather than $K_{(n_1 + 1)2^n} \oplus H$ (which would have $4 + 3 = 7$ vertices, giving a counterexample to Lemma 3.5), and
     - $\beta(G(R)_{SR}) = \beta(H) = 2^{m+n-1} - 1 = 1 \neq 2^{1+1-1} = 2$ (counterexample to Lemma 3.6).
  3. **Intermediate expression in the proof of Theorem 3.2 (line 460)**: The proof writes $|V(G(R)_{SR})| = \prod_{i=1}^m (n_i + 1) 2^n - 2$ and $\mathrm{sdim}(G(R)) = \prod_{i=1}^m (n_i + 1) 2^n - 2^{m+n-1} - 2$ (instead of $\prod_{i=1}^m (n_i + 2) 2^n - 2$ when $|A_0| \ge 2$, or $- 3$ when $|A_0| = 1$). On $R = (\mathbb{Z}/4\mathbb{Z}) \times (\mathbb{Z}/2\mathbb{Z})$, the proof's intermediate expression evaluates to $(1+1)\cdot 2^1 - 2^1 - 2 = 0$, whereas $\mathrm{sdim}(G(R)) = 2$. Remarkably, the theorem statement itself (line 455),
     $$\mathrm{sdim}(G(R)) = \prod_{i=1}^m (n_i + 2) 2^n - 2^{m+n-1} - 2,$$
     holds unconditionally for all $m, n \ge 1$ because in the case $m = 1, n_1 = 1$ the $-1$ shift in $|V(G(R)_{SR})|$ and the $-1$ shift in $\beta(G(R)_{SR})$ cancel in $|V(G(R)_{SR})| - \beta(G(R)_{SR})$.
- **Counterexamples & Amended Statements (`Papers/arxiv_2309_13284/Errata.lean`, `Papers/arxiv_2309_13284/MixedProduct.lean`)**:
  - Counterexamples on $R = (\mathrm{Fin}\, 1 \to \mathbb{Z}/4\mathbb{Z}) \times (\mathrm{Fin}\, 1 \to \mathbb{Z}/2\mathbb{Z})$: `erratum1_refutes_dimprod7_part1`, `erratum1_refutes_dimprod8`, `erratum1_refutes_dimprod9`, `erratum1_refutes_isomorphism4_proof_formula`.
  - Sharp amended statements in `Papers/arxiv_2309_13284/MixedProduct.lean`:
    - When $\prod_{i=1}^m (n_i + 1) \ge 3$: `dimprod7_vertex_of_two_le`, `dimprod8_iso_of_two_le` ($G(R)_{SR} \simeq_g K_{\prod (n_i + 1) - 1} \oplus H$), `dimprod9_of_two_le`.
    - When $\prod_{i=1}^m (n_i + 1) = 2$: `dimprod7_vertex_of_eq_one`, `dimprod8_iso_of_eq_one` ($G(R)_{SR} \simeq_g H$), `dimprod9_of_eq_one`.
    - Unconditional theorem for all $m, n \ge 1$: `isomorphism4`.

### 2. Typographical Subscript in Theorem 2.1 Statement Display (Section 2)

- **Source location (`arXiv:2309.13284v1`)**: `main.tex`, Section 2, Theorem 2.1, line 268.
- **Note**: The display in the statement of Theorem 2.1 prints $\mathrm{sdim}(G(R)_{SR}) = 2^n - 2^{n-1} - 1$ rather than $\mathrm{sdim}(G(R)) = 2^n - 2^{n-1} - 1$ (whereas the Section 2 title, abstract/introduction, and the proof via Oellermann–Peters-Fransen and Gallai's theorem compute $\mathrm{sdim}(G(R))$). For $n = 3$ and $R = \mathrm{Fin}\, 3 \to \mathbb{Z}/2\mathbb{Z}$, $G(R)_{SR}$ is the $6$-vertex net graph whose own strong resolving graph is $K_3$, so $\mathrm{sdim}(G(R)_{SR}) = 2 \neq 3 = 2^3 - 2^{3-1} - 1$, while $\mathrm{sdim}(G(R)) = 3$.
- **Counterexample & Amended Statement (`Papers/arxiv_2309_13284/Errata.lean`, `Papers/arxiv_2309_13284/Reduced.lean`)**:
  - Counterexample on $R = \mathrm{Fin}\, 3 \to \mathbb{Z}/2\mathbb{Z}$: `erratum2_refutes_literal_dimprod22_subscript`.
  - Amended statement: `dimprod22` in `Papers/arxiv_2309_13284/Reduced.lean`.

## Source & Attribution

- **Title**: *Strong resolving graph of the intersection graph in commutative rings*
- **Author(s)**: E. Dodongeh, A. Moussavi, R. Nikandish
- **Copyright**: Copyright © 2023 E. Dodongeh, A. Moussavi, R. Nikandish (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.13284 (`arXiv:2309.13284`, formalized version `arXiv:2309.13284v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Summary & Scope

Given a commutative unital ring $R$, the **intersection graph of ideals** $G(R)$ (`Ideal.intersectionGraph R`) has vertex set $\mathrm{Id}^*(R)$ (all proper nonzero ideals of $R$), with distinct ideals $I, J \in \mathrm{Id}^*(R)$ adjacent whenever $I \cap J \neq 0$. Two distinct vertices $u, v$ are **mutually maximally distant** (`SimpleGraph.MutuallyMaximallyDistant`) when $d(v, w) \le d(u, v)$ for every $w \in N(u)$ and $d(u, w) \le d(u, v)$ for every $w \in N(v)$. The **strong resolving graph** $G(R)_{SR}$ (`(Ideal.intersectionGraph R).strongResolvingVertexGraph`) is the graph on all vertices admitting a mutually maximally distant partner, with adjacency given by mutual maximal distance.

This formalization covers all sections, propositions, lemmas, theorems, corollaries, and worked examples of `arXiv:2309.13284v1` under standard Lean axioms:

1. **General finiteness & graph-theoretic tools** (Section 2, `Reduced.lean`):
   - **Proposition 2.1 (`dimfinite`)**: For any commutative ring $R$ that is not a field, $\mathrm{sdim}(G(R)) < \infty$ if and only if $|\mathrm{Id}^*(R)| < \infty$.
   - **Lemma 2.1 (`oellermann_strongMetricDim`) & Lemma 2.2 (`gallai_theorem`)**: Proved directly via the general Oellermann–Peters-Fransen theorem ($\mathrm{sdim}(G) = \alpha(G_{SR})$) and Gallai's identity ($\alpha(H) + \beta(H) = |V(H)|$).

2. **Reduced rings** (Section 2, `Reduced.lean`):
   - For $n \ge 2$ and $R \cong \prod_{i=1}^n \mathbb{F}_i$ with each $\mathbb{F}_i$ a field:
     - **Lemma 2.3 (`lemma2g_vertex`, `lemma2g_adj`) & Corollary 2.1 (`cor1_iso`)**: $V(G(R)_{SR}) = V(G(R))$ and $G(R)_{SR} \simeq_g \overline{G(R)}$.
     - **Lemma 2.4 (`dimprod2`)**: $\beta(G(R)_{SR}) = 2^{n-1} - 1$.
     - **Theorem 2.1 (`dimprod22`)**: $\mathrm{sdim}(G(R)) = 2^n - 2^{n-1} - 1$.

3. **Non-reduced products without field factors** (Section 3, Part 1, `NonReduced.lean`):
   - For $m \ge 2$ and $R \cong \prod_{i=1}^m R_i$ where each $R_i$ is a commutative local Artinian principal ideal ring (PIR) that is not a field ($n_i = |\mathrm{Id}^*(R_i)|$):
     - **Remark 3.1 (`sameSupport`, `zeroCompCount`) & Lemma 3.1 (`dimprod4_*`)**: $V(G(R)_{SR}) = V(G(R))$, with adjacency determined by support equivalence (`[I] = [J]` or `I \cap J = 0`).
     - **Lemma 3.2 (`dimprod5`, `dimprod5_iso`, `dimprod5_connected`)**: $G(R)_{SR} \simeq_g K_{\prod_{i=1}^m (n_i + 1) - 1} \oplus H$ where $H$ is connected.
     - **Lemma 3.3 (`dimprod6`)**: $\beta(G(R)_{SR}) = 2^{m-1}$.
     - **Theorem 3.1 (`isomorphism3`)**: $\mathrm{sdim}(G(R)) = \prod_{i=1}^m (n_i + 2) - 2^{m-1} - 2$.

4. **Mixed products with both non-field PIR and field factors** (Section 3, Part 2, `MixedProductSupport.lean` & `MixedProduct.lean`):
   - For $m, n \ge 1$ and $R \cong \bigl(\prod_{i=1}^m S_i\bigr) \times \bigl(\prod_{j=1}^n \mathbb{F}_j\bigr)$ where each $S_i$ is a commutative local Artinian PIR non-field ($n_i = |\mathrm{Id}^*(S_i)|$) and each $\mathbb{F}_j$ is a field:
     - **Lemmas 3.4–3.6 (`dimprod7_*`, `dimprod8_*`, `dimprod9_*`)**: Both the generic regime $\prod_{i=1}^m (n_i + 1) \ge 3$ (where $V(G(R)_{SR}) = V(G(R))$, $G(R)_{SR} \simeq_g K_{\prod_{i=1}^m (n_i + 1) - 1} \oplus H$, and $\beta(G(R)_{SR}) = 2^{m+n-1}$) and the boundary regime $\prod_{i=1}^m (n_i + 1) = 2$ (namely $m = 1, n_1 = 1$, where $V(G(R)_{SR}) = V(H)$, $G(R)_{SR} \simeq_g H$, and $\beta(G(R)_{SR}) = 2^{m+n-1} - 1$).
     - **Theorem 3.2 (`isomorphism4`)**: Holds unconditionally for all $m, n \ge 1$:
       $$\mathrm{sdim}(G(R)) = \Bigl(\prod_{i=1}^m (n_i + 2)\Bigr) 2^n - 2^{m+n-1} - 2.$$

5. **Worked examples, Figures 1–2 graph models, and formalization notes** (`Examples.lean`, `Errata.lean`):
   - Explicit graph models for Figure 1 in Section 2 ($n = 3$ fields, net graph) and Figure 2 in Section 3 ($m = 2$, $n_1 = n_2 = 2$, $K_8 \oplus K_6$; note that the LaTeX source reuses the same figure label as Figure 1), concrete ring instantiations (`Fin 3 → ZMod 2`, `Fin 2 → ZMod 8`, `(Fin 2 → ZMod 4) × (Fin 1 → ZMod 2)`, `(Fin 1 → ZMod 4) × (Fin 1 → ZMod 2)`), and compiling counterexamples for the two discrepancies documented in `## Formalization Notes`.

## Module Map

| Source Location (`arXiv:2309.13284v1`) | Lean Module | Key Declarations |
| --- | --- | --- |
| Root export | `Papers/arxiv_2309_13284/` | Public re-export of all paper modules |
| Section 2 (Proposition 2.1–Theorem 2.1) | `Papers/arxiv_2309_13284/Reduced.lean` | `dimfinite`, `oellermann_strongMetricDim`, `gallai_theorem`, `piIdealComplement`, `lemma2g_vertex`, `lemma2g_adj`, `cor1_iso`, `dimprod2`, `dimprod22` |
| Section 3, Part 1 (Remark 3.1–Theorem 3.1) | `Papers/arxiv_2309_13284/NonReduced.lean` | `sameSupport`, `zeroCompCount`, `dimprod4_*`, `dimprod5`, `dimprod5_iso`, `dimprod5_connected`, `dimprod6`, `isomorphism3` |
| Section 3, Part 2 support | `Papers/arxiv_2309_13284/MixedProductSupport.lean` | `mixedLeftComp`, `mixedRightComp`, `mixedSameSupport`, `mixedZeroCompCount`, `mixedNonZeroCompSubgraph`, `piComp`, `piSameSupport`, `piZeroCount`, `piNonZeroCompSubgraph`, `piNonZeroCompSubgraph_connected`, `piNonZeroCompSubgraph_indepNum` |
| Section 3, Part 2 (Lemmas 3.4–3.6, Theorem 3.2) | `Papers/arxiv_2309_13284/MixedProduct.lean` | `dimprod7_*`, `dimprod8_*`, `dimprod9_*`, `isomorphism4` |
| Section 2 & 3 Examples, Figures 1–2 | `Papers/arxiv_2309_13284/Examples.lean` | `fig1FieldIntersectionIso`, `fig1FieldStrongResolvingIso`, `example_prod_three_fields`, `fig1NonReducedIso`, `fig1NonReducedH_iso_top`, `example_prod_two_nonfield_pirs`, `nonvacuity_*` |
| Formalization notes counterexamples | `Papers/arxiv_2309_13284/Errata.lean` | `erratum1_refutes_*`, `erratum1_repaired_statements`, `erratum2_refutes_literal_dimprod22_subscript` |

Reusable graph-theoretic and ring-theoretic prerequisites (mutually maximally distant vertices, strong resolving graphs, Oellermann–Peters-Fransen theorem, Gallai's identity, intersecting set-family bounds, ideal intersection graphs, product-ideal lattices, and Artinian local PIR ideal chains) live in `PaperLib.Combinatorics.SimpleGraph.StrongResolving` and `PaperLib.RingTheory.Ideal.IntersectionGraph`.
