# Formalization of *New Calabi--Yau Manifolds from Genetic Algorithms* (`arXiv:2306.06159v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, theorems, conjectures, and explicit polytope examples from Per Berglund, Yang-Hui He, Elli Heyes, Edward Hirst, Vishnu Jejjala, and Andre Lukas, *New Calabi--Yau Manifolds from Genetic Algorithms* (`arXiv:2306.06159v2`), built on canonical reflexive polytope, Batyrev stringy Hodge, and Hermite normal form libraries in `Mathlib`, `TauCeti`, and `PaperLib` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *New Calabi--Yau Manifolds from Genetic Algorithms*
- **Author(s)**: Per Berglund, Yang-Hui He, Elli Heyes, Edward Hirst, Vishnu Jejjala, Andre Lukas
- **Copyright**: Copyright © 2023 Per Berglund, Yang-Hui He, Elli Heyes, Edward Hirst, Vishnu Jejjala, Andre Lukas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.06159 (`arXiv:2306.06159v2`); DOI: https://doi.org/10.1016/j.physletb.2024.138504; arXiv hep-th (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) section are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** Conjecture 4.1 (`main.tex:376-378`, asserting that there are precisely $15$ inequivalent five-dimensional reflexive polytopes giving Calabi--Yau four-folds with $h^{1,1} = 1$) is unproved in the literature and is formalized conditionally (`Papers.arxiv_2306_06159.conjecture41_berglund_he` in `FiveDimHodge.lean`) using the named `Prop` definition `Toric.BatyrevHodge.BerglundHeH11OneConjecture` from `PaperLib.Geometry.Toric.ReflexivePolytope.BatyrevHodge`, alongside the unconditional concrete witness `ex2Δ` (`ex2Δ_mem_batyrevH11One`, `ex2_polar_mem_batyrevHDual1One` in `FiveDimExample2.lean`).

## Scope Notes

- **Non-theorem Empirical Material**: Empirical genetic-algorithm run trajectories and run-time tables in Sections 3–4 (including empirical curves `Figures/4d_5v.png` and `Figures/5d_6v.png`), Monte Carlo random-sampling estimates $f_1, f_2, N$ in Table 3 (`appendices.tex:202-220`), and external database lookup comparisons against Kreuzer--Skarke / Schöller--Skarke datasets lie outside the scope of deductive mathematical claims, whereas every algebraic cardinality identity (`2^{nmν}`, Table 3 `N_{\mathrm{GL}}` formulas) and every mathematical property of the polytopes and examples is formally proved.
- **Definitional Convention for Four-Fold $h^{2,2}$ and $\chi$ (Appendix D, Footnote 8)**: In `PaperLib.Geometry.Toric.ReflexivePolytope.BatyrevHodge`, `batyrevH11`, `batyrevHDual1`, and `batyrevH12Fourfold` are defined via Batyrev--Dais combinatorial face-sum lattice-point formulas, whereas `batyrevH22Fourfold` and `batyrevEulerFourfold` are defined directly by the Footnote 8 (`appendices.tex:234-237`) closed-form linear combinations `44 + 4 h^{1,1} - 2 h^{1,2} + 4 h^{3,1}` and `48 + 6 h^{1,1} - 6 h^{1,2} + 6 h^{3,1}` rather than from an independent smooth crepant toric resolution or stringy $E$-polynomial construction. Accordingly, conjuncts 1--2 of `Papers.arxiv_2306_06159.footnote8_fourfold_relations` (`FiveDimHodge.lean`) hold directly by definition (`batyrevH22Fourfold_def`, `batyrevEulerFourfold_def`) without using the reflexivity or rank-5 hypotheses, while conjuncts 3--5 (polar mirror symmetry exchanging `batyrevH11` and `batyrevHDual1` and preserving `batyrevH12Fourfold`) are genuine theorems proved from the combinatorial face-sum definitions and polar duality, with conjuncts 6--7 following from them.
- **Source Discrepancies**: Six minor mathematical/typographical discrepancies identified in `arXiv:2306.06159v2` are documented with compiling counterexamples and repairs in [Formalization Notes](#formalization-notes).

## Module Map

All declarations live in `namespace Papers.arxiv_2306_06159` under [`Papers/arxiv_2306_06159/`](Papers/arxiv_2306_06159/).

| Module | Coverage in `arXiv:2306.06159v2` | Key Declarations |
| :--- | :--- | :--- |
| `Defs.lean` | Sections 2.1–2.2, 4.4; Appendices A, C | `polytopeOfMatrix`, `IsVertexMatrix`, `MatrixEquiv`, `facetDistance`, `HasIP`, `basicFitness`, `modifiedFitness`, `fluxFitness`, `EnvMatrix`, `Genotype`, `rouletteProb`, `crossover`, `mutate`, `glCountFormula` |
| `Reflexivity.lean` | Section 2.1, Appendix A | `affineDim_eq_of_zero_int`, `extremePoint_dualPolar_yields_facet`, `isValidPrimitiveHyperplane_unique`, `exists_validPrimitiveHyperplane_of_facet`, `isReflexivePolytope_iff_hasIP_and_facetDistance_one` |
| `EquivalenceAndBounds.lean` | Sections 2.1, 3.2, 4.1–4.2; Appendix A | `isVertexMatrix_matrixEquiv_iff_isLatticeEquivReflexive`, `numVertices_le_generator_cols`, `numVertices_le_numLatticePoints_sub_one`, `numVertices_ge_five_of_four_dim`, `numLatticePoints_ge_six_of_four_dim`, `numVertices_ge_six_of_five_dim`, `numLatticePoints_ge_seven_of_five_dim`, `reflexive_faceNormalCone_eq_spanningCone`, `reflexive_spanningFan_isComplete` |
| `EnvironmentAnd1D.lean` | Sections 3, 4.1–4.2, 4.4 (Footnote 5), Appendix C (Eqs. C.1–C.2, Table 3, Footnote 7) | `reflexive1D_unique`, `numLatticePoints_crossPolytope1`, `numVertices_crossPolytope1`, `genotypeEquiv`, `card_envMatrix`, `env_bit_lengths_and_sizes`, `targeted_search_env_size`, `env_size_2d_typo_erratum`, `card_GL_zmod_prime`, `table3_glCount_checks`, `footnote7_erratum_n1_L2`, `footnote7_erratum_n2_L1` |
| `FitnessAndGA.lean` | Sections 2.2, 3.2, 4.4 (Eqs. 2.2, 2.3, 2.5, 4.1) | `basicFitness_eq_zero_iff_reflexive`, `modifiedFitness_eq_zero_iff`, `modifiedFitness_weight_swap_erratum`, `fluxFitness_eq_zero_iff_dvd_2016`, `rouletteProb_sum_eq_one`, `rouletteProb_fittest_ratio`, `rouletteProb_nonneg_iff`, `rouletteProb_negative_counterexample`, `crossover_involution`, `mutate_involution`, `elitism_monotone` |
| `NormalFormOrder.lean` | Appendix B (Steps 1–3) | `pairingMatrix`, `MatLexLT`, `MatLexLE`, `matLexMin`, `IsLexMaxPairing`, `exists_isLexMaxPairing`, `colKey`, `step3SortPerm`, `step3SortMat_sorted` |
| `NormalFormAlgorithm.lean` | Appendix B (Steps 1–5) | `IsCanonicalFacetNormal`, `canonicalFacetNormals`, `canonicalFacetNormals_unit_mul`, `canonicalNormalForm`, `canonicalNormalForm_isRowHermiteNormalForm`, `canonicalNormalForm_invariant_unit_mul`, `canonicalNormalForm_invariant_perm`, `canonicalNormalForm_eq_iff_matrixEquiv` |
| `NormalFormCounterexample.lean` | Appendix B (`appendices.tex:52, 79`) | `canonicalNormalForm_eq_iff_isLatticeEquivReflexive`, `isReflexivePolytope_pair_of_dotPolar`, `canonicalFacetNormals_eq_of_dotPolar_extreme`, `ceStep4Matrix`, `isReflexivePolytope_ceStep4`, `step4_non_unique_counterexample` |
| `NormalFormExample1.lean` | Appendix B Example 1 (`appendices.tex:83-154`) | `ex1V`, `ex1Facets`, `isReflexivePolytope_ex1`, `canonicalFacetNormals_ex1V`, `ex1PMmax_is_unique_lexMax`, `ex1_step3_true`, `ex1_faithful_hnf`, `canonicalNormalForm_ex1V`, `ex1PM_tex_col_perm_erratum`, `ex1M_tex_step3_failure`, `ex1Vmax_tex_hnf_ne` |
| `FiveDimCerts.lean` | Appendix D computational certificates | `T5`, `I5`, `evalDotLin`, `reflexivity_of_certs`, `d2T_eq_det`, `d5T_eq_det`, `extremePoint_of_active_det5` |
| `FiveDimSlices.lean` | Appendix D coordinate-slice lattice counting | `checkCertsT`, `MasterProp`, `master_of_checkT`, `coordBounds5_of_check`, `IsFacetIntLat`, `lattice_counts_of_sliceStats`, `dualPolar_lattice_mem_iff_of_check` |
| `FiveDimHodge.lean` | Section 4.3, Appendix D (Footnote 8, Conj. 4.1) | `interiorLatticePointCount_eq_zero_of_only_zero_or_extreme`, `interiorLatticePointCount_eq_zero_of_int_bounds`, `eq_primalFace_dualFace_singleton_of_mem_intrinsicInterior`, `mem_intrinsicInterior_polyhedronFace_of_strict`, `sum_codim1_primal_eq_sum_isFacetIntLat`, `sum_codim1_dual_eq_sum_isFacetIntLat`, `footnote8_fourfold_relations`, `conjecture41_berglund_he` |
| `FiveDimExample2.lean` | Appendix D first 5D example (`appendices.tex:223-238`) & Sec. 4.3 | `ex2V`, `ex2Δ`, `isReflexivePolytope_ex2Δ`, `latticePointCount_ex2Q`, `numLatticePoints_ex2Δ`, `batyrevH11_ex2Δ` (`1`), `batyrevH12Fourfold_ex2Δ` (`0`), `batyrevHDual1_ex2Δ` (`111`), `batyrevH22Fourfold_ex2Δ` (`492`), `batyrevEulerFourfold_ex2Δ` (`720`), `ex2Δ_mem_batyrevH11One`, `ex2_polar_mem_batyrevHDual1One` |
| `FiveDimExample3.lean` | Appendix D second 5D example (`appendices.tex:240-252`) | `ex3V`, `ex3Δ`, `isReflexivePolytope_ex3Δ`, `latticePointCount_ex3Q`, `numLatticePoints_ex3Δ`, `batyrevH11_ex3Δ` (`2`), `batyrevH12Fourfold_ex3Δ` (`0`), `batyrevHDual1_ex3Δ` (`111`), `batyrevH22Fourfold_ex3Δ` (`496`), `batyrevEulerFourfold_ex3Δ` (`726`), `ex3_hodge_and_polar` |
| `FiveDimExample4Certs.lean` | Appendix D third 5D example (`appendices.tex:254-266`) lattice certificates | `ex4V`, `ex4Δ`, `isReflexivePolytope_ex4Δ`, `dualPolar_ex4Δ`, `ex4P_lattice_trichotomy`, `numLatticePoints_ex4Δ` (`12`), `latticePointCount_ex4Q` (`364`), `ex4_dualFacetInterior_sum` (`27`), `ex4_face_witnesses` |
| `FiveDimExample4.lean` | Appendix D third 5D example (`appendices.tex:254-266`) & Sec. 4.4 | `batyrevH11_ex4Δ` (`331`), `batyrevH12Fourfold_ex4Δ` (`9`), `batyrevHDual1_ex4Δ` (`6`), `batyrevH22Fourfold_ex4Δ` (`1374`), `batyrevEulerFourfold_ex4Δ` (`2016`), `ex4_euler_divisibility_and_fluxFitness` |

## Build & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2306_06159'
```

## Formalization Notes

This document records the mathematical and typographical discrepancies identified between the compiled LaTeX source of Per Berglund, Yang-Hui He, Elli Heyes, Edward Hirst, Vishnu Jejjala, and Andre Lukas, *New Calabi--Yau Manifolds from Genetic Algorithms* (`arXiv:2306.06159v2`), and the verified Lean 4 statements, together with explicit counterexamples and exact conditions under which the intended claims hold.

### 1. Roulette Wheel Selection Probabilities Can Be Negative (`main.tex:223-229`, Eq. (2.5))

- **Compiled statement**: Section 2.2 introduces roulette wheel selection as a probability distribution $p_k : P_k \to [0, 1]$ defined by
  $$p_k(s) = \frac{1}{n_{\mathrm{pop}}} \frac{(\alpha - 1)\bigl(f(s) - \bar{f}\bigr) + f_{\max} - \bar{f}}{f_{\max} - \bar{f}}$$
  with typical parameter choice $\alpha \in [2, 5]$.
- **Discrepancy**: Although the weights always sum to $1$ when $f_{\max} \neq \bar{f}$, $p_k(s)$ is not guaranteed to lie in $[0, 1]$ whenever $\alpha > 1$: any outlier individual $s \in P_k$ satisfying $(\alpha - 1)(\bar{f} - f(s)) > f_{\max} - \bar{f}$ receives a strictly negative value $p_k(s) < 0$. (In addition, the formula has a $0/0$ removable singularity when the population has constant fitness $f_{\max} = \bar{f}$.)
- **Counterexample (`FitnessAndGA.lean`)**: `rouletteProb_negative_counterexample` constructs a 3-polytope population $P = \{[-1, 1], [-1, 2], [-1, 10]\}$ with basic fitnesses $(0, -3/2, -11/2)$ (`w₁ = w₂ = 1`, $\alpha = 3$) and proves `rouletteProb pop (basicFitness 1 1) 3 2 = -4 / 7 < 0`.
- **Exact repair (`FitnessAndGA.lean`)**: `rouletteProb_nonneg_iff` and `rouletteProb_nonneg_of_bound` establish that $p_k(s) \ge 0$ for all $s \in P_k$ if and only if $(\alpha - 1)(\bar{f} - f(s)) \le f_{\max} - \bar{f}$ for every individual, under which `rouletteProb_le_one_of_nonneg_weights` gives $p_k(s) \in [0, 1]$, while the uniform fallback `1 / nPop` handles $f_{\max} = \bar{f}$ (`rouletteProb_eq_uniform_of_const`).

### 2. Two-Dimensional Environment Size Typo (`main.tex:260`)

- **Compiled statement**: Section 3.1 writes that with $n_{\mathrm{bits}} = 36$, "the environment consists of $10^{36} \simeq 10^{11}$ states."
- **Discrepancy**: By Eq. (C.1) (`appendices.tex:169`), a genotype of length $n_{\mathrm{bits}} = n m \nu = 2 \cdot 6 \cdot 3 = 36$ has $2^{36} = 68{,}719{,}476{,}736 < 10^{11}$ states (compatible with the adjacent $\simeq 10^{11}$ approximation), whereas $10^{36}$ is a typographical slip substituting base $10$ for base $2$.
- **Formal witness (`EnvironmentAnd1D.lean`)**: `env_size_2d_typo_erratum` proves `Fintype.card (EnvMatrix 2 6 3 (-3)) = 2 ^ 36 ∧ 2 ^ 36 ≠ 10 ^ 36 ∧ 2 ^ 36 < 10 ^ 11 ∧ 10 ^ 11 < 10 ^ 36`.

### 3. Swapped Weights $w_3$ and $w_4$ in Targeted Four-Dimensional Searches (`main.tex:278, 299`)

- **Compiled statement**: Eq. (2.3) (`main.tex:203`) defines the modified fitness
  $$\tilde{f}(\Delta) = f(\Delta) - w_3 \lvert N_{\mathrm{p}}(\Delta) - N_{\mathrm{p},0}\rvert - w_4 \lvert N_{\mathrm{v}}(\Delta) - N_{\mathrm{v},0}\rvert,$$
  so $w_3$ penalizes lattice-point deviation and $w_4$ penalizes vertex-count deviation. In Section 3.2, however, the prose swaps the two weights: at `main.tex:278` (targeting $N_{\mathrm{v},0} = 5$ vertices) it states "we set $w_3 > 0$ and $w_4 = 0$", and at `main.tex:299` (targeting $N_{\mathrm{p},0}$ points) it states "we set $w_3 = 0$ and $w_4 > 0$."
- **Counterexample & repair (`FitnessAndGA.lean`)**: `modifiedFitness_weight_swap_erratum` witnesses the mismatch on the unique 1D reflexive polytope $\Delta_1 = [-1, 1]$ ($N_{\mathrm{v}} = 2$, $N_{\mathrm{p}} = 3$): `modifiedFitness 1 1 1 0 4 2 Δ₁ ≠ 0` and `modifiedFitness 1 1 1 0 3 5 Δ₁ = 0` (and vice versa for `(0, 1)`), confirming that vertex targeting requires `(w₃ = 0, w₄ > 0)` (`modifiedFitness_eq_zero_iff_vertices`) and lattice-point targeting requires `(w₃ > 0, w₄ = 0)` (`modifiedFitness_eq_zero_iff_points`).

### 4. Non-Uniqueness of the Step-4 Symmetry Pair (`appendices.tex:79`)

- **Compiled statement**: Step 4 of the Appendix B normal-form algorithm (`appendices.tex:79`) refers to "*the* associated element $\sigma_{\max}$ of $S_{N_{\mathrm{f}}} \times S_{N_{\mathrm{v}}}$ that transforms $PM$ into $M$" and orders the columns of $V$ accordingly to form $V^{\max}$.
- **Discrepancy**: Whenever the pairing matrix $PM$ admits a nontrivial row-column symmetry $(\tau, \sigma) \in S_{N_{\mathrm{f}}} \times S_{N_{\mathrm{v}}}$ fixing $M$ (which occurs for reflexive polytopes with nontrivial unimodular automorphism groups), $\sigma_{\max}$ is not unique, and different choices of maximizing permutation can produce distinct column orderings $V^{\max}$ whose row Hermite normal forms differ. A canonical representative therefore requires taking the lexicographically minimal row Hermite normal form across all candidate pairs achieving $(PM^{\max}, M)$ (as implemented in PALP).
- **Counterexample & repair (`NormalFormCounterexample.lean`, `NormalFormAlgorithm.lean`)**: `step4_non_unique_counterexample` constructs the 3-dimensional reflexive simplex `ceStep4Matrix` (`3 × 4`), exhibiting two distinct Step-2/Step-3 maximizing pairs achieving the same $PM^{\max}$ and $M$ whose induced row Hermite normal forms are unequal. `canonicalNormalForm` minimizes lexicographically over all candidate maximal pairs and is proved to be a complete invariant of integral lattice equivalence (`canonicalNormalForm_eq_iff_isLatticeEquivReflexive`).

### 5. Printed Intermediate Matrices in Appendix B Example 1 (`appendices.tex:95-143`)

- **Compiled statement**: Appendix B Example 1 (`appendices.tex:86-152`) presents a $3 \times 8$ vertex matrix $V$, pairing matrix $PM$, lexicographic maximum $PM^{\max}$, Step-3 sorted matrix $M$, ordered vertex matrix $V^{\max}$, and Hermite normal form $NF$.
- **Discrepancies**:
  1. **Printed $PM$ (`appendices.tex:95-105`)**: Using the true inward primitive facet normals (`ex1Facets`), the pairing matrix `ex1PM_true = pairingMatrix ex1Facets ex1V` differs from the printed `ex1PM_tex` by a nontrivial column permutation `(7, 6, 2, 5, 1, 4, 8, 3)` (`ex1PM_tex_col_perm_erratum` also proves `ex1PM_tex` is not any row permutation of `ex1PM_true`).
  2. **Printed $M$ (`appendices.tex:124-134`)**: Applying the Step 3 selection-sort algorithm to `ex1PMmax_tex` produces `ex1M_true` via column permutation `ex1Step3Perm`, whereas the printed `ex1M_tex` violates the Step 3 ordering condition at the first two columns: `c_M(0) = 3 > 2 = c_M(1)` (`ex1M_tex_step3_failure`).
  3. **Printed $V^{\max}$ (`appendices.tex:138-143`)**: Ordering the columns of `ex1V` according to the actual maximizing and Step-3 permutations `ex1ColMaxPerm * ex1Step3Perm` yields the printed normal form `ex1NF_tex` (`ex1_faithful_hnf`, `canonicalNormalForm_ex1V`), whereas taking the row Hermite normal form directly of the printed `ex1Vmax_tex` yields a strictly different matrix (`ex1Vmax_tex_hnf_ne`).

### 6. Finite-Field vs. Integral Matrix Counts in Appendix C (`appendices.tex:188-192`, Footnote 7)

- **Compiled statement**: Step 2 and Footnote 7 of Appendix C define
  $$N_{\mathrm{GL}} = \bigl((2L+1)^n - 1\bigr)\bigl((2L+1)^n - (2L+1)\bigr)\cdots\bigl((2L+1)^n - (2L+1)^{n-1}\bigr)$$
  as "the total number, $N_{\mathrm{GL}}$, of $\mathrm{GL}(n, \mathbb{Z})$ matrices with entries in the range $[-L, L]$" (and Step 3 then estimates the fraction $f_1$ with $\det = \pm 1$).
- **Discrepancy**: For prime $p = 2L+1$, the formula equals $\lvert\mathrm{GL}(n, \mathbb{F}_p)\rvert$ (verified in `card_GL_zmod_prime`), which counts $n \times n$ matrices over $\{-L,\ldots,L\}$ that are invertible *modulo $p$*; more generally, for any prime power $q = 2L+1$ (including $q = 9 = 3^2$ for $L = 4$ in Table 3, as well as primes $19$ and $31$ for $L = 9, 15$, whose values are verified in `table3_glCount_checks`), it equals $\lvert\mathrm{GL}(n, \mathbb{F}_{2L+1})\rvert$ (which for $L = 4$ is $\lvert\mathrm{GL}(n, \mathbb{F}_9)\rvert \neq \lvert\mathrm{GL}(n, \mathbb{Z}/9\mathbb{Z})\rvert$). In neither case does it count either all $(2L+1)^{n^2}$ integer matrices in $[-L, L]^{n \times n}$ or the subset $\{A \in \mathrm{GL}(n, \mathbb{Z}) \mid A_{ij} \in [-L, L]\}$ with $\det(A) = \pm 1$.
- **Counterexamples (`EnvironmentAnd1D.lean`)**: `footnote7_erratum_n1_L2` shows for $n=1, L=2$ that $\lvert\{a \in \mathrm{GL}_1(\mathbb{Z}) \mid a \in [-2,2]\}\rvert = 2 \neq 4 = N_{\mathrm{GL}}(1, 2)$, and `footnote7_erratum_n2_L1` shows for $n=2, L=1$ that $\lvert\{A \in \mathrm{GL}_2(\mathbb{Z}) \mid A_{ij} \in [-1,1]\}\rvert = 40 \neq 48 = N_{\mathrm{GL}}(2, 1)$.
