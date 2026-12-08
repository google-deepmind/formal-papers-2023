# Semi-analytical Solutions for Breakage and Aggregation-breakage Equations via Daftardar-Jafari Method

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, Daftardar–Jafari recurrences, closed-form series identities, PDE/weak-solution verifications, and moment conservation laws in Sanjiv Kumar Bariwal, Gourav Arora, and Rajesh Kumar, *Semi-analytical Solutions for Breakage and Aggregation-breakage Equations via Daftardar-Jafari Method* (`arXiv:2303.17265v1`, `semi.tex`). All theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All references below are to `semi.tex` in `arXiv:2303.17265v1` (Sanjiv Kumar Bariwal, Gourav Arora, and Rajesh Kumar, *Semi-analytical Solutions for Breakage and Aggregation-breakage Equations via Daftardar-Jafari Method*).

### 1. Closed-Form Limit Formula in Pure Breakage Example 1 (`semi.tex`, line 179)

- **Source text**: For $S(v) = v$, $B(u, v) = 2/v$, and $c(0, u) = e^{-u}$, Eq. (18) (line 175) gives the partial sums
  $$\Phi_n(t, u) = \sum_{m=0}^n \frac{(-t)^m u^{m-2} e^{-u}}{m!}\bigl(u^2 - 2mu + m(m-1)\bigr),$$
  and line 179 prints the limit as
  $$\lim_{n \to \infty} \Phi_n(t, u) = (1 + t^2) e^{-u(1 + t)}.$$
- **Discrepancy and resolution**: Expanding $(1 + t)^2 e^{-u(1 + t)} = (1 + 2t + t^2) e^{-u} e^{-ut}$ in powers of $t$ yields the exact coefficients in Eq. (18), so the true limit is $(1 + t)^2 e^{-u(1 + t)}$ rather than $(1 + t^2) e^{-u(1 + t)}$ (missing the linear cross-term $2t$).
- **Formalization**:
  - `Papers.arxiv_2303_17265.ex1Exact` defines $(1 + t)^2 e^{-u(1 + t)}$, `hasSum_ex1Term` and `tendsto_ex1PartialSum` prove $\Phi_n(t, u) \to (1 + t)^2 e^{-u(1 + t)}$ for all $t, u \in \mathbb{R}$, and `isBreakageSol_ex1Exact` verifies that `ex1Exact` solves the pure breakage PDE.
  - `Papers.arxiv_2303_17265.ex1PaperExact` defines the printed expression $(1 + t^2) e^{-u(1 + t)}$, and `Papers.arxiv_2303_17265.not_isBreakageSol_ex1PaperExact` proves that `ex1PaperExact` does not solve the pure breakage PDE (at $t = 0, u = 1$, $\partial_t \mathrm{ex1PaperExact}(0, 1) = -e^{-1}$ whereas the breakage operator evaluates to $+e^{-1}$).

### 2. Summation Index and Sign Notation in ABE Recursion (`semi.tex`, Eq. (27), lines 343–346)

- **Source text**: In Eq. (27) (lines 343–346), the nonlinear DJM increment is typeset as
  $$+\mathcal{L}^{-1}\Big(\frac{1}{2}\int_0^u \sum_{k=0}^m c_m(t, u-v) \sum_{k=0}^m c_m(t, v)\,dv - \dots\Big) + \mathcal{L}^{-1}\Big(\frac{1}{2}\int_0^u \sum_{k=0}^{m-1} c_m(t, u-v) \sum_{k=0}^{m-1} c_m(t, v)\,dv - \dots\Big).$$
- **Discrepancy and resolution**: Following the general DJM recurrence (Eqs. (12)–(14), lines 136–145), the summand inside $\sum_{k=0}^m$ and $\sum_{k=0}^{m-1}$ is $c_k$ rather than $c_m$, and the second $\mathcal{L}^{-1}(\dots)$ block (for $m \ge 1$) carries a minus sign $- \mathcal{L}^{-1}(\dots)$ rather than $+$. Notably, the authors' explicit expressions for $c_1(t, u)$ and $c_2(t, u)$ on lines 351–352 and 379–380 use the standard DJM formula $N(c_0 + c_1) - N(c_0)$.
- **Formalization**: `Papers.arxiv_2303_17265.abeDJMSeq` and `abeDJMSeq_succ` use the exact DJM decomposition `DaftardarJafari.djmTerm`, and `abeDJMSeq_ex1_one`, `abeDJMSeq_ex1_two`, `abeDJMSeq_ex2_one`, `abeDJMSeq_ex2_two` confirm that the resulting iterates match the paper's explicit $c_1$ and $c_2$ formulas.

### 3. Variable Name and Parenthesis Placement in ABE Example 2 (`semi.tex`, line 380)

- **Source text**: For $K(x, y) = 1$, $S(v) = v$, $B(u, v) = 2/v$, and $c(0, u) = 4u e^{-2u}$, line 380 typesets the third block of $c_2(t, u)$ as
  $$+\frac{1}{945}e^{-2u}t\bigl(1260u(-3+u^2)+63t(-15+u(-15+2u(30+x(-5+(-5+u)u))))\bigr) + t^2(-315+2u(315+u(315+u(-525+u(105+u(42+(-14+u)u)))))).$$
- **Discrepancy and resolution**: Direct evaluation of $\int_0^t \bigl(N(c_0 + c_1)(s, u) - N(c_0)(s, u)\bigr)\,ds$ confirms two typographical slips in the typeset expression:
  1. Inside the $63t(\dots)$ factor, `x` is a misprint for the volume variable `u` (`30 + u(-5 + (-5 + u)u)`).
  2. The closing parenthesis of $\frac{1}{945}e^{-2u}t(\dots)$ belongs at the end of the $t^2(-315 + \dots)$ polynomial rather than before `+ t^2(...)`, so the entire $t^2$ polynomial is multiplied by $\frac{1}{945} e^{-2u} t$.
- **Formalization**: `Papers.arxiv_2303_17265.abeEx2Term2` incorporates both typographical repairs, and `Papers.arxiv_2303_17265.abeDJMSeq_ex2_two` proves that the resulting expression equals the exact second DJM term `abeDJMSeq constAggregationKernel binaryBreakageKernel id (fun v ↦ 4 * v * Real.exp (-2 * v)) 2 t u` for all $t \in \mathbb{R}$ and $u > 0$.

## Source & Attribution

- **Title**: *Semi-analytical Solutions for Breakage and Aggregation-breakage Equations via Daftardar-Jafari Method*
- **Author(s)**: Sanjiv Kumar Bariwal, Gourav Arora, Rajesh Kumar
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2303.17265 (`arXiv:2303.17265v1`, submitted 2023-03-30); arXiv math.NA (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Structure

All declarations live inside `namespace Papers.arxiv_2303_17265` under [`Papers/arxiv_2303_17265/`](Papers/arxiv_2303_17265/):

- **[`Papers/arxiv_2303_17265/Defs.lean`](Papers/arxiv_2303_17265/Defs.lean)** — Population balance operators, kernels, moments, solution concepts, and Section 2 DJM operator bridge (`semi.tex` Sections 1–2):
  - Breakage and coagulation kernels: `IsAdmissibleBreakage`, `binaryBreakageKernel`, `isAdmissibleBreakage_binaryBreakageKernel`, `powerLawBreakageKernel`, `isAdmissibleBreakage_powerLawBreakageKernel`, `IsSymmetricKernel`, `constAggregationKernel`, `isSymmetricKernel_constAggregationKernel`.
  - Operators, moments, and PDE/weak-solution predicates: `breakageOp`, `aggregationOp`, `densityMoment`, `measureMoment`, `IsBreakageSol`, `IsAggregationBreakageSol`, `IsWeakMeasureBreakageSol`, `diracDensityMeasure`, `diracDeltaMeasureDistribution`, `heavisideStep`.
  - Volume conservation and integral identities: `integral_mul_breakageOp_eq_zero`, `IsBreakageSol.densityMoment_one_eq`, `IsAdmissibleBreakage.measureMoment_one_eq_of_hasDerivAt`, `integral_Ioi_pow_mul_exp_neg_mul`, `integral_Ioo_pow_mul_sub_pow`.
  - Section 2 general Banach-space DJM decomposition (Eqs. (9)–(15)): `IsDJMFunctionalSol`, `djmSeries_decomposition`, `djmContraction_convergence`.
- **[`Papers/arxiv_2303_17265/BreakageEx12.lean`](Papers/arxiv_2303_17265/BreakageEx12.lean)** — Pure breakage Examples 1 and 2 (`semi.tex` Section 3, lines 152–274):
  - Time-integrated breakage DJM bridge: `breakageTimeOp`, `breakageDJMSeq`, `breakageDJMSum`.
  - Example 1 (`S(v) = v`, `B(u, v) = 2 / v`, `c(0, u) = e^{-u}`): `ex1Term`, `ex1Term_eq_zpow`, `ex1PartialSum`, `ex1Term_recurrence`, `breakageDJMSeq_ex1`, `hasSum_ex1Term`, `tendsto_ex1PartialSum`, `isBreakageSol_ex1Exact`, `not_isBreakageSol_ex1PaperExact`, and exact/truncated moments (`densityMoment_zero_ex1Exact`, `densityMoment_one_ex1Exact`, `densityMoment_two_ex1Exact`, `densityMoment_one_ex1PartialSum`, `tendsto_densityMoment_two_ex1PartialSum`).
  - Example 2 (`S(v) = v^2`, `B(u, v) = 2 / v`, `c(0, u) = e^{-u}`): `ex2Term`, `ex2Term_eq_zpow`, `ex2PartialSum`, `ex2Term_recurrence`, `breakageDJMSeq_ex2`, `hasSum_ex2Term`, `tendsto_ex2PartialSum`, `isBreakageSol_ex2Exact`, exact/truncated mass conservation (`densityMoment_one_ex2PartialSum`, `densityMoment_one_ex2Exact`), and divergence of the second-moment DJM series (`not_summable_densityMoment_two_ex2Term`).
- **[`Papers/arxiv_2303_17265/BreakageEx34.lean`](Papers/arxiv_2303_17265/BreakageEx34.lean)** — Pure breakage Examples 3 and 4 with Dirac delta initial data (`semi.tex` Section 3, lines 275–326):
  - Weak test pairings: `weakBreakageTest1`, `weakBreakageTest2`.
  - Example 3 (`S(v) = v`, `B(u, v) = 2 / v`, `c(0, u) = δ(u - r)`): `ex3RegDensity`, `ex3Measure`, `ex3Distribution`, `ex3TermDist`, `ex3PartialSumDist`, `ex3TermDist_recurrence`, `tendsto_ex3PartialSumDist_apply`, `isWeakMeasureBreakageSol_ex3Measure`, `measureMoment_zero_ex3Measure`, `measureMoment_one_ex3Measure`.
  - Example 4 (`S(v) = v^2`, `B(u, v) = 2 / v`, `c(0, u) = δ(u - r)`): `ex4RegDensity`, `ex4Measure`, `ex4Distribution`, `ex4TermDist`, `ex4PartialSumDist`, `ex4TermDist_recurrence`, `tendsto_ex4PartialSumDist_apply`, `isWeakMeasureBreakageSol_ex4Measure`, `measureMoment_one_ex4Measure`.
- **[`Papers/arxiv_2303_17265/AggBreakage.lean`](Papers/arxiv_2303_17265/AggBreakage.lean)** — Coupled binary aggregation-breakage equations (`semi.tex` Section 4, lines 327–399):
  - Operator split and conservation: `abeLinearTimeOp`, `abeNonlinTimeOp`, `abeDJMSeq`, `abeDJMSum`, `integral_mul_aggregationOp_const_eq_zero`.
  - ABE Example 1 (`K = 1`, `S(v) = v`, `B(u, v) = 2 / v`, `c(0, u) = e^{-u}`): `abeEx1Term0`, `abeEx1Term1`, `abeEx1Term2`, `abeEx1PartialSum2`, `abeDJMSeq_ex1_zero`, `abeDJMSeq_ex1_one`, `abeDJMSeq_ex1_two`, `abeDJMSum_ex1_two`, and `0, 1, 2`-moments (`densityMoment_one_abeEx1PartialSum2`).
  - ABE Example 2 (`K = 1`, `S(v) = v`, `B(u, v) = 2 / v`, `c(0, u) = 4 u e^{-2u}`): `abeEx2Term0`, `abeEx2Term1`, `abeEx2Term2`, `abeEx2PartialSum2`, `abeDJMSeq_ex2_zero`, `abeDJMSeq_ex2_one`, `abeDJMSeq_ex2_two`, `abeDJMSum_ex2_two`, and `0, 1, 2`-moments (`densityMoment_one_abeEx2PartialSum2`).

Numerical floating-point plots and tables (`Figures 1–7` and `Tables 1–2`) are empirical visualizations rather than mathematical theorems; the analytical properties they illustrate (such as exact volume conservation across truncation orders and second-moment series divergence in Breakage Example 2) are proved symbolically.
