# Systems of Equations in Elamite Mathematics

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, algebraic identities, variable-substitution reductions, and exact solutions in Nasser Heydari and Kazuo Muroi, *Systems of Equations in Elamite Mathematics* (`arXiv:2310.06994v1`).

## Formalization Notes

The notes below record minor mathematical discrepancies observed in `SystemsofEquations.tex` of Nasser Heydari and Kazuo Muroi, *Systems of Equations in Elamite Mathematics* (`arXiv:2310.06994v1`), together with their Lean 4 counterexamples and amended statements.

### 1. SMT No. 11, Second Problem: Concluding Width Value (`SystemsofEquations.tex:833`)

- **Location**: Section 5.2, *Mathematical Calculations of Second Problem*, `SystemsofEquations.tex:831-833`.
- **Statement in source**: After correctly deriving
  $$y = 0;35 - (0;20)x = 0;35 - (0;20) \times (0;30) = 0;35 - 0;10 = 0;25$$
  on line 832 (correcting the ancient scribe's inaccurate $y = 0;20$ in line 26 of the tablet), line 833 states:
  > "Therefore, as expected, the solutions of system of linear equations (18) are $x = 0;30$ and $y = 0;20$."
- **Note**: In base 60, $0;30 = \frac{1}{2}$, $0;25 = \frac{5}{12}$, and $0;20 = \frac{1}{3}$. Substituting $(x, y) = (\frac{1}{2}, \frac{1}{3})$ into the system
  $$\begin{cases} \frac{1}{3}xy + x + \frac{1}{2}y = \frac{7}{9}, \\ \frac{1}{3}x + y = \frac{7}{12} \end{cases}$$
  gives $\frac{1}{3}\cdot\frac{1}{2}\cdot\frac{1}{3} + \frac{1}{2} + \frac{1}{2}\cdot\frac{1}{3} = \frac{13}{18} \ne \frac{7}{9}$ and $\frac{1}{3}\cdot\frac{1}{2} + \frac{1}{3} = \frac{1}{2} \ne \frac{7}{12}$. The intended solution from line 832 is $(x, y) = (\frac{1}{2}, \frac{5}{12}) = (0;30, 0;25)$.
- **Formalization**:
  - Counterexample: `Papers.arxiv_2310_06994.not_smt11SecondPred_paper_typo` in `Papers/arxiv_2310_06994/SusaTablets.lean` proves `¬ Smt11SecondPred (1 / 2) (1 / 3)`.
  - Amended statement: `Papers.arxiv_2310_06994.smt11SecondPred_nonneg_iff` proves that for $x, y \ge 0$, `Smt11SecondPred x y ↔ x = 1 / 2 ∧ y = 5 / 12` (and `smt11SecondPred_iff_sol` characterizes both real solutions $(\frac{1}{2}, \frac{5}{12})$ and $(\frac{35}{4}, -\frac{7}{3})$).

### 2. Sign Typo in Cubic Factorization (`SystemsofEquations.tex:367`)

- **Location**: Section 4.3, *Change of Variables*, `SystemsofEquations.tex:367`.
- **Statement in source**: For the system $u^2 - 3v = 4$, $uv = 16$, line 367 first derives $u^3 - 4u - 48 = 0$ and then writes:
  > "Since $u^3 + 4u - 48 = (u - 4)(u^2 + 4u + 12)$, we get only $u = 4$..."
- **Note**: Expanding $(u - 4)(u^2 + 4u + 12)$ yields $u^3 - 4u - 48$, matching the cubic equation $u^3 - 4u - 48 = 0$ immediately preceding it, whereas $u^3 + 4u - 48$ has the opposite sign on the linear term.
- **Formalization**: `Papers.arxiv_2310_06994.symmetricReduced_cubic_factor` in `Papers/arxiv_2310_06994/GeneralMethods.lean` proves the exact identity `(u - 4) * (u ^ 2 + 4 * u + 12) = u ^ 3 - 4 * u - 48`.

## Source & Attribution

- **Title**: *Systems of Equations in Elamite Mathematics*
- **Author(s)**: Nasser Heydari, Kazuo Muroi
- **Copyright**: Copyright © 2023 Nasser Heydari, Kazuo Muroi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.06994 (`arXiv:2310.06994v1`); arXiv math.HO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

The source paper analyzes systems of linear and nonlinear polynomial equations in the Susa Mathematical Texts (SMT No. 8, No. 11, No. 17, and No. 19) alongside general algebraic solution techniques:

1. **General and Polynomial Systems (`§2`–`§3`)**: Solution sets as intersections of multivariate polynomial zero sets (`MvPolynomial`), and the real algebraic curve $(x - 1)(x^2 + y^2) + 4x^2 = 0$ (Conchoid of de Sluze).
2. **Solution Methods (`§4`)**: Matrix formulation $AX = B$ and invariance under elementary row operations, an underdetermined two-plane system intersecting in a line in $\mathbb{R}^3$, Gaussian elimination on a $3 \times 3$ linear system, variable elimination on a nonlinear $3$-variable system, and symmetric change of variables $u = x + y$, $v = xy$.
3. **Susa Mathematical Texts (`§5`–`§6`)**:
   - **SMT No. 8** (Problems 1 and 2): Change of variables $y = 4z$ and completing the square to obtain $(x, y) = (30, 20)$.
   - **SMT No. 11** (Problems 1 and 2): The indeterminate relation $x(x + y) - 120 = x^2$ specialized at $x = 20$, and the quadratic system $(\frac{1}{3})xy + x + (\frac{1}{2})y = \frac{7}{9}$, $(\frac{1}{3})x + y = \frac{7}{12}$ solved by completing the square to obtain $(x, y) = (\frac{1}{2}, \frac{5}{12})$.
   - **SMT No. 17**: The identity $(x + y)^2 - (xy + (x - y)^2) = 3xy$ applied via both the scribe's *makṣarum* factorization and the symmetric sum-difference method to obtain $(x, y) = (\frac{2}{3}, \frac{1}{3})$.
   - **SMT No. 19** (Reverse): Elimination to the octic $x^8 + 1440000x^4 = 10240000000000$, the direct identity $(x^4 + \frac{x^2 y^2}{2})^2 = x^6(x^2 + y^2) + \frac{x^4 y^4}{4}$, sexagesimal intermediate values, the prime factorization $10758400000000 = 2^{14} \cdot 5^8 \cdot 41^2 = 3280000^2$, and the Pythagorean triple $(30, 40, 50)$.

## Module Map

- `Papers/arxiv_2310_06994/`: Root export module importing all formalization components.
- `Papers/arxiv_2310_06994/Defs.lean`: Sexagesimal positional evaluation (`sexagesimalNat`, `sexagesimalFrac`), general system and polynomial zero-set definitions, and predicates for every equation system in `§2`–`§5`.
- `Papers/arxiv_2310_06994/GeneralMethods.lean`: Theorems for `§2`–`§4` (zero-set intersections, Conchoid of de Sluze bounds and parametrization, matrix row-operation invariance, Gaussian elimination, variable elimination, and symmetric change of variables).
- `Papers/arxiv_2310_06994/SusaTablets.lean`: Theorems for `§5`–`§6` (sexagesimal constant evaluations, SMT No. 8, SMT No. 11, SMT No. 17, SMT No. 19, prime-power square root, and Pythagorean triple verification).
- `## Formalization Notes`: Statement discrepancies identified in `arXiv:2310.06994v1` together with formal disproofs and corrected statements.

## Scope

All mathematical statements in `SystemsofEquations.tex` (`arXiv:2310.06994v1`) are formalized in Lean 4. Historical, philological, and cuneiform transliteration commentary is recorded in module docstrings rather than modeled as formal objects.
