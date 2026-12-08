# Formalization of `arXiv:2305.03579`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Stanislav Hronek and Radek Suchánek,
*Pseudo-Riemannian and Hessian Geometry Related to Monge-Ampère Structures*
(`arXiv:2305.03579`, DOI `10.5817/AM2022-5-329`, *Archivum Mathematicum*, 2022).

## Source & Attribution

- **Title**: *Pseudo-Riemannian and Hessian Geometry Related to Monge-Amp\`ere Structures*
- **Author(s)**: Radek Suchánek, Stanislav Hronek
- **Copyright**: Copyright © 2023 Radek Suchánek, Stanislav Hronek (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.03579 (`arXiv:2305.03579v1`); DOI: https://doi.org/10.5817/AM2022-5-329; HRONEK, Stanislav and Radek SUCH\'ANEK. PSEUDO-RIEMANNIAN AND HESSIAN GEOMETRY RELATED TO MONGE-AMPERE STRUCTURES. Archivum Mathematicum.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Summary

- **Axioms**: Every theorem in `Papers/arxiv_2305_03579/` and its 11 submodules is proved
  under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no additional
  axioms.
- **Coverage**: All compiled definitions, constructions, lemmas, propositions, corollaries, and
  section remarks of `main.tex` are formalized on canonical
  differential-geometric and linear-algebraic carriers (`TauCeti.CotangentBundle`,
  `TauCeti.SmoothTwoForm`, `TauCeti.Manifold.ContMDiffNondegenerateMetric`, Levi-Civita Ricci and
  scalar curvature, `TauCeti.Symplectic.SmoothAlmostComplexStructure`, `Grassmannian`,
  `Projectivization`, and quadratic-form signature).
- **Source Discrepancies**: Four minor, repairable discrepancies in the source paper (the sign of the
  Ricci scalar in Lemma 2.2, the omitted negative branch $D < 0$ in Proposition 2.3 and projective
  homothety scaling in Corollary 2.3.1, the factor of $2$ in $\det G^*_\alpha = -2E$ in Section
  3.2.1, and the fiber-dependence scope plus missing $T^2$ term in the eigenvalue formula of
  Proposition 3.1) are documented in [Formalization Notes](#formalization-notes), with both genuine-carrier
  counterexamples and sharp repaired statements formalized alongside all downstream results.
- **Section 4 Outlook**: The three open research directions listed at the end of Section 4
  (`main.tex:456-460`) are informal future-work remarks rather than mathematical claims; the
  positive answer to the paper's first question (existence of non-constant Ricci-flat $(2,2)$
  Lychagin-Rubtsov metrics) is formalized in
  `Papers.arxiv_2305_03579.exists_nonconst_ricciFlat_lychaginRubtsovOpenMetric`.

## Module Structure

All declarations live in `namespace Papers.arxiv_2305_03579` and are re-exported by
[`Papers/arxiv_2305_03579/`](Papers/arxiv_2305_03579/):

| Module | Main Contents & Paper Correspondence |
| :--- | :--- |
| [`MongeAmpere.lean`](Papers/arxiv_2305_03579/MongeAmpere.lean) | Section 1: coordinate-free Monge-Ampère structures $(\Omega, \alpha)$ on $T^*M$, Pfaffian $\mathrm{Pf}(\alpha)$, non-degeneracy, differential sections $df$, Monge-Ampère equation $(df)^*\alpha = 0$, Lychagin-Rubtsov symmetric bilinear form $g_\alpha$, and pullback $(df)^* g_\alpha$. |
| [`DarbouxCoords.lean`](Papers/arxiv_2305_03579/DarbouxCoords.lean) | Section 1: Darboux coordinates $(x,y,p,q)$ on $T^*\mathbb{R}^2$, canonical symplectic form $\Omega = dx\wedge dp + dy\wedge dq$, general $2$-form $\alpha$, and $\mathrm{Pf}(\alpha) = AC - B^2 - DE$. |
| [`DarbouxMetric.lean`](Papers/arxiv_2305_03579/DarbouxMetric.lean) | Sections 1–2: coordinate Monge-Ampère equation, Lychagin-Rubtsov matrix $G_\alpha$, $\det G_\alpha = D^4$, **Lemma 2.1** (`signature_lychaginRubtsovBilin_maTwoForm_of_ne_zero`, signature $(2,2)$ for $D \neq 0$), and smooth pseudo-Riemannian metric `lychaginRubtsovMetric`. |
| [`PluckerCorrespondence.lean`](Papers/arxiv_2305_03579/PluckerCorrespondence.lean) | Section 2.1.1: Plücker embedding $\mathrm{Gr}(2,\mathbb{R}^4) \to \mathbb{P}(\Lambda^2\mathbb{R}^4) \cong \mathbb{R}P^5$, coordinate identification with the Ricci-flat quadric $c_2 c_4 + c_3 c_5 - c_1 c_6 = 0$, and scalar-curvature identity along $D = L^{-2}$. |
| [`RicciFlatPDE.lean`](Papers/arxiv_2305_03579/RicciFlatPDE.lean) | Section 2.1: complete solution of the $10$-equation Ricci-flat PDE system on connected open domains (`ricciFlatPDESystem_iff_eps_ricciFlatD`), negative branch $D \equiv -1$, and non-constant witness. |
| [`LychaginRubtsovRicci.lean`](Papers/arxiv_2305_03579/LychaginRubtsovRicci.lean) | Section 2.1: Levi-Civita Ricci tensor and scalar curvature for $A = B = C = 0$, equivalence of Ricci-flatness with `RicciFlatPDESystem`, **Lemma 2.2** (`scalarCurvature_lychaginRubtsovOpenMetric_zeroABC`), and Erratum 1 counterexample (`erratum1_scalarCurvature_sign_counterexample`). |
| [`PullbackMetric.lean`](Papers/arxiv_2305_03579/PullbackMetric.lean) | Section 3.1, 3.2.2, 3.2.3: general pullback matrix $G^*_\alpha$ and all four degeneracy regimes (`exists_all_four_pullback_degeneracy_regimes`); Hessian deformations $G^*_\alpha = \mathrm{Hess}(f + \varepsilon g)$; **Proposition 3.1** (`pullbackLRBilinForm_nondegenerate_iff_pfaffian_ne_zero`, `hasEigenvalue_pullbackLRMatrix_iff_of_satisfiesMA`), Errata 4a–4b counterexamples, and the Laplace-equation remark (`satisfiesMongeAmpereEq_laplace_iff`). |
| [`HessianKoszul.lean`](Papers/arxiv_2305_03579/HessianKoszul.lean) | Section 3.2.1: Hessian pullback metric ($A = B = C = 0, D = \frac{1}{2}$), Levi-Civita first and second Koszul forms $a_i, b_{ij}$, Jacobi logarithmic determinant formulas, $\det G^*_\alpha = -2E$ (`det_hessianMatrix2D_eq_neg_two_mul_E`), Erratum 3 counterexample (`erratum3_det_hessianMatrix2D_ne_neg_E`), and $\ln|E|$ Koszul formulas. |
| [`ShimaKahlerMetric.lean`](Papers/arxiv_2305_03579/ShimaKahlerMetric.lean) | Section 3.2.1: Shima's tangent-bundle Kähler structure $(TV, g^T, J, \omega^T)$, closedness $d\omega^T = 0$, compatibility, positive-definiteness for strictly convex potentials, and vanishing Nijenhuis tensor (`shimaComplexStructure_nijenhuis_eq_zero`). |
| [`ShimaKahler.lean`](Papers/arxiv_2305_03579/ShimaKahler.lean) | Section 3.2.1: Levi-Civita Ricci tensor of $g^T$, holomorphic Ricci identity $R^T_{i\bar{j}} = -\frac{1}{2}(b_{ij}\circ\pi)$ (`shimaHolomorphicRicci_eq_neg_half_secondKoszulForm`), $\ln|E|$ formula, and non-vacuity witness (`quarticPotential_shimaKahler_witness`). |
| [`RicciFlatMetricFamily.lean`](Papers/arxiv_2305_03579/RicciFlatMetricFamily.lean) | Sections 2.1, 2.1.1, 3.2.2, 4: **Proposition 2.3** (`ricciFlat_lychaginRubtsovOpenMetric_iff`, `ricciFlat_lychaginRubtsovMetric_iff`), Erratum 2 counterexample (`erratum2_negative_branch_ricciFlat_counterexample`), **Corollary 2.3.1** (`scalarCurvature_ricciFlatLRMetric_one`, `ricciFlatLRFamilyEquivQuadric`, `ricciFlatLRFamilyEquivGrassmannian`), non-constant Ricci-flat metric witness (`exists_nonconst_ricciFlat_lychaginRubtsovOpenMetric`), and deformed Hessian Koszul/Kähler bridge (`deformedHessian_shimaKahler_witness`). |

## Building

```bash
lake build
```

## Formalization Notes

This document records mathematical discrepancies identified in the compiled LaTeX source
`main.tex` of Stanislav Hronek and Radek Suchánek,
*Pseudo-Riemannian and Hessian Geometry Related to Monge-Ampère Structures*
(`arXiv:2305.03579`, DOI `10.5817/AM2022-5-329`, *Archivum Mathematicum*, 2022). Each item below is
a repairable discrepancy: we formalize both a counterexample to the printed wording on the genuine
geometric carrier and the sharp corrected statement, together with all downstream results, under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Overall Sign of the Ricci Scalar in Lemma 2.2

- **Location**: `main.tex:155-160` (`\label{lemma: Ricci scalar for A,B,C = 0}`, equation `\eqref{eq: Ricci scalar for  A,B,C = 0}`).
- **Printed statement**: For $A = B = C = 0$ and $D \neq 0$, Lemma 2.2 prints the Ricci scalar as
  $$R = \frac{3}{D^3}\bigl(-D_q D_y + 2 D D_{yq} - D_p D_x + 2 D D_{xp}\bigr).$$
- **Mathematical discrepancy**: Under the standard Levi-Civita convention $R = g^{ij} R_{ij}$,
  the actual scalar curvature of $g_\alpha$ has the opposite overall sign:
  $$R = -\frac{3}{D^3}\bigl(-D_q D_y + 2 D D_{yq} - D_p D_x + 2 D D_{xp}\bigr).$$
  Note that Corollary 2.3.1 (`main.tex:243`) already uses the correct Levi-Civita sign, printing
  $R = -24(c_2 c_4 + c_3 c_5 - c_1 c_6)$ for $D = L^{-2}$, whereas evaluating the printed Lemma 2.2
  formula on $D = L^{-2}$ gives $+24(c_2 c_4 + c_3 c_5 - c_1 c_6)$.
- **Formalized counterexample**: `Papers.arxiv_2305_03579.erratum1_scalarCurvature_sign_counterexample`
  constructs the globally smooth, nowhere-zero function $D(x,y,p,q) = \exp(x + p)$ on $T^*\mathbb{R}^2$
  and proves that at the origin the actual Levi-Civita scalar curvature equals $-3$, whereas the
  printed formula evaluates to $+3 \neq -3$.
- **Repaired statement**: `Papers.arxiv_2305_03579.scalarCurvature_lychaginRubtsovOpenMetric_zeroABC`
  and `Papers.arxiv_2305_03579.scalarCurvature_lychaginRubtsovMetric_zeroABC` establish the exact
  sign, and `Papers.arxiv_2305_03579.scalarCurvature_ricciFlatLRMetric_one` recovers
  $R = -24(c_2 c_4 + c_3 c_5 - c_1 c_6)$ verbatim.

---

### 2. Missing Negative Sign Branch in Proposition 2.3 (and Projective Scaling in Corollary 2.3.1)

- **Location**: `main.tex:167-176` (`\label{proposition 1}`, equations
  `\eqref{einst}`–`\eqref{cond}`) and `main.tex:232-234`.
- **Printed statement**: Proposition 2.3 states that for $A = B = C = 0$, $g_\alpha$ is Ricci-flat
  if and only if $D(x,y,p,q) = (c_1 + c_2 x + c_3 y + c_4 p + c_5 q + c_6(xp + yq))^{-2}$ with
  $c_2 c_4 + c_3 c_5 - c_1 c_6 = 0$. Corollary 2.3.1 states a correspondence between the metrics
  satisfying `\eqref{einst}`–`\eqref{cond}` and the Plücker quadric in $\mathbb{R}P^5$.
- **Mathematical discrepancy**:
  1. The Ricci-flatness PDE system is invariant under $D \mapsto -D$ (the integration step
     `main.tex:205` writes $\ln D$ implicitly assuming $D > 0$). On any connected open domain where
     $D \neq 0$, the complete smooth Ricci-flat family has two sign branches,
     $$D = \varepsilon \bigl(c_1 + c_2 x + c_3 y + c_4 p + c_5 q + c_6(xp + yq)\bigr)^{-2}, \qquad \varepsilon \in \{+1, -1\}.$$
     In particular, $D \equiv -1$ defines a globally smooth Ricci-flat signature $(2,2)$
     Lychagin-Rubtsov metric on $T^*\mathbb{R}^2$ that cannot be represented in the positive
     branch $L^{-2} > 0$.
  2. In Corollary 2.3.1, scaling $c \mapsto \lambda c$ ($\lambda \in \mathbb{R}^\times$) rescales
     the metric by $g_\alpha \mapsto \lambda^{-2} g_\alpha$ rather than leaving $g_\alpha$
     unchanged: exact metric equality holds iff $c_1 = \pm c_2$, whereas the Plücker quadric in
     $\mathbb{R}P^5$ corresponds bijectively to **positive-homothety classes** of the positive-branch
     metrics.
- **Formalized counterexample**: `Papers.arxiv_2305_03579.erratum2_negative_branch_ricciFlat_counterexample`
  exhibits the global signature $(2,2)$ Ricci-flat metric with $D \equiv -1$ on $T^*\mathbb{R}^2$
  and proves it cannot be written as $L^{-2}$ for any $c \in \mathbb{R}^6$.
- **Repaired statements**:
  - `Papers.arxiv_2305_03579.ricciFlat_lychaginRubtsovOpenMetric_iff` and
    `Papers.arxiv_2305_03579.ricciFlat_lychaginRubtsovMetric_iff` classify both branches
    $\varepsilon \in \{1, -1\}$ (with `ricciFlat_lychaginRubtsovOpenMetric_of_pos` /
    `ricciFlat_lychaginRubtsovMetric_of_pos` recovering the printed formula verbatim for $D > 0$).
  - `Papers.arxiv_2305_03579.ricciFlatLRMetric_homothety_iff_projEq`,
    `Papers.arxiv_2305_03579.ricciFlatLRMetric_eq_iff_eq_or_eq_neg`,
    `Papers.arxiv_2305_03579.ricciFlatLRFamilyEquivQuadric`, and
    `Papers.arxiv_2305_03579.ricciFlatLRFamilyEquivGrassmannian` formalize the exact projective
    bijection on positive-homothety classes.

---

### 3. Factor of $2$ in the Hessian Determinant Formula (Section 3.2.1)

- **Location**: `main.tex:340-354` (Section 3.2.1, `\subsubsection{Hessian structures}`).
- **Printed statement**: Under $A = B = C = 0$, $D = \frac{1}{2}$, and the Monge-Ampère equation
  $(df)^*\alpha = 0$, the paper writes $\det G^*_\alpha = -E$ (`main.tex:353`).
- **Mathematical discrepancy**: Substituting $A = B = C = 0$ and $D = \frac{1}{2}$ into the
  Monge-Ampère equation $D \det \mathrm{Hess}(f) + E = 0$ (`main.tex:81`, `main.tex:150`) gives
  $$\det G^*_\alpha = \det \mathrm{Hess}(f) = -2 E,$$
  not $-E$. Because $\ln|-2E| = \ln 2 + \ln|E|$, the constant factor $2$ disappears upon
  differentiation, so the downstream formulas for the first and second Koszul forms $a_i, b_{ij}$
  and the Shima Kähler Ricci tensor $R^T_{i\bar{j}} = -\frac{1}{2}(b_{ij}\circ\pi)$ remain valid
  verbatim.
- **Formalized counterexample**: `Papers.arxiv_2305_03579.erratum3_det_hessianMatrix2D_ne_neg_E`
  exhibits $f(x,y) = \frac{1}{2}(x^2 + y^2)$ and $E \equiv -\frac{1}{2}$, which satisfy
  $(df)^*\alpha = 0$ globally with $\det \mathrm{Hess}(f) = 1 = -2E \neq \frac{1}{2} = -E$.
- **Repaired statements**: `Papers.arxiv_2305_03579.det_hessianMatrix2D_eq_neg_two_mul_E`,
  `Papers.arxiv_2305_03579.firstKoszulForm_eq_half_fderiv_log_abs_E`,
  `Papers.arxiv_2305_03579.secondKoszulForm_eq_half_fderiv_log_abs_E`, and
  `Papers.arxiv_2305_03579.shimaHolomorphicRicci_eq_neg_quarter_fderiv_log_abs_E`.

---

### 4. Pullback Non-Degeneracy Scope and Missing $T^2$ Term in Eigenvalue Formula (Proposition 3.1)

- **Location**: `main.tex:407-412` (Proposition 3.1, equation
  `\eqref{eq: eigenvalues for the special pullback metric}`).
- **Printed statements**: Assuming $f \in C^\infty(M)$ solves $(df)^*\alpha = 0$, Proposition 3.1
  asserts that (a) $(df)^* g_\alpha$ is a metric on $M$ only if $\mathrm{Pf}(\alpha) \neq 0$,
  which is equivalent to non-degeneracy of $(\Omega, \alpha)$ on $T^*M$; and (b) the eigenvalues
  of $G^*_\alpha$ are
  $$\lambda_{1,2} = C + A + D(f_{xx} + f_{yy}) \pm 2\sqrt{\mathrm{Pf}(\alpha)}.$$
- **Mathematical discrepancies**:
  1. **(4a) Non-degeneracy along $df$ vs. globally on $T^*M$**: From
     $\det G^*_\alpha(x) = 4\,\mathrm{Pf}(\alpha)(df(x))$, non-degeneracy of $(df)^* g_\alpha$ on
     $M$ is equivalent to $\mathrm{Pf}(\alpha)(df(x)) \neq 0$ along the image of $df$, which does
     not imply $\mathrm{Pf}(\alpha) \neq 0$ everywhere on $T^*M$ when coefficients depend on the
     fiber coordinates $(p,q)$. For fiber-independent coefficients, the two conditions are
     equivalent.
  2. **(4b) Eigenvalue formula**: From the printed characteristic equation (`main.tex:430-431`),
     $$\lambda^2 - 2 T \lambda + 4\,\mathrm{Pf}(\alpha) = 0, \qquad T := C + A + D(f_{xx} + f_{yy}),$$
     the quadratic formula gives
     $$\lambda_{1,2} = T \pm \sqrt{T^2 - 4\,\mathrm{Pf}(\alpha)},$$
     whereas the printed expression $T \pm 2\sqrt{\mathrm{Pf}(\alpha)}$ omits $T^2$ and reverses
     the sign of $4\,\mathrm{Pf}(\alpha)$ under the radical (it does not even produce real roots
     when $\mathrm{Pf}(\alpha) < 0$, where $G^*_\alpha$ is symmetric real and indefinite).
- **Formalized counterexamples**:
  - `Papers.arxiv_2305_03579.erratum4a_pullback_nondegenerate_not_isNonDegenerateMA`: constructs
    a fiber-dependent Monge-Ampère $2$-form $\alpha$ and solution $f \equiv 0$ where
    $(df)^* g_\alpha$ is non-degenerate everywhere on $\mathbb{R}^2$ (since
    $\mathrm{Pf}(\alpha)(x,y,0,0) = 1 \neq 0$), while $\mathrm{Pf}(\alpha)$ vanishes at $(0,0,1,0)$.
  - `Papers.arxiv_2305_03579.erratum4b_printed_eigenvalue_formula_counterexample`: exhibits
    $A = C = 1$, $B = D = E = 0$, $f \equiv 0$, where $G^*_\alpha = 2 I_2$ has unique eigenvalue
    $2$ and $\mathrm{Pf}(\alpha) = 1$, whereas the printed formula gives $2 \pm 2 \in \{0, 4\}$,
    neither of which is an eigenvalue.
- **Repaired statements**: `Papers.arxiv_2305_03579.pullbackLRBilinForm_nondegenerate_iff_pfaffian_ne_zero`,
  `Papers.arxiv_2305_03579.pullbackLR_nondegenerate_iff_isNonDegenerateMA_of_fiberIndep`,
  `Papers.arxiv_2305_03579.eval_charpoly_pullbackLRMatrix_of_satisfiesMA`, and
  `Papers.arxiv_2305_03579.hasEigenvalue_pullbackLRMatrix_iff_of_satisfiesMA`.
