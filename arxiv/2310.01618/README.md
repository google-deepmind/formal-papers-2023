# Operator Learning Meets Numerical Analysis: Improving Neural Networks through Iterative Methods

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical results in `arXiv:2310.01618v1`.

## Formalization Notes

The notes below record statement discrepancies identified while formalizing the compiled TeX source
of `arXiv:2310.01618v1` (*Operator Learning Meets Numerical Analysis: Improving Neural Networks
through Iterative Methods* by Emanuele Zappala, Daniel Levine, Sizhuang He, Syed Rizvi, Sacha Levy,
and David van Dijk). Each item cites its exact location in `main.tex`
(`arXiv:2310.01618v1`), provides a compiling counterexample on genuine mathematical carriers
satisfying the standing and local assumptions of the paper, and points to the amended statement
proved in `Papers/arxiv-2310.01618/`.

---

### 1. Non-strict inequality in Banach–Caccioppoli convergence rates (`thm:Banach_Caccioppoli`, `main.tex:221-227`)

- **Source location (`arXiv:2310.01618v1`)**: Section 3.3, Theorem 2 (Equations (4) and (5),
  `main.tex:221-227`).
- **Note**: For a contractive mapping $T : X \to X$ on a Banach space $X$ with constant
  $0 < k < 1$ and unique fixed point $u$, Equations (4)–(5) state strict inequalities
  $$\|u_n - u\| < \frac{k^n}{1 - k}\|u_0 - u_1\|, \qquad \|u_n - u\| < \frac{k}{1 - k}\|u_{n-1} - u_n\|$$
  for any choice of $u_0 \in X$. Two cases attain equality rather than strict inequality:
  1. When $u_0 = u$ is chosen at the fixed point itself, both sides equal $0$.
  2. Even when $u_0 \neq u$, the linear contraction $T(x) = k x$ on $X = \mathbb{R}$ ($u = 0$,
     $u_0 = 1$, $u_n = k^n$) satisfies $\|T(x) - T(y)\| = k|x - y| \le k|x - y|$ with $0 < k < 1$,
     and attains exact equality
     $$\|u_n - u\| = k^n = \frac{k^n}{1 - k}|1 - k| = \frac{k}{1 - k}|k^{n-1} - k^n|$$
     for every $n \ge 1$ (additionally requiring $n \ge 1$ for `eqn:BC_rate2` so $u_{n-1}$ is indexed
     in $\mathbb{N}$).
- **Compiling counterexamples**:
  - `Papers.arxiv_2310_01618.banach_caccioppoli_strict_rate_counterexample_fixedPoint`
    (`Papers/arxiv-2310.01618/ErrataCounterexamples.lean`)
  - `Papers.arxiv_2310_01618.banach_caccioppoli_strict_rate_counterexample_nonzero_init`
    (`Papers/arxiv-2310.01618/ErrataCounterexamples.lean`)
- **Amended statements**:
  - `Papers.arxiv_2310_01618.theorem_banach_caccioppoli`
    (`Papers/arxiv-2310.01618/OperatorIteration.lean`) proves the sharp non-strict bounds ($\le$)
    for all $u_0 \in X$ and $n \in \mathbb{N}$ (with $1 \le n$ for the a posteriori bound).
  - `Papers.arxiv_2310_01618.banach_caccioppoli_rate1_strict` and
    `Papers.arxiv_2310_01618.banach_caccioppoli_rate2_strict`
    (`Papers/arxiv-2310.01618/OperatorIteration.lean`) prove strict inequality ($<$) whenever $T$
    is strictly $k$-contractive ($\|T(x) - T(y)\| < k\|x - y\|$ for $x \neq y$) and $u_0 \neq u$
    (respectively $u_{n-1} \neq u$).

---

### 2. Local ball invariance for single-layer transformer Picard iterations (`subsec:Transformers`, `main.tex:720-725`)

- **Source location (`arXiv:2310.01618v1`)**: Appendix A.2 (Transformers), Theorem 3 (unlabeled in
  TeX) at `main.tex:720-722` and Proof at `main.tex:723-725`.
- **Note**: For the cubic single-layer self-attention operator
  $T(y) = (y W^Q)(y W^K)^T(y W^V)$ on functions discretized over $\{t_i\}_{i=0}^{N-1} \subset [0, 1]$
  with $t_0 = 0$ and $t_{N-1} = 1$, the theorem assumes that the Fréchet derivative $T'(y)$ has
  operator norm bounded by $M$ with $\lambda M < 1$ for all $y$ in the open unit ball $U$ around
  $0$, and concludes that $\lambda T(y) + f = y$ admits a solution for *any* initialization
  $f \in X$ as the limit of $y_k = f + T(y_{k-1})$ ($y_0 = f$). Because $T$ is homogeneous of
  degree $3$, bounding $\|T'(y)\| \le M$ on the open unit ball $U$ yields $M$-Lipschitz continuity
  of $T$ only locally on $U$ (via Lemma 1, `main.tex:675-677`,
  and by continuity on $\overline{U}$), rather than globally on $X$. For large discretized
  initializations $f$ outside the ball — for example, on the $N = 2$ grid $\{t_0 = 0, t_1 = 1\}$
  with $W^Q = W^K = W^V = [1/4]$ (where $\|T'(y)\| \le 3/32 < 1$ on $U$), $\lambda = 1$, and the
  discretization $f$ of $g \equiv 10 \in C([0, 1], \mathbb{R})$ — the iterates satisfy
  $y_{n+1} = 10 + \frac{1}{32} y_n^3$ componentwise, remain outside $\overline{U}$, and diverge to
  $+\infty$.
- **Compiling counterexample**:
  - `Papers.arxiv_2310_01618.transformer_unbounded_init_counterexample`
    (`Papers/arxiv-2310.01618/TransformerIteration.lean`)
- **Amended statements**:
  - `Papers.arxiv_2310_01618.theorem_transformer_iteration_convergence` and
    `Papers.arxiv_2310_01618.theorem_transformer_unitBall_convergence`
    (`Papers/arxiv-2310.01618/TransformerIteration.lean`) assume the open-ball derivative bound
    $\|T'(y)\| \le M$ for $y \in B(0, r)$ with $|\lambda| M < 1$ and add the forward-invariance
    condition $\|f\| \le (1 - |\lambda| M) r$ (specializing at $r = 1, \lambda = 1$ to
    $\|f\| \le 1 - M$), under which $y \mapsto \lambda T(y) + f$ maps $\overline{B}(0, r)$ into
    itself as a contraction and both Picard and damped Picard iterations converge to the unique
    solution in $\overline{B}(0, r)$.

---

### 3. Intermediate step factor in Proof of Theorem 1 (`thm:iteration_method`, `main.tex:184-191`, `214`)

- **Source location (`arXiv:2310.01618v1`)**: Section 3.3, Proof of Theorem 1 (`main.tex:184-191`)
  and Proof of Corollary 2 (`main.tex:214`).
- **Note**: Starting from $\|y_1 - y_0\| = |\lambda|\,\|T(y_0)\|$ (`main.tex:182`) and
  iterating $\|y_{m+1} - y_m\| \le k|\lambda|\,\|y_m - y_{m-1}\|$ (`main.tex:186`) for arbitrary
  $n > 1$ yields $\|y_{n+1} - y_n\| \le (|\lambda| k)^n |\lambda|\,\|T(y_0)\|$, whereas
  `main.tex:190` and `main.tex:214` omit the trailing $|\lambda|$ factor and write
  $\|y_{n+1} - y_n\| \le |\lambda|^n k^n \|T(y_0)\|$. When $|\lambda| > 1$ (permitted whenever
  $k < 1 / |\lambda|$, e.g. $T(x) = \frac{1}{4} x + 1$ on $\mathbb{R}$ with $k = 1/4 > 0$,
  $\lambda = 2 \neq 0$, $|\lambda| k = 1/2 < 1$, and $f = 0$), we have
  $\|y_{n+1} - y_n\| = 2 (1/2)^n > (1/2)^n = |\lambda|^n k^n \|T(y_0)\|$ for every $n \in \mathbb{N}$
  (and in particular every $n > 1$). Because $|\lambda|\,\|T(y_0)\|$ is still independent of $n$
  (and bounded by $|\lambda| M$ when $\|T(x)\| \le M$), Theorem 1 (`thm:iteration_method`),
  Corollary 1 (`cor:existence`), and Corollary 2 (`cor:uniform`) hold without any modification to
  their hypotheses or conclusions.
- **Compiling counterexample**:
  - `Papers.arxiv_2310_01618.picardIterate_step_missing_lambda_counterexample`
    (`Papers/arxiv-2310.01618/ErrataCounterexamples.lean`)
- **Amended step estimate**:
  - `Papers.arxiv_2310_01618.picardIterate_sub_succ_norm_le` and
    `Papers.arxiv_2310_01618.picardIterate_sub_succ_norm_le_of_abs_le_one`
    (`Papers/arxiv-2310.01618/OperatorIteration.lean`).

## Source & Attribution

- **Title**: *Operator Learning Meets Numerical Analysis: Improving Neural Networks through Iterative Methods*
- **Author(s)**: Emanuele Zappala, Daniel Levine, Sizhuang He, Syed Rizvi, Sacha Levy, David van Dijk
- **Copyright**: Copyright © 2023 Emanuele Zappala, Daniel Levine, Sizhuang He, Syed Rizvi, Sacha Levy, David van Dijk (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.01618 (`arXiv:2310.01618v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, intermediate lemmas, propositions, theorems, corollaries, and
iterative solver procedures in `arXiv:2310.01618v1` are formalized inside
`namespace Papers.arxiv_2310_01618` under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with zero external megatheorems or open-conjecture hypotheses:

- **Section 3 (`sec:operator_equations`)**: Nonlinear operator equations $\lambda T(x) + f = x$ on
  real Banach spaces, Picard iteration (`picardIterate`), approximate fixed-point residuals
  (`thm:iteration_method`), existence and uniqueness of operator-equation solutions
  (`cor:existence`), uniform-in-$f$ iteration bounds for bounded operators (`cor:uniform`), the
  Banach–Caccioppoli fixed-point theorem with a priori and a posteriori convergence rates
  (`thm:Banach_Caccioppoli`, `eqn:BC_rate1`, `eqn:BC_rate2`), and smoothed / damped Picard
  iterations (`algo:GNN`, `algo:Transformer`).
- **Appendix A.1 (`sec:theoretical`, Operator Differentiation)**: Fréchet and Gâteaux
  differentiability of operators between real Banach spaces, implication from Fréchet to Gâteaux
  differentiability and failure of the converse on the infinite-dimensional Hilbert space
  $\ell^2(\mathbb{N}, \mathbb{R})$, the Mean Value Theorem for Fréchet- and Gâteaux-differentiable
  operators (`pro:MVT`), and the convex-domain Lipschitz criterion (`lem:Lip_Differentiable`).
- **Appendix A.2 (`subsec:Transformers`)**: Discretization of continuous functions on $[0, 1]$ onto
  finite grids, the cubic single-layer self-attention operator
  $T(y) = (y W^Q)(y W^K)^T(y W^V)$ on $\mathrm{Matrix}(\mathrm{Fin}\,N, \mathrm{Fin}\,d, \mathbb{R})$,
  its explicit trilinear Fréchet derivative and quadratic-plus-cubic remainder
  (`lem:Trans_Frechet`), and local closed-ball existence, uniqueness, and convergence of Picard and
  smoothed Picard transformer iterations (`algo:Transformer`).
- **Appendix A.3 (`subsec:theoretical_GNN`)**: GraphSAGE max-pooling vertex aggregation
  $A_v(f)(t) = \max_{u \in N(v)} \mathrm{ReLU}(W(f_u))(t)$ (`eqn:Av`) on vertex Hilbert spaces
  $L^2([-1, 1])$ and total graph direct-sum spaces $\bigoplus_{v \in V_\Gamma} L^2([-1, 1])$
  (`eqn:def_GNN_T`), the graph-determined degree-$1$ integer polynomial Lipschitz bound
  (`lem:poly`, `ineq:GNN`), and unique solvability and convergence of Picard and PIGN (`algo:GNN`)
  iterations when $L \alpha < 1$ on both $\ell^1$ Banach and $\ell^2$ Hilbert direct sums.
- **Appendix B (`sec:app_Examples`)**: Operator formulations for AlphaFold recycling cycles
  (`subsec:app_Alpha`), contractive Urysohn Neural Integral Equations on $C(\Omega, \mathbb{R})$
  (`subsec:app_ANIE`, `eqn:IE`, `eqn:NIE`), and exact finite-step convergence of triangular
  autoregressive sequence operators (`subsec:app_Autoregressive`).
- **Empirical sections (Sections 4–5 and Appendix C)**: Empirical experiments on CIFAR-10 DDPMs,
  CASP15 AlphaFold-Multimer recycles, Cora/CiteSeer/PascalVOC-SP PIGN benchmarks, and Vision
  Transformer / ANIE Navier–Stokes training tables contain experimental evaluations rather than
  mathematical theorems.

Statement repairs (non-strict $\le$ in `eqn:BC_rate1`–`eqn:BC_rate2` and closed-ball initialization
invariance $\|f\| \le (1 - |\lambda| M) r$ for the local cubic self-attention contraction in
`subsec:Transformers`) are documented with compiling counterexamples in `## Formalization Notes` and
`ErrataCounterexamples.lean`.

## Section-to-Module Mapping

| Paper Section (`arXiv:2310.01618v1`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 3 (`sec:operator_equations`), Algorithms 1–2 (`algo:GNN`, `algo:Transformer`) | `Papers/arxiv-2310.01618/OperatorIteration.lean` | `IsOperatorEqnSolution`, `affineOperator`, `picardIterate`, `theorem_iteration_method`, `corollary_existence`, `corollary_uniform`, `theorem_banach_caccioppoli`, `dampedPicardIterate`, `dampedPicardIterate_converges` |
| Appendix A.1 (`sec:theoretical`, Operator Differentiation) | `Papers/arxiv-2310.01618/OperatorDifferentiation.lean` | `frechet_implies_gateaux`, `exists_infiniteDimensional_gateaux_not_frechet`, `segmentSupDerivNorm`, `proposition_mvt_frechet`, `proposition_mvt_gateaux`, `lemma_lip_differentiable_frechet`, `lemma_lip_differentiable_gateaux` |
| Appendix A.2 (`subsec:Transformers`) & Appendix B (`sec:app_Examples`) | `Papers/arxiv-2310.01618/TransformerIteration.lean` | `gridDiscretize`, `selfAttentionOp`, `selfAttentionFDeriv`, `lemma_trans_frechet`, `theorem_transformer_iteration_convergence`, `theorem_transformer_unitBall_convergence`, `alphaFoldCycle`, `urysohnOp`, `theorem_nie_urysohn_convergence`, `autoregressiveOp`, `theorem_autoregressive_finite_convergence` |
| Appendix A.3 (`subsec:theoretical_GNN`) & PIGN (`subsec:PIGN`, `subsec:app_Graphs`) | `Papers/arxiv-2310.01618/GraphNeuralNetworkIteration.lean` | `VertexFeatureLp`, `GraphFeatureSpace`, `reluLp`, `finsetMaxLp`, `gnnVertexAgg`, `gnnOperator`, `gnnSupportPoly`, `lemma_gnn_poly`, `exists_gnn_poly`, `gnnMaxCoeff`, `theorem_gnn_iteration_convergence`, `theorem_gnn_hilbert_iteration_convergence` |
| Statement Discrepancies & Sharpness Witnesses | `Papers/arxiv-2310.01618/ErrataCounterexamples.lean` | `banach_caccioppoli_strict_rate_counterexample_fixedPoint`, `banach_caccioppoli_strict_rate_counterexample_nonzero_init`, `picardIterate_step_missing_lambda_counterexample` |
| Top-Level Umbrella | `Papers/arxiv_2310_01618/` | Re-exports all modules under `Papers.arxiv_2310_01618` |
