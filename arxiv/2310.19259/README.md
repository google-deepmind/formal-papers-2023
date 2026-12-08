# Distance Spectral Conditions for $ID$-Factor-Critical and Fractional $[a, b]$-Factor of Graphs (`arXiv:2310.19259`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Tingyan Ma and Ligong Wang's paper on distance spectral radius and distance signless Laplacian spectral radius conditions for $ID$-factor-critical graphs, fractional $[a, b]$-factors, fractional $[a, b]$-deleted graphs, and $k$-factors. All eleven background lemmas and all six direct spectral factor conditions (Theorems 4.5–4.7(i)–(ii)) are proved under standard Lean axioms, whereas Theorem 3.1 and the six complement spectral bounds (Theorems 4.5–4.7(iii)–(iv)) do not hold as stated and are formally refuted on connected counterexamples (with a sharp repaired spectral bound proved for $ID$-factor-criticality); see [Formalization Notes](#formalization-notes).

## Formalization Notes

Notes on statement discrepancies identified while formalizing Tingyan Ma and Ligong Wang, *"Distance spectral conditions for $ID$-factor-critical and fractional $[a, b]$-factor of graphs"* (`main.tex`, `arXiv:2310.19259`, submitted 2023-10-30). Every counterexample and amended theorem cited below compiles under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Hall's $1$-Factor Lemma (`main.tex:67`, )

- **Source wording**: States Hall's condition as "$|N(S)| \ge |S|$ for all $S \subseteq X$", referring to a subset $X$ that is not introduced in the lemma, while implicitly taking $(A, B)$ to partition the full vertex set $V(G)$.
- **Formalization**: Amended in `hall_perfectMatching_iff` (`BackgroundAndIDCritical.lean`) with explicit bipartition cover $A \cup B = V$ and $S \subseteq A$.

### 2. Equitable Quotient Spectral Radius (`main.tex:112`, )

- **Source wording**: For a real symmetric, nonnegative, irreducible matrix $M$ with equitable quotient $R(M)$, the concluding identity is printed as $\lambda_1(D(G)) = \lambda_1(R(M))$ rather than $\lambda_1(M) = \lambda_1(R(M))$ (and implicitly requires nonempty partition blocks so the quotient map $\pi$ is surjective).
- **Counterexample**: `le4_literal_counterexample` (`BackgroundAndIDCritical.lean`) exhibits $G = K_2$ ($\lambda_1(D(G)) = 1$) and $M = 2\, D(K_2)$ (real symmetric, nonnegative, irreducible) with one-block equitable quotient $R(M) = (2)$ ($\lambda_1(R(M)) = 2 = \lambda_1(M) \ne \lambda_1(D(G))$).
- **Formalized statement**: `equitableQuotient_isRoot_and_spectralRadius` proves that for any surjective equitable partition $\pi$ of a real symmetric matrix $M$, every root of $R(M)$'s characteristic polynomial is a root of $M$'s, and when $M$ is entrywise nonnegative, $\sup \{\mu \in \mathbb{R} \mid \chi_{R(M)}(\mu) = 0\} = \rho(M)$.

### 3. Lin–Zhang Clique-Join Minimization (`main.tex:122`, )

- **Source wording**: The left-hand side of the inequality prints the disjoint union $K_s + (K_{n_1} + K_{n_2} + \dots + K_{n_p})$ instead of the join $K_s \vee (K_{n_1} + K_{n_2} + \dots + K_{n_p})$ (as in Lin and Zhang, *Discrete Appl. Math.* 289 (2021) 139–147).
- **Counterexample**: Under standard finite shortest-path distance matrices (zero on unreachable pairs, while mathematically a disconnected graph has infinite off-component distances), `le6_literal_disjointUnion_counterexample` (`BackgroundAndIDCritical.lean`) exhibits $p = 2$, $s = 1$, $n = 3$, $n_1 = n_2 = 1$: the disjoint union $K_1 + (K_1 + K_1) = \overline{K}_3$ is edgeless with $\lambda_1(D(\overline{K}_3)) = 0$, whereas $\lambda_1(D(K_1 \vee (K_1 + I_1))) > 0$.
- **Formalized statement**: `distMatrixSpectralRadius_joinCliqueUnion_ge` establishes $\lambda_1(D(K_s \vee (K_{n-s-p+1} + I_{p-1}))) \le \lambda_1(D(K_s \vee (K_{n_1} + \dots + K_{n_p})))$ for all $p \ge 2$, $s \ge 1$, $n_i \ge 1$ with $\sum_{i=1}^p n_i = n - s$.

### 4. Distance Spectral Condition for $ID$-Factor-Criticality (`main.tex:131`, Theorem 3.1, )

- **Note**: In the proof of Theorem 3.1 (, `main.tex:137`), an arbitrary non-$ID$-factor-critical graph yields an independent set $I$ with $|I| \equiv n \pmod{2}$ and a subset $S \subseteq V(G) - I$ satisfying $o(G - I - S) \ge |S| + 2$; the proof identifies $|I|$ with the fixed theorem parameter $r$ and writes at `main.tex:144` "$n = s + r + \sum_{i=1}^{s+2} n_i \ge 2s + r + 2 \ge 7r + 4$" and "$s \ge 3r + 1$", reversing the direction of the inequality between $n \ge 2s + r + 2$ and $n \ge 7r + 4$ and omitting the cases $0 \le s < r$ and $r < s \le 3r$.
- **Counterexample**: `Papers.arxiv_2310_19259.th1_counterexample` (and its `Fin n` formulation `Papers.arxiv_2310_19259.th1_literal_disproof`, `BackgroundAndIDCritical.lean`) sets $r = 1$, $n = 11 = 7r + 4$, and $G = I_1 \vee (K_9 + K_1)$ (`s = 0`). Then $G$ is connected of order $11$, satisfies $\lambda_1(D(G)) \le 25/2 < 140/11 \le \lambda_1(D(I_1 \vee K_1 \vee (K_7 + I_2)))$ (hence is not isomorphic to the candidate extremal graph), yet $G - I_1 = K_9 + K_1$ has an isolated vertex, so $G$ is not $ID$-factor-critical. (The standing hypotheses of Theorem 3.1 are non-vacuously realized on the non-complete connected graph $K_{11} - e$ in `Papers.arxiv_2310_19259.th1_hypotheses_nonvacuous`.)
- **Amended sharp theorem**: `idFactorCritical_of_card_edgeFinset_ge` shows that every finite graph on $n \ge 3$ vertices with $e(G) \ge \binom{n-1}{2} + 2$ is $ID$-factor-critical, and `Papers.arxiv_2310_19259.idFactorCritical_of_distMatrixSpectralRadius_lt` proves that every connected graph $G$ on $n \ge 3$ vertices satisfying $\lambda_1(D(G)) < n + 1 - 4/n$ is $ID$-factor-critical. Sharpness is witnessed on the $4$-cycle $C_4$ (`Papers.arxiv_2310_19259.idFactorCritical_of_distMatrixSpectralRadius_lt_sharpness`), which is connected with $\lambda_1(D(C_4)) = 4 = 4 + 1 - 4/4$ and is not $ID$-factor-critical.
- **Downstream dependents**: none (all remaining sections of `main.tex` are logically independent of Theorem 3.1 and are proved in full).

### 5. Missing Maximum Notation (`main.tex:202`  and `main.tex:270` )

- **Source wording**: Writes "$b \ge \{a, 3\}$" and "$n \ge \{a + 2, 7\}$", omitting `\max`.
- **Formalization**: Formalized in `fractionalABDeleted_of_card_edgeFinset_ge`, `fractionalABDeleted_of_distMatrixSpectralRadius_le`, and `fractionalABDeleted_of_distSignlessLapSpectralRadius_le` with `max a 3 ≤ b` and `max (a + 2) 7 ≤ |V|`.

### 6. Complement Spectral Bounds (`main.tex:227`, `main.tex:228`, `main.tex:274`, `main.tex:275`, `main.tex:284`, `main.tex:285`)

- **Note**:
  1. In the derivations (`main.tex:250`, `main.tex:263`), rearranging $2n - 2 - 2e(\overline{G})/n \le 2n - 4 + (a+3)/n$ yields the lower bound $e(\overline{G}) \ge n - (a+3)/2$ rather than $e(\overline{G}) \le (2n - a - 3)/2$, and rearranging $2(n-1) + 4e(G)/n \le 4n - 8 + (2a+6)/n$ yields the upper bound $e(G) \le \binom{n-1}{2} + \frac{a+1}{2}$ rather than the lower bound needed for factor existence.
  2. Moreover, for any $a \ge 1$, the density condition $e(G) \ge \binom{n-1}{2} + \frac{a+1}{2}$ is equivalent to $e(\overline{G}) \le n - 1 - \frac{a+1}{2} \le n - 2$, which forces $\overline{G}$ to be disconnected (`complement_edge_obstruction` in `ComplementDisproofs.lean`).
- **Counterexamples**: Let `bipMinusThree n` be the complete bipartite graph between $\{0, 1, 2\}$ and $\{3, \dots, n - 1\}$ with the matching $\{(0, 3), (1, 4), (2, 5)\}$ deleted. Both $G$ and $\overline{G}$ are connected ($\overline{G}$ has diameter $2$ and maximum transmission at most $2n - 5$).
  - Theorem 4.5(iii)–(iv) (, `main.tex:227`, `main.tex:228`) at $n = 12$ (`a = b = 1`, $\delta(G) = 2$): $\lambda_1(D(\overline{G})) \le 19 < 20 + 4/12$ and $\mu_1(D^Q(\overline{G})) \le 38 < 40 + 8/12$, yet $G$ has no fractional $[1, 1]$-factor (`Papers.arxiv_2310_19259.th2_part_iii_counterexample`, `Papers.arxiv_2310_19259.th2_part_iv_counterexample`).
  - Theorem 4.7(iii)–(iv) (, `main.tex:284`, `main.tex:285`) at $n = 12$ (`k = 1`, $1 \cdot 12$ even, $\delta(G) = 2$): $\lambda_1(D(\overline{G})) \le 19 < 20 + 4/12$ and $\mu_1(D^Q(\overline{G})) \le 38 < 40 + 8/12$, yet $G$ has no $1$-factor (`Papers.arxiv_2310_19259.th4_part_iii_counterexample`, `Papers.arxiv_2310_19259.th4_part_iv_counterexample`).
  - Theorem 4.6(iii)–(iv) (, `main.tex:274`, `main.tex:275`) at $n = 13$ (`a = 1`, `b = 3`, $\delta(G) = 2 \ge a + 1$): $\lambda_1(D(\overline{G})) \le 21 < 22 + 5/13$ and $\mu_1(D^Q(\overline{G})) \le 42 < 44 + 10/13$, yet $G$ is not fractional $[1, 3]$-deleted (`Papers.arxiv_2310_19259.th3_part_iii_counterexample`, `Papers.arxiv_2310_19259.th3_part_iv_counterexample`).
- **Downstream dependents**: none.
- **Amended statements**: Parts (i)–(ii) on the graph $G$ itself are proved with the tacit connectedness hypothesis `G.Connected` in `SpectralFactors.lean`, and the valid complement lower bounds (`distMatrixSpectralRadius_compl_lower_bound`, `distSignlessLapSpectralRadius_compl_lower_bound`) and resulting upper bounds on $e(G)$ are recorded in `ComplementDisproofs.lean`.

## Source & Attribution

- **Title**: *Distance spectral conditions for $ID$-factor-critical and fractional $[a, b]$-factor of graphs*
- **Author(s)**: Tingyan Ma, Ligong Wang
- **Copyright**: Copyright © 2023 Tingyan Ma, Ligong Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.19259 (`arXiv:2310.19259v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (including [Formalization Notes](#formalization-notes)) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized theorems, amended statements, counterexamples, and non-vacuity checks are proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2310_19259`, with zero extra axioms and zero `sorry`s.

Because staged provenance records `arXiv:2310.19259` (submitted `2023-10-30`, `main.tex`, `\end{document}` at line 348) without an explicit `vN` version suffix, all references cite unversioned `arXiv:2310.19259` rather than guessing a version tag. Summarizing the mathematical outcome:

- **Background factor and spectral lemmas** (, –): all eleven lemmas are proved under standard Lean axioms (, , , and  in amended forms, accompanied by compiling counterexamples for the literal wording of  and ).
- **Direct spectral conditions for factors** ((i)–(ii), (i)–(ii), (i)–(ii)): all six direct distance spectral radius and distance signless Laplacian spectral radius theorems hold and are proved with the paper's tacit graph-connectedness hypothesis `G.Connected`. Notably, (i)–(ii) hold without an `Even (n * a)` parity condition when `a = b`, proved via a dichotomy between strict Wiener/spectral-radius slack and regular diameter-`≤ 2` graphs.
- **Refuted statements** (, (iii)–(iv), (iii)–(iv), (iii)–(iv)): these seven claims do not hold as stated under all standing hypotheses and are formally refuted under standard Lean axioms on genuine connected graphs (`I₁ ∨ (K₉ + K₁)` on 11 vertices for , and the connected-complement bipartite graphs `bipMinusThree 12` and `bipMinusThree 13` for the six complement spectral bounds). For , a sharp repaired distance spectral radius bound `ρ_D(G) < n + 1 - 4 / n` (`n ≥ 3`) is also proved together with its equality witness `C₄`. See [Formalization Notes](#formalization-notes) for full details.

## Module Structure & Source Correspondence

| Module | Source Labels | Content |
|:--- |:--- |:--- |
| [Papers/arxiv_2310_19259/](Papers/arxiv_2310_19259/) | — | Public umbrella module re-exporting all formalizations |
| [BackgroundAndIDCritical.lean](Papers/arxiv_2310_19259/BackgroundAndIDCritical.lean) | , –,  | Hall/Tutte/$ID$-critical criteria, equitable quotients, Lin–Zhang lemmas,  refutation & sharp amended bound `ρ_D(G) < n + 1 - 4/n` |
| [EdgeCountFactors.lean](Papers/arxiv_2310_19259/EdgeCountFactors.lean) | – | Edge-count criteria for fractional `[a, b]`-factors, fractional `[a, b]`-deleted graphs, `k`-factors, and Xing–Zhou–Li's bound on `μ₁(D^Q(G))` |
| [ComplementDisproofs.lean](Papers/arxiv_2310_19259/ComplementDisproofs.lean) | (iii)–(iv), (iii)–(iv), (iii)–(iv) | Complement edge obstruction, true complement spectral lower bounds, `bipMinusThree` family, and six counterexamples |
| [SpectralFactors.lean](Papers/arxiv_2310_19259/SpectralFactors.lean) | (i)–(ii), (i)–(ii), (i)–(ii) | Direct distance spectral and distance signless Laplacian conditions for fractional `[a, b]`-factors, deleted graphs, and `k`-factors, plus non-complete witnesses |

### Upstream Reusable Library Modules

The formalization builds directly on canonical graph, factor, and matrix-spectrum APIs in `Mathlib`, `TauCeti`, and `PaperLib`, including:
- `PaperLib.Combinatorics.DistanceSpectrum.SpectralRadius` (Wiener index, distance spectral radius, Perron vectors, Xing–Zhou–Li lower bound, Lin–Zhang edge-deletion and clique-join monotonicity)
- `PaperLib.Combinatorics.GraphFactor.FractionalFactor` (`IsIDFactorCritical`, `HasFractionalABFactor`, `IsFractionalABDeleted`, Anstee's theorem, Tutte's fractional `1`-factor criterion)
- `PaperLib.Combinatorics.GraphFactor.KFactor` (`HasKFactor`, `oddKTutteCount`, Tutte's `k`-factor criterion)
- `PaperLib.LinearAlgebra.Matrix.EquitablePartition` (`Matrix.IsEquitablePartition`, quotient characteristic polynomials and maximal eigenvalues)
- `PaperLib.Combinatorics.ExtremalGraphTheory.CliqueJoin` (`joinCliqueUnion`, `extremalJoinClique`)
