# A Universal Right Tail Upper Bound for Supercritical Galton–Watson Processes with Bounded Offspring

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of John Fernley and Emmanuel Jacob, *A universal right tail upper bound for supercritical Galton-Watson processes with bounded offspring* (`arXiv:2307.07241v2`, 2024-01-11; originally submitted 2023-07-14).

## Formalization Notes

All notes below concern the compiled LaTeX source `main.tex` (`arXiv:2307.07241v2`, 2024-01-11). Neither discrepancy affects the validity of Theorem 1.1, Lemma 2.1, or Lemma 2.2 themselves, and all main results hold unconditionally as proved in the Lean 4 modules.

### 1. Poisson parameter simplification and intermediate Chernoff bound (`Section 2, lines 404–413`)

- **Source location**: `main.tex` (`arXiv:2307.07241v2`), Section 2, proof of Lemma 2.1, lines 404–413.
- **Note**:
  1. Line 406 writes `\mathrm{Pois}\left(\frac{3}{8} \cdot \frac{16}{15}\right) = \mathrm{Pois}\left(\frac{1}{3}\right)`, whereas the exact arithmetic product is `\frac{3}{8} \cdot \frac{16}{15} = \frac{2}{5} > \frac{1}{3}`. Consequently, `\mathrm{Pois}(1/3)` is strictly stochastically dominated by `\mathrm{Pois}(2/5)`.
  2. Lines 409–412 continue with `m = 1/3` and bound `\mathbb{P}(\mathrm{Pois}(mr) \ge r) \le e^{-mr} (em)^r \le (em)^r = e^{-(\log 3 - 1) r}`. At the true Poisson mean `m = 2/5`, dropping the leading factor `e^{-mr}` yields `(e m)^r = (2e/5)^r > 1`, which fails to decay exponentially (although retaining the full Chernoff bound `e^{-mr} (em)^r = (e^{3/5} \cdot 2/5)^r` does remain strictly below `e^{-(\log 3 - 1) r} = (e/3)^r`).
- **Lean counterexamples** (`Papers/arxiv_2307_07241/MainTheorem.lean`):
  - `Papers.arxiv_2307_07241.erratum_poisson_rate_product_ne`: `(3 / 8 : ℝ) * (16 / 15) = 2 / 5 ∧ (3 / 8 : ℝ) * (16 / 15) ≠ 1 / 3`.
  - `Papers.arxiv_2307_07241.erratum_poissonMeasure_tail_lt`: `(poissonMeasure (1 / 3 : ℝ≥0)).real (Ici 1) < (poissonMeasure (2 / 5 : ℝ≥0)).real (Ici 1)`.
  - `Papers.arxiv_2307_07241.erratum_exp_mul_poisson_rate_gt_one`: `1 < Real.exp 1 * ((3 / 8 : ℝ) * (16 / 15))`.
- **Formalization resolution** (`Papers/arxiv_2307_07241/InternalNodes.lean`):
  - `Papers.arxiv_2307_07241.gwTreeMeasure_real_exists_le_numInternal_le` and `Papers.arxiv_2307_07241.gwTreeMeasure_real_numInternal_ge_le` prove Lemma 2.1 directly without passing through Poisson stochastic domination, by running an `ℝ≥0∞` moment generating function induction on the depth-truncated tree using the sharp child-weight estimate `\sum_{c \in \mathrm{children}} p_c \le 17/64` and the exact inequality `(3 / e) \exp(17/64) < 2`.

### 2. Zero-internal-node boundary case (`|i_T| = 0`) in the conditional leaf-weight, mean, and variance bounds (`Section 2, lines 441–447`)

- **Source location**: `main.tex` (`arXiv:2307.07241v2`), Section 2, proof of Lemma 2.2, lines 441–447.
- **Note**: Conditionally on the exploration tree `T`, the proof states:
  1. Line 441: `\sum_{\ell \in L_T} \mathbb{E}[W_n^{\ell}] \le \sum_{\ell \in L_T} m^{-|\ell|} \le 3 a d |i_T|`.
  2. Line 445: `\sum_{\ell \in L_T} \mathrm{Var}\,W_n^{\ell} \le \left(1 + \frac{d}{m-1}\right) 3 a d |i_T| \le \frac{m}{m-1} 3 a d^2 |i_T| = \frac{3}{8} a^2 d^2 |i_T|`.
  3. Line 447: `\mathbb{E}[W_n \mid T] \le 4 a d |i_T|`.

  Every bound holds whenever `|i_T| \ge 1`, since each internal node contributes at most `3 a d` to the child-weight sum. On the positive-probability event where the root never triggers (`|i_T| = 0`), `T` consists solely of the root leaf `(word = [], type = 0)`, so all three right-hand sides equal `0`, whereas `\sum_{\ell \in L_T} m^{-|\ell|} = m^0 = 1 > 0`, `\mathbb{E}[W_n \mid T] > 0` (for example `W_0 = 1`), and `\mathrm{Var}(W_n \mid T) > 0` for `n \ge 1` under non-deterministic bounded supercritical offspring distributions.
- **Lean counterexamples** (`Papers/arxiv_2307_07241/MainTheorem.lean`, constructed on the bounded supercritical offspring law `binaryOffspringMeasure (1/4) 0 (3/4)` with `d = 2`, `m = 3/2`, satisfying all standing assumptions of the paper, at the positive-probability tree `T = ExploreTree.leaf [] 0` with `|i_T| = 0`):
  - `Papers.arxiv_2307_07241.erratum_leafWeightSum_at_numInternal_zero` (line 441): `(gwTreeMeasure μ) {T = leaf [] 0} ≠ 0`, `T.numInternal = 0`, and `3 * a * 2 * |i_T| = 0 < 1 = ∑_{j ∈ ℓ_T} m^{-k_j}`.
  - `Papers.arxiv_2307_07241.erratum_condVar_martingale_at_numInternal_zero` (line 445): `0 < Var(W_1 ∣ T = leaf [] 0)` while `(3/8) * a^2 * 2^2 * |i_T| = 0`.
  - `Papers.arxiv_2307_07241.erratum_condExp_martingale_at_numInternal_zero` (line 447): `4 * a * 2 * |i_T| = 0 < 1 = 𝔼[W_0 ∣ T = leaf [] 0]`.
- **Amended formulation and proof resolution** (`Papers/arxiv_2307_07241/ExploreTree.lean` and `Papers/arxiv_2307_07241/BernsteinTail.lean`):
  - `Papers.arxiv_2307_07241.leafWeightSum_le_of_isBounded` adds the exact hypothesis `1 ≤ T.numInternal` under which `\sum_{\ell \in L_T} m^{-|\ell|} \le 3 a d |i_T|` holds sharply.
  - `Papers.arxiv_2307_07241.cond_gwTreeMeasure_martingale_ge_five_mul_le` handles `|i_T| = 0` separately (when the root never triggers, `W_n ≤ a d < 5 a d r` deterministically for every `r ≥ 1`, so the tail event `{W_n ≥ 5 a d r} ∩ {|i_T| = 0}` is empty) and applies the Bennett/FKG bound to trees with `1 ≤ |i_T| < r`.

## Source & Attribution

- **Title**: *A universal right tail upper bound for supercritical Galton-Watson processes with bounded offspring*
- **Authors / Creators**: John Fernley (Alfréd Rényi Institute of Mathematics, Budapest, Hungary) and Emmanuel Jacob (École Normale Supérieure de Lyon, France)
- **Copyright**: Copyright © 2023 John Fernley and Emmanuel Jacob (retained under the source license; no separate copyright notice appears in the preprint source)
- **Source Preprint**: [arXiv:2307.07241](https://arxiv.org/abs/2307.07241) (formalized version: `arXiv:2307.07241v2`, updated 2024-01-11; originally submitted 2023-07-14)
- **Source License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work and this adaptation are provided "as is" without warranties of any kind (see Section 5 of CC BY 4.0).
- **Modification / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2307_07241/`, the modules under `Papers/arxiv_2307_07241/`, and `README.md`) is an AI-generated adapted work derived from the source preprint.
- **Non-Endorsement Notice**: Nothing in this formalization implies endorsement by the original authors or copyright holders.

## Scope & Overview

This formalization covers Sections 1–2 of `main.tex` (`arXiv:2307.07241v2`) unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound` — no custom axioms and no unproven assumptions):

- **Canonical Ulam–Harris tree space**: On `(List ℕ → ℕ, gwTreeMeasure μ)`, we construct the breadth-first exploration tree `ExploreTree` and its depth-truncated realization `gwExploreDepth`, prove the recursive generation bound, the exponential tail on internal nodes, and the conditional Bernstein inequality given fewer than `r` internal nodes, and deduce Theorem 1.1 with explicit constants `c₁ = 2` (or `c₁ = 1` for large `x`) and `c₂ = (log 3 - 1) / 40` across all `n ∈ ℕ ∪ {+∞}` and `x ≥ 0`.
- **Arbitrary probability spaces**: Using an i.i.d. array `(ξ_{n,i})` with law `μ` on any probability space `(Ω, P)` and the Galton–Watson recursion `Z₀ = 1`, `Z_{n+1} = ∑_{i < Z_n} ξ_{n,i}`, we prove `ae_tendsto_of_gwProcess_rec` (unconditional almost-sure convergence of `Z_n / m^n` to a nonnegative limit `W_inf`) and transfer all tail bounds (`tail_GWBall`, finite-`n` and `W_inf` bounds, and the large-`x` `c₁ = 1` specialization) via exact law equivalence (`hasLaw_gwDescendantMeasure_of_rec`, `hasLaw_gwMartingale_of_gwProcess_rec`).
- **Non-degeneracy witness**: `exists_nontrivial_tail_GWBall_witness` verifies that all hypotheses of `tail_GWBall` hold simultaneously on a concrete non-degenerate supercritical distribution (`binaryOffspringMeasure (1/4) 0 (3/4)`, with `d = 2` and `m = 3/2`) both on the canonical tree space and on `Measure.infinitePi`.

Two small proof-step discrepancies in Section 2 of `arXiv:2307.07241v2` (`(3/8) * (16/15) = 2/5 ≠ 1/3` with `(em)^r > 1` at `m = 2/5`, and the `|i_T| = 0` boundary case of the conditional leaf-weight, conditional expectation, and conditional variance bounds) are bypassed cleanly in the Lean proofs and documented with Lean counterexamples in `## Formalization Notes`.

## Module Structure & Source Correspondence

| Module | Mathematical Role | Key Declarations | Source Correspondence (`main.tex`, `arXiv:2307.07241v2`) |
|:--- |:--- |:--- |:--- |
| [BfsTrace.lean](Papers/arxiv_2307_07241/BfsTrace.lean) | Breadth-first generation lists, finite bounded-word blocks, single-node BFS stopping trace | `ulamHarrisGenList`, `gwTriggers`, `GWTriggerTrace`, `gwBfsTrace`, `children_gen_partition_of_gwBfsTrace`, `sum_children_weight_le_of_isBounded` | Section 2, one-step BFS exploration |
| [ExploreTree.lean](Papers/arxiv_2307_07241/ExploreTree.lean) | Multitype exploration tree `T`, depth truncation, leaf-cylinder geometry, recursive generation and leaf-weight bounds | `ExploreTree`, `gwExploreDepth`, `exists_le_numInternal_iff`, `gwExploreDepth_eq_iff_of_depth_lt`, `ulamHarrisGenSize_le_exploreTree`, `leafWeightSum_le_of_isBounded` | Section 2, multitype tree `T`, equation (3), repaired leaf-weight bound (`1 ≤ T.numInternal`) |
| [InternalNodes.lean](Papers/arxiv_2307_07241/InternalNodes.lean) | Exponential upper tail on $\lvert i_T \rvert$ via direct `ℝ≥0∞` MGF induction | `internalNodeTailParam`, `internalNodeTriggerBound`, `two_le_of_Ioi_eq_zero_of_one_lt_offspringMean`, `gwTreeMeasure_real_exists_le_numInternal_le`, `gwTreeMeasure_real_numInternal_ge_le` | Section 2, Lemma 2.1 |
| [BernsteinTail.lean](Papers/arxiv_2307_07241/BernsteinTail.lean) | Conditional Bernstein tail bound via FKG conditional moments and Bennett's inequality | `gwTreeMeasure_real_martingale_ge_and_numInternal_lt_le`, `cond_gwTreeMeasure_martingale_ge_five_mul_le` | Section 2, Lemma 2.2 |
| [MainTheorem.lean](Papers/arxiv_2307_07241/MainTheorem.lean) | Universal right tail upper bound (`c₁ = 2` and large-`x` `c₁ = 1`), arbitrary-space transfer, non-vacuity, formalization notes witnesses | `universalRightTailRate`, `gwTreeMeasure_real_martingale_ge_five_mul_le`, `gwTreeMeasure_real_martingaleExtended_ge_le`, `gwTreeMeasure_real_martingaleExtended_ge_le_of_large`, `tail_GWBall_canonical`, `ae_tendsto_of_gwProcess_rec`, `tail_GWBall`, `exists_nontrivial_tail_GWBall_witness` | Section 1 (Theorem 1.1, equation (2), Remark 1.3) & Section 2 |
| [Papers/arxiv_2307_07241/](Papers/arxiv_2307_07241/) | Umbrella module re-exporting all five submodules | Re-exports all public declarations above | Sections 1–2 |

## Source Notes

See `## Formalization Notes` for the two compiled-source proof-step discrepancies identified in `arXiv:2307.07241v2` together with their compiling Lean counterexamples and amended formulations.
