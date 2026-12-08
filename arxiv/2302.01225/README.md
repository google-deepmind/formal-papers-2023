# Asymmetric Cryptosystem Using Careful Synchronization (`arXiv:2302.01225`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Jakub Ruszil, *Asymmetric Cryptosystem Using Careful
Synchronization* (`arXiv:2302.01225`).

## Source & Attribution

- **Title**: *Asymmetric Cryptosystem Using Careful Synchronization*
- **Author(s)**: Jakub Ruszil
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2302.01225 (`arXiv:2302.01225v1`)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2302_01225/` | Root re-export module (`Papers.arxiv_2302_01225`). |
| `Papers/arxiv_2302_01225/Defs.lean` | PFAs, careful synchronization, power automaton, Fact 1, `a`-clusters (center, depth, branches, destination), Figure 1 verification, automaton sums. |
| `Papers/arxiv_2302_01225/PSPACEMembership.lean` | Binary PFA encoding and `PSPACE` membership (`binaryCarefulSync_mem_PSPACE`) via Savitch's theorem. |
| `Papers/arxiv_2302_01225/PSPACEHardness.lean` | Two-stage reduction `SelfClosingDoor → multi-letter PFA → BinaryPFA` (`reduceSCD_correct`). |
| `Papers/arxiv_2302_01225/PSPACE.lean` | Polynomial-time computability of `reduceSCD` and unconditional `PSPACE`-completeness (`vorel_pspaceComplete`). |
| `Papers/arxiv_2302_01225/BasicCrypto.lean` | Plaintext path automaton, Basic Encryption (Steps 1–4), Fact 2, Fact 3 (counterexamples and sharp repair), Lemma 1, Basic Decryption correctness, and non-vacuity witness. |
| `Papers/arxiv_2302_01225/BasicDecryptionAlg.lean` | Executable `Cslib.WordRAM` formalization of Lemma 2 (`lemma2_basic_partition_wordRAM`) in `O(|P| · |w|)` time and `O(|P| · |w|)` space, plus concrete non-vacuity witness. |
| `Papers/arxiv_2302_01225/Extensions.lean` | Lemma 3 and Lemma 4 literal counterexamples and sharp repairs, Extended Encryption partition, Lemma 5, algebraic Extended Decryption correctness, and non-vacuity witness. |
| `Papers/arxiv_2302_01225/ExtendedDecryptionAlg.lean` | Multi-tape Turing machine polynomial-time formalization (`Turing.MultiTapeTM.ComputableInPolyTime`) of Lemma 6 (`lemma6_extended_partition`). |

## Statement Mapping

All declarations live in `namespace Papers.arxiv_2302_01225`.

| Paper Item (`main.tex`) | Lean Declaration(s) | Status |
| --- | --- | --- |
| Preliminaries: PFA, careful sync, power automaton (§2, L60–66) | `PFA`, `PFA.IsCarefullySyncWordTo`, `PFA.IsCarefullySynchronizing`, `PFA.powerAutomaton` | Formalized |
| `a`-cluster, center, depth, branch, destination, Figure 1 (§2, L67–133) | `IsACluster`, `clusterCenter`, `clusterDepth`, `clusterDest`, `clusterBranch`, `fig1_isACluster`, `fig1_center`, `fig1_depth`, `fig1_branch_3`, `fig1_branch_4` | Formalized |
| Automaton sum (§2, L134–137) | `PFA.sum`, `PFA.sumSameAlpha`, `PFA.sigmaUnion` | Formalized |
| Fact 1 (`fact:1`, L138–141) | `fact1_word_iff`, `fact1_iff`, `fact1_shortest` | Proved |
| Vorel's Theorem (2016) (§2, L146–148) | `binaryCarefulSync_mem_PSPACE`, `binaryCarefulSync_pspaceHard`, `vorel_pspaceComplete` | Proved unconditionally |
| Basic Encryption Steps 1–4 (§3, L154–162) | `plaintextPath`, `plaintextPath_injective`, `BasicCiphertext`, `BasicCiphertext.automaton` | Formalized |
| Fact 2 (`fact:2`, L163–166) | `BasicCiphertext.fact2_sigma_isTotal`, `BasicCiphertext.sigmaDFA` | Proved |
| Fact 3 (unlabeled Fact, L168–170) | `fact3_counterexample_path_length_two`, `fact3_counterexample_empty`, `fact3_repaired_le_one`, `fact3_repaired_eq_one` | Counterexample + sharp repair (see Formalization Notes) |
| Lemma 1 (`lemma:1`, L184–190) | `BasicCiphertext.lemma1_evalFrom`, `BasicCiphertext.lemma1_basic_sync_image`, `BasicCiphertext.lemma1_fiber_iff` | Proved |
| Lemma 2 (`lemma:2`, L192–198) | `BasicDecryptRAM.basicPartitionCode`, `BasicDecryptRAM.basicPartitionCode_exec`, `lemma2_basic_partition_wordRAM`, `lemma2_nonvacuity_witness` | Proved (`Cslib.WordRAM`, `O(|P|·|w|)` time & space) |
| Basic Decryption Steps 1–3 (§4, L200–206) | `BasicCiphertext.decryptedEdge`, `BasicCiphertext.basicDecrypt_recovers_plaintextPath`, `basicCrypto_nonvacuity_witness` | Proved |
| Lemma 3 (`lemma:add_state`, L215–221) | `lemma3_literal_counterexample`, `lemma3_add_state_repaired`, `lemma3_add_state_of_nontrivial` | Counterexample + sharp repair (see Formalization Notes) |
| Lemma 4 (`lemma:add_cycle`, L223–235) | `lemma4_literal_counterexample`, `lemma4_add_cycle_repaired`, `lemma4_add_cycle_of_aImage_nontrivial` | Counterexample + sharp repair (see Formalization Notes) |
| Extended Encryption & Partition `{Q_i'}` (§5.1, L239–246) | `ExtendedCiphertext`, `ExtendedCiphertext.blockSet`, `ExtendedCiphertext.mem_blockSet_iff`, `ExtendedCiphertext.extended_partition` | Proved |
| Lemma 5 (`lemma:extended_1`, L249–255) | `ExtendedCiphertext.lemma5_mtr`, `ExtendedCiphertext.lemma5_extended_sync_image` | Proved (under repaired Lemmas 3–4) |
| Lemma 6 (`lemma:extended_2`, L257–278) | `ExtendedDecryptInput`, `extendedPartitionRepsAlg_polyTime`, `extendedPartitionBlocksAlg_polyTime`, `lemma6_extended_partition_correct`, `lemma6_extended_partition` | Proved (`Turing.MultiTapeTM.ComputableInPolyTime`) |
| Extended Decryption (§5.2, L279–282) | `ExtendedCiphertext.decryptPartitionRep`, `ExtendedCiphertext.extended_decrypt_partition_correct`, `ExtendedCiphertext.extended_decrypt_recovers_plaintextPath`, `extensions_nonvacuity_witness` | Proved |
| Section 6 (`question` environments, L288–299) | Open design questions (no formal claims) | Noted |

## Formalization Notes

During formalization of `arXiv:2302.01225`, three minor omissions/slips in intermediate
statements were encountered; each has a clean, sharp repair that preserves all downstream
encryption and decryption results, and each is accompanied by a compiling Lean witness on the
standard Lean axioms:

1. **Unlabeled Fact on `{0, 1}`-path lengths (`main.tex:168-170`, `arXiv:2302.01225`)**:
   The text states that after removing `Σ`-transitions from a Basic Encryption ciphertext `B`,
   the longest directed path in the `{0, 1}`-subgraph has length `1`. Under the literal rules of
   Basic Encryption Steps 2 and 4 (`main.tex:157-160`), however, one may choose the target of the
   `i`-th plaintext edge in `Q_{i+1}` to coincide with the source of the `(i+1)`-th plaintext edge
   (or chain a Step-2 edge with a Step-4 intra-block edge), yielding a directed `{0, 1}`-path of
   length `2` (`Papers.arxiv_2302_01225.fact3_counterexample_path_length_two`); likewise, for
   empty plaintext `u = []` with no Step-4 edges, the longest path has length `0`
   (`Papers.arxiv_2302_01225.fact3_counterexample_empty`). Adding the natural endpoint
   disjointness condition `BitSourceTargetDisjoint` (no state has both an incoming and an outgoing
   `{0, 1}`-edge) restores the upper bound `≤ 1` (`Papers.arxiv_2302_01225.fact3_repaired_le_one`)
   and, together with `u ≠ []`, exact longest path length `1`
   (`Papers.arxiv_2302_01225.fact3_repaired_eq_one`). No subsequent lemma or decryption proof
   depends on this fact.

2. **Lemma 3 (`lemma:add_state`, `main.tex:215-221`, `arXiv:2302.01225`)**:
   The statement writes `∃ p ∈ Q` such that `q ∈ p.a⁻¹` (meaning `δ(q, a) = p`, which holds for
   every state `q` whenever `a` is total) rather than `q ∈ Q.a` (i.e., `∃ p ∈ Q, δ(p, a) = q`,
   equivalently `p ∈ q.a⁻¹`), and does not explicitly state that the synchronizing word `w` starts
   with `a`. Even when `a` is the *only* total letter of `A` and `w = ab` starts with `a`,
   choosing a state `q ∉ Q.a` breaks careful synchronization of `A'`:
   `Papers.arxiv_2302_01225.lemma3_literal_counterexample` verifies this on the 3-state PFA
   `samplePublicKey`. Replacing the condition by `∃ p, A.tr p .a = some q` together with `w = a :: w'`
   gives the exact repaired theorem `Papers.arxiv_2302_01225.lemma3_add_state_repaired` (and
   `Papers.arxiv_2302_01225.lemma3_add_state_of_nontrivial`, where `w = a :: w'` follows
   automatically from `Nontrivial Q` and `¬ A.IsTotalOnLetter .b`).

3. **Lemma 4 (`lemma:add_cycle`, `main.tex:223-235`, `arXiv:2302.01225`)**:
   The proof decomposes `w = a^{m₁} b w'` (`m₁ ≥ 1`), implicitly assuming that `w` contains at
   least one occurrence of `b` after an initial positive run of `a`'s. Under the literal standing
   assumption (`a` total), a carefully synchronizing word may consist solely of `a`'s (even when
   `b` is not total), in which case states in an added depth-1 `a`-cluster never exit the cluster:
   `Papers.arxiv_2302_01225.lemma4_literal_counterexample` constructs this witness on the 2-state
   PFA `twoStateAOnly` with `w = [a]`. Adding `w = a^{m₁} b w'` with `1 ≤ m₁` yields the sharp
   repaired theorem `Papers.arxiv_2302_01225.lemma4_add_cycle_repaired`, and
   `Papers.arxiv_2302_01225.lemma4_add_cycle_of_aImage_nontrivial` derives this decomposition
   automatically whenever `¬ A.IsTotalOnLetter .b` and `|Q.a^m| ≥ 2`.

4. **Constructive clarification for Lemma 6 (`lemma:extended_2`, `main.tex:257-278`)**:
   In the proof of Lemma 6, the text checks whether an `a`-cluster `S_j'` lies in `Q_i ∪ A_i` and
   checks `ρ(p, b) ∈ B_i` on the center of split clusters, though the decryptor initially knows
   only the `{a, b}`-DFA and `w = a^{m₁} b w'`. Our formalization proves
   (`ExtendedCiphertext.extended_decrypt_partition_correct` and `lemma6_extended_partition_correct`)
   that neither `Q_i ∪ A_i` nor `B_i` needs to be known in advance:
   - If `x ↦ x.w` is constant on `p`'s `a`-cluster, then `p.w = q_l^i` directly identifies `p ∈ Q_i'`
     both when `p ∈ Q_i ∪ A_i` and when `p` lies in an added cluster whose entire center maps into
     the same `B_i` (since `a^{m₁}` permutes the center).
   - Otherwise, `p`'s `a`-cluster must be a split added cluster of depth `≤ 1`; its center consists
     exactly of states with an incoming `a`-edge within the cluster, so `d(p) = p` (if in the
     center) or `p.a` (otherwise) is the branch destination, and `(d(p).b).w' = q_l^i` uniquely
     identifies `p ∈ Q_i'`.

## Upstream Libraries Reused

- `Cslib.Foundations.Semantics.FLTS.Basic` (`Cslib.FLTS`, `FLTS.mtr`, `FLTS.mtr_append_eq`)
- `CslibFrontier.Computability.Complexity.Classes.Space` (`PSPACE`, `PSPACEHard`, `PSPACEComplete`)
- `CslibFrontier.Computability.Complexity.Problems.SelfClosingDoor.{Basic,Encoding,PSPACE,Completeness}` (`Reachability_pspaceComplete`)
- `CslibFrontier.Computability.Machines.Turing.MultiTape.{PolyTime,Complexity.Space.Reachability,Complexity.PolyTime.*}` (`ComputableInPolyTime`, `Cslib.Reachability.exists_polyBounded_space_savitch`)
- `CslibFrontier.Computability.WordRAM.{ListArray,CountingLoop,MemoryView,SymbolicExec.Frame}` (`Code`, `ExecWithin`, `Block.HoldsList`, `Modifies`, `ExecWithin.loop_count`)
