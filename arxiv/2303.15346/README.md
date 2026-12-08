# Optimal Message-Passing with Noisy Beeps (`arXiv:2303.15346`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Peter Davies, *"Optimal Message-Passing with Noisy Beeps"* (`arXiv:2303.15346v1`). Every compiled definition, algorithm, lemma, theorem, and corollary in `main.tex` is formalized in `namespace Papers.arxiv_2303_15346` and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero megatheorems and zero `sorry` (with one minor typographical slip at `main.tex:517` formally documented, refuted, and repaired in [Formalization Notes](#formalization-notes)).

## Source & Attribution

- **Title**: *Optimal Message-Passing with Noisy Beeps*
- **Author(s)**: Peter Davies
- **Copyright**: Copyright © 2023 Peter Davies (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.15346v1 (`arXiv:2303.15346v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All public declarations live in `namespace Papers.arxiv_2303_15346` under `Papers/arxiv_2303_15346/`:

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv-2303.15346/Models.lean` | Synchronous distributed protocol models (`BeepingProtocol`, `BroadcastCongestProtocol`, `CongestProtocol`), noisy/noiseless channel execution (`runNoisyBeeping`, `runNoiselessBeeping`, `runBroadcastCongest`, `runCongest`), and the general bipartite transcript lower-bound engine (`exists_hard_instance_prob_le_two_pow_div`). |
| `Papers/arxiv-2303.15346/Codes.lean` | Superimposed codes (`IsSuperimposedCode`), `d`-intersection (`dIntersects`), beep codes (`IsBeepCode`, Theorem `thm:beepcode`: `exists_beepCode`), constant-relative-distance codes (`IsDistanceCode`, Lemma `lem:distcode`: `exists_distanceCode`), and combined codewords (`combinedCode`, `extractAtOnes`). |
| `Papers/arxiv-2303.15346/Phase1Decoding.lean` | Phase 1 random-codeword transmission and noisy decoding analysis: Lemma `lem:notintersect` (`lem_notintersect`) and Lemma `lem:Rdecode` (`lem_Rdecode`). |
| `Papers/arxiv-2303.15346/Phase2Decoding.lean` | Phase 2 combined-codeword message transmission and noisy nearest-codeword decoding analysis: Lemma `lem:decode` (`lem_decode`). |
| `Papers/arxiv-2303.15346/Simulation.lean` | Algorithm `alg:beepsim` (`beepSimProtocol`) and Theorem `thm:main` (`thm_main`): $O(\Delta \log n)$-overhead simulation of `Broadcast CONGEST` in the noisy beeping model for every noise rate $\varepsilon < 1/2$, plus non-degenerate witness `exists_nondegenerate_simulation`. |
| `Papers/arxiv-2303.15346/CongestSimulation.lean` | Deterministic $O(\Delta)$-round simulation of `CONGEST` by `Broadcast CONGEST` (`congestToBroadcastCongest`, `execBroadcastCongest_congestToBroadcastCongest`) and the resulting $O(\Delta^2 \log n)$-overhead noisy-beeping simulation of `CONGEST` (`cor_congest_sim`, `main.tex:469`). |
| `Papers/arxiv-2303.15346/LowerBounds.lean` | Hard graph $K_{\Delta,\Delta} \sqcup \overline{K}_{n-2\Delta}$ (`completeBipartiteWithIsolated`), $B$-Bit Local Broadcast (`IsLocalBroadcastSolution`), beeping lower bound (`lem_localBroadcast_beeping_lower`, `main.tex:492`), deterministic `CONGEST` / `Broadcast CONGEST` upper bounds (`lem_localBroadcast_congest_upper`, `lem_localBroadcast_bcongest_upper`, `main.tex:508`), repaired overhead Corollary (`cor_simulation_overhead_lower`, `main.tex:516`), formal refutation `cor_bcongest_not_omega_delta_sq_log_n` of the `main.tex:517` typo, and witness `exists_nondegenerate_localBroadcast`. |
| `Papers/arxiv-2303.15346/MaximalMatchingDefs.lean` | Maximal matching specification (`IsMaximalMatchingOutput`) bridged to `SimpleGraph.Subgraph.IsMatching` (`IsMaximalMatchingOutput.isMatching_subgraph`), edge adjacency and inclusive edge degree (`edgeAdj`, `edgeDeg`), local-minimum predicate (`IsLocalMin`), and Algorithm `alg:bcongestMM` (`bcongestMMProtocol`, `MMIterInv`). |
| `Papers/arxiv-2303.15346/MaximalMatchingAlgo.lean` | Deterministic invariant induction (`bcongestMM_iter_step`, `bcongestMM_iter_inv`), Lemma `lem:maxmatch` (`lem_maxmatch`, `main.tex:584`), and prefix-congruence (`bcongestMM_iter_congr`). |
| `Papers/arxiv-2303.15346/MaximalMatching.lean` | Expected edge-removal lemma (`lem_expected_edges_removed_of_localMin`, `lem_expected_edges_removed`, `main.tex:607`), Lemma `lem:bcongestmatching` (`lem_bcongestmatching`, `main.tex:619`), $O(\Delta \log^2 n)$-round noisy-beeping maximal matching (`thm_noisy_beeping_maximal_matching`, `main.tex:628`), Theorem `thm:matchinglower` (`thm_matchinglower_prob`, `thm_matchinglower`, `thm_matchinglower_noiseless`, `main.tex:638`), and witness `exists_nondegenerate_maximalMatching`. |

## Statement Correspondence

All compiled mathematical statements in `main.tex` are accounted for below. (The two `\hide{...}` blocks at `main.tex:152-187` and `main.tex:477-482` are uncompiled in the source TeX.)

| Source Location (`main.tex`) | Paper Statement | Lean Declaration(s) | Module |
| :--- | :--- | :--- | :--- |
| `main.tex:55-82` | Noisy/noiseless beeping, `Broadcast CONGEST`, and `CONGEST` models | `BeepingProtocol`, `runNoisyBeeping`, `runNoiselessBeeping`, `BroadcastCongestProtocol`, `runBroadcastCongest`, `CongestProtocol`, `runCongest` | `Models.lean` |
| `main.tex:104` | Definition (Superimposed Codes) | `IsSuperimposedCode` | `Codes.lean` |
| `main.tex:125` | Definition ($d$-intersection) | `dIntersects` | `Codes.lean` |
| `main.tex:134` | Definition (Beep Codes) | `badBeepSubsets`, `IsBeepCode` | `Codes.lean` |
| `main.tex:148` | Theorem `thm:beepcode` (Existence of Beep Codes) | `exists_beepCode` | `Codes.lean` |
| `main.tex:214` | Definition (Distance Codes) | `IsDistanceCode` | `Codes.lean` |
| `main.tex:218` | Lemma `lem:distcode` (Existence of Distance Codes) | `exists_distanceCode` | `Codes.lean` |
| `main.tex:256` | Notation (Combined codeword $C_D(r, m)$) | `combinedCode`, `extractAtOnes` | `Codes.lean` |
| `main.tex:277` | Algorithm `alg:beepsim` (Noisy-Beeping Simulation) | `beepSimProtocol`, `BeepSimState`, `beepSimAction`, `beepSimTransition` | `Simulation.lean` |
| `main.tex:298` | Lemma `lem:notintersect` | `lem_notintersect` | `Phase1Decoding.lean` |
| `main.tex:317` | Lemma `lem:Rdecode` | `lem_Rdecode` | `Phase1Decoding.lean` |
| `main.tex:378` | Lemma `lem:decode` | `lem_decode` | `Phase2Decoding.lean` |
| `main.tex:459` | Theorem `thm:main` (Simulating `Broadcast CONGEST` in Noisy Beeps) | `thm_main`, `exists_nondegenerate_simulation` | `Simulation.lean` |
| `main.tex:469` | Corollary (Simulating `CONGEST` in Noisy Beeps) | `congestToBroadcastCongest`, `execBroadcastCongest_congestToBroadcastCongest`, `cor_congest_sim` | `CongestSimulation.lean` |
| `main.tex:488` | Definition ($B$-Bit Local Broadcast) | `LocalBroadcastInput`, `LocalBroadcastOutput`, `localBroadcastInput`, `localBroadcastExpected`, `IsLocalBroadcastSolution` | `LowerBounds.lean` |
| `main.tex:492` | Lemma ($B$-Bit Local Broadcast Beeping Lower Bound) | `lem_localBroadcast_beeping_lower_prob`, `lem_localBroadcast_beeping_lower`, `lem_localBroadcast_noiseless_beeping_lower` | `LowerBounds.lean` |
| `main.tex:508` | Lemma ($B$-Bit Local Broadcast `CONGEST` / `Broadcast CONGEST` Upper Bounds) | `lem_localBroadcast_congest_upper`, `lem_localBroadcast_bcongest_upper` | `LowerBounds.lean` |
| `main.tex:516` | Corollary (Simulation Overhead Lower Bounds) | `cor_simulation_overhead_lower`, `cor_bcongest_not_omega_delta_sq_log_n`, `exists_nondegenerate_localBroadcast` | `LowerBounds.lean` |
| `main.tex:523-547` | Maximal Matching Problem & Luby Local-Minimum Predicate (`alg:LubyMM`) | `IsMaximalMatchingOutput`, `matchingSubgraph`, `IsMaximalMatchingOutput.isMatching_subgraph`, `IsLocalMin` | `MaximalMatchingDefs.lean` |
| `main.tex:552` | Algorithm `alg:bcongestMM` (`Broadcast CONGEST` Maximal Matching) | `bcongestMMProtocol`, `bcongestMMRounds`, `mmNumIters`, `MMState`, `MMIterInv` | `MaximalMatchingDefs.lean` |
| `main.tex:584` | Lemma `lem:maxmatch` (Correctness upon Termination) | `lem_maxmatch`, `bcongestMM_iter_step`, `bcongestMM_iter_inv` | `MaximalMatchingAlgo.lean` |
| `main.tex:603` | Notation ($e \sim e'$ and $d(e)$) | `edgeAdj`, `edgeDeg` | `MaximalMatchingDefs.lean` |
| `main.tex:607` | Lemma (Expected Number of Edges Removed $\ge m/2$) | `lem_expected_edges_removed_of_localMin`, `lem_expected_edges_removed` | `MaximalMatching.lean` |
| `main.tex:619` | Lemma `lem:bcongestmatching` ($O(\log n)$-Round `Broadcast CONGEST` Maximal Matching) | `lem_bcongestmatching` | `MaximalMatching.lean` |
| `main.tex:628` | Theorem ($O(\Delta \log^2 n)$-Round Noisy-Beeping Maximal Matching) | `thm_noisy_beeping_maximal_matching`, `exists_nondegenerate_maximalMatching` | `MaximalMatching.lean` |
| `main.tex:638` | Theorem `thm:matchinglower` ($\Omega(\Delta \log n)$ Beeping Lower Bound for Maximal Matching) | `thm_matchinglower_prob`, `thm_matchinglower`, `thm_matchinglower_noiseless` | `MaximalMatching.lean` |

## Formalization Notes

- **Typographical slip in Corollary (`main.tex:516–517`, `arXiv:2303.15346`)**: The second sentence of the Corollary at `main.tex:517` reads *"Simulating `\bcongest` in the beeping model requires $\Omega(\Delta^2 \log n)$ overhead"*, where `\congest` is clearly intended (as confirmed by the preceding lemmas at `main.tex:508–514`, the first sentence of the same Corollary at `main.tex:517` giving $\Omega(\Delta \log n)$ overhead for `Broadcast CONGEST`, and Theorem `thm:main` at `main.tex:459` giving an $O(\Delta \log n)$-overhead simulation of `Broadcast CONGEST`).
  - **Disproof of the literal misprinted sentence**: `Papers.arxiv_2303_15346.cor_bcongest_not_omega_delta_sq_log_n` (in `Papers/arxiv-2303.15346/LowerBounds.lean`, proved under standard Lean axioms directly from `Papers.arxiv_2303_15346.thm_main`) shows that for any constant $c > 0$ and noise rate $\varepsilon < 1/2$, there exist arbitrarily large $n, \Delta$ for which every $T$-round `Broadcast CONGEST` protocol admits a noisy-beeping simulation in strictly fewer than $c \cdot \Delta^2 \cdot \lceil\log_2 n\rceil \cdot T$ rounds.
  - **Repaired statement**: `Papers.arxiv_2303_15346.cor_simulation_overhead_lower` proves both intended bounds cleanly: $\Omega(\Delta \log n)$ round overhead for simulating `Broadcast CONGEST` and $\Omega(\Delta^2 \log n)$ round overhead for simulating `CONGEST`, with non-degenerate witness `Papers.arxiv_2303_15346.exists_nondegenerate_localBroadcast`.

## Upstream Libraries Used

- **`Mathlib`**: `SimpleGraph` (degrees, edge finsets, degree-sum formula, subgraphs and `SimpleGraph.Subgraph.IsMatching`), `PMF`, `Finset`, `Sym2`, `Nat.clog`/`Nat.log`, `Real.exp`/`Real.log`.
- **`CslibFrontier`**: `CslibFrontier.Foundations.Data.BitString.Basic` (`BitString`, `weight`, `hammingDist`, `isNearestDecoder`), `CslibFrontier.Probability.PMF` & `PMF.Event` & `PMF.Union` (`uniformOfFintype`, `toOuterMeasure_toReal_*`), `CslibFrontier.Probability.Binomial` & `Chernoff` (Chernoff bounds for noisy channels and code constructions), and `CslibFrontier.Probability.UniformOrder` (`card_filter_least_mul_card` for Luby's local-minimum counting).
