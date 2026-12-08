# Open intervals in sums and products of Cantor sets (`arXiv:2307.08135`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source analyzed: `main.tex` (`arXiv:2307.08135`, `2023-07-16` preprint).

### 1. Theorem 3 Dichotomy, Factor-of-2 Length, and $I''$ Connectedness (Sections 2 & 4, lines 182–197 & 526–592)

- **Discrepancy (reversed $\alpha_1(m)$ condition for $I'$)**: Lines 183–187 and 528–534 state that $I' = \bigcup_{t=1}^{r_{\alpha, m}/2} I^{(t)}$ is a single interval for $\alpha \ge \alpha_1(m)$ and a disjoint union for $\alpha < \alpha_1(m)$. In fact, $L(t + 1) \le R(t)$ holds if and only if
  $$2 + \left(\frac{1+\alpha}{2}\right)^m - 3\left(\frac{1+\alpha}{2}\right)^m \left(\frac{3-\alpha}{2}\right)^m \ge 0,$$
  which is positive for $\alpha \in (0, \alpha_1(m))$ and negative for $\alpha \in (\alpha_1(m), 1)$ (`Papers.arxiv_2307_08135.alphaOne_ge_iff`, `Papers.arxiv_2307_08135.alphaOne_lt_iff`). Thus $I'$ is a single connected interval when $\alpha \le \alpha_1(m)$ and a disjoint union of $r_{\alpha, m} / 2$ intervals when $\alpha > \alpha_1(m)$ (plus a minor notation typo writing $I''$ for $I'$ at line 187).
  - *Compiling witnesses*: `Papers.arxiv_2307_08135.erratum_theorem3_IPrime_connected_below_alphaOne` ($m = 2$, $\alpha = 1/4 < \alpha_1(2)$, $r_{1/4, 2}/2 = 2$, $I'$ is a single closed interval) and `Papers.arxiv_2307_08135.erratum_theorem3_IPrime_disconnected_above_alphaOne` ($m = 1$, $\alpha = 1/2 > \alpha_1(1) = 1/3$, $r_{1/2, 1}/2 = 3$, $I'$ is disconnected at $177 / 32$).
- **Discrepancy (factor-of-2 total length on $I'$)**: Each $I^{(t)}$ has length $2\bigl(1 - \bigl(\frac{1+\alpha}{2}\bigr)^m\bigl(\frac{3-\alpha}{2}\bigr)^m\bigr)$ (line 524), and there are $r_{\alpha, m}/2$ intervals $I^{(t)}$, so the total Lebesgue measure in the disjoint regime $\alpha > \alpha_1(m)$ is $r_{\alpha, m}\bigl(1 - \bigl(\frac{1+\alpha}{2}\bigr)^m\bigl(\frac{3-\alpha}{2}\bigr)^m\bigr)$ rather than $2 r_{\alpha, m}\bigl(\dots\bigr)$ (lines 189, 582).
  - *Compiling witness*: `Papers.arxiv_2307_08135.erratum_theorem3_IPrime_measure_ne_paper` ($m = 1$, $\alpha = 1/2$, actual measure $3 / 8$ vs. $3 / 4$).
- **Discrepancy ($I''$ disconnectedness and connected-branch length)**: Lines 192–195 and 565–590 assert that $I'' = \bigcup_{t=1}^{r_{\alpha, m}/2} I_{(t)}$ is always a single interval of length $\bigl(\frac{r_{\alpha,m}}{2} + 1\bigr)\bigl(\frac{3+\alpha^2}{4}\bigr)^m - 2\bigl(\frac{1+\alpha}{2}\bigr)^m + \bigl(\frac{r_{\alpha,m}}{2} - 1\bigr)$. Since the intervals $I_{(t)}$ shift downward with $t$, overlap holds iff $L_{(t)} \le R_{(t+1)}$, i.e.
  $$3\left(\frac{3+\alpha^2}{4}\right)^m - 1 - 2\left(\frac{1+\alpha}{2}\right)^m \ge 0,$$
  which can fail (e.g. $m = 1$, $\alpha = 1/2$). Moreover, even when this discriminant is nonnegative, the union spans $[\min I_{(r/2)}, \max I_{(1)}]$, whose exact length is $\bigl(\frac{r_{\alpha,m}}{2} - 1\bigr) - \bigl(\frac{r_{\alpha,m}}{2} - 3\bigr)\bigl(\frac{3+\alpha^2}{4}\bigr)^m - 2\bigl(\frac{1+\alpha}{2}\bigr)^m$, differing from the stated formula by $2\bigl(\frac{r_{\alpha,m}}{2} - 1\bigr)\bigl(\frac{3+\alpha^2}{4}\bigr)^m$.
  - *Compiling witnesses*: `Papers.arxiv_2307_08135.erratum_theorem3_IDoublePrime_disconnected` ($m = 1$, $\alpha = 1/2$, $159/32 \notin I''$) and `Papers.arxiv_2307_08135.erratum_theorem3_IDoublePrime_length_ne_paper` ($m = 2$, $\alpha = 1/20$, $I''$ connected with strict length mismatch).
- **Amended theorems**: `Papers.arxiv_2307_08135.theorem3_IPrime_connected`, `Papers.arxiv_2307_08135.theorem3_IPrime_disjoint`, `Papers.arxiv_2307_08135.theorem3_IDoublePrime_connected`, `Papers.arxiv_2307_08135.theorem3_IDoublePrime_disjoint`, and `Papers.arxiv_2307_08135.theorem3_disjoint_union_subset` (`Papers/arxiv_2307_08135/SameSumset.lean`).

### 2. Section 8 $C^1$ Product Normalization (Section 8, lines 1092–1113)

- **Discrepancy ($\phi(1) = 1$ normalization missing from the statement)**: Line 1103 states that under $0 \le g_4 \le \phi'(x) \le g_3$ and the coupled pair-count equations (1095), the interval
  $$I_{\alpha, \phi} = \left[\phi(\theta_{\alpha, k})^{t+1},\, \phi(\theta_{\alpha, k})^{t-1}\right]$$
  is contained in $\Gamma_{\alpha, \phi} = \bigl\{\prod_{k=1}^{2t} \phi(c_k) : c_k \in C_\alpha\bigr\}$. This requires normalizing $\phi(1) = 1$ (since $2t$ factors of $\phi(1)$ multiply to $\phi(1)^{2t}$ rather than $1$ when $\phi(1) \neq 1$). Without $\phi(1) = 1$, replacing $\phi(\theta)$ by $\phi(\theta) / \phi(1)$ in the pair-count equations yields the rescaled interval $\bigl[\phi(\theta)^{t+1}\phi(1)^{t-1},\, \phi(\theta)^{t-1}\phi(1)^{t+1}\bigr] \subseteq \Gamma_{\alpha, \phi}$.
- *Compiling witness*: `Papers.arxiv_2307_08135.erratum_section8_prod_disjoint_without_normalization` ($\alpha = 1/3$, $k = 4$, $t = 2$, $\phi(x) = \frac{9}{10}x$, $g_3 = g_4 = \frac{9}{10}$: all hypotheses hold yet $[512/729, 8/9]$ is disjoint from $\Gamma_{1/3, \phi, 2} \subseteq [0, 6561/10000]$).
- *Amended theorems*: `Papers.arxiv_2307_08135.c1ProdInterval_subset_of_normOne`, `Papers.arxiv_2307_08135.c1ProdInterval_subset_of_hasDerivAt`, and `Papers.arxiv_2307_08135.c1ProdInterval_subset_rescaled` (`Papers/arxiv_2307_08135/Products.lean`).

### 3. Additional Indexing & Arithmetic Notes

- **Symmetric interval indices in Section 5 (line 704)**: When exchanging $\alpha$ and $\beta$ ($n \leftrightarrow p$), the written formula retains upper limit $n$ and constant $p \pm 1$ from line 220 instead of $p$ and $n \pm 1$; formalized cleanly with swapped indices in `Papers.arxiv_2307_08135.heteroSumIntervalSymm` and `Papers.arxiv_2307_08135.theorem4_heteroSumIntervalSymm_subset`.
- **Tangency arithmetic typos in Section 6 (lines 756, 775, 789)**: The prose writes $a_0^2 \log a_0 = \frac{1}{2e}$ instead of $a_0 \log a_0 = \frac{1}{2e}$ for tangency of $a_0^{2t-1}$ with $t - 1$, and $t - 3$ / $a_1^5 \log a_1 = \frac{\beta_\alpha}{2e}$ instead of $t - 2$ / $a_1^3 \log a_1 = \frac{\beta_\alpha}{2e}$. Both threshold equations yield valid parameters $(k_\alpha, t_\alpha)$ (`Papers.arxiv_2307_08135.prodTangencyUpperSmall_spec`, `Papers.arxiv_2307_08135.prodTangencyUpperLarge_spec`, `Papers.arxiv_2307_08135.exists_prodTangencyPaper`).

## Source & Attribution

- **Title**: Open intervals in sums and products of Cantor sets
- **Author**: Aritro Pathak
- **Source**: [https://arxiv.org/abs/2307.08135](https://arxiv.org/abs/2307.08135) (`arXiv:2307.08135v2`, `2023-07-16` preprint; `arXiv math.MG (2023)`)
- **Copyright**: Copyright © 2023 the author(s), retained under the source license (`SOURCE_LICENSE.txt`).
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), canonical URL [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/), legal code [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: The source work and this adapted formalization are provided "as-is" without warranties of any kind (see Section 5 of `CC BY 4.0` at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2307_08135/`, `Papers/arxiv_2307_08135/*.lean`) and companion markdown documents (`README.md`) are an AI-generated formalization adapted from the source preprint `arXiv:2307.08135` (`2023-07-16`), translating and verifying the definitions, theorems, and repaired discrepancy statements into Lean 4. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

- Every formalizable compiled result in Sections 1–8 of `main.tex` (up to `\end{document}`) is formalized and proved in Lean under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Formalized objects work directly on the canonical central (middle-$\alpha$) Cantor set $C_\alpha \subseteq [0, 1]$ (`MeasureTheory.centralCantorSet`), Newhouse thickness (`MeasureTheory.HasThickness`), the $\Lambda$-scale Minkowski sumset theorem (`MeasureTheory.sumset_eq_Icc_of_hasThickness`), and Lebesgue measure (`MeasureTheory.MeasureSpace.volume`).
- Statement discrepancies in Theorem 3 (Section 2/4), the symmetric interval indices in Section 5, and the implicit $\phi(1) = 1$ normalization in Section 8 products are documented with compiling counterexamples and proved adjusted formulations in `## Formalization Notes` and `Papers/arxiv_2307_08135/ErrataWitnesses.lean`.

## Section-to-Module Mapping

| Preprint section / result | Lean module | Key declarations |
|:--- |:--- |:--- |
| Sec. 1, Theorem 1 (`\cap` image commute) | `Prelims.lean` | `iInter_image_pow_pi`, `iInter_image_prod_pi` |
| Sec. 2 / Sec. 6 parameters, $\alpha_1(m)$, $(k_\alpha, t_\alpha)$ | `Prelims.lean` | `alphaOne`, `alphaOne_ge_iff`, `prodExponent`, `prodPairCount`, `prodParams_spec` |
| Sec. 2 / Sec. 3, Lemma 2 | `SameSumset.lean` | `lemma2_sameSumInterval_subset` |
| Sec. 2 / Sec. 4, Theorem 3 (repaired) | `SameSumset.lean` | `theorem3_IPrime_connected`, `theorem3_IPrime_disjoint`, `theorem3_IDoublePrime_connected`, `theorem3_IDoublePrime_disjoint`, `theorem3_disjoint_union_subset` |
| Sec. 8, $C^1$ sumsets | `SameSumset.lean` | `c1SumInterval_subset`, `c1SumInterval_subset_anti`, `c1SumInterval_subset_of_hasDerivAt`, `c1SumInterval_subset_of_hasDerivAt_anti` |
| Sec. 2 / Sec. 5, Theorem 4 & symmetry | `HeterogeneousSumset.lean` | `theorem4_heteroSumInterval_subset`, `theorem4_heteroSumIntervalSymm_subset` |
| Sec. 6, Theorem 5 | `Products.lean` | `theorem5_prodInterval_subset` |
| Sec. 7, Theorem 6 & intervals $I_1$–$I_4$ | `Products.lean` | `theorem6_heteroProdIntervalLeft_subset`, `theorem6_heteroProdIntervalRight_subset`, `section7_splitProd_I1_subset`–`section7_splitProd_I4_subset` |
| Sec. 8, $C^1$ products | `Products.lean` | `c1ProdInterval_subset_of_normOne`, `c1ProdInterval_subset_of_hasDerivAt`, `c1ProdInterval_subset_rescaled` |
| Formalization notes witnesses & sanity checks | `ErrataWitnesses.lean` | `erratum_theorem3_*`, `erratum_section8_prod_disjoint_without_normalization`, `nonvacuity_theorem3_witness`, `nonvacuity_theorem5_witness` |
