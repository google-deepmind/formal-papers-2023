# Average Jaccard Index of Random Graphs (`arXiv:2311.09804`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Average Jaccard index of random graphs* by Qunqiang Feng, Shuai Guo, and
Zhishui Hu (`arXiv:2311.09804`), built on the canonical finite Erdős–Rényi random graph measure
`G(Fin n, p) := SimpleGraph.binomialRandom (Fin n) p` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record two minor discrepancies observed when formalizing
`main.tex` (*Average Jaccard index of random graphs* by Qunqiang
Feng, Shuai Guo, and Zhishui Hu, `arXiv:2311.09804`, publication date 2024-02-26).

---

### 1. Index typo in the display of $P_{2,n}$ (`main.tex`, Section 3, line 480)

- **Source location**: `main.tex` (`arXiv:2311.09804`), Section 3,
  proof of Theorem 2, line 480.
- **Note**: Line 480 displays
  $$P_{2,n} = \sum_{i=1}^{n-1}\sum_{j=i+1}^n \sum_{k\neq i,j} I_{ij}I_{ik}$$
  and line 482 identifies $P_{2,n}$ as the number of paths of length two in $G(n,p)$. However,
  in the preceding identity on lines 472–474 and the expectation formula on line 492
  ($\mathbb{E}[P_{2,n}] = \frac{1}{2} n(n-1)(n-2)p^2$), the intended two-path count sums
  $I_{ik} I_{jk}$ rather than $I_{ij} I_{ik}$:
  $$P_{2,n} = \sum_{i=1}^{n-1}\sum_{j=i+1}^n \sum_{k\neq i,j} I_{ik} I_{jk}
  = \sum_{i=1}^{n-1}\sum_{j=i+1}^n S_{ij}^{(n)}.$$
  The literal expression with $I_{ij} I_{ik}$ omits edges incident to $j > i$ and therefore fails
  to equal the two-path count or satisfy eq. `(21)`.
- **Compiling Lean counterexample**:
  `Papers.arxiv_2311_09804.erratum_twoPathCount_counterexample` in
  [`AverageJaccardCLT.lean`](Papers/arxiv_2311_09804/AverageJaccardCLT.lean) constructs the $4$-vertex two-path graph on
  `Fin 4` with edge set $\{s(0,3), s(1,3)\}$ and proves `twoPathCount G = 1`,
  `literalSum = 0`, `literalSum ≠ twoPathCount G`, and that substituting `literalSum` into the
  linear-part identity `sum_pairCount_linComb_div_eq` yields a false equality for every
  `p : unitInterval` with `0 < (p : ℝ)`.
- **Amended formalization**: `Papers.arxiv_2311_09804.twoPathCount` in
  [`Basic.lean`](Papers/arxiv_2311_09804/Basic.lean) defines $P_{2,n}$ using `edgeInd G i k * edgeInd G j k`, under which
  `twoPathCount_eq_sum_pairCommonCount`, `integral_twoPathCount`, `sum_pairCount_linComb_eq`,
  `sum_pairCount_linComb_div_eq`, and `theorem2_average_jaccard_clt` hold unconditionally.

---

### 2. Missing lower bound on $b$ in an intermediate inequality in Lemma 1 (`main.tex`, Section 3, line 409)

- **Source location**: `main.tex` (`arXiv:2311.09804`), Section 3,
  proof of Lemma 1, line 409 (and applied on lines 415–416).
- **Proof-step discrepancy**: Lemma 1 states that for $X_n \sim \mathrm{Bin}(n, p)$ and any fixed
  constants $a \ge 0$ and $b > 0$, as $np \to \infty$,
  $$\mathbb{E}\!\left[\left(\frac{(n+a)p}{b+X_n} - 1\right)^2\right] = O\!\left(\frac{1}{np}\right).$$
  In the proof (line 409), the source asserts for sufficiently large $n$ that
  $$\left(\frac{(n+a)p}{b+X_n} - 1\right)^2 \le \left(\frac{(n+a)p}{b}\right)^2 + 1 \le 2n^2p^2.$$
  While the first inequality holds, the second inequality $((n+a)p/b)^2 + 1 \le 2n^2p^2$ fails
  when $0 < b < 1/\sqrt{2}$ (the middle term grows as $(np/b)^2$ with $1/b^2 > 2$). Lemma 1's
  stated conclusion remains true for all $a \ge 0$ and $b > 0$, because one only needs the tail
  bound $((n+a)p/b)^2 + 1 = O((np)^2)$ (specifically $\le 2n^2p^2 / b^2 + (2a^2/b^2 + 1)$).
- **Compiling Lean counterexample**:
  `Papers.arxiv_2311_09804.erratum_lemma1_bound_counterexample` in
  [`AverageJaccardCLT.lean`](Papers/arxiv_2311_09804/AverageJaccardCLT.lean) takes `p n = 1 / 2`, `a = 0`, and `b = 1 / 2`
  (proving `0 ≤ a`, `0 < b`, and `n * p n → ∞`), proves for every `n ≥ 4` that
  `0 < (Bin(n, p n)).real {0}` (so `X = 0` occurs with positive probability),
  `2 * n ^ 2 * (p n) ^ 2 < (((n + a) * p n) / (b + 0) - 1) ^ 2`, and
  `2 * n ^ 2 * (p n) ^ 2 < (((n + a) * p n) / b) ^ 2 + 1`, and concludes
  `¬ ∀ᶠ n in atTop, (((n + a) * p n) / b) ^ 2 + 1 ≤ 2 * n ^ 2 * (p n) ^ 2`.
- **Amended formalization**: `Papers.arxiv_2311_09804.lemma1_binomial_inverse_sq` (and
  `_seq_binomial`, `_binomial`, `_seq`) in [`InverseMoments.lean`](Papers/arxiv_2311_09804/InverseMoments.lean) proves
  Lemma 1 for all $a \ge 0$ and $b > 0$ using the general bound
  `((M / b)^2 + 1) ≤ 2 * μ^2 / b^2 + (2 * a^2 / b^2 + 1)` together with the Chernoff tail bound.

## Source & Attribution

- **Title**: *Average Jaccard index of random graphs*
- **Author(s)**: Qunqiang Feng, Shuai Guo, Zhishui Hu
- **Copyright**: Copyright © 2024 Qunqiang Feng, Shuai Guo, Zhishui Hu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.09804 (`arXiv:2311.09804v1`, publication date 2024-02-26;
  the local source metadata records `arXiv:2311.09804` without an explicit `vN` revision suffix);
  DOI: https://doi.org/10.1017/jpr.2023.112; *Journal of Applied Probability*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Complete formalization of Sections 1–3 of `main.tex`,
  covering all finite-sample definitions, Proposition 1, Theorem 1 parts (i)–(v), Eq. `(7)`,
  Lemma 1, Lemma 2, $\mathbb{E}[J_n] = p / (2 - p)$, and Theorem 2 (CLT for the average Jaccard
  index $J_n$).
- **Fallback convention**: Matching `main.tex` line 168, `pairJaccardIndex p G i j` takes the
  value `p / (2 - p)` when `pairUnionCount G i j = 0`, and `pairRemainder n p G i j` takes `0`
  in that case.
- **Formalization notes**: Two minor discrepancies in `main.tex` (an index typo
  in the display of $P_{2,n}$ at line 480 and an unstated $b \ge 1/\sqrt{2}$ condition in an
  intermediate inequality at line 409 inside the proof of Lemma 1) are recorded with compiling
  Lean counterexamples in `## Formalization Notes`.

## Section-to-Module Mapping

- **Umbrella export** ([`Papers/arxiv_2311_09804/`](Papers/arxiv_2311_09804/)): Re-exports the
  public paper modules below.
- **Section 2 — Graph indicators, Jaccard indices, and edge-block independence**
  ([`Basic.lean`](Papers/arxiv_2311_09804/Basic.lean)):
  - `edgeInd` ($I_{ij}$), `commonNeighborFinset`, `unionNeighborFinset`, `pairCommonCount`
    ($S_{ij}^{(n)}$), `pairUnionCount` ($T_{ij}^{(n)}$), `pairJaccardIndex` ($J_{ij}^{(n)}$),
    `avgJaccardIndex` ($J_n$), `centeredPairContrib` ($V_{ij,k}$), `edgeCount` ($P_{1,n}$), and
    `twoPathCount` ($P_{2,n}$).
  - Exact binomial laws (`hasLaw_pairCommonCount_binomial`, `hasLaw_pairUnionCount_binomial`),
    permutation equivariance (`identDistrib_pairJaccardIndex`), and disjoint edge-block
    independence (`iIndepFun_of_disjoint_edgeSet_blocks`,
    `iIndepFun_centeredPairContrib_binomialRandom`, `iIndepFun_edgeInd_upperPairs`).
- **Section 2.1 — Exact moments and Proposition 1**
  ([`PairJaccardMoments.lean`](Papers/arxiv_2311_09804/PairJaccardMoments.lean)):
  - Conditional binomial law of $S_{12}^{(n)}$ given $T_{12}^{(n)} = m$
    (`hasLaw_pairCommonCount_cond_pairUnionCount`), eqs. `(3)`–`(4)`
    (`integral_pairCommonCount_cond_pairUnionCount`,
    `variance_pairCommonCount_cond_pairUnionCount`), and eq. `(6)`
    (`variance_pairJaccardIndex_eq`).
  - Eq. `(7)` for $p_{\cup} = p(2-p)$ (`inv_moment_pUnion_asymptotic`) and **Proposition 1**
    (`proposition1_expectation`, `proposition1_variance_asymptotic`,
    `proposition1_tendstoInProbability`).
- **Section 2.2 — Asymptotic distribution of a vertex pair (Theorem 1)**
  ([`PairJaccardAsymptotics.lean`](Papers/arxiv_2311_09804/PairJaccardAsymptotics.lean)):
  - Eq. `(12)` ratio concentration (`tendsto_prob_pairUnionCount_div`,
    `tendsto_prob_pairUnionCount_eq_zero`, `tendsto_prob_div_pairUnionCount`).
  - **Theorem 1** across all five parameter regimes: `theorem1_part_i`
    ($n p_n^2 (1 - p_n) \to \infty$), `theorem1_part_ii` ($n p_n^2 \to \lambda > 0$),
    `theorem1_part_iii` ($n p_n^2 \to 0$), `theorem1_part_iv` ($n (1 - p_n) \to c > 0$), and
    `theorem1_part_v` ($n (1 - p_n) \to 0$).
- **Section 3 — Binomial inverse-moment asymptotics (Eq. (7), Lemma 1, Lemma 2)**
  ([`InverseMoments.lean`](Papers/arxiv_2311_09804/InverseMoments.lean)):
  - Two-sided Chernoff tail bounds (`binomial_real_abs_sub_ge_le_exp`,
    `measureReal_abs_sub_ge_le_exp_of_hasLaw_binomial`).
  - Eq. `(7)` (`binomial_inv_moment_asymptotic`, `binomial_inv_moment_asymptotic_seq`),
    **Lemma 1** (`lemma1_binomial_inverse_sq` and `_binomial`, `_seq`, `_seq_binomial`), and
    **Lemma 2** (`lemma2_binomial_inverse_rpow` and `_binomial`, `_seq`, `_seq_binomial`,
    `_isBigO`).
- **Section 3 — Expectation of $J_n$ and linear-two-path CLT**
  ([`LinearPartCLT.lean`](Papers/arxiv_2311_09804/LinearPartCLT.lean)):
  - $\mathbb{E}[J_n] = p / (2 - p)$ (`integral_avgJaccardIndex`).
  - Linear-part identities in $P_{1,n}$ and $P_{2,n}$ (`sum_pairCount_linComb_eq`,
    `sum_pairCount_linComb_div_eq`, `avgJaccardLinearPart_eq_linearTwoPathDiff`,
    `avgJaccardLinearPart_rescaled_eq`).
  - Hoeffding centered-edge decomposition (`linearTwoPathDiff_eq_centeredEdge`), second moment of
    `twoPathQuadTerm` (`integral_sq_twoPathQuadTerm`), and eq. `(23)` CLT
    (`linearTwoPathDiff_tendstoInDistribution`).
- **Section 3 — Linearization remainder symmetry and covariance/variance estimates**
  ([`RemainderDefinitions.lean`](Papers/arxiv_2311_09804/RemainderDefinitions.lean),
  [`RemainderEdgeBlocks.lean`](Papers/arxiv_2311_09804/RemainderEdgeBlocks.lean),
  [`RemainderVariance.lean`](Papers/arxiv_2311_09804/RemainderVariance.lean)):
  - `pairRemainder` ($R_{ij}^{(n)}$), `totalRemainder` ($R_n$), zero expectations
    (`integral_pairRemainder`, `integral_totalRemainder`), eq. `(25)` symmetry decomposition
    (`variance_totalRemainder_eq`), and eqs. `(26)`–`(27)` (`variance_pairRemainder_eq`,
    `variance_pairRemainder_isBigO`).
  - Internal disjoint edge-block splittings and shifted inverse-moment bounds
    (`RemainderEdgeBlocks.lean`, imported internally by `RemainderVariance.lean`).
  - Shared-vertex and disjoint-pair covariance asymptotics (eqs. `(28)`–`(35)`,
    `cov_pairRemainder_one_two_one_three_isBigO`, `cov_pairRemainder_one_two_three_four_isBigO`),
    eq. `(24)` (`variance_totalRemainder_isBigO`, `variance_totalRemainder_isLittleO`), and
    remainder convergence in probability (`tendsto_prob_totalRemainder_div`).
- **Section 3 — Theorem 2, formalization notes counterexamples, and non-vacuity witnesses**
  ([`AverageJaccardCLT.lean`](Papers/arxiv_2311_09804/AverageJaccardCLT.lean)):
  - Eqs. `(21)` and `(22)` (`avgJaccardIndex_sub_eq`, `avgJaccardIndex_normalized_sub_one_eq`),
    `tendsto_prob_rescaled_totalRemainder`, `avgJaccardIndex_sub_one_tendstoInDistribution`, and
    **Theorem 2** (`theorem2_average_jaccard_clt`).
  - Compiling formalization notes counterexamples (`erratum_twoPathCount_counterexample`,
    `erratum_lemma1_bound_counterexample`) and joint intended-domain witnesses across all regimes
    (`witness_constant_half`, `witness_theorem2_sparse`, `witness_theorem2_dense`,
    `witness_theorem1_part_ii`–`witness_theorem1_part_v`).

## Verification

Build and audit the umbrella and internal edge-block module with:

```bash
lake build 'Papers.arxiv_2311_09804.RemainderEdgeBlocks'
lake exe runLinter --no-build 'Papers.arxiv_2311_09804.RemainderEdgeBlocks'
lake exe module-system 'Papers.arxiv_2311_09804'
lake exe axioms --module 'Papers.arxiv_2311_09804' --module 'Papers.arxiv_2311_09804.RemainderEdgeBlocks'
```
