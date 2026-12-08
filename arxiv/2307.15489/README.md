# Uncertainty Quantification for Scale-Space Blob Detection

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of *Uncertainty Quantification for Scale-Space Blob Detection* (`arXiv:2307.15489v1`).

## Formalization Notes

All notes below pertain strictly to the compiled text of `ParKirSch23_preprint.tex` (`arXiv:2307.15489v1`, 2023-07-28 preprint). Each mathematical statement discrepancy is paired with a compiling Lean 4 counterexample satisfying the paper's standing and local assumptions, alongside the amended theorem proved in Lean 4.

### Note

#### 1. Prototypical Gaussian blob: scale-normalized Laplacian denominator

- **Source location**: Example 1, `ParKirSch23_preprint.tex:347` (`arXiv:2307.15489v1`).
- **Note**: The displayed scale-normalized Laplacian prints $2(s + t)^2$ in the denominator:
  $$\normlap u(\x, t) = t \frac{\norm{\x - \bm m}^2 - 2(s + t)}{2(s + t)^2} u(\x, t).$$
  Because $u(\x, t) = (2\pi(s+t))^{-1} \exp(-\norm{\x-\bm m}^2 / (2(s+t)))$ satisfies $\nabla_{\x} u(\x, t) = -\frac{\x - \bm m}{s + t} u(\x, t)$, computing $\Delta_{\x} u$ yields $(s + t)^2$ rather than $2(s + t)^2$ in the denominator.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2307_15489.erratum_prototypicalBlob_normLaplacian_ne` ([PrototypicalBlob.lean](Papers/arxiv_2307_15489/PrototypicalBlob.lean)), proving that the printed formula differs from $\normlap u(\bm m, t)$ for all $\bm m \in \mathbb{R}^2$, $s > 0$, and $t > 0$.
- **Formalized statement**: `Papers.arxiv_2307_15489.normLaplacian_prototypicalBlob` ([PrototypicalBlob.lean](Papers/arxiv_2307_15489/PrototypicalBlob.lean)), establishing
  $$\normlap u(\x, t) = t \frac{\norm{\x - \bm m}^2 - 2(s + t)}{(s + t)^2} u(\x, t).$$

#### 2. Prototypical Gaussian blob: boundary local minimizers on $\mathbb{R}^2 \times [0, \infty)$

- **Source location**: Example 1, `ParKirSch23_preprint.tex:349`, read with Section 1.4 (`\Rplus := [0, \infty)`, line 264) and Section 2.2 (line 334) (`arXiv:2307.15489v1`).
- **Note**: The example states that $\normlap u$ has a unique local minimum at $(\bm m, s)$. Because $\Rplus = [0, \infty)$ includes $t = 0$, every boundary point $(\x, 0)$ with $\norm{\x - \bm m}^2 > 2s$ satisfies $\normlap u(\x, 0) = 0$ while $\normlap u(\y, \tau) \ge 0$ in a relative neighborhood inside $\mathbb{R}^2 \times [0, \infty)$, producing non-strict boundary local minimizers distinct from $(\bm m, s)$.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2307_15489.erratum_prototypicalBlob_boundary_isLocalMinOn` ([PrototypicalBlob.lean](Papers/arxiv_2307_15489/PrototypicalBlob.lean)), showing that every $(\x, 0) \in \mathbb{R}^2 \times [0, \infty)$ with $2s < \norm{\x - \bm m}^2$ is distinct from $(\bm m, s)$ and satisfies `IsLocalMinOn` for $\normlap u$ on $\mathbb{R}^2 \times [0, \infty)$.
- **Amended statements**: `Papers.arxiv_2307_15489.prototypicalBlob_normLaplacian_strictGlobalMin` (unique global minimizer on $\mathbb{R}^2 \times [0, \infty)$) and `Papers.arxiv_2307_15489.prototypicalBlob_normLaplacian_unique_localMin_Ioi` (unique local minimizer on the interior $\mathbb{R}^2 \times (0, \infty)$) ([PrototypicalBlob.lean](Papers/arxiv_2307_15489/PrototypicalBlob.lean)).

#### 3. Scale invariance of the continuous TV-ULoG problem: spatial domain rescaling

- **Source location**: Remark 2 after Equation (14) in Section 3.4.2, `ParKirSch23_preprint.tex:509–527` (`arXiv:2307.15489v1`).
- **Note**: The remark states the scaled variational problem over the same unrescaled domain $\dom \times \Rplus$ (and writes $\partial \dom \times \Rplus$ instead of $\partial \dom \times (0, \infty)$ for the Neumann boundary conditions). While this holds verbatim when $\dom = \mathbb{R}^2$, under the parabolic coordinate transformation $\x \mapsto \x / \sqrt{s}$ a general domain $\dom \subseteq \mathbb{R}^2$ rescales to $s^{-1/2}\dom$; keeping $\dom$ unrescaled can violate the tube constraint on $\dom \times \Rplus$.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2307_15489.erratum_scaleInvariance_unrescaledDomain` ([ContinuousScaleSpace.lean](Papers/arxiv_2307_15489/ContinuousScaleSpace.lean)), exhibiting globally ordered bounds $u^{\mathrm{low}} \le u^{\mathrm{upp}}$ and an admissible minimizer $\bar u = 0$ on $\dom = B(0, 1)$ for which $\bar u_s(\y, \tau) = \bar u(\sqrt{4}\,\y, 4\tau)$ fails the unrescaled-domain lower bound $u_s^{\mathrm{low}}(\y, \tau) \le \bar u_s(\y, \tau)$ at $\y = (3/4, 0) \in B(0, 1)$.
- **Amended statements**: `Papers.arxiv_2307_15489.tvUlogCont_scale_invariance_univ` (for $\dom = \mathbb{R}^2$), `Papers.arxiv_2307_15489.tvUlogCont_scale_invariance_domain`, and `Papers.arxiv_2307_15489.tvUlogCont_scale_invariance_domain_real` (with rescaled spatial domain $s^{-1/2}\dom$ and rescaled normal $\nu_s(\y) = \nu(\sqrt{s}\,\y)$) ([ContinuousScaleSpace.lean](Papers/arxiv_2307_15489/ContinuousScaleSpace.lean)).

#### 4. Discrete scale-normalized Laplacian: grid-spacing denominators

- **Source location**: Equation (17), `ParKirSch23_preprint.tex:568–574` (`arXiv:2307.15489v1`).
- **Note**: The central second-difference quotients print first powers $h_1$ and $h_2$ in the denominators instead of $h_1^2$ and $h_2^2$.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2307_15489.erratum_preprintLaplacianWeights_inconsistent` ([DiscreteOperators.lean](Papers/arxiv_2307_15489/DiscreteOperators.lean)), proving that on $f(\x) = \norm{\x}^2$ (where $\Delta f \equiv 4$), `discreteNormLaplacian` with `preprintLaplacianWeights` ($h_1^{-1}, h_2^{-1}$) evaluates at an interior point with $t \equiv 1$ to $2h_1 + 2h_2$ (differing from $4$ at $h_1 = h_2 = 2$ and converging to $0 \ne 4$ as $h \to 0$).
- **Formalized statement**: `Papers.arxiv_2307_15489.discreteNormLaplacian_sampleGrid_taylor_consistency` ([DiscreteOperators.lean](Papers/arxiv_2307_15489/DiscreteOperators.lean)), establishing $O(h_1^2 + h_2^2)$ consistency with `standardLaplacianWeights` ($(h_1^2)^{-1}, (h_2^2)^{-1}$).

#### 5. Nesterov-smoothed dual objective: omitted $\mu / 2$ factor and sign of projection argument

- **Source location**: Proposition 2, Equation (34), `ParKirSch23_preprint.tex:690–732` (`arXiv:2307.15489v1`).
- **Note**: Equation (34) (line 694) omits the prefactor $\frac{\mu}{2}$ from line 728 and evaluates $(I - P_{[\Ulow, \Uupp]})$ at $+\frac{1}{\mu}\ddiff^\top\v$ rather than $-\frac{1}{\mu}\ddiff^\top\v$ (cf. line 728). Additionally, line 706 prints $\min_{\v \in K}$ for $\min_{\v \in S}$, line 723 prints $\max$ for $\min$ with negated sign in the identity, and line 729 prints $\frac{1}{\mu}\norm{\ddiff^\top\v}^2$ for $\frac{1}{\mu^2}\norm{\ddiff^\top\v}^2$.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2307_15489.erratum_smoothedDual_preprint_ne` ([SmoothedDualAndFGP.lean](Papers/arxiv_2307_15489/SmoothedDualAndFGP.lean)), constructing a $1 \times 1 \times 1$ grid instance with $[u^{\mathrm{low}}, u^{\mathrm{upp}}] = [1, 2]$, $\mu = 1$, and $\v = (1, 0, 0)$ where the true Nesterov smoothing equals $-3/2$ while `preprintSmoothedDualObj` evaluates to $1$ (and $(1/2) \cdot \text{preprintSmoothedDualObj}$ evaluates to $1/2$).
- **Amended statements**: `Papers.arxiv_2307_15489.smoothedDualObj` and `Papers.arxiv_2307_15489.nesterovSmoothObj_neg_adjoint_eq_smoothedDualObj` ([SmoothedDualAndFGP.lean](Papers/arxiv_2307_15489/SmoothedDualAndFGP.lean)).

#### 6. Tikhonov regularization associated with dual smoothing: coefficient $\mu / 2$ vs $1 / (2\mu)$

- **Source location**: Remark 4, `ParKirSch23_preprint.tex:750–757` (`arXiv:2307.15489v1`).
- **Note**: The remark identifies Equation (34) as the Fenchel dual of the primal problem regularized by $\frac{1}{2\mu}\norm{\bm u}^2$. Because the Nesterov dual smoothing subtracts $\frac{\mu}{2}\norm{\w}^2$ inside the supremum over $\w \in [\Ulow, \Uupp]$, the corresponding primal conjugate is $\chi_{[\Ulow, \Uupp]}(\bm u) + \frac{\mu}{2}\norm{\bm u}^2$ rather than $\frac{1}{2\mu}\norm{\bm u}^2$ (which agree only when $\mu = 1$).
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2307_15489.erratum_regTVULoG_inv_param_ne` ([SmoothedDualAndFGP.lean](Papers/arxiv_2307_15489/SmoothedDualAndFGP.lean)), demonstrating on a $1$-site grid with $\bm A = 0$, $[u^{\mathrm{low}}, u^{\mathrm{upp}}] = [1, 2]$, and $\mu = 2$ that the negated primal infimum with $\frac{1}{2\mu}\norm{\bm u}^2$ is $-1/4$, whereas the smoothed dual infimum is $-1$.
- **Amended statements**: `Papers.arxiv_2307_15489.regTVULoGObj`, `Papers.arxiv_2307_15489.strong_duality_regTVULoG_smoothedDual`, and `Papers.arxiv_2307_15489.primal_recovery_of_isMinOn_smoothedDualObj` ([SmoothedDualAndFGP.lean](Papers/arxiv_2307_15489/SmoothedDualAndFGP.lean)).

#### 7. Huber loss sign in primal Nesterov smoothing

- **Source location**: Proposition 3, Equation (38), `ParKirSch23_preprint.tex:772–778,813` (`arXiv:2307.15489v1`).
- **Note**: Equation (38) prints $h_\mu(\bm v) := \norm{\bm v} + \frac{\mu}{2}$ for $\norm{\bm v} \ge \mu$ instead of $\norm{\bm v} - \frac{\mu}{2}$. The $+\frac{\mu}{2}$ sign causes a jump discontinuity of size $\mu$ along $\norm{\bm v} = \mu$ and disagrees with the variational characterization Equation (43).
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2307_15489.erratum_preprintHuber_ne_max` and `Papers.arxiv_2307_15489.erratum_preprintHuber_not_continuousAt` ([PrimalSmoothing.lean](Papers/arxiv_2307_15489/PrimalSmoothing.lean)), proving for all $\mu > 0$ and $\bm v \in \mathbb{R}^3$ with $\norm{\bm v} \ge \mu$ that `preprintHuber` fails Equation (43), and at $\norm{\bm v} = \mu$ is not continuous.
- **Amended statements**: `Papers.arxiv_2307_15489.huberNorm` and `Papers.arxiv_2307_15489.isGreatest_huberNorm` ([PrimalSmoothing.lean](Papers/arxiv_2307_15489/PrimalSmoothing.lean)).

#### 8. Credible-tube MCMC bisection pseudocode: variable aliasing and credibility invariant

- **Source location**: Algorithm 2 in Appendix A, `ParKirSch23_preprint.tex:1200–1229` (`arXiv:2307.15489v1`).
- **Note**: The pseudocode reuses the same variable $K$ for both the tube span index in $[\bm u^{\mathrm{low}, K}, \bm u^{\mathrm{upp}, K}]$ and the sample count $\lvert \{s \in [S] : \bm u^{(i_s)} \in T\} \rvert$, updates midpoints via $\frac{1}{2}(K_{\min} + K)$ and $\frac{1}{2}(K + K_{\max})$ without integer rounding, and returns the final iterate $T$ after $M$ loop steps even when $K < S_\alpha$.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2307_15489.erratum_alg_credibleTubes_fails_credibility` ([BayesianTubes.lean](Papers/arxiv_2307_15489/BayesianTubes.lean)), showing on $S = 4$, $\alpha = 1/4$ ($S_\alpha = 3$), and ordered samples $(0, 1, 3, 2)$ that `preprintAlgCredibleTubesLoop` (even with integer floor division) yields tube index $2$ with empirical probability $1/2 < 3/4$ after step 1, while `mcmcBisectionSearch` maintains the upper-bound credibility invariant and achieves empirical probability $\ge 3/4$.
- **Amended statements**: `Papers.arxiv_2307_15489.mcmcBisectionSearch`, `Papers.arxiv_2307_15489.one_sub_le_empiricalProb_mcmcBisectionSearch`, and `Papers.arxiv_2307_15489.mcmcCredibleTubeFromSamples_spec` ([BayesianTubes.lean](Papers/arxiv_2307_15489/BayesianTubes.lean)).

### Minor Typographical & Notation Notes

- **Equation (18) (`ParKirSch23_preprint.tex:579`)**: $u_{i, 0, k} := u_{j, 2, k}$ and $u_{i, N_2+1, k} := u_{j, N_2-1, k}$ print $j$ in the first index in place of $i$; formalized with first index $i$ in `Papers.arxiv_2307_15489.mirrorLeft`, `Papers.arxiv_2307_15489.mirrorRight`, and `Papers.arxiv_2307_15489.discreteNormLaplacian` ([DiscreteOperators.lean](Papers/arxiv_2307_15489/DiscreteOperators.lean)).
- **Algorithm 1 (`ParKirSch23_preprint.tex:745`)**: Line 6 prints `\frac{t_k - 1}{t_k+1}` (rendering $t_k + 1$ in the denominator) rather than $t_{k+1}$; formalized with $t_{k+1}$ via `TauCeti.nesterovWeight` in `Papers.arxiv_2307_15489.fgpY_succ` and `Papers.arxiv_2307_15489.fgpDualY_succ` ([SmoothedDualAndFGP.lean](Papers/arxiv_2307_15489/SmoothedDualAndFGP.lean)).
- **Equation (42) (`ParKirSch23_preprint.tex:808`)**: Prints $\inner{\bm w}{\bm u}$ instead of $\inner{\bm w}{\bm A \bm u}$; formalized with $\bm A \bm u$ in `Papers.arxiv_2307_15489.isGreatest_smoothedPrimalObj` ([PrimalSmoothing.lean](Papers/arxiv_2307_15489/PrimalSmoothing.lean)).
- **Proposition 4 (`ParKirSch23_preprint.tex:869,871,887`)**: In Equation (48), $\bm B_{2N+\ell}$ prints $[\tilde{\bm A}_\ell \quad \bm 0_{3 \times n}]$ (whereas $n = 2N$ and Equation (50) uses $\bm 0_{3 \times N}$), and $\bm d_{2N + i} = \bm e_{N + \ell}$ prints $i$ in place of $\ell$; in Equation (49), the objective sums $q_i$ instead of $q_\ell$; formalized consistently in `Papers.arxiv_2307_15489.tvUlogSOCP` and `Papers.arxiv_2307_15489.isTVULoGMinimizer_of_isSOCPMinimizer_tvUlogSOCP` ([SOCPReformulation.lean](Papers/arxiv_2307_15489/SOCPReformulation.lean)).
- **Section 4.3 (`ParKirSch23_preprint.tex:914`)**: Prints $\mathcal M_s \in [N_1] \times [N_2] \times [K]$ instead of $\subset$; formalized as a subset `Set (DiscreteGrid N₁ N₂ K)` in `Papers.arxiv_2307_15489.extractedBlobRegion` ([DiscreteOperators.lean](Papers/arxiv_2307_15489/DiscreteOperators.lean)).
- **Section 4.4 (`ParKirSch23_preprint.tex:938`)**: Prints $B_r(i, j) \subset [N_1] \times [N_2] \times [K]$ instead of $\subset [N_1] \times [N_2]$; formalized in `Papers.arxiv_2307_15489.discreteBall` and `Papers.arxiv_2307_15489.projScale` ([DiscreteOperators.lean](Papers/arxiv_2307_15489/DiscreteOperators.lean)).
- **Section 5.1 (`ParKirSch23_preprint.tex:1022`)**: Prints $\f^* \in \R^{N \times N}$ for the 1D signal $\f^* \in \R^N$ ($N = 200$).

## Source & Attribution

- **Title**: *Uncertainty Quantification for Scale-Space Blob Detection*
- **Authors / Creators**: Fabian Parzer, Clemens Kirisits, and Otmar Scherzer
- **Copyright**: Copyright © 2023 Fabian Parzer, Clemens Kirisits, and Otmar Scherzer (retained by the authors under the Creative Commons license; no separate copyright line is supplied in `ParKirSch23_preprint.tex`).
- **Source**: [https://arxiv.org/abs/2307.15489](https://arxiv.org/abs/2307.15489) (`arXiv:2307.15489v1`, 2023-07-28 preprint; no DOI supplied).
- **Source Paper License**: Creative Commons Attribution 4.0 International (**CC BY 4.0**), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (full legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: The original preprint and this adapted formalization are provided as-is without warranties of any kind (see Section 5 of CC BY 4.0 at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 library (`Papers/arxiv_2307_15489/` and `Papers/arxiv-2307.15489/*.lean`) together with `README.md` is an AI-generated formalization adapted from the `arXiv:2307.15489v1` preprint, translating its definitions, theorems, and proofs into Lean 4 (including repaired statements and counterexamples documented in `## Formalization Notes`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Covered material**: All mathematical formulations and theorems from Sections 1–4 and Appendix A of `ParKirSch23_preprint.tex` (`arXiv:2307.15489v1`), together with the Bayesian deconvolution model equations, exponential scale grids, and discrete ULoG optimization model of Section 5 (plus concrete verified non-vacuity witnesses and compiling counterexamples for eight statement discrepancies documented in `## Formalization Notes`).
- **Empirical experiments outside Lean**: The Python 3.10 / CUQIpy / L-BFGS-B / ECOS numerical benchmarks, timing comparisons, and simulation figures in Section 5 (Figures 2–10) are empirical computations not executed in Lean.

## Module Map

| Module | Topic |
|:--- |:--- |
| [Papers/arxiv_2307_15489/](Papers/arxiv_2307_15489/) | Umbrella module re-exporting the entire formalization |
| [ContinuousScaleSpace.lean](Papers/arxiv_2307_15489/ContinuousScaleSpace.lean) | Continuous tubes, 2D Gaussian scale-space (`K_{t/2} ⋆ f`, classical & `L²` Neumann PDE), differential invariants, extended-real/Bochner energies, and parabolic scale invariance |
| [PrototypicalBlob.lean](Papers/arxiv_2307_15489/PrototypicalBlob.lean) | Prototypical 2D Gaussian blob, normalized vs unnormalized Laplacian global/local extremality, and `ex:prototypical_blob` counterexamples |
| [BayesianTubes.lean](Papers/arxiv_2307_15489/BayesianTubes.lean) | Posterior scale-space pushforward kernel, linear-Gaussian deconvolution, posterior-density sample sorting, minimal-volume MCMC spanned tubes, and bisection credibility |
| [DiscreteOperators.lean](Papers/arxiv_2307_15489/DiscreteOperators.lean) | Exponential scale discretization, discrete tubes, mirror Neumann Laplacian, Taylor consistency, discrete TV-ULoG, and blob plateau extraction/projections |
| [FenchelDualSmoothing.lean](Papers/arxiv_2307_15489/FenchelDualSmoothing.lean) | Unit-ball and tube projections, Fenchel–Rockafellar strong duality, and generic Nesterov smoothing bounds |
| [SmoothedDualAndFGP.lean](Papers/arxiv_2307_15489/SmoothedDualAndFGP.lean) | Repaired smoothed dual and Tikhonov recovery, constrained TV denoising, and general/dual FGP `O(1/k²)` convergence |
| [PrimalSmoothing.lean](Papers/arxiv_2307_15489/PrimalSmoothing.lean) | Discrete ULoG baseline & slice decoupling, repaired Huber norm, primal Nesterov smoothing, and primal FGP convergence |
| [SOCPReformulation.lean](Papers/arxiv_2307_15489/SOCPReformulation.lean) | Standard SOCP & Lorentz cone membership, grid flattening, `tvUlogSOCP` equivalence, and end-to-end MCMC-to-SOCP blob pipeline |

## Source-to-Declaration Correspondence

Anchored to `ParKirSch23_preprint.tex` (`arXiv:2307.15489v1`):

| Source reference | Topic | Lean declaration(s) |
|:--- |:--- |:--- |
| Equations (1), (2) | Continuous and discrete box tubes | `Papers.arxiv_2307_15489.functionTube`, `Papers.arxiv_2307_15489.convex_functionTube`, `Papers.arxiv_2307_15489.discreteTube`, `Papers.arxiv_2307_15489.isCompact_discreteTube`, `Papers.arxiv_2307_15489.boxTube`, `Papers.arxiv_2307_15489.mem_discreteTube_iff_ofLp_mem_boxTube` |
| Equation (3) | Gaussian scale-space representation & Neumann PDE | `Papers.arxiv_2307_15489.scaleSpaceRep`, `Papers.arxiv_2307_15489.contDiff_scaleSpaceRep`, `Papers.arxiv_2307_15489.scaleSpaceRep_solves_half_heat`, `Papers.arxiv_2307_15489.tendsto_scaleSpaceRep_zero`, `Papers.arxiv_2307_15489.IsClassicalNeumannScaleSpace`, `Papers.arxiv_2307_15489.exists_nonconst_isClassicalNeumannScaleSpace_rect`, `Papers.arxiv_2307_15489.neumannScaleSpaceL2` |
| Equations (4), (5) | Scale-normalized spatial derivatives and Laplacian | `Papers.arxiv_2307_15489.normPartial`, `Papers.arxiv_2307_15489.normLaplacian`, `Papers.arxiv_2307_15489.normLaplacian_eq_sum_second_normPartial` |
| Example 1 | Prototypical Gaussian blob extremality | `Papers.arxiv_2307_15489.prototypicalBlob`, `Papers.arxiv_2307_15489.scaleSpaceRep_prototypicalBlob`, `Papers.arxiv_2307_15489.normLaplacian_prototypicalBlob`, `Papers.arxiv_2307_15489.prototypicalBlob_normLaplacian_strictGlobalMin`, `Papers.arxiv_2307_15489.prototypicalBlob_normLaplacian_unique_localMin_Ioi`, `Papers.arxiv_2307_15489.prototypicalBlob_unnormalized_laplacian_min`, `Papers.arxiv_2307_15489.prototypicalBlob_unnormalized_laplacian_unique_localMin` |
| Equations (6)–(9) | Bayesian pushforward posterior & credible tubes | `Papers.arxiv_2307_15489.posteriorScaleSpaceKernel`, `Papers.arxiv_2307_15489.condDistrib_comp_eq_posteriorScaleSpaceKernel`, `Papers.arxiv_2307_15489.IsCredibleTube`, `Papers.arxiv_2307_15489.isCredibleTube_condDistrib_map_iff` |
| Equation (11) | Continuous & discrete ULoG energy and time decoupling | `Papers.arxiv_2307_15489.ennulogEnergyCont`, `Papers.arxiv_2307_15489.ulogEnergyCont`, `Papers.arxiv_2307_15489.discreteUlogObj`, `Papers.arxiv_2307_15489.discreteUlogObj_discreteNormLaplacian_eq_sum_slice`, `Papers.arxiv_2307_15489.isDiscreteULoGMinimizer_discreteNormLaplacian_iff_forall_slice`, `Papers.arxiv_2307_15489.exists_discreteNormLaplacian_ulog_minimizer` |
| Figure 1 | End-to-end discrete TV-ULoG pipeline | `Papers.arxiv_2307_15489.mcmc_tvUlog_socp_pipeline` |
| Equations (12), (13), (14) | Continuous TV-ULoG variational problem | `Papers.arxiv_2307_15489.normPartialTime`, `Papers.arxiv_2307_15489.normGradST`, `Papers.arxiv_2307_15489.ennormTVCont`, `Papers.arxiv_2307_15489.normTVCont`, `Papers.arxiv_2307_15489.IsTVULoGAdmissible`, `Papers.arxiv_2307_15489.exists_nonconst_isTVULoGAdmissible_ball` |
| Section 2.2.1 & Remark 2 | Parabolic scale invariance | `Papers.arxiv_2307_15489.rescaledImage`, `Papers.arxiv_2307_15489.rescaledScaleSpace`, `Papers.arxiv_2307_15489.scaleSpaceRep_rescaledImage`, `Papers.arxiv_2307_15489.normLaplacian_rescaledScaleSpace_isLocalMinOn_iff`, `Papers.arxiv_2307_15489.tvUlogCont_scale_invariance_univ`, `Papers.arxiv_2307_15489.tvUlogCont_scale_invariance_domain`, `Papers.arxiv_2307_15489.tvUlogCont_scale_invariance_domain_real` |
| Equations (15), (55) | Exponential scale grid | `Papers.arxiv_2307_15489.expScaleGrid`, `Papers.arxiv_2307_15489.expScaleBase`, `Papers.arxiv_2307_15489.expScaleGrid_last_eq_tMax`, `Papers.arxiv_2307_15489.one_lt_expScaleBase`, `Papers.arxiv_2307_15489.strictMono_expScaleGrid` |
| Equations (17), (18) | Mirror Neumann discrete Laplacian & Taylor consistency | `Papers.arxiv_2307_15489.mirrorLeft`, `Papers.arxiv_2307_15489.mirrorRight`, `Papers.arxiv_2307_15489.standardLaplacianWeights`, `Papers.arxiv_2307_15489.discreteNormLaplacian`, `Papers.arxiv_2307_15489.discreteNormLaplacian_sampleGrid_taylor_consistency` |
| Equations (19), (27), (20), (21) | Discrete TV-ULoG optimization problem | `Papers.arxiv_2307_15489.clampSucc`, `Papers.arxiv_2307_15489.discreteScaleGrad`, `Papers.arxiv_2307_15489.tvUlogOp`, `Papers.arxiv_2307_15489.discreteNormTV`, `Papers.arxiv_2307_15489.tvUlogObj`, `Papers.arxiv_2307_15489.IsTVULoGMinimizer`, `Papers.arxiv_2307_15489.exists_isTVULoGMinimizer` |
| Equation (22) | Constrained TV denoising | `Papers.arxiv_2307_15489.discreteGrad2D`, `Papers.arxiv_2307_15489.ctvDenoisingObj`, `Papers.arxiv_2307_15489.existsUnique_isMinOn_ctvDenoising2D` |
| Proposition 1 (Equation (29)) | Fenchel–Rockafellar dual of discrete TV-ULoG | `Papers.arxiv_2307_15489.unitBallFieldSet`, `Papers.arxiv_2307_15489.phiTube`, `Papers.arxiv_2307_15489.psiNormSum`, `Papers.arxiv_2307_15489.tvUlogDualObj`, `Papers.arxiv_2307_15489.weak_duality_tvUlog`, `Papers.arxiv_2307_15489.strong_duality_tvUlog`, `Papers.arxiv_2307_15489.sInf_tvUlogObj_eq_sSup_tvUlogDualObj`, `Papers.arxiv_2307_15489.strong_duality_tvUlogOp` |
| Proposition 2 (Equation (34)) & Remark 4 | Repaired Nesterov dual smoothing and Tikhonov recovery | `Papers.arxiv_2307_15489.smoothedDualObj`, `Papers.arxiv_2307_15489.smoothedDualGrad`, `Papers.arxiv_2307_15489.nesterovSmoothObj_neg_adjoint_eq_smoothedDualObj`, `Papers.arxiv_2307_15489.hasLipschitzGrad_smoothedDualObj`, `Papers.arxiv_2307_15489.regTVULoGObj`, `Papers.arxiv_2307_15489.strong_duality_regTVULoG_smoothedDual`, `Papers.arxiv_2307_15489.primal_recovery_of_isMinOn_smoothedDualObj` |
| Algorithm 1 | Fast gradient projection `O(1/k²)` convergence | `Papers.arxiv_2307_15489.fgpX`, `Papers.arxiv_2307_15489.fgpY`, `Papers.arxiv_2307_15489.fgp_sub_le`, `Papers.arxiv_2307_15489.fgpDualX`, `Papers.arxiv_2307_15489.fgpDualY`, `Papers.arxiv_2307_15489.smoothedDualObj_fgpDualX_sub_le`, `Papers.arxiv_2307_15489.smoothedDualObj_fgpDualX_sub_le_exact`, `Papers.arxiv_2307_15489.smoothedDualObj_fgpDualX_sub_le_tvUlogOp`, `Papers.arxiv_2307_15489.smoothedPrimalObj_fgpX_sub_le` |
| Remark 5 (Equation (37)) | Uniform Nesterov approximation bounds | `Papers.arxiv_2307_15489.nesterovMaxObj`, `Papers.arxiv_2307_15489.nesterovSmoothObj`, `Papers.arxiv_2307_15489.nesterovSmoothObj_le_and_le_add`, `Papers.arxiv_2307_15489.tvUlogObj_le_smoothedPrimalObj_add` |
| Proposition 3 (Equations (38)–(43)) | Repaired Huber norm & primal Nesterov smoothing | `Papers.arxiv_2307_15489.huberNorm`, `Papers.arxiv_2307_15489.huberNorm_eq_huberLoss_norm`, `Papers.arxiv_2307_15489.huberNorm_real_eq_huberLoss`, `Papers.arxiv_2307_15489.isGreatest_huberNorm`, `Papers.arxiv_2307_15489.preprintHuber`, `Papers.arxiv_2307_15489.smoothedPrimalObj`, `Papers.arxiv_2307_15489.isGreatest_smoothedPrimalObj`, `Papers.arxiv_2307_15489.hasLipschitzGrad_smoothedPrimalObj`, `Papers.arxiv_2307_15489.tvUlogObj_le_min_add_of_isSmoothedPrimalMin` |
| Proposition 4 (Equations (44)–(50)) | Grid flattening and SOCP equivalence | `Papers.arxiv_2307_15489.StandardSOCP`, `Papers.arxiv_2307_15489.isSOCPFeasible_iff_mem_secondOrderCone`, `Papers.arxiv_2307_15489.gridFlattenIndex`, `Papers.arxiv_2307_15489.gridFlattenEquiv`, `Papers.arxiv_2307_15489.flatOpRow`, `Papers.arxiv_2307_15489.tvUlogSOCP`, `Papers.arxiv_2307_15489.isSOCPMinimizer_tvUlogSOCP_of_isTVULoGMinimizer`, `Papers.arxiv_2307_15489.isTVULoGMinimizer_of_isSOCPMinimizer_tvUlogSOCP`, `Papers.arxiv_2307_15489.exists_isSOCPMinimizer_tvUlogSOCP` |
| Sections 4.3, 4.4 (Equations (51), (52)) | Connected-component extraction, plateau recovery & 2D projections | `Papers.arxiv_2307_15489.gridGraph`, `Papers.arxiv_2307_15489.IsDiscreteLocalMin`, `Papers.arxiv_2307_15489.isDiscreteLocalMin_of_plateau`, `Papers.arxiv_2307_15489.thresholdSublevel`, `Papers.arxiv_2307_15489.extractedBlobRegion`, `Papers.arxiv_2307_15489.extractedBlobRegion_eq_plateau`, `Papers.arxiv_2307_15489.projCenter`, `Papers.arxiv_2307_15489.discreteBall`, `Papers.arxiv_2307_15489.projScale`, `Papers.arxiv_2307_15489.projCenter_subset_projScale` |
| Section 5.1 (Equations (53), (54)) | Bayesian linear-Gaussian deconvolution | `Papers.arxiv_2307_15489.deconvPostPrec`, `Papers.arxiv_2307_15489.deconvPostCov`, `Papers.arxiv_2307_15489.deconvPostMean`, `Papers.arxiv_2307_15489.gibbsPosterior_deconvolution_eq_withDensity`, `Papers.arxiv_2307_15489.gibbsPosterior_deconvolution_eq_multivariateGaussian`, `Papers.arxiv_2307_15489.condDistrib_deconvolution_eq_multivariateGaussian`, `Papers.arxiv_2307_15489.deconv_gaussian_scaleSpace_witness` |
| Appendix A, Algorithm 2 | Empirical MCMC probabilities, sorting, spanned tubes & bisection search | `Papers.arxiv_2307_15489.empiricalProb`, `Papers.arxiv_2307_15489.posteriorSamplePerm`, `Papers.arxiv_2307_15489.antitone_posteriorSamplePerm`, `Papers.arxiv_2307_15489.mcmcSpanTube`, `Papers.arxiv_2307_15489.tubeVolume_mcmcSpanTube_le`, `Papers.arxiv_2307_15489.one_sub_le_empiricalProb_mcmcSpanTube_ceil`, `Papers.arxiv_2307_15489.mcmcBisectionSearch`, `Papers.arxiv_2307_15489.one_sub_le_empiricalProb_mcmcBisectionSearch`, `Papers.arxiv_2307_15489.mcmcCredibleTubeFromSamples`, `Papers.arxiv_2307_15489.mcmcCredibleTubeFromSamples_spec` |
