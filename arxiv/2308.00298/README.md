# Finite population effects on optimal communication for social foragers (`arXiv:2308.00298v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The following minor typographical and boundary-condition discrepancies were identified while formalizing Hyunjoong Kim, Yoichiro Mori, and Joshua B. Plotkin, *Finite population effects on optimal communication for social foragers* (`arXiv:2308.00298v1`, `ex_article_final.tex`):

1. **Sign terminology for $A - \bm{\alpha}\bm{\alpha}^{\rm T}$ in Section 2.1.2 (`ex_article_final.tex`, lines 259–272)**:
   - *Source statement*: Line 259 describes $A - \bm{\alpha}\bm{\alpha}^{\rm T}$ as "negative semi-definite", whereas the immediately following derivation (lines 263–267) proves $\langle \bm{x}, (A - \bm{\alpha}\bm{\alpha}^{\rm T})\bm{x}\rangle \ge 0$ and line 272 concludes that the eigenvalues are non-negative and bounded above by $\sigma_{\max} < 1$.
   - *Formalization note*: Formalized with positive semi-definiteness (`symmLinearization_quadForm_nonneg`, `eigenvalue_bounds_linearizationMatrix` in `LinearStability.lean`). A concrete witness with strictly positive quadratic form is checked in `erratum1_symmLinearization_not_negSemidef` (`ErrataCounterexamples.lean`).

2. **Sign in the secular equation in Section 2.1.2 (`ex_article_final.tex`, line 283)**:
   - *Source statement*: Equation (2.23) (`ex_article_final.tex`, line 278) expands $\det(A - \bm{\nu}\bm{\sigma}^{\rm T} - z I) = \det(A - z I)(1 - \langle (A - z I)^{-1}\bm{\nu}, \bm{\sigma}\rangle)$, which equals $\det(A - z I)(1 + \sum_{i=1}^m \frac{\nu_i \sigma_i}{z - \sigma_i})$ since $(A - z I)_{ii} = \sigma_i - z = -(z - \sigma_i)$, whereas line 283 prints $1 - \sum_{i=1}^m \frac{\nu_i \sigma_i}{z - \sigma_i}$.
   - *Formalization note*: Both secular functions satisfy the same interlacing property (each has a unique root in every interval $(\sigma_{k+1}, \sigma_k)$), though they have distinct numerical roots; `det_linearizationMatrix_sub_scalar` and `existsUnique_root_secularFn_Ioo` (`LinearStability.lean`) use the exact determinant factorization $1 + \sum_{i=1}^m \frac{\nu_i \sigma_i}{z - \sigma_i}$.

3. **Numerator in the finite-population redistribution probability (Equation (3.5), `ex_article_final.tex`, line 414)**:
   - *Source statement*: For $R_n \neq 0$, Equation (3.5) (`ex_article_final.tex`, line 414) prints $q_{i,n} = \rho \frac{U_{i,n}}{R_n} + (1-\rho)\frac{1}{m}$ using total site occupancy $U_{i,n}$ instead of successful forager count $V_{i,n}$. When $0 < R_n < \xi$, $\sum_{i=1}^m U_{i,n}/R_n = \xi / R_n > 1$, so $\sum_{i=1}^m q_{i,n} \neq 1$.
   - *Formalization note*: Replaced $U_{i,n}/R_n$ by the successful-forager fraction $V_{i,n}/R_n = y_i / \sum_j y_j$ in `redistributionProb` (`FiniteModel.lean`), matching the infinite-population limit $\frac{\rho f_i(u_{i,n})}{r_n} + \frac{1-\rho}{m}$ in Section 2 (`ex_article_final.tex`, line 142) and ensuring $\sum_{i=1}^m q_{i,n} = 1$ (`sum_redistributionProb`, `erratum2_unnormalized_redistribution_sum_ne_one`).

4. **Exponent in the binomial probability mass function (Section 3, `ex_article_final.tex`, line 443)**:
   - *Source statement*: Line 443 (following Equation (3.10)) prints $b_2(y; x, p) = \binom{x}{y} p^y (1-p)^y$ with exponent $y$ rather than $x - y$ on $(1-p)$, whereas Equation (3.16) (`ex_article_final.tex`, line 476) evaluates $y_i = 0$ as $[1 - \phi_i(x_i'/\xi)]^{x_i'}$.
   - *Formalization note*: Formalized with the standard binomial exponent $x - y$ in `binomProb` (`FiniteModel.lean`), verified against `erratum3_printed_binom_sum_ne_one` (`ErrataCounterexamples.lean`).

5. **Extremum direction in Section 4.1 (`ex_article_final.tex`, line 582) and $m \ge 2$ site count in Lemma 4.1 (`ex_article_final.tex`, line 724)**:
   - *Source statement*: Line 582 states that $\psi(\bm{u})$ is "maximized at $\bm{u}_0 = (1,0,\dots,0)^T$", whereas $\pi_{\mathrm{approx}}(\bm{u}, \xi) \propto [\psi(\bm{u})]^{-\xi}$ concentrates on the corner QSSs $\bm{e}_i$ that **minimize** $\psi(\bm{u}) = (1 + K_i)^{-1}$ (maximizing mean escape time $\tau_{\mathrm{esc}} = \psi^{-\xi}$). In Lemma 4.1 (line 724), the strict inequality $\alpha_* < \beta_*$ requires $m \ge 2$ sites, because for $m = 1$ the simplex $\Sigma_1 = \{(1)\}$ is a singleton and $\beta_* = G_1(1) = (1 + K_1)^{-1} = \alpha_*$.
   - *Formalization note*: Proved the corner-QSS asymptotics via minimization of $\psi(\bm{e}_i)$ (`tendsto_qssApproxDist_strict`, `tendsto_qssApproxDist_tie`) and stated Lemma 4.1, Proposition 4.2, and Section 4.3 with the explicit hypothesis `2 ≤ m` (`QuasiSteadyState.lean`), accompanied by `erratum4_psi_minimized_at_richest_corner` and `erratum5_lemma_alphabeta_fails_one_site` (`ErrataCounterexamples.lean`).

## Source & Attribution

- **Title**: *Finite population effects on optimal communication for social foragers*
- **Author(s)**: Hyunjoong Kim, Yoichiro Mori, Joshua B Plotkin
- **Copyright**: Copyright © 2023 Hyunjoong Kim, Yoichiro Mori, Joshua B Plotkin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.00298 (`arXiv:2308.00298v1`); arXiv q-bio.PE (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all analytical results in Sections 2–4 of `arXiv:2308.00298v1` (`ex_article_final.tex`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero additional axioms:

- **Unconditional analytical results**:
  - Existence and uniqueness of the deterministic interior steady state for recruitment probability $0 \le \rho < 1$ under general concave saturating foraging profiles (Section 2.1.1) and local linear stability via diagonal symmetrization and eigenvalue interlacing (Section 2.1.2).
  - Classification of all $2^m - 1$ support-restricted steady states at $\rho = 1$, continuity of the $\rho < 1$ steady state as $\rho \to 1^-$, global optimality of $\rho = 1$, invariance under uniform resource abundances, and vanishing left-hand derivative $\partial_\rho \mu|_{\rho=1^-} = 0$ (Sections 2.2–2.3).
  - Strict positivity, column-stochasticity, primitivity, Perron-Frobenius existence and uniqueness of the stationary distribution $\pi_{\xi,\rho}$, geometric relaxation convergence $A^n p_0 \to \pi_{\xi,\rho}$, and continuity of $\mu_\xi(\rho)$ on $[0, 1]$ for the finite-population binomial-multinomial Markov chain (Section 3).
  - Asymptotic concentration of the quasi-steady-state escape-time approximation on the maximally resource-abundant corner(s) (Section 4.1), the simplex minimax bound $\alpha_* < \beta_* \le 1$ (Section 4.2, Lemma 4.1), exponential decay $\|\pi_{\mathcal{B}}\|_1 \le 2(\alpha_*/\beta_*)^\xi \to 0$ of bulk stationary mass at $\rho = 1$ (Proposition 4.2), and the unconditional boundary-layer gap $\limsup_{\xi \to \infty} \lim_{\rho \to 1^-} \mu_\xi(\rho) < \lim_{\rho \to 1^-} \lim_{\xi \to \infty} \mu(\rho)$ (Section 4.3).
- **Conditional intermediate-optimum theorem**:
  - As noted in Section 3.1 (Equation (3.17)) and Section 4.3 (`ex_article_final.tex`, lines 858–860) of the preprint, proving $\lim_{\xi \to \infty} \mu_\xi(\rho) = \mu(\rho)$ for fixed $0 \le \rho < 1$ remains open in the paper due to global stability of the deterministic fixed point; accordingly, `eventually_exists_intermediate_optimal_recruitment` assumes the paper's population-limit convergence (`ex_article_final.tex`, lines 858–860) as an explicit hypothesis to conclude $\rho^\star < 1$ for all sufficiently large $\xi$ (while `exists_lt_one_maximizer_of_exists_gt` establishes $\rho^\star < 1$ unconditionally whenever $\mu_\xi(1) < \mu_\xi(\rho_0)$ for some $\rho_0 \in [0, 1)$).
- **Out of scope**: Numerical Monte Carlo / ODE plots (`Fig. 2`, `Fig. 4`, `Fig. 5`, `Fig. 6`, `Fig. 7`, `Fig. S1`) and heuristic/open discussion remarks (Sections 1, 3.3, and 5).

## Module Structure

- [`Papers/arxiv_2308_00298/`](Papers/arxiv_2308_00298/): Root module re-exporting all formalization components.
- [`Papers/arxiv_2308_00298/InfiniteModel.lean`](Papers/arxiv_2308_00298/InfiniteModel.lean): Deterministic infinite-population foraging dynamics, steady states for $0 \le \rho < 1$ and $\rho = 1$, $\rho \to 1^-$ limit, optimality of $\rho = 1$, and boundary derivative saturation (Section 2).
- [`Papers/arxiv_2308_00298/LinearStability.lean`](Papers/arxiv_2308_00298/LinearStability.lean): Jacobian linearization $A - \nu\sigma^T$, diagonal similarity $Q^{-1}(A - \nu\sigma^T)Q = A - \alpha\alpha^T$, spectral radius bound $< 1$, secular determinant, and eigenvalue interlacing (Section 2.1.2).
- [`Papers/arxiv_2308_00298/FiniteModel.lean`](Papers/arxiv_2308_00298/FiniteModel.lean): Finite-population discrete simplex state space, binomial-multinomial transition kernel, Perron-Frobenius stationary distribution, geometric convergence, and continuity in $\rho$ (Section 3).
- [`Papers/arxiv_2308_00298/QuasiSteadyState.lean`](Papers/arxiv_2308_00298/QuasiSteadyState.lean): QSS escape-time asymptotics, simplex minimax lemma, exponential concentration on edge states at $\rho = 1$, boundary-layer reward gap, and intermediate optimal recruitment (Section 4).
- [`Papers/arxiv_2308_00298/ErrataCounterexamples.lean`](Papers/arxiv_2308_00298/ErrataCounterexamples.lean): Machine-checked counterexamples accompanying `## Formalization Notes`.
- `## Formalization Notes`: Formalization notes on minor typographical and boundary-condition discrepancies in `arXiv:2308.00298v1`.
