# Formalization of *Equilibrium-Invariant Embedding, Metric Space, and Fundamental Set of $2\times2$ Normal-Form Games* (`arXiv:2304.09978v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All citations refer to the compiled LaTeX source `main.tex` of `arXiv:2304.09978v1`.

### 1. Missing Support Condition in $\varepsilon$-WSNE (Section 2, Equation (5))

- **Source location**: `main.tex`, Section 2, Equation (5) (line 265).
- **Note**: Equation (5) requires
  $\sum_{a_{-p} \in \mathcal{A}_{-p}} (\bigotimes_{q \neq p} \sigma(a_q))\,A^{\mathrm{WSCE}}_p(a'_p, a''_p, a_{-p}) \le \epsilon_p$
  for all $p \in [1, N]$ and all $a''_p \neq a'_p \in \mathcal{A}_p$, omitting the condition $\sigma_p(a''_p) > 0$ (or equivalently the factor $\sigma_p(a''_p)$ on both sides). Without restricting $a''_p$ to the support of $\sigma_p$, even exact pure Nash equilibria fail Equation (5) at $\epsilon_p = 0$ because deviating from an unplayed strictly dominated action yields positive gain.
- **Counterexample**: [`ClassicalGames.lean`](Papers/arxiv_2304_09978/ClassicalGames.lean) (`literalUnguardedWSNE`, `not_literalUnguardedWSNE_dominant_pure`) exhibits the exact pure equilibrium $\mu = (\delta_0, \delta_0)$ of `fundamentalGame .dominant` (where player `0` plays row `0`), which satisfies `IsEpsWSNE` with $\varepsilon = 0$ yet violates `literalUnguardedWSNE` for `a' = 0, a'' = 1` (deviation gain `2 > 0`).
- **Amended formalization**: [`Equilibria.lean`](Papers/arxiv_2304_09978/Equilibria.lean) defines `IsEpsWSNE` with the explicit support condition `0 < (μ p).weights a''`, under which `isEpsWSNE_iff_isEpsWSCE` and `isEpsWSNE_zero_iff_isEpsNE` hold in full generality.

### 2. Omitted Marginal Weight Factor in WSCE/WSNE Scaling (Section 3.2, Theorem 4)

- **Source location**: `main.tex`, Section 3.2, Theorem 4 (Equations (18), (19), and (22c)–(22d), lines 478, 484, 509–510).
- **Note**: The theorem states that $\hat{\sigma}(a) = \frac{1}{Z \prod_p s_p(a_p)} \sigma(a)$ is an $\hat{\epsilon}^{\mathrm{WSCE}}_p$-WSCE for $\hat{\epsilon}^{\mathrm{WSCE}}_p = \epsilon^{\mathrm{WSCE}}_p / Z_{-p}(a''_p)$, where $Z_{-p}(a''_p) = \sum_{a_{-p}} \sigma(a''_p, a_{-p}) / \prod_{q \neq p} s_q(a_q)$. In the proof (lines 509–510), clearing conditional probabilities on both sides requires multiplying $\epsilon_p$ by the original marginal $\sigma_p(a''_p)$:
  $\sum_{a_{-p}} \sigma(a''_p, a_{-p}) A^{\mathrm{WSCE}}_p(a'_p, a''_p, a_{-p}) \le \sigma_p(a''_p)\,\epsilon_p$.
  Omitting $\sigma_p(a''_p)$ makes the literal equivalence false whenever $\sigma_p(a''_p) \neq 1$: for $\epsilon_p < 0$ the forward implication fails, and for $\epsilon_p > 0$ the converse fails, even when $s_p \equiv 1$. (When $\epsilon_p \ge 0$, the forward bound $\sigma_p(a''_p)\epsilon_p \le \epsilon_p$ still yields the weaker forward implication.)
- **Counterexamples**: [`BetterResponse.lean`](Papers/arxiv_2304_09978/BetterResponse.lean) proves both directions false under the trivial scale $s \equiv 1$ on the $2\times 2$ Coordination game `coordPayoff`:
  - `not_isEpsWSCE_perStrategyScale_literal_neg` shows `coordCorrSigma` is a `(-2)`-WSCE whose literal scaled tolerance `(-2) / (1/2) = -4` fails;
  - `not_isEpsWSCE_of_perStrategyScale_literal_pos` shows `antiCoordCorrSigma` satisfies the literal scaled bound with tolerance `1 / (1/2) = 2` while failing `IsEpsWSCE` at tolerance `1`.
- **Amended formalization**: [`BetterResponse.lean`](Papers/arxiv_2304_09978/BetterResponse.lean) proves the exact weighted equivalence `isEpsWSCE_perStrategyScale_iff` with tolerance `(marginalWeight σ p a'' / perStrategyScaleZOther σ s p a'') * ε p a''` (and the analogous `isEpsWSNE_perStrategyScale_iff`), together with the forward implication `isEpsWSCE_perStrategyScale_of_nonneg` when `0 ≤ ε p a''`.

### 3. Three Misprinted Entries in Table 3 (Section 6.3)

- **Source location**: `main.tex`, Section 6.3, Table 3 (lines 1103–1105).
- **Discrepancies**:
  1. **Safety MN support (line 1103)**: Column `MN` prints `\eqsupport{1}{0}{1}{0}` (support `{AA, BA}`), whereas mixing player `0` against pure column `0` cannot be a Nash equilibrium of `Safety` (where row `0` strictly dominates row `1` against column `0`); the actual non-pure mixed Nash equilibria have player `0` playing row `1` and player `1` mixing (`{BA, BB}`, support `0011`, matching `BA` vs `BB` indifference of player `1` when player `0` plays row `1`).
  2. **Aidos $\phi$ coordinates (line 1104)**: Column $\phi$ prints $(-\frac{1}{4}, -\frac{1}{4})$ for $\theta = (0, -\frac{\pi}{4})$, whereas $\phi_{\mathrm{cycle}} = \frac{1}{\pi}(\theta_1 - \theta_2) = +\frac{1}{4}$ (which matches `figure_fundamental.tex` line 86 at `(0.25, -0.25)`).
  3. **Picnic $\theta$ coordinates (line 1105)**: Column $\theta$ prints $(\frac{\pi}{2}, 0)$ (duplicating Samaritan on line 1100), whereas $\phi = (\frac{1}{4}, \frac{1}{4})$ and $\Delta_1 = (+1, 0), \Delta_2 = (+1, +1)$ give $\theta_1 = \mathrm{arctan2}(1, 0) - \frac{\pi}{4} = \frac{\pi}{4}$, i.e., $\theta = (\frac{\pi}{4}, 0)$.
- **Counterexamples**:
  - `not_safety_mixedNE_support_1010` in [`EquilibriumClassification.lean`](Papers/arxiv_2304_09978/EquilibriumClassification.lean) disproves any mixed Nash equilibrium of `fundamentalGame .safety` with support `1010`.
  - `not_aidos_phi_literal` and `not_picnic_theta_literal` in [`FundamentalSet.lean`](Papers/arxiv_2304_09978/FundamentalSet.lean) disprove the literal $\phi$ and $\theta$ formulas for `Aidos` and `Picnic`.
- **Amended formalization**: `isMixedNashEquilibrium_safety_iff` and `exists_mixedNE_supports` in [`EquilibriumClassification.lean`](Papers/arxiv_2304_09978/EquilibriumClassification.lean); `tableTheta`, `tablePhi`, and `equilEmbed_fundamentalGame_eq_tableTheta` in [`FundamentalSet.lean`](Papers/arxiv_2304_09978/FundamentalSet.lean).

### 4. Duplicate Payoff Tables in Figure 4 (Section 6.3)

- **Source location**: `main.tex`, Section 6.3, Figure 4 (Fossick subfigure lines 1230–1238 and Horseplay subfigure lines 1262–1271).
- **Note**: Both `fig:equi_fossick` and `fig:equi_horseplay` print the payoff table of `fig:equi_aidos` (`(1, 0), (1, 0); (-1, 1), (-1, -1)`), which belongs to the `Aidos` class (`Diffs = (+, +, 0, +)`) rather than `Fossick` (`(+, 0, +, 0)`) or partially trivial `Horseplay` (`(+, -, 0, 0)`). The intended tables appear in `tex/figure_fundamental.tex` (lines 42–46 and 146–150) and the prose descriptions (lines 1317 and 1324).
- **Counterexamples**: `figFossickLiteral_eq_aidos` and `figHorseplayLiteral_eq_aidos` in [`FundamentalSet.lean`](Papers/arxiv_2304_09978/FundamentalSet.lean) prove that both literal tables evaluate under `ternaryOfGame` to `canonicalTernary .aidos` (and therefore fail to lie in the `.fossick` and `.horseplay` $D_4$ orbits by `canonicalTernary_orbit_unique`).
- **Amended formalization**: `fundamentalGame .fossick` and `fundamentalGame .horseplay` in [`FundamentalSet.lean`](Papers/arxiv_2304_09978/FundamentalSet.lean), verified to match `tableTheta` and `tablePhi`.

### 5. Non-Regular Entry in Tetrahedron Matrix $T$ (Section 7.1, Equation (48))

- **Source location**: `main.tex`, Section 7.1, Equation (48) (lines 1425–1431; entry on line 1428).
- **Note**: The $(2, 3)$ entry (second row, third column; 0-indexed `(1, 2)`) of the barycentric-to-Cartesian matrix $T$ is printed as $\frac{\sqrt{3}}{6}$ instead of $\frac{\sqrt{3}}{3}$. With $\frac{\sqrt{3}}{6}$, columns `0` and `1` have Euclidean distance $1$ while columns `0` and `2` have squared distance $\frac{7}{12} \neq 1$, so the columns do not form a regular tetrahedron or sum to zero.
- **Counterexample**: [`Visualization.lean`](Papers/arxiv_2304_09978/Visualization.lean) defines `printedTetrahedronMatrix` and proves `dist_printedTetrahedronMatrix_zero_one`, `dist_sq_printedTetrahedronMatrix_zero_two`, and `not_regular_printedTetrahedronMatrix`.
- **Amended formalization**: Replacing entry `(1, 2)` by $\frac{\sqrt{3}}{3}$ in `tetrahedronMatrix` (`Visualization.lean`), we prove `sum_tetCol_tetrahedronMatrix` (zero centroid), `dist_tetCol_tetrahedronMatrix` (all six pairwise edge distances equal `1`), and `tetrahedronMatrix_mul_transpose` ($T T^{\mathsf{T}} = \frac{1}{2} I_3$).

## Source & Attribution

- **Title**: *Equilibrium-Invariant Embedding, Metric Space, and Fundamental Set of $2\times2$ Normal-Form Games*
- **Author(s)**: Luke Marris, Ian Gemp, Georgios Piliouras
- **Copyright**: Copyright © 2023 Luke Marris, Ian Gemp, Georgios Piliouras (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.09978 (`arXiv:2304.09978v1`); arXiv cs.GT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Version formalized**: `arXiv:2304.09978v1` (compiled LaTeX source `main.tex` plus `tex/` figures and `twoxtwo.sty`).
- **Formalized mathematical scope**:
  - **Section 2 & 3.2 (Equilibrium definitions)**: $\varepsilon$-WSCE, $\varepsilon$-CE, $\varepsilon$-CCE, $\varepsilon$-NE, and $\varepsilon$-WSNE deviation gains and equivalences on `Convexity.StdSimplex` and `GameTheory` solution predicates, including exact two-strategy $\varepsilon$-CCE / $\varepsilon$-CE equivalence (`isEpsCCE_iff_isEpsCE_of_card_eq_two`).
  - **Section 3.1 & Appendix A (Affine invariance, metric space, rank reduction, and reversibility)**: playerwise affine transformation invariance, trivial vs. nontrivial payoffs, zero-mean unit-Frobenius-norm embedding `equilEmbed`, spherical arc-length `MetricSpace` on `NontrivialEquilGame` with $\sqrt{N}\pi$ diameter bound, deviation-gain operator rank $|\mathcal{A}| - |\mathcal{A}_{-p}|$, optimality of $|\mathcal{A}_{-p}|$ offset reduction, and deviation-gain inversion.
  - **Section 3.2–3.3 & Appendix B (Better-response invariance, symmetric metric, and rating)**: per-strategy-scale reciprocal equilibrium correspondence (`isEpsCE_perStrategyScale_iff`, `isEpsNE_perStrategyScale_iff`, sharpened `isEpsWSCE_perStrategyScale_iff`), $3\times 3$ scaled-RPS CCE counterexample, two-player row/column slice embedding and diameter $\sqrt{|\mathcal{A}_1|+|\mathcal{A}_2|}\,\pi$, $S_N \ltimes \prod_p S_{|\mathcal{A}_p|}$ symmetric distance and lexicographic canonicalizer, and affine rank-invariance of Nash-average and average strategy ratings.
  - **Sections 4–5 ($2\times 2$ angle and symmetric embeddings)**: two-angle parameterization `equil2x2`, invariant-zero-sum and invariant-common-payoff quadrant characterizations (bridged to `GameTheory.IsWeightedPotentialOn`), circular $L_p$ metric and unique opposite game, $D_4$ reduction (`symReduce2x2`), exact Lebesgue factor-of-8 area reduction (`volume_symTriangle2x2`), linear equivalence `thetaPhiEquiv` between $(\theta_1,\theta_2)$ and $(\phi_{\mathrm{coord}},\phi_{\mathrm{cycle}})$, and symmetric $2\times 2$ metric.
  - **Section 6, Tables 3–4 & Figure 4 (Fundamental set of 15 games)**: exact $81 \to 15$ classification via `SignType` and $D_4$ (`exists_permTernary_canonical`, `canonicalTernary_orbit_unique`), per-strategy-scale reduction to `ternaryPayoff`, best-response `Digraph` and grid-colored isomorphism invariants, exact Lebesgue basin measures, Table 4 normalized $L_1$ distances (`Cycle` sum `30` maximal, `Samaritan` sum `16` minimal), exact Pure Nash, Mixed Nash, and Correlated Equilibrium characterizations across all 15 classes, Figure 14 realization of all $2^4 - 1 = 15$ nonempty CE supports, and Figure 1 classical games.
  - **Sections 7.1–7.3 & Figure 6b / Figure 13 (Visualization geometry and subgame projections)**: repaired regular tetrahedron `tetrahedronMatrix` (`T T^T = \frac{1}{2} I_3`, edge length `1`), barycentric simplex embedding, payoff circles in $\mathbb{R}^3$, factorizable NE manifold determinant condition, playerwise trivial polytope intersection, global/local $2\times 2$ and $N$-player pairwise polymatrix subgames with quadrant and mirror-symmetry theorems, and strict dominance of symmetric $2\times 2$ Rock-Paper-Scissors subgames.
- **Explicitly out of scope (non-theorem / empirical content)**:
  - Probabilistic Gaussian sampling pseudocode (Algorithms 1–2, `alg:invariant_embedding_sample` and `alg:trivial_sample`).
  - Empirical OpenSpiel/AlphaStar/Tiny Bridge/Leduc Poker experiments, numerical payoff tables, and generated point-cloud plots (`Section 7.2–7.3` case studies and `assets/*.dat`).
  - Typographical index slips in intermediate display equations (`G_1`/`G_p` in Eqs. (25b)–(26) and $\tilde{a}^B_2$ in Eqs. (52)–(53)) are silently regularized to the intended player indices in `twoPlayerResEmbed₂`, `twoPlayerResDist`, and `localPairwiseSubgame2x2`; substantive mathematical discrepancies with Lean counterexamples and amended statements are documented in `## Formalization Notes`.

## Section-to-Module Mapping

| Source Section / Content | Module | Key Declarations |
|:--- |:--- |:--- |
| Sec. 2, Eq. (1)–(5), Remark 1 | [`Equilibria.lean`](Papers/arxiv_2304_09978/Equilibria.lean) | `wsceGain`, `ceGain`, `cceGain`, `marginalWeight`, `IsEpsWSCE`, `IsEpsCE`, `IsEpsCCE`, `IsEpsNE`, `IsEpsWSNE`, `isEpsCCE_iff_isEpsCE_of_card_eq_two` |
| Sec. 3.1, Thm. 1 & 3, Def. 1–4 | [`AffineEmbedding.lean`](Papers/arxiv_2304_09978/AffineEmbedding.lean) | `affineTransform`, `IsTrivialPayoff`, `equilEmbed`, `equilDist`, `NontrivialEquilGame`, `instMetricSpaceNontrivialEquilGame`, `equilGameDist_le_sqrt_card_mul_pi`, `equilEmbed_eq_neg_avg_cceGain` |
| Sec. 3.2, Def. 5–8, Thm. 4–5 | [`BetterResponse.lean`](Papers/arxiv_2304_09978/BetterResponse.lean) | `IsBestResponseInvariant`, `IsBetterResponseInvariant`, `perStrategyScalePayoff`, `perStrategyScaleDist`, `isEpsCE_perStrategyScale_iff`, `isEpsWSCE_perStrategyScale_iff`, `not_isEpsCCE_zero_perStrategyScale_scaledRPS`, `twoPlayerResEmbed₁`, `twoPlayerResDist` |
| App. A Lemma 1, Sec. 3.1 Thm. 2, Sec. 3.3, App. B | [`LinearOperators.lean`](Papers/arxiv_2304_09978/LinearOperators.lean) | `wsceLinearMap`, `ceLinearMap`, `cceLinearMap`, `finrank_range_cceLinearMap`, `finrank_ker_le_of_equilibrium_invariant_linear`, `permGameSym`, `symEquilDist`, `symLexEmbed`, `nashAvgRating`, `strategyRank_nashAvgRating_affineTransform` |
| Sec. 4 & Sec. 5, Thm. 6–11, Alg. 3 | [`TwoByTwoEmbedding.lean`](Papers/arxiv_2304_09978/TwoByTwoEmbedding.lean) | `Game2x2`, `equil2x2`, `equilEmbed_eq_equil2x2`, `IsInvariantZeroSum`, `IsInvariantCommonPayoff`, `isInvariantCommonPayoff_2x2_iff_weightedPotential`, `circleDist`, `dist2x2`, `oppositeAngle`, `symGroup2x2`, `symReduce2x2`, `volume_symTriangle2x2`, `thetaPhiEquiv`, `symDist2x2` |
| Sec. 6, Thm. 12, Tables 3–4, Fig. 4 & 15 | [`FundamentalSet.lean`](Papers/arxiv_2304_09978/FundamentalSet.lean) | `Ternary2x2`, `ternaryPayoff`, `ternaryOfGame`, `FundamentalClass`, `fundamentalGame`, `exists_permTernary_canonical`, `canonicalTernary_orbit_unique`, `bestResponseDigraph`, `GridDigraphIso`, `basinSet`, `tableL1Dist`, `symDist2x2_fundamental_eq_tableL1Dist` |
| Sec. 7.1–7.3, Eq. (48)–(53), Sec. 8 | [`Visualization.lean`](Papers/arxiv_2304_09978/Visualization.lean) | `flatJoint2x2`, `printedTetrahedronMatrix`, `tetrahedronMatrix`, `tetrahedronBarycentric`, `payoffCircleVec`, `globalSubgame2x2`, `localSubgame2x2`, `localPairwiseSubgame2x2`, `rpsSubgame2x2_dominant` |
| Table 3 (PN/MN/CE) & Fig. 14 | [`EquilibriumClassification.lean`](Papers/arxiv_2304_09978/EquilibriumClassification.lean) | `tablePNSupport`, `tableCESupport`, `isNashEquilibrium_fundamentalGame_iff`, `isCorrelatedEquilibrium_*_iff`, `isMixedNashEquilibrium_*_iff`, `exists_game2x2_isCESupportUnion_of_nonempty` |
| Fig. 1, Fig. 6b, Fig. 13, Eq. (5) | [`ClassicalGames.lean`](Papers/arxiv_2304_09978/ClassicalGames.lean) | `chickenPayoff`, `prisonersDilemmaFigPayoff`, `stagHuntPayoff`, `bachStravinskyPayoff`, `matchingPenniesFigPayoff`, `isProductStdSimplex_2x2_iff`, `onlyPlayerPayoff`, `not_literalUnguardedWSNE_dominant_pure` |
| Umbrella module | [`Papers/arxiv_2304_09978/`](Papers/arxiv_2304_09978/) | Re-exports all nine submodules |
