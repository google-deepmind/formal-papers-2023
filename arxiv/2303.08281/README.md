# A Bisection Method to Solve the Elvis Problem with Convex Bounded Velocity Sets (`arXiv:2303.08281`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the generalized Elvis minimal-time problem, optimality conditions, and bisection algorithm from Clinten A. Graham, Frederic Marazzato, and Peter R. Wolenski, *A bisection method to solve the Elvis problem with convex bounded velocity sets* (`arXiv:2303.08281`, March 14, 2023). All theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Formalization Notes

The notes below record two discrepancies identified during formalization of the compiled LaTeX source of Clinten A. Graham, Frederic Marazzato, and Peter R. Wolenski, *A bisection method to solve the Elvis problem with convex bounded velocity sets* (`arXiv:2303.08281`, March 14, 2023; `Algorithm.tex`, lines `1–382`). Both items are backed by compiling counterexamples on genuine admissible velocity sets (`VariationalAnalysis.IsAdmissibleDynamics` in `EuclideanSpace ℝ (Fin 2)`) and proved amended theorems in [`Errata.lean`](Papers/arxiv_2303_08281/Errata.lean) and [`Bisection.lean`](Papers/arxiv_2303_08281/Bisection.lean).

### 1. Swapped endpoint updates in Algorithm 1, Step 4(b)–(c) (`Algorithm.tex:245–246`)

#### Source statement
Under the standing assumption $\Pi_\Sigma(\mathbf{x}_0) < \Pi_\Sigma(\mathbf{x}_1)$ (`Algorithm.tex:216`), Step 1 sets $l^0 := \Pi_\Sigma(\mathbf{x}_0)$, $r^0 := \Pi_\Sigma(\mathbf{x}_1)$, and $y^0 := \frac{1}{2}(l^0 + r^0)$, so $l^k < y^k < r^k$. At iteration $k$, $\delta = \Pi_\Sigma(\zeta_0^k + \zeta_1^k)$ belongs to the 1D subdifferential $\partial \phi(y^k)$ of $\phi(y) := \gamma_{F_0}((y, 0)^\top - \mathbf{x}_0) + \gamma_{F_1}(\mathbf{x}_1 - (y, 0)^\top)$ (`subgradient_elvisObj1D_of_normalCone`). Step 4 (`Algorithm.tex:245–246`) writes:
- **(b)** If $\delta < -\varepsilon$, set $l^{k+1} := l^k$, $y^{k+1} := \frac{1}{2}(r^k + y^k)$, and $r^{k+1} := y^k$.
- **(c)** If $\delta > \varepsilon$, set $r^{k+1} := r^k$, $y^{k+1} := \frac{1}{2}(l^k + y^k)$, and $l^{k+1} := y^k$.

#### Note
Because $\delta \in \partial \phi(y^k)$, convexity of $\phi$ gives $\phi(t) \ge \phi(y^k) + \delta (t - y^k)$ for all $t \in \mathbb{R}$.
- When $\delta < -\varepsilon \le 0$, $\phi(t) > \phi(y^k)$ for every $t < y^k$, so any minimizer $y^*$ must satisfy $y^* \ge y^k$ (the right half-interval $[y^k, r^k]$). Retaining $[l^k, y^k]$ discards $[y^k, r^k]$ (and hence $y^*$ whenever $y^* > y^k$), while simultaneously setting $y^{k+1} = \frac{1}{2}(r^k + y^k) > y^k$ places $y^{k+1}$ outside $[l^{k+1}, r^{k+1}] = [l^k, y^k]$.
- Symmetrically, when $\delta > \varepsilon \ge 0$, $\phi(t) > \phi(y^k)$ for every $t > y^k$, so $y^* \le y^k$ (the left half-interval $[l^k, y^k]$). Retaining $[y^k, r^k]$ discards $y^*$ whenever $y^* < y^k$, while setting $y^{k+1} = \frac{1}{2}(l^k + y^k) < y^k$ places $y^{k+1}$ outside $[l^{k+1}, r^{k+1}] = [y^k, r^k]$.

#### Compiling counterexamples & repair
- **Counterexamples**: [`counterexample_paperStep4b_ejects_iterate_and_minimizer`](Papers/arxiv_2303_08281/Errata.lean#L279-L371) and [`counterexample_paperStep4c_ejects_iterate_and_minimizer`](Papers/arxiv_2303_08281/Errata.lean#L377-L469) take $F_0 = F_1 = \overline{B}(0, 1)$ (`isotropicBall 1`), $\mathbf{x}_0 = (0, -1)^\top \in \mathcal{M}_0$, $\mathbf{x}_1 = (0, 1)^\top \in \mathcal{M}_1$, and $\varepsilon = \tfrac{1}{10}$, for which $(0, 0)^\top$ is the unique solution ($y^* = 0$):
  - From $[l, r] = [-3, 1]$ with $y = -1$, exact subgradients yield $\delta = -\sqrt{2} < -\tfrac{1}{10}$, and `paperStep4b (-3) 1 (-1) = (-3, -1, 0)` places both $y' = 0$ and $y^* = 0$ outside $[-3, -1]$.
  - From $[l, r] = [-1, 3]$ with $y = 1$, exact subgradients yield $\delta = \sqrt{2} > \tfrac{1}{10}$, and `paperStep4c (-1) 3 1 = (1, 3, 0)` places both $y' = 0$ and $y^* = 0$ outside $[1, 3]$.
- **Formalized statement**: Keep the midpoint formula $y^{k+1} = \frac{1}{2}(l^{k+1} + r^{k+1})$ aligned with the interval:
  - When $\delta < -\varepsilon$, set $l^{k+1} := y^k$, $r^{k+1} := r^k$, and $y^{k+1} := \frac{1}{2}(y^k + r^k)$.
  - When $\delta > \varepsilon$, set $l^{k+1} := l^k$, $r^{k+1} := y^k$, and $y^{k+1} := \frac{1}{2}(l^k + y^k)$.
  (And swap the roles of $l$ and $r$ when $l^0 > r^0$, as in Remark 3.1.) Proved in [`repairedStep_preserves_bracket`](Papers/arxiv_2303_08281/Errata.lean) and [`bisection_linear_convergence`](Papers/arxiv_2303_08281/Bisection.lean).

---

### 2. Initial bracket $[\Pi_\Sigma(\mathbf{x}_0), \Pi_\Sigma(\mathbf{x}_1)]$ need not enclose a minimizer (`Algorithm.tex:227, 258–264`)

#### Source statement
Step 1 of Algorithm 1 (`Algorithm.tex:227`) sets $l^0 := \Pi_\Sigma(\mathbf{x}_0)$ and $r^0 := \Pi_\Sigma(\mathbf{x}_1)$, and Section 3.2 (`Algorithm.tex:258–264`) infers $|y^k - y| \le d^k = d^0 / 2^k \to 0$ assuming the optimal crossing coordinate $y$ remains inside $[l^k, r^k]$.

#### Note
For general convex bounded velocity sets $F_0, F_1 \in \mathcal{C}_0$ that are not symmetric across the $y$-axis (even centered ellipses containing $0$ in their interior), the anisotropic drift can shift every optimal crossing point strictly outside $[\Pi_\Sigma(\mathbf{x}_0), \Pi_\Sigma(\mathbf{x}_1)]$. Because bisection only explores subsets of $[l^0, r^0]$, starting from $[\Pi_\Sigma(\mathbf{x}_0), \Pi_\Sigma(\mathbf{x}_1)]$ cannot converge to $y^*$ in such cases.

#### Counterexample and Formalization
- **Counterexample**: [`counterexample_initial_bracket_misses_minimizer`](Papers/arxiv_2303_08281/Errata.lean) takes the admissible sheared centered ellipse
  $$F_0 = \{(u, v) \in \mathbb{R}^2 \mid (u - 4v)^2 + v^2 \le 1\} \in \mathcal{C}_0, \qquad F_1 = \overline{B}(0, 1) \in \mathcal{C}_0,$$
  with $\mathbf{x}_0 = (-1, -1)^\top \in \mathcal{M}_0$ and $\mathbf{x}_1 = (1, 1)^\top \in \mathcal{M}_1$, so $\Pi_\Sigma(\mathbf{x}_0) = -1 < 1 = \Pi_\Sigma(\mathbf{x}_1)$. Along $\Sigma$,
  $$\phi(t) = \sqrt{(t - 3)^2 + 1} + \sqrt{(t - 1)^2 + 1},$$
  which attains its unique global minimum at $y^* = 2 \notin [-1, 1]$ with $\phi(2) = 2\sqrt{2}$, whereas $\phi(t) > 2\sqrt{2}$ for every $t \in [-1, 1]$.
- **Amended statements**:
  1. **Arbitrary $F_0, F_1 \in \mathcal{C}_0$**: Initialize from any enclosing bracket $[l^0, r^0]$ containing a minimizer $y^*$; coercivity of $\phi$ provides an explicit valid bracket $[-B, B]$ directly from outer/inner ball bounds on $F_0, F_1$ ([`minimizer_mem_Icc_of_ball_bounds`](Papers/arxiv_2303_08281/Bisection.lean), [`exists_enclosing_bracket`](Papers/arxiv_2303_08281/Bisection.lean), [`repaired_initial_bracket_exists`](Papers/arxiv_2303_08281/Errata.lean)).
  2. **Sufficient symmetry condition**: When both $F_0$ and $F_1$ are invariant under horizontal reflection $(u, v) \mapsto (-u, v)$ (such as centered balls and axis-aligned ellipses), $[\min(\Pi_\Sigma(\mathbf{x}_0), \Pi_\Sigma(\mathbf{x}_1)), \max(\Pi_\Sigma(\mathbf{x}_0), \Pi_\Sigma(\mathbf{x}_1))]$ always encloses a minimizer (and every minimizer if at least one of $F_0, F_1$ is strictly convex; proved in [`exists_minimizer_mem_Icc_of_xReflect`](Papers/arxiv_2303_08281/Bisection.lean) and [`minimizer_mem_Icc_of_xReflect`](Papers/arxiv_2303_08281/Bisection.lean)).

## Source & Attribution

- **Title**: *A Bisection Method to Solve The Elvis Problem With Convex Bounded Velocity Sets*
- **Author(s)**: Clinten A. Graham, Frederic Marazzato, Peter R. Wolenski
- **Copyright**: Copyright © 2023 Clinten A. Graham, Frederic Marazzato, Peter R. Wolenski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.08281v1 (`arXiv:2303.08281v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Source Boundary

This formalization covers **Sections 1–4** (**Sections 1, 2, 3, 4.1, and 4.2**, including Remark 2.2 and Remark 3.1) of the compiled text of `Algorithm.tex` (`lines 1–382`, ending at `\end{document}`), excluding `%`-commented draft blocks.

- **External source assets**: The macro file `COTElvisMacros.mac` and the five external figure files in `pics/` (`pics/ref_ellipse_v2.pdf`, `pics/convergence_ellipse_v2.pdf`, `pics/polygon_velocities_v2.pdf`, `pics/polygon_raycast_v2.pdf`, `pics/convergence_poly_v2_reg2.pdf`) are absent from the staged source directory. Figure 1 is inline TikZ in `Algorithm.tex`, Section 4.1 specifies its ellipses explicitly in the compiled text, and Section 4.2 is formalized via the canonical square–diamond pair `unitSquare` and `diamondSquare` (generalized to `scaledSquare c` and `shiftedDiamond c q` for `0 < c`, `q ≤ 0`), realizing the three solution regions, the Region 1 two-step halt at $y^{\mathrm{ref}} = -1.5$, and the Region 2 continuous linear convergence to $y^{\mathrm{ref}} = 0.5$.
- **Formalization notes repairs**: Two statements in Section 3 (`Algorithm.tex:227, 245–246, 258–264`) require corrections for full mathematical soundness; both are documented with compiling counterexamples on admissible velocity sets and proved repairs in `## Formalization Notes` and [`Papers/arxiv_2303_08281/Errata.lean`](Papers/arxiv_2303_08281/Errata.lean).

## Module Overview

| Source Section | Module | Main Contents |
|:--- |:--- |:--- |
| Sections 1–2 (`Algorithm.tex:64–212`) | [`Problem.lean`](Papers/arxiv_2303_08281/Problem.lean) | Planar half-spaces (`lowerHalfPlane`, `upperHalfPlane`, `xAxisInterface`), generalized Elvis problem `(P)` (`elvisCost`, `IsElvisSolution`), existence (`exists_isElvisSolution`), subgradient optimality characterization (`isElvisSolution_iff_exists_subgradient`), uniqueness under strict convexity (`isElvisSolution_unique_of_strictConvex`), polar admissibility (`isAdmissibleDynamics_polar`), optimal velocities (`optimalVelocity_props`), and Classical Snell's Law (`snellsLaw_of_isotropic`). |
| Section 3 (`Algorithm.tex:213–266`) | [`Bisection.lean`](Papers/arxiv_2303_08281/Bisection.lean) | 1D reduction (`xAxisProj`, `xAxisPoint`, `elvisObj1D`), subdifferential existence and normal-cone correspondence (`exists_bisectionSubgradients`, `subgradient_elvisObj1D_of_normalCone`), repaired Algorithm 1 (`bisectionStep`, `bisectionSeq`, `bisectionSeqChosen`), Remark 3.1 reversed-endpoint update (`bisectionStepInverted`, `bisectionSeqInverted`), linear $O(2^{-k})$ convergence (`bisection_linear_convergence`, `bisectionSeqChosen_linear_convergence`), universal coercivity brackets (`exists_enclosing_bracket`), and $Y$-axis reflection-symmetry brackets (`exists_minimizer_mem_Icc_of_xReflect`, `minimizer_mem_Icc_of_xReflect`). |
| Section 4.1 & Remark 2.2 (`Algorithm.tex:186–188, 295–315`) | [`Examples.lean`](Papers/arxiv_2303_08281/Examples.lean) | Elliptic velocity sets (`ellipseF₀`, `ellipseF₁`), explicit Minkowski gauges (`gauge_ellipseF₀`, `gauge_ellipseF₁`), unique minimizer (`existsUnique_isElvisSolution_ellipse`), certified reference bracket $y^* \in (-0.402, -0.401)$ matching $y^{\mathrm{ref}} = -0.401$ (`ellipse_minimizer_bracket`), unit $\ell_\infty$ square non-uniqueness (`unitSquare`, `isElvisSolution_unitSquare_Icc`), and explicit Snell/subgradient instantiations. |
| Section 4.2 (`Algorithm.tex:342–363`) | [`Polyhedral.lean`](Papers/arxiv_2303_08281/Polyhedral.lean) | Polyhedral velocity sets `unitSquare` and `diamondSquare` (and scaled/shifted family `scaledSquare c`, `shiftedDiamond c q`), three-region solution characterization relative to $\Pi_\Sigma(\mathbf{x}_1)$ with $\mathbf{x}_0 = (0, -1)^\top$ (`polyhedral_region1_iff`, `polyhedral_region2_iff`, `polyhedral_region3_iff`), Region 1 non-uniqueness and two-step halt at $y^{\mathrm{ref}} = -1.5$ for $\mathbf{x}_1 = (-2, 1)^\top$ (`polyReg1_bisection_halts_two_steps`), and Region 2 uniqueness plus continuous linear $O(2^{-k})$ bisection convergence to $y^{\mathrm{ref}} = 0.5$ for $\mathbf{x}_1 = (0.5, 1)^\top$ (`polyReg2_bisectionSeqChosen_continuous_convergence`). |
| Section 3 formalization notes (`Algorithm.tex:227, 245–246, 258–264`) | [`Errata.lean`](Papers/arxiv_2303_08281/Errata.lean) | Counterexamples on genuine `VariationalAnalysis.IsAdmissibleDynamics` velocity sets and sharp amended theorems for Algorithm 1 Step 4(b)–(c) and the initial bracket $[\Pi_\Sigma(\mathbf{x}_0), \Pi_\Sigma(\mathbf{x}_1)]$. |
| Umbrella export | [`Papers/arxiv_2303_08281/`](Papers/arxiv_2303_08281/) | Re-exports `Problem`, `Bisection`, `Examples`, `Polyhedral`, and `Errata`. |

## Verification

Build, lint, module-system, and axiom checks can be run scoped to the paper target:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2303_08281
lake exe axioms --module Papers.arxiv_2303_08281
```
