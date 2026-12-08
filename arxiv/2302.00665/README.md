# Necessary and sufficient conditions for posterior propriety for generalized linear mixed models

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) with standard axioms (`propext`, `Classical.choice`, `Quot.sound`) of the paper by Yalin Rao and Vivekananda Roy (`arXiv:2302.00665v2`).

## Source & Attribution

- **Title**: *Necessary and sufficient conditions for posterior propriety for generalized linear mixed models*
- **Author(s)**: Yalin Rao, Vivekananda Roy
- **Copyright**: Copyright © 2023 Yalin Rao, Vivekananda Roy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.00665 (`arXiv:2302.00665v2`); arXiv stat.ME (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Formalizes all main theorems, lemmas, corollaries, and worked examples of Sections 2–5 and the Appendix of `glmmpropriety_final.tex` (`arXiv:2302.00665v2`), including:
  - Sufficient conditions for posterior propriety under an improper uniform prior $\pi(\beta) \propto 1$ and proper gamma variance-component priors $\tau_j \sim \mathrm{Gamma}(a_j, b_j)$ ($a_j > p/2$, $b_j > 0$) for binomial, binary, and log-link Poisson GLMMs (Theorem 1, Corollary 1, Lemma 1);
  - Sufficient conditions under improper power priors ($b_j = 0$, $-q_j/2 < a_j < 0$) for binomial, binary, and log-link Poisson GLMMs (Theorem 2, Corollary 2, Lemma 2);
  - Necessary conditions for posterior propriety in binomial and binary GLMMs with $b_j \ge 0$ (Theorems 3–4 and Corollaries 3–4, with Theorem 4 / Corollary 4 generalized by dropping the superfluous full-column-rank hypothesis on $Z$) and full column rank necessity $\mathrm{rank}(X) = p$ for general exponential-family GLMMs with arbitrary proper random-effects covariance priors $\pi(\Psi)$ (Theorem 5);
  - Construction of the approximate independence Jeffreys' prior $\pi_J(\beta, \tau)$ for canonical-link binomial and Poisson GLMMs (including per-observation binomial trial counts $m_k$), its $\tau_i^{-5/4}$ upper bound, posterior propriety under $\pi_J(\beta, \tau)$ solely from Condition 1 of Theorem 2, and the tail-crossing comparison with the Natarajan–Kass prior $\pi_{NK}(\tau)$ (Section 4 and Appendix A, including $\hat{\beta}$-symmetry for binary GLMMs, strict monotonicity of the crossing point $\tau_0$ in $\hat{\beta}$ for Poisson GLMMs, and exact crossing brackets at $\hat{\beta} = 0$, $n = 30$; the remaining $\hat{\beta} \neq 0$ entries of Table 1 in the preprint are numerical step-5 grid approximations $f(\tau_0) \approx 0$);
  - Concrete worked examples from Section 5 (one-way binomial and Poisson GLMMs, two-way binomial GLMM with rank-deficient random-effects design matrix $Z$, and full-rank $(X, Z)$ benchmarks for power priors, approximate Jeffreys' priors, binary corollaries, and exponential-family necessity).

## Module Architecture

| Module | Role |
|:--- |:--- |
| [`Papers/arxiv_2302_00665/`](Papers/arxiv_2302_00665/) | Root export umbrella re-exporting all six submodules |
| [`Papers/arxiv_2302_00665/Defs.lean`](Papers/arxiv_2302_00665/Defs.lean) | Block-diagonal covariance $D(\tau)^{-1}$, index partitions $I_1, I_2, I_3$, augmented signed matrices $X_\triangle, X^*_\triangle, X^*$, GLMM likelihoods and marginal constants $c(y)$, and Chen–Shao / Farkas / monotone-ray integral tools |
| [`Papers/arxiv_2302_00665/JeffreysPrior.lean`](Papers/arxiv_2302_00665/JeffreysPrior.lean) | Approximate independence Jeffreys' prior $\pi_J(\beta, \tau)$ (for general binomial and Poisson canonical links), $\tau_i^{-5/4}$ bound, and tail comparison with $\pi_{NK}(\tau)$ |
| [`Papers/arxiv_2302_00665/Sufficiency.lean`](Papers/arxiv_2302_00665/Sufficiency.lean) | Sufficient conditions under proper gamma priors (Theorem 1, Corollary 1, Lemma 1) |
| [`Papers/arxiv_2302_00665/PowerPrior.lean`](Papers/arxiv_2302_00665/PowerPrior.lean) | Sufficient conditions under improper power priors (Theorem 2, Corollary 2, Lemma 2) and approximate Jeffreys' prior $\pi_J(\beta, \tau)$ |
| [`Papers/arxiv_2302_00665/Necessity.lean`](Papers/arxiv_2302_00665/Necessity.lean) | Necessary conditions for binomial, binary, and exponential-family GLMMs (Theorems 3–5, Corollaries 3–4) |
| [`Papers/arxiv_2302_00665/Examples.lean`](Papers/arxiv_2302_00665/Examples.lean) | Worked one-way and two-way GLMM examples (Section 5), full-rank $(X, Z)$ benchmarks, and non-vacuity witnesses for Theorems 1–5 and Corollaries 1–4 |

## Source Correspondence

| Source Reference (`glmmpropriety_final.tex`, `arXiv:2302.00665v2`) | Lean 4 Declaration(s) |
|:--- |:--- |
| Section 2.1, Eq. `(4)` & Theorem 1 | `marginalConstBinomial`, `theosuf_binomial_gammaPrior`, `isProperPosterior_binomial_gammaPrior` |
| Section 2.1.1, Corollary 1 | `matStarBinary`, `corsuf_binary_gammaPrior`, `ex_fullRank_binary_gammaPrior_proper` |
| Section 2.2, Eq. `(6)` & Lemma 1 | `marginalConstPoisson`, `poissonPseudoTrials`, `suf_poisson_gammaPrior`, `isProperPosterior_poisson_gammaPrior` |
| Section 2.3, Theorem 2 | `theosuf_binomial_powerPrior`, `isProperPosterior_binomial_powerPrior` |
| Section 2.3, Corollary 2 | `corsuf_binary_powerPrior`, `isProperPosterior_binary_powerPrior`, `ex_fullRank_binary_powerPrior_proper` |
| Section 2.3, Lemma 2 | `suf_poisson_powerPrior`, `isProperPosterior_poisson_powerPrior` |
| Section 3.1, Theorem 3 | `nece1_binomial`, `nece1_binomial_of_cdf_mem_Ioo` |
| Section 3.1, Theorem 4 | `nece2_binomial`, `nece2_binomial_of_cdf_mem_Ioo`, `nece_exists_pos_vecMul_matStarDelta`, `ex_twoway_binomial_nece2_witness` |
| Section 3.1.1, Corollaries 3 & 4 | `cor_nece1_binary`, `cor_nece2_binary`, `ex_fullRank_binary_nece2_witness` |
| Section 3.2, Eq. `(10)` & Theorem 5 | `marginalConstExpFamily`, `nece_expFamily`, `nece_expFamily_of_lt_top`, `ex_expFamily_proper`, `ex_expFamily_nece_witness` |
| Section 4 & 4.1, Eqs. `(13)–(16)` | `approxJeffreysPrior`, `glmJeffreysCoeff`, `binomialLogisticJeffreysCoeff`, `approxJeffreysPrior_le`, `suf_binomial_approxJeffreysPrior`, `isProperPosterior_logistic_approxJeffreysPrior_glm`, `isProperPosterior_binomial_logistic_approxJeffreysPrior_glm`, `suf_poisson_approxJeffreysPrior`, `isProperPosterior_poisson_approxJeffreysPrior_glm` |
| Section 4.2 & Appendix A (, Table 1) | `piNKOneWay`, `piJOneWay`, `binaryKappa_neg`, `existsUnique_crossing_oneWay`, `crossing_lt_of_kappa_lt`, `poisson_crossing_lt_of_betaHat_lt`, `binary_crossing_bracket_n30_zero`, `poisson_crossing_bracket_n30_zero` |
| Section 5.1 | `ex_oneway_binomial_proper_probit`, `ex_oneway_binomial_proper_logistic`, `ex_oneway_poisson_proper`, `exOnewayBinom_cardI3_eq_one`, `exOnewayPois_cardPos_eq_one` |
| Section 5.2 (two-way rank-deficient $Z$) | `exTwowayBinomZ_not_injective`, `exTwowayBinom_cardI3_eq_one`, `ex_twoway_binomial_proper_probit`, `ex_twoway_binomial_proper_logistic` |
