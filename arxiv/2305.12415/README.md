# Three-Dimensional Hadamard Matrices of Paley Type (`arXiv:2305.12415v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors:** Vedran Krčadinac, Mario Osvin Pavčević, and Kristijan Tabak
- **Title:** *Three-dimensional Hadamard matrices of Paley type*
- **Source:** `arXiv:2305.12415v2` (dated September 12, 2023; arXiv metadata updated September 30, 2025); published in *Finite Fields and Their Applications* **92** (2023), 102306, DOI `10.1016/j.ffa.2023.102306` (`main.tex`)
- **Entrypoint:** `Papers.arxiv_2305_12415` (`Papers/arxiv_2305_12415/`)

## Formalization Notes

**Paper:** Vedran Krčadinac, Mario Osvin Pavčević, and Kristijan Tabak, *Three-dimensional Hadamard matrices of Paley type*, *Finite Fields and Their Applications* **92** (2023), 102306 (`arXiv:2305.12415v2`, dated September 12, 2023).

None.

## Source & Attribution

- **Title**: *Three-dimensional Hadamard matrices of Paley type*
- **Author(s)**: Vedran Krčadinac, Mario Osvin Pavčević, Kristijan Tabak
- **Copyright**: Copyright © 2023 Vedran Krčadinac, Mario Osvin Pavčević, Kristijan Tabak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.12415 (`arXiv:2305.12415v2`); DOI: https://doi.org/10.1016/j.ffa.2023.102306; Finite Fields and Their Applications 92 (2023) 102306
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/open-problem hypotheses (not kernel axioms):** `Papers.arxiv_2305_12415.ExistsHadamard3DOrder22` (`∃ H : (Fin 3 → Fin 22) → ℤ, Matrix.IsHadamardArray H`), formalizing the open existence problem for a three-dimensional Hadamard matrix of order $22$ discussed in Section 3 (used as an explicit hypothesis in `Papers.arxiv_2305_12415.exists_isHadamardArray_order_22_of_three_le`).

## Mathematical Scope

This directory formalizes all mathematical definitions, lemmas, theorems, and constructions in Sections 1–3 of `arXiv:2305.12415v2` strictly inside `namespace Papers.arxiv_2305_12415`:

- **Higher-dimensional Hadamard matrices, layers, and propriety (Section 1):** $n$-dimensional $\pm 1$ Hadamard arrays (`Matrix.IsHadamardArray`) with parallel $(n-1)$-dimensional hyperplane orthogonality, $2$-dimensional layers (`Matrix.twoDimLayer`), proper $n$-dimensional Hadamard arrays (`Matrix.IsProperHadamardArray`, characterized via all $2$-dimensional layers being Hadamard in `Papers.arxiv_2305_12415.isProperHadamardArray_iff_forall_twoDimLayer_isHadamard`), monomial/signed-permutation Hadamard equivalence (`Matrix.IsHadamardEquiv`), even-order divisibility for $n \ge 2$, Yang's product construction and proper existence equivalence (`Papers.arxiv_2305_12415.yangProductArray`, `Papers.arxiv_2305_12415.isProperHadamardArray_yangProductArray`, `Papers.arxiv_2305_12415.exists_isProperHadamardArray_iff`), modular dimension-stepping $n \to n + 1$ (, `Papers.arxiv_2305_12415.hadamardDimStep`, `Papers.arxiv_2305_12415.isHadamardArray_hadamardDimStep`), and explicit counterexamples showing non-preservation of propriety.
- **Paley Type I / Type II matrices and the Hammer–Seberry Paley cube (Section 2):** classical Paley conference, Type I (, `Papers.arxiv_2305_12415.paleyTypeIMatrix`), and Type II matrices indexed by the projective line $\mathrm{PG}(1, q)$ (`OnePoint F`), Hammer and Seberry's $n$-dimensional Paley cube (`Papers.arxiv_2305_12415.paleyCube`) with $\chi(0) = -1$, its monomial Hadamard equivalence at $n = 2$ to the Paley Type I matrix when $q \equiv 3 \pmod{4}$, exact hyperplane inner-product non-orthogonality $(q + 1)\bigl((q + 1)^{n - 2} - q^{n - 2}\bigr) > 0$ for $n \ge 3$ in odd characteristic, and the "almost Hadamard" dichotomy for its $2$-dimensional layers.
- **Three-dimensional Paley Hadamard construction and projective symmetries (Section 2):** the computable three-dimensional array `Papers.arxiv_2305_12415.paley3DMatrix F` on `OnePoint F`, cyclic coordinate-shift invariance, invariance under determinant-$1$ linear fractional transformations and the action of $\mathrm{PSL}(2, F)$ on `OnePoint F`, and the main theorem establishing that `paley3DMatrix F` is a three-dimensional Hadamard matrix of order $|F| + 1$ whenever $\mathrm{char}(F) \neq 2$ (equivalently $|F|$ odd), with every $2$-dimensional layer Hadamard equivalent to `paleyTypeIMatrix F`, and proper if and only if $|F| \equiv 3 \pmod{4}$.
- **Prime-power orders, infinite families, and order `22` (Abstract & Section 3):** existence of three-dimensional Hadamard matrices of order $q + 1$ for every odd prime power $q$ and of every even order $v$ such that $v - 1$ is a prime power (`GaloisField` instantiations on `Fin (q + 1)` and `Fin v`), verification of the previously unknown orders $v \in \{10, 14, 26, 30, 38, 42\}$ and infinitely many orders $v \equiv 2 \pmod{4}$ not of the form $2 \cdot 3^k$, proof that $v = 22$ is the smallest order $v \equiv 2 \pmod{4}$ ($v > 2$) with $v - 1$ not a prime power while every $v < 22$ with $v \equiv 2 \pmod{4}$ admits a three-dimensional Hadamard matrix, unconditional construction of $n$-dimensional Hadamard matrices of order $22$ for all $n \ge 4$ (by reshaping the order-$484 = 22^2$ Paley Type II matrix over $\mathbb{F}_{241}$ into dimension $4$ and stepping upward), and the open three-dimensional order-$22$ question recorded as the predicate `Papers.arxiv_2305_12415.ExistsHadamard3DOrder22 : Prop`. (The GAP package command mentioned in Section 3 is software usage commentary outside formal theorem scope.)

## Section-to-Module Mapping

| Paper Section / Label (`main.tex`) | Module | Key Lean Declarations |
|:--- |:--- |:--- |
| Section 1: $n$-D Hadamard arrays, layers, proper arrays, parity | `PaperLib.Combinatorics.HadamardMatrix.HigherDim` | `Matrix.insertCoord`, `Matrix.twoDimLayer`, `Matrix.IsHadamardArray`, `Matrix.IsProperHadamardArray`, `Matrix.IsHadamardArray.even_card`, `Matrix.isProperHadamardArray_of_twoDimLayer`, `Matrix.fourDimOfSqOrder` |
| Section 1: Product construction & Yang equivalence (lines 89–96) | `Papers.arxiv_2305_12415.DimensionConstructions` | `Papers.arxiv_2305_12415.yangProductArray`, `Papers.arxiv_2305_12415.twoDimLayer_yangProductArray_isHadamardEquiv`, `Papers.arxiv_2305_12415.isProperHadamardArray_yangProductArray`, `Papers.arxiv_2305_12415.exists_isProperHadamardArray_iff`, `Papers.arxiv_2305_12415.exists_isProperHadamardArray_fin_iff`, `Papers.arxiv_2305_12415.isProperHadamardArray_iff_forall_twoDimLayer_isHadamard` |
| Section 1: Theorem 1.2 (, lines 106–114) | `Papers.arxiv_2305_12415.DimensionConstructions` | `Papers.arxiv_2305_12415.hadamardDimStep`, `Papers.arxiv_2305_12415.isHadamardArray_hadamardDimStep`, `Papers.arxiv_2305_12415.isHadamardArray_hadamardDimStep_fin`, `Papers.arxiv_2305_12415.exists_isHadamardArray_fin_of_le`, `Papers.arxiv_2305_12415.not_isProperHadamardArray_hadamardDimStep_of_const_row` |
| Section 2: Hadamard equivalence, Eq.  & Type II | `Papers.arxiv_2305_12415.HammerSeberryCube` & `PaperLib.Combinatorics.HadamardMatrix.{Equivalence,Paley}` | `Papers.arxiv_2305_12415.paleyTypeIMatrix`, `Papers.arxiv_2305_12415.isHadamard_paleyTypeIMatrix`, `Papers.arxiv_2305_12415.isHadamard_paleyTypeIIMatrix`, `Matrix.IsHadamardEquiv`, `FiniteField.paleyTypeIMatrix`, `FiniteField.paleyTypeIIMatrix` |
| Section 2: Hammer–Seberry Paley cube (lines 155–165) | `Papers.arxiv_2305_12415.HammerSeberryCube` | `Papers.arxiv_2305_12415.hammerSeberryChar`, `Papers.arxiv_2305_12415.paleyCube`, `Papers.arxiv_2305_12415.isHadamardEquiv_paleyCubeMatrix2D_paleyTypeIMatrix`, `Papers.arxiv_2305_12415.sum_insertCoord_zero_infty_zero_paleyCube`, `Papers.arxiv_2305_12415.not_isHadamardArray_paleyCube`, `Papers.arxiv_2305_12415.twoDimLayer_paleyCube_isHadamard_or_eq_ones` |
| Section 2: Eq. , Lemmas –, Theorem  | `Papers.arxiv_2305_12415.PaleyThreeDim` | `Papers.arxiv_2305_12415.paley3DFun`, `Papers.arxiv_2305_12415.paley3DMatrix`, `Papers.arxiv_2305_12415.paley3DFun_cyclic_left`, `Papers.arxiv_2305_12415.paley3DFun_psl_smul`, `Papers.arxiv_2305_12415.isHadamardArray_paley3DMatrix`, `Papers.arxiv_2305_12415.twoDimLayer_paley3DMatrix_isHadamardEquiv`, `Papers.arxiv_2305_12415.isProperHadamardArray_paley3DMatrix_iff` |
| Abstract & Section 3: prime-power orders & order `22` | `Papers.arxiv_2305_12415.PrimePowerOrders` | `Papers.arxiv_2305_12415.exists_isHadamardArray_fin_three_of_isPrimePow_odd`, `Papers.arxiv_2305_12415.exists_isHadamardArray_fin_three_of_even_isPrimePow_pred`, `Papers.arxiv_2305_12415.exists_hadamard3D_previously_open_orders`, `Papers.arxiv_2305_12415.infinite_orders_mod_four_eq_two_not_two_mul_three_pow_hadamard3D`, `Papers.arxiv_2305_12415.exists_isHadamardArray_fin_three_of_mod_four_eq_two_lt_22`, `Papers.arxiv_2305_12415.exists_isHadamardArray_order_22_of_four_le`, `Papers.arxiv_2305_12415.ExistsHadamard3DOrder22` |
