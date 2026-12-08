# Gradient Dynamics in Linear Quadratic Network Games with Time-Varying Connectivity and Population Fluctuation (`arXiv:2309.07871v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Feras Al Taha, Kiran Rokade, and Francesca Parise, *"Gradient Dynamics in
Linear Quadratic Network Games with Time-Varying Connectivity and Population Fluctuation"*,
proved in Lean with standard foundational axioms (`propext`, `Classical.choice`, `Quot.sound`) and
zero `sorry`s.

## Formalization Notes

### 1. Strong Monotonicity Constant in Lemma 2.2 (`arXiv:2309.07871v2`)

- **Source location**: `ms.tex`, Section II.B (*Learning dynamics in
  repeated games*), Lemma 2.2 (lines 219–223).
- **Note**: Lemma 2.2 defines the Lipschitz constant of the game Jacobian
  $F(s, \tilde{A}) = Q s - \theta - \frac{\alpha}{N}(\tilde{A} \otimes \mathbb{I}_n)s$ as
  $$L := \lambda_{\max}(Q) + \frac{|\alpha|}{N} \|\tilde{A}\|_2$$
  and defines the strong monotonicity constant of $F$ as
  $$\mu_{\mathrm{paper}} := \lambda_{\min}(Q) - \frac{\alpha}{N} \|\tilde{A}\|_2,$$
  omitting the absolute value around $\alpha$ that appears in Assumption 1(ii) (Eq. (4),
  line 189) and in the definition of $L$ (line 221). When $\alpha < 0$ and $\tilde{A} \neq 0$,
  $-\frac{\alpha}{N}\|\tilde{A}\|_2$ is positive, so $\mu_{\mathrm{paper}} > \lambda_{\min}(Q)$,
  which overestimates the true strong monotonicity modulus of $F$ whenever $\tilde{A}$ has a
  negative eigenvalue (in fact, negative $\alpha$ arises directly in the paper's online market
  game when written in LQ cost form, where $\alpha_{\mathrm{LQ}} = -M\eta\alpha < 0$).
- **Lean counterexample**: Take $N = 2$, $n = 1$, $Q_1 = Q_2 = 2\mathbb{I}_1$, $\theta = 0$,
  $\alpha = -2$, $\tilde{A} = \bigl(\begin{smallmatrix} 0 & 1 \\ 1 & 0 \end{smallmatrix}\bigr)$,
  and $\mathcal{S}_1 = \mathcal{S}_2 = [-1, 1]$. All standing and local hypotheses of the paper
  hold: $Q_i = Q_i^\top \succ 0$, $\tilde{A} \in [0, 1]^{2 \times 2}$ has zero diagonal and
  $\|\tilde{A}\|_2 = 1$, and Assumption 1 holds since
  $\lambda_{\min}(Q) - \frac{|\alpha|}{N}\|\tilde{A}\|_2 = 2 - \frac{2}{2}\cdot 1 = 1 > 0$. Here
  $\mu_{\mathrm{paper}} = 2 - \frac{-2}{2}\cdot 1 = 3$, whereas for $s_1 = (1, -1)^\top \in
  \mathcal{S}$ and $s_0 = (0, 0)^\top \in \mathcal{S}$ we have $F(s_1, \tilde{A}) - F(s_0, \tilde{A})
  = (2\mathbb{I}_2 + \tilde{A}) s_1 = s_1$, so
  $$\langle F(s_1, \tilde{A}) - F(s_0, \tilde{A}),\, s_1 - s_0 \rangle = 2 < 6 = \mu_{\mathrm{paper}} \|s_1 - s_0\|_2^2.$$
  This is proved in `Papers/arxiv_2309_07871/StaticGame.lean` as
  `Papers.arxiv_2309_07871.not_isStronglyMonotoneOperatorOn_gameJacobian_paper_mu`.
- **Formalized statement**: Replacing $-\frac{\alpha}{N}\|\tilde{A}\|_2$ with
  $-\frac{|\alpha|}{N}\|\tilde{A}\|_2$ yields the sharp strong monotonicity constant
  $$\mu := \lambda_{\min}(Q) - \frac{|\alpha|}{N} \|\tilde{A}\|_2 > 0$$
  (`Papers.arxiv_2309_07871.strongMonoConstF`, `isStronglyMonotoneOperatorOn_gameJacobian`), and
  projected gradient play converges geometrically for every $0 < \tau < 2\mu / L^2$
  (`Papers.arxiv_2309_07871.tendsto_staticGradDyn`). Moreover, because $F(s, \tilde{A}) = B s - \theta$
  with symmetric positive-definite $B = Q - \frac{\alpha}{N}(\tilde{A} \otimes \mathbb{I}_n)$
  satisfying $\mu \mathbb{I}_{Nn} \preceq B \preceq L \mathbb{I}_{Nn}$ and $\mu_{\mathrm{paper}} \le L$,
  the convergence conclusion $s^k \to \bar{s}$ of Lemma 2.2 still holds across the wider range
  $0 < \tau < 2 / L$, and in particular for $0 < \tau < 2\mu_{\mathrm{paper}} / L^2$
  (`Papers.arxiv_2309_07871.tendsto_staticGradDyn_of_lt_two_div` and
  `Papers.arxiv_2309_07871.tendsto_staticGradDyn_paper_step_bound`).

## Source & Attribution

- **Title**: Gradient Dynamics in Linear Quadratic Network Games with Time-Varying Connectivity
  and Population Fluctuation
- **Authors**: Feras Al Taha, Kiran Rokade, and Francesca Parise
- **Copyright**: Copyright © 2023 Feras Al Taha, Kiran Rokade, and Francesca Parise (retained
  under the Creative Commons Attribution 4.0 International license).
- **Source**: `arXiv:2309.07871v2` (<https://arxiv.org/abs/2309.07871>); staged LaTeX source in
  `ms.tex`.
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  <https://creativecommons.org/licenses/by/4.0/> (legal text:
  <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Disclaimer of Warranties**: The original paper and this adaptation are provided without
  warranties of any kind (see Section 5 of CC BY 4.0 at
  <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2309_07871/`
  and `Papers/arxiv-2309.07871/*.lean`) and its accompanying documentation (`README.md`,
  `## Formalization Notes`) are an AI-generated formalization adapted from the source preprint, translating and
  formalizing the mathematical statements and proofs into Lean 4. No endorsement by or affiliation
  with the original authors or copyright holders is implied.

## Scope & Mathematical Summary

This formalization covers all definitions, standing assumptions, lemmas, propositions, corollaries,
and analytical models in Sections 1–5 and the Appendix (Section 7) of `arXiv:2309.07871v2`:

1. **Stage Linear Quadratic (LQ) Network Games & Online Market Example (`Defs.lean`)**:
   - Defines $N$-player LQ network games $\mathcal{G}(Q, \theta, \alpha, \tilde{A})$ on
     Euclidean strategy spaces $\mathcal{S} = \prod_{i=1}^N \mathcal{S}_i \subseteq
     (\mathbb{R}^n)^N$ (`Papers.arxiv_2309_07871.NetworkStrategy`, `lqCost`, `lqNegUtility`),
     $\varepsilon$-Nash and Nash equilibria (`IsLQEpsNashEquilibrium`, `IsLQNashEquilibrium`,
     Definition 1), the game Jacobian $F(s, \tilde{A}) = Q s - \theta - \frac{\alpha}{N}(\tilde{A}
     \otimes \mathbb{I}_n) s$ (`gameJacobian`), and the equilibrium uniqueness assumptions
     (`IsLQStrategySetAssump`, `IsLQSpectralAssump`, `IsLQUniqueEqAssump`, Assumption 1).
   - Formalizes Example 1 (dynamic online pricing game with $M$ daily customers
     and affine demand $d_i^{c,k}$), proving exact algebraic equivalence with the LQ cost and
     gradient formulas (`marketCost_eq_lqCost`, `gameJacobian_market_eq`).

2. **Static Network Variational Inequality & Projected Gradient Play (`StaticGame.lean`)**:
   - Proves Lipschitz continuity (`lipschitzWith_gameJacobian`) with $L = \lambda_{\max}(Q) +
     \frac{|\alpha|}{N}\|\tilde{A}\|_2$ and strong monotonicity
     (`isStronglyMonotoneOperatorOn_gameJacobian`) with $\mu = \lambda_{\min}(Q) -
     \frac{|\alpha|}{N}\|\tilde{A}\|_2$.
   - Proves Lemma 2.1 (variational inequality characterization
     `isLQNashEquilibrium_iff_vi` and existence/uniqueness `existsUnique_isLQNashEquilibrium`),
     Remark 1 (coordinatewise decoupled Euclidean projection
     `hilbertProjection_piLpStrategySet_apply`), and Lemma 2.2 (geometric
     convergence `tendsto_staticGradDyn` and `tendsto_staticGradDyn_paper_step_bound`),
     together with a compiling counterexample (`not_isStronglyMonotoneOperatorOn_gameJacobian_paper_mu`)
     addressing the $|\alpha|$ sign discrepancy in Lemma 2.2's strong monotonicity modulus (see
     `## Formalization Notes`).

3. **Games over Time-Varying Networks (`DynamicNetwork.lean`)**:
   - Formalizes the projected stochastic gradient dynamics $s^{k+1} = \Pi_{\mathcal{S}}[s^k -
     \tau^k F(s^k, A^k)]$ (`dynNetGradDyn`) under square-summable, non-summable diminishing step
     sizes (`IsLQStepSizeAssump`, Assumption 2) and independent loopless $[0, 1]$-valued network
     realizations $A^k$ with mean $\bar{A}$.
   - Proves almost-sure convergence $s^k \to \bar{s}$ to the unique Nash equilibrium of
     $\mathcal{G}(Q, \theta, \alpha, \bar{A})$ (`tendsto_dynNetGradDyn_ae`, Proposition 1) via a
     self-contained supermartingale / Robbins–Siegmund convergence theorem, and proves the
     high-probability finite-time $\varepsilon_{N,\delta}$-Nash bound (`epsNash_dynNet_real_le`,
     Corollary 1) via Hoeffding's inequality and union bounds.

4. **Games over Dynamic Populations (`DynamicPopulation.lean`)**:
   - Formalizes diagonal Bernoulli participation matrices $P^k \in \{0, 1\}^{N \times N}$ with
     mean $\bar{P}$ ($\bar{P}_{ii} \in (0, 1]$) and the compensated projected gradient dynamics
     `dynPopGradDyn`, showing that Assumption 1 on $\bar{A}$ automatically implies Assumption 1
     on $\bar{A}\bar{P}$ (`isLQUniqueEqAssump_mul_diag`).
   - Proves almost-sure convergence $s^k \to \bar{s}$ to the unique Nash equilibrium of
     $\mathcal{G}(Q, \theta, \alpha, \bar{A}\bar{P})$ (`tendsto_dynPopGradDyn_ae`, Proposition 2)
     and the high-probability $\varepsilon_{N,\delta}$-Nash guarantee on $A^k P^k$
     (`epsNash_dynPop_real_le`, Corollary 2).

5. **Normalized Suboptimality Gap & Two-Category Online Market Model (`Examples.lean`)**:
   - Formalizes best-response cost $J_i^\star(\tilde{A})$ (`bestResponseCost`) and the normalized
     suboptimality gap $\bar{\epsilon}(s, A^k)$ (`normalizedSuboptimalityGap`, Eq. (11)).
   - Formalizes the Section 5 two-category online pricing game ($M = 100$, $\eta = 1$, $\alpha = 0.8$,
     $\bar{a}_{11} = \bar{a}_{22} = 0.8$, $\bar{a}_{12} = \bar{a}_{21} = 0.3$, $\bar{d}_1 = 2$,
     $\bar{d}_2 = 10$, $\bar{p} = 0.9$, $\tau^k = \frac{1}{L(k+1)}$), proving uniform equilibrium
     uniqueness for all $N \ge 1$ (`twoCategory_isLQUniqueEqAssump`,
     `twoCategory_isLQUniqueEqAssump_mul_diag`) and instantiating Propositions 1–2 and Corollaries
     1–2 (`twoCategory_tendsto_dynNetGradDyn_ae`, `twoCategory_epsNash_dynNet`,
     `twoCategory_tendsto_dynPopGradDyn_ae`, `twoCategory_epsNash_dynPop`).
   - *Scope note on Figures 1–2*: The empirical Monte Carlo trajectories averaged over 100
     simulated trials in Figures 1 and 2 (`dyn_net_s_err.pdf`, `dyn_net_eps.pdf`,
     `dyn_pop_s_err.pdf`, `dyn_pop_eps.pdf`) are represented by formalizing the exact Section 5
     market model, gap metric, and theoretical guarantees rather than running numerical simulations.

## Section-to-Module Mapping

| Source location (`ms.tex`) | Module | Key Lean declarations |
|:--- |:--- |:--- |
| Section 2.1 (Eq. (1), Definition 1 / Eq. (2), Assumption 1) | `Defs.lean` | `NetworkStrategy`, `lqCost`, `lqNegUtility`, `IsLQEpsNashEquilibrium`, `IsLQNashEquilibrium`, `gameJacobian`, `IsLQStrategySetAssump`, `IsLQSpectralAssump`, `IsLQUniqueEqAssump` |
| Section 2.1 (Lemma 2.1) | `StaticGame.lean` | `lipschitzWith_gameJacobian`, `isStronglyMonotoneOperatorOn_gameJacobian`, `isLQNashEquilibrium_iff_vi`, `existsUnique_isLQNashEquilibrium` |
| Section 2.2 (Eq. (5), Remark 1, Lemma 2.2) | `StaticGame.lean` | `staticGradDyn`, `hilbertProjection_piLpStrategySet_apply`, `not_isStronglyMonotoneOperatorOn_gameJacobian_paper_mu`, `tendsto_staticGradDyn`, `tendsto_staticGradDyn_paper_step_bound` |
| Section 3.1 (Example 1, Eq. (7), Eq. (8)) | `Defs.lean` | `marketCustomerDemand`, `marketTotalDemand`, `marketCost`, `marketCost_eq_lqCost`, `gameJacobian_market_eq` |
| Section 3.2 (Eq. (9), Assumption 2, Proposition 1, Corollary 1) & Appendix 7.1–7.2 | `DynamicNetwork.lean` | `IsLQStepSizeAssump`, `dynNetGradDyn`, `ae_tendsto_of_perturbed_hilbertProjection_stepSize`, `tendsto_dynNetGradDyn_ae`, `epsNashBound`, `epsNash_dynNet_real_le` |
| Section 4 (Eq. (10), Proposition 2, Corollary 2) & Appendix 7.3–7.4 | `DynamicPopulation.lean` | `IsDiagIndicatorMatrix`, `IsDiagPosProbMatrix`, `isLQUniqueEqAssump_mul_diag`, `dynPopGradDyn`, `tendsto_dynPopGradDyn_ae`, `epsNash_dynPop_real_le` |
| Section 5 (Eq. (11)) | `Examples.lean` | `bestResponseCost`, `normalizedSuboptimalityGap`, `normalizedSuboptimalityGap_le_of_epsNash`, `twoCategoryQ`, `twoCategoryTheta`, `twoCategoryAbar`, `twoCategoryPbar`, `twoCategory_isLQUniqueEqAssump`, `twoCategory_tendsto_dynNetGradDyn_ae`, `twoCategory_epsNash_dynNet`, `twoCategory_tendsto_dynPopGradDyn_ae`, `twoCategory_epsNash_dynPop` |

## Verification

- `lake build`
- `lake exe runLinter --no-build`
- `lake exe axioms --module 'Papers.arxiv_2309_07871'`
- See `## Formalization Notes` for formalization notes.
