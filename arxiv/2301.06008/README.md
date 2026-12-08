# Spectral Extremal Graphs without Intersecting Triangles as a Minor (`arXiv:2301.06008`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the original theorems, structural lemmas, intermediate claims, and
concluding open problem of Xiaocong He, Yongtao Li, and Lihua Feng, *"Spectral extremal graphs
without intersecting triangles as a minor"* (`arXiv:2301.06008`), verified under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Source inspected: `main.tex` (Xiaocong He, Yongtao Li, and Lihua
Feng, *"Spectral extremal graphs without intersecting triangles as a minor"*, `arXiv:2301.06008v1`,
published in *The Electronic Journal of Combinatorics* 31(3), 2024, DOI `10.37236/11808`).

Below we record two localized statement/proof discrepancies in the compiled LaTeX source, together
with their formal counterexamples on finite simple graphs and the amended formulations proved in
this formalization, followed by minor cross-reference/indexing notes in Sections 5 and 6.

---

### 1. Section 2, Lemma 2.3 (`main.tex` lines 409–434): Omitted Spectral-Maximality Hypothesis

#### Source statement and proof context

In Section 2 (`main.tex` lines 409–411), Lemma 2.3 is stated for an arbitrary graph $G$ without an
extremal or minor-free optimality assumption:

> If $\mathbf{x} = (\mathrm{x}_u)_{u \in V(G)}$ is a positive eigenvector with the maximum entry
> $1$ which corresponds to $\rho(G)$, then $\mathrm{x}_u \ge \frac{1}{\rho(G)}$ for all $u \in V(G)$.

In Case 2 of the proof (`main.tex` lines 422–427), when $u \neq w$ is not adjacent to a vertex $w$
with $\mathrm{x}_w = 1$, the authors form $G'$ by deleting all edges incident with $u$ and adding
the pendant edge $uw$, observe that $G'$ remains minor-free, and write $0 \ge \rho(G') - \rho(G)$ to
conclude $\sum_{uv \in E(G)} \mathrm{x}_v \ge 1$. That inequality requires $G$ to maximize
$\rho(\cdot)$ over a minor-closed class (or directly $\rho(G') \le \rho(G)$), which is omitted from
the standalone statement of Lemma 2.3 (in the cited sources Tait–Tobin 2017, Lemma 10 and Tait 2019,
Claim 3.4, $G$ is fixed in advance as a spectral-extremal graph).

#### Counterexample on genuine carriers

Let $G = P_5$ (`SimpleGraph.pathGraph 5` on `Fin 5`), which is connected, finite, nontrivial, and
both $F_s$-minor-free and $Q_t$-minor-free for every $s, t \ge 1$ (since $P_5$ is a tree and every
vertex of $F_s$ and $Q_t$ has degree at least $2$). Its adjacency spectral radius is
$\rho(P_5) = \sqrt{3}$, with unique unit-maximum positive Perron eigenvector

$$
\mathbf{x} = \left(\tfrac{1}{2},\, \tfrac{\sqrt{3}}{2},\, 1,\, \tfrac{\sqrt{3}}{2},\, \tfrac{1}{2}\right).
$$

At the endpoint $u = 0$, $\mathrm{x}_0 = \frac{1}{2} < \frac{1}{\sqrt{3}} = \frac{1}{\rho(P_5)}$.
This is verified in `Papers/arxiv_2301_06008/Preliminaries.lean` as
`Papers.arxiv_2301_06008.pathGraph_five_perron_entry_lt_inv_adjSpectralRadius`.

#### Amended statement

`Papers/arxiv_2301_06008/Preliminaries.lean` proves both:

- `Papers.arxiv_2301_06008.inv_adjSpectralRadius_le_of_reattachAsPendant`: if
  `(reattachAsPendant G u w).adjSpectralRadius ≤ G.adjSpectralRadius` at a vertex $w$ with
  $\mathrm{x}_w = 1$, then $(\rho(G))^{-1} \le \mathrm{x}_u$; and
- `Papers.arxiv_2301_06008.inv_adjSpectralRadius_le_of_max_not_isMinor`: if every vertex of $H$ has
  degree at least $2$ (which holds for $H = F_s$ and $H = Q_t$ when $s, t \ge 1$) and $G$ maximizes
  `adjSpectralRadius` among $H$-minor-free graphs on $V$, then $(\rho(G))^{-1} \le \mathrm{x}_u$ for
  every $u \in V$.

Every downstream application of Lemma 2.3 in Sections 4 and 6 already assumes $G$ is a spectral
maximizer among $F_s$-minor-free or $Q_t$-minor-free graphs, so all subsequent claims and main
theorems remain unaffected.

---

### 2. Section 3, Proof of Lemma 3.1 (`main.tex` lines 455–460): Minor Containment $F_s \not\preceq K_{s+1,s}$

#### Source proof step

Lemma 3.1 (`main.tex` lines 450–453) states that for any $n$-vertex $F_s$-minor-free bipartite
graph $G$ with parts $A, B$ of sizes $|A| = a$ and $|B| = n - a$, there exists a constant $C > 0$
depending only on $s$ such that $e(G) \le C a + s n$. Its three-line proof (`main.tex` lines
455–460) argues:

> Note that any $K_{s+1,s}$-minor contains an $F_s$-minor. This yields that $G$ is
> $K_{s+1,s}$-minor-free. Hence, the assertion follows from Lemma 2.2.

#### Discrepancy and counterexample

For every integer $s \ge 1$, both $F_s$ (`SimpleGraph.friendshipGraph s`, on `Fin 1 ⊕ (Fin s × Fin 2)`)
and $K_{s+1,s}$ (`completeBipartiteGraph (Fin (s + 1)) (Fin s)`) have exactly $2s + 1$ vertices. A
minor model of a $(2s + 1)$-vertex graph inside another $(2s + 1)$-vertex graph must have singleton
branch sets, hence induces a subgraph embedding; however, $F_s$ contains a triangle ($s \ge 1$)
whereas $K_{s+1,s}$ is bipartite and therefore triangle-free. Consequently $F_s$ is never a minor of
$K_{s+1,s}$ for $s \ge 1$. This is proved in `Papers/arxiv_2301_06008/Defs.lean` as
`Papers.arxiv_2301_06008.not_isMinor_friendshipGraph_completeBipartiteGraph_succ_self`.

#### Repaired proof

Replacing $K_{s+1,s}$ by $K_{s+1,2s}$ restores the argument without changing the statement or the
linear coefficient $s$ in Lemma 3.1:

1. `Papers.arxiv_2301_06008.isMinor_friendshipGraph_completeBipartiteGraph` (`Defs.lean`) proves
   $F_s \preceq K_{s+1,2s}$ by contracting $s$ disjoint edges between $s$ vertices of the
   $(s + 1)$-part and $s$ vertices of the $2s$-part while keeping one apex in the $(s + 1)$-part and
   the remaining $s$ vertices of the $2s$-part as singletons.
2. Any $F_s$-minor-free bipartite graph $G$ on $(A, B)$ is therefore $K_{s+1,2s}$-minor-free, and
   applying Lemma 2.2 (`Papers.arxiv_2301_06008.bipartite_card_edgeFinset_le_of_not_isMinor_completeBipartiteGraph`)
   with parameters $(s + 1, 2s)$ yields $e(G) \le C a + ((s + 1) - 1) n = C a + s n$, where $C > 0$
   depends only on $(s + 1, 2s)$, i.e., only on $s$
   (`Papers.arxiv_2301_06008.bipartite_card_edgeFinset_le_of_not_isMinor_friendshipGraph` and
   `Papers.arxiv_2301_06008.exists_const_bipartite_card_edgeFinset_le_of_not_isMinor_friendshipGraph`
   in `FsStructure.lean`).

---

### 3. Minor Cross-Reference and Indexing Notes in Sections 5 and 6 (`QtStructure.lean`, `QtClaims.lean`)

- In Section 5, Lemma 5.4 (Claim 2) and Section 6 (Claim 5), `main.tex` cites Lemma 5.3(ii) where
  the $P_3$-free / maximum-degree-$1$ property of $G[B]$ from Lemma 5.3(i) is invoked; the Lean
  proofs in `Papers/arxiv_2301_06008/QtStructure.lean` and `Papers/arxiv_2301_06008/QtClaims.lean`
  apply Lemma 5.3(i) directly.
- In Section 6, Claim 3 of `main.tex` writes $i = 1, \dots, s$ for the $t$ high-degree vertices
  $v_1, \dots, v_t$; `Papers/arxiv_2301_06008/QtClaims.lean` formalizes the intended range
  $i = 1, \dots, t$.

## Source & Attribution

- **Title**: *Spectral extremal graphs without intersecting triangles as a minor*
- **Authors**: Xiaocong He, Yongtao Li, and Lihua Feng
- **Copyright**: Copyright © 2023–2024 Xiaocong He, Yongtao Li, and Lihua Feng (retained under
  CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2301.06008](https://arxiv.org/abs/2301.06008)
  (`arXiv:2301.06008v1`); published in *The Electronic Journal of Combinatorics* (2024-07-26), DOI
  [https://doi.org/10.37236/11808](https://doi.org/10.37236/11808)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  canonical summary [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/),
  full legal code [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original paper is provided "as-is" and without warranties of
  any kind, as set forth in Section 5 (*Disclaimer of Warranties and Limitation of Liability*) of
  `CC BY 4.0` ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2301_06008/` and
  `Papers/arxiv_2301_06008/*.lean`) and companion documentation (`README.md`) are an
  AI-generated formalization adapted from the source preprint `arXiv:2301.06008`, translating its
  definitions, structural lemmas, claims, theorems, proofs, and open problem into machine-checked
  Lean 4 code. No endorsement by, or affiliation with, the original authors or copyright holders is
  implied.

## Mathematical Scope

This formalization covers all original mathematical content of `arXiv:2301.06008` (Sections 1.2–7
of `main.tex`) directly on Mathlib's `SimpleGraph V`, adjacency
spectral radius `SimpleGraph.adjSpectralRadius`, and branch-set minor relation
`SimpleGraph.IsMinor`, under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) and zero external axiom pillars:

- **Theorem 1.4**: For every integer $s \ge 1$ and sufficiently large $n = |V|$,
  every $n$-vertex simple graph $G$ without the friendship graph $F_s = K_1 \vee s K_2$
  (`SimpleGraph.friendshipGraph s`) as a minor satisfies
  $\rho(G) \le \rho(K_s \vee I_{n - s})$, with equality if and only if
  $G \cong K_s \vee I_{n - s}$ (`Papers.arxiv_2301_06008.splitExtremalGraph s (n - s)`).
- **Theorem 1.5**: For every integer $t \ge 1$ and sufficiently large $n = |V|$,
  every $n$-vertex simple graph $G$ without the intersecting-quadrilateral graph $Q_t$ ($t$ copies
  of $C_4$ sharing a single common vertex, `Papers.arxiv_2301_06008.intersectingC4Graph t`) as a minor
  satisfies $\rho(G) \le \rho(K_t \vee M_{n - t})$, with equality if and only if
  $G \cong K_t \vee M_{n - t}$ (`Papers.arxiv_2301_06008.joinMatchingGraph t (n - t)`), where $M_m$
  (`Papers.arxiv_2301_06008.maxMatchingGraph m`) embeds a matching of size $\lfloor m / 2 \rfloor$ on
  $m$ vertices.
- **Sections 2, 3, and 5 Preliminaries and Structural Lemmas**: Mader's linear edge-density bound
  and bounded-outdegree vertex ordering for $H$-minor-free graphs (Lemma 2.1), asymmetric
  bipartite minor-free edge bounds for $K_{s,t}$, $F_s$, and $Q_t$ (Lemmas 2.2, 3.1, and 5.1),
  pendant reattachment and Perron eigenvector entry lower bounds (Lemma 2.3), extremal connectivity
  and $\sqrt{s(n - s)}$ / $\sqrt{t(n - t)}$ spectral lower bounds (Lemmas 3.2 and 5.2), and local
  component degree bounds and clique-completion closure near large $K_{s,|B|}$ / $K_{t,|B|}$
  subgraphs (Lemmas 3.3, 3.4, 5.3, and 5.4).
- **Sections 4 and 6 Progressive Refinement (Claims 1–7)**: All seven claims in Section 4 (proving
  Theorem 1.4) and all seven claims in Section 6 (proving Theorem 1.5), together with explicit
  non-vacuity and small-$n$ threshold-sharpness witnesses ($K_4$ for $F_2$ at $n = 4$ and $K_6$ for
  $Q_2$ at $n = 6$).
- **Section 7 Open Problem (Problem 7.1)**: Asking whether $K_t \vee M_{n - t}$ is also the unique
  spectral extremal graph among $n$-vertex $Q_t$-*subgraph*-free graphs for sufficiently large $n$,
  stated as the predicate `Papers.arxiv_2301_06008.IntersectingC4SubgraphSpectralProblem` (never
  assumed as an axiom or hypothesis), along with a proof that $K_t \vee M_m$ contains no subgraph
  copy of $Q_t$.

**Scope note on Subsection 1.1**: Subsection 1.1 (*"Spectral extremal graphs for friendship
graphs"*, Theorems 1.1, 1.2, and 1.3) consists solely of historical literature-survey statements on
traditional $F_s$-*subgraph*-free extremal problems ($\mathrm{Ex}(n, F_s)$) included for background
context and never used in Sections 2–7; those surveyed external results are outside the scope of
this formalization. (An uncompiled draft corollary block in Section 1.2 of `main.tex` is likewise
omitted.)

## Module Overview

| Module | Paper Sections & Results | Contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2301_06008/` | Umbrella | Re-exports all eight submodules with full source correspondence. |
| `Papers/arxiv_2301_06008/Defs.lean` | Sections 1.2, 3, 5 (Lemmas 3.2 and 5.2) | Canonical definitions of $Q_t$ (`intersectingC4Graph`), $M_m$ (`maxMatchingGraph`), $K_s \vee I_m$ (`splitExtremalGraph`), $K_t \vee M_m$ (`joinMatchingGraph`), and pendant leaf attachment (`attachLeaves`); proofs that $K_s \vee I_m$ is $F_s$-minor-free, $K_t \vee M_m$ is $Q_t$-minor-free, $F_s \preceq K_{s+1,2s}$, $Q_t \preceq K_{t+1,2t}$, and $F_s \not\preceq K_{s+1,s}$; connectivity and $\sqrt{s(n-s)}$ / $\sqrt{t(n-t)}$ lower bounds for spectral maximizers. |
| `Papers/arxiv_2301_06008/Preliminaries.lean` | Section 2 (Lemmas 2.1–2.3) | Mader's $H$-minor-free edge bound $e(G) \le 2^{\lvert V(H) \rvert} n$ and degeneracy ordering (Lemma 2.1); Kostochka–Thomason asymmetric $K_{s,t}$-minor-free bipartite bound $e(G) \le C a + (s - 1) n$ (Lemma 2.2); pendant reattachment (`reattachAsPendant`), Perron scaling, repaired Perron entry lower bounds $(\rho(G))^{-1} \le x_u$, and the $P_5$ counterexample to the unguarded statement of Lemma 2.3. |
| `Papers/arxiv_2301_06008/FsStructure.lean` | Section 3 (Lemmas 3.1, 3.3, 3.4) | $F_s$-minor-free bipartite edge bound $e(G) \le C a + s n$ (Lemma 3.1); independence of $B$, at-most-one-neighbor property for connected components outside $A \cup B$, and isolated-in-$B$ counting near $K_{s,\lvert B \rvert}$ (Lemma 3.3); preservation of $F_s$-minor-freeness under clique completion `completeOn` on $A$ (Lemma 3.4, Claims 1–5). |
| `Papers/arxiv_2301_06008/FsClaims.lean` | Section 4 (Claims 1–7) | Progressive refinement Claims 1–7 for $F_s$-minor-free spectral maximizers (`friendshipMinorFree_claim1_bounds` through `friendshipMinorFree_claim7_remainder_empty_and_degree_eq`): large-entry vertex set $L$, inter-part and induced edge bounds, high-degree subset $A$ of size $s$, clique property of $A$, upper bound on eigenvector entries outside $A$, independence of common neighbors $B$, and emptiness of $V \setminus (A \cup B)$. |
| `Papers/arxiv_2301_06008/FsExtremal.lean` | Section 1.2 (Theorem 1.4), Section 4 | Uniqueness up to graph isomorphism (`nonempty_iso_splitExtremalGraph_of_max_friendshipMinorFree`), Theorem 1.4 (`adjSpectralRadius_le_splitExtremalGraph_of_not_isMinor_friendshipGraph`), intended-domain equality/strict-inequality witnesses, and the $n = 4, s = 2$ ($K_4$) threshold-sharpness witness. |
| `Papers/arxiv_2301_06008/QtStructure.lean` | Section 5 (Lemmas 5.1, 5.3, 5.4) | $Q_t$-minor-free bipartite edge bound $e(G) \le C a + t n$ (Lemma 5.1); maximum-degree-$1$ ($P_3$-free) structure of $G[B]$, at-most-two-neighbors bound for outside components, and isolated-in-$B$ counting near $K_{t,\lvert B \rvert}$ (Lemma 5.3); preservation of $Q_t$-minor-freeness under clique completion `G ⊔ cliqueOn (A : Set V)` (Lemma 5.4, Claims 1–5). |
| `Papers/arxiv_2301_06008/QtClaims.lean` | Section 6 (Claims 1–7) | Progressive refinement Claims 1–7 for $Q_t$-minor-free spectral maximizers (`intersectingC4MinorFree_claim1_bounds` through `intersectingC4MinorFree_claim7_sdiff_eq_empty_and_degree_eq`): large-entry set $L$, edge bounds, high-degree $t$-set $A$, clique property of $A$, upper bound on entries outside $A$, maximum-degree-$1$ bound on $G[B]$, and emptiness of $V \setminus (A \cup B)$. |
| `Papers/arxiv_2301_06008/QtExtremal.lean` | Section 1.2 (Theorem 1.5), Section 7 (Problem 7.1) | Uniqueness up to graph isomorphism (`nonempty_iso_joinMatchingGraph_of_max_intersectingC4MinorFree`), Theorem 1.5 (`adjSpectralRadius_le_joinMatchingGraph_of_not_isMinor_intersectingC4Graph`), Problem 7.1 (`IntersectingC4SubgraphSpectralProblem`), intended-domain witnesses, and the $n = 6, t = 2$ ($K_6$) threshold-sharpness witness. |

## Formalization Context

See `## Formalization Notes` for details and formal counterexamples regarding two localized
discrepancies in `main.tex`:

1. **Lemma 2.3**: The standalone lemma statement omits the spectral-maximality (or
   pendant-reattachment) hypothesis used in Case 2 of its proof; `pathGraph 5` ($P_5$) has
   minimum Perron entry $1/2 < 1/\sqrt{3} = 1/\rho(P_5)$
   (`Papers.arxiv_2301_06008.pathGraph_five_perron_entry_lt_inv_adjSpectralRadius`). Adding the
   spectral-maximality hypothesis already present in Sections 4 and 6 restores the bound.
2. **Proof of Lemma 3.1**: The proof asserts $F_s \preceq K_{s+1,s}$, which does not hold for
   $s \ge 1$ because both graphs have $2s + 1$ vertices and $K_{s+1,s}$ is triangle-free
   (`Papers.arxiv_2301_06008.not_isMinor_friendshipGraph_completeBipartiteGraph_succ_self`). Using
   $F_s \preceq K_{s+1,2s}$ instead yields the stated bound $e(G) \le C a + s n$ unchanged.
