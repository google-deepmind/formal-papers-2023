# Uniformity Testing over Hypergrids with Subcube Conditioning (`arXiv:2302.09013v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Uniformity Testing over Hypergrids with Subcube Conditioning*
- **Author(s)**: Xi Chen, Cassandra Marcussen
- **Copyright**: Copyright © 2023 Xi Chen, Cassandra Marcussen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.09013 (`arXiv:2302.09013v2`); arXiv cs.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Verification Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of Xi Chen and Cassandra Marcussen, *Uniformity Testing over Hypergrids with Subcube Conditioning* (`arXiv:2302.09013v2`). All declarations live inside `namespace Papers.arxiv_2302_09013` under `Papers/arxiv_2302_09013/`.

- **Axioms**: Every theorem and lemma is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems and zero open-conjecture hypotheses.
- **Repaired source discrepancies**: Four intermediate statements in `arXiv:2302.09013v2` are false as literally written (missing scaling factors in Section 5 / Overview mean-testing thresholds, and two issues in Section 4.5 Case 2). For all four, we commit genuine-carrier counterexample theorems under standard Lean axioms (`ErrataCounterexamples.lean`, `Case2Errata.lean`) together with sharp repaired proofs (`MeanTesting.lean`, `ProjectedMeanTesting.lean`, `FiberOrientation.lean`, `EvenEdgesCase.lean`) that establish all downstream theorems—including Lemma 9, Theorem 6, and Theorem 1 (`thm_subcube_alg_intro`)—unconditionally. See [Formalization Notes](#formalization-notes) for exact citations and details.

## Module Map

| Module | Role | Key Declarations |
| --- | --- | --- |
| `Hypergrid.lean` | Hypergrid distributions, TV distance, projections, restrictions, bias vectors | `Hypergrid`, `ValidSideLengths`, `tvDistUniform`, `projPMF`, `condPMF`, `randRestrictionPMF`, `biasNorm` |
| `QueryModel.lean` | Sample-access and subcube-conditioning randomized decision-tree query models | `SampleAlg`, `SubcubeAlg`, `SampleAlg.sampleCost`, `SubcubeAlg.queryCost`, `SampleAlg.acceptProb`, `SampleAlg.rejectProb`, `SubcubeAlg.acceptProb`, `SubcubeAlg.rejectProb`, `SampleAlg.ofBatch`, `SubcubeAlg.restrictTo` |
| `FourierHypergrid.lean` | Hypergrid Fourier basis, coordinate Laplacians, noise operator | `coordLaplacian`, `noiseOp`, `noiseOp_eq_fourier` |
| `RobustPisier.lean` | Robust Pisier's inequality and hypergrid/hypercube corollaries | `pisier_subpart`, `extended_robust_pisier`, `extended_pisier`, `pisier_original` |
| `GraphOrientation.lean` | Lemma 5, zero/uneven/scale digraphs, greedy-peeling orientation | `lemma1_4`, `lemma3_4`, `lemma3_5`, `prob_le_mul_of_scaleDigraph_adj` |
| `OutdegreeReduction.lean` | Bernstein-style edge-to-TV bound and outdegree reduction | `bernstein_bound`, `lemma3_6` |
| `FiberOrientation.lean` | Hypergraph fiber-peeling orientation for repaired Case 2 | `fiber_robust_pisier`, `fiber_lemma3_4`, `fiber_lemma3_6` |
| `SampleCombinators.lean` | U-statistics, concentration bounds, and combinators for `SampleAlg` | `uStat`, `SampleAlg.andThen`, `SampleAlg.allFin`, `SampleAlg.majorityVote` |
| `MeanTesting.lean` | Boolean hypercube mean vector and quadratic U-statistic mean tester | `cubeMeanNorm`, `meanTesterAlg`, `meanTester_performance` |
| `ProjectedMeanTesting.lean` | Coarse marginal tester, hypercube projections, and `ProjectedTestMean` | `coarseTestAlg`, `coarseTest_performance`, `lemma666`, `projectedTestMeanAlg`, `projectedTestMean_performance`, `projectedTestMean_rescaled_performance` |
| `SubcubeCombinators.lean` | Sequencing, majority vote, and prefix-conditioning combinators for `SubcubeAlg` | `SubcubeAlg.andThen`, `SubcubeAlg.allFin`, `SubcubeAlg.majorityVote`, `tvDistUniform_le_sum_prefix` |
| `BaseTester.lean` | 1D collision tester and base-case uniformity tester for `SubCondUni` | `collisionTest1DAlg`, `baseUniformityAlg`, `baseUniformityAlg_performance`, `baseUniformityAlg_queryCost_of_not_eq11_polylog` |
| `BinomialConcentration.lean` | Binomial tail and adjacent-band weight bounds | `bernoulliBand_weight_succ_ge`, `weighted_div_log_pow_ge` |
| `DyadicBucketing.lean` | Dyadic bucketing into uneven-edge (Case 1) and even-edge (Case 2) regimes | `sec4_2_case_split` |
| `UnevenEdgesCase.lean` | Case 1 (uneven edges) bias lower bound | `lemma3_7`, `claim3_9Helper`, `lemma3_9`, `lemma3_1_case1` |
| `EvenEdgesCase.lean` | Repaired Case 2 (even edges) bias lower bound via fiber-peeling | `fiber_lemma3_7_bias`, `lemma3_12_repaired`, `cap_of_not_tContributing`, `lemma3_1_case2` |
| `Theorem15.lean` | Lemma 9, Theorem 6, and main-case specialization | `lemma3_1`, `theorem1_5`, `theorem1_5_of_eq11` |
| `ErrataCounterexamples.lean` | Counterexamples to unscaled Section 5 / Overview mean-testing thresholds | `erratum_mainfromprevious_false`, `erratum_projectedTestMean_unscaled_false` |
| `Case2Errata.lean` | Counterexamples to Lemma 26 and Section 4.5 subtraction bound | `erratum_lemma3_12_false`, `erratum_case2_subtraction_bound_false` |
| `SubCondLoop1.lean` | Non-recursive Loop 1 of `SubCondUni` | `subCondLoop1`, `subCondLoop1_queryCost_le`, `subCondLoop1_rejectProb_uniform_le`, `subCondLoop1_rejectProb_ge` |
| `SubCondUni.lean` | Full recursive algorithm `SubCondUni` and Theorem 1 | `subCondUniAlg`, `subCondUniAlg_performance`, `thm_subcube_alg_intro` |

## Paper-to-Lean Correspondence

| Paper Item (`main.tex`, `arXiv:2302.09013v2`) | Lean Declaration (`Papers.arxiv_2302_09013.*`) |
| --- | --- |
| Theorem 1 (Uniformity Testing, L143–145) | `thm_subcube_alg_intro` (`SubCondUni.lean`) |
| Theorem 2 (Pisier's Inequality for Hypergrids, L165–170) | `extended_pisier` (`RobustPisier.lean`) |
| Lemma 5 (L216–219) | `lemma1_4` (`GraphOrientation.lean`) |
| Theorem 6 (L224–227, L1547–1576) | `theorem1_5`, `theorem1_5_of_eq11` (`Theorem15.lean`) |
| Theorem 7 (`ProjectedTestMean` performance, L250–262) | `projectedTestMean_performance`, `projectedTestMean_rescaled_performance` (`ProjectedMeanTesting.lean`); counterexample `erratum_projectedTestMean_unscaled_false` (`ErrataCounterexamples.lean`) |
| Theorem 8 (Original Pisier's inequality, L276–280) | `pisier_original` (`RobustPisier.lean`) |
| Lemma 9 (L323–339) | `lemma3_1` (`Theorem15.lean`) |
| Algorithm 1 (`SubCondUni`, L442–482) | `subCondUniAlg`, `subCondUniAlg_performance` (`SubCondUni.lean`) |
| Theorem 11 (Robust Pisier's Inequality over Hypergrids, L563–568) | `extended_robust_pisier` (`RobustPisier.lean`) |
| Proposition 13 (Noise operator Fourier expansion, L595–598) | `noiseOp_eq_fourier` (`FourierHypergrid.lean`) |
| Lemma 14 (L623–628) | `pisier_subpart` (`RobustPisier.lean`) |
| Lemma 16 (L846–848) | `lemma3_4` (`GraphOrientation.lean`), `fiber_lemma3_4` (`FiberOrientation.lean`) |
| Lemma 17 (L865–868) | `bernstein_bound` (`OutdegreeReduction.lean`) |
| Lemma 18 (L927–930) | `lemma3_5` (`GraphOrientation.lean`) |
| Lemma 19 (L955–963) | `lemma3_6` (`OutdegreeReduction.lean`), `fiber_lemma3_6` (`FiberOrientation.lean`) |
| Lemma 21 (L1078–1086) | `lemma3_7` (`UnevenEdgesCase.lean`), `fiber_lemma3_7_bias` (`EvenEdgesCase.lean`) |
| Lemma 23 (L1119–1123) | `lemma3_9` (`UnevenEdgesCase.lean`) |
| Claim 24 (L1127–1132) | `claim3_9Helper` (`UnevenEdgesCase.lean`) |
| Lemma 26 (L1286–1289) | `lemma3_12_repaired` (`EvenEdgesCase.lean`); counterexample `erratum_lemma3_12_false` (`Case2Errata.lean`) |
| Section 4.5 subtraction bound (L1374, L1377) | Repaired via fiber-peeling in `lemma3_1_case2` (`EvenEdgesCase.lean`); counterexample `erratum_case2_subtraction_bound_false` (`Case2Errata.lean`) |
| Theorem 27 (`MeanTester` performance, L1433–1448) | `meanTester_performance` (`MeanTesting.lean`); counterexample `erratum_mainfromprevious_false` (`ErrataCounterexamples.lean`) |
| Lemma 29 (L1466–1476) | `lemma666` (`ProjectedMeanTesting.lean`) |
| Lemma 30 (`CoarseTest` performance, L1486–1493) | `coarseTest_performance` (`ProjectedMeanTesting.lean`) |
| Appendix A / Base case (`Lemma 4.20` of BCSV) | `baseUniformityAlg`, `baseUniformityAlg_performance` (`BaseTester.lean`) |

## Formalization Notes

This section records verified discrepancies between the compiled LaTeX source of Xi Chen and Cassandra Marcussen, *Uniformity Testing over Hypergrids with Subcube Conditioning* (`arXiv:2302.09013v2`, `main.tex`), and the formal proofs in `Papers/arxiv_2302_09013/`. All four substantive discrepancies below are repairable (every downstream result—including Lemma 9, Theorem 6, and Theorem 1—holds unconditionally and is formally proved in this directory).

### 1. Missing $\sqrt{n}$ factor in Theorem 27 (`main.tex:1446`)

- **Location**: `main.tex:1433-1448` (Theorem 27, `arXiv:2302.09013v2`), item 2 at `main.tex:1446`.
- **Issue**: The soundness condition of `MeanTester` over $\{-1, 1\}^n$ is written as $\|\mu(p)\|_2 \ge \epsilon$ with sample complexity $O(\max\{1/(\epsilon^2 \sqrt{n}), 1/\epsilon\})$. As stated, the sample bound decreases with $n$ while the threshold $\|\mu(p)\|_2 \ge \epsilon$ stays constant, whereas distinguishing the uniform distribution from a single biased coordinate of mean $\epsilon$ requires $\Omega(1/\epsilon^2)$ samples independent of $n$. In the proof of `ProjectedTestMean` at `main.tex:1508`, the theorem is applied with the rescaled threshold $\|\mu(p^{(k)})\|_2 \ge \epsilon\sqrt{n}/(2m)$, corresponding to soundness threshold $\|\mu(p)\|_2 \ge \epsilon \sqrt{n}$.
- **Formal counterexample**: `Papers.arxiv_2302_09013.erratum_mainfromprevious_false` (`ErrataCounterexamples.lean`) proves under standard Lean axioms that for every constant $C \in \mathbb{R}$, there exist $n \ge 1$, $\epsilon \in (0, 1]$, and a product distribution $p$ on $\mathbb{Z}_2^n$ with $\epsilon \le \|\mu_{\text{cube}}(p)\|_2$ and $\epsilon \le \|\mu(p)\|_2$ such that no `SampleAlg` of sample complexity at most $C \cdot \max(1/(\epsilon^2 \sqrt{n}), 1/\epsilon)$ achieves completeness $\ge 2/3$ on uniform and soundness $\ge 2/3$ on $p$.
- **Repair**: `Papers.arxiv_2302_09013.meanTester_performance` (`MeanTesting.lean`) proves the sharp unconditional performance of `meanTesterAlg` with threshold $\epsilon \sqrt{n} \le \|\mu_{\text{cube}}(p)\|_2$ and $O(\max\{1/(\epsilon^2 \sqrt{n}), 1/\epsilon\})$ samples.

### 2. Missing $m$ factor in Theorem 7 (`main.tex:260` vs. `main.tex:1506`)

- **Location**: `main.tex:250-262` (Theorem 7, `arXiv:2302.09013v2`), item 2 at `main.tex:260`, compared with its proof at `main.tex:1506` and invocation in `SubCondUni` at `main.tex:460, 516, 1595`.
- **Issue**: Item 2 of Theorem 7 states soundness for $\|\mu(p)\|_2 \ge \epsilon\sqrt{n}$ with $O(m^4 \log(mn)) \max\{1/(\epsilon^2\sqrt{n}), 1/\epsilon\}$ samples, whereas the proof at `main.tex:1506` assumes $\|\mu(p)\|_2 \ge \epsilon m \sqrt{n}$ (matching how `SubCondUni` calls `ProjectedTestMean` with threshold $\|\mu(p_{|\rho})\|_2 / (m\sqrt{n}) \ge 2^{-j}$ at `main.tex:1595`). Running `ProjectedTestMean` at parameter $\epsilon$ can fail to reject a distribution satisfying only $\|\mu(p)\|_2 \ge \epsilon\sqrt{n}$.
- **Formal counterexample**: `Papers.arxiv_2302_09013.erratum_projectedTestMean_unscaled_false` (`ErrataCounterexamples.lean`) constructs an explicit product distribution $p$ on $\mathbb{Z}_{128}^{65536}$ with $\epsilon = 1/2$ and $\epsilon \sqrt{n} \le \|\mu(p)\|_2$ on which `projectedTestMeanAlg` rejects with probability strictly less than $2/3$.
- **Repair**: `Papers.arxiv_2302_09013.projectedTestMean_performance` (`ProjectedMeanTesting.lean`) proves soundness under the proof's threshold $\epsilon m \sqrt{n} \le \|\mu(p)\|_2$ with $O(m^4 \log(mn)) \max\{1/(\epsilon^2 \sqrt{n}), 1/\epsilon\}$ samples, and `projectedTestMean_rescaled_performance` establishes the $\epsilon\sqrt{n} \le \|\mu(p)\|_2$ threshold with $m^6$ alphabet dependence by rescaling $\epsilon \mapsto \epsilon / m$.

### 3. Non-linearity of pairwise bias under mixtures in Lemma 26 (`main.tex:1286-1302`)

- **Location**: Section 4.5, Lemma 26 (`main.tex:1286-1302`, `arXiv:2302.09013v2`).
- **Issue**: The proof at `main.tex:1292-1293` writes
  $$\mu_{\pi(j)}^{c,d}(p_{|\rho(\pi, y)}) = \sum_{a \in \mathbb{Z}_{m_{\pi(i)}}} \Pr[x_{\pi(i)} = a \mid x_{\overline{S(\pi)}} = y_{\overline{S(\pi)}}] \cdot \mu_{\pi(j)}^{c,d}(p_{|\rho(\pi_{-i}, y^{(\pi(i))\to a})})$$
  and applies Jensen's inequality. However, each pairwise bias $\mu_{\pi(j)}^{c,d}(q)$ is normalized by the pair-dependent denominator $\Pr_{x \sim q}[x_{\pi(j)} \in \{c, d\}]$, so the true mixture weights depend on $(c, d)$ rather than equaling $\Pr[x_{\pi(i)} = a \mid x_{\overline{S(\pi)}} = y_{\overline{S(\pi)}}]$. As a result, the claimed bound $< \gamma / m^{2\kappa+2}$ fails in general.
- **Formal counterexample**: `Papers.arxiv_2302_09013.erratum_lemma3_12_false` (`Case2Errata.lean`) exhibits an explicit distribution on $\mathbb{Z}_2 \times \mathbb{Z}_6 \times \mathbb{Z}_6$ ($\kappa = 1$, $\gamma = 13608$, $t = 2$) where every punctured conditioning along coordinate $0$ has squared bias norm $10 < 21/2 = \gamma / m^{2\kappa+2}$, while the unpunctured remaining coordinates have squared bias sum $45/4 > 21/2$.
- **Repair**: `Papers.arxiv_2302_09013.lemma3_12_repaired` (`EvenEdgesCase.lean`) bounds each $(c, d)$ coordinate bias by the maximum over $a \in \mathbb{Z}_{m_{\pi(i)}}$, obtaining the sharp bound $< \gamma / m^{2\kappa + 1}$ (losing one factor of $m$, which still yields an improved overall exponent in Lemma 9 when combined with the fiber-peeling repair below).

### 4. Coordinate-dependent target in the Section 4.5 subtraction bound (`main.tex:1370-1377`)

- **Location**: Section 4.5 (`main.tex:1370-1377`, `arXiv:2302.09013v2`).
- **Issue**: At `main.tex:1370-1374`, the inner sum over $i \in \overline{T}$ and $a, b \in \mathbb{Z}_{m_i}$ of $\mathbf{1}\{(w^{(i) \to a}, i, b) \in G^{[\kappa]}(T) \land w^{(i) \to a} \in A_T\}$ is grouped as a sum over $b$ of the number of incoming edges from $A_T$ to a single target $w^{(i) \to b}$, to which Lemma 16 is applied once per $b$. Because the target $w^{(i) \to b}$ depends on $i \in \overline{T}$, Lemma 16 cannot be applied across distinct coordinates $i$ simultaneously, and the claimed upper bound $\frac{2dm(m+1)}{n-t} \Pr_{T,z}[z \in B_T]$ (and resulting lower bound at `main.tex:1377`) fails for the scale digraph $G^{[\kappa]}(T)$.
- **Formal counterexample**: `Papers.arxiv_2302_09013.erratum_case2_subtraction_bound_false` (`Case2Errata.lean`) constructs an explicit distribution on $\mathbb{Z}_4^{300}$ whose greedy-peeling scale-$1$ digraph `scaleDigraph 4 ℓ 1` has disjoint vertex sets $A, B$ with $2 \le \operatorname{outdeg}(z) \le 4$ on $A$ such that the subtracted probability is $2/1202 > (80/300) \cdot \Pr[B]$ and $\Pr[\text{Event } E] = 0 < (\Pr[A] - (1 + 4 \cdot 4^3)\Pr[B]) \cdot 2 / (300 \cdot 4)$.
- **Repair**: `FiberOrientation.lean` and `EvenEdgesCase.lean` replace the edge-level scale digraph in Case 2 with a hypergraph fiber-peeling orientation (`fiber_robust_pisier`, `fiber_lemma3_4`, `fiber_lemma3_6`), where all pairs $(a, b)$ along a fiber share the same fiber edge incident to $w$. This yields a clean subtraction factor of $2d(m+1)/(n-t)$ and proves `lemma3_1_case2` (`EvenEdgesCase.lean`), improving the alphabet exponent in Lemma 9 and Theorem 6 from $m^{7.5}$ to $m^5$.

### 5. Minor typographical notes

- **Index range in Claim 24 (`main.tex:1128`)**: The statement writes $i \ne j \in [d+1]$ instead of $i \ne j \in [t+1]$ (as needed by Lemma 23 at `main.tex:1120` where $i_1, \dots, i_{d+1} \in [t+1]$). Formalized with $i \ne j \in \operatorname{Fin}(t+1)$ in `claim3_9Helper` (`UnevenEdgesCase.lean`).
- **Exponent of $\epsilon$ in intermediate Loop-1 query sum (`main.tex:1614`)**: The right-hand side of the displayed sum at `main.tex:1614` writes $\tilde{O}(m^{21}\sqrt{n}/\epsilon)$, whereas the $2^{2j}/\sqrt{n}$ term in the summand gives $\tilde{O}(m^{21}\sqrt{n}/\epsilon^2)$ as stated in `main.tex:1611` and `main.tex:1606`. Formalized accurately with $1/\epsilon^2$ in `subCondLoop1_queryCost_le` (`SubCondLoop1.lean`).
