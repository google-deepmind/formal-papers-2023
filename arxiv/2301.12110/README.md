# Free Fermionic Schur Functions (`arXiv:2301.12110`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Free fermionic Schur functions*
- **Author(s)**: Slava Naprienko
- **Copyright**: Copyright © 2024 Slava Naprienko (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.12110 (`arXiv:2301.12110v3`); DOI: https://doi.org/10.1016/j.aim.2023.109413; *Advances in Mathematics* (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of every compiled definition, lemma, proposition, theorem, corollary, and main example in `ffschur.tex` (Sections 2–5 and Appendix A), proved entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms.

All declarations live strictly inside `namespace Papers.arxiv_2301_12110` under [`Papers/arxiv_2301_12110/`](Papers/arxiv_2301_12110/). The formalization builds directly on canonical shared carriers:
- `YoungDiagram` (`Mathlib.Combinatorics.Young.YoungDiagram`),
- `YoungDiagram.shiftedBetaSet` and `Abacus.IsMayaSet` (`PaperLib.Combinatorics.Young.Abacus`),
- `YoungDiagram.frobeniusArm`, `YoungDiagram.frobeniusLeg`, `YoungDiagram.durfee` (`PaperLib.Combinatorics.Young.FrobeniusSymbol`),
- `TauCeti.det_totalPathWeight_eq_sum_nonIntersecting_id` (`PaperLib.Combinatorics.Network.GesselViennot`),
- `Matrix.det_submatrix_comp_inr_eq_sign_mul_det_submatrix_comp_inl_of_det_eq_one` (`TauCeti.LinearAlgebra.Matrix.Determinant.ComplementaryMinor`), and
- `TauCeti.skewSchurPoly` (`TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Skew`).

Verified typographical and algebraic discrepancies in the source LaTeX are cataloged in [Formalization Notes](#formalization-notes) with compiling counterexamples in [`Errata.lean`](Papers/arxiv_2301_12110/Errata.lean).

## Module Layout

| Module | Paper Sections | Key Formalized Results |
| :--- | :--- | :--- |
| `Defs.lean` | §2, §3.1–3.2 | Shifted & double-shifted powers, six-vertex & dual six-vertex weights, $R$-matrices, row transfer operators, grid partition functions, `lem:vanishing` (`opA_cancel_ne`, `opA_cancel_eq`, `dualOpA_cancel_ne`, `dualOpA_cancel_eq`) |
| `YangBaxter.lean` | §3.3 | Refined Yang–Baxter equations, $R$-matrix inverses, $(E, E')$ algebra, `thm:refinedstartriangle`, multi-column star-triangle, `lem:ybmonodromy`, `lem:operatorrelations`, mixed YBE, `lem:dualybmonodromy`, Prop L836, `lem:finiteoperatorcauchy` |
| `LGV.lean` | Appendix A (`sec:lgvforsv`) | Free-fermionic six-vertex acyclic network, path-state bijection, order preservation, `lem:svlgv` (`sv_lgv`, `sv_lgv_unnormalized`, `sv_lgv_top_bot_unnormalized`) |
| `PartitionFunctions.lean` | §3.4 | `lem:vandermondetype`, Remark L932, `lem:determinantfortype2`, `thm:dwbc`, `lem:bereleregevf`, `lem:boxvalue`, `eq:geomprog` |
| `MayaRibbons.lean` | §4, §4.2 | Maya/$\beta$-set bridge, horizontal-edge forcing, finite-window stabilization, infinite operators `infOpA`/`infOpAHat`, `lem:ribbonmaya`, vanishing outside ribbon strips (Lemma L1553), diagonal values (`lem:operatoremptydiagram`) |
| `RibbonWeights.lean` | §4.2, §5 intro | Explicit ribbon weights (`lem:operatorexplicitrow`, `eq:dualribbonweight`), weight duality (`lem:weightduality`), `ffSchur`, `dualFFSchur`, finite-grid representations (`ffSchur_eq_finNormGrid`, `dualFFSchur_eq_finNormGrid`) |
| `SchurProperties.lean` | §4.1, §5.1–5.3 | `lem:operatorrelationsforinfa`, diagonal/one-row/`(4,2,2)/(1,1)` examples, branching rules (`lem:branching`), combinatorial ribbon formula, supersymmetry (`lem:supersymmetry`), $t$-factorization (Prop L1860), duality (`lem:duality`) |
| `Degenerations.lean` | §5.1 | Hook evaluation (Example L1682), horizontal strips & telescoping, all six degenerations of `thm:degenerations` (including equality with `TauCeti.skewSchurPoly`) |
| `OperatorCauchy.lean` | §4.1 | Algebraic boundary-vanishing operator Cauchy identity (`thm:operatorcauchy`) and multi-variable iterated operator Cauchy identity (finite-box and `tsum` forms) |
| `Cauchy.lean` | §4.1 Remark, §5.3 | Analytic convergence criterion (Remark L1427), skew Cauchy identity (`lem:skewcauchy`), Corollary L1928, Berele–Regev Cauchy identity (`thm:cauchy`), hook generating series (`lem:genseriesforhooks`), single-box example (`ex:p0q0`), complete/elementary generating series (`lem:genseriesforhande`) |
| `Determinants.lean` | §5.2 | Normalized Schur functions, Theorem 5.6(1) Jacobi–Trudi (`jacobi_trudi`, `jacobi_trudi_unitNorm`, `jacobi_trudi_straight`), Theorem 5.6(2) Nägelsbach–Kostka (`nagelsbach_kostka_unitNorm`, `nagelsbach_kostka_straight`, `nagelsbach_kostka_norm`) |
| `WeylBox.lean` | §5.2 | Theorem 5.6(3) Giambelli (`giambelli`), Theorem 5.6(4) Lascoux–Pragacz Ribbon (`lascoux_pragacz_ribbon`), Vandermonde determinant (`altDet_rho`, Prop L1822), Weyl determinant formula (`weyl_det_formula`, Thm L1832), box specialization (`ffSchur_boxDiagram`, `normFFSchur_boxDiagram`, Prop L1871) |
| `Errata.lean` | Errata | Compiling rational counterexamples verifying source statement discrepancies |

## Formalization Notes

The following discrepancies were identified in `ffschur.tex` during formalization. Each theorem in `Papers/arxiv_2301_12110/` formalizes the mathematically valid statement, and key counterexamples to the printed formulas are machine-checked in [`Errata.lean`](Papers/arxiv_2301_12110/Errata.lean).

1. **§3.1 (L483, row transfer operator $B$)**: The text prints $\langle e_1 \otimes v \mid \cdots \mid w \otimes e_0 \rangle$ for $B(x,y)$ instead of $\langle e_0 \otimes v \mid \cdots \mid w \otimes e_1 \rangle$ (swapping the horizontal boundary convention relative to Figure `fig:rowtransferoperators` and the monodromy matrix $M(x,y)$). Formalized in `Defs.opB` with `(false, true)`.
2. **§3.3 (L706–741, Remark on $R^1, R^2, E, E'$)**:
   - The $R^2$ formula writes $(x + y_2) I_4$ instead of $(x_2 + y_2) I_4$.
   - The matrix $E'$ prints $E'_{(0,0),(0,0)} = 1$ instead of $0$, which breaks both the $R^2$ decomposition and the relation $E E' = E'$.
   - Minor index typos in the displayed relations at L729, L732, L735.
   Formalized with the corrected matrices and relations in `YangBaxter.lean`.
3. **§3.3 (L767, L769, L828, $\check{R}$ and Kronecker product convention)**: With row-major non-commutative Kronecker product $M_1 \otimes M_2$, the monodromy Yang–Baxter equation requires $P R P$ (or matching tensor ordering) rather than $R P$ as printed. Formalized explicitly in `YangBaxter.monodromy_ybe_*`.
4. **§3.4 (L899, L925, inner product indices)**: Both `lem:determinantfortype2` and `lem:vandermondetype` write $a_j, b_j$ inside $\prod_{k=1}^{n-j} (x_i - a_j)$ and $\prod_{k=1}^{n-j+1} (1 - b_j x_i)$ instead of $a_k, b_k$. Formalized with $a_k, b_k$ in `PartitionFunctions.lean`.
5. **§3.4 (L1033, `lem:boxvalue`)**: The displayed value of $Z^{BR}_{\rho_n,\rho_n}$ omits the diagonal factor $\prod_{i=1}^n (1 - a'_i b'_i)$. Formalized with the exact factor in `PartitionFunctions.boxValue_partitionFn`; counterexample in `Errata.erratum_boxvalue_omits_diagonal_factor`.
6. **§3.4 (L1190, `eq:geomprog`)**: The RHS numerator prints $(z; b)^{m+1}$ instead of $(z; a)^{m+1}$. Formalized with $(z; a)^{m+1}$ in `PartitionFunctions.doubleFactorial_geomProg`; counterexample in `Errata.erratum_geomprog_printed_rhs_ne`.
7. **§4 (L1359, L1361, infinite operator normalizations)**:
   - L1359 prints $(x; b)^m = \prod_{k=1}^m (1 - b_k x)$ instead of $(x \mid b)^m = \prod_{k=1}^m (x - b_k)$ in the denominator of $\widehat{\mathcal{B}}(x, y)$, which fails to cancel the far-right vertex weight $\widehat{b}_2 = x - b_k$ and fails to stabilize as $m \to \infty$ (`MayaRibbons.finNormOpBHat`; counterexample `Errata.erratum_finNormOpBHat_fails_stabilize`).
   - L1361 prints $(x \mid a)^m (y \mid a')^m$ instead of $(y \mid a')^n (x \mid a)^m$ in the denominator of $\mathcal{D}(x, y)$ (`MayaRibbons.finNormOpD`).
8. **§4.1 (L1399, L1423, `thm:operatorcauchy`)**:
   - The dual factors in the algebraic vanishing condition are inverted/swapped relative to the boundary vertex weights; the true single-variable condition is $(y - a'_N)(w - b'_N) = 0$ and $(x - a_M)(z - b_M) = 0$ (equivalently $\frac{y - a'_N}{1 - b'_N y}\frac{w - b'_N}{1 - a'_N w} = 0$ and $\frac{x - a_M}{1 - b_M x}\frac{z - b_M}{1 - a_M z} = 0$).
   - For multi-variable $n \ge 2$ or $m \ge 2$ (L1423), vanishing at a single shared column $(k, l)$ does not force termination; the exact algebraic condition is consecutive-column vanishing (`OperatorCauchy.operator_cauchy_iterated_tsum`).
   - In Remark L1427–1438, having infinitely many factors bounded by $1 - \varepsilon$ requires the remaining factors to stay bounded (e.g., $\le 1$) for the product to tend to $0$ (`Cauchy.tendsto_shiftedPow_ratio_of_infinite`).
9. **§4.2 (L1563, `lem:operatoremptydiagram`)**: The statement prints $\mu$ instead of $\lambda$ in the product, and the term-by-term pairing with $\mathbb{Z}_{\le 0}$ stabilizes at charge $c = 0$; general charge $c$ is expressed over the finite symmetric-difference cutoff sets `Abacus.mayaCutoffFinset` (`MayaRibbons.infOpA_diag`, `MayaRibbons.infOpA_diag_zero`).
10. **§4.2 (L1602, `eq:dualribbonweight`, and L1619, `lem:weightduality`)**:
    - L1602 duplicates the numerator on the LHS denominator instead of $\langle \lambda; c \mid \widehat{\mathcal{A}} \mid \lambda; c \rangle$.
    - L1619 omits the parameter/variable swaps $(a, b) \mapsto (b', a')$ and $(x, y) \mapsto (y, x)$ (which are stated correctly in `lem:duality` at L1891).
    Formalized cleanly in `RibbonWeights.infOpAHat_div_diag_eq_prod_dualRibbonWeight` and `RibbonWeights.infOpA_duality`.
11. **§5.1 (L1668, L1685, L1716)**:
    - L1668: $s_{(1,1)/(1,1);a,b}(x, y)$ prints denominator $1 + b_1 y$ instead of $1 - b_1 x$ (`SchurProperties.ffSchur_example_self`; counterexample `Errata.erratum_example_422_11_diag_ne`).
    - L1685: the hook formula prints $(y \mid a, b)^q$ instead of $(y \mid a', b')^q$ (`Degenerations.ffSchur_one_hook`; counterexample `Errata.erratum_hook_example_uses_dual_seq`).
    - L1716 / L1721 (`thm:degenerations`(3)): prints $y_i = a_i$, whereas straight-shape factorial Schur functions require $y_i = a'_i = -a_{-i+1}$ (matching §5.2 L1834–1836; `Degenerations.ffSchur_factorial_eq_zero_of_lt_colLen`).
12. **§5.2 (L1778, L1790, L1819, L1841, L1863, L1874)**:
    - L1778 / L1805 / L1809: the normalization factor is inverted; matching the LGV determinant and Jacobi–Trudi (L1786) requires $\prod_{i=1}^n \prod_{j=1}^d \frac{1 + b_{-j+1} y_i}{1 - b_{-j+1} x_i}$ (`Determinants.normFactor`; counterexample disproving the printed Jacobi–Trudi formula in `Errata.erratum_normFactor_inverted`).
    - L1790 (Theorem 5.6(2), Nägelsbach–Kostka): prints $\lambda_i - \mu_j$ instead of $\lambda'_i - \mu'_j$; Macdonald's ninth variation holds directly for the unitriangular normalization $\bar{s}_{\lambda/\mu} = s_{\lambda/\mu}/s_{\mu/\mu}$ (which equals $s_\lambda$ for $\mu = \emptyset$), and `Determinants.nagelsbach_kostka_norm` gives the exact scaling factor for `normFFSchur`.
    - L1819 (`altDet`): prints $(x_j \mid a, b)^{\alpha_j}$ instead of $(x_i \mid a, b)^{\alpha_j}$ (`WeylBox.altDet`).
    - L1841 (Weyl proof): prints strict $\prod_{i < j} (x_i - a_{-j+1})$ instead of weak $\prod_{i \le j} (x_i - a_{-j+1})$.
    - L1863 (Prop L1860): prints $s_{\lambda/\mu;a,b}(t/y)$ instead of $s_{\lambda/\nu;a,b}(t/y)$ (`SchurProperties.ffSchur_split_t`).
    - L1874 (Prop L1871, box $[n^n]$): omits the finite-grid denominator (`WeylBox.ffSchur_boxDiagram`, `WeylBox.normFFSchur_boxDiagram`; counterexample `Errata.erratum_box_omits_pos_denominator`).
13. **§5.3 (L1971, `ex:p0q0`, and L1986–1988, `lem:genseriesforhande`)**:
    - L1971 flips the signs inside the product compared to the correct L1967 (`Cauchy.example_single_box_formula`; counterexample `Errata.erratum_ex_p0q0_flipped_signs`).
    - L1986 ($e_k$): contains a spurious factor $\frac{1 - a_k b_k}{1 - a_1 b_1}$ (which cancels to $1$) and writes $(\tau^{-1} b)'$ instead of $\tau^{-1}(b')$ (`Cauchy.genseries_ffElem`; generating-series counterexample `Errata.erratum_genseries_elem_spurious_factor`).
    - L1987 ($\widehat{h}_k$): sums from $k = 0$ instead of $k = 1$ (double-counting $\widehat{h}_0 = 1$) and includes a spurious factor $\frac{1 - a_{k'} b_{k'}}{1 - a_0 b_0}$ (`Cauchy.genseries_dualFFComplete`).
    - L1988 ($\widehat{e}_k$): sums from $k = 0$ instead of $k = 1$, writes $a_{k'} b_{k'}$ for $a'_k b'_k$, and writes $(\tau^{-1} a)'$ instead of $\tau^{-1}(a')$ (`Cauchy.genseries_dualFFElem`).
14. **Appendix A (`fig:nonintersectingweights`, L2131)**: The edge weight diagram swaps $c_1$ and $c_2$ relative to the free-fermionic condition and the proof of `lem:svlgv`; formalized with the consistent weights in `LGV.edgeWeight`.
