# Formalization of *Qin's Algorithm, Continued Fractions and 2-dimensional Lattices* (`arXiv:2310.09103v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Qin's Algorithm, Continued Fractions and 2-dimensional Lattices*
- **Author(s)**: Han Wu, Guangwu Xu
- **Copyright**: Copyright © 2023 Han Wu, Guangwu Xu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.09103 (`arXiv:2310.09103v3`); arXiv math.NT (2026)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

This directory formalizes all mathematical definitions, properties, remarks, lemmas, propositions,
theorems, and the worked example of `QinAlgoirthmAndConsequences.tex`
(`arXiv:2310.09103v3`) in Lean 4 inside `namespace Papers.arxiv_2310_09103`.

All declarations are proved unconditionally under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with no external axioms or unproven assumptions, including
Remark 3 (penultimate and final denominators of `[0; q_1, ..., q_N, q_{N+1}]`) and Zou's
shortest-vector location theorem together with its unconditional corollary
that a shortest vector always occurs directly as a row of an s-state. Four minor boundary
discrepancies identified in the source text (strictness of the first-step denominator and AM-GM
bounds in Remark 2, non-strict bounds and the omitted $j = 0$ intermediate term in Lemma 4.1, and
the vanishing inner-product boundary case in Section 4) are documented in
[Formalization Notes](#formalization-notes) together with formal counterexamples and sharp repairs;
all main theorems (Theorems 3.1, 4.1, 4.2, and Zou's theorem, Propositions 4.1 and 4.2, and the
$\Lambda(38887, 41130)$ example) hold without modification.

The Fatou–Khinchin–Lang characterization of intermediate continued-fraction approximations used in
Lemma 4.1 and Theorem 4.2 is established as a reusable library module in
`PaperLib.NumberTheory.DiophantineApproximation.BestApproximation.Intermediate` (under standard
Lean axioms).

## Module Structure

- [`Papers/arxiv_2310_09103/`](Papers/arxiv_2310_09103/): umbrella module re-exporting all
  seven paper modules.
- [`Algorithm.lean`](Papers/arxiv_2310_09103/Algorithm.lean): Section 2.1 and Properties 1–4 of Section 2.2 — least
  positive residue division (`leastPosQuot`, `leastPosRem`, `leastPosDiv_spec`,
  `existsUnique_leastPosRem`), Qin's algorithm (`qinInit`, `qinStep`, `qinState`, `qinSteps`,
  `qinQuot`, `qinInverse`), termination in an even number of steps (`qinSteps_even`,
  `qinState_final_x12`), modular inverse properties (`qinInverse_pos`, `qinInverse_mul_modEq`),
  s-states and recursion (`qinSState`, `qinSState_step_eq`), Qin's invariant (`det_qinSState`,
  `qinInvariant`), and the final duality transformation (`duality_mul_qinSState_final`).
- [`AlgorithmEuclidean.lean`](Papers/arxiv_2310_09103/AlgorithmEuclidean.lean): Section 2.1 Euclidean division comparison
  (`euclidPair`, `euclidRem`, `euclidQuot`, `euclidSteps`, `qinQuot_eq_euclidQuot`) and Property 5
  column monotonicity (`qinState_step_relations`, `qinState_monotone_pair`, `qinState_mono_le`).
- [`ContinuedFractions.lean`](Papers/arxiv_2310_09103/ContinuedFractions.lean): Section 3 — extended quotients and
  convergents (`qinExtQuot`, `qinConvNum`, `qinConvDen`, `qinConvergent`, `qinConvMatrix`),
  Theorem 3.1 (`qinSState_eq_convMatrix_mul_init`, `qinSState_eq_int_errorMatrix`,
  `qinSState_eq_rat_errorMatrix`), Remark 1 (`qinConvMatrix_eq_stepProd`, `det_qinConvMatrix`,
  `qinConv_det_identity`), Remark 2 (`qinConvergent_lt_lambda_lt_of_odd`,
  `qinConvergent_even_strictMono`, `qinConvergent_odd_strictAnti`, `qinConvergent_abs_err_add_eq`,
  `qinConvergent_inv_mul_le_inv_sq`, `qinConvergent_inv_mul_lt_inv_sq`,
  `not_inv_mul_lt_inv_sq_two_three`, `qinConvergent_inv_mul_le_half_inv_sq_add`,
  `qinConvergent_inv_mul_lt_half_inv_sq_add`, `not_inv_mul_lt_half_inv_sq_add_two_three`,
  `qinConvergent_abs_err_lt_inv_sq`, `qinConvergent_abs_err_lt_half_inv_sq_or`), Remark 3
  (`qinExtConvNum`, `qinExtConvDen`, `qinExtConvergent`, `qinConv_remark3`, `qinGCF`,
  `qinGCF_convs_eq_qinExtConvergent`, `qinGCF_convs_final`), and the exact bridge to Mathlib's
  `GenContFract.of` and `Real.convergent` (`realConvergent_eq_qinConvergent_of_le`,
  `realConvergent_eq_qinConv_of_le`, `realConvergent_terminatedAt_euclidSteps_succ`).
- [`Lattice.lean`](Papers/arxiv_2310_09103/Lattice.lean): Section 4 — the lattice $\Lambda(a, m)$ (`qinLattice`,
  `isZLattice_qinLattice`), Theorem 4.1 (`qinInitBasis`, `qinSStateBasis`, `covolume_qinLattice`),
  the duality basis remark (`qinDualBasis`), shortest vectors via `EuclideanLattice.shortestVector`
  (`IsShortestVector`, `exists_isShortestVector`), and Proposition 4.1
  (`isShortestVector_initial_of_sq_lt`, `isShortestVector_dual_of_sq_lt`).
- [`ShortestVector.lean`](Papers/arxiv_2310_09103/ShortestVector.lean): Section 4 — Lemma 4.1 sharp criteria and
  counterexamples (`legendre_div_eq_convergent`, `not_lem_lang_part1_le_counterexample`,
  `fatou_khinchin_lang_div`, `not_lem_lang_part2_le_counterexample`,
  `not_lem_lang_part2_one_le_index_counterexample`) and Theorem 4.2
  (`exists_sState_shortestVector`).
- [`InnerProduct.lean`](Papers/arxiv_2310_09103/InnerProduct.lean): Section 4 — inner products $\mathcal{I}_k$
  (`qinInner`, `inner_sStateVec_eq_qinInner`), Proposition 4.2 (`qinInner_step_int`,
  `qinInner_step_real`, `qinInner_lt_succ`, `qinInner_strictMono`), final inner-product positivity
  (`qinInner_final_pos_of_not_shortest`), sharp sign-change analysis and counterexample
  (`exists_qinInner_sign_change_and_min_abs`, `exists_qinInner_strict_sign_change_and_min_abs`,
  `not_strict_sign_change_two_five`), and the worked example $\Lambda(38887, 41130)$
  (`example_qinSteps`, `example_sStates_and_inner`, `example_shortestVector`,
  `example_secondShortestVector`).
- [`ZouTheorem.lean`](Papers/arxiv_2310_09103/ZouTheorem.lean): Section 4 — elimination of sum/difference candidates
  (`exists_sState_row_shortestVector`), norm monotonicity away from the sign change
  (`norm_sq_sStateVec_le_of_inner_nonpos`, `norm_sq_sStateVec_le_of_inner_pos`), Zou's theorem
  (`\label{thm:zou}`, `zou_shortestVector_of_strict_sign_change`) and its sharp non-strict form
  (`exists_shortestVector_row_of_sign_change`), unique sign-change location
  (`existsUnique_qinInner_sign_change`, `existsUnique_qinInner_sign_change_and_shortestVector`),
  and non-vacuity witnesses (`example_zou_38887_41130`, `example_two_five_sharp_sign_change`).

## Formalization Notes

This section records statement discrepancies found in the compiled LaTeX source
`QinAlgoirthmAndConsequences.tex` of Han Wu and Guangwu Xu,
*Qin's Algorithm, Continued Fractions and 2-dimensional Lattices* (`arXiv:2310.09103v3`). Every
entry below is verified against the paper's standing hypotheses ($1 < a < m$, $\gcd(a, m) = 1$, or
$\lambda \in \mathbb{R}$, $u \in \mathbb{Z}$, $v \in \mathbb{N}_{\ge 1}$), accompanied by a formal
counterexample and a proved sharp repair under standard Lean axioms.

### 1. Strict Denominator and AM-GM Inequalities in Remark 2, Item 2 (Section 3)

- **Source location**: `QinAlgoirthmAndConsequences.tex`, Section 3, Remark 2, item 2 (lines 875–877 and line 895).
- **Compiled statements**:
  $$
  \left|\frac{\alpha_{k-1}}{\beta_{k-1}} - \lambda\right|
  + \left|\frac{\alpha_k}{\beta_k} - \lambda\right|
  = \frac{1}{\beta_{k-1}\beta_k} < \frac{1}{\beta_{k-1}^2},
  \qquad
  \frac{1}{2\beta_{k-1}^2} + \frac{1}{2\beta_k^2} > \frac{1}{\beta_{k-1}\beta_k}.
  $$
- **Discrepancy**: When $k = 1$ and $m < 2a$, the first quotient is $q_1 = 1$, so
  $\beta_0 = \beta_1 = 1$, giving equality
  $\frac{1}{\beta_0\beta_1} = \frac{1}{\beta_0^2} = \frac{1}{2\beta_0^2} + \frac{1}{2\beta_1^2} = 1$;
  both strict inequalities fail at $k = 1$.
- **Formal counterexamples**: `Papers.arxiv_2310_09103.not_inv_mul_lt_inv_sq_two_three` and
  `Papers.arxiv_2310_09103.not_inv_mul_lt_half_inv_sq_add_two_three` in
  `Papers/arxiv_2310_09103/ContinuedFractions.lean` at $(a, m) = (2, 3)$ and $k = 1$.
- **Sharp repair**: Both non-strict bounds hold for all $1 \le k \le N$
  (`qinConvergent_inv_mul_le_inv_sq`, `qinConvergent_inv_mul_le_half_inv_sq_add`), and strict
  inequalities hold whenever $k \ge 2$ or $2a < m$ (`qinConvergent_inv_mul_lt_inv_sq`,
  `qinConvergent_inv_mul_lt_half_inv_sq_add`). Both subsequent strict approximation conclusions
  ($|\alpha_{k-1}/\beta_{k-1} - \lambda| < 1/\beta_{k-1}^2$ and the $1/(2\beta^2)$ bound for at
  least one of $k - 1, k$) remain true unconditionally for all $1 \le k \le N$
  (`qinConvergent_abs_err_lt_inv_sq`, `qinConvergent_abs_err_lt_half_inv_sq_or`).

### 2. Non-Strict Threshold in Lemma 4.1, Part 1 (Legendre's Criterion)

- **Source location**: `QinAlgoirthmAndConsequences.tex`, Section 4, Lemma 4.1, item 1 (lines 1095–1103).
- **Compiled statement**: If $u, v \in \mathbb{Z}$ satisfy
  $|\lambda - u/v| \le \frac{1}{2v^2}$, then $u/v = \alpha_j/\beta_j$ for some convergent index
  $j$.
- **Discrepancy**: Equality $|\lambda - u/v| = \frac{1}{2v^2}$ does not force $u/v$ to be a
  regular continued-fraction convergent. For $\lambda = 1/2$, $u = 1$, $v = 1$, we have
  $|1/2 - 1/1| = 1/2 = 1/(2 \cdot 1^2)$, whereas the regular continued-fraction convergents of
  $1/2 = [0; 2]$ are $0/1$ and $1/2$.
- **Formal counterexample**: `Papers.arxiv_2310_09103.not_lem_lang_part1_le_counterexample` in
  `Papers/arxiv_2310_09103/ShortestVector.lean` (via `Real.not_legendre_le_half_witness` in
  `PaperLib.NumberTheory.DiophantineApproximation.BestApproximation.Intermediate`).
- **Sharp repair**: Under strict inequality $|\lambda - u/v| < \frac{1}{2v^2}$ (for $v \ge 1$),
  $u/v$ is indeed a regular continued-fraction convergent (`legendre_div_eq_convergent`). This
  strict bound is what the proof of Theorem 4.2 actually supplies.

### 3. Non-Strict Threshold and Omitted $j = 0$ Case in Lemma 4.1, Part 2 (Fatou–Khinchin–Lang)

- **Source location**: `QinAlgoirthmAndConsequences.tex`, Section 4, Lemma 4.1, item 2 (lines 1105–1120).
- **Compiled statement**: If $u, v \in \mathbb{Z}$ satisfy $|\lambda - u/v| \le \frac{1}{v^2}$,
  then $u/v = \alpha_j/\beta_j$ or $u/v = (\alpha_j \pm \alpha_{j-1})/(\beta_j \pm \beta_{j-1})$
  for some $j$.
- **Discrepancies**:
  1. The non-strict threshold $\le 1/v^2$ fails at $\lambda = 1/4$, $u = 1$, $v = 2$:
     $|1/4 - 1/2| = 1/4 = 1/2^2$, yet $1/2$ is neither a convergent of $1/4 = [0; 4]$ nor an
     adjacent intermediate fraction $(\alpha_j \pm \alpha_{j-1})/(\beta_j \pm \beta_{j-1})$ for
     any $j$ (including the $(-1)$-st pair $(\alpha_{-1}, \beta_{-1}) = (1, 0)$).
  2. Even under strict inequality $< 1/v^2$, restricting the intermediate-fraction indices to
     $j \ge 1$ omits the $j = 0$ extreme intermediate term $(\lfloor \lambda \rfloor + 1)/1 =
     (\alpha_0 + 1)/\beta_0$: at $\lambda = 1/3$, $u = 1$, $v = 1$, we have
     $|1/3 - 1/1| = 2/3 < 1/1^2$, yet $1/1$ is neither a convergent of $1/3 = [0; 3]$ nor
     $(\alpha_j \pm \alpha_{j-1})/(\beta_j \pm \beta_{j-1})$ for any $j \ge 1$.
- **Formal counterexamples**: `Papers.arxiv_2310_09103.not_lem_lang_part2_le_counterexample` and
  `Papers.arxiv_2310_09103.not_lem_lang_part2_one_le_index_counterexample` in
  `Papers/arxiv_2310_09103/ShortestVector.lean` (via `Real.not_fatou_khinchin_lang_le_witness` and
  `Real.not_fatou_khinchin_lang_one_le_index_witness`).
- **Sharp repair**: Under strict inequality $|\lambda - u/v| < \frac{1}{v^2}$ (for $v \ge 1$) and
  including $(\lfloor \lambda \rfloor + 1)/1$, the Fatou–Khinchin–Lang classification holds in full
  generality (`fatou_khinchin_lang_div`,
  `Real.exists_convergent_or_intermediate_of_abs_sub_lt_inv_sq`). In Theorem 4.2, the $j = 0$ case
  corresponds directly to $\widehat{v_1}^{(0)} + \widehat{v_2}^{(0)} = (1, m - a)$, so Theorem 4.2
  remains unconditionally true (`exists_sState_shortestVector`).

### 4. Strict Sign-Change Claim for Inner Products $\mathcal{I}_k$ (Section 4)

- **Source location**: `QinAlgoirthmAndConsequences.tex`, Section 4, lines 1471–1474.
- **Compiled statement**: Because $\{\mathcal{I}_k\}$ is increasing with $\mathcal{I}_0 = -am < 0$
  and $\mathcal{I}_N > 0$ (when $(a^{-1}, -1)$ is not a shortest vector), there exists a unique
  $k_0$ such that $\mathcal{I}_{k_0} < 0 < \mathcal{I}_{k_0 + 1}$.
- **Discrepancy**: An intermediate inner product may vanish ($\mathcal{I}_k = 0$), so no pair of
  consecutive indices crosses strictly from negative to positive.
- **Formal counterexample**: `Papers.arxiv_2310_09103.not_strict_sign_change_two_five` in
  `Papers/arxiv_2310_09103/InnerProduct.lean` at $(a, m) = (2, 5)$, where $1 < 2 < 5$,
  $\gcd(2, 5) = 1$, $(a^{-1}, -1) = (3, -1)$ is not a shortest vector of $\Lambda(2, 5)$ (since
  $\|(3, -1)\|^2 = 10 > 5 = \|(1, -2)\|^2$), $N = 2$, and
  $(\mathcal{I}_0, \mathcal{I}_1, \mathcal{I}_2) = (-10, 0, 5)$.
- **Sharp repair**: Whenever $\mathcal{I}_N > 0$, there exists a unique $k_0 < N$ with
  $\mathcal{I}_{k_0} \le 0 < \mathcal{I}_{k_0 + 1}$ such that either $|\mathcal{I}_{k_0}|$ or
  $|\mathcal{I}_{k_0 + 1}|$ attains $\min_{0 \le k \le N} |\mathcal{I}_k|$
  (`exists_qinInner_sign_change_and_min_abs`, `existsUnique_qinInner_sign_change`), and at least
  one of the four row vectors of $\widehat{\mathcal{X}_{k_0}}$ and $\widehat{\mathcal{X}_{k_0 + 1}}$
  is a shortest vector of $\Lambda(a, m)$ (`exists_shortestVector_row_of_sign_change`,
  `existsUnique_qinInner_sign_change_and_shortestVector`). Strict inequality
  $\mathcal{I}_{k_0} < 0 < \mathcal{I}_{k_0 + 1}$ holds whenever $\mathcal{I}_k \ne 0$ for all
  $k \le N$ (`exists_qinInner_strict_sign_change_and_min_abs`), in which case Zou's theorem
  (`\label{thm:zou}`, `zou_shortestVector_of_strict_sign_change`) applies directly.
