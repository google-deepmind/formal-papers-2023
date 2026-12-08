# Congruences on tropical rational function semifields and tropical curves (`arXiv:2305.04204`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of JuAe Song, *Congruences on tropical rational function semifields and
tropical curves* (`arXiv:2305.04204`, 2023).

## Scope

Every compiled definition, lemma, proposition, theorem, corollary, remark, and example in
`main.tex` (Sections 2 and 3) is formalized under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), with no `sorry` and no additional axioms.
In particular, all cited background results used in the paper — including multiplicative
cancellation for the tropical polynomial function semiring, equality of the tropical Zariski and
Euclidean topologies on $\mathbb{R}^n$, and finite generation of the rational function semifield
$\mathrm{Rat}(\Gamma)$ of any tropical curve over $\boldsymbol{T}$ — are proved directly from
first principles under standard Lean axioms.

One minor typographical discontinuity in Example 3.14 (`main.tex:539`) is documented with a
compiling counterexample and repaired statement in [Formalization Notes](#formalization-notes).

## Module Map

All paper declarations live inside `namespace Papers.arxiv_2305_04204` and are re-exported by
`Papers/arxiv_2305_04204/`:

| Module | Contents (paper references) |
| :--- | :--- |
| `Papers/arxiv_2305_04204/Defs.lean` | Section 2 definitions (`Trop`, `TropPoly`, `TropPolyFunc`, `TropRatFunc`, `IsSemifieldOverTrop`, `IsProperCon`, `congruenceVariety`, `vanishingCon`, `twistedProd`, `twistedCon`), Example 2.1 (`example_2_1_noncancellative`), kernel congruence identity (`ker_mk_eq`). |
| `Papers/arxiv_2305_04204/Congruences.lean` | Lemma 3.1 (`lemma_3_1`), Definition 3.2, Lemma 3.4 (`lemma_3_4`), Definition 3.5, Lemma 3.6 (`lemma_3_6`), Lemma 3.7 (`lemma_3_7`), Proposition 3.8 (`prop_3_8`), Proposition 3.9 (`prop_3_9`). |
| `Papers/arxiv_2305_04204/TropicalCurves.lean` | Remark 3.10 (`remark_3_10`), Lemma 3.11 (`lemma_3_11`), Proposition 3.12 (`prop_3_12`), Corollary 3.13 (`cor_3_13`), Example 3.14 (`example_3_14` and erratum witness `example_3_14_verbatim_not_continuous`). |
| `Papers/arxiv_2305_04204/MainTheorem.lean` | Theorem 3.15 (`theorem_3_15`), Corollary 3.16 (`cor_3_16`), Corollary 3.17 (`cor_3_17`), Lemma 3.19 (`lemma_3_19`), Corollary 3.20 (`cor_3_20`). |
| `Papers/arxiv_2305_04204/CurvePullback.lean` | Corollary 3.18 (`cor_3_18`: every injective $\boldsymbol{T}$-algebra homomorphism $\mathrm{Rat}(\Gamma_1) \to \mathrm{Rat}(\Gamma_2)$ is induced by a unique surjective morphism $\Gamma_2 \twoheadrightarrow \Gamma_1$). |
| `Papers/arxiv_2305_04204/PullbackAndExamples.lean` | Proposition 3.21 (`prop_3_21`), Example 3.22 (`example_3_22`), Example 3.23 (`example_3_23`). |

Reusable library foundations built on `Mathlib` and `PaperLib` (all proved under standard Lean
axioms):

- `PaperLib.Algebra.Tropical.RationalFunction.Basic`
- `PaperLib.Algebra.Tropical.RationalFunction.CongruenceVariety`
- `PaperLib.AlgebraicGeometry.Tropical.Curve.Basic`
- `PaperLib.AlgebraicGeometry.Tropical.Curve.ChipFiring`
- `PaperLib.AlgebraicGeometry.Tropical.Curve.FiniteGeneration`
- `PaperLib.AlgebraicGeometry.Tropical.Curve.Subdivision`

## Source & Attribution

- **Title**: *Congruences on tropical rational function semifields and tropical curves*
- **Author(s)**: JuAe Song
- **Copyright**: Copyright © 2023 JuAe Song (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.04204 (`arXiv:2305.04204v2`); arXiv math.AG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

The following discrepancy was identified in the compiled LaTeX source
(`main.tex`, `arXiv:2305.04204`) during formalization:

### 1. Example 3.14 (, `main.tex:535–546`): discontinuity in the piecewise definition of $f_2$ at $t = 1$

- **Compiled source statement (`main.tex:539`)**: On $\Gamma := [-\infty, \infty]$, the paper
  defines $f_1, f_2 \in \mathrm{Rat}(\Gamma)$ by
  - $f_1(t) := 0$ and $f_2(t) := t$ if $t \le 0$;
  - $f_1(t) := t$ and $f_2(t) := 0$ if $0 < t \le 1$;
  - $f_1(t) := 1$ and $f_2(t) := -t$ if $t \ge 1$.
- **Issue**: At $t = 1$, the second clause ($0 < t \le 1$) assigns $f_2(1) = 0$ whereas the third
  clause ($t \ge 1$) assigns $f_2(1) = -1$. Even after breaking the overlap at $t = 1$ (taking the
  third clause on $t > 1$), the resulting function has a jump discontinuity from $0$ to $-1$ at
  $t = 1$, so it is not continuous and hence does not lie in $\mathrm{Rat}(\Gamma)$.
- **Formalized counterexample**: In `Papers/arxiv_2305_04204/TropicalCurves.lean`,
  `Papers.arxiv_2305_04204.example_3_14_verbatim_not_continuous` proves that the verbatim
  piecewise formula `example_3_14_verbatim_f2` is not continuous on $\mathbb{R}$.
- **Repair**: Replacing $f_2(t) := -t$ on $t \ge 1$ by the shifted formula $f_2(t) := 1 - t$
  restores continuity at $t = 1$ ($f_2(1) = 0$) while retaining slope $-1$ on $[1, \infty)$ and
  preserving every intended property of Example 3.14: $f_1, f_2 \in \mathrm{Rat}(\Gamma)$ do not
  generate $\mathrm{Rat}(\Gamma)$ as a semifield over $\boldsymbol{T}$, yet
  $\mathrm{Im}(\theta) = \boldsymbol{V}(\mathrm{Ker}(\psi))$ and $\theta$ is an injective local
  lattice isometry (`Papers.arxiv_2305_04204.example_3_14`).
