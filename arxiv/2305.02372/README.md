# Quantization for a Set of Discrete Distributions on the Set of Natural Numbers

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the results in:

- **Paper**: *Quantization for a set of discrete distributions on the set of natural numbers*
- **Authors**: Juan Gomez, Haily Martinez, Mrinal K. Roychowdhury, Alexis Salazar, Daniel J. Vallez
- **Preprint**: `arXiv:2305.02372v1` (<https://arxiv.org/abs/2305.02372>)

## Source & Attribution

- **Title**: *Quantization for a set of discrete distributions on the set of natural numbers*
- **Author(s)**: Juan Gomez, Haily Martinez, Mrinal K. Roychowdhury, Alexis Salazar, Daniel J. Vallez
- **Copyright**: Copyright © 2023 Juan Gomez, Haily Martinez, Mrinal K. Roychowdhury, Alexis Salazar, Daniel J. Vallez (retained under CC BY 4.0).
- **Source**: <https://arxiv.org/abs/2305.02372> (`arXiv:2305.02372`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (<https://creativecommons.org/licenses/by/4.0/>, legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `Papers.arxiv_2305_02372.DyadicPrefixPermConjecture` (Conjecture 1.5) is formalized as a `Prop` definition and passed as an explicit hypothesis `(hconj : DyadicPrefixPermConjecture)` in `Papers.arxiv_2305_02372.quantizationDimension_eq_zero_of_conjecture`. For the two concrete distributions in Sections 3–4, the `n ≥ k + 2` classifications (`Papers.arxiv_2305_02372.prop_distOne_all_n_ge_five` and `Papers.arxiv_2305_02372.prop_distTwo_all_n_ge_six`) are proved unconditionally via `Papers.arxiv_2305_02372.prop_distOne_prefix_fixed` and `Papers.arxiv_2305_02372.prop_distTwo_prefix_fixed`.

## Scope

All definitions, propositions, examples, and theorems in `Papers/arxiv_2305_02372/` are formalized and proved with zero `sorry`s:

- **Unconditional results**: Centroidal Voronoi Tessellation properties of optimal `n`-means (`prop_voronoi_cvt`), the main dyadic-tail classification theorem (`main_theorem` and `main_theorem_candidates`), the `k = 4, n = 6` illustrative example (`example_k4_n6`), the verification of Conjecture 1.5 and complete optimal `n`-means and quantization error classifications for all `n ≥ 2` for both explicit distributions (`FirstDistribution`, `FirstDistributionOptimal`, `SecondDistribution`, and `SecondDistributionOptimal`), and the non-permutation counterexample for `n = 5` (`prop_observation_five_means` and `remark_prop51_counterexample_nonperm`).
- **Conditional quantization dimension**: Proposition 3.3.3 (`quantizationDimension_eq_zero_of_conjecture`) proves `D(P) = 0` under `(hconj : DyadicPrefixPermConjecture)`.

## Module Map

- [`Papers/arxiv_2305_02372/`](Papers/arxiv_2305_02372/): Top-level umbrella importing all paper modules.
- [`Papers/arxiv_2305_02372/Defs.lean`](Papers/arxiv_2305_02372/Defs.lean): Centroidal Voronoi properties (`prop_voronoi_cvt`), dyadic prefix-permutation probability mass functions (`IsDyadicPrefixPermPMF`, `dyadicPermPMF`), Conjecture 1.5 (`DyadicPrefixPermConjecture`), and ordered cutpoint bridge lemmas.
- [`Papers/arxiv_2305_02372/DyadicTailClassification.lean`](Papers/arxiv_2305_02372/DyadicTailClassification.lean): General dyadic-tail optimal `n`-means classification (`tail_dyadic_optimal_classification`, `isOptimalNMeans_dyadicTailCandidates`).
- [`Papers/arxiv_2305_02372/FirstDistribution.lean`](Papers/arxiv_2305_02372/FirstDistribution.lean): Verification of Conjecture 1.5 (`prop_distOne_prefix_fixed`, `prop_distOne_prefix_subset`, `remark_distOne_verifies_conjecture`) for `(p₁, p₂) = (1/4, 1/2)`.
- [`Papers/arxiv_2305_02372/FirstDistributionOptimal.lean`](Papers/arxiv_2305_02372/FirstDistributionOptimal.lean): Exact optimal `n`-means and quantization errors for `n = 2, 3, 4` and all `n ≥ 5` for `(p₁, p₂) = (1/4, 1/2)`.
- [`Papers/arxiv_2305_02372/SecondDistribution.lean`](Papers/arxiv_2305_02372/SecondDistribution.lean): Verification of Conjecture 1.5 (`prop_distTwo_prefix_fixed`, `prop_distTwo_prefix_subset`, `remark_distTwo_verifies_conjecture`) for `(p₁, p₂, p₃) = (1/8, 1/4, 1/2)`.
- [`Papers/arxiv_2305_02372/SecondDistributionEval.lean`](Papers/arxiv_2305_02372/SecondDistributionEval.lean): Exact conditional means and squared-error evaluations for `distTwoPMF`.
- [`Papers/arxiv_2305_02372/SecondDistributionOptimal.lean`](Papers/arxiv_2305_02372/SecondDistributionOptimal.lean): Exact optimal `n`-means and quantization errors for `n = 2, 3, 4, 5` and all `n ≥ 6` for `(p₁, p₂, p₃) = (1/8, 1/4, 1/2)`.
- [`Papers/arxiv_2305_02372/MainTheorem.lean`](Papers/arxiv_2305_02372/MainTheorem.lean): Theorem 1.3 (`main_theorem`, `main_theorem_candidates`), the `k = 4, n = 6` example (`example_k4_n6`), and Proposition 3.3.3 on zero quantization dimension under Conjecture 1.5 (`quantizationDimension_eq_zero_of_conjecture`).
- [`Papers/arxiv_2305_02372/ObservationCounterexample.lean`](Papers/arxiv_2305_02372/ObservationCounterexample.lean): Section 5 Proposition 5.1 and non-permutation counterexample (`observationPMF`, `prop_observation_five_means`, `remark_prop51_counterexample_nonperm`).
