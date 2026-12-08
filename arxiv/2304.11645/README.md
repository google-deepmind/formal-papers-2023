# `arXiv:2304.11645v2`: Turán Problems for Linear Forests and Cliques

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Tao Fang and Xiying Yuan, *"Turán problems for linear forests and
cliques"* (`arXiv:2304.11645v2`), proved under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`) with zero external megatheorems.

## Summary & Scope

This formalization verifies all definitions from Sections 1–2, every sound preliminary result from
Section 2 (Lemmas 2.1, 2.3, 2.4, and 2.5, edge preservation of shifting and strong-shifting, and
$k$-closure stability), and the full Section 3 lower bound on
$\mathrm{ex}(n, \{K_{r+1}, \mathcal{L}_{n,s}\})$.

Two central compiled claims of `arXiv:2304.11645v2`—**Lemma 2.2 (`KLfree`)** and **Theorem 1.5
(`MainThm`)**—do not hold as stated under all standing and local hypotheses of the paper. Rather
than weakening or conditioning those statements, this formalization proves constructive disproofs
and standing-hypothesis non-vacuity witnesses for both claims under standard Lean axioms, and
omits the broken upper-bound half of Theorem 1.5 (see `## Formalization Notes`).

The four historical-context theorems quoted from prior literature in Section 1 (Theorems 1.1–1.4,
citing Alon–Frankl, Wang, Zhang–Wang–Zhou, and Ma–Hou) are not proved or used in the paper's
arguments and are not re-formalized here.

## Module Map

- `Papers/arxiv_2304_11645/`: Public umbrella re-exporting all submodules.
- `Papers/arxiv_2304_11645/Defs.lean`: Core definitions (`LinearForestFree`,
  `CliqueLinearForestFree`, `exCliqueLinearForest`, `strongShift`, `IsKStable`, `IsKClosed`,
  `kClosure`), APIs, edge-count preservation under shifting and strong-shifting (`main.tex:148,
  165`), $k$-closure stability (`main.tex:186`), and Lemma 2.3 (`lemma_turan`,
  `lemma_turan_attained`, `main.tex:180-182`).
- `Papers/arxiv_2304_11645/Shifting.lean`: Lemma 2.1 (`lemma_L_free_kelmans`,
  `lemma_L_free_kelmans_fin`, `main.tex:151-153`), positive properties of `strongShift`
  (`strongShift_coloring`, `strongShift_cliqueFree`, `strongShift_eq_of_two_coloring`,
  `lemma_KLfree_two_coloring`), and the refutation and non-vacuity of Lemma 2.2
  (`not_lemma_KLfree`, `klFreeCounterexample_free`,
  `not_linearForestFree_strongShift_klFreeCounterexample`,
  `lemma_KLfree_hypotheses_nonvacuous`).
- `Papers/arxiv_2304_11645/Closure.lean`: Lemma 2.4 (`lemma_s_stable`,
  `isKStable_linearForestFree`, `main.tex:188-191`) and Lemma 2.5 (`lemma_strong_closure`,
  `main.tex:194-201`).
- `Papers/arxiv_2304_11645/MainTheorem.lean`: Section 3 lower-bound constructions and proof
  (`turanIsolatedGraph`, `turanJoinEmptyGraph`, `mainThm_lower_bound`, `main.tex:207-218`),
  infinite counterexample family (`evenCounterexampleGraph`, `mainThm_counterexample_family`),
  minimal counterexample (`mainThm_counterexample_9_3_4`), universal disproofs (`not_mainThm`,
  `not_mainThm_pos`), and non-vacuity (`mainThm_hypotheses_nonvacuous`).
- `## Formalization Notes`: Detailed statement-level formalization notes and counterexamples.

## Formalization Notes

This document records mathematical discrepancies identified in the compiled LaTeX source
(`main.tex`, `arXiv:2304.11645v2`) of Tao Fang and Xiying Yuan,
*"Turán problems for linear forests and cliques"*. Every disproof and non-vacuity witness below
is formally verified in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

### 1. Theorem 1.5 (`\label{MainThm}`, `main.tex:127-132`, `arXiv:2304.11645v2`)

- **Compiled statement**: For $n \ge 2s + 1$ and $r \ge 2$,
  $$\mathrm{ex}(n, \{K_{r+1}, \mathcal{L}_{n, s}\}) = \max\left\{ t(s, r),\; t\!\left(\left\lfloor \frac{s-1}{2} \right\rfloor, r - 1\right) + \left(n - \left\lfloor \frac{s-1}{2} \right\rfloor\right)\left\lfloor \frac{s-1}{2} \right\rfloor \right\}.$$
- **Note**: While the lower bound holds for all $n \ge 2s$ and $r \ge 2$ (proved in
  `Papers.arxiv_2304_11645.mainThm_lower_bound`), the claimed equality fails for every even
  $s = 2m \ge 4$, every $r \ge m + 1$, and every $n \ge 2s + 1$. For any such parameters, the
  graph $G_{n,m} = K_{m-1} \vee (K_2 \cup E_{n-m-1})$ is properly $(m+1)$-colorable (hence
  $K_{r+1}$-free since $r \ge m + 1$), contains no linear forest with $2m$ edges (at most
  $2(m-1)$ edges can be incident to the $m - 1$ vertices of $K_{m-1}$, plus at most $1$ edge in
  $K_2$, giving at most $2m - 1 < 2m$ edges), and has
  $\binom{m-1}{2} + (m-1)(n - m + 1) + 1$ edges, which strictly exceeds the claimed maximum.
- **Minimal counterexample**: At $(n, r, s) = (9, 3, 4)$ (which satisfies $n = 9 \ge 2 \cdot 4 + 1$
  and $r = 3 \ge 2$), the claimed maximum is
  $\max\{t(4, 3), t(1, 2) + (9 - 1) \cdot 1\} = \max\{5, 8\} = 8$, whereas
  $K_1 \vee (K_2 \cup E_6)$ is $\{K_4, \mathcal{L}_{9,4}\}$-free with $9$ edges, giving
  $\mathrm{ex}(9, \{K_4, \mathcal{L}_{9,4}\}) \ge 9 > 8$.
- **Proof gap in Section 3 (`main.tex:220-316`)**: The upper-bound argument relies on Lemma 2.2
  (see §2 below) and additionally asserts in Case 2 ($\ell \ge 3$ with edges between $A$ and $B$,
  `main.tex:264-265`) that adding a missing edge $\{x, y\}$ between $x \in B$ and $y \in A$
  preserves $\{K_{r+1}, \mathcal{L}_{n,s}\}$-freeness. On the counterexample
  $K_1 \vee (K_2 \cup E_6)$, $D = A = K_3$ ($\ell = 3$) and $B = B_1$ has edges to $A$, yet
  adding any missing edge between $B$ and $A$ creates a $P_5 \in \mathcal{L}_{9,4}$.
- **Downstream results excluded**: None (Theorem 1.5 is the final theorem of the paper).
- **Formal Lean 4 disproofs and non-vacuity**:
  - `Papers.arxiv_2304_11645.not_mainThm` (and `Papers.arxiv_2304_11645.not_mainThm_pos` with
    explicit `1 ≤ s`)
  - `Papers.arxiv_2304_11645.mainThm_counterexample_9_3_4`
    (`Papers.arxiv_2304_11645.mainThmClaimedBound_9_3_4`,
    `Papers.arxiv_2304_11645.nine_le_exCliqueLinearForest_9_3_4`)
  - `Papers.arxiv_2304_11645.mainThm_counterexample_family` (infinite family for all $m \ge 2$,
    $r \ge m + 1$, $n \ge 4m + 1$)
  - `Papers.arxiv_2304_11645.mainThm_hypotheses_nonvacuous` (standing-hypothesis non-vacuity)

### 2. Lemma 2.2 (`\label{KLfree}`, `main.tex:169-176`, `arXiv:2304.11645v2`)

- **Compiled statement**: Suppose $G$ is a graph on vertex set $[n]$. For any
  $1 \le i < j \le n$, if $G$ is $\{K_{r+1}, \mathcal{L}_{n,s}\}$-free, then the strong-shifted
  graph $S'_{ij}(G)$ is also $\{K_{r+1}, \mathcal{L}_{n,s}\}$-free.
- **Note**: First, the strong-shifting operation $S'_{ij}$ (`main.tex:156-163`) refers to
  the colors/partitions of vertices, which requires a proper $r$-coloring of $G$ rather than mere
  $K_{r+1}$-freeness. Second, even when $G$ is equipped with a proper $r$-coloring $c$, shifting
  only those edges $\{j, k\}$ with $c(k) \ne c(i)$ does not preserve $\mathcal{L}_{n,s}$-freeness
  for $r \ge 3$ (though it does preserve proper $r$-colorability and hence $K_{r+1}$-freeness, and
  coincides with either $G$ or $S_{ij}(G)$ when $r = 2$, proved in
  `Papers.arxiv_2304_11645.strongShift_cliqueFree` and
  `Papers.arxiv_2304_11645.lemma_KLfree_two_coloring`). The argument on `main.tex:175`—that
  shifting a subset of the edges moved by $S_{ij}$ inherits $\mathcal{L}_{n,s}$-freeness from
  Lemma 2.1—is invalid because partial shifting can split a star centered at $j$ into disjoint
  paths.
- **Concrete counterexample**: Take $n = 5$, $r = 3$, $s = 3$, and $G = K_{1,3} \cup K_1$ on
  `Fin 5` with edges $\{1, 2\}, \{1, 3\}, \{1, 4\}$ (vertex $0$ isolated) and proper $3$-coloring
  $c(1) = 0$, $c(0) = c(2) = c(3) = 1$, $c(4) = 2$. Then $G$ is $\{K_4, \mathcal{L}_{5,3}\}$-free
  (every edge is incident to vertex $1$, so any linear forest in $G$ has at most $2$ edges).
  Applying $S'_{0,1}$ ($0 < 1$) moves $\{1, 4\}$ to $\{0, 4\}$ while leaving $\{1, 2\}$ and
  $\{1, 3\}$ fixed, producing $P_3 \cup P_2 \in \mathcal{L}_{5,3}$.
- **Downstream results excluded** (depend on Lemma 2.2): The upper-bound half of Theorem 1.5
  (`MainThm`, `main.tex:127-132`, proof at `main.tex:220-316`), which is itself directly
  negated in `Papers.arxiv_2304_11645.not_mainThm`.
- **Formal Lean 4 disproof and non-vacuity**:
  - `Papers.arxiv_2304_11645.not_lemma_KLfree`
  - `Papers.arxiv_2304_11645.klFreeCounterexample_free` and
    `Papers.arxiv_2304_11645.not_linearForestFree_strongShift_klFreeCounterexample`
  - `Papers.arxiv_2304_11645.lemma_KLfree_hypotheses_nonvacuous` (standing-hypothesis
    non-vacuity)

## Source & Attribution

- **Title**: *Turán problems for linear forests and cliques*
- **Author(s)**: Tao Fang and Xiying Yuan
- **Copyright**: Copyright © 2023 Tao Fang and Xiying Yuan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11645 (`arXiv:2304.11645v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` and
  `## Formalization Notes` files are an AI-generated mathematical formalization adapted from the source
  preprint. No endorsement by or affiliation with the original authors or copyright holders is
  implied.
