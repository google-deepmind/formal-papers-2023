# Formalization of `arxiv-2312.13180`: *Adaptive Partitioning for Chance-Constrained Problems with Finite Support*

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `0`-`sorry`, standard Lean axioms Lean 4 (`v4.36.0`, `module` system) formalization of:

> Marius Roland, Alexandre Forel, and Thibaut Vidal, *Adaptive Partitioning for Chance-Constrained Problems with Finite Support*, `arXiv:2312.13180`.

---

## Formalization Notes

*Adaptive Partitioning for Chance-Constrained Problems with Finite Support* (Marius Roland, Alexandre Forel, and Thibaut Vidal).

Every repair hypothesis added during formalization corresponds to a difference from the source statement in the literal source statement and is certified below under the 4-point formalization notes, with self-contained counterexamples (under standard Lean axioms) compiled in `Papers/arxiv-2312.13180/ErrataWitnesses.lean` (`Papers.arxiv_2312_13180.ErrataWitnesses`).

---

### Note 1 — Infimum Attainment on Modified Partitions ($\mathcal{R}$ and $\mathcal{M}$)

1. **Exact source location**:
   - `chapters/3-splits.tex`, Theorem 1 (lines 173–187).
   - `chapters/4-merging.tex`, Corollary 3 (lines 65–77, especially line 74: *"Let $\underline{x}^{\mathcal{M}}$ be the optimal solution of Model (5) with $\mathcal{M}$"*) and Theorem 2 (lines 112–122).
2. **Mathematical explanation**:
   - On an arbitrary (non-closed or non-compact) decision set $\mathcal{X} \subseteq \mathbb{R}^n$, even with a continuous linear objective $f(x) = c^\top x$ bounded below on $\mathcal{X}$, closed halfspace scenario sets $\mathcal{X}^s$, unique optimality of $\underline{x}$ on $\mathcal{P}$, infeasibility of $\underline{x}$ on both $\mathcal{R}$ and $\mathcal{M}$, and a strict single-subset cost gap $\min_{C \in \mathcal{N}^{\mathcal{R}}} v_C > v^{\mathrm{LB}}(\mathcal{P})$, the modified lower-bound problem on $\mathcal{R}$ or $\mathcal{M}$ need not attain its infimum. A minimizing sequence $(x_k)_{k \ge 1}$ feasible for $\mathcal{R}$ (and hence for any merger $\mathcal{M}$ of $\mathcal{R}$) can satisfy $f(x_k) \downarrow v^{\mathrm{LB}}(\mathcal{P})$ without converging inside $\mathcal{X}$, yielding $v^{\mathrm{LB}}(\mathcal{R}) = v^{\mathrm{LB}}(\mathcal{M}) = v^{\mathrm{LB}}(\mathcal{P})$ instead of strict inequality $>$.
   - Specifically, take $S = \{0, 1, 2, 3, 4\}$, $\tau = 2/5$ ($\lfloor \tau \lvert S \rvert \rfloor = 2$), $\mathcal{X} = \{(0, 0), (5, 0)\} \cup \{(t, 1) : t > 0\} \subseteq \mathbb{R}^2$, $f(x_0, x_1) = x_0$, $\mathcal{X}^0 = \mathcal{X}^1 = \mathbb{R}^2$, $\mathcal{X}^2 = \{x : x_0 + 5 x_1 \ge 5\}$, $\mathcal{X}^3 = \mathcal{X}^4 = \{x : x_0 \ge 5\}$, and $\mathcal{P} = \{\{0\}, \{1\}, \{2\}, \{3, 4\}\}$ ($\lvert \mathcal{P} \rvert = 4 > 2$). Then $\underline{x} = (0, 0)$ is the unique lower-partition optimal solution on $\mathcal{P}$ ($v^{\mathrm{LB}}(\mathcal{P}) = 0$) and violates $3 > 2$ scenarios; Algorithm 2 produces $\mathcal{R} = \bot$ ($\min_{C \in \mathcal{N}^{\mathcal{R}}} v_C = \min(v_{\{3\}}, v_{\{4\}}) = 5 > 0$) excluding $(0, 0)$, and Algorithm 3 produces a merger $\mathcal{M}$ of size $4$ excluding $(0, 0)$; yet $(t, 1) \in \mathcal{X}$ violates only $\{3\}$ and $\{4\}$ ($2 \le 2$) for all $t > 0$ with $f(t, 1) = t \to 0$, so $v^{\mathrm{LB}}(\mathcal{R}) = v^{\mathrm{LB}}(\mathcal{M}) = v^{\mathrm{LB}}(\mathcal{P}) = 0$.
3. **Compiling Lean counterexample**:
   - `Papers.arxiv_2312_13180.ChanceConstrained.erratum_strict_lower_bound_without_attainment` in `Papers/arxiv_2312_13180/ErrataWitnesses.lean`.
4. **Sharp amended theorems and unconditional general cases**:
   - Sharp attainment-or-infeasibility theorems:
     - `Papers.arxiv_2312_13180.ChanceConstrained.IsAlgRefinementOutput.lowerPartitionVal_lt_and_isLeast` and `Papers.arxiv_2312_13180.ChanceConstrained.algRefinement_lowerPartitionVal_lt_and_isLeast` (`Papers/arxiv_2312_13180/Refinement.lean`).
     - `Papers.arxiv_2312_13180.ChanceConstrained.lowerPartitionVal_lt_of_unique_optimal_not_feasible_merger`, `Papers.arxiv_2312_13180.ChanceConstrained.IsAlgMergeOutput.lowerPartitionVal_lt`, `Papers.arxiv_2312_13180.ChanceConstrained.algMerge_lowerPartitionVal_lt`, `Papers.arxiv_2312_13180.ChanceConstrained.IsAlgRefinementOutput.algMerge_card_and_lowerPartitionVal_lt`, and `Papers.arxiv_2312_13180.ChanceConstrained.algMerge_algRefinement_card_and_lowerPartitionVal_lt` (`Papers/arxiv_2312_13180/Merging.lean`).
   - Unconditional specializations on finite decision sets (`Xset.Finite`) and on compact decision sets (`IsCompact Xset`) with closed scenario sets (`∀ s, IsClosed (Xs s)`) and lower-semicontinuous objective (`LowerSemicontinuousOn f Xset`) — covering both binary and bounded polyhedral CCSPs studied in the paper:
     - `Papers.arxiv_2312_13180.ChanceConstrained.IsAlgRefinementOutput.lowerPartitionVal_lt_and_isLeast_of_finite` and `Papers.arxiv_2312_13180.ChanceConstrained.IsAlgRefinementOutput.lowerPartitionVal_lt_and_isLeast_of_compact` (`Papers/arxiv_2312_13180/Refinement.lean`).
     - `Papers.arxiv_2312_13180.ChanceConstrained.lowerPartitionVal_lt_merger_of_finite`, `Papers.arxiv_2312_13180.ChanceConstrained.lowerPartitionVal_lt_merger_of_isCompact`, `Papers.arxiv_2312_13180.ChanceConstrained.algMerge_lowerPartitionVal_lt_of_finite`, `Papers.arxiv_2312_13180.ChanceConstrained.algMerge_lowerPartitionVal_lt_of_isCompact`, `Papers.arxiv_2312_13180.ChanceConstrained.algMerge_algRefinement_card_and_lowerPartitionVal_lt_of_finite`, and `Papers.arxiv_2312_13180.ChanceConstrained.algMerge_algRefinement_card_and_lowerPartitionVal_lt_of_isCompact` (`Papers/arxiv_2312_13180/Merging.lean`).

---

### Note 2 — Omitted Partition-Cardinality Threshold $\lfloor \tau \lvert S \rvert \rfloor < \lvert \mathcal{P} \rvert$ in Merger Construction

1. **Exact source location**:
   - `chapters/4-merging.tex`, Proposition 8 (lines 82–106) and Theorem 2 (lines 112–122).
   - `algorithms/merge.tex`, Algorithm 3 (lines 11–18).
2. **Mathematical explanation**:
   - As noted informally in Remark 1 (`chapters/3-splits.tex`, line 31), whenever $\lvert \mathcal{M} \rvert \le \lfloor \tau \lvert S \rvert \rfloor$, the equiprobable partitioned chance constraint $\sum_{B \in \mathcal{M}} z_B \ge \lvert \mathcal{M} \rvert - \lfloor \tau \lvert S \rvert \rfloor$ reduces to $\sum_{B \in \mathcal{M}} z_B \ge 0$, which is satisfied by **every** $x \in \mathcal{X}$. However, Proposition 8, Algorithm 3, and Theorem 2 omit the hypothesis $\lvert \mathcal{P} \rvert > \lfloor \tau \lvert S \rvert \rfloor$ (while the proof of Proposition 8, lines 103 and 105, splits into Case 1: $\lvert \mathcal{P} \rvert = \lfloor \tau \lvert S \rvert \rfloor + 1$ and Case 2: $\lvert \mathcal{P} \rvert \ge \lfloor \tau \lvert S \rvert \rfloor + 2$).
   - Even on a two-point finite set $\mathcal{X} = \{(0, 0), (4, 4)\}$ with $\lvert S \rvert = 4$, $\tau = 1/2$ ($\lfloor \tau \lvert S \rvert \rfloor = 2$), $\mathcal{P} = \{S\}$ ($\lvert \mathcal{P} \rvert = 1 \le 2$), $\mathcal{X}^s = \{x : x_0 \ge 4 \land x_1 \ge 4\}$, and $f(x) = x_0 + x_1$, the point $\underline{x} = (0, 0)$ is uniquely optimal on $\mathcal{P}$ ($v^{\mathrm{LB}}(\mathcal{P}) = 0$) and JCC-infeasible, and Algorithm 2 produces $\mathcal{R}$ of size $3$ excluding $(0, 0)$ with $\min_{C \in \mathcal{N}^{\mathcal{R}}} v_C = 8 > 0$, yet **every** partition $\mathcal{M}$ of size $\lvert \mathcal{M} \rvert = \lvert \mathcal{P} \rvert = 1$ admits $(0, 0)$ and has $v^{\mathrm{LB}}(\mathcal{M}) = 0 = v^{\mathrm{LB}}(\mathcal{P})$ (and Algorithm 3 lacks $\mu + 1 = 3$ feasible blocks in $\mathcal{R}$ to merge in its `else` branch).
   - Note: Proposition 9 does **not** require this repair because its hypothesis that $y$ is infeasible on $\mathcal{P}$ already implies $\lvert \mathcal{P} \rvert > \lfloor \tau \lvert S \rvert \rfloor$ whenever $y \in \mathcal{X}$.
3. **Compiling Lean counterexample**:
   - `Papers.arxiv_2312_13180.ChanceConstrained.erratum_merger_without_card_parts_gt_floor` in `Papers/arxiv_2312_13180/ErrataWitnesses.lean`.
4. **Sharp amended theorems**:
   - `Papers.arxiv_2312_13180.ChanceConstrained.isAlgMergeOutput_algMerge`, `Papers.arxiv_2312_13180.ChanceConstrained.exists_merger_card_eq_not_feasible`, `Papers.arxiv_2312_13180.ChanceConstrained.algMerge_lowerPartitionVal_lt`, `Papers.arxiv_2312_13180.ChanceConstrained.algMerge_lowerPartitionVal_lt_of_finite`, `Papers.arxiv_2312_13180.ChanceConstrained.algMerge_lowerPartitionVal_lt_of_isCompact`, `Papers.arxiv_2312_13180.ChanceConstrained.IsAlgRefinementOutput.algMerge_card_and_lowerPartitionVal_lt`, `Papers.arxiv_2312_13180.ChanceConstrained.algMerge_algRefinement_card_and_lowerPartitionVal_lt`, `Papers.arxiv_2312_13180.ChanceConstrained.algMerge_algRefinement_card_and_lowerPartitionVal_lt_of_finite`, and `Papers.arxiv_2312_13180.ChanceConstrained.algMerge_algRefinement_card_and_lowerPartitionVal_lt_of_isCompact` (`Papers/arxiv_2312_13180/Merging.lean`), alongside the threshold-free non-cycling theorems `Papers.arxiv_2312_13180.ChanceConstrained.not_isLowerPartitionFeasible_algMerge_of_le_val` and `Papers.arxiv_2312_13180.ChanceConstrained.not_isLowerPartitionFeasible_algMerge_algRefinement_of_le_val`.

---

### Note 3 — Arbitrary Refinements of Size $\lvert \mathcal{P} \rvert + \mu$ in Proposition 8

1. **Exact source location**:
   - `chapters/4-merging.tex`, Proposition 8 (lines 82–85).
2. **Mathematical explanation**:
   - Proposition 8 quantifies over *any* refinement $\mathcal{R}$ of $\mathcal{P}$ satisfying $\lvert \mathcal{R} \rvert = \lvert \mathcal{P} \rvert + \mu$ with $\mu = \lfloor \tau \lvert S \rvert \rfloor + 1 - \lvert \mathcal{P}_{\mathrm{inf}}(\underline{x}) \rvert$, without assuming that $\underline{x}$ is infeasible for $\mathcal{R}$ (or that $\mathcal{R}$ was constructed by Algorithm 2). If $\mathcal{R}$ splits a *feasible* block $B \in \mathcal{P}_{\mathrm{feas}}(\underline{x})$ rather than an infeasible block, then $\lvert \mathcal{R}_{\mathrm{feas}}(\underline{x}) \rvert = \lvert \mathcal{P}_{\mathrm{feas}}(\underline{x}) \rvert + \mu$ increases rather than staying equal to $\lvert \mathcal{P}_{\mathrm{feas}}(\underline{x}) \rvert$.
   - Specifically, on $S = \{0, 1, 2, 3\}$ with $\tau = 1/4$ ($\lfloor \tau \lvert S \rvert \rfloor = 1$), $\mathcal{P} = \{\{0, 1\}, \{2, 3\}\}$ ($\lvert \mathcal{P} \rvert = 2 > 1$), $\mathcal{X} = \{(0, 0), (4, 4)\}$, $\mathcal{X}^0 = \mathcal{X}^1 = \mathbb{R}^2$, and $\mathcal{X}^2 = \mathcal{X}^3 = \{x : x_0 \ge 4 \land x_1 \ge 4\}$, the point $\underline{x} = (0, 0)$ satisfies $\{0, 1\}$ and violates $\{2, 3\}$, so $\mu = 1$. Taking $\mathcal{R} = \{\{0\}, \{1\}, \{2, 3\}\}$ refines $\mathcal{P}$ with $\lvert \mathcal{R} \rvert = 3 = \lvert \mathcal{P} \rvert + \mu$, yet **every** size-$2$ merger $\mathcal{M}$ of $\mathcal{R}$ (`{{0, 1}, {2, 3}}`, `{{0, 2, 3}, {1}}`, `{{1, 2, 3}, {0}}`) leaves at least one subset of $\{0, 1\}$ intact, so $(0, 0)$ satisfies $\ge 1 = \lvert \mathcal{M} \rvert - \lfloor \tau \lvert S \rvert \rfloor$ blocks and remains feasible on every size-$2$ merger $\mathcal{M}$ of $\mathcal{R}$.
   - Requiring $\underline{x}$ to be infeasible on $\mathcal{R}$ (`¬ IsLowerPartitionFeasible ... R x`) forces $\lvert \mathcal{R}_{\mathrm{feas}}(\underline{x}) \rvert = \lvert \mathcal{P}_{\mathrm{feas}}(\underline{x}) \rvert$ (`not_isLowerPartitionFeasible_iff_card_feasibleParts_eq`), making Proposition 8 hold sharply (and automatically covering any output of Algorithm 2).
3. **Compiling Lean counterexample**:
   - `Papers.arxiv_2312_13180.ChanceConstrained.erratum_merger_of_arbitrary_refinement_card_eq` in `Papers/arxiv_2312_13180/ErrataWitnesses.lean`.
4. **Sharp amended theorems**:
   - `Papers.arxiv_2312_13180.ChanceConstrained.not_isLowerPartitionFeasible_iff_card_feasibleParts_eq`, `Papers.arxiv_2312_13180.ChanceConstrained.isAlgMergeOutput_algMerge`, and `Papers.arxiv_2312_13180.ChanceConstrained.exists_merger_card_eq_not_feasible` (`Papers/arxiv_2312_13180/Merging.lean`).

---

### Note 4 — Typo $\lfloor \tau \lvert \mathcal{P} \rvert \rfloor$ vs. $\lfloor \tau \lvert S \rvert \rfloor$ in the $\delta$-Feasible Region $\mathcal{F}(\mathcal{P}, \delta)$

1. **Exact source location**:
   - `chapters/4-merging.tex`, Subsection 4.2 (line 149), Proposition 10 (lines 153–159), and Corollary 4 (lines 198–204).
2. **Mathematical explanation**:
   - Line 149 defines $\mathcal{F}(\mathcal{P}, \delta) = \{x \in \mathcal{G}(\mathcal{P}) : \sum_{P \in \mathcal{P}} z_P(x) \ge \lvert \mathcal{P} \rvert - \lfloor \tau \lvert \mathcal{P} \rvert \rfloor - \delta\}$, writing $\lfloor \tau \lvert \mathcal{P} \rvert \rfloor$ instead of $\lfloor \tau \lvert S \rvert \rfloor$. This contradicts both line 151 (*"satisfying $\delta$ fewer subsets than necessary in Model (5) with $\mathcal{P}$"*, which requires $\lvert \mathcal{P} \rvert - \lfloor \tau \lvert S \rvert \rfloor$ by Equation (7)) and line 191 of the proof of Proposition 10 (which uses $\sum_{M \in \mathcal{M}} z_M(x) + \delta \ge \lvert \mathcal{P} \rvert - \lfloor \tau \lvert S \rvert \rfloor$). Because $\lvert \mathcal{P} \rvert \le \lvert S \rvert$, $\lvert \mathcal{P} \rvert - \lfloor \tau \lvert \mathcal{P} \rvert \rfloor - \delta$ can strictly exceed $\lvert \mathcal{P} \rvert - \lfloor \tau \lvert S \rvert \rfloor - \delta$, making the literal region `paperLiteralDeltaFeasibleRegion` strictly smaller than `deltaFeasibleRegion`.
   - On $S = \{0, 1, 2, 3\}$, $\tau = 1/2$, $\mathcal{X} = \{(0, 0), (1, 1)\}$, $\mathcal{X}^s = \{x : x_0 \ge 1 \land x_1 \ge 1\}$, $f(x) = x_0 + x_1$, and $\mathcal{P} = \{\{0\}, \{1\}, \{2, 3\}\}$ ($\lvert \mathcal{P} \rvert = 3$), we have $v^{\mathrm{LB}}(\mathcal{P}) = 2$ (since $(0, 0)$ satisfies $0 < 3 - \lfloor 2 \rfloor = 1$ blocks), while the literal threshold for $\delta = 1$ is $3 - \lfloor 3/2 \rfloor - 1 = 1$, excluding $(0, 0)$ from $\mathcal{F}_{\mathrm{lit}}(\mathcal{P}, 1) = \{(1, 1)\}$. Consequently, $\mathcal{F}_{\mathrm{lit}}(\mathcal{P}, 1) \subseteq \mathcal{X}^{\{0\}} \cap \mathcal{X}^{\{1\}} \subseteq \mathcal{X}^{\{0\}} \cup \mathcal{X}^{\{1\}}$ satisfies both Proposition 10 ($\delta = 1$, $\mathcal{P}_1 = \{\{0\}\}$, $\mathcal{P}_2 = \{\{1\}\}$) and Corollary 4 ($\delta = 2$, $\mathcal{B} = \{\{0\}, \{1\}\}$), yet **every** partition $\mathcal{M}$ of size $\lvert \mathcal{P} \rvert - 1 = 2 \le \lfloor \tau \lvert S \rvert \rfloor$ admits $(0, 0)$ and has $v^{\mathrm{LB}}(\mathcal{M}) = 0 < 2 = v^{\mathrm{LB}}(\mathcal{P})$.
3. **Compiling Lean counterexample**:
   - `Papers.arxiv_2312_13180.ChanceConstrained.erratum_paper_literal_delta_feasible_region` in `Papers/arxiv_2312_13180/ErrataWitnesses.lean`.
4. **Sharp amended theorems and valid literal case at $\mathcal{P} = \bot$**:
   - Amended theorems using `Papers.arxiv_2312_13180.ChanceConstrained.deltaFeasibleRegion`: `Papers.arxiv_2312_13180.ChanceConstrained.exists_merger_card_sub_lowerPartitionVal_eq`, `Papers.arxiv_2312_13180.ChanceConstrained.lowerPartitionVal_mergeFinsetParts_eq`, and `Papers.arxiv_2312_13180.ChanceConstrained.exists_merger_card_sub_add_one_lowerPartitionVal_eq` (`Papers/arxiv_2312_13180/Merging.lean`).
   - Exact agreement at the singleton partition $\mathcal{P} = \bot$ ($\lvert \bot \rvert = \lvert S \rvert$, Subsection 4.2 completely sufficient partitions): `Papers.arxiv_2312_13180.ChanceConstrained.paperLiteralDeltaFeasibleRegion_bot_eq_deltaFeasibleRegion` (`Papers/arxiv_2312_13180/Defs.lean`), `Papers.arxiv_2312_13180.ChanceConstrained.exists_sufficient_partition_card_sub`, and `Papers.arxiv_2312_13180.ChanceConstrained.exists_sufficient_partition_card_sub_add_one` (`Papers/arxiv_2312_13180/Merging.lean`).

---

### Note 5 — Indicator Equality $1 - \pi_{s R} = \mathbf{1}(\eta^{s R}_k = 0)$ vs. Inequality $\le$ in Proposition 13

1. **Exact source location**:
   - `chapters/5-strong-part.tex`, Proposition 13 (lines 101–128, especially line 119, and proof lines 148 & 161).
2. **Mathematical explanation**:
   - In bilinear LP dual (22), substituting $\tilde{\eta}^{s R}_k = \pi_{s R} \eta^{s R}_k$ for $\pi_{s R} \in \{0, 1\}$ requires enforcing $\tilde{\eta}^{s R}_k = 0$ whenever $\pi_{s R} = 0$, while leaving $\tilde{\eta}^{s R}_k \ge 0$ *unrestricted* (allowing $\tilde{\eta}^{s R}_k = 0$ on inactive constraints!) when $\pi_{s R} = 1$. That logical implication ($\pi_{s R} = 0 \implies \tilde{\eta}^{s R}_k = 0$) is $1 - \pi_{s R} \le \mathbf{1}(\tilde{\eta}^{s R}_k = 0)$. Writing equality $1 - \pi_{s R} = \mathbf{1}(\tilde{\eta}^{s R}_k = 0)$ additionally forces $\mathbf{1}(\tilde{\eta}^{s R}_k = 0) = 0$ — i.e., **strict positivity** $\tilde{\eta}^{s R}_k > 0$ — on *every* constraint index $k \in K(s)$ of *every* assigned scenario ($\pi_{s R} = 1$).
   - When an assigned scenario has an inactive constraint whose column of $A^s$ meets a zero entry of $c$ (e.g., $A^{\mathcal{X}} = A^s = I_2$, $b^{\mathcal{X}} = 0$, $c = (1, 0)$), dual feasibility $(A^{\mathcal{X}})^\top \eta^{\mathcal{X}} + \sum_{s \in R_1} (A^s)^\top \eta^s = c$ with $\eta \ge 0$ forces $\eta^{s R}_2 = 0$ for all $s$, contradicting $\eta^{s R}_2 > 0$ on any assigned scenario $\pi_{s R} = 1$ (which must exist since $\sum_{s \in R_1 \cap S_{\mathrm{inf}}(\underline{x})} \pi_{s R} \ge 1$). Thus the literal single-level model (21) is **globally infeasible** even though every valid split assignment has primal-feasible, bounded-below lower-level LPs attaining a finite bilevel optimum! (And even when feasible, it can strictly underestimate the bilevel optimum, as shown in `Papers.arxiv_2312_13180.ChanceConstrained.exists_singleLevelSplit_witnesses_fin_three`.)
3. **Compiling Lean counterexample**:
   - `Papers.arxiv_2312_13180.ChanceConstrained.erratum_single_level_split_indicator_equality_infeasible` in `Papers/arxiv_2312_13180/ErrataWitnesses.lean` (plus strict suboptimality witness `Papers.arxiv_2312_13180.ChanceConstrained.exists_singleLevelSplit_witnesses_fin_three` in `Papers/arxiv_2312_13180/StrongPartition.lean`).
4. **Sharp amended theorems and valid general cases**:
   - Repaired single-level equivalence (`1 - π s.1 b ≤ if ηS b s i = 0 then 1 else 0`): `Papers.arxiv_2312_13180.ChanceConstrained.isSplitAssignment_and_forall_le_dotProduct_iff_exists_repaired`, `Papers.arxiv_2312_13180.ChanceConstrained.isSplitAssignment_and_le_splitLowerLPVal_iff_exists_repaired`, and `Papers.arxiv_2312_13180.ChanceConstrained.isSplitAssignment_and_le_min_splitLowerLPVal_iff_exists_repaired` (`Papers/arxiv_2312_13180/StrongPartition.lean`).
   - Unconditional soundness of any literal solution via `Papers.arxiv_2312_13180.ChanceConstrained.IsPaperLiteralSingleLevelSplitFeasible.to_repaired` combined with `Papers.arxiv_2312_13180.ChanceConstrained.IsRepairedSingleLevelSplitFeasible.coe_le_splitLowerLPVal` and `Papers.arxiv_2312_13180.ChanceConstrained.IsRepairedSingleLevelSplitFeasible.coe_le_subsetMinCost`.

---

### Note 6 — Omitted Lower-Level Primal Feasibility in Proposition 13

1. **Exact source location**:
   - `chapters/5-strong-part.tex`, Proposition 13 (proof line 131: *"Since Model (20) is linear, strong duality holds."*).
2. **Mathematical explanation**:
   - Linear programming strong duality fails when both primal and dual LPs are simultaneously infeasible! If the lower-level LP (20) is primal infeasible on both branches (`splitLowerLPVal = ⊤`, i.e., $+\infty$) while its dual system $(A^{\mathcal{X}})^\top \eta^{\mathcal{X}} + \sum_{s \in R_1} (A^s)^\top \eta^s = c$, $\eta \ge 0$ is also infeasible (for example, $A^{\mathcal{X}} = \begin{pmatrix} 1 & 0 \\ -1 & 0 \end{pmatrix}$, $b^{\mathcal{X}} = \begin{pmatrix} 1 \\ 0 \end{pmatrix}$, $A^s = 0$, $b^s = 0$, $c = \begin{pmatrix} 0 \\ 1 \end{pmatrix}$), then every real $\alpha \in \mathbb{R}$ bounds the lower-level LP values below ($\alpha \le \min(+\infty, +\infty)$), whereas the single-level dual problem (even after repairing the indicator constraint in Note 5) has **no feasible solution** for any $\alpha \in \mathbb{R}$.
   - Note that weak-duality soundness (any feasible single-level solution bounds the lower-level LPs and mixed-integer subset costs from below) holds **unconditionally** without primal feasibility; only the converse completeness direction requires lower-level primal feasibility (`∀ b, ∃ x, IsSplitLowerLPFeasible ...`).
3. **Compiling Lean counterexample**:
   - `Papers.arxiv_2312_13180.ChanceConstrained.erratum_single_level_split_without_primal_feasibility` in `Papers/arxiv_2312_13180/ErrataWitnesses.lean` (complemented at Layer 3 by `LinearProgramming.exists_forall_le_not_exists_isUnrestrictedIneqDualFeasible_fin2` and `LinearProgramming.exists_forall_le_not_exists_isUnrestrictedIneqDualFeasible_fin2_real` in `PaperLib/Optimization/LinearProgramming/UnrestrictedDual.lean`).
4. **Sharp amended theorems and unconditional soundness direction**:
   - Exact equivalence under lower-level branch primal feasibility: `Papers.arxiv_2312_13180.ChanceConstrained.isSplitAssignment_and_forall_le_dotProduct_iff_exists_repaired`, `Papers.arxiv_2312_13180.ChanceConstrained.isSplitAssignment_and_le_splitLowerLPVal_iff_exists_repaired`, and `Papers.arxiv_2312_13180.ChanceConstrained.isSplitAssignment_and_le_min_splitLowerLPVal_iff_exists_repaired` (`Papers/arxiv_2312_13180/StrongPartition.lean`).
   - Unconditional weak-duality soundness (valid even when lower-level LPs are infeasible or integer-constrained): `Papers.arxiv_2312_13180.ChanceConstrained.IsRepairedSingleLevelSplitFeasible.le_dotProduct_of_isSplitLowerLPFeasible`, `Papers.arxiv_2312_13180.ChanceConstrained.IsRepairedSingleLevelSplitFeasible.coe_le_splitLowerLPVal`, and `Papers.arxiv_2312_13180.ChanceConstrained.IsRepairedSingleLevelSplitFeasible.coe_le_subsetMinCost` (`Papers/arxiv_2312_13180/StrongPartition.lean`).

## Source & Attribution

- **Title**: *Adaptive Partitioning for Chance-Constrained Problems with Finite Support*
- **Author(s)**: Marius Roland, Alexandre Forel, Thibaut Vidal
- **Copyright**: Copyright © 2023 Marius Roland, Alexandre Forel, Thibaut Vidal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.13180 (`arXiv:2312.13180v3`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## 1. Architecture Across Layers 3 (`PaperLib`) and 4 (`Papers/arxiv-2312.13180`)

### Layer 3 — Reusable Mathematical Foundations (`PaperLib/`)

- `PaperLib/Optimization/ChanceConstrained/Partition.lean` & `PartitionWitnesses.lean` (`PaperLib/Optimization/ChanceConstrained`):
  - Scenario partitions modeled directly on Mathlib's `Finpartition (Finset.univ : Finset S)` (nonempty pairwise-disjoint subsets covering `S`, where `R ≤ P` is partition refinement and `P ≤ M` is partition coarsening/merging).
  - Subset feasible intersections `ChanceConstrained.partFeasibleSet`, scenario/block classifications (`feasibleScenarios`, `infeasibleScenarios`, `feasibleParts`, `infeasibleParts`), and block weights (`partMinWeight`, `partSumWeight`, `uniformScenarioWeight`).
  - Weighted JCC, lower-partition, and upper-partition feasibility predicates (`IsWeightedJCCFeasible`, `IsLowerPartitionFeasible`, `IsUpperPartitionFeasible`) and extended-real optimal values in `WithTop ℝ` (`weightedJCCVal`, `lowerPartitionVal`, `upperPartitionVal`, `subsetMinCost`), avoiding totalized `ℝ` infimum junk values on infeasible subproblems.
  - Weighted relaxation/restriction hierarchy $v^{\mathrm{LB}}(\mathcal{P}) \le v^{\mathrm{LB}}(\mathcal{R}) \le v^* \le v^{\mathrm{UB}}(\mathcal{R}) \le v^{\mathrm{UB}}(\mathcal{P})$ for general nonnegative weights (without requiring equiprobability), singleton `⊥` exactness, equiprobable floor-cardinality characterizations, and weighted quantile lower bounds.
- `PaperLib/Optimization/LinearProgramming/UnrestrictedDual.lean` (`PaperLib/Optimization/LinearProgramming`):
  - Sign-unrestricted inequality LPs $\min \{c^\top x : A x \ge b\}$ and duals $\max \{b^\top y : A^\top y = c, y \ge 0\}$ over arbitrary linearly ordered fields, `Matrix.fromRows` and `sigmaRowMatrix` scenario-block decompositions, weak duality, complementary slackness, strong LP duality (derived under standard Lean axioms from `LinearProgramming.StrongDuality` via `x = x⁺ - x⁻` splitting), real `sInf`/`sSup` identities, and sharpness witnesses.

### Layer 4 — Paper Formalization (`Papers/arxiv-2312.13180/` & `Papers/arxiv_2312_13180/`)

- `Papers/arxiv-2312.13180/Defs.lean`: Big-$M$ scenario and partitioned formulations (`IsScenarioBigMFeasible`, `IsPartitionBigMFeasible`) and exactness equivalences, optimality and uniqueness predicates (`IsWeightedJCCOptimal`, `IsLowerPartitionOptimal`, `IsUniqueLowerPartitionOptimal`, `IsUpperPartitionOptimal`), Adaptive Partitioning Method (APM) bounding and gap certificates, finite termination in at most `Fintype.card S - #P₀.parts` strict steps, and shared operators (`refinementExtraSize`, `newParts`, `objSublevelRegion`, `deltaFeasibleRegion`, `paperLiteralDeltaFeasibleRegion`).
- `Papers/arxiv-2312.13180/Refinement.lean`: Single- and multi-violated block/scenario decompositions, excess split capacity, two-way block splitting `splitPart`, iterated minimal-size refinement `algRefinement` and specification `IsAlgRefinementOutput`, exclusion lower bound and `IsLeast` minimality, sharp strict lower-bound improvement under unique optimality (plus unconditional finite and compact/closed/lower-semicontinuous specializations), and Appendix A clamped excess splits.
- `Papers/arxiv-2312.13180/Merging.lean`: Multi-block merging `mergeFinsetParts`, direct and refinement-based merger lower bounds, strict lower-bound improvement on mergers, maximal-size excluding mergers `algMerge` and `IsAlgMergeOutput`, direct Algorithm 2 + Algorithm 3 compositions, non-cycling guarantees, equal-value pairwise-union and multi-block mergers over `deltaFeasibleRegion`, and completely sufficient partitions at `⊥`.
- `Papers/arxiv-2312.13180/StrongPartition.lean`: Exact and partition-tightened Big-$M$ optimization (`exactScenarioBigM`, `partitionTightenedBigM`), minimal-size partition closed-form cost, equiprobable quantile index `equiprobableQuantileFin` and round-robin initial partition `roundRobinPartition`, bilevel-to-single-level LP strong duality for split selection (`IsSplitAssignment`, `IsSplitLowerLPFeasible`, `splitLowerLPVal`, `IsRepairedSingleLevelSplitFeasible`, `IsPaperLiteralSingleLevelSplitFeasible`, generalized to arbitrary finite `ι`-way splits), and primal projection recovery.
- `Papers/arxiv-2312.13180/ErrataWitnesses.lean`: Six self-contained counterexamples (under standard Lean axioms) establishing the necessity of all repair hypotheses documented in `## Formalization Notes`.
- `Papers/arxiv_2312_13180/`: Top-level public export umbrella.

---

## 2. Source-to-Lean Correspondence

| Source Item | Lean Module | Main Declarations (`ChanceConstrained.*` / `Papers.arxiv_2312_13180.ChanceConstrained.*`) |
|:--- |:--- |:--- |
| Sec. 1 Generic & Reformulated JCC Models | `PaperLib...Partition`, `Defs` | `IsWeightedJCCFeasible`, `isWeightedJCCFeasible_iff_exists_binary`, `weightedJCCVal`, `IsWeightedJCCOptimal` |
| Sec. 1 Big-$M$ JCC Reformulation | `Defs` | `ineqScenarioSet`, `SatisfiesScenarioBigM`, `IsScenarioBigMFeasible`, `IsJCCBigMBound`, `isScenarioBigMFeasible_iff_isWeightedJCCFeasible`, `scenarioBigMVal_eq_weightedJCCVal` |
| Sec. 2 Def. 1 (Scenario partition) | `PaperLib...Partition` | `Finpartition (Finset.univ : Finset S)` (Mathlib canonical carrier) |
| Sec. 2.1 Lower-Bound Model (5) & Prop. 1 | `PaperLib...Partition`, `Defs` | `partFeasibleSet`, `partMinWeight`, `IsLowerPartitionFeasible`, `lowerPartitionVal`, `isLowerPartitionFeasible_of_isWeightedJCCFeasible`, `lowerPartitionVal_le_weightedJCCVal`, `SatisfiesPartitionBigM`, `IsPartitionBigMFeasible`, `partitionBigMModelVal_eq_lowerPartitionVal` |
| Sec. 2.1 Upper-Bound Model & Prop. 2 | `PaperLib...Partition` | `partSumWeight`, `IsUpperPartitionFeasible`, `upperPartitionVal`, `isWeightedJCCFeasible_of_isUpperPartitionFeasible`, `weightedJCCVal_le_upperPartitionVal` |
| Sec. 2.2 Alg. 1 & Sec. 2.3 Finite Termination | `Defs` | `lowerPartitionVal_le_upperPartitionVal`, `isWeightedJCCOptimal_of_le_lowerPartitionOptimal`, `le_of_sub_le_mul_abs_of_isLowerPartitionOptimal`, `le_of_div_abs_le_of_isLowerPartitionOptimal`, `iteration_le_card_sub_card_parts`, `eq_bot_at_max_iterations`, `lowerPartitionVal_at_max_iterations`, `upperPartitionVal_at_max_iterations` |
| Sec. 3 Assumption 1, Remark 1, & Eq. (7) | `PaperLib...Partition` | `uniformScenarioWeight`, `isLowerPartitionFeasible_uniform_iff`, `isLowerPartitionFeasible_uniform_iff_card_feasibleParts`, `isLowerPartitionFeasible_uniform_of_card_parts_le` |
| Sec. 3.1 Def. 2, Prop. 3, & Remarks 2–3 | `PaperLib...Partition`, `Refinement` | `Finpartition` `≤`, `isLowerPartitionFeasible_of_le`, `lowerPartitionVal_anti`, `IsPartitionBigMBound.of_le`, `partitionBigMModelVal_eq_lowerPartitionVal_of_le` |
| Sec. 3.1 Prop. 4 & Alg. 2 | `Defs`, `Refinement` | `refinementExtraSize`, `singleViolatedParts`, `multiViolatedParts`, `splitPart`, `algSplitStep`, `iterAlgSplit`, `IsAlgRefinementOutput`, `algRefinement`, `isAlgRefinementOutput_algRefinement`, `exists_refinement_card_eq_not_feasible` |
| Sec. 3.1 Prop. 5 & Cor. 1 | `Refinement` | `card_parts_add_refinementExtraSize_le_of_not_feasible`, `refinementExtraSize_le_sub_card_parts_of_not_feasible`, `IsAlgRefinementOutput.isLeast_card_parts_not_feasible`, `algRefinement_isLeast_card_parts_not_feasible` |
| Sec. 3.1 Thm. 1 | `Refinement`, `ErrataWitnesses` | `IsAlgRefinementOutput.lowerPartitionVal_lt_and_isLeast`, `algRefinement_lowerPartitionVal_lt_and_isLeast`, `IsAlgRefinementOutput.lowerPartitionVal_lt_and_isLeast_of_finite`, `IsAlgRefinementOutput.lowerPartitionVal_lt_and_isLeast_of_compact`, `erratum_strict_lower_bound_without_attainment` |
| Sec. 4 Def. 3 & Cor. 2 | `PaperLib...Partition`, `Merging` | `Finpartition` `≤`, `mergeFinsetParts`, `le_mergeFinsetParts`, `lowerPartitionVal_mergeFinsetParts_le` |
| Sec. 4.1 Single-Subset Cost & Props. 6–7 | `PaperLib...Partition`, `Defs`, `Merging` | `subsetMinCost`, `newParts`, `min_lowerPartitionVal_inf_newParts_merger_le`, `min_lowerPartitionVal_inf_newParts_refinement_le` |
| Sec. 4.1 Cor. 3 | `Merging`, `ErrataWitnesses` | `lowerPartitionVal_lt_of_unique_optimal_not_feasible_merger`, `lowerPartitionVal_lt_merger_of_finite`, `lowerPartitionVal_lt_merger_of_isCompact`, `erratum_strict_lower_bound_without_attainment` |
| Sec. 4.1 Prop. 8, Alg. 3, & Thm. 2 | `Merging`, `ErrataWitnesses` | `IsAlgMergeOutput`, `algMerge`, `isAlgMergeOutput_algMerge`, `exists_merger_card_eq_not_feasible`, `algMerge_algRefinement_card_and_lowerPartitionVal_lt`, `algMerge_algRefinement_card_and_lowerPartitionVal_lt_of_finite`, `algMerge_algRefinement_card_and_lowerPartitionVal_lt_of_isCompact`, `erratum_merger_without_card_parts_gt_floor`, `erratum_merger_of_arbitrary_refinement_card_eq` |
| Sec. 4.1 Prop. 9 | `Merging` | `not_isLowerPartitionFeasible_merger_of_le_val`, `not_isLowerPartitionFeasible_algMerge_of_le_val`, `not_isLowerPartitionFeasible_algMerge_algRefinement_of_le_val` |
| Sec. 4.2 Sufficient Partitions, Prop. 10, & Cor. 4 | `Defs`, `Merging`, `ErrataWitnesses` | `objSublevelRegion`, `deltaFeasibleRegion`, `paperLiteralDeltaFeasibleRegion`, `exists_merger_card_sub_lowerPartitionVal_eq`, `exists_merger_card_sub_add_one_lowerPartitionVal_eq`, `exists_sufficient_partition_card_sub`, `exists_sufficient_partition_card_sub_add_one`, `erratum_paper_literal_delta_feasible_region` |
| Sec. 5.1 Big-$M$ Tightening | `StrongPartition` | `exactScenarioBigM`, `partitionTightenedBigM`, `isJCCBigMBound_exactScenarioBigM`, `exactScenarioBigM_le_partitionTightenedBigM`, `isJCCBigMBound_partitionTightenedBigM`, `partitionTightenedBigM_mono_of_le`, `partitionTightenedBigM_bot` |
| Sec. 5.2 Quantile & Initial Partition (Props. 11–12) & Sec. 6.4.1 | `PaperLib...Partition`, `StrongPartition` | `subsetMinCost_quantile_le_weightedJCCVal`, `lowerPartitionVal_eq_inf_subsetMinCost_of_card_eq_floor_add_one`, `equiprobableQuantileFin`, `roundRobinPartition`, `subsetMinCost_equiprobableQuantile_le_weightedJCCVal`, `subsetMinCost_equiprobableQuantile_le_lowerPartitionVal_roundRobinPartition` |
| Sec. 5.3 Single-Level Split Duality (Prop. 13, Models (20)–(22)) | `PaperLib...UnrestrictedDual`, `StrongPartition`, `ErrataWitnesses` | `IsSplitAssignment`, `IsSplitLowerLPFeasible`, `splitLowerLPVal`, `IsRepairedSingleLevelSplitFeasible`, `IsPaperLiteralSingleLevelSplitFeasible`, `IsRepairedSingleLevelSplitFeasible.coe_le_subsetMinCost`, `isSplitAssignment_and_le_splitLowerLPVal_iff_exists_repaired`, `isSplitAssignment_and_le_min_splitLowerLPVal_iff_exists_repaired`, `erratum_single_level_split_indicator_equality_infeasible`, `erratum_single_level_split_without_primal_feasibility` |
| Sec. 5.5 Projection Heuristic | `StrongPartition` | `isWeightedJCCFeasible_of_mem_projectionSet`, `weightedJCCVal_le_subsetMinCost_projectionSet`, `exists_projectionSet_superset_feasibleScenarios`, `exists_projectionSet_of_not_isWeightedJCCFeasible` |
| Appendix A (Partition Size & Iterations) | `Refinement` | `exists_refinement_add_card_eq_of_le_sub`, `exists_refinement_add_min_multiViolatedParts` |

---

## 3. Verification Summary

- **Axioms**: Standard Lean axioms (`[propext, Classical.choice, Quot.sound]`); `0` `sorry`, `0` custom axioms, `0` `megatheorem`s.
- **Formalization notes**: 6 formalization notes documented with compiling counterexamples (under standard Lean axioms) in `## Formalization Notes` and `Papers/arxiv-2312.13180/ErrataWitnesses.lean`.
