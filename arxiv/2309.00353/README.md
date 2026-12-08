# Metrical Properties of the Product of Partial Quotients with Geometric Mean in Continued Fractions (`arXiv:2309.00353v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mumtaz Hussain, Bixuan Li, and Nikita Shulga, *"Metrical properties of the product of partial quotients with geometric mean in continued fractions"* (`arXiv:2309.00353v1`).

## Source & Attribution

- **Title**: *Metrical properties of the product of partial quotients with geometric mean in continued fractions*
- **Author(s)**: Mumtaz Hussain, Bixuan Li, Nikita Shulga
- **Copyright**: Copyright © 2023 Mumtaz Hussain, Bixuan Li, Nikita Shulga (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00353 (`arXiv:2309.00353v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview

Let $x \in [0, 1) \setminus \mathbb{Q}$ have regular continued fraction expansion $x = [0; a_1(x), a_2(x), \ldots]$, and let $f(n) = d n + t$ with integers $d \ge 1$ and $t \ge 0$. For an eventually positive function $\psi : \mathbb{N} \to \mathbb{R}$, define

$$E_f(\psi) = \left\{ x \in [0, 1) : \Bigl(\prod_{i=1}^n a_{i f(n)}(x)\Bigr)^{1/n} \ge \psi(n) \text{ for infinitely many } n \in \mathbb{N} \right\},$$

with exponential and double-exponential growth parameters

$$\log B = \liminf_{n \to \infty} \frac{\log \psi(n)}{d n}, \qquad \log b = \liminf_{n \to \infty} \frac{\log \log \psi(n)}{d n^2}.$$

The formalization establishes the complete Hausdorff dimension dichotomy (**Theorem 1.3**, `Papers.arxiv_2309_00353.dimH_geomMeanSet_eq`, and **Theorem 1.4**, `Papers.arxiv_2309_00353.dimH_constBaseSet_thm2`), together with the background Wang–Wu (**Theorem 1.1**, `Papers.arxiv_2309_00353.wangWu_dimH_singleQuotientSet`) and Huang–Wu–Xu (**Theorem 1.2**, `Papers.arxiv_2309_00353.huangWuXu_dimH_consecutiveProdSet`) dimension theorems and **Remark 1.5** (offset independence and linear-gap monotonicity):

- **Finite exponential regime ($1 \le B < \infty$)**: $\dim_{\mathrm{H}} E_f(\psi) = \dim_{\mathrm{H}} E_B = s_B$, where $s_B = \inf\{ s \ge 0 : \mathsf{P}(-s \log |T'| - (2s - 1)\log B) \le 0 \}$, decreasing continuously from $s_1 = 1$ to $\lim_{B \to \infty} s_B = 1/2$.
- **Intermediate super-exponential regime ($B = \infty$, $1 < b < \infty$)**: $\dim_{\mathrm{H}} E_f(\psi) = \frac{1}{1 + b}$.
- **Boundary super-exponential regime ($B = \infty$, $b \le 1$)**: $\dim_{\mathrm{H}} E_f(\psi) = \frac{1}{2}$.
- **Ultra-fast regime ($B = \infty$, $b = \infty$)**: $\dim_{\mathrm{H}} E_f(\psi) = 0$.

Built on the continued-fraction topological pressure and Łuczak super-exponential dimension foundations in `PaperLib.Algebra.ContinuedFractions.{Pressure, BandDimension, LuczakDimension}`, the formalization also provides paper-independent bounded-product power sum estimates and the Huang–Wu–Xu consecutive-product and Wang–Wu single-quotient dimension theorems in reusable `PaperLib.Algebra.ContinuedFractions.*` modules.

## Formalization Notes

All main theorems and propositions of `arXiv:2309.00353v1` (**Theorem 1.1**, **Theorem 1.2**, **Theorem 1.3**, **Theorem 1.4**, **Proposition 2.1**, **Lemma 2.2**, **Lemma 2.3**, **Proposition 2.4**, **Proposition 2.5**, **Proposition 2.6**, **Proposition 2.7**, **Proposition 2.8**, **Proposition 3.1**, **Lemma 3.2**, **Proposition 5.2**, and **Lemma 6.1**) hold in full generality as stated. Four intermediate boundary or divisibility steps in `main.tex` fail as literally written on edge cases under the paper's standing assumptions; each counterexample is formalized under standard Lean axioms in `Papers.arxiv_2309_00353` (`Papers/arxiv_2309_00353/Errata.lean`) alongside its sharp repair:

1. **Finite-alphabet level-$n$ partition sum at $B = 1$ and $f(n) = 1$ (`main.tex:878–879`, `arXiv:2309.00353v1`)**:
   - *Source step*: For any finite $\mathcal{A} \subseteq \mathbb{N}$ and $n \ge 1$, the sum $\sum_{a_1,\ldots,a_{f(n)} \in \mathcal{A}} q_{f(n)}(a_1,\ldots,a_{f(n)})^{-2s} B^{-(2s-1)dn}$ equals $1$ at $s = s_B(\mathcal{A}, n)$.
   - *Counterexample*: `Papers.arxiv_2309_00353.levelCritSum_gt_one_counterexample` — at $d = 1$, $t = 0$, $n = 1$ ($f(1) = 1$), $B = 1$ (permitted by **Theorem 1.4**), and $\mathcal{A} = \{1, 2\}$, $q_1(1) = 1$ and $q_1(2) = 2$ give $1 + 2^{-2s} > 1$ for every $s \in \mathbb{R}$.
   - *Repair*: Requiring $f(n) \ge 2$ or $B > 1$ yields exact normalization at $s = s_B(\mathcal{A}, n)$ (`Papers.arxiv_2309_00353.levelCritSum_finset_eq_one` in `PressureThreshold.lean`).

2. **Parity obstruction to exact block divisibility $f(n_k) - 1 = r_k f(N)$ (`main.tex:1073`, `arXiv:2309.00353v1`)**:
   - *Source step*: Integers $r_k \ge 1$ and $n_k$ are chosen with $f(n_k) - 1 = r_k f(N)$ for $N > 2$.
   - *Counterexample*: `Papers.arxiv_2309_00353.no_exact_linearGap_multiple_counterexample` — for standing linear-gap parameters $d = 2$, $t = 0$, $f(n_k) - 1 = 2 n_k - 1$ is odd while $r_k f(N) = 2 r_k N$ is always even.
   - *Repair*: Using Euclidean quotient $r_k = \lfloor (f(n_k) - 1) / f(N) \rfloor$ (`Papers.arxiv_2309_00353.rBlock` in `LowerBoundCantor.lean`) with $< f(N)$ deterministic digits equal to $2$ on the remainder indices, matching the Euclidean division used later in Section 6 (`main.tex:1843–1845`).

3. **Sibling fundamental-interval gap factor $1/M$ (`main.tex:1170–1172`, Eq. (4.2), `arXiv:2309.00353v1`)**:
   - *Source step*: Eq. (4.2) states $g_n(a_1, \ldots, a_n) \ge \frac{1}{M} |J_n(a_1, \ldots, a_n)|$ for all admissible prefixes $(a_1, \ldots, a_n) \in D_n$.
   - *Counterexample*: `Papers.arxiv_2309_00353.sibling_gap_one_div_M_counterexample` — at $d = 1$, $t = 0$, any $M \ge 2$, and $N \ge 3$, the admissible order-$2$ prefixes $(1, 1)$ and $(1, 2)$ have $\mathrm{dist}(J_2(1, 1), J_2(1, 2)) = \frac{1}{9M + 12} < \frac{1}{6M + 9} = \frac{1}{M} |J_2(1, 1)|$.
   - *Repair*: The sharper factor $\frac{1}{6M}$ holds uniformly for every admissible prefix of order $n \ge 1$ (`Papers.arxiv_2309_00353.dist_fundInterval_ge_of_ne` in `LowerBoundIntervals.lean`) and suffices for the Frostman ball bounds.

4. **Logarithmic factor near $\phi(n) = 1$ in Lemma 5.1 (display (5.1); Huang–Wu–Xu Lemma 4.8, `main.tex:1730–1735`, `arXiv:2309.00353v1`)**:
   - *Source step*: For any positive $\phi : \mathbb{N} \to \mathbb{R}$, $\sum_{1 \le a_{f(n)} \cdots a_{k f(n)} < \phi(n)} (a_{f(n)} \cdots a_{k f(n)})^{-s} \ll \phi(n)^{1-s} (\log \phi(n))^{k-1}$.
   - *Counterexample*: `Papers.arxiv_2309_00353.bounded_prod_rpow_sum_counterexample` — at $k = 2$ and $\phi(n) = 1 + \frac{1}{n + 2} > 1$, the tuple $(1, 1)$ makes the sum at least $1$ for all $n$ while $\phi(n)^{1-s} \log \phi(n) \to 0$.
   - *Repair*: Replacing $(\log \phi(n))^{k-1}$ by $(1 + \log \phi(n))^{k-1}$ holds for all $\phi(n) \ge 1$ (`Nat.sum_inv_rpow_strictBoundedProdTuples` in `LuczakWeighted.lean`), and when $\phi(n) \ge e$ it implies the stated $(\log \phi(n))^{k-1}$ bound with factor $2^{k-1}$ (`Papers.arxiv_2309_00353.sum_inv_rpow_strictBoundedProd_le` in `UpperBound.lean`).

## Modules

### Reusable `PaperLib` Modules

Built on the pre-existing `PaperLib.Algebra.ContinuedFractions.Pressure`, `PaperLib.Algebra.ContinuedFractions.BandDimension`, and `PaperLib.Algebra.ContinuedFractions.LuczakDimension` foundations, this formalization adds:

- `PaperLib.Algebra.ContinuedFractions.LuczakWeighted`: Weighted reciprocal power sum estimates over tuples with bounded product.
- `PaperLib.Algebra.ContinuedFractions.ConsecutiveProductPressure`: Iterative potential and critical dimension threshold for consecutive partial-quotient products.
- `PaperLib.Algebra.ContinuedFractions.ConsecutiveProductUpper`: Hausdorff dimension upper bounds for consecutive partial-quotient product sets.
- `PaperLib.Algebra.ContinuedFractions.ConsecutiveProductCantor`: Cantor subset construction and Frostman measure for consecutive partial-quotient products.
- `PaperLib.Algebra.ContinuedFractions.ConsecutiveProductLower`: Hausdorff dimension lower bounds for consecutive partial-quotient product sets.
- `PaperLib.Algebra.ContinuedFractions.ConsecutiveProductDim`: Exact Hausdorff dimension dichotomy for consecutive partial-quotient products (Huang–Wu–Xu theorem) and single partial quotients (Wang–Wu theorem).

### Paper Modules (`Papers.arxiv_2309_00353`)

- `Papers.arxiv_2309_00353` (`Papers/arxiv_2309_00353/`): Top-level re-export umbrella.
- `Papers.arxiv_2309_00353.Defs` (`Papers/arxiv_2309_00353/Defs.lean`): Target sets `geomMeanSet` and `constBaseSet`, growth parameters `logB` and `logb`, pressure potential `cfPotential`, and critical exponents `critDim` and `levelCritDim`.
- `Papers.arxiv_2309_00353.CantorOptimization` (`Papers/arxiv_2309_00353/CantorOptimization.lean`): Minimax optimization of partial-quotient growth profiles and optimal Cantor approximation set.
- `Papers.arxiv_2309_00353.PressureThreshold` (`Papers/arxiv_2309_00353/PressureThreshold.lean`): Monotonicity, continuity, finite-level convergence, and asymptotic limits of `critDim`.
- `Papers.arxiv_2309_00353.LowerBoundCantor` (`Papers/arxiv_2309_00353/LowerBoundCantor.lean`): Euclidean-division block structure and Cantor subset for the lower bound.
- `Papers.arxiv_2309_00353.LowerBoundIntervals` (`Papers/arxiv_2309_00353/LowerBoundIntervals.lean`): Fundamental interval lengths and repaired `1 / (6 * M)` sibling gap estimates.
- `Papers.arxiv_2309_00353.LowerBoundMeasure` (`Papers/arxiv_2309_00353/LowerBoundMeasure.lean`): Borel probability measure on the Cantor subset and cylinder mass bounds.
- `Papers.arxiv_2309_00353.LowerBoundSchedule` (`Papers/arxiv_2309_00353/LowerBoundSchedule.lean`): Rapidly growing schedule for stage transitions.
- `Papers.arxiv_2309_00353.LowerBoundHolder` (`Papers/arxiv_2309_00353/LowerBoundHolder.lean`): Local Hölder exponents along the fundamental interval hierarchy.
- `Papers.arxiv_2309_00353.LowerBoundFrostman` (`Papers/arxiv_2309_00353/LowerBoundFrostman.lean`): Frostman ball estimate and Hausdorff dimension lower bound for `constBaseSet`.
- `Papers.arxiv_2309_00353.UpperBound` (`Papers/arxiv_2309_00353/UpperBound.lean`): Repaired bounded-product power sums and Hausdorff dimension upper bound for `constBaseSet`.
- `Papers.arxiv_2309_00353.Section6` (`Papers/arxiv_2309_00353/Section6.lean`): Full dimension dichotomy across exponential and super-exponential regimes, Remark 1.5 offset independence and gap monotonicity, and concrete witnesses.
- `Papers.arxiv_2309_00353.Errata` (`Papers/arxiv_2309_00353/Errata.lean`): Verified counterexamples for the four intermediate source boundary/constant issues.
- `Papers.arxiv_2309_00353.MainTheorems` (`Papers/arxiv_2309_00353/MainTheorems.lean`): Top-level theorems and 1-to-1 recalls of all compiled numbered claims in `arXiv:2309.00353v1`.
