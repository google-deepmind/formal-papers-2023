# Formalization of "A Regularized $(XP)^2$ Model" (`arXiv:2308.11648v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A Regularized $(XP)^2$ Model*
- **Author(s)**: Yu-Qi Chen, Zhao-Feng Ge
- **Copyright**: Copyright © 2023 Yu-Qi Chen, Zhao-Feng Ge (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.11648 (`arXiv:2308.11648v2`); DOI: https://doi.org/10.1088/1402-4896/ad25d4; arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers Sections 2–5 of Yu-Qi Chen and Zhao-Feng Ge, *A Regularized $(XP)^2$ Model* (`arXiv:2308.11648v2`, `article2-v5.tex`), proved entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems and no open-conjecture axioms.

Every analytical definition, Hamiltonian, canonical transformation, elliptic-function solution, action integral, semiclassical asymptotic, four-sector counting rule, Riemann–Siegel $\theta$-function and truncated-sum approximation, algebraic operator factorization, differential-equation equivalence, Liouville unitary reduction, confining-potential compactness bound, and Mathieu-function spectral characterization in Sections 2–5 is formalized across nine public paper modules (supported by three private Riemann–Siegel approximate functional equation helper modules and re-exported by `Papers/arxiv_2308_11648/`), building on canonical `PaperLib` foundations including `PaperLib.Analysis.SpecialFunctions.JacobiParam`, `PaperLib.Analysis.SpecialFunctions.Mathieu`, `PaperLib.NumberTheory.ExplicitPrimeAbundancy.StirlingRightHalf`, and `PaperLib.NumberTheory.RiemannSiegel.OscillatoryIntegral`.

Local sign, factor, parameter, and phrasing discrepancies in `article2-v5.tex` are documented in [Formalization Notes](#formalization-notes), accompanied by Lean 4 counterexample theorems under standard Lean axioms and repaired formulations carried through all downstream results. Sections 1 and 6 (`Introduction` and `conclusions`) consist of physical motivation and summary prose regarding the Hilbert–Pólya conjecture and Berry–Keating–Connes $xp$ models rather than formal mathematical propositions. Tables 1–2 and Figures 1, 2, 4, 5, and 6 display numerical eigenvalue approximations and illustrative plots; the underlying analytical trajectories (including Figure 1's $a = \sqrt{2}, E = 5$), phase-space area (Figure 2), potential inequalities and growth bounds (Figure 4), and even/odd Mathieu wavefunctions (Figure 5) are formalized in full.

## Module Architecture

- **`PaperLib.Analysis.SpecialFunctions.Mathieu`** (`PaperLib/Analysis/SpecialFunctions/Mathieu.lean`):
  General complex, real, and imaginary-axis modified Mathieu functions `Complex.mathieuEven`, `Complex.mathieuOdd`, `Real.mathieuEven`, `Real.mathieuOdd`, `Real.mathieuEvenModified`, and `Real.mathieuOddModified`, entireness (`AnalyticOnNhd`), Schwarz reflection, Mathieu and modified Mathieu ODEs, constant unit Wronskians, linear independence, solution-space basis theorems, and $q = 0$ closed forms.

- **`Papers.arxiv_2308_11648.ClassicalDynamics`** (`Papers/arxiv_2308_11648/ClassicalDynamics.lean`, Section 2, `article2-v5.tex:84–146`):
  Regularized classical Hamiltonians `classicalHamiltonian` and `anisotropicHamiltonian`, sublevel compactness, canonical rescaling `rescalingMap` preserving `TauCeti.stdSymplecticForm`, Hamilton's equations and energy conservation, parameter-extended Jacobi elliptic functions `Real.jacobiSnParam` / `Real.jacobiCnParam` / `Real.jacobiDnParam` (`m < 1`, from `PaperLib.Analysis.SpecialFunctions.JacobiParam`) bridged to `TauCeti.Real.jacobiSn`, exact periodic trajectories `classicalX` and `classicalP` with period `classicalPeriod`, decoupled radical branch equations, footnote 1 convention checks (`footnote1_param_vs_modulus_sq`), non-vacuity witnesses (`classicalTrajectory_witness_one_three`, `classicalTrajectory_witness_fig1`), and Section 2 counterexamples.

- **`Papers.arxiv_2308_11648.CanonicalTransform`** (`Papers/arxiv_2308_11648/CanonicalTransform.lean`, Section 2, `article2-v5.tex:149–201`):
  High-energy period asymptotics $T_E \to 0$, $E T_E - 2\ln(4E/a^2) \to 0$, and heuristic integral equivalence (`heuristicPeriodApprox`), 2D Lebesgue area of `phaseSpaceRegion`, and the global canonical transformation `canonicalUVMap` / `canonicalUVEquiv` ($x = a\sinh u$, $p = v/(a\cosh u)$) preserving `TauCeti.stdSymplecticForm`, Poisson brackets, `uvHamiltonian`, and Hamiltonian flows.

- **`Papers.arxiv_2308_11648.SemiclassicalSpectrum`** (`Papers/arxiv_2308_11648/SemiclassicalSpectrum.lean`, Section 3, `article2-v5.tex:203–276`):
  Action variable `classicalAction`, canonical area invariance (`volume_uvPhaseSpaceRegion_eq`), Bohr–Sommerfeld state count `semiclassicalStateCount`, imaginary-axis incomplete elliptic integral `incompleteEllipticEImag`, complete elliptic integral evaluation (`semiclassicalStateCount_eq_elliptic`), exact derivative $dI/dE = E T_E/\pi$, level spacing `semiclassicalEnergyGap`, logarithmic high-energy asymptotic (`tendsto_semiclassicalEnergyGap_mul_two_log`, `tendsto_semiclassicalEnergyGap_mul_log`), and Section 3 counterexamples (including `CE-2` refutations) and repairs.

- **`Papers.arxiv_2308_11648.RiemannSiegelApprox`** (`Papers/arxiv_2308_11648/RiemannSiegelApprox.lean`, supported by `RiemannSiegelOscillatoryBounds.lean`, `RiemannSiegelAFEBounds.lean`, and `RiemannSiegelAFE.lean`, Section 3, `article2-v5.tex:303–326`):
  Reuses `Nat.ExplicitPrimeAbundancy.riemannSiegelTheta` (`PaperLib.NumberTheory.ExplicitPrimeAbundancy.StirlingRightHalf`) and `PaperLib.NumberTheory.RiemannSiegel.OscillatoryIntegral` (bypassing `PaperLib/NumberTheory/LFunctions/SelfDual.lean:268`, which does not compile on `v4.36.0`), proves `hardyZ_eq_exp_I_theta_mul_riemannZeta` and `tendsto_riemannSiegelTheta_sub_asymp_atTop`, establishes the truncated Riemann–Siegel sum approximation `exists_hardyZ_sub_two_mul_sum_riemannSiegelSummand_le` ($|Z(E) - 2\sum_{n=1}^{\lfloor\sqrt{E/(2\pi)}\rfloor} n^{-1/2}\cos(\theta(E)-E\ln n)| \le C E^{-1/4}$) and `tendsto_hardyZ_sub_two_mul_sum_riemannSiegelSummand`, and quantifies the missing factor of $2$ in `article2-v5.tex:318` via `exists_hardyZ_sub_sum_riemannSiegelSummand_sub_half_le`.

- **`Papers.arxiv_2308_11648.SemiclassicalAsymptotics`** (`Papers/arxiv_2308_11648/SemiclassicalAsymptotics.lean`, Section 3, `article2-v5.tex:281–345`):
  High-energy $O(\frac{\ln E}{E})$ remainder asymptotic for $N(E)$ (`tendsto_classicalAction_sub_asymptotic`, `tendsto_semiclassicalStateCount_sub_asymptotic`, Eq. `lim-N`), vanishing of rescaled path areas $S(na) \to 0$ (`tendsto_classicalAction_nat_mul_atTop`), four-sector state count `sectorStateCount` (`lim-N-j`), $+5/8$ vs. $+7/8$ constant discrepancy in Eq. (`lim-N-3`), Dirichlet series `riemannZeta_eq_tsum_dirichlet`, Stirling phase asymptotic (`tendsto_theta_sub_mul_log_sub_riemannSiegelPhaseApprox`), high-energy asymptotic Riemann–Siegel sum (`tendsto_hardyZ_sub_two_mul_sum_riemannSiegelAsympSummand`, `tendsto_hardyZ_sub_sum_riemannSiegelAsympSummand_sub_half`), action-realized Bohr–Sommerfeld counterexample (`bohrSommerfeld_s0_counterexample`), and scaled/unscaled orbit comparisons (`tendsto_scaled_classicalAction_sub_phase`, `tendsto_pi_mul_sectorStateCount_zero_sub_riemannSiegelPhaseApprox`, `tendsto_classicalAction_sub_riemannSiegelPhaseApprox_atTop`, `not_tendsto_classicalAction_sub_riemannSiegelPhaseApprox_zero`).

- **`Papers.arxiv_2308_11648.QuantumHamiltonians`** (`Papers/arxiv_2308_11648/QuantumHamiltonians.lean`, Section 4, `article2-v5.tex:355–423`):
  Canonical commutation relations bridged to `IsWeylPair` and `WeylAlgebra`, $\hbar$-rescaling (`algH1_rescaling`, `energy_rescaling`) and counterexample to $a \to \hbar a$, abstract star-algebra factorizations `algH1Prime_eq` ($H'_1 = H_1 + \frac{3}{4}$) and repaired `algH1DoublePrimeCorr_eq`, Schwartz-space operator algebra `SchwartzAdjointOp` with `schwartzStarWeylRep`, and counterexamples to the compiled operator $B$.

- **`Papers.arxiv_2308_11648.QuantumODEs`** (`Papers/arxiv_2308_11648/QuantumODEs.lean`, Section 4, `article2-v5.tex:367, 424–527`):
  Self-adjointness and lower bounds on `SchwartzAdjointOp`, position-space operators `qHam1`, `qHam2`, `qHam3` and identification `algH1_schwartz_eq_qHam1`, formal $L^2(\mathbb{R})$ symmetry via integration by parts, parity invariance and `evenPart`/`oddPart` boundary conditions at $0$, equivalences with `odeForm1`, `odeForm2`/`odeForm2Reduced`, repaired `odeForm3`/`odeForm3Reduced`, counterexample witness refuting compiled `odeForm3Paper`, and the unified ODE family `unifiedODE`.

- **`Papers.arxiv_2308_11648.SchrodingerReduction`** (`Papers/arxiv_2308_11648/SchrodingerReduction.lean`, Section 5, `article2-v5.tex:602–714`):
  Hyperbolic coordinate change $x = a\sinh u$, Liouville reductions to Schrödinger equations with potentials `potentialV1`, `potentialV2`, `potentialV3`, unitary equivalence `sinhLiouvilleUnitary : Lp ℂ 2 volume ≃ₗᵢ[ℂ] Lp ℂ 2 volume`, bounded potential differences ($|V_I - V_J| \le 1$), asymptotic differences ($-3/4$ and $1/4$), exponential growth ($\frac{a^4}{4} e^{2|u|}$), `TauCeti.IsConfiningPotential` compactness (`isCompactOperator_toLpL_potentialV_add_const`), $L^2(\mathbb{R})$ eigenfunction decay at $\pm\infty$, and verification of `Wave-u-inf` / `wave-u-inf-pm` (`waveUInf_asymptotic_equiv`).

- **`Papers.arxiv_2308_11648.MathieuSpectrum`** (`Papers/arxiv_2308_11648/MathieuSpectrum.lean`, Section 5, `article2-v5.tex:715–752`):
  Identification of Form II potential $V_2$ with `uvHamiltonian`, standard Mathieu ODE connections and Section 5 counterexamples (`mathieu_unit_mass_two_cos_counterexample`, `mathieu_continuation_param_counterexample`), Mathieu solutions `form2MathieuEven` and `form2MathieuOdd` matching `v2` Eqs. (`psi-2s`, `psi-2c`), exact $L^2(\mathbb{R})$ eigenvalue characterization `qHam2_eigen_iff_tendsto_form2Mathieu` (parity disjunction via `not_both_form2Mathieu_tendsto_zero`), eigenspace simplicity (`qHam2_eigenspace_linearDependent`), and sharp global exponential/super-exponential decay (`norm_le_mul_exp_neg_abs_mul_of_qHam_eigen_memLp`, `norm_le_mul_exp_neg_abs_of_qHam_eigen_memLp`, `schrodingerODEReal_atTop_dichotomy`).

- **`Papers.arxiv_2308_11648`** (`Papers/arxiv_2308_11648/`):
  Umbrella entry module re-exporting all nine public paper modules.

## Formalization Notes

All references cite `article2-v5.tex` (`arXiv:2308.11648v2`). Each item below is accompanied by a verified counterexample and repaired statement proved under standard Lean axioms in `Papers.arxiv_2308_11648`. (In `v2`, the authors resolved earlier `v1` discrepancies in the Figure 1 caption, the $2\pi$ factor in the complete elliptic formula `article2-v5.tex:252`, the $\ln E$ decay phrasing at `article2-v5.tex:275`, the $a^2$ factor in `Wave-u-inf` / `wave-u-inf-pm` at `article2-v5.tex:693, 699`, and the $-E^2 - a^4/2$ parameter sign in Eqs. `psi-2s`, `psi-2c`, and `m-sc-bound` at `article2-v5.tex:731–732, 739–740`; those resolved items are verified directly rather than listed as discrepancies below.)

### Section 2: Classical Solutions

1. **Anisotropic rescaling ratio (`article2-v5.tex:101`, Eqs. `H-c-g`, `H-c-1`)**:
   - *Compiled statement*: For $H = (x^2 + a^2)(p^2 + b^2)$, the text defines $x' = rx$, $p' = p/r$ with $r = \sqrt{|a|/|b|}$.
   - *Discrepancy & counterexample*: That choice swaps the roles of $a$ and $b$ (`Papers.arxiv_2308_11648.anisotropicHamiltonian_rescalingMapPaper_eq_swap`). At $(a, b, x, p) = (1, 2, 1, 0)$, the compiled scaling gives $(x'^2 + |ab|)(p'^2 + |ab|) = 5 \ne 8 = (x^2 + a^2)(p^2 + b^2)$ (`Papers.arxiv_2308_11648.anisotropicHamiltonian_paper_rescaling_counterexample`).
   - *Repair*: Using $r = \sqrt{|b|/|a|}$ (`Papers.arxiv_2308_11648.rescalingMap`) preserves `TauCeti.stdSymplecticForm` and satisfies $H_{|ab|^{1/2}}(x', p') = (x^2 + a^2)(p^2 + b^2)$ (`Papers.arxiv_2308_11648.classicalHamiltonian_rescalingMap`).

2. **Missing factor of $2$ and branch signs in decoupled radical equations (`article2-v5.tex:120–121`)**:
   - *Compiled statement*: On the level set $H_E = E^2 + a^4$, the text writes $\dot{x} = \sqrt{(x^2 + a^2)(E^2 - a^2 x^2)}$ and $\dot{p} = -\sqrt{(p^2 + a^2)(E^2 - a^2 p^2)}$.
   - *Discrepancy & counterexample*: From $\dot{x} = 2p(x^2 + a^2)$ and $\dot{p} = -2x(p^2 + a^2)$, solving for $\dot{x}$ and $\dot{p}$ carries a factor of $2$ and signs matching $\mathrm{sgn}(p)$ and $-\mathrm{sgn}(x)$. For $a, E > 0$, at $(0, E/a)$ we have $\dot{x} = 2 a E \ne a E$ (`Papers.arxiv_2308_11648.classical_radical_eq_missing_factor_two_counterexample`, `Papers.arxiv_2308_11648.classicalTrajectory_radical_counterexample_at_zero`), and at $(E/a, 0)$ we have $\dot{p} = -2 a E \ne -a E$ (`Papers.arxiv_2308_11648.classical_p_radical_eq_missing_factor_two_counterexample`).
   - *Repair*: Signed factor-$2$ identities on both branches (`Papers.arxiv_2308_11648.two_mul_snd_mul_sq_add_eq_of_nonneg`, `two_mul_snd_mul_sq_add_eq_of_nonpos`, `neg_two_mul_fst_mul_sq_add_eq_of_nonneg`, `neg_two_mul_fst_mul_sq_add_eq_of_nonpos`).

*(Minor prose notes: `article2-v5.tex:124` footnote 1 writes $1 - m^2\sin^2\phi$ in the modulus convention whereas Eqs. (127)–(128) and `Te` use the linear parameter $m = -E^2/a^4$ (`Papers.arxiv_2308_11648.footnote1_param_vs_modulus_sq`); and `article2-v5.tex:139` refers to a "$\pi/4$ phase difference" between $x(t)$ and $p(t)$, whereas the quarter-period shift $t \mapsto t + T_E/4$ corresponds to $\mathrm{am}(\mathcal{K}) = \pi/2$ in `Real.jacobiAmParam_legendreKParam` from `PaperLib.Analysis.SpecialFunctions.JacobiParam`.)*

### Section 3: Semiclassical Spectrum

3. **Action normalization and Planck constant conventions (`article2-v5.tex:223, 232, 239, 252`)**:
   - *Compiled statement*: Using $S(a) = \frac{1}{2\pi}\oint p\,dq$ (`article2-v5.tex:223`), the text sets $N(E) \equiv S(a)/h$ (`article2-v5.tex:232`), then writes $N(E) = \frac{4}{h}\int_0^{E/a}\sqrt{\frac{E^2 - a^2 x^2}{x^2 + a^2}}\,dx$ (`article2-v5.tex:239`) and $N(E) = \frac{4}{2\pi\hbar}\bigl[\frac{E^2+a^4}{a^2}\mathcal{K}(-E^2/a^4) - a^2\mathcal{E}(-E^2/a^4)\bigr]$ (`article2-v5.tex:252`).
   - *Discrepancy & counterexample*: Under the standard identification $h = 2\pi\hbar$, `article2-v5.tex:239`, `252`, and `284` all agree with $N(E) = \frac{2}{\pi\hbar}\int_0^{E/|a|} \sqrt{\frac{E^2-a^2x^2}{x^2+a^2}}\,dx = S(a)/\hbar$ (`Papers.arxiv_2308_11648.semiclassicalStateCount_eq_four_div_two_pi_hbar`), whereas $S(a)/h$ at `article2-v5.tex:232` introduces an extra factor of $1/(2\pi)$ (`Papers.arxiv_2308_11648.classicalAction_div_two_pi_hbar_ne_semiclassicalStateCount`). Conversely, reading $h$ as $\hbar$ makes `article2-v5.tex:239` differ from `article2-v5.tex:252` by $2\pi$ (`Papers.arxiv_2308_11648.four_div_hbar_ne_semiclassicalStateCount`).
   - *Repair*: `Papers.arxiv_2308_11648.semiclassicalStateCount` ($= S(a)/\hbar = \frac{4}{2\pi\hbar}\int_0^{E/|a|} g(x)\,dx$), matching `article2-v5.tex:239, 252, 284`, `hasDerivAt_classicalAction`, and Eq. (`E-s`) (`semiclassicalEnergyGap`).

4. **Parameter sign in incomplete elliptic integral representation (`article2-v5.tex:246`)**:
   - *Compiled statement*: $N(E) = -\frac{4i}{h}\,E\,\mathcal{E}\bigl(i\sinh^{-1}(E/a^2)\,\big|\,\frac{a^4}{E^2}\bigr)$.
   - *Discrepancy & counterexample*: Under $x = |a|\sinh u$, $E^2 - a^2 x^2 = E^2(1 - \frac{a^4}{E^2}\sinh^2 u) = E^2(1 + \frac{a^4}{E^2}\sin^2(iu))$, matching $\mathcal{E}(i\alpha \mid m) = i\int_0^\alpha (1 - m\sin^2(iu))^{1/2}\,du$ only at negative parameter $m = -a^4/E^2$ (with prefactor $-\frac{4i}{2\pi\hbar} = -\frac{2i}{\pi\hbar}$). At $m = +a^4/E^2$, the imaginary-axis integral evaluates to $\int \sqrt{E^2 + a^4\sinh^2 u}\,du$, strictly exceeding the true action integral for all $a \ne 0, E > 0$ (`Papers.arxiv_2308_11648.incompleteEllipticEImag_paper_param_strictly_gt`, `incompleteEllipticEImag_paper_param_ne`, `semiclassicalStateCount_ne_v2_incompleteEllipticEImag`).
   - *Repair*: `Papers.arxiv_2308_11648.integral_phaseSpaceUpperBound_eq_incompleteEllipticEImag` and `Papers.arxiv_2308_11648.semiclassicalStateCount_eq_incompleteEllipticEImag`.

5. **False identity in complete elliptic integral definition Eq. (`CE-2`) (`article2-v5.tex:255–258`)**:
   - *Compiled statement*: $\mathcal{E}(u) = \int_0^{\frac{\pi}{2}} d\theta\,\sqrt{1 + \frac{E^2}{a^4}\sin^2\theta} \equiv \frac{2}{a^2}\,\mathcal{K}\left(-\frac{E^2}{a^4}\right)$.
   - *Discrepancy & counterexample*: The integral defines $\mathcal{E}(-E^2/a^4)$ (`Papers.arxiv_2308_11648.ellipticEParam_neg_sq_div_eq_integral`), not $\frac{2}{a^2}\mathcal{K}(-E^2/a^4) = T_E$. At $E = 0$, the integral equals $\pi/2$ while $\frac{2}{a^2}\mathcal{K}(0) = \pi/a^2$ (`Papers.arxiv_2308_11648.ellipticEParam_ne_classicalPeriod_at_zero` whenever $a^2 \ne 2$). Whenever $a^2 \ge 2$ and $E \ne 0$, $T_E < \pi/2 < \mathcal{E}(-E^2/a^4)$ (`classicalPeriod_lt_ellipticEParam_of_two_le_sq`, `ellipticEParam_ne_classicalPeriod_of_two_le_sq`), and for every $a \ne 0$ the two quantities diverge as $E \to \infty$ (`ellipticEParam_ne_classicalPeriod_eventually`).
   - *Repair*: `Papers.arxiv_2308_11648.ellipticEParam_neg_sq_div_eq_integral` separates the integral definition of $\mathcal{E}(-E^2/a^4)$ from `classicalPeriod a E`.

6. **Constant term in four-sector asymptotic limit Eq. (`lim-N-3`) (`article2-v5.tex:291–295`)**:
   - *Compiled statement*: With $N'_j(E) = \frac{1}{4}(N(E) + j - \frac{1}{2})$ for $j = 0,1,2,3$ (`lim-N-j`), taking $j = 3$ and $a^2 = 8\pi$ (at $\hbar = 1$) gives $\lim_{E\to\infty} N'_3(E) = \frac{E}{2\pi}(\log\frac{E}{2\pi} - 1) + \frac{7}{8}$ (`lim-N-3`).
   - *Discrepancy & counterexample*: Since $N(E) - \frac{2}{\pi}E(\ln(E/(2\pi)) - 1) \to 0$ as $E \to \infty$ (`Papers.arxiv_2308_11648.tendsto_semiclassicalStateCount_sub_asymptotic`), evaluating `lim-N-j` at $j = 3$ gives constant offset $\frac{3 - 1/2}{4} = \frac{5}{8}$ (`Papers.arxiv_2308_11648.tendsto_sectorStateCount_three_sub_five_eighths`) rather than $\frac{7}{8}$ (`tendsto_sectorStateCount_three_sub_seven_eighths` converges to $-1/4$, and `sectorStateCount_three_not_tendsto_seven_eighths` refutes convergence to $0$).
   - *Repair*: Replacing $j - 1/2$ with $j + 1/2$ in `lim-N-j` at $j = 3$ yields constant term $+7/8$ (`Papers.arxiv_2308_11648.tendsto_sectorStateCount_three_repaired_sub_seven_eighths`).

7. **Missing factor of $2$ in the Riemann–Siegel main sum (`article2-v5.tex:318, 325–326`)**:
   - *Compiled statement*: $Z(E) = \sum_{n=1}^{\lfloor\sqrt{E/(2\pi)}\rfloor} \mathrm{Re}\exp\bigl[i(\theta(E) - E\ln n) - \frac{1}{2}\ln n\bigr] + R(E)$ (and the asymptotic phase form at `article2-v5.tex:326`).
   - *Discrepancy*: The Riemann–Siegel approximate functional equation pairs the conjugate Dirichlet sums $\sum_{n \le N} n^{-1/2 - iE}$ and $\chi(1/2 + iE)\sum_{n \le N} n^{-1/2 + iE}$, giving prefactor $2$ in front of the cosine sum. For all sufficiently large $E$, omitting the factor of $2$ leaves $Z(E) - \sum_{n=1}^{\lfloor\sqrt{E/(2\pi)}\rfloor} n^{-1/2}\cos(\theta(E) - E\ln n) = \frac{1}{2} Z(E) + O(E^{-1/4})$ (`Papers.arxiv_2308_11648.exists_hardyZ_sub_sum_riemannSiegelSummand_sub_half_le`).
   - *Repair*: `Papers.arxiv_2308_11648.exists_hardyZ_sub_two_mul_sum_riemannSiegelSummand_le` ($|Z(E) - 2\sum_{n=1}^{\lfloor\sqrt{E/(2\pi)}\rfloor} \mathrm{riemannSiegelSummand}(E, n)| \le C E^{-1/4}$) and `Papers.arxiv_2308_11648.tendsto_hardyZ_sub_two_mul_sum_riemannSiegelSummand`.

*(Minor prose and speculation notes: `article2-v5.tex:264` writes $dE/dI$ and $dH/dI$ using the `v1` symbol $I$ in place of $S(a)$; `article2-v5.tex:334` Eq. `s0` writes $\mathrm{Re}\,\exp(i S(a)) = 0$ without the $\pi/\hbar$ factor needed for $\mathrm{Re}\,\exp(i\pi(n + 1/2)) = 0$ (`Papers.arxiv_2308_11648.bohrSommerfeld_s0_counterexample`, realizing $S(a) = 1/2$ for every $a \ne 0$); and `article2-v5.tex:341` Eq. `sn`—explicitly described by the authors at `article2-v5.tex:344` as empirical speculation—uses unscaled $S(n\sqrt{8\pi})$ whose phase diverges from `riemannSiegelPhaseApprox` (`tendsto_classicalAction_sub_riemannSiegelPhaseApprox_atTop`, `not_tendsto_classicalAction_sub_riemannSiegelPhaseApprox_zero`), whereas $\frac{\pi}{4} S(n\sqrt{8\pi})$ matches $\frac{E}{2}\ln\frac{E}{2\pi n^2} - \frac{E}{2}$ (`tendsto_scaled_classicalAction_sub_phase`) and $\pi N'_0(n\sqrt{8\pi}) = \frac{\pi}{4}S(n\sqrt{8\pi}) - \frac{\pi}{8}$ matches the full Riemann–Siegel phase including $-\pi/8$ (`tendsto_pi_mul_sectorStateCount_zero_sub_riemannSiegelPhaseApprox`).)*

### Section 4: Quantum Descriptions

8. **Parameter $\hbar$-rescaling (`article2-v5.tex:364`)**:
   - *Compiled statement*: To set $\hbar = 1$ while keeping $[\hat{x}, \hat{p}] = i\hbar$, the text scales $\hat{x} \to \sqrt{\hbar}\hat{x}$, $\hat{p} \to \sqrt{\hbar}\hat{p}$, $a \to \hbar a$, $E \to \hbar E$, $H \to \hbar^2 H$.
   - *Discrepancy & counterexample*: Homogeneity of $(x^2 + a^2)(p^2 + a^2)$ and $H_E = E^2 + a^4$ under $\hat{x} \mapsto \sqrt{\hbar}\hat{x}$, $\hat{p} \mapsto \sqrt{\hbar}\hat{p}$ requires $a \to \sqrt{\hbar}\,a$ rather than $a \to \hbar a$. Compiled $a \to \hbar a$ violates $H \mapsto \hbar^2 H$ for all $\hbar > 0$ with $\hbar \ne 1$ and $a \ne 0$ (`Papers.arxiv_2308_11648.compiled_rescaling_ne_real`, `Papers.arxiv_2308_11648.compiled_rescaling_ne_weylAlgebra`).
   - *Repair*: `Papers.arxiv_2308_11648.algH1_rescaling` and `Papers.arxiv_2308_11648.energy_rescaling` using $a_{\mathrm{old}} = \sqrt{\hbar}\,a$.

9. **Sign of $a^2$ in ladder operator $B$ (`article2-v5.tex:396`, Eqs. `B`, `H-5`, `H1-H4,5`)**:
   - *Compiled statement*: $B \equiv \frac{1}{2}(\hat{x}\hat{p} + \hat{p}\hat{x}) + ia(\hat{x} - \hat{p}) - a^2$ is claimed to satisfy $H''_1 = \frac{1}{2}(B B^\dagger + B^\dagger B) = H_1 + \frac{3}{4}$.
   - *Discrepancy & counterexample*: Expanding $\frac{1}{2}(B B^\dagger + B^\dagger B)$ gives $H_1 + \frac{3}{4} - 2a^2(\hat{x}\hat{p} + \hat{p}\hat{x})$ (`Papers.arxiv_2308_11648.algH1DoublePrime_sub_eq`), which fails to equal $H_1 + \frac{3}{4}$ on Schwartz space `𝓢(ℝ, ℂ)` for every $a \ne 0$, witnessed explicitly on the Gaussian $e^{-x^2/2}$ (`Papers.arxiv_2308_11648.algH1DoublePrime_schwartz_ne`, `algH1DoublePrime_gaussian_ne`).
   - *Repair*: `Papers.arxiv_2308_11648.algBCorr` with $+a^2$ satisfies $H''_{1,\mathrm{corr}} = H_1 + \frac{3}{4}$ (`Papers.arxiv_2308_11648.algH1DoublePrimeCorr_eq`).

10. **Intermediate Form III eigenvalue ODE (`article2-v5.tex:492`, Eq. `eq:3`)**:
    - *Compiled statement*: $\sqrt{x^2 + a^2}\frac{d^2}{dx^2}\bigl(\sqrt{x^2 + a^2}\,\psi_3(x)\bigr) + (E^2 + a^4)\psi_3(x) = 0$.
    - *Discrepancy & counterexample*: From $H_3 \psi_3 = \sqrt{x^2 + a^2}\bigl(-\frac{d^2}{dx^2} + a^2\bigr)\bigl(\sqrt{x^2 + a^2}\psi_3\bigr) = (E^2 + a^4)\psi_3$, moving the $a^2(x^2 + a^2)\psi_3$ term to the right leaves $(E^2 + a^4) - a^2(x^2 + a^2) = E^2 - a^2 x^2$, not $E^2 + a^4$. Whenever $a \ne 0$ and $\psi_3(x) \ne 0$, compiled Eq. (`eq:3`) evaluates to $a^2(x^2 + a^2)\psi_3(x) \ne 0$ (`Papers.arxiv_2308_11648.odeForm3Paper_counterexample`, with smooth explicit witness `Papers.arxiv_2308_11648.odeForm3Paper_witness`).
    - *Repair*: `Papers.arxiv_2308_11648.odeForm3` with $+(E^2 - a^2 x^2)\psi_3$, proved equivalent to $H_3\psi_3 = (E^2 + a^4)\psi_3$ (`qHam3_eigen_iff_odeForm3`) and Eq. (`eq:3-1`) (`odeForm3_iff_odeForm3Reduced`).

### Section 5: Schrödinger Forms and Mathieu Functions

11. **Mass and potential conventions in the Mathieu equation (`article2-v5.tex:721`, Eq. `Mathieu`)**:
    - *Compiled statement*: The prose describes $y''(w) + (c - 2q\cos(2w))y(w) = 0$ as "the Schrödinger equation with unit mass and periodic potential $2\cos 2w$".
    - *Discrepancy & counterexample*: In units $\hbar = 1$, a unit-mass Schrödinger equation has kinetic term $-\frac{1}{2}y''$, whereas $-y'' + 2q\cos(2w)y = c y$ has half-unit mass and potential $2q\cos(2w)$. At $c = 0, q = 1, w = 0$, the unit-mass kinetic prefactor $-\frac{1}{2}$ fails for $\mathcal{M}c(0, 1, w)$ (`Papers.arxiv_2308_11648.mathieu_unit_mass_two_cos_counterexample`).

12. **Equation reference and analytic-continuation parameter map (`article2-v5.tex:725`)**:
    - *Compiled statement*: The prose states that Eq. (`3-3`) relates to Eq. (`Mathieu`) via $w = i u$, $a^4 = q$, $E^2 = c$.
    - *Discrepancy & counterexample*: The analytic continuation connects Eq. (`2-2`) (Form II, not Eq. `3-3` whose potential $V_3(0) = -\frac{1}{2} \ne 0 = V_2(0)$) to Eq. (`Mathieu`), and under $f(u) = y(iu)$ the ODE $f'' + (-c + 2q + 4q\sinh^2 u)f = 0$ matches $f'' + (E^2 - a^4\sinh^2 u)f = 0$ only when $c = -(E^2 + a^4/2)$ and $q = -a^4/4$. Both $V_3(0) \ne V_2(0)$ and failure of `(c, q) = (E^2, a^4)` are proved in `Papers.arxiv_2308_11648.mathieu_continuation_param_counterexample`.

13. **Simultaneous vs. disjunctive boundary condition at $+\infty$ (`article2-v5.tex:739–740`, Eq. `m-sc-bound`)**:
    - *Compiled statement*: $\varphi_2^-(\infty) = \mathcal{M}s(-E^2 - \frac{a^4}{2}, -\frac{a^4}{4}, i\infty) = \varphi_2^+(\infty) = \mathcal{M}c(-E^2 - \frac{a^4}{2}, -\frac{a^4}{4}, i\infty) = 0$.
    - *Discrepancy & counterexample*: For $a \ne 0$ and any $E \in \mathbb{R}$, the even and odd fundamental solutions have constant Wronskian `1` (`Papers.arxiv_2308_11648.wronskian_form2Mathieu`) and therefore can never both tend to $0$ as $u \to +\infty$ or both lie in $L^2(\mathbb{R})$ (`Papers.arxiv_2308_11648.not_both_form2Mathieu_tendsto_zero`, `not_both_form2Mathieu_memLp`).
    - *Repair*: An energy $E^2 + a^4$ admits a nontrivial $C^2 \cap L^2(\mathbb{R})$ Form II eigenfunction if and only if *either* $\varphi_2^+(u) \to 0$ *or* $\varphi_2^-(u) \to 0$ as $u \to +\infty$ (`Papers.arxiv_2308_11648.qHam2_eigen_iff_tendsto_form2Mathieu`), and every $L^2(\mathbb{R})$ eigenspace is one-dimensional (`qHam2_eigenspace_linearDependent`).

*(Minor prose/caption notes: at `article2-v5.tex:744`, the prose repeats $\mathcal{M}s$ for $\varphi_2^+$ whereas Eq. (`psi-2c`) at `article2-v5.tex:732` correctly writes $\mathcal{M}c$ (`form2MathieuEven_ne_form2MathieuOdd`); the Figure 5 caption at `article2-v5.tex:750` swaps `(a)` and `(b)` relative to `article2-v5.tex:745` and `even.pdf` / `odd.pdf`; and `article2-v5.tex:768` refers to `Eq. (eq:1-2)` where `Eq. (2-2)` for Form II is intended.)*
