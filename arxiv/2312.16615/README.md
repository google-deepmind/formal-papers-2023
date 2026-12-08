# Constrained Quantization for a Uniform Distribution (`arXiv:2312.16615v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization, verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero external axioms or megatheorems, of:

> Pigar Biteng, Mathieu Caguiat, Dipok Deb, Mrinal Kanti Roychowdhury, and Beatriz Vela Villanueva, *Constrained quantization for a uniform distribution*, `arXiv:2312.16615v2` (`math.PR`, 2023).

## Formalization Notes

**Paper**: Pigar Biteng, Mathieu Caguiat, Dipok Deb, Mrinal Kanti Roychowdhury, and Beatriz Vela Villanueva, *Constrained quantization for a uniform distribution*, `arXiv:2312.16615v2` (`math.PR`, 2023), https://arxiv.org/abs/2312.16615.

All quantitative formulas, optimal $n$-point configurations ($n \ge 1$), constrained quantization errors $V_n(P)$, intermediate polynomial and rational integral expressions, examples ($n = 6, 7$), Figure 1 configurations ($1 \le n \le 9$), and asymptotic limits ($V_\infty(P) = 1/4$, $D(P) = 1$, and quantization coefficient $1/12$) in Sections 3 and 4 of `arXiv:2312.16615v2` hold unconditionally as stated. Below we record one minor statement discrepancy in the general preliminary Proposition 2 (Section 2), together with a geometric scope note on Remark 3 (Section 2) and a typographical integrand note on Lemma 7 (Section 3).

---

### 1. Proposition 2 (`main.tex`, lines 281–284, `arXiv:2312.16615v2`)

- **Compiled source statement**:
  > *"Let $P$ be a continuous Borel probability measure. Let $\alpha_n$ be an optimal set of $n$-points for $n \in \mathbb{N}$. Then, (i) $P(M(a \mid \alpha_n)) > 0$, and (ii) $P(\partial M(a \mid \alpha_n)) = 0$ for $a \in \alpha_n$, where $\partial M(a \mid \alpha_n)$ represents the boundary of the Voronoi region $M(a \mid \alpha_n)$."*

- **Discussion**:
  In unconstrained quantization on $\mathbb{R}^d$ (cf. Graf and Luschgy, *Foundations of Quantization for Probability Distributions*, 2000), a continuous probability measure whose support contains at least $n$ points satisfies $V_n(P) < V_{n-1}(P)$, forcing every element of an optimal $n$-point set to carry positive Voronoi mass; if $P$ is absolutely continuous with respect to $d$-dimensional Lebesgue measure, every Voronoi bisector hyperplane also has $P$-measure zero. When transferred verbatim to general constrained quantization with an arbitrary closed constraint $S \subseteq \mathbb{R}^2$, two edge phenomena arise:
  1. **Part (i) when $V_n(P) = V_{n-1}(P)$**: Even if $P$ is absolutely continuous with respect to two-dimensional Lebesgue measure on $\mathbb{R}^2$ (hence atomless, with compact connected support and finite second moment) and $S$ is a nonempty compact connected line segment, a single point of $S$ can strictly dominate all other points of $S$ everywhere on $\mathrm{supp}(P)$. Then $V_2(P) = V_1(P)$, and adjoining any second point $a \in S$ produces a $2$-element optimal set $\alpha_2 \subseteq S$ whose Voronoi cell $M(a \mid \alpha_2)$ is disjoint from $\mathrm{supp}(P)$, so $P(M(a \mid \alpha_n)) = 0$.
     - **Lean counterexample**: `Papers.arxiv_2312_16615.exists_optimal_zero_voronoi_measure_counterexample` in `Papers/arxiv_2312_16615/Preliminaries.lean` (taking $P$ uniform on the closed unit disk $\overline{B}(0, 1) \subseteq \mathbb{R}^2$, $S = \{0\} \times [2, 3]$, $n = 2$, and $\alpha_2 = \{(0, 2), (0, 3)\}$, where $P(M((0, 3) \mid \alpha_2)) = 0$).
  2. **Part (ii) for atomless measures concentrated on a lower-dimensional subset**: In the paper's setting, $P$ is supported on the one-dimensional segment $[0, 2] \times \{0\} \subseteq \mathbb{R}^2$ (atomless on $\mathbb{R}^2$, though singular with respect to two-dimensional Lebesgue measure). For such an atomless measure, if a closed constraint $S$ is symmetric across the support line — for instance $S = \{(1, 1), (1, -1)\}$ — then $\alpha_2 = S$ is an optimal $2$-point set whose Voronoi boundary $\partial M((1, 1) \mid \alpha_2)$ is the entire horizontal axis $\mathbb{R} \times \{0\}$, giving $P(\partial M((1, 1) \mid \alpha_2)) = 1$.
     - **Lean counterexample**: `Papers.arxiv_2312_16615.exists_optimal_pos_boundary_measure_counterexample` in `Papers/arxiv_2312_16615/Preliminaries.lean`.

- **Amended general statements and unconditional specialization to the paper's problem**:
  - **General part (i) under strict error decrease**: Whenever $n \ge 2$ and $V_n(P) < V_{n-1}(P)$, every optimal $n$-point set $\alpha_n$ has exact cardinality $n$ and satisfies $P(M(a \mid \alpha_n)) > 0$ for all $a \in \alpha_n$ (`Papers.arxiv_2312_16615.ncard_eq_and_voronoi_measure_pos_of_strict_decrease`; for $n = 1$, $P(M(a \mid \alpha_1)) = 1$ by `Papers.arxiv_2312_16615.voronoi_measure_eq_one_of_isOptimalPointSet_one`).
  - **General part (ii) for two-dimensional Lebesgue-absolutely-continuous measures**: Whenever $P \ll \mathrm{volume}$ on $\mathbb{R}^2$, $P(\partial M(a \mid \alpha)) = 0$ holds for every finite $\alpha \subseteq \mathbb{R}^2$ and $a \in \alpha$ (`Papers.arxiv_2312_16615.frontier_voronoiRegion_measure_zero_of_ac`).
  - **Unconditional validity for the paper's $(P, S)$**: Because the triangle-side union $S = S_1 \cup S_2$ is a graph over $x \in [0, 2]$ (so no two distinct points of $S$ share an $x$-coordinate) and $V_{n+1}(P) < V_n(P)$ holds for every $n \ge 1$ (`Papers.arxiv_2312_16615.paperQuantError_succ_lt`), **both (i) and (ii) hold unconditionally for all $n \ge 1$** in the paper's constrained quantization problem (`Papers.arxiv_2312_16615.baseUniformMeasure_frontier_voronoiRegion_eq_zero` and `Papers.arxiv_2312_16615.paperOptimal_ncard_and_voronoi_properties`).

---

### 2. Formalization Note on Remark 3 (`main.tex`, lines 287–289) and Display Integrals in Lemma 7 (lines 520–521)

- **Remark 3**: Along the support line $\mathbb{R} \times \{0\}$ of $P$, Voronoi regions of an optimal configuration $\alpha_n \subseteq S_1 \cup S_2$ intersect only between consecutive (adjacent) elements in horizontal coordinate order (`Papers.arxiv_2312_16615.baseVoronoi_inter_nonempty_only_adjacent`), which is the exact property used in Section 3 to partition $[0, 2]$. Away from $y = 0$ in the ambient plane $\mathbb{R}^2$, perpendicular bisectors of $S_1$ and $S_2$ have slopes $-1/\sqrt{3}$ and $+1/\sqrt{3}$ and meet below the base line; for $n = 4$, $(1, -1) \in \partial M(a_1 \mid \alpha_4) \cap \partial M(b_1 \mid \alpha_4)$ even though $a_2$ lies between $a_1$ and $b_1$ (`Papers.arxiv_2312_16615.exists_nonadjacent_common_boundary_in_plane`).
- **Typographical integrand order in Lemma 7**: In the proof display on lines 520–521 (and 534–535), the two $S_2$ integrands on $[d, 2(b_1 + b_2) - 6]$ and $[2(b_1 + b_2) - 6, 2]$ swap the labels $b_1$ and $b_2$ relative to $b_2 < b_1$, whereas the resulting algebraic expression on lines 536–537 and equations (3.2)–(3.3) on lines 549–551 are computed with the geometrically nearer site ($b_2$ on $[d, 2(b_1 + b_2) - 6]$ and $b_1$ on $[2(b_1 + b_2) - 6, 2]$) and are verified in `Papers.arxiv_2312_16615.twoSideU_two_right`, `Papers.arxiv_2312_16615.twoSideV_two_right_coord`, and `Papers.arxiv_2312_16615.twoSideError_two_right`.

## Source & Attribution

- **Title**: *Constrained quantization for a uniform distribution*
- **Author(s)**: Pigar Biteng, Mathieu Caguiat, Dipok Deb, Mrinal Kanti Roychowdhury, Beatriz Vela Villanueva
- **Copyright**: Copyright © 2023 Pigar Biteng, Mathieu Caguiat, Dipok Deb, Mrinal Kanti Roychowdhury, Beatriz Vela Villanueva (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.16615 (`arXiv:2312.16615v2`); arXiv `math.PR` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview

Let $\triangle OAB \subseteq \mathbb{R}^2$ be the equilateral triangle with vertices $O(0, 0)$, $A(2, 0)$, and $B(1, \sqrt{3})$, let $P$ be the Borel probability measure uniformly distributed on the base $[0, 2] \times \{0\}$, and let the constraint set be $S = S_1 \cup S_2$, where $S_1 = OB$ and $S_2 = AB$ are the two non-base sides of $\triangle OAB$.

For each integer $n \ge 1$, the $n$-th constrained quantization error is
$$V_n(P) = \inf \left\{ \int_{\mathbb{R}^2} \min_{a \in \alpha} d(x, a)^2 \, dP(x) : \alpha \subseteq S,\; 1 \le \mathrm{card}(\alpha) \le n \right\},$$
and any finite subset $\alpha \subseteq S$ of cardinality at most $n$ achieving $V_n(P)$ is an optimal set of $n$-points for $P$.

Every section of `arXiv:2312.16615v2` is formalized unconditionally under standard Lean axioms:

1. **General constrained quantization and equilateral geometry (Sections 1–2)**:
   - General distortion error $V(P; \alpha)$, $n$-th constrained quantization error $V_n(P)$, asymptotic limit $V_\infty(P) = \lim_{n \to \infty} V_n(P)$, existence of optimal $n$-point sets for compact constraints under finite second moment, constrained quantization dimension $D(P)$, and $\kappa$-dimensional constrained quantization coefficient.
   - Canonical Euclidean geometry of $\triangle OAB$ in `EuclideanSpace ℝ (Fin 2)`, the uniform law $P$ pushed forward from $[0, 2]$ to $[0, 2] \times \{0\}$, Voronoi cells $M(a \mid \alpha)$, canonical perpendicular-bisector equations, reflection invariance across $x = 1$, perpendicular-foot clamping to $a \in [0, 1/2]$ on $S_1$ and $b \in [3/2, 2]$ on $S_2$ (Note 1), repaired and specialized versions of Proposition 2 (together with explicit counterexamples to the unguarded general formulation; see `## Formalization Notes`), and Voronoi interval adjacency along the base line (Remark 3).
2. **Optimal $n$-point sets and quantization errors for all $n \ge 1$ (Section 3 & Figure 1)**:
   - **Small $n$ ($1 \le n \le 5$)**: Exact closed-form errors and complete `iff` characterizations of all optimal $n$-point sets for $n = 1$ ($V_1 = 13/12$, Proposition 1), $n = 2$ ($V_2 = 13/48$, Proposition 2), $n = 3$ ($V_3 = \frac{-637}{108}(28\sqrt{13} - 101)$, Proposition 3), $n = 4$ ($V_4 = 49/192$, Remark 4), and $n = 5$ ($V_5 = \frac{-5341}{300}(84\sqrt{109} - 877)$, Remark 4), including every case-split polynomial and rational distortion identity from the proofs.
   - **Per-side occupancy and general $n \ge 6$**: Lemmas 5 ($n \ge 2$ meets both sides), 6 ($n \ge 4$ has at least two elements per side), and 7 ($n \ge 6$ has at least three elements per side), together with the $(\ell, 1)$ and $(\ell, 2)$ closed-form formulas; Theorem 8 giving the exact $(\ell, m)$ step sizes $u, v$, optimal sets $\alpha_n$, and quantization error $V_n$; Remark 9 and Corollary 10 proving the unique balanced split $\ell = m = k$ with $V_{2k} = \frac{1}{48}\left(12 + \frac{1}{k^2}\right)$ for $n = 2k$ and $\{\ell, m\} = \{k, k + 1\}$ for $n = 2k + 1$; Examples 11 ($n = 6$, $V_6 = 109/432$) and 12 ($n = 7$, $V_7 = \frac{21037}{288\sqrt{21037} + 41772}$); and Figure 1 configurations for $n = 8, 9$.
3. **Constrained quantization dimension and coefficient (Section 4)**:
   - Asymptotic constrained quantization error $V_\infty(P) = 1/4$, Theorem 1 proving that the constrained quantization dimension exists and equals $D(P) = 1$, Theorem 2 proving that the $D(P)$-dimensional constrained quantization coefficient exists and equals $1/12$, and Remark 3 contrasting the constrained invariants $(V_\infty = 1/4,\; D = 1,\; \text{coeff} = 1/12)$ with the unconstrained invariants on $\mathbb{R}^2$ $(V_\infty = 0,\; D = 1,\; \text{coeff} = 1/3)$.

## Module Mapping

| Paper Section | Items in `arXiv:2312.16615v2` | Lean Module |
|:--- |:--- |:--- |
| Umbrella | Full re-export and overview | `Papers/arxiv_2312_16615/` |
| Sections 1–2 (setup) | Eq. (1), $D(P)$, quantization coefficient, $\triangle OAB$, uniform measure $P$, density $f$, reflection symmetry | `Papers/arxiv_2312_16615/Defs.lean` |
| Section 2 (Voronoi) | Voronoi regions, canonical equation, Note 1, Proposition 2, Remark 3 | `Papers/arxiv_2312_16615/Preliminaries.lean` |
| Section 3 (single-side) | Midpoint grid optimality on $[0, d]$ and single-side uniform midpoint grids on $S_1$ and $S_2$ | `Papers/arxiv_2312_16615/SingleSide.lean` |
| Section 3 (two-side) | General two-side $(\ell, m)$ variational bounds, global uniqueness, symmetry, concavity, balanced splits | `Papers/arxiv_2312_16615/TwoSide.lean` |
| Section 3 ($1 \le n \le 5$) | Propositions 1, 2, 3, Remark 4, Figure 1 ($1 \le n \le 5$) | `Papers/arxiv_2312_16615/SmallCases.lean` |
| Section 3 ($n \ge 6$ & general $n$) | Lemmas 5, 6, 7, Theorem 8, Remark 9, Corollary 10, Examples 11–12, Figure 1 ($n = 6, 7, 8, 9$) | `Papers/arxiv_2312_16615/OptimalSets.lean` |
| Section 4 | $V_\infty(P) = 1/4$, Theorem 1, Theorem 2, Remark 3 | `Papers/arxiv_2312_16615/Asymptotics.lean` |
