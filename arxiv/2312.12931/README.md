# Spectral Synthesis of the Invariant Laplacian and Complexified Spherical Harmonics

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Annika Moucha, *Spectral synthesis of the invariant Laplacian and
complexified spherical harmonics* (`arXiv:2312.12931v2`, 2023), compiled from
`SchauderBasesSphericalHarmonics17Dec.tex`.

## Source & Attribution

- **Title**: *Spectral synthesis of the invariant Laplacian and complexified spherical harmonics*
- **Author(s)**: Annika Moucha
- **Copyright**: Copyright © 2023 Annika Moucha (`arXiv:2312.12931v2` preprint; published in *Studia Mathematica*, 2025; retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.12931 (`arXiv:2312.12931v2`, 2023); DOI: https://doi.org/10.4064/sm240507-14-1 (*Studia Mathematica*)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Verification**: Every theorem in `Papers.arxiv_2312_12931` is proved completely (`0` `sorry`)
  under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms
  and zero external axiomatized theorems.
- **Coverage**: Formalizes all compiled mathematical content across Sections 1–8 of `arXiv:2312.12931v2`:
  - The two-complex-variable domain $\Omega = \{(z, w) \in \widehat{\mathbb{C}}^2 : z w \ne 1\}$,
    its Fréchet space $\mathcal{H}(\Omega)$ of holomorphic functions, diagonals
    $\mathrm{L}_{\widehat{\mathbb{C}}}$ and $\mathrm{L}_{\mathbb{D}}$, shadow algebras
    $\mathcal{A}(\widehat{\mathbb{C}})$ and $\mathcal{A}(\mathbb{D})$, and invariant Laplacians
    $\Delta_{zw}$, $\Delta_{\widehat{\mathbb{C}}}$, and $\Delta_{\mathbb{D}}$.
  - Poisson Fourier modes $P_n^{-m}$, Jacobi polynomial representations, Fubini–Study orthogonality
    (Proposition 3.2), the rational Schauder basis $(f_{p,q})$, the combinatorial
    and hypergeometric/Beta identity (Theorem 8.1, Lemma 8.2 via
    Sheppard–Whipple transformations), the unconditional/absolute Schauder basis theorem
    (Theorem 3.4), and full spectral synthesis of $\Delta_{zw}$ on
    $\mathcal{H}(\Omega)$ and its shadow spaces.
  - Complex stereographic biholomorphism $S : \Omega \to \mathbb{S}_{\mathbb{C}}^2$, complexified
    and classical spherical harmonics, radial Euclidean Laplacian characterization
    (Section 6.3), $\mathrm{SU}(2)$-invariance of the Fubini–Study pairing, and
    the Schauder/Hilbert-space structure on $\mathcal{H}(\mathbb{S}_{\mathbb{C}}^2)$
    (Theorem 6.5).
  - The Möbius automorphism group $\mathcal{M} \le \mathrm{Aut}(\Omega)$, four-coset normal form,
    cross-ratio orbit invariant, complex zonal harmonics $Z_m$, Möbius pullback formula,
    stabilizer uniqueness (Theorems 7.1 and 7.9), reproducing
    property, and real spherical / hyperbolic zonal shadows (Corollaries 7.11 and 7.12).
- **Statement discrepancies**: Eleven minor statement discrepancies in the source preprint are
  repaired in the formalization and backed by explicit compiling counterexamples on canonical
  carriers in `Papers/arxiv_2312_12931/ErrataWitnesses.lean` and
  `Papers/arxiv_2312_12931/HypergeometricBeta.lean`, and documented under
  `## Formalization Notes` below.

## Module Map

- `Papers/arxiv_2312_12931/`: Umbrella export importing all 25 formalization modules.
- **Geometry & Function Spaces on $\Omega$**
  - `OmegaGeometry.lean`: Domain $\Omega$, affine/inverted charts, and involutions $\mathcal{S}, \mathcal{F}$.
  - `OmegaExhaustion.lean`: Diagonals $\mathrm{L}_{\widehat{\mathbb{C}}}, \mathrm{L}_{\mathbb{D}}$ and four-type compact exhaustion of $\Omega$.
  - `OmegaHolomorphic.lean`: Locally convex Fréchet space $\mathcal{H}(\Omega)$, locally uniform seminorms, and identity principles.
  - `OmegaLaplacian.lean`: Invariant Laplacian $\Delta_{zw}$, differential invariance, and eigenspaces $X_\mu(\Omega)$.
  - `ShadowAlgebras.lean`: Shadow algebras $\mathcal{A}(\widehat{\mathbb{C}}), \mathcal{A}(\mathbb{D})$ and spherical/hyperbolic Laplacians.
- **Poisson Fourier Modes, Combinatorial Identity & Spectral Synthesis**
  - `HypergeometricBeta.lean`: Generalized hypergeometric ${}_pF_q$ shifts and Euler Beta identities (Section 8.1).
  - `InnerTSum.lean`: Inner $t$-sum identity (Lemma 8.2) via Sheppard–Whipple transformations (Section 8.3).
  - `CombinatorialIdentity.lean`: Main combinatorial orthogonality identity (Theorem 8.1, Section 8.2).
  - `PoissonFourierModes.lean`: Poisson Fourier modes $P_n^{-m}$, series representations, symmetries, and Jacobi polynomial formulas.
  - `PoissonOrthogonality.lean`: Fubini–Study pairing $\langle \cdot, \cdot \rangle_\Omega$ and orthogonality (Proposition 3.2).
  - `OldSchauderBasis.lean`: Rational Schauder basis $(f_{p,q})_{p,q \ge 0}$ and coefficient bounds.
  - `PFMSchauderBasis.lean`: Unconditional/absolute Schauder basis $\{P_n^{-m}\}$ and orthonormal basis $\{Y_n^{-m}\}$ (Theorem 3.4).
  - `OmegaSpectralSynthesis.lean`: Eigenspace characterization $X_\mu(\Omega)$, uniqueness under unit-circle scalings, and Hilbert spaces $X_{4m(m+1)}(\Omega)$.
- **Complex Two-Sphere & Complexified Spherical Harmonics**
  - `ComplexTwoSphere.lean`: Complex two-sphere $\mathbb{S}_{\mathbb{C}}^2$, stereographic biholomorphism $S : \Omega \to \mathbb{S}_{\mathbb{C}}^2$, and Fréchet space $\mathcal{H}(\mathbb{S}_{\mathbb{C}}^2)$.
  - `RealSphericalHarmonics.lean`: Classical Euclidean/spherical Laplacians and homogeneous harmonic polynomials on $\mathbb{R}^d$ (Section 6.2).
  - `ComplexSphereCharts.lean`: Complex radial charts on $\mathbb{C}^3$ and Euclidean Laplacian $\Delta_{\mathbb{C}^3}$.
  - `SphericalHarmonicLaplacian.lean`: Homogeneous extension $\hat{G}$, radial Laplacian identity (Section 6.3), and the Jacobi formula in Lemma 6.1.
  - `InducedHarmonicPolynomials.lean`: Polynomiality of $\hat{G}$ (Lemma 6.1) and restriction isomorphism to real spherical harmonics.
  - `SphereMeasureInvariance.lean`: $\mathrm{SU}(2)$-invariance of $\langle\cdot,\cdot\rangle_\Omega$, self-adjointness of $\Delta_{\widehat{\mathbb{C}}}$, and $X_\mu(\widehat{\mathbb{C}}) \subseteq \mathcal{A}(\widehat{\mathbb{C}})$.
  - `ComplexSphericalHarmonics.lean`: Subspaces $\mathrm{CSH}(m)$, spherical PFM $Q_n^{-m}$, and Schauder/Hilbert-space theorems (Theorem 6.5).
- **Möbius Group, Zonal Harmonics & Shadows**
  - `MoebiusGroup.lean`: Automorphism group $\mathcal{M}$, four-coset normal form (Lemma 7.2), and composition identities (Lemmas 7.3 and 7.4).
  - `MoebiusInvariants.lean`: Cross-ratio invariant (Lemma 7.5) and $\mathcal{M}$-invariance of $\Delta_{zw}$.
  - `ComplexZonalHarmonics.lean`: Complex zonal harmonics $Z_m$, Möbius pullback (Proposition 7.6), stabilizer uniqueness (Theorems 7.1 and 7.9), and reproducing property (Corollary 7.10).
  - `ZonalShadows.lean`: Real spherical and hyperbolic zonal shadows $Z_m^{\widehat{\mathbb{C}}}$ and $Z_m^{\mathbb{D}}$ (Corollaries 7.11 and 7.12).
- **Source Discrepancy Witnesses**
  - `ErrataWitnesses.lean`: Explicit Lean 4 counterexample witnesses for the first ten source discrepancies documented in `## Formalization Notes` (with item 11 witnessed in `HypergeometricBeta.lean`).

## Upstream Canonical Carriers

Statements and proofs build directly on canonical upstream types and theories:
- `OnePoint ℂ`, `OnePoint.fubiniStudyDensity`, `OnePoint.crossRatio`, `OnePoint.diffeomorphSphere`,
  and `Matrix.specialUnitaryGroup.toPSL` (`TauCeti`).
- `Complex.UnitDisc` and standard complex analysis / measure theory (`Mathlib`).
- `TauCeti.Probability.uniformSphereMeasure` (`TauCeti.Probability.Distributions.Uniform.Sphere.Basic`).
- `MvPolynomial.harmonicSubmodule (Fin 3)` (`TauCeti.RingTheory.MvPolynomial.Harmonic`).
- `Polynomial.jacobiPoly` and Jacobi evaluations/bounds
  (`PaperLib.Analysis.OrthogonalPolynomials.{Jacobi,JacobiMaximum,JacobiShift}`).
- `ordinaryHypergeometric` and `Hypergeometric.generalized`
  (`PaperLib.Analysis.SpecialFunctions.{Hypergeometric.Gauss,Racah}`).
- `IsFrechetSpace`, `LocallyConvex.SchauderBasis`, `LocallyConvex.UnconditionalSchauderBasis`, and
  `LocallyConvex.SchauderBasis.IsAbsolute`
  (`PaperLib.Analysis.LocallyConvex.{Completion,PeriodicSchauder.Sec4_1_1.BasisTheory}`).

## Formalization Notes

Eleven minor statement discrepancies in `arXiv:2312.12931v2`
(`SchauderBasesSphericalHarmonics17Dec.tex`) were identified during formalization. Every item below
has an explicit, `sorry`-free counterexample theorem on canonical carriers satisfying all standing
assumptions of the paper in `Papers/arxiv_2312_12931/ErrataWitnesses.lean` (items 1–10) or
`Papers/arxiv_2312_12931/HypergeometricBeta.lean` (item 11), and the formalization proves the
mathematically valid statements:

1. **Radial exponent in the radial Euclidean Laplacian identity (Section 6.3, `SchauderBasesSphericalHarmonics17Dec.tex:1102`)**
   - **Printed statement**: The radial Laplacian identity in Section 6.3 writes the outer radial power
     factor in $\Delta_{\mathbb{C}^3} \hat{G}(\mathbf{z})$ as $|\mathbf{z}|_{\mathbb{C}}^{2-m}$
     (for $F \in \mathcal{H}(\Omega)$ and $m \in \mathbb{N}_0$, $\hat{G}(\mathbf{z}) =
     |\mathbf{z}|_{\mathbb{C}}^m (F \circ S^{-1})(\mathbf{z}/|\mathbf{z}|_{\mathbb{C}})$).
   - **Mathematical correction**: By $m$-homogeneity of $\hat{G}$ and second-order differentiation,
     the outer factor is $|\mathbf{z}|_{\mathbb{C}}^{m-2}$:
     $$\Delta_{\mathbb{C}^3}\hat{G}(\mathbf{z}) = |\mathbf{z}|_{\mathbb{C}}^{m-2}
       \left(\left(m(m+1)F - (1 - zw)^2 \partial_z \partial_w F\right) \circ S^{-1}\right)
       \left(\frac{\mathbf{z}}{|\mathbf{z}|_{\mathbb{C}}}\right).$$
   - **Lean witness & repair**: `Papers.arxiv_2312_12931.erratum_sphericalHarmonics_exponent`
     (`ErrataWitnesses.lean`) takes $m = 0$, $F = P_0^{-1}$, and $\mathbf{z} = (0, 0, 2) \in \Lambda$,
     proving $\Delta_{\mathbb{C}^3}\hat{G}(\mathbf{z}) = \frac{1}{2}$ whereas the
     $|\mathbf{z}|_{\mathbb{C}}^{2-m}$ expression evaluates to $8 \neq \frac{1}{2}$. The corrected
     identity is proved in `complexLaplacian3_complexSphericalHarmonicHat`
     (`SphericalHarmonicLaplacian.lean`).

2. **Eigenvalue sign on spherical shadows (Section 6.3, `SchauderBasesSphericalHarmonics17Dec.tex:1124`(ii))**
   - **Printed statement**: Item (ii) states that if $F \in X_{4m(m+1)}(\Omega)$, then
     $f(z) := F(z, -\overline{z})$ satisfies $\Delta_{\widehat{\mathbb{C}}} f = 4m(m+1) f$.
   - **Mathematical correction**: Pulling $\Delta_{zw} = 4(1 - zw)^2 \partial_z \partial_w$ back
     along $\ell_{\widehat{\mathbb{C}}}(z) = (z, -\overline{z})$ reverses sign because
     $\partial_{\overline{z}} F(z, -\overline{z}) = -(\partial_w F)(z, -\overline{z})$. Thus
     $\Delta_{\widehat{\mathbb{C}}} f = -4m(m+1) f$ for $\Delta_{\widehat{\mathbb{C}}} =
     4(1+|z|^2)^2 \partial_z \partial_{\overline{z}}$ (and $-m(m+1)f$ unscaled).
   - **Lean witness & repair**: `Papers.arxiv_2312_12931.erratum_sphereShadow_eigenvalue_sign`
     (`ErrataWitnesses.lean`) evaluates $m = 1$, $F = P_0^{-1} \in X_8(\Omega)$ at $z = 0$, showing
     $\Delta_{\widehat{\mathbb{C}}} f(0) = -8$ and $\Delta_{\widehat{\mathbb{C}}}^{\mathrm{unscaled}} f(0) = -2$,
     both distinct from $8 = 4m(m+1) f(0)$. The corrected signs are proved in
     `sphericalLaplaceSphere_shadowSphereFun_degree` (`ShadowAlgebras.lean`).

3. **Factor-of-`4` normalization mismatch between $\Delta_{zw}$ and $\Delta_{\widehat{\mathbb{C}}}, \Delta_{\mathbb{D}}$ (Sections 1 and 7.2, `SchauderBasesSphericalHarmonics17Dec.tex:425, 432–433, 1464, 1468`)**
   - **Printed statement**: The defining equation in Section 1 defines $\Delta_{zw} = 4(1-zw)^2
     \partial_z\partial_w$, whereas the defining equations for $\Delta_{\widehat{\mathbb{C}}}$ and
     $\Delta_{\mathbb{D}}$ in Section 1 omit the factor of $4$ in
     $(1+|z|^2)^2 \partial_z\partial_{\overline{z}}$ and $(1-|z|^2)^2 \partial_z\partial_{\overline{z}}$,
     yet `l.1464` and `l.1468` assign shadows of $X_{4m(m+1)}(\Omega)$ the eigenvalues $\mp 4m(m+1)$
     (whereas eigenvalues for the unscaled operators are $\mp m(m+1)$).
   - **Mathematical correction**: Matching the eigenspace index $4m(m+1)$ requires
     $\Delta_{\widehat{\mathbb{C}}} f = 4(1+|z|^2)^2 \partial_z\partial_{\overline{z}} f$ (eigenvalue
     $-4m(m+1)$) and $\Delta_{\mathbb{D}} f = 4(1-|z|^2)^2 \partial_z\partial_{\overline{z}} f$
     (eigenvalue $4m(m+1)$); equivalently, the unscaled operators have eigenvalues $\mp m(m+1)$.
   - **Lean witness & repair**: `Papers.arxiv_2312_12931.erratum_laplacian_factor_four`
     (`ErrataWitnesses.lean`) verifies at $m = 1$, $F = P_0^{-1}$ that the unscaled spherical and
     hyperbolic Laplacians at $0$ give $-2 \neq -8$ and $2 \neq 8$. Both the factor-`4` normalized
     operators (`sphericalLaplaceSphere`, `hyperbolicLaplaceDisc`) and the unscaled operators
     (`sphericalLaplaceUnscaled`, `hyperbolicLaplaceUnscaled`) are formalized in `OmegaLaplacian.lean`
     and `ShadowAlgebras.lean`.

4. **Omitted swap cosets in Lemma 7.2 (`SchauderBasesSphericalHarmonics17Dec.tex:1257–1268`)**
   - **Printed statement**: The explicit normal-form display in Lemma 7.2 asserts that every
     $T \in \mathcal{M}$ has the form $T = \varrho_\gamma \circ T_{z,w}$ or
     $T = \varrho_\gamma \circ T_{z,w} \circ \mathcal{F}$ for some $(z,w) \in \Omega \cap (\mathbb{C} \times \mathbb{C})$
     and $\gamma \in \mathbb{C}^*$.
   - **Mathematical correction**: As the paper itself uses in Lemma 7.3(d)–(e),
     Lemma 7.4, and Proposition 7.6, $\mathcal{M}$ also
     contains the swap involution $\mathcal{S}(z, w) = (w, z)$, giving a four-coset normal form:
     $\varrho_\gamma \circ T_{z,w}$, $\varrho_\gamma \circ T_{z,w} \circ \mathcal{F}$,
     $\varrho_\gamma \circ T_{z,w} \circ \mathcal{S}$, or $\varrho_\gamma \circ T_{z,w} \circ \mathcal{F} \circ \mathcal{S}$.
   - **Lean witness & repair**: `Papers.arxiv_2312_12931.erratum_moebiusGenerators_missing_swap`
     (`ErrataWitnesses.lean`) proves $\mathcal{S} \in \mathcal{M}$ while $\mathcal{S}$ lies outside
     the two-coset subset. The four-coset normal form is proved in `moebius_normalForm` (`MoebiusGroup.lean`).

5. **Coincidence boundary pairs in Lemma 7.5 (`SchauderBasesSphericalHarmonics17Dec.tex:1335–1339`) and the following remark (`1353–1358`)**
   - **Printed statement**: Lemma 7.5 characterizes the existence
     of $T \in \mathcal{M}$ with $T(z,w) = (z',w')$ and $T(u,v) = (u',v')$ purely by equality of
     cross ratios $[z, 1/w, u, 1/v] = [z', 1/w', u', 1/v']$.
   - **Mathematical correction**: On the boundary strata where the cross ratio equals $0$ or $\infty$,
     equality of cross ratios fails to guarantee even an automorphism of $\Omega$, because $[z, 1/w, u, 1/v] = 0$
     holds whenever $z = u$ or $w = v$ without equality of pairs,
     and $[z, 1/w, u, 1/v] = \infty$ holds whenever $z = 1/v$ or $w = 1/u$ without $(z,w) = \mathcal{F}(u,v)$.
     When $p = q$ (or $p = \mathcal{F}(q)$), an automorphism $T$ mapping $(p,q)$ to $(p',q')$ exists
     iff also $p' = q'$ (resp. $p' = \mathcal{F}(q')$).
   - **Lean witness & repair**: `Papers.arxiv_2312_12931.erratum_crossRatio_boundary_zero` and
     `Papers.arxiv_2312_12931.erratum_crossRatio_boundary_infty` (`ErrataWitnesses.lean`) provide
     concrete pairs in $\Omega$ with equal cross ratio $0$ (resp. $\infty$) that are not
     $\mathcal{M}$-conjugate. The repaired equivalence with explicit coincidence conditions is proved
     in `exists_moebius_map_pair_iff` (`MoebiusInvariants.lean`).

6. **Negative-index binomial notation in Corollary 6.4 (`SchauderBasesSphericalHarmonics17Dec.tex:1151`) and Schauder coefficient normalization in Theorem 6.5 (`1167`)**
   - **Printed statement**: The orthogonality formula in Corollary 6.4 writes
     $\binom{m}{n}\binom{m+n}{n}^{-1}$ without absolute values on $n$, and the Schauder coefficient
     formula in Theorem 6.5 writes a leading factor $\frac{2m+1}{2}$ before $\binom{m}{n}^{-1}\binom{m+n}{n}$.
   - **Mathematical correction**: As in Proposition 3.2, the binomial indices use
     $|n|$ for negative $n$; moreover, with the normalized probability measure $d\mathbf{x}$ on
     $\mathbb{S}_{\mathbb{R}}^2$ (matching $\frac{i}{\pi}\frac{d\eta\,d\overline{\eta}}{(1+|\eta|^2)^2}$
     on $\widehat{\mathbb{C}}$), the inner product $\langle Q_n^{-m}, Q_n^{-m}\rangle_{\mathbb{S}_{\mathbb{R}}^2}
     = \binom{m}{|n|}\binom{m+|n|}{|n|}^{-1}(2m+1)^{-1}$, so the Schauder coefficient factor is $2m+1$
     rather than $(2m+1)/2$.
   - **Lean witness & repair**: `Papers.arxiv_2312_12931.erratum_sPFM_orthogonality_and_schauderCoeff`
     (`ErrataWitnesses.lean`) proves $\langle Q_{-1}^{-1}, Q_{-1}^{-1}\rangle_{\mathbb{S}_{\mathbb{R}}^2}
     = \frac{1}{6} \neq 0$ and shows for $Q = Q_0^0$ that `spfmSchauderBasis.coord (0, 0) Q = 1`
     while the printed $(2m+1)/2$ expression evaluates to $\frac{1}{2}$. The corrected identities
     are proved in `ComplexSphericalHarmonics.lean`.

7. **Coordinate swap on base point in Proposition 7.6 (`SchauderBasesSphericalHarmonics17Dec.tex:1367`) for $T = T_\psi \circ \mathcal{S}$**
   - **Printed statement**: Proposition 7.6 states the same formula with
     $P_{-j}^{-m}(\psi^{-1}(0), 1/\psi^{-1}(\infty))$ for both $T = T_\psi$ and $T = T_\psi \circ \mathcal{S}$.
   - **Mathematical correction**: From $P_0^{-m}(T(p)) = (2m+1)^{-1} Z_m(p, T^{-1}(0,0))$, when
     $T = T_\psi \circ \mathcal{S}$ one has $T^{-1}(0,0) = \mathcal{S}(T_\psi^{-1}(0,0)) =
     (1/\psi^{-1}(\infty), \psi^{-1}(0))$, swapping the two coordinates relative to $T = T_\psi$.
   - **Lean witness & repair**: `Papers.arxiv_2312_12931.erratum_pullbackProposition_swap`
     (`ErrataWitnesses.lean`) takes $m = 1$, $\psi(z) = z - 1$, $T = T_\psi \circ \mathcal{S}$,
     and $p = (2,0)$, proving $P_0^{-1}(T(p)) = -3$ whereas evaluation at the unswapped point $(1,0)$
     yields $1 \neq -3$. Both cases are proved in `pfmFun_zero_comp_inducedOmegaAut` and
     `pfmFun_zero_comp_inducedOmegaAut_mul_omegaSwap` (`ComplexZonalHarmonics.lean`).

8. **Eigenspace containment $X_{4m(m+1)}(\mathbb{D}) \not\subseteq \mathcal{A}(\mathbb{D})$ (`SchauderBasesSphericalHarmonics17Dec.tex:1464, 1468, 1539`)**
   - **Printed statement**: Display `l.1468` (and the remark at `l.1539`) states
     $X_{4m(m+1)}(\mathbb{D}) \subseteq \mathcal{A}(\mathbb{D})$.
   - **Mathematical correction**: Unlike on $\widehat{\mathbb{C}}$, harmonic functions on $\mathbb{D}$
     can fail to extend holomorphically to $\Omega$; thus $X_{4m(m+1)}(\mathbb{D}) \not\subseteq \mathcal{A}(\mathbb{D})$.
     In Corollary 7.12(a), uniqueness under $\mathrm{Aut}(\mathbb{D})$-stabilizers
     nonetheless holds across all of $X_{4m(m+1)}(\mathbb{D})$ (and $Z_m^{\mathbb{D}}(\cdot, u) \in
     X_{4m(m+1)}(\mathbb{D}) \cap \mathcal{A}(\mathbb{D})$).
   - **Lean witness & repair**: `Papers.arxiv_2312_12931.erratum_eigenspaceDisc_not_subset_shadowAlgebraDisc`
     (`ErrataWitnesses.lean`) proves that $f(z) = z$ on $\mathbb{D}$ belongs to $X_0(\mathbb{D})$
     yet does not lie in $\mathcal{A}(\mathbb{D})$. Uniqueness in all of $X_{4m(m+1)}(\mathbb{D})$
     without assuming membership in $\mathcal{A}(\mathbb{D})$ is proved via radial ODE reduction in
     `existsUnique_smul_zonalDiscRight` (`ZonalShadows.lean`).

9. **Spurious $(-1)^m$ factor in Corollaries 7.11 and 7.12 (`SchauderBasesSphericalHarmonics17Dec.tex:1479, 1524`)**
   - **Printed statement**: Equations `l.1479` and `l.1524` write
     $(2m+1)(-1)^m \mathtt{P}_m^{(0,0)}(\langle \mathbf{x}, \mathbf{y}\rangle)$.
   - **Mathematical correction**: Because $P_0^{-m}(z, w) = (-1)^m \mathtt{P}_m^{(0,0)}\left(\frac{zw+1}{zw-1}\right)
     = \mathtt{P}_m^{(0,0)}\left(\frac{1+zw}{1-zw}\right)$ via $\mathtt{P}_m^{(0,0)}(-t) = (-1)^m \mathtt{P}_m^{(0,0)}(t)$,
     and $\frac{1+zw}{1-zw}$ transforms to $+\langle \mathbf{x}, \mathbf{y}\rangle$, the $(-1)^m$ factors cancel:
     $$Z_m^{\widehat{\mathbb{C}}}(z,u) = (2m+1)\mathtt{P}_m^{(0,0)}(\langle\mathbf{x},\mathbf{y}\rangle),
       \qquad
       Z_m^{\mathbb{D}}(z,u) = (2m+1)\mathtt{P}_m^{(0,0)}(\langle\mathbf{x},\mathbf{y}\rangle_{\mathrm{hyp}}).$$
   - **Lean witness & repair**: `Papers.arxiv_2312_12931.erratum_zonalSphere_zonalDisc_sign`
     (`ErrataWitnesses.lean`) proves at $m = 1$, $z = u = 0$ that
     $Z_1^{\widehat{\mathbb{C}}}(0,0) = Z_1^{\mathbb{D}}(0,0) = 3 \neq -3$. The corrected formulas
     are proved in `zonalSphere_eq_jacobiPoly_inner` and `zonalDisc_eq_jacobiPoly` (`ZonalShadows.lean`).

10. **Alternating sign / pole negation in Corollary 7.12(f) (`SchauderBasesSphericalHarmonics17Dec.tex:1535`)**
    - **Printed statement**: Equation `l.1535` states $Z_m^{\mathbb{D}}(z, u) =
      \sum_{j=1}^{2m+1} \overline{e_j(u)}\, e_j(z)$ for shadows $e_j = F_j \circ \ell_{\mathbb{D}}$
      of an $\langle\cdot,\cdot\rangle_\Omega$-orthonormal basis $\{F_j\}$ of $X_{4m(m+1)}(\Omega)$.
    - **Mathematical correction**: On the disk diagonal $\ell_{\mathbb{D}}(u) = (u, \overline{u})$,
      conjugation reverses signs relative to $\ell_{\widehat{\mathbb{C}}}(\eta) = (\eta, -\overline{\eta})$:
      $\overline{Z_m((u,\overline{u}), (\eta,-\overline{\eta}))} =
      Z_m((\eta,-\overline{\eta}), (-u,-\overline{u}))$. Applying the reproducing formula of
      Corollary 7.10(c) yields
      $$Z_m^{\mathbb{D}}(z, u) = \sum_{j=1}^{2m+1} \overline{e_j(-u)}\, e_j(z)$$
      (and specifically $\sum_{|j|\le m} (-1)^{|j|} \overline{e_j(u)}\, e_j(z)$ for the orthonormal
      PFM basis $F_j = Y_j^{-m}$).
    - **Lean witness & repair**: `Papers.arxiv_2312_12931.erratum_zonalDisc_onb_sum`
      (`ErrataWitnesses.lean`) witnesses $m = 1$, $F_j = Y_j^{-1}$, and $z = u = \frac{1}{2}$,
      proving $Z_1^{\mathbb{D}}(1/2, 1/2) = 3$ whereas $\sum_{|j|\le 1} |e_j(1/2)|^2 = \frac{41}{3} \neq 3$.
      The corrected identities are proved in `zonalDisc_eq_sum_omegaBasis` and
      `zonalDisc_eq_sum_orthonormalPFM` (`ZonalShadows.lean`).

11. **Missing $z^j$ factor in the hypergeometric shift identity (Section 8.1, `SchauderBasesSphericalHarmonics17Dec.tex:1577`)**
    - **Printed statement**: The hypergeometric shift identity in Section 8.1 states
      $${}_{p+1}F_{q+1}\!\left(\begin{matrix}a_1,\dots,a_p,c+n \\ b_1,\dots,b_q,c\end{matrix}; z\right)
        = \sum_{j=0}^{n}\binom{n}{j}\frac{(a_1)_j\cdots(a_p)_j}{(b_1)_j\cdots(b_q)_j(c)_j}
        {}_{p}F_{q}\!\left(\begin{matrix}a_1+j,\dots,a_p+j \\ b_1+j,\dots,b_q+j\end{matrix}; z\right)$$
      omitting the factor $z^j$ inside the sum (note that at $z = 1$, where this shift identity is
      applied in Section 8.2, $1^j = 1$).
    - **Mathematical correction**: Each $j$-th shift term carries the factor $z^j$ (with $0^0 = 1$):
      $${}_{p+1}F_{q+1}\!\left(\begin{matrix}a_1,\dots,a_p,c+n \\ b_1,\dots,b_q,c\end{matrix}; z\right)
        = \sum_{j=0}^{n}\binom{n}{j}\frac{(a_1)_j\cdots(a_p)_j}{(b_1)_j\cdots(b_q)_j(c)_j}
        z^j\, {}_{p}F_{q}\!\left(\begin{matrix}a_1+j,\dots,a_p+j \\ b_1+j,\dots,b_q+j\end{matrix}; z\right).$$
    - **Lean witness & repair**: `Papers.arxiv_2312_12931.not_shift_formula_without_z_pow`
      (`HypergeometricBeta.lean`) refutes the unscaled formula at $p = 1$, $q = 0$, $a_1 = -1$,
      $c = 1$, $n = 1$, $z = 0$ (where the LHS evaluates to $1$ while the unscaled sum evaluates to
      $2 \neq 1$). The repaired shift identity is proved in
      `terminatingGeneralized_snoc_add_nat_shift` and `generalized_snoc_add_nat_shift`
      (`HypergeometricBeta.lean`).
