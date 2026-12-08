# Uniform Accuracy of IMEX-BDF Schemes for Linear Hyperbolic Relaxation Systems (`arXiv:2310.05342v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Uniform accuracy of implicit-explicit backward differentiation formulas (IMEX-BDF) for linear hyperbolic relaxation systems* by Zhiting Ma, Juntao Huang, and Wen-An Yong (`arXiv:2310.05342v1`, published in *Mathematics of Computation*, DOI `10.1090/mcom/4111`), verified unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms and zero `sorry`s.

## Formalization Notes

All references below refer to the compiled source `main.tex` (`arXiv:2310.05342v1`, *Mathematics of Computation*, DOI `10.1090/mcom/4111`).

### 1. Un-squared stiff initial norm in Theorem `thm:uniform-accuracy` (`main.tex` line 887)

- **Compiled statement (`main.tex` lines 886–888)**: The definition of $e_{\mathrm{init}}$ is printed as
  $$e_{\mathrm{init}} := \sum_{i=0}^{q-1}\left( \|V(\cdot, t_i) - V_N^i\|^2 + \left(1 + \frac{\Delta t}{\varepsilon}\right)\|W(\cdot, t_i) - W_N^i\| \right),$$
  omitting the exponent $2$ on $\|W(\cdot, t_i) - W_N^i\|$.
- **Proof comparison (`main.tex` line 958)**: In the proof of Theorem `thm:uniform-accuracy`, the initial multistep energy bound writes
  $$E^0 \le C \sum_{i=0}^{q-1}\left( \|\delta V^i\|^2 + \left(1 + \frac{\Delta t}{\varepsilon}\right)\|\delta W^i\|^2 \right) = C e_{\mathrm{init}},$$
  matching the squared stiff norm $\frac{\Delta t}{\varepsilon}\|W_N^i\|^2$ appearing in Theorem `thm:stability-const` (`main.tex` line 512).
- **Counterexample**: `Papers.arxiv_2310_05342.imexBdf_uniform_accuracy_unsquared_counterexample` (`Papers/arxiv_2310_05342/UniformAccuracy.lean`) constructs an explicit counterexample on the $6 \times 6$ linearized Grad moment system ($M = 5$, stiff rank $r = 3$, $\varepsilon = 1$, $T_0 = 0$, $T = 1$, $N = 1$, $\Delta t = 1/2$, $U \equiv 0$, $U_N^0(x) = (0, M e_0)^T$ for $M = 2C + 2$) satisfying every hypothesis of Theorem `thm:uniform-accuracy` while violating the un-squared inequality $\|U(0) - U_N^0\|^2 \le C((\Delta t)^{2q} + e_{\mathrm{init}}^{\text{un-sq}})$ for every $C > 0$ and every $1 \le q \le 4$.
- **Amended formalization**: `Papers.arxiv_2310_05342.imexBdfInitError` and `Papers.arxiv_2310_05342.imexBdf_uniform_accuracy` include the exponent $2$ on $\|W(\cdot, t_i) - W_N^i\|^2$.

### 2. Omitted Fourier-Galerkin initialization hypothesis in the final Corollary (`main.tex` lines 969–981)

- **Compiled statement (`main.tex` lines 969–981)**: The corollary following Theorem `thm:uniform-accuracy` states that under the conditions of Theorem `thm:uniform-accuracy` and $\|U(\cdot, T_0)\|_{H^{2q+1}} + \|\partial_t U(\cdot, T_0)\|_{H^{2q}} \le C$, one obtains
  $$\|U(\cdot, t_n) - U_N^n\|^2 \le C\left((\Delta t)^{2q} + \frac{1}{N^{4q}}\right),$$
  without stating how the starting numerical levels $U_N^i$ ($0 \le i < q$) relate to $U$.
- **Proof comparison (`main.tex` lines 983–989)**: The proof applies the spectral projection bound $\|U(\cdot, t_i) - U_N^i\|^2 \le N^{-(4q+2)} \|U(\cdot, t_i)\|_{H^{2q+1}}^2$, which assumes the Fourier-Galerkin projection initialization $U_N^i = \mathcal{P}_N U(\cdot, t_i)$ for $0 \le i < q$.
- **Counterexample**: `Papers.arxiv_2310_05342.imexBdf_corollary_without_fourier_init_counterexample` (`Papers/arxiv_2310_05342/UniformAccuracyCorollary.lean`) shows on the $6 \times 6$ linearized Grad moment system ($M = 5$, $\varepsilon = 1$, $T_0 = 0$, $T = 1$) that the nontrivial exact solution $U$ starting from `gradM5Init` satisfies both the admissible-initial-data condition and the $H^{2q+1} + H^{2q}$ regularity hypothesis, while the identically zero IMEX-BDF trajectory $U_N \equiv 0$ satisfies the scheme for all $N \ge 1$ and $\Delta t = 1 / N^2$, yet fails $\|U(0) - U_N^0\|^2 \le C((\Delta t)^{2q} + N^{-4q})$ for every $C > 0$ and every $1 \le q \le 4$.
- **Amended formalization**: `Papers.arxiv_2310_05342.imexBdf_uniform_accuracy_corollary` explicitly includes `∀ i : Fin q, U_N i.1 = fourierProj N (U (T₀ + (i.1 : ℝ) * dt))`, and `Papers.arxiv_2310_05342.imexBdfFourierInitTrajectory_uniform_accuracy` instantiates it on the canonical Fourier-initialized trajectory.

## Source & Attribution

- **Title**: *Uniform accuracy of implicit-explicit backward differentiation formulas (IMEX-BDF) for linear hyperbolic relaxation systems*
- **Author(s)**: Zhiting Ma, Juntao Huang, Wen-An Yong
- **Copyright**: Copyright © 2025 Zhiting Ma, Juntao Huang, Wen-An Yong (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.05342 (`arXiv:2310.05342v1`); DOI: https://doi.org/10.1090/mcom/4111; Mathematics of Computation
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled mathematical definition, lemma, theorem, corollary, and physical model verification in `main.tex` is formalized in Lean 4 under standard Lean axioms:

- **Section 2 (Structural Stability & IMEX-BDF Multipliers)**: Yong's structural stability condition, invariance under similarity $\tilde{U} = P U$, elementary proof that $(P^{-1})^T A_0 P^{-1}$ is block-diagonal with SPD blocks, equivalence with canonical relaxation systems, stiff damping inequality with $\delta_0 > 0$, implicit step invertibility, IMEX-BDF ($1 \le q \le 4$) coefficients and Taylor truncation defect bounds, and scalar/weighted-vector multiplier identities (Lemmas 2.1–2.2).
- **Section 3 (Uniform Stability, Regularity, and Accuracy)**: $2\pi$-periodic smooth Sobolev $H^s$ norms, Bernstein's spectral inverse inequality and Fourier-Galerkin projection estimates, well-posedness and uniform-in-$\varepsilon$ energy stability under $\Delta t \le c_{\mathrm{CFL}} / N^2$ (Theorem 3.1, plus inhomogeneous residue stability), exact solution existence on $P_N$ and uniform-in-$\varepsilon$ $H^s$, mixed derivative, and $O(\varepsilon)$ stiff regularity (Theorem 3.2), uniform $O(\Delta t^{q+1})$ truncation error (Lemma 3.1), uniform $q$-th order global $L^2$ error estimate (Theorem 3.3), and the full space-time $O(\Delta t^{2q} + N^{-4q})$ spectral corollary.
- **Section 4 (Linearized Physical Models)**: Linearized Aw–Rascle–Zhang traffic model, linearized Broadwell discrete-velocity model, and linearized 1D Grad moment system ($M \ge 3$ and $M = 5$), including structural stability witnesses, canonical transformations, periodic initial profiles, and end-to-end joint accuracy theorems on the Grad ($M = 5$) and transformed Broadwell models.

**Boundary notes**:
- Two minor statement discrepancies in `main.tex` (a missing exponent $2$ in the display formula for $e_{\mathrm{init}}$ in Theorem 3.3 and an omitted Fourier-Galerkin initialization hypothesis $U_N^i = \mathcal{P}_N U(\cdot, t_i)$ in the final corollary) are documented with compiling Grad-system counterexamples and amended statements in `## Formalization Notes`.
- Floating-point numerical error tables (`Table 4.1`, `Table 4.2`, `Table 4.3` computed using IMEX-RK starting values and numerical reference solvers) and `%`-commented draft material in `main.tex` (variable-coefficient draft and figures) are empirical experiments or uncompiled comments outside the theorem scope.

## Module Map

Root import: `Papers.arxiv_2310_05342` (`Papers/arxiv_2310_05342/`), exporting:

| Module | Contents |
|:--- |:--- |
| `Papers.arxiv_2310_05342.Defs` | Conservative/stiff block partition, `IsStructurallyStableWith`, `IsCanonicalRelaxation`, and `dampingConst` |
| `Papers.arxiv_2310_05342.StructuralStability` | Similarity invariance, block-diagonal symmetrizer theorem, stiff damping inequality, invertibility of $I_n - \sigma Q$ |
| `Papers.arxiv_2310_05342.Multipliers` | IMEX-BDF ($1 \le q \le 4$) coefficients, Taylor defect bounds, scalar and $H$-weighted multiplier identities (Lemmas 2.1–2.2) |
| `Papers.arxiv_2310_05342.PeriodicSpectral` | Smooth $2\pi$-periodic $L^2$ and $H^s$ norms, symmetric matrix IBP, 1D Sobolev embedding, Fourier projection $\mathcal{P}_N$, Bernstein inequality |
| `Papers.arxiv_2310_05342.Stability` | Fully discretized scheme well-posedness, first-order stability, inhomogeneous residue stability, uniform stability (Theorem 3.1) |
| `Papers.arxiv_2310_05342.Regularity` | Smooth periodic PDE solution API, existence on $P_N$, uniform $H^s$, mixed derivative, and stiff component regularity (Theorem 3.2) |
| `Papers.arxiv_2310_05342.Applications` | Linearized ARZ, Broadwell, and Grad moment ($M \ge 3$, $M = 5$) matrices, structural stability proofs, and initial data |
| `Papers.arxiv_2310_05342.UniformAccuracy` | Type 1/Type 2 initial data, truncation error (Lemma 3.1), uniform $q$-th order $L^2$ accuracy (Theorem 3.3), and un-squared $e_{\mathrm{init}}$ counterexample |
| `Papers.arxiv_2310_05342.UniformAccuracyCorollary` | Full space-time $O(\Delta t^{2q} + N^{-4q})$ corollary, `imexBdfFourierInitTrajectory`, missing-initialization counterexample, and Grad/Broadwell end-to-end theorems |
