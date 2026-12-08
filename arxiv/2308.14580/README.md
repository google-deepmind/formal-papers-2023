# Formalization of `arXiv:2308.14580`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system) of:

> Ritik Jain, Han-Bom Moon, and Peter Wu, *Distribution of the number of zeros of polynomials over a finite field*, `arXiv:2308.14580` (`Probability_distribution.tex`).

## Formalization Notes

All formalizations are verified against `Probability_distribution.tex` (`arXiv:2308.14580` / *Involve* 18 (2025) 707–718). Each statement discrepancy found during formalization is documented below with its exact source location, counterexample explanation, compiling Lean disproof, and amended Lean theorem.

### Note 1: Denominator `q ^ k` instead of `q ^ d` in Leont'ev's generating function

1. **Source location**: `Probability_distribution.tex`, `\label{eqn:Leontevgenerating}` (line 281).
2. **Counterexample**:
   - Line 281 writes `\sum_{k \ge 0} \frac{B_{d,q,k}}{q^k} t^k = \sum_{i=0}^d \frac{\binom{q}{i}}{q^i} (t - 1)^i`, whereas lines 317–319 of the paper itself use denominator `q^d` / `q^e`. Over `F = ZMod 2` (`q = 2`) with `d = 2` and `t = 1`, the monic degree-2 polynomials are `x^2 + x + 1` (0 roots), `x^2` and `(x + 1)^2` (1 root each), and `x(x + 1)` (2 roots), giving `B_{2,2,0} = 1, B_{2,2,1} = 2, B_{2,2,2} = 1`. With denominator `q^k`, the LHS is `1/1 + 2/2 + 1/4 = 9/4 ≠ 1 =` RHS.
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2308_14580.leontev_denom_pow_root_disproof` (`Papers/arxiv_2308_14580/Leontev.lean`).
4. **Amended Lean theorems**:
   - `Papers.arxiv_2308_14580.sum_monicRootCount_div_pow`, `Papers.arxiv_2308_14580.sum_monicRootCount_range_card_div_pow`, and `Papers.arxiv_2308_14580.tsum_monicRootCount_div_pow` (`Papers/arxiv_2308_14580/Leontev.lean`), proved directly under standard Lean axioms with denominator `(Fintype.card F : ℝ) ^ d`.

---

### Note 2: Missing `1 ≤ d` condition in the univariate variance formula

1. **Source location**: `Probability_distribution.tex`, `\label{cor:meanandvar}` (line 339).
2. **Counterexample**:
   - Under the paper's standing assumption `d ≥ 0` (lines 157 and 202, with line 277 explicitly dropping `d ≥ q - 1`), `\label{cor:meanandvar}` (line 339) states `V(X_{1,d}) = 1 - 1 / q` without requiring `1 ≤ d`. At `d = 0`, `f ∈ \FF_q[x]_0` is a constant `c`, having `q` roots if `c = 0` (probability `1/q`) and `0` roots otherwise, so `V(X_{1,0}) = q - 1 ≠ 1 - 1 / q` for every finite field `F` (`q ≥ 2`). Over `ZMod 2`, `V = 1 ≠ 1 / 2`.
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2308_14580.variance_rootCount_degreeLE_zero_ne` and `Papers.arxiv_2308_14580.variance_rootCount_degreeLE_zero_zmod_two` (`Papers/arxiv_2308_14580/SingleVar.lean`).
4. **Amended Lean theorems**:
   - `Papers.arxiv_2308_14580.variance_rootCount_degreeLE` and `Papers.arxiv_2308_14580.variance_evalZeroCount_restrictDegree_fin_one` (`Papers/arxiv_2308_14580/SingleVar.lean`, carrying `(hd : 1 ≤ d)`), together with `Papers.arxiv_2308_14580.variance_rootCount_degreeLE_zero` (`= q - 1`).

---

### Note 3: Literal divisibility condition in `\label{lem:interpolation1}`

1. **Source location**: `Probability_distribution.tex`, `\label{lem:interpolation1}` (lines 411–417, 424).
2. **Counterexample**:
   - Line 416 requires "`h_i` is not a multiple of `(x_j^q - x_j)` for `j < i`". For `n = 2`, `F = ZMod 2`, and `f = 0`, `\eqref{eqn:interpolation}` reduces to `(x_0^2 - x_0) h_0 + (x_1^2 - x_1) h_1 = 0`, which forces `(x_0^2 - x_0) ∣ h_1` (since `x_0^2 - x_0` and `x_1^2 - x_1` are coprime, and `0` is a multiple of every polynomial). Line 424 also has slips `x_i^p - x_i` (for `x_i^q - x_i`) and "`h_i` divides `x_j^q - x_j`" (reversed divisibility).
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2308_14580.not_exists_interpolation_fin_two_zmod_two` (`Papers/arxiv_2308_14580/Interpolation.lean`).
4. **Amended Lean theorems**:
   - `Papers.arxiv_2308_14580.eq_sum_lagrange_mul_liftCastSucc_add_sum_mul` (`Papers/arxiv_2308_14580/Interpolation.lean`) and `Papers.arxiv_2308_14580.existsUnique_restrictDegree_add_sum_mul` (`Papers/arxiv_2308_14580/EuclideanReduction.lean`), replacing the non-divisibility condition with the sharp partial-degree condition `∀ i j, j < i → (h i).degreeOf j < Fintype.card F`.

---

### Note 4: Dimension binomial, `d = 0` ratio limit, and variable count in Section 5 remarks

1. **Source location**: `Probability_distribution.tex`, lines 542 and 544–547 (preceding `\label{que:projective}`).
2. **Counterexamples**:
   - Line 542 writes `\binom{n+d-1}{d} / (d+1)^n` for the dimension ratio of `\FF_q[x_1, \dots, x_n]_d` to `\FF_q[x_1, \dots, x_n]_{(d,\dots,d)}` and states it approaches `0` as `n → ∞`. The true dimension of `restrictTotalDegree (Fin n) F d` is `\binom{n+d}{d}` (whereas `\binom{n+d-1}{d}` is the homogeneous dimension; at `n = 1, d = 1`, `2 ≠ 1`), and convergence to `0` requires `1 ≤ d` (at `d = 0`, the ratio is identically `1`).
   - Line 544 writes `n` variables `\FF_q[x_1,\dots,x_n]_d^h`, whereas line 547's exact expectation formula uses `q^{n+1} - 1` and `\binom{n+d}{d}`, matching `n + 1` variables (`ℙ^n`) and nonzero homogeneous polynomials (for `1` variable, `d = 1`, and `ZMod 2`, the projective expectation is `0`, whereas the line 547 formula at `n = 1` evaluates to `1`).
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2308_14580.finrank_restrictTotalDegree_ne_choose_sub_one` (`Papers/arxiv_2308_14580/ProjectiveMean.lean`).
   - `Papers.arxiv_2308_14580.not_tendsto_finrank_restrictTotalDegree_div_restrictDegree_zero` (`Papers/arxiv_2308_14580/ProjectiveMean.lean`).
   - `Papers.arxiv_2308_14580.expectation_projectiveZeroCount_fin_one_ne_succ_formula` (`Papers/arxiv_2308_14580/ProjectiveMean.lean`).
4. **Amended Lean theorems**:
   - `Papers.arxiv_2308_14580.tendsto_finrank_restrictTotalDegree_div_restrictDegree` and `Papers.arxiv_2308_14580.tendsto_card_restrictTotalDegree_div_restrictDegree` (`Papers/arxiv_2308_14580/ProjectiveMean.lean`, carrying `1 ≤ d`).
   - `Papers.arxiv_2308_14580.expectation_projectiveZeroCount_nonzeroHomogeneous_succ` and `Papers.arxiv_2308_14580.expectation_projectiveZeroCount_projectivization_succ` (`Papers/arxiv_2308_14580/ProjectiveMean.lean`).

---

### Note 5: Missing `k ≥ 2` hypothesis in the prime-power divisibility Observation

1. **Source location**: `Probability_distribution.tex`, Observation (lines 601–603, immediately following `"For n ≥ 1 variables"` on line 599).
2. **Counterexample**:
   - Under `n ≥ 1` (line 599), the Observation states that for `m = p^k`, `P(K_{n,d}^m = β) ≠ 0` only when `p^{n-1} ∣ β`, without requiring `k ≥ 2`. For `k = 1` (`p = 2, m = 2`), `n = 2`, `d = 1`, the polynomial `f(x_0, x_1) = x_0 x_1 ∈ \FF_2[x_0, x_1]_{(1,1)}` vanishes at `(0,0), (0,1), (1,0)` and hence has `3` zeros, so `P(K_{2,1}^2 = 3) > 0` while `2^{2-1} = 2 ∤ 3`. (Similarly at `k = 0`, `m = 1`, `K_{n,d}^1 = 1` deterministically, and `p^{n-1} ∤ 1` when `n ≥ 2`.)
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2308_14580.observation_prime_power_k_one_disproof` (`Papers/arxiv_2308_14580/PrimePowerZeros.lean`).
4. **Amended Lean theorems**:
   - `Papers.arxiv_2308_14580.dvd_evalZeroCount_zmod_prime_pow`, `Papers.arxiv_2308_14580.probReal_evalZeroCount_zmod_pow_eq_zero_of_not_dvd`, and `Papers.arxiv_2308_14580.probReal_evalZeroCount_zmod_pow_ne_zero_imp_dvd` (`Papers/arxiv_2308_14580/PrimePowerZeros.lean`), carrying `(hk : 2 ≤ k)` and `(hn : 1 ≤ n)`.

## Source & Attribution

- **Title**: *Distribution of the number of zeros of polynomials over a finite field*
- **Author(s)**: Ritik Jain, Han-Bom Moon, Peter Wu
- **Copyright**: Copyright © 2023 Ritik Jain, Han-Bom Moon, Peter Wu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.14580 (`arXiv:2308.14580v1`); DOI: https://doi.org/10.2140/involve.2025.18.707; Involve 18 (2025) 707-718 (Rank #128)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Formalizes all definitions, lemmas, propositions, theorems, corollaries, and formalizable Section 5 remarks, conjectures, and observations (`\label{conj: squarefree}`, Observation at lines 601–603, and the `\label{que:projective}` expectation) in `Probability_distribution.tex` (Sections 1–5, lines 149–609), along with cited external identities such as `\label{eqn:Leontevgenerating}` (Leont'ev 2006). Open questions without closed formulas (`\label{que:totaldegree}`, the PGF of projective hypersurfaces in `\label{que:projective}`, PGFs in `\label{que:squarefree}` and `\label{que:primepower}`, and $p$-adic integral roots `\label{que:p-adic}`) and the external $\mathbb{Z}[x]$ reference (`\cite{BSK20}`) lie outside the formalizable theorem/conjecture claims.

## Module Structure

Umbrella entrypoint: `Papers/arxiv_2308_14580/` (`Papers.arxiv_2308_14580`). All declarations reside strictly inside `namespace Papers.arxiv_2308_14580`.

1. **`Papers/arxiv_2308_14580/Samples.lean`**:
   - Scoped discrete measurable-space and finiteness instances (`FiniteFieldPolyZeros`) for `MvPolynomial.restrictDegree`, `MvPolynomial.restrictTotalDegree`, `MvPolynomial.homogeneousSubmodule`, `Polynomial.degreeLT`, `Polynomial.degreeLE`, and `Projectivization`.
   - Linear equivalences, inclusions, and exact cardinalities (`restrictDegreeLinearEquiv`, `card_restrictDegree`, `card_restrictTotalDegree`, `restrictTotalDegree_le_restrictDegree`, `restrictTotalDegree_fin_one_eq_restrictDegree`, `card_homogeneousSubmodule`, `restrictDegreeFinOneLinearEquiv`, `degreeLELinearEquiv`, `card_degreeLE`).
   - Canonical zero/root counters (`evalZeroCount`, `rootCount`, `evalZeroCount_uniqueAlgEquiv`).
2. **`Papers/arxiv_2308_14580/UniformMoments.lean`**:
   - Finite discrete uniform probabilities (`uniformOn_univ_real`, `uniformOn_univ_eq_card_div`), equivalence transport (`identDistrib_of_equiv_uniformOn_univ`), uniform averages (`expectation_natCast_uniformOn_univ`), and double counting (`expectation_card_fiber_uniformOn_univ`).
   - Additive-homomorphism fiber laws (`uniformOn_univ_preimage_singleton_addMonoidHom`, `uniformOn_univ_ker_addMonoidHom`, `uniformOn_map_surjective_addMonoidHom`), finite product uniform measures (`uniformOn_univ_pi_eq_measurePi`), and finite/series PGF derivative formulas (`expectation_natCast_eq_deriv_pgf_one`, `variance_natCast_eq_deriv_pgf`).
3. **`Papers/arxiv_2308_14580/AffineMean.lean`** (Section 2):
   - Surjective evaluation homomorphisms (`restrictDegreeEvalHom`, `restrictTotalDegreeEvalHom`), incidence variety cardinalities (`card_incidence_restrictDegree`, `card_incidence_restrictTotalDegree`), affine mean `q ^ ((n : ℤ) - 1)` (`q ^ (n - 1)` for `1 ≤ n`) for both partial- and total-degree spaces, `d → ∞` limits, and a `GaloisField 2 2` / `ZMod 3` witness.
4. **`Papers/arxiv_2308_14580/Leontev.lean`** (Section 3, lines 279–299):
   - Monic root counts (`monicRootCount`), bounded-degree root counts (`boundedDegreeRootCount`), proof under standard Lean axioms of Leont'ev's generating function (`sum_monicRootCount_div_pow`, `sum_monicRootCount_range_card_div_pow`, `tsum_monicRootCount_div_pow`), `q ^ k` typo disproof (`leontev_denom_pow_root_disproof`), and monic-layer decomposition (`\label{lem:cdqk}`: `boundedDegreeRootCount_eq_ite`).
5. **`Papers/arxiv_2308_14580/EuclideanReduction.lean`** (Section 4, lines 395–417):
   - Zero-function ideal (`zeroFunctionIdeal`, `mem_zeroFunctionIdeal_iff_forall_eval_eq_zero`), last-variable specialization (`evalLastAlgHom`) and prefix embedding (`liftCastSuccAlgHom`), `eq_zero_of_eval_eq_zero_restrictDegree`, and canonical Euclidean reduction (`existsUnique_restrictDegree_add_sum_mul`).
6. **`Papers/arxiv_2308_14580/ProjectiveMean.lean`** (Section 5, line 542 & `\label{que:projective}`):
   - Nonzero homogeneous and projective cardinalities (`card_nonzeroHomogeneous`, `card_projectivization_fin`), exact projective zero-count expectation (`expectation_projectiveZeroCount_nonzeroHomogeneous_succ`, `expectation_projectiveZeroCount_projectivization_succ`), `d → ∞` vs `q → ∞` asymptotics (contrasting the fixed-`F` limit in `not_tendsto_expectation_projectiveZeroCount_div_pow_one` with the large-`q` limit), and total-degree vs partial-degree dimension/cardinality ratios.
7. **`Papers/arxiv_2308_14580/SingleVar.lean`** (Section 3, and Section 1 `\label{cor:Possion}`):
   - Exact univariate PGF for all `d` (`pgf_rootCount_degreeLE`, `pgf_evalZeroCount_restrictDegree_fin_one`), expectation `1` and variance `1 - 1 / q` for `1 ≤ d` (plus `d = 0` variance disproof `variance_rootCount_degreeLE_zero_ne`), stabilization at `q - 1 ≤ d`, Poisson(1) convergence (`TendstoInDistribution`, `ProbabilityMeasure ℕ`, `tvDist → 0`, singleton masses), and prime/`GaloisField` witnesses.
8. **`Papers/arxiv_2308_14580/Interpolation.lean`** (Section 4 algebraic foundations, lines 405–441):
   - Disproof of the literal divisibility condition in `\label{lem:interpolation1}` (`not_exists_interpolation_fin_two_zmod_two`), repaired Lagrange decomposition (`eq_sum_lagrange_mul_liftCastSucc_add_sum_mul`), `\label{lem:interpolation2}` (`restrictDegreeSuccEquivFun`, `restrictDegreeEvalEquiv`, `existsUnique_restrictDegree_evalLast_eq`, `surjective_eval_restrictDegree`), and CRT ideal isomorphism (`quotientSpanXLastPowSubEquivPi`).
9. **`Papers/arxiv_2308_14580/MultiVar.lean`** (Section 4 probabilistic main results & Section 1 main theorems):
   - Degree stabilization for `q - 1 ≤ d`, slice-sum additivity and mutual independence (Remark 4.4), multivariable slice generating function (`integral_prod_pow_evalZeroCount_slices`), multivariable PGF `(1 + (t - 1) / q) ^ (q ^ n)` for all `n : ℕ`, binomial law `Bin(q ^ n, 1 / q)` (`hasLaw_evalZeroCount_restrictDegree_binomial`), mean and variance from the PGF, and `GaloisField 2 2` / `ZMod 3` witness.
10. **`Papers/arxiv_2308_14580/SquarefreeZeros.lean`** (Section 5):
    - CRT decomposition (`restrictDegreePiEquiv`, `restrictDegreeZModEquivPi`), multiplicative `evalZeroCount` factorization, mutual independence (`iIndepFun_evalZeroCount_restrictDegreeZModEquivPi`), expectation `m ^ ((n : ℤ) - 1)` (`m ^ (n - 1)` for `1 ≤ n`), `p_r - 1` degree stabilization for squarefree `m`, and `ZMod 6` witness.
11. **`Papers/arxiv_2308_14580/PrimePowerZeros.lean`** (Section 5, Observation at lines 601–603):
    - Expectation `(p ^ k) ^ ((n : ℤ) - 1)`, univariate variance `k * (1 - 1 / p)` generalizing `d > 1` to sharp `1 ≤ d` (with `d = 0` sharpness check `variance_rootCount_degreeLE_zero_zmod_prime_pow_ne`), finite-ring stabilization (`exists_stabilized_degree_evalZeroCount`), repaired `p ^ (n - 1)` divisibility Observation for `2 ≤ k, 1 ≤ n` (`dvd_evalZeroCount_zmod_prime_pow`, with `k = 1` disproof `observation_prime_power_k_one_disproof`), and `ZMod 4` / `ZMod 9` witness.

## Source Discrepancies

See `## Formalization Notes` for all five documented source discrepancies, counterexamples, compiling Lean disproofs, and amended statements.
