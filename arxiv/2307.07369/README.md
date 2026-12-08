# Galvin's Conjecture and Weakly Precipitous Ideals (`arXiv:2307.07369`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Todd Eisworth, *Galvin’s conjecture and weakly precipitous ideals* (`arXiv:2307.07369v4`, *Proceedings of the American Mathematical Society*, 2025, `DOI: 10.1090/proc/17299`).

## Source & Attribution

- **Title**: *Galvin’s conjecture and weakly precipitous ideals*
- **Author(s)**: Todd Eisworth
- **Copyright**: Copyright © 2023 Todd Eisworth (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.07369 (`arXiv:2307.07369v4`, submitted 2025-02-28); DOI: https://doi.org/10.1090/proc/17299; *Proceedings of the American Mathematical Society*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All declarations in `Papers/arxiv_2307_07369/` are placed inside `namespace Papers.arxiv_2307_07369` and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- The formalization covers every definition, proposition, lemma, and theorem proved in Sections 1–5 of `arXiv:2307.07369v4`:
  - generic ultrafilters on $\mathcal{P}(\omega_1)^V$, hopeless ideals $J^t_p$, pre-nice pairs, and $\kappa$-nice pairs (Section 2, Definition 2.1 and Proposition 2.2);
  - the weakly precipitous game $\Game(\mathbb{J})$ on suitable parameters of fine normal ideals on $\omega_1$ (Definitions 3.1–3.2), everywhere weakly precipitous families from $(2^{2^{\aleph_1}})^+$-nice generic ultrafilters (Theorem 2), and everywhere weakly precipitousness of all fine normal ideals on $\omega_1$ from a Ramsey cardinal via Burke's stationary set on $[H(\theta)]^\omega$ and completely Jónsson inflation to $[V_\lambda]^\lambda$ (Theorem 3);
  - weakly $\langle i, j\rangle$-saturated and $\langle i, j\rangle$-saturated pairs of sets and normal ideals (Section 4.1, Lemmas 4.3, 4.4, and 4.6), dense extraction of saturated ideal families from nice generic ultrafilters (Section 4.2, Lemma 4.7, Corollary 4.8, Definition 4.9, and Corollary 4.10), the topological winner lemma (Section 4.3, Observation 4.11, Lemma 4.12, and Definition 4.13), and existence of winning color pairs from a $(2^{2^{\aleph_1}})^+$-nice generic elementary embedding (Theorem 4);
  - the tree-indexed construction of a subspace homeomorphic to $\mathbb{Q}$ using at most two colors from a winning color pair (Section 5, Theorem 5 and its unnumbered Claim);
  - the Main Theorem (Sections 1 and 5): if there exists a Ramsey cardinal (or more generally a generic ultrafilter on $\omega_1$ nice to $(2^{2^{\aleph_1}})^+$), then for every uncountable $X \subseteq \mathbb{R}$ and every finite coloring of unordered pairs from $X$, there exists $Y \subseteq X$ homeomorphic to $\mathbb{Q}$ on which the coloring assumes at most two values.

## Module Structure

| Paper Section / Result | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Root export | `Papers/arxiv_2307_07369/` | Exports all paper submodules |
| Section 2 (`Definition 2.1`, `Proposition 2.2`), Section 4.2 (`Lemma 4.7`, `Corollary 4.8`, `Definition 4.9`, `Corollary 4.10`), Section 4.3 (`Theorem 4`) | `Papers/arxiv_2307_07369/GenericSaturation.lean` | `notMem_hopelessIdeal_iff_exists_le_forcesMem`, `preNice_iff_vNormal`, `niceTo_iff_forcesExtWellOrdered`, `isDense_forcesExtOrderType`, `exists_denseBelow_isColorSaturatedOver_hopelessIdeal`, `exists_denseSubposet_isColorSaturatedFamily`, `exists_isEverywhereWeaklyPrecipitous_isColorSaturatedFamily`, `exists_isWinningColorPair_of_isNiceTo` |
| Section 3.1 (`Definition 3.1`, `Definition 3.2`, `Theorem 2`) | `PaperLib/SetTheory/Forcing/WeaklyPrecipitousGame.lean` & `PaperLib/SetTheory/Forcing/GenericUltrafilter.lean` | `Order.Ideal.IsSuitableParam`, `Order.Ideal.IsWeaklyPrecipitous`, `Order.Ideal.IsEverywhereWeaklyPrecipitous`, `Forcing.GenericUltrafilter.IsNiceTo.isEverywhereWeaklyPrecipitous_idealFamily_aleph_one` |
| Section 3.2 (`Theorem 3`, Burke's stationary set) | `Papers/arxiv_2307_07369/BurkeStationary.lean` | `IsBurkeModel`, `burkeStationary`, `isStationary_burkeStationary_inter_preimage`, `isStationary_burkeStationary`, `not_isStationary_burkeStationary_inter_preimage` |
| Section 3.2 (`Theorem 3`) | `Papers/arxiv_2307_07369/RamseyWeaklyPrecipitous.lean` | `isWeaklyPrecipitous_of_isFineNormal_aleph_one_of_exists_isRamsey`, `isEverywhereWeaklyPrecipitous_fineNormal_aleph_one_of_exists_isRamsey`, `exists_isNiceTo_of_exists_isRamsey` |
| Section 4.1 (`Definition 4.2`, `Lemma 4.3`, `Lemma 4.4`, `Definition 4.5`, `Lemma 4.6`) & Section 4.3 (`Observation 4.11`) | `Papers/arxiv_2307_07369/SaturatedPairs.lean` | `offDiagEquivFinsetCardTwo`, `IsColorLarge`, `IsWeaklyColorSaturated`, `IsColorSaturatedOver`, `exists_isColorSaturatedOver`, `IsIdealPairSaturated`, `IsColorSaturatedOver.isIdealPairSaturated_restrict`, `IsColorSaturatedFamily`, `exists_subset_notMem_Ioo_one_div_lt_of_isFineNormal_aleph_one` |
| Section 4.3 (`Lemma 4.12`, `Definition 4.13`) | `Papers/arxiv_2307_07369/WinningPairs.lean` | `IsColorWinner`, `IsWinningIdealFamily`, `IsWinningColorPair`, `SetIsWinningColorPair`, `eventually_isColorWinner`, `eventually_isColorWinner_aleph_one`, `isWinningColorPair_of_isEverywhereWeaklyPrecipitous_aleph_one`, `exists_disjoint_isStationary_isIdealPairSaturated_not_comm_aleph_one` |
| Section 5 (`Theorem 5` & Claim) | `Papers/arxiv_2307_07369/RaghavanTodorcevic.lean` | `isWinningColorPair_exists_ratHomeomorph_subset`, `isWinningColorPair_exists_ratHomeomorph_subset_aleph_one`, `setIsWinningColorPair_exists_ratHomeomorph_subset`, `exists_ratHomeomorph_subset_of_isWinningColorPair_finset` |
| Sections 1 & 5 (`Main Theorem`) | `Papers/arxiv_2307_07369/MainTheorem.lean` | `galvin_of_isNiceTo_aleph_one`, `galvin_of_isNiceTo`, `galvin_finset_of_isNiceTo`, `galvin_of_exists_isRamsey_aleph_one`, `galvin_of_exists_isRamsey`, `galvin_finset_of_exists_isRamsey` |

## Formalization Notes

- **Prior background Theorem 1 (Raghavan–Todorčević, 2020):** Cited in Section 1 for motivation and not proved in Eisworth's paper; the formalization covers all definitions and results proved in Sections 2–5 and the Main Theorem.
- **Lemmas 4.3 and 4.4 (fine-ideal convention):** In `Papers/arxiv_2307_07369/SaturatedPairs.lean`, the standard assumption that singletons belong to the ideal (`∀ x, {x} ∈ J`, which holds automatically for every fine normal ideal on $\omega_1$) is stated explicitly for general ideals `J` to exclude principal-ideal counterexamples (witnessed by `not_isWeaklyColorSaturated_singleton_principal_empty_nat`).
- **Observation 4.11 (interval-length bound):** In `Papers/arxiv_2307_07369/SaturatedPairs.lean`, the interval-shrinking lemma is stated for positive finite indices $0 < n < \omega$ (intervals of length $< 1/n$ for $0 < n$, and $< 1/(n+1)$ for $n : \mathbb{N}$), clarifying the $n < \omega_1$ / $n = 0$ typographical slip in the manuscript.
- **Theorem 5 (tree leaf ordering and stage initialization):** In `Papers/arxiv_2307_07369/RaghavanTodorcevic.lean`, because Lemma 4.12(3) supplies the non-symmetric saturation of $\langle I_k, I_n \rangle$ for $k > n$ (illustrated by `exists_disjoint_isStationary_isIdealPairSaturated_not_comm_aleph_one` in `WinningPairs.lean`), sibling leaves are ordered so that $m_2 > m_1 \implies \sigma_n{}^\smallfrown\langle m_2\rangle <_{\mathrm{lex}} \sigma_n{}^\smallfrown\langle m_1\rangle$, aligning condition (c) with Lemma 4.12(3); additionally, the base stage uses $Q_0 = \{[]\}$ and sets $T(\sigma_n{}^\smallfrown\langle m\rangle, n+1) = T_m \cap T(\sigma_n, n)$ so that invariant (b) holds at every stage.
