# Hankel Determinant for a General Subclass of $m$-Fold Symmetric Bi-Univalent Functions Defined by Ruscheweyh Operators

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of `arXiv:2304.11695v2` (`Hankel-Sabir-etal-2023.tex`), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The following minor typographical discrepancies appear in the compiled LaTeX source `Hankel-Sabir-etal-2023.tex` (`arXiv:2304.11695v2`). None of them affect the validity of the main theorem (Theorem 2.1) or its specialization chain.

### 1. Lemma 1.1, eq. (1.9) (`Hankel-Sabir-etal-2023.tex:252`)

- **Printed statement**: For $h(z) = 1 + \sum_{k=1}^\infty h_k z^k \in \mathcal{P}$,
  $$|h_2 - h_1^2/2| \le 2 - |h_2|^2/2.$$
- **Note**: The right-hand side prints $|h_2|^2/2$ in place of $|h_1|^2/2$ (cf. Duren, *Univalent Functions*, 1983). For the Carathéodory function $h(z) = \frac{1 + z^2}{1 - z^2} \in \mathcal{P}$, one has $h_1 = 0$ and $h_2 = 2$, giving $|h_2 - h_1^2/2| = 2 > 0 = 2 - |h_2|^2/2$.
- **Formalization**:
  - Amended inequality $|h_2 - h_1^2/2| \le 2 - |h_1|^2/2$: `Papers.arxiv_2304_11695.norm_taylorCoeffZero_two_sub_half_sq_le` (`Papers/arxiv_2304_11695/Caratheodory.lean`).
  - Explicit counterexample to the printed right-hand side: `Papers.arxiv_2304_11695.exists_isNormalizedCaratheodory_violating_lem1_1_print` (`Papers/arxiv_2304_11695/Caratheodory.lean`).

### 2. Lemma 1.2, eqs. (1.10)–(1.11) (`Hankel-Sabir-etal-2023.tex:256-268`)

- **Printed statement**: For every $h \in \mathcal{P}$, there exist $x, z$ with $|x| \le 1$ and $|z| \le 1$ such that
  $$2 h_2 = h_1^2 + x(4 - h_1^2), \qquad 4 h_3 = h_1^3 + 2(4 - h_1^2) h_1 x - h_1(4 - h_1^2) x^2 + 2(4 - h_1^2)(1 - |x|^2) z.$$
- **Note**: Without first rotating $h(z) \mapsto h(e^{i\theta} z)$ so that $h_1 \in [0, 2]$ (as the proof of Theorem 2.1 subsequently performs on line 449 by setting $p_m = \rho \in [0, 2]$), the general Grenander–Szegő / Libera–Złotkiewicz formulas carry $|h_1|^2$ and $\overline{h_1}$ rather than $h_1^2$ and $h_1$. For the extremal Carathéodory function $h(z) = \frac{1 + z^2}{1 - \frac{i}{2}z - z^2} \in \mathcal{P}$, one has $h_1 = i/2$, $h_2 = 7/4$, and $h_3 = 11i/8$, which uniquely forces $x = 15/17$ and $z = 15i/8$ ($|z| = 15/8 > 1$) in the unrotated equations.
- **Formalization**:
  - General complex identity (with $|h_1|^2$ and $\overline{h_1}$): `Papers.arxiv_2304_11695.exists_coeff_two_three_general_of_isNormalizedCaratheodory` (`Papers/arxiv_2304_11695/Caratheodory.lean`).
  - Rotationally aligned identity ($\operatorname{Im}(h_1) = 0$): `Papers.arxiv_2304_11695.exists_coeff_two_three_of_isNormalizedCaratheodory_of_im_zero` (`Papers/arxiv_2304_11695/Caratheodory.lean`).
  - Counterexample without $\operatorname{Im}(h_1) = 0$: `Papers.arxiv_2304_11695.exists_isNormalizedCaratheodory_violating_lem1_2_unrotated` (`Papers/arxiv_2304_11695/Caratheodory.lean`).

### 3. Corollary 2.3, second branch (`Hankel-Sabir-etal-2023.tex:782`)

- **Printed statement**: For $\beta \in [\epsilon, 1)$,
  $$|a_2 a_4 - a_3^2| \le \frac{2(1 - \beta)^2}{(2\lambda + 1)^2} \left[ 4 - \frac{[\eta_2(1 - \beta) + 3\eta_3 - 2\eta_4]^2}{\eta_4 [8\eta_1(1 - \beta)^2 - 2\eta_2(1 - \beta) - 4\eta_3 + 2\eta_4]} \right].$$
- **Note**: Substituting $\gamma = 0$ into Corollary 2.2 (line 751) gives
  $$\frac{(1 - \beta)^2}{(2\lambda + 1)^2} \left[ 4 - \frac{2[\eta_2(1 - \beta) + 3\eta_3 - 2\eta_4]^2}{\eta_4 [8\eta_1(1 - \beta)^2 - 2\eta_2(1 - \beta) - 4\eta_3 + 2\eta_4]} \right] = \frac{2(1 - \beta)^2}{(2\lambda + 1)^2} \left[ 2 - \frac{[\eta_2(1 - \beta) + 3\eta_3 - 2\eta_4]^2}{\eta_4 [8\eta_1(1 - \beta)^2 - 2\eta_2(1 - \beta) - 4\eta_3 + 2\eta_4]} \right].$$
  When factoring out $2$ into the leading prefactor $\frac{2(1 - \beta)^2}{(2\lambda + 1)^2}$, the leading term `4` inside the bracket was left unchanged instead of becoming `2` (at $\lambda = 1$, the repaired expression `2 - ...` reduces to Corollary 2.4 on line 813). Because $\frac{4(1 - \beta)^2}{(2\lambda + 1)^2} > 0$, the printed inequality remains valid as a strictly looser upper bound.
- **Formalization**:
  - Repaired sharp bound (`2 - ...`): `Papers.arxiv_2304_11695.norm_hankelDet_two_two_le_of_isLambdaBiUnivalent` (`Papers/arxiv_2304_11695/Corollaries.lean`).
  - Strict slack comparison and printed bound (`4 - ...`): `Papers.arxiv_2304_11695.cor2_3Branch2_lt_printed` and `Papers.arxiv_2304_11695.norm_hankelDet_two_two_le_of_isLambdaBiUnivalent_printed` (`Papers/arxiv_2304_11695/Corollaries.lean`).

## Source & Attribution

- **Title**: *Hankel determinant for a general subclass of m-fold symmetric bi-univalent functions defined by Ruscheweyh operator*
- **Author(s)**: Pishtiwan Othman Sabir, Ravi P. Agarwal, Shabaz Jalil MohammedFaeq, Pshtiwan Othman Mohammed, Nejmeddine Chorfi, Thabet Abdeljawad
- **Copyright**: Copyright © 2023 Pishtiwan Othman Sabir, Ravi P. Agarwal, Shabaz Jalil MohammedFaeq, Pshtiwan Othman Mohammed, Nejmeddine Chorfi, Thabet Abdeljawad (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11695 (`arXiv:2304.11695v2`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all definitions, preliminary lemmas, main theorem, and corollaries of `arXiv:2304.11695v2` under standard Lean axioms:

- **Carathéodory coefficient estimates and $m$-fold root extraction** (`Papers/arxiv_2304_11695/Caratheodory.lean`):
  - Carathéodory's inequality $|h_k| \le 2$ ($k \ge 1$) and the Carathéodory–Toeplitz bound $|h_2 - h_1^2/2| \le 2 - |h_1|^2/2$ for $h \in \mathcal{P}$ (Lemma 1.1, eqs. (1.8)–(1.9)), together with a counterexample to the printed right-hand side $2 - |h_2|^2/2$ (see `## Formalization Notes`).
  - Grenander–Szegő / Libera–Złotkiewicz representations for $h_2$ and $h_3$ when $\operatorname{Im}(h_1) = 0$ (Lemma 1.2, eqs. (1.10)–(1.11)), together with a counterexample showing the necessity of rotational alignment $\operatorname{Im}(h_1) = 0$ (see `## Formalization Notes`).
  - $m$-th root extraction $h(z) = \tilde{h}(z^m)$ relating $m$-fold symmetric Carathéodory functions $\mathcal{P}_m$ to $\mathcal{P}$ (eq. (1.6)).
- **$m$-fold symmetric bi-univalent functions and Hankel determinants** (`Papers/arxiv_2304_11695/BiUnivalent.lean`):
  - Stated directly on the canonical carriers `Complex.IsMFoldBiUnivalent` ($\Sigma_m$, eqs. (1.3) and (1.7)) and `Complex.taylorHankelDet` (eq. (1.4)), together with evaluation of $H_{2,2}(f) = a_2 a_4 - a_3^2$ (`taylorHankelDet_two_two`) and invariance of $|a_{m+1} a_{3m+1} - a_{2m+1}^2|$ under rotational conjugation $z \mapsto e^{-i\theta} f(e^{i\theta} z)$ (`isMFoldBiUnivalent_rotateConj`, `norm_hankelDet_mFold_rotateConj`).
- **$m$-fold Ruscheweyh operator and subclass $\Xi_{\Sigma_m}(\lambda, \gamma; \beta)$** (`Papers/arxiv_2304_11695/RuscheweyhSubclass.lean`):
  - The $m$-fold Ruscheweyh derivative operator $\mathcal{R}^\gamma$, the differential combination $(1 - \lambda) \frac{\mathcal{R}^\gamma f(z)}{z} + \lambda (\mathcal{R}^\gamma f(z))'$, Definition 2.1 of $\Xi_{\Sigma_m}(\lambda, \gamma; \beta)$ (`IsRuscheweyhMFoldBiUnivalent`), non-vacuity via both the identity map (`isRuscheweyhMFoldBiUnivalent_id`) and non-identity $m$-fold binomial functions (`exists_isRuscheweyhMFoldBiUnivalent_ne_id`), rotational invariance, realization via $p, q \in \mathcal{P}_m$ (eqs. (2.7)–(2.8)), and the exact expansion of $a_{m+1} a_{3m+1} - a_{2m+1}^2$ (eqs. (2.11)–(2.21)).
- **Main second Hankel determinant bound** (`Papers/arxiv_2304_11695/MainBounds.lean`):
  - Structural constants $\omega_1, \dots, \omega_4$ (eqs. (2.3)–(2.6)), threshold $\tau$, coefficient bounds $F_1, \dots, F_4$, bivariate maximization $F(\mu_1, \mu_2) \le F(1, 1) = K(\rho)$ on $[0, 1]^2$, quartic maximization of $K(\rho)$ on $[0, 2]$, and **Theorem 2.1** (`norm_hankelDet_mFold_le_of_isRuscheweyhMFoldBiUnivalent`).
- **Parameter specializations** (`Papers/arxiv_2304_11695/Corollaries.lean`):
  - **Corollary 2.1** (`norm_hankelDet_mFold_le_of_isMFoldBiUnivalentOrder`, $\lambda = 1, \gamma = 0$).
  - **Corollary 2.2** (`norm_hankelDet_two_two_le_of_isRuscheweyhBiUnivalent`, $m = 1$).
  - **Corollary 2.3** (`norm_hankelDet_two_two_le_of_isLambdaBiUnivalent` and `norm_hankelDet_two_two_le_of_isLambdaBiUnivalent_printed`, $m = 1, \gamma = 0$; see `## Formalization Notes`).
  - **Corollary 2.4** (`norm_hankelDet_two_two_le_of_isBiUnivalentOrder`, $m = 1, \gamma = 0, \lambda = 1$).

## Module Map

| File | Primary declarations | Source correspondence |
|:--- |:--- |:--- |
| `Papers/arxiv_2304_11695/` | Umbrella re-export | Full paper `arXiv:2304.11695v2` |
| `Papers/arxiv_2304_11695/Caratheodory.lean` | `norm_taylorCoeffZero_le_two_of_isNormalizedCaratheodory`, `norm_taylorCoeffZero_two_sub_half_sq_le`, `exists_coeff_two_three_of_isNormalizedCaratheodory_of_im_zero`, `exists_reduced_isNormalizedCaratheodory` | Section 1, eqs. (1.2), (1.6), Lemmas 1.1–1.2 |
| `Papers/arxiv_2304_11695/BiUnivalent.lean` | `taylorHankelDet_two_two`, `rotateConj`, `isMFoldBiUnivalent_rotateConj`, `norm_hankelDet_mFold_rotateConj` | Section 1, eqs. (1.3)–(1.5), (1.7) |
| `Papers/arxiv_2304_11695/RuscheweyhSubclass.lean` | `mFoldRuscheweyhOp`, `ruscheweyhCombOp`, `IsRuscheweyhMFoldBiUnivalent`, `exists_isRuscheweyhMFoldBiUnivalent_ne_id`, `hankelDet_mFold_eq_of_caratheodory_pair` | Section 1 (L236), Section 2, Definition 2.1, eqs. (2.1)–(2.2), (2.7)–(2.21) |
| `Papers/arxiv_2304_11695/MainBounds.lean` | `omega1`–`omega4`, `tauThreshold`, `thm2_1Branch1`, `thm2_1Branch2`, `norm_hankelDet_mFold_le_of_isRuscheweyhMFoldBiUnivalent` | Section 2, eqs. (2.3)–(2.6), (2.22)–(2.26), Theorem 2.1 |
| `Papers/arxiv_2304_11695/Corollaries.lean` | `norm_hankelDet_mFold_le_of_isMFoldBiUnivalentOrder`, `norm_hankelDet_two_two_le_of_isRuscheweyhBiUnivalent`, `norm_hankelDet_two_two_le_of_isLambdaBiUnivalent`, `norm_hankelDet_two_two_le_of_isBiUnivalentOrder` | Section 2, Corollaries 2.1–2.4 |
