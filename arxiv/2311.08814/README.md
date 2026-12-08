# The Quotient Spaces of Topological Groups with a $q$-Point

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Li-Hong Xie, Hai-Hua Lin, and Piyu Li, *The quotient spaces of topological groups with a $q$-point* (`arXiv:2311.08814v1`, submitted 2023-11-15), under `namespace Papers.arxiv_2311_08814`.

## Formalization Notes

The following two statement discrepancies were identified while formalizing Li-Hong Xie, Hai-Hua Lin, and Piyu Li, *The quotient spaces of topological groups with a $q$-point* (`arXiv:2311.08814v1`), and are accompanied by compiling counterexamples and amended statements in the Lean development.

### 1. Neutrality Hypothesis in Remark 1(2) and Remark 2(1)

- **Source location**: `main.tex`, Section 3, Remark 1(2) (lines 288–289) and Remark 2(1) (lines 301–302).
- **Note**: Remark 1(2) states that when $H = \{e\}$ and $K$ is closed in a topological group $G$, $\mathscr{B}_{K \backslash G}^r$ is a base for a separated right uniformity $\mathcal{U}_{K \backslash G}^r$ inducing the quotient topology on $K \backslash G$ (with a typographical $G/H$ at line 288). Symmetrically, Remark 2(1) states that when $K = \{e\}$ and $H$ is closed in $G$, $\mathscr{B}_{G/H}^l$ is a base for a separated left uniformity $\mathcal{U}_{G/H}^l$ inducing the quotient topology on $G/H$. Both assertions require the closed subgroup ($K$ in Remark 1(2), $H$ in Remark 2(1)) to be **neutral** (`IsNeutralSubgroup`), which is needed both for the base halving axiom $(BU2)$ in Theorems 3.4 and 3.5 and for separation $(BU3)$.
- **Counterexample**: Let $G = \mathrm{Aff}_1(\mathbb{R}) \cong \mathbb{R} \rtimes \mathbb{R}$ (`Aff1Real` in `Papers/arxiv_2311_08814/DoubleCosetUniformity.lean`) be the connected, metrizable, Hausdorff affine group of transformations $u \mapsto e^t u + b$, and let $K = \{(0, t) : t \in \mathbb{R}\}$ (`aff1ScaleSubgroup`) be its closed scaling subgroup (`isClosed_aff1ScaleSubgroup`). For every symmetric open neighborhood $V \in \mathscr{N}_s(e)$, $K V K = G$ (`aff1ScaleSubgroup_mul_nhds_mul_eq_univ`), so `not_isNeutralSubgroup_aff1ScaleSubgroup` holds and both entourage bases collapse to the indiscrete singleton `{Set.univ}`:
  - `rightDoubleCosetBase_aff1ScaleSubgroup_bot` and `leftDoubleCosetBase_bot_aff1ScaleSubgroup` show that both bases equal `{Set.univ}`.
  - `sInter_rightDoubleCosetBase_aff1ScaleSubgroup_bot_ne_diagonal` and `sInter_leftDoubleCosetBase_bot_aff1ScaleSubgroup_ne_diagonal` show that neither uniformity is separated.
  - `inducedTopOfDiagUniformity_aff1ScaleSubgroup_right_ne` and `inducedTopOfDiagUniformity_aff1ScaleSubgroup_left_ne` show that neither induced topology equals the quotient topology.
- **Formalization**: Assuming `IsNeutralSubgroup K` (respectively `IsNeutralSubgroup H`) alongside closedness yields both compatibility with the quotient topology and separation (`isSeparatedDiagUniformity_rightCosetRightUniformity` and `isSeparatedDiagUniformity_quotientGroupLeftUniformity` in `Papers/arxiv_2311_08814/DoubleCosetUniformity.lean`).

### 2. Surjectivity Hypothesis in the Forward Direction of Proposition 4.10

- **Source location**: `main.tex`, Section 4, Proposition 4.10 (lines 482–491).
- **Note**: Proposition 4.10 states that if $f : X \to Y$ is an open and strongly sequentially perfect mapping, then $X$ is a strong $q$-space if and only if $Y$ is a strong $q$-space. The backward implication ($Y$ is a strong $q$-space $\implies X$ is a strong $q$-space) holds for every strongly sequentially perfect map (`isStrongQSpace_of_isStronglySeqPerfectMap` and `isStrongQSpace_of_isOpenMap_isStronglySeqPerfectMap` in `Papers/arxiv_2311_08814/PointSetMappings.lean`). However, the forward implication ($X$ is a strong $q$-space $\implies Y$ is a strong $q$-space) fails unless $f$ is surjective (`Function.Surjective f`), since an open non-surjective map gives no control over points in $Y \setminus f(X)$.
- **Counterexample**: Let $Y = \mathrm{Unit} \oplus 2^{\mathcal{P}(\mathbb{N}) \times 2^{\mathbb{N}}}$ (`Unit ⊕ UncountableCantorCube` in `Papers/arxiv_2311_08814/PointSetMappings.lean`) and let $f = \mathrm{Sum.inl} : \mathrm{Unit} \to Y$. Then `Unit` and $Y$ are compact Hausdorff spaces, $f$ is continuous, open, closed, and strongly sequentially perfect (every fiber $f^{-1}(F)$ is a subset of `Unit`, hence sequentially compact), `Unit` is a strong $q$-space, and $Y$ is not a strong $q$-space (`not_isStrongQSpace_unit_sum_uncountableCantorCube`, witnessed by `counterexample_open_stronglySeqPerfect_not_strongQSpace`).
- **Formalization**: Adding `Function.Surjective f` yields the full equivalence `isStrongQSpace_iff_of_isOpenMap_isStronglySeqPerfectMap_surjective` in `Papers/arxiv_2311_08814/PointSetMappings.lean`, which suffices for the quotient map $G \to M$ in Corollary 4.11 (`isStrongQSpace_iff_isOpenStronglySeqPerfectPreimageOfMetrizable`).

## Source & Attribution

- **Title**: *The quotient spaces of topological groups with a $q$-point*
- **Author(s)**: Li-Hong Xie, Hai-Hua Lin, Piyu Li
- **Copyright**: Copyright © 2023 Li-Hong Xie, Hai-Hua Lin, Piyu Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.08814 (`arXiv:2311.08814v1`); arXiv math.GN (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, propositions, lemmas, theorems, corollaries, and remarks in Sections 1–5 of `arXiv:2311.08814v1` are formalized and proved in Lean 4 strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), without assuming `T2Space` on the ambient topological group $G$ in the quotient theorems. Two minor missing hypotheses in secondary remarks/propositions (neutrality in Remark 1(2) and Remark 2(1), and surjectivity in the forward direction of Proposition 4.10) are documented with compiling counterexamples and amended statements in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2311_08814/`](Papers/arxiv_2311_08814/): Root umbrella importing all formalization modules.
- [`UniformityPrelims.lean`](Papers/arxiv_2311_08814/UniformityPrelims.lean): Relation operations, diagonal entourages $\mathcal{D}_X$, uniformities and bases (Proposition 2.1), induced topologies and `UniformSpace` correspondence (Theorem 2.2), countable-base metrization criteria (Theorem 2.3), right and double coset spaces, and right/left double coset entourages $E_V^r, E_V^l$.
- [`PointSetMappings.lean`](Papers/arxiv_2311_08814/PointSetMappings.lean): Countable and strongly countable neighborhood bases, feathered topological groups, $G_\delta$-points, perfect / quasi-perfect / sequentially perfect / strongly sequentially perfect mappings, $q$- / strict $q$- / strong $q$-points and spaces, relative pseudocompactness, Lemma 4.2, Proposition 4.6, Lemma 4.8, Proposition 4.10 (with non-surjective counterexample), Proposition 4.12, and Proposition 4.14.
- [`DoubleCosetUniformity.lean`](Papers/arxiv_2311_08814/DoubleCosetUniformity.lean): Neutral and strongly neutral subgroups, closedness of products and coset projections (Proposition 3.1, Corollary 3.2), openness and regularity of double coset spaces (Proposition 3.3), right and left double coset uniformities (Theorems 3.4 and 3.5), and one-sided coset uniformities (Remarks 1 and 2, with the `Aff1Real` counterexample).
- [`DoubleCosetMetrization.lean`](Papers/arxiv_2311_08814/DoubleCosetMetrization.lean): Quotient projections $q_K : G / H \to K \backslash G / H$ (Proposition 3.6), pseudometrizability and metrizability of double coset spaces (Proposition 3.7, Corollary 3.8), and metrization of quotient spaces of neutral subgroups (Theorem 5.1, Corollary 5.2).
- [`QSpaceQuotients.lean`](Papers/arxiv_2311_08814/QSpaceQuotients.lean): Shrinking symmetric open neighborhood sequences, Lemma 4.1, feathered quotient theorem (Theorem 1.1), and quotient characterizations for topological groups with a $q$-point (Theorem 4.3, Corollary 4.4 / Theorem 1.2), strict $q$-point (Theorem 4.5, Corollary 4.7 / Theorem 1.4), and strong $q$-point (Theorem 4.9, Corollary 4.11 / Theorem 1.3).
- [`PseudocompactAndGDelta.lean`](Papers/arxiv_2311_08814/PseudocompactAndGDelta.lean): Right precompactness and neutrality of relatively pseudocompact subgroups, quotient characterization for topological groups with a pseudocompactness point (Theorem 4.13, Corollary 4.15), and $G_\delta$-point metrization equivalences (Corollaries 5.3, 5.4, and 5.5).
- `## Formalization Notes`: Formalization notes and compiling counterexamples for omitted hypotheses in Remark 1(2)/Remark 2(1) and Proposition 4.10.
