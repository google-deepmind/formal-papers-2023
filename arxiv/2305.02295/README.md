# Time is not a Healer, but it Sure Makes Hindsight 20:20 (`arXiv:2305.02295v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Eli Gafni and Giuliano Losa,
*"Time is not a Healer, but it Sure Makes Hindsight 20:20"* (`arXiv:2305.02295v1`).

## Source & Attribution

- **Title**: *Time is not a Healer, but it Sure Makes Hindsight 20:20*
- **Author(s)**: Eli Gafni, Giuliano Losa
- **Copyright**: Copyright © 2023 Eli Gafni, Giuliano Losa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.02295v1 (`arXiv:2305.02295v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

All compiled definitions, lemmas, simulation theorems, and impossibility proofs in
`main.tex` are formalized unconditionally under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2305_02295` (exported via
`Papers/arxiv_2305_02295/`):

- **Section 2 (Models, Colorless Tasks, and Simulation)**: Formalizes the four 1-resilient
  distributed models (FLP asynchronous message-passing, asynchronous MWMR shared memory via
  `Cslib.Distributed.SharedMemory.registerObj`, synchronous fail-to-receive, and synchronous
  fail-to-send), downward-closed colorless tasks, binary consensus, operational model simulation
  (`Simulates`, `ModelEquiv`), and Lemma 1 (`solvesColorlessTask_of_simulates`).
- **Section 3 (Model Equivalences)**: Proves both directions of `fail-to-receive ≡ fail-to-send`
  (`ftr_simulates_by_fts` for `n ≥ 2`, Lemma 2 `getCore_emulation` and `fts_simulates_by_ftr` for
  `n ≥ 3`) and both directions of `FLP ≡ fail-to-receive` (`ftr_simulates_by_flp` via the folklore
  synchronizer for `n ≥ 2`, `flp_simulates_by_ftr` via gossip simulation for `n ≥ 3`), yielding
  the three-way equivalence `FLP ≡ fail-to-receive ≡ fail-to-send` for `n ≥ 3`
  (`three_models_equiv`). Consistent with `main.tex:284` (which delegates `FLP ≡ shared-memory`
  to Lynch's textbook and the ABD construction), the shared-memory model is formally defined and
  connected to the upstream ABD atomic-register theorem (`abd_oneResilient_atomicRegister`).
- **Section 4 (Constructive Consensus Impossibility)**: Formalizes `p`-silent / `1`-silent
  executions, eventual pseudo-consensus (repaired from the literal global-from-`c₁` reading; see
  `## Formalization Notes`), `p`-dependent configurations, sequences of adjacent configurations,
  Lemmas 3, 4, and 5, Theorem 1 (`exists_nonDeciding_exec_of_eventualPseudoConsensus`), and
  consensus impossibility across fail-to-send (`n ≥ 2`), fail-to-receive (`n ≥ 2`), and FLP
  (`n ≥ 3`), alongside a direct phase-king eventual pseudo-consensus protocol for `n ≥ 3`
  (`phaseKingAlg`, `phaseKing_isEventualPseudoConsensus`) and non-vacuity/sharpness witnesses.

## Upstream Declarations Reused

- `Cslib.ωSequence` (`Cslib.Foundations.Data.OmegaSequence.Defs`) — infinite configuration and
  action schedules in FLP, shared-memory, fail-to-receive, and fail-to-send models.
- `Cslib.Distributed.SharedMemory.RegOp`, `Cslib.Distributed.SharedMemory.registerObj`
  (`CslibFrontier.Computability.Distributed.SharedMemory.Hierarchy`) — atomic MWMR register
  operations and semantics in `SharedMemAlg` / `SharedMemAlg.Step`.
- `Cslib.Distributed.ABD.implementsAtomicRegister_abd`
  (`CslibFrontier.Computability.Distributed.ABD.Protocol`) — specialized to `t = 1` and
  `3 ≤ Fintype.card P` in `abd_oneResilient_atomicRegister` (`main.tex:149`).
- `Cslib.FLP.Consensus.one_not_exists` (`Cslib.Computability.Distributed.FLP.Impossibility`) —
  recalled in `cslib_flp_consensus_impossible` as an independent upstream confirmation of FLP
  impossibility alongside our reduction-derived `not_solvesConsensus_flp`.

## Module Map

| Module | Contents |
| :--- | :--- |
| [Papers/arxiv_2305_02295/](Papers/arxiv_2305_02295/) | Root export umbrella for `Papers.arxiv_2305_02295`. |
| [Models.lean](Papers/arxiv_2305_02295/Models.lean) | Four 1-resilient models, colorless tasks, binary consensus, `Simulates`, `ModelEquiv`, Lemma 1. |
| [GetCore.lean](Papers/arxiv_2305_02295/GetCore.lean) | `ftr_simulates_by_fts`, 3-phase get-core `getCore_emulation` (Lemma 2), `fts_simulates_by_ftr`, `fts_equiv_ftr`, and `literalGetCore_emulation_false`. |
| [SyncSim.lean](Papers/arxiv_2305_02295/SyncSim.lean) | Folklore synchronizer `syncCompile`, `ftr_simulates_by_flp`, and `abd_oneResilient_atomicRegister`. |
| [GossipBase.lean](Papers/arxiv_2305_02295/GossipBase.lean) | Gossip state/tags (`MsgId`, `TaggedMsg`, `GossipState`), `gossipCompile`, 0-fault FLP extension, global invariant, 2-round message spread. |
| [GossipFlatten.lean](Papers/arxiv_2305_02295/GossipFlatten.lean) | Round-by-round FLP flattening (`roundFlpConfig`, `gossip_round_segment`, `gossip_finite_prefix`). |
| [GossipSim.lean](Papers/arxiv_2305_02295/GossipSim.lean) | `flp_simulates_by_ftr`, `flp_equiv_ftr`, `flp_equiv_fts`, `three_models_equiv`. |
| [Impossibility.lean](Papers/arxiv_2305_02295/Impossibility.lean) | `IsPSilent`, `IsOneSilent`, `IsLiteralPseudoConsensus`, `IsEventualPseudoConsensus`, `IsPDependent`, `IsAdjacentSeq`, Lemmas 3–5, Theorem 1, consensus impossibility corollaries, `cslib_flp_consensus_impossible`. |
| [PhaseKing.lean](Papers/arxiv_2305_02295/PhaseKing.lean) | Phase-king eventual pseudo-consensus protocol `phaseKingAlg`, `phaseKing_isEventualPseudoConsensus`, and `fin3_phaseKing_witness`. |
| [Witnesses.lean](Papers/arxiv_2305_02295/Witnesses.lean) | 2-round counterexample `twoRoundLiteralAlg` (`twoRoundLiteral_isLiteralPseudoConsensus`, `twoRoundLiteral_every_exec_decides`, `twoRoundLiteral_l3_false`), sharpness witness `fin1_solvesConsensus_fts`, and four-model non-vacuity `anyInputTask_solved_all_models`. |

## Statement Coverage

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2305_02295` | Notes |
| :--- | :--- | :--- |
| §2 Models (`main.tex:194-240`) | `FlpAlg`, `SharedMemAlg`, `SyncAlg`, `ftsExec`, `ftrExec`, `DistModel` | Reuses `Cslib.ωSequence` and `Cslib.Distributed.SharedMemory.registerObj` |
| §2.1 Lemma 1 (`main.tex:267-269`) | `solvesColorlessTask_of_simulates`, `solvesColorlessTask_iff_of_equiv` | Operational simulation preserves colorless-task solvability |
| §2.1 Consensus Definition (`main.tex:272-279`) | `consensusTask`, `mem_consensusTask_iff`, `consensusTask_validity_iff_subset` | Colorless binary consensus task |
| §3.1.1 FTS simulates FTR (`main.tex:289-291`) | `ftr_simulates_by_fts` | Proved for `2 ≤ Fintype.card P` (see Note 2 on header `≤` direction) |
| §3.1.2 Lemma 2 (`main.tex:313-316`) | `getCore_emulation`, `getCore_exists_fts_move` | Sharp self-retaining repair for `3 ≤ Fintype.card P`; see Note 1 |
| §3.1.2 FTR simulates FTS (`main.tex:293-332`) | `fts_simulates_by_ftr`, `fts_equiv_ftr` | Proved for `3 ≤ Fintype.card P` |
| §3.2.1 FLP simulates FTR (`main.tex:336-352`) | `ftr_simulates_by_flp` | Synchronizer simulation for `2 ≤ Fintype.card P` |
| §3.2.2 FTR simulates FLP (`main.tex:357-365`) | `flp_simulates_by_ftr`, `flp_equiv_ftr`, `flp_equiv_fts`, `three_models_equiv` | Gossip simulation and three-way equivalence for `3 ≤ Fintype.card P` |
| §1 / §3 ABD bridge (`main.tex:149, 284`) | `abd_oneResilient_atomicRegister` | Specializes `Cslib.Distributed.ABD.implementsAtomicRegister_abd` to `t = 1` |
| §4 `p`-silent / `1`-silent Def. (`main.tex:374-377`) | `IsPSilent`, `IsOneSilent`, `pSilentAdv` | Exact match to `c₁ --(p, P)--> c₂ --> ...` |
| §4 Pseudo-consensus Def. (`main.tex:382-384, 388`) | `IsLiteralPseudoConsensus`, `IsEventualPseudoConsensus`, `phaseKing_isEventualPseudoConsensus` | Repaired to suffix termination; literal reading refuted in Note 3 |
| §4 `p`-dependent Def. (`main.tex:390-393`) | `IsPDependent`, `IsPDependent.no_proc_decided` | Includes irrevocability consequence |
| §4 Adjacent sequence Def. (`main.tex:395-398`) | `IsAdjacentConfigs`, `IsAdjacentSeq` | Adjacent configurations differing at a single process |
| §4 Lemma 3 (`main.tex:401-406`) | `exists_pDependent_of_adjacentSeq` | 1-dimensional Sperner step for `IsEventualPseudoConsensus` |
| §4 Lemma 4 (`main.tex:424-427`) | `exists_pDependent_init` | Exists `p`-dependent initial configuration (`2 ≤ Fintype.card P`) |
| §4 Lemma 5 (`main.tex:438-442`) | `exists_pDependent_step` | Inductive step from `p`-dependent reachable configuration |
| §4 Theorem 1 (`main.tex:473-475`) | `exists_nonDeciding_exec_of_eventualPseudoConsensus` | Infinite non-deciding FTS execution (`2 ≤ Fintype.card P`) |
| §1 / §4 Consensus Impossibility (`main.tex:371, 473-475`) | `not_solvesConsensus_fts`, `not_solvesConsensus_ftr`, `not_solvesConsensus_flp`, `cslib_flp_consensus_impossible` | Impossibility in FTS (`n ≥ 2`), FTR (`n ≥ 2`), and FLP (`n ≥ 3`), plus `Cslib` recall |

## Formalization Notes

Three minor formulation discrepancies in the source preprint (`arXiv:2305.02295v1`) were encountered
during formalization; each is cleanly repairable without weakening the paper's main claims, and the
two substantive repairs are accompanied below by compiling Lean 4 counterexamples under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) together with the sharp repaired theorems:

1. **Get-core self-retention (`main.tex:201, 305-315`) and holder set (`main.tex:326`)**:
   Line 201 specifies that processes never send messages to themselves, while the bulleted prose at
   lines 305–310 describes each phase of get-core as broadcasting only "the set of simulated
   messages it received in the previous phase" without explicitly including the process's own
   simulated message (in phase 1) or previously accumulated set (in phases 2–3). Under the literal
   no-self-retention interpretation (`literalGetCorePhase1`–`literalGetCorePhase3`), Lemma 2
   (`main.tex:313-316`) fails already for `n = 3`: in
   `Papers.arxiv_2305_02295.literalGetCore_emulation_false`, an explicit 3-phase FTR adversary on
   `Fin 3` leaves every process delivering strictly fewer than 2 messages, so no 2-process core `S`
   exists. Retaining each process's own simulated message in phase 1 and its accumulated set across
   phases 2–3 (`getCorePhase1`–`getCorePhase3`) restores both Lemma 2 (`getCore_emulation`) and the
   full simulation `fts_simulates_by_ftr` for every `3 ≤ Fintype.card P`. Additionally, the
   parenthetical `(the members of S and p_l)` at `main.tex:326` identifies the `n - 1` holders at
   the end of phase 2 slightly imprecisely: the guaranteed `≥ n - 1` holders of `S`'s messages are
   `p_l` together with the `≥ n - 2` processes distinct from `p_l` that heard from `p_l` in phase 2
   (which need not coincide with the phase-1 set `S`).

2. **Transposed `≤` direction in Section 3.1 headings (`main.tex:289, 291, 293`)**:
   Lines 146, 151, and 247 define `B ≤ A` to mean "`A` simulates `B`" (so `fail-to-receive ≤
   fail-to-send` is the trivial direction, since every fail-to-send execution is already a
   fail-to-receive execution, whereas simulating fail-to-send in fail-to-receive requires get-core
   for `n ≥ 3`). In Section 3.1, the two subsubsection headers (`main.tex:289`, `main.tex:293`) and
   line 291 swap the `≤` direction relative to the body text and Section 1–2 convention. The
   formalization follows the consistent definition of `main.tex:146, 151, 247`: `ftr_simulates_by_fts`
   (`Simulates P .ftr .fts`, `n ≥ 2`) and `fts_simulates_by_ftr` (`Simulates P .fts .ftr`, `n ≥ 3`).

3. **Global-from-`c₁` vs. eventual (suffix) pseudo-consensus (`main.tex:370, 374-392, 438-479`)**:
   Lines 374–384 define `p`-silent executions starting from an initial configuration `c₁`, and
   pseudo-consensus as terminating in failure-free and 1-silent executions. However, the inductive
   proof of Lemma 5 (`main.tex:438-462`) evaluates "the failure-free decision from `c'`" and
   "the `q`-silent decision from `c_i`" starting from arbitrary *reachable* intermediate
   configurations `c'` after a partial round-1 omission. If pseudo-consensus requires termination
   only on globally failure-free and globally 1-silent executions starting from `c₁`
   (`IsLiteralPseudoConsensus`), then for every `P` with two distinct processes `p₀ ≠ p₁`, the
   2-round fail-to-send protocol `twoRoundLiteralAlg p₀ p₁` satisfies `IsLiteralPseudoConsensus`
   (`twoRoundLiteral_isLiteralPseudoConsensus`), yet EVERY execution has a deciding process by
   round 2 (`twoRoundLiteral_every_exec_decides`) and Lemma 5 fails at `c₁`
   (`twoRoundLiteral_l3_false`). Requiring failure-free and `1`-silent termination from every
   reachable configuration (`IsEventualPseudoConsensus`) is the sharp repair: every consensus
   algorithm still satisfies it (`IsEventualPseudoConsensus.of_consensus`), it remains solvable for
   `n ≥ 3` by the phase-king variant cited at `main.tex:388` (`phaseKingAlg`,
   `phaseKing_isEventualPseudoConsensus`), and Lemmas 3, 4, 5, and Theorem 1 all hold
   unconditionally for `2 ≤ Fintype.card P` (`Impossibility.lean`). Two minor typographical slips
   in the proof of Lemma 4 were also smoothed out in `exists_pDependent_init`: `main.tex:430` writes
   `j ≥ i` (which makes `c₀` and `c₁` identical for 1-indexed `j ∈ 1..n`; the intended condition
   matching the commented example on line 431 is `j > i`), and `main.tex:433` writes `c₁` for the
   all-`1` endpoint `c_n`.
