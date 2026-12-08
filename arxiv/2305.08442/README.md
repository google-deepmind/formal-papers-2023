# Crowns in Pseudo-Random Graphs and Hamilton Cycles in Their Squares

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Michael Krivelevich**, *"Crowns in pseudo-random graphs and Hamilton cycles in their squares"*, `arXiv:2305.08442v1` (15 May 2023).

## Formalization Notes

The main theorems of Michael Krivelevich, *"Crowns in pseudo-random graphs and Hamilton cycles in their squares"* (`arXiv:2305.08442v1`, Theorem 2 and Theorem 3), as well as all numbered lemmas in Section 3, hold as stated. Two minor statement discrepancies — one in an intermediate bound inside Section 4 (Stage 2) and one in an informal remark in Section 5 — are noted below together with machine-checked counterexamples and amended statements.

### 1. Intermediate Stage 2 Expansion Size Threshold (`main.tex`, Section 4, Stage 2, line 261)

- **Source location**: `arXiv:2305.08442v1`, `main.tex`, Section 4, Stage 2, line 261:
  > *"Also, by Lemma 3.1, for sets $X \subset V_1$ of cardinalities $\delta n < |X| \le \frac{(1-\delta)n}{6}$, we have $|N(X,V_1)| \ge 5|X|$. Hence the graph $G[V_1]$ is a $\left(\frac{(1-\delta)n}{6}, 5\right)$-expander."*
- **Note**: Because $V_1 = V \setminus S_1$ satisfies $|V_1| \ge (1 - \delta_1) n = (1 - 48 \delta) n$ rather than $|V_1| = n$, Lemma 3.1 applied inside $V_1$ gives $|N(X, V_1)| > |V_1| - |X| - \delta n \ge (1 - 49 \delta) n - |X|$, which guarantees $|N(X, V_1)| \ge 5 |X|$ up to $|X| \le \frac{(1 - 49 \delta) n}{6}$ rather than $\frac{(1 - \delta) n}{6}$. When $|S_1| = \delta_1 n = 0.048 n$ and $|X| = \lfloor \frac{(1 - \delta) n}{6} \rfloor \approx 0.1665 n$, the complement $V_1 \setminus X$ has size $(1 - 0.048 - 0.1665) n = 0.7855 n < 5 |X| \approx 0.8325 n$, so no graph on $V_1$ can give $X$ at least $5 |X|$ external neighbors in $V_1$.
- **Lean counterexample**: `Papers.arxiv_2305_08442.exists_isNDLambdaGraph_not_isVertexExpanding_unadjusted_stage2` (`Papers/arxiv_2305_08442/ExpansionTools.lean`) proves that for every degree threshold $d_0 \in \mathbb{N}$, there exists an $(n, d, 1)$-graph $G$ with $d \ge d_0$ and $1 / d \le 0.001$, together with pairwise disjoint matchmaker subsets $S_1, S_2, S_3$ of cardinality $\delta_1 n$ each satisfying all Stage 1 degree conditions ($\ge \delta_1 d / 4$ neighbors per vertex in each $S_i$), for which $G[V \setminus S_1]$ is **not** $(\lfloor (1 - \delta) n / 6 \rfloor, 5)$-expanding.
- **Formalized statement**: Replacing $\frac{(1 - \delta) n}{6}$ with $\lfloor \frac{(1 - 49 \delta) n}{6} \rfloor$ (`Papers.arxiv_2305_08442.isVertexExpanding_stage2`, `Papers.arxiv_2305_08442.isGood_stage2InitialCopy`) leaves the downstream proof of Theorem 3 completely intact, since Stages 2 and 3 embed forests of size at most $76 \delta n = 0.076 n < \frac{1 - 49 \delta}{12} n \approx 0.07925 n$ (`Papers.arxiv_2305_08442.sStage2`).

### 2. Upper Bound $\varepsilon \le 1/2$ in the Concluding Remark (`main.tex`, Section 5, line 323)

- **Source location**: `arXiv:2305.08442v1`, `main.tex`, Section 5, line 323:
  > *"Essentially the same proof, mutatis mutandis, gives also that for any $\epsilon > 0$ there exists $C > 0$ such that an $(n, d, \lambda)$-graph $G$ with $d / \lambda \ge C$ contains a crown on $n$ vertices with $\lfloor \epsilon n \rfloor$ spikes."*
- **Note**: By definition of a crown with $k$ spikes, each of the $k$ matching edges shares one endpoint with the cycle $C$ and has its other endpoint outside $C$, and all $k$ spikes are vertex-disjoint. Therefore any crown on $m$ vertices has at least $2 k$ vertices (`Papers.arxiv_2305_08442.HasCrownWithSpikes.spikes_le_div_two`), forcing $k \le \lfloor n / 2 \rfloor$. Whenever $\varepsilon > 1/2$, we have $\lfloor \varepsilon n \rfloor > \lfloor n / 2 \rfloor$ for all sufficiently large $n$, so no graph on $n$ vertices can contain a crown on $n$ vertices with $\lfloor \varepsilon n \rfloor$ spikes.
- **Lean counterexample**: `Papers.arxiv_2305_08442.exists_noncomplete_isNDLambdaGraph_not_hasCrownWithSpikes_of_half_lt` (`Papers/arxiv_2305_08442/CrownProof.lean`) proves that for every $\varepsilon > 1/2$ and every $C \in \mathbb{R}$, there exists a non-complete $(n, d, \lambda)$-graph $G$ (`G ≠ ⊤`, realized by balanced cocktail-party / complete equipartite graphs $K_{r(2)}$) with $d / \lambda \ge C$ that contains no crown on $n$ vertices with $\lfloor \varepsilon n \rfloor$ spikes.
- **Formalized statement**: Under the natural condition $0 < \varepsilon \le 1/2$, `Papers.arxiv_2305_08442.exists_spectralRatio_hasCrownWithSpikes_floor_mul` (`Papers/arxiv_2305_08442/CrownProof.lean`) proves the full remark for every $(n, d, \lambda)$-graph with $d / \lambda \ge C$.

## Source & Attribution

- **Title**: Crowns in pseudo-random graphs and Hamilton cycles in their squares
- **Author**: Michael Krivelevich (School of Mathematical Sciences, Tel Aviv University)
- **Copyright**: Copyright © 2023 Michael Krivelevich (retained under the source paper license)
- **Source**: https://arxiv.org/abs/2305.08442 (`arXiv:2305.08442v1`, posted 15 May 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — canonical summary https://creativecommons.org/licenses/by/4.0/, full legal code https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The original paper is licensed without warranties of any kind, as set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2305_08442/`, `Papers/arxiv_2305_08442/`, and `README.md` constitute an AI-generated formalization adapted from `arXiv:2305.08442v1`, translating its definitions, lemmas, theorems, and proofs into machine-checked Lean 4. No endorsement by or affiliation with the original author or copyright holder is implied.

## Mathematical Scope

Every definition, lemma, cited external theorem, and main theorem in `arXiv:2305.08442v1` is formalized in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axiom or `megatheorem` assumptions:

1. **Theorem 3** — If $G$ is an $(n, d, \lambda)$-graph with $\lambda / d \le 0.001$ and $d$ sufficiently large (`Papers.arxiv_2305_08442.crownDegreeThreshold ≤ d`, as well as the existential `∃ d₀ : ℕ` form), then $G$ contains a spanning crown on $n$ vertices with $\lfloor n / 2 \rfloor$ spikes (`Papers.arxiv_2305_08442.hasCrownWithSpikes_half`, `Papers.arxiv_2305_08442.exists_degree_threshold_hasCrownWithSpikes_half`).
2. **Theorem 2** — Under the same hypotheses, the graph square $G^2$ (`G.graphPower 2`) is Hamiltonian (`Papers.arxiv_2305_08442.isHamiltonian_graphPower_two`, `Papers.arxiv_2305_08442.exists_degree_threshold_isHamiltonian_graphPower_two`).
3. **Cited Tools Proved in Full** — The strict and non-strict Alon–Chung Expander Mixing Lemmas (Equation (2)), the multiplicative-Chernoff + symmetric Lovász Local Lemma degree-splitting theorem (Lemma 3.4), the Friedman–Pippenger tree/forest extension theorem (Theorem 3.5) and leaf-deletion rollback lemma (Lemma 3.6), and the Balogh–Csaba–Pei–Samotij / Haxell nearly-spanning bounded-degree tree embedding theorem (Theorem 3.7) are all proved from first principles under standard Lean axioms.
4. **Conjectures & Concluding Remarks** — Conjecture 1 of Krivelevich–Sudakov (2003) and the Section 5 bounded-degree spanning tree square-embedding question are formalized as canonical `Prop` definitions (`SimpleGraph.KrivelevichSudakovConjecture`, `SimpleGraph.PseudorandomSquareSpanningTreeConjecture`), and the Section 5 remark on crowns with $\lfloor \varepsilon n \rfloor$ spikes is proved for all $0 < \varepsilon \le 1/2$ (`Papers.arxiv_2305_08442.exists_spectralRatio_hasCrownWithSpikes_floor_mul`) alongside its sharpness disproof for $\varepsilon > 1/2$.

## Section-to-Module Mapping

| Paper Section (`arXiv:2305.08442v1`) | Module | Key Declarations |
|:--- |:--- |:--- |
| §1 Introduction (Conjecture 1, Theorem 2, Theorem 3, crowns & $G^2$) | `PaperLib.Combinatorics.SpectralGraph.PseudorandomGraph`, `Papers.arxiv_2305_08442.Defs`, `Papers.arxiv_2305_08442.CrownProof` | `SimpleGraph.IsNDLambdaGraph`, `SimpleGraph.KrivelevichSudakovConjecture`, `Papers.arxiv_2305_08442.CrownWithSpikes`, `Papers.arxiv_2305_08442.HasCrownWithSpikes`, `Papers.arxiv_2305_08442.HasCrownWithSpikes.isHamiltonian_graphPower_two`, `Papers.arxiv_2305_08442.hasCrownWithSpikes_half`, `Papers.arxiv_2305_08442.isHamiltonian_graphPower_two` |
| §3 Definition 3.1 (expansion) & §3.4–3.5 (Definition 3.2, Theorem 3.5, Lemma 3.6, Theorem 3.7) | `PaperLib.Combinatorics.SimpleGraph.FriedmanPippenger` | `SimpleGraph.IsVertexExpanding`, `SimpleGraph.Copy.IsGood`, `SimpleGraph.IsSuccessiveLeafExtension.exists_isGood_copy`, `SimpleGraph.Copy.IsGood.comp_of_isSuccessiveLeafExtension`, `SimpleGraph.nonempty_copy_of_isTree_of_bcps_expansion` |
| §3.1 Expander Mixing (Equation (2), Lemma 3.1, Lemma 3.2) & §3.2 (Lemma 3.3) | `PaperLib.Combinatorics.SpectralGraph.PseudorandomGraph`, `Papers.arxiv_2305_08442.ExpansionTools` | `SimpleGraph.IsNDLambdaGraph.abs_card_interedges_sub_div_lt`, `Papers.arxiv_2305_08442.card_externalNeighborsIn_gt`, `Papers.arxiv_2305_08442.card_inclusiveNeighborsIn_ge`, `Papers.arxiv_2305_08442.exists_expanding_subset` |
| §3.3 Splitting Vertex Degrees (Lemma 3.4 & Remark) | `Papers.arxiv_2305_08442.Matchmaker` | `Papers.arxiv_2305_08442.matchmakerDegreeThreshold`, `Papers.arxiv_2305_08442.exists_three_matchmakers_of_isRegularOfDegree`, `Papers.arxiv_2305_08442.exists_degree_threshold_three_matchmakers_of_isRegularOfDegree` |
| §4 Proof of Theorem 3 (Stages 1–6: matchmakers, serpent rollback, double brooms $T_{\ell, t}$, ring merge, Hall spikes) | `Papers.arxiv_2305_08442.DoubleBroom`, `Papers.arxiv_2305_08442.ExpansionTools`, `Papers.arxiv_2305_08442.CrownProof` | `Papers.arxiv_2305_08442.growBinaryTrees`, `Papers.arxiv_2305_08442.doubleBroomGraph`, `Papers.arxiv_2305_08442.exists_stage2_serpent`, `Papers.arxiv_2305_08442.exists_stage3_doubleBroom`, `Papers.arxiv_2305_08442.hasCrownWithSpikes_of_spectralRatio` |
| §5 Concluding Remarks | `PaperLib.Combinatorics.SpectralGraph.PseudorandomGraph`, `Papers.arxiv_2305_08442.CrownProof` | `Papers.arxiv_2305_08442.exists_spectralRatio_hasCrownWithSpikes_floor_mul`, `Papers.arxiv_2305_08442.exists_noncomplete_isNDLambdaGraph_not_hasCrownWithSpikes_of_half_lt`, `SimpleGraph.PseudorandomSquareSpanningTreeConjecture` |

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** None (Conjecture 1 and the Section 5 bounded-degree spanning tree square-embedding question are formalized as standalone `Prop` definitions `SimpleGraph.KrivelevichSudakovConjecture` and `SimpleGraph.PseudorandomSquareSpanningTreeConjecture`).

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2305_08442
```
