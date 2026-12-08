# Formalization of `arXiv:2311.02037v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *An Efficient Framework for Global Non-Convex Polynomial Optimization with Algebraic Constraints* (`arXiv:2311.02037v2`, November 2023).

## Formalization Notes

1. **Polynomial space dimension upper bound (`main.tex`, Section 2.1, Eq. (4), line 155)**:
   - **Source statement**: For $D, d \in \mathbb{N}$, Section 2.1 states
     $$\#\{n \in \mathbb{N}^D : \lvert n \rvert \le d\} = \binom{D + d}{d} \le \min(D^d, d^D).$$
   - **Note**: For $D = 2$ and $d = 2$, $\dim \mathbb{P}_{2,2} = \binom{2 + 2}{2} = \binom{4}{2} = 6$, whereas $\min(2^2, 2^2) = 4 < 6$.
   - **Counterexample & sharp bound**: Disproved on `polySpace D d` at $(D, d) = (2, 2)$ in `Papers.arxiv_2311_02037.not_choose_add_le_min_pow_paper` (`Papers/arxiv_2311_02037/Benchmarks.lean`), and replaced by the sharp universal polynomial upper bound `Papers.arxiv_2311_02037.choose_add_le_min_pow` (`Papers/arxiv_2311_02037/MomentFormulation.lean`), which proves $\binom{D + d}{d} \le \min\bigl((D + 1)^d, (d + 1)^D\bigr)$ for all $D, d \in \mathbb{N}$.

2. **Moment vector dimension subscript in Eqs. (17) and (24) (`main.tex`, Section 2.3 & Section 3.1)**:
   - **Source notation**: In Eqs. (17) and (24), the minimization domain subscript is written as $\mu \in \mathbb{R}^{(d+1) \times D \times L}$, whereas Section 2.1, Eq. (14), Proposition 1, Theorem 3, and Appendix A.1 use $\mathbb{R}^{(2d+1) \times D \times L}$ (since the degree-$d$ moment matrices $\mathcal{M}_d(\mu_i^{(l)})$ require moments of order $0, \dots, 2d$).
   - **Formalization**: `Papers/arxiv_2311_02037/MomentFormulation.lean` and downstream modules use the consistent $(2d + 1)$ moment dimension (`Fin (2 * d + 1)`) throughout.

## Source & Attribution

- **Title**: *An Efficient Framework for Global Non-Convex Polynomial Optimization with Algebraic Constraints*
- **Author(s)**: Mitchell Tong Harris, Pierre-David Letourneau, Dalton Jones, M. Harper Langston
- **Copyright**: Copyright © 2023 Mitchell Tong Harris, Pierre-David Letourneau, Dalton Jones, M. Harper Langston (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.02037 (`arXiv:2311.02037v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

All mathematical results in Sections 2, 3.1, 4 (analytical problem setups, local-minima classifications, and exact global minima), and Appendix A of `arXiv:2311.02037v2` are formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s. Reusable compact-interval truncated moment realization results are contributed in `PaperLib.Optimization.SumOfSquares.IntervalMoment`, and all paper-specific definitions and theorems live inside `namespace Papers.arxiv_2311_02037`. Empirical numerical solver experiments (`Julia` / `Ipopt` wall-clock timings and empirical solve percentages in Tables 2–3 and Figures 2–3, 5–6) are empirical benchmarks outside formal proof scope.

## Module Structure & Paper Correspondence

| Module | Paper Section / Labels | Main Formalized Results |
|:--- |:--- |:--- |
| `Papers/arxiv_2311_02037/MeasureSupport.lean` | Appendix A (`lemma:set_convergence` / Lemma 4, `prop:positivepolysupport` / Proposition 5, `eq:def_semialgebraic` / Eq. (19)) | Monotone level-set convergence (`tendsto_measure_invSqLevelSet_inter`, `tendsto_measure_invSqLevelSetOne_inter`), zero-locus support containment (`measure_compl_zeroLocus_eq_zero_of_integral_sq_eq_zero`, `support_subset_zeroLocus_of_integral_sq_eq_zero`), and hypercube algebraic-subcube concentration (`measure_algebraicSubcube_eq_one_of_integral_sq_eq_zero`). |
| `Papers/arxiv_2311_02037/MomentFormulation.lean` | Section 2.1 (Eqs. (3)–(6), Eqs. (7)–(12) / `eq:sumprodmeasure`), Section 2.2–2.3 (Problems (14), (17) / `eq:reformulationcontinuous_generalized`), Section 2.4 (Problems (22)–(23) / `eq:problemcontinuoussemi`–`eq:problemcontinuoussemiequiv`), Section 3.1 (Problem (24) / `eq:reformulationcontinuous_generalized_BM`, Table 1 / `tab:cost`) | Bounded-degree polynomial space `polySpace D d` with exact dimension `(D + d).choose d` (`finrank_polySpace`) and sharp polynomial upper bounds (`choose_add_le_min_pow`), truncated moments `prodMoment` / `sumProdMoment`, 1D Hankel and `(1 - x_i^2)`-localizing moment matrices (`momentMatrix1D`, `localizingMomentMatrix1D`), zero-mass vanishing (`eq_zero_of_zero_of_posSemidef`), Dirac lift (`pointMomentLift`), Burer–Monteiro formulation with `J` summed constraints (`BurerMonteiroFeasible`), and slack-variable semi-algebraic equivalence (`fst_image_semiAlgebraicSlackFeasible`). |
| `Papers/arxiv_2311_02037/MeasureExtension.lean` | Section 2.3, Section 3.1, & Appendix A (`prop:measureextension` / Proposition 6, `prop:measure_extension_generalized` / Proposition 1, Problem (24)) | Regular Borel product probability measure realization on `[-1, 1]^D` (`exists_product_measure_hypercube`, Proposition 6) and on algebraic subcubes `algebraicSubcube g` (`exists_product_measure_algebraicSubcube`, Proposition 1), component normalization (`normalizedComponent`, `reformulationObj_eq_sum_compMass_mul`), and equivalence between the `J` summed Burer–Monteiro constraints and `ReformulationFeasible` (`fst_image_burerMonteiroFeasible`). |
| `Papers/arxiv_2311_02037/GlobalOptimality.lean` | Section 2.3 & Appendix A.1 (`thm:equivalence` / Theorem 2, `thm:globalmin` / Theorem 3) | Exact global minimum value equivalence across Problem (1), Problem (17), Problem (23), and Problem (24) (`sInf_reformulationObj_eq_sInf_algebraicSubcube`, `sInf_burerMonteiro_eq_sInf_algebraicSubcube`, `sInf_semiAlgebraicSlack_eq_sInf_semiAlgebraic`), general `L`-component sum-of-product-measures realization (`exists_sum_product_measure_of_mem_reformulationFeasible`), local-to-global optimality for `L = 2` (`isLocalMinOn_normalizedComponent_iff_isMinOn`, `isMinOn_reformulationObj_iff_forall_isLocalMinOn_normalizedComponent`, `reformulationObj_eq_sInf_algebraicSubcube_iff_forall_isLocalMinOn`), and linked sum-of-product-measures correspondence (`exists_convex_comb_measure_globalMin_of_forall_isLocalMinOn`). |
| `Papers/arxiv_2311_02037/Benchmarks.lean` | Section 4.1 (Eqs. (25)–(26) / `eqn:ellipticalannulus`), Section 4.2 (Eq. (27) / `eqn:disjointpatches`), Section 2.1 Eq. (4) | Exact feasible-set characterizations (`zeroLocus_ellipticalAnnulusConstraint_eq_algebraicSubcube`, `zeroLocus_disjointPatchesConstraint_eq_algebraicSubcube`), cardinality `3^D` (`natCard_algebraicSubcube_disjointPatches`), local-minima classifications (`isLocalMinOn_ellipticalAnnulusObj_iff`, `isLocalMinOn_disjointPatchesObj_of_mem`), unique global minimizers (`isMinOn_ellipticalAnnulusObj_iff`, `isMinOn_disjointPatchesObj_iff`), and moment-reformulation instantiations (`sInf_reformulationObj_ellipticalAnnulus_eq`, `sInf_reformulationObj_disjointPatches_eq`) in arbitrary dimension `D ≥ 1`, plus the `(D, d) = (2, 2)` dimension-bound counterexample (`not_choose_add_le_min_pow_paper`). |
| `Papers/arxiv_2311_02037/` | Umbrella export | Re-exports all paper modules under `Papers.arxiv_2311_02037`. |
