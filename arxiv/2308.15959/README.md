# Formalization of `arXiv:2308.15959v3`: Bäcklund Transformations as Integrable Discretization

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Adam Doliwa, *"Bäcklund transformations as integrable discretization. The geometric approach"*, `arXiv:2308.15959v3` (`OCNMP_Special_1_Doliwa.tex`).

## Scope

- **Axiom profile**: Formalized strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external `megatheorem` axioms, and zero conditional conjecture axioms.
- **Coverage**: All mathematical definitions, constructions, lemmas, propositions, theorems, corollaries, equations, and figure-based geometric claims in Sections 2–5 of `arXiv:2308.15959v3` are formalized inside `namespace Papers.arxiv_2308_15959`, together with concrete non-degenerate geometric witnesses across all major sections. (Section 1 and the concluding dispersionless-systems remark at the end of Section 5 are narrative/literature exposition without theorem claims; the Desargues linear system and Hirota discrete KP system in Section 5 are formalized in [`DiscreteBKPAndHirota.lean`](Papers/arxiv_2308_15959/DiscreteBKPAndHirota.lean).)
- **Statement discrepancies**: Two minor typographical discrepancies in `arXiv:2308.15959v3`—the sign of $b_1 a_2$ in Eq. (2.6) (`OCNMP_Special_1_Doliwa.tex:337`) and the repeated first triplet in the Section 4 Miquel display (`OCNMP_Special_1_Doliwa.tex:927-929`)—have explicit formalized counterexamples on genuine geometric carriers together with the sharp repaired statements and all downstream results. See [Formalization Notes](#formalization-notes) below.

## Source & Attribution

- **Title**: *Bäcklund transformations as integrable discretization. The geometric approach*
- **Author(s)**: Adam Doliwa
- **Copyright**: Copyright © 2023 Adam Doliwa (the author(s)). Distributed under a Creative Commons Attribution 4.0 International License.
- **Source**: https://arxiv.org/abs/2308.15959 (`arXiv:2308.15959v3`); DOI: https://doi.org/10.46298/ocnmp.12215; *Open Communications in Nonlinear Mathematical Physics*, Special Issue 1 in Memory of Decio Levi (February 15, 2024), `ocnmp:12215`
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [`README.md`](README.md) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

Both discrepancies recorded below are minor typographical statement discrepancies (Case 1) in Adam Doliwa, *"Bäcklund transformations as integrable discretization. The geometric approach"*, `arXiv:2308.15959v3` (`OCNMP_Special_1_Doliwa.tex`), for which the Lean 4 formalization proves explicit counterexamples on genuine geometric carriers under standard Lean axioms together with the sharp repaired statements and all downstream claims.

### 1. Sign of $b_1 a_2$ in Eq. (2.6) (`OCNMP_Special_1_Doliwa.tex:337`)

* **Location**: Section 2.1, Eq. (2.6), `OCNMP_Special_1_Doliwa.tex:337` (`arXiv:2308.15959v3`).
* **Printed statement**:
  $$f = \phi_{,uv} - b_1 a_2.$$
* **Mathematical derivation and repair**:
  For an asymptotic parametrization $\boldsymbol{r}(u,v)$ satisfying Eqs. (2.1)–(2.2) ($\boldsymbol{r}_{,uu} = a_1 \boldsymbol{r}_{,u} + b_1 \boldsymbol{r}_{,v}$ and $\boldsymbol{r}_{,vv} = a_2 \boldsymbol{r}_{,u} + b_2 \boldsymbol{r}_{,v}$) with $\phi_{,u} = a_1$ and $\phi_{,v} = b_2$ from Eq. (2.3), the rescaled normal $\boldsymbol{\nu} = e^{-\phi} \boldsymbol{r}_{,u} \times \boldsymbol{r}_{,v}$ of Eq. (2.4) satisfies $\boldsymbol{\nu}_{,u} = e^{-\phi} (\boldsymbol{r}_{,u} \times \boldsymbol{r}_{,uv})$. Differentiating with respect to $v$ and substituting $\boldsymbol{r}_{,uvv} = (\boldsymbol{r}_{,vv})_{,u} = (a_2 \boldsymbol{r}_{,u} + b_2 \boldsymbol{r}_{,v})_{,u}$ gives
  $$\boldsymbol{\nu}_{,uv} = (b_{2,u} + b_1 a_2)\boldsymbol{\nu} = (\phi_{,uv} + b_1 a_2)\boldsymbol{\nu},$$
  so the potential in Eq. (2.6) carries $+ b_1 a_2$ rather than $- b_1 a_2$.
* **Formalized counterexample**: `Papers.arxiv_2308_15959.not_paper_eq_two_six_erratumSurface` in [`HyperbolicSurfaces.lean`](Papers/arxiv_2308_15959/HyperbolicSurfaces.lean) constructs the smooth hyperbolic surface `erratumSurface` in `EuclideanSpace ℝ (Fin 3)` with $a_1 = 0$, $b_1 = 1$, $a_2 = 1$, $b_2 = 0$, and $\phi = 0$, proving under standard Lean axioms that it satisfies `IsAsymptoticSurfaceOn Set.univ erratumSurface a₁ b₁ a₂ b₂` and that at $(0, 0)$ we have $\boldsymbol{\nu}_{,uv} = (\phi_{,uv} + b_1 a_2) \boldsymbol{\nu} \neq (\phi_{,uv} - b_1 a_2) \boldsymbol{\nu}$.
* **Formalized repair**: `Papers.arxiv_2308_15959.asymptoticNormal_moutardEq` in [`HyperbolicSurfaces.lean`](Papers/arxiv_2308_15959/HyperbolicSurfaces.lean) establishes $\boldsymbol{\nu}_{,uv} = (\phi_{,uv} + b_1 a_2)\boldsymbol{\nu}$ on arbitrary open domains $\Omega \subseteq \mathbb{R}^2$, and all downstream results in Sections 2.1–2.3 hold under the repaired identity.

### 2. Repeated Triplet in Section 4 Miquel Consistency Display (`OCNMP_Special_1_Doliwa.tex:927-929`)

* **Location**: Section 4, unnumbered display following line 925, `OCNMP_Special_1_Doliwa.tex:927-929` (`arXiv:2308.15959v3`).
* **Printed statement**:
  The display prints the first triplet three times:
  $$\{ \mathbf{r}^{\{a\}}, \mathbf{r}^{\{a,b\}}, \mathbf{r}^{\{a,c\}} \}, \qquad \{ \mathbf{r}^{\{a\}}, \mathbf{r}^{\{a,b\}}, \mathbf{r}^{\{a,c\}} \}, \qquad \{ \mathbf{r}^{\{a\}}, \mathbf{r}^{\{a,b\}}, \mathbf{r}^{\{a,c\}} \}.$$
* **Mathematical derivation and repair**:
  For an elementary three-dimensional circular cube whose initial faces $\{ \mathbf{r}, \mathbf{r}^{\{a\}}, \mathbf{r}^{\{b\}}, \mathbf{r}^{\{a,b\}} \}$, $\{ \mathbf{r}, \mathbf{r}^{\{a\}}, \mathbf{r}^{\{c\}}, \mathbf{r}^{\{a,c\}} \}$, and $\{ \mathbf{r}, \mathbf{r}^{\{b\}}, \mathbf{r}^{\{c\}}, \mathbf{r}^{\{b,c\}} \}$ are circular, Miquel's theorem guarantees a common intersection point $\mathbf{r}^{\{a,b,c\}}$ of the three circles determined by the three distinct shifted face triplets (matching line 758 of `OCNMP_Special_1_Doliwa.tex`):
  $$\{ \mathbf{r}^{\{a\}}, \mathbf{r}^{\{a,b\}}, \mathbf{r}^{\{a,c\}} \}, \qquad \{ \mathbf{r}^{\{b\}}, \mathbf{r}^{\{a,b\}}, \mathbf{r}^{\{b,c\}} \}, \qquad \{ \mathbf{r}^{\{c\}}, \mathbf{r}^{\{a,c\}}, \mathbf{r}^{\{b,c\}} \}.$$
  Repeating the first triplet does not single out $\mathbf{r}^{\{a,b,c\}}$: any point on the circle through $\{ \mathbf{r}^{\{a\}}, \mathbf{r}^{\{a,b\}}, \mathbf{r}^{\{a,c\}} \}$ lies on all three repeated circles, while generic points on that circle fail coplanarity and concircularity on the other two shifted faces.
* **Formalized counterexample**: `Papers.arxiv_2308_15959.circularCube_repeated_triplet_counterexample_fin3` in [`CircularLattices.lean`](Papers/arxiv_2308_15959/CircularLattices.lean) exhibits two distinct points `p₁` and `p₂` (both distinct from the unique Miquel point `r_abc`) on the circle through `{r_a, r_ab, r_ac}` of the non-coplanar unit cube in `EuclideanSpace ℝ (Fin 3)` that lie outside the planes `affineSpan ℝ {r_b, r_ab, r_bc}` and `affineSpan ℝ {r_c, r_ac, r_bc}` and violate `Concyclic` on both remaining shifted faces.
* **Formalized repair**: `Papers.arxiv_2308_15959.circularCube_consistency_euclidean` and `Papers.arxiv_2308_15959.existsUnique_circularCube_vertex_of_not_coplanar` in [`CircularLattices.lean`](Papers/arxiv_2308_15959/CircularLattices.lean) formalize Miquel consistency and unique three-plane intersection for the three distinct shifted face triplets.

## Module Map

Root entrypoint: [`Papers/arxiv_2308_15959/`](Papers/arxiv_2308_15959/) (imports all 15 leaf modules below).

| Module | Paper Section | Summary of Formalized Content |
| :--- | :--- | :--- |
| [`HyperbolicSurfaces.lean`](Papers/arxiv_2308_15959/HyperbolicSurfaces.lean) | §2.1 (Eqs. 2.1–2.7) | Asymptotic surfaces in `EuclideanSpace ℝ (Fin 3)`, Frobenius compatibility, rescaled normal `ν`, repaired Moutard equation (`φ_{,uv} + b₁ a₂`), Lelieuvre formulas, `saddleSurface`, `erratumSurface`, and Eq. (2.6) counterexample `not_paper_eq_two_six_erratumSurface` |
| [`MoutardTransform.lean`](Papers/arxiv_2308_15959/MoutardTransform.lean) | §2.2 (Thms 2.1, 2.4; Cors 2.2, 2.3, 2.5) | First-order Moutard transform PDEs, local existence on open convex rectangles, invariance & involution, Weingarten transforms & focal tangency, Moutard/Weingarten Bianchi permutability, and curved `saddleSurface` witness |
| [`DiscreteAsymptotic.lean`](Papers/arxiv_2308_15959/DiscreteAsymptotic.lean) | §2.3, Fig. 1 (`d-as.pdf`) | Five-point coplanarity (`IsDiscreteAsymptoticNet`), discrete Lelieuvre formulas (Prop 2.6, Cor 2.7), discrete Moutard equation from quadrilateral closure and Moutard permutability PDEs (Cor 2.8), alternating orientation flip, and `discreteSaddle` / `expMoutardLattice` witnesses |
| [`DiscreteBKPAndHirota.lean`](Papers/arxiv_2308_15959/DiscreteBKPAndHirota.lean) | §2.4 & §5 (Eqs. 5.1–5.5) | Multidimensional discrete Moutard system, cubic compatibility, `τ`-parametrization & equivalence with Miwa's discrete BKP equation; Desargues linear system in `Projectivization`, collinearity, compatibility, `τ`-parametrization, Hirota discrete KP equivalence, and `Fin 3` witnesses |
| [`ConjugateNetsAndDarboux.lean`](Papers/arxiv_2308_15959/ConjugateNetsAndDarboux.lean) | §3.1–3.2 (Eqs. 3.1–3.15) | 2D conjugate nets, Lévy & 2D Laplace transforms; multidimensional conjugate nets, Darboux compatibility equations, positive `C²` Lamé coefficients via the rectangular Poincaré lemma, scaled tangents, rotation coefficients, and converse reconstruction |
| [`LaplaceLattice.lean`](Papers/arxiv_2308_15959/LaplaceLattice.lean) | §3.2 (Eqs. 3.16–3.17) | Multidimensional `ij`-Laplace transforms, Laplace invariants, focal tangency, conjugate-net closure, all three `Q(A_{N-1})` root-lattice identities, and curved 3D `laplaceWitness_rootLattice` |
| [`FundamentalTransform.lean`](Papers/arxiv_2308_15959/FundamentalTransform.lean) | §3.3 (Lem 3.1, Thm 3.2) | Bilinear matrix/vector/column potentials, vectorial fundamental (binary Darboux) transformation, conjugate-net closure, specialization to Combescure, Lévy, and adjoint Lévy transforms, and 3D `K = Fin 2` witness |
| [`DiscreteConjugateNets.lean`](Papers/arxiv_2308_15959/DiscreteConjugateNets.lean) | §3.4 discrete (Def 3.1, `eq:Laplace-dis`) | Planar-quadrilateral discrete conjugate nets, equivalence with discrete Laplace systems, cubic compatibility, discrete Lamé coefficients, scaled tangents, discrete Darboux (multidimensional quadrilateral lattice) equations, and global `Fin 3` witness |
| [`FundamentalSuperposition.lean`](Papers/arxiv_2308_15959/FundamentalSuperposition.lean) | §3.4 (Thm 3.3, Fig. 3 `fund-quad.pdf`) | Block-splitting & Schur-complement superposition theorem (`th:vect-fund`), box uniqueness fixing integration constants, order independence, and `K = 2` coplanarity & discrete Laplace equation |
| [`FundamentalPermutability.lean`](Papers/arxiv_2308_15959/FundamentalPermutability.lean) | §3.4 (Eq. 3.39) | Explicit `K = 3` superposition `fundSuperposition3R`, order-independent Schur composition (`{a,b}` then `{c}` and `{a}` then `{b,c}`), and the extended theorem of permutability characterizing `r^{a,b,c}` as the unique intersection of the three shifted face planes |
| [`FundamentalDiscreteReduction.lean`](Papers/arxiv_2308_15959/FundamentalDiscreteReduction.lean) | §3.4 (`eq:fund-Xa-b`) & `fig:fund-uv` | Discrete reduction to Lamé coefficients, shifted tangents, rotation coefficients, adjoint Lamé & discrete Darboux equations, elementary 3-cube connection to `DiscreteConjugateNets`, 2D congruence collinearity (`fig:fund-uv`), and non-diagonal 3D witness `permWitness_valid` |
| [`RibaucourTransform.lean`](Papers/arxiv_2308_15959/RibaucourTransform.lean) | §4 (Lem 4.1, Thm 4.2) | Orthogonal conjugate nets, half-squared norm `ρ` & `X^\circ`, Ribaucour quadratic reduction constraints (`eq:Rib-constr`, `eq:Rib-constr2`), box existence, and preservation of orthogonal conjugate nets |
| [`RibaucourPermutability.lean`](Papers/arxiv_2308_15959/RibaucourPermutability.lean) | §4 (`L870`) | `{a}`-level Schur reduction of Ribaucour constraints on `Ka ⊕ Kb`, position-potential PDE invariance, Schur block invertibility, and permutability of vectorial Ribaucour transforms |
| [`RibaucourConcircularity.lean`](Papers/arxiv_2308_15959/RibaucourConcircularity.lean) | §4 (`eq:circ-l-m`, `eq:circ-X-X`, `fig:Rib-circ`) | Demoulin–Eisenhart concircularity of scalar Ribaucour quadrilaterals, four perpendicular-bisector concurrency, opposite-angle sum `π`, unit-tangent orthogonality, and curved 3D cylindrical witness `ribaucourWitness_valid` |
| [`CircularLattices.lean`](Papers/arxiv_2308_15959/CircularLattices.lean) | §4 (Def 4.1, `Rib-circ.pdf`) | Euclidean characterization of concircular quadrilaterals via unit edge tangents, `IsCircularLattice`, Miquel consistency on elementary 3-cubes (`circularCube_consistency_euclidean`, `existsUnique_circularCube_vertex_of_not_coplanar`), Section 4 repeated-triplet counterexample `circularCube_repeated_triplet_counterexample_fin3`, and global 3D witness |

## Reusable Mathematical Library Modules

Paper-independent mathematical foundations promoted to `PaperLib`:

- [`PaperLib/Algebra/Group/LatticePotential.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Algebra/Group/LatticePotential.lean) (`namespace LatticePotential`): integer-lattice shift operators `latticeShift`, `latticeBack`, and multiplicative discrete Poincaré lemma (`exists_tau_iff_symmetric_cocycle`).
- [`PaperLib/Analysis/Calculus/CoordPartial/Basic.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Calculus/CoordPartial/Basic.lean) (`namespace CoordPartial`): coordinate partial derivatives on `Fin N → ℝ`, symmetry of mixed partials (`Clairaut`), and rectangular constancy theorem.
- [`PaperLib/Analysis/Calculus/CoordPartial/Poincare.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Calculus/CoordPartial/Poincare.lean) (`namespace CoordPartial`): rectangular box Poincaré integration (`boxPotential`, `exists_potential_of_closed_box`, `exists_pos_potential_of_closed_box`).
- [`PaperLib/Geometry/Euclidean/Concircular/Basic.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Euclidean/Concircular/Basic.lean) (`namespace EuclideanGeometry`): perpendicular-bisector characterizations of `Concyclic`, cyclic-quadrilateral opposite-angle theorems, and sphere `inversion` transforming circles through/avoiding the center.
- [`PaperLib/Geometry/Euclidean/Concircular/Miquel.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Euclidean/Concircular/Miquel.lean) (`namespace EuclideanGeometry`): planar and 3D Euclidean Miquel theorems (`miquel_theorem_planar`, `miquel_theorem_euclidean`, `miquel_theorem_euclidean_of_not_coplanar`) and uniqueness of the Miquel point.

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2308_15959'
```
