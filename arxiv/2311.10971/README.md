# Formalization of *Tetrationally Compact Entanglement Purification* (`arXiv:2311.10971`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Craig Gidney, *Tetrationally Compact Entanglement Purification*
(`arXiv:2311.10971`), built on canonical `Mathlib` and `CslibFrontier` carriers under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`.

**Scope summary**: Every sound definition, quantum circuit identity, equation (Equations 1–19),
comparison with single-stage `[[4,1,2]]` Shor distillation, streaming-boosting limit, concrete
10-stage / 11-qubit purification benchmark (`1/3` to `< 10^(-10^28) < 10^(-10^27)`), uniform
discard-sum bound (`< 1%`), and `O(log*(1/ε))` noiseless-storage bound
(`4 * Nat.logStar ⌈1 / ε⌉₊ + 9` qubits) is formally proved. The paper's claimed `Õ(log(1/ε))` time
complexity for the alternating Bias-Boosting + Bias-Busting construction is **formally refuted**
under standard Lean axioms (see [Formalization Notes](#formalization-notes)) and complemented by a
proved sharp `Õ((log(1/ε))²)` expected-channel-uses upper bound.

## Source & Attribution

- **Title**: *Tetrationally Compact Entanglement Purification*
- **Author(s)**: Craig Gidney
- **Copyright**: Copyright © 2023 Craig Gidney (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.10971 (`arXiv:2311.10971`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live inside `namespace Papers.arxiv_2311_10971` and are exported by
`Papers/arxiv_2311_10971/`. The formalization directly reuses upstream `CslibFrontier`
carriers: `Cslib.Quantum.{pauliX, pauliZ, bell, IsDensityMatrix, pureState, partialTraceLeft,
partialTraceRight}` (`CslibFrontier.Foundations.Quantum.{Pauli, Bell, DensityMatrix}`) and
`Nat.{twoTower, logStar, le_twoTower_logStar}` (`CslibFrontier.Foundations.Data.Nat.LogStar`).

| Module | Paper Sections | Main Formalized Content |
| :--- | :--- | :--- |
| `NoiseModel.lean` | §2.1 (`main.tex:159-196`) | Bell-diagonal noise model (Eq. 1), density-matrix proof, bilateral Pauli twirl preserving fidelity, LOCC & Pauli-channel decay relations, repaired Eq. (2), and sharpness counterexamples. |
| `RepCode.lean` | §2.2 (`main.tex:197-337`) | `[[2,1,2]]` repetition-code stabilizer/logical algebra, explicit `4 × 4` `Compare_P` Clifford unitaries (Fig. 1), Kraus channel derivation of Eqs. (3)–(8), direct un-decayed ratio-bound propagation, and counterexamples plus Pauli-channel repair for `main.tex:307`. |
| `StagingBoosting.lean` | §§2.3–2.4 (`main.tex:338-407`) | Staging vs. single-stage `[[4,1,2]]` Shor distillation (identical output, strictly lower expected cost), `O(log log (1/ε))` alternating `XZ` space bound, Eqs. (9)–(10), and streaming-boosting infidelity floor (`≥ a / (1 + a)`) & restart probability tending to `1`. |
| `BiasStages.lean` | §§2.5–2.6 (`main.tex:408-593`) | Bias Boosting Stage (Eqs. 11–15, first-step maximum discard `main.tex:493`) and Bias Busting Stage (Eqs. 16–19, threshold `a < 1/8000` `main.tex:591`), proved directly on exact un-decayed iterates. |
| `FullConstruction.lean` | Abstract, §1, §2.7 (`main.tex:114-155, 594-649`) | `Ω(log(1/ε))` channel-uses lower bound (`main.tex:143-145`), 6-stage bootstrap (`< 0.1%`), 10-stage / 11-qubit benchmark (`< 10^(-10^28) < 10^(-10^27)`, Fig. 4), one- and two-alternation tetration bounds (`main.tex:603-604`), uniform post-prefix discard sum `< 1/100` (`main.tex:610-611`), and `O(log*(1/ε))` space complexity (`4 * Nat.logStar ⌈1 / ε⌉₊ + 9` qubits). |
| `TimeComplexity.lean` | Abstract, §1, §2.7, §3 (`main.tex:116, 150, 613-615, 655`) | Quadratic lower bound & refutations of `Õ(log(1/ε))` time complexity for alternating Bias-Boosting + Bias-Busting protocols (generally and unconditionally on the paper's schedule), plus the sharp true `Õ((log(1/ε))²)` expected-channel-uses upper bound paired with `O(log*(1/ε))` storage. |

## Formalization Notes

1. **Equation (2) decay criterion (`main.tex:186-195`, `arXiv:2311.10971`)**:
   Equation (2) states that componentwise dominance `(w₁ ≥ w₂, x₁ ≤ x₂, y₁ ≤ y₂, z₁ ≤ z₂)` implies
   that state `u` can be degraded to `v` by adding artificial noise, without stating an infidelity
   cap on `v`. When `0 < v.w` and `v.infidelity ≤ 1/2`, the degradation indeed holds via an
   explicit LOCC convex mixture of `ρ(u)` with separable Bell-edge states (`σ_{I,X}, σ_{I,Y},
   σ_{I,Z}`), proved in `Papers.arxiv_2311_10971.oddsComponentLE_implies_decaysViaLOCC` and
   `Papers.arxiv_2311_10971.oddsRatioLE_implies_decaysViaLOCC`. Without `v.infidelity ≤ 1/2`,
   no LOCC channel can increase `x/w` arbitrarily while leaving `y/w` small
   (`Papers.arxiv_2311_10971.exists_oddsComponentLE_not_decaysViaLOCC`); moreover, if artificial
   noise is restricted to local Pauli channels (`DecaysViaPauli`), Equation (2) already fails at
   infidelity `< 1/5` (`Papers.arxiv_2311_10971.exists_oddsComponentLE_not_decaysViaPauli`).

2. **Decay monotonicity of `⊕_B` and `★_B` (`main.tex:307`, `arXiv:2311.10971`)**:
   Section 2.2 asserts that whenever all states have infidelity `< 50%`, decaying the inputs of a
   repetition-code distillation step decays the output (`⊕_B`) and increases the discard
   probability (`★_B`). Both statements have concrete counterexamples below `50%` infidelity:
   - `Papers.arxiv_2311_10971.disproof_distillOdds_oddsComponentLE_mono`: on `a₁ = b₁ = [1, 0,
     1/5, 0]` and `a₂ = b₂ = [1, 1/2, 1/5, 0]`, `a₁ ⊕_X b₁` does not dominate `a₂ ⊕_X b₂` either
     componentwise or in error ratios (`y/w` drops from `1/25` to `4/125`).
   - `Papers.arxiv_2311_10971.disproof_distillOdds_decaysViaLOCC_mono`: mixing `a₁ = [3/5, 2/5,
     0, 0]` (fidelity `60%`) equally with the separable state `σ_{I,Z}` yields `a₂ = [11/20, 1/5,
     0, 1/4]` (fidelity `55%`), yet `a₂ ⊕_X [1, 0, 0, 0]` has fidelity `11/15 > 3/5`, so no LOCC
     channel maps `a₁ ⊕_X b₁` to `a₂ ⊕_X b₂`.
   - `Papers.arxiv_2311_10971.disproof_discardProb_mono`: on `a₁ = [1, 0, 2/5, 0]`, `a₂ = [1,
     2/5, 2/5, 0]`, and `b₁ = b₂ = [1, 0, 0, 0]`, `a₁` decays to `a₂` both componentwise and via
     LOCC, yet `a₁ ★_X b₁ = 2/7 > 2/9 = a₂ ★_X b₂`.
   - **Repairs**: under local Pauli-channel noise (`DecaysViaPauli`), `★_B` is monotone
     (`Papers.arxiv_2311_10971.discardProb_mono_of_decaysViaPauli`); for all downstream stage
     analyses (Sections 2.5–2.7), the formalization proves all bounds directly on the exact
     un-decayed iterates using `distill_{X,Y,Z}_ratio_bounds`, requiring no intermediate decay
     substitutions.

3. **Section 2.7 Time-Complexity Claim (`Õ(log(1/ε))` / `Θ̃(log(1/ε))`, `main.tex:116, 150, 613-615, 655`, `arXiv:2311.10971`)**:
   The unnumbered prose claim in `\subsection{Full Construction}` (referenced by section as
   Theorem 2.7 at `main.tex:613`, as well as Abstract `main.tex:116`, Introduction `main.tex:150`,
   and Conclusion `main.tex:655`) asserts quasilinear time complexity `Õ(log(1/ε))` /
   `Θ̃(log(1/ε))` for alternating Bias Boosting and Bias Busting. This literal claim admits a
   counterexample and is negated in
   `Papers.arxiv_2311_10971.alternating_boost_bust_quadratic_lower_bound`,
   `Papers.arxiv_2311_10971.refutation_quasilinear_time_alternating_boost_bust`, and
   `Papers.arxiv_2311_10971.refutation_paper_schedule_quasilinear_time` (with joint non-vacuity
   witness `Papers.arxiv_2311_10971.validAltRounds_nonvacuity_witness`), both generally and
   unconditionally on the paper's concrete schedule `eightStagePrefix ++ altStagesSeq r`.
   - **Why it fails**: the paper estimates total channel uses by multiplying per-stage cost
     factors `log_{1/ε_in}(1/ε_out)` and assuming they telescope linearly across stages. In fact,
     a Bias-Boosting stage with `m₁` boosts consumes `m₁ + 1` copies to suppress `X, Z` errors by
     exponent `m₁ + 1` while increasing `Y` error to `O((m₁ + 1) a)`; the subsequent Bias-Busting
     stage then consumes `2 m₂ + 1 = Θ(m₁)` copies to bring `Y` error down to match `X, Z`, so
     each round multiplies raw channel uses by `(m₁ + 1)(2 m₂ + 1)` while multiplying
     `log(1 / zRatio)` by at most `m₁ + 1` and `log(1 / yRatio)` by at most `2 m₂ + 1`.
     Specifically, `Papers.arxiv_2311_10971.alternating_boost_bust_quadratic_lower_bound` proves
     `(log(1 / u_out.infidelity))² ≤ idealChannelUses * log(8 / u₀.zRatio) * log(4 / u₀.yRatio)`
     for all valid alternating protocols (for example, in Figure 4, Stages 9–10 consume
     `≈ 2 × 10^54 ≈ (log₁₀(1/ε))²` Stage-8 pairs to reach `log₁₀(1/ε) ≈ 10^28`).
   - **Sharp replacement upper bound**: `Papers.arxiv_2311_10971.time_upper_bound_quadratic_polylog`
     proves that the same construction (with a truncated final alternating round) achieves both
     `storageQubits ≤ 4 * Nat.logStar ⌈1 / ε⌉₊ + 9` (`O(log*(1/ε))`) and
     `expectedChannelUses ≤ C * (max 2 (log(1/ε)))² * (max 2 (log(max 2 (log(1/ε)))))²`
     (`Õ((log(1/ε))²)`) for every `ε > 0`.
   - **Downstream results**: zero downstream results are omitted — every other result in the
     paper (including the `O(log*(1/ε))` space complexity, the 10-stage / 11-qubit benchmark, the
     uniform discard-sum bound, and Equations 1–19) is independent of the time-complexity estimate
     and is formally proved.

4. **Minor typographic and numerical observations**:
   - In Equation (12) (`main.tex:436`), the displayed denominator reads `(1 + 3a)(1 + x + y + z)`
     with `z = x` in context (`2x` in `1 + 2x + y`); the stated upper bound `≤ 2a + 2x` holds
     identically (`Papers.arxiv_2311_10971.biasBoostStep_discardProb_eq`,
     `discardProb_Y_le_two_add_two`).
   - The Abstract (`main.tex:118`) states `10^{-10^{27}}` while Figure 4 (`main.tex:644`) states
     `10^{-10^{28}}`; `Papers.arxiv_2311_10971.tenStage_purifies_one_third_to_tetration` proves
     both (`u₁₀.infidelity < 10^(-10^28) < 10^(-10^27)`).
   - In Figure 4 Stage 9 (`main.tex:635`), the displayed `Y` error `10^{-55}` is slightly smaller
     than `10^{27} · 9.95 × 10^{-79} ≈ 10^{-51}`; Stage 10 still drives the final infidelity
     strictly below `10^{-10^{28}}` with `< 1%` discard rate.
