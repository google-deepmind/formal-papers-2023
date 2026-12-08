# Positive Fixed Points of Hammerstein Operators with Degenerate Kernel and Gibbs Measures (`arXiv:2306.08496v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of I. M. Mavlonov, Kh. N. Khushvaktov, G. P. Arzikulov, and F. H. Haydarov,
*On positive fixed points of operator of Hammerstein type with degenerate kernel and Gibbs
Measures* (`arXiv:2306.08496v1`).

> **Refutation notice:** Section 5, Theorem 1 `(ii)` (`main.tex:512`,
> `arXiv:2306.08496v1`), which asserts that $H_3$ has *two* positive fixed points at the critical
> threshold $a = \frac{35(44+15\pi)}{318}b$, is false ($N_{\mathrm{fix}}^+(H_3) = 1 \ne 2$). See
> `## Formalization Notes` below for the formal disproofs and sharp boundary characterization.

## Source & Attribution

- **Title**: *On positive fixed points of operator of Hammerstein type with degenerate kernel and Gibbs Measures*
- **Author(s)**: I. M. Mavlonov, Kh. N. Khushvaktov, G. P. Arzikulov, F. H. Haydarov
- **Copyright**: Copyright © 2023 I. M. Mavlonov, Kh. N. Khushvaktov, G. P. Arzikulov, F. H. Haydarov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.08496 (`arXiv:2306.08496v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Status

This formalization covers all sound definitions, constructions, intermediate lemmas, propositions,
and main theorems in Sections 2–5 of `arXiv:2306.08496v1`, proved under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero megatheorem axioms
(with Section 5, Theorem 1 `(ii)` formally refuted and sharpened as documented above):

- **Section 2.1 (Cayley trees, splitting Gibbs measures, and boundary equations)**: Locally
  finite $(k+1)$-regular trees $\Im^k = (V, L)$, root balls $V_n$, spheres $W_n$, direct
  successors $S(x)$, spin configuration spaces $\Omega = [0,1]^V$ and $\Omega_A = [0,1]^A$, the
  cylinder metric $\rho$, finite-volume Hamiltonians $H_n$, partition functions $Z_n > 0$,
  finite-volume Gibbs measures $\mu^{(n)}$, Kolmogorov's extension theorem (Section 2, Theorem 1),
  compatibility of $\{\mu^{(n)}\}_{n \ge 1}$ (equation `(2.4)`), splitting Gibbs measures, the
  boundary integral equation (Section 2, Proposition 2; equation `(2.5)`), and the unique
  translation-invariant splitting Gibbs measure induced by any positive fixed point of $R_k$.
- **Section 2.2 & Section 3 (Nonlinear operators $R_k$, $H_k$, and rank-two reduction)**: Positive
  cones $C^+[0,1]$ and $C_0^+[0,1]$, equivalence between nontrivial positive fixed points of $R_k$
  and positive eigenvalues of $H_k$ for $k \ge 2$ (Section 2, Lemma 3), explicit bijection and
  cardinality equality $N_{\mathrm{fix}}^+(R_k) = N_{\mathrm{fix}}^+(H_k)$ (Section 2, Lemma 4), and
  reduction of nontrivial positive fixed points of $H_3$ with rank-two degenerate kernel
  $K(t, u) = \varphi_1(t)\psi_1(u) + \varphi_2(t)\psi_2(u)$ to nontrivial nonnegative fixed
  points of the cubic operator $P$ on $\mathbb{R}^2$ (Section 3, Lemma 1).
- **Section 4 (Cubic operators on $\mathbb{R}_2^+$)**: Homogeneous cubic operators
  $\mathcal{C}$ with positive coefficients $a_{ij}, b_{ij} > 0$, strict positivity of nontrivial
  nonnegative fixed points, explicit bijection with positive roots of the associated quartic
  polynomial $P_4(\xi)$ (Section 4, Lemma 1 and Proposition 2), and the sharp bounds
  $1 \le N_{\mathrm{fix}}^>(\mathcal{C}) \le 3$ (Section 4, Lemma 3).
- **Section 5 (Piecewise trigonometric rank-two kernel and phase transition)**: Explicit
  evaluation of the eight cubic integral coefficients via the Fundamental Theorem of Calculus,
  factorization of $P_4(\xi)$, exact classification of nontrivial positive fixed points of $H_3$
  across $a < \frac{35(44+15\pi)}{318}b$, $a = \frac{35(44+15\pi)}{318}b$, and
  $a > \frac{35(44+15\pi)}{318}b$ (Section 5, Theorem 1 `(i)` and `(iii)`, together with the formal
  refutation and sharp $N_{\mathrm{fix}}^+(H_3) = 1$ boundary result for `(ii)` documented under
  `## Formalization Notes`), and construction of the corresponding pairwise distinct
  translation-invariant splitting Gibbs measures on the $4$-regular Cayley tree.

## Module Structure

| Module | Paper Section | Key Declarations |
| :--- | :--- | :--- |
| [`Papers/arxiv_2306_08496/`](Papers/arxiv_2306_08496/) | Umbrella export | Re-exports all four paper modules |
| [`Papers/arxiv_2306_08496/GibbsMeasures.lean`](Papers/arxiv_2306_08496/GibbsMeasures.lean) | Section 2 (Theorem 1, Proposition 2) | `treeBall`, `treeSphere`, `treeSuccessors`, `exists_cayleyTree_witness`, `configMetric`, `gibbsFiniteMeasure`, `kolmogorov_extension_theorem`, `IsCompatibleGibbsFamily`, `IsSplittingGibbsMeasure`, `compatible_gibbsFiniteMeasure_iff`, `existsUnique_translationInvariant_splittingGibbsMeasure_of_fixedPoint`, `splittingGibbsMeasure_ne_of_renormFixedPoint_ne` |
| [`Papers/arxiv_2306_08496/Operators.lean`](Papers/arxiv_2306_08496/Operators.lean) | Sections 2 & 3 (Section 2, Lemmas 3–4; Section 3, Lemma 1) | `PositiveCone`, `NonzeroPositiveCone`, `renormOperator`, `hammersteinOperator`, `exists_renormFixedPoint_iff_exists_posEigenvalue`, `hammersteinOperator_posEigenvalue_of_posEigenvalue`, `renormFixedPointEquivHammersteinFixedPoint`, `degenerateKernel`, `degenerateCubicMap`, `hammerstein3FixedPointEquivCubicFixedPoint` |
| [`Papers/arxiv_2306_08496/CubicOperator.lean`](Papers/arxiv_2306_08496/CubicOperator.lean) | Section 4 (Lemma 1, Proposition 2, Lemma 3) | `PosCone2`, `StrictPosCone2`, `CubicCoeffs`, `cubicOperator`, `quarticPoly`, `cubicFixedPointEquivPosRoot`, `one_le_ncard_cubicFixedPoint`, `ncard_cubicFixedPoint_le_three`, `one_le_ncard_strictPos_cubicFixedPoint`, `ncard_strictPos_cubicFixedPoint_le_three` |
| [`Papers/arxiv_2306_08496/TrigonometricKernel.lean`](Papers/arxiv_2306_08496/TrigonometricKernel.lean) | Section 5 (Theorem 1) | `zeta1`, `zeta2`, `kernelF1`, `kernelF2`, `tildeKernel`, `trigKernel`, `trigCubicCoeffs`, `criticalRatio`, `exists_trigKernel_subcritical_params`, `exists_trigKernel_critical_params`, `exists_trigKernel_supercritical_params`, `quarticPoly_trig_eval`, `symmetricFixedPoint`, `hammerstein3_tildeKernel_symmetricFixedPoint_ne`, `hammerstein3_trigKernel_unique_of_lt`, `hammerstein3_trigKernel_unique_of_eq`, `hammerstein3_trigKernel_ncard_ne_two_of_eq`, `hammerstein3_trigKernel_three_of_gt`, `existsUnique_translationInvariant_splittingGibbsMeasure_of_hammerstein3FixedPoint`, `exists_three_translationInvariant_splittingGibbsMeasures_of_gt` |

## Formalization Notes

All notes below concern the compiled LaTeX source `main.tex`
of I. M. Mavlonov, Kh. N. Khushvaktov, G. P. Arzikulov, and F. H. Haydarov,
*On positive fixed points of operator of Hammerstein type with degenerate kernel and Gibbs
Measures* (`arXiv:2306.08496v1`, 2023-06-14).

### 1. Variable Ordering in the Trigonometric Degenerate Kernel (Section 5, Line 503)

- **Source location**: `main.tex:503` (`arXiv:2306.08496v1`), together
  with Section 3 (`main.tex:347–358`) and Section 5 (`main.tex:509–544`).
- **Discrepancy**: In Section 3 (`main.tex:347–358`), the rank-two Hammerstein operator is defined as
  $$(H_3 f)(t) = \int_0^1 (\varphi_1(t)\psi_1(u) + \varphi_2(t)\psi_2(u)) f^3(u)\,du,$$
  with cubic coefficients $\alpha_{11} = \int_0^1 \psi_1(u)\varphi_1^3(u)\,du$, etc., so that any
  fixed point takes the form $f(t) = c_1 \varphi_1(t) + c_2 \varphi_2(t)$ (equation `(3.3)`,
  `main.tex:392`). In Section 5, `main.tex:503` displays
  $$\tilde{K}(t, u; a, b) = \zeta_1(u) F_1(t; a, b) + \zeta_2(u) F_2(t; a, b),$$
  whereas the subsequent integral evaluations (`main.tex:517–525`) compute
  $$a_{11} = \int_0^1 F_1(u; a, b)\zeta_1^3(u)\,du, \quad \dots,$$
  and the explicit fixed point in Section 5, Theorem 1 `(i)` (`main.tex:509`) is a linear
  combination of $\zeta_1(t)$ and $\zeta_2(t)$, matching the transposed variable assignment
  $\varphi_i = \zeta_i$, $\psi_i = F_i(\cdot; a, b)$:
  $$K^*(t, u; a, b) = \zeta_1(t) F_1(u; a, b) + \zeta_2(t) F_2(u; a, b).$$
- **Formalization & Counterexample**: Both kernels are defined in
  `Papers/arxiv_2306_08496/TrigonometricKernel.lean` (`tildeKernel` and `trigKernel`) together
  with their swap identity `tildeKernel_apply_swap`. The theorem
  `Papers.arxiv_2306_08496.hammerstein3_tildeKernel_symmetricFixedPoint_ne` proves under standard
  Lean axioms that for every $a > 0$ and $b > 0$, the explicit function `symmetricFixedPoint a b`
  from `main.tex:509` is not a fixed point of $H_3$ with the literal kernel `tildeKernel a b`, and
  the fixed-point and Gibbs-measure theorems of Section 5 are proved for `trigKernel`
  ($K^*(t, u; a, b)$).

### 2. Critical-Threshold Fixed-Point Count in Section 5, Theorem 1 `(ii)` (Section 5, Lines 512, 539–540)

- **Source location**: `main.tex:512` and `main.tex:539–540`
  (`arXiv:2306.08496v1`, Section 5, Theorem 1 `(ii)`).
- **Discrepancy**: For $a > 0$, $b > 0$, and $a = \frac{35(44 + 15\pi)}{318} b$, Section 5, Theorem 1
  `(ii)` states that there exist *exactly two* positive fixed points of the Hammerstein operator
  $H_3$. In the proof (`main.tex:539`), the discriminant of the quadratic factor
  $a_{22}\xi^2 + (3a_{21} - a_{11})\xi + a_{22}$ is factored with a missing factor of $2$ in the
  second factor:
  $$D = (3a_{21} - a_{11})^2 - 4a_{22}^2 = (3a_{21} - a_{11} - 2a_{22})(3a_{21} - a_{11} + a_{22})$$
  (instead of $(3a_{21} - a_{11} - 2a_{22})(3a_{21} - a_{11} + 2a_{22})$). At the critical value
  $a = \frac{35(44 + 15\pi)}{318} b$, the vanishing factor is $3a_{21} - a_{11} + 2a_{22} = 0$,
  which implies $3a_{21} - a_{11} = -2a_{22}$ (rather than $-a_{22}$). Substituting this into the
  quadratic factor yields
  $$a_{22}\xi^2 - 2a_{22}\xi + a_{22} = a_{22}(\xi - 1)^2,$$
  so its double root $\xi = 1$ coincides with the root $\xi_2 = 1$ already extracted from
  $P_4(\xi) = (\xi - 1)(\xi + 1)(a_{22}\xi^2 + (3a_{21} - a_{11})\xi + a_{22})$. Consequently,
  $$P_4(\xi) = a_{22}(\xi + 1)(\xi - 1)^3$$
  has only **one** positive root ($\xi = 1$, of multiplicity $3$), and $H_3$ has a **unique**
  nontrivial positive fixed point (not two).
- **Formalization & Counterexample**: In `Papers/arxiv_2306_08496/TrigonometricKernel.lean`:
  - `Papers.arxiv_2306_08496.exists_trigKernel_critical_params` proves under standard Lean
    axioms that there exist $a > 0, b > 0$ with $a = \frac{35(44+15\pi)}{318}b$ (non-vacuity of
    all hypotheses of Section 5, Theorem 1 `(ii)`).
  - `Papers.arxiv_2306_08496.trig_linear_add_two_a22_eq` proves
    $3a_{21} - a_{11} + 2a_{22} = \frac{318}{420\pi}\left(\frac{35(44+15\pi)}{318}b - a\right)$.
  - `Papers.arxiv_2306_08496.hammerstein3_trigKernel_unique_of_eq` and
    `Papers.arxiv_2306_08496.hammerstein3_trigKernel_ncard_eq_one_of_eq` prove that for all
    $a > 0$, $b > 0$ with $a = \frac{35(44+15\pi)}{318}b$, the unique nontrivial positive fixed
    point of $H_3$ is `symmetricFixedPoint a b` ($N_{\mathrm{fix}}^+(H_3) = 1$).
  - `Papers.arxiv_2306_08496.hammerstein3_trigKernel_ncard_ne_two_of_eq` establishes
    $N_{\mathrm{fix}}^+(H_3) \ne 2$ for every $(a, b)$ satisfying the hypotheses of Section 5,
    Theorem 1 `(ii)`.
  - No subsequent theorem in `main.tex` depends on Section 5, Theorem 1 `(ii)`,
    so every other theorem, proposition, and lemma in the paper is formalized in full.
