# Odd-Order Differential Operators with PT-Symmetric Periodic Matrix Coefficients (`arXiv:2303.08703`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of O. A. Veliev's paper *"On the differential operators of odd order
with PT-symmetric periodic matrix coefficients"* (`arXiv:2303.08703`, 2023-03-15), proved under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or
assumptions.

## Formalization Notes

None.

All compiled definitions, intermediate lemmas, Floquet and PT-symmetry properties, and main
spectral theorems in `main.tex` (`arXiv:2303.08703`) hold as stated
and are formalized faithfully in `Papers/arxiv-2303.08703/` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), under the standard hypothesis that the `1`-periodic matrix
coefficients $P_1, \dots, P_n$ are continuous on $\mathbb{R}$ and $n, m \ge 1$.

## Source & Attribution

- **Title**: *On the differential operators of odd order with PT-symmetric periodic matrix coefficients*
- **Author(s)**: O. A. Veliev
- **Copyright**: Copyright © 2023 O. A. Veliev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.08703 (`arXiv:2303.08703v1`); arXiv math.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Main Results

All theorems, equations, and supporting spectral-theoretic facts in `main.tex`
are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`EuclideanSpace ℂ (Fin m)`,
`MeasureTheory.Lp`, `LinearPMap`, `TauCeti.HasWeakLineDerivOn`, `TauCeti.dysonSeriesLeft`,
`TauCeti.exists_isFloquetRepresentation_of_continuous_periodic`,
`Matrix.exists_hyperbolicSplitting`, and `Polynomial.exists_continuousOn_roots_of_monic`):

1. **Operators and PT-Symmetry (`Basic`, `WholeLineOperator`, `WholeLineMaximal`, `Quasiperiodic`, `PTSymmetry`)**:
   - Whole-line operator `diffOp` ($T$) on $L^2(\mathbb{R}; \mathbb{C}^m)$ and unit-interval
     quasiperiodic operators `quasiperiodicDiffOp` ($T_t$) on $L^2((0, 1); \mathbb{C}^m)$,
     together with maximal-domain equivalence and Bloch-eigenpair characterization.
   - **Theorem 1(a) & Eq. (4)** (`isODESolution_ptReflect`, `isODESolution_ptReflect_iff`):
     PT-conjugate reflection $y(x) \mapsto \overline{y(-x)}$ sends solutions of Eq. (3) at
     $\lambda$ to solutions of Eq. (4) at $\overline{\lambda}$.
   - **Theorem 1(b) & Eq. (5)** (`solSubmoduleConjReflectEquiv`, `solLpConjReflectEquiv`,
     `finrank_solPlusSubmodule_eq_finrank_solMinusSubmodule`, `solPlusToLpEquiv`,
     `solMinusToLpEquiv`): antilinear isometric bijection between $S_+(\lambda)$ and $S_-(\lambda)$
     for real $\lambda \in \mathbb{R}$.
2. **Floquet Theory and Bloch–Floquet Spectral Decomposition (`FirstOrderSystem`, `QuasiperiodicSpectrum`, `WholeLineWeyl`, `WholeLineSpectrum`)**:
   - First-order companion reduction (`Eq. (9)`), equivalence between matrix fundamental-solution
     and monodromy determinants (`Eq. (8)` and `Eq. (11)`), and Floquet–Jordan mode spanning
     (`Eq. (10)`).
   - Complete characterization $\sigma(T_t) = \sigma_p(T_t) = \{\lambda : \Delta(\lambda, e^{it}) = 0\}$
     via an explicit variation-of-parameters resolvent.
   - **Eq. (7) & Eq. (12)** (`diffOp_spectrum_eq_iUnion_Ico`, `diffOp_spectrum_eq_iUnion_real`,
     `mem_diffOp_spectrum_iff_exists_multiplier`, `mem_diffOp_spectrum_iff_exists_quasiperiodic_sol`):
     $\sigma(T) = \bigcup_{t \in [0, 2\pi)} \sigma(T_t)$, proved via smooth compactly supported
     cutoff Weyl sequences and exponentially decaying hyperbolic Green's kernels.
3. **Dispersion Curves, Spectral Symmetry, and Odd-Order Real Spectrum (`AnalyticDet`, `SpectralCurves`, `MainTheorems`)**:
   - Entire holomorphicity of $\lambda \mapsto \det(X(1, \lambda) - e^{it} I)$ and uniform
     high-energy non-vanishing on $\{i\eta : \eta > 0\}$ for all $t \in \mathbb{R}$, yielding
     genuine continuous $[0, 1]$-parametrized Floquet spectral branches.
   - **Theorem 2(a)** (`diffOp_spectrum_conj_iff`,
     `nonreal_diffOp_spectrum_eq_iUnion_symmetric_curves`): conjugation symmetry of $\sigma(T)$ and
     decomposition of $\sigma(T) \setminus \mathbb{R}$ into conjugate-symmetric pairs of
     continuous Floquet spectral curves.
   - **Theorem 2(b)** (`real_subset_diffOp_spectrum`, `real_mem_diffOp_spectrum`): when both $n$
     and $m$ are odd, $\mathbb{R} \subseteq \sigma(T)$, verified also on an explicit non-constant,
     non-diagonal $3 \times 3$ PT-symmetric $1$-periodic witness (`examplePTMatrixCoeffs_witness`).

## Module Architecture

- `Papers/arxiv-2303.08703/Basic.lean`
- `Papers/arxiv-2303.08703/WholeLineOperator.lean`
- `Papers/arxiv-2303.08703/WholeLineMaximal.lean`
- `Papers/arxiv-2303.08703/Quasiperiodic.lean`
- `Papers/arxiv-2303.08703/PTSymmetry.lean`
- `Papers/arxiv-2303.08703/FirstOrderSystem.lean`
- `Papers/arxiv-2303.08703/QuasiperiodicSpectrum.lean`
- `Papers/arxiv-2303.08703/WholeLineWeyl.lean`
- `Papers/arxiv-2303.08703/WholeLineSpectrum.lean`
- `Papers/arxiv-2303.08703/AnalyticDet.lean`
- `Papers/arxiv-2303.08703/SpectralCurves.lean`
- `Papers/arxiv-2303.08703/MainTheorems.lean`
- `Papers/arxiv_2303_08703/`

## Verification

Verified under Lean `v4.36.0` (`Papers.arxiv_2303_08703`) with zero `sorry`s, passing
`lake build`, `lake exe runLinter`, `lake exe module-system`, and `lake exe axioms` (recording
only `propext`, `Classical.choice`, `Quot.sound`).
