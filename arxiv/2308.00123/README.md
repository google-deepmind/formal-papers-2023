# On the Distribution of the Norm of Partitions (`arXiv:2308.00123`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Walter Bridges and William Craig,
*On the distribution of the norm of partitions* (`arXiv:2308.00123`, *The Ramanujan Journal*,
2025, DOI `10.1007/s11139-024-00969-5`).

## Formalization Notes

The notes below record mathematical discrepancies between claims or intermediate steps in the compiled
source (`main.tex`, `arXiv:2308.00123`; published in *The
Ramanujan Journal*, 2025, DOI `10.1007/s11139-024-00969-5`) and the exact statements verified
in Lean 4.

### 1. Variance Inequality and Non-Convergence Justification in Remark 1.3(2) (`main.tex`, line 208)

- **Compiled statement**: Remark 1.3(2) (`main.tex`, line 208) writes:
  > Since the inequality $\textnormal{Var}(E_n) := E_n(N)^2 - E_n(N^2) \ge 0$ fails for
  > sufficiently large $n$, no rescaling of $N$ can converge to a non-trivial distribution on
  > $[0, \infty)$.

  Two mathematical discrepancies appear in this formulation:
  1. **Variance sign reversal**: The variance of $N$ under the uniform measure on partitions of
     $n$ is $\mathrm{Var}_n(N) = E_n(N^2) - E_n(N)^2 \ge 0$ (which holds for all $n \ge 0$),
     whereas the negated expression $E_n(N)^2 - E_n(N^2) = -\mathrm{Var}_n(N)$ is strictly
     negative for every $n \ge 2$, not merely for sufficiently large $n$.
  2. **Missing moment-convergence / $L^2$-boundedness condition**: The true asymptotic consequence
     of Theorem 1.2 is $E_n(N)^2 / E_n(N^2) \to 0$ as $n \to \infty$ (equivalently
     $E_n(N^2) / E_n(N)^2 \to \infty$). Without an additional integrability condition (such as
     convergence of the first two moments as in the method of moments, or uniform $L^2$
     boundedness of the rescaled laws), the conditions $E[X_n]^2 - E[X_n^2] < 0$ and
     $E[X_n]^2 / E[X_n^2] \to 0$ do not by themselves preclude weak convergence on $[0, \infty)$
     to a non-trivial probability distribution.
- **Counterexamples**:
  - For partitions at $n = 2$, $E_2(N) = 3/2$ and $E_2(N^2) = 5/2$, giving
    $E_2(N)^2 - E_2(N^2) = -1/4 < 0$ (`Papers.arxiv_2308_00123.normMoment_two_reversed_variance_lt_zero`
    in `Papers/arxiv_2308_00123/Errata.lean`), and more generally
    `normMoment_one_sq_sub_normMoment_two_lt_zero` for all $n \ge 2$ (`Distribution.lean`).
  - For probability laws on $[0, \infty)$, the sequence
    $\mu_n = \frac{1 - 1/(n+2)}{2}(\delta_1 + \delta_2) + \frac{1}{n+2}\delta_{n+2}$
    (`Papers.arxiv_2308_00123.counterexampleLaw` in `Papers/arxiv_2308_00123/Errata.lean`)
    satisfies $(\int x\,\mathrm{d}\mu_n)^2 - \int x^2\,\mathrm{d}\mu_n < 0$ for all $n$ and
    $(\int x\,\mathrm{d}\mu_n)^2 / \int x^2\,\mathrm{d}\mu_n \to 0$, yet converges weakly in
    `MeasureTheory.ProbabilityMeasure ℝ` to the non-trivial law $\frac{1}{2}(\delta_1 + \delta_2)$
    (`Papers.arxiv_2308_00123.counterexampleLaw_nontrivial_limit`).
- **Resolution**: `Papers.arxiv_2308_00123.normVariance_pos` proves the true variance
  $\mathrm{Var}_n(N) > 0$ for $n \ge 2$, `tendsto_normMoment_one_sq_div_normMoment_two` proves
  $E_n(N)^2 / E_n(N^2) \to 0$, and
  `tendsto_rescaledPartitionNormLaw_dirac_zero_of_bdd_second_moment` together with
  `eq_dirac_zero_of_moment_tendsto` (`Papers/arxiv_2308_00123/Distribution.lean`) prove that any
  $L^2$-bounded or moment-convergent rescaling $N / a_n$ ($a_n > 0$) on $[0, \infty)$ collapses
  to $\delta_0$.

### 2. Meromorphic Continuation Disc and Pole Exponent in Proof of Theorem 1.2 (`main.tex`, line 237)

- **Compiled statement**: In the proof of Theorem 1.2 (`main.tex`, line 237), the source writes:
  > Thus, $F_\ell(q)$ has a meromorphic continuation to $|q| < 2^{-\frac{1}{2}}$ with simple
  > poles at $q = e^{\frac{2\pi i j}{3}} 3^{-\frac{\ell}{k}}$ for $1 \le j \le 3$.

  Two discrepancies appear in this sentence:
  1. **Runner-up singularity radius**: The runner-up singularities from $k = 2$ and $k = 4$ lie at
     $|q| = 2^{-\ell/2} = 4^{-\ell/4}$, not $2^{-1/2}$. Whenever $\ell \ge 2$, we have
     $2^{-\ell/2} < 2^{-1/2}$, so the open disc $|q| < 2^{-1/2}$ contains additional poles of
     $F_\ell(q)$ outside the three $k = 3$ poles.
  2. **Exponent typo**: The pole radius at $k = 3$ is $3^{-\ell/3}$ (as written later on line 239),
     not $3^{-\ell/k}$.
- **Counterexample**: For every $\ell \ge 2$ (specialized to $\ell = 2$ in
  `Papers.arxiv_2308_00123.momentEulerProd_two_pole_in_inv_sqrt_two_ball` in
  `Papers/arxiv_2308_00123/Errata.lean`), $q = 2^{-\ell/2}$ satisfies
  $|q| < 2^{-1/2}$, $q \notin \mathrm{poleSet}(\ell)$, $1 - 2^\ell q^2 = 1 - 4^\ell q^4 = 0$,
  and $\|F_\ell(q)\| \to \infty$ as $q \to (2^{-\ell/2})^-$, so $F_\ell$ has a pole of order $2$
  at $q = 2^{-\ell/2}$ strictly inside $|q| < 2^{-1/2}$.
- **Resolution**: `Papers.arxiv_2308_00123.meromorphicOn_momentGenFun` and
  `hasSimplePolesOnBall_momentGenFun` (`Papers/arxiv_2308_00123/GeneratingSeries.lean`) establish
  the sharp simple-pole continuation on $|q| < 2^{-\ell/2}$ (`outerRadius ℓ`) with simple poles
  at `polePoint ℓ j = exp(2π i j / 3) * 3 ^ (-ℓ / 3)`.

## Source & Attribution

- **Title**: *On the distribution of the norm of partitions*
- **Author(s)**: Walter Bridges, William Craig
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2308.00123 (`arXiv:2308.00123v1`); DOI: https://doi.org/10.1007/s11139-024-00969-5; The Ramanujan Journal (Rank #211)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, propositions, main theorems, proofs, and mathematical distribution claims from
`main.tex` (`arXiv:2308.00123`) are formalized inside
`namespace Papers.arxiv_2308_00123` and proved unconditionally under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`):

- **Formalized results**:
  - Partition norm $N(\lambda)$ on `Nat.Partition n` (positive parts, consistent with
    $\prod_{k \ge 1}$ in the generating series) and Proposition 1.1 giving the
    maximum norm $M_n$ modulo $3$ for $n > 1$ (bridged to `Combinatorics.maxPartProduct`).
  - Moment generating series $F_\ell(q)$, Euler infinite-product representation on $|q| < 1$,
    extremality of $k = 3$ for $k \mapsto k^{-\ell/k}$ with runner-up radius $2^{-\ell/2}$,
    meromorphic continuation to $|q| < 2^{-\ell/2}$, and simple-pole residues at
    $\zeta_j = e^{2\pi i j/3} 3^{-\ell/3}$.
  - Theorem 1.2: reality and strict positivity of $c_\ell^{(n_0)}$
    for $\ell \ge 1$ and the asymptotic equivalence
    $E_n(N^\ell) \sim c_\ell^{(n_0)} 3^{\ell n/3} / p(n)$ as $n \to \infty$ (over $\mathbb{C}$,
    $\mathbb{R}$, and integer-indexed $\ell, n$).
  - Abstract and Remark 1.3(2): norm variance $\mathrm{Var}_n(N) = E_n(N^2) - E_n(N)^2 > 0$ for
    $n \ge 2$, ratio collapse $E_n(N)^2 / E_n(N^2) \to 0$, and weak convergence collapse of
    method-of-moments / $L^2$-bounded rescalings $N / a_n$ to $\delta_0$ on $[0, \infty)$.
- **Additional remarks and numerical table**:
  - The motivational Hardy–Ramanujan asymptotic for $p(n)$ quoted in the Introduction is
    background context not used in Theorem 1.2 (which retains $p(n)$ explicitly in the
    denominator).
  - Table 1 lists decimal approximations of $c_\ell^{(n_0)}$ ($1 \le \ell \le 10$);
    the exact constant formulas and residue periodicity $c_\ell^{(3)} = c_\ell^{(0)}$ are
    formalized symbolically in `Defs.lean`.
  - Remarks 1.3(1) and 1.3(3) discuss informal extensions to higher-order expansions and general
    multiplicative statistics; the quantitative little-$o$ error estimate underlying higher-order
    polar subtraction is proved in `isLittleO_partitionCount_mul_normMoment_sub`.

## Module Map

- **`Papers/arxiv_2308_00123/`**: top-level umbrella re-exporting all five submodules.
- **`Papers/arxiv_2308_00123/Defs.lean`** (Introduction, Proposition 1.1, constants):
  `partitionCount`, `partitionNorm`, `maxPartitionNorm`, Proposition 1.1
  (`maxPartitionNorm_of_mod_three_eq_zero`, `maxPartitionNorm_of_mod_three_eq_one`,
  `maxPartitionNorm_of_mod_three_eq_two`, `maxPartitionNorm_real_eq`), `uniformPartitionPMF`,
  `uniformExpectation`, `normMoment`, `normMomentInt`, `momentConst`, `momentConstInt`, and
  modulo-3 periodicity (`momentConst_three`, `momentConst_mod_three`).
- **`Papers/arxiv_2308_00123/GeneratingSeries.lean`** (Proof of Theorem 1.2, lines 231–243):
  `normMomentSeries`, `normMomentSeries_eq_genFun`, `hasProd_normMomentSeries`, `outerRadius`,
  `poleRadius`, `poleRadius_lt_outerRadius`, `outerRadius_le_pow_neg_div`,
  `strictMonoOn_rpow_neg_div`, `nonThreeEulerProd`, `momentGenFun`, `momentEulerProd`,
  `momentGenFun_eq_momentEulerProd`, `differentiableOn_momentEulerProd`, `polePoint`, `poleSet`,
  `poleCoeff`, `hasSimplePolesOnBall_momentGenFun`, `meromorphicOn_momentGenFun`, and
  `isEquivalent_momentGenFun_at_pole`.
- **`Papers/arxiv_2308_00123/MomentsTheorem.lean`** (Theorem 1.2, ):
  `sum_poleSet_poleCoeff_mul_inv_pow`, `isLittleO_partitionCount_mul_normMoment_sub`,
  `momentConst_im_eq_zero`, `momentConst_re_pos`, `partitionCount_mul_normMoment_isEquivalent`,
  `normMoment_isEquivalent_complex`, `normMoment_isEquivalent`, `normMomentInt_isEquivalent`, and
  `normMomentInt_isEquivalent_int`.
- **`Papers/arxiv_2308_00123/Distribution.lean`** (Abstract and Remark 1.3(2)):
  `normVariance`, `normVariance_pos`, `tendsto_normMoment_one_sq_div_normMoment_two`,
  `rescaledPartitionNormLaw`, `tendsto_rescaled_first_moment_zero_of_bdd_second_moment`,
  `tendsto_rescaled_tail_zero_of_bdd_second_moment`,
  `tendsto_rescaledPartitionNormLaw_dirac_zero_of_bdd_second_moment`,
  `eq_dirac_zero_of_bdd_second_moment`, `eq_dirac_zero_of_moment_tendsto`, and
  `tendsto_rescaledPartitionNormLaw_sqrt_second_moment`.
- **`Papers/arxiv_2308_00123/Errata.lean`** and **`## Formalization Notes`**:
  statement discrepancies in Remark 1.3(2) and line 237, accompanied by compiling
  counterexamples on genuine carriers.

### Supporting Reusable Modules

- **`PaperLib/Combinatorics/Analytic/MeromorphicTransfer.lean`**: multi-pole meromorphic
  singularity subtraction and Taylor-coefficient transfer on complex open discs
  (`Combinatorics.Analytic.HasSimplePolesOnBall`, `exists_differentiableOn_sub_principalParts`,
  `isLittleO_coeff_sub_sum_inv_pow`, `isEquivalent_coeff_of_sphere`).
- **`PaperLib/Combinatorics/Enumerative/MaxPartProduct.lean`**: upstream extremal bounds and
  closed-form evaluation of `Combinatorics.maxPartProduct` modulo $3$.
