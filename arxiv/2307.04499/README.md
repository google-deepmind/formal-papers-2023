# First order synthesis for data words revisited (`arXiv:2307.04499`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Julien Grange and Mathieu Lehaut, *"First order synthesis for data words
revisited"* (`arXiv:2307.04499v1`). Every compiled theorem, lemma, Table 1 classification cell, and
remark in `main.tex` is proved unconditionally under standard Lean
axioms, with zero `sorry`s and zero external theorem axioms.

## Source & Attribution

- **Title:** *First order synthesis for data words revisited*
- **Author(s):** Julien Grange, Mathieu Lehaut
- **Copyright:** Copyright © 2023 Julien Grange, Mathieu Lehaut (retained under CC BY 4.0).
- **Source:** https://arxiv.org/abs/2307.04499 (`arXiv:2307.04499`)
- **Source Paper License:** Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties:** Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice:** These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Map

All declarations live in `namespace Papers.arxiv_2307_04499` and are exported via
`Papers/arxiv_2307_04499/`.

| Module | Contents |
| :--- | :--- |
| `Defs.lean` | Finite/infinite data words (`DataWord`), `FO[~]`/`FO^2[~]`/`FO^2[~, <]`/`FO^2[~, +1]`/`FO^2[~, <, +1]` on `Cslib.Logic.FO.RawFormula`, strategies (`Compatible`, `Fair`, `IsWinning`), `PartSynth`, `SharedSynth`, non-vacuity witnesses (`partSynth_witness_pos`, `partSynth_witness_neg`) |
| `VectorGame.lean` | Parametrised vector games (`VectorGame`, `Conf`, `Reach`, `SystemWins`, `EnvWins`) and determinacy (`vectorGame_determined`) |
| `VectorGameBounds.lean` | Environment monotonicity cutoff (`envCutoff`, `vectorGame_env_monotone`), flow-simulation system cutoff (`sysCutoff`, `vectorGame_sys_cutoff`), and bounded search equivalence |
| `FOeqEF.lean` | Ehrenfeucht–Fraïssé game invariance for `FO[~]` over data words (`foeq_eq_of_same_profile`) |
| `FOeqBridge.lean` | Synthesis game / parametrised vector game equivalence (`hasPartWin_iff_vectorGame_systemWins`) and **Lemma 1** (`lemma_more_is_better`) |
| `FOeqCoding.lean` | Primitive-recursive encoding of bounded vector-game configurations and backward-induction winning tables |
| `FOeqDecidable.lean` | **Theorem 2** (`theorem_partSynth_FOeq_decidable`) and Table 1 corollary (`theorem_partSynth_FOtwoeq_decidable`) |
| `Minsky.lean`, `MinskyCompile.lean`, `MinskyUndec.lean` | Two-counter Minsky machines (`MinskyMachine`) and unconditional proof of halting undecidability from `CslibFrontier`'s single-tape Turing machine universality |
| `UndecCommon.lean` | Two-variable fragment builder `InFrag`, `Primrec` formula combinators, pure-System play extension `extendPureSys`, and process-stamped Minsky schedule bridge |
| `UndecPartOrdDef.lean`, `UndecPartOrdFwd.lean`, `UndecPartOrd.lean` | Order-based Minsky reduction and **Theorem 3** (`theorem_partSynth_FOtwoeqord_undecidable`) |
| `UndecPartSuccDef.lean`, `UndecPartSucc.lean` | Successor-based Minsky reduction, **Theorem 4** (`theorem_partSynth_FOtwoeqplusone_undecidable`), and Table 1 corollary (`theorem_partSynth_FOtwoall_undecidable`) |
| `UndecSharedDef.lean`, `UndecSharedPrimrec.lean`, `UndecSharedProfDef.lean`, `UndecSharedProf.lean`, `UndecSharedMono.lean`, `UndecSharedFwdInv.lean`, `UndecSharedFwdBase.lean`, `UndecSharedFwdStep.lean`, `UndecSharedFwd.lean`, `UndecSharedRevBase.lean`, `UndecSharedRevZero.lean`, `UndecShared.lean` | Split-letter shared-process Minsky reduction, **Theorem 5** (`theorem_sharedSynth_FOtwoeq_undecidable`), all four `SharedSynth` Table 1 corollaries, `sharedSynth_witness_pos`/`neg`, and `env_small_cardinality_nonmonotone` |

## Formalization Notes

1. **Data-word structures and FO fragments.** Finite and infinite plays over partitioned or shared
   processes are modeled by `DataWord aS aE nS nE nSE` with domain `w.Pos ⊕ Proc nS nE nSE` so
   that process predicates `ℙ_S`, `ℙ_E`, `ℙ_SE` quantify faithfully even over empty plays or
   processes with zero occurrences (matching the remark at `main.tex:590`). Formulas use
   `Cslib.Logic.FO.RawFormula` (`CslibFrontier.Logics.FirstOrder.Raw.Basic`), with decidability and
   undecidability stated via Mathlib's `ComputablePred` (`Mathlib.Computability.Primrec.Basic` /
   `Mathlib.Computability.Halting`) on the primitively encoded instance type
   `SynthInst := (ℕ × ℕ) × RawFormula`.
2. **Unconditional proofs of cited background results.** Rather than axiomatizing results cited
   from Bérard–Bollig–Lehaut–Sznajder (FoSSaCS 2020) or Minsky (1967), the formalization proves all
   of them directly under standard Lean axioms:
   - Parametrised vector-game equivalence (`hasPartWin_iff_vectorGame_systemWins`, BBLS20 Lemma 11)
     via `FO[~]` Ehrenfeucht–Fraïssé games (`FOeqEF.lean`, `FOeqBridge.lean`).
   - System-process cutoff (`vectorGame_sys_cutoff`, BBLS20 Theorem 15) via finite-flow simulation
     (`VectorGameBounds.lean`).
   - Direct primitive-recursive backward induction on the bounded vector game (`FOeqCoding.lean`,
     `FOeqDecidable.lean`), avoiding any dependence on external Büchi–Landweber synthesis machinery.
   - Two-counter Minsky machine halting undecidability (`MinskyUndec.lean`) by compiling single-tape
     Turing machines (`CslibFrontier.Computability.Machines.Turing.SingleTape.TM0Universal`) into
     two-counter Minsky machines.
3. **Constructive threshold in Lemma 1.** In the proof of Lemma 1 (`main.tex:609`), taking
   `envCutoff aE B K := (K + 1) * (aE + 1) ^ (aE * B)` handles the edge case `K = 0` uniformly
   alongside `K ≥ 1` while matching the existential statement of `lem:more_is_better` verbatim.
4. **Non-vacuity witnesses.** Positive and negative non-degenerate witnesses are proved for both
   synthesis predicates (`partSynth_witness_pos`, `partSynth_witness_neg`, `sharedSynth_witness_pos`,
   `sharedSynth_witness_neg`), together with the explicit small-cardinality non-monotonicity
   witness `env_small_cardinality_nonmonotone` (`main.tex:590`).

## Correspondence Table

| Source label (file:line) | Lean declaration(s) | Hypotheses: source vs Lean | Conclusion: source vs Lean | Definitions used | Fidelity rules checked | Verdict |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Lemma 1 `lem:more_is_better` (`main.tex:592-595`) | `Papers.arxiv_2307_04499.lemma_more_is_better` | Source: alphabet `A = A_S ⊎ A_E`, sentence `φ ∈ FO[~]`. Lean: `(aS aE : ℕ) (φ : RawFormula) (hφ : IsFOeq aS aE φ)`. Exact 1:1 binder match. | Source: `∃ n_E^{min} ∈ ℕ, ∀ n_S, ∀ n_E ≥ n_E^{min}`, `(n_S, n_E + 1)`-win implies `(n_S, n_E)`-win. Lean: `∃ nE_min : ℕ, ∀ nS nE : ℕ, nE_min ≤ nE → HasPartWin aS aE nS (nE + 1) φ → HasPartWin aS aE nS nE φ`. | `DataWord`, `IsFOeq`, `HasPartWin`, `VectorGame`, `envCutoff` | Verified exact quantifier order, unbounded `aS aE nS nE : ℕ`, unconditional vector-game bridge, and standard Lean axioms only. | `FAITHFUL` |
| Small-cardinality remark (`main.tex:590`) | `Papers.arxiv_2307_04499.env_small_cardinality_nonmonotone` | Source: none (existential example in `FO[~]`). Lean: no hypotheses; exhibits `aS = 1, aE = 1, φ = ∃ x, ℙ_E(x) ∈ FO^2[~]`. | Source: a game where Environment wins if `P_E = ∅` and loses as soon as `\lvert P_E \rvert ≥ 1`. Lean: `∀ nS, ¬ HasPartWin aS aE nS 0 φ` and `∀ nS nE, 1 ≤ nE → HasPartWin aS aE nS nE φ`. | `IsFOtwoeq`, `HasPartWin`, `fProcE` | Verified `φ ∈ FO^2[~] ⊆ FO[~]`, concrete witness on intended `DataWord` domain, no degeneracies. | `FAITHFUL` |
| Theorem 2 `th:eq` & Table 1 (`main.tex:572-573, 635-638`) | `Papers.arxiv_2307_04499.theorem_partSynth_FOeq_decidable`, `Papers.arxiv_2307_04499.theorem_partSynth_FOtwoeq_decidable` | Source: none (global decidability statements for `PartSynth(FO[~])` and `PartSynth(FO^2[~])`). Lean: no hypotheses. | Source: `PartSynth(FO[~])` and `PartSynth(FO^2[~])` are decidable. Lean: `ComputablePred (PartSynth IsFOeq)` and `ComputablePred (PartSynth IsFOtwoeq)` (proved via `PrimrecPred`). | `ComputablePred`, `PartSynth`, `IsFOeq`, `IsFOtwoeq`, `VectorGame`, `envCutoff`, `sysCutoff` | Verified exact `ComputablePred` encoding via `Primrec`, positive/negative witnesses `partSynth_witness_{pos,neg}`, standard Lean axioms only. | `FAITHFUL` |
| Theorem 3 `th:twoeqord` (`main.tex:574, 668-671`) | `Papers.arxiv_2307_04499.theorem_partSynth_FOtwoeqord_undecidable` | Source: none (global undecidability statement for `PartSynth(FO^2[~, <])`). Lean: no hypotheses. | Source: `PartSynth(FO^2[~, <])` is undecidable. Lean: `¬ ComputablePred (PartSynth IsFOtwoeqord)`. | `ComputablePred`, `PartSynth`, `IsFOtwoeqord`, `MinskyMachine`, `phiPartOrd` | Verified primitive-recursive many-one reduction from unconditional Minsky halting undecidability, `FO^2[~, <]` membership, and both reduction directions. | `FAITHFUL` |
| Theorem 4 `th:twoeqplusone` & Table 1 (`main.tex:575-576, 837-840`) | `Papers.arxiv_2307_04499.theorem_partSynth_FOtwoeqplusone_undecidable`, `Papers.arxiv_2307_04499.theorem_partSynth_FOtwoall_undecidable` | Source: none (global undecidability statements for `PartSynth(FO^2[~, +1])` and `PartSynth(FO^2[~, <, +1])`). Lean: no hypotheses. | Source: `PartSynth(FO^2[~, +1])` and `PartSynth(FO^2[~, <, +1])` are undecidable. Lean: `¬ ComputablePred (PartSynth IsFOtwoeqplusone)` and `¬ ComputablePred (PartSynth IsFOtwoall)`. | `ComputablePred`, `PartSynth`, `IsFOtwoeqplusone`, `IsFOtwoall`, `MinskyMachine`, `phiPartSucc` | Verified primitive-recursive reduction using only `+1` and `~` in 2 variables, unconditional Minsky halting undecidability, and standard Lean axioms only. | `FAITHFUL` |
| Theorem 5 `th:twomixed` & Table 1 (`main.tex:572-576, 854-857`) | `Papers.arxiv_2307_04499.theorem_sharedSynth_FOtwoeq_undecidable`, `theorem_sharedSynth_FOeq_undecidable`, `theorem_sharedSynth_FOtwoeqord_undecidable`, `theorem_sharedSynth_FOtwoeqplusone_undecidable`, `theorem_sharedSynth_FOtwoall_undecidable` | Source: none (global undecidability statements for `SharedSynth(FO^2[~])` and its superfragments in Table 1). Lean: no hypotheses. | Source: `SharedSynth` is undecidable for `FO^2[~]`, `FO[~]`, `FO^2[~, <]`, `FO^2[~, +1]`, and `FO^2[~, <, +1]`. Lean: `¬ ComputablePred (SharedSynth L)` for all five fragments `L`. | `ComputablePred`, `SharedSynth`, `IsFOtwoeq`, `IsFOeq`, `IsFOtwoeqord`, `IsFOtwoeqplusone`, `IsFOtwoall`, `MinskyMachine`, `phiShared` | Verified split-letter `a_1, a_2, b_1, b_2` 2-variable reduction, positive/negative witnesses `sharedSynth_witness_{pos,neg}`, and standard Lean axioms only. | `FAITHFUL` |
