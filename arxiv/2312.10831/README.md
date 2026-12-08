# Steady-State Dirichlet Approximation of the Wright–Fisher Model

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Anton Braverman and Han L. Gan, *Steady-state Dirichlet
approximation of the Wright-Fisher model using the prelimit generator comparison approach of
Stein's method* (`arXiv:2312.10831v1`, `Prelimit_WF.tex`).

## Scope

- Every compiled definition, lemma, proposition, theorem, and corollary in
  `Prelimit_WF.tex` (`arXiv:2312.10831v1`) is formalized and proved
  in `namespace Papers.arxiv_2312_10831` with no unproved gaps.
- Four localized discrepancies in intermediate statements of the compiled source (`arXiv:2312.10831v1`)
  are formally witnessed by standard-Lean-axioms counterexamples and amended in
  `## Formalization Notes`; all downstream arguments and the main theorem
  (Theorem 1.1, eq. (1.6)) hold under the standing transition-probability condition
  $\sum_{m=1}^K \beta_m / (2N) \le 1$ from eq. (1.1) under standard Lean axioms.
- Canonical shared carriers are used throughout: `TauCeti.Probability.multinomialMeasure`,
  `TauCeti.Probability.dirichletMeasure`, `ProbabilityTheory.betaMeasure`,
  `ProbabilityTheory.binomial`, `ProbabilityTheory.HasLaw`, and
  `ProbabilityTheory.Kernel.IsUnichain` (`PaperLib.Probability.MarkovChain.Unichain`).

## Formalization Notes

This section records four localized discrepancies identified in the compiled LaTeX source
`Prelimit_WF.tex` (`arXiv:2312.10831v1`: Anton Braverman and
Han L. Gan, *Steady-state Dirichlet approximation of the Wright-Fisher model using the prelimit
generator comparison approach of Stein's method*). Each discrepancy is local and repairable; every
entry below has a formalized counterexample under standard Lean axioms together with the sharp
amended statement used to prove all downstream results and Theorem 1.1.

---

### 1. Lemma B.4: Sign and coefficient in third raw multinomial moment

- **Source location**: `Prelimit_WF.tex:1427` (`arXiv:2312.10831v1`).
- **Printed statement**: For $X \sim \mathrm{Multinomial}(N, (p_1, \ldots, p_K))$, the lemma states
  $$\mathbb{E}[X_i^3] = N(N-1)(N-2) p_i^3 + 3 N(N-1) p_i^2 - 2 N p_i.$$
- **Discrepancy and repair**: Since $X_i \sim \mathrm{Binomial}(N, p_i)$, its third raw moment is
  $$\mathbb{E}[X_i^3] = N(N-1)(N-2) p_i^3 + 3 N(N-1) p_i^2 + N p_i$$
  (as follows from $x^3 = x(x-1)(x-2) + 3x(x-1) + x$). The final term should be $+ N p_i$ rather
  than $- 2 N p_i$.
- **Formal counterexample**: `Papers.arxiv_2312_10831.multinomial_cube_moment_ne_paper_formula`
  (in `MultinomialMoments.lean`), witnessed at $N = 1000$ on the three-category simplex
  `errataWitnessSimplex` with weights $(1/2000, 1/2000, 1998/2000)$.
- **Formal repair**: `Papers.arxiv_2312_10831.integral_cube_eval_multinomialMeasure` (in
  `MultinomialMoments.lean`). Downstream third-moment bounds (Lemma B.1) and Theorem 1.1
  are unaffected.

---

### 2. Lemma 2.2: Sign of the discrete Stein equation

- **Source location**: `Prelimit_WF.tex:555-564` (`arXiv:2312.10831v1`).
- **Printed statement**: With the discrete generator defined at L551 as
  $\mathcal{G}_{\bm{U}} f(\bm{u}) = \mathbb{E}[f(\bm{U}(1)) \mid \bm{U}(0) = \bm{u}] - f(\bm{u})$
  and the Stein solution defined at L558 (eq. (2.5)) as
  $$f_h(\bm{u}) = \sum_{t=0}^\infty \bigl(\mathbb{E}[h(\bm{U}(t)) \mid \bm{U}(0) = \bm{u}] - \mathbb{E}[h(\bm{U})]\bigr),$$
  the lemma states $\mathcal{G}_{\bm{U}} f_h(\bm{u}) = h(\bm{u}) - \mathbb{E}[h(\bm{U})]$.
- **Discrepancy and repair**: By telescoping,
  $$\mathcal{G}_{\bm{U}} f_h(\bm{u}) = \sum_{t=1}^\infty (\mathbb{E}_{\bm{u}}[h(\bm{U}(t))] - \mathbb{E}[h(\bm{U})]) - \sum_{t=0}^\infty (\mathbb{E}_{\bm{u}}[h(\bm{U}(t))] - \mathbb{E}[h(\bm{U})]) = \mathbb{E}[h(\bm{U})] - h(\bm{u}),$$
  which is the negative of the printed right-hand side (equivalently, $-f_h$ solves
  $\mathcal{G}_{\bm{U}}(-f_h)(\bm{u}) = h(\bm{u}) - \mathbb{E}[h(\bm{U})]$). Note that in the
  proof of Theorem 1.1 (L670–671), the paper itself writes
  $A(\mathbb{E} h(\bm{U}) - h)(\bm{x}) = A(\mathcal{G}_{\bm{U}}(A f_h))(\bm{x})$, which uses the
  corrected sign.
- **Formal counterexample**: `Papers.arxiv_2312_10831.steinSol_sign_errata_counterexample`
  (in `SteinFactors.lean`), witnessed at $K = 2$, $N = 1$, $p = (1/4, 1/4)$, $h(x) = x_0 \in
  \mathcal{M}_4$, and $u = (1) \in \nabla^2$, where $\mathcal{G}_{\bm{U}} f_h(u) = -1/2 \ne 1/2 =
  h(u) - \mathbb{E}[h(\bm{U})]$.
- **Formal repair**: `Papers.arxiv_2312_10831.wfGenerator_steinSol` and
  `Papers.arxiv_2312_10831.wfGenerator_neg_steinSol` (in `SteinFactors.lean`). Downstream bounds
  and Theorem 1.1 are unaffected.

---

### 3. Theorem A.1: Convex-hull stencil localization for general convex sets

- **Source location**: `Prelimit_WF.tex:714-743` (`arXiv:2312.10831v1`).
- **Printed statement**: Given an arbitrary convex set $K \subset \mathbb{R}^d$ and
  $K_4 = \{\bm{x} \in K \cap \delta\mathbb{Z}^d : \delta(k(\bm{x}) + \bm{i}) \in K \cap \delta\mathbb{Z}^d \text{ for all } 0 \le \bm{i} \le 4\bm{e}\}$,
  the theorem asserts that for any $f$ defined on $K \cap \delta\mathbb{Z}^d$, the interpolant
  $A f(\bm{x})$ is well-defined on $\mathrm{Conv}(K_4)$ using only values of $f$ on
  $K \cap \delta\mathbb{Z}^d$.
- **Discrepancy and repair**: For $d \ge 2$, taking coordinatewise floors does not preserve convex
  combinations when $K$ is not closed under downward floor projections: a point
  $\bm{x} \in \mathrm{Conv}(K_4)$ can have $\delta k(\bm{x}) \notin K$. The localization holds
  whenever the domain $D$ satisfies the stencil-closure condition
  $\forall \bm{x} \in D,\ \forall 0 \le \bm{i} \le 4\bm{e},\ \delta(k(\bm{x}) + \bm{i}) \in K \cap \delta\mathbb{Z}^d$,
  which holds on the trimmed simplex $\bar{\nabla}^K_N$ used in the paper (and in fact for
  $0 \le \bm{i} \le 10\bm{e}$, proved in `gridPoint_add_mem_wfSimplexGrid_of_mem_closedTrimmedSimplex`).
- **Formal counterexample**: `Papers.arxiv_2312_10831.interpolant_convexHull_errata_counterexample`
  (in `InterpolatorStencil.lean`), with $d = 2$, $\delta = 1$,
  $K = \{(x_0, x_1) : x_0 \ge 0,\ x_1 \ge 0,\ x_0 + x_1 \ge 1\}$ (convex): both $(0, 1)$ and
  $(1, 0)$ lie in $K_4$, their midpoint $(1/2, 1/2)$ lies in $\mathrm{Conv}(K_4)$, yet
  $k(1/2, 1/2) = (0, 0) \notin K$, and two functions agreeing on $K \cap \mathbb{Z}^2$ have
  distinct interpolants at $(1/2, 1/2)$.
- **Formal repair**: Stencil-closed localization theorems in `InterpolatorStencil.lean` and
  `GeneratorTaylor.lean`. All downstream applications on $\bar{\nabla}^K_N$ and Theorem 1.1 are
  unaffected.

---

### 4. Lemma B.2: Missing $\partial_j$ on the left-hand side of the second display

- **Source location**: `Prelimit_WF.tex:1161` (`arXiv:2312.10831v1`).
- **Printed statement**: The second equation of Lemma B.2 prints
  $$A(a_{ij}\,\partial_i A f_h)(\bm{x}) = a_{ij}(\bm{x})\,\partial_i \partial_j A f_h(\bm{x}) + \tilde{\epsilon}_{ij}(\bm{x}),$$
  with $|\tilde{\epsilon}_{ij}(\bm{x})| \le C(K)(\Sigma^2 + \delta)(\delta^{-1} B_3(f_h) + \delta^{-2} B_4(f_h))$
  (eq. (B.4), L1167).
- **Discrepancy and repair**: The left-hand side omits $\partial_j$; the intended left-hand side
  from eq. (B.2) (L1140) and the proof of eq. (B.4) (L1282) is
  $A(a_{ij}\,\partial_i\partial_j A f_h)(\bm{x})$. With the literal printed left-hand side, no
  $K$-dependent constant $C(K)$ exists even under all standing hypotheses ($K \ge 2$,
  $N > 100 K^2$, $\bm{\beta} > 0$, $\Sigma \le 1$, $h \in \mathcal{M}_4$,
  $\bm{x} \in \bar{\nabla}^K_N$).
- **Formal counterexample**:
  `Papers.arxiv_2312_10831.agxingredients_literal_eq2_errata_counterexample` (in
  `GeneratorProdBounds.lean`), witnessed at $K = 2$, $N = 500$, $\bm{\beta} = (1, 1)$,
  $h(\bm{u}) = u_0 \in \mathcal{M}_4$, $i = j = 0$, and $\bm{x} = (5/1000) \in \bar{\nabla}^2_{500}$,
  where $B_3(f_h) = B_4(f_h) = 0$ and $\partial_0^2 A f_h(\bm{x}) = 0$, while
  $A(a_{00}\partial_0 A f_h)(\bm{x}) = 500\, a_{00}(\bm{x}) > 0$.
- **Formal repair**: `Papers.arxiv_2312_10831.exists_abs_interpOp_wfDiffPoly_partDeriv_sub_le`
  (in `GeneratorProdBounds.lean`) and `Papers.arxiv_2312_10831.lemma_agxingredients` (in
  `GeneratorExpansion.lean`). Lemma 2.3 and Theorem 1.1 are unaffected.

## Source & Attribution

- **Title**: *Steady-state Dirichlet approximation of the Wright-Fisher model using the prelimit generator comparison approach of Stein's method*
- **Author(s)**: Anton Braverman, Han L. Gan
- **Copyright**: Copyright © 2023 Anton Braverman, Han L. Gan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.10831 (`arXiv:2312.10831v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2312_10831/` | Public umbrella exporting all submodules |
| `Defs.lean` | Multi-index partial derivatives (eq. (1.4)), scaled lattice $\delta\mathbb{Z}^d$, forward differences $\Delta^{\bm{a}}$ |
| `SimplexDefs.lean` | Simplices $\nabla^K$, $\bar{\nabla}^K$, trimmed domains $\nabla^K_N$, $\bar{\nabla}^K_N$ (eq. (2.7)), seminorms $B_i$ (eq. (2.1)), test classes $\mathcal{M}_j$ (eq. (1.5)), $\mathcal{M}_{\mathrm{disc},j}(c)$, $\mathcal{D}^d$ (eq. (A.7)), metrics `smoothDist`/`smoothMetric` |
| `MultinomialMoments.lean` | Multinomial moments up to 4th order (Lemma B.4) and Note 1 witness |
| `Interpolator.lean` | Degree-7 Hermite spline interpolator $A$, weight bounds (Corollary A.2), $C^3$ and a.e. $C^\infty$ regularity |
| `InterpolatorDerivs.lean` | Derivative-to-difference bounds (eq. (A.3)) up to order 4 |
| `InterpolatorStencil.lean` | Subset localization (Theorem A.1), Note 3 witness, modified forward-difference representation (Lemma A.8) |
| `InterpolatorApprox.lean` | Box-Lipschitz regularity (Lemma A.3) and product rule (Lemma A.4) |
| `InterpolatorError.lean` | Derivative approximation (Lemma A.7), interpolation error (Proposition A.5), degree-$\le 3$ polynomial reproduction (Corollary A.6), metric reduction (Lemma 2.5) |
| `DirichletStein.lean` | Dirichlet simplex law, diffusion generator (eq. (1.9)), Stein characterization (Lemma 1.2), Beta boundary tail (eq. (2.9)) |
| `WrightFisherChain.lean` | Discrete Wright–Fisher Markov chain (eq. (1.1)), unique stationary law, generator $\mathcal{G}_{\bm{U}}$, moment bounds (Lemma B.1), binomial tail (Lemma B.3) |
| `SteinFactors.lean` | Genealogical coupling, discrete Stein equation (Lemma 2.2), Note 2 witness, Stein factor bounds (Lemma 2.4), $B_1$ sup-norm bound |
| `GeneratorTaylor.lean` | Stencil localization (eq. (B.1)), third-order Taylor expansion (eq. (B.2)), third-moment bound (eq. (B.5)), sharp binomial tail bound |
| `GeneratorProdBounds.lean` | Drift/diffusion product-error bounds (eqs. (B.3)–(B.4)) and Note 4 witness |
| `GeneratorRemainder.lean` | Fourth-order remainder bound (eq. (B.6)), exponential decay bound, drift–diffusion mismatch (eq. (B.7)) |
| `GeneratorExpansion.lean` | Combined four-part lemma (Lemma B.2) and generator comparison (Lemma 2.3) |
| `MainTheorem.lean` | Auxiliary boundary-growth lemma (Lemma 2.6), main approximation theorem (Theorem 1.1 / eq. (1.6)), and non-vacuity witness |

## Paper-to-Lean Correspondence

| Paper Item (`Prelimit_WF.tex`) | Lean Declaration (`Papers.arxiv_2312_10831.*`) |
| --- | --- |
| Theorem 1.1 (eq. (1.6), L449–455) | `theorem_main`, `theorem_main_metric`, `theorem_main_nonvacuity` |
| Lemma 1.2 (L483–489) | `hasLaw_dirichletSimplexLaw_iff`, `integral_dirichletGenerator_eq_zero`, `eq_dirichletSimplexLaw_of_forall_integral_dirichletGenerator_eq_zero` |
| Definition 2.1 (L548–553) | `wfGenerator` |
| Lemma 2.2 (eq. (2.5), L555–564) | `steinSol`, `wfGenerator_steinSol`, `wfGenerator_neg_steinSol`, `steinSol_sign_errata_counterexample` |
| Lemma 2.3 (L618–628) | `exists_abs_interpOp_wfGenerator_sub_dirichletGenerator_le` |
| Lemma 2.4 (L630–635) | `wfDiffSeminorm_steinSol_le`, `wfDiffSeminorm_steinSol_le_four` |
| Lemma 2.5 (eq. (2.8), L639–645) | `exists_smoothDist_le_discreteSmoothClass`, `exists_smoothMetric_le_discreteSmoothClass` |
| Lemma 2.6 (L647–653) | `lemma_secondterm` |
| Theorem A.1 (L714–743) | `interpOp`, `contDiff_three_interpOp`, `exists_bound_multiPartDeriv_interpOp`, `interpolant_convexHull_errata_counterexample` |
| Corollary A.2 (L746–752) | `abs_interpWeight_le` |
| Lemma A.3 (L758–764) | `multiPartDeriv_interpOp_mem_boxLipschitzClass` |
| Lemma A.4 (L766–773) | `exists_interpOp_mul_error_bound`, `exists_interpOp_mul_error_sSup`, `exists_interpOp_mul_decomp` |
| Proposition A.5 (L775–782) | `exists_interpOp_sub_self_le`, `exists_interpOp_sub_self_sSup`, `exists_interpOp_sub_self_le_of_contDiff` |
| Corollary A.6 (L784–787) | `interpOp_mvPolynomial_eq` |
| Lemma A.7 (L940–950) | `exists_multiPartDeriv_interpOp_sub_le`, `exists_multiPartDeriv_interpOp_sub_sSup`, `exists_multiPartDeriv_interpOp_decomp` |
| Lemma A.8 (L972–978) | `multiPartDeriv_interpOp_gridPoint`, `multiPartDeriv_interpOp_gridFloor` |
| Lemma B.1 (L1144–1154) | `wfStepMean_eq_wfDriftPoly`, `wfStepCov_eq_wfDiffPoly`, `exists_abs_wfStepThird_le`, `wfStepFourthAbs_le` |
| Lemma B.2 (eqs. (B.3)–(B.6), L1156–1174) | `lemma_agxingredients`, `exists_abs_interpOp_wfDriftPoly_partDeriv_sub_le`, `exists_abs_interpOp_wfDiffPoly_partDeriv_sub_le`, `exists_abs_interpOp_wfStepThird_partDeriv_le`, `exists_abs_interpOp_wfTaylorRem_le`, `agxingredients_literal_eq2_errata_counterexample` |
| Lemma B.3 (L1228–1234) | `wfStepLaw_last_le_div_prob_le`, `wfStepLaw_last_le_div_prob_le_of_pos` |
| Lemma B.4 (L1418–1429) | `integral_cube_eval_multinomialMeasure`, `multinomial_cube_moment_ne_paper_formula` (and all joint moments in `MultinomialMoments.lean`) |
