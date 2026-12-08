# Similarity of Triangles and Intercept Theorem in Elamite Mathematics

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nasser Heydari and Kazuo Muroi, *Similarity of Triangles and Intercept Theorem in Elamite Mathematics* (`arXiv:2310.06997v1`). All formalized statements and proofs are verified under standard Lean axioms.

## Formalization Notes

None.

All mathematical statements in Nasser Heydari and Kazuo Muroi, *Similarity of Triangles and Intercept Theorem in Elamite Mathematics* (`arXiv:2310.06997v1`, `Similarity.tex`) hold as formalized. (Note: in Section 6.1, line 501 of `Similarity.tex`, the intermediate display formula $\sqrt{\left(\frac{X+2}{2}\right)^2 - XY}$ has a minor typographical misprint $X+2$ for $X+Y$, which is immediately evaluated on the next line as $\sqrt{\left(\frac{49,12}{2}\right)^2 - 6,54,43,12}$ using $X + Y = 49,12$.)

## Source & Attribution

- **Title**: *Similarity of Triangles and Intercept Theorem in Elamite Mathematics*
- **Author(s)**: Nasser Heydari, Kazuo Muroi
- **Copyright**: Copyright © 2023 Nasser Heydari, Kazuo Muroi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.06997 (`arXiv:2310.06997v1`); arXiv math.HO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Paper Section | Summary |
|:--- |:--- |:--- |
| [`Papers/arxiv_2310_06997/`](Papers/arxiv_2310_06997/) | Overview | Root export module re-exporting all formalization modules |
| [`SimilarityAndIntercept.lean`](Papers/arxiv_2310_06997/SimilarityAndIntercept.lean) | Sections 2–5 | Triangle similarity (SSS, unit-ratio congruence, AAA, SAS, equilateral similarity, non-similar isosceles counterexample), both cases of Thales's intercept theorem and converse, triangle transversals, and indirect height/width surveying |
| [`TrapezoidBisector.lean`](Papers/arxiv_2310_06997/TrapezoidBisector.lean) | Section 6 (`eq-a`, SMT No. 23 & 25) | Planar Euclidean trapezoid decomposition, triangle-similarity transversal height interpolation, and the area-bisecting transversal length formula $d = \sqrt{(a^2 + b^2)/2}$ |
| [`SMT18.lean`](Papers/arxiv_2310_06997/SMT18.lean) | Section 6.1 (SMT No. 18) | Base-60 sexagesimal positional and fractional evaluations, planar right-triangle and transversal geometry, two-step elimination and completing-the-square derivation of the unique solution $(x, y, z, w) = (20, 30, 30, 18)$, and an explicit planar realization |
| [`PaperLib/Geometry/Euclidean/TriangleSimilarity.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Euclidean/TriangleSimilarity.lean) | Prerequisites | General Euclidean affine triangle similarity (SSS, congruence, AAA, SAS) and Thales's intercept theorem |
