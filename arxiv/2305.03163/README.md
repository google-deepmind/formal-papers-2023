# Homogeneous Isosceles-Free Spaces (`arXiv:2305.03163`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record localized statement discrepancies and scope clarifications encountered when
formalizing Christian Bargetz, Adam Bartoš, Wiesław Kubiś, and Franz Luggin,
*Homogeneous isosceles-free spaces* (`arXiv:2305.03163`,
`main.tex`). Each statement entry cites the compiled source
location, explains the boundary case, references a compiling Lean counterexample on a genuine
metric space satisfying all standing assumptions, and points to the sharpened statement proved under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Unique $1$-Homogeneity on Quasi-Invariant Subspaces

- **Source location**: Proposition `\label{thm:ultrahom_subspace}` (`arXiv:2305.03163`,
  `main.tex` lines 276–285).
- **Note**: Line 284 asserts that if $F \in \mathrm{Aut}(X)$ is the unique automorphism of
  $X$ extending a partial isometry $f$ inside a quasi-invariant subspace $Y \subseteq X$, then
  $F|_Y$ is the unique automorphism of $Y$ extending $f$. When $n = 1$, this requires lifting every
  automorphism of $Y$ back to $\mathrm{Aut}(X)$, which need not hold (as also illustrated by $D_3$
  in Example `\label{Dn}`). An automorphism $g \in \mathrm{Aut}(Y)$ fixing $y_0 \in Y$ can fail to
  extend to $\mathrm{Aut}(X)$ even when $X$ is uniquely $1$-homogeneous.
- **Compiling counterexample**:
  `Papers.arxiv_2305_03163.exists_isQuasiInvariant_not_isUniquelyHomogeneousOfDegree_one` in
  [Homogeneity.lean](Papers/arxiv_2305_03163/Homogeneity.lean) exhibits a $6$-point uniquely $1$-homogeneous space
  `TwistedTwoTriangle` and a $3$-point nonempty quasi-invariant subspace $Y_0$ that is not
  uniquely $1$-homogeneous.
- **Sharpened statements proved**:
  - `IsQuasiInvariant.existsUnique_aut_extending` (uniqueness of the ambient extension in
    $\mathrm{Aut}(X)$ for all degrees $n$).
  - `IsQuasiInvariant.isHomogeneousOfDegree` (preservation of $n$-homogeneity for all $n \ge 1$) and
    `IsQuasiInvariant.isUltrahomogeneous` (preservation of ultrahomogeneity).
  - `IsQuasiInvariant.isUniquelyHomogeneousOfDegree` (preservation of unique $n$-homogeneity for
    all $n \ge 2$) and `IsQuasiInvariant.isUniquelyUltrahomogeneous` (unique ultrahomogeneity).

---

### 2. Additivity Hypothesis for Norm-Preserving and $0$-Preserving Maps

- **Source location**: Section 4 prose (`arXiv:2305.03163`, `main.tex` lines 735 and 738).
- **Note**: Lines 735 and 738 state without a group-homomorphism hypothesis that
  norm-preserving maps $X \to Y$ between normed Abelian groups correspond to $0$-preserving
  isometric embeddings, and that $0$-preserving isometric embeddings between normed
  $\mathbb{Z}_2$-linear spaces are linear. Without additivity, a norm-preserving map fixing $0$ need
  not be injective, and a bijective $0$-preserving isometry need not be additive or
  $\mathbb{Z}_2$-linear.
- **Compiling counterexample**:
  `Papers.arxiv_2305_03163.exists_zero_preserving_isometryEquiv_not_additive` in
  [BooleanMetric.lean](Papers/arxiv_2305_03163/BooleanMetric.lean) equips `Fin 3 → ZMod 2` with the discrete invariant
  metric ($d(x, y) = 1$ for $x \ne y$) and exhibits the transposition swapping $e_0$ and $e_1$ while
  fixing $0$, which is a $0$-preserving isometric automorphism that fails additivity on $(e_0, e_2)$.
- **Sharpened statements proved**:
  - `isometry_iff_norm_map`: for additive homomorphisms `f : X →+ Y` between normed Abelian groups,
    norm preservation is equivalent to being an isometry.
  - `addMonoidHom_zmod_two_linear`: every additive homomorphism between Boolean groups is
    $\mathbb{Z}_2$-linear.
  (Note that for $1$-homogeneous isosceles-free spaces in Proposition `\label{thm:linear_maps}`,
  linearity of $0$-preserving isometries `BooleanAut X → BooleanAut Y` does hold and is proved in
  `IsometryLinearity.lean`.)

---

### 3. Finiteness and Nonemptiness in the Amalgamation-Class Characterization

- **Source location**: Proposition `\label{thm:isosceles-free_amalgamation_class}`
  (`arXiv:2305.03163`, `main.tex` lines 987–1043).
- **Discrepancies**:
  1. The statement does not explicitly restrict members of $\mathcal{F}$ (or $\overline{\mathcal{F}}$)
     to be finite metric spaces, whereas `Age(X_{\mathcal{F}})` (`main.tex` line 209) consists
     solely of finite metric spaces. Without finiteness on $\mathcal{F}$, condition (2) holds while
     $\mathrm{Age}(X_{\mathcal{F}}) \supseteq \mathcal{F}$ fails when $\mathcal{F}$ contains
     infinite spaces.
  2. When $\mathcal{F} = \emptyset$, the closure $\overline{\mathcal{F}}$ satisfying (1) is not
     unique: both $\emptyset$ and $\mathrm{Age}(\emptyset)$ (the class of empty spaces) satisfy all
     clauses of (1).
- **Compiling counterexamples**:
  - `Papers.arxiv_2305_03163.exists_infinite_coherent_not_in_age` in
    [AmalgamationClass.lean](Papers/arxiv_2305_03163/AmalgamationClass.lean) uses the class of isometric subspaces of the
    infinite countable space `Z2NormedSpace ℕ (additiveNorm (2 ^ ·))`, which satisfies (2) yet
    cannot lie in `IsInAge X` for any metric space `X`.
  - `Papers.arxiv_2305_03163.exists_empty_class_nonunique_hereditary_AP` in
    [AmalgamationClass.lean](Papers/arxiv_2305_03163/AmalgamationClass.lean) constructs two distinct closures
    `Fbar₁ = ∅` and `Fbar₂ = IsInAge Empty` both satisfying (1) for `F = ∅`.
- **Sharpened statements proved**:
  - `isoscelesFree_amalgamation_class` and `amalgamationClass_closure_unique` assume finiteness of
    members of $\mathcal{F}$ and $\overline{\mathcal{F}}$ together with nonemptiness of
    $\mathcal{F}$, recovering the full equivalence `(1) ↔ (2) ↔ (3)`, the identity
    `Fbar = IsInAge X`, and uniqueness of both `Fbar` and `X`.

---

### 4. Subgroup Restriction Witness for Invariant Decompositions

- **Source location**: Proposition `\label{thm:invariant}` (4) (`arXiv:2305.03163`, `main.tex`
  lines 1105 and 1115).
- **Note**: Part (4) states that if $X$ is $n$-homogeneous or ultrahomogeneous, then every
  component $C \in X / {\sim}$ is $n$-homogeneous or ultrahomogeneous and that this is witnessed by
  $\mathrm{im}(\rho_C) \le \mathrm{Aut}(C)$, where $\rho_C \colon \mathrm{Aut}_*(X) \to
  \mathrm{Aut}(C)$ restricts automorphisms fixing every component setwise. When
  $|X / {\sim}| \ge 3$, an automorphism $F \in \mathrm{Aut}(X)$ stabilizing a component $C$ need
  not fix all other components setwise; thus component homogeneity is witnessed by restrictions of
  the setwise stabilizer $\{F \in \mathrm{Aut}(X) \mid F[C] = C\}$, not necessarily by
  $\mathrm{im}(\rho_C)$.
- **Compiling counterexamples**:
  - `Papers.arxiv_2305_03163.exists_invariantSetoid_not_witnessed_by_autFixSubgroup_one` in
    [InvariantDecompositions.lean](Papers/arxiv_2305_03163/InvariantDecompositions.lean) gives a $6$-point $1$-homogeneous
    space `D3Space` with $3$ components of size $2$ where the swap inside a component is realized in
    $\mathrm{Aut}(X)$ only by automorphisms permuting the remaining two components.
  - `Papers.arxiv_2305_03163.exists_invariantSetoid_not_witnessed_by_autFixSubgroup_two` in
    [InvariantDecompositions.lean](Papers/arxiv_2305_03163/InvariantDecompositions.lean) gives the $9$-point ultrahomogeneous
    cycle space `CycleSpace 9` decomposed modulo $3$ into $3$ components where a partial $2$-point
    isometry inside a component is not realized in $\mathrm{im}(\rho_C)$.
- **Sharpened statements proved**:
  - `IsInvariantSetoid.exists_restrict_isometryEquiv_equivClass` (component $n$-homogeneity and
    ultrahomogeneity via ambient automorphisms stabilizing $C$).
  - `IsInvariantSetoid.exists_mem_range_componentRestrictHom_of_le_two` (for invariant
    decompositions with at most $2$ components, $\mathrm{im}(\rho_C)$ suffices).

---

### 5. Small-$n$ Boundary Cases in the Dihedral-Double Example $D_n$

- **Source location**: Example `\label{Dn}` (`arXiv:2305.03163`, `main.tex` lines 1230–1253).
- **Note**: The construction $D_n$ is introduced for all $n \in \mathbb{N}_+$, stating that
  $C_n$ is isosceles-generated, $D_n$ has $2$ isosceles-generated components, and
  $\rho \colon \mathrm{Aut}_*(D_n) \to \mathrm{Aut}(C_n)$ is not surjective.
  - For $n = 2$, the two-point space $C_2$ is isosceles-free rather than isosceles-generated, and
    when the cross-copy distances $q_0, q_1$ are distinct and outside $\mathrm{Dist}(C_2)$, $D_2$
    is isosceles-free with $4$ singleton components rather than $2$ components.
  - For $n = 1$, $|\mathrm{Aut}(C_1)| = 1$, so $\rho$ is trivially surjective.
- **Compiling witnesses**:
  - `Papers.arxiv_2305_03163.CycleSpace.not_isIsoscelesGenerated_two` in
    [DihedralDouble.lean](Papers/arxiv_2305_03163/DihedralDouble.lean).
  - `Papers.arxiv_2305_03163.DihedralDoubleSpace.fintype_card_quotient_isoGenSetoid_two` in
    [DihedralDouble.lean](Papers/arxiv_2305_03163/DihedralDouble.lean).
- **Sharpened statements proved**:
  - `CycleSpace.isIsoscelesGenerated` ($n \ne 2$),
    `DihedralDoubleSpace.fintype_card_quotient_isoGenSetoid` ($n \ne 2$),
    `DihedralDoubleSpace.not_surjective_componentRestrictHom` ($n \ge 3$), and
    `DihedralDoubleSpace.not_isBooleanMetricSpace` ($n \ge 3$).

---

### Scope Clarification: Bisectors in Banach Spaces

- **Source location**: Section 3 Polish-space example (`arXiv:2305.03163`, `main.tex` lines
  556–563).
- **Note**: Line 562 lists a general separable Banach space among spaces in which spheres and
  bisectors of distinct points are nowhere dense. In non-strictly-convex Banach spaces such as
  $\ell_\infty^2 = \mathrm{Fin}\;2 \to \mathbb{R}$, the bisector of distinct points can have
  nonempty interior: for example, `not_isNowhereDense_bisector_fin_two` in
  [IsoscelesFreePolish.lean](Papers/arxiv_2305_03163/IsoscelesFreePolish.lean) shows that `bisector ![1, 1] ![1, -1]`
  contains the open unit ball around `(4, 0)`. Spheres in nontrivial real normed spaces
  (`isNowhereDense_sphere`) and bisectors of distinct points in strictly convex real normed spaces
  (`isNowhereDense_bisector`) are proved nowhere dense, yielding dense countable strongly rigid
  (hence isosceles-free) subspaces in all nontrivial separable strictly convex real normed and
  Banach spaces (`exists_dense_stronglyRigid_countable_strictConvex`) and in $\mathbb{R}^d$ for
  $d \ge 1$ (`exists_dense_stronglyRigid_countable_euclideanSpace`).

## Source & Attribution

- **Title**: *Homogeneous isosceles-free spaces*
- **Author(s)**: Christian Bargetz, Adam Bartoš, Wiesław Kubiś, Franz Luggin
- **Copyright**: Copyright © 2023 Christian Bargetz, Adam Bartoš, Wiesław Kubiś, Franz Luggin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.03163 (`arXiv:2305.03163v3`); DOI: https://doi.org/10.1007/s13398-024-01587-y; Rev. R. Acad. Cienc. Exactas Fís. Nat. Ser. A Mat. RACSAM 118 (2024), no. 3, Paper No. 118
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete Lean 4 formalization of Sections 2–6 of *Homogeneous isosceles-free spaces* (`arXiv:2305.03163`, `main.tex`), organized inside `namespace Papers.arxiv_2305_03163` and exported via [Papers/arxiv_2305_03163/](Papers/arxiv_2305_03163/).

All definitions, constructions, lemmas, propositions, theorems, corollaries, diagrams, and concrete examples across Sections 2–6 are formalized and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external axioms and zero `sorry`s. Five localized statement discrepancies in `arXiv:2305.03163` are recorded with compiling counterexamples and sharpened hypotheses in `## Formalization Notes`, along with a scope clarification for Section 3 bisectors in non-strictly-convex Banach spaces (`IsoscelesFreePolish.lean`).

## Section-to-Module Mapping

| Source Section (`main.tex`) | Module | Mathematical Content & Key Declarations |
|:--- |:--- |:--- |
| §2 (`L213–286`) | [Homogeneity.lean](Papers/arxiv_2305_03163/Homogeneity.lean) | $n$-homogeneity (`IsHomogeneousOfDegree`), ultrahomogeneity (`IsUltrahomogeneous`), unique homogeneity, quasi-invariant subspaces (`IsQuasiInvariant`), $6$-point $n=1$ counterexample |
| §2 (`L288–347`) | [ProductAndCycle.lean](Papers/arxiv_2305_03163/ProductAndCycle.lean) | $\ell_1$-products (`WithLp 1 (X × Y)`), homogeneity of products under injective distance addition (`withLpProd_isHomogeneousOfDegree_iff`), cycle spaces `CycleSpace n` |
| §3 (`L349–448`) | [IsoscelesFree.lean](Papers/arxiv_2305_03163/IsoscelesFree.lean) | `IsIsoscelesFree`, zero-dimensionality (`IsIsoscelesFree.zeroDimensionalSpace`, `IsIsoscelesFree.smallInductiveDimension_le_zero`), unique $2$-homogeneity equivalence, Boolean isometry group, cardinality $2^m$ |
| §3 (`L450–554`) | [FiniteIsoscelesFreeExamples.lean](Papers/arxiv_2305_03163/FiniteIsoscelesFreeExamples.lean) | $4$-point homogeneous isosceles-free space (`FourPointTriangleSpace`) and $6$-point non-$1$-homogeneous isosceles-free space (`HexagonSpace`) |
| §3 (`L556–607`) | [IsoscelesFreePolish.lean](Papers/arxiv_2305_03163/IsoscelesFreePolish.lean) | Dense countable strongly rigid subspaces in separable spaces and strictly convex Banach spaces (`exists_dense_stronglyRigid_countable_strictConvex`), extension operators (`IsExtensionOperator`) |
| §3 (`L614–705`) | [AmalgamationProperties.lean](Papers/arxiv_2305_03163/AmalgamationProperties.lean) | `HasWAP`, `HasJEP`, failure of `(WAP)` for finite isosceles-free spaces (`not_hasWAP_finite_isoscelesFree`) and dense-subgroup subclasses (`not_hasWAP_finite_isoscelesFree_sub_dense`) |
| §4 (`L708–794`) | [BooleanMetric.lean](Papers/arxiv_2305_03163/BooleanMetric.lean) | `IsBooleanMetricSpace`, invariant metrics, displacement norm on `BooleanAut X`, Abelian automorphism characterization |
| §4 (`L796–860`) | [Z2Normable.lean](Papers/arxiv_2305_03163/Z2Normable.lean) | `FinsetVec I`, `Z2NormedSpace I`, `IsZ2Normable`, equivalences relating Booleanity, $\mathbb{Z}_2$-normability, $2$-homogeneity, and isosceles-freeness |
| §4 (`L863–902`) | [AdditiveZ2Norms.lean](Papers/arxiv_2305_03163/AdditiveZ2Norms.lean) | Characterization of isosceles-free normed spaces, injective norms (`Z2NormedSpace.isIsoscelesFree_of_injective`), additive & monotone norms |
| §4 (`L904–910`) | [BinaryExpSpaces.lean](Papers/arxiv_2305_03163/BinaryExpSpaces.lean) | Binary-exponent spaces $X_m$ ($2^m$ points) and $X_\omega$, ultrahomogeneity and isosceles-freeness via binary sum uniqueness |
| §4 (`L912–939`) | [CantorSpaces.lean](Papers/arxiv_2305_03163/CantorSpaces.lean) | Dyadic Cantor completion `CantorPowTwo` ($2^{-n}$, Boolean and uniquely $1$-homogeneous, neither isosceles-free nor $2$-homogeneous) and ternary Cantor completion `CantorPowThree` ($3^{-n}$, compact complete ultrahomogeneous isosceles-free) |
| §4 (`L942–969`) | [IsometryLinearity.lean](Papers/arxiv_2305_03163/IsometryLinearity.lean) | $\mathbb{Z}_2$-linearity and affine isometries induced by isometric embeddings (`extensionLinearIsometry`, `toAffineIsometry`), non-monotone norm example |
| §1, §4 (`L209, L972–985`) | [TriangleSchemes.lean](Papers/arxiv_2305_03163/TriangleSchemes.lean) | $3$-point triangle spaces `TriangleSpace`, `classDistSet`, `IsHereditary`, `HasAP`, and `IsInAge` |
| §4 (`L987–1048`) | [AmalgamationClass.lean](Papers/arxiv_2305_03163/AmalgamationClass.lean) | Three-way equivalence for amalgamation closures and coherent schemes, uniqueness of closure and homogeneous limit (`isoscelesFree_amalgamation_class`), counterexamples |
| §4 (`L1057–1084`) | [SchemeAmalgamation.lean](Papers/arxiv_2305_03163/SchemeAmalgamation.lean) | Amalgamation criterion for distance schemes (`SchemeClass.hasAP_iff`) and $\mathbb{Z}_3 \times \mathbb{Z}_3$ affine-line non-coherent scheme |
| §5 (`L1087–1131`) | [InvariantDecompositions.lean](Papers/arxiv_2305_03163/InvariantDecompositions.lean) | `IsInvariantSetoid`, `autFixSubgroup`, `componentRestrictHom`, $3$-component counterexamples, singleton distances (`IsSingletonDist`, `singletonDistSet`) |
| §5 (`L1133–1260`) | [ComponentDecompositions.lean](Papers/arxiv_2305_03163/ComponentDecompositions.lean) | Isosceles-free (`isoFreeSetoid`) and isosceles-generated (`isoGenSetoid`) decompositions, $C_4$ example, structural properties for $2$ and $3+$ components |
| §5 (`L1230–1254`) | [DihedralDouble.lean](Papers/arxiv_2305_03163/DihedralDouble.lean) | Dihedral-double construction `DihedralDoubleSpace n` ($D_n$), non-surjectivity of `componentRestrictHom` ($n \ge 3$), $n = 2$ analysis |
| §5 (`L1263–1331`) | [IsoscelesFreeQuotient.lean](Papers/arxiv_2305_03163/IsoscelesFreeQuotient.lean) | Equivalence relation on `distSet X`, canonical isosceles-free quotient metric (`isoGenQuotientMetricSpace`), quotient homomorphism `isoGenQuotientAutHom` |
| §5 (`L1283–1289, L1332–1352`) | [QuotientSections.lean](Papers/arxiv_2305_03163/QuotientSections.lean) | Semidirect-product splitting (`semidirectProductMulEquivOfSection`, `exists_semidirectProduct_quotient`) and injective group sections from $\mathbb{Z}_2$-linear bases |
| §5 (`L1356–1439`) | [RainbowDuplicate.lean](Papers/arxiv_2305_03163/RainbowDuplicate.lean) | Rainbow duplicate construction `RainbowDuplicate X` ($X \times_r 2$), unique $1$-homogeneity, Boolean criterion, iterated singleton generation (`IsIteratedRainbowDuplicateOfSingleton`) |
| §5 (`L1410–1451`) | [RainbowExamples.lean](Papers/arxiv_2305_03163/RainbowExamples.lean) | Dihedral-double realization (`DihedralDoubleSpace.isometryEquiv_rainbowDuplicate`), Boolean/finite admissibility (`isAdmissible_of_isBooleanGroup`, `exists_rainbowDuplicate_dist_of_finite`), discrete example (`booleanRainbowSpace_example`) |
| §5 (`L1453–1551`) | [HomogeneousClassification.lean](Papers/arxiv_2305_03163/HomogeneousClassification.lean) | Two-component characterization (`exists_isometryEquiv_rainbowDuplicate_of_two_components`), trichotomy for $1$-homogeneous spaces (`homogeneous_one_cases`), and dichotomy for $2$-homogeneous spaces (`homogeneous_two_cases`) |
| §6 (`L1554–1642`) | [DistanceBounds.lean](Papers/arxiv_2305_03163/DistanceBounds.lean) | `distCard`, `deltaHom`, `deltaUltra`, singleton bound, $\delta(X) = n$ characterization, $\beta_n$ upper bound, odd-cardinality bound |
| §6 (`L1615–1713`) | [ExtremalConstructions.lean](Papers/arxiv_2305_03163/ExtremalConstructions.lean) | Extremal spaces $B_{m,k}$, $\Delta_\omega(n) = \Delta_2(n) = \beta_n$, separation via $D_n$, rainbow duplicates $E_{m,k}$, lower bound $\alpha_n \le \Delta_1(n)$ |
| §6 (`L1715–1816`) | [OneHomogBounds.lean](Papers/arxiv_2305_03163/OneHomogBounds.lean) | Prime-double identity $\Delta_1(2p) = 3k + 2$, general bound $\Delta_1(n) \le n - 2$ for non-powers-of-two $n \ge 7$, summary bullets and Table 1 |
| §6 (`L1822–1845`) | [CompleteGraphColorings.lean](Papers/arxiv_2305_03163/CompleteGraphColorings.lean) | Isosceles-generated reduction for non-powers-of-two (`deltaHom_one_le_max_isoGen`) and complete-graph coloring equivalence (`deltaHom_one_eq_sSup_topEdgeLabeling`) |

## Build and Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2305_03163'
lake exe axioms --module 'Papers.arxiv_2305_03163'
```
