# Identifiability and Generalizability in Constrained Inverse Reinforcement Learning

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical framework, theorems, and proofs from Andreas Schlaginhaufen and Maryam Kamgarpour, *"Identifiability and Generalizability in Constrained Inverse Reinforcement Learning"* (`arXiv:2306.00629v1`).

## Formalization Notes

All notes below refer to the compiled LaTeX source `main.tex` of Andreas Schlaginhaufen and Maryam Kamgarpour, *"Identifiability and Generalizability in Constrained Inverse Reinforcement Learning"* (`arXiv:2306.00629v1`). Every discrepancy identified during formalization has a machine-checked counterexample on genuine CMDPs or discrete probability distributions and a sharpened, proved formulation in Lean 4.

### 1. Strict Convexity of Policy Regularizers on Occupancy Vectors

- **Source location**: Section 3.1, `prop:convexity` (`main.tex`, lines 305–311) and Appendix B.2 (`main.tex`, lines 796–831).
- **Note**: The proposition states unconditionally that if $\Omega : \Delta_{\mathcal{A}} \to \mathbb{R}$ is strictly convex, then $f(\boldsymbol{\mu}) = \mathbb{E}_{(s,a)\sim\boldsymbol{\mu}}[\Omega(\boldsymbol{\pi}^{\boldsymbol{\mu}}(\cdot \mid s))]$ is strictly convex. Because $f$ is positively $1$-homogeneous on $\mathbb{R}_+^{nm}$ ($f(t\boldsymbol{\mu}) = t f(\boldsymbol{\mu})$ for $t \ge 0$), $f$ is affine along rays from the origin and fails strict convexity on $\mathbb{R}_+^{nm}$. Moreover, when $|\mathcal{S}| \ge 2$, distinct distributions $\boldsymbol{\mu}, \boldsymbol{\nu} \in \Delta_{\mathcal{S}\times\mathcal{A}}$ supported on disjoint state sets can share the same conditional policy, so strict convexity also fails on $\Delta_{\mathcal{S}\times\mathcal{A}}$ (as previously noted in Jeon et al. 2020 and remarked in Footnote 2). The paper's proof uses $\boldsymbol{\mu} \neq \bar{\boldsymbol{\mu}}$ and strictly positive weights on $\mathcal{V} \cap \mathcal{W}$, which yields strict convexity only when $\boldsymbol{\pi}^{\boldsymbol{\mu}} = \boldsymbol{\pi}^{\bar{\boldsymbol{\mu}}}$ forces $\boldsymbol{\mu} = \bar{\boldsymbol{\mu}}$ (for instance on the Bellman flow polytope $\mathcal{M}$ via the occupancy–policy bijection).
- **Lean counterexamples** (`OccupancyMap.lean`):
  - `not_strictConvexOn_policyReg_nonnegOrthant`: refutes strict convexity of `policyReg Ω` on $\mathbb{R}_+^{nm}$ for any nonempty finite $\mathcal{S}, \mathcal{A}$ and any $\Omega$.
  - `not_strictConvexOn_policyReg_probSimplex`: refutes strict convexity of `policyReg Ω` on $\Delta_{\mathcal{S}\times\mathcal{A}}$ whenever $|\mathcal{S}| \ge 2$ and $\mathcal{A}$ is nonempty.
- **Formalized statement**: `strictConvexOn_policyReg_bellmanFlowSet` (`OccupancyMap.lean`), together with `strictConvexOn_entropyReg_bellmanFlowSet` and `strictConvexOn_relEntropyReg_bellmanFlowSet` (`Entropy.lean`), proves strict convexity on the Bellman occupancy polytope $\mathcal{M}$ (hence on $\mathcal{F} \subseteq \mathcal{M}$).

### 2. Literal Slater Condition ($\mathbf{relint}\,\mathcal{F} \neq \emptyset$) vs. Strict Feasibility

- **Source location**: Section 3.2, `ass:slater` and Footnote 1 (`main.tex`, lines 336–338), `prop:strong_duality` (lines 343–348), Appendix B.1 `app:prop:vanishing_policy` (lines 763–784), and `app:cor:essential_smoothness` (lines 709–716).
- **Note**: Assumption `ass:slater` is stated literally as $\mathbf{relint}\,\mathcal{F} \neq \emptyset$. In finite-dimensional Euclidean space, every nonempty convex set has a nonempty relative interior (`relint_nonempty_iff_nonempty`), so $\mathbf{relint}\,\mathcal{F} \neq \emptyset$ reduces to $\mathcal{F} \neq \emptyset$. Consequently:
  1. It does not imply the existence of a strictly positive feasible occupancy measure satisfying $\langle \mathbf{\Psi}_k, \boldsymbol{\mu} \rangle < b_k$, even though that strictly interior point is used explicitly in the proofs of `app:prop:vanishing_policy` (line 767) and `thm:intersection` (lines 1039–1047).
  2. For a general continuous strictly convex regularizer $f$ on $\mathbb{R}_+^{nm}$ whose boundary derivative blows up (e.g., $f(\mu_0, \mu_1) = (\mu_0 - 1)^2 + 2\mu_1^2 - \sqrt{\mu_1}$), feasibility on a boundary face ($\mu_1 \le 0$) satisfies $\mathbf{relint}\,\mathcal{F} \neq \emptyset$, yet neither dual attainment nor unconstrained equivalence (`prop:strong_duality`) holds.
  3. On an MDP with an unreachable state, $\mathbf{relint}\,\mathcal{M} \neq \emptyset$ holds trivially, yet `app:prop:vanishing_policy` fails when $\nu(s_{\mathrm{unreach}}) = 0$ and the arbitrary extracted policy on unvisited states is positive (uniform $1/m$).
- **Lean counterexamples**:
  - `exists_relint_nonempty_not_hasStrictSlater` (`FeasibleGeometry.lean`): $\mathbf{relint}\,\mathcal{F} \neq \emptyset$ without strict positivity/slackness.
  - `exists_relint_nonempty_strong_duality_fails` (`Duality.lean`): continuous strictly convex $f$ on $\mathbb{R}_+^{nm}$ with $\mathbf{relint}\,\mathcal{F} \neq \emptyset$, where no dual minimizer $\boldsymbol{\xi}^* \ge \mathbf{0}$ exists and $\mathsf{RL}_{\mathcal{F}}(\mathbf{r}) = \mathsf{RL}_{\mathcal{M}}(\mathbf{r} - \mathbf{\Psi}\boldsymbol{\xi})$ fails for all $\boldsymbol{\xi} \ge \mathbf{0}$.
  - `exists_vanishing_policy_fails_without_slater` (`Entropy.lean`): 2-state unconstrained MDP with unreachable state $1$ where $\mathbf{relint}\,\mathcal{M} \neq \emptyset$ and $\nu(1) = 0$ while $\boldsymbol{\pi}^{\boldsymbol{\mu}} > \mathbf{0}$ everywhere.
- **Formalized statement**: `HasStrictSlater` (`∃ μ ∈ F, (∀ sa, 0 < μ sa) ∧ ∀ k, ⟪Ψ k, μ⟫_ℝ < b k`) in `FeasibleGeometry.lean` restores `prop_strong_duality`, `prop_strong_duality_on` (`Duality.lean`), `stateSum_pos_of_forall_extractedPolicy_pos`, `exists_extractedPolicy_eq_zero_of_exists_stateSum_eq_zero`, `essentialSmoothOn_entropyReg`, and `essentialSmoothOn_relEntropyReg` (`Entropy.lean`). Note also that `normalCone_feasibleSet_eq` (`FeasibleGeometry.lean`) holds unconditionally on $\mathcal{F}$, and the polyhedral Moreau–Rockafellar theorem holds under $\mathcal{F} \cap \mathbf{relint}\,\mathcal{X} \neq \emptyset$ (as noted in Footnote 1).

### 3. One-State Gradient Formula for Normalized Entropy Regularization

- **Source location**: Appendix B.1, `app:prop:entropy_regularization` part (a) (`main.tex`, lines 725 and 748).
- **Note**: Proposition `app:prop:entropy_regularization` asserts in part (a) that for $n = 1$, the gradients of $f_1(\boldsymbol{\mu}) = -\beta \mathbb{E}_{(s,a)\sim\boldsymbol{\mu}}[H(\boldsymbol{\pi}^{\boldsymbol{\mu}}(\cdot \mid s))]$ and $f_2(\boldsymbol{\mu}) = \beta \mathbb{E}_{(s,a)\sim\boldsymbol{\mu}}[D_{\mathrm{KL}}(\boldsymbol{\pi}^{\boldsymbol{\mu}}(\cdot \mid s) \parallel \boldsymbol{\pi}_0(\cdot \mid s))]$ on $\mathbf{relint}\,\Delta_{\mathcal{S}\times\mathcal{A}}$ are $\nabla f_1(\boldsymbol{\mu}) = \beta(\log \boldsymbol{\mu} + \mathbf{1}_m)$ and $\nabla f_2(\boldsymbol{\mu}) = \beta(\log(\boldsymbol{\mu}/\boldsymbol{\pi}_0) + \mathbf{1}_m)$, arguing that $\boldsymbol{\mu} = \boldsymbol{\pi}^{\boldsymbol{\mu}}$ when $n = 1$. While $f_1$ agrees with the unnormalized function $\beta \sum_a \mu(a) \log \mu(a)$ on the simplex $\Delta_{\mathcal{A}}$, the normalized definition (Appendix B.1, dividing by $\sum_{a'} \mu(s, a')$) extends off the simplex onto $\mathbb{R}_{>0}^{1\times m}$ as a positively $1$-homogeneous function whose ambient Euclidean gradient remains $\beta \log \boldsymbol{\pi}^{\boldsymbol{\mu}}$ even when $n = 1$ (differing from $\beta(\log \boldsymbol{\mu} + \mathbf{1}_m)$ by $\beta \mathbf{1}_m \in \mathcal{U}$ for $\gamma \neq 1$). (In addition, line 719 states the condition $n > 1$ for the normalized gradient formula in Appendix B.1, though the normalized formula holds for all $n \ge 1$.)
- **Lean counterexample** (`Entropy.lean`): `exists_gradient_entropyReg_ne_unnorm_oneState` proves that at the uniform simplex point $(1/2, 1/2) \in \Delta_{\mathcal{A}} \cap \mathbf{int}\,\mathbb{R}_+^{1\times 2}$, `gradient (entropyReg 1) μ ≠ toEuclid (fun sa ↦ Real.log (μ sa) + 1)`.
- **Formalized statement**: `hasGradientAt_entropyReg`, `gradient_entropyReg_apply`, `hasGradientAt_relEntropyReg`, and `gradient_unnormEntropyReg_sub_gradient_entropyReg_mem_potentialShapingSubspace` (`Entropy.lean`).

### 4. Dual Optimal Value in the Unregularized Running Example

- **Source location**: Appendix B.4, `ex:running_example` (`main.tex`, lines 857–864).
- **Note**: For $\mathbf{r} = [0, 1]^\top$, $\mathbf{\Psi} = [0, 1]^\top$, $b = 3/4$, and $f = 0$, the dual function is correctly computed on line 860 as $g(\xi) = 1 - \xi/4$ for $\xi \le 1$ and $3\xi/4$ for $\xi > 1$, with unique dual minimizer $\xi^* = 1$ and primal optimum $\boldsymbol{\mu}^* = [1/4, 3/4]^\top$. Line 863 then writes "leading to the dual optimal value $1/2$", whereas both the primal optimal value $\mathbf{r}^\top \boldsymbol{\mu}^*$ and $g(1) = 1 - 1/4$ equal $3/4$.
- **Lean witness** (`Duality.lean`): `running_example` formalizes the full example, verifying the piecewise formula for `cmdpDualFun`, unique minimizer $\xi^* = 1$, primal and dual optimal values equal to $3/4$, and strict inclusion $\mathsf{RL}_{\mathcal{F}}(\mathbf{r}) \subsetneq \mathsf{RL}_{\mathcal{M}}(\mathbf{r} - \mathbf{\Psi}\xi^*)$.

### 5. Domain-Intersection Qualifications in Identifiability and Intersection Theorems

- **Source location**: Section 4.2, `thm:identifiability` (`main.tex`, lines 417–428, proof in Appendix C.3, line 949), `cor:essential_smoothness_consequence` (`main.tex`, lines 466–471, proof in Appendix C.5, lines 989–1016), and `thm:intersection` (`main.tex`, lines 487–492, proof in Appendix C.6, lines 1018–1147).
- **Note**: Throughout Sections 3–4, $\mathcal{X} \subseteq \mathbb{R}^{nm}$ is an arbitrary closed convex set with $\Delta_{\mathcal{S}\times\mathcal{A}} \subseteq \mathcal{X}$ (`main.tex`, line 323). When $\mathcal{X}$ is a boundary-only or halfspace domain rather than $\mathbb{R}_+^{nm}$, three implicit intersection qualifications can fail:
  1. In Appendix C.3 (line 949), the proof sets $\mathbf{relint}(\mathbf{dom}\,\delta_{\mathcal{F}}) \cap \mathbf{relint}(\mathbf{dom}\,\bar{f}) = \mathbf{relint}\,\mathcal{F} \cap \mathbf{relint}\,\mathcal{X} = \mathbf{relint}\,\mathcal{F}$, which fails when $\mathcal{F} \cap \mathbf{relint}\,\mathcal{X} = \emptyset$ (e.g., $\mathcal{X} = \{\boldsymbol{\mu} : \sum_{s,a} \mu(s,a) \ge 1\}$ and $f(\boldsymbol{\mu}) = -\sqrt{\max(0, \sum_{s,a} \mu(s,a) - 1)}$, where $\partial_{\mathcal{X}} f(\boldsymbol{\mu}^E) = \emptyset$ despite optimality of $\boldsymbol{\mu}^E$).
  2. In `cor:essential_smoothness_consequence` (`main.tex`, lines 466–471), Assumption `ass:essential_smoothness` constrains $f$ only on $\mathbf{int}\,\mathcal{X}$. When $\mathcal{F} \cap \mathbf{int}\,\mathcal{X} = \emptyset$ (for instance $\mathcal{X} = \Delta_{\mathcal{S}\times\mathcal{A}}$, where $\mathbf{int}\,\mathcal{X} = \emptyset$), `EssentialSmoothOn` holds vacuously for $f = 0$, allowing boundary optimal occupancy measures $\boldsymbol{\mu}^E \in \mathbf{relbd}\,\mathcal{M}$. (Line 1008 also writes $f(\boldsymbol{\mu}) = \{\nabla f(\boldsymbol{\mu})\}$ for $\partial f(\boldsymbol{\mu}) = \{\nabla f(\boldsymbol{\mu})\}$.)
  3. In `thm:intersection` (`main.tex`, lines 487–492), the same degenerate $\mathcal{X} = \Delta_{\mathcal{S}\times\mathcal{A}}$ choice with $f(\boldsymbol{\mu}) = \frac{1}{2}\|\boldsymbol{\mu}\|_2^2$ gives vacuous essential smoothness and allows global generalizability (`IsGeneralizable`) across all transition kernels and constraint thresholds even when $\mathsf{IRL}_{\mathcal{R},\mathcal{F}}(\boldsymbol{\mu}^E) \not\subseteq \mathbf{r}^E + \mathrm{span}(\mathbf{1}_{nm})$.
- **Lean counterexamples**:
  - `exists_identifiability_fails_without_relint_inter` (`IdentifiabilityExamples.lean`).
  - `exists_cor_essential_smoothness_fails_when_inter_interior_empty` (`IdentifiabilityExamples.lean`).
  - `exists_thm_intersection_fails_without_inter_interior` (`Generalizability.lean`).
- **Amended formulations**: `mem_rlSet_iff_mem_subdiffOn_add_normalCone` (`Identifiability.lean`) adds $(\mathcal{F} \cap \mathbf{relint}\,\mathcal{X}).\mathrm{Nonempty}$; `rlSet_subset_relint_bellmanFlowSet` and `unrestrictedIRLSet_eq_singleton_gradient_add` (`Identifiability.lean`) add $(\mathcal{F} \cap \mathbf{int}\,\mathcal{X}).\mathrm{Nonempty}$ and `HasStrictSlater`; and `thm_intersection` (`Generalizability.lean`) adds $(\mathcal{M}^{\mathbf{P}_0} \cap \mathbf{int}\,\mathcal{X}).\mathrm{Nonempty}$, `HasStrictSlater`, and $|\mathcal{A}| \ge 2$ (all interior qualifications hold automatically for $\mathcal{X} = \mathbb{R}_+^{nm}$ under `HasStrictSlater`).

### 6. Kernel Dimension of the State-Action-State Reward Operator

- **Source location**: Appendix C.4, `app:cor:sas_rewards` (`main.tex`, lines 973–984).
- **Note**: The surjective linear map $\mathbf{A} : \mathbb{R}^{n^2 m} \to \mathbb{R}^{nm}$ defined by $(\mathbf{A}\bar{\mathbf{r}})(s, a) = \mathbb{E}_{s'\sim \mathbf{P}(\cdot\mid s,a)}[\bar{r}(s, a, s')]$ is reported as having kernel $\mathcal{V} = \ker \mathbf{A}$ of dimension $\dim \mathcal{V} = n(nm - 1)$. By rank–nullity, $\dim(\ker \mathbf{A}) = n^2 m - nm = nm(n - 1)$, which differs from $n(nm - 1) = n^2 m - n$ whenever $n \ge 2$ and $m \ge 2$.
- **Lean counterexample & amended theorem**: `finrank_ker_sasRewardOp` (`Identifiability.lean`) proves $\dim(\ker \mathbf{A}) = nm(n - 1)$, and `exists_finrank_ker_sasRewardOp_ne_paper_formula` (`IdentifiabilityExamples.lean`) exhibits the discrepancy $4 \neq 6$ at $n = m = 2$.

### 7. Constrained Soft Suboptimality and Pinsker Display in Appendix D

- **Source location**: Appendix D, `app:lemma:soft-sub-optimality` (`main.tex`, lines 1299–1303) and the KL display at lines 1304–1307.
- **Statement discrepancies**:
  1. Lemma `app:lemma:soft-sub-optimality` states as an equality for all $\boldsymbol{\mu} \in \mathcal{F}$ and $\boldsymbol{\mu}^* \in \mathsf{RL}_{\mathcal{F}}(\mathbf{r})$ that
     $J(\boldsymbol{\mu}^*, \mathbf{r}) - J(\boldsymbol{\mu}, \mathbf{r}) = \beta \sum_s \nu(s)\, D_{\mathrm{KL}}(\boldsymbol{\pi}^{\boldsymbol{\mu}}(\cdot \mid s) \parallel \boldsymbol{\pi}^{\boldsymbol{\mu}^*}(\cdot \mid s))$,
     citing Mei et al. (2020), whose identity holds for *unconstrained* MDPs. Under active safety constraints, first-order optimality on the convex feasible set $\mathcal{F}$ introduces a nonnegative gap, so the constrained identity holds unconditionally as an inequality ($\ge$, as applied at line 1310) without requiring Slater regularity, and strict inequality can persist even under `HasStrictSlater`.
  2. Line 1306 prints $D_{\mathrm{KL}}(\mathbf{q} \parallel \mathbf{p}) \le \frac{1}{2} \|\mathbf{q} - \mathbf{p}\|_1^2$, reversing the direction of Pinsker's inequality $\frac{1}{2} \|\mathbf{q} - \mathbf{p}\|_1^2 \le D_{\mathrm{KL}}(\mathbf{q} \parallel \mathbf{p})$ (which is used in the correct direction at line 1311).
- **Lean counterexamples & amended theorems** (`SampleComplexity.lean`):
  - `exists_soft_suboptimality_constrained_strict_lt`: exhibits a constrained CMDP satisfying `HasStrictSlater` with $\beta = 1$ where $\beta \sum_s \nu(s)\, D_{\mathrm{KL}}(\boldsymbol{\pi}^{\boldsymbol{\mu}} \parallel \boldsymbol{\pi}^{\boldsymbol{\mu}^*}) < J(\boldsymbol{\mu}^*, \mathbf{r}) - J(\boldsymbol{\mu}, \mathbf{r})$. Repaired unconditionally for unconstrained MDPs (`soft_suboptimality_unconstrained`) and unconditionally as $\le$ for constrained CMDPs (`soft_suboptimality_constrained`).
  - `exists_klDivPMF_gt_half_sq_l1Dist`: witnesses $\frac{1}{2} \|\delta_0 - \mathrm{Unif}(\mathrm{Fin}\,2)\|_1^2 = \frac{1}{2} < \log 2 = D_{\mathrm{KL}}(\delta_0 \parallel \mathrm{Unif}(\mathrm{Fin}\,2))$. Amended in `two_mul_sq_l1Dist_le_klDivPMF`.

### 8. Sample Complexity Guarantees Without Strict Convexity or Saddle-Point Selection

- **Source location**: Section 5, `thm:sample_complexity` (`main.tex`, lines 540–562) and Appendix D (`main.tex`, lines 1199–1319).
- **Note**: Theorem `thm:sample_complexity` states that for arbitrary convex continuous $f$ and any $\hat{\boldsymbol{\mu}} \in \mathsf{RL}_{\mathcal{F}} \circ \mathsf{IRL}_{\mathcal{R},\mathcal{F}}(\hat{\boldsymbol{\mu}}^E_{\mathcal{D}})$, $J(\boldsymbol{\mu}^E, \mathbf{r}^E) - J(\hat{\boldsymbol{\mu}}, \mathbf{r}^E) \le \varepsilon$ holds with probability at least $1 - \delta$ (while Appendix D line 1208 also includes $J(\hat{\boldsymbol{\mu}}, \hat{\mathbf{r}}) - J(\boldsymbol{\mu}^E, \hat{\mathbf{r}}) \le \varepsilon$ for $\hat{\mathbf{r}} \in \mathsf{IRL}_{\mathcal{R},\mathcal{F}}(\hat{\boldsymbol{\mu}}^E_{\mathcal{D}})$). When $f$ is not strictly convex, $\mathsf{RL}_{\mathcal{F}}(\hat{\mathbf{r}})$ can contain non-saddle optimal occupancy measures $\hat{\boldsymbol{\mu}}$ violating the saddle-point inequality used in Step 2 (lines 1270–1274), causing the bound to fail with probability $1$ (for instance with $f = 0$, $\Phi = \mathbf{e}_1$, $\mathbf{r}^E = \mathbf{e}_1$, $\boldsymbol{\mu}^E = \mathbf{e}_1$, where $\mathbf{0} \in \mathsf{IRL}(\hat{\boldsymbol{\mu}}^E_{\mathcal{D}})$ and $\mathbf{e}_0 \in \mathsf{RL}(\mathbf{0})$ has suboptimality $1 > \varepsilon$).
- **Lean counterexample & amended theorems** (`SampleComplexity.lean`):
  - `exists_sample_complexity_fails_without_strictConvex`: 1-state 2-action MDP with $f = 0$ where for every $\varepsilon, \delta \in (0, 1)$, $\exists \hat{\mathbf{r}} \in \mathsf{IRL}(\hat{\boldsymbol{\mu}}^E_{\mathcal{D}}), \exists \hat{\boldsymbol{\mu}} \in \mathsf{RL}(\hat{\mathbf{r}})$ with $J(\boldsymbol{\mu}^E, \mathbf{r}^E) - J(\hat{\boldsymbol{\mu}}, \mathbf{r}^E) > \varepsilon$ holds with probability $1$.
  - `thm_sample_complexity_saddle`: proves all guarantees for arbitrary convex continuous $f$ over empirical saddle points $(\hat{\mathbf{r}}, \hat{\boldsymbol{\mu}})$ of $\hat{L}$ (whose existence is always guaranteed by Sion's minimax theorem).
  - `thm_sample_complexity`: proves the $\mathsf{RL}_{\mathcal{F}} \circ \mathsf{IRL}_{\mathcal{R},\mathcal{F}}$ form under `StrictConvexOn` on $\mathcal{F}$.
  - `thm_sample_complexity_entropyReg`: proves the entropy-regularized policy $\ell_1$ bound unconditionally for $\beta > 0$.

## Source & Attribution

- **Title**: Identifiability and Generalizability in Constrained Inverse Reinforcement Learning
- **Authors**: Andreas Schlaginhaufen and Maryam Kamgarpour
- **Original Publication & Copyright**: Appearing in *Proceedings of the 40th International Conference on Machine Learning (ICML 2023)*, PMLR 202, Honolulu, Hawaii, USA. Copyright 2023 by the author(s).
- **Source**: [https://arxiv.org/abs/2306.00629](https://arxiv.org/abs/2306.00629) (formalized version: `arXiv:2306.00629v1`, submitted 2023-06-01)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) ([legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source preprint is provided as-is and without warranties or representations of any kind (see Section 5 of the CC BY 4.0 license at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications & Non-Endorsement**: The Lean 4 modules (`Papers/arxiv_2306_00629/` and `Papers/arxiv_2306_00629/*.lean`) and accompanying documentation (`README.md`) are an AI-generated formalization adapted from the source preprint, translating and formalizing its mathematical definitions, statements, and proofs in Lean 4 (including explicit counterexamples and sharpened statements where noted in `## Formalization Notes`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Theoretical coverage (Sections 2–5, Appendices A–D)**: All mathematical definitions, assumptions, lemmas, propositions, theorems, corollaries, analytical remarks, and worked counterexamples from the paper are formalized on canonical Mathlib, `TauCeti`, and `PaperLib` carriers inside `namespace Papers.arxiv_2306_00629`, with zero `sorry`s.
- **Empirical boundary (Section 6 & Appendix E)**: Section 6 (*Experimental Results*, gridworld simulations, Figure 3, Table 1, Figure 4) and Appendix E (*Algorithm*, Algorithm 1 numerical primal-dual gradient descent-ascent setup) describe Python numerical experiments and are not formalized. The theoretical theorems verified by those experiments (linear reward identifiability under the block-column rank condition and finite-sample complexity) are formalized in `Generalizability.lean`, `EmpiricalIRL.lean`, and `SampleComplexity.lean`.
- **Statement clarifications and counterexamples**: Where literal printed hypotheses or displays in `arXiv:2306.00629v1` require refinement, the exact discrepancies, Lean counterexamples on valid CMDPs/distributions, and amended theorems are documented in [Formalization Notes](#formalization-notes).

## Section-to-Module Map

| Source section / appendix | Compiled labels / topics | Lean module(s) |
|:--- |:--- |:--- |
| Sections 2 & 3.1 | Occupancy setup, $\mathcal{M}$, $\mathcal{F}$, $\mathcal{U}$, $\mathsf{RL}_{\mathcal{F}}$ (`sec:background`, `sec:convex_viewpoint`, `eq:bellman_flow`, `eq:cmdp_occ`, `eq:feasible_occ`) | [`CMDP.lean`](Papers/arxiv_2306_00629/CMDP.lean) |
| Sections 2 & 3.1 | Ionescu–Tulcea $\mathbb{P}_{\boldsymbol{\nu}_0}^{\boldsymbol{\pi}}$, $\boldsymbol{\mu}^{\boldsymbol{\pi}}$, Bellman flow feasibility | [`Trajectory.lean`](Papers/arxiv_2306_00629/Trajectory.lean) |
| Sections 2, 3.1 & App. B.2 | Policy extraction $\boldsymbol{\pi}^{\boldsymbol{\mu}}$ (`eq:pi_mu`), policy–occupancy CMDP equivalence (`eq:cmdp_policy`), Proposition `prop:convexity` | [`OccupancyMap.lean`](Papers/arxiv_2306_00629/OccupancyMap.lean) |
| Appendix A & App. C.1 | Relative interior/boundary, normal cones, subgradients, Fenchel–Young (`app:thm:convex_conjugate`), Moreau–Rockafellar (`app:thm:moreau-rockafeller`) | [`ConvexAnalysis.lean`](Papers/arxiv_2306_00629/ConvexAnalysis.lean) |
| Sections 3.2, 4.2 & App. C.1–C.2 | Strict Slater (`ass:slater`), polyhedral normal cone decomposition $N_{\mathcal{F}} = \mathcal{U} + \mathcal{C} + \mathcal{E}$, polyhedral Moreau–Rockafellar | [`FeasibleGeometry.lean`](Papers/arxiv_2306_00629/FeasibleGeometry.lean) |
| Section 2 & Appendix B.1 | Shannon and relative entropy (`eq:entropy_reg`, `app:eq:entropy_regularization`, `app:eq:relative_entropy_regularization`), gradients (`app:prop:entropy_regularization`), vanishing policy (`app:prop:vanishing_policy`), essential smoothness (`ass:essential_smoothness`, `app:cor:essential_smoothness`), softmax (`app:eq:soft_opt_policy`) | [`Entropy.lean`](Papers/arxiv_2306_00629/Entropy.lean) |
| Section 3.2 & App. B.3–B.4 | Lagrangian dual (`eq:cmdp_occ_dual`), strong duality (`prop:strong_duality`), unregularized CMDP example (`ex:running_example`) | [`Duality.lean`](Papers/arxiv_2306_00629/Duality.lean) |
| Sections 4.1–4.2 & App. C.2–C.5 | Consistency (`prop:consistency`, `cor:consequences_consistency`), identifiability (`thm:identifiability`, `rem:identifiability`, `cor:identifiability_irl`, `cor:essential_smoothness_consequence`), state-action-state rewards (`app:cor:sas_rewards`) | [`Identifiability.lean`](Papers/arxiv_2306_00629/Identifiability.lean) |
| Section 4.2 & App. C.3–C.5 | Worked constrained entropy (`ex:1`) and 2-norm vs. entropy examples; qualification and dimension counterexamples | [`IdentifiabilityExamples.lean`](Papers/arxiv_2306_00629/IdentifiabilityExamples.lean) |
| Appendix C.6 | Kernel perturbation bounds, strict-Slater persistence, and density of $\mathcal{U}^{\mathbf{P}_1} \cap \mathcal{U}^{\mathbf{P}_2} = \mathrm{span}(\mathbf{1}_{nm})$ (`app:eq:intersection`) | [`PotentialIntersection.lean`](Papers/arxiv_2306_00629/PotentialIntersection.lean) |
| Section 4.2 & App. C.6–C.7 | Generalizability (`def:generalizability`), intersection theorem (`thm:intersection`), non-generalizability (`cor:non-gen`), linear reward rank condition (`prop:linear_reward_identifiability`, `eq:cirl_identifiability_condition`) | [`Generalizability.lean`](Papers/arxiv_2306_00629/Generalizability.lean) |
| Section 5 & Appendix D | Empirical occupancy $\hat{\boldsymbol{\mu}}^E_{\mathcal{D}}$, IPM dual norms (`eq:reward_classes`), Sion minimax (`eq:cirl_occ_emp`), Hoeffding + truncation uniform error bound (`app:eq:uniform_bound_f`) | [`EmpiricalIRL.lean`](Papers/arxiv_2306_00629/EmpiricalIRL.lean) |
| Section 5 & Appendix D | Discrete Pinsker's inequality, soft suboptimality (`app:lemma:soft-sub-optimality`), sample complexity (`thm:sample_complexity`, `eq:value_diff`, `eq:occ_diff`, `eq:policy_diff`), counterexamples | [`SampleComplexity.lean`](Papers/arxiv_2306_00629/SampleComplexity.lean) |
| Umbrella export | Re-exports all 13 modules above | [`Papers/arxiv_2306_00629/`](Papers/arxiv_2306_00629/) |

## Build & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2306_00629
```
