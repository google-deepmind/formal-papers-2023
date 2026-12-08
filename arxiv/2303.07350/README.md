# Hypergeometric Identities Related to Ruijsenaars Systems (`arXiv:2303.07350`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of the mathematical content of *"Hypergeometric identities related to
Ruijsenaars systems"* by N. Belousov, S. Derkachov, S. Kharchev, and S. Khoroshkin (*Journal of
Algebra*, 2024; `arXiv:2303.07350v3`).

## Formalization Notes

During the line-by-line formalization of N. Belousov, S. Derkachov, S. Kharchev, and
S. Khoroshkin, *"Hypergeometric identities related to Ruijsenaars systems"* (*Journal of Algebra*,
2024, DOI `10.1016/j.jalgebra.2023.09.033`, `arXiv:2303.07350v3`), three minor typographical slips
in intermediate formulas of the source LaTeX (`main.tex`) were identified, refuted with concrete
machine-checked counterexamples in Lean 4, and repaired with exact corrected statements. None of
these typographical slips affects the validity of the paper's main theorems `(1.2)`, `(1.3)`,
`(1.6)`, `(1.7)`, `(2.2)`, or `(3.6)`.

---

### 1. Equation `(2.5)` (`main.tex:280–282`): Exponent signs in $[z;q]_{-n}$

- **Literal formula in `main.tex:281`**:
  $$[z;q]_{-n} = (q^{1/2} z^{1/2} - q^{-1/2} z^{-1/2})^{-1} \cdots (q^{n/2} z^{1/2} - q^{-n/2} z^{-1/2})^{-1}, \qquad n > 0.$$
- **Mathematical issue**: Writing positive shifts $q^{r/2}$ ($r = 1, \ldots, n$) instead of
  negative shifts $q^{-r/2}$ breaks the additive cocycle identity $[z;q]_{m+k} = [z;q]_m [q^m z;q]_k$
  for $m + k < 0$ and causes the integer shift relation `(2.3)` (`main.tex:274`) to fail:
  $[q^p u; q]_m [u; q]_n = [q^p u; q]_{n-p} [u; q]_{m+p}$.
- **Formalized counterexample**:
  `Papers.arxiv_2303_07350.symQPochhammerPaperNeg_not_shift_mul`
  (`Papers/arxiv_2303_07350/SymmetricQPochhammer.lean`) disproves `(2.3)` for the literal formula
  `symQPochhammerPaperNeg` at $m = 1, n = 0, p = 1$.
- **Corrected definition and verified identities**:
  $$[z;q]_{-n} = \prod_{r=1}^{n} (q^{-r/2} z^{1/2} - q^{r/2} z^{-1/2})^{-1} = [q^{-n} z; q]_n^{-1}, \qquad n > 0.$$
  Formalized as `Papers.arxiv_2303_07350.symQPochhammer` (`symQPochhammer_neg_natCast`), for
  which the full integer-indexed cocycle `symQPochhammer_add`, shift identity
  `symQPochhammer_shift_mul` (Eq. `(2.3)`), and reflection identity
  `symQPochhammer_reflect_mul` (Eq. `(2.4)`) hold unconditionally over $\mathbb{Z}$.

---

### 2. Equation `(2.17)` (`main.tex:388–390`) and `main.tex:446`: Numerator of $\varphi_p(\boldsymbol{u};\boldsymbol{v})$

- **Literal formula in `main.tex:389` (repeated in Eq. `(2.28)`, `main.tex:446`, omitting the off-diagonal products)**:
  $$\varphi_p(\boldsymbol{u};\boldsymbol{v}) = (-1)^p \frac{[tq;q]_{2p}}{[q;q]_p [q;q]_{p-1}} \prod_{j=2}^n \frac{[t u_j / v_1; q]_p}{[u_1 / u_j; q]_p} \prod_{b=2}^n \frac{[t u_1 / v_b; q]_p}{[v_b / v_1; q]_p}.$$
- **Mathematical issue**: Dividing the paper's own expressions for $C$ in `(2.22)` (`main.tex:415`)
  and $C'$ in `(2.27)` (`main.tex:442`) gives
  $$\frac{C}{C'} = -\frac{[tq;q]_{k_1} [t q^{1-p}; q]_{k_1}}{[q;q]_{k_1} [q^{1-p};q]_{p-1} [q;q]_{k_1-p}} \cdot \frac{[q;q]_{k_1-p} [q^{p+1};q]_{k_1-p}}{[tq;q]_{k_1-p} [t q^{p+1};q]_{k_1-p}} = (-1)^p \frac{[t q^{1-p}; q]_{2p}}{[q;q]_p [q;q]_{p-1}},$$
  with $[t q^{1-p}; q]_{2p}$ rather than $[tq;q]_{2p}$ in the numerator (for instance, at $n = 1$,
  $p = 1$, $k_1 = 1$, and $t = 1$, $\operatorname{V}_{(1)} \equiv 1$ has residue $0$ at $v_1 = u_1$,
  matching $[1;q]_2 = 0$, whereas $[q;q]_2 \neq 0$ for $q = 4$). Moreover, in Eq. `(2.28)`
  (`main.tex:446`) the off-diagonal products over $j \ge 2$ and $b \neq 1$ from the preceding line
  `main.tex:445` are accidentally omitted when writing the final line.
- **Formalized counterexample**:
  `Papers.arxiv_2303_07350.phiFactorPaper_not_lemmap2`
  (`Papers/arxiv_2303_07350/TrigonometricMixedAnalytic.lean`) disproves Lemma 2 / Eq. `(2.18)` for
  the literal prefactor `phiFactorPaper` (`[tq;q]_{2p}`) at $n = 1, p = 1, k = (1), q = 4, t = 9$.
- **Corrected definition and verified residue recursion**:
  `Papers.arxiv_2303_07350.phiFactor` (`Papers/arxiv_2303_07350/TrigonometricMixedResidues.lean`)
  uses $[t q^{1-p}; q]_{2p}$, and `Papers.arxiv_2303_07350.lemmap2_residue_v` and
  `Papers.arxiv_2303_07350.lemmap2_residue_u` (`Papers/arxiv_2303_07350/TrigonometricMixedAnalytic.lean`)
  establish Lemma 2 (Eqs. `(2.18)`–`(2.19)`) in full generality.

---

### 3. Equation `(3.1)` (`main.tex:479–484`): Stray outer $\prod_{i=1}^n$ in the first sum

- **Literal formula in `main.tex:479`**:
  $$\sum_{|\boldsymbol{k}|=K} \prod_{i=1}^n \prod_{\substack{i,j=1 \\ k_i \neq 0,\, k_j = 0}}^n \frac{x_i - x_j - \alpha}{x_i - x_j} \prod_{\substack{a,j=1 \\ k_j \neq 0}}^n \frac{x_j - y_a + \alpha}{x_j - y_a} - \sum_{|\boldsymbol{k}|=K} \prod_{\substack{a,b=1 \\ k_a = 0,\, k_b \neq 0}}^n \frac{y_a - y_b - \alpha}{y_a - y_b} \prod_{\substack{j,a=1 \\ k_a \neq 0}}^n \frac{x_j - y_a + \alpha}{x_j - y_a} = 0.$$
- **Mathematical issue**: The first sum contains a stray outer $\prod_{i=1}^n$ whose dummy index $i$
  is immediately rebound by $\prod_{i,j=1}^n$; interpreted literally as an $n$-fold product raising
  each inner product to the $n$-th power, `(3.1)` fails for $n \ge 2$ (and disagrees with
  $\mathcal{H}_1 = \mathcal{K}_1$ stated on `main.tex:492`).
- **Formalized counterexample**:
  `Papers.arxiv_2303_07350.ratScaledDiffHPaper_counterexample`
  (`Papers/arxiv_2303_07350/RationalKernelLimit.lean`) disproves `(3.1)` for the literal $n$-th-power
  reading `ratScaledDiffHPaper` at $n = 2, K = 1, x = (0, 2), y = (1, 4), \alpha = -1$.
- **Corrected definition and verified scaling limit**:
  Omitting the stray outer $\prod_{i=1}^n$ (`Papers.arxiv_2303_07350.ratScaledLHS` and
  `Papers.arxiv_2303_07350.ratScaledDiffH`), `tendsto_ratDiff_zero_limit` proves that the
  $\varepsilon \to 0$ scaling limit of `(1.3)` equals $\mathcal{H}_K$, `ratScaledDiffH_eq_zero`
  proves $\mathcal{H}_K = 0$ (`(3.1)`), and `ratScaledDiffH_one_eq`, `ratScaledDiffH_two_eq`
  (`(3.3)`), `ratScaledDiffH_eq_add_sum`, and `ratKernelDiffK_eq_zero_of_ratScaledDiffH` establish
  the full inductive recovery of `(3.2)`.

## Source & Attribution

- **Original work**: *"Hypergeometric identities related to Ruijsenaars systems"*
- **Authors**: N. Belousov, S. Derkachov, S. Kharchev, S. Khoroshkin
- **Copyright**: Copyright (c) 2024 N. Belousov, S. Derkachov, S. Kharchev, S. Khoroshkin (original
  work copyright retained by the authors)
- **Preprint**: `arXiv:2303.07350v3` — <https://arxiv.org/abs/2303.07350>
- **Published journal article**: *Journal of Algebra*, Volume 638, pp. 918–930 (2024), DOI:
  <https://doi.org/10.1016/j.jalgebra.2023.09.033>
- **Source license**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  summary: <https://creativecommons.org/licenses/by/4.0/>,
  legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>
- **Disclaimer of warranties (CC BY 4.0 Section 5)**: The original work is licensed under CC BY 4.0
  "as-is" and "as-available", without representations or warranties of any kind, whether express,
  implied, statutory, or otherwise (see <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Adaptation & modification notice (CC BY 4.0 Section 3(a))**: This directory (`Papers/arxiv_2303_07350/`)
  and root module (`Papers/arxiv_2303_07350/`) constitute an AI-generated Lean 4 adaptation in
  which all definitions, lemmas, corollaries, propositions, theorems, remarks, and scaling/specialization
  arguments of the source paper have been translated into machine-checked Lean 4 declarations and
  proofs. Three minor typographical errors in intermediate formulas of the source text are documented
  with machine-checked counterexamples and corrected statements in `## Formalization Notes`.
  Nothing in this adaptation implies endorsement by, or affiliation with, the original authors.
- **Repository code license**: Lean 4 source files in `Papers/arxiv_2303_07350/` and
  `Papers/arxiv_2303_07350/*.lean` are Copyright (c) 2026 the Formal Papers contributors, released under the
  Apache 2.0 license (subject to the CC BY 4.0 attribution terms above for the adapted mathematical
  work).

## Module Architecture

The formalization is organized into the root umbrella `Papers/arxiv_2303_07350/` and 18 submodules
inside `namespace Papers.arxiv_2303_07350`:

| Module | Description |
|:--- |:--- |
| `Combinatorics.lean` | Weak compositions `|\boldsymbol{k}| = K` (`(1.4)`), diagonal index sets $I_p, II_p$, involutive bijections $\phi_p, \psi_p$ (Lemma 1 Part 1), and support-fibred combinatorial decompositions (`(3.1)`–`(3.3)`). |
| `SymmetricQPochhammer.lean` | Symmetric $q$-Pochhammer symbol `[z;q]_n` (`(2.1)`, `(2.5)`), shift/reflection/inversion identities (`(2.3)`–`(2.4)`), modified theta function $\theta(z;p)$ (`(3.5)`), and elliptic Pochhammer symbol `(z;p,q)_k` (`(3.4)`). |
| `KernelIdentity.lean` | Odd Riemann three-term functions (`(1.1)`), Frobenius determinant formula, and the Kajihara–Noumi kernel function identity (`(1.2)`) with rational (`(3.2)`), trigonometric, and elliptic specializations. |
| `TrigonometricDefs.lean` | Standard (`(1.6)`) and symmetric (`(2.2)`) trigonometric hypergeometric sums, summands $\operatorname{U}_{\boldsymbol{k}}, \operatorname{V}_{\boldsymbol{k}}$ (`(2.7)`–`(2.8)`), numerator factorizations (`(2.11)`–`(2.15)`), involution $\tau$ (`(2.16)`), homogeneity, and vanishing on $u_i = t^{-1} v_i$ (`(2.33)`). |
| `TrigonometricDiag.lean` | Same-group diagonal residue cancellation (Lemma 1 Part 2, `(2.9)`–`(2.10)`) and regularity at $u_i = q^p u_j$ and $v_a = q^p v_b$ (Corollary 1). |
| `TrigonometricMixedResidues.lean` | Mixed-pole prefactor $\varphi_p(\boldsymbol{u};\boldsymbol{v})$ (`(2.17)`), reduced denominators, and algebraic quotient identities (`(2.20)`–`(2.27)`). |
| `TrigonometricMixedAnalytic.lean` | Analyticity and mixed-diagonal residue recursion for $\operatorname{V}_{\boldsymbol{k}}$ and $\operatorname{U}_{\boldsymbol{k}}$ (Lemma 2, `(2.18)`–`(2.19)`, `(2.28)`) and counterexample `phiFactorPaper_not_lemmap2`. |
| `AsymptoticZone.lean` | Asymptotic limit in the ordered zone $u_1 \ll \dots \ll u_n \ll v_n \ll \dots \ll v_1$ (Section 2, Eqs. `(2.31)`–`(2.32)`). |
| `TrigonometricIdentity.lean` | Main trigonometric hypergeometric identity `(1.6)` (`trigHypergeometricIdentity`) and symmetric form `(2.2)` (`symHypergeometricIdentity`) via strong induction, Liouville's theorem, and countable-complement density, plus explicit parameter non-vacuity. |
| `RationalIdentity.lean` | Rational $q \to 1$ limit of `(1.6)` and unconditional rational hypergeometric identity `(1.3)` (`rationalHypergeometricIdentity`), plus explicit parameter non-vacuity. |
| `RationalKernelLimit.lean` | Section 3 Comment 1 rational scaling limit $\varepsilon \to 0$ (`(3.1)` $\mathcal{H}_K = 0$), combinatorial expansion $\mathcal{H}_K = \sum_{r=1}^K \binom{K-1}{r-1} \mathcal{K}_r$ (`(3.3)`), inductive recovery of `(3.2)`, and counterexample `ratScaledDiffHPaper_counterexample`. |
| `TrigonometricInternalSum.lean` | Constancy of the internal compositional sum $C_{m,K}$ entering the $L \to +\infty$ trigonometric scaling limit. |
| `TrigonometricKernelLimit.lean` | Section 3 Comment 1 trigonometric scaling limit $q = e^L \to +\infty$ of `(2.2)` recovering the trigonometric Kajihara–Noumi kernel identity `(1.2)`. |
| `EllipticDefs.lean` | Section 3 Comment 2 elliptic hypergeometric sums `(3.6)`, involution/permutation symmetries, plane vanishing $u_i = t^{-1} v_i$, $p$-quasiperiodicity `(3.7)`, and holomorphic vanishing criterion `elliptic_vanish_of_quasiperiodic`. |
| `EllipticDiag.lean` | Elliptic same-group diagonal residue cancellation and analytic extension across $u_i = p^m q^s u_j$ and $v_a = p^m q^s v_b$. |
| `EllipticMixed.lean` | Elliptic mixed-pole prefactor `ellPhiFactor`, elliptic Lemma 2 residue recursion (`ell_lemmap2_residue_v`, `ell_lemmap2_residue_u`), and mixed-pole analytic extension. |
| `EllipticIdentity.lean` | Main elliptic hypergeometric identity `(3.6)` (`ellipticHypergeometricIdentity`) and explicit parameter non-vacuity (`exists_ellDenNeZero`). |
| `RuijsenaarsSingleTuple.lean` | Ruijsenaars single-tuple identity `(1.7)` in rational, trigonometric, and elliptic forms (`ruijsenaars_single_tuple_rational`, `ruijsenaars_single_tuple_trig`, `ruijsenaars_single_tuple_elliptic`) via principal specialization $v_a = t q u_a$ at $K = r$. |

## Paper-to-Lean Mapping

All Lean declarations below live in `namespace Papers.arxiv_2303_07350`.

| Paper item | Paper reference | Lean declarations |
|:--- |:--- |:--- |
| Section 1.1, Eq. `(1.1)` (Riemann three-term relation) | Eq. `(1.1)` | `IsRiemannOdd`, `IsRiemannOdd.map_zero`, `isRiemannOdd_id`, `isRiemannOdd_sin_mul`, `isRiemannOdd_oddTheta` |
| Section 1.1, Frobenius determinant & Eq. `(1.2)` (Kajihara–Noumi kernel identity) | Eq. `(1.2)` | `frobeniusMatrix`, `det_frobeniusMatrix`, `kernelSumLHS`, `kernelSumRHS`, `kajihara_noumi_kernel_identity`, `kajihara_noumi_kernel_identity_rational`, `kajihara_noumi_kernel_identity_trig`, `kajihara_noumi_kernel_identity_elliptic` |
| Section 1.1, Eq. `(1.3)` (Rational hypergeometric identity) | Eq. `(1.3)` | `ratTermLHS`, `ratTermRHS`, `ratSumLHS`, `ratSumRHS`, `RatDenNeZero`, `rationalHypergeometricIdentity`, `exists_ratDenNeZero` |
| Section 1.1, Eq. `(1.4)` (Weak compositions $|\boldsymbol{k}| = K$) | Eq. `(1.4)` | `weakCompositions`, `mem_weakCompositions`, `sum_weakCompositions_comp_perm` |
| Section 1.1, Eq. `(1.5)` ($q$-Pochhammer symbol $(z;q)_n$) | Eq. `(1.5)` | `TauCeti.qPochhammer`, `symQPochhammerNat_eq_qPochhammer`, `symQPochhammerNat_div_eq_qPochhammer_div` |
| Section 1.1, Eq. `(1.6)` (Main trigonometric hypergeometric identity) | Eq. `(1.6)` | `trigTermLHS`, `trigTermRHS`, `trigSumLHS`, `trigSumRHS`, `TrigDenNeZero`, `trigHypergeometricIdentity`, `exists_trigDenNeZero` |
| Section 1.2, Eq. `(1.7)` & specialization remark (Ruijsenaars single-tuple identity) | Eq. `(1.7)` | `ruijsenaarsSingleLHS`, `ruijsenaarsSingleRHS`, `ratSumLHS_principalSpec`, `trigSumLHS_principalSpec`, `ellSumU_principalSpec`, `ruijsenaars_single_tuple_rational`, `ruijsenaars_single_tuple_trig`, `ruijsenaars_single_tuple_elliptic` |
| Section 2, Remark ($q \to 1$ rational limit of `(1.6)`) | Sec. 2 opening | `tendsto_trigSumLHS_ratLimit`, `tendsto_trigSumRHS_ratLimit` |
| Section 2, Eq. `(2.1)` & `(2.5)` (Symmetric $q$-Pochhammer $[z;q]_n$) | Eqs. `(2.1)`, `(2.5)` | `symQPochhammerNat`, `symQPochhammer`, `symQPochhammer_neg_natCast`, `symQPochhammerPaperNeg_not_shift_mul` |
| Section 2, Eq. `(2.2)` (Symmetric trigonometric identity) | Eq. `(2.2)` | `symSumU`, `symSumV`, `symDiffW`, `SymDenNeZero`, `symSumU_eq_mul_trigSumLHS`, `symSumV_eq_mul_trigSumRHS`, `symHypergeometricIdentity`, `exists_symDenNeZero` |
| Section 2, Eqs. `(2.3)`–`(2.4)` (Shift & reflection of $[z;q]_m$) | Eqs. `(2.3)`–`(2.4)` | `symQPochhammerNat_shift_mul`, `symQPochhammerNat_reflect_mul`, `symQPochhammer_shift_mul`, `symQPochhammer_reflect_mul` |
| Section 2, Eqs. `(2.6)`–`(2.8)` & `(2.11)`–`(2.16)` (Summands $\operatorname{U}_{\boldsymbol{k}}, \operatorname{V}_{\boldsymbol{k}}$, numerators, involution $\tau$) | Eqs. `(2.6)`–`(2.8)`, `(2.11)`–`(2.16)` | `symTermU`, `symTermV`, `symNumU`, `symNumV`, `symNumU_one_eq_den`, `symNumU_eq_swapShift_of_mem_groupI`, `symSumU_inv_swap`, `trigSumLHS_inv_swap` |
| Section 2, Lemma 1 & Eqs. `(2.9)`–`(2.10)` (Bijections $\phi_p, \psi_p$ & diagonal residue cancellation) | Lemma 1, Eqs. `(2.9)`–`(2.10)` | `groupI`, `groupII`, `swapShift`, `phiEquiv`, `psiEquiv`, `lemmap1_residue_u`, `lemmap1_residue_v` |
| Section 2, Corollary 1 (Absence of same-group diagonal poles) | Corollary 1 | `corollaryp1_analyticAt_u`, `corollaryp1_analyticAt_v`, `corollaryp1_residue_u`, `corollaryp1_residue_v` |
| Section 2, Eq. `(2.17)` & Lemma 2, Eqs. `(2.18)`–`(2.28)` (Mixed-diagonal residue recursion) | Eq. `(2.17)`, Lemma 2, Eqs. `(2.18)`–`(2.28)` | `phiFactor`, `phiFactorStd`, `lemmap2_residue_v`, `lemmap2_residue_u`, `phiFactorPaper_not_lemmap2` |
| Section 2, Eqs. `(2.29)`–`(2.33)` & asymptotic zone (Inductive Liouville proof & vanishing) | Eqs. `(2.29)`–`(2.33)` | `residue_trigDiff_mixed`, `mixed_nonneg_order_of_res_zero`, `tendsto_symSumU_asymptotic`, `tendsto_symSumV_asymptotic`, `tendsto_symDiffW_asymptotic`, `symDiffW_eq_zero_of_eq_inv_mul` |
| Section 3, Comment 1, Eqs. `(3.1)`–`(3.3)` (Rational scaling limit $\varepsilon \to 0$) | Eqs. `(3.1)`–`(3.3)` | `ratScaledLHS`, `ratScaledRHS`, `ratScaledDiffH`, `ratKernelDiffK`, `tendsto_ratDiff_zero_limit`, `ratScaledDiffH_eq_zero`, `ratScaledDiffH_one_eq`, `ratScaledDiffH_two_eq`, `ratScaledDiffH_eq_add_sum`, `ratKernelDiffK_eq_zero_of_ratScaledDiffH`, `ratScaledDiffHPaper_counterexample` |
| Section 3, Comment 1, trigonometric kernel limit ($q = e^L \to +\infty$) | Sec. 3, Comment 1 | `trigInternalSum`, `trigInternalSum_eq_of_injective`, `tendsto_symSumU_trigKernelLimit`, `tendsto_symSumV_trigKernelLimit`, `tendsto_symDiff_trigKernelLimit`, `trigKernelDiff_eq_zero_of_symHypergeometric` |
| Section 3, Comment 2, Eqs. `(3.4)`–`(3.5)` ($\theta(z;p)$ & $(z;p,q)_k$) | Eqs. `(3.4)`–`(3.5)` | `TauCeti.qTheta`, `qTheta_inv`, `qTheta_eq_zero_iff`, `ellipticQPochhammer`, `ellipticQPochhammer_inv`, `ellipticQPochhammer_shift_mul`, `ellipticQPochhammer_ratio_reflect` |
| Section 3, Comment 2, Eqs. `(3.6)`–`(3.7)` (Elliptic hypergeometric identity & $p$-quasiperiodicity) | Eqs. `(3.6)`–`(3.7)` | `ellTermU`, `ellTermV`, `ellSumU`, `ellSumV`, `ellDiffW`, `ellDiffW_zpow_p_u`, `ellDiffW_zpow_p_v`, `elliptic_vanish_of_quasiperiodic`, `ell_lemmap1_residue_u`, `ell_lemmap1_residue_v`, `ell_lemmap2_residue_v`, `ell_lemmap2_residue_u`, `EllDenNeZero`, `ellipticHypergeometricIdentity`, `exists_ellDenNeZero` |
