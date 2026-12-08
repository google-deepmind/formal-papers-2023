# EDMD for Expanding Circle Maps and Their Complex Perturbations (`arXiv:2308.01467`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The following four statement discrepancies in the compiled TeX source (`mistwon_final.tex`, `arXiv:2308.01467`) are documented with compiling counterexamples in [`Errata.lean`](Papers/arxiv_2308_01467/Errata.lean) and sharp amended statements in the corresponding modules. (In addition, in Theorem 2.11, the printed eigenvalue rate $(r_1/r_2)^{n/(2p)}$ at line 875 and eigenvector rate $(r_1/r_2)^{n/2}$ at line 881 are typographical inversions of the decaying bases $(r_2/r_1)^{n/(2p)}$ and $(r_2/r_1)^{n/2}$; since $0 < r_2/r_1 < 1 < r_1/r_2$, the sharp bounds $(r_2/r_1)^{n/(2p)}$ and $(r_2/r_1)^{n/2}$ proved in [`SpectralConvergence.lean`](Papers/arxiv_2308_01467/SpectralConvergence.lean) are stronger than and imply the printed bounds.)

### 1. Missing $\sqrt{2}$ Factor in the Quadrature Error Estimate (Lemma 2.8, line 704; Lemma 2.9, line 785)

- **Source statement (`mistwon_final.tex`, lines 698–742 and 783–786)**: Lemma 2.8 states that for $\rho \in (0, 1)$, $m \in \mathbb{N}$, and $f \in H^2(A_\rho)$,
  $$|L(f) - L_m(f)| \le \frac{\|f\|_{H^2(A_\rho)}}{\sqrt{1 - \rho^2}} \rho^m.$$
  In the proof (line 738), the two-sided sum over $k \in \mathbb{Z} \setminus \{0\}$ gives
  $$\sum_{k \in \mathbb{Z} \setminus \{0\}} \frac{1}{\rho^{2km} + \rho^{-2km}} = 2 \sum_{k=1}^{\infty} \frac{1}{\rho^{2km} + \rho^{-2km}} < 2 \sum_{k=1}^{\infty} \rho^{2km} = \frac{2 \rho^{2m}}{1 - \rho^{2m}} \le \frac{2 \rho^{2m}}{1 - \rho^2},$$
  omitting the factor of $2$ inside the square root (i.e. a factor of $\sqrt{2}$ in the bound). Propagating this factor into Lemma 2.9 (line 785) replaces the constant $4$ inside the square root of $K_2$ by $8$.
- **Counterexample (`Errata.lean`)**: `quadrature_counterexample_missing_sqrt2` (and `quadrature_counterexample_missing_sqrt2_one` at $m = 1$) proves that at $\rho = 1/2$, $\alpha = 0$, and every $m \ge 1$, the symmetric Laurent test function $f(z) = z^m + z^{-m} \in H^2(A_{1/2})$ satisfies
  $$\frac{\|f\|_{H^2(A_{1/2})}}{\sqrt{1 - (1/2)^2}} (1/2)^m < |L(f) - L_m(f)| = 2.$$
- **Amended formalization (`QuadratureAndMain.lean`)**: `norm_unitCircleMean_sub_quadratureMean_le_sharp` proves the sharp bound $\sqrt{2 / (1 - \rho^{2m})} \|f\|_{H^2(A_\rho)} \rho^m$, `norm_unitCircleMean_sub_quadratureMean_le` deduces $\sqrt{2 / (1 - \rho^2)} \|f\|_{H^2(A_\rho)} \rho^m$, and `quadratureBoundConst` uses the corrected factor $8$ in Lemma 2.9.

### 2. Omitted Interior Nonvanishing on $A_{r_1}$ (Definition 2.2, lines 467–482; Lemma 2.4, Corollary 2.5, Lemma 2.9)

- **Source statement (`mistwon_final.tex`, lines 467–482, 544–608, 755–792)**: Definition 2.2 of holomorphic $(r_2, r_3)$-expansivity on $A_{r_1}$ imposes modulus bounds on $\tau$ only on the boundary circles $|z| = r_1$ and $|z| = r_1^{-1}$. Without requiring $\tau(z) \ne 0$ for all $z \in A_{r_1}$, negative powers $\tau(z)^k$ ($k < 0$) can have poles inside $A_{r_1}$, breaking the contour shift from $\mathbb{T}$ to $|z| = r_1$ or $|z| = r_1^{-1}$ in Lemma 2.4 (line 563) and the membership $f_{\tau; k, l} \in H^2(A_{r_1})$ in Lemma 2.9 (line 774).
- **Counterexamples (`Errata.lean`)**:
  - `nonvanishing_counterexample_map_expansive`, `nonvanishing_counterexample_lem_me`, and `nonvanishing_counterexample_cor_HS` show that $\tau(z) = z^3 (z - 99/100)(z - 101/100)$ is holomorphically $(3/10, 1/100)$-expansive on $A_{1/2}$ and nonvanishing on $\mathbb{T}$, yet at $r = 9/20$ the $(k = -1, l = 0)$ matrix entry $|(C_\tau e_{-1}^c, e_0^c)_{H^2(A_r^c)}| = \frac{1000}{9} (100/101)^4$ exceeds both the matrix-entry bound of Lemma 2.4 and the Hilbert--Schmidt bound of Corollary 2.5.
  - `nonvanishing_counterexample_lem5` and `not_exists_hardy_eq_testFn_circleZero` show that $\tau_2(z) = z^3 (z - 1)$ is holomorphically $(1/4, 1/25)$-expansive on $A_{1/2}$ with a pole of $f_{\tau_2; -1, 0}$ at $z = 1 \in A_{1/2} \cap \mathbb{T}$, so $f_{\tau_2; -1, 0}$ admits no representative in $H^2(A_{1/2})$.
- **Amended formalization (`ExpansiveMaps.lean`, `KoopmanOperator.lean`, `QuadratureAndMain.lean`)**: `IsNonvanishingHolomorphicallyExpansive` adjoins $\forall z \in A_{r_1}, \tau(z) \ne 0$, which is automatically satisfied by every analytic expanding circle map (`exists_radii_of_isExpandingCircleMap`).

### 3. Omitted Boundary Nonvanishing in Remark 2.3(1) (lines 495–501)

- **Source statement (`mistwon_final.tex`, lines 495–501)**: Remark 2.3(1) states that for $\tau$ holomorphic on $\overline{A_{r_1}}$, the inequalities $\sup_{|z| = r_1} |\tau(z)| < r_1$ and $r_1^{-1} < \inf_{|z| = r_1^{-1}} |\tau(z)|$ (or the orientation-reversing counterpart) suffice for holomorphic expansivity on $A_{r_1}$. However, if $\tau$ has a zero on $|z| = r_1$ (or $|z| = r_1^{-1}$), then $\inf_{|z| = r_1} |\tau(z)| = 0$, so no radius $r_3 > 0$ can satisfy $r_3 < |\tau(z)|$ on that boundary circle.
- **Counterexample (`Errata.lean`)**: `remark_sufficient_criterion_counterexample` shows that the entire polynomial $\tau_3(z) = z^3 (z - 1/2)$ satisfies $\sup_{|z| = 1/2} |\tau_3(z)| = 1/8 < 1/2$ and $2 < \inf_{|z| = 2} |\tau_3(z)| = 12$, yet $\tau_3(1/2) = 0$ precludes holomorphic $(r_2, r_3)$-expansivity on $A_{1/2}$ for all $r_2, r_3$.
- **Amended formalization (`ExpansiveMaps.lean`)**: `isHolomorphicallyExpansive_of_sup_inf` adds the explicit boundary nonvanishing hypotheses on $|z| = r_1$ and $|z| = r_1^{-1}$ (equivalently $0 < \inf_{|z| = r_1} |\tau(z)|$ and $0 < \inf_{|z| = r_1^{-1}} |\tau(z)|$).

### 4. Spectral Equality Between $M_{\tau; m, n}$ and $C_{\tau; m, n}$ (Theorem 2.11 proof, line 888)

- **Source statement (`mistwon_final.tex`, line 888)**: The proof of Theorem 2.11 writes $\operatorname{spec}(M_{\tau; m, n}) = \operatorname{spec}(C_{\tau; m, n})$ before citing standard operator perturbation results. Because $C_{\tau; m, n}$ is a finite-rank operator acting on the infinite-dimensional Hilbert space $H^2(A_r^c)$, $0$ always lies in $\operatorname{spec}(C_{\tau; m, n})$, whereas $0$ need not belong to the spectrum of the $(2n-1) \times (2n-1)$ matrix $M_{\tau; m, n}$. (Line 750 correctly notes that they share the same *non-zero* eigenvalues counting algebraic multiplicities.)
- **Counterexample (`Errata.lean`)**: `spec_edmdMatrix_ne_spec_edmdApproxOp_at_one` (and `spec_edmdMatrix_ne_spec_edmdApproxOp_sq` for $\tau(z) = z^2$) proves that at truncation order $n = 1$, $M_{\tau; m, 1} = (1)$ has $0 \notin \operatorname{spec}(M_{\tau; m, 1})$, whereas $0 \in \operatorname{spec}(C_{\tau; m, 1})$.
- **Amended formalization (`MatrixSpectrum.lean`)**: `spectrum_edmdApproxOp_eq` proves the exact identity $\operatorname{spec}(C_{\tau; m, n}) = \operatorname{spec}(M_{\tau; m, n}) \cup \{0\}$.

## Source & Attribution

- **Title**: *EDMD for expanding circle maps and their complex perturbations*
- **Author(s)**: Oscar F. Bandtlow, Wolfram Just, Julia Slipantschuk
- **Copyright**: Copyright © 2024 Oscar F. Bandtlow, Wolfram Just, Julia Slipantschuk (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.01467 (`arXiv:2308.01467v1`); DOI: https://doi.org/10.1016/j.acha.2024.101690; Applied and Computational Harmonic Analysis
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all definitions, lemmas, propositions, theorems, corollaries, and proofs in Sections 1–3 of O. F. Bandtlow, W. Just, and J. Slipantschuk, *EDMD for expanding circle maps and their complex perturbations* (`arXiv:2308.01467`, compiled TeX source `mistwon_final.tex`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Scope & Verification Status**: All formal mathematical claims in Sections 1–3 are proved under standard Lean axioms, with four statement discrepancies from `mistwon_final.tex` counterexample-verified and repaired as documented in `## Formalization Notes`. The numerical plots in Section 3 (Figures 2–4) are empirical simulations rather than formal theorems, whereas the analytical formulas, expansivity conditions, circle-preservation dichotomy, and benchmark parameter instances for the two-factor Blaschke product perturbation family $\tau(z) = b_a(z) b_b(z) + c$ are formally verified.
- **Hardy Spaces & Compact Operator Perturbation Infrastructure**: Uses the annular Hardy–Hilbert space $H^2(A_r)$ (`Complex.AnnulusHardySpace`), its dual Hardy space $H^2(A_r^c)$ (`Complex.AnnulusDualHardySpace`), unit-circle and trapezoidal quadrature functionals, and compact operator spectral/Riesz-projection perturbation theory (`PaperLib.Analysis.Complex.AnnulusHardy.*` and `PaperLib.Analysis.Spectral.CompactNormPerturbation`).

## Module Map

- [`Papers/arxiv_2308_01467/`](Papers/arxiv_2308_01467/): Top-level umbrella importing and re-exporting all modules below.
- [`ExpansiveMaps.lean`](Papers/arxiv_2308_01467/ExpansiveMaps.lean): Analytic expanding circle maps (`IsExpandingCircleMap`), minimal and maximal circle derivative moduli ($\tau'_{\mathrm{min}}, \tau'_{\mathrm{max}}$), angular derivative and orientation dichotomy, global real lifts, holomorphically $(r_2, r_3)$-expansive annulus maps (`IsHolomorphicallyExpansive`), interior-nonvanishing refinement (`IsNonvanishingHolomorphicallyExpansive`), supremum/infimum boundary criterion, and complex expansivity (`exists_radii_of_isExpandingCircleMap`, Lemma 2.1).
- [`MatrixSpectrum.lean`](Papers/arxiv_2308_01467/MatrixSpectrum.lean): EDMD Gram and collocation matrices (`edmdMatrix`, `collocationMatrix`), finite-rank operator $C_{\tau; m, n}$ (`edmdApproxOp`), canonical Laurent-polynomial intertwiner $J_n$ (`laurentLiftOp`), generalized eigenspace correspondence, exact spectral relation $\operatorname{spec}(C_{\tau; m, n}) = \operatorname{spec}(M_{\tau; m, n}) \cup \{0\}$ (`spectrum_edmdApproxOp_eq`), and Hadamard determinant lower-eigenvalue bounds.
- [`KoopmanOperator.lean`](Papers/arxiv_2308_01467/KoopmanOperator.lean): Koopman composition operator $C_\tau$ (`koopmanOp`) on `Complex.AnnulusDualHardySpace r`, contour-shift matrix element decay (`norm_inner_koopmanOp_onb_le`, Lemma 2.4), Hilbert--Schmidt norm and compactness (`hilbertSchmidtNorm_koopmanOp_le`, Corollary 2.5), spectral properties, and exponential Galerkin approximation (`hilbertSchmidtNorm_koopmanOp_sub_projFinite_le`, Lemma 2.6).
- [`QuadratureAndMain.lean`](Papers/arxiv_2308_01467/QuadratureAndMain.lean): Exponential trapezoidal quadrature error bound on $H^2(A_\rho)$ (`norm_unitCircleMean_sub_quadratureMean_le_sharp`, Lemma 2.8), collocation test-function embedding (`testFnHardy`) and finite-rank quadrature truncation error (`hilbertSchmidtNorm_projFinite_comp_sub_edmdApproxOp_le`, Lemma 2.9), and main Hilbert--Schmidt and operator-norm convergence at general radii $r \in (r_2, r_1)$ and at $r = \sqrt{r_1 r_2}$ (`hilbertSchmidtNorm_koopmanOp_sub_edmdApproxOp_le`, `edmd_hilbertSchmidtNorm_convergence_optimal`, Theorem 2.10).
- [`SpectralConvergence.lean`](Papers/arxiv_2308_01467/SpectralConvergence.lean): Spectral structure of $C_\tau$ (`zero_mem_spectrum_koopmanOp`, `spectrum_koopmanOp_finite_or_tendsto`, `finite_algebraicMultiplicity_koopmanOp`), main spectral and generalized-eigenvector convergence theorem for holomorphically expansive maps (`thm_main2_holomorphic_expansive`, Theorem 2.11), and exponential convergence for analytic expanding circle maps (`thm_main3_analytic_expanding_circle`, Theorem 2.12, and `thm_intro_expanding_circle`, Theorem 1.1).
- [`BlaschkeFamily.lean`](Papers/arxiv_2308_01467/BlaschkeFamily.lean): Two-factor Blaschke product perturbation family $\tau(z) = b_a(z) b_b(z) + c$ (`blaschkePerturbMap`, Section 3), circle-expanding regime ($c = 0$) including the Section 3.1 benchmark $a = b = 0.33 \exp(i\pi/25)$, and non-circle-preserving regime ($c \ne 0$) including the Section 3.2 quasicircle benchmark $a = 0.11 + 0.25i$, $b = 0.078$, $c = 0.164$.
- [`Errata.lean`](Papers/arxiv_2308_01467/Errata.lean): Compiling counterexamples on canonical carriers for the four statement discrepancies in `mistwon_final.tex` documented in `## Formalization Notes`.
