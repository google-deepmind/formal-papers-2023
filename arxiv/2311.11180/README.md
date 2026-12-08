# Nonsmooth Projection-Free Optimization with Functional Constraints (`arXiv:2311.11180`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record two statement discrepancies in the compiled LaTeX source
(`sn-article.tex`) of Kamiar Asgari and Michael J. Neely,
*Nonsmooth Projection-Free Optimization with Functional Constraints* (`arXiv:2311.11180`). Both occur
in the background nuclear-norm review in Appendix B and do not affect the
main convergence theorems (Theorems 1–3) or the problem separation results.

### 1. Missing Square Root in the Frobenius Norm Formula (Appendix B, lines 2852–2857)

- **Compiled statement**: Appendix B (unnumbered lemma, `sn-article.tex:2852-2857`) writes
  $$\|c\|_* \ge \|c\| \coloneqq \mathrm{Tr}(c^\top c).$$
- **Note**: The Euclidean (Frobenius) norm on real $q \times p$ matrices is
  $\|c\|_F = \sqrt{\mathrm{Tr}(c^\top c)}$, not $\mathrm{Tr}(c^\top c)$. Without the square root,
  $\|c\|_* \ge \mathrm{Tr}(c^\top c)$ fails whenever a matrix has sufficiently large scale: for any
  nonempty matrix dimensions $q, p \ge 1$, the rank-one matrix $c = 2 e_0 e_0^\top$ has
  $\|c\|_* = 2 < 4 = \mathrm{Tr}(c^\top c)$, and on $2 \times 2$ matrices $c = 2 I_2$ has
  $\|c\|_* = 4 < 8 = \mathrm{Tr}(c^\top c)$.
- **Formalized counterexamples**:
  - `Papers.arxiv_2311_11180.not_nuclearNorm_ge_trace_transpose_mul_self` (all $q, p \ge 1$)
  - `Papers.arxiv_2311_11180.not_nuclearNorm_ge_trace_transpose_mul_self_fin_two` ($2 \times 2$
    diagonal witness)
- **Amended statements**:
  - `Papers.arxiv_2311_11180.frobenius_norm_eq_sqrt_trace`:
    $\|c\|_F = \sqrt{\mathrm{Tr}(c^\top c)}$.
  - `Papers.arxiv_2311_11180.frobenius_norm_le_nuclearNorm_of_fullSVD`:
    $\|c\|_F \le \|c\|_*$.

### 2. Missing Minus Sign in the Nuclear-Norm Ball LMO (Appendix B, lines 2866–2874)

- **Compiled statement**: Lemma `lem:inLmoNuk` (`sn-article.tex:2866-2874`) states that for a
  $q \times p$ matrix $z$ with SVD $z = u \sigma v^\top$ and top singular vectors $u_1, v_1$,
  $$\gamma \cdot u_1 v_1^\top \in \arg\min_{c \in \mathcal{C}_\gamma} \langle c, z \rangle.$$
- **Note**: Because $\langle \gamma u_1 v_1^\top, z \rangle = +\gamma \sigma_1(z) \ge 0$,
  the point $+\gamma u_1 v_1^\top$ **maximizes** $\langle c, z \rangle$ over
  $\mathcal{C}_\gamma = \{c : \|c\|_* \le \gamma\}$ (and minimizes $\langle c, -z \rangle$). Whenever
  $\gamma > 0$ and $\sigma_1(z) > 0$, $+\gamma u_1 v_1^\top$ strictly fails to minimize
  $\langle c, z \rangle$ over $\mathcal{C}_\gamma$ (for example, $z = \mathrm{diag}(3, 1)$,
  $\gamma = 2$, where $\langle +2 e_0 e_0^\top, z \rangle = 6 > -6 = \langle -2 e_0 e_0^\top, z \rangle$).
- **Formalized counterexample**:
  - `Papers.arxiv_2311_11180.not_isMinOn_pos_smul_fullSVD_fin_two` (full orthogonal SVD witness in
    $\mathbb{R}^{2 \times 2}$; also `Matrix.not_isMinOn_frobeniusBilin_nuclearBall_pos_smul` for
    arbitrary dimensions in `PaperLib.Analysis.Matrix.NuclearBall`).
- **Amended statements**:
  - `Papers.arxiv_2311_11180.isMinOn_frobeniusBilin_nuclearBall_of_fullSVD`:
    $-\gamma u_1 v_1^\top \in \arg\min_{c \in \mathcal{C}_\gamma} \langle c, z \rangle$.
  - `Papers.arxiv_2311_11180.isMinOn_frobeniusBilin_neg_nuclearBall_of_fullSVD`:
    $+\gamma u_1 v_1^\top \in \arg\min_{c \in \mathcal{C}_\gamma} \langle c, -z \rangle$
    (matching the sign passed to $\mathrm{In\text{-}LMO}_{\mathcal{C}_\gamma}\{-Q_t; \delta\}$ in
    Algorithm 1).

## Source & Attribution

- **Title**: *Nonsmooth Projection-Free Optimization with Functional Constraints*
- **Author(s)**: Kamiar Asgari, Michael J. Neely
- **Copyright**: Copyright © 2023 Kamiar Asgari, Michael J. Neely (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.11180 (`arXiv:2311.11180v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory formalizes the mathematical results of Kamiar Asgari and Michael J. Neely,
*Nonsmooth Projection-Free Optimization with Functional Constraints* (`arXiv:2311.11180`), from the
compiled source `sn-article.tex`.

Every theorem, lemma, proposition, and application-section mathematical statement in the paper is
proved in Lean 4 under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with
zero additional axioms and zero `sorry`s.

- **Non-theorem empirical content**: Numerical simulation runs, wall-clock benchmarks, synthetic
  dataset generation, and empirical plots/histograms in Sections 4.1–4.2 and Appendix C.1 are
  computational experiments rather than mathematical claims and are outside the formalization scope.
  The underlying mathematical formulations (R4NR loss and nuclear-norm ball properties, all four
  Min-Flow DAG reformulations in Table 1, empirical LMO gap properties, and the Appendix D
  McShane–Whitney example) are fully formalized.
- **Indexing and conventions**: Algorithm 1 iterations are 0-based (`t ∈ Finset.range T`, so
  `0, ..., T - 1` correspond to `1, ..., T` in the paper, and `Q (T - 1)` corresponds to `Q_T` for
  `T ≥ 1`). The inexact linear minimization oracle condition in `PFFCTrajectory.x_lmo` matches
  Algorithm 1 Line 6 and the proof (`E[⟨x_{t+1}, -Q_t⟩ | ℱ_t] ≤ ⟨z, -Q_t⟩ + δ` for general `-Q_t`).
- **Statement discrepancies**: Two discrepancies in Appendix B — a missing
  square root in the Frobenius norm formula and a missing minus sign in the nuclear-norm ball LMO
  lemma — are documented with formal counterexamples and amended theorems in
  `## Formalization Notes`.

## Module Structure

All paper-specific declarations live inside `namespace Papers.arxiv_2311_11180` and are exported
by [`Papers/arxiv_2311_11180/`](Papers/arxiv_2311_11180/):

| Module | Paper Section(s) | Main Contents |
|:--- |:--- |:--- |
| [`Algorithm.lean`](Papers/arxiv_2311_11180/Algorithm.lean) | Sec. 2, 3, 3.1, 3.2, App. A | Problem (P1), Lagrange multipliers, Algorithm 1 (`PFFCTrajectory`), `parSel1`/`parSel2`, Lemma 3 (`W_nonneg`, `W_add_h_nonneg`, `pffc_dual_drift`, `integral_sum_W_add_h_mul_linearization_le_zero`), Lemma 4 (`isMinOn_pffcSubproblemObj_iff_eq_hilbertProjection`), Lemma 6 (`norm_posPart_h_avg_le`), and 2D non-degenerate trajectory witness |
| [`Separation.lean`](Papers/arxiv_2311_11180/Separation.lean) | Sec. 2, 2.1, App. A, A.1 | Lemma 1 (`abs_f_sub_le_of_stochSubgrad`, `abs_hi_sub_le_of_stochSubgrad`, `norm_vecEval_sub_le_of_stochSubgrad`), equivalence of (P1) and (P2), Lemma 2 (`exists_separatedLagrangeMultiplier`, `exists_separatedLagrangeMultiplier_of_stochSubgrad`), and Remark 3 (`norm_vecEval_opt_le_mul_diam`) |
| [`TrajectoryAnalysis.lean`](Papers/arxiv_2311_11180/TrajectoryAnalysis.lean) | Sec. 3.2, App. A.1 | Prefix restriction `PFFCTrajectory.take`, automatic adaptedness and `L²` propagation (`IsAdaptedOracle`, `adapted_and_memLp`), and shared primal-dual telescoping engine (`core_telescoping_ineq`) |
| [`ObjectiveGap.lean`](Papers/arxiv_2311_11180/ObjectiveGap.lean) | Sec. 3 (Thm. 1) | Expected objective-gap bounds (`expected_objective_gap_le`, `expected_objective_gap_parSel1_le`, `expected_objective_gap_parSel2_le`) |
| [`CoreBounds.lean`](Papers/arxiv_2311_11180/CoreBounds.lean) | App. A.1 (`eq:Gamma`, `eq:3bounds`) | Energy bound `pffcGamma` and three core intermediate bounds (`three_core_bounds_of_sep`, `three_core_bounds`) |
| [`ConstraintViolation.lean`](Papers/arxiv_2311_11180/ConstraintViolation.lean) | Sec. 3, App. A.1 (Thm. 2) | Explicit constants `pffcConstA0`–`pffcConstA2`, `pffcConstPar1`, and expected constraint-violation bounds (`expected_constraint_violation_general_le`, `expected_constraint_violation_parSel1_le`, `expected_constraint_violation_parSel2_le`) |
| [`QueueNorm.lean`](Papers/arxiv_2311_11180/QueueNorm.lean) | App. A.2 (Thm. 3) | Explicit constants `pffcConstB1`–`pffcConstB2`, `pffcQueueConst1`–`pffcQueueConst2`, consensus virtual-queue norm bounds (`expected_queue_norm_of_sep_le`, `expected_queue_norm_le`, `expected_queue_norm_parSel1_le`, `expected_queue_norm_parSel2_of_sep_le`, `expected_queue_norm_parSel2_le`), and joint non-vacuity benchmark (`unitBallTrajectoryWitness_joint_convergence`) |
| [`NuclearNormApp.lean`](Papers/arxiv_2311_11180/NuclearNormApp.lean) | Sec. 4.1, App. B, App. C | R4NR loss convexity/Lipschitzness/existence, nuclear-norm ball diameter/LMO/projection for full SVD, Appendix B formalization notes counterexamples, and Appendix C inexact LMO gap properties |
| [`MinFlow.lean`](Papers/arxiv_2311_11180/MinFlow.lean) | Sec. 4.2 (Table 1), App. D | DAG flow conservation cut bound, all four Table 1 Min-Flow reformulations, compactness/convexity/Lipschitzness, and Appendix D `max (exp (-x)) (exp x)` McShane–Whitney extension example |

## Reusable Library Foundations

Two paper-independent foundations introduced for this formalization reside in `PaperLib`:

- `PaperLib.Optimization.NonsmoothOptimization.ConvexMcShane`: convex McShane–Whitney
  infimal-convolution extension on arbitrary normed spaces, Hilbert subgradient norm bounds, and
  the Quadratic Pushback Lemma (Lemma 5).
- `PaperLib.Analysis.Matrix.NuclearBall`: closed matrix nuclear norm ball geometry, exact
  rank-one linear minimization oracle, water-filling soft-thresholding, and Frobenius projection.

## Verification

Build the entire paper formalization and its shared foundations with:

```bash
lake build
```
