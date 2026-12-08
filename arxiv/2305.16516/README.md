# Ordinal Sums of Numbers (`arXiv:2305.16516v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Ordinal Sums of Numbers* by Alexander Clow and Neil McKay (`arXiv:2305.16516v1`, 2023-05-25).

## Formalization Notes

During the formalization of Alexander Clow and Neil McKay's preprint *Ordinal Sums of Numbers* (`arXiv:2305.16516v1`, `main.tex`), five minor domain and hypothesis discrepancies were identified in the compiled LaTeX statements (along with one intermediate exponent typo in a constructive proof). Each item below records the exact location in `arXiv:2305.16516v1`, the mathematical discrepancy, the minimal domain condition used in the formalized theorem, and the compiling counterexample verified under standard Lean axioms in `Papers/arxiv_2305_16516/Errata.lean` (and `Preliminaries.lean`, `Towers.lean`, `BalancedOrdinalSum.lean`).

---

### 1. Oddness Hypothesis in the Canonical-Radius Bound (`prop: canonical radius`, `arXiv:2305.16516v1`, `main.tex` line 461)

- **Compiled source statement**: For a balanced ball $B(m, \Delta)$ with $m \neq 0$ and $\Delta < 0$, writing $m = \frac{a}{2^p}$ "where $a$ is balanced or $p = 0$", the proposition asserts $-\frac{1}{2^p} \leq \Delta < 0$.
- **Note**: Every integer $a$ is a number and admits a balanced ball representation (for instance, $B(2, -1) = \{1 \mid 3\}$ is balanced of value $2$, as noted in Table 2 of `arXiv:2305.16516v1`). Writing "where $a$ is balanced" instead of "where $a$ is odd" allows unreduced dyadic fractions $m = \frac{a}{2^p}$ with $a$ even and $p \geq 1$, for which the bound $-\frac{1}{2^p} \leq \Delta$ fails: taking $m = 1 = \frac{2}{2^1}$ ($a = 2, p = 1$) and $\Delta = -1$, the ball $B(1, -1) = \{0 \mid 2\}$ is balanced of value $1$, yet $\Delta = -1 < -\frac{1}{2^1}$. (Line 468 also writes $1$ rather than $-1$ when defining the canonical radius of an integer immediately before writing $-\frac{1}{2^j}$.)
- **Formalized resolution & counterexample**:
  - Amended theorem: `Papers.arxiv_2305_16516.canonical_radius_of_isBalanced` (`Preliminaries.lean`), using `p : ℕ` and `a % 2 ≠ 0 ∨ p = 0` (`a` odd or `p = 0`), together with `canonicalRadius` using `-1` on integers.
  - Formal counterexamples: `Papers.arxiv_2305_16516.erratum1_prop_canonical_radius_counterexample` (`Errata.lean`) and `Papers.arxiv_2305_16516.not_canonical_radius_without_odd` (`Preliminaries.lean`).

---

### 2. Same-Sign Condition in Mixed Story Subtraction (`Lemma n-mTeq0+k`, `arXiv:2305.16516v1`, `main.tex` lines 492–494)

- **Compiled source statement**: "Let $n,m$ be non-zero integers such that $n > m$. If $n - m = k$, then $n - m \triangleq \{k-1 \mid k + 1\} \triangleq k + \underline{0}$." (Immediately afterward on line 503, the preprint introduces the shorthand $\underline{k} \cong k + \underline{0}$.)
- **Note**: In Section 1 (`arXiv:2305.16516v1`, `main.tex` line 197), a story is defined as $b_i + r_i$ where $b_i \geq 0$ is a nonnegative integer in canonical form and $r_i \leq 0$ is a nonpositive integer in canonical form, so when both colors are present ($b_i = n > 0$ and $r_i = -m < 0$) the integers $n$ and $m$ in $n - m$ are both positive (and more generally have the same sign, $n m > 0$). Allowing nonzero integers $n > m$ of opposite signs in `Lemma n-mTeq0+k` makes $n > 0$ and $-m > 0$ share the same sign: for $n = 1, m = -1, k = 2$, the canonical pre-game $1 - (-1) = 1 + 1$ has empty Right move set, whereas $\{1 \mid 3\} \triangleq 2 + \underline{0} = \underline{2}$ has Right option $3$, so $1 - (-1) \not\triangleq \{1 \mid 3\}$ and $1 - (-1) \not\triangleq 2 + \underline{0}$ (and $(1 + 1) : 1 = 3 \neq \frac{5}{2} = \underline{2} : 1$).
- **Formalized resolution & counterexample**:
  - Amended theorem: `Papers.arxiv_2305_16516.int_sub_equivModDom_specialInt` (`Towers.lean`), adding the same-sign condition `0 < n * m` (and `story_equivModDom_specialInt` directly on `Story` when `0 < s.blue` and `0 < s.red`).
  - Formal counterexamples: `Papers.arxiv_2305_16516.erratum2_n_sub_m_counterexample`, `Papers.arxiv_2305_16516.erratum2_ordinalSum_values` (`Errata.lean`), and `Papers.arxiv_2305_16516.not_int_sub_equivModDom_specialInt_of_opp_sign` (`Towers.lean`).

---

### 3. Positivity Condition in `canonicalTower` and Exponent Count in the Proof of `LeaningTower` (`arXiv:2305.16516v1`, `main.tex` lines 535–568)

- **Compiled source statements**:
  1. `Corollary canonicalTower` (Corollary 15, line 564) states that for *every* non-integer number $x$ in canonical form there exists a tower $T$ equivalent to $x$ whose stories are chosen from $\{\underline{0}, 1, \underline{k} : k > 0\}$.
  2. In the inductive step of `Theorem LeaningTower` (Theorem 14, lines 545–555), for $x = \frac{a}{2^p} > 0$ with $a \equiv 1 \pmod{4}$ and $\frac{a-1}{2^p} = \frac{c}{2^{p-l}}$ an integer ($l \geq p$), the proof places $l - 1$ copies of $\underline{0}$ above a tower equivalent modulo domination to $B(\frac{a-1}{2^p}, -1)$ to obtain radius $-\frac{1}{2^{p-1}}$.
- **Statement & proof discrepancies**:
  1. Every story in $\{\underline{0}, 1, \underline{k} : k > 0\}$ has nonnegative integer value ($0$, $1$, or $k > 0$). Whenever a tower's stories all have nonnegative value, the tower pre-game is $\geq 0$ (by `tower_toPGame_pos_of_head_pos` and `tower_toPGame_equiv_zero_iff`), so no negative non-integer canonical dyadic such as $x = -\frac{1}{2}$ admits such a representation; `canonicalTower` requires $x > 0$ (matching the $x \geq 0$ hypothesis of Theorem 14; for $x < 0$, negation uses $-1$ and $\underline{-k}$).
  2. When $\frac{a-1}{2^p} = z \in \mathbb{Z}$ is an even nonzero integer, its $2$-adic valuation $l$ satisfies $l > p$ strictly rather than $l = p$. Starting from $B(z, -1)$, each copy of $\underline{0}$ halves the radius (`underline0 on Top`), so obtaining radius $-\frac{1}{2^{p-1}}$ requires $p - 1$ copies of $\underline{0}$, not $l - 1$: for $x = \frac{9}{4}$ ($a = 9, p = 2, z = 2, l = 3$), placing $l - 1 = 2$ copies of $\underline{0}$ above $B(2, -1)$ yields $B(2, -\frac{1}{4}) : 1 = \frac{17}{8} \neq \frac{9}{4}$, whereas $p - 1 = 1$ copy yields $B(2, -\frac{1}{2}) : 1 = \frac{9}{4}$.
- **Formalized resolution & counterexamples**:
  - Amended theorems: `Papers.arxiv_2305_16516.canonicalTower` (`Towers.lean`, with `0 < x`) and `Papers.arxiv_2305_16516.leaningTower` (`Towers.lean`, proved for all nonnegative dyadic rationals `0 ≤ x` matching Theorem 14, using `p - 1` copies of `specialZero` in the integer-endpoint branch).
  - Formal counterexamples: `Papers.arxiv_2305_16516.erratum3_canonicalTower_counterexample`, `Papers.arxiv_2305_16516.erratum3_proof_exponent_counterexample`, `Papers.arxiv_2305_16516.erratum3_proof_exponent_tower_counterexample` (`Errata.lean`), and `Papers.arxiv_2305_16516.not_canonicalTower_of_neg` (`Towers.lean`).

---

### 4. Positive Integer Base Condition in Row 2 of Table 3 (`tab:CFOrdinalNumbers`, `arXiv:2305.16516v1`, `main.tex` line 824)

- **Compiled source statement**: Table 3 lists $n : -(m + \frac{b}{2^q}) = n - 1 + \frac{1}{2^m} - \frac{b}{2^{m+q+1}}$ with caption $n, m, a, b \geq 0$, $0 < a < 2^p$, and $0 \leq b < 2^q$ odd (i.e., $b = 0$ or $0 < b < 2^q$ odd).
- **Note**: At $n = 0$, the base pre-game is $0$, which satisfies $0 : H \cong H$ for every subordinate $H$, so $0 : -(m + \frac{b}{2^q}) = -(m + \frac{b}{2^q})$. Whenever $m + \frac{b}{2^q} > 0$, this disagrees with $0 - 1 + \frac{1}{2^m} - \frac{b}{2^{m+q+1}} \in (-1, 0)$ (except at $m = 1, b = 0$, where $-1 \neq -\frac{1}{2}$ as well): for example, at $n = 0, m = 1, b = 1, q = 1$, $0 : -\frac{3}{2} = -\frac{3}{2} \neq -\frac{5}{8}$, and at $n = 0, m = 2, b = 0, q = 0$, $0 : -2 = -2 \neq -\frac{3}{4}$. For all integers $n \geq 1$, the canonical pre-game $n$ satisfies $n : (-1) \triangleq B(n - \frac{1}{2}, -\frac{1}{2})$, and the Row 2 formula holds uniformly.
- **Formalized resolution & counterexamples**:
  - Amended theorem: `Papers.arxiv_2305_16516.table3_row2` (`BalancedOrdinalSum.lean`, with `0 < n`, paired with `table3_row2_neg_base` for negative integer bases `-n` with `0 < n`).
  - Formal counterexamples: `Papers.arxiv_2305_16516.erratum4_table3_row2_counterexample` and `Papers.arxiv_2305_16516.erratum4_table3_row2_int_counterexample` (`Errata.lean`).

---

### 5. Nonnegative Dyadic Exponent `p ≥ 0` in Unit-Gap and Balanced Ordinal Sum Formulas (`underline0 on Top`, `b-G Special Case`, `G-a Special Case`, `BalancedOSNumber`, `arXiv:2305.16516v1`, `main.tex` lines 507, 719, 738, 773)

- **Compiled source statements**: `Lemma underline0 on Top` (Lemma 13, line 507) assumes $B(m, -\frac{1}{2^p})$ is balanced and asserts $B(m, -\frac{1}{2^p}) : \underline{0} \triangleq B(m, -\frac{1}{2^{p+1}})$, `Corollary b-G Special Case` (Corollary 18, line 719) assumes $b - G = \frac{1}{2^p}$ "for some $p$", `Corollary G-a Special Case` (Corollary 19, line 738) assumes $G - a = \frac{1}{2^p}$ "for some $p$", and `Theorem BalancedOSNumber` (Theorem 20, line 773) assumes "$B(n, -\frac{1}{2^p})$ is balanced and $n$ is a number" without restricting $p \geq 0$.
- **Note**: All four results rely on the endpoint gap being at most $1$ (via simplicity of integers in `underline0 on Top` and `GameOsInteger`, Theorem 17, `arXiv:2305.16516v1`, `main.tex` line 682). When $p < 0$ is a negative integer, $\frac{1}{2^p} = 2^{|p|} \geq 2 > 1$, and all four formulas fail:
  - For $p = -2$ in `underline0 on Top`, $B(0, -4) = \{-4 \mid 4\}$ is balanced of value $m = 0$, yet $B(0, -4) : 1 \triangleq \{0 \mid 4\} = 1$ and $B(0, -4) : (-1) \triangleq \{-4 \mid 0\} = -1$, so $B(0, -4) : \underline{0} \triangleq \{-1 \mid 1\} = B(0, -1) \not\triangleq B(0, -2) = \{-2 \mid 2\}$.
  - For $p = -2$ in `b-G Special Case`, $G = \{0 \mid 5\} = 1$ satisfies $b - G = 5 - 1 = 4 = \frac{1}{2^{-2}}$, yet $G : 1 \triangleq \{1 \mid 5\} = 2 \neq 1 + 4 - 2 = 3$.
  - For $p = -2$ in `BalancedOSNumber`, $B(0, -4) = \{-4 \mid 4\}$ is balanced of value $n = 0$, yet for $m = 1, a = 0, q = 0$ ($m + a 2^{-q} = 1 > 0$), $B(0, -4) : 1 \triangleq \{0 \mid 4\} = 1 \neq 0 + 4 - 2 + 0 = 2$.
- **Formalized resolution & counterexamples**:
  - Amended theorems: `Papers.arxiv_2305_16516.dyadicBall_ordinalSum_specialZero` (`Towers.lean`), `Papers.arxiv_2305_16516.ordinalSum_nat_of_right_gap_pow`, `Papers.arxiv_2305_16516.ordinalSum_neg_nat_of_left_gap_pow`, and `Papers.arxiv_2305_16516.balancedOSNumber` (`BalancedOrdinalSum.lean`), typing `p : ℕ` (`p ≥ 0`). (In `GameOsInteger`, `main.tex` line 687 also omits $\beta_i > 0$ when stating the $G : -k$ clause symmetrically to $\alpha_i > 0$; `gameOsInteger_neg` includes `0 < p` in `IsLeast`.)
  - Formal counterexamples: `Papers.arxiv_2305_16516.erratum5_underline0_on_top_neg_exp_counterexample`, `Papers.arxiv_2305_16516.erratum5_balancedOSNumber_neg_exp_counterexample` (`Errata.lean`), `Papers.arxiv_2305_16516.not_ordinalSum_nat_of_right_gap_neg_two`, and `Papers.arxiv_2305_16516.not_balancedOSNumber_of_neg_exp` (`BalancedOrdinalSum.lean`).

## Source & Attribution

- **Title**: *Ordinal Sums of Numbers*
- **Author(s)**: Alexander Clow, Neil McKay
- **Copyright**: Copyright © 2023 Alexander Clow, Neil McKay (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.16516 (`arXiv:2305.16516v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, examples, figures (Figures 1–4), tables (Tables 1–3), lemmas, propositions, theorems, and corollaries of the compiled preprint `arXiv:2305.16516v1` (Sections 1–4; Section 5 lists open research questions without theorems) are formalized inside `namespace Papers.arxiv_2305_16516` and verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorem axioms and no unproved conjecture assumptions.

Several statements in `arXiv:2305.16516v1` omit routine domain conditions (such as oddness of the numerator in the canonical-radius bound, same-sign bricks in mixed story subtraction, positivity in the non-negative story corollary and in Row 2 of Table 3, and nonnegativity `p ≥ 0` of the dyadic exponent in `1 / 2^p`). Each amended hypothesis is minimal and accompanied by an explicit formal counterexample in `Papers/arxiv_2305_16516/Errata.lean` and `## Formalization Notes`.

## Shared Mathematical Foundations

The formalization states all results directly on shared combinatorial game and dyadic surreal carriers:

- `Dyadic` (`Mathlib.Data.Dyadic`): canonical dyadic rationals `a · 2^(-p)`.
- `SetTheory.PGame`, `SetTheory.Game`, `SetTheory.Surreal` (`PaperLib.SetTheory.Game.{PGame,Basic,Birthday,Short,Surreal}`): Conway pre-games, structural relabellings, Conway equivalence, ordinal birthdays, short games (`IsShort`), numeric games (`IsNumeric`), and surreal numbers.
- `PaperLib.SetTheory.Game.OrdinalSum`: Conway's ordinal sum `SetTheory.PGame.ordinalSum` and iterated list ordinal sum `listOrdinalSum`, structural relabellings, the Colon Principle and Strict Colon Principle, closure of `IsShort` and `IsNumeric`, quotient order embeddings on `Game` and `Surreal`, equivalence modulo domination (`EquivModDom`), Clow's congruence theorem, and McKay's non-reversible-options theorem.
- `PaperLib.SetTheory.Game.Dyadic.{Int,Basic,ShortSurreal}`: canonical integer and dyadic pre-game embeddings `natToPGame`, `intToPGame`, and `dyadicToPGame`, minimal-birthday simplicity and non-reversibility of canonical dyadic forms, dyadic cut simplicity, and the ordered additive isomorphism `SetTheory.Surreal.ofDyadic` onto the subgroup of short surreal numbers.

## Module Structure

- `Papers/arxiv_2305_16516/`: umbrella module re-exporting all six formalization modules.
- `Papers/arxiv_2305_16516/Preliminaries.lean` (Section 2): dominated-option reduction (`equivModDom_remove_dominated_left`, `equivModDom_remove_dominated_right`), Clow's ordinal-sum congruence (`equivModDom_ordinalSum_left`, `ordinalSum_equiv_of_equivModDom`) and converse separation witnesses (`converse_ex_ordinalSum_equivModDom`, `converse_ex_not_equivModDom`), canonical short forms and McKay's theorem (`mckay_ordinalSum_equiv`), Conway's Simplicity Theorem on dyadic and numeric cuts (`simplicity_dyadic_cut`, `simplicity_number_cut`), option domination (`moveLeft_lt_ordinalSum`, `ordinalSum_lt_moveRight`), unit ordinal sums (`ordinalSum_one_equivModDom`, `ordinalSum_neg_one_equivModDom`), two-option cut reduction (`equivModDom_cut_of_numeric_options`), interval balls `ball` and `dyadicBall`, balancedness (`IsBalancedBall`, `IsBalancedGame`), Tables 1–2 (`table1_row1`–`table2_row4`), midpoint equality (`equiv_midpoint_of_balanced`), and canonical-radius bounds (`canonical_radius_of_isBalanced`, `dyadicBall_isBalanced_pow_iff`).
- `Papers/arxiv_2305_16516/TowersDef.lean` (Sections 1 & 3): finite rooted Blue-Red Hackenbush (`HackenbushGraph`, `HackenbushGraph.toPGame`) and the Figure 1 relabelling (`figHackenbushG_relabelling`), Teetering Towers stories (`Story`, `specialZero`, `specialInt`), towers (`Tower.toPGame`, `Tower.brickPGame`, `Tower.brickPGameRelabelling`), disjunctive positions (`TeeteringPosition`), and Figures 2–3 (`figSumOfTowers`, `figHackenbushTowers`).
- `Papers/arxiv_2305_16516/Towers.lean` (Section 3): story classification modulo domination (`int_sub_self_equivModDom_specialZero`, `int_sub_equivModDom_specialInt`, `story_classification`), zero-value towers (`tower_toPGame_equiv_zero_iff`), appending `\underline{0}` to balanced dyadic balls (`dyadicBall_ordinalSum_specialZero`, `not_underline0_on_top_without_balanced`), same-sign leaning tower and positive canonical tower constructions (`leaningTower`, `canonicalTower`), Figure 4 (`figOneEighthTower_equiv`, `figThirteenSixteenthsTower_equiv`), equivalence of monochromatic towers with Hackenbush stalks (`monochromatic_tower_equiv_hackenbush`), and proof that the third tower of Figure 2 is not equivalent modulo domination to any Hackenbush stalk (`not_exists_stalk_equivModDom_figSumOfTowers_third`).
- `Papers/arxiv_2305_16516/OrdinalSumInt.lean` (Section 4, part 1): zero characterization (`ordinalSum_equiv_zero_iff`), balancedness separation examples (`example_unbalanced_sum_balanced`, `example_balanced_sum_unbalanced`), unit subordinate formulas (`balancedNumbersColon1_right`, `balancedNumbersColon1_left`, and sharpness `not_balancedNumbersColon1_without_gap_le_one`), inductive ball reduction (`ball_ordinalSum_nat_equivModDom`, `ball_ordinalSum_neg_nat_equivModDom`), and the General Ordinal Sum Theorem (`gameOsInteger_pos`, `gameOsInteger_neg`, `gameOsInteger_pos_pgame`, `gameOsInteger_neg_pgame`).
- `Papers/arxiv_2305_16516/BalancedOrdinalSum.lean` (Section 4, part 2): unit-gap corollaries (`ordinalSum_nat_of_right_gap_pow`, `ordinalSum_neg_nat_of_left_gap_pow`), nonnegative integer base additivity (`natToPGame_ordinalSum_equiv_add`), Section 4 worked identities (`example_unitFrac_ordinalSum_unitFrac`, `example_oddFrac_ordinalSum_one_sub_unitFrac`), the Balanced Ordinal Sum Theorem (`balancedOSNumber`, `balancedOSNumber_nonneg`, `balancedOSNumber_neg`, `balancedOSNumber_pgame`), and closed-form canonical-base formulas for all four rows of Table 3 and their negative-base duals (`table3_row1`–`table3_row4`, `table3_row1_neg_base`–`table3_row4_neg_base`).
- `Papers/arxiv_2305_16516/Errata.lean`: formal counterexamples for the compiled-source statement discrepancies documented in `## Formalization Notes`.
