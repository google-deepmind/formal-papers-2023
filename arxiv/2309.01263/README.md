# P-log-Sobolev Inequalities on $\mathbb{N}$

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Bartłomiej Polaczyk's paper *"P-log-Sobolev inequalities on $\mathbb{N}$"*, proving a characterization of birth–death $p$-log-Sobolev inequalities on $\mathbb{N}$ for $p \in (0, 1]$ and resolving in the negative the Mossel–Oleszkiewicz–Sen interval problem via Conway–Maxwell–Poisson measures.

## Source & Attribution

- **Title**: *P-log-Sobolev inequalities on $\mathbb{N}$*
- **Author**: Bartłomiej Polaczyk
- **Copyright**: Copyright © 2025 the author(s), retained under CC BY 4.0
- **Source**: [https://arxiv.org/abs/2309.01263](https://arxiv.org/abs/2309.01263) (`arXiv:2309.01263v2`), published in *Electronic Journal of Probability* (2025), DOI [https://doi.org/10.1214/25-ejp1307](https://doi.org/10.1214/25-ejp1307)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Provided without warranties as set forth in Section 5 of CC BY 4.0 ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2309_01263/` and `Papers/arxiv_2309_01263/`, together with `README.md`, are an AI-generated Lean 4 formalization adapted from the paper above, translating its mathematical definitions, lemmas, propositions, theorems, and proofs into Lean 4. No endorsement by or affiliation with the original author or copyright holders is implied.

## Formalization Map

### Paper Modules (`namespace Papers.arxiv_2309_01263`)

| Paper Section / Result | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 2 & Section 4.2: Diagnostic functional $\hat{C}$, necessary condition, Remark 2.5 | [Necessity.lean](Papers/arxiv_2309_01263/Necessity.lean) | `birthDeathPLogSobolevTerm`, `birthDeathPLogSobolevHatConst`, `birthDeathPLogSobolevNecTerm`, `not_satisfiesBirthDeathPLogSobolev_of_tendsto_necTerm`, `birthDeathPLogSobolevHatConst_eq_top_of_tendsto_necTerm` |
| Section 2 & Section 4.1: Sufficient condition, main characterization, Remark 2.4 | [Sufficiency.lean](Papers/arxiv_2309_01263/Sufficiency.lean) | `suffRho`, `suffBartheRobertoConst`, `satisfiesBirthDeathPLogSobolev_explicit_of_hatConst_lt_top`, `exists_satisfiesBirthDeathPLogSobolev_of_hatConst_lt_top`, `birthDeathPLogSobolev_sufficiency_and_necessity`, `satisfiesBirthDeathPoincare_of_satisfiesBirthDeathPLogSobolev` |
| Section 1, Section 2 & Section 5: Conway–Maxwell–Poisson counterexample & Mossel–Oleszkiewicz–Sen problem | [ConwayMaxwellPoisson.lean](Papers/arxiv_2309_01263/ConwayMaxwellPoisson.lean) | `conwayMaxwellPoissonMeasure`, `cmp_tail_ratio_bounds`, `tendsto_log_two_div_cmp_Ici_div_mul_log`, `exists_satisfiesBirthDeathPLogSobolev_conwayMaxwellPoissonMeasure`, `not_satisfiesBirthDeathPLogSobolev_conwayMaxwellPoissonMeasure`, `exists_measure_not_satisfiesBirthDeathPLogSobolev_and_forall_lt`, `MosselOleszkiewiczSenProblem`, `not_mosselOleszkiewiczSenProblem` |
| Root entrypoint | [Papers/arxiv_2309_01263/](Papers/arxiv_2309_01263/) | Re-exports all modules in `Papers.arxiv_2309_01263` |

### Reusable Probability Foundations (`namespace ProbabilityTheory`)

| Mathematical Topic | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Discrete Hardy & birth–death Poincaré inequalities on $\mathbb{N}$ | `PaperLib/Probability/DiscreteHardy/Defs.lean` | `birthDeathDiff`, `birthDeathDirichletForm`, `SatisfiesDiscreteHardy`, `SatisfiesBirthDeathPoincare`, `discreteHardyConst`, `birthDeathPoincareConst`, `muckenhouptMicloConst` |
| Miclo's theorem ($C_\mu \le C_H \le 4 C_\mu$) & Poincaré bound ($C_P \le 8 C_\mu$) | `PaperLib/Probability/DiscreteHardy/Miclo.lean` | `muckenhouptMicloConst_le_discreteHardyConst`, `discreteHardyConst_le_four_mul_muckenhouptMicloConst`, `satisfiesBirthDeathPoincare_eight_mul_toReal_muckenhouptMicloConst` |
| Tail & moment estimates under Poincaré | `PaperLib/Probability/DiscreteHardy/Tails.lean` | `measureReal_Ici_div_singleton_le`, `one_add_inv_toReal_muckenhouptMicloConst_le_tail_ratio`, `integral_natCast_le_one_add_toReal_muckenhouptMicloConst` |
| $p$-log-Sobolev kernels $H_p$, $K_p$ & Barthe–Roberto $\alpha_{x,\rho}(k)$ bounds | `PaperLib/Probability/PLogSobolev/Kernel.lean` | `holderConjReal`, `pLogSobolevKernel`, `pLogSobolevBivar`, `bartheRobertoAlpha`, `mul_log_min_le_pLogSobolevKernel`, `pLogSobolevKernel_mul_le_bartheRobertoAlpha` |
| Birth–death $p$-log-Sobolev inequality, Poincaré & monotonicity in $p$ | `PaperLib/Probability/PLogSobolev/BirthDeath.lean` | `birthDeathGenerator`, `birthDeathPEnergy`, `SatisfiesBirthDeathPLogSobolev`, `SatisfiesBirthDeathPLogSobolev.satisfiesBirthDeathPoincare`, `SatisfiesBirthDeathPLogSobolev.mono_exponent` |
| Barthe–Roberto reduction to monotone functions | `PaperLib/Probability/PLogSobolev/BartheRoberto.lean` | `nondecreasingMajorant`, `entropy_le_bartheRoberto`, `satisfiesBirthDeathPLogSobolev_of_bartheRoberto` |
