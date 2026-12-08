# Lean 4 Formalization of `arXiv:2307.14365`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

This file documents mathematical discrepancies encountered in the source paper
Sanju Mandal and Molla Basir Ahamed, *Second Hankel determinant of logarithmic
coefficients of inverse functions in certain classes of univalent functions*,
`arXiv:2307.14365` (`main.tex`).

### 1. Theorem 3.1 (`\label{th-3.1}`, `main.tex:531-535`): Proposed Extremal Function for $\mathcal{S}^*(1/2)$

### Source statement

At the end of the proof of Theorem 3.1 (`\label{th-3.1}`, `main.tex:531-535`),
the paper proposes to establish sharpness of the bound
$|H_{2,1}(F_{f^{-1}}/2)| \le 19/288$ on $\mathcal{S}^*(1/2)$ by considering
the function $f \in \mathcal{A}$ defined by

$$\frac{z f'(z)}{f(z)} = \frac{1}{1 - \beta z^2}, \qquad z \in \mathbb{D},$$

with $\beta = \sqrt{19}/(3\sqrt{2})$ (which yields Taylor coefficients
$a_2 = a_4 = 0$ and $a_3 = \beta/2$, and formal determinant value
$|-12 a_3^2 / 48| = \beta^2 / 16 = 19/288$).

### Note

Since $\beta^2 = 19/18 > 1$, we have $\beta > 1$. Consequently:

1. The right-hand side $1/(1 - \beta z^2)$ has a pole at
   $z_0 = \beta^{-1/2} = (18/19)^{1/4} \in \mathbb{D}$, so no function
   $f \in \mathcal{S}^*(1/2)$ (nor any analytic function on $\mathbb{D}$ whose
   normalized logarithmic derivative $z f'(z)/f(z)$ extends holomorphically to
   $\mathbb{D}$) can satisfy $z f'(z)/f(z) = 1/(1 - \beta z^2)$ on
   $\mathbb{D} \setminus \{0\}$.
2. Moreover, where $1 - \beta z^2 \neq 0$, its real part fails to stay above
   $1/2$ (and in fact becomes negative, e.g., at $z_1 = 99/100 \in \mathbb{D}$).

### Formal disproof and repaired sharpness witness

In `Papers/arxiv_2307_14365/Extremals.lean` and
`Papers/arxiv_2307_14365/StarlikeBound.lean` (under standard Lean axioms):

- **Non-vacuity of $\mathcal{S}^*(1/2)$**:
  `Papers.arxiv_2307_14365.exists_isStarlikeOfOrder_half` proves that
  `Complex.IsStarlikeOfOrder (1 / 2)` is inhabited.
- **Disproof of the proposed extremal**:
  - `Papers.arxiv_2307_14365.one_lt_paperStarlikeBeta`: $1 < \beta$.
  - `Papers.arxiv_2307_14365.exists_mem_ball_one_sub_paperStarlikeBeta_sq_eq_zero`:
    $\exists z_0 \in \mathbb{D},\ 1 - \beta z_0^2 = 0$.
  - `Papers.arxiv_2307_14365.exists_mem_ball_re_inv_one_sub_paperStarlikeBeta_sq_neg`:
    $\exists z_1 \in \mathbb{D},\ 1 - \beta z_1^2 \neq 0 \land \mathrm{Re}((1 - \beta z_1^2)^{-1}) < 0$.
  - `Papers.arxiv_2307_14365.not_exists_isStarlikeOfOrder_half_logDeriv_eq_paperBeta`:
    $\neg \exists f,\ \mathrm{IsStarlikeOfOrder}\,(1/2)\,f \land \forall z \in \mathbb{D} \setminus \{0\},\ z f'(z)/f(z) = (1 - \beta z^2)^{-1}$.
- **Valid extremal repairing Theorem 3.1**:
  The upper bound $|H_{2,1}(F_{f^{-1}}/2)| \le 19/288$ and its sharpness remain
  valid as stated in Theorem 3.1. Choosing the extremal parameters
  $\tau_1 = 1/\sqrt{6}$ and $\tau_2 = 1$ from Case 3(d) of the proof yields
  $p(z) = \frac{1 + (2/\sqrt{6})z + z^2}{1 - z^2} \in \mathcal{P}$, hence
  $$\frac{z f_*'(z)}{f_*(z)} = \frac{1}{2}(p(z) + 1) = \frac{1 + z/\sqrt{6}}{1 - z^2},$$
  integrated by
  $$f_*(z) = z \exp\!\left(\left(-\frac{1}{2} - \frac{1}{2\sqrt{6}}\right)\log(1 - z) + \left(-\frac{1}{2} + \frac{1}{2\sqrt{6}}\right)\log(1 + z)\right)$$
  (`Papers.arxiv_2307_14365.starlikeHalfExtremal`). We prove
  `Papers.arxiv_2307_14365.isStarlikeOfOrder_half_starlikeHalfExtremal` and
  `Papers.arxiv_2307_14365.norm_hankel21InvLogCoeff_starlikeHalfExtremal`
  (`‖hankel21InvLogCoeff starlikeHalfExtremal‖ = 19 / 288`), establishing the
  sharp Theorem 3.1 result in
  `Papers.arxiv_2307_14365.sharp_hankel21InvLogCoeff_isStarlikeOfOrder_half`.

## Source & Attribution

- **Title**: *Second Hankel determinant of logarithmic coefficients of inverse functions in certain classes of univalent functions*
- **Author(s)**: Sanju Mandal, Molla Basir Ahamed
- **Copyright**: Copyright © 2023 Sanju Mandal, Molla Basir Ahamed (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.14365 (`arXiv:2307.14365v1`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a Lean 4 formalization of the compiled mathematical
definitions, preliminary lemmas, and main theorems of Sanju Mandal and
Molla Basir Ahamed, *Second Hankel determinant of logarithmic coefficients of
inverse functions in certain classes of univalent functions*
(`arXiv:2307.14365`, `main.tex`).

All definitions, lemmas, and theorems are formalized in
`namespace Papers.arxiv_2307_14365` on canonical shared complex-analytic
carriers (`Complex.IsNormalizedAnalytic`, `Complex.IsStarlikeOfOrder`,
`Complex.IsConvexOfOrder`, `Complex.IsNormalizedCaratheodory`,
`Complex.invLogCoeff`, `Complex.localInvZero`, `Complex.taylorCoeffZero`, and
`Complex.wedgeIntegral`) and proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

All compiled claims and sharp bounds in Sections 1–5 are proved, with one
Case-1 repair in Section 3: the proposed sharpness candidate in
`main.tex:531-535` ($\beta = \sqrt{19}/(3\sqrt{2}) > 1$) does not belong to
$\mathcal{S}^*(1/2)$ (formally disproved in
`Papers.arxiv_2307_14365.not_exists_isStarlikeOfOrder_half_logDeriv_eq_paperBeta`),
and sharpness of the $19/288$ bound in Theorem 3.1 is established instead via
the true extremal function `Papers.arxiv_2307_14365.starlikeHalfExtremal`.
See `## Formalization Notes` for details.

## Module Map

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2307_14365/` | Root umbrella module re-exporting all submodules |
| `Papers/arxiv_2307_14365/Coefficients.lean` | `IsBoundedTurningOfOrder`, inverse Taylor and logarithmic coefficients (`eq-1.4`, `eq-1.6`), Hankel determinant $H_{2,1}(F_{f^{-1}}/2)$ (`eq-1.10`), rotational invariance |
| `Papers/arxiv_2307_14365/Preliminaries.lean` | Libera–Złotkiewicz coefficient parameterization and 1st/2nd/3rd-order Carathéodory extremal uniqueness (Lemma 2.1, `lem-2.1`) |
| `Papers/arxiv_2307_14365/ChoKimSugawa.lean` | Cho–Kim–Sugawa quadratic maximum lemma on the closed unit disk (Lemma 2.2, `lem-2.2`) |
| `Papers/arxiv_2307_14365/Extremals.lean` | Sharp extremal witnesses for $\mathcal{S}^*(1/2)$, $\mathcal{S}^c(1/2)$, and $\mathcal{R}(1/2)$, plus the Theorem 3.1 sharpness disproof |
| `Papers/arxiv_2307_14365/StarlikeBound.lean` | Sharp bound `19 / 288` for $\mathcal{S}^*(1/2)$ (Theorem 3.1, `th-3.1`) |
| `Papers/arxiv_2307_14365/ConvexAndBoundedTurningBounds.lean` | Sharp bounds `1 / 144` for $\mathcal{S}^c(1/2)$ (Theorem 4.1, `th-2.3`) and `1 / 36` for $\mathcal{R}(1/2)$ (Theorem 5.1, `th-5.1`) |
| `## Formalization Notes` | Formalization note on the Theorem 3.1 proposed extremal discrepancy and repair |

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration(s) | Notes |
|:--- |:--- |:--- |
| Eq. `(1.4)` | `iteratedDeriv_four_localInv_zero_div_24`, `iteratedDeriv_five_localInv_zero_div_120` | Combined with `PaperLib` 2nd/3rd inverse coefficient formulas |
| Eq. `(1.6)` | `invLogCoeff_three`, `invLogCoeff_four` | Combined with `PaperLib` $\Gamma_1, \Gamma_2$ formulas |
| Eq. `(1.7)`–`(1.8)` | `Complex.IsStarlikeOfOrder`, `Complex.IsConvexOfOrder` | Canonical `PaperLib` definitions |
| Eq. `(1.9)` | `IsBoundedTurningOfOrder`, `isBoundedTurningOfOrder_zero_iff_isNoshiroWarschawski`, `IsBoundedTurningOfOrder.isNormalizedCaratheodory` | Bounded turning of order $\alpha$ |
| Eq. `(1.10)` | `hankelDet`, `hankelDet_two`, `hankel21InvLogCoeff`, `hankel21InvLogCoeff_eq`, `hankel21InvLogCoeff_eq_taylorCoeffZero` | $H_{2,1}(F_{f^{-1}}/2)$ and coefficient formula |
| Lemma 2.1 (`\label{lem-2.1}`, `(2.2)`–`(2.4)`) | `exists_liberaZlotkiewicz_params`, `caratheodoryExtremalThree`, `isNormalizedCaratheodory_caratheodoryExtremalThree`, `eqOn_caratheodoryExtremalOne_of_norm_eq_one`, `eqOn_caratheodoryExtremalTwo_of_norm_eq_one`, `eqOn_caratheodoryExtremalThree_of_norm_eq_one` | Extends `CaratheodorySchur` to 3rd order |
| Lemma 2.2 | `choKimSugawaObj`, `choKimSugawaR`, `choKimSugawaMax`, `choKimSugawaMax_eq_of_mul_nonneg`, `choKimSugawaMax_eq_of_mul_neg` | Full Cho–Kim–Sugawa maximum lemma on `closedBall 0 1` |
| Theorem 3.1 (`\label{th-3.1}`, `(3.1)`–`(3.5)`) | `norm_hankel21InvLogCoeff_le_of_isStarlikeOfOrder_half`, `sharp_hankel21InvLogCoeff_isStarlikeOfOrder_half`, `starlikeHalfExtremal`, `not_exists_isStarlikeOfOrder_half_logDeriv_eq_paperBeta` | Upper bound `19 / 288`; sharpness repaired with `starlikeHalfExtremal` (see `## Formalization Notes`) |
| Theorem 4.1 (`\label{th-2.3}`, `(4.1)`–`(4.5)`) | `norm_hankel21InvLogCoeff_le_of_isConvexOfOrder_half`, `sharp_hankel21InvLogCoeff_isConvexOfOrder_half`, `convexHalfExtremal` | Upper bound `1 / 144`, sharp |
| Theorem 5.1 (`\label{th-5.1}`, `(5.1)`–`(5.5)`) | `norm_hankel21InvLogCoeff_le_of_isBoundedTurningOfOrder_half`, `sharp_hankel21InvLogCoeff_isBoundedTurningOfOrder_half`, `boundedTurningHalfExtremal` | Upper bound `1 / 36`, sharp |
