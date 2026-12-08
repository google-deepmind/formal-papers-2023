# Formalization of *Invariant subspace perturbation of a matrix with Jordan blocks* (`arXiv:2311.12219`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Invariant subspace perturbation of a matrix with Jordan blocks*
- **Author(s)**: Hongguo Xu
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2311.12219 (`arXiv:2311.12219v2`); DOI: https://doi.org/10.1016/j.laa.2025.02.019; Linear Algebra and its Applications (Rank #116)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This project formalizes every definition, matrix pencil reduction, asymptotic perturbation expansion, corollary, example, and statement-discrepancy counterexample in `main.tex` (`arXiv:2311.12219`), proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axiomatized theorems.

All declarations belonging to this paper reside inside `namespace Papers.arxiv_2311_12219`. Reusable algebraic and analytic pencil machinery (nilpotent Sylvester solvability, cyclic block companions, matrix analyticity, Puiseux `HasSum`/`IsBigO` bridges, root continuity under degree drop, and holomorphic Riccati/deflating decoupling) is factorized into four general modules under `PaperLib.Analysis.Spectral.RiccatiDecoupling`. Three compiled statement discrepancies identified during formalization—concerning $\gamma_i^{(\rho)} = 0$ with $\rho \ge 2$ in Theorem 1(a), invertibility of $W_{\rho+1}$ when $\rho < k$ in Theorems 2.5 and 2, and the $\rho = 1$ Riccati derivative $P_1$ plus hatted $\widehat B_{\rho-1,1}^{(\rho-1,\rho)}$ factor in Section 4—are documented with compiling counterexamples and verified repairs under `## Formalization Notes` below.

## Formalization Notes

Source checked: `main.tex` (`arXiv:2311.12219`; published version: Hongguo Xu, *"Invariant subspace perturbation of a matrix with Jordan blocks"*, *Linear Algebra and its Applications*, 2025, DOI `10.1016/j.laa.2025.02.019`).

Throughout the paper, Jordan block sizes $1, \dots, k$ are $1$-indexed, whereas in `Papers.arxiv_2311_12219` the index `ρ : Fin k` is $0$-indexed and denotes a Jordan block of size `ρ.1 + 1` ($1$-based $\rho_{\mathrm{paper}} = \rho.\mathrm{val} + 1$). The following three compiled statements require refined hypotheses or formula corrections, each verified with a compiling counterexample and a repaired proof under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Theorem 1(a) (`\label{thm1}`, `main.tex:455–460`): simple root $\gamma_i^{(\rho)} = 0$ with $\rho_{\mathrm{paper}} \ge 2$.**
   - *Observation*: Theorem 1(a) states that if $\gamma_i^{(\rho)}$ is a simple eigenvalue of the reduced pencil $(\ref{pen})$, then its $\rho$-th roots $\mu_{ij}^{(\rho)}$ correspond to perturbed eigenvalues admitting convergent $t^{1/\rho}$-Puiseux series. When $\rho_{\mathrm{paper}} \ge 2$ and $\gamma_i^{(\rho)} = 0$, the common $\rho$-th root $\mu = 0$ has multiplicity $\rho \ge 2$ in $\widehat V_{22}(0) = \Theta_\rho$, so analytic continuation of simple roots does not apply and perturbed eigenvalues need not admit convergent $t^{1/\rho}$-Puiseux expansions.
   - *Counterexample*: [`Papers.arxiv_2311_12219.erratum_1_simple_zero_puiseux_counterexample`](Papers/arxiv_2311_12219/EigenvaluePerturbation.lean) exhibits the $3 \times 3$ Jordan-nilpotent system $k = 3$, $s = (0, 0, 1)$, $\rho = 2$ ($\rho_{\mathrm{paper}} = 3$), $A = N$, $D = e_{1,0}$ with $W_3 = [0]$ ($W_4$ vacuous), $\gamma = 0$ a simple root of the reduced pencil, and $\det(\lambda I - (A + tD)) = \lambda(\lambda^2 - t)$, whose nonzero eigenvalues scale as $\pm t^{1/2}$ and do not admit convergent $t^{1/3}$-Puiseux series on any interval $(0, r)$.
   - *Repair*: [`Papers.arxiv_2311_12219.theorem_1a_simple_puiseux`](Papers/arxiv_2311_12219/EigenvaluePerturbation.lean) adds the sharp condition `ρ.1 = 0 ∨ γ ≠ 0` ($\rho_{\mathrm{paper}} = 1$ or $\gamma_i^{(\rho)} \ne 0$). When $W_\rho$ is also invertible (as assumed in Theorem 1(b), `theorem_1b_eigenvectors`), $\gamma_i^{(\rho)} \ne 0$ holds automatically.

2. **Theorems `\label{thm2.5}` & `\label{thm2}` and Corollaries `\label{cor1}` & `\label{cor2}` (`main.tex:1408, 1511, 1619, 1663`): omitted invertibility of $W_{\rho+1}$.**
   - *Observation*: Theorems `\label{thm2.5}` (`main.tex:1408`) and `\label{thm2}` (`main.tex:1511`) assume only that $W_1, \dots, W_\rho$ are invertible. However, the constructions of $G_\rho^{(\rho)} = -W_{\rho+1}^{-1} Z_{\rho+1,\rho}$ (`(\ref{blkg})`) and the inverse of the $(3,3)$ block $V_{33}$ in Section 3 require $W_{\rho+1}$ (`jordanWSucc Ξ Ξc D ρ`) to be invertible whenever $\rho_{\mathrm{paper}} < k$.
   - *Counterexample*: [`Papers.arxiv_2311_12219.erratum_2_missing_WSucc_unit_counterexample`](Papers/arxiv_2311_12219/InvariantSubspaceCorollaries.lean) gives a $3 \times 3$ Jordan system ($k = 2$, $s = (1, 1)$, $\rho = 0$, i.e., $\rho_{\mathrm{paper}} = 1$) in which $W_1 = \begin{bmatrix}0 & 1 \\ 1 & 0\end{bmatrix}$ satisfies $W_1^2 = I_2$ (`IsUnit (jordanW Ξ Ξc D 0)`), while $W_2 = [0]$ is singular (`¬ IsUnit (jordanWSucc Ξ Ξc D 0)`) and $(A + tD)^3 = t^2 I_3$. Consequently, no $O(1)$ matrix $\widehat\Theta_1(t)$ and full-rank $3 \times 1$ basis $X(t)$ can satisfy $(A + tD)X(t) = X(t)(t \widehat\Theta_1(t))$ on $(0, \delta)$.
   - *Repair*: [`Papers.arxiv_2311_12219.theorem_2_5_invariant_subspace`](Papers/arxiv_2311_12219/InvariantSubspace.lean), [`Papers.arxiv_2311_12219.theorem_2_invariant_subspace`](Papers/arxiv_2311_12219/InvariantSubspace.lean), [`Papers.arxiv_2311_12219.corollary_1_simple_eigenvector`](Papers/arxiv_2311_12219/InvariantSubspaceCorollaries.lean), and [`Papers.arxiv_2311_12219.corollary_2_rho_eq_one`](Papers/arxiv_2311_12219/InvariantSubspaceCorollaries.lean) assume `IsUnit (jordanW Ξ Ξc D ρ)` and `IsUnit (jordanWSucc Ξ Ξc D ρ)` (which holds vacuously when $\rho_{\mathrm{paper}} = k$ in [`corollary_3_rho_eq_last`](Papers/arxiv_2311_12219/InvariantSubspaceCorollaries.lean)).

3. **Section 4 and Theorem `\label{thm1st}` (`main.tex:1951, 2048, 2075–2090`).**
   - *(a) Omitted Riccati first-order derivative $P_1$ when $\rho_{\mathrm{paper}} = 1$ (`main.tex:2048, 2078, 2086, 2089`)*: Theorem `\label{thm1st}` inherits the assumptions of Theorem `\label{thm2}`, which includes $\rho_{\mathrm{paper}} = 1$ (`ρ.1 = 0`). When $\rho_{\mathrm{paper}} = 1$, $t = z$, so the Riccati decoupling shear $P(t) = t P_1 + O(t^2)$ (where $A_{22} P_1 - P_1(\lambda_0 I + N) + D_{21} = 0$) contributes at first order $t^{1/\rho} = t$ both to $H_1$ (via $\Xi_c P_1 \widetilde G \widetilde\Phi_1$) and to $\Delta_{11}$ (via $M'(0) = D_{12} P_1$ inside $E_{22}$ and $E_{32}$). Dropping $\Xi_c P(t)$ as $O(t)$ on `main.tex:2048` and omitting $D_{12} P_1$ leaves an $O(t)$ error in $H_1$ and an $O(t^2)$ error in $C(t)$. [`Papers.arxiv_2311_12219.erratum_3a_rho_one_omitted_riccati_counterexample`](Papers/arxiv_2311_12219/FirstOrderExamples.lean) exhibits a $2 \times 2$ counterexample ($k = 1$, $s = (1)$, $\rho = 0$, $A = \mathrm{diag}(0, 1)$, $D = \begin{bmatrix}1 & 1 \\ 1 & 0\end{bmatrix}$). [`theorem_first_order_perturbation_rho_one`](Papers/arxiv_2311_12219/FirstOrderPerturbation.lean) gives the repaired $\rho_{\mathrm{paper}} = 1$ statement including $P_1$ and $M_1 = D_{12} P_1$, while [`theorem_first_order_perturbation_ge_two`](Papers/arxiv_2311_12219/FirstOrderPerturbation.lean) establishes the $\Xi_c P(t)$-free formulas for $\rho_{\mathrm{paper}} \ge 2$ (`0 < ρ.1`).
   - *(b) Unhatted factor $B_{\rho-1,1}^{(\rho-1,\rho)}$ in $\widehat B_{\rho 2}^{(\rho\rho)}$ (`main.tex:1951`)*: For $\rho_{\mathrm{paper}} \ge 2$, `main.tex:1951` writes the second summand of $\widehat B_{\rho 2}^{(\rho\rho)}$ with $B_{\rho 1}^{(\rho,\rho-1)} B_{\rho-1,1}^{(\rho-1,\rho)} S_\rho^{-1}$ instead of $B_{\rho 1}^{(\rho,\rho-1)} \widehat B_{\rho-1,1}^{(\rho-1,\rho)} S_\rho^{-1}$, whereas `main.tex:1808` and `1903` correctly show the hatted factor $\widehat B_{\rho-1,1}^{(\rho-1,\rho)}$. [`Papers.arxiv_2311_12219.erratum_3b_unhatted_B_delta11_counterexample`](Papers/arxiv_2311_12219/FirstOrderExamples.lean) exhibits a $6 \times 6$ counterexample ($k = 3$, $s = (1, 1, 1)$, $\rho = 1$), and [`jordanHatBRho2`](Papers/arxiv_2311_12219/FirstOrderSylvester.lean) uses the hatted factor `jordanHatB` in `firstOrderDelta`, `firstOrderDelta11`, and [`theorem_first_order_perturbation_ge_two`](Papers/arxiv_2311_12219/FirstOrderPerturbation.lean).

Notation index typos normalized directly in Lean: `main.tex:2054, 2058, 2063, 2162` print $\widehat B_{\rho-1,\rho}^{(\rho-1,\rho)}$ for $\widehat B_{\rho-1,1}^{(\rho-1,\rho)}$ (`main.tex:1762, 1787, 1808, 1903, 2036`), and `main.tex:1915` includes an extra factor $z$ in row $(\rho, \rho+1)$ of $F_{\rho+1}$.

## Module Map

### Paper Modules (`Papers.arxiv_2311_12219`)

| Module | Summary & Key Source Correspondence |
| :--- | :--- |
| [`Papers/arxiv_2311_12219/`](Papers/arxiv_2311_12219/) | Top-level umbrella re-exporting all 15 paper modules |
| [`JordanSetup.lean`](Papers/arxiv_2311_12219/JordanSetup.lean) | Jordan index types (`JordanIdx`, `TailTopIdx`, `TailSuccTopIdx`), `jordanNilp`, projectors `\Sigma`, `D_{ij}`, and holomorphic Riccati decoupling (`(\ref{ta})`–`(\ref{red1})`) |
| [`Subpencil.lean`](Papers/arxiv_2311_12219/Subpencil.lean) | Column subblocks `\Xi_{jl}`, `\wt\Xi_i`, `\wt\Xi_{\rho 2}`, `W_i`, `W_{\rho+1}`, `G_j^{(\rho)}`, `S_j`, `\wh B`, `\Theta_\rho`, pencil factorization `(\ref{factw})`–`(\ref{invw})`, and `Fin 2` witnesses |
| [`ScaledPencil.lean`](Papers/arxiv_2311_12219/ScaledPencil.lean) | Diagonal scalings `L(z)`, `R(z)`, scaled exponents `expScaleL`/`expScaleR`, and `U(z)`, `V(z)` (`(\ref{abuv})`) |
| [`ScaledPencilU.lean`](Papers/arxiv_2311_12219/ScaledPencilU.lean) | Block index types `HatIdx1`–`HatIdx3`, permutations `\Pi_L`/`\Pi_R`, shear `G`, affine decomposition `\wh U(z)`, and nilpotency of `V_{33}^{-1} U_{33}` (`(\ref{whuv})`) |
| [`ScaledPencilBlocks.lean`](Papers/arxiv_2311_12219/ScaledPencilBlocks.lean) | Zero-evaluation blocks `hatV11`–`hatV33`, `isNilpotent_hatV11`, `isUnit_hatV33`, and `pencilCharPoly_hatPencil_zero` |
| [`ScaledPencilDeriv.lean`](Papers/arxiv_2311_12219/ScaledPencilDeriv.lean) | Exact `O(z^N)` row bounds and `z = 0` derivatives `hatEV12`, `hatEV22`, `hatEV32` (`(\ref{eqo})`–`(\ref{eqt})`, Section 4 `V_1`) |
| [`EigenvaluePerturbation.lean`](Papers/arxiv_2311_12219/EigenvaluePerturbation.lean) | Characteristic polynomial bridges, `exists_pencilEigenvalues_and_roots`, `theorem_1a_eigenvalues`, repaired `theorem_1a_simple_puiseux`, and `erratum_1_simple_zero_puiseux_counterexample` (`\label{thm1}`(a)) |
| [`EigenvectorPerturbation.lean`](Papers/arxiv_2311_12219/EigenvectorPerturbation.lean) | Companion and scaled eigenvector lifts (`jordanWtU`, `scaledEigenvector`), `eigenvector_puiseux_of_simple_eigenvalue`, and `theorem_1b_eigenvectors` (`\label{thm1}`(b)) |
| [`DeflatingOrders.lean`](Papers/arxiv_2311_12219/DeflatingOrders.lean) | Three-block deflating decoupling, entrywise `O(z^N)` bounds on `X_1, X_2`, scaled basis `\wt X`, `\wt G`, `\wt X_\rho`, and full-rank `exists_analyticAt_jordanWtX_deflating` |
| [`CompanionBasis.lean`](Papers/arxiv_2311_12219/CompanionBasis.lean) | Stacked leading block `jordanStackIG`, group decomposition, `jordanCompanionBasis` characterization `(\ref{invphi})`–`(\ref{invs})`, and pencil deflating identity (`line 1583`) |
| [`InvariantSubspace.lean`](Papers/arxiv_2311_12219/InvariantSubspace.lean) | Repaired `theorem_2_5_invariant_subspace`, Remark (a) direct-sum gluing `invariant_subspace_fromCols_fromBlocks`, single-eigenvalue root construction, and repaired `theorem_2_invariant_subspace` |
| [`InvariantSubspaceCorollaries.lean`](Papers/arxiv_2311_12219/InvariantSubspaceCorollaries.lean) | `corollary_1_simple_eigenvector`, `corollary_2_rho_eq_one`, `corollary_3_rho_eq_last`, `erratum_2_missing_WSucc_unit_counterexample`, and fractional `t^{1/2}` witness |
| [`FirstOrderSylvester.lean`](Papers/arxiv_2311_12219/FirstOrderSylvester.lean) | Closed-form Sylvester solutions `firstOrderX1`, `firstOrderX2`, `jordanFirstOrderC` (`(\ref{defr})`), repaired `jordanHatBRho2` / `firstOrderDelta`, dual companion basis `(\ref{moq})`, and `\Delta_{11}/\Delta_{21}` (`(\ref{factheta})`) |
| [`FirstOrderPerturbation.lean`](Papers/arxiv_2311_12219/FirstOrderPerturbation.lean) | Closed-form `H_0`, `H_1`, `(\ref{ordh})` and `theorem_first_order_perturbation_ge_two` (`\label{thm1st}` for `\rho \ge 2`), repaired `theorem_first_order_perturbation_rho_one` (`\rho = 1`), and `semisimple_first_order_perturbation` |
| [`FirstOrderExamples.lean`](Papers/arxiv_2311_12219/FirstOrderExamples.lean) | `example_1_rank_deficient_truncations`, `erratum_3a_rho_one_omitted_riccati_counterexample`, `erratum_3b_unhatted_B_delta11_counterexample`, and `witness_intended_domain_nonvacuity` |

### Reusable `PaperLib` Modules

| Module | Summary |
| :--- | :--- |
| [`PaperLib/Analysis/Spectral/RiccatiDecoupling/NilpotentSylvester.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Spectral/RiccatiDecoupling/NilpotentSylvester.lean) | Finite Neumann-series solvability for standard and generalized nilpotent Sylvester equations and block-triangular nilpotency |
| [`PaperLib/Analysis/Spectral/RiccatiDecoupling/MatrixPencil.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Spectral/RiccatiDecoupling/MatrixPencil.lean) | Pencil characteristic polynomials, cyclic block-companion matrices, matrix analyticity, `t^{1/\rho}` Puiseux bridges, and Bézout spectral projectors |
| [`PaperLib/Analysis/Spectral/RiccatiDecoupling/PolynomialPencil.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Spectral/RiccatiDecoupling/PolynomialPencil.lean) | Degree-drop root continuity, holomorphic continuation of simple roots, and complex Taylor remainder bounds |
| [`PaperLib/Analysis/Spectral/RiccatiDecoupling/AnalyticRiccati.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Spectral/RiccatiDecoupling/AnalyticRiccati.lean) | Holomorphic Stewart–Sun Riccati decoupling, standalone analytic invariant-basis continuation, and three-block pencil deflating decoupling |

## Verification

Scoped build, linter, module-system, axiom, static hygiene, and source-option checks pass on `HEAD` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

```bash
lake build \
  PaperLib.Analysis.Spectral.RiccatiDecoupling.NilpotentSylvester \
  PaperLib.Analysis.Spectral.RiccatiDecoupling.MatrixPencil \
  PaperLib.Analysis.Spectral.RiccatiDecoupling.PolynomialPencil \
  PaperLib.Analysis.Spectral.RiccatiDecoupling.AnalyticRiccati
lake exe runLinter --no-build \
  PaperLib.Analysis.Spectral.RiccatiDecoupling.NilpotentSylvester \
  PaperLib.Analysis.Spectral.RiccatiDecoupling.MatrixPencil \
  PaperLib.Analysis.Spectral.RiccatiDecoupling.PolynomialPencil \
  PaperLib.Analysis.Spectral.RiccatiDecoupling.AnalyticRiccati
```
