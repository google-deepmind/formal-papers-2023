# Permutations that Separate Close Elements, and Rectangle Packings in the Torus

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Simon R. Blackburn** and **Tuvi Etzion**,
*"Permutations that Separate Close Elements, and Rectangle Packings in the Torus"*,
[`arXiv:2306.03685`](https://arxiv.org/abs/2306.03685)
(published in *The Electronic Journal of Combinatorics*, 2024,
DOI [`10.37236/12711`](https://doi.org/10.37236/12711)).

All definitions, lemmas, propositions, theorems, corollaries, concrete examples, and non-vacuity witnesses from `main.tex` are formalized inside `namespace Papers.arxiv_2306_03685` on canonical `Mathlib` (`ZMod n`, `Equiv.Perm`, `SimpleGraph`) and `PaperLib` (`ZMod.leeWeight`) carriers under standard Lean axioms.

## Source & Attribution

- **Title**: *Permutations that Separate Close Elements, and Rectangle Packings in the Torus*
- **Author(s)**: Simon R. Blackburn, Tuvi Etzion
- **Copyright**: Copyright © 2024 Simon R. Blackburn, Tuvi Etzion (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.03685 (`arXiv:2306.03685v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

1. **`k = 1` boundary in `σ(n, k)` (`main.tex:65,74,77,153`):**
   The source states `1 ≤ k < n` when defining `σ(n, k)` as the largest `s` admitting an `(s, k)`-clash-free permutation of `ZMod n`. When `k = 1` and `n ≥ 2`, `1 ≤ ZMod.leeWeight (π i - π j)` holds for every permutation `π` and all distinct `i, j`, so every permutation is `(s, 1)`-clash-free for every `s : ℕ` and no largest `s` exists (`Papers.arxiv_2306_03685.counterexample_k_eq_one`). Theorems about `sigma n k` are therefore formalized under the sharp hypothesis `2 ≤ k` and `k < n`, while the existence characterization (`Papers.arxiv_2306_03685.thm_main_iff` for `main.tex:161`) holds for all `1 ≤ k < n`.
2. **Inequality direction in the `r > s` case of Theorem 1 (`main.tex:167-168`):**
   In the proof of `thm:main` when `r > s`, the source writes `⌊(n - 1) / s⌋ ≤ k + 1` and `⌊(n - 1) / s⌋ - 1 ≤ k`, which does not hold in general (e.g. `(n, k) = (26, 9)` gives `s = 2`, `r = 8`, `⌊25 / 2⌋ = 12 ≰ 10`, verified in `Papers.arxiv_2306_03685.counterexample_proof_ineq_main_167`). The true inequality is `k + 1 ≤ ⌊(n - 1) / s⌋` (equivalently `(k + 1) * s ≤ n` when `s ≥ 2`, with `s = 1` handled directly), which is the direction used to obtain a `(k, s)`-clash-free permutation in `Papers.arxiv_2306_03685.sigma_eq_div_of_ge_or_eq`.
3. **Cycle-length typo in the proof of Lemma 6 (`main.tex:323`):**
   The statement of `lem:intersection` (`main.tex:320`) correctly asserts that `τ` is a `d_s`-cycle and `ρ` is a `d_k`-cycle, whereas the proof (`main.tex:323`) writes `n / d_s`-cycle and `n / d_k`-cycle. `Papers.arxiv_2306_03685.lemma_intersection` formalizes the exact statement (`orderOf_tau = d_s`, `orderOf_rho = d_k`).
4. **Partial-sum bound in jumper Condition 3 (`main.tex:476`):**
   Condition 3 of an `(s, k, n)`-jumper in `main.tex:476` states: *"The `d_k` partial sums `∑_{i=0}^{ℓ-1} b_i` where `0 ≤ ℓ < d_s` are distinct modulo `d_k`."* When `d_s < d_k`, restricting `ℓ` to `0 ≤ ℓ < d_s` fails to rule out modular collisions among the `d_k` partial sums and breaks injectivity of the map constructed at `main.tex:575` (verified on `(n, s, k) = (216, 10, 21)` with `a_t = 3`, `b_t = (t mod 3) + 1` in `Papers.arxiv_2306_03685.counterexample_jumper_literal_lt_ds`). In accordance with `main.tex:554,573,581`, `Papers.arxiv_2306_03685.IsJumper` uses the sharp index range `0 ≤ ℓ < d_k`.
5. **Minor indexing typos in Section 4 (`main.tex:552,555,559`):**
   In `main.tex:552` the index recursion holds for `i ≥ 0`; in `main.tex:555` the repeating rectangle is `R_{(n / d_s)}` rather than `R_{(n / d_k)}`; and in `main.tex:559` `-(n / (d_s d_k)) σ_b ≡ 0 (mod n)` yields `σ_b ≡ 0 (mod d_s d_k)`.

## Module Overview

| Module | Contents | Lines |
| --- | --- | ---: |
| `Papers/arxiv_2306_03685/` | Thin umbrella re-exporting all package modules | 60 |
| `Papers/arxiv_2306_03685/Defs.lean` | `IsClashFree`, `sigma`, `rectCells`, rectangle packing iff, `k = 1` counterexample, standing non-vacuity | 457 |
| `Papers/arxiv_2306_03685/KnownBounds.lean` | Mammoliti–Simpson upper bound & Theorem 3.7, Blackburn's theorem, Theorem 1 bullet 1 | 1021 |
| `Papers/arxiv_2306_03685/StructureBase.lean` | `lem:rowcolumnfree`, `lem:touching`, `lem:threadsize`, clockwise/anticlockwise predicates | 1217 |
| `Papers/arxiv_2306_03685/StructureGaps.lean` | Torus closure, orientation dichotomy, gap rectangles, `lem:warpweft` | 1469 |
| `Papers/arxiv_2306_03685/StructureThreads.lean` | `tau`/`rho` cyclic actions (`lem:intersection`), `thm:gap`, `cor:bad_parameters` | 467 |
| `Papers/arxiv_2306_03685/Construction.lean` | Planar lattice packing and explicit construction (`thm:existence`) | 1249 |
| `Papers/arxiv_2306_03685/MainTheorem.lean` | `thm:main`, iff characterization, 8 small open cases, `fig:perm_example` | 287 |
| `Papers/arxiv_2306_03685/JumpersBase.lean` | `IsJumper`, `ℓ < d_s` counterexample, `n = 216` jumpers, jumper existence, `lem:coprime` | 636 |
| `Papers/arxiv_2306_03685/JumpersMap.lean` | Coordinate equivalences, `permToJumper`, `isJumper_permToJumper` | 991 |
| `Papers/arxiv_2306_03685/Jumpers.lean` | `jumperToPerm`, inverse proofs, explicit bijection `thm:extremal_perms` | 598 |

## Source-to-Lean Correspondence

| Paper Item | Source Location | Lean Declaration (`Papers.arxiv_2306_03685.*`) |
| --- | --- | --- |
| `(s, k)`-clash-free & `σ(n, k)` | `main.tex:58-74` | `IsClashFree`, `sigma`, `counterexample_k_eq_one` |
| Rectangle packing equivalence | `main.tex:81` | `rectCells`, `isClashFree_iff_pairwiseDisjoint_rectCells` |
| `fig:perm_example` (`n=40, k=s=6`) | `main.tex:83-138` | `figPermExample40`, `figPermExample40_isClashFree` |
| Mammoliti–Simpson upper bound | `main.tex:74` | `sigma_le_div` |
| Mammoliti–Simpson Theorem 3.7 | `main.tex:142-146` | `mammolitiSimpson_thm_3_7` |
| Blackburn (2023) / Eq. (1) | `main.tex:75-79` | `exists_isClashFree_pred`, `sigma_mem_pair` |
| Small open parameter cases | `main.tex:147,163` | `sigma_examples_small` |
| Theorem 1 (`thm:main`) & Eq. (line 161) | `main.tex:151-161` | `thm_main`, `thm_main_iff` |
| Lemma 2 (`lem:rowcolumnfree`) | `main.tex:188-191` | `lemma_rowcolumnfree` |
| Lemma 3 (`lem:touching`) | `main.tex:198-201` | `lemma_touching` |
| Lemma 4 (`lem:threadsize`) | `main.tex:208-211` | `lemma_threadsize` |
| Clockwise / anticlockwise dichotomy | `main.tex:216-246` | `IsClockwise`, `IsAnticlockwise`, `isClockwise_or_isAnticlockwise` |
| Lemma 5 (`lem:warpweft`) | `main.tex:248-253` | `torusAdj`, `freeCellGraph`, `cellsAbove`, `gapRegion`, `topGapHeight`, `lemma_warpweft` |
| Lemma 6 (`lem:intersection`) | `main.tex:318-321` | `lemma_intersection` |
| Theorem 7 (`thm:gap`) | `main.tex:326-329` | `thm_gap`, `thm_gap_of_params` |
| Corollary 8 (`cor:bad_parameters`) | `main.tex:336-339` | `corollary_bad_parameters`, `sigma_eq_div_sub_one_of_bad_family` |
| Theorem 9 (`thm:existence`) | `main.tex:347-350` | `thm_existence`, `constructionPerm`, `isClashFree_constructionPerm` |
| `(s, k, n)`-jumpers & `J(s, k, n)` | `main.tex:472-480` | `IsJumper`, `jumperSet`, `counterexample_jumper_literal_lt_ds` |
| Concrete `n = 216` jumpers & existence | `main.tex:482-484` | `jumper_examples_216`, `exists_isJumper`, `exists_isJumper_default` |
| Lemma 10 (`lem:coprime`) | `main.tex:527-533` | `lemma_coprime`, `lemma_coprime_int` |
| Theorem 11 (`thm:extremal_perms`) | `main.tex:545-548` | `thm_extremal_perms`, `thm_extremal_perms_of_params`, `extremalPermsEquiv` |

## Verification

Verified on Lean `v4.36.0` by building `Papers.arxiv_2306_03685` cleanly with zero `sorry`s, zero linter warnings, and standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
