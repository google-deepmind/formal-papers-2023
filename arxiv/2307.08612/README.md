# Trend Patterns Statistics for Assessing Irreversibility in Cryptocurrencies

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jessica Morales Herrera and Raúl Salgado-García, *Trend patterns statistics for assessing irreversibility in cryptocurrencies: time-asymmetry versus inefficiency* (`arXiv:2307.08612v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All statements below refer to the compiled LaTeX source `CryptoIrreversibility.tex` (`arXiv:2307.08612v1`).

### 1. Swapped Strict Inequalities in Trend Duration Equations (8) and (9)

- **Source location**: `CryptoIrreversibility.tex`, Section 2.2, lines 287–294 (Equations (8) and (9)).
- **Note**: Equations (6) and (7) (lines 278 and 282) define an uptrend by strict increase $\ell_t < \ell_{t+1} < \cdots < \ell_{t+n}$ and a downtrend by strict decrease $\ell_t > \ell_{t+1} > \cdots > \ell_{t+n}$. Immediately afterward, Equations (8) and (9) swap the inequality symbols in the formulas for the durations $T_{\uparrow}(t)$ and $T_{\downarrow}(t)$, writing $>$ in $T_{\uparrow}(t)$ and $<$ in $T_{\downarrow}(t)$. In Proposition 2.1 (lines 364–377), the proof uses strict increase $(0, 1, \dots, n)$ for $T_{\uparrow}(0)$ and strict decrease $(0, -1, \dots, -n)$ for $T_{\downarrow}(0)$.
- **Formalization repair & counterexample**: `uptrendDuration` and `downtrendDuration` in `Papers/arxiv-2307.08612/TrendPatterns.lean` follow the primary definitions in Equations (6)–(7) and Proposition 2.1. Theorem `errata_swapped_trend_inequalities_counterexample` in `Papers/arxiv-2307.08612/RandomWalkIrreversibility.lean` verifies at $p = 3/4$ that swapping $P_{\uparrow}$ and $P_{\downarrow}$ produces $e_{\mathrm{p}}(p) / p \neq e_{\mathrm{p}}(p) / (1 - p)$.

### 2. Boundary Parameter Domain ($0 < p < 1$) and Zero-Length Convention ($n \in \mathbb{N}_0$) in Section 2.2

- **Source location**: `CryptoIrreversibility.tex`, Section 2.2, Definition 2.1 (lines 297–312) and Proposition 2.1 (lines 336–419).
- **Note**:
  1. Definition 2.1 states $n \in \mathbb{N}$ (written in contrast to $\mathbb{N}_0$ in line 298), whereas Proposition 2.1 sums over $n \in \mathbb{N}_0$ starting at $n = 0$ (lines 366, 373, 381, 385), where $P_{\uparrow}(0) = 1 - p$ and $P_{\downarrow}(0) = p$ correspond to runs of $0$ consecutive steps so that $\sum_{n=0}^{\infty} P_{\uparrow}(n) = 1$.
  2. Proposition 2.1 omits the open-interval restriction $0 < p < 1$: at $p = 1$, $1 - p = 0$ causes division by zero in $e_{\mathrm{p}} / (1 - p)$ and $T_{\uparrow}(0) = \infty$ almost surely; at $p = 0$, $T_{\downarrow}(0) = \infty$ almost surely and $D_{\mathrm{KL}}(P_{\uparrow} \parallel P_{\downarrow}) = +\infty$.
- **Formalization repair**: `uptrendDist` and `downtrendDist` are defined on `ℕ` (including `0`), and `prop_DKL_up_down` and `eq_DKL_down_up` in `Papers/arxiv-2307.08612/RandomWalkIrreversibility.lean` explicitly assume `0 < p` and `p < 1`.

### 3. Unnormalized Path KL Divergence and Initial-State Singularity in Equation (5)

- **Source location**: `CryptoIrreversibility.tex`, Section 2.1, Equation (5) (lines 245–253).
- **Note**: Equation (5) defines the entropy production rate as $e_{\mathrm{p}} := \lim_{n \to \infty} D_{\mathrm{KL}}(\mathbb{P}(\mathbf{X}_0^n = \mathbf{a}) \parallel \mathbb{P}(\mathbf{X}_0^n = \overline{\mathbf{a}}))$ without the per-step $1/n$ normalization factor. Moreover, for a random walk started at the origin ($\pi_0 = \delta_0$), any valid path $\mathbf{a} = (0, a_1, \dots, a_n)$ with $a_n \neq 0$ has time-reversed path $\overline{\mathbf{a}} = (a_n, \dots, 0)$ starting away from $0$, so $\mathbb{P}(\mathbf{X}_0^n = \overline{\mathbf{a}}) = 0$ while $\mathbb{P}(\mathbf{X}_0^n = \mathbf{a}) > 0$.
- **Formalization repair & counterexample**: Theorem `errata_unnormalized_ep_singularity_counterexample` in `Papers/arxiv-2307.08612/RandomWalkIrreversibility.lean` verifies for the unbiased walk ($p = 1/2$) started at $0$ that $\mathbb{P}(\mathbf{X}_0^1 = (0, 1)) = 1/2$ while $\mathbb{P}(\mathbf{X}_0^1 = (1, 0)) = 0$. Proposition 2.1 (`prop_DKL_up_down`) uses the per-step entropy production rate $e_{\mathrm{p}}(p) = (2p - 1)\log(p / (1 - p))$ given in Equation (19) (line 408).

### 4. Sign and Logarithm-Base Conventions in Equations (25), (31), and (32)

- **Source location**: `CryptoIrreversibility.tex`, Section 3.2, line 532 (Equation (25)) and Section 4.3, lines 691–695 (Equations (31) and (32)).
- **Note**: Equation (25) writes the Laplace probability density as $f_{\mathrm{Lap}}(x) = \frac{1}{2\beta} e^{|x - \mu|/\beta}$ (missing the minus sign in the exponent), and Equation (31) writes $H_*^{L+1} = 1 + H^L$ in base-2 units before switching to natural logarithms $I_*^{L+1} = \log(2) + H^L - H^{L+1}$ in Equation (32) (line 695).
- **Formalization repair**: `inefficiencyIndex` in `Papers/arxiv-2307.08612/MarketInefficiency.lean` uses the natural-logarithm formula $\log(2) + H^L - H^{L+1}$ of Equation (32), consistent with `InformationTheory.shannonEntropyRVReal` and the standing natural-logarithm convention in Section 2.1 (line 255).

## Source & Attribution

- **Title**: *Trend patterns statistics for assessing irreversibility in cryptocurrencies: time-asymmetry versus inefficiency*
- **Author(s)**: Jessica Morales Herrera, Raúl Salgado-García
- **Copyright**: Copyright © 2023 Jessica Morales Herrera, Raúl Salgado-García (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08612 (`arXiv:2307.08612v1`); arXiv q-fin.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, propositions, and supporting structural results in `arXiv:2307.08612v1` are formalized in `namespace Papers.arxiv_2307_08612` and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Formalized mathematical content**:
  - Discrete-time finite trajectories, time-reversal symmetry, finite-horizon reverse Kullback–Leibler divergence, uptrend/downtrend/constant trend subsequences, trend duration random variables $T_{\uparrow}(t)$ and $T_{\downarrow}(t)$, trend duration distributions $P_{\uparrow}$ and $P_{\downarrow}$ (Definition 2.1), and the trend irreversibility index $I_{\mathrm{T}} = D_{\mathrm{KL}}(P_{\uparrow} \parallel P_{\downarrow})$ (Definition 2.2).
  - Time-reversibility of i.i.d. sequences and equality $P_{\uparrow} = P_{\downarrow}$ (hence $I_{\mathrm{T}} = 0$) for general time-reversible stochastic processes with almost-surely finite trend durations.
  - Nearest-neighbor biased random walk on $\mathbb{Z}$ (`TauCeti.Probability.markovChainLaw`), geometric laws $P_{\uparrow}(n) = p^n(1 - p)$ and $P_{\downarrow}(n) = (1 - p)^n p$, Proposition 2.1 ($D_{\mathrm{KL}}(P_{\uparrow} \parallel P_{\downarrow}) = e_{\mathrm{p}} / (1 - p)$ for $0 < p < 1$), and the dual relation $D_{\mathrm{KL}}(P_{\downarrow} \parallel P_{\uparrow}) = e_{\mathrm{p}} / p$.
  - Logarithmic returns (Definition 4.1) and additive telescoping, binary sign discretization, block Shannon entropy $H^L$, the Brouty–Garcin inefficiency index $I_*^{L+1} = \log 2 + H^L - H^{L+1}$, nonnegativity $0 \le I_*^{L+1} \le \log 2$, the weak-form efficiency criterion ($I_*^{L+1} = 0$ if and only if $X_L$ is conditionally a fair $\mathrm{Bernoulli}(1/2)$ trial given every reachable history), vanishing on fair i.i.d. surrogate/imputed sequences, and an explicit stationary time-reversible binary Markov chain with $I_*^2 = \log 2 - h_{\mathrm{bin}}(1/4) > 0$ demonstrating that time-reversibility does not imply market efficiency.
- **Empirical / numerical figures outside mathematical theorem scope**:
  - Monte Carlo simulations of AR(2) and NAR(2) processes (Section 3.2, Fig. 3) and empirical sliding-window estimates and Pearson correlations on historical cryptocurrency exchange datasets (Sections 4–5, Table 1, Table 2, Figs. 4–7) are empirical data analyses rather than mathematical theorems and are not formalized.

## Module Map

- `Papers/arxiv_2307_08612/`: Root module re-exporting all formalization leaves.
- `Papers/arxiv-2307.08612/TrendPatterns.lean`: Trajectories (`traj`, `revTraj`), time-reversibility (`IsReversibleProcess`, `pathReverseKLDiv`), trend runs (`IsUptrend`, `IsDowntrend`, `IsConstantTrend`, `uptrendDuration`, `downtrendDuration`), trend distributions (`uptrendDist`, `downtrendDist`), the trend irreversibility index (`trendIrreversibilityIndex`, `trendIrreversibilityIndexReal`), and invariance theorems for i.i.d. and reversible processes.
- `Papers/arxiv-2307.08612/RandomWalkIrreversibility.lean`: Nearest-neighbor random walk on $\mathbb{Z}$ (`rwStepPMF`, `rwKernel`, `rwLaw`, `rwEntropyProductionRate`), geometric duration laws (`uptrendDist_rwLaw_singleton`, `downtrendDist_rwLaw_singleton`), Proposition 2.1 (`prop_DKL_up_down`, `prop_DKL_up_down_of_hasLaw`), the dual divergence identity (`eq_DKL_down_up`), and counterexamples to source notation discrepancies.
- `Papers/arxiv-2307.08612/MarketInefficiency.lean`: Logarithmic returns (`logReturn`, `sum_logReturn_eq_log_div`), binary sign discretization (`returnSign`, `signProcess`), block Shannon entropy (`jointEntropy`), the Brouty–Garcin inefficiency index (`inefficiencyIndex`), conditional-entropy and efficiency characterizations (`inefficiencyIndex_eq_log_two_sub_condEntropy`, `inefficiencyIndex_nonneg`, `inefficiencyIndex_eq_zero_iff`, `inefficiencyIndex_eq_zero_of_iIndep_fair`), and the reversible-yet-inefficient witness (`exists_reversible_inefficient`).
