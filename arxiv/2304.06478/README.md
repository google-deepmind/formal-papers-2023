# Can a Single Migrant per Generation Rescue a Dying Population?

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Iddo Ben-Ari and Rinaldo B. Schinazi
- **Publication**: *Advances in Applied Mathematics* **154** (2024), 102651 (DOI: `10.1016/j.aam.2023.102651`)
- **e-Print**: `arXiv:2304.06478v1`
- **Umbrella module**: `Papers.arxiv_2304_06478` (`Papers/arxiv_2304_06478/`)

## Source & Attribution

- **Title**: *Can a single migrant per generation rescue a dying population?*
- **Author(s)**: Iddo Ben-Ari, Rinaldo B. Schinazi
- **Copyright**: Copyright © 2023 Iddo Ben-Ari, Rinaldo B. Schinazi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.06478 (`arXiv:2304.06478`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

None.

## Scope and Foundations

This directory contains a complete, unconditional formalization of every definition, lemma,
proposition, corollary, theorem, and concrete example in `arXiv:2304.06478v1`. All declarations are
proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero
unproved external axioms or open-conjecture hypotheses.

Given a mortality sequence `c : ℕ+ → unitInterval` satisfying $0 < c(k) < 1$ for every
$k \in \mathbb{N}_+$, the population process $(X_n)_{n \ge 0}$ on $\mathbb{N}_+$ evolves via
$$X_{n + 1} = X_n - Y_{n + 1} + 1, \qquad Y_{n + 1} \mid (X_n = k) \sim \mathrm{Bin}(k, c(k)).$$
The formalization models this process both at the canonical path-law level
(`TauCeti.Probability.markovChainLaw ν (Papers.arxiv_2304_06478.migrantKernel c)`) and for
arbitrary filtered realizations `(X, Y)` on finite measure spaces satisfying
`TauCeti.Probability.IsMarkovChain ℱ X (Papers.arxiv_2304_06478.migrantKernel c) P`. Figure 1
(`demographicfig.pdf`) in the source paper is an empirical Monte Carlo
simulation plot comparing $a = 0.99$ and $a = 1.01$ from $X_0 = 100$; its mathematical regime
dichotomy is established analytically in `PowerLawExample.lean`.

## Module Guide and Source Correspondence

| Section in `arXiv:2304.06478v1` | Mathematical content | Lean module | Key declarations |
| :--- | :--- | :--- | :--- |
| Section 1 (Equations (1)–(2)) | State update on `ℕ+`, homogeneous Markov transition kernel, first/second moments, irreducibility under $0 < c(k) < 1$, conditional binomial characterization, upward skip-freeness, and scaling limit $\lim_{k \to \infty} k c(k) = \rho$ | `Papers/arxiv-2304.06478/Defs.lean` | `Papers.arxiv_2304_06478.migrantNextState`, `Papers.arxiv_2304_06478.migrantKernel`, `Papers.arxiv_2304_06478.isIrreducible_migrantKernel`, `Papers.arxiv_2304_06478.pathDrop`, `Papers.arxiv_2304_06478.isMarkovChain_migrantKernel_iff_condExp_binomial` |
| Section 2 (Lemma 2) & Section 6.1 (Lemma 8, Corollary 9) | Perturbed Poisson law $\mu_{\bar\rho, \varepsilon}$, stochastic domination of $\mathrm{Bin}(j, c(j))$ for $\rho < \bar\rho < 1$, and sharp upper-tail ratio and factorial bounds for $\mathrm{Bin}(l, c(l))$ | `Papers/arxiv-2304.06478/BinomialTail.lean` | `Papers.arxiv_2304_06478.perturbedPoissonPMF`, `Papers.arxiv_2304_06478.perturbedPoissonMeasure`, `Papers.arxiv_2304_06478.exists_binomial_le_perturbedPoissonPMF`, `Papers.arxiv_2304_06478.binomialTailFactor`, `Papers.arxiv_2304_06478.binomial_real_Ici_sub_singleton_le`, `Papers.arxiv_2304_06478.binomial_real_Ici_le` |
| Section 2 (Theorem 1) & Section 4 (Critical Regime, Lemma 7, Theorem 6) | Positive recurrence (and unique stationary distribution) for $\rho > 1$ (including $\rho = \infty$), transience ($X_n \to \infty$ a.s.) for $\rho < 1$, shifted-reciprocal submartingale $1 / (N + X_t)$, reciprocal supermartingale $1 / X_t$, and critical $\rho = 1$ recurrence ($\eta \ge 0$ eventually) vs. transience ($\eta(x) \le -1 / (1 + x)$ eventually) | `Papers/arxiv-2304.06478/RecurrenceTransience.lean` | `Papers.arxiv_2304_06478.isPositiveRecurrent_migrantKernel_of_one_lt`, `Papers.arxiv_2304_06478.existsUnique_invariant_migrantKernel_of_one_lt`, `Papers.arxiv_2304_06478.isTransient_migrantKernel_of_lt_one`, `Papers.arxiv_2304_06478.submartingale_inv_add_of_eta_nonneg`, `Papers.arxiv_2304_06478.isRecurrent_migrantKernel_of_eta_eventually_nonneg`, `Papers.arxiv_2304_06478.isTransient_migrantKernel_of_eta_eventually_le` |
| Section 3.1 (Theorem 3) | Weak Law of Large Numbers $X_n / n \to 1 - \rho$ in probability (`MeasureTheory.TendstoInMeasure`) for $\rho < 1$ and for transient critical chains with $\rho = 1$ | `Papers/arxiv-2304.06478/LawOfLargeNumbers.lean` | `Papers.arxiv_2304_06478.tendstoInMeasure_div_migrantKernel_of_isTransient`, `Papers.arxiv_2304_06478.tendstoInMeasure_div_migrantKernel_of_tendsto_real`, `Papers.arxiv_2304_06478.tendstoInMeasure_div_migrantKernel_of_lt_one`, `Papers.arxiv_2304_06478.tendstoInMeasure_div_migrantKernel_of_eq_one_of_isTransient`, `Papers.arxiv_2304_06478.IsMarkovChain.tendstoInMeasure_div_migrantKernel_of_tendsto_real` |
| Section 3.2 (Lemma 5) & Section 6.2 (Master Formula & Bootstrapping Induction) | Safe upward-step event $S_{l, k}$, exact first-step master equation over the skip-free ladder, mortality-ratio regularity $\limsup_{k \to \infty} c(k) / c(k + 1) < \infty$, and bootstrapping lower bound $\mathbb{P}_l(S_{l, k}) \ge 1 - H_k (l c(l))^{k + 1}$ | `Papers/arxiv-2304.06478/FundamentalLemma.lean` | `Papers.arxiv_2304_06478.stepUpSafeEvent`, `Papers.arxiv_2304_06478.stepUpSafeProb`, `Papers.arxiv_2304_06478.stepUpSafeProb_eq_sum`, `Papers.arxiv_2304_06478.exists_stepUpSafeEvent_real_ge` |
| Section 3.2 (Summability Condition & Theorem 4) | Minimal summability exponent $\gamma_0 \in \mathbb{N}$ (`minDropBound`), almost-sure eventual drop bound $Y_n \le \gamma_0$, and almost-sure infinitely-often attainment of every $k \in \{0, \dots, \gamma_0\}$ | `Papers/arxiv-2304.06478/EventuallyBoundedDrops.lean` | `Papers.arxiv_2304_06478.minDropBound`, `Papers.arxiv_2304_06478.ae_eventually_le_and_infinite_eq_pathDrop`, `Papers.arxiv_2304_06478.IsMarkovChain.ae_eventually_le_and_infinite_eq_drop` |
| Section 5 (Power-Law Example) | Complete phase classification of $c_a(k) = 1 / (k^a + 1)$: irreducibility, positive recurrence for $a < 1$, transience for $a \ge 1$, absence of null recurrence across all $a$, eventual deterministic growth $X_{n + 1} = X_n + 1$ for $a > 2$, unique integer drop threshold $k_a$ for $1 < a \le 2$, and concrete witnesses for finite $\rho \in (0, 1) \cup (1, \infty)$ and critical recurrence | `Papers/arxiv-2304.06478/PowerLawExample.lean` | `Papers.arxiv_2304_06478.powerMortality`, `Papers.arxiv_2304_06478.isPositiveRecurrent_migrantKernel_powerMortality_of_lt_one`, `Papers.arxiv_2304_06478.isTransient_migrantKernel_powerMortality_of_one_le`, `Papers.arxiv_2304_06478.not_isNullRecurrent_migrantKernel_powerMortality`, `Papers.arxiv_2304_06478.ae_eventually_succ_eq_add_one_powerMortality_of_two_lt`, `Papers.arxiv_2304_06478.existsUnique_powerMortality_threshold`, `Papers.arxiv_2304_06478.minDropBound_powerMortality_eq_of_mem_Ioc`, `Papers.arxiv_2304_06478.exists_nondegenerate_migrantChain_witnesses` |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2304_06478'
```
