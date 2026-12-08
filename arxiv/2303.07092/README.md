# Harris' Criterion and Hardy Inequalities on Graphs (`arXiv:2303.07092v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, lemmas, propositions, theorems, corollaries,
examples, and remarks of Simon Murmann and Marcel Schmidt, *Harris' criterion and Hardy
inequalites on graphs* (`arXiv:2303.07092v1`, `arXiv:2303.07092v1`), verified under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external megatheorems or unproved
conjecture hypotheses.

## Formalization Notes

Source: Simon Murmann and Marcel Schmidt, *Harris' criterion and Hardy inequalites on graphs*,
`arXiv:2303.07092v1` (`arXiv:2303.07092v1`, submitted 2023-03-13), compiled from
`discrete_sobolev_spaces.tex`.

Below we record mathematical statement discrepancies encountered during Lean 4 formalization,
together with their formal counterexamples (satisfying all standing and local assumptions of the
source) and amended statements proved under standard Lean axioms.

1. **Discrete $p$-chain rule minimum vs. maximum (`Lemma 4.2`,
   `discrete_sobolev_spaces.tex` lines 728–742)**
   - *Source statement*: For $f \in C(X)$ with $f(X) \subseteq I$ and an increasing concave
     $\varphi \in C^1(I)$, line 731 states
     $|\nabla(\varphi \circ f)|^p(x) \ge \inf_{y \sim x} (\varphi'(f(x) \wedge f(y)))^p |\nabla f|^p(x)$.
   - *Discrepancy*: Because $\varphi$ is concave, $\varphi'$ is nonincreasing on $I$, so the mean
     value point $\xi \in [f(x) \wedge f(y), f(x) \vee f(y)]$ satisfies
     $\varphi'(\xi) \ge \varphi'(f(x) \vee f(y))$ rather than $\varphi'(f(x) \wedge f(y))$
     (note that line 872 in the proof of Proposition 4.6 already uses $f(x) \vee f(y)$).
   - *Counterexample & repair*: `exists_fin2_not_pchain_rule_min` in `ChainRulesHardy.lean`
     exhibits a counterexample on the two-vertex complete graph at $p = 2$ with
     $\varphi(t) = \sqrt{t}$ on $I = (0, \infty)$; `pGradENN_comp_ge_of_concaveOn`,
     `ofReal_rpow_mul_pGradENN_le_of_concaveOn`, and `rpow_mul_pGrad_le_of_concaveOn` prove the
     inequality with $\max(f(x), f(y))$.

2. **Square-root comparison and Hardy inequalities for $1 < p < 2$ (`Lemma 4.4`
   `\label{lemma:main estimate}` lines 775–810; `Proposition 4.6` `\label{proposition:hardy}`
   lines 841–880; `Theorem 2.6` Part 1 `\label{thm:boundary hardy}` lines 443–451; `Corollary 2.7`
   `\label{corollary:corollary  2}` lines 470–486)**
   - *Source statements*: Stated for all $1 < p < \infty$ without an adjacent edge-ratio bound on
     $f$ or $h$ (or with explicit $p$-independent prefactors $1/p$ and
     $1/(p 2^p K^{p/2})$ in Proposition 4.6).
   - *Discrepancy*: In the proof of Lemma 4.4 (line 807), bounding $\xi_{xy}^{-(p-2)/2}$ below by
     $f(x)^{-(p-2)/2}$ when $f(x) \ge f(y)$ (and $-\xi_{xy}^{-(p-2)/2} \ge -f(x)^{-(p-2)/2}$ when
     $f(x) < f(y)$) requires $(p - 2)/2 \ge 0$, i.e. $p \ge 2$. When $1 < p < 2$, the exponent
     $(p - 2)/2$ is negative and the inequality reverses. Without a uniform bound on adjacent
     ratios $h(x)/h(y)$, the boundary square-root Hardy inequality and Sobolev inclusion of
     Theorem 2.6 Part 1 and Corollary 2.7 also fail for $1 < p < 2$.
   - *Counterexamples & repairs*:
     - For $p \ge 2$, Lemma 4.4, Proposition 4.6 (with exact printed constants), Theorem 2.6
       Part 1, and Corollary 2.7 hold as stated (`two_mul_sqrt_mul_pLaplacian_ge_of_two_le`,
       `hardy_sqrt_le_pEnergy_of_two_le`, `hardy_le_pEnergy_of_ratio_bdd_of_two_le` in
       `ChainRulesHardy.lean`; `hardy_sqrt_le_pEnergy_H01p_of_two_le`,
       `inH01p_iff_memEllPPGradDiv_sqrt_of_two_le` in `BoundaryHardy.lean`).
     - For $p = 3/2 \in (1, 2)$, `exists_fin2_not_main_estimate_lt_two` and
       `exists_nat_not_prop_hardy_lt_two` in `ChainRulesHardy.lean` disprove Lemma 4.4 and the
       printed constants of Proposition 4.6, while `exists_nat_not_boundary_hardy_lt_two` in
       `BoundaryHardyCounterexample.lean` constructs a connected locally finite weighted path on
       $\mathbb{N}$ satisfying all hypotheses of Theorem 2.6 Part 1 and Corollary 2.7 for which
       $\frac{|\nabla \delta_\sigma^{1/2}|}{\delta_\sigma^{1/2}} f \notin \ell^p(\mathbb{N}, m)$
       for some $f \in H_0^{1,p}(\mathbb{N}, m)$.
     - Under an edge-ratio bound $\sup_{x \sim y} f(x)/f(y) < \infty$, amended versions of
       Lemma 4.4, Proposition 4.6, Theorem 2.6 Parts 1–2, and Corollary 2.7 hold for all
       $1 < p < \infty$ (`two_mul_sqrt_mul_pLaplacian_ge_of_ratio_bdd`,
       `hardy_sqrt_le_pEnergy_of_ratio_bdd`, `hardy_le_pEnergy_of_ratio_bdd`,
       `hardy_sqrt_le_pEnergy_H01p_of_ratio_bdd`, `hardy_le_pEnergy_H01p_of_ratio_bdd`,
       `inH01p_iff_memEllPPGradDiv_sqrt_of_ratio_bdd`). Theorem 2.6 Part 2 and Corollary 2.8 already include the adjacent-ratio hypothesis and hold
       unconditionally for all $1 < p < \infty$ (`hardy_le_pEnergy_H01p_of_ratio_bdd`,
       `inH01p_iff_memEllP_div_delta`).

3. **Incoming-degree characterization of trees (`Subsection 6.2`,
   `discrete_sobolev_spaces.tex` line 1004)**
   - *Source statement*: For a connected graph $b$ with $b(x, y) \in \{0, 1\}$ and root $o \in X$,
     line 1004 states that $b$ being a tree is equivalent to $\deg_-(x) = 1$ for all
     $x \in X \setminus \{o\}$.
   - *Discrepancy*: Because $\deg_-(x)$ sums only over neighbors in $S_{d(o,x)-1}$, edges joining
     two vertices on the same combinatorial sphere $S_n$ do not contribute to $\deg_-$.
   - *Counterexample & repair*: `exists_fin3_not_isTree_degMinus_eq_one` in `TreeBoundaries.lean`
     gives the triangle graph $K_3$ on `Fin 3` rooted at `0` ($\deg_-(1) = \deg_-(2) = 1$, not a
     tree); `isTree_iff_degMinus_eq_one_and_no_sphere_adj` proves the equivalence once same-sphere
     edges are excluded.

4. **Index order in ray ancestor monotonicity (`Lemma 6.1`,
   `discrete_sobolev_spaces.tex` line 1018)**
   - *Source statement*: Line 1018 writes $x_n \wedge x_m = x_m$ for $m \ge n$ along an infinite
     injective ray converging to $x \in \partial_{d_w} X$.
   - *Discrepancy*: Along a ray moving away from the root $o$, $x_m$ is the ancestor of $x_n$
     when $m \le n$ (matching line 1020's $n > m$ and line 1082's $n \ge m$).
   - *Counterexample & repair*: `exists_hasse_nat_not_monotone_paths_reverse` in
     `TreeBoundaries.lean` shows on the ray tree $\mathbb{N}$ with $w(m, n) = 2^{-\min(m,n)}$ that
     no infinite injective ray satisfies $x_n \wedge x_m = x_m$ for all $m \ge n$;
     `exists_infiniteRay_tendsto_cauchyBoundary` proves Lemma 6.1 with $m \le n$.

5. **Root cutoff choice and root term $|f(o)|^p m(o)$ on spherically symmetric trees
   (`Subsection 6.3` line 1124 and `Example 6.4` line 1182)**
   - *Root cutoff note (`line 1124`)*: Truncating $\delta_{d_w}$ at
     $D_1 = \sum_{k=1}^\infty \alpha(k)$ agrees with $\sum_{k=n}^\infty \alpha(k)$ on all spheres
     $n \ge 1$, but gives $\delta_{d_w}(o) = \delta_{d_w}(1) = D_1$ and hence
     $|\nabla \delta_{d_w}|(o) = 0$ (`delta_cutoff_tail_and_pGrad_root_zero` in
     `SphericallySymmetricTrees.lean`), whereas Corollary 2.8 requires
     $\inf_{x \in X} |\nabla \delta_{d_w}|(x) > 0$ on all of $X$. Truncating at
     $D \ge \sum_{k=0}^\infty \mathrm{treeEdgeSeq}(k)$ (which equals $\sum_{k=0}^\infty \alpha(k)$
     when $m$ is antitone and $k$ is monotone) preserves all formulas for $n \ge 1$ while ensuring
     $|\nabla \delta_{d_w}|(o) > 0$ (`pGrad_delta_root_pos`).
   - *Root term in Example 6.4 (`line 1182`)*: Line 1182 writes $+ f(0)^p m(0)$ rather than
     $+ |f(o)|^p m(o)$ when separating the $n = 0$ sphere term $A|f|^p(0) m(0) = |f(o)|^p m(o)$
     of $\|f\|_p^p$. For odd integer exponents such as $p = 3$, functions $f \in H_0^{1,p}(X, m)$
     with $f(o) < 0$ can make the un-absoluted right-hand side strictly negative:
     `exists_polynomial_growth_not_unabs_root_term` in `PolynomialGrowthExamples.lean`
     exhibits an explicit counterexample at $p = 3$, and `hardy_of_polynomial_growth` proves the
     inequality with $|f(o)|^p m(o)$.

## Source & Attribution

- **Title**: *Harris' criterion and Hardy inequalites on graphs*
- **Author(s)**: Simon Murmann, Marcel Schmidt
- **Copyright**: Copyright © 2023 Simon Murmann, Marcel Schmidt (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.07092 (`arXiv:2303.07092v1`, `arXiv:2303.07092v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results in `Papers.arxiv_2303_07092` are proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`). Where minor statement discrepancies occur in the preprint
(such as $\max$ vs. $\min$ in the discrete concave chain rule, the $1 < p < 2$ vs. $p \ge 2$
regime in the square-root comparison and boundary Hardy inequalities without an adjacent-ratio
bound, same-sphere edges in the incoming-degree tree characterization, ray ancestor index order,
the Subsection 6.3 root cutoff $D_1 = \sum_{k=1}^\infty \alpha(k)$ vs.
$D \ge \sum_{k=0}^\infty \mathrm{treeEdgeSeq}(k)$ for $|\nabla \delta_{d_w}|(o) > 0$, and
$|f(o)|^p m(o)$ at the root in Example 6.4), both formal counterexamples and repaired
statements are proved; see `## Formalization Notes` for details.

## Module Overview

- `Papers/arxiv_2303_07092/Basic.lean` — Section 2 setup and Example 2.1: weighted graphs
  (`WeightedGraph`, bridges to `PaperLib.Combinatorics.WeightedGraph.FormalOperator`),
  discrete $\ell^p(X, m)$ norms, extended and real $p$-energy $\mathcal{Q}$, discrete $p$-gradient
  $|\nabla f|$, formal $p$-Laplacian $\mathcal{L}$ on $\mathcal{F}_p$, $p$-intrinsic pseudo
  metrics with the Rademacher gradient bound, path pseudo metrics (`pathDist`,
  `canonicalEdgeWeight`, combinatorial distance characterization), and Cauchy boundaries
  $\partial_\sigma X$ with truncated boundary distance $\delta_\sigma$.
- `Papers/arxiv_2303_07092/SobolevSpace.lean` — Section 2 Sobolev spaces and Section 3
  Lemmas 3.1–3.2 & Proposition 3.3: Lipschitz contraction and lattice bounds for $\mathcal{Q}$,
  pointwise lower semicontinuity of $\mathcal{Q}$, isometric embedding into $L^p(X \sqcup E, \mu)$,
  and completeness, uniform convexity, and reflexivity of $H^{1,p}(X, m)$ and $H_0^{1,p}(X, m)$.
- `Papers/arxiv_2303_07092/SobolevClosure.lean` — Section 3 Propositions 3.4–3.5 & Lemma 3.6:
  the space $\mathcal{D}_0$, the identity $H_0^{1,p}(X, m) = \mathcal{D}_0 \cap \ell^p(X, m)$,
  pointwise lower semicontinuity of the restricted energy $\mathcal{Q}_0$ via weak sequential
  compactness and Mazur's lemma, and the energy bound on subsets with bounded $\deg / m$.
- `Papers/arxiv_2303_07092/ChainRulesHardy.lean` — Section 4 Lemmas 4.1–4.5 & Proposition 4.6:
  properties of $\mathcal{F}_p$, discrete $p$-chain rule for increasing concave functions,
  algebraic identity for $2 f \mathcal{L} f$, square-root comparison estimate (for $p \ge 2$ and
  under adjacent-ratio bounds for all $p > 1$, plus $1 < p < 2$ counterexamples), Picone's
  inequality, and compactly supported Hardy inequalities.
- `Papers/arxiv_2303_07092/MainCriteria.lean` — Sections 2 & 5 Theorem 2.2 and Corollaries 2.3–2.5:
  Harris' criterion on discrete graphs (`inH01p_of_memEllPPGradDiv`), extended-gradient and
  $C_0(X)$ remarks, geometric Harris criterion for $\delta_\sigma^\alpha$ and $\delta_\sigma$, and
  $H^{1,p}(X, m) = H_0^{1,p}(X, m)$ under finite intrinsic balls or bounded $\deg / m$.
- `Papers/arxiv_2303_07092/BoundaryHardy.lean` — Sections 2 & 5 Theorem 2.6 and
  Corollaries 2.7–2.8: boundary Hardy inequalities on $H_0^{1,p}(X, m)$ and the two-sided
  characterizations of $H_0^{1,p}(X, m)$ within $H^{1,p}(X, m)$.
- `Papers/arxiv_2303_07092/BoundaryHardyCounterexample.lean` — Counterexample at $p = 3/2$ to
  Theorem 2.6 Part 1 and Corollary 2.7 without an adjacent-ratio bound, together with a
  nondegenerate joint witness at $p = 2$ with unbounded degrees and nonempty Cauchy boundary.
- `Papers/arxiv_2303_07092/TreeBoundaries.lean` — Subsections 6.1–6.2, Lemma 6.1, and
  Proposition 6.2: weakly spherically symmetric graphs, radial $p$-Laplacian and sphere-sum
  formulas, rooted tree structure and greatest common ancestors, monotone rays to Cauchy boundary
  points, and equivalence of empty Cauchy boundary, infinite ray length, and finite metric balls,
  plus the infimal ray-length formula for $d_w(x, \partial_{d_w} X)$.
- `Papers/arxiv_2303_07092/SphericallySymmetricTrees.lean` — Subsection 6.3 and Proposition 6.3:
  spherically symmetric trees with branching sequence $k$ (and canonical realization on
  `SimpleGraph.SphericallySymmetricVertex k`), radial edge sequence $\alpha$, $\partial_{d_w} X
  \neq \emptyset \iff \alpha \in \ell^1$, $H^{1,p} = H_0^{1,p}$ when $\alpha \notin \ell^1$, and
  closed-form boundary distance, ratio, $p$-gradient, and $p$-Laplacian formulas when
  $\alpha \in \ell^1$.
- `Papers/arxiv_2303_07092/TreeAsymptotics.lean` — Subsection 6.3 asymptotic comparability
  $f(n) \asymp g(n)$ (`IsAsympFrom`), power-series tail bounds, and radial `sphereSum` helpers.
- `Papers/arxiv_2303_07092/PolynomialGrowthExamples.lean` — Subsection 6.3 Example 6.4:
  polynomial growth regimes on spherically symmetric trees, Hardy inequality, $H_0^{1,p}(X, m)$
  characterizations, root-term counterexample, and concrete intended-domain witness.
- `Papers/arxiv_2303_07092/ExponentialGrowthExamples.lean` — Subsection 6.3 Example 6.5:
  exponential growth regimes on spherically symmetric trees, Hardy inequality, $H_0^{1,p}(X, m)$
  characterizations, and concrete binary-tree witness.
- `Papers/arxiv_2303_07092/AntiTrees.lean` — Closing Remark of Section 6: spherically symmetric
  anti-trees, incoming/outgoing degree formulas, at-most-one-point Cauchy boundary, boundary
  distance series, and concrete realizations including the classical anti-tree $|S_n| = n + 1$.
- `Papers/arxiv_2303_07092/` — Umbrella module exporting all modules of the formalization.
