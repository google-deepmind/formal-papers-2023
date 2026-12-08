# Formalization of *Considering a superposition of classical reference frames* (`arXiv:2312.13540v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical claims in Elliott Tammaro, Hunter Angle, and Edmund Mbadu,
*"Considering a superposition of classical reference frames"*, `arXiv:2312.13540v1` (*Journal of
Mathematical Physics* 64(12), 2023; source file
`SuperpositionofReferenceFrames.tex`), that fail literally under the
paper's stated hypotheses, together with the verified counterexamples and adjusted formulations proved in
`Papers/arxiv_2312_13540/` under standard Lean axioms.

---

### 1. Two-Rotation Superposition Probability at $\theta = \pi$

- **Compiled location**: Section II, `\label{rotationonly}` and lines
  120–124 of `SuperpositionofReferenceFrames.tex` (`arXiv:2312.13540v1`).
- **Issue**: The paper writes the two-rotation superposition
  $\Psi(R) = \delta(R - R(+\theta, \hat{\mathbf{n}})) + \delta(R - R(-\theta, \hat{\mathbf{n}}))$
  and states that the two orientations $R(+\theta, \hat{\mathbf{n}})$ and
  $R(-\theta, \hat{\mathbf{n}})$ occur with equal probability $50\%$ / $50\%$ for a nonzero rotation
  angle. However, in $SO(3)$, $R(+\theta, \hat{\mathbf{n}}) = R(-\theta, \hat{\mathbf{n}})$ holds
  whenever $\sin\theta = 0$—not only at the identity $\theta = 0$, but also for every half-turn
  $\theta = \pi$ (a non-identity $180^\circ$ rotation about $\hat{\mathbf{n}}$). At $\theta = \pi$,
  the two delta terms coincide and collapse to $2\,\delta_{R(\pi, \hat{\mathbf{n}})}$, which
  assigns normalized discrete Born probability $1 \ne 1/2$ to $\{R(+\pi, \hat{\mathbf{n}})\}$.
- **Formalized counterexample**: `Papers.arxiv_2312_13540.twoRotationSuperposition_pi_counterexample`
  in `Papers/arxiv_2312_13540/Basic.lean` constructs the explicit non-identity rotation
  $R(\pi, \mathbf{e}_3) \ne I$ in `Matrix.specialOrthogonalGroup (Fin 3) ℝ`, proves
  $R(+\pi, \mathbf{e}_3) = R(-\pi, \mathbf{e}_3)$, and shows
  `discreteBornProb (twoRotationSuperposition Real.pi (northPole 3)) {so3AxisAngle Real.pi (northPole 3)} = 1 ≠ 1 / 2`.
- **Formalization**: `Papers.arxiv_2312_13540.so3AxisAngle_pos_eq_neg_iff` characterizes exact
  coincidence by $\sin\theta = 0$, and
  `Papers.arxiv_2312_13540.discreteBornProb_twoRotationSuperposition_of_sin_ne_zero` proves the
  $1/2$ / $1/2$ Born probability split for every unit axis $\hat{\mathbf{n}}$ and angle $\theta$
  satisfying $\sin\theta \ne 0$.

---

### 2. Identity-Fiber Condition vs. Convolution Invertibility of Frame Superpositions

- **Compiled location**: Section III, `\label{theidentity}` at line
  176 (lines 175–177, with motivating introduction in Section II, line 102) of
  `SuperpositionofReferenceFrames.tex` (`arXiv:2312.13540v1`).
- **Issue**:
  1. **Pointwise identity-fiber equation is strictly weaker than a convolution inverse** (lines
     175–177): Evaluating the composition integral solely on the identity fiber
     $\mathcal{S}_1 = \{(g, h) \mid g \cdot h = 1\}$, i.e. requiring
     $(\Psi_{OO'} * \Psi_{O'O})(\{1\}) = 1$ (`IsIdentityFiberInverse`), does not imply that the
     composed wavefunctional equals the identity delta functional $\delta_1$
     (`IsConvolutionInverse`), because nontrivial off-identity mass can remain outside $\{1\}$.
  2. **Non-invertibility of non-atomic and multi-branch superpositions** (lines 175–177; cf. line
     102): The paper asserts that a general frame superposition $\Psi_{OO'}$ possesses an inverse
     wavefunctional $\Psi_{O'O}$ characterized by Eq. `\ref{theidentity}` and corresponding to
     $\Psi_{OO'} * \Psi_{O'O} = \delta_1$. In the convolution algebra of complex measures on $G$
     (in particular $SO(3)$ and $E(3)$), neither a non-degenerate two-rotation superposition at
     $\theta = \pi/2$ nor any Haar-density wavefunctional `μ₀.withDensityᵥ Ψ` on a diffuse
     measure space (such as Haar measure on $SO(3)$) admits a convolution inverse: the convolution
     of a density measure with any complex measure remains absolutely continuous with respect to
     $\mu_0$, so its mass on $\{1\}$ is always $0 \ne 1 = \delta_1(\{1\})$.
- **Formalized counterexamples** (in `Papers/arxiv_2312_13540/Composition.lean`):
  - `Papers.arxiv_2312_13540.identityFiberInverse_not_convolutionInverse_counterexample`: exhibits
    an explicit pair of two-rotation superpositions on $SO(3)$ satisfying
    `IsIdentityFiberInverse` while failing `IsConvolutionInverse`.
  - `Papers.arxiv_2312_13540.twoRotation_pi_half_no_convolutionInverse`: proves that the
    equal-weight two-rotation superposition at $\theta = \pi/2$ about $\mathbf{e}_3$ has no
    convolution inverse in `ComplexMeasure (Matrix.specialOrthogonalGroup (Fin 3) ℝ)`.
  - `Papers.arxiv_2312_13540.wavefunctionalOfDensity_no_inverse_of_measure_singleton_zero` and
    `Papers.arxiv_2312_13540.wavefunctionalOfDensity_so3_no_inverse`: prove that no integrable
    density wavefunctional on any group with $\mu_0(\{1\}) = 0$ (in particular Haar measure on
    $SO(3)$) has a convolution inverse.
- **Formalization**: `Papers.arxiv_2312_13540.isConvolutionInverse_smul_deltaFrame` proves that
  every nonzero deterministic (single-branch) frame state $c\,\delta_{g_0}$ ($c \ne 0$) has the
  exact two-sided convolution inverse $c^{-1}\,\delta_{g_0^{-1}}$.

---

### 3. Missing $1/L$ Normalization Factor in the 1D Shrinking-Interval Limit

- **Compiled location**: Appendix A, line 256 of
  `SuperpositionofReferenceFrames.tex` (`arXiv:2312.13540v1`).
- **Issue**: After introducing the length-normalized indicator $L^{-1}\int_L dx\,\delta(x - x_0)$
  at line 248 (and restoring the inverse area/volume factor at lines 270, 272, 276, and 279), line
  256 omits the factor $L^{-1}$ and writes
  $\lim_{L \to 0} \int_L dx\,\delta(x - x_0) = \delta(X - x_0)$. Without dividing by $L$, for any
  test function $\varphi$ continuous at $X$, the unnormalized shrinking-interval integral
  $\int_{X - L/2}^{X + L/2} \varphi(x)\,dx$ converges to $0$ as $L \to 0^+$ rather than
  $\varphi(X) = \langle \delta_X, \varphi \rangle$ (e.g., $0 \ne 1$ for $\varphi \equiv 1$);
  conversely, under the literal indicator evaluation $\int_L dx\,\delta(x - x_0) = \mathbf{1}_{x_0 \in L}$,
  the value at $x_0 = X$ equals $1$ identically for all $L > 0$, contradicting the $0$ limit of the
  unnormalized integral.
- **Formalized counterexample**:
  `Papers.arxiv_2312_13540.unnormalized_interval_dirac_counterexample` in
  `Papers/arxiv_2312_13540/AppendixDelta.lean`.
- **Formalization**: `Papers.arxiv_2312_13540.tendsto_inv_length_interval_dirac` and
  `Papers.arxiv_2312_13540.inv_length_interval_dirac_limit` prove that restoring the factor
  $L^{-1}$ yields
  $\lim_{L \to 0^+} L^{-1} \int_{X - L/2}^{X + L/2} \varphi(x)\,dx = \varphi(X) = \int \varphi\,d\delta_X$
  for every test function $\varphi$ continuous at $X$ and locally integrable near $X$.

## Source & Attribution

- **Title**: *Considering a superposition of classical reference frames*
- **Author(s)**: Elliott Tammaro, Hunter Angle, Edmund Mbadu
- **Copyright**: Copyright © 2023 Elliott Tammaro, Hunter Angle, Edmund Mbadu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.13540 (`arXiv:2312.13540v1`); DOI: https://doi.org/10.1063/5.0144924; Journal of Mathematical Physics, Vol. 64, Issue 12 (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a Lean 4 formalization of the mathematical constructions and results of
Tammaro, Angle, and Mbadu (*J. Math. Phys.* 64(12), 2023; `arXiv:2312.13540v1`,
`SuperpositionofReferenceFrames.tex`). All proofs rely strictly on
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no additional axioms or
postulates.

Frame transformations are modeled on the canonical Euclidean isometry group
`EuclideanSpace ℝ (Fin 3) ≃ᵃⁱ[ℝ] EuclideanSpace ℝ (Fin 3)` (equipped with its operator-norm
topology and Borel structure) and the special orthogonal group
`Matrix.specialOrthogonalGroup (Fin 3) ℝ`. Reference-frame wavefunctionals are unified via
`MeasureTheory.ComplexMeasure G`, subsuming both continuous densities (`μ₀.withDensityᵥ Ψ`) and
Dirac delta superpositions (`VectorMeasure.dirac`).

## Scope and Mathematical Fidelity

- **Sections I–IV** (`Basic`, `Composition`, `WavefunctionTransform`, `WavefunctionChainRule`,
  `ParametricIntegral`, `WavefunctionDerivatives`, `Schrodinger`, `SchrodingerWitness`): formalizes
  every mathematical construction, transformation law, differentiation-under-the-integral argument,
  and Schrödinger equation invariance result in the paper, together with an explicit non-degenerate
  two-particle distinct-mass interacting harmonic witness.
- **Appendix A** (`AppendixDelta`): formalizes the finite-dimensional shrinking-set and
  sublevel-tube Dirac limits in $1$, $2$, $N$, and $2M$ dimensions, including curved circle and
  sphere specializations proved via coarea disintegration and local graph charts. For the heuristic
  $N \to \infty$ continuation to function spaces (Appendix A, lines 281–285), which the authors
  explicitly state they do not prove as an infinite-dimensional path-integral limit, the formalization
  provides the rigorous measure-theoretic composition-fiber delta bridge on `ComplexMeasure G`
  (`compositionFiber_delta_bridge`, `compositionFiber_delta_bridge_rigidEuclidean3`,
  `compositionFiber_delta_bridge_so3`).
- **Formalization notes**: Three mathematical inaccuracies in `arXiv:2312.13540v1`—the $\theta = \pi$ collapse
  of the two-rotation superposition, the distinction between the identity-fiber equation and
  convolution invertibility (and non-invertibility of multi-branch/density wavefunctionals), and the
  omitted $L^{-1}$ factor in Appendix A line 256—are documented with verified counterexamples and
  adjusted formulations in `## Formalization Notes`.

## Module Map

### Entry Point
- `Papers/arxiv_2312_13540/`: re-exports all nine modules below.

### Paper Modules (`namespace Papers.arxiv_2312_13540`)
- `Papers/arxiv_2312_13540/Basic.lean`: Sections I–II — spacetime coordinate lifts
  (`spacetimeLift`), two-position superpositions, Born probability densities and set probabilities
  (`bornDensity`, `bornSetProb`, `wavefunctionalOfDensity`), Dirac frame states and discrete Born
  rule (`deltaFrame`, `atomicBornWeight`, `discreteBornProb`), 3D axis-angle rotations
  (`so3AxisAngle`), the two-rotation superposition (`twoRotationSuperposition`), repaired
  $\sin\theta \ne 0$ $1/2$-probability theorem, and $\theta = \pi$ counterexample.
- `Papers/arxiv_2312_13540/Composition.lean`: Section III — composition fibers
  (`compositionFiber`, `identityFiber`), vector-measure frame composition (`composeFrames`),
  Haar-density convolution (`convDensity`, `composeFrames_wavefunctionalOfDensity`), single-delta
  composition, four-term composed two-rotation superpositions, associativity, and identity-fiber
  vs. convolution inverses (`IsIdentityFiberInverse`, `IsConvolutionInverse`) with counterexamples
  and deterministic frame inverse.
- `Papers/arxiv_2312_13540/WavefunctionTransform.lean`: Section IV — diagonal $E(3)$ action on
  $N$-particle configurations (`Config3`, `diagEuclideanAction`), $N$-particle and $1$-particle
  wavefunction transforms (`transformWavefunction`, `transformWavefunction1`), convolution
  compatibility, and compactly supported frame measures (`IsCompactlySupportedMeasure`).
- `Papers/arxiv_2312_13540/WavefunctionChainRule.lean`: Section IV — particle partial derivatives
  (`particlePartial`, `particleSecondPartial`, `particleLaplacian`), Jacobian orthogonality for
  $g \in E(3)$, and single-frame chain rules and Laplacian invariance.
- `Papers/arxiv_2312_13540/ParametricIntegral.lean`: Section IV — four-measure Jordan
  decomposition and dominated Fréchet and time differentiation under `ComplexMeasure` scalar
  integrals.
- `Papers/arxiv_2312_13540/WavefunctionDerivatives.lean`: Section IV — dominated and
  compact-support commutation of first/second spatial partials, Laplacians, and time derivatives
  with `transformWavefunction` and `transformWavefunction1`.
- `Papers/arxiv_2312_13540/Schrodinger.lean`: Section IV — Euclidean-invariant potential
  factorization (`IsEuclideanInvariantPotential`,
  `isEuclideanInvariantPotential_of_pairwiseDistances`,
  `integral_potential_mul_eq_mul_transformWavefunction`) and $N$-particle / $1$-particle
  Schrödinger equation invariance (`SatisfiesSchrodingerOn`, `schrodinger_invariant_of_dominated`,
  `schrodinger_invariant_of_compactSupport`, `schrodinger_invariant_of_so3`).
- `Papers/arxiv_2312_13540/SchrodingerWitness.lean`: Section IV — bounded-$C^{2,1}$ Schrödinger
  invariance for arbitrary $E(3)$ complex measures (`schrodinger_invariant_of_bounded`) and a
  non-vacuous $N = 2$ distinct-mass interacting harmonic-pair witness with a non-degenerate
  two-rotation superposition (`harmonicPairWavefunction_twoRotation_witness`).
- `Papers/arxiv_2312_13540/AppendixDelta.lean`: Appendix A — 1D and 2D Dirac indicators, Note 3
  counterexample and repaired $L^{-1}$ limit, shrinking-disk and curved sublevel-tube limits in
  dimensions $2$, $N$, and $2M$ (`evenDimPairIsometry`, `tendsto_inv_volume_sublevelTube_evenDim`),
  and the functional composition-fiber delta bridge (`compositionFiber_delta_bridge`).

### Reusable Supporting Modules (`PaperLib/`)
- `PaperLib/MeasureTheory/VectorMeasure/Convolution.lean`: multiplicative and additive
  vector-measure convolution (`mconv`, `conv`), total-variation bounds, Dirac convolutions, Fubini
  theorems, and associativity.
- `PaperLib/Analysis/Normed/AffineTopology.lean`: scoped operator-norm topology and Borel
  structure on affine isometry equivalences (`AffineIsometryEquiv.OperatorNorm`) and closed
  embeddings of $SO(d)$ and $SE(d)$.
- `PaperLib/Analysis/Distribution/ShrinkingTubeDirac.lean`: shrinking-set Dirac averages,
  Hörmander–Gel'fand–Shilov hypersurface Dirac measure and pullback (`levelSetDiracMeasure`,
  `pullbackDiracEval`), coarea disintegration on sublevel tubes, unconditional $C^1$/$C^2$
  sublevel-tube limits, curved sphere specialization, and critical-point sharpness.
