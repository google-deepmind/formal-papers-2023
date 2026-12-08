# Effective Action in Free Probability (`arXiv:2305.08871v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Kurusch Ebrahimi-Fard and Frédéric Patras, *Effective Action in Free Probability* (`1PI_final-arXiv-1.tex`, `arXiv:2305.08871v1`).

## Source & Attribution

- **Title**: *Effective Action in Free Probability*
- **Author(s)**: Kurusch Ebrahimi-Fard, Frederic Patras
- **Copyright**: Copyright © 2023 Kurusch Ebrahimi-Fard, Frederic Patras (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08871 (`arXiv:2305.08871v1`); DOI: https://doi.org/10.61102/1024-2953-mprf.2024.30.1.006; Markov Processes and Related Fields 30, Issue 1, 2024, 149-178
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, propositions, theorems, and corollaries in the compiled source `1PI_final-arXiv-1.tex` (`arXiv:2305.08871v1`, Sections 2–6) are formalized and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axiomatized theorems or unproved assumptions. Four formula discrepancies in the source preprint (in the displayed order-4 terms and univariate order-5 and order-6 expansions) are proved false via explicit counterexamples and proved in repaired form; see [Formalization Notes](#formalization-notes).

## Module Overview

- [`Papers/arxiv_2305_08871/`](Papers/arxiv_2305_08871/): umbrella module exporting the complete formalization.
- [`FreeProbability.lean`](Papers/arxiv_2305_08871/FreeProbability.lean): Section 2 — multivariate moment and free cumulant generating series (`TauCeti.jointMomentSeries`, `TauCeti.jointRSeries`), Speicher's functional equation `M(x) = 1 + K(x M(x))`, uniqueness, and moment-cumulant expansions through order 4.
- [`PlanarAlgebra.lean`](Papers/arxiv_2305_08871/PlanarAlgebra.lean): Section 3 — planar algebraic calculus on `TauCeti.WordSeries ι K`, shifted composition `•`, left/right products `≺` and `≻`, the noncommutative group `G^•`, single-letter isomorphism `G^1 ≃ G^c`, right `G^1`-module structure on `G^0`, Cauchy product distributivity, and the tangent right pre-Lie algebra (`RightPreLieRing`, `RightPreLieAlgebra`) and associated Lie bracket.
- [`PlanarCalculus.lean`](Papers/arxiv_2305_08871/PlanarCalculus.lean): Section 4 — left planar partial derivations `∂/∂x_j`, iterated word derivatives, non-commutativity of mixed partials, planar Leibniz and chain rules, integral field `∫ f`, algebraic calculus rules (Lemma 4.1, Equations (11)–(13)), and the moment differential identity (Corollary 4.2).
- [`EffectiveAction.lean`](Papers/arxiv_2305_08871/EffectiveAction.lean): Sections 5 and 6.1 — formal change of variables `Y^g = ∫ g`, differential trick (Proposition 5.1), conjugate field `Φ = ∂K`, regular conjugate fields (`IsRegularConjField`), effective action `L(Φ)` as a noncommutative Legendre transform (Proposition 5.7), and the 2-point and 3-point correlation identities (Equations (26)–(29)).
- [`MatrixProbabilitySpace.lean`](Papers/arxiv_2305_08871/MatrixProbabilitySpace.lean): Section 2 — normalized-trace matrix probability spaces and concrete 2-variable and 3-variable centered, regular Pauli-matrix witnesses over `ℚ` demonstrating genuine noncommutativity and permutation non-invariance of moments and free cumulants.
- [`GraphicalCalculus.lean`](Papers/arxiv_2305_08871/GraphicalCalculus.lean): Section 6.2 (part 1) — `Φ`-coordinate derivation `D_{y_i}`, Feynman rules (`offTree`, `feynmanRule`) on `TauCeti.ReducedPlanarTree`, explicit order-2, order-3, and order-4 tree expansions, and counterexamples to the two order-4 display discrepancies.
- [`TreeExpansion.lean`](Papers/arxiv_2305_08871/TreeExpansion.lean): Section 6.2 (part 2) — characteristic-path local tree operations (`treeEdgeSubst`, `treeVertexAppend`), three-way partition of `ReducedPlanarTree.Arity (k + 1)`, inductive derivative identity `yDerivInPhi_sum_feynmanRule`, and the general planar tree expansion theorem (`treeExpansion`, `treeExpansion_word`).
- [`UnivariateCalculus.lean`](Papers/arxiv_2305_08871/UnivariateCalculus.lean): Section 6.3 — univariate (`[Unique ι]`) commutativity and `PowerSeries` correspondence, order-2 through order-6 cumulant-1PI relations, general `n > 2` primed Schröder tree expansion (`univariate_cumulant_tree_expansion`), genuine centered regular univariate `*-`probability space witness over `ℚ`, and counterexamples to the source order-5 and order-6 formulas.

## Formalization Notes

All references below refer to the compiled text of `1PI_final-arXiv-1.tex` (`arXiv:2305.08871v1`).

1. **Evaluation at `Φ = 0` in the third order-4 functional term** (Section 6.2, order-4 expansion):
   The third term of the order-4 expansion writes $\mathrm{L}(\Phi)_{e_1 e_2 e_3}$ (functional coefficient) on the off-path `3`-vertex instead of the origin evaluation $\mathrm{L}(0)_{e_1 e_2 e_3} \in \mathbb{K}$, whereas Step 2 of the Feynman rules (in the graphical rules definition of Section 6.2) specifies $\mathrm{L}(0)$ for internal vertices not on the characteristic path.
   - **Counterexample**: `Papers.arxiv_2305_08871.erratum_fourPoint_LPhi_off_path_disproof` in [`GraphicalCalculus.lean`](Papers/arxiv_2305_08871/GraphicalCalculus.lean) (using the centered regular series `quadCubicK = X₀² + X₁² + X₀³` over `ℚ`).
   - **Repaired formalization**: `Papers.arxiv_2305_08871.feynmanRule_t43` and `Papers.arxiv_2305_08871.fourPoint_tree_expansion` in [`GraphicalCalculus.lean`](Papers/arxiv_2305_08871/GraphicalCalculus.lean).

2. **Omitted leading `K(y)_{e_4 4}` factor in displayed order-4 terms** (Section 6.2, displayed order-4 terms):
   In the isolated displays of the second and third terms of $\mathrm{K}(\mathbf{y})_{y_1 y_2 y_3 y_4}$ (extracted from the preceding combined order-4 expansion, where $\mathrm{K}(\mathbf{y})_{e_4 4}$ was factored outside the parentheses), the leading factor $\mathrm{K}(\mathbf{y})_{e_4 4}$ is omitted.
   - **Counterexample**: `Papers.arxiv_2305_08871.erratum_fourPoint_missing_Ky_factor_disproof` in [`GraphicalCalculus.lean`](Papers/arxiv_2305_08871/GraphicalCalculus.lean) (even after replacing $\mathrm{L}(\Phi)_{e_1 e_2 e_3}$ with $\mathrm{L}(0)_{e_1 e_2 e_3}$).
   - **Repaired formalization**: `Papers.arxiv_2305_08871.feynmanRule_t42`, `Papers.arxiv_2305_08871.feynmanRule_t43`, and `Papers.arxiv_2305_08871.fourPoint_tree_expansion` in [`GraphicalCalculus.lean`](Papers/arxiv_2305_08871/GraphicalCalculus.lean).

3. **Sign error and missing cubic term in univariate order-5 relation** (Section 6.3, displayed order-5 relation):
   The preprint displays
   $$\mathrm{k}^{(5)}(\mathrm{k}^{(2)})^{-5} = -\ell^{(5)} - 5\ell^{(4)}\mathrm{k}^{(2)}\ell^{(3)},$$
   which has the opposite sign on the $5 \ell^{(4)}\mathrm{k}^{(2)}\ell^{(3)}$ term and omits the $-5(\ell^{(3)})^3(\mathrm{k}^{(2)})^2$ contribution from the `5` full binary trees with `4` leaves. The exact identity is
   $$\mathrm{k}^{(5)}(\mathrm{k}^{(2)})^{-5} = -\ell^{(5)} + 5\ell^{(4)}\mathrm{k}^{(2)}\ell^{(3)} - 5(\ell^{(3)})^3(\mathrm{k}^{(2)})^2.$$
   - **Counterexample**: `Papers.arxiv_2305_08871.erratum_univariate_order5_disproof` in [`UnivariateCalculus.lean`](Papers/arxiv_2305_08871/UnivariateCalculus.lean) (constructing a centered regular univariate `*-`probability space over `ℚ` with `K(y) = y² + y³`, where the LHS is `0` and the printed RHS is `15`).
   - **Repaired formalization**: `Papers.arxiv_2305_08871.univariate_order5_repaired` in [`UnivariateCalculus.lean`](Papers/arxiv_2305_08871/UnivariateCalculus.lean).

4. **Coefficient, omitted term, and degree/sign errors in univariate order-6 relation** (Section 6.3, displayed order-6 relation):
   The preprint displays
   $$\mathrm{k}^{(6)}(\mathrm{k}^{(2)})^{-6} = -\ell^{(6)} + 6\ell^{(5)}\mathrm{k}^{(2)}\ell^{(3)} + 6\ell^{(4)}\mathrm{k}^{(2)}\ell^{(4)} - 14\ell^{(3)}\mathrm{k}^{(2)}\ell^{(3)}\mathrm{k}^{(2)}\ell^{(3)},$$
   whereas enumerating the `45` primed Schröder trees in `PST(5)` gives $+3$ (not $+6$) on $\ell^{(4)}\mathrm{k}^{(2)}\ell^{(4)}$, includes $-21\ell^{(4)}(\ell^{(3)})^2(\mathrm{k}^{(2)})^2$, and has $+14(\ell^{(3)})^4(\mathrm{k}^{(2)})^3$ (sign `+1` and `4` vertices with `3` internal edges, rather than $-14(\ell^{(3)})^3(\mathrm{k}^{(2)})^2$):
   $$\mathrm{k}^{(6)}(\mathrm{k}^{(2)})^{-6} = -\ell^{(6)} + 6\ell^{(5)}\mathrm{k}^{(2)}\ell^{(3)} + 3\ell^{(4)}\mathrm{k}^{(2)}\ell^{(4)} - 21\ell^{(4)}(\ell^{(3)})^2(\mathrm{k}^{(2)})^2 + 14(\ell^{(3)})^4(\mathrm{k}^{(2)})^3.$$
   - **Counterexample**: `Papers.arxiv_2305_08871.erratum_univariate_order6_disproof` in [`UnivariateCalculus.lean`](Papers/arxiv_2305_08871/UnivariateCalculus.lean) (on the same centered regular univariate `*-`probability space over `ℚ` with `K(y) = y² + y³`, where the LHS is `0` and the printed RHS is `54`).
   - **Repaired formalization**: `Papers.arxiv_2305_08871.univariate_order6_repaired` in [`UnivariateCalculus.lean`](Papers/arxiv_2305_08871/UnivariateCalculus.lean).
