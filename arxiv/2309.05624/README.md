# Linear Optimization Subject to Max-Product Fuzzy Relational Inequalities with Fuzzy Constraints

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Amin Ghodousian and Romina Omidi, *"An exact algorithm for linear optimization problem subject to max-product fuzzy relational inequalities with fuzzy constraints"*, `arXiv:2309.05624v1`, proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The following discrepancies in `paper.tex` (`arXiv:2309.05624v1`) were identified during formalization and resolved with compiling counterexamples on genuine fuzzy data in [`ExamplesAndCounterexamples.lean`](Papers/arxiv_2309_05624/ExamplesAndCounterexamples.lean):

1. **Row vs. Column Index in Definition 1(a) and Empty Dominating Set (`paper.tex:115`)**:
   - *Source statement*: Definition 1(a) defines $I(j) = \{i \in I : a_{ij} > b_j\}$, writing $b_j$ instead of $b_i$, and defines $\bar{x}_j = \min_{i \in I(j)} (b_i / a_{ij})$ without specifying the value when $I(j) = \emptyset$.
   - *Counterexample & resolution*: On a square instance where $b_i \ne b_j$, using $b_j$ yields a box strictly larger than $S(A, b)$ even when every column's literal index set is nonempty (`crispFeasibleSet_ne_typoUpperBound_box`). Using $I(j) = \{i \in I : a_{ij} > b_i\}$ (`dominatingRows`) and $\bar{x}_j = 1$ when $I(j) = \emptyset$ (`maxSol`) yields the exact characterization $S(A, b) = [0, \bar{x}]$ (`crispFeasibleSet_eq_Icc`).

2. **Cost Threshold in Theorem 1(b), Equation (3) (`paper.tex:122`)**:
   - *Source statement*: Equation (3) sets $x_j^* = \bar{x}_j$ if $c_j < b$ and $x_j^* = 0$ if $c_j \ge b$.
   - *Counterexample & resolution*: When $0 < c_j < b_i$ for all $i, j$, the literal formula assigns $x_j^* = \bar{x}_j > 0$ and fails to minimize $c^\top x$ over $S(A, b)$ (`not_isMinOn_typoCrispOptSol`). Minimizing $c^\top x$ over $[0, \bar{x}]$ requires the sign threshold $c_j < 0$ vs. $c_j \ge 0$ (`crispOptSol`, `crispOptSol_isMinOn`).

3. **Index and Parameter Subscripts in Definition 3 and Equation (10) (`paper.tex:180, 197`)**:
   - *Source statement*: Definition 3 writes $\mu_F(X) = \min_{i=1}^n \mu(a_i \varphi x)$ (with $n$ instead of $m$, corrected later on the same line), and Equation (10) writes $B_0 - D_0(a_i \varphi x)$ inside $\min_{i=1}^m$ instead of $B_i - D_i(a_i \varphi x)$.
   - *Counterexample & resolution*: On the $2 \times 3$ benchmark instance, $B_0 - D_0(a_1 \varphi x) \ne \lambda_1(x)$ (`objScaledRow_ne_lambdaRow_benchmark`). Using $B_i - D_i(a_i \varphi x)$ (`lambdaRow`) matches Equation (11) and Definition 4.

4. **Outer Maximum vs. Minimum in Definition 4 (`paper.tex:229`)**:
   - *Source statement*: Definition 4 defines $\Lambda(x) = \max_{i=0}^m \lambda_i(x)$ (and writes $D_I$ in place of $D_i$), whereas Equations (14)–(15) (`paper.tex:237-244`) identify $\Lambda(x)$ with $\min_{i=0}^m \lambda_i(x)$.
   - *Counterexample & resolution*: Maximizing $\max_{i=0}^m \lambda_i(x)$ over $[0, 1]^3$ on the $2 \times 3$ benchmark selects $(1, 1, 0)$ with value $25/2$, violating the fuzzy constraints (`maxLambdaObj_disagrees_on_benchmark`). Defining `bigLambda` as $\min\{\lambda_0(x), \min_{i \in I} \lambda_i(x)\}$ yields the equivalence with Problem (12) and $\mu_T$ (`isMaxOn_totalMembership_iff_isMaxOn_bigLambda`).

5. **Strict vs. Weak Monotonicity of $\lambda_{ij}$ in Corollary 1 (`paper.tex:232`)**:
   - *Source statement*: Corollary 1 asserts that $\lambda_{ij}(x_j)$ is strictly decreasing for all $i \in I$ and $j \in J$.
   - *Counterexample & resolution*: Whenever $a_{ij} = 0$ (in particular after the first simplification resets an entry to $0$), $\lambda_{ij}(t) = B_i$ is constant (`not_strictAnti_lambdaEntry_firstSimplified`). For $d_i > 0$, $\lambda_{ij}$ is antitone when $a_{ij} \ge 0$ (`antitone_lambdaEntry`) and strictly decreasing if and only if $a_{ij} > 0$ (`strictAnti_lambdaEntry_iff`).

6. **Proof Gap in Theorem 3, Corollary 2, and Corollary 3(b) (`paper.tex:252, 255, 294`)**:
   - *Source statement*: The proofs of Theorem 3 and Corollary 3(b) modify a coordinate of $x^*$ to obtain $\lambda_0(x') > \lambda_0(x^*)$ and $\lambda_i(x') \ge \lambda_i(x^*)$ ($i \in I$) and directly conclude $\Lambda(x') > \Lambda(x^*)$; Corollary 2 also states that columns outside $J' = \{j \in J : c_j < 0\}$ vanish at $x^*$.
   - *Resolution*: Because $\Lambda = \min_{i=0}^m \lambda_i$, strictly increasing $\lambda_0$ alone does not strictly increase $\Lambda$ when a row constraint is active ($\lambda_i(x^*) = \Lambda(x^*)$). Convex interpolation between $x'$ and the crisp optimum $x^*$ (where $\lambda_i(x^*) \ge 1 > \Lambda(x_{\mathrm{opt}})$) produces a strict increase in $\Lambda$ (`not_exists_strict_lambda0_improvement`), proving `eq_zero_of_isMaxOn_bigLambda_of_pos` and `eq_one_of_isMaxOn_bigLambda_of_forall_notMem_activeNegCols`. For $c_j = 0$, projection onto $J'$ preserves global optimality (`isMaxOn_projectNegCost_of_isMaxOn`).

7. **Inequality Direction in Lemma 2 and Boundary Conditions in Theorem 4 and Corollary 3 (`paper.tex:276, 279-295`)**:
   - *Source statement*: Lemma 2's proof writes $a_{ij} \ge b_i$ in place of $a_{ij} \le b_i$; Theorem 4 asserts $\lambda_i(x) = \min_{j \in J'_i} \lambda_{ij}(x_j)$ for every $i \in I$; and Corollary 3 states unrestricted equivalence under resetting $a_{i_0 j_0} = 0$ for $j_0 \notin J'_{i_0}$ in (a) and $x_{j_0}^* = 1$ whenever $j_0 \notin J'_i$ for all $i \in I$ in (b).
   - *Counterexamples & resolution*: When $\lambda_i(x) \ge 1$, $J'_i$ may be empty (`activeNegCols_benchmark_highRhs_empty`) or $\min_{j \in J'_i} \lambda_{ij}(x_j)$ may strictly exceed $\lambda_i(x)$ (`lambdaRow_ne_activeNegCols_lambdaEntry`); the row identity holds whenever $\lambda_i(x) < 1$ (`lambdaRow_eq_inf'_activeNegCols`), and the full Problem (17) identity `reducedBigLambda_eq_bigLambda` holds unconditionally on $\{x \in [0, 1]^J : \forall j \notin J',\; x_j = 0\}$ because $\Lambda(x) < 1$. In Corollary 3, if $c_{j_0} = 0$ and $a_{i_0 j_0} > b_{i_0}$, resetting $a_{i_0 j_0}$ to $0$ alters the maximizer set on $[0, 1]^J$ (`resetCrispEntry_zeroCost_not_isMaxOn`), and if $c_{j_0} > 0$, $x_{j_0}^* = 0 \ne 1$ (`not_eq_one_benchmarkSuperOpt_posCost`). Full-cube equivalence holds whenever $a_{i_0 j_0} \le b_{i_0} \lor c_{j_0} \ne 0$ (`isMaxOn_resetCrispEntry_iff`, `isMaxOn_thirdSimplifiedMatrix_iff`), and $x_{j_0}^* = 1$ holds for $j_0 \in J'$ (`eq_one_of_isMaxOn_bigLambda_of_forall_notMem_activeNegCols`).

## Source & Attribution

- **Title**: *An exact algorithm for linear optimization problem subject to max-product fuzzy relational inequalities with fuzzy constraints*
- **Author(s)**: Amin Ghodousian, Romina Omidi
- **Copyright**: Copyright © 2023 Amin Ghodousian, Romina Omidi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.05624 (`arXiv:2309.05624v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

- **Formalized Mathematical Content**: Every definition, lemma, proposition, theorem, corollary, and proof in Sections 2–4 of `arXiv:2309.05624v1` is formalized on Mathlib matrices (`Matrix I J ℝ`), finite index types (`[Fintype I] [Nonempty I] [Fintype J] [Nonempty J]`), dot products (`c ⬝ᵥ x`), order boxes (`Set.Icc (0 : J → ℝ) 1`), and global extrema (`IsMinOn`, `IsMaxOn`), entirely under standard Lean axioms:
  1. **Crisp Max-Product Model (Section 2)**: Box characterization $S(A, b) = [0, \bar{x}]$ (Definition 1, Theorem 1(a)), closed-form linear minimizer $x^*$ over $S(A, b)$ (Theorem 1(b), Equation (3)), and feasibility preservation under the first simplification rule resetting ratio-dominated entries (Theorem 2).
  2. **Fuzzy Constraints & Linearization (Section 3)**: Piecewise-linear constraint and objective membership functions (Equations (4), (7)), crisp and fuzzy violation vectors `CCV` and `FCV` (Definition 2, Equations (5)–(6)), feasibility and total satisfaction memberships $\mu_F, \mu_T$ (Definition 3), benchmark evaluations at $x^*$, strict upper bound $\Lambda(x) < 1$ on $[0, 1]^J$, equivalence between maximizing $\mu_T$, maximizing $\Lambda$, solving the nonlinear auxiliary problem (11)–(12), and solving the linear program (13), super-optimum bounds, and compact global attainment on $[0, 1]^J$.
  3. **Simplification Rules (Section 4)**: Continuity and monotonicity of $\lambda_0, \lambda_i, \lambda_{ij}$ (Corollary 1), active optimality balance $\lambda_0(x^*) = \Lambda(x^*)$, vanishing of positive-cost optimal coordinates (Theorem 3), column reduction to negative-cost indices $J' = \{j \in J : c_j < 0\}$ (Corollary 2), entrywise infimum decompositions over $J$ and active negative-cost indices $J'_i$ (Lemmas 1–2, Theorem 4, Problem (17)), and invariance under the third simplification rule together with saturation $x_{j_0}^* = 1$ for unconstrained negative-cost columns (Corollary 3).
  4. **Concrete Instances & Disproofs**: Closed-form crisp and linearized fuzzy solutions on a rational $2 \times 3$ benchmark, verification of the reported super-optimum on Appendix A Test Problem A.1, and compiling counterexamples on genuine fuzzy data for the statement discrepancies documented in `## Formalization Notes`.
- **Experimental Tables**: Section 5.2 empirical comparisons with meta-heuristic solvers (Tables 3–7 and numerical test data A.2–A.10) report simulation benchmarks rather than mathematical theorems and are outside the formal theorem inventory.

## Module Map

- [`Papers/arxiv_2309_05624/`](Papers/arxiv_2309_05624/): Root umbrella re-exporting all submodules.
- [`Papers/arxiv_2309_05624/CrispModel.lean`](Papers/arxiv_2309_05624/CrispModel.lean): Definitions and theorems for Section 2 (`IsFuzzyMatrix`, `IsFuzzyVec`, `maxProdRow`, `crispFeasibleSet`, `dominatingRows`, `maxSol`, `crispFeasibleSet_eq_Icc`, `crispOptSol`, `crispOptSol_isMinOn`, `firstSimplifiedMatrix`, `crispFeasibleSet_firstSimplifiedMatrix`).
- [`Papers/arxiv_2309_05624/FuzzyDefs.lean`](Papers/arxiv_2309_05624/FuzzyDefs.lean): Definitions and basic APIs for Sections 3–4 (`rampMembership`, `constraintMembership`, `bestTargetObj`, `objMembership`, `crispViolation`, `fuzzyViolation`, `feasibilityMembership`, `totalMembership`, `IsSuperOptimum`, `lambda0`, `lambdaRow`, `lambdaEntry`, `bigLambda`, `IsNonlinearAuxFeasible`, `IsLinearizedFeasible`, `negCostCols`, `projectNegCost`, `extendFromNegCost`, `activeNegCols`, `reducedBigLambda`, `thirdSimplifiedMatrix`).
- [`Papers/arxiv_2309_05624/Linearization.lean`](Papers/arxiv_2309_05624/Linearization.lean): Violation characterizations, benchmark identities at $x^*$, `bigLambda_lt_one`, `totalMembership_eq_max_zero_bigLambda`, `isMaxOn_totalMembership_iff_isMaxOn_bigLambda`, super-optimum properties, `isLinearizedOptimal_iff_isMaxOn_totalMembership`, and `exists_isLinearizedOptimal`.
- [`Papers/arxiv_2309_05624/SimplificationRules.lean`](Papers/arxiv_2309_05624/SimplificationRules.lean): Continuity and monotonicity lemmas, `not_exists_strict_lambda0_improvement`, `eq_zero_of_isMaxOn_bigLambda_of_pos`, `isMaxOn_submatrix_iff_extendFromNegCost`, `lambdaRow_eq_inf'_lambdaEntry`, `one_le_lambdaEntry_of_le`, `lambdaRow_eq_inf'_activeNegCols`, `reducedBigLambda_eq_bigLambda`, `isMaxOn_thirdSimplifiedMatrix_iff`, and `eq_one_of_isMaxOn_bigLambda_of_forall_notMem_activeNegCols`.
- [`Papers/arxiv_2309_05624/ExamplesAndCounterexamples.lean`](Papers/arxiv_2309_05624/ExamplesAndCounterexamples.lean): Worked $2 \times 3$ closed-form benchmark, Test Problem A.1 verification, and compiling counterexamples for every item in `## Formalization Notes`.
