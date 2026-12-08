# Transposed Poisson Structures on Generalized Witt Algebras and Block Lie Algebras

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of:

- **Title**: *Transposed Poisson structures on generalized Witt algebras and Block Lie algebras*
- **Authors**: Ivan Kaygorodov and Mykola Khrypchenko
- **Source**: `arXiv:2302.00403v1` (DOI: `10.1007/s00025-023-01962-y`, `main.tex`)

All compiled definitions, lemmas, propositions, theorems, and concrete remarks in Sections 1–3 of `arXiv:2302.00403v1` are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with three minor typographical/omitted-qualifier wording discrepancies in Section 3 and Theorem B documented collegially with compiling counterexamples and sharp repairs under `## Formalization Notes`.

## Scope Notes

- **Self-contained rank-1 classification**: The paper derives Theorem A(ii) from the Witt-type algebra $V(f)$ reduction and Proposition 26 of Kaygorodov–Khrypchenko (`arXiv:2210.00217`). Rather than assuming that external proposition conditionally, `Papers/arxiv_2302_00403/WittTypeAlgebra.lean` proves the complete $\frac{1}{2}$-derivation and mutation classification on `LieAlgebra.WittType f` directly from first principles.
- **Generality**: Generalized Witt algebras $W(A, V, \langle \cdot, \cdot \rangle)$ (`LieAlgebra.GenWitt pair`) are formalized over arbitrary vector spaces $V$ using `Module.rank F V` (`1 < Module.rank F V` vs `Module.rank F V = 1`), covering both finite- and infinite-dimensional $V$ without finite-dimensionality restrictions.

## Source & Attribution

- **Title**: *Transposed Poisson structures on generalized Witt algebras and Block Lie algebras*
- **Authors**: Ivan Kaygorodov and Mykola Khrypchenko
- **Source**: <https://arxiv.org/abs/2302.00403> (`arXiv:2302.00403v1`, DOI: `10.1007/s00025-023-01962-y`, submitted `2023-02-01`)
- **Upstream License / Dedication**: `CC0-1.0` — Creative Commons Zero v1.0 Universal (<https://creativecommons.org/publicdomain/zero/1.0/>, legal code: <https://creativecommons.org/publicdomain/zero/1.0/legalcode>; see `NOTICE`).
- **Warranty & Non-Endorsement**: Per `CC0-1.0` §4 and standard attribution practice, the authors and licensors offer the work as-is with no warranties of any kind, and this independent AI-assisted Lean 4 formalization is not endorsed by the original authors.

## Formalization Notes

Three minor statement/typographical discrepancies in `main.tex` (`arXiv:2302.00403v1`) are accompanied by compiling counterexamples and faithful repaired statements on canonical `BlockLie` carriers:

1. **Degree-$0$ $\frac{1}{2}$-derivation scalar constancy in the $g = 0$ regime (, `main.tex:692-694`)**:
   The printed statement reads *"$\varphi_0(x) = \varphi_0(y)$ for all $x, y \ne 0$"*, whereas the proof on line 725 establishes equality of the scalar coefficients $d_0(x) = d_0(y)$ for all $x, y \ne 0$.
   - **Counterexample (`propext, Classical.choice, Quot.sound`)**: `Papers.arxiv_2302_00403.BlockAlg.not_forall_apply_u_eq_of_isDeltaDerivation_BAlg_zero` (`Papers/arxiv_2302_00403/BlockZeroG.lean`), verified on `LieAlgebra.BlockLie.BAlg ℚ 0` (whose standing hypotheses are inhabited by `Papers.arxiv_2302_00403.BlockAlg.bAlg_zero_standing_nonvacuity`), taking $\varphi_0 = \mathrm{id}$ and $(1, 0) \ne (0, 1)$.
   - **Sharp repair**: `Papers.arxiv_2302_00403.BlockAlg.gradeCoeff_zero_eq_of_isDeltaDerivation_of_g_eq_zero`, proving `d x = d y` for all `x ≠ 0` and `y ≠ 0`, used to establish `Papers.arxiv_2302_00403.BlockAlg.deltaDerivationSubmodule_eq_span_id_alphaZero_of_g_eq_zero`.

2. **Omitted "up to isomorphism" qualifier in the $g = 0$ classification (, `main.tex:752-757`, and Theorem B(i), `main.tex:224`)**:
   Both statements assert that there is *"only one non-trivial transposed Poisson algebra structure $\cdot$ on $L(A, 0, f)$. It is given by $u_0 \cdot u_0 = u_0$"*, whereas the proof (line 767) shows every nonzero structure has $u_0 \cdot u_0 = l_0 u_0$ ($l_0 \in F^\times$) and is therefore unique **up to isomorphism** of transposed Poisson algebras.
   - **Counterexample (`propext, Classical.choice, Quot.sound`)**: `Papers.arxiv_2302_00403.BlockAlg.stdZeroMul_ne_two_smul_BAlg_zero` (`Papers/arxiv_2302_00403/BlockZeroG.lean`), proving on `BAlg ℚ 0` that both `stdZeroMul` and `(2 : ℚ) • stdZeroMul` satisfy `LieAlgebra.IsTransposedPoissonAlgebra`, are unequal as bilinear maps, and are related by `Nonempty (LieAlgebra.TransposedPoissonEquiv stdZeroMul ((2 : ℚ) • stdZeroMul))`.
   - **Sharp repairs**: `Papers.arxiv_2302_00403.BlockAlg.isTransposedPoissonAlgebra_iff_exists_smul_stdZeroMul_of_g_eq_zero` (exact nonzero scalar-multiple classification), `Papers.arxiv_2302_00403.BlockAlg.exists_lieEquiv_conjMul_stdZeroMul_of_g_eq_zero`, and `Papers.arxiv_2302_00403.BlockAlg.nonempty_transposedPoissonEquiv_stdZeroMul_of_g_eq_zero`.

3. **Theorem B(iii) print typo (`main.tex:229-231`)**:
   The introduction's Theorem B(iii) prints *"(g(a), h(a)) \neq (0, -1)"* where  (`main.tex:967-969`) intends *"(g(a), h(a)) = (0, -1)"*. When $g \neq 0$, an element with $(g(a), h(a)) \neq (0, -1)$ always exists, and every `LieAlgebra.IsTransposedPoissonMul` is still an extension by zero into `LieAlgebra.center` (and a usual Poisson multiplication), collapsing to `0` with `center = ⊥` when $A_{(0,-1)} = \emptyset$. Both the intended classification (`Papers.arxiv_2302_00403.BlockAlg.theoremB_classification`) and the literal item-(iii) analysis (`Papers.arxiv_2302_00403.BlockAlg.theoremB_literal_item_iii`, plus `BAlg ℚ (2⁻¹)` witness `Papers.arxiv_2302_00403.BlockAlg.bAlg_inv_two_witness`) are formalized.

## Module Architecture

All paper declarations live in `namespace Papers.arxiv_2302_00403` and reuse the canonical shared carriers `LieAlgebra.IsTransposedPoissonAlgebra`, `LieAlgebra.IsTransposedPoissonMul`, `LieAlgebra.IsPoissonMul`, `LieAlgebra.TransposedPoissonEquiv`, `LieAlgebra.mutationMul`, `LieAlgebra.extensionByZero`, `LieAlgebra.WittType`, `LieAlgebra.GenWitt`, and `LieAlgebra.BlockLie` from `PaperLib`.

| Module | Paper Section | Mathematical Content |
| :--- | :--- | :--- |
| `Papers.arxiv_2302_00403.Preliminaries` | §1 | Namespace `Prelim`: recalls & bridges for `IsTransposedPoissonMul`, `IsTransposedPoissonAlgebra`, `IsPoissonMul`, $\frac{1}{2}$-derivation characterization, vanishing criterion, conjugation transport, extensions by zero, Heisenberg check |
| `Papers.arxiv_2302_00403.WittTypeAlgebra` | §2.1 & Theorem A(ii) | Namespace `WittType`: Witt-type Lie algebras `LieAlgebra.WittType f`, Yu's Lie bracket criterion, `groupMul` mutations (`LieAlgebra.mutationMul`), complete $\frac{1}{2}$-derivation and transposed Poisson classification on $V(f)$ |
| `Papers.arxiv_2302_00403.GeneralizedWitt` | §2 (, Theorem A) | Namespace `GenWitt`: generalized Witt algebras `LieAlgebra.GenWitt pair`, non-degeneracy, rank-1 isomorphism to `LieAlgebra.WittType`, rank > 1 linear-independence lemma, homogeneous component criterion, Theorem A(i)–(ii), $\dim V = 1, 2$ witnesses |
| `Papers.arxiv_2302_00403.BlockAlgebra` | §3.1 | Namespace `BlockAlg`: Block Lie algebras `LieAlgebra.BlockLie`, Block's Lie criterion, $\mathcal{B}(q)$ (`LieAlgebra.BlockLie.BAlg`), center $Z(L)$ and derived ideal $[L, L]$, common non-vanishing, homogeneous $\frac{1}{2}$-derivation criterion |
| `Papers.arxiv_2302_00403.BlockZeroG` | §3.2.1 ($g = 0$) | Namespace `BlockAlg`: vanishing of nonzero-degree $\frac{1}{2}$-derivations, scalar constancy, $\Delta(L) = \mathrm{span}_F\{\mathrm{id}, \alpha\}$, classification up to `TransposedPoissonEquiv`, `BAlg ℚ 0` witnesses and counterexamples |
| `Papers.arxiv_2302_00403.BlockNonzeroG` | §3.2.2 ($g \neq 0$) | Namespace `BlockAlg`: vanishing lemmas, degree-$0$ rigidity, level sets, $\alpha_{(a,b)}$, $\Delta(L)$, classification, general $\mathcal{B}(q)$ level sets and $\mathcal{B}(1), \mathcal{B}(1/2)$ witnesses |
| `Papers.arxiv_2302_00403.BlockClassification` | Abstract & Theorem B | Namespace `BlockAlg`: automatic Poisson property (`isPoissonMul_of_isTransposedPoissonMul`), abstract 1-to-1 correspondence (`isTransposedPoissonMul_iff_existsUnique_extensionByZero`), unified `theoremB_classification`, `theoremB_literal_item_iii`, complex $\mathcal{B}(0)$ and rational $\mathcal{B}(q)$ witnesses |

## Verification

- Umbrella target: `Papers.arxiv_2302_00403` (`Papers/arxiv_2302_00403/`)
- All 8 paper modules (plus the 4 reusable `PaperLib` modules `PaperLib.Algebra.TransposedPoisson.ExtensionMutation`, `PaperLib.Algebra.Lie.WittAlgebra.WittType`, `PaperLib.Algebra.Lie.WittAlgebra.GeneralizedWitt`, and `PaperLib.Algebra.Lie.BlockLieAlgebra`) compile with zero `sorry`s, pass Lean 4 linters and `module-system` checks, and depend only on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
