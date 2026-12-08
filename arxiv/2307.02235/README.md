# The phase transition for the three-state SOS model with one-level competing interactions on the binary tree

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Muzaffar M. Rahmatullaev and Obid Sh. Karshiboev, *The phase transition for the three-state SOS model with one-level competing interactions on the binary tree* (`arXiv:2307.02235v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Scope & Main Results

All definitions, intermediate lemmas, propositions, theorems, remarks, and conjectures from Sections 2–5 of `arXiv:2307.02235v1` are formalized without `sorry` under standard Lean axioms across seven modules re-exported by `Papers/arxiv_2307_02235/`:

- **Section 2 — Cayley Tree Geometry (`Papers/arxiv_2307_02235/CayleyTree.lean`)**:
  - Rooted $k$-ary semi-infinite Cayley tree `SemiInfiniteCayleyVertex k` (`BinaryTreeVertex` at $k = 2$), root `cayleyRoot`, depth `vertexDepth`, spheres `sphere` ($W_n$), balls `ball` ($V_n$), direct successors `directSuccessors` ($S(x)$), nearest neighbors `IsNearestNeighbor`, canonical graph `cayleyGraph` proved to be a tree (`isTree_cayleyGraph`) with exact vertex degrees (`degree_cayleyGraph_root`, `degree_cayleyGraph_cons`), and tree distance `treeDist` matching `(cayleyGraph k).dist` (`dist_cayleyGraph_eq_treeDist`).
  - Classification of second nearest-neighbors (`d(x, y) = 2`) into prolonged (`IsProlongedSecondNeighbor`) and one-level (`IsOneLevelSecondNeighbor`) pairs (`isOneLevelSecondNeighbor_iff_siblings`), together with the three-state SOS spin space `SOSState := Fin 3` ($\Phi = \{0, 1, 2\}$) and absolute spin difference `spinDiff`.
- **Sections 2–3 — SOS Hamiltonian & DLR Specification (`Papers/arxiv_2307_02235/SOSSpecification.lean`)**:
  - Internal Hamiltonian `internalHamiltonian`, conditional finite-volume Hamiltonian `conditionalHamiltonian` (Eq. (2)), full DLR conditional Hamiltonian `fullConditionalHamiltonian` (proving `fullConditionalHamiltonian_ball_eq` on every ball `ball k n`), partition functions `finiteVolumePartitionFunction` and `fullPartitionFunction` (Eq. (3)), conditional Gibbs probabilities `finiteVolumeGibbsProb` and `fullFiniteVolumeGibbsProb`, and exact bridges to `MeasureTheory.gibbsPartition` and `MeasureTheory.gibbsMeasure`.
  - Canonical Feller boundary-only DLR finite-volume Markov kernel specification `sosVolKernel` (`IsMarkovKernel`, `isBoundaryOnlyVolKernel_sosVolKernel`, `isFellerVolKernel_sosVolKernel`, `integral_sosVolKernel`).
- **Section 3 — Subtree Decomposition & Boltzmann Bridge (`Papers/arxiv_2307_02235/BoltzmannBridge.lean`)**:
  - Binary-tree subtree decomposition `leftSubtreeCfg`, `rightSubtreeCfg`, `assembleBallCfg`, and `ballCfgSuccEquiv` on `V_{n+1}`, together with the recursive weight `subtreeWeight` proved equal to the internal Boltzmann weight times boundary weights (`subtreeWeight_eq_subtreeBoltzmann`) and linked to `conditionalHamiltonian` under homogeneous exterior boundary configurations (`exp_conditionalHamiltonian_ball_const_eq_subtreeWeight`).
- **Section 3 — Recursive Equations & Remark 1 (`Papers/arxiv_2307_02235/TreeRecursion.lean`)**:
  - Partial partition functions `rootPartitionFunction` ($Z_i^{(n)}$), total ball partition function decomposition `totalBallPartitionFunction_eq_sum_rootPartitionFunction` ($Z^{(n)} = Z_0^{(n)} + Z_1^{(n)} + Z_2^{(n)}$, Eq. (4)), and explicit binary-tree recursions `rootPartitionFunction_succ`, `rootPartitionFunction_succ_zero`, `rootPartitionFunction_succ_one`, `rootPartitionFunction_succ_two` in $\theta = \exp(\beta J)$ and $\theta_1 = \exp(\beta J_1)$.
  - Nonlinear dynamical system `treeRecursionMap` ($F$, Eqs. (6)–(7) and (9)), root ratios `rootRatioU` and `rootRatioV` satisfying `rootRatio_succ_eq_treeRecursionMap`, and the $J_1 = 0$ ($\theta_1 = 1$) specialization `treeRecursionMap_thetaOne_eq_one` (Remark 1, Eq. (8)).
- **Section 3 — Boundary-Law Measures & Infinite-Volume DLR Existence (`Papers/arxiv_2307_02235/GibbsSpecification.lean`)**:
  - Boundary-law finite-volume Gibbs distributions `boundaryLawGibbsPMF`, exact finite-volume root spin-probability ratios `finiteVolumeGibbsProb_rootSpin_ratio_ball_const`, projective Kolmogorov consistency `marginal_boundaryLawGibbsPMF_succ` and `marginal_boundaryLawGibbsPMF_le`, and exact ball-level DLR compatibility `boundaryLawApproxMeasure_dlr_of_subset`.
  - Infinite-volume DLR `ProbabilityMeasure` existence `exists_boundaryLawInfiniteGibbsMeasure` (satisfying `IsVolDLRCompatible`, exact ball-cylinder marginals, and exact root spin-probability ratios `(u, v)`), root-ratio distinction `boundaryLawInfiniteGibbs_ne_of_ne`, and convergence of finite-volume root ratios to fixed points `tendsto_rootRatio_implies_fixedPt`.
- **Section 4 — Ferromagnetic Phases, Theorem 1, & Remarks 2–3 (`Papers/arxiv_2307_02235/FerromagneticPhase.lean`)**:
  - Invariance of $I = \{(u, v) \in \mathbb{R}^2 : v = 1\}$ (`invariantSet`, Eq. (10)) under `treeRecursionMap θ θ₁` and reduction to `invariantMap` ($f(u)$, Eqs. (11)–(12)), quotient-rule derivative `hasDerivAt_invariantMap`, asymptotic limit `tendsto_invariantMap_atTop` ($1/\theta^2$), uniform upper bound `bddAbove_image_invariantMap`, and fixed-point existence `exists_pos_fixedPoint_invariantMap`.
  - **Theorem 1**: `exists_three_fixedPoints_invariantMap` and `exists_three_ferromagnetic_phases`, proving that when $u^* > 0$ is a fixed point of $f$ with $f'(u^*) > 1$, the model admits three distinct fixed points on $I$ inducing three pairwise distinct infinite-volume DLR Gibbs probability measures (`exists_witness_three_ferromagnetic_phases` verifies non-vacuity at $(\theta, \theta_1) = (1/5, 1/2)$).
  - **Remarks 2 & 3 (Figure 2)**: `exists_witness_ferromagnetic_phase_transition` at $(1/5, 1/2)$, `exists_multiple_fixedPoints_with_deriv_le_one`, and the tangent-bifurcation strengthening `exists_params_multiple_fixedPoints_forall_deriv_le_one` showing parameters with multiple positive fixed points where every fixed point satisfies $f'(u) \le 1$.
- **Section 5 — Antiferromagnetic Phases, Theorem 2, Conjecture 1, & Remark 4 (`Papers/arxiv_2307_02235/AntiferromagneticPhase.lean`)**:
  - Quadratic reduction `iterate_two_invariantMap_sub_self_eq` and `isAntiferromagneticPhase_on_invariantSet_iff` (Eqs. (13)–(14)), **Theorem 2**: `no_antiferromagnetic_phase_on_invariantSet_of_B_nonneg` (with witnesses `exists_antiPolyB_nonneg` and `exists_antiPolyB_neg`).
  - **Conjecture 1**: proved unconditionally under standard Lean axioms via `thetaOne_sq_lt_one_sixth_of_antiPolyB_neg`, `antiDiscriminant_neg_of_antiPolyB_neg`, `antiferromagneticSearchSet_eq_empty`, and `no_antiferromagnetic_phase_on_invariantSet`.
  - **Remark 4**: `antiferromagneticPhase_not_mem_invariantSet`, spin-flip equivariance `treeRecursionMap_spinFlip`, explicit antiferromagnetic phase outside $I$ at $(3, 1)$ (`exists_antiferromagneticPhase_outside_invariantSet`), two distinct alternating infinite-volume DLR Gibbs probability measures outside $I$ (`exists_two_periodic_dlr_gibbs_outside_invariantSet`), and collapse of two-periodic alternating boundary-law DLR marginals on $I$ (`altBoundaryLaw_collapse_on_invariantSet_of_B_nonneg`, `altBoundaryLaw_collapse_on_invariantSet`).

## Formalization Notes

- **Minor source typographical slips corrected in formalization**:
  - In Section 3, in the unnumbered intermediate displays for $Z_1^{(n)}$ and $Z_2^{(n)}$ immediately preceding Eq. (6), the last term of $Z_1^{(n)}$ omits the exponent $2$ on $(Z_2^{(n-1)})^2$ and the fifth term of $Z_2^{(n)}$ prints $Z_1^{(n-1)} Z_1^{(n-1)}$ in place of $Z_1^{(n-1)} Z_2^{(n-1)}$. Both are already corrected in Eq. (6) of the paper; `Papers/arxiv_2307_02235/TreeRecursion.lean` proves the exact recursions.
  - In Section 5, in the displayed formula for $C(\theta; \theta_1)$ following Eq. (14), the second term is printed as $4\theta^6\theta_2$, a typographical misprint for $4\theta^6\theta_1^2$. `Papers/arxiv_2307_02235/AntiferromagneticPhase.lean` (`antiPolyC`) uses the algebraically exact term $4\theta^6\theta_1^2$ matching the rational factorization of $(f(f(u)) - u)/(f(u) - u)$.

## Source & Attribution

- **Title**: *The phase transition for the three-state SOS model with one-level competing interactions on the binary tree*
- **Author(s)**: Muzaffar M. Rahmatullaev, Obid Sh. Karshiboev
- **Copyright**: Copyright © 2023 Muzaffar M. Rahmatullaev, Obid Sh. Karshiboev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.02235 (`arXiv:2307.02235v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
