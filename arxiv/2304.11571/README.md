# Some $m$-Fold Symmetric Bi-Univalent Function Classes and Their Associated Taylor-Maclaurin Coefficient Bounds

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2304.11571v4` by Hari Mohan Srivastava, Pishtiwan Othman Sabir,
Sevtap Sümer Eker, Abbas Kareem Wanas, Pshtiwan Othman Mohammed, Nejmeddine Chorfi, and Dumitru
Baleanu.

## Source & Attribution

- **Title**: *Some $m$-Fold Symmetric Bi-Univalent Function Classes and Their Associated Taylor-Maclaurin Coefficient Bounds*
- **Authors / Creators**: Hari Mohan Srivastava, Pishtiwan Othman Sabir, Sevtap Sümer Eker, Abbas Kareem Wanas, Pshtiwan Othman Mohammed, Nejmeddine Chorfi, and Dumitru Baleanu
- **Source**: `arXiv:2304.11571v4` (`math.CV`, submitted 2023-04-23), https://arxiv.org/abs/2304.11571
- **Copyright**: Copyright © 2023 Hari Mohan Srivastava, Pishtiwan Othman Sabir, Sevtap Sümer Eker, Abbas Kareem Wanas, Pshtiwan Othman Mohammed, Nejmeddine Chorfi, and Dumitru Baleanu
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Pursuant to Section 5 of `CC BY 4.0` (*Disclaimer of Warranties and Limitation of Liability*), the licensed source work and this adaptation are provided "as-is" and "as-available", without warranties or representations of any kind.
- **Modification / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2304_11571/` and `Papers/arxiv_2304_11571/*.lean`) together with `README.md` (`## Formalization Notes`) constitute an AI-generated formalization adapted and modified from the source preprint `arXiv:2304.11571v4`.
- **Non-Endorsement Notice**: Nothing in this adaptation constitutes or implies permission, attribution, or endorsement by the original authors or licensors.

## Mathematical Scope

This formalization covers all mathematical definitions, Lemma 1, Theorems 1 and 2, Corollaries 1–9,
and the parameter reductions and coefficient-bound comparisons in Remarks 1–11 of
`arXiv:2304.11571v4`. Every declaration is proved on holomorphic functions over the open unit disc
$\mathbb{U} = \{z \in \mathbb{C} : |z| < 1\}$ (`Metric.ball (0 : ℂ) 1`) in Lean 4 with standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), with no `sorry`s and no megatheorem axioms.

Two statement discrepancies in Section 2 and Section 4 of `arXiv:2304.11571v4` are resolved with
explicit unit-disc counterexamples and repaired theorems under `## Formalization Notes` below
(and `Papers.arxiv_2304_11571.not_isInThetaBiUnivalent_of_one_le` confirms that
$\Theta_{\Sigma_m}(\tau, \lambda, \gamma, \delta; \beta)$ is empty outside the standing range
$\beta < 1$).

Note that the narrative engineering remarks in the abstract and Section 1 consist of informal background motivation rather than mathematical definitions or theorem statements.

## Formalization Notes

All source citations below refer to `main.tex` (`arXiv:2304.11571v4`):

1. **Non-vanishing denominator condition in Theorem 1 (`(2.3)`, `main.tex:284-286`), proof step
   `(2.19)` $\to$ `(2.20)` (`main.tex:403-411`), and Corollary 5 (`main.tex:815-817`)**:
   Section 2 assumes $\lambda \ge 0$, $0 \le \gamma \le 1$, $0 < \alpha \le 1$,
   $\tau \in \mathbb{C} \setminus \{0\}$, $\delta \in \mathbb{N}_0$, and $m \in \mathbb{N}$
   (`main.tex:253-255`). Rearranging equation `(2.19)` yields
   $$(\delta + 1)\Bigl[\tau\alpha(\delta + 2)(m + 1)\Phi_1(\lambda, \gamma, m) + 2(1 - \alpha)(\delta + 1)\Phi_2(\lambda, \gamma, m)\Bigr] a_{m+1}^2 = 2\tau^2\alpha^2(p_{2m} + q_{2m}).$$
   Passing from `(2.19)` to `(2.20)` and `(2.3)` divides by the bracketed denominator factor
   `Papers.arxiv_2304_11571.qDenom m τ lam gam δ α` (respectively
   `Papers.arxiv_2304_11571.qDenomOne τ lam gam δ α` at $m = 1$ in Corollary 5). Whenever
   $0 < \alpha < 1$, choosing the nonzero negative real parameter
   $$\tau = -\frac{2(1 - \alpha)(\delta + 1)\Phi_2(\lambda, \gamma, m)}{\alpha(\delta + 2)(m + 1)\Phi_1(\lambda, \gamma, m)} \in \mathbb{C} \setminus \{0\}$$
   satisfies all standing hypotheses while making `qDenom` vanish on nontrivial members of
   $\mathcal{Q}_{\Sigma_m}(\tau, \lambda, \gamma, \delta; \alpha)$ with $a_{m+1} \ne 0$:
   - *Counterexamples and refutations (`Papers/arxiv_2304_11571/ArgumentCorollaries.lean`)*:
     `Papers.arxiv_2304_11571.exists_resonant_nontrivial_isInQBiUnivalent` constructs such
     resonant nontrivial members across all $m \ge 1$, $\lambda \ge 0$, $\gamma \ge 0$,
     $\delta \in \mathbb{N}_0$, and $0 < \alpha < 1$. Concretely, at $m = 1$, $\tau = -1/2$,
     $\lambda = \gamma = \delta = 0$, $\alpha = 1/2$, the bi-univalent Möbius map
     $f(z) = \frac{z}{1 - z / 10}$ (with $f^{-1}(w) = \frac{w}{1 + w / 10}$,
     `Papers.arxiv_2304_11571.qResonantCounterexample`) satisfies
     `Papers.arxiv_2304_11571.isInQBiUnivalent_qResonantCounterexample`,
     `Papers.arxiv_2304_11571.qDenom_qResonantCounterexample_eq_zero`, and $a_2 = 1/10 \ne 0$
     (`Papers.arxiv_2304_11571.taylorCoeffZero_qResonantCounterexample_two`), refuting the
     unguarded quotient inequality in
     `Papers.arxiv_2304_11571.not_unguarded_bound_qResonantCounterexample`,
     `Papers.arxiv_2304_11571.not_unguarded_one_bound_qResonantCounterexample`,
     `Papers.arxiv_2304_11571.not_forall_unguarded_add_one_bound`, and
     `Papers.arxiv_2304_11571.not_forall_unguarded_one_two_bound`.
   - *Repaired statements (`Papers/arxiv_2304_11571/ArgumentClass.lean`,
     `Papers/arxiv_2304_11571/ArgumentCorollaries.lean`)*:
     `Papers.arxiv_2304_11571.norm_taylorCoeffZero_add_one_le_of_isInQBiUnivalent` and
     `Papers.arxiv_2304_11571.norm_taylorCoeffZero_two_le_of_isInQBiUnivalent_one` require
     `qDenom ≠ 0` (respectively `qDenomOne ≠ 0`), paired with the unconditional cleared-denominator
     inequalities `Papers.arxiv_2304_11571.norm_taylorCoeffZero_add_one_mul_sqrt_qDenom_le` and
     `Papers.arxiv_2304_11571.norm_taylorCoeffZero_two_mul_sqrt_qDenomOne_le`, the automatic
     non-vanishing criterion `Papers.arxiv_2304_11571.qDenom_ne_zero_of_re_nonneg_or_im_ne_zero_or_eq_one`
     (whenever $\mathrm{Re}(\tau) \ge 0$, $\mathrm{Im}(\tau) \ne 0$, or $\alpha = 1$), and the
     unconditional companion bound
     `Papers.arxiv_2304_11571.norm_taylorCoeffZero_add_one_le_unconditional_of_isInQBiUnivalent`
     ($|a_{m+1}| \le \frac{2|\tau|\alpha}{(\delta + 1)\sqrt{\Phi_2(\lambda, \gamma, m)}}$ from `(2.13)`).
2. **Leading numerator factor of $4$ in Theorem 1 (`(2.4)`, `main.tex:291-293`), `(2.22)`
   (`main.tex:429-431`), and Corollary 5 `|a_3|` (`main.tex:821-823`)**:
   Subtracting `(2.16)` from `(2.14)` yields equation `(2.21)`:
   $$\frac{\Phi_1(\lambda, \gamma, m)(\delta + 1)(\delta + 2)}{\tau} a_{2m+1} - \frac{\Phi_1(\lambda, \gamma, m)(\delta + 1)(\delta + 2)(m + 1)}{2\tau} a_{m+1}^2 = \alpha(p_{2m} - q_{2m}),$$
   where $p_m = -q_m$ cancels $p_m^2 - q_m^2$. Solving `(2.21)` for $a_{2m+1}$ divides by
   $(\delta + 1)(\delta + 2)\Phi_1(\lambda, \gamma, m) / \tau$ (not $2\tau$), yielding first term
   $\frac{\tau\alpha(p_{2m} - q_{2m})}{(\delta + 1)(\delta + 2)\Phi_1(\lambda, \gamma, m)}$ and
   leading bound numerator $4|\tau|\alpha$ rather than $2|\tau|\alpha$:
   $$|a_{2m+1}| \le \frac{4|\tau|\alpha}{(\delta + 1)(\delta + 2)\Phi_1(\lambda, \gamma, m)} + \frac{2|\tau|^2\alpha^2(m + 1)}{(\delta + 1)^2\Phi_2(\lambda, \gamma, m)}.$$
   At $\delta = 0$, $(\delta + 1)(\delta + 2) = 2$, so $4 / 2 = 2$ recovers the $\delta = 0$
   literature bounds cited in Remark 2 (`Eker [A22, Theorem 1]`; `Srivastava et al. [A15, Theorem 2]`)
   and Remark 8 (`Frasin and Aouf [A23, Theorem 2.2]`; `Srivastava, Mishra, and Gochhayat [A6, Theorem 1]`:
   $|a_3| \le \frac{2\alpha}{3} + \alpha^2$), whereas numerator $2|\tau|\alpha$ specialized at
   $\delta = \gamma = 0$, $\lambda = \tau = 1$, $m = 1$ gives $\frac{\alpha}{3} + \alpha^2$.
   - *Counterexample and refutations (`Papers/arxiv_2304_11571/ArgumentCorollaries.lean`)*:
     At $m = 1$, $\tau = 1$, $\lambda = \gamma = \delta = 0$, $\alpha = 1/8$, the odd bi-univalent
     function $f(z) = z \bigl(1 - \frac{19}{50} z^2\bigr)^{-1/2}$ (with inverse
     $f^{-1}(w) = w \bigl(1 + \frac{19}{50} w^2\bigr)^{-1/2}$,
     `Papers.arxiv_2304_11571.qThirdCoeffCounterexample`) satisfies
     `Papers.arxiv_2304_11571.isInQBiUnivalent_qThirdCoeffCounterexample` with
     $a_3 = 19/100 = 0.19$
     (`Papers.arxiv_2304_11571.taylorCoeffZero_qThirdCoeffCounterexample_three`), whereas the
     unadjusted formula with leading numerator $2|\tau|\alpha$ evaluates to
     $\frac{1}{8} + \frac{1}{16} = \frac{3}{16} = 0.1875 < 0.19$
     (`Papers.arxiv_2304_11571.not_unadjusted_bound_qThirdCoeffCounterexample`,
     `Papers.arxiv_2304_11571.not_unadjusted_one_three_bound_qThirdCoeffCounterexample`,
     `Papers.arxiv_2304_11571.not_forall_unadjusted_two_mul_add_one_bound`, and
     `Papers.arxiv_2304_11571.not_forall_unadjusted_one_three_bound`).
   - *Repaired statements (`Papers/arxiv_2304_11571/ArgumentClass.lean`,
     `Papers/arxiv_2304_11571/ArgumentCorollaries.lean`)*:
     `Papers.arxiv_2304_11571.taylorCoeffZero_two_mul_add_one_eq_of_cpow`,
     `Papers.arxiv_2304_11571.norm_taylorCoeffZero_two_mul_add_one_le_of_isInQBiUnivalent`, and
     `Papers.arxiv_2304_11571.norm_taylorCoeffZero_three_le_of_isInQBiUnivalent_one` establish
     the repaired identity and bounds with leading numerator $4|\tau|\alpha$.

## Section-to-Module Mapping

| Source section (`arXiv:2304.11571v4`) | Lean module | Main formalized results |
| :--- | :--- | :--- |
| Section 1 (`(1.1)`–`(1.7)`, examples) | `PaperLib.Analysis.BiUnivalent` (`Basic`, `Symmetry`, `MFold`) | Classes $\mathcal{A}$, $\mathcal{S}$, $\mathcal{P}$, $\Sigma$, $\mathcal{A}_m$, $\mathcal{S}_m$, $\mathcal{P}_m$, $\Sigma_m$; Koebe $1/4$ inverse identities; inverse Taylor coefficients `(1.3)` and `(1.7)` up to order $3m + 1$; root-pullback $(F(z^m))^{1/m}$ (`(1.4)`); classical $1$-fold and $m$-fold bi-univalent families; Koebe non-bi-univalence |
| Section 1 (Ruscheweyh operators, Lemma 1) | `Papers.arxiv_2304_11571.Ruscheweyh` | Strict real-part characterization of $\mathcal{P}$ (`isNormalizedCaratheodory_iff_re_pos`); Lemma 1 (`norm_taylorCoeffZero_le_two_of_isNormalizedCaratheodory`); classical and $m$-fold Ruscheweyh operators (`mFoldRuscheweyhOp`, `isMFoldSymmetricAnalytic_mFoldRuscheweyhOp`, `hasSum_mFoldRuscheweyhOp_gamma`); $\Phi_1, \Phi_2$; linear differential operator `ruscheweyhLinearComb` and Taylor coefficients |
| Section 2 (`(2.1)`–`(2.22)`, Theorem 1) | `Papers.arxiv_2304_11571.ArgumentClass` | Open sector `InOpenSector`; class `IsInQBiUnivalent`; punctured-disc quotient characterization `isInQBiUnivalent_iff_div_punctured`; Carathéodory power representation; Theorem 1 (`norm_taylorCoeffZero_add_one_le_of_isInQBiUnivalent`, `norm_taylorCoeffZero_add_one_mul_sqrt_qDenom_le`, `norm_taylorCoeffZero_add_one_le_unconditional_of_isInQBiUnivalent`, `norm_taylorCoeffZero_two_mul_add_one_le_of_isInQBiUnivalent`, and automatic denominator non-vanishing for $\mathrm{Re}(\tau) \ge 0$, $\mathrm{Im}(\tau) \ne 0$, or $\alpha = 1$) |
| Section 2 (counterexamples & witnesses) & Section 4 (Corollary 5, Remarks 1, 2, 7, 8) | `Papers.arxiv_2304_11571.ArgumentCorollaries` | Unit-disc counterexamples `qResonantCounterexample` and `qThirdCoeffCounterexample`; quantified refutations `not_forall_unguarded_add_one_bound`, `not_forall_unguarded_one_two_bound`, `not_forall_unadjusted_two_mul_add_one_bound`, and `not_forall_unadjusted_one_three_bound`; general resonant-denominator witness `exists_resonant_nontrivial_isInQBiUnivalent`; nontrivial inhabitation across all parameters (`exists_nontrivial_isInQBiUnivalent`, `exists_nontrivial_isInQBiUnivalent_of_re_nonneg_or_im_ne_zero_or_eq_one`); proper-subclass separation `not_isInQBiUnivalent_mFoldBinomialFun_two_one`; Corollary 5 (`norm_taylorCoeffZero_two_le_of_isInQBiUnivalent_one`, `norm_taylorCoeffZero_two_mul_sqrt_qDenomOne_le`, `norm_taylorCoeffZero_three_le_of_isInQBiUnivalent_one`) and $\delta = 0$ and $\tau = 1$ literature specializations |
| Section 3 & Section 4 (`(3.1)`–`(3.20)`, Theorem 2, Corollaries 1–4 & 6–9, Remarks 1, 3–7, 9–11) | `Papers.arxiv_2304_11571.RealPartClass` | Class `IsInThetaBiUnivalent` and punctured-disc quotient equivalence `isInThetaBiUnivalent_iff_div_punctured`; Carathéodory affine representation `thetaCaratheodory`; Theorem 2 (`norm_taylorCoeffZero_add_one_le_of_isInThetaBiUnivalent`, `norm_taylorCoeffZero_two_mul_add_one_le_of_isInThetaBiUnivalent`); all 16 bounds of Corollaries 1–4 and 6–9; class-reduction equivalences and strict bound-improvement inequalities across Remarks 1, 3–7, and 9–11; Möbius witness `isInThetaBiUnivalent_biUnivalentGeom_one` and non-vacuity `exists_nontrivial_isInThetaBiUnivalent` |
| Root package module | `Papers.arxiv_2304_11571` | Re-exports all modules for `arXiv:2304.11571v4` |
