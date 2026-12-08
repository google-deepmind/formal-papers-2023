# Generalized Hausdorff Metric on $S_b$-Metric Space and Some Fixed Point Results

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Jayanta Sarkar, Megha Pandey, Tanmoy Som, and B. S. Choudhury, *Generalized Hausdorff metric on $S_{b}$-metric space and some fixed point results* (`arXiv:2303.02619v1`).

## Formalization Notes

The notes below record mathematical discrepancies identified in Jayanta Sarkar, Megha Pandey, Tanmoy Som, and B. S. Choudhury, *Generalized Hausdorff metric on $S_{b}$-metric space and some fixed point results* (`arXiv:2303.02619v1`, `Sb_metric_space.tex`), together with the formal counterexamples and amended formulations verified in `Papers/arxiv_2303_02619/`.

### 1. Limit Points and Closed Sets (`Sb_metric_space.tex`, lines 220–221)

- **Compiled statement**: Line 220 states *"A point $x\in K\subseteq \mathcal{H}$ is said to be limit point of $K$ if there exists a sequence, $\{x_n\}_{n\in \mathbb{N}}$, such that $\lim_{n\to \infty}x_n=x$"* (for a sequence $\{x_n\}_{n\in \mathbb{N}} \subseteq K$), and line 221 defines a closed subset of $\mathcal{H}$ as *"a set which contains all its limit points"*.
- **Mathematical issue**: Requiring $x \in K$ (rather than $x \in \mathcal{H}$) in the definition of a limit point of $K$ makes the closedness condition ("contains all its limit points") hold vacuously for every subset $K \subseteq \mathcal{H}$, including open intervals such as $(0, 1) \subseteq \mathbb{R}$.
- **Formal counterexample and repair**: In `Papers/arxiv_2303_02619/Basic.lean`, `IsLimitPoint` quantifies over ambient elements $x \in \mathcal{H}$ approximated by sequences in $K$ (the standard sequential-limit-point definition), and `not_isClosedSet_Ioo_realLinearSbMetric` proves that $(0, 1) \subseteq \mathbb{R}$ is not closed under `realLinearSbMetric 1` ($S_b(x, y, z) = |x - z| + |y - z|$), since $x_n = \frac{1}{n + 2} \in (0, 1)$ converges to $0 \notin (0, 1)$.

### 2. Example 3.2 (Discontinuity and Contraction Failure at $h = 0$, `Sb_metric_space.tex`, lines 395–403)

- **Compiled statement**: On $\mathcal{H} = \mathbb{R}$ equipped with $S_b(h, u, w) = s\{|h - w| + |u - w|\}$ for $s \ge 1$, Example 3.2 defines $\mathfrak{T} : \mathbb{R} \to \mathcal{CB}(\mathbb{R})$ by
  $$\mathfrak{T} h = \begin{cases} \left[\frac{h}{24s}, \frac{3h}{24s} + 1\right], & h \ge 0, \\ \{0\}, & h < 0, \end{cases}$$
  and states that $H_b(\mathfrak{T} h, \mathfrak{T} h, \mathfrak{T} u) \le \frac{1}{4s} S_b(h, h, u)$ for every $h, u \in \mathbb{R}$ and that $\mathfrak{T}$ is continuous.
- **Mathematical issue**: At $(h, u) = (0, -1)$, we have $\mathfrak{T}(0) = [0, 1]$ and $\mathfrak{T}(-1) = \{0\}$, so
  $$H_b(\mathfrak{T}(0), \mathfrak{T}(0), \mathfrak{T}(-1)) = H_b([0, 1], [0, 1], [0, 0]) = 2s \ge 2,$$
  whereas $\frac{1}{4s} S_b(0, 0, -1) = \frac{1}{4s}(2s) = \frac{1}{2} < 2s$. Likewise, taking $h_n = -\frac{1}{n + 1} \to 0$ gives $H_b(\mathfrak{T} h_n, \mathfrak{T} h_n, \mathfrak{T}(0)) = 2s \ge 2 \not\to 0$, so $\mathfrak{T}$ is discontinuous at $h = 0$.
- **Formal counterexamples and repair**: In `Papers/arxiv_2303_02619/Examples.lean`, `example3_2_not_contraction_at_zero` and `example3_2_not_continuous_at_zero` prove both failures on $\mathbb{R}$, and `example3_2_fixedPoints` verifies $\operatorname{Fix}(\mathfrak{T}) = \left[0, \frac{24s}{24s - 3}\right]$. Restricting the domain to the complete subspace $[0, \infty)$ eliminates the jump at $h = 0$: `example3_2_repaired_contraction` proves $H_b(\mathfrak{T}_{\mathrm{rep}} h, \mathfrak{T}_{\mathrm{rep}} h, \mathfrak{T}_{\mathrm{rep}} u) \le \frac{1}{4s} S_b(h, h, u)$ for all $h, u \in [0, \infty)$, and `example3_2_repaired_fixedPoints` proves $\operatorname{Fix}(\mathfrak{T}_{\mathrm{rep}}) = \left[0, \frac{24s}{24s - 3}\right]$.

### 3. Example 3.4 (Jump at $h = 0$ and Fixed-Point Upper Endpoint, `Sb_metric_space.tex`, lines 486–493)

- **Compiled statement**: On $\mathcal{H} = \mathbb{R}$ equipped with $S_b(h, u, w) = s\{|h - w| + |u - w|\}$ for $s \ge 1$, Example 3.4 defines $\mathfrak{T} : \mathbb{R} \to \mathcal{CB}(\mathbb{R})$ by
  $$\mathfrak{T} h = \begin{cases} \left[\frac{h - 1}{48s} - 1, \frac{3(h - 1)}{48s} + 2\right], & h \ge 0, \\ \{0\}, & h < 0, \end{cases}$$
  states that $H_b(\mathfrak{T} h, \mathfrak{T} h, \mathfrak{T} u) \le \frac{1}{8s} S_b(h, h, u)$ for all $h, u \in \mathbb{R}$ (so $\mathfrak{T}$ satisfies the hypothesis of Theorem 3.3 with $r = \frac{1}{8s}$), and states that the set of all fixed points of $\mathfrak{T}$ is $\left[0, \frac{96s + 3}{48s - 3}\right]$.
- **Mathematical issues**:
  1. *Failure across $h = 0$*: At $(h, u) = (0, -1)$, we have $\mathfrak{T}(0) = \left[-\frac{1}{48s} - 1, -\frac{3}{48s} + 2\right]$ (which contains $0$, so $D_b(0, \mathfrak{T}(0)) = 0$ and $\eta\left(\frac{1}{8s}\right) D_b(0, \mathfrak{T}(0)) = 0 \le S_b(0, 0, -1)$) and $\mathfrak{T}(-1) = \{0\}$, giving
     $$H_b(\mathfrak{T}(0), \mathfrak{T}(0), \mathfrak{T}(-1)) = 2s \max\left(1 + \frac{1}{48s}, 2 - \frac{3}{48s}\right) = 4s - \frac{1}{8} \ge \frac{31}{8} > \frac{1}{4} = \frac{1}{8s} S_b(0, 0, -1),$$
     disproving both the global contraction bound and the conditional Kikkawa–Suzuki hypothesis of Theorem 3.3 at $(0, -1)$.
  2. *Sign in the fixed-point upper endpoint*: For $h \ge 0$, $h \in \mathfrak{T} h$ holds if and only if
     $$h \le \frac{3(h - 1)}{48s} + 2 \iff (48s - 3) h \le 96s - 3 \iff h \le \frac{96s - 3}{48s - 3}$$
     (whereas the text prints $\frac{96s + 3}{48s - 3}$, which is strictly larger than $\frac{96s - 3}{48s - 3}$ and hence not a fixed point of $\mathfrak{T}$ for every $s > 1$).
- **Formal counterexamples and repair**: In `Papers/arxiv_2303_02619/Examples.lean`, `example3_4_not_kikkawa_suzuki_at_zero` disproves the contraction and Kikkawa–Suzuki hypothesis at $(0, -1)$, `example3_4_fixedPoints` and `example3_4_upper_endpoint_ne_of_one_lt` establish $\operatorname{Fix}(\mathfrak{T}) = \left[0, \frac{96s - 3}{48s - 3}\right]$ and $\frac{96s + 3}{48s - 3} \notin \mathfrak{T}\left(\frac{96s + 3}{48s - 3}\right)$ for every $s > 1$, and `example3_4_repaired_contraction` / `example3_4_repaired_fixedPoints` verify the contraction bound and exact fixed-point set $\left[0, \frac{96s - 3}{48s - 3}\right]$ on $[0, \infty)$.

## Source & Attribution

- **Title**: *Generalized Hausdorff metric on $S_{b}$-metric space and some fixed point results*
- **Author(s)**: Jayanta Sarkar, Megha Pandey, Tanmoy Som, B. S. Choudhury
- **Copyright**: Copyright © 2023 Jayanta Sarkar, Megha Pandey, Tanmoy Som, B. S. Choudhury (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.02619 (`arXiv:2303.02619v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Verification Scope

Every definition, topological property, hyperspace inequality, fixed-point theorem, and worked example in Sections 1–3 of `arXiv:2303.02619v1` is formalized and verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry` placeholders:

- **Section 1 ($S_b$-metric space preliminaries)**: `IsSbMetricSpace`, `IsSymmetricSbMetricSpace`, Examples 1.1(i)–(iii) (`realLinearSbMetric`, `normedLinearSbMetric`, `metricLinearSbMetric`), open and closed balls (`openBall`, `closedBall`), sequence convergence (`ConvergesTo`), Cauchy sequences (`IsCauchySeq`), completeness (`IsComplete`), diameter and bounded sets (`diam`, `IsBoundedSet`), limit points (`IsLimitPoint`), and closed sets (`IsClosedSet`).
- **Section 2 (Generalized Hausdorff $S_b$-metric)**: nonempty subsets (`NonemptySubsets`), closed bounded subsets (`ClosedBoundedSubsets`), point-to-set distance (`ptSetDist`), common closed neighborhoods (`commonClosedNhd`), the generalized Hausdorff $S_b$-distance (`hausdorffRadii`, `hausdorffSbDist`), Lemma 2.1 (`lemma2_1_four_mul` and the sharp bound `lemma2_1`), Remark 2.2 (`remark2_2_four_mul` and the sharp symmetric $S_b$-metric property `remark2_2_three_mul`), and Lemma 2.3 (`lemma2_3`).
- **Section 3 (Multi-valued fixed-point theorems & worked examples)**: Nadler-type multi-valued contraction theorem (`theorem3_1`, `theorem3_1_continuous`), Kikkawa–Suzuki-type multi-valued contraction theorem (`suzukiEta`, `theorem3_2`), the concluding remark deducing Theorem 3.1 from Theorem 3.3 (`remark3_5_theorem3_1_of_theorem3_2`), and the worked Examples 3.2 and 3.4 (`example3_2_map`, `example3_2_repaired`, `example3_4_map`, `example3_4_repaired`).

Three minor mathematical discrepancies in `arXiv:2303.02619v1` (in Definition 1.5, Example 3.2, and Example 3.4) are documented with formal counterexamples and amended formulations in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2303_02619/`](Papers/arxiv_2303_02619/): Public umbrella importing all paper modules below.
- [`Papers/arxiv_2303_02619/Basic.lean`](Papers/arxiv_2303_02619/Basic.lean): Section 1 definitions, Examples 1.1(i)–(iii), topological and sequential notions, and the Definition 1.5 sequential-closure counterexample (`not_isClosedSet_Ioo_realLinearSbMetric`).
- [`Papers/arxiv_2303_02619/Hausdorff.lean`](Papers/arxiv_2303_02619/Hausdorff.lean): Section 2 hyperspace carriers, Lemma 2.1 (`lemma2_1_four_mul`, `lemma2_1`), Remark 2.2 (`remark2_2_four_mul`, `remark2_2_three_mul`), and Lemma 2.3 (`lemma2_3`).
- [`Papers/arxiv_2303_02619/FixedPoint.lean`](Papers/arxiv_2303_02619/FixedPoint.lean): Section 3 fixed-point results — Theorem 3.1 (`theorem3_1`, `theorem3_1_continuous`), Theorem 3.3 (`theorem3_2`), and the concluding remark (`remark3_5_theorem3_1_of_theorem3_2`).
- [`Papers/arxiv_2303_02619/Examples.lean`](Papers/arxiv_2303_02619/Examples.lean): Closed-interval Hausdorff $S_b$-distance formula (`hausdorffSbDist_Icc_Icc`), formalization notes disproofs for Examples 3.2 and 3.4 across $h = 0$, exact fixed-point sets, and repaired contractive maps on $[0, \infty)$.
- [`PaperLib/Topology/SbMetricSpace/Hyperspace.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Topology/MetricSpace/SbMetricSpace/Hyperspace.lean): Reusable, universe-polymorphic theory of balls, completeness, closed bounded subsets, point-to-set distance, and the generalized Hausdorff $S_b$-metric on $S_b$-metric spaces.
