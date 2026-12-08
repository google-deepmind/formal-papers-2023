# The Topology of Negatively Associated Distributions (`arXiv:2304.09737v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jonathan Root and Mark Kon, *The Topology of Negatively Associated Distributions* (`arXiv:2304.09737v1`, *Probab. Math. Statist.* Vol. 44, 2024, pp. 157–178).

## Formalization Notes

Source: Jonathan Root and Mark Kon, *The Topology of Negatively Associated Distributions*, `arXiv:2304.09737v1` (*Probab. Math. Statist.* Vol. 44, 2024, pp. 157–178).

1. **Support witness in Lemma 1 (Section 2.1)**:
   - *Source statement*: The proof states that *any* probability distribution supported on $I_{n,1} = \{x \in \{0, 1\}^n : \sum_{i=1}^n x_i = 1\}$ has strictly negative covariance for all non-decreasing functions $f(x_I), g(x_J)$ of total variation $1$ on disjoint index sets $I, J$.
   - *Discrepancy & counterexample*: When $n \ge 3$, a distribution supported solely on $I_{n,1}$ assigns zero probability to having two coordinates equal to $1$ simultaneously. For $I = \{0, 1\}$, $J = \{2\}$, $f(x_0, x_1) = x_0 x_1$, and $g(x_2) = x_2$, both $f$ and $g$ are non-decreasing with cube-range variation $1$, yet $\mathrm{Cov}_\mu(f(x_I), g(x_J)) = 0$ for every $\mu$ supported on $I_{n,1}$ (`Papers.arxiv_2304_09737.counterexample_hammingOne_not_strictlyNA_cov` in `Papers/arxiv_2304_09737/Counterexamples.lean`).
   - *Formalization resolution*: We construct the full-support law `strictlyNAMeasureBool n` assigning weight proportional to $(2 \cdot 4^n)^{-\binom{w(x)}{2}}$ to every $x \in \{0, 1\}^n$, which establishes the uniform negative covariance gap simultaneously for cube-range variation (`exists_strictlyNegAssociated_bool_uniform`, `exists_strictlyNegAssociated_real_uniform`) and for $\mu$-essential variation (`exists_strictlyNegAssociated_real_uniform_essSup`).

2. **Dimension hypothesis `2 ≤ n` in Propositions 1, 3, and 4 (Section 2.1)**:
   - *Source statement*: Propositions 1, 3, and 4 state that $\mathcal{M}_{NA}(G)$, $\mathcal{M}_{NC}(\mathbb{R}^n)$, and $\mathcal{M}_{NA}(\mathbb{R}^n)$ have empty weak and total variation interiors on $\mathbb{R}^n$ without explicitly specifying $n \ge 2$.
   - *Discrepancy & counterexample*: For $n \le 1$, there do not exist two nonempty disjoint coordinate subsets (nor distinct indices $i \ne j$), so $\mathcal{M}_{NA}(\mathbb{R}^n) = \mathcal{M}(\mathbb{R}^n)$ is the whole space and has nonempty weak and total variation interiors (`Papers.arxiv_2304_09737.counterexample_dim_one_nonempty_interiors` in `Papers/arxiv_2304_09737/Counterexamples.lean`).
   - *Formalization resolution*: Propositions 1, 3, and 4 are formalized with the sharp hypothesis `2 ≤ n`, alongside the exact characterizations `negAssociatedSetReal_eq_univ_of_le_one` and `negCorrelatedSetReal_eq_integrable_of_le_one` for `n ≤ 1`.

3. **Non-degeneracy hypothesis on compact $X \subset \mathbb{R}^n$ in Proposition 2, Proposition 5, and Corollary 1 (Section 2.1)**:
   - *Source statement*: Proposition 2, Proposition 5, and Corollary 1 state that for any compact subset $X \subset \mathbb{R}^n$, $\mathcal{M}_{NC}(X)$ and $\mathcal{M}_{NA}(X)$ have nonempty weak and total variation interiors.
   - *Discrepancy & counterexample*: A nonempty compact subset $X \subset \mathbb{R}^n$ need not support any strictly negatively correlated or strictly negatively associated distribution. On the compact two-point diagonal $X = \{(0, 0), (1, 1)\} \subset \mathbb{R}^2$, every probability measure satisfies $\mathrm{Cov}_\mu(x_0, x_1) = p(1 - p) \ge 0$, so both $\mathcal{M}_{NC}(X)$ and $\mathcal{M}_{NA}(X)$ consist solely of the two point masses and have empty weak and total variation interiors (`Papers.arxiv_2304_09737.exists_isCompact_nonempty_empty_interiors` in `Papers/arxiv_2304_09737/Interior.lean` and `counterexample_compact_twoPointDiagonal_empty_interiors` in `Papers/arxiv_2304_09737/Counterexamples.lean`).
   - *Formalization resolution*: Proposition 2 is formalized assuming `(strictlyNegCorrelatedSet X).Nonempty` (satisfied whenever $X$ contains the corners of a non-degenerate box or has nonempty interior), and Proposition 5 and Corollary 1 are formalized for bounding-box cornered subsets (`IsBoundingBoxCornered X`), which include all nonempty closed boxes $[a, b]$, Cartesian products of nonempty compact sets, and Boolean cubes.

4. **Off-diagonal index condition `i ≠ j` in Eq. (11) (Section 2.2)**:
   - *Source statement*: Eq. (11) writes $\mu^{(i,j)}(1, 1) \le \mu^{(i)}(1)\mu^{(j)}(1)$ for all $1 \le i, j \le n$.
   - *Discrepancy & counterexample*: For $i = j$, $\mu^{(i,i)}(1, 1) = \mu^{(i)}(1)$, so $\mu^{(i)}(1) \le (\mu^{(i)}(1))^2$ fails whenever $0 < \mu^{(i)}(1) < 1$ (e.g., the uniform distribution on $\{0, 1\}^1$, formalized in `Papers.arxiv_2304_09737.counterexample_ncBoolean_diag_eq_self` in `Papers/arxiv_2304_09737/Counterexamples.lean`).
   - *Formalization resolution*: `mem_negCorrelatedSetBool_iff_marginal` enforces `i ≠ j`, matching Eq. (1).

5. **Off-diagonal index condition `i ≠ j` and non-constancy in Theorem 1 (Section 2.2)**:
   - *Source statement*: The first boundary inclusion of Theorem 1 writes $\partial\mathcal{M}_{NC} \subset \{ \mu \in \mathcal{M}_{NC} : \mu^{(i,j)}(1, 1) = \mu^{(i)}(1)\mu^{(j)}(1) \text{ for some } i, j \}$ without explicitly specifying $i \ne j$.
   - *Clarification*: Without $i \ne j$, a diagonal equality $\mu^{(i,i)}(1, 1) = (\mu^{(i)}(1))^2$ corresponds to $\mu^{(i)}(1) \in \{0, 1\}$ rather than the off-diagonal pairwise correlation condition of Eq. (1).
   - *Formalization resolution*: `frontier_negCorrelatedSetBool_subset` enforces `i ≠ j` in the first boundary inclusion (consistent with Eq. (1)), and `frontier_negAssociatedSetBool_subset` formalizes non-constancy in the second boundary inclusion as global non-constancy (`¬ ∃ c, ∀ y, f y = c`).

6. **Dimension hypothesis `2 ≤ n` in Theorem 2 and Corollaries 2–4 (Section 2.3)**:
   - *Source statement*: Theorem 2 and Corollaries 2, 3, and 4 state that $\mathcal{M}_{NA}(\mathbb{R}^n)$, $\mathcal{M}_{NC}(\mathbb{R}^n)$, $\mathcal{M}_{NC}(I_n)$, and $\mathcal{M}_{NA}(I_n)$ are not convex without explicitly specifying $n \ge 2$.
   - *Discrepancy & counterexample*: For $n \le 1$, $\mathcal{M}_{NA}(\mathbb{R}^n) = \mathcal{M}(\mathbb{R}^n)$, $\mathcal{M}_{NA}(I_n) = \mathcal{M}(I_n)$, and $\mathcal{M}_{NC}(I_n) = \mathcal{M}(I_n)$ are all equal to the full simplex of probability measures and are therefore convex (`Papers.arxiv_2304_09737.counterexample_dim_one_convex` in `Papers/arxiv_2304_09737/Counterexamples.lean`).
   - *Formalization resolution*: Non-convexity in Theorem 2 and Corollaries 2–4 is formalized with the sharp hypothesis `2 ≤ n`, while the convexity of fixed-mean and fixed-marginal slices holds for all `n : ℕ`.

## Source & Attribution

- **Title**: *The Topology of Negatively Associated Distributions*
- **Author(s)**: Jonathan Root, Mark Kon
- **Copyright**: Copyright © 2023 Jonathan Root, Mark Kon (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.09737v1 (`arXiv:2304.09737v1`); Probab. Math. Statist. Vol. 44, 2024, pp. 157-178
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every numbered lemma, proposition, theorem, and corollary in `arXiv:2304.09737v1` (Lemma 1, Propositions 1–5, Corollary 1, Theorem 1, Theorem 2, Corollary 2, Lemma 2, Corollary 3, Lemma 3, Corollary 4, and Theorem 3) is formalized under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero `sorry`s.
- All paper-specific declarations live inside `namespace Papers.arxiv_2304_09737`, built on `Mathlib`'s `ProbabilityMeasure`, `tvDist`, and `covariance`, `PaperLib.Probability.Independence.NegativeAssociation`, and `PaperLib.MeasureTheory.Measure.TotalVariationTopology`.
- Where statements in `arXiv:2304.09737v1` omit standing dimension (`2 ≤ n`), off-diagonal index (`i ≠ j`), or non-degeneracy hypotheses on compact subsets `X ⊆ ℝ^n`, the formalized theorems include the exact sharp hypotheses and `## Formalization Notes` (with `Papers/arxiv_2304_09737/Counterexamples.lean`) documents the boundary cases.

## Module Overview

- [`Papers/arxiv_2304_09737/`](Papers/arxiv_2304_09737/): Top-level module re-exporting all six formalization leaves.
- [`Papers/arxiv_2304_09737/Basic.lean`](Papers/arxiv_2304_09737/Basic.lean): Definitions of negative correlation (`IsNegCorrelated`), strict negative correlation (`IsStrictlyNegCorrelated`), and strict negative association (`IsStrictlyNegAssociated`); distribution subsets on `ℝ^n`, `X ⊆ ℝ^n`, and `{0, 1}^n`; the upper-set layer-cake decomposition on finite Boolean cubes (`monotone_eq_const_add_sum_upperSet_indicator`); the full-support strictly negatively associated distribution `strictlyNAMeasureBool` (Lemma 1); and uniform strict negative association pushforwards on bounding-box cornered subsets (`exists_uniform_negAssociated_on_boundingBoxCornered`).
- [`Papers/arxiv_2304_09737/Interior.lean`](Papers/arxiv_2304_09737/Interior.lean): Section 2.1 interior results: empty weak interior of `M_{NA}(G)` and `M_{NA}(ℝ^n)` for `2 ≤ n` (Proposition 1), nonempty weak interior of `M_{NC}(X)` on compact subsets admitting a strictly negatively correlated distribution (Proposition 2), empty total variation and weak interiors of `M_{NC}(ℝ^n)` and `M_{NA}(ℝ^n)` for `2 ≤ n` (Propositions 3 and 4), nonempty total variation interiors of `M_{NA}(X)` and `M_{NC}(X)` on compact bounding-box cornered subsets (Proposition 5 and Corollary 1), and a compact two-point diagonal sharpness witness (`exists_isCompact_nonempty_empty_interiors`).
- [`Papers/arxiv_2304_09737/BooleanCube.lean`](Papers/arxiv_2304_09737/BooleanCube.lean): Section 2.2 Boolean cube analysis: one-, two-, and block-dimensional marginals (`marginalOneBool`, `marginalTwoBool`, `marginalBool`), multivariate quadratic polynomial representations (`ncPolyBool`, `naPolyBool`), finite upper-set test characterization of strict negative association (`exists_finset_test_strictNA_bool`), closedness/openness, and frontier inclusions and nonempty interiors in both topologies (Theorem 1).
- [`Papers/arxiv_2304_09737/Convexity.lean`](Papers/arxiv_2304_09737/Convexity.lean): Sections 2.3.1–2.3.4 convexity results: quadratic mixture covariance criterion (`covariance_convexComb_nonpos_iff`), translation invariance on `ℝ^n`, non-convexity of `M_{NA}(ℝ^n)` and `M_{NC}(ℝ^n)` for `2 ≤ n`, convexity of fixed-mean slices of `M_{NC}(ℝ^n)` (Theorem 2 and Corollary 2), prescribed one-dimensional marginals on `{0, 1}^n` (Lemmas 2 and 3), non-convexity of `M_{NC}(I_n)` and `M_{NA}(I_n)` for `2 ≤ n`, and convexity of fixed-marginal slices of `M_{NC}(I_n)` (Corollaries 3 and 4).
- [`Papers/arxiv_2304_09737/Connectedness.lean`](Papers/arxiv_2304_09737/Connectedness.lean): Section 2.3.5 weak path-connectedness of `M_{NC}(ℝ^n)`, `M_{NA}(ℝ^n)`, `M_{NC}(I_n)`, and `M_{NA}(I_n)` via radial dilation on `ℝ^n` and independent Bernoulli thinning on `{0, 1}^n` (Theorem 3, `theorem_weak_pathConnected`).
- [`Papers/arxiv_2304_09737/Counterexamples.lean`](Papers/arxiv_2304_09737/Counterexamples.lean): Compiling counterexamples illustrating each boundary condition recorded in `## Formalization Notes`.
- `## Formalization Notes`: Formalization notes on statement discrepancies in `arXiv:2304.09737v1`.
