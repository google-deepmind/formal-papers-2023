# On the Threshold for Szemerédi's Theorem with Random Differences (`arXiv:2304.03234v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record four minor statement discrepancies identified in the compiled LaTeX source (`random_szemeredi.tex`) of Jop Briët and Davi Castro-Silva, *On the Threshold for Szemerédi's Theorem with Random Differences* (`arXiv:2304.03234v3`, DOI `https://doi.org/10.37236/12415`, *The Electronic Journal of Combinatorics*, 2024).

For each item below, we describe the discrepancy in `arXiv:2304.03234v3`, state the amended hypothesis or constant proved under standard Lean axioms, and point to the formal counterexample theorem proved in `Papers/arxiv_2304_03234/ErrataWitnesses.lean`.

---

### 1. Noncommutative Khintchine Inequality at Dimension $d = 1$ (`arXiv:2304.03234v3`, `thm:Khintchine`, lines 402–408)

- **Compiled source statement (`arXiv:2304.03234v3`)**: Theorem `thm:Khintchine` states that for all integers $n, d \ge 1$ and all $d \times d$ real matrices $A_1, \dots, A_n$,
  $$\mathbb{E}_{\sigma \in \{-1, 1\}^n} \left\| \sum_{i=1}^n \sigma_i A_i \right\|_2 \le 10 \sqrt{\log d} \left( \sum_{i=1}^n \|A_i\|_2^2 \right)^{1/2}.$$
- **Note**: At $d = 1$, $\log d = \log 1 = 0$, so the right-hand side evaluates to $0$, whereas for $n = 1$ and $A_1 = [1]$ the left-hand side equals $1$.
- **Repair & formal witness**:
  - **Counterexample**: `Papers.arxiv_2304_03234.thm_Khintchine_card_one_counterexample` (`Papers/arxiv_2304_03234/ErrataWitnesses.lean`) instantiates `Fin 1 × Fin 1` matrices with $A_0 = [1]$ and proves $1 \le 0$ fails.
  - **Formalized statement**: `Matrix.rademacher_bool_sum_l2_opNorm_le_ten` (`PaperLib/Probability/RandomMatrix/RademacherKhintchine.lean`) adds the hypothesis `2 ≤ Fintype.card d` (i.e., $d \ge 2$). In the main proof, the matrices are indexed by $\binom{G}{s}$ with $\binom{N}{s} \ge 2$ for large $N$, so this hypothesis is always satisfied.

---

### 2. Kim–Vu Polynomial Concentration Exponent $\lambda^{k - 1/2}$ (`arXiv:2304.03234v3`, `thm:kimvu`, `cor:kimvu`, and Constant Propagation into `lem:prune`, lines 441–448, 471–479, 814–818, 947–949)

- **Compiled source statement (`arXiv:2304.03234v3`)**: Theorem `thm:kimvu` states that for every $k \in \mathbb{N}$ there exist $C, C' > 0$ such that for any $n$-vertex hypergraph $H = (V, E)$ with edge sizes at most $k$ and any $\lambda > 1$,
  $$\Pr_{X \sim \mathrm{Bern}(p)^V}\big[ |f(X) - \mu_0| > C \lambda^{k - 1/2} \sqrt{\mu \mu'} \big] \le C' \exp\big(-\lambda + (k - 1)\log n\big).$$
  Corollary `cor:kimvu` substitutes $\lambda = (3 + k)\log n$ to state $\Pr_{S \in \binom{V}{t}}[f(1_S) \ge C(\log n)^{k - 1/2}\mu] \le C' / n^4$.
- **Note**: In Kim and Vu's polynomial concentration theorem (*Combinatorica* 2000, Theorem 1.2) and Schudy and Sviridenko's moment bounds, the sharp deviation factor is $\lambda^k$ rather than $\lambda^{k - 1/2}$.
  - For $k = 1$, $r$ disjoint singleton edges at $p = 1/r$ ($r = t^3$) have $\mu_0 = \mu = \mu' = 1$, while the all-ones event $f(\mathbf{1}) = r = t^3$ occurs with probability $(1/r)^r = \exp(-r\log r)$, exceeding $C'\exp(-\lambda)$ at $\lambda = \Theta(t^6)$ against $\lambda^{1 - 1/2} = \lambda^{1/2}$.
  - For $k = 2$, all $r^2$ ordered vertex pairs $\{i, j\}$ on $r = t^6$ vertices at $p = 1/r$ satisfy $\mu_0 = 2 - 1/r \le 2$ and $\mu, \mu' \le 3$, while the all-ones event $f(\mathbf{1}) = r^2 = t^{12}$ has probability $(1/r)^r = \exp(-r\log r)$, exceeding $C'\exp(-\lambda + \log r)$ at $\lambda = \Theta(t^8)$ against $\lambda^{2 - 1/2} = \lambda^{3/2}$ for sufficiently large $t$ regardless of $C, C' > 0$.
- **Repair, formal witness & downstream constant propagation**:
  - **Counterexamples**: `Papers.arxiv_2304_03234.kimVu_rpow_sub_half_counterexample_k1` and `Papers.arxiv_2304_03234.kimVu_rpow_sub_half_counterexample_k2` (`Papers/arxiv_2304_03234/ErrataWitnesses.lean`) refute the $\lambda^{k - 1/2}$ exponent for $k = 1$ and $k = 2$.
  - **Amended theorems**: `ProbabilityTheory.hypergraphPoly_kimVu_concentration` (`PaperLib/Probability/Concentration/HypergraphPolynomial/Moments.lean`) and `ProbabilityTheory.uniformSubset_hypergraphPoly_tail_of_pos` / `ProbabilityTheory.uniformSubset_hypergraphPoly_tail` (`PaperLib/Probability/Concentration/HypergraphPolynomial/UniformSubset.lean`, adding `2 ≤ Fintype.card V` to guard `16 / 0 = 0` at $n = 0$ and `0 < maxPolyExp H w p` on the non-strict `≤` form) establish the valid $\lambda^k$ and $(\log n)^k$ bounds.
  - **Propagation to Lemma `lem:prune` and `eq:prune_bound`**: In `random_szemeredi.tex:814–818`, Lemma `lem:prune` applied `cor:kimvu` at hyperedge size $2r = k - 1$ with $\mu \ll_k (\log N)\, m / N^{1 - 2/k}$ and used the spare $(\log N)^{1/2}$ slack from $(\log N)^{2r - 1/2}$ to absorb $O_k(1)$ into constant $1$ on both $(\log N)^k m / N^{1 - 2/k}$ and $1 / N^4$. With `cor:kimvu` repaired to $(\log n)^{2r}$, $(\log N)^{2r} \cdot O_k(\log N) = O_k((\log N)^{2r + 1}) = O_k((\log N)^k)$ yields the exact same $(\log N)^k$ exponent in `Papers.arxiv_2304_03234.oddRowWeight_prune_tail` and `Papers.arxiv_2304_03234.pairHypergraph_prune_tail` (`Papers/arxiv_2304_03234/MainOddHypergraph.lean`), with explicit $r$-dependent constants $C_{\mathrm{odd}}, C'_{\mathrm{tail}} > 0$ (and $2 C'_{\mathrm{tail}} m / N^3$ in `eq:prune_bound`), leaving the asymptotic statement of Theorem `thm:main` unchanged.

---

### 3. Uniform-Subset vs. Bernoulli Expectation Factor $1/2$ (`arXiv:2304.03234v3`, `prop:set_bern`, lines 452–469)

- **Compiled source statement (`arXiv:2304.03234v3`)**: Proposition `prop:set_bern` states that for a monotone increasing function $f : \{0, 1\}^n \to \mathbb{R}_+$, $p \in (16/n, 1)$, and an integer $0 \le t \le pn/2$,
  $$\mathbb{E}_{S \in \binom{[n]}{t}} f(1_S) \le \frac{1}{2}\, \mathbb{E}_{X \sim \mathrm{Bern}(p)^n} f(X).$$
- **Note**: In lines 465–466, the proof shows $\mathbb{E}[f(X)] \ge \Pr[\mathrm{Bin}(n, p) \ge t]\,\mathbb{E}_{S \in \binom{[n]}{t}}[f(1_S)] \ge \frac{1}{2}\,\mathbb{E}_{S \in \binom{[n]}{t}}[f(1_S)]$; dividing both sides by $1/2$ yields $\mathbb{E}_{S \in \binom{[n]}{t}}[f(1_S)] \le 2\,\mathbb{E}[f(X)]$, whereas the statement wrote $1/2$ instead of $2$. For the constant function $f \equiv 1$ (or $f(S) = \mathbf{1}_{\{\lvert S\rvert \ge 1\}}$ at $t = 1$), no factor $c \le 1$ can hold.
- **Repair & formal witness**:
  - **Counterexample**: `Papers.arxiv_2304_03234.prop_set_bern_half_counterexample` (`Papers/arxiv_2304_03234/ErrataWitnesses.lean`) refutes the $1/2$ factor (and any factor $\le 1$).
  - **Formalized statement**: `ProbabilityTheory.uniformSubset_expectation_le_two_mul_bernoulli` (`PaperLib/Probability/Concentration/HypergraphPolynomial/UniformSubset.lean`) establishes the bound with factor $2$.

---

### 4. Main Group Threshold Bound at $\lvert G\rvert = 1$ and Under $d \neq 0$ (`arXiv:2304.03234v3`, `thm:main`, lines 266–277)

- **Compiled source statement (`arXiv:2304.03234v3`)**: Theorem `thm:main` states that for every $t \ge 2$ and $\varepsilon \in (0, 1)$, there exists $C(t, \varepsilon) > 0$ such that
  $$m_{t, \varepsilon}^*(G) \le C(t, \varepsilon) (\log |G|)^{2t + 3} |G|^{1 - \frac{2}{t + 1}}$$
  for every finite additive group $G$ whose size is coprime to $t!$.
- **Discrepancies**:
  1. **Trivial group $\lvert G\rvert = 1$**: For $G = \mathbb{Z}/1\mathbb{Z}$, $\gcd(1, t!) = 1$ holds for every $t \ge 2$. Every nonempty subset $A \subseteq G$ contains the degenerate $(t+1)$-AP $(0, \dots, 0)$ with $d = 0$, while $\emptyset$ is not $(t, \varepsilon)$-intersective, so $m_{t, \varepsilon}^*(\mathbb{Z}/1\mathbb{Z}) = 1$. Meanwhile $(\log \lvert G\rvert)^{2t + 3} = (\log 1)^{2t + 3} = 0$, so the upper bound fails at $\lvert G\rvert = 1$.
  2. **Nonzero common differences ($d \neq 0$) on small groups**: When $(t, \varepsilon)$-intersectivity requires nonzero common differences $d \neq 0$ (as needed to transfer to positive integer differences $d \in [N]$ in Theorem `thm:integers`), small groups such as $G = \mathbb{Z}/3\mathbb{Z}$ with $t = 2$ and $\varepsilon = 2/3$ satisfy $\gcd(3, 2!) = 1$, yet $A = \{0, 1\} \subseteq \mathbb{Z}/3\mathbb{Z}$ has $\lvert A\rvert = 2 = \varepsilon \lvert G\rvert$ and contains no $3$-AP with $d \neq 0$. Thus no subset $S \subseteq \mathbb{Z}/3\mathbb{Z}$ is nontrivially $(2, 2/3)$-intersective. (Similarly, in $\{1, \dots, N\}$, the family of $(t, \varepsilon)$-intersective subsets is nonempty for $N \ge N_0(t, \varepsilon)$, as proved in `Papers.arxiv_2304_03234.criticalSizeInt_spec_of_large`.)
- **Repairs & formal witnesses**:
  - **Counterexamples**: `Papers.arxiv_2304_03234.thm_main_card_one_counterexample` (for $\lvert G\rvert = 1$) and `Papers.arxiv_2304_03234.thm_main_nontrivial_zmod_three_counterexample` (for $\mathbb{Z}/3\mathbb{Z}$ under $d \neq 0$) in `Papers/arxiv_2304_03234/ErrataWitnesses.lean`.
  - **Amended theorems**: `Papers.arxiv_2304_03234.critical_size_bound` (`Papers/arxiv_2304_03234/MainTheorem.lean`) adds `2 ≤ Fintype.card G`, and `Papers.arxiv_2304_03234.critical_size_nontrivial_bound` (`Papers/arxiv_2304_03234/MainTheorem.lean`) includes the large-group threshold `N₀ ≤ Fintype.card G` together with `1 / 2 ≤ subsetProb ...`.

## Source & Attribution

- **Title**: *On the Threshold for Szemerédi's Theorem with Random Differences*
- **Author(s)**: Jop Briët, Davi Castro-Silva
- **Copyright**: Copyright © 2024 Jop Briët, Davi Castro-Silva (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.03234 (`arXiv:2304.03234v3`); DOI: https://doi.org/10.37236/12415; The Electronic Journal of Combinatorics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all compiled mathematical definitions, lemmas, propositions, theorems, and corollaries in `random_szemeredi.tex` (`arXiv:2304.03234v3`, DOI `10.37236/12415`). Every theorem is proved in Lean 4 **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

During formalization, four minor statement discrepancies in small-parameter edge cases and external concentration exponents were identified in the compiled source. For each discrepancy, the formalization provides both a compiling counterexample witness (`Papers/arxiv_2304_03234/ErrataWitnesses.lean`) and the amended theorem statement (`## Formalization Notes`).

## Main Theorems (`namespace Papers.arxiv_2304_03234`, plus `PaperLib` Prerequisites)

| Source Result (`random_szemeredi.tex`) | Lean Declaration | Module | Summary |
|:--- |:--- |:--- |:--- |
| Theorem `thm:main` (lines 271–277) | `critical_size_bound` | `MainTheorem.lean` | $m^*_{t,\varepsilon}(G) \le C(t,\varepsilon) (\log \lvert G\rvert)^{2t+3} \lvert G\rvert^{1 - 2/(t+1)}$ for finite abelian $G$ with $\lvert G\rvert \ge 2$ and $\gcd(\lvert G\rvert, t!) = 1$ |
| Theorem `thm:main` ($d \neq 0$ variant) | `critical_size_nontrivial_bound`, `criticalSizeNontrivial_spec_of_large` | `MainTheorem.lean` | Probability $\ge 1/2$ attainment and same threshold bound under nonzero-difference intersectivity ($d \neq 0$) for $\lvert G\rvert \ge N_0(t, \varepsilon)$ coprime to $t!$ |
| Theorem `thm:integers` (lines 256–261, 279–280) | `criticalSizeInt_spec_of_large`, `int_critical_size_bound`, `int_critical_size_isLittleO`, `eventually_int_critical_size_le_rpow_add`, `int_critical_size_pow_add` | `IntegerThreshold.lean` | Probability $\ge 1/2$ attainment and $m^*_{t,\varepsilon}(N) \le C(t,\varepsilon) (\log N)^{2t+3} N^{1 - 2/(t+1)}$ for $N \ge N_0(t, \varepsilon)$, hence $m^*_{t,\varepsilon}(N) = o(N^{1 - 2/(t+1) + \delta})$ for $\delta > 0$ |
| Theorem `thm:Khintchine` (lines 402–408) | `Matrix.rademacher_bool_sum_l2_opNorm_le_ten` | `PaperLib/Probability/RandomMatrix/RademacherKhintchine.lean` | Noncommutative Rademacher Khintchine bound for $d \times d$ real matrices ($d \ge 2$) |
| Theorem `thm:kimvu` (lines 441–448) | `ProbabilityTheory.hypergraphPoly_kimVu_concentration` | `PaperLib/Probability/Concentration/HypergraphPolynomial/Moments.lean` | Kim–Vu / Schudy–Sviridenko hypergraph polynomial concentration under $\mathrm{Bern}(p)^V$ with repaired deviation factor $\lambda^k$ |
| Proposition `prop:set_bern` (lines 452–469) | `ProbabilityTheory.uniformSubset_expectation_le_two_mul_bernoulli` | `PaperLib/Probability/Concentration/HypergraphPolynomial/UniformSubset.lean` | Uniform $t$-subset vs. $\mathrm{Bern}(p)^n$ expectation comparison with amended constant factor $2$ |
| Corollary `cor:kimvu` (lines 471–492) | `ProbabilityTheory.uniformSubset_hypergraphPoly_tail_of_pos`, `ProbabilityTheory.uniformSubset_hypergraphPoly_tail` | `PaperLib/Probability/Concentration/HypergraphPolynomial/UniformSubset.lean` | Uniform $t$-subset tail bound $C (\log n)^k \mu$ with probability $\le C' / n^4$ |
| Lemma `lem:symmetrization` (lines 547–578) | `symmetrization_ineq` | `Reduction.lean` | Rademacher symmetrization of progression discrepancy averages |
| Lemma `lem:CS` (lines 598–635) | `cauchy_schwarz_trick` | `Reduction.lean` | Bipartition $[m] = L \uplus R$ with bilinear sign-correlation lower bound |
| Lemma `lem:prune` (lines 814–888) | `oddRowWeight_prune_tail`, `pairHypergraph_prune_tail`, `evenHypergraph_prune_tail` | `MainOddHypergraph.lean`, `MainEven.lean` | Unsigned row-weight ($X_i$) and row-$\ell_1$ upper-tail bounds $C (\log N)^k m / N^{1 - 2/k}$ with probability $\le C' / N^4$ |

## File Structure

- `Papers/arxiv_2304_03234/` — Top-level umbrella module exporting all paper modules.
- `Papers/arxiv_2304_03234/Defs.lean` — Intersective sets, uniform subset probabilities, critical sizes, normalized progression counts, and binomial shift estimates.
- `Papers/arxiv_2304_03234/Reduction.lean` — Varnavides-type Szemerédi lower bound, outlaw discrepancy estimates, Rademacher symmetrization, multilinearity reduction to `{-1, 1}^G`, and the Cauchy–Schwarz trick.
- `Papers/arxiv_2304_03234/MainEven.lean` — Even progression length ($k = 2r$, $r \ge 2$) matrix construction, hypergraph pruning, and Khintchine bound.
- `Papers/arxiv_2304_03234/MainOdd.lean` — Odd progression length ($k = 2r + 1$, $r \ge 1$) good difference selection and symmetric pair matrices.
- `Papers/arxiv_2304_03234/MainOddHypergraph.lean` — Row-grouped pair matrices, unsigned row weight `oddRowWeight`, and hypergraph pruning tail bounds (`oddRowWeight_prune_tail`, `pairHypergraph_prune_tail`) for odd $k$.
- `Papers/arxiv_2304_03234/MainOddBound.lean` — Pruned pair row matrix norm bounds and Khintchine threshold estimate for odd $k$.
- `Papers/arxiv_2304_03234/MainTheorem.lean` — Parity-uniform combination and main finite abelian group threshold theorems (`thm:main`).
- `Papers/arxiv_2304_03234/IntegerThreshold.lean` — Bertrand prime modular embedding $[N] \hookrightarrow \mathbb{Z}/p\mathbb{Z}$, threshold specification `criticalSizeInt_spec_of_large`, and integer interval threshold bounds (`thm:integers`).
- `Papers/arxiv_2304_03234/ErrataWitnesses.lean` — Formal counterexample theorems witnessing the four compiled-source statement discrepancies.
- `## Formalization Notes` — Detailed documentation of the four source discrepancies and their repairs.

### Reusable `PaperLib` Modules

- `PaperLib/Analysis/Matrix/MixedOperatorNorm.lean` — Matrix $\ell_\infty \to \ell_1$ operator norm and comparison inequalities with row $\ell_1$ and spectral norms.
- `PaperLib/Combinatorics/Additive/CoprimeProgressionRemoval.lean` — Varnavides-type arithmetic progression lower bounds across finite abelian groups via coprime-minor linear removal and the $\mathbb{Z}/3\mathbb{Z}$ nonzero-difference obstruction.
- `PaperLib/Combinatorics/Hypergraph/MultiHypergraph.lean` — Finite multi-hypergraphs and incidence/flag infrastructure (upstream leaf reused).
- `PaperLib/Probability/Concentration/HypergraphPolynomial/Basic.lean` — Hypergraph polynomials $f$, partial derivatives $f_A$, maximum expectations $\mu_i, \mu, \mu'$, and Efron–Stein variance bounds under $\mathrm{Bern}(p)^V$.
- `PaperLib/Probability/Concentration/HypergraphPolynomial/Moments.lean` — Inductive Efron–Stein $L^q$ moment bounds and Schudy–Sviridenko / Kim–Vu hypergraph polynomial concentration inequality.
- `PaperLib/Probability/Concentration/HypergraphPolynomial/UniformSubset.lean` — Uniform $t$-subset vs. Bernoulli expectation comparison and uniform-subset hypergraph polynomial tail bounds.
- `PaperLib/Probability/RandomMatrix/RademacherKhintchine.lean` — Noncommutative Rademacher Khintchine inequality via Girko hermitization and Lieb concavity.
