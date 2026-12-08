# Spatial Process Approximations: Assessing Their Necessity (`arXiv:2311.03201v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Author**: Hao Zhang
- **Title**: *Spatial Process Approximations: Assessing Their Necessity*
- **Source**: `arXiv:2311.03201v1` (`JRSSB.tex`, submitted 2023-11-06)
- **License**: Creative Commons Attribution 4.0 International ([CC BY 4.0](https://creativecommons.org/licenses/by/4.0/))
- **Top-level Lean module**: `Papers.arxiv_2311_03201` (`Papers/arxiv_2311_03201/`)
- **Axioms**: Standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)

## Formalization Notes

1. **Strict lower inequality in Theorem 2 (TeX label `Thm-Pseudo`, `JRSSB.tex`, line 146, `arXiv:2311.03201v1`)**
   - **Source statement**: Theorem 2 (TeX label `Thm-Pseudo`, line 146) states that for any prediction site $s \in D$,
     $$0 < E|Y(s) - \tilde{Y}(s)|^2 - E|Y(s) - \hat{Y}(s)|^2 \le \|\boldsymbol{\alpha}(s)\|_2^2 \, \lambda_{n, k+1},$$
     where $\hat{Y}(s) = \boldsymbol{\alpha}(s)^\top \mathbf{Y}$ is the exact Kriging predictor and $\tilde{Y}(s) = \Pi[Y(s) \mid Z_1, \dots, Z_k]$ is the rank-$k$ pseudo-Kriging predictor.
   - **Note**: The lower inequality is non-strict ($0 \le E|Y(s) - \tilde{Y}(s)|^2 - E|Y(s) - \hat{Y}(s)|^2$), not strict, even when $1 \le k < n$, $V_n$ is strictly positive definite, and $s \in D \setminus \{s_1, \dots, s_n\}$ is an interior point disjoint from the sampling locations. Specifically, the exact MSE difference equals $\sum_{i = k}^{n-1} \lambda_{n,i} \langle \boldsymbol{\alpha}(s), \mathbf{u}_i \rangle^2$, which vanishes whenever $\mathbf{k}(s) = V_n \boldsymbol{\alpha}(s)$ lies in $\mathrm{span}\{\mathbf{u}_0, \dots, \mathbf{u}_{k-1}\}$ (for instance, whenever $s$ is a sampling site $s_j$ with $k = n$, or at an interior symmetry point whose covariance vector is a top eigenvector of $V_n$).
   - **Formal counterexample**: `Papers.arxiv_2311_03201.theorem2_strict_inequality_counterexample` in `Papers/arxiv-2311.03201/ExamplesAndErrata.lean` instantiates `CenteredSpatialProcess` on $D = [0, 1]$ with the rescaled Brownian-bridge covariance $K(x, y) = \min(t(x), t(y)) - t(x) t(y)$ ($t(x) = (1 + x_0)/3$), $n = 2$ sampling sites $s_0 = 0, s_1 = 1$ (for which $V_2 = \begin{pmatrix} 2/9 & 1/9 \\ 1/9 & 2/9 \end{pmatrix}$ is strictly positive definite), rank $k = 1$, and $s_{\mathrm{pred}} = 1/2 \in D \setminus \{s_0, s_1\}$, where $\boldsymbol{\alpha}(1/2) = (1/2, 1/2)$ and $E|Y(1/2) - \tilde{Y}(1/2)|^2 - E|Y(1/2) - \hat{Y}(1/2)|^2 = 0$.
   - **Formalized statement**: Formalized in `Papers/arxiv-2311.03201/PseudoKriging.lean` as:
     - `CenteredSpatialProcess.pseudoKriging_mse_diff_eq`: exact identity $E|Y(x) - \tilde{Y}(x)|^2 - E|Y(x) - \hat{Y}(x)|^2 = \sum_{i = k}^{n-1} \lambda_{n,i} \langle \boldsymbol{\alpha}(x), \mathbf{u}_i \rangle^2$;
     - `CenteredSpatialProcess.pseudoKriging_mse_diff_bounds`: two-sided bound $0 \le E|Y(x) - \tilde{Y}(x)|^2 - E|Y(x) - \hat{Y}(x)|^2 \le \|\boldsymbol{\alpha}(x)\|_2^2 \, \lambda_{n,k}$;
     - `CenteredSpatialProcess.pseudoKriging_mse_diff_pos_iff`: necessary and sufficient condition $0 < E|Y(x) - \tilde{Y}(x)|^2 - E|Y(x) - \hat{Y}(x)|^2 \iff \exists\, i \ge k,\; 0 < \lambda_{n,i} \land \langle \boldsymbol{\alpha}(x), \mathbf{u}_i \rangle \ne 0$.

2. **Sample-subspace dimension hypothesis in Theorems 3 and 4 (TeX labels `Thm-Optm-B` and `Thm-Optm-C`, `JRSSB.tex`, lines 292–304)**
   - **Source statements**: Theorem 3 (TeX label `Thm-Optm-B`) assumes $1 \le k < n$ for the existence of an optimal $k$-dimensional subspace $W_k \le H_n$, and Theorem 4 (TeX label `Thm-Optm-C`) states attainment by $W_k = \mathrm{span}\{\mathbf{u}_1^\top \mathbf{Y}, \dots, \mathbf{u}_k^\top \mathbf{Y}\}$ without an explicit lower bound on $\dim H_n$.
   - **Formalization repair**: In `Papers/arxiv-2311.03201/OptimalLowRank.lean` (`optimality_B_attained`, `optimality_B_factor_lower_bound`) and `Papers/arxiv-2311.03201/OptimalSampleRank.lean` (`optimality_C_attained`), the hypothesis is formulated as $k \le \mathrm{finrank}_{\mathbb{R}}(H_n)$ (`k ≤ Module.finrank ℝ (proc.sampleSubspace s)`). When sampling sites coincide or $V_n$ is rank-deficient so that $\dim H_n < k$, no $k$-dimensional subspace of $H_n$ exists and at most $\dim H_n$ sample eigenvalues are positive; assuming $k \le \dim H_n$ is both necessary and sufficient for a $k$-dimensional subspace of $H_n$ to exist and for the top $k$ principal components to be linearly independent.

3. **Asymptotic threshold and positivity conventions in Theorem 1 and Corollary 1 (TeX labels `main` and `eqn:cond-number`, `JRSSB.tex`, lines 94–122)**
   - **Theorem 1 (`eigenvalue_tail_decay_main`)**: Formalized with 0-indexed `Fin (n + 1)` sampling locations under `VoronoiRegularity`, clarifying the implicit non-degeneracy conventions ($|D| > 0$, $K(s, s) > 0$, $|D_{n,i}| > 0$) and introducing an explicit asymptotic index $N_0$ such that $c(\delta_{\max}(n)) \ge 1/2 > 0$ for all $n \ge N_0$, ensuring $1 / c(\delta_{\max}(n))$ is well-defined with constants $C_1, C_2 > 0$ independent of $n$ and $k$.
   - **Corollary 1 (`condition_number_tendsto_atTop`)**: Includes the eventual positivity hypothesis `hpos : ∀ᶠ n in atTop, 0 < proc.sampleEigenvalues (s n) ⟨idx n, hidx_lt n⟩` so that the condition-number ratio $\lambda_{n+1,0} / \lambda_{n+1,i_n}$ is a genuine quotient of positive eigenvalues (rather than defaulting to $0$ under real division by $0$ in Lean). Both Theorem 1 and Corollary 1 are jointly inhabited by `bridgeUnitProcess_nonvacuous_main_and_cond` in `ExamplesAndErrata.lean`.

## Source & Attribution

- **Title**: *Spatial Process Approximations: Assessing Their Necessity*
- **Author(s)**: Hao Zhang
- **Copyright**: Copyright © 2023 Hao Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.03201 (`arXiv:2311.03201`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Attribution Notice

This directory contains an AI-generated Lean 4 formalization adapted from Hao Zhang, *"Spatial Process Approximations: Assessing Their Necessity"*, `arXiv:2311.03201` (`v1`), <https://arxiv.org/abs/2311.03201>. The original paper is copyright © 2023 the author(s) and licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), provided without warranties (see <https://creativecommons.org/licenses/by/4.0/legalcode>). All modifications consist of translating and formalizing the mathematical definitions, theorem statements, and proofs into Lean 4; no endorsement by the original author is implied.

## Scope

This formalization covers all theoretical definitions, lemmas, propositions, theorems, and corollaries in `arXiv:2311.03201v1` (`JRSSB.tex`) under standard Lean axioms:

- **Section 2 (Preliminaries & Spectral Expansions)**: second-order centered spatial process $Y(s)$ on a compact domain $D \subset \mathbb{R}^d$ with positive Lebesgue measure, continuous covariance $K(s, x)$ with $K(s, s) > 0$, discrete sample covariance matrix $V_n$, principal components $Z_i = \mathbf{u}_i^\top \mathbf{Y}$, Karhunen–Loève integral operator $T_K$, trace identity $\sum_{i=0}^\infty \lambda_i = \int_D K(s, s)\,ds$, and Karhunen–Loève $k$-subspace optimality.
- **Section 2 & Appendix (Voronoi Eigenvalue Decay & Ill-Conditioning)**: local correlation $c(\delta) \to 1$ as $\delta \to 0^+$, Appendix Lemma 1 (local cell projection error bounds), closed Voronoi tessellation $D_{n,i}$ with Lebesgue measure-zero hyperplane overlaps, quasi-uniform Voronoi regularity condition (`VoronoiRegularity`), Theorem 1 (`eigenvalue_tail_decay_main`), and Corollary 1 (`largest_eigenvalue_div_n_liminf_pos`, `ith_eigenvalue_div_n_tendsto_zero`, `condition_number_tendsto_atTop`).
- **Section 3 (Pseudo-Kriging & Perturbed Low-Rank Kriging)**: exact Kriging linear system $V_n \boldsymbol{\alpha}(s) = \mathbf{k}(s)$ and identification with $\Pi[Y(s) \mid H_n]$, pseudo-Kriging predictor $\tilde{Y}(s) = \Pi[Y(s) \mid Z_0, \dots, Z_{k-1}]$ eigensum representation, Theorem 2 MSE comparison (`pseudoKriging_mse_diff_eq`, `pseudoKriging_mse_diff_bounds`, `pseudoKriging_mse_diff_pos_iff`), and perturbed low-rank Kriging $(V_{n,k} + \tau I_n)^{-1}$ expected squared error decomposition and term-wise monotonicity.
- **Section 4 & Appendix (Optimal Low-Rank Approximations)**: predictive process $Y_n^*(s) = \Pi[Y(s) \mid H_n]$, finite-rank spectrum $\lambda_{n,i}^*$, Appendix Lemma 2 ($\lambda_{n,i}^* \le \lambda_i$), Optimality A rank-$k$ factor form, Theorem 3 / Optimality B (lower bound, attainment, and rank-$k$ factor form), and Theorem 4 / Optimality C (lower bound, attainment, and rank-$k$ factor form).

Finite-grid numerical experiments and empirical tables/plots in Section 3.1 (Table 2, Figures 1–3) are empirical illustrations rather than mathematical theorems and are not formalized.

## Section-to-Module Mapping

| Paper Section / Label | Lean Module | Key Declarations |
|---|---|---|
| Section 2, Preliminaries & Discrete KL (Eqs. 5–6; TeX labels `eqn:Y-decom`, `KL-disc`) | `Papers/arxiv-2311.03201/SpectralProcess.lean` | `CenteredSpatialProcess`, `sampleCovMatrix`, `sampleEigenvalues`, `principalComponent`, `sample_eq_sum_principalComponent`, `discrete_kl_expansion`, `kernelIntegralOp`, `klEigenvalue` |
| Section 2, Continuous KL Trace & Optimality (Eqs. 3–4; TeX labels `eqn:sum-eigens`, `KL-optim`) | `Papers/arxiv-2311.03201/KarhunenLoeve.lean` | `kl_trace_identity`, `summable_klEigenvalue`, `tendsto_klEigenvalue_atTop`, `kl_optimality_A_lower_bound`, `kl_optimality_A_attained` |
| Section 3, Kriging, Pseudo-Kriging (Theorem 2, TeX label `Thm-Pseudo`), Perturbed Kriging (Eq. 14, TeX label `eqn:ESE`) | `Papers/arxiv-2311.03201/PseudoKriging.lean` | `isKrigingCoeff`, `krigingPredictor_eq_predictiveProcess`, `pseudoKrigingPredictor_eq_eigensum`, `pseudoKriging_mse_diff_eq`, `pseudoKriging_mse_diff_bounds`, `pseudoKriging_mse_diff_pos_iff`, `perturbedKriging_ese_eq`, `perturbedKriging_first_term_strictMono`, `perturbedKriging_second_term_antitone` |
| Section 4, Predictive Process KL Expansion (Eq. 15, TeX label `Optim-B`) & Appendix Lemma 2 (unlabelled in TeX) | `Papers/arxiv-2311.03201/PredictiveProcess.lean` | `predictiveCovKernel`, `predictiveKernelIntegralOp`, `predictiveKlEigenvalue`, `predictiveKlEigenvalue_le_klEigenvalue`, `optimality_B_projection_split`, `sum_predictiveKlEigenvalue_eq` |
| Section 4, Optimality A & Optimality B (Theorem 3, TeX label `Thm-Optm-B`) | `Papers/arxiv-2311.03201/OptimalLowRank.lean` | `kl_optimality_A_factor_lower_bound`, `optimality_B_lower_bound`, `optimality_B_attained`, `optimality_B_factor_lower_bound` |
| Section 4, Optimality C (Theorem 4, TeX label `Thm-Optm-C`) | `Papers/arxiv-2311.03201/OptimalSampleRank.lean` | `optimality_C_lower_bound`, `optimality_C_attained`, `optimality_C_factor_lower_bound` |
| Appendix Lemma 1 (TeX label `Lemma1`) & Voronoi Partition (Eq. 8, TeX label `D-condition`) | `Papers/arxiv-2311.03201/VoronoiPartition.lean` | `localCorrelation`, `tendsto_localCorrelation_nhdsWithin_zero`, `lemma1_local_projection_bounds`, `voronoiCell`, `domainMeasure_voronoiCell_inter_eq_zero`, `VoronoiRegularity` |
| Section 2, Theorem 1 (TeX label `main`) & Corollary 1 (Eq. 11, TeX label `eqn:cond-number`) | `Papers/arxiv-2311.03201/VoronoiDecay.lean` | `eigenvalue_tail_decay_main`, `largest_eigenvalue_div_n_liminf_pos`, `ith_eigenvalue_div_n_tendsto_zero`, `condition_number_tendsto_atTop` |
| Concrete Process Instances & Theorem 2 Counterexample | `Papers/arxiv-2311.03201/ExamplesAndErrata.lean` | `bridgeUnitProcess`, `bridgeUnitProcess_sampleCovMatrix_posDef`, `midpointGrid1D`, `bridgeUnitProcess_voronoiRegularity`, `theorem2_strict_inequality_counterexample` |
