# A Combinatorial Approach to Frobenius Numbers of Some Special Sequences (`arXiv:2303.07149v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of:

- **Authors**: Feihu Liu and Guoce Xin
- **Title**: *A Combinatorial Approach to Frobenius Numbers of Some Special Sequences (Complete Version)*
- **Source**: `arXiv:2303.07149v1` (2023-03-13; DOI `10.1016/j.aam.2024.102719`; compiled LaTeX source at `main.tex`)
- **Lean entry point**: `Papers/arxiv_2303_07149/` (`Papers.arxiv_2303_07149`)

## Source & Attribution

- **Title**: *A Combinatorial Approach to Frobenius Numbers of Some Special Sequences (Complete Version)*
- **Author(s)**: Feihu Liu, Guoce Xin
- **Copyright**: Copyright © 2023 Feihu Liu, Guoce Xin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.07149 (`arXiv:2303.07149v1`); DOI: https://doi.org/10.1016/j.aam.2024.102719; arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Mathematical Standing

This repository formalizes all compiled mathematical results of Sections 2–5 and Appendix Propositions 1–7 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), zero `sorry`, and zero megatheorem axioms. All results are stated on canonical carriers from `Mathlib`, `TauCeti`, and `PaperLib`:

- Sylvester denumerants `Nat.denumerant` from `PaperLib.NumberTheory.Diophantine.GeneralizedFrobenius`;
- numerical semigroups as `AddSubmonoid ℕ` (`IsNumericalSemigroup`, `aperyMin`, `numericalFrobenius`, `numericalGenus`, `gapPowerSum`, `gapWeightedPowerSum`, `gapBinomialMoment`, `aperyPolynomial`, `gapPolynomial` in `PaperLib.NumberTheory.NumericalSemigroup`);
- rational functions `RatFunc K` and formal algebraic derivations (`RatFunc.derivation` in `TauCeti.RingTheory.Derivation.Basic` and `RatFunc.evalAt`, `RatFunc.laurentPolyAlgHom` in `PaperLib.FieldTheory.RatFunc.PolarConstantTerm`);
- Laurent polynomials `LaurentPolynomial K`, formal power series `PowerSeries K` (`PowerSeries.exp` in `TauCeti.RingTheory.PowerSeries.Exp`), and Laurent series `LaurentSeries K` with constant terms (`LaurentSeries.constTerm` in `PaperLib.RingTheory.LaurentSeries.ParshinResidue`).

Four statement discrepancies in the compiled source text are documented under [Formalization Notes](#formalization-notes), witnessed by counterexamples on genuine numerical semigroups in [`Errata.lean`](Papers/arxiv_2303_07149/Errata.lean), and proved in sharp repaired form together with all downstream corollaries. Section 1 (introductory exposition) and Section 6 (open future directions) contain no formal theorems.

## Formalization Notes

While formalizing `arXiv:2303.07149v1` (`main.tex`), four statements in the source manuscript were found not to hold as printed under all standing (`gcd(A) = 1`, `a_i ≥ 2`) and explicit local assumptions. Each is accompanied by a compiling standard-Lean-axioms counterexample on an explicit numerical semigroup in [`Errata.lean`](Papers/arxiv_2303_07149/Errata.lean) together with a sharp repaired statement and all downstream proofs:

1. **Monotonicity threshold for `A = (a, ha + d, ha + 2d, ha + jd)` (`h ≥ d`)** (`main.tex:447–476` `\label{012j}`, `main.tex:1331–1371`, `main.tex:1482–1516` `\label{aha12jdd}` in `arXiv:2303.07149v1`):
   - *Source statement*: For `a = kj - t` with `k ≥ 1`, `0 ≤ t ≤ j - 1`, `a ≥ 2`, `j ≥ 4`, and `h ≥ d`, the paper assumes `k + 1 - ⌈t / 2⌉ ≥ 0` to conclude that `N_{dr}(m)` is nondecreasing in `m`. In Case 2 of the proof (`main.tex:493–496`), when `r_1 = t ≥ 1`, `⌈(r_1 - t) / 2⌉ - ⌈r_1 / 2⌉ = -⌈t / 2⌉` rather than `1 - ⌈t / 2⌉`, and factoring out `a` rather than `ad` yields `N_{dr}(m + 1) - N_{dr}(m) ≥ a (h k + d - h ⌈t / 2⌉)`. (Note also a minor intermediate display typo at `main.tex:534`, where the last summand is printed with denominator `2` instead of `4` before dividing by `a` at `main.tex:564`.)
   - *Counterexamples*: `Papers.arxiv_2303_07149.erratum_one_two_j_counterexample` on `AddSubmonoid.closure {7, 15, 16, 20}` (`a = 7, j = 6, k = 2, t = 5, h = 2, d = 1`, where all standing and local conditions including `k + 1 - ⌈5 / 2⌉ = 0 ≥ 0` hold, yet `h * k + d - h * ⌈5 / 2⌉ = -1 < 0`, `aperyMin 7 5 = 40 ≠ 47`, `numericalFrobenius = 33 ≠ 40`, `numericalGenus = 19 ≠ 20`, `gapPowerSum 1 = 246 ≠ 286`, and `aperyPolynomial ℚ 7` differs from the un-repaired rational function), together with `Papers.arxiv_2303_07149.one_two_j_threshold_sharpness_witness` (`ShortThreeVar.lean`, giving `numericalFrobenius = 11` and `numericalGenus = 7`) and `Papers.arxiv_2303_07149.one_two_j_sylvesterSum_witness` (`ShortThreeVarSylvesterSum.lean`, giving `gapPowerSum 1 = 35 ≠ 50`) on `AddSubmonoid.closure {4, 9, 10, 15}` (`a = 4, j = 7, h = 2, d = 1, k = 1, t = 3`).
   - *Sharp repair and downstream results*: Requiring `0 ≤ (h : ℤ) * k + d - h * ((t + 1) / 2 : ℕ)` together with standing `a.Coprime d` restores every formula in `Papers.arxiv_2303_07149.aperyMin_closure_one_two_j`, `Papers.arxiv_2303_07149.numericalFrobenius_closure_one_two_j_eq_max`, `Papers.arxiv_2303_07149.numericalFrobenius_closure_one_two_j_eq_ite`, `Papers.arxiv_2303_07149.numericalGenus_closure_one_two_j_of_{even_even,even_odd,odd_even,odd_odd}`, `Papers.arxiv_2303_07149.aperyPolynomial_closure_one_two_j_of_{even_even,even_odd,odd_odd,odd_even}`, `Papers.arxiv_2303_07149.gapPowerSum_one_closure_one_two_j_of_{even_even,even_odd,odd_odd,odd_even}`, and the downstream Dulmage–Mendelsohn corollary `Papers.arxiv_2303_07149.numericalFrobenius_closure_one_two_{four,five,six}`.

2. **Initial-gaps progression `A = (a, ha + (K + 1)d, ..., ha + kd)`** (`main.tex:875–919` and Appendix Proposition 5 at `main.tex:1539–1551` in `arXiv:2303.07149v1`):
   - *Source statement*: Both statements assume `K ≤ (k - 1) / 2` and `a ≥ 2` without `K < a` (needed when splitting `1 ≤ r ≤ a - 1` into `1 ≤ r ≤ K` and `K + 1 ≤ r ≤ a - 1`), and Appendix Proposition 5 (`main.tex:1542–1549`) omits the leading `1 +` corresponding to `r = 0` (`x^{N_0} = 1`).
   - *Counterexamples*: `Papers.arxiv_2303_07149.erratum_initialGaps_counterexample` on `AddSubmonoid.closure {2, 5, 6, 7}` (`a = 2, h = 1, d = 1, K = 2, k = 5`, where all stated conditions hold yet `numericalFrobenius = 3 ≠ 4` and `numericalGenus = 2 ≠ 3`), and `Papers.arxiv_2303_07149.erratum_initialGaps_aperyPoly_missing_one` on `AddSubmonoid.closure {5, 16, 19, 22}` (`a = 5, h = 2, d = 3, K = 1, k = 4, q = 1, r₁ = 2`, where `aperyPolynomial ℚ 5` minus the un-repaired expression equals `1 ≠ 0`).
   - *Sharp repair and downstream results*: Adding `hKa : K < a` and restoring the leading `1 +` yields `Papers.arxiv_2303_07149.aperyMin_initialGaps`, `Papers.arxiv_2303_07149.numericalFrobenius_initialGaps`, `Papers.arxiv_2303_07149.numericalGenus_initialGaps`, `Papers.arxiv_2303_07149.aperyPolynomial_initialGaps` (covering `q = 0` as well via `zpow ((q : ℤ) - 1)`), `Papers.arxiv_2303_07149.aperyPolynomial_initialGaps_of_one_le`, the concrete deduction `Papers.arxiv_2303_07149.invariants_closure_five_sixteen_nineteen_twentyTwo`, and `Papers.arxiv_2303_07149.initialGaps_sharpness_witness` (verifying `q = 0` on `AddSubmonoid.closure {3, 5, 6, 7, 8}` and the `r₁ ≤ K` branch on `AddSubmonoid.closure {4, 6, 7, 8, 9}`).

3. **Constant term in Section 5.2 Apéry-polynomial Sylvester sum** (`main.tex:1199–1206`, line 1204 in `arXiv:2303.07149v1`):
   - *Source statement*: Line 1204 prints `s(A) = f''(1) / (2a) - ((a - 1) / (2a)) f'(1) + (a^2 - 1) / 2` with denominator `2` instead of `12` (compare Lemma `\label{LiuXin001}` at `main.tex:192`).
   - *Counterexample and repair*: `Papers.arxiv_2303_07149.erratum_aperyPoly_sylvesterSum_denom` verifies on `AddSubmonoid.closure {3, 5}` (`a = 3`) that `gapPowerSum 1 = 14` whereas `(a^2 - 1) / 2` gives `52 / 3 ≠ 14`; the repaired identity is proved in `Papers.arxiv_2303_07149.gapPowerSum_one_eq_eval_one_derivative_aperyPolynomial`.

4. **Chain-rule factor `λ^k` in Section 5.2 weighted Sylvester power sum** (`main.tex:1220–1245`, lines 1227 and 1240–1243 in `arXiv:2303.07149v1`):
   - *Source statement*: Line 1227 prints `s_μ^{(λ)}(A) = ∑_{k=0}^μ S(μ, k) g^{(k)}(λ)` without `λ^k` (from differentiating `g(λ x)`).
   - *Counterexample and repair*: `Papers.arxiv_2303_07149.erratum_weightedPowerSum_missing_lambda_pow` verifies on `AddSubmonoid.closure {3, 5}` (`μ = 1, λ = -1`) that `gapWeightedPowerSum 1 (-1) = -2` whereas omitting `(-1)^k` gives `2 ≠ -2`; the repaired identities with `w ^ k` (`lam ^ k`) are proved in `Papers.arxiv_2303_07149.gapWeightedPowerSum_eq_sum_stirlingSecond_gapPolynomial` and `Papers.arxiv_2303_07149.gapWeightedPowerSum_eq_sum_stirlingSecond_ratFunc_mul`.

## Module Map

| Module | Source Coverage | Summary |
| :--- | :--- | :--- |
| [`Papers/arxiv_2303_07149/`](Papers/arxiv_2303_07149/) | Umbrella | Publicly re-exports all nine submodules below |
| [`Reduction.lean`](Papers/arxiv_2303_07149/Reduction.lean) | Section 2 | Denumerants (`Nat.denumerant`), optimization problems `O_B(M)` (`optRepCount`, `optIntRepCount`), shift reductions, Shockley scaling, floor/ceil monotonicity |
| [`TwoVarReduction.lean`](Papers/arxiv_2303_07149/TwoVarReduction.lean) | Sections 3.1, 3.4; App. Props 1, 3 | Two-variable greedy & signed optimization; `(a, ha+d, ha+jd)`, Roberts's `(a, a+1, a+j)`, Hujter's case, `(a, ha-d, ha+d)` |
| [`ShortThreeVar.lean`](Papers/arxiv_2303_07149/ShortThreeVar.lean) | Sections 3.2, 3.3; App. Props 2, 4 | `(a, ha+d, ha+2d, ha+jd)` (repaired threshold), Dulmage–Mendelsohn `j = 4, 5, 6`, and `(a^2, ha^2+d, ha^2+ad, ha^2+(a+1)d)` |
| [`ArithmeticProgression.lean`](Papers/arxiv_2303_07149/ArithmeticProgression.lean) | Section 4 (Thms 4.1–4.2, example); App. Prop 5 | Almost arithmetic progressions `(a, ha+d, ..., ha+kd)` and initial-gaps progressions (repaired `K < a` & `1 +`), `A = (5, 16, 19, 22)` |
| [`ParityProgression.lean`](Papers/arxiv_2303_07149/ParityProgression.lean) | Section 4; App. Props 6, 7 | Odd progression `(a, ha+d, ..., ha+(2k+1)d)` and even-plus-one progression `(a, ha+d, ha+2d, ..., ha+2kd)` |
| [`ConstantTerm.lean`](Papers/arxiv_2303_07149/ConstantTerm.lean) | Section 5.1 | Exponential substitution `X ↦ e^t` (`expLaurentHom`), Elliott rational constant-term extraction |
| [`GeneratingFunctions.lean`](Papers/arxiv_2303_07149/GeneratingFunctions.lean) | Section 5.2 (lines 1182–1326) | Apéry/gap polynomial derivatives, Stirling identities (repaired `/ 12` & `λ^k`), binomial moments, Ex. 5.5 |
| [`ShortThreeVarSylvesterSum.lean`](Papers/arxiv_2303_07149/ShortThreeVarSylvesterSum.lean) | Section 5.2 (lines 1331–1371) | Repaired four-parity Sylvester sum `s(A)` theorem for `(a, ha+d, ha+2d, ha+jd)` across all four parity branches |
| [`Errata.lean`](Papers/arxiv_2303_07149/Errata.lean) | Counterexample witnesses | Compiling counterexamples on `closure {7, 15, 16, 20}`, `{2, 5, 6, 7}`, `{5, 16, 19, 22}`, and `{3, 5}` |

## Source-to-Lean Correspondence

All paper-specific declarations live inside `namespace Papers.arxiv_2303_07149`.

### Section 2: Reduction to Minimization (`Reduction.lean`)

| Source item (`main.tex`) | Lean declaration(s) | Notes |
| :--- | :--- | :--- |
| Section 1–2 setup (`d(a_0; A)`, representability) | `mem_closure_range_iff`, `Nat.denumerant`, `denumerant_eq_finset_card`, `denumerant_pos_iff`, `denumerant_eq_zero_of_notMem`, `denumerant_eq_zero_iff`, `denumerant_zero` | Canonical `Nat.denumerant` from `PaperLib` |
| Lemma `\label{LiuXin001}` (`N_r, g, n, s, s_μ`) | `aperyMin_closure_insert_eq_sInf_denumerant`, `numericalFrobenius_closure_insert_eq_sup`, `numericalGenus_closure_insert_eq_sum`, `gapPowerSum_one_closure_insert_eq_sum`, `gapPowerSum_closure_insert_eq_sum_bernoulli` | Generalized to all `μ : ℕ` |
| Proposition `\label{0201}` | `image_aperyMin_mul_eq` | Coprime scaling of Apéry residue set |
| Optimization `O_B(M)` & Lemma `\label{0202}` | `optRepCount`, `optIntRepCount`, `isLeast_aperyMin_closure_insert_shift`, `aperyMin_closure_insert_shift_eq_sInf`, `aperyMin_shift_eq_base`, `aperyMin_shift_eq_base_of_monotone`, `aperyMin_shift_eq_step_one`, `isLeast_aperyMin_closure_insert_intShift`, `aperyMin_intShift_cast_eq_min`, `aperyMin_intShift_eq_min` | Both nonnegative and signed `B` reductions |
| Theorem `\label{adb12kg}` (`\label{0401}`, Shockley) | `aperyMin_closure_insert_mul`, `numericalFrobenius_closure_insert_mul` | Holds for any coprime generator set |
| Proposition (lines 272–274) | `monotone_mul_div`, `monotone_floor_mul_div`, `monotone_ceil_mul_div` | Generalized to linearly ordered floor fields |

### Section 3 & Appendix Props 1–4: Short Sequences

| Source item (`main.tex`) | Lean declaration(s) | Notes |
| :--- | :--- | :--- |
| Sec. 3.1 Greedy Lemma (lines 290–294) | `optRepCount_one_j`, `optRepCount_one_j_eq_sub`, `optRepCount_one_j_minimizer` (`TwoVarReduction.lean`) | Holds for all `1 ≤ j` |
| Theorem `\label{111}` (Roberts) | `numericalFrobenius_closure_add_one_add_of_dvd`, `numericalFrobenius_closure_add_one_add_of_not_dvd` (`TwoVarReduction.lean`) | `j ∣ a + 1` case holds without `(a : ℤ) ≥ j^2 - 5j + 3` |
| Theorem `\label{222}` (`(a, ha+d, ha+jd)`) | `aperyMin_closure_shifted_one_j`, `aperyMin_closure_shifted_one_j_eq_add`, `numericalFrobenius_closure_shifted_one_j_{zero,one,two_le}`, `numericalGenus_closure_shifted_one_j`, `gapPowerSum_one_closure_shifted_one_j` (`TwoVarReduction.lean`) | `d ≤ h` dropped where unused |
| Corollary `\label{333}` & Hujter case | `numericalFrobenius_closure_mul_add_one_add`, `numericalFrobenius_closure_sq_add_one_add` (`TwoVarReduction.lean`) | Deduced from `\label{222}` (`t = 0`) |
| Appendix Prop 1 (`f(x)` for `(a, ha+d, ha+jd)`) | `aperyPolynomial_closure_shifted_one_j` (`TwoVarReduction.lean`) | Over any field `K` |
| Theorem `\label{012j}` (`(a, ha+d, ha+2d, ha+jd)`) | `optRepCount_one_two_j`, `aperyMin_closure_one_two_j`, `numericalFrobenius_closure_one_two_j_eq_{max,ite}`, `numericalGenus_closure_one_two_j_of_{even_even,even_odd,odd_even,odd_odd}` (`ShortThreeVar.lean`) | Repaired threshold `h*k + d - h*⌈t/2⌉ ≥ 0` + `a.Coprime d`; see [Formalization Notes](#formalization-notes) |
| Corollary `\label{012456}` (Dulmage–Mendelsohn) | `numericalFrobenius_closure_one_two_{four,five,six}` (`ShortThreeVar.lean`) | Deduced from `\label{012j}` for all `2 ≤ a` |
| Appendix Prop 2 | `aperyPolynomial_closure_one_two_j_of_{even_even,even_odd,odd_odd,odd_even}` (`ShortThreeVar.lean`) | Repaired threshold `h*k + d - h*⌈t/2⌉ ≥ 0` + `a.Coprime d` |
| Lemma `\label{1aa1}` (`O_{(1, a, a+1)}(M)`) | `optRepCount_one_a_succ` (`ShortThreeVar.lean`) | Holds for all `M : ℕ` |
| Sec. 3.3 Theorem (`a^2` shift family) & App. Prop 4 | `aperyMin_closure_sq_shift`, `numericalFrobenius_closure_sq_shift`, `numericalGenus_closure_sq_shift`, `gapPowerSum_one_closure_sq_shift`, `aperyPolynomial_closure_sq_shift_{eq_sum,ratFunc}` (`ShortThreeVar.lean`) | Holds for all `h : ℕ`, `1 < a`, `a.Coprime d` |
| Theorem `\label{wehaha}` (`(a, ha-d, ha+d)`) & App. Prop 3 | `optIntRepCount_neg_one_one`, `optIntRepCount_neg_one_one_minimizer_{nonneg,nonpos}`, `aperyMin_closure_shifted_neg_one_one*`, `numericalFrobenius_closure_shifted_neg_one_one`, `numericalGenus_closure_shifted_neg_one_one`, `gapPowerSum_{one_,}closure_shifted_neg_one_one`, `aperyPolynomial_closure_shifted_neg_one_one` (`TwoVarReduction.lean`) | Signed optimization; holds for `a.Coprime d`, `d < ha`, and all `μ : ℕ` |

### Section 4 & Appendix Props 5–7: Almost Arithmetic & Parity Sequences

| Source item (`main.tex`) | Lean declaration(s) | Notes |
| :--- | :--- | :--- |
| Theorem `\label{lsf}` (almost arithmetic progression) | `optRepCount_arithProg`, `aperyMin_arithProg`, `numericalFrobenius_arithProg`, `numericalGenus_arithProg`, `gapPowerSum_{one_,}arithProg` (`ArithmeticProgression.lean`) | Holds for all `μ : ℕ` without `k ≤ a - 1` |
| Sec. 4 Initial-gaps Theorem (lines 875–887) | `notMem_closure_initialGaps_of_le`, `optRepCount_initialGaps`, `aperyMin_initialGaps`, `numericalFrobenius_initialGaps`, `numericalGenus_initialGaps` (`ArithmeticProgression.lean`) | Repaired missing hypothesis `K < a`; see [Formalization Notes](#formalization-notes) |
| Appendix Prop 5 (`f(x)` for initial gaps) | `aperyPolynomial_initialGaps`, `aperyPolynomial_initialGaps_of_one_le` (`ArithmeticProgression.lean`) | Repaired missing `K < a` and leading `1 +`; encodes `(q - 1)` via `zpow` for all `q : ℕ` |
| Example `A = (5, 16, 19, 22)` (lines 1104–1118) | `invariants_closure_five_sixteen_nineteen_twentyTwo` (`ArithmeticProgression.lean`) | Deduced from initial-gaps formulas (`g = 33, n = 17, s = 209`) |
| Theorem `\label{13579ss1}` (odd progression) & App. Prop 7 | `optRepCount_oddProgression`, `aperyMin_oddProgression`, `numericalFrobenius_oddProgression_{even,odd}`, `numericalGenus_oddProgression`, `aperyPolynomial_oddProgression` (`ParityProgression.lean`) | App. Prop 7 holds without `d > h` |
| Theorem `\label{12468ss2}` (even-plus-one) & App. Prop 6 | `optRepCount_evenPlusOneProgression`, `aperyMin_evenPlusOneProgression`, `numericalFrobenius_evenPlusOneProgression_{even,odd}`, `numericalGenus_evenPlusOneProgression`, `aperyPolynomial_evenPlusOneProgression` (`ParityProgression.lean`) | App. Prop 6 holds without `d > h` |

### Section 5: Constant-Term Method & Generating Functions

| Source item (`main.tex`) | Lean declaration(s) | Notes |
| :--- | :--- | :--- |
| Sec. 5.1 Proposition (`E(1) = ∑ CT_t F_i(e^t)`) | `expMinusOneSeries`, `expLaurentHom`, `evalAt_one_eq_constTerm_expLaurentHom`, `evalAt_one_sum_eq_sum_constTerm_expLaurentHom` (`ConstantTerm.lean`) | Over any characteristic-zero field `K` |
| Equations `\label{tet}`, Theorem `\label{ctpolynomE}` | `exp_coeff_div_factorial`, `invOneSubExpFactor`, `single_one_div_one_sub_exp`, `coeff_invOneSubExpFactor`, `laurentPolyExpSeries`, `constTerm_expLaurentHom_div_prod_one_sub` (`ConstantTerm.lean`) | Symbolic Elliott-rational constant term via Bernoulli coefficients |
| Sec. 5.2 Theorem (lines 1190–1206) | `sum_aperyMin_pow_eq_sum_stirlingSecond`, `numericalFrobenius_eq_natDegree_aperyPolynomial`, `numericalGenus_eq_eval_one_derivative_aperyPolynomial`, `gapPowerSum_one_eq_eval_one_derivative_aperyPolynomial` (`GeneratingFunctions.lean`) | Repaired `(a^2 - 1) / 2` to `(a^2 - 1) / 12` in `s(A)`; see [Formalization Notes](#formalization-notes) |
| Theorem `\label{gnsssmula}` & binomial moment (lines 1220–1251) | `numericalFrobenius_eq_natDegree_gapPolynomial`, `numericalGenus_eq_evalAt_constTerm_gapPolynomial`, `gapPowerSum_one_eq_evalAt_constTerm_derivation`, `gapPowerSum_eq_sum_stirlingSecond_{evalAt,constTerm}`, `gapWeightedPowerSum_eq_sum_stirlingSecond_{gapPolynomial,ratFunc_mul}`, `iterate_derivation_gapPolynomial_ratFunc`, `gapBinomialMoment_eq_evalAt_constTerm_derivation` (`GeneratingFunctions.lean`) | Repaired missing `λ^k` factor in `s_μ^{(λ)}(A)` |
| Sec. 5.2 Example (lines 1254–1326) | `aperyPolynomial_arithProg_ratFunc`, `arithProgDerivTerm`, `arithProgDerivTerm_def`, `derivation_aperyPolynomial_arithProg_eq_sum`, `constTerm_expLaurentHom_arithProgDerivTerm₁`, `evalAt_one_derivation_aperyPolynomial_arithProg` (`GeneratingFunctions.lean`) | Eight-term derivative and constant-term evaluation |
| Sec. 5.2 Theorem (lines 1331–1371, four-case `s(A)`) | `gapPowerSum_one_closure_one_two_j_of_{even_even,even_odd,odd_odd,odd_even}` (`ShortThreeVarSylvesterSum.lean`) | Inherits repaired `h*k + d - h*⌈t/2⌉ ≥ 0` + `a.Coprime d` |

## Building and Checking

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2303_07149'
```
