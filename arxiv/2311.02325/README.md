# Lebesgue Property and $G$-Completeness in Generalized Quasi-Uniform Spaces (`arXiv:2311.02325`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sugata Adhya and A. Deb Ray, *Lebesgue Property and $G$-completeness in Generalized Quasi-uniform Spaces* (`arXiv:2311.02325`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical statement discrepancies encountered in the compiled LaTeX source (`main.tex`, `arXiv:2311.02325`) together with compiling counterexamples and amended formulations in `Papers/arxiv_2311_02325/`.

### 1. Metric weak $G$-completeness: convergence vs. cluster-point formulation (Section 2, Definition 2.13, lines 138–143)

- **Source statement**: Definition 2.13 (line 140) states that *"a metric space in which every $G$-Cauchy sequence converges is said to be weak $G$-complete"*, and the immediately following sentence (line 142) asserts that *"both Lebesgue property and weak $G$-completeness are strictly intermediate between compactness and completeness of metric spaces."*
- **Note**: Under the convergence wording of line 140, every metric space satisfying the condition is complete (`completeSpace_of_isMetricWeakGComplete` in `Papers/arxiv_2311_02325/Preliminaries.lean`), and compact metric spaces need not satisfy it. In particular, the compact unit interval $[0, 1] \subseteq \mathbb{R}$ admits the $G$-Cauchy sequence oscillating across $[0, 1]$ with step length $1/(2s_n + 1) \to 0$, which fails to converge. In Section 3 (Definition 3.5(v)–(vi), lines 193–195), the authors distinguish these two notions for generalized quasi-uniform spaces: convergence of every $G$-Cauchy sequence is called *$G$-completeness*, whereas existence of a *cluster point* for every $G$-Cauchy sequence is called *weak $G$-completeness*.
- **Counterexample and formalization**:
  - Counterexample: `not_isMetricWeakGComplete_unitInterval` in `Papers/arxiv_2311_02325/Preliminaries.lean` proves `¬ IsMetricWeakGComplete (Set.Icc (0 : ℝ) 1)`.
  - Repair: `IsMetricClusterWeakGComplete` requires every $G$-Cauchy sequence to have a cluster point (`MapClusterPt c Filter.atTop x`). Under this definition, every compact metric space satisfies the property (`isMetricClusterWeakGComplete_of_compactSpace` in `Preliminaries.lean`), and it agrees with `IsWeakGComplete (uniformity X).sets` (`isWeakGComplete_uniformity_iff_isMetricClusterWeakGComplete` in `LebesgueAndGCompleteness.lean`).

### 2. Upward directedness of net index preorders (Section 3, Definitions 3.1–3.3 and Theorem 3.7, lines 148–170, 202–206)

- **Source statement**: Definition 3.1 (lines 149–151) defines a net in $Z$ as a mapping from *"an ordered set $(D, \ge)$"* citing Kelley without explicitly restating upward directedness or nonemptiness of $(D, \ge)$. Line 169 states that *"if $(S_n)_{n \in D}$ is convergent to $c$, then $c$ is a cluster point of $(S_n)_{n \in D}$"*, and Theorem 3.7 (lines 204–206) states that *"a compact $g$-quasi uniform space is strongly Lebesgue"* via the claim (line 202) that *"every net in a compact $g$-quasi uniform space has a cluster point."*
- **Note**: Over an arbitrary (undirected) preorder $(D, \le)$, neither implication holds:
  1. On the two-point supratopological space `Fin 2` with $\mu = \{\emptyset, \{0\}, X\}$ and $D = \mathrm{Fin}\ 2$ ordered by equality, the identity net converges to $0$ (vacuously above $m = 0$) yet $0$ is not a cluster point above $n = 1$.
  2. On the compact two-point uniform space `Bool` indexed by $D = \mathrm{Bool} \times \mathbb{N}$ ordered fiberwise ($(b_1, k_1) \le (b_2, k_2) \iff b_1 = b_2 \wedge k_1 \le k_2$), the first projection $\mathrm{Prod.fst}$ is pseudo-Cauchy in every entourage (taking $(b, k)$ and $(b, k + 1)$) yet has no cluster point in `Bool`.
  3. Moreover, since finite intersections of $\mu(\mathcal{U})$-open sets need not be $\mu(\mathcal{U})$-open, the classical filter/ultrafilter proof of Folland cited at line 202 does not apply directly; `IsCompact.exists_isNetClusterPt` establishes the existence of cluster points for directed nets directly from finite open subcovers.
- **Counterexample and formalization**:
  - Counterexamples: `not_isGenNetClusterPt_of_isGenNetConvergent_undirected` and `exists_isCompact_and_undirected_pseudoCauchy_no_clusterPt` in `Papers/arxiv_2311_02325/LebesgueAndGCompleteness.lean`.
  - Repair: Requiring `[Nonempty D]` and `[IsDirectedOrder D]` in `IsGenNetConvergent.isGenNetClusterPt`, `IsNetConvergent.isNetClusterPt`, `IsComplete`, `IsLebesgue`, `IsStronglyLebesgue`, `IsCompact.exists_isNetClusterPt`, and `IsCompact.isStronglyLebesgue` restores all statements cleanly.

## Source & Attribution

- **Title**: *Lebesgue Property and $G$-completeness in Generalized Quasi-uniform Spaces*
- **Author(s)**: Sugata Adhya, A. Deb Ray
- **Copyright**: Copyright © 2023 Sugata Adhya, A. Deb Ray (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.02325 (`arXiv:2311.02325v1`); arXiv math.GN (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all definitions, lemmas, theorems, examples, and remarks in Sections 2, 3, and 4 of `main.tex` (`arXiv:2311.02325`), built on top of `PaperLib.Topology.UniformSpace.QuasiUniformity` and `Mathlib` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Preliminaries (Section 2)**: Császár's generalized topologies and supratopologies, generalized neighborhoods and generalized continuity, the Wu–Zhu generalized product topology and its universal minimality property, Deb Ray and Bhowmik's generalized quasi-uniformities ($g$-quasi uniformities) and base generation criterion, $g$-quasi uniform continuity, the induced supratopology $\mu(\mathcal{U})$ and compatible uniformization $\mathcal{U}_\mu$, the product $g$-quasi uniformity and compatibility with the generalized product topology, and the classical metric Lebesgue (Atsuji) and $G$-Cauchy preliminaries (including the Kundu–Jain / Toader characterization via clustering of distinct-term pseudo-Cauchy sequences).
- **Lebesgue Properties and (Weak) $G$-Completeness (Section 3)**: net convergence and cluster points in generalized topological and generalized quasi-uniform spaces, Cauchy nets, pseudo-Cauchy nets, and $G$-Cauchy sequences, completeness, Lebesgue, strongly Lebesgue, sequentially Lebesgue, $G$-complete, and weak $G$-complete spaces, open-cover compactness and the theorem that every compact $g$-quasi uniform space is strongly Lebesgue, the discrete-integer separation between (sequential) Lebesgue and strong Lebesgue spaces, and the countable-base diagonalization theorem showing that every sequentially Lebesgue $g$-quasi uniform space with a countable base is weak $G$-complete.
- **Product Spaces (Section 4)**: coordinatewise characterizations of Cauchy nets, pseudo-Cauchy nets, and $G$-Cauchy sequences in arbitrary products, equivalence of completeness, strong Lebesgue property, $G$-completeness, and weak $G$-completeness of a product with those of its nonempty factor spaces, inheritance of Lebesgue and sequentially Lebesgue properties by nonempty factor spaces, the countable-product counterexample on $\prod_{k \in \mathbb{N}} (\mathbb{N} \cup \{1/(k+1)\})$ showing that neither Lebesgue nor sequentially Lebesgue is preserved by countable products, and the resulting separation showing that a weak $G$-complete $g$-quasi uniform space need not be sequentially Lebesgue or Lebesgue.

Standing domain assumptions from the paper—such as upward directedness and nonemptiness of net index sets and nonemptiness of factor spaces $X_i$ in product-to-factor inheritance theorems—are stated explicitly via `[Nonempty D]`, `[IsDirectedOrder D]`, and `[∀ i, Nonempty (X i)]`. Two statement-level discrepancies in the source text are documented with compiling counterexamples and amended theorems in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2311_02325/`: public umbrella importing all three modules below.
- `Papers/arxiv_2311_02325/Preliminaries.lean`: Section 2 definitions, bridges to `UniformSpace` and `MetricSpace`, Pervin-type uniformization, product $g$-quasi uniformity, and metric Lebesgue / $G$-Cauchy results.
- `Papers/arxiv_2311_02325/LebesgueAndGCompleteness.lean`: Section 3 net notions, Lebesgue and (weak) $G$-completeness hierarchy, compactness theorem, discrete-integer counterexample, and countable-base theorem.
- `Papers/arxiv_2311_02325/ProductSpaces.lean`: Section 4 product lemmas and theorems, Example 4.8 counterexample, Remark 4.11 separation, and joint non-vacuity checks.
