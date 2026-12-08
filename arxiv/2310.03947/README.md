# Formalization of Qinian Jin, *On growth error bound conditions with an application to heavy ball method* (`arXiv:2310.03947v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of every mathematical definition, lemma,
proposition, theorem, corollary, and analytical model in Qinian Jin, *"On growth error bound
conditions with an application to heavy ball method"* (`arXiv:2310.03947v2`, compiled source
`main2024.tex`).

## Scope

- **Coverage**: All mathematical definitions, lemmas, propositions, theorems, and corollaries across
  Sections 1–4 of `main2024.tex` are formalized, together with non-degenerate intended-domain
  witnesses in each section. In Example 4.5 (lines 1190–1232), the consistent linear least-squares
  tomography objective, its global quadratic growth property without requiring strong convexity or a
  trivial kernel, and the global linear convergence of the adaptive heavy ball method are proved
  formally; the empirical runtime figures (Figure 1, lines 1218–1231, whose external `.png`
  image files are not included in the arXiv source archive) are numerical illustrations rather than
  mathematical theorems.
- **Note**: Section 1 (`main2024.tex`, lines 157–167, Eqs. (1.2)–(1.4)) states the convex
  growth-error-bound to Kurdyka–Łojasiewicz implication with the unscaled profile $\varphi$ rather
  than $c^{-1}\varphi$; both an explicit counterexample and the sharp $c^{-1}\varphi$ repair are
  formalized in `Papers/arxiv_2310_03947/ConvexKL.lean` and documented in `## Formalization Notes`.

## Module Map

All declarations live inside `namespace Papers.arxiv_2310_03947` and are re-exported by
[`Papers/arxiv_2310_03947/`](Papers/arxiv_2310_03947/):

- [`DesingularizingKL.lean`](Papers/arxiv_2310_03947/DesingularizingKL.lean) (Sections 1–2a, Eqs. (1.1), (1.2), and (2.2)):
  desingularizing functions $\mathcal{K}(0, \eta)$ (`IsDesingularizingFun`)
  for $\eta \in (0, \infty]$, growth error bound (`SatisfiesGrowthErrorBoundAt`), quadratic growth
  (`SatisfiesQuadraticGrowthAt`), convex Kurdyka–Łojasiewicz (`SatisfiesConvexKLAt`), and
  proximal step-length telescoping bounds.
- [`ConvexKL.lean`](Papers/arxiv_2310_03947/ConvexKL.lean) (Section 1 & Section 2a, Theorem 2.1,
  Corollary 2.2, Remark 2.3): convex forward implication from growth error
  bounds to `KL` inequalities (`satisfiesConvexKLAt_inv_smul_of_growthErrorBound`) and unscaled
  counterexample (`not_satisfiesConvexKLAt_unscaled_example`), proximal-point proof that convex `KL`
  implies growth error bounds (`infDist_argminSet_le_two_mul_of_convex_kl`), Moreau envelope `KL`
  and growth error bound transfer (`satisfiesConvexKLAt_moreauEnvelope_lojasiewiczProfile`,
  `exists_infDist_le_mul_moreauEnvelope_rpow`), and Hilbert-space witnesses.
- [`NonconvexKL.lean`](Papers/arxiv_2310_03947/NonconvexKL.lean) (Section 2b & Section 3 bridge, Eq. (2.9), Theorem 2.4,
  Eq. (2.20) → Eq. (2.19), Eq. (3.1) → Eq. (3.2)): smooth
  perturbation rule for Hilbert Fréchet subdifferentials, nonconvex proximal existence/descent/subgradient
  bounds (Eqs. (2.12), (2.13), and (2.15)), nonconvex Fréchet and limiting `KL` to
  growth error bound theorem on Hilbert spaces (`SatisfiesFrechetKLAt.exists_pos_le_growthErrorBound`,
  `SatisfiesLimitingKLAt.exists_pos_le_growthErrorBound`), Levenberg–Marquardt local Hölder error
  bound (`exists_holder_error_bound_of_lojasiewicz_gradient_ineq`), and nonconvex double-well witness.
- [`DefinableMonotonicity.lean`](Papers/arxiv_2310_03947/DefinableMonotonicity.lean) (Section 3, Lemma 3.3,
  Proposition 3.4): definable and semialgebraic extended-real functions on
  `EuclideanSpace ℝ (Fin n)`, the $C^l$ Monotonicity Lemma for all $l \in \mathbb{N}$
  (`exists_strictMono_partition_Ioo_contDiffOn`), and the generalized Łojasiewicz inequality on
  compact definable sets (`exists_desingularizing_le_of_compact_definable`).
- [`DefinableErrorBound.lean`](Papers/arxiv_2310_03947/DefinableErrorBound.lean) (Section 3, Theorem 3.5,
  Corollary 3.6): definability of Euclidean distance (`isDefinableFun_infDist_euclidean`),
  local growth error bounds for proper lower semicontinuous definable functions
  (`exists_definable_growthErrorBound`), local Hölder growth error bounds for semialgebraic functions
  (`exists_holder_growthErrorBound_of_semialgebraic`), and a semialgebraic witness.
- [`AdaptiveHeavyBall.lean`](Papers/arxiv_2310_03947/AdaptiveHeavyBall.lean) (Section 4, Algorithm 1,
  Lemmas 4.1–4.3, Theorem 4.4 / Eqs. (4.12)–(4.14),
  Example 4.5): adaptive heavy ball iterates and surrogate updates, inductive surrogate dominance
  (`ahbGamma_le_ahbGammaTilde`), strict Fejér-type suboptimality decrease (`norm_ahbIter_succ_sub_sq_le`),
  Polyak's scalar sequence rate lemma (`exists_le_mul_one_add_rpow_of_sub_rpow`), global iterate
  convergence and linear ($\alpha = 2$) / sublinear ($\alpha > 2$) convergence rates under Hölder
  growth error bounds (`exists_isMinOn_tendsto_and_rates_ahbIter`), and linear least-squares and
  capped-quartic witnesses.

## Formalization Notes

Compiled source: `main2024.tex` (`arXiv:2310.03947v2`, Qinian Jin,
*On growth error bound conditions with an application to heavy ball method*).

### 1. Rescaling factor $c^{-1}$ in the convex growth-error-bound to Kurdyka–Łojasiewicz implication (Section 1, lines 157–167, Eqs. (1.2)–(1.4))

- **Compiled statement**: In Section 1's summary of Bolte, Nguyen, Peypouquet, and Suter (2017),
  for a proper, lower semicontinuous, convex function $f : X \to (-\infty, \infty]$ on a Hilbert
  space $X$ with $\bar x \in S := \arg\min_{x \in X} f(x)$, if $f$ satisfies the growth error bound
  condition
  $$d(x, S) \le \varphi(f(x) - f(\bar x)) \quad \forall x \in B_r(\bar x) \cap \{f < f(\bar x) + \eta\}$$
  for some $\varphi \in \mathcal{K}(0, \eta)$ and there exists $c > 0$ such that
  $$s \varphi'(s) \ge c \varphi(s) \quad \forall s \in (0, \eta),$$
  then $f$ is stated to satisfy the Kurdyka–Łojasiewicz inequality with the **same** unscaled
  desingularizing function $\varphi$:
  $$\varphi'(f(x) - f(\bar x))\, d(0, \partial f(x)) \ge 1 \quad \forall x \in B_r(\bar x) \cap \{f(\bar x) < f < f(\bar x) + \eta\}.$$
- **Counterexample**: Under all standing and local hypotheses of the statement, the unscaled
  inequality fails whenever $0 < c < 1$. Take $X = \mathbb{R}$, $f(x) = 4|x|$, $\bar x = 0 \in S = \{0\}$,
  $r = 4$, $\eta = \infty$, and $\varphi(s) = \sqrt{s} \in \mathcal{K}(0, \infty)$. Then:
  1. $s \varphi'(s) = \frac{1}{2}\sqrt{s} = \frac{1}{2}\varphi(s)$ for all $s \in (0, \infty)$, so
     the elasticity condition holds with $c = 1/2 > 0$.
  2. For every $x \in B_4(0) = (-4, 4)$, $|x| < 4$, hence
     $d(x, S) = |x| \le 2\sqrt{|x|} = \sqrt{4|x|} = \varphi(f(x) - f(0))$.
  3. At $x = 3 \in B_4(0) \cap \{f(0) < f < \infty\}$, $\partial f(3) = \{4\}$, $d(0, \partial f(3)) = 4$,
     and
     $$\varphi'(f(3) - f(0))\, d(0, \partial f(3)) = \frac{1}{2\sqrt{12}} \cdot 4 = \frac{1}{\sqrt{3}} < 1.$$
  This counterexample is formalized and verified in
  `Papers.arxiv_2310_03947.not_satisfiesConvexKLAt_unscaled_example`
  (`Papers/arxiv_2310_03947/ConvexKL.lean`).
- **Formalization**: The inequality holds with the rescaled desingularizing function
  $\tilde\varphi := c^{-1}\varphi \in \mathcal{K}(0, \eta)$, i.e.,
  $$c^{-1}\varphi'(f(x) - f(\bar x))\, d(0, \partial f(x)) \ge 1 \quad \forall x \in B_r(\bar x) \cap \{f(\bar x) < f < f(\bar x) + \eta\},$$
  matching Bolte, Nguyen, Peypouquet, and Suter (*Math. Program.* 165 (2017), Theorem 5(ii)) and
  the $C/\alpha$ scaling used in Eq. (2.7) of the proof of Corollary 2.2. This adjusted formulation is proved in
  `Papers.arxiv_2310_03947.satisfiesConvexKLAt_inv_smul_of_growthErrorBound`
  (`Papers/arxiv_2310_03947/ConvexKL.lean`).

## Source & Attribution

- **Title**: *On growth error bound conditions with an application to heavy ball method*
- **Author(s)**: Qinian Jin
- **Copyright**: Copyright © 2023 Qinian Jin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.03947 (`arXiv:2310.03947v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
