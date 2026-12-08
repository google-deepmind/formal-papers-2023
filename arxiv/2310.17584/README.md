# A minimax optimal control approach for robust neural ODEs (`arXiv:2310.17584`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Cristina Cipriani, Alessandro Scagliotti, and Tobias Wöhrer, *"A minimax optimal control approach for robust neural ODEs"* (`arXiv:2310.17584`).

## Formalization Notes

The notes below record minor mathematical discrepancies identified while formalizing Cristina Cipriani, Alessandro Scagliotti, and Tobias Wöhrer, *"A minimax optimal control approach for robust neural ODEs"* (`arXiv:2310.17584`, `root.tex`).

### 1. Sign in the Backward Adjoint Differential Equation (`Eq. (7)`, `root.tex:260`)

- **Compiled statement**: In `Theorem 1` (`\label{thm:pmpfinite}`, Equation `\eqref{eq:pmp_covect}`, `root.tex`, line 260), the adjoint covector trajectory $p_i^j : [0, T] \to (\mathbb{R}^d)^*$ is stated to satisfy
  $$\dot{p}_i^j(t) = p_i^j(t)\,\nabla_x F(\bar{x}_i^j(t), \bar{u}(t)) \quad \text{a.e. } t \in [0, T], \qquad p_i^j(T) = -\frac{1}{M}\gamma_i^j\,\nabla_x g_i(\bar{x}_i^j(T)).$$
- **Note**: The minus sign on the right-hand side of the adjoint differential equation is omitted. Both the backward Euler update in `Algorithm 1` (`root.tex`, line 577: $P(t_{n-1}) \gets P(t_n) + \Delta t\, P(t_n)\cdot \nabla_X \mathcal{F}(X(t_n), u^k(t_n))$, corresponding to $(P(t_n) - P(t_{n-1}))/\Delta t = -P(t_n)\cdot \nabla_X \mathcal{F}$) and the backward adjoint duality identity used in the proof of `Theorem 1` require the standard Pontryagin adjoint equation
  $$\dot{p}_i^j(t) = -p_i^j(t)\,\nabla_x F(\bar{x}_i^j(t), \bar{u}(t)).$$
- **Counterexample (`Papers.arxiv_2310_17584.not_isMinimaxPMPExtremalUnrepaired_counterexample`)**: Take $M = 1$, $N = 1$, $d = 2$, $m = 2$, $T = \pi/2$, linear rotational neural ODE dynamics $F((x_1, x_2), (\omega_1, \omega_2)) = (-x_2 + \omega_1,\, x_1 + \omega_2)$, compact control set $U = [-1, 0] \times \{0\}$, initial state $x^0 = (1, 0)$, zero perturbation $\alpha = 0$, and convex $C^1$ lower-bounded terminal cost $g(x) = \frac{1}{2}\|x - (0, 2)\|_2^2$. The constant control $\bar{u}(t) = (0, 0)$ generates $\bar{x}(t) = (\cos t, \sin t)$ with terminal state $\bar{x}(\pi/2) = (0, 1)$, and every admissible trajectory satisfies $x_2(\pi/2) \le 1$, so $(\bar{u}, \bar{x})$ is a global (and strong local) minimizer (`isStrongLocalMin_rotCounterexample`). Under the literal sign in `\eqref{eq:pmp_covect}` ($\dot{p} = +D_x F^* p$) with $p(\pi/2) = -\nabla g(0, 1) = (0, 1)$, the unique solution is $p(t) = (-\cos t, \sin t)$, for which $H(\bar{x}(t), p(t), (-1, 0)) - H(\bar{x}(t), p(t), (0, 0)) = \cos t > 0$ for all $t \in (0, \pi/2)$, violating the Hamiltonian maximization condition on a set of positive measure.
- **Formalization resolution**: `Papers.arxiv_2310_17584.IsMinimaxPMPExtremal` formalizes the repaired adjoint system $\dot{p}_i^j(t) = -D_x F(\bar{x}_i^j(t), \bar{u}(t))^* p_i^j(t)$ and `minimax_pmp` proves `Theorem 1` under this condition, while `IsMinimaxPMPExtremalUnrepaired` preserves the literal compiled-source sign for the counterexample above.

### 2. Typographical Subscripts in `Lemma 6` (`root.tex:348`) and `Proof of Theorem 1` (`root.tex:546`)

- **Compiled text**: In `Lemma 6` (`\label{lem:max_rule}`, `root.tex`, line 348), the active-index condition is printed as $f_j(x^j) < \Phi(x)$ rather than $f_j(x^j) < \Phi(\xi)$, and in the proof of `Theorem 1` (`root.tex`, line 546), the inner product is printed with $\mathcal{F}(\bar{X}(t_{ik}), \bar{u}(t_k))$ instead of $\mathcal{F}(\bar{X}(t_k), \bar{u}(t_k))$.
- **Formalization resolution**: Both indices are typographical slips with unambiguous mathematical meaning and are formalized with $\xi$ and $t_k$, respectively.

## Source & Attribution

- **Title**: *A minimax optimal control approach for robust neural ODEs*
- **Author(s)**: Cristina Cipriani, Alessandro Scagliotti, Tobias Wöhrer
- **Copyright**: Copyright © 2023 Cristina Cipriani, Alessandro Scagliotti, Tobias Wöhrer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.17584 (`arXiv:2310.17584v3`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized definitions, propositions, lemmas, and theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no additional axioms.

- **Section 2 (`Robust control model`)**: Formalized in `Papers.arxiv_2310_17584.Model`, including the ensemble state space `(ℝ^d)^{N × M}` (`EnsembleState`), admissible $L^2([0, T], U)$ controls (`AdmissibleControl`), standing regularity assumptions `(A1)` (`IsRegularDynamics`) and `(A2)` (`IsAdmissibleTerminalCost`), global $L^1$-Carathéodory trajectory well-posedness and $L^2$-to-$C^0$ continuity (`ensembleTraj`, `exists_ball_subset_c0_ball_ensembleTraj`), strong local minimizers (`Definition 1`, `IsStrongLocalMin`), the Pontryagin Maximum Principle optimality conditions (`Theorem 1`, `IsMinimaxPMPExtremal`, together with the literal sign-unmodified predicate `IsMinimaxPMPExtremalUnrepaired`), the measure-valued formulation (`Remark 4`), and the equivalence with the smooth weighted optimal control functional $J_\Gamma$ (`Section 2.2`, `IsMinimaxPMPExtremal.to_weightedSmooth`).
- **Section 3 (`Proof of the PMP`)**:
  - General convex subdifferential calculus (`Lemma 5` first-order convex Taylor expansion and `Lemma 6` componentwise finite-maximum subdifferential rule) in `PaperLib.Optimization.VariationalAnalysis.ConvexTaylor`.
  - Boltyanski approximating cones and epigraph cone preservation (`Definition 7` and `Proposition 8`) in `PaperLib.Optimization.Control.MaximumPrinciple.BoltyanskiCone`.
  - The non-smooth convex Abstract Maximum Principle (`Theorem 9`) in `PaperLib.Optimization.Control.MaximumPrinciple.AbstractMaximumPrinciple`.
  - Linearized fundamental propagators and backward adjoint duality in `Papers.arxiv_2310_17584.Propagator`, stacked multi-needle variations and $O(\|c\|)$ trajectory stability in `Papers.arxiv_2310_17584.NeedleVariations`, first-order reachable-set Taylor expansion and Boltyanski needle cones (`Proposition 10` and product factorization) in `Papers.arxiv_2310_17584.NeedleReachable`, and the complete proof of `Theorem 1` (`minimax_pmp`), `Section 2.2` (`minimax_pmp_weighted_smooth`), and `Remark 4` (`IsMinimaxPMPExtremal.to_measure_formulation`) in `Papers.arxiv_2310_17584.MinimaxPMP`.
- **Section 4 (`Numerics`)**: Formalized in `Papers.arxiv_2310_17584.NumericsAndWitnesses`, covering the discrete shooting sweep (`Algorithm 1`, `shootingSweep`, `shootingIter`), the componentwise $\tanh$ residual neural ODE dynamics and quadratic separation cost (`Section 4.1`), uniform, Gibbs, and worst-case perturbation weights with LogSumExp concentration bounds as $c \to +\infty$ (`Section 4.2`), and a non-degenerate intended-domain witness (`isMinimaxPMPExtremal_witness`). The empirical training plots and accuracy table in `Section 4.3` (`Fig. 1`, `Table I`, `Fig. 2`) are numerical experiment summaries rather than mathematical theorem statements.

## Module Map

- `Papers/arxiv_2310_17584/`: Top-level umbrella importing all paper modules.
- `Papers/arxiv_2310_17584/Model.lean`: Carriers, assumptions `(A1)`–`(A2)`, Carathéodory trajectories, minimax objective, strong local minimizers, and PMP predicates.
- `Papers/arxiv_2310_17584/Propagator.lean`: Linearized fundamental propagators and backward adjoint duality.
- `Papers/arxiv_2310_17584/NeedleVariations.lean`: Ensemble Lebesgue points, multi-needle variations, and $O(\|c\|)$ stability.
- `Papers/arxiv_2310_17584/NeedleReachable.lean`: First-order multi-needle reachable-set expansion and Boltyanski approximating cones (`Proposition 10`).
- `Papers/arxiv_2310_17584/MinimaxPMP.lean`: Main minimax Pontryagin Maximum Principle (`Theorem 1`), weighted smooth interpretation, measure formulation (`Remark 4`), and formalization note counterexample.
- `Papers/arxiv_2310_17584/NumericsAndWitnesses.lean`: Discrete shooting method (`Algorithm 1`), $\tanh$ residual neural ODE, Gibbs/worst-case weight asymptotics, and non-vacuity witness.
- `PaperLib/Optimization/VariationalAnalysis/ConvexTaylor.lean`: First-order convex Taylor expansion via support functions and componentwise finite-maximum subdifferential rule.
- `PaperLib/Optimization/Control/MaximumPrinciple/BoltyanskiCone.lean`: Boltyanski approximating cones and epigraph cone preservation.
- `PaperLib/Optimization/Control/MaximumPrinciple/AbstractMaximumPrinciple.lean`: Non-smooth convex Abstract Maximum Principle.

## Building

```bash
lake build
```
