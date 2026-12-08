# Lean 4 Formalization of `arXiv:2308.10887`: A $T(L)$ Theorem for Calderón–Zygmund Operators in $\mathrm{BMO}(\mathbb{R}^d)$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization of Andrei V. Vasin,
*"A T(L) theorem for the Calderón–Zygmund operators in $\mathrm{BMO}(\mathbb{R}^d)$"*
(`arXiv:2308.10887v1`), proved strictly under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) with zero external `megatheorem` axioms.

## Source & Attribution

- **Title**: *A T(L) theorem for the Calderón–Zygmund operators in $\mathrm{BMO}(\mathbb{R}^d)$*
- **Author(s)**: Andrei Vasin
- **Copyright**: Copyright © 2023 Andrei Vasin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.10887 (`arXiv:2308.10887v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

All compiled definitions, constructions, lemmas, propositions, theorems, corollaries, and sharpness
examples in `main.tex` are formalized under standard Lean axioms:

- **Normed $\mathrm{BMO}(\mathbb{R}^d)$ and $\mathrm{LMO}(\mathbb{R}^d)$**: axis-parallel cubes
  $Q(c, \ell)$, equivalence with `TauCeti.MemBMO`, the quotient Banach space `NormedBMO d` with
  reference-cube norm equivalence (§1.2), minimal enclosing cubes $\widetilde{Q}$, logarithmic
  distance $L(Q)$, and $\mathrm{LMO}(\mathbb{R}^d)$ (§1.4).
- **Calderón–Zygmund operators on $\mathrm{BMO}(\mathbb{R}^d)$**: localized operators $T_Q$ on
  $L^\infty$ and $\mathrm{BMO}$, Lemma 2.1, dyadic cocycle gluing for the global representative
  $\widetilde{T}$, unit-cube average control, and continuous linear extension
  `tildeCZOpCLM : NormedBMO d →L[ℝ] NormedBMO d` (§1.3, §2.1–§2.3).
- **$T(L)$ Theorem and Corollary 2.2**: full equivalence `(i) ↔ (ii) ↔ (iii) ↔ (ĩ)` (§1.4
  Theorem 1.1, §2.3 Corollary 2.2, §3.1–§3.2 Lemmas 3.1–3.2), plus the classical homogeneous
  estimate (1) when $\widetilde{T} 1 = \mathrm{const}$.
- **First Calderón commutators and sharpness**: construction of the $L^2(\mathbb{R})$ extension via
  the antisymmetric David–Journé $T(1)$ theorem (`H(A') ∈ BMO`), Lemma 4.1
  ($\mathcal{C}_{A,Q} 1 = \mathcal{H}_Q A' + C(Q)$), $\mathcal{H}_Q 1 = 0$, dyadic logarithmic
  summability (eq. (16)), Theorem 1.2 (proved in both $\pi^{-1}$-normalized and raw-kernel
  normalizations), and §4.2 sharpness for $A(x) = |x|$ showing
  $\mathcal{C}_{|\cdot|} 1 \notin \mathrm{LMO}(\mathbb{R})$, unboundedness on $\mathrm{BMO}(\mathbb{R})$,
  and $(|x|)' \notin \mathrm{LMO}(\mathbb{R})$.
- **Source discrepancy note (§2.3, `main.tex:402`)**: the printed rank-one perturbation formula
  for $Tf - \widetilde{T}f$ on $Q_0$ omits cancellation of $f_{2Q_0}$ and fails even for
  integrable Calderón–Zygmund kernels (`not_vasin_perturbation_formula`). The sharp repaired identity
  is proved in `ae_sub_tildeCZOp_eq_integral`; see [Formalization Notes](#formalization-notes) (no downstream results
  depend on line 402).

## Module Map

| Module | Contents |
| :--- | :--- |
| [`Papers/arxiv_2308_10887/`](Papers/arxiv_2308_10887/) | Root export importing all 18 paper modules |
| [`CubeBMO.lean`](Papers/arxiv_2308_10887/CubeBMO.lean) | Axis-parallel cubes, `cubeAvg`, `cubeOsc`, `MemCubeBMO`, `TauCeti.MemBMO` equivalence, nested drift, local $L^2$ John–Nirenberg |
| [`NormedBMO.lean`](Papers/arxiv_2308_10887/NormedBMO.lean) | `cubeBMONormAt`, `cubeBMONorm`, reference-cube equivalence, Banach space `NormedBMO d`, `NormedBMO.liftCLM` |
| [`LMOSpace.lean`](Papers/arxiv_2308_10887/LMOSpace.lean) | Minimal enclosing cube $\widetilde{Q}$, `cubeLogDist` $L(Q)$, `lmoSeminorm`, `MemLMO`, average bound (13), dyadic summability (16), dyadic subcubes |
| [`LMOLogFunctions.lean`](Papers/arxiv_2308_10887/LMOLogFunctions.lean) | Localized $L^2$ oscillation on $2Q$ for `MemLMO`, `logNormFun` $\log\|x\|$, `logDiffFun` $\log_{s,-s}$, Lemmas 3.1–3.2 |
| [`CalderonZygmundBMO.lean`](Papers/arxiv_2308_10887/CalderonZygmundBMO.lean) | `IsVasinCZKernel`, `IsVasinCZOperator`, $T_Q$ on $L^\infty$ and $\mathrm{BMO}$, Lemma 2.1 |
| [`CalderonZygmundTilde.lean`](Papers/arxiv_2308_10887/CalderonZygmundTilde.lean) | Cocycle gluing, `tildeCZOp`, `opBMOSeminorm`, unit-cube average bound, §2.3 repaired identity & counterexample |
| [`TLTheorem.lean`](Papers/arxiv_2308_10887/TLTheorem.lean) | `opLMOSeminorm`, `tlTheorem_tfae` (Theorem 1.1), constant-$T(1)$ bound (1), `tildeCZOpCLM`, `corollary_2_2_tfae` |
| [`HilbertTransformSmooth.lean`](Papers/arxiv_2308_10887/HilbertTransformSmooth.lean) | Calderón commutator kernels (`calderonCommutatorKernel`, raw kernel), standard kernel estimates, `hilbertSmoothApply` |
| [`HilbertOfDerivBMO.lean`](Papers/arxiv_2308_10887/HilbertOfDerivBMO.lean) | Scale-glued canonical representative `hilbertOfDeriv` for $H(A')$ and `TauCeti.MemBMO` membership |
| [`CalderonCommutatorDist.lean`](Papers/arxiv_2308_10887/CalderonCommutatorDist.lean) | Hilbert transform of $\mathbf{1}_{[a,b]}$, `calderonCommutatorDistOp`, antisymmetry, off-diagonal kernel rep, weak boundedness |
| [`CalderonCommutatorIBP.lean`](Papers/arxiv_2308_10887/CalderonCommutatorIBP.lean) | Improper-ray and cutoff integration-by-parts identities for $H(A')$ and `hilbertSmoothApply` |
| [`CalderonCommutatorT1.lean`](Papers/arxiv_2308_10887/CalderonCommutatorT1.lean) | Localized $T(1) = H(A')$ pairing identity and `hasT1InBMO_calderonCommutatorDistOp` |
| [`CalderonCommutatorL2.lean`](Papers/arxiv_2308_10887/CalderonCommutatorL2.lean) | Bounded $L^2(\mathbb{R})$ extension via antisymmetric David–Journé $T(1)$ theorem and real restriction |
| [`CalderonCommutator1DBridge.lean`](Papers/arxiv_2308_10887/CalderonCommutator1DBridge.lean) | Transport `RSpace 1 ≃ ℝ`, `hilbert1D`, `calderonCommutator1D`, raw-kernel variants, scaling laws |
| [`CalderonCommutatorHilbertOne.lean`](Papers/arxiv_2308_10887/CalderonCommutatorHilbertOne.lean) | Direct proof of $\mathcal{H}_Q 1 = 0$ and identification $\mathcal{H}_Q A' = \mathrm{Re}\,H(A') + C_2(Q)$ on $Q$ |
| [`CalderonCommutatorLemma41.lean`](Papers/arxiv_2308_10887/CalderonCommutatorLemma41.lean) | Lemma 4.1 ($\mathcal{C}_{A,Q} 1 = \mathcal{H}_Q A' + C(Q)$) and $\|\mathcal{C}_{A,Q} 1\|_Q = \|\mathcal{H}_Q(A' - A'_{2Q})\|_Q$ |
| [`CalderonCommutatorTCom.lean`](Papers/arxiv_2308_10887/CalderonCommutatorTCom.lean) | $I'_1 + I'_2$ LMO estimate, $\mathcal{C}_A 1 \in \mathrm{LMO}(\mathbb{R})$, Theorem 1.2 and `calderonCommutator1D_normedBMO_clm` |
| [`CalderonCommutatorSharpness.lean`](Papers/arxiv_2308_10887/CalderonCommutatorSharpness.lean) | §4.2 $A(x) = |x|$ exact profile, uniform lower bound, unboundedness on $\mathrm{BMO}(\mathbb{R})$, $(|x|)' \notin \mathrm{LMO}(\mathbb{R})$ |

## Correspondence with Source Paper

All declarations live in `namespace Papers.arxiv_2308_10887`.

| Source reference (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| §1.2, eq. (2) (cubes, $\mathrm{BMO}(\mathbb{R}^d)$) | `Cube`, `cubeAvg`, `cubeOsc`, `cubeBMOSeminorm`, `MemCubeBMO`, `memCubeBMO_iff_memBMO` |
| §1.2, eq. (3) (normed $\mathrm{BMO}$, ref-cube equiv) | `cubeBMONormAt`, `cubeBMONorm`, `exists_cubeBMONormAt_equiv`, `NormedBMO`, `instCompleteSpaceNormedBMO` |
| §1.3, eqs. (4)–(6) (Calderón–Zygmund kernels & operators) | `IsVasinCZKernel`, `IsVasinCZOperator`, `isVasinCZOperator_of_isCalderonZygmundOperator` |
| §1.4, eq. (7) ($L(Q)$, $\mathrm{LMO}(\mathbb{R}^d)$) | `enclosingUnitCube`, `enclosingUnitSideLength`, `cubeLogDist`, `lmoSeminorm`, `MemLMO` |
| §1.4, Theorem 1.1 and eq. (8) | `tlTheorem_tfae`, `tlTheorem_i_iff_ii`, `tlTheorem_ii_iff_iii`, `tlTheorem_i_iff_iii` |
| §1.1 & §1.4, eq. (1) ($T 1 = \mathrm{const}$ estimate) | `exists_opBMOSeminorm_le_of_tildeCZOp_one_ae_const`, `exists_cubeBMOSeminorm_tildeCZOp_le_of_cubeBMOSeminorm_one_zero` |
| §1.4 & §4.1, Theorem 1.2 | `theorem_1_2_calderonCommutator1D`, `theorem_1_2_calderonCommutator1D_normedBMO`, `calderonCommutator1D_normedBMO_clm` (+ `*Raw*` counterparts) |
| §1.4 & §4.2, sharpness for $A(x) = |x|$ | `ae_localCZBounded_calderonCommutator1D_abs_sharpCube`, `lower_bound_cubeOsc_calderonCommutator1D_abs_sharpCube`, `not_memLMO_calderonCommutator1D_abs_const_one`, `not_bounded_normedBMO_to_bmo_calderonCommutator1D_abs`, `not_bounded_normedBMO_calderonCommutator1D_abs`, `not_memLMO_deriv_abs` |
| §2.1, eqs. (9)–(10) ($T_Q$ on $L^\infty$) | `localCZTail`, `localCZBounded`, `exists_cubeOsc_localCZBounded_le_eLpNorm_top`, `ae_localCZBounded_eq_sub_integral`, `cubeOsc_localCZBounded_eq_cubeOsc_coeFn` |
| §2.2, Lemma 2.1 | `localCZBoundedSubAvg`, `localCZBMO`, `exists_cubeOsc_localCZBoundedSubAvg_le` |
| §2.3, cocycle gluing, $\widetilde{T}$, average bound | `ae_localCZBMO_sub_eq_const`, `tildeCZOp`, `opBMOSeminorm`, `exists_enorm_cubeAvg_tildeCZOp_unitCube_le` |
| §2.3, Corollary 2.2 ($\mathrm{(\tilde{i})}$, eq. (12)) and `tildeCZOpCLM` | `corollary_2_2_tfae`, `exists_cubeBMONorm_tildeCZOp_le_of_memLMO`, `tildeCZOpCLM` |
| §2.3 (line 402), $Tf - \widetilde{T}f$ discrepancy | `ae_sub_tildeCZOp_eq_integral` (repair), `not_vasin_perturbation_formula` (counterexample) |
| §3.1, eq. (13) ($f_{2Q}$ bound by $L(Q)$) | `exists_enorm_cubeAvg_dilate_two_le_cubeLogDist` |
| §3.2, Lemma 3.1, Lemma 3.2, and eq. (15) | `logNormFun`, `logDiffFun`, `exists_abs_cubeAvg_logNormFun_sub_le`, `exists_abs_cubeAvg_logDiffFun_sub_le`, `exists_cubeBMONorm_logDiffFun_le` |
| §4.1, Lemma 4.1, $\mathcal{H}_Q 1 = 0$, eq. (16), $I'_1 + I'_2$ | `ae_localCZBounded_hilbert1D_const_one`, `ae_localCZBounded_calderonCommutator1D_const_one_eq_hilbert1D_add_const`, `cubeOsc_localCZBounded_calderonCommutator1D_const_one_eq`, `exists_tsum_inv_two_pow_mul_cubeLogDist_le`, `exists_cubeOsc_localCZBoundedSubAvg_le_div_cubeLogDist`, `memLMO_calderonCommutator1D_const_one` |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2308_10887
lake exe axioms --module Papers.arxiv_2308_10887
```

## Formalization Notes

Notes on source discrepancies encountered while formalizing Andrei V. Vasin, *"A T(L) theorem for
the Calderón–Zygmund operators in $\mathrm{BMO}(\mathbb{R}^d)$"* (`arXiv:2308.10887v1`,
`main.tex`).

### 1. Rank-One Perturbation Identity $Tf - \widetilde{T}f$ (§2.3, `main.tex:402`)

- **Compiled source statement (`main.tex:399–403`, `arXiv:2308.10887v1`)**:
  At the end of Section 2.3, for functions $f$ on which both $Tf$ and $\widetilde{T}f = T_{Q_0} f$
  are well defined (and $Q_0$ is the unit cube centered at $0$ with side length $1$), the source
  paper prints
  $$Tf(x) - \widetilde{T}f(x) = \int_{\mathbb{R}^d \setminus 2Q_0} K(0, y)\bigl(f(y) - f_{2Q_0}\bigr)\,dy.$$

- **Discrepancy**:
  By the definition of $T_{Q_0}$ on $\mathrm{BMO}(\mathbb{R}^d)$ (`main.tex` lines 274 and 371),
  $$T_{Q_0} f(x) = T_{Q_0}(f_{2Q_0})(x) + T_{Q_0}(f - f_{2Q_0})(x) = \int_{2Q_0} K(x, y) f(y)\,dy + \int_{\mathbb{R}^d \setminus 2Q_0} \bigl(K(x, y) - K(0, y)\bigr) f(y)\,dy$$
  whenever $f \in L^2(\mathbb{R}^d)$ (since the $f_{2Q_0}$ contributions combine linearly on both
  $2Q_0$ and $\mathbb{R}^d \setminus 2Q_0$). Subtracting $\widetilde{T}f(x) = T_{Q_0} f(x)$ from
  $Tf(x)$ therefore yields
  $$Tf(x) - \widetilde{T}f(x) = \int_{\mathbb{R}^d \setminus 2Q_0} K(0, y) f(y)\,dy \qquad (x \in Q_0),$$
  without subtracting $f_{2Q_0}$ inside the integral. Indeed, whenever $f_{2Q_0} \neq 0$:
  1. For general Calderón–Zygmund kernels satisfying $|K(0, y)| \approx |y|^{-d}$, the constant term
     $-f_{2Q_0} K(0, y)$ need not even be integrable on $\mathbb{R}^d \setminus 2Q_0$.
  2. Even for an integrable Calderón–Zygmund kernel on $\mathbb{R}$ such as
     $K(x, y) = (1 + |x - y|)^{-2}$ and $f = \mathbf{1}_{2Q_0}$, the true difference
     $Tf(x) - \widetilde{T}f(x)$ vanishes almost everywhere on $Q_0$, whereas the printed integral
     evaluates to $-1 \cdot \int_{\mathbb{R} \setminus [-1, 1]} (1 + |y|)^{-2}\,dy < 0$.

- **Formalized counterexample and repaired identity (standard Lean axioms)**:
  - **Counterexample**: `Papers.arxiv_2308_10887.not_vasin_perturbation_formula` in
    [`Papers/arxiv_2308_10887/CalderonZygmundTilde.lean`](Papers/arxiv_2308_10887/CalderonZygmundTilde.lean) constructs an
    explicit Calderón–Zygmund operator $(T, K)$ on $L^2(\mathbb{R})$ satisfying
    `IsVasinCZOperator T K`, the compactly supported function $f = \mathbf{1}_{2Q_0} \in L^2(\mathbb{R})$,
    and a proof that the printed identity at line 402 fails on $Q_0$.
  - **Repaired identity**: `Papers.arxiv_2308_10887.ae_sub_tildeCZOp_eq_integral` in
    [`Papers/arxiv_2308_10887/CalderonZygmundTilde.lean`](Papers/arxiv_2308_10887/CalderonZygmundTilde.lean) proves the
    exact identity
    $$(Tf)(x) - (\widetilde{T}f)(x) = \int_{\mathbb{R}^d \setminus 2Q_0} K(0, y) f(y)\,dy \qquad (\text{a.e. } x \in Q_0)$$
    for every Calderón–Zygmund operator $(T, K)$ satisfying `IsVasinCZOperator T K` and every
    $f \in L^2(\mathbb{R}^d)$.

- **Downstream impact**: None. No subsequent theorem or proof in `arXiv:2308.10887v1` depends on the
  misprinted line-402 display; Corollary 2.2, Theorem 1.1, and Theorem 1.2 hold as stated.
