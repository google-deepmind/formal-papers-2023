# Formalization of `arXiv:2308.14736`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **The Artin-Hasse series and Laguerre polynomials modulo a prime** (`arXiv:2308.14736`) by Marina Avitabile and Sandro Mattarei.

## Formalization Notes

Formalization notes for Marina Avitabile and Sandro Mattarei, *The Artin-Hasse series and Laguerre polynomials modulo a prime* (`arXiv:2308.14736`, submitted `2023-08-28`). All numbered results of the paper (Theorem 1, Proposition 2, Proposition 3, Proposition 4, Theorem 5, Lemma 6, and Remark 7) hold as stated. The two items below record minor typographical and index-bound discrepancies in the proof text and concluding remark (Remark 8) encountered during formalization.

1. **Modulus exponent typo in proof of Theorem 1** (Section 3, `G_x_.tex`, lines 391–393):
   - *Source text*: Under the ring homomorphism $\mathbb{F}_p[\alpha, X] \to \mathbb{F}_p[[X]]$ mapping $\alpha \mapsto -T(X)$ and $X \mapsto X$, the proof writes *"noting that the modulus $X - (\alpha^p - \alpha)$ belongs to its kernel"*.
   - *Discrepancy and disproof*: Evaluating $X - (\alpha^p - \alpha)$ at $\alpha = -T(X)$ yields $X - X^p \neq 0$ in $\mathbb{F}_p[[X]]$ (with coefficient $1$ at $X^1$), formalized as `X_sub_neg_frobeniusTail_pow_sub_ne_zero` in `Papers/arxiv_2308_14736/LaguerreSeries.lean`.
   - *Resolution*: As stated in Lemma 6 (`G_x_.tex`, line 365), the intended modulus is $X^p - (\alpha^p - \alpha)$, whose image vanishes (`neg_frobeniusTail_pow_sub_neg_frobeniusTail`, applied in `laguerreSeries_mul_rescale_neg_one`).

2. **Index bounds in the Concluding Remark (Remark 8)** (Section 3, `G_x_.tex`, lines 536–543):
   - *Source text*: After noting that Equation (6) may be read modulo $p$ when $n$ is not a multiple of $p$, the remark writes *"Writing $n = rp + k$, with $0 \le k < p$, a recursive application of Equation (6) shows that $a_{rp+k}$ may eventually be computed from the coefficients $a_{ip}$ for $i < r$."*
   - *Discrepancies and disproofs*:
     - At $k = 0$, $n = rp$ is divisible by $p$, so $n \equiv 0 \pmod p$ is non-invertible and the cleared-denominator mod-$p$ recurrence $(rp) x = \sum_{i : p^i \le rp} a_{rp - p^i}$ holds identically for every $x \in \mathbb{F}_p$ without determining $a_{rp}$ (for example, at $p = 3$, $r = 1$, $a_3 = 2 \neq 0$; formalized in `counterexample_concluding_remark_k_zero` in `Papers/arxiv_2308_14736/CoefficientFormula.lean`).
     - For $0 < k < p$ and $0 \le r < p$, both Equation (6) (at $n = rp + 1$) and the $j = 0$ summand $(-1)^{k+1} {p - k \brack 1} c_{rp} = (-1)^{k+1}(p - k - 1)!\,c_{rp}$ of Proposition 4 depend nontrivially on $a_{rp}$ ($i = r$), since $(p - k - 1)! \not\equiv 0 \pmod p$ (`coeff_j0_mul_add_ne_zero`). In `counterexample_concluding_remark_index_bound`, two sequences `ℕ → ZMod 3` satisfying `u 0 = 1` and the mod-$3$ recurrence of Equation (6) away from multiples of $3$ for all $n \le 4$ agree for all $i < 1$ (`i = 0`) yet differ at $n = 4 = 1 \cdot 3 + 1$ because they differ at $3$.
   - *Resolution*: `Papers/arxiv_2308_14736/CoefficientFormula.lean` formalizes the amended bounds $0 < k < p$ (`artinHasseModCoeff_mul_add_recurrence`) and $0 \le i \le r$ (`artinHasseModCoeff_mul_add_eq_of_eq_mul`).

## Source & Attribution

- **Title**: *The Artin-Hasse series and Laguerre polynomials modulo a prime*
- **Author(s)**: Marina Avitabile, Sandro Mattarei
- **Copyright**: Copyright © 2023 Marina Avitabile, Sandro Mattarei (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.14736 (`arXiv:2308.14736v1`, submitted `2023-08-28`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, constructions, lemmas, propositions, theorems, and remarks in `arXiv:2308.14736` are formalized inside `namespace Papers.arxiv_2308_14736` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`). All background results cited from the literature (the Kanesaka–Sekiguchi recurrence, weak functional equations for $E_p(X)$ and $L_{p-1}^{(\alpha)}(X)$, Mattarei's characterization of $E_p(cX) G(X^p)$, and the weak exponential property of $S(X)$) are proved directly from `Mathlib`, `TauCeti`, and `PaperLib` carriers. Two minor typographical and index-bound discrepancies in the proof text of Theorem 1 and the Concluding Remark (Remark 8) are documented with compiling disproofs and adjusted formulations in `## Formalization Notes`.

## Module Map

| Module | Contents & Source Correspondence |
|:--- |:--- |
| `Papers/arxiv_2308_14736/StirlingHelpers.lean` | Unsigned Stirling-number binomial convolution, shifted rising Pochhammer expansions, prime-row Stirling reductions, and Wilson factorial reflection modulo `p`. |
| `Papers/arxiv_2308_14736/ArtinHasseQ.lean` | Rational Artin–Hasse series `Dwork.artinHasseSeries p`, exponential–tail decomposition `AH(X) = exp(X) AH(X^p)^{1/p}`, partial-product approximation, Kanesaka–Sekiguchi rational recurrence (Equation (6)), odd-prime inversion, and Dieudonné–Dwork $p$-integrality. |
| `Papers/arxiv_2308_14736/ArtinHasse.lean` | $p$-adic integer Artin–Hasse series `padicArtinHasseSeries p`, mod-$p$ reduction `artinHasseMod p`, odd-prime inversion $E_p(X) E_p(-X) = 1$, mod-$2$ even-index recurrence (Remark 7), and mod-$p$ ODE. |
| `Papers/arxiv_2308_14736/WeakFunctionalEq.lean` | Bivariate degree-divisibility support predicate `IsMulDegreeSupport`, weak exponential quotient `weakExpQuotient`, weak functional equation for $E_p(X)$ (Equation (7)), and Mattarei's exponential characterization (Theorem 5). |
| `Papers/arxiv_2308_14736/LaguerrePoly.lean` | Bivariate and mod-$p$ generalized Laguerre polynomials (Equation (1)), $p$-integrality and mod-$p$ reduction bridge, specialization `L_{p-1}^{(0)}(X) = E(X) ≡ E_p(X) (mod X^p)`, and the modular product congruence (Lemma 6). |
| `Papers/arxiv_2308_14736/LaguerreFunctionalEq.lean` | Weak functional equation for $L_{p-1}^{(\alpha)}(X)$ in $\mathbb{F}_p(\alpha, \beta)[X, Y]$ (Equation (8)). |
| `Papers/arxiv_2308_14736/LaguerreSeries.lean` | Frobenius tail $T(X) = \sum_{i=1}^\infty X^{p^i}$, Laguerre series $S(X) = L_{p-1}^{(-T(X))}(X)$, Cartier components, ODE, weak exponential property, $S(X) S(-X) = 1 - T(X)^{p-1}$, and factorizations Equation (9) and Equation (10). |
| `Papers/arxiv_2308_14736/ExpMultisection.lean` | Cyclotomic series multisection $e_p(X)\,\mathrm{AH}(X^p)^{1/p} = \sum_{p \mid k} u_k X^k$, odd-prime $p$-integrality of $e_p(X) e_p(-X)$, and mod-$p$ reduction bridge. |
| `Papers/arxiv_2308_14736/CoefficientFormula.lean` | Congruence $S(X) \equiv L_{p-1}^{(-X^p)}(X) \pmod{X^{p^2}}$, explicit formula for $a_{rp+k}$ (`0 ≤ r, k < p`) via unsigned Stirling numbers (Proposition 4), and concluding mod-$p$ recurrence remark (Remark 8). |
| `Papers/arxiv_2308_14736/MainTheorems.lean` | Explicit characterizations of $G(X^p)$ and $F(X^p)$ (Theorem 1: Equations (2) and (3)), the $p = 2$ replacement and counterexample (Remark 7), the identity `G(X^p) G(-X^p) T(X) = X^p` (Proposition 2, Equation (4)), $p$-integrality and mod-$p$ congruence for $e_p(X) e_p(-X) T(X)$ (Proposition 3), and small-prime checks (`p = 2, 3, 5`). |
| `Papers/arxiv_2308_14736/` | Root module re-exporting all submodules under `Papers.arxiv_2308_14736`. |

## Verification

Build and audit the entire formalization with:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2308_14736
lake exe axioms --module Papers.arxiv_2308_14736
```
