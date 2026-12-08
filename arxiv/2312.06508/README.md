# Asynchronous Distributed Optimization with Delay-Free Parameters (`arXiv:2312.06508v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of all mathematical definitions, assumptions, lemmas, propositions,
theorems, remarks, algorithms, and appendix proofs from Xuyang Wu, Changxin Liu, Sindri Magnusson,
and Mikael Johansson, *"Asynchronous Distributed Optimization with Delay-free Parameters"*,
`arXiv:2312.06508v2` (source: `arxiv.tex`, submitted 2023-12-11,
updated 2024-11-06).

## Source & Attribution

- **Title**: *Asynchronous Distributed Optimization with Delay-free Parameters*
- **Author(s)**: Xuyang Wu, Changxin Liu, Sindri Magnusson, Mikael Johansson
- **Copyright**: Copyright © 2023 Xuyang Wu, Changxin Liu, Sindri Magnusson, Mikael Johansson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.06508 (`arXiv:2312.06508v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Verification Scope

All results in `Papers.arxiv_2312_06508` and its supporting library module
`PaperLib.Optimization.FirstOrder.AsynchronousIteration` are verified with zero `sorry`s
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Covered mathematical scope**:
  - **Section II & Appendices A–C** (`MixingMatrix`, `Objectives`, `Defs`, `OptimalityGap`):
    connected undirected graph assumption (Assumption 1), averaging matrices (Definition 1),
    Metropolis and lazy Metropolis matrices, spectral-gap consensus bounds, synchronous Prox-DGD
    fixed-point equivalences, optimality-gap bounds under general convex assumptions
    (Assumptions 2–3, Lemma 1) and stronger regularity/coercivity/identical-regularizer assumptions
    (Assumptions 4–5, Lemma 2), and least-squares penalized-minimizer existence (Appendix A, with
    both `2 A^T b` and `A^T b` range membership verified).
  - **Section III & Appendices D–G** (`AsyncProxDgd`, `TopologyRemark`, `TimeVaryingAsync`, `AdaptiveStepDefs`, `AdaptiveStepProxDgd`, `AdaptiveBacktracking`, `AsynchronousIteration`):
    asynchronous Prox-DGD convergence under total asynchrony (Assumptions 6–7, Theorem 1, via
    Feyzmahdavian–Johansson Theorem 23 in Lemma 4) and partial asynchrony (Assumption 8, Theorem 2,
    via Bertsekas–Tsitsiklis Proposition 7.2.3 in Proposition 1 and Lemmas 5–6), the network-topology
    midpoint analysis (Remark: reduced rate, Metropolis minimum diagonal weight, and $\beta(K_n) = 0$),
    time-varying asynchronous block iterations (`asyncIterTV`), adaptive-step asynchronous Prox-DGD
    convergence and finite-termination back-tracking (Theorem 3, Appendix F), plus delay-adaptive
    epoch bounds (Theorem 4, Appendix G: worst-case lower bound, best-case cyclic
    zero-delay bound, and repaired epoch-interval shrinkage).
  - **Section IV & Appendices H–K** (`AsyncDgdAtc`): asynchronous DGD-ATC fixed-point existence
    and optimality gap (Lemma 3), convergence under total asynchrony (Theorem 5), partial
    asynchrony (Theorem 6), delay adaptivity (Theorem 7), and step-size / contraction-rate
    dominance over Prox-DGD (`dgdAtcRate ≤ proxDgdRate`).
  - **Joint non-vacuity and statement-note counterexamples** (`WitnessSetup`, `NonVacuityWitnesses`, `ErrataCounterexamples`, `ShrinkErrorCounterexample`):
    concrete $K_2$ witnesses jointly inhabiting all standing assumptions and headline theorems
    (`joint_nonvacuity_witness`, `witness_main_theorems_instantiated`,
    `joint_nonvacuity_adaptStep_witness`, `witness_adaptStep_instantiated`, including Theorem 3
    adaptive steps and back-tracking), together with formal counterexamples for the four minor
    statement notes below.
- **Out-of-scope empirical material**: Delay histograms and empirical/numerical experiment plots
  (Figures 1–7 in Sections I, III-C, and V) are empirical plots outside the formalization scope.

## Formalization Notes

Four minor mathematical discrepancies were observed in `arxiv.tex`
(`arXiv:2312.06508v2`); each has a verified counterexample and a sharp repair in Lean 4 under
standard Lean axioms (note: the v1 factor-of-2 discrepancy in Appendix A
was corrected by the authors in v2 at `arxiv.tex:1294`, so `leastSquares_normalEq_mem_range` and
`asmOptSolExist_of_leastSquares` now hold unconditionally as written):

1. **DGD-ATC Contraction Rate Range (Eq. (25), Section IV-B, Theorem 6, `arxiv.tex:1124`, `arXiv:2312.06508v2`)**:
   Theorem 6 writes
   $\hat{\rho} = \sqrt{1 - \alpha \min_{i \in \mathcal{V}} (\mu_i (2 - \alpha L_i))} \in (0, 1)$.
   When $\mu_i = L_i$ and $\alpha = 1 / L_i \in (0, 2 / L_i)$, one has $\alpha \mu_i (2 - \alpha L_i) = 1$,
   so $\hat{\rho} = 0$ is attained under all standing assumptions of Lemma 3 and Theorem 6; the exact
   range is $\hat{\rho} \in [0, 1)$.
   - Sharp repair: `Papers.arxiv_2312_06508.dgdAtcRate_mem_Ico` (`AsyncDgdAtc.lean`).
   - Counterexample witness: `Papers.arxiv_2312_06508.erratum_dgdAtcRate_zero_attained`
     (`ErrataCounterexamples.lean`), constructing an explicit $K_2$ instance ($f_i(x) = \frac{1}{2}\|x\|^2$,
     $h_i \equiv 0$, $L_i = \mu_i = 1$, $\alpha = 1$) satisfying all assumptions of Theorem 6 with
     `dgdAtcRate L μ α = 0`.
2. **Adaptive-Step Proximal Operator Scaling (Eqs. (12) and (32), Section III-B, Theorem 3, and Appendix F, `arxiv.tex:763, 766–773, 1728, 1738, 1742–1743`, `arXiv:2312.06508v2`)**:
   Equations (12) and (32) write $\mathrm{prox}_{\alpha h_i}$
   for the adaptive step, whereas the subgradient optimality identities in Appendix F
   (`arxiv.tex:1742–1743`) use $\gamma_i \alpha (\nabla f_i(x_i) + g_i^+)$ with $g_i^+ \in \partial h_i(x_i^+)$,
   which corresponds to the scaled operator $\mathrm{prox}_{\gamma_i \alpha h_i}$ (`adaptProxDgdBlockStep`).
   When $h_i \not\equiv 0$ and $\gamma_i \ne 1$, the literal unscaled update (`asyncAdaptProxDgdLiteralIter`)
   does not preserve the synchronous Prox-DGD fixed-point set.
   - Sharp repair: `Papers.arxiv_2312_06508.tendsto_asyncAdaptProxDgdIter_of_totalAsync` and
     `Papers.arxiv_2312_06508.tendsto_and_norm_asyncAdaptProxDgdIter_sub_le_of_partialAsync`
     (`AdaptiveStepProxDgd.lean`), plus exact agreement of the literal update when $h_i \equiv 0$
     (`Papers.arxiv_2312_06508.tendsto_and_norm_asyncAdaptProxDgdLiteralIter_zeroReg`).
   - Counterexample witness: `Papers.arxiv_2312_06508.erratum_adaptStep_unscaledProx_not_fixedPt`
     (`ErrataCounterexamples.lean`), on $K_2$ with $f_i(x) = \frac{1}{2}x^2$, $h_i(x) = x$, $\alpha = 1$,
     and $\gamma_i^k = 1/4$: all hypotheses of Theorem 3 hold, yet the literal iterates converge to
     $(-4, -4)$ rather than the unique Prox-DGD fixed point $(-1, -1)$ and violate the linear rate at $k = 4$.
3. **Per-Epoch Interval Contraction Inequality (Eq. (14), Section III-C, Theorem 4, `arxiv.tex:879, 930–936`, `arXiv:2312.06508v2`)**:
   Theorem 4 asserts both Eq. (14)
   ($\|\mathbf{x}^k - \mathbf{x}^\star\|_\infty^b \le \rho \|\mathbf{x}^{k^m} - \mathbf{x}^\star\|_\infty^b$
   for all $k \ge k^{m+1}$) and $\|\mathbf{x}^k - \mathbf{x}^\star\|_\infty^b \le \rho^m \|\mathbf{x}^0 - \mathbf{x}^\star\|_\infty^b$
   for $k \ge k^m$. The global $\rho^m$ bound holds unconditionally (`norm_asyncProxDgdIter_sub_le_of_delayEpoch`),
   and Eq. (14) holds at $m = 0$ (`norm_asyncProxDgdIter_sub_le_zero_of_delayEpoch_one`).
   However, for $m \ge 1$, node updates occurring within $[k^m, k^{m+1})$ can still access iterates prior to
   $k^m$; the sharp valid step-by-step inequality replaces $\|\mathbf{x}^{k^m} - \mathbf{x}^\star\|_\infty^b$
   by $\max_{t \in [k^m, k]} \|\mathbf{x}^t - \mathbf{x}^\star\|_\infty^b$.
   - Sharp repair: `Papers.arxiv_2312_06508.norm_asyncProxDgdIter_sub_le_sup_delayEpoch` and
     `Papers.arxiv_2312_06508.exists_mem_Icc_norm_asyncProxDgdIter_sub_le_delayEpoch` (`AsyncProxDgd.lean`).
   - Counterexample witness: `Papers.arxiv_2312_06508.erratum_shrinkErrorAdapt_counterexample`
     (`ShrinkErrorCounterexample.lean`), constructing a $(2, 2)$-partially asynchronous $K_2$ trajectory with
     $k^1 = 2$, $k^2 = 4$, $\mathbf{x}^2 = \mathbf{0}$, and $\mathbf{x}^4 = (5/2, 0) \ne \mathbf{0}$.
4. **DGD-ATC Positive-Definiteness Requirement in Lemma 3 (Section IV & Appendix H, `arxiv.tex:1027, 1044–1046, 1104, 1806, 1837`, `arXiv:2312.06508v2`)**:
   In v2, the authors moved the assumption $W \succ \mathbf{0}$ from the Section IV introduction to
   Section IV-B (`arxiv.tex:1104`), after Lemma 3, even though
   the proof in Appendix H (`arxiv.tex:1806, 1837`) still relies on
   $\mathbf{W}^{-1}$ and $W \succ \mathbf{0}$. Without $W \succ \mathbf{0}$, Lemma 3 fails on $K_2$ with
   the averaging matrix $w_{ii} = 1/4$, $w_{ij} = 3/4$ ($i \ne j$), $f_0(x) = \frac{1}{2}(x - 1)^2$,
   $f_1(x) = \frac{1}{2}(x + 1)^2$, and $h_i \equiv 0$: for $\alpha = 3$ DGD-ATC has no fixed points,
   and even at $\alpha = 1 \in (0, 2/\max_i L_i)$ the fixed point $\mathbf{x}^\star = (-1/2, 1/2)$
   violates $F(\mathbf{x}^\star) \le F_{\mathrm{opt}}$ ($9/4 > 1$).
   - Sharp repair: `Papers.arxiv_2312_06508.dgdAtc_fixedPoints_nonempty` and
     `Papers.arxiv_2312_06508.dgdAtc_optimalityGap` (`AsyncDgdAtc.lean`) retain `(hPD : W.PosDef)`.
   - Counterexample witness: `Papers.arxiv_2312_06508.erratum_dgdAtc_without_posDef`
     (`ErrataCounterexamples.lean`).

## Module Map

| Module | Contents |
| :--- | :--- |
| `PaperLib/Optimization/FirstOrder/AsynchronousIteration.lean` | Paper-independent asynchronous block fixed-point iteration framework (causal schedules, block pseudo-contractions, total/partial asynchrony, realized delay epochs) |
| `Papers/arxiv_2312_06508/` | Root module importing all 15 paper submodules |
| `Papers/arxiv_2312_06508/MixingMatrix.lean` | `LocalSpace`, `NetState`, `blockMaxNorm`, `consensusProj`, `IsAveragingMatrix`, `metropolisMatrix`, `lazyMatrix`, `mixingBeta`, `mixOp`, spectral bounds |
| `Papers/arxiv_2312_06508/Objectives.lean` | `netObj`, `consensusObj`, `penalizedObj`, `atcSmoothObj`, `proxDgdOp`, `dgdAtcOp`, proximal and gradient identities |
| `Papers/arxiv_2312_06508/Defs.lean` | `asyncProxDgdIter`, `asyncDgdAtcIter`, `delayEpoch`, `realizedEpochCount`, assumption predicates (Assumptions 2–8), step-size rules, contraction factors |
| `Papers/arxiv_2312_06508/OptimalityGap.lean` | Synchronous Prox-DGD fixed-point equivalences, Lemma 1, Lemma 2, Appendix A least-squares existence |
| `Papers/arxiv_2312_06508/AsyncProxDgd.lean` | Lemmas 4–6, Proposition 1, Theorems 1, 2, 4, worst-case and best-case epoch bounds, repaired epoch-interval shrinkage |
| `Papers/arxiv_2312_06508/TopologyRemark.lean` | Network-topology midpoint Remark (`arxiv.tex:751–758`), Metropolis minimum diagonal weight, $\beta(K_n) = 0$, monotonicity |
| `Papers/arxiv_2312_06508/TimeVaryingAsync.lean` | Time-varying asynchronous block iteration (`asyncIterTV`) and total/partial asynchrony convergence bounds |
| `Papers/arxiv_2312_06508/AdaptiveStepDefs.lean` | Adaptive-step Prox-DGD block operators (`adaptProxDgdBlockStep`, `adaptProxDgdLiteralBlockStep`), `localSecantLip`, `adaptStepCond`, `adaptStepRate`, zero-regularizer equivalence |
| `Papers/arxiv_2312_06508/AdaptiveStepProxDgd.lean` | Adaptive-step Prox-DGD convergence under total and partial asynchrony (Theorem 3, including zero-regularizer literal form) |
| `Papers/arxiv_2312_06508/AdaptiveBacktracking.lean` | Adaptive-step back-tracking rule (`backtrackUpdate`) and finite-termination guarantee (`exists_backtrack_adaptStepCond`) |
| `Papers/arxiv_2312_06508/AsyncDgdAtc.lean` | Lemma 3, Theorems 5–7, DGD-ATC vs Prox-DGD step-size and contraction comparisons |
| `Papers/arxiv_2312_06508/WitnessSetup.lean` | Shared $K_2$ graph, Metropolis/lazy matrices, alternating delayed schedule, and adaptive step-condition helper |
| `Papers/arxiv_2312_06508/NonVacuityWitnesses.lean` | Joint non-vacuity witnesses on $K_2$ (`witness_bounded_opt_zeroReg`, `witness_delayEpoch_finite`, `witness_leastSquares_nonStrongConvex_instantiated`, `joint_nonvacuity_witness`, `witness_main_theorems_instantiated`, `joint_nonvacuity_adaptStep_witness`, `witness_adaptStep_instantiated`) |
| `Papers/arxiv_2312_06508/ErrataCounterexamples.lean` | Formal counterexamples for Eq. (25) (`erratum_dgdAtcRate_zero_attained`), Eqs. (12) and (32) (`erratum_adaptStep_unscaledProx_not_fixedPt`), and Lemma 3 without $W \succ \mathbf{0}$ (`erratum_dgdAtc_without_posDef`) |
| `Papers/arxiv_2312_06508/ShrinkErrorCounterexample.lean` | Formal counterexample for Eq. (14) (`erratum_shrinkErrorAdapt_counterexample`) |
