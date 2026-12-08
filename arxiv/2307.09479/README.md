# A Model of Competitive Assortment Planning Algorithm (`arXiv:2307.09479v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Dipankar Das**, *"A Model of Competitive Assortment Planning Algorithm"* (`arXiv:2307.09479v1`, 2023), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record statement, proof-step, table-entry, and minor typographical notes identified during the Lean 4 formalization of Dipankar Das, *"A Model of Competitive Assortment Planning Algorithm"* (`arXiv:2307.09479v1`, `manuscript.tex`).

### 1. Lemma 1: Ascending vs. Descending Ordering of Revenue-Maximizing Rankings

- **Source location**: `arXiv:2307.09479v1`, `manuscript.tex`, Section 3.2.3, Lemma 1 (lines 260–262) and Mathematical Appendix, Lemma 1 and proof (lines 295–323); see also Section 2 (line 72) and the Stage 2 display equation (Section 3.2.1, lines 187–190).
- **Source statement**: Lemma 1 states that for a fixed attention span $y$ and an assortment $S$ with $|S| = y$ satisfying the Stage 1 and Stage 2 review thresholds $\tilde{n}$ and $\breve{n}$, a ranking $\sigma^y \in \pi(S)$ that maximizes $\mathcal{R}(\sigma, y)$ deploys products in *"ascending order"* ($\sigma^y(i) \le \sigma^y(i+1)$ for $i = 1, \dots, |S| - 1$).
- **Analysis**:
  In the proof of Lemma 1 (`manuscript.tex`, lines 307–322), the author considers a ranking $\sigma$ with an adjacent pair $(i, i+1)$ satisfying $p_{\sigma(i)} < p_{\sigma(i+1)}$ and $p_{\sigma(i)}\omega_{\sigma(i)} < p_{\sigma(i+1)}\omega_{\sigma(i+1)}$, defines $\acute{\sigma}$ by swapping positions $i$ and $i+1$, and derives the algebraic difference (lines 312–316):
  $$\mathcal{R}(\sigma, y) - \mathcal{R}(\acute{\sigma}, y) = \Pr_{\sigma(i)}(\sigma)\left(p_{\sigma(i)}\omega_{\sigma(i)} - p_{\sigma(i+1)}\omega_{\sigma(i+1)}\right)\lambda_{\sigma(i)}\lambda_{\sigma(i+1)}.$$
  Because $p_{\sigma(i)}\omega_{\sigma(i)} - p_{\sigma(i+1)}\omega_{\sigma(i+1)} < 0$ (noted on line 320) and $0 < \lambda_k < 1$, this difference is strictly negative ($\mathcal{R}(\sigma, y) < \mathcal{R}(\acute{\sigma}, y)$, whereas lines 311 and 317–318 print `>` before line 322 concludes *"Therefore, $\sigma$ cannot be optimal"*). Thus, any ranking with $p_{\sigma(i)}\omega_{\sigma(i)} < p_{\sigma(i+1)}\omega_{\sigma(i+1)}$ is strictly improved by swapping positions $i$ and $i+1$. Consequently, a revenue-maximizing permutation $\sigma^y \in \pi(S)$ must deploy products in **descending** (non-increasing) order of per-sale platform revenue $p_{\sigma^y(i)}\omega_{\sigma^y(i)} \ge p_{\sigma^y(i+1)}\omega_{\sigma^y(i+1)}$ (and, under uniform commission shares $\omega_k = \omega > 0$, descending order of price $p_{\sigma^y(i)} \ge p_{\sigma^y(i+1)}$, which matches the Stage 2 ranking rule $p_{(1)} \ge p_{(2)} \ge \dots \ge p_{(k)}$ in the Stage 2 display equation, Section 3.2.1, line 187).
- **Lean counterexamples and amended theorems** (`Papers/arxiv_2307_09479/CascadeRevenue.lean` and `Papers/arxiv_2307_09479/CollusiveRanking.lean`):
  - Counterexamples to ascending price order: `Papers.arxiv_2307_09479.lemma1_ascending_price_counterexample` (fixed probabilities), `Papers.arxiv_2307_09479.lemma1_ascending_price_logit_counterexample` (explicitly realized via `productLogitDemand`), and `Papers.arxiv_2307_09479.lemma1_ownBrand_ascending_price_counterexample` (own-brand asymmetry $\omega_1 = 1 > \omega_0 = 1/2$) exhibit two-product catalogs satisfying all standing assumptions and two-stage review thresholds for which the ascending-price ranking earns strictly smaller expected revenue than the descending-revenue ranking.
  - Exact adjacent-swap identities: `Papers.arxiv_2307_09479.cascadeRevenueFixed_sub_swapSlots`, `Papers.arxiv_2307_09479.ProductCatalog.expectedRevenueFixed_sub_swapSlots`, and `Papers.arxiv_2307_09479.cascadeRevenueExpected_sub_swapSlots`.
  - Sharp repaired global and local optimality theorems: `Papers.arxiv_2307_09479.lemma1_optimal_descending_unitPlatformRevenue`, `Papers.arxiv_2307_09479.lemma1_optimal_descending_price`, `Papers.arxiv_2307_09479.lemma1_descending_maximizes_revenue_perm`, `Papers.arxiv_2307_09479.lemma1_descending_maximizes_revenue_finset`, `Papers.arxiv_2307_09479.lemma1_descending_maximizes_revenue_iff`, and `Papers.arxiv_2307_09479.lemma1_proposition1_twoStage_optimal_assortment`.

### 2. Proposition 3 Proof Step: Single-Slot vs. Total Expected Revenue Comparison

- **Source location**: `arXiv:2307.09479v1`, `manuscript.tex`, Section 3.3, Remark following Proposition 3 (line 290) and Mathematical Appendix, proof of Proposition 3 (lines 360–376).
- **Source statement**: The statement of Proposition 3 (lines 284–286 and 360) asserts that placing a lower-ranked product $4$ in the middle of two higher-scoring products $1$ and $3$ ($\sigma^2 = 1\text{-}4\text{-}3$ vs. $\sigma^1 = 1\text{-}2\text{-}3$, with $\lambda_4 < \lambda_3 < \lambda_2 < \lambda_1$) increases the purchase probability of product $3$ but does not guarantee that expected revenue is maximized. In the Remark on line 290 and proof step on line 375, the text states that $\mathcal{R}(\sigma^2, 3) > \mathcal{R}(\sigma^1, 3)$ requires the second-slot terms to satisfy $(1 - \lambda_1)\lambda_4 p_4 \omega_4 > (1 - \lambda_1)\lambda_2 p_2 \omega_2$, i.e., $\lambda_4 p_4 \omega_4 > \lambda_2 p_2 \omega_2$.
- **Analysis**:
  The main claim of Proposition 3 holds without modification (`proposition3_collusive_revenue_lt`): whenever $p_2 \omega_2 \ge p_3 \omega_3$ and $p_2 \omega_2 \ge p_4 \omega_4$ (as in any Stage 2 price-ordered assortment with uniform commission shares), $\mathcal{R}(\sigma^2, 3) < \mathcal{R}(\sigma^1, 3)$ always holds. However, in the intermediate step on line 375, because the third-slot term in $\mathcal{R}(\sigma^2, 3)$ is strictly larger than in $\mathcal{R}(\sigma^1, 3)$ by $(1 - \lambda_1)(\lambda_2 - \lambda_4)\lambda_3 p_3 \omega_3 > 0$, the exact necessary and sufficient condition for $\mathcal{R}(\sigma^2, 3) > \mathcal{R}(\sigma^1, 3)$ (when $\lambda_1 < 1$) is
  $$\lambda_2 p_2 \omega_2 - \lambda_4 p_4 \omega_4 < (\lambda_2 - \lambda_4)\lambda_3 p_3 \omega_3.$$
  Thus $\lambda_4 p_4 \omega_4 > \lambda_2 p_2 \omega_2$ is a **sufficient** condition for $\mathcal{R}(\sigma^2, 3) > \mathcal{R}(\sigma^1, 3)$, rather than a necessary condition when $p_3 \omega_3$ is larger than $p_2 \omega_2$.
- **Lean counterexample and amended theorems** (`Papers/arxiv_2307_09479/CollusiveRanking.lean` and `Papers/arxiv_2307_09479/Benchmark.lean`):
  - Counterexample to necessity of $\lambda_4 p_4 \omega_4 > \lambda_2 p_2 \omega_2$: `Papers.arxiv_2307_09479.proposition3_proof_step_counterexample` gives four products satisfying $0 < \lambda_4 < \lambda_3 < \lambda_2 < \lambda_1 < 1$, $0 < p_4 < p_2$, $p_1, p_3 > 0$, and $\omega_k = 1$ for which $\lambda_4 p_4 \omega_4 = 0.5 < 4 = \lambda_2 p_2 \omega_2$ while $\mathcal{R}(\sigma^1, 3) = 61 < 63.75 = \mathcal{R}(\sigma^2, 3)$.
  - Exact difference identity and equivalence: `Papers.arxiv_2307_09479.threeSlotRevenue_replace_middle_sub`, `Papers.arxiv_2307_09479.threeSlotRevenue_lt_replace_middle_iff`, and `Papers.arxiv_2307_09479.threeSlotRevenue_lt_of_slot2_revenue_lt`.
  - Main Proposition 3 theorems: `Papers.arxiv_2307_09479.proposition3_collusive_revenue_lt`, `Papers.arxiv_2307_09479.proposition3_collusive_revenue_lt_of_equal_commission`, `Papers.arxiv_2307_09479.ProductCatalog.proposition3_collusive_revenue_lt`, `Papers.arxiv_2307_09479.ProductCatalog.proposition3_collusive_revenue_lt_of_equal_commission`, `Papers.arxiv_2307_09479.proposition3_ownBrand_collusive_incentive`, and the Table 1 verification `Papers.arxiv_2307_09479.table1_expectedRevenueFixed_ADF_lt_ABF`.

### 3. Table 2 Column (6) Entry for Product C

- **Source location**: `arXiv:2307.09479v1`, `manuscript.tex`, Section 2, Table 2 (line 109).
- **Source statement**: For Product C (Table 1 row 3: $n_C = 2858$ reviews, average rating $\bar{q}_C = 3.5$), Table 2 Column (6) (`(6) = (2) X (3)`) prints `100003`.
- **Analysis and impact**: Exact multiplication gives $n_C \bar{q}_C = 2858 \times 3.5 = 10003$ rather than `100003`. As verified in `Papers.arxiv_2307_09479.table2_col6_prodC_exact` and `Papers.arxiv_2307_09479.table1_prodC_fails_stageOneThreshold_both_variants` (`Papers/arxiv_2307_09479/Benchmark.lean`), Product C ($n_C = 2858$) lies far below the Stage 1 threshold under both the exact numerator sum ($\tilde{n} = 558289.5 / 40 = 13957.2375$) and the printed numerator sum ($648289.5 / 40 = 16207.2375$), so the Stage 1 shortlist $\{A, B, F\}$ and all downstream Stage 2 rankings and comparisons in Table 2 are unaffected.

### 4. Minor Typographical Notes in Equations (1), (3), Definition 2, and Stage 2

- **Equations (1) and (3) (Section 3.2.1)**: In Equations (1) and (3), the right-hand side expressions contain typographical mismatched parentheses in the exponent $\exp(E(\mu \mid \Phi_t) - p_t - g(\gamma_k))$ (and an extraneous $E($ in Equation (3)). The formalization uses the intended logit transform $\lambda(\chi_{n,k,t}) = \exp(\chi_{n,k,t}) / (1 + \exp(\chi_{n,k,t}))$ with $\chi_{n,k,t} = E[\mu \mid \Phi_{n,k,t}] - p_{n,k,t} - g(\gamma_k)$ (`Papers.arxiv_2307_09479.logitDemand`, `Papers.arxiv_2307_09479.productLogitDemand`).
- **Definition 2 and Stage 2 display equation (Section 3.2.1)**: In Definition 2, the prose prints $\tilde{n}$ immediately before defining the Stage 2 price-weighted review threshold $\breve{n} = (\sum_{k=1}^K p_{k \mid t} n_{k \mid t}) / (\sum_{k=1}^K p_{k \mid t})$, and in the Stage 2 display equation the tie-breaking inequality prints $n_t \ge \tilde{n}$ on the left-hand side alongside $n_t \ge \breve{n}$ on the right-hand side. The formalization uniformly applies the Stage 2 threshold $\breve{n}$ (`Papers.arxiv_2307_09479.stageTwoThreshold`, `Papers.arxiv_2307_09479.IsStageTwoRanked`).

## Source & Attribution

- **Title**: *A Model of Competitive Assortment Planning Algorithm*
- **Author(s)**: Dipankar Das
- **Copyright**: Copyright © 2023 Dipankar Das (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.09479 (`arXiv:2307.09479v1`); arXiv econ.TH (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, equations, lemmas, propositions, and empirical table calculations in `arXiv:2307.09479v1` under standard Lean axioms:

1. **Customer Choice, Logit Demand, Bayesian Review Updating, and Two-Stage Thresholds (`Section 3.2.1`)**:
   - Strictly increasing position search costs $g$ (both 0-indexed and 1-indexed), customer valuation $x_{n,k,t} = \beta - \alpha p_{n,k,t} + q_{n,k,t} - g(\gamma_k)$, normalized valuation $q_{n,k,t} - p_{n,k,t} - g(\gamma_k)$, conditional expected utility $\chi_{n,k,t} = \mathbb{E}[\mu \mid \Phi_{n,k,t}] - p_{n,k,t} - g(\gamma_k)$, and discrete-choice argmax optimal purchase selection (`IsOptimalChoice`).
   - Multinomial logit demand function $\lambda(p_t, \Phi_t, \gamma_k) = \frac{\exp(\chi_{n,k,t})}{1 + \exp(\chi_{n,k,t})}$ (`logitDemand`, bridged to `Real.sigmoid`), strict bounds $\lambda \in (0, 1)$, log-odds inversion, comparative statics, and randomized permutation-distribution demand (`randomizedProductDemand` over `PMF (Equiv.Perm (Fin K))`).
   - Recursive review platform state $(n_t, \bar{q}_t)$ updates upon purchase/no-purchase events and proof that $\bar{q}_t = \frac{1}{n_t}\sum_{i=1}^{n_t} q_{t(i)}$ after any finite purchase history.
   - Conjugate normal-normal Bayesian posterior distribution `gaussianPosterior` via `Mathlib`'s `Measure.tilted` and `PaperLib`'s `gaussianChannelPosterior`, establishing exact agreement with `gaussianReal (posteriorMean ...) (posteriorVariance ...)`, posterior expectation $\mu_t = \frac{1}{\rho n_t + 1}\mu_0 + \frac{\rho n_t}{\rho n_t + 1}\bar{q}_t$ ($\rho = \sigma_0^2 / \sigma^2$), posterior variance $\sigma_t^2 = \frac{\sigma_0^2}{\rho n_t + 1}$, sequential Bayesian updating, and completion-of-the-square quadratic Bayes risk minimization.
   - Stage 1 quality-weighted review threshold $\tilde{n} = \frac{\sum_{k=1}^K \bar{q}_k n_k}{\sum_{k=1}^K \bar{q}_k}$ (**Definition 1**) and Stage 2 price-weighted review threshold $\breve{n} = \frac{\sum_{k=1}^K p_k n_k}{\sum_{k=1}^K p_k}$ (**Definition 2**), shortlist nonemptiness, constructive sorting existence (`IsStageOneRanked`, `IsStageTwoRanked` via `List.insertionSort`), and the general iterative Stage 2 peeling algorithm `iterativeStageTwoSelect`.

2. **Sequential Cascade Revenue Model, Lemma 1, and Proposition 1 (`Sections 3.2.1–3.2.3` and `Mathematical Appendix`)**:
   - Sequential cascade viewing probability $\Pr_{\sigma(k)}(\sigma) = \prod_{i=1}^{k-1} (1 - \lambda_{\sigma(i)})$, unconditional slot purchase probability $\left(\prod_{i=1}^{k-1} (1 - \lambda_{\sigma(i)})\right)\lambda_{\sigma(k)}$, and the telescoping probability conservation identity across $m$ displayed slots.
   - Expected platform revenue $\mathcal{R}(\sigma, y) = \sum_{k=1}^{y \wedge M} \left(\prod_{i=1}^{k-1} (1 - \lambda_{\sigma(i)})\right)\lambda_{\sigma(k)} p_{\sigma(k)} \omega_{\sigma(k)}$ for fixed attention span $y$ (**Equation 4**) and total expected revenue $\mathbb{E}[\mathcal{R}(\sigma, Y)] = \sum_{y=1}^M h_y \mathcal{R}(\sigma, y) = \sum_{y=1}^M \left(\prod_{i=1}^{y-1} (1 - \lambda_{\sigma(i)})\right)\lambda_{\sigma(y)} p_{\sigma(y)} \omega_{\sigma(y)} H_y$ over random attention span $Y$ (**Equation 5**), proved via summation by parts.
   - Non-cannibalization of earlier slots by later slots and monotonicity in slot capacity $M$ and attention span $y$.
   - Exact adjacent-swap revenue difference identities for both fixed (`cascadeRevenueFixed_sub_swapSlots`) and random (`cascadeRevenueExpected_sub_swapSlots`) attention spans, own-brand promotion incentive ($\omega_j = 1$), global permutation optimality characterization via inversion-count induction for **Lemma 1**, and equal-access, exposure, and viewing-probability invariance characterizations for **Proposition 1**.

3. **Collusive Middle-Slot Replacement and Section 2 E-Commerce Benchmark (`Sections 2` and `3.3` and `Mathematical Appendix`)**:
   - **Proposition 2**: placing a lower-demand product ($\lambda_4 < \lambda_2$) in position 2 between two higher-ranked products $1$ and $3$ ($0 \le \lambda_4 < \lambda_3 < \lambda_2 < \lambda_1 < 1$) strictly increases the purchase probability of product $3$ in position 3 from $(\lambda_3 - \lambda_1\lambda_3)(1 - \lambda_2)$ to $(\lambda_3 - \lambda_1\lambda_3)(1 - \lambda_4)$, together with the general $m$-slot cascade and catalog formulations.
   - **Proposition 3**: exact 3-slot revenue comparison between $\sigma^1 = (1, 2, 3)$ and $\sigma^2 = (1, 4, 3)$, proving that under Stage 2 price ordering ($p_2 \omega_2 \ge p_3 \omega_3$ and $p_2 \omega_2 \ge p_4 \omega_4$) and $0 \le \lambda_4 < \lambda_3 < \lambda_2 < \lambda_1 < 1$, the collusive ranking $\sigma^2$ strictly decreases platform expected revenue ($\mathcal{R}(\sigma^2, 3) < \mathcal{R}(\sigma^1, 3)$) despite increasing product $3$'s purchase probability, contrasted with the own-brand self-preferencing incentive when $\omega_4 = 1 > \omega_2$.
   - Complete verification of the 10-product e-commerce dataset from **Figure 4**, **Table 1**, and **Table 2** ($A, B, C, D, E, F, G, H, I, J$), confirming the Stage 1 cutoff $\tilde{n} = 558289.5 / 40 = 13957.2375$, Stage 1 shortlist $\{A, B, F\}$, Stage 1 ranking `[F, A, B]`, `iterativeStageTwoSelect` producing the competitive ranking `[A, B, F]`, the empirical comparison between `A-B-F` and `A-D-F`, and joint intended-domain non-vacuity.

## Module Structure

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2307_09479/Defs.lean` | Core model definitions, unfolding `_def`/`_iff` APIs, `ReviewState`, Bayesian Gaussian posterior objects, two-stage thresholds and ranking predicates, `ProductCatalog`, and sequential cascade revenue definitions. |
| `Papers/arxiv_2307_09479/BayesianChoice.lean` | Search cost monotonicity, optimal discrete choice, logit and randomized permutation-distribution demand (`Real.sigmoid`), sequential review averages, and conjugate normal-normal Bayesian posterior proofs via `Measure.tilted` and `gaussianChannelPosterior` (`Section 3.2.1`). |
| `Papers/arxiv_2307_09479/Shortlisting.lean` | Stage 1 and Stage 2 threshold bounds and nonemptiness (`Definitions 1 & 2`), constructive `List.insertionSort` ranking existence (`IsStageOneRanked`, `IsStageTwoRanked`), and the well-founded iterative Stage 2 peeling algorithm `iterativeStageTwoSelect` (`Sections 2` and `3.2.1`). |
| `Papers/arxiv_2307_09479/CascadeRevenue.lean` | Cascade viewing and slot purchase probabilities, probability conservation, Equations (4) and (5) via summation by parts, non-cannibalization, fixed- and random-attention adjacent-swap identities, global **Lemma 1** permutation optimality via inversion-count induction, and **Proposition 1** viewing-probability invariance (`Sections 3.2.1–3.2.3` and `Appendix`). |
| `Papers/arxiv_2307_09479/CollusiveRanking.lean` | Unified two-stage **Proposition 1** equal-access and **Lemma 1** global optimality theorems, **Proposition 2** and **Proposition 3** (abstract, $m$-slot, and `ProductCatalog` forms), sharpened Proposition 3 necessity counterexample, and own-brand collusive self-preferencing (`Section 3.3` and `Appendix`). |
| `Papers/arxiv_2307_09479/Benchmark.lean` | Complete arithmetic and algorithmic verification of the 10-product benchmark in Figure 4 and Tables 1–2 (`table1_iterativeStageTwoSelect`, `table1_collusive_proposition3`, and `table1_joint_nonvacuity`, `Section 2`). |
| `Papers/arxiv_2307_09479/` | Top-level umbrella module re-exporting all submodules for `arXiv:2307.09479v1`. |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2307_09479
lake exe axioms --module Papers.arxiv_2307_09479
```
