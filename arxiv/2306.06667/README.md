# Belavin & Gepner (`arXiv:2306.06667v2`): Relationship Between Two Calabi--Yau Orbifolds

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Alexander Belavin and Doron Gepner, *Relationship between two Calabi--Yau orbifolds arising as hyper--surfaces in a quotient of the same weighted projective space* (`arXiv:2306.06667v2`), proved entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Relationship between two Calabi--Yau orbifolds arising as hyper--surfaces in a quotient of the same weighted projective space*
- **Author(s)**: Alexander Belavin, Doron Gepner
- **Copyright**: Copyright © 2023 Alexander Belavin, Doron Gepner (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.06667 (`arXiv:2306.06667v2`); DOI: https://doi.org/10.1016/j.nuclphysb.2023.116313; arXiv hep-th (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

All mathematical definitions, constructions, general theorems, explicit examples, and repaired errata from `main.tex` (`arXiv:2306.06667v2`) are formalized in `namespace Papers.arxiv_2306_06667` on canonical algebraic-geometry, singularity-theory, invariant-theory, and scheme-theoretic quotient carriers under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Weighted Hypersurfaces, Orbifold Quotients, and Resonance Transformations** (Sections 1 and 4): Calabi--Yau weight tuples and their equivalence with strict Calabi--Yau Berglund--Hübsch exponent matrices; quasi-homogeneous resonance transformations and triangular invertibility for distinct weights; glued finite-group orbifold quotients $X_W / G$; Gorenstein and general admissible-group equivariant orbifold descent; the weak Key equation modulo the Jacobian ideal (`SatisfiesWeakKeyEquation`); and the full Section 4 Key equation relation (`HasKeyEquationRelation`) requiring positive weights, degree-$d$ chiral generators, bijective resonance maps, and the non-diagonal Jacobian resonance condition `SatisfiesNonDiagKeyEquation`.
2. **Correspondence of Singularities** (Section 2): general equivalence between the Fermat Key equations and chiral-ring moduli deformations; bivariate loop-to-Fermat resonance correspondence $x_1^{n-1} x_2 + x_2^{n-1} x_1 \mapsto y_1^n + y_2^n + \text{moduli}$ for all $n \ge 3$ over algebraically closed fields of characteristic $0$; explicit solutions and uniqueness for $n = 3, 4, 5$ and non-uniqueness for $n = 6$; and suspended smooth Calabi--Yau projective hypersurfaces $W_3, W_4 \subseteq \mathbb{P}_K^{n-1}$ of dimension $n - 2$.
3. **Birationality of Berglund--Hübsch--Krawitz Multiple Mirrors** (Section 3): mirror monomial matrix $Q = (M_1 M_2^{-1})^{\mathsf{T}} = (M_2^{\mathsf{T}})^{-1} M_1^{\mathsf{T}}$, coordinate-product preservation $\prod_j y_j = \prod_j x_j$, dual weight scaling, Krawitz dual diagonal symmetry groups, Pontryagin biduality, invariant Laurent lattices, Reynolds-averaging identification of torus-chart invariant rings, torus-chart density under irreducibility, unconditional `Scheme.Birational` equivalence of BHK multiple mirrors, and the complex Section 5 torus-chart witness.
4. **Section 5 Chain--Loop Example in $\mathbb{P}_{23,17,41,27,1}$ ($d = 109$)**: complete 17-parameter resonance basis, 5 diagonal and 12 non-diagonal equations, algebraic elimination over any field with $2 \neq 0$, the 4-parameter rational family $(a_3, a_6, a_{12}, a_{13})$, ideal reduction into strictly chiral monomials modulo `nonDiagJacobianIdeal` (`SatisfiesNonDiagKeyEquation` and `SatisfiesWeakKeyEquation`), full strengthened `HasKeyEquationRelation` verification (`hasKeyEquationRelation_ex1_of_two_ne_zero`, `hasKeyEquationRelation_ex1`), non-degeneracy witness `not_nonDiagKeyEquation_idResonance_ex1`, hypersurface and Gorenstein orbifold isomorphisms, and the concrete complex witness ($a_3 = a_{12} = a_{13} = 1, a_6 = -i$).
5. **Appendix Chain--Loop Example #105 in $\mathbb{P}_{28,13,21,62,1}$ ($d = 125$)**: complete 29-parameter resonance basis, 5 diagonal and 24 non-diagonal ideal equations, exact solution in $\mathbb{Q}(\sqrt[3]{2}) \subset \mathbb{R} \subset \mathbb{C}$, ideal reduction to 19 strictly chiral extra monomials modulo `nonDiagJacobianIdeal` (`SatisfiesNonDiagKeyEquation` and `SatisfiesWeakKeyEquation`), full strengthened `HasKeyEquationRelation` verification (`hasKeyEquationRelation_appendixSol`, `hasKeyEquationRelation_appendixSol_real`, `hasKeyEquationRelation_appendixSol_complex`), and weighted hypersurface scheme isomorphisms.

Minor typographical and computational discrepancies found in `arXiv:2306.06667v2` are each formally disproved and repaired under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`); see [Formalization Notes](#formalization-notes). Note that the paper's general Section 4 relation is stated as a hypothesis (`main.tex:406-418`, formalized as `HasKeyEquationRelation`) and is verified under its full strengthened specification (positive weights, degree-$d$ chiral generators, bijective resonance maps, and `SatisfiesNonDiagKeyEquation`) for the bivariate loop-to-Fermat family for all $n \ge 3$ (`OrbifoldKeyEquation.lean`), the Section 5 Chain--Loop example over any field with $2 \neq 0$ and $\mathbb{C}$ (`ChainLoopExample1.lean`, with sharpness witness `not_nonDiagKeyEquation_idResonance_ex1`), and the Appendix Chain--Loop example #105 over characteristic-zero fields containing $\sqrt[3]{2}$, $\mathbb{R}$, and $\mathbb{C}$ (`ChainLoopExample2.lean`).

## Module Map

- `Papers/arxiv_2306_06667/`: umbrella module re-exporting all ten submodules.
- `Papers/arxiv_2306_06667/Defs.lean`: Calabi--Yau weights, monomials, resonance transformations, weight-one multiplicity, distinct-weight graded invertibility, Jacobian resonance generators, and `SatisfiesWeakKeyEquation`.
- `Papers/arxiv_2306_06667/Orbifold.lean`: `weightedHypersurface`, graded scheme isomorphisms, diagonal symmetries, `IsAdmissibleOrbifoldGroup`, glued quotient `calabiYauOrbifold`, equivariant orbifold descent, `torusChartOpen`, and torus-chart birationality.
- `Papers/arxiv_2306_06667/BivariateLoop.lean`: general Fermat Key-equation equivalence, parameter-to-equation count, and general bivariate loop-to-Fermat existence for all $n \ge 3$.
- `Papers/arxiv_2306_06667/SingularityCorrespondence.lean`: explicit $n = 3, 4, 5, 6$ bivariate witnesses, uniqueness and $n = 4$ erratum repair, and suspended smooth projective hypersurfaces $W_3, W_4 \subseteq \mathbb{P}_K^{n-1}$.
- `Papers/arxiv_2306_06667/MultipleMirrorBirationality.lean`: mirror monomial matrix $Q$, Section 3 errata disproofs, Krawitz dual diagonal groups, admissibility, Pontryagin biduality, `mirrorLatticeEquiv`, and `awayLaurentRingEquiv`.
- `Papers/arxiv_2306_06667/MirrorBirationality.lean`: torus-chart quotient ring identification, equivariance, Reynolds invariant-ring isomorphism, `mirrorTorusInvariantRingEquiv`, torus-chart density under irreducibility, `birational_calabiYauOrbifold_bhkMultipleMirrors`, `complexCircleAddChar`, and `ex1_mirror_torusInvariantRingEquiv`.
- `Papers/arxiv_2306_06667/OrbifoldKeyEquation.lean`: cyclic Gorenstein action, equivariant orbifold descent, `loopChiralExponents`, Jacobian resonance characterization of `SatisfiesWeakKeyEquation`, `nonDiagJacobianIdeal` and `SatisfiesNonDiagKeyEquation`, strengthened `HasKeyEquationRelation`, bivariate loop verification, and sharpness witnesses.
- `Papers/arxiv_2306_06667/ChainLoopExample1Base.lean`: Section 5 Chain--Loop ambient weights $(23,17,41,27,1)$, 17-parameter resonance basis, ideal reduction modulo `nonDiagJacobianIdeal`, symbolic diagonal/non-diagonal identities, and eq. (55) missing-`+` disproof.
- `Papers/arxiv_2306_06667/ChainLoopExample1.lean`: Section 5 Chain--Loop algebraic elimination, 4-parameter family, complex witness, `SatisfiesNonDiagKeyEquation` and `HasKeyEquationRelation`, `not_nonDiagKeyEquation_idResonance_ex1`, scheme/orbifold isomorphisms, and Section 5 disproofs.
- `Papers/arxiv_2306_06667/ChainLoopExample2.lean`: Appendix Chain--Loop example #105 in $\mathbb{P}_{28,13,21,62,1}$ ($d = 125$), ideal reduction, $\mathbb{Q}(\sqrt[3]{2})$ solution, `SatisfiesNonDiagKeyEquation` and `HasKeyEquationRelation`, scheme isomorphisms, and Appendix disproofs.

## Formalization Notes

This document records mathematical discrepancies identified in the compiled LaTeX source `main.tex` of Alexander Belavin and Doron Gepner, *Relationship between two Calabi--Yau orbifolds arising as hyper--surfaces in a quotient of the same weighted projective space* (`arXiv:2306.06667v2`). Each discrepancy is local and repairable; every item below is accompanied by a formally verified disproof and sharp repair in `Papers/arxiv_2306_06667/` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Section 2: Bivariate $n = 4$ Solution Parameters (`main.tex:285`)

- **Source statement**: For $n = 4$, `main.tex:285` prints $a_0 = -(1 + i)/2 - \sqrt{2}$ and $b_0 = (1 + i)/2 - \sqrt{2}$ as a solution to $q_1 = q_2 = 0$.
- **Discrepancy**: Substituting these values into $W_1(x(y))$ gives $C[W, y_1^4] = 17/2 \neq 1$ and $C[W, y_1^3 y_2] = 30 \neq 0$, formalized in `Papers.arxiv_2306_06667.bivariateLoop_n4_mainTex_erratum` (`SingularityCorrespondence.lean`).
- **Repair**: Replacing $\sqrt{2}$ by $1/\sqrt{2}$ yields $a_0 = -(1 + i)/2 - 1/\sqrt{2}$, $b_0 = (1 + i)/2 - 1/\sqrt{2}$, which satisfies $q_1 = q_2 = 0$, $a_0^2 - b_0^2 \neq 0$, and produces $\bar{W} = y_1^4 + y_2^4 + 6 y_1^2 y_2^2$ (`bivariateLoop_n4_repair`, `bivariateLoop_n4_unique`).

### 2. Section 2: Dimension of the Suspended Hypersurface $W_3 = 0$ (`main.tex:307, 312`)

- **Source statement**: For the degree-$n$ hypersurface $W_3(x_1, \dots, x_n) = 0$ in $\mathbb{P}^{n-1}$ ($n \ge 3$), `main.tex:307` states complex dimension $n/3$ and `main.tex:312` states dimension $n$.
- **Discrepancy & repair**: As a smooth hypersurface in $\mathbb{P}_K^{n-1}$, $X_{W_3}$ has relative and Krull dimension $n - 2$, which disagrees with $n/3$ for all $n \ge 4$ and with $n$ for all $n \ge 3$ (`Papers.arxiv_2306_06667.suspendedLoop_smooth_and_dim`, `Papers.arxiv_2306_06667.suspendedLoop_dim_errata` in `SingularityCorrespondence.lean`).

### 3. Section 3: Missing Transpose in the Mirror Monomial Matrix $Q$ (`main.tex:381`)

- **Source statement**: For the monomial change of variables $y_i = \prod_{j=1}^5 x_j^{Q_{ij}}$ relating $\tilde{W}_1^0(x) = \tilde{W}_2^0(y)$, `main.tex:381` states $Q = M(1) M(2)^{-1}$.
- **Discrepancy**: The exponent-matching identity $\prod_j x_j^{M_{ji}(1)} = \prod_j y_j^{M_{ji}(2)}$ (`main.tex:383-384`) is $M_2^{\mathsf{T}} Q = M_1^{\mathsf{T}}$; on Section 5's Chain--Loop pair `(chainMatrix1, loopMatrix1)`, $M_2^{\mathsf{T}} (M_1 M_2^{-1}) \neq M_1^{\mathsf{T}}$ (`Papers.arxiv_2306_06667.erratum_mirrorMatrix_missing_transpose` in `MultipleMirrorBirationality.lean`).
- **Repair**: Using the transposed matrix $Q = (M_1 M_2^{-1})^{\mathsf{T}} = (M_2^{\mathsf{T}})^{-1} M_1^{\mathsf{T}}$ satisfies $M_2^{\mathsf{T}} Q = M_1^{\mathsf{T}}$ (`transpose_mul_mirrorMonomialMatrix`, `sum_mul_mirrorMonomialMatrix`).

### 4. Section 3: Dual Cleared Integer Weight Scaling (`main.tex:394`)

- **Source statement**: For mutually prime integer dual weights $k(1), k(2)$ with degrees $d(1), d(2)$, `main.tex:393-394` states that $x_i \mapsto \lambda^{k_i(1)} x_i$ induces $y_i \mapsto \lambda^{k_i(2)} y_i$.
- **Discrepancy**: On `(chainMatrix1, loopMatrix1)`, $d(1) = 128$, $k(1) = (32, 24, 52, 19, 1)$ and $d(2) = 101$, $k(2) = (25, 19, 41, 15, 1)$, giving $(Q k(1))_4 = 128/101 \neq 1 = k(2)_4$ (`Papers.arxiv_2306_06667.erratum_unscaled_dual_weight` in `MultipleMirrorBirationality.lean`).
- **Repair**: In normalized rational dual weights $q_{M_r^{\mathsf{T}}} = k(r) / d(r)$, $Q q_{M_1^{\mathsf{T}}} = q_{M_2^{\mathsf{T}}}$ (`mirrorMonomialMatrix_mulVec_dualRationalWeight`), so for cleared integer weights $Q k(1) = (d(1)/d(2)) k(2)$ (`mirrorMonomialMatrix_mulVec_clearedWeight_transpose`).

### 5. Section 5: Missing `+` Sign in Equation (55) (`main.tex:518`)

- **Source statement**: `main.tex:518` writes $(a_5^4 - a_8 a_{14}) a_6 a_2^4 a_4 + 4 a_1 a_2^3 a_5 + \dots = 0$, omitting a `+` sign between $(a_5^4 - a_8 a_{14}) a_6$ and $a_2^4 a_4$.
- **Discrepancy & repair**: The exact ideal equation $2 C[W_2, y_5^{41} y_2^4] - C[W_2, y_3 y_4 y_5^{41}] = 0$ is $2((a_5^4 - a_8 a_{14}) a_6 + a_2^4 a_4 + \dots) = 0$ (`ex1NonDiagEq_resonanceAlgHom` in `ChainLoopExample1Base.lean`). `Papers.arxiv_2306_06667.erratum_ex1_eq55_missing_plus` exhibits an explicit rational tuple `erratumEq55Witness` satisfying all 5 diagonal equations and the exact ideal equation for $q = 5$ on which the literal printed LHS evaluates to $-1 \neq 0$.

### 6. Section 5: Vanishing Parameter List Cites $a_{12}$ Instead of $a_{15}$ (`main.tex:609`)

- **Source statement**: After setting $a_4 = 0$ and deducing $a_{15} = 0$ (`main.tex:585-586`), `main.tex:609` summarizes the six vanishing parameters as $a_2, a_4, a_7, a_{10}, a_{12}, a_{16}$.
- **Discrepancy & repair**: Algebraic elimination with $a_4 = 0$ forces $a_2 = a_4 = a_7 = a_{10} = a_{15} = a_{16} = 0$ while leaving $a_{12}$ arbitrary (`Papers.arxiv_2306_06667.ex1_elimination_of_eqs` in `ChainLoopExample1.lean`). `Papers.arxiv_2306_06667.erratum_ex1_a12_nonzero_solution` verifies that `ex1ParamFamily 1 1 1 1` solves all 5 diagonal and 12 non-diagonal equations over any field with $2 \neq 0$, with $a_{15} = 0$ and $a_{12} = 1 \neq 0$.

### 7. Section 5: Printed Deformed Polynomial $W_2(y)$ (`main.tex:640-658`)

- **Source statement**: `main.tex:640-658` prints an explicit 32-term complex polynomial $W_2(y)$ for the moduli deformation, including the term $-\frac{1}{4} y_1 y_2^2 y_3 y_5$ (`main.tex:657`) and six partially reduced terms.
- **Discrepancy**: The monomial $y_1 y_2^2 y_3 y_5$ has weighted degree $23 + 34 + 41 + 1 = 99 \neq 109$ (`Papers.arxiv_2306_06667.erratum_ex1_printedW2_not_weightedHomogeneous`), and every element of the Jacobian ideal $J(W_2^0)$ has coefficient $0$ at $(1, 2, 1, 0, 1)$ (`jacobianIdeal_loopPoly1_coeff_one_two_one_zero_one`). Consequently, the printed polynomial `printedEx1W2` fails `SatisfiesWeakKeyEquation` for every resonance parameter table $a$ (`Papers.arxiv_2306_06667.erratum_ex1_printedW2_not_weakKeyEquation` in `ChainLoopExample1.lean`).
- **Repair**: Ideal reduction of `chainPoly1 ℂ` at `ex1WitnessSol` yields the exact 25-term strictly chiral polynomial `ex1WitnessChiralPoly` satisfying `ex1Reduction_ex1WitnessSol`, `ex1WitnessChiralPoly_strict_chiral`, `nonDiagKeyEquation_ex1WitnessSol`, and `weakKeyEquation_ex1WitnessSol`.

### 8. Appendix: Exponent Sum Claimed Equal to Degree $d$ (`main.tex:741, 748`)

- **Source statement**: For Example #105 ($d = 125$, $A = \{4, 8, 3, 2, 97\}$), `main.tex:741` and `main.tex:748` state $d = \sum_{r=1}^5 A_r$.
- **Discrepancy**: $\sum_{r=1}^5 A_r = 4 + 8 + 3 + 2 + 97 = 114 \neq 125$, formalized in `Papers.arxiv_2306_06667.sum_appendixExp` and `Papers.arxiv_2306_06667.sum_appendixExp_ne_degree` (`ChainLoopExample2.lean`).

### 9. Appendix: Factor $A_r$ Placed Inside $C[W_2, \cdot]$ (`main.tex:765`)

- **Source statement**: `main.tex:765` prints the non-diagonal ideal equations as $C[W_2, V_{r,j} f_r A_r] - C[W_2, s_r V_{r,j}] = 0$.
- **Discrepancy & repair**: The ideal reduction condition from $\partial_r W_2^0 = A_r s_r + f_r$ requires the scalar $A_r$ outside the monomial coefficient extraction: $A_r C[W_2, V_{r,j} f_r] - C[W_2, s_r V_{r,j}] = 0$ (`appendixNonDiagEqs_appendixSol` in `ChainLoopExample2.lean`). Omitting the outer factor $A_1 = 8$ at $q = 5$ evaluates to $-7 \neq 0$ (`Papers.arxiv_2306_06667.appendix_eq78_inside_counterexample`).

### 10. Appendix: Omitted `- 1` in Diagonal Equations (`main.tex:771`)

- **Source statement**: `main.tex:771` writes the five diagonal equations as $C[W_2, y_r^{A_r} y_{r+1}] = 0$.
- **Discrepancy & repair**: Matching the five monomials of $W_2^0$ requires $C[W_2, y_r^{A_r} y_{r+1}] = 1$ (equivalently $C[W_2, y_r^{A_r} y_{r+1}] - 1 = 0$), verified for all $r \in \mathrm{Fin}\,5$ on the exact $\mathbb{Q}(\sqrt[3]{2})$ solution in `Papers.arxiv_2306_06667.appendixDiagEqs_appendixSol` (`ChainLoopExample2.lean`).
