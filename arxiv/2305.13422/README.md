# Flashes and Rainbows in Tournaments (`arXiv:2305.13422v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source inspected: `main.tex` (*Flashes and Rainbows in Tournaments*, António Girão, Freddie Illingworth, Lukas Michel, Michael Savery, Alex Scott, `arXiv:2305.13422v2`, dated 1 June 2023).

### 1. Boundary Case $k = 1$ in Theorem 1.5, Theorem 1.9, and Corollary 2.5

- **Source location**:
  - `main.tex`, Section 1, Theorem 1.5 (lines 209–214):
    > For all $\varepsilon > 0$, there is $D_\varepsilon$ such that for all positive integers $l$ and $k$, $f(l, k) \le D_\varepsilon k (\log k)^{1 + \varepsilon} \cdot l^{k - 1}$.
  - `main.tex`, Section 1, Theorem 1.9 (lines 242–247):
    > For every $\varepsilon > 0$, there is $D_\varepsilon$ such that for all positive integers $l$ and $k$, $t(l, k) \le D_\varepsilon k (\log k)^{1 + \varepsilon} \cdot l^{k - 1}$.
  - `main.tex`, Section 2, Corollary 2.5 (lines 400–405), under the standing convention on line 261 (*"Throughout this paper, $l$ and $k$ are positive integers"*):
    > For every $\varepsilon > 0$, there is $D_\varepsilon$ such that for $r < k$, $t(l, k) \le D_\varepsilon k (\log k)^{1 + \varepsilon} \cdot l^{k - 1}$ and $g(l, k, r) \le 4 D_\varepsilon k^3 (\log k)^{1 + \varepsilon} \cdot l^r$.
- **Note**:
  At $k = 1$ (and any $l \ge 1$, e.g., $l = 1$), $\log 1 = 0$, so for every $\varepsilon > 0$ we have $(\log 1)^{1 + \varepsilon} = 0^{1 + \varepsilon} = 0$, and the right-hand side $D_\varepsilon \cdot 1 \cdot (\log 1)^{1 + \varepsilon} \cdot l^{0}$ evaluates to $0$. However, every $1$-vertex tournament has $1 > 0$ vertices and contains no $1$-flash (which requires an edge, hence at least $2$ vertices in a loopless tournament) and no $1$-rainbow, while every $2$-vertex tournament contains both a $1$-flash and a $1$-rainbow, so $f(l, 1) = t(l, 1) = 1 > 0$. In the proof of Corollary 2.5 (line 415), $D_\varepsilon$ is chosen to cover all $k < k_0$, which cannot include $k = 1$; similarly, in the induction step (lines 422–445), when $r = 1$ or $k - r = 1$ the values $t(l, 1) = 1$ and $t(l, k - 1)$ at $k = 2$ must be bounded directly rather than via the inductive formula at $k' = 1$.
- **Lean counterexamples**:
  In `Papers/arxiv_2305_13422/UpperBounds.lean`, the theorems `Papers.arxiv_2305_13422.not_forall_pos_transitiveWalkRamseyNumber_le_log_pow` and `Papers.arxiv_2305_13422.not_forall_pos_tournamentWalkRamseyNumber_le_log_pow` prove that for every $\varepsilon > 0$ and every $D \in \mathbb{R}$, the universal statements over $l \ge 1$ and $k \ge 1$ are false (witnessed at $l = 1, k = 1$, where `transitiveWalkRamseyNumber 1 1 = 1` and `tournamentWalkRamseyNumber 1 1 = 1`).
- **Amended statements**:
  Restricting to $l \ge 1$ and $k \ge 2$ (and handling $r = 1$ and $k - r = 1$ directly via $t(l, 1) = 1$ in the inductive step) yields the sharp bounds proved in `Papers/arxiv_2305_13422/UpperBounds.lean`:
  - `Papers.arxiv_2305_13422.exists_const_tournamentWalkRamseyNumber_and_inRobustThreshold_le` (for $1 \le l, 2 \le k, r < k$),
  - `Papers.arxiv_2305_13422.exists_const_tournamentWalkRamseyNumber_le` (for $1 \le l, 2 \le k$),
  - `Papers.arxiv_2305_13422.exists_const_transitiveWalkRamseyNumber_le` (for $1 \le l, 2 \le k$).
  At $k = 1$, the exact values are $f(l, 1) = t(l, 1) = 1$ (`Digraph.transitiveWalkRamseyNumber_one_right`, `Digraph.tournamentWalkRamseyNumber_one_right`).

### 2. Target-Sum Indexing in the Proof of Theorem 1.11 (`main.tex` line 606)

- **Source location**:
  - `main.tex`, Section 4, proof of Theorem 1.11 (lines 604–608):
    > Let
    > $$X = \left\{x \in [l]^{k - 1} \;\middle|\; \sum_{i = 1}^{k-1} x_i = \left\lfloor \frac{l (k-1)}{2} \right\rfloor\right\}$$
    > which is the largest antichain in the grid poset [BETK51]. A result of Anderson [And69] says that there is a constant $C > 0$ (independent of $l$ and $k$) such that $|X| \geq C l^{k - 2}/\sqrt{k}$.
- **Note**:
  Because the coordinates of $[l] = \{1, \dotsc, l\}$ are $1$-indexed (with coordinate mean $(l + 1)/2$ rather than $l/2$), the central slice of $[l]^{k - 1}$ has coordinate sum $\lfloor (l + 1)(k - 1)/2 \rfloor$ (shifting to $\lfloor (l - 1)(k - 1)/2 \rfloor$ in $\{0, \dotsc, l - 1\}^{k - 1}$). With the literal target sum $\lfloor l(k - 1)/2 \rfloor$, taking $l = 2$ gives $\lfloor 2(k - 1)/2 \rfloor = k - 1$, so the only tuple in $\{1, 2\}^{k - 1}$ summing to $k - 1$ is $(1, \dotsc, 1)$. Consequently $|X| = 1$ for every $k \ge 1$, which contradicts $|X| \ge C \cdot 2^{k - 2}/\sqrt{k}$ for every $C > 0$ (and is strictly smaller than the largest antichain of size $\binom{k - 1}{\lfloor (k - 1)/2 \rfloor}$ for all $k \ge 3$).
- **Lean counterexamples**:
  In `Papers/arxiv_2305_13422/TournamentColorings.lean`, `Papers.arxiv_2305_13422.unshiftedGridSlice` defines the literal slice $\{x \in [l]^n \mid \sum_i x_i = \lfloor l n / 2 \rfloor\}$, `Papers.arxiv_2305_13422.card_unshiftedGridSlice_two` proves `(unshiftedGridSlice 2 n).card = 1` for all $n \in \mathbb{N}$, and `Papers.arxiv_2305_13422.not_exists_const_card_unshiftedGridSlice_ge` proves that no constant $C > 0$ satisfies $C l^{k - 2}/\sqrt{k} \le |X|$ across all $l \ge 1, k \ge 1$.
- **Resolution (theorem statement unchanged)**:
  Replacing the target sum in the proof by the central value $\lfloor (l + 1)(k - 1)/2 \rfloor$ (`Combinatorics.centralGridSlice l (k - 1)` in `PaperLib/Combinatorics/Bisnomial/CentralSlice.lean`, which satisfies $|X| \ge \frac{11}{36} l^{k - 2}/\sqrt{k - 1} \ge \frac{11}{36} l^{k - 2}/\sqrt{k}$ by `Combinatorics.card_centralGridSlice_ge`) leaves the statement of Theorem 1.11 completely unchanged (`Papers.arxiv_2305_13422.exists_coloring_avoiding_of_card_le_centralSlice_bound` and `Papers.arxiv_2305_13422.exists_const_forall_tournament_coloring_avoiding`).

## Source & Attribution

- **Title**: *Flashes and Rainbows in Tournaments*
- **Author(s)**: António Girão, Freddie Illingworth, Lukas Michel, Michael Savery, Alex Scott
- **Copyright**: Copyright © 2023 António Girão, Freddie Illingworth, Lukas Michel, Michael Savery, Alex Scott (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.13422v2 (`arXiv:2305.13422v2`, submitted 22 May 2023, revised 1 June 2023); later published in *Combinatorica* (2024), DOI: https://doi.org/10.1007/s00493-024-00090-7
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory formalizes *Flashes and Rainbows in Tournaments* (`main.tex`, `arXiv:2305.13422v2`) in Lean 4 under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms or imported megatheorems:

- **Main results proved in `Papers/arxiv_2305_13422/`**:
  - Bounded incoming/outgoing color-degree lemma (Lemma 2.1) and asymptotic bound $t(l, k) \le (1 + 2/\sqrt{l})^k l^{k-1}$ (Theorem 1.8).
  - Recursive upper bounds for $t(l, k)$ and the out-color-bounded $r$-in-robustness threshold $g(l, k, r)$ (Lemmas 2.3 and 2.4).
  - Polynomial-in-$k$ upper bounds $t(l, k) \le D_\varepsilon k (\log k)^{1+\varepsilon} l^{k-1}$, $g(l, k, r) \le 4 D_\varepsilon k^3 (\log k)^{1+\varepsilon} l^r$, and $f(l, k) \le D_\varepsilon k (\log k)^{1+\varepsilon} l^{k-1}$ (Corollary 2.5, Theorem 1.9, Theorem 1.5) on the sharp domain $l \ge 1, k \ge 2$, together with disproof counterexamples at the $k = 1$ boundary (see `## Formalization Notes`).
  - Few-color $m$-flash averaging reduction (Lemma 3.2), $2$-flash color bound from strongly $(k-2)$-robust vertices (Lemma 3.3), and the size threshold forcing a strongly $(k-2)$-robust vertex (Lemma 3.4).
  - Reduction to $l = 2$ (Corollary 3.5), the headline Lefmann–Rödl–Thomas equality $f(l, k) = l^{k-1}$ for $l \ge C_\varepsilon k^3 (\log k)^{1+\varepsilon}$ (Theorem 1.3), and the conditional general-tournament equality assuming $t(2, k) = 2^{k-1}$.
  - Non-transitive tournament forcing at $k = 2$, reversed-span tournaments on $f(l, k) - 1$ vertices for $l \ge 2, k \ge 3$ (Theorem 1.10), and the general tournament coloring lower bound $C l^{k-2} / \sqrt{k}$ (Theorem 1.11, using the central sum $\lfloor (l + 1)(k - 1)/2 \rfloor$ together with a counterexample at $l = 2$ for the unshifted sum $\lfloor l(k - 1)/2 \rfloor$ written in the proof; see `## Formalization Notes`).
  - Section 5 open problems and conjectures (Problem 5.1, Problem 5.2, Conjecture 5.3), including the conditional implication from the Lefmann–Rödl–Thomas conjecture to $f(l, k) = o(k) \cdot l^{k-1}$ and the uniform random-tournament forcing fraction.
- **Reusable prerequisites proved unconditionally in `PaperLib/`**:
  - `PaperLib.Combinatorics.WalkRamsey.Basic` and `PaperLib.Combinatorics.WalkRamsey.Numbers`: directed-walk flashes and rainbows, flash potentials, walk-Ramsey numbers $f(l, k)$ and $t(l, k)$, the Erdős–Rado canonical Ramsey bridge (Theorem 1.1, via `PaperLib.Combinatorics.CanonicalRamsey.ErdosRado`), the Lefmann–Rödl–Thomas lower bound $l^{k-1} \le f(l, k) \le t(l, k)$, the $l = 2$ evaluation $f(2, k) = 2^{k-1}$ (Theorem 3.1), and canonical `Prop` definitions for the open conjectures (Conjecture 1.2, Conjecture 1.7, and Conjecture 5.3).
  - `PaperLib.Combinatorics.Digraph.FeedbackOrdering`: maximum forward-arc orderings and prefix-set degree bounds for finite tournaments.
  - `PaperLib.Combinatorics.Bisnomial.CentralSlice`: coordinatewise antichain property and Anderson's $(11/36)\, l^{n-1} / \sqrt{n}$ lower bound for the central grid slice.
- **Cited historical context not invoked in proofs**:
  - External bounds mentioned only for historical comparison in Section 1 and Section 4 — Lefmann–Rödl (1995) $f(k) \le k^{C k^2}$, Lefmann–Rödl–Thomas (1992) $f(l, k) = l^{k-1}$ for $k \le 4$ or $l \ge (3k)^{2k}$, Jiang–Mubayi (2000) $f(l, k) \le (1 + 1/\sqrt{l})^{k-4} l^{k-1}$ (Theorem 1.4), and the Section 4 remark sketching a combination with Bucić–Letzter–Sudakov (2019) — are not needed for any proof in the paper and are not formalized.

## Module & Section Correspondence

| Source section / statement | Lean module | Key declarations (`Papers.arxiv_2305_13422.*`) |
|:--- |:--- |:--- |
| Section 1 (Definition 1.6, $f(l, k)$, $t(l, k)$, Conjecture 1.2, Conjecture 1.7) | `PaperLib.Combinatorics.WalkRamsey.Basic` & `PaperLib.Combinatorics.WalkRamsey.Numbers` | `Digraph.HasFlash`, `Digraph.HasRainbow`, `Digraph.transitiveWalkRamseyNumber`, `Digraph.tournamentWalkRamseyNumber`, `Digraph.LefmannRodlThomasConjecture`, `Digraph.TournamentWalkRamseyConjecture` |
| Section 2 ($g(l, k, r)$, Lemma 2.1, Theorem 1.8) | `Papers.arxiv_2305_13422.RobustThreshold` | `IsOutColorBoundedRobustRamsey`, `inRobustThreshold`, `card_le_of_not_hasFlash_of_ncard_inOutColorSet_le`, `tournamentWalkRamseyNumber_le_two_mul_add`, `tournamentWalkRamseyNumber_le_asymptotic` |
| Section 2 (Lemma 2.3, Lemma 2.4, Corollary 2.5, Theorem 1.9, Theorem 1.5) | `Papers.arxiv_2305_13422.UpperBounds` | `tournamentWalkRamseyNumber_le_recursive`, `inRobustThreshold_le_recursive`, `exists_const_tournamentWalkRamseyNumber_and_inRobustThreshold_le`, `exists_const_tournamentWalkRamseyNumber_le`, `exists_const_transitiveWalkRamseyNumber_le`, `not_forall_pos_tournamentWalkRamseyNumber_le_log_pow`, `not_forall_pos_transitiveWalkRamseyNumber_le_log_pow` |
| Section 3 (Theorem 3.1) | `PaperLib.Combinatorics.WalkRamsey.Numbers` | `Digraph.transitiveWalkRamseyNumber_two_left` |
| Section 3 (Lemma 3.2, Lemma 3.3, Lemma 3.4) | `Papers.arxiv_2305_13422.StronglyRobust` | `exists_subset_not_hasFlash_and_card_ge`, `card_le_tournamentWalkRamseyNumber_mul_div_pow_of_ncard_flashColorSet_le`, `card_le_transitiveWalkRamseyNumber_mul_div_pow_of_ncard_flashColorSet_le`, `hasColorFlash_two_subset_of_isStronglyRobust`, `ncard_twoFlashColorSet_le_of_exists_isStronglyRobust`, `exists_isStronglyRobust_of_card_ge` |
| Section 1 & Section 3 (Corollary 3.5, Theorem 1.3, Section 3 conditional tournament remark) | `Papers.arxiv_2305_13422.TransitiveEquality` | `exists_const_tournamentWalkRamseyNumber_le_max`, `exists_const_transitiveWalkRamseyNumber_le_max`, `exists_const_transitiveWalkRamseyNumber_eq_pow`, `exists_const_tournamentWalkRamseyNumber_eq_pow_of_two_left` |
| Section 4 ($k = 2$ remark, Theorem 1.10, Theorem 1.11) | `Papers.arxiv_2305_13422.TournamentColorings` | `IsWalkRamseyForcing`, `isWalkRamseyForcing_two_of_not_isTrans`, `reversedSpanTournament`, `isWalkRamseyForcing_reversedSpanTournament`, `exists_tournament_card_transitiveWalkRamseyNumber_sub_one_forcing`, `exists_coloring_avoiding_of_card_le_centralSlice_bound`, `exists_const_forall_tournament_coloring_avoiding`, `card_unshiftedGridSlice_two`, `not_exists_const_card_unshiftedGridSlice_ge` |
| Section 5 (Problem 5.1, Problem 5.2, Conjecture 5.3) | `Papers.arxiv_2305_13422.TournamentColorings` & `PaperLib.Combinatorics.WalkRamsey.Numbers` | `SublinearTransitiveWalkRamseyProblem`, `sublinearTransitiveWalkRamseyProblem_of_lefmannRodlThomasConjecture`, `walkRamseyForcingFraction`, `Digraph.TournamentPathRamseyConjecture` |

## Related formalizations

- [https://github.com/mathdiscoveries/flashes-and-rainbows-in-tournaments](https://github.com/mathdiscoveries/flashes-and-rainbows-in-tournaments) — Independent Lean 4 formalization referencing arXiv:2305.13422.
