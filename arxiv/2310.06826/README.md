# Finding cliques and dense subgraphs using edge queries

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory in Endre Csóka and András Pongrácz, *"Finding cliques and dense subgraphs using edge queries"* (`arXiv:2310.06826`, DOI: `10.1016/j.disc.2026.115226`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

- **Title**: *Finding cliques and dense subgraphs using edge queries*
- **Author(s)**: Endre Csóka, András Pongrácz
- **Source**: https://arxiv.org/abs/2310.06826 (`arXiv:2310.06826v2`, DOI: `10.1016/j.disc.2026.115226`)

### 1. Graphon Reformulation in Remark 6 (`ECs_AP_cliques.tex`, lines 367–381)

### Issue

In Section 2 (`ECs_AP_cliques.tex`, lines 367–381), Remark 6 states that Question 5 has an equivalent graph-limit reformulation in which $\mathcal{M} : [0,1] \to [0,1]$ ranges over **measure-preserving bijections**, omitting both fixed-point-freeness ($\mathcal{M}(u) \neq u$ almost everywhere or everywhere) and the involution constraint ($\mathcal{M}(\mathcal{M}(u)) = u$):

1. **Diagonal non-invariance under arbitrary measure-preserving bijections**: When fixed points are permitted, $\mathcal{M} = \mathrm{id}$ is an admissible measure-preserving bijection, making $(u, v)$ critical iff $\lambda(u,v) < \max(\lambda(u,u), \lambda(v,v))$. Consequently, changing any symmetric measurable labeling $\lambda$ on the measure-zero diagonal $u = v$ to $0$ (producing an a.e.-equal labeling `lamDiagZero lam`) leaves the involution and fixed-point-free critical-edge minima unchanged, yet collapses $\inf_{\mathcal{M}} \gamma'(\ell, \lambda, \mathcal{M})$ to $0$; over loopless labelings ($\lambda(x,x) = 0$), the unrestricted bijective minimax vanishes identically (`0` instead of $\gamma'(\ell)$).
2. **Separation between fixed-point-free bijections and involutions for fixed labelings**: Even after restricting $\mathcal{M}$ to fixed-point-free measure-preserving bijections ($\forall x,\, \mathcal{M}(x) \neq x$), omitting $\mathcal{M}(\mathcal{M}(u)) = u$ breaks the matching correspondence for a fixed symmetric labeling $\lambda$. Explicit finite step labelings (`W4` with $4$ labels on equal thirds and `W3` with $3$ labels on weights $(1/6, 1/3, 1/2)$) admit fixed-point-free measure-preserving bijections (permutations with $3$-cycles) whose critical-edge measure is strictly below the minimum over all a.e. measure-preserving involutions.

### Formalized Counterexamples

In `Papers/arxiv_2310_06826/GraphonCounterexamples.lean`:

- `diagonal_ae_noninvariance_example` constructs a symmetric measurable $2$-labeling (`lamTwoI`) whose diagonal zeroing `lamDiagZero lamTwoI` agrees a.e. with `lamTwoI` and preserves `graphonMinCritInv`, while reducing `graphonMinCritBij` from at least $1/4$ to $0$.
- `graphonGammaPrimeBij_loopless_eq_zero` proves that for every $\ell \ge 1$, the supremum of `graphonMinCritBij` over symmetric loopless $\ell$-labelings equals $0$.
- `remark6_W4_separation` (`W4`, `rotThird`) proves $\inf_{\mathcal{M}\text{ ff-mp-bij}} \gamma'(4, W_4, \mathcal{M}) \le 2/9 < 5/18 \le \inf_{\mathcal{M}\text{ mp-inv}} \gamma'(4, W_4, \mathcal{M})$.
- `remark6_W3_separation` (`W3`, `W3Shift`) proves `graphonMinCritFixedFreeBij W3 ≤ 11 / 36` whereas `1 / 3 ≤ graphonMinCritInv W3`.

### Adjusted formulation

Restricting $\mathcal{M}$ in Remark 6 to **fixed-point-free measure-preserving involutions** (`IsMPInvolution`: bijective, measure-preserving, $\forall x,\, \mathcal{M}(x) \neq x$, and $\forall x,\, \mathcal{M}(\mathcal{M}(x)) = x$) on symmetric measurable labelings (`IsGraphonLabeling`, matching the "complete graphon" symmetry convention):

- restores invariance under null-diagonal edits (`graphonMinCritInv_lamDiagZero`),
- establishes the universal upper bound `graphonGammaPrimeInv_le_gammaPrime` ($\gamma'_{\mathrm{inv}}(\ell) \le \gamma'(\ell)$ for all $\ell \ge 1$ in `Papers/arxiv_2310_06826/GraphonLimits.lean`), and
- proves the complete graphon equivalence `graphonGammaPrimeInv_eq_gammaPrime` ($\gamma'_{\mathrm{inv}}(\ell) = \gamma'(\ell)$) and convergence `tendsto_gammaPrimeAt` ($\lim_{M \to \infty} \gamma'(\ell, M) = \gamma'(\ell)$, combined in `remark6_equiv`) for **all** $\ell \ge 1$ in `Papers/arxiv_2310_06826/GraphonEquivalence.lean`, together with the explicit closed values at $\ell \in \{1, 2, 3, \infty\}$ in `Papers/arxiv_2310_06826/GraphonCounterexamples.lean`.

(When diagonal entries are unrestricted so step labelings extend to the diagonal, the outer suprema `graphonGammaPrimeBij ℓ` and `graphonGammaPrimeFixedFreeBij ℓ` also coincide with `gammaPrime ℓ` at $\ell \in \{1, 2, 3, \infty\}$.)

## Source & Attribution

- **Title**: *Finding cliques and dense subgraphs using edge queries*
- **Author(s)**: Endre Csóka, András Pongrácz
- **Copyright**: Copyright © 2026 Endre Csóka, András Pongrácz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.06826 (`arXiv:2310.06826`); DOI: https://doi.org/10.1016/j.disc.2026.115226; *Discrete Mathematics*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, questions, lemmas, propositions, theorems, corollaries, and formalizable remarks in `ECs_AP_cliques.tex` (`arXiv:2310.06826`) are formalized in Lean 4 under standard Lean axioms on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers:

- **Section 1 (Introduction — Adaptive Edge-Query Thresholds & Main Bounds)**: the binomial random graph $G(n, 1/2)$ (`erdosRenyiHalf`), base-2 binary Shannon entropy $H(p)$ (`binEntropyTwo`), induced edge density (`inducedEdgeDensity`), $\ell$-round adaptive edge-query algorithms (`RoundQueryAlg`), high-probability achievability and optimal asymptotic thresholds $\alpha_\star(\delta, \ell)$ and $\alpha_\star(\delta, \ell, \eta)$, query-independent upper bounds `alphaStarClique_le_two` and `alphaStarDense_le_two_div`, 1-round second-moment non-vacuity (`delta_div_four_le_alphaStarClique`, `delta_div_four_le_alphaStarDense`), Theorem 1 (`thm_main`, Equation (1)) with `ℓ = ∞` and piecewise `ℓ = 2` bounds plus strict `< 2` separation (`thm_main_strict_lt_two`), Corollary 2 (`cor_three_rounds_n_queries`, Equation (2)) and concrete specializations (`cor_three_rounds_eq_three`, `cor_one_three`, `cor_four_rounds`), Theorem 3 (`thm_dense`, `thm_dense_strict_lt_two_div`), the $\eta = 1$ and $\delta \to 2^-$ reductions, certified dyadic bounds at $\eta = 0.98226$ and $\eta = 0.951$, and joint intended-domain non-vacuity (`cliqueBounds_nonvacuous`, `denseSubgraphBounds_nonvacuous`).
- **Section 2 (Two Combinatorial Problems & Alternating-Path Bounds)**: Questions 4–5 defining `gamma` ($\gamma(\ell)$) and `gammaPrime` ($\gamma'(\ell)$), matching switchings and outward-edge elimination, Proposition 7 (`prop_linfty_gammaPrime`, `prop_linfty_gamma`: $\gamma'(\infty) = \gamma(\infty) = 1/2$), Lemma 9 (`lem_alter`: $\beta_k(x) = (1 - 1/k)x^2 + O_k(x)$ including the even-$k$ and odd-$k$ constructions from Figures 1–2), Lemma 10 (`lem_weights`), Theorem 8 (`thm_l_labels`: $\gamma'(2) = \gamma(2) = 1/4$, $\gamma'(3) = \gamma(3) = 3/8$, and $\gamma'(\ell) \le \gamma(\ell) \le 1/2 - 1/(3 \cdot 2^{\ell-1} - 4\ell + 8)$ for $\ell \ge 4$), and the $\ell = 4$ lower bound $5/12 \le \gamma'(4) \le \gamma(4)$. Note that Question 4 (`ECs_AP_cliques.tex` line 349) writes "perfect matching" in its second sentence where a size-$M$ matching in $K_N$ ($N \ge 2M$) was defined in the first sentence.
- **Remark 6 (Graphon Limit Formulation & Formalization Notes Clarifications)**: graphon critical-edge functionals on `unitInterval` (`graphonGammaPrimeInv`, `graphonGammaPrimeFixedFreeBij`, `graphonGammaPrimeBij`), universal equivalence `graphonGammaPrimeInv_eq_gammaPrime` ($\gamma'_{\mathrm{inv}}(\ell) = \gamma'(\ell)$) and convergence `tendsto_gammaPrimeAt` ($\lim_{M \to \infty} \gamma'(\ell, M) = \gamma'(\ell)$, combined in `remark6_equiv`) for all `1 ≤ ℓ : ℕ∞`, closed values for `ℓ ∈ {1, 2, 3, ∞}`, diagonal non-invariance under unconstrained bijections, and the fixed-labeling separations `W4` and `W3` showing why Remark 6 requires fixed-point-free measure-preserving involutions (see [Formalization Notes](#formalization-notes)).
- **Section 3 (Cliques)**: adaptive good-tuple encoding (`IsGoodTupleFor`), decision-tree exponential tilt martingale (`treeTiltWeight`, `treeMarkedPairs`), Proposition 11 (`prop_ineqcl`, `prop_ineqcl_alphaStar`), and the proof of Theorem 1.
- **Section 4 (Dense Subgraphs)**: Proposition 12 (`prop_ineqde`, `prop_ineqde_alphaStar`), complete third-derivative convexity analysis of `denseObj` (`denseDeriv`, `denseDeriv2`, `denseDeriv3`, `convexOn_denseDeriv`, `ncard_denseStationarySet_le_two`, correcting display typos in `ECs_AP_cliques.tex` lines 933–936 where $f'''(m)$ omits $1 / \ln 2$ and prints $n$ for $\eta$ in $3\alpha^4 n$), the proof of Theorem 3, and closed forms for $\alpha_2(1, 3, \eta)$ and $\alpha_2(1, 2, \eta)$. Note that Section 4 (`ECs_AP_cliques.tex` lines 952–1012, Figures 3–5, and the numerical table where $\eta = 0.934$ is printed twice in place of $0.935$) reports exploratory computer-assisted plots/tables; all analytical reductions, closed forms, and explicit bounds cited in Section 1 are formally verified.
- **Final Remark (Success Probability $1/2$ vs. w.h.p. & Yao Averaging)**: disjoint-block amplification proving exact equality between high-probability and probability-$1/2$ asymptotic thresholds (`sSup_achievesCliqueProbHalf_eq_alphaStarClique`, `sSup_achievesDenseProbHalf_eq_alphaStarDense`, `thm_dense_probHalf`) and Yao averaging (`exists_det_alg_ge_prod_prob`).

## Module Overview

All Lean declarations reside inside `namespace Papers.arxiv_2310_06826` under `Papers/arxiv_2310_06826/`:

| Module | Paper Sections | Contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2310_06826/Defs.lean` | Sections 1–4 (Questions 4–5, Lemma 9, Theorem 3) | `erdosRenyiHalf`, `binEntropyTwo`, `inducedEdgeDensity`, `RoundQueryAlg`, `AchievesClique`, `alphaStarClique`, `AchievesDense`, `alphaStarDense`, critical-edge ratios `gamma`/`gammaPrime`, alternating walks and `betaAlt`, and `denseRatio`/`denseObj`/`denseAlphaZero` |
| `Papers/arxiv_2310_06826/AlternatingPaths.lean` | Section 2 (Lemma 9, Figures 1–2) | Walk/cycle bridges, red-endpoint extension, base cases, even/odd constructions, inductive upper bound, and Lemma 9 (`lem_alter_bounds`, `lem_alter`) |
| `Papers/arxiv_2310_06826/CriticalEdges.lean` | Section 2 (Proposition 7, Lemma 10) | Matching switchings, outward-edge elimination, monotonicity, Proposition 7 (`prop_linfty_gammaPrime`, `prop_linfty_gamma`), and Lemma 10 (`lem_weights`, `gamma_le_of_weights`) |
| `Papers/arxiv_2310_06826/EntropyAndDensity.lean` | Section 1 | Binary entropy calculus and tilting identities, subset density averaging, `η = 1` clique equivalence, probability-`1 / 2` thresholds, and query-independent bounds (`alphaStarClique_le_two`, `alphaStarDense_le_two_div`) |
| `Papers/arxiv_2310_06826/QueryAmplification.lean` | Section 1, Final Remark | 1-round second-moment non-vacuity (`delta_div_four_le_alphaStarClique`, `delta_div_four_le_alphaStarDense`), disjoint-block amplification (`sSup_achievesCliqueProbHalf_eq_alphaStarClique`, `sSup_achievesDenseProbHalf_eq_alphaStarDense`), and Yao averaging (`exists_det_alg_ge_prod_prob`) |
| `Papers/arxiv_2310_06826/LabelUpperBounds.lean` | Section 2 (Theorem 8) | Threshold vectors `cVect`, exponential weights `labelWeight`, and general upper bounds `gamma_two_le`, `gamma_le_of_three_le`, `gamma_three_le`, `gamma_four_le` |
| `Papers/arxiv_2310_06826/LabelBounds.lean` | Section 2 (Theorem 8) | Exact limits `gammaPrime_two`, `gamma_two`, `gammaPrime_three`, `gamma_three`, Theorem 8 (`thm_l_labels`), and `ℓ = 4` lower bound (`gammaPrime_four_ge`, `gamma_four_ge`) |
| `Papers/arxiv_2310_06826/QueryTreeTilt.lean` | Sections 3–4 (Propositions 11–12) | Pair lifting, first-query trace indexing, adaptive decision-tree exponential tilt (`treeTiltWeight`, `sum_treeTiltWeight_eq_pow`), marked-pair / non-critical identity, and `IsGoodTupleFor` probability bounds |
| `Papers/arxiv_2310_06826/TupleEncoding.lean` | Sections 3–4 (Propositions 11–12) | Asymptotic union-bound reductions proving Proposition 11 (`prop_ineqcl`, `prop_ineqcl_alphaStar`) and Proposition 12 (`prop_ineqde`, `prop_ineqde_alphaStar`) |
| `Papers/arxiv_2310_06826/DenseCalculus.lean` | Section 4 (Theorem 3) | Smoothness and third-derivative convexity (`denseDeriv3`, `convexOn_denseDeriv`), `≤ 2` stationary roots, monotonicity in `α`, closed forms for `denseAlphaTwo`, and `η = 1` / `δ = 2` reductions |
| `Papers/arxiv_2310_06826/CliqueBounds.lean` | Sections 1, 3 (Theorem 1, Corollary 2) | Theorem 1 (`thm_main`, `thm_main_strict_lt_two`), Corollary 2 (`cor_three_rounds_n_queries`), `ℓ = 2, 3, 4, ∞` bounds, and `cliqueBounds_nonvacuous` |
| `Papers/arxiv_2310_06826/DenseSubgraphBounds.lean` | Sections 1, 4, Final Remark (Theorem 3) | Theorem 3 (`thm_dense`, `thm_dense_probHalf`, `thm_dense_strict_lt_two_div`), `δ → 2⁻` limit, `α₂(1, 3, η)` / `α₂(1, 2, η)`, verified numerics at `0.98226` / `0.951`, and `denseSubgraphBounds_nonvacuous` |
| `Papers/arxiv_2310_06826/GraphonLimits.lean` | Section 2 (Remark 6) | `IsGraphonLabeling`, `IsMPBij`, `IsFixedFreeMPBij`, `IsMPInvolution`, `liftMatchingInv`, block regularization, and `graphonGammaPrimeInv_le_gammaPrime` |
| `Papers/arxiv_2310_06826/GraphonCounterexamples.lean` | Section 2 (Remark 6) | Exact graphon equalities for `ℓ ∈ {1, 2, 3, ∞}`, diagonal degeneracy (`diagonal_ae_noninvariance_example`, `graphonGammaPrimeBij_loopless_eq_zero`), and `W4` / `W3` separations (`remark6_W4_separation`, `remark6_W3_separation`) |
| `Papers/arxiv_2310_06826/PairColorMatching.lean` | Section 2 (Remark 6) | Hall regular-pair matchings (`exists_color_matching_of_isRegularPair`), multi-color strong regularity (`exists_pairColor_strong_regular`), symmetric discrepancy tiles (`exists_symm_rectTile_discrepancy_le`), and permutation bad-pair selection (`exists_perm_family_bad_count_le`) |
| `Papers/arxiv_2310_06826/GraphonMatchingBridge.lean` | Section 2 (Remark 6) | Symmetric slot allocations (`allocCount`), canonical pairing (`SlotPairIdx`, `slotSumMap`), and perfect-matching extension on `K_{2M}` (`exists_perfectMatching_extending_dirPairs`) |
| `Papers/arxiv_2310_06826/GraphonBlockModel.lean` | Section 2 (Remark 6) | Uniform coarse-to-fine equipartition refinement (`exists_uniform_subparts`), `pairColorOfLabeling`, and bad coarse-pair bounds (`IsBadFinePair`, `IsBadCoarsePair`, `ncard_badCoarsePair_le`) |
| `Papers/arxiv_2310_06826/GraphonBlockTiling.lean` | Section 2 (Remark 6) | Truncated symmetric discrepancy tiles (`exists_symm_truncated_prob`, `exists_symm_truncated_tiles`), block-pixel graphon (`blockTileGraphon`), and transition-matrix critical-measure comparison (`transMeasTile`, `sum_probCrit_sub_graphonCrit_le`) |
| `Papers/arxiv_2310_06826/GraphonEquivalence.lean` | Section 2 (Remark 6) | Reverse finite-to-graphon bound (`exists_nat_gammaPrimeAt_le_graphonGammaPrimeInv_add`, `gammaPrime_le_graphonGammaPrimeInv`), exact equivalence (`graphonGammaPrimeInv_eq_gammaPrime`), and `limsup`→`lim` convergence (`tendsto_gammaPrimeAt`, `remark6_equiv`) for all `1 ≤ ℓ : ℕ∞` |
