# Lifting Theorems Meet Information Complexity: Known and New Lower Bounds of Set-disjointness (`arXiv:2309.13517`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Guangxu Yang and Jiapeng Zhang, *Lifting Theorems Meet Information Complexity: Known and New Lower Bounds of Set-disjointness* (`arXiv:2309.13517`). All definitions, intermediate lemmas, and headline theorems are proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Lifting Theorems Meet Information Complexity: Known and New Lower Bounds of Set-disjointness*
- **Author(s)**: Guangxu Yang, Jiapeng Zhang
- **Copyright**: Copyright © 2023 Guangxu Yang, Jiapeng Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.13517 (`arXiv:2309.13517v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live in `namespace Papers.arxiv_2309_13517` under `Papers/arxiv_2309_13517/`. Upstream `Mathlib`, `Cslib` (`Cslib.Probability.PMF`, `Cslib.RandomizedCost`), and `CslibFrontier` (`CslibFrontier.Computability.Communication.{Protocol,Rectangle,Randomized,Information}`, `CslibFrontier.Probability.{Entropy,MutualInformation,Conditioning,Hellinger,Divergence,Product,Minimax}`) carriers are reused directly.

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2309_13517/Defs.lean` | Multi-party Number-in-Hand (NIH) deterministic and public-coin protocols (`NIHProtocol`, `NIHPublicCoin`), Yao averaging and majority amplification via `Cslib.RandomizedCost`, and problem definitions for `k-UDISJ`, `s-UDISJ`, and `s-UEQUAL` (including the deterministic reduction `sUEQUAL_ecomplexity_le_sUDISJ`). |
| `Papers/arxiv_2309_13517/Preliminary.lean` | Entropy and mutual-information identities (Fact `fact: entropy`), counterexample to the swapped printed chain rule (`chain_rule_printed_counterexample`), Appendix A ratio convexity (`weighted_ratio_le_sum_ratio`), and `hellingerSq / 2 ≤ jensenShannon` (`half_hellingerSq_le_jensenShannon`). |
| `Papers/arxiv_2309_13517/KPartyDet.lean` | Section 3 (`kdeter.tex`) and Theorem 1.1 (`thm: kdisk_dcc`): combinatorial `k`-rectangles, density, projection, Fact `fact: k_u_m`, Lemma `lemma: k_u_p`, and the `Ω(n / k)` deterministic NIH lower bound (`large_rect_intersects_yes`, `kUDISJ_det_ecomplexity_lower_bound`). |
| `Papers/arxiv_2309_13517/MultiPartyHellinger.lean` | Direct structural-induction proof of the multi-party `AND_k` Hellinger / Jensen–Shannon lower bound (`sq_hellingerSq_div_eighty_le_sum_jensenShannon`) without external axioms. |
| `Papers/arxiv_2309_13517/KPartyRandDist.lean` | First half of Section 4 (`randomize.tex`) and Appendix A (`appendix.tex`): hard distributions `distQ`/`distP`, average density `avgDensity`, coordinate/rectangle/overall bias (`coordBias`, `rectBias`, `overallBias`), Lemmas `error_bias` and `Bias_lemma` / `lemma: 6.1` (`error_bias_and_bias_lemma`), and `literal_bias_counterexample`. |
| `Papers/arxiv_2309_13517/KPartyRand.lean` | Second half of Section 4 (`randomize.tex:215-322`) and Theorem 1.2 (`thm: kdisk_rcc`): Lemma `and_ic` (`and_ic_lemma`), Lemma `Projection_lemma` (`projection_lemma_rand`), Theorem `ic_cost` (`ic_cost_lower_bound`), and the `Ω(n / k)` randomized NIH lower bounds (`kUDISJ_rand_ecomplexity_lower_bound`, `kUDISJ_rand_one_third_lower_bound`, `kUDISJ_rand_const_error_lower_bound`). |
| `Papers/arxiv_2309_13517/SparseSquare.lean` | First half of Section 5 (`deterministic.tex:1-140`): squares (`Square`), thickness (`IsThick`), Lemma `lemma: full-range` (`full_range`), Corollary `lemma:monochromatic` (`thick_square_not_monochromatic`), Fact `fact: trans` (`hasAvgDegree_subset`), Lemma `lemma: sparsethick` (`thickness_lemma`), Algorithm 1 (`findDenseSubcube`), and Lemma `lemma: sparseprojection` (`sparse_projection_lemma`). |
| `Papers/arxiv_2309_13517/SparseDet.lean` | Second half of Section 5 (`deterministic.tex:143-240`) and Theorem 1.3 (`thm: sdisk_dcc`): sub-squares, square density, Algorithm 2 long-path induction, and the `Ω(s · log(n / s))` deterministic lower bounds for `s-UEQUAL` and `s-UDISJ` (`sUEQUAL_det_lower_bound`, `sUDISJ_det_lower_bound`, `sUDISJ_det_ecomplexity_lower_bound`). |
| `Papers/arxiv_2309_13517/ZeroErrorEq.lean` | Prefix-tree Kraft entropy bound (`kraft_sum_eq_one`, `entropy_map_leaf_right_le`, `entropy_map_leaf_left_le`), sequential protocol composition (`seqMap`, `seqBind`, `seqPair`, `seqRunList`) with conditional entropy chain rules, and a zero-error `O(1)`-information-cost Equality protocol (`eqProto`, `run_eqProto`, `expected_entropy_eqProto_right`, `expected_entropy_eqProto_left`). |
| `Papers/arxiv_2309_13517/SparseZeroError.lean` | Section 1 zero-error `O(s)` information-cost protocol lemma (`introduction.tex:98-100`): unary bucket-count exchange (`sendBucketCounts`), bucket-hashing protocol (`sUDISJDetProto`, `sUDISJPublicCoin`), zero-error correctness (`sUDISJPublicCoin_solves_zero`), and `≤ 32 * s` internal information complexity (`sUDISJPublicCoin_expected_infoCost_le`, `sUDISJ_zero_error_infoComplexity_le`, `exists_zero_error_sUDISJ_linear_infoCost`). |

## Formalized Results

| Source Item | File & Line | Lean Declaration(s) (`Papers.arxiv_2309_13517.*`) |
| :--- | :--- | :--- |
| Theorem 1.1 (`thm: kdisk_dcc`) | `introduction.tex:40-43` | `large_rect_intersects_yes`, `kUDISJ_det_depth_gt`, `kUDISJ_det_ecomplexity_lower_bound` (witness: `large_rect_intersects_yes_witness`) |
| Theorem 1.2 (`thm: kdisk_rcc`) | `introduction.tex:55-58` | `kUDISJ_rand_ecomplexity_lower_bound`, `kUDISJ_rand_one_third_lower_bound`, `kUDISJ_rand_const_error_lower_bound` (witness: `kUDISJ_rand_lower_bound_witness`) |
| Theorem 1.3 (`thm: sdisk_dcc`) | `introduction.tex:78-81` | `sUEQUAL_det_lower_bound`, `sUDISJ_det_lower_bound`, `sUDISJ_det_ecomplexity_lower_bound` (witness: `sUDISJ_det_lower_bound_witness`) |
| Section 1 Zero-Error Lemma | `introduction.tex:98-100` | `sUDISJPublicCoin_solves_zero`, `sUDISJPublicCoin_expected_infoCost_le`, `sUDISJ_zero_error_infoComplexity_le`, `exists_zero_error_sUDISJ_linear_infoCost` |
| Definitions 2.1–2.2 (Entropy & MI) | `preliminary.tex:7-30` | `Cslib.Probability.PMF.entropy`, `Cslib.Probability.PMF.conditionalEntropy`, `Cslib.Probability.PMF.mutualInfo`, `Cslib.Probability.PMF.condMutualInfo` |
| Fact 2.3 (`fact: entropy`) | `preliminary.tex:34-42` | `condEntropy_le_entropy`, `entropy_chain_rule`, `mutualInfo_ge_zero`, `mutualInfo_le_max_entropy` (see Formalization Notes) |
| Definition 3.1 (`def: kdisj`) | `kdeter.tex:6-19` | `kNoInstances`, `kYesInstancesAt`, `kYesInstances`, `kUDISJDomain`, `kUDISJFun`, `kUDISJRel` |
| Definitions 3.2–3.3 (Density, Projection) | `kdeter.tex:36-51` | `KRect`, `KRect.density`, `KRect.project` |
| Fact 3.4 (`fact: k_u_m`) | `kdeter.tex:55-61` | `KRect.project_disjoint_kYesInstances` |
| Lemma 3.5 (`lemma: k_u_p`) | `kdeter.tex:63-69` | `KRect.exists_project_card_ge`, `KRect.projection_lemma` |
| Definition 4.1 (`hard_distribution`) & Def. 4.2 | `randomize.tex:8-37` | `waDist`, `distQ`, `distPAt`, `distP`, `leafDistQ` |
| Theorem 4.3 (`ic_cost`) | `randomize.tex:45-54` | `ic_cost_lower_bound` |
| Definitions 4.4–4.7 | `randomize.tex:148-198` | `projW`, `projX`, `avgDensity`, `coordBias`, `rectBias`, `overallBias` (see Formalization Notes) |
| Lemmas 4.8 & 4.10 / 6.1 (`error_bias`, `Bias_lemma`) | `randomize.tex:208-231`, `appendix.tex:4-10` | `overallBias_le_leafErrorBias`, `sum_leafErrorBias_le`, `error_bias_and_bias_lemma` |
| Lemma 4.9 (`Projection_lemma`) | `randomize.tex:215-220` | `projection_lemma_rand` |
| Lemma 4.11 (`and_ic`) | `randomize.tex:274-281` | `sq_hellingerSq_div_eighty_le_sum_jensenShannon`, `and_ic_lemma` |
| Definitions 5.1–5.2 (`s-UDISJ`, `s-UEQUAL`) | `deterministic.tex:6-23` | `sparseStrings`, `sUDISJRel`, `sUEQUALRel`, `sUEQUAL_ecomplexity_le_sUDISJ` |
| Definitions 5.3–5.4 (Square, Thickness) | `deterministic.tex:28-48` | `Square`, `Square.InRect`, `IsThick` |
| Lemma 5.5 (`lemma: full-range`) & Cor. 5.6 | `deterministic.tex:52-63` | `full_range`, `thick_square_not_monochromatic` |
| Definition 5.7 & Fact 5.8 (`fact: trans`) | `deterministic.tex:65-78` | `HasAvgDegree`, `hasAvgDegree_subset` |
| Lemma 5.9 (`lemma: sparsethick`) | `deterministic.tex:81-84` | `thickness_lemma` |
| Algorithm 1 & Lemma 5.10 (`lemma: sparseprojection`) | `deterministic.tex:89-115` | `findDenseSubcube`, `sparse_projection_lemma` |
| Definitions 5.11–5.12 & Algorithm 2 | `deterministic.tex:147-196` | `Square.restrict`, `Square.density`, `sUEQUAL_det_depth_lower_bound_of_params` |
| Lemma A.2 (`convexityinequality`) | `appendix.tex:13-18` | `weighted_ratio_le_sum_ratio` |

## Formalization Notes

1. **Entropy chain rule notation (`preliminary.tex:38`, `arXiv:2309.13517`)**: In Fact `fact: entropy` item (2), the chain rule is printed as `H(A, B) = H(B) + H(B | A) = H(A) + H(A | B)`, swapping the conditioned and conditioning variables in the conditional entropy terms. `Papers.arxiv_2309_13517.chain_rule_printed_counterexample` exhibits a concrete joint distribution on `Bool × Bool` where `H(B) + H(B | A) ≠ H(A, B)`, and `Papers.arxiv_2309_13517.entropy_chain_rule` formalizes the standard identity `H(A, B) = H(B) + H(A | B) = H(A) + H(B | A)`.
2. **Coordinate-bias conditioning (`randomize.tex:179`, `arXiv:2309.13517`)**: In the printed Definition 4.6 (`randomize.tex:179`), the numerator probability in the bias $\gamma_{i, x^*, \rho}(R)$ is written with $X \sim \mathcal{P}$ without explicitly conditioning on the intersecting coordinate being $\ell = i$, whereas the Appendix A proof (`appendix.tex:23, 28, 87, 91`) conditions on $\ell = i$ (using $\mathcal{P}_{\ell = i}$). Without conditioning on $\ell = i$, the depth-0 constant protocol `C = output false` at `k = 2, n = 50` achieves literal bias `1 / 51 < 0.02` while having zero density increment (`Papers.arxiv_2309_13517.literal_bias_counterexample`), violating the literal statements of Lemmas `Projection_lemma` and `and_ic`. Conditioning the numerator on $\ell = i$ (`coordBias`, `rectBias`, `overallBias`, matching `appendix.tex`) yields exact proofs of Lemmas `error_bias`, `Bias_lemma` / `lemma: 6.1`, `and_ic`, `Projection_lemma`, Theorem `ic_cost`, and Theorem `thm: kdisk_rcc`.
