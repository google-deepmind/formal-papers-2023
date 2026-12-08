# Finite Time Stability of Tempered Fractional Systems with Time Delays

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Finite time stability of tempered fractional systems with time delays* (`arXiv:2311.06608`) by Hanaa Zitane and Delfim F. M. Torres. All definitions, lemmas, propositions, theorems, corollaries, examples, and counterexamples are proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All references below are to the compiled source `Zitane_Torres-rv3.tex` (`arXiv:2311.06608`, *Chaos, Solitons & Fractals* 177 (2023), Art. 114265).

### 1. Exponent Domain in the Discrete Power-Sum Inequality (Section 2, Lemma 3)

- **Source location**: Section 2, Lemma 3.
- **Note**: For nonnegative real numbers $m_1, \ldots, m_n$, Lemma 3 states
  $$\left(\sum_{k=1}^n m_k\right)^p \le n^{p-1} \sum_{k=1}^n m_k^p \quad \text{for } p \ge 0.$$
  On $0 \le p < 1$, the function $x \mapsto x^p$ is concave on $[0, \infty)$, so the inequality reverses whenever the summands are not all equal.
- **Lean counterexample**: `Papers.arxiv_2311_06608.exists_not_rpow_sum_le_nat_rpow_mul_sum_rpow_of_nonneg` (`Preliminaries.lean`) exhibits $n = 2$, $m = (9, 1)$, and $p = 1/2$, where $2^{-1/2}(9^{1/2} + 1^{1/2}) = \sqrt{8} < \sqrt{10} = (9 + 1)^{1/2}$.
- **Formalized statement**: `Papers.arxiv_2311_06608.rpow_sum_le_nat_rpow_mul_sum_rpow` (`Preliminaries.lean`) proves the inequality under the sharp hypothesis $p \ge 1$, which is satisfied in Section 3.1 where $p = q = 1 + 1/\alpha > 2$.

### 2. Vector Maximum Norm vs. Matrix Largest Singular Values (Sections 3–4, Theorems 1–2 & Corollaries 1–2)

- **Source location**: Section 3, Section 3.1 (Theorem 1 and Corollary 1), Section 3.2 (Theorem 2 and Corollary 2), and Section 4 (Example 1).
- **Note**: Section 3 defines $\|\cdot\|$ on $\mathbb{R}^n$ to be the coordinate maximum ($\ell^\infty$) norm, while defining $\lambda_{\max}(A)$ and $\lambda_{\max}(B)$ as the largest singular values of $A$ and $B$ and bounding $\|A y(s)\| \le \lambda_{\max}(A)\|y(s)\|$ and $\|B y(s - \tau)\| \le \lambda_{\max}(B)\|y(s - \tau)\|$. Because the largest singular value $\sigma_0(M)$ equals the Euclidean ($\ell^2$) operator norm (`norm_euclideanMatrixCLM_eq_singularValues_zero`) whereas the induced maximum-norm ($\ell^\infty$) operator norm is the maximum absolute row sum (`norm_maxNormMatrixCLM_eq_ciSup_row_sum`, as noted in Remark 6), $\sigma_0(B)$ can underestimate $\|B\|_\infty$ by a factor of $\sqrt{n}$.
- **Lean counterexamples**:
  - `Papers.arxiv_2311_06608.exists_maxNorm_mulVec_gt_singularValues_zero_mul_norm` (`Preliminaries.lean`): for Example 1's matrix $B = \begin{pmatrix} 3 & -4 \\ 0 & 0 \end{pmatrix}$ and $y = (1, -1)^\top$, $\sigma_0(B) = 5$ and $\|y\|_\infty = 1$, whereas $\|B y\|_\infty = 7 > 5$.
  - `Papers.arxiv_2311_06608.exists_not_isFiniteTimeStable_homogeneous_maxNorm_singularValues_delayDep` and `exists_not_isFiniteTimeStable_maxNorm_singularValues_delayDep` (`DelayDependent.lean`): explicit $n = 900$ systems satisfying all standing hypotheses of Section 3 and the delay-dependent envelope condition with $\sigma_0(A), \sigma_0(B)$ on $[0, T]$, yet failing finite-time stability in the maximum norm.
  - `Papers.arxiv_2311_06608.exists_not_isFiniteTimeStable_homogeneous_maxNorm_singularValues_delayIndep` and `exists_not_isFiniteTimeStable_maxNorm_singularValues_delayIndep` (`DelayIndependent.lean`): explicit $n = 100$ systems satisfying all standing hypotheses of Section 3 and the delay-independent envelope condition with $\sigma_0(A), \sigma_0(B)$ on $[0, T]$, yet failing finite-time stability in the maximum norm.
- **Amended statements**: Theorems 1–2 and Corollaries 1–2 are proved on arbitrary real normed spaces in terms of induced operator norms (`isFiniteTimeStable_of_delayDepBound_le`, `isFiniteTimeStable_of_delayIndepBound_le`) and specialized both to `EuclideanSpace ℝ (Fin n)` with largest singular values (`isFiniteTimeStable_euclidean_of_delayDepBound_le`, `isFiniteTimeStable_euclidean_of_delayIndepBound_le`) and to `Fin n → ℝ` with induced maximum-norm operator norms and row-sum bounds (`isFiniteTimeStable_maxNorm_of_delayDepBound_le`, `isFiniteTimeStable_maxNorm_of_row_sum_delayDepBound_le`, `isFiniteTimeStable_maxNorm_of_delayIndepBound_le`, `isFiniteTimeStable_maxNorm_of_row_sum_delayIndepBound_le`).

### 3. Trajectory Regularity in the Volterra Equivalence (Section 2, Definition 2 & Section 3, Lemma 4)

- **Source location**: Section 2, Definition 2 and Section 3, Lemma 4.
- **Note**: Definition 2 defines ${}^T D_a^{\alpha, \rho} v$ for $v \in C^1([a, b], \mathbb{R})$, whereas Lemma 4 states that $y : [-\tau, T] \to \mathbb{R}^n$ solves Eq. (2) if and only if it satisfies the Volterra integral equation Eq. (6). Even for smooth constant initial histories, a mild Volterra solution can exhibit a $t^\alpha$ cusp at $t = 0$ and fail to lie in $C^1([0, T])$.
- **Lean counterexample**: `Papers.arxiv_2311_06608.exists_mildSolution_not_contDiffOn_and_temperedCaputoDeriv_zero_ne` (`Existence.lean`) constructs the scalar homogeneous system with $\alpha = \rho = 1/2$, $\tau = T = 1$, $A = 0$, $B = I$, and constant initial history $\omega \equiv 1$, whose unique mild solution $y(t) = \mathrm{e}^{-t/2}(1 + t^{1/2}/\Gamma(3/2))$ on $[0, 1]$ is not $C^1$ on $[0, 1]$ and fails the pointwise Caputo equation at $t = 0$.
- **Amended statements**: `Papers.arxiv_2311_06608.isCaputoSolution_iff_isMildSolution` (`Existence.lean`) establishes the exact equivalence between continuous mild Volterra solutions and Caputo–Dzhrbashyan tempered fractional solutions on $(0, T)$, while `IsClassicalSolution.isCaputoSolution` and `IsClassicalSolution.isMildSolution` show that every $C^1([0, T])$ classical solution satisfies both.

### 4. Numerical Evaluation in Example 1 (Section 4, Example 1)

- **Source location**: Section 4, Example 1.
- **Note**: For $\alpha = 0.3$, $\tau = 0.2$, $\lambda_{\max}(A) = 2$, $\lambda_{\max}(B) = 5$, and $L_f = 3$, one has $g = 1.3$, $q = 13/3$, and $V = (\Gamma(0.09)/1.3^{0.09})^{1/1.3} \approx 6.0439$, so Eq. (9) and Eq. (10) evaluate to $\varPsi \approx 3.7007 \times 10^6$ and $\varPhi \approx 8.9872 \times 10^5$ rather than $\varPsi = 0.4945$ and $\varPhi = 0.1201$, and $C_1(3) > 60 = \varepsilon / \xi$.
- **Lean verification**: `Papers.arxiv_2311_06608.example1_not_delayDepBound_le` (`Examples.lean`) proves $60 < C_1(3)$, while `example1_zeroHistory_norm_lt_euclidean` and `example1_zeroHistory_norm_lt_maxNorm` show that for the prescribed zero initial history $\omega \equiv 0$ in Eq. (25), the unique mild solution is $y \equiv 0$, which satisfies $\|y(t)\| < 0.6$ on $[0, 3]$.

### 5. Minor Typographical Notes

- **Section 3, Lemma 4, Eq. (6)**: The integrand inside ${}^T I_0^{\alpha, \rho}$ writes $t$ in place of the dummy integration variable $s$ (matching the explicit integral expansions in the proofs of Theorems 1 and 2).
- **Section 3.1, Theorem 1 & Corollary 1**: In the proof of Theorem 1, $3^{1/\alpha}\mathrm{e}^{-qs}$ outside the integral stands for $3^{1/\alpha}\mathrm{e}^{-qt}$ (as in Eq. (15)); in Corollary 1, the display for $\varPsi$ omits the opening parenthesis before $\lambda_{\max}(A)^q$ and prints exponent $1/J$ in place of $1/g$.
- **Section 3.2, Theorem 2**: In the proof of Theorem 2, the integral representation writes $A(s) y(s) + B(s) y(s - \tau)$ for the constant matrices $A, B$, and Eq. (18) omits an opening parenthesis before $\lambda_{\max}(B) + L_f$.
- **Section 4, Examples 1–2**: Eq. (25) prints $e^{-0.8}t$ for $e^{-0.8 t}$; Example 2 prints $2n$ in place of $2m$ in the second expression for $\Gamma(m + 1/2)$, and displays decimal approximations for $\varPsi, \varPhi, C_1(t)$ differing from the exact values ($\varPsi \approx 0.2320$, $\varPhi \approx 0.00573$, $C_1(4) \approx 64.50$), though $C_1(t) > 10$ on $[3.5, 4]$ holds for both (`example2_not_delayDepBound_le`).

## Source & Attribution

- **Title**: *Finite time stability of tempered fractional systems with time delays*
- **Author(s)**: Hanaa Zitane, Delfim F. M. Torres
- **Copyright**: Copyright © 2023 Hanaa Zitane, Delfim F. M. Torres (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.06608 (`arXiv:2311.06608v1`); DOI: https://doi.org/10.1016/j.chaos.2023.114265; Chaos Solitons Fractals 177 (2023), Art. 114265, 10 pp
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all mathematical content of `Zitane_Torres-rv3.tex` (`arXiv:2311.06608`):

- **Tempered fractional calculus & Grönwall bounds (`PaperLib.Analysis.FractionalCalculus.Tempered` and `Preliminaries.lean`)**: Banach-space left-sided tempered Riemann–Liouville fractional integrals ${}^T I_{a^+}^{\alpha, \rho}$, first-order tempered differential operators $D^{1, \rho}$, Caputo and Caputo–Dzhrbashyan tempered fractional derivatives, exponential gauge conjugation, Volterra right-inversion, tempered fractional Grönwall resolvent and Mittag–Leffler bounds (Section 2, Definitions 1–2, Remarks 1–2, Lemma 1), Hölder's inequality (Lemma 2), sharp discrete power-sum Jensen inequality for $p \ge 1$ (Lemma 3), and Euclidean singular-value vs. maximum-norm operator-norm characterizations.
- **Delayed tempered fractional systems & well-posedness (`Existence.lean`)**: Nonlinear nonhomogeneous and linear homogeneous tempered fractional delay differential equations, finite-time stability with respect to $(\xi, \varepsilon, [0, T])$ (Section 3, Definition 3, Remarks 3–4), equivalence between Caputo–Dzhrbashyan and Volterra mild solutions, and global existence and uniqueness of mild solutions via a contracting Picard–Mittag-Leffler iterate (Lemma 4).
- **Delay-dependent finite-time stability criterion (`DelayDependent.lean`)**: Section 3.1 (Theorem 1, Remark 5, Corollary 1) established on arbitrary real normed spaces and specialized to `EuclideanSpace ℝ (Fin n)` with largest singular values and `Fin n → ℝ` with induced maximum-norm operator norms and row-sum bounds, alongside explicit finite-dimensional counterexamples when unscaled singular values are used in the maximum norm.
- **Delay-independent finite-time stability criteria (`DelayIndependent.lean`)**: Section 3.2 (Theorem 2, Remark 6, Corollary 2, and Remark 7 at $\rho = 0$) proved via the running-supremum Bellman–Gronwall argument and the tempered fractional Grönwall inequality, together with Euclidean and maximum-norm specializations and counterexamples for unscaled singular values in the maximum norm.
- **Illustrative examples (`Examples.lean`)**: Section 4 (Examples 1 and 2) and the half-integer Euler Gamma identity.

## Module Structure

| Paper Section | Lean Module | Main Declarations |
|:--- |:--- |:--- |
| Section 2 (Definitions 1–2, Remarks 1–2, Lemmas 1–3) | `PaperLib.Analysis.FractionalCalculus.Tempered`, `Papers/arxiv_2311_06608/Preliminaries.lean` | `MeasureTheory.temperedRLIntegral`, `MeasureTheory.temperedCaputoDeriv`, `MeasureTheory.tempered_fractional_gronwall_mittagLeffler_Icc`, `tempered_gronwall_mittagLeffler_of_continuousOn`, `setIntegral_Ioo_mul_le_rpow_mul_rpow`, `rpow_sum_le_nat_rpow_mul_sum_rpow`, `norm_euclideanMatrixCLM_eq_singularValues_zero`, `norm_maxNormMatrixCLM_eq_ciSup_row_sum` |
| Section 3 (Definition 3, Remarks 3–4, Lemma 4) | `Papers/arxiv_2311_06608/Existence.lean` | `IsMildSolution`, `IsCaputoSolution`, `IsClassicalSolution`, `isCaputoSolution_iff_isMildSolution`, `isMildSolution_eqOn_Icc`, `exists_isMildSolution`, `existsUnique_continuousMap_isMildSolution`, `IsFiniteTimeStable` |
| Section 3.1 (Theorem 1, Remark 5, Corollary 1) | `Papers/arxiv_2311_06608/DelayDependent.lean` | `delayDepBound`, `isFiniteTimeStable_of_delayDepBound_le`, `isFiniteTimeStable_euclidean_of_delayDepBound_le`, `isFiniteTimeStable_maxNorm_of_delayDepBound_le`, `isFiniteTimeStable_homogeneous_of_delayDepBound_le` |
| Section 3.2 (Theorem 2, Remarks 6–7, Corollary 2) | `Papers/arxiv_2311_06608/DelayIndependent.lean` | `delayIndepBound`, `isFiniteTimeStable_of_delayIndepBound_le`, `isFiniteTimeStable_euclidean_of_delayIndepBound_le`, `isFiniteTimeStable_maxNorm_of_delayIndepBound_le`, `isFiniteTimeStable_homogeneous_of_delayIndepBound_le`, `isFiniteTimeStable_caputo_homogeneous_of_delayIndepBound_le` |
| Section 4 (Examples 1–2) | `Papers/arxiv_2311_06608/Examples.lean` | `gamma_nat_add_half`, `example1_not_delayIndepBound_le`, `example1_not_delayDepBound_le`, `example1_zeroHistory_norm_lt_euclidean`, `example2_delayIndepBound_le`, `example2_isFiniteTimeStable_euclidean`, `example2_isFiniteTimeStable_maxNorm`, `example2_not_delayDepBound_le` |
| Umbrella | `Papers/arxiv_2311_06608/` | Re-exports all modules in `Papers.arxiv_2311_06608` |
