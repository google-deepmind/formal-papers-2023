# Consensus Graph-Based Multi-View Clustering Using Low-Rank Non-Convex Norm (`arXiv:2312.11157v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record four minor statement and notation discrepancies identified in the compiled LaTeX source (`Main.tex`) of Alaeddine Zahir, Khalide Jbilou, and Ahmed Ratnani, *"A low-rank non-convex norm method for multiview graph clustering"* (`arXiv:2312.11157v2`), together with compiling Lean counterexamples on genuine carriers and sharp amended formulations in [`ErrataWitnesses.lean`](Papers/arxiv_2312_11157/ErrataWitnesses.lean).

---

### 1. Sum of Smallest Laplacian Eigenvalues vs. Exact Laplacian Rank

- **Source location**: `Main.tex` (`arXiv:2312.11157v2`), Section 4.4, line 258:
  > *"Since, $\sum_{i=1}^c \mathbf{v}_i(L_U)=0$ is equivalent to $\operatorname{rank}(L_U)=n-c$, where $\mathbf{v}_i$ corresponds to the i-th smallest eigenvalue."*
- **Note**: For a positive-semidefinite graph Laplacian $L_S \in \mathbb{R}^{n \times n}$ and $c \le n$, all eigenvalues $\mathbf{v}_1(L_S) \le \dots \le \mathbf{v}_n(L_S)$ are nonnegative, so $\sum_{i=1}^c \mathbf{v}_i(L_S) = 0$ holds if and only if at least $c$ eigenvalues vanish, i.e. $\operatorname{rank}(L_S) \le n - c$ (at least $c$ connected components). When the graph has strictly more than $c$ connected components, $\sum_{i=1}^c \mathbf{v}_i(L_S) = 0$ still holds while $\operatorname{rank}(L_S) < n - c$.
- **Counterexample & repair ([`ErrataWitnesses.lean`](Papers/arxiv_2312_11157/ErrataWitnesses.lean))**:
  - `erratum_rank_vs_eigenvalue_sum_counterexample` constructs the $3$-vertex simple graph with a single edge $\{0, 1\}$ ($2$ connected components). Its positive-semidefinite combinatorial Laplacian $L$ satisfies $\mathbf{v}_1(L) = 0$ for $c = 1$, whereas $\operatorname{rank}(L) = 1 \ne 3 - 1$.
  - `repaired_sum_smallestEigenvalue_eq_zero_iff` proves $\sum_{i=1}^c \mathbf{v}_i(L) = 0 \iff \operatorname{rank}(L) \le n - c$, and `repaired_rank_eq_sub_iff` proves $\operatorname{rank}(L) = n - c \iff \bigl(\sum_{i=1}^c \mathbf{v}_i(L) = 0 \wedge n - c \le \operatorname{rank}(L)\bigr)$.

---

### 2. Asymptotic Limits of the Tensor t-Gamma Quasi-Norm

- **Source location**: `Main.tex` (`arXiv:2312.11157v2`), Section 4.3, lines 159–160 (cf. Section 2, unnumbered display equation on line 98):
  > *"its limits are exactly the tubal rank when $\gamma \to 0$, and the tensor nuclear norm when $\gamma \to +\infty$."*
- **Note**: With the $1 / N_3$ normalization in Section 2 (unnumbered display equation on line 98), $\|\mathcal{X}\|_{t-\gamma} = \frac{1}{N_3} \sum_{n_3=1}^{N_3} \|\widetilde{X}^{(n_3)}\|_\gamma$, each positive singular value $\sigma_i(\widetilde{X}^{(k)}) > 0$ contributes $(1 + \gamma)\sigma_i / (\gamma + \sigma_i) \to 1$ as $\gamma \to 0^+$ and $\to \sigma_i$ as $\gamma \to +\infty$. Consequently:
  1. As $\gamma \to 0^+$, $\|\mathcal{X}\|_{t-\gamma}$ converges to the **tensor average rank** $\operatorname{rank}_{\mathrm{a}}(\mathcal{X}) = \frac{1}{N_3} \sum_{k=1}^{N_3} \operatorname{rank}(\widetilde{X}^{(k)})$, which coincides with the tubal rank $\operatorname{rank}_{\mathrm{t}}(\mathcal{X}) = \max_k \operatorname{rank}(\widetilde{X}^{(k)})$ only when all mode-3 Fourier slices have equal rank.
  2. As $\gamma \to +\infty$, $\|\mathcal{X}\|_{t-\gamma}$ converges to $\frac{1}{N_3} \|\mathcal{X}\|_*$ rather than $\|\mathcal{X}\|_*$ whenever $N_3 \ge 2$.
- **Counterexample & repair ([`ErrataWitnesses.lean`](Papers/arxiv_2312_11157/ErrataWitnesses.lean))**:
  - `erratum_tGammaNorm_limits_counterexample` exhibits the nonzero $1 \times 1 \times 2$ real tensor $\mathcal{X}$ with all entries equal to $1$ (Fourier slices $[2]$ of rank $1$ and $[0]$ of rank $0$), showing $\|\mathcal{X}\|_{t-\gamma} \to \operatorname{rank}_{\mathrm{a}}(\mathcal{X}) = 1/2 \ne 1 = \operatorname{rank}_{\mathrm{t}}(\mathcal{X})$ as $\gamma \to 0^+$ and $\|\mathcal{X}\|_{t-\gamma} \to 1 = \frac{1}{2} \|\mathcal{X}\|_* \ne 2 = \|\mathcal{X}\|_*$ as $\gamma \to +\infty$.
  - `repaired_tGammaNorm_limits` proves the general limits $\lim_{\gamma \to 0^+} \|\mathcal{X}\|_{t-\gamma} = \operatorname{rank}_{\mathrm{a}}(\mathcal{X})$ and $\lim_{\gamma \to +\infty} \|\mathcal{X}\|_{t-\gamma} = \frac{1}{N_3} \|\mathcal{X}\|_*$.

---

### 3. Exponent in the Normalized Affinity Formula

- **Source location**: `Main.tex` (`arXiv:2312.11157v2`), Section 3 Eq. (5) (line 133) and Section 4.4 (lines 229–232):
  > *$A^{(v)}=D^{(v)^{-0.5}}S^{(v)}D^{(v)^{0.5}}$ ... "since $H^{(v)}$ is symmetric"*
- **Note**: Because of the positive exponent $+0.5$ on the right factor $D^{(v)^{0.5}}$, $A^{(v)} = D^{(v)^{-0.5}} S^{(v)} D^{(v)^{0.5}}$ is not symmetric in general even when $S^{(v)}$ is symmetric with positive degrees, which prevents $H^{(v)} = \lambda A^{(v)} + \frac{1}{2} P^{(v)}(\mathcal{T}(:,v,:) + \mathcal{T}(:,v,:)^\top) P^{(v)} - \frac{1}{2} P^{(v)} \overline{F}^{(v)} \overline{F}^{(v)\top} P^{(v)}$ from being symmetric. Using the symmetric normalization $A^{(v)} = D^{(v)^{-0.5}} S^{(v)} D^{(v)^{-0.5}}$ restores symmetry of both $A^{(v)}$ and $H^{(v)}$.
- **Counterexample & repair ([`ErrataWitnesses.lean`](Papers/arxiv_2312_11157/ErrataWitnesses.lean))**:
  - `erratum_cglPrintedAffinity_not_symm_counterexample` constructs the symmetric nonnegative positive-degree $2 \times 2$ matrix $S = \begin{pmatrix} 1 & 1 \\ 1 & 0 \end{pmatrix}$ ($d_0 = 2, d_1 = 1$), showing $(D^{-1/2} S D^{1/2})_{01} = 1/\sqrt{2} \ne \sqrt{2} = (D^{-1/2} S D^{1/2})_{10}$ and failure of symmetry of $H^{(v)}$, whereas $D^{-1/2} S D^{-1/2}$ produces a symmetric $H^{(v)}$.
  - `repaired_isSymm_spectralSubproblemMatrix` proves that $H^{(v)}$ is symmetric for every symmetric matrix $S$ under $A^{(v)} = D^{(v)^{-0.5}} S^{(v)} D^{(v)^{-0.5}}$.

---

### 4. Simplex Penalty Exponent and Regularization Scaling in Graph Learning Subproblems

- **Source location**: `Main.tex` (`arXiv:2312.11157v2`), Section 3 Eq. (3) (line 116), Section 4.4 Eq. (8) (line 181), and Section 4.4 Eqs. (18) (line 261), (19) (lines 271–275), and (20) (line 278):
  > *Eq. (3): $\min_{\mathbf{s}_i} \sum_{j=1}^n \|\mathbf{x}_i^{(v)} - \mathbf{x}_j^{(v)}\|_2^2 S_{ij}^{(v)} + \gamma s_{ij}$; Eq. (18): $\min_{S, Q} \sum_{j=1}^n (\sum_{v=1}^V \|\overline{\mathbf{f}}_i^{(v)} - \overline{\mathbf{f}}_j^{(v)}\|_2^2 S_{ij}^{(v)} + \gamma s_{ij}) + \lambda \operatorname{Tr}(Q^\top L_S Q)$; Eq. (19): $\min_{s_i} \|s_i + \frac{1}{2 V \gamma} d_i\|_2^2$, with $d_{i,j} = \lambda \|\mathbf{q}_i - \mathbf{q}_j\|_2^2 + \sum_{v=1}^V \|\overline{\mathbf{f}}_i^{(v)} - \overline{\mathbf{f}}_j^{(v)}\|_2^2$, and Eq. (20): $s_{ij} = \bigl(-\frac{d_{ij}}{2\gamma} + \eta_i\bigr)_+$*.
- **Note**:
  1. Both Eq. (3) and Eq. (18) print a linear term $+\gamma s_{ij}$ on the probability simplex $\sum_{j=1}^n s_{ij} = 1$ (and Eq. (18) also omits the outer sum $\sum_{i=1}^n$ and writes $S_{ij}^{(v)}$ in place of $s_{ij}$). On the simplex, $\sum_{j=1}^n \gamma s_{ij} = \gamma$ is constant, so the water-filling updates in Eq. (8) and Eq. (20) minimize the quadratic penalty $+\gamma s_{ij}^2$ rather than linear $+\gamma s_{ij}$.
  2. Completing the square on $\sum_{j=1}^n (d_{ij} s_{ij} + \gamma s_{ij}^2)$ yields $\gamma \|s_i + \frac{1}{2\gamma} d_i\|_2^2 - \frac{1}{4\gamma}\|d_i\|_2^2$, matching the closed-form update $s_{ij} = (-d_{ij}/(2\gamma) + \eta_i)_+$ in Eq. (20), whereas Eq. (19) introduces an extra factor $V$ in $\frac{1}{2 V \gamma} d_i$.
  3. Using the symmetrized consensus Laplacian $L_{\overline{S}} = D_{\overline{S}} - \frac{1}{2}(S + S^\top)$ (since row-wise simplex updates produce asymmetric $S$ in general), the Dirichlet trace identity $\operatorname{Tr}(Q^\top L_{\overline{S}} Q) = \frac{1}{2} \sum_{i,j=1}^n S_{ij} \|\mathbf{q}_i - \mathbf{q}_j\|_2^2$ contributes $\frac{\lambda}{2} \|\mathbf{q}_i - \mathbf{q}_j\|_2^2$ rather than $\lambda \|\mathbf{q}_i - \mathbf{q}_j\|_2^2$ to the per-edge cost $d_{ij}$.
- **Counterexamples & repair ([`ErrataWitnesses.lean`](Papers/arxiv_2312_11157/ErrataWitnesses.lean))**:
  - `erratum_linear_vs_quadratic_simplex_counterexample` shows for $n = 2$, $e = (0, 1)$, $\gamma = 1$ that the water-filling simplex vector $s^* = (3/4, 1/4)$ uniquely minimizes $\sum_j (e_j s_j + \gamma s_j^2)$ over the simplex, whereas on the literal linear objective $\sum_j (e_j s_j + \gamma s_j)$ it attains $5/4 > 1$ achieved by the vertex distribution $(1, 0)$.
  - `erratum_step3_factor_counterexample` demonstrates for $n = 2, V = 2, c = 1, \lambda = 1, \gamma = 1$ that the water-filling update yields $s^* = (3/4, 1/4)$ (minimizing $\|s + d/(2\gamma)\|_2^2$), whereas Eq. (19) with $1/(2 V \gamma)$ has distinct unique minimizer $(5/8, 3/8)$.
  - `repaired_step3_dirichlet_row_optimality` establishes the exact Dirichlet trace identity $\operatorname{Tr}(Q^\top L_{\overline{S}} Q) = \frac{1}{2}\sum_{i,j} S_{ij}\|\mathbf{q}_i - \mathbf{q}_j\|_2^2$ for every matrix $S$ and unique simplex optimality of $s_i^* = (-d_i / (2\gamma_{\mathrm{eff}}) + \eta_i)_+$ for $\min_{s \in \Delta_n} \|s + d_i / (2\gamma_{\mathrm{eff}})\|_2^2$.

## Source & Attribution

- **Title**: *A low-rank non-convex norm method for multiview graph clustering*
- **Author(s)**: Alaeddine Zahir, Khalide Jbilou, Ahmed Ratnani
- **Copyright**: Copyright © 2023 Alaeddine Zahir, Khalide Jbilou, Ahmed Ratnani (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.11157 (`arXiv:2312.11157v2`); arXiv cs.LG (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This directory contains a Lean 4 formalization of the mathematical theory, optimization models, alternating subproblem solvers, spectral graph characterizations, and iterative algorithms in Alaeddine Zahir, Khalide Jbilou, and Ahmed Ratnani, *"A low-rank non-convex norm method for multiview graph clustering"* (`arXiv:2312.11157v2`), proved entirely **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

All mathematical definitions, objectives, subproblem derivations, Theorem 4.1, and Algorithms 1 and 2 from Sections 2, 3, and 4.1–4.5 of `arXiv:2312.11157v2` are formalized. Section 5 of the paper reports empirical clustering metrics and runtime plots on benchmark datasets (`100Leaves`, `3Sources`, `HW`) and contains no mathematical theorems. Four minor formula discrepancies in `arXiv:2312.11157v2` are analyzed with compiling Lean counterexamples and sharp amended theorems in `## Formalization Notes` and [`ErrataWitnesses.lean`](Papers/arxiv_2312_11157/ErrataWitnesses.lean).

## Module Structure

All declarations live inside `namespace Papers.arxiv_2312_11157`:

- [`Papers/arxiv_2312_11157/`](Papers/arxiv_2312_11157/): Top-level export module importing all five leaf modules.
- [`Defs.lean`](Papers/arxiv_2312_11157/Defs.lean): Multi-view sample collections (`MultiviewSamples`), column sample extraction (`sampleCol`), pairwise squared Euclidean distances (`pairSqDist`), classical similarity kernels (`gaussianSimilarity`, `cosineSimilarity`, `euclideanDistanceMatrix`, `completeBinaryAffinity`), closed-form adaptive-neighbor row weights (`adaptiveNeighborRow`), affinity symmetrization and normalizations (`symmetrizeAffinity`, `normalizedAffinity`, `cglPrintedAffinity`), row-normalized spectral embeddings (`rowNormSq`, `rowNormInvDiag`, `normalizeEmbeddingRows`), and the third-order embedding tensor (`embeddingTensor`).
- [`Model.lean`](Papers/arxiv_2312_11157/Model.lean): Joint `CGMVC-NC` objective (`cgmvcObjective`), `CGL` embedding objective (`cglObjective`), Stiefel manifold feasibility (`IsFeasibleEmbedding`), nonnegativity/coercivity bounds (`cgmvcPenalty_nonneg`, `neg_trace_le_cgmvcObjective`, `cglPenalty_nonneg`), viewwise decompositions (`tFrobNormSq_eq_sum_lateralSlice`, `cgmvcObjective_eq_sum_views`), and a non-degenerate `V = 2, n = 3, c = 2` witness (`cgmvcModel_nondegenerate_witness`).
- [`Subproblems.lean`](Papers/arxiv_2312_11157/Subproblems.lean):
  - **Step 1**: Closed-form quadratic simplex optimality (`firstStep_closedForm_optimal`), $k$-nearest-neighbor closed-form weights (`firstStep_knn_closedForm`), and mean regularization identity (`knnMeanRegularization`).
  - **Step 2 ($F^{(v)}$-subproblem)**: Viewwise decomposition (`cgmvcObjective_eq_sum_fSubproblemObj`), trace expansion (`fSubproblemObj_eq_trace`), symmetric Picard linearization matrix (`picardH`, `isSymm_picardH`, `fSubproblemObj_eq_neg_trace_picardH`), and Ky Fan top-$c$ eigenvector update (`picardFUpdate`, `isOrthonormalCols_picardFUpdate`, `picardFUpdate_isMax`).
  - **Step 2 ($\mathcal{T}$-subproblem)**: Global optimality of the T-SVD t-Gamma proximal operator (`tSubproblem_global_min`) and monotone convergence of the scalar fixed-point iteration (`tSubproblem_fixedPoint_limit`).
  - **Step 3 (Theorem 4.1 & consensus graph updates)**: Connected-component count vs. zero-eigenvalue multiplicity and Laplacian rank (`laplacianZeroMultiplicity_eq_connectedComponents`), sharp smallest-eigenvalue sum rank criteria (`laplacianSmallestEigenvaluesSum_eq_zero_iff_rank_le`, `laplacianRank_eq_sub_iff_smallestEigenvaluesSum_eq_zero`), Ky Fan optimality of the consensus frame `Q` (`step3_Q_update_isMin`), Dirichlet row decoupling (`step3Objective_eq_dirichlet_sum`), and closed-form row updates (`step3_S_row_closedForm`).
- [`Algorithm.lean`](Papers/arxiv_2312_11157/Algorithm.lean): CGL consensus graph learning subproblem (`cglConsensusRowObjective`, `cglConsensusObjective`, `cglConsensusRowObjective_eq_sum_dist_add_gamma`, `cglConsensusRowObjective_isMin_of_minDist`), Picard zero-row normalization safety and surrogate consistency (`normalizeEmbeddingRows_zero_row_eq_zero`, `fSubproblem_picard_surrogate_eq`), Algorithm 1 `Q`- and `S`-steps with descent and adaptive `λ` scheduling (`algo1QStep`, `algo1SStep`, `algo1UpdateLambda`), Algorithm 2 initialization and alternating inner updates (`algo2InitH`, `algo2FStep`, `algo2TStep`, `algo2TStep_cgmvcObjective_le`), and the relative objective stopping criterion (`relObjError`, `algo2Converged`, `algo2Converged_of_nonincreasing`).
- [`ErrataWitnesses.lean`](Papers/arxiv_2312_11157/ErrataWitnesses.lean): Compiling counterexamples on genuine mathematical carriers and sharp amended theorems for the four formula discrepancies documented in `## Formalization Notes`.
