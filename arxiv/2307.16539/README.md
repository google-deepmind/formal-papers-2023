# Groups of Invertible Binary Operations of a Topological Space (`arXiv:2307.16539v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Groups of Invertible Binary Operations of a Topological Space*
- **Author**: Pavel S. Gevorgyan
- **Source**: https://arxiv.org/abs/2307.16539v1 (`arXiv:2307.16539v1`; published in *Journal of Contemporary Mathematical Analysis*, 53:1, 16–20 (2018), DOI: `10.3103/S106836231801003X`)
- **Copyright**: Copyright © 2018, 2023 Pavel S. Gevorgyan, retained under the Creative Commons Attribution 4.0 International license.
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The source work is provided "as-is" without warranties or conditions of any kind, as set forth in Section 5 of CC BY 4.0.
- **Modifications**: The Lean 4 modules in `Papers/arxiv-2307.16539/`, the umbrella file `Papers/arxiv_2307_16539/`, and the companion documentation `README.md` are an AI-generated formalization adapted from the source preprint `arXiv:2307.16539v1`; no endorsement by the original author is implied.

## Mathematical Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of all definitions, propositions, theorems, corollaries, and examples across Sections 1–4 of Pavel S. Gevorgyan's `arXiv:2307.16539v1` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no additional axioms or unproven hypotheses.

Following Section 1 of the paper, function spaces $C(X, Y)$, the self-homeomorphism group $H(X)$ (`HomeomorphGroup X`), the monoid $C_2(X)$ of continuous binary operations $f \colon X^2 \to X$ (`ContinuousBinOp X`), and the group $H_2(X)$ of invertible continuous binary operations (`InvertibleBinOp X`) are all endowed with the compact-open topology (and its subspace topologies on $H(X) \subseteq C(X, X)$ and $H_2(X) \subseteq C(X \times X, X)$). The paper's standing Hausdorff assumption (`[T2Space X]`) is included on results requiring separation (such as Arens's theorem, the local-compactness invertibility converse, the classification $H_2(X) \simeq_{\mathrm{top.\,grp}} C(X, H(X))$, and the finite cardinality formula $|H_2(X)| = (n!)^n$) and dropped where results hold for arbitrary topological spaces or arbitrary topological groups.

## Section-to-Module Mapping

| Paper Section | Module | Main Formalized Results |
|:--- |:--- |:--- |
| **Section 1**: Notation and auxiliary results | `Papers/arxiv-2307.16539/Invertibility.lean` | Compact-open topological group structure on $C(X, G)$ (`ContinuousMap.isTopologicalGroup_compactOpen`); compact-open self-homeomorphism group $H(X)$ (`HomeomorphGroup X`); Arens's theorem (`HomeomorphGroup.isTopologicalGroup_of_locallyCompact_locallyConnected`) and failure on Dijkstra's locally compact space (`HomeomorphGroup.not_isTopologicalGroup_dijkstraSet`). |
| **Section 2**: Continuous binary operations of topological spaces | `Papers/arxiv-2307.16539/Invertibility.lean` | Monoid $C_2(X)$ (`ContinuousBinOp X`) under $(f \circ \varphi)(t, x) = f(t, \varphi(t, x))$ with slice maps $f_t(x) = f(t, x)$ (`ContinuousBinOp.slice`); invertibility and group $H_2(X)$ (`InvertibleBinOp X`); Klein four-group structure of $H_2(\{a, b\})$ (`InvertibleBinOp.mulEquivKleinFourBool`, `InvertibleBinOp.closure_boolPhi1_boolPhi2`) and order $216$ for three-point discrete spaces (`InvertibleBinOp.card_fin_three`); slice homeomorphism necessity (`ContinuousBinOp.isHomeomorph_slice_and_inv_of_isInvertible`), sufficiency on Hausdorff locally compact locally connected spaces (`ContinuousBinOp.isInvertible_and_inv_of_isHomeomorph_slice`), and equivalence (`ContinuousBinOp.isInvertible_iff_forall_isHomeomorph_slice`). |
| **Section 3**: Classification of groups of invertible binary operations | `Papers/arxiv-2307.16539/Classification.lean` | Algebraic and topological subgroup embedding $H(X) \hookrightarrow H_2(X)$ (`HomeomorphGroup.continuousMulEquivRange`, `HomeomorphGroup.exists_subgroup_continuousMulEquiv`); classification isomorphism $H_2(X) \simeq_{\mathrm{top.\,grp}} C(X, H(X))$ (`InvertibleBinOp.continuousMulEquivContinuousMap`); topological group corollary (`InvertibleBinOp.isTopologicalGroup_of_locallyCompact_locallyConnected`) and failure without local connectedness (`InvertibleBinOp.not_isTopologicalGroup_dijkstraSet`); finite Hausdorff cardinality $|H_2(X)| = (n!)^n$ (`InvertibleBinOp.card_eq_factorial_pow`, `InvertibleBinOp.card_eq_factorial_pow_of_card_eq`). |
| **Section 4**: Binary distributive representations of topological groups | `Papers/arxiv-2307.16539/DistributiveRepresentation.lean` | Distributive subgroups $D \le H_2(X)$ (`InvertibleBinOp.IsDistributiveSubgroup`); slice characterization $g_t \circ h_{t'} = h_{g_t(t')} \circ g_t$ (`InvertibleBinOp.isDistributiveSubgroup_iff_sliceHomeomorph_mul`, `InvertibleBinOp.isDistributiveSubgroup_iff_slice_comp`); binary distributive representation $i_g(h_1, h_2) = h_1 g h_1^{-1} h_2$ embedding any topological group $G$ algebraically and topologically onto a distributive subgroup of $H_2(G)$ (`InvertibleBinOp.binaryDistributiveEquivRange`, `InvertibleBinOp.isDistributiveSubgroup_range_binaryDistributiveRep`, `exists_distributiveSubgroup_continuousMulEquiv`, `exists_t2_distributiveSubgroup_continuousMulEquiv`). |

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2307_16539'
```
