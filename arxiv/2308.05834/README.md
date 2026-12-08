# Bergman Kernels of Monomial Polyhedra (`arXiv:2308.05834`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record two minor omitted hypotheses observed while formalizing the compiled TeX
source `main.tex` of Debraj Chakrabarti, Isaac Cinzori, Ishani
Gaidhane, Jonathan Gregory, and Mary Wright, *Bergman kernels of monomial polyhedra*
(`arXiv:2308.05834`, DOI: `10.1016/j.jmaa.2023.127723`). Neither omission affects the main theorem
or any result in Section 5, where $\det B > 0$ (and hence $\det(\mathrm{adj}\, B) = (\det B)^{n-1} >
0$) is explicitly in force.

---

### 1. Nonsingularity Hypothesis $\det A \neq 0$ in Proposition 3.4

- **Source location**: `main.tex`, lines 353–369 (Proposition 3.4).
- **Literal source statement**: *"Suppose that $A \in \mathbb{N}^{n \times n}$. Then the holomorphic
  mapping $\phi_A : \mathbb{C}^n \to \mathbb{C}^n$ restricts to a regular covering map from
  $(\mathbb{C}^*)^n$ to $(\mathbb{C}^*)^n$ ... $\Gamma = \{\exp(2\pi i A^{-1} \nu), \nu \in
  \mathbb{Z}^{n \times 1}\}$ ... $|\Gamma| = |\det A|$."*
- **Observation**: Formula (3.5b) explicitly writes $A^{-1}$, and in the cited
  paper of Bender, Chakrabarti, Edholm, and Mainkar (*Canad. J. Math.* 74(3):732–772, 2022;
  [BCEM22]) the matrix $A \in \mathbb{N}^{n \times n}$ is assumed nonsingular
  ($\det A \neq 0$). When $\det A = 0$, $\phi_A$ fails to be surjective onto $(\mathbb{C}^*)^n$
  (for $n \ge 1$), fails to be a covering map (for $n \ge 1$), and its fiber over $(1, \dots, 1)$
  is infinite rather than of order $|\det A| = 0$.
- **Mechanized counterexample (`Papers/arxiv_2308_05834/MonomialCovering.lean`)**:
  `Papers.arxiv_2308_05834.not_surjOn_and_not_isCoveringMap_monomialMap_zero` proves for $n = 2$
  and $A = 0 \in \mathbb{N}^{2 \times 2}$ that $\phi_0$ is not surjective onto $(\mathbb{C}^*)^2$,
  does not restrict to a covering map $(\mathbb{C}^*)^2 \to (\mathbb{C}^*)^2$, and has infinite
  subgroup `monomialDeckSubgroup (0 : Matrix (Fin 2) (Fin 2) ℕ)`.
- **Formalized statement (`Papers/arxiv_2308_05834/MonomialCovering.lean`)**:
  `surjOn_monomialMap_complexTorus`, `monomialDeckSet_eq_range_exp`, `finite_monomialDeckSubgroup`,
  `natCard_monomialDeckSubgroup`, `isQuotientCoveringMap_monomialMap_complexTorus`,
  `isCoveringMap_monomialMap_complexTorus`, and `monomialDeckMulEquivDeck` include the hypothesis
  `hdet : (A.map (Nat.cast : ℕ → ℤ)).det ≠ 0`.

---

### 2. Positive-Determinant Hypothesis $\det B > 0$ in Proposition 3.8(2)

- **Source location**: `main.tex`, lines 373–394 (Proposition 3.8, part 2).
- **Literal source statement**: *"Let $B \in \mathbb{Z}^{n \times n}$ be the defining matrix of the
  domain $\mathcal{U}_B$ of Eq. (1.1) ... (2) Let $A = \mathrm{adj}\, B = \det B \cdot
  B^{-1} \in \mathbb{N}^{n \times n}$. Then there exists a product domain $\Omega = U_1 \times
  \dots \times U_n$ ... such that $\phi_A : \mathbb{C}^n \to \mathbb{C}^n$ restricts to a proper
  holomorphic map $\phi_A : \Omega \to \mathcal{U}_B$."*
- **Observation**: In Section 2.3 (Eq. (2.7a), lines 254–259), the paper notes that up to
  permuting the rows of $B$ one may assume $\det B > 0$, but Proposition 3.8 does not restate
  Eq. (2.7a) explicitly. By part (1) (`inv_nonneg_of_isMonomialPolyhedronMatrix`),
  $B^{-1}$ has nonnegative entries and is nonsingular, so $\mathrm{adj}\, B = (\det B) B^{-1}$ lies
  in $\mathbb{N}^{n \times n}$ if and only if $\det B > 0$; when $\det B < 0$, $\mathrm{adj}\, B$
  has strictly negative entries and therefore does not define an entire polynomial map
  $\phi_A : \mathbb{C}^n \to \mathbb{C}^n$.
- **Mechanized counterexample (`Papers/arxiv_2308_05834/PolyhedronQuotient.lean`)**:
  `Papers.arxiv_2308_05834.isMonomialPolyhedronMatrix_and_adjugate_neg_swapTwoMatrix` exhibits the
  row-swap matrix $B = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix} \in \mathbb{Z}^{2 \times 2}$,
  which defines the bounded monomial polyhedron $\mathcal{U}_B = \mathbb{D}^2$ (`n = 2`) with unit
  row greatest common divisors (`rowGcd B j = 1`), yet has $\det B = -1 < 0$ and
  $(\mathrm{adj}\, B)_{0,1} = -1 < 0$.
- **Formalized statement (`Papers/arxiv_2308_05834/PolyhedronQuotient.lean`)**:
  Part (1) (`isUnit_and_inv_nonneg_of_isMonomialPolyhedronMatrix`) holds unconditionally for every
  defining matrix `IsMonomialPolyhedronMatrix B`, while part (2)
  (`adjugate_nonneg_of_isMonomialPolyhedronMatrix`, `isProperMap_monomialMap_monomialCoverDomain`,
  `surjOn_monomialMap_monomialCoverDomain`, `isCoveringMap_monomialMap_monomialCoverDomain`,
  `monomialDeckMulEquivDeckCoverDomain`, `exists_product_covering_of_isMonomialPolyhedronMatrix`)
  includes the standing orientation hypothesis `0 < B.det` (Eq. (2.7a)).

## Source & Attribution

- **Title**: *Bergman kernels of monomial polyhedra*
- **Author(s)**: Debraj Chakrabarti, Isaac Cinzori, Ishani Gaidhane, Jonathan Gregory, Mary Wright
- **Copyright**: Copyright © 2024 Debraj Chakrabarti, Isaac Cinzori, Ishani Gaidhane, Jonathan Gregory, Mary Wright (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.05834 (`arXiv:2308.05834v1`); DOI: https://doi.org/10.1016/j.jmaa.2023.127723; *Journal of Mathematical Analysis and Applications*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope

This directory formalizes the mathematical results of `arXiv:2308.05834` in Lean 4 inside
`namespace Papers.arxiv_2308_05834` (exported via `Papers/arxiv_2308_05834/`), proved under
standard Lean axioms.

Every theorem is stated on shared upstream carriers from `Mathlib` and `PaperLib`, including
`EuclideanSpace ℂ (Fin n)`, `Complex.bergmanKernel`, `Complex.bergmanSpace`, `Complex.IsReinhardt`,
`Complex.IsLogConvex`, `MvPolynomial (Fin n) ℂ`, `IsRelPrime`, `Irreducible`, `Circle`,
`IsCoveringMap`, `IsQuotientCoveringMap`, `deck`, and `IsProperMap`.

Two minor omitted hypotheses in preliminary propositions (Proposition 3.4 requiring
$\det A \neq 0$, and Proposition 3.8(2) requiring the standing orientation assumption
$\det B > 0$) are documented with mechanized counterexamples in `## Formalization Notes`.

## Module & Declaration Map

| Module | Mathematical Content | Key Declarations |
|:--- |:--- |:--- |
| `Defs.lean` | Monomial polyhedra $\mathcal{U}_B \subset \mathbb{C}^n$, openness, Reinhardt & log-convexity, row-permutation and positive row-scaling invariance, unit polydisc & classical Hartogs triangle, triangle weights $\mathrm{D}_k(r)$ (Eqs. (2.5)–(2.6), Lemma 5.9), coefficients $C_B(\nu)$, polynomials $N_B, D_B$, monomial maps $\phi_A$, deck group $\Gamma$ & projections $\Gamma_j$ | `monomialPolyhedron`, `IsMonomialPolyhedronMatrix`, `isOpen_monomialPolyhedron`, `isReinhardt_ofLp_image_monomialPolyhedron`, `isLogConvex_ofLp_image_monomialPolyhedron`, `triangleWeight`, `hasSum_triangleWeight_mul_zpow`, `triangleWeight_two_mul_sub_two_sub`, `triangleWeight_mul`, `monomialKernelCoeff`, `monomialNumeratorPoly`, `monomialDenominatorPoly`, `monomialMap`, `monomialDeckSubgroup`, `monomialDeckProj` |
| `BinomialIrreducibility.lean` | Integer-box support bounds for $C_B(\nu)$ (Eqs. (2.11)–(2.12)), finite-sum and `tsum` numerator evaluations, irreducibility of coprime-row binomial factors $t^{(b_-)^k} - t^{(b_+)^k}$ in `MvPolynomial (Fin n) ℂ` (Lemma 4.48) | `bounds_of_monomialKernelCoeff_ne_zero`, `monomialKernelCoeff_eq_zero_of_not_bounds`, `tsum_monomialKernelCoeff_nat`, `irreducible_monomial_sub_monomial`, `irreducible_monomialFaceFactor` |
| `PolydiscBergman.lean` | Explicit Bergman kernels of $\mathbb{D}$, $\mathbb{D} \setminus \{0\}$ ($L^2$ removable singularity), $\mathbb{D}^n$, and mixed disc/punctured-disc products $\Omega$, plus finite holomorphic covering Bochner-integral and $L^2$-pullback identities | `bergmanKernel_ball_unit`, `exists_differentiableOn_ball_of_punctured_memLp`, `bergmanKernel_punctured_ball_unit`, `bergmanKernel_unitPolydisc`, `bergmanKernel_mixedPolydisc`, `bergmanKernel_mixedPolydisc_eq_unitPolydisc`, `setIntegral_covering_eq`, `memLp_pullback_covering` |
| `MonomialCovering.lean` | Complex Jacobian determinant power rule $\det \phi_A'(z) = \det A \cdot z^{\mathbbm{1} A - \mathbbm{1}}$ (Proposition 3.3), regular covering map $\phi_A : (\mathbb{C}^*)^n \to (\mathbb{C}^*)^n$, exponential lattice characterization, deck group isomorphism, and $|\Gamma| = |\det A|$ (Proposition 3.4) | `det_fderiv_expMatrixPower`, `det_fderiv_monomialMap`, `not_surjOn_and_not_isCoveringMap_monomialMap_zero`, `monomialDeckSet_eq_range_exp`, `natCard_monomialDeckSubgroup`, `isQuotientCoveringMap_monomialMap_complexTorus`, `isCoveringMap_monomialMap_complexTorus`, `monomialDeckMulEquivDeck` |
| `PolyhedronQuotient.lean` | Invertibility of $B$ with $B^{-1} \succeq 0$, proper holomorphic quotient map $\phi_{\mathrm{adj}\, B} : \Omega \to \mathcal{U}_B$, regular covering on $\Omega \cap (\mathbb{C}^*)^n \to \mathcal{U}_B \cap (\mathbb{C}^*)^n$ (Proposition 3.8), and $|\Gamma_j| = \det B$ (Lemma 4.13) | `isUnit_and_inv_nonneg_of_isMonomialPolyhedronMatrix`, `adjugate_nonneg_of_isMonomialPolyhedronMatrix`, `isMonomialPolyhedronMatrix_and_adjugate_neg_swapTwoMatrix`, `monomialCoverDomain`, `isProperMap_monomialMap_monomialCoverDomain`, `isCoveringMap_monomialMap_monomialCoverDomain`, `exists_product_covering_of_isMonomialPolyhedronMatrix`, `natCast_natCard_monomialDeckProj_eq_det` |
| `DeckAlgebra.lean` | Algebraic simplification of $L(E) = \Lambda(E) / \Delta(E)$ (Eq. (4.17)), character orthogonality over $\Gamma$, factorization through $t = \phi_{\mathrm{adj}\, B}(E)$, rational reduction to $N_B(t) / D_B(t)$, and $N_B(1, \dots, 1) = (\det B)^{n+1}$ | `monomialDeckSum`, `monomialDelta`, `monomialLambda`, `monomialDeckSum_mul_monomialDelta`, `forall_deck_vecZPow_eq_one_iff`, `monomialLambda_eq_det_mul_tsum`, `monomialDelta_eq_prod_zpow`, `monomialDeckSum_eq_rational`, `aeval_ones_monomialNumeratorPoly` |
| `MainTheorem.lean` | Bell's transformation identity (Eqs. (4.2), (4.6)–(4.7)), explicit Bergman kernel formula (Eq. (2.9)) on all of $\mathcal{U}_B \times \mathcal{U}_B$, canonicity (`IsRelPrime`), bundled unnumbered Main Theorem (Section 2.4), and concrete $\det B = 2$ non-vacuity witness | `bell_transformation_monomialPolyhedron`, `bergmanKernel_monomialPolyhedron`, `bergmanKernel_monomialPolyhedron_tsum`, `isRelPrime_monomialNumeratorPoly_monomialDenominatorPoly`, `bergmanKernel_monomialPolyhedron_main`, `exists_mainTheorem_intended_witness` |
| `SpecialDomains.lean` | Connectedness of nonempty $\mathcal{U}_B$, unimodular numerator collapse ($\det B = 1$), Almughrabi's $n = 2$ numerator/denominator identities, $3 \times 3$ sign-pattern benchmarks, and signature-$1$ domain $\mathcal{H}_k$ matrix/polynomial identities | `isConnected_monomialPolyhedron_of_nonempty`, `aeval_monomialNumeratorPoly_of_det_eq_one`, `almughrabiZeta`, `tsum_almughrabiNumerator`, `aeval_monomialDenominatorPoly_fin_two`, `signPatternMatrix₁`, `signPatternMatrix₂`, `signatureOneDomain`, `signatureOneCoeff`, `tsum_signatureOneCoeff` |
| `ParkZhangHartogs.lean` | Generalized Hartogs triangles $\mathcal{G}_p$, upper-bidiagonal defining matrix, determinant $\Lambda \det B = P$, unit row gcds, denominator factorization, and Park–Zhang recursive numerator identity | `genHartogsTriangle`, `genHartogsMatrix`, `parkZhangLcm`, `parkZhangBound`, `parkZhangSeq`, `parkZhangWeight`, `monomialPolyhedron_genHartogsMatrix`, `det_genHartogsMatrix`, `rowGcd_genHartogsMatrix`, `sum_parkZhangWeight_eq_aeval_monomialNumeratorPoly` |
| `SpecialCases.lean` | Section 5 explicit Bergman kernel formulas: unimodular bijection & kernel (Proposition 5.1), classical Hartogs triangle, Almughrabi's $n = 2$ kernel (Proposition 5.3), $3 \times 3$ sign-pattern kernels, signature-$1$ domains (Proposition 5.11), and Park–Zhang generalized Hartogs triangles (Proposition 5.24) | `bijOn_monomialMap_monomialCoverDomain_of_det_eq_one`, `bergmanKernel_monomialPolyhedron_of_det_eq_one`, `bergmanKernel_hartogsTriangle`, `bergmanKernel_monomialPolyhedron_fin_two`, `bergmanKernel_signPatternMatrix₁`, `bergmanKernel_signPatternMatrix₂`, `bergmanKernel_signatureOneDomain`, `bergmanKernel_genHartogsTriangle` |

---

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2308_05834'
lake exe axioms --module 'Papers.arxiv_2308_05834'
```
