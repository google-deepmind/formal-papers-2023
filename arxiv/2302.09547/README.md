# Energy Consumption Minimization in Secure Multi-antenna UAV-assisted MEC Networks with Channel Uncertainty

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Weihao Mao, Ke Xiong, Yang Lu, Pingyi Fan, and Zhiguo Ding, *"Energy
Consumption Minimization in Secure Multi-antenna UAV-assisted MEC Networks with Channel
Uncertainty"*, `arXiv:2302.09547v1` (compiled source
`UAV_MEC_save.tex`), under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Energy Consumption Minimization in Secure Multi-antenna UAV-assisted MEC Networks with Channel Uncertainty*
- **Author(s)**: Weihao Mao, Ke Xiong, Yang Lu, Pingyi Fan, Zhiguo Ding
- **Copyright**: Copyright © 2023 Weihao Mao, Ke Xiong, Yang Lu, Pingyi Fan, Zhiguo Ding (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.09547 (`arXiv:2302.09547v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized mathematical definitions, trajectory reachability/stitching guarantees, reformulation
equivalences, convexity proofs, asymptotic complexity bounds, concrete non-degenerate 4-antenna
witnesses, Weierstrass attainment proofs, and Algorithm 1 convergence theorems are proved in Lean 4
under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) using canonical shared
carriers from `Mathlib`, `TauCeti`, and `PaperLib` (including
`PaperLib.Optimization.Conic.ComplexSLemma`, itself proved under standard Lean axioms).

This formalization covers all analytical content of Sections II and III together with the fixed
time-slot scheduling dominance remark of Section IV (`IsFixedTimeSlotP1`). Numerical simulation
plots and benchmark tables in Section IV (Figures 4–9 and Table I) are empirical experiments rather
than mathematical theorems and are outside the formalization scope.

Three minor statement discrepancies in `arXiv:2302.09547v1` (the omitted Slater condition in
Lemma 1, the cross-reference typo `(\ref{31c})` vs. `(\ref{32c})` in $\mathbf{P}_5$, and the
omitted $0 < v_2$ guard in Eq. `(43)` / $\mathbf{P}_6$ / $\mathbf{P}_7$ / Proposition 2) are
documented with compiling counterexamples and proved repairs in
[Formalization Notes](#formalization-notes).

## Module Map

- [`Papers/arxiv_2302_09547/`](Papers/arxiv_2302_09547/): root export module.
- [`SystemModel.lean`](Papers/arxiv_2302_09547/SystemModel.lean): Section II UAV trajectory, reachability and multi-slot
  trajectory stitching, rotary-wing propulsion power, UPA Kronecker LoS steering vectors, bounded
  channel-error ellipsoids, computation/offloading/SINR models, Problem $\mathbf{P}_1$, and
  Section IV fixed time-slot benchmark dominance.
- [`ProblemStages.lean`](Papers/arxiv_2302_09547/ProblemStages.lean): Section III decision carriers, objectives
  `tau1`–`tau3`, first-order Taylor surrogates `chi1`–`chi5`, and feasibility predicates
  `IsFeasibleP2`–`IsFeasibleP7`.
- [`SdrSProcedure.lean`](Papers/arxiv_2302_09547/SdrSProcedure.lean): Section III.1 quadratic expansions, SDR relaxation
  $\mathbf{P}_1 \to \mathbf{P}_2$, rank-one recovery, Lemma 1 (complex $\mathcal{S}$-procedure
  and Slater counterexample), Proposition 1, and exact equivalence $\mathbf{P}_2 \leftrightarrow
  \mathbf{P}_3$.
- [`ConvexReformulation.lean`](Papers/arxiv_2302_09547/ConvexReformulation.lean): Section III.2 reformulations
  $\mathbf{P}_3 \leftrightarrow \mathbf{P}_4 \leftrightarrow \mathbf{P}_5 \leftrightarrow
  \mathbf{P}_6$, first-order Taylor bounds and $\mathbf{P}_7 \to \mathbf{P}_6$ inner
  approximation, plus counterexamples for the $\mathbf{P}_5$ typo and unconstrained $v_2$.
- [`ConvexityP7.lean`](Papers/arxiv_2302_09547/ConvexityP7.lean): real vector-space structure on `ScheduleP6` and
  convexity of the feasible set and objective of Problem $\mathbf{P}_7$.
- [`WitnessAndComplexity.lean`](Papers/arxiv_2302_09547/WitnessAndComplexity.lean): Section III.3 interior-point complexity
  `O` / `Θ` asymptotics and a concrete non-degenerate `2 × 2` UPA network (`K = M = N = 2`)
  jointly inhabiting Problems $\mathbf{P}_1$–$\mathbf{P}_7$ and `IsFixedTimeSlotP1`.
- [`AlgorithmConvergence.lean`](Papers/arxiv_2302_09547/AlgorithmConvergence.lean): Section III.3 Algorithm 1, Proposition 2
  monotone convergence and finite-step `ε`-stopping, unconstrained-$v_2$ unboundedness and
  divergence counterexamples, Weierstrass attainment of $\mathbf{P}_7$ iterates, end-to-end SDR/SCA
  bounds, and concrete network convergence instantiation.

## Build & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2302_09547'
lake exe axioms --module 'Papers.arxiv_2302_09547'
```

## Formalization Notes

All references below refer to the compiled LaTeX source
`UAV_MEC_save.tex` of `arXiv:2302.09547v1`.

1. **Omitted Slater strict feasibility condition in Lemma 1 (`UAV_MEC_save.tex:472–491`,
   Section III.1)**
   - **Printed statement**: Lemma 1 asserts the bidirectional equivalence between the complex
     quadratic implication
     $\mathbf{x}^H \mathbf{F}_1 \mathbf{x} + 2 \operatorname{Re}\{\mathbf{g}_1^H \mathbf{x}\} + h_1 \le 0 \implies \mathbf{x}^H \mathbf{F}_2 \mathbf{x} + 2 \operatorname{Re}\{\mathbf{g}_2^H \mathbf{x}\} + h_2 \le 0$
     and the existence of $\lambda \ge 0$ satisfying the homogenized Hermitian block LMI
     without assuming Slater's strict feasibility condition
     $\exists \mathbf{x}_0,\ \mathbf{x}_0^H \mathbf{F}_1 \mathbf{x}_0 + 2 \operatorname{Re}\{\mathbf{g}_1^H \mathbf{x}_0\} + h_1 < 0$.
   - **Counterexample**:
     `Papers.arxiv_2302_09547.lemma1_counterexample_without_slater`
     (`Papers/arxiv_2302_09547/SdrSProcedure.lean`) exhibits Hermitian data on `AntennaIdx 2 2`
     ($\mathbf{F}_1 = \mathbf{I}$, $\mathbf{g}_1 = \mathbf{0}$, $h_1 = 0$, $\mathbf{F}_2 = \mathbf{0}$,
     $\mathbf{g}_2 = \frac{1}{2} e_{(0,0)}$, $h_2 = 0$) where the quadratic implication holds for all
     $\mathbf{x}$ (forcing $\mathbf{x} = \mathbf{0}$), yet no $\lambda \ge 0$ satisfies the block
     LMI.
   - **Formalization repair**: `Papers.arxiv_2302_09547.lemma1_iff` includes the standard
     Slater strict feasibility hypothesis, while `lemma1_of_lmi` establishes the unconditional
     sufficiency direction without Slater. In every channel-uncertainty application in Section III.1
     (`guOffload_rescaledEllipsoid_iff_lmi`, `guSinr_rescaledEllipsoid_iff_lmi`,
     `eveSecrecy_rescaledEllipsoid_iff_lmi`, `uavOffload_rescaledEllipsoid_iff_lmi`), Slater strict
     feasibility holds automatically at $\bar{\mathbf{e}} = \mathbf{0}$ because $-d^2 < 0$ when
     $H > 0$.

2. **Constraint cross-reference typo in Problem $\mathbf{P}_5$ (`UAV_MEC_save.tex:726`,
   Eq. , Section III.2)**
   - **Printed statement**: The constraint list of Problem $\mathbf{P}_5$ lists `(\ref{31c})` a
     second time alongside `(\ref{40c})` instead of the eavesdropper secrecy LMI `(\ref{32c})`
     (which appears in Problems $\mathbf{P}_4$, $\mathbf{P}_6$, and $\mathbf{P}_7$).
   - **Counterexample**:
     `Papers.arxiv_2302_09547.exists_isFeasibleP5RawTypo_not_isFeasibleP4`
     (`Papers/arxiv_2302_09547/ConvexReformulation.lean`) constructs a physical 4-antenna
     `Network 2 2 2 2 2` with positive task bits ($I_k = 1$) and a schedule satisfying the literal
     printed constraint list (`IsFeasibleP5RawTypo`) whose projection violates `IsFeasibleP4`
     because `lmiBlockEveSecrecy` fails positive semidefiniteness.
   - **Formalization repair**: `IsFeasibleP5` replaces the duplicate `(\ref{31c})` entry with
     `(\ref{32c})` (`lmi_eve_secrecy`), restoring exact equivalence $\mathbf{P}_4 \leftrightarrow
     \mathbf{P}_5$ (`isFeasibleP4_of_isFeasibleP5`, `exists_isFeasibleP5_of_isFeasibleP4_pos`).

3. **Omitted positivity guard $v_2 > 0$ in Eq. `(43)`, Problems $\mathbf{P}_6$ and $\mathbf{P}_7$,
   and Proposition 2 (`UAV_MEC_save.tex:743, 810, 866–871`, Sections III.2–III.3)**
   - **Printed statement**: Replacing `(\ref{42d})` by
     $v_2^2 + \|\mathbf{q}[n] - \mathbf{q}[n-1]\|^2 / (v_0^2 \Delta_{\mathrm{T}}^2) \ge 1 / v_2^2$
     in `(43)` and `(46)` omits the branch condition $v_2 > 0$ coming from the positive square root
     in the induced hover power.
   - **Counterexamples**:
     - `Papers.arxiv_2302_09547.exists_isFeasibleP6UnconstrainedV2_tau3_neg`
       (`Papers/arxiv_2302_09547/ConvexReformulation.lean`) exhibits a physical 4-antenna
       `Network 2 2 2 2 2` ($I_k = 1$) and a schedule satisfying `IsFeasibleP6UnconstrainedV2`
       with strictly negative objective `tau3 net L < 0`.
     - `Papers.arxiv_2302_09547.prop2_counterexample_without_v2_pos`
       (`Papers/arxiv_2302_09547/AlgorithmConvergence.lean`) exhibits a physical 4-antenna
       `Network 2 2 2 2 2` sequence of consecutive `IsFeasibleP7UnconstrainedV2` iterates with
       $v_2[i] = -(i + 10)$ along which `tau3 concreteNet (seq i) → -∞`, violating both
       nonnegativity and convergence in Proposition 2.
     - `Papers.arxiv_2302_09547.unconstrainedP7_not_bddBelow_without_v2_pos`
       (`Papers/arxiv_2302_09547/AlgorithmConvergence.lean`) shows further that around a feasible
       `IsFeasibleP6UnconstrainedV2` point with $v_2 = -10$, the unconstrained subproblem
       `IsFeasibleP7UnconstrainedV2` is unbounded below (`¬ BddBelow`), so no optimal iterate
       exists without $0 < v_2$.
   - **Formalization repair**: `IsFeasibleP6` and `IsFeasibleP7` include `0 < L.v2`, restoring the
     exact $\mathbf{P}_5 \leftrightarrow \mathbf{P}_6$ equivalence
     (`tau2_le_tau3_of_isFeasibleP6`, `sInf_tau3_isFeasibleP6_eq_sInf_tau2_isFeasibleP5`),
     convexity of Problem $\mathbf{P}_7$ (`convex_isFeasibleP7`), nonnegativity of `tau3`
     (`tau3_nonneg_of_isFeasibleP6`), Weierstrass attainment (`exists_isOptimalP7_of_isFeasibleP6`),
     and monotone convergence of Algorithm 1 (`prop2_tau3_converges`, `prop2_eps_stopping`).
