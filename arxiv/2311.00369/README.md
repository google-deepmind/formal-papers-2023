# Direct System Identification of Dynamical Networks with Partial Measurements: a Maximum Likelihood Approach

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Direct System Identification of Dynamical Networks with Partial Measurements: a Maximum Likelihood Approach* by João Victor Galvão da Mata, Anders Hansson, and Martin S. Andersen (`arXiv:2311.00369v3`).

## Formalization Notes

The notes below record two algebraic discrepancies identified in the compiled LaTeX source (`main.tex`, `arXiv:2311.00369v3`) during formalization, along with their amended statements and compiling Lean 4 counterexamples in `Papers.arxiv_2311_00369`.

### 1. Variance-Logarithm Coefficient in the Marginal Negative Log-Likelihood (Section 2, eq. `(2)`)

- **Compiled location**: `main.tex`, lines 118–124 (Section 2, eq. `(2)`).
- **Note**: Starting from the marginal density $x_o \sim \mathcal{N}(\mu_o, \lambda(\Phi_o^T \Pi \Phi_o)^{-1})$ with $x_o \in \mathbb{R}^{n_o}$, $x_m \in \mathbb{R}^{n_m}$, and $m = n_o + n_m$, the paper writes that up to an additive constant the negative log-likelihood is
  $$L(\lambda, \theta) = \frac{1}{2\lambda}(\Phi_o x_o + \Gamma)^T \Pi (\Phi_o x_o + \Gamma) + \frac{m}{2}\ln\lambda - \frac{1}{2}\ln\det(\Phi^T\Phi) + \frac{1}{2}\ln\det Z.$$
  Because $\det(\lambda(\Phi_o^T \Pi \Phi_o)^{-1}) = \lambda^{n_o} \det(\Phi_o^T \Pi \Phi_o)^{-1} = \lambda^{n_o} \det Z / \det(\Phi^T\Phi)$, the exact marginal negative log-likelihood $-\ln p(x_o; \lambda, \theta)$ carries $\frac{n_o}{2}\ln\lambda$ rather than $\frac{m}{2}\ln\lambda$:
  $$L(\lambda, \theta) - \bigl(-\ln p(x_o; \lambda, \theta)\bigr) = \frac{n_m}{2}\ln\lambda - \frac{n_o}{2}\ln(2\pi).$$
  Whenever $n_m > 0$, this difference varies with $\lambda$ and is therefore not an additive constant (yielding $\lambda^\star = \frac{1}{m}(\Phi_o x_o + \Gamma)^T \Pi (\Phi_o x_o + \Gamma)$ for $L(\lambda, \theta)$ in the unnumbered $\lambda^\star$ `align*` display of Section 5.1 versus $\frac{1}{n_o}(\Phi_o x_o + \Gamma)^T \Pi (\Phi_o x_o + \Gamma)$ for $-\ln p(x_o; \lambda, \theta)$).
- **Compiling counterexample & repair**:
  - `Papers.arxiv_2311_00369.erratum_negLogLik_not_additive_constant` and `Papers.arxiv_2311_00369.erratum_negLogLik_sub_neg_log_pdf_not_constant` (`Papers/arxiv_2311_00369/ThreeNodeExample.lean`) construct a concrete $2 \times 2$ nonsingular model ($m = 2$, $n_o = 1$, $n_m = 1$, $\Phi = I_2$, $\Gamma = 0$, $x_o = 0$) and prove that $L(\lambda, \theta) - (-\ln p(x_o; \lambda, \theta))$ takes different values at $\lambda = 1$ and $\lambda = e^2$.
  - `Papers.arxiv_2311_00369.paperNegLogLik_sub_neg_log_marginal_pdf` (`Papers/arxiv_2311_00369/NonsingularGaussian.lean`) establishes the exact identity relating $L(\lambda, \theta)$ and $-\ln p(x_o; \lambda, \theta)$, while `Papers.arxiv_2311_00369.concentratedNegLogLik_le_paperNegLogLik` verifies that $\lambda^\star$ (from the unnumbered `align*` display in Section 5.1) globally minimizes the paper's objective $L(\lambda, \theta)$ as stated in Section 5.1.

### 2. Disturbance Index Typo in the Cleared-Denominator Indirect Equation (Section 5.2)

- **Compiled location**: `main.tex`, lines 481–484 (Section 5.2, second unnumbered `align*` display).
- **Note**: Multiplying the first unnumbered `align*` display in Section 5.2,
  $$\Delta(q) u_k^3 = G^1(q) r_k^1 + G^1(q) G^2(q) r_k^2 + r_k^3 + H^1(q) e_k^1 + G^1(q) H^2(q) e_k^2 + G^1(q) H^3(q) e_k^3,$$
  by $A^1(q) A^2(q) A^3(q)$ with $G^i = B^i / A^i$ and $H^i = C^i / A^i$ produces the fifth right-hand term
  $$A^1 A^2 A^3 \cdot \frac{B^1}{A^1} \frac{C^2}{A^2} e_k^2 = B^1 C^2 A^3 e_k^2,$$
  whereas line 483 prints $+ B^1 C^2 A^3 e_k^3 + B^1 A^2 C^3 e_k^3$ with $e_k^3$ in place of $e_k^2$.
- **Compiling counterexample & repair**:
  - `Papers.arxiv_2311_00369.erratum_indirect_noise_term_discrepancy` (`Papers/arxiv_2311_00369/ThreeNodeExample.lean`) instantiates monic degree-2 polynomials $A^1 = A^2 = A^3 = q^2$, $B^1 = 1$, $C^2 = 1$ with $e^2 = 1$ and $e^3 = 0$, proving $(B^1 C^2 A^3) e^2 = q^2 \neq 0 = (B^1 C^2 A^3) e^3$.
  - `Papers.arxiv_2311_00369.indirect_polynomial_clearing` and `Papers.arxiv_2311_00369.indirect_polynomial_clearing_poly` (`Papers/arxiv_2311_00369/ThreeNodeExample.lean`) formalize the corrected cleared-denominator polynomial identity with $+ B^1 C^2 A^3 e^2$.

## Source & Attribution

- **Title**: *Direct System Identification of Dynamical Networks with Partial Measurements: a Maximum Likelihood Approach*
- **Author(s)**: João Victor Galvão da Mata, Anders Hansson, Martin S. Andersen
- **Copyright**: Copyright © 2023 João Victor Galvão da Mata, Anders Hansson, Martin S. Andersen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.00369 (`arXiv:2311.00369v3`); DOI: https://doi.org/10.23919/ECC64448.2024.10590797; arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, algebraic derivations, matrix factorizations, and probability-law identities across Sections 2, 3, 4, and 5.1–5.3 of `arXiv:2311.00369v3` are formalized in Lean 4 inside `namespace Papers.arxiv_2311_00369` and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Section 2 & Section 5.1 (`NonsingularGaussian.lean`)**: Nonsingular linear-Gaussian model $\Phi x + \Gamma = e$, joint Gaussian law $\mathcal{N}(-\Phi^{-1}\Gamma, \lambda(\Phi^T\Phi)^{-1})$ and probability density, orthogonal complement projector $\Pi = I - \Phi_m(\Phi_m^T\Phi_m)^{-1}\Phi_m^T$, Schur-complement determinant and marginal covariance identities, comparison between the paper's negative log-likelihood objective $L(\lambda, \theta)$ and the exact marginal negative log-likelihood $-\ln p(x_o; \lambda, \theta)$, and global minimization over $\lambda > 0$ at $\lambda^\star$.
- **Section 3 (`SingularReduction.lean`)**: Reduction of singular linear-Gaussian models $Ax + b = [e; 0]$ with full row-rank $A$ via two orthogonal block compressions (block SVDs of $A_{2m}$ and $\bar{A}_{2o2}$), decoupling into the nonsingular stochastic equation $\Phi[\bar{x}_{o2}; \bar{x}_{m2}] + \Gamma = e$ and the invertible auxiliary deterministic block equation, full row-rank and square invertibility of $\Phi$, explicit parameter-independent linear transformations expressing $(\Phi, \Gamma)$ in terms of $(A_1, b_1)$, and pushforward Gaussian distribution law.
- **Section 4 (`DynamicNetwork.lean`)**: Causal lower-triangular Toeplitz matrices $T_{a^i}, T_{b^i}, T_{c^i}$, determinant and unit criteria, equivalence between time-domain ARMAX node recursions and normalized Toeplitz systems $T_{y^i} y^i - T_{u^i} u^i = e^i$, Kronecker-product network interconnection equivalence $u = (\Lambda \otimes I_N) y + (\Omega \otimes I_N) r$, block-matrix reduction to $Ax + b = [e; 0]$, and Schur-complement nonsingularity equivalence $\mathrm{IsUnit}\,A \leftrightarrow \mathrm{IsUnit}(T_y - T_u(\Lambda \otimes I_N))$.
- **Section 5 (`ThreeNodeExample.lean`)**: Three-node benchmark network topology $(\Lambda, \Omega)$ from Fig. 1, static loop-gain well-posedness condition $1 - b_0^1 b_0^3 \neq 0$, Hurwitz stability of the three continuous-time benchmark denominators $(s+2)^2$, $s^2 + 2s + 0.75$, and $(s+0.5)^2$, indirect-approach transfer-function elimination, cleared-denominator polynomial identity, rational module recovery formulas, polynomial degree bounds, goodness-of-fit metric $\mathrm{fit}(\hat{x})$, and compiling counterexamples for `## Formalization Notes`.

Empirical simulation runs, gradient-descent trajectories in JAX, MATLAB System Identification Toolbox estimates, Bode plots (Figs. 2, 3, and 5), and Monte Carlo fit tables (Table I) are numerical experiments rather than mathematical theorems and are not formalized.

## Module Map

- `Papers/arxiv_2311_00369/`: Top-level umbrella re-exporting all formalization modules.
- `Papers/arxiv_2311_00369/NonsingularGaussian.lean`: Section 2 nonsingular Gaussian ML and Section 5.1 variable-projection minimization over $\lambda$.
- `Papers/arxiv_2311_00369/SingularReduction.lean`: Section 3 block-SVD reduction of singular linear-Gaussian models.
- `Papers/arxiv_2311_00369/DynamicNetwork.lean`: Section 4 ARMAX Toeplitz and Kronecker-product dynamic network reduction.
- `Papers/arxiv_2311_00369/ThreeNodeExample.lean`: Section 5 three-node network analysis, indirect method algebra, goodness-of-fit metric, and formalization notes counterexamples.
- `## Formalization Notes`: Formalization notes documenting two algebraic statement discrepancies in `arXiv:2311.00369v3` together with compiling Lean counterexamples and amended statements.
