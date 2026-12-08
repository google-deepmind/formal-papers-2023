# Formalization of `arXiv:2310.07157v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ahmed S. Alahmed, Guido Cavraro, Andrey Bernstein, and Lang Tong,
*Operating-Envelopes-Aware Decentralized Welfare Maximization for Energy Communities*
(`arXiv:2310.07157v1`).

## Source & Attribution

- **Title**: *Operating-Envelopes-Aware Decentralized Welfare Maximization for Energy Communities*
- **Author(s)**: Ahmed S. Alahmed, Guido Cavraro, Andrey Bernstein, Lang Tong
- **Copyright**: Copyright © 2023 Ahmed S. Alahmed, Guido Cavraro, Andrey Bernstein, Lang Tong (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07157 (`arXiv:2310.07157v1`); DOI: https://doi.org/10.1109/Allerton58177.2023.10313459; 59th Annual Allerton Conference on Communication, Control, and   Computing (Allerton), 2024, 1-8
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized definitions, lemmas, theorems, witnesses, and counterexamples live in
`namespace Papers.arxiv_2310_07157`, contain zero `sorry`s, and depend **only on standard
Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems or
conjecture hypotheses. Reusable box clamping, concave tangent inequalities, and two-threshold
piecewise-linear tariff primitives are imported from `PaperLib.Optimization.SeparableTariff.Basic`.

Two source-level mathematical discrepancies discovered during formalization are documented with
machine-checked counterexamples and sharp repairs in [Formalization Notes](#formalization-notes):
1. Strict Axiom 5 of Definition 1 (`thm:equity`) fails when the DSO export rate is zero
   (`π⁻ = 0`); repaired sharply under `0 < π⁻` (`dnem_generalizedCostCausation`) and proved
   unconditionally for weak Axiom 5 (`dnem_weakGeneralizedCostCausation`).
2. The literal inside-sum placement of `P^NEM_N(∑ z_i)` in `eq:CentralWelfare` (`MktMech.tex:6`)
   scales the PCC bill by `N` (`|ι|`) and disagrees with `WelfareLemV2.tex:9`, `EffV2.tex:19,24`,
   and `thm:MktEff`; formalized cleanly via `communityWelfare` with a `Fin 2` counterexample to the
   literal inside-sum expression.

Figures 4 and 5 in `num.tex` (`WelfareZG.eps`, `NormWelfareOEs.eps`) report empirical PecanStreet
and ERCOT simulation studies and are outside the scope of deductive theorem proving; the
quadratic utility specification `eq:UtilityForm` (`num.tex:6-9`) and all mathematical claims in the
compiled paper (`main.tex` through `appendixAV2`) are formalized.

## Module Map

- `Papers/arxiv_2310_07157/` — Top-level umbrella export.
- `Papers/arxiv-2310.07157/ClampedDemand.lean` — Scalar/aggregate box-clamped demand response
  (`clampedDemand`, `aggClampedDemand`), IVT shadow-price existence (`exists_shadowPrice`,
  `shadowPrice`), variational optimality (`concave_clampedDemand_bound`), and two-threshold
  device scheduling (`twoThresholdDemand_feasible_and_sum`, `twoThresholdDemand_optimality`).
- `Papers/arxiv-2310.07157/Model.lean` — `DeviceUtility`, `Prosumer`, `Prosumer.IsFeasibleGen`,
  `Prosumer.exists_feasibleSchedule_iff`, `NemTariff` (wrapping `SeparableTariff.twoThresholdRate`
  and `twoThresholdCost`), `benchmarkSurplus`, `CommunityMechanism`, `memberSurplus`,
  `communityWelfare`, `GeneralizedCostCausation`, `WeakGeneralizedCostCausation`, and
  `IsDecentralizedWelfareOptimal`.
- `Papers/arxiv-2310.07157/Mechanism.lean` — OEs-aware D-NEM mechanism (`dnemCommunityAgg`,
  `dnemSigma1`, `dnemSigma2`, `dnemClearingPrice`, `dnemPrice`, `dnemPayment`, `dnemMechanism`),
  monotonicity in generation (`dnemPrice_antitone`), and operating-envelope threshold shifts
  (`dnemSigma1_mono_oe`, `dnemSigma2_mono_oe`, `dnemPrice_mono_oe`).
- `Papers/arxiv-2310.07157/MemberSchedule.lean` — Lemma 1 (`lem:OptSchedule`): thresholds
  `memberOptTheta1`, `memberOptTheta2`, three-branch schedule `memberOptDemand`, net consumption
  `memberOptNetCons`, optimality (`memberOptDemand_optimal`, `memberOptSurplus_optimal`),
  generation monotonicity (`memberOptDemand_dnem_mono_b`, `memberOptNetCons_dnem_antitone_single`),
  and piecewise surplus (`memberOptSurplus_piecewise`).
- `Papers/arxiv-2310.07157/Benchmark.lean` — Lemma 2 (`lem:BenchmarkSur`): thresholds
  `benchDelta1`–`benchDelta4`, five-zone optimal response (`benchOptDemand`), net consumption,
  surplus (`benchOptSurplus`), feasibility (`benchOptDemand_feasible`), global optimality
  (`benchOptDemand_optimal`), and generation monotonicity (`benchOptSurplus_monotoneOn`).
- `Papers/arxiv-2310.07157/Theory.lean` — Theorem 1 (`individual_rationality`,
  `uniformPrice_surplus_ge_benchmark`, boundary parity cases), Lemma 3 (`centralOptDemand`,
  `centralOptWelfare`, `centralOptDemand_optimal`, `centralOptWelfare_eq_sSup`), Theorem 2
  (`dnem_profit_neutrality`, `aggregate_memberOptSurplus_eq_centralOptWelfare`,
  `aggregate_memberOptSurplus_eq_sSup`, `decentralized_welfare_optimality`), and Theorem 3
  (`dnem_weakGeneralizedCostCausation`, `dnem_generalizedCostCausation_of_price_pos`,
  `dnem_generalizedCostCausation`).
- `Papers/arxiv-2310.07157/Examples.lean` — Quadratic utility family (`quadDeviceUtility`),
  critical inflexible load witness (`inflexibleDevice_witness`), and heterogeneous `Fin 2`
  non-vacuity witness (`sampleTariff`, `sampleMembers`, `sampleGen`).
- `Papers/arxiv-2310.07157/Counterexamples.lean` — `π⁻ = 0` counterexamples refuting strict
  Axiom 5 (`counterexample_generalizedCostCausation_piMinus_zero`,
  `exists_counterexample_generalizedCostCausation_piMinus_zero`), and `MktMech.tex:6` inside-sum
  counterexample (`counterexample_centralWelfare_inside_sum`).

## Source Correspondence

| Paper Component | Compiled Source | Lean Declaration(s) |
|---|---|---|
| Device utility & box limits (`eq:Conslimit`, §II-C) | `ECmodel.tex:19-23,82` | `DeviceUtility`, `Prosumer.IsBoxFeasible`, `inflexibleDevice` |
| Net consumption & OEs (`eq:Netconsi`, `eq:NetconsN`) | `ECmodel.tex:44-52` | `Prosumer.netCons`, `Prosumer.IsFeasibleSchedule` |
| Feasibility assumption (`eq:feasibilityAssum`) | `ECmodel.tex:92-95` | `Prosumer.IsFeasibleGen`, `Prosumer.exists_feasibleSchedule_iff` |
| DSO NEM X tariff (`eq:Pcommunity`) | `ECmodel.tex:57-65` | `NemTariff`, `NemTariff.price`, `NemTariff.payment` |
| Benchmark problem (`eq:SurplusBench`, `eq:BenchmarkProblem`) | `ECmodel.tex:100-111` | `benchmarkSurplus`, `benchOptSurplus_monotoneOn` |
| Generalized cost-causation (`def:CostCausation`) | `ECmodel.tex:116-125` | `GeneralizedCostCausation`, `WeakGeneralizedCostCausation` |
| Decentralized optimality (Definition 2, `eq:CentralWelfare`) | `MktMech.tex:3-15` | `communityWelfare`, `IsDecentralizedWelfareOptimal` |
| D-NEM pricing & payments (`eq:PricingMechanism`, `eq:PaymentRule`, `eq:MonotonicPrice`) | `MktMech.tex:24-73` | `dnemSigma1`, `dnemSigma2`, `dnemClearingPrice`, `dnemPrice`, `dnemPrice_antitone`, `dnemPrice_mono_oe`, `dnemMechanism` |
| Lemma 1 (`lem:OptSchedule`, Fig. 3) | `MktMech.tex:94-124`, `MemberLemV2.tex` | `memberOptTheta1`, `memberOptTheta2`, `memberOptDemand`, `memberOptDemand_optimal`, `memberOptDemand_dnem_mono_b`, `memberOptNetCons_dnem_antitone_single` |
| Lemma 2 (`lem:BenchmarkSur`) | `BenchmarkLemV2.tex:1-127` | `benchDelta1`–`benchDelta4`, `benchOptDemand`, `benchOptSurplus`, `benchOptDemand_optimal` |
| Theorem 1 (`thm:IndRat`) | `MktMech.tex:135-141`, `IndRatV2.tex` | `uniformPrice_surplus_ge_benchmark`, `individual_rationality` |
| Lemma 3 (`lem:CentralizedWelfare`) | `WelfareLemV2.tex:1-76` | `centralOptDemand`, `centralOptWelfare`, `centralOptDemand_optimal`, `centralOptWelfare_eq_sSup` |
| Theorem 2 (`thm:MktEff`) | `theory.tex:3-5`, `EffV2.tex` | `dnem_profit_neutrality`, `aggregate_memberOptSurplus_eq_centralOptWelfare`, `decentralized_welfare_optimality` |
| Theorem 3 (`thm:equity`) | `theory.tex:9-11`, `EquityV2.tex` | `dnem_weakGeneralizedCostCausation`, `dnem_generalizedCostCausation_of_price_pos`, `dnem_generalizedCostCausation` |
| Quadratic utility (`eq:UtilityForm`) | `num.tex:6-9` | `quadUtil`, `quadDeviceUtility`, `sampleMembers` |

## Formalization Notes

Two mathematical discrepancies were identified while formalizing Ahmed S. Alahmed, Guido
Cavraro, Andrey Bernstein, and Lang Tong, *Operating-Envelopes-Aware Decentralized Welfare
Maximization for Energy Communities* (`arXiv:2310.07157v1`). Both are repairable statement
discrepancies: each is formally refuted as literally stated via a 0-`sorry` theorem in
`namespace Papers.arxiv_2310_07157` under standard Lean axioms, paired with its sharp repair
and complete downstream proofs.

### 1. Strict Cost-Causation Sign (Axiom 5) at Zero Export Rate (`π⁻ = 0`)

- **Source location**: `ECmodel.tex:65` (`π⁻ ≥ 0`), `ECmodel.tex:123` (`def:CostCausation` Axiom 5),
  `theory.tex:9-11` (`thm:equity`), and `appendixAV2/EquityV2.tex:43` (`arXiv:2310.07157v1`).
- **Issue**: Section II (`ECmodel.tex:65`) permits `π⁻ ≥ 0` (including `π⁻ = 0`, a common
  zero-export-credit tariff). However, the proof of Axiom 5 in `appendixAV2/EquityV2.tex:43`
  asserts `Γ^DNEM > 0`. Whenever `π⁻ = 0` and community aggregate generation satisfies
  `b_N > σ₂(b)`, the D-NEM price is `Γ^DNEM(b) = π⁻ = 0`, so every member pays `0 * z_i* = 0` even
  when individual members have strict net import `z_i* > 0` or strict net export `z_i* < 0`.
  Consequently, strict Axiom 5 (`z_i > 0 → P_i > 0` and `z_i < 0 → P_i < 0`) fails.
- **Formal refutation**:
  - `Papers.arxiv_2310_07157.counterexample_generalizedCostCausation_piMinus_zero` and
    `Papers.arxiv_2310_07157.exists_counterexample_generalizedCostCausation_piMinus_zero`
    (`Papers/arxiv-2310.07157/Counterexamples.lean`) construct a concrete `Fin 2` community
    satisfying all standing hypotheses (`0 ≤ π⁻ ≤ π⁺`, `0 ≤ b_i`, `IsFeasibleGen`) where member 0
    strictly imports (`z₀* = 2 > 0`), member 1 strictly exports (`z₁* = -3 < 0`), yet `Γ^DNEM = 0`
    refutes `GeneralizedCostCausation`.
- **Sharp repair**:
  - Under the sharp hypothesis `0 < τ.piMinus` (or more generally `0 < dnemPrice τ m b`), all five
    strict axioms of Definition 1 hold: `Papers.arxiv_2310_07157.dnem_generalizedCostCausation`
    and `Papers.arxiv_2310_07157.dnem_generalizedCostCausation_of_price_pos`
    (`Papers/arxiv-2310.07157/Theory.lean`).
  - Unconditionally for any `0 ≤ τ.piMinus`, Axioms 1–4 and weak Axiom 5 (`≤ 0 ≤`) hold:
    `Papers.arxiv_2310_07157.dnem_weakGeneralizedCostCausation`.

### 2. Parenthesis Placement in `eq:CentralWelfare` (`MktMech.tex:6`)

- **Source location**: `MktMech.tex:6` (`eq:CentralWelfare`, `arXiv:2310.07157v1`).
- **Issue**: Line 6 of `MktMech.tex` writes
  `∑_{i=1}^N (U_i(d_i) - P^NEM_N(∑_{i=1}^N z_i))`, placing the PCC payment `P^NEM_N(∑ z_i)` inside
  the outer sum over `i` (and wrapping the deterministic objective in `𝔼[·]`). Literally read, the
  inside-sum placement multiplies the PCC bill by `N`, contradicting `appendixAV2/WelfareLemV2.tex:9`
  (`∑_{i=1}^N U_i(d_i) - P^π_N(z_N)`), `appendixAV2/EffV2.tex:19,24`, profit neutrality, and
  Theorem 2 (`thm:MktEff`).
- **Formal refutation**:
  - `Papers.arxiv_2310_07157.counterexample_centralWelfare_inside_sum`
    (`Papers/arxiv-2310.07157/Counterexamples.lean`) defines `literalInsideSumWelfare` matching
    `MktMech.tex:6` literally and proves on a feasible `Fin 2` instance (`b = ![0, 0]`) that every
    individually feasible schedule achieves literal inside-sum welfare `≤ 0`, whereas
    `∑ i, memberOptSurplus ceTariff ceMembers i b = 1`, refuting `thm:MktEff` under the inside-sum
    parenthesization.
- **Repair**:
  - Using the intended deterministic objective `communityWelfare τ m b d = (∑ i, (m i).utility (d i)) - τ.payment (∑ i, (m i).netCons (d i) (b i))`
    from `WelfareLemV2.tex:9` and `EffV2.tex:19,24`, Lemma 3 and Theorem 2 hold unconditionally:
    `Papers.arxiv_2310_07157.centralOptDemand_optimal`,
    `Papers.arxiv_2310_07157.centralOptWelfare_eq_sSup`,
    `Papers.arxiv_2310_07157.aggregate_memberOptSurplus_eq_centralOptWelfare`,
    `Papers.arxiv_2310_07157.aggregate_memberOptSurplus_eq_sSup`, and
    `Papers.arxiv_2310_07157.decentralized_welfare_optimality`.
