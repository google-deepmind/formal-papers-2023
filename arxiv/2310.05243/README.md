# On Maximality of Some Solvable and Locally Nilpotent Subalgebras of the Lie Algebra $W_n(K)$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of **D. Efimov, M. Sydorov, and K. Sysak**, *"On maximality of some solvable and locally nilpotent subalgebras of the Lie algebra $W_n(K)$"* (`arXiv:2310.05243v1`).

## Formalization Notes

Source paper: D. Efimov, M. Sydorov, and K. Sysak, *"On maximality of some solvable and locally nilpotent subalgebras of the Lie algebra $W_n(K)$"*, `arXiv:2310.05243v1` (2023).

### 1. Section 2, Equation `(1)` (`\label{eq2}`, `main.tex` lines 163–168 of `arXiv:2310.05243v1`)

#### Source Text

In the proof of Theorem 1, for an upper-triangular linear derivation
$$D = \sum_{a=1}^n \sum_{b=a}^n \lambda_{a,b} x_b \partial_a \in S \setminus u_n(K)$$
and indices $1 \le i < j \le n$, Equation `(1)` (`\label{eq2}`, `main.tex` lines 163–166) expands $D_0 = [x_i \partial_j, D]$ as
$$[x_i \partial_j, D] = x_i \lambda_{1,j} \partial_1 + \dots + x_i \lambda_{i,j} \partial_i + \dots + x_i \lambda_{j,j} \partial_j - (\lambda_{1,i} x_i + \dots + \lambda_{j,i} x_i)\partial_j,$$
and line 168 concludes from Equation `(1)` that
$$[D_0, x_i \partial_j] = \lambda_{i,j} x_i \partial_j.$$

#### Note

Because $[x_i \partial_j, \lambda_{a,b} x_b \partial_a] = \delta_{j,b} \lambda_{a,j} x_i \partial_a - \delta_{a,i} \lambda_{i,b} x_b \partial_j$, the subtracted $\partial_j$-component of $[x_i \partial_j, D]$ comes from the $a = i$ summand $D(x_i)\partial_i = \bigl(\sum_{b=i}^n \lambda_{i,b} x_b\bigr)\partial_i$, yielding
$$[x_i \partial_j, D] = \sum_{a=1}^j \lambda_{a,j} x_i \partial_a - \sum_{b=i}^n \lambda_{i,b} x_b \partial_j.$$
In the second sum, the $b = j$ term $-\lambda_{i,j} x_j \partial_j$ does not commute with $x_i \partial_j$:
$$[-\lambda_{i,j} x_j \partial_j, x_i \partial_j] = +\lambda_{i,j} x_i \partial_j,$$
which adds to $[x_i \lambda_{i,j} \partial_i, x_i \partial_j] = \lambda_{i,j} x_i \partial_j$ to give a factor of $2$:
$$[[x_i \partial_j, D], x_i \partial_j] = 2 \lambda_{i,j} x_i \partial_j.$$

#### Concrete Counterexample & Amended Identity in Lean

In `Papers/arxiv_2310_05243/TriangularMaximality.lean` (`namespace Papers.arxiv_2310_05243`), over the algebraically closed characteristic-zero field $K = \mathbb{C}$ in $n = 2$ variables ($0$-indexed $i = 0 < j = 1$) with $D = x_1 \partial_0 \notin u_2(\mathbb{C})$ ($\lambda_{0,1} = 1$ and all other $\lambda_{a,b} = 0$):

- **`Papers.arxiv_2310_05243.eq2_expansion_counterexample_complex`** verifies that $D = x_1 \partial_0 \notin u_2(\mathbb{C})$ and
  $$[x_0 \partial_1, x_1 \partial_0] = x_0 \partial_0 - x_1 \partial_1 \neq x_0 \partial_0.$$
- **`Papers.arxiv_2310_05243.eq2_double_commutator_counterexample_complex`** verifies that
  $$[[x_0 \partial_1, x_1 \partial_0], x_0 \partial_1] = 2 x_0 \partial_1 \neq 1 \cdot x_0 \partial_1.$$
- **`Papers.arxiv_2310_05243.lie_X_smul_pderiv_upperLinear`** and **`Papers.arxiv_2310_05243.lie_lie_X_smul_pderiv_upperLinear`** prove the sharp general identities for all $n \in \mathbb{N}$ and $i < j$.

Because $\mathrm{char}(K) = 0$, $2 \lambda_{i,j} \neq 0 \iff \lambda_{i,j} \neq 0$, so $x_i \partial_j$ remains an eigenvector of $\mathrm{ad}(D_0)$ with nonzero eigenvalue $2 \lambda_{i,j}$ whenever $\lambda_{i,j} \neq 0$, and **Theorem 1** holds without any change to its hypotheses or conclusion.

## Source & Attribution

- **Title**: *On maximality of some solvable and locally nilpotent subalgebras of the Lie algebra $W_n(K)$*
- **Authors**: D. Efimov, M. Sydorov, and K. Sysak
- **Source**: [https://arxiv.org/abs/2310.05243](https://arxiv.org/abs/2310.05243) (formalized from `arXiv:2310.05243v1`, submitted 2023-10-08)
- **Copyright**: Copyright © 2023 D. Efimov, M. Sydorov, and K. Sysak (retained under the source license)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (full legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original paper is provided without warranties of any kind, as set forth in Section 5 of CC BY 4.0 ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2310_05243/` and `Papers/arxiv_2310_05243/*.lean`) together with `README.md` constitute an AI-generated Lean 4 formalization adapted from `arXiv:2310.05243v1` by translating its mathematical definitions, lemmas, and theorems into machine-checked proofs. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, lemmas, and theorems in `arXiv:2310.05243v1` are formalized in Lean under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms or `megatheorem` assumptions. All paper declarations reside in `namespace Papers.arxiv_2310_05243`.

Let $P_n = K[x_1, \dots, x_n]$ (`MvPolynomial (Fin n) K`) denote the multivariate polynomial algebra over $K$ and $W_n(K) = \mathrm{Der}_K(P_n)$ (`Derivation K (MvPolynomial (Fin n) K) (MvPolynomial (Fin n) K)`) the Witt Lie algebra of $K$-derivations on $P_n$, with $P_i = K[x_1, \dots, x_i]$ (`MvPolynomial.supported K {j : Fin n | j < i}` in $0$-indexed coordinates) and partial derivatives $\partial_i = \partial / \partial x_i$ (`MvPolynomial.pderiv i`). Two classical subalgebras of $W_n(K)$ are studied:

1. **The triangular locally nilpotent subalgebra**
   $$u_n(K) = P_0 \partial_1 + P_1 \partial_2 + \dots + P_{n-1} \partial_n$$
   (`Papers.arxiv_2310_05243.triangularSubalgebra n K`), which consists of locally nilpotent derivations on $P_n$ and forms a locally nilpotent Lie algebra (non-nilpotent for $n \ge 2$, abelian for $n \le 1$). **Theorem 1** proves that $u_n(K)$ is a maximal locally nilpotent Lie subalgebra of $W_n(K)$.
2. **The affine-triangular solvable subalgebra**
   $$s_n(K) = (P_0 + x_1 P_0)\partial_1 + (P_1 + x_2 P_1)\partial_2 + \dots + (P_{n-1} + x_n P_{n-1})\partial_n$$
   (`Papers.arxiv_2310_05243.affineTriangularSubalgebra n K`), which strictly contains $u_n(K)$ for $n \ge 1$ and is solvable of exact derived length $2n$. **Theorem 2** proves that $s_n(K)$ is a maximal solvable Lie subalgebra of $W_n(K)$.

### Algebraic Generality Notes

- **Algebraic closure**: Although `arXiv:2310.05243v1` states a standing assumption that $K$ is an algebraically closed field of characteristic zero, algebraic closure is not needed in any proof; Lemmas 2–4 and Theorems 1–2 hold over every field $K$ of characteristic zero (`[Field K] [CharZero K]`), while Lemma 1 and local nilpotency / solvability of $u_n(R)$ and $s_n(R)$ hold over arbitrary commutative rings (`[CommRing R]`). Concrete intended-domain non-vacuity witnesses over $\mathbb{C}$ (`IsAlgClosed ℂ`) are provided alongside the general statements (`triangularSubalgebra_complex_three_witness` and `affineTriangularSubalgebra_complex_three_witness`).
- **Boundary ranks $n = 0, 1$**: Theorems 1 and 2 hold for all $n \in \mathbb{N}$ (for $n = 1$ in Theorem 1, scalar multiples $\mu E_1 = \mu x_1 \partial_1$ of the Euler derivation are ruled out uniformly via $[\mu E_1, \partial_1] = -\mu \partial_1$). For the introductory remark on non-nilpotency of $u_n(K)$, $u_n(K)$ is abelian and nilpotent when $n \le 1$ (`isNilpotent_triangularSubalgebra_of_le_one`) and non-nilpotent for all $n \ge 2$ (`not_isNilpotent_triangularSubalgebra`).
- **Lemma 3 hypothesis**: Lemma 3 holds for any $K$-Lie subalgebra $S \supsetneq u_n(K)$ (`exists_upperLinear_mem_diff_triangularSubalgebra`), generalizing the locally nilpotent case.

## Module Structure

| Module | Contents |
|:--- |:--- |
| `PaperLib/Algebra/Lie/LocallyNilpotent.lean` | General theory of locally nilpotent Lie rings and $R$-Lie algebras (`LieAlgebra.IsLocallyNilpotent`), base-ring invariance, permanence, directed unions, Noetherian collapse, and eigenvalue obstructions (`LieAlgebra.eq_zero_of_lie_eq_smul`). |
| `Papers/arxiv_2310_05243/PolynomialDerivations.lean` | Coordinate expansion in `pderiv`, `mkDerivationEquiv`, Lemma 1, Lemma 2 via `TauCeti.multiIndexDeriv`, and derivation and polynomial indices (`HasDerivIndex`, `HasPolyIndex`). |
| `Papers/arxiv_2310_05243/TriangularSubalgebras.lean` | Definitions and basic properties of $u_n(R)$ (`triangularSubalgebra`) and $s_n(R)$ (`affineTriangularSubalgebra`), local nilpotency of elements of $u_n(R)$, strict containment $u_n(R) < s_n(R)$, solvability, and exact derived length $2n$ of $s_n(K)$. |
| `Papers/arxiv_2310_05243/TriangularProperties.lean` | Local nilpotency and non-nilpotency ($n \ge 2$) of $u_n$ as a Lie algebra, and Lemma 3 (`exists_upperLinear_mem_diff_triangularSubalgebra`). |
| `Papers/arxiv_2310_05243/TriangularMaximality.lean` | Repaired commutator identity and $\mathbb{C}[x_1, x_2]$ counterexamples for Equation `(1)`, Theorem 1, and $\mathbb{C}$ witnesses. |
| `Papers/arxiv_2310_05243/SolvableMaximality.lean` | Section 3: Lemma 4 ($\mathfrak{sl}_2$-triple non-solvability), Theorem 2 (maximality of $s_n(K)$ among solvable subalgebras), and $\mathbb{C}$ witnesses. |
| `Papers/arxiv_2310_05243/` | Top-level umbrella re-exporting all five paper modules. |

## Paper-to-Lean Correspondence

All Lean identifiers below live in `namespace Papers.arxiv_2310_05243`.

| Paper Reference (`arXiv:2310.05243v1`) | Mathematical Statement | Lean Declaration(s) |
|:--- |:--- |:--- |
| Section 1 (`main.tex` line 85) | Unique decomposition $D = \sum_{i=1}^n D(x_i)\partial_i$ | `derivation_eq_sum_pderiv`, `mkDerivationEquiv` |
| Section 1 (`main.tex` lines 88–89) | $u_n(K)$ consists of locally nilpotent derivations and is a locally nilpotent Lie algebra (not nilpotent for $n \ge 2$) | `triangularSubalgebra`, `isLocallyNilpotent_of_mem_triangularSubalgebra`, `instIsLocallyNilpotentTriangularSubalgebra`, `not_isNilpotent_triangularSubalgebra` |
| Section 1 & 3 (`main.tex` lines 90–92, 184–185) | $u_n(K) \subsetneq s_n(K)$ ($n \ge 1$) and $s_n(K)$ is solvable of derived length $2n$ | `affineTriangularSubalgebra`, `triangularSubalgebra_lt_affineTriangularSubalgebra`, `instIsSolvableAffineTriangularSubalgebra`, `derivedLength_affineTriangularSubalgebra` |
| Section 1 & 3 (`main.tex` lines 95, 190) | Highest-variable index of a derivation $D$ and of a polynomial $f$ | `HasDerivIndex`, `HasPolyIndex` |
| Section 2, Lemma 1 (`\label{commuting}`, `main.tex` lines 103–110) | $[a D_1, b D_2] = a b [D_1, D_2] + a D_1(b) D_2 - b D_2(a) D_1$ | `lie_smul_smul`, `lie_smul_smul_of_lie_eq_zero` |
| Section 2, Lemma 2 (`\label{diff}`, `main.tex` lines 113–121) | Multi-index partial-derivative reduction to $c \in K^\times$ and to $\lambda_i x_i + g_i$ | `exists_multiIndexDeriv_pderiv_eq_C_of_one_le_totalDegree`, `exists_multiIndexDeriv_pderiv_eq_C_mul_X_add_of_one_le_degreeOf` |
| Section 2, Lemma 3 (`\label{lem2}`, `main.tex` lines 133–137) | Existence of an upper-triangular linear derivation in $S \setminus u_n(K)$ | `exists_upperLinear_mem_diff_triangularSubalgebra` |
| Section 2, Equation `(1)` (`\label{eq2}`, `main.tex` lines 163–168) | Commutator $[x_i \partial_j, D]$ and amended identity $[[x_i \partial_j, D], x_i \partial_j] = 2 \lambda_{i,j} x_i \partial_j$ | `lie_X_smul_pderiv_upperLinear`, `lie_lie_X_smul_pderiv_upperLinear` (see `## Formalization Notes`) |
| Section 2, Theorem 1 (`\label{th1}`, `main.tex` lines 152–154) | $u_n(K)$ is a maximal locally nilpotent subalgebra of $W_n(K)$ | `maximal_isLocallyNilpotent_triangularSubalgebra`, `triangularSubalgebra_complex_three_witness` |
| Section 3, Lemma 4 (`\label{sl2}`, `main.tex` lines 192–194) | Non-solvability of the subalgebra generated by $T_1, T_2, T_3$ | `not_isSolvable_lieSpan_of_apply_X_sl2`, `not_isSolvable_lieSpan_sl2_sum` |
| Section 3, Theorem 2 (`\label{th2}`, `main.tex` lines 201–203) | $s_n(K)$ is a maximal solvable subalgebra of $W_n(K)$ | `maximal_isSolvable_affineTriangularSubalgebra`, `affineTriangularSubalgebra_complex_three_witness` |
