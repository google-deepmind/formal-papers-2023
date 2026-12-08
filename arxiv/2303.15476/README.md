# A note on balanced edge-colorings avoiding rainbow cliques of size four (`arXiv:2303.15476`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A note on balanced edge-colorings avoiding rainbow cliques of size four*
- **Author(s)**: Felix Christian Clemen, Adam Zsolt Wagner
- **Copyright**: Copyright © 2023 Felix Christian Clemen, Adam Zsolt Wagner (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.15476 (`arXiv:2303.15476v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, constructions, figures, lemmas, and theorems in `rainbowK4.tex` (`arXiv:2303.15476`) unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Base `K₁₃` construction** (Figure 1): explicit `6`-edge-coloring of `K₁₃` defined from both the `13 × 13` symmetric adjacency matrix and the explicit TikZ color-class edge lists, proof that the two descriptions agree for every color class, proof that every color class is `2`-regular (hence balanced), and exhaustive verification that no `4`-vertex clique is rainbow.
2. **Iterated lexicographic blowup** (Lemma 1.3): for any balanced `ℓ`-coloring of `K_n` avoiding rainbow `K_q` and any `k ≥ 1`, iterating the lexicographic product produces a balanced `ℓ`-coloring of `K_{n^k}` avoiding rainbow `K_q`.
3. **Infinite family and refutation of Erdős–Tuza** (Theorem 1.2 and Question 1.1): for every `k ≥ 1`, construction of a `(2 * ∑ i ∈ Finset.range k, 13 ^ i)`-regular balanced `6`-coloring of `K_{13^k}` with no rainbow `K₄`, refuting the Erdős–Tuza rainbow subgraph question for `H = K₄` and in general.

## Module Structure

- [Papers/arxiv_2303_15476/](Papers/arxiv_2303_15476/): umbrella module re-exporting all formalization modules.
- [Papers/arxiv_2303_15476/Construction.lean](Papers/arxiv_2303_15476/Construction.lean):
  - `figureOneMatrix`, `figureOneColoring`, `tikzColorGraph`
  - `figureOneColoring_labelGraph_eq_tikzColorGraph`
  - `figureOneColoring_isRegularColoring`, `figureOneColoring_isBalanced`
  - `figureOneColoring_rainbowCliqueFree_four`, `figureOneColoring_witness`
- [Papers/arxiv_2303_15476/MainResults.lean](Papers/arxiv_2303_15476/MainResults.lean):
  - `iterated_lexicographic_blowup`
  - `exists_isRegularColoring_k13_pow_no_rainbow_k4`, `exists_isBalanced_k13_pow_no_rainbow_k4`
  - `exists_isRegularColoring_169_no_rainbow_k4`
  - `ncard_edgeSet_top_fin_four`, `not_hasErdosTuzaRainbowProperty_top_fin_four`, `not_erdosTuzaQuestion`
- Supporting reusable infrastructure in [PaperLib/Combinatorics/EdgeColoring/Balanced.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/EdgeColoring/Balanced.lean): regular and balanced edge colorings, rainbow-copy and rainbow-clique bridges, lexicographic blowups, and `SimpleGraph.HasErdosTuzaRainbowProperty` / `SimpleGraph.ErdosTuzaQuestion`.
- `## Formalization Notes`: source discrepancy log (`None.`).
