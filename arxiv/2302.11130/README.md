# Physically Consistent Models for Intelligent Reflective Surface-assisted Communications under Mutual Coupling and Element Size Constraint

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the electromagnetic mutual coupling model, multi-port circuit channel
model, Wirtinger achievable-rate gradient derivation, and projected gradient ascent phase-shifter
optimization from Mohamed Akrout, Faouzi Bellili, Amine Mezghani, and Josef A. Nossek,
*"Physically Consistent Models for Intelligent Reflective Surface-assisted Communications under
Mutual Coupling and Element Size Constraint"* (`arXiv:2302.11130v1`).

## Formalization Notes

The notes below record mathematical statement discrepancies observed in the compiled source of
Mohamed Akrout, Faouzi Bellili, Amine Mezghani, and Josef A. Nossek, *"Physically Consistent Models
for Intelligent Reflective Surface-assisted Communications under Mutual Coupling and Element Size
Constraint"* (`arXiv:2302.11130v1`, `main.tex`), together with their formal resolution in Lean 4.

### 1. Missing Hermitian Conjugate on $\bm{Q}$ in Section IV Eq. (15c)

- **Source location**: Section IV, Eq. (15c) (`\label{eq:grad-expression-variables}`,
  `main.tex` line 308).
- **Compiled statement**: Section IV defines
  $$\bm{D} = \mathbf{I} + \bm{A}\bm{R}_{\mathrm{T}}\bm{A}^{\mathsf{H}} -
  \bm{A}\bm{R}_{\mathrm{T}}\bm{C}^{\mathsf{H}}\bm{Q}\bm{B}^{\mathsf{H}}$$
  without a Hermitian conjugate on $\bm{Q} = (\mathrm{diag}(\bm{z}_{\mathrm{IRS}}) +
  \bm{Z}_{\mathrm{S}})^{-1}$.
- **Note**: Expanding $\mathbf{I} + \bm{H}\bm{R}_{\mathrm{T}}\bm{H}^{\mathsf{H}}$
  for $\bm{H} = \bm{A} - \bm{B}\bm{Q}\bm{C}$ yields
  $$\mathbf{I} + \bm{H}\bm{R}_{\mathrm{T}}\bm{H}^{\mathsf{H}} =
  \mathbf{I} + \bm{A}\bm{R}_{\mathrm{T}}\bm{A}^{\mathsf{H}} -
  \bm{A}\bm{R}_{\mathrm{T}}\bm{C}^{\mathsf{H}}\bm{Q}^{\mathsf{H}}\bm{B}^{\mathsf{H}} -
  \bm{B}\bm{Q}\bm{C}\bm{R}_{\mathrm{T}}(\bm{A} - \bm{B}\bm{Q}\bm{C})^{\mathsf{H}},$$
  which requires $\bm{Q}^{\mathsf{H}}$ in $\bm{D}$ (as correctly written in Appendix I,
  `main.tex` line 396) in order for $\mathbf{I} + \bm{H}\bm{R}_{\mathrm{T}}\bm{H}^{\mathsf{H}} =
  \bm{D} + \bm{B}\bm{Q}\bm{E}$ to hold. When the direct link vanishes ($\bm{Z}_{\mathrm{RT}} =
  \mathbf{0}$, hence $\bm{A} = \mathbf{0}$, as in Section V), both expressions reduce to
  $\mathbf{I}$. When $\bm{A} \ne \mathbf{0}$ and $\bm{Q}^{\mathsf{H}} \ne \bm{Q}$, Eq. (15c)
  differs from $\bm{D}$ by $\bm{A}\bm{R}_{\mathrm{T}}\bm{C}^{\mathsf{H}}(\bm{Q}^{\mathsf{H}} -
  \bm{Q})\bm{B}^{\mathsf{H}}$.
- **Formalization & counterexample**:
  - `Papers.arxiv_2302_11130.matrixD` formalizes the corrected expression from Appendix I line 396,
    and `Papers.arxiv_2302_11130.signalPlusNoiseMatrix_eq_matrixD_add_mul` proves
    $\mathbf{I} + \bm{H}\bm{R}_{\mathrm{T}}\bm{H}^{\mathsf{H}} = \bm{D} + \bm{B}\bm{Q}\bm{E}$.
  - `Papers.arxiv_2302_11130.matrixDSecIV` records Eq. (15c) as printed,
    `Papers.arxiv_2302_11130.matrixDSecIV_eq_matrixD_of_auxMatrixA_zero` proves equality when
    $\bm{A} = \mathbf{0}$,
    `Papers.arxiv_2302_11130.matrixDSecIV_add_ne_signalPlusNoiseMatrix_of_chuImpedance` gives a
    concrete counterexample on a passive Chu CMS antenna element ($a, c, R, f > 0$,
    $z_{\mathrm{IRS},0} = \mathrm{j}X_0$ with $X_0 \le 0$, $\bm{A} = \bm{B} = \bm{C} =
    \bm{R}_{\mathrm{T}} = \mathbf{I}_1$) where $\bm{Q}$ is invertible yet
    $\bm{D}_{\mathrm{SecIV}} + \bm{B}\bm{Q}\bm{E} \ne \mathbf{I} +
    \bm{H}\bm{R}_{\mathrm{T}}\bm{H}^{\mathsf{H}}$, and
    `Papers.arxiv_2302_11130.matrixDSecIV_add_ne_signalPlusNoiseMatrix_of_chuCircuit`
    establishes the corresponding failure for the full matched multi-port circuit realization
    ($\bm{Z}_{\mathrm{G}} = \bm{Z}_{\mathrm{T}} = \bm{Z}_{\mathrm{L}} = \bm{Z}_{\mathrm{R}} =
    R_0 \mathbf{I}_1$, $\bm{Z}_{\mathrm{RT}} = \bm{Z}_{\mathrm{RS}} = \bm{Z}_{\mathrm{ST}} =
    \mathbf{I}_1$).

### 2. Missing Complex Conjugate in Appendix I Gradient Formula (Eq. (21), Line 436)

- **Source location**: Appendix I (`\label{appendix:gradient-derivation}`, Eq. (21)
  at `main.tex` lines 430–438, specifically line 436), compared with Section IV, Eq. (14)
  (`\label{eq:grad-expression}`, `main.tex` lines 297–301) and Eq. (16)
  (`\label{eq:gradient-ascent}`, `main.tex` lines 315–317).
- **Compiled statement**: Section IV, Eq. (14) (`main.tex` line 299) states
  $$\nabla_{\bm{z}_{\mathrm{IRS}}} C(\bm{z}_{\mathrm{IRS}}) =
  \mathrm{diag}\big(\bm{Q}(\bm{z}_{\mathrm{IRS}})\bm{P}(\bm{z}_{\mathrm{IRS}})\big)^*,$$
  whereas Appendix I Eq. (21) (`main.tex` line 436) concludes with
  $$\nabla_{\bm{z}_{\mathrm{IRS}}} C(\bm{z}_{\mathrm{IRS}}) =
  \mathrm{diag}\big(\bm{Q}\bm{P}\big)$$
  omitting the entrywise complex conjugate $(\cdot)^*$.
- **Mathematical discrepancy & counterexample**: In Appendix I, Eq. (20) (`main.tex` lines
  416–424), the $k$-th entry of $\mathrm{diag}(\bm{Q}\bm{P})$ is the holomorphic Wirtinger
  derivative $\frac{\partial C(\bm{z}_{\mathrm{IRS}})}{\partial z_{\mathrm{IRS},k}}$. Since
  $C : \mathbb{C}^{N_{\mathrm{S}}} \to \mathbb{R}$ is real-valued,
  $\mathrm{d}C = 2\Re\{\mathrm{diag}(\bm{Q}\bm{P})^{\mathsf{T}}\mathrm{d}\bm{z}_{\mathrm{IRS}}\}
  = 2\Re\{\langle \mathrm{d}\bm{z}_{\mathrm{IRS}}, \mathrm{diag}(\bm{Q}\bm{P})^*\rangle\}$, so the
  conjugate Wirtinger gradient $\frac{\partial C}{\partial \bm{z}_{\mathrm{IRS}}^*}$ used in
  Section IV Eq. (14) and Eq. (16) is $\mathrm{diag}(\bm{Q}\bm{P})^*$, not
  $\mathrm{diag}(\bm{Q}\bm{P})$. On any passive single-element Chu CMS system ($N_{\mathrm{T}} =
  N_{\mathrm{S}} = N_{\mathrm{R}} = 1$, $a, c, R, f > 0$, $\bm{z}_{\mathrm{IRS}} = \mathbf{0}$,
  $\bm{A} = \mathbf{0}$, $\bm{B} = \bm{C} = \bm{R}_{\mathrm{T}} = \mathbf{I}_1$),
  $Z_{\mathrm{Chu}}(f)$ has strictly positive real part (`re_chuImpedance_pos`) and strictly
  negative imaginary part (`im_chuImpedance_neg`), giving $(\bm{Q}\bm{P})_{0,0} =
  -\log_2(e)\,(|Z_{\mathrm{Chu}}(f)|^2 + 1)^{-1} Z_{\mathrm{Chu}}(f)^{-1}$ with strictly
  **negative** imaginary part (since $\Im\{Z_{\mathrm{Chu}}(f)^{-1}\} > 0$ and the real prefactor
  is strictly negative), whereas $(\mathrm{diag}(\bm{Q}\bm{P})^*)_0$ has strictly **positive**
  imaginary part; hence $\mathrm{diag}(\bm{Q}\bm{P})_0 \ne (\mathrm{diag}(\bm{Q}\bm{P})^*)_0$.
- **Formalization & counterexample**:
  - `Papers.arxiv_2302_11130.wirtingerDerivativeVec` defines $\mathrm{diag}(\bm{Q}\bm{P})$ and
    `Papers.arxiv_2302_11130.wirtingerDeriv_achievableRate_basisVec` proves it equals the
    holomorphic Wirtinger derivative `TauCeti.wirtingerDeriv` (Appendix I, Eq. (20)).
  - `Papers.arxiv_2302_11130.conjugateGradientVec` defines $\mathrm{diag}(\bm{Q}\bm{P})^*$ and
    `Papers.arxiv_2302_11130.conjWirtingerDeriv_achievableRate_basisVec` proves it equals the
    conjugate Wirtinger derivative `TauCeti.conjWirtingerDeriv` (Section IV, Eq. (14)).
  - `Papers.arxiv_2302_11130.wirtingerDerivativeVec_ne_conjugateGradientVec_of_chuImpedance`
    proves on the single-element Chu CMS system that
    $\Im\{\mathrm{diag}(\bm{Q}\bm{P})_0\} < 0$,
    $\Im\{(\mathrm{diag}(\bm{Q}\bm{P})^*)_0\} > 0$, and the two derivative vectors (and
    corresponding `TauCeti.wirtingerDeriv` / `TauCeti.conjWirtingerDeriv` values) are distinct.

### 3. Additional Minor Editorial Notes

- **Effective step size on purely reactive loads**: For purely imaginary loads
  $\bm{z}_{\mathrm{IRS}} = \mathrm{j}\bm{X}$ ($\bm{X} \in \mathbb{R}^{N_{\mathrm{S}}}$), the exact
  real partial derivative is $\frac{\partial C(\mathrm{j}\bm{X})}{\partial X_k} =
  2\Im\{(\mathrm{diag}(\bm{Q}\bm{P})^*)_k\}$
  (`Papers.arxiv_2302_11130.deriv_achievableRate_pureReactanceVec`), so the projected gradient
  ascent step $\bm{z}_{\mathrm{IRS}}^{t+1} = \bm{z}_{\mathrm{IRS}}^t +
  \mathrm{j}\alpha\Im\{\mathrm{diag}(\bm{Q}\bm{P})^*\}$ in Section IV, Eq. (16) (`main.tex`
  line 316) corresponds to real gradient ascent on $\bm{X}$ with effective step size $\alpha / 2$
  (`Papers.arxiv_2302_11130.gradientAscentStep_pureReactanceVec_eq_deriv`).
- **Multi-path steering-vector notation in Section III-A Eq. (5) (`main.tex` lines 240, 248)**:
  line 240 prints $\bm{a}_{\mathrm{X}}^{\mathsf{T}}(\theta_{\mathrm{T},\ell})$ instead of
  $\bm{a}_{\mathrm{X}}^{\mathsf{T}}(\theta_{\mathrm{X},\ell})$, and line 248 prints
  $\bm{a}_{\mathrm{Y}}(\theta_{\mathrm{Y}},\ell)$ without ${}^{\mathsf{T}}$, with a comma before
  $\ell$, and with $\theta_{\mathrm{Y}.\ell}$ in the first exponential component.
  `Papers.arxiv_2302_11130.multipathTransimpedance` uses the intended angles
  $\theta_{\mathrm{X},\ell}$ and $\theta_{\mathrm{Y},\ell}$ uniformly.
- **Port-dimension notation in Section III-B Eq. (8) and Fig. 4 (`main.tex` line 260,
  `figs/multiport-mimo-IRS.tex` lines 24, 31)**: Eq. (8) writes $\mathbf{I}_M$ in place of
  $\mathbf{I}_{N_{\mathrm{R}}}$ (cf. Eq. (10a) at line 273), and Fig. 4 labels the last
  transmit and receive port currents $i_{\mathrm{T},N}$ and $i_{\mathrm{R},M}$ using $(N, M)$
  shorthand for $(N_{\mathrm{T}}, N_{\mathrm{R}})$. The formalization parameterizes over arbitrary
  finite index types `ιT`, `ιS`, and `ιR` (`Papers.arxiv_2302_11130.channelMatrix`).
- **Intermediate sign in Appendix I Eq. (20) (`main.tex` line 421)**: the second line of
  Eq. (20) substitutes $\frac{\partial \bm{Q}}{\partial z_{\mathrm{IRS},k}}$
  next to $-\log_2(e)$ as $\bm{Q}\bm{e}_k\bm{e}_k^{\mathsf{T}}\bm{Q}$ without the minus sign from
  Lemma 1 ($\frac{\partial \bm{Q}}{\partial z_{\mathrm{IRS},k}} =
  -\bm{Q}\bm{e}_k\bm{e}_k^{\mathsf{T}}\bm{Q}$), whereas lines 422–427 retain the single overall
  minus sign in $\bm{P} \triangleq -\log_2(e)(\bm{E}(\bm{B}\bm{Q}\bm{E} + \bm{D})^{-1}\bm{B})\bm{Q}$.
  Both Lemma 1 (`Papers.arxiv_2302_11130.deriv_matrixQ_update`) and `matrixP` carry the exact
  signs.
- **Typographical spellings in `main.tex`**: `"phase shiters"` in the abstract (`main.tex` line 66)
  and `"Physsically consistent models..."` in the Section III heading (`main.tex` line 172).

## Source & Attribution

- **Title**: *Physically Consistent Models for Intelligent Reflective Surface-assisted Communications under Mutual Coupling and Element Size Constraint*
- **Author(s)**: Mohamed Akrout, Faouzi Bellili, Amine Mezghani, Josef A. Nossek
- **Copyright & Source Notices**: Copyright © 2023 Mohamed Akrout, Faouzi Bellili, Amine Mezghani, Josef A. Nossek (retained under CC BY 4.0). Verbatim acknowledgment notice from `main.tex` line 55: *"This work was supported by the Discovery Grants Program of the Natural Sciences and Engineering Research Council of Canada (NSERC) and Futurewei Technologies."*
- **Source**: https://arxiv.org/abs/2302.11130 (`arXiv:2302.11130v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized definitions, circuit derivations, matrix identities, Wirtinger calculus theorems,
resolvent invertibility results, and gradient-ascent theorems are proved in Lean 4 **under standard
Lean axioms** (`propext`, `Classical.choice`, and `Quot.sound`), with zero `sorry`s and zero custom
axioms or external megatheorems.

- **Upstream library integration**: Reuses canonical `Mathlib`, `TauCeti`, and `PaperLib`
  formalizations, including `PaperLib.InformationTheory.GaussianMIMO.Channel`
  (`InformationTheory.mimoInstCapacity`), `PaperLib.Analysis.Matrix.HermitianLogDet`
  (`Matrix.PosDef.re_det_le_of_sub_posSemidef`), `PaperLib.Analysis.Matrix.Wirtinger`
  (`Matrix.wirtingerGrad`, `Matrix.conjWirtingerGrad`),
  `PaperLib.AlgebraicGeometry.HodgeStructure.SiegelSpace.Basic` (`Matrix.IsSiegelUpperHalf`),
  `PaperLib.LinearAlgebra.Matrix.DiagDominant` (`Matrix.IsStrictlyRowDiagDominant`), and
  `TauCeti` (`TauCeti.wirtingerDeriv`, `TauCeti.conjWirtingerDeriv`, `Matrix.hasFDerivAt_det`).
- **Formalized mathematical content**: Sections I-C, II-A, II-B, III, III-A, III-B, IV, the three
  evaluation regimes and physical Chu CMS system model of Section V, and Appendix I of
  `arXiv:2302.11130v1`.
- **Empirical simulation plots**: Section V (`\label{sec:results}`, Fig. 6) also presents numerical
  Monte Carlo plots across $8 \times 8$ to $27 \times 27$ IRS grids; the formalization captures the
  exact matched-impedance channel reduction, the three evaluation regimes (coupled, decoupled, and
  mismatched), strict first-order rate ascent, and concrete multi-element Chu CMS system
  instantiations rather than running stochastic numerical simulations.

## Module Structure

- [`Papers/arxiv_2302_11130/`](Papers/arxiv_2302_11130/): top-level module exporting the four
  formalization modules.
- [`MutualCoupling.lean`](Papers/arxiv_2302_11130/MutualCoupling.lean):
  - Section I-C matrix notations ($\mathrm{diag}(\bm{A})$, $\bm{A}^*$) and free-space wavenumber
    equivalence $k_0 = \omega\sqrt{\epsilon\mu} = \frac{2\pi}{\lambda}$.
  - Section II-A Chu canonical minimum scattering (CMS) $\mathrm{TM}_1$ equivalent ladder circuit
    ($C = a/(cR)$, $L = aR/c$, Fig. 2), KVL/KCL derivation, closed-form input impedance
    $Z_{\mathrm{Chu}}(f)$ (Eq. (1)), strict positivity of radiation resistance
    $\Re\{Z_{\mathrm{Chu}}(f)\} > 0$, and strict negativity of capacitive reactance
    $\Im\{Z_{\mathrm{Chu}}(f)\} < 0$.
  - Section II-B pairwise mutual coupling impedance $\mathcal{MC}(d, \beta, \gamma)$ (Eq. (2),
    Fig. 3), electromagnetic reciprocity $Z_{\mathrm{TR}} = Z_{\mathrm{RT}}$, and IRS mutual
    impedance matrix $\bm{Z}_{\mathrm{S}}$ on arbitrary and 2D planar grids.
  - Section III-A multi-path transimpedance matrix $\bm{Z}_{\mathrm{YX}}^{\mathrm{MP}}(f)$
    (Eq. (5)), phase shift $\phi$, and array steering vectors.
- [`ChannelModel.lean`](Papers/arxiv_2302_11130/ChannelModel.lean):
  - Section III $(N_{\mathrm{T}} + N_{\mathrm{S}} + N_{\mathrm{R}})$-port network Ohm's law
    (Eq. (3), Figs. 4–5), reciprocity characterization of $\bm{Z}_{\mathrm{MIMO}}^{\mathrm{IRS}}$,
    Frobenius norm reciprocity, and far-field unilateral approximation (Eqs. (4a)–(4c)).
  - Section III-B end-to-end input-output relation $\bm{v}_{\mathrm{L}} = \bm{H}\bm{v}_{\mathrm{G}}$
    derived from multi-port circuit equations (Eqs. (7)–(8)), IRS diagonal load matrix
    $\bm{Z}_{\mathrm{IRS}} = \mathrm{diag}(\bm{z}_{\mathrm{IRS}})$ (Eq. (9)), auxiliary matrices
    $\bm{A}, \bm{B}, \bm{C}$ and reduced channel $\bm{H}(\bm{z}_{\mathrm{IRS}})$ (Eqs. (10)–(11)),
    Section V matched-impedance specialization, isotropic transmit covariance $\bm{R}_{\mathrm{T}}$,
    and achievable rate $C(\bm{z}_{\mathrm{IRS}})$ (Eq. (12)) with nonnegativity and bridges to
    `InformationTheory.mimoInstCapacity`.
- [`WirtingerGradient.lean`](Papers/arxiv_2302_11130/WirtingerGradient.lean):
  - Appendix I Lemma 1 ($\frac{\partial \bm{Q}}{\partial z_{\mathrm{IRS},k}} =
    -\bm{Q}(\bm{e}_k\bm{e}_k^{\mathsf{T}})\bm{Q}$) and Jacobi's determinant derivative formula.
  - Signal-plus-noise determinant expansion $C(\bm{z}_{\mathrm{IRS}}) =
    \log_2 \det(\bm{D} + \bm{B}\bm{Q}\bm{E})$ (Eqs. (17)–(18)) and affine log-det matrix
    derivative identity (Appendix I line 409).
  - Full real Fréchet derivative and multivariable/coordinate Wirtinger derivatives
    (`Matrix.wirtingerGrad`, `Matrix.conjWirtingerGrad`, `TauCeti.wirtingerDeriv`, and
    `TauCeti.conjWirtingerDeriv`) of $C(\bm{z}_{\mathrm{IRS}})$ yielding
    $\mathrm{diag}(\bm{Q}\bm{P})$ and $\nabla_{\bm{z}_{\mathrm{IRS}}} C(\bm{z}_{\mathrm{IRS}}) =
    \mathrm{diag}(\bm{Q}\bm{P})^*$ (Eq. (14) and Eqs. (20)–(21)).
- [`PhaseShiftOptimization.lean`](Papers/arxiv_2302_11130/PhaseShiftOptimization.lean):
  - Concrete Chu CMS antenna counterexamples comparing Section IV Eq. (15c) with Appendix I
    line 396 (`matrixDSecIV_add_ne_signalPlusNoiseMatrix_of_chuImpedance` and circuit-realized
    `matrixDSecIV_add_ne_signalPlusNoiseMatrix_of_chuCircuit`) and comparing Appendix I Eq. (21)
    (line 436) against Section IV Eq. (14)
    (`wirtingerDerivativeVec_ne_conjugateGradientVec_of_chuImpedance`).
  - Passive reciprocal IRS resolvent invertibility via `Matrix.IsSiegelUpperHalf` and
    `Matrix.IsStrictlyRowDiagDominant`.
  - Exact real partial derivative $\frac{\partial C(\mathrm{j}\bm{X})}{\partial X_k} =
    2\Im\{(\mathrm{diag}(\bm{Q}\bm{P})^*)_k\}$, projected gradient ascent step (Eq. (16)), and
    first-order strict rate ascent (`exists_pos_achievableRate_lt_gradientAscentStep`).
  - Section V coupled, decoupled, and mismatched evaluation scenarios (`scenario1Rate`,
    `scenario2Rate`, `scenario3MismatchedRate`), joint intended-domain non-vacuity on a coupled
    $2 \times 1$ planar Chu CMS IRS-assisted MIMO system (`chuSystem_nonvacuity`), and a concrete
    strict ascent witness (`exists_strictAscent_chuSystem`).
