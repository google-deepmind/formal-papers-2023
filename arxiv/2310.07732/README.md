# Formalization of `arXiv:2310.07732v2`: *The tropical polytope is the set of all weighted tropical Fermat-Weber points*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Shelby Cox and Mark Curiel, *The tropical polytope is the set of all weighted tropical Fermat-Weber points* (`arXiv:2310.07732v2`, submitted 2023-10-04). All declarations live inside `namespace Papers.arxiv_2310_07732` and are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

- **Paper**: Shelby Cox and Mark Curiel, *The tropical polytope is the set of all weighted tropical Fermat-Weber points*, `arXiv:2310.07732v2` (`2023-10-04`), licensed under CC BY 4.0.

All main theorems, propositions, lemmas, and corollaries of `arXiv:2310.07732v2` hold under the intended mathematical definitions used in their proofs. Below we record three formula discrepancies in the compiled `main.tex` of `arXiv:2310.07732v2` together with their Lean 4 counterexamples (`Papers/arxiv_2310_07732/Errata.lean`) and amended formulations (`Papers/arxiv_2310_07732/Defs.lean` and `Papers/arxiv_2310_07732/NormalComplex.lean`).

### 1. Tropical Sum vs. Tropical Product in Definition 2.3 (`main.tex` line 123)

- **Compiled statement**: In Definition 2.3 (`main.tex` line 123), the tropical signomial associated to data $V = \{\mathbf{v}_1, \dots, \mathbf{v}_m\} \subset \mathbf{1}_n^\perp$ and positive weights $\mathbf{w} \in \mathbb{R}^m_{>0}$ is displayed with tropical addition $\bigoplus$ (`\max`):
  $$f_{V, \mathbf{w}}(\mathbf{x}) := \bigoplus_{i=1}^m f_{\mathbf{v}_i}^{\odot w_i}(\mathbf{x}).$$
  Proposition 2.4 (`main.tex` lines 126–129) then asserts that the weighted Fermat–Weber points of $V$ with respect to $d_\Delta$ are the minimizers of $f_{V, \mathbf{w}}$ over $\mathbf{1}_n^\perp$.
- **Mathematical discrepancy and counterexample**: Under the literal $\bigoplus$ (`\max`) expression $\max_{i=1}^m w_i f_{\mathbf{v}_i}(\mathbf{x})$ (`literalOplusFWSignomialFun`), Proposition 2.4 fails on the paper's running data set $V = \{(0, 0, 0), (1, -1, 0)\} \subset \mathbf{1}_3^\perp$ (`runningExData`) with normalized weights $\mathbf{w} = (1/3, 2/3)$ (`runningExWeights`). Specifically, $\mathbf{x}_0 = (1, -1, 0) \in \mathbf{1}_3^\perp$ projects into `fermatWeberSet` (attaining the minimum weighted distance sum $1/3$ over $\mathbf{1}_3^\perp$), whereas $\mathbf{y} = (3/5, -3/5, 0) \in \mathbf{1}_3^\perp$ gives
  $$\max\Bigl(\frac{1}{3} f_{\mathbf{v}_1}(\mathbf{y}),\, \frac{2}{3} f_{\mathbf{v}_2}(\mathbf{y})\Bigr) = \max\Bigl(\frac{1}{5},\, \frac{4}{15}\Bigr) = \frac{4}{15} < \frac{1}{3} = \max\Bigl(\frac{1}{3} f_{\mathbf{v}_1}(\mathbf{x}_0),\, \frac{2}{3} f_{\mathbf{v}_2}(\mathbf{x}_0)\Bigr).$$
  This is formalized in `Papers.arxiv_2310_07732.erratum_defn_fVw_oplus_refutes_prop_trop_sig` and `Papers.arxiv_2310_07732.erratum_fermatWeberSet_ne_literalOplus_minimizers`.
- **Formalization**: As written in the proof of Proposition 2.4 (`main.tex` line 144), the intended operation is tropical multiplication $\bigodot$ (`\sum`),
  $$f_{V, \mathbf{w}}(\mathbf{x}) := \bigodot_{i=1}^m f_{\mathbf{v}_i}^{\odot w_i}(\mathbf{x}) = \sum_{i=1}^m w_i \max_{j \in [n]} (x_j - v_{ij}),$$
  formalized as `Papers.arxiv_2310_07732.weightedFWSignomialFun` and `Papers.arxiv_2310_07732.weightedFWSignomial`, under which Proposition 2.4 (`Papers.arxiv_2310_07732.prop_trop_sig`) holds unconditionally.

### 2. Exponent Typos in the Six-Term Simplification of Example 2.5 (`main.tex` line 167; Figure 1, line 214)

- **Compiled statement**: In Example 2.5 (`main.tex` lines 158–167, repeated in the caption of Figure 1 on line 214), the nine-term expansion of $f_{V, \mathbf{w}}(\mathbf{x})$ for $V = \{(0, 0, 0), (1, -1, 0)\}$ and $\mathbf{w} = (1/3, 2/3)$ on lines 158–166 is exact, but the simplified six-term display on line 167 reads
  $$-\frac{2}{3} \odot x_1 \oplus \frac{2}{3} \odot x_1^{1/3} x_2^{2/3} \oplus x_1^{2/3} x_3^{1/3} \oplus \frac{2}{3} \odot x_2 \oplus \frac{2}{3} \odot x_2^{2/3} x_3^{2/3} \oplus x_3.$$
- **Mathematical discrepancy and counterexample**: The third term writes $x_1^{2/3} x_3^{1/3}$ in place of $x_1^{1/3} x_3^{2/3}$, and the fifth term writes $\frac{2}{3} \odot x_2^{2/3} x_3^{2/3}$ (total degree $4/3 \ne 1$) in place of $\frac{2}{3} \odot x_2^{2/3} x_3^{1/3}$. Consequently, the literal six-term tropical signomial (`literalRunningExSixTermPoly`) is not homogeneous of any degree (`erratum_runningEx_not_isHomogeneous`) and disagrees with $f_{V, \mathbf{w}}(\mathbf{x})$ on $\mathbf{1}_3^\perp$ both at $\mathbf{x} = (-6, 3, 3) \in \mathbf{1}_3^\perp$ ($14/3 \ne 11/3$) and at $\mathbf{x}' = (2, -3, 1) \in \mathbf{1}_3^\perp$ ($5/3 \ne 4/3$), formalized in `Papers.arxiv_2310_07732.erratum_runningEx_six_term_ne_on_zeroSumHyperplane`.
- **Formalization**: Retaining the six non-redundant terms from the nine-term expansion on lines 158–166 gives
  $$-\frac{2}{3} \odot x_1 \oplus \frac{2}{3} \odot x_1^{1/3} x_2^{2/3} \oplus x_1^{1/3} x_3^{2/3} \oplus \frac{2}{3} \odot x_2 \oplus \frac{2}{3} \odot x_2^{2/3} x_3^{1/3} \oplus x_3,$$
  formalized in `Papers.arxiv_2310_07732.weightedFWSignomialFun_runningEx` and `Papers.arxiv_2310_07732.eval_runningExPoly_eq_weightedFWSignomialFun`.

### 3. Omitted Weight Exponents in Lemma 2.9 (`main.tex` line 268)

- **Compiled statement**: Lemma 2.9 (`main.tex` line 268) states that for tropical polynomials $f_1, \dots, f_m$ and a weight vector $\mathbf{w} \in \mathbb{R}^m_{>0}$ with $\sum_{i=1}^m w_i = 1$, the subdivision dual to $f(\mathbf{x}) = \bigodot_{i=1}^m f_i(\mathbf{x})$ coincides with $W(\mathbf{w}) \cap \Sigma(f_1, \dots, f_m)$.
- **Mathematical discrepancy and counterexample**: The unweighted product $\bigodot_{i=1}^m f_i(\mathbf{x})$ has Newton polytope $N_1 + \cdots + N_m$, whereas projecting $W(\mathbf{w}) \cap \Sigma(f_1, \dots, f_m)$ onto $\mathbb{R}^n$ subdivides the weighted Minkowski sum $w_1 N_1 + \cdots + w_m N_m$. For the homogeneous linear forms $f_{\mathbf{v}_1}, f_{\mathbf{v}_2}$ of the running example ($m = 2, n = 3$) and $\mathbf{w} = (1/3, 2/3)$, the Newton polytope $2 \Delta^2$ of $f_{\mathbf{v}_1} \odot f_{\mathbf{v}_2}$ is disjoint from $\Delta^2$ (`erratum_cayley_trick_unweighted_disjoint`); even after uniform rescaling by $1/m = 1/2$, $f_{\mathbf{v}_1}^{\odot 1/2} \odot f_{\mathbf{v}_2}^{\odot 1/2}$ has the singleton dual cell $\{(1/2, 1/2, 0)\}$ at $(1, 0, -2)$, which never occurs in $W((1/3, 2/3)) \cap \Sigma(f_{\mathbf{v}_1}, f_{\mathbf{v}_2})$ (`erratum_cayley_trick_uniform_rescaled_ne`).
- **Formalization**: As indicated by the preceding prose (`main.tex` lines 263–264) and Example 2.10 (`main.tex` lines 279–280), the factor $f_i$ carries the exponent $w_i$, i.e., $f(\mathbf{x}) = \bigodot_{i=1}^m f_i^{\odot w_i}(\mathbf{x})$, formalized in `Papers.arxiv_2310_07732.thm_cayley_trick` and `Papers.arxiv_2310_07732.thm_cayley_trick_intrinsicInterior_iff`.

## Source & Attribution

- **Title**: *The tropical polytope is the set of all weighted tropical Fermat-Weber points*
- **Author(s)**: Shelby Cox, Mark Curiel
- **Copyright**: Copyright © 2023 Shelby Cox, Mark Curiel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07732 (`arXiv:2310.07732v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Source version**: `arXiv:2310.07732v2` (`2023-10-04`, compiled `main.tex` up to `\end{document}`).
- **Coverage**: Every compiled definition, lemma, proposition, theorem, corollary, and example in Sections 1–4 of `main.tex` is formalized. Section 5 (*Outlook*) outlines open future directions (bootstrap robustness and transportation-problem complexity) and contains no theorem statements.
- **Statement discrepancies**: Three formula typos in the compiled `main.tex` (Definition 2.3, Example 2.5 / Figure 1, and Lemma 2.9) are counterexampled on genuine carriers in [`Papers/arxiv_2310_07732/Errata.lean`](Papers/arxiv_2310_07732/Errata.lean) and documented in `## Formalization Notes`. The proofs in [`Papers/arxiv_2310_07732/Defs.lean`](Papers/arxiv_2310_07732/Defs.lean), [`Papers/arxiv_2310_07732/NormalComplex.lean`](Papers/arxiv_2310_07732/NormalComplex.lean), [`Papers/arxiv_2310_07732/MainTheorem.lean`](Papers/arxiv_2310_07732/MainTheorem.lean), and [`Papers/arxiv_2310_07732/Phylogenetics.lean`](Papers/arxiv_2310_07732/Phylogenetics.lean) formalize the intended mathematical definitions used in the paper's proofs.

## Module Map

| File | Scope |
|:--- |:--- |
| [`Papers/arxiv_2310_07732/`](Papers/arxiv_2310_07732/) | Umbrella module re-exporting all six formalization files |
| [`Papers/arxiv_2310_07732/Defs.lean`](Papers/arxiv_2310_07732/Defs.lean) | Tropical projective torus, zero-sum hyperplane, asymmetric tropical distance `asymTropDist`, weighted Fermat–Weber sets `fermatWeberSet`, weighted tropical signomial `weightedFWSignomialFun`, `prop_trop_sig`, `minTropConv`, `covectorCell`, and running Example 2.5 |
| [`Papers/arxiv_2310_07732/SimplexWeights.lean`](Papers/arxiv_2310_07732/SimplexWeights.lean) | Simplex product $\Delta^{m-1} \times \Delta^{n-1}$, subdivisions, bipartite subgraph equivalence with $K_{m,n}$ (Example 2.16), cycle-deletion spanning forest refinement, and fractional-matching weights `thm_simplex_weights` (Proposition 3.2) |
| [`Papers/arxiv_2310_07732/NormalComplex.lean`](Papers/arxiv_2310_07732/NormalComplex.lean) | Normal complex `normalComplex`, `lem_barycenter` (Lemma 2.7), Cayley subdivisions and weighted Cayley trick `thm_cayley_trick` (Lemma 2.9 / Example 2.10), tropical vanishing sets (Lemma 2.12), covector decomposition `cor_normal_complex_fVw` (Lemma 2.13), and `ex_tconv` (Example 2.15) |
| [`Papers/arxiv_2310_07732/MainTheorem.lean`](Papers/arxiv_2310_07732/MainTheorem.lean) | Containment `thm_containment` (Theorem 3.1), compact convex polytope structure `isPolytope_fermatWeberSet`, cell realization `thm_main_2` (Theorem 3.3), main equivalence `thm_main` (Theorem 1.1), title union `minTropConv_eq_iUnion_fermatWeberSet`, and Cayley recovery |
| [`Papers/arxiv_2310_07732/Phylogenetics.lean`](Papers/arxiv_2310_07732/Phylogenetics.lean) | Equidistant tree space `equidistantTreeSpace`, `thm_FW_of_trees` (Theorem 4.1), weighted consensus tree `consensusTree` (Definition 4.2), regularity `consensusTree_regular`, Pareto/co-Pareto theorems `prop_rooted_triples` (Proposition 4.3) and `cor_pareto` (Corollary 4.4), and a 3-taxon witness |
| [`Papers/arxiv_2310_07732/Errata.lean`](Papers/arxiv_2310_07732/Errata.lean) | Genuine-carrier counterexamples for the three compiled statement discrepancies in `arXiv:2310.07732v2` |

## Canonical Shared Infrastructure

The formalization builds on canonical definitions and polyhedral/phylogenetic foundations from `Mathlib`, `TauCeti`, and `PaperLib`:

- Tropical polynomials, epigraph slope duality, normal cells, and interior dual-cell boundedness: `PaperLib.Algebra.Tropical.Hypersurface.{Defs,RegularSubdivision}`
- Positive real powers, weighted Minkowski products, and the weighted Cayley trick: `PaperLib.Algebra.Tropical.Hypersurface.CayleySubdivision`
- Zero-sum hyperplanes, open simplices, and standard simplices: `PaperLib.Analysis.Convex.CenteredLogRatio`, `TauCeti.Analysis.Convex.StdSimplex`
- Polytopes, compact polyhedra, faces, and minimal faces: `PaperLib.Analysis.PolyhedralBanach.Polytope`
- Relative interiors and exposed faces: `TauCeti.Analysis.Convex.{Intrinsic,Exposed}`, `Mathlib.Analysis.Convex.Extreme`
- Three-point ultrametrics, rooted triples, rooted phylogenetic graphs, equidistant trees, and the Semple–Steel tree bijection: `PaperLib.Combinatorics.SimpleGraph.RootedTree`, `PaperLib.Combinatorics.PhylogeneticTree.{UltrametricSpace,CladeHierarchy}`

## Key Paper-to-Lean Correspondence

- **Main Theorem (Theorem 1.1)**: `Papers.arxiv_2310_07732.thm_main`, `thm_main_weightVector`, `minTropConv_eq_iUnion_fermatWeberSet` (`MainTheorem.lean`)
- **Asymmetric distance & Fermat–Weber sets (Definitions 2.1–2.2, Proposition 2.4)**: `asymTropDist`, `fermatWeberSet`, `prop_trop_sig` (`Defs.lean`)
- **Min-tropical convex hull & covector decomposition (Definition 2.14, Lemma 2.13)**: `minTropConv`, `covectorCell`, `covectorDecomposition`, `cor_normal_complex_fVw` (`Defs.lean`, `NormalComplex.lean`)
- **Barycenter Lemma & Weighted Cayley Trick (Lemma 2.7, Lemma 2.9, Lemma 2.12)**: `lem_barycenter`, `thm_cayley_trick`, `thm_cayley_trick_intrinsicInterior_iff`, `prop_tropical_vanishing_product` (`NormalComplex.lean`)
- **Containment (Theorem 3.1), Simplex-Forest Weights (Proposition 3.2), and Cell Realization (Theorem 3.3)**: `thm_containment`, `thm_simplex_weights`, `thm_main_2` (`SimplexWeights.lean`, `MainTheorem.lean`)
- **Phylogenetics (Theorem 4.1, Definition 4.2, Proposition 4.3, Corollary 4.4)**: `equidistantTreeSpace`, `thm_FW_of_trees`, `consensusTree`, `consensusTree_regular`, `prop_rooted_triples`, `cor_pareto` (`Phylogenetics.lean`)
