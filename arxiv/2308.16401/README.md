# Optimality and Constructions of Spanning Bipartite Block Designs (`arXiv:2308.16401v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Optimality and Constructions of Spanning Bipartite Block Designs* by Shoko Chisaki, Ryoh Fuji-Hara, and Nobuko Miyamoto (`arXiv:2308.16401v1`).

## Formalization Notes

The notes below record two typographical statement discrepancies encountered while formalizing `SBBD.tex` (`arXiv:2308.16401v1`, submitted 2023-08-30).

---

### 1. Omitted Factor $\eta$ in the Block Count of the First Theorem of Section 4.2

- **Source location**: `SBBD.tex`, lines 852–855 (`arXiv:2308.16401v1`), Section 4.2 (*Regular and semi-regular SBBD*), first Theorem (unlabelled).
- **Compiled source statement**:
  > If there is a $(v, k, \lambda)$-BIBD with $b$ blocks and an ordered design $OD_\eta(b, b)$ then there exist a semi-regular $\mathrm{SBBD}(b, v, b^2 - b \, ; \, \Lambda)$, where $\Lambda = (\eta r(b - 1), \eta \lambda(b - 1), \eta r(r - 1), \eta(r^2 - \lambda))$.
- **Note**:
  By the definition of an ordered design (`SBBD.tex`, lines 610–619), an array $OD_\eta(b, b)$ has $N = \eta(b^2 - b)$ rows, and the general $(r, \lambda)$-design construction in Section 4.1 (, `SBBD.tex`, lines 700–705) accordingly produces $N = \eta(b^2 - b)$ blocks. In the Section 4.2 theorem statement, the co-occurrence tuple $\Lambda$ retains the general index $\eta$, whereas the third parameter in $\mathrm{SBBD}(b, v, b^2 - b \, ; \, \Lambda)$ writes $b^2 - b$ (corresponding to the $\eta = 1$ prime-power specialization immediately below) instead of $\eta(b^2 - b)$.
  - For any incomplete $(v, k, \lambda)$-BIBD with $b$ blocks and any $\eta \ge 2$, double-counting edge incidences across a $(k, r)$-semi-regular $\mathrm{SBBD}(b, v, N; \Lambda)$ forces $N \cdot b k = \mu \cdot b v = \eta r(b - 1) \cdot b v = \eta(b^2 - b) \cdot b k$, so $N = b^2 - b$ cannot hold.
  - Even without prescribing semi-regular degrees, taking the Fano plane $(7, 3, 1)$-BIBD ($v = 7, b = 7, r = 3, k = 3, \lambda = 1$, listed in the first row of Table 1 in `SBBD.tex`, line 883) together with an ordered design $OD_3(7, 7)$ ($\eta = 3$, obtained by stacking three copies of $OD_1(7, 7)$) yields $\mu = \eta r(b - 1) = 3 \cdot 3 \cdot 6 = 54 > 42 = 7^2 - 7$. Because each edge can appear at most $N$ times across $N$ blocks, no $\mathrm{SBBD}^*$ (and hence no $\mathrm{SBBD}$) with $N = 42$ blocks and $\mu = 54$ exists.
- **Formal counterexamples (`Papers/arxiv_2308_16401/BIBDConstruction.lean`)**:
  - `Papers.arxiv_2308_16401.not_exists_semiRegularSBBD_unscaled_of_two_le_eta`: proves that for any incomplete $(v, k, \lambda)$-BIBD with $b$ blocks and any $\eta \ge 2$, no $(k, r)$-semi-regular $\mathrm{SBBD}$ exists with block count $b^2 - b$ and parameter tuple $\Lambda = (\eta r(b - 1), \eta \lambda(b - 1), \eta r(r - 1), \eta(r^2 - \lambda))$.
  - `Papers.arxiv_2308_16401.fano_unscaled_sbbd_counterexample`: exhibits the symmetric incomplete $(7, 3, 1)$-BIBD (`fanoBlocks`, $b = 7$) and an explicit ordered design $OD_3(7, 7)$, and proves that neither an $\mathrm{SBBD}^*$ nor an $\mathrm{SBBD}$ exists with parameters $(7, 7, 7^2 - 7; (54, 18, 18, 24))$.
- **Amended statement (`Papers/arxiv_2308_16401/BIBDConstruction.lean`)**:
  - `Papers.arxiv_2308_16401.isSemiRegularSBBD_constructedBlocks_of_bibd` and `Papers.arxiv_2308_16401.exists_semiRegularSBBD_of_bibd_and_orderedDesign`: replace $b^2 - b$ with $\eta(b^2 - b)$, proving the existence and A-optimality of a $(k, r)$-semi-regular $\mathrm{SBBD}(b, v, \eta(b^2 - b); \Lambda)$. For $\eta = 1$, $\eta(b^2 - b) = b^2 - b$ recovers the prime-power corollaries verbatim (`exists_semiRegularSBBD_of_bibd_isPrimePow` and `exists_regularSBBD_of_symmetricBIBD_isPrimePow`).

---

### 2. Outer Kronecker Matrix Order in the Final Example of Section 4.1

- **Source location**: `SBBD.tex`, lines 840–844 (`arXiv:2308.16401v1`), Section 4.1, final Example (unlabelled).
- **Compiled source display**:
  Line 840 states that the $12 \times 12$ design matrix $X = (X_1 \mid X_2 \mid X_3 \mid X_4)$ constructed from the $(r = 3, \lambda = 2, v = 3, b = 4)$ design and $OD_1(4, 4)$ is an $\mathrm{SBBD}(4, 3, 12; (9, 6, 6, 7))$, followed on lines 842–843 by:
  $$X^t X = I_3 \otimes \begin{bmatrix} 9 & 6 & 6 \\ 6 & 9 & 6 \\ 6 & 6 & 9 \end{bmatrix} + (J_3 - I_3) \otimes \begin{bmatrix} 6 & 7 & 7 \\ 7 & 6 & 7 \\ 7 & 7 & 6 \end{bmatrix}.$$
- **Note**:
  Because $v_1 = s = 4$ and $v_2 = v = 3$, the design matrix $X$ has $v_1 v_2 = 12$ columns and $X^T X$ is a $12 \times 12$ matrix, whereas $I_3 \otimes (\cdots) + (J_3 - I_3) \otimes (\cdots)$ has size $9 \times 9$. The outer Kronecker factors should be $I_4$ and $J_4 - I_4$.
- **Formal verification (`Papers/arxiv_2308_16401/Constructions.lean`)**:
  - `Papers.arxiv_2308_16401.isSBBDWithParams_example48`, `Papers.arxiv_2308_16401.gram_example48`, and `Papers.arxiv_2308_16401.example48_gram_outer_dim`: verify that the constructed design is an $\mathrm{SBBD}(4, 3, 12; (9, 6, 6, 7))$ whose $12 \times 12$ information matrix equals $I_4 \otimes (9 I_3 + 6(J_3 - I_3)) + (J_4 - I_4) \otimes (6 I_3 + 7(J_3 - I_3))$, while $Fintype.card (\mathrm{Fin}\, 4 \times \mathrm{Fin}\, 3) = 12 \ne 9 = Fintype.card (\mathrm{Fin}\, 3 \times \mathrm{Fin}\, 3)$.

## Source & Attribution

- **Title**: *Optimality and Constructions of Spanning Bipartite Block Designs*
- **Author(s)**: Shoko Chisaki, Ryoh Fuji-Hara, Nobuko Miyamoto
- **Copyright**: Copyright © 2023 Shoko Chisaki, Ryoh Fuji-Hara, Nobuko Miyamoto (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.16401 (`arXiv:2308.16401v1`); arXiv math.CO (2023-08-30)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, properties, lemmas, theorems, corollaries, and concrete examples in `arXiv:2308.16401v1` (`SBBD.tex`) are formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axiomatized pillars or unproven hypotheses. All declarations are organized inside `namespace Papers.arxiv_2308_16401`:

1. **Spanning bipartite block designs and double completely symmetric information matrices** (Sections 1 and 2): subgraphs of complete bipartite graphs `completeBipartiteGraph V₁ V₂`, the spanning incidence condition, edge-pair co-occurrence parameters $\Lambda = (\mu, \lambda_{12}, \lambda_{21}, \lambda_{22})$, $(0, 1)$ design matrices $X = (X_1 \mid \cdots \mid X_{v_1})$, exact equivalences between subgraph conditions (i)–(v) and submatrix conditions (I)–(V), and the Kronecker information matrix decomposition
   $$X^T X = I_{v_1} \otimes \big(\mu I_{v_2} + \lambda_{12}(J_{v_2} - I_{v_2})\big) + (J_{v_1} - I_{v_1}) \otimes \big(\lambda_{21} I_{v_2} + \lambda_{22}(J_{v_2} - I_{v_2})\big).$$
2. **Variance balance and A-optimality** (Section 3): elementary and basic interaction contrasts spanning the $(v_1 - 1)(v_2 - 1)$-dimensional zero-row-and-column-sum subspace, orthogonal idempotent Kronecker decomposition $A_i \otimes B_j$ of $X^T X$ and its Moore–Penrose generalized inverse $(X^T X)^-$, Gauss–Markov minimum-variance unbiased linear estimation of estimable contrasts, variance balance of estimable $\mathrm{SBBD}^*$ designs with common contrast eigenvalue $\alpha = \mu - \lambda_{12} - \lambda_{21} + \lambda_{22}$, spectral structure on the semi-regular class $\Omega$, and A-optimality of semi-regular and regular SBBDs relative to $\Omega$.
3. **Combinatorial constructions and Table 1 benchmarks** (Section 4): constructions of $\mathrm{SBBD}^*$ and $\mathrm{SBBD}$ from $(r, \lambda)$-designs and ordered designs $\mathrm{OD}_\eta(s, b)$, existence of $\mathrm{OD}_1(q, q)$ for every prime power $q$ over finite fields, column-permutation and stacked-permutation invariance, Fisher's inequality $v \le b$ and parameter identities for incomplete $(v, k, \lambda)$-BIBDs, repaired construction of $(k, r)$-semi-regular A-optimal $\mathrm{SBBD}(b, v, \eta(b^2 - b); \Lambda)$ from $(v, k, \lambda)$-BIBDs and $\mathrm{OD}_\eta(b, b)$ (see `## Formalization Notes`), prime-power block-count corollaries, and concrete A-optimal SBBDs for the Fano $(7, 3, 1)$-BIBD, the infinite Paley prime-power family $q \equiv 3 \pmod 4$, and the non-symmetric $(7, 3, 7)$-BIBD with $b = 49$ blocks from Table 1.
4. **Multi-layer DropConnect sparsification** (Section 5): multi-layer bipartite connection masks formed from spanning bipartite blocks guarantee positive outgoing and incoming degrees at every node of every layer, preventing disconnected target nodes under layerwise edge sparsification.

## Section-to-Module Mapping

| Source Section (`SBBD.tex`) | Lean Module | Key Formalized Contents |
|:--- |:--- |:--- |
| Section 1 (Introduction), Section 2 (Spanning Bipartite Block Design), Section 5 (Application to Deep Learning) | `Papers/arxiv_2308_16401/Basic.lean` | `IsBipartiteBlock`, `IsSpanningBipartiteBlock`, `SBBDParams`, `IsSBBDStar`, `IsSBBD`, `designMatrix`, `lexDesignMatrix`, `HasMatrixSpanningCondition`, `HasMatrixGramConditions`, `IsMatrixSBBDStar`, `IsMatrixSBBD`, `completelySymmetricMatrix`, `doubleCompletelySymmetricMatrix`, `isMatrixSBBDStar_iff_gram_eq`, `example21Matrix`, `nonSpanningSBBDStarExample`, `sbbd_layerwise_sparsification_no_isolated_nodes` |
| Section 3.1 (Variance balanced) | `Papers/arxiv_2308_16401/Optimality.lean` | `elemContrastVec`, `IsBasicContrastVec`, `interactionSubspace`, `centeringProj`, `averagingProj`, `proj11`–`proj22`, `infoPseudoinverse`, `IsEstimable`, `gauss_markov_contrastEstimatorVariance`, `sbbdAlpha`–`sbbdDelta`, `IsMatrixSBBDStar.gram_spectral_decomp`, `IsMatrixSBBDStar.infoPseudoinverse_spectral_decomp`, `IsVarianceBalanced`, `IsMatrixSBBDStar.isVarianceBalanced` |
| Section 3.1 (Eigenvalue multiplicity corollary) and Section 3.2 (Optimality on semi-regular SBBD) | `Papers/arxiv_2308_16401/AOptimality.lean` | `interactionEigenvalues`, `IsMatrixSBBDStar.interactionEigenvalues_pos_and_const`, `aOptCriterion`, `IsAOptimumIn`, `IsSemiRegularBipartite`, `IsRegularBipartite`, `IsInClassOmega`, `IsInClassOmega.gram_invariant_and_eq_add_proj22`, `IsInClassOmega.interactionEigenvalues_pos_and_sum_eq`, `IsInClassOmega.isAOptimum_of_equal_eigenvalues`, `IsSemiRegularSBBD.isAOptimumIn_classOmega`, `regular33Matrix` |
| Section 4.1 (Construction using an $(r,\lambda)$-design and an ordered design) | `Papers/arxiv_2308_16401/Constructions.lean` | `IsRLambdaDesign`, `incidenceMatrix`, `IsRLambdaDesign.sum_row_vecMulVec_self`, `IsRLambdaDesign.sum_row_vecMulVec_all`, `IsOrderedDesign`, `IsOrthogonalArray`, `exists_isOrderedDesign_one_of_isPrimePow`, `constructedBlocks`, `constructedParams`, `isSBBDStarWithParams_constructedBlocks`, `isSBBDWithParams_constructedBlocks`, `IsMatrixSBBD.of_permutedDesignMatrix`, `IsMatrixSBBD.of_stackedPermutedDesignMatrix`, `example44OD`, `isSBBDWithParams_example48` |
| Section 4.2 (Regular and semi-regular SBBD) and Table 1 | `Papers/arxiv_2308_16401/BIBDConstruction.lean` | `IsIncompleteBIBD`, `IsSymmetricIncompleteBIBD`, `bibdReplication`, `IsIncompleteBIBD.le_card_blocks`, `isSemiRegularSBBD_constructedBlocks_of_bibd`, `not_exists_semiRegularSBBD_unscaled_of_two_le_eta`, `fano_unscaled_sbbd_counterexample`, `exists_semiRegularSBBD_of_bibd_isPrimePow`, `exists_regularSBBD_of_symmetricBIBD_isPrimePow`, `exists_fano_regular_aOptimal_sbbd`, `exists_paley_regular_aOptimal_sbbd`, `exists_sevenFoldFano_semiRegular_aOptimal_sbbd` |
| Top-level umbrella | `Papers/arxiv_2308_16401/` | Re-exports all modules above |
