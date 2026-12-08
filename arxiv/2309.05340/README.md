# Commutator Nilpotency for Somewhere-to-Below Shuffles (`arXiv:2309.05340v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Darij Grinberg, *Commutator nilpotency for somewhere-to-below shuffles*
(`arXiv:2309.05340v2`, source `s2b2.tex` dated version 2.0, September 20, 2023), verified
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Reference source: Darij Grinberg, *Commutator nilpotency for somewhere-to-below shuffles*,
`s2b2.tex` (`arXiv:2309.05340v2`, version 2.0, September 20, 2023).

All theorem, proposition, lemma, and corollary statements in the compiled paper hold verbatim as
stated. The single mathematical discrepancy recorded below occurs inside a proof sketch and does
not affect the truth of the proposition itself.

### 1. Index slip in the proof sketch of Proposition `prop.tn-2-three` (c)

- **Location**: Section 8.4, proof sketch of Proposition `prop.tn-2-three` (c),
  `s2b2.tex`, lines 2527–2531.
- **Compiled text**: After reducing to `u, v, w ∈ [n - 1]` and handling the cases `v = n - 1`
  and `w = n - 1`, the proof concludes:
  > Thus, WLOG assume that neither $v$ nor $w$ equals $n-1$. Hence, $v, w \in [n-2]$. Therefore,
  > Theorem `thm.right-bound` shows that $[t_u, t_{n-2}][t_v, t_{n-2}] = 0$, which yields our
  > claim again.
- **Note**: At this point in the argument, `u` is only known to lie in `[n - 1]` (not
  necessarily `[n - 2]`), so Theorem `thm.right-bound` does not apply to the first pair
  `[t_u, t_{n-2}] * [t_v, t_{n-2}]`. Indeed, this intermediate vanishing fails under all standing
  assumptions (`n = 4 ≥ 3`, `k = ℤ`, `u = 3 ∈ [n - 1]`, `v = 1 ∈ [n - 2]`, `w = 1 ∈ [n - 2]`):
  in `ℤ[S_4]`, `[t_3, t_2] * [t_1, t_2] ≠ 0`.
- **Compiling counterexample**: `Papers.arxiv_2309_05340.counterexample_four` in
  `Papers/arxiv_2309_05340/LiftedBounds.lean` proves
  ```lean
  ⁅somewhereToBelow ℤ 4 3, somewhereToBelow ℤ 4 2⁆ *
    ⁅somewhereToBelow ℤ 4 1, somewhereToBelow ℤ 4 2⁆ ≠ 0
  ```
  (in fact, evaluating the natural action on `Fin 4 → ℤ` gives `-18 ≠ 0`).
- **Resolution**: Since `v, w ∈ [n - 2]` and `2 * 2 ≥ n - (n - 2) + 2 = 4`, Theorem
  `thm.right-bound` applies to the *last* two factors, giving
  `[t_v, t_{n-2}] * [t_w, t_{n-2}] = 0`, and multiplying on the left by `[t_u, t_{n-2}]` yields
  `[t_u, t_{n-2}] * [t_v, t_{n-2}] * [t_w, t_{n-2}] = 0` directly. Proposition `prop.tn-2-three`
  (c) holds as stated and is proved via this corrected application in
  `Papers.arxiv_2309_05340.lie_sub_two_triple_eq_zero`
  (`Papers/arxiv_2309_05340/LiftedBounds.lean`).

## Source & Attribution

- **Title**: *Commutator nilpotency for somewhere-to-below shuffles*
- **Author(s)**: Darij Grinberg
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2309.05340 (`arXiv:2309.05340v2`, `s2b2.tex` version 2.0, September 20, 2023; initial arXiv submission 2023-09-11); arXiv math.CO (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview & Carriers

Let `k` be a commutative ring and `n : ℕ`. We model the symmetric group `S_n` as
`Equiv.Perm (Fin n)` (with 1-based paper indices `1, ..., n` mapped to `0, ..., n - 1 : Fin n`,
and continental permutation multiplication `(π * σ) x = π (σ x)`) and its group algebra
`k[S_n]` as `MonoidAlgebra k (Equiv.Perm (Fin n))`, equipped with the ring commutator
`⁅a, b⁆ = a * b - b * a`.

The `ℓ`-th **somewhere-to-below shuffle** (`1 ≤ ℓ ≤ n`) is defined as

```lean
somewhereToBelow k n ℓ = ∑ w ∈ Finset.Icc ℓ n, MonoidAlgebra.single (cycIcc n ℓ w) (1 : k)
```

where `cycIcc n v w` wraps Mathlib's `Fin.cycleIcc` to represent the cycle `(v ⟹ w)` sending
`v ↦ v + 1 ↦ ⋯ ↦ w ↦ v`.

All declarations live inside `namespace Papers.arxiv_2309_05340` and are re-exported by
`Papers/arxiv_2309_05340/`.

## Scope

- **Formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)**:
  Every theorem, proposition, lemma, and corollary in Sections 2–10.1 of `s2b2.tex` — including
  the three Section 10.1 propositions left to the reader — together with both concrete
  counterexamples in `ℤ[S_4]` and `ℤ[S_6]` from Section 8.4, the optimal-exponent conjecture
  predicate of Section 10.2 (plus its proved combined upper bound), and the one-sided cycle
  shuffle definition and `t_n`-invariance remark of Section 10.4.
- **Not formalized as theorems**: Open questions (Section 10.1, 10.2, 10.4), the unproved
  Section 10.3 Iwahori–Hecke algebra conjecture, and the SageMath computational remarks in
  Remark `rmk.ti+kti`, Eq. `(eq.dimQ)`, and Section 10.4 Example (`n = 6, 7`).

## Module Structure & Source Correspondence

| Module | Source sections | Main declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2309_05340/Basic.lean` | Sections 2–4 | `simpleTransposition`, `cycIcc`, `somewhereToBelow`, `cycIcc_eq_prod_simpleTransposition` (`prop.cycpq.sss`), `cycIcc_eq_simpleTransposition_mul` / `cycIcc_eq_mul_simpleTransposition` (`prop.cycpq.rec`), `conj_formPerm` (`prop.cyc-conj`), `cycIcc_comm_lem1` (`lem.jpiq1`), `cycIcc_comm_lem2` (`lem.jpiq2`), `simpleTransposition_mul_cycIcc` (`lem.suip`), `cycIcc_mul_cycIcc` (`lem.cyc-ijk`), `somewhereToBelow_eq_sum` (`prop.tl-as-sum`), `somewhereToBelow_eq_one_add_mul` (`cor.tl-via-tl+1`), `commute_perm_somewhereToBelow` (`lem.commute-with-tj`), `cycIcc_mul_somewhereToBelow` / `lie_cycIcc_somewhereToBelow` (`lem.commute-with-tj-specific`) |
| `Papers/arxiv_2309_05340/QuadraticIdentities.lean` | Sections 5–7 | `somewhereToBelow_succ_mul` / `somewhereToBelow_succ_mul'` (`thm.ti+1ti`), `lie_somewhereToBelow_succ` / `lie_somewhereToBelow_succ_mul` / `lie_somewhereToBelow_succ_sq` (`cor.titi+12=0`), `somewhereToBelow_add_two_mul_sub_one` (`thm.ti+2ti`), `lie_somewhereToBelow_add_two_mul_sub_one` (`cor.titi+2ti-1`), `one_add_simpleTransposition_mul_lie_succ` (`lem.1+si+1titi+1`), `one_add_simpleTransposition_mul_lie_pred` (`lem.1+sjtj-1tj`), `lie_somewhereToBelow_eq_lie_prod_mul` / `lie_somewhereToBelow_eq_prod_mul_lie` (`lem.ti-to-tj-1`), `lie_somewhereToBelow_mul_pred` (`cor.titjtj-1`), `one_add_simpleTransposition_mul_lie` (`thm.1+sjtitj`), `somewhereToBelow_sub_one_mul_lie_sub_one` (`cor.tn-1titn-1=0`) |
| `Papers/arxiv_2309_05340/RightBound.lean` | Sections 8.1–8.3 | `sPlus` (`def.si+`), `HLeftIdeal` (`def.Hkj`), `HLeftIdeal_eq_top_of_not_mem` (`rmk.Hnj`), `HLeftIdeal_mono_right` / `HLeftIdeal_mono_left` / `HLeftIdeal_sub_one_eq` (`lem.Hkj.some-basics*`), `sPlus_mul_cycIcc` (`lem.su+ip`), `sPlus_pred_mul_sub` (`lem.sj-1+0`), `sPlus_mul_somewhereToBelow_mem` / `sPlus_mul_somewhereToBelow_sub_one_mem` (`lem.4`), `sPlus_mul_diff_mem` (`lem.4+0`), `sPlus_mul_lie_pred_mem` (`lem.5`), `mul_lie_mem_HLeftIdeal` (`lem.6`), `fin_prod_lie_mem_HLeftIdeal` (`lem.right-bound-1`), `right_bound` (`thm.right-bound`), `lie_pow_eq_zero_of_le` (`lem.right-bound-m-1`), `lie_pow_eq_zero_of_two_mul_ge` (`cor.right-bound-m`), `lie_pow_ceil_eq_zero` / `lie_pow_natCeil_eq_zero` (`cor.right-bound`) |
| `Papers/arxiv_2309_05340/LiftedBounds.lean` | Section 8.4 | `counterexample_four`, `counterexample_six`, `lie_somewhereToBelow_ne_zero_four`, `lie_somewhereToBelow_ne_zero_six`, `lie_sub_one_mul_lie_sub_one` (`cor.titn-1`), `lie_sub_two_mul_lie_simpleTransposition` / `lie_sub_two_mul_lie_sub_one_sub_two` / `lie_sub_two_triple_eq_zero` (`prop.tn-2-three`) |
| `Papers/arxiv_2309_05340/LeftBound.lean` | Section 9 | `muElem` (`def.muij`, `def.muij2`), `lie_eq_muElem_mul` (`lem.com-mu`), `commute_lie_of_commute` (`lem.abc=cab`), `lie_mul_muElem` (`lem.move-mu`), `lie_mul_muElem_eq_zero_or_mem` (`lem.increase-mu`), `lie_mul_muElem_mem_ext` (`lem.increase-mu2`), `list_rev_prod_lie_mul_muElem_mem` (`lem.left-bound-1`), `left_bound` (`thm.left-bound`), `lie_pow_sub_add_one_eq_zero` (`cor.left-bound`) |
| `Papers/arxiv_2309_05340/FurtherIdentities.lean` | Section 10 | `somewhereToBelow_eq_sum_prod_add_prod_mul`, `lie_somewhereToBelow_eq_lie_prod_simple_mul_succ_mul`, `bPoly`, `bPoly_eq_somewhereToBelow_mul` (Section 10.1 Propositions), `lie_pow_min_eq_zero`, `optimalNilpotencyConjecture` (Section 10.2), `oneSidedCycleShuffle`, `lie_oneSidedCycleShuffle_update_last` (Section 10.4) |
| `Papers/arxiv_2309_05340/` | Umbrella | Re-exports all six modules above |

## Building

```bash
lake build
```
