# Optimal Transport of Linear Systems over Equilibrium Measures (`arXiv:2312.10197v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Karthik Elamvazhuthi and Matt Jacobs, *Optimal Transport of Linear Systems
over Equilibrium Measures* (`arXiv:2312.10197v1`, `autosam.tex`).

## Scope

All formal mathematical definitions, assumptions, lemmas, propositions, theorems, and analytical
examples in `autosam.tex` (`arXiv:2312.10197v1`) are formalized in
`Papers/arxiv_2312_10197/` and proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with zero `sorry`s and zero custom axioms. Figures 1–2 display numerical back-and-forth simulation plots; the underlying two-disk
measures, optimal control laws, and Monge optimal transport existence/uniqueness theorem on
$\mathbb{R}^4$ are formalized analytically, while numerical discretization runs are outside scope.
Minor source discrepancies and their compiling counterexamples are documented in
`## Formalization Notes`.

## Module Structure

- [`Papers/arxiv_2312_10197/`](Papers/arxiv_2312_10197/): Top-level export module importing all
  formalized components.
- [`Defs.lean`](Papers/arxiv_2312_10197/Defs.lean): Euclidean LTI operators, equilibrium subspace $E = \ker A$, orthogonal
  projections $P_E$ and $P_E^\perp$, finite-second-moment measures $\mathcal{P}_2(\mathbb{R}^d)$,
  equilibrium measures $\mathcal{P}_2^{\mathrm{eq}}(\mathbb{R}^d)$ and mutual singularity with
  respect to Lebesgue measure, admissible trajectories, Duhamel variation-of-constants equivalence,
  Kalman controllability feasibility, running cost regularity and convexity assumption
  (Assumption 1), real-valued Monge optimal transport, and the 2D double integrator setup.
- [`OptimalControl.lean`](Papers/arxiv_2312_10197/OptimalControl.lean): Pointwise coercive quadratic lower bounds from
  Hahn–Banach affine minorants and uniform strong convexity in $u$, Fleming–Rishel existence and
  almost-everywhere uniqueness of optimal controls via Tonelli's direct method on $L^2$, and the
  equilibrium negated-control reversal lemma (`isAdmissiblePair_reflect_neg_control`,
  `counterexample_reflect_endpoints_eq_rev`).
- [`MainResults.lean`](Papers/arxiv_2312_10197/MainResults.lean): Santambrogio Theorem 1.17 for strictly convex
  displacement costs on $\mathbb{R}^p$ (`santambrogio_thm1_17_mongeOptimalMap`), translation
  invariance and strict convexity of the equilibrium optimal control cost (Proposition 3.4,
  `exists_strictConvexOn_equilibriumCost`), and Main Theorem 3.5 on existence and
  almost-everywhere uniqueness of Monge optimal transport maps over equilibrium measures
  (`exists_unique_mongeOptimalMap_equilibrium`).
- [`Examples.lean`](Papers/arxiv_2312_10197/Examples.lean): Unit-horizon controllability Gramian `controllabilityGramian01`,
  minimum-energy optimal control `minEnergyOptimalControl`, closed-form quadratic cost formulas on
  $\mathbb{R}^d$ and $E$, and 1D last-coordinate reduction.
- [`DoubleIntegrator.lean`](Papers/arxiv_2312_10197/DoubleIntegrator.lean): 1D and $n$-D decoupled double integrators,
  isometric position embedding and Monge transport equivalence with squared Euclidean distance,
  two-disk initial and target equilibrium measures on $\mathbb{R}^4$, end-to-end instantiation of
  Main Theorem 3.5 (`exists_unique_mongeOptimalMap_twoDisk_doubleIntegrator2D`), and
  `counterexample_optctrl_sign`.
- [`LinearQuadratic.lean`](Papers/arxiv_2312_10197/LinearQuadratic.lean): Linear-quadratic running costs `lqRunningCost`,
  verification of Assumption 1, Pomet's quadratic cost representation via Lax–Milgram
  (`exists_quadratic_representation_lqCost`), scalar last-coordinate reductions, and the 3D
  diagonal-entry witness (`counterexample_lq_entry_index_d3`).

## Formalization Notes

The notes below record discrepancies found in the compiled LaTeX source
(`autosam.tex`, `arXiv:2312.10197v1`) during formalization in Lean 4,
together with compiling counterexamples on the paper's controllable two-dimensional double
integrator and amended statements proved under standard Lean axioms.

### 1. Reversed Boundary Conditions in the Equilibrium Control-Reversal Lemma (Section 3, Eq. (14))

- **Location**: `autosam.tex`, Section 3, lines 246–263, Eq. (14)
  (`\label{eq:rev}`, line 257).
- **Note**: The sentence introducing the lemma (line 246) states that negating the control
  achieves the state transition in the opposite direction, from $y$ to $x$. However, for an
  admissible curve $\gamma$ satisfying $\gamma(0) = x$ and $\gamma(1) = y$ with $x, y \in E$,
  Eq. (14) writes $\tilde{\gamma}(0) = x, \tilde{\gamma}(1) = y$ for
  $\tilde{\gamma}(t) = -\gamma(t) + x + y$. Evaluating $\tilde{\gamma}$ at $t = 0$ and $t = 1$
  gives $\tilde{\gamma}(0) = y$ and $\tilde{\gamma}(1) = x$, which differ from $x$ and $y$
  whenever $x \ne y$.
- **Compiling Counterexample**:
  `Papers.arxiv_2312_10197.counterexample_reflect_endpoints_eq_rev`
  (`Papers/arxiv_2312_10197/OptimalControl.lean`) constructs distinct equilibrium configurations
  $x = 0$ and $y = (1, 0, 0, 0)^\top$ in $E_{\mathrm{di}}$ for the controllable two-dimensional
  double integrator `(doubleIntegrator2DA, doubleIntegrator2DB)` and proves that the reflected
  trajectory $\tilde{\gamma}(t) = -\gamma(t) + x + y$ satisfies $\tilde{\gamma}(0) = y$,
  $\tilde{\gamma}(1) = x$, and $\neg(\tilde{\gamma}(0) = x \wedge \tilde{\gamma}(1) = y)$.
- **Amended Formalization**:
  `Papers.arxiv_2312_10197.isAdmissiblePair_reflect_neg_control` and
  `Papers.arxiv_2312_10197.ae_hasDerivAt_and_endpoints_reflect_neg_control`
  (`Papers/arxiv_2312_10197/OptimalControl.lean`) prove that $(\tilde{\gamma}, -u)$ is an
  admissible pair steering $y$ to $x$, with $\dot{\tilde{\gamma}} = A\tilde{\gamma} - B u$
  almost everywhere on $(0, 1)$, $\tilde{\gamma}(0) = y$, and $\tilde{\gamma}(1) = x$.

### 2. Sign and Endpoint Order in the Minimum-Energy Optimal Control Formula (Section 4, Eq. (27))

- **Location**: `autosam.tex`, Section 4, Eq. (27) (`\label{eq:optctrl}`,
  line 427).
- **Note**: With the forward controllability Gramian
  $W = \int_0^1 e^{(1-\tau)A} B B^\top e^{(1-\tau)A^\top}\,d\tau$ defined at line 380 and the
  dynamics $\dot{\gamma} = A\gamma + B u$, $\gamma(0) = \mathbf{x}$, line 427 displays
  $$u(t) = -B^* e^{A^*(1 - t)} W^{-1} [e^A \mathbf{y} - \mathbf{x}].$$
  Integrating $\dot{\gamma} = A\gamma + B u$ from $\gamma(0) = \mathbf{x}$ yields
  $\gamma(1) = e^A \mathbf{x} + \mathbf{x} - e^A \mathbf{y}$, which for equilibrium endpoints
  $\mathbf{x}, \mathbf{y} \in E$ equals $2\mathbf{x} - \mathbf{y} \ne \mathbf{y}$ whenever
  $\mathbf{x} \ne \mathbf{y}$. The true minimum-energy optimal control steering $\mathbf{x}$ to
  $\mathbf{y}$ is
  $$u(t) = B^\top e^{(1 - t) A^\top} W^{-1} (\mathbf{y} - e^A \mathbf{x})
    = -B^\top e^{(1 - t) A^\top} W^{-1} (\mathbf{x} - \mathbf{y}) \quad (\mathbf{x} \in E).$$
- **Compiling Counterexample**:
  `Papers.arxiv_2312_10197.counterexample_optctrl_sign`
  (`Papers/arxiv_2312_10197/DoubleIntegrator.lean`) evaluates the displayed control formula on
  the controllable two-dimensional double integrator for $\mathbf{x} = 0$ and
  $\mathbf{y} = (1, 0, 0, 0)^\top \in E_{\mathrm{di}}$ and proves $\gamma(1) = 2\mathbf{x} -
  \mathbf{y} \ne \mathbf{y}$.
- **Amended Formalization**:
  `Papers.arxiv_2312_10197.minEnergyOptimalControl`,
  `Papers.arxiv_2312_10197.minEnergyOptimalControl_of_mem_equilibriumSubspace`, and
  `Papers.arxiv_2312_10197.isOptimalControlPair_minEnergyOptimalControl`
  (`Papers/arxiv_2312_10197/Examples.lean`) establish admissibility and global $L^2$ optimality
  of the corrected control law for every controllable LTI system $(A, B)$.

### 3. Routine Typographical Adjustments in `autosam.tex`

- **Eq. (4) (line 180)**: Displays $\gamma(t) A$ on the left of the $4 \times 4$ matrix; the
  formalization uses the standard column-vector dynamics $A\gamma(t) + B u(t)$ matching Eq. (2)
  and Eq. (21) (`doubleIntegrator2DA`, `doubleIntegrator2DB` in `Defs.lean`).
- **Assumption 1 (`\label{asmp:asmp1}`, line 211)**: The header writes
  $L : \mathbb{R}^d \times \mathbb{R}^d \to \mathbb{R}^d$ instead of
  $L : \mathbb{R}^d \times \mathbb{R}^m \to \mathbb{R}$ as given in line 167 and items 1–3
  (`SatisfiesRunningCostAssumption` in `Defs.lean`).
- **Proposition 3.4 proof (`\label{prop:cvx}`, lines 286–319)**: Swaps the weights $\alpha$ and
  $1 - \alpha$ between line 287 and line 318 and writes
  $c(\alpha x_0 + (1 - \alpha) x_1, \alpha x_0 + (1 - \alpha) x_1)$ in place of
  $c(\alpha x_0 + (1 - \alpha) x_1, \alpha y_0 + (1 - \alpha) y_1)$;
  `exists_strictConvexOn_equilibriumCost` (`MainResults.lean`) proves strict convexity with
  consistent weights $\alpha$ and $1 - \alpha$.
- **Eq. (24) (line 384)**: Writes $e^{At}\mathbf{x}$ inside the unit-horizon cost $c(x, y)$ in
  place of $e^A \mathbf{x}$ (`optimalControlCost_norm_sq_eq` in `Examples.lean`).
- **Line 494 (LQ control weight)**: Writes $R \in \mathbb{R}^{d \times d}$ for the matrix acting
  on $u(t) \in \mathbb{R}^m$; formalized for general $R \in \mathbb{R}^{m \times m}$
  (`lqRunningCost`, `satisfiesRunningCostAssumption_lqRunningCost`, and
  `exists_quadratic_representation_lqCost` in `LinearQuadratic.lean`).
- **Line 499 (LQ scalar entry subscript)**: Writes $D_{22} x^2 - E_{22} x y + F_{22} y^2$ for
  endpoints $\mathbf{x} = [0, \dots, x]^\top, \mathbf{y} = [0, \dots, y]^\top$ in $\mathbb{R}^d$
  (which corresponds to $d = 2$ in 1-based indexing). `LinearQuadratic.lean` formalizes both the
  general $d \ge 1$ formula at index $d - 1$ (`optimalControlCost_lqRunningCost_lastCoordState`),
  the $d = 2$ specialization (`optimalControlCost_lqRunningCost_lastCoordState_fin_two`), and a
  $d = 3$ witness (`counterexample_lq_entry_index_d3`) showing $D_{22} \ne D_{33}$ when $d = 3$.

## Source & Attribution

- **Title**: *Optimal Transport of Linear Systems over Equilibrium Measures*
- **Author(s)**: Karthik Elamvazhuthi, Matt Jacobs
- **Copyright**: Copyright © 2023 Karthik Elamvazhuthi, Matt Jacobs (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.10197 (`arXiv:2312.10197v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
