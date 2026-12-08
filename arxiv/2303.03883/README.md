# `arxiv-2303.03883`: A Note on the Bures–Wasserstein Metric

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system) of Shravan Mohan,
*"A note on the Bures-Wasserstein metric"* (`arXiv:2303.03883v1`).

## Formalization Notes

The notes below record four statement discrepancies encountered while formalizing the compiled source
`bare_jrnl.tex`
of Shravan Mohan, *"A note on the Bures-Wasserstein metric"* (`arXiv:2303.03883v1`, 2023-03-07). For
each item we give the exact compiled-source location in `arXiv:2303.03883v1`, a mathematical
analysis under the paper's standing assumptions, a compiling Lean 4 counterexample on genuine
positive-definite matrices, and the amended statement proved in the formalization.

---

### 1. Repeated Subset Constraint in the Second Alternating-Projection Step

- **Source location (`arXiv:2303.03883v1`)**: Section II, *"BW distance between convex sets"*,
  `bare_jrnl.tex` lines 255–260 (compare Figure 1, item 1, lines 112–116).
- **Note**: In the body text, after minimizing over $(K, A)$ with $A \in \mathcal{A}$
  (lines 247–252), the second alternating step minimizes
  $$\mathrm{Tr}(A) + \mathrm{Tr}(B) - 2\,\mathrm{Tr}\!\left(\sqrt{A}\,K\right)$$
  over $(K, B)$ subject to
  $$\begin{bmatrix} B & K^\top \\ K & I \end{bmatrix} \succeq 0, \quad A \in \mathcal{A},$$
  repeating $A \in \mathcal{A}$ on line 259 in place of the target-set membership constraint
  $B \in \mathcal{B}$ written in Figure 1, item 1 (line 116). When $B \in \mathcal{P}(n)$ is not
  constrained to lie in $\mathcal{B}$, choosing $(B, K) = (A, \sqrt{A})$ makes the objective vanish
  for every $A \in \mathcal{A} \cap \mathcal{P}(n)$, even when $\mathcal{A}$ and $\mathcal{B}$ are
  at strictly positive Bures–Wasserstein distance (such as the constant-trace convex subsets
  $\mathcal{A} = \{X \in \mathcal{P}(5) : \mathrm{Tr}(X) = 1\}$ and
  $\mathcal{B} = \{X \in \mathcal{P}(5) : \mathrm{Tr}(X) = 2\}$ of Table 1, where the squared
  Bures–Wasserstein distance is $3 - 2\sqrt{2} > 0$).
- **Lean counterexample** ([`TraceSlices.lean`](Papers/arxiv_2303_03883/TraceSlices.lean)):
  `Papers.arxiv_2303_03883.literal_eq259_min_eq_zero` and
  `Papers.arxiv_2303_03883.literal_second_step_eq259_min_zero_lt_buresDist` (demonstrated directly
  on the positive-definite constant-trace slices
  `Papers.arxiv_2303_03883.posDefTraceSlice (Fin 5) 1` and
  `Papers.arxiv_2303_03883.posDefTraceSlice (Fin 5) 2`).
- **Amended statement** ([`ConvexSets.lean`](Papers/arxiv_2303_03883/ConvexSets.lean)):
  `Papers.arxiv_2303_03883.isLeast_bures_point_to_set_sdp_iff`,
  `Papers.arxiv_2303_03883.isMinOn_bures_alg1_step_iff`, and
  `Papers.arxiv_2303_03883.isAlternatingBuresSeq_iff_sdp` (requiring $B \in \mathcal{B}$ as in
  Figure 1, line 116).

---

### 2. Weight Normalization in the Barycenter Fixed-Point Equation

- **Source location (`arXiv:2303.03883v1`)**: Section II, *"BW barycenter"*, `bare_jrnl.tex`
  line 263, compared against lines 134, 178, 267, and 297 (Table 1, row 2).
- **Note**: Line 263 states the conventional fixed-point equation for the weighted
  Bures–Wasserstein barycenter as
  $$X = \sqrt{X^{-1}}\left(\sum_{i=1}^N w_i \sqrt{\sqrt{X} A_i \sqrt{X}}\right)^2 \sqrt{X^{-1}}$$
  without normalizing the weights $w_i$ by $W = \sum_{j=1}^N w_j$. While the semidefinite program in
  lines 134 and 267 minimizing $\sum_{i=1}^N w_i \rho^2(A_i, X)$ is invariant under positive
  rescaling of $w$, Table 1 (line 178) uses the unnormalized weight vector
  $w = [0.8766, 0.6682, 1.0852, 1.1009, 0.524]$ with $W = 4.2549 \neq 1$ and reports close numerical
  agreement between $X_{\mathrm{opt}}$ and $X_{\mathrm{fp}}$. Unwrapping the congruence by
  $\sqrt{X}$ shows that $X \succ 0$ satisfies the literal unnormalized equation on line 263 if and
  only if $X = \sum_{i=1}^N w_i \sqrt{\sqrt{X} A_i \sqrt{X}}$, whose right-hand side is homogeneous
  of degree $1/2$ in $X$ and degree $1$ in $w$. Consequently, the unique positive-definite solution
  of the literal unnormalized equation on line 263 is $W^2 X_{\mathrm{opt}}$, which agrees with the
  unique Bures–Wasserstein barycenter $X_{\mathrm{opt}}$ if and only if $W = 1$ (for $n \ge 1$); on
  the Table 1 weights it scales $X_{\mathrm{opt}}$ by $(42549 / 10000)^2 \approx 18.1042$.
- **Lean counterexample** ([`Barycenter.lean`](Papers/arxiv_2303_03883/Barycenter.lean)):
  `Papers.arxiv_2303_03883.posDef_unnormalized_eq263_iff_smul_sq`,
  `Papers.arxiv_2303_03883.unnormalized_eq263_ne_buresBarycenter_of_sum_ne_one`,
  `Papers.arxiv_2303_03883.table1_weights_unnormalized_eq263_ne_sdp_barycenter_of_posDef`, and
  `Papers.arxiv_2303_03883.table1_weights_unnormalized_eq263_ne_sdp_barycenter` (on $5 \times 5$
  positive-definite matrices using `Papers.arxiv_2303_03883.table1Weights`).
- **Amended statement** ([`Barycenter.lean`](Papers/arxiv_2303_03883/Barycenter.lean)):
  `Papers.arxiv_2303_03883.existsUnique_posDef_buresBarycenter_and_fixedPoint` (normalizing $w_i$
  by $\sum_j w_j$ for arbitrary nonnegative weights with positive sum) and
  `Papers.arxiv_2303_03883.existsUnique_posDef_buresBarycenter_eq263_of_sum_eq_one` (for
  $\sum_i w_i = 1$).

---

### 3. Shared Auxiliary Matrix and Unindexed Trace Term in Multi-Anchor Constraints

- **Source location (`arXiv:2303.03883v1`)**: Section II, Figure 1, item 3, `bare_jrnl.tex`
  lines 146–150.
- **Note**: For incorporating multiple Bures–Wasserstein distance bounds from anchor
  matrices $A_i$ into a convex program, Figure 1, item 3 writes
  $$\begin{bmatrix} X & K^\top \\ K & I \end{bmatrix} \succeq 0, \qquad
    \mathrm{Tr}(A) + \mathrm{Tr}(X) - 2\,\mathrm{Tr}\!\left(\sqrt{A_i}\,K\right) \le d_{A_i}
    \quad \forall i,$$
  omitting the index $i$ on $\mathrm{Tr}(A)$ (with $d_{A_i}$ denoting the squared-distance budget,
  consistent with $\rho^2(A, X) \le 10$ in Table 1, line 228) and using a single auxiliary matrix $K$
  across all anchors $i$ rather than a separate matrix $K_i$ per anchor (contrast Figure 1, item 2,
  lines 135–138). Because the unique optimal coupling factor $K_i = V_i \sqrt{X}$ attaining
  $\rho^2(A_i, X)$ depends on the orthogonal polar factor $V_i$ aligning $A_i$ with $X$, requiring a
  single $K$ to serve two non-commuting positive-definite anchors $A_1, A_2$ strictly shrinks the
  projected feasible region inside $\{X \succ 0 : \forall i,\, \rho^2(A_i, X) \le d_{A_i}\}$.
- **Lean counterexample** ([`ConvexConstraint.lean`](Papers/arxiv_2303_03883/ConvexConstraint.lean)):
  `Papers.arxiv_2303_03883.shared_aux_multi_bures_strict_subset_fin_two` (exhibiting $2 \times 2$
  positive-definite matrices $X = \mathrm{diag}(4, 1)$, $A_1 = X$, and $A_2 = Q X Q^\top$ for a
  Pythagorean orthogonal rotation $Q \in O(2)$ such that $X$ satisfies both Bures–Wasserstein
  bounds while no single $K$ with $K^\top K \preceq X$ satisfies both linear trace inequalities
  simultaneously).
- **Amended statement** ([`ConvexConstraint.lean`](Papers/arxiv_2303_03883/ConvexConstraint.lean)):
  `Papers.arxiv_2303_03883.fst_image_buresMultiLiftedSet_eq` and
  `Papers.arxiv_2303_03883.isMinOn_multi_buresConstraint_iff_lifted` (indexing both
  $\mathrm{Tr}(A_i)$ and $K_i$ by $i$).

---

### 4. Open-Cone Attainment Threshold for Minimum Frobenius Norm Subject to a BW Bound

- **Source location (`arXiv:2303.03883v1`)**: Section II, *"BW distance as convex constraint"*,
  `bare_jrnl.tex` lines 276 and 292–295 (compare Section III, Table 1, row 3, lines 227–242 and 297).
- **Note**: Line 276 defines the Bures–Wasserstein constraint set over the open
  positive-definite cone $\{X \in \mathrm{PD}(n) : \rho(A, X) \le d\}$, and lines 292–295 pose the
  example program $\min_X \|X\|_F$ subject to $\rho(A, X) \le d$ without restricting the radius $d$.
  For $A \in \mathrm{PD}(n)$ ($n \ge 1$), $\rho(A, 0) = \sqrt{\mathrm{Tr}(A)}$. Whenever
  $d \ge \sqrt{\mathrm{Tr}(A)}$, the rays $X_\varepsilon = \varepsilon A \in \mathrm{PD}(n)$
  ($0 < \varepsilon \le 1$) are feasible with $\|X_\varepsilon\|_F \to 0$, whereas $\|X\|_F > 0$ for
  every $X \in \mathrm{PD}(n)$, so the infimum over `{X ∈ PD(n) : ρ(A, X) ≤ d}` is $0$ and is not
  attained in $\mathrm{PD}(n)$ (it is attained at $X = 0$ on the positive-semidefinite closure
  $\mathrm{PSD}(n)$). Conversely, in the non-degenerate regime $0 \le d < \sqrt{\mathrm{Tr}(A)}$
  (which includes the Table 1 computation where $\mathrm{Tr}(A) = 30.0001 > 10 = d^2$), the unique
  positive-semidefinite minimizer automatically satisfies strict positive definiteness $X \succ 0$,
  so the minimum is uniquely attained inside $\mathrm{PD}(n)$.
- **Lean counterexample** ([`MinFrobeniusBall.lean`](Papers/arxiv_2303_03883/MinFrobeniusBall.lean)):
  `Papers.arxiv_2303_03883.no_isMinOn_frobenius_buresPosDefBall_of_sqrt_trace_le` and
  `Papers.arxiv_2303_03883.no_isMinOn_frobenius_buresPosDefBall_fin_two_witness` (with
  positive-semidefinite attainment at $X = 0$ in
  `Papers.arxiv_2303_03883.isLeast_frobenius_buresPosSemidefBall_of_sqrt_trace_le`).
- **Amended statement** ([`MinFrobeniusBall.lean`](Papers/arxiv_2303_03883/MinFrobeniusBall.lean)):
  `Papers.arxiv_2303_03883.existsUnique_isMinOn_frobenius_buresPosDefBall`,
  `Papers.arxiv_2303_03883.posDef_of_isMinOn_frobenius_buresPosSemidefBall`, and
  `Papers.arxiv_2303_03883.spectral_kkt_of_isMinOn_frobenius_buresPosDefBall` (proving unique
  positive-definite attainment, commutativity $A X = X A$, boundary activity $\rho(A, X) = d$, and
  the cubic KKT eigenvalue law $2 y_i^3 = \lambda (\sqrt{a_i} - y_i)$ for all
  $0 < d < \sqrt{\mathrm{Tr}(A)}$).

## Source & Attribution

- **Title**: *A note on the Bures-Wasserstein metric*
- **Author**: Shravan Mohan
- **Copyright**: Copyright © 2023 Shravan Mohan (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2303.03883 (`arXiv:2303.03883v1`, submitted 2023-03-07; compiled TeX source `bare_jrnl.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — canonical summary https://creativecommons.org/licenses/by/4.0/ and full legal code https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The original preprint is licensed without warranties of any kind as described in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2303_03883/` and `Papers/arxiv_2303_03883/*.lean`) and companion documentation (`README.md`) constitute an AI-generated formal mathematical adaptation translating, formalizing, and verifying the definitions, lemmas, optimization formulations, and analytical use cases of the preprint in Lean 4. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

- **Package modules**: [`Papers/arxiv_2303_03883/`](Papers/arxiv_2303_03883/) (`Papers.arxiv_2303_03883`). All declarations live in `namespace Papers.arxiv_2303_03883`.
- **Mathematical scope**: Every compiled mathematical definition, variational characterization, semidefinite-programming equivalence, algorithm formulation (Figure 1, items 1–3, including global convergence of alternating Bures–Wasserstein projections on compact convex subsets of positive-definite matrices), and analytical use case underlying Table 1 in `arXiv:2303.03883v1` (Sections I–IV, lines 16–300 of `bare_jrnl.tex`) is formalized with zero `sorry`s. For the numerical CVXPY experiments in Section III / Table 1, we prove the exact closed-form distance, collinearity, fixed-point scaling, and spectral Karush–Kuhn–Tucker optimality theorems that govern all three computational benchmarks on genuine positive-definite matrices (including `Fin 5` specializations).
- **Statement discrepancies**: Four compiled-source statement discrepancies are documented in `## Formalization Notes` alongside compiling counterexamples on positive-definite matrices and sharp amended theorems.

## Section-to-Module Mapping

| Module | Paper Section(s) (`bare_jrnl.tex`) | Mathematical Contents |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2303_03883/Defs.lean) | Section I (lines 29–47) & Section II opening (lines 48–56) | Spectral square-root decomposition $\sqrt{X} = U \Sigma^{1/2} U^\top$, square-root set $\mathcal{S}(X) = \{\sqrt{X} U : U \in O(n)\} = \{M : M M^\top = X\}$, closed-form Bures–Wasserstein distance $\rho(A, B)$ and $\rho^2(A, B)$ with bridges to `TauCeti.gaussianWassersteinSq` and `TauCeti.wassersteinEDist`, two-sided and one-sided orthogonal Procrustes characterizations, triangle inequality, definiteness, and the `MetricSpace` structure on `Papers.arxiv_2303_03883.BuresPosDef` |
| [`SemidefiniteRelaxation.lean`](Papers/arxiv_2303_03883/SemidefiniteRelaxation.lean) | Section II, Main Lemma & SDP (lines 58–101) | Unit-contraction block LMI `Papers.arxiv_2303_03883.contractionBlockSet`, diagonal sign-flip and SVD dominance proof (`Papers.arxiv_2303_03883.svd_sign_flip_dominates_contraction`), tightness of the linear contraction SDP (`Papers.arxiv_2303_03883.exists_orthogonal_isMaxOn_contractionBlockSet`), positive-definite congruence (`Papers.arxiv_2303_03883.posSemidef_fromBlocks_iff_sqrt_inv`) and positive-semidefinite factorization of the scaled block LMI `Papers.arxiv_2303_03883.scaledContractionBlockSet`, and exact SDP representation of $\rho^2(A, B)$ (`Papers.arxiv_2303_03883.isLeast_bures_sdp`, `Papers.arxiv_2303_03883.existsUnique_bures_sdp_minimizer_of_posDef`) |
| [`ConvexSets.lean`](Papers/arxiv_2303_03883/ConvexSets.lean) | Section II, Figure 1 item 1 (lines 106–130) & lines 245–260 | Point-to-set and joint set-to-set Bures–Wasserstein SDPs (`Papers.arxiv_2303_03883.buresSetLiftedFeasible`, `Papers.arxiv_2303_03883.isLeast_bures_point_to_set_sdp_iff`), joint convexity of $(A, B) \mapsto \rho^2(A, B)$ on $\mathrm{PSD}(n) \times \mathrm{PSD}(n)$ (`Papers.arxiv_2303_03883.convexOn_buresWassersteinSq_prod`), and monotonic descent and distance convergence of alternating Bures–Wasserstein projections (`Papers.arxiv_2303_03883.IsAlternatingBuresSeq`) |
| [`AlternatingConvergence.lean`](Papers/arxiv_2303_03883/AlternatingConvergence.lean) | Section II, Figure 1 item 1 (lines 106–130) & line 245 | Continuity of $\rho^2$ and $\rho$ on the PSD cone, existence of alternating projection sequences on nonempty compact sets (`Papers.arxiv_2303_03883.exists_isAlternatingBuresSeq_of_isCompact`), Bures optimal transport map and subgradient bounds (`Papers.arxiv_2303_03883.buresOptimalTransportMap`), coordinatewise-to-global optimality (`Papers.arxiv_2303_03883.isMinOn_buresWassersteinSq_prod_of_coordinatewise_isMinOn`), global convergence of alternating projections to the exact set-to-set infimum on compact convex subsets of positive-definite matrices (`Papers.arxiv_2303_03883.tendsto_sInf_buresWassersteinDist_of_isAlternatingBuresSeq`), iterate convergence under uniqueness, and a `Fin 2` witness |
| [`TraceSlices.lean`](Papers/arxiv_2303_03883/TraceSlices.lean) | Section II eq. (259) (lines 255–260) & Section III, Table 1 row 1 (lines 165–177, 297) | Sharp trace lower bound $\rho^2(A, B) \ge (\sqrt{\mathrm{Tr}(A)} - \sqrt{\mathrm{Tr}(B)})^2$ with collinearity equality criterion $B = (\mathrm{Tr}(B)/\mathrm{Tr}(A)) A$, closed-form `Fin 5` solution $3 - 2\sqrt{2}$ and one-step convergence for constant-trace slices (`Papers.arxiv_2303_03883.posDefTraceSlice`, `Papers.arxiv_2303_03883.table1_useCase1_posDefTraceSlice_fin_five`), and collapse analysis of the repeated constraint in line 259 |
| [`Barycenter.lean`](Papers/arxiv_2303_03883/Barycenter.lean) | Section II, Figure 1 item 2 (lines 131–140), lines 261–273 & Section III, Table 1 row 2 (lines 178–226, 297) | Multi-block SDP formulation of the weighted Bures–Wasserstein barycenter (with optional convex constraints), boundary optimality $K_i^\top K_i = X_0$ (`Papers.arxiv_2303_03883.boundary_of_isMinOn_buresBarycenterSDPCost`), global existence and uniqueness of $X_{\mathrm{opt}} \succ 0$ and equivalence with the normalized fixed-point equation (`Papers.arxiv_2303_03883.existsUnique_posDef_buresBarycenter_and_fixedPoint`), and the $(\sum_i w_i)^2$ scaling law for unnormalized weights in equation (263) vs. Table 1 |
| [`ConvexConstraint.lean`](Papers/arxiv_2303_03883/ConvexConstraint.lean) | Section II, Figure 1 item 3 (lines 141–152) & lines 274–290 | Exact projection equivalence between Bures–Wasserstein balls and lifted block-LMI sets (`Papers.arxiv_2303_03883.fst_image_buresLiftedConstraintSet_eq`), convexity of Bures–Wasserstein balls (`Papers.arxiv_2303_03883.convex_buresPosDefBall`), and indexed multi-anchor Algorithm 3 convex programs vs. the shared-$K$ restriction in Figure 1 item 3 |
| [`MinFrobeniusBall.lean`](Papers/arxiv_2303_03883/MinFrobeniusBall.lean) | Section II, lines 276, 291–295 & Section III, Table 1 row 3 (lines 227–242, 297) | Compactness of PSD Bures–Wasserstein balls and complete spectral/KKT characterization of $\min_{\rho(A, X) \le d} \|X\|_F$ across both $0 \le d < \sqrt{\mathrm{Tr}(A)}$ (`Papers.arxiv_2303_03883.existsUnique_isMinOn_frobenius_buresPosDefBall`, `Papers.arxiv_2303_03883.spectral_kkt_of_isMinOn_frobenius_buresPosDefBall`) and $d \ge \sqrt{\mathrm{Tr}(A)}$ (`Papers.arxiv_2303_03883.no_isMinOn_frobenius_buresPosDefBall_of_sqrt_trace_le`) |
| [`Papers/arxiv_2303_03883/`](Papers/arxiv_2303_03883/) | Sections I–IV | Umbrella module re-exporting all eight submodules |
