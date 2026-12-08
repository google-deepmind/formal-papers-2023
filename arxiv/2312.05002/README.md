# Additive and Multiplicative Properties of Drazin Inverse under a New Weakly Commutativity Condition

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Rounak Biswas and Falguni Roy, *"Additive and multiplicative properties of Drazin inverse under a new weakly commutativity condition"*, `arXiv:2312.05002` (submitted 2023-12-08; compiled source `FIL-template.tex`). All paper-specific declarations are scoped inside `namespace Papers.arxiv_2312_05002`.

## Formalization Notes

The notes below record statement discrepancies identified during the Lean 4 formalization of Rounak Biswas and Falguni Roy, *"Additive and multiplicative properties of Drazin inverse under a new weakly commutativity condition"*, `arXiv:2312.05002` (`FIL-template.tex`). Each item cites the compiled TeX source location, provides a compiling Lean counterexample satisfying all standing and local hypotheses of the paper, and states the sharp amended theorem proved in Lean.

---

### 1. Lemma 2.3 (`FIL-template.tex:241–261`)

#### Source Statement
In Section 2 (`FIL-template.tex:242`), Lemma 2.3 states:
> "If $A, B \in \mathcal{B}(X)$ are $A$-weakly commutative operators and $A \in \mathcal{B}(X)^{nil}$ then $AB \in \mathcal{B}(X)^{nil}$. Moreover, if $A, B$ are $B$-weakly commutative and $B \in \mathcal{B}(X)^{nil}$, then $A + B \in \mathcal{B}(X)^{nil}$."

#### Note
The first sentence holds as stated (`IsLeftWeaklyCommutative.isNilpotent_mul_of_left` in `WeaklyCommutative.lean`). In the second sentence, although the proof at `FIL-template.tex:252` explicitly introduces $k_1$ as the nilpotency index of $A$, the printed statement text at line `242` omits the hypothesis $A \in \mathcal{B}(X)^{\mathrm{nil}}$. (In addition, the proof at line `255` argues by symmetry on $\sum_{i=1}^m q_i \ge k$, which assumes $A$-weak commutativity alongside $B$-weak commutativity.) Without $A \in \mathcal{B}(X)^{\mathrm{nil}}$, the printed second sentence does not hold even when $A$ and $B$ are nonzero, non-commuting $\{A, B\}$-weakly commutative operators on a complex Banach space.

#### Lean Counterexample
In `WeaklyCommutative.lean` (`not_isNilpotent_add_of_isRightWeaklyCommutative_of_isNilpotent_right`), on $X = \mathbb{C}^2$ (`EuclideanSpace ℂ (Fin 2)`), take
$$A = \begin{bmatrix} 1 & 0 \\ 0 & -1 \end{bmatrix}, \qquad B = \begin{bmatrix} 0 & 1 \\ 0 & 0 \end{bmatrix}.$$
Then $A \neq 0$, $B \neq 0$, $A B = B \neq -B = B A$, $A, B$ are $\{A, B\}$-weakly commutative (witnessed by $C_1 = -B$, $C_2 = -A$), and $B$ is nilpotent ($B^2 = 0$), yet $(A + B)^2 = I_2$, so $A + B$ is not nilpotent.

#### Amended Statement
In `WeaklyCommutative.lean` (`IsRightWeaklyCommutative.isNilpotent_add`), restoring `IsNilpotent a` yields the sharp theorem requiring only $b$-weak commutativity (without needing $a$-weak commutativity): if $a, b$ are nilpotent and $b$-weakly commutative in a semiring $A$ (in particular, in $\mathcal{B}(X)$), then $a + b$ is nilpotent. The $\{a, b\}$-weakly commutative specialization is also provided as `IsWeaklyCommutativePair.isNilpotent_add`.

---

### 2. Theorem 2.11 (`FIL-template.tex:321–325`)

#### Source Statement
In Section 2 (`FIL-template.tex:322–325`), Theorem 2.11 states that if $A \in \mathcal{B}(X)^D$, $B \in \mathcal{B}(X)^{\mathrm{nil}}$, and $A, B$ are $\{A, B\}$-weakly commutative, then $A + B \in \mathcal{B}(X)^D$ and
$$(A + B)^D = (I + A^D B)^{-1} A^D = \left(\sum_{n=0}^{i(A)-1} (A^D)^{2n} (-AB)^n\right) A^D.$$

#### Note
Both $A + B \in \mathcal{B}(X)^D$ and $(A + B)^D = (I + A^D B)^{-1} A^D$ hold as stated (`isDrazinInvertible_add_of_isNilpotent`, `isUnit_one_add_drazinInverse_mul`, `drazinInverse_add_of_isNilpotent` in `AdditiveDrazin.lean`). However, the finite-sum upper limit $i(A) - 1$ in the second equality is too small in general: the Neumann series for $(I + A^D B)^{-1} = (I + (A^D)^2 A B)^{-1}$ truncates at the nilpotency index $k$ of $B$ (or of $(A^D)^2 AB$), which is independent of the Drazin index $i(A)$. When $A$ is invertible ($i(A) = 0$) the printed index range $0 \le n \le -1$ is empty, and even when $A$ is singular with $i(A) = 1$, a nilpotent $B$ of index $2$ violates the printed formula.

#### Lean Counterexample
In `AdditiveDrazin.lean` (`drazinAddNil_printedBound_counterexample`), on $X = \mathbb{C}^3$ (`EuclideanSpace ℂ (Fin 3)`), take
$$A = \begin{bmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 0 \end{bmatrix}, \qquad B = \begin{bmatrix} 0 & 1 & 0 \\ 0 & 0 & 0 \\ 0 & 0 & 0 \end{bmatrix}.$$
Then $A$ is Drazin invertible with $i(A) = 1$ and $A^D = A$, $B$ is nilpotent ($B^2 = 0$), and $AB = BA$ (so $A, B$ are $\{A, B\}$-weakly commutative). Yet
$$(A + B)^D = \begin{bmatrix} 1 & -1 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 0 \end{bmatrix} \neq \begin{bmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 0 \end{bmatrix} = \left(\sum_{n=0}^{i(A)-1} (A^D)^{2n}(-AB)^n\right) A^D.$$

#### Amended Statement
In `AdditiveDrazin.lean` (`drazinInverse_add_of_pow_eq_zero`), replacing the upper limit by any $k \in \mathbb{N}$ satisfying $B^k = 0$ yields the exact identity:
$$(A + B)^D = \left(\sum_{n=0}^{k-1} (A^D)^{2n} (-AB)^n\right) A^D.$$

---

### 3. Theorem 2.12 (`FIL-template.tex:352–369`, Eq. (6))

#### Source Statement
Theorem 2.12 (`FIL-template.tex:353–357`, repeated in the proof at line `365`) states that if $A, B \in \mathcal{B}(X)^D$ are $\{A, B\}$-weakly commutative and $A^2 A^D (I + A^D B) \in \mathcal{B}(X)^D$, then $A + B \in \mathcal{B}(X)^D$ and
$$\begin{aligned}
(A + B)^D &= \left(A^2 A^D (I + A^D B)\right)^D + (I - A A^D) B^D \left(A (I - A A^D) B^D + I\right)^{-1} \\
&= \left(A^2 A^D (I + A^D B)\right)^D + (I - A A^D) B^D \left(\sum_{n=0}^{i(A)-1} (-AB)^{n-1} (B^D)^{2n}\right).
\end{aligned}$$

#### Note
The Drazin invertibility of $A + B$ and the first formula (`isDrazinInvertible_add_of_isDrazinInvertible_core`, `drazinInverse_add_of_isDrazinInvertible_core`) hold as printed, and here the upper limit $i(A) - 1$ is correct because the nilpotent summand on $\mathcal{N}(A A^D)$ is $A_2$, which satisfies $A_2^{i(A)} = 0$. However, the exponent $(-AB)^{n-1}$ in the second equality (and in Eq. (6) at `FIL-template.tex:365`) is a typographical slip for $(-AB)^n$ (as printed in Corollary 2.13(i)–(ii) at `FIL-template.tex:377, 379`). At $n = 0$, $(-AB)^{-1}$ need not exist when $A$ or $B$ is singular, and even under truncated subtraction $0 - 1 = 0$ the sum disagrees with $(A + B)^D$.

#### Lean Counterexample
In `AdditiveDrazin.lean` (`drazinAddCore_printedExponent_counterexample`), on $X = \mathbb{C}^2$ (`EuclideanSpace ℂ (Fin 2)`), take
$$A = \begin{bmatrix} 0 & 1 \\ 0 & 0 \end{bmatrix}, \qquad B = I_2.$$
Here $A^2 = 0$, so $A \in \mathcal{B}(X)^D$ with $A^D = 0$ and $i(A) = 2$; $B$ is invertible with $B^D = I_2$ and commutes with $A$, so $A^2 A^D(I + A^D B) = 0 \in \mathcal{B}(X)^D$. Then $(A + B)^D = (I_2 + A)^{-1} = I_2 - A$, whereas with exponent `n - 1` (under natural subtraction) the printed right-hand side evaluates to $0 + I_2 \cdot (I_2 + I_2) = 2 I_2 \neq I_2 - A$.

#### Amended Statement
In `AdditiveDrazin.lean` (`drazinInverse_add_of_isDrazinInvertible_core_sum`), replacing $(-AB)^{n-1}$ by $(-AB)^n$ yields the true formula matching Corollary 2.13(ii):
$$(A + B)^D = \left(A^2 A^D (I + A^D B)\right)^D + (I - A A^D) B^D \left(\sum_{n=0}^{i(A)-1} (-AB)^n (B^D)^{2n}\right).$$

---

### 4. Lemma 5.2 (`FIL-template.tex:544–555`)

#### Source Statement
In Section 5 (`FIL-template.tex:545`), Lemma 5.2 states:
> "If $a,b\in\mathcal{A}$ are $a$-weakly commutative such that $a\in\mathcal{A}^{qnil}$ then $ab\in\mathcal{A}^{qnil}.$ Moreover, if $a,b$ are $b$-weakly commutative and $b\in\mathcal{A}^{qnil}$, then $a+b\in\mathcal{A}^{qnil}.$"

#### Note
The first sentence holds as stated (`isQuasinilpotent_mul_of_isLeftWeaklyCommutative` in `BanachAlgebraGDrazin.lean`). In the second sentence (unlike Lemma 2.3, whose proof explicitly introduces the nilpotency indices $k_1, k_2$ of both $A$ and $B$), the assumption $a \in \mathcal{A}^{\mathrm{qnil}}$ is omitted in both the statement and the proof text (`FIL-template.tex:553`), which sets $(a+b)^2 = a^2 + ab + ba + b^2$ and claims $a^2 \in \mathcal{A}^{\mathrm{qnil}}$ without assuming $a \in \mathcal{A}^{\mathrm{qnil}}$ (and also invokes $\{a, b\}$-weak commutativity rather than $b$-weak commutativity alone). Without $a \in \mathcal{A}^{\mathrm{qnil}}$, even $\{a, b\}$-weak commutativity and $b \in \mathcal{A}^{\mathrm{qnil}}$ do not imply $a + b \in \mathcal{A}^{\mathrm{qnil}}$.

#### Lean Counterexamples
In `BanachAlgebraGDrazin.lean`:
1. `complex_not_isQuasinilpotent_add_of_isWeaklyCommutativePair`: in $\mathcal{A} = \mathbb{C}$, $a = 1$ and $b = 0$ are $\{a, b\}$-weakly commutative with $b \in \mathbb{C}^{\mathrm{qnil}}$, yet $a + b = 1 \notin \mathbb{C}^{\mathrm{qnil}}$.
2. `exists_op_not_isQuasinilpotent_add_of_isWeaklyCommutativePair`: in the non-commutative unital complex Banach algebra $\mathcal{B}((\mathbb{C} \times \mathbb{C}) \times (\mathbb{C} \times \mathbb{C}))$, two nonzero, non-commuting operators `ceOpA` and `ceOpB` satisfy $a b = -b a$ (hence $\{a, b\}$-weak commutativity) and $b^2 = 0$ (so $b \in \mathcal{A}^{\mathrm{qnil}}$), while $(a + b)^2 = I$, so $a + b \notin \mathcal{A}^{\mathrm{qnil}}$.

#### Amended Statement
Restoring the hypothesis $a \in \mathcal{A}^{\mathrm{qnil}}$, the sharp statement holds under $b$-weak commutativity alone (`isQuasinilpotent_add_of_isRightWeaklyCommutative` in `BanachAlgebraGDrazin.lean`): if $a, b \in \mathcal{A}^{\mathrm{qnil}}$ are $b$-weakly commutative in a seminormed (in particular, complex Banach) algebra $\mathcal{A}$, then $a + b \in \mathcal{A}^{\mathrm{qnil}}$ (proved by binary word expansion of $(a+b)^n$ and estimating runs of $a$ versus intertwinings of $b$ via $a b = b c_2$, $b a = c_2 b$). The $\{a, b\}$-weakly commutative specialization corresponding to the proof argument in `FIL-template.tex:553` is also provided as `isQuasinilpotent_add_of_isWeaklyCommutativePair`.

## Source & Attribution

- **Title**: *Additive and multiplicative properties of Drazin inverse under a new weakly commutativity condition*
- **Author(s)**: Rounak Biswas, Falguni Roy
- **Copyright**: Copyright © 2023 Rounak Biswas, Falguni Roy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.05002 (`arXiv:2312.05002v1`, submitted 2023-12-08); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, theorems, lemmas, corollaries, remarks, and concrete matrix/operator examples from Sections 1–5 of `arXiv:2312.05002` in Lean 4 using only the standard Lean axioms (`propext`, `Classical.choice`, and `Quot.sound`), with zero `sorry`s or extra axioms.

- **Shared Drazin foundation**: Core algebraic Drazin and spectral-idempotent results—including the commuting-operator specialization noted in Remark 3.5 (`IsDrazinInvertible.mul_of_commute`, `IsDrazinInvertible.drazinInverse_mul_of_commute`, and `IsDrazinInvertible.commute_drazinInverse_of_commute`)—are reused from `PaperLib.RingTheory.GeneralizedInverse.Drazin`, `PaperLib.RingTheory.GeneralizedInverse.SpectralIdempotent`, and `PaperLib.Analysis.Spectral.GeneralizedDrazin.Basic`.
- **Natural generality**: Purely algebraic statements in Sections 1, 3, and 4 are proved over arbitrary unital rings (and monoids with zero where applicable), operator results over arbitrary normed spaces over normed fields, and Banach-algebra results over normed rings (or complete normed rings where Neumann invertibility is needed).
- **Strengthened statements and repaired formalization notes**: Theorem 2.14 (`isDrazinInvertible_add_of_isNilpotent_of_coreCommSq`) and Lemma 4.1 (`isDrazinInvertible_add_iff_of_eq_mul_of_isUnit`) omit unused redundant hypotheses from the paper. Four statement discrepancies in the compiled source (Lemma 2.3, Theorem 2.11, Theorem 2.12, and Lemma 5.2) are disproved by compiling Lean counterexamples and replaced by sharp amended theorems; see `## Formalization Notes`.

## Module Overview

| Module | Mathematical Contents |
|:--- |:--- |
| [`Papers/arxiv_2312_05002/`](Papers/arxiv_2312_05002/) | Umbrella re-exporting all submodules |
| [`GDrazinBasics.lean`](Papers/arxiv_2312_05002/GDrazinBasics.lean) | Koliha g-Drazin inverse, uniqueness, Drazin bridges, Peirce $2 \times 2$ matrix blocks |
| [`WeaklyCommutative.lean`](Papers/arxiv_2312_05002/WeaklyCommutative.lean) | Weak commutativity (`a`-wc, `b`-wc, `{a,b}`-wc), $M_2(\mathbb{C})$/$\mathcal{B}(\mathbb{C}^2)$ witnesses, Cline's formula, nilpotency/unit lemmas, block-triangular Drazin theorems |
| [`OperatorSplitting.lean`](Papers/arxiv_2312_05002/OperatorSplitting.lean) | Idempotent commutation, ring Peirce diagonal splitting, topological core–nilpotent splitting $X = \mathcal{R}(AA^D) \oplus \mathcal{N}(AA^D)$ |
| [`AdditiveDrazin.lean`](Papers/arxiv_2312_05002/AdditiveDrazin.lean) | Section 2 counterexamples, Drazin-plus-nilpotent formulas, four-way equivalence, additive representations, generalized additive theorems |
| [`MultiplicativeAndApps.lean`](Papers/arxiv_2312_05002/MultiplicativeAndApps.lean) | Section 3 product theorems and $3 \times 3$ witnesses, Section 4 applications, and $\ell^2(\mathbb{C})$ involutive operators |
| [`BanachAlgebraGDrazin.lean`](Papers/arxiv_2312_05002/BanachAlgebraGDrazin.lean) | Section 5 quasinilpotent and g-Drazin theory in normed/Banach algebras, plus 5D operator witness |

## Section-to-Module Mapping

- **Introduction (Eq. (1), Eq. (2), g-Drazin)**: `GDrazinBasics.lean` (`IsGDrazinInverseOf`, `IsGDrazinInvertible`, `gDrazinInverse`, `gDrazinSpectralIdempotent`, `isGDrazinInvertible_of_isDrazinInvertible`) and `OperatorSplitting.lean` (`drazinCoreNilpotentEquiv`, `drazinCore_eq_range_pow`, `drazinNil_eq_ker_pow`, `isUnit_drazinCore_restrict`, `isNilpotent_drazinNil_restrict`).
- **Section 1 (Weakly commutative elements)**: `WeaklyCommutative.lean`:
  - Definitions 1.1 & 1.3: `IsLeftWeaklyCommutative`, `IsRightWeaklyCommutative`, `IsWeaklyCommutativePair`, `Commute.isLeftWeaklyCommutative`, `Commute.isWeaklyCommutativePair`.
  - Remark 1.2: `isLeftWeaklyCommutative_of_eq_mul_of_mul_eq`.
  - Lemmas 1.4 & 1.5: `IsLeftWeaklyCommutative.sq_mul_eq`, `IsLeftWeaklyCommutative.commute_of_isIdempotentElem`.
  - Remarks 1.6 & 1.8, Example 1.7: `leftWeaklyCommutative_setOf_subset_commute_sq`, `not_leftWeaklyCommutative_subset_chenSheibaniFamily`, `example17A`–`C`, `example17_sq_mul_eq_and_ne`, `example17_not_mem_chenSheibaniFamily`, `not_isRightWeaklyCommutative_example17`, and operator counterparts `example17OpA`–`C`.
- **Section 2 (Additive properties)**:
  - Foundations (`WeaklyCommutative.lean`): Lemma 2.1 (`isNilpotent_add_of_mul_eq_zero`), Theorem 2.2 (`isDrazinInvertible_lowerTriangularBlockCLM`, `drazinInverse_lowerTriangularBlockCLM`, `IsDrazinInvertible.lowerTriangularBlockCLM_right`, `IsDrazinInvertible.lowerTriangularBlockCLM_left`), Lemma 2.3 (`IsLeftWeaklyCommutative.isNilpotent_mul_of_left`, repaired `IsRightWeaklyCommutative.isNilpotent_add`, counterexample `not_isNilpotent_add_of_isRightWeaklyCommutative_of_isNilpotent_right`), Lemma 2.6 (`isUnit_add_of_isRightWeaklyCommutative_of_commute_sq`), Corollary 2.9 (`IsWeaklyCommutativePair.isUnit_add_of_isUnit_of_isNilpotent`).
  - Main additive results (`AdditiveDrazin.lean`): Remarks 2.4 & 2.7, Examples 2.5 & 2.8 (`example25*`, `example28*`), Theorem 2.10 (`isDrazinInvertible_add_tfae`), Theorem 2.11 (`isDrazinInvertible_add_of_isNilpotent`, `drazinInverse_add_of_isNilpotent`, repaired `drazinInverse_add_of_pow_eq_zero`, counterexample `drazinAddNil_printedBound_counterexample`), Theorem 2.12 (`isDrazinInvertible_add_of_isDrazinInvertible_core`, `drazinInverse_add_of_isDrazinInvertible_core`, repaired `drazinInverse_add_of_isDrazinInvertible_core_sum`, counterexample `drazinAddCore_printedExponent_counterexample`), Corollary 2.13(i)–(iii) (`drazinInverse_add_of_isDrazinInvertible_{bicore,leftCore,rightCore}`), Theorem 2.14 (`isDrazinInvertible_add_of_isNilpotent_of_coreCommSq`), Theorem 2.15 (`isDrazinInvertible_add_of_mul_core_eq_zero`).
- **Section 3 (Multiplicative properties)**:
  - `OperatorSplitting.lean`: Theorem 3.1 (`commute_mul_drazinInverse_of_eq_mul_of_mul_eq`, `drazinInverse_mul_eq_of_eq_mul_of_mul_eq`), Corollary 3.2 (`commute_mul_drazinInverse_of_isLeftWeaklyCommutative`).
  - `MultiplicativeAndApps.lean`: Theorem 3.3 (`isDrazinInvertible_mul_of_isWeaklyCommutativePair`, `drazinInverse_mul_of_isWeaklyCommutativePair`), Example 3.4 (`example34A`, `example34B`, `example34_properties`, `example34Op*`), Corollary 3.6 (`isDrazinInvertible_mul_of_proj_isRightWeaklyCommutative`, `drazinInverse_mul_of_proj_isRightWeaklyCommutative`).
- **Section 4 (Applications)**: `MultiplicativeAndApps.lean`:
  - Lemma 4.1 (`isDrazinInvertible_add_iff_of_eq_mul_of_isUnit`), Theorem 4.2 (`isDrazinInvertible_add_of_sq_eq_one`, `drazinInverse_add_of_sq_eq_one`), Example 4.3 (`block3CLM`, `example43T`, `example43S`, `example43_isDrazinInvertible_add`, `example43_drazinInverse_add`), Theorem 4.4 (`isDrazinInvertible_add_of_leftWeakly_of_isUnit`), Proposition 4.5 (`isDrazinInvertible_sq_mul_and_mul_left_of_commute`).
- **Section 5 (Generalized Drazin inverse in a Banach algebra)**:
  - `GDrazinBasics.lean`: Peirce $2 \times 2$ representation (`peirceProj`, `peirceMatrix`, `sum_peirceMatrix_eq`, `peirceMatrix_unique`).
  - `BanachAlgebraGDrazin.lean`: Lemma 5.1 (`isQuasinilpotent_add_of_mul_eq_zero_or_commute`), Lemma 5.2 (`isQuasinilpotent_mul_of_isLeftWeaklyCommutative`, repaired `isQuasinilpotent_add_of_isRightWeaklyCommutative`, counterexamples `complex_not_isQuasinilpotent_add_of_isWeaklyCommutativePair` and `exists_op_not_isQuasinilpotent_add_of_isWeaklyCommutativePair`), Theorem 5.3 (`gDrazin_commute_of_weak_witness`), Corollary 5.4 (`commute_mul_gDrazinInverse_of_isLeftWeaklyCommutative`), Theorem 5.5 (`isGDrazinInvertible_mul_of_isWeaklyCommutativePair`, `gDrazinInverse_mul_of_isWeaklyCommutativePair`), Theorem 5.6 (`isUnit_add_of_isUnit_of_isQuasinilpotent`, `ringInverse_add_of_isUnit_of_isQuasinilpotent`), Theorem 5.7 (`isGDrazinInvertible_add_of_isQuasinilpotent`, `gDrazinInverse_add_of_isQuasinilpotent`), Theorem 5.8 (`isGDrazinInvertible_add_tfae_of_isWeaklyCommutativePair`), and the concrete operator witness (`witnessOpA`, `witnessOpB`, `witnessOp_theorem_mul`, `witnessOp_theorem_add_tfae`).

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2312_05002
lake exe axioms --module Papers.arxiv_2312_05002
```
