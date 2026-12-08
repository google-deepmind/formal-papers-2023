# Cycles with many chords (`arXiv:2306.09157`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nemanja Draganić, Abhishek Methuku, David Munhá Correia, and Benny Sudakov,
*Cycles with many chords* (Random Structures & Algorithms, 2024; `arXiv:2306.09157`).

## Scope & Verification

Every compiled definition, observation, claim, lemma, corollary, and theorem in
`main.tex` — including the main result (Theorem 1.1: for sufficiently
large $n$, every $n$-vertex simple graph with at least $n \log^8 n$ edges contains a cycle $C$ with
at least $|C|$ chords) — is formalized and proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2306_09157`, with all cited
preliminary results (Bucić–Kwan–Pokrovskiy–Sudakov–Tran–Wagner's almost-regular subgraph lemma,
Jiang–Letzter–Methuku–Yepremyan's bipartite Markov mixing bound, and Lovász's Cheeger inequality)
proved directly in Lean rather than assumed.

Two minor boundary conditions — the non-degeneracy hypothesis $n \ge 3$ in Lemma 2.7
(`lem:markovchain`, excluding $K_2$ where $\lambda_2 = -1$) and the omitted walk-length lower bound
$t \ge 2 k'$ in Lemma 3.4 (`lem:randomwalkintersection`, for the odd sampling step $k' \in \{k, k+1\}$)
— are documented in [Formalization Notes](#formalization-notes) (with a formalized counterexample and
sharp repair for Lemma 3.4). Corollary 2.11 handles $n = 2$ separately, and all downstream
applications satisfy Lemma 3.4's repaired condition automatically, so Theorem 1.1 holds verbatim as
stated.

## Module Structure

| Module | Contents |
|---|---|
| `Papers/arxiv_2306_09157/` | Umbrella module re-exporting all submodules |
| `Papers/arxiv_2306_09157/Defs.lean` | Core graph, spectral, conductance, mixing-time, random-walk, star-forest, and cycle-chord definitions |
| `Papers/arxiv_2306_09157/AlmostRegularSubgraph.lean` | Lemma 2.3 (`lemma_almostregsubgraph`) |
| `Papers/arxiv_2306_09157/AlmostRegularExpander.lean` | Claim 2.5 (`claim_expcleaning`) and Lemma 2.4 (`lemma_findingalmostregexpander`) |
| `Papers/arxiv_2306_09157/RandomWalkMixing.lean` | Lemma 2.7 (`lemma_markovchain`), Theorem 2.9 (`thm_lovasz_cheeger`), Lemma 2.10 (`lemma_boundingconductance`), Corollary 2.11 (`cor_mixingtime`), Corollary 2.13 (`cor_mixing_time_for_sets`) |
| `Papers/arxiv_2306_09157/StarForests.lean` | Lemma 3.1 (`lemma_first_star_forest`) and Corollary 3.2 (`cor_star_forests`) |
| `Papers/arxiv_2306_09157/WalkIntersectionAndChords.lean` | Observation 3.3 (`obs_randomwalk_step_lower`), Lemma 3.4 counterexample (`lemma_randomwalkintersection_counterexample`) and sharp repair (`lemma_randomwalkintersection`), Lemma 3.5 (`lemma_many_edges`), Claim 3.6 (`claim_star_forest_leaves_hit`) |
| `Papers/arxiv_2306_09157/SelfAvoidingWalks.lean` | Theorem 3.7 (`thm_self_avoiding`), Claim 3.8 (`claim_bad_set`), Claim 3.9 (`claim_selfavoidingkwalk`), Lemma 3.10 (`lemma_good_set`) |
| `Papers/arxiv_2306_09157/MainTheorem.lean` | Section 3.5 and Theorem 1.1 (`thm_main`) |

## Paper-to-Lean Correspondence

| Paper item (`main.tex`) | Lean declaration (`Papers.arxiv_2306_09157.*`) |
|---|---|
| Theorem 1.1 (`thm:main`, L107–109) | `thm_main` |
| Definition 2.1 ($K$-almost-regular, L123–125) | `IsKAlmostRegular` |
| Definition 2.2 ($\lambda$-expander, L127–129) | `IsExpander` |
| Lemma 2.3 (`almostregsubgraph`, L133–134) | `lemma_almostregsubgraph` |
| Lemma 2.4 (`findingalmostregexpander`, L142–150) | `lemma_findingalmostregexpander` |
| Claim 2.5 (`claimexpcleaning`, L160–163) | `claim_expcleaning` |
| Definition 2.6 (`def19`, $N(G)$ and $\lambda_2$, L184–188) | `normAdjMatrix`, `eigenvalue2` |
| Lemma 2.7 (`lem:markovchain`, L191–200) | `lemma_markovchain` |
| Definition 2.8 (`def:conductance`, L205–214) | `stationaryWeight`, `stationarySetWeight`, `setConductance`, `conductance` |
| Theorem 2.9 (`Lovasz`, L216–219) | `thm_lovasz_cheeger` |
| Lemma 2.10 (`boundingconductance`, L221–224) | `lemma_boundingconductance` |
| Corollary 2.11 (`cor:mixingtime`, L243–251) | `cor_mixingtime` |
| Definition 2.12 (Mixing time, L254–262) | `HasMixingTime` |
| Corollary 2.13 (`cor:mixing time for sets`, L264–273) | `cor_mixing_time_for_sets` |
| Lemma 3.1 (`first_star_forest`, L293–296) | `lemma_first_star_forest` |
| Corollary 3.2 (`cor:star forests`, L304–306) | `cor_star_forests` |
| Observation 3.3 (Section 3.2, L324–331) | `obs_randomwalk_step_lower` |
| Lemma 3.4 (`lem:randomwalkintersection`, L334–337) | `lemma_randomwalkintersection` (sharp repair; counterexample `lemma_randomwalkintersection_counterexample`) |
| Lemma 3.5 (`lem:many edges`, L365–368) | `lemma_many_edges`, `lemma_many_edges_segments` |
| Claim 3.6 (`claim:`, L372–374) | `claim_star_forest_leaves_hit` |
| Theorem 3.7 (`thm:self-avoiding`, L404–406) | `thm_self_avoiding` |
| Claim 3.8 (`cl:bad set`, L410–412) | `claim_bad_set` |
| Claim 3.9 (`selfavoidingkwalk`, L431–434) | `claim_selfavoidingkwalk` |
| Lemma 3.10 (`lem:good set`, L444–447) | `lemma_good_set` |

## Source & Attribution

- **Title**: *Cycles with many chords*
- **Author(s)**: Nemanja Draganić, Abhishek Methuku, David Munhá Correia, Benny Sudakov
- **Copyright**: Copyright © 2024 Nemanja Draganić, Abhishek Methuku, David Munhá Correia, Benny Sudakov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.09157 (`arXiv:2306.09157v2`); DOI: https://doi.org/10.1002/rsa.21207; Random Structures & Algorithms (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

Source: Nemanja Draganić, Abhishek Methuku, David Munhá Correia, Benny Sudakov,
*Cycles with many chords*, `arXiv:2306.09157` (`main.tex`).

### 1. Vertex-count hypothesis $n \ge 3$ in Lemma 2.7 (`lem:markovchain`)

- **Location**: `main.tex:191-200` (Lemma 2.7, `lem:markovchain`, `arXiv:2306.09157`).
- **Discrepancy**: The literal statement of Lemma 2.7 applies to any connected $n$-vertex bipartite graph $G$ and asserts that for every $v, u \in V(G)$ and integer $k \ge 1$,
  $$\left|(M^k)_{v, u} - \frac{d(u)}{2m}\left(1 + (-1)^{k + \mathbf{1}_{v \in X} + \mathbf{1}_{u \in X}}\right) \right| \le \sqrt{\frac{d(u)}{d(v)}} \cdot (\lambda_2(N))^k.$$
  When $n = 2$, the only connected bipartite graph is $K_2$, whose normalized adjacency matrix $N(K_2)$ has eigenvalues $\lambda_1 = 1$ and $\lambda_2 = -1$. Consequently, for every odd $k \ge 1$, the right-hand side equals $-1 < 0$ while the left-hand side is $0$, so the literal inequality fails at $n = 2$.
- **Formalization**: `Papers.arxiv_2306_09157.lemma_markovchain` (`Papers/arxiv_2306_09157/RandomWalkMixing.lean`) adds the hypothesis `3 ≤ Fintype.card V` (under which the symmetric bipartite spectrum guarantees $\lambda_2(N) \ge 0$ and the exact inequality holds). In `Papers.arxiv_2306_09157.cor_mixingtime` (Corollary 2.11), the $n = 2$ case ($K_2$) is handled directly while `3 ≤ Fintype.card V` delegates to `lemma_markovchain`, so Corollary 2.11 and all downstream results hold for all $n \ge 2$ without restriction.

### 2. Missing lower bound on walk length in Lemma 3.4 (`lem:randomwalkintersection`)

- **Location**: `main.tex:334-337` (Lemma 3.4, `lem:randomwalkintersection`, `arXiv:2306.09157`).
- **Discrepancy**: The literal statement of Lemma 3.4 assumes only that $t \le 10 n$ (with no lower bound relating $t$ to the mixing time $k$) and asserts that for every vertex subset $X \subseteq V(G)$,
  $$\mathbb{P}\!\left(|R(k) \cap X| \le \frac{|X| t}{10^9 k n}\right) \le e^{-\frac{|X| t}{10^9 k n}}.$$
  When $t < 2 k'$ (where $k' \in \{k, k+1\}$ is the odd sampling step), $\lfloor t / k' \rfloor \le 1$, so the sampled walk $R(k) = \{u_1, \dots, u_{\lfloor t / k' \rfloor}\}$ contains no even-indexed steps at all (contradicting the step in `main.tex:341` asserting at least $\frac{1}{2}\lfloor t / k' \rfloor - C \ge \frac{1}{4}\lfloor t / k' \rfloor$ even steps). Consequently, if the walk starts in part $A$ and $X = A$, then $R(k) \cap A = \emptyset$ almost surely when $t = k' = 1$, making the left-hand side equal to $1$ while the right-hand side is strictly less than $1$.
- **Formalized counterexample**: `Papers.arxiv_2306_09157.lemma_randomwalkintersection_counterexample` (`Papers/arxiv_2306_09157/WalkIntersectionAndChords.lean`), proved under standard Lean axioms on the complete bipartite graph $K_{50,50}$ ($n = 100$, connected, $50$-regular, hence $1$-almost-regular and $100$-almost-regular, bipartite mixing time $k = 1$, odd step $k' = 1$) with walk length $t = 1 \le 10 n$, starting vertex in part $A$, and target set $X = A$.
- **Sharp repair**: Requiring $2 k' \le t$ (together with $k \ge 1$ and $n \ge 100$, matching the standing regime of Corollary 2.13) ensures $\lfloor t / k' \rfloor \ge 2$, so both parity classes are sampled linearly many times. Under this condition the exact bound of Lemma 3.4 holds and is proved in `Papers.arxiv_2306_09157.lemma_randomwalkintersection` (`Papers/arxiv_2306_09157/WalkIntersectionAndChords.lean`). Every downstream invocation in Lemma 3.5 and Theorem 1.1 satisfies $t \gg k \ge 1$ and $n \ge 100$ with wide margin, so all downstream results (including Theorem 1.1) hold unconditionally without modification.
