# On Solutions of an Ill-Posed Stefan Problem (`arXiv:2308.07055`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Evgeny Yu. Panov, *"On solutions of an ill-posed Stefan problem"* (`arXiv:2308.07055v1`, submitted 2023-08-14, compiled source `main.tex`).

## Formalization Notes

Notes on source statement discrepancies encountered while formalizing Evgeny Yu. Panov, *"On solutions of an ill-posed Stefan problem"* (`arXiv:2308.07055v1`, submitted 2023-08-14, `main.tex`).

### 1. Proof of `Theorem 3`, Eq. (24): `d_n` in place of `d_n^-`

- **Source location**: `main.tex` (`arXiv:2308.07055v1`), Section 3, proof of `Theorem 3`, line 339, Eq. (24):
  $$\frac{\partial^2 P_n(\bar\xi_0)}{\partial\xi_n^2} = P_n''(\xi_{0n}) = \beta_n^- + d_n/2 > 0.$$
- **Note**: Line 331 defines $P_n(\bar\xi) = E_n(\xi_n) + d_n^- \xi_n^2 / 4$ using the split latent heat $d_n^- = d_n \beta_n^- / (\beta_n^- + \beta_{n-1}^+)$ from line 327 rather than the full latent heat $d_n$. Consequently, the second derivative $P_n''(\xi_{0n})$ equals $\beta_n^- + d_n^- / 2$, not $\beta_n^- + d_n / 2$. When $d_n < 0$, the quantity $\beta_n^- + d_n / 2$ need not be positive under condition Eq. (22): as $\xi_{0n} \to -\infty$, $\beta_n^- \to 0$, whereas $d_n / 2 < 0$ stays bounded away from zero.
- **Lean counterexample**: `Papers.arxiv_2308_07055.erratum_19_counterexample` in [`Convexity.lean`](Papers/arxiv_2308_07055/Convexity.lean) constructs the genuine $n = 1$ parameter tuple `erratum19Params` ($u = (0, 2, 4)$, $a = (1, 1)$, $k = (1, 1)$, $d_0 = -1$) and ordered point `erratum19Point` ($\xi_0 = -4 \in \Omega$), proving that `StrictConvexCond erratum19Params` (Eq. (22)) holds while
  $$\beta_1^- + d_0 / 2 < 0.$$
- **Formalization**: `Papers.arxiv_2308_07055.repaired_19_pos` in [`Convexity.lean`](Papers/arxiv_2308_07055/Convexity.lean) uses the split weights `splitLatentMinus` ($d_j^-$) and `splitLatentPlus` ($d_j^+$) from Eq. (23) and proves that under `StrictConvexCond P`, for every $\xi \in \Omega$ and $j$,
  $$d_j^- + d_j^+ = d_j, \qquad \beta_{j+1}^- + d_j^- / 2 > 0, \qquad \beta_j^+ + d_j^+ / 2 > 0,$$
  which suffices without alteration for the positive-definiteness conclusion of `Theorem 3` (`strictConvexOn_stefanEnergy`).

## Source & Attribution

- **Title**: *On solutions of an ill-posed Stefan problem*
- **Author(s)**: Evgeny Yu. Panov
- **Copyright**: Copyright © 2023 Evgeny Yu. Panov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.07055 (`arXiv:2308.07055v1`, submitted 2023-08-14); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, equations, lemmas, corollaries, remarks, and theorems in Sections 1–3 of `main.tex` (`arXiv:2308.07055v1`), proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero `sorry`s.

- **Variational & classical PDE formulation**: multi-phase Stefan parameters (`StefanParams n` for `n ≥ 1`), ordered open convex domain `stefanDomain n` ($\Omega$), piecewise-Gaussian self-similar profile `stefanProfile` (Eq. (4)), classical PDE/Stefan/Riemann predicate `IsClassicalStefanSolution` (Eqs. (1)–(3)), free-boundary system `StefanFreeBoundaryEq` (Eq. (5)), energy functional `stefanEnergy` (Eq. (6)), and exact equivalence (`gradient_stefanEnergy_eq_zero_iff`, `isClassicalStefanSolution_selfSimilar_iff`).
- **Coercivity & existence**: sharp boundedness and compactness of energy sublevel sets (`Lemma 1`, `Theorem 1`) under `CoercivityCond` (Eqs. (7)–(8)), global energy minimization, and existence of a classical self-similar increasing solution (`Theorem 2`).
- **Hessian, strict convexity & uniqueness**: logarithmic tail ratio mean-value identities (`Lemma 2`, Eqs. (18)–(19); `Remark 1`), explicit second Fréchet derivatives (Eqs. (16)–(17)), positivity bounds (`Corollary 1`, Eqs. (20)–(21)), strict convexity of `stefanEnergy` (`Theorem 3`), and unique existence of the classical self-similar solution (`Theorem 4`) under `StrictConvexCond` (Eq. (22)).
- **Validation & formalization note witness**: genuine multi-phase witness `nonVacuousParams_witness` (`n = 2`, negative Stefan numbers `d = ![-1, -1]`) jointly satisfying `StrictConvexCond`, `CoercivityCond`, strict convexity, and unique existence (`Theorem 4`), coercivity-sharpness witness `nonCoerciveParams_unbounded`, and a compiling counterexample `erratum_19_counterexample` for Eq. (24) alongside the adjusted formulation `repaired_19_pos` (see [Formalization Notes](#formalization-notes)).

## Section-to-Module Mapping

All declarations live under `namespace Papers.arxiv_2308_07055`, re-exported via [`Papers/arxiv_2308_07055/`](Papers/arxiv_2308_07055/):

| Paper Section / Result | Paper References (`main.tex`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |:--- |
| Gaussian kernel, asymptotics, Cauchy MV | (p. 2), Eq. (9), Lemma 2 (Eqs. (18)–(19)), Remark 1 | [`GaussianCDF.lean`](Papers/arxiv_2308_07055/GaussianCDF.lean) | `stefanCDF`, `tendsto_neg_log_one_sub_stefanCDF_sub_atTop`, `exists_ratio_stefanCDF_left_eq`, `exists_ratio_stefanCDF_left_top_eq` |
| Multi-phase problem, self-similar profile | Eqs. (1)–(4) | [`StefanProblem.lean`](Papers/arxiv_2308_07055/StefanProblem.lean) | `StefanParams`, `stefanDomain`, `stefanProfile`, `stefanSelfSimilar`, `selfSimilar_heatPDE`, `IsClassicalStefanSolution` |
| Variational energy & equivalence | Eqs. (5)–(6) | [`VariationalEnergy.lean`](Papers/arxiv_2308_07055/VariationalEnergy.lean) | `StefanFreeBoundaryEq`, `stefanEnergy`, `contDiffOn_stefanEnergy`, `gradient_stefanEnergy_eq_zero_iff`, `isClassicalStefanSolution_selfSimilar_iff` |
| Coercivity & existence | Eqs. (7)–(8), Lemma 1, Theorem 1, Theorem 2 | [`Coercivity.lean`](Papers/arxiv_2308_07055/Coercivity.lean) | `CoercivityCond`, `bounded_sublevelSet_iff`, `isCompact_sublevelSet_iff`, `exists_isMinOn_stefanEnergy`, `exists_classical_selfSimilar_stefanSolution` |
| Hessian formulas & bounds | Eqs. (16)–(17), Corollary 1 (Eqs. (20)–(21)) | [`Hessian.lean`](Papers/arxiv_2308_07055/Hessian.lean) | `betaMinus`, `betaPlus`, `gammaTerm`, `exists_betaMinus_betaPlus_eq`, `min_kappa_lt_betaMinus_add_betaPlus`, `fderiv_fderiv_stefanEnergyTerm`, `fderiv_fderiv_stefanEnergy_diag` |
| Strict convexity, uniqueness & witnesses | Theorem 3 (Eqs. (22)–(24)), Theorem 4 | [`Convexity.lean`](Papers/arxiv_2308_07055/Convexity.lean) | `StrictConvexCond`, `splitLatentMinus`, `repaired_19_pos`, `strictConvexOn_stefanEnergy`, `existsUnique_classical_selfSimilar_of_strictConvexCond`, `nonVacuousParams_witness`, `erratum_19_counterexample` |
