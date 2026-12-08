# Formalization of `arXiv:2305.00898`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On strict isometric and strict symmetric commuting $d$-tuples of Banach space operators*
- **Author(s)**: B. P. Duggal
- **Copyright**: Copyright © 2023 B. P. Duggal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.00898 (`arXiv:2305.00898v2`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope

This formalization covers all definitions, introductory properties, lemmas, propositions, theorems, and remarks in the compiled source `main.tex` (lines 1–744; post-`\end{document}` bibliography fragments on lines 745–772 are ignored). Every declaration resides in `namespace Papers.arxiv_2305_00898` and is verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and without external axioms or megatheorems. In particular, the Paul–Gu tensor-splitting theorem (cited as `[PG, Theorem 1.1]` for Proposition 4.1) is proved from scratch over arbitrary nontrivial $\mathbb{C}$-algebras.

Five claims in the source preprint contain mathematical discrepancies, all documented with infinite-dimensional counterexamples on $\ell^2(\mathbb{N}, \mathbb{C})$ (or $\ell^2(\mathbb{N}, \mathbb{C}) \times \ell^2(\mathbb{N}, \mathbb{C})$) in [Formalization Notes](#formalization-notes):
- **Theorems 3.3 and 3.4** omit strictness on the assumed factor; we prove both infinite-dimensional counterexamples to the literal non-strict implications and the sharp strictness repairs.
- **Remark 3.6** (and the concluding sentence of the Abstract) conflate the commuting product with the tensor product; we prove the commuting-product reading, the general strictness preservation of tensor products, and an infinite-dimensional counterexample refuting the literal tensor-product claim.
- **Theorem 3.7(i) Equations (4)–(5)** print $\mathbb{R}_{\mathbb{A}_2}^{m_1 - 1}$ in place of $\mathbb{R}_{\mathbb{B}_2}^{m_1 - 1}$ and omit the exponent $m_2 - 1$ on $\mathbb{L}_{\mathbb{A}_1}$; we prove an infinite-dimensional counterexample to the literal Equations (4)–(5) and the sharp repaired characterization.
- **Remark 4.6** validly proves the power expansion and tensor-product invertibility (`main.tex:658–687`), which we formalize in full, while its concluding asymptotic collapse (`main.tex:689–698`) is false and refuted on $\ell^2(\mathbb{N}, \mathbb{C})$.

---

## Canonical Carriers

- **Banach space operators**: `BanachOp X := X →L[ℂ] X` (`Mathlib.Analysis.Normed.Operator.ContinuousLinearMap`) for any complex normed space `X` (`[NormedAddCommGroup X] [NormedSpace ℂ X]`).
- **Tensor product operator algebra**: `TensorBanachOp X := BanachOp X ⊗[ℂ] BanachOp X` (`Mathlib.RingTheory.TensorProduct.Basic`), the canonical algebraic tensor subalgebra of $B(\mathcal{X} \overline{\otimes}_\alpha \mathcal{X})$ into which $B(\mathcal{X}) \otimes_{\mathbb{C}} B(\mathcal{X})$ injects for any reasonable cross norm $\alpha$. All algebraic theorems are first established for general $\mathbb{C}$-algebras `𝒜` (`[Ring 𝒜] [Algebra ℂ 𝒜]`) and specialized to `BanachOp X` and `TensorBanachOp X`.
- **Infinite-dimensional Banach space witness**: `lp (fun _ : ℕ => ℂ) 2` ($\ell^2(\mathbb{N}, \mathbb{C})$, proved infinite-dimensional in `infinite_dim_lp2`).

---

## Module Map

| Module | Contents |
| :--- | :--- |
| [`Papers/arxiv_2305_00898/`](Papers/arxiv_2305_00898/) | Top-level export of all four submodules. |
| [`Papers/arxiv_2305_00898/Defs.lean`](Papers/arxiv_2305_00898/Defs.lean) | Section 2 definitions (`BanachOp`, `TensorBanachOp`, commuting tuples, products, sums, left/right multiplication operators, `multiLeftMul`, `multiRightMul`, `elemOp`, `isoDelta`, `symDelta`, `IsMIsometric`, `IsStrictMIsometric`, `IsMSymmetric`, `IsStrictMSymmetric`, `IsTupleLeftInvertible`, `IsTupleInvertible`), multinomial and introductory properties, and minimal strict-order extraction (`IsMIsometric.exists_isStrictMIsometric`, `IsMSymmetric.exists_isStrictMSymmetric`). |
| [`Papers/arxiv_2305_00898/ProductStrictness.lean`](Papers/arxiv_2305_00898/ProductStrictness.lean) | Section 3: Lemma 3.1, Remark 3.2, Theorems 3.3 and 3.4 (forward `(ii) ∧ (iii) → (i)` directions, sharp strictness repairs, and infinite-dimensional counterexamples). |
| [`Papers/arxiv_2305_00898/ProductExamples.lean`](Papers/arxiv_2305_00898/ProductExamples.lean) | Section 3: Theorem 3.5, Remark 3.6 (commuting-product reading, strictness preservation of tensor products, and tensor-product counterexample), Theorem 3.7 (sharp repair of Equations (4)–(5), left-invertible criterion, infinite-dimensional counterexample to literal Equations (4)–(5), parts (ii) and (iii) with concrete non-vacuity witnesses on $\ell^2(\mathbb{N}, \mathbb{C}) \times \ell^2(\mathbb{N}, \mathbb{C})$). |
| [`Papers/arxiv_2305_00898/InverseProblem.lean`](Papers/arxiv_2305_00898/InverseProblem.lean) | Section 4: self-contained Paul–Gu splitting (`tensorEnd_splitting`, `tensorEnd_splitting_strict`), Proposition 4.1, Theorem 4.2, Proposition 4.3, Proposition 4.4, Theorem 4.5, and Remark 4.6 (power expansion, invertibility theorems, and counterexample/disproof of the concluding asymptotic claim). |

---

## Result Correspondence

| Paper Item | Source Location | Lean Declaration(s) | Status |
| :--- | :--- | :--- | :--- |
| Section 2 definitions & properties | `main.tex:109–196` | `BanachOp`, `TensorBanachOp`, `multiLeftMul`, `multiRightMul`, `elemOp`, `isoDelta`, `symDelta`, `IsMIsometric`, `IsStrictMIsometric`, `IsMSymmetric`, `IsStrictMSymmetric`, `elemOp_pow_eq_multinomial`, `isoDelta_eq_multinomial`, `isoDelta_eq_zero_of_le`, `symDelta_eq_zero_of_le`, `elemOp_pow_isoDelta_eq`, `tupleLeftMul_pow_symDelta_eq_tupleRightMul_pow`, `IsMIsometric.exists_isStrictMIsometric`, `IsMSymmetric.exists_isStrictMSymmetric` | Proved |
| Lemma 3.1(i)–(ii) | `main.tex:207–263` | `lemma_3_1_i_add`, `lemma_3_1_i_sub`, `lemma_3_1_ii_left`, `lemma_3_1_ii_right` | Proved |
| Remark 3.2 | `main.tex:264–265` | `remark_3_2` | Proved |
| Theorem 3.3 | `main.tex:272–336` | `theorem_3_3_i_of_ii_iii`, `theorem_3_3_iii_of_i_strict_ii`, `theorem_3_3_ii_of_i_strict_iii`, `theorem_3_3_counterexample_non_strict` | Proved + repaired (see [Formalization Notes](#formalization-notes)) |
| Theorem 3.4 | `main.tex:339–363` | `theorem_3_4_i_of_ii_iii`, `theorem_3_4_iii_of_i_strict_ii`, `theorem_3_4_ii_of_i_strict_iii`, `theorem_3_4_counterexample_non_strict` | Proved + repaired (see [Formalization Notes](#formalization-notes)) |
| Theorem 3.5(i)–(iii) | `main.tex:367–448` | `theorem_3_5_i`, `theorem_3_5_ii`, `theorem_3_5_iii`, `theorem_3_5_iii_concrete` | Proved |
| Remark 3.6 | `main.tex:449–451` | `isStrictMIsometric_tupleTensor`, `remark_3_6_product`, `remark_3_6_tensor_counterexample`, `remark_3_6_tensor_counterexample_concrete` | Product proved; literal tensor statement refuted (see [Formalization Notes](#formalization-notes)) |
| Theorem 3.7(i)–(iii) | `main.tex:453–503` | `theorem_3_7_i`, `theorem_3_7_i_leftInvertible`, `theorem_3_7_eq_4_5_counterexample`, `theorem_3_7_ii`, `theorem_3_7_iii`, `theorem_3_7_iii_concrete` | Proved + repaired (see [Formalization Notes](#formalization-notes)) |
| Proposition 4.1 | `main.tex:518–527` | `proposition_4_1`, `tensorEnd_splitting`, `tensorEnd_splitting_strict` | Proved from scratch |
| Theorem 4.2 | `main.tex:529–571` | `theorem_4_2`, `theorem_4_2_nonstrict` | Proved |
| Proposition 4.3 | `main.tex:601–602` | `proposition_4_3` | Proved |
| Proposition 4.4 | `main.tex:610–627` | `proposition_4_4`, `proposition_4_4_sum` | Proved |
| Theorem 4.5 | `main.tex:631–657` | `theorem_4_5`, `theorem_4_5_nonstrict` | Proved |
| Remark 4.6 | `main.tex:658–699` | `remark_4_6_power_expansion`, `remark_4_6_left_right_invertible`, `remark_4_6_isUnit_of_leftInv_rightInv`, `remark_4_6_tensor_isUnit`, `remark_4_6_counterexample`, `remark_4_6_disproof` | Valid steps proved; concluding claim refuted (see [Formalization Notes](#formalization-notes)) |

## Formalization Notes

Reference source: B. P. Duggal, *"On strict isometric and strict symmetric commuting $d$-tuples of Banach space operators"*, `arXiv:2305.00898` (`main.tex`).

Every entry below documents a compiled claim in `main.tex` that is false under all standing and local hypotheses, accompanied by a public zero-`sorry` counterexample theorem in `namespace Papers.arxiv_2305_00898` proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on an infinite-dimensional complex Banach space ($\ell^2(\mathbb{N}, \mathbb{C})$ or $\ell^2(\mathbb{N}, \mathbb{C}) \times \ell^2(\mathbb{N}, \mathbb{C})$), honoring Section 1 (`main.tex:72`).

---

### 1. Theorem 3.3 (, `main.tex:272–285`, proof `main.tex:303–335`)

- **Discrepancy**: Theorem 3.3 asserts that for commuting $d$-tuples $\mathbb{A}_i, \mathbb{B}_i \in B(\mathcal{X})^d$, any two of (i) $(\mathbb{A}_1 \otimes \mathbb{A}_2, \mathbb{B}_1 \otimes \mathbb{B}_2)$ is $(m_1 + m_2 - 1)$-isometric, (ii) $(\mathbb{A}_1, \mathbb{B}_1)$ is $m_1$-isometric, and (iii) $(\mathbb{A}_2, \mathbb{B}_2)$ is $m_2$-isometric imply the third. While (ii) and (iii) imply (i), the literal implications (i) ∧ (ii) ⇒ (iii) and (i) ∧ (iii) ⇒ (ii) fail when the assumed factor is not *strictly* $m_i$-isometric. In the proof (`main.tex:303, 330`), letting $t \le m_1$ be the minimal order of $(\mathbb{S}_1, \mathbb{T}_1)$, the boundary index $j = t - 1$ gives $m - j = m_1 + m_2 - t$, which is $\ge m_2$ rather than $\le m_2$; concluding $\Delta^{m_2}_{\mathbb{A}_2, \mathbb{B}_2}(I) = 0$ requires $t = m_1$ (i.e. strict $m_1$-isometry).
- **Counterexample**: [`Papers.arxiv_2305_00898.theorem_3_3_counterexample_non_strict`](Papers/arxiv_2305_00898/ProductStrictness.lean) constructs $1$-tuples on $\ell^2(\mathbb{N}, \mathbb{C})$ with $m_1 = 2$, $m_2 = 1$: $A_1 = B_1 = I$ (which is $1$-isometric, hence $2$-isometric but not strict $2$-isometric) and $A_2 = I + N$, $B_2 = I$ where $N \ne 0$, $N^2 = 0$. Then $(A_1 \otimes A_2, B_1 \otimes B_2)$ is $2$-isometric ($2 = 2 + 1 - 1$), yet $(A_2, B_2)$ is not $1$-isometric.
- **Sharp repair**: Assuming strict $m_1$-isometry in (ii) yields (iii) ([`Papers.arxiv_2305_00898.theorem_3_3_iii_of_i_strict_ii`](Papers/arxiv_2305_00898/ProductStrictness.lean)), and assuming strict $m_2$-isometry in (iii) yields (ii) ([`Papers.arxiv_2305_00898.theorem_3_3_ii_of_i_strict_iii`](Papers/arxiv_2305_00898/ProductStrictness.lean)).

---

### 2. Theorem 3.4 (, `main.tex:339–348`, proof `main.tex:353–363`)

- **Discrepancy**: Exactly as in Theorem 3.3, Theorem 3.4 states that for commuting $d$-tuples with left-invertible $\mathbb{A}_1, \mathbb{A}_2$, any two of (i) $(\mathbb{A}_1 \otimes \mathbb{A}_2, \mathbb{B}_1 \otimes \mathbb{B}_2)$ is $(m_1 + m_2 - 1)$-symmetric, (ii) $(\mathbb{A}_1, \mathbb{B}_1)$ is $m_1$-symmetric, and (iii) $(\mathbb{A}_2, \mathbb{B}_2)$ is $m_2$-symmetric imply the third. In the proof (`main.tex:362`), if $(\mathbb{A}_1, \mathbb{B}_1)$ is strict $t$-symmetric with $t < m_1$, the indices $j \ge m - t + 1 = m_1 + m_2 - t$ exceed $m_2$ rather than reaching $m_2$, so non-strict (ii) does not force (iii).
- **Counterexample**: [`Papers.arxiv_2305_00898.theorem_3_4_counterexample_non_strict`](Papers/arxiv_2305_00898/ProductStrictness.lean) takes $A_1 = B_1 = A_2 = I$ (all invertible) and $B_2 = I + N$ ($N \ne 0$, $N^2 = 0$) on $\ell^2(\mathbb{N}, \mathbb{C})$ with $m_1 = 2$, $m_2 = 1$: $(A_1, B_1)$ is $2$-symmetric and $(A_1 \otimes A_2, B_1 \otimes B_2)$ is $2$-symmetric, but $(A_2, B_2)$ is not $1$-symmetric.
- **Sharp repair**: Assuming strict $m_1$-symmetry in (ii) yields (iii) ([`Papers.arxiv_2305_00898.theorem_3_4_iii_of_i_strict_ii`](Papers/arxiv_2305_00898/ProductStrictness.lean)), and assuming strict $m_2$-symmetry in (iii) yields (ii) ([`Papers.arxiv_2305_00898.theorem_3_4_ii_of_i_strict_iii`](Papers/arxiv_2305_00898/ProductStrictness.lean)).

---

### 3. Remark 3.6 (, `main.tex:449–451`), Abstract (`main.tex:60`), and Prose before Theorem 3.5 (`main.tex:365–366`)

- **Discrepancy**: The concluding sentence of the Abstract (`main.tex:60`), the introductory remark before Theorem 3.5 (`main.tex:365–366`), and Remark 3.6 (`main.tex:449–451`) state that strict $m_i$-isometry of $(\mathbb{S}_i, \mathbb{T}_i)$ for $i = 1, 2$ does not imply strict $(m_1 + m_2 - 1)$-isometry of the *tensor product* $(\mathbb{S}_1 \otimes \mathbb{S}_2, \mathbb{T}_1 \otimes \mathbb{T}_2)$, claiming in Remark 3.6 that with $\mathbb{S}_i = \mathbb{A}_i \otimes I_2$ and $\mathbb{T}_i = \mathbb{B}_i \otimes I_2$ (from Theorem 3.5(iii)), $(\mathbb{S}_1 \otimes \mathbb{S}_2, \mathbb{T}_1 \otimes \mathbb{T}_2)$ is strict $m$-isometric.
  - In fact, for the *tensor product*, strict $m_i$-isometry of $(\mathbb{S}_i, \mathbb{T}_i)$ ($i = 1, 2$) **always** implies strict $(m_1 + m_2 - 1)$-isometry of $(\mathbb{S}_1 \otimes \mathbb{S}_2, \mathbb{T}_1 \otimes \mathbb{T}_2)$ (proved in [`Papers.arxiv_2305_00898.isStrictMIsometric_tupleTensor`](Papers/arxiv_2305_00898/ProductExamples.lean)).
  - In Remark 3.6, the pair that is strict $m$-isometric is the *commuting product* $(\mathbb{S}_1 \mathbb{S}_2, \mathbb{T}_1 \mathbb{T}_2)$ ([`Papers.arxiv_2305_00898.remark_3_6_product`](Papers/arxiv_2305_00898/ProductExamples.lean)), whereas the tensor product $(\mathbb{S}_1 \otimes \mathbb{S}_2, \mathbb{T}_1 \otimes \mathbb{T}_2)$ is strict $(2m - 1)$-isometric and hence *not* $m$-isometric for every $m \ge 2$.
- **Counterexample**: [`Papers.arxiv_2305_00898.remark_3_6_tensor_counterexample`](Papers/arxiv_2305_00898/ProductExamples.lean) (and its concrete $\ell^2(\mathbb{N}, \mathbb{C})$ instantiation [`Papers.arxiv_2305_00898.remark_3_6_tensor_counterexample_concrete`](Papers/arxiv_2305_00898/ProductExamples.lean)) proves that for every $m \ge 2$ and $d \ge 1$, the Remark 3.6 tensor product $(\mathbb{S}_1 \otimes \mathbb{S}_2, \mathbb{T}_1 \otimes \mathbb{T}_2)$ is strict $(2m - 1)$-isometric and not $m$-isometric.

---

### 4. Theorem 3.7(i) Equations (4)–(5) (, `main.tex:457–460`, proof `main.tex:470–485`) and Theorem 3.7(iii) Scaling (`main.tex:489–498`)

- **Discrepancy in Equations (4)–(5)**: In the displayed characterization of strict $(m_1 + m_2 - 1)$-symmetry of $(\mathbb{A}_1 \mathbb{A}_2, \mathbb{B}_1 \mathbb{B}_2)$ (`main.tex:458–460`), the right-multiplication operator $\mathbb{R}_{\mathbb{A}_2}^{m_1 - 1}$ is written instead of $\mathbb{R}_{\mathbb{B}_2}^{m_1 - 1}$ (and similarly $\mathbb{R}_{\mathbb{A}_2}^j$ in `main.tex:470–484`), and the exponent $m_2 - 1$ on $\mathbb{L}_{\mathbb{A}_1}$ is omitted in Equation (5) (`main.tex:459`). Because $\mathbb{L}_{\mathbb{A}_1 \mathbb{A}_2} - \mathbb{R}_{\mathbb{B}_1 \mathbb{B}_2} = \mathbb{L}_{\mathbb{A}_1} \delta_{\mathbb{A}_2, \mathbb{B}_2} + \mathbb{R}_{\mathbb{B}_2} \delta_{\mathbb{A}_1, \mathbb{B}_1}$, the literal expressions in Equations (4) and (5) need not even be equal when $\mathbb{A}_2 \ne \mathbb{B}_2$.
- **Counterexample**: [`Papers.arxiv_2305_00898.theorem_3_7_eq_4_5_counterexample`](Papers/arxiv_2305_00898/ProductExamples.lean) exhibits $1$-tuples on $\ell^2(\mathbb{N}, \mathbb{C}) \times \ell^2(\mathbb{N}, \mathbb{C})$ with $m_1 = m_2 = 2$, invertible $\mathbb{A}_1, \mathbb{A}_2$, $[\mathbb{A}_1, \mathbb{A}_2] = [\mathbb{B}_1, \mathbb{B}_2] = 0$, and strict $2$-symmetric factors where the left-hand side of Equation (4) and the right-hand side of Equation (5) are distinct.
- **Sharp repair**: Replacing $\mathbb{R}_{\mathbb{A}_2}^{m_1 - 1}$ with $\mathbb{R}_{\mathbb{B}_2}^{m_1 - 1}$ and restoring the exponent $\mathbb{L}_{\mathbb{A}_1}^{m_2 - 1}$ yields the exact identity and equivalence in [`Papers.arxiv_2305_00898.theorem_3_7_i`](Papers/arxiv_2305_00898/ProductExamples.lean) (and under left invertibility of $\mathbb{A}_1, \mathbb{A}_2$, the simplified condition $\delta^{m_1 - 1}_{\mathbb{A}_1, \mathbb{B}_1}(\delta^{m_2 - 1}_{\mathbb{A}_2, \mathbb{B}_2}(I)) \ne 0$ in [`Papers.arxiv_2305_00898.theorem_3_7_i_leftInvertible`](Papers/arxiv_2305_00898/ProductExamples.lean)).
- **Scaling note in Theorem 3.7(iii) (`main.tex:489, 498`)**: Reusing the $\frac{1}{\sqrt{d}}$ factor from Theorem 3.5(iii) yields $\sum_{i=1}^d A_{1i} = \sqrt{d}(A \oplus I)$ rather than $A \oplus I$, whereas `main.tex:498` already uses the intended $\frac{1}{d^2}$ factor for the product. Using $\frac{1}{d}$ for $\mathbb{A}_i, \mathbb{B}_i$ (so $\sum_{i=1}^d A_{1i} = A \oplus I$ and $\sum_{i,k} A_{1i} A_{2k} = A \oplus A$) makes the proof go through verbatim ([`Papers.arxiv_2305_00898.theorem_3_7_iii`](Papers/arxiv_2305_00898/ProductExamples.lean)).

---

### 5. Remark 4.6 Concluding Asymptotic Claim (, `main.tex:689–698`)

- **Discrepancy**: The first part of Remark 4.6 (`main.tex:658–687`) validly proves that if $S_1, S_2$ are left invertible, $T_1, T_2$ are right invertible, and $(S_1 \otimes S_2, T_1 \otimes T_2)$ is $m$-symmetric, then $S_1, S_2, T_1, T_2$ are all invertible (formalized in [`Papers.arxiv_2305_00898.remark_4_6_power_expansion`](Papers/arxiv_2305_00898/InverseProblem.lean), [`Papers.arxiv_2305_00898.remark_4_6_left_right_invertible`](Papers/arxiv_2305_00898/InverseProblem.lean), [`Papers.arxiv_2305_00898.remark_4_6_isUnit_of_leftInv_rightInv`](Papers/arxiv_2305_00898/InverseProblem.lean), and [`Papers.arxiv_2305_00898.remark_4_6_tensor_isUnit`](Papers/arxiv_2305_00898/InverseProblem.lean)). However, the concluding lines (`main.tex:689–698`) claim that dividing the power expansion by $\binom{n}{m-1}$ and letting $n \to \infty$ forces $\nabla^{m-1}_{A,B}(\mathbb{I}) = 0$ and inductively $S_1 \otimes S_2 = T_1 \otimes T_2$ (hence $S_1 = c T_1$ and $S_2 = c^{-1} T_2$). This fails because $(L_A R_B)^{-n}$ is not bounded independently of $n$ when $\nabla_{A,B} \ne 0$ (indeed $(L_A R_B)^{-n} = (I + \nabla_{A,B})^{-n}$ grows polynomially of degree $m - 1$ in $n$).
- **Counterexample**: [`Papers.arxiv_2305_00898.remark_4_6_counterexample`](Papers/arxiv_2305_00898/InverseProblem.lean) (and the negated universal statement [`Papers.arxiv_2305_00898.remark_4_6_disproof`](Papers/arxiv_2305_00898/InverseProblem.lean)) exhibits invertible operators $S_1 = S_2 = T_1 = I$ and $T_2 = I + N$ ($N \ne 0$, $N^2 = 0$) on $\ell^2(\mathbb{N}, \mathbb{C})$ such that $(S_1 \otimes S_2, T_1 \otimes T_2)$ is strict $2$-symmetric, yet $S_1 \otimes S_2 \ne T_1 \otimes T_2$ and no scalar $c \in \mathbb{C}$ satisfies $S_1 = c T_1$ and $S_2 = c^{-1} T_2$.
