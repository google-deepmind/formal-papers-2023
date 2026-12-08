# `arxiv-2308.09203`: Invariant Geometric Structures on Complex Almost Abelian Lie Groups

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of the mathematical definitions, lemmas, propositions, theorems, corollaries, and proofs of `arXiv:2308.09203v1` (`project_B-AMS.tex`). All Lean declarations reside inside `namespace Papers.arxiv_2308_09203`.

## Formalization Notes

The notes below record discrepancies observed in the compiled source `project_B-AMS.tex` (`arXiv:2308.09203v1`) during the Lean 4 formalization under `Papers/arxiv-2308.09203/`.

### 1. Skew-Hermitian symmetry of $\widehat{\omega}$ and $\Gamma$ (Section 4, Proof I, lines 572 and 676)

- **Source claim (`arXiv:2308.09203v1`, `project_B-AMS.tex:572, 676`)**:
  In Proof I of Theorem 1.1, after setting $\widehat{\omega}_{ij} = \frac{i}{2}\widehat{h}_{ij}$ and $\Gamma = X^\top \widehat{\omega} \overline{X}$, line 572 asserts that $\overline{\widehat{\omega}}^\top = \widehat{\omega}$ (claimed to follow from $\overline{\omega}^\top = \omega$), and line 676 asserts that $\overline{\Gamma}^\top = \Gamma$.
- **Mathematical correction**:
  For a Hermitian metric $h$, the fundamental $2$-form $\omega = -\mathrm{Im}\,h = \frac{i}{2}\widehat{h}_{ij} X^i \wedge \overline{X}^j$ is real ($\overline{\omega} = \omega$) and antisymmetric, while the positive-definite Hermitian matrix $\widehat{h}$ satisfies $\overline{\widehat{h}}^\top = \widehat{h}$. Because $\overline{i/2} = -i/2$, the coefficient matrix $\widehat{\omega} = \frac{i}{2}\widehat{h}$ and the congruent matrix $\Gamma = X^\top \widehat{\omega} \overline{X}$ are **skew-Hermitian** ($\overline{\widehat{\omega}}^\top = -\widehat{\omega}$ and $\overline{\Gamma}^\top = -\Gamma$) rather than Hermitian. Moreover, since $\widehat{h}$ is positive definite, the $(d+1, d+1)$ entry of $\widehat{\omega}$ (and of $\Gamma$) is nonzero, so $\overline{\widehat{\omega}}^\top \neq \widehat{\omega}$ and $\overline{\Gamma}^\top \neq \Gamma$ for every multiplicity function $\aleph$, every $t \in \mathbb{C}$, and every Hermitian metric $h$ on `SimpConnAlmostAbelian ℵ`.
- **Formal counterexamples and repair (`Papers/arxiv-2308.09203/NonexistenceKahlerProofI.lean`)**:
  - Counterexamples: `omegaHatMatrix_conjTranspose_ne_self` and `gammaMatrix_conjTranspose_ne_self`.
  - Skew-Hermitian identities: `conjTranspose_omegaHatMatrix` and `conjTranspose_gammaMatrix`.
  - Preservation of Proof I: Taking the conjugate transpose of $\left(-J(\aleph) \oplus 0\right)^\top \Gamma = 0$ multiplies the equation by $-1$ and still yields the exact equivalence with $\Gamma \left(\overline{-J(\aleph)} \oplus 0\right) = 0$, formalized in `neg_jordanBlockEmbed_transpose_mul_gammaMatrix_eq_zero_iff` and completing `not_exists_isLeftInvariant_isKahler_proofI`.

### 2. Typographical wedge-factor, omitted coefficient, and index typos in Proof I (Section 4, lines 602, 606, 610, and 688)

- **Source text (`arXiv:2308.09203v1`, `project_B-AMS.tex:602, 606, 610, 688`)**:
  - Lines 602, 606, and 610 (the system of PDEs for $d\omega = 0$) omit the conjugation bar on the third $1$-form factor, printing $dz^b$ in place of $d\overline{z}^b$.
  - Lines 606 and 610 omit the matrix entry factor $X_a^i$ in term $II$, printing $\widehat{\omega}_{ij} \frac{\partial}{\partial \overline{z}^n} \overline{X}_b^j \, d\overline{z}^n \wedge dz^a \wedge dz^b$ instead of $\widehat{\omega}_{ij} X_a^i \frac{\partial}{\partial \overline{z}^n} \overline{X}_b^j \, d\overline{z}^n \wedge dz^a \wedge d\overline{z}^b$ (compare lines 592, 616 in case (i), and 629 in case (iii), which include $X_a^i$).
  - Line 688 (case (iii)) prints $a \neq b$ and $b \neq n$ instead of $a \neq n$ and $b \neq n$ (compare line 626).
- **Formalization**:
  The Dolbeault calculation `mextDerivₗ_mapCoeff_ofReal_fundamentalForm_eq_del_add_delBar` and the resulting matrix PDE `neg_jordanBlockEmbed_transpose_mul_gammaMatrix_eq_zero` in `Papers/arxiv-2308.09203/NonexistenceKahlerProofI.lean` formalize the intended $(1,0)$- and $(0,1)$-coframe expressions and full $(a,b)$ index cases.

### 3. Typographical repeated index in Proof II (Section 4, line 741)

- **Source text (`arXiv:2308.09203v1`, `project_B-AMS.tex:741`)**:
  Line 741 prints $\omega_{\overline{i}\overline{j}} = \omega_{\overline{i}\overline{j}} = 0$ instead of $\omega_{ij} = \omega_{\overline{i}\overline{j}} = 0$ (matching the preceding display at line 739: $\omega(X_i, X_j) = 0$, $\omega(\overline{X}_i, \overline{X}_j) = 0$).
- **Formalization**:
  Both the $(1,0)$-$(1,0)$ vanishing (`baseChange_bilinFormAt_lie_holomorphicPart_eq_zero`) and $(0,1)$-$(0,1)$ vanishing (`baseChange_bilinFormAt_lie_antiholomorphicPart_eq_zero`) are proved in `Papers/arxiv-2308.09203/NonexistenceKahler.lean`.

## Source & Attribution

- **Title**: *Invariant Geometric Structures on Almost Abelian Lie Groups* (compiled LaTeX manuscript title: *Invariant Geometric Structures on Complex Almost Abelian Lie Groups*)
- **Author(s)**: Zhirayr Avetisyan, Abigail Brauer, Oderico-Benjamin Buran, Jimmy Morentin, Tianyi Wang
- **Copyright**: Copyright © 2023 Zhirayr Avetisyan, Abigail Brauer, Oderico-Benjamin Buran, Jimmy Morentin, Tianyi Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09203 (`arXiv:2308.09203v1`); arXiv math.DG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every theorem and definition in this formalization relies solely on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external megatheorems, and zero open-conjecture hypotheses. All compiled items in Sections 1–5 of `arXiv:2308.09203v1` are formalized faithfully on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers, together with sharpness witnesses in the Abelian ($\aleph = 0$) and connected quotient regimes and formal counterexamples to the sign/symmetry oversight noted in `## Formalization Notes`.

## Module Map

| File | Mathematical Scope & Key Declarations |
| --- | --- |
| [`Papers/arxiv_2308_09203/`](Papers/arxiv_2308_09203/) | Top-level umbrella importing all eleven formalization modules |
| [`Preliminaries.lean`](Papers/arxiv_2308_09203/Preliminaries.lean) | Multiplicity functions `MultFunc`, Jordan block matrix `jordanMatrix`, complex almost Abelian Lie algebras `AlmostAbelianLieAlg`, matrix exponential `expJ`, and simply connected complex/real Lie group `SimpConnAlmostAbelian ℵ` (Section 2, Prop. 2.1 geometry) |
| [`ExponentialAndCenter.lean`](Papers/arxiv_2308_09203/ExponentialAndCenter.lean) | Faithful $(d+2) \times (d+2)$ matrix representation `repMatrix` and Lie algebra isomorphism `lieAlgebraEquiv` (Prop. 2.1), exponential map `expG` on $\ker(J(\aleph)) \oplus \mathbb{C}$ (Remark 2.2), $\exp_G(Z(\mathfrak{g})) \subseteq Z(G)$ (Lemma 2.3), central torus `centralTorusSubgroup`, center $Z(G)$, and identity component $Z(G)_0$ (Prop. 2.4) |
| [`HaarAndFrames.lean`](Papers/arxiv_2308_09203/HaarAndFrames.lean) | Left/right Haar measures `leftHaarMeasure`, `rightHaarMeasure` and modular function `modularFunc` bridged with `Measure.modularCharacter` (Prop. 3.1), generator vector fields `leftGenVecField`/`rightGenVecField` (Prop. 3.2), and global invariant frames/coframes `leftHoloFrame`, `rightHoloFrame`, `leftHoloCoframe`, `rightHoloCoframe`, `leftAntiHoloCoframe`, `rightAntiHoloCoframe` (Cor. 3.3, Remark 3.4) |
| [`HermitianStructures.lean`](Papers/arxiv_2308_09203/HermitianStructures.lean) | Smooth sesquilinear `(1, 0) ⊗ (0, 1)` forms `SesquilinearFormSection`, Hermitian forms `HermitianFormSection`, Hermitian metrics `HermitianMetric`, complexified Hermitian symmetry `complexifiedEval_symm` (Lemma 3.8), fundamental `(1, 1)`-form `HermitianMetric.fundamentalForm` (Def. 4.1), `SmoothTwoForm` embedding `hermitianMetricEquivSmoothTwoForm`, and Kähler predicate `HermitianMetric.IsKahler` (Def. 4.2) |
| [`InvariantHermitian.lean`](Papers/arxiv_2308_09203/InvariantHermitian.lean) | Coordinate and coframe wedge formulas `mapCoeff_ofReal_fundamentalForm_eq_sum_coord_wedge` and `mapCoeff_ofReal_fundamentalForm_eq_sum_leftCoframe_wedge` (Def. 4.1, Lemma 4.1), and constant positive-definite Hermitian matrix classification of left- and right-invariant Hermitian metrics `leftInvariantHermitianMetricEquivPosDef` (Cor. 3.7) |
| [`NonexistenceKahlerProofI.lean`](Papers/arxiv_2308_09203/NonexistenceKahlerProofI.lean) | Proof I of Theorem 1.1 (`not_exists_isLeftInvariant_isKahler_proofI`) via Dolbeault decomposition $d = \partial + \overline{\partial}$, coordinate PDEs, matrix $\Gamma = X^\top \widehat{\omega} \overline{X}$, and invertible cancellation, plus formal disproofs `omegaHatMatrix_conjTranspose_ne_self` and `gammaMatrix_conjTranspose_ne_self` |
| [`NonexistenceKahler.lean`](Papers/arxiv_2308_09203/NonexistenceKahler.lean) | Proof II of Theorem 1.1 (`not_exists_isLeftInvariant_isKahler_proofII`) via complexified Lie brackets and Chevalley–Eilenberg cocycles, Abelianity criterion for general complex Lie groups with invariant Kähler metrics, right-invariant nonexistence `not_exists_isRightInvariant_isKahler` (Theorem 4.2), and Abelian sharpness witness at $\aleph = 0$ (`exists_isLeftInvariant_isKahler_iff`, `exists_isRightInvariant_isKahler_iff`) |
| [`QuotientDescent.lean`](Papers/arxiv_2308_09203/QuotientDescent.lean) | Equivalence of discrete normal and central subgroups on connected groups (`discrete_normal_iff_le_center`), pullback and local-inverse descent of Hermitian metrics `pullbackQuotientHermitianMetric`, `descendHermitianMetric` (Prop. 5.1), left-invariant quotient equivalence (Cor. 5.2), and Kähler pullback/descent `isKahler_pullbackQuotientHermitianMetric_iff` (Prop. 5.3 Part 1) |
| [`ConnectedGroups.lean`](Papers/arxiv_2308_09203/ConnectedGroups.lean) | Explicit positive-definite Hermitian matrix classification on connected quotients (`leftInvariantHermitianMetricQuotientEquivPosDef`), connected quotient Kähler nonexistence `not_exists_isLeftInvariant_isKahler_quotient` (Prop. 5.3 Part 2), universal-cover isomorphism and general connected complex almost Abelian nonexistence `not_exists_isLeftInvariant_isKahler_of_isComplexAlmostAbelian`, and concrete witnesses (`Heisenberg`, `Aff(1, ℂ)`, Abelian torus) |
| [`InvariantTensors.lean`](Papers/arxiv_2308_09203/InvariantTensors.lean) | Smooth mixed `(m, n; p, q)`-tensor bundle sections `MixedTensorField`, functorial pullback `MixedTensorField.mpullback`, left/right invariance predicates, and elementary frame tensor bases `leftFrameTensorBasis`, `rightFrameTensorBasis` |
| [`InvariantTensorClassification.lean`](Papers/arxiv_2308_09203/InvariantTensorClassification.lean) | Global frame expansion and uniqueness `eq_sum_leftFrameTensorBasis`, `existsUnique_leftFrameTensorBasis_expansion` (Cor. 3.5), constant-coefficient characterization `isLeftInvariant_iff_const_leftTensorCoeff`, `isRightInvariant_iff_const_rightTensorCoeff` (Prop. 3.6), and `(0, 1; 0, 1)`-tensor equivalence `sesquilinearFormSectionEquivMixedTensorField` recovering Cor. 3.7 from Prop. 3.6 |
