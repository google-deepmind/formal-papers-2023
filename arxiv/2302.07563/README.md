# Stretched Coherent States (`arXiv:2302.07563v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Stretched Coherent States*
- **Author(s)**: Nick Laskin
- **Copyright**: Copyright © 2023 Nick Laskin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.07563 (`arXiv:2302.07563v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, constructions, equations, and mathematical claims across Sections 2–6 of Nick Laskin, *Stretched Coherent States* (`arXiv:2302.07563v1`, `N_Laskin_Stretched_Coherent_States_20230215.tex`), proved on canonical single-mode symmetric Fock space `SymmetricFock.SymFock ℂ` strictly **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

Six localized source equations (`eq7.22`, `eq8.3`/`eq8.11`, `eq8.12`, `eq9.5`, the post-`eq10.10` double series, and `eq30`) have literal statement discrepancies as printed in `arXiv:2302.07563v1`. For each discrepancy, `Papers.arxiv_2302_07563.Errata` proves a concrete counterexample under the paper's standing assumptions, while the main modules formalize the sharp repaired statement and all downstream identities. See [Formalization Notes](#formalization-notes) for line-by-line references, counterexamples, and repairs.

## Module Map

- [Papers/arxiv_2302_07563/](Papers/arxiv_2302_07563/): Root re-export module for `Papers.arxiv_2302_07563`.
- [Defs.lean](Papers/arxiv_2302_07563/Defs.lean): Single-mode ladder and number operators (`a`, `a†`, `n̂`), number states `|n⟩`, stretched coherent states `|ζ⟩_σ` (`eq7.17`), covering-space lift `|r, φ⟩_σ` (`eq8.4`), photon probabilities `P_σ(n, ζ)` (`eq8.1`), covering-space weight `W_σ` (`eq8.9a`), harmonic evolution (`eq8.12`), moments and Mandel parameter `Q_σ` (`eq8.13`–`eq8.15`), and stretched/modified displacement operators (`eq7.24`, `eq10.3a`, `eq10.7`, `eq10.8`).
- [ResolutionOfUnity.lean](Papers/arxiv_2302_07563/ResolutionOfUnity.lean): Cesàro angular orthogonality (`eq8.5`), radial weight-moment identity (`eq8.7a`, `eq8.9a`), Fock completeness (`eq8.8`), and full-space Klauder covering-space resolution of unity on `SymFock ℂ` (`eq8.4`, `eq8.6`, `eq8.11`).
- [StretchedCoherent.lean](Papers/arxiv_2302_07563/StretchedCoherent.lean): Section 2–3 Fock expansions (`eq7.17`–`eq7.18`), ladder and commutation relations (`eq7.18a`), eigenvalue property (`eq7.20`, `eq.7.20a`), iterated-creation identities (`eq7.21` and repaired `eq7.22`), Poisson photon-number statistics (`eq8.1`–`eq8.2`), temporal stability (`eq8.12`), photon-number moments (`eq8.13`–`eq8.14`), and vanishing Mandel parameter (`eq8.15`).
- [Displacement.lean](Papers/arxiv_2302_07563/Displacement.lean): Section 4 stretched displacement unitarity (`eq7.24a`), generator, Baker–Campbell–Hausdorff formula (`eq7.24b`–`eq.7.24c`), Bogoliubov conjugation (`eq7.27`–`eq7.28`), multiplication law (`eq7.31`), overcompleteness (`eq7.23`), associated Laguerre matrix elements (`eq7.32`–`eq7.34`), and normal/anti-normal ordered series on `smoothSubmodule` (`eq7.25a`–`eq7.25b`).
- [StretchedSqueezing.lean](Papers/arxiv_2302_07563/StretchedSqueezing.lean): Klauder criterion (i) continuity for covering-space and stretched coherent states, stretched squeezing unitary and generators (`eq9.1`, `eq9.1c`, `eq9.11`), polar and general Bogoliubov identities (`eq9.12`–`eq9.13`), domain invariance on `photonNumber.domain`, stretched squeezed stretched coherent states (`eq9.1a`–`eq9.1e`), and expectations of `a`, `a²` (repaired `eq9.5`), and `n̂` (`eq9.6`).
- [SqueezedAndNumber.lean](Papers/arxiv_2302_07563/SqueezedAndNumber.lean): Section 5.1 displaced/squeezed number states (`eq.10.1`–`eq10.3`), shifted-creation representation (`eq10.4`–`eq10.6`), modified displacement generator and exact BCH phase relation (`eq10.7`–`eq10.9`), and displaced-number and repaired `1 / √(m!)` double-series expansions (`eq10.10` and L822–828).
- [HilbertSpaceLaws.lean](Papers/arxiv_2302_07563/HilbertSpaceLaws.lean): Section 6 functional Hilbert space covering-space inner product (`eq30`–`eq32`), vector and operator transformation laws (`eq33`–`eq34`), and vector and operator decomposition laws (`eq35`–`eq36`) on `SymFock ℂ`.
- [Errata.lean](Papers/arxiv_2302_07563/Errata.lean): Standing-hypothesis non-vacuity (`standing_hypotheses_nonvacuous`) and counterexample theorems for all six localized source discrepancies.

## Reusable Library Modules

Paper-independent prerequisites formalized under `PaperLib/`:
- `PaperLib.Analysis.OrthogonalPolynomials.GenLaguerreGenerating`: Bateman generating function for associated Laguerre polynomials (`∑' n, L_n^{(m-n)}(x) y^n = e^{-x y} (1 + y)^m`).
- `PaperLib.Analysis.SymmetricFock.Squeezing`: Two-photon squeezing generator, unitary group on `SymFock ℂ`, and Bogoliubov relations.
- `PaperLib.Analysis.SymmetricFock.SqueezingUnitary`: Domain invariance of `numberOp` under squeezing, unitary group continuity, and Stone generator identification.

## Formalization Notes

All items below record localized statement discrepancies in Nick Laskin, *Stretched Coherent States* (`arXiv:2302.07563v1`, `N_Laskin_Stretched_Coherent_States_20230215.tex`), verified under the paper's standing assumptions (`0 < σ ≤ 1`, `0 < υ ≤ 1`) via standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `Papers/arxiv_2302_07563/Errata.lean`. Non-vacuity of those standing hypotheses is witnessed by `Papers.arxiv_2302_07563.standing_hypotheses_nonvacuous` (`σ = 1/2`, `υ = 1/2`, `ζ = 1 + i`, `ξ = 1 + i`).

### 1. Missing `1 / √(n!)` Factor in `eq7.22` (`N_Laskin_Stretched_Coherent_States_20230215.tex:207`)

- **Source statement**: Equation `eq7.22` (`N_Laskin_Stretched_Coherent_States_20230215.tex:206-210`, `arXiv:2302.07563v1`) writes `|ζ⟩_σ = exp(-|ζ|^{2σ}/2) ∑_{n=0}^∞ ((ζ^σ a†)^n / √(n!)) |0⟩`.
- **Discrepancy**: Substituting `|n⟩ = (a†)^n |0⟩ / √(n!)` (`eq7.21`) into `eq7.17` produces two factors of `1 / √(n!)`, giving `1 / n!` rather than `1 / √(n!)`. With `1 / √(n!)`, the `n`-th summand simplifies to `exp(-|ζ|^{2σ}/2) (ζ^σ)^n |n⟩`, which fails to converge whenever `|ζ|^σ ≥ 1`.
- **Counterexamples**:
  - `Papers.arxiv_2302_07563.erratum_eq7_22_not_summable`: at `σ = 1` and `ζ = 1 ≠ 0`, the literal `eq7.22` series is not `Summable` in `SymFock ℂ`.
  - `Papers.arxiv_2302_07563.erratum_eq7_22_term_ne`: at `σ = 1`, `ζ = 1`, `n = 2`, the `|2⟩`-component of the literal summand (`exp(-1/2)`) differs from `⟪numberState 2, stretchedCoherentState 1 1⟫_ℂ` (`exp(-1/2) / √2`).
- **Repair**: Formalized with the exact `1 / n!` coefficient in `Papers.arxiv_2302_07563.hasSum_stretchedCoherentState_iterCreate` and `Papers.arxiv_2302_07563.stretchedCoherentState_eq_tsum_iterCreate` (`StretchedCoherent.lean`).

### 2. Literal `ℂ`-Plane Integral vs. Covering-Space Average in `eq8.3` / `eq8.11` (`N_Laskin_Stretched_Coherent_States_20230215.tex:255,335`)

- **Source statement**: Equations `eq8.3` and `eq8.11` (`N_Laskin_Stretched_Coherent_States_20230215.tex:254-262,334-342`, `arXiv:2302.07563v1`) write the resolution of unity as `2σ ∫_ℂ d²ζ |ζ⟩_σ |ζ|^{2(σ-1)} {}_σ⟨ζ| = I` without a `1 / π` factor (at `σ = 1`) or covering-space angular average (`eq8.4`).
- **Discrepancy**: Because `d²ζ = r dr dφ` over `ℂ` integrates `φ ∈ (-π, π)`, at `σ = 1` the literal complex-plane integral evaluates to `2π I` rather than `I` (missing `1 / (2π)`). For fractional `0 < σ < 1`, principal-branch `ζ^σ` maps `(-π, π)` onto `(-σπ, σπ)` rather than wrapping the full circle, leaving off-diagonal matrix elements nonzero.
- **Counterexamples**:
  - `Papers.arxiv_2302_07563.erratum_eq8_11_sigma_one_diag`: at `σ = 1`, `φ = ψ = |0⟩`, the literal integral equals `2π ≠ 1 = ⟪|0⟩, |0⟩⟫_ℂ`.
  - `Papers.arxiv_2302_07563.erratum_eq8_11_off_diag`: at `σ = 1/2`, `φ = |0⟩`, `ψ = |1⟩`, the literal integral equals `4 Γ(3/2) ≠ 0 = ⟪|0⟩, |1⟩⟫_ℂ`.
- **Repair**: Using Klauder's covering-space Cesàro angular average `coveringResolutionForm` (`eq8.4`), full-space resolution of unity holds for all `0 < σ` in `Papers.arxiv_2302_07563.tendsto_coveringResolutionForm` (`ResolutionOfUnity.lean`).

### 3. Principal-Branch Cut Discontinuity in `eq8.12` (`N_Laskin_Stretched_Coherent_States_20230215.tex:365`)

- **Source statement**: Equation `eq8.12` (`N_Laskin_Stretched_Coherent_States_20230215.tex:362-367`, `arXiv:2302.07563v1`) asserts `exp(-i Ĥ t / ħ) |ζ⟩_σ = |exp(-i ω t / σ) ζ⟩_σ` unconditionally for all `ζ ∈ ℂ` and `t ∈ ℝ`.
- **Discrepancy**: On the principal branch of `ζ ↦ ζ^σ` (`arg ∈ (-π, π]`), rotating `ζ` by `-ω t / σ` across the negative real branch cut jumps `arg((exp(-i ω t / σ) ζ)^σ)` by `2πσ` relative to `-ω t + σ arg ζ`.
- **Counterexample**: `Papers.arxiv_2302_07563.erratum_eq8_12_branch_cut` proves at `σ = 1/2`, `ω = 1`, `t = π / 2`, `ζ = 1 ≠ 0` that `timeEvolution 1 (π / 2) |1⟩_{1/2} ≠ |-1⟩_{1/2}` (their `|1⟩`-overlaps are `-i exp(-1/2)` and `+i exp(-1/2)`).
- **Repair**: Formalized unconditionally on the covering-space lift in `Papers.arxiv_2302_07563.timeEvolution_coveringCoherentState` and on the cut-free sector `arg ζ - ω t / σ ∈ (-π, π]` in `Papers.arxiv_2302_07563.timeEvolution_stretchedCoherentState` (`StretchedCoherent.lean`).

### 4. Phase and Complex-Power Factors in `eq9.5` (`N_Laskin_Stretched_Coherent_States_20230215.tex:683-685`)

- **Source statement**: Equation `eq9.5` (`N_Laskin_Stretched_Coherent_States_20230215.tex:682-686`, `arXiv:2302.07563v1`) states `{}_{σ,υ}⟨ζ, ξ| a² |ζ, ξ⟩_{σ,υ} = |ζ|^{2σ} - exp(2 i υ θ) sinh(ρ^υ) cosh(ρ^υ)`.
- **Discrepancy**: Expanding `(a + ζ^σ)²` via `eq7.28` and `eq9.13` (`D_σ⁺ a D_σ = a + ζ^σ`, `S_υ⁺ a S_υ = a cosh(ρ^υ) - a† exp(i υ θ) sinh(ρ^υ)`) produces `(ζ^σ)²` rather than `|ζ|^{2σ}` and `-exp(i υ θ) sinh(ρ^υ) cosh(ρ^υ)` rather than `-exp(2 i υ θ) sinh(ρ^υ) cosh(ρ^υ)`.
- **Counterexamples**:
  - `Papers.arxiv_2302_07563.erratum_eq9_5_zeta_term`: at `σ = 1`, `υ = 1`, `ζ = i`, `ξ = 0`, the true expectation is `-1`, whereas `|i|² - 0 = 1`.
  - `Papers.arxiv_2302_07563.erratum_eq9_5_phase_term`: at `σ = 1`, `υ = 1`, `ζ = 0`, `ξ = i` (`ρ = 1`, `θ = π / 2`), the true expectation is `-i sinh 1 cosh 1`, whereas the source phase yields `+sinh 1 cosh 1`.
- **Repair**: Formalized with the exact right-hand side `(ζ^σ)² - exp(i arg(ξ^υ)) sinh(‖ξ‖^υ) cosh(‖ξ‖^υ)` (and its polar specialization) in `Papers.arxiv_2302_07563.inner_stretchedSqueezedStretchedCoherentState_annihil_sq` and `_polar` (`StretchedSqueezing.lean`).

### 5. Missing Factorial in the Post-`eq10.10` Double Series (`N_Laskin_Stretched_Coherent_States_20230215.tex:822-828`)

- **Source statement**: The unnumbered expansion immediately following `eq10.10` (`N_Laskin_Stretched_Coherent_States_20230215.tex:822-828`, `arXiv:2302.07563v1`) writes `1 / √m` instead of `1 / √(m!)` inside the sum over `n, m ≥ 0`.
- **Discrepancy**: Substituting `eq10.3` (which contains `√(n! / m!)`) into `eq10.10` cancels `√(n!)` and leaves `1 / √(m!)`, not `1 / √m`.
- **Counterexample**: `Papers.arxiv_2302_07563.erratum_eq10_10_sqrt_m_ne` verifies at `σ = 1`, `α = 1`, `ζ = 1`, `m = 3` that the printed coefficient evaluates to `exp(-2) * 8 / √3`, unequal to `⟪numberState 3, modifiedStretchedCoherentState 1 1 1⟫_ℂ = exp(-2) * 8 / √6`.
- **Repair**: Unconditional `ℕ × ℕ` product and iterated Fock-state expansions with `1 / √(m!)` are proved in `Papers.arxiv_2302_07563.hasSum_modifiedStretchedCoherentState_numberState_prod`, `hasSum_modifiedStretchedCoherentState_numberState_iterated`, and `tsum_modifiedStretchedCoherentState_numberState_iterated` (`SqueezedAndNumber.lean`).

### 6. Extraneous `1 / π` Prefactor in `eq30` (`N_Laskin_Stretched_Coherent_States_20230215.tex:844-850`)

- **Source statement**: Equation `eq30` (`N_Laskin_Stretched_Coherent_States_20230215.tex:843-851`, `arXiv:2302.07563v1`) defines `⟨φ | ψ⟩_σ` with an extra `1 / π` prefactor multiplying the resolution-of-unity weight `W_σ(|ζ|²)` from `eq8.9a` (`2σ |ζ|^{2(σ-1)}`), whereas `eq33`–`eq36` omit `1 / π`.
- **Discrepancy**: Including `1 / π` scales the covering-space inner product by `1 / π` relative to `⟪φ, ψ⟫_ℂ`, while the literal `ℂ`-integral with `1 / π` at `σ = 1` equals `2 ⟪φ, ψ⟫_ℂ`.
- **Counterexamples**:
  - `Papers.arxiv_2302_07563.erratum_eq30_covering_limit`: at `σ = 1/2`, `φ = ψ = |0⟩`, `sourceInnerProdWithPiFactor` fails to converge to `⟪|0⟩, |0⟩⟫_ℂ = 1` (it converges to `1 / π`).
  - `Papers.arxiv_2302_07563.erratum_eq30_complex_plane`: at `σ = 1`, `φ = ψ = |0⟩`, the literal `1 / π`-scaled `ℂ`-integral evaluates to `2 ≠ 1`.
- **Repair**: Formalized without the spurious `1 / π` factor in `Papers.arxiv_2302_07563.coveringInnerProd` and `Papers.arxiv_2302_07563.tendsto_coveringInnerProd`, matching `eq33`–`eq36` (`HilbertSpaceLaws.lean`).
