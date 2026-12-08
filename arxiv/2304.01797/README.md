# Safe Zeroth-Order Optimization Using Linear Programs (`arXiv:2304.01797`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system) of the analytical framework, algorithm,
and global convergence theorems of *Safe Zeroth-Order Optimization Using Linear Programs*, proven
entirely in Lean under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with
zero `sorry`s and zero external axiom pillars.

## Formalization Notes

Source verified: `root.tex` (`arXiv:2304.01797v1`, dated `2023-04-04`).

---

### Note 1 — Omission of the Objective Smoothness Constant $M_0$ from $M_{\max}$

1. **Exact source location**:
   `root.tex`:
   - Section 2, line 144:
     > In the remainder of this paper, we also define $L_{\max} = \max_{i\geq 1} L_i$ and $M_{\max} = \max_{i\geq 1} M_i$.
   - Propagates through $\nu(\epsilon) := \frac{2\epsilon}{\sqrt{d}M_{\max}}$ in Section 3.1
     (Lemma 1, lines 194–195), $\gamma(\epsilon_k) := \frac{\epsilon_k}{4(M_{\max}+L_{\max})}$ in
     Section 3.2 (line 223), Proposition 1 (Section 3.2, lines 287–294; Appendix A, line 500),
     Lemma 2 (Section 4, lines 307–313; Appendix B, line 531), and Theorem 2 Point 1 (Section 4,
     line 322).

2. **Mathematical explanation**:
   Assumption 1 (Section 2, lines 132–142) gives positive gradient-Lipschitz constants $M_i$ for
   $i \in \{0, 1, \dots, m\}$, so $M_0$ (for the objective $f_0$) is independent of
   $M_1, \dots, M_m$ (for the constraints $f_1, \dots, f_m$). Defining
   $M_{\max} = \max_{i \ge 1} M_i$ omits $M_0$. When $M_0 \gg \max_{i \ge 1} M_i$, the
   finite-difference step $\nu(\epsilon) = \frac{2\epsilon}{\sqrt{d}\,M_{\max}}$ is too large to
   enforce $\|\Delta^{\nu}_0(x)\| \le \epsilon$, and the quadratic curvature of $f_0$ over a step
   of length $\gamma(\epsilon) = \frac{\epsilon}{4(M_{\max} + L_{\max})}$ overwhelms the
   linearized decrease:
   - **Lemma 1 ($i = 0$)**: For $d = m = 1$, $f_0(x) = 1000 x^2$, $f_1(x) = x^2 - 1$, $M_0 = 2500$,
     $L_1 = M_1 = 3$, at $x_0 = 0$ and $\epsilon = 1/10$, we have $\nu(\epsilon) = \nu^*(x_0,
     \epsilon) = 1/15$ (with the segment $[0, 1/15] \subset [-1, 1] = \Omega$), yet
     $\|\Delta_0^{\nu}(0)\| = 200/3 > 1/10 = \epsilon$.
   - **Proposition 1**: For $f_0(x) = -x + 1000 x^2$, $f_1(x) = x^2 - 10$, $M_0 = 2500$, $L_1 = 8$,
     $M_1 = 4$, at $x_0 = 0$ and $\epsilon_0 = 1/1000$, we have $2\epsilon_0 = 1/500$,
     $\nu^*(0, 2\epsilon_0) = 1/1000$, and $\nabla^{\nu} f_0(0) = 0$, so `HasLPDescent` fails at
     $2\epsilon_0$ ($\epsilon_0$ enters Line 7). Meanwhile at $\epsilon = 1$, $\nu^*(0, 1) = 1/2$ and
     $\nabla^{1/2} f_0(0) = 499$, so $s = -1$ gives descent $-499 \le -2$; thus $1 \in
     \mathrm{lpDescentEpsSet}$ while the supremum is bounded above, yet
     $\epsilon_0 = 1/1000 < 1/8 \le \frac{1}{8}\sup \mathrm{lpDescentEpsSet}$.
   - **Lemma 2 and Theorem 2 Point 1**: For $f_0(x) = 1000 x^2$, $f_1(x) = x^2 - 3/10$, $M_0 = 2500$,
     $L_1 = M_1 = 3$, $x_0 = 0$, $\epsilon_0 = 1/10$, and $K_{\mathrm{switch}} = 0$, $s = -1$ is the
     unique LP minimizer at $(x_0, \epsilon_0)$ and satisfies $\nabla^{\nu^*(0, 1/10)} f_0(0) s =
     -200/3 \le -1/5$, yet $\gamma(\epsilon_0) = 1/240$ yields $x_1 = -1/240$ with
     $f_0(x_1) = 1000 / 240^2 > 0 = f_0(x_0)$, violating both Lemma 2 and monotonicity of
     $\{f_0(x_k)\}$ in Theorem 2 Point 1.

3. **Compiling Lean counterexamples (`Papers/arxiv_2304_01797/ErrataCounterexamples.lean`)**:
   - `Papers.arxiv_2304_01797.exists_erratum1_lemma1_counterexample`
   - `Papers.arxiv_2304_01797.exists_erratum1_prop1_counterexample`
   - `Papers.arxiv_2304_01797.exists_erratum1_lemma2_and_thm2_counterexample`
   All three verify `IsSzoSmooth`, `IsStrictlyFeasible`, and `IsBoundedSublevel` on
   `EuclideanSpace ℝ (Fin 1)` with constraint-only `mMaxConstraints M`.

4. **Amended definitions and theorems**:
   - `Papers.arxiv_2304_01797.mMax` (`Papers/arxiv_2304_01797/Subproblems.lean`) defines
     $M_{\max} = \max(M_0, \max_{1 \le i \le m} M_i)$.
   - `Papers.arxiv_2304_01797.norm_gradError_nuStar_le` (`LocalFeasible.lean`),
     `Papers.arxiv_2304_01797.eps_ge_one_eighth_sSup_of_not_hasLPDescent`,
     `Papers.arxiv_2304_01797.stepGamma_sufficient_decrease` (`Algorithm.lean`),
     `Papers.arxiv_2304_01797.szoLPIter_invariant` (`Iteration.lean`),
     `Papers.arxiv_2304_01797.tools_for_convergence` (`Convergence.lean`), and
     `Papers.arxiv_2304_01797.exists_isKKTPair_of_hasLICQAt` (`KKTConvergence.lean`) establish all
     results under `M₀ ≤ Mmax` and `∀ i, M i ≤ Mmax` (instantiated with `mMax M₀ M`).

---

### Note 2 — Missing Coordinate-Segment Containment in Lemma 1

1. **Exact source location**:
   `root.tex`, Section 3.1, Lemma 1 (lines 187–196, Eq. (5), citing Berahas et al., Theorem 3.2):
   > Under Assumption 1, we have
   > $$\left\|\Delta^\nu_i(x)\right\|_{2} \leq \frac{\sqrt{d}\, M_i}{2} \nu.$$
   > By letting $\nu = \nu(\epsilon) := \frac{2\epsilon}{\sqrt{d}\, M_{\max}}$, we have
   > $\|\Delta^{\nu(\epsilon)}_i(x)\| \leq \epsilon$.

2. **Mathematical explanation**:
   Assumption 1 (Section 2, line 132) assumes the Lipschitz gradient bound (2b) only for
   $x_1, x_2 \in \Omega$, rather than globally on $\mathbb{R}^d$. Consequently, for a point
   $x \in \Omega$ (even strictly feasible) and arbitrary $\nu > 0$ or $\nu = \nu(\epsilon)$, the
   forward finite-difference sample $x + \nu e_j$ may lie outside $\Omega$, where $M_i$ places no
   bound on $\nabla f_i$. (Berahas et al., Theorem 3.2 requires $\nabla f_i$ to be $M_i$-Lipschitz
   along the coordinate segments $x + [0, \nu] e_j$.)

   Concretely, for $d = m = 1$, take $\psi(u) = u^2 - 1 + 1000 \max(|u| - 1, 0)^2 \in C^1(\mathbb{R})$,
   $f_0(x) = x$, and $f_1(x) = \psi(x)$. Since $\psi(x) > 0$ for $|x| > 1$, the feasible set is
   $\Omega = [-1, 1]$, on which $f_1(x) = x^2 - 1$ has tight Lipschitz gradient constant $2 < 3 =
   M_1$ and $L_0 = 2, M_0 = 1, L_1 = 3, M_1 = 3$ satisfy Assumptions 1–3. At the strictly feasible
   point $x = 99/100 \in \Omega$ with $\epsilon = 1$, even with repaired $M_{\max} = \max(M_0, M_1)
   = 3$, we have $\nu(1) = 2/3$, so $x + \nu(1) = 497/300 > 1$ exits $\Omega$ and
   $$
   \bigl\|\Delta_1^{\nu(1)}(x)\bigr\| > 1 = \epsilon = \frac{\sqrt{d}\, M_1}{2}\nu(1).
   $$
   All subsequent uses in Section 3.1 onward replace $\nu(\epsilon)$ by
   $\nu^*(x, \epsilon) = \min\{l^*(x)/\sqrt{d}, \nu(\epsilon)\}$, for which every segment
   $x + [0, \nu^*(x, \epsilon)] e_j$ stays inside $\overline{\mathcal{B}}_{l^*(x)}(x) \subset
   \Omega$, so Proposition 1, Lemma 2, and Theorems 1–3 remain unaffected.

3. **Compiling Lean counterexample (`Papers/arxiv_2304_01797/ErrataCounterexamples.lean`)**:
   - `Papers.arxiv_2304_01797.exists_erratum2_lemma1_segment_counterexample`.

4. **Amended theorems (`Papers/arxiv_2304_01797/LocalFeasible.lean`)**:
   - `Papers.arxiv_2304_01797.norm_gradError_le_of_segment` and
     `Papers.arxiv_2304_01797.norm_gradError_nuStep_le_of_segment` add the explicit
     coordinate-segment containment hypothesis `∀ j : Fin d, ∀ t ∈ Icc 0 ν, x + t • coordVec j ∈ S`.
   - `Papers.arxiv_2304_01797.isStrictlyFeasible_of_mem_closedBall_lStar` and
     `Papers.arxiv_2304_01797.norm_gradError_nuStar_le` prove that at $\nu = \nu^*(x, \epsilon)$
     the coordinate segments remain strictly feasible in $\Omega$, discharging segment containment
     automatically for all downstream results in `Algorithm.lean`, `Iteration.lean`,
     `Convergence.lean`, and `KKTConvergence.lean`.

---

### Minor Typographical Note in Appendix C (No Counterexample Required)

- In `root.tex`, Appendix C, Eq. (23) (line 588),
  $\mathcal{A}(x_c,\epsilon_k) \subset \mathcal{A}(x_c,0)$ is a typographical slip
  for $\mathcal{A}(x_k, \epsilon^*) \subseteq \mathcal{A}(x_c, 0)$ when $x_k \in \mathcal{B}_r(x_c)$
  and $\epsilon^*$ is chosen smaller than the inactive constraint gaps at $x_c$. In
  `Papers.arxiv_2304_01797.exists_isKKTPair_of_hasLICQAt` (`Papers/arxiv_2304_01797/KKTConvergence.lean`),
  $\delta$ is bounded above by $\frac{1}{4}(-f_i(x_c))$ for all $i \notin \mathcal{A}(x_c, 0)$ and
  $r > 0$ enforces $f_i(x_k) < -2\delta$ on $\mathcal{B}_r(x_c)$, establishing
  $\mathcal{A}(x_k, \delta) \subseteq \mathcal{A}(x_c, 0)$ directly.

## Source & Attribution

- **Title:** *Safe Zeroth-Order Optimization Using Linear Programs*
- **Author(s):** Baiwei Guo, Yang Wang, Yuning Jiang, Maryam Kamgarpour, Giancarlo Ferrari-Trecate
- **Copyright:** Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain
  Dedication.
- **Source:** https://arxiv.org/abs/2304.01797 (`arXiv:2304.01797v1`, dated `2023-04-04`,
  `root.tex`); arXiv math.OC (2023)
- **Source Paper License:** CC0 1.0 Universal (CC0 1.0) Public Domain Dedication
  (https://creativecommons.org/publicdomain/zero/1.0/, legal code:
  https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties:** Provided as-is without warranties of any kind (Section 4(b) of
  CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice:** These Lean 4 modules in `Papers/arxiv_2304_01797/` and
  `Papers/arxiv_2304_01797/`, together with `README.md`, are an AI-generated
  mathematical formalization adapted from the source preprint, incorporating the two mathematical
  repairs documented in `## Formalization Notes`. No endorsement by or affiliation with
  the original authors or copyright holders is implied.

## Scope

- **Covered:** All formal theoretical content of Sections 2–4 and Appendices A–C of
  `root.tex`: problem (1), Assumptions 1–4, Definition 1 (KKT pairs), forward finite-difference
  gradient estimator, Lemma 1 (with segment-containment repair), local feasible sets and Theorem 1,
  Algorithm 1 (`SZO-LP`), Proposition 1, Lemma 2, Theorem 2 (monotone objective decrease,
  cluster-point existence, objective convergence, $\epsilon_k \to 0$, and finite termination for
  positive tolerance), Theorem 3 (KKT accumulation under LICQ), a non-degenerate 2D Euclidean
  witness verifying all assumptions and conclusions jointly, and compiling 1D Euclidean
  counterexamples for the two formalization notes.
- **Non-theorem sections:** Section 5 (Eq. (13)) is an empirical IEEE 30-bus Optimal Power Flow
  (OPF) benchmark run via `Matpower` and Matlab `linprog` comparing empirical timing/samples
  against `SZO-QQ`, `LB-SGD`, and Extremum Seeking; Remark 1 is qualitative comparison commentary;
  and Section 6 is a prose conclusion.

## Module Layout

All declarations live inside `namespace Papers.arxiv_2304_01797`.

| Module | LOC | Scope & Source Correspondence |
|:--- | ---: |:--- |
| [`Papers/arxiv_2304_01797/Defs.lean`](Papers/arxiv_2304_01797/Defs.lean) | 451 | Problem (1) (`feasibleSet`, `IsStrictlyFeasible`, `sublevelSet`, `nearActiveSet`), `toNonlinearProgram` equivalence, Assumptions 1–4 (`IsSzoSmooth`, `IsBoundedSublevel`, `HasLICQAt`), and Definition 1 (`IsKKTPair`, `isKKTPair_iff_isKKTPoint`) (`root.tex` §2, §4). |
| [`Papers/arxiv_2304_01797/Subproblems.lean`](Papers/arxiv_2304_01797/Subproblems.lean) | 570 | Finite-difference estimators (`coordVec`, `gradApprox`, `gradError`), Lipschitz aggregates (`lMax`, `mMax`, `mMaxConstraints`), radii (`nuStep`, `lStar`, `nuStar`), quadratic `localFeasibleSet` (convexity, closedness, compactness), `stepGamma`, and LP subproblem (`lpFeasibleSet`, `IsLPOpt`, `HasLPDescent`, `lpSolve`) (`root.tex` §2–§3.2). |
| [`Papers/arxiv_2304_01797/LocalFeasible.lean`](Papers/arxiv_2304_01797/LocalFeasible.lean) | 596 | Lemma 1 (`norm_gradError_le_of_segment`, `norm_gradError_nuStep_le_of_segment`), first-exit lemma along segments (`exists_firstExit_of_not_isStrictlyFeasible`), strict feasibility on $\overline{\mathcal{B}}_{l^*(x)}(x)$ (`isStrictlyFeasible_of_mem_closedBall_lStar`), safe finite-difference bound (`norm_gradError_nuStar_le`), Theorem 1 (`samples_isStrictlyFeasible_localFeasibleSet`, `isStrictlyFeasible_of_mem_localFeasibleSet`, `local_feasible_set_theorem`), and maximal ray step `betaMax` attainment (`add_betaMax_smul_mem_localFeasibleSet`) (`root.tex` §3.1, Eq. (8)). |
| [`Papers/arxiv_2304_01797/Algorithm.lean`](Papers/arxiv_2304_01797/Algorithm.lean) | 403 | Appendix A inheritance lemma (`hasLPDescent_of_le_quarter`), upper bound $\epsilon \le \|\nabla f_0(x)\|$ (`le_norm_grad_of_hasLPDescent`, `bddAbove_lpDescentEpsSet`), Proposition 1 (`eps_ge_one_eighth_sSup_of_not_hasLPDescent`), and Lemma 2 (`stepGamma_segment_isStrictlyFeasible`, `stepGamma_sufficient_decrease`) (`root.tex` §3.2, §4, Appendices A–B). |
| [`Papers/arxiv_2304_01797/Iteration.lean`](Papers/arxiv_2304_01797/Iteration.lean) | 428 | Algorithm 1 (`SZO-LP`) state machine (`szoLPStep`, `szoLPIter`, `iterPoint`, `iterEps`), branch characterizations (`szoLPStep_of_double`, `szoLPStep_of_halve`, `szoLPStep_of_move`), inductive invariants (`szoLPIter_invariant`, `iterPoint_mem_sublevelSet`), and iterate lower bound (`iterEps_ge_one_eighth_sSup_of_enterLine7`) (`root.tex` §3.2). |
| [`Papers/arxiv_2304_01797/Convergence.lean`](Papers/arxiv_2304_01797/Convergence.lean) | 470 | Non-doubling exit helper (`exists_first_nonDouble_ge`), Theorem 2 (`iter_obj_antitone`, `exists_clusterPt_iterPoint`, `tendsto_obj_of_mapClusterPt`, `tendsto_iterEps_zero`, `tools_for_convergence`), and finite termination (`exists_first_stop_of_epsMin_pos`) (`root.tex` §4, Algorithm 1 Line 2). |
| [`Papers/arxiv_2304_01797/KKTConvergence.lean`](Papers/arxiv_2304_01797/KKTConvergence.lean) | 347 | Theorem 3 (`exists_isKKTPair_of_hasLICQAt`) establishing KKT accumulation under LICQ (`HasLICQAt`) for both empty and nonempty active sets via Farkas duality and LICQ surjectivity (`root.tex` §4, Appendix C). |
| [`Papers/arxiv_2304_01797/Witnesses.lean`](Papers/arxiv_2304_01797/Witnesses.lean) | 383 | Joint non-degenerate `EuclideanSpace ℝ (Fin 2)` witness (`exists_joint_szoLP_fin2_witness`) with curved quadratic + linear constraints, uniform LICQ, Theorems 1–3, and explicit strictly complementary KKT point. |
| [`Papers/arxiv_2304_01797/ErrataCounterexamples.lean`](Papers/arxiv_2304_01797/ErrataCounterexamples.lean) | 674 | Compiling 1D Euclidean disproofs of Formalization Notes 1–2 (`exists_erratum1_lemma1_counterexample`, `exists_erratum1_prop1_counterexample`, `exists_erratum1_lemma2_and_thm2_counterexample`, `exists_erratum2_lemma1_segment_counterexample`). |
| [`Papers/arxiv_2304_01797/`](Papers/arxiv_2304_01797/) | 120 | Umbrella module re-exporting all nine paper modules. |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2304_01797
lake exe axioms --module Papers.arxiv_2304_01797
```
