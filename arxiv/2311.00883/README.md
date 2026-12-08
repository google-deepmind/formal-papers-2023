# Domain Decomposition for Data-Driven Reduced Modeling of Large-Scale Systems (`arXiv:2311.00883v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical formulations, variational Operator Inference (OpInf)
least-squares structure, overlapping partition-of-unity reconstruction, variable-scaling
transformations, and reduced-dimension bounds of `arXiv:2311.00883v2`.

## Formalization Notes

The notes below record compiled-source mathematical statement discrepancies encountered while
formalizing Ionuț-Gabriel Farcaș, Rayomand P. Gundevia, Ramakanth Munipalli, and Karen E. Willcox,
*"Domain decomposition for data-driven reduced modeling of large-scale systems"*,
`arXiv:2311.00883v2` (`arXiv:2311.00883v2`, submitted 2023-11-01; DOI `10.2514/1.J063715`).

### 1. Reversed Strict Inequality Bounds in the Third Piecewise Branch of Eq. (9)

- **Source location**: `DD_OpInf_final.tex`, Section 3.2.3
  (`Obtaining the full-domain solution using the domain-decomposed reduced solutions`), Eq. (9) (`\label{eq:DD_recon_func}`, lines 318–327 of
  `arXiv:2311.00883v2`).
- **Printed statement**: To smoothly combine overlapping degrees of freedom across three ordered
  subdomains $\Omega_1, \Omega_2, \Omega_3 \subset \mathbb{R}$ while keeping interior values in
  $[x^{(i)}_{\mathrm{left}}, x^{(i)}_{\mathrm{right}}]$ unchanged, Eq. (9) defines
  $r^{(i)} : \Omega \to [0, 1]$ by
  $$
  r^{(i)}(x) = \begin{cases}
    1, & x^{(i)}_{\mathrm{left}} \le x \le x^{(i)}_{\mathrm{right}}, \\
    \left(x - x^{(i+1)}_{\mathrm{left}}\right)/\left(x^{(i)}_{\mathrm{right}} - x^{(i+1)}_{\mathrm{left}}\right), & x^{(i)}_{\mathrm{right}} < x < x^{(i+1)}_{\mathrm{left}}, \quad i = 1, 2, \\
    \left(x - x^{(i-1)}_{\mathrm{right}}\right)/\left(x^{(i)}_{\mathrm{left}} - x^{(i-1)}_{\mathrm{right}}\right), & x^{(i)}_{\mathrm{left}} < x < x^{(i-1)}_{\mathrm{right}}, \quad i = 2, 3, \\
    0, & \text{otherwise}.
  \end{cases}
  $$
- **Note**: In the third branch (`DD_OpInf_final.tex`, line 324), the strict
  domain inequality is printed with reversed endpoints as
  $x^{(i)}_{\mathrm{left}} < x < x^{(i-1)}_{\mathrm{right}}$ rather than
  $x^{(i-1)}_{\mathrm{right}} < x < x^{(i)}_{\mathrm{left}}$. Because the interior intervals
  $[x^{(1)}_{\mathrm{left}}, x^{(1)}_{\mathrm{right}}]$,
  $[x^{(2)}_{\mathrm{left}}, x^{(2)}_{\mathrm{right}}]$, and
  $[x^{(3)}_{\mathrm{left}}, x^{(3)}_{\mathrm{right}}]$ are ordered from left to right with
  nonempty overlap transitions $(x^{(1)}_{\mathrm{right}}, x^{(2)}_{\mathrm{left}})$ and
  $(x^{(2)}_{\mathrm{right}}, x^{(3)}_{\mathrm{left}})$ (as required by the second branch
  $x^{(i)}_{\mathrm{right}} < x < x^{(i+1)}_{\mathrm{left}}$), one has
  $x^{(i-1)}_{\mathrm{right}} < x^{(i)}_{\mathrm{left}}$ for $i = 2, 3$. Under this standing
  layout, the printed condition $x^{(i)}_{\mathrm{left}} < x < x^{(i-1)}_{\mathrm{right}}$ is
  empty, so the left transition ramp of $r^{(i)}$ ($i = 2, 3$) never activates and evaluates to
  $0$ on $(x^{(i-1)}_{\mathrm{right}}, x^{(i)}_{\mathrm{left}})$. Consequently, at the midpoint
  $x_{\mathrm{mid}} = (x^{(1)}_{\mathrm{right}} + x^{(2)}_{\mathrm{left}})/2$ of the first overlap
  region, $r^{(1)}(x_{\mathrm{mid}}) = 1/2$ while $r^{(2)}(x_{\mathrm{mid}}) = r^{(3)}(x_{\mathrm{mid}}) = 0$,
  yielding $\sum_{i=1}^3 r^{(i)}(x_{\mathrm{mid}}) = 1/2 \ne 1$, a jump discontinuity in $r^{(2)}$
  at $x^{(2)}_{\mathrm{left}}$, and a factor-of-$1/2$ discrepancy in the Hadamard full-domain
  reconstruction Eq. (10). Moreover, for any parameters satisfying
  $x^{(1)}_{\mathrm{left}} < x^{(1)}_{\mathrm{right}}$,
  $x^{(2)}_{\mathrm{left}} < x^{(2)}_{\mathrm{right}}$, and
  $x^{(1)}_{\mathrm{right}} \ne x^{(2)}_{\mathrm{left}}$, the literal printed functions $r^{(1)}$
  and $r^{(2)}$ cannot both be continuous on $\mathbb{R}$.
- **Lean counterexamples (`Papers/arxiv_2311_00883/Reconstruction.lean`)**:
  - `Papers.arxiv_2311_00883.dd3WeightLiteral`: literal transcription of the printed branches of
    Eq. (9).
  - `Papers.arxiv_2311_00883.dd3WeightLiteral_sum_midpoint_eq_half` and
    `Papers.arxiv_2311_00883.dd3WeightLiteral_sum_midpoint_ne_one`: for any ordered three-subdomain
    interior layout, the literal weights sum to $1/2 \ne 1$ at
    $(x^{(1)}_{\mathrm{right}} + x^{(2)}_{\mathrm{left}})/2$.
  - `Papers.arxiv_2311_00883.dd3WeightLiteral_not_continuousOn_one` and
    `Papers.arxiv_2311_00883.dd3WeightLiteral_not_both_continuous`: discontinuity of the second
    literal weight on $[x^{(1)}_{\mathrm{left}}, x^{(3)}_{\mathrm{right}}]$ and general
    impossibility of joint continuity on $\mathbb{R}$ when
    $x^{(1)}_{\mathrm{right}} \ne x^{(2)}_{\mathrm{left}}$.
  - `Papers.arxiv_2311_00883.reconstruct_dampedWave_literal_ne_at_one` and
    `Papers.arxiv_2311_00883.reconstruct_dampedWave_literal_ne`: on the stationary damped
    sinusoidal wave $q(x) = e^{-x}\cos x$ over $[0, 5]$ with interiors $[0, 1], [2, 3], [4, 5]$ and
    overlapping subdomains $[0, 2], [1, 4], [3, 5]$, Eq. (10) evaluated with `dd3WeightLiteral`
    does not recover the exact sampled wave at the overlap point $x = 3/2$.
- **Amended statement (`Papers/arxiv_2311_00883/Reconstruction.lean`)**:
  Reversing only the printed strict inequality on line 324 to
  $x^{(i-1)}_{\mathrm{right}} < x < x^{(i)}_{\mathrm{left}}$ while keeping the printed ramp
  expression $(x - x^{(i-1)}_{\mathrm{right}})/(x^{(i)}_{\mathrm{left}} - x^{(i-1)}_{\mathrm{right}})$
  unchanged (`Papers.arxiv_2311_00883.dd3Weight`) yields functions valued in $[0, 1]$
  (`dd3Weight_mem_Icc`) that preserve interior degrees of freedom (`dd3Weight_of_mem_interior`,
  `dd3Weight_eq_zero_of_mem_other_interior`), are continuous across
  $[x^{(1)}_{\mathrm{left}}, x^{(3)}_{\mathrm{right}}]$ (`dd3Weight_continuousOn`), form an exact
  partition of unity $\sum_{i=1}^3 r^{(i)}(x) = 1$ (`dd3Weight_sum_eq_one`), and reconstruct the
  sampled damped sinusoidal wave identically (`reconstruct_dampedWave_eq`).

### 2. Unrestricted Single-Domain Reduced Dimension Bound (`r = 24` vs. `r = 25`) in Section 4.3

- **Source location**: `DD_OpInf_final.tex`, Section 4.3
  (`Results using domain-decomposed Operator Inference`,
  lines 450–453 of `arXiv:2311.00883v2`, referencing lines 163–166 and Eqs. (4) and (8)).
- **Printed statement**: Using $n_t = 375$ training snapshots, lines 450–453 state:
  - *"The maximum reduced dimension for a quadratic SD OpInf ROM is $r=24$. This value also
    represents the maximum reduced dimension for each sector in DD$-4$ OpInf with linear coupling
    terms (7). These reduced dimensions respectively set the maximum number of operator coefficients
    that can be inferred via the OpInf regression problems (4) and (8)."*
- **Note**: For DD-$4$ OpInf with linear coupling to two neighboring sectors, the
  per-row unknown count is $3r + r(r + 1)/2$, which equals $372 \le 374 < 375$ at $r = 24$ and
  $400 > 375 > 374$ at $r = 25$, so $r = 24$ is indeed the exact maximum for DD-$4$ OpInf (and the
  exact maximum common reduced dimension for SD and DD-$4$ together). However, for unrestricted
  quadratic SD OpInf, the non-redundant symmetric per-row unknown count is $r + r(r + 1)/2$:
  - at $r = 24$: $24 + 24 \cdot 25 / 2 = 324 \le 374 < 375$;
  - at $r = 25$: $25 + 25 \cdot 26 / 2 = 350 \le 374 < 375$;
  - at $r = 26$: $26 + 26 \cdot 27 / 2 = 377 > 375 > 374$.
  Hence unrestricted quadratic SD OpInf is not underdetermined at $r = 25$, and its true maximum
  over all $r \in \mathbb{N}$ is $r = 25$, whereas $r = 24$ is the exact maximum for SD OpInf when
  restricted to even reduced dimensions (`Even r`) or to reduced dimensions admissible for both SD
  and DD-$4$ OpInf jointly.
- **Lean counterexamples and repairs (`Papers/arxiv_2311_00883/RdreScaling.lean`)**:
  - `Papers.arxiv_2311_00883.sdRowCoeffCount_25`,
    `Papers.arxiv_2311_00883.sdRowCoeffCount_26`: $350 \le 374 < 377$.
  - `Papers.arxiv_2311_00883.isGreatest_sdRowCoeffCount_374`,
    `Papers.arxiv_2311_00883.isGreatest_sdRowCoeffCount_375`: unrestricted quadratic SD OpInf
    achieves exact maximum $r = 25$ (for both $374$ discrete transitions and $375$ snapshots).
  - `Papers.arxiv_2311_00883.not_isGreatest_sdRowCoeffCount_374_24`,
    `Papers.arxiv_2311_00883.not_isGreatest_sdRowCoeffCount_375_24`: formal refutation of $r = 24$
    as the unrestricted SD OpInf maximum.
  - `Papers.arxiv_2311_00883.exists_injective_sdSymDesignMatrix_iff`,
    `Papers.arxiv_2311_00883.exists_injective_sdSymDesignMatrix_r25_374`,
    `Papers.arxiv_2311_00883.exists_injective_sdSymDesignMatrix_shiftLeft_r25_375`, and
    `Papers.arxiv_2311_00883.exists_fom_injective_sdSymDesignMatrix_r25_375`: reduced and
    projected full-order snapshot matrices (`Q ∈ ℝ^{n × 375}` for `25 ≤ n`, orthonormal
    `V_r ∈ ℝ^{n × 25}`) whose actual `374 × 350` symmetric SD OpInf design matrix
    `sdSymDesignMatrix (shiftLeftSnapshots (projectSnapshots V_r Q))` has full column rank at
    `r = 25`.
  - `Papers.arxiv_2311_00883.isGreatest_ddRingRowCoeffCount_374`,
    `Papers.arxiv_2311_00883.isGreatest_even_sdRowCoeffCount_374`, and
    `Papers.arxiv_2311_00883.isGreatest_joint_sd_dd4_rowCoeffCount_374`: exact $r = 24$ maxima for
    DD-$4$ OpInf, even-dimension SD OpInf, and joint SD/DD-$4$ OpInf.

## Source & Attribution

- **Title**: *Domain decomposition for data-driven reduced modeling of large-scale systems*
- **Author(s)**: Ionuț-Gabriel Farcaș, Rayomand P. Gundevia, Ramakanth Munipalli, Karen E. Willcox
- **Copyright**: Copyright © 2023 Ionuț-Gabriel Farcaș, Rayomand P. Gundevia, Ramakanth Munipalli, Karen E. Willcox (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.00883 (`arXiv:2311.00883v2`, `arXiv:2311.00883v2`, submitted 2023-11-01); DOI: https://doi.org/10.2514/1.J063715; Published (`math.NA`, AIAA Journal, DOI `10.2514/1.J063715`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `Papers/arxiv_2311_00883/` and `Papers/arxiv_2311_00883/` are verified in
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero
imported external megatheorems, and zero conditional open-conjecture hypotheses.

Because `arXiv:2311.00883v2` is a numerical analysis and scientific machine learning methodology
paper combining analytical reduced-order modeling formulations with supercomputer computational
fluid dynamics benchmarks, this formalization covers the analytical, algebraic, variational, and
geometric content across Sections 2–4:

- Continuous-time high-fidelity nonlinear ODE formulations, snapshot matrices, thin SVD existence,
  Proper Orthogonal Decomposition (POD) projection, Frobenius energy identities, and
  Mirsky–Eckart–Young rank-$r$ optimality (Section 2).
- Continuous- and discrete-time quadratic ROMs, Kronecker product symmetry redundancy for $r \ge 2$,
  non-redundant $r(r+1)/2$ symmetric quadratic operators with exact uniqueness, row-wise additive
  decoupling of Tikhonov-regularized Operator Inference into $r$ independent linear least-squares
  problems, and unique normal-equation minimizers for $\lambda_\ell, \lambda_q > 0$ (Section 2.2).
- Overlapping subdomain coverings, rectangular chain and $k$-sector periodic annular adjacency
  topologies, the strict overlapping degree-of-freedom inequality $\sum_{i=1}^k n_i > n$,
  equivalence between full-domain and coupled subdomain ODE systems, coupled DD-$k$ quadratic
  ROMs (both linear interface coupling and symmetric neighbor-quadratic coupling
  `ddSymQuadCplRomField`), decoupled $k$-subdomain and row-wise Tikhonov Operator Inference with
  unique minimizers, exponential $m^{2k}$ versus $m^2$ hyperparameter grid scaling, and an
  overlapping $k = 3, n = 6$ intended-domain witness (Sections 3.1–3.2.2).
- Subdomain initial-condition projection, reduced-state lifting, zero-padded global extension,
  Hadamard-weighted full-domain assembly, repaired three-subdomain continuous ramp partitions of
  unity (together with a counterexample for the reversed third-branch inequality printed in
  Eq. (9)), and general $k$-subdomain chain and $2\pi$-periodic $k$-sector annular partitions of
  unity on `AddCircle (2 * Real.pi)` (Section 3.2.3).
- Multi-variable RDRE state indexing ($n = 18 \times 4{,}204{,}200 = 75{,}675{,}600$), variable-wise
  temporal-mean centering and $[-1, 1]$-bounded maximum-absolute / standard-deviation scaling with
  exact affine unscaling, dyadic wave-aligned sector counts $k = 2^\eta N$, sharp $4\pi / M$
  injector-pair angular lattice coverage, DD-$4$ per-row operator coefficient counts ($r = 24$
  maximum), unrestricted SD OpInf maximum ($r = 25$) versus even and joint SD/DD-$4$ maxima
  ($r = 24$), Remark 5 quadratic-coupling and doubled-size bounds ($r = 16$ and $r = 14$), POD
  retained energy ratio identities, and squared relative $L_2$ and 4-bin pointwise relative error
  conservation (Section 4).

The empirical three-dimensional reactive viscous Navier–Stokes / FFCMy-12 large-eddy simulation
runs in AHFM (`75,675,600 × 501` snapshot dataset) and floating-point accuracy/timing measurements
reported in Section 4 are numerical experiments rather than analytical theorems and are not
formalized as PDE or floating-point computations.

## Section-to-Module Mapping

| Source section (`DD_OpInf_final.tex`) | Lean module | Key formalized results |
|:--- |:--- |:--- |
| Section 2 (`\label{sec:background}`, Eqs. (1)–(4)) | `Papers/arxiv_2311_00883/SingleDomain.lean` | `IsFomTrajectory`, `snapshotCols`, `IsThinSVD`, `exists_isThinSVD`, `podBasis`, `projectSnapshots`, `SymPair`, `card_symPair`, `mulVec_symQuadVec_eq_forall_iff`, `sdSymOpInfObjective_eq_sum_rows`, `existsUnique_minimizer_sdSymOpInfObjective`, `sdRowCoeffCount` |
| Sections 3.1 & 3.2.1–3.2.2 (`\label{sec:novelty}`, Eqs. (5)–(8), Fig. 1) | `Papers/arxiv_2311_00883/DomainDecomp.lean` | `rectChainAdj`, `annular3Adj`, `periodicRingAdj`, `lt_sum_card_iff_exists_inter_nonempty`, `isFomTrajectory_iff_isDdFomTrajectory`, `ddSymQuadRomField_eq_forall_iff`, `ddSymQuadCplRomField`, `minimizer_ddTotalSymObjective_iff_forall_subdomain`, `ddSubdomainSymObjective_eq_sum_rows`, `existsUnique_minimizer_ddSubdomainSymObjective`, `card_hyperparamGrid`, `dd3Benchmark_summary` |
| Section 3.2.3 (`\label{subsubsec:DD_recon}`, Eqs. (9)–(10), Fig. 2) | `Papers/arxiv_2311_00883/Reconstruction.lean` | `projectSubdomainInit`, `liftSubdomainSol`, `reconstructFullDomain`, `reconstructFullDomain_eq_of_partitionOfUnity`, `dd3WeightLiteral`, `reconstruct_dampedWave_literal_ne`, `dd3Weight`, `dd3Weight_continuousOn`, `dd3Weight_sum_eq_one`, `ddChainWeight_sum_eq_one`, `ddPeriodicWeightCircle_sum_eq_one` |
| Section 4 (`\label{sec:results}`, Eq. (11), Fig. 4) | `Papers/arxiv_2311_00883/RdreScaling.lean` | `scaleByMaxAbs_mem_Icc`, `unscaleSnapshots_scaleByMaxAbs`, `mean_sq_scaleByStdDev_eq_one`, `exists_two_injectorPairAngles_mem_overlap`, `isGreatest_ddRingRowCoeffCount_374`, `isGreatest_sdRowCoeffCount_374`, `not_isGreatest_sdRowCoeffCount_374_24`, `isGreatest_even_sdRowCoeffCount_374`, `isGreatest_joint_sd_dd4_rowCoeffCount_374`, `two_mul_ddRingRowCoeffCount_le_three_mul_sdRowCoeffCount`, `IsThinSVD.frobenius_podEnergyRatio_eq`, `sum_card_errBins`, `errBins_small_gain_eq_large_drop` |
| Paper umbrella | `Papers/arxiv_2311_00883/` | Public re-export of all four modules |

## Notation & Formalization Notes

- **Singular value ordering (Section 2.2, line 129)**: The prose describes the diagonal entries of
  $\mathbf{\Sigma}$ as ordered in "non-decreasing order
  $\sigma_1 \ge \sigma_2 \ge \dots \ge \sigma_{n_t}$"; `IsThinSVD` follows the displayed
  nonincreasing inequalities (`Antitone σ`).
- **Subdomain quadratic regularization subscript (Section 3.2.2, Eq. (8), line 270)**: The
  quadratic Tikhonov term is printed with an unbound subscript $j$ as
  $\lambda_q^{(i)} \lVert \hat{\mathbf{H}}_{i,j}\rVert_F^2$, where the interior quadratic operator
  $\hat{\mathbf{H}}_{i,i} \in \mathbb{R}^{r_i \times r_i^2}$ introduced on line 268 is intended;
  `ddSubdomainObjective` and `ddSubdomainSymObjective` penalize $\hat{\mathbf{H}}_{i,i}$.
- **RDRE state-variable list (Section 4.2, Eq. (11), line 375)**: The displayed 18-component vector
  lists the symbol $w_{\mathrm{CH_4}}$ twice among the 12 chemical species mass fractions; the
  formalization parameterizes state indexing by `rdreStateVars = 18` (`Fin 18`).
- **Quadratic coupling in DD-$4$ OpInf (Section 4.3, Remark 5, lines 455–456)**: Remark 5 notes
  that adding quadratic coupling terms would double the DD-$4$ OpInf size and lower the maximum
  reduced dimension to $r = 16$. `RdreScaling.lean` formalizes both this literal doubled per-row
  count `2 * ddRingRowCoeffCount r = r * (r + 7)` (which has exact maximum $r = 16$:
  $368 \le 374 < 408$, `isGreatest_two_mul_ddRingRowCoeffCount_374`) and the exact 2-neighbor
  symmetric quadratic-coupling count `3 * sdRowCoeffCount r` from `DdQuadCplSymParamIdx` (which
  satisfies `2 * ddRingRowCoeffCount r ≤ 3 * sdRowCoeffCount r` for $r \ge 5$ and has exact maximum
  $r = 14$: $357 \le 374 < 405$, `isGreatest_three_mul_sdRowCoeffCount_374`).
