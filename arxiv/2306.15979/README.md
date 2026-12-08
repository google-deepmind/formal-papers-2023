# Formalization of `arxiv-2306.15979`

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Automatic continuity of polynomial maps and cocycles*
- **Authors**: Tom Meyerovitch and Omri Nisan Solan
- **Copyright**: Copyright © 2023 Tom Meyerovitch and Omri Nisan Solan (retained by the authors
  under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2306.15979](https://arxiv.org/abs/2306.15979)
  (`arXiv:2306.15979v4`; published in *Proceedings of the American Mathematical Society*, 2025-08-04,
  DOI [https://doi.org/10.1090/proc/17069](https://doi.org/10.1090/proc/17069); compiled source
  `poly_cocycle_auto_cont.tex`, version as archived on arXiv)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original source work is provided under CC BY 4.0 without
  warranties of any kind (see Section 5 of the
  [CC BY 4.0 legal code](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv-2306.15979/` and
  `Papers/arxiv_2306_15979/`, together with this `README.md`, are an
  AI-generated formalization adapted from the source preprint above: all definitions, lemmas, and
  theorems have been translated into Lean 4 and formally verified. No endorsement by or affiliation
  with the original authors or copyright holders is implied.

## Mathematical Summary

This directory contains a complete, `sorry`-free Lean 4 formalization (under standard Lean axioms)
of Meyerovitch and Solan's paper *Automatic continuity of polynomial maps and cocycles*
(`arXiv:2306.15979`), exported via `Papers.arxiv_2306_15979` (with all paper declarations scoped
inside `namespace Papers.arxiv_2306_15979`).

The formalization establishes all compiled definitions, lemmas, and theorems in Sections 1–2:

1. **Difference operators, Leibman polynomials, and cocycles** (`Defs.lean`):
   Multiplicative and additive difference operators $\Delta_g f(x) = f(gx) f(x)^{-1}$
   (`Function.diffOp`, `Function.addDiffOp`), iterated difference operators (`Function.iterDiffOp`,
   `Function.iterAddDiffOp`), Leibman polynomials of degree at most $d$
   (`Function.IsLeibmanPolynomial`, `Function.IsAddLeibmanPolynomial`), characterizations in degrees
   $0$ (constants), $1$ (affine homomorphisms), and Cauchy's functional equation, together with
   cocycles (`MulAction.IsCocycle`) and coboundaries (`MulAction.coboundary`).
2. **Steinhaus–Weil and small-diameter image selection** (`MeasureLemma.lean`):
   The Steinhaus–Weil theorem for locally compact Polish groups
   (`MeasureTheory.one_mem_interior_mul_inv_of_polish_haar_pos`, deduced from
   `PaperLib.MeasureTheory.Group.SteinhausWeil`), and the Carathéodory-type small-diameter image
   lemma (`MeasureTheory.exists_measurableSet_small_image_diam`) for maps $F : Z \times Z \to Y$
   between separable metric spaces (with $Z$ locally compact) equipped with a measure finite on
   compact sets.
3. **Continuous real polynomial characterization** (`RealPolynomial.lean`):
   Finite-difference antiderivatives in $\mathbb{R}[X]$ (`Polynomial.exists_comp_X_add_one_sub_eq`),
   boundedness rigidity (`Polynomial.natDegree_eq_zero_of_bdd_eval`), and the inductive
   characterization of continuous real functions whose translates differ by polynomials of degree
   at most $d$ (`Polynomial.exists_polynomial_of_continuous_sub_eq_eval`).
4. **Automatic continuity of cocycles, Leibman polynomials, and real difference polynomials**
   (`CocycleContinuity.lean`):
   - **Cocycle automatic continuity** (`MulAction.continuous_of_isCocycle_nullMeasurable`):
     generalizing the statement slightly from locally compact Polish spaces $X$ to arbitrary Polish
     spaces $X$, every cocycle $c : G \times X \to H$ for a continuous action of a locally compact
     Polish group $G$ on a Polish space $X$ into a locally compact Polish group $H$ that is
     continuous in $x \in X$ and Haar-null-measurable in $g \in G$ is jointly continuous.
   - **Weil's homomorphism theorem** (`MonoidHom.continuous_of_nullMeasurable_polish`):
     deduced as the singleton-space case $X = \mathrm{Unit}$.
   - **Automatic continuity from continuous differences**
     (`Function.continuous_of_nullMeasurable_continuous_diffOp`,
     `Function.continuous_of_nullMeasurable_continuous_addDiffOp`).
   - **Automatic continuity of Leibman polynomials**
     (`Function.continuous_of_isLeibmanPolynomial_nullMeasurable`,
     `Function.continuous_of_isAddLeibmanPolynomial_nullMeasurable`).
   - **Lebesgue-measurable real difference polynomials & Fréchet's theorem**
     (`Function.exists_polynomial_of_isAddLeibmanPolynomial_nullMeasurable`,
     `Function.exists_fin_sum_pow_of_isAddLeibmanPolynomial_nullMeasurable`,
     `Function.exists_mul_of_cauchy_nullMeasurable`).

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv-2306.15979/Defs.lean` | Difference operators (`diffOp`, `addDiffOp`, `iterDiffOp`), Leibman polynomials (`IsLeibmanPolynomial`, degree-`0`/degree-`1`/Cauchy characterizations, regularity stability), cocycles (`MulAction.IsCocycle`), and coboundaries (`MulAction.coboundary`). |
| `Papers/arxiv-2306.15979/MeasureLemma.lean` | Steinhaus–Weil theorem for locally compact Polish groups (`one_mem_interior_mul_inv_of_polish_haar_pos`) and small-diameter image lemma (`exists_measurableSet_small_image_diam`). |
| `Papers/arxiv-2306.15979/RealPolynomial.lean` | Finite-difference antiderivatives in `Polynomial 𝕜`, bounded-polynomial rigidity, and continuous difference-polynomial characterization on `ℝ`. |
| `Papers/arxiv-2306.15979/CocycleContinuity.lean` | Main automatic continuity theorems for cocycles, homomorphisms (Weil), maps with continuous differences, Leibman polynomials, real difference polynomials, Fréchet's theorem, and concrete non-degenerate witnesses on `ℝ`. |
| `Papers/arxiv_2306_15979/` | Top-level paper umbrella re-exporting all modules. |

## Formalization Notes

- **Leibman polynomial degree convention (`def:Liebman_poly`)**: The prose in Definition 1.3 of
  the source paper says "vanishes after applying any $d$ difference operators", whereas the
  displayed formula immediately following writes $\Delta_{g_d} \ldots \Delta_{g_0} P(x) = 1_H$
  ($d + 1$ difference operators). The Lean definition `Function.IsLeibmanPolynomial d P` (and
  `Function.IsAddLeibmanPolynomial d P`) follows the displayed formula with `Fin (d + 1) → G`,
  matching the paper's subsequent characterization of degree-$0$ maps as constants and degree-$1$
  maps as affine homomorphisms.
- **Slight generalizations**:
  - `MulAction.continuous_of_isCocycle_nullMeasurable` (Theorem 1.6) requires only
    `[PolishSpace X]` rather than `[LocallyCompactSpace X]`, constructing the compact subsets
    $Y_m \subseteq X$ directly as continuous images of a compact exhaustion of $G$.
  - Haar/Lebesgue measurability hypotheses in Theorems 1.1, 1.4, 1.5, 1.6, 2.1, and Lemma 2.2
    are stated using `NullMeasurable` / `NullMeasurableSet`, strictly generalizing Borel/Haar
    measurability.
- **External library dependencies**: `MeasureLemma.lean` deduces Steinhaus–Weil for locally
  compact Polish groups from `PaperLib.MeasureTheory.Group.SteinhausWeil`, and
  `CocycleContinuity.lean` uses `TauCeti.MeasureTheory.Group.TypeTags` for transferring Haar
  measures between additive and multiplicative group tags.
