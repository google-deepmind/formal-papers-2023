# Planted Bipartite Graph Detection (`arXiv:2302.03658`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Asaf Rotenberg, Wasim Huleihel, and Ofer Shayevitz, *Planted Bipartite
Graph Detection* (`arXiv:2302.03658` v2; *IEEE Transactions on Information Theory*, 2024, DOI:
https://doi.org/10.1109/tit.2024.3382228), verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

Formalization notes and statement discrepancies identified in the staged compiled LaTeX source
`main.tex` of Asaf Rotenberg, Wasim Huleihel, and Ofer Shayevitz,
*Planted Bipartite Graph Detection*, `arXiv:2302.03658` (*IEEE Transactions on Information Theory*,
2024, DOI: https://doi.org/10.1109/tit.2024.3382228). Each item below is accompanied by a compiling
counterexample on genuine random-graph carriers satisfying all standing assumptions of the paper,
together with the corresponding sharp amended statement proved under standard Lean axioms.

### 1. Log-Density Regime Upper Boundary $\beta = 2\alpha$ in Remark 1 (`main.tex`, lines 517–519)

- **Source location**: `main.tex`, Section 3, Remark 1
  (lines 517–519) and Section 4.3.2 (line 1258), in `arXiv:2302.03658`.
- **Note**: Remark 1 states that Part 2 of Theorem 3 (lines 504–505,
  establishing $\|\mathsf{L}_{n, \le \mathsf{D}}\|_{\mathcal{H}_0} = O(1)$ for every subpolynomial
  degree schedule $\mathsf{D} = n^{o(1)}$) and its sparse-regime proof hold when
  $p = \Theta(n^{-\alpha})$ and $q = \Theta(n^{-\beta})$ with $\alpha \le \beta \le 2\alpha$. At the
  upper endpoint $\beta = 2\alpha$, however, the Bernoulli $\chi^2$-divergence
  $\chi^2(p \| q) = (p - q)^2 / (q(1 - q))$ has order $\Theta(n^{\beta - 2\alpha}) = \Theta(1)$
  rather than decaying polynomially, so both the proof inequality $2\mathsf{D}^2 \chi^2(p \| q) < 1$
  (`main.tex`, line 1258) and subpolynomial-degree boundedness fail: for $\alpha = 1/2$,
  $\beta = 1 = 2\alpha$, $p_n = (\max(n, 1))^{-1/2}$,
  $q_n = \frac{1}{8}(\max(n, 1))^{-1}$,
  $k_{\mathrm{R}}(n) = k_{\mathrm{L}}(n) = \max(1, \lfloor n^{2/5} \rfloor)$, and
  $\mathsf{D}(n) = \lfloor (\log n)^2 \rfloor^2 = n^{o(1)}$, all standing and regime hypotheses hold
  ($1 \le k_{\mathrm{R}}, k_{\mathrm{L}}$, $k_{\mathrm{R}} + k_{\mathrm{L}} = o(n)$, and
  $\frac{1}{k_{\mathrm{R}} \wedge k_{\mathrm{L}}} \ll \chi^2(p_n \| q_n) \ll
  \frac{n^2}{k_{\mathrm{R}}^2 k_{\mathrm{L}}^2} \wedge
  \frac{n}{k_{\mathrm{R}}^2 \vee k_{\mathrm{L}}^2}$), yet $t \times t$ bicliques with
  $t = \lfloor (\log n)^2 \rfloor$ drive $\|\mathsf{L}_{n, \le \mathsf{D}(n)}\|_{\mathcal{H}_0} \to
  +\infty$.
- **Compiling counterexample**:
  `Papers.arxiv_2302_03658.counterexample_remark_logDensity_boundary` in
  `Papers/arxiv_2302_03658/ComputationalLowerBounds.lean`.
- **Sharp amended statement**: Under the strict upper inequality $0 < \alpha \le \beta < 2\alpha$,
  $\chi^2(p \| q) = O(n^{-(2\alpha - \beta)})$ decays polynomially and both directions of Theorem
  3(2) as well as Corollary 1(2) hold for all $\mathsf{D} = n^{o(1)}$
  (`Papers.arxiv_2302_03658.remark_log_density_upper` in
  `Papers/arxiv_2302_03658/LowDegreeUpperBounds.lean`, and
  `Papers.arxiv_2302_03658.remark_log_density` and
  `Papers.arxiv_2302_03658.corollary_gap_logDensity` in
  `Papers/arxiv_2302_03658/ComputationalLowerBounds.lean`). At the boundary $\beta = 2\alpha$ where
  $\chi^2(p \| q) = O(1)$, the dense-regime polylogarithmic schedule
  $\mathsf{D}(n) \le C (\log n)^{1 + \varepsilon}$ ($\varepsilon \in (0, 1)$) applies instead via
  `Papers.arxiv_2302_03658.lowDegreeHard_plantedBipartite_dense_of_chiSq_isBigO`.

### 2. Subsequence Behavior of the $\liminf$ Definition of $a_n \ll b_n$ (`main.tex`, line 317)

- **Source location**: `main.tex`, Section 1 Notation
  paragraph (line 317) and Section 3, Theorem 3 Part 1 (line 503), in
  `arXiv:2302.03658`.
- **Note**: Line 317 defines $a_n \ll b_n$ by $\liminf_{n \to \infty} \log_n a_n <
  \liminf_{n \to \infty} \log_n b_n$. Because $\liminf$ only constrains a single subsequence, an
  oscillating planted-size sequence such as $k_{\mathrm{R}}(n) = k_{\mathrm{L}}(n) =
  \max(1, \lfloor n^{3/4} \rfloor)$ for even $n$ and $1$ for odd $n$ (with $p_n = 3/4$,
  $q_n = 1/4$, $\mathsf{D}(n) = 1$) satisfies $1 \le k_{\mathrm{R}}, k_{\mathrm{L}}$,
  $k_{\mathrm{R}} + k_{\mathrm{L}} = o(n)$, and $\liminf_{n \to \infty} \log_n(k_{\mathrm{R}}^2 \vee
  k_{\mathrm{L}}^2) = 0 < 1 = \liminf_{n \to \infty} \log_n n$, while along even $n$ the degree-$1$
  likelihood ratio norm $\|\mathsf{L}_{n, \le 1}\|_{\mathcal{H}_0}$ diverges to $+\infty$ rather
  than remaining $O(1)$.
- **Compiling counterexample**:
  `Papers.arxiv_2302_03658.counterexample_liminfLogLt_dense` in
  `Papers/arxiv_2302_03658/ComputationalLowerBounds.lean`.
- **Sharp amended statement**: Modeling $a_n \ll b_n$ via uniform polynomial dominance
  $\exists \varepsilon > 0,\, a_n = O(n^{-\varepsilon} b_n)$
  (`Papers.arxiv_2302_03658.IsPolyLess` in `Papers/arxiv_2302_03658/Defs.lean`, matching the
  uniform exponent conditions $k_{\mathrm{R}} \le n^{1/2 - \varepsilon}$ used in the proofs on
  lines 1244, 1250, and 1408, while retaining `IsLiminfLogLt` and `IsPolyLess.isLiminfLogLt`) makes
  all polynomial-scale upper, lower, and converse bounds hold uniformly.

### 3. Bipartite Subgraph Inclusion Probability Formula (`main.tex`, lines 1201–1202 & 1381)

- **Source location**: `main.tex`, Section 4.3.1
  (lines 1201–1202) and Section 4.4 (line 1381), in `arXiv:2302.03658`.
- **Note**: For an unlabeled bipartite subgraph $\alpha_{\mathsf{Bip}}$ with part sizes
  $(v_{\mathrm{R}}, v_{\mathrm{L}})$, Section 4.3.1 (`main.tex`, lines 1201–1202) writes
  \[
    \mathbb{P}_{\mathsf{K}_{\mathcal{R}, \mathcal{L}}}(\alpha_{\mathsf{Bip}} \subseteq
    \mathsf{K}_{\mathcal{R}, \mathcal{L}}) =
    \frac{\binom{n - v_{\mathrm{R}}}{k_{\mathrm{R}} - v_{\mathrm{R}}}
      \binom{n - k_{\mathrm{R}} - v_{\mathrm{L}}}{k_{\mathrm{L}} - v_{\mathrm{L}}}}
      {\binom{n}{k_{\mathrm{R}}}\binom{n - k_{\mathrm{R}}}{k_{\mathrm{L}}}} =
    \frac{\binom{k_{\mathrm{R}}}{v_{\mathrm{R}}}\binom{k_{\mathrm{L}}}{v_{\mathrm{L}}}}
      {\binom{n}{v_{\mathrm{R}}}\binom{n - k_{\mathrm{R}}}{v_{\mathrm{L}}}}.
  \]
  Selecting the remaining $k_{\mathrm{R}} - v_{\mathrm{R}}$ vertices of $\mathcal{R}$ disjointly
  from the fixed $v_{\mathrm{L}}$ vertices destined for $\mathcal{L}$ requires $\binom{n -
  v_{\mathrm{R}} - v_{\mathrm{L}}}{k_{\mathrm{R}} - v_{\mathrm{R}}}$ (giving single-orientation
  denominator $\binom{n}{v_{\mathrm{R}}}\binom{n - v_{\mathrm{R}}}{v_{\mathrm{L}}}$), and an
  unlabeled bipartite edge set with $c$ connected components admits $2^c$ compatible ordered
  bipartitions into $(\mathcal{R}, \mathcal{L})$. For $n = 4$, $k_{\mathrm{R}} = 2$,
  $k_{\mathrm{L}} = 1$, and a single edge $e_0 = \{0, 1\}$, the exact inclusion probability is
  $1/3$, whereas the formula on lines 1201–1202 evaluates to $1/4 < 1/3$.
- **Compiling counterexample**:
  `Papers.arxiv_2302_03658.counterexample_bipartiteCoverProb_fin4` in
  `Papers/arxiv_2302_03658/ComputationalLowerBounds.lean`.
- **Sharp amended statement**: Decomposing `bipartiteCoverProb` over `compatibleBipartitions S`
  (of cardinality at most $2^{|S|}$, `card_compatibleBipartitions_le_two_pow`) with the exact
  single-bipartition hypergeometric ratio
  $\binom{k_{\mathrm{R}}}{|V_1|}\binom{k_{\mathrm{L}}}{|V_2|} /
  \bigl(\binom{n}{|V_1|}\binom{n - |V_1|}{|V_2|}\bigr)$
  (`bipartiteConfigs_filter_subset_div_card`, `bipartiteCoverProb_eq_sum_compatibleBipartitions`,
  and `bipartiteCoverProb_sq_le` in `Papers/arxiv_2302_03658/LowDegreeParseval.lean`) absorbs the
  orientation multiplicity into $4^{|S|}$ and proves Theorem 3 without altering any threshold
  exponent.

### 4. Lightly-Unbalanced Hard-Region Boundary in Figure 4 (`main.tex`, lines 601–602)

- **Source location**: `main.tex`, Section 3, Figure 4
  (lines 573–617, specifically TikZ paths on lines 601–602), in
  `arXiv:2302.03658`.
- **Note**: For the lightly-unbalanced scaling $k_{\mathrm{R}} = \Theta(n^\beta)$ and
  $k_{\mathrm{L}} = \Theta(n^{\frac{2}{3}\beta})$, the TikZ code in Figure 4 draws the boundary
  between the gray ("Statistically impossible") and red ("Hard") regions along the segment from
  $(0, 0)$ to $(2/3, 1/3)$ of slope $1/2$ ($\alpha = \frac{1}{2}\beta$). Under $k_{\mathrm{L}} =
  \Theta(n^{\frac{2}{3}\beta})$, however, the scan threshold $\chi^2(p \| q) \gg 1 / (k_{\mathrm{R}}
  \wedge k_{\mathrm{L}}) = \Theta(n^{-\frac{2}{3}\beta})$ gives $\alpha < \frac{2}{3}\beta$, which
  intersects both the degree line $\alpha = 2\beta - 1$ and the count line $\alpha = \frac{10}{3}\beta
  - 2$ at the common triple point $(\beta, \alpha) = (3/4, 1/2)$. At $(\beta, \alpha) = (7/10,
  43/100)$ (strictly above $\alpha = \frac{1}{2}\beta$, inside the region shaded gray in Figure 4),
  the scan test achieves strong detection while low-degree polynomials fail.
- **Compiling counterexample**:
  `Papers.arxiv_2302_03658.counterexample_figure4_hard_region` in
  `Papers/arxiv_2302_03658/PhaseDiagrams.lean`.
- **Sharp amended statement**: `Papers.arxiv_2302_03658.lightlyUnbalanced_triplePoint`,
  `lightlyUnbalanced_phaseDiagram_impossible`, `lightlyUnbalanced_phaseDiagram_hard`, and
  `lightlyUnbalanced_phaseDiagram_easy` in `Papers/arxiv_2302_03658/PhaseDiagrams.lean` prove the
  exact phase regions for $\beta_{\mathrm{L}} = \frac{2}{3}\beta$ meeting at $(\beta, \alpha) =
  (3/4, 1/2)$.

## Source & Attribution

- **Title**: *Planted Bipartite Graph Detection*
- **Author(s)**: Asaf Rotenberg, Wasim Huleihel, Ofer Shayevitz
- **Copyright**: Copyright © 2024 Asaf Rotenberg, Wasim Huleihel, Ofer Shayevitz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.03658 (`arXiv:2302.03658v2` v2, 2024-03-06); DOI: https://doi.org/10.1109/tit.2024.3382228; *IEEE Transactions on Information Theory* (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Formulation

- **Axiom footprint**: Every definition, lemma, theorem, corollary, and phase-diagram specialization
  across `Papers/arxiv_2302_03658/` and its supporting modules in
  `PaperLib/Statistics/LowDegree/` is proved under standard Lean axioms (`propext`,
  `Classical.choice`, `Quot.sound`) with zero custom axioms.
- **Canonical carriers**: Graphs are modeled as `SimpleGraph V` (specialized to `SimpleGraph (Fin n)`
  for asymptotic sequences), the Erdős–Rényi null distribution $\mathcal{G}(n, q)$ is
  `SimpleGraph.binomialRandomMeasure (Fin n) (q n)`, and the planted bipartite alternative
  $\mathcal{G}(n, k_{\mathrm{R}}, k_{\mathrm{L}}, p, q)$ is constructed via
  `SimpleGraph.inhomogeneousRandomMeasure` averaged uniformly over all
  $\binom{n}{k_{\mathrm{R}}}\binom{n - k_{\mathrm{R}}}{k_{\mathrm{L}}}$ disjoint pairs
  $(\mathcal{R}, \mathcal{L})$ (`plantedBipartiteMeasure`), together with its equivalence to the
  independent graph union $\tilde{\mathsf{G}} \cup \mathsf{K}^{p'}_{\mathcal{R}, \mathcal{L}}$ with
  $p' = (p - q) / (1 - q)$ (`fixedPlantedBipartiteMeasure_eq_map_sup_div`).
- **Open conjecture hypothesis in Corollary 1**: Conjecture 1 (`main.tex`, lines
  495–497, citing Hopkins 2018, Conjecture 2.2.4) is formalized once as the canonical `Prop`
  definition `SimpleGraph.HopkinsLowDegreeConjecture` in `PaperLib.Statistics.LowDegree.Conjecture`
  (incorporating the $\delta$-edge resampling operator `SimpleGraph.edgeResampleMeasure`, proved
  necessary in `PaperLib.Statistics.LowDegree.EulerianSharpness` via the Eulerian parity
  counterexample `SimpleGraph.not_forall_isLowDegreeHard_eulerian`) and is assumed only as an
  explicit `(hConj : SimpleGraph.HopkinsLowDegreeConjecture)` binder in Corollary 1.
  Using the affine resampling identity
  `edgeResampleMeasure_plantedBipartiteMeasure`, `corollary_gap_sparse` and
  `corollary_gap_logDensity` rule out polynomial-time strong detectors directly on
  `plantedBipartiteMeasure` throughout the sparse and repaired log-density ($0 < \alpha \le \beta <
  2\alpha$) regimes, `corollary_gap_dense` covers interior dense regimes ($p_n \le c_2 < 1$
  eventually), and `corollary_gap_dense_edgeResample` covers unrestricted $p_n \in [0, 1]$ (including
  $p_n = 1$) after $\delta$-edge resampling.
- **Statement discrepancies**: Four boundary and formula discrepancies in `main.tex` (the endpoint
  $\beta = 2\alpha$ in Remark 1, subsequence behavior of the $\liminf$ definition of $\ll$, the
  single-orientation/denominator formula in Section 4.3.1 (`main.tex`, lines 1201–1202), and the
  TikZ slope of the hard-region boundary in Figure 4) are documented with compiling genuine-carrier
  counterexamples and sharp amended theorems in `## Formalization Notes`.

## Module Overview

| Compiled Source (`main.tex`) | Lean Module | Main Formalized Results |
|:--- |:--- |:--- |
| Section 1, Definition 1 & eqs. (1)–(2) (lines 150–159); Section 2, Problem 1 & eq. (3) (lines 319–328); Section 3, eq. (4) (lines 351–354); Section 4.1, Neyman–Pearson & risk bound (lines 890–903) | `Papers/arxiv_2302_03658/Defs.lean` | `maxSubgraphDensity`, `maxSubgraphDensity_plantedBipartiteGraph`, `bipartiteConfigs`, `plantedBipartiteMeasure`, `edgeResampleMeasure_plantedBipartiteMeasure`, `testRisk`, `randTestRisk`, `optimalTestRisk`, `testRisk_neymanPearsonTest`, `half_lt_optimalTestRisk_of_probNormSq_lt_two`, `bernoulliChiSq`, `plantedGamma`, `IsPolyLess`, `IsLiminfLogLt`, `IsSubpolySeq` |
| Section 2, independent union model (line 320) & Definition 2 (lines 329–331) | `Papers/arxiv_2302_03658/Model.lean` | `AchievesStrongDetection`, `AchievesStrongDetectionDet`, `StrongDetectionImpossible`, `fixedPlantedBipartiteMeasure_eq_map_sup`, `fixedPlantedBipartiteMeasure_eq_map_sup_div`, `edgeIndicator`, `iIndepFun_edgeIndicator_inhomogeneousRandomMeasure` |
| Section 3, Theorem 1 (lines 355–372), eqs. (7) & (9) (lines 457, 468); Section 4.1 proof (lines 889–1015) | `Papers/arxiv_2302_03658/StatisticalLowerBounds.lean` | `card_inter_plantedBipartiteGraph`, `probNormSq_likelihoodRatio_plantedBipartiteMeasure`, `bipartiteConfigs_exp_mul_inter_le_doubleBinMGF`, `max_plantedGamma_div_le_cross`, `theorem_sparse_finite`, `theorem_sparse`, `dense_impossibility_of_polyLess`, `sparse_impossibility_of_bigO` |
| Section 3, eqs. (6a)–(6c) & Theorem 2 (lines 431–453); Section 4.2 proof (lines 1047–1133) | `Papers/arxiv_2302_03658/AlgorithmicUpperBounds.lean` | `scanStat`, `scanTest`, `countStat`, `countTest`, `maxDegStat`, `maxDegTest`, `testRisk_scanTest_le`, `testRisk_countTest_le`, `testRisk_maxDegTest_le`, `scanTest_risk_le_of_chiSq`, `countTest_risk_le_of_chiSq`, `maxDegTest_risk_le_of_chiSq` |
| Section 3, dense & sparse achievability eqs. (8) & (10) (lines 460–474) | `Papers/arxiv_2302_03658/AlgorithmicRegimes.lean` | `theorem_pdbs_scan`, `theorem_pdbs_count`, `theorem_pdbs_maxDeg`, `dense_scanTest_strongDetection`, `dense_maxDegTest_strongDetection_of_isPolyLess`, `sparse_scanTest_strongDetection`, `sparse_countTest_strongDetection`, `sparse_maxDegTest_strongDetection`, `sparse_strongDetection_of_min` |
| Section 3, Lemma 1 (lines 482–493); Section 4.3 Fourier–Walsh Parseval formula (lines 1136–1203) | `Papers/arxiv_2302_03658/LowDegreeParseval.lean` | `integral_le_probNorm_lowDegreeLikelihoodRatio`, `isGreatest_integral_unitSphere_lowDegree`, `existsUnique_maximizer_lowDegree`, `integral_graphChar_plantedBipartiteMeasure`, `probNormSq_lowDegreeLikelihoodRatio_plantedBipartite_bipartite`, `compatibleBipartitions`, `bipartiteCoverProb_sq_le` |
| Section 3, Theorem 3 (lines 500–506) & Remark 1 (lines 517–519) forward bounds; Section 4.3.1–4.3.2 (lines 1198–1341) | `Papers/arxiv_2302_03658/LowDegreeUpperBounds.lean` | `theorem_gap_dense_upper`, `theorem_gap_dense_upper_polylog`, `lowDegreeHard_plantedBipartite_of_chiSq_polyLess`, `theorem_gap_sparse_upper`, `remark_log_density_upper` |
| Section 3, Theorem 3 & Remark 1 converse bounds; Section 4.4 (lines 1377–1414) | `Papers/arxiv_2302_03658/LowDegreeConverse.lean` | `bipartiteCoverProb_singleton`, `starEdges`, `probNormSq_lowDegreeLikelihoodRatio_ge_singleEdge`, `probNormSq_lowDegreeLikelihoodRatio_ge_star_max`, `theorem_gap_converse_general`, `theorem_gap_dense_converse`, `theorem_gap_sparse_converse`, `theorem_gap_logDensity_converse` |
| Section 3, Conjecture 1 (lines 495–497) & Corollary 1 (lines 508–514); boundary counterexamples | `Papers/arxiv_2302_03658/ComputationalLowerBounds.lean` | `theorem_gap_dense`, `theorem_gap_sparse`, `remark_log_density`, `exists_edgeResample_preimage_plantedBipartite`, `corollary_gap_dense`, `corollary_gap_dense_edgeResample`, `corollary_gap_sparse`, `corollary_gap_logDensity`, `counterexample_remark_logDensity_boundary`, `counterexample_liminfLogLt_dense`, `counterexample_bipartiteCoverProb_fin4` |
| Section 1, Table 1 & Figure 2 (lines 166–181, 252–300); Section 3, Phase Diagrams & Figures 3–6 (lines 522–699) | `Papers/arxiv_2302_03658/PhaseDiagrams.lean` | `IsPolyScaledPDBS`, `exists_isPolyScaledPDBS`, `phaseDiagram_impossible`, `phaseDiagram_hard`, `phaseDiagram_easy`, `balanced_*`, `lightlyUnbalanced_*`, `counterexample_figure4_hard_region`, `moderatelyUnbalanced_*`, `extremelyUnbalanced_*`, `denseCompleteBipartite_*` |
| Reusable low-degree likelihood projection, Hopkins's conjecture, and Eulerian sharpness | `PaperLib/Statistics/LowDegree/{Basic,Conjecture,EulerianSharpness}.lean` | `MeasureTheory.probProj`, `SimpleGraph.lowDegreeLikelihoodRatio`, `SimpleGraph.edgeResampleMeasure`, `SimpleGraph.HopkinsLowDegreeConjecture`, `SimpleGraph.not_forall_isLowDegreeHard_eulerian` |
| Root export | `Papers/arxiv_2302_03658/` | Re-exports all ten `Papers/arxiv_2302_03658/` modules |
