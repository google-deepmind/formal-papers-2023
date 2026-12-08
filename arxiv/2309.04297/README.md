# Trade-Offs in Decentralized Multi-Antenna Architectures: Sparse Combining Modules for WAX Decomposition (`arXiv:2309.04297v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Juan Vidal Alegría and Fredrik Rusek, *"Trade-Offs in Decentralized Multi-Antenna Architectures: Sparse Combining Modules for WAX Decomposition"* (`arXiv:2309.04297v1`).

## Source & Attribution

- **Title**: *Trade-Offs in Decentralized Multi-Antenna Architectures: Sparse Combining Modules for WAX Decomposition*
- **Author(s)**: Juan Vidal Alegría, Fredrik Rusek
- **Copyright**: Copyright © 2023 Juan Vidal Alegría, Fredrik Rusek (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.04297 (`arXiv:2309.04297v1`); DOI: https://doi.org/10.1109/TSP.2023.3302939; IEEE Trans. Sig. Proc., 71, 2023, 2879-2894
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) section are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized results**: Every mathematical definition, theorem (Theorems 1–2), corollary (Corollary 1), proposition (Propositions 1–5), algorithm (Algorithm 1), figure construction (Figures 2–3), table accounting (Table I), algebraic reduction (Appendices A–C), and analytical example (Examples 1–2) compiled in `main.tex` (`arXiv:2309.04297v1`).
- **Open conjecture**: Conjecture 1 (`\label{con:Ab4}` in Section IV-C) is proposed as an open problem by the paper itself. It is formalized as the `Prop` definition `Papers.arxiv_2309_04297.conjectureAb4` (not assumed as an axiom), and all 1-step and 2-step continued-fraction instances (`conjectureAb4_of_contFrac_length_le_two`) as well as the centralized (`Φ = 0`) and fully decentralized (`T_P = 1`, `L = K`) extremes are proved unconditionally.
- **Non-theorem content**: Empirical Monte Carlo trade-off curves in Section VI (Figures 4–5) are illustrative plots rather than mathematical claims and are outside theorem scope, while the exact analytical trade-off formulas and parameter calculations in Examples 1–2 are formalized in `DecentralizedExamples.lean`.
- **Source discrepancies**: Four localized discrepancies identified in `arXiv:2309.04297v1` are documented with compiling counterexamples and repaired statements in [Formalization Notes](#formalization-notes).

## Module Map (`namespace Papers.arxiv_2309_04297`)

| Module | Sections | Key Declarations |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2309_04297/Defs.lean) | Section II, Section IV | `uplinkSignal`, `panelDiag`, `panelBlock`, `horizConcat`, `IsWAXDecomp`, `HasWAXDecomp`, `HasFullRankWAXDecomp`, `hasFullRankWAXDecomp_kronecker_arbitrary_panel`, `stdComplexGaussianMeasure`, `ae_mvPolynomial_eval_ne_zero`, `ae_submatrix_rank_eq_min`, `IsValidWAXCombining`, `waxTradeoffT`, `waxTradeoffL`, `waxTradeoffPanel`, `achievableTradeoff`, `combiningA1`, `combiningA2`, `combiningA3` |
| [`EquivalentFormulation.lean`](Papers/arxiv_2309_04297/EquivalentFormulation.lean) | Section III, Appendix A | `waxVecMat`, `erratum_appendixA_waxVecMat_rank`, `ae_not_hasWAXDecomp_of_not_bound`, `thm_wax_conv`, `thm_wax_conv_of_isValidWAXCombining`, `waxNullMatrix`, `waxCpuMatrix`, `hasFullRankWAXDecomp_iff_waxNullMatrix_mul_eq_zero`, `hasWAXDecomp_iff_waxNullMatrix_mul_eq_zero`, `reducedNullMatrix`, `panelFaceSplit`, `blockRowMatrix`, `hasFullRankWAXDecomp_kronecker_iff_faceSplit`, `hasWAXDecomp_kronecker_iff_faceSplit` |
| [`SparseCombining.lean`](Papers/arxiv_2309_04297/SparseCombining.lean) | Section IV-A, Section IV-B, Appendix B | `prop_inv_trans_A`, `prop_perm_A`, `prop_Ab1`, `ab2W1Inv`, `ab2WiInv`, `ab2W1Inv_ab2WiInv_solves_reduced_system`, `prop_Ab2`, `prop_Ab1_witness`, `prop_Ab2_witness` |
| [`HybridCombining.lean`](Papers/arxiv_2309_04297/HybridCombining.lean) | Section IV-B, Appendix C | `combiningA3_faceSplit_iff_groups`, `ab3SchurStep`, `ab3InductiveReduction`, `ab3W1Inv`, `ab3WiInv`, `ab3FinalRed_solved_by_pinv`, `prop_Ab3`, `prop_Ab3_of_waxJ_eq_zero`, `prop_Ab3_witness` |
| [`EuclideanConstruction.lean`](Papers/arxiv_2309_04297/EuclideanConstruction.lean) | Section IV-C | `euclidQuotients`, `waxNQ`, `evalContFrac`, `waxQtot`, `waxQtot_eq_div`, `alg1Tail`, `tildeAB4`, `combiningA4`, `onesCount_alg1Tail_eq`, `fig_euler_alg1Tail_eq`, `erratum_alg1_sparsity_formula`, `alg1ColSwap`, `isValidWAXCombining_combiningA4_centralized`, `isValidWAXCombining_combiningA4_fullyDecentralized`, `conjectureAb4`, `conjectureAb4_of_contFrac_length_le_two` |
| [`DecentralizedExamples.lean`](Papers/arxiv_2309_04297/DecentralizedExamples.lean) | Section V, Section VI | `decentralized_assembly_A1`, `decentralized_assembly_A2`, `decentralized_assembly_A3`, `table1_prop3_panel_conservation`, `table1_prop4_panel_conservation`, `table1_prop5_true_panel_conservation`, `erratum_table1_row3_passive_count`, `minTp`, `example1_matrices_eq`, `example1_tradeoff_bounds`, `example2_bullet1`, `example2_bullet2_corrected`, `erratum_example2_bullet2` |
| [`Papers/arxiv_2309_04297/`](Papers/arxiv_2309_04297/) | Umbrella | Re-exports all six leaf modules |

## Building and Checking

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2309_04297'
```

## Formalization Notes

This document records localized mathematical discrepancies identified in the compiled LaTeX source `main.tex` (`arXiv:2309.04297v1`: Juan Vidal Alegría and Fredrik Rusek, *"Trade-Offs in Decentralized Multi-Antenna Architectures: Sparse Combining Modules for WAX Decomposition"*), together with the corresponding Lean 4 counterexamples and repaired theorems in `namespace Papers.arxiv_2309_04297`.

### 1. Sparsity formula for the tail block of Algorithm 1 (`Section IV-C`, `main.tex` line 501)

- **Source statement**: Section IV-C (`main.tex` line 501) states that the number of `1`s in the last $T_{\mathrm{P}} - 1$ columns of $\widetilde{\mathbf{A}}_{\mathrm{B}}$ constructed by Algorithm 1 is
  $$
  \left\Vert\left[\widetilde{\mathbf{A}}_{\mathrm{B}}\right]_{:,2:T_{\mathrm{P}}}\right\Vert_{\mathrm{F}}^2 = \Phi - \mathrm{GCD}(T_{\mathrm{P}} - 1, \Phi).
  $$
- **Discrepancy**: Each Euclidean allocation step of quotient $Q$ and block size $b$ writes $Q b$ ones while reducing the sum $R_{\mathrm{row}} + R_{\mathrm{col}}$ by $Q b$, terminating when the nonzero remaining dimension equals $\mathrm{GCD}(T_{\mathrm{P}} - 1, \Phi)$. Consequently, the total number of `1`s in the $(T_{\mathrm{P}} - 1)$-column tail block is $(T_{\mathrm{P}} - 1) + \Phi - \mathrm{GCD}(T_{\mathrm{P}} - 1, \Phi)$, which omits the additive term $T_{\mathrm{P}} - 1$ in the printed formula.
- **Counterexample**: On Figure 2 (`\label{fig:euler}`, $M_{\mathrm{P}} = 12, T_{\mathrm{P}} = 9, \Phi = 3$), the $3 \times 8$ tail matrix contains $10 = 8 + 3 - \mathrm{GCD}(8, 3)$ ones, whereas $\Phi - \mathrm{GCD}(T_{\mathrm{P}} - 1, \Phi) = 3 - 1 = 2$. Formalized in `EuclideanConstruction.lean` as `erratum_alg1_sparsity_formula` and `erratum_alg1_sparsity_strict_gap`.
- **Repaired statement**: `onesCount_alg1Tail_eq`, `alg1Tail_frobenius_sq`, and `tildeAB4_tail_frobenius_sq` in `EuclideanConstruction.lean` prove that the exact count (and squared Frobenius norm) is $(T_{\mathrm{P}} - 1) + \Phi - \mathrm{GCD}(T_{\mathrm{P}} - 1, \Phi)$ for all $T_{\mathrm{P}} \ge 1$ and $\Phi \ge 0$.

### 2. Passive panel count per processing panel in Table I, row 3 (`Section V`, `main.tex` line 543)

- **Source statement**: Table I (`\label{tab:param_dec}`, `main.tex` line 543) lists $N_1 = J$ processing panels and $N_2 = Q_2$ passive panels per processing panel for the Proposition 5 structure (`\eqref{eq:Ab3}` / `\eqref{eq:New_Ab3_form}`).
- **Discrepancy**: In `\eqref{eq:New_Ab3_form}` (`Appendix C`, `main.tex` lines 812–826), each processing panel solves a local system involving $1$ processing filter $\widehat{\mathbf{W}}_1$ together with $(Q_1 + 1) Q_2$ passive panel filters $\widehat{\mathbf{W}}_2, \dots, \widehat{\mathbf{W}}_{(Q_1 + 1) Q_2 + 1}$ (in the uncropped case $J \mid \Phi$). With $N_2 = Q_2$, the tree covers only $1 + J + J Q_2 = M_{\mathrm{P}} - Q_1 \Phi < M_{\mathrm{P}}$ panels whenever $Q_1 \ge 1$ and $\Phi > 0$, leaving $Q_1 \Phi$ panels unaccounted for.
- **Counterexample**: For $M_{\mathrm{P}} = 11, T_{\mathrm{P}} = 7, \Phi = 4$ ($Q_1 = 1, J = 2, Q_2 = 2$), the paper's entry gives $1 + J(1 + Q_2) = 7 < 11 = M_{\mathrm{P}}$ (with $Q_1 \Phi = 4$ panels unaccounted for), whereas $N_2 = (Q_1 + 1) Q_2 = 4$ accounts for all $1 + 2(1 + 4) = 11$ panels and matches the nonzero panel couplings in each decoupled group of `reducedNullMatrix (tildeA3 ℂ 7 4)`. Formalized in `DecentralizedExamples.lean` as `erratum_table1_row3_passive_count`.
- **Repaired statement**: `table1N2_prop5_true` and `table1_prop5_true_panel_conservation` in `DecentralizedExamples.lean` establish the exact passive-panel count $N_2 = (Q_1 + 1) Q_2$ and full panel conservation $1 + J(1 + (Q_1 + 1) Q_2) = M_{\mathrm{P}}$ when $J \mid \Phi$.

### 3. Numerical parameter calculation in Example 2, bullet 2 (`Section VI`, `main.tex` line 609)

- **Source statement**: In Example 2, second bullet (`main.tex` line 609, $M = 64, K = 10, L = 4, M_{\mathrm{P}} = 16$), the text correctly notes $T_{\mathrm{P,min}} = 10$ ($T_{\mathrm{min}} = 40$), but then writes that using Proposition 3 with $T_{\mathrm{P}} = T_{\mathrm{P,min}} + 1 = 25$ gives $T = 100$ (which exceeds $M = 64$), and that setting $T_{\mathrm{P}} = 10$ gives $Q_1 = 2$ and $T = 96$.
- **Discrepancy**: For $M_{\mathrm{P}} = 16, L = 4, T_{\mathrm{P,min}} = 10$, we have $T_{\mathrm{P,min}} + 1 = 11$ (so $\Phi = 5$, $Q_1 = \lfloor 10 / 5 \rfloor = 2$, $K / (1 + Q_1) = 10 / 3 \le 4 = L$, and $T = 11 \times 4 = 44 \le 64$, not $25$ / $100$). At $T_{\mathrm{P}} = 10$ ($\Phi = 6$), $Q_1 = \lfloor 9 / 6 \rfloor = 1$, $J = 3$, and $Q_2 = \lceil 6 / 3 \rceil = 2$: Proposition 3 fails because $K / (1 + Q_1) = 5 > 4 = L$ (achieving $Q_1 = 2$ requires $T_{\mathrm{P}} = 11$, $T = 44$), whereas Proposition 5 achieves $K / (1 + Q_1 + 1/Q_2) = 10 / 2.5 = 4 = L$ directly at $T_{\mathrm{P}} = 10$ ($T = 40$).
- **Counterexample**: Formalized in `DecentralizedExamples.lean` as `erratum_example2_bullet2`.
- **Repaired statement**: `example2_bullet2_corrected` in `DecentralizedExamples.lean` verifies the exact arithmetic for $M = 64, K = 10, L = 4, M_{\mathrm{P}} = 16$, including $T_{\mathrm{P,min}} = 10$, Proposition 3's minimal valid $T_{\mathrm{P}} = T_{\mathrm{P,min}} + 1 = 11$ ($\Phi = 5, Q_1 = 2, K/(1+Q_1) = 10/3 \le 4, T = 44$), and Proposition 5's attainment of $T_{\mathrm{P}} = 10$ ($T = 40$).

### 4. Intermediate full-rank claim in Appendix A (`Appendix A`, `main.tex` line 682)

- **Source statement**: In the proof of Theorem 1 (`Appendix A`, `main.tex` line 682), the text states that for an arbitrary fixed $M \times T$ matrix $\mathbf{A}$ of rank $R_{\mathbf{A}}$ and a randomly chosen $M \times K$ channel matrix $\mathbf{H}$, the $MK \times (K R_{\mathbf{A}} + M L)$ block matrix $[\mathbf{C} \; -(\mathbf{H}^{\mathrm{T}} \otimes \mathbf{I}_M) \widetilde{\mathbf{I}}_{\mathbf{W}}]$ has full rank $\min(M K, K R_{\mathbf{A}} + M L)$ with probability $1$.
- **Discrepancy**: When the column space of $\mathbf{A}$ is concentrated on a subset of panels, columns of $-(\mathbf{H}^{\mathrm{T}} \otimes \mathbf{I}_M) \widetilde{\mathbf{I}}_{\mathbf{W}}$ supported on those panels already lie inside the column space of $\mathbf{I}_K \otimes \mathbf{A}$ for every $\mathbf{H}$, causing a deterministic rank drop independent of $\mathbf{H}$.
- **Counterexample**: For $M = 4, L = 1, T = 2, K = 2$ ($M \ge T \ge K \ge L \ge 1$) and $\mathbf{A} = [\mathbf{I}_2; \mathbf{0}_{2 \times 2}]$ ($R_{\mathbf{A}} = 2$), $\min(M K, K R_{\mathbf{A}} + M L) = \min(8, 8) = 8$, yet `waxVecMat A H` has rank at most $6 < 8$ for **every** $\mathbf{H} \in \mathbb{C}^{4 \times 2}$. Formalized in `EquivalentFormulation.lean` as `erratum_appendixA_waxVecMat_rank`.
- **Repaired proof**: Theorem 1 itself remains unconditionally true for every deterministic combining matrix $\mathbf{A}$. In `EquivalentFormulation.lean`, `ae_not_hasWAXDecomp_of_not_bound`, `thm_wax_conv`, and `thm_wax_conv_of_isValidWAXCombining` prove Theorem 1 directly without the intermediate rank hypothesis, by normalizing a nonzero entry of $\mathbf{W}$ to $1$ and applying additive-Haar measure nullity of low-dimensional smooth images.
