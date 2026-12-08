# Difference of Submodular Minimization via DC Programming

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **"Difference of Submodular Minimization via DC Programming"** by Marwa El
Halabi, George Orfanides, and Tim Hoheisel (`arXiv:2305.11046v2`, ICML 2023, PMLR 202).

## Formalization Notes

Formalization notes for Marwa El Halabi, George Orfanides, and Tim Hoheisel, *"Difference of
Submodular Minimization via DC Programming"*, `arXiv:2305.11046v2` (ICML 2023, PMLR 202).

### 1. Proposition G.4 (`appendix-proofs.tex`, lines 555–565): Parameter Restriction `α > 1 / 2` When Dividing by `2α - 1`

- **Source statement (`arXiv:2305.11046v2`, `appendix-proofs.tex:555-557`)**:
  Definition G.2 (`appendix-proofs.tex:497-506`) defines an $\alpha$-submodular set function for
  arbitrary $\alpha > 0$ (noting in line 505 that non-negative functions have $\alpha \in (0, 1]$).
  Proposition G.4 then states without further restriction on $\alpha$:
  > *If $F$ is an $\alpha$-submodular function, then for any $\varepsilon \ge 0$, any
  > $\varepsilon$-strong local minimum $\hat{X}$ of $F$ satisfies
  > $F(\hat{X}) \le \frac{1}{2\alpha - 1}\bigl(\min_{X \subseteq V} F(X) + 2\varepsilon\alpha\bigr)$.*
- **Source proof step (`appendix-proofs.tex:560-564`)**:
  From $2 F(\hat{X}) \le \frac{1}{\alpha}(F(\hat{X}) + F(X^*)) + 2\varepsilon$, multiplying by
  $\alpha > 0$ and rearranging gives the undivided inequality
  \[
    (2\alpha - 1) F(\hat{X}) \le F(X^*) + 2\varepsilon\alpha.
  \]
  Dividing both sides by $2\alpha - 1$ preserves the inequality direction when $\alpha > 1/2$,
  divides by zero at $\alpha = 1/2$, and reverses the inequality direction when $0 < \alpha < 1/2$.
- **Counterexample on DS carriers (`0 < α < 1 / 2`)**:
  Take $V = \{0, 1\}$ (`Fin 2`), $G(X) = 2|X|$, and $H(X) = \min(|X|, 1)$. Both $G$ and $H$ are
  normalized monotone submodular functions (`IsPolymatroidFn`), and $F = G - H$ takes values
  $F(\emptyset) = 0$, $F(\{0\}) = F(\{1\}) = 1$, and $F(\{0, 1\}) = 3$. Then $F$ is
  $\frac{1}{3}$-submodular (`α = 1 / 3 ∈ (0, 1)`), $\min_{X \subseteq V} F(X) = 0$, and at
  $\varepsilon = 1$ the global minimizer $\hat{X} = \emptyset$ is a $1$-strong local minimum of $F$,
  yet
  \[
    F(\emptyset) = 0 > -2 = \frac{0 + 2 \cdot 1 \cdot (1/3)}{2(1/3) - 1}.
  \]
  This counterexample is verified in
  `Papers.arxiv_2305_11046.exists_alphaSubmodular_counterexample_le_half`
  (`Papers/arxiv_2305_11046/SpecialCases.lean`).
- **Formalized statements (`Papers/arxiv_2305_11046/SpecialCases.lean`)**:
  - `Papers.arxiv_2305_11046.localMinApproxSub_mul_le`: proves the undivided inequality
    `(2 * α - 1) * F XHat ≤ sInf (Set.range F) + 2 * ε * α` for all `0 < α`.
  - `Papers.arxiv_2305_11046.localMinApproxSub_le_div`: proves the divided inequality
    `F XHat ≤ (sInf (Set.range F) + 2 * ε * α) / (2 * α - 1)` under the sharp condition
    `1 / 2 < α` (which includes the exact submodular specialization `α = 1` in
    `Papers.arxiv_2305_11046.localMinSubmodular_le`).

### 2. Theorem 3.1(d) (`DSviaDCA.tex`) and Theorem D.2(e) (`appendix-proofs.tex`): Nonzero Denominator Guard `0 < barRho`

- **Implicit convention**: Theorem 3.1(d) and its appendix counterpart Theorem D.2(e) assume
  $\rho(g) + \rho(h) > 0$ and state the iterate-difference bound with
  $\bar{\rho} = \rho(g)(1 - t_x) + \rho(h)(1 - t_y)$ in the denominator for $t_x, t_y \in (0, 1]$.
  At the boundary choice $t_x = t_y = 1$, $\bar{\rho} = 0$ produces division by zero; restricting
  to $(t_x, t_y) \in (0, 1)^2$ (or guarding `0 < barRho g h tx ty`) keeps the denominator strictly
  positive.
- **Formalized statements (`Papers/arxiv_2305_11046/DCAConvergence.lean`)**:
  - `Papers.arxiv_2305_11046.dca_convergence_d` and `Papers.arxiv_2305_11046.dca_convergence_app_e`
    state the bound with the explicit denominator guard `0 < barRho g h tx ty`.
  - `Papers.arxiv_2305_11046.dca_convergence_d_Ioo` discharges `0 < barRho g h tx ty` automatically
    for `(tx, ty) ∈ (0, 1) × (0, 1)` whenever `0 < strongConvexityModulus g + strongConvexityModulus h`.

### 3. Proposition G.5 (`appendix-proofs.tex`): Explicit Standing Normalization `H ∅ = 0`

- **Implicit convention**: Proposition G.5 bounds the objective value of an $\varepsilon$-strong
  local minimum of $F = G - H$ when $H$ is monotone $\beta$-weakly DR-supermodular, using the
  paper's standing normalization $H(\emptyset) = 0$ from Problem (1) to ensure
  $H(\hat{X} \cap X^*) \ge 0$.
- **Formalized statement (`Papers/arxiv_2305_11046/SpecialCases.lean`)**:
  `Papers.arxiv_2305_11046.localMinWDRSub_le` makes the standing normalization `H ∅ = 0` explicit
  as a hypothesis.

## Source & Attribution

- **Title**: *Difference of Submodular Minimization via DC Programming*
- **Author(s)**: Marwa El Halabi, George Orfanides, Tim Hoheisel
- **Copyright**: Copyright © 2023 Marwa El Halabi, George Orfanides, Tim Hoheisel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.11046 (`arXiv:2305.11046v2`); Proceedings of the 40th International Conference on Machine Learning, Honolulu, Hawaii, USA. PMLR 202, 2023.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized version**: `arXiv:2305.11046v2` (note that `\newcommand{\red}[1]{}` and `\usepackage[disable]{todonotes}` in `DSM_DC.tex` omit `\red{...}` blocks and `\mtodo{...}` notes from the compiled paper, as noted in the authors' footnote on `preliminaries.tex:174-179`).
- **Mathematical coverage**: Formalizes all compiled mathematical definitions, algorithms, lemmas, propositions, theorems, corollaries, remarks, concrete counterexamples, and the mathematical DS models of both Section 5 applications (Speech Corpus Selection `(1, β)`-weak DR-modularity and Feature Selection mutual-information DS decomposition). Empirical runtime measurements, hyperparameter sweeps, and objective-vs-iteration plots in Section 5 (`experiments.tex`) and Appendices B and C (`appendix-exps.tex`) are non-theorem experimental evaluations outside formal theorem scope.
- **Statement notes**: One parameter-domain note on Proposition G.4 (division by `2 * α - 1` requiring `1 / 2 < α`) and two implicit-convention clarifications (the `0 < barRho` / `(tx, ty) ∈ (0, 1)` denominator guard in Theorem 3.1(d) / Theorem D.2(e), and the standing `H ∅ = 0` normalization in Proposition G.5) are documented in `## Formalization Notes`.

## Module Structure

All paper-specific declarations reside in `namespace Papers.arxiv_2305_11046` under `Papers/arxiv_2305_11046/`:

- **`Papers/arxiv_2305_11046/Defs.lean`** — Section 2 (`preliminaries.tex`):
  - Discrete `ε`-local minima (`IsEpsLocalMin`) and `ε`-strong local minima (`IsEpsStrongLocalMin`) on `Finset E → ℝ`.
  - Euclidean `{0, 1}`-indicators (`indicatorLp`), unit hypercube `[0, 1]^E` (`hypercubeSet`), hypercube level-set rounding (`roundSetWith`, `roundSet`), and all seven items of Proposition 2.3 (extension, linearity, hypercube minimum equivalence, rounding guarantee, submodularity–convexity equivalence, Edmonds greedy support-function/subgradient characterization, and global `ℓ₂`-Lipschitz bounds).
  - Approximate Fenchel–Young duality (Proposition 2.4, `fenchelDualPairs_iff`), well-definedness of approximate DCA (Lemma 2.5, `dca_wellDefined`), singleton-subdifferential equivalence between weak and strong criticality, and DC local optimality bounds (Proposition 2.7, `localOptCondition_inter`, `localOptCondition_strongCritical`).
- **`Papers/arxiv_2305_11046/Decomposition.lean`** — Section 3 decomposition (`DSviaDCA.tex:1-41`), Lemma D.3 (`appendix-proofs.tex:201-226`), and Appendix A (`appendix-exps.tex:1-14`):
  - Quadratically regularized DS-to-DC components `dsG0`, `dsG`, `dsH`, `dsF`, `Γ₀` membership, `ρ`-strong convexity, strong convexity modulus lower bounds, subdifferential domain identities (`dom ∂g = [0, 1]^E`, `dom ∂h = ℝ^E`, `dom ∂g⋆ = ℝ^E`, `dom ∂h⋆ = B(H)` at `ρ = 0` and `ℝ^E` for `ρ > 0`), and well-definedness of approximate DCA (`dca_wellDefined_dsG_dsH`).
  - Equivalence between `x^{k+1} ∈ ∂_{εx} g⋆(y^k)` and `εx`-optimality of the regularized hypercube subproblem, reduction to submodular minimization at `ρ = 0` (`sInf_dsG_zero_sub_inner_eq`), and proof that every SubSup update is an exact DCA step at `ρ = εx = 0` (`subSup_is_valid_dca_step`).
  - Variational `IsGLB` formula and bounded-domain quadratic regularization `ε`-subgradient transfer (`epsRegBound`, `isGLB_epsRegBound`, `epsSubdiffReg_forward`, `epsSubdiffReg_reverse`, `mem_epsSubdifferential_dsG0_of_dsG`).
- **`Papers/arxiv_2305_11046/DCAConvergence.lean`** — Section 3 (`DSviaDCA.tex:50-172`) and Appendix D (`appendix-proofs.tex:63-339`):
  - Strongly convex `ε`-subgradient inequality (Lemma D.1, `epsSubdiff_strcvx_ineq`), detailed step-gap and sequence convergence theorem (Theorem D.2, items a–e and weaker non-criticality bounds), and main approximate DCA convergence theorem (Theorem 3.1, items a–d).
  - Discrete `ε'`-local minimality for integral DCA iterates along a single greedy ordering and across `|E|` neighbor-covering permutations (Corollary 3.2, `corr_locMinDCA_chain`, `exists_permFamily_indicatorLp`, `corr_locMinDCA_perms`).
  - Finite-iteration termination bound for approximate DCA with local-minimality check and neighbor restart (Proposition D.4, `prop_convergence_localmin`), and sequence existence + convergence/local-minimality guarantees for rounded DCA (Theorem D.5, `DCAR`, `exists_isApproxDCARSeq`).
- **`Papers/arxiv_2305_11046/CDCAConvergence.lean`** — Section 4 (`DSviaCDCA.tex`) and Appendix E (`appendix-proofs.tex:340-432`):
  - CDCA dual objective `cdcaPhi`, lower-boundedness from primal boundedness, unconditional dual-subproblem attainment on `(dsG, dsH)`, concave `ε`-superdifferentials, and `O(1/T)` Frank–Wolfe gap convergence via DCA reduction (Corollary 4.1, `corr_fwConvergence`).
  - Lexicographic tie-breaking and level-set partition greedy linear maximization over `∂ h_L(x)` (Proposition 4.2, `prop_fwLO_tieBreak`, `prop_fwLO_partition`, `exists_isApproxFWConcaveSeq_dsG_dsH`, `exists_isApproxFWConcaveSeq_and_fwGap_le_dsG_dsH`).
  - Dual characterization of `ε`-strong criticality (Lemma E.1, `strongCriticalityCDCA_iff`, `strongCriticalityCDCA_dsG_dsH_iff`), approximate CDCA convergence (Theorem 4.3, `thm_convCDCA`), integral `ε'`-strong local minimality (Corollary 4.4, `corr_locMinCDCA`), modular-`H` weak/strong criticality equivalence, and rounded CDCA guarantees (Corollary E.2, `CDCAR`).
- **`Papers/arxiv_2305_11046/Examples.lean`** — Appendices F and G (`appendix-proofs.tex:434-475, 665-669`):
  - Example F.1 on `Fin 3`: continuous local minimum `x̂ = (1, 1/2, 0)` of `f_L` that is a fixed point of regularized DCA and CDCA (`ρ > 0`), yet none of its four rounded chain prefixes is an `ε`-local minimum of `F` for `0 ≤ ε < α`, while 1-step neighbor restart reaches the global minimizer `{2}`.
  - Example F.2 on `Fin d` for all `d ≥ 4`: `0`-local minimum `{0}` satisfying `F({0}) = 0 ≤ F(S_ℓ^{σ_i})` for `(d - 3)(d - 3)!` of the `(d - 2)!` valid tie-breaking permutations at `i = 1, 2` (fraction `(1 - 1/(d - 2))^2 ≥ 1 - 2/(d - 2)`), whereas every `0`-strong local minimum attains the global minimum `-α` at `{1, 2}`.
  - Supermodular non-positivity example (Appendix G) on `Fin 4`: normalized monotone submodular `G, H` with `F = G - H` supermodular (`F(V) = 4α > 0`), where `{1}` is a `0`-strong local minimum with `min(F({1}), F(V \ {1})) = 0` while `min_X F(X) = -2α`.
- **`Papers/arxiv_2305_11046/SpecialCases.lean`** — Appendix G (`appendix-proofs.tex:477-664`) and Section 5 (`experiments.tex:55-74`):
  - `α`-weak DR-submodularity, `β`-weak DR-supermodularity, `(α, β)`-modularity, parameter-domain characterizations, and Proposition G.3.
  - Approximation guarantees for `α`-submodular (Proposition G.4, `localMinApproxSub_mul_le`, `localMinApproxSub_le_div`), weakly DR-supermodular (Propositions G.5 and G.6, `localMinWDRSub_le`, `beta_mul_lovaszExtension_le_greedyVec`, `localMinWDRSub_weaker_le`), supermodular (Proposition G.7, `isEpsStrongLocalMin_of_supermodular`), and non-positive `β`-supermodular (Proposition G.8, `localMinBetaSupermodular_min_le`, `localMinBetaSupermodular_symm_le`) DS problems.
  - Section 5 DS models: Speech Corpus Selection `(1, β)`-weak DR-modularity (`isWeaklyDRModular_speechH`) with joint non-vacuity witness on `Fin 4`, and Feature Selection mutual-information DS decomposition (`isPolymatroidFn_featureG`, `isPolymatroidFn_featureH`, `featureG_sub_featureH`).

## Reusable Foundation Modules Added in `PaperLib`

- `PaperLib.Optimization.Combinatorial.LovaszSubdifferential`: hypercube rounding and real minimum equivalence for the Lovász extension, Euclidean base-polyhedron compactness and subdifferential/$\Gamma_0$ geometry, global $\ell_2$-Lipschitz bounds, lexicographic tie-breaking greedy linear maximization over $\partial \hat{f}(x)$, and concave-monotone-submodular / weighted set-cover composition.
- `PaperLib.Optimization.VariationalAnalysis.StrongEpsSubdifferential`: extended-real strong convexity and attainment of the strong convexity modulus, parametric $\varepsilon$-subgradient inequality, bounded-domain quadratic regularization $\varepsilon$-subdifferential transfer, and DC step-gap, telescoping, and CDCA strong-criticality calculus.
- `PaperLib.InformationTheory.Entropy.ConditionalPolymatroid`: conditional subset Shannon entropy as a shifted entropic polymatroid rank function and difference-of-polymatroids decomposition of subset mutual information.
