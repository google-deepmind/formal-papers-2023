# The $\beta$ Maps: Strong Clustering and Distribution Results on the Complex Unit Circle

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of *The $\beta$ Maps: Strong Clustering and Distribution Results on the Complex Unit Circle* (`arXiv:2311.12568v2`).

## Formalization Notes

The items below record statement discrepancies noted while formalizing the compiled source `Beta-matrix-sequence.tex` (`arXiv:2311.12568v2`, submitted `2023-11-21`, revised `2024-02-07`). None of these discrepancies affects the main clustering, asymptotic, or Weyl distribution theorems of the paper.

### 1. Derivative evaluations at $\tilde{z} = \beta - 1$ in the proof of Theorem 4.1

- **Source location**: `Beta-matrix-sequence.tex`, Section 4, lines 411–415 (proof of Theorem 4.1).
- **Source statement**: For $\beta \in (1, 2)$, after giving the general derivative formulas $p'(t)$ and $\tilde{p}'(t)$ (lines 408–409, which are exact), the text evaluates them at $\tilde{z} = \beta - 1$ as
  $$p'(\tilde{z}) = \frac{\beta - 2}{\beta^2} \neq 0, \qquad \tilde{p}'(\tilde{z}) = \frac{\beta - 2}{\beta^2(\beta - 1)} \neq 0.$$
- **Note**: At $t = \tilde{z} = \beta - 1$, one has $1 - \tilde{z} = 2 - \beta$ rather than $\beta$, so $(1 - \tilde{z})^2 = (\beta - 2)^2$ rather than $\beta^2$. Dividing the numerator $\beta - 2$ by $(\beta - 2)^2$ (and by $\beta - 1$ for $\tilde{p}'$) yields the true values
  $$p'(\beta - 1) = (\beta - 2)^{-1}, \qquad \tilde{p}'(\beta - 1) = \big((\beta - 2)(\beta - 1)\big)^{-1}.$$
  Because both corrected values remain nonzero on $\beta \in (1, 2)$, simplicity of the root $\tilde{z} = \beta - 1$ and the remainder of the proof are unaffected.
- **Formal Lean counterexample and repair** ([StrongClustering.lean](Papers/arxiv_2311_12568/StrongClustering.lean)):
  - Disproof for every $\beta \in (1, 2)$: `deriv_limitP_sub_one_ne_source`, `deriv_limitTildeP_sub_one_ne_source`.
  - Concrete standing-assumption witnesses at $\beta = 3/2$: `deriv_limitP_three_halves_ne_source` ($-2 \neq -2/9$) and `deriv_limitTildeP_three_halves_ne_source` ($-4 \neq -4/9$).
  - Amended statements: `deriv_limitP_sub_one`, `deriv_limitTildeP_sub_one`, `analyticOrderNatAt_limitP_sub_one`, `analyticOrderNatAt_limitTildeP_sub_one`.

### 2. Table 1, row $k = 4$: sign discrepancy in $r_4$

- **Source location**: `Beta-matrix-sequence.tex`, Section 5, line 527, Table 1, row $k = 4$.
- **Source statement**: For $r_k = (v_{k+1})_1 / (v_k)_1$ (with $v_0 = e^{(n-1)}$ and $v_{k+1} = X_{n-1} v_k$), row $k = 4$ reports $(v_4)_1 = n^4 - n^3 - 3n^2 + 1$ and
  $$r_4 = n - \frac{n^3 + 2n + 1}{n^4 - n^3 - 3n^2 + 1}.$$
- **Note**: For $n \ge 5$, the iterates satisfy $(v_4)_1 = n^4 - n^3 - 3n^2 + 1$ and $(v_5)_1 = n^5 - n^4 - 4n^3 + 3n + 1$ (both accurately stated in rows $k = 4, 5$). Computing $n (v_4)_1 - (v_5)_1$ gives $n^3 - 2n - 1$ rather than $n^3 + 2n + 1$, so the true ratio is
  $$r_4 = \frac{(v_5)_1}{(v_4)_1} = n - \frac{n^3 - 2n - 1}{n^4 - n^3 - 3n^2 + 1}.$$
- **Formal Lean counterexample and repair** ([LimitCase.lean](Papers/arxiv_2311_12568/LimitCase.lean)):
  - Disproof for every $n \ge 5$: `powerIterRatio_four_ne_source`.
  - Concrete standing-assumption witness at $n = 5$: `powerIterRatio_four_five_ne_source` ($336/71 \neq 997/213$).
  - Amended statement: `powerIterRatio_four` (alongside `powerIterVec_four_zero`, `powerIterVec_five_zero`, `powerIterRatio_four_five_eq`).

### 3. Table 1, row $k = 5$: numerator signs and denominator polynomial in $r_5$

- **Source location**: `Beta-matrix-sequence.tex`, Section 5, line 528, Table 1, row $k = 5$.
- **Source statement**: Row $k = 5$ reports $(v_5)_1 = n^5 - n^4 - 4n^3 + 3n + 1$ and
  $$r_5 = n - \frac{n^3 + n^2 + 2n}{n^4 - 4n^2 - 4n - 1}.$$
- **Note**: For $n \ge 6$, $(v_6)_1 = n^6 - n^5 - 5n^4 + 6n^2 + 3n$, and cancelling the common factor $n + 1$ between $(v_5)_1 = (n + 1)(n^4 - 2n^3 - 2n^2 + 2n + 1)$ and $n (v_5)_1 - (v_6)_1 = (n + 1)(n^3 - n^2 - 2n)$ yields
  $$r_5 = \frac{n^6 - n^5 - 5n^4 + 6n^2 + 3n}{n^5 - n^4 - 4n^3 + 3n + 1} = n - \frac{n^3 - n^2 - 2n}{n^4 - 2n^3 - 2n^2 + 2n + 1}.$$
  Both the numerator signs and the denominator polynomial reported in Table 1 differ from the exact ratio for every $n \ge 6$.
- **Formal Lean counterexample and repair** ([LimitCase.lean](Papers/arxiv_2311_12568/LimitCase.lean)):
  - Disproof for every $n \ge 6$: `powerIterRatio_five_ne_source`.
  - Concrete standing-assumption witness at $n = 6$: `powerIterRatio_five_six_ne_source` ($666/115 \neq 6498/1127$).
  - Amended statements: `powerIterRatio_five`, `powerIterRatio_five_reduced` (alongside `powerIterVec_six_zero`, `powerIterRatio_five_six_eq`).

### 4. Singular-value outlier bound in the proof of Theorem 5.1

- **Source location**: `Beta-matrix-sequence.tex`, Section 5, line 588 (proof of the second part of Theorem 5.1).
- **Source statement**: The proof writes that $T_n(e^{\mathrm{i}\theta})$ has singular values $1$ (with multiplicity $n - 1$) and $0$ (with multiplicity $1$), and since $B_n = T_n(e^{\mathrm{i}\theta}) + (v - e_1)e^T$ is a rank-$1$ perturbation of $T_n(e^{\mathrm{i}\theta})$ for any $\beta \neq 0$, "all the singular values are equal to $1$ except for two possible outliers."
- **Note**: By singular-value interlacing for rank-$1$ perturbations, $\sigma_{i+1}(B_n) \le \sigma_i(T_n(e^{\mathrm{i}\theta}))$ and $\sigma_{i+1}(T_n(e^{\mathrm{i}\theta})) \le \sigma_i(B_n)$ (0-indexed). Because $\sigma_{n-1}(T_n(e^{\mathrm{i}\theta})) = 0$, the interlacing pinch only forces $\sigma_i(B_n) = 1$ for $1 \le i \le n - 3$, leaving up to **three** possible singular values distinct from $1$ (at indices $0$, $n - 2$, and $n - 1$). At the standing-assumption matrix $B_4(2)$ ($\beta = 2 > 1$, $n = 4$), a direct computation shows that the $1$-eigenspace of $B_4(2)^* B_4(2)$ has dimension $1$, so three of the four singular values of $B_4(2)$ differ from $1$. Because $3 = O(1) = o(n)$, both strong clustering at $1$ and Weyl singular-value distribution as $1$ still follow without change.
- **Formal Lean counterexample and repair** ([WeylDistribution.lean](Papers/arxiv_2311_12568/WeylDistribution.lean)):
  - Witness at $\beta = 2, n = 4$: `finrank_eigenspace_one_betaMatrix_two_four_le_one`, `singularValues_betaMatrix_two_four_eq_one_iff`, `card_singularValues_ne_one_betaMatrix_two_four`, `exists_eps_svOutlierCountPt_betaMatrix_two_four_eq_three`, `exists_eps_not_svOutlierCountPt_betaMatrix_two_four_le_two`.
  - Repaired interlacing and $O(1)$ outlier bound: `singularValues_succ_le_of_finrank_range_sub_le_one`, `singularValues_betaMatrix_eq_one`, `svOutlierCountPt_betaMatrix_le_three`, `isStronglySVClusteredPt_one_betaMatrix`, `isWeylSVDistributed_one_betaMatrix`.

## Source & Attribution

- **Title**: *The $\beta$ Maps: Strong Clustering and Distribution Results on the Complex Unit Circle*
- **Author(s)**: Alec J.A. Schiavoni Piazza, David Meadon, Stefano Serra-Capizzano
- **Copyright**: Copyright © 2023 Alec J.A. Schiavoni Piazza, David Meadon, Stefano Serra-Capizzano (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.12568 (`arXiv:2311.12568v2`, submitted `2023-11-21`, revised `2024-02-07`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized results are proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero additional axioms, inside `namespace Papers.arxiv_2311_12568` and exported by [Papers/arxiv_2311_12568/](Papers/arxiv_2311_12568/).

- **Formalized mathematical content**:
  - **Section 2 (Notations and Definitions)**: $L^1(-\pi, \pi)$ Fourier coefficients, Toeplitz matrices $T_n(f)$ (Definition 1), explicit eigenvalue ($0^n$) and singular-value ($1^{n-1}, 0$) spectra of $T_n(e^{\mathrm{i}\theta})$, $\beta$-matrices $B_n(\beta) = T_n(e^{\mathrm{i}\theta}) + (v - e_1)e^T$ in both complex and real forms (Definition 2, Equations (2.1)–(2.2)), strong and weak eigenvalue and singular-value clustering predicates (Definition 3), and Weyl eigenvalue and singular-value distribution predicates.
  - **Section 4 (Main Results)**: auxiliary determinant formula (Lemma 1), exact characteristic polynomial $p_n(t) = q_n(t) - r_n(t)$ for arbitrary $\beta \in \mathbb{C}$ (Lemma 2), nonvanishing of $0$ as an eigenvalue and invertibility of $B_n(\beta)$ for $\beta \neq 1$ (Observation 1), compact-uniform convergence of $p_n$ on $B(0, 1)$ (Lemma 3), reciprocal polynomial reversal $\tilde{p}_n(t) = t^n p_n(1/t)$ and compact-uniform convergence on $B(0, 1)$ (Lemma 4), Hurwitz zero-counting and simple-zero uniqueness theorems (Theorem 4.2), and the unified strong clustering theorem (Theorem 4.1) establishing strong clustering on $S^1$ for every $\beta > 1$ (zero eventual outliers for $\beta \ge 2$; two simple positive real outliers converging to $\beta - 1$ and $(\beta - 1)^{-1}$ for $\beta \in (1, 2)$).
  - **Section 5 (Conditioning, $\beta = 1$ Limit Case, and Weyl Distributions)**:
    - Unconditional proof of the Szegő–Jentzsch–Bilu / Erdős–Turán root equidistribution theorem on $S^1$ via Poisson–Herglotz–Mahler–Fourier bounds (`Equidistribution.lean`).
    - Spectral condition number lower bound $\kappa_2(B_n) \ge (1 - \beta^{-1}) n \to +\infty$ and eventual bound $\kappa_2(B_n) \ge (\max\{\beta - 1, (\beta - 1)^{-1}\})^2$ for $\beta > 1$.
    - Complete $\beta = 1$ block reduction $B_{m+1}(1)$, simplicity of the $0$ eigenvalue and characterization of its null space, explicit characteristic polynomial of the irreducible core $X_m = T_m(e^{\mathrm{i}\theta}) + e e^T$, Perron–Frobenius root $\lambda_M(n) < n$ and lower bound $n - 2/n \le \lambda_M(n)$ ($n \ge 4$), asymptotic limits $\lambda_M(n) - n \to 0$, $n(\lambda_M(n) - n) \to -1$, and $\lambda_M(n) \to +\infty$ (Equation (5.1)), convergence of power-method ratios $r_k \to \lambda_M(n)$, and exact symbolic formulas for Table 1 ($(v_k)_1$ for $1 \le k \le 6$ and $r_k$ for $1 \le k \le 5$).
    - Weyl eigenvalue distribution of $\{B_n(\beta)\}$ as $e^{\mathrm{i}\theta}$ for $|\beta| \ge 1$ and Weyl singular-value distribution as $1$ for all $\beta \in \mathbb{C}$ (via rank-$1$ singular-value interlacing giving at most $3$ outliers away from $1$) (Theorem 5.1).
    - Measure-theoretic essential range and general Weyl-to-weak-clustering bridges for Lebesgue measurable symbols (both eigenvalues and singular values) (Observation 2).
    - Non-normality of $B_n(\beta)$ (for all $n \ge 3, \beta \in \mathbb{C}$, and all $n \ge 2, \beta \ge 1$ real, with a boundary normal witness at $n = 2, \beta = e^{\mathrm{i}\pi/3}$), Schur characterization of normality via $\sigma_j(A) = |\lambda_j(A)|$, and asymptotic quasi-normality of $\{B_n(\beta)\}$ (Observation 3).
- **Empirical illustrations and qualitative remarks**:
  - Section 3 (Clustering Tools) is qualitative motivation leading to the characteristic-polynomial computation formalized in Section 4.
  - In Section 5, the high-precision plots Figures 1–3 (referencing external `BetaPlot_{1,2,3}_512.pdf` files not included in the arXiv source archive), the displayed floating-point values of $\lambda_M$ for $\beta = 4/3$ at $n = 50, 100, 200, 400$, and Table 2 are empirical numerical illustrations rather than formal theorems, and are omitted as hardcoded numerical tables. The two open directions mentioned at the end of Section 5 (general rank-$2$ perturbations $\hat{B}_n$ and full higher-order closed-form eigenvalue expansions) remain open in the paper.
- **Statement discrepancies**: Four verified discrepancies in `Beta-matrix-sequence.tex` (`arXiv:2311.12568v2`) are documented with formal counterexamples and amended statements in `## Formalization Notes`.

## Module Map

| Module | Role |
|:--- |:--- |
| [Papers/arxiv_2311_12568/](Papers/arxiv_2311_12568/) | Umbrella module re-exporting all eight submodules |
| [Defs.lean](Papers/arxiv_2311_12568/Defs.lean) | Fourier coefficients, $T_n(f)$, $B_n(\beta)$, strong/weak clustering, Weyl distribution predicates |
| [Equidistribution.lean](Papers/arxiv_2311_12568/Equidistribution.lean) | Unconditional Szegő–Jentzsch–Bilu / Erdős–Turán polynomial root equidistribution on $S^1$ |
| [Charpoly.lean](Papers/arxiv_2311_12568/Charpoly.lean) | Auxiliary determinant, $p_n(t) = q_n(t) - r_n(t)$, invertibility, growth bounds, $\tilde{p}_n(t)$ |
| [UnitDiskLimits.lean](Papers/arxiv_2311_12568/UnitDiskLimits.lean) | Compact-uniform limits of $p_n, \tilde{p}_n$ on $B(0, 1)$ and Hurwitz zero localization |
| [ConditionNumber.lean](Papers/arxiv_2311_12568/ConditionNumber.lean) | Spectral condition number $\kappa_2(B_n)$ lower bound and divergence for $\beta > 1$ |
| [LimitCase.lean](Papers/arxiv_2311_12568/LimitCase.lean) | $\beta = 1$ kernel/Perron–Frobenius analysis, $\lambda_M(n)$ asymptotics, power method, Table 1 |
| [StrongClustering.lean](Papers/arxiv_2311_12568/StrongClustering.lean) | Strong clustering on $S^1$, $\beta \ge 2$ and $\beta \in (1, 2)$ regimes, derivative formalization notes |
| [WeylDistribution.lean](Papers/arxiv_2311_12568/WeylDistribution.lean) | Weyl distributions, interlacing & $\beta=2,n=4$ counterexample, essential range, quasi-normality |

## Source-to-Lean Correspondence

| Source Location | Main Lean Declaration(s) | Module |
|:--- |:--- |:--- |
| Section 2, Definition 1 | `fourierCoeff`, `norm_fourierCoeff_le`, `toeplitzGen`, `charpoly_toeplitzGen_expPosSymbol`, `singularValues_toEuclideanLin_toeplitzGen_expPosSymbol` | [Defs.lean](Papers/arxiv_2311_12568/Defs.lean) |
| Section 2, Definition 2, Equations (2.1)–(2.2) | `stdBasisVec`, `allOnes`, `betaVec`, `betaMatrix`, `betaMatrix_apply`, `realBetaMatrix` | [Defs.lean](Papers/arxiv_2311_12568/Defs.lean) |
| Section 2, Definition 3 | `eigenOutlierCountPt`, `eigenOutlierCount`, `IsStronglyClustered`, `IsWeaklyClustered`, `svOutlierCountPt`, `svOutlierCount`, `IsStronglySVClustered`, `IsWeaklySVClustered` | [Defs.lean](Papers/arxiv_2311_12568/Defs.lean) |
| Section 4, Lemma 1 | `auxMatrix`, `auxMatrix_eq_toeplitzGen_sub`, `det_auxMatrix` | [Charpoly.lean](Papers/arxiv_2311_12568/Charpoly.lean) |
| Section 4, Lemma 2 | `qPoly`, `rPoly`, `charPolyBeta`, `charpoly_betaMatrix`, `det_scalar_sub_betaMatrix` | [Charpoly.lean](Papers/arxiv_2311_12568/Charpoly.lean) |
| Section 4, Observation 1 | `coeff_zero_charpoly_betaMatrix`, `eval_zero_charpoly_betaMatrix_ne_zero`, `isUnit_det_betaMatrix`, `invertible_betaMatrix` | [Charpoly.lean](Papers/arxiv_2311_12568/Charpoly.lean) |
| Section 4, Lemma 3 | `limitP`, `tendstoUniformlyOn_qPoly`, `tendstoUniformlyOn_rPoly`, `tendstoUniformlyOn_charPolyBeta` | [UnitDiskLimits.lean](Papers/arxiv_2311_12568/UnitDiskLimits.lean) |
| Section 4, Lemma 4 | `tildeP_eq_reverse`, `isRoot_tildeP_iff`, `limitTildeP`, `tendstoUniformlyOn_tildeR`, `tendstoUniformlyOn_tildeP` | [Charpoly.lean](Papers/arxiv_2311_12568/Charpoly.lean), [UnitDiskLimits.lean](Papers/arxiv_2311_12568/UnitDiskLimits.lean) |
| Section 4, Theorem 4.2 | `hurwitz_zero_count_and_tendsto`, `hurwitz_eventually_ne_zero_of_compact`, `hurwitz_simple_zero_eventually_unique` | [UnitDiskLimits.lean](Papers/arxiv_2311_12568/UnitDiskLimits.lean) |
| Section 4, Theorem 4.1 | `eigenOutlierCount_betaMatrix_eq_zero`, `deriv_limitP_sub_one`, `deriv_limitTildeP_sub_one`, `exists_two_real_pos_outliers_betaMatrix`, `eigenOutlierCount_betaMatrix_le_two`, `isStronglyClustered_betaMatrix`, `thm_strong_cluster` | [StrongClustering.lean](Papers/arxiv_2311_12568/StrongClustering.lean) |
| Section 5, lines 545–549 | `spectralCond`, `le_spectralCond_betaMatrix`, `tendsto_spectralCond_betaMatrix`, `eventually_max_sq_le_spectralCond_betaMatrix` | [ConditionNumber.lean](Papers/arxiv_2311_12568/ConditionNumber.lean) |
| Section 5, Equation (5.1) and Table 1 | `limitCoreMatrix`, `charpoly_betaMatrix_one`, `mulVec_betaMatrix_one_eq_zero_iff`, `perronEigvalLimit`, `perronEigvalLimit_lt`, `sub_two_div_le_perronEigvalLimit`, `tendsto_perronEigvalLimit_sub_atTop`, `tendsto_mul_perronEigvalLimit_sub_atTop`, `tendsto_powerIterRatio`, `powerIterVec_one_zero`–`powerIterRatio_five_reduced` | [LimitCase.lean](Papers/arxiv_2311_12568/LimitCase.lean) |
| Section 5, Theorem 5.1 | `tendsto_roots_sum_div_of_erdosTuranRatio`, `isWeylEigenDistributed_betaMatrix`, `singularValues_succ_le_of_finrank_range_sub_le_one`, `svOutlierCountPt_betaMatrix_le_three`, `isStronglySVClusteredPt_one_betaMatrix`, `isWeylSVDistributed_one_betaMatrix` | [Equidistribution.lean](Papers/arxiv_2311_12568/Equidistribution.lean), [WeylDistribution.lean](Papers/arxiv_2311_12568/WeylDistribution.lean) |
| Section 5, Observation 2 | `essentialRangeOnIcc`, `essentialRangeRealOnIcc`, `essentialRangeOnIcc_expPosSymbol_eq`, `isWeaklyClustered_essentialRangeOnIcc_of_isWeylEigenDistributed`, `isWeaklySVClustered_essentialRangeRealOnIcc_of_isWeylSVDistributed`, `isWeaklyClustered_betaMatrix_of_isWeylEigenDistributed`, `isWeaklySVClusteredPt_one_betaMatrix_of_isWeylSVDistributed` | [WeylDistribution.lean](Papers/arxiv_2311_12568/WeylDistribution.lean) |
| Section 5, Observation 3 | `not_isStarNormal_betaMatrix_of_three_le`, `not_isStarNormal_betaMatrix_of_one_le_real`, `isStarNormal_iff_singularValues_eq_eigenModuli`, `tendsto_eigenModuli_weyl_one`, `tendsto_singularValues_sub_eigenModuli_zero` | [WeylDistribution.lean](Papers/arxiv_2311_12568/WeylDistribution.lean) |
