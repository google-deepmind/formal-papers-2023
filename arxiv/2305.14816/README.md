# Provable Offline Preference-Based Reinforcement Learning (`arXiv:2305.14816v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the compiled results in `arXiv:2305.14816v2` using **standard Lean axioms only** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms.

## Formalization Notes

During formalization of Wenhao Zhan, Masatoshi Uehara, Nathan Kallus, Jason D. Lee, and Wen Sun, *Provable Offline Preference-Based Reinforcement Learning* (`offline_arxiv.tex:167`, `arXiv:2305.14816v2`), the following mathematical discrepancies were identified between the literal compiled text and the hypotheses/constants required for validity. Each item is witnessed in Lean 4 under standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`), together with sharp amended theorems proving all downstream results.

---

### 1. Linear BTL Bracketing Covering Radius and Asymptotic Offset (Proposition 1)

- **Source location**: `preliminary.tex:89-96`, `appendix_bracket.tex:54-56` (`arXiv:2305.14816v2`).
- **Note**:
  1. `appendix_bracket.tex:56` sets the Euclidean ball covering radius to `(2 * log 2 / R) * ε`, for which the proof's step `exp(2 * R * ε₁) - 1` equals `16 ^ ε - 1`, exceeding `ε / 4` (for instance `15 > 1 / 4` at `ε = 1`).
  2. When `B = R = ε = d = 1`, `log(B * R / ε) = 0`, whereas any `(1 / 1)`-bracketing cover of the BTL linear class contains at least two brackets.
- **Formalized witness & repairs**:
  - `Papers.arxiv_2305_14816.prop_bracket_linear_unoffset_boundary_witness` constructs `B = R = ε = d = 1` with `condBracketingNumber (prefClass ...) 1 ≥ 2` and `d * Real.log (B * R / ε) = 0`.
  - `Papers.arxiv_2305_14816.prop_bracket_linear` replaces the covering radius with `ε / (10 * R)`, verifying `2 * R * (ε / (10 * R)) = ε / 5 ≤ log(1 + ε / 4)` for all `0 < ε ≤ 1` and proving `log N_{G_r}(ε) ≤ d * log(1 + 20 * B * R / ε)`.
  - `Papers.arxiv_2305_14816.prop_bracket_linear_asymptotic` recovers `log N_{G_r}(ε) ≤ 2 * d * log(B * R / ε)` under `21 ≤ B * R / ε`.

---

### 2. Missing Constant Offset inside `log(...)` in Lemma 1, Lemma 2, and Theorem 1

- **Source location**: `sketch.tex:5-12` (Lemma 1), `sketch.tex:20-27` (Lemma 2), `known.tex:103-110` (Theorem 1, `arXiv:2305.14816v2`).
- **Note**: For `δ ∈ (0, 1]` and `N = 1`, when `N_{G_r}(1/N) = 1` (e.g., on a bounded class whose BTL pairwise probabilities all fall inside `[σ(-1/4), σ(1/4)] ⊆ [1/4, 3/4]`, covered by a single `1`-bracket), `log(N_{G_r}(1/N) / δ) = 0` at `δ = 1`. Thus the literal high-probability event forces empirical likelihoods and squared TV errors against `r⋆` to vanish identically, yet on a deterministic pair where one candidate model strictly increases the observed outcome probability (to `σ(1/4) > 1/2`), the event has probability `0 < 1 - δ / 2` for every `c_MLE > 0` (and for every `c ∈ (0, 1]` over all `δ ∈ (1 / (2 * σ(1/4)), 1]`).
- **Formalized disproofs & repairs**:
  - `Papers.arxiv_2305_14816.lem_mle_literal_false` and `Papers.arxiv_2305_14816.lem_tv_literal_false` formalize the exact zero-probability counterexamples at `N = 1, N_{G_r}(1) = 1`.
  - `Papers.arxiv_2305_14816.lem_mle_repaired` and `Papers.arxiv_2305_14816.lem_tv_repaired` prove the sharp high-probability bounds with slack `ζ = Real.log (2 * Real.exp 1 * N_G / δ)` (and explicit constants `8 / N`, `16 / N` in `lem_tv_repaired`).
  - `Papers.arxiv_2305_14816.thm_main_repaired` and `Papers.arxiv_2305_14816.thm_main_repaired_ennreal` prove Theorem 1 for all `δ ∈ (0, 1]`, and `Papers.arxiv_2305_14816.thm_main_of_le_half` proves the unoffset `known.tex:105-107` bound `Real.log (N_G / δ)` for `δ ∈ (0, 1 / 2]` via `ζ = 5 * Real.log (N_G / δ)`.

---

### 3. Missing Outer `min 1 ...` Clip in Theorem 3 and `proof_lower.tex` Proof-Text Notes

- **Source location**: `known.tex:188-196,208-215`, `proof_lower.tex:406-590` (Theorem 2, Theorem 3, `arXiv:2305.14816v2`).
- **Note**:
  1. In Theorem 3 (`known.tex:208-215`), because normalized trajectory rewards satisfy `r(τ) ∈ [0, 1]`, every policy's suboptimality `J(π⋆; r⋆, P⋆) - J(π; r⋆, P⋆)` is at most `1`. Without an outer `min 1 ...` clip (or an upper bound on `C`), for any `c > 0`, choosing `C = 1 + 2 / c + (2 / c)^2` and `H = N = 1` satisfies `1 < C` and makes the unclipped right-hand side `c * min (C - 1, √((C - 1) / N))` strictly greater than `1`, while the minimax expected regret is at most `1`.
  2. In `proof_lower.tex:588`, the concluding display of the proof of Theorem 3 prints `Θ_st(C)` in place of `Θ_tr(C)`.
  3. In the `v2` revision of Theorem 2 (`known.tex:188-196`), the authors restricted the lower bound to per-step (additive) rewards `Θ̄_st(C)` with `H ≥ 2` and RHS `min {C - 1, 1}`, eliminating the missing-clip discrepancy on Theorem 2. In the proof (`proof_lower.tex:427-430,466-471`), the unnormalized step rewards sum to `[0, 2]` (with `proof_lower.tex:472,489` printing `Θ_st(C)` for `Θ̄_st(C)`), whereas scaling those step rewards by `1 / 2` satisfies `r⋆(τ) ∈ [0, 1]` and gives the sharp constant `1 / 2`.
- **Formalized disproofs, proofs & repairs**:
  - `Papers.arxiv_2305_14816.thm_lower` and `Papers.arxiv_2305_14816.thm_lower_fin` prove the `v2` Theorem 2 bound `(1 / 2) * min (C - 1) 1` on `InThetaStBar` for all `C > 1, H ≥ 2`.
  - `Papers.arxiv_2305_14816.thm_lower2_unclipped_false` and `Papers.arxiv_2305_14816.exists_lower_unclipped_disproof_witness` prove the unclipped Theorem 3 bound fails on finite state-action spaces.
  - `Papers.arxiv_2305_14816.thm_lower2_repaired` proves the sharp minimax lower bound `(1 / 16) * min 1 (min (C - 1) √((C - 1) / N))` for all `C > 1, H ≥ 1, N ≥ 1`.

---

### 4. Missing Constant Offset inside `log(...)` and Initial-Distribution Notation in Lemma 3 and Theorem 4

- **Source location**: `proof_unknown.tex:6-16` (Lemma 3), `unknown.tex:5,40-47,67,83-92` (Theorem 4, `arXiv:2305.14816v2`).
- **Note**:
  1. At `H = 1, N = 1, N_{G_ρ}(1) = 1, δ = 1`, the literal slack `ζ_0 = c_P * log(H * N_{G_ρ}(1/N) / δ)` vanishes (`log 1 = 0`), rendering the literal good event in Lemma 3 of measure `0 < 1 - δ / 2` for every `c_P > 0` at `δ = 1` (and for `c_P ∈ (0, 1]` on `δ ∈ (64 / 81, 1]`).
  2. `unknown.tex:5,40-47,67,91` includes the initial state distribution class via `0 ≤ h ≤ H - 1` under the convention `P_0(· | s, a) := P_0(·)` and `N_P := max_{0 ≤ h ≤ H-1} N_{G_{P_h}}`, while `proof_unknown.tex:10,13-14` writes the initial class separately as `G_ρ` and `P_ini(D)` (formalized cleanly via `𝒢P₀` / `initConfSet` alongside `𝒢Ph` / `stepConfSet`).
- **Formalized disproofs & repairs**:
  - `Papers.arxiv_2305_14816.lem_system_init_literal_false` witnesses the `H = 1, N = 1` failure of literal Lemma 3 on `S = Fin 3, A = Fin 1`.
  - `Papers.arxiv_2305_14816.lem_system_repaired` proves the system-dynamics deviation guarantee with slacks `ζ₀ = Real.log (4 * Real.exp 2 * H * N_{P₀} / δ)` and `ζ_step k = Real.log (4 * Real.exp 2 * H * N_{P_{k+1}} / δ)` (`UnknownTransitionSystem.lean:686,690`), while `Papers.arxiv_2305_14816.thm_unknown_repaired` proves the full unknown-transition theorem with `ζ = Real.log (3 * Real.exp 1 * N_G / δ)`, `ζ_P = Real.log (6 * Real.exp 2 * H * N_P / δ)`, and explicit initial class `𝒢P₀`.
  - For `δ ∈ (0, 1 / 2]`, `Papers.arxiv_2305_14816.lem_system_of_le_half` recovers the pure logarithmic `proof_unknown.tex:11-14` form `6 * Real.log (H * N_{P_h} / δ)` (with `(144 / N) * Real.log (...)`), and `Papers.arxiv_2305_14816.thm_unknown_of_le_half` recovers the unoffset `unknown.tex:85-90` logarithmic form (`ζ = 6 * Real.log (N_G / δ)`, `ζ_{P_h} = 7 * Real.log (H * N_{P_h} / δ)`).

---

### 5. Action-Based Comparison Discrepancies (Lemma 5 and Theorem 5)

- **Source location**: `proof_action.tex:4-10,16,30,56`, `action.tex:111-118` (`arXiv:2305.14816v2`).
- **Discrepancies**:
  1. **Missing constant inside `log(...)` (`proof_action.tex:8`)**: at `H = 1, N = 1, N_{G_{A_0}}(1) = 1`, `log(H * N_{G_A}(1/N) / δ) = 0` at `δ = 1`, so the literal good event in Lemma 5 has probability `0` for every `c > 0` at `δ = 1` (and for every `c > 0` at an explicit `δ ∈ (0, 1)`).
  2. **Omitted `r_max` factor (`action.tex:115`, `proof_action.tex:56`)**: scaling rewards by `M > 0` (`r⋆ ↦ M * r⋆`) and the link by `Φ_M(x) = σ(x / M)` scales `α_0 = M` and `κ_A = 81 * M` while preserving `C_act = 1`, `N_A ≤ 2`, and `H = N = 1`. The literal bound without `r_max` stays bounded as `M → ∞` while the actual suboptimality equals `M`.
  3. **Exponent `(β - 2) / (β + 2)` on `2 / β` (`action.tex:115`, `proof_action.tex:56`)**: balancing `(α / α_0)^β + W / α^2` at `α = ((2 / β) * α_0^β * W)^{1 / (β + 2)}` yields the prefactor `(2 / β)^{β / (β + 2)} * (1 + β / 2)`. The literal text omits `1 + β / 2` and prints `(2 / β)^{(β - 2) / (β + 2)}`, which converges to `0` as `β → ∞` even on a fixed unit hard-margin MDP whose suboptimality stays `1`.
  4. **Missing unique-optimal action assumption (`action.tex:112-118`, `proof_action.tex:30`)**: without assuming `Q⋆_h(s, a) < V⋆_h(s)` for `a ≠ π⋆_h(s)` at states visited by `π⋆` (`d^{π⋆}_h(s) > 0`), `action.tex:112-118` fails when `π⋆` has a tie at stage `0` followed by distinct optimal actions at stage `1`, even with `C_act = 0` and probability `1`. (Note `proof_action.tex:30` itself writes `Q⋆_h(s, hpi_h(s)) < Q⋆_h(s, π⋆_h(s))`, which relies on choosing `π⋆` consistent with tie-breaking or unique optimality.)
  5. **MVT interval `[-2 * b_max, 2 * b_max]` vs. `[-b_max, b_max]` (`action.tex:117`; cf. `proof_action.tex:16`)**: since `|A_h(s, a)| ≤ b_max` implies `A_h(s, a¹) - A_h(s, a⁰) ∈ [-2 * b_max, 2 * b_max]`, lower-bounding `Φ'` only on `[-b_max, b_max]` leaves `Φ` unconstrained outside `[-b_max, b_max]` and permits distinct advantage functions inside `[-b_max, b_max]` with identical preference models (`P_{A_1} = P_{A_2}`), zero TV error, and strictly positive advantage loss. (Additionally, `proof_action.tex:16` writes `[-r_max, r_max]` instead of `[-2 * b_max, 2 * b_max]`.)
- **Formalized disproofs & repairs**:
  - `Papers.arxiv_2305_14816.lem_action_literal_false`, `Papers.arxiv_2305_14816.thm_action_literal_missing_rmax_false`, `Papers.arxiv_2305_14816.thm_action_literal_beta_collapse_false`, `Papers.arxiv_2305_14816.thm_action_literal_tie_false`, and `Papers.arxiv_2305_14816.thm_action_literal_half_interval_false` in `ActionBasedDisproofs.lean` formalize all five disproofs under standard Lean axioms only.
  - `Papers.arxiv_2305_14816.lem_action_repaired`, `Papers.arxiv_2305_14816.lem_action_of_le_half`, `Papers.arxiv_2305_14816.thm_action_repaired`, `Papers.arxiv_2305_14816.thm_action_hard_margin`, and `Papers.arxiv_2305_14816.thm_action_of_le_half` in `ActionBased.lean` establish the amended bounds, and `Papers.arxiv_2305_14816.exists_freehand_action_nonvacuous_witness` witnesses that all hypotheses hold jointly on a concrete `H = 2` MDP.

## Source & Attribution

- **Title**: *Provable Offline Preference-Based Reinforcement Learning*
- **Author(s)**: Wenhao Zhan, Masatoshi Uehara, Nathan Kallus, Jason D. Lee, Wen Sun
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2305.14816 (`arXiv:2305.14816v2`); arXiv cs.LG (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Module Map

### Shared Upstream Library Modules

- [HistoryPolicy.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Decision/FiniteHorizonMDP/HistoryPolicy.lean): finite-horizon MDP carriers (`FhTransition`, `FhHistoryPolicy`, `FhDetMarkovPolicy`), visitation PMFs (`fhStateVisitationPMF`, `fhVisitationPMF`, `fhTrajPMF`), trajectory value (`fhTrajValue`), backward-induction Q/V/advantage functions (`fhOptQ`, `fhOptV`, `fhOptPolicy`, `fhOptAdv`), and telescoping/performance-difference identities.
- [BracketedMLE.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Statistics/Nonparametric/BracketedMLE.lean): `L¹` conditional bracketing numbers (`condBracketingNumber`, `IsCondBracketingCover`), product-measure MLE likelihood-ratio deviation (`bracketedMLE_logLik_le`), and Hellinger/TV-divergence MLE deviations (`bracketedMLE_hellinger_tv_le`, `bracketedMLE_hellinger_tv_le_of_cover`).
- [MinimaxLowerBound.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Statistics/Nonparametric/MinimaxLowerBound.lean): two-point Le Cam / Pinsker / KL minimax lower-bound framework (`two_hypotheses_pinsker_lower_bound`, `minimax_risk_ge_of_two_hypotheses_kl`, `minimax_risk_iid_ge_of_two_hypotheses_kl`).

### Paper Modules (`Papers.arxiv_2305_14816`)

- [Papers/arxiv_2305_14816/](Papers/arxiv_2305_14816/): root export module importing all submodules below.
- [Defs.lean](Papers/arxiv_2305_14816/Defs.lean): preference models (`prefPMF`, `prefClass`, `actionPrefPMF`, `advPrefClass`, `initClass`, `transClass`), sample laws (`trajDatasetMeasure`, `actionDatasetMeasure`), concentrability coefficients (`rewardConc`, `empRewardConc`, `linearConc`, `trajConc`, `stepConc`, `transConc`, `actionConc`), extended log-likelihoods (`WithBot ℝ`), confidence sets, and algorithms (`IsFreehandPolicy`, `IsFreehandUnknownPolicy`, `IsGreedyAdvPolicy`).
- [LinearBracketing.lean](Papers/arxiv_2305_14816/LinearBracketing.lean): linear reward BTL bracketing number bounds (`prop_bracket_linear`, `prop_bracket_linear_asymptotic`) and boundary witness (`prop_bracket_linear_unoffset_boundary_witness`).
- [KnownTransition.lean](Papers/arxiv_2305_14816/KnownTransition.lean): literal Lemma 1 / Lemma 2 disproofs (`lem_mle_literal_false`, `lem_tv_literal_false`), repaired MLE/TV bounds (`lem_mle_repaired`, `lem_tv_repaired`, `lem_emp_tv_repaired`), `FREEHAND` PAC bounds (`thm_main_repaired`, `thm_main_repaired_ennreal`, `thm_main_of_le_half`), reference dominance (`freehand_reference_dominance`), `rewardConc ≤ √trajConc` (`rewardConc_le_sqrt_trajConc`), empirical linear comparison (`empRewardConc_le_linearConc`, `thm_main_emp_confSet`), and joint non-vacuity witness (`exists_freehand_known_nonvacuous_witness`).
- [LowerBounds.lean](Papers/arxiv_2305_14816/LowerBounds.lean): trajectory vs. per-step concentrability separation (`prop_tr`, `prop_tr_fin`), `v2` per-step reward lower bound (`InThetaStBar`, `thm_lower`, `thm_lower_fin`), unclipped Theorem 3 disproof (`thm_lower2_unclipped_false`, `exists_lower_unclipped_disproof_witness`), and repaired minimax lower bound (`thm_lower2_repaired`).
- [UnknownTransitionSystem.lean](Papers/arxiv_2305_14816/UnknownTransitionSystem.lean): transition consistency (`IsTransitionConsistent`, `fhTrajPMF_isTransitionConsistent`), dataset pushforwards (`trajDatasetMeasure_map_init`, `trajDatasetMeasure_map_step`), literal Lemma 3 disproof (`lem_system_init_literal_false`), and repaired Lemma 3 bounds (`lem_system_repaired`, `lem_system_of_le_half`).
- [UnknownTransition.lean](Papers/arxiv_2305_14816/UnknownTransition.lean): simulation lemma (`lem_performance_repaired`), `transConc` density-ratio bounds (`transConc_le_sqrt_densityRatio`, `transConc_le_densityRatio`), `FREEHAND-transition` PAC bounds (`thm_unknown_repaired`, `thm_unknown_repaired_ennreal`, `thm_unknown_of_le_half`), and joint non-vacuity witness (`exists_freehand_unknown_nonvacuous_witness`).
- [ActionBased.lean](Papers/arxiv_2305_14816/ActionBased.lean): soft/hard margin predicates (`HasSoftMargin`, `HasHardMargin`, `hasSoftMargin_of_hasHardMargin`), `lem_performance2`, `actionConc_le_densityRatio`, repaired Lemma 5, `FREEHAND-action` theorems (`thm_action_repaired`, `thm_action_hard_margin`, `thm_action_of_le_half`), and joint non-vacuity witness (`exists_freehand_action_nonvacuous_witness`).
- [ActionBasedDisproofs.lean](Papers/arxiv_2305_14816/ActionBasedDisproofs.lean): counterexamples and disproofs for literal Lemma 5 (`lem_action_literal_false`) and the four literal Theorem 5 discrepancies (`thm_action_literal_missing_rmax_false`, `thm_action_literal_beta_collapse_false`, `thm_action_literal_tie_false`, `thm_action_literal_half_interval_false`).

## Source Mapping & Repairs

Every numbered definition, proposition, lemma, and theorem in the compiled manuscript (`offline_arxiv.tex` through `\end{document}` at line 200, excluding unincluded draft files `comaprison.tex`, `omited_details.tex`, and `related.tex`) is formalized faithfully under standard Lean axioms only:

| Source Result / Location | Lean Declaration(s) | Status |
|---|---|---|
| Proposition 1 (`preliminary.tex:89-96`, `appendix_bracket.tex:1-58`) | `prop_bracket_linear`, `prop_bracket_linear_asymptotic`, `prop_bracket_linear_unoffset_boundary_witness` | Repaired (`ε/(10R)` ball radius; `1 + 20BR/ε` offset / `21 ≤ BR/ε`) |
| Algorithm 1, Concentrability `C_r`, `C'_r` (`known.tex:57-85,125-154`) | `IsFreehandPolicy`, `rewardConc`, `empRewardConc`, `linearConc`, `empRewardConc_le_linearConc` | Exact |
| Lemma 1 (`sketch.tex:5-12`) | `lem_mle_literal_false`, `lem_mle_repaired` | Repaired (`2 * exp 1` log offset) |
| Lemma 2 (`sketch.tex:20-27`) | `lem_tv_literal_false`, `lem_tv_repaired` | Repaired (`2 * exp 1` log offset; explicit `8/N, 16/N`) |
| Theorem 1 (`known.tex:103-154`) | `thm_main_repaired`, `thm_main_repaired_ennreal`, `thm_main_of_le_half`, `freehand_reference_dominance`, `rewardConc_le_sqrt_trajConc`, `thm_main_emp_confSet`, `exists_freehand_known_nonvacuous_witness` | Repaired (`2 * exp 1` log offset; exact `known.tex` form on `δ ≤ 1/2`) |
| Proposition 2 (`known.tex:182-185`, `proof_lower.tex:259-299`) | `prop_tr`, `prop_tr_fin` | Exact (`known.tex:182-185` `C_tr = C^H`; `v2` `proof_lower.tex:259-299` uses a `C_tr = ∞` construction) |
| Theorem 2 (`known.tex:188-196`, `proof_lower.tex:406-490`) | `InThetaStBar`, `thm_lower`, `thm_lower_fin` | Exact (`v2` statement; `proof_lower.tex` step rewards scaled by `1/2` for `[0, 1]` range) |
| Theorem 3 (`known.tex:208-215`, `proof_lower.tex:492-590`) | `thm_lower2_unclipped_false`, `thm_lower2_repaired`, `exists_lower_unclipped_disproof_witness` | Repaired (outer `min 1 ...` clip; `Θ_tr(C)` fix at `proof_lower.tex:588`) |
| Lemma 3 (`proof_unknown.tex:6-16`) | `lem_system_init_literal_false`, `lem_system_repaired`, `lem_system_of_le_half` | Repaired (`4 * exp 2` log offset; `δ ≤ 1/2` recovers `proof_unknown.tex:11-14`; explicit `𝒢P₀`) |
| Lemma 4 (`proof_unknown.tex:20-73`) | `lem_performance_repaired` | Exact up to explicit amended constants |
| Algorithm 2, Concentrability `C_P`, Theorem 4 (`unknown.tex:29-92`) | `IsFreehandUnknownPolicy`, `transConc`, `transConc_le_densityRatio`, `thm_unknown_repaired`, `thm_unknown_repaired_ennreal`, `thm_unknown_of_le_half`, `exists_freehand_unknown_nonvacuous_witness` | Repaired (`3 * exp 1`, `6 * exp 2` offsets; `δ ≤ 1/2` recovery) |
| Lemma 5 (`proof_action.tex:4-10`) | `lem_action_literal_false`, `lem_action_repaired`, `lem_action_of_le_half` | Repaired (`exp 1` log offset; `δ ≤ 1/2` recovery) |
| Lemma 6 (`proof_action.tex:19-25,59-71`) | `lem_performance2` | Exact |
| Algorithm 3, Soft Margin, `C_act`, Theorem 5 (`action.tex:35-118`, `proof_action.tex:16-58`) | `HasSoftMargin`, `HasHardMargin`, `actionConc`, `actionConc_le_densityRatio`, `thm_action_repaired`, `thm_action_hard_margin`, `thm_action_of_le_half`, `exists_freehand_action_nonvacuous_witness`, `thm_action_literal_*_false` | Repaired (`exp 1` offset, `rMax`, `(2/β)^(β/(β+2))*(1+β/2)`, `hUniq`, `[-2*bMax, 2*bMax]`) |

All literal discrepancies above are documented in [Formalization Notes](#formalization-notes).
