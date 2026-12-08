# Rahman Polynomials

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ryu Sasaki's *Rahman polynomials*, proving the construction, eigenvalue equations, orthogonality, completeness, and reversible Markov chain convergence of both multivariate Type (1) and Type (2) Rahman polynomials under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Rahman polynomials*
- **Author(s)**: Ryu Sasaki
- **Copyright**: Copyright © 2023 Ryu Sasaki (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.17853 (`arXiv:2310.17853` / `arXiv:2310.17853v2`, submitted 2023-10-26); DOI: https://doi.org/10.1007/s11139-024-00966-8; *The Ramanujan Journal*, Vol. 66, article 15, pp. 1--20 (2025).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` ([Formalization Notes](#formalization-notes)) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical scope**: All compiled definitions, lemmas, propositions, theorems, and structural remarks in `main.tex` (`arXiv:2310.17853v2`) are formalized in namespace `Papers.arxiv_2310_17853`.
- **Note on Type (2) positivity**: The source paper claims single-step strict entrywise positivity $K_n^{(2)}(\bm{x}, \bm{y}) > 0$ for all $\bm{x}, \bm{y} \in \mathcal{X}$ (Eq. (2.12)). For $n \ge 2$, single-step positivity can fail; we characterize single-step positivity sharply (`rahmanKernel2_pos_iff`), provide an explicit $n = 2, N = 1$ zero-entry witness (`rahmanKernel2_counterexample_dim2`), and prove unconditional two-step strict positivity (`rahmanKernel2_sq_pos`) and primitivity (`isPrimitive_rahmanKernel2`) so that all Perron--Frobenius spectral bounds, simplicity of eigenvalue $1$, and convergence to the stationary multinomial distribution hold for both $K_n^{(1)}$ and $K_n^{(2)}$. See [Formalization Notes](#formalization-notes).

## Module Map

| Module | Contents |
| :--- | :--- |
| [`Papers/arxiv_2310_17853/`](Papers/arxiv_2310_17853/) | Umbrella module re-exporting all formalization leaves |
| [`Defs.lean`](Papers/arxiv_2310_17853/Defs.lean) | Markov chain predicates (reusing `ProbabilityTheory.IsProbDist` and `Matrix.colStochastic`), simplex lattice $\mathcal{X}$, binomial/multinomial weights (bridged to `TauCeti.Probability.multinomialWeightReal`), kernels $K_n^{(1)}, K_n^{(2)}$, reversible weights $\bm{\eta}^{(1)}, \bm{\eta}^{(2)}$ |
| [`PolynomialDefs.lean`](Papers/arxiv_2310_17853/PolynomialDefs.lean) | Aomoto--Gelfand hypergeometric polynomials $P_{\bm{m}}(\bm{x}; \bm{u})$, `MvPolynomial` lift, Mizukawa generating function $G(\bm{x}; \bm{u}, \bm{t})$, characteristic matrices $F^{(1)}, F^{(2)}$, system parameters $u^{(1)}, u^{(2)}$, multiplicative spectrum $\mathcal{E}(\bm{m})$ |
| [`ReversibleMarkov.lean`](Papers/arxiv_2310_17853/ReversibleMarkov.lean) | Section 2.1 reversible Markov spectral theory (Proposition 2.1, Remark 2.2, Theorem 2.3), kernel conservation of probability, $K_n^{(1)}$ positivity, $K_n^{(2)}$ sharp positivity / primitivity, odds correspondence, detailed balance |
| [`GeneratingFunction.lean`](Papers/arxiv_2310_17853/GeneratingFunction.lean) | Mizukawa generating-function expansion (Theorem 2.4, Eq. (2.24)), variable-degree duality, column permutation symmetry, degree-one parameter recovery (Proposition 3.1), orthogonality, squared norms, basis completeness |
| [`CharacteristicRoots.lean`](Papers/arxiv_2310_17853/CharacteristicRoots.lean) | First-moment summation formulas (Eqs. (3.1)--(3.2)), secular determinant factorizations, sum rules (Eqs. (3.8), (3.13)), spectral bounds, interlacing existence of $n$ distinct real eigenvalues |
| [`DegreeOne.lean`](Papers/arxiv_2310_17853/DegreeOne.lean) | Degree-one left eigenpolynomials and converse identification of $u^{(1)}, u^{(2)}$ (Theorem 3.2), irrationality witness, determinant/trace formulas (Remark 3.3), $n = 1$ reduction (Remark 3.4), $\mathfrak{S}_n$ symmetry (Proposition 3.5), coinciding-parameter degeneracy (Remark 3.6) |
| [`EigenvalueEquations.lean`](Papers/arxiv_2310_17853/EigenvalueEquations.lean) | Multiplicative eigenvalue determination (Proposition 3.8), generating-function eigen-identities and left/right eigenvalue equations (Theorem 3.9), full eigenbasis synthesis, stationary convergence, joint $n = 2, N = 2$ non-vacuity witness |

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Primary Lean declaration(s) |
| :--- | :--- |
| Section 2.1 (Eqs. (2.1)--(2.4)) | `isProbDist_markovStep`, `isProbDist_markovChain`, `isSymm_symmetrizedMatrix`, `isHermitian_symmetrizedMatrix`, `eq_diagonal_mul_symmetrizedMatrix_mul_diagonal` |
| Proposition 2.1 (Eqs. (2.5)--(2.6)) | `mem_spectrum_im_eq_zero_of_reversible`, `rightEigenvalue_bounds`, `leftEigenvalue_bounds`, `isRightEigenvector_reversible_one`, `charpoly_rootMultiplicity_one`, `tendsto_markovChain_stationary` |
| Remark 2.2 | `isLeftEigenvector_const_one` |
| Theorem 2.3 (Eqs. (2.7)--(2.10)) | `rightEigenbasis`, `symmetrizedEigenbasis`, `isRightEigenvector_rightEigenbasis`, `isRightEigenvector_symmetrizedEigenbasis`, `leftEigenvector_orthogonal_of_ne_eigenvalue`, `leftEigenvector_orthogonal_of_injective` |
| Section 2.2 kernels & reversibility (Eqs. (2.11)--(2.21)) | `rahmanKernel1_pos`, `rahmanKernel2_pos_iff`, `rahmanKernel2_counterexample_dim2`, `rahmanKernel2_sq_pos`, `isPrimitive_rahmanKernel2`, `isConservationOfProb_rahmanKernel1`, `isConservationOfProb_rahmanKernel2`, `mem_colStochastic_rahmanKernel2`, `revEta1_identities`, `one_sub_sum_revEta2`, `multinomOddsWeight_eq_multinomWeight`, `beta_odds_correspondence`, `revEta1_odds_correspondence`, `revEta2_odds_correspondence`, `isReversible_rahmanKernel1`, `isReversible_rahmanKernel2` |
| Theorem 2.4 (Eqs. (2.22)--(2.26)) | `rahmanHypergeom`, `rahmanMvPoly`, `rahmanGenFun_eq_mul_prod`, `rahmanGenFun_eq_sum`, `rahmanPolyVec_orthogonal`, `rahmanPolyBasis` |
| Proposition 3.1 | `rahmanHypergeom_unitMultiIndex`, `sysParam_apply_eq_of_rahmanPolyVec_unitMultiIndex`, `sysParam_eq_of_rahmanPolyVec_unitMultiIndex`, `rahmanMvPoly_eq_of_rahmanPolyVec_unitMultiIndex` |
| Section 3.1 moments & characteristic roots (Eqs. (3.1)--(3.2), (3.7)--(3.8), (3.12)--(3.13)) | `mul_binomWeight`, `mul_multinomWeight`, `sum_coord_mul_rahmanKernel1`, `sum_coord_mul_rahmanKernel2`, `det_sub_charMatrix1`, `det_sub_charMatrix2`, `charRoot_ne_alpha_type1`, `charRoot_ne_alpha_type2`, `sum_rule_type1`, `sum_rule_type2`, `charRoot_bounds_type1`, `charRoot_bounds_type2`, `exists_isCharRootSeq_charMatrix1`, `exists_isCharRootSeq_charMatrix2` |
| Theorem 3.2 (Eqs. (3.15)--(3.18)) & irrationality | `isLeftEigenvector_degOne_type1`, `isLeftEigenvector_degOne_type2`, `eq_sysParam1_matrix_of_isLeftEigenvector`, `eq_sysParam2_matrix_of_isLeftEigenvector`, `sum_revEta1_mul_sysParam1`, `sum_revEta1_mul_sysParam1_mul`, `sum_revEta2_mul_sysParam2`, `sum_revEta2_mul_sysParam2_mul`, `degOne_ortho_const_type1`, `degOne_ortho_type1`, `degOne_ortho_const_type2`, `degOne_ortho_type2`, `exists_rational_params_irrational_sysParam2` |
| Remark 3.3 (Eqs. (3.19)--(3.20)) | `prod_charRoots_type1`, `sum_charRoots_type1`, `prod_charRoots_type2`, `sum_charRoots_type2` |
| Remark 3.4 (Eqs. (3.21)--(3.22)) | `charRoot_n_one_type1`, `charRoot_n_one_type2` |
| Proposition 3.5 | `isCharRootSeq_comp_perm`, `sysParam1_comp_perm`, `sysParam2_comp_perm`, `rahmanHypergeom_sysParam1_comp_perm`, `rahmanHypergeom_sysParam2_comp_perm` |
| Remark 3.6 | `det_charMatrix1_eq_zero_of_alpha_eq`, `det_charMatrix2_eq_zero_of_alpha_eq` |
| Proposition 3.8 (Eq. (3.25)) | `rahmanKernel1_zero_right`, `rahmanKernel2_zero_right`, `sum_multinomWeight_mul_rahmanPolyVec`, `eigenvalue_eq_multSpectrum_of_isLeftEigenvector_type1`, `eigenvalue_eq_multSpectrum_of_isLeftEigenvector_type2` |
| Theorem 3.9 (Eqs. (3.26), (3.28), (3.33)) & synthesis | `sum_rahmanKernel1_mul_rahmanGenFun`, `sum_rahmanKernel2_mul_rahmanGenFun`, `isLeftEigenvector_rahmanPolyVec_type1`, `isLeftEigenvector_rahmanPolyVec_type2`, `isRightEigenvector_rahmanPolyVec_type1`, `isRightEigenvector_rahmanPolyVec_type2`, `rahmanPolyVec_orthogonal_type1`, `rahmanPolyVec_orthogonal_type2`, `rahmanPolyVec_norm_sq_type1`, `rahmanPolyVec_norm_sq_type2`, `rahmanPolyBasis_type1`, `rahmanPolyBasis_type2`, `rightEigenbasis_type1`, `rightEigenbasis_type2`, `symmetrizedEigenbasis_type1`, `symmetrizedEigenbasis_type2`, `multSpectrum_bounds_type1`, `multSpectrum_bounds_type2`, `tendsto_markovChain_rahmanKernel1`, `tendsto_markovChain_rahmanKernel2`, `exists_nondegenerate_rahman_eigenbasis` |

## Formalization Notes

### 1. Single-step positivity of $K_n^{(2)}$ in Eq. (2.12) (`main.tex:326-329`, `arXiv:2310.17853v2`)

#### Statement discrepancy

In Section 2.2 of `main.tex` (lines 326--329, `arXiv:2310.17853v2`, Eq. (2.12)), the second Markov transition matrix $K_n^{(2)}$ is written as strictly positive in a single step for every pair $\bm{x}, \bm{y} \in \mathcal{X}$:
$$K_n^{(2)}(\bm{x}, \bm{y}; N, \bm{\alpha}, \bm{\beta}) \eqdef \sum_{\bm{z} \in \mathcal{X}} W_n(\bm{x} - \bm{z}; N - |\bm{y}|, \bm{\beta}) \prod_{i=1}^n W_1(z_i; y_i, \alpha_i) > 0,$$
and Section 2.1 (Proposition 2.1, `main.tex:230-251`) invokes Perron's theorem on strictly positive matrices for the spectral properties and stationary convergence of the transition matrices.

While strict single-step positivity holds identically when $n \le 1$ (proved in `rahmanKernel2_pos_of_n_le_one`), for every $n \ge 2$ and $N \ge 1$ there exist $\bm{x}, \bm{y} \in \mathcal{X}$ with $K_n^{(2)}(\bm{x}, \bm{y}; N, \bm{\alpha}, \bm{\beta}) = 0$. Specifically, any admissible summation index $\bm{z}$ with $0 \le z_i \le \min(x_i, y_i)$ satisfies
$$\sum_{i=1}^n (x_i - z_i) = \sum_{i=1}^n (x_i + y_i - z_i) - |\bm{y}| \ge \sum_{i=1}^n \max(x_i, y_i) - |\bm{y}|,$$
so whenever $\sum_{i=1}^n \max(x_i, y_i) > N$, every summand has $|\bm{x} - \bm{z}| > N - |\bm{y}|$ and vanishes.

#### Compiling counterexample

The theorem `Papers.arxiv_2310_17853.rahmanKernel2_counterexample_dim2` in [`ReversibleMarkov.lean`](Papers/arxiv_2310_17853/ReversibleMarkov.lean) constructs an explicit counterexample satisfying all standing parameter assumptions (`IsValidRahmanParams`):
- $n = 2$, $N = 1$, $\bm{\alpha} = (1/2, 1/3)$, $\bm{\beta} = (1/4, 1/4)$ ($0 < \alpha_i, \beta_i < 1$, $0 < |\bm{\beta}| = 1/2 < 1$),
- $\bm{x} = (1, 0) \in \mathcal{X}$, $\bm{y} = (0, 1) \in \mathcal{X}$,
- yielding $\sum_{i=1}^2 \max(x_i, y_i) = 2 > 1$ and $K_2^{(2)}(\bm{x}, \bm{y}; 1, \bm{\alpha}, \bm{\beta}) = 0$.

#### Sharp characterization and repair

1. **Exact positivity locus** (`rahmanKernel2_pos_iff` in [`ReversibleMarkov.lean`](Papers/arxiv_2310_17853/ReversibleMarkov.lean)): for all $n, N \in \mathbb{N}$, valid parameters $(\bm{\alpha}, \bm{\beta})$, and $\bm{x}, \bm{y} \in \mathcal{X}$,
   $$K_n^{(2)}(\bm{x}, \bm{y}; N, \bm{\alpha}, \bm{\beta}) > 0 \iff \sum_{i=1}^n \max(x_i, y_i) \le N.$$
2. **Two-step positivity and primitivity** (`rahmanKernel2_sq_pos` and `isPrimitive_rahmanKernel2` in [`ReversibleMarkov.lean`](Papers/arxiv_2310_17853/ReversibleMarkov.lean)): passing through the origin $\bm{w} = \bm{0} \in \mathcal{X}$ gives $K_n^{(2)}(\bm{x}, \bm{0}) > 0$ and $K_n^{(2)}(\bm{0}, \bm{y}) > 0$, whence $(K_n^{(2)})^2(\bm{x}, \bm{y}) > 0$ for all $\bm{x}, \bm{y} \in \mathcal{X}$. Thus $K_n^{(2)}$ is unconditionally a primitive column-stochastic matrix for all $n, N \in \mathbb{N}$, and all spectral bounds, simplicity of eigenvalue $1$, and stationary convergence results (`rightEigenvalue_bounds`, `leftEigenvalue_bounds`, `charpoly_rootMultiplicity_one`, `tendsto_markovChain_rahmanKernel2`) hold without change.
