# Formalization of *Identifiability of Product of Experts Models* (`arXiv:2310.09397v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of the preprint *Identifiability of Product of
Experts Models* by Spencer L. Gordon, Manav Kant, Eric Ma, Leonard J. Schulman, and Andrei Staicu
(`arXiv:2310.09397v1`). All declarations reside strictly in `namespace Papers.arxiv_2310_09397`
and are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no
`sorry`s and no additional axioms.

## Formalization Notes

All references below are to the compiled LaTeX source `231012.tex` of
*Identifiability of Product of Experts Models* (`arXiv:2310.09397v1`). Each item includes a
compiling Lean 4 counterexample inside `namespace Papers.arxiv_2310_09397` satisfying the
paper's standing assumptions, together with the amended theorem proved under standard Lean axioms.

### 1. Theorem 1 (`thm:independentinfluence`, `231012.tex:153-168`)

- **Compiled claim**: After using the continuous gauge symmetry to fix
  $\alpha_{j0} + \alpha_{j1} = 2 \boldsymbol{\mu}_1^{1/\ell} =: \gamma$ (`231012.tex:154`,
  Equation `gamma-known`), Theorem `thm:independentinfluence` (`231012.tex:167-168`) states that the
  mapping $\{a_1, \dots, a_\ell\} \mapsto (\boldsymbol{\mu}_1, \dots, \boldsymbol{\mu}_\ell)$ is
  a.e. locally identifiable.
- **Note**:
  1. When $\gamma$ is fixed, the first moment polynomial $\boldsymbol{\mu}_1(a) = (\gamma/2)^\ell$
     is constant as a function of $(a_1, \dots, a_\ell)$, so the $\ell \times \ell$ Jacobian
     matrix has identically zero first row, determinant zero everywhere, and the map is nowhere
     locally identifiable for any $\ell \ge 1$ and $\gamma \in \mathbb{R}$
     (`SymmetricMethod.lean`: `thm_independentinfluence_fixed_gamma_counterexample`).
  2. Conversely, if $\gamma$ is left free without quotienting out continuous gauge scaling, at
     $\ell = 1$ with $0 < c < 1$ the parameters $\alpha(t) = (c - t, c + t)$ for
     $|t| \le \min(c, 1 - c) > 0$ are distinct valid likelihoods in $[0, 1]^2$ all sharing the
     single observable moment $\boldsymbol{\mu}_1 = c$
     (`SymmetricMethod.lean`: `thm_independentinfluence_unquotiented_ell_one_counterexample`).
- **Repairs**: Two sharp amended versions are formalized in `SymmetricMethod.lean`:
  1. *Fixed $\gamma > 0$, shifted moments*: $a \mapsto (\boldsymbol{\mu}_2, \dots, \boldsymbol{\mu}_{\ell+1})$
     is Lebesgue-a.e. locally identifiable (`thm_independentinfluence_fixed_gamma_shifted`).
  2. *Free scale $\gamma$, $\ell + 1$ moments*: for $\ell \ge 1$,
     $(\gamma, a_1, \dots, a_\ell) \mapsto (\boldsymbol{\mu}_1, \dots, \boldsymbol{\mu}_{\ell+1})$
     is Lebesgue-a.e. locally identifiable (`thm_independentinfluence_free_scale`).

### 2. Proposition `P12` index bound (`231012.tex:355-359`)

- **Compiled claim**: States that for any $0 \le k \le n - 1$,
  $r_n = p_k r_{n - k - 1} - (\mathbf{x}^2 - \mathbf{y}) p_{k-1} r_{n - k - 2}$.
- **Note**: At $k = n - 1$, $r_{n - k - 2} = r_{-1}$, which is outside the domain
  $\mathbb{N}$ of $(r_m)_{m \ge 0}$. Even if an arbitrary real value $r_{-1}$ is substituted, at any
  point with $\mathbf{y} = \mathbf{x}^2$ and $\gamma \ne 2\mathbf{x}$ (in particular $\gamma = 1$,
  $\mathbf{x} = \mathbf{y} = 0$, $n = 1$, $k = 0$), the left-hand side equals $r_1 = \gamma$ while
  the right-hand side equals $2\mathbf{x}$
  (`GeneralRecurrence.lean`: `P12_boundary_counterexample`, `P12_boundary_counterexample_concrete`).
- **Formalization**: The identity for `genR` holds for $0 \le k \le n - 2$, i.e. $k + 2 \le n$
  (`GeneralRecurrence.lean`: `genR_split`), while the matching identity for `genPShift` holds for
  $0 \le k \le n - 1$, i.e. $k + 1 \le n$, because $p_{-1} = 1$ is defined (`genPShift_split`).

### 3. Lemma `L14` parity formula (`231012.tex:380-385`)

- **Compiled proof step**: Writes $r_n(0, \mathbf{y}) = \gamma \mathbf{y}^{\lfloor n/2 \rfloor}$
  when $n \equiv 0 \pmod 2$ and $\mathbf{y}^{\lfloor n/2 \rfloor}$ when $n \equiv 1 \pmod 2$.
- **Note**: The even and odd cases are swapped. Since $r_0(0, \mathbf{y}) = 1$,
  $r_1(0, \mathbf{y}) = \gamma$, and $r_n(0, \mathbf{y}) = \mathbf{y} r_{n-2}(0, \mathbf{y})$,
  for $\gamma \ne 1$ and $\mathbf{y} \ne 0$ we have $r_2(0, \mathbf{y}) = \mathbf{y} \ne \gamma \mathbf{y}$
  and $r_3(0, \mathbf{y}) = \gamma \mathbf{y} \ne \mathbf{y}$
  (`GeneralRecurrence.lean`: `L14_parity_counterexample`).
- **Formalization**: The corrected closed form `if Even n then y ^ (n / 2) else γ * y ^ (n / 2)` is
  proved in `genR_eval_zero_left`, and the lemma statement `L14` itself holds as stated
  (`L14_zeros_on_curves`).

### 4. Lemma `lem:int` base roots (`231012.tex:478`)

- **Compiled proof step**: States that the roots of $s_3$ and $s_4$ are
  $\beta_{3,1} = -3/4$ and $\beta_{4,1} = -1/4$.
- **Note**: The factor $\gamma^2$ is omitted. Under the standing assumption
  $\gamma \in (0, 1]$ (`231012.tex:448`), for any $\gamma > 0$ with $\gamma \ne 1$ we have
  $s_3(-3/4) \ne 0$ and $s_4(-1/4) \ne 0$
  (`GeneralRecurrence.lean`: `lem_int_base_roots_counterexample`).
- **Formalization**: The exact roots are $-3\gamma^2/4$ and $-\gamma^2/4$, used in the base case of
  `exists_lineS_interlacing_roots` and `lem_int_interlacing`.

### 5. Definition of $R_n$ and Observation `L01` (`231012.tex:603-607`)

- **Compiled proof definition**: Line 603 defines $R_n = \{ j \mid s_{2n}(c_j) = 0 \}$ (where
  $c_j$ is an atomic root of $s_{2j+1}$), and Observation `L01` (`231012.tex:606`) claims that
  $j \in R_n \implies j \le n$ and $s_{4n+2}(c_j) = 0 \iff j \in R_n$.
- **Note**: Under the literal even-index definition $s_{2n}(c_j) = 0$, Observation `L01`
  fails: for any $\gamma > 0$, $c_1$ (an atomic root of $s_3$) satisfies $s_6(c_1) = 0$ while
  $s_2(c_1) \ne 0$ (contradicting $s_{4\cdot 1+2}(c_1) = 0 \implies 1 \in R_1$), and similarly at
  $n = 3$, $s_6(c_1) = 0$ while $s_{14}(c_1) \ne 0$
  (`PerturbedRoots.lean`: `L01_literal_counterexample`).
- **Formalization**: Define $R_n = \{ j \mid s_{2n+1}(c_j) = 0 \}$ (`genRSet`, using 0-based index
  $2(n + 1) + 1$), matching the divisibility proof in `231012.tex:609-611`; then
  `L01_mem_RSet_le`, `L01_self_mem_RSet`, and `L01_mem_RSet_iff_eval_4n2` hold.

### 6. Perturbation sign inequalities (`231012.tex:622-629`, Eq. `INE`)

- **Compiled proof step**: Line 622 selects $d_i \in I_i$ satisfying simultaneous positivity
  $0 < s_{2k+1}(d_i) < \varepsilon_i$ and $0 < s_{4k+2}(d_i) < \varepsilon_i$ for all
  $k \in D_i$, and line 626 writes $s_{2n+1}(d_n) < \varepsilon_n < s_{2n+1}(d_k)$ without
  absolute values.
- **Note**: Already at $i = 1, k = 1$, at the simple root $c_1 = -\frac{3}{4}\gamma^2$ of
  $s_3$ and $s_6$, the derivatives have opposite signs: $s_3'(c_1) = 1 > 0$ whereas
  $s_6'(c_1) = -2\gamma^3 < 0$. Consequently, for every $d_1$ with $|d_1 - c_1| < \frac{2}{3}\gamma^2$,
  both $0 < s_3(d_1)$ and $0 < s_6(d_1)$ cannot hold simultaneously
  (`PerturbedRoots.lean`: `perturbation_pos_sign_counterexample`).
- **Formalization**: Replacing positivity with nonvanishing magnitude bounds
  $0 < |s_{2k+1}(d_i)| < \varepsilon_i$ and $0 < |s_{4k+2}(d_i)| < \varepsilon_i$ (as in Eq.
  `INE` on line 628) is achievable for all $\ell$ (`exists_perturbation_points`) and yields the
  required ratio bounds $|s_{2n+1}(d_n)/s_{2n+1}(d_k)| \le 1$ and
  $|s_{4n+2}(d_n)/s_{4n+2}(d_k)| \le 1$.

### 7. Lemma `L05` product range and exponent (`231012.tex:679-684, 693, 731, 733`)

- **Compiled statement**: Lemma `L05` (`231012.tex:682`) writes
  $\left|\mathrm{sign}(\pi)\prod_{i=1}^\ell b_{i, \pi(i)}\right| < \varepsilon M^{\ell^2 - 1}$
  for $\pi \in S_{2\ell} \setminus H$, and lines 693, 731, 733 repeat the upper limit $\ell$ and
  exponent $\ell^2 - 1$.
- **Note**: Because $B$ is a $2\ell \times 2\ell$ matrix, the determinant sum ranges over
  all $2\ell$ row indices $i$, giving one off-diagonal factor bounded by $\varepsilon M^{\ell - 1}$
  and $2\ell - 1$ remaining factors bounded by $M^\ell$, for total exponent
  $(\ell - 1) + \ell(2\ell - 1) = 2\ell^2 - 1$ rather than $\ell^2 - 1$ (and non-strict $\le$ to
  accommodate $M = 1, \varepsilon = 1$). At $\ell = 2, M = 2$, taking $\pi = (1\;2) \in S_4 \setminus H$
  yields a valid matrix satisfying Lemma `L04` whose permutation term has magnitude
  $\varepsilon \cdot 2^7 > \varepsilon \cdot 2^3$
  (`GeneralJacBounds.lean`: `L05_exponent_counterexample`).
- **Formalization**: Proved with product over `Fin (2 * ℓ)` and exponent `2 * ℓ ^ 2 - 1`
  (`L05_offDiag_perm_bound`, `sum_pairPermSubgroup_eq`, and `exists_det_ne_zero_genPoeMap` in
  `GeneralJacBounds.lean` and `GeneralIdentifiability.lean`).

## Source & Attribution

- **Title**: *Identifiability of Product of Experts Models*
- **Author(s)**: Spencer L. Gordon, Manav Kant, Eric Ma, Leonard J. Schulman, Andrei Staicu
- **Copyright**: Copyright © 2023 Spencer L. Gordon, Manav Kant, Eric Ma, Leonard J. Schulman, Andrei Staicu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.09397 (`arXiv:2310.09397v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Notes

- **Source version**: `arXiv:2310.09397v1` (compiled sources `231012.tex` and `latex-stuff.tex`;
  Figure `fig:gcd` in `roots.pdf` cross-checked via `fig_gcd_degree_check`).
- **Axioms**: Every theorem is proved under standard Lean axioms (`propext`, `Classical.choice`,
  `Quot.sound`) without external axioms.
- **Coverage**: All compiled mathematical definitions, observations, lemmas, propositions,
  theorems, and corollaries across Sections 1–3 and Appendix A are formalized:
  - *Section 1 & Preliminaries*: binary PoE conditional likelihood and prior PMFs (`poeLatentPMF`,
    `poeCondObsPMF`, `poeJointPMF`), observable joint moment factorizations, Hadamard-product
    rank-≤2 Hankel structure, discrete hyperoctahedral symmetries, and positive gauge normalization
    for both uniform and general priors.
  - *Section 2 (Uniform priors)*: the three-term recurrence `unifPoly` (`prop-recur`, `recur3`),
    Chebyshev specialization at $a = 1/4$, `obsp` degree/value/leading-sign properties, strict
    positive real root interlacing (`prop:characterizing univariate polynomials`), rational
    elimination for symmetric polynomial maps (`prop:identifiability of symmetric polynomials`), and
    both amended formulations of Theorem 1 (`thm:independentinfluence`) — shifted fixed-$\gamma$
    moments $(\boldsymbol{\mu}_2, \dots, \boldsymbol{\mu}_{\ell+1})$ and free-scale moments
    $(\gamma, a_1, \dots, a_\ell) \mapsto (\boldsymbol{\mu}_1, \dots, \boldsymbol{\mu}_{\ell+1})$.
  - *Section 3 (General priors)*: bivariate recurrences `genR` and `genPShift`, change of
    variables to $(\mathbf{x}, \mathbf{y})$, splitting identities (`P12`), curve and pairwise
    common-zero exclusions (`L14`, `L15`), restriction `lineS` to $\mathbf{x} = \gamma/2$ (`C21`,
    `T422`), negative simple root interlacing (`lsn`, `lem:int`), atomic polynomials `atomicPoly`
    (`hprods`), the Möbius-inversion degree formula $\deg h_n = \varphi(n)/2$, symbolic and
    line-restricted Jacobian identity (`NEWJ`, `L02`), divisibility set `genRSet` (`L01`),
    compact bounds and perturbation construction (`INE`), entrywise and off-diagonal permutation
    bounds (`L04`, `L05`), off-$R_n$ and diagonal block determinant estimates (`E10`, `L06`), and
    Theorem 2 (`thm:ind-inf-genl`) for both fixed $\gamma > 0$ (`thm_ind_inf_genl`) and free-scale
    parameters including $q_1$ (`thm_ind_inf_genl_free_scale`).
  - *Appendix A (Rational criterion)*: constant-rank non-identifiability via the Inverse Function
    Theorem (`not_locallyIdentifiableAt_of_det_jacobian_eq_zero`) and Theorem `blowup` (`Jac-cond`)
    over both $\mathbb{C}$ (`blowup_only_if`, `blowup_if`, `blowup_iff`) and $\mathbb{R}$
    (`blowup_real_ae`, `blowup_real_iff`).
- **Discrepancies & repairs**: Several statements and proof steps in `arXiv:2310.09397v1` require
  hypotheses or index/exponent corrections (most notably Theorem `thm:independentinfluence`,
  `P12`, `L01`, `INE`, and `L05`). Each discrepancy is documented in
  `## Formalization Notes` alongside compiling counterexamples and amended theorems.
- **Outside theorem scope**: Informal discussion in the introduction (RBM exponential-family
  correspondence, experimental motivation) and the unproved "Open questions" section contain no
  theorems and are not formalized beyond the discrete PoE probability model itself.

## Module Map

- `Papers/arxiv_2310_09397/` — Top-level module exporting all nine leaves below.
- [`Model.lean`](Papers/arxiv_2310_09397/Model.lean) — PoE conditional/prior/joint PMFs, moment sums and factorizations,
  Hankel Hadamard products (`singleHankel_rank_le_two`), hyperoctahedral and gauge symmetries, and
  gauge normalization (`exists_uniform_gauge_normalization`, `exists_general_gauge_normalization`).
- [`UniformPoly.lean`](Papers/arxiv_2310_09397/UniformPoly.lean) — Uniform-prior recurrence `unifPoly`, Chebyshev relation,
  `obsp`, and positive real root interlacing (`prop_characterizing_univariate_polynomials`).
- [`SymmetricMethod.lean`](Papers/arxiv_2310_09397/SymmetricMethod.lean) — Polynomial Jacobian local identifiability via
  IFT and zero-locus measure zero, `orderAt` on `RatFunc`, `prop_identifiability_of_symmetric_polynomials`,
  counterexamples for `thm:independentinfluence`, and both adjusted formulations
  (`thm_independentinfluence_fixed_gamma_shifted`, `thm_independentinfluence_free_scale`).
- [`GeneralRecurrence.lean`](Papers/arxiv_2310_09397/GeneralRecurrence.lean) — Bivariate recurrences `genR`/`genPShift`,
  change of variables, `P12` (+ boundary counterexample), `L14` (+ parity counterexample), `L15`,
  `lineS`, `C21`, `T422`, `lsn`, and `lem:int` (+ base-root counterexample).
- [`AtomicPoly.lean`](Papers/arxiv_2310_09397/AtomicPoly.lean) — Atomic polynomials `atomicPoly` (`hprods`), coprimality,
  Möbius-inversion degree formula $\varphi(n)/2$, `atomicRoot_eval_lineS_iff`, and Figure `fig:gcd`
  degree verification (`fig_gcd_degree_check`).
- [`PerturbedRoots.lean`](Papers/arxiv_2310_09397/PerturbedRoots.lean) — `genF`, `genG`, `NEWJ`, `L02`, `genRSet`, `L01`
  (+ even-index counterexample), positivity counterexample for `INE`, compact bounds, and
  inductive perturbation points (`exists_perturbation_points`).
- [`RationalCriterion.lean`](Papers/arxiv_2310_09397/RationalCriterion.lean) — Constant-rank non-identifiability and
  Appendix A Theorem `blowup` (`blowup_iff`, `blowup_real_ae`, `blowup_real_iff`).
- [`GeneralJacBounds.lean`](Papers/arxiv_2310_09397/GeneralJacBounds.lean) — General-prior moment map `genPoeMap`, line
  point `evalPointOfLine`, row-scaled Jacobian `scaledGenJac`, entrywise bound `L04`, subgroup
  `pairPermSubgroup`, and off-diagonal permutation bound `L05` (+ exponent counterexample).
- [`GeneralIdentifiability.lean`](Papers/arxiv_2310_09397/GeneralIdentifiability.lean) — Block determinant identity over
  `pairPermSubgroup`, `E10`, `L06`, nonsingularity (`exists_det_ne_zero_genPoeMap`), and Theorem 2
  (`thm_ind_inf_genl`, `thm_ind_inf_genl_free_scale`).
