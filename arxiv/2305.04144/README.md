# Representations of Polynomial Covariance Type Commutation Relations by Linear Integral Operators with Separable Kernels in $L_p$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2305.04144v1` by Domingos Djinja, Sergei Silvestrov, and Alex Behakanira Tumwesigye.

## Formalization Notes

The notes below record mathematical statement discrepancies encountered while formalizing the compiled source `main.tex` of Domingos Djinja, Sergei Silvestrov, and Alex Behakanira Tumwesigye, *"Representations of polynomial covariance type commutation relations by linear integral operators with separable kernels in $L_p$"* (`arXiv:2305.04144v1`), together with the corresponding Lean 4 counterexamples on $L^2(\mathbb{R})$ and amended theorems proved under standard Lean axioms.

---

### 1. Section 3, Proposition 1 — Integration Domain in $Q_{G_A}$ and $Q_{G_B}$ (`main.tex` lines 884–899)

- **Source location**: Section 3, Proposition 1 (`main.tex` lines 884–899).
- **Note**: Proposition 1 defines both operators $A$ and $B$ as integrals over the intersection $G = G_A \cap G_B$, while items 1–3 write the inner pairings over $G_A$ and $G_B$, namely $Q_{G_A}(b_k, c_m)$ and $Q_{G_B}(e_k, a_{i_1})$. When $G_A \neq G_B$, composing two operators integrated over $G$ integrates the inner product over $G$ rather than $G_A$ or $G_B$ (whereas if $A$ integrates over $G_A$ and $B$ integrates over $G_B$, then $A B$ integrates over $G_B$ and $B A$ integrates over $G_A$).
- **Counterexample**: `Papers.arxiv_2305_04144.prop1_counterexample_distinct_domains` (`Papers/arxiv-2305.04144/Commutators.lean`) constructs nonzero rank-one operators $A, B$ on $L^2(\mathbb{R})$ with $G_A = [0, 2]$, $G_B = [0, 1]$, and $G = [0, 1]$ (and symmetrically $G_A = [0, 1], G_B = [0, 2]$) for which the $Q_{G_A}$ and $Q_{G_B}$ formulas in items 1–3 fail.
- **Amended statements**: `Papers.arxiv_2305_04144.prop1_repaired_pairingQ_G` and `Papers.arxiv_2305_04144.prop1_same_domain` (for operators integrated over $G$ using $Q_G$), together with `Papers.arxiv_2305_04144.comp_distinct_domains` (for operators integrated over distinct domains $G_A$ and $G_B$).

---

### 2. Section 4, Example 1, Case 1 — Necessity of the 16-Equation Scalar System (`main.tex` lines 1156–1225)

- **Source location**: Section 4, Example 1, Case 1 (`main.tex` lines 1156–1225).
- **Note**: Case 1 states that when the 16 ordered frequency pairs $(m_i / \lambda_t, k_j / \lambda_s)$ are pairwise distinct, the kernel identity $A B = \delta B A^2$ reduces equivalently to the 16-equation scalar system. Pairwise distinctness of the signed pairs $(m_i / \lambda_t, k_j / \lambda_s)$ alone does not guarantee linear independence of the 16 trigonometric product functions on $[\alpha, \beta] \times [\alpha_1, \beta_1]$ because $\cos(-x) = \cos x$, $\sin(-x) = -\sin x$, and $\sin 0 = 0$ can collapse distinct index pairs onto the same or opposite basis functions.
- **Counterexample**: `Papers.arxiv_2305_04144.ex1Case1System_counterexample_distinct_pairs` (`Papers/arxiv-2305.04144/TrigMultiFreqSystem.lean`) exhibits 16 pairwise distinct frequency pairs and nonzero operators $A, B$ on $L^2(\mathbb{R})$ satisfying $A B = \delta B A^2 = 0$ while violating `ex1Case1System`.
- **Amended statements**: `Papers.arxiv_2305_04144.ex1TrigOp_comp_eq_of_case1System` (unconditional sufficiency) and `Papers.arxiv_2305_04144.ex1TrigOp_comp_eq_iff_case1System` (full equivalence under non-colliding positive/nonzero basis frequencies).

---

### 3. Section 4, Example 1, Case 1 — Closed-Form Trigonometric Pairing Integrals (`main.tex` lines 1242, 1267–1274)

- **Source location**: Section 4, Example 1, Case 1 (`main.tex` lines 1242 and 1267–1274).
- **Note**:
  1. In the resonant $\sin \cdot \cos$ and $\cos \cdot \sin$ pairing formulas (`main.tex` lines 1242 and 1274, $m_i / \lambda_t = k_j / \lambda_s$), the prefactor of $(\sin^2(2\pi m_i\beta_1/\lambda_t) - \sin^2(2\pi m_i\alpha_1/\lambda_t))$ is printed as $\frac{\lambda_t}{2\pi m_i}$ rather than $\frac{\lambda_t}{4\pi m_i}$.
  2. In the non-resonant $\cos \cdot \sin$ pairing formula (`main.tex` lines 1267–1272, $m_i / \lambda_t \neq \pm k_j / \lambda_s$), the two boundary terms are joined by multiplication (`\cdot`) rather than subtraction (`-`).
- **Counterexamples**: `Papers.arxiv_2305_04144.ex1Pairing_sin_cos_eq_prefactor_counterexample` and `Papers.arxiv_2305_04144.ex1Pairing_cos_sin_ne_product_counterexample` (`Papers/arxiv-2305.04144/TrigPairingFormulas.lean`).
- **Amended statements**: `Papers.arxiv_2305_04144.ex1Pairing_sin_cos_eq`, `Papers.arxiv_2305_04144.ex1Pairing_cos_sin_eq`, and `Papers.arxiv_2305_04144.ex1Pairing_cos_sin_ne` (`Papers/arxiv-2305.04144/TrigPairingFormulas.lean`).

---

### 4. Section 4, Example 1, Case 1 — Off-Diagonal Orthogonality Under Negative Frequencies (`main.tex` lines 1282–1289)

- **Source location**: Section 4, Example 1, Case 1 (`main.tex` lines 1282–1289).
- **Note**: Off-diagonal vanishing $Q_{[\alpha_1, \beta_1]}(\tilde{a}_i, c_j) = 0$ under integer-period conditions requires excluding negative-frequency resonance $m_i / \lambda_t = -k_j / \lambda_s$ in addition to $m_i / \lambda_t = k_j / \lambda_s$.
- **Counterexample**: `Papers.arxiv_2305_04144.ex1Orthogonality_counterexample_neg_freq` (`Papers/arxiv-2305.04144/TrigMultiFreqSolutions.lean`).
- **Formalized statement**: `Papers.arxiv_2305_04144.ex1Pairing_offDiag_eq_zero` (`Papers/arxiv-2305.04144/TrigMultiFreqSolutions.lean`).

---

### 5. Section 4, Example 1, Case 1, Item 3 — Non-Vanishing of $A B = \delta B A^2 = B A$ (`main.tex` line 1361)

- **Source location**: Section 4, Example 1, Case 1, item 3 (`main.tex` lines 1303, 1353–1361).
- **Note**: For $\theta_{A, 2} = 0$ and $\theta_{A, 3} = \frac{1}{\delta \sigma_1}$ ($\delta \neq 0$), line 1361 writes $A B = \delta B A^2 = 0$; in fact $A B = \delta B A^2 = B A$, which is nonzero whenever $\theta_{B, 3} \neq 0$.
- **Counterexample**: `Papers.arxiv_2305_04144.ex1Case1Item3_counterexample_nonzero` (`Papers/arxiv-2305.04144/TrigMultiFreqSolutions.lean`) constructs nonzero operators $A, B$ on $L^2(\mathbb{R})$ in item 3 satisfying $A B = \delta B A^2 = B A \neq 0$.
- **Formalized statement**: `Papers.arxiv_2305_04144.ex1Case1_item3_ops` (`Papers/arxiv-2305.04144/TrigMultiFreqSolutions.lean`).

---

### 6. Section 4, Example 1, Case 2A — Determinant of $V$ and $\theta_{A, 4} = 0$ Singularity Classification (`main.tex` lines 1533–1653, 1753)

- **Source location**: Section 4, Example 1, Case 2A (`main.tex` lines 1533–1653 and Items 1–8, specifically Item 3 at lines 1639 and 1753).
- **Note**:
  1. The displayed expansion of $\det(V)$ (`main.tex` lines 1533–1626) omits the $\theta_{A, 4}$-independent $\delta^0$ term $(\theta_{A, 2} \theta_{A, 3} \sigma_1 \sigma_2)^2$, evaluating to $0$ at $\delta = 0, \theta_{A, 4} = 0$ even when $V$ is nonsingular.
  2. At $\theta_{A, 4} = 0$, the displayed determinant (`main.tex` line 1631) carries an extra factor $\delta \theta_{A, 3}^2$ and omits the factor $(\theta_{A, 2} \sigma_2 - \delta \theta_{A, 3}^2 \sigma_1^2)$. Consequently, the 8-item singularity list (`lines 1636–1653`) states Item 3 ($\delta = 0, \theta_{A, 4} = 0$) without requiring $\theta_{A, 2} = 0 \lor \theta_{A, 3} = 0$, and omits the 9th singularity branch $\theta_{A, 2} \sigma_2 = \delta \theta_{A, 3}^2 \sigma_1^2$.
- **Counterexamples**: `Papers.arxiv_2305_04144.case2Matrix_det_erratum1_lp`, `Papers.arxiv_2305_04144.case2_erratum2_counterexample_A_lp`, and `Papers.arxiv_2305_04144.case2_erratum2_counterexample_B_lp` (`Papers/arxiv-2305.04144/TrigDeterminant.lean`), together with `Papers.arxiv_2305_04144.case2_item3_other` (`Papers/arxiv-2305.04144/TrigFixedALinear.lean`).
- **Amended statements**: `Papers.arxiv_2305_04144.case2Matrix_det_eq`, `Papers.arxiv_2305_04144.case2Matrix_det_theta4_zero`, and `Papers.arxiv_2305_04144.case2Matrix_det_theta4_zero_iff_repaired` (`Papers/arxiv-2305.04144/TrigDeterminant.lean`). (In addition, in Item 2 at lines 1705–1722, $\sigma_2 > 0$ holds automatically on every non-degenerate interval $\alpha_1 < \beta_1$ by `trigSigma2_pos`, as recorded in `case2_item2_no_genuine_interval`, while the algebraic parameter subcases at $\sigma_2 = 0$ are formalized in `case2_item2_algebraic_subcases`.)

---

### 7. Section 4, Example 1, Case 2A, Items 6 and 7 — Negative-Resonance Boundary Exclusions (`main.tex` lines 1885, 1960)

- **Source location**: Section 4, Example 1, Case 2A, Item 6 subcase 3 (`main.tex` line 1885) and Item 7 (`main.tex` line 1960).
- **Note**:
  1. In Item 6, subcase 3 ($\theta_{A, 3} = \frac{1}{\delta \sigma_1}, \theta_{A, 4} = 0, \theta_{A, 1} = 0, \theta_{A, 2} \neq 0$), line 1885 excludes $\theta_{A, 2} \sigma_2 \delta = 1$ (as in subcase 1) but omits $\theta_{A, 2} \sigma_2 \delta \neq -1$; at $\theta_{A, 2} = -\frac{1}{\delta \sigma_2}$, the parameter $\theta_{B, 1}$ remains free and yields non-commuting operators satisfying $A B = \delta B A^2$ whenever $\theta_{B, 1} \neq 0$.
  2. In Item 7 ($\theta_{A, 2} = \frac{1}{\delta \sigma_2}, \theta_{A, 4} = 0, \theta_{A, 3} \neq 0$), line 1960 excludes $\theta_{A, 3} = \frac{1}{\delta \sigma_1}$ but omits $\theta_{A, 3} \neq -\frac{1}{\delta \sigma_1}$; at $\theta_{A, 3} = -\frac{1}{\delta \sigma_1}$, the parameter $\theta_{B, 4}$ remains free and yields a 2-parameter family failing to commute whenever $\theta_{B, 4} \neq 0$.
- **Counterexamples**: `Papers.arxiv_2305_04144.case2_item6_sub3_counterexample_lp` and `Papers.arxiv_2305_04144.case2_item7_counterexample_lp` (`Papers/arxiv-2305.04144/TrigFixedAResonant.lean`).
- **Amended statements**: `Papers.arxiv_2305_04144.case2_item6_sub3`, `Papers.arxiv_2305_04144.case2_item6_sub3_boundary`, `Papers.arxiv_2305_04144.case2_item7`, and `Papers.arxiv_2305_04144.case2_item7_boundary` (`Papers/arxiv-2305.04144/TrigFixedAResonant.lean`).

---

### 8. Section 4, Example 1, Case 2B, Family 2 — Omitted Ninth Solution Branch (`main.tex` lines 2063–2088)

- **Source location**: Section 4, Example 1, Case 2B, Family 2, Items 1–8 (`main.tex` lines 2063–2088).
- **Note**: Under $\theta_{B, 3} = \frac{2 \sigma_2}{\sigma_1} \theta_{B, 2}$ and $\theta_{B, 4} = 0$, the 8-item "if and only if" classification omits the 9th solution branch in which $\theta_{A, 4}, \theta_{B, 1}, \theta_{B, 2}$ are all nonzero, namely $\theta_{A, 1} = -\frac{\theta_{A, 4} \theta_{B, 1}^2 \sigma_1}{\theta_{B, 2}^2 \sigma_2}$, $\theta_{A, 2} = \frac{\delta \theta_{A, 4} \theta_{B, 1} \sigma_1 + \theta_{B, 2}}{\delta \sigma_2 \theta_{B, 2}}$, and $\theta_{A, 3} = -\frac{\delta \theta_{A, 4} \theta_{B, 1} \sigma_1 - \theta_{B, 2}}{\delta \sigma_1 \theta_{B, 2}}$.
- **Counterexample**: `Papers.arxiv_2305_04144.case2B_family2_counterexample_eightItems` (`Papers/arxiv-2305.04144/TrigProportionalB.lean`) constructs nonzero operators $A, B$ on $L^2(\mathbb{R})$ satisfying $A B = \delta B A^2$ outside items 1–8.
- **Amended statements**: `Papers.arxiv_2305_04144.case2B_family2_iff_repaired` and `Papers.arxiv_2305_04144.case2B_family2_iff_eight_of_boundary` (`Papers/arxiv-2305.04144/TrigProportionalB.lean`).

---

### 9. Section 4, Example 1, Case 2B, Family 3 — Item 14 Denominator, Item 15 Commutator Sign, and Zero-$B$ Branch (`main.tex` lines 2207–2251, 2245–2247, 2398)

- **Source location**: Section 4, Example 1, Case 2B, Family 3, Items 1–15 (`main.tex` lines 2207–2251, 2245–2247, and 2398).
- **Note**:
  1. In item 14 (`line 2246`, where $\theta_{B, 1} = \theta_{B, 3} = \theta_{B, 4} = 0, \theta_{B, 2} \neq 0, \theta_{A, 1} = \theta_{A, 4} = 0$), the first equation $\theta_{A, 2} \theta_{B, 2} \sigma_2 = \delta \theta_{A, 2}^2 \theta_{B, 2} \sigma_2^2$ gives $\theta_{A, 2} = \frac{1}{\delta \sigma_2}$ rather than the printed $\theta_{A, 2} = \frac{1}{\delta \sigma_1}$ (and note line 2381 in the subsequent operator display already uses $\frac{1}{\delta \sigma_2}$).
  2. In item 15 (`line 2398`), $(A B - B A)x(t)$ has scalar coefficient $-\theta_{A, 4} \sigma_2 \theta_{B, 2}$ rather than $+\theta_{A, 4} \sigma_2 \theta_{B, 2}$ because $A B x = 0$ and $(B A)x(t)$ carries $+\theta_{A, 4} \sigma_2 \theta_{B, 2}$.
  3. In the algebraic equivalence for the three-equation Family 3 system ($\theta_{B, 1} = \theta_{B, 4} = \theta_{A, 1} = 0$, `main.tex` line 2207), which includes the $A = 0$ branch as item 1 without assuming $B \neq 0$, the symmetric $\theta_{B, 2} = \theta_{B, 3} = 0$ ($B = 0$) branch (included as item 2 in Family 2) is omitted.
- **Counterexamples**: `Papers.arxiv_2305_04144.case2B_family3_counterexample_item14`, `Papers.arxiv_2305_04144.case2B_family3_counterexample_item15_sign`, and `Papers.arxiv_2305_04144.case2B_family3_counterexample_B_zero` (`Papers/arxiv-2305.04144/TrigCosineB.lean`).
- **Amended statements**: `Papers.arxiv_2305_04144.case2B_family3_system_iff_fifteen_of_B_ne_zero` (for nonzero $B$), `Papers.arxiv_2305_04144.case2B_family3_system_iff_fifteen_repaired` (unconditional), `Papers.arxiv_2305_04144.case2B_family3_item14_rel`, and `Papers.arxiv_2305_04144.case2B_family3_item15_rel` (`Papers/arxiv-2305.04144/TrigCosineB.lean`).

---

### 10. Section 4, Example 4 — Displayed Four-Equation Laurent Scalar System (`main.tex` lines 2700–2716)

- **Source location**: Section 4, Example 4 (`main.tex` lines 2700–2716).
- **Note**: In expanding the monomial covariance kernel identity on $[1, 2]$ across the four basis products $\{1, t^{-1}\} \otimes \{1, s^{-1}\}$, the displayed 4-equation scalar system contains coefficient transcription slips: the left-hand side of Equation 2 omits $\gamma_{B, 1}$ on $\gamma_{A, 0}$, the left-hand side of Equation 3 writes $\gamma_{A, 3} \gamma_{A, 2} \frac{1}{2}$ instead of $\gamma_{A, 3} \gamma_{B, 2} \frac{1}{2}$, the left-hand side of Equation 4 multiplies $\gamma_{A, 2} \gamma_{B, 1}$ by $\ln 2$, and several right-hand terms misplace factors of $\ln 2$ or subscripts. In particular, the paper's own special family at line 2718 ($\gamma_{A, 0} = \gamma_{A, 1} = \gamma_{B, 1} = 0$, $\gamma_{A, 2} = 1$, $\gamma_{A, 3} = -2 \ln 2$, $\gamma_{B, 2} = 2$) yields nonzero operators satisfying $A B = \delta B A^2 = 0$ on $L^2(\mathbb{R})$ while violating printed Equation 3.
- **Counterexample**: `Papers.arxiv_2305_04144.ex4PrintedSystem_counterexample_lp` (`Papers/arxiv-2305.04144/LaurentExample.lean`).
- **Amended statements**: `Papers.arxiv_2305_04144.ex4LaurentSystem` and `Papers.arxiv_2305_04144.ex4LaurentOp_comp_eq_smul_comp_sq_iff_system` (`Papers/arxiv-2305.04144/LaurentExample.lean`).

## Source & Attribution

- **Title**: *Representations of polynomial covariance type commutation relations by linear integral operators with separable kernels in $L_p$*
- **Author(s)**: Domingos Djinja, Sergei Silvestrov, Alex Behakanira Tumwesigye
- **Copyright**: Copyright © 2023 Domingos Djinja, Sergei Silvestrov, Alex Behakanira Tumwesigye (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.04144 (`arXiv:2305.04144v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

Every compiled mathematical definition, lemma, theorem, corollary, proposition, remark, and constructed example in Sections 2–4 of `arXiv:2305.04144v1` is formalized inside `namespace Papers.arxiv_2305_04144` and verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external axioms or unproved hypotheses.

- **Canonical carriers**: Measure-space $L^p$ Banach spaces and bounded linear operators are represented directly via Mathlib's `MeasureTheory.Lp ℝ p μ`, `MeasureTheory.MemLp`, `[ENNReal.HolderConjugate p q]`, `ContinuousLinearMap` (`→L[ℝ]`), and `Polynomial.aeval`, together with reusable finite-rank separable integral operators and $\sigma$-finite two-set $L^p$–$L^q$ integral uniqueness in `PaperLib.Analysis.IntegralOperator.SeparableKernel`.
- **Exponent generality**: All general Section 2–3 criteria (Lemma 1, Theorems 1–2, Remarks 1–2, Corollaries 1–5, and Propositions 1–2) hold across the full Hölder conjugate range $1 \le p, q \le \infty$ (`[Fact (1 ≤ p)] [ENNReal.HolderConjugate p q]`) on $\sigma$-finite measure spaces, and Theorem 1, Theorem 2, Corollaries 1–4, and Proposition 1 are proved without unnecessary non-zero assumptions on $A$ and $B$ (Corollary 5 requires only $B \neq 0$).
- **Statement discrepancies**: Where compiled algebraic formulas or equivalence lists in `arXiv:2305.04144v1` require minor corrections or boundary exclusions, both the sharp amended statements and explicit $L^2(\mathbb{R})$ counterexamples to the printed expressions are proved and documented in `## Formalization Notes`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `PaperLib/Analysis/IntegralOperator/SeparableKernel.lean` | Reusable rank-one and finite-rank separable integral operators on `Lp ℝ p μ` across $1 \le p, q \le \infty$, Hölder operator-norm bounds, and $\sigma$-finite two-set $L^p$–$L^q$ integral equality characterizations. |
| `Papers/arxiv-2305.04144/Basic.lean` | Section 2 pairing `pairingQ` (`Q_G`), Lemma 1 (`lemma_allowInfSetsEqLp`), 1-index and 3-index separable operators `sepIntOp` and `sepIntOp3`, and iterated chain coefficients `iterGamma` and `iterGamma3`. |
| `Papers/arxiv-2305.04144/OperatorCalculus.lean` | Fubini composition, iterated powers $A^m$, polynomial functional calculus $F(A)$ and $B F(A)$, and kernel-equality criteria for `sepIntOp` and `sepIntOp3`. |
| `Papers/arxiv-2305.04144/IntervalBasis.lean` | Continuity upgrades on intervals and rectangles, Vandermonde linear independence of exponential and sine/cosine systems, and compact-interval $L^p$ membership helpers. |
| `Papers/arxiv-2305.04144/GeneralCriteria.lean` | Section 3 Theorem 2 (`thmBothIntOPGenSeptedKernels`), Remark 2 (`thmBothIntOPGenSeptedKernels_sameDomain`), and Corollaries 1–4 (affine, commutativity, monomial, and orthogonality covariance relations). |
| `Papers/arxiv-2305.04144/ThreeIndexCriteria.lean` | Section 3 Theorem 1 (`thmBothIntOPSupGenSeptedKernels`) and Remark 1 (lexicographic total order on $\mathbb{N}^3$ and equivalence of 1-index and 3-index separable operators). |
| `Papers/arxiv-2305.04144/RankOneCriteria.lean` | Section 3 Corollary 5 (`corIntOpGenSepKernelsOnlyOneTerm`), characterizing $A B = B F(A)$ for rank-one separable operators via support and proportionality conditions. |
| `Papers/arxiv-2305.04144/Commutators.lean` | Section 3 Proposition 1 (`prop1_repaired_pairingQ_G`, `comp_distinct_domains`, `prop1_counterexample_distinct_domains`) and Proposition 2 (`prop2_commutator_eq`, `prop2_commute_iff`). |
| `Papers/arxiv-2305.04144/TrigMultiFreqSystem.lean` | Section 4 Example 1 multi-frequency four-term trigonometric operators `ex1TrigOp`, the Case 1 16-equation scalar system `ex1Case1System`, sufficiency, frequency-non-collision equivalence, and distinct-pair counterexample. |
| `Papers/arxiv-2305.04144/TrigPairingFormulas.lean` | Section 4 Example 1 Case 1 closed-form pairing integral formulas (`ex1Pairing_sin_cos_ne` through `ex1Pairing_cos_sin_eq`) and prefactor/product counterexamples. |
| `Papers/arxiv-2305.04144/TrigMultiFreqSolutions.lean` | Section 4 Example 1 Case 1 off-diagonal orthogonality, 2-equation reduction, 9 solution families (`ex1Case1_item1_ops`–`ex1Case1_item9_ops`), and Example 2 3-index multi-parameter trigonometric operators `ex2TrigOp3`. |
| `Papers/arxiv-2305.04144/TrigDeterminant.lean` | Section 4 Example 1 Case 2 equal-frequency system `case2System`, Case 2A linear system matrix `case2Matrix`, exact $\det(V)$ formulas, repaired 9-branch $\theta_{A,4} = 0$ singularity criterion, and determinant counterexamples. |
| `Papers/arxiv-2305.04144/TrigFixedALinear.lean` | Section 4 Example 1 Case 2A $\theta_{A,4} = 0$ commutator helpers and Items 1–5 (`case2_item1_sub1` through `case2_item5_sub2`). |
| `Papers/arxiv-2305.04144/TrigFixedAResonant.lean` | Section 4 Example 1 Case 2A Items 6–8 (`case2_item6_sub1` through `case2_item8`) and negative-resonance boundary characterizations and counterexamples. |
| `Papers/arxiv-2305.04144/TrigProportionalB.lean` | Section 4 Example 1 Case 2B Family 1 (`case2B_family1_rel`) and Family 2 (`case2B_family2_item1_eq_zero`–`case2B_family2_item8_rel`, repaired 9-branch equivalence, and 8-item counterexample). |
| `Papers/arxiv-2305.04144/TrigCosineB.lean` | Section 4 Example 1 Case 2B Family 3 (`case2BFamily3System`, Items 1–15, repaired equivalences, and Item 14 / Item 15 / zero-$B$ counterexamples). |
| `Papers/arxiv-2305.04144/PolynomialExample.lean` | Section 4 Example 3 general rank-2 biorthogonal/proportional covariance construction on $[0, 1]$ and concrete polynomial specialization ($B = -A$, $A^2 = A$, $A B = B A^2 = -A$, $A B = B A$). |
| `Papers/arxiv-2305.04144/LaurentExample.lean` | Section 4 Example 4 Laurent polynomial operators on $[1, 2]$, exact 4-equation scalar equivalence `ex4LaurentOp_comp_eq_smul_comp_sq_iff_system`, printed-system counterexample, and non-commuting special family. |
| `Papers/arxiv_2305_04144/` | Top-level umbrella re-exporting all modules of `Papers.arxiv_2305_04144`. |
