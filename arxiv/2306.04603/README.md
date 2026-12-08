# Formalization of *Some ordered matrix semigroups* (`arXiv:2306.04603v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization of the compiled LaTeX source (`main.tex`, lines 1–269 ending at `\end{document}`) of *Some ordered matrix semigroups* (`arXiv:2306.04603v1`).

## Formalization Notes

The notes below record mathematical statement discrepancies in P. G. Romeo and Sathi P H, *"Some ordered matrix semigroups"*, `arXiv:2306.04603v1` (`main.tex`, compiled lines 1–269 ending at `\end{document}`), together with machine-checked counterexamples satisfying the paper's standing assumptions and sharp amended statements proved in Lean 4.

---

### 1. Section 1, Example 1(2) (`arXiv:2306.04603v1`, `main.tex` lines 62–64): Regularity of $M_n(R)$ Over Arbitrary Rings

- **Compiled source statement**: Example 1(2) (`main.tex`, line 63) states that all $n \times n$ matrices $M_n$ over a field $F$ or a ring $R$ are regular semigroups with respect to usual multiplication of matrices.
- **Note**: For an arbitrary unital ring $R$ and $n \ge 1$, the matrix ring $M_n(R)$ is von Neumann regular if and only if $R$ is von Neumann regular. Over $R = \mathbb{Z}$, the $2 \times 2$ scalar matrix $2 I_2$ has no inner inverse $X \in M_2(\mathbb{Z})$ satisfying $(2 I_2) X (2 I_2) = 2 I_2$, because comparing $(0, 0)$ entries gives $4 X_{00} = 2$, which has no integer solution.
- **Counterexample**: `Papers.arxiv_2306_04603.matrix_int_two_not_regular` (`Papers/arxiv_2306_04603/Preliminaries.lean`).
- **Formalized statement**: `Papers.arxiv_2306_04603.matrix_isRegular_of_isVonNeumannRegular` and `Papers.arxiv_2306_04603.matrix_isRegular_of_field` (`Papers/arxiv_2306_04603/Preliminaries.lean`).

---

### 2. Section 1, Kronecker Product Discussion (`arXiv:2306.04603v1`, `main.tex` lines 66–84): Dimension Change Under Kronecker Multiplication

- **Compiled source statement**: Lines 66–84 list the Kronecker product $\otimes$ as a matrix product with respect to which $M_n$ is a semigroup and conclude "$(M, \otimes)$ is a semigroup" from $(A \otimes B) \otimes C = A \otimes (B \otimes C)$.
- **Note**: For $A, B \in M_n(R)$, the Kronecker product $A \otimes B$ has size $n^2 \times n^2$ rather than $n \times n$. When $n = 2$ (and generally for $n \ge 2$), $n^2 \neq n$, so $\otimes$ is not a binary operation on $M_n(R)$ (and $(A \otimes B) \otimes C$ vs. $A \otimes (B \otimes C)$ agree only up to the canonical index reindexing `(Fin n × Fin n) × Fin n ≃ Fin n × (Fin n × Fin n)`).
- **Counterexample / obstruction**: `Papers.arxiv_2306_04603.kronecker_fin_two_dimension_mismatch` (`Papers/arxiv_2306_04603/Preliminaries.lean`).
- **Formalized statement**: `Papers.arxiv_2306_04603.kronecker_assoc_reindexed` (`Papers/arxiv_2306_04603/Preliminaries.lean`), proving associativity of `Matrix.kroneckerMap (· * ·)` modulo `Equiv.prodAssoc`.

---

### 3. Section 1, Largest Compatible Suborder $P_1$ (`arXiv:2306.04603v1`, `main.tex` lines 112–114): Adjoining an Identity for Non-Unital Semigroups

- **Compiled source statement**: Given any partial order $P$ on a semigroup $S$, lines 112–114 define
  $$P_1 = \{(x, y) \mid (axb, ayb) \in P \text{ for all } a, b \in S\}$$
  and state that $P_1$ is the largest compatible partial order contained in $P$.
- **Note**: Because $a, b$ range only over $S$ and $S$ need not contain an identity element, $(x, y) \in P_1$ does not imply $(x, y) \in P$ or antisymmetry in general. On the two-element zero semigroup $S = \{\mathrm{false}, \mathrm{true}\}$ with $u \cdot v = \mathrm{false}$ for all $u, v \in S$ and equality partial order $P = \{(\mathrm{false}, \mathrm{false}), (\mathrm{true}, \mathrm{true})\}$, every pair $(x, y)$ satisfies $a x b = \mathrm{false} = a y b$, so $(\mathrm{false}, \mathrm{true}) \in P_1$ and $(\mathrm{true}, \mathrm{false}) \in P_1$: $P_1$ is neither contained in $P$ nor antisymmetric.
- **Counterexample**: `Papers.arxiv_2306_04603.twoElemZero_largestCompatible_not_suborder` (`Papers/arxiv_2306_04603/Preliminaries.lean`).
- **Amended statements**: `Papers.arxiv_2306_04603.largestCompatibleOrder_is_largest` (quantifying $(a, b)$ over $S^1 = \mathrm{WithOne}\, S$ in `largestCompatibleOrderWithOne`) and `Papers.arxiv_2306_04603.largestCompatibleOrderMonoid_is_largest` (confirming the literal $S$-quantified formula agrees and is sharp when $S$ is a monoid) (`Papers/arxiv_2306_04603/Preliminaries.lean`).

---

### 4. Section 2.1, Lemma 4 (`arXiv:2306.04603v1`, `main.tex` lines 154–165): Conrad's Relation on $M_n(R)$ Requires $R$ to Be Semiprime

- **Compiled source statement**: Lemma 4 (`main.tex`, line 158) states for an arbitrary ring $R$ that Conrad's relation $\rho$ on $M_n(R)$ is a partial order with respect to which $M_n(R)$ is an ordered semigroup; the proof (`main.tex`, line 163) invokes Example 1(2) to assert that $M_n(R)$ is regular and hence weakly separative.
- **Note**: Conrad's relation on $M_n(R)$ ($n \ge 1$) is a compatible partial order if and only if $R$ is semiprime (equivalently, $M_n(R)$ is weakly separative). Over $R = \mathbb{Z}/4\mathbb{Z}$, the nonzero matrix $A = 2 I_2 \in M_2(\mathbb{Z}/4\mathbb{Z})$ satisfies $A S A = 0$ for all $S \in M_2(\mathbb{Z}/4\mathbb{Z})$, hence $A \,\rho\, 0$ and $0 \,\rho\, A$ with $A \neq 0$, so antisymmetry fails.
- **Counterexample**: `Papers.arxiv_2306_04603.conradRel_zmod4_fin_two_counterexample` (`Papers/arxiv_2306_04603/MatrixOrders.lean`).
- **Amended statements**: `Papers.arxiv_2306_04603.conradRel_matrix_isCompatiblePartialOrder_iff` (exact `IsSemiprimeRing R` equivalence for nonempty finite $n$), `Papers.arxiv_2306_04603.conradRel_matrix_of_isSemiprimeRing`, and `Papers.arxiv_2306_04603.conradRel_matrix_of_isVonNeumannRegular` (`Papers/arxiv_2306_04603/MatrixOrders.lean`).

---

### 5. Section 2.2, Lemma 5 (`arXiv:2306.04603v1`, `main.tex` lines 168–189): Left and Right Star Orders Require a Proper Star

- **Compiled source statement**: For an arbitrary ring $R$, Lemma 5 (`main.tex`, line 179) states that the left star order $\star\le$ and right star order $\le\star$ are partial orders on $M_n(R)$; the proof invokes the Moore–Penrose inverse $A^\dagger$.
- **Note**: Over rings (or even fields) lacking a positive-definite / proper star involution ($A^* A = 0 \Rightarrow A = 0$ on vectors/matrices), a Moore–Penrose inverse need not exist and antisymmetry of $\star\le$ can fail. Over $R = \mathbb{Z}/2\mathbb{Z}$ (or the field $R = \mathbb{Z}/5\mathbb{Z}$, where $1^2 + 2^2 = 0$) with trivial involution $x^* = x$, distinct rank-$1$ matrices $A \neq B \in M_2(R)$ satisfy both $A \star\le B$ and $B \star\le A$.
- **Counterexamples**: `Papers.arxiv_2306_04603.leftStarLE_zmod2_not_antisymm` and `Papers.arxiv_2306_04603.leftStarLE_zmod5_not_antisymm` (`Papers/arxiv_2306_04603/MatrixOrders.lean`).
- **Amended statements**: `Papers.arxiv_2306_04603.leftStarLE_isPartialOrder` and `Papers.arxiv_2306_04603.rightStarLE_isPartialOrder` (`Papers/arxiv_2306_04603/MatrixOrders.lean`), proving both are partial orders over any `[StarOrderedRing R] [IsProperStar R]` (covering $\mathbb{Z}, \mathbb{Q}, \mathbb{R}, \mathbb{C}$).

---

### 6. Section 2.2, Lemma 6 (`arXiv:2306.04603v1`, `main.tex` lines 192–208): Failure of Multiplicative Compatibility of Star Orders for $n \ge 2$

- **Compiled source statement**: Lemma 6 (`main.tex`, line 193 and lines 206–207) states that $M_n(R)$ is an ordered semigroup under usual matrix multiplication and the left star ordering $\star\le$ (and similarly under the right star ordering $\le\star$).
- **Note**: For $n \ge 2$, neither the left star order nor the right star order is compatible with left or right matrix multiplication, even over $\mathbb{R}$ or $\mathbb{C}$. Specifically, in $M_2(\mathbb{R})$ (and $M_2(\mathbb{C})$), taking $A = E_{11}$, $B = I_2$, $C = \bigl(\begin{smallmatrix} 1 & 1 \\ 0 & 0 \end{smallmatrix}\bigr)$, and $D = \bigl(\begin{smallmatrix} 1 & 0 \\ 1 & 0 \end{smallmatrix}\bigr)$, one has $A \star\le B$ yet $(CA)^* CA \neq (CA)^* CB$ (so $CA \not\star\le CB$) and $\mathrm{range}(AD) \not\subseteq \mathrm{range}(BD)$ (so $AD \not\star\le BD$). Note also that in the proof (`main.tex`, lines 199–205), the step replacing $A^* B C$ by $(AC)^* B C$ requires $(AC)^* = C^* A^*$ without justifying the range step $R(AC) \subseteq R(BD)$ from $R(C) \subseteq R(D)$.
- **Counterexamples**: `Papers.arxiv_2306_04603.leftStarLE_real_fin_two_not_mul_compat`, `Papers.arxiv_2306_04603.leftStarLE_complex_fin_two_not_mul_compat`, and `Papers.arxiv_2306_04603.rightStarLE_real_fin_two_not_mul_compat` (`Papers/arxiv_2306_04603/MatrixOrders.lean`).
- **Sharp positive cases**: `Papers.arxiv_2306_04603.leftStarLE_fin_one_mul_compat` ($n = 1$ over a commutative domain with proper star order), `Papers.arxiv_2306_04603.leftStarLE_mul_left_of_isometry` (left multiplication by an isometry $C^* C = I$), and `Papers.arxiv_2306_04603.leftStarLE_mul_right_of_isUnit` (right multiplication by a unit matrix) (`Papers/arxiv_2306_04603/MatrixOrders.lean`).

---

### 7. Section 2.3, Property (1) (`arXiv:2306.04603v1`, `main.tex` line 216): PSD Matrices Are Hermitian, Not Conversely

- **Compiled source statement**: Property (1) (`main.tex`, line 216) states: "$A$ is PSD if and only if it is Hermitian, i.e., $A = A^\star$."
- **Note**: Every positive semidefinite complex matrix $A \in M_n(\mathbb{C})$ is Hermitian ($A^* = A$), whereas a Hermitian matrix need not be positive semidefinite: for example, $-I_2 \in M_2(\mathbb{C})$ satisfies $(-I_2)^* = -I_2$ while $(e_0)^* (-I_2) e_0 = -1 < 0$.
- **Counterexample**: `Papers.arxiv_2306_04603.hermitian_not_posSemidef_counterexample` (`Papers/arxiv_2306_04603/PositiveSemidefinite.lean`).
- **Formalized statement**: `Papers.arxiv_2306_04603.posSemidef_isHermitian` (forward implication) (`Papers/arxiv_2306_04603/PositiveSemidefinite.lean`).

---

### 8. Section 2.4, Lemma 7 (`arXiv:2306.04603v1`, `main.tex` lines 235–249): Loewner Order Compatibility Under Hadamard Multiplication Holds on $M_n^{\ge}$, Not on All of $M_n^H$

- **Compiled source statement**: Lemma 7 (`main.tex`, line 236 and lines 245–248) states that the Loewner partial order $\preceq$ is a compatible partial order on the semigroup $(M_n^H, \circ)$ of all Hermitian $n \times n$ complex matrices.
- **Note**: Compatibility of $\preceq$ with the Hadamard product $\circ$ fails on the full Hermitian space $M_n^H$ for $n \ge 1$ whenever multiplying by a negative Hermitian matrix: for $n = 2$, taking $A = B = -I_2 \in M_2^H$ and $0 = C \preceq D = I_2$ in $M_2^H$, one has $(B \circ D) - (A \circ C) = -I_2 \notin M_2^{\ge}$, so $A \circ C \not\preceq B \circ D$. (The proof on lines 245–248 restricts to $A, B \in M_n^{\ge}$ and notes $B \circ (D - C) + (B - A) \circ C \in M_n^{\ge}$, which requires $B \in M_n^{\ge}$ and $C \in M_n^{\ge}$.)
- **Counterexample**: `Papers.arxiv_2306_04603.loewnerLE_hermitian_hadamard_not_mono` (`Papers/arxiv_2306_04603/PositiveSemidefinite.lean`).
- **Amended statements**: `Papers.arxiv_2306_04603.loewnerLE_hermitian_partialOrder` (partial order on $M_n^H$), `Papers.arxiv_2306_04603.loewnerLE_psd_hadamard_mono` (making $(M_n^{\ge}, \circ, \preceq)$ an ordered semigroup), and `Papers.arxiv_2306_04603.loewnerLE_psd_hadamard_mul_le_mul` (`Papers/arxiv_2306_04603/PositiveSemidefinite.lean`).

## Source & Attribution

- **Title**: *Some ordered matrix semigroups*
- **Author(s)**: P. G. Romeo, Sathi P H
- **Copyright**: Copyright © 2023 P. G. Romeo, Sathi P H (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.04603v1 (`arXiv:2306.04603v1`, submitted 2023-06-07); arXiv math.GR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every formalizable definition, example, lemma, and property in the compiled preprint (`main.tex`, lines 1–269; post-`\end{document}` draft lines 270–300 are outside the compiled document) is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero open-conjecture assumptions. All paper-specific definitions, theorems, and local instances live in `namespace Papers.arxiv_2306_04603`.

Eight statement discrepancies in the compiled preprint (Example 1(2) for matrices over non-regular rings, Kronecker product dimension change, unital assumption for the largest compatible suborder $P_1$, Lemma 4's semiprime hypothesis for Conrad's order, Lemma 5's proper-star hypothesis for star orders, Lemma 6's failure of multiplicative compatibility for star orders when $n \ge 2$, the converse of Property (1) for Hermitian vs. PSD matrices, and Lemma 7's restriction of Loewner–Hadamard compatibility to the PSD cone $M_n^{\ge}$) are documented in `## Formalization Notes`, each with a machine-checked Lean counterexample and a sharp amended theorem.

## Section-to-Module Mapping

| Compiled Source (`main.tex`) | Lean Module | Main Declarations |
|:--- |:--- |:--- |
| §1 Preliminaries (lines 28–125) | [`Preliminaries.lean`](Papers/arxiv_2306_04603/Preliminaries.lean) | `innerInverses`, `outerInverses`, `reflexiveInverses`, `IsWeaklySeparative`, `isWeaklySeparative_of_regular`, `fullTrans_isRegular`, `matrix_isRegular_of_isVonNeumannRegular`, `matrixHadamardSemigroup`, `kronecker_assoc_reindexed`, `setRel_isOrderedSemigroup`, `largestCompatibleOrderWithOne`, `largestCompatibleOrder_is_largest`, `SInvariant`, `OrderedSubsemigroup` |
| §2, §2.1–2.2 Entrywise, Conrad, & Star Orders (lines 126–208) | [`MatrixOrders.lean`](Papers/arxiv_2306_04603/MatrixOrders.lean) | `matrix_nat_entrywise_isOrderedSemigroup`, `matrix_real_entrywise_not_orderedSemigroup`, `AbianRel`, `ConradRel`, `conradRel_isPartialOrder_iff_isWeaklySeparative`, `isSemiprimeRing_iff_isWeaklySeparative`, `conradRel_matrix_isCompatiblePartialOrder_iff`, `conradRel_matrix_of_isSemiprimeRing`, `LeftStarLE`, `RightStarLE`, `leftStarLE_isPartialOrder`, `rightStarLE_isPartialOrder`, `leftStarLE_real_fin_two_not_mul_compat`, `leftStarLE_fin_one_mul_compat` |
| §2.3–2.4 PSD Matrices & Loewner Order (lines 211–252) | [`PositiveSemidefinite.lean`](Papers/arxiv_2306_04603/PositiveSemidefinite.lean) | `posSemidef_iff_forall_dotProduct_nonneg`, `posDef_iff_forall_dotProduct_pos`, `posSemidef_isHermitian`, `posSemidef_principalMinor_nonneg`, `posSemidef_iff_exists_conjTranspose_mul_self`, `posSemidef_iff_exists_upperTriangular_cholesky`, `posSemidef_congruence_iff`, `posSemidef_iff_exists_sq`, `posSemidef_sq_unique`, `posSemidef_hadamard_posSemidef`, `posSemidef_approx_posDef_tendsto`, `HermitianMatrix.instSemigroupHadamard`, `PSDMatrix.instSemigroupHadamard`, `LoewnerLE`, `loewnerLE_hermitian_partialOrder`, `loewnerLE_psd_hadamard_mono` |
| Umbrella re-export | [`Papers/arxiv_2306_04603/`](Papers/arxiv_2306_04603/) | Exports all three paper submodules |

## Build and Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2306_04603
lake exe axioms --module Papers.arxiv_2306_04603
```
