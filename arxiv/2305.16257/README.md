# Fast Online Node Labeling for Very Large Graphs (`arXiv:2305.16257v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record statement discrepancies identified between the compiled LaTeX source of
Baojian Zhou, Yifan Sun, and Reza Babanezhad, *"Fast Online Node Labeling for Very Large Graphs"*
(`arXiv:2305.16257v2`), and the verified statements formalized in Lean 4 under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`). Each substantive discrepancy is accompanied
by a formal counterexample theorem in `namespace Papers.arxiv_2305_16257` satisfying all
standing assumptions of the paper, together with the amended theorem used downstream.

### 1. Statement Discrepancies Verified with Counterexamples

1. **Convex relaxation uses $M_{\lambda,\beta}$ instead of $M_{\lambda,\beta}^{-1}$ (`main.tex:236`)**
   - *Source formula*: $\bar{\mathcal{F}}_{\lambda,\beta} = \{ F \in \mathbb{R}^{k \times n} : \sum_{i=1}^k F_{i,:}^\top M_{\lambda,\beta} F_{i,:} \le 1 \}$, claiming $\mathcal{F}_{\lambda,\beta} \subseteq \bar{\mathcal{F}}_{\lambda,\beta}$ (`main.tex:238`).
   - *Counterexample*: `Papers.arxiv_2305_16257.counterexample_paper_literal_relaxed_labeling` (`SurrogateRegret.lean`) exhibits a monochromatic labeling $F$ on $K_4$ with $\lambda = 2$ and Kernel 1 ($K^{-1} = \mathcal{L}$) such that $F \in \mathcal{F}_{\lambda,\beta}$ (quadratic smoothness $0$), yet $\sum_i F_{i,:}^\top M_{\lambda,\beta} F_{i,:} = 32 > 1$.
   - *Repair*: Replace $M_{\lambda,\beta}$ by $M_{\lambda,\beta}^{-1}$ in `IsRelaxedLabeling` (`Defs.lean`). Under this definition, `IsSmoothLabeling.isRelaxedLabeling` (`SurrogateRegret.lean`) establishes $\mathcal{F}_{\lambda,\beta} \subseteq \bar{\mathcal{F}}_{\lambda,\beta}$.

2. **Vector support vs. simplex-projection prediction support in surrogate loss (`main.tex:267`, `appendix.tex:771, 808`)**
   - *Source text*: `main.tex:267` identifies $S(\psi)$ as the vector support $\{ i : \psi_i \neq 0 \}$ of $\psi$, while the surrogate-loss analysis (`appendix.tex:808`) requires $y_t \notin S(\psi_t) \implies \mathbb{E}_{\hat{y}_t \sim q(\psi_t)}[1\{\hat{y}_t \neq y_t\}] = 1$.
   - *Counterexample*: `Papers.arxiv_2305_16257.counterexample_literal_vecSupport_surrogate` (`SurrogateRegret.lean`) shows that for $\psi = (0, -2) \in \mathbb{R}^2$, coordinate $0 \notin \operatorname{vecSupport}(\psi) = \{1\}$, whereas the simplex projection is $q(\psi) = (1, 0)$, giving expected 0–1 loss $0 \neq 1$ against $y = e_0$.
   - *Repair*: Define `predSupport ψ := { i | 0 < simplexProjVec ψ i }` (`Defs.lean`), matching $q_i > 0$ in Rakhlin–Sridharan (2017), under which `lemma_C1_surrogate_step` and `lemma_C2_pointwise_regret_bound` (`SurrogateRegret.lean`) hold.

3. **Missing $1/\alpha$ scale factor in $C_{\alpha,T}$ for Type-$\mathcal{L}$ `FIFOPush` (`main.tex:409`, `appendix.tex:497, 500`)**
   - *Source text*: Type-$\mathcal{L}$ `FIFOPush` initializes $r = e_s / \alpha$ (`main.tex:320`), so $\|r_1\|_1 = 1/\alpha$, whereas `appendix.tex:497` omits the factor $1/\alpha$ in the product bound and `main.tex:409` / `appendix.tex:500` defines $C_{\alpha,T}$ without dividing by $\alpha$.
   - *Counterexample*: `Papers.arxiv_2305_16257.counterexample_unscaled_local_convergence_unnorm` (`FIFOPushUnnorm.lean`) runs Type-$\mathcal{L}$ `FIFOPush` on unweighted $K_2$ with $\alpha = 1/4$, $\varepsilon = 9/10$, and $s = 0$, executing $T = 7$ epochs ($R_T = 7$), while the unscaled literal bound evaluates to $5 \log(25/18) < 2 < 7$.
   - *Repair*: `fifoPushUnnorm_local_convergence` (`FIFOPushUnnorm.lean`) restores the $1/\alpha$ factor inside `fifoPushUnnormConst` ($\log(C_{\alpha,T} / (\alpha \varepsilon))$).

4. **Missing $\sqrt{\kappa(M)}$ factor in Lemma B.2 (`appendix.tex:605`, `inequ:r-mat-error-bound`)**
   - *Source formula*: $\frac{1}{2} x^\top (M D^{-1/2} R D^{1/2} + D^{1/2} R^\top D^{-1/2} M) x / (x^\top M x) \le \|D^{-1/2} R D^{1/2}\|_2$. In `appendix.tex:627-630`, $w = \Lambda^{1/2} u$ and $v = \Lambda^{-1/2} u$ satisfy $w^\top v = 1$, but the Cauchy–Schwarz/singular-value factor $\|w\|_2 \|v\|_2$ can reach $\sqrt{\kappa(M)} = \sqrt{\lambda_{\max}(M)/\lambda_{\min}(M)}$ rather than $1$.
   - *Counterexample*: `Papers.arxiv_2305_16257.counterexample_literal_lemma_B2` (`MatrixSpectralBounds.lean`) takes $M = \operatorname{diag}(1, 16)$, $D = I_2$, $R = e_1 e_0^\top$ ($\|Z\|_2 = 1$), and $x = (4, 1)^\top$, yielding normalized bilinear quotient $2 > 1$.
   - *Repair*: `repaired_lemma_B2` (`MatrixSpectralBounds.lean`) proves the sharp bound $\sqrt{\kappa(M)} \|Z\|_2$ (matching `appendix.tex:1014`, which later writes $\sqrt{\lambda_{\max}(M)/\lambda_{\min}(M)}$).

5. **Omitted $\alpha$ factor for Kernel 4 in Lemma B.3 (`appendix.tex:639`, `thm:bounding-error`)**
   - *Source formula*: `appendix.tex:639` states $x^\top (\frac{M_\varepsilon + M_\varepsilon^\top}{2}) x \ge x^\top M x (1 - \|S^{-1/2} R_\varepsilon S^{1/2}\|_2)$ for Kernel 4, omitting the factor $\alpha$ derived at `appendix.tex:675` (and misprinting $D^{1/2}$ on the right-hand side for $M$).
   - *Counterexample*: `Papers.arxiv_2305_16257.counterexample_literal_lemma_B3_missing_alpha` (`SpectralApproximation.lean`) exhibits $K_2$ with $\beta = 1$, $\lambda = 2$ ($\alpha = 2$), $s = 1$, $\varepsilon = 1/3$, and $x = (1, 1)^\top$, giving $\|Z\|_2 = 1/6$ and $x^\top \operatorname{symMat}(M_\varepsilon) x = 8/3 < 10/3 = (x^\top M x)(1 - \|Z\|_2)$.
   - *Repair*: `repaired_lemma_B3_kernelInv4` (`SpectralApproximation.lean`) includes both $\alpha$ and $\sqrt{\kappa(M)}$.

6. **Insufficient condition $\|Z\|_2 \le 1$ for positive semidefiniteness of $\operatorname{symMat}(M_\varepsilon)$ (`main.tex:466`, `appendix.tex:638-639, 963`)**
   - *Source claim*: Theorem 5.3 (`main.tex:466`, `appendix.tex:963`) states that $\|\tilde{R}_\varepsilon\|_2 \le 1/\alpha$ (and $\|\tilde{R}_\varepsilon\|_2 \le 1$, $\alpha \|\tilde{R}_\varepsilon\|_2 \le 1$) suffices to maintain positive semidefiniteness of $\operatorname{symMat}(M_\varepsilon) = (M_\varepsilon + M_\varepsilon^\top)/2$.
   - *Counterexample*: `Papers.arxiv_2305_16257.counterexample_non_psd_approx_kernelInv4` (`SpectralApproximation.lean`) constructs the connected 4-vertex graph `w4Graph` ($W_4$ with uniform edge weight $30$ and weighted degrees $30, 90, 60, 60$) at $\gamma = 1/2$, $\lambda = 2$, $\beta = 1/2$, $s = 1$ ($\alpha = 1$), $\varepsilon = 1/5$, where $\|Z\|_2 = \alpha \|Z\|_2 < 1$ and $\mathcal{F}_{\lambda,\beta}$ is nonempty, yet $v^\top \operatorname{symMat}(M_\varepsilon) v < 0$ for $v = (-2, 95, -21, -21)^\top$.
   - *Repair*: `posSemidef_symMat_approx_kernelInv3`, `posSemidef_symMat_approx_kernelInv4`, and `repaired_lemma_B3_kernelInv4_one` (`SpectralApproximation.lean`) incorporate the condition-number multiplier ($\sqrt{(2-\alpha)/\alpha}$ for Kernel 3; $\alpha \sqrt{\kappa(M)} \le \sqrt{\alpha (\alpha + 2 D_{\max})}$ for Kernel 4), which `theorem_5_2_*` (`FastONL.lean`) assume.

7. **Missing factor $1/2$ in the score rule of Algorithm 3 and Lemma B.5 (`main.tex:455`, `appendix.tex:688, 982`)**
   - *Source formula*: Algorithm 3 (`main.tex:454-455`) and Lemma B.5 (`appendix.tex:688`) define $v = G^{t-1} (M_\varepsilon)_{:,t} + G^{t-1} (M_\varepsilon)_{t,:}^\top$ and $\psi_t = -v / \sqrt{Q_{t-1} + D^2 T_t}$ without dividing by $2$, whereas $Q_t$ uses $\operatorname{symMat}(M_\varepsilon) = \frac{1}{2}(M_\varepsilon + M_\varepsilon^\top)$ (`appendix.tex:690`). When $M_\varepsilon$ is symmetric, the un-halved formula doubles Algorithm 1's score (`main.tex:252`).
   - *Counterexample*: `Papers.arxiv_2305_16257.counterexample_unhalved_score_not_admissible` (`ApproxRelaxation.lean`) constructs a $2 \times 2$ positive definite $M$ where the un-halved score `approxPaperLiteralScore` violates Definition 3.1's one-step admissibility inequality ($\sqrt{2} < \frac{12}{25}\sqrt{2} + \frac{\sqrt{26}}{5}$).
   - *Repair*: `approxHalvedScore` (`ApproxRelaxation.lean`) and `fastONLScore` (`OnlineAlgorithms.lean`) divide $v$ by $2$, satisfying admissibility (`approxHalvedScore_isAdmissibleScoreRule`) and coinciding with Algorithm 1 (`approxHalvedScore_of_isSymm`) when $M_\varepsilon$ is symmetric.

### 2. Minor Exposition and Constant Notes

- **Weak vs. strict L1 contraction (`appendix.tex:319, 324, 492`)**: The per-epoch residual contraction writes `$<$`, whereas equality can occur when $\mathcal{S}_t = \mathcal{I}_t$; replacing `$<$ ` with `$\le$` preserves Theorems 4.2 and repaired 4.3 (`FIFOPushNorm.lean`, `FIFOPushUnnorm.lean`).
- **Kernel 4 & 5 notation in Table 1 (`main.tex:215-216`, `appendix.tex:88, 103, 639`)**: Table 1 writes $X_{\mathcal{L}}$ as shorthand for the right-scaled resolvent $(\alpha I + \mathcal{L} S^{-1})^{-1}$ (`appendix.tex:88` notes the abuse of notation), and `main.tex:215`, `appendix.tex:639` prints $D^{1/2}$ in place of $S^{1/2}$ for Instance 4. `KernelPresentations.lean` formalizes the exact right-scaled kernel `basicKernelUnnormScaled`.
- **Eigenvalue bound factor $2$ and Theorem 5.3 regret constants (`main.tex:283, 468`, `appendix.tex:1018, 1022`)**:
  - For $M_{\lambda,\beta} = (\frac{K_\beta^{-1}}{2\lambda} + \frac{I}{2n})^{-1}$ with $K_\beta^{-1} \succeq 0$, the sharp spectral bound is $\lambda_{\max}(M_{\lambda,\beta}) \le 2n$ (`dotProduct_regularizedKernel_mulVec_le_two_card` in `OnlineAlgorithms.lean`) rather than $n$ (`main.tex:283`).
  - Similarly, for Kernel 3 and Kernel 4 with $\lambda = n^\gamma$, $\lambda_{\max}(M_{\lambda,\beta}) \le 2n^\gamma$ and $\operatorname{tr}(M_{\lambda,\beta}) \le 2n^{1+\gamma}$ (`KernelPresentations.lean`), whereas `appendix.tex:1018, 1022` omits the factor of $2$ and writes $\sqrt{a} + \sqrt{b} \le \sqrt{a+b}$.
  - With exact arithmetic, the universal bound $2 D \sqrt{2 n^{1+\gamma}} = D \sqrt{8 n^{1+\gamma}}$ holds for all $k \ge 2$ and arbitrary subgradient norm bound $D$ (`theorem_5_2_kernelInv3_universal`, `theorem_5_2_kernelInv4_universal`), yielding $D \sqrt{(1 + k^2) n^{1+\gamma}}$ for $k \ge 3$; under Algorithm 3's parameter choice $D = \sqrt{k}$, using the sharper binary bound $\|\nabla_t\|_2 \le 1/\sqrt{2}$ (`l2VecNorm_surrogateSubgrad_le_fin_two`) establishes $\sqrt{k} \sqrt{(1 + k^2) n^{1+\gamma}}$ for **all** $k \ge 2$ (`theorem_5_2_kernelInv3_alg3`, `theorem_5_2_kernelInv4_alg3`, `theorem_5_2_kernelInv4_one_alg3` in `FastONL.lean`).
- **Corollary 5.4 numerator and $\varepsilon$ scaling (`main.tex:477, 482`)**: Equation `(main.tex:477)` omits $\operatorname{vol}(\mathcal{S}_{1:T})$ in the numerator (`cor_5_3_per_iteration_complexity` retains `fifoPushNormAvgVol`), and `main.tex:482` mentions $\varepsilon = \mathcal{O}(n^{-3/2})$ whereas for unweighted graphs any $0 < \varepsilon \le 1/(2\operatorname{vol}(V))$ (in particular $\varepsilon = 1/(2n^2)$) satisfies the Kernel 3 spectral threshold (`cor_5_3_epsilon_sufficient`) and gives $\mathcal{O}(\frac{\operatorname{vol}(\mathcal{S}_{1:T})}{\alpha \eta_{1:T}} \log n) \subseteq \mathcal{O}(\frac{\operatorname{vol}(\mathcal{S}_{1:T})}{\alpha \eta_{1:T}} \log^{3/2} n)$.
- **Minor parameter typos**: `main.tex:548` writes $\beta = \lambda / n$ for $K_3$ in prose (Table 1 and Theorem 5.1 use $\beta = n^{\gamma - 1}$), and `appendix.tex:986, 996` have minor index shifts in displayed summations.

## Source & Attribution

- **Title**: *Fast Online Node Labeling for Very Large Graphs*
- **Author(s)**: Baojian Zhou, Yifan Sun, Reza Babanezhad
- **Copyright**: Copyright © 2023 Baojian Zhou, Yifan Sun, Reza Babanezhad (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.16257 (`arXiv:2305.16257v2`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory formalizes the mathematical definitions, algorithms, lemmas, theorems, and
corollaries of Baojian Zhou, Yifan Sun, and Reza Babanezhad, *"Fast Online Node Labeling for
Very Large Graphs"* (`arXiv:2305.16257v2`, both `main.tex` and `appendix.tex`, excluding empirical
experiments, dataset descriptions, runtime tables, and empirical plots in Section 6 and Appendix D)
inside `namespace Papers.arxiv_2305_16257`.

All proofs build and pass under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`), with zero external axioms or megatheorems. All shared mathematical objects—weighted
and normalized graph Laplacians, real matrices and L2 operator norms, positive definiteness,
Euclidean simplex projection, and probability mass functions—use canonical `Mathlib` and
`PaperLib` carriers.

Several statements in the source manuscript omit scaling or conditioning hypotheses (for instance,
$M_{\lambda,\beta}$ vs. $M_{\lambda,\beta}^{-1}$ in the convex relaxation, prediction support vs.
vector support in the surrogate loss, $1/\alpha$ in Type-$\mathcal{L}$ $C_{\alpha,T}$,
$\sqrt{\kappa(M)}$ in Lemmas B.2–B.3 and Theorem 5.3, and the $1/2$ factor in Algorithm 3's score
rule). Each such discrepancy is proved false literally via a dedicated counterexample theorem
under all standing hypotheses and repaired to a sound statement proved in full; see
`## Formalization Notes` for the complete list.

## Module Map

- [Papers/arxiv_2305_16257/](Papers/arxiv_2305_16257/): Top-level umbrella exporting all 10 modules.
- [Defs.lean](Papers/arxiv_2305_16257/Defs.lean): Weighted graphs (`EdgeWeightedGraph`), unnormalized/normalized Laplacians bridged to `PaperLib`, basic and regularized graph kernels (Tables 1–2), simplex-projected randomized prediction, surrogate loss/subgradient, and admissibility (`def:admissibility`).
- [KernelPresentations.lean](Papers/arxiv_2305_16257/KernelPresentations.lean): Sherman–Morrison rank-one update, basic kernel presentations for all 6 instances in Table 1 (`thm:basic-kernel-representation`), truncated geometric series, Table 2 error-residual decompositions, and spectral/trace bounds for Kernels 3 and 4 (Lemma B.1).
- [FIFOPushNorm.lean](Papers/arxiv_2305_16257/FIFOPushNorm.lean): Type-$\bm{L}$ `FIFOPush` with epoch dummy sentinel (`algo:fifo-push`, `algo:dummy-fifo-push-1`), linear invariant Lemma A.1 (`X_L = X_ε + X_L R_ε`), ACL sublinear complexity, volume sandwich, and local linear convergence Theorem 4.2 (`thm:local-convergence`) + unweighted specialization.
- [FIFOPushUnnorm.lean](Papers/arxiv_2305_16257/FIFOPushUnnorm.lean): Type-$\mathcal{L}$ `FIFOPush` with epoch dummy sentinel (`algo:fifo-push`, `algo:dummy-fifo-push-2`), right-scaled `(α I + ℒ S⁻¹)⁻¹` linear invariants, amended Theorem 4.3 (`thm:local-convergence-2`), and `counterexample_unscaled_local_convergence_unnorm`.
- [SurrogateRegret.lean](Papers/arxiv_2305_16257/SurrogateRegret.lean): Surrogate loss convexity and norm bounds, Lemmas C.1–C.5 (online regret and trace minimization), convex relaxation inclusion (`IsSmoothLabeling.isRelaxedLabeling`), and counterexamples `counterexample_literal_vecSupport_surrogate` and `counterexample_paper_literal_relaxed_labeling`.
- [MatrixSpectralBounds.lean](Papers/arxiv_2305_16257/MatrixSpectralBounds.lean): Frobenius/L2 operator norm bounds, symmetrization `symMat`, spectral condition number `spectralCondNum`, amended Lemma B.2 (`repaired_lemma_B2`), and `counterexample_literal_lemma_B2`.
- [ApproxRelaxation.lean](Papers/arxiv_2305_16257/ApproxRelaxation.lean): Prefix subgradient matrix `histGradMatrix`, `approxRelaxation`, halved score rule `approxHalvedScore`, Lemma B.5 admissibility (`approxHalvedScore_isAdmissibleScoreRule`, `approxRelaxation_isAdmissible_of_posDef`), and `counterexample_unhalved_score_not_admissible`.
- [SpectralApproximation.lean](Papers/arxiv_2305_16257/SpectralApproximation.lean): Amended Lemma B.3 for Kernels 3 and 4 (`repaired_lemma_B3_kernelInv3`, `repaired_lemma_B3_kernelInv4`, `repaired_lemma_B3_kernelInv4_one`), PSDness sufficiency, and counterexamples `counterexample_literal_lemma_B3_missing_alpha` and `counterexample_non_psd_approx_kernelInv4` (on `w4Graph`).
- [OnlineAlgorithms.lean](Papers/arxiv_2305_16257/OnlineAlgorithms.lean): Exact iterative state machines for Algorithms 1 (`Relaxation`), 3 (`FastONL`), and Appendix C.2 (`algo:fast-onc-approx`, `fastONLPracticalState`) with equivalence under symmetry, entrywise kernel nonnegativity and trace preservation `tr(M_ε) ≤ tr(M)`, and Theorem 5.1 (`thm:regret-analysis-relaxation`) for Kernels 3, 4, and binary $k = 2$.
- [FastONL.lean](Papers/arxiv_2305_16257/FastONL.lean): Amended Theorem 5.3 (`thm:regret-fastonl`) for Kernels 3 and 4 (universal and Algorithm 3 `D = √k` realizations), Corollary 5.4 (`corollary:total-time-complexity`) unweighted residual threshold and `O(log n)` / `O(log^{3/2} n)` complexity, and a joint intended-domain witness on `K_4` (`exists_fastONL_joint_witness`).
