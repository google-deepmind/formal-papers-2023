# Formalization of *Some results on Continuous dependence of fractal functions on the Sierpiński gasket* (`arXiv:2304.11866`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a formalization in Lean 4 (`v4.36.0`) of the results of Vishal Agrawal, Ajay Prajapati, Abhilash Sahu, and Tanmoy Som, *"Some results on Continuous dependence of fractal functions on the Sierpiński gasket"* (`arXiv:2304.11866`, source file `Hokaa.tex`).

## Source & Attribution

- **Title**: *Some results on Continuous dependence of fractal functions on the Sierpi\'nski gasket*
- **Author(s)**: Vishal Agrawal, Ajay Prajapati, Abhilash Sahu, Tanmoy Som
- **Copyright**: Copyright © 2023 Vishal Agrawal, Ajay Prajapati, Abhilash Sahu, Tanmoy Som (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11866 (`arXiv:2304.11866v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every theorem and lemma in `Papers.arxiv_2304_11866` is formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, no extra axioms, and no open-conjecture hypotheses.
- All formal results of Sections 2 and 3 of `arXiv:2304.11866` (`Hokaa.tex`, lines 138–262) are formalized: the Sierpiński gasket IFS construction, level-1 vertex set $V_1$, Read–Bajraktarević IFS $\mathcal{J}$ and Theorem 2.1 (existence, continuity, uniqueness from the functional equation, graph attractor uniqueness and Hausdorff convergence, $V_1$-interpolation, and functional equation (1)), Theorem 3.1 (quantitative estimate (6) and continuity of $W(\alpha) = f_b^\alpha$), and Theorem 3.2 (Lipschitz continuity of $T(b) = f_b^\alpha$). The explicit algebraic formulas $(f, b)$ from Figure 1 (`Hokaa.tex`, line 282) are additionally verified as concrete non-trivial witnesses (`fig1AlphaFractal_ne_orig`, `fig1Witness_joint`) on the standard unit-side equilateral Sierpiński gasket; the remaining numerical surface plots (Figures 1–4) are descriptive illustrations with no additional formal theorem statements.
- Standing hypotheses implicit in the informal statements (equilateral pairwise-distance condition on $V_0$ for cell overlap, $\|\alpha\|_\infty < 1$ and $b|_{V_0} = f|_{V_0}$ for Theorem 2.1 and "suitable $b$" in Theorem 3.1) are stated explicitly as binders on the corresponding Lean declarations.

## Module Overview

- [`Papers/arxiv_2304_11866/`](Papers/arxiv_2304_11866/): umbrella module re-exporting the formalization.
- [`Gasket.lean`](Papers/arxiv_2304_11866/Gasket.lean):
  - `Plane`, `IsEquilateralTriple`, `gasketMap`, `gasketInvMap`, `contractingWith_gasketMap`, `isHyperbolicIFS_gasketMap`: contraction maps $u_i(t) = \frac{1}{2}(t + v_i)$ on `EuclideanSpace ℝ (Fin 2)`.
  - `gasketCompacts`, `gasketSet`, `iUnion_gasketMap_gasketSet`: unique nonempty compact Sierpiński gasket $\triangle = \bigcup_{i=0}^2 u_i(\triangle)$.
  - `vertexSet0`, `vertexSet1`, `vertexSet1_eq_iUnion_gasketMap`, `gasketMap_image_inter_eq`: boundary and level-1 vertices $V_0, V_1 \subseteq \triangle$ and pairwise overlap $u_i(\triangle) \cap u_j(\triangle) = \{u_i(v_j)\}$ for $i \ne j$.
  - `stdVertices`, `isEquilateralTriple_stdVertices`: unit-side equilateral witness $\{(0, 0), (1, 0), (1/2, \sqrt{3}/2)\}$.
- [`FractalFunction.lean`](Papers/arxiv_2304_11866/FractalFunction.lean):
  - `Gasket`, `gasketSubMap`, `interpSubspace`, `isClosed_interpSubspace`: compact gasket domain and base-function subspace $X_f = \{b \in C(\triangle, \mathbb{R}) : b|_{V_0} = f|_{V_0}\}$.
  - `rbVerticalFactor`, `dist_rbVerticalFactor_le`, `rbVerticalFactor_vertex`, `gasketIFSMap`, `isRBCompatible_gasket`, `isRBVerticallyContractive_iff_norm_lt_one`: vertical contractions $M_i(t, x) = \alpha_i x + f(u_i(t)) - \alpha_i b(t)$, IFS maps $H_i(t, x) = (u_i(t), M_i(t, x))$, and Read–Bajraktarević compatibility.
  - `alphaFractal`, `alphaFractal_eq_on_vertexSet1`, `alphaFractal_functional_eq`, `alphaFractalGraphCompacts`, `iUnion_gasketIFSMap_alphaFractalGraph_eq`, `existsUnique_fixedPoint_gasketIFS`, `tendsto_iterate_gasketIFS`, `alphaFractal_unique_of_functional_eq`, `theorem_2_1`: Theorem 2.1 of `arXiv:2304.11866`.
- [`ContinuousDependence.lean`](Papers/arxiv_2304_11866/ContinuousDependence.lean):
  - `scaleBall`, `alphaMapW`, `norm_alphaMapW_sub_le`, `continuous_alphaMapW`: estimate (6) and Theorem 3.1 on continuous dependence of $W(\alpha) = f_b^\alpha$ on $S = \{\alpha \in \mathbb{R}^3 : \|\alpha\|_\infty \le r < 1\}$.
  - `baseMapT`, `norm_baseMapT_sub_le`, `lipschitzWith_baseMapT`, `continuous_baseMapT`: Theorem 3.2 on Lipschitz continuity of $T(b) = f_b^\alpha$ on $X_f$ with Lipschitz constant $\frac{\|\alpha\|_\infty}{1 - \|\alpha\|_\infty}$.
  - `fig1OrigFun`, `fig1BaseFun`, `fig1BaseFun_mem_interpSubspace`, `fig1BaseFun_ne_fig1OrigFun`, `fig1AlphaFractal_ne_orig`, `fig1Witness_joint`: non-trivial joint inhabitation witnesses from Figure 1.
