# On the Order of Power Series and the Sum of Square Roots Problem

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Louis Gaillard and Gorav Jindal, *On the Order of Power Series
and the Sum of Square Roots Problem* (`arXiv:2304.13605`), under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

All definitions, power-series order bounds, Wronskian theorems, polynomial-integer lower bounds for
sums of square roots and sums of logarithms, and algebraic independence results (Sections 1–3,
Section 4.1 algebraic lemmas, Section 4.3, and Section 5) are proved unconditionally under standard
Lean axioms. The GRH-conditional results of Section 4.1–4.2 (`lemma:density_ineq`,
`lemma:density_prime`, `pb:perfect_square ∈ PromiseCoRP`, and `thm:Turing_reduction`) are proved
under standard Lean axioms with the Generalized Riemann Hypothesis for Dirichlet $L$-functions
(`Papers.arxiv_2304_13605.DirichletGRH`) passed explicitly as a `Prop` hypothesis. For Corollary
1(i)–(ii), we provide compiling counterexamples to the literal printed degree bounds together with
both sharp repairs (see `## Formalization Notes`).

## Source & Attribution

- **Title**: *On the Order of Power Series and the Sum of Square Roots Problem*
- **Author(s)**: Louis Gaillard, Gorav Jindal
- **Copyright**: Copyright © 2023 Louis Gaillard, Gorav Jindal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.13605 (`arXiv:2304.13605v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `Papers.arxiv_2304_13605.DirichletGRH` (the Generalized Riemann Hypothesis for Dirichlet $L$-functions, passed explicitly as a `Prop` hypothesis to `nonSquarePrimeDensity_sub_half_le_of_grh`, `exists_poly_nonSquarePrimeDensity_ge_quarter_of_grh`, `card_witness_primes_ge_of_grh`, `perfectSquareSLP_mem_promiseCoRP_of_grh`, and `ssrSLP_turing_reducible_oneDimSSRSLP_of_grh`).

## Module Layout

All public declarations live inside `namespace Papers.arxiv_2304_13605` and are re-exported by
[`Papers/arxiv_2304_13605/`](Papers/arxiv_2304_13605/):

- [`Defs.lean`](Papers/arxiv_2304_13605/Defs.lean): Power-series Wronskians (`psWronskian`, `vandermondeDet`,
  `wronskianOrder`, `maxOrder`), analytic power-series families (`expPoly`, `coshPoly`, `sinhPoly`,
  `cosPoly`, `sinPoly`, `trigHypPoly`, `rationalRealPow`, `logPoly`), integer straight-line
  programs (`SLPOp`, `SLPInstr`, `IntSLP`), promise problems (`SSR`, `PosSLP`, `SSReq`, `SSRSLP`,
  `OneDimSSRSLP`, `PerfectSquareSLP`, `LogForm`), randomized Turing reducibility
  (`PromiseBPPWithPromiseOracle`), and quadratic non-residue prime density
  (`nonSquarePrimeDensity`).
- [`Wronskian.lean`](Papers/arxiv_2304_13605/Wronskian.lean): Section 2 Wronskian order bounds (`wronskian_monomials`,
  `exists_invertible_distinct_orders`, `wronskian_order_of_distinct_orders`,
  `wronskian_order_basis_independent`, `wronskianOrder_eq_sum_distinct_orders_sub_choose`,
  `wronskianOrder_le_mul_maxOrder_sub_choose`, `maxOrder_le_wronskianOrder_add_sub_one`, and
  `monomial_subspace_tightness`).
- [`DiffEqOrder.lean`](Papers/arxiv_2304_13605/DiffEqOrder.lean): Section 3 linear differential-equation order bound
  (`order_sum_linear_diffeq_one`), Kayal–Saha Theorem 1 (`order_sum_sqrt_poly`), Corollary 1
  counterexamples (`counterexample_coro_exp_literal`, `counterexample_coro_sincos_literal`), sharp
  repairs (`order_sum_exp_poly_of_deg_lt`, `order_sum_exp_poly`,
  `order_sum_trig_hyp_poly_of_deg_lt`, `order_sum_trig_hyp_poly`), and Corollary 1(iii)
  (`order_sum_rational_real_pow`).
- [`SumOfLogs.lean`](Papers/arxiv_2304_13605/SumOfLogs.lean): Section 5 Proposition 2 (`order_sum_log_poly`) and Theorem 4
  (`abs_sum_log_poly_int_ge`).
- [`PolyIntSSR.lean`](Papers/arxiv_2304_13605/PolyIntSSR.lean): Open Problem 4 (`SSRLowerBoundConjecture`), Kayal–Saha
  Theorem 2 (`abs_sum_sqrt_poly_int_ge`), and non-degenerate joint-hypothesis witness
  (`witness_order_sum_log_poly`).
- [`SqrtLinearIndep.lean`](Papers/arxiv_2304_13605/SqrtLinearIndep.lean): Section 4.1 & 4.3 square-root linear independence
  and subsum decomposition (`sqrt_div_mem_rat_iff_isSquare_mul`, `sqrt_linearDependent_iff_pairwise`,
  `sqrt_subsum_decomposition`, `oneDim_ssr_mul_sqrt_eq_zero_iff`) and integer SLP algebraic
  properties (`IntSLP.eval_abs_le_two_pow_two_pow`, `IntSLP.mul`, `IntSLP.evalMod_eq_emod`).
- [`DirichletUncompleted.lean`](Papers/arxiv_2304_13605/DirichletUncompleted.lean),
  [`DirichletBounds.lean`](Papers/arxiv_2304_13605/DirichletBounds.lean),
  [`DirichletLogDeriv.lean`](Papers/arxiv_2304_13605/DirichletLogDeriv.lean),
  [`DirichletPerron.lean`](Papers/arxiv_2304_13605/DirichletPerron.lean),
  [`DirichletExplicit.lean`](Papers/arxiv_2304_13605/DirichletExplicit.lean),
  [`QuadraticDensity.lean`](Papers/arxiv_2304_13605/QuadraticDensity.lean): Explicit-formula analytic number theory
  pipeline establishing `nonSquarePrimeDensity_sub_half_le_of_grh` (`lemma:density_ineq`),
  `exists_poly_nonSquarePrimeDensity_ge_quarter_of_grh` (`lemma:density_prime`), and
  `card_witness_primes_ge_of_grh` from `DirichletGRH`.
- [`SLPReduction.lean`](Papers/arxiv_2304_13605/SLPReduction.lean): Section 4.1–4.2 canonical SLP encodings (`encSLPOp`,
  `encSLPInstr`, `encIntSLP`, `encSSRSLPInstance`), polynomial-time modular evaluation and
  multiplication (`computableInPolyTime_evalModPos`, `computableInPolyTime_mulSLP`),
  `perfectSquareSLP_mem_promiseCoRP_of_grh`, and `ssrSLP_turing_reducible_oneDimSSRSLP_of_grh`.

## Formalization Notes

- **Corollary 1(i)–(ii) (`coro:exp_proot_etc`, `arxiv.tex:319-332`, `arXiv:2304.13605`)**: The
  printed statement assumes $\deg g_i \le d$ and $\deg f_i \le d$, while the proof applies
  Theorem 5 (`thm:diffeq1`) with degree parameter $d - 1$ (since $\deg f_i' \le d - 1$), which
  requires $\deg g_i \le d - 1$ as well. Under the literal assumption $\deg g_i \le d$, the printed
  bounds $n^2(d - 1) + n - 1$ (Part (i)) and $4 n^2(d - 1) + 2 n - 1$ (Part (ii)) do not hold in
  general:
  - `Papers.arxiv_2304_13605.counterexample_coro_exp_literal` refutes Part (i) for every
    $d \ge 1$ using $n = 1, g_1(x) = f_1(x) = x^d$, where $S(x) = x^d \exp(x^d) \neq 0$ has
    $\mathrm{ord}(S) = d > d - 1$.
  - `Papers.arxiv_2304_13605.counterexample_coro_sincos_literal` refutes Part (ii) at
    $n = 1, d = 1$ using $g_1(x) = f_1(x) = x$, where $S(x) = x \sin(x) \neq 0$ has
    $\mathrm{ord}(S) = 2 > 1$.
  - Both sharp repairs are proved unconditionally:
    1. Under $\deg g_i \le d - 1$ and $\deg f_i \le d$, the exact printed bounds hold
       (`order_sum_exp_poly_of_deg_lt`, `order_sum_trig_hyp_poly_of_deg_lt`).
    2. Under the original hypotheses $\deg g_i \le d$ and $\deg f_i \le d$, the refined bounds
       $n d + \binom{n}{2}(d - 1) + n - 1 \le n^2 d + n - 1$ and
       $2 n d + \binom{2n}{2}(d - 1) + 2 n - 1 \le 4 n^2 d + 2 n - 1$ hold
       (`order_sum_exp_poly`, `order_sum_trig_hyp_poly`).
  - Part (iii) (`order_sum_rational_real_pow`) holds verbatim as printed.

## Source-to-Lean Fidelity Table

| Source label (file:line) | Lean declaration(s) | Hypotheses: source vs Lean | Conclusion: source vs Lean | Definitions used | Fidelity rules checked | Verdict |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `pb:SSR` (`arxiv.tex:127-128`) | `SSRInstance`, `SSR` (`Defs.lean`) | Positive integer list `a` and signs `δ ∈ {-1, 1}` encoded by `ℕ × Bool` with positivity promise. | Promise problem deciding `∑ δ_i √a_i > 0`. | `Cslib.Complexity.PromiseProblem`, `Real.sqrt` | Canonical promise problem carrier; positivity promise explicit. | `FAITHFUL` |
| `pb:posslp` (`arxiv.tex:132-133`) | `IntSLP`, `PosSLP` (`Defs.lean`) | Syntactically valid integer SLP `P` starting from `b_0 = 1`. | Promise problem deciding `P.eval > 0`. | `IntSLP`, `Cslib.Complexity.PromiseProblem` | Exact SLP semantics starting at `1` with `{+, -, *}`. | `FAITHFUL` |
| `pb:SSReq` (`arxiv.tex:143-145`) | `SSReq` (`Defs.lean`) | Positive integer list `a` and signs `δ ∈ {-1, 1}`. | Promise problem deciding `∑ δ_i √a_i = 0`. | `SSRInstance`, `Cslib.Complexity.PromiseProblem` | Matches `pb:SSReq` with positivity guard on radicands. | `FAITHFUL` |
| `pb:SSR_lower_bd` (`arxiv.tex:152-155`) | `SSRLowerBoundConjecture` (`PolyIntSSR.lean`) | Open conjecture: `δ_i ∈ {-1, 1}`, `1 ≤ a_i < 2^B`, `S ≠ 0`. | Existence of `q(n, B) ∈ ℤ[X, Y]` with `\lvert S \rvert ≥ 2^{-q(n, B)}`. | `MvPolynomial (Fin 2) ℤ`, `Real.sqrt` | Open conjecture formalized as a `Prop` definition, not an axiom. | `FAITHFUL` |
| `thm:order_SSR` (`arxiv.tex:158-161`) | `order_sum_sqrt_poly` (`DiffEqOrder.lean`) | `c_i ∈ ℂ`, `f_i, g_i ∈ ℂ[X]` of degree `≤ d`, `f_i(0) ≠ 0`, `y_i^2 = f_i`, `S ≠ 0`. | `S.order ≤ d * n^2 + n`. | `Polynomial`, `PowerSeries`, `PowerSeries.order` | Exact hypotheses and bound over `ℂ⟦X⟧`; proved via `order_sum_linear_diffeq_one`. | `FAITHFUL` |
| `thm:SSR_PolynomialInteger` (`arxiv.tex:167-172`) | `abs_sum_sqrt_poly_int_ge` (`PolyIntSSR.lean`) | `δ_i ∈ {-1, 1}`, `0 < deg i ≤ d`, `0 < X`, `0 < a_i`, monic polynomial form in `X` with `\lvert b_{j,i} \rvert ≤ B`, `1 ≤ B`, `X ≥ (B+1)^{p(n,d)}`, `S ≠ 0`. | `1 / X^{q(n, d)} ≤ \lvert S \rvert`. | `MvPolynomial (Fin 2) ℤ`, `Real.sqrt` | Fixed bivariate integer polynomials `p, q`; binomial series convergence and denominator clearing proved directly. | `FAITHFUL` |
| Def. $\mathcal{O}(\mathcal{F})$ (`arxiv.tex:179-182`) | `maxOrder` (`Defs.lean`) | Subspace `F : Submodule K K⟦X⟧` over a field `K`. | `⨆ f : {f ∈ F // f ≠ 0}, f.val.order`. | `Submodule`, `PowerSeries.order` | Exact `ℕ∞` supremum over nonzero series in `F`. | `FAITHFUL` |
| `prop:ord_Wr_subspace` (`arxiv.tex:186-192`) | `wronskian_order_basis_independent`, `wronskianOrder` (`Wronskian.lean`, `Defs.lean`) | Characteristic-zero field `K`, finite-dimensional `F ≤ K⟦X⟧`, two bases `b₁, b₂` of `F`. | `(psWronskian b₁).order = (psWronskian b₂).order`. | `Module.Basis`, `Matrix.det`, `PowerSeries.derivative` | Proved via multilinearity and `det (M * N) = det M * det N` with invertible change-of-basis matrix. | `FAITHFUL` |
| `thm:upbd_wronS` (`arxiv.tex:194-196`) | `maxOrder_le_wronskianOrder_add_sub_one` (`Wronskian.lean`) | Characteristic-zero field `K`, `n`-dimensional subspace `F ≤ K⟦X⟧` (`n ≥ 1`). | `maxOrder F ≤ wronskianOrder F + (n - 1)`. | `maxOrder`, `wronskianOrder`, `Module.finrank` | Direct consequence of `wronskianOrder_eq_sum_distinct_orders_sub_choose` with non-degenerate tightness witness. | `FAITHFUL` |
| `thm:lowbd_wronS` (`arxiv.tex:199-201`) | `wronskianOrder_le_mul_maxOrder_sub_choose` (`Wronskian.lean`) | Characteristic-zero field `K`, `n`-dimensional subspace `F ≤ K⟦X⟧`. | `wronskianOrder F + n.choose 2 ≤ n * maxOrder F`. | `wronskianOrder`, `maxOrder` | Stated in subtraction-free `ℕ∞` form equivalent to `W_ord(F) ≤ n O(F) - n.choose 2`; avoids `ℕ∞` subtraction junk. | `FAITHFUL` |
| `thm:diffeq1` (`arxiv.tex:208-214, 304-315`) | `order_sum_linear_diffeq_one` (`DiffEqOrder.lean`) | Characteristic-zero field `K`, `deg g_i, p_i, q_i ≤ d`, `q_i(0) ≠ 0`, `q_i y_i' = p_i y_i`, `S ≠ 0`. | `S.order ≤ ∑ (y_i).order + n^2 * d + n - 1`. | `Polynomial`, `PowerSeries`, `psWronskian` | Generalizes over arbitrary characteristic-zero field `K`; proved via Wronskian upper bound. | `GENERALIZES` |
| `pb:SSRSLP` (`arxiv.tex:221-224`) | `SSRSLPInstance`, `SSRSLP` (`Defs.lean`) | List of `(P_i, δ_i)` with `AllPositive` promise (`P_i.IsValid ∧ 0 < P_i.eval`). | Promise problem deciding `∑ δ_i √(P_i.eval) = 0`. | `IntSLP`, `Cslib.Complexity.PromiseProblem` | Exact SLP-encoded SSR equality problem. | `FAITHFUL` |
| `pb:1dimSSR` (`arxiv.tex:227-228`) | `OneDimSSRSLP` (`Defs.lean`) | `AllPositive` promise plus `Module.finrank ℚ inst.sqrtSpan = 1`. | Promise problem deciding `∑ δ_i √(P_i.eval) = 0`. | `SSRSLPInstance.sqrtSpan`, `Module.finrank` | Canonical `ℚ`-submodule dimension `1` promise. | `FAITHFUL` |
| `prop:log` (`arxiv.tex:234-236, 471-481`) | `order_sum_log_poly` (`SumOfLogs.lean`) | `c_i ∈ ℝ`, `f_i ∈ ℝ[X]` of degree `≤ d`, `f_i(0) > 0`, `S = ∑ c_i log(f_i) ≠ 0`. | `S.order ≤ d * n`. | `logPoly`, `PowerSeries.logOf`, `PowerSeries.order` | Proved by differentiating `S` and multiplying by `∏ f_i`; inhabited by `witness_order_sum_log_poly`. | `FAITHFUL` |
| `thm:sumlog` (`arxiv.tex:242-247, 486-564`) | `abs_sum_log_poly_int_ge` (`SumOfLogs.lean`) | `c_i ∈ ℤ`, `\lvert c_i \rvert ≤ C`, `0 < deg i < d`, `a_i > 0` polynomial integers with `\lvert b_{j,i} \rvert ≤ B`, `X > max(C^2, (B+1)^{p_1(n,d)})`, `E ≠ 0`. | `1 / X^{p_2(n, d)} ≤ \lvert E \rvert`. | `MvPolynomial (Fin 2) ℤ`, `Real.log` | Exact Section 5.2 proof splitting `A ≠ 0` vs `A = 0` and bounding the power-series tail. | `FAITHFUL` |
| Def. Vandermonde (`arxiv.tex:266-268`) | `vandermondeDet` (`Defs.lean`) | `d : Fin n → K` over a commutative ring `K`. | `det (Matrix.vandermonde d)`. | `Matrix.vandermonde`, `Matrix.det` | Reuses Mathlib's `Matrix.vandermonde`. | `FAITHFUL` |
| `lemma:wronmonom` (`arxiv.tex:269-271`) | `wronskian_monomials` (`Wronskian.lean`) | Characteristic-zero field `K`, coefficients `a : Fin n → K`, exponents `d : Fin n → ℕ`. | Exact Wronskian of `a_i X^{d_i}` equals `(∏ a_i) * vandermondeDet d * X^{∑ d_i - n.choose 2}` (or `0` if exponent negative). | `psWronskian`, `vandermondeDet` | Handles `∑ d_i < n.choose 2` cleanly without `ℕ` underflow. | `FAITHFUL` |
| `lemma:distinctorder` (`arxiv.tex:273-276`) | `exists_invertible_distinct_orders` (`Wronskian.lean`) | Characteristic-zero field `K`, linearly independent family `f : Fin n → K⟦X⟧`. | Existence of `M ∈ GL (Fin n) K` whose transformed family has strictly increasing finite orders. | `Matrix.GeneralLinearGroup`, `PowerSeries.order` | Proved by finite Gaussian elimination on leading terms. | `FAITHFUL` |
| `lemma:ord_wr_dist_order` (`arxiv.tex:278-286`) | `wronskian_order_of_distinct_orders` (`Wronskian.lean`) | Characteristic-zero field `K`, nonzero series `g_i` with mutually distinct finite orders `d_i`. | `(psWronskian g).order = ∑ d_i - n.choose 2`. | `psWronskian`, `wronskian_monomials` | Proved by splitting each `g_i` into leading monomial plus higher-order tail. | `FAITHFUL` |
| `thm:lowbdtight_wronS` (`arxiv.tex:289-293`) | `wronskianOrder_eq_sum_distinct_orders_sub_choose` (`Wronskian.lean`) | Characteristic-zero field `K`, `n`-dimensional subspace `F`, distinct orders `d_i` of a basis of `F`. | `wronskianOrder F = ∑ d_i - n.choose 2`. | `wronskianOrder`, `wronskian_order_of_distinct_orders` | Paired with `monomial_subspace_tightness` witnessing equality on `span(1, ..., x^{n-1})`. | `FAITHFUL` |
| `coro:exp_proot_etc` (i) (`arxiv.tex:319-321`) | `counterexample_coro_exp_literal`, `order_sum_exp_poly_of_deg_lt`, `order_sum_exp_poly` (`DiffEqOrder.lean`) | Literal `deg g_i, f_i ≤ d` refuted for all `d ≥ 1`; repairs assume `deg g_i ≤ d - 1` or relax bound to `n d + n.choose 2 (d - 1) + n - 1`. | Counterexample gives `ord(S) = d > d - 1`; repairs prove exact `n^2(d-1)+n-1` and `nd + n.choose 2 (d-1) + n - 1`. | `expPoly`, `order_sum_linear_diffeq_one` | Disproved under all source hypotheses on standard Lean axioms; both sharp repairs proved. | `SOURCE_NOTE_REPAIRED (with counterexample in README.md ## Formalization Notes)` |
| `coro:exp_proot_etc` (ii) (`arxiv.tex:319-322`) | `counterexample_coro_sincos_literal`, `order_sum_trig_hyp_poly_of_deg_lt`, `order_sum_trig_hyp_poly` (`DiffEqOrder.lean`) | Literal `deg g_i, f_i ≤ d` refuted at `n = 1, d = 1`; repairs assume `deg g_i ≤ d - 1` or relax bound to `2 n d + (2n).choose 2 (d - 1) + 2 n - 1`. | Counterexample gives `ord(x sin x) = 2 > 1`; repairs prove exact `4n^2(d-1)+2n-1` and refined bound. | `trigHypPoly`, `expPoly` | Disproved under all source hypotheses on standard Lean axioms; both sharp repairs proved. | `SOURCE_NOTE_REPAIRED (with counterexample in README.md ## Formalization Notes)` |
| `coro:exp_proot_etc` (iii) (`arxiv.tex:323-324`) | `order_sum_rational_real_pow` (`DiffEqOrder.lean`) | `deg g_i, p_i, q_i ≤ d`, `p_i(0), q_i(0) ≠ 0`, `α_i ∈ ℝ`, `S ≠ 0`. | `S.order ≤ 2 * n^2 * d + n - 1`. | `rationalRealPow`, `order_sum_linear_diffeq_one` | Holds verbatim as stated in source. | `FAITHFUL` |
| `thm:Turing_reduction` & `alg:general_scheme` (`arxiv.tex:358-361, 389-395`) | `ssrSLP_turing_reducible_oneDimSSRSLP_of_grh` (`SLPReduction.lean`) | Explicit `hGRH : DirichletGRH` hypothesis. | `SSRSLP ∈ PromiseBPPWithPromiseOracle OneDimSSRSLP encSSRSLPInstance encSSRSLPInstance`. | `PromiseBPPWithPromiseOracle`, `SSRSLP`, `OneDimSSRSLP`, `Cslib.Complexity.queryWords` | Full polynomial-time multi-tape oracle PPT certificate via `CslibFrontier`; union bound gives error `≤ 1/4 ≤ 1/3`. | `FAITHFUL` |
| `lemma:pairwise_dependence` (`arxiv.tex:365-367`) | `sqrt_linearDependent_iff_pairwise` (`SqrtLinearIndep.lean`) | Positive integers `a : Fin n → ℕ`. | `¬LinearIndependent ℚ (√a_i) ↔ ∃ i < j, √a_i / √a_j ∈ ℚ`. | `LinearIndependent`, `Real.sqrt` | Complete self-contained proof of Besicovitch/Kneser theorem under standard Lean axioms. | `FAITHFUL` |
| `cor:subsum` (`arxiv.tex:369-384`) | `sqrt_subsum_decomposition` (`SqrtLinearIndep.lean`) | Positive integers `a : Fin n → ℕ`, integer signs `δ`, `ℚ`-basis `(√a_{idx j})`. | Unique class assignment and `∑ δ_i √a_i = 0 ↔ ∀ j, subsum_j = 0`. | `LinearIndependent`, `Submodule.span` | Generalizes `δ_i ∈ {-1, 1}` to arbitrary `δ_i ∈ ℤ`. | `GENERALIZES` |
| `lemma:sqrt_prod` (`arxiv.tex:397-402`) | `sqrt_div_mem_rat_iff_isSquare_mul` (`SqrtLinearIndep.lean`) | Positive integers `a, b : ℕ`. | `(∃ q : ℚ, q = √a / √b) ↔ IsSquare (a * b)`. | `IsSquare`, `Real.sqrt` | Direct equivalence on positive integers. | `FAITHFUL` |
| `pb:perfect_square` (`arxiv.tex:410-413`) | `PerfectSquareSLP`, `perfectSquareSLP_mem_promiseCoRP_of_grh` (`Defs.lean`, `SLPReduction.lean`) | Valid positive-output integer SLP `P`; explicit `hGRH : DirichletGRH`. | `PerfectSquareSLP ∈ Cslib.Complexity.PromiseCoRP encIntSLP`. | `PerfectSquareSLP`, `Cslib.Complexity.PromiseCoRP`, `Cslib.Complexity.primes_mem_P`, `binary_jacobiSym` | Uses AKS primality in `P`, polytime Jacobi symbol, and polytime modular SLP evaluation; `4 q(\lvert P \rvert)` repetitions yield error `≤ 1/2`. | `FAITHFUL` |
| `lemma:density_ineq` (`arxiv.tex:424-427`) | `nonSquarePrimeDensity_sub_half_le_of_grh` (`QuadraticDensity.lean`) | Explicit `hGRH : DirichletGRH`; positive non-square `a : ℕ`, `x ≥ 2`. | `∃ C > 0, \lvert nonSquarePrimeDensity a x - 1/2 \rvert ≤ C (log_2 x / √x)(log_2(4a) + 2 log_2 x)`. | `nonSquarePrimeDensity`, `DirichletGRH`, `TauCeti.kroneckerChar` | Proved via full explicit formula for primitive Dirichlet `L`-functions and Abel summation under standard Lean axioms. | `FAITHFUL` |
| `lemma:density_prime` (`arxiv.tex:430-441`) | `exists_poly_nonSquarePrimeDensity_ge_quarter_of_grh` (`QuadraticDensity.lean`) | Explicit `hGRH : DirichletGRH`; `a > 0`, `¬IsSquare a`, `a ≤ 2^{2^t}`. | `∃ q : Polynomial ℕ, ∀ t, 2 ≤ q(t) ∧ 1/4 ≤ nonSquarePrimeDensity a (2^{q(t)})`. | `nonSquarePrimeDensity`, `Polynomial` | Follows directly from `nonSquarePrimeDensity_sub_half_le_of_grh`. | `FAITHFUL` |
| Sec. 4.3 identity (`arxiv.tex:447-449`) | `oneDim_ssr_mul_sqrt_eq_zero_iff` (`SqrtLinearIndep.lean`) | Positive `a : Fin n → ℕ` (`n > 0`), `δ : Fin n → ℤ`, all `√a_i ∈ ℚ √a_0`. | Every `a_i a_0` is a square and `∑ δ_i √a_i = 0 ↔ ∑ δ_i √(a_i a_0) = 0`. | `IsSquare`, `Nat.sqrt`, `Real.sqrt` | Exact reduction of one-dimensional SSR to integer summation. | `FAITHFUL` |
| `pb:log_form` (`arxiv.tex:461-462`) | `LogFormInstance`, `LogForm` (`Defs.lean`) | Lists `(a_i, c_i)` with `a_i > 0`, `c_i ∈ ℤ`. | Promise problem deciding `∑ c_i log(a_i) > 0`. | `Cslib.Complexity.PromiseProblem`, `Real.log` | Exact linear-forms-in-logarithms sign problem. | `FAITHFUL` |
