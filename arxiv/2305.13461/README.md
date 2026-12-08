# Transcendental Analytic Functions With Rational Coefficients Mapping $\mathbb{Q}$ Into Itself

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A Note On Transcendental Analytic Functions With Rational Coefficients Mapping $\mathbb{Q}$ Into Itself*
- **Author(s)**: Jean Lelis, Diego Marques, Carlos Gustavo Moreira, Pavel Trojovský
- **Copyright**: Copyright © 2023 Jean Lelis, Diego Marques, Carlos Gustavo Moreira, Pavel Trojovský (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.13461 (`arXiv:2305.13461v1`, dated 2023-05-22 in local source metadata; no explicit version suffix is recorded); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of the main theorem, corollary, and supporting constructions of `arXiv:2305.13461`, proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

The paper investigates Mahler's 1984 problem on transcendental entire functions preserving the set of Liouville numbers $\mathbb{L}$ and the related rational-denominator growth question for transcendental functions mapping $\mathbb{Q}$ into $\mathbb{Q}$. Its main results establish:

1. **Main Theorem**: For every positive integer $t \ge 1$ and neighborhood $\Omega \subseteq \mathbb{C}$ of the origin, there is no transcendental function $f(z) = \sum_{k \ge 0} a_k z^k \in \mathbb{C}[[z]]$, analytic in $\Omega$, with $a_k \in \mathbb{Q}$ for $0 \le k \le t$, $f(\mathbb{Q} \cap \Omega) \subseteq \mathbb{Q}$, and $\mathrm{den}(f(p/q)) = O(q^{t/2})$ as $q \to \infty$ ($p/q \in \Omega$).
2. **Corollary**: For every positive integer $t \ge 1$, there is no transcendental entire function $f(z) \in \mathbb{Q}[[z]]$ with $f(\mathbb{Q}) \subseteq \mathbb{Q}$ and $\mathrm{den}(f(p/q)) = O(q^t)$ as $q \to \infty$.

Two open questions stated in Section 1 of the paper—Mahler's question on Liouville numbers (`MahlerLiouvilleQuestion`) and the general complex-coefficient denominator-growth question (`RationalDenGrowthQuestion`)—are formalized as `Prop` predicates rather than assertions; Corollary 1 shows that any positive answer to `RationalDenGrowthQuestion t` for $t > 0$ must have at least one irrational Taylor coefficient at $0$ (`rationalDenGrowthQuestion_implies_exists_irrational_taylorCoeff`).

## Proof Notes

- **Uniform treatment of even and odd $t \ge 1$**: Rather than reducing to even exponents $2t$, the formalization proves the main theorem directly for every integer $t \ge 1$ using Padé degrees $d_P = \lfloor t/2 \rfloor$ and $d_Q = \lfloor (t + 1)/2 \rfloor$, which yields the exponent gap $(t + 1 - j) - (d_Q - j + t/2) \ge 1/2 > 0$ uniformly across both parities.
- **Explicit rational denominator clearing**: Common denominators $D \in \mathbb{Z}_{>0}$ of the rational Padé coefficients are cleared explicitly (`exists_common_den_poly_pair`) when forming the Diophantine lower bound at $z = 1/M$.
- **Transcendence notions**: Both formal-power-series transcendence of `TauCeti.taylorSeries f 0` over $\mathbb{C}[z]$ (for arbitrary neighborhoods $\Omega$ of $0$) and function-level polynomial non-relation on open connected domains (`IsTranscendentalOn`) or entire functions (`Complex.IsTranscendentalEntire`) are formalized and proved equivalent on their natural domains.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** Open questions `MahlerLiouvilleQuestion` and `RationalDenGrowthQuestion` are formalized as `Prop` definitions; `rationalDenGrowthQuestion_implies_exists_irrational_taylorCoeff` takes `RationalDenGrowthQuestion t` as an explicit hypothesis.

## Module Map

| Source section | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 1 (Liouville set $\mathbb{L}$, open questions, transcendence definitions) | [Defs.lean](Papers/arxiv_2305_13461/Defs.lean) | `IsLiouvilleSeq`, `IsLiouvillePairSeq`, `liouvilleSet`, `ratDenℂ`, `IsTranscendentalOn`, `MahlerLiouvilleQuestion`, `RationalDenGrowthQuestion`, `isTranscendentalOn_iff_transcendental_taylorSeries`, `isTranscendentalEntire_iff_transcendental_taylorSeries`, `transcendental_taylorSeries_exp` |
| Section 2 (Padé linear system and Diophantine lower bound) | [PadeApprox.lean](Papers/arxiv_2305_13461/PadeApprox.lean) | `exists_pade_approx_rat`, `exists_common_den_poly_pair`, `pade_eval_lower_bound` |
| Sections 1–2 (Main theorem, Corollary 1, sharpness witness) | [MainTheorem.lean](Papers/arxiv_2305_13461/MainTheorem.lean) | `analyticAt_sub_poly_bound`, `not_transcendental_taylorSeries_of_rat_den_bound`, `not_transcendental_taylorSeries_of_isBigO_ratDen`, `not_transcendentalOn_of_isBigO_ratDen`, `not_transcendentalEntire_of_rat_coeffs_of_isBigO_ratDen`, `not_transcendental_taylorSeries_entire_of_rat_coeffs_of_isBigO`, `not_rationalDenGrowthQuestion_with_rat_coeffs`, `inv_one_sub_two_mul_witness` |
| Section 1 (Domain, power-series, real-exponent, and polynomial witness corollaries) | [Corollaries.lean](Papers/arxiv_2305_13461/Corollaries.lean) | `not_transcendentalOn_of_nhds_of_isBigO_ratDen`, `not_transcendentalOn_connectedComponent_of_isBigO_ratDen`, `not_transcendental_powerSeries_of_isBigO_ratDen`, `not_transcendentalEntire_of_rat_coeffs_of_isBigO_ratDen_real`, `pow_witness_cor1` |
| Umbrella entry point | [Papers/arxiv_2305_13461/](Papers/arxiv_2305_13461/) | Re-exports `Defs`, `PadeApprox`, `MainTheorem`, and `Corollaries` |
