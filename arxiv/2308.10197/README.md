# Lean 4 Formalization of `arxiv-2308.10197`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Paper**: *Generating Preferential Attachment Graphs via a Pólya Urn with Expanding Colors*  
**Authors**: Somya Singh, Fady Alajaji, and Bahman Gharesifard  
**Venue**: *Network Science* 12 (2024), 139–159 (`arXiv:2308.10197v2`)

## Formalization Notes

Somya Singh, Fady Alajaji, and Bahman Gharesifard, *Generating Preferential Attachment Graphs via a Pólya Urn with Expanding Colors*, Network Science 12 (2024), 139–159.

All theorems, lemmas, corollaries, and definitions of `main.tex` hold verbatim as stated, with the sole exception of two algebraic substitution slips in the printed closed-form expression of **Corollary 2** (Eq. (17)) when specializing **Corollary 1** (Eq. (16)) to unit reinforcement $\Delta_n = 1$.

---

### Note 1: Omitted Index Exclusion $p \notin \{i_1, \dots, i_k\}$ in the $1 \le k \le t - j + 1$ Branch of Corollary 2

1. **Source Location**: `main.tex`, Section 3, Corollary 2, Eq. (17), line 349:
   $$P(N_{j,t} = k) = \sum_{(i_1, i_2, \dots, i_k) \in \mathcal{A}_{j,k}^{(t)}} \frac{\Gamma(k+1) \prod_{p=j}^{t} \left(2(p-1) - \sum_{l=1}^{k} \mathbbm{1}(i_l \le p-1)\right)}{\prod_{n=j-1}^{t-1} (2n+1)} \quad \text{for } 1 \le k \le t - j + 1.$$

2. **Counterexample & Cause**: In Corollary 1 (Eq. (16), line 339), the second numerator product runs over $p \in \{j, \dots, t\}$ with $p \notin \{i_1, \dots, i_k\}$. When substituting $\Delta = 1$ in Eq. (17) (line 349), the restriction $p \notin \{i_1, \dots, i_k\}$ was accidentally dropped from the product index.
   - At $t = 2, j = 2, k = 1$ with $\Delta_n = 1$ for all $n \ge 1$, all hypotheses of Corollary 2 hold ($1 \le t$, $1 \le j \le t$, $1 \le k \le t - j + 1 = 1$). At draw $t = 2$ the urn contains $2$ balls of color $c_1$ and $1$ ball of color $c_2$, so the true probability is
     $$P(N_{2,2} = 1) = \frac{1}{3}.$$
   - However, $\mathcal{A}_{2,1}^{(2)} = \{(2)\}$, and the printed product without $p \notin \{2\}$ includes the $p = 2$ factor $2(2 - 1) - \mathbbm{1}(2 \le 1) = 2$, yielding
     $$\frac{\Gamma(2) \cdot 2}{2 \cdot 1 + 1} = \frac{2}{3} \ne \frac{1}{3}.$$
   - Similarly, at $t = 1, j = 1, k = 1$, $P(N_{1,1} = 1) = 1$, whereas the printed formula includes $p = 1$ giving $2(0) - 0 = 0 \ne 1$.

3. **Compiling Lean Disproofs**:
   - `Papers.arxiv_2308_10197.not_measureReal_drawCount_one_eq_printed_pos` (`Papers/arxiv_2308_10197/DegreeDistribution.lean`)
   - `Papers.arxiv_2308_10197.not_forall_measureReal_drawCount_one_eq_printed_pos` (`Papers/arxiv_2308_10197/DegreeDistribution.lean`)
   - `Papers.arxiv_2308_10197.pmfFormulaOne_two_two_one_ne_printed` (`Papers/arxiv_2308_10197/Combinatorics.lean`)

4. **Sharp Amended Statement**: Restoring the condition $p \notin \{i_1, \dots, i_k\}$ in the numerator product makes the $1 \le k \le t - j + 1$ branch of Corollary 2 exact for all $t \ge 1$ and $1 \le j \le t$:
   - `Papers.arxiv_2308_10197.measureReal_drawCount_one_eq_of_pos` (`Papers/arxiv_2308_10197/DegreeDistribution.lean`)
   - `Papers.arxiv_2308_10197.measureReal_drawCount_one_eq` (`Papers/arxiv_2308_10197/DegreeDistribution.lean`)
   - `Papers.arxiv_2308_10197.measureReal_vertexDegree_one_eq` (`Papers/arxiv_2308_10197/BirthTimeDistribution.lean`)

---

### Note 2: Mis-factored Numerator Product in the $k = 0$ Branch of Corollary 2

1. **Source Location**: `main.tex`, Section 3, Corollary 2, Eq. (17), line 350:
   $$P(N_{j,t} = 0) = \frac{2\Gamma(t+1)}{\Gamma(j-1)\prod_{n=j-1}^{t-1} (2n+1)} \quad \text{for } k = 0.$$

2. **Counterexample & Cause**: In Corollary 1 (Eq. (16), line 340), setting $\Delta = 1$ in the numerator gives $\prod_{p=j}^{t} 2(p - 1)$.
   - For $j \ge 2$, there are $t - j + 1$ factors of $2$, and $\prod_{p=j}^{t} (p - 1) = (j - 1) j \cdots (t - 1) = \frac{(t - 1)!}{(j - 2)!} = \frac{\Gamma(t)}{\Gamma(j - 1)}$, so
     $$\prod_{p=j}^{t} 2(p - 1) = \frac{2^{t - j + 1} \Gamma(t)}{\Gamma(j - 1)}$$
     rather than $\frac{2 \Gamma(t + 1)}{\Gamma(j - 1)}$ (which replaces $2^{t - j + 1}$ by $2$ and shifts $\Gamma(t)$ to $\Gamma(t + 1) = t \Gamma(t)$). Moreover, for $j = 1$, the $p = 1$ factor $2(1 - 1) = 0$ makes $P(N_{1,t} = 0) = 0$ (since color $c_1$ is drawn deterministically at $t = 1$), whereas $\Gamma(j - 1) = \Gamma(0)$ is a pole of the gamma function.
   - Even at regular parameters where every gamma argument is a strictly positive integer — specifically $t = 2, j = 2, k = 0$ with $\Delta_n = 1$ ($\Gamma(t + 1) = \Gamma(3) = 2$ and $\Gamma(j - 1) = \Gamma(1) = 1$) — the true probability is
     $$P(N_{2,2} = 0) = \frac{2}{3},$$
     whereas the printed formula evaluates to
     $$\frac{2 \Gamma(3)}{\Gamma(1) (2 \cdot 1 + 1)} = \frac{4}{3} > 1.$$

3. **Compiling Lean Disproofs**:
   - `Papers.arxiv_2308_10197.not_measureReal_drawCount_one_eq_printed_zero` (`Papers/arxiv_2308_10197/DegreeDistribution.lean`)
   - `Papers.arxiv_2308_10197.not_forall_measureReal_drawCount_one_eq_printed_zero` (`Papers/arxiv_2308_10197/DegreeDistribution.lean`)
   - `Papers.arxiv_2308_10197.pmfFormulaOne_two_two_zero_ne_printed` (`Papers/arxiv_2308_10197/Combinatorics.lean`)

4. **Sharp Amended Statement**: For all $t \ge 1$ and $1 \le j \le t$ under $\Delta_n = 1$ ($n \ge 1$),
   $$P(N_{j,t} = 0) = \begin{cases} 0 & \text{if } j = 1, \\ \dfrac{2^{t - j + 1} \Gamma(t)}{\Gamma(j - 1) \prod_{n=j-1}^{t-1} (2n + 1)} & \text{if } 2 \le j \le t, \end{cases}$$
   proved in:
   - `Papers.arxiv_2308_10197.measureReal_drawCount_one_eq_zero_case` (`Papers/arxiv_2308_10197/DegreeDistribution.lean`)
   - `Papers.arxiv_2308_10197.measureReal_drawCount_one_eq` (`Papers/arxiv_2308_10197/DegreeDistribution.lean`)
   - `Papers.arxiv_2308_10197.measureReal_vertexDegree_one_eq` (`Papers/arxiv_2308_10197/BirthTimeDistribution.lean`)

## Source & Attribution

- **Title**: *Generating Preferential Attachment Graphs via a Pólya Urn with Expanding Colors*
- **Author(s)**: Somya Singh, Fady Alajaji, Bahman Gharesifard
- **Copyright**: Copyright © 2023 Somya Singh, Fady Alajaji, Bahman Gharesifard (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.10197 (`arXiv:2308.10197v2`); DOI: https://doi.org/10.1017/nws.2024.3; Net Sci 12 (2024) 139-159
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Canonical Carriers

This directory contains a complete, `sorry`-free Lean 4 formalization of `main.tex`, exported through `Papers/arxiv_2308_10197/` in the `Papers.arxiv_2308_10197` namespace:

- **Expanding-Color Pólya Urn Process (`UrnProcess.lean`)**: Constructs the infinite-horizon probability space `(UrnTraj, polyaUrnMeasure Δ)` directly via Mathlib's Ionescu–Tulcea theorem (`ProbabilityTheory.Kernel.trajMeasure`) from Markov transition kernels `urnKernel Δ n`. Ball counts `ballCount Δ t j ω` and `totalBalls Δ t ω` are defined recursively step-by-step following Section 2 of the paper, making the closed-form urn ratio identity (Lemma 1) a genuine inductive theorem. Conditional draw probabilities are formalized both via measure-theoretic conditional expectation (`MeasureTheory.condExp`) and elementary conditional probability (`ProbabilityTheory.cond`), together with stochastic independence (`ProbabilityTheory.IndepFun`) of $Z_{t,t}$ from $(\mathbf{Z}_1, \dots, \mathbf{Z}_{t-1})$.
- **Growing Preferential Attachment Multigraph (`GrowingGraph.lean`)**: Models $\mathcal{G}_t(\omega)$ on `Graph ℕ ℕ` (`Mathlib.Combinatorics.Graph.Basic`) starting from the single-vertex self-loop `Graph.bouquet 1 {0}` and iteratively adjoining `Graph.banana (drawnColor (s + 1) ω) (s + 2) {s + 1}` via edge-disjoint `Graph.Compatible.union` (`TauCeti.Combinatorics.Graph.Union`). Vertex degrees $d_{j,t}(\omega)$ are modeled via `Graph.incidenceCount` (`TauCeti.Combinatorics.Graph.Incidence.Basic`, counting each incident edge identity once, so $d_{j,t} = 1 + N_{j,t}$ for all $1 \le j \le t + 1$), with an explicit bridge to loop-twice valency `Graph.degree` (`PaperLib.Combinatorics.Graph.Degree`).
- **Combinatorial Index Sets & Degree Distribution (`Combinatorics.lean`, `DegreeDistribution.lean`, `BirthTimeDistribution.lean`)**: Formalizes the draw-time tuple sets $\mathcal{A}_{j,k}^{(t)}$ and $\mathcal{B}_{j,k}^{(t)}$, the exact time-varying PMF of $N_{j,t}$ and $d_{j,t}$ (Theorem 1), the constant-reinforcement specialization $\Delta_n = \delta > 0$ (Corollary 1), the unit-reinforcement $\Delta_n = 1$ gamma-function specialization (`Real.Gamma`) together with counterexamples and sharp amended formulations (Corollary 2), the PMF normalization and universal polynomial identity (Theorem 2), Barabási–Albert degree-proportionality for $\Delta_n = 1$, expected and empirical birth times $\overline{b}_t(k)$ and $b_t(k)$ (Definition 1), and the simulation reinforcement schedules $f(t)$ and $g(t)$.

## Module Map & Source Correspondence

| Module | Main Source Items Formalized |
|:--- |:--- |
| `Papers/arxiv_2308_10197/UrnProcess.lean` | Section 2 urn recursion, draw vectors $\mathbf{Z}_t$ (Eq. (1)), composition $\mathbf{U}_t$ (Eq. (2)), Lemma 1 (Eqs. (3)–(4)), Remark 1 (Eq. (5)), Figure 1, conditional and marginal draw laws (Eqs. (6)–(9)), independence of $Z_{t,t}$, and draw counts $N_{j,t}$ |
| `Papers/arxiv_2308_10197/Combinatorics.lean` | Section 3 index tuple sets $\mathcal{A}_{j,k}^{(t)}$ (Eq. (11)) and $\mathcal{B}_{j,k}^{(t)}$ (Eqs. (18)–(19)), closed-form PMF & `Real.Gamma` reductions, and universal polynomial normalization identity (Eq. (22)) |
| `Papers/arxiv_2308_10197/GrowingGraph.lean` | Section 2–4 multigraph $\mathcal{G}_t$ on `Graph ℕ ℕ`, spatial encoding equivalence, Example 2.1 & Figure 2, $d_{j,t} = 1 + N_{j,t}$, Barabási–Albert equivalence for $\Delta_t = 1$, Definition 1 expected birth time $\overline{b}_t(k)$ (Eq. (24)), empirical average birth time $b_t(k)$ (Eq. (25)), and schedules $f, g$ (Eq. (26)) |
| `Papers/arxiv_2308_10197/DegreeDistribution.lean` | Section 3 Theorem 1 (Eq. (10)), Corollary 1 (Eq. (16)), Corollary 2 (Eq. (17)) counterexamples & sharp amended theorem, and Theorem 2 (Eq. (20)) |
| `Papers/arxiv_2308_10197/BirthTimeDistribution.lean` | Degree-form PMF corollaries for $d_{j,t}$, closed-form analytical expressions and sum identity for $\overline{b}_t(k)$, and joint intended-domain non-vacuity witnesses across Section 3–4 regimes |

## Formalization Context

- **Foundational Axioms**: Every declaration in `Papers.arxiv_2308_10197` depends solely on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Megatheorems & Open Conjectures**: None (`0` `PaperLib` megatheorems, `0` open-conjecture hypotheses, `0` `sorry`s).
- **Formalization notes**: Two algebraic substitution slips in the printed closed-form expression of Corollary 2 (Eq. (17)) are shown not to hold as stated via counterexample at regular parameter values ($t = 2, j = 2$) and repaired sharply; see `## Formalization Notes` for full details.
