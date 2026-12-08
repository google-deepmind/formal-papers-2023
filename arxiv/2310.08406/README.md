# Formalization of `arXiv:2310.08406v1`: *Tightening Bounds on Probabilities of Causation By Merging Datasets*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Tightening Bounds on Probabilities of Causation By Merging Datasets*
- **Author(s)**: Numair Sani, Atalanti A. Mastakouri
- **Copyright**: Copyright © 2023 Numair Sani, Atalanti A. Mastakouri (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.08406 (`arXiv:2310.08406v1`); arXiv cs.AI (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This directory contains a Lean 4 formalization of every compiled definition, causal DAG, reduced row echelon form (RREF) reduction, auxiliary appendix lemma, main theorem (Theorems 1–4, Lemma 5, Theorem 6), sharpness construction, tightening characterization, and counterexample witness in Numair Sani & Atalanti A. Mastakouri, *Tightening Bounds on Probabilities of Causation By Merging Datasets* (`arXiv:2310.08406v1`), under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) strictly inside `namespace Papers.arxiv_2310_08406` (with the literal universal claims of Appendix Remarks 29 and 32 refuted on genuine SCM witnesses and replaced by their exact compatibility characterizations; see [Formalization Notes](#formalization-notes)).

- **Shared causal and linear-algebra foundations**: Built on Mathlib and shared reusable modules for structural causal models (`PaperLib.Statistics.Causal.StructuralCausalModel`), probabilities of causation and Dawid–Tian–Pearl bounds (`PaperLib.Statistics.Causal.ProbabilityOfCausation`), discrete distributions (`PaperLib.Probability.ProbabilityMassFunction.Basic`), and reduced row echelon form (`PaperLib.LinearAlgebra.RowEchelon.Basic`).
- **Sharp repairs and counterexamples**: Minor typographical slips and overly strong strict-inequality or prose remarks in the compiled preprint (`Theorem 6` lower-bound conditional event, `Lemma 5` opposite-sign criterion, strict inequalities in Appendix Lemmas 34 and 35, Appendix Remarks 29 and 32 on the max terms in $\Delta$, and Section 4.1 / Section 6 upper-bound tightening prose remarks) are repaired in the main theorems and refuted on explicit genuine SCM witnesses in `ErrataCounterexamples.lean`; see [Formalization Notes](#formalization-notes).

## Module Map

- [Papers/arxiv_2310_08406/](Papers/arxiv_2310_08406/) — root umbrella importing all 15 modules below.
- [CausalGraphs.lean](Papers/arxiv_2310_08406/CausalGraphs.lean) — causal DAGs (`rctArrowGraph`, `vStructureGraph`, `tridentGraph`, `confoundedTridentGraph`), acyclicity proofs, compatibility predicates (`IsCompatibleCond`), operators `deltaOfCond` / `gammaOfCond`, and Equations (4)–(5) minimax envelopes.
- [ColliderModels.lean](Papers/arxiv_2310_08406/ColliderModels.lean) — `ColliderSCM` on the 3-node collider, counterfactual consistency, exogeneity (`iIndepFun`), Dawid bounds, and `IsMergedCollider`.
- [RrefSystem.lean](Papers/arxiv_2310_08406/RrefSystem.lean) — linear system equivalence (Lemmas 7 and 36), augmented/target matrices, and invertible left multiplier `rrefLeftMult` for Proposition $P(N)$.
- [RrefEquivalence.lean](Papers/arxiv_2310_08406/RrefEquivalence.lean) — matrix `RowEquivalent` and `IsReducedRowEchelon` proofs for Proposition $P(N)$ and inductive step $P(N-1) \to P(N)$.
- [CovariateRrefSystem.lean](Papers/arxiv_2310_08406/CovariateRrefSystem.lean) — stratified equivalence (Lemma 38) and block-diagonal RREF reduction for Proposition $P(m, n)$.
- [FreeParameterBounds.lean](Papers/arxiv_2310_08406/FreeParameterBounds.lean) — coherence bounds (Lemmas 8 and 37), boundary implications (Lemmas 9 and 10), joint Dawid bounds (Lemma 11), and free-parameter expressions (Lemma 12).
- [GammaOperators.lean](Papers/arxiv_2310_08406/GammaOperators.lean) — Appendix $\Gamma$ max-operator lemmas (Lemmas 13–26) and universal lower bound on $\Gamma$.
- [MaxOperatorDelta.lean](Papers/arxiv_2310_08406/MaxOperatorDelta.lean) — Appendix $\Delta$ max-operator lemmas (Lemmas 27–33), universal minimax attainment for $\Delta$ over $q_x \in (0, 1)$, and repaired extreme-regime identities/strictness iff (Lemmas 34 and 35).
- [DeltaCompatibility.lean](Papers/arxiv_2310_08406/DeltaCompatibility.lean) — exact parameter-compatibility characterizations for Remark 29 and Remark 32 (`exists_compatible_delta_y0_eq_zero_iff`, `exists_compatible_delta_y0_pos_iff`, `exists_compatible_delta_succ_eq_zero_iff`, `exists_compatible_delta_succ_pos_iff`).
- [MaxOperatorGamma.lean](Papers/arxiv_2310_08406/MaxOperatorGamma.lean) — exact constructive minimax attainment for $\Gamma$ across all $N \in \mathbb{N}$ and $q_x \in (0, 1)$.
- [TridentModels.lean](Papers/arxiv_2310_08406/TridentModels.lean) — `TridentSCM`, `ConfoundedTridentSCM`, joint Dawid bounds over $(Y, C)$, marginalization constraints, and `IsMergedTrident`.
- [ScmRealization.lean](Papers/arxiv_2310_08406/ScmRealization.lean) — constructive `Measure.pi` realizations (`exists_colliderSCM_realization`, `exists_tridentSCM_realization`, `exists_confoundedTridentSCM_realization`) using uniform `[0, 1]` Fréchet–Hoeffding couplings.
- [BinaryAndMultivaluedBounds.lean](Papers/arxiv_2310_08406/BinaryAndMultivaluedBounds.lean) — Equations (4)–(6), Theorems 1–3 (`thm1_binary_case_bounds`, `thm2_y_multivalued_bounds`, `thm3_multivalued_Y_delta_bounds`) with exact SCM sharpness witnesses, and Section 4.1 tightening iff (`mergedCollider_upper_lt_tianPearl_iff`).
- [CovariateBounds.lean](Papers/arxiv_2310_08406/CovariateBounds.lean) — Theorem 4 (`thm4_covariate_instrument_bounds`), `C`-stratified Dawid Eq. (2) rewrites, repaired Lemma 5 (`lem5_containment`, `lem5_lower_strict_iff`, `lem5_upper_strict_iff`), repaired Theorem 6 (`thm6_experimental_observational_bounds`, `thm6_experimental_observational_sharp`), and Section 6 tightening iff (`mergedTrident_upper_lt_dawid_iff`).
- [ErrataCounterexamples.lean](Papers/arxiv_2310_08406/ErrataCounterexamples.lean) — genuine-SCM counterexamples disproving eight literal statements and remarks documented in [Formalization Notes](#formalization-notes).

## Formalization Notes

The following discrepancies and typographical slips were identified in the compiled LaTeX source of Numair Sani & Atalanti A. Mastakouri, *Tightening Bounds on Probabilities of Causation By Merging Datasets* (`arXiv:2310.08406v1`). Each mathematical statement discrepancy below is accompanied by a sharp repair or exact compatibility characterization in the main formalization and a formal counterexample theorem inside `namespace Papers.arxiv_2310_08406` in [ErrataCounterexamples.lean](Papers/arxiv_2310_08406/ErrataCounterexamples.lean), constructed on genuine `ColliderSCM`, `TridentSCM`, and `ConfoundedTridentSCM` instances under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Theorem 6 Lower-Bound Conditional Event Typographical Slip

- **Source location**: Theorem 6 (`sections/merging-observational-experimental.tex:57-58`, `arXiv:2310.08406v1`).
- **Discrepancy**: The display defines
  $$\Delta = \sum_C P^T(C)\max\bigl\{0,\, P^T(Z = 1 \mid X = 1, C) - P^T(Z = 0 \mid X = 1, C)\bigr\},$$
  which subtracts $P^T(Z = 0 \mid X = 1, C)$ rather than $P^T(Z = 1 \mid X = 0, C)$ and can therefore exceed the true $\mathrm{PNS}$.
- **Counterexample (`ErrataCounterexamples.lean`)**: `Papers.arxiv_2310_08406.counterexample_thm6_lower_bound_typo` constructs a genuine non-degenerate merged constant-outcome pair `(T : TridentSCM 1 1)` and `(E : ConfoundedTridentSCM 1 1)` with $p_y = p_C = (1/2, 1/2)$ and `z ≡ 4 / 5`, where `T.pns = 0` while the literal displayed formula evaluates to `3 / 5 > T.pns`.
- **Repair (`CovariateBounds.lean`)**: Using $P^T(Z = 1 \mid X = 0, C)$ matches the $C$-stratified Dawid Eq. (2) lower bound (consistent with line 65 of the same section), formalized in `thm6_experimental_observational_bounds`, `thm6_experimental_observational_sharp`, and `thm6_lower_eq_dawidLowerBound_C`.

### 2. Lemma 5 Strict Tightening Condition

- **Source location**: Lemma 5 (`sections/merging-observational-experimental.tex:34`, `arXiv:2310.08406v1`).
- **Discrepancy**: The main-body lemma states that the Eq. (12) bounds are strictly tighter than Dawid's Eq. (2) bounds when for some $C$, $P(Z = 1 \mid X = 1, Y, C)$ is "sometimes, but not all the time, greater" than $P(Z = 1 \mid X = 0, Y, C)$ or $P(Z = 0 \mid X = 0, Y, C)$. Allowing equality (`=`) on the non-greater values of $Y$ does not separate $\max\bigl(0, \sum_y p_y d_y\bigr)$ from $\sum_y p_y \max(0, d_y)$.
- **Counterexample (`ErrataCounterexamples.lean`)**: `Papers.arxiv_2310_08406.counterexample_lemma5_literal_tightening` constructs a genuine non-degenerate `(T : TridentSCM 1 1)` with $p_y = p_C = (1/2, 1/2)$, $z(0, \cdot, c) = (1/2, 1/2)$, and $z(1, \cdot, c) = (4/5, 1/2)$, satisfying strict `>` at $i = 0$ and equality (`¬ <`) at $i = 1$ in every stratum $c \in \mathrm{Fin}\,2$, yet both the Theorem 4 lower bound and upper bound collapse to the $C$-stratified Dawid Eq. (2) bounds.
- **Repair (`CovariateBounds.lean`)**: Formalized in `lem5_lower_strict_iff` and `lem5_upper_strict_iff` following the Appendix proof (`Appendix/appendix_main.tex:2137`), where strict tightening holds if and only if within some positive-probability stratum $c$ there exist indices $i, j$ with strictly opposite-sign differences ($d_i > 0$ and $d_j < 0$).

### 3. Upper-Bound Tightening Prose Remarks Following Theorems 1 and 6

- **Source locations**: `sections/borrowing-information.tex:84` and `sections/merging-observational-experimental.tex:65` (`arXiv:2310.08406v1`).
- **Discrepancy**:
  - Line 84 of `borrowing-information.tex` states that Theorem 1's bounds are strictly tighter than Tian–Pearl bounds whenever either $p^E_{11}$ or $p^E_{10}$ lies outside $[\min(p_x, 1 - p_x), \max(p_x, 1 - p_x)]$.
  - Line 65 of `merging-observational-experimental.tex` similarly states that Theorem 6's upper bound is strictly tighter than Dawid's Eq. (2) upper bound whenever for some $C$, at least one $p^E_{1iC}$, but not all, lies above $\max(p_x + \delta^C_X, 1 - p_x - \delta^C_X)$ or below $\min(p_x + \delta^C_X, 1 - p_x - \delta^C_X)$.
  Both conditions are necessary (once "not all on the same extreme side" is included), but neither is sufficient when the opposite branch inside $\min(\cdot, \cdot)$ remains strictly smaller.
- **Counterexamples (`ErrataCounterexamples.lean`)**: `Papers.arxiv_2310_08406.counterexample_thm1_tightening_remark` (merged `ColliderSCM 1` pair) and `Papers.arxiv_2310_08406.counterexample_thm6_tightening_remark` (non-degenerate merged `TridentSCM 1 1` / `ConfoundedTridentSCM 1 1` pair with $p_C = (1/2, 1/2)$) construct models with $N = 1$, $p_x = 3/5$, $p_y = (3/10, 7/10)$, $p^E_{10} = 1 > 3/5$, and $p^E_{11} = 29/50 \in (2/5, 3/5)$: here $\sum \Phi = 3/10 > 0$, yet $p^T_{11} - \sum \Phi = 49/100 > 42/100 = 1 - p^T_{10}$, so the merged upper bound equals the Tian–Pearl / Dawid Eq. (2) upper bound $42/100$.
- **Repair (`BinaryAndMultivaluedBounds.lean`, `CovariateBounds.lean`)**: Exact necessary-and-sufficient strict tightening characterizations are proved in `mergedCollider_upper_lt_tianPearl_iff` and `mergedTrident_upper_lt_dawid_iff`, while necessity of having an extreme stratum without all strata on the same extreme side is proved in `exists_extreme_and_not_all_of_upper_lt_tianPearl` and `exists_stratum_extreme_not_all_of_thm6_tighter`.

### 4. Strict Inequalities in Appendix Extreme-Regime Lemmas (Lemmas 34 and 35)

- **Source locations**: Lemma 34 (`Appendix/appendix_main.tex:559-576`) and Lemma 35 (`Appendix/appendix_main.tex:578-594`, `arXiv:2310.08406v1`).
- **Discrepancy**: Under $p_x > 1 - p_x$, Lemma 34 concludes the strict inequality $p^T_{00} < p^T_{11} - \sum_{i=0}^N \Phi_i$ when $\forall i,\, p^E_{1i} \ge p_x$, and Lemma 35 concludes the strict inequality $p^T_{00} - \sum_{i=0}^N \Theta_i > p^T_{11}$ when $\forall i,\, p^E_{1i} \le 1 - p_x$. However, equality holds at the endpoints $p^T_{11} = 1$ (since $p^T_{01} = 1 - p^T_{11} = 0$) and $p^T_{11} = 0$, respectively.
- **Counterexamples (`ErrataCounterexamples.lean`)**: `Papers.arxiv_2310_08406.counterexample_lem_all_right_extreme_strict` (`N = 1`, $p_y = (1/2, 1/2)$, `z ≡ 1`, `p^T_{11} = 1`) and `Papers.arxiv_2310_08406.counterexample_lem_all_left_extreme_strict` (`N = 1`, $p_y = (1/2, 1/2)$, `z ≡ 0`, `p^T_{11} = 0`) give genuine non-degenerate merged `ColliderSCM 1` pairs where both sides equal `0`.
- **Repair (`MaxOperatorDelta.lean`)**: Weak inequalities and exact strictness biconditionals ($p^T_{11} < 1$ and $0 < p^T_{11}$, respectively) are proved in `pT00_le_pT11_sub_phiSum_of_all_ge_gt` and `pT11_le_pT00_sub_thetaSum_of_all_le_gt`, along with their symmetric $q_x < 1 - q_x$ counterparts `pT11_sub_phiSum_of_all_ge_lt` and `pT00_sub_thetaSum_of_all_le_lt`.

### 5. Appendix Remark 29 on the $Y = 0$ Max Term in $\Delta$

- **Source location**: Remark 29 following Lemma 28 (`Appendix/appendix_main.tex:506-508`, `arXiv:2310.08406v1`).
- **Discrepancy**: Remark 29 asserts that Lemma 28 implies $\max\{0, \mathbb{P}(Z = 1 \mid X = 1, Y = 0) - \mathbb{P}(Z = 1 \mid X = 0, Y = 0)\}$ can be either zero or non-zero over the range of the free parameters. This does not hold universally over compatible parameter sets because: (i) Lemma 28 gives only non-strict inequalities (at $p^E_{10} \in \{0, 1\}$ or $p_{y_0} = 0$, the threshold forces the term to vanish or stay constant), and (ii) even when all cell probabilities lie strictly in $(0, 1)$, the individual free-parameter bounds (`FreeParamIndivBounds`) can keep $\sum_{n=1}^N p_{y_n} w_n$ strictly below or strictly above $p^T_{11} - p^E_{10} p_{y_0}$ across every compatible distribution.
- **Counterexample (`ErrataCounterexamples.lean`)**: `Papers.arxiv_2310_08406.counterexample_appendix_remark29` constructs two non-degenerate merged `ColliderSCM 1` pairs ($p_x = p_{y_0} = p_{y_1} = 1/2$, all conditional cell probabilities strictly in $(0, 1)$): in the first ($z(0, \cdot) = (1/10, 1/50)$, $z(1, \cdot) = (4/5, 1/50)$), every compatible $z'$ satisfies $0 < \max(0, z'(1, 0) - z'(0, 0))$; in the second ($z(0, \cdot) = (4/5, 49/50)$, $z(1, \cdot) = (1/10, 49/50)$), every compatible $z'$ satisfies $\max(0, z'(1, 0) - z'(0, 0)) = 0$.
- **Repair (`DeltaCompatibility.lean`, `MaxOperatorDelta.lean`)**: `exists_compatible_delta_y0_eq_zero_iff` and `exists_compatible_delta_y0_pos_iff` establish exact necessary-and-sufficient conditions for attaining $0$ and strictly positive values over `IsCompatibleCond`, while `delta_y0_bounds_remark` records Lemma 28's interval containment used downstream by `exists_compatible_delta_all_nonneg_iff`.

### 6. Appendix Remark 32 on the $Y = i$ Max Terms in $\Delta$

- **Source location**: Remark 32 following Lemmas 30 and 31 (`Appendix/appendix_main.tex:544-546`, `arXiv:2310.08406v1`).
- **Discrepancy**: Remark 32 asserts that Lemmas 30 and 31 imply $\max\{0, \mathbb{P}(Z = 1 \mid X = 1, Y = i) - \mathbb{P}(Z = 1 \mid X = 0, Y = i)\}$ ($i \in \{1, \dots, N\}$) can be either zero or non-zero over the range of the free parameters. As with Remark 29, this fails universally over `IsCompatibleCond`: (i) at boundary marginals $p^E_{1i} \in \{0, 1\}$, `z(1, i) - z(0, i)` cannot change sign, and (ii) even when all cell probabilities lie strictly in $(0, 1)$, the weighted-sum constraints `FreeParamSumBounds` can force $z'(1, i) > p^E_{1i}$ everywhere or $z'(1, i) < p^E_{1i}$ everywhere.
- **Counterexample (`ErrataCounterexamples.lean`)**: `Papers.arxiv_2310_08406.counterexample_appendix_remark32` constructs two non-degenerate merged `ColliderSCM 1` pairs ($p_x = p_{y_0} = p_{y_1} = 1/2$, all conditional cell probabilities strictly in $(0, 1)$): in the first ($z(0, \cdot) = (4/5, 5/8)$, $z(1, \cdot) = (9/10, 7/8)$), every compatible $z'$ satisfies $0 < \max(0, z'(1, 1) - z'(0, 1))$; in the second ($z(0, \cdot) = (1/5, 3/8)$, $z(1, \cdot) = (1/10, 1/8)$), every compatible $z'$ satisfies $\max(0, z'(1, 1) - z'(0, 1)) = 0$.
- **Repair (`DeltaCompatibility.lean`, `MaxOperatorDelta.lean`)**: `exists_compatible_delta_succ_eq_zero_iff` and `exists_compatible_delta_succ_pos_iff` establish exact necessary-and-sufficient conditions for attaining $0$ and strictly positive values at any index `n : Fin N` over `IsCompatibleCond`, while `delta_succ_indivBounds` records Lemma 31's individual feasibility containment.

### 7. Minor Non-Breaking Notation and Diagram Slips in Compiled Source and Figures

- Theorem 3 (`sections/borrowing-information.tex:130`): the display for $\Theta_{i, \delta_X}$ prints $p'_{1i}$ in place of $p^E_{1i}$.
- Lemma 10 (`Appendix/appendix_main.tex:235`), Lemma 12 (line 276), Lemma 23 (line 391), and line 407: isolated instances of $p^E_{11}$ denote the general indexed quantity $p^E_{1i}$ (formalized for all $i$).
- Lemma 30 (`Appendix/appendix_main.tex:515`): $Y = 1$ stands for general $Y = i$ (formalized for all $n : \mathrm{Fin}\, N$).
- Proposition $P(m, n)$ covariate RREF matrix (`Appendix/appendix_main.tex:3103`): the final entry of $A_{i,n}$ prints $p_x - \delta^i_X$ instead of $p_x + \delta^i_X$ (written consistently as $p_x + \delta^i_X$ in lines 3099–3102, 3142–3147, and 3274).
- `tikz_figures/confounded-trident.tex:45` (and ancillary `confounded-trident.pdf`): `\edge [color=\xzcol, thick] {X}{C};` reverses the edge to $X \to C$, whereas the compiled Figure 4(b) `tri2.pdf` and section prose (`sections/merging-observational-experimental.tex:13,17,37`) specify $C \to X$ ("where $X$ is confounded by $C$"; formalized faithfully as `confoundedTridentGraph` in `CausalGraphs.lean`).
