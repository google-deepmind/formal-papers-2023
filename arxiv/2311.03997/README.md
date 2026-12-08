# On a Conjecture of Ramírez Alfonsín and Skałba III

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization under standard Lean axioms of Yuchen Ding and Takao Komatsu,
*On a conjecture of Ramírez Alfonsín and Skałba III* (`arXiv:2311.03997v1`).

## Formalization Notes

See `## Formalization Notes` (`None.`).

## Source & Attribution

- **Title**: *On a conjecture of Ram\'{\i}rez Alfons\'{\i}n and Ska{\l}ba III*
- **Author(s)**: Yuchen Ding, Takao Komatsu
- **Copyright**: Copyright © 2023 Yuchen Ding, Takao Komatsu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.03997 (`arXiv:2311.03997v1`, submitted 2023-11-07); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Main Results

For coprime integers $1 < c < d$ and any nonnegative integer $\ell$, let $S_\ell(c, d)$ be the
$\ell$-numerical semigroup of natural numbers admitting strictly more than $\ell$ nonnegative
integer solutions $(x, y)$ to $c x + d y = n$, let $g_\ell(c, d) = (\ell + 1) c d - c - d$ be the
$\ell$-Frobenius number, and let $\pi_{\ell,c,d}$ be the number of primes in
$\mathcal{N}_\ell(c, d) = \{n \in \mathbb{N} \mid n \le g_\ell(c, d),\; n \in S_\ell(c, d)\}$.

Every definition, lemma, proposition, and theorem in `arXiv:2311.03997v1` is proved directly in
Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external
conjectures or extra axioms:

- **$\ell$-Frobenius formula**:
  `Papers.arxiv_2311_03997.isGreatest_ellFrobenius` proves that
  $g_\ell(c, d) = (\ell + 1) c d - c - d$ is the greatest natural number outside $S_\ell(c, d)$.
- **Lemmas 2.1–2.3**:
  `dvd_sub_of_mul_add_eq`, `exists_repr_of_twoVarRepCount_eq`,
  `exists_repr_of_twoVarRepCount_eq_succ`, and `ellPrimeCount_eq_sum_repr`.
- **Proposition 2.1**:
  `ellPsi_isEquivalent`, `tendsto_ellPsi_div_half_ellFrobenius`, and
  `ellPsi_sub_half_ellFrobenius_eventually` prove $\psi_{\ell,c,d} \sim g_0(c, d) / 2$ as
  $c \to \infty$ over coprime $1 < c < d$, combining the Hardy--Littlewood circle method
  ($c \ge (\log g_0(c, d))^{43}$, $Q = (\log g_0(c, d))^{14}$) with the Siegel--Walfisz theorem
  in arithmetic progressions ($c \le (\log g_0(c, d))^{43}$).
- **Theorem 1.1**:
  `ellPrimeCount_isEquivalent`, `tendsto_ellPrimeCount_div_primeCounting`, and
  `ellPrimeCount_sub_primeCounting_div_eventually` prove
  $$
    \pi_{\ell,c,d} \sim \frac{\pi\bigl(g_\ell(c, d)\bigr)}{2\ell + 2}
    \qquad (\text{as } c \to \infty,\; 1 < c < d,\; \gcd(c, d) = 1).
  $$

## Section-to-Module Map

| Paper section / result | Lean module | Key declarations |
|---|---|---|
| §1–§2 (`eq:ell-frob`, Lemmas 2.1–2.3, Sylvester duality) | `Papers/arxiv_2311_03997/Frobenius.lean` | `twoVarRepCount`, `ellSemigroup`, `ellFrobenius`, `isGreatest_ellFrobenius`, `dvd_sub_of_mul_add_eq`, `exists_repr_of_twoVarRepCount_eq`, `ellRestrictedSet`, `ellPrimeCount`, `ellPsi`, `ellTheta`, `ellPrimeCount_eq_sum_repr`, `two_mul_card_rep_Ioc_zero_ellFrobenius` |
| §3 (Exponential-sum bounds for $h(\alpha)$, $t(\alpha)$) | `Papers/arxiv_2311_03997/ExpSumBounds.lean` | `hSum`, `tSum`, `integral_norm_hSum_neg_le`, `integral_tSum_mul_hSum_neg_tail_le`, `norm_hSum_neg_majorArc_le` |
| §3.1 (Orthogonality `eq:12`, dissection `new1`, minor arcs `new2`) | `Papers/arxiv_2311_03997/MinorArcs.lean` | `fSum`, `ellPsi_eq_integral_fSum_mul_hSum_neg`, `shiftedMajorArc`, `shiftedMajorArcUnion`, `shiftedMinorArcs`, `integral_fSum_mul_hSum_neg_eq_major_add_minor`, `norm_integral_shiftedMinorArcs_le` |
| §3.2 (Major arcs `new3`–`new7`, Abel summation, PNT) | `Papers/arxiv_2311_03997/MajorArcs.lean` | `majorArcRemainder`, `integral_shiftedMajorArcUnion_eq_principal_add_remainder`, `fTilde`, `rho`, `sum_Ioc_rho_mul_stdExp_eq`, `integral_principalMajorArc_asymptotic`, `norm_majorArcRemainder_le`, `integral_shiftedMajorArcUnion_asymptotic` |
| §3.3 (Regimes `new8`, `new9`, Proposition 2.1 `prp1`) | `Papers/arxiv_2311_03997/WeightedAsymptotic.lean` | `ellPsi_sub_half_ellFrobenius_large_c`, `ellPsi_sub_half_ellFrobenius_small_c`, `ellPsi_sub_half_ellFrobenius_eventually`, `coprimePairFilter`, `instNeBotCoprimePairFilter`, `ellPsi_isEquivalent`, `tendsto_ellPsi_div_half_ellFrobenius` |
| §4 (Partial summation `E1`–`E5`, Theorem 1.1 `th1`) | `Papers/arxiv_2311_03997/PrimeAsymptotic.lean` | `ellPrimeCount_eq_ellTheta_div_log_add_integral`, `integral_ellTheta_div_mul_log_sq_le`, `ellPsi_sub_ellTheta_le_mul_sqrt`, `ellPrimeCount_sub_ellPsi_div_log_le`, `ellPrimeCount_isEquivalent_half_div_log`, `primeCounting_ellFrobenius_isEquivalent`, `ellPrimeCount_isEquivalent`, `tendsto_ellPrimeCount_div_primeCounting`, `ellPrimeCount_sub_primeCounting_div_eventually` |
| Root export | `Papers/arxiv_2311_03997/` | Re-exports all six submodules |
