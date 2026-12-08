# Approximate Model Counting: Is SAT Oracle More Powerful than NP Oracle?

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system) of **arXiv:2306.10281v1**.

## Formalization Notes

This section records mathematical inaccuracies and statement-vs.-proof discrepancies identified in the compiled LaTeX source of Diptarka Chakraborty, Sourav Chakraborty, Gunjan Kumar, and Kuldeep S. Meel, *Approximate Model Counting: Is SAT Oracle More Powerful than NP Oracle?* (`arXiv:2306.10281v1`, the source archive), along with mechanized counterexamples under the paper's standing assumptions and proved repairs in Lean 4 (`Papers.arxiv_2306_10281`).

---

### 1. Unthresholded Unit Prefactor in the $k$-Wise Independent Chernoff Bound (Lemma 2.1, `mainfile.tex:212-219`)

- **Compiled statement (`arXiv:2306.10281v1`, `mainfile.tex:212-219`)**: Lemma 2.1 states that if $X$ is a sum of $k$-wise independent random variables in $[0, 1]$ with $\mu = \mathbb{E}[X]$, then:
  1. For any $\gamma \le 1$ and $k \ge \gamma^2 \mu$, $\Pr[|X - \mu| \ge \gamma \mu] \le \exp(-\gamma^2 \mu / 3)$;
  2. For any $\gamma \ge 1$ and $k \ge \gamma \mu$, $\Pr[|X - \mu| \ge \gamma \mu] \le \exp(-\gamma \mu / 3)$.
- **Why the literal statement fails**: Without either a constant prefactor larger than $1$ or a minimum-expectation threshold on $\gamma^2 \mu$ (respectively $\gamma \mu$), both items fail for small $\mu$. Taking two independent $[0,1]$-valued random variables $X_0, X_1$ on `Bool × Bool` with $X_0$ uniform Bernoulli and $X_1 \equiv 0$, we have $\mu = 1/2$, $\gamma = 1$, and $k = 2 \ge 1/2$, satisfying both $\gamma \le 1$ and $\gamma \ge 1$, while $|X_0 + X_1 - 1/2| = 1/2 = \gamma \mu$ everywhere, so
  $$\Pr[|X - \mu| \ge \gamma \mu] = 1 > \exp(-1/6) = \exp(-\gamma^2 \mu / 3) = \exp(-\gamma \mu / 3).$$
- **Formalized counterexamples**:
  - `Papers.arxiv_2306_10281.kWise_chernoff_unthresholded_counterexample` (`Papers/arxiv_2306_10281/InformationBounds.lean`)
  - `ProbabilityTheory.exists_bernoulli_not_kWiseChernoff_unthresholded` (`PaperLib/Probability/Concentration/KWiseChernoff.lean`)
- **Proved repair**: The Schmidt–Siegel–Srinivasan tail inequalities hold globally with constant prefactor $400$ (`Papers.arxiv_2306_10281.kWise_chernoff_small` and `kWise_chernoff_large`), and hold with unit prefactor $1$ under the threshold $400 \le \gamma^2 \mu$ or $400 \le \gamma \mu$ (`Papers.arxiv_2306_10281.kWise_chernoff_exp_small` and `kWise_chernoff_exp_large`). In the paper's hard-instance proofs (Lemma 3.3), expectations and deviations are $\ge (\log n)^5$, so the thresholded or prefactor-$400$ bounds leave the asymptotic argument unchanged.

---

### 2. Omitted Uniform-Prior Hypothesis in Fano's Inequality (Theorem 2.3, `mainfile.tex:338-344`)

- **Compiled statement (`arXiv:2306.10281v1`, `mainfile.tex:338-344`)**: Theorem 2.3 states that for any discrete random variables $X$ and $\hat{X}$ taking values in $\mathcal{V}$,
  $$\Pr[\hat{X} \neq X] \ge 1 - \frac{I(X; \hat{X}) + \log 2}{\log |\mathcal{V}|}.$$
- **Why the literal statement fails**: In general, Fano's inequality lower-bounds $\Pr[\hat{X} \neq X]$ in terms of $H(X) - I(X; \hat{X})$, which equals $\log |\mathcal{V}| - I(X; \hat{X})$ when $X$ is uniform on $\mathcal{V}$ (with $|\mathcal{V}| \ge 2$). Without uniformity, $H(X)$ can be $0$ even when $|\mathcal{V}| = 4$. Taking $\mathcal{V} = \mathrm{Fin}\, 4$, $P = \delta_0$, and $X = \hat{X} = \mathrm{id}$ gives $\Pr[\hat{X} \neq X] = 0$ and $I(X; \hat{X}) = 0$, whereas
  $$1 - \frac{I(X; \hat{X}) + \log 2}{\log |\mathcal{V}|} = 1 - \frac{\log 2}{\log 4} = \frac{1}{2} > 0.$$
- **Formalized counterexample**: `Papers.arxiv_2306_10281.fano_counterexample_nonuniform` (`Papers/arxiv_2306_10281/InformationBounds.lean`).
- **Proved repair**: Under the hypotheses $|\mathcal{V}| \ge 2$ and uniform distribution of $X$ on $\mathcal{V}$, the exact stated bound holds and is proved in `Papers.arxiv_2306_10281.fano_uniform_error_lower_bound` (`Papers/arxiv_2306_10281/InformationBounds.lean`). In Theorem 1.2, $X = \ell$ is sampled uniformly from the level grid, so uniformity holds in all uses.

---

### 3. Denominator Exponent in Lemma 3.3 (`mainfile.tex:573-609`)

- **Compiled statement (`arXiv:2306.10281v1`, `mainfile.tex:573-609`)**: Lemma 3.3 asserts that with probability at least $1 - \frac{2^{O(q^2)}}{n^{(\log n)^4}}$, all decision-tree nodes $v$ and atoms $A \in \mathsf{At}(U_v)$ satisfy items (1)–(3) simultaneously. In particular, line 605 claims that for $\mathrm{N}_\ell(U_v) \le (\log n)^5$ and $\gamma_v = (\log n)^5 / \mathrm{N}_\ell(U_v)$,
  $$\Pr[|U_v \cap \mathsf{sol}(\phi_\ell)| \ge \gamma_v \mathrm{N}_\ell(U_v)] \le \exp(-\gamma_v \mathrm{N}_\ell(U_v) / 3) \le O\!\left(\frac{1}{n^{(\log n)^4}}\right)$$
  (which also omits the factor $1/3$ in the exponent $\gamma_v \mathrm{N}_\ell(U_v) / 3 = (\log n)^5 / 3$ and uses the unproved threshold $\frac{1}{3}$, whereas the Schmidt–Siegel–Srinivasan tilt $t = \ln 2$ gives rate $\ln 2 - 1/2 \approx 0.193$ rather than $1$ or $1/3$). (In addition, line 591 writes $\Pr[|U_v \cap \mathsf{sol}(\phi_\ell)| \ge (\frac{1}{\mathrm{N}_\ell(U_v)} - 1)\mathrm{N}_\ell(U_v)] \le 2 \mathrm{N}_\ell(U_v)$ by Markov's inequality on $|X - \mu|$ instead of applying Markov directly to $X \ge 1$ to obtain $\le \mathrm{N}_\ell(U_v)$.)
- **Why the literal statement fails**: Even for a $1$-query deterministic semi-oblivious counter $D$ querying an unseen set $U$ of cardinality $\lceil (\log n)^5 \rceil \cdot 2^{\lceil n^{1/2} \rceil}$, the failure probability of item (3) exceeds $C / n^{(\log n)^4}$ for every $C > 0$ and all sufficiently large $n$: using $k = (\log n)^9 > 2 \lceil (\log n)^5 \rceil$, $k$-wise moment comparison to i.i.d. Bernoulli trials yields a lower tail bound on $\Pr[|U \cap \mathsf{sol}(\phi_{\ell_0})| > 2 (\log n)^5]$ larger than $\exp(-0.75 (\log n)^5) \gg C / n^{(\log n)^4}$.
- **Formalized counterexample**: `Papers.arxiv_2306_10281.conc_ine_exponent_four_counterexample` (`Papers/arxiv_2306_10281/HardInstance.lean`).
- **Proved repair**: With a constant factor in the exponent, all three items hold simultaneously across every node and atom with probability at least
  $$1 - \frac{4 \cdot 2^{3q^2 + 3q} n}{n^{(\log n)^4 / 30}}$$
  (`Papers.arxiv_2306_10281.prob_satisfiesTraceConc_ge`), and hence at least $1 - \frac{4 \cdot 2^{3q^2 + 3q} n}{n^{(\log n)^3}}$ for $\log n \ge 10$ (`Papers.arxiv_2306_10281.prob_satisfiesTraceConc_ge_log_cube`, `Papers/arxiv_2306_10281/HardInstanceConc.lean`), which suffices for the mutual-information bound and Theorem 1.2.

---

### 4. Decoding and Arithmetic Slips in the Proof of Theorem 1.2 (`mainfile.tex:645-648, 716`)

- **Compiled text (`arXiv:2306.10281v1`, `mainfile.tex:645-648, 716`)**:
  1. Theorem 1.2 (`introduction.tex:66-71`) is stated for $\varepsilon < 1/2$ and $\delta \le 1/6$, yet line 646 asserts $\varepsilon \le 1/3$ to deduce $|\mathsf{Est} - f_\ell| \le \frac{1}{2} f_\ell$ for $f_\ell = 2^n / 2^\ell$.
  2. Lines 647–648 claim $|f_\ell - f_{\ell'}| > \frac{1}{2} f_\ell$ for every integer $\ell' \neq \ell$ and decode via $\hat{X} = \arg\min_{\ell'} |f_{\ell'} - \mathsf{Est}|$.
  3. Line 716 writes $1 - \frac{q \log \log n}{\log n} \le \frac{1}{3} + \Pr[\mathsf{Good}]$ in place of $\frac{1}{3} + \Pr[\neg \mathsf{Good}]$.
- **Why the literal decoding step fails**: For $\ell' = \ell + 1$, $f_{\ell+1} = \frac{1}{2} f_\ell$, so $|f_\ell - f_{\ell+1}| = \frac{1}{2} f_\ell$ (equality, not strict inequality). Moreover, for $\varepsilon = 2/5 < 1/2$ at $n = 16$ with $\ell = 2 \in \mathsf{levelRange}(16)$, exact count $f_2 = 2^{14}$, and valid $(2/5)$-approximation $\mathsf{Est} = f_2 / (1 + 2/5)$, the adjacent level $\ell' = 3 \in \mathsf{levelRange}(16)$ satisfies $|f_3 - \mathsf{Est}| < |f_2 - \mathsf{Est}|$, causing linear nearest-neighbor $\arg\min$ decoding to misclassify $\ell = 2$ as $\ell' = 3$.
- **Formalized counterexample**: `Papers.arxiv_2306_10281.linear_argmin_half_counterexample` (`Papers/arxiv_2306_10281/MainTheorem.lean`).
- **Proved repair**: Restricting the uniform prior to a constant-step subgrid `spacedLevelRange n s` with spacing $s = \max(2, \lceil \log_2 \lceil 2(1+\varepsilon)^2 \rceil \rceil + 1)$ and replacing linear $\arg\min$ with multiplicative interval decoding (`levelDecode`) renders the acceptance intervals disjoint for all $\varepsilon \ge 0$, and tracking $\Pr[\neg \mathsf{Good}]$ cleanly yields Theorem 1.2 for all $\varepsilon \ge 0$ and $\delta < 1$ (`Papers.arxiv_2306_10281.satSample_query_lower_bound` and `thm_main2`) as well as Theorem 1.1 (`satOracle_query_lower_bound` and `thm_main`).

---

### 5. Conditioning on $Y_i = 0$ in Lemma 3.5, Part 3 (`mainfile.tex:804, 837, 900`)

- **Compiled statement vs. proof (`arXiv:2306.10281v1`)**: The statement of Lemma 3.5, Part 3 (`mainfile.tex:804`) writes only "Conditioned on the event that $Y_1 = 0, \dots, Y_{i-1} = 0$", whereas the proof of Part 3 (`mainfile.tex:837, 900`) conditions on $Y_j = 0$ for all $j \le i$ (including $Y_i = 0$).
- **Formalization**: In `Papers.arxiv_2306_10281.fiber_mutualInfo_le_of_forall_regimeInd_false` (`Papers/arxiv_2306_10281/MutualInfoBound.lean`), the fiber hypothesis includes `w.1 = false` (corresponding to $Y_i = 0$) alongside $Y_j = 0$ for all $j < i$, matching the paper's proof. Combined with Part 1 (`Papers.arxiv_2306_10281.fiber_mutualInfo_le_of_exists_regimeInd_true`, which covers the complementary fibers where $Y_j = 1$ for some $j \le i$) and Part 2 (`Papers.arxiv_2306_10281.condMutualInfo_regimeInd_le`), all fibers are covered and combine to prove Lemma 3.4 (`Papers.arxiv_2306_10281.mutualInfo_augTraceRV_le` and `Papers.arxiv_2306_10281.mutualInfo_configTupleRV_le`).

## Source & Attribution

- **Title**: *Approximate Model Counting: Is SAT Oracle More Powerful than NP Oracle?*
- **Author(s)**: Diptarka Chakraborty, Sourav Chakraborty, Gunjan Kumar, Kuldeep S. Meel
- **Copyright**: Copyright © 2023 Diptarka Chakraborty, Sourav Chakraborty, Gunjan Kumar, Kuldeep S. Meel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.10281 (`arXiv:2306.10281`); DOI: https://doi.org/10.4230/LIPIcs.ICALP.2023.129; Published (cs.CC, DOI 10.4230/LIPIcs.ICALP.2023.129)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This formalization covers all definitions, technical lemmas, reductions, hard-instance concentration bounds, mutual-information chain-rule estimates, and main query-complexity lower bounds of `arXiv:2306.10281v1` inside `namespace Papers.arxiv_2306_10281`. Every declaration is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) without custom axioms or external conjectures.

The main theorems proved in `Papers.arxiv_2306_10281` are:

- **Theorem 1.2 (`thm_main2`, `satSample_query_lower_bound`)**: Any randomized adaptive $q$-query $(\varepsilon, \delta)$-approximate $\mathsf{SAT\textrm{-}Sample}$ model counter on $n$-variable Boolean formulas satisfies $q \ge c \cdot \frac{\log n}{\log \log n}$ for $n \ge N_0$ (proved in general for all $\varepsilon \ge 0$ and $\delta < 1$, and specialized to $\varepsilon \in [0, 1/2)$, $\delta \le 1/6$).
- **Theorem 1.1 (`thm_main`, `satOracle_query_lower_bound`)**: The same $\Omega(\log n / \log \log n)$ query lower bound holds for every randomized adaptive $q$-query $(\varepsilon, \delta)$-approximate $\mathsf{SAT}$-oracle model counter (for all $\varepsilon \ge 0, \delta < 1$ and specialized to $\varepsilon, \delta \in (0, 1)$).

Where compiled statements or proof steps in `arXiv:2306.10281v1` require corrected hypotheses or quantitative bounds, genuine counterexamples and proved repairs are recorded in `## Formalization Notes`.

## Module Map

### Paper Modules (`Papers/arxiv_2306_10281`)

| Module | Content | Source correspondence |
|---|---|---|
| `Papers/arxiv_2306_10281/` | Umbrella `public import` re-exporting all 17 paper modules | Full paper |
| `Papers/arxiv_2306_10281/Defs.lean` | Solution sets `sol`, Boole–Shannon synthesis `formulaOfSet`, `IsApproxEst`, `satSampleOracle`, `IsSatOracle`, adaptive `DetQueryCounter` and `RandQueryCounter`, `IsSatSampleApproxCounter`, `IsSatOracleApproxCounter` | Sections 1–2 |
| `Papers/arxiv_2306_10281/YaoMinimax.lean` | Yao's minimax principle for finite/PMF tables (`yao_minimax_pmf`, `yao_minimax_finite_table`) and exact $2^n$-query counter witness (`exists_exact_queryCounter`) | Section 2 |
| `Papers/arxiv_2306_10281/OracleReduction.lean` | Query deduplication `DetQueryCounter.dedup` and simulation reduction from $\mathsf{SAT}$-oracle counters to $\mathsf{SAT\textrm{-}Sample}$ counters (`exists_satSampleCounter_of_satOracleCounter`) | Section 1.1 / Reduction |
| `Papers/arxiv_2306_10281/ConditionalMutualInfo.lean` | Data-processing inequalities, finite chain rule `mutualInfoRV_chainRule_fin`, binary conditional MI bound `condMutualInfoRVReal_bool_le_log_two`, and fiberwise CMI decomposition | Section 2 |
| `Papers/arxiv_2306_10281/InformationBounds.lean` | $k$-wise Chernoff bounds (`kWise_chernoff_*`), Scarlett–Cevher KL auxiliary-distribution bound (`mutualInfo_le_of_forall_klDiv_le`), mixture KL convexity, and Fano's inequality (`fano_uniform_error_lower_bound`) + counterexamples | Section 2 |
| `Papers/arxiv_2306_10281/SetAtoms.lean` | Boolean atoms `atom`/`atomsGen`, seen sets `seenSet`, step configurations `StepConfig`, trace prefixes `StepTrace`, and `candidateUnseenFamily` | Section 3.1 |
| `Papers/arxiv_2306_10281/SemiObliviousDefs.lean` | `SemiObliviousPolicy`, `RandSemiObliviousCounter`, `DetSemiObliviousCounter`, `SatisfiesSetConc`, and `DetSemiObliviousCounter.SatisfiesTraceConc` | Sections 3.1 & 3.2.1 |
| `Papers/arxiv_2306_10281/SemiObliviousRealization.lean` | Permutation invariance (`exists_perm_fixing_history_mapping_query`), continuation-error symmetry, and PMF equivalence for `SemiObliviousPolicy` | Section 3.1 & Appendix A |
| `Papers/arxiv_2306_10281/SemiObliviousSim.lean` | Simulation of a deduplicated `DetQueryCounter` by an explicit `SemiObliviousPolicy` preserving `IsApproxEst` error probability | Section 3.1 & Appendix A |
| `Papers/arxiv_2306_10281/SemiObliviousCoupling.lean` | Step-by-step coupling and prefix distribution preservation between simulated query counters and `SemiObliviousPolicy` | Section 3.1 & Appendix A |
| `Papers/arxiv_2306_10281/SemiOblivious.lean` | Reduction from general counters to randomized/deterministic semi-oblivious counters (`exists_semiOblivious_of_satSampleCounter`, `exists_detSemiOblivious_of_satSampleCounter`) | Section 3.1 (Lemma 3.1) |
| `Papers/arxiv_2306_10281/HardInstance.lean` | Level grid `levelRange`, $k$-wise hash family instance `hardFormula`/`hardDist` ($k = (\log n)^9$), variance and support concentration `prob_sol_hardFormula_approx_ge`, plus Note #3 counterexample `conc_ine_exponent_four_counterexample` | Section 3.2 (Lemma 3.2) |
| `Papers/arxiv_2306_10281/HardInstanceConc.lean` | Decision-tree trace-concentration bounds `prob_satisfiesTraceConc_ge` and `prob_satisfiesTraceConc_ge_log_cube` | Section 3.2.1 (Lemma 3.3) |
| `Papers/arxiv_2306_10281/LevelTraceSpace.lean` | Joint product trace measure `levelTracePMF`/`levelTraceMeasure` over `L × StepTrace n q`, `regimeIndRV`, `augTraceRV`, and `configTupleRV` | Section 3.3 |
| `Papers/arxiv_2306_10281/MutualInfoStepBounds.lean` | Stepwise mutual-information bounds for `condMutualInfo_regimeInd_le` and `fiber_mutualInfo_le_of_exists_regimeInd_true` | Section 3.3 (Lemma 3.5, Parts 1–2) |
| `Papers/arxiv_2306_10281/MutualInfoBound.lean` | Unconcentrated-fiber KL bound (`fiber_mutualInfo_le_of_forall_regimeInd_false`) and total mutual-information bound (`mutualInfo_configTupleRV_le`) | Section 3.3 (Lemma 3.5, Part 3 & Lemma 3.4) |
| `Papers/arxiv_2306_10281/MainTheorem.lean` | Spaced level subgrid `spacedLevelRange`, interval decoder `levelDecode`, `satSample_query_lower_bound`, `thm_main2`, `satOracle_query_lower_bound`, `thm_main`, and `linear_argmin_half_counterexample` | Section 1 & Section 3.3 |

### Supporting Library Modules (`PaperLib/`)

| Module | Content |
|---|---|
| `PaperLib/Probability/Independence/KWiseHash.lean` | $k$-wise independent hash family predicate `IsKWiseIndepHashFamily`, polynomial hashing over finite fields, Boolean hash family `boolKWiseHash`, and preimage expectation/variance bounds |
| `PaperLib/Probability/Concentration/KWiseChernoff.lean` | Schmidt–Siegel–Srinivasan Chernoff bounds for $k$-wise independent $[0, 1]$-valued random variables (global prefactor $400$, thresholded unit prefactor, limited-$k$ bound, and fair-Bernoulli sharpness witness) |

## Verification

Verified under `v4.36.0` (`module` system) with standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`):

```bash
lake build PaperLib.Probability.Independence.KWiseHash PaperLib.Probability.Concentration.KWiseChernoff
lake exe axioms --module Papers.arxiv_2306_10281
lake exe axioms --module PaperLib.Probability.Independence.KWiseHash
lake exe axioms --module PaperLib.Probability.Concentration.KWiseChernoff
```
