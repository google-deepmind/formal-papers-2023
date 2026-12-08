# Karchmer-Wigderson Games for Hazard-Free Computation (`lipics-itcs-2023-74`)

> This formalization is of the published version of the paper (DOI `10.4230/LIPIcs.ITCS.2023.74`) — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then, e.g. in a subsequent revision or extended publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Karchmer-Wigderson Games for Hazard-Free Computation*
- **Author(s)**: Christian Ikenmeyer, Balagopal Komarath, Nitin Saurabh
- **Copyright**: Copyright © Christian Ikenmeyer, Balagopal Komarath, and Nitin Saurabh (retained under CC BY 4.0).
- **Source**: `lipics-itcs-2023-74`; DOI: https://doi.org/10.4230/LIPIcs.ITCS.2023.74; LIPIcs ITCS 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

Lean 4 (`v4.36.0`) formalization of Christian Ikenmeyer, Balagopal Komarath, and Nitin Saurabh,
*"Karchmer-Wigderson Games for Hazard-Free Computation"* (ITCS 2023,
`doi:10.4230/LIPIcs.ITCS.2023.74`), proved unconditionally under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) using `Cslib` and `CslibFrontier` circuit and
communication-complexity foundations.

## Module Structure & Formalized Results

Package modules: [`Papers/lipics_itcs_2023_74/`](Papers/lipics_itcs_2023_74/) (namespace
`Papers.lipics_itcs_2023_74`).

1. [`Basic.lean`](Papers/lipics_itcs_2023_74/Basic.lean) — Kleene three-valued logic (`TernaryString`, `kleeneInterpretation`),
   resolutions (`IsResolution`), instability partial order (`InstabLe`), hazard-free extension
   `hazardFreeExt`, prime implicants/implicates (`IsPrimeImplicant`, `IsPrimeImplicate`), De Morgan
   and monotone depth/leaf-count complexity measures (`deMorganFormulaDepth`, `deMorganFormulaSize`,
   `hazardFreeDepth`, `hazardFreeSize`, `limitedHazardFreeDepth`, `limitedHazardFreeSize`),
   protocol leaf-count complexity `emonorect`, and duplicate-submatrix invariance
   (`prop16_duplicate_cols`, `prop16_duplicate_blocks`, **Proposition 16**).
2. [`HazardFreeKW.lean`](Papers/lipics_itcs_2023_74/HazardFreeKW.lean) — Classical and monotone Karchmer-Wigderson depth and
   size theorems (**Theorem 4**: `thm4_classical_kw_depth`, `thm4_classical_kw_size`,
   `thm4_monotone_kw_depth`, `thm4_monotone_kw_size`), the hazard-free Karchmer-Wigderson game
   `DiffersStableAt` (**Definition 5**), mutual formula/protocol reductions (**Lemmas 29 & 30**:
   `lemma29`, `lemma29_limited`, `lemma30`, `lemma30_limited`), limited hazard-free
   characterization (**Proposition 32**: `prop32_limited_hf_kw`), full hazard-free
   characterization (**Theorem 7**: `thm7_hazardFree_kw`), prime implicant/implicate restriction
   (**Theorem 10**: `thm10_prime_restriction`), and equivalence with `KW_f^+` for monotone functions
   (**Theorem 11**: `thm11_monotone_equiv`).
3. [`MuxBasic.lean`](Papers/lipics_itcs_2023_74/MuxBasic.lean) — The multiplexer function `mux` (`MUX_n`), polynomial
   monotone formula upper bound for all hazard derivatives `dMUX_n` (**Proposition 1**:
   `prop1_dMux_monotone_formula_size`), prime implicants/implicates of `MUX_n` (**Proposition 14**:
   `prop14_isPrimeImplicant_mux_iff`, `prop14_isPrimeImplicate_mux_iff`), and the inductive block
   structure of `KW_{MUX_n}^u` (**Proposition 15**: `prop15_mux_kw_one`, `prop15_mux_kw_succ`).
4. [`MuxSize.lean`](Papers/lipics_itcs_2023_74/MuxSize.lean) — Explicit `2 * 3^n - 1` size and `3n` depth hazard-free
   formula `muxFormula` (**Theorem 19**: `thm19_mux_size_depth_upper`), universal `2 * 3^n - 1`
   hazard-free formula size upper bound for arbitrary `n`-bit Boolean functions
   (`universal_hf_size_depth_upper`, §1.2), reduction from `subcube-intersect_n` (**Lemma 21**:
   `lemma21_subcubeIntersect_reduces_to_mux`), communication-matrix rank lower bound
   `2 * rank - 1 ≤ monorect` (`eq4_two_mul_rank_sub_one_le_emonorect`) and full rank `3^n` of
   `subcube-intersect_n` (**Lemma 22**: `lemma22_subcubeIntersect_rank`), exact hazard-free formula
   size lower bound `2 * 3^n - 1` (**Theorem 23**: `thm23_mux_size_lower`, `thm23_mux_size_exact`),
   optimality for `MUX_1` (**Proposition 17**: `prop17_mux1_optimal`), and depth lower bound
   `⌈log₂(2 * 3^n - 1)⌉` (**Corollary 24**: `cor24_mux_depth_lower`).
5. [`MuxDepth.lean`](Papers/lipics_itcs_2023_74/MuxDepth.lean) — Extended game `e-KW_{MUX_n}^u` (`extMuxRel`, **Proposition 26**:
   `prop26_ext_reduces_to_mux`), recursive protocol of cost `2n + 1` (**Lemma 27**:
   `lemma27_extMuxProtocol_depth`), and simultaneous improved-depth/near-optimal-size upper bound
   `depth^u(MUX_n) ≤ 2n + 1` and `size^u(MUX_n) ≤ 9/4 * 3^n - n/2 - 5/4` (**Theorem 25**:
   `thm25_mux_depth_size`).
6. [`AltDepthTwoBase.lean`](Papers/lipics_itcs_2023_74/AltDepthTwoBase.lean) & [`AltDepthTwo.lean`](Papers/lipics_itcs_2023_74/AltDepthTwo.lean) —
   Prefix-code and Kraft-inequality characterization of alternation-depth-2 hazard-free formulas,
   establishing the exact depth `depth_2^u(MUX_n) = 2n + 2` for all `n ≥ 2` (**Theorem 31**:
   `thm31_alt_depth_two`).
7. [`LimitedHazard.lean`](Papers/lipics_itcs_2023_74/LimitedHazard.lean) &
   [`SimultaneousSeparation.lean`](Papers/lipics_itcs_2023_74/SimultaneousSeparation.lean) — Exact `size = 16` bound for
   `MUX_2` without `{u, u}` selector hazards via an explicit 16-leaf protocol and full-rank
   `16 × 16` block matrix (**Example 33**: `example33_mux2_noUU_size`), together with parametric
   simultaneous (`thm34_simultaneous`), optimal depth (`thm34_kBit_depth`), and optimal size
   (`thm34_kBit_size`) bounds for `k`-bit hazard-free formulas (**Theorem 34**), plus an explicit
   `5`-variable compiling witness (`f5Witness`, `thm34_k0_simultaneous_separation`) for simultaneous
   depth/size non-achievability at `k = 0`.

## Formalization Notes

- **Theorem 34 (Parametric Statement vs. Simultaneous Depth/Size Minima)**: Theorem 34 in `paper.tex`
  literally states that a single `k`-bit hazard-free formula simultaneously achieves depth at most
  `2 ⌈log₂(∑_{i≤k} choose n i)⌉ + 2k + depth(f)` and size at most
  `(∑_{i≤k} choose n i)² · 4^k · size(f)`. However, this literal simultaneous bound in terms of
  `depth(f)` and `size(f)` is false even at `k = 0`: no single De Morgan formula need
  simultaneously minimize both `depth(f)` and `size(f)`, as witnessed by the 5-variable function
  `Papers.lipics_itcs_2023_74.f5Witness` (`deMorganFormulaDepth f5Witness ≤ 3` and
  `deMorganFormulaSize f5Witness ≤ 5`, yet
  `Papers.lipics_itcs_2023_74.thm34_k0_simultaneous_separation` proves that no single De Morgan
  formula computes `f5Witness` with both `deMorganDepth F ≤ 3` and `deMorganLeafCount F ≤ 5`). The
  formalization repairs this via the true parametric construction
  `Papers.lipics_itcs_2023_74.thm34_simultaneous` (starting from any De Morgan formula `F` computing
  `f`, yielding a `k`-bit hazard-free formula `F'` of depth at most
  `2 * Nat.clog 2 (binomPrefixSum n k) + 2 * k + deMorganDepth F` and leaf count at most
  `(binomPrefixSum n k) ^ 2 * 4 ^ k * deMorganLeafCount F`), and instantiates it at a
  minimum-depth formula and at a minimum-size formula to obtain the two separate optimal bounds
  `Papers.lipics_itcs_2023_74.thm34_kBit_depth` and `Papers.lipics_itcs_2023_74.thm34_kBit_size`.
- **Minor Indexing Notation in Proposition 15**: In the source text (`paper.tex`),
  the recursive subfunction `F₀` in Proposition 15 is typographically written with selector bits
  `s₂, ..., s_{n-1}` rather than `s₂, ..., sₙ` (whereas `F₁` right below writes `s₂, ..., sₙ`). The
  formalization (`Papers.lipics_itcs_2023_74.prop15_mux_kw_succ`) uses the intended `n - 1`
  selector bits `s₂, ..., sₙ`.
- **Integer Bit-Exchange Bound in Theorem 34**: For any `k`-bit input pairs `(α, β)` sent via
  prefix subsets `A, B ⊆ Fin n` of cardinality at most `k`, sending each subset requires
  `Nat.clog 2 (binomPrefixSum n k)` bits, yielding the exact natural-number protocol depth bound
  `2 * Nat.clog 2 (binomPrefixSum n k) + 2 * k + deMorganDepth F`.
