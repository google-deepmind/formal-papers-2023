# `arxiv-2304.03555`: A Switching Method for Constructing Cospectral Gain Graphs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization under standard Lean axioms of
Aida Abiad, Francesco Belardo, and Antonina P. Khramova, *"A switching method for constructing
cospectral gain graphs"* (`arXiv:2304.03555v1`, DOI `10.1016/j.disc.2023.113838`,
`main.tex`).

## Formalization Notes

Source archived at `main.tex` (Aida Abiad, Francesco Belardo,
Antonina P. Khramova, *"A switching method for constructing cospectral gain graphs"*,
`arXiv:2304.03555v1`, DOI `10.1016/j.disc.2023.113838`).

### 1. Substantive Statement Discrepancies

### Example 3 (lines 170–193) and Example 7 (lines 296–298): `G`-WQH, `G`-Cospectrality, and Disconnectedness Claims

1. **Source location**:
   - `main.tex`, lines 170–193 (Example 3, `arXiv:2304.03555v1`).
   - `main.tex`, lines 296–298 (Example 7, immediately following Theorem 6, `arXiv:2304.03555v1`).

2. **Counterexample and mathematical explanation**:
   - Let $(\Gamma, \psi)$ be the $13$-vertex $\mathbb{T}_4$-gain graph specified in Example 3
     (`C_0 = \{v_0\}`, `C_1 = \{v_1, v_2, v_3\}`, `C_2 = \{v_4, v_5, v_6\}`,
     `C_3 = \{v_7, v_8, v_9\}`, `C_4 = \{v_{10}, v_{11}, v_{12}\}`), where `C_2` and `C_4` carry
     directed $3$-cycles of gain $i \in \mathbb{T}_4$ (reverse arcs carrying $-i = i^{-1}$) and
     `C_1`, `C_3` have no internal edges.
   - Example 3 (line 192) states that *"for any $i, j \in \{1, 2, 3, 4\}$ and any vertex
     $w_i \in C_i$ we have $\Psi_j(w_i) = 0$"*, and concludes that $\alpha$ is a $G$-WQH
     partition. This evaluates the neighborhood sums under the $1$-dimensional identical
     representation $\pi_{\mathrm{id}} : \mathbb{T}_4 \to U_1(\mathbb{C})$ rather than in the
     complex group algebra $\mathbb{C}[\mathbb{T}_4]$. In $\mathbb{C}[\mathbb{T}_4]$, $i$ and
     $i^{-1} = -i$ are distinct group basis elements, so
     $\Psi_2(v_4) = 1 \cdot i + 1 \cdot i^{-1} \neq 0 = \Psi_1(v_1)$, and Conditions 2 and 3 of
     Definition 2 do not hold.
   - Example 7 (line 297) further states that $(\Gamma^\alpha, \psi^\alpha)$ is $G$-cospectral
     to $(\Gamma, \psi)$ and non-switching-isomorphic because $(\Gamma^\alpha, \psi^\alpha)$
     *"is disconnected unlike $(\Gamma, \alpha)$"* (a typographical slip for $(\Gamma, \psi)$).
     Both assertions fail for this example:
     - Both $\Gamma$ and $\Gamma^\alpha$ are disconnected, because $v_8$ and $v_9$ are already
       isolated in $\Gamma$.
     - Switching moves $v_0$'s neighborhood $\{v_1, v_2, v_3\}$ to $\{v_4, v_5, v_6\}$, forming a
       $K_4$ on $\{v_0, v_4, v_5, v_6\}$ and changing the number of closed walks of length $3$ in
       the underlying simple graph from $12$ to $30$. Thus the underlying graphs $\Gamma$ and
       $\Gamma^\alpha$ are not cospectral, and $(\Gamma, \psi)$ and $(\Gamma^\alpha, \psi^\alpha)$
       are neither $\pi_0$-cospectral, $G$-cospectral, nor switching isomorphic.

3. **Compiling Lean counterexamples** (`Papers/arxiv_2304_03555/ExampleGWQH.lean`):
   - `Papers.arxiv_2304_03555.exGWQHGraph` models the exact $13$-vertex `rootsOfUnity 4 ℂ`-gain
     graph from Example 3, verified entrywise in `ℂ[rootsOfUnity 4 ℂ]` by
     `Papers.arxiv_2304_03555.exGWQHGraph_adjMatrix_spec`.
   - `Papers.arxiv_2304_03555.exGWQH_isVertexPartition` and
     `Papers.arxiv_2304_03555.exGWQH_cond4` establish that the partition still satisfies
     Condition 1 and Condition 4 of Definition 2.
   - `Papers.arxiv_2304_03555.exGWQH_not_isGWQHPartition`: proves
     `¬ IsGWQHPartition exGWQHGraph 2 exGWQHC₀ exGWQHC`.
   - `Papers.arxiv_2304_03555.exGWQH_not_areCospectral_graph`: proves
     `¬ exGWQHGraph.graph.AreCospectral (wqhSwitch exGWQHGraph 2 exGWQHC₀ exGWQHC).graph`
     (via `12 ≠ 30` closed $3$-walks).
   - `Papers.arxiv_2304_03555.exGWQH_not_areGCospectral`: proves
     `¬ exGWQHGraph.AreGCospectral (wqhSwitch exGWQHGraph 2 exGWQHC₀ exGWQHC)`.
   - `Papers.arxiv_2304_03555.exGWQH_not_areSwitchingIso`: proves
     `¬ exGWQHGraph.AreSwitchingIso (wqhSwitch exGWQHGraph 2 exGWQHC₀ exGWQHC)`.
   - `Papers.arxiv_2304_03555.exGWQH_not_connected` and
     `Papers.arxiv_2304_03555.exGWQH_switch_not_connected`: prove that both `exGWQHGraph.graph`
     and `(wqhSwitch exGWQHGraph 2 exGWQHC₀ exGWQHC).graph` are disconnected (vertex `v₈` is
     isolated in both).

4. **Amended statements** (`Papers/arxiv_2304_03555/ExampleGWQH.lean`):
   - **Minimal repair on Example 3 / Example 7 itself**: replacing `IsGWQHPartition` by
     `IsPiWQHPartition` with respect to the identical unitary representation
     $\pi_{\mathrm{id}} =$ `Matrix.rootsOfUnityUnitary 4` makes all WQH conditions hold
     (`Papers.arxiv_2304_03555.exGWQH_isPiWQHPartition`,
     `Papers.arxiv_2304_03555.exGWQH_isNontrivialPiWQHPartition`), and Theorem 11 yields a genuine
     non-switching-isomorphic $\pi_{\mathrm{id}}$-cospectral pair:
     `Papers.arxiv_2304_03555.exGWQH_arePiCospectral` (paired with
     `exGWQH_not_areSwitchingIso`).
   - **Non-vacuous $G$-WQH witness**: to confirm that Theorem 6
     (`Papers.arxiv_2304_03555.areGCospectral_wqhSwitch_of_isGWQHPartition`) is satisfied on a
     nonabelian non-switching-isomorphic example, `ExampleGWQH.lean` constructs the $13$-vertex
     $S_3$-gain graph `Papers.arxiv_2304_03555.gwqhWitnessGraph`
     (`gwqhWitness_isGWQHPartition`, `gwqhWitness_areGCospectral`,
     `gwqhWitness_not_areSwitchingIso`, `gwqhWitness_isNontrivialGWQHPartition`).

### 2. Minor Editorial and Notation Slips

The following minor typographical slips in `main.tex`
(`arXiv:2304.03555v1`) do not affect the statements of Theorems 6 or 11:

- **Line 85**: $\psi(w, u) = \psi(u, v)^{-1}$ should read $\psi(w, u) = \psi(u, w)^{-1}$.
- **Line 204** (Definition 4): Writes *"for some $g_1, g_2 \in G$"*, whereas Definition 2
  (line 159) and Example 3 (line 192) allow $g_1, g_2 \in G \cup \{0\}$ (`none` representing $0$).
  `Papers.arxiv_2304_03555.wqhEdgeOpt` models $g_1, g_2 \in \mathrm{Option}\, G$ uniformly.
- **Line 297** (Example 7): Writes $(\Gamma, \alpha)$ instead of $(\Gamma, \psi)$.
- **Line 314** (Remark 8): Writes lowercase $\pi_0(\psi_i(v))$ instead of $\pi_0(\Psi_i(v))$.
- **Line 362** (Example 10): Swaps the `(a)` and `(b)` labels of Condition 4 in prose:
  $\Psi_1(v_1) = 4 \cdot 1_{S_4}, \Psi_2(v_1) = 4 \cdot 0$ satisfies `(b)`, while
  $\Psi_3(v_1) = \Psi_4(v_1) = 1_{S_4}$ satisfies `(a)`.
- **Lines 391–416** (proof of Theorem 11): Swaps block subscripts on $\Psi_i / \Psi_{i+1}$ and
  $\Psi_j^* / \Psi_{j+1}^*$ in the displayed $D_{12}$ and $D_{21}$ blocks.

## Source & Attribution

- **Title**: *A switching method for constructing cospectral gain graphs*
- **Author(s)**: Aida Abiad, Francesco Belardo, Antonina P. Khramova
- **Copyright**: Copyright © 2024 Aida Abiad, Francesco Belardo, Antonina P. Khramova (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.03555 (`arXiv:2304.03555v1`); DOI: https://doi.org/10.1016/j.disc.2023.113838; Discrete Mathematics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All numbered definitions, lemmas, theorems, remarks, and concrete switching examples stated in
`main.tex` (`arXiv:2304.03555v1`) are formalized. The brief bibliographic comparison remarks in
Example 7 (`main.tex` line 297) and Example 12 (`main.tex` line 738) refer to `[CDS2022]`'s external
$G$-GM and $\pi$-GM partition definitions, which are not stated in `arxiv-2304.03555` (in Example 7,
non-$G$-cospectrality already rules out any $G$-cospectrality-preserving switching, and in Example
12 both non-$G$-cospectrality and non-switching-isomorphism are proved).

## Module Overview

### Shared Gain-Graph Spectral Foundations (`PaperLib.Combinatorics.SpectralGraph`)

- [`PaperLib/Combinatorics/SpectralGraph/GainSwitching.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SpectralGraph/GainSwitching.lean):
  `SimpleGraph.GainGraph`, `switch`, `AreSwitchingIso`, `areSwitchingIso_iff_exists_perm_diag`,
  `walkGain`, `adjMatrix`, `isHermitian_adjMatrix`, `adjMatrix_pow_apply`, `AreGCospectral`,
  `areGCospectral_iff_walkGain`, `areGCospectral_of_conj` (`[CDS2022, Lemma 2.6]` / Lemma 1),
  `AreSwitchingIso.areGCospectral`, `Matrix.wqhBlock`, `Matrix.wqhBlock_mul_conj_eq`
  (Lemma 5).
- [`PaperLib/Combinatorics/SpectralGraph/GainRepresentation.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SpectralGraph/GainRepresentation.lean):
  `Matrix.trivialUnitary`, `Matrix.permUnitary`, `Circle.toUnitaryMatrix`,
  `Matrix.rootsOfUnityUnitary`, `MonoidAlgebra.repMatrix`, `GainGraph.repAdjMatrix`,
  `GainGraph.isHermitian_repAdjMatrix` (`[CDD2021, Prop 3.4]`), `GainGraph.ArePiCospectral`,
  `GainGraph.arePiCospectral_of_conj`, `GainGraph.arePiCospectral_trivialUnitary_iff`,
  `Matrix.IsHermitian.charpoly_eq_iff_trace_pow_eq`,
  `GainGraph.areGCospectral_iff_forall_unitary_fin` (`[CD2022, Theorem 4.14]`).

### Paper Modules (`namespace Papers.arxiv_2304_03555`)

- [`Papers/arxiv_2304_03555/`](Papers/arxiv_2304_03555/): root export module.
- [`WQHPartition.lean`](Papers/arxiv_2304_03555/WQHPartition.lean): `optionSingle`, `edgeOpt`, `neighborhoodGainSum`,
  `pairNeighborhoodGainSum`, `trivialUnitary_neighborhoodGainSum`, `wqhBlockPart`,
  `IsVertexPartition`, `IsWQHPartitionCond4`, `IsGWQHPartition`, `IsPiWQHPartition`, and
  `IsGWQHPartition.isPiWQHPartition`.
- [`WQHMatrix.lean`](Papers/arxiv_2304_03555/WQHMatrix.lean): `wqhCoeff`, `wqhMatrix` (`Q_α`), entrywise and algebraic
  properties, block-entry conjugation APIs, the 1-to-1 Lemma 5 recall `wqhBlock_mul_conj_eq`, and
  the involution identity `wqhMatrix_mul_self`.
- [`GCospectralSwitching.lean`](Papers/arxiv_2304_03555/GCospectralSwitching.lean): `wqhEdgeOpt`, `wqhSwitch`,
  `IsNontrivialGWQHPartition`, `IsNontrivialPiWQHPartition`, the 1-to-1 Lemma 1 recall
  `areGCospectral_of_conj_gainGraph`, `adjMatrix_wqhSwitch_of_isGWQHPartition`,
  `areGCospectral_wqhSwitch_of_isGWQHPartition`, `repAdjMatrix_wqhSwitch_of_isPiWQHPartition`,
  and `arePiCospectral_wqhSwitch_of_isPiWQHPartition`.
- [`ExampleGWQH.lean`](Papers/arxiv_2304_03555/ExampleGWQH.lean): $13$-vertex $\mathbb{T}_4$-gain graph `exGWQHGraph`
  (Example 3), entrywise verification, disproofs (`exGWQH_not_isGWQHPartition`,
  `exGWQH_not_areCospectral_graph`, `exGWQH_not_areGCospectral`, `exGWQH_not_areSwitchingIso`,
  `exGWQH_not_connected`, `exGWQH_switch_not_connected`), sharp $\pi_{\mathrm{id}}$-WQH repair
  (`exGWQH_isPiWQHPartition`, `exGWQH_arePiCospectral`, `exGWQH_isNontrivialPiWQHPartition`),
  and nonabelian $S_3$ non-vacuity witness (`gwqhWitnessGraph`, `gwqhWitness_isGWQHPartition`,
  `gwqhWitness_areGCospectral`, `gwqhWitness_not_areSwitchingIso`,
  `gwqhWitness_isNontrivialGWQHPartition`).
- [`ExamplePiWQH.lean`](Papers/arxiv_2304_03555/ExamplePiWQH.lean): $17$-vertex $S_4$-gain graph `exPiWQHGraph`
  (Example 10, Figure 1), `exPiWQH_isVertexPartition`,
  `exPiWQH_isPiWQHPartition`, `exPiWQH_not_isGWQHPartition`, `exPiWQH_arePiCospectral`
  (Example 12), `exPiWQH_not_areGCospectral`, `exPiWQH_not_areSwitchingIso`, and
  `exPiWQH_isNontrivialPiWQHPartition`.

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration(s) | Status |
|:--- |:--- |:--- |
| Preliminaries (`GainGraph`, switching, `G`-cospectrality, `[CD2022, Thm 4.14]`) | `SimpleGraph.GainGraph`, `switch`, `AreSwitchingIso`, `AreGCospectral`, `repAdjMatrix`, `ArePiCospectral`, `areGCospectral_iff_forall_unitary_fin` (`SpectralGraph/GainSwitching.lean`, `SpectralGraph/GainRepresentation.lean`) | Formalized |
| Lemma 1 (`[CDS2022, Lemma 2.6]`, lines 109–111) | `Papers.arxiv_2304_03555.areGCospectral_of_conj_gainGraph` (`GCospectralSwitching.lean`), recalling `SimpleGraph.GainGraph.areGCospectral_of_conj` (`SpectralGraph/GainSwitching.lean`) | Formalized (holds without scalar restriction on `R`) |
| Definition 2 (lines 150–162) | `Papers.arxiv_2304_03555.neighborhoodGainSum`, `IsWQHPartitionCond4`, `IsGWQHPartition` (`WQHPartition.lean`) | Formalized |
| Example 3 (lines 170–193) & Example 7 (lines 296–298) | `Papers.arxiv_2304_03555.exGWQHGraph`, `exGWQHGraph_adjMatrix_spec`, `exGWQH_not_isGWQHPartition`, `exGWQH_not_areCospectral_graph`, `exGWQH_not_areGCospectral`, `exGWQH_not_areSwitchingIso`, `exGWQH_not_connected`, `exGWQH_switch_not_connected`; repaired via `exGWQH_isPiWQHPartition`, `exGWQH_arePiCospectral`, `exGWQH_isNontrivialPiWQHPartition`; witness `gwqhWitnessGraph`, `gwqhWitness_isNontrivialGWQHPartition` (`ExampleGWQH.lean`) | Discrepancy analyzed & repaired (see [Formalization Notes](#formalization-notes)) |
| Definition 4 (lines 197–219) | `Papers.arxiv_2304_03555.wqhEdgeOpt`, `wqhSwitch`, `IsNontrivialGWQHPartition`, `IsNontrivialPiWQHPartition` (`GCospectralSwitching.lean`); `wqhMatrix`, `wqhMatrix_mul_self` (`WQHMatrix.lean`) | Formalized |
| Lemma 5 (lines 223–229) | `Papers.arxiv_2304_03555.wqhBlock_mul_conj_eq`, `wqhMatrix_mul_conj_apply_C_C` (`WQHMatrix.lean`), recalling `Matrix.wqhBlock_mul_conj_eq` (`SpectralGraph/GainSwitching.lean`) | Formalized |
| Theorem 6 (lines 248–251) | `Papers.arxiv_2304_03555.adjMatrix_wqhSwitch_of_isGWQHPartition`, `areGCospectral_wqhSwitch_of_isGWQHPartition` (`GCospectralSwitching.lean`) | Formalized |
| Remark 8 (lines 312–315) | `Papers.arxiv_2304_03555.trivialUnitary_neighborhoodGainSum` (`WQHPartition.lean`) | Formalized |
| Definition 9 (lines 319–331) | `Papers.arxiv_2304_03555.pairNeighborhoodGainSum`, `IsPiWQHPartition` (`WQHPartition.lean`) | Formalized |
| Example 10 (lines 336–363) | `Papers.arxiv_2304_03555.exPiWQHGraph`, `exPiWQHC₀`, `exPiWQHC`, `exPiWQH_isVertexPartition`, `exPiWQH_isPiWQHPartition`, `exPiWQH_not_isGWQHPartition` (`ExamplePiWQH.lean`) | Formalized |
| Theorem 11 (lines 367–370) | `Papers.arxiv_2304_03555.repAdjMatrix_wqhSwitch_of_isPiWQHPartition`, `arePiCospectral_wqhSwitch_of_isPiWQHPartition` (`GCospectralSwitching.lean`) | Formalized |
| Example 12 (lines 734–739, Figure 1) | `Papers.arxiv_2304_03555.exPiWQH_arePiCospectral`, `exPiWQH_not_areGCospectral`, `exPiWQH_not_areSwitchingIso`, `exPiWQH_isNontrivialPiWQHPartition` (`ExamplePiWQH.lean`) | Formalized |

## Formalization Context

- Both main switching theorems are witnessed on concrete non-switching-isomorphic gain graphs over
  nonabelian groups: `gwqhWitnessGraph` over $S_3$ for `IsNontrivialGWQHPartition` /
  `AreGCospectral`, and `exPiWQHGraph` over $S_4$ for `IsNontrivialPiWQHPartition` /
  `ArePiCospectral` (under `Matrix.permUnitary (Fin 4) ℂ`, where `IsGWQHPartition` and
  `AreGCospectral` do not hold).
- See [Formalization Notes](#formalization-notes) for details on the statement discrepancies in Example 3 and
  Example 7 and minor editorial typos in `main.tex`.
