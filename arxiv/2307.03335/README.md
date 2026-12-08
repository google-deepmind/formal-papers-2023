# Randomized Subspace Gradient Method for Constrained Optimization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory in Sections 1–4 of Nozawa, Poirion, and Takeda,
*"Randomized subspace gradient method for constrained optimization"* (`arXiv:2307.03335v1`), proved
entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Source checked: `main.tex` (`arXiv:2307.03335v1`, submitted 2023-07-06; Ryota Nozawa,
Pierre-Louis Poirion, Akiko Takeda, *"Randomized subspace gradient method for constrained
optimization"*; later published in *Mathematics of Operations Research*, 2026,
DOI `10.1287/moor.2024.0664`).

All counterexamples below live in `Papers/arxiv_2307_03335/Counterexamples.lean` and
`Papers/arxiv_2307_03335/StepsizeCounterexample.lean` on canonical `EuclideanSpace ℝ (Fin n)`
instances with `d < n` satisfying all standing and local assumptions of the paper.

---

### 1. Fixed-Vector Johnson–Lindenstrauss Bound Applied to `P_k`-Dependent Vectors

#### Compiled source locations (`arXiv:2307.03335v1`, `main.tex`)

- **Proposition 1** (lines 437–466): line 460 applies Lemma 1 to the `P_k`-dependent vector
  $Z_k M_k^\top \nabla f(x_k)$, reporting probability at least $1 - 2 \exp(-C_0 \varepsilon^2 n)$.
- **Proposition 2** (lines 473–533): Eq. (14) (lines 500–502) applies Lemma 1 to the
  `P_k`-dependent direction $d_k$, and Eq. (16) (lines 508–516) applies Lemma 1 to the
  `P_k`-dependent minimum eigenvector $w$ of $G_k^\top M_k M_k^\top G_k$, reporting probability at
  least $1 - 2 \exp(-C_0 \varepsilon^2 n) - 2 \exp(-C_0 \varepsilon^2 d)$.
- **Proposition 4** (lines 596–685) and **Propositions 6–9** (Proposition 6, lines 1133–1155;
  Proposition 7, lines 1157–1247; Proposition 8, lines 1252–1381; Proposition 9, lines 1389–1469):
  apply the same fixed-vector tail probabilities to `P_k`-dependent vectors
  ($R_k M_k^\top \nabla f(x_k)$, $M_k^\top G_k y_k$, and Eq. (16)).
- **Theorem 5** (lines 704–801) and **Theorem 10** (lines 1479–1596): apply Lemma 1 at termination
  to the `P_{\bar{k}}`-dependent KKT residual $\nabla f(x_{\bar{k}}) + G_{\bar{k}} \lambda^{(\bar{k})}$
  (lines 748–752 and lines 1508–1518) and combine the per-step fixed-vector tail terms without
  subspace-embedding covering factors.

#### Note

Lemma 1 requires the projected vector $v$ to be deterministic (independent of the Gaussian draw
$P_k$). When $v$ depends on $P_k$, its image under $M_k$ or $M_k^\top$ need not obey the
single-vector concentration rate:

1. For $v = Z_k M_k^\top \nabla f(x)$ (or $d_k$ in Proposition 2), $\Vert M_k v \Vert^2$ aligns with
   the random row space of $P_k$, whose operator norm scales like $(\sqrt{n} + \sqrt{d})/n$ rather
   than $\sqrt{n}/n$. When $d$ is comparable to $n$ (e.g., $d$ large and $n = d + 1$), the upper
   bound $\Vert M_k v \Vert^2 \le \frac{1 + \varepsilon}{n} \Vert v \Vert^2$ fails with probability
   bounded away from $0$, exceeding $2 \exp(-C_0 \varepsilon^2 n)$ for any constant $C_0 > 0$.
2. For $w$ a minimum eigenvector of $G_k^\top M_k M_k^\top G_k$, $\lambda_{\min}(G_k^\top M_k M_k^\top G_k)$
   scales like $(\sqrt{d} - \sqrt{\lvert \mathcal{A}_k \rvert})^2 / n^2$. When
   $\lvert \mathcal{A}_k \rvert$ is close to $d$ (e.g., $\lvert \mathcal{A}_k \rvert = d - 1$ with
   $d < n = d + 1$), Eq. (16) fails with probability bounded below independently of $d$, exceeding
   $2 \exp(-C_0 \varepsilon^2 d)$ for every $C_0 > 0$.
3. At termination, $\lambda^{(k)}$ minimizes $\Vert M_k^\top (\nabla f(x) + G_k \lambda) \Vert$ over
   $\lambda$; when $\lvert \mathcal{A}_k \rvert = d - 1$ (with $d < n = d + 1$), the subspace
   spanned by $\nabla f(x)$ and the columns of $G_k$ has dimension $d$, so
   $M_k^\top (\nabla f(x) + G_k \lambda^{(k)})$ can be much smaller than
   $\sqrt{d(1-\varepsilon)/n^2} \Vert \nabla f(x) + G_k \lambda^{(k)} \Vert$, exceeding the claimed
   failure probability $2 \exp(-C_0 \varepsilon^2 d)$ for every $C_0 > 0$.

#### Compiling Lean counterexamples

Each theorem below in `Papers/arxiv_2307_03335/Counterexamples.lean` proves the failure for every
universal constant `C₀ > 0` on canonical Euclidean programs with `d < n` satisfying all standing
assumptions:

- `Papers.arxiv_2307_03335.counterexample_row_space_jl_lc1`: refutes the row-space step at
  line 460.
- `Papers.arxiv_2307_03335.counterexample_prop_dec_obj_lc1`: refutes Proposition 1.
- `Papers.arxiv_2307_03335.counterexample_eq_eig_linear`: refutes Eq. (16).
- `Papers.arxiv_2307_03335.counterexample_prop_dec_obj_lc2`: refutes Proposition 2.
- `Papers.arxiv_2307_03335.counterexample_kkt_termination_step`: refutes lines 748–752 and
  1508–1518.

#### Repaired formalization

Each affected bound is proved via uniform Gaussian subspace embeddings over a $1/4$-net
(`PaperLib/Probability/RandomMatrix/GaussianSubspace.lean`, with explicit constant
`ProbabilityTheory.johnsonConst = 1 / 12` and subspace rate `johnsonConst / 4 = 1 / 48`):

- Row-space embedding on $\mathbb{R}^d$: failure probability at most
  $2 \cdot 9^d \exp(-(\text{johnsonConst}/4)\varepsilon^2 n)$.
- Active/augmented column-space embedding of dimension at most $\min(m + 1, d)$: failure probability
  at most $2 \cdot 9^{\lvert \mathcal{A}_k \rvert} \exp(-(\text{johnsonConst}/4)\varepsilon^2 d)$
  (or $2 \cdot 9^{\min(m+1, d)} \exp(-(\text{johnsonConst}/4)\varepsilon^2 d)$ in the global
  convergence theorems).

Amended statements:
- `prop_dec_obj_lc1`, `prop_dec_obj_lc2`, `prop_feasibility_lc2` (`LinearConstraints.lean`).
- `prop_dec_obj_nc1`, `prop_dec_obj_nc2`, `prop_feasibility_nc1`, `prop_feasibility_nc2`
  (`NonlinearConstraints.lean`).
- `theorem_global_convergence_lc`, `theorem_global_convergence_lc_backtrack`
  (`LinearConvergence.lean`).
- `theorem_global_convergence_nc`, `theorem_global_convergence_nc_backtrack`,
  `theorem_global_convergence_nc_of_compact`, `theorem_global_convergence_nc_of_convex`
  (`NonlinearConvergence.lean`).

In `Papers/arxiv_2307_03335/Examples.lean` (`nonvacuity_linear_program_pos_prob` and
`nonvacuity_nonlinear_program_pos_prob`), the repaired probability lower bounds are shown to exceed
$1/2$ on concrete high-dimensional programs ($n = 500 d$).

---

### 2. Unconstrained Initial Step Size `h > 0` and Backtracking Factor `β` in Theorems 5 and 10

#### Compiled source locations (`arXiv:2307.03335v1`, `main.tex`)

- **Algorithm 1** (lines 283–319) and **Theorem 5** (lines 704–716; proof lines 759–799).
- **Algorithm 2** (lines 832–882) and **Theorem 10** (lines 1479–1491; proof lines 1526–1595).

#### Note

1. **Smoothness upper cap on `h`**: Algorithms 1 and 2 take any initial step size $h > 0$ and
   shrink $\alpha_k \leftarrow \beta \alpha_k$ only while $x_k + \alpha_k M_k d_k$ is infeasible.
   The proofs of Theorems 5 and 10 require $\alpha_k$ to satisfy an $L$-smoothness upper bound
   ($\alpha_k \le \frac{n}{L(1+\varepsilon)}$ in Case 1 and
   $\alpha_k \le \frac{(1-\varepsilon)\lambda_{\min}^*}{(1+\varepsilon)L}$ in Case 2 for RSG-LC;
   $\alpha_k \le \frac{n}{3L(1+\varepsilon)}$ and
   $\alpha_k \le \frac{(1-\varepsilon)\lambda_{\min}^*}{2(1+\varepsilon)Ld}$ for RSG-NC) to ensure
   objective decrease. When the constraints do not block a step of length $h$, backtracking accepts
   $\alpha_k = h$ immediately; if $h$ exceeds the smoothness threshold, the quadratic smoothness
   term dominates so that $f(x_{k+1}) > f(x_k)$ at every iteration and neither algorithm terminates
   within $K$ iterations with high probability.
2. **Backtracking factor `β` and `K + 1` union-bound count**: When feasibility backtracking fires,
   the accepted step size satisfies $\alpha_k \ge \min(h, \beta \alpha_{\mathrm{feas}})$ rather than
   reaching $\alpha_{\mathrm{feas}}$ exactly, introducing a factor of $\beta$ into the decrease
   bound $\delta_{\mathrm{bt}}$. Furthermore, certifying termination and the approximate KKT
   condition at some index $k \le K$ (including $K = 0$ when $f(x_0) = f^*$) involves drawing up to
   $K + 1$ independent random matrices $P_0, \dots, P_K$, yielding a union-bound factor of $K + 1$
   rather than $K$.

#### Compiling Lean counterexample

- `Papers.arxiv_2307_03335.counterexample_unconstrained_stepsize_h`
  (`Papers/arxiv_2307_03335/StepsizeCounterexample.lean`): constructs a canonical affine-and-convex
  quadratic program with $d = 10^5$, $n = 500 d$ ($2 \le d < n$), and $m = 1$ satisfying Assumptions
  1–4 (for which both $1 - (K + 1)\cdot\text{lcSingleStepFailProb} \ge 1/2$ and
  $1 - (K + 1)\cdot\text{ncSingleStepFailProb} \ge 1/2$) where, for every $h \in (4 n, 8 n]$ and
  $\beta \in (0, 1)$, literal backtracking Algorithms 1 (`lcStepBacktrack`) and 2 (`ncStepBacktrack`)
  accept $\alpha_k = h$ without shrinking, strictly increase $f$ at every iteration $k \le K$, and
  fail to terminate within $K = \lceil (f(x_0) - f^*)/\delta \rceil$ steps with probability at least
  $3/4$ (so the termination probability is at most $1/4 < 1/2$).

#### Repaired formalization

Both Theorems 5 and 10 are formalized in two explicit forms:

- **Theoretical step sizes** matching the proofs' exact step-size choices (lines 770, 790, 1545,
  1570) with union-bound factor $K + 1$: `theorem_global_convergence_lc` (`LinearConvergence.lean`)
  and `theorem_global_convergence_nc` (`NonlinearConvergence.lean`).
- **Literal backtracking line search** (`lcStepBacktrack`, `ncStepBacktrack`) with the explicit
  smoothness cap on $h$, backtracking factor $\beta \in (0, 1)$ in $\delta_{\mathrm{bt}}$, and
  union-bound factor $K_{\mathrm{bt}} + 1$: `theorem_global_convergence_lc_backtrack`
  (`LinearConvergence.lean`) and `theorem_global_convergence_nc_backtrack` /
  `theorem_global_convergence_nc_of_compact` / `theorem_global_convergence_nc_of_convex`
  (`NonlinearConvergence.lean`).

---

### 3. Minor Typographic Notes in Compiled Source (`arXiv:2307.03335v1`)

- **Proposition 3** (line 549) and the **Proposition 4 proof** (Eq. (21), line 641): the exponent
  in the probability bound prints `-C_0 \varepsilon_1^2 d` in place of `-C_0 \varepsilon^2 d` (the
  Proposition 3 proof at lines 571 and 576 and the Proposition 4 statement at line 605 use
  `\varepsilon`). Formalized with `ε` in `prop_feasibility_lc1` and `prop_feasibility_lc2`.
- **Algorithm 2** (Eq. (34), line 858) and the **Lemma 3 proof** (line 1029): the factor
  `M_k M_k \nabla f(x_k)` omits the transpose on the second `M_k`; the dimensionally consistent
  expression is `M_k M_k^\top \nabla f(x_k)`, matching Eq. (4) (line 295) and line 1031. Formalized
  with `M_k M_kᵀ ∇f(x_k)` in `lagrangeMultiplier`.
- **Algorithm 2** (line 854) vs **Theorem 10 proof** (lines 1497, 1558): Algorithm 2 prints the
  strict inequality `\|R_k M_k^\top \nabla f(x_k)\| < \delta_1` in the `if` branch, whereas the
  proof of Theorem 10 uses the non-strict inequality `\|R_k M_k^\top \nabla f(x_k)\| \le \delta_1`,
  matching Algorithm 1 (line 292). Formalized with `≤ δ₁` in `ncStopCond` and `ncStepExact` /
  `ncStepBacktrack`.

## Source & Attribution

- **Title**: *Randomized subspace gradient method for constrained optimization*
- **Author(s)**: Ryota Nozawa, Pierre-Louis Poirion, Akiko Takeda
- **Copyright**: Copyright © 2023 Ryota Nozawa, Pierre-Louis Poirion, Akiko Takeda (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03335 (`arXiv:2307.03335v1`, 2023; later published in *Mathematics of Operations Research*, 2026, DOI: https://doi.org/10.1287/moor.2024.0664)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all mathematical definitions, standing assumptions, lemmas, propositions,
global convergence theorems, and large-dimension remarks in Sections 1–4 of
`main.tex` (`arXiv:2307.03335v1`). Section 5 consists of numerical
experiments and is outside the scope of the formalization. All theorems are proved under standard
Lean axioms without external axioms or `sorry`.

Two substantive statement discrepancies in the source preprint were identified during formalization,
documented with compiling counterexamples in `Papers/arxiv_2307_03335/Counterexamples.lean`,
`Papers/arxiv_2307_03335/StepsizeCounterexample.lean`, and `## Formalization Notes`, and
repaired in the formal statements:

1. **Subspace-embedding probability bounds**: where Propositions 1, 2, 4, 6–9 and Theorems 5 and 10
   invoke the fixed-vector Johnson–Lindenstrauss bound (Lemma 1) on vectors depending on the random
   sketch matrix $P_k$, the formalized statements replace those fixed-vector tails with uniform
   Gaussian subspace-embedding bounds (`PaperLib.Probability.RandomMatrix.GaussianSubspace`) with
   explicit constant `ProbabilityTheory.johnsonConst = 1 / 12` and covering factors $9^d$ and
   $9^{\lvert \mathcal{A}_k \rvert}$ / $9^{\min(m+1, d)}$.
2. **Step-size cap and backtracking semantics**: Theorems 5 and 10 are formalized both with the
   exact theoretical step-size rules used in the source proofs and with literal feasibility
   backtracking under an explicit $L$-smoothness upper cap on the initial step size $h > 0$,
   tracking the backtracking contraction factor $\beta \in (0, 1)$ and the $K + 1$ union-bound
   count over draws $P_0, \dots, P_K$.

## Canonical Carriers and Dependencies

All definitions and theorems are stated on shared library types:

- Euclidean spaces and gradients: `EuclideanSpace ℝ (Fin n)`, `gradient`, `HasFDerivAt`.
- $L$-smoothness and descent inequality: `TauCeti.HasLipschitzGrad`
  (`PaperLib.Analysis.Optimization.Smoothness`).
- Hermitian minimum eigenvalues and inverse quadratic bounds: `Matrix.IsHermitian.minEigenvalue`,
  `Matrix.PosDef.inv_dotProduct_bounds` (`PaperLib.Analysis.Matrix.HermitianInverse`).
- Nonlinear programming and KKT points: `Optimization.NonlinearProgram`,
  `Optimization.NonlinearProgram.IsKKTPoint`
  (`PaperLib.Optimization.NonlinearProgramming.KarushKuhnTucker`).
- Standard Gaussian matrices and subspace embeddings: `TauCeti.Probability.stdGaussianMatrix`
  (`PaperLib.Probability.RandomMatrix.GaussianComparison`) and
  `PaperLib.Probability.RandomMatrix.GaussianSubspace`.

## Section-to-Module Mapping

All declarations are exported under `namespace Papers.arxiv_2307_03335` via
`Papers/arxiv_2307_03335/`:

| Paper section / item | Module | Key declarations |
|:--- |:--- |:--- |
| Sections 1–2, Problem 1, Lemma 1, Assumptions 1–4, Definition 1 | `Papers/arxiv_2307_03335/Defs.lean` | `feasibleSet`, `levelSet`, `activeSet`, `IsApproxKKT`, `toNonlinearProgram`, `isApproxKKT_zero_iff_isKKTPoint`, `IsAffineConstraint`, `HasActiveLICQ`, `HasInteriorPoint`, `HasNonzeroBoundaryExtrema`, `exists_grad_bound_of_compact_levelSet`, `exists_constraint_grad_bound_of_compact_levelSet`, `exists_boundary_constants`, `lemma_johnson` |
| Algorithms 1–2 linear-algebraic operators | `Papers/arxiv_2307_03335/Operators.lean` | `sketchMatrix`, `activeGradMatrix`, `activeGram`, `projectedGram`, `lagrangeMultiplier`, `projZ`, `dirLC1`, `dirLC2`, `muParam`, `nuVec`, `obliqueGram`, `barLambda`, `projR'`, `projR`, `dirNC1`, `barDir`, `dirNC2` |
| Section 3.2–3.3, Propositions 1–4 (RSG-LC decrease & feasibility) | `Papers/arxiv_2307_03335/LinearConstraints.lean` | `dec_obj_lc1_of_good`, `dec_obj_lc2_of_good`, `feasibility_lc1_of_good`, `feasibility_lc2_of_good`, `prop_dec_obj_lc1`, `prop_dec_obj_lc2`, `prop_feasibility_lc1`, `prop_feasibility_lc2` |
| Section 3.4, Algorithm 1, Theorem 5, Remark 2 | `Papers/arxiv_2307_03335/LinearConvergence.lean` | `runIter`, `backtrackStep`, `lcStepExact`, `lcStepBacktrack`, `lcSingleStepFailProb`, `theorem_global_convergence_lc`, `theorem_global_convergence_lc_backtrack`, `lcDelta_large_n_eq` |
| Section 4.2, Lemmas 2–3 & deterministic RSG-NC algebra | `Papers/arxiv_2307_03335/NonlinearAlgebra.lean` | `lemma_upper_bound_out_boundary`, `exists_boundary_constants_of_convex`, `obliqueGram_isUnit_det`, `lemma_relationship_Z_R`, `barDir_pos_and_le_one`, `norm_sq_barDir_le_card`, `nonactive_quadratic_nonpos_of_le` |
| Section 4.2–4.3, Propositions 6–9 (RSG-NC decrease & feasibility) | `Papers/arxiv_2307_03335/NonlinearConstraints.lean` | `dec_obj_nc1_of_good`, `dec_obj_nc2_of_good`, `feasibility_nc1_of_good`, `feasibility_nc2_of_good`, `prop_dec_obj_nc1`, `prop_dec_obj_nc2`, `prop_feasibility_nc1`, `prop_feasibility_nc2` |
| Section 4.4, Algorithm 2, Theorem 10, Remark 4 | `Papers/arxiv_2307_03335/NonlinearConvergence.lean` | `ncStepExact`, `ncStepBacktrack`, `ncSingleStepFailProb`, `theorem_global_convergence_nc`, `theorem_global_convergence_nc_backtrack`, `theorem_global_convergence_nc_of_compact`, `theorem_global_convergence_nc_of_convex`, `ncDelta_large_n_eq` |
| Subspace-embedding discrepancy counterexamples | `Papers/arxiv_2307_03335/Counterexamples.lean` | `counterexample_row_space_jl_lc1`, `counterexample_prop_dec_obj_lc1`, `counterexample_eq_eig_linear`, `counterexample_prop_dec_obj_lc2`, `counterexample_kkt_termination_step` |
| Unconstrained step-size discrepancy counterexample | `Papers/arxiv_2307_03335/StepsizeCounterexample.lean` | `counterexample_unconstrained_stepsize_h` |
| Joint non-vacuity and positive-probability witnesses | `Papers/arxiv_2307_03335/Examples.lean` | `nonvacuity_linear_program_concrete`, `nonvacuity_linear_program_pos_prob`, `nonvacuity_nonlinear_program_concrete`, `nonvacuity_nonlinear_program_pos_prob` |

## Building and Checking

```bash
lake build PaperLib.Probability.RandomMatrix.GaussianSubspace
lake exe axioms --module Papers.arxiv_2307_03335 PaperLib.Probability.RandomMatrix.GaussianSubspace
```
