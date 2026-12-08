# Measures of Contextuality in Cyclic Systems and the Negative Probabilities Measure `CNT3`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Giulio Camillo and Víctor H. Cervantes, *"Measures of contextuality in
cyclic systems and the negative probabilities measure CNT3"* (`arXiv:2305.16574v1`,
`main.tex`).

## Formalization Notes

All notes below compare the compiled LaTeX source (`main.tex`,
`arXiv:2305.16574v1`) against the Lean 4 formalization in `Papers.arxiv_2305_16574`. Each note
is accompanied by a compiling counterexample theorem on canonical carriers satisfying all standing
assumptions of the source paper, together with the repaired construction used in the proofs.

---

### 1. Lemma 2.1 Proof: Shifting Inside $\mathcal{H}_v$ and Arbitrary Choice of $v \in V$ (`main.tex:724, 730–743`, Eq. (27))

- **Source text**: The proof of Lemma 2.1 selects any index $v \in V$
  (states matching a chosen zero-probability connection event) and defines
  $$
  \mathcal{H}_v = \left\{ \mathbf{x} \in \mathbb{R}^{2^{2n}} :
    \mathbf{1}^\top (\mathbf{x} - \mathbf{e}_v) = 1 + \tfrac{1}{2}\mathrm{CNT}_3
    \text{ and } \mathbf{M}_{(.)}(\mathbf{x} - \mathbf{e}_v) = \mathbf{q}^*_{(.)} \right\},
  $$
  choosing a nonnegative vector $\mathbf{w}^* \in \mathcal{H}_v$ with $w^*_v = 0$ and setting
  $\mathbf{y}^* = \mathbf{w}^* - \tfrac{1}{2}\mathrm{CNT}_3\,\mathbf{e}_v$.
- **Note**:
  1. Subtracting $\mathbf{e}_v$ inside the defining equations forces
     $\mathbf{1}^\top \mathbf{x} = 2 + \tfrac{1}{2}\mathrm{CNT}_3$, so
     $\mathbf{y} = \mathbf{x} - \tfrac{1}{2}\mathrm{CNT}_3\,\mathbf{e}_v$ has coordinate sum
     $(2 + \tfrac{1}{2}\mathrm{CNT}_3) - \tfrac{1}{2}\mathrm{CNT}_3 = 2 \ne 1$ and therefore cannot
     be a normalized quasi-coupling (`literalHv`, `not_isCNT3QuasiCoupling_of_mem_literalHv`, and
     `exists_literalHv_of_single_neg_quasiCoupling` in [`PyramidReduction.lean`](Papers/arxiv_2305_16574/PyramidReduction.lean);
     concrete witness on `ex1System` at $\mathbf{e}_{14}$ in `ex1_literalHv_counterexample` in
     [`Examples.lean`](Papers/arxiv_2305_16574/Examples.lean)). The authors' later equation
     $\mathbf{M}_{(.)}\mathbf{w}^* = \mathbf{q}^*_{(.)}$ (`main.tex:813`) reflects the intended
     unshifted affine hyperplane `activeAffineHyperplane`, where
     $\mathbf{1}^\top \mathbf{w}^* = 1 + \tfrac{1}{2}\mathrm{CNT}_3$ and
     $\mathbf{M}_{(.)}\mathbf{w}^* = \mathbf{q}^*_{(.)}$.
  2. Even with the corrected shift, an arbitrary $v \in V$ need not admit any nonnegative
     $\mathbf{w}^* \in \mathcal{H}_v$: on any contextual cyclic system with maximizing odd subset
     $F$, nonnegative feasibility of $\mathbf{M}_{(.)}\mathbf{w}^* = \mathbf{q}^*_{(.)}$ forces
     $v$ to violate $2n - 1$ edges of $F$ (`card_badEdges_eq_of_nonneg_shiftedProbVec`,
     `no_nonneg_activeAffineHyperplane_of_card_badEdges_ne` in
     [`PyramidReduction.lean`](Papers/arxiv_2305_16574/PyramidReduction.lean)). On `ex1System`, state $\mathbf{e}_{32}$
     belongs to the zero-probability connection event `FullRow.conn 0 true false` yet violates
     only $3 \ne 5$ edges of $\{0, 2, 4\}$, admitting no nonnegative vector in
     `activeAffineHyperplane ex1System` (`ex1_zeroConn_no_nonneg_activeAffineHyperplane` in
     [`Examples.lean`](Papers/arxiv_2305_16574/Examples.lean)).
- **Formalization**: Select $v$ violating $2n - 1$ edges of the maximizing odd subset $F$
  (`exists_state_compl_singleton_badEdges` in [`CycleParity.lean`](Papers/arxiv_2305_16574/CycleParity.lean)), which always
  lies in $V$ and guarantees a nonnegative $\mathbf{w}^* \in \mathcal{H}_v$ with $w^*_v = 0$,
  yielding `exists_cnt3Optimal_single_neg` in [`Proportionality.lean`](Papers/arxiv_2305_16574/Proportionality.lean).

---

### 2. Lemma 2.2 Proof: Redundant Half-Space $\mathbf{1}^\top \mathbf{x} \le 1$ in $\mathcal{Q}_{U'}$ (`main.tex:798–815`, Eq. (29))

- **Source text**: Equation (29) defines the complementary half-space intersection as
  $$
  \mathcal{Q}_{U'} = \left\{ \mathbf{x} \in \mathbb{R}^{2^{2n}} :
    \mathbf{M}_{U'}\mathbf{x} \le \mathbf{p}^*_{U'} \text{ and } \mathbf{1}^\top \mathbf{x} \le 1 \right\},
  $$
  and `main.tex:815` asserts $\mathbf{w}^* \in \mathcal{Q}_{U'}$ where
  $\mathbf{w}^* = \mathbf{y}^* - \mathbf{y}^*_v \mathbf{e}_v$.
- **Note**: Because $\mathbf{1}^\top \mathbf{w}^* = 1 + \tfrac{1}{2}\mathrm{CNT}_3 > 1$ for
  every contextual cyclic system, $\mathbf{w}^*$ violates $\mathbf{1}^\top \mathbf{x} \le 1$ and so
  $\mathbf{w}^* \notin \mathcal{Q}_{U'}$ under the literal definition
  `pyramidInactiveHalfspacesLiteral` (`mem_activeAffineHyperplane_location` in
  [`PyramidReduction.lean`](Papers/arxiv_2305_16574/PyramidReduction.lean)).
- **Formalization**: Because $\mathcal{Q}_U$ (`pyramidActiveHalfspaces`) already includes
  $\mathbf{1}^\top \mathbf{x} \le 1$, omitting $\mathbf{1}^\top \mathbf{x} \le 1$ from
  $\mathcal{Q}_{U'}$ (`pyramidInactiveHalfspaces`) preserves the decomposition
  $\mathcal{Q}_n = \mathcal{Q}_U \cap \mathcal{Q}_{U'}$ (`quasiCouplingPyramid_eq_inter`) while
  restoring $\mathbf{w}^* \in \mathcal{Q}_{U'}$ (`mem_activeAffineHyperplane_location`).

---

### 3. Lemma 2.2 Proof: Omitted Nonnegativity Guard $\mathbf{w}^* - \mathbf{x} \ge \mathbf{0}$ in Eqs. (30)–(31) (`main.tex:818–914`)

- **Source text**: Tasks `lp:y_to_z_full` (`main.tex:818–832`, Eq. (30)) and `lp:y_to_z_short`
  (`main.tex:873–885`, Eq. (31)) minimize $\mathbf{1}^\top \mathbf{x}$ subject to
  $\mathbf{M}_{(.)}(\mathbf{w}^* - \mathbf{x}) \le \mathbf{p}^*_{(.)}$, $\mathbf{x} \ge \mathbf{0}$,
  $\mathbf{1}^\top(\mathbf{w}^* - \mathbf{x}) \le 1$, and $x_v = 0$, without enforcing
  $\mathbf{w}^* - \mathbf{x} \ge \mathbf{0}$. The proof asserts $\mathbf{1}^\top \mathbf{x}^* \ge
  -2\mathbf{y}^*_v = \mathrm{CNT}_3$ (`main.tex:843`), that $\mathbf{z}^* = \mathbf{w}^* -
  \mathbf{x}^*$ solves `lp:CNTF` (`main.tex:913–914`), and that $\mathbf{M}_w \mathbf{x}^* =
  \mathbf{M}_w \mathbf{w}^* - \mathbf{p}^*_w$ (`main.tex:903`).
- **Note**: For *every* contextual cyclic system of rank $n \ge 3$, omitting
  $\mathbf{w}^* - \mathbf{x} \ge \mathbf{0}$ allows a 3-state fractional vector $\mathbf{x}$
  (`exists_y_to_z_unguarded_gap_witness` in [`PyramidReduction.lean`](Papers/arxiv_2305_16574/PyramidReduction.lean))
  that is feasible in both `IsYToZFullFeasible` and `IsYToZShortFeasible` with total mass
  $\mathbf{1}^\top \mathbf{x} = \tfrac{3}{4}\mathrm{CNT}_3 < \mathrm{CNT}_3 = -2\mathbf{y}^*_v$,
  for which $\mathbf{w}^* - \mathbf{x}$ has strictly negative coordinates and therefore is not
  `CNTF`-feasible.
- **Formalization**: Adding the explicit nonnegativity guard $\mathbf{x} \le \mathbf{w}^*$
  (`IsYToZGuardedFeasible`) makes feasible $\mathbf{x}$ correspond bijectively to
  `CNTF`-feasible couplings $\mathbf{z} = \mathbf{w}^* - \mathbf{x} \le \mathbf{w}^*$
  (`isYToZGuardedFeasible_iff_cntfFeasible_le` in [`PyramidReduction.lean`](Papers/arxiv_2305_16574/PyramidReduction.lean)).
  Constructing the $(2n - 1)$-sparse vector $\mathbf{x}^*$ supported on the $2n - 1$ single-bad-edge
  states $t_k$ with weights $\alpha = \tfrac{1}{2}\mathrm{CNT}_3$ satisfies $\mathbf{x}^* \le
  \mathbf{w}^*$, makes $\mathbf{z}^* = \mathbf{w}^* - \mathbf{x}^*$ optimal for `CNTF` at
  $\ell_1$-distance $n\,\mathrm{CNT}_3$ (`exists_cntfOptimal_of_single_neg` in
  [`Proportionality.lean`](Papers/arxiv_2305_16574/Proportionality.lean)), and covers the removed active row $e_0$ with
  excess $(\mathbf{M}_w \mathbf{x}^*)_{e_0} = n\,\alpha > \alpha$.

---

### 4. Example 2.1: Printed Defective Coupling $\mathbf{z}^*$ (`main.tex:1069–1078`)

- **Source text**: For the symmetric rank-3 system $\mathcal{R}_3$ (`ex1System`), Example 2.1
  prints
  $$
  \mathbf{z}^* = \frac{1}{16}
    \left( 0\hat{\mathbf{x}}_1 + 2\hat{\mathbf{x}}_2 + 3\hat{\mathbf{x}}_3 +
      2\hat{\mathbf{x}}_4 + 2\hat{\mathbf{x}}_5 + 3\hat{\mathbf{x}}_6 \right).
  $$
- **Note**: In `ex1System`, the connection event $\{T_1^1 = 1, T_1^3 = 0\}$ has probability
  $0$, whereas under the printed vector `ex1PrintedZ` its marginal weight is
  $\tfrac{1}{24} \ne 0$ (`ex1PrintedZ_conn0_violation` in [`Examples.lean`](Papers/arxiv_2305_16574/Examples.lean)). More
  strongly, under *every* basis bijection `Fin 64 ≃ CyclicState 3`, `ex1PrintedZOfEquiv` assigns
  strictly positive weight to 9 basis vectors while at most 8 deterministic states satisfy all
  zero-probability connection conditions, so `ex1PrintedZOfEquiv` is never `CNTF`-feasible
  (`not_isCNTFFeasible_ex1PrintedZ_of_equiv`).
- **Formalization**: Taking weights $\tfrac{1}{16}(0, 2, 4, 0, 2, 4)$ (`ex1ZStar` in
  [`Examples.lean`](Papers/arxiv_2305_16574/Examples.lean)) satisfies all `CNTF` constraints, achieves
  $\mathrm{CNTF}(\mathcal{R}_3) = \tfrac{1}{4}$ (`isCNTFOptimal_ex1ZStar`, `cntf_ex1System`), and
  realizes $\|\mathbf{y}^* - \mathbf{z}^*\|_1 = \tfrac{3}{8} = 3\,\mathrm{CNT}_3$
  (`l1Dist_ex1YStar_ex1ZStar`).

---

### 5. Example 2.2: Third-Bunch Joint Distribution Table Orientation (`main.tex:1092–1098` vs. `1103–1116`, Eq. (34))

- **Source text**: Eq. (34) presents the third bunch of $\mathcal{R}'_3$ as a $2 \times 2$ table
  with columns $R_3^3 \in \{0, 1\}$ and rows $R_1^3 \in \{0, 1\}$, placing $\tfrac{7}{16}$ at
  $(R_3^3 = 1, R_1^3 = 0)$ and $\tfrac{3}{8}$ at $(R_3^3 = 0, R_1^3 = 1)$, while the accompanying
  reduced vector $\mathbf{p}^*$ (`main.tex:1103–1116`) lists the fifth marginal
  $\Pr(R_3^3 = 1) = \tfrac{7}{16}$, the sixth marginal $\Pr(R_1^3 = 1) = \tfrac{1}{2}$, and the
  third connection $\Pr(T_3^3 = 1, T_3^2 = 1) = \tfrac{7}{16}$.
- **Note**: Reading the table literally as column $R_3^3$ and row $R_1^3$
  (`ex2LiteralTableSystem` in [`Examples.lean`](Papers/arxiv_2305_16574/Examples.lean)) yields
  $\Pr(R_3^3 = 1) = \tfrac{7}{16} + \tfrac{1}{16} = \tfrac{1}{2} \ne \tfrac{7}{16}$
  (`ex2LiteralTableSystem_margin_two_false`), conflicting with $\mathbf{p}^*$ and with the
  subsequent vectors $\mathbf{y}^*$ and $\mathbf{z}^*$.
- **Formalization**: Transposing the off-diagonal entries of the third bunch so that
  $\Pr(R_3^3 = 0, R_1^3 = 1) = \tfrac{7}{16}$ and $\Pr(R_3^3 = 1, R_1^3 = 0) = \tfrac{3}{8}$
  (`ex2ThirdBunch`, `ex2System` in [`Examples.lean`](Papers/arxiv_2305_16574/Examples.lean)) matches $\mathbf{p}^*$
  (`ex2System_reducedProbVec`) and verifies `isCNT3Optimal_ex2YStar`, `isCNTFOptimal_ex2ZStar`,
  $\mathrm{CNT}_3 = \tfrac{1}{8}$, and $\mathrm{CNTF} = \tfrac{1}{4}$.

## Source & Attribution

- **Title**: *Measures of contextuality in cyclic systems and the negative probabilities measure CNT3*
- **Author(s)**: Giulio Camillo, Víctor H. Cervantes
- **Copyright**: Copyright © 2023 Giulio Camillo, Víctor H. Cervantes (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.16574 (`arXiv:2305.16574v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized scope**: All compiled mathematical definitions, constructions, lemmas, propositions, Theorem 2.1, Corollary 2.1, Eq. (25) consistification invariance, and worked rank-3 Examples 2.1–2.2 from Sections 1, 1.1, 1.2, and 2 of `main.tex` (`\label{fig:setC}`, Theorem 2.1, Corollary 2.1, and `\label{ex:incons_connected}`).
- **Discussion prose**: Section 3 (`main.tex:1164–1206`) surveys Eq. (35) linking external measures $\mathrm{CNT}_0 = \mathrm{CNT}_1 = \mathrm{CNT}_2 = \tfrac{1}{2}\mathrm{CNTF}$ from cited prior papers without defining $\mathrm{CNT}_0, \mathrm{CNT}_1, \mathrm{CNT}_2$ or proving those external identities in the source text; the new relation proved in this paper, $\mathrm{CNTF}(\mathcal{R}_n) = (n - 1)\,\mathrm{CNT}_3(\mathcal{R}_n)$, is formalized unconditionally for all cyclic systems of rank $n \ge 2$.
- **Statement notes**: Five discrepancies identified during formalization in the Section 2 proofs and Examples 2.1–2.2 are recorded in `## Formalization Notes`, together with compiling counterexample theorems and repaired constructions.

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2305_16574/`](Papers/arxiv_2305_16574/) | Top-level export importing all eight paper modules |
| [`Defs.lean`](Papers/arxiv_2305_16574/Defs.lean) | Binary CbD systems (`BinarySystem`), multimaximal couplings, cyclic systems (`CyclicSystem`), content bit-flips, and consistification |
| [`LinearPrograms.lean`](Papers/arxiv_2305_16574/LinearPrograms.lean) | Global state space `CyclicState`, full ($12n \times 2^{2n}$) and reduced ($4n \times 2^{2n}$) matrices, `IsNoncontextual`, `CNT3` / `CNTF` LPs, and pyramid `quasiCouplingPyramid` |
| [`Consistification.lean`](Papers/arxiv_2305_16574/Consistification.lean) | Invariance `cntf_consistify_eq` ($\mathrm{CNTF}(\mathcal{R}_n^\ddagger) = \mathrm{CNTF}(\mathcal{R}_n)$) |
| [`CycleGluing.lean`](Papers/arxiv_2305_16574/CycleGluing.lean) | Cycle-indexed vertices/edges (`cycleVertex`, `cycleEdgeRow`) and inductive nonnegative cycle gluing (`cycle_gluing`) |
| [`CycleParity.lean`](Papers/arxiv_2305_16574/CycleParity.lean) | Odd-subset parity (`badEdges`), mutual exclusivity of odd violations, exact `cnt3_eq_max_zero_div`, and single-negative gluing |
| [`PyramidReduction.lean`](Papers/arxiv_2305_16574/PyramidReduction.lean) | Pyramid decomposition $\mathcal{Q}_n = \mathcal{Q}_U \cap \mathcal{Q}_{U'}$, hyperplane $\mathcal{H}_v$, `y`-to-`z` LP reductions, and Section 2 counterexamples |
| [`Proportionality.lean`](Papers/arxiv_2305_16574/Proportionality.lean) | Lemmas 2.1–2.3, Theorem 2.1 (`cntf_eq_sub_one_mul_cnt3`), Corollary 2.1 (`cnt3_consistify`), and probability-measure characterizations |
| [`Examples.lean`](Papers/arxiv_2305_16574/Examples.lean) | Consistently and inconsistently connected rank-3 systems (Examples 2.1 and 2.2) plus formal counterexamples and repairs |

## Formalized Results

- **Section 1 & 1.1 (`Defs.lean`)**: `BinarySystem`, `BinarySystem.IsConsistentlyConnected`, `multimaximalCoupling`, `multimaximalCoupling_prob_eq_ge`, `IsCyclicBinarySystem`, `IsCyclicBinarySystem.two_le_card_context`, `IsCyclicBinarySystem.two_le_card_content`, `BinarySystem.consistify`, `BinarySystem.isConsistentlyConnected_consistify`, `CyclicSystem`, `CyclicSystem.isCyclicBinarySystem_toBinarySystem`, `CyclicSystem.flipContent`, `CyclicSystem.consistify`, `CyclicSystem.isConsistentlyConnected_consistify`.
- **Section 1.2 (`LinearPrograms.lean`, `Consistification.lean`, `Proportionality.lean`)**: `fullIncidence_mulVec_eq_iff_reduced`, `isNoncontextual_iff_reduced`, `isCNT3SplitOptimal_iff`, `convex_quasiCouplingPyramid`, `isCNT3QuasiCoupling_iff_mem_pyramid_and_sum_eq_one`, `cntf_consistify_eq`, `IsCNT3Optimal.nonneg_iff_isNoncontextual`, `IsCNTFOptimal.sum_eq_one_iff_isNoncontextual`.
- **Section 2 Geometry & Reduction (`PyramidReduction.lean`)**: `card_activeRowSet`, `card_activeJointRows`, `quasiCouplingPyramid_eq_inter`, `mem_activeAffineHyperplane_location`, `not_isCNT3QuasiCoupling_of_mem_literalHv`, `add_unit_mem_literalHv`, `exists_literalHv_of_single_neg_quasiCoupling`, `card_badEdges_eq_of_nonneg_shiftedProbVec`, `no_nonneg_activeAffineHyperplane_of_card_badEdges_ne`, `isYToZFullFeasible_iff_short`, `isYToZGuardedFeasible_iff_cntfFeasible_le`, `exists_y_to_z_unguarded_gap_witness`.
- **Lemma 2.1 (`Proportionality.lean`)**: `exists_cnt3Optimal_single_neg`.
- **Lemma 2.2 (`Proportionality.lean`)**: `exists_cntfOptimal_of_single_neg` (with `IsContextual.cntf_eq_maxOddViolation`, `cntf_eq_max_zero`).
- **Lemma 2.3 (`Proportionality.lean`)**: `l1Dist_eq_cntf_add_cnt3`.
- **Theorem 2.1 (`Proportionality.lean`)**: `cntf_eq_sub_one_mul_cnt3`.
- **Corollary 2.1 (`Proportionality.lean`)**: `cnt3_consistify`, `IsContextual.cnt3_consistify_lt`, `cnt3_consistify_ne_of_isContextual`, `isNoncontextual_iff_cntf_eq_zero`.
- **Examples 2.1 & 2.2 (`Examples.lean`)**: `ex1System`, `ex1System_isConsistentlyConnected`, `isCNT3Optimal_ex1YStar`, `cnt3_ex1System`, `isCNTFOptimal_ex1ZStar`, `cntf_ex1System`, `l1Dist_ex1YStar_ex1ZStar`, `cntf_ex1System_eq_two_mul_cnt3`, `ex1_literalHv_counterexample`, `ex1_zeroConn_no_nonneg_activeAffineHyperplane`, `not_isCNTFFeasible_ex1PrintedZ_of_equiv`; `ex2System`, `not_isConsistentlyConnected_ex2System`, `ex2LiteralTableSystem_margin_two_false`, `isCNT3Optimal_ex2YStar`, `cnt3_ex2System`, `isCNTFOptimal_ex2ZStar`, `cntf_ex2System`, `l1Dist_ex2YStar_ex2ZStar`, `cntf_ex2System_eq_two_mul_cnt3`.
