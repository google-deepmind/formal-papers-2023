# Generalized Cartesian Symmetry Classes (`arXiv:2304.11917`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of *Generalized Cartesian Symmetry Classes* by Seyyed Sadegh Gholami and
Yousef Zamani (`arXiv:2304.11917v1`, 2023-04-24), verified under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical statement discrepancies found while formalizing Seyyed Sadegh
Gholami and Yousef Zamani, *Generalized Cartesian Symmetry Classes* (`arXiv:2304.11917v1`,
2023-04-24, `main.tex`).

### Missing non-vanishing hypothesis $V^{\mathfrak{X}}(G) \neq \{0\}$ in Theorem 3.2

- **Source location**: `main.tex`, lines 625–629
  (Section 3, Theorem 3.2).
- **Source statement**: For an irreducible unitary representation $\mathfrak{X}$ of $G \le S_m$
  over a unitary space $U$ and any $T \in \mathrm{End}(V)$, the source states that
  $K^{\mathfrak{X}}(T)^* = K^{\mathfrak{X}}(T^*)$ and that $K^{\mathfrak{X}}(T)$ is
  (a) normal, (b) unitary, (c) Hermitian, (d) skew-Hermitian, (e) positive semidefinite, or
  (f) positive definite if and only if $T$ has the corresponding property.
- **Note**: While the adjoint identity $K^{\mathfrak{X}}(T)^* = K^{\mathfrak{X}}(T^*)$ and
  all six forward implications ($T$ having the property $\implies K^{\mathfrak{X}}(T)$ having the
  property) hold unconditionally, all six converse implications fail when
  $V^{\mathfrak{X}}(G) = \{0\}$. In the source proof, parts (a)–(d) invoke Theorem 3.1
  (which explicitly assumes $V^{\mathfrak{X}}(G) \neq \{0\}$), and parts (e)–(f) choose an active
  orbit representative $j \in \bar{\mathcal{D}}$ so that $C_{\mathfrak{X}}(u_1 \otimes v_j^*) \neq 0$,
  which requires $\bar{\mathcal{D}} \neq \emptyset$ (equivalently $V^{\mathfrak{X}}(G) \neq \{0\}$
  when $\dim V > 0$).
- **Counterexample under all standing assumptions**: Take $m = 3$, $G = S_3$, $U = \mathbb{C}$,
  $\mathfrak{X} = \mathrm{sgn}$ (the 1-dimensional irreducible unitary sign representation), and
  $V = \mathbb{C}^2$. For each $p \in \{1, 2, 3\}$, the point stabilizer $G_p \le S_3$ contains a
  transposition, so $T_p = 0$ and therefore $V^{\mathrm{sgn}}(S_3) = \{0\}$. On the zero space
  $\{0\}$, the induced operator $K^{\mathrm{sgn}}(T) = 0$ is simultaneously normal, unitary,
  Hermitian, skew-Hermitian, positive semidefinite, and positive definite for every
  $T \in \mathrm{End}(\mathbb{C}^2)$, whereas the nilpotent shift $T(x_0, x_1) = (x_1, 0)$ satisfies
  none of those six properties.
- **Lean formalization**:
  - Unconditional forward results: `inducedOp_adjoint`, `isStarNormal_inducedOp`,
    `mem_unitary_inducedOp`, `isSelfAdjoint_inducedOp`, `isSymmetric_inducedOp`,
    `isSkewAdjoint_inducedOp`, `isPositive_inducedOp`, `isPositiveDefinite_inducedOp` in
    [InducedOperators.lean](Papers/arxiv_2304_11917/InducedOperators.lean).
  - Repaired equivalences under `symmClass X V ≠ ⊥`: `isStarNormal_inducedOp_iff`,
    `mem_unitary_inducedOp_iff`, `isSelfAdjoint_inducedOp_iff`, `isSymmetric_inducedOp_iff`,
    `isSkewAdjoint_inducedOp_iff`, `isPositive_inducedOp_iff`, `isPositiveDefinite_inducedOp_iff`
    in [InducedOperators.lean](Papers/arxiv_2304_11917/InducedOperators.lean).
  - Compiling counterexamples (`signRepS3`, `shiftOp`, `symmClass_signRepS3_eq_bot`,
    `erratum_normal_counterexample`, `erratum_unitary_counterexample`,
    `erratum_hermitian_counterexample`, `erratum_skewAdjoint_counterexample`,
    `erratum_isPositive_counterexample`, `erratum_isPositiveDefinite_counterexample`) in
    [Examples.lean](Papers/arxiv_2304_11917/Examples.lean).

## Source & Attribution

- **Title**: *Generalized Cartesian Symmetry Classes*
- **Author(s)**: Seyyed Sadegh Gholami, Yousef Zamani
- **Copyright**: Copyright © 2023 Seyyed Sadegh Gholami, Yousef Zamani (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11917 (`arXiv:2304.11917v1`); arXiv math.RT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes all definitions, constructions, lemmas, theorems, and corollaries proved in
  Sections 1–3 of `main.tex` under standard Lean axioms. Section 4
  of `main.tex` poses open research problems without proof and lies outside the proved scope.
- **Statement Discrepancy & Repair**: In Theorem 3.2 (Section 3), the converse implications of the
  characterization of normal, unitary, Hermitian, skew-Hermitian, positive semidefinite, and
  positive definite induced operators $K^{\mathfrak{X}}(T)$ require the non-vanishing hypothesis
  $V^{\mathfrak{X}}(G) \neq \{0\}$ (just as the preceding Theorem 3.1 does). In
  [InducedOperators.lean](Papers/arxiv_2304_11917/InducedOperators.lean), all forward implications and the adjoint identity
  are proved unconditionally, while the equivalences include `symmClass X V ≠ ⊥`; compiling
  counterexamples for $V^{\mathfrak{X}}(G) = \{0\}$ are given in [Examples.lean](Papers/arxiv_2304_11917/Examples.lean) and
  documented in `## Formalization Notes`.

## Module Map

| File | Contents |
|:--- |:--- |
| [Papers/arxiv_2304_11917/](Papers/arxiv_2304_11917/) | Top-level barrel module re-exporting all submodules |
| [Preliminaries.lean](Papers/arxiv_2304_11917/Preliminaries.lean) | Generalized trace $\mathrm{Tr}_{\mathfrak{X}}(A)$, Cartesian permutations $Q(\sigma)$, symmetrizer $C_{\mathfrak{X}}$, symmetry class $V^{\mathfrak{X}}(G)$, inner product & equality criterion, permutation shift, stabilizer projections $T_p$ |
| [OrbitDecomposition.lean](Papers/arxiv_2304_11917/OrbitDecomposition.lean) | Standard Cartesian vectors $e_{ij}$, transporter operators $T_{sj}$, inner products and norms of $C_{\mathfrak{X}}(u_k \otimes e_{ij})$, index sets $\Omega_k, \Omega$, transversals $\mathcal{D}, \bar{\mathcal{D}}$, cyclic subspaces $V_{ij}^{\mathfrak{X}}(G)$, row subspaces $V_i^{\mathfrak{X}}(G)$, orthogonal direct sum decompositions |
| [SymmetryClass.lean](Papers/arxiv_2304_11917/SymmetryClass.lean) | Dimension formula $\dim V_{ij}^{\mathfrak{X}}(G) = [\chi|_{G_j}, 1_{G_j}]$, explicit basis indexed by $\hat{\mathcal{D}}$, symmetry class dimension formulas, `IsOBRepresentation` and orthogonal basis theorem for 1-dimensional unitary representations |
| [InducedOperators.lean](Papers/arxiv_2304_11917/InducedOperators.lean) | Cartesian power map $\times^m T$, induced operator $K^{\mathfrak{X}}(T)$, injectivity, invertibility, adjoint identity, operator-class equivalences (repaired with $V^{\mathfrak{X}}(G) \neq \{0\}$), Loewner order monotonicity, rank and determinant formulas |
| [Examples.lean](Papers/arxiv_2304_11917/Examples.lean) | Joint non-vacuity witness (`stdRepS3` on $\mathbb{C}^2$), nontrivial 1-dimensional o.b.-representation witness (`trivRepS3`), and counterexamples (`signRepS3`, `shiftOp`) for Theorem 3.2 |
