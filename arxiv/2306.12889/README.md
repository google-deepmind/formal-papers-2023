# Conditional Aggregation-Based Choquet Integral on Discrete Space (`arXiv:2306.12889`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Stanislav Basarik, Jana Borzová, Lenka Halčinová, and Jaroslav Šupina, *Conditional aggregation-based Choquet integral on discrete space* (`arXiv:2306.12889`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Formalization notes comparing the compiled LaTeX source `main.tex` (`arXiv:2306.12889v1`, submitted 2023-06-07) with the Lean 4 formalization under `Papers/arxiv_2306_12889/`. Each discrepancy below is exhibited by a compiling counterexample on genuine collections, monotone measures/capacities, and conditional aggregation operators in [`Papers/arxiv_2306_12889/Errata.lean`](Papers/arxiv_2306_12889/Errata.lean), alongside the amended theorems in the main formalization modules.

1. **Corollary 5.3(i)–(ii) (`main.tex:1222-1223`)**:
   Part (i) introduces the greatest monotone measure $\bar{\mu}$ in prose (`main.tex:1222`) but prints the weakest-measure notation $\underline{\mu}$ in the displayed formula $\mathrm{C}_{\mathcal{A}}(\mathbf{x}, \underline{\mu}) = \mathsf{A}(\mathbf{x} \mid [n])$, while part (ii) introduces the weakest monotone measure $\underline{\mu}$ in prose (`main.tex:1223`) and prints $\bar{\mu}$ in $\mathrm{C}_{\mathcal{A}}(\mathbf{x}, \bar{\mu}) = \min_{E \neq \emptyset} \mathsf{A}(\mathbf{x} \mid E)$ (compare Corollary 3.9(i)–(ii) at `main.tex:531-533`).
   - Counterexamples: `weakestMeasure_swapped_choquet_counterexample`, `greatestMeasure_swapped_choquet_counterexample` in `Errata.lean`.
   - Repaired declarations: `genChoquet_greatestMeasure`, `genChoquet_weakestMeasure` in `ChoquetIntegral.lean`.

2. **Section 5 Shapley calibration display (`main.tex:1332`, with Table 1 and Table 6)**:
   Line 1332 states that the capacities $\mu, \nu, \xi$ are chosen so that $\mu(\{i\}) = \varphi_\mu(i)$, $\nu(\{i\}) = \varphi_\nu(i)$, and $\xi(\{i\}) = \varphi_\xi(i)$. Because $\mu([3]) = \nu([3]) = \xi([3]) = 1$ and $\mu(\emptyset) = \nu(\emptyset) = \xi(\emptyset) = 0$ (`main.tex:1318`), Shapley efficiency (`sum_shapleyValue_eq_one`, `main.tex:1330`) forces $\sum_{i=1}^3 \varphi_m(i) = 1$, whereas the prescribed singleton weights in Table 1 (`main.tex:241-246`) sum to $0.3 + 0.8 + 0.1 = 1.2$, $0.75 + 0.4 + 0.2 = 1.35$, and $0.2 + 0.5 + 0.7 = 1.4$. Consequently, no capacity with the Table 1 singleton weights satisfies $m(\{i\}) = \varphi_m(i)$ for all $i$, and the Table 6 capacities instead calibrate $\varphi_m(i)$ (to two decimal places) against the normalized singleton shares $m(\{i\}) / \sum_{j=1}^3 m(\{j\})$.
   - Impossibility and counterexample theorems: `not_forall_singleton_eq_shapleyValue_of_sum_ne_one`, `accommodation_singleton_shapley_impossible`, `shapleyValue_accommodation_ne_singleton` in `Errata.lean`.
   - Repaired declarations: `shapleyValue_muAnthony_approx`, `shapleyValue_muBrittany_approx`, `shapleyValue_muCharley_approx` in `AccommodationExample.lean`.

3. **Remark 6.8 (`main.tex:1658-1668`)**:
   Lines 1662–1663 assert both $\mu_{(\psi_*(0))} \geq \dots \geq \mu_{(\psi_*(\kappa-1))}$ and $\mu_{(\psi^*(0))} \geq \dots \geq \mu_{(\psi^*(\kappa-1))}$. The nonincreasing chain holds at the left block endpoints $\psi_*(i)$ (`antitone_mu_psiL`), where $\mu_{(\psi_*(i))} = \min_{k \leq i} \mu_{(k)}$, whereas at the right block endpoints $\psi^*(i)$ the raw values $\mu_{(\psi^*(i))}$ need not be nonincreasing (e.g., if $\min_{k \leq 3} \mu_{(k)} = 0.3$ is attained at $k = 3$ and $\mu_{(4)} = 0.8$, then $\psi^*(3) = 4$ and $\mu_{(\psi^*(3))} = 0.8 > 0.5 = \mu_{(\psi^*(1))}$). The proof in lines 1666–1667 invokes Proposition 6.7(v)–(vi), which compares the prefix minima $\min_{k \leq \cdot} \mu_{(k)}$ rather than $\mu_{(\psi^*(\cdot))}$.
   - Counterexample: `mu_psiR_not_antitone_counterexample` in `Errata.lean`.
   - Formalized monotone property: `antitone_mu_psiL` in `PsiIntervals.lean`.

4. **Lemma 6.10(ii1) (`main.tex:1694`)**:
   The hypothesis is printed as $\min_{k \leq i-1} \mu_{(k)} < \min_{k \leq i} \mu_{(k)}$, reversing the inequality direction. Because prefix minima are nonincreasing, $\min_{k \leq i-1} \mu_{(k)} \geq \min_{k \leq i} \mu_{(k)}$ always holds, making the literal `<` hypothesis vacuously uninhabited; the intended step-jump condition is $\min_{k \leq i-1} \mu_{(k)} > \min_{k \leq i} \mu_{(k)}$.
   - Impossibility lemma: `psi_strict_left_pred_lt_hyp_impossible` in `Errata.lean`.
   - Repaired declaration: `psi_strict_left_pred` in `PsiIntervals.lean`.

5. **Proposition 6.11 and the following display (`main.tex:1712-1714, 1725`)**:
   The second representation sums from $i = 0$ to $\kappa - 2$ over intervals $[\mathsf{A}_{\psi^*(i-1)+1}, \mathsf{A}_{\psi^*(i)+1})$ under the stated convention $\psi^*(-1) = 0$ (`main.tex:1714`). At $i = 0$, this produces lower endpoint $\mathsf{A}_{\psi^*(-1)+1} = \mathsf{A}_1$, omitting the interval $[\mathsf{A}_0, \mathsf{A}_1)$ whenever $\mathsf{A}_0 < \mathsf{A}_1$. The intended convention is $\psi^*(-1) = -1$ so that the $i = 0$ interval starts at $\mathsf{A}_0$.
   - Counterexample: `psiR_zero_convention_counterexample` in `Errata.lean`.
   - Repaired declarations: `gsf_eq_sum_psiR`, `gsf_eq_sum_idxMap_psiR` in `PsiIntervals.lean`.

6. **Remark 6.14 (`main.tex:1789-1792`, following Proposition 6.13)**:
   Line 1792 quantifies $i'$ over $[\kappa' - 1]$ (omitting $0$) and omits primes on $E$ and $\psi$. Because the $i = 0$ interval covers $[0, \mathsf{A}_{\psi^*(0)+1})$ with value $\mu_{(\psi_*(0))} = \mu([n]) > 0$, index $0$ must be included in $[\kappa' - 1]_0$ and the primed triple requires $E'$, $\mu'$, and $\psi'$.
   - Counterexample: `isIntegralEquiv_psi_pos_idx_counterexample` in `Errata.lean`.
   - Repaired equivalence: `isIntegralEquiv_iff_psi_intervals` in `PsiIntervals.lean`.

7. **Corollary 6.15 (`main.tex:1809`, following Proposition 6.13)**:
   The primary equivalence ($\min_{k \leq \varphi^*(j)} \mathsf{A}(\mathbf{x} \mid F_k^c) = \min_{k \leq \varphi^*(j)} \mathsf{A}'(\mathbf{x}' \mid F_k^c)$ for all $j \in [\kappa-1]_0$) is valid and formalized as `isIntegralEquiv_iff_prefixMinLe_phiR`. However, the parenthetical alternative "(or equivalently, $\mathsf{A}(\mathbf{x} \mid E_{\psi_*(i)}) = \mathsf{A}'(\mathbf{x}' \mid E_{\psi_*(i)})$ for each $i \in [\kappa-1]_0$)" fails even for fixed $\mathcal{E}$, $\mu$, $\mathcal{A} = \mathcal{A}'$, and $E_*$ (e.g., $\mathbf{x} = (1, 2)$ and $\mathbf{x}' = (2, 1)$ under $\mathsf{A}^{\mathrm{sum}}$ and symmetric $\mu$), and also fails if distinct primed enumerations $E'_*$ and $\psi'_*$ are used (comparing $(\mathsf{A}^{\mathrm{sum}}, (1, 4))$ with $(\mathsf{A}^{\mathrm{max}}, (1, 5))$).
   - Counterexamples: `isIntegralEquiv_psiL_unprimed_counterexample`, `isIntegralEquiv_psiL_primed_counterexample` in `Errata.lean`.
   - Valid primary criterion: `isIntegralEquiv_iff_prefixMinLe_phiR` in `PsiIntervals.lean`.

8. **Example 6.18 display (`main.tex:1884`)**:
   Example 6.18 uses $\mathcal{A}^{\mathrm{sum}}$ (`main.tex:1854`, Table at `1877-1878`), but line 1884 writes $\mathsf{A}^{\mathrm{max}}(\mathbf{x} \mid F_k^c)$ on the left-hand side of the three equalities, where $\mathsf{A}^{\mathrm{max}}((1, 3, 5) \mid \{1, 2, 3\}) = 5 \neq 9$; the intended operator is $\mathsf{A}^{\mathrm{sum}}$.
   - Counterexample: `intEquivEx2_condMax_display_mismatch` in `Errata.lean`.
   - Repaired example: `isIntegralEquiv_intEquivEx2`, `gsf_intEquivEx2_first`, `gsf_intEquivEx2_second` in `Examples.lean`.

9. **Appendix Algorithm 3 (`main.tex:2225`)**:
   Line 2225 initializes $\mathcal{E}' := \mathcal{E}$ while selecting $F_i \in \mathcal{E}'$ in line 2228 and matching $E_i = F_j^c$ in Algorithms 4 and 5 (`main.tex:2301, 2321`). Whenever $\mathcal{E}$ is not closed under complements (for instance $\mathcal{E} = \{\emptyset, \{1\}, \{1, 2\}\}$), $\mathcal{E}' := \mathcal{E}$ omits complements such as $\{1\}^c = \{2\}$; the intended initialization is $\mathcal{E}' := \hat{\mathcal{E}} = \{E^c : E \in \mathcal{E}\}$.
   - Counterexample: `algMeasEnum_uncomplemented_pool_counterexample` in `Errata.lean`.
   - Repaired implementation: `algMeasEnum` in `Examples.lean`.

## Source & Attribution

- **Title**: *Conditional aggregation-based Choquet integral on discrete space*
- **Author(s)**: Stanislav Basarik, Jana Borzová, Lenka Halčinová, Jaroslav Šupina
- **Copyright**: Copyright © 2023 Stanislav Basarik, Jana Borzová, Lenka Halčinová, Jaroslav Šupina (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.12889 (`arXiv:2306.12889v1`, submitted 2023-06-07; arXiv `math.OC` 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2306_12889/` and `Papers/arxiv_2306_12889/*.lean`) and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, lemmas, propositions, theorems, corollaries, algorithmic procedures (Algorithms 1–5), worked examples, and optimization/decision-making applications in `main.tex` under standard Lean axioms (with zero external megatheorems and zero open-conjecture assumptions):

- **Foundations & Discrete Choquet Bridge (`Defs.lean`)**: Collections $\mathcal{E}$ (`IsCollection`) and complement collections $\hat{\mathcal{E}}$ (`complCollection`) over general finite nonempty index types, monotone measures (`IsMonotoneMeasure`), capacities (`IsCapacity`), symmetric measures (`IsSymmetricMeasure`), families of conditional aggregation operators (`IsFCA`, `IsSetMonotoneFCA`) with canonical instances `condMax`, `condMin`, and `condSum`, the generalized survival function $\mu_{\mathcal{A}}(\mathbf{x}, \alpha)$ (`gsf`), `WithTop ℝ` half-open intervals and prefix minima (`halfOpen`, `seqWithTop`, `prefixMinLe`, `prefixMinLt`), nondecreasing enumerations $E_*$ and $F_*$ (`IsNondecSetEnum`, `IsNondecMeasEnum`, via `exists_equiv_monotone`), the complement-index permutation $(\cdot)$ (`compPerm`), and the discrete Choquet integral `stdChoquet` bridged to `lovaszExtension`.
- **Computational Formulas & Partition Refinement (`ComputationalFormulas.lean`, `SpecialMeasures.lean`)**: Value and indicator-sum decompositions of `gsf` via $E_*$ (Theorem 3.2) and $F_*$ (Theorem 3.7), recovery of the classical survival function via `condMax` on upper level chains (Remark 3.3), vanishing regions (Remarks 3.4, 3.6), closed-form formulas for the greatest monotone measure $\bar{\mu}$, weakest monotone measure $\underline{\mu}$, symmetric measures, possibility measures (`ProbabilityTheory.possibilityMeasure` on `ProbabilityTheory.IsPossibilityContour`), and necessity measures (Corollary 3.9(i)–(v)), and interval refinement between the two approaches (Proposition 3.10).
- **Index Permutations, Indexed GSF & Algorithms 1–5 (`Indices.lean`, `Examples.lean`)**: Prefix-minimum index maps $\mathbf{i}$ (`idxMap`) and $\mathbf{j}$ (`invIdxMap`), minimization-free decompositions (Lemmas 4.2, 4.5; Corollaries 4.3, 4.6), simplification for antitone $(\cdot)$ (Corollary 4.7), the indexed generalized survival function $\mu_{\mathcal{A}}^I(\mathbf{x}, \beta)$ (`gsfIdx`), Galois range duality (`min_preimage_invIdxMap_eq_idxMap`, `min_preimage_idxMap_eq_invIdxMap`, Remark 4.9), infimum representations (`gsfIdx_eq_sInf_perm`, `gsfIdx_eq_sInf_perm_symm`, Remark 4.10), loop recurrences for Algorithms 1–2 (`runMinLoop`), and selection-sort / complement-scan subroutines for Appendix Algorithms 3–5 (`algSetEnum`, `algMeasEnum`, `algPermLookup`, `algInvPermLookup`, `gsf_eq_algFromIdxMap_full`, `gsf_eq_algFromInvIdxMap_full`).
- **Generalized $\mathcal{A}$-Choquet Integral & Shapley Value (`ChoquetIntegral.lean`, `AccommodationExample.lean`)**: Lebesgue integrability of `gsf` on $[0, +\infty)$ (`gsf_integrableOn_Ici`), `genChoquet` (Definition 5.1), all eight computational and summation-by-parts identities (Theorem 5.2(i)–(iv)), special-measure evaluations (Corollary 5.3(i)–(v)), recovery of `stdChoquet`, Yager's OWA representation, and possibility/necessity Choquet formulas under `condMax` (Remark 5.4), efficiency of the Shapley value (`shapleyValue`, `sum_shapleyValue_eq_one`), the Choquet conditional aggregation operator $\mathsf{A}^{\mathrm{Ch}}$ (`condChoquet`), and exact rational evaluations and preference inequalities for all 18 cells of Table 7 in the accommodation-options case study (Tables 1, 2, 5, 6, 7).
- **Optimal Level Intervals & Integral Equivalence (`PhiIntervals.lean`, `PsiIntervals.lean`, `Examples.lean`, `Errata.lean`)**: Equal-measure index bounds $\varphi^*, \varphi_*$ (`phiR`, `phiL`), maximal level intervals and unattained-value characterization (Propositions 6.1–6.2, Corollary 6.3, Lemma 6.4, Proposition 6.5), prefix-minimum block bounds $\psi_*, \psi^*$ (`psiL`, `psiR`), maximal constant-value intervals and reduced sums (Proposition 6.7, Remark 6.8, Proposition 6.9, Lemma 6.10, Proposition 6.11), necessary and sufficient characterizations of integral equivalence and Choquet equality (`IsIntegralEquiv`, Definition 6.12, Proposition 6.13, Remark 6.14, Corollary 6.15, Corollary 6.19), the 4-item knapsack optimization problem (`gsf_knapsack`, `gsf_knapsack_two_hundred`, `knapsack_optimal_subset`, Tables 3–4), worked examples across Sections 2–6, and counterexamples documenting the source statement discrepancies listed in `## Formalization Notes`.

## Module Map

| Source section | Lean module | Main contents |
|:--- |:--- |:--- |
| §2 Foundations, §3 enumerations, §5 discrete Choquet | `Papers/arxiv_2306_12889/Defs.lean` | `IsCollection`, `IsMonotoneMeasure`, `IsFCA`, `gsf`, `halfOpen`, `compPerm`, `stdChoquet`, `lovaszExtension` bridge |
| §3 Theorems 3.2 & 3.7, Remarks 3.3, 3.4, 3.6, Prop. 3.10 | `Papers/arxiv_2306_12889/ComputationalFormulas.lean` | `gsf_eq_prefixMin_on_interval`, `gsf_eq_sum_prefixMin`, `gsf_eq_meas_on_interval`, `gsf_eq_sum_meas`, `interval_subset_meas_interval` |
| §3 Corollary 3.9(i)–(v) & Appendix proofs | `Papers/arxiv_2306_12889/SpecialMeasures.lean` | `greatestMeasure`, `weakestMeasure`, `muCard`, `gsf_symmetricMeasure`, `gsf_possibilityMeasure`, `necessityMeasure`, `gsf_necessityMeasure` |
| §4.1–4.2 Index maps, `gsfIdx`, Algorithms 1–2 | `Papers/arxiv_2306_12889/Indices.lean` | `idxMap`, `invIdxMap`, `gsf_eq_sum_idxMap`, `gsf_eq_sum_invIdxMap`, `gsf_eq_sum_rev_E`, `gsfIdx`, `runMinLoop`, `gsf_eq_algFromIdxMap` |
| §2 Remark 2.2, §5 Def. 5.1, Thm. 5.2, Cor. 5.3, Rem. 5.4, Shapley | `Papers/arxiv_2306_12889/ChoquetIntegral.lean` | `genChoquet`, `gsf_integrableOn_Ici`, `genChoquet_eq_sum_idxMap` (+ by-parts), `genChoquet_condMax_eq_stdChoquet`, `shapleyValue` |
| §6 Optimal intervals via $\varphi^*, \varphi_*$ (Props. 6.1–6.5) | `Papers/arxiv_2306_12889/PhiIntervals.lean` | `phiR`, `phiL`, `setOf_gsf_eq_mu_eq_halfOpen_phi`, `not_mem_image_gsf_iff`, `gsf_eq_sum_phiR`, `gsf_eq_sum_phiL` |
| §6 Optimal intervals via $\psi_*, \psi^*$ & integral equivalence | `Papers/arxiv_2306_12889/PsiIntervals.lean` | `psiL`, `psiR`, `setOf_gsf_eq_prefixMin_eq_halfOpen_psi`, `gsf_eq_sum_psiL`, `gsf_eq_sum_psiR`, `IsIntegralEquiv`, `isIntegralEquiv_iff_phi_intervals`, `isIntegralEquiv_iff_prefixMinLe_phiR` |
| §2 & §5 Accommodation options problem (Tables 1, 2, 5, 6, 7) | `Papers/arxiv_2306_12889/AccommodationExample.lean` | `muAnthony`, `muBrittany`, `muCharley`, `condChoquet`, exact rational scores and preferences for all 18 Table 7 cells |
| §§2–6 Worked examples, Knapsack (Tables 3–4) & Appendix Algs. 3–5 | `Papers/arxiv_2306_12889/Examples.lean` | `algSetEnum`, `algMeasEnum`, `algPermLookup`, `gsf_eq_algFromIdxMap_full`, `gsf_knapsack`, `gsf_knapsack_two_hundred`, `knapsack_optimal_subset` |
| Source statement discrepancy counterexamples | `Papers/arxiv_2306_12889/Errata.lean` | Counterexamples corresponding to `## Formalization Notes` |
| Top-level re-export | `Papers/arxiv_2306_12889/` | Imports and re-exports all modules |
