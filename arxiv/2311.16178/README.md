# On the Difference of Initial Logarithmic Coefficients for the Class of Univalent Functions (`arXiv:2311.16178v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Milutin Obradović and Nikola Tuneski, *"On the difference of initial logarithmic coefficients for the class of univalent functions"* (`arXiv:2311.16178v1`), proved entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *On the difference of initial logarithmic coefficients for the class of univalent functions*
- **Author(s)**: Milutin Obradovic, Nikola Tuneski
- **Copyright**: Copyright © 2023 Milutin Obradovic, Nikola Tuneski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.16178 (`arXiv:2311.16178v1`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All results of `arXiv:2311.16178v1` are formalized on canonical shared carriers (`Complex.IsNormalizedAnalytic`, `Complex.IsSchlicht`, `Complex.logCoeff`, `Complex.oddSqrtLift`, `Complex.grunskyCoeff`, `Complex.LogCoeffDiffConjecture`) and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Main bounds (`theorem_one`)**: for every normalized univalent (*schlicht*) function $f \in \mathcal{S}$ on the unit disc,
  $$|\gamma_3(f)| - |\gamma_2(f)| \le \frac{1}{\sqrt{5}} \qquad\text{and}\qquad |\gamma_4(f)| - |\gamma_3(f)| \le \frac{1}{\sqrt{7}}.$$
- **Lebedev–Grunsky machinery**: bivariate unit-disc Grunsky coefficients (`PaperLib.Analysis.UnivalentFunctions.Grunsky`), Grunsky's area inequality (`PaperLib.Analysis.UnivalentFunctions.GrunskyInequality`), Lebedev's relations relating the Taylor coefficients $a_2, a_3, a_4, a_5$ of $f \in \mathcal{S}$ to the odd Grunsky coefficients of $f_2(z) = \sqrt{f(z^2)}$ (`PaperLib.Analysis.UnivalentFunctions.LebedevGrunsky`), and the modulus reductions to $\Phi$ and $\Psi$ (`Papers.arxiv_2311_16178.GrunskyReductions`).
- **Two-variable compact optimizations**: sharp maximization of $\Phi(u, v) = \frac{1}{\sqrt{5}}\sqrt{1 - u^2 - 3v^2} + \frac{1}{6}u^3$ on $\Omega$ and $\Psi(s, t) = \frac{1}{\sqrt{7}}\sqrt{1 - s - 3t} + \frac{1}{2}t + \frac{1}{12}s^2$ (`Papers.arxiv_2311_16178.DomainOptimization`), including partial-derivative analysis, boundary estimates, and strict uniqueness at $(0, 0)$.
- **Open conjecture reduction**: the open conjecture stated at the end of Section 2 (`|\gamma_n(f)| - |\gamma_{n-1}(f)| \le 1/\sqrt{2n-1}` for $n \ge 3$) is represented as an explicit `Prop` definition `Complex.LogCoeffDiffConjecture : Prop` (not a kernel axiom) and proved equivalent to its restriction to $n \ge 5$ (`logCoeffDiffConjecture_iff_ge_five`). Note that the introduction's background references to earlier single-coefficient bounds ($|\gamma_2| \le \frac{1}{2} + \frac{1}{e}$, $|\gamma_3| \le 0.5566178\ldots$, $|\gamma_4| \le 0.51059\ldots$) are historical context not used in the proof of the paper's theorem.
- **Concrete witnesses**: evaluation on the Koebe function (`Complex.koebeFun`), all rotated Koebe functions (`Complex.rotatedKoebeFun`), and the odd Koebe function (`Complex.oddKoebeFun`, achieving $|\gamma_4| - |\gamma_3| = 1/4 > 0$), plus normalized analytic polynomials $z + 2z^4$ and $z + 2z^5$ showing univalence cannot be dropped in either bound.

## Formalization Notes

None.

## Module Map

- [Papers/arxiv_2311_16178/](Papers/arxiv_2311_16178/) — root export module (`Papers.arxiv_2311_16178`).
- [Papers/arxiv_2311_16178/DomainOptimization.lean](Papers/arxiv_2311_16178/DomainOptimization.lean) — definitions and optimization of $\Phi$ on $\Omega$ and $\Psi$.
- [Papers/arxiv_2311_16178/GrunskyReductions.lean](Papers/arxiv_2311_16178/GrunskyReductions.lean) — Taylor/Lebedev specializations and Grunsky modulus reductions for $\gamma_2, \gamma_3, \gamma_4$.
- [Papers/arxiv_2311_16178/MainResults.lean](Papers/arxiv_2311_16178/MainResults.lean) — main bounds (`theorem_one`), conjecture reduction (`logCoeffDiffConjecture_iff_ge_five`), and intended-domain / non-univalent benchmarks.

Shared prerequisite added in `PaperLib/`:

- `PaperLib.Analysis.UnivalentFunctions.HigherLogarithmicCoeff`
