# Extreme and Statistical Properties of Eigenvalue Indices of Simple Connected Graphs (`arXiv:2306.06860`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of *Extreme and statistical properties of eigenvalue indices of simple connected graphs* by Soňa Pavlíková, Daniel Ševčovič, and Jozef Širáň, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Extreme and statistical properties of eigenvalue indices of simple connected graphs*
- **Author(s)**: Soňa Pavlíková, Daniel Ševčovič, Jozef Širáň
- **Copyright**: Copyright © 2023 Soňa Pavlíková, Daniel Ševčovič, Jozef Širáň (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.06860 (`arXiv:2306.06860v1`); DOI: https://doi.org/10.1016/j.disc.2023.113635; *Discrete Mathematics*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every formalized theorem is proved inside `namespace Papers.arxiv_2306_06860` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms, stated on canonical `SimpleGraph`, `SimpleGraph.adjEigenvalues`, `SimpleGraph.energy`, `SimpleGraph.completeMultipartiteGraphFin`, `completeBipartiteGraph`, `SimpleGraph.completeEquipartiteMinusEdge`, `SimpleGraph.petersenGraph`, and `SimpleGraph.IsHyperenergetic` carriers.

- **Formalized mathematical results (Sections 1–2 and theoretical Section 3, `paper-clean.tex:76-468, 577-645`)**:
  - Spectral indices `lambdaPlus`, `lambdaMinus`, `spectralGap`, `spectralIndex`, and `spectralPower`, nonemptiness of positive and negative spectra, and isomorphism invariance (`Defs.lean`).
  - Proposition 1, Remark 1 (Esser–Harary comparison `m - m / k ≤ m - m_1`), Remark 2 (quotient eigenvector correspondence with `λ = 0` counterexample on `K_{2,2}`, complete bipartite/tripartite specializations, and `K_4`/`C_4` extremality) (`CompleteMultipartite.lean`).
  - Recalled classical eigenvalue bounds (`K_m`, `P_m`, Constantine–Hong–Powers lower bound), Powers' second-eigenvalue bound `-1 ≤ λ_2 ≤ ⌊m / 2⌋ - 1`, Proposition 2(a), Proposition 6 and Eq. (5) + `K_{m_1, m_1}^{-e}` specialization (Remark 4), Proposition 7, and Remark 5 (the Caporossi–Cvetković–Gutman–Hansen minimal energy bound) (`EigenvalueBounds.lean`).
  - Proposition 3 (`K_{m,m}^{-e}`), Proposition 4 (`K_{m,m}^{+e}`, repaired to `3 ≤ m` alongside the `m = 2` counterexample), Remark 3 (Fowler–Pisanski middle-eigenvalue bound, repaired to `4 ≤ m` even alongside the `K_{1,1}` counterexample), and Proposition 5 spectral-gap density (`PerturbationsAndDensity.lean`).
  - Proposition 2(b) (`m ≤ 7` sharp upper bound `2 * (m - 1)`, unique maximizer `K_m` for `m ≤ 6`, exact two maximizers `K_7` and `K_3 ∨ (K_2 ⊔ K_2)` with spectrum `{5, 1, -1, -1, -1, -1, -2}` for `m = 7`, noncomplete hyperenergetic family `K_{m-4} ∨ (K_2 ⊔ K_2)` showing no complete graph maximizes `spectralPower` for any `m ≥ 8`, and the three Figure 5 extremal graphs `maxPowerGraph8`, `maxPowerGraph9`, and `SimpleGraph.petersenGraphᶜ` with exact characteristic polynomials and Table 2 energies `14.3253...`, `5 + 4√2 + √41 ≈ 17.0600`, and `20`) (`SpectralPowerInertia.lean`, `ComplementInterlacing.lean`, `SmallGraphEnum7.lean`, `MaxSpectralPowerSmall.lean`, `SmallGraphEnergyCert.lean`, `MaxSpectralPower.lean`).
- **Scope boundary (descriptive numerical / catalog data)**:
  - Table 1 connected-graph counts `c_m` (`m ≤ 10`), the empirical exponential-quadratic approximation Eq. (1), Table 2 descriptive statistics (`E`, `σ`, skewness `S`, kurtosis `K`) across McKay's catalog, Figures 2–3 histograms, Figures 6–7 empirical `min Λ^{gap}`/`min Λ^{ind}` drawings, and exhaustive global optimality of the three Figure 5 graphs over all `11,117`, `261,080`, and `11,716,571` connected graphs on `m = 8, 9, 10` vertices are empirical dataset summaries not exhaustively enumerated in Lean.
- **Statement discrepancies**:
  - Proposition 4 (`paper-clean.tex:317-325`) requires `3 ≤ m`; at `m = 2`, `K_{2,2}^{+e}` has zero multiplicity `1` (not `0`), `0` solves the reduced cubic, and `λ_+ = (1 + √17) / 2 > 1`.
  - Remark 2 (`paper-clean.tex:212`) omits `λ ≠ 0` in the quotient eigenvector equivalence; at `λ = 0` for `K_{2,2}`, `0` is an adjacency eigenvalue not shared by the `2 × 2` quotient matrix.
  - Remark 3 (Fowler–Pisanski, `paper-clean.tex:329-331`) requires `4 ≤ m` (and evenness for integer `m / 2` indexing); at `m = 2` (`K_{1,1}`), `d = 1` and `λ_1 - λ_2 = 2 > 1 = √d`. See [Formalization Notes](#formalization-notes).

## Module Structure

| Module | Contents | Source (`paper-clean.tex`) |
| :--- | :--- | :--- |
| [Defs.lean](Papers/arxiv_2306_06860/Defs.lean) | Spectral index defs (`posSpectrum`, `negSpectrum`, `lambdaPlus`, `lambdaMinus`, `spectralGap`, `spectralIndex`, `spectralPower`) and graph families | L76–84, 317–321, 382–391 |
| [CompleteMultipartite.lean](Papers/arxiv_2306_06860/CompleteMultipartite.lean) | Proposition 1, Remark 1 (Esser–Harary comparison), Remark 2 (quotient correspondence + `K_{2,2}` `λ = 0` counterexample, `K_{m_1,m_2}`, `K_4`/`C_4`, tripartite cubic) | L142–220 |
| [EigenvalueBounds.lean](Papers/arxiv_2306_06860/EigenvalueBounds.lean) | Recalled bounds, Powers' `λ_2` bound, Proposition 2(a), Proposition 6 and Eq. (5), Remark 4, Proposition 7, Remark 5 (minimal energy bound) | L135, 229–246, 350–468, 639–645 |
| [PerturbationsAndDensity.lean](Papers/arxiv_2306_06860/PerturbationsAndDensity.lean) | Proposition 3 (`K_{m,m}^{-e}`), Proposition 4 (`K_{m,m}^{+e}`, `3 ≤ m`) + `m = 2` counterexample, Remark 3 (Fowler–Pisanski) + `K_{1,1}` counterexample, Proposition 5 density | L254–342 |
| [SpectralPowerInertia.lean](Papers/arxiv_2306_06860/SpectralPowerInertia.lean) | Spectral inertia bounds, true-twin `-1` multiplicity from `Gᶜ`, Koolen–Moulton inequalities | L232–233, 607 |
| [ComplementInterlacing.lean](Papers/arxiv_2306_06860/ComplementInterlacing.lean) | Compression to `(ℝ ∙ 1)ᗮ`, Poincaré separation, Frobenius trace, and `p = 2` Weyl inequality | L232–233, 607 |
| [SmallGraphEnum7.lean](Papers/arxiv_2306_06860/SmallGraphEnum7.lean) | Verified edge-inductive isomorphism classification `L₀..L₈` of `Fin 7` graphs with `≤ 8` edges | L232–233, 607 |
| [MaxSpectralPowerSmall.lean](Papers/arxiv_2306_06860/MaxSpectralPowerSmall.lean) | `m ≤ 6` energy characterization and `m = 7` complement edge-count reduction `3 ≤ e(Gᶜ) ≤ 8` | L232–233, 607 |
| [SmallGraphEnergyCert.lean](Papers/arxiv_2306_06860/SmallGraphEnergyCert.lean) | Exact `K_a ∨ (K_2 ⊔ K_2)` energy and degree-8 sum-of-squares trace certificate on `Fin 7` | L232–233, 582, 607 |
| [MaxSpectralPower.lean](Papers/arxiv_2306_06860/MaxSpectralPower.lean) | General-vertex Proposition 2(b) (`|V| ≤ 7` and `m ≥ 8`), `K_3 ∨ 2K_2` spectrum, Figure 5 graphs (`m = 8, 9, 10`) | L232–233, 577–609 |
| [Papers/arxiv_2306_06860/](Papers/arxiv_2306_06860/) | Root module re-exporting all submodules | — |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2306_06860
```

## Formalization Notes

### 1. Spectrum and Asymptotic Ordering of $K_{m,m}^{+e}$ at $m = 2$

- **Source location**: `arXiv:2306.06860` (`paper-clean.tex:317-325`), Proposition 4.
- **Summary of discrepancy**: Proposition 4 is stated for the $2m$-vertex graph $G_A = K_{m,m}^{+e}$ obtained from $K_{m,m}$ by adding one intra-part edge, without explicitly restricting $m \ge 3$. For $m \le 1$, each part has size at most $1$ so no intra-part edge exists. At $m = 2$, $K_{2,2}^{+e}$ is a connected $4$-vertex graph (order $2m = 4$) satisfying the stated construction, yet its spectrum differs from the general statement in three respects:
  1. Its characteristic polynomial is $X (X + 1) (X^2 - X - 4)$ (`charpoly_adjMatrix_completeBipartitePlusEdge_two`), so the zero eigenvalue has multiplicity $1$ rather than $2m - 4 = 0$.
  2. Evaluating the cubic equation $\lambda^2 (1 - \lambda) - m (m - 2 - m\lambda) = 0$ at $m = 2$ yields $-\lambda(\lambda^2 - \lambda - 4) = 0$, which has $\lambda = 0$ as a root rather than three nonzero roots satisfying $\lambda^{(3)} < -1 < 0 < \lambda^{(2)} < \lambda^{(1)}$.
  3. The least positive eigenvalue is $\lambda_+(K_{2,2}^{+e}) = (1 + \sqrt{17}) / 2 > 1$, so the bound $0 < \lambda^{(2)} < 1$ fails at $m = 2$ (and $K_{2,2}^{+e}$ has spectral gap $(3 + \sqrt{17})/2$).
- **Lean counterexample**: `Papers.arxiv_2306_06860.completeBipartitePlusEdge_two_counterexample` in [PerturbationsAndDensity.lean](Papers/arxiv_2306_06860/PerturbationsAndDensity.lean) verifies all of these properties simultaneously on the genuine graph `completeBipartitePlusEdge 2`.
- **Repaired formalization (`3 ≤ m`)**: Under the sharp hypothesis `3 ≤ m`, all conclusions of Proposition 4 hold and are proved in [PerturbationsAndDensity.lean](Papers/arxiv_2306_06860/PerturbationsAndDensity.lean) (`exists_roots_completeBipartitePlusEdgeCubic`, `lambdaMinus_completeBipartitePlusEdge`, `lambdaPlus_completeBipartitePlusEdge_isRoot`, `roots_charpoly_completeBipartitePlusEdge`, `lambdaPlus_completeBipartitePlusEdge_asymptotic_bound`, `lambdaPlus_completeBipartitePlusEdge_isBigO`, `tendsto_lambdaPlus_completeBipartitePlusEdge`, `tendsto_spectralGap_completeBipartitePlusEdge`, and `tendsto_spectralIndex_completeBipartitePlusEdge`).

### 2. Quotient Matrix Eigenvector Correspondence at $\lambda = 0$

- **Source location**: `arXiv:2306.06860` (`paper-clean.tex:212`), Remark 2.
- **Summary of discrepancy**: Remark 2 states that $\lambda$ is an eigenvalue of the adjacency matrix $A$ of $K_{m_1, \dots, m_k}$ if and only if $z = (\alpha_1, \dots, \alpha_k)^T \in \mathbb{R}^k$ is an eigenvector of the $k \times k$ quotient matrix $\mathscr{A}$ ($\mathscr{A}_{ij} = m_i$ for $i \ne j$, $\mathscr{A}_{ii} = 0$), omitting the hypothesis $\lambda \ne 0$ present in the proof of Proposition 1 (`paper-clean.tex:154`). Whenever $k < \sum_{i=1}^k m_i$, the adjacency matrix $A$ has $\lambda = 0$ as an eigenvalue of multiplicity $m - k \ge 1$, whereas $\mathscr{A}$ may be nonsingular; for $K_{2,2}$ ($p = [2, 2]$), $0$ is an adjacency eigenvalue of $K_{2,2}$ of multiplicity $2$, yet $\mathscr{A} = \left(\begin{smallmatrix} 0 & 2 \\ 2 & 0 \end{smallmatrix}\right)$ has no nonzero kernel vector.
- **Lean counterexample**: `Papers.arxiv_2306_06860.completeMultipartiteGraphFin_two_two_quotient_zero_counterexample` in [CompleteMultipartite.lean](Papers/arxiv_2306_06860/CompleteMultipartite.lean) proves that `completeMultipartiteGraphFin ![2, 2]` is connected with `0` as an adjacency eigenvalue and characteristic-polynomial root, while neither `(multipartiteQuotientMatrix ![2, 2])ᵀ` nor `multipartiteQuotientMatrix ![2, 2]` has a nonzero `0`-eigenvector.
- **Repaired formalization**: `isRoot_charpoly_completeMultipartiteGraphFin_iff_of_ne_zero` and `exists_adjEigenvalues_eq_iff_multipartitePsi_eq_one` include `lam ≠ 0`, while `isRoot_charpoly_completeMultipartiteGraphFin_iff_exists_mulVec` and `isRoot_charpoly_completeMultipartiteGraphFin_iff_exists_transpose_mulVec` include the `(lam = 0 ∧ k < ∑ i, p i)` branch for general `lam : ℝ` in [CompleteMultipartite.lean](Papers/arxiv_2306_06860/CompleteMultipartite.lean).

### 3. Middle-Eigenvalue Difference Bound for $K_{m_1, m_2}$ at $m < 4$

- **Source location**: `arXiv:2306.06860` (`paper-clean.tex:329-331`), Remark 3 (citing Fowler and Pisanski, 2010).
- **Summary of discrepancy**: Remark 3 states that for a complete bipartite graph $K_{m_1, m_2}$ of order $m = m_1 + m_2$ and average vertex degree $d$, one has $\lambda_{m/2} - \lambda_{1+m/2} \le \sqrt{d}$, without explicitly stating $m \ge 4$ (alongside evenness of $m$ for integer 1-based indexing of $\lambda_{m/2}$ and $\lambda_{1+m/2}$). At $m = 2$ with $m_1 = m_2 = 1$, $K_{1,1} \cong K_2$ is connected, bipartite, and of even order, with average degree $d = 1$ and eigenvalues $\lambda_1 = 1, \lambda_2 = -1$, yielding $\lambda_{m/2} - \lambda_{1+m/2} = 1 - (-1) = 2 > 1 = \sqrt{d}$. (Similarly, under integer floor indexing $\lfloor m/2 \rfloor$ at $m = 3$, $K_{1,2}$ has $d = 4/3$, $\lambda_1 = \sqrt{2}$, $\lambda_2 = 0$, and $\sqrt{2} - 0 > \sqrt{4/3}$.)
- **Lean counterexample**: `Papers.arxiv_2306_06860.completeBipartiteGraph_one_one_middle_eigenvalues_counterexample` in [PerturbationsAndDensity.lean](Papers/arxiv_2306_06860/PerturbationsAndDensity.lean) proves that `completeBipartiteGraph (Fin 1) (Fin 1)` is connected and bipartite of even order `2` with average degree `d = 1`, while `Real.sqrt d < λ_1 - λ_2` (so `¬ (λ_1 - λ_2 ≤ Real.sqrt d)`).
- **Repaired formalization (`4 ≤ m₁ + m₂`, `Even (m₁ + m₂)`)**: Under `1 ≤ m₁`, `1 ≤ m₂`, `4 ≤ m₁ + m₂`, and `Even (m₁ + m₂)`, both middle eigenvalues vanish and the inequality holds (`completeBipartiteGraph_middle_eigenvalues_sub_le_sqrt_avgDegree` in [PerturbationsAndDensity.lean](Papers/arxiv_2306_06860/PerturbationsAndDensity.lean)).
