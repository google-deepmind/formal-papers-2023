# On the Extreme Value Behavior of $\vartheta$-Expansions (`arXiv:2309.12654v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Gabriela Ileana Sebe, Dan Lascu, and Bilel Selmi, *"On the Extreme Value Behavior of $\vartheta$-Expansions"* (`arXiv:2309.12654v2`), establishing the Borel--Bernstein zero--one law, exponential $\psi$-mixing of partial quotients via the $\theta$-Ruelle transfer operator, the Fréchet limit law with uniform convergence rate for partial maxima $L_N(x) = \max_{1 \le n \le N} a_n(x)$, and iterated logarithm laws for $\theta$-expansions ($\theta = m^{-1/2}$, $m \in \mathbb{N}_+$).

## Formalization Notes

The following three mathematical discrepancies were identified while formalizing the compiled source preprint (`arXiv:2309.12654v2`, Gabriela Ileana Sebe, Dan Lascu, and Bilel Selmi, *"On the Extreme Value Behavior of $\vartheta$-Expansions"*).

### 1. Infinite-Expansion Locus $\Omega = (0, \theta) \setminus \mathbb{Q}$ (`main.tex`, Section 1, line 126)

- **Source statement**: In Section 1 (line 126), the preprint defines $\Omega := (0, \theta) \setminus \mathbb{Q}$ and states that every $x \in \Omega$ has an infinite $\theta$-expansion with $a_n(x) \ge m$ for all $n \in \mathbb{N}_+$.
- **Note**: When $\theta = m^{-1/2}$ is irrational (every integer $m \ge 2$ that is not a perfect square), rational multiples $x = q\theta \in (0, \theta)$ with $q \in \mathbb{Q} \cap (0, 1)$ are irrational real numbers and therefore belong to $\Omega = (0, \theta) \setminus \mathbb{Q}$. However, under the $\theta$-Gauss map $T_\theta(x) = \frac{1}{x} - \theta \lfloor \frac{1}{x\theta} \rfloor$, any rational multiple of $\theta$ has $x/\theta \in \mathbb{Q}$ and terminates after finitely many iterations ($T_\theta^k(x) = 0$).
- **Formal counterexample**: In [`Papers/arxiv-2309.12654/Basic.lean`](Papers/arxiv_2309_12654/Basic.lean), `Papers.arxiv_2309_12654.ThetaExpansion.erratum_irrational_finite_theta_expansion` proves that for $m = 2$ ($\theta_2 = 1/\sqrt{2}$), the point $x = \theta_2 / 3$ satisfies $x \in (0, \theta_2) \setminus \mathbb{Q} = \mathrm{paperIrrationalSet}\,2$ while $T_{\theta_2}(x) = 0$ (and `erratum_irrational_finite_theta_expansion_three` provides the companion point $2\theta_2 / 3 \in \Omega$ with $a_1(2\theta_2 / 3) = 3$ and $T_{\theta_2}(2\theta_2 / 3) = 0$).
- **Formalized statement**: The exact locus of points in $(0, \theta_m)$ having an infinite $\theta$-expansion is
  $$\Omega_\theta := \{x \in (0, \theta_m) \mid \mathrm{Irrational}\,(x / \theta_m)\}$$
  (`thetaIrrationalSet m`), which is characterized in `thetaIrrationalSet_iff_forall_ne_zero` by $T_{\theta_m}^n(x) \ne 0$ for all $n \in \mathbb{N}$. Because $\Omega$ and $\Omega_\theta$ differ by at most countably many points, both have measure $1$ under $\lambda_\theta$ and $\gamma_\theta$ (`thetaLebesgueMeasure_thetaIrrationalSet_eq_one`, `thetaGaussMeasure_thetaIrrationalSet_eq_one`, `thetaLebesgueMeasure_paperIrrationalSet_eq_one`, `thetaGaussMeasure_paperIrrationalSet_eq_one`), and all almost-everywhere results are stated on both $\Omega_\theta$ and $\Omega$.

### 2. Jacobian Factor $\theta^2 = 1/m$ in Measure Equivalence (`main.tex`, Section 5, line 874)

- **Source statement**: In the proof of Theorem 5.2 (Section 5, line 874), the preprint states that for every Borel set $A \in \mathcal{B}_{[0, \theta]}$,
  $$\frac{\lambda_\theta(A)}{(1 + \theta^2)\log(1 + \theta^2)} \le \gamma_\theta(A) \le \frac{\lambda_\theta(A)}{\log(1 + \theta^2)}.$$
- **Note**: Because $\lambda_\theta$ is normalized Lebesgue measure on $[0, \theta]$ ($\mathrm{d}\lambda_\theta = \mathrm{d}x / \theta$) while $\mathrm{d}\gamma_\theta = \frac{\theta\,\mathrm{d}x}{(1 + \theta x)\log(1 + \theta^2)}$, changing variables gives
  $$\frac{\mathrm{d}\gamma_\theta}{\mathrm{d}\lambda_\theta}(x) = \frac{\theta^2}{(1 + \theta x)\log(1 + \theta^2)} = \frac{1}{m(1 + \theta x)\log(1 + \theta^2)}.$$
  Omitting the factor $\theta^2 = 1/m$ makes the stated lower bound too large by a factor of $m$ whenever $m \ge 2$. In particular, for $m = 2$ ($\theta^2 = 1/2$) and $A = [0, \theta_2]$, $\lambda_2(A) = \gamma_2(A) = 1$, whereas $\frac{\lambda_2(A)}{(1 + \theta_2^2)\log(1 + \theta_2^2)} = \frac{2}{3\log(3/2)} \approx 1.644 > 1 = \gamma_2(A)$.
- **Formal counterexample**: In [`Papers/arxiv-2309.12654/Basic.lean`](Papers/arxiv_2309_12654/Basic.lean), `Papers.arxiv_2309_12654.ThetaExpansion.erratum_equivalence_bound_counterexample` proves
  $$\gamma_2([0, \theta_2]) < \frac{\lambda_2([0, \theta_2])}{(1 + \theta_2^2)\log(1 + \theta_2^2)}.$$
- **Formalized statement**: Including the factor $m = \theta^{-2}$ yields the sharp two-sided bounds
  $$\frac{\lambda_\theta(A)}{m(1 + \theta^2)\log(1 + \theta^2)} \le \gamma_\theta(A) \le \frac{\lambda_\theta(A)}{m\log(1 + \theta^2)}$$
  for all $1 \le m$ and $A \subseteq \mathbb{R}$, proved in `thetaLebesgueMeasure_div_le_thetaGaussMeasure` and `thetaGaussMeasure_le_thetaLebesgueMeasure_div` in [`Papers/arxiv-2309.12654/Basic.lean`](Papers/arxiv_2309_12654/Basic.lean), which establish mutual absolute continuity of $\lambda_\theta$ and $\gamma_\theta$.

### 3. Divergence Hypothesis in Philipp's Quantitative Borel--Cantelli Lemma (`main.tex`, Section 5, lines 845--862)

- **Source statement**: In Section 5 (Lemma 5.1, lines 845--862), the preprint states that for any sequence $\{E_n\}_{n \ge 1}$ of measurable sets in a probability space $(X, \mathcal{X}, \mu)$ satisfying $\mu(E_n \cap E_\ell) \le \mu(E_n)\mu(E_\ell) + \mu(E_n)c_{n-\ell}$ ($n > \ell$) with $\sum_{k \ge 1} c_k < \infty$ ($c_k \ge 0$), and for any $\varepsilon > 0$,
  $$A(N, x) = \varphi(N) + \mathcal{O}\left(\varphi^{1/2}(N)\log^{3/2+\varepsilon}\varphi(N)\right) \quad \mu\text{-a.s.},$$
  where $\varphi(N) := \sum_{n \le N} \mu(E_n)$, without assuming $\sum_{n \ge 1} \mu(E_n) = \infty$ (and subsequently invokes Lemma 5.1 on line 916 in the convergent case $\sum_k \gamma_\theta(F_k) < \infty$).
- **Note**: Philipp's (1967) theorem requires $\varphi(N) \to \infty$ as $N \to \infty$ (i.e., $\sum_{n \ge 1} \mu(E_n) = \infty$). When $\sum_{n \ge 1} \mu(E_n) < \infty$, $\varphi(N)$ can equal $1$ (or $0$) for all $N \ge N_0$, causing $\log \varphi(N) = 0$ and forcing the right-hand side $\varphi^{1/2}(N)\log^{3/2+\varepsilon}\varphi(N)$ to vanish identically even when $A(N, x) - \varphi(N)$ is nonzero on a set of positive measure.
- **Formal counterexample**: In [`Papers/arxiv-2309.12654/IteratedLogarithm.lean`](Papers/arxiv_2309_12654/IteratedLogarithm.lean), `Papers.arxiv_2309_12654.ThetaExpansion.erratum_lemma5_1_convergent_counterexample` constructs $E_1 = [0, 1/2]$, $E_2 = [1/4, 3/4]$, $E_n = \emptyset$ ($n \ge 3$), and $c_k \equiv 0$ on $([0, 1], \lambda|_{[0, 1]})$, which satisfy all hypotheses of Lemma 5.1 and give $\varphi(N) = 1$ for all $N \ge 2$, while $|A(N, x) - \varphi(N)| = 1$ on $[1/4, 1/2] \cup (3/4, 1]$ (measure $1/2 > 0$), giving a counterexample to the unshifted $\mathcal{O}$-bound almost surely for every $\varepsilon > 0$.
- **Formalized statement**: Under the divergence assumption $\sum_{n \ge 1} \mu(E_n) = \infty$, the literal asymptotic holds (`ae_isBigO_sum_Icc_sub_of_philipp_divergent` and `ae_forall_pos_isBigO_sum_Icc_sub_of_philipp_divergent` in [`Papers/arxiv-2309.12654/IteratedLogarithm.lean`](Papers/arxiv_2309_12654/IteratedLogarithm.lean)). Without assuming divergence, shifting the logarithm and adding $1$ yields the unconditional asymptotic
  $$A(N, x) = \varphi(N) + \mathcal{O}\left(\varphi^{1/2}(N)\log^{3/2+\varepsilon}(\varphi(N) + 2) + 1\right) \quad \mu\text{-a.s.}$$
  (`ae_isBigO_sum_Icc_sub_add_one_of_philipp`), which implies both the infinitely-often consequence in the divergent case (`ae_frequently_mem_of_philipp`) and the finitely-often consequence in the convergent case (`ae_eventually_notMem_of_philipp_summable`).

## Source & Attribution

- **Title**: *On the Extreme Value Behavior of $\vartheta$-Expansions*
- **Author(s)**: Gabriela Ileana Sebe, Dan Lascu, Bilel Selmi
- **Copyright**: Copyright © 2023–2025 Gabriela Ileana Sebe, Dan Lascu, Bilel Selmi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.12654 (`arXiv:2309.12654v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

All compiled mathematical definitions, lemmas, theorems, and corollaries of `main.tex` (Sections 1–5) are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Canonical carriers & shared prerequisites**: Built directly on `Mathlib` measures, Borel $\sigma$-algebras, `Asymptotics.IsBigO`, and `Filter.liminf`/`Filter.limsup`, together with `PaperLib.Algebra.GeneralisedGaussKuzmin` (generalized Gauss maps, invariant measures, and ergodicity), `PaperLib.Probability.BorelCantelli.Philipp` (Philipp's quantitative Borel--Cantelli law via Gál--Koksma dyadic chaining, corresponding to Lemma 5.1), `PaperLib.Probability.CentralLimitTheorem.PsiMixingBlocking` ($\psi$-mixing processes), and `PaperLib.Probability.Distributions.PoissonFactorialLimit`.
- **Namespace**: Every declaration in `Papers/arxiv-2309.12654/` resides inside `Papers.arxiv_2309_12654.ThetaExpansion` and is exported through [`Papers/arxiv_2309_12654/`](Papers/arxiv_2309_12654/).
- **Formalization notes**: Three minor mathematical discrepancies in the compiled preprint (Section 1 line 126 on the infinite-expansion locus $\Omega$, Section 5 lines 845–862 on the divergence hypothesis in Philipp's quantitative Borel--Cantelli lemma, and Section 5 line 874 on the Jacobian factor $\theta^2 = 1/m$ in the equivalence bounds between $\gamma_\theta$ and $\lambda_\theta$) are documented with formal counterexamples and amended statements in `## Formalization Notes`.

## Section-to-Module Map

| Source section & items (`main.tex`) | Lean module | Main formalized results |
|:--- |:--- |:--- |
| Section 1 (`(1.1)`–`(1.3)`), Section 5 (measure equivalence) | [`Basic.lean`](Papers/arxiv_2309_12654/Basic.lean) | Parameter `thetaParam` ($\theta_m = m^{-1/2}$), $\theta$-Gauss map `thetaMap` ($T_\theta$), digits `thetaDigit` ($a_n$), partial maxima `thetaMaxDigit` ($L_N$), window maxima `thetaMaxWindowDigit` ($L(M,N,x)$), measures `thetaLebesgueMeasure` ($\lambda_\theta$) and `thetaGaussMeasure` ($\gamma_\theta$), invariance under $T_\theta$, infinite-expansion domain `thetaIrrationalSet`, two-sided equivalence bounds, and formalization notes counterexamples |
| Section 1 (`(1.4)`–`(1.10)`, admissibility, ergodicity) | [`Convergents.lean`](Papers/arxiv_2309_12654/Convergents.lean) | Inverse branches `thetaBranch`, finite/infinite evaluations `thetaFinEval` / `thetaInfEval`, admissibility `(i)`–`(ii)`, strong mixing and ergodicity of $T_\theta$, strict stationarity of $(a_n)$, convergent recurrences `thetaNum` / `thetaDen`, Cassini identity `(1.6)`, Möbius tail identity `(1.7)`, approximation bounds `(1.8)`–`(1.9)`, and convergence on $\Omega_\theta$ |
| Section 2 (`(2.01)`–`(2.4)`, Lemmas 2.1–2.2) | [`Cylinders.lean`](Papers/arxiv_2309_12654/Cylinders.lean) | Fundamental cylinders `thetaCylinder` / `thetaDigitCylinder`, interval representations `(2.01)`–`(2.1)`, disjointness and countable partitions, exact $\lambda_\theta$-measure `(2.2)` and bounds `(2.3)`–`(2.4)`, cylinder-union bounds (`lema2.1`), and Borel--Cantelli (`lema2.2`) |
| Section 3 (Theorem 3.1 `th.B-B`, Corollary 3.2 `cor.3.2`) | [`BorelBernstein.lean`](Papers/arxiv_2309_12654/BorelBernstein.lean) | Borel--Bernstein zero--one law for $\theta$-expansions (`thetaLebesgueMeasure_thetaBorelBernsteinSet_eq_zero_or_one`, `iff` forms under $\lambda_\theta$ and $\gamma_\theta$) and sharp logarithmic growth dichotomy `theta_borelBernstein_log_cor` |
| Section 4 (Definition 4.1 `def.4.1`, Lemma 4.2 `lema4.2`, Lemma 4.2a `lema4.2a` setup) | [`RuelleBase.lean`](Papers/arxiv_2309_12654/RuelleBase.lean) | Past/future digit $\sigma$-algebras `thetaPastSigma` / `thetaFutureSigma`, $\psi$-mixing interface `IsPaperPsiMixing`, stationary tail probability `thetaDigitTailProb` (`lema4.2`), contraction constant `thetaRuelleRate` ($q_\theta < 1$), and $\theta$-Ruelle transfer operator `thetaRuelleOp` |
| Section 4 (Lemma 4.2a `lema4.2a`, `(4.001)`–`(4.02)`) | [`RuelleOperator.lean`](Papers/arxiv_2309_12654/RuelleOperator.lean) | Full-sum transfer-weight tail bound `tsum_thetaTransferWeight_div_sq_le`, Abel summation derivative estimate, and $C^2[0,\theta]$ derivative contraction `thetaRuelle_contraction` |
| Section 4 (Lemma 4.3 `lema4.3`, `(4.1)`) | [`PsiMixing.lean`](Papers/arxiv_2309_12654/PsiMixing.lean) | Cylinder conditional distribution `thetaCylCondCDF0`, uniform derivative bound, exponential convergence of conditional densities, and exponential $\psi$-mixing `thetaGaussMeasure_real_thetaPast_inter_thetaFuture_sub_le` / `isPsiMixing_thetaDigit` |
| Section 4 (Blocking & Bonferroni infrastructure) | [`ExtremeValueBase.lean`](Papers/arxiv_2309_12654/ExtremeValueBase.lean) | Uniform mixing rate `thetaPsiRateMax` across all $m \ge 1$, separated-index and single-block Bonferroni bounds, separated block-product mixing, and block partitions |
| Section 4 (Theorem 4.4 `Th.4.4` `(4.2)`, Theorem 4.5 `Th.4.5` `(4.11)`) | [`ExtremeValue.lean`](Papers/arxiv_2309_12654/ExtremeValue.lean) | Uniform Fréchet convergence rate `thetaGaussMeasure_real_thetaMaxDigit_lt_sub_exp_le` (`Th.4.5`) and Fréchet limit distribution `thetaGaussMeasure_real_thetaMaxDigit_lt_tendsto` (`Th.4.4`) |
| Section 5 (Lemma 5.1 `lema5.1`, Theorem 5.2 `th.5.2`) | [`IteratedLogarithm.lean`](Papers/arxiv_2309_12654/IteratedLogarithm.lean) | Quantitative Borel--Cantelli application (`PaperLib.Probability.BorelCantelli.Philipp`), convergent-case counterexample and amended bound, and almost-sure $\liminf$ iterated logarithm law (`th.5.2`) |
| Section 5 (Theorem 5.3 `th.5.3`, Corollary 5.4 `cor.5.4`) | [`LimsupDichotomy.lean`](Papers/arxiv_2309_12654/LimsupDichotomy.lean) | Zero--one exceedance law for partial maxima (`th.5.3`) and zero--infinity $\limsup$ dichotomy (`cor.5.4`) via Abel--Dini slow multipliers |
