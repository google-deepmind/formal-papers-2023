# Generalized Abel equations and applications to translation invariant Radon transforms

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, module system) formalization of:

> James W. Webber, *Generalized Abel equations and applications to translation invariant Radon transforms*, `arXiv:2306.08180v1` (`math.FA`, 2023-06-13), [https://arxiv.org/abs/2306.08180](https://arxiv.org/abs/2306.08180).

All declarations in `Papers/arxiv_2306_08180/` live in `namespace Papers.arxiv_2306_08180` and compile with zero `sorry`s using **standard Lean axioms** only (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Context

- **Axioms**: Standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`); zero external axiomatized megatheorems and zero open-conjecture hypotheses.
- **Unformalized non-theorem sections**: Heuristic commentary on Sobolev regularity and numerical instability in Discussion 4.4, together with the numerical phantom experiments, sinograms, and CGLS/TV reconstruction results in Section 5, are prose/empirical benchmarks and are not formalized.
- **Repaired formalization notes and formal counterexamples**: Four minor mathematical issues in `arXiv:2306.08180v1` are documented with verified counterexamples and adjusted formulations in [Formalization Notes](#formalization-notes):
  1. **Theorems 3.1–3.2 and Corollaries 3.4–3.5 (`weaklySingularVolterra_not_surjective_L2`, `generalizedAbel_not_surjective_L2`)**: $L^2([a, b])$ injectivity holds unconditionally (`weaklySingularVolterra_injective_ae`, `generalizedAbel_injective_ae*`), whereas unconstrained $L^2$ surjectivity fails; sharp existence and uniqueness holds on the smoothed/iterated Volterra antiderivative range (`weaklySingularVolterra_existsUnique_of_antideriv`, `generalizedAbel_existsUnique_of_iteratedAntideriv`, `generalizedAbel_existsUnique_of_smooth`, `generalizedAbel_existsUnique_of_prod`). All downstream uniqueness theorems (Theorems 4.1, 4.5, and A.1) depend only on injectivity and hold as stated.
  2. **Section 4.1 Fourier-slice displays**: Corrected factor `2` in `(4.7)`–`(4.9)`, corrected cosine frequency argument `\xi \sqrt{s}` in `(4.10)`, corrected diagonal value $\sqrt{sp/2}$ (`ellipsoidFourierKernelTwo_diag`), and recursion index typo `q \ge 2`.
  3. **Figure 3(G) boundary condition (`fig3G_boundary_counterexample`)**: The caption states $a \ge c$ ($c = 0.5$), whereas diagonal nonvanishing requires $0 < c < a < b$ (`fig3G_spheroid_injective`).
  4. **Appendix A (`appendixA_n2_gegenbauer_zero`, `appendixA_eqA3_false`)**: Equations `(A.2)`–`(A.3)` require $n \ge 3$, $l \in \mathbb{N}$ (since $C_l^0(1) = 0$ for $l \ge 1$ when $n = 2$), and corrected left-hand factor $s^{2n-4} / (2^{n-2}\lambda_n)$ and kernel factor $r^{n-2}$ (`sphMeansHarmonic_eq_generalizedAbel`, `sphMeansHarmonic_injective_ae`).

## Module Map

### Shared Foundation Prerequisite

- `PaperLib/Analysis/IntegralEquation/TricomiVolterra.lean` (`namespace MeasureTheory`): Paper-independent Hilbert–Schmidt $L^2([a, b])$ forward and backward Volterra kernels (`IsForwardVolterraKernelL2`, `IsBackwardVolterraKernelL2`), $1/\sqrt{n!}$ iterated kernel norm decay, quasinilpotency (`spectrum = {0}` for $a < b$), and global alternating Neumann-series solvability for $\mathcal{T}_K f + f = g$.

### Paper Modules (`Papers.arxiv_2306_08180`)

- `Papers/arxiv_2306_08180/`: Root export module importing all 17 paper leaf modules.
- `Papers/arxiv_2306_08180/CalculusPrelim.lean`: Higher-order differentiability (`IsTimesDifferentiable`, `IsTimesDifferentiableOn`), general Leibniz rule (`iteratedDeriv_mul_of_isTimesDifferentiable`, `iteratedDerivWithin_mul_of_isTimesDifferentiableOn`), and Faà di Bruno formula over finite partitions (`iteratedDeriv_comp_eq_sum_finpartition`, `iteratedDerivWithin_comp_eq_sum_finpartition`).
- `Papers/arxiv_2306_08180/EvenCosine.lean`: Smooth power-series lift `evenCos` (`evenCos (u^2) = \cos u`), `Real.sinc` smoothness (`contDiff_sinc`), and parametric cosine-weighted integral smoothness.
- `Papers/arxiv_2306_08180/VolterraDomain.lean`: Volterra slices `volterraSlice` ($B_j(p)$), triangles `volterraTriangle` ($T_j$), off-diagonal loci `volterraOffDiag` ($T_{j,-}$), compact/convex/unique-diff geometry, and Theorem 2.1 (`tricomi_existsUnique_volterra_second_kind`, `tricomi_existsUnique_volterra_second_kind_ae`, `tricomi_volterra_second_kind_iff_eq_tsum`).
- `Papers/arxiv_2306_08180/WeaklySingularVolterra.lean`: Continuous slicewise partial-derivative class `HasContinuousFstDerivOnVolterra`, weakly singular kernels `weaklySingularKernel`, integral operator `weaklySingularVolterra`, and $L^2([a, b])$ boundedness via Schur's test (`memLp_weaklySingularVolterra`).
- `Papers/arxiv_2306_08180/AbelSmoothing.lean`: Abel transform `abelTransform`, Fubini product integrability (`integrable_abelVolterra_prod`), smoothed kernel `abelTransformKernel` ($L_\beta$), diagonal evaluation `abelTransformKernel_diag`, and the Abel composition identity `abelTransform_weaklySingularVolterra_eq`.
- `Papers/arxiv_2306_08180/WeaklySingularInversion.lean`: Slicewise indefinite-integral uniqueness, $\beta = 0$ FTC/Fubini reduction (`weaklySingularVolterra_zero_eq_antideriv`), normalized Tricomi kernels (`normalizedVolterraKernel`), injectivity of `weaklySingularVolterra` and `abelTransform` on $L^2([a, b])$ (`weaklySingularVolterra_injective_ae`, `abelTransform_injective_ae`), Neumann-series inversion (`weaklySingularVolterra_eq_neumann_tsum`, `weaklySingularVolterra_existsUnique_of_antideriv`), and counterexample `weaklySingularVolterra_not_surjective_L2`.
- `Papers/arxiv_2306_08180/GeneralizedAbelKernel.lean`: Generalized Abel operator `generalizedAbelOperator`, regularity classes `HasGeneralizedAbelKernel` and `HasSmoothVolterraDerivs` with algebra closure laws, generalized Leibniz coefficients `abelLeibnizCoeff`, $k$-fold Volterra antiderivatives `iteratedVolterraAntideriv`, and reduced kernel `generalizedAbelReducedKernel`.
- `Papers/arxiv_2306_08180/GeneralizedAbel.lean`: $m$-fold antiderivative reduction (`generalizedAbel_eq_iteratedVolterraAntideriv`), injectivity and range-qualified Neumann-series inversion for Theorem 3.2 and Corollaries 3.4–3.5, and counterexample `generalizedAbel_not_surjective_L2`.
- `Papers/arxiv_2306_08180/RadonDefs.lean`: Euclidean coordinate split (`lastCoord`, `initCoords`, `snocVec`, `splitLastCLE`), reflection `reflectLast`, slab spaces `slabSet`, `doubleSlabSet`, `IsL2CompactSupportOn`, partial Fourier slices `partialFourierSlice` with Plancherel uniqueness (`ae_eq_zero_of_forall_partialFourierSlice_re_im_ae_eq_zero`), and Radon transforms `radonEllipsoidHyperboloid` ($\mathcal{R}_j$), `twoSidedRadon` ($\mathcal{E}_j$), and `generalizedRadon` ($\mathcal{R}$).
- `Papers/arxiv_2306_08180/EllipsoidFourierKernels.lean`: Fourier-Radon kernels `ellipsoidFourierKernelTwo` ($n = 2$) and `ellipsoidFourierKernelHigh` ($n \ge 3$), diagonal nonvanishing, Volterra regularity, `ENNReal` Tonelli domination bounds, and measurable-representative invariance (`radon_congr_ae_of_slab`).
- `Papers/arxiv_2306_08180/EllipsoidFourierIntegrability.lean`: Fubini product integrability bridges (`radon_two_f0_bridge`, `radon_ge_three_f0_bridge`), spherical zonal exponential integral (`integral_toSphere_cexp_inner`), and open-domain radius-to-height diffeomorphism lemmas.
- `Papers/arxiv_2306_08180/EllipsoidFourierBridge.lean`: Fourier-slice Volterra reductions `partialFourier_radonEllipsoidHyperboloid_two` ($n = 2$) and `partialFourier_radonEllipsoidHyperboloid_ge_three` ($3 \le n$).
- `Papers/arxiv_2306_08180/EllipsoidRadonInversion.lean`: Theorem 4.1 (`radonEllipsoidHyperboloid_injective_ae`, `radonEllipsoidHyperboloid_injective`, Neumann-series recovery), Remark 4.2 (`radonEllipsoidHyperboloid_cube_vanish`, `radonEllipsoidHyperboloid_cube_support`), and Corollary 4.3 (`twoSidedRadon_nullSpace_odd`, `odd_ae_of_twoSidedRadon_eq_zero`, `twoSidedRadon_eq_zero_of_pointwise_odd`).
- `Papers/arxiv_2306_08180/GeneralizedRadonKernel.lean`: Smooth Volterra kernel class `HasSmoothOnVolterra` ($C^\infty(T_0)$) with full closure laws, generalized Abel parameters (`generalizedRadonAlpha`, `generalizedRadonOrder`, `generalizedRadonBeta`), smooth kernel `generalizedRadonKernel`, diagonal nonvanishing, and zonal/2D exponential identities.
- `Papers/arxiv_2306_08180/GeneralizedRadonReduction.lean`: Measurable slab representatives, Tonelli slab bounds, and Section 4.2 Fourier-slice reduction `partialFourier_generalizedRadon_eq`.
- `Papers/arxiv_2306_08180/GeneralizedRadonInversion.lean`: Theorem 4.5 (`generalizedRadon_injective_ae`, `generalizedRadon_injective`), Remark 4.6 (`generalizedRadon_cube_vanish`, `generalizedRadon_compact_support`), all eight Figure 3 examples (`fig3A_circ2D_injective` through `fig3H_cos3D_injective`), and `fig3G_boundary_counterexample`.
- `Papers/arxiv_2306_08180/SphericalMeansAppendix.lean`: Appendix A spherical means transform `sphMeansTransform`, harmonic Volterra operator `sphMeansHarmonicRHS`, corrected Abel reduction `sphMeansHarmonic_eq_generalizedAbel`, Theorem A.1 (`sphMeansHarmonic_injective_ae`, `sphMeansHarmonic_injective_of_eqOn`), and counterexamples `appendixA_n2_gegenbauer_zero` and `appendixA_eqA3_false`.

## Paper-to-Lean Correspondence

| Paper Result | TeX Label | Lean Declaration(s) |
| --- | --- | --- |
| Theorem 2.1 (Tricomi) | `\label{tricomi}` | `MeasureTheory.Is{Forward,Backward}VolterraKernelL2.*`, `tricomi_existsUnique_volterra_second_kind`, `tricomi_existsUnique_volterra_second_kind_ae` |
| Theorem 2.2 (General Leibniz) | `\label{general_leibniz}` | `IsTimesDifferentiable`, `iteratedDeriv_mul_of_isTimesDifferentiable`, `IsTimesDifferentiableOn`, `iteratedDerivWithin_mul_of_isTimesDifferentiableOn` |
| Theorem 2.3 (Faà di Bruno) | `\label{di_bruno_thm}` | `iteratedDeriv_comp_eq_sum_finpartition`, `iteratedDerivWithin_comp_eq_sum_finpartition` |
| Theorem 3.1 (Weakly singular Volterra) | `\label{weak_volt_thm}`, `\label{weak_volt_1}` | `abelTransform_weaklySingularVolterra_eq`, `weaklySingularVolterra_zero_eq_antideriv`, `weaklySingularVolterra_injective_ae`, `abelTransform_injective_ae`, `weaklySingularVolterra_eq_neumann_tsum`, `weaklySingularVolterra_existsUnique_of_antideriv`, `weaklySingularVolterra_not_surjective_L2` |
| Theorem 3.2 (Generalized Abel) | `\label{anti_volt_thm}` | `generalizedAbel_eq_iteratedVolterraAntideriv`, `generalizedAbel_injective_ae`, `generalizedAbel_existsUnique_of_iteratedAntideriv`, `generalizedAbel_not_surjective_L2` |
| Corollary 3.4 ($C^m$ kernels) | `\label{corr1}` | `generalizedAbel_injective_ae_of_smooth`, `generalizedAbel_existsUnique_of_smooth` |
| Corollary 3.5 (Product kernels) | `\label{corr2}` | `generalizedAbel_injective_ae_of_prod`, `generalizedAbel_existsUnique_of_prod` |
| Theorem 4.1 (Ellipsoid/hyperboloid Radon) | `\label{trans_inv_thm}` | `partialFourier_radonEllipsoidHyperboloid_{two,ge_three}`, `radonEllipsoidHyperboloid_injective{_ae}`, `partialFourierSlice_{re,im}_eq_neumann_tsum_{two,ge_three}` |
| Remark 4.2 (Cube support localization) | — | `radonEllipsoidHyperboloid_cube_vanish`, `radonEllipsoidHyperboloid_cube_support` |
| Corollary 4.3 (Two-sided null space) | `\label{corr_null}` | `twoSidedRadon_nullSpace_odd`, `odd_ae_of_twoSidedRadon_eq_zero`, `twoSidedRadon_eq_zero_of_pointwise_odd` |
| Theorem 4.5 (Generalized Radon) | `\label{gen_thm}`, `\label{gen_anti}` | `partialFourier_generalizedRadon_eq`, `generalizedRadon_injective{_ae}` |
| Remark 4.6 (Cube support localization) | — | `generalizedRadon_cube_vanish`, `generalizedRadon_compact_support` |
| Figure 3 (A)–(H) (Curve & surface examples) | `\label{fig_surfaces}` | `fig3A_circ2D_injective`, `fig3B_tear12D_injective`, `fig3C_elliptic2D_injective`, `fig3D_cos2D_injective`, `fig3E_spin3D_injective`, `fig3F_tear3D_injective`, `fig3G_spheroid_injective`, `fig3H_cos3D_injective`, `fig3G_boundary_counterexample` |
| Appendix A / Theorem A.1 (Spherical means) | `\label{appA}`, `\label{sph_inv_thm}` | `sphMeansTransform`, `sphMeansHarmonicRHS`, `sphMeansKernel`, `sphMeansHarmonic_eq_generalizedAbel`, `sphMeansHarmonic_injective{_ae,_of_eqOn}`, `appendixA_n2_gegenbauer_zero`, `appendixA_eqA3_false` |

## Formalization Notes

Verified mathematical discrepancies in James W. Webber, *"Generalized Abel equations and applications to translation invariant Radon transforms"*, `arXiv:2306.08180v1` (`paper_5.tex`), together with formal Lean 4 counterexamples and adjusted formulations in `namespace Papers.arxiv_2306_08180`.

### 1. Theorems 3.1–3.2 and Corollaries 3.4–3.5: Missing Range Hypotheses and Proof Display Typos

- **Compiled location**: `paper_5.tex`, `arXiv:2306.08180v1`, Theorem 3.1 (`\label{weak_volt_thm}`, L358), Theorem 3.2 (`\label{anti_volt_thm}`, L428), Corollary 3.4 (`\label{corr1}`, L489), and Corollary 3.5 (`\label{corr2}`, L508, proof display L521).
- **Issue**:
  1. Theorems 3.1 and 3.2 and Corollaries 3.4–3.5 state that for $\alpha = m - \beta$ with $m \in \mathbb{N}$ and $\beta \in [0, 1)$, if $g(p)$ is known then the weakly singular Volterra / generalized Abel equation admits a unique solution $f \in L^2([a, b])$ without restricting $g$ to the range of the operator (requiring $g$ or its Abel transform to lie in the $1$-fold antiderivative range for $m = 0$, and $g$ to lie in the $m$-fold Volterra antiderivative range—in particular vanishing with derivatives $g^{(k)}(a) = 0$ or $g^{(k)}(b) = 0$—for $m \ge 1$). For every $m \ge 0$, the integral operator maps $L^2([a, b])$ into continuous functions (when $\beta = 0$ or $m \ge 1$) vanishing at the initial endpoint $a$ ($j = 0$) or $b$ ($j = 1$), so it is not surjective onto $L^2([a, b])$.
  2. In the proof of Corollary 3.5 (L521), the displayed Leibniz expansion writes $(-1)^q$, $J^{(i-j)}$, and omits the factor $[(-1)^j (p - \omega)]^{i-1}$ on the $q = 0$ term.
- **Formal counterexamples**:
  - `Papers.arxiv_2306_08180.weaklySingularVolterra_not_surjective_L2` (`Papers/arxiv_2306_08180/WeaklySingularInversion.lean`) proves that for $j = 0$, $[a, b] = [0, 1]$, $\beta = 0$, and $K \equiv 1$, all hypotheses of Theorem 3.1 hold, $g \equiv 1$ belongs to $L^2([0, 1])$, yet no $f \in L^2([0, 1])$ satisfies `weaklySingularVolterra 0 0 1 0 (fun _ ↦ 1) f =ᵐ 1` on $[0, 1]$.
  - `Papers.arxiv_2306_08180.generalizedAbel_not_surjective_L2` (`Papers/arxiv_2306_08180/GeneralizedAbel.lean`) proves that for $j = 0$, $[a, b] = [0, 1]$, $m = 1$, $\beta = 0$, and $K \equiv 1$, all hypotheses of Theorem 3.2 and Corollary 3.4 hold, $g \equiv 1$ belongs to $L^2([0, 1])$, yet no $f \in L^2([0, 1])$ satisfies `generalizedAbelOperator 0 0 1 1 (fun _ ↦ 1) f =ᵐ 1` on $[0, 1]$.
- **Formalization**: Uniqueness (`weaklySingularVolterra_injective_ae`, `generalizedAbel_injective_ae`, `generalizedAbel_injective_ae_of_smooth`, `generalizedAbel_injective_ae_of_prod`) holds unconditionally on $L^2([a, b])$. Existence and uniqueness via Tricomi's alternating Neumann series holds under the explicit smoothed-antiderivative and $m$-fold Volterra antiderivative range hypotheses (`weaklySingularVolterra_existsUnique_of_antideriv`, `generalizedAbel_existsUnique_of_iteratedAntideriv`, `generalizedAbel_existsUnique_of_smooth`, `generalizedAbel_existsUnique_of_prod`), and `GeneralizedAbelKernel.lean` formalizes the exact generalized Leibniz expansion with the corrected $[(-1)^j (p - \omega)]^{i-1}$ factor on $q = 0$. All downstream injectivity theorems (Theorems 4.1, 4.5, and A.1) use only injectivity and remain unaffected.

### 2. Section 4.1 Fourier-Slice Displays

- **Compiled location**: `paper_5.tex`, `arXiv:2306.08180v1`, displays `(4.7)` (L623), `(4.8)` (L627), `(4.9)` (`\label{volt}`, L634), `(4.10)` (L644–645), L650, and L740.
- **Issues**:
  1. Displays `(4.7)`–`(4.9)` omit the factor of `2` arising from folding the symmetric integration domain $\Omega_j = \pm \Omega_j^+$ into $[0, p\sqrt{s}]$ ($j = 0$) or $[0, \infty)$ ($j = 1$).
  2. Display `(4.10)` prints $\cos(s \xi \sqrt{(-1)^j(p^2 - x_2^2)})$ instead of $\cos(\xi \sqrt{s} \sqrt{(-1)^j(p^2 - x_2^2)})$ (contradicting L634 and L653–654).
  3. Line L650 prints $H_j(\xi, p, p) = \sqrt{s/2}\,p$ instead of $\sqrt{sp/2}$.
  4. Line L740 writes `for j \ge 2` instead of `for q \ge 2` in the recursion defining $P_{j,q}$.
- **Formalization**: The exact factor `2`, cosine argument $\xi\sqrt{s}\sqrt{(-1)^j(p^2 - \omega^2)}$, diagonal evaluation $\sqrt{sp/2}$, and kernel recursion are formalized in `ellipsoidFourierKernelTwo_diag`, `partialFourier_radonEllipsoidHyperboloid_two`, and `partialFourier_radonEllipsoidHyperboloid_ge_three` (`Papers/arxiv_2306_08180/EllipsoidFourierKernels.lean`, `EllipsoidFourierBridge.lean`).

### 3. Figure 3(G) Boundary Condition ($a \ge c$ vs. $c < a < b$)

- **Compiled location**: `paper_5.tex`, `arXiv:2306.08180v1`, Figure 3 caption (`\label{fig_surfaces}`, L971) vs. body text (L977).
- **Issue**: The caption for Figure 3(G) states $a \ge c$ with $c = 0.5$, whereas the body text states $c < a < b$. At the boundary $a = c$, the reduced smooth factor $\nu(p, \omega) = \sqrt{(p^2 - c^2)/p^2}\sqrt{p + \omega}$ vanishes on the diagonal at $p = c$ ($\nu(c, c) = 0$) and is non-smooth at $p = c$, violating Theorem 4.5.
- **Formal counterexample**: `Papers.arxiv_2306_08180.fig3G_boundary_counterexample` (`Papers/arxiv_2306_08180/GeneralizedRadonInversion.lean`) proves `c ∈ Icc c b ∧ ν (c, c) = 0` for $c = 0.5 < b$.
- **Formalization**: `Papers.arxiv_2306_08180.fig3G_spheroid_injective` proves $L^2_c$ injectivity under the strict hypothesis $0 < c < a < b$.

### 4. Appendix A: Omitted $n \ge 3$ Restriction and Algebraic Typos in `(A.2)`–`(A.3)`

- **Compiled location**: `paper_5.tex`, `arXiv:2306.08180v1`, Appendix A (`\label{appA}`, L1264–1284), equations `(A.2)` (`\label{fl}`, L1264) and `(A.3)` (`\label{fl_1}`, L1272), and L1284.
- **Issues**:
  1. Appendix A writes $l \in \mathbb{Z}$ and omits the condition $n \ge 3$ in `(A.2)`–`(A.3)`. When $n = 2$, the Gegenbauer parameter is $\gamma = (n - 2)/2 = 0$, so $C_l^0(1) = 0$ for every $l \ge 1$, causing the denominator in `(A.2)` and $\lambda_n$ to vanish.
  2. Printed equation `(A.3)` (`\label{fl_1}`, L1272) writes $(s^{n-1}/\lambda_n) \int \cdots$ on the left-hand side instead of $(s^{2n-4}/(2^{n-2}\lambda_n)) \int \cdots$, and writes $r^{\alpha + 1/2}$ instead of $r^{n-2}$ inside the right-hand kernel $K_l(s, r)$. Similarly, L1284 prints $K_l(s, s) = 2^\alpha s^{2\alpha + 1/2} C_l^\gamma(1)$ instead of $2^\alpha s^{n - 2 + \alpha} C_l^\gamma(1)$.
- **Formal counterexamples**:
  - `Papers.arxiv_2306_08180.appendixA_n2_gegenbauer_zero` (`Papers/arxiv_2306_08180/SphericalMeansAppendix.lean`) proves `C_l^0(1) = 0` for all $l \ge 1$ when $n = 2$.
  - `Papers.arxiv_2306_08180.appendixA_eqA3_false` proves that the printed identity `(A.3)` is false at $n = 3$, $l = 0$, $[a, b] = [1, 2]$, $s = 2$, and $f_l \equiv 1$ (where the printed left-hand side equals $3$, while the printed right-hand side is $\int_1^2 r^{1/2}\,\mathrm{d}r \le \sqrt{2} < 3$).
- **Formalization**: For $3 \le n$, $l \in \mathbb{N}$, and $0 < a \le s$, `sphMeansHarmonic_eq_generalizedAbel` establishes the exact generalized Abel reduction with prefactor $s^{2n-4}/(2^{n-2}\lambda_n)$ and smooth kernel `sphMeansKernel n l` ($r^{n-2}(s+r)^{\alpha} C_l^\gamma(r/s)$), from which Theorem A.1 (`sphMeansHarmonic_injective_ae`, `sphMeansHarmonic_injective_of_eqOn`) follows unconditionally on $L^2([a, b])$.

## Source & Attribution

- **Title**: *Generalized Abel equations and applications to translation invariant Radon transforms*
- **Author / Creator**: James W. Webber
- **Copyright Notice**: Copyright © 2023 James W. Webber
- **Source**: [https://arxiv.org/abs/2306.08180](https://arxiv.org/abs/2306.08180) (`arXiv:2306.08180v1`, `math.FA`, 2023-06-13)
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Warranty Disclaimer**: This adaptation is provided "as is" without warranties of any kind (see CC BY 4.0 Section 5, [https://creativecommons.org/licenses/by/4.0/legalcode#s5](https://creativecommons.org/licenses/by/4.0/legalcode#s5)).
- **Modifications**: AI-generated Lean 4 formalization and accompanying documentation adapted from `paper_5.tex`, translating and formalizing the mathematical definitions, theorem statements, and proofs in Lean 4 and documenting verified mathematical errata together with their formal repairs and counterexamples.
- **Non-Endorsement**: No endorsement of this adaptation or its contributors by James W. Webber or the original publisher is implied.
