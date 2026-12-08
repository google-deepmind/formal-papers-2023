# Arndt–Carlitz Compositions (`arXiv:2312.05081v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 (`v4.36.0`) formalization of Helmut Prodinger, *"Arndt-Carlitz compositions"*
(`arXiv:2312.05081v1`, math.CO, 2023), verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s and zero extra axioms.

## Formalization Notes

The notes below record minor statement discrepancies observed in the compiled source
`main.tex` (`arXiv:2312.05081v1`, 2023-12-08) of Helmut Prodinger,
*"Arndt-Carlitz compositions"*, together with their formal resolutions in Lean 4.

### 1. Prose Reference to "Numerator" Instead of "Denominator" (`arXiv:2312.05081v1`, Section 4, line 232)

- **Source text (`main.tex`, line 232)**:
  > *"The numerator of $F(z,1)$ has its closest zero to the origin at $\rho=.62790101012637517122$."*
- **Formalization note**: The dominant singularity $\rho$ is the closest zero to the origin of the
  **denominator** $D(z) = 1 - \alpha(z,1) - \beta(z,z) + \beta(z,z)\alpha(z,1) - \alpha(z,z)\beta(z,1)$
  (`denomR`), whereas the numerator $N_1(z) = \alpha(z,1) + \alpha(z,z)\beta(z,1) - \alpha(z,1)\beta(z,z)$
  (`num1R`) is strictly positive at $\rho$ (`num1R ρ ∈ [2.167827007134, 2.167827007135]`).
- **Formal verification**:
  - `Papers.arxiv_2312_05081.denomR_rho : denomR rho = 0` (`PoleLocation.lean`)
  - `Papers.arxiv_2312_05081.erratum_num1R_rho_pos : 0 < num1R rho` (`Asymptotics.lean`)
  - `Papers.arxiv_2312_05081.erratum_num1R_paper_rho_pos : 0 < num1R paperRho` (`Asymptotics.lean`)

### 2. Finite-Truncation Shift in Printed Decimal Approximations (`arXiv:2312.05081v1`, Section 4, lines 233–243)

- **Source text (`main.tex`, lines 233–243)**:
  > $\rho = .62790101012637517122$, $\rho^{-1} = 1.592607726174439$,
  > $c_{\mathrm{even}} = 0.18236796484521070938$, $c_{\mathrm{odd}} = 0.217010508476828474$,
  > $c_{\mathrm{total}} = 0.399378473322039$.
- **Formalization note**: Because $\alpha(z,1)$, $\alpha(z,z)$, $\beta(z,1)$, and $\beta(z,z)$ are
  infinite series, truncating the series at 20 terms when solving $D(z) = 0$ and evaluating the
  residues yields decimal approximations that agree with the exact constants to 7–8 significant
  digits and differ in the 8th/9th decimal place:
  - True $\rho \approx 0.62790100891848\dots$ (`rho < paperRho`, `denomR paperRho < 0`);
  - True $\rho^{-1} \approx 1.592607729238\dots \in (1.592607729, 1.592607730)$
    (vs printed `1.592607726174439`);
  - True $c_{\mathrm{even}} \approx 0.18236795113\dots \in (0.18236795, 0.18236796)$
    (vs printed `0.18236796484521070938`);
  - True $c_{\mathrm{odd}} \approx 0.21701049107\dots \in (0.21701049, 0.21701050)$
    (vs printed `0.217010508476828474`);
  - True $c_{\mathrm{total}} \approx 0.39937844220\dots \in (0.39937844, 0.39937845)$
    (vs printed `0.399378473322039`).
- **Formal verification**:
  - `Papers.arxiv_2312_05081.rho_mem_Ioo : rho ∈ Set.Ioo rhoLow rhoHigh` (`PoleLocation.lean`)
  - `Papers.arxiv_2312_05081.erratum_denomR_paper_rho_neg : denomR paperRho < 0` (`Asymptotics.lean`)
  - `Papers.arxiv_2312_05081.erratum_rho_lt_paperRho : rho < paperRho` (`Asymptotics.lean`)
  - `Papers.arxiv_2312_05081.rho_inv_mem_Ioo : rho⁻¹ ∈ Set.Ioo (1592607729 / 10 ^ 9) (1592607730 / 10 ^ 9)` (`Asymptotics.lean`)
  - `Papers.arxiv_2312_05081.erratum_paperRhoInv_lt_rho_inv : 1592607726174439 / 10 ^ 15 < rho⁻¹` (`Asymptotics.lean`)
  - `Papers.arxiv_2312_05081.constEven_mem_Ioo`, `constOdd_mem_Ioo`, `constTotal_mem_Ioo` (`Asymptotics.lean`)
  - `Papers.arxiv_2312_05081.erratum_constants_lt_paper` (`Asymptotics.lean`)

## Source & Attribution

- **Title**: *Arndt-Carlitz compositions*
- **Author(s)**: Helmut Prodinger
- **Copyright**: Copyright © 2023 Helmut Prodinger (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.05081 (`arXiv:2312.05081v1`, pinned to the 2023-12-08
  source archive `main.tex`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Summary

A composition $n = \sigma_1 + \dots + \sigma_m$ of a positive integer $n$ into positive parts is:

- **Carlitz** (`IsCarlitz`) if adjacent parts are distinct ($\sigma_i \neq \sigma_{i+1}$ for all
  $1 \le i < m$),
- **Arndt** (`IsArndt`) if every odd-indexed pair satisfies $\sigma_{2i-1} > \sigma_{2i}$, and
- **Arndt–Carlitz** (`IsArndtCarlitz`) if it satisfies both conditions simultaneously.

The formalization establishes all exact enumerative identities, generating functions, singular
expansions, and asymptotic formulas in `arXiv:2312.05081v1` under standard Lean axioms:

1. **Combinatorial Structure & Small-Size Enumerations (Sections 1–3)**:
   - Formalized on Mathlib's canonical `Composition n` carrier, with decidable predicates
     `IsCarlitz`, `IsArndt`, and `IsArndtCarlitz`, independence witnesses
     (`exists_arndt_carlitz_independence_witnesses`), parity partitions into nonempty even-length
     and odd-length compositions (`arndtCarlitzTotalCount_eq_even_add_odd`), and slice-by-slice
     recurrences (`arndtCarlitzSliceLastCount_one`, `arndtCarlitzSliceLastCount_succ`,
     `arndtCarlitzOddCount_eq_sum_even_sub`).
   - Verified exact enumeration tables for $1 \le n \le 11$ (`arndtCarlitzEvenCount_eq_table`,
     `arndtCarlitzOddCount_eq_table`) and explicit sets of block lists for $n = 7$ and $n = 8$
     (`arndtCarlitzEvenCompositions_image_blocks_seven`,
     `arndtCarlitzEvenCompositions_image_blocks_eight`,
     `arndtCarlitzOddCompositions_image_blocks_eight`).

2. **Bivariate & Univariate Generating Functions (Sections 2–3)**:
   - Formalized the slice-by-slice substitution identity (`tsum_slice_inner_eq`) and the bivariate
     generating function `evenBivGF` ($F(z, u)$), its functional equation (`evenBivGF_func_eq`),
     iteration (`evenBivGF_iterate`), and closed-form solution in terms of `alphaC` and `betaC`
     (`evenBivGF_eq_alpha_beta`, `evenBivGF_one_eq_evenGFC_of_norm_lt_half`,
     `evenBivGF_self_eq_zzGFC_of_norm_lt_half`).
   - Proved that the ordinary generating series of `arndtCarlitzEvenCount`,
     `arndtCarlitzOddCount`, and `arndtCarlitzTotalCount` converge to `evenGFC`, `oddGFC`, and
     `totalGFC` on the full open disk of convergence `Metric.ball (0 : ℂ) rho`
     (`hasSum_evenCount_eq_evenGFC_on_ball_rho`, `hasSum_oddCount_eq_oddGFC_on_ball_rho`,
     `hasSum_totalCount_eq_totalGFC_on_ball_rho`, bootstrapped from `Metric.ball (0 : ℂ) (1 / 4)`)
     and agree with `Combinatorics.ogf` (`ogf_arndtCarlitzEvenComp`, `ogf_arndtCarlitzOddComp`,
     `ogf_arndtCarlitzComp`).

3. **Dominant Pole Isolation, Singular Expansions & Singularity Analysis (Section 4)**:
   - Certified via dyadic complex-ball arithmetic (`BallArithmetic.lean`) and stereographic Rouché
     winding-number certification (`RoucheCertification.lean`,
     `finsum_analyticOrderNatAt_denomC_eq_one`) that the common denominator `denomC` has a unique,
     simple zero inside the open disk $\lvert z \rvert < 17/25 = 0.68$.
   - Isolated this dominant pole to width $10^{-30}$ (`rho_mem_Ioo`, `rho_unique_ball`) with
     reciprocal growth rate $\rho^{-1} \in (1.592607729, 1.592607730)$ (`rho_inv_mem_Ioo`),
     enclosed `deriv denomR rho` and the numerators at $\rho$ to certify 8 decimal digits of the
     residue constants:
     - `constEven ∈ (0.18236795, 0.18236796)` (`constEven_mem_Ioo`),
     - `constOdd ∈ (0.21701049, 0.21701050)` (`constOdd_mem_Ioo`),
     - `constTotal ∈ (0.39937844, 0.39937845)` (`constTotal_mem_Ioo`).
   - Proved the punctured-neighborhood singular pole equivalences as $z \to \rho$
     (`evenGFC_isEquivalent_at_rho`, `oddGFC_isEquivalent_at_rho`, `totalGFC_isEquivalent_at_rho`)
     and applied Flajolet–Odlyzko $\Delta$-domain singularity transfer
     (`Combinatorics.Analytic.isEquivalent_coeff_of_deltaDomain_real`) to prove:
     - `arndtCarlitzEvenCount_isEquivalent`: `arndtCarlitzEvenCount n ~[atTop] constEven * ρ⁻ⁿ`,
     - `arndtCarlitzOddCount_isEquivalent`: `arndtCarlitzOddCount n ~[atTop] constOdd * ρ⁻ⁿ`,
     - `arndtCarlitzTotalCount_isEquivalent`: `arndtCarlitzTotalCount n ~[atTop] constTotal * ρ⁻ⁿ`.

## Module Map

All declarations live inside `namespace Papers.arxiv_2312_05081` and are re-exported by
[`Papers/arxiv_2312_05081/`](Papers/arxiv_2312_05081/):

| Module | Paper Section | Main Declarations |
|:--- |:--- |:--- |
| [`Compositions.lean`](Papers/arxiv_2312_05081/Compositions.lean) | Sections 1–3 | `IsCarlitz`, `IsArndt`, `IsArndtCarlitz`, `arndtCarlitzEvenCount`, `arndtCarlitzOddCount`, `arndtCarlitzTotalCount`, `arndtCarlitzOddCount_eq_sum_even_sub`, `arndtCarlitzEvenCount_eq_table`, `arndtCarlitzOddCount_eq_table` |
| [`SeriesDefs.lean`](Papers/arxiv_2312_05081/SeriesDefs.lean) | Section 2 | `alpha1C`, `alphaZZC`, `beta1C`, `betaZZC`, `denomC`, `evenGFC`, `oddGFC`, `totalGFC`, `analyticOnNhd_denomC`, `denomTildeC` |
| [`BallArithmetic.lean`](Papers/arxiv_2312_05081/BallArithmetic.lean) | Section 4 | `ComplexBall`, `Valid`, `stepPow`, `divOneSub`, `stepPow_valid` |
| [`RoucheCertification.lean`](Papers/arxiv_2312_05081/RoucheCertification.lean) | Section 4 | `stereoPos`, `denomTildeC_rouche_sphere`, `finsum_analyticOrderNatAt_denomC_eq_one` |
| [`BivariateGF.lean`](Papers/arxiv_2312_05081/BivariateGF.lean) | Section 2 | `alphaC`, `betaC`, `sliceGF`, `evenBivGF`, `tsum_slice_inner_eq`, `evenBivGF_func_eq`, `evenBivGF_iterate`, `evenBivGF_eq_alpha_beta` |
| [`GeneratingFunctions.lean`](Papers/arxiv_2312_05081/GeneratingFunctions.lean) | Sections 2–3 | `evenBivGF_one_eq_evenGFC_of_denom_ne`, `hasSum_evenCount_eq_evenGFC`, `hasSum_oddCount_eq_oddGFC`, `hasSum_totalCount_eq_totalGFC`, `ogf_arndtCarlitzComp`, `ogf_arndtCarlitzEvenComp`, `ogf_arndtCarlitzOddComp` |
| [`PoleLocation.lean`](Papers/arxiv_2312_05081/PoleLocation.lean) | Section 4 | `rho`, `rho_mem_Ioo`, `rho_unique_ball`, `analyticOrderNatAt_denomC_rho`, `deriv_denomR_rho_mem`, `num1R_rho_mem`, `numOddR_rho_mem`, `numTotalR_rho_mem`, `paperRho` |
| [`Asymptotics.lean`](Papers/arxiv_2312_05081/Asymptotics.lean) | Section 4 | `constEven`, `constOdd`, `constTotal`, `rho_inv_mem_Ioo`, `constEven_mem_Ioo`, `constOdd_mem_Ioo`, `constTotal_mem_Ioo`, `hasSum_totalCount_eq_totalGFC_on_ball_rho`, `evenGFC_isEquivalent_at_rho`, `oddGFC_isEquivalent_at_rho`, `arndtCarlitzTotalCount_isEquivalent`, `erratum_*` |
