# A Method to Compute the Strength Using Bounds (`arXiv:2311.14923`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Rikio Ichishima, Francesc A. Muntaner-Batle, and Yukio Takahashi,
*A method to compute the strength using bounds* (`arXiv:2311.14923`, 2023-11-24).

## Formalization Notes

All items below refer to the compiled source `main.tex`
(`arXiv:2311.14923`, dated 2023-11-24). Each discrepancy has a compiling Lean 4 counterexample
in [Errata.lean](Papers/arxiv_2311_14923/Errata.lean) and a repaired sharp statement in the formalization.

### 1. Empty-Graph Boundary in Lemma `\label{upper_bound}` (lines 145–150)

- **Source statement**: Lemma `\label{upper_bound}` states that for *every* graph $G$ of order
  $n$,
  $$2n - 2\beta(G) + 1 \le \mathrm{str}(G) \le 2n - \beta(G).$$
- **Note**: In Section 1 (line 107), the paper defines $\mathrm{str}(nK_1) = +\infty$ for
  empty graphs $nK_1$. For $G = 2K_1$ ($n = 2$, $\beta(G) = 2$), $\mathrm{str}(2K_1) = +\infty$
  exceeds the upper bound $2n - \beta(G) = 2$. (Even if one instead assigns value $0$ to the empty
  supremum over $E(G) = \emptyset$, $0$ violates the lower bound $2n - 2\beta(G) + 1 = 1$.)
- **Counterexample and formalization**: `erratum_upper_bound` in [Errata.lean](Papers/arxiv_2311_14923/Errata.lean) exhibits
  `G := (⊥ : SimpleGraph (Fin 2))` violating both inequalities. `upper_bound` in
  [Bounds.lean](Papers/arxiv_2311_14923/Bounds.lean) includes the hypothesis `hG : G ≠ ⊥` (nonempty edge set).

### 2. `"perfect matching of order 2n"` in Theorem `\label{theorem_Francesc}` (lines 233–241)

- **Source statement**: Theorem `\label{theorem_Francesc}` assumes a connected bipartite graph
  $G$ with partite sets $|U| = m$ and $|W| = n$ ($m \ge n \ge 1$) that is not $K_{m,n}$ and
  `"contains a perfect matching of order 2n"`.
- **Note**: By the paper's own definition (line 201), a *perfect matching* saturates every
  vertex of $G$, so any perfect matching of $G$ has order $|V(G)| = m + n$. Whenever $m > n$, no
  matching of order $2n$ can be a perfect matching, making the literal hypothesis unsatisfiable for
  all $m > n$. Comparing with the preceding Lemma `\label{result_4}` (line 208, `"a matching of
  order 2n"`) and Case 2 of its proof (line 222), the intended hypothesis is a matching (not
  necessarily perfect) of order $2n$.
- **Counterexample and formalization**: `erratum_theorem_Francesc` in [Errata.lean](Papers/arxiv_2311_14923/Errata.lean)
  verifies on `k32MinusEdge` ($K_{3,2} - e$ on `Fin 3 ⊕ Fin 2`, $m = 3 > n = 2$) that every
  standing hypothesis holds and a matching of order $4 = 2n$ exists, yet no perfect matching
  exists. `theorem_Francesc` and `theorem_Francesc_lt` in [Bipartite.lean](Papers/arxiv_2311_14923/Bipartite.lean) use a
  matching of order `2 * n`, and `theorem_Francesc_witness` demonstrates joint satisfiability on
  $K_{3,2} - e$.

### 3. Index Range in Theorem `\label{theorem_Francesc2}` (lines 260–272)

- **Source statement**: Line 261 defines $H$ as the subgraph of $G = K_{n_1, \dots, n_k}$
  induced by $\bigcup_{i=1}^k V_i$ and lets $H'$ be any subgraph of $H$, claiming
  $\mathrm{str}(G - E(H')) = \mathrm{str}(G)$.
- **Note**: Since $\bigcup_{i=1}^k V_i = V(G)$, the literal definition gives $H = G$.
  Taking $H' = H = G$ makes $G' = G - E(H')$ edgeless with $\mathrm{str}(G') = +\infty$ (and
  even deleting a single edge incident to $V_1$ can strictly decrease the strength). As line 288
  of the paper's own proof states (*"Since no edges $xy$, where $x \in V_1$ have been removed..."*),
  the intended induced subgraph is on $\bigcup_{i=2}^k V_i = V(G) \setminus V_1$.
- **Counterexample and formalization**: `erratum_theorem_Francesc2` in [Errata.lean](Papers/arxiv_2311_14923/Errata.lean)
  shows on $K_{2,1,1}$ (`paperStrength = 6`) that `H = ⊤` leads to `paperStrength (G \ H) = ⊤`
  and deleting a single edge incident to part $0$ reduces `paperStrength` to at most $5$.
  `theorem_Francesc2` in [Multipartite.lean](Papers/arxiv_2311_14923/Multipartite.lean) restricts $H'$ to lie in the
  subgraph induced on `{v | v.1 ≠ 0}`, and `theorem_Francesc2_witness` verifies joint
  satisfiability on $K_{4,2,1} - e$.

### 4. Boundary Case $k = 1, n = 2$ in Kneser Remark (line 303)

- **Source statement**: Section 3 (line 303) states that for positive integers $k$ and $n$ with
  $n = k + 1$, $KG_{n,k} = nK_1$ and hence $\mathrm{str}(KG_{n,k}) = +\infty$.
- **Note**: When $k = 1$ and $n = 2$ ($n = k + 1$), $KG_{2,1} \cong K_2$ has one edge
  (between $\{0\}$ and $\{1\}$), so it is not $2K_1$ and $\mathrm{str}(KG_{2,1}) = 3 \ne +\infty$.
  The claim holds for all integers $k \ge 2$ (where $n = k + 1 < 2k$).
- **Counterexample and formalization**: `erratum_kneser_succ` in [Errata.lean](Papers/arxiv_2311_14923/Errata.lean) proves
  `paperStrength (kneserGraph (Fin 2) 1) = 3 ≠ ⊤`. `paperStrength_kneserGraph_succ` in
  [Multipartite.lean](Papers/arxiv_2311_14923/Multipartite.lean) formalizes the result for `2 ≤ k`.

## Source & Attribution

- **Title**: *A method to compute the strength using bounds*
- **Author(s)**: Rikio Ichishima, Francesc A. Muntaner-Batle, Yukio Takahashi
- **Copyright**: Copyright © 2023 Rikio Ichishima, Francesc A. Muntaner-Batle, Yukio Takahashi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.14923 (`arXiv:2311.14923v1`, dated 2023-11-24); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalizable definitions, lemmas, and theorems in Sections 1–3 of
`main.tex` are proved completely under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axiom
extensions. Four minor statement-level boundary clarifications (the nonempty-edge condition
$E(G) \ne \emptyset$ in Lemma `\label{upper_bound}`, a matching of order $2n$ rather than a
perfect matching of order $2n$ in Theorem `\label{theorem_Francesc}`, restricting $H'$ to avoid
the largest partite set $V_1$ in Theorem `\label{theorem_Francesc2}` as used in the paper's
proof, and $k \ge 2$ for $KG_{k+1, k} = (k+1)K_1$) are documented with compiling Lean
counterexamples and amended theorems in `## Formalization Notes` and
[Errata.lean](Papers/arxiv_2311_14923/Errata.lean). The two open research problems posed at the end of Section 3 (exact
values of $\mathrm{str}(KG_{n,k})$ and $\mathrm{str}(\overline{KG_{n,k}})$ for $n \ge 2k$) are
explicitly open problems in the source paper and are not asserted as theorems.

## Module Overview

- **[Papers/arxiv_2311_14923/](Papers/arxiv_2311_14923/)**: Top-level umbrella re-exporting all
  paper modules.
- **[Defs.lean](Papers/arxiv_2311_14923/Defs.lean)**: Extended-natural strength `paperStrength` (`ℕ∞`, assigning `⊤` to
  edgeless graphs $nK_1$) and the introductory bounds $3 \le \mathrm{str}(G) \le 2n - 1$ for
  graphs with at least one edge (`main.tex` lines 95–109).
- **[Bounds.lean](Papers/arxiv_2311_14923/Bounds.lean)**: Minimum-degree lower bound (`lower_bound`),
  independence-number lower and upper bounds (`upper_bound`), complete-graph
  evaluation and equality characterization (`strength_completeGraph_eq`, `upper_bound_eq_iff`), and
  the complete $k$-partite identity $n + \delta(G) = 2n - \beta(G)$ (`result_1`).
- **[Bipartite.lean](Papers/arxiv_2311_14923/Bipartite.lean)**: Uniqueness of connected bipartitions (`result_2`), independence number of bipartite graphs with a matching of order $2n$
  (`result_4`), bound separation $|V(G)| + \delta(G) < 2|V(G)| - \beta(G)$
  (`theorem_Francesc_lt`, `theorem_Francesc`), and the explicit
  non-vacuity witness $K_{3,2} - e$ (`k32MinusEdge`, `theorem_Francesc_witness`).
- **[Multipartite.lean](Papers/arxiv_2311_14923/Multipartite.lean)**: Complete $k$-partite edge-deletion stability
  (`theorem_Francesc2`), the explicit non-vacuity witness
  $K_{4,2,1} - e$ (`theorem_Francesc2_witness`), and Section 3 Kneser-graph boundary remarks
  (`paperStrength_kneserGraph_succ` for $k \ge 2$ and `paperStrength_compl_kneserGraph_one`).
- **[Errata.lean](Papers/arxiv_2311_14923/Errata.lean)**: Compiling counterexamples on `SimpleGraph` carriers for the
  four statement discrepancies (`erratum_upper_bound`, `erratum_theorem_Francesc`,
  `erratum_theorem_Francesc2`, `erratum_kneser_succ`).
- **`## Formalization Notes`**: Detailed summary of the four statement discrepancies and their
  amended statements.
