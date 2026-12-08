# Extractors for Polynomial Sources over $\mathbb{F}_2$ (`arXiv:2309.11019`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of **Eshan Chattopadhyay, Jesse Goodman, and Mohit Gurumukhani**,
*Extractors for Polynomial Sources over $\mathbb{F}_2$* (`arXiv:2309.11019`), including:
- the input-reduction theorem for arbitrary-input-length binary polynomial sources (Theorem 4.1),
- existential extractors via random functions and $t$-wise independent hash families (Lemma 4.6,
  Lemma 4.8, Corollary 4.9),
- executable $t$-wise independent polynomial hashing over $\mathbb{F}_{2^w}$ (Lemma 4.12),
  executable two-level streaming Algorithm 1, general explicit construction (Lemma 4.13), and
  unconditional MultiTape Turing machine `ComputableInPolyTime` explicit extractors
  (Theorems 4.10 and 1),
- impossibility results for affine extractors, sumset dispersers, and sumset extractors against
  low-degree polynomial NOBF sources (Sections 5.1–5.4, including Znám's 1963 bipartite
  Zarankiewicz bound).

## Source & Attribution

- **Title**: *Extractors for Polynomial Sources over $\mathbb{F}_2$*
- **Author(s)**: Eshan Chattopadhyay, Jesse Goodman, Mohit Gurumukhani
- **Copyright**: Copyright © 2023 Eshan Chattopadhyay, Jesse Goodman, Mohit Gurumukhani (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.11019 (`arXiv:2309.11019v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

- **Lemma 5.4 (`lem:multilinear-polynomial-weight-degree`, `sections/impossibility.tex:38-41`,
  `arXiv:2309.11019`)**: The source text states that for any polynomial
  $p \in \mathbb{F}_{2^t}[x]$ of degree $d$ with binary Hamming weight $w$, the coordinate map
  $\varphi \circ p \circ \varphi^{-1} : \mathbb{F}_2^t \to \mathbb{F}_2^t$ has multilinear degree
  at most $w$ over $\mathbb{F}_2$. This statement holds when the binary Hamming weight bound $w$
  applies to *every* monomial exponent appearing in $p$ (as in Kopparty's thesis Lemma 2.3.1, and
  in particular for every single monomial $c \cdot x^d$ such as $p(x) = x^3$ used in Claim 5.5),
  but does not hold when only the leading degree $d$ has weight $w$. Specifically, over
  $\mathbb{F}_4$ ($t = 2$), the polynomial $p(x) = x^4 + x^3$ has degree $4$ (binary Hamming
  weight $1$), yet its coordinate representation has degree $2 > 1$ because $x^3$ has binary
  weight $2$.
  - **Compiling counterexample (standard Lean axioms):**
    `Papers.arxiv_2309_11019.lem_multilinear_polynomial_weight_degree_counterexample`
    (`Papers/arxiv_2309_11019/SidonBounds.lean`).
  - **Repaired theorem and monomial specialization:**
    `Papers.arxiv_2309_11019.lem_multilinear_polynomial_weight_degree` (requiring
    `∀ e ∈ p.support, binaryHammingWeight e ≤ w`) and
    `Papers.arxiv_2309_11019.lem_multilinear_monomial_weight_degree` (`p = X ^ d`), which
    supports Claim 5.5 (`claim_2_poly_sidon_set`) and all downstream results in Section 5 without
    change.

## Module Layout

| Module | Contents |
|---|---|
| `Papers/arxiv_2309_11019/` | Public re-export umbrella for `Papers.arxiv_2309_11019` |
| `Papers/arxiv_2309_11019/Defs.lean` | Source classes, Sidon sets, Claim 1, Section 3 facts/lemmas, Claims 4.4 & 4.11, polynomial counting |
| `Papers/arxiv_2309_11019/InputReduction.lean` | Lemma 4.2 (affine white-box PRG), Claim 4.3 (entropy smoothing), Lemma 4.5 (affine white-box PEG), Theorem 4.1 |
| `Papers/arxiv_2309_11019/ExistentialExtractors.lean` | Proposition 3.9, Lemma 4.6, Lemma 4.8 (`t`-wise independent extractor), Corollary 4.9 |
| `Papers/arxiv_2309_11019/KWiseHashEval.lean` | Executable finite-field polynomial hashing and Lemma 4.12 |
| `Papers/arxiv_2309_11019/Algorithm1.lean` | Executable Algorithm 1 two-level streaming search, soundness, completeness, and `ComputableInO` certificate |
| `Papers/arxiv_2309_11019/Lemma412.lean` | Lemma 4.13 general explicit extractor constructor, runtime bound, and polynomial-time evaluator |
| `Papers/arxiv_2309_11019/ExplicitExtractor.lean` | Theorem 4.10 (`ComputableInPolyTime`), Theorem 1, and Theorem 2.5 (Overview explicit 1-bit extractor) |
| `Papers/arxiv_2309_11019/SidonBounds.lean` | Section 5.1: Fact 5.3, Lemma 5.4 (repaired + counterexample), Claims 5.5–5.6, Corollary 5.7 |
| `Papers/arxiv_2309_11019/AffineLowerBound.lean` | Section 5.2: Claims 5.9–5.10 and Theorem 5.8 (affine lower bound for degree-`d` NOBF sources) |
| `Papers/arxiv_2309_11019/SumsetDisperserLowerBound.lean` | Section 5.3: Claims 5.14, 5.13, 5.12, and Theorem 5.11 (sumset disperser lower bound) |
| `Papers/arxiv_2309_11019/SumsetExtractorLowerBound.lean` | Section 5.4: Lemma 5.19 (Znám 1963), Corollary 5.20, Lemmas 5.17–5.18, Theorem 5.16 |
| `Papers/arxiv_2309_11019/Witnesses.lean` | Unconditional non-degenerate joint-hypothesis non-vacuity witnesses (`n ≥ 4`) |

## Paper-to-Lean Correspondence

| Paper Reference | TeX Source | Lean Declaration (`Papers.arxiv_2309_11019.*`) |
|---|---|---|
| Claim 1 | `sections/introduction.tex:78` | `claim_poly_nobf_is_poly_and_variety_source`, `claim_binary_poly_nobf_is_poly_and_variety_source` |
| Theorem 1 | `sections/introduction.tex:126` | `thm_k_wise_independence_poly_time_extractor_informal` |
| Lemma 1 (informal Thm 4.1) | `sections/introduction.tex:137` | `lem_new_input_reduction_lemma` |
| Theorem 2 (informal Thm 5.16) | `sections/introduction.tex:152` | `thm_quadratic_nobf_sumset_extractor_lower_bound` |
| Theorem 2.5 (Overview weaker explicit extractor) | `sections/introduction.tex:265` | `thm_weaker_explicit_extractor` |
| Fact 3.1 (Data-processing) | `sections/prelims.tex:20` | `fact_data_processing_inequality` |
| Lemma 3.2 (Min-entropy chain rule) | `sections/prelims.tex:75` | `lem_min_entropy_chain_rule` |
| Theorem 3.5 (Leftover Hash Lemma) | `sections/prelims.tex:212` | `lem_leftover_hash_lemma` |
| Corollary 3.6 | `sections/prelims.tex:215` | `cor_nice_corollary_leftover_hash_lemma` |
| Fact 3.8 (Convex combination) | `sections/prelims.tex:258` | `fact_convex_combination` |
| Proposition 3.9 | `sections/prelims.tex:265` | `prop_random_function_good_extractor` |
| Theorem 4.1 (Input reduction) | `sections/constructions.tex:13` | `lem_new_input_reduction_lemma` |
| Lemma 4.2 (Affine white-box PRG) | `sections/constructions.tex:29` | `lem_new_version_affine_PRG` |
| Claim 4.3 (Entropy smoothing) | `sections/constructions.tex:56` | `cl_entropy_smoothing` |
| Claim 4.4 (Entropy data-processing) | `sections/constructions.tex:112` | `cl_data_processing_entropy` |
| Lemma 4.5 (Affine white-box PEG) | `sections/constructions.tex:126` | `lem_new_version_affine_PEG` |
| Lemma 4.6 (Existential extractor) | `sections/constructions.tex:185` | `lem_image_extractor_exists` |
| Lemma 4.8 (`t`-wise indep. extractor) | `sections/constructions.tex:212` | `lem_t_wise_independent_general_family_extractor` |
| Corollary 4.9 | `sections/constructions.tex:218` | `lem_t_wise_independent_image_extractor_exists` |
| Theorem 4.10 (Explicit poly-time ext.) | `sections/constructions.tex:239` | `thm_k_wise_independence_poly_time_extractor` |
| Claim 4.11 (Projection min-entropy) | `sections/constructions.tex:255` | `prop_project_source_min_entropy`, `minEntropy_prefix_ge` |
| Lemma 4.12 (`t`-wise enumeration) | `sections/constructions.tex:316` | `lem_k_wise_independence_enumeration` |
| Algorithm 1 | `sections/constructions.tex:325` | `algo1Search`, `algo1Search_sound`, `algo1Search_complete`, `computableInO_algo1Search` |
| Lemma 4.13 (Constructive extractor) | `sections/constructions.tex:356` | `lem_t_wise_independent_extractor_constructive_general` |
| Fact 5.3 | `sections/impossibility.tex:31` | `fact_vector_rep_additive_bijection` |
| Lemma 5.4 (repaired + counterexample) | `sections/impossibility.tex:38` | `lem_multilinear_polynomial_weight_degree`, `lem_multilinear_polynomial_weight_degree_counterexample` |
| Claim 5.5 | `sections/impossibility.tex:45` | `claim_2_poly_sidon_set` |
| Claim 5.6 | `sections/impossibility.tex:61` | `claim_sidon_no_sumset` |
| Corollary 5.7 | `sections/impossibility.tex:73` | `cor_2_poly_nobf_no_small_sumset` |
| Theorem 5.8 (Affine lower bound) | `sections/impossibility.tex:85` | `thm_nobf_affine_lower_bound` |
| Claim 5.9 | `sections/impossibility.tex:96` | `prop_polynomials_restricted_non_linear` |
| Claim 5.10 | `sections/impossibility.tex:118` | `prop_nobf_affine_lower_bound_general` |
| Theorem 5.11 (Sumset disperser LB) | `sections/impossibility.tex:154` | `thm_quadratic_nobf_sumset_disperser_lower_bound` |
| Claim 5.12 | `sections/impossibility.tex:162` | `prop_quadratic_nobf_no_sumset_general` |
| Claim 5.13 | `sections/impossibility.tex:175` | `prop_random_poly_map_no_affine_sumset` |
| Claim 5.14 | `sections/impossibility.tex:180` | `prop_poly_map_sumset_is_affine` |
| Theorem 5.16 (Sumset extractor LB) | `sections/impossibility.tex:332` | `thm_quadratic_nobf_sumset_extractor_lower_bound` |
| Lemma 5.17 | `sections/impossibility.tex:342` | `lem_worst_case_average_case_sumset` |
| Lemma 5.18 | `sections/impossibility.tex:349` | `lem_convex_comb_far` |
| Lemma 5.19 (Znám 1963) | `sections/impossibility.tex:367` | `lem_znam_bipartite_bound` |
| Corollary 5.20 | `sections/impossibility.tex:373` | `lem_bipartite_ramsey_bound` |
