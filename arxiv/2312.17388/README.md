# Formalization of `arxiv-2312.17388`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Title**: *Restricted slowly growing digits for infinite iterated function systems*
**Authors**: Gerardo González Robert, Mumtaz Hussain, Nikita Shulga, Hiroki Takahasi
**Source**: `arXiv:2312.17388v1` (*J. Math. Anal. Appl.* 542 (2025))
**Umbrella module**: `Papers.arxiv_2312_17388` (`Papers/arxiv_2312_17388/`)

## Formalization Notes

Paper: *Restricted slowly growing digits for infinite iterated function systems*
Authors: Gerardo González Robert, Mumtaz Hussain, Nikita Shulga, Hiroki Takahasi

All main theorems of the paper — Theorem 1.1, Theorem 1.2, Theorem 1.3, and Lemma 2.1 — hold unconditionally as stated with no formalization notes repairs.

One substantive sign discrepancy (plus one minor argument typo) occurs in the Generalised Lüroth Series
(GLS) example in Section 1.3:

### Note 1: Sign discrepancy `- l_n` instead of `+ l_n` in the Generalised Lüroth Series branch (`ε_n = 0`)

1. **Exact source location**: `main.tex`, Section 1.3.3, lines
   946–954:
   ```tex
   The map $T_{\varepsilon}$ induces the $\xi$-regular iIFS $\bff=(f_n)_{n\geq 1}$ given by
   \[
   f_n(x)
   =
   \begin{cases}
   - (r_n-l_n)x + r_n, &\text{ if } \varepsilon_n=1, \\
   (r_n-l_n)x - l_n, &\text{ if } \varepsilon_n=0.
   \end{cases}
   \]
   ```
2. **Mathematical counterexample**: Let `{(l_n, r_n] : n ∈ ℕ+}` be *any* GLS partition of `[0, 1]`
   satisfying `0 ≤ l_n < r_n ≤ 1`, pairwise disjointness of `(l_n, r_n]`, `∑_{n=1}^∞ (r_n - l_n) = 1`,
   and `r_n - l_n` non-increasing (`Dynamics.IsGLSPartition`, lines 912–916). Because at most one
   half-open interval `(0, r_n]` with `r_n > 0` can have left endpoint `0` without violating
   pairwise disjointness (`Dynamics.IsGLSPartition.eq_of_left_eq_zero`), there always exists an
   index `n ∈ ℕ+` with `l_n > 0` (`Dynamics.IsGLSPartition.exists_left_pos`; for instance, on the
   paper's dyadic example `l_n = 2^{-n}, r_n = 2^{-n+1}` on line 957, `l_1 = 1 / 2 > 0`). Taking the
   valid orientation sequence `ε_n = 0` for all `n ∈ ℕ+` and evaluating the verbatim formula at
   `x = 0 ∈ [0, 1]` gives
   `f_n(0) = (r_n - l_n) · 0 - l_n = -l_n < 0 ∉ [0, 1]`,
   so `f_n` fails to map `[0, 1]` into `[0, 1]` and `(f_n)_{n ≥ 1}` is not an iIFS on `[0, 1]`.
   Inverting the forward orientation-preserving branch `T(y) = (y - l_n) / (r_n - l_n)` on
   `y ∈ (l_n, r_n]` (`main.tex` line 924) yields `y = (r_n - l_n) x + l_n` (`+ l_n` rather than
   `- l_n`).
3. **Lean 4 counterexample and formalization**: `Dynamics.not_isInfiniteIFS_glsVerbatimIFS` in
   `Papers/arxiv_2312_17388/Examples.lean` proves that for every `l, r : ℕ+ → ℝ` satisfying
   `[Dynamics.IsGLSPartition l r]` (instantiated concretely by `Dynamics.instIsGLSPartitionDyadic`),
   `¬ Dynamics.IsInfiniteIFS (Dynamics.glsVerbatimIFS l r fun _ ↦ 0)`.
4. **Sharp amended theorem**: `Dynamics.glsIFS` in `Papers/arxiv_2312_17388/Examples.lean` replaces
   `- l n` with `+ l n` on the `ε n ≠ 1` branch and proves `Dynamics.isInfiniteIFS_glsIFS` (with
   explicit contraction parameters `m = 1` and `ρ = r 1 - l 1`, `Dynamics.glsIFS_contraction`),
   `Dynamics.isBoundedDistortionIFS_glsIFS` (with `κ = 1`, `Dynamics.glsIFS_bdp_one`),
   `Dynamics.isXiRegularIFS_glsIFS` (with `ξ n = 1 / (r n - l n)`), branch inversion
   `Dynamics.glsMap_glsIFS`, and the non-`d`-decaying dyadic witness
   `Dynamics.not_isDecayIFS_dyadicGLS`.

#### Minor typographical note (no hypothesis impact)

- **`main.tex`, line 944**: writes
  `T_{\varepsilon}(x) = \varepsilon(x) S(x) + (1 - \varepsilon(x)) T(\varepsilon)` with `T(\varepsilon)`
  in place of `T(x)`. `Dynamics.glsMap` in `Papers/arxiv_2312_17388/Examples.lean` evaluates the
  second summand at `x` (`(1 - glsEpsMap l r ε x) * glsMapT l r x`), matching the intended forward
  GLS map inverted by `Dynamics.glsMap_glsIFS`.

## Source & Attribution

- **Title**: *Restricted slowly growing digits for infinite iterated function systems*
- **Author(s)**: Gerardo González Robert, Mumtaz Hussain, Nikita Shulga, Hiroki Takahasi
- **Copyright**: Copyright © 2023 Gerardo González Robert, Mumtaz Hussain, Nikita Shulga, Hiroki Takahasi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.17388 (`arXiv:2312.17388`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete, `sorry`-free Lean 4 formalization of `arXiv:2312.17388` in
`namespace Dynamics` using `[0, 1]`-intrinsic calculus (`ContDiffOn ℝ 1 _ (Set.Icc 0 1)` and
`derivWithin _ (Set.Icc 0 1)`), Mathlib's Hausdorff measure and dimension (`MeasureTheory.dimH`),
and `PaperLib.Algebra.ContinuedFractions.Evaluation` (`GenContFract.infEvalInt`,
`GenContFract.cfDigit`).

## Module Guide

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2312_17388/Defs.lean` | Canonical carriers and `Prop` mixin classes (`IsInfiniteIFS`, `IsXiRegularIFS`, `IsDecayIFS`, `IsBoundedDistortionIFS`, `ifsProj`, `ifsAttractor`, `ifsDigit`, `minDigit`, `divergentDigitSet`, `convergenceExponent`, `slowlyGrowingDigitSet`, `productThreshold`, `weightedProductDigitSet`, `hirstSet`, `hirstExponent`, `IsCantorIntervalFamily`, `cantorKids`, `cantorLimitSet`). |
| `Papers/arxiv_2312_17388/CantorLowerBound.lean` | Section 2: structural properties of `IsCantorIntervalFamily`, grandchild pairwise-distance sets, Lemma 2.1 (`le_dimH_cantorLimitSet`), and the classical middle-thirds Cantor witness (`one_div_four_le_dimH_middleThirdsCantorFamily`). |
| `Papers/arxiv_2312_17388/InfiniteIFS.lean` | Sections 1.1–1.2: word regularity, monotonicity, Open Set Condition separation, convergence of `ifsProj`, countability of the non-unique coding locus (`IsInfiniteIFS.countable_nonUnique_ifsProj`), global uniqueness of divergent codings (`IsInfiniteIFS.ifsDigit_ifsProj_of_tendsto_atTop`), BDP cylinder diameter bounds, and the Cao–Wang–Wu upper bound `dimH_divergentDigitSet_le`. |
| `Papers/arxiv_2312_17388/Examples.lean` | Section 1.3: Koebe–Rényi second-derivative and affine BDP criteria, Regular Continued Fractions (`rcfIFS`, `2`-decaying), Lüroth expansions (`lurothIFS`, `2`-decaying), Quadratic Gauss map (`quadGaussIFS`, `3`-decaying), Generalised Lüroth Series (`glsIFS`, `IsGLSPartition`), the compiling formalization note disproof `not_isInfiniteIFS_glsVerbatimIFS`, and the dyadic non-`d`-decaying witness `not_isDecayIFS_dyadicGLS`. |
| `Papers/arxiv_2312_17388/OneDigit.lean` | Section 3.1: unified `m ≥ 1` Cantor subtree lower bound `le_dimH_slowlyGrowingDigitSet`, Theorem 1.2 (`dimH_slowlyGrowingDigitSet`), and the exact Cao–Wang–Wu dimension formula (`dimH_divergentDigitSet`). |
| `Papers/arxiv_2312_17388/ProductReduction.lean` | Section 3.2 subset reduction (`exists_slowlyGrowing_subset_weightedProductDigitSet`) and the exact symbolic, attractor, digit, and Hirst-set bridges between `rcfIFS` and `GenContFract` (`ifsProj_rcfIFS`, `ifsAttractor_rcfIFS`, `ifsDigit_rcfIFS`, `hirstSet_eq_divergentDigitSet_rcfIFS`, `hirstSlowlyGrowingSet_eq_slowlyGrowingDigitSet_rcfIFS`). |
| `Papers/arxiv_2312_17388/ProductDigits.lean` | Section 3.2 & Section 1: Theorem 1.3 (`dimH_weightedProductDigitSet`, `dimH_weightedProductDigitSet_and_slowlyGrowing`), consecutive and arithmetic-progression specializations (`dimH_consecutiveProductDigitSet`, `dimH_arithProgProductDigitSet`), Theorem 1.1 (`dimH_hirstSet_slowlyGrowing`), Hirst–Wang–Wu (`dimH_hirstSet`), Good's theorem (`dimH_hirstSet_univ`), and joint intended-domain non-vacuity witnesses across all four canonical iIFS families. |
