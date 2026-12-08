# Hierarchical Coded Gradient Aggregation Based on Layered MDS Codes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Hierarchical Coded Gradient Aggregation Based on Layered MDS Codes*
- **Author(s)**: M. Nikhil Krishnan, Anoop Thomas, Birenjith Sasidharan
- **Copyright**: Copyright © 2023 M. Nikhil Krishnan, Anoop Thomas, Birenjith Sasidharan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.14116 (`arXiv:2311.14116v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This Lean 4 formalization covers all definitions, algorithms, lemmas, theorems, extreme regimes, and worked examples of `arXiv:2311.14116v1` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **System Model & Communication Costs (Section I-A, Section I-B)**:
   - Hierarchical coded gradient aggregation network with $n_e$ edge nodes, $n_h$ helper nodes, at most $s$ straggling links per edge node (`erasureMatrices`, `exactErasureMatrices`), linear client codes (`ClientCode`), channel-respecting helper aggregation strategies (`AggregationStrategy`), master decodability (`IsValidScheme`), and normalized communication costs $C_{\text{EH}}$, $C_{\text{HM}}(\varepsilon)$, $C_{\text{HM},\text{av}}$, and $C_{\text{HM}}$.
2. **Layered MDS Client Code $\mathcal{C}_\nu$ (Section II-A, Algorithm 1)**:
   - Parameterized family $\nu \in \{1, \dots, n_h - s\}$ with $L = \binom{n_h}{\nu+s}$ layers, $\lambda = L\nu$ gradient fragments of dimension $d = p / \lambda$, and subpacketization $b = \binom{n_h - 1}{\nu + s - 1}$.
   - Lexicographically ordered $(\nu+s)$-subsets $\mathcal{H}_1, \dots, \mathcal{H}_L$, layerwise $[\nu+s, \nu]$-MDS encoding, column compression (`layeredClientCode`), and injectivity of the client encoding map (`layeredClientCode_injective`).
3. **Helper Aggregation Strategy $\mathcal{A}_\nu$ & Master Recovery (Section II-B, Algorithm 2)**:
   - Layer erasure equivalence partition $\mathcal{I}^{(\ell)}$, lexicographic candidate assignment $\phi : \mathcal{I}^{(\ell)} \to \mathcal{S}^{(\ell)}$, active candidate count $\beta^{(\ell)} \le \min\{n_e, \binom{\nu+s}{s}\}$ (`layerBeta_le`), saturation $\beta^{(\ell)} = \binom{\nu+s}{s}$ for $n_e \ge \binom{n_h}{s}$ (`layerBeta_worstCaseErasureMatrix`), symbol count identity $\sum_j m_j(\varepsilon) = \sum_\ell \nu \beta^{(\ell)}$ (`sum_layeredAggregationStrategy_msgLen`), and master recovery of $\sum_{i=1}^{n_e} \underline{g}_i$ (`layeredScheme_isValid`, `layeredScheme_isValid_exact`, and Reed–Solomon instantiation `reedSolomon_layeredScheme_isValid`).
4. **Worst-Case Communication Costs, Tradeoff & Examples (Section I-C, Section II-A.1, Section II-B.1, Section III, Figure 2)**:
   - Exact edge-to-helper cost $C_{\text{EH}} = \frac{\nu + s}{\nu}$ (`commCostEH_layeredScheme`).
   - Per-realization helper-to-master cost $C_{\text{HM}}(\varepsilon) = \frac{1}{L}\sum_\ell \beta^{(\ell)}$ (`commCostHMOf_layeredAggregationStrategy`).
   - **Lemma 1** (`commCostHMWorst_layeredAggregationStrategy_le`, `commCostHMWorst_layeredAggregationStrategy_exact_le`): $C_{\text{HM}} \le \min\left\{n_e, \binom{\nu+s}{s}\right\}$.
   - **Theorem 2** (`commCostHMWorst_layeredAggregationStrategy_eq`, `commCostHMWorst_layeredAggregationStrategy_exact_eq`): $C_{\text{HM}} = \binom{\nu+s}{s}$ whenever $n_e \ge \binom{n_h}{s}$.
   - Aligned Repetition Coding ($\nu = 1$) and Aligned MDS Coding ($\nu = n_h - s$) corner points (`arc_commCostEH`, `arc_commCostHMWorst`, `amc_commCostEH`, `amc_commCostHMWorst`), monotone cost tradeoff (`commCostEH_anti`, `commCostHMWorst_mono`), Figure 2 endpoint verification (`fig2_tradeoff_endpoints`), and the Section II-A.1 and Section II-B.1 worked examples (`section211_subpacketization_example`, `section221_layerZero_beta_and_fiber`).

## Module Map

| Source Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section I-A, I-B | `Papers/arxiv_2311_14116/SystemModel.lean` | `ClientCode`, `AggregationStrategy`, `IsValidScheme`, `commCostEH`, `commCostHMOf`, `commCostHMWorst` |
| Section II-A, Alg. 1 | `Papers/arxiv_2311_14116/LayeredCode.lean` | `numLayers`, `numPartitions`, `subpacketization`, `layerSet`, `layeredClientCode`, `layeredClientCode_injective` |
| Section II-B, Alg. 2 | `Papers/arxiv_2311_14116/Aggregation.lean` | `edgePartition`, `edgeCandidate`, `layerBeta`, `layeredAggregationStrategy`, `layeredScheme_isValid` |
| Section I-C, II-A.1, II-B.1, III | `Papers/arxiv_2311_14116/CommunicationCosts.lean` | `commCostEH_layeredScheme`, `commCostHMWorst_layeredAggregationStrategy_le`, `commCostHMWorst_layeredAggregationStrategy_eq`, `arc_commCostEH`, `amc_commCostEH`, `reedSolomon_layeredScheme_isValid` |
| Entrypoint | `Papers/arxiv_2311_14116/` | Re-exports all modules in `Papers.arxiv_2311_14116` |
