# Formalization of *Generalised $T\bar{T}$-deformations of classical free particles* (`arXiv:2312.14855v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Generalised $T\bar{T}$-deformations of classical free particles*
- **Author(s)**: Benjamin Doyon, Friedrich Hübner, Takato Yoshimura
- **Copyright**: Copyright © 2023 Benjamin Doyon, Friedrich Hübner, Takato Yoshimura (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.14855 (`arXiv:2312.14855v1`); arXiv cond-mat.stat-mech (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Completeness

This directory contains a Lean 4 (`v4.36.0`, `module` system) formalization of all definitions,
constructions, lemmas, theorems, corollaries, and appendices in Benjamin Doyon, Friedrich Hübner,
and Takato Yoshimura, *Generalised $T\bar{T}$-deformations of classical free particles*
(`main.tex`,
`arXiv:2312.14855v1`), inside `namespace Papers.arxiv_2312_14855` and re-exported by
[`Papers/arxiv_2312_14855/`](Papers/arxiv_2312_14855/).

All theorems, repaired statements, and counterexamples to uncalibrated compiled formulas are
proved with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
Joint non-vacuity of all main dynamical, $T\bar{T}$-flow, homogeneous TBA, finite-volume TBA, and
infinite-volume local TBA hypotheses is proved on concrete interacting `BethePotential` systems in
`Papers.arxiv_2312_14855.bethe_joint_domain_nonvacuity`
([`MainTheorems.lean`](Papers/arxiv_2312_14855/MainTheorems.lean)). Seven discrepancies identified in compiled statements of
`arXiv:2312.14855v1` are resolved with explicit standard-Lean-axioms counterexample theorems and
sharp repaired theorems documented under [`## Formalization Notes`](#formalization-notes).

Section 5 (`Conclusion`, `main.tex:1500-1522`) contains speculative future-work remarks and
unproved heuristic external-force equations beyond the proved scope of the paper; all formal
mathematical content of Sections 1–4 and Appendices A–B (including the topological cluster and
forest-expansion structure illustrated in `timeofflight.pdf`, `1particle.pdf`, `2particle.pdf`,
`3particle.pdf`, and `partition_integrated.pdf`) is formalized in full.

## Module Map

| File | Contents & Paper Correspondence |
| :--- | :--- |
| [`Papers/arxiv_2312_14855/`](Papers/arxiv_2312_14855/) | Root export umbrella for all 15 modules |
| [`Basic.lean`](Papers/arxiv_2312_14855/Basic.lean) | `BethePotential`, Eq. (1), Eq. (7), `cbaY`, `cbaP`, `generatingPhi`, `gaudinMatrix`, `gaudinEquiv` |
| [`Dynamics.lean`](Papers/arxiv_2312_14855/Dynamics.lean) | Global $C^1$ scattering diffeomorphism `scatteringMap`, symplecticity, canonical Poisson brackets, `hamiltonian`, Theorem 4.1 |
| [`DirectedMatrixTree.lean`](Papers/arxiv_2312_14855/DirectedMatrixTree.lean) | Appendix A multi-root directed matrix-tree theorem (`Theorem A.1`, in-arborescence orientation) + out-arborescence counterexample |
| [`CanonTreeSym.lean`](Papers/arxiv_2312_14855/CanonTreeSym.lean) | Canonical unlabeled rooted trees, automorphism symmetry factors `symFactor`, and the Cayley sum identity |
| [`MatrixTreeForest.lean`](Papers/arxiv_2312_14855/MatrixTreeForest.lean) | Symmetric Gaudin determinant forest expansion and root-integral factorization |
| [`ForestResummation.lean`](Papers/arxiv_2312_14855/ForestResummation.lean) | Multi-particle forest factorization, exponential resummation, Schwinger–Dyson equation, small-particle diagram checks, line 1296 counterexample |
| [`SystemDefs.lean`](Papers/arxiv_2312_14855/SystemDefs.lean) | Section 3 definitions (`clusterPartition`, `IsFiniteRangeLiouvilleIntegrable`, `IsConservedCurrent`, `HasElasticFactorisedScattering`, `IsFiniteRangeTracerDynamics`, `IsTTBarDeformation`, `IsGenTTBarDeformation`, `TakesTBAForm`, `TakesTracerTBAForm`, `TakesLocalTBAForm`, `TakesFiniteVolumeTBAForm`) |
| [`Integrability.lean`](Papers/arxiv_2312_14855/Integrability.lean) | Continuity & current locality (Lemma 3.1), continuum density/current locality, cluster decoupling (Lemma 4.2, `Corollary 4.3`), and Theorem 2.1 (`dynamics_summary`) |
| [`TTBarFlow.lean`](Papers/arxiv_2312_14855/TTBarFlow.lean) | Generalised $T\bar{T}$-flow (the deformation function $w = \frac{1}{2}\psi_x$, `ttbarGenerator`, the $\theta$-flow identity), polynomial $T\bar{T}$ weights (`Remark 2.2`), and counterexamples |
| [`FiniteVolumeTBA.lean`](Papers/arxiv_2312_14855/FiniteVolumeTBA.lean) | `finiteVolPseudoEnergy_eq_tba`, `finiteVolFreeEnergy_eq_tba` with sharp `(1 - A)⁻¹` bound, Lambert-$W_0$ tree bound, Eq. (20) & finite-volume TBA bound counterexamples, and Appendix B (`meanFieldY`, `occupationFun`, and the LDA Euler–Lagrange equation) |
| [`ScaledDelta.lean`](Papers/arxiv_2312_14855/ScaledDelta.lean) | Scaled deviation `scaledDelta`, uniform spatial equicontinuity, Cauchy limit `localTBAPseudoEnergy` |
| [`InfiniteVolumeTBA.lean`](Papers/arxiv_2312_14855/InfiniteVolumeTBA.lean) | `theoTBA2_local`, uniform-in-$\theta$ convergence `tendsto_scaledDelta_uniform_ae`, and bounded uniqueness `localTBAPseudoEnergy_unique_of_bound` |
| [`TracerBoxTBA.lean`](Papers/arxiv_2312_14855/TracerBoxTBA.lean) | Sharp-box finite-volume propagation and homogeneous `TakesTracerTBAForm` & `TakesTBAForm` |
| [`TBACounterexamples.lean`](Papers/arxiv_2312_14855/TBACounterexamples.lean) | Counterexamples to Eq. (26) (`A / (1 - A)`) and unqualified uniqueness in Theorem 2.3 / Theorem 4.5 |
| [`MainTheorems.lean`](Papers/arxiv_2312_14855/MainTheorems.lean) | `thsummaryttbar`, `isTTBarDeformation_of_polynomial_deformationW`, `theoTBA_hamiltonian`, `thsummaryTBA`, `theoTBA2`, polynomial LDA bridge, and `bethe_joint_domain_nonvacuity` |

## Canonical Upstream Carriers

- **Symplectic geometry & calculus (`TauCeti`)**: `TauCeti.Geometry.Symplectic.{Hamiltonian.Basic, Hamiltonian.Standard, StandardCompatible, SymplecticTransport, Darboux.Basis}`, `TauCeti.Analysis.Calculus.{FDeriv.Prod, Gradient, ParametricFDeriv}`, `TauCeti.MeasureTheory.Integral.Pi`.
- **Global inverse, labeled trees & matrix-tree (`PaperLib`)**:
  - `PaperLib.Analysis.Calculus.GlobalInverse.{Basic, HadamardLevy}` (`IsContDiffDiffeomorph`, `ContDiffDiffeomorph`, Hadamard–Lévy global diffeomorphism)
  - `PaperLib.Combinatorics.LabeledTree.{Cayley, RootedAut, RootedCanonLabel, RootedForest}` (`CanonTree`, `CanonTree.IsCanon`, `canonLabel`, `SimpleGraph.IsRootedForest`)
  - `PaperLib.Combinatorics.MatrixTree.{ConeGraph, Directed, DirectedLaplacian, Laplacian}`
- **Standard library (`Mathlib`)**: `EuclideanSpace ℝ (Fin N)`, `SchwartzMap ℝ ℝ`, `EReal`, `ℝ≥0∞`, `SimpleGraph`, `MeasureTheory`, `ContDiff`.

## Headline Theorems

- **Dynamical summary (Theorem 2.1)**: `dynamics_summary` (`Integrability.lean`),
  `trajectories_full` (`Dynamics.lean`), `poissonBracket_betheDensity_Current_eq_zero_of_sep` &
  `poissonBracket_continuumDensity_Current_eq_zero_of_sep` (Lemma 3.1),
  `asymptoticTheta_subPhase_of_bipartition` (Lemma 4.2),
  `hasFiniteRangePotentialAt_betheQuasiPotential` (`Corollary 4.3`).
- **Generalised & polynomial $T\bar{T}$ (Theorem 2.2, `Remark 2.2`)**:
  `thsummaryttbar` and `isTTBarDeformation_of_polynomial_deformationW` (repaired with alternating
  weights `(-1)^b w_{a+b} \binom{a+b}{a}`) in `MainTheorems.lean`.
- **Finite-volume, infinite-volume & box TBA (Theorem 4.4, Theorem 2.3,
  Theorem 4.5)**: `theoTBA_hamiltonian`, `thsummaryTBA`, `theoTBA2`,
  `takesLocalTBAForm_ldaPartitionFunction_poly` (`MainTheorems.lean`),
  `takesTracerTBAForm_hamiltonian`, `takesTBAForm_hamiltonian` (`TracerBoxTBA.lean`), plus Appendix A
  `det_submatrix_outLapMatrix_eq_sum_rootedInForest` (`DirectedMatrixTree.lean`) and Appendix B
  `isContDiffDiffeomorph_meanFieldY` / `eulerLagrange_iff_occupationFun_lda` (`FiniteVolumeTBA.lean`).

## Formalization Notes

Seven compiled statement discrepancies were identified in `main.tex`
(`arXiv:2312.14855v1`) during formalization. Each is resolved collegially by a verified
standard-Lean-axioms counterexample theorem in `namespace Papers.arxiv_2312_14855` and a sharp
repaired formulation:

1. **Missing $(2\pi)^{-N}$ factor in Eq. (20) (`main.tex:418-420`, `arXiv:2312.14855v1`)**:
   - Eq. (20) omits the $(2\pi)^{-N}$ phase-space normalization factor that appears in the GGE/LDA
     partition function formulas of Sections 3.5 and 5.3 and in the limiting TBA free energy Eq. (24).
     For a free gas ($\psi \equiv 0$) on $[-1/2, 1/2]^2$ at $L = 1$, omitting $(2\pi)^{-N}$ gives
     $-1 \neq -(2\pi)^{-1}$.
   - Counterexample: `Papers.arxiv_2312_14855.fLsummary_missing_twoPi_counterexample`
     (`FiniteVolumeTBA.lean`).
   - Formalization: `tracerLDAPartitionFunction` (`SystemDefs.lean`) includes $(2\pi)^{-N}$ matching
     the general GGE/LDA partition function in Section 3.5, yielding the exact finite- and
     infinite-volume TBA laws.

2. **Unsigned binomial weights in `Remark 2.2` (Eq. (19), `main.tex:411`, `arXiv:2312.14855v1`)**:
   - `Remark 2.2` writes $w_{ab} = w_{a+b}\binom{a+b}{a}$ (and line 406 prints `c = 1, 3, 4, ...`).
     Expanding $(\theta_i - \theta_j)^{a+b}$ requires an alternating sign $(-1)^b$: with unsigned
     symmetric weights $W_{ab} = W_{ba}$ and an even spatial kernel $h(-x) = h(x)$, antisymmetry
     of the density-current bilinear makes the sum vanish identically ($0 \neq -1$ at $N = 2$ for
     $w(x, \theta) = \theta / 2$).
   - Counterexample: `Papers.arxiv_2312_14855.ttbar_conventional_unsigned_weights_counterexample`
     (`TTBarFlow.lean`).
   - Formalization: `sum_ttbarBilinear_polynomial_eq_genTTBarRHS` (`TTBarFlow.lean`) and
     `isTTBarDeformation_of_polynomial_deformationW` (`MainTheorems.lean`) use the alternating
     weights $w_{a,b}(x) = (-1)^b w_{a+b}\binom{a+b}{a} h(x)$.

3. **Numerator $A / (1 - A)$ vs. $(1 - A)^{-1}$ in finite/infinite TBA bounds (`main.tex:467, 1174, 1277-1290, 1329`, `arXiv:2312.14855v1`)**:
   - Theorem 4.4 (`main.tex:1174`), the finite-volume TBA bound (`main.tex:1290`), the finite-volume
     partition-function bound (`main.tex:1285`), and Theorem 2.3 (Eq. (26), `main.tex:467`) write
     $A / (1 - A)$ instead of $(1 - A)^{-1}$ (and the $\beta_+$ threshold definition at
     `main.tex:1329` writes $\log(A/(1-A))$ instead of $\log((1-A)^{-1})$). Because the tree-ratio
     sequence starts at $a_1 = 1$, $a_N \le A^{N-1}$ gives $\sum_{N=1}^\infty a_N \le (1 - A)^{-1}$
     and $f_L, f \le -F/(2\pi)$, which violates $|f_L| \le (F/(2\pi)) A/(1-A)$ whenever $F > 0$ and
     $0 \le A < 1/2$.
   - Counterexamples (with $A = 1/4$):
     `Papers.arxiv_2312_14855.theoTBA_bound_A_div_one_sub_A_counterexample`
     (`FiniteVolumeTBA.lean`) and
     `Papers.arxiv_2312_14855.theoTBA2_bound_A_div_one_sub_A_counterexample`
     (`TBACounterexamples.lean`).
   - Formalization: `finiteVolFreeEnergy_eq_tba`, `theoTBA_hamiltonian`, `theoTBA2_local`, and
     `thsummaryTBA` prove the sharp bounds $|f_L| \le \frac{F}{2\pi(1-A)}$ and
     $-\frac{F}{2\pi(1-A)} \le f \le -\frac{F}{2\pi} \le 0$ for all $0 \le A < 1$.

4. **Unqualified global uniqueness of the local TBA solution (`main.tex:459, 1320`, `arXiv:2312.14855v1`)**:
   - Theorem 2.3 (`main.tex:459`) and Theorem 4.5 (`main.tex:1320`) state unqualified uniqueness of
     $\varepsilon(x, \theta) \in \mathbb{R}$, whereas the proof (`main.tex:1474-1490`) restricts to
     solutions satisfying a uniform upper bound on $e^{-\varepsilon(x, \theta)}$. Without
     $e^{-\varepsilon}\varphi_{\mathrm{tot}} \le c < 2\pi$, $\alpha = y e^{-y}$ admits a second
     branch $y_2 > 1$ producing a distinct measurable integrable solution everywhere on
     $\mathbb{R}^2$ with strictly smaller free energy.
   - Counterexample (with $A < 1/10$):
     `Papers.arxiv_2312_14855.theoTBA2_nonuniqueness_counterexample`
     (`TBACounterexamples.lean`).
   - Formalization: `localTBAPseudoEnergy_unique_of_bound` (`InfiniteVolumeTBA.lean`),
     `thsummaryTBA`, and `theoTBA2` (`MainTheorems.lean`) establish uniqueness among measurable
     integrable solutions satisfying $e^{-\varepsilon'(x,\theta)}\varphi_{\mathrm{tot}} \le c < 2\pi$.

5. **Missing boundary term in the sign-integral formula (Section 4.4, `main.tex:1062`, `arXiv:2312.14855v1`)**:
   - Integrating $w(x', \theta) = \frac{1}{2}\psi_x(x', \theta)$ against $\mathrm{sgn}(x - x')$
     yields $\psi(x, \theta) - \frac{1}{2}(\psi(\varepsilon, \theta) + \psi(-\varepsilon, \theta))$,
     and standing symmetry $\psi(-x, -\theta) = \psi(x, \theta)$ does not force
     $\psi(\varepsilon, \theta) + \psi(-\varepsilon, \theta) = 0$ (e.g., $\psi(x, \theta) =
     \cos\theta$).
   - Counterexample: `Papers.arxiv_2312_14855.psiLambda_sign_integral_counterexample`
     (`TTBarFlow.lean`).
   - Formalization: `integral_sign_mul_deformationW` proves the exact identity with the boundary
     term, `scale_ψ_eq_mul_integral_sign_deformationW_of_add_eq_zero` proves the sign-integral
     formula when $\psi(\varepsilon, \theta) + \psi(-\varepsilon, \theta) = 0$, and
     `ofScatteringShift_scale_ψ_eq_mul_integral_sign_deformationW` proves it unconditionally for
     Eq. (7). All Section 4.4 flow proofs depend only on derivatives/differences of $\psi$ and hold
     unconditionally.

6. **Placement of $(2\pi)^{-1}$ in intermediate step of the Schwinger–Dyson equation (`main.tex:1296`, `arXiv:2312.14855v1`)**:
   - Line 1296 places $(2\pi)^{-1}$ outside the $n$-th power as
     $\frac{1}{2\pi n!}(\int \dots)^n$ instead of $\frac{1}{n!}((2\pi)^{-1} \int \dots)^n$,
     causing the $n = 0$ term to evaluate to $(2\pi)^{-1} \neq 1$.
   - Counterexample: `Papers.arxiv_2312_14855.yEquation_intermediate_step_counterexample`
     (`ForestResummation.lean`).
   - Formalization: `treeGeneratingFun_schwingerDyson` (`ForestResummation.lean`) proves the exact
     exponential Schwinger–Dyson equation matching line 1297.

7. **Arborescence orientation in Appendix A matrix-tree theorem (`main.tex:1530-1540`, `arXiv:2312.14855v1`)**:
   - Appendix A (`Theorem A.1`) defines the row-zero-sum outgoing Laplacian `outLapMatrix K` for
     asymmetric $K_{ij} \in \mathbb{R}$, whose $(\alpha|\alpha)$ principal minor expands over
     $\alpha$-rooted **in-arborescence** spanning forests rather than out-arborescences (for
     symmetric Gaudin kernels $K_{ij} = \psi_{x\theta}(x_i - x_j, \theta_i - \theta_j)$, both
     orientations coincide).
   - Counterexample: `Papers.arxiv_2312_14855.appendix_directed_matrix_tree_out_counterexample`
     (`DirectedMatrixTree.lean`).
   - Formalization: `det_submatrix_outLapMatrix_eq_sum_inForest` and
     `det_submatrix_outLapMatrix_eq_sum_rootedInForest` (`DirectedMatrixTree.lean`) prove the full
     multi-root directed matrix-tree theorem over any commutative ring for $\alpha$-rooted
     in-arborescence forests.
