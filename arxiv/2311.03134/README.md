# Martingale Approximation of Non-Stationary Stochastic Processes (`arXiv:2311.03134v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Dalibor Volný, *"Martingale approximation of non-stationary stochastic processes"*, *Stochastics and Dynamics* Vol. 06, No. 02, pp. 173–183 (2006), `arXiv:2311.03134v1`.

## Formalization Notes

The notes below record three mathematical discrepancies between the compiled LaTeX source (`main.tex`, `arXiv:2311.03134v1`) of Dalibor Volný, *"Martingale approximation of non-stationary stochastic processes"*, and the formal statements proved in Lean 4. Compiling counterexamples on standard probability spaces are provided in `Papers/arxiv_2311_03134/ErrataCounterexamples.lean`.

### 1. Proposition 1.4, Condition `(7)` Denominator (`main.tex`, lines 597–603 and 693–703)

- **Compiled statement**: Condition `(7)` assumes the existence of $Z \in L^2(\mu)$ such that
  $$\mu(|U_n| > x) \le \mu\!\left(|Z| > \frac{x}{\sqrt{n \log\log n}}\right) \quad \text{for all } x > 0,\, n \ge 1,$$
  and the proof (equation `(10)`, lines 694–701) deduces
  $$\sum_{n=1}^\infty \mu\bigl(U_n^2 > \varepsilon n \log\log n\bigr) \le \sum_{n=1}^\infty \mu(|Z| > \varepsilon n) < \infty$$
  (or with $\varepsilon^2$) and concludes $\max_{1 \le k \le n} |U_k| / \sqrt{n \log\log n} \to 0$ a.s.
- **Note**: Substituting $x = \varepsilon \sqrt{n \log\log n}$ into `(7)` gives $x / \sqrt{n \log\log n} = \varepsilon$, which is independent of $n$ and therefore does not yield a summable tail series in $n$.
- **Counterexample**: `Papers.arxiv_2311_03134.erratum_prop_1_4_denominator_counterexample` (`Papers/arxiv_2311_03134/ErrataCounterexamples.lean`) constructs `(ℕ → ℝ, rademacherSeqMeasure)` with $Z \equiv 1 \in L^2(\mu)$ and deterministic $U_n = \sqrt{n \log\log n}$ for $n \ge 3$ ($0$ for $n \le 2$), satisfying `(7)` literally for all $n \ge 3$ and $x > 0$ while $|U_n(\omega)| / \sqrt{n \log\log n} = 1$ identically for all $n \ge 3$.
- **Formalization**: Replacing the denominator $\sqrt{n \log\log n}$ in `(7)` by $\sqrt{\log\log n}$ (for $n \ge 3$) gives $x / \sqrt{\log\log n} = \varepsilon \sqrt{n}$ at $x = \varepsilon \sqrt{n \log\log n}$, which is summable in $n$ for every $Z \in L^2(\mu)$ by Markov's inequality. This corrected hypothesis is formalized in `Papers.arxiv_2311_03134.proposition_1_4_flil` (`Papers/arxiv_2311_03134/LimitEquivalence.lean`).

### 2. Proposition 4(ii), Boundary Coboundary Shift and Two-Sided Factor (`main.tex`, lines 505–509)

- **Compiled statement**: Assuming $\|Y_i\|_\infty \le a$ and $\|U_i\|_\infty \le b$ for all $i$, Proposition 4(ii) states
  $$\mu\!\left(\left|\sum_{i=1}^n X_i\right| > x n\right) \le \exp\!\left(-\frac{n (x - b/n)^2}{2 a^2}\right).$$
- **Discrepancies**:
  1. **Boundary coboundary shift (`x - 2b/n` vs. `x - b/n`)**: Telescoping $X_i = Y_i + U_i - U_{i+1}$ produces two boundary coboundary terms $\sum_{i=1}^n X_i = \sum_{i=1}^n Y_i + U_1 - U_{n+1}$, so $|U_1 - U_{n+1}| \le 2b$ rather than $b$, requiring $x > 2b/n$ and shifting $x$ by $2b/n$.
     - *Counterexample*: `Papers.arxiv_2311_03134.erratum_prop_4_ii_shift_counterexample` (`Papers/arxiv_2311_03134/ErrataCounterexamples.lean`) takes $n = 1$, $a = 1$, $b = 1$, $x = 3/2 > b/n$, $Y_i \equiv 0$, and $U_1 = 1$, $U_2 = -1$ on `(Unit, Measure.dirac ())`, giving $|\sum_{i=1}^1 X_i| = 2 > 3/2$ with probability $1 > \exp(-1/8)$.
  2. **Two-sided Azuma–Hoeffding factor of `2`**: Because the deviation event $\{|\sum_{i=1}^n X_i| > x n\}$ is two-sided, Azuma–Hoeffding bounds both upper and lower tails and carries a prefactor of $2$.
     - *Counterexample*: `Papers.arxiv_2311_03134.erratum_prop_4_ii_two_sided_counterexample` (`Papers/arxiv_2311_03134/ErrataCounterexamples.lean`) takes $n = 1$, $a = 1$, $b = 0$ ($U_i \equiv 0$), $x = 1/2$, and a symmetric Rademacher martingale difference $Y_1 = \pm 1$ on `(Bool, fairBoolMeasure)`, giving $|\sum_{i=1}^1 X_i| = 1 > 1/2$ with probability $1 > \exp(-1/8)$.
- **Formalization**: Under $0 < a$, $0 \le b$, $1 \le n$, and $2b / n < x$,
  $$\mu\!\left(\left|\sum_{i=1}^n X_i\right| > x n\right) \le 2 \exp\!\left(-\frac{n (x - 2b/n)^2}{2 a^2}\right),$$
  proved in `Papers.arxiv_2311_03134.proposition_4_ii` (`Papers/arxiv_2311_03134/LargeDeviations.lean`).

### 3. Corollary 3, $L^p$ Exponent Range (`main.tex`, line 258)

- **Compiled statement**: Corollary 3 states that if $\mathcal{L}$ satisfies the forward and backward martingale limit theorems, then $L^1$-convergence in Theorem 1 can be replaced by $\mathcal{L}$-convergence, and adds: *"In particular, this can be done if $\mathcal{L} = L^p$ with $0 < p < \infty$."*
- **Note**: Section 1 (`main.tex`, line 106) defines $\mathcal{L}$ to be a Banach space of (classes of) integrable functions. For $0 < p < 1$, $L^p(\mu)$ is neither a Banach space (its quasinorm fails the triangle inequality) nor necessarily a space of integrable functions ($L^p(\mu) \not\subseteq L^1(\mu)$ in general).
- **Formalization**: `Papers.arxiv_2311_03134.corollary_3_Lp` (`Papers/arxiv_2311_03134/Corollary3.lean`) restricts the exponent to $1 \le p < \infty$ (`1 ≤ p`, `p ≠ ⊤`), where `MeasureTheory.Lp ℝ p μ` is a Banach space of integrable functions satisfying the forward and backward martingale limit theorems.

## Source & Attribution

- **Title**: *Martingale approximation of non-stationary stochastic processes*
- **Author(s)**: Dalibor Volný
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2311.03134 (`arXiv:2311.03134v1`); DOI: https://doi.org/10.1142/S0219493706001694; *Stochastics and Dynamics* Vol. 06, No. 02, pp. 173–183 (2006)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate constructions, counterexamples, and main theorems from `main.tex` (`arXiv:2311.03134v1`) are formalized in Lean 4 (`namespace Papers.arxiv_2311_03134`) and verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero additional axioms. Three minor statement discrepancies in `main.tex` (the denominator $\sqrt{n \log\log n}$ vs. $\sqrt{\log\log n}$ in Proposition 1.4 `(7)`, the shift $x - b/n$ vs. $x - 2b/n$ and two-sided factor $2$ in Proposition 4(ii), and the $L^p$ exponent range $0 < p < \infty$ vs. $1 \le p < \infty$ in Corollary 3) are proved in their corrected forms and witnessed where applicable by compiling counterexamples; see `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2311_03134/`: Root export module importing all formalization leaves.
- `Papers/arxiv_2311_03134/FunctionSpace.lean`: Distribution-invariant Banach spaces $\mathcal{L}$ closed under conditional expectation (`DistInvariantSpace`), canonical $L^p(\mu)$ instantiations ($1 \le p < \infty$), two-sided filtrations $\mathcal{F}_\infty$ / $\mathcal{F}_{-\infty}$, martingale difference sequences (`IsMartingaleDiffSeq`), projection operators $P_i$, and forward/backward $L^1$ and $L^p$ conditional-expectation convergence.
- `Papers/arxiv_2311_03134/MartingaleCoboundary.lean`: **Theorem 1** (`theorem_1_equiv`, `theorem_1_unique`, `theorem_1_martingaleDiff_series`) characterizing non-stationary martingale-coboundary decompositions $X_i = Y_i + U_i - U_{i+1}$ in $\mathcal{L}$ via $L^1$-convergence of $V_k$ and $W_k$, together with uniqueness $U_k = V_k - W_k$ and series expansion $Y_k = \sum_{i \in \mathbb{Z}} P_k X_{k+i}$.
- `Papers/arxiv_2311_03134/StationaryCoboundary.lean`: **Corollary 2 (general $\mathcal{L}$)** (`stationaryFiltration`, `corollary_2_equiv`) specializing Theorem 1 to strictly stationary sequences $(f \circ T^i)$ with $T$-invariant sub-$\sigma$-algebra $\mathcal{M} \subseteq T^{-1}\mathcal{M}$.
- `Papers/arxiv_2311_03134/StationaryL2Proj.lean`: Orthogonal $L^2(\mu)$ conditional-expectation projections and the forward implication (`stationaryL2_forward`) of the stationary $L^2$ square-summability criterion.
- `Papers/arxiv_2311_03134/StationaryL2Back.lean`: Backward implication (`stationaryL2_backward`) proving $L^2(\mu)$ convergence of the forward and backward conditional-expectation series from square-summability of the tail projection norms.
- `Papers/arxiv_2311_03134/StationaryL2.lean`: **Corollary 2 ($L^2$ criterion)** (`corollary_2_L2_iff`) proving equivalence of $f = m + g - g \circ T$ in $L^2(\mu)$ with $\sum_{n=1}^\infty (\|\sum_{j=n}^\infty P_0(f \circ T^j)\|_2^2 + \|\sum_{j=n}^\infty P_0(f \circ T^{-j})\|_2^2) < \infty$.
- `Papers/arxiv_2311_03134/Corollary3.lean`: **Corollary 3** (`corollary_3_equiv`, `corollary_3_Lp`) upgrading $L^1$-convergence in Theorem 1 to $\mathcal{L}$-convergence whenever $\mathcal{L}$ satisfies the forward and backward martingale limit theorem, and instantiating this for $\mathcal{L} = L^p(\mu)$ ($1 \le p < \infty$).
- `Papers/arxiv_2311_03134/BackwardMartingaleCounterexamples.lean`: Section 1 counterexamples (`exists_bounded_backward_martingale_not_tendsto_Linfty`, `exists_expOrlicz_backward_martingale_not_tendsto`) constructing the interval partition $B_n = \bigsqcup_{k \ge 2} (A'_{n,k} \sqcup A''_{n,k})$ on $([0,1], \text{Lebesgue})$ to show failure of backward martingale convergence in $L^\infty$ and in the exponential Orlicz space $L_{\exp(|x|)-1}$.
- `Papers/arxiv_2311_03134/LargeDeviations.lean`: **Proposition 4** (`proposition_4_i`, `proposition_4_ii`, `proposition_4_iii`) establishing polynomial ($O(n^{-p/2})$), bounded Azuma–Hoeffding, and Lesigne–Volný stretched-exponential large-deviation bounds for processes admitting a martingale-coboundary decomposition.
- `Papers/arxiv_2311_03134/LimitEquivalence.lean`: **Proposition 1.4** (`proposition_1_4_clt`, `proposition_1_4_invariance_principle`, `proposition_1_4_index_flil`, `proposition_1_4_flil`) proving asymptotic variance equivalence $\sigma_n / \bar{\sigma}_n \to 1$ and transferring the CLT, Donsker invariance principle, and Strassen functional law of the iterated logarithm between $(Y_i)$ and $(X_i)$.
- `Papers/arxiv_2311_03134/ErrataCounterexamples.lean`: Compiling probability-space counterexamples (`erratum_prop_1_4_denominator_counterexample`, `erratum_prop_4_ii_shift_counterexample`, `erratum_prop_4_ii_two_sided_counterexample`) for the discrepancies documented in `## Formalization Notes`.
