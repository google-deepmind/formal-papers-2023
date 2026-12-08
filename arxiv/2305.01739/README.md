# Computation of Normal Forms for Systems with Many Parameters

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Tatjana Petek and Valery G. Romanovski, *Computation of Normal Forms for
Systems with Many Parameters* (`arXiv:2305.01739v2`, 2023-05-02).

## Formalization Notes

The notes below record statement discrepancies, implicit hypotheses, and index corrections found
while formalizing `main.tex` (`arXiv:2305.01739v2`, 2023-05-02)
in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Nonzero Condition on $|L(\mu)| \ge 1$ and Column `-1` Count (`Section 3.1`)

- **Source (`main.tex` lines 517--518, 592)**: After defining $\Omega_k$ as multi-indices whose
  $k$-th entry lies in $\mathbb{N}_{-1} = \{-1\} \cup \mathbb{N}_0$ and all other entries lie in
  $\mathbb{N}_0$, line 592 states that *"in each column of $\tilde{L}$ at most one $-1$ can
  appear, and $|L(\mu)| \ge 1$ for every $\mu \in \mathbb{N}_0^n$."*
- **Discrepancies**:
  1. The domain of $L$ is $\mathbb{N}_0^\ell$, and $|L(\mu)| \ge 1$ fails at $\mu = 0$ (where
     $L(0) = 0$); the lower bound holds for every nonzero $\mu \neq 0$ when all row sums of
     $\tilde{L}$ satisfy $\sum_j \tilde{L}_{qj} \ge 1$.
  2. The row-level hypothesis on $\Omega_k$ (`IsParamExponents`) allows each row in $\Omega_k$ to
     have $-1$ in its $k$-th entry, so a column $k$ can contain multiple $-1$ entries whenever
     $|\Omega_k| \ge 2$ and $\Omega_k$ contains multiple indices with $k$-th coordinate $-1$.
     Moreover, `L(μ) = 0 → μ = 0` (`eq_zero_of_paramExpMap_eq_zero`) depends only on row sums
     being at least $1$, not on column $-1$ counts.
- **Formalization & witnesses**: [`GradedParamRing.lean`](Papers/arxiv_2305_01739/GradedParamRing.lean) proves
  `one_le_sum_paramExpMap_of_ne_zero` (with `μ ≠ 0`) and `eq_zero_of_paramExpMap_eq_zero`, and
  provides explicit counterexamples `isParamExponents_two_negOne_col` and
  `isParamExponents_two_negOne_col_distinct` satisfying `IsParamExponents` with two `-1` entries
  in a single column.

### 2. Membership of $\mathcal{U}_s^\ell$, $U_s$, and $\mathfrak{T}(\mathcal{A})$ in $M$ (`Sections 3.2, 4`)

- **Source (`main.tex` lines 635, 753--777, 1049--1056)**: Section 3.2 defines $U_s =
  \{(\bar{1} \odot x) a^\mu x^{L(\mu)}: |\mu| = s\}$ as a free $(\mathbb{F}^n, +, \odot)$-basis
  of $\mathcal{U}_s^\ell \subseteq M$ of rank $\binom{\ell + s - 1}{s}$, and Section 4 states that
  $\mathfrak{T} : \mathcal{A} \to M$ (Eq. (42)) is an isomorphism of $\mathbb{F}^n$-modules
  and Lie algebras on all of $\mathcal{A}$.
- **Discrepancies**: Whenever $\tilde{L}$ contains `-1` entries (including the benchmark system
  (15) whose third row is $(-1, 3)$):
  1. At level $1$, if $L_j(\mu) = -1$, then $(\theta_\mu \odot x) a^\mu x^{L(\mu)}$ lies in $M$
     only if $\theta_\mu$ is supported solely in the $j$-th component (`θ_{\mu, i} = 0` for
     `i ≠ j`). Thus $(\bar{1} \odot x) a^\mu x^{L(\mu)} \notin M$ when $n \ge 2$.
  2. At levels $s \ge 2$, taking $\mu$ with multiple copies of a row containing `-1` can give
     $L_j(\mu) \le -2$, placing $L(\mu) \notin \mathcal{M}$.
  3. Consequently, $\mathfrak{T}(\mathcal{A}) \not\subseteq M$ in general; $\mathfrak{T}$ is a
     Lie-algebra isomorphism onto $M$ precisely on the admissible Lie subalgebra
     `admissibleGVFSubalgebra Ltilde` (which equals `⊤` whenever all entries of $\tilde{L}$ are
     nonnegative). Meanwhile, Eq. (43) makes all of $\mathcal{A}$ an `F`-Lie algebra
     unconditionally via commuting weighted-Euler derivations, so Algorithm B operates cleanly on
     all of $\mathcal{A}$ without admissibility hypotheses.
  (Line 1079 also contains a minor wording slip, describing $\mathfrak{D}(\theta_\mu a^\mu)$ as
  extending to an $\mathbb{F}^n$-module homomorphism *"from $\mathbb{F}^n$ to $\mathbb{F}^n$"*
  rather than on $\mathcal{A}$.)
- **Formalization & witnesses**: [`ParamVectorField.lean`](Papers/arxiv_2305_01739/ParamVectorField.lean) provides
  `errata_minimal_witness`, `errata_ex_degree_two_witness`, and `errata_ex_degree_one_witness`.
  [`GeneralizedVectorField.lean`](Papers/arxiv_2305_01739/GeneralizedVectorField.lean) constructs `toParamFieldEquiv` on
  `admissibleGVFSubalgebra`, proves `admissibleGVFSubalgebra_eq_top_of_nonneg` for nonnegative
  matrices, and gives the witnesses `errata_gvf_ex_level_one_not_mem`,
  `errata_gvf_ex_level_two_not_mem`, `admissibleGVFSubalgebra_ex_ne_top`,
  `errata_gvf_minimal_level_one_not_mem`, `errata_gvf_minimal_level_two_not_mem`, and
  `admissibleGVFSubalgebra_minimal_ne_top`. [`AlgorithmB.lean`](Papers/arxiv_2305_01739/AlgorithmB.lean) and
  [`NormalFormReconstruction.lean`](Papers/arxiv_2305_01739/NormalFormReconstruction.lean) prove unconditional normalization
  on all of $\mathcal{A}$ (`isGVFLevelNormalFormUpTo_algBRun`,
  `unconditional_negTwo_algBRun_witness`).

### 3. Substitution Direction in Theorem 1 and Corollary 2 (`Section 3.3`)

- **Source (`main.tex` lines 932--965)**: Theorem 1 and Corollary 2 write the coordinate
  transformation as $y = H_s(x) = \exp(h_s)(x)$ and $y = H_s \circ \cdots \circ H_1$, while the
  proof applies the Lie series (40) ($a + \mathrm{ad}(h_s)a + \cdots$).
- **Note**: In the paper's Section 2 Lie-bracket sign convention
  (`main.tex` lines 407, 428--434) and Eq. (37) ($[h_s, a_0] = -\pounds^a(h_s) = -(a_s - g_s)$),
  the Lie series $a + (\mathrm{ad}\, h_s)a + \frac{1}{2}(\mathrm{ad}\, h_s)^2 a + \cdots$
  corresponds to the pullback $x = \exp(h_s)(y)$ (`pullback (expFlow h_s)`), matching Eq. (5)
  and $x = H_m(y) \circ \cdots \circ H_2(y)$ (`main.tex` line 447). Performing $y = \exp(h_s)(x)$
  corresponds to the inverse pullback $\exp(-h_s)^* a$, whose degree-$s$ term is
  $a_s - [h_s, a_0] = 2 a_s - g_s$, doubling nonresonant level-$s$ terms.
- **Formalization & witness**: [`NormalFormSec3.lean`](Papers/arxiv_2305_01739/NormalFormSec3.lean) proves `th_nf` using
  `expAdSub (homolStepGen Ltilde lam s a) a` (`pullback (expFlow h_s) a`) and disproves
  $y = \exp(h_s)(x)$ via `errata_forward_subst_counterexample`; [`NormalFormAlgorithm.lean`](Papers/arxiv_2305_01739/NormalFormAlgorithm.lean)
  proves the polynomial-map Corollary `normForm_polynomial_cor` via pullback along `Φ = H_1 * ⋯ * H_s`.

### 4. Summation Indices and Update Step in Algorithms A and B (`Sections 3.3, 4`)

- **Source (`main.tex` lines 972--987, 1120--1137)**: At step $s \in \{1, \dots, m\}$, step (ii) of
  Algorithm A (and Algorithm B) sets
  $$\Xi = \sum_{k=0}^{s-1} \sum_{i=1}^{\lfloor (m-k)/s \rfloor} \frac{1}{i!} (\mathrm{ad}\, h_s)^i a_k
    = \sum_{i=s+1}^m \Xi_i$$
  and step (iii) assigns $a_s = g_s$, $a_i = \Xi_i$ for $i = s+1, \dots, m$.
- **Note**: Omitting $i = 0$ drops the existing $a_r$ terms at levels $r \ge s+1$, omitting
  $s \le k < r$ drops intermediate brackets $(\mathrm{ad}\, h_s)^i a_k$ for $s \le k \le r - s$, and
  overwriting $a_i = \Xi_i$ discards those terms (whereas the worked triangular display
  (48) at `main.tex` lines 1198--1208 retains both $+ \hat\alpha_r$ and $k \ge s$). On
  the paper's 2D benchmark system (15) at $m = 2$, the literal printed update at $s = 1$
  sums only $k = 0$, giving coefficient `![1, 0]` at $e_0 + e_1$ ($a^{(1)}_{10} a^{(1)}_{01}$)
  instead of the true normal-form coefficient `![-1, 0]`. Summing over all $0 \le k \le r$ and
  $i \ge 0$ with $i \cdot s + k = r$ accumulates both $i = 0$ (`a_r`) and all $i \ge 1$ updates,
  giving the exact level-$r$ projection of $\exp(\mathrm{ad}\, h_s) a$ for every $0 \le r \le m$.
- **Formalization & witnesses**: [`NormalFormAlgorithm.lean`](Papers/arxiv_2305_01739/NormalFormAlgorithm.lean)
  (`algALevelTerm`, `algARun_eq_exactPullbackSeq_levelProj`,
  `errata_algA_printed_step_counterexample`) and [`AlgorithmB.lean`](Papers/arxiv_2305_01739/AlgorithmB.lean)
  (`algBLevelTerm`, `algBRun_eq_gvfExactSeq_gvfLevelProj`,
  `errata_algB_printed_step_counterexample`) prove both the counterexamples against the literal
  printed Step (ii)--(iii) rules (`algAPrintedStep`, `algBPrintedStep`) and exact equivalence of
  the repaired updates with sequential Lie normalization up to level $m$.

### 5. Typographical Discrepancies in Eqs. (15) and (51) and $\tau_\kappa$ Pseudocode (`Section 4`)

- **Missing factor in Eq. (51) (`main.tex` line 1273)**: In $\hat\alpha_4$, the second
  coordinate ends $- a^{(2)}_{01} (a^{(2)}_{10})^2$ (which corresponds to the level-$3$ exponent
  $(0,0,0,0,2,1)$ with $L(\mu) = (2, 1)$ and $\langle L(\mu), (1,-1) \rangle = 1 \neq 0$, so its
  normal form coefficient is $0$) instead of $- a^{(1)}_{01} a^{(2)}_{01} (a^{(2)}_{10})^2$
  (level-$4$ exponent $(0,1,0,0,2,1)$, matching Eq. (16) at line 499). (Lines 1178 and 1185
  also carry a minor display typo in the expanded `[e_6^T]` term of $\hat\alpha_1$ and $\hat\eta_1$,
  printing $a^{(1)}_{01}$ instead of $a^{(2)}_{01}$ after writing `[e_6^T]` on lines 1177 and 1183.)
- **Index typos in the $\tau_\kappa$ loop (`main.tex` lines 1312--1313)**: The pseudocode tests
  $\mu_i - i \ge 0$ and writes $\tau_\kappa(s-p) = \tau_\kappa(k) \cup \{\mu\}$ instead of
  generating predecessors by decrementing positive coordinates $\mu_i \ge 1$ (`μ - e_i`) in
  $\tau_\kappa(s-p)$.
- **Formalization & witnesses**: [`NormalFormReconstruction.lean`](Papers/arxiv_2305_01739/NormalFormReconstruction.lean)
  proves `ex_algBRun_four_nf4_errata_witness` (verifying both the vanishing of the nonresonant
  level-`3` exponent `(0,0,0,0,2,1)` and the exact resonant level-`4` coefficient `![0, -1]` at
  `(0,1,0,0,2,1)`), and [`DivisorClosure.lean`](Papers/arxiv_2305_01739/DivisorClosure.lean) formalizes `divisorPredSet κ`
  (`{μ ≤ κ | 1 ≤ |μ| < |κ|}`), proves `pro_Pr2` and
  `coeffVec_algBRun_eq_algBRunAux_pred_of_resonant`, and provides
  `errata_tau_kappa_index_typo_witness` showing that the printed test $\mu_i - i \ge 0$ omits a
  required predecessor on Eq. (15) whose removal alters the normal-form coefficient at
  $e_0 + e_1$.

## Source & Attribution

- **Title**: *Computation of Normal Forms for Systems with Many Parameters*
- **Author(s)**: Tatjana Petek, Valery G. Romanovski
- **Copyright**: Copyright © 2023 Tatjana Petek, Valery G. Romanovski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01739 (`arXiv:2305.01739`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Verification

- **Source file formalized**: `main.tex` (`arXiv:2305.01739v2`).
- **Axioms**: Every theorem in `Papers.arxiv_2305_01739` and its supporting library modules in
  `PaperLib.Dynamics.PoincareDulac.*` is verified in Lean 4 strictly under standard Lean axioms
  (`propext`, `Classical.choice`, `Quot.sound`). No custom axioms or external megatheorems are used.
- **Mathematical scope**: The formalization covers the formal vector field, Lie series, and
  Poincaré–Dulac normal form framework of Section 2, together with all algebraic, parametric,
  algorithmic, and divisor-closure results of Sections 3 and 4, formalized over general commutative
  rings and characteristic-`0` fields `K` (including `ℝ` and `ℂ`). In particular,
  `reconstructNormalForm` sharpens the Section 4 reconstruction bound from phase order `m` to phase
  order `m + 1` (since parameter exponents with $|L(\mu)| = k \ge 1$ produce monomials $x \odot
  x^{L(\mu)}$ of total phase degree $k + 1$, matching `pro_nf_k` and the level-`4` / order-`5`
  benchmark Eq. (16)). In keeping with Section 1 of the preprint, analytic convergence of
  formal normalizing series is outside the scope of the paper and this formalization. Statements
  requiring additional hypotheses, index corrections, or domain restrictions are documented with
  explicit Lean counterexamples and repairs in `## Formalization Notes`.

## Module Inventory

### Supporting Formal Vector Field Library (`PaperLib.Dynamics.PoincareDulac.*`)

- [`PaperLib/Dynamics/PoincareDulac/FormalVectorField.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Dynamics/Flow/PoincareDulac/FormalVectorField.lean):
  multivariate formal vector fields `Dynamics.FormalVectorField σ R`, scalar-tower module and Lie
  algebra instances, Lie bracket and isomorphism `toDerivationEquiv` with
  `Derivation R (MvPowerSeries σ R) (MvPowerSeries σ R)`, order filtration `vanishingSubmodule`,
  homogeneous submodules `homogSubmodule`, and monomial/diagonal bracket formulas.
- [`PaperLib/Dynamics/PoincareDulac/LieSeries.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Dynamics/Flow/PoincareDulac/LieSeries.lean):
  formal Jacobian matrix `jacobianMatrix`, chain rule, pullback `pullback` along
  `MvPowerSeries.CoordAuto`, exponential automorphisms `expFlow`, Hadamard conjugation, and the
  formal Lie series theorem `pullback_expFlow_eq_expAd`.
- [`PaperLib/Dynamics/PoincareDulac/NormalForm.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Dynamics/Flow/PoincareDulac/NormalForm.lean):
  resonance predicate `IsResonant`, normal form predicates `IsNormalForm` / `IsNormalFormUpTo`,
  homological operator `homologicalOp` and direct-sum splitting, formal Poincaré–Dulac normal
  form theorem (`exists_pullback_isNormalForm`,
  `existsUnique_pullback_isNormalForm_of_nonresonant`), and Poincaré linearization.

### Paper Modules (`Papers.arxiv_2305_01739.*`)

- [`Papers/arxiv_2305_01739/`](Papers/arxiv_2305_01739/): root export module importing all nine
  paper leaves.
- [`GradedParamRing.lean`](Papers/arxiv_2305_01739/GradedParamRing.lean): parameter exponent map `paramExpMap` (Eq. (19)),
  row-sum positivity, `m`-polynomials `IsMPoly` (Definition 2), `ℤ^n`-graded ring
  `gradedPiece` (`R = ⊕ R_m`, `R_0 = F`), and admissible target exponents `IsParamExponents` /
  `admissibleTargetSet`.
- [`ParamVectorField.lean`](Papers/arxiv_2305_01739/ParamVectorField.lean): parametric formal vector field module `M`
  (`MemParamField`), representation theorem (`paramTerm`, `paramVecCoeff`), Lie bracket formulas
  (`bracketCoeffVec`, `lie_paramTerm`, `paramFieldLieSubalgebra`), level filtration
  `levelSubmodule` / `levelGeSubmodule`, and negative-exponent witnesses for $\mathcal{U}_s^\ell$.
- [`NormalFormSec3.lean`](Papers/arxiv_2305_01739/NormalFormSec3.lean): parametric system `paramSystemVectorField`,
  resonance correspondence (`lem2`, `isResonant_shiftExp_iff`), `IsLevelNormalFormUpTo`,
  homological operator `poundsA` and direct-sum splitting, `homolStepGen` / `homolStepRes`,
  single-step normalization `th_nf`, and forward-substitution counterexample.
- [`NormalFormAlgorithm.lean`](Papers/arxiv_2305_01739/NormalFormAlgorithm.lean): repaired Algorithm A (`algAStep`,
  `algARun`), agreement with `exactPullbackSeq`, phase-degree order bound `pro_nf_k`, `(a, x)`-polynomial
  normalizing transformations `normForm_polynomial_cor` (preserving `MemParamField` and achieving
  `IsLevelNormalFormUpTo`), homogeneous-degree comparison, 2D benchmark verification
  `ex_algARun_two_witness`, and printed-update counterexample `errata_algA_printed_step_counterexample`.
- [`GeneralizedVectorField.lean`](Papers/arxiv_2305_01739/GeneralizedVectorField.lean): generalized formal vector fields
  `GeneralizedVectorField` (`𝒜`), commuting weighted-Euler derivations `weightedDeriv`,
  unconditional Lie algebra structure (`coeffVec_lie`, Eq. (43)), matrix operator
  `gvfDerivMatrix` (`𝔇`), admissible subalgebra `admissibleGVFSubalgebra`, and Lie isomorphism
  `toParamFieldEquiv` (`𝔗`), together with non-admissibility counterexamples.
- [`GVFHomological.lean`](Papers/arxiv_2305_01739/GVFHomological.lean): generalized parametric system `gvfParamSystem`,
  `IsGVFLevelNormalFormUpTo`, equivalence with `IsLevelNormalFormUpTo`, and homological operators
  `gvfHomolStepGen` / `gvfHomolStepRes`.
- [`AlgorithmB.lean`](Papers/arxiv_2305_01739/AlgorithmB.lean): repaired Algorithm B (`algBStep`, `algBRun`), Lie
  correspondence `toParamFieldEquiv_algBRun` with Algorithm A, unconditional exponential
  `gvfExpAd`, single-step `gvf_th_nf`, unconditional level normal form theorem
  `isGVFLevelNormalFormUpTo_algBRun`, and printed-update counterexample
  `errata_algB_printed_step_counterexample`.
- [`DivisorClosure.lean`](Papers/arxiv_2305_01739/DivisorClosure.lean): divisor-ideal truncation `gvfTruncLe`, Lie and
  algorithm compatibility, predecessor set `divisorPredSet`, divisor-closure theorem `pro_Pr2`,
  resonant stabilization `coeffVec_algBRun_eq_algBRunAux_pred_of_resonant`, and $\tau_\kappa$
  pseudocode witness `errata_tau_kappa_index_typo_witness`.
- [`NormalFormReconstruction.lean`](Papers/arxiv_2305_01739/NormalFormReconstruction.lean): reconstruction
  `reconstructNormalForm` matching `exactPullbackSeq` up to phase degree `m + 1`, Hadamard basis
  `gvfLevelBasis` and rank `finrank_gvfLevelHadamardSubmodule`, and concrete witnesses
  (`ex_algBRun_two_witness`, `ex_algBRun_four_nf4_errata_witness`,
  `unconditional_negTwo_algBRun_witness`).

## Paper-to-Lean Statement Index (`arXiv:2305.01739v2`)

| Paper reference | Mathematical content | Primary Lean declaration(s) |
|:--- |:--- |:--- |
| Section 2 (Definition 1, Eqs. (8)–(13)) | Formal Poincaré–Dulac normal forms & Lie series | `Dynamics.FormalVectorField.pullback_expFlow_eq_expAd`, `existsUnique_pullback_isNormalForm_of_nonresonant` |
| Section 3.1 (Eqs. (18), (19)) | Parameter exponent map $L(\nu) = \nu \tilde{L}$, zero kernel | `paramExpMap`, `one_le_sum_paramExpMap_of_ne_zero`, `eq_zero_of_paramExpMap_eq_zero` |
| Section 3.1 (Definition 2, Eq. (23)) | $m$-polynomials, $R = \oplus R_m$, $R_0 = F$, module $M$ | `IsMPoly`, `instGradedAlgebraGradedPiece`, `gradedPiece_zero_eq_range_C`, `MemParamField` |
| Section 3.2 (Lemma 1, Eq. (24)) | Expansion $\sum (\theta_\mu \odot x) a^\mu x^{L(\mu)}$ | `paramTerm`, `paramVecCoeff`, `coeff_eq_paramVecCoeff`, `ext_paramVecCoeff` |
| Section 3.2 (Lemma 2, Corollary 1) | Bracket formula in $M$ and Lie subalgebra closure | `bracketCoeffVec`, `lie_paramTerm`, `paramFieldLieSubalgebra`, `paramVecCoeff_lie` |
| Section 3.2 (Eqs. (31), (32)) | Level submodules, rank $\binom{\ell+s-1}{s}$, lifting | `levelSubmodule`, `iterate_ad_mem_levelSubmodule`, `card_finsupp_degree_eq`, `gvfLevelBasis` |
| Section 3.3 (Lemma 3, Eq. (36)) | Parametric resonance & homological splitting | `lem2`, `isResonant_shiftExp_iff`, `poundsA`, `poundsALevel_range_sup_ker`, `poundsAImSubmodule_sup_poundsAKerSubmodule`, `homolStepGen`, `homolStepRes` |
| Section 3.3 (Theorem 1, Corollary 2) | Level-$s$ Lie normalization & polynomial maps | `th_nf`, `exactPullbackSeq_eq_pullback_exactNormAuto`, `normForm_polynomial_cor` |
| Section 3.3 (Algorithm A, Proposition 1) | Level-by-level Algorithm A & order bound $s + 1$ | `algAStep`, `algARun`, `algARun_eq_exactPullbackSeq_levelProj`, `pro_nf_k` |
| Section 4 (Eqs. (41), (42), (43)) | Generalized vector fields $\mathcal{A}$, isomorphism $\mathfrak{T}$, $\mathfrak{D}$ | `GeneralizedVectorField`, `instLieAlgebraGeneralizedVectorField`, `gvfDerivMatrix`, `toParamFieldEquiv` |
| Section 4 (Eq. (45), Algorithm B) | Generalized homological steps & repaired Algorithm B | `gvfHomolStepGen`, `algBStep`, `algBRun`, `toParamFieldEquiv_algBRun`, `isGVFLevelNormalFormUpTo_algBRun` |
| Section 4 (Reconstruction, Eq. (15)) | Normal form reconstruction & 2D benchmarks ($m = 2, 4$) | `reconstructNormalForm`, `homogComp_reconstructNormalForm_algBRun_eq_exactPullbackSeq`, `ex_algBRun_two_witness`, `ex_algBRun_four_nf4_errata_witness` |
| Section 4 (Proposition 2, $\tau_\kappa$) | Divisor-closure theorem & predecessor set | `gvfTruncLe`, `divisorPredSet`, `coeffVec_algBRun_eq_of_agreeOn_divisorPredSet`, `pro_Pr2`, `coeffVec_algBRun_eq_algBRunAux_pred_of_resonant` |
