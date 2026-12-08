# Provable Advantage in Quantum PAC Learning (`arXiv:2309.10887`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of *Provable Advantage in Quantum PAC Learning* by Wilfred Salmon,
Sergii Strelchuk, and Tom Gur (`arXiv:2309.10887`), proved unconditionally under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

## Source & Attribution

- **Title**: *Provable Advantage in Quantum PAC Learning*
- **Author(s)**: Wilfred Salmon, Sergii Strelchuk, Tom Gur
- **Copyright**: Copyright © 2023 Wilfred Salmon, Sergii Strelchuk, Tom Gur (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.10887 (`arXiv:2309.10887v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations reside in `namespace Papers.arxiv_2309_10887` and are re-exported by
`Papers/arxiv_2309_10887/`.

| Module | Role |
| :--- | :--- |
| `Papers/arxiv_2309_10887/` | Root export module for the entire formalization |
| `Papers/arxiv_2309_10887/Defs.lean` | Section 2: classifier distance, quantum samples, `IsStatePrepOracle`, `QuantumOracleCircuit`, `IsQuantumPACLearner`, reflections, and Grover operator `groverOp` |
| `Papers/arxiv_2309_10887/GroverSubroutine.lean` | Section 3: Lemma 3.1, eq. `(12)` rotation dynamics, Algorithm 1 (`groverCircuit`), and Theorem 3.2(i)–(iii) |
| `Papers/arxiv_2309_10887/ImperfectEquivalence.lean` | Section 4: Definitions 4.1–4.4, Algorithm 2 (`runImperfectEqAlg`), Lemma 4.5, Lemma 4.6, and Theorem 4.7 |
| `Papers/arxiv_2309_10887/RejectionSampling.lean` | Rejection-sampling concentration and VC $\varepsilon$-net helpers for the unconditional ideal equivalence-query learner |
| `Papers/arxiv_2309_10887/IdealEquivalenceLearner.lean` | Unconditional `BoostEQ` ideal equivalence-query PAC learner with $O((d + \log(1/\delta))\log^3(1/\varepsilon))$ queries |
| `Papers/arxiv_2309_10887/UpperBound.lean` | Section 5 & Theorem 1.1: deferred-measurement coherent compiler `composeAdaptiveGrover`, eq. `(561)`, sharper $\log^3(1/\varepsilon)$ upper bound, and Theorem 1.1 ($\log^9(1/\varepsilon)$) |
| `Papers/arxiv_2309_10887/WeakPhaseOracle.lean` | Weak phase-kickback circuit model (`WeakPhaseQueryCircuit`) and unconditional proof of Lemma 6.1 (`phase_oracle_lower_bound`) |
| `Papers/arxiv_2309_10887/LowerBound.lean` | Section 6 & Theorem 1.2: perturbed-delta distribution, Lemma 6.2 (`pacOracleFromWeakPhase`), `2T`-query circuit compiler, Theorem 6.3, and Theorem 1.2 |
| `Papers/arxiv_2309_10887/KJuntas.lean` | Section 7: Sauer cardinality bounds (eq. `(677)`), $k$-junta cardinality (eq. `(681)`), VC dimension bound (eq. `(685)`), and quantum PAC bound (eq. `(689)`) |
| `Papers/arxiv_2309_10887/Witnesses.lean` | Joint non-vacuity witnesses on non-degenerate finite domains (`Fin 4` with `vcDim = 3`, `kJuntaClass 3 1`) |

### Upstream Declarations Reused

- `Cslib.MachineLearning.PACLearning`: `ConceptClass`, `SetShatters`, `HasFiniteVCDim`, `vcDim`, `hasFiniteVCDim_iff`, `IsEpsNet`, `vcSampleSize`, `measure_pi_not_isEpsNet_le_of_vcSampleSize_le`, `restriction`, `ncard_restriction_le_sum_choose`.
- `Cslib.Quantum` (`CslibFrontier.Foundations.Quantum.Measurement`, `.Measurement.Readout`, `.Measurement.Overlap`): `ket`, `ket_apply`, `norm_ket`, `measureProb`, `measureProb_nonneg`, `measureProb_compl`, `measureOut`, `measureOut_eq_ofReal_measureProb`, `measureOut_toOuterMeasure_apply`, `norm_inner_sq_add_sq_measureProb_sub_le_one`.
- `Cslib.Probability.PMF` (`CslibFrontier.Probability.{PMF.Event, PMF.EventBind, Product, Concentration}`): `PMF.pi`, `PMF.pi_apply`, `toMeasure_pi`, `toOuterMeasure_ne_top`, `toOuterMeasure_le_one`, `toOuterMeasure_apply_toReal`, `toOuterMeasure_toReal_add_compl`, `toOuterMeasure_bind_toReal`, `toOuterMeasure_bind_failure_toReal_le`, `pi_sum_le_mean_sub`.
- `Cslib.logb_choose_le_mul_logb_exp_mul_div` (`CslibFrontier.Foundations.Data.Nat.Choose.Real`).

## Fidelity Table

| Source label (file:line) | Lean declaration(s) | Hypotheses: source vs Lean | Conclusion: source vs Lean | Definitions used | Fidelity rules checked | Verdict |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Section 2 PAC & quantum oracle defs (`main.tex:274-339`) | `classifierDist`, `IsApproxCorrect`, `quantumSample`, `IsStatePrepOracle`, `QuantumOracleCircuit`, `IsQuantumPACLearner`, `coordRefl`, `stateRefl`, `groverOp` | Finite domain `X`, discrete `PMF X`, concept class `C : ConceptClass X Bool`, ancilla register `Anc`, unit `inState` and `anc0`; matches source 1:1 with explicit `[Fintype]` | Defines disagreement probability, `ε`-approximate correctness, coherent sample state, state-preparation unitary `Q`, `T`-query oracle circuits calling `Q`/`Q†`, `(ε, δ)`-quantum PAC learner, and Grover iterate `D = -I_ψ I_G` | `PMF`, `EuclideanSpace ℂ`, `LinearIsometryEquiv`, `Cslib.MachineLearning.PACLearning.ConceptClass`, `Cslib.Quantum.{measureProb, measureOut}` | Standard Hilbert-space unitaries and discrete PMFs; zero surrogate types; jointly inhabited in `Witnesses.lean` | `FAITHFUL` |
| Eq. `(12)` Grover rotation (`main.tex:346-348`) | `groverOp_pow_decomp`, `norm_sq_groverOp_pow_quantumSample` | Unit vector `v = sin θ • g + cos θ • b` with orthonormal `g ∈ G`, `b ∈ G⊥` | `D^n v = sin((2n+1)θ) • g + cos((2n+1)θ) • b`, and coordinate probability formula on `quantumSample D c` | `groverOp`, `coordRefl`, `stateRefl`, `quantumSample`, `groverTheta` | Exact trigonometric rotation identity without approximations; verified for all `n : ℕ` | `FAITHFUL` |
| Lemma 3.1 (`main.tex:360-372`) | `groverOp_eq_oracle_factorization` | Valid state-preparation oracle `IsStatePrepOracle D c inState anc0 Q`, unit `inState` and `anc0`, good set `G` | `groverOp (|ψ_c⟩ ⊗ |anc₀⟩) (G ×ˢ univ) = (liftLeft (coordRefl G)).trans (Q.symm.trans ((stateRefl inState hin).trans (Q.trans negUnit)))`, using one `Q` and one `Q†` | `groverOp`, `IsStatePrepOracle`, `coordRefl`, `stateRefl`, `liftLeft`, `negUnit` | Exact unitary identity on `EuclideanSpace ℂ ((X × Bool) × Anc)`; zero extra hypotheses | `FAITHFUL` |
| Algorithm 1 & Theorem 3.2(i)–(iii) (`main.tex:380-435`) | `groverRange`, `groverQueryCount`, `groverCircuit`, `groverQueryCount_le`, `groverCircuit_success_prob_ge_quarter`, `groverCircuit_success_prob_ge`, `groverCircuit_cond_prob` | Good subset `G`, `ε > 0`, valid `IsStatePrepOracle D c inState anc0 Q`; part (i) adds `ε ≤ 1` for explicit `4/√ε + 1`, part (ii) assumes `goodProb D c G ≥ ε`, part (iii) assumes `goodProb D c G > 0` | (i) Query count `1 + 2(⌈2/√ε⌉ - 1) ≤ 4/√ε + 1`; (ii) success prob `≥ 1/4` and hence `≥ 9/100 = 0.09`; (iii) conditional output prob on `(x, c x) ∈ G` equals `D(x) / goodProb D c G` | `QuantumOracleCircuit`, `groverCircuit`, `goodProb`, `groverOp`, `IsStatePrepOracle` | Coherent uniform-`N` circuit with genuine `Q`/`Q†` queries; stronger uniform `1/4` bound implies paper's `0.09`; jointly witnessed in `witness_grover_lemma62_and_alg2` | `GENERALIZES` |
| Definitions 4.1–4.4 (`main.tex:442-482`) | `disagreeMass`, `idealEquivQuery`, `imperfectSuccessProb`, `IsImperfectEquivOracle`, `groverIEQ`, `groverIEQ_isImperfectEquivOracle`, `weightedMajorityVote`, `Transcript` | Finite `X`, `D : PMF X`, target `c`, threshold `ε > 0`, constant `p ∈ (0, 1]`, candidate `h` | Exact ideal/imperfect equivalence-query predicates, Grover instantiation with `p = 1/4`, weighted majority vote maximizing `P_{h∼ρ}[M(x) = h(x)]`, and transcript/feasible/infeasible sets | `PMF`, `classifierDist`, `groverCircuit`, `condPMF` | Exact conditional-distribution coupling (`groverIEQ_isImperfectEquivOracle`); totalized tie-breaking matches "ties broken arbitrarily" | `FAITHFUL` |
| Lemma 4.5 (`main.tex:486-508`) | `imperfectEq_feasible_queries_le`, `binomTail_le_of_budget` | `0 < p ≤ 1`, `0 < δ`, `IsImperfectEquivOracle D c ε p IEQ`, ideal tree `t : EqQueryTree X T_E`, `R`, `m` with `2 T_E / p + (1 / (2 p²)) log(1/δ) ≤ m` | With probability `≥ 1 - δ`, Algorithm 2 makes at most `m` queries to feasible hypotheses (via Hoeffding bound on `B(m, p)`) | `IsImperfectEquivOracle`, `EqQueryTree`, `runImperfectEqTrace`, `binomTail` | Proved unconditionally via binomial coupling and Hoeffding's inequality under standard Lean axioms | `FAITHFUL` |
| Lemma 4.6 (`main.tex:512-529`) | `classifierDist_weightedMajorityVote_lt`, `classifierDist_listMajorityVote_lt` | Transcript `tr : Transcript X` with `(2 / 3) * totalQueries ≤ infeasibleQueries D c ε` | Weighted majority vote `M = tr.majorityVote` satisfies `classifierDist D M c < 4 ε` | `weightedMajorityVote`, `listMajorityVote`, `Transcript`, `classifierDist` | Exact Markov-inequality proof matching `main.tex:516-528` without extra assumptions | `FAITHFUL` |
| Algorithm 2 & Theorem 4.7 (`main.tex:533-554`) | `imperfectEqBudget`, `runImperfectEqAlg`, `imperfectEq_pac_guarantee_sq`, `imperfectEq_pac_guarantee` | `0 < ε`, `0 < p ≤ 1`, `0 < δ ≤ 1`, `IsImperfectEquivOracle D c ε p IEQ`, `(ε, δ)`-PAC ideal tree `t : EqQueryTree X T_E` | With budget `R = ⌈6 T_E / p + (3 / (2 p²)) log(1/δ)⌉₊`, Algorithm 2 outputs `h` with `d(h, c) ≤ 4 ε` with probability `≥ (1 - δ)² ≥ 1 - 2 δ` | `EqQueryTree`, `runImperfectEqAlg`, `imperfectEqBudget`, `IsImperfectEquivOracle` | Both `(1 - δ)²` and `1 - 2 δ` proved unconditionally; jointly witnessed in `witness_grover_lemma62_and_alg2` | `FAITHFUL` |
| Eq. `(561)` (`main.tex:559-562`) | `composeAdaptiveGrover`, `composeAdaptiveGrover_outputPMF`, `quantum_pac_of_idealEq` | Finite `X`, `Anc`, concept class `C`, unit `inState`, `0 < ε`, `0 < δ ≤ 1`, ideal tree `t : EqQueryTree X T_E` that `(ε/4, δ/2)`-PAC learns `C` | Constructs a single coherent `QuantumOracleCircuit` making `R(T_E, 1/4, δ/2) * groverQueryCount (ε/4)` queries that `(ε, δ)`-quantum PAC learns `C` for all unit `anc0` | `QuantumOracleCircuit`, `composeAdaptiveGrover`, `IsQuantumPACLearner`, `groverCircuit`, `runImperfectEqAlg` | Deferred-measurement equivalence proved identically (`composeAdaptiveGrover_outputPMF`); works uniformly over all unit `anc0` | `FAITHFUL` |
| Theorem 1.1 & eq. `(565)-(570)` (`main.tex:216-222`, `main.tex:563-571`) | `boostEqTree`, `boostEqTree_pac_guarantee`, `boostEqQueryCount_le_log_cube`, `quantum_pac_upper_bound_log_cube`, `quantum_pac_upper_bound` | Finite `X`, `Anc`, concept class `C` with shattered sets of size `≤ d`, unit `inState`, `0 < ε ≤ 1/2`, `0 < δ ≤ 1/2` | Universal `C_ub > 0` and coherent `T`-query `QuantumOracleCircuit` `(ε, δ)`-quantum PAC learner with `T ≤ (C_ub / √ε) (d + log(1/δ)) log³(1/ε)` (hence also `log⁹(1/ε)`) | `QuantumOracleCircuit`, `IsQuantumPACLearner`, `SetShatters`, `boostEqTree`, `composeAdaptiveGrover` | Unconditional `BoostEQ` replaces cited `[Gluch2021]` with sharper `log³(1/ε)` exponent; universe-polymorphic; jointly witnessed in `witness_upper_and_lower_bounds_joint` | `GENERALIZES` |
| Lemma 6.1 (`main.tex:592-601`) | `WeakPhaseQueryCircuit`, `phase_oracle_lower_bound`, `phase_oracle_lower_bound_div_angle` | `0 < d`, phase angle `η`, `δ < 1/3`, `T`-query weak phase-kickback circuit `alg` recovering `≥ (3/4) d` bits of every `u ∈ {0,1}^d` with prob `≥ 1 - δ` | `((1 - 3 δ)² / 16) * d ≤ T * \lvert sin η \rvert`, and for `η > 0`, `((1 - 3 δ)² / (16 η)) * d ≤ T` | `WeakPhaseQueryCircuit`, `phaseOracleGate`, `Cslib.Quantum.norm_inner_sq_add_sq_measureProb_sub_le_one` | Proved unconditionally under standard Lean axioms (no axiom for `[vanApeldoorn2023]` Lemma 51); explicit constant `1/16` | `FAITHFUL` |
| Lemma 6.2 (`main.tex:605-658`) | `perturbedDeltaDist`, `pacOracleFromWeakPhase`, `pacOracleFromWeakPhase_isStatePrepOracle` | Finite `X`, `Anc`, injection `eA : Bool ↪ Anc`, `x₀ ∈ Z`, `0 < (Z.erase x₀).card`, `0 ≤ ε ≤ 1/4`, `c x₀ = false`, `c (eY j) = u j`, unit `inState` and `anc0` | Explicit unitary `pacOracleFromWeakPhase` using 1 call to `c-O_u` and 1 call to `c-O_u†` satisfies `IsStatePrepOracle (perturbedDeltaDist ...) c inState anc0` | `IsStatePrepOracle`, `perturbedDeltaDist`, `ccWeakPhase`, `ccWeakPhaseInv`, `unitaryMapUnit`, `extendById` | Implements exact gate sequence eqs. `(628)–(656)`; jointly witnessed in `witness_grover_lemma62_and_alg2` | `FAITHFUL` |
| Theorem 6.3 & Theorem 1.2 (`main.tex:227-233`, `main.tex:662-670`) | `compilePACToWeakPhase`, `quantum_pac_lower_bound_of_shattered`, `quantum_pac_lower_bound` | Finite `X`, `Anc`, `W`, `2 ≤ Fintype.card Anc`, `HasFiniteVCDim C`, `2 ≤ vcDim C` (or shattered `Z` of size `d + 1`), unit `inState` and `anc0`, `0 < ε ≤ 1/4`, `0 ≤ δ < 1/3`, `IsQuantumPACLearner C ε δ inState anc0 alg` | `((1 - 3 δ)² / (64 √ε)) * d ≤ T` (Theorem 6.3) and `((1 - 3 δ)² / (128 √ε)) * vcDim C ≤ T` (Theorem 1.2) | `QuantumOracleCircuit`, `IsQuantumPACLearner`, `WeakPhaseQueryCircuit`, `HasFiniteVCDim`, `vcDim` | Explicit `2T`-query simulation of `alg` on `WeakPhaseQueryCircuit`; exact non-asymptotic constants; jointly witnessed with Theorem 1.1 on the same learner in `witness_upper_and_lower_bounds_joint` | `FAITHFUL` |
| Section 7 `k`-juntas, eqs. `(677)`, `(681)`, `(685)`, `(689)` (`main.tex:674-691`) | `IsKJunta`, `kJuntaClass`, `two_pow_le_ncard_of_setShatters`, `ncard_le_card_pow_add_one_of_vcDim`, `ncard_kJuntaClass_le`, `card_le_logb_choose_add_two_pow_of_shatters_kJunta`, `card_le_k_logb_add_two_pow_of_shatters_kJunta`, `vcDim_kJuntaClass_le`, `quantum_pac_upper_bound_kJunta` | `1 ≤ k ≤ n` (or `k ≤ n` for cardinality/VC bounds; `[Nonempty X]` for Sauer upper bound), `0 < ε ≤ 1/2`, `0 < δ ≤ 1/2`, unit `inState`, finite `Anc` | `2^d ≤ \lvert C \rvert ≤ \lvert X \rvert^d + 1`; `\lvert C_{n,k} \rvert ≤ C(n, k) 2^{2^k}`; `vcDim C_{n,k} ≤ log₂ C(n, k) + 2^k ≤ k log₂(e n / k) + 2^k`; `(ε, δ)`-quantum PAC learner using `O((1/√ε)(k log(n/k) + 2^k + log(1/δ)) log⁹(1/ε))` oracle queries | `kJuntaClass`, `SetShatters`, `HasFiniteVCDim`, `vcDim`, `Cslib.MachineLearning.PACLearning.ncard_restriction_le_sum_choose`, `Cslib.logb_choose_le_mul_logb_exp_mul_div` | All four displayed inequalities proved unconditionally; jointly witnessed for `(n, k) = (3, 1)` in `witness_kJunta_bounds` | `FAITHFUL` |

## Implementation Overview

- **Unconditional proofs of cited subroutines**: Rather than axiomatizing the two cited external
  results, this formalization proves both unconditionally under standard Lean axioms:
  1. `IdealEquivalenceLearner.lean` constructs and verifies an explicit ideal equivalence-query
     PAC learner (`BoostEQ`, via empirical $\varepsilon$-net rejection sampling and majority
     boosting) making $O((d + \log(1/\delta)) \log^3(1/\varepsilon))$ equivalence queries. This
     directly yields the sharper $\log^3(1/\varepsilon)$ upper bound
     `quantum_pac_upper_bound_log_cube` as well as Theorem 1.1's stated $\log^9(1/\varepsilon)$
     bound (`quantum_pac_upper_bound`).
  2. `WeakPhaseOracle.lean` proves Lemma 6.1 (`phase_oracle_lower_bound`) unconditionally using a
     progress-measure argument combined with
     `Cslib.Quantum.norm_inner_sq_add_sq_measureProb_sub_le_one` and Cauchy–Schwarz, yielding the
     explicit lower bound $((1 - 3\delta)^2 / 16) d \le T \lvert \sin \eta \rvert$.
- **Sharper Grover success probability**: In Theorem 3.2(ii),
  `groverCircuit_success_prob_ge_quarter` establishes the uniform lower bound
  $p_s(\theta) \ge 1/4$ directly from the closed-form sum
  $1/2 - \sin(4 M \theta) / (4 M \sin(2 \theta))$, immediately implying the stated
  $p_s(\theta) \ge 9/100$ (`groverCircuit_success_prob_ge`).
- **Explicit non-asymptotic bounds and joint witnesses**: Both Theorem 1.1 and Theorem 1.2 are
  stated with explicit universal constants and parameter regimes (`0 < ε ≤ 1/2`, `0 < δ ≤ 1/2`
  for the upper bound; `2 ≤ vcDim C`, `2 ≤ Fintype.card Anc`, `0 < ε ≤ 1/4`, `0 ≤ δ < 1/3` for
  the lower bound), and are jointly instantiated on the same finite concept class and constructed
  learner in `Witnesses.lean`.
