# Formalization of `arXiv:2303.15573`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *On the integration of Dantzig-Wolfe and Fenchel decompositions via directional normalizations* by François Lamothe, Alain Haït, Emmanuel Rachelson, Claudio Contardo, and Bernard Gendron (`arXiv:2303.15573`).

## Source & Attribution

- **Title**: *On the integration of Dantzig-Wolfe and Fenchel decompositions via directional normalizations*
- **Author(s)**: François Lamothe, Alain Haït, Emmanuel Rachelson, Claudio Contardo, Bernard Gendron
- **Copyright**: Copyright © 2023 François Lamothe, Alain Haït, Emmanuel Rachelson, Claudio Contardo, Bernard Gendron (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.15573 (`arXiv:2303.15573v1`); arXiv math.OC
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every mathematical definition, proposition, lemma, theorem, and algorithmic convergence proof in the compiled LaTeX source (`main.tex`, Sections 2–7 and Appendices A–C) is formalized under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no additional axioms.

- Section 8 (*Experimental study*, `main.tex:610–784`) and *Conclusions* (`main.tex:785–800`) report empirical benchmark runs in Python/Gurobi/MINKNAP and prose discussion, containing no mathematical theorems.
- Five minor source discrepancies in the compiled preprint (in the Conforti–Wolsey generator-necessity remark at `main.tex:332`, the sign of the UFP natural-normalization bound at `main.tex:584, 590`, the mismatched point in Boyd Lemma 1 at `main.tex:830`, the reversed inequality in Boyd Lemma 2 at `main.tex:838`, and the sign of the constant term in the Appendix B knapsack complementation at `main.tex:922`) are documented in [Formalization Notes](#formalization-notes), each paired with a formal counterexample and repaired theorem used in the downstream proofs.

## Module Map

- **`Papers/arxiv_2303_15573/`**: Top-level import umbrella exporting all five paper modules in `namespace Papers.arxiv_2303_15573`.
- **`Papers/arxiv_2303_15573/Defs.lean`**: Section 2 MILP decomposition `(P)`, polyhedra `LR₁`, `LR₂`, `Q₂`, optimization oracle `(O)`, Section 3 inner/outer approximations `(DW)` and `(F)`, Section 4 separation normalizations `(S)`/`(D)`, and Section 7 soft-capacity unsplittable flow problem (`SoftUFPInstance`, `ufpArcCapBinary`, `ufpArcCapPoly`), together with concrete 2D relaxation-gap and UFP witnesses.
- **`Papers/arxiv_2303_15573/MasterDuality.lean`**: Section 3.1.2–3.1.3 Dantzig–Wolfe LP strong duality, bound decomposition, subproblem invalidation, and a concrete 2D degeneracy witness; Section 3.2 Fenchel master stopping/separation dichotomy; Section 4 Conforti–Wolsey valid-cut cone representation, unit-interval counterexample to unconditional necessity of `(0, 1)`, sharp necessity characterization, and single-hyperplane facet generation; Section 4.1 norm-normalized separation `‖π‖ ≤ 1` weak/strong duality and a 2D hexagon witness showing an optimal `ℓ₂` cut need not induce a facet.
- **`Papers/arxiv_2303_15573/DirectionalNormalizations.lean`**: Section 4.2 general symmetric linear-normalization `|φ(d)| ≤ 1` extreme-point-to-facet correspondence; intercept normalization `|π₀| ≤ 1` weak/strong LP duality, boundedness characterization via `PointedCone.hull ℝ Q₂`, interior-origin sufficiency, and translation equivalence; directional normalization `|(x̂ - x̌) · π| ≤ 1` weak/strong LP duality, line-intersection boundedness criterion, boundary-segment optimality, and unbounded optimal-cut family (including the 2D hexagon example of Figure 4b).
- **`Papers/arxiv_2303_15573/IterativeSubproblem.lean`**: Section 5 Algorithm 1 (`algo:Fenchel_sp`) segment projection dynamics, monotonicity, stopping optimality, and directional segment invariance; Appendix A.1 facet-secondary finite termination bound `polyhedronFacetCount Q₂`; Appendix A.2 counterexamples and repairs for Boyd Lemmas 1–2 and full finite convergence proof (Steps 1 and 2.1–2.3) for any definite norm.
- **`Papers/arxiv_2303_15573/HybridCouplingAndUFP.lean`**: Section 6 hybrid DW–Fenchel master bounds, termination criterion, and Proposition 1 (`claim_degeneracy`, all-or-none invalidation of DW dual optima); Section 7 UFP arc-path projection and Section 7.1 natural normalization counterexample and repaired strong LP duality; Section 7.2 and Appendix B Büther–Briskorn two-knapsack reduction (with sign counterexample and exact equivalence); Appendix C dimensionality reduction and sequential lifting characterization and validity.

### Supporting Reusable Modules

- **`PaperLib/Optimization/IntegerProgramming/ValidCutCone.lean`**: Conforti–Wolsey valid-cut cone representation, irredundant affine/facet generator necessity, extreme-ray-to-facet correspondence, and `Optimization.LinearCut` bridge.
- **`PaperLib/Analysis/Convex/NormSubgradientAngle.lean`**: Finite-dimensional definite seminorm equivalence, dual norms (`Seminorm.dualNorm`), norm-normalized separation strong duality, and Boyd's dual-norm subgradient and acute-angle lemmas.

## Formalization Notes

This file records minor mathematical discrepancies identified in the compiled LaTeX source `main.tex` of François Lamothe, Alain Haït, Emmanuel Rachelson, Claudio Contardo, and Bernard Gendron, *"On the integration of Dantzig-Wolfe and Fenchel decompositions via directional normalizations"* (`arXiv:2303.15573`). Every discrepancy below is locally repairable; for each item, we formalize both a counterexample to the literal statement and the sharp repaired result under standard Lean axioms, and prove all downstream claims using the repaired statements.

1. **Conforti–Wolsey valid-cut cone generator necessity (`main.tex:332`, Section 4.2, Theorem)**
   - **Literal text**: After stating $\mathcal{C}(P) = \mathrm{cone}((0, 1), (\pi^j, \pi_0^j)_{j \in J^{\le}}) + \mathrm{vect}((\pi^j, \pi_0^j)_{j \in J^=})$ for a nonempty polyhedron $P$, the theorem adds: *"In addition, all these vectors are necessary for the previous representation."*
   - **Discrepancy**: While every irredundant facet generator $(\pi^j, \pi_0^j)$ ($j \in J^{\le}$) and affine-hull generator $(\pi^j, \pi_0^j)$ ($j \in J^=$) is indeed strictly necessary, the trivial ray $(0, 1)$ is redundant whenever the reversed facet inequalities are jointly infeasible on $\mathrm{aff}(P)$ (in particular, for every bounded polyhedron with at least two opposing facets). For $P = [0, 1] \subset \mathbb{R}$, the facet inequalities $-x \le 0$ and $x \le 1$ already sum to $(0, 1) = (-1, 0) + (1, 1)$.
   - **Formalization**:
     - Counterexample: `Papers.arxiv_2303_15573.exists_conforti_wolsey_necessity_counterexample` (from `Optimization.IntegerProgramming.exists_trivial_cut_mem_cone_unitInterval`).
     - Sharp characterization: `Papers.arxiv_2303_15573.conforti_wolsey_exact_necessity` (proving strict necessity of all facet and affine-hull generators and the exact iff criterion for $(0, 1)$ via `Optimization.IntegerProgramming.trivial_cut_not_mem_cone_iff`, with ray witness `exists_trivial_cut_not_mem_cone_ray`).

2. **Sign of the UFP natural-normalization constraint (`main.tex:584, 590`, Section 7.1, `(S)`)**
   - **Literal text**: The dual `(S)` of the overflow-minimization program `(D)` (`main.tex:569–575`, $\min_{\lambda^g \ge 0, z \ge 0} z$ subject to $\sum_g \lambda^g f^g = \widecheck{f}$, $\sum_g \lambda^g o^g = \widecheck{o} + z$, $\sum_g \lambda^g = 1$) is written with constraint $\pi_o \le -1$ (`main.tex:584`, repeated in prose at `main.tex:590`).
   - **Discrepancy**: Because $z \ge 0$ enters the constraint $\sum_g \lambda^g o^g - z = \widecheck{o}$ with coefficient $-1$, LP duality gives $-\pi_o \le 1$, i.e., $\pi_o \ge -1$ (together with $\pi_o \le 0$ forced by validity on the recession ray $o \to +\infty$). Imposing $\pi_o \le -1$ breaks weak and strong duality and renders `(S)` unbounded above on separated points even when `(D)` is feasible. For $K = \{0\}$, $D_0 = 2$, $c_a = 1$, $\widecheck{f} = (1)$, $\widecheck{o} = 0$, `(D)` is feasible with $z = 1$, whereas $(\pi, \pi_o, \pi_0) = (2M, -M, M)$ satisfies all constraints of literal `(S)` for every $M \ge 1$ with objective $M \to +\infty$.
   - **Formalization**:
     - Counterexample: `Papers.arxiv_2303_15573.exists_ufp_nat_literal_counterexample`.
     - Repaired weak and strong duality: `Papers.arxiv_2303_15573.ufp_nat_weak_duality` and `Papers.arxiv_2303_15573.ufp_nat_strong_duality` under `-1 ≤ πo` (`IsUFPNatSepFeasibleRepaired`).

3. **Mismatched separated point in Boyd Lemma 1 (`main.tex:830`, Appendix A.2, Lemma `lemme_coupe_sous_gradient`)**
   - **Literal text**: *"Let $\lambda^* x \le \lambda^* x^*$ be the cut generated during the separation of a point $\widehat{x}$ from a polyhedron $Q_2$ with the normalization $\|\pi\| \le 1$ where $x^*$ is the optimal solution of the dual of the separation problem. Then $-\lambda^*$ is a sub-gradient of $x \mapsto \|x - \widecheck{x}\|^*$ in $x^*$."*
   - **Discrepancy**: The separated point is written $\widehat{x}$ instead of $\widecheck{x}$. When $\widehat{x} \ne \widecheck{x}$, separating $\widehat{x}$ does not place $-\lambda^*$ in $\partial \|\cdot - \widecheck{x}\|^* (x^*)$ (as demonstrated on the 2D unit simplex with $\widehat{x} = (-1, 0)$ and $\widecheck{x} = (0, -1)$). In the proof at `main.tex:860`, the lemma is applied with both points equal to the iterate $x^{(i)}$.
   - **Formalization**:
     - Counterexample: `Papers.arxiv_2303_15573.exists_boyd_lemma1_literal_counterexample`.
     - Repaired lemma: `Papers.arxiv_2303_15573.boyd_lemma1_subgradient_repaired` (and `Convex.mem_subdifferential_dualNorm_sub_of_minDist`).

4. **Reversed inequality in Boyd Lemma 2 (`main.tex:838`, Appendix A.2, Lemma `lemme_angle`)**
   - **Literal text**: *"For each norm, there exists an angle $\theta_{\min} > 0$ such that at any point $x$ and for any sub-gradient $\lambda$ of this norm in $x$: $\angle(\lambda, x) \ge \frac{\pi}{2} - \theta_{\min}$."*
   - **Discrepancy**: The inequality sign is reversed relative to Boyd (1995) and the downstream step `main.tex:860` (which uses $\angle(-\lambda^*, x^* - x^{(i)}) \le \frac{\pi}{2} - \theta_{\min}$): for the Euclidean norm on $\mathbb{R}^2$, at $x = (1, 0) \ne 0$ the subgradient $g = (1, 0)$ has $\angle(g, x) = 0 < \frac{\pi}{2} - \theta_{\min}$ for every $\theta_{\min} \in (0, \pi/2)$. (The domain guard $x \ne 0$ is added quietly since $\angle(\lambda, 0)$ is mathematically undefined.)
   - **Formalization**:
     - Counterexample: `Papers.arxiv_2303_15573.exists_boyd_lemma2_literal_ge_counterexample`.
     - Repaired lemma: `Papers.arxiv_2303_15573.boyd_lemma2_angle_repaired` (via `Convex.exists_angle_subdifferential_seminorm_le`), yielding $\theta_{\min} \in (0, \pi/2)$ with $\angle(g, x) \le \frac{\pi}{2} - \theta_{\min}$ for all $x \ne 0$ and $g \in \partial q(x)$.

5. **Sign of constant term in the Appendix B knapsack complementation (`main.tex:922`, Appendix B)**
   - **Literal text**: Substituting $o_a = \sum_{k \in K} f_a^k D_k - c_a$ and $\bar{f}_a^k = 1 - f_a^k$ into $\sum_k \pi^k f_a^k - \pi_o o_a$, `main.tex:922` states that the constant term is $C = \sum_{k \in K} (\pi^k - \pi_o d^k) - \pi_o c_a$ (alongside minor index notation slips $f_e^k, o_e, d^k$ for $f_a^k, o_a, D_k$ at `main.tex:906–922`).
   - **Discrepancy**: Expanding $\sum_k \pi^k (1 - \bar{f}_a^k) - \pi_o (\sum_k (1 - \bar{f}_a^k) D_k - c_a)$ yields $+\pi_o c_a$, not $-\pi_o c_a$. For $K = \{0\}$, $D_0 = 5$, $c_a = 2$, $\pi^0 = 1$, $\pi_o = 1$, $f_a^0 = 1$, $o_a = 3$ ($\bar{f}_a^0 = 0$), the true oracle objective is $-2$, matching $+\pi_o c_a$, whereas the literal formula gives $-6$.
   - **Formalization**:
     - Counterexample: `Papers.arxiv_2303_15573.exists_ufp_knapsack_constant_counterexample`.
     - Repaired identity and equivalence: `Papers.arxiv_2303_15573.ufp_knapsack_case2_identity` and `Papers.arxiv_2303_15573.ufp_knapsack_two_case_equivalence`.
