# Extended Special Linear Group $ESL_2(\mathbb{F})$ and Matrix Roots (`arXiv:2307.13873v7`)

> This formalization is of v7 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Ruslan Skuratovskii**, *"Extended Special Linear group $ESL_2(\mathbb{F})$ and square roots in matrix groups $SL_2(\mathbb{F})$, $SL_2(\mathbb{Z})$, $ESL_2(\mathbb{F})$, $GL_2(\mathbb{F}_p)$"* (`arXiv:2307.13873v7`, `math.GR`).

## Source & Attribution

- **Title**: *Extended Special Linear group $ESL_2(\mathbb{F})$ and square roots in matrix groups $SL_2(\mathbb{F})$, $SL_2(\mathbb{Z})$, $ESL_2(\mathbb{F})$, $GL_2(\mathbb{F}_p)$*
- **Author(s)**: Ruslan Skuratovskii
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2307.13873 (`arXiv:2307.13873v7`); arXiv math.GR (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

The formalization covers the mathematical definitions, subgroup and semidirect-product structures, square-root criteria, explicit formulas, Jordan-block and semisimple classifications, cube-root and general $n$-th root theorems, and all ten worked examples in `main.tex` (`arXiv:2307.13873v7`; noting that the source body title is *"Extended Special Linear group $ESL_2(\mathbb{F})$ and matrix equations in $SL_2(\mathbb{F})$, $SL_2(\mathbb{Z})$, $GL_2(\mathbb{F}_p)$, and $M_2(\mathbb{F}_p)$"*). Six statement discrepancies in the compiled preprint are documented collegially below under `## Formalization Notes`, each paired with a machine-checked counterexample to the literal wording and a machine-checked proof of the repaired statement. Motivating topological prose in Section 2.1 referencing leaf-preserving diffeomorphisms of Morse–Bott foliations is captured through the algebraic matrix groups $\mathcal{G} < ESL_2(\mathbb{Z})$, $O_2(R) \simeq SO_2(R) \rtimes C_2$, and $ESp_2(R) \simeq Sp_2(R) \rtimes C_2$ defined in the text, while the prose-only Section 4 (*Conclusion*) restates earlier results without introducing additional claims.

## Formalization Notes

Every note below records a statement discrepancy in compiled LaTeX (`main.tex`, `arXiv:2307.13873v7`), paired with a public counterexample theorem proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and the corresponding sharp repaired theorem in `namespace Papers.arxiv_2307_13873`:

1. **Fourth-Root Formula Denominator Factor (`main.tex:1352-1358`, Corollary 16)**:
   - *Compiled statement*: $\sqrt[4]{A} = \frac{A \pm E \pm \sqrt{\mathrm{tr}\,A \pm 2}}{\pm \sqrt{\pm \sqrt{\mathrm{tr}\,A \pm 2} \pm 2}}$.
   - *Note*: In the proof (`main.tex:1357`), substituting $\sqrt{A} = \frac{A + E}{\pm c}$ (where $c^2 = \mathrm{tr}\,A + 2$, $c \neq 0$) into $\sqrt[4]{A} = \frac{\sqrt{A} + E}{\pm \sqrt{\mathrm{tr}\sqrt{A} + 2}}$ clears the numerator to $A + (1 \pm c) E$, which also multiplies the denominator by $c$: $\sqrt[4]{A} = \frac{A + (1 + c) E}{\pm c \sqrt{c \pm 2}}$. Without the factor $c$ in the denominator, the fourth power scales $A$ by $c^4$.
   - *Counterexamples & repairs*: `errata_fourth_root_formula_counterexample` (over $\mathbb{Q}$, $A = \mathrm{diag}(16, 1/16) \in SL_2(\mathbb{Q})$, $c = 17/4$, $r = 5/2$) and `errata_fourth_root_formula_zmod11_counterexample` (over $\mathbb{F}_{11}$, $A = \mathrm{diag}(5, 9) \in SL_2(\mathbb{F}_{11})$, $c = 7$, $r = 8$); repaired by `fourth_root_formula_SL2` and `fourth_root_formula_ESL2`.

2. **Non-Diagonalizable vs. Non-Semisimple Matrices over $\mathbb{F}_2$ (`main.tex:1365-1386`, Proposition 2)**:
   - *Compiled statement*: *"If matrix $A$ do not admits diagonal form over $\mathbb{F}_2$ then $A$ is not square in $GL_2(\mathbb{F}_2)$ over $\mathbb{F}_2$."*
   - *Note*: The proof (`main.tex:1368-1385`) assumes $\chi_A \neq \mu_A$ (a $2 \times 2$ Jordan block, i.e., non-semisimple / non-diagonalizable over $\overline{\mathbb{F}_2}$). However, a matrix in $GL_2(\mathbb{F}_2)$ with irreducible characteristic polynomial $X^2 + X + 1$ is not diagonalizable over $\mathbb{F}_2$, yet is semisimple of order $3$ and therefore a square ($A = (A^2)^2$).
   - *Counterexample & repairs*: `errata_non_diag_F2_square_counterexample` ($A = \begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix} = \begin{pmatrix} 1 & 1 \\ 1 & 0 \end{pmatrix}^2 \in GL_2(\mathbb{F}_2)$); repaired by `not_exists_sq_of_not_isSemisimple_charTwo`, `not_exists_sq_of_isConj_upperJordanBlock_two_charTwo`, and `exists_sq_in_GL2_F2_iff_isSemisimple`.

3. **Jordan-Block Square Roots in $SL_2(\mathbb{F}_p)$ vs. $ESL_2(\mathbb{F}_p)$ (`main.tex:1415-1430`, Theorem 19, label `CriterionPSLJordan`)**:
   - *Compiled statement*: *"Under conditions $(\frac{\lambda}{p}) = 1$ in $\mathbb{F}_p$ and matrix $A$ is similar to a Jordan block of the form $J_A = \begin{pmatrix} \lambda & 1 \\ 0 & \lambda \end{pmatrix}$ a square root $B$ of $A$ exists in $SL_2(\mathbb{F}_p)$."*
   - *Note*: For odd prime $p$, any upper-triangular square root $B = \begin{pmatrix} \beta & (2\beta)^{-1} \\ 0 & \beta \end{pmatrix}$ of $J_A$ has $\beta^2 = \lambda$ and $\det B = \beta^2 = \lambda$. When $A \in SL_2(\mathbb{F}_p)$, $\lambda^2 = \det A = 1$ gives $\lambda \in \{1, -1\}$: if $\lambda = -1$ and $p \equiv 1 \pmod 4$, then $(\frac{-1}{p}) = 1$ holds, and square roots exist in $ESL_2(\mathbb{F}_p) \setminus SL_2(\mathbb{F}_p)$ ($\det B = -1$) rather than in $SL_2(\mathbb{F}_p)$.
   - *Counterexample, non-vacuity witness & repairs*: `errata_jordan_SL2_counterexample` ($p = 5$, $\lambda = -1$), `joint_witness_CriterionPSLJordan_zmod5` ($\lambda = 1$); repaired by `exists_sq_in_GL2_of_isConj_upperJordanBlock_two_iff`, `exists_sq_in_GL2_zmod_of_isConj_upperJordanBlock_two_iff`, `exists_sq_in_ESL2_zmod_of_isConj_upperJordanBlock_two_iff`, and `exists_sq_in_SL2_zmod_of_isConj_upperJordanBlock_two_iff`.

4. **Distinct-Eigenvalue Hypothesis in Theorem 29 (label `diagonal form`, `main.tex:1897-1905`)**:
   - *Compiled statement*: *"If a matrix $A \in SL_2(\mathbb{F}_p)$ ($A \in GL(\mathbb{F}_p)$) possesses diagonal Jordan form over $\mathbb{F}_p$, then $\sqrt{A} \in SL_2(\mathbb{F}_p)$ ($GL(\mathbb{F}_p)$) if and only if $(\frac{\lambda_1}{p}) = 1$ and $(\frac{\lambda_2}{p}) = 1$ over $\mathbb{F}_p$."*
   - *Note*: The proof (`main.tex:1903`) uses $\lambda_1 \neq \lambda_2$. When $\lambda_1 = \lambda_2 = \lambda$ with $(\frac{\lambda}{p}) = -1$ (the scalar case analyzed at `main.tex:1650-1732` and Example 26 at `main.tex:1827-1838`), off-diagonal square roots exist in $GL_2(\mathbb{F}_p)$ (and in $SL_2(\mathbb{F}_p)$ when $\lambda = -1$).
   - *Counterexample & repairs*: `errata_diagonal_form_scalar_counterexample` ($A = \mathrm{diag}(-1, -1) \in SL_2(\mathbb{F}_3)$); repaired by `exists_sq_in_GL2_of_isConj_diagonal_ne_iff` and `exists_sq_in_SL2_of_isConj_diagonal_ne_iff`.

5. **Singular Case $(\mathrm{tr}\,B)^2 = \det B$ in Cube-Root Span and Formula (`main.tex:1910-1922`, Hypothesis and Proposition)**:
   - *Compiled statements*: `main.tex:1910` asserts $\sqrt[3]{A} \in \mathrm{Span}\{A, E\}$ over any perfect field $k$, and `main.tex:1918-1922` asserts $B = \frac{A + \mathrm{tr}(\sqrt[3]{A})\sqrt[3]{\det(A)}}{(\mathrm{tr}\sqrt[3]{A})^2 - \sqrt[3]{\det(A)}}$ for all $A, B \in GL_2(\mathbb{F}_p)$ with $B^3 = A$.
   - *Note*: As noted in the proof's singular-case analysis (`main.tex:1971-1976`) and the three-case Proposition 3 (`main.tex:1986-2000`), when $(\mathrm{tr}\,B)^2 - \det B = 0$ we have $A = -(\mathrm{tr}\,B)^3 E$ scalar, the denominator vanishes, and non-scalar cube roots $B$ do not lie in $\mathrm{Span}_k\{A, E\} = k \cdot E$.
   - *Counterexamples, witness & repairs*: `exists_cube_root_one_not_mem_span`, `errata_cube_root_span_and_formula_counterexample`, `joint_witness_nthRoots_zmod5`; repaired by `cube_root_formula_of_ne_zero`, `cube_root_mem_span_of_ne_zero`, and `cube_root_mem_span_of_not_isScalarMatrix`.

6. **Depressed-Cubic Discriminant Expression (`main.tex:1966-1968`, inline claim in proof)**:
   - *Compiled statement*: For $X^3 - 3\sqrt[3]{\det A}\,X - \mathrm{tr}\,A = 0$ with $p = 3\sqrt[3]{\det A}$ and $q = \mathrm{tr}\,A$, the discriminant quantity is written as $D = \frac{p^3}{3} + \frac{q^2}{2} = -\frac{27\det A}{3} + \frac{(\mathrm{tr}\,A)^2}{2}$.
   - *Note*: In Cardano's formula for $X^3 + p_0 X + q_0 = 0$ with $p_0 = -3\sqrt[3]{\det A}$ and $q_0 = -\mathrm{tr}\,A$, the constants appear inside the powers: $\left(\frac{p_0}{3}\right)^3 + \left(\frac{q_0}{2}\right)^2 = -\det A + \frac{(\mathrm{tr}\,A)^2}{4}$.
   - *Counterexample*: `errata_cubic_discriminant_counterexample` ($A = \mathrm{upperJordanBlock}_2(1) \in SL_2(\mathbb{Q})$, where $X^3 - 3X - 2 = (X - 2)(X + 1)^2$ has a repeated root with $(\mathrm{tr}\,A / 2)^2 - \det A = 0$, whereas $-\frac{27\det A}{3} + \frac{(\mathrm{tr}\,A)^2}{2} = -7 < 0$).

7. **Additional proof and example clarifications**:
   - *Remark 1 proof (`main.tex:310-314`)*: While the statement of Remark 1 holds (`reflectionSubgroup_isTrivialIntersection`, `not_normal_reflectionSubgroup`, `normalCore_reflectionSubgroup_eq_bot`), the permutation matrix $\mathcal{P} = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$ conjugates $\mathrm{diag}(-1, 1)$ to $\mathrm{diag}(1, -1)$ and therefore does not normalize $\mathbb{C}_2 = \langle \mathrm{diag}(-1, 1) \rangle$ when $2 \neq 0$ (`swapMat_notMem_normalizer_reflectionSubgroup`, `normalizer_reflectionSubgroup_eq_eslDiagonalSubgroup`).
   - *Torus subgroup relation typo (`main.tex:446`)*: In $isi = s^{-1},\ tst = s^{-1},\ t^2 = s^2 = e$, the second involution relation is $i^2 = e$ (`torusMeridianRefl_sq`), whereas the shift $s = \begin{pmatrix} 1 & 0 \\ 1 & 1 \end{pmatrix}$ has infinite order (`torusShift_sq_ne_one`, `orderOf_torusShift`).
   - *Examples 5, 20, and 27–28 (`main.tex:1089, 1109, 1601-1615, 1865, 1887`)*: In Example 5, $F = \begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix}$ has $\det F = -1$ (`F ∈ ESL_2`, `example1_fibonacci`) and $R^2 = -E$ over $\mathbb{F}_3$ satisfies $\mathrm{tr}(R^2) + 2 = 0$ (`example1_rotation_zmod3`); in Example 20, $B = \begin{pmatrix} \mu & (2\mu)^{-1} \\ 0 & \mu \end{pmatrix}$ satisfies $B^2 = J_2(1)$ and is conjugate to $J_2(\mu)$ via $\mathrm{diag}(2\mu, 1)$ (`example6_jordan_block_one`); in Examples 27–28, $\mathrm{diag}(1, -1)$ has determinant $-1$ (`ESL_2(\mathbb{F}_3) \setminus SL_2(\mathbb{F}_3)`, `example9_10_diag_one_neg_one_zmod3`).
   - *Theorem 31 notation (`main.tex:2078`)*: The symbol $a = \mathrm{tr}\,\sqrt[3]{A}$ in the statement is a carry-over from the preceding cube-root Proposition 3; as shown in the proof (`main.tex:2143-2150`), $a = \mathrm{tr}\,B$ where $B^n = A$ (`nthRoots_subset_of_not_isScalarMatrix`, `nthRoots_subset_zmod`).

## Module Map

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2307_13873/` | Top-level umbrella re-exporting all six formalization modules |
| `Papers/arxiv_2307_13873/Defs.lean` | Definition of `ESL_n(R)`, normal subgroup `SL_n(R)`, `ESL_n(ℤ) = GL_n(ℤ)`, `ESL_2(R) ≃* SL_2(R) ⋊ C_2`, `[ESL_2(R) : SL_2(R)] = 2`, `IsSimpleMatrix`, `IsScalarMatrix`, `Matrix.upperJordanBlock 2` specialization lemmas, and eigenvalue squaring (Lemma 3, label `eigenval`) |
| `Papers/arxiv_2307_13873/ExtendedSLStructure.lean` | TI-subgroup, centralizer/normalizer, and trivial normal core of `C_2 < ESL_2(R)`; `O_2(R) < ESL_2(R)` and `O_2(R) ≃* SO_2(R) ⋊ C_2`; automorphisms, generators, and relations of `ESL_2(ℤ)`; torus foliation subgroup `𝒢 ≃* ℤ ⋊ (C_2 × C_2)`; and `ESp_2(R) ≃* Sp_2(R) ⋊ C_2` |
| `Papers/arxiv_2307_13873/SquareRootCriterion.lean` | Trace criteria in `SL_2`, `ESL_2`, and `GL_2` (Theorem 4, label `CriterionPSL`; Corollary 10, label `CriterionSL(2,p)`); coset distribution across `SL_2` and `ESL_2 \ SL_2`; specializations to `ℚ`, `ℝ`, `𝔽_2`, and `𝔽_{2^n}`; explicit square-root and fourth-root formulas (Proposition 1, label `formula`; Corollary 15, label `formulaGL`; Corollary 16); and the `GL_2(𝔽_2)` semisimplicity criterion (Proposition 2) |
| `Papers/arxiv_2307_13873/JordanAndSemisimple.lean` | Repeated-eigenvalue rationality (Lemma 18, label `Trace`); Jordan-block square-root criteria (Theorem 19, label `CriterionPSLJordan`); diagonalizable mixed-sign and two-non-square criteria (Remark 22; Theorem 23); algebra isomorphism `𝔽_p[A] ≃ₐ[𝔽_p] 𝔽_{p^2}` (Lemma 24, label `IsomwithField`); `𝔽_{p^2}` eigenvalue criterion (Theorem 25, label `inFp^2`); and distinct-eigenvalue diagonal criterion (Theorem 29, label `diagonal form`) |
| `Papers/arxiv_2307_13873/HigherRoots.lean` | Cayley–Hamilton cube identity, singular cases, repaired cube-root span/formula statements, three-case cube-root classification (Proposition 3), symmetric polynomials `h_n, p_n, Q_n, P_n` (bridged to `MvPolynomial.hsymm`, `MvPolynomial.psum`, `LinearRecurrence.lucasU`, and `LinearRecurrence.lucasV`), recurrence sequences `s_n, t_n` (Lemma 30), and general `n`-th root inclusion theorem (Theorem 31) |
| `Papers/arxiv_2307_13873/ExamplesAndErrata.lean` | All ten worked examples from `main.tex` (Examples 5–8, 14, 20–21, 26–28), counterexamples for every discrepancy in `## Formalization Notes`, and intended-domain joint non-vacuity witnesses |

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| Definition 1 (eq. (1), label `ESL`, L256–293) | `extendedSpecialLinearGroup`, `slSubgroup`, `slSubgroup_normal`, `extendedSL2EquivSemidirectProduct`, `slSubgroup_index_eq_two` |
| Contragredient & diagonal automorphisms (L296–299) | `contragredientAut`, `diagonalConjAut`, `diagonalConjAut_eq_reflectionConjAut` |
| Remark 1 (L303–318) | `reflectionSubgroup_isTrivialIntersection`, `normalizer_reflectionSubgroup_eq_centralizer`, `normalizer_reflectionSubgroup_eq_eslDiagonalSubgroup`, `not_normal_reflectionSubgroup`, `normalCore_reflectionSubgroup_eq_bot`, `swapMat_notMem_normalizer_reflectionSubgroup` |
| Remark 2 & orthogonal decomposition (L331–333, L487–493) | `orthogonalGroupToESL`, `orthogonalSubgroupESL_ne_top`, `not_normal_orthogonalSubgroupESL`, `orthogonalGroup2EquivSemidirectProduct` |
| Generators & relations of $ESL_2(\mathbb{Z})$ (L335–363) | `closure_esl2Z_generators_eq_top`, `esl2Z_i_conj_s`, `esl2Z_i_conj_t`, `esl2Z_t_pow_four`, `esl2Z_i_sq`, `esl2Z_t_sq_eq_neg_one`, `esl2Z_t_sq_comm_s`, `orderOf_esl2Z_s` |
| Torus foliation subgroup $\mathcal{G}$ (L233–253, L377–446) | `torusFoliationSubgroup`, `mem_torusFoliationSubgroup_iff_exists`, `mem_torusFoliationSubgroup_iff_eigenvector`, `torusFoliationSubgroup_ne_top`, `torusFoliationSubgroup_eq_closure`, `torusFoliationSubgroupEquivSemidirectProduct` |
| Extended symplectic group $ESp_2(R)$ (L495–522) | `extendedSymplecticGroup`, `extendedSymplecticGroup_eq_extendedSpecialLinearGroup`, `symplecticGroupFinOneEquivSL2`, `extendedSymplecticGroupEquivESL2`, `extendedSymplecticGroupEquivSemidirectProduct` |
| Lemma 3 (label `eigenval`, L733–735) | `hasEigenvalue_sq_of_hasEigenvalue` |
| Theorem 4 (label `CriterionPSL`, L757–806) | `exists_sq_eq_in_SL2_iff`, `exists_sq_eq_in_ESL2_iff`, `exists_sq_eq_in_ESL2_diff_SL2_iff`, `all_sq_roots_in_ESL2_diff_SL2_iff`, `all_sq_roots_in_SL2_iff`, `exists_sq_roots_in_both_cosets_iff`, `exists_sq_eq_in_GL2_iff` |
| Corollary 9 & Remark 17 (L1167–1172, L1360–1362) | `sq_root_of_SL2_mem_ESL2`, `exists_extendedSL_of_sq_eq_SL2` |
| Corollary 10 (label `CriterionSL(2,p)`, L1175–1201) | `exists_sq_eq_in_SL2_zmod_iff`, `exists_sq_eq_in_ESL2_zmod_iff`, `exists_sq_eq_in_ESL2_diff_SL2_zmod_iff`, `all_sq_roots_in_ESL2_diff_SL2_zmod_iff`, `all_sq_roots_in_SL2_zmod_iff`, `exists_sq_roots_in_both_cosets_zmod_iff`, `exists_sq_eq_in_GL2_zmod_iff`, `exists_sq_eq_in_SL2_zmod_mem_zero_one_iff`, `exists_sq_eq_in_ESL2_zmod_mem_zero_one_iff`, `exists_sq_eq_in_GL2_zmod_mem_zero_one_iff` |
| Corollaries 11, 13 & Remark 12 for $\mathbb{F}_2, \mathbb{Q}, \mathbb{R}, \mathbb{F}_{2^n}$ (L1204–1225) | `exists_sq_eq_in_GL2_F2_iff_legendreSym`, `exists_sq_eq_in_SL2_rat_of_isDiagonalizable`, `exists_sq_eq_in_GL2_rat_of_isDiagonalizable`, `exists_sq_eq_in_SL2_real_of_isDiagonalizable`, `exists_sq_eq_in_GL2_real_of_isDiagonalizable`, `exists_sq_eq_of_isDiagonalizable_F2`, `exists_sq_eq_of_isDiagonalizable_galoisField_two` |
| Proposition 1 (label `formula`, L1229–1308) | `sq_root_formula_SL2`, `sq_root_formula_ESL2`, `sq_root_formula_SL2_zmod`, `sq_root_formula_ESL2_zmod` |
| Corollary 15 (label `formulaGL`, L1331–1350) | `sq_root_formula_GL2`, `sq_root_formula_GL2_zmod` |
| Corollary 16 (fourth-root formula, L1352–1358; repaired, see `## Formalization Notes`) | `fourth_root_formula_SL2`, `fourth_root_formula_ESL2`, `errata_fourth_root_formula_counterexample`, `errata_fourth_root_formula_zmod11_counterexample` |
| Proposition 2 (non-semisimple $\mathbb{F}_2$, L1365–1386; repaired, see `## Formalization Notes`) | `not_exists_sq_of_not_isSemisimple_charTwo`, `not_exists_sq_of_isConj_upperJordanBlock_two_charTwo`, `exists_sq_in_GL2_F2_iff_isSemisimple`, `errata_non_diag_F2_square_counterexample` |
| Lemma 18 (label `Trace`, L1395–1408) | `eigenvalue_mem_baseField_of_charpoly_eq_sq`, `eigenvalue_mem_zmod_of_charpoly_eq_sq` |
| Theorem 19 (label `CriterionPSLJordan`, L1415–1570; repaired, see `## Formalization Notes`) | `exists_sq_in_GL2_of_isConj_upperJordanBlock_two_iff`, `exists_sq_in_GL2_zmod_of_isConj_upperJordanBlock_two_iff`, `exists_sq_in_ESL2_zmod_of_isConj_upperJordanBlock_two_iff`, `exists_sq_in_SL2_zmod_of_isConj_upperJordanBlock_two_iff`, `errata_jordan_SL2_counterexample` |
| Remark 22 (label `diagonal form and 2 non quadratic residue`, L1642–1647) | `not_exists_sq_in_GL2_of_legendreSym_neg_one_one`, `legendreSym_eq_of_isConj_diagonal_SL2`, `not_exists_sq_in_SL2_of_legendreSym_neg_one_one` |
| Theorem 23 (two non-squares, L1650–1732) | `exists_sq_of_isConj_diagonal_not_isSquare_iff_isScalar`, `exists_sq_in_GL2_of_isConj_diagonal_not_isSquare_iff_isScalar`, `exists_sq_in_SL2_of_isConj_diagonal_not_isSquare_iff_isScalar`, `exists_sq_in_SL2_zmod_of_isConj_diagonal_legendreSym_neg_one_iff_isScalar` |
| Lemma 24 (label `IsomwithField`, L1736–1768) | `subalgebra_toSubmodule_adjoin_singleton_fin_two`, `adjoinMatrixAlgEquivAdjoinRoot`, `adjoinMatrixAlgEquivGaloisField` |
| Theorem 25 (label `inFp^2`, L1775–1790) | `irreducible_charpoly_of_root_notMem_range`, `exists_sq_in_GL2_iff_isSquare_in_galoisField` |
| Theorem 29 (label `diagonal form`, L1897–1905; repaired, see `## Formalization Notes`) | `exists_sq_in_GL2_of_isConj_diagonal_ne_iff`, `exists_sq_in_SL2_of_isConj_diagonal_ne_iff`, `errata_diagonal_form_scalar_counterexample` |
| Cube-root Hypothesis & Proposition (L1910–1980; repaired, see `## Formalization Notes`) | `pow_three_eq_fin_two`, `trace_pow_three_fin_two`, `cube_root_formula_of_ne_zero`, `cube_root_mem_span_of_ne_zero`, `cube_root_mem_span_of_not_isScalarMatrix`, `errata_cube_root_span_and_formula_counterexample`, `errata_cubic_discriminant_counterexample` |
| Proposition 3 (cube-root classification, L1986–2029) | `cubeRoots_zero_eq`, `cubeRoots_cube_smul_one_eq`, `cubeRoots_subset_of_not_cube_smul_one` |
| Symmetric polynomials & Lemma 30 (L2036–2075) | `existsUnique_lucasQPoly`, `existsUnique_lucasPPoly`, `pow_eq_powCoeffS_smul_add_powCoeffT`, `powCoeffS_recurrence`, `powCoeffT_recurrence` |
| Theorem 31 (general $n$-th roots, L2077–2151) | `powCoeffS_succ_eq_lucasQ`, `powCoeffT_add_two_eq_lucasQ`, `trace_pow_eq_lucasP`, `nthRoots_subset_of_not_isScalarMatrix`, `nthRoots_subset_zmod` |
| Worked Examples 5–8, 14, 20–21, 26–28 (L1084–1893) | `example1_fibonacci`, `example1_rotation_zmod3`, `example2_both_cosets_zmod11`, `example3_only_ESL2_int`, `example4_only_ESL2_zmod3`, `example5_identity_formula`, `example6_jordan_block_one`, `example7_rotation_180_real`, `example7_rotation_180_complex`, `example8_zmod3_roots`, `example9_10_diag_one_neg_one_zmod3` |
