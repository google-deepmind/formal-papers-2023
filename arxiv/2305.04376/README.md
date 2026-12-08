# A New Upper Bound on the Maximal Error Resilience of Interactive Error-Correcting Codes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Meghal Gupta and Rachel Yun Zhang, *"A New Upper Bound on the Maximal Error Resilience of Interactive Error-Correcting Codes"* (`arXiv:2305.04376v1`).

## Source & Attribution

- **Title**: *A New Upper Bound on the Maximal Error Resilience of Interactive Error-Correcting Codes*
- **Author(s)**: Meghal Gupta, Rachel Yun Zhang
- **Copyright**: Copyright © 2023 Meghal Gupta, Rachel Yun Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.04376 (`arXiv:2305.04376v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

The formalization establishes the paper's main impossibility theorem unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2305_04376`: for sufficiently small $\varepsilon > 0$ and sufficiently large input length $k$, no non-adaptive binary interactive error-correcting code ($\mathsf{iECC}$) for $x \in \{0, 1\}^k$ is resilient to a $13 / 47 + \varepsilon$ fraction of adversarial bit flips (even with randomized decoding succeeding with probability strictly greater than $1 / 2$).

### Module Structure

- `Papers/arxiv_2305_04376/`: top-level umbrella module exporting all submodules.
- `Papers/arxiv_2305_04376/Defs.lean`: non-adaptive binary interactive protocols (`InteractiveProtocol`, fixing deterministic `aliceSend` and deterministic `bobSend` functions of the transcript prefix), online adversaries (`OnlineAdversary`), execution semantics (`run`, `transcript`, `bobView`, `corruptions`), interactive error-correcting codes (`IECC`, pairing an `InteractiveProtocol` with randomized `PMF` decoding; `IsResilientGtHalf`, `IsErrorResilient`, `IsFamilyErrorResilient`), and two-section protocol splitting (`splitFirst`, `splitSecond`, `concatAdversary`).
- `Papers/arxiv_2305_04376/Preliminaries.lean`: Plotkin bound (`exists_hammingDist_le_plotkin`), Turán edge lower bound via Mathlib's `SimpleGraph.card_edgeFinset_le_turan` (`exists_isNIndepSet_of_card_edgeFinset_lt_turan`, `card_close_pairs_ge`), unconditional triangle supersaturation via Turán + Cauchy–Schwarz (`exists_isNIndepSet_of_triangles_lt`, `card_close_triples_ge`), Ramsey bound via `CslibFrontier.Foundations.Combinatorics.SimpleGraph.Ramsey.Basic` (`ramsey_bound`), and adaptive Hoeffding concentration via `CslibFrontier.Probability.Concentration` and `CslibFrontier.Probability.PMF.UniformBridge` (`card_causal_hammingDist_gt_le_exp`).
- `Papers/arxiv_2305_04376/Attack1.lean`: Section 4.1 majority-transcript attack (`exists_attack_one_third`, `attack1_succeeds`).
- `Papers/arxiv_2305_04376/Attack2.lean`: Section 4.2 causal center construction (`causalCenter3`, `claim14_max_dist_le`), repaired Section-1 triple confusion (`exists_attack_quarter_half`), and `attack2_succeeds`.
- `Papers/arxiv_2305_04376/Attack3.lean`: Section 4.3 Ramsey clique extraction (`exists_close_uncorrupted_subset`), repaired asymmetric advice-independent attack (`exists_attack_half_zero`, `exists_attack_half_zero_with_advice`), and `attack3_succeeds`.
- `Papers/arxiv_2305_04376/MainTheorem.lean`: Section 4.4 convex-combination inequality (`ineq_thirteen_forty_seven`), Theorem `thm:13/47` (`not_isResilientGtHalf_thirteen_forty_seven`), the Main Result (`main_impossibility_bound`), family-level corollary (`not_isFamilyErrorResilient_thirteen_forty_seven`), and an unconditional non-degenerate interactive `iECC` witness (`alternatingEchoIECC`, `exists_nondegenerate_interactive_iecc`).
- `Papers/arxiv_2305_04376/Counterexamples.lean`: compiling counterexamples witnessing the seven preliminary/intermediate literal-statement notes below.

### Upstream Declarations Reused

- **Mathlib**: `hammingDist`, `hammingDist_triangle`, `PMF`, `PMF.pure`, `SimpleGraph`, `SimpleGraph.IsNClique`, `SimpleGraph.IsNIndepSet`, `SimpleGraph.IndepSetFree`, `SimpleGraph.card_edgeFinset_le_turan`, `SimpleGraph.sum_degrees_eq_twice_card_edges`, `Real.exp_one_lt_d9`.
- **Cslib / CslibFrontier**: `SimpleGraph.ramseyNumber`, `SimpleGraph.ramseyNumber_succ_succ_le`, `SimpleGraph.ramseyNumber_comm`, `SimpleGraph.exists_isNClique_or_isNIndepSet`, `Cslib.Probability.PMF.pi_sum_ge_mean_add_card_mul`, `Cslib.Probability.PMF.card_filter_pi_le_of_toOuterMeasure_le`.

## Formalization Notes

**Protocol model.** In `Papers/arxiv_2305_04376/Defs.lean`, `InteractiveProtocol` fixes deterministic message-sending functions `aliceSend` and `bobSend` (each depending only on the party's input and prior received bits), while `IECC` allows randomized (`PMF`) decoding by Bob from his view of the transcript (`bobView`).

The main impossibility theorems (`thm:13/47` and the Main Result) and all three end-to-end attack bounds (`lem:attack1`, `lem:attack2`, `lem:attack3`, together with `lem:ineq`, `lem:13`, `claim:14`, `lem:clique-dist-12`, and `thm:ramsey`) are formalized faithfully and unmodified. Seven preliminary or intermediate statements in `arXiv:2305.04376v1` require sharpened side conditions or quantitatively adjusted bounds compared to their literal printed statements; each is documented with a compiling counterexample in `Counterexamples.lean` and a sharp repair used downstream:

1. **Theorem `thm:shearer` (`main.tex:395`, `arXiv:2305.04376`)**: The literal statement claims that any $n$-vertex graph with at most $\delta n^3$ triangles contains an independent set of size at least $1 / (4 \delta)$ for all sufficiently small $\delta > 0$. As witnessed by `counterexample_thm_shearer`, a disjoint union of $r$ cliques of equal size $m$ ($n = r m$) with $\delta = 1 / (6 r^2)$ has at most $\delta n^3$ triangles for arbitrarily large $n$, while its independence number is $r < 3 r^2 / 2 = 1 / (4 \delta)$. The formalized repair `exists_isNIndepSet_of_triangles_lt` (proved unconditionally via Turán's theorem and Cauchy–Schwarz) shows that for $r \ge 2$ and $n \ge 3 r^2$, fewer than $n^3 / (24 r^3)$ triangles forces an independent set of size $r + 1$.
2. **Corollary `cor:shearer` (`main.tex:399`, `arXiv:2305.04376`)**: Because it invokes `thm:shearer` with $\delta = \varepsilon / 4$, the literal statement claims at least $\varepsilon K^3 / 4$ close unordered triples for all small $\varepsilon > 0$ and all $K$. As witnessed by `counterexample_cor_shearer`, blowing up the $M = 2^r$ codewords of a punctured Hadamard code of length $M - 1$ into $m$-fold copies ($K = M m$, $\varepsilon = 1 / (2 M)$) yields at most $(2 / 3) \varepsilon^2 K^3 < \varepsilon K^3 / 4$ close triples for arbitrarily small $\varepsilon$ and arbitrarily large $K$. The repair `card_close_triples_ge` proves at least $\varepsilon^3 K^3 / 6$ close triples whenever $0 < \varepsilon \le 1 / 10$ and $K \ge 2 / \varepsilon^2$, which suffices for `lem:14-12` under the paper's existing protocol length threshold.
3. **Theorem `thm:turan` (`main.tex:407`, `arXiv:2305.04376`)**: The literal statement omits a vertex-count lower bound on $n$. As witnessed by `counterexample_thm_turan`, the disjoint union $K_2 \sqcup K_2$ on $n = 4$ vertices has $2 < 4^2 / (2 \cdot 3)$ edges yet no independent set of size $m = 3$. The sharp repair `exists_isNIndepSet_of_card_edgeFinset_lt_turan` adds the exact necessary condition $n \ge m (m - 1)$ (for $m \ge 2$).
4. **Corollary `cor:turan` (`main.tex:411`, `arXiv:2305.04376`)**: Inheriting the omitted size condition from `thm:turan`, the literal statement claims at least $\varepsilon K^2 / 2$ close pairs without a lower bound on $K$. As witnessed by `counterexample_cor_turan`, the punctured Hadamard code of size $K = 2^r$ at $\varepsilon = 1 / (2 K)$ has $0 < \varepsilon K^2 / 2$ close pairs. The repair `card_close_pairs_ge` establishes at least $\varepsilon K^2 / 2$ close pairs for $0 < \varepsilon \le 1 / 4$ and $K \ge 3 / \varepsilon$.
5. **Lemma `lem:14-12` (`main.tex:489`, `arXiv:2305.04376`)**: The literal hypothesis $K > (4 / \varepsilon)^{1 / 3}$ is too small to guarantee a close triple. As witnessed by `counterexample_lem_14_12`, for $\varepsilon = 1 / 100$, $K = 8 > 400^{1 / 3}$, $B = 0$, and $A = 7 \cdot 10^7$, the repeated length-$7$ simplex code forces every triple and every target transcript $T$ to incur at least $(2 / 7) A > (1 / 4 + 3 \varepsilon / 2) A + 1$ corruptions on at least one of the three inputs. The repair `exists_attack_quarter_half` requires $K \ge 2 / \varepsilon^2$ (matching `cor:shearer` and easily satisfied in Attack 2 since $K = 2^k$) and preserves the exact corruption bound $(1 / 4 + 3 \varepsilon / 2) A + (1 / 2 + \varepsilon) B + 1$ even under the sharper length threshold $A + B > 3 \log(1 / \varepsilon) / (2 \varepsilon^3)$.
6. **Lemma `lem:big-set` (`main.tex:609`, `arXiv:2305.04376`)**: The literal hypothesis allows arbitrary $\varepsilon > 0$, which fails when $\varepsilon > 1$: as witnessed by `counterexample_lem_big_set`, at $\varepsilon = 2$ and $K = 4$ we have $K^\varepsilon - 1 / \varepsilon = 15.5 > 4$. The repair `exists_close_uncorrupted_subset` adds the hypothesis $\varepsilon \le 1$, which is always satisfied in Attack 3.
7. **Lemma `lem:12-0` (`main.tex:617`, `arXiv:2305.04376`)**: Two literal issues arise. First, as witnessed by `counterexample_lem_12_0_small_K`, the size hypothesis $K' > \sqrt{2 / \varepsilon}$ is too small (at $\varepsilon = 1 / 100$, $K' = 16 > \sqrt{200}$, $B = 0$, $A = 15 \cdot 10^6$, the repeated length-$15$ Hadamard code has pairwise distance $(8 / 15) A > (1 / 2 + 2 \varepsilon) A$). Second, as witnessed by `counterexample_lem_12_0_small_B`, even for $K' = 4096 > 3 / \varepsilon$ ($\varepsilon = 1 / 1000$, $B = 1$, $A = 254 \cdot 10^8$), when $B \le \varepsilon (A + B)$ Bob's 1-bit advice $\alpha$ can force zero corruptions on $x_2$ under the literal bound $(1 / 2 + \varepsilon) B < 1$, which in turn forces $(64 / 127) A > (1 / 2 + 2 \varepsilon) A + (1 / 2 + \varepsilon) B$ corruptions on $x_1$. The repair `exists_attack_half_zero` (and `exists_attack_half_zero_with_advice`) requires $0 < \varepsilon \le 1 / 4$ and $K' \ge 3 / \varepsilon$, and relaxes the $x_2$ corruption bound to $(\varepsilon / 8) A + (1 / 2 + \varepsilon) B$. In `attack3_succeeds`, invoking `exists_close_uncorrupted_subset` at $\varepsilon / 2$ saves $(\varepsilon / 2) (A_1 + B_1)$ corruptions in Section 1, which absorbs the $(\varepsilon / 8) A_2 \le (\varepsilon / 4) (A_1 + B_1)$ term from Section 2 so that `lem:attack3` holds with its exact literal corruption bound.

## Statement Coverage Map

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2305_04376.*`) | Module | Status |
| :--- | :--- | :--- | :--- |
| Theorem (Main Result) (`main.tex:289`) | `main_impossibility_bound`, `not_isFamilyErrorResilient_thirteen_forty_seven` | `MainTheorem.lean` | Faithful |
| Definition (`iECC`, `main.tex:368`) | `InteractiveProtocol`, `OnlineAdversary`, `IECC`, `IsErrorResilient`, `IsResilientGtHalf`, `IsFamilyErrorResilient` | `Defs.lean` | Faithful |
| Lemma `lem:clique-dist-12` (`main.tex:381`) | `exists_hammingDist_le_plotkin` | `Preliminaries.lean` | Faithful |
| Theorem `thm:shearer` (`main.tex:395`) | `exists_isNIndepSet_of_triangles_lt`, `counterexample_thm_shearer` | `Preliminaries.lean`, `Counterexamples.lean` | Repaired (Note 1) |
| Corollary `cor:shearer` (`main.tex:399`) | `card_close_triples_ge`, `counterexample_cor_shearer` | `Preliminaries.lean`, `Counterexamples.lean` | Repaired (Note 2) |
| Theorem `thm:turan` (`main.tex:407`) | `exists_isNIndepSet_of_card_edgeFinset_lt_turan`, `counterexample_thm_turan` | `Preliminaries.lean`, `Counterexamples.lean` | Repaired (Note 3) |
| Corollary `cor:turan` (`main.tex:411`) | `card_close_pairs_ge`, `counterexample_cor_turan` | `Preliminaries.lean`, `Counterexamples.lean` | Repaired (Note 4) |
| Theorem `thm:ramsey` (`main.tex:419`) | `ramsey_bound` | `Preliminaries.lean` | Faithful |
| Theorem `thm:13/47` (`main.tex:429, 770`) | `not_isResilientGtHalf_thirteen_forty_seven` | `MainTheorem.lean` | Faithful |
| Lemma `lem:13` (`main.tex:446`) | `exists_attack_one_third` | `Attack1.lean` | Faithful |
| Lemma `lem:attack1` (`main.tex:475`) | `attack1_succeeds` | `Attack1.lean` | Faithful |
| Lemma `lem:14-12` (`main.tex:489`) | `exists_attack_quarter_half`, `counterexample_lem_14_12` | `Attack2.lean`, `Counterexamples.lean` | Repaired (Note 5) |
| Claim `claim:14` (`main.tex:512`) | `causalCenter3`, `claim14_max_dist_le` | `Attack2.lean` | Faithful |
| Lemma `lem:attack2` (`main.tex:593`) | `attack2_succeeds` | `Attack2.lean` | Faithful |
| Lemma `lem:big-set` (`main.tex:609`) | `exists_close_uncorrupted_subset`, `counterexample_lem_big_set` | `Attack3.lean`, `Counterexamples.lean` | Repaired (Note 6) |
| Lemma `lem:12-0` (`main.tex:617`) | `exists_attack_half_zero`, `exists_attack_half_zero_with_advice`, `counterexample_lem_12_0_small_K`, `counterexample_lem_12_0_small_B` | `Attack3.lean`, `Counterexamples.lean` | Repaired (Note 7) |
| Lemma `lem:attack3` (`main.tex:676`) | `attack3_succeeds` | `Attack3.lean` | Faithful |
| Lemma `lem:ineq` (`main.tex:774`) | `ineq_thirteen_forty_seven`, `ineq_thirteen_forty_seven_le` | `MainTheorem.lean` | Faithful (generalized) |
