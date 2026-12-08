# Inapproximability of Sufficient Reasons for Decision Trees (`arXiv:2304.02781`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of *Inapproximability of sufficient reasons for decision trees* by
Alexander Kozachinskiy (`arXiv:2304.02781`), proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Inapproximability of sufficient reasons for decision trees*
- **Author(s)**: Alexander Kozachinskiy
- **Copyright**: Copyright © 2023 Alexander Kozachinskiy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.02781 (`arXiv:2304.02781v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview

Given a Boolean model $\mathcal{M} \colon \{0, 1\}^n \to \{0, 1\}$, an input $x \in \{0, 1\}^n$,
and $\delta \in [0, 1]$, a subset $S \subseteq \{1, \dots, n\}$ is a $\delta$-sufficient reason for
$x$ under $\mathcal{M}$ when at least a fraction $\delta$ of complete inputs $z \in \{0, 1\}^n$
agreeing with $x$ on $S$ satisfy $\mathcal{M}(z) = \mathcal{M}(x)$. Kozachinskiy proves that even
when $\mathcal{M}$ is presented explicitly as a Boolean decision tree $T$, approximating the minimum
size of a $\delta$-sufficient reason is strongly hard under the assumption that $\mathrm{SAT}$
cannot be decided in deterministic quasi-polynomial time (`SAT ∉ QuasiP encCNF`):

1. **Proposition `\ref{hoe}` (`hoeffding_bernoulli_upper`, `hoeffding_bernoulli_lower`)**:
   Hoeffding's concentration bound for sums of independent Bernoulli random variables, derived from
   the finite-product `PMF` concentration API in `CslibFrontier.Probability.Concentration`.
2. **Guruswami–Trevisan Inapproximability of 1-in-E$k$HS (`guruswami_trevisan_one_in_ekhs_npHard`,
   `exists_one_in_ekhs_half_npHard`)**: Starting from the PCP theorem for `GapThreeSAT`
   (`CslibFrontier.Computability.PCP.Approximation.MaxThreeSAT`), we construct bounded-degree
   3-coloring / 2-to-1 projection CSPs, apply vertex-tuple smoothing, and compose with the
   Guruswami–Trevisan hypergraph gadget to prove under standard Lean axioms that for every
   $\delta > 0$ with $e^{-1} + \delta < 1$ there exists $k \ge 2$ for which `GapOneInEKHS k` at
   soundness $e^{-1} + \delta$ (and hence at soundness $1 / 2$) is NP-hard.
3. **Clause Gadget Analysis — Lemma `\ref{cases}` (`lemma_cases_good`, `lemma_cases_bad`)**:
   For any $\{1, \bot\}$-valued partial input $p$ to the clause decision tree $L_C$, $L_C(p) = 3/4$
   when $p$ is good and $L_C(p) \le 5/8$ when $p$ is bad.
4. **Hardness of $\{1, \bot\}$ Decision-Tree Maximization — Theorem `\ref{fix}` (`theorem_fix`,
   `theorem_fix_set`, `theorem_fix_promise`)**: Using the fat/thin selector tree $L$ (`BaseTree`),
   central binomial anticoncentration, and $K$-fold Hoeffding gap amplification (`RepeatTree`) built
   on explicit multi-tape Turing-machine quasi-polynomial-time bounds (`BaseTreePolyTime`,
   `Intermediate`), no polynomial-time algorithm distinguishes `FixYes κ` from `FixNo κ` unless
   `SAT ∈ QuasiP encCNF`.
5. **Inapproximability of Minimum $\delta$-Sufficient Reasons — Theorem `\ref{minimum}`
   (`theorem_minimum`, `theorem_minimum_of_ge`, `theorem_minimum_set`, `theorem_minimum_promise`)**:
   Reducing from Theorem `\ref{fix}` at $\kappa = \varepsilon / 2$ by attaching an $m$-variable
   conjunction $T_1 = T \lor (x_{n+1} \land \dots \land x_{n+m})$ (`SufficientReasons`), no
   polynomial-time algorithm distinguishes `MinSuffReasonYes ε` from `MinSuffReasonNo ε` unless
   `SAT ∈ QuasiP encCNF`.

## Module Structure

All declarations reside in `namespace Papers.arxiv_2304_02781` and are exported by
`Papers/arxiv_2304_02781/`:

- `Papers/arxiv_2304_02781/Defs.lean`: `FinDecisionTree`, `FinDecisionTreeInput`, preorder token
  encodings `encFinDecisionTree` and `encFinDecisionTreeInput`, `QuasiP`, `Consistent`, `evalProb`,
  `completionPMF`, `IsOneBot`, `IsSufficientReason`, `OneInEKHS`, `GapOneInEKHS`, and Proposition
  `\ref{hoe}` (`hoeffding_bernoulli_upper`, `hoeffding_bernoulli_lower`).
- `Papers/arxiv_2304_02781/ThreeColoringCSP.lean`: Clause-width normalization `padToExactThreeSAT`
  and the Petrank/Papadimitriou–Yannakakis gadget reduction from exact 3-SAT to 3-coloring CSPs.
- `Papers/arxiv_2304_02781/RegularCSP.lean`: Explicit Gabber–Galil degree-8 expanders and regular
  bounded-degree 2-to-1 projection CSPs (`regularCSP`, `twoToOneIncidence`) from `GapThreeSAT`.
- `Papers/arxiv_2304_02781/SmoothLabelCover.lean`: Subset-sampling smooth label cover
  (`SmoothRight`, `smoothProj`) and exponential collision decay bounds.
- `Papers/arxiv_2304_02781/GuruswamiTrevisanBounds.lean`: Combinatorial and analytic bounds on heavy
  coordinates and independent non-empty hitting events (`1 - (1 - 1/m)^m < e⁻¹ + δ/4`).
- `Papers/arxiv_2304_02781/GuruswamiTrevisanReduction.lean`: Polynomial-time multi-tape
  Turing-machine construction `smoothToOneInEKHS` from smooth projection CSPs to 1-in-E$k$HS.
- `Papers/arxiv_2304_02781/GuruswamiTrevisan.lean`: Completeness, soundness, and NP-hardness of
  `GapOneInEKHS k (Real.exp (-1) + δ)` (`guruswami_trevisan_one_in_ekhs_npHard`) and
  `GapOneInEKHS k (1 / 2)` (`exists_one_in_ekhs_half_npHard`).
- `Papers/arxiv_2304_02781/ClauseGadget.lean`: Read-once `evalProb` laws, clause gadget `clauseTree`
  ($L_C$), Lemma `\ref{cases}` (`lemma_cases_good`, `lemma_cases_bad`), and central binomial fat-word
  probability lower bounds.
- `Papers/arxiv_2304_02781/BaseTree.lean`: Construction of the selector decision tree `buildL` ($L$)
  and its completeness ($7/8$) and soundness ($\le 7/8 - 1 / (128 \sqrt{l})$) proofs.
- `Papers/arxiv_2304_02781/RepeatTree.lean`: $K$-fold block-shifted repetition `buildRepeatTree`
  ($T$) and Hoeffding gap amplification to $1 - \kappa$ vs. $\kappa$.
- `Papers/arxiv_2304_02781/BaseTreePolyTime.lean`: Variable-index compression `compressAndCap` and
  polynomial-time preorder token construction `buildLPreorder`.
- `Papers/arxiv_2304_02781/Intermediate.lean`: Quasi-polynomial-time bound `computableInO_fixReduction`,
  Theorem `\ref{fix}` (`theorem_fix`, `theorem_fix_set`, `theorem_fix_promise`), and non-vacuity
  witnesses `exists_nondegenerate_fixYes_and_fixNo`.
- `Papers/arxiv_2304_02781/SufficientReasons.lean`: Polynomial-time conjunction-padding reduction
  `suffReasonReduction`, Theorem `\ref{minimum}` (`theorem_minimum_of_ge`, `theorem_minimum`,
  `theorem_minimum_set`, `theorem_minimum_promise`), and non-vacuity witnesses
  `exists_nondegenerate_minSuffReason`.

## Implementation Notes

- **Promise disjointness vs. small-parameter overlap**: In `CslibFrontier`, `PromiseProblem` bundles
  a `Disjoint yes no` proof (`PromiseP` is the class of disjoint promise problems solvable in
  polynomial time). In Theorem `\ref{fix}` (`main.tex:118-125`), when $\kappa > 1 / 2$ the yes-set
  `FixYes κ` and no-set `FixNo κ` overlap on the 1-variable tree $T(x_0) = \neg x_0$ with
  $T(y) \in \{0, 1/2\}$ (`overlap_fixYes_fixNo_of_gt_half`), whereas for $0 < \kappa \le 1 / 2$ they
  are disjoint (`FixPromise κ hκ_half`). Likewise, in Theorem `\ref{minimum}` (`main.tex:60-67`),
  at $n = 1$ we have $1 - 1^\varepsilon = 0$ so yes- and no-conditions overlap on a constant leaf,
  whereas for $n \ge 5$ and $0 < \varepsilon \le 1 / 2$ we have $2 n^\varepsilon < n$ strictly and
  the two sets are disjoint (`MinSuffReasonPromise`). To avoid taking any $n = 1$ shortcut,
  `theorem_minimum_of_ge` proves polynomial-time indistinguishability restricted to `numVars ≥ n₀`
  for *every* threshold `n₀ : ℕ` via the Section 3 reduction, yielding both the unrestricted
  statement `theorem_minimum` (`n₀ = 0`) and the disjoint promise-class theorem
  `theorem_minimum_promise` (`n₀ = 5`).
- **Encoding of decision trees and 1-in-E$k$HS**: Decision trees over `Fin n` are encoded by
  `encFinDecisionTree` as `numVars` in unary paired with the prefix-free preorder token stream of
  `tree.mapQueries Fin.val` (matching standard explicit tree size up to polynomial factors), and
  `OneInEKHS` instances are encoded as framed lists of clauses of binary variable indices
  (`encList (encList encNat)`), with `compressAndCap` normalizing arbitrary variable indices to
  contiguous indices `< numVarsOf φ'` in polynomial time.

## Fidelity Table

| Source label (file:line) | Lean declaration(s) | Hypotheses: source vs Lean | Conclusion: source vs Lean | Definitions used | Fidelity rules checked | Verdict |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Proposition `\ref{hoe}` (`main.tex:106-110`) | `Papers.arxiv_2304_02781.hoeffding_bernoulli_upper`, `Papers.arxiv_2304_02781.hoeffding_bernoulli_lower` | Source assumes $n$ independent Bernoulli random variables $X_1, \dots, X_n$ and $\delta > 0$; Lean quantifies over `{n : ℕ}`, `(p : Fin n → PMF Bool)`, `{δ : ℝ}`, and `(hδ : 0 < δ)` with zero extra typeclasses or callbacks. | Source bounds $\Pr[S_n / n \ge \mathbb{E}[S_n] / n + \delta] \le \exp(-2 \delta^2 n)$; Lean proves the exact inequality on `((PMF.pi p).toOuterMeasure {ω \mid ...}).toReal ≤ Real.exp (-2 * δ ^ 2 * n)` plus the symmetric lower tail. | Reuses `PMF.pi`, `PMF.toOuterMeasure`, and `Cslib.Probability.PMF.pi_sum_ge_mean_add_card_mul` / `pi_sum_le_mean_sub_card_mul` directly on `Bool`. | Checked `n = 0` division-by-zero edge case (`0 / 0 ≥ 0 + δ` is empty for `δ > 0`) and exact normalization by `(n : ℝ)` for `n ≥ 1`. | `FAITHFUL` |
| Theorem (Guruswami–Trevisan, `main.tex:184-187`) | `Papers.arxiv_2304_02781.guruswami_trevisan_one_in_ekhs_npHard`, `Papers.arxiv_2304_02781.exists_one_in_ekhs_half_npHard` | Source quantifies over $\delta > 0$ (implicitly $1/e + \delta < 1$ so soundness is below completeness $1$, instantiated at $1/2$ on line 187); Lean takes `{δ : ℝ}`, `(hδ : 0 < δ)`, `(hδ1 : Real.exp (-1) + δ < 1)` and proves the $1/2$ corollary unconditionally. | Source concludes $\exists k$ such that distinguishing satisfiable 1-in-E$k$HS instances from instances with max satisfied fraction $\le 1/e + \delta$ is NP-hard; Lean proves `∃ k : ℕ, 2 ≤ k ∧ PromiseProblem.NPHard encOneInEKHS (GapOneInEKHS k (Real.exp (-1) + δ))`. | Uses `Cslib.Complexity.PromiseProblem.NPHard`, `PromiseProblem.gapMax`, `Cslib.Complexity.CNF`, `Cslib.PCP.GapThreeSAT`, and explicit `OneInEKHS` (`IsExactKHS`, `SatisfiableOneIn`, `maxSatFracOneIn`). | Proved in full under standard Lean axioms from `GapThreeSAT_npHard` with explicit `ComputableInPolyTime` multi-tape Turing-machine reductions; empty formula edge case guarded in `maxSatFracOneIn`. | `FAITHFUL` |
| Lemma `\ref{cases}` (`main.tex:226-233`) | `Papers.arxiv_2304_02781.lemma_cases_good`, `Papers.arxiv_2304_02781.lemma_cases_bad` | Source takes any partial input $p \in \{1, \bot\}^{k+1}$ to $L_C$ and splits on whether $p$ is good ($z = \bot$ and exactly one $x_{i_j} = \bot$) or bad; Lean takes `{k : ℕ}`, `(p : PartialAssignment (Fin (k + 1)))`, `(hp : IsOneBot p)`, and `(hgood : IsGoodClauseInput p)` vs. `(hbad : ¬IsGoodClauseInput p)`. | Source concludes $L_C(p) = 3/4$ if good and $L_C(p) \le 5/8$ if bad; Lean proves `evalProb (clauseTree k) p = 3 / 4` and `evalProb (clauseTree k) p ≤ 5 / 8`. | Uses `Cslib.DecisionTree`, `Cslib.BitString.PartialAssignment`, `evalProb`, `IsOneBot`, `clauseTree`, and `IsGoodClauseInput`. | Verified for all `k : ℕ` (including `k = 0`, where `IsGoodClauseInput` is false and `evalProb (clauseTree 0) p ≤ 1/2 ≤ 5/8`), wired directly into `BaseTree.lean`. | `FAITHFUL` |
| Theorem `\ref{fix}` (`main.tex:118-125`) | `Papers.arxiv_2304_02781.theorem_fix`, `Papers.arxiv_2304_02781.theorem_fix_set`, `Papers.arxiv_2304_02781.theorem_fix_promise` | Source assumes `SAT` cannot be solved in quasi-polynomial time and quantifies over $\kappa > 0$; Lean takes `(hSAT : SAT ∉ QuasiP encCNF)` and `{κ : ℝ} (hκ : 0 < κ)` (plus `(hκ_half : κ ≤ 1 / 2)` on the disjoint `PromiseP` form). | Source states no polynomial-time algorithm distinguishes $\exists y \in \{1, \bot\}^n, T(y) \ge 1 - \kappa$ from $\neg\exists y \in \{1, \bot\}^n, T(y) \ge \kappa$; Lean proves nonexistence of any `ComputableInPolyTime alg encFinDecisionTree encBool` separating `FixYes κ` from `FixNo κ`, plus `FixPromise κ hκ_half ∉ PromiseP encFinDecisionTree`. | Uses `Cslib.Complexity.SAT`, `encCNF`, `DTIME`, `P`, `PromiseP`, `ComputableInPolyTime`, `FinDecisionTree`, `evalProb`, and `IsOneBot`. | Non-vacuity established for all `κ > 0` on multi-variable trees (`numVars ≥ 2`) in `exists_nondegenerate_fixYes_and_fixNo`; `completions y` always nonempty so `evalProb` never divides by zero. | `FAITHFUL` |
| Theorem `\ref{minimum}` (`main.tex:60-67`) | `Papers.arxiv_2304_02781.theorem_minimum`, `Papers.arxiv_2304_02781.theorem_minimum_of_ge`, `Papers.arxiv_2304_02781.theorem_minimum_set`, `Papers.arxiv_2304_02781.theorem_minimum_promise` | Source assumes `SAT` cannot be solved in quasi-polynomial time and quantifies over $\varepsilon > 0$; Lean takes `(hSAT : SAT ∉ QuasiP encCNF)` and `{ε : ℝ} (hε : 0 < ε)` (plus threshold `(n₀ : ℕ)` in `theorem_minimum_of_ge` and `(hε_half : ε ≤ 1 / 2)` in `theorem_minimum_promise`). | Source states no polynomial-time algorithm distinguishes existence of a $(1 - \varepsilon)$-sufficient reason of size $\le n^\varepsilon$ from nonexistence of an $\varepsilon$-sufficient reason of size $< n - n^\varepsilon$; Lean proves this for every variable threshold `n₀` (`theorem_minimum_of_ge`), unconditionally (`theorem_minimum`), on `P` (`theorem_minimum_set`), and on `PromiseP` (`theorem_minimum_promise`). | Uses `Cslib.DecisionTree`, `Cslib.Complexity.SAT`, `encCNF`, `QuasiP`, `P`, `PromiseP`, `ComputableInPolyTime`, `FinDecisionTreeInput`, and `IsSufficientReason`. | Proved via Section 3's polynomial-time conjunction reduction without trivial `n = 1` overlap shortcuts; joint non-vacuity on `numVars ≥ 5` proved in `exists_nondegenerate_minSuffReason`. | `GENERALIZES` |
