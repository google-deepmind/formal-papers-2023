# Asynchronous Distributed Optimization via ADMM with Efficient Communication (`arXiv:2309.04585`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization (with standard axioms `propext`, `Classical.choice`, `Quot.sound`) of
*Asynchronous Distributed Optimization via ADMM with Efficient Communication* (`arXiv:2309.04585`,
staged 2023-09-08 source `main.tex`).

## Formalization Notes

The notes below record mathematical discrepancies identified during the Lean 4 formalization of the
compiled preprint *Asynchronous Distributed Optimization via ADMM with Efficient Communication*
(`arXiv:2309.04585`, staged source dated 2023-09-08, `main.tex`).
Every discrepancy below is backed by a compiling Lean 4 counterexample in
[`Errata.lean`](Papers/arxiv_2309_04585/Errata.lean) satisfying all standing and local assumptions of the compiled paper,
and amended theorems are proved in [`Algorithm.lean`](Papers/arxiv_2309_04585/Algorithm.lean).

---

### 1. Theorem 1: Linear Drift Under Fixed Asymmetric Quantization (`Δ = ε / 3`)

- **Source location**: `main.tex` (`arXiv:2309.04585`), Section 5.2,
  Theorem 1 (Eq. (27)) together with Algorithm 1 (Section 5.1) and Assumptions 2–3 (Section 5).
- **Note**: Theorem 1 asserts that for convex local cost functions $f_i : \mathbb{R}^p \to \mathbb{R}$ admitting a Lagrangian saddle point $(X^*, z^*, \lambda^*)$, the ergodic averages $(\bar{X}^{[k]}, \bar{z}^{[k]})$ of Algorithm 1 with fixed quantization level $\Delta = \epsilon / 3$ satisfy
  $$0 \le L(\bar{X}^{[k]}, \bar{z}^{[k]}, \lambda^*) - L(X^*, z^*, \lambda^*) \le \frac{1}{k}\left(\frac{1}{2\rho}\|\lambda^* - \lambda^{[0]}\|^2 + \frac{\rho}{2}\|X^* - z^{[0]}\|^2\right) + \mathcal{O}(2\Delta\sqrt{n})$$
  for every step $k \ge 1$. However, under fixed asymmetric floor quantization $q_\Delta^a(\xi) = \lfloor \xi / \Delta \rfloor$ and floor stopping $m_i \Delta$, persistent quantization bias can cause the dual and primal iterates to drift linearly in $k$, so that the ergodic Lagrangian gap grows as $\Theta(k)$ and is not bounded by any constant $\mathcal{O}(2\Delta\sqrt{n})$ as $k \to \infty$.
- **Lean counterexample**: `Papers.arxiv_2309_04585.counterexample_theorem1_linear_drift` in [`Errata.lean`](Papers/arxiv_2309_04585/Errata.lean).
  On the loopless complete digraph `completeLooplessFinTwo` on `Fin 2` ($n = 2$, $p = 1$) with $\epsilon = 3$, $\Delta = 1 = \epsilon / 3$, $\rho = 1$, and convex piecewise-linear costs
  $$f_0(x) = \tfrac{1}{10} x + \max(0, -\tfrac{1}{100} x), \qquad f_1(x) = -\tfrac{1}{10} x + \max(0, -\tfrac{1}{100} x),$$
  the tuple $(X^*, z^*, \lambda^*) = ((0, 3), (0, 3), (-0.1, 0.1))$ is a valid saddle point of `distLagrangian`. Starting from $(X^{[0]}, z^{[0]}, \lambda^{[0]}) = (0, 0, 0)$, the exact ADMM updates yield $z^{[k]} = (-k, -k)$ and $X^{[k+1]} = (-(k+1), -(k+1))$ for all $k \ge 2$, giving an ergodic Lagrangian gap growing linearly as $\Omega(k)$ and exceeding $\frac{1}{k} D_0 + C \cdot (2\Delta\sqrt{2})$ for every $C \in \mathbb{R}$ and sufficiently large $k$.
- **Amended statements**: In [`Algorithm.lean`](Papers/arxiv_2309_04585/Algorithm.lean), Theorem 1 holds cleanly under either an explicit iterate/multiplier bound (`Papers.arxiv_2309_04585.converge_alg1_bounded_inexact_tolerance`, `Papers.arxiv_2309_04585.converge_alg1_consensus_quasavco`), exact $\Pi_{\mathcal{C}_\varepsilon}$ projection (`Papers.arxiv_2309_04585.converge_alg1_exact`), or dynamically refined summable quantization errors (`Papers.arxiv_2309_04585.converge_alg1_summable_refinement`), where uniform boundedness follows unconditionally from a Lyapunov energy estimate.

---

### 2. Theorem 1 & Remark 1: $\mathcal{C}_\varepsilon$ vs $\mathcal{C}_0$ Projection Mismatch as $\Delta \to 0^+$

- **Source location**: `main.tex` (`arXiv:2309.04585`), Section 3 (Eq. (11), Eq. (13)), Section 5.1 (Remark 1), and Section 5.2 (Theorem 1 and dynamic refinement discussion).
- **Note**: The Lagrangian $L$ in Theorem 1 uses the indicator $g$ of the $\varepsilon$-tolerance set $\mathcal{C}_\varepsilon = \{z : \|z_i - z_j\| \le \varepsilon\}$, whereas Algorithm 2 computes an approximate network average targeting the exact consensus subspace $\mathcal{C}_0 = \{z : z_i = z_j\}$ rather than the Euclidean projection $\Pi_{\mathcal{C}_\varepsilon}$. Even if Algorithm 2 incurs zero averaging error relative to $\mathcal{C}_0$ and $\Delta \to 0^+$ (as allowed by Remark 1 for any $\Delta < \varepsilon / 2$ and discussed in Section 5.2), the discrepancy between the $\mathcal{C}_0$-optimum and the $\mathcal{C}_\varepsilon$-optimum leaves a strictly positive $\Theta(\varepsilon)$ residual in $L(\bar{X}^{[k]}, \bar{z}^{[k]}, \lambda^*) - L(X^*, z^*, \lambda^*)$ that does not vanish as $\Delta \to 0^+$.
- **Lean counterexample**: `Papers.arxiv_2309_04585.counterexample_theorem1_ceps_vs_c0` in [`Errata.lean`](Papers/arxiv_2309_04585/Errata.lean).
  On `Fin 2` ($p = 1$) with $\varepsilon = 1$, $\rho = 1$, and smooth strictly convex quadratic costs $f_0(x) = (x - 10)^2$ and $f_1(x) = (x + 10)^2$, the saddle point $(X^*, z^*, \lambda^*) = ((1/2, -1/2), (1/2, -1/2), (19, -19))$ satisfies `IsDistSaddlePoint`. For any consensus-valued sequence $z^{[k+1]} \in \mathcal{C}_0$ and any $k \ge 1$, the ergodic Lagrangian gap is at least $19$, exceeding $\frac{1}{k} D_0 + \max(0, C) \cdot (2\Delta\sqrt{2})$ for sufficiently small rational $\Delta \in (0, \varepsilon / 2)$ and large $k$.
- **Amended statements**: `Papers.arxiv_2309_04585.converge_alg1_exact` and `Papers.arxiv_2309_04585.converge_alg1_bounded_inexact_tolerance` use $\Pi_{\mathcal{C}_\varepsilon}$ (Eq. (20)) directly, while `Papers.arxiv_2309_04585.converge_alg1_consensus_quasavco` and `Papers.arxiv_2309_04585.converge_alg1_consensus_summable_refinement` formulate the consensus-averaging variant with respect to an exact-consensus $\mathcal{C}_0$ saddle point (`IsDistSaddlePoint f 0`).

---

### 3. Algorithm 2: Modular Trigger at $D \mathcal{B} = 1$ and Reception Placement Inside `while d_i > 1`

- **Source location**: `main.tex` (`arXiv:2309.04585`), Section 5.1, Algorithm 2 (Iteration Step 1 and Steps 3–4 / Step 4.4).
- **Statement discrepancies**:
  1. **Step 1 modular guard ($\eta \bmod (D \mathcal{B}) = 1$)**: For any strongly connected network with diameter $D = 1$ (such as a complete digraph on $n \ge 2$ nodes) and delay bound $\mathcal{B} = 1$, $D \mathcal{B} = 1$ so $\eta \bmod (D \mathcal{B}) = 0 \ne 1$ for every $\eta \in \mathbb{N}$; thus Step 1 never initializes $M_i$ or $m_i$, while Step 5 ($\eta \bmod (D \mathcal{B}) = 0$) triggers on every step.
  2. **Step 4.4 placed inside `while d_i > 1 do`**: After Step 3 sets $d_i = \xi_i$, Step 4.4 (receiving incoming delayed messages $c_j^{[\eta - r]}$) is written inside the `while d_i > 1` loop. Whenever a node's weight drops to $\xi_i = 1$ (for example after sending one piece at $\eta = 1$ while neighbors' messages experience positive delay $r = 1 \le \mathcal{B}$), `d_i > 1` is false on all subsequent iterations, so the node skips Step 4.4 and never incorporates incoming delayed messages.
- **Lean counterexamples**: `Papers.arxiv_2309_04585.counterexample_alg2_diam_delay_one` and `Papers.arxiv_2309_04585.counterexample_alg2_while_skips_receive` in [`Errata.lean`](Papers/arxiv_2309_04585/Errata.lean).
  The first witnesses `D.diam = 1` and `B = 1` on `completeLooplessFinTwo`, proving `η % (D.diam * B) ≠ 1` for all `η`. The second constructs a 2-node execution on `completeLooplessFinTwo` with $q_0 = 0, q_1 = 2$ and delay $r = 1 \le \mathcal{B} = 1$, showing both nodes reach $\xi_i = 1$ at $\eta = 1$, skip receiving the in-flight pieces at $\eta = 2$, lose half the network weight (`1 + 1 < 4`), and fail to converge to the true average.
- **Formalization note**: In [`Coordination.lean`](Papers/arxiv_2309_04585/Coordination.lean), deterministic splitting consensus (`SplitStep`) models message delivery (`SplitStep.deliver`) independently of node splitting (`SplitStep.splitSend`) so delayed packets are never dropped, and proves mass conservation, weight conservation, interval preservation, and the $< 2\Delta$ stopping error bound (`Papers.arxiv_2309_04585.quasavco_stop_error_bound`).

## Source & Attribution

- **Title**: Asynchronous Distributed Optimization via ADMM with Efficient Communication
- **Authors**: Apostolos I. Rikos, Wei Jiang, Themistoklis Charalambous, and Karl H. Johansson
- **Copyright**: Copyright © 2023 the authors (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2309.04585](https://arxiv.org/abs/2309.04585) (`arXiv:2309.04585v1`, staged source dated 2023-09-08)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) ([legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source paper and this formalization are provided without warranties of any kind, as set forth in Section 5 of CC BY 4.0 ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2309_04585/`, `Papers/arxiv-2309.04585/*.lean`, and `Papers/arxiv-2309.04585/README.md`) is an AI-generated adaptation and translation of the mathematical definitions, statements, and proofs from the source preprint into Lean 4. Repaired theorem statements and compiling counterexamples are documented in `## Formalization Notes`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization targets the compiled mathematical content of `main.tex`:

- **Covered**:
  - General two-block convex and inexact ADMM foundations and $O(1/N)$ ergodic convergence (`PaperLib.Optimization.ADMM`).
  - Directed graph communication network setup (`Digraph V`), scalar and Euclidean-vector asymmetric floor quantizers, $\varepsilon$-tolerance consensus set $\mathcal{C}_\varepsilon$, exact consensus subspace $\mathcal{C}_0$ and explicit Euclidean projection formula, indicator function, and distributed Lagrangian saddle points (`Preliminaries.lean`).
  - Asynchronous max/min consensus finite-time convergence at horizon $D \cdot \mathcal{B}$, deterministic splitting quantized average consensus (`QuAsAvCo`) mass/weight conservation, interval preservation, stopping error bounds ($< 2\Delta$ scalar, $\le 2\Delta\sqrt{p}$ vector), and tolerance selection $\Delta < \varepsilon / 2$ (`Coordination.lean`).
  - Nodewise-to-global ADMM reformulation, repaired ergodic $O(1/N)$ convergence theorems for `QuAsyADMM` (exact $\Pi_{\mathcal{C}_\varepsilon}$, bounded inexactness, exact-consensus QuAsAvCo, and dynamically refined summable quantization), Section 6 quadratic simulation objectives, and concrete 3-node 2D trajectory witnesses (`Algorithm.lean`).
  - Compiling Lean counterexamples for the mathematical discrepancies in Theorem 1 and Algorithm 2 (`Errata.lean` and `## Formalization Notes`).
- **Out of scope**:
  - Uncompiled draft appendix and biography blocks enclosed in `\begin{comment}...\end{comment}` in `main.tex`, which are excluded from the compiled preprint.
  - Probabilistic almost-sure finite-time termination analysis of Algorithm 2's randomized out-neighbor selection (cited in the preprint from Rikos–Hadjicostis–Johansson, *Automatica* 2022) and empirical numerical simulation plots in Section 6 (modeled mathematically via `simQuadCost` and deterministic trajectory witnesses).

## Section-to-Module Mapping

| Source Section / Item | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| General ADMM Preliminaries (Eqs. (1)–(5)) | `PaperLib.Optimization.ADMM` | `ADMM.admmLagrangian`, `ADMM.IsAdmmSaddlePoint`, `ADMM.exact_admm_ergodic_rate`, `ADMM.inexact_admm_bounded_rate`, `ADMM.summable_inexact_admm_rate` |
| Sections 2–3 & 5: Quantizers, Consensus Set $\mathcal{C}_\varepsilon$, Indicator, Lagrangian (Eq. (6), Eq. (11), Eq. (13), Eq. (16)) | [`Preliminaries.lean`](Papers/arxiv_2309_04585/Preliminaries.lean) | `Papers.arxiv_2309_04585.asymQuant`, `Papers.arxiv_2309_04585.asymQuantVec`, `Papers.arxiv_2309_04585.consensusToleranceSet`, `Papers.arxiv_2309_04585.exactConsensusSet`, `Papers.arxiv_2309_04585.nearestPointProj_exactConsensusSet_eq`, `Papers.arxiv_2309_04585.distLagrangian`, `Papers.arxiv_2309_04585.IsDistSaddlePoint` |
| Sections 4.2 & 5.1: Asynchronous Max/Min Consensus, QuAsAvCo Invariants, Remark 1 (Eq. (15), Algorithm 2, Remark 1) | [`Coordination.lean`](Papers/arxiv_2309_04585/Coordination.lean) | `Papers.arxiv_2309_04585.IsAsyncMaxConsensus`, `Papers.arxiv_2309_04585.asyncMaxConsensus_converges`, `Papers.arxiv_2309_04585.asyncMinConsensus_converges`, `Papers.arxiv_2309_04585.SplitStep`, `Papers.arxiv_2309_04585.quasavco_stop_error_bound`, `Papers.arxiv_2309_04585.mem_consensusToleranceSet_of_div_three` |
| Sections 5.1–5.2 & 6: QuAsyADMM, Amended Theorem 1, Quadratic Simulation Model (Algorithm 1, Theorem 1, Eq. (28)) | [`Algorithm.lean`](Papers/arxiv_2309_04585/Algorithm.lean) | `Papers.arxiv_2309_04585.isNodewiseXMin_iff_isAdmmXMin`, `Papers.arxiv_2309_04585.converge_alg1_exact`, `Papers.arxiv_2309_04585.converge_alg1_bounded_inexact_tolerance`, `Papers.arxiv_2309_04585.converge_alg1_consensus_quasavco`, `Papers.arxiv_2309_04585.converge_alg1_summable_refinement`, `Papers.arxiv_2309_04585.simQuadCost`, `Papers.arxiv_2309_04585.cycle3_simQuad_joint_witness` |
| Theorem 1 & Algorithm 2 Discrepancies | [`Errata.lean`](Papers/arxiv_2309_04585/Errata.lean) | `Papers.arxiv_2309_04585.counterexample_theorem1_linear_drift`, `Papers.arxiv_2309_04585.counterexample_theorem1_ceps_vs_c0`, `Papers.arxiv_2309_04585.counterexample_alg2_diam_delay_one`, `Papers.arxiv_2309_04585.counterexample_alg2_while_skips_receive` |
| Top-level umbrella | [`Papers/arxiv_2309_04585/`](Papers/arxiv_2309_04585/) | Re-exports `Preliminaries`, `Coordination`, `Algorithm`, and `Errata` |

## Verification

- Built and linted via `lake build` and `lake exe runLinter --no-build` with zero warnings and zero `sorry`.
- Axiom audit via `lake exe axioms --module 'Papers.arxiv_2309_04585'` confirms every declaration depends only on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
