# Formalization of *Inferring the finest pattern of mutual independence from data* (`arXiv:2306.12984v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The following minor text discrepancies in `manuscript.tex` (`arXiv:2306.12984v1`) were identified during formalization:

1. **Omitted top partition in the `n = 4` upper interval (`manuscript.tex`, Section 2.4, line 281)**:
   - *Manuscript statement*: For $n = 4$ with $\mu(X) = 12 \mid 3 \mid 4$, the text writes $\Pi(X) = \{ 123 \mid 4, 124 \mid 3, 12 \mid 34, 12 \mid 3 \mid 4 \}$, listing $4$ partitions.
   - *Mathematical resolution*: By Theorem 1 (`\label{th:Pi}`, line 273), the trivial one-block partition $1234$ ($\top$) always belongs to $\Pi(X)$, and the upper interval $\{\pi \in \Omega([4]) : 12 \mid 3 \mid 4 \le \pi\}$ has cardinality $\varpi_3 = 5$, namely $\{12 \mid 3 \mid 4, 123 \mid 4, 124 \mid 3, 12 \mid 34, 1234\}$ (which is also drawn at the top of Figure 1, line 146).
   - *Formalization*: Verified in `Papers.arxiv_2306_12984.erratum1_upperInterval_fin4` (`Papers/arxiv_2306_12984/Examples.lean`), which proves equality with the 5-element finset `{fig1TopFinest, δ₁₂₃_₄, δ₁₂₄_₃, δ₁₂_₃₄, ⊤}` and shows that the 4-element list omits `⊤`.

2. **Test-power limit typo in Appendix D (`manuscript.tex`, Appendix D, line 664)**:
   - *Manuscript statement*: The opening sentence of Appendix D writes that consistency of a test is defined by its power (one minus the probability of type II error) tending to $0$ as the data size $k \to \infty$.
   - *Mathematical resolution*: Consistency means that the type II error probability $\beta_k \to 0$ and hence the statistical power $1 - \beta_k \to 1$ as $k \to \infty$, as stated in Section 3.3.1 (line 376) and at the conclusion of Appendix D (line 694).
   - *Formalization*: Verified in `Papers.arxiv_2306_12984.erratum2_power_tendsto_one` and `Papers.arxiv_2306_12984.tendsto_power_mdiPValue_gaussianSampleCov_one` (`Papers/arxiv_2306_12984/GaussianWitness.lean`).

## Source & Attribution

- **Title**: *Inferring the finest pattern of mutual independence from data*
- **Author(s)**: G. Marrelec, A. Giron
- **Copyright**: Copyright © 2023 G. Marrelec, A. Giron (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.12984 (`arXiv:2306.12984v1`); DOI: https://doi.org/10.1007/s00362-023-01455-8; Statistical Papers 65, 1677-1702 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This directory contains a Lean 4 formalization of the mathematical definitions, lattice-theoretic results, Gaussian minimum discrimination information (MDI) test statistics, Benjamini–Hochberg (BH) multiple-testing consistency theorems, and worked partition examples of G. Marrelec and A. Giron (`arXiv:2306.12984v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All mathematical statements in Sections 2–3, Sections 5–6, Table 1, Table 3, Figure 1, and Appendices A–D of `manuscript.tex` are formalized without additional axioms:

- **Partition-lattice characterization of mutual and dichotomic independence (Sections 2–3.2, Appendices A–C)**: subset and finite-partition formulations of mutual independence patterns $\Pi(X)$, the finest pattern $\mu(X) = \bigwedge \Pi(X)$, dichotomic independence $\Delta(X) = \Pi(X) \cap \Omega_2(N)$, block coarsening (Proposition 1, Corollary 1), sublattice stability (Theorem 1), bipartition enumeration $|\Delta(X)| = 2^{k-1} - 1 = \genfrac{\{}{\}}{0pt}{}{k}{2}$ (Proposition 2), and exact reconstruction $\mu(X) = \bigwedge_{\delta \in \Delta(X)} \delta$ (Theorem 2).
- **Gaussian MDI inference, multiple testing, and asymptotic consistency (Section 3.3, Appendix D)**: off-block covariance and Kullback–Leibler divergence characterization of Gaussian dichotomic independence, the MDI statistic $2\hat{I}_{a \mid \bar{a}} = (k - 1)\ln\frac{\det(R_{aa})\det(R_{\bar{a}\bar{a}})}{\det(R)}$, degrees of freedom $n_a n_{\bar{a}}$, noncentrality parameter asymptotics, individual test consistency via Kolmogorov's strong law of large numbers, BH vs. Bonferroni rejection domination and simultaneous false-null consistency as $k \to \infty$, and binary classification sensitivity, specificity, and ROC-AUC.
- **Worked examples, enumerative tables, and Gaussian non-vacuity witness (Figure 1, Table 1, Sections 5–6, Table 3)**: exact lattice decompositions on `Fin 4` and `Fin 6`, Bell and 2-block Stirling numbers up to $n = 20$, partition reconstructions for the HIV and somatosensory evoked potential (SEP) studies, and an explicit positive-definite $4 \times 4$ Gaussian covariance witness.

Empirical Monte Carlo simulation plots (Section 4.3, Figures 2–3) and raw signal/dataset preprocessing pipelines (Sections 5.1 and 6.1, Figure 4) are numerical experiments rather than mathematical theorems and are not formalized.

## Module Structure

### Paper Modules (`Papers/arxiv_2306_12984/`)

- `Papers/arxiv_2306_12984/`: root umbrella module re-exporting all formalization files.
- `Papers/arxiv_2306_12984/Defs.lean`: subvariables `subvariable` / `finSubvariable`, mutual independence patterns `IsMutualIndep` / `mutualIndepSet`, finest pattern `finestMutualIndep`, dichotomic independence `IsSubsetDichotomicIndep` / `dichotomicIndepSet`, and `Finpartition` order-isomorphic counterparts.
- `Papers/arxiv_2306_12984/MutualIndependence.lean`: block restriction and coarsening (`IsMutualIndep.iIndepFun_of_disjoint_blocks`, `IsMutualIndep.mono`, Proposition 1, Corollary 1) and sublattice structure (`mutualIndepSetSublattice`, `finestMutualIndep_mem_mutualIndepSet`, Theorem 1).
- `Papers/arxiv_2306_12984/DichotomicIndependence.lean`: coatom equivalence (`isMutualIndep_coatom_iff_isSubsetDichotomicIndep`), enumeration of $\Delta(X)$ (`finDichotomicIndepSetEquivTwoBlockParts`, `card_finDichotomicIndepSet`, Proposition 2), exact reconstruction (`finestMutualIndep_eq_sInf_dichotomicIndepSet`, Theorem 2), and Gaussian block-diagonality / KL divergence equivalences.
- `Papers/arxiv_2306_12984/GaussianMDI.lean`: MDI statistic `mdiStat`, KL connection `mdiStat_eq_two_mul_toReal_klDiv`, degrees of freedom `mdiDegreesOfFreedom`, noncentrality parameter `mdiNoncentralityParam`, $\chi^2$ upper-tail $p$-values `mdiPValue`, and SLLN consistency `tendsto_prob_mdiPValue_gaussianSampleCov_gt_zero`.
- `Papers/arxiv_2306_12984/Inference.lean`: BH and Bonferroni multiple testing over `Bipartition n`, power domination `bonferroniDichotomicRejected_subset_bhDichotomicRejected`, asymptotic consistency `tendsto_prob_all_false_null_bhRejected_one` and `tendsto_prob_gaussian_bhRejected_all_false_null_one`, and ROC-AUC metrics (`dichotomicSensitivity`, `dichotomicSpecificity`, `dichotomicAuc`).
- `Papers/arxiv_2306_12984/Examples.lean`: Figure 1 lattice examples (`fig1TopFinest`, `fig1BotFinest`), Table 1 Bell and Stirling counts (`table1_bell_values`, `table1_stirlingSecond_two_values`), HIV and SEP partition reconstructions (`hivInferredPartition`, `sepInferredPartition`), and upper-interval verification (`erratum1_upperInterval_fin4`).
- `Papers/arxiv_2306_12984/GaussianWitness.lean`: positive-definite $4 \times 4$ Gaussian witness (`witnessGaussCov4`, `finDichotomicIndepSet_witnessGaussCov4`, `finFinestMutualIndep_witnessGaussCov4`) and test-power convergence (`erratum2_power_tendsto_one`, `tendsto_power_mdiPValue_gaussianSampleCov_one`).

### Supporting Reusable Library Modules (`PaperLib/`)

- `PaperLib/Order/Partition/Coatomic.lean`: coatom characterizations, coatomistic infimum decompositions, order isomorphisms between `Finpartition`, `Setoid`, and `Setoid.Partitions`, and 2-block Stirling enumerations.
- `PaperLib/InformationTheory/KullbackLeibler/BlockGaussian.lean`: block-diagonal partition matrix projection `Matrix.blockDiagOfPartition`, closed-form Kullback–Leibler divergence between multivariate Gaussian laws, and block mutual information identities.
- `PaperLib/Statistics/MultipleTesting/Bonferroni.lean`: single-step Bonferroni procedure, family-wise error rate (`fwer`) control, power domination by the Benjamini–Hochberg step-up procedure, and asymptotic full-discovery consistency.
