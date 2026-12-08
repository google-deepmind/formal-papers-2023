# Optimal Binary Differential Privacy via Graphs (`arXiv:2310.20486v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record three minor statement discrepancies identified in the compiled LaTeX source (`JSAIT_Running_File.tex`, `arXiv:2310.20486v1` of *Optimal Binary Differential Privacy via Graphs* by Sahel Torkamani, Javad B. Ebrahimi, Parastoo Sadeghi, Rafael G. L. D'Oliveira, and Muriel Médard), together with the amended Lean statements and machine-checked counterexamples in [ExamplesAndErrata.lean](Papers/arxiv_2310_20486/ExamplesAndErrata.lean).

---

### 1. Missing Outer Saturation Clamp and $\varepsilon = 0$ Guard in Corollary 2

- **Source location**: Section II.C, Corollary 2 (`JSAIT_Running_File.tex`, lines 277–284, p. 4).
- **Printed statement**: Under the hypotheses of Corollary 1 with $\alpha_{\texttt{blue}} = \alpha_{\texttt{red}}$, the closed-form formula for the true-output probability at a non-boundary vertex $u \notin \partial_T(\mathcal{G}, V)$ at distance $d$ from $\partial_T(\mathcal{G}, V)$ is written as
  $$\Pr[\mathcal{M}(u) = T(u)] = 1 - \frac{e^\varepsilon - 1 - \delta\bigl(e^{\varepsilon(d+1)} + e^{d\varepsilon} - 2\bigr)}{e^{d\varepsilon}(e^\varepsilon + 1)(e^\varepsilon - 1)}.$$
- **Note**:
  1. When $\delta > 0$ and $d$ is large enough that $d > \tau$ in Definition 9 (Eq. (5)), the second branch of $p(d, \alpha)$ saturates at $1$ via an outer $\min(1, \cdot)$. That outer $\min(1, \cdot)$ clamp was omitted when substituting $\alpha = (e^\varepsilon + \delta)/(e^\varepsilon + 1)$ into Eq. (5) to form Corollary 2, allowing the unclamped fraction to exceed $1$.
  2. When $\varepsilon = 0$, the denominator $(e^\varepsilon - 1)$ vanishes; the continuous limit at $\varepsilon = 0$ is $\min\bigl((1 + \delta)/2 + d\delta, 1\bigr)$.
  3. Moreover, the specific boundary value $\alpha_{\texttt{blue}} = \alpha_{\texttt{red}} = (e^\varepsilon + \delta)/(e^\varepsilon + 1)$ (rather than an arbitrary fixed $\alpha \in [0, 1]$ from Corollary 1) is uniquely determined when $\mathcal{M}$ is *globally* optimal in $\mathfrak{M}_{\varepsilon, \delta}$ on a connected graph with nonempty boundary $\partial_T(\mathcal{G}, V)$.
- **Counterexample (`erratum_corBalanced_unclamped_counterexample`)**:
  On $G = P_4$ (`Fin 4`) with $T(0) = T(1) = T(2) = \texttt{blue}$, $T(3) = \texttt{red}$, $\varepsilon = \ln 2 > 0$, and $\delta = 1/4 \in [0, 1)$, the unique globally optimal balanced $(\ln 2, 1/4)$-DP mechanism $M$ satisfies $M(v)(T(v)) = 3/4$ on $\partial_T(P_4, V) = \{2, 3\}$ and $M(0)(\texttt{blue}) = 1$ at vertex $0$ (distance $d = 2$ from $\partial_T(P_4, V)$), whereas `unclampedBalancedOptimalProb (Real.log 2) (1 / 4) 2 = 9 / 8 > 1`.
- **Amended formalization**: `balancedBoundaryProb`, `balancedOptimalProb`, `globalOptimal_balanced_boundary_eq`, `existsUnique_globalOptimal_balanced`, and `balanced_optimalDPExtension` in [OptimalExtensions.lean](Papers/arxiv_2310_20486/OptimalExtensions.lean).

---

### 2. Missing Lower Clamp $\tau \ge 0$ in Definition 9 and Proposition 1

- **Source location**: Section II.B, Definition 9 (Eq. (6)) and Proposition 1 (`JSAIT_Running_File.tex`, lines 206–216, p. 3).
- **Printed statement**: The switching threshold $\tau$ in Eq. (6) is defined as
  $$\tau = \left\lceil \frac{1}{\varepsilon} \log \frac{e^\varepsilon + 2\delta - 1}{(e^\varepsilon + 1)(e^\varepsilon \alpha - \alpha + \delta)} \right\rceil,$$
  and Proposition 1 asserts that $\mathcal{M}$ is $(\varepsilon, \delta)$-DP if and only if $\Pr[\mathcal{M}(v) = j] \le p(\dist(u, v), \Pr[\mathcal{M}(u) = j])$ for all distinct $u, v \in V$ and $j \in \{\texttt{blue}, \texttt{red}\}$.
- **Note**: When $\alpha > (1 - \delta)/(e^\varepsilon + 1)$ (for instance, $\alpha = 1$), the logarithm argument lies in $(0, 1)$, so the un-clamped ceiling evaluates to a negative integer $\tau < 0$. In Section III.E (Proof of Proposition 1), $\tau$ represents the number of initial steps during which $U_{\texttt{DP}}^k(\alpha)$ remains in the first linear branch $(-\infty, (1-\delta)/(e^\varepsilon+1)]$; when $\alpha \ge (1-\delta)/(e^\varepsilon+1)$ already holds at step $0$, zero initial steps occur, so $\tau$ must be clamped below at $0$ via $\tau = \max\bigl(0, \lceil \dots \rceil\bigr)$ (alongside the boundary guards $\varepsilon = 0$ and $\alpha = \delta = 0$). Using a negative integer $\tau$ directly in Eq. (5) underestimates $U_{\texttt{DP}}^d(\alpha)$, so the necessity direction of Proposition 1 does not hold without clamping.
- **Counterexample (`erratum_propSingle_unclampedTau_counterexample`)**:
  For $\varepsilon = \ln 2 > 0$, $\delta = 0$, and $\alpha = 1 \in [0, 1]$, `rawSwitchStep (Real.log 2) 0 1 = -1`. On $G = P_2$ ($0 \sim 1$, $\dist(0, 1) = 1$), the constant $(\ln 2, 0)$-DP mechanism $M(0) = M(1) = (\texttt{blue} \mapsto 1, \texttt{red} \mapsto 0)$ satisfies `IsApproxDP G.Adj M (Real.log 2) 0`, yet `rawDpUpperBound (Real.log 2) 0 1 (M 0 .blue) = 7 / 8 < 1 = M 1 .blue`.
- **Amended formalization**: `InformationTheory.dpSwitchStep` (clamped to `ℕ` via `Int.toNat`) and `InformationTheory.dpUpperBound` in `PaperLib/InformationTheory/DifferentialPrivacy/SuitablePair.lean`, paired with `isApproxDP_iff_forall_ne_le_dpUpperBound` in [BinaryPrivacy.lean](Papers/arxiv_2310_20486/BinaryPrivacy.lean).

---

### 3. Reversed Inequality Directions in Lemma 9

- **Source location**: Section III.A, Lemma 9 (`JSAIT_Running_File.tex`, lines 538–548, p. 6).
- **Printed statement**: Given $\alpha, \beta \in [0, 1]$ and $d \ge 1$ with $\alpha \le U^d(\beta)$ and $\beta \le U^d(\alpha)$, the six displayed conclusions (Eqs. (10)–(15)) include (Eqs. (12), (14), and (15)):
  $$1 - \alpha \ge L^d(1 - \alpha), \qquad \alpha \le L^d(\beta), \qquad \beta \le L^d(\alpha).$$
- **Note**:
  1. The final two inequalities $\alpha \le L^d(\beta)$ and $\beta \le L^d(\alpha)$ are reversed relative to the lemma's own proof (which derives $U^d(1 - \beta) \le 1 - L^d(\beta)$ and $1 - \alpha \le U^d(1 - \beta)$ to conclude $L^d(\beta) \le \alpha$ and $L^d(\alpha) \le \beta$) and relative to its application in Lemma 1. Because $L(x) \le x \le U(x)$, whenever $\alpha \ne \beta$ and $L^d(\alpha) < \beta < U^d(\alpha)$, $\beta \le L^d(\alpha)$ fails.
  2. Eq. (12) prints $1 - \alpha \ge L^d(1 - \alpha)$ (which is unconditionally true since $L^d(x) \le x$) in place of the intended symmetric bound $1 - \alpha \ge L^d(1 - \beta)$ proved immediately in the lemma's proof.
- **Counterexample (`erratum_lemUBsufficient_reversed_counterexample`)**:
  For the DP suitable pair $(L, U) = (L_{\mathrm{DP}}(\ln 2, 0), U_{\mathrm{DP}}(\ln 2, 0))$, $d = 1 \ge 1$, $\alpha = 1/2 \in [0, 1]$, and $\beta = 1/3 \in [0, 1]$, we have $\alpha = 1/2 \le 2/3 = U^1(\beta)$ and $\beta = 1/3 \le 3/4 = U^1(\alpha)$, whereas $L^1(\beta) = 1/6 < 1/2 = \alpha$ and $L^1(\alpha) = 1/4 < 1/3 = \beta$, giving a counterexample to both $\alpha \le L^1(\beta)$ and $\beta \le L^1(\alpha)$.
- **Amended formalization**: `InformationTheory.IsSuitablePair.sufficient_of_upper` in `PaperLib/InformationTheory/DifferentialPrivacy/SuitablePair.lean`, establishing all six sharp inequalities ($L^d(1 - \alpha) \le 1 - \beta$, $L^d(1 - \beta) \le 1 - \alpha$, $1 - \alpha \le U^d(1 - \beta)$, $1 - \beta \le U^d(1 - \alpha)$, $L^d(\beta) \le \alpha$, and $L^d(\alpha) \le \beta$).

## Source & Attribution

- **Title**: *Optimal Binary Differential Privacy via Graphs*
- **Author(s)**: Sahel Torkamani, Javad B. Ebrahimi, Parastoo Sadeghi, Rafael G. L. D'Oliveira, Muriel Médard
- **Copyright**: Copyright © 2023 Sahel Torkamani, Javad B. Ebrahimi, Parastoo Sadeghi, Rafael G. L. D'Oliveira, Muriel Médard (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.20486 (`arXiv:2310.20486v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Verification Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of *Optimal Binary Differential Privacy via Graphs* (`arXiv:2310.20486v1`), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and no external axiomatic pillars.

The formalization models binary differentially private mechanisms as discrete Markov kernels `V → Q → ℝ` on connected simple graphs `G : SimpleGraph V` equipped with true query colorings `T : V → Q` (`Fintype.card Q = 2`), unifying $(\varepsilon, \delta)$-differential privacy under the abstract framework of *suitable pairs* $(L, U)$ on $[0, 1]$ and characterizing globally optimal and optimal-extension mechanisms via boundary-hitting sets $\mathcal{H}_T \subseteq V$.

Three minor statement discrepancies in `arXiv:2310.20486v1`—a missing outer $\min(1, \cdot)$ clamp in Corollary 2, a missing $\max(0, \cdot)$ clamp on $\tau$ in Definition 9 (Eq. (6)) / Proposition 1, and reversed inequality directions in Lemma 9—are amended in the formal definitions and theorems and accompanied by machine-checked counterexamples on genuine carriers in `ExamplesAndErrata.lean` and `## Formalization Notes`.

## Module Architecture

- [Papers/arxiv_2310_20486/](Papers/arxiv_2310_20486/) — Entry-point module exporting the entire paper formalization.
- [BinaryPrivacy.lean](Papers/arxiv_2310_20486/BinaryPrivacy.lean) — Binary output space `BinaryColor`, four-inequality equivalence `isApproxDP_binary_iff`, mechanism space `dpMechanisms`, reasonable and strong reasonable utility functions (`IsReasonableUtility`, `IsStrongReasonableUtility`), global utility optimality (`IsGlobalOptimalMechanism`), shortest-path DP bound characterization (`isApproxDP_iff_forall_le_dpUpperBound`), and the 22-vertex graph-coloring example (`figOneGraph`).
- [OptimalExtensions.lean](Papers/arxiv_2310_20486/OptimalExtensions.lean) — Unique optimal $(\varepsilon, \delta)$-DP extension theorem (`uniqueness_optimalDPExtension`) and finite minimum formula (`optimalDPExtension_notMem_eq_inf'`), boundary-homogeneous reduction (`boundaryHomogeneous_optimalDPExtension`), globally optimal balanced mechanism characterization (`balancedBoundaryProb`, `balancedOptimalProb`, `globalOptimal_balanced_boundary_eq`, `existsUnique_globalOptimal_balanced`, `balanced_optimalDPExtension`), general $(L, U)$-privacy extensibility (`exists_isLUPrivate_extension_iff`), and extension algorithms (`optimalExtensionAlg`, `optimalExtensionAlg_spec`, `singleVertexExtensionAlg`, `singleVertexExtensionAlg_spec`).
- [ExamplesAndErrata.lean](Papers/arxiv_2310_20486/ExamplesAndErrata.lean) — Worked Examples 1, 2, and 3 (`exampleOne_incomparable`, `exampleTwo_incomparable_and_maximal`, `exampleThree_optimalExtension`) and compiling counterexamples for the three formalization notes (`erratum_corBalanced_unclamped_counterexample`, `erratum_propSingle_unclampedTau_counterexample`, `erratum_lemUBsufficient_reversed_counterexample`).

Supporting reusable graph-coloring and suitable-pair infrastructure resides in:
- `PaperLib.Combinatorics.SimpleGraph.ColoringBoundary` (`PaperLib/Combinatorics/SimpleGraph/ColoringBoundary.lean`)
- `PaperLib.InformationTheory.DifferentialPrivacy.SuitablePair` (`PaperLib/InformationTheory/DifferentialPrivacy/SuitablePair.lean`)
- `PaperLib.InformationTheory.DifferentialPrivacy.GraphPrivacy` (`PaperLib/InformationTheory/DifferentialPrivacy/GraphPrivacy.lean`)

## Source Correspondence

| Paper Location (`arXiv:2310.20486v1`) | Lean Declaration(s) |
|:--- |:--- |
| Section II.A, Definition 1 | `InformationTheory.IsApproxDP`, `Papers.arxiv_2310_20486.dpMechanisms` |
| Section II.A, Eqs. (1)–(4) | `Papers.arxiv_2310_20486.isApproxDP_binary_iff` |
| Section II.A, Definition 2 | `InformationTheory.UtilityDominates`, `Papers.arxiv_2310_20486.IsReasonableUtility`, `Papers.arxiv_2310_20486.IsGlobalOptimalMechanism` |
| Section II.A, Example 1 | `Papers.arxiv_2310_20486.exampleOne_incomparable` |
| Section II.B, Figure 1 | `Papers.arxiv_2310_20486.figOneGraph`, `figOneColoring`, `figOneHittingSet`, `figOneHittingSet_isBoundaryHittingSet`, `not_isBoundaryHittingSet_figOne_miss`, `figOneGraph_dist_a_d` |
| Section II.B, Definitions 3–8 | `SimpleGraph.vertexNeighborhood`, `SimpleGraph.dist`, `SimpleGraph.setDist`, `SimpleGraph.boundaryEdges`, `SimpleGraph.boundaryVertices`, `SimpleGraph.IsBoundaryHittingSet`, `SimpleGraph.boundaryVerticesOf` |
| Section II.B, Definition 9 (Eqs. (5)–(6)) | `InformationTheory.dpSwitchStep`, `InformationTheory.dpUpperBound` |
| Section II.B, Proposition 1 | `Papers.arxiv_2310_20486.isApproxDP_iff_forall_ne_le_dpUpperBound`, `isApproxDP_iff_forall_le_dpUpperBound` |
| Section II.C, Definitions 10–11 | `InformationTheory.restrictKernel`, `InformationTheory.IsOptimalDPExtension` |
| Section II.C, Theorem 1 (Eq. (7)) | `Papers.arxiv_2310_20486.uniqueness_optimalDPExtension`, `optimalDPExtension_notMem_eq_inf'` |
| Section II.C, Example 2 (Figure 2) | `Papers.arxiv_2310_20486.not_isBoundaryHittingSet_exampleTwo`, `exampleTwo_incomparable_and_maximal` |
| Section II.C, Corollary 1 | `Papers.arxiv_2310_20486.exists_closest_boundaryVertex_of_nonempty`, `boundaryHomogeneous_isOptimalDPExtension`, `boundaryHomogeneous_optimalDPExtension` |
| Section II.C, Corollary 2 | `Papers.arxiv_2310_20486.balancedBoundaryProb`, `balancedOptimalProb`, `dpUpperBound_balancedBoundaryProb`, `globalOptimal_balanced_boundary_eq`, `existsUnique_globalOptimal_balanced`, `balanced_optimalDPExtension` |
| Section II.D, Eqs. (8)–(9) | `InformationTheory.dpUpperFn`, `InformationTheory.dpLowerFn` |
| Section II.D, Definition 12 | `InformationTheory.IsSuitablePair` |
| Section II.D, Proposition 2 | `InformationTheory.isSuitablePair_dp` |
| Section II.D, Definition 13 | `InformationTheory.IsLUPrivate` |
| Section II.D, Lemma 1 | `Papers.arxiv_2310_20486.exists_isLUPrivate_extension_iff` |
| Section II.D, Algorithm 1 & Theorem 2 | `Papers.arxiv_2310_20486.optimalLUExtension_notMem_eq_inf'`, `optimalExtensionAlg`, `optimalExtensionAlg_spec` |
| Section II.D, Algorithm 2 | `Papers.arxiv_2310_20486.singleVertexExtensionAlg`, `singleVertexExtensionAlg_notMem_apply`, `singleVertexExtensionAlg_notMem_eq_inf'`, `singleVertexExtensionAlg_spec` |
| Section II.D, Example 3 (Figure 2) | `Papers.arxiv_2310_20486.exampleThreeHittingSet_isBoundaryHittingSet`, `exampleThree_dpUpperBound_values`, `exampleThree_optimalExtension` |
| Section III.A, Lemma 2 | `SimpleGraph.dist_adj_le_succ` |
| Section III.A, Lemmas 3–4 | `InformationTheory.dpUpperFn_eq_of_le`, `dpUpperFn_eq_of_mem_Icc`, `dpUpperFn_eq_one_of_le`, `dpLowerFn_eq_zero_of_le`, `dpLowerFn_eq_of_mem_Icc`, `dpLowerFn_eq_of_le` |
| Section III.A, Lemmas 5–8 | `InformationTheory.IsSuitablePair.symm_mem_Icc`, `isLUPrivate_iff_forall_mem_Icc`, `IsSuitablePair.iterate_upper_le_one_sub_lower`, `IsSuitablePair.self_le_iterate_comp` |
| Section III.A, Lemma 9 | `InformationTheory.IsSuitablePair.sufficient_of_upper` |
| Section III.D, Lemmas 10–12 | `InformationTheory.dpUpperFn_add_dpLowerFn_one_sub`, `dpLowerFn_le_self_and_self_le_dpUpperFn`, `dpLowerFn_dpUpperFn_le_and_le_dpUpperFn_dpLowerFn` |
| Section IV, Strong Reasonable Utility | `Papers.arxiv_2310_20486.IsStrongReasonableUtility`, `IsOptimalDPExtension.strictMaximize_strongReasonableUtility` |
