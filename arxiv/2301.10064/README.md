# Causal Mediation Analysis for Zero-Inflated Mediators (`arXiv:2301.10064v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, causal decompositions, two-part zero-inflated mediator distributions, closed-form mediation effect formulas, and Expectation–Maximization (EM) log-likelihood derivations from *A Novel Causal Mediation Analysis Approach for Zero-Inflated Mediators* (`arXiv:2301.10064v1`).

## Formalization Notes

Source: Meilin Jiang, Seonjoo Lee, A. James O'Malley, Yaakov Stern, Zhigang Li, *A Novel Causal Mediation Analysis Approach for Zero-Inflated Mediators*, `arXiv:2301.10064v1` (`MedZIM230111_SiM.tex`).

None.

## Source & Attribution

- **Title**: *A Novel Causal Mediation Analysis Approach for Zero-Inflated Mediators*
- **Author(s)**: Meilin Jiang, Seonjoo Lee, James O'Malley, Yaakov Stern, Zhigang Li
- **Copyright**: Copyright © 2023 Meilin Jiang, Seonjoo Lee, James O'Malley, Yaakov Stern, Zhigang Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.10064 (`arXiv:2301.10064v1`); arXiv stat.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized definitions and theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2301_10064`:

- **Formalized mathematical content**:
  - Potential-outcomes causal mediation framework (`TE`, `NIE`, `NDE`, `CDE`), sequential decomposition `NIE = NIE₁ + NIE₂`, the 4-node directed acyclic graph of causal pathways (Figure 2), linear-interaction outcome regression model, sequential ignorability assumptions, and deterministic reduction of the binary mediator indicator $1_{(M > 0)}$ (Section 3.1, Section 3.2 eq. (5), Section 3.8).
  - General two-part zero-inflated probability laws, logistic link parameterization, zero-inflated log-normal (`ZILoN`), zero-inflated negative binomial (`ZINB`), and zero-inflated Poisson (`ZIP`) mediator distributions, and the exponential false-zero observation mechanism (Sections 3.2–3.6).
  - Closed-form expressions for `NIE₁`, `NIE₂`, `NIE`, `NDE`, and `CDE` under `ZILoN` mediators, reduction to standard mediation (`NIE₂ = 0`) when zero inflation vanishes, closed-form counterparts for `ZINB` and `ZIP` mediators, and a joint non-vacuity witness on a product probability space (Section 3.7).
  - Complete-data log-likelihood group decomposition, Bayes' theorem E-step posterior inclusion weights and surrogate expectation $Q(\Theta \mid \Theta^0)$, and `ZILoN` log-likelihood contributions $\ell_{i1}^1$, $\ell_{i0}^2$, and $\ell_{i1}^2$ (Section 4.1–4.2 and Appendices A–B).
- **Outside mathematical formalization scope**:
  - Empirical Monte Carlo simulation benchmarks (Section 5, Tables 2–4) and the Reference Ability Neural Network (RANN) neuroimaging data application (Section 2, Section 6, Tables 1 and 5).
  - Unproved external identifiability results cited from Steen et al. (2017) for non-parametric causal identification, as well as numerical EM optimization routines and asymptotic Fisher-information / delta-method standard-error approximations cited in Section 4.1.

## Module Map

- `Papers/arxiv_2301_10064/` — Top-level umbrella re-exporting all submodules.
- `Papers/arxiv_2301_10064/CausalMediation.lean` — Causal DAG (`mediationDigraph`), acyclicity and path-count theorems (Figure 2), `TE`/`NIE`/`NDE`/`CDE` and `NIE = NIE₁ + NIE₂` decompositions (Section 3.1), linear-interaction outcome predictor (eq. (5)), and sequential ignorability equivalence under $1_{(M > 0)}$ (Section 3.8).
- `Papers/arxiv_2301_10064/ZeroInflatedDistributions.lean` — General two-part atom mixture `twoPartMeasure` (eq. (6)), logistic odds link `logisticProb`, `ZILoN` density and moments (Section 3.3), `ZINB` and `ZIP` two-part equivalences and moments (Sections 3.4–3.5), and false-zero detection probability `falseZeroProb` (Section 3.6).
- `Papers/arxiv_2301_10064/MediationEffects.lean` — General linear-interaction expectation formulas, closed-form `NIE₁`, `NIE₂`, `NIE`, `NDE`, and `CDE` theorems for `ZILoN`, `ZINB`, and `ZIP` mediators, non-zero-inflated specialization (`NIE₂ = 0`), and a joint non-vacuity witness (Section 3.7).
- `Papers/arxiv_2301_10064/EMLikelihood.lean` — Complete-data log-likelihood Group 1 / Group 2 decomposition (Section 4.1, Appendix A.1), Bayes E-step posterior measure and $Q(\Theta \mid \Theta^0)$ expectation identity (Section 4.1, Appendix A.2), and `ZILoN` log-likelihood formulas $\ell_{i1}^1$, $\ell_{i0}^2$, and $\ell_{i1}^2$ (Section 4.2, Appendix B).
