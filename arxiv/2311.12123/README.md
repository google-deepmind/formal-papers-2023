# Simplifying the Type $A$ Argyres--Douglas Landscape (`arXiv:2311.12123v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Christopher Beem, Mario Martone, Matteo Sacchi, Palash Singh, and Jake Stedman, *Simplifying the Type $A$ Argyres--Douglas Landscape* (`arXiv:2311.12123v2`), inside `namespace Papers.arxiv_2311_12123` exported via [Papers/arxiv_2311_12123/](Papers/arxiv_2311_12123/).

## Scope & Carriers

- All modules compile without `sorry` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) only, with zero extra or custom axioms.
- Canonical shared carriers from `Mathlib`, `TauCeti`, and `PaperLib` are used directly (`Nat.Partition`, `Nat.Partition.conjugate`, `YoungDiagram`, `YoungDiagram.boxComplement`, `LieAlgebra.SpecialLinear.sl`, `Matrix.SpecialLinearGroup`, `diagonalCartan`, `TauCeti.Nat.Partition.Dominates`, `TauCeti.Algebra.Lie.GeneralLinear.NilpotentOrbit`, `TauCeti.Algebra.Lie.Sl2.ClebschGordan`, `TauCeti.Algebra.Lie.Sl2.SlodowySlice.Basic`, `PaperLib.Algebra.Lie.DynkinIndex`, `Quiver`, `TauCeti.LineQuiver`, `Quiver.nakajimaExpectedDim`, `TauCeti.AugmentedQuiver`, `PaperLib.Algebra.Vertex.Affine`).
- Eleven source-statement discrepancies in `mainv2.tex` (`arXiv:2311.12123v2`) are formally disproved on intended-domain witnesses under standard Lean axioms and repaired with all downstream claims proved in full; see `## Formalization Notes` below.
- All diagrammatic TikZ quiver and brane constructions in `mainv2.tex` (Sections 2.4, 3.3, 4.2, 4.3, and Appendix A) are translated directly into formal Lean 4 definitions and verified algebraically and combinatorially (`arXiv:2311.12123` contains no raster or PDF figures).

## Module Map

- [Papers/arxiv_2311_12123/](Papers/arxiv_2311_12123/): Root export module importing all 12 submodules.
- [IrregularHitchin.lean](Papers/arxiv_2311_12123/IrregularHitchin.lean): Irregular Hitchin parameter datum `IrregularHitchinDatum` (`n, m, k, b, q, p`), Type IIB quasi-homogeneous hypersurface scaling weights (`typeIEmptyWeights`, `typeIIEmptyWeights`, `typeIIEmptyBWeights`, `typeIMaximalWeights`, `typeIIMaximalWeights`), Appendix B notation dictionary (`fromCDZG`, `WangXieLabel`, `fromXieGeneral`, `fromCecottiIN`, `fromA1DN`), and concrete domain datum witnesses (`witness644`, `witness866`, `witness345`, `witness424`, `witness424_spec`).
- [IrregularGrading.lean](Papers/arxiv_2311_12123/IrregularGrading.lean): Primitive root grading phase (`gradingPhase`), block-cycle permutation (`blockCyclePerm`, `IrregularHitchinDatum.cyclePerm`, `orderOf_cyclePerm`), inner $\mathbb{Z}/n\mathbb{Z}$-grading automorphisms of $\mathfrak{sl}_N(\mathbb{C})$ (`permConjAut`, `gradingConjAut`), graded Cartan coefficient matrices (`gradedCartanCoeff`, `gradedCartanSl`, `gradedCartanSlOfNotDvd`), eigenvalue and converse characterization theorems (`gradingConjAut_gradedCartanSl`, `exists_gradedCartanCoeff_of_mem_diagonalCartan_of_eigen`), and grading/Cartan witnesses (`witness644_spec`, `witness644Leading`, `witness644Leading_spec`, `witness866_spec`, `witness345_spec`, `witness424_unramified_traceless`).
- [CoulombSpectrum.lean](Papers/arxiv_2311_12123/CoulombSpectrum.lean): Gaiotto pole orders `poleOrder`, partial box counts `boxesUpToCol`, Newton polygon Coulomb branch scaling-dimension multiset `coulombSpectrum` and equivalence `coulombSpectrum_eq_newtonPolygon`, rank/coupling counts, conformality consistency, and dominance monotonicity (`coulombSpectrum_le_of_dominates`).
- [CentralCharges.lean](Papers/arxiv_2311_12123/CentralCharges.lean): Regular/irregular flavour ranks (`manifestFlavourRank`), UV/IR conformal and flavour central charges (`cCentralChargeUV`, `aCentralChargeUV`, `cCentralChargeIR`, `aCentralChargeIR`, `flavourCentralChargeIR`), Shapere--Tachikawa combination, $\mathfrak{sl}_2$ Clebsch--Gordan + Dynkin-index derivation of $k_{\mathfrak{su}(l_\alpha)}^{\mathrm{NG}}$, Kleinian Slodowy-slice dimension (`finrank_kleinian_slodowy_slice`), decoupled free hypermultiplet count `hFreeFormula`, benchmarks on Examples 1--6, and source-statement counterexamples/repairs for `mainv2.tex:264`, `mainv2.tex:440`, and `mainv2.tex:3108`.
- [Quiver3d.lean](Papers/arxiv_2311_12123/Quiver3d.lean): Appendix A linear quivers $T_\rho^\sigma(\mathfrak{su}(N))$ on `TauCeti.LineQuiver` (`two_mul_titsForm_lineQuiver`, `tRhoSigmaGaugeInt`, `tRhoSigmaFlavor`, Nakajima expected Higgs/Coulomb dimensions, nilpotent-orbit dimension bridge, Crawley--Boevey augmentation, `tRhoSigma_mirror_dims`), Section 3.3 node balance and Gaiotto--Witten ugly duality (`uglyDuality_dims`), Section 2.4.1 general 3d mirror quivers (`mirrorQuiverGt`, `mirrorQuiverLt`), Section 2.4.2 Type I direct 3d reductions (`typeI3dRedPartition`, `typeI3dRedQuiverGt`, `typeI3dRedQuiverLt`), and source-statement counterexamples/repairs for `mainv2.tex:703`, `mainv2.tex:3194`, and `mainv2.tex:3234`.
- [TypeIVOA.lean](Papers/arxiv_2311_12123/TypeIVOA.lean): Box complementation (`complementPartition`, `complementPartitionWithZeros`, `ofPartition_complementPartition_eq_boxComplement`), column addition (`addFullCols`), boundary-admissible affine VOAs on $\mathfrak{sl}_N(\mathbb{C})$ (`typeIAffineVOA`), associated variety orbit $\mathbb{O}_q$ and Slodowy un-Higgsability, $\mathcal{W}_{1+\infty}(\kappa, n; N)$ truncation curves and double truncations (`wInfDuality`, `doubleTruncationKappa`), and source-statement counterexamples/repairs for `mainv2.tex:1430`, `mainv2.tex:1451`, and `mainv2.tex:1453`.
- [TypeIClosedForms.lean](Papers/arxiv_2311_12123/TypeIClosedForms.lean): Exact Type I closed-form Coulomb rank `adRank_typeI_ones`, UV/IR $(c, a)$ formulas (`cCentralChargeUV_typeI_eq`, `c_sub_a_UV_typeI`, `c_sub_a_IR_typeI`), $\widetilde{Y}$ gauging partition construction (`gaugingTopPartition`, `gaugingBotPartition`, `rGauge`, `yTildeZeroCount`), vector/hypermultiplet invariants, and $\alpha = 1$ Type I IR flavour central charge formula.
- [TypeIGauging.lean](Papers/arxiv_2311_12123/TypeIGauging.lean): General non-coprime Type I gauging decomposition (`eq:typeIwEMD`): unconditional beta-function cancellation (`gauging_beta_cancellation`), Coulomb branch spectrum and $(c, a)$ conservation (`gauging_coulombSpectrum_eq`, `gauging_cCentralCharge_eq`, `gauging_aCentralCharge_eq`), $m$-step recursion (`rGaugeStep`, `iterGaugingBotParts`), and non-coprime un-Higgsability.
- [TypeIEquivalences.lean](Papers/arxiv_2311_12123/TypeIEquivalences.lean): Unconditional box-complementation and column-addition equivalences (`coulombSpectrum_complementPartition`, `cCentralChargeIR_complementPartition`, `aCentralChargeIR_complementPartition`, `flavourCentralChargeIR_complementPartition`, `flavourCentralChargeIR_addFullCols_self`), principal specializations (`equiv_iso1_emptyPuncture`, `equiv_iso2full_maximalPuncture`, `equiv_isospecialcaseXie`), 3d reduction matches (`typeI3dRed_isoql_3d_match`, `typeI3dRed_iso2full_3d_match`), and recoveries of `eq:TypeISU2Equiv`, `eq:isopl`, and `eq:isoconj` from gauging.
- [TypeIGaugingExamples.lean](Papers/arxiv_2311_12123/TypeIGaugingExamples.lean): Explicit gauging, central charge, beta cancellation, Coulomb branch spectrum, and 3d reduction proofs for Examples 1--4 (`example1_gauging`--`example4_extra_gauging`, `example1_3d_reduction`--`example3_3d_reduction`) and the diagrammatic two-step gauging decomposition of $D_9(\mathfrak{sl}_{30}, [8, 6, 5^2, 3, 1^3])$.
- [LandscapeReduction.lean](Papers/arxiv_2311_12123/LandscapeReduction.lean): Section 4.1 general landscape reduction $D_p^b(\mathfrak{sl}_N, [Y]) \cong D_p(\mathfrak{sl}_{(N-b)p+b}, [(p-1)^{N-b}, Y]) \otimes H_{\mathrm{free}}$ (`coulombSpectrum_landscapeReduction`, `manifestFlavourRank_landscapeReduction`, `flavourCentralChargeIR_higgsPartitionR1_of_le`, `flavourCentralChargeIR_higgsPartitionR1_pred`, `flavourCentralChargeIR_higgsPartitionR1_add_free`), exact Type II ($b = N - 1$) UV/IR $(c, a)$ equivalences (`cCentralChargeIR_typeII_eq`, `aCentralChargeIR_typeII_eq`), and empty-puncture chain (`equiv_typeII_emptyPuncture`).
- [LandscapeMirrors.lean](Papers/arxiv_2311_12123/LandscapeMirrors.lean): Sections 4.2 and 4.3 (`example5_landscape`, `example6_landscape`), 3d mirror inverted quiver subtraction for both $p > b$ (`mirror_subtraction_gt`) and $p < b$ (`mirror_subtraction_lt`), and source-statement counterexamples/repairs for `mainv2.tex:2828` and `mainv2.tex:2959`.

## Formalization Notes

The following eleven source-statement discrepancies in `mainv2.tex` (`arXiv:2311.12123v2`) are formally disproved on non-vacuous intended-domain witnesses under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and repaired alongside all downstream results:

1. **Type II empty-puncture $\mathbb{C}^4$ hypersurface exponent** (`mainv2.tex:264`, `eq:hypersurfN`, `arXiv:2311.12123v2`):
   - **Printed statement**: $D_p^{N-1}(\mathfrak{sl}_N, [N])$ is assigned $W(w, t, x, z) = t w + x^N + x z^{p - N} = 0$.
   - **Counterexample (`Papers.arxiv_2311_12123.erratum_L264_typeII_hypersurface_counterexample`)**: On $D_4^2(\mathfrak{sl}_3, [3])$ ($p = 4, N = 3, b = 2$), `typeIIEmptyWeights 3 4` yields $\Delta[z] = 2/3 \neq 1/2 = (N - 1)/p$.
   - **Sharp repair**: Replacing the exponent by $p - (N - 1)$ (`typeIIEmptyBWeights N p`) yields $\Delta[x] = (p - (N - 1))/p$ and $\Delta[z] = (N - 1)/p$ for all $N > 1$, $p > N - 1$ (`typeIIEmptyBWeights_scaling_eq`).

2. **Sign of $2\,n_{\mathrm{NG}}$ in $\mathfrak{u}(1)_r$ anomaly matching** (`mainv2.tex:440`, `subsubsec:IR_anomaly_matching`, `arXiv:2311.12123v2`):
   - **Printed statement**: $48(a^{\mathrm{UV}} - c^{\mathrm{UV}}) = 48(a^{\mathrm{IR}} - c^{\mathrm{IR}}) + 2(\#\text{ of Nambu--Goldstone modes})$.
   - **Counterexample (`Papers.arxiv_2311_12123.erratum_L440_sign_counterexample`)**: On Example 2 ($D_6(\mathfrak{sl}_4, [3, 1])$, where $n_{\mathrm{NG}} = 5$), the left-hand side equals $-14$ whereas $48(a^{\mathrm{IR}} - c^{\mathrm{IR}}) + 2 n_{\mathrm{NG}} = 6 \neq -14$.
   - **Sharp repair**: Since $a_{\mathrm{free}} - c_{\mathrm{free}} = -1/24$, the coefficient is $-2\,n_{\mathrm{NG}}$ (`anomalyMatching_repaired`).

3. **Tail A--Tail B junction vertex for $p < b$** (`mainv2.tex:703`, step 4 of `subsubsec:AD3dmirrgen`, `arXiv:2311.12123v2`):
   - **Printed statement**: Step 4 instructs joining the $\mathfrak{u}(N - \nu - 1)$ node of Tail A to $\mathfrak{u}(\mu(p - 1) + N - n m)$ of Tail B.
   - **Counterexample (`Papers.arxiv_2311_12123.erratum_L703_tailA_junction_counterexample`)**: On $D_3^5(\mathfrak{sl}_6, [1^6])$ ($m = 1, q = 3, n = 5, \mu = 1, \nu = 2$), joining at $\mathfrak{u}(3)$ gives $N_f(4) = 5 < 8$ (bad node) and $N_f(3) = 9 \neq 6$ (unbalanced).
   - **Sharp repair**: Joining at $\mathfrak{u}(N - \mu - 1)$ (as in `fig:3dmirrnkn` at `mainv2.tex:715` and used at `mainv2.tex:763`) makes all Tail A nodes balanced (`mirrorQuiverLt_tailA_balanced`).

4. **Rectangular $\mathcal{W}$-algebra target rank $q l - N$ vs $q N - N$** (`mainv2.tex:1430`, `subsec:VOAtypeI`, `arXiv:2311.12123v2`):
   - **Printed statement**: $V_{-N + N/q}(\mathfrak{sl}_N) = \mathcal{W}^{-(ql - N) + \frac{ql - N}{q}}(\mathfrak{sl}_{ql - N}, f_{[(q-1)^N]})$.
   - **Counterexample (`Papers.arxiv_2311_12123.erratum_L1430_ql_vs_qN_counterexample`)**: For $(q, N, l) = (5, 2, 1)$, $[(q - 1)^N] = [4^2]$ has sum $8 \neq 5 \cdot 1 - 2 = 3$ and level $-32/5 \neq -12/5$; universally $ql - N = (q - 1)N \iff l = N$.
   - **Sharp repair**: Replacing $l$ by $N$ gives rank $qN - N = (q - 1)N$, matching `eq:conjugation_duality` (`mainv2.tex:1422`) at $L = N$.

5. **Swapped coordinates in $\mathcal{W}_{1+\infty}(\kappa, n; N)$ duality map** (`mainv2.tex:1451`, `subsec:VOAtypeI`, `arXiv:2311.12123v2`):
   - **Printed statement**: $(n, \kappa) \leftrightarrow (-N - \kappa, -n\kappa / (N + \kappa))$.
   - **Counterexample (`Papers.arxiv_2311_12123.erratum_L1451_swapped_duality_counterexample`)**: At $(N, n, \kappa) = (2, 3, 1)$, the literal $(n, \kappa) \mapsto (-N - \kappa, -n\kappa/(N+\kappa))$ map is not involutive and fails to map Curve 1 ($\alpha = 3$) to Curve 2 ($\beta = 3$).
   - **Sharp repair**: Acting on $(\kappa, n)$ via $(\kappa, n) \mapsto (-N - \kappa, -n\kappa / (N + \kappa))$ (`wInfDuality`) is involutive (`wInfDuality_involutive`) and exchanges Curve 1 and Curve 2 (`wInfDuality_swaps_truncationCurves`).

6. **Double-truncation denominator $M_2 + N$ vs $M_1 + M_2$** (`mainv2.tex:1453`, `subsec:VOAtypeI`, `arXiv:2311.12123v2`):
   - **Printed statement**: $\kappa = -\frac{M_2 N}{M_2 + N}$ at the intersection of Curve 1 ($n = M_1$) and Curve 2 ($\beta = M_2$).
   - **Counterexample (`Papers.arxiv_2311_12123.erratum_L1453_double_truncation_denom_counterexample`)**: For $(N, M_1, M_2) = (2, 3, 1)$, $\kappa_{\mathrm{lit}} = -2/3$ fails Curve 2 and gives Curve-1 level $-14/3 \neq -9/2$.
   - **Sharp repair**: Setting $\kappa^\ast = -\frac{M_2 N}{M_1 + M_2}$ (`doubleTruncationKappa`) places $(\kappa^\ast, M_1)$ on both curves (`doubleTruncation_mem_both_curves`) and matches `mainv2.tex:1456--1457` (`doubleTruncation_curve1_level`, `doubleTruncation_curve2_level`).

7. **Plateau multiplicity $N - 1$ times vs $N$ times in subtracted quiver** (`mainv2.tex:2828`, `eq:subquiver`, `arXiv:2311.12123v2`):
   - **Printed statement**: The underbrace on the left-side plateau of rank $(N - nm)(p - 2)$ in `eq:subquiver` reads $N - 1$ times, giving total node count $((N - b)(p - 2) - 1) + (N - 1) + (N - b) = N' - 2$.
   - **Counterexample (`Papers.arxiv_2311_12123.erratum_L2828_subquiver_length_counterexample`)**: Gives $5 \neq 6$ nodes on Example 5 (`mainv2.tex:2589`) and $8 \neq 9$ nodes on Example 6 (`mainv2.tex:2789`), and $N' - 2 \neq N' - 1$ for all $p > 2, b < N$.
   - **Sharp repair**: Replacing $N - 1$ times by $N$ times (as in `mainv2.tex:2901` and Examples 5--6) restores exact length $N' - 1$ (`mirror_subtraction_gt`, `mirror_subtraction_lt`).

8. **Copy-pasted $p > b$ parameter expressions in $p < b$ mirror subtraction** (`mainv2.tex:2959`, `subsec:iso3dmatch`, `arXiv:2311.12123v2`):
   - **Printed statement**: States $\nu' = n$, $(N' + k')/m - \nu' = k$, and $q = n + k$ inside `The case p < b`.
   - **Counterexample (`Papers.arxiv_2311_12123.erratum_L2959_mirror_lt_params_counterexample`)**: On Example 5 (`witness345`, $p = 3 < 4 = b, N = 5, n = 4, m = 1, q = 3, k = -1$), $N' = 7$ and $k' = -4$ give $\nu' = 1 \neq 4 = n$ and $(N' + k')/m - \nu' = 2 \neq -1 = k$.
   - **Sharp repair**: As stated in `eq:befsub2` (`mainv2.tex:2917`), $\nu' = n \bmod q = \nu$ and $(N' + k')/m - \nu' = q - \nu' = q - \nu$ (`mirror_subtraction_lt`).

9. **Missing $|i - p + 1|$ in $H_{\mathrm{free}}$ summation** (`mainv2.tex:3108`, `subsec:isofree`, `arXiv:2311.12123v2`):
   - **Printed statement**: The middle line writes $\frac{2pi - 3i - p + 1}{4} \times 2(N - b)\,l_i$ in place of $n_{p-1, i}$ from `eq:GBinL` (`mainv2.tex:3056`), omitting $+|i - p + 1|$ in the numerator.
   - **Counterexample (`Papers.arxiv_2311_12123.erratum_L3108_missing_abs_counterexample`)**: For $(p, b, N, [Y]) = (3, 1, 3, [3])$, the literal sum gives $1 \neq 2 = H_{\mathrm{free}}$.
   - **Sharp repair**: Restoring $+|i - p + 1|$ recovers `hFreeFormula p b N Y` for all $p \ge 2$ (`hFreeFormula_eq_ngPairCount_diff`).

10. **Reversed dominance condition $\sigma^T < \rho$ for goodness of $T_\rho^\sigma(\mathfrak{su}(N))$** (`mainv2.tex:3194`, `app:Trhosigma`, `arXiv:2311.12123v2`):
    - **Printed statement**: States that $T_\rho^\sigma(\mathfrak{su}(N))$ is good when $\sigma^T < \rho$.
    - **Counterexample (`Papers.arxiv_2311_12123.erratum_L3194_dominance_order_counterexample`)**: For $N = 3, \rho = [2, 1], \sigma = [3]$, $\sigma^T = [1^3]$ strictly satisfies $\sigma^T <_{\mathrm{dom}} \rho$, yet gauge node $N_1 = -1 < 0$.
    - **Sharp repair**: Goodness (nonnegative gauge ranks) holds iff $\rho \le_{\mathrm{dom}} \sigma^T$ (`tRhoSigmaGaugeInt_nonneg_iff_dominates`, with `σ.conjugate.StrictlyDominates ρ` giving strictly positive ranks in `exists_tRhoSigmaGaugeInt_pos_of_strictlyDominates`).

11. **Group vs Lie algebra in nilpotent cone of $\mathfrak{sl}_N$** (`mainv2.tex:3234`, `app:Trhosigma`, `arXiv:2311.12123v2`):
    - **Printed statement**: $\mathcal{N}_{\mathfrak{sl}_N} = \{M \in SL(N, \mathbb{C}) \mid M^N = 0\}$.
    - **Counterexample (`Papers.arxiv_2311_12123.erratum_L3234_nilpotentCone_SL_empty`)**: For every $N \ge 1$, every $M \in SL(N, \mathbb{C})$ satisfies $\det(M^N) = (\det M)^N = 1 \neq 0$, so the set is empty.
    - **Sharp repair**: Replacing $SL(N, \mathbb{C})$ by $\mathfrak{sl}_N(\mathbb{C})$ yields the nilpotent cone `slNilpotentCone N`, which contains the principal Jordan block for all $N \ge 2$ (`slNilpotentCone_exists_principal`).

## Source & Attribution

- **Title**: *Simplifying the Type $A$ Argyres--Douglas Landscape*
- **Authors / Creators**: Christopher Beem, Mario Martone, Matteo Sacchi, Palash Singh, Jake Stedman
- **Source & Identifier**: [`arXiv:2311.12123v2`](https://arxiv.org/abs/2311.12123) (`https://arxiv.org/abs/2311.12123`)
- **Copyright**: Copyright © 2023 Christopher Beem, Mario Martone, Matteo Sacchi, Palash Singh, Jake Stedman (retained under CC BY 4.0).
- **License**: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) (Creative Commons Attribution 4.0 International; full legal code at <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Warranty Disclaimer**: As provided under CC BY 4.0 Section 5, the original work and this adaptation are provided as-is, without warranties or representations of any kind.
- **Adaptation Notice & Non-Endorsement**: This Lean 4 formalization and accompanying documentation (`Papers/arxiv_2311_12123/`) constitute an AI-generated adaptation translating and verifying the mathematical statements and proofs of `arXiv:2311.12123v2`, including formal counterexamples and sharp repairs documented under `## Formalization Notes`. No endorsement by the original authors is implied.
