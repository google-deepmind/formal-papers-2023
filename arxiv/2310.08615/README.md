# Formalization of `arXiv:2310.08615`: *Alternative combinatorial sum for the probability mass function of the Poisson distribution of order $k$*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

None. See `## Formalization Notes`.

## Source & Attribution

- **Title**: *Alternative combinatorial sum for the probability mass function of the Poisson distribution of order $k$*
- **Author(s)**: S. R. Mane
- **Copyright**: Copyright © 2023 S. R. Mane (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.08615 (`arXiv:2310.08615v1`); arXiv math.PR (2023, submitted 2023-10-12)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2310_08615/`, `Papers/arxiv_2310_08615/Basic.lean`, and `Papers/arxiv_2310_08615/Validation.lean`) and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

Every mathematical definition, generating-function formula, polynomial degree and lowest-power property, combinatorial PMF representation, cancellation-free block decomposition, and $k = 2$ validation identity in `main.tex` is formalized in Lean 4 (`v4.36.0`, `module` system) and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero imported megatheorems, and zero open-conjecture hypotheses.

The underlying measure-theoretic foundation constructs the Poisson distribution of order $k$ (`ProbabilityTheory.poissonOrderKMeasure`) as an Adelson compound Poisson probability measure (`ProbabilityTheory.adelsonCompoundPoissonMeasure` built on `TauCeti.Probability.compoundPoissonMeasure`) with uniform jump rates on $\{1, \dots, k\}$, and establishes its global probability generating function on $\mathbb{R}$ together with the Kwon–Philippou polynomial representation (`ProbabilityTheory.poissonOrderKPoly`).

## Module Mapping

| Source Reference (`main.tex`) | Mathematical Content | Lean Module |
|:--- |:--- |:--- |
| Adelson compound Poisson laws & Poisson distribution of order $k$ (`PaperLib.Probability.Distributions.PoissonOrderK`) | Finite jump intensity measure, Adelson compound Poisson probability measure, global PGF on $\mathbb{R}$, Kwon–Philippou polynomials, and degree / lowest-power bounds | [`PoissonOrderK.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Distributions/PoissonOrderK.lean) |
| Eqs. `(1)`–`(2)`, Facts 1–4 (lines 156–181) | Paper PGF and PMF bridges, constant term, degree $n$, leading coefficient $1/n!$, and lowest power $\lambda^{r+1}$ on $[rk+1, (r+1)k]$ | [`Basic.lean`](Papers/arxiv_2310_08615/Basic.lean) |
| Eq. `(3)` (`\label{eq:KM_Thm1}`, lines 183–199) | Kostadinova–Minkova Theorem 1 combinatorial sum (blocks of length $k+1$) proved equal to the Kwon–Philippou PMF | [`Basic.lean`](Papers/arxiv_2310_08615/Basic.lean) |
| Eq. `(4)` (`\label{eq:KM_pmf_me}`, lines 203–223) | Mane's alternative combinatorial sum (blocks of length $k$, $r = \lfloor (n-1)/k \rfloor$), equivalence with Theorem 1 and the Kwon–Philippou PMF, syntactic absence of powers $\le r$, and empty-range vanishing | [`Basic.lean`](Papers/arxiv_2310_08615/Basic.lean) |
| Eqs. `(5)`–`(6)` and Validation Cases 1–8 (lines 224–398) | Closed-form $k = 2$ sum formula, explicit polynomials $p_0, \dots, p_8$, step-by-step validation of Cases $n = 1, \dots, 8$, and unit-rate PMF consistency checks | [`Validation.lean`](Papers/arxiv_2310_08615/Validation.lean) |
| Umbrella module | Public re-export of `Basic` and `Validation` under `namespace Papers.arxiv_2310_08615` | [`Papers/arxiv_2310_08615/`](Papers/arxiv_2310_08615/) |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2310_08615'
lake exe module-system 'Papers.arxiv_2310_08615'
```
