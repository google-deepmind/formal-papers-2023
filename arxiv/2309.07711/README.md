# Tulipa Energy Model: Mathematical Formulation (`arXiv:2309.07711`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the multi-sector capacity-expansion and dispatch optimization formulation in
*Tulipa Energy Model: Mathematical Formulation*.

## Formalization Notes

The notes below record verified statement discrepancies in the compiled text of
`Tulipa-formulation.tex` (`arXiv:2309.07711`, dated 2023-09-14;
lines 1–618, excluding uncompiled draft material inside `\begin{comment}...\end{comment}`).

### 1. Fuel-Cell Output Asset Set & Third-Block Step Index (Sec. 3.1.1, lines 222 & 300)

- **Source locations**: `Tulipa-formulation.tex`, Section 3.1.1 (`tab:mapping_matrix_cv_ex`),
  line 222 and line 300.
- **Note**:
  1. Line 222 states $\mathcal{A}^{out}(a) = \{E, H_2\}$, whereas line 221 defines the second output
     as the heat asset $H$ ($\eta_{a,H} = 20\%$) and the expanded balance equations on lines 290,
     295, and 300 sum outgoing flows over $\{E, H\}$.
  2. Line 300 ($p = 3$) prints $\frac{1}{3}f_{y,H_3,a,k,1} + f_{y,H_2,a,k,4}$ on the left-hand side,
     whereas row $p = 3$ of $M_{H_2, p, \tau(H_2)}$ (line 264: $(0, 0, 1/3, 1)$) produces
     $\frac{1}{3}f_{y,H_2,a,k,3} + f_{y,H_2,a,k,4}$ (and no asset $H_3$ appears in
     $\mathcal{A}^{in}(a) = \{H_2\}$).
- **Lean counterexamples & adjusted formulations (`Papers/arxiv_2309_07711/Errata.lean`)**:
  - `erratum_fuelCell_outAssets_mismatch` exhibits a strictly positive `fuelCellGraph`-feasible
    schedule satisfying `AssetBalanceConstraint` and `ConversionBalanceAt` for all $p \in \mathrm{Fin}\,3$
    that fails `ConversionBalanceAt` at $p = 0$ on `fuelCellGraphMisprinted`
    (`outAssets .fc = {.elec, .h2}`). `fuelCell_outAssets_repair` and
    `fuelCell_conversion_iff_explicit` prove the exact equivalence for `{.elec, .heat}`.
  - `erratum_fuelCell_p3_step_mismatch` exhibits a strictly positive `fuelCellGraph`-feasible
    schedule with $f_{y,H_2,a,k,1} \neq f_{y,H_2,a,k,3}$ for which the literal line-300 step-1
    term disagrees with the right-hand side while the repaired $H_2$, step-3 term holds with
    exact equality.

### 2. Reserve-Requirement Inner Summation Index (Sec. 3.3, Eq. (4), line 565)

- **Source location**: `Tulipa-formulation.tex`, Section 3.3 (`sec:reserve_requirement`),
  Equation (4) (`eq:reserve_requirement`), line 565.
- **Note**: Equation (4) binds $a \in \Omega_{ar}$ in the outer sum while writing
  $\tau(\alpha) \in \Omega_{\alpha p \tau}$ and $M_{\alpha p \tau}$ with unbound symbol $\alpha$
  in the inner sum, even though the reserve variable $r_{yark\tau}$ and provider condition
  $a \in \Omega_{ar}$ refer to asset $a$.
- **Lean counterexample & adjusted formulation (`Papers/arxiv_2309_07711/Errata.lean`)**:
  - `erratum_reserveReq_alpha_mismatch` constructs a two-asset multi-resolution reserve network
    (`reserveTwoGrid`, `reserveTwoParams`) and a strictly positive reserve schedule satisfying
    `ReserveReqConstraint` and `ReserveReqAt` under the intended bound index $a$, whereas
    substituting a distinct fixed asset $\alpha = 1$ drops the $\tau = 1$ contribution of asset $0$
    and violates the reserve requirement (`1 < 2`), and $\alpha = 0$ indexes outside asset $1$'s
    time steps (`1 \notin \mathrm{assetSteps}(1)`). `reserveTwo_req_iff_explicit` proves the exact
    repaired equivalence.

### 3. Auxiliary Block Labels $p=6$ and $p=12$ (Secs. 3.1.2–3.1.3, lines 391, 398, 489, 497)

- **Source locations**: `Tulipa-formulation.tex`, Section 3.1.2 (lines 391, 398) and Section 3.1.3
  (lines 489, 497).
- **Note**: Tables 2 and 3 and the matrices on lines 366–386 and 464–485 index the two
  6-hour auxiliary blocks by $p \in \{1, 2\}$ (two rows), whereas lines 391, 398, 489, and 497
  label the two corresponding expanded inequalities `$p=6$` and `$p=12$` (the ending hours of
  those two blocks).
- **Lean check & adjusted formulation (`Papers/arxiv_2309_07711/Errata.lean`, `Balance.lean`)**:
  - `erratum_auxStep_label_out_of_range` records that `methaneGrid.auxSteps` and
    `exportsGrid.auxSteps` have cardinality $2$ (`Fin 2`, so 0-based indices `5` and `11` for
    1-based `6` and `12` are out of range) and links directly to the repaired two-block
    equivalences `methane_production_iff_explicit` and `exports_consumption_iff_explicit` over
    `p : Fin 2`.

### Routine Formalization Notes

- Standing regularity assumptions left implicit in the source—such as $\eta_{a\alpha} \neq 0$ (or
  $0 < \eta_{a\alpha}$) in Eq. (1), $1 + IR \neq 0$ (or $-1 < IR$) in Eq. (8), and restriction of
  the balance constraint in Eq. (1) to $a \in \mathcal{A}_b$ as specified in Sec. 2.2—are stated
  explicitly in the relevant Lean definitions and theorems.
- The storage balance sign `s_{yak\tau} - s_{yak,\tau-1} + S^I_{yak\tau}` on the left-hand side of
  Eq. (1) (line 188) and Sec. 3.1.5 (line 524) is formalized literally as written in
  `assetBalanceLHS` and `StorageBalanceAt`.

## Source & Attribution

- **Title**: *Tulipa Energy Model: Mathematical Formulation*
- **Authors / Creators**: Diego A. Tejada-Arango, Germán Morales-España, Lauren Clisby, Ni Wang,
  Abel S. Siqueira, Ali Subayu, Laurent Soucasse, and Zhi Gao
- **Source**: [arXiv:2309.07711v1](https://arxiv.org/abs/2309.07711) (`math.OC`, 2023-09-14;
  compiled source `Tulipa-formulation.tex`, lines 1–618)
- **Copyright**: Copyright © 2023 Diego A. Tejada-Arango, Germán Morales-España, Lauren Clisby,
  Ni Wang, Abel S. Siqueira, Ali Subayu, Laurent Soucasse, and Zhi Gao (retained under CC BY 4.0)
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  [license deed](https://creativecommons.org/licenses/by/4.0/) |
  [legal code](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: This formalization is provided as-is without warranties (see
  Section 5 of the CC BY 4.0 license).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2309_07711/` and
  `Papers/arxiv_2309_07711/*.lean`) and companion documentation (`README.md`) are an
  AI-generated formalization adapted from the source preprint.
- **Non-Endorsement**: Neither the original authors nor arXiv endorse or approve this adaptation.

## Scope

- **Scope**: Formalizes the entire compiled text of `Tulipa-formulation.tex` (Sections 1–5,
  Equations (1)–(8), and all three multi-resolution worked examples in Section 3.1; lines 1–618).
  Uncompiled draft notes enclosed inside `\begin{comment}...\end{comment}` (lines 619–887) are
  excluded.
- **Formalization Note on Storage Balance Sign**: Equation (1) (`eq:asset_constraint`) and
  Section 3.1.5 place `s_{yak\tau} - s_{yak,\tau-1} + S^I_{yak\tau}` on the left-hand side of the
  balance equation. The formalization preserves this sign literally in `assetBalanceLHS` and
  `StorageBalanceAt`, and proves `storageBalanceAt_iff_storageDiff` exhibiting the algebraic
  relation `s_{\tau} - s_{\tau-1} = \text{outflow}/\eta - \text{inflow} - S^I`.

## Section-to-Module Map

| Source section | Lean module | Main declarations |
|:--- |:--- |:--- |
| Secs. 1–2 (Sets, parameters, variables, Eqs. (1)–(8) definitions) | `Papers/arxiv_2309_07711/Defs.lean` | `AssetNetwork`, `TemporalGrid`, `AssetParameters`, `DispatchVars`, `AssetBalanceConstraint`, `MaxProdConstraint`, `MinProdConstraint`, `ReserveReqConstraint`, `AssetWithInvConstraint`, `InvPotentialConstraint`, `AssetWithoutInvConstraint`, `totalCost`, `IsLPFeasible`, `IsMILPFeasible`, `IsLPOptimal`, `IsMILPOptimal` |
| Reusable temporal index aggregation | `PaperLib/Optimization/IndexAggregation/Basic.lean` | `Optimization.aggRow`, `Optimization.aggCol`, `Optimization.IsConservativeAgg`, `Optimization.sum_aggRow_eq_sum_of_isConservativeAgg`, `Optimization.partitionOverlapMatrix`, `Optimization.isConservativeAgg_partitionOverlapMatrix` |
| Sec. 3.1 (Specializations, conservation, Fuel Cell, Methane, Exports examples) | `Papers/arxiv_2309_07711/Balance.lean` | `assetBalanceAt_iff_*`, `sum_auxSteps_assetBalance_eq_of_eq`, `network_energy_conservation`, `fuelCell_conversion_iff_explicit`, `fuelCell_feasible_witness`, `methane_production_iff_explicit`, `methane_feasible_witness`, `exports_consumption_iff_explicit`, `exports_feasible_witness` |
| Secs. 3.2–4 (Operational/reserve/investment bounds, convexity, MILP attainment, coupled witness) | `Papers/arxiv_2309_07711/Formulation.lean` | `outFlow_between_of_maxProd_minProd`, `outFlow_and_reserves_eq_zero_of_unitsOn_zero`, `abs_outFlow_le_capBound_mul_unitsOn_of_transport`, `sum_reserve_ge_of_conservative`, `invWindow_card`, `capBound_mul_unitsOn_le_init_add_potCap`, `totalCostLinearMap`, `operationalCost_eq_of_conservative`, `convex_lpFeasibleSet`, `lpRelax_totalCost_le_milp`, `exists_milpOptimal_of_bounded`, `coupled_witness_optimal` |
| Compiled statement discrepancies | `Papers/arxiv_2309_07711/Errata.lean` | `erratum_fuelCell_outAssets_mismatch`, `fuelCell_outAssets_repair`, `erratum_fuelCell_p3_step_mismatch`, `erratum_reserveReq_alpha_mismatch`, `erratum_auxStep_label_out_of_range` |

## Building & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2309_07711'
```
