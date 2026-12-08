# The Theory of Functional Connections on Vector Spaces (`arXiv:2302.10223`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All statements, support matrices, matrix inverses, finite-field arithmetic tables, and constrained-expression verifications in the compiled source `main.tex` (`arXiv:2302.10223`, submitted 2023-02-20) hold as stated when read with standard mathematical conventions:

- **Section 1–2 (Scalar compatibility & index notation)**: The constraint operators $\mathfrak{C}_i$ act compatibly on vector-valued functions $A \to V$ and scalar support functions $A \to \mathbb{F}$ ($\mathfrak{C}_i[f \cdot v] = \mathfrak{C}_i^{\mathbb{F}}[f] \cdot v$), and $(\mathfrak{C}_i[s_j])^{-1}$ denotes the inverse of the matrix $S_{ij} = \mathfrak{C}_i^{\mathbb{F}}[s_j]$.
- **Section 3 (Multivariate non-interference)**: Recursive composition across product coordinates preserves earlier coordinate constraints under pairwise commutation of coordinate-slice operators and boundary compatibility of the target slice functions (both satisfied in Section 4.4).
- **Section 4.2 (Sum of ciphers)**: The second support function $s_2(x) = \sum_{c \in x} k(c) + \sum_{c \in x} i^{k(c)}$ sums both ciphers in $\mathbb{C}$, yielding $s_2(\text{"dont"}) = 53 + (1 - i) = 54 - i$ as used consistently throughout the paper's subsequent calculations.

## Source & Attribution

- **Title**: *The Theory of Functional Connections on Vector Spaces*
- **Author**: Carl Leake
- **Copyright**: Copyright © 2023 Carl Leake (retained under the Creative Commons license; no separate copyright notice is supplied in the source LaTeX manuscript)
- **Source**: <https://arxiv.org/abs/2302.10223> (`arXiv:2302.10223v3`, submitted 2023-02-20; staged LaTeX source `main.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The source work is provided as-is without warranties of any kind (see Section 5 of CC BY 4.0 at <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2302_10223/`, all submodules under `Papers/arxiv_2302_10223/`, and `README.md`) is an AI-generated formalization adapted from the source preprint, translating and formalizing its mathematical definitions, general theorems, and worked examples in Lean 4. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope & Verification Summary

This formalization covers all compiled mathematical material in `main.tex` (Sections 1–4.4):

- **Axioms**: Verified completely in Lean under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) only, with zero `sorry`s, zero extra axioms, and zero open conjectures.
- **Univariate & Multivariate Foundations**: Formalizes both the univariate TFC algorithm over an arbitrary unconstrained input type $A$ and vector space $V$ over a field $\mathbb{F}$ (isolating multiplicative inversion strictly to inverting the scalar support matrix, so the rest of the construction holds over any commutative ring $\mathbb{F}$ and $\mathbb{F}$-module $V$), and the multivariate recursive composition over finite product domains $\prod_{j=1}^n A_j$ and $A_1 \times A_2$ under commuting slice constraints and compatible boundary targets.
- **Worked Examples**: Formalizes all four examples from Section 4 in full detail, proving closed-form expressions, exact support-matrix inverses, intermediate cipher evaluations, four-element field Cayley tables, and constraint satisfaction for arbitrary free functions $g$. Note that external Python implementation scripts cited in passing by the manuscript (`\cite{tfc_vector_spaces_github}`) lie outside the LaTeX source, while all mathematical formulas and evaluations presented in the paper are proved directly in Lean 4.

## Section-to-Module Mapping

| Source Section (`main.tex`) | Lean Module | Mathematical Content |
|:--- |:--- |:--- |
| Sections 1–2 (`lines 50–93`) | `Papers/arxiv_2302_10223/Univariate.lean` | Univariate TFC algorithm, type signatures, ring-level `univariateWith` and field-level `univariate`, constraint satisfaction, reproduction, parametrization |
| Section 3 (`lines 95–106`) | `Papers/arxiv_2302_10223/SliceOperators.lean` | Product-domain slice operators `sliceConstraintOp`, multivariate support/switching/projection functions, partial constrained expressions |
| Section 3 (`lines 95–106`) | `Papers/arxiv_2302_10223/Multivariate.lean` | Full `n`-dimensional recursive multivariate composition `multivariateConstrainedExpr`, simultaneous satisfaction, reproduction, idempotence, parametrization |
| Section 3 (`lines 95–106`) | `Papers/arxiv_2302_10223/TwoCoord.lean` | Two-coordinate specialization `twoCoordConstrainedExpr` on `A₁ × A₂`, tensor-sum expansion, automatic point-constraint discharge |
| Section 4.1 (`lines 111–131`) | `Papers/arxiv_2302_10223/Examples/MatrixReal.lean` | Univariate $\mathbb{R}^{2 \times 3} \to \mathbb{R}^2$ example, row-column support functions, exact inverse, closed-form verification |
| Section 4.2 (`lines 133–183`) | `Papers/arxiv_2302_10223/Examples/StringComplex.lean` | Univariate `String → ℂ²` example, letter ciphers, exact complex-rational inverse, simplified expression, intermediate switching evaluations, constraint checks |
| Section 4.2 (`lines 134–183`) | `Papers/arxiv_2302_10223/Examples/LowercaseStringComplex.lean` | Explicit restriction of the Section 4.2 `String → ℂ²` construction to lowercase `'a'..'z'` strings `LowercaseString` |
| Section 4.3 (`lines 185–243`) | `Papers/arxiv_2302_10223/Examples/FiniteFieldFunc.lean` | Univariate $\mathbb{F}_4 \to (\mathbb{F}_4 \to \mathbb{F}_4)$ example over order-4 fields (`GaloisField 2 2`), complete addition/multiplication tables, constraint checks |
| Section 4.4 (`lines 245–286`) | `Papers/arxiv_2302_10223/Examples/MultivariateReal.lean` | Multivariate $(\mathbb{R}, \mathbb{R}) \to (\mathbb{R} \to \mathbb{R})$ example, coordinate steps, recursive composition, expanded formula, all three constraints |
| Paper export module | `Papers/arxiv_2302_10223/` | Publicly re-exports all paper modules |
