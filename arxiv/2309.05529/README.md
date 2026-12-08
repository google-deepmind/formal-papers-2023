# On the Meaning of Uncertainty for Ethical AI: Philosophy and Practice

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory, statistical foundations, and derivations in
Cassandra Bird, Daniel Williamson, and Sabina Leonelli, *"On the meaning of uncertainty for
ethical AI: philosophy and practice"* (`arXiv:2309.05529v1`).

## Source & Attribution

- **Title**: *On the meaning of uncertainty for ethical AI: philosophy and practice*
- **Author(s)**: Cassandra Bird, Daniel Williamson, Sabina Leonelli
- **Copyright**: Copyright © 2023 Cassandra Bird, Daniel Williamson, Sabina Leonelli (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.05529 (`arXiv:2309.05529v1`); arXiv cs.AI (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

All formalized definitions, lemmas, corollaries, and theorems are proved unconditionally under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms or
external megatheorems.

- **Section 2 (`GeneralisedBayes.lean`)**:
  - **Generalised Bayesian Inference (Section 2.1)**: the Gibbs variational objective
    $\mathbb{E}_q[\sum_{i=1}^n \ell(\theta, x_i)] + \mathrm{KLD}(q \parallel \pi)$, exact Gibbs
    variational identity, optimality and uniqueness of the Gibbs posterior
    $q^*(d\theta) \propto \exp(-\sum_{i=1}^n \ell(\theta, x_i))\,\pi(d\theta)$, specialization to
    negative log-likelihood recovering Bayes' rule and equivalence with minimizing
    $\mathrm{KLD}(p_t \parallel p(\cdot \mid \theta))$, proper scoring-rule divergences and the
    logarithmic-score Kullback–Leibler specialization, and the $\beta$-divergence and $\beta$-loss
    equivalence.
  - **Model Synthesis (Section 2.2)**: finite linear-pool mixture predictive densities,
    Bayesian Model Averaging (BMA) posterior predictive normalization, and convexity / Jensen
    bounds for scoring-rule stacking objectives under concave scoring rules.
- **Section 2.3, Section 3.1, Section 4.3.2 & Appendix B.1–B.2 (`PosteriorBelief.lean`)**:
  - Co-exchangeable AI ensemble representation $Z_{ij} = \mu_i + \mathcal{R}_{ij}$ and linear
    discrepancy link $X = \sum_{i=1}^m A_i \mu_i + \boldsymbol{U} = \boldsymbol{\mathcal{A}}\boldsymbol{\mu} + \boldsymbol{U}$
    over general real inner product / Hilbert spaces equipped with a unit prevision element.
  - **Lemma 3.1** ( & Appendix B.1): two-stage Posterior Belief Assessment
    equivalence $P_{\boldsymbol{Z}}(X) = P_{P_{\boldsymbol{Z}}(\boldsymbol{\mu})}(X) = \boldsymbol{\mathcal{A}}\,P_{\boldsymbol{Z}}(\boldsymbol{\mu}) + P(\boldsymbol{U})$.
  - **Corollary 3.1** ( & Appendix B.2): within-class, cross-class, and
    joint Bayes linear belief separation $\lfloor \boldsymbol{Z} \perp\!\!\!\perp \boldsymbol{\mu} \rfloor / \overline{\boldsymbol{Z}}$
    and sufficiency $P_{\boldsymbol{Z}}(\boldsymbol{\mu}) = P_{\overline{\boldsymbol{Z}}}(\boldsymbol{\mu}) =: \mathcal{Z}$
    and $P_{\boldsymbol{Z}}(X) = P_{\overline{\boldsymbol{Z}}}(X) = P_{\mathcal{Z}}(X)$.
  - Prior elicitation identities for $P(X)$, $\mathrm{Var}(X)$, $\mathrm{Cov}(X, \overline{\boldsymbol{Z}})$,
    the general consistent matrix solution for $\boldsymbol{\mathcal{A}}^{\mathsf{T}}$ (Appendix A.5),
    the full-rank formula $\boldsymbol{\mathcal{A}} = \mathrm{Cov}(X, \boldsymbol{\mu})\,\mathrm{Var}(\boldsymbol{\mu})^\dagger$
    (Appendix A.2), and scalar belief-separation cross-covariance factorization (Section 4.3.2).
- **Section 3.1, Section 4.4 & Appendix C (`Optimality.lean`)**:
  - Conglomerable time-$t$ expectation via closed-subspace orthogonal projection and temporal
    orthogonal decompositions $(X - W) = (X - P_t(X)) \oplus (P_t(X) - W)$.
  - **Theorem 3.1** (, parts i and ii): mean-squared optimality of the Posterior
    Belief Assessment $P_{\mathcal{Z}}(X)$ relative to both the quantity of interest $X$ and
    time-$t$ primitive expectation $P_t(X)$ against every individual AI system output $Z_{ij}$,
    together with the full equivalence chain between truth-closeness and $\mathcal{M}$-open
    belief-closeness.
  - Section 4.4 adjusted variance decomposition
    $\mathrm{Var}_{\mathcal{Z}}(X) = \boldsymbol{\mathcal{A}}\,\mathrm{Var}_{\overline{\boldsymbol{Z}}}(\boldsymbol{\mu})\,\boldsymbol{\mathcal{A}}^{\mathsf{T}} + \mathrm{Var}(\boldsymbol{U})$,
    Loewner ordering $\mathrm{Var}(\boldsymbol{U}) \preceq \mathrm{Var}_{\mathcal{Z}}(X) \preceq \mathrm{Var}(X)$,
    and resolved uncertainty bounds $0 \le \mathrm{RU}_r \le \mathrm{MRU}_r \le 1$.
  - Appendix C Kadane et al. (1980) iterative positive-definite covariance construction,
    Al-Awadhi–Garthwaite (1998) marginal-variance correlation rescaling, and the London–South East
    covariance step.
- **Section 3.1 & Appendix B.3 (`Convergence.lean`)**:
  - **Lemma 3.2** ( & Appendix B.3): explicit finite-sample quadratic error bounds
    and Hilbert-norm convergence $\overline{Z}_i \to \mu_i$,
    $\mathcal{Z} = P_{\overline{\boldsymbol{Z}}}(\boldsymbol{\mu}) \to \boldsymbol{\mu}$,
    $P_{\mathcal{Z}}(X) \to \boldsymbol{\mathcal{A}}\boldsymbol{\mu} + P(\boldsymbol{U})$, and
    $\mathrm{Var}_{\mathcal{Z}}(X) \to \mathrm{Var}(\boldsymbol{U})$ as $n_i \to \infty$ across all
    co-exchangeable classes.

Non-theorem philosophical/ethical commentary (Sections 1, 5, 6) and empirical Omicron map/plot
graphics in Section 4 are outside theorem-proving scope; all mathematical formulas, matrix
constructions, and variance-resolution bounds appearing in Section 4 and Appendices A–C are
formalized.

## Module Map

- `Papers/arxiv_2309_05529/` — Root umbrella re-exporting all modules for `arXiv:2309.05529v1`.
- `Papers/arxiv_2309_05529/GeneralisedBayes.lean` — Section 2.1 Generalised Bayesian Inference,
  proper scoring divergences, $\beta$-divergence, and Section 2.2 linear-pool / BMA / stacking
  model synthesis.
- `Papers/arxiv_2309_05529/PosteriorBelief.lean` — Section 2.3 & Section 3.1 co-exchangeable AI
  ensemble representation, Lemma 3.1, Corollary 3.1, prior elicitation equations, and Appendix
  B.1–B.2 proofs.
- `Papers/arxiv_2309_05529/Optimality.lean` — Conglomerable temporal orthogonal decompositions,
  Theorem 3.1 ($\mathcal{M}$-open PBA optimality), Section 4.4 resolved-uncertainty bounds,
  Appendix C iterative covariance elicitation, and 3-class Hilbert non-vacuity check.
- `Papers/arxiv_2309_05529/Convergence.lean` — Lemma 3.2 and Appendix B.3 infinite-ensemble
  convergence of sample means, adjusted class means, Posterior Belief Assessment, and adjusted
  variance, with $\ell^2(\mathbb{N}, \mathbb{R})$ non-vacuity check.

Reusable domain prerequisites promoted to `PaperLib/`:
- `PaperLib/Analysis/Matrix/CovarianceSchur.lean` — Moore–Penrose rank/range/linear-system
  identities and Albert's generalized Schur-complement criterion (Appendix A.2–A.5).
- `PaperLib/Statistics/Bayesian/BayesLinear/Basic.lean` — Hilbert-space previsions, centering,
  covariance/variance matrices, Moore–Penrose block absorption, and $L^2(\Omega, \mathcal{F}, \mu)$
  realization.
- `PaperLib/Statistics/Bayesian/BayesLinear/Adjustment.lean` — Bayes linear adjusted
  expectation and variance, projection optimality, belief separation and sufficiency (Appendix
  A.1), and closed-subspace orthogonal projection.
