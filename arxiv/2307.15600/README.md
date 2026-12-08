# Generalising the Fast Reciprocal Square Root Algorithm

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mike Day, *"Generalising the Fast Reciprocal Square Root Algorithm"*, `arXiv:2307.15600v1` (2023-07-28).

## Source & Attribution

- **Title**: Generalising the Fast Reciprocal Square Root Algorithm
- **Author**: Mike Day (`mike.day@cantab.net`)
- **Copyright**: Copyright © 2023 Mike Day (retained under Creative Commons Attribution 4.0 International).
- **Source**: https://arxiv.org/abs/2307.15600 — formalized version `arXiv:2307.15600v1` (2023-07-28, `math.NA`).
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: Pursuant to Section 5 of `CC BY 4.0` (https://creativecommons.org/licenses/by/4.0/legalcode), the original preprint is licensed "as-is" and "as-available" without representations or warranties of any kind.
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2307_15600/` and `Papers/arxiv_2307_15600/*.lean`) together with `README.md` (including `README.md#formalization-notes`) are an AI-generated mathematical formalization adapted from `arXiv:2307.15600v1`, translating its definitions, algorithms, theorems, and proofs into Lean 4. No endorsement by or affiliation with the original author is implied.

## Scope

Every analytical definition, algorithm, theorem, closed-form radical identity, and appendix proof of `arXiv:2307.15600v1` in the paper's exact real-arithmetic / pseudolog model is formalized in Lean under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external megatheorems, and zero open-conjecture hypotheses:

1. **Pseudologarithmic model & magic-constant correspondence (Sections 3, 4.1, 4.2, 9.1, 9.3)**:
   Exponent $E_x = \lfloor \log_2 x \rfloor$, mantissa $m_x = 2^{-E_x} x - 1$, piecewise-linear pseudolog $L(x) = E_x + m_x$ and inverse $L^{-1}(X) = 2^{\lfloor X \rfloor} (1 + \{X\})$ (`bijective` between $(0, \infty)$ and $\mathbb{R}$, strictly monotone, continuous, piecewise affine), coarse approximation $y(x) = L^{-1}((c - a L(x)) / b)$ to $x^{-a/b}$, auxiliary goodness-of-fit variable $z(x) = x^a y(x)^b$, $b$-periodicity in $X = L(x)$, coarse bounds $2^{c - a - b} < z(x) < 2^{c + a + b}$, refined approximation $\widetilde{y}(x) = y(x) p(z(x))$ with relative error $\widetilde{e}(x) = 1 - z(x)^{1/b} p(z(x))$, and the exact IEEE 754 bit-reinterpretation formula $C = \frac{2^{k_{\mathrm{mant}}}}{b} (c + k_{\mathrm{bias}}(a + b))$ yielding `0x5F200000` ($2^{21} \cdot 761$) for single-precision FRSR at $c = -1/2$.
2. **Sharp extrema of $z(x)$ & analytic bounds (Section 4.3, Section 4.5, Appendices A–C)**:
   Differentiability of $z(X)$ on open unit grid squares with stationary locus $X - Y \in \mathbb{Z}$; reduction of local and global extrema to the finite grid-crossing sets $H \cup V \cup D$; exact residue evaluations $\zeta_{r,k}(c) = 2^{\lfloor c \rfloor - r} (1 + (r + \{c\}) / k)^k$ under $\gcd(a, b) = 1$; strict monotonicity of $\zeta_{r,k}(c)$ in $k$ (Appendix A); sharp and loose bounds on $\phi(k)$ and $t_0(k)$ via power-series inequalities and strict convexity $\phi''(k) > 0$ (Appendices B & C); irrationality of $2^{1/k}$ ($k \ge 2$) ensuring unique maximization of $\eta(r / k)$ at $\bar{r}(k) = \lfloor \phi(k) \rfloor$; and the exact closed-form range $z((0, \infty)) = [z_{\min}(c), z_{\max}(c)]$ for coprime $a, b > 0$.
3. **Weighted Chebyshev alternation, optimal $c$, & joint global optimality (Sections 4.4, 4.5, 5, Appendix D)**:
   Reusable weighted uniform polynomial approximation theory on $[a, b]$ (`PaperLib/NumericalAnalysis/Approximation/Equioscillation/{WeightedError,WeightedAlternation,RelativeMinimax}.lean`, covering weighted de la Vallée Poussin lower bounds, weighted Chebyshev equioscillation, global uniqueness, closed-form degree-$0$ relative minimax error $(f_1 - f_0)/(f_0 + f_1)$, and the universal $< 1$ relative minimax bound of Appendix D); scale-invariance reducing $[z_{\min}(c), z_{\max}(c)]$ to $[1, \rho(c)]$; forced endpoint equioscillation and exact $n + 2$ extremal-point count from the $\le n$ stationary-point bound on $q + b z q'$; strict monotonicity of the degree-$n$ minimax relative error in $\rho$; exact degree $n$ and leading-coefficient sign $(-1)^n$ of the degree-$n$ relative-error minimax polynomial; minimization of $\rho(c)$ at $c = s + t^*(a, b)$ via the piecewise-linear sign factor $\sigma(t)$ in both regimes $\alpha = 1$ (clamping $t_1(\gamma)$ to $[(\bar{r} - 1)/\beta, \bar{r}/\beta]$) and $\alpha \ge 2$ ($t^* = t_0(\alpha)$); and joint global optimality and uniqueness of `determineFRGRConstants` (Algorithm 3) over all $(c', p') \in \mathbb{R} \times \mathcal{P}_n$.
4. **Signed monic polynomials, closed-form linear minimax, & concrete specializations (Sections 6, 7, 10)**:
   Horner evaluation recurrence for signed monic polynomials $(-z)^n + q(z)$, verification that the leading-coefficient sign $(-1)^n$ matches the general degree-$n$ minimax polynomial (`determineFRGRConstants_poly_degree_and_sign`), and reduction to a unique degree-$(n - 1)$ weighted minimax problem; closed-form linear minimax formulas $(T, U, V, c_0, c_1, \epsilon, z_{\mathrm{mid}})$ proved globally optimal via three-point equioscillation; and exact specializations to FRSR ($a = 1, b = 2, s = -1$: $c = -1/2$, $[3/4, 27/32]$, and Walczyk et al.'s radical formulas), reciprocal ($a = b = 1, s = -1$: $c = \sqrt{2} - 2$, $[\sqrt{2}/2, (3 + 2\sqrt{2})/8]$, and rationalized $\sqrt{2}$ formulas), reciprocal cube root ($a = 1, b = 3$: $\bar{r}(4) = 2$, $t_1(4) < 1/3$, $t^*(1, 3) = 1/3$, and $\rho(1/3) < \rho(t_1(4))$), and $x^{-2/3}$ ($a = 2, b = 3$: $t^*(2, 3) = \sqrt{2} - 1$).
5. **Multiple iterations, $(m - 1)$-multiply accelerations, & refactored implementations (Sections 8.1, 8.2, 9.2, 9.3, 10.5)**:
   Multi-iteration FRGR recurrence $y_m = y_0 \prod_{i=0}^{m-1} p_i(z_i)$, range propagation $z_{i+1} \in [(1 - \epsilon_i)^b, (1 + \epsilon_i)^b]$, inductive optimality of the greedy minimax schedule, closed-form second-iteration error and rigorous bounds $3.169 \times 10^{-7} < \epsilon_1 < 3.17 \times 10^{-7}$ for 2-iteration linear FRSR, cumulative polynomial scaling preserving $y_m$ whenever $\prod_{i=0}^{m-1} k_i = 1$, forward/tail monic and signed-monic accelerations (including the explicit 2-iteration scaling underlying `FRSR_IterFast`) and shared-$u x^a$ leading-factor scaling eliminating $m - 1$ multiplications, algebraic equivalence of all 9 product parenthesizations and 7 Kadlec $w$-factorizations plus $(2 C - X') / 2 = C - X' / 2$, and exact dyadic coefficient scaling under shifting $c$ by multiples of $b$.

**Scope boundary for empirical benchmarks and numerical software observations**: Section 6 (`use_of_monics.tex`, line 21) includes an empirical remark on iterative numerical software for jointly optimizing signed-monic $(c, q)$ (noting $a = b = 1, n = 3$ as an empirical counterexample to choosing $c$ so that the general minimax polynomial happens to be signed monic), Section 9.4 (*Tuning the values of $c, c_0, c_1$*) discusses finite-precision tuning, and Section 10 (*Results*) reports IEEE 754 single-precision C code listings compiled with `gcc` on an Intel Core i5 processor (and numerical Remez plots up to degree 6 in Figure 8). Those software/hardware empirical observations are not formal theorems and lie outside the exact-arithmetic scope; all analytical identities and optimality results stated alongside them (the leading-coefficient sign $(-1)^n$, `0x5F200000`, FRCR clamping $t^*(1, 3) = 1/3$, 2-iteration signed-monic scaling, Kadlec factorizations, and shift-by-$b$ dyadic scaling) are formalized.

## Section-to-Module Mapping

| Paper Section (`arXiv:2307.15600v1`) | Source `.tex` File | Lean Module(s) | Key Declarations |
| :--- | :--- | :--- | :--- |
| Sec. 3, 4.1, 4.2 — Pseudolog, coarse & refined FRGR, relative error | `standard_algorithm.tex`, `coarse_approximation.tex`, `refined_approximation.tex` | `Papers/arxiv_2307_15600/Pseudolog.lean` | `exponent`, `mantissa`, `pseudolog`, `pseudologInv`, `coarseApprox`, `auxZ`, `refinedApprox`, `relError`, `relError_eq_rpow_relError` |
| Sec. 4.3 — Extrema of $z(x)$, $H \cup V \cup D$, closed-form $z_{\min}, z_{\max}$ | `finding_extrema.tex` | `Papers/arxiv_2307_15600/{AuxFunctions,ZetaOrdering,CandidateSets,Extrema}.lean` | `zeta`, `zetaHat`, `eta`, `phi`, `t0`, `rBar`, `t1`, `candH`, `candV`, `candD`, `zMin`, `zMax`, `image_auxZ_Ioi_eq_Icc` |
| Sec. 4.4 — Scale invariance, strict monotonicity in $\rho$, & leading sign | `optimal_c.tex` | `PaperLib/NumericalAnalysis/Approximation/Equioscillation/{WeightedError,WeightedAlternation}.lean`, `Papers/arxiv_2307_15600/ScaleInvariance.lean` | `weightedBestUniformError_eq_norm_iff_isWeightedUniformEquioscillatingOn`, `rho`, `weightedBestUniformError_posRootWeight_eq_unit`, `ncard_extremePoints_unit_eq`, `weightedBestUniformError_unit_strictMono`, `weightedBestUniformApproximant_posRootWeight_degree_and_sign` |
| Sec. 4.5 — Minimizing $\rho(c)$ & optimal $t^*$ | `minimising_rho.tex` | `Papers/arxiv_2307_15600/{PhiBounds,RhoDerivative,OptimalC}.lean` | `rhoOfT`, `sigma`, `hasDerivWithinAt_rhoOfT_Ici`, `tStar`, `rhoOfT_tStar_lt_of_ne`, `rho_add_tStar_eq_iff` |
| Sec. 5 — Algorithm 3 & joint global optimality | `main_result.tex` | `Papers/arxiv_2307_15600/MainResult.lean` | `FRGRConstants`, `determineFRGRConstants`, `peakRelError`, `determineFRGRConstants_optimal`, `determineFRGRConstants_optimal_eq_iff`, `determineFRGRConstants_poly_degree_and_sign` |
| Sec. 6 — Monic & signed-monic refinement polynomials | `use_of_monics.tex` | `Papers/arxiv_2307_15600/{SignedMonic,ScaleInvariance,MainResult}.lean` | `IsSignedMonic`, `hornerAcc`, `eval_eq_hornerAcc_of_isSignedMonic`, `signedMonicTarget`, `existsUnique_signedMonic_minimax`, `determineFRGRConstants_poly_degree_and_sign` |
| Sec. 7.1–7.3 — Analytic linear minimax, FRSR & reciprocal | `linear_minimax.tex` | `Papers/arxiv_2307_15600/{LinearMinimax,LinearSpecializations,MainResult}.lean` | `linearMinimaxPoly`, `linearMinimaxEps`, `weightedBestUniformApproximant_one_eq_linearMinimaxPoly`, `linearMinimaxEps_frsr`, `linearMinimaxEps_frcp`, `determineFRGRConstants_frsr_poly`, `determineFRGRConstants_frcp_poly` |
| Sec. 8 — Greedy multi-iteration schedule, 2-iter FRSR, $(m-1)$-multiply scaling | `multiple_iterations.tex` | `Papers/arxiv_2307_15600/{GreedyIterations,MultipleIterations,LinearSpecializations}.lean` | `iterApprox`, `iterAuxZ`, `frgrGreedyPoly`, `frgrGreedyEps`, `greedyIterEps_le_of_stagewise_bound`, `linearMinimaxEps_two_iter_frsr`, `frgrGreedyEps_frsr_one_bounds`, `scaleIterPolys`, `exists_scaleIterPolys_monic_init`, `exists_scaleIterPolys_shared_factor` |
| Sec. 9.1–9.3 — Magic constant, refactorings, shift-by-$b$ scaling | `implementation.tex` | `Papers/arxiv_2307_15600/{Pseudolog,MultipleIterations}.lean` | `bitInterpInt`, `bitInterpFloat`, `magicConstant`, `magicConstant_frsr_ieee754`, `frsr_ieee754_hex`, `frsr_mul_reordering_equiv`, `frsr_kadlec_formA`, `frsr_kadlec_formB`, `frsr_kadlec_formC`, `shiftBPoly`, `refinedApprox_add_b` |
| Sec. 10 (analytical notes) — FRCR clamping, $x^{-2/3}$, 2-iter monic | `results.tex` | `Papers/arxiv_2307_15600/{MainResult,MultipleIterations}.lean` | `rBar_four`, `t1_four_lt_one_third`, `tStar_frcr`, `rho_frcr_lt_t1`, `tStar_two_three`, `frsr_two_iter_signedMonic_scale` |
| Appendices A, B, C, D — Monotonicity of $\zeta$, bounds on $\phi, t_0, \epsilon$ | `appendices.tex` | `Papers/arxiv_2307_15600/{AuxFunctions,PhiBounds}.lean`, `PaperLib/NumericalAnalysis/Approximation/Equioscillation/RelativeMinimax.lean` | `zeta_strictMono_k`, `phi_bounds`, `strictConvexOn_phi_Ioi`, `t0_bounds`, `weightedBestUniformError_invWeight_zero`, `weightedBestUniformError_invWeight_lt_one` |

See `README.md#formalization-notes` for two minor typographic / boundary-point discrepancies in `arXiv:2307.15600v1` along with Lean counterexamples and repaired statements.

## Formalization Notes

Source: Mike Day, *"Generalising the Fast Reciprocal Square Root Algorithm"*, `arXiv:2307.15600v1` (2023-07-28).

All items below concern minor statement or typographic discrepancies in the compiled LaTeX source of `arXiv:2307.15600v1`. Neither affects the validity of the paper's main theorems, algorithms, or optimality conclusions.

### 1. Missing exponent on quadratic term in illustrative negative-monic cubic Horner identity

- **Source location**: Section 6 (*The use of monic polynomials*), `use_of_monics.tex`, line 10 (`arXiv:2307.15600v1`).
- **Source statement**:
  $$
  -z^3 + c_2 z + c_1 z + c_0 = ((c_2 - z) z + c_1) z + c_0\,.
  $$
- **Discrepancy**: On the left-hand side, the quadratic term $c_2 z^2$ is printed as $c_2 z$ (omitting the exponent $2$). Evaluating the printed left-hand and right-hand sides on positive real arguments satisfying the paper's standing domain assumptions (for instance $c_2 = 1$, $c_1 = 0$, $c_0 = 0$, $z = 2 > 0$) gives $-8 + 2 = -6$ on the left and $((1 - 2) \cdot 2 + 0) \cdot 2 + 0 = -4$ on the right.
- **Lean counterexample**: `Papers.arxiv_2307_15600.horner_neg_monic_cubic_unexponentiated_ne` (`Papers/arxiv_2307_15600/SignedMonic.lean`).
- **Repaired statement**:
  $$
  -z^3 + c_2 z^2 + c_1 z + c_0 = ((c_2 - z) z + c_1) z + c_0\,,
  $$
  formalized in `Papers.arxiv_2307_15600.horner_neg_monic_cubic` as an instance of the general signed-monic Horner recurrence `Papers.arxiv_2307_15600.eval_eq_hornerAcc_of_isSignedMonic` (`Papers/arxiv_2307_15600/SignedMonic.lean`).

### 2. Strict inequality stated across the tangency point $k = 1$ in Appendix C

- **Source location**: Appendix C (*Bounds on $t_0(k)$*), `appendices.tex`, line 82 (`arXiv:2307.15600v1`).
- **Source statement**: With $\phi(k) = (2^{1/k} - 1)^{-1} - k + 1$ and its tangent line $\phi_1(k) = (2 \ln 2 - 1) k + 2 (1 - \ln 2)$ at $k = 1$,
  $$
  k > 0 \implies \phi(k) - \phi_1(k) > 0\,.
  $$
- **Discrepancy**: Because $\phi_1$ is the tangent line to $\phi$ at $k = 1 > 0$, both $\phi(1) = 1$ and $\phi_1(1) = 1$, so $\phi(1) - \phi_1(1) = 0$ rather than $\phi(1) - \phi_1(1) > 0$. Immediately afterward (`appendices.tex`, lines 83–84), the proof applies this inequality only at the argument $\frac{k}{k - 1}$ for $k > 1$, where $\frac{k}{k - 1} > 1 \neq 1$, so the downstream lower bound $t_0(k) > 2 \ln 2 - 1$ (`\eqref{eq:t0-lower-bound}`) is completely unaffected.
- **Lean counterexample**: `Papers.arxiv_2307_15600.phi_sub_phiTangentOne_one` (`Papers/arxiv_2307_15600/PhiBounds.lean`), proving `phi 1 - phiTangentOne 1 = 0`.
- **Repaired statements**:
  - Non-strict tangent lower bound for all $k > 0$: $\phi(k) - \phi_1(k) \ge 0$, proved in `Papers.arxiv_2307_15600.phi_sub_phiTangentOne_nonneg` (`Papers/arxiv_2307_15600/PhiBounds.lean`).
  - Sharp strict tangent lower bound for all $k > 0$ with $k \neq 1$: $\phi(k) - \phi_1(k) > 0$, proved in `Papers.arxiv_2307_15600.phi_sub_phiTangentOne_pos` (`Papers/arxiv_2307_15600/PhiBounds.lean`), from which `Papers.arxiv_2307_15600.t0_lower_bound` follows for all $k > 1$.
