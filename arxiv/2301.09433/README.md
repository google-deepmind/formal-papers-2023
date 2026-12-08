# On the Clean Graph of a Ring (`arXiv:2301.09433v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization (verified under standard Lean axioms: `propext`, `Classical.choice`, `Quot.sound`) of Randhir Singh and S. C. Patekar, *On the Clean Graph of a Ring* (`arXiv:2301.09433v1`).

## Formalization Notes

The following boundary conditions and coefficient discrepancies arise in the compiled LaTeX source (`main.tex`, `arXiv:2301.09433v1`). Each item includes a compiling counterexample on canonical $\mathbb{Z}_n$ carriers in `Papers/arxiv_2301_09433/ErrataCounterexamples.lean` and a sharp amended statement.

### 1. One-vertex boundary case $n = 2$ ($k = 1$) in Proposition 3.2(1), Theorem 3.1(1), and Theorem 2.1

- **Source location**: `main.tex`, Theorem 2.1 (, line 153), Proposition 3.2(1) (, line 202), and Theorem 3.1(1) (, line 255).
- **Note**: Proposition 3.2(1) and Theorem 3.1(1) state that for $n = \prod_{i=1}^k p_i^{\alpha_i}$ with $k = 1$, $\mathrm{diam}(Cl_2(\mathbb{Z}_n)) = \infty$ and $W(Cl_2(\mathbb{Z}_n)) = \infty$, arguing that $(1, 1)$ is an isolated vertex so $Cl_2(\mathbb{Z}_{p_1^{\alpha_1}})$ is disconnected. For $n = 2$ ($k = 1$, $p_1 = 2$, $\alpha_1 = 1$), $\phi(2) = 1$, so $V(Cl_2(\mathbb{Z}_2)) = \{(1, 1)\}$ has cardinality $1$; the graph is connected with $\mathrm{ediam}(Cl_2(\mathbb{Z}_2)) = 0$ and $W(Cl_2(\mathbb{Z}_2)) = 0$. The $\infty$ conclusion holds for all prime powers $n = p_1^{\alpha_1} \ge 3$ (i.e. $k = 1$ and $n \neq 2$).
- **Counterexample**: `Papers.arxiv_2301_09433.counterexample_prop3_2_and_thm3_1_at_two` (`Papers/arxiv_2301_09433/ErrataCounterexamples.lean`).
- **Amended statements**: `ediam_nonzeroCleanGraph_zmod_two`, `ediam_nonzeroCleanGraph_zmod_primePow` (`ZModUnitsAndDiameter.lean`), `wienerIndex_nonzeroCleanGraph_zmod_two`, and `wienerIndex_nonzeroCleanGraph_zmod_primePow` (`WienerIndex.lean`).

### 2. Orthogonal non-complementary idempotent pairs for $k \ge 3$ in Theorem 3.1(2), Corollary 3.1(2), and Table 1

- **Source location**: `main.tex`, Theorem 3.1(2) (, lines 256 and 400–435), Corollary 3.1(2) (lines 455–459), and Table 1 (, rows 2–10, lines 651–659).
- **Note**: In evaluating $T_1$ (lines 400–403), the proof counts $\frac{2^k - 2}{2}$ unordered pairs $\{e, f\} \subset Id(\mathbb{Z}_n)^* \setminus \{1\}$ with $ef = 0$, accounting only for complementary pairs $f = 1 - e$. For $k = 2$, $\frac{2^2 - 2}{2} = 1$ is exact, so Theorem 3.1(2) at $k = 2$, Corollary 3.1(1), Example 3.1 ($\mathbb{Z}_{15}$), and Table 2 are exact. For $k \ge 3$, disjoint non-complementary pairs also satisfy $ef = 0$ (for example $\{6, 10\}, \{6, 15\}, \{10, 15\}$ in $\mathbb{Z}_{30}$), giving $\frac{3^k - 2^{k+1} + 1}{2}$ unordered orthogonal pairs in $Id(\mathbb{Z}_n)^*$ (`card_orthogonal_nonzeroIdempotent_pairs`). Consequently, for all $k \ge 2$,
  $$W(Cl_2(\mathbb{Z}_n)) = \frac{1}{2}\Bigl[\phi(n)^2\bigl(2 \cdot 2^{2k} - 3^k - 2 \cdot 2^k + 2\bigr) - \phi(n)\bigl(2^{2k} - 3^k + 2 \cdot 2^k\bigr) + 2^k r\Bigr].$$
  At $n = 30 = 2 \cdot 3 \cdot 5$ ($k = 3$, $\phi(30) = 8$, $r = 4$), $W(Cl_2(\mathbb{Z}_{30})) = 2588$, whereas the paper's $k \ge 3$ formula gives $2756$ and Table 1 (row 2) prints $\frac{1}{2}(29x^2 - 59x + 32) = 708$ (a transposition of $93$ to $29$; similarly rows 3–5 and 7–10 use the uncorrected $k \ge 3$ coefficients, row 6 prints $x^2$ instead of $17x^2$, and row 10 prints $p_3^{\alpha_6}$ for $p_6^{\alpha_6}$). In Corollary 3.1(2) ($n = pqr$), the parity split also depends on whether any of $p, q, r$ equals $2$ (not only $p$ or $q$).
- **Counterexample**: `Papers.arxiv_2301_09433.counterexample_thm3_1_at_thirty` (`Papers/arxiv_2301_09433/ErrataCounterexamples.lean`).
- **Amended statements**: `wienerIndex_nonzeroCleanGraph_zmod`, `wienerIndex_nonzeroCleanGraph_zmod_mul_three_primes`, and `wienerIndex_nonzeroCleanGraph_table1_values` (`WienerIndex.lean`).

### 3. Values for $4 \mid n$ ($n \in \{12, 20, 24, 36\}$) in Table 2

- **Source location**: `main.tex`, Table 2 (, lines 718–732).
- **Note**: Table 2 groups $n \in \{6, 10, 12, 14, 18, 20, 22, 24, 26, 36\}$ by $\phi(n)$ using the Figure 3 formula for $n = 2p_1^{\alpha_1}$ ($r = |U'(\mathbb{Z}_n)| = 2$). For the six values with $2^1 \parallel n$ ($n \in \{6, 10, 14, 18, 22, 26\}$), $r = 2$ and Table 2's values ($23, 110, 265, 265, 779, 1138$) are exact. However, for $n \in \{12, 20, 24, 36\}$, $4 \mid n$ so $r = |U'(\mathbb{Z}_n)|$ equals $4$ (at $n = 12, 20, 36$) or $8$ (at $n = 24$) rather than $2$ (`card_selfInvUnits_zmod`). By Theorem 3.1(2) for $k = 2$, $W(Cl_2(\mathbb{Z}_n)) = \frac{1}{2}(17\phi(n)^2 - 15\phi(n) + 4r)$, yielding $114, 492, 500, 1142$ rather than $110, 488, 488, 1138$.
- **Counterexample**: `Papers.arxiv_2301_09433.counterexample_table2_at_twelve_twenty_twentyfour_thirtysix` (`Papers/arxiv_2301_09433/ErrataCounterexamples.lean`).
- **Formalized statement**: `wienerIndex_nonzeroCleanGraph_table2_values` (`WienerIndex.lean`).

### 4. Prime-factor count and hypothesis $k \ge 2$ in Theorem 3.2

- **Source location**: `main.tex`, Theorem 3.2 (line 735).
- **Note**: Theorem 3.2 states that for $n = \prod_{i=1}^{2^k - 1} p_i^{\alpha_i}$, $Cl_2(\mathbb{Z}_n)$ contains a perfect matching and $\mu(Cl_2(\mathbb{Z}_n)) = \frac{\phi(n)(2^k - 1)}{2}$. From the proof's $2^k - 1$ partition $V_1 \sqcup \dots \sqcup V_{2^k - 1}$ (line 739) and vertex count $\phi(n)(2^k - 1)$, $n$ has $k$ distinct prime divisors $n = \prod_{i=1}^k p_i^{\alpha_i}$ ($\alpha_i \ge 1$). Moreover, $k \ge 2$ is necessary: for $k = 1$ ($n = p_1^{\alpha_1}$), $(1, 1)$ is an isolated vertex in $Cl_2(\mathbb{Z}_n)$, so no perfect matching exists (for $n = 3$, $Cl_2(\mathbb{Z}_3)$ has $2$ vertices and $0$ edges, giving $\mu(Cl_2(\mathbb{Z}_3)) = 0 \neq 1$).
- **Counterexample**: `Papers.arxiv_2301_09433.counterexample_thm3_2_at_three` (`Papers/arxiv_2301_09433/ErrataCounterexamples.lean`).
- **Amended statements**: `exists_isPerfectMatching_nonzeroCleanGraph_zmod` and `matchingNumber_nonzeroCleanGraph_zmod` (`PerfectMatching.lean`).

### 5. Adjacency side-conditions and intermediate vertex in Lemma 3.1

- **Source location**: `main.tex`, Lemma 3.1 (, lines 229 and 245).
- **Note**: Case 1 states $d(v_i, v_j) = 1$ when "$ef = 0$ or $uv = 1$, $u \neq v, e \neq f$"; for distinct vertices $(e, u) \neq (f, v)$, adjacency holds whenever $ef = 0$ or $uv = 1$ (including $e = f \neq 1$ with $uv = 1$, $u \neq v$). In Case 3 ($ef \neq 0, uv \neq 1, u \neq v, e \neq f$), the proof exhibits $(1 - f, u^{-1})$ as an intermediate vertex, which requires $f \neq 1$; when $f = 1$, $e \neq 1$ and $(1 - e, v^{-1})$ serves instead. Both are handled in `nonzeroCleanGraph_edist_eq_one_iff`, `nonzeroCleanGraph_edist_eq_two_of_ne`, and `nonzeroCleanGraph_dist_cases` (`ConnectivityAndDiameter.lean`).

## Source & Attribution

- **Title**: *On the Clean Graph of a Ring*
- **Author(s)**: Randhir Singh, S. C. Patekar
- **Copyright**: Copyright © 2023 Randhir Singh, S. C. Patekar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.09433 (`arXiv:2301.09433v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all definitions, propositions, lemmas, theorems, corollaries, concrete examples, and table values from `main.tex` (`arXiv:2301.09433v1`) on canonical `Mathlib` and `PaperLib` carriers (`SimpleGraph.cleanGraph`, `SimpleGraph.cleanGraphTwo`, `SimpleGraph.wienerIndex`, `SimpleGraph.matchingNumber`, `Ring.IsCleanRing`, `IsIdempotentElem`, `Units`, `ZMod`, `Nat.totient`, `Nat.primeFactors`):

- **Clean rings and clean graphs** (`Defs.lean`): matching number $\mu(G)$ (`SimpleGraph.matchingNumber`), Wiener index $W(G) \in \mathbb{N}_\infty$ extending `SimpleGraph.wienerIndex`, clean elements and clean rings (`Ring.IsCleanElem`, `Ring.IsCleanRing`; Nicholson, 1977), idempotent and unit subtypes $Id(R)$, $Id(R)^*$, $U'(R)$, $U''(R)$, the clean graph $Cl(R)$ (`SimpleGraph.cleanGraph`), and its nonzero-idempotent induced subgraph $Cl_2(R)$ (`SimpleGraph.cleanGraphTwo`; Habibi et al., 2021).
- **Connectivity, diameter bound, and pairwise distances** (`ConnectivityAndDiameter.lean`): connectivity and diameter upper bound $\mathrm{diam}(Cl_2(R)) \le 3$ (Theorem 2.1, instantiated from `PaperLib.Combinatorics.SimpleGraph.CleanGraph`), together with the exact four-case distance formula in connected $Cl_2(R)$ (Lemma 3.1).
- **Idempotents, self-inverse units, and diameter of $Cl_2(\mathbb{Z}_n)$** (`ZModIdempotents.lean`, `ZModUnitsAndDiameter.lean`, re-exported via `ZModIdempotentsAndUnits.lean`): Chinese Remainder Theorem prime-power decomposition of $\mathbb{Z}_n$, counts $|Id(\mathbb{Z}_n)| = 2^k$ and $|Id(\mathbb{Z}_n)^*| = 2^k - 1$ (Proposition 2.1), exact orthogonal pair count $3^k - 2^{k+1} + 1$ in $Id(\mathbb{Z}_n)^*$, self-inverse unit count $|U'(\mathbb{Z}_n)| \in \{2^k, 2^{k+1}, 2^{k+2}\}$ (Proposition 3.1), and exact diameter $\mathrm{diam}(Cl_2(\mathbb{Z}_n))$ (Proposition 3.2).
- **Wiener index of $Cl_2(\mathbb{Z}_n)$** (`WienerIndex.lean`): exact closed-form formula for $W(Cl_2(\mathbb{Z}_n))$ for all $k \ge 2$ and $\infty$ for prime powers $n = p^\alpha \ge 3$ (Theorem 3.1), prime-product corollaries for $n = pq$ and $n = pqr$ (Corollary 3.1), $W(Cl_2(\mathbb{Z}_{15})) = 492$ (Example 3.1), and all values in Tables 1 and 2.
- **Perfect matching and matching number** (`PerfectMatching.lean`): explicit perfect matching construction following Figures 4–5 and proof that $\mu(Cl_2(\mathbb{Z}_n)) = \frac{\phi(n)(2^k - 1)}{2}$ whenever $n \neq 0$ has $k \ge 2$ distinct prime factors (Theorem 3.2).
- **Boundary counterexamples** (`ErrataCounterexamples.lean` and `## Formalization Notes`): compiling counterexamples on $\mathbb{Z}_2$, $\mathbb{Z}_{30}$, $\mathbb{Z}_{12}/\mathbb{Z}_{20}/\mathbb{Z}_{24}/\mathbb{Z}_{36}$, and $\mathbb{Z}_3$ documenting boundary conditions, $k \ge 3$ coefficients, and Tables 1–2 values.

## Module Structure

| Paper Section / Result | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 2, Definitions 2.1–2.7 | `Papers/arxiv_2301_09433/Defs.lean` | `matchingNumber`, `wienerIndex`, `IsCleanRing`, `cleanGraph`, `nonzeroCleanGraph` |
| Section 2, Theorem 2.1; Section 3, Lemma 3.1 | `Papers/arxiv_2301_09433/ConnectivityAndDiameter.lean` | `nonzeroCleanGraph_ediam_le_three_of_nontrivial_idempotent`, `nonzeroCleanGraph_dist_cases` |
| Section 2, Proposition 2.1 | `Papers/arxiv_2301_09433/ZModIdempotents.lean` | `card_idempotentSub_zmod`, `card_nonzeroIdempotent_zmod`, `card_orthogonal_nonzeroIdempotent_pairs` |
| Section 3, Propositions 3.1–3.2 | `Papers/arxiv_2301_09433/ZModUnitsAndDiameter.lean` | `card_selfInvUnits_zmod`, `ediam_nonzeroCleanGraph_zmod_of_two_le_primeFactors` |
| Section 3, Theorem 3.1, Corollary 3.1, Example 3.1, Tables 1–2 | `Papers/arxiv_2301_09433/WienerIndex.lean` | `wienerIndex_nonzeroCleanGraph_zmod`, `wienerIndex_nonzeroCleanGraph_zmod_mul_two_primes`, `wienerIndex_nonzeroCleanGraph_zmod_fifteen`, `wienerIndex_nonzeroCleanGraph_table1_values`, `wienerIndex_nonzeroCleanGraph_table2_values` |
| Section 3, Theorem 3.2, Figures 4–5 | `Papers/arxiv_2301_09433/PerfectMatching.lean` | `exists_isPerfectMatching_nonzeroCleanGraph_zmod`, `matchingNumber_nonzeroCleanGraph_zmod` |
| Boundary counterexamples | `Papers/arxiv_2301_09433/ErrataCounterexamples.lean` | `counterexample_prop3_2_and_thm3_1_at_two`, `counterexample_thm3_1_at_thirty`, `counterexample_table2_at_twelve_twenty_twentyfour_thirtysix`, `counterexample_thm3_2_at_three` |
| Umbrella re-export | `Papers/arxiv_2301_09433/` | Re-exports all modules in `Papers.arxiv_2301_09433` |
