# Formalization of `arXiv:2301.06603v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Mojtaba Bakherad, Monire Hajmohamadi, Rahmatollah Lashkaripour, and
Satyajit Sahoo, *Some extensions of Berezin number inequalities on operators*
(`arXiv:2301.06603v1`, 2023).

## Formalization Notes

This document records compiled mathematical claims in Mojtaba Bakherad, Monire Hajmohamadi,
Rahmatollah Lashkaripour, and Satyajit Sahoo, *Some extensions of Berezin number inequalities on
operators* (`main.tex`, `arXiv:2301.06603v1`) that are false as
literally stated under all standing assumptions, together with formal counterexamples, sharp
repairs, and complete proofs of all downstream results under standard Lean axioms.

### 1. Theorem 3.2 (`main.tex:415-444`, `arXiv:2301.06603v1`) and Remark 3.3 (`main.tex:445-451`)

- **Compiled claim**: For any bounded operator $T \in \mathcal{B}(\mathcal{H})$ on a functional
  Hilbert space $\mathcal{H} = \mathcal{H}(\Omega)$ and $t \in [0, 1]$, Theorem 3.2 claims
  $$\mathbf{ber}(T) \le \frac{1}{4}\||T|^{2t} + |T|^{2(1-t)}\| + \frac{1}{2}\mathbf{ber}(\tilde{T}_t),$$
  and Remark 3.3 ($t = 1/2$) claims
  $$\mathbf{ber}(T) \le \frac{1}{2}\|T\| + \frac{1}{2}\mathbf{ber}(\tilde{T}_{1/2}).$$
- **Reason for failure**: In the proof of Theorem 3.2 (`main.tex:432-434`), the authors rewrite
  $\|A \hat{k}_\lambda\|^2 = \langle A \hat{k}_\lambda, A \hat{k}_\lambda \rangle$ (where
  $A = e^{i\theta}|T|^{1-t} + |T|^t U^*$) as $\langle A A^* \hat{k}_\lambda, \hat{k}_\lambda \rangle$
  instead of $\langle A^* A \hat{k}_\lambda, \hat{k}_\lambda \rangle$. While the operator norms
  $\|A A^*\| = \|A^* A\|$ agree (which yields Yamazaki's inequality for the numerical radius $w(T)$),
  the pointwise inner products at a fixed reproducing kernel vector $\hat{k}_\lambda$ do not agree.
- **Formal counterexample**: On the canonical $2$-dimensional functional Hilbert space
  $\mathcal{H} = \mathbb{C}^2$ (`EuclideanSpace ℂ (Fin 2)` with coordinate point evaluations on
  $\Omega = \mathrm{Fin}\,2$) at $t = 1/2$, take the rank-one operator
  $T(x_0, x_1) = (x_0 + x_1, 0)$. Then $\|T\| = \sqrt{2}$, $\mathbf{ber}(T) = 1$, and its Aluthge
  transform $\tilde{T}_{1/2}$ is the orthogonal projection onto $\mathrm{span}\{(1, 1)\}$,
  whose Berezin number is $\mathbf{ber}(\tilde{T}_{1/2}) = 1/2$. Hence
  $$\frac{1}{4}\||T| + |T|\| + \frac{1}{2}\mathbf{ber}(\tilde{T}_{1/2}) = \frac{1}{2}\|T\| + \frac{1}{2}\mathbf{ber}(\tilde{T}_{1/2}) = \frac{\sqrt{2}}{2} + \frac{1}{4} < 1 = \mathbf{ber}(T).$$
  Formalized in `Papers.arxiv_2301_06603.theorem3_2_counterexample`,
  `Papers.arxiv_2301_06603.theorem3_2_not_true`,
  `Papers.arxiv_2301_06603.remark3_3_counterexample`, and
  `Papers.arxiv_2301_06603.remark3_3_not_true` (`Papers/arxiv_2301_06603/AluthgeAndBlock.lean`).
- **Adjusted formulation and downstream results**: Replacing $\mathbf{ber}(\tilde{T}_t)$ on the right-hand
  side by the numerical radius $w(\tilde{T}_t)$ yields the sharp inequalities
  $$\mathbf{ber}(T) \le w(T) \le \frac{1}{4}\||T|^{2t} + |T|^{2(1-t)}\| + \frac{1}{2}w(\tilde{T}_t)$$
  and
  $$\mathbf{ber}(T) \le w(T) \le \frac{1}{2}\|T\| + \frac{1}{2}w(\tilde{T}_t),$$
  proved via the $2 \times 2$ spectral-radius factorization $r(AB) = r(BA)$ in
  `Papers.arxiv_2301_06603.numericalRadius_le_quarter_norm_rpow_add_half_aluthge`,
  `Papers.arxiv_2301_06603.theorem3_2_repaired`,
  `Papers.arxiv_2301_06603.numericalRadius_le_half_norm_add_half_aluthge`, and
  `Papers.arxiv_2301_06603.remark3_3_repaired`. Combining this adjusted formulation with the numerical
  radius version of Theorem 3.1 proves both downstream results — Corollary 3.4
  (`Papers.arxiv_2301_06603.corollary3_4`) and Corollary 3.5
  (`Papers.arxiv_2301_06603.corollary3_5`) — literally as stated.

### 2. Theorem 3.11 (`main.tex:674-697`, `arXiv:2301.06603v1`)

- **Compiled claim**: For any bounded operator $T \in \mathcal{B}(\mathcal{H})$ on a functional
  Hilbert space $\mathcal{H} = \mathcal{H}(\Omega)$, $\nu \in [0, 1]$, and $t \in \mathbb{R}$,
  Theorem 3.11 claims
  $$\|T\|^2 \le ((1-\nu)^2 + \nu^2)\mathbf{ber}^2(T) + \nu\|T - tI\|^2 + (1-\nu)\|T - itI\|^2.$$
- **Reason for failure**: In the final step (`main.tex:696`), taking the supremum over normalized
  reproducing kernels $\hat{k}_\lambda$ ($\lambda \in \Omega$) yields the squared **Berezin norm**
  $\|T\|_{\mathrm{ber}}^2 = (\sup_{\lambda \in \Omega} \|T \hat{k}_\lambda\|)^2$, not the squared
  operator norm $\|T\|^2 = (\sup_{\|x\| = 1} \|T x\|)^2$.
- **Formal counterexample**: On $\mathcal{H} = \mathbb{C}^2$ (`EuclideanSpace ℂ (Fin 2)` with
  $\Omega = \mathrm{Fin}\,2$), take the rank-one self-adjoint operator
  $T = \begin{pmatrix} 1 & 1 \\ 1 & 1 \end{pmatrix}$ with $\nu = 1$ and $t = 1$. Then $\|T\| = 2$,
  $\mathbf{ber}(T) = 1$, and $\|T - I\| = 1$, giving
  $$((1-\nu)^2 + \nu^2)\mathbf{ber}^2(T) + \nu\|T - tI\|^2 + (1-\nu)\|T - itI\|^2 = 1 + 1 + 0 = 2 < 4 = \|T\|^2.$$
  Formalized in `Papers.arxiv_2301_06603.theorem3_11_counterexample` and
  `Papers.arxiv_2301_06603.theorem3_11_not_true`
  (`Papers/arxiv_2301_06603/PowerAndNormBounds.lean`).
- **Adjusted formulations**: Both natural adjusted formulations hold and are proved in
  `Papers/arxiv_2301_06603/PowerAndNormBounds.lean`:
  1. **Berezin-norm repair** (keeping $\mathbf{ber}^2(T)$ on the right-hand side and replacing
     $\|T\|^2$ by $\|T\|_{\mathrm{ber}}^2$):
     $$\|T\|_{\mathrm{ber}}^2 \le ((1-\nu)^2 + \nu^2)\mathbf{ber}^2(T) + \nu\|T - tI\|_{\mathrm{ber}}^2 + (1-\nu)\|T - itI\|_{\mathrm{ber}}^2$$
     (`Papers.arxiv_2301_06603.theorem3_11_berezinNorm`, and with operator norms on the right in
     `Papers.arxiv_2301_06603.theorem3_11_berezinNorm_opNorm`).
  2. **Numerical-radius repair** (keeping $\|T\|^2$ on the left-hand side and replacing
     $\mathbf{ber}^2(T)$ by $w(T)^2$):
     $$\|T\|^2 \le ((1-\nu)^2 + \nu^2)w(T)^2 + \nu\|T - tI\|^2 + (1-\nu)\|T - itI\|^2$$
     (`Papers.arxiv_2301_06603.theorem3_11_numericalRadius`).

## Source & Attribution

- **Title**: *Some extensions of Berezin number inequalities on operators*
- **Author(s)**: Mojtaba Bakherad, Monire Hajmohamadi, Rahmatollah Lashkaripour, Satyajit Sahoo
- **Copyright**: Copyright © 2023 Mojtaba Bakherad, Monire Hajmohamadi, Rahmatollah Lashkaripour, Satyajit Sahoo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.06603 (`arXiv:2301.06603v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every compiled definition, lemma, proposition, theorem, corollary, and remark in
  `main.tex` (`arXiv:2301.06603v1`) is formalized under standard
  Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms and zero
  external megatheorems.
- Two groups of compiled statements in Section 3 (Theorem 3.2 & Remark 3.3, and Theorem 3.11) are
  not holding as written on general functional Hilbert spaces; for each, we prove an explicit
  counterexample on `EuclideanSpace ℂ (Fin 2)`, a formal negation of the universal literal
  statement, and the corresponding adjusted formulations, together with literal proofs of all downstream
  results (Corollaries 3.4 and 3.5). See [Formalization Notes](#formalization-notes) for full details.

## Module Structure

- `Papers/arxiv_2301_06603/` — Umbrella module re-exporting all four paper modules.
- `Papers/arxiv_2301_06603/Defs.lean` — Section 1 definitions (reproducing kernel vectors,
  normalized kernels, Berezin symbol/set/number/norm, direct-sum product kernels and block Berezin
  number on `WithLp 2 (H₁ × H₂)` for `ContinuousLinearMap.blockOp`, operator real part, generalized
  Aluthge transform $\tilde{T}_t = |T|^t U |T|^{1-t}$, refined Young and power-mean scalar
  inequalities, and the scoped canonical `RKHS ℂ (EuclideanSpace ℂ (Fin n)) (Fin n) ℂ` instance).
- `Papers/arxiv_2301_06603/MainResults.lean` — Section 2 results (Lemmas 2.1–2.3, Theorem 2.4,
  Corollaries 2.5, 2.7, 2.8, Remark 2.6, Theorem 2.9, Corollary 2.10, and joint non-vacuity
  `section2_nonvacuity`).
- `Papers/arxiv_2301_06603/AluthgeAndBlock.lean` — Section 3 (Part 1) results (block polar
  decomposition, Theorem 3.1, counterexamples and adjusted formulations for Theorem 3.2 and Remark 3.3,
  Corollaries 3.4–3.5, and Theorems 3.6–3.7).
- `Papers/arxiv_2301_06603/PowerAndNormBounds.lean` — Section 3 (Part 2) results (refinement of the
  Cauchy–Schwarz inequality and Buzano's inequality, Proposition 3.8, Remark 3.9, Theorem 3.10,
  Dragomir's vector inequality, counterexample and adjusted formulations for Theorem 3.11, and joint
  non-vacuity `section3_part2_nonvacuity`).

## Statement Map

| Paper Item (`main.tex`) | Lean Declaration (`Papers.arxiv_2301_06603`) | Module | Status |
|---|---|---|---|
| Sec. 1 Berezin defs & properties (L77–86) | `reproducingKernelVec`, `normalizedKernel`, `berezinSymbol`, `berezinSet`, `berezinNumber`, `berezinNorm`, `berezinNumber_smul`, `berezinNumber_add_le`, `berezinNumber_le_opNorm` | `Defs.lean` | Proved |
| Sec. 1 Refined Young Eq. (1.2) (L100–107) | `refined_young_equal_weights`, `sqrt_mul_sqrt_add_half_sq_sub` | `Defs.lean` | Proved |
| Lemma 2.1(a)–(c) & Eq. (2.1) (L125–148) | `blockBerezinNumber_diag_le`, `blockBerezinNumber_offDiag_le`, `blockBerezinNumber_offDiag_self_le`, `berezinNumber_eq_iSup_realPart`, `blockBerezinNumber_eq_iSup_realPart` | `MainResults.lean` | Proved |
| Lemma 2.2(a)–(b) (L152–156) | `lemma2_2_a`, `lemma2_2_b` | `MainResults.lean` | Proved |
| Lemma 2.3 (L157–162) | `lemma2_3` | `MainResults.lean` | Proved |
| Theorem 2.4 (L165–218) | `theorem2_4_first`, `theorem2_4_second`, `theorem2_4_first_sharp`, `theorem2_4_second_sharp` | `MainResults.lean` | Proved |
| Corollary 2.5 (L220–236) | `corollary2_5_first`, `corollary2_5_second` | `MainResults.lean` | Proved |
| Remark 2.6 (L237–244) | `remark2_6` | `MainResults.lean` | Proved |
| Corollary 2.7 (L247–256) | `corollary2_7` | `MainResults.lean` | Proved |
| Corollary 2.8 (L258–276) | `corollary2_8` | `MainResults.lean` | Proved |
| Theorem 2.9 (L278–321) | `theorem2_9_eta`, `theorem2_9` | `MainResults.lean` | Proved |
| Corollary 2.10 (L324–336) | `corollary2_10` | `MainResults.lean` | Proved |
| Theorem 3.1 (L349–414) | `modulus_blockOp_offDiag`, `polarFactor_blockOp_offDiag`, `aluthgeTransform_blockOp_offDiag`, `theorem3_1` | `AluthgeAndBlock.lean` | Proved |
| Theorem 3.2 (L415–444) | `theorem3_2_counterexample`, `theorem3_2_not_true`, `numericalRadius_le_quarter_norm_rpow_add_half_aluthge`, `theorem3_2_repaired` | `AluthgeAndBlock.lean` | Disproved + Adjusted formulation (see `## Formalization Notes`) |
| Remark 3.3 (L445–451) | `remark3_3_counterexample`, `remark3_3_not_true`, `numericalRadius_le_half_norm_add_half_aluthge`, `remark3_3_repaired` | `AluthgeAndBlock.lean` | Disproved + Adjusted formulation (see `## Formalization Notes`) |
| Corollary 3.4 (L456–468) | `numericalRadius_blockOp_offDiag_le_aluthge`, `corollary3_4` | `AluthgeAndBlock.lean` | Proved |
| Corollary 3.5 (L469–484) | `corollary3_5` | `AluthgeAndBlock.lean` | Proved |
| Theorem 3.6 (L526–587) | `theorem3_6` | `AluthgeAndBlock.lean` | Proved |
| Theorem 3.7 (L592–603) | `theorem3_7` | `AluthgeAndBlock.lean` | Proved |
| Sec. 3 Power-mean Eqs. (3.7)–(3.8) (L607–614) | `rpow_mul_rpow_le_weighted_add_le_rpow`, `mul_le_young_le_rpow` | `Defs.lean` | Proved |
| Proposition 3.8 (L615–642) | `schwarz_refinement`, `buzano_inequality`, `proposition3_8` | `PowerAndNormBounds.lean` | Proved |
| Remark 3.9 (L643–649) | `remark3_9` | `PowerAndNormBounds.lean` | Proved |
| Theorem 3.10 (L651–673) | `theorem3_10` | `PowerAndNormBounds.lean` | Proved |
| Theorem 3.11 (L674–697) | `dragomir_vector_ineq`, `theorem3_11_counterexample`, `theorem3_11_not_true`, `theorem3_11_berezinNorm`, `theorem3_11_berezinNorm_opNorm`, `theorem3_11_numericalRadius` | `PowerAndNormBounds.lean` | Disproved + Adjusted formulations (see `## Formalization Notes`) |
