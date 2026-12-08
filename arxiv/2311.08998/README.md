# A Low Rank Approach to Minimize Sensor-to-Actuator Communication in Finite Horizon Output Feedback (`arXiv:2311.08998v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

**Source**: Antoine Aspeel, Jakob Nylof, Jing Shuang (Lisa) Li, Necmiye Ozay, *A Low Rank Approach to Minimize Sensor-to-Actuator Communication in Finite Horizon Output Feedback* (`arXiv:2311.08998v1`, `root_arxiv.tex`).

None.

## Source & Attribution

- **Title**: *A Low Rank Approach to Minimize Sensor-to-Actuator Communication in Finite Horizon Output Feedback*
- **Author(s)**: Antoine Aspeel, Jakob Nylof, Jing Shuang (Lisa) Li, Necmiye Ozay
- **Copyright**: Copyright © 2023 Antoine Aspeel, Jakob Nylof, Jing Shuang (Lisa) Li, Necmiye Ozay (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.08998 (`arXiv:2311.08998v1`); arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview & Scope

This formalization covers all definitions, constructions, remarks, propositions, theorems, algorithms, and corollaries in Sections 1–3 of `arXiv:2311.08998v1` (`root_arxiv.tex`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Problem Formulation & Causal Encoder-Decoder Controllers (Sections 2–3.1)**:
  - Discrete-time linear time-varying (LTV) state-space dynamics $x_{t+1} = A_t x_t + B_t u_t + w_t$, $y_t = C_t x_t + v_t$ over horizon $t = 0, \dots, T$, and robust polyhedral safety (`Constraint 1`).
  - Linear causal encoder-decoder controllers with monotone message transmission times $0 \le t_1 \le \dots \le t_r \le T$, zero-order hold equivalence when decoder weights are piecewise constant (`Remark 2`), matrix formulation $\mathbf{m} = \mathbf{E}\mathbf{y}$, $\mathbf{u} = \mathbf{D}\mathbf{m}$ (`Constraint 2`), and minimum message count minimization (`Problem 1`).
  - Block-lower-triangular linear output-feedback controllers $\mathbf{u} = \mathbf{K}\mathbf{y}$, unique closed-loop trajectory well-posedness, causal factorizations (`Definition 1`), and explicit verification of the $4 \times 4$ rank-$2$ motivating example (`Example 1`).
- **Causal Factorization Algorithm & Rank Reformulation (Section 3.1)**:
  - Constructive greedy row-rank pivot factorization (`Algorithm 1`) proving that every $(n_u, n_y)$-block-lower-triangular matrix $\mathbf{K}$ admits a causal factorization of band equal to $\operatorname{rank}\mathbf{K}$ (`Theorem 1`), characterization of admissible bands $r \ge \operatorname{rank}\mathbf{K}$, invariance under invertible diagonal scaling $(\mathbf{D}\Lambda^{-1}, \Lambda\mathbf{E})$, algorithmic agreement on `Example 1`, and equivalence of `Problem 1` with minimizing $\operatorname{rank}\mathbf{K}$ (`Corollary 1`).
- **System Level Synthesis (SLS) & Youla Rank Equivalence (Sections 3.2–3.4)**:
  - Lifted horizon dynamics with block-downshift operator $Z$ and block-diagonal operators $(\mathcal{A}, \mathcal{B}, \mathcal{C})$, finite-horizon output-feedback SLS parameterization (`Proposition 1`), exact equality $\operatorname{rank}\mathbf{\Phi}_{uy} = \operatorname{rank}\mathbf{K}$ between the Youla parameter and the controller (`Theorem 2`), quadratic invariance of $\{\mathbf{K} \mid \operatorname{rank}\mathbf{K} \le r\}$ and failure for $\{\mathbf{K} \mid \operatorname{rank}\mathbf{K} = r\}$ (`Remark 4`), Hennet polyhedral safety containment via Farkas duality, minimum-rank SLS reformulation (`Corollary 2`), feasibility of approximate causal factorizations (`Section 3.3`), multi-sensor/multi-actuator channel submatrix decomposition under sensor decoupling (`Section 3.4`), and an explicit non-vacuity witness.

*(Section 4 presents numerical solver benchmarks and trajectory plots for a 2D double-integrator drone simulation using heuristic nuclear-norm reweighting rather than analytical theorems.)*

## Module Map

- `Papers/arxiv_2311_08998/`: Root module importing all formalization components.
- `Papers/arxiv_2311_08998/Defs.lean`: LTV plant dynamics, safety constraints, encoder-decoder controllers, block-lower-triangular controllers, causal factorizations, and `Example 1`.
- `Papers/arxiv_2311_08998/CausalFactorization.lean`: Zero-order hold property (`Remark 2`), greedy row-rank pivot factorization (`Algorithm 1`, `Theorem 1`), diagonal scaling, `Example 1` algorithmic match, and `Corollary 1`.
- `Papers/arxiv_2311_08998/SystemLevelSynthesis.lean`: Lifted dynamics, SLS parameterization (`Proposition 1`), Youla rank equality (`Theorem 2`), quadratic invariance (`Remark 4`), polyhedral safety containment, `Corollary 2`, `Sections 3.3–3.4`, and non-vacuity witness.
- `Papers/arxiv_2311_08998/MainResults.lean`: End-to-end synthesis of safe causal encoder-decoder controllers from SLS solutions and equivalence between `Problem 1` and the SLS rank minimization problem.
- `## Formalization Notes`: Formalization notes and formalization notes record.
