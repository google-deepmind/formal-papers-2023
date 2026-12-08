# Generalized Bernoulli Numbers and Odd Riemann Zeta Values (`arXiv:2308.12521`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Yayun Wu, *"The generalized Bernoulli numbers and
its relation with the Riemann zeta function at odd-integer arguments"* (`arXiv:2308.12521`,
submitted 2023-08-23).

## Formalization Notes

Source: Yayun Wu, *"The generalized Bernoulli numbers and its relation with the Riemann zeta function at odd-integer arguments"*, `arXiv:2308.12521` ([https://arxiv.org/abs/2308.12521](https://arxiv.org/abs/2308.12521)), `Generalized_Bernoulli_numbers_and__Riemann_zeta_function.tex`.

Three mathematical discrepancies in the compiled preprint are formally documented and disproved under standard Lean axioms in [`ErrataCounterexamples.lean`](Papers/arxiv_2308_12521/ErrataCounterexamples.lean) and [`HyperbolicNullSequence.lean`](Papers/arxiv_2308_12521/HyperbolicNullSequence.lean).

### 1. Top-edge pointwise bound in Lemma 2.1 and Lemma 3.1 (repaired in proof)

- **Source location**: `Generalized_Bernoulli_numbers_and__Riemann_zeta_function.tex:109` (Lemma 2.1 proof: $\lvert f(z)\rvert = O(1 / (R_n e^{R_n}))$ for $z \in \Gamma_j^{(n)}$, $j = 2, 3, 4$) and `...:146` (Lemma 3.1 proof, Step 1: bounded by $C e^{-R_n} / R_n$ on $\Gamma_j^{(n)}$, $j = 2, 3, 4$), `arXiv:2308.12521`.
- **Note**: Along the horizontal top edge $\Gamma_3^{(n)}$ parametrized by $z = x + i R_n$ with $R_n = 2 n \pi$ and $x \in [-R_n, R_n]$, $2\pi$-periodicity of the complex exponential gives $\exp(x + i R_n) = e^x$. Thus $\lVert G_m(x + i R_n) / (x + i R_n) \rVert$ decays only like $1 / R_n$ at any fixed $x_0 \in [1, m + 1]$ where the numerator is nonzero (for instance $x_0 = 1$ when $m = 3$), rather than like $1 / (R_n e^{R_n})$.
- **Formal disproofs (standard Lean axioms)**:
  - `Papers.arxiv_2308_12521.erratum_topEdge_bound_false_three_at_one` ($m = 3$, $x = 1$);
  - `Papers.arxiv_2308_12521.erratum_topEdge_bound_false_three` ($m = 3$, $\Gamma_3^{(n)}$);
  - `Papers.arxiv_2308_12521.erratum_topEdge_bound_false_odd` (every odd $m \ge 3$ on $\Gamma_3^{(n)}$, using `exists_mem_Icc_logisticPoly_ne_zero`).
- **Formalization**: Along $\Gamma_3^{(n)}$ where $e^z = e^{\mathrm{Re}\,z}$, `OddZetaLimit.norm_partialFracKernel_le_of_exp_eq` establishes the valid exponential bound $\lVert G_m(x + i R_n)\rVert \le \bigl(\sum_{l=1}^m \lvert w^{\mathrm{std}}_l\rvert\bigr) e^{-\lvert x\rvert}$. Integrating $e^{-\lvert x\rvert}$ over $[-R_n, R_n]$ yields a top-edge integral bounded by $2 \bigl(\sum_{l=1}^m \lvert w^{\mathrm{std}}_l\rvert\bigr) / R_n \to 0$ as $n \to \infty$ (`IndentedContour.outerEdgesIntegral_norm_le`, `OddZetaLimit.tendsto_outerEdges_zero`), while the vertical edges $\Gamma_2^{(n)}, \Gamma_4^{(n)}$ satisfy the $O(e^{-R_n})$ bound (`OddZetaLimit.norm_partialFracKernel_le_of_one_le_abs_re`). Lemma 2.1 (`lemma_2_1`, `eq_4`), Lemma 3.1 (`lemma_3_1_wCoeff_eq`), and Corollary 3.1 (`corollary_3_1`) hold as stated.

### 2. Sum placed outside non-integrable improper integrals (repaired by grouping)

- **Source locations**: `Generalized_Bernoulli_numbers_and__Riemann_zeta_function.tex:130` (Eq. (5)), `...:296` (intermediate display above Eq. (23)), `...:301` (Eq. (23)), `...:328,334` (Theorem 4.1(1)--(2), which also prints $\mathrm{d}z$ in place of $\mathrm{d}u$), and `...:343` (Section 5 hyperbolic partial-fraction display), `arXiv:2308.12521`.
- **Note**:
  - In the real-line formulas (Eq. (5), line 296, and Theorem 4.1(1)--(2)), each individual term $u \mapsto w^{\mathrm{std}}_l / (u (e^u + 1)^l)$ ($l \ge 1$) has a non-integrable $1/u$ pole at $u = 0$ and fails Lebesgue integrability on $\mathbb{R}$. Under Bochner integration, each ungrouped integral defaults to $0$, so the literal finite sum of integrals vanishes identically and cannot equal $\zeta(m)$. Only when summed inside the integral does the relation $\sum_{l=1}^m w^{\mathrm{std}}_l / 2^l = 0$ (`LinearSystemLogistic.sum_wStd_div_two_pow_odd`) cancel the singularity at $u = 0$.
  - In the half-line formulas on $(0, \infty)$ (Eq. (23) and line 343), each $p = l - 1$ summand decays only like $1/u$ as $u \to \infty$ and fails Lebesgue integrability on $(0, \infty)$. For $m = 3$, the ungrouped Bochner double sum of Eq. (23) evaluates strictly below $\mathrm{Re}\,\zeta(3)$.
- **Formal disproofs (standard Lean axioms)**:
  - `Papers.arxiv_2308_12521.not_integrable_inv_mul_exp_add_one_pow`
  - `Papers.arxiv_2308_12521.erratum_ungrouped_real_integral_sum_eq_zero`
  - `Papers.arxiv_2308_12521.erratum_eq_five_bochner_ne_zeta_three`
  - `Papers.arxiv_2308_12521.erratum_display_296_bochner_ne_zeta`
  - `Papers.arxiv_2308_12521.erratum_thm_4_1_one_bochner_ne_zeta_five`
  - `Papers.arxiv_2308_12521.erratum_thm_4_1_two_bochner_ne_zeta_seven`
  - `Papers.arxiv_2308_12521.not_integrableOn_Ioi_eq23_top_term`
  - `Papers.arxiv_2308_12521.not_integrableOn_Ioi_eq25_top_term`
  - `Papers.arxiv_2308_12521.erratum_eq_23_bochner_three_lt_zeta_three`
  - `Papers.arxiv_2308_12521.erratum_eq_23_bochner_three_ne_zeta_three`
- **Formalization**: Grouping the finite sums inside a single Bochner integral yields globally integrable functions (`OddZetaLimit.integrable_realPartialFracIntegrand`, `OddZetaLimit.integrableOn_Ioi_eq23_integrand`) and proves the exact formulas `OddZetaLimit.repaired_eq_5`, `OddZetaLimit.odd_zeta_integral_eq_real`, `OddZetaLimit.odd_zeta_eq_integral_Ioi`, `OddZetaLimit.theorem_4_1_zeta_five`, `OddZetaLimit.theorem_4_1_zeta_seven`, and `HyperbolicReductionAndSpan.odd_zeta_eq_integral_Ioi_hyperbolic`. Moreover, after hyperbolic recombination and cancelling the $j = 1$ term via $\sum_{l=1}^m w^{\mathrm{std}}_l = 0$, every $j \ge 2$ term in Eq. (27)--(29) is individually integrable on $(0, \infty)$.

### 3. Non-implication in Theorem 5.2(1) (not valid as stated deduction; claim omitted)

- **Source location**: `Generalized_Bernoulli_numbers_and__Riemann_zeta_function.tex:405–411` (`Theorem 5.2`, Eq. (32)), `arXiv:2308.12521`.
- **Note**: Theorem 5.2(1) asserts that whenever $\tau_{n+1}^{(2n+1)} \ne 0$ for all $n \ge 1$ (which holds unconditionally by `HyperbolicSymmetry.tauCoeff_top_odd_ne_zero`, since $\tau_{n+1}^{(2n+1)} = (2^{2n+1} - 1)^{-1}$), Theorem 5.1 and Nesterenko's linear-independence criterion [9] imply
  $$\dim_{\mathbb{Q}} \left(\mathbb{Q}\frac{\zeta(3)}{\pi^2} + \mathbb{Q}\frac{\zeta(5)}{\pi^4} + \cdots + \mathbb{Q}\frac{\zeta(2n+1)}{\pi^{2n}} + \cdots\right) = \infty.$$
  This inference is invalid:
  1. Theorem 5.1 constructs rational coefficients $\theta_k \in \mathbb{Q}$ (`∑ k, θ_k z_k = I_n`) on expanding prefixes of length $n$ rather than integer linear forms on a fixed finite tuple with exponentially bounded coefficient growth;
  2. Nesterenko's criterion requires exponential smallness $\lvert L_m \rvert \sim \alpha^m$ ($0 < \alpha < 1$), whereas the remainder sequence $I_n = \int_0^1 u^{2n-1} / \mathrm{asech}(u)\,du$ satisfies the uniform polynomial lower bound $c / \sqrt{n} \le I_n$ for a constant $c > 0$ and all $n \ge 1$ (`HyperbolicNullSequence.exists_pos_sqrt_le_paperI`).
  Whether $\dim_{\mathbb{Q}} \mathrm{span}_{\mathbb{Q}}\{\zeta(2n+1)/\pi^{2n} : n \ge 1\} = \infty$ holds remains an open problem (acknowledged as unproved in Section 6, `...:418–419`).
- **Formal disproofs (standard Lean axioms)**:
  - `Papers.arxiv_2308_12521.theorem_5_2_one_counterexample` (and `counterexampleJ`, `counterexampleZSeq`, `finrank_span_counterexampleZSeq_eq_one` in [`ErrataCounterexamples.lean`](Papers/arxiv_2308_12521/ErrataCounterexamples.lean)): explicit sequences $J_k = 1 / k$ and $z_n = \sum_{j=2}^{n+1} \tau_j^{(2n+1)} J_{j-1}$ satisfying every structural property of Eq. (29) and Theorem 5.1 ($\tau_{n+1}^{(2n+1)} \ne 0$, $J_k > 0$, $J_k \to 0$, and rational linear forms $\sum_{k=1}^n \theta_k z_k = J_n$ for all $n \ge 1$), while $\dim_{\mathbb{Q}} \mathrm{span}_{\mathbb{Q}}\{z_n : n \ge 1\} = 1 \ne \infty$.
  - `Papers.arxiv_2308_12521.exists_pos_sqrt_le_paperI` in [`HyperbolicNullSequence.lean`](Papers/arxiv_2308_12521/HyperbolicNullSequence.lean): lower bound $c / \sqrt{n} \le I_n$ confirming non-exponential decay of the actual integrals $I_n$.
- **Scope impact**: Theorem 5.2(1) (`Eq. (32)`) is omitted. The sound results of Section 5 — Eq. (29) (`eq_29`, `eq_29_odd`), Theorem 5.1 (`theorem_5_1`, `theorem_5_1_sharp`), the $\mathbb{Q}$-span equality between $\{\zeta(2n+1)/\pi^{2n}\}$ and $\{I_n\}$ (`span_zeta_div_pi_pow_prefix_eq_span_paperI`, `span_zeta_div_pi_pow_eq_span_paperI`), Theorem 5.2(2) (`theorem_5_2_part2`, proved non-vacuously via `finrank_span_le_sub_one_of_top_eq_zero`, along with `not_exists_tauCoeff_top_odd_eq_zero`), and the valid conditional transfer of Nesterenko's criterion (`finrank_zeta_span_prefix_ge_of_nesterenko`, `not_finite_zeta_span_of_nesterenko`) — are all formally proved in [`HyperbolicReductionAndSpan.lean`](Papers/arxiv_2308_12521/HyperbolicReductionAndSpan.lean).

## Source & Attribution

- **Title**: *The generalized Bernoulli numbers and its relation with the Riemann zeta function at odd-integer arguments*
- **Author(s)**: Yayun Wu
- **Copyright**: Copyright © 2023 Yayun Wu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.12521 (`arXiv:2308.12521v1`); arXiv math.NT
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All valid definitions, intermediate lemmas, propositions, theorems, and corollaries from the
compiled LaTeX source (`Generalized_Bernoulli_numbers_and__Riemann_zeta_function.tex`,
Sections 2–5) are formalized in `namespace Papers.arxiv_2308_12521` and proved **under
standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero
additional axioms.

Three mathematical discrepancies in the source preprint are documented with formal counterexamples
in `## Formalization Notes` and [`ErrataCounterexamples.lean`](Papers/arxiv_2308_12521/ErrataCounterexamples.lean):

1. **Top-edge pointwise bound in Lemma 2.1 and Lemma 3.1 proofs**: the pointwise estimate
   $O(1 / (R_n e^{R_n}))$ fails on the horizontal top edge $\Gamma_3^{(n)}$ where
   $\exp(x + i R_n) = e^x$. Lemma 2.1 and Lemma 3.1 themselves hold as stated and are proved via
   the integrable bound $C_2 e^{-\lvert x \rvert}$ along $\Gamma_3^{(n)}$.
2. **Sums placed outside non-integrable improper integrals**: Eq. (5), the intermediate display
   above Eq. (23), Eq. (23), Eq. (25), and Theorem 4.1(1)–(2) write finite sums outside improper
   integrals whose individual terms fail Lebesgue integrability. Grouping each finite sum inside a
   single Bochner integral yields globally integrable functions and proves the exact formulas.
3. **Theorem 5.2(1) (`Eq. (32)`) omitted as an invalid deduction**: Theorem 5.2(1) claims
   $\dim_{\mathbb{Q}} \mathrm{span}_{\mathbb{Q}}\{\zeta(2n+1)/\pi^{2n} : n \ge 1\} = \infty$
   follows from Theorem 5.1 and Nesterenko's criterion when $\tau_{n+1}^{(2n+1)} \ne 0$. Because
   Theorem 5.1 produces rational forms on growing prefixes and $I_n$ decays only polynomially
   ($I_n \ge c / \sqrt{n}$, `exists_pos_sqrt_le_paperI`), this deduction does not hold
   (`theorem_5_2_one_counterexample`), and the infinite-dimensionality statement remains open (as
   noted in Section 6). The valid conditional prefix and infinite-dimensionality criteria via
   Nesterenko's theorem are proved in `finrank_zeta_span_prefix_ge_of_nesterenko` and
   `not_finite_zeta_span_of_nesterenko`, and Theorem 5.2(2) is proved in `theorem_5_2_part2`.

Section 1 contains introductory literature background (Euler's even-zeta formula with minor
typographical misprints in the source display and generating function, and integral formulas of
Srivastava–Choi, Silagadze, Cvijović–Klinowski, Lima, and D'Avanzo–Krylov); the paper's own
results begin in Section 2.

## Module Map

- **`Papers/arxiv_2308_12521/`**: top-level umbrella module exporting all ten submodules.
- **`Papers/arxiv_2308_12521/IndentedContour.lean`** (Section 2 Fig. 1, Lemmas 2.1 & 3.1):
  indented rectangular contour `indentedRectBoundary`, ambient domain `indentedDomain`,
  piecewise-$C^1$ regularity, null-homology and winding numbers, residue theorem, contour
  splitting, semicircle vanishing, and outer-edge norm bounds.
- **`Papers/arxiv_2308_12521/BernoulliCoefficients.lean`** (Sections 3.1–3.2, Section 4):
  Srivastava–Todorov formula for higher-order Bernoulli numbers
  (`higherOrderBernoulli_eq_srivastavaTodorov`), Stirling relation for `bCoeff`, and explicit
  evaluations of `dEval 1` through `dEval 7`.
- **`Papers/arxiv_2308_12521/LinearSystemLogistic.lean`** (Sections 2, 3.1–3.2, 4):
  standard factor `stdFactor`, upper-triangular matrix `coeffMatrix` with $\det = 1$, unique
  rational weights `wCoeff` / `wStd`, row-sum vanishing `sum_wStd_eq_zero`, logistic generating
  polynomials `logisticPoly`, and $u = 0$ singularity cancellation `sum_wStd_div_two_pow_odd`.
- **`Papers/arxiv_2308_12521/HyperbolicSymmetry.lean`** (Section 5, Eqs. (26), (28)):
  integer recurrence `qCoeff`, Laurent-polynomial symmetry identity
  `sum_T_eq_sum_qCoeff_mul_add_pow`, and combined weights `tauCoeff` with
  $\tau_{n+1}^{(2n+1)} = (2^{2n+1} - 1)^{-1} \ne 0$ (`tauCoeff_top_odd_ne_zero`).
- **`Papers/arxiv_2308_12521/OddZetaResidue.lean`** (Sections 2–3): residues of
  $(z (e^{\pm z} + 1)^l)^{-1}$ at $(2k + 1)\pi i$, Lemma 3.1 (`lemma_3_1_wCoeff_eq`,
  `lemma_3_1_existsUnique`), Corollary 3.1 (`corollary_3_1`), Eq. (22) (`eq_22_contour`), and
  Eqs. (2)–(3) of Lemma 2.1 (`lemma_2_1_eq_2`, `lemma_2_1_eq_3`).
- **`Papers/arxiv_2308_12521/OddZetaLimit.lean`** (Sections 2–4): contour limit as
  $\varepsilon \to 0^+$ and $n \to \infty$, integrability via `dslope`, odd-zeta integral
  representations (`odd_zeta_integral_eq_real`, `odd_zeta_eq_integral_Ioi`), Eq. (4) (`eq_4`),
  Lemma 2.1 (`lemma_2_1`), repaired Eq. (5) (`repaired_eq_5`), and Theorem 4.1(1)–(2)
  (`theorem_4_1_zeta_five`, `theorem_4_1_zeta_seven`).
- **`Papers/arxiv_2308_12521/ZetaThreeIntegrals.lean`** (Section 2, Corollary 2.1):
  `asech` and the integral transformation chain connecting the $\zeta(3)$ base integral to
  $\mathrm{sech}^2$-derivative, `asech`, logarithmic, Tonelli/Fubini double-integral, Beta/Gamma,
  and trigonometric sine representations.
- **`Papers/arxiv_2308_12521/HyperbolicNullSequence.lean`** (Section 5, Theorem 5.1):
  positivity, antitonicity, Beta–Gamma upper bound, $\lim_{n \to \infty} I_n = 0$
  (`tendsto_paperI_atTop`), and uniform lower bound $c / \sqrt{n} \le I_n$
  (`exists_pos_sqrt_le_paperI`).
- **`Papers/arxiv_2308_12521/HyperbolicReductionAndSpan.lean`** (Section 2 Corollary 2.1,
  Section 5 Eqs. (25)–(29), Theorems 5.1 & 5.2(2)): `corollary_2_1`, repaired Eq. (25), Eq. (27),
  Eq. (29), `theorem_5_1`, `span_zeta_div_pi_pow_eq_span_paperI`, `theorem_5_2_part2`, and
  conditional Nesterenko transfer (`finrank_zeta_span_prefix_ge_of_nesterenko`,
  `not_finite_zeta_span_of_nesterenko`).
- **`Papers/arxiv_2308_12521/ErrataCounterexamples.lean`** and **`## Formalization Notes`**:
  compiling counterexamples and formalization notes documentation.

### Canonical Upstream Modules Reused

- `PaperLib.NumberTheory.BernoulliPolynomial.HigherOrderBernoulli` (`higherOrderBernoulli`,
  `Polynomial.higherOrderBernoulli`)
- `PaperLib.Combinatorics.Enumerative.Stirling` (`Nat.signedStirlingFirst`,
  `Nat.sum_stirlingSecond_mul_signedStirlingFirst`)
- `PaperLib.NumberTheory.Harmonic.OddHarmonic` (`Harmonic.oddHarmonic`,
  `Harmonic.tendsto_oddHarmonic_natCast_atTop`, `Harmonic.tsum_one_div_two_mul_add_pow`)
- `PaperLib.Analysis.SpecialFunctions.Arcosh` (`Real.arcosh`, `Real.hasDerivAt_arcosh_inv`)
- `PaperLib.NumberTheory.NesterenkoCriterion.Basic` (`Real.nesterenko_finrank_span_ge_of_tendsto`)
- `TauCeti.Analysis.Contour.*` (piecewise-$C^1$ contours, winding numbers, residue theorem) and
  `TauCeti.Analysis.SpecialFunctions.Beta` (Beta integral evaluations)
