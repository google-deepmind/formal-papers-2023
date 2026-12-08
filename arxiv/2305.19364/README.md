# Formalization of `arXiv:2305.19364v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Justino Sánchez, *Existence of solutions for a $k$-Hessian equation and its connection with self-similar solutions* (`arXiv:2305.19364v1`).

## Formalization Notes

The following two exponent discrepancies in Justino Sánchez, *Existence of solutions for a $k$-Hessian equation and its connection with self-similar solutions* (`arXiv:2305.19364v1`, source file `k-Hessian_similarity_solutions.tex`) were identified and verified during formalization:

### 1. Self-similar scaling exponents for $\alpha = 0$ (Section 2, line 204)

- **Source location**: `k-Hessian_similarity_solutions.tex`, Section 2, line 204 (`arXiv:2305.19364v1`).
- **Note**: For $\alpha = 0$ and $k > 1$, the source states that $V(x) = a \pm C |x|^{\frac{2k}{k - 1}}$ gives Type I and Type II self-similar solutions of $u_t = S_k(D^2 u)$ with $\beta = 1/k$ and $\beta = -1/k$, respectively. In fact, substituting $\alpha = 0$ into the scale-invariance balance $(k - 1)\alpha + 2k\beta = \pm 1$ gives $2k\beta = \pm 1$, i.e., $\beta = \pm \frac{1}{2k}$. Taking $\beta = \pm \frac{1}{k}$ fails the evolution equation $u_t = S_k(D^2 u)$ by a factor of $2$.
- **Formal witness & repair**:
  - Formalized in [`AlphaZeroSolutions.lean`](Papers/arxiv_2305_19364/AlphaZeroSolutions.lean): `alphaZero_selfSimilar_exponent_discrepancy` proves $(k - 1)\cdot 0 + 2k\beta = \pm 1 \iff \beta = \pm \frac{1}{2k}$, proves that $\beta = \pm \frac{1}{k}$ fails the exponent balance for every $k \ge 1$, and exhibits a concrete pointwise failure of $u_t = S_k(D^2 u)$ at $(t_0, x_0)$ when $\beta = -1/k$.
  - `alphaZeroTypeISolution` and `alphaZeroTypeIISolution` formalize the corrected Type I ($\beta = \frac{1}{2k}$) and Type II ($\beta = -\frac{1}{2k}$) self-similar solutions.

### 2. Inner constant exponent in the explicit Type II blow-up formula (Section 4, lines 485–486)

- **Source location**: `k-Hessian_similarity_solutions.tex`, Section 4, lines 485–486 (`arXiv:2305.19364v1`).
- **Note**: The printed Type II blow-up formula writes
  $$u(t, x) = (T - t)^{-\alpha} \left[ a^{\frac{k}{k - 1}} + \gamma \frac{|x|^2}{(T - t)^{2\beta}} \right]^{\frac{k}{k - 1}}$$
  (with positive part $(\cdot)_+^{\frac{k}{k - 1}}$ for even $k \ge 2$). Evaluating at $(t, x) = (0, 0)$ yields $u(0, 0) = T^{-\alpha} a^{\left(\frac{k}{k - 1}\right)^2}$, which differs from $T^{-\alpha} a$ whenever $a > 0$ and $a \ne 1$. Comparing with Section 3 (line 448), the integration constant $C$ satisfies $C^{\frac{k}{k - 1}} = a$, so $C = a^{\frac{k - 1}{k}}$.
- **Formal witness & repair**:
  - Formalized in [`ExactBarenblatt.lean`](Papers/arxiv_2305_19364/ExactBarenblatt.lean): `typeII_printed_exponent_discrepancy` proves that for every $2 \le k \le n$, $T > 0$, $a > 0$, and $a \ne 1$, the printed formula `typeIIPrintedFormula` satisfies $u(0, 0) = T^{-\alpha} a^{(k/(k-1))^2} \ne T^{-\alpha} a$, whereas replacing $a^{\frac{k}{k - 1}}$ by $a^{\frac{k - 1}{k}}$ restores $u(0, 0) = T^{-\alpha} a$.
  - `typeIIEvenBlowupSolution` and `typeIIOddBlowupSolution` (Section 4, lines 483–489) formalize the corrected explicit Type II blow-up solutions with inner constant $a^{\frac{k - 1}{k}}$.

## Source & Attribution

- **Title**: *Existence of solutions for a $k$-Hessian equation and its connection with self-similar solutions*
- **Author(s)**: Justino Sánchez
- **Copyright**: Copyright © 2023 Justino Sánchez (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.19364 (`arXiv:2305.19364v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled definition, construction, lemma, proposition, theorem, and corollary of `arXiv:2305.19364v1` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2305_19364`:

- **Section 1 & Preliminaries**: Euclidean $k$-Hessian operator $S_k(D^2 u)$ (`TauCeti.PDE.kHessianOp`), homogeneity and orthogonal invariance, Type I / Type II / Type III self-similar reductions for $u_t = S_k(D^2 u)$, radial profile ODE $c_{n,k} r^{1 - n} (r^{n - k} (v')^k)' + \alpha v + \beta r v' = 0$, lifting radial profiles to $C^2(\mathbb{R}^n)$ solutions, and **Theorem 1.1** (`exists_unique_radialProfile_mainth`, `exists_profilePDESolution_mainth`).
- **Section 2**: Exact power-law radial profiles for $\alpha = 0$, star-shapedness and derivative sign (**Lemma 2.1**, `radialProfile_starlike_and_deriv_sign`), energy monotonicity $E'(r) > 0$, local Volterra integral operator contraction and continuation to $[0, \infty)$, **Lemma 2.2** (`exists_unique_radialProfile_of_beta_zero`) and separable Type II blow-up (`separable_typeII_blowup_of_odd_gt_one`), and **Lemma 2.3** (`exists_unique_radialProfile_of_negative_exponents`).
- **Section 3 (lines 450–465)**: Separable Barenblatt-type profiles ($\alpha = n\beta$), compact support, mass conservation, and Dirac-mass initial trace as $t \downarrow 0$ (`kBarenblattSolution_support`, `kBarenblattSolution_on_expanding_cone`, `kBarenblattSolution_mass_conserved`, `kBarenblattSolution_tendsto_dirac`).
- **Section 4 (lines 483–489)**: Explicit Type II finite-time blow-up solutions for even and odd $k > 1$ (`typeIIEvenBlowupSolution_on_shrinking_cone_and_blowsUp`, `typeIIOddBlowupSolution_isSolution_and_blowsUp`).
- **Section 5 (lines 529–546)**: Kummer confluent hypergeometric Type II blow-up solutions in the linear heat case $k = 1$ (`deriv_time_heatKummerBlowup_eq_laplacian`, `tendsto_heatKummerBlowup_atTop`, `not_integrable_heatKummerBlowup`, `heatKummerBlowup_alpha_one`, `heatKummerBlowup_alpha_two`, `heatKummerBlowup_alpha_nat_closed_form`).
- **Appendix (lines 590–615)**: Positivity and coercive lower bound for the auxiliary integral functional $F(v)(r)$ (`volterraF_coercive_and_upper`, `volterraF_lower_bound_paper`).

Two minor exponent typos in the source preprint (`arXiv:2305.19364v1`) are documented with formal counterexamples and repairs in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2305_19364/`: Root export module re-exporting all 11 modules below.
- [`Papers/arxiv_2305_19364/KHessianOperator.lean`](Papers/arxiv_2305_19364/KHessianOperator.lean): Radial $k$-Hessian constant $c_{n,k} = \binom{n-1}{k-1}/n$, special cases ($k = 1, 2, n$), scaling, and orthogonal invariance.
- [`Papers/arxiv_2305_19364/SelfSimilarReductions.lean`](Papers/arxiv_2305_19364/SelfSimilarReductions.lean): Classical PDE and evolution predicates, scale-invariance exponent relation $(k - 1)\alpha + 2k\beta = \pm 1$, Type I / Type II / Type III self-similar reductions, and mass conservation laws.
- [`Papers/arxiv_2305_19364/RadialProfileODE.lean`](Papers/arxiv_2305_19364/RadialProfileODE.lean): Radial $k$-Hessian formula on punctured balls and $C^2(\mathbb{R}^n)$ lifting of radial profile ODE solutions across the origin.
- [`Papers/arxiv_2305_19364/AlphaZeroSolutions.lean`](Papers/arxiv_2305_19364/AlphaZeroSolutions.lean): Classification of $\alpha = 0$ radial solutions (constant when $\beta \ge 0$ and $k$ odd; power-law $a \pm C r^{2k/(k-1)}$ when $k > 1$) and self-similar exponent verification.
- [`Papers/arxiv_2305_19364/VolterraOperator.lean`](Papers/arxiv_2305_19364/VolterraOperator.lean): Odd $k$-th root, Volterra operator $T(v)$, Appendix lower bound for $F(v)$, self-mapping, and contraction estimates.
- [`Papers/arxiv_2305_19364/LocalExistence.lean`](Papers/arxiv_2305_19364/LocalExistence.lean): Banach fixed-point local existence on $[0, r_0)$, equivalence with the radial profile ODE, and local uniqueness when $v'(r) \ne 0$.
- [`Papers/arxiv_2305_19364/ExactBarenblatt.lean`](Papers/arxiv_2305_19364/ExactBarenblatt.lean): Explicit $k$-Barenblatt Type I solutions (Section 3) and explicit Type II blow-up solutions for even and odd $k > 1$ (Section 4).
- [`Papers/arxiv_2305_19364/KummerHeatBlowup.lean`](Papers/arxiv_2305_19364/KummerHeatBlowup.lean): Kummer confluent hypergeometric Type II blow-up solutions for $k = 1$ (Section 5) and closed-form polynomial cases $\alpha_m = -\frac{n}{2} - m$ ($m \in \mathbb{N}$).
- [`Papers/arxiv_2305_19364/RadialContinuation.lean`](Papers/arxiv_2305_19364/RadialContinuation.lean): Star-shapedness and derivative sign (**Lemma 2.1**) and energy monotonicity $E'(r) > 0$.
- [`Papers/arxiv_2305_19364/EndpointContinuation.lean`](Papers/arxiv_2305_19364/EndpointContinuation.lean): Endpoint extension at $r = R$ and continuation of bounded radial profile solutions to $[0, \infty)$.
- [`Papers/arxiv_2305_19364/GlobalExistence.lean`](Papers/arxiv_2305_19364/GlobalExistence.lean): Global existence and uniqueness for **Theorem 1.1**, **Lemma 2.2** (and separable Type II blow-up for odd $k > 1$), and **Lemma 2.3**.
