# Formalization of `arXiv:2305.15202v2`: Privacy-Preserving Finite-Time Push-Sum Gradient Method

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A Privacy-Preserving Finite-Time Push-Sum based Gradient Method for Distributed Optimization over Digraphs*
- **Author(s)**: Xiaomeng Chen, Wei Jiang, Themistoklis Charalambous, Ling Shi
- **Copyright**: Copyright © 2023 Xiaomeng Chen, Wei Jiang, Themistoklis Charalambous, Ling Shi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.15202 (`arXiv:2305.15202v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory formalizes the mathematical definitions, algorithms, lemmas, propositions, theorems, and examples of Xiaomeng Chen, Wei Jiang, Themistoklis Charalambous, and Ling Shi, *"A Privacy-Preserving Finite-Time Push-Sum based Gradient Method for Distributed Optimization over Digraphs"* (`arXiv:2305.15202v2`, compiled TeX source `pr_arxiv.tex`), inside namespace `Papers.arxiv_2305_15202`.

## Module Map

- **`PaperLib/LinearAlgebra/Matrix/PairMinpolyHankel.lean`**: Reusable matrix-pair minimal polynomial `Matrix.pairMinpoly`, reduced polynomial `Matrix.pairReducedPoly`, final-value telescoping identity, Hankel nullspace uniqueness, and generic full-rank Hankel recovery on almost every initial orbit.
- **`Papers/arxiv_2305_15202/`**: Root umbrella module re-exporting all six paper modules.
- **`Papers/arxiv_2305_15202/Defs.lean`**: Core definitions for conventional Push-Sum (`Section II.B`), PrFTPS state decomposition, block transition matrix `P̂`, minimal/reduced polynomials, Hankel matrices, and max-consensus termination (`Section III.A`, `Algorithm 1`), PrFTPS-GD dynamics (`Section III.B`, `Algorithm 2`), and adversary observation/uncertainty sets (`Section II.C`, `Section III.D`).
- **`Papers/arxiv_2305_15202/PushSum.lean`**: Matrix properties (nonnegativity, column-stochasticity, irreducibility, primitivity), mass conservation, strict denominator positivity, and asymptotic average consensus of conventional Push-Sum (`Section II.B`, `Proposition 1`).
- **`Papers/arxiv_2305_15202/PrFTPS.lean`**: Step-`0` mass conservation, block matrix primitivity, exact reduced-polynomial average identity, existence and step bounds of distributed max-consensus stopping (`exists_stallCounter_eq_stopThreshold`, `stallCounter_eq_stopThreshold_bounds`), Lebesgue-null singular Hankel locus, and finite-time exact average consensus of `Algorithm 1` (`Section III.A`, `Appendix A`, `Theorem 1(1)`).
- **`Papers/arxiv_2305_15202/Convergence.lean`**: Existence and uniqueness of the global optimal solution to `Problem (1)` (`isMinOn_sum_iff_sum_grad_eq_zero`, `existsUnique_isMinOn_sum_of_strongConvexOn_of_hasLipschitzGrad`), Perron–Frobenius left eigenvector uniqueness (`Lemma 1`), Schur stability and weighted similarity contraction norms arbitrarily close to the spectral radius via discrete Lyapunov / Stein series (`Lemma 2`: `exists_similarity_contraction_norm_of_spectralRadius_lt`, `exists_similarity_contraction_norm`), explicit linear convergence rate of `Algorithm 2` wired directly to `Algorithm 1` (`prftpsGd_linear_convergence`, `prftpsGd_coupled_linear_convergence`, `prftpsGd_hankel_coupled_linear_convergence`, `Theorem 1(2)`), and the `Section IV` `n = 5, p = 3` distributed least-squares joint non-vacuity witness (`section_iv_least_squares_witness`).
- **`Papers/arxiv_2305_15202/Privacy.lean`**: Step-`0` perturbation invariance (`Appendix B`, Eqs. `(12)`–`(14)`), infinite-diameter uncertainty privacy (`Metric.ediam = ⊤`) against honest-but-curious node coalitions (`Theorem 2(1)`) and external link eavesdroppers (`Theorem 2(2)`), gradient privacy at every `Algorithm 2` round (`Definition 2`), and a joint non-vacuity witness on the `5`-node digraph (`section_iii_privacy_witness`).
- **`Papers/arxiv_2305_15202/Errata.lean`**: Machine-checked counterexamples on genuine digraphs and matrices demonstrating the compiled-source statement discrepancies documented under `## Formalization Notes` below.

## Formalized Results Summary

| Source Reference (`pr_arxiv.tex`) | Formalized Declaration(s) | Module |
| :--- | :--- | :--- |
| `Section I` & `III.B`, `Problem (1)` (L83–L85, L349) | `isMinOn_sum_iff_sum_grad_eq_zero`, `existsUnique_isMinOn_sum_of_strongConvexOn_of_hasLipschitzGrad` | `Convergence.lean` |
| `Section II.B`, `Proposition 1` (L119–L135) | `pushSumMatrix_mem_colStochastic`, `pushSumWeightTraj_pos`, `tendsto_pushSumRatio`, `tendsto_pushSumRatio_real` | `PushSum.lean` |
| `Section III.A`, `Algorithm 1`, `Theorem 1(1)` (L185–L323, L427, L522–L548) | `prftpsPolyAvg_eq_average`, `exists_stallCounter_eq_stopThreshold`, `stallCounter_eq_stopThreshold_bounds`, `eq_prftpsPairReducedPoly_of_denom_hankel_ker`, `volume_setOf_not_isUnit_prftpsHankel_eq_zero`, `prftps_exact_average`, `prftps_exact_average_euclidean` | `PrFTPS.lean` |
| `Section III.C`, `Lemma 1` (L415–L417) | `existsUnique_left_perron_eigenvector` | `Convergence.lean` |
| `Section III.C`, `Lemma 2` (L419–L420) | `exists_similarity_contraction_norm_of_spectralRadius_lt`, `exists_similarity_contraction_norm` | `Convergence.lean` |
| `Section III.C`, `Algorithm 2`, `Theorem 1(2)` (L352–L373, L429–L430, L549–L586) | `prftpsGd_linear_convergence`, `prftpsGdCoupledTraj_eq_prftpsGdTraj`, `prftpsGd_coupled_linear_convergence`, `prftpsGd_hankel_coupled_linear_convergence` | `Convergence.lean` |
| `Section IV`, Eq. `(9)` (L490–L495) | `simDigraphFive`, `simMixMatrixFive`, `simLeastSquaresObj`, `section_iv_least_squares_witness` | `Convergence.lean` |
| `Section II.C` & `III.D`, `Definitions 1–4` & `Theorem 2(1)–(2)` (L137–L177, L437–L486, L587–L632) | `honestCurious_privacy`, `honestCurious_privacy_of_loopless`, `eavesdropper_privacy`, `eavesdropper_privacy_of_no_selfLoops`, `eavesdropper_privacy_of_subset_arcSet`, `prftpsGd_gradient_privacy`, `prftpsGd_gradient_privacy_of_subset_arcSet`, `section_iii_privacy_witness` | `Privacy.lean` |

## Scope Notes

Every mathematical definition, assumption, lemma, proposition, theorem, and problem setup in `pr_arxiv.tex` (`arXiv:2305.15202v2`) is formalized. Figure `Fig. 1` (`ft_new.png`, L377–L382) illustrates the two-timescale consensus schedule (`k_1` consensus steps in outer step `0` and `k_{\max}` steps in outer steps `t ≥ 1`; note `Fig. 1`'s caption writes `k_{\max} = D_{\max} + 1` whereas `Algorithm 1` L318 and `Section IV` L494 specify `k_{\max} = D_{\max} + 2`). Empirical trajectory plots in `Section IV` (`Fig. 2`, `comp6.eps.png`, L495–L505) illustrate numerical runs and are outside the theorem scope, while the exact `Section IV` optimization model (`n = 5, p = 3`, digraph, row-stochastic mixing matrix, quadratic costs, strong convexity/smoothness constants, step size `η = 0.1`, global optimality, and coupled trajectory convergence) is formally verified in `Papers.arxiv_2305_15202.section_iv_least_squares_witness`.

## Formalization Notes

Three groups of minor repairable statement inaccuracies in the compiled source `pr_arxiv.tex` (`arXiv:2305.15202v2`) were identified during formalization, together with implicit standing hypotheses made explicit in the Lean statements. Each statement inaccuracy is accompanied by machine-checked counterexamples under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `Papers/arxiv_2305_15202/Errata.lean` together with the sharp repaired theorems and all downstream proofs in `Convergence.lean`, `PrFTPS.lean`, and `Privacy.lean`.

### 1. Kronecker Product Eigenvector Uniqueness and Deflated Spectral Radius (`Lemma 1` & `Lemma 2`, `pr_arxiv.tex:415–420`, `arXiv:2305.15202v2`)

- **Literal statement in source**: `Lemma 1` (`pr_arxiv.tex:415–417`) states that for $A = \bar{A} \otimes I_p$ with $\bar{A} \in \mathbb{R}^{n \times n}$ irreducible and row-stochastic, $A$ has a unique normalized nonnegative left $1$-eigenvector $u$ ($u^\top \mathbf{1}_{np} = np$); `Lemma 2` (`pr_arxiv.tex:419–420`) states that $A - \frac{1}{n} \mathbf{1}_{np} u^\top$ has spectral radius strictly less than $1$.
- **Discrepancy**: For any decision dimension $p \ge 2$, the Kronecker product $A = \bar{A} \otimes I_p$ is reducible with a $p$-dimensional left $1$-eigenspace ($u_{\bar{A}} \otimes e_r$ for $r = 1, \dots, p$), so the normalized nonnegative left $1$-eigenvector is non-unique, and subtracting the rank-one matrix $\frac{1}{n}\mathbf{1}_{np}u^\top$ (or $\frac{1}{np}\mathbf{1}_{np}u^\top$) leaves $p - 1$ eigenvalues equal to $1$ ($\rho = 1$).
- **Counterexamples (`Papers/arxiv_2305_15202/Errata.lean`)**:
  - `Papers.arxiv_2305_15202.erratum_lemma1_kronecker_nonunique`: exhibits two distinct normalized nonnegative left $1$-eigenvectors of $A = \bar{A} \otimes I_2$ on the strongly connected $2$-cycle (`n = 2, p = 2`).
  - `Papers.arxiv_2305_15202.erratum_lemma2_kronecker_spectral_radius` and `Papers.arxiv_2305_15202.erratum_lemma2_kronecker_np_norm_spectral_radius`: prove `¬ M_kron.IsSchurStable` (eigenvalue `1`) for both the $1/n = 1/2$ and $1/(np) = 1/4$ rank-one deflations (`n = 2, p = 2`).
- **Sharp repair (`Papers/arxiv_2305_15202/Convergence.lean`)**:
  - `Papers.arxiv_2305_15202.existsUnique_left_perron_eigenvector` (`Lemma 1`) proves uniqueness of the strictly positive left $1$-eigenvector `u : V → ℝ` (`u ⬝ᵥ 1 = n`) for the $n \times n$ matrix $\bar{A}$.
  - `Papers.arxiv_2305_15202.exists_similarity_contraction_norm_of_spectralRadius_lt` and `Papers.arxiv_2305_15202.exists_similarity_contraction_norm` (`Lemma 2`) prove Schur stability (`ρ(M) < 1`) and construct invertible similarity matrices `C` with contraction factor arbitrarily close to `ρ(M)` for $M = \bar{A} - n^{-1}\mathbf{1}_n u^\top$, lifting the contraction to $(M \otimes I_E)$ via `Matrix.kronIdMap` in `Theorem 1(2)`.

### 2. Early Hankel Rank Loss on Non-Generic Initial Trajectories (`Algorithm 1` & `Theorem 1(1)`, `pr_arxiv.tex:283, 315–316, 427`, `arXiv:2305.15202v2`)

- **Literal statement in source**: `Algorithm 1` (`pr_arxiv.tex:315–316`) determines $D_j$ online by stopping at the first defective Hankel matrix, and `Theorem 1(1)` (`pr_arxiv.tex:427`) states finite-time exact average consensus unconditionally for arbitrary initial decompositions (while the text at `pr_arxiv.tex:283` notes the Lebesgue-measure-zero exceptional set).
- **Discrepancy**: For non-generic initial decompositions lying in a proper $\hat{P}$-invariant subspace, the successive difference sequence $d_j(k) = x_{j,1}^\alpha(k+2) - x_{j,1}^\alpha(k+1)$ can vanish identically from $k = 0$, making the $1 \times 1$ Hankel matrix singular at $m = 1$ even when $D_j \ge 1$.
- **Counterexample (`Papers/arxiv_2305_15202/Errata.lean`)**:
  - `Papers.arxiv_2305_15202.erratum_alg1_hankel_early_rank_loss`: constructs an admissible initialization on the strongly connected $2$-cycle (`twoCycleDigraph`) where `1 ≤ prftpsDegree twoCycleDigraph 0` (`5 ≤ stopThreshold`), yet the trajectory is constant for all $k \ge 1$ and the $1 \times 1$ Hankel matrix is singular (`¬ IsUnit`).
- **Sharp repair (`Papers/arxiv_2305_15202/PrFTPS.lean`)**:
  - `Papers.arxiv_2305_15202.eq_prftpsPairReducedPoly_of_hankel_ker` and `Papers.arxiv_2305_15202.eq_prftpsPairReducedPoly_of_denom_hankel_ker` recover `prftpsPairReducedPoly G j` under invertibility of the $D_j \times D_j$ Hankel matrix; `Papers.arxiv_2305_15202.volume_setOf_not_isUnit_prftpsHankel_eq_zero` proves the singular locus has Lebesgue measure zero on $\mathbb{R}^V \times \mathbb{R}^V$; and `Papers.arxiv_2305_15202.prftps_exact_average` / `Papers.arxiv_2305_15202.prftps_exact_average_euclidean` (`Theorem 1(1)`) state exact consensus under `IsUnit (prftpsHankel ... j (prftpsDegree G j))`.

### 3. Omitted Target-Exclusion, Non-Vanishing Initial `α`-Substate, and Directed Edge-Orientation Hypotheses (`Theorem 2`, `pr_arxiv.tex:475–480, 591–631`, `arXiv:2305.15202v2`)

- **Literal statement in source**: `Theorem 2(1)` (`pr_arxiv.tex:478`) requires only $N_j^+ \cup N_j^- \not\subseteq \mathcal{N}$ (omitting $j \notin \mathcal{N}$ and non-vanishing initial $\alpha$-substates required by the divisions in `Appendix B`, Eqs. `(13)`–`(14)`, `pr_arxiv.tex:608–621`); `Theorem 2(2)` (`pr_arxiv.tex:480`) requires only $\exists m \in N_j^+ \cup N_j^-$ with $\varepsilon_{mj} \notin \mathcal{E}_{\mathcal{R}}$ or $\varepsilon_{jm} \notin \mathcal{E}_{\mathcal{R}}$ without aligning the directed edge with $m \in N_j^-$ / $m \in N_j^+$, excluding self-loop eavesdropping, or requiring a nonzero sender initial $\alpha$-substate.
- **Discrepancy**: (i) If $j \in \mathcal{N}$, the curious set observes $x_{j,1}^\alpha(0)$ and $x_{j,1}^\beta(0)$ directly; (ii) if the sender's initial $\alpha$-substate is $0$, perturbing step-$0$ weights cannot shift $x_j(0)$ without altering observations; (iii) if $m \in N_j^+$ and all directed edges of $G$ are eavesdropped, the non-edge pair $(j, m) \notin \mathcal{E}_{\mathcal{R}}$ trivially satisfies the unoriented disjunction while leaving uncertainty diameter $0$.
- **Counterexamples (`Papers/arxiv_2305_15202/Errata.lean`)**:
  - `Papers.arxiv_2305_15202.erratum_theorem2_zero_alpha_init` and `Papers.arxiv_2305_15202.erratum_theorem2_target_in_curious`: prove `Metric.ediam (honestCuriousUncertainty ...) = 0` on the strongly connected loopless $3$-node digraph `threeNodeDigraph`.
  - `Papers.arxiv_2305_15202.erratum_theorem2_eavesdropper_orientation` and `Papers.arxiv_2305_15202.erratum_theorem2_eavesdropper_zero_alpha_init`: prove `Metric.ediam (eavesdropperUncertainty ...) = 0` on `cycleThreeDigraph` and `threeNodeDigraph`.
- **Sharp repair (`Papers/arxiv_2305_15202/Privacy.lean`)**:
  - `Papers.arxiv_2305_15202.honestCurious_privacy` and `Papers.arxiv_2305_15202.honestCurious_privacy_of_loopless` (`Theorem 2(1)`) require $j \notin \mathcal{N}$ and $(\exists m \in N_j^- \setminus \mathcal{N},\, x_{m,1}^\alpha(0) \ne 0) \lor (\exists m \in N_j^+ \setminus \mathcal{N},\, x_{j,1}^\alpha(0) \ne 0)$.
  - `Papers.arxiv_2305_15202.eavesdropper_privacy`, `Papers.arxiv_2305_15202.eavesdropper_privacy_of_no_selfLoops`, and `Papers.arxiv_2305_15202.eavesdropper_privacy_of_subset_arcSet` (`Theorem 2(2)`) align the unmonitored directed arc with $m \in N_j^-$ / $m \in N_j^+$, exclude self-loop eavesdropping, and require the sender's initial $\alpha$-substate to be nonzero.

### 4. Explicit Irreducibility/Primitivity of $\bar{A}$ and Looplessness of $G$ (`Lemma 1`, `Lemma 2`, & `Theorem 1(2)`)

- **Implicit standing assumptions made explicit**: In the preprint, `Assumption 1` states only that the communication digraph $\mathcal{G}$ is strongly connected, while `Section II.A` treats $\mathcal{G}$ as loopless (separating self-weights $i \in \{i\}$ from $N_i^-, N_i^+$) and `Lemma 1`, `Lemma 2`, and `Theorem 1(2)` implicitly assume that the row-stochastic mixing matrix $\bar{A}$ is irreducible (for Perron–Frobenius uniqueness) and primitive (for spectral radius $\rho(\bar{A} - n^{-1}\mathbf{1}_n u^\top) < 1$, which fails for periodic irreducible matrices).
- **Formalization**: `Papers.arxiv_2305_15202.existsUnique_left_perron_eigenvector` takes `Abar.IsIrreducible` explicitly, `Papers.arxiv_2305_15202.exists_similarity_contraction_norm` and `Papers.arxiv_2305_15202.prftpsGd_linear_convergence` (along with the coupled variants) take `Abar.IsPrimitive` explicitly, and the graph-based push-sum/PrFTPS theorems take `G.IsLoopless` explicitly. The bridge lemma `Papers.arxiv_2305_15202.IsDigraphRowStochastic.isPrimitive` proves `Abar.IsPrimitive` directly from strong connectivity of `G` together with positive diagonal and arc weights on `Abar`.
