# Counting Problems in Trees, with Applications to Fixed Points of Cellular Automata (`arXiv:2312.13769`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Volker Turau, *"Counting Problems in Trees, with Applications to Fixed Points of Cellular Automata"* (`arXiv:2312.13769`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

## Source & Attribution

- **Title**: *Counting Problems in Trees, with Applications to Fixed Points of Cellular Automata*
- **Author(s)**: Volker Turau
- **Copyright**: Copyright © 2023 Volker Turau (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.13769 (`arXiv:2312.13769v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** None required by any theorem in this package. Conjecture 1 (`Papers.arxiv_2312_13769.StarLikeMaximizerConjecture`) and Conjecture 2 (`Papers.arxiv_2312_13769.TauFibonacciConjecture`) are formalized as `Prop` definitions.

## Module Structure

All declarations live in `namespace Papers.arxiv_2312_13769` under `Papers/arxiv_2312_13769/`:

| Module | Contents |
| :--- | :--- |
| `Defs.lean` | Update rules ($\mathcal{MIN}$, $\mathcal{MAJ}$), `fixedPoints`, `pureTwoCycles`, `eFix`, `eFixAt`, `ePure`, `highDegEdges`, `leaves`, `innerNodes`, `constituent`, `leafPruned`, `innerCountOfLeafPruned`, `minHighDeg`, extremal families (`genStarGraph`, `treeNDH`, `combTree`), and Conjectures 1–2 |
| `TreeCharacterization.lean` | Turau (2022) edge-subset bijections (`card_fixedPoints_eq_two_mul_card_eFix`, `card_pureTwoCycles_eq_two_mul_card_ePure`) and tree structural lemmas |
| `Constituents.lean` | **Lemma `lem:basic_red`** (`lem_basic_red`) and **Corollary `cor:path`** (`cor_path`, plus `cor_path_counterexample_one`) |
| `TreeDP.lean` | Dynamic-programming counts `wCount` / `wCountUnclamped`, **Lemma `lem:observation`** (`lem_observation`, `lem_observation_pure`), and **Lemma `lem:countFix`** (`wCountUnclamped_join_edge`, `lem_countFix_le`, `lem_countFix_counterexample`) |
| `Algorithm.lean` | Computable **Algorithm 1 (`fig:algo`)** in `Cslib.Algorithms.Lean.TimeM ℕ` (`countFixedPointsM`, `countPureTwoCyclesM`) and **Theorem 1 (`theo:1`)** (`theorem1_counting_algorithm`) |
| `StarLikeTrees.lean` | `spiderBinomSum` API and **Lemma `lem:star`** (`lem_star`, `card_eFix_of_forall_ne_degree_le_two`, plus `lem_star_literal_counterexample`) |
| `FixedPointUpper.lean` | **Lemmas `lem:firstBoundF`, `cor:star`, `lem:genStar`, `lem:rem`, `lem:3path`, and `lem:count_fix`** |
| `FixedPointBounds.lean` | **Lemma `lem:lower1`** (`lem_lower1`, `lem_lower1_real`), diameter bound (`fib_diam_le_card_eFix`), and **Theorem 2 (`theo:2`)** (`theorem2_fixedPoint_bounds`) |
| `FixedPointSpecial.lean` | **Lemmas `lem:fib1`** (with `lem_fib1_counterexample`), **`lem:nDh`, `lem:tnD`, `lem:special1`, and `lem:fix_sharp`** |
| `PureCycleReduction.lean` | **Lemmas `lem:remPure`, `lem:pureT2`**, canonical $T^2$ (`degTwoReduced`), **`lem:Fib_rel`, and `lem:Fib_sum`** |
| `PureCycleBounds.lean` | Core Fibonacci upper bound (`card_ePure_le_fib_half`, proved directly via leaf-attached reduction, `fib_add_eq`, and `spiderBinomSum_le_fib`) and **Theorem 3 (`theo:3`)** (`theorem3_pureTwoCycle_bounds`) |
| `PureCycleSpecial.lean` | **Lemmas `lem:pureDiam`** (with `combTree` sharpness), large-$\Delta$ pure 2-cycle lemma (with `pureStarGraph` sharpness), and **`lem:pureB3`** (`lem_pureB3`, `lem_pureB3_real`) |
| `Witnesses.lean` | Non-degenerate joint-hypothesis witnesses for Theorems 1–3, special cases, and the Appendix A worked example (`appendixATree`, $|\mathcal{F}_{\mathcal{M}}(T)| = 62$) |

## Claim-by-Claim Mapping

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2312_13769` |
| :--- | :--- |
| Theorem 1 (`theo:1`, `main.tex:168-172`) & Algorithm 1 (`fig:algo`, `main.tex:612-635`) | `countFixedPointsM`, `countPureTwoCyclesM`, `theorem1_counting_algorithm` |
| Theorem 2 (`theo:2`, `main.tex:180-185`) | `theorem2_fixedPoint_bounds` |
| Theorem 3 (`theo:3`, `main.tex:190-194`) | `theorem3_pureTwoCycle_bounds`, `card_ePure_le_fib_half` |
| Turau (2022) Theorem 1 & Theorem 4 (`main.tex:374-409`) | `card_fixedPoints_eq_two_mul_card_eFix`, `card_pureTwoCycles_eq_two_mul_card_ePure` |
| Lemma `lem:basic_red` (`main.tex:448-453`) | `lem_basic_red` |
| Corollary `cor:path` (`main.tex:486-489`) | `cor_path` (repaired for $n \ge 2$), `cor_path_counterexample_one` |
| Lemma `lem:observation` (`main.tex:556-558`) | `lem_observation`, `lem_observation_pure` |
| Lemma `lem:countFix` (`main.tex:561-569`) | `wCountUnclamped_join_edge`, `lem_countFix_first_unclamped`, `lem_countFix_le`, `lem_countFix_counterexample` |
| Lemma `lem:firstBoundF` (`main.tex:663-665`) | `lem_firstBoundF` |
| Lemma `lem:star` (`main.tex:695-702`) | `lem_star` (repaired on `leaves G`), `card_eFix_of_forall_ne_degree_le_two`, `lem_star_literal_counterexample` |
| Corollary `cor:star` (`main.tex:728-732`) | `cor_star` |
| Lemma `lem:genStar` (`main.tex:737-740`) | `lem_genStar` |
| Lemma `lem:rem` (`main.tex:763-768`) | `lem_rem` |
| Lemma `lem:3path` (`main.tex:778-782`) | `lem_3path` |
| Lemma `lem:count_fix` (`main.tex:790-793`) | `lem_count_fix` |
| Lemma `lem:lower1` (`main.tex:838-842`) | `lem_lower1`, `lem_lower1_real` |
| Diameter lower bound (`main.tex:851-853`) | `fib_diam_le_card_eFix` |
| Lemma `lem:nDh` (`main.tex:871-873`) | `lem_nDh` |
| Lemma `lem:tnD` (`main.tex:887-895`) | `lem_tnD` |
| Lemma `lem:fib1` (`main.tex:902-905`) | `lem_fib1` (repaired), `lem_fib1_counterexample` |
| Conjecture 1 (`main.tex:933-937`) | `StarLikeMaximizerConjecture` |
| Lemma `lem:special1` (`main.tex:988-991`) | `lem_special1` |
| Lemma `lem:fix_sharp` (`main.tex:1018-1023`) | `lem_fix_sharp` |
| Conjecture 2 (`main.tex:1065-1068`) | `TauFibonacciConjecture` |
| Lemma `lem:remPure` (`main.tex:1116-1121`) | `lem_remPure` |
| Lemma `lem:pureT2` (`main.tex:1140-1142`) | `degTwoReduced`, `isTree_degTwoReduced`, `degree_degTwoReduced`, `lem_pureT2` |
| Lemma `lem:Fib_rel` (`main.tex:1213-1217`) | `lem_Fib_rel` |
| Lemma `lem:Fib_sum` (`main.tex:1236-1240`) | `lem_Fib_sum` |
| Lemma `lem:pureDiam` (`main.tex:1254-1257`) | `lem_pureDiam`, `lem_pureDiam_sharp`, `card_pureTwoCycles_combTree_even` |
| Unlabeled large-$\Delta$ Lemma (`main.tex:1281-1286`) | `lem_pure_large_maxDegree`, `lem_pure_large_maxDegree_sharp` |
| Lemma `lem:pureB3` (`main.tex:1302-1305`) | `lem_pureB3`, `lem_pureB3_real` |
| Appendix A worked example (`app:exec1`, `main.tex:1371-1478`) | `appendixATree`, `appendixA_theorem1_witness` |

## Formalization Notes

During formalization of `arXiv:2312.13769`, four local statements in `main.tex` required minor side-condition refinements to hold literally; all main theorems (Theorems 1, 2, and 3) hold unconditionally as stated. Each note below pairs a compiling counterexample theorem (proved under standard Lean axioms) with its sharp repaired statement:

1. **Corollary `cor:path` (`main.tex:486-489`, `arXiv:2312.13769`) — base case $n = 1$:**
   The text states $|E_{fix}(P_n)| = \mathbb{F}_{n - 1}$ for a path $P_n$ on $n$ nodes. For $n = 1$, $P_1$ has no edges so $E_{fix}(P_1) = \{\emptyset\}$ has cardinality $1$, whereas $\mathbb{F}_0 = 0$ (`Papers.arxiv_2312_13769.cor_path_counterexample_one`). The formula holds for every $n \ge 2$ (`Papers.arxiv_2312_13769.cor_path`).

2. **Lemma `lem:countFix` (`main.tex:561-569`, `arXiv:2312.13769`) — clamped vs. unclamped DP parameter $b$:**
   Under the literal clamped definition $w(S, b)$ (`wCount`), where edges incident to the root $r$ are bounded by $\min(b, b_r)$, the recurrence $w(T_k, b) = w(T_{k - 1}, b) w(S_k, b_k) + w(T_{k - 1}, b - 1) w(S_k, b_k - 1)$ can fail when $b > b_i$: `Papers.arxiv_2312_13769.lem_countFix_counterexample` exhibits the 3-vertex reduced tree $H = P_3$ with uniform capacity $b_v = 1$, $A = \{0, 1\}$, $B = \{2\}$, $i = 1$, $k = 2$, where at $b = 2 > b_i = 1$ the left-hand side equals $3$ while the right-hand side equals $4$. The recurrence holds verbatim for all $b \le b_i$ under the clamped count (`Papers.arxiv_2312_13769.lem_countFix_le`) and for all $b \in \mathbb{Z}$ under the unclamped count `wCountUnclamped` (`Papers.arxiv_2312_13769.wCountUnclamped_join_edge`, `Papers.arxiv_2312_13769.lem_countFix_first_unclamped`), which suffices for Algorithm 1 and Theorem 1 (`Papers.arxiv_2312_13769.theorem1_counting_algorithm`).

3. **Lemma `lem:star` (`main.tex:695-702`, `arXiv:2312.13769`) — leaf-distance vs. all-node-distance product:**
   The text states the product over all nodes $u \in V \setminus \{v\}$ rather than over the leaves of the star-like tree. When any arm has length at least $2$, internal vertices on that arm contribute extra factors: `Papers.arxiv_2312_13769.lem_star_literal_counterexample` verifies that on $T_{6, 4, 1}$ (`treeNDH 6 4 1`, unique high-degree vertex `v = 1`), $|E_{fix}(T)| = 3$ while the literal all-node formula evaluates to $5$. Restricting the product to `leaves G` gives the exact identity (`Papers.arxiv_2312_13769.lem_star`), matching `cor:star`, `lem:genStar`, and `lem:nDh`.

4. **Lemma `lem:fib1` (`main.tex:902-905`, `arXiv:2312.13769`) — odd $c$ with $2 x + 1 \ge c$:**
   The text asserts for $0 < x < c$ that $\mathbb{F}_{x + 1} \mathbb{F}_{c - x - 1} < \mathbb{F}_x \mathbb{F}_{c - x}$ when $x$ is odd and $\mathbb{F}_x \mathbb{F}_{c - x} < \mathbb{F}_{x + 1} \mathbb{F}_{c - x - 1}$ when $x$ is even. When $c$ is odd and $2 x + 1 \ge c$, the d'Ocagne sign term $(-1)^{x + 1} \mathbb{F}_{c - (2 x + 1)}$ vanishes (at $2 x + 1 = c$) or reverses sign (for $2 x + 1 > c$): `Papers.arxiv_2312_13769.lem_fib1_counterexample` verifies that at $c = 3$, odd $x = 1$ gives equality $\mathbb{F}_2 \mathbb{F}_1 = 1 = \mathbb{F}_1 \mathbb{F}_2$, while even $x = 2$ reverses the inequality ($\mathbb{F}_2 \mathbb{F}_1 = 1 > 0 = \mathbb{F}_3 \mathbb{F}_0$). Under the exact side condition `2 * x + 1 < c ∨ Even c` (`Papers.arxiv_2312_13769.lem_fib1`), both strict inequalities hold and imply Lemma `lem:tnD` (`Papers.arxiv_2312_13769.lem_tnD`).
