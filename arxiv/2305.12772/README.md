# Minimum-Degree Conditions for Rainbow Triangles (`arXiv:2305.12772v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Victor Falgas-Ravry, Klas Markström, and Eero Räty, *"Minimum‐degree conditions for rainbow triangles"*, `arXiv:2305.12772v1` (`arXiv:2305.12772v1`), proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All notes below refer to the compiled LaTeX source `main.tex` (`arXiv:2305.12772v1`, Victor Falgas-Ravry, Klas Markström, and Eero Räty, *Minimum-degree conditions for rainbow triangles*, *Journal of Graph Theory*, DOI `10.1002/jgt.23109`). Each discrepancy is witnessed in Lean 4 by a compiling counterexample on concrete finite templates under the paper's standing hypotheses, together with the verified correction used in the main development.

### 1. Construction 1.6 prose vs. Figure 1 for $(C_{P, c})_1$ (`main.tex`, lines 133–135 vs. lines 136–315)

- **Compiled source text**: In Construction 1.6 (, lines 133–135), the prose defines $(C_{P, c})_1$ as the union of:
  1. all $V_i^{(2)}$ for which $i$ is not an isolated vertex in $P$, and
  2. all $(V_i, V_j)^{(2)}$ such that $ij$ is a non-edge of $P$, or an edge of $P$ with $c(ij) \in \{2, 3\}$, or an edge in a component of size $2$ whose edge is in colour $0$.

  Under this literal prose definition, a component $\{i, j\}$ of size $2$ with $c(ij) = 0$ includes intra-part edges $V_i^{(2)}$ in colour $1$ alongside crossing edges $(V_i, V_j)^{(2)}$ in both colours $2$ and $3$; similarly, a component $\{i, j\}$ of size $2$ with $c(ij) \in \{2, 3\}$ includes crossing edges $(V_i, V_j)^{(2)}$ in colour $1$ alongside crossing edges $(V_i, V_j)^{(2)}$ in colour $c(ij)$ and intra-part edges $V_i^{(2)}$ in the complementary colour of $\{2, 3\}$. Whenever $|V_i| \ge 2$, any triple $u, u' \in V_i$ and $v \in V_j$ forms a rainbow triangle.
- **Discrepancy witness**: Formalized in [`ExtremalTemplates.lean`](Papers/arxiv_2305_12772/ExtremalTemplates.lean) via `proseGeneralTemplate` on `r = 3, n = 6` (`errataPatternThree` with single edge $\{0, 1\}$ coloured $0$ and isolated vertex `2`, using `errataColoringZero`): `proseGeneralTemplate_containsRainbowTriangle` proves that `(errataPatternThree, errataColoringZero)` satisfies `IsPatternGraph` and `IsProperEdgeColoring`, yet `proseGeneralTemplate errataPatternThree errataColoringZero 6` contains the rainbow triangle `(0, 3, 1)` and is not Gallai.
- **Repair matching Figure 1**: Figure 1 (, lines 136–315) omits intra-part colour-$1$ edges in size-$2$ colour-$0$ components (middle-right block) and omits crossing colour-$1$ edges in size-$2$ colour-$2$ and colour-$3$ components (bottom-left and bottom-right blocks). Formalized directly in `generalBlockGraphZero` / `generalTemplate` (`ExtremalTemplates.lean`), proved Gallai in `isGallai_generalTemplate` with all stated minimum-degree bounds (`minDegree_generalTemplate_zero_bounds`, `minDegree_generalTemplate_one_two_bounds`).

### 2. Section 2.1 $r = 1$ reduction strict vs. non-strict inequality (`main.tex`, line 340)

- **Compiled source text**: Section 2.1 (, line 340) states that for any Gallai $3$-colouring template $\mathbf{G}$ on $n$ vertices with $\delta(G_1) > 0$, Proposition 1.3 (, with colours $1$ and $3$ interchanged) implies strict inequality $\delta(G_2) + \delta(G_3) < n$.
- **Discrepancy witness**: Proposition 1.3 gives $\delta(G_3) > 0 \implies \delta(G_1) + \Delta(G_2) \le n$ (non-strict). Interchanging colours $1$ and $3$ ($\mathbf{G}^{\mathrm{swap}_{13}}$) turns $\delta(G_1) > 0$ into $\delta(G_3) + \Delta(G_2) \le n$, hence $\delta(G_2) + \delta(G_3) \le n$. Equality can hold even under $\delta(G_1) > (1 - 1/1)n = 0$ and $\delta(G_2) \ge \delta(G_3) > 0$. Formalized in [`ExtremalTemplates.lean`](Papers/arxiv_2305_12772/ExtremalTemplates.lean) via `rOneEqualityTemplate` on `Fin 4` ($G_1 = G_3 = (T_2(4))^c$, $G_2 = K_4$): `rOneEqualityTemplate_spec` and `exists_gallai_r_one_minDegree_sum_eq_card` verify that `rOneEqualityTemplate` is Gallai with $\delta(G_1) = 1 > 0$, $\delta(G_2) = 3 \ge \delta(G_3) = 1 > 0$, and $\delta(G_2) + \delta(G_3) = 4 = |V|$.
- **Formalization**: Theorem 1.4 only requires the non-strict bound $\delta(G_2) + \delta(G_3) \le \frac{2n}{1 + 1} = n$ at $r = 1$ (proved unconditionally in `forcingMinDegreeBound_one` in [`Basic.lean`](Papers/arxiv_2305_12772/Basic.lean)), so the $r \ge 2$ reduction in Section 2.1 remains completely unaffected.

## Source & Attribution

- **Title**: *Minimum‐degree conditions for rainbow triangles*
- **Author(s)**: Victor Falgas-Ravry, Klas Markström, Eero Räty
- **Copyright**: Copyright © 2024 Victor Falgas-Ravry, Klas Markström, Eero Räty (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.12772 (`arXiv:2305.12772v1`, formalized version `arXiv:2305.12772v1`); DOI: https://doi.org/10.1002/jgt.23109; *Journal of Graph Theory*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, constructions, lemmas, propositions, theorems, and corollaries of `arXiv:2305.12772v1` (including Figure 1's TikZ specification of the general building-block templates $\mathbf{C_{P,c}}$) are proved unconditionally under standard Lean axioms inside `namespace Papers.arxiv_2305_12772`:

- **Main results (Theorems 1.4, 2.1, and 2.2; Proposition 1.3)**: every $3$-colouring template $\mathbf{G} = (G_1, G_2, G_3)$ on $n$ vertices with no rainbow triangle, $r \in \mathbb{N}_{\ge 1}$, $\delta(G_1) > (1 - 1/r)n$, and $\delta(G_2) \ge \delta(G_3) > 0$ satisfies $\delta(G_2) + \delta(G_3) \le \frac{2n}{r+1}$ and $\delta(G_3) \le \frac{n}{r+1}$.
- **Extremal constructions (Constructions 1.5 and 1.6, Figure 1)**: balanced Turán-like templates $\mathbf{T}(r, n)$ showing tightness up to an additive constant and non-forcing below $(1 - 1/r, 1/r, 1/r)$, and the pattern-graph building-block family $\mathbf{C_{P,c}}(n)$ (including a $K_4$ 1-factorization witness attaining exact equality at $r = 3$ and illustrating non-stability).
- **Section 3 open problems**: the concluding open problems (Problem 3.1, Question 3.2 on stability, and Question 3.3 on rainbow triangle factors) are formalized as `Prop` definitions without extra axioms.
- **Discrepancy notes**: two verified discrepancies between prose steps and exact theorem/diagram statements are documented in `## Formalization Notes` with compiling counterexamples in `ExtremalTemplates.lean`.

## Canonical Upstream Reuse

The formalization builds directly on canonical graph, Turán, and extremal combinatorics libraries:

- **`Mathlib`**: `SimpleGraph`, `SimpleGraph.EdgeLabeling`, `SimpleGraph.minDegree`, `SimpleGraph.maxDegree`, `SimpleGraph.IsBipartite`, `SimpleGraph.IsBipartiteWith`, `SimpleGraph.between`, `SimpleGraph.turanGraph`, and Turán's theorem (`SimpleGraph.CliqueFree.card_edgeFinset_le`, `SimpleGraph.mul_turanNumber_le`).
- **`PaperLib.Combinatorics.SimpleGraph.OddGirth`**: shortest odd-cycle parametrization (`exists_oddGirth_eq_length`, `odd_oddGirth`, `cliqueFree_three_iff_five_le_eoddGirth`).
- **`PaperLib.Combinatorics.ExtremalGraphTheory.TriangleStability`**: the Andrásfai–Erdős–Sós theorem (`SimpleGraph.isBipartite_of_cliqueFree_three_of_minDegree_gt`).
- **`PaperLib.Combinatorics.EdgeColoring.Vizing`**: proper $3$-edge colourings (`SimpleGraph.IsProperEdgeColoring`, `SimpleGraph.topFinFourEdgeColoring`, `SimpleGraph.isProperEdgeColoring_topFinFour`).

## Module Map

Package modules: [`Papers/arxiv_2305_12772/`](Papers/arxiv_2305_12772/)

| Module | Contents |
|:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2305_12772/Defs.lean) | `ColouringTemplate`, `ContainsColoured`, `ContainsRainbow`, `ContainsRainbowTriangle`, `IsGallai`, `IsGallaiEdgeLabeling`, `minPosDegree` ($\delta^+$), $1$-cuts, `ForcingMinDegreeBound`, `IsMinDegreeForcingTriple` |
| [`Basic.lean`](Papers/arxiv_2305_12772/Basic.lean) | Bipartite double counting, shortest odd cycle `ZMod m` parametrization, Proposition 1.3, $r = 1$ reduction, and shared counterexample/$1$-cut/$\delta^+$ lemmas |
| [`LargeRankStructure.lean`](Papers/arxiv_2305_12772/LargeRankStructure.lean) | Section 2.2 ($r \ge 3$): $G_2 \cap G_3 = \emptyset$, no rainbow edges, and all-or-nothing $1j$-bichromatic spread |
| [`LargeRankBipartite.lean`](Papers/arxiv_2305_12772/LargeRankBipartite.lean) | Section 2.2 ($r \ge 3$): bipartiteness of $G_2$, alignment of $G_3$, and elimination of $r = 3$ |
| [`LargeRankConnected.lean`](Papers/arxiv_2305_12772/LargeRankConnected.lean) | Section 2.2 ($r \ge 3$): pair-neighbourhood intersections and disconnectedness of $G_2$ for $\delta(G_2) \ge 2|V|/(3r)$ |
| [`LargeRankFourParts.lean`](Papers/arxiv_2305_12772/LargeRankFourParts.lean) | Section 2.2 ($r \ge 3$): four-part cyclic decomposition $V = V_1 \sqcup V_2 \sqcup V_3 \sqcup V_4$ and component connectivity |
| [`LargeRankBound.lean`](Papers/arxiv_2305_12772/LargeRankBound.lean) | Section 2.2 ($r \ge 3$): disconnectedness at $r = 4$, lower bound $r \ge 7$, and strong induction step (Theorem 2.2) |
| [`RankTwoBipartite.lean`](Papers/arxiv_2305_12772/RankTwoBipartite.lean) | Section 2.3 ($r = 2$): $G_2 \cap G_3 = \emptyset$ and initial $12$-bichromatic support partition $X \sqcup Y$ |
| [`RankTwoCycle.lean`](Papers/arxiv_2305_12772/RankTwoCycle.lean) | Section 2.3 ($r = 2$): shortest odd-cycle neighbourhood bounds in $G_3[X]$ |
| [`RankTwoSupport.lean`](Papers/arxiv_2305_12772/RankTwoSupport.lean) | Section 2.3 ($r = 2$): bipartiteness of $G_3[X]$ and proof that $X = V$ via Andrásfai–Erdős–Sós |
| [`RankTwoBound.lean`](Papers/arxiv_2305_12772/RankTwoBound.lean) | Section 2.3 ($r = 2$): $\delta(G_3) < |V|/4$, common $3$-neighbours, averaging contradiction, and Theorem 2.1 |
| [`TuranTemplate.lean`](Papers/arxiv_2305_12772/TuranTemplate.lean) | Construction 1.5 ($\mathbf{T}(r, n)$), exact residue-class and minimum-degree formulas, tightness, and non-forcing witness |
| [`ExtremalTemplates.lean`](Papers/arxiv_2305_12772/ExtremalTemplates.lean) | Construction 1.6 and Figure 1 ($\mathbf{C_{P,c}}(n)$), $K_4$ witness, and compiling counterexamples for source discrepancies |
| [`ForcingTriples.lean`](Papers/arxiv_2305_12772/ForcingTriples.lean) | Unconditional Theorems 1.4 and 2.2, discrete-jump witness, sufficient forcing triples, Section 3 open questions, and joint sharpness witnesses |
