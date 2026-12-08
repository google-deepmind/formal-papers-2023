# Lean 4 Formalization of `arXiv:2311.11005v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Xueliang Li and Yuan Si, *Rainbow and Gallai--Rado numbers involving binary function equations* (`arXiv:2311.11005v2`, `2024-05-24`; `main.tex`).

## Scope

- All definitions, constructions, algorithms, cited preliminaries, theorems, corollaries, examples, observations, and remarks from `main.tex` are formalized inside `namespace Papers.arxiv_2311_11005` (`Papers/arxiv_2311_11005/`).
- Every theorem is proved strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), reusing canonical `Mathlib` graph/copy APIs (`SimpleGraph.TopEdgeLabeling`, `SimpleGraph.Copy`) and `PaperLib` combinatorics modules (`PaperLib.Combinatorics.Ramsey.PartitionRegular` for Rado's theorem and `PaperLib.Combinatorics.Additive.SumFree` for Schur's theorem).
- Four source statement discrepancies (three boundary cases `(a, b) = (1, 0)` / `f(1) = 1` / `y = x` where an exact `k`-coloring requires `N ≥ k`, and the repeated-variable vs. distinct-ordered-variable issue in Section 4's multivariate linear theorem) are documented in `## Formalization Notes`, refuted by public `sorry`-free counterexample theorems under standard Lean axioms, and paired with sharp amended theorems (plus the recovered distinct-variable antitone theorem).

## Formalization Notes

All compiled references below cite `main.tex` (`arXiv:2311.11005v2`, `2024-05-24`). All counterexample theorems and amended results in `namespace Papers.arxiv_2311_11005` are proved without `sorry` strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Boundary Case `(a, b) = (1, 0)` in `rb([n], y = ax + b)` and Monochromatic Parameters (`main.tex:214–219`, `271–276`)

- **Compiled claim**: Theorem 3.1 (`main.tex:214–219`) states that for all integers `a ≥ 1`, `b ≥ 0`, and `n ≥ a + b`,
  $$\operatorname{rb}([n], y = ax + b) = n - \lfloor (n - b) / a \rfloor + 1,$$
  and Example 2 (`main.tex:271–276`) states that `μ = ⌊(n - b) / a⌋` is the corresponding monochromatic parameter.
- **Note**: When `(a, b) = (1, 0)`, the equation is `y = x`. Any solution `(x, x)` has `χ(x) = χ(x)`, so no coloring of `[n]` contains a rainbow solution of `y = x`; consequently neither `rb([n], y = x)` nor `μ` exists (furthermore, `n - ⌊n / 1⌋ = 0 < 1` violates the `μ ≤ n - 1` / `1 ≤ n - μ` requirement of Definition 3.2).
- **Formal refutations (`RainbowNumbers.lean`)**:
  - `Papers.arxiv_2311_11005.not_hasRainbowNumber_linearBinEq_one_zero`
  - `Papers.arxiv_2311_11005.rainbowNumber_linearBinEq_one_zero`
  - `Papers.arxiv_2311_11005.thm_rainbowNumber_linearBinEq_literal_false`
  - `Papers.arxiv_2311_11005.not_isMonoParam_linearBinFun_one_zero`
  - `Papers.arxiv_2311_11005.not_exists_isMonoParam_linearBinFun_one_zero`
- **Amended theorems**: Adding the missing condition `(a, b) ≠ (1, 0)` (equivalently `2 ≤ a + b`), `Papers.arxiv_2311_11005.rainbowNumber_linearBinEq` and `Papers.arxiv_2311_11005.isMonoParam_linearBinFun` establish the exact formulas.

### 2. Repeated Variables and Small-Target Bound in `GR_b(y = x + b : y = ∑ a_i x_i + c)` (`main.tex:364–416`)

- **Compiled claim**: Theorem 4.5 (`main.tex:364–370`) states that for all `a_i ≥ 1` (`i ∈ [t]`), `t ≥ 1`, `b ≥ 2`, and `c ≥ 0`, whenever `λ_min = min { λ ∈ [b] : ∑_{i=1}^t a_i λ + c - λ ≡ 0 (mod b) }` exists,
  $$\operatorname{GR}_b\left(y = x + b : y = \sum_{i=1}^t a_i x_i + c\right) = \sum_{i=1}^t (\lambda_{\min} + (i - 1)b) a_i + c.$$
- **Discrepancies**:
  1. *Repeated variables*: Under the standard Rado/Gallai--Rado solution definition (as in Schur's and Rado's theorems in Section 1, where e.g. `1 + 1 = 2` solves `x + y = z`), the variables `x_1, …, x_t` need not be pairwise distinct. Setting `x_1 = … = x_t = λ_min` yields a monochromatic solution in `[λ_min · ∑ a_i + c]`, which is strictly smaller than `∑_{i=1}^t (λ_min + (i - 1)b) a_i + c` for every `t ≥ 2` (for instance, for `t = 2`, `a = (1, 1)`, `b = 2`, `c = 0`, we have `λ_min = 2`, the paper's formula gives `2 + 4 = 6`, yet `GR_2(y = x + 2 : y = x_1 + x_2) = 4` since `(2, 2; 4)` is monochromatic).
  2. *Exact `b`-colorability floor*: When `t = 1`, `a_1 = 1`, and `c = 0` (`y = x`), we have `λ_min = 1` and `λ_min · a_1 + c = 1`, whereas an exact `b`-coloring of `[N]` requires `N ≥ b`; the true threshold is `b` (matching `GR_b(y = x + b : y = x) = R_b(y = x) = b`).
- **Formal refutations (`GallaiRadoLinear.lean`)**:
  - `Papers.arxiv_2311_11005.refute_linearSumEq_formula_schur` (`t = 2, a = ![1, 1], b = 2, c = 0`: `GR_2 = 4 ≠ 6`)
  - `Papers.arxiv_2311_11005.refute_linearSumEq_formula_id` (`t = 1, a = ![1], b = 2, c = 0`: `GR_2 = 2 ≠ 1`)
  - `Papers.arxiv_2311_11005.gallaiRadoNumber_linearSumEq_lt_paper_formula` (strict inequality `<` for all `t ≥ 2`, `a : Fin t → ℕ+`, `b ≥ 2`, `c ≥ 0` with `(validLinearRes a b c).Nonempty`)
- **Amended and recovered theorems**:
  - Exact value for `linearSumEq`: `Papers.arxiv_2311_11005.gallaiRadoNumber_shiftEq_linearSumEq` proves `GR_b(y = x + b : y = ∑ a_i x_i + c) = max b (λ_min · ∑ a_i + c)`, with case splits `gallaiRadoNumber_shiftEq_linearSumEq_of_triv` (`= b`) and `gallaiRadoNumber_shiftEq_linearSumEq_of_nontriv` (`= λ_min · ∑ a_i + c > b`).
  - Recovery of the paper's formula: under pairwise distinct variables (`linearSumDistinctEq`), antitone coefficients (`Antitone a`, matching `x_i = λ_min + (i - 1)b` with largest coefficient on smallest `x_i`), and `t ≥ 2 ∨ a_0 ≠ 1 ∨ c ≠ 0`, `Papers.arxiv_2311_11005.gallaiRadoNumber_shiftEq_linearSumDistinctEq` proves the exact formula `∑_{i=1}^t (λ_min + (i - 1)b) a_i + c`.

### 3. Boundary Case `(a, b) = (1, 0)` in `GR_2(y = x + 2 : y = a x^c + b)` (`main.tex:420–430`)

- **Compiled claim**: In the opposite-parity branch of Theorem 4.6 (`main.tex:420–430`, `a ≥ 1`, `b ≥ 0`, `c ≥ 2`), the paper writes `GR_2(y = x + 2 : y = a x^c + b) = a + b`.
- **Note**: When `(a, b) = (1, 0)`, `a = 1` and `b = 0` have different parity (`a + b = 1`), yet any exact `2`-coloring of `[N]` requires `N ≥ 2` (since no exact `2`-coloring exists on `[1]`), and every coloring of `[2]` contains the monochromatic solution `(1, 1)` of `y = x^c`. Thus `GR_2(y = x + 2 : y = x^c) = 2 ≠ 1 + 0`.
- **Formal refutations (`GallaiRadoNonlinear.lean`)**:
  - `Papers.arxiv_2311_11005.refute_powerBinEq_one_zero`
  - `Papers.arxiv_2311_11005.not_forall_gallaiRadoNumber_powerBinEq_diff_parity`
- **Amended theorems**: `Papers.arxiv_2311_11005.gallaiRadoNumber_powerBinEq_diff_parity` proves the exact formula `max 2 (a + b)`, and `gallaiRadoNumber_powerBinEq_diff_parity_of_two_le` recovers `a + b` whenever `2 ≤ a + b` (equivalently `(a, b) ≠ (1, 0)`).

### 4. Boundary Case `f(1) = 1` in `GR_b(y = x + b : y = f(x))` (`main.tex:457–468`)

- **Compiled claim**: Theorem 4.7 (`main.tex:457–463`) states that for every strictly monotonically increasing `f : ℕ+ → ℕ+` and integer `b ≥ 2`, when `x_min = min { x ∈ ℕ+ : b ∣ (f(x) - x) }` exists, `GR_b(y = x + b : y = f(x)) = f(x_min)`.
- **Note**: When `f(1) = 1` (for example, `f(x) = x^2` or `f(x) = x`), `x_min = 1` satisfies `f(x_min) = 1 < b`, whereas Definition 1.8 (`main.tex:134–136`) requires an exact `b`-coloring of `[N]`, forcing `N ≥ b`. On `[b]`, `(1, 1)` is already a monochromatic solution of `y = f(x)`, so `GR_b(y = x + b : y = f(x)) = b ≠ 1`.
- **Formal refutations (`GallaiRadoNonlinear.lean`)**:
  - `Papers.arxiv_2311_11005.gallaiRadoNumber_shiftEq_binFunEq_of_map_one`
  - `Papers.arxiv_2311_11005.refute_binFunEq_fixed_one` (instantiated on `f(x) = x^2` for all `b ≥ 2`)
  - `Papers.arxiv_2311_11005.not_forall_gallaiRadoNumber_shiftEq_binFunEq`
- **Amended theorems**: `Papers.arxiv_2311_11005.gallaiRadoNumber_shiftEq_binFunEq` proves `max b (f x_min)`, and `gallaiRadoNumber_shiftEq_binFunEq_of_two_le` recovers the stated value `f(x_min)` under `2 ≤ f(1)` (which forces `b + 1 ≤ f(x_min)`).

### Minor Prose Typographical Notes

- At `main.tex:465`, in the proof of Theorem 4.7 (`GR_b(y = x + b : y = f(x))`), the source twice writes `y = ax^c + b` where `y = f(x)` is intended.

## Source & Attribution

- **Title**: *Rainbow and Gallai-Rado numbers involving binary function equations*
- **Author(s)**: Xueliang Li, Yuan Si
- **Copyright**: Copyright © 2023 Xueliang Li, Yuan Si (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.11005 (`arXiv:2311.11005v2`, updated `2024-05-24`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2311_11005/`](Papers/arxiv_2311_11005/) | Root export importing all seven paper modules |
| [`Defs.lean`](Papers/arxiv_2311_11005/Defs.lean) | Positive intervals `IccOne n` (`[n]`), exact coloring refinements, `HasMonoSol`, `HasRainbowSol`, `HasMonoSolInf`, `HasRainbowSolInf`, and canonical equations |
| [`RadoDefs.lean`](Papers/arxiv_2311_11005/RadoDefs.lean) | Section 1 regularity, `schur_theorem`, `rado_theorem`, Rado, graph rainbow, Gallai--Ramsey, equation rainbow, and Gallai--Rado numbers & observations |
| [`LambdaClasses.lean`](Papers/arxiv_2311_11005/LambdaClasses.lean) | Strict-monotonicity bounds on `ℕ+`, $\lambda$-classes `lambdaClassInf` / `lambdaClassFin`, linear recurrence over `ℚ`, and the colored structure theorem |
| [`ColoredStructure.lean`](Papers/arxiv_2311_11005/ColoredStructure.lean) | Maximal rainbow-free coloring `maxColoring`, `maxColorCount_linearBinFun`, and shift specialization `y = x + b` |
| [`RainbowNumbers.lean`](Papers/arxiv_2311_11005/RainbowNumbers.lean) | Section 3: Algorithm 1 (`alg1Coloring`), repaired `rb([n], y = ax + b)`, monochromatic parameters `IsMonoParam`, and Algorithm 2 (`alg2Param`, `alg2ParamFromTwo`) |
| [`GallaiRadoLinear.lean`](Papers/arxiv_2311_11005/GallaiRadoLinear.lean) | Section 4 linear results: `not_hasRadoNumber_of_not_isKRegular`, `not_hasRadoNumber_linearBinEq`, `gallaiRadoNumber_id_eq_radoNumber`, `gallaiRadoNumber_shiftEq_of_ge`, repaired `GR_b(y = x + b : y = ∑ a_i x_i + c)`, distinct-variable antitone variant, and counterexamples |
| [`GallaiRadoNonlinear.lean`](Papers/arxiv_2311_11005/GallaiRadoNonlinear.lean) | Section 4 nonlinear results: `GR_2(y = x + 2 : y = a x^c + b)`, `GR_b(y = x + b : y = f(x))`, boundary repairs, refutations, and joint non-vacuity checks |

## Source Correspondence

| Source item (`main.tex`) | Lean declaration(s) | Status / Notes |
|:--- |:--- |:--- |
| `[n]`, exact colorings, `HasMonoSol`, `HasRainbowSol`, equations (`lines 64, 72, 82, 365, 423`) | `IccOne`, `exists_refine_exact_coloring`, `HasMonoSol`, `HasRainbowSol`, `binFunEq`, `linearBinEq`, `shiftEq`, `powerBinEq`, `linearSumEq`, `linearSumDistinctEq` | `Defs.lean` |
| Theorem 1.1: Schur's theorem (`lines 71–73`) | `schur_theorem`, `isRegular_schurEq` | `RadoDefs.lean`; proved via `PaperLib.Combinatorics.Additive.SumFree` |
| Theorem 1.2: Rado's theorem (`lines 81–83`) | `rado_theorem` | `RadoDefs.lean`; explicit `I.Nonempty` and `∀ i, a i ≠ 0` hypotheses via `PaperLib.Combinatorics.Ramsey.PartitionRegular` |
| Definitions 1.3–1.8 & Observations 1–3: Regularity, Rado, graph rainbow, equation rainbow, Gallai--Ramsey, Gallai--Rado defs & observations (`lines 87–142`) | `IsKRegular`, `IsRegular`, `radoNumber`, `graphRainbowNumber`, `rainbowNumber`, `gallaiRamseyNumber`, `gallaiRadoNumber`, threshold & bound criteria | `RadoDefs.lean` |
| Definition 2.1: $\lambda$-classes (`lines 156–158`) | `lambdaClassInf`, `lambdaClassFin`, `IsMonoLambdaClass`, `IsMonoLambdaClassInf` | `LambdaClasses.lean` |
| Lemma 2.2: Linear recurrence lemma (`lines 160–174`) | `linearRecurrenceSeq_rat_formula`, `iterate_linearBinFun_rat` | `LambdaClasses.lean` |
| Example 1: `y = ax + b` $\lambda$-class (`lines 178–183`) | `mem_lambdaClassFin_linear_iff` | `LambdaClasses.lean` |
| Theorem 2.3: Colored structure theorem (`lines 187–195`) | `no_rainbowSol_binFunEq_iff_lambdaClassFin`, `no_rainbowSolInf_binFunEq_iff_lambdaClassInf` | `LambdaClasses.lean` |
| Definition 2.4: Maximal coloring definition (`lines 199–203`) | `IsMaxColorStructure`, `maxColoring`, `maxColoring_surjective`, `maxColoring_no_rainbowSol`, `card_le_maxColorCount_of_no_rainbowSol` | `ColoredStructure.lean` |
| Corollary 2.5: Shift colored structure corollary (`lines 206–208`) | `no_rainbowSol_shiftEq_b_colors_iff`, `injective_of_no_rainbowSol_shiftEq`, `same_color_iff_mod_eq_of_no_rainbowSol_shiftEq`, `no_rainbowSolInf_shiftEq_b_colors_iff` | `ColoredStructure.lean` |
| Algorithm 1 & Theorem 3.1: `rb([n], y = ax + b)` (`lines 214–260`, `472`) | `alg1Coloring`, `alg1ColorCount_eq`, `rainbowNumber_linearBinEq`, `rainbowNumber_shiftEq`, `not_hasRainbowNumber_linearBinEq_one_zero`, `thm_rainbowNumber_linearBinEq_literal_false` | `RainbowNumbers.lean`; repaired for `(a, b) ≠ (1, 0)` (see `## Formalization Notes`) |
| Definition 3.2 & Example 2: Monochromatic parameter (`lines 265–276`) | `IsMonoParam`, `IsMonoParam.unique`, `isMonoParam_linearBinFun`, `not_isMonoParam_linearBinFun_one_zero` | `RainbowNumbers.lean`; repaired for `(a, b) ≠ (1, 0)` (see `## Formalization Notes`) |
| Observation 4: `rb([n], y = f(x)) = n - μ + 1` (`lines 280–285`) | `rainbowNumber_eq_of_isMonoParam` | `RainbowNumbers.lean` |
| Algorithm 2 & Remark 1 (`lines 289–321`) | `no_fixed_point_of_two_le_f_one`, `alg2Param`, `alg2Param_eq`, `alg2Param_isMonoParam`, `alg2ParamFromTwo`, `alg2ParamFromTwo_eq`, `alg2ParamFromTwo_isMonoParam`, `rainbowNumber_eq_sub_alg2Param`, `rainbowNumber_eq_sub_alg2ParamFromTwo` | `RainbowNumbers.lean` |
| Lemma 4.1: non-regularity inheritance (`lines 327–332`) | `not_isKRegular_of_le`, `not_hasRadoNumber_of_not_isKRegular` | `GallaiRadoLinear.lean` |
| Theorem 4.2: Nonexistence of `R_k(y = ax + b)` (`lines 334–344`) | `not_isKRegular_two_linearBinEq`, `not_hasRadoNumber_linearBinEq` | `GallaiRadoLinear.lean` |
| Theorem 4.3: `GR_k(y = x : E) = R_k(E)` (`lines 347–352`) | `hasGallaiRadoNumber_id_iff_hasRadoNumber`, `gallaiRadoNumber_id_eq_radoNumber` | `GallaiRadoLinear.lean` |
| Theorem 4.4: `GR_k(y = x + b : E) = k` for `k ≥ b + 1` (`lines 355–360`) | `forall_hasRainbowSol_shiftEq_of_ge`, `gallaiRadoNumber_shiftEq_of_ge` | `GallaiRadoLinear.lean` |
| Theorem 4.5: `GR_b(y = x + b : y = ∑ a_i x_i + c)` (`lines 364–416`) | `validLinearRes`, `minValidLinearRes`, `not_hasGallaiRadoNumber_shiftEq_linearSumEq`, `gallaiRadoNumber_shiftEq_linearSumEq`, `gallaiRadoNumber_shiftEq_linearSumDistinctEq`, `witness_linearSumDistinctEq_schur`, `witness_not_hasGallaiRadoNumber_linearSumEq`, `refute_linearSumEq_formula_schur`, `refute_linearSumEq_formula_id`, `gallaiRadoNumber_linearSumEq_lt_paper_formula` | `GallaiRadoLinear.lean`; repaired & distinct-antitone recovery (see `## Formalization Notes`) |
| Theorem 4.6: `GR_2(y = x + 2 : y = a x^c + b)` (`lines 420–453`) | `not_hasGallaiRadoNumber_powerBinEq_odd_odd`, `gallaiRadoNumber_powerBinEq_diff_parity`, `gallaiRadoNumber_powerBinEq_even_even`, `refute_powerBinEq_one_zero` | `GallaiRadoNonlinear.lean`; repaired at `(a, b) = (1, 0)` (see `## Formalization Notes`) |
| Theorem 4.7: `GR_b(y = x + b : y = f(x))` (`lines 457–468`) | `leastDivPreimage`, `not_hasGallaiRadoNumber_shiftEq_binFunEq`, `gallaiRadoNumber_shiftEq_binFunEq`, `gallaiRadoNumber_shiftEq_binFunEq_of_two_le`, `refute_binFunEq_fixed_one` | `GallaiRadoNonlinear.lean`; repaired at `f(1) = 1` (see `## Formalization Notes`) |
