# Formalization of Wakimoto (`arXiv:2305.08618`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A note on Appell's functions related to the denominators of affine Lie superalgebras $\widehat{sl}(2|1)$ and $\widehat{osp}(3|2)$*
- **Author(s)**: Minoru Wakimoto
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2305.08618 (`arXiv:2305.08618v1`); arXiv math.RT (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all definitions, lemmas, propositions, and theorems in Sections 1–4 of Minoru Wakimoto's preprint `arXiv:2305.08618` (`main.tex`). Every result is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms, stated directly on `UpperHalfPlane` (`ℍ`), Mumford's four classical theta functions (`UpperHalfPlane.theta00`, `UpperHalfPlane.theta01`, `UpperHalfPlane.theta10`, `UpperHalfPlane.theta11`), Kac–Wakimoto level-$1$ theta series (`UpperHalfPlane.kacWakimotoTheta`, `UpperHalfPlane.kacWakimotoAltTheta`), and level-$1$ / level-$1/2$ Appell–Lerch functions (`UpperHalfPlane.appellPhi1`, `UpperHalfPlane.appellPhi2`, `UpperHalfPlane.appellPhi`, `UpperHalfPlane.appellPhiStar`). One minor print typo in an intermediate display equation in the proof of Proposition 2.1 (Eq. (2.9), line 592) is disproved and repaired in `## Formalization Notes`.

## Module Map

| Source Section / Result | Lean Module | Key Declarations |
| --- | --- | --- |
| Section 1 — Kac–Wakimoto denominator identities for $\widehat{\mathrm{sl}}(2|1)$ and $\widehat{\mathrm{osp}}(3|2)$ | `PaperLib.NumberTheory.AppellLerch.DenominatorIdentity` | `UpperHalfPlane.appellPhi_one_zero_eq`, `UpperHalfPlane.appellPhiStar_neg_half_half_eq` |
| Section 4 (lines 1169–1315) — Definitions, convergence, $z$-shifts, and $z = 0$ values of $f_i, g_i, h_i$ | [`Papers/arxiv_2305_08618/Defs.lean`](Papers/arxiv_2305_08618/Defs.lean) | `wakimotoF1`..`wakimotoH4`, `hasSum_wakimoto*`, `wakimotoF3_eq_wakimotoF1_add_half`..`wakimotoH2_add_half`, `wakimotoF3_zero`..`wakimotoH4_zero` |
| Section 2 — Lemma 2.1, Lemma 2.2, and Proposition 2.1 (`1)(i)–(iv)`, `2)(i)–(iv)`) | [`Papers/arxiv_2305_08618/Sl21Specializations.lean`](Papers/arxiv_2305_08618/Sl21Specializations.lean) | `appellPhi1_halfInt_shift_add_sub_eq`, `appellPhi1_one_zero_int_tau`..`appellPhi1_one_zero_half_int_tau_add_half`, `two_mul_tsum_sl21_pos_int`..`two_mul_tsum_sl21_alt_half_shift_half_tau` |
| Section 3 — Lemma 3.1 (`1)–2)`) and Proposition 3.1 (`1)–4)`) | [`Papers/arxiv_2305_08618/Osp32Specializations.lean`](Papers/arxiv_2305_08618/Osp32Specializations.lean) | `appellPhi1_add_sign_appellPhi2_neg_half_half_eq`, `appellPhi1_neg_half_half_odd_shift_eq`, `tsum_osp32_alt_half_shift`..`tsum_osp32_pos_int` |
| Section 4 (lines 1164–1315) — Closed-form theta-quotient formulas for $f_i, g_i, h_i$ | [`Papers/arxiv_2305_08618/ThetaQuotients.lean`](Papers/arxiv_2305_08618/ThetaQuotients.lean) | `wakimotoF1_eq_theta`..`wakimotoH4_eq_theta` |
| Section 4 (lines 1332–1473) — Proposition 4.1 `1)` ($S$-transformations) and `2)` ($T$-transformations) | [`Papers/arxiv_2305_08618/ModularTransformations.lean`](Papers/arxiv_2305_08618/ModularTransformations.lean) | `wakimotoF1_S`..`wakimotoH4_S`, `wakimotoF1_T`..`wakimotoH4_T` |
| Section 4 — Proposition 4.2 small-$\tau$ asymptotics along `UpperHalfPlane.resToImagAxis` | [`Papers/arxiv_2305_08618/SmallTauAsymptotics.lean`](Papers/arxiv_2305_08618/SmallTauAsymptotics.lean) | `isEquivalent_wakimotoF1_resToImagAxis`..`isEquivalent_wakimotoH4_resToImagAxis` |

All declarations in `Papers/arxiv_2305_08618/` live inside `namespace Papers.arxiv_2305_08618` under [`Papers/arxiv_2305_08618/`](Papers/arxiv_2305_08618/).

## Formalization Notes

The following discrepancy appears in the compiled LaTeX source (`main.tex`, `arXiv:2305.08618`):

### 1. Dedekind-eta denominator print typo in Eq. (2.9) (Section 2, line 592)

- **Source location**: Section 2, display equation Eq. (2.9) at line 592 of `main.tex`.
- **Note**: In the proof of Proposition 2.1, the formula for $\vartheta_{00}(\tau, 0)$ is printed as
  $$\vartheta_{00}(\tau, 0) = \frac{\eta(\tau)^5}{\eta(\tau / 2)^2 \eta(\tau)^2}$$
  with $\eta(\tau)^2$ in place of $\eta(2\tau)^2$ in the denominator (later in the same proof, at line 636, the paper uses the corrected evaluation $\vartheta_{00}(2\tau, 0) = \eta(2\tau)^5 / (\eta(\tau)^2 \eta(4\tau)^2)$).
- **Lean counterexample**: `Papers.arxiv_2305_08618.eta_typo_508b_ne_theta00_I` in [`Sl21Specializations.lean`](Papers/arxiv_2305_08618/Sl21Specializations.lean) proves at the Gaussian point $\tau = i \in \mathbb{H}$ under standard Lean axioms that
  $$\frac{\eta(i)^5}{\eta(i/2)^2 \eta(i)^2} \neq \vartheta_{00}(i, 0).$$
- **Formalized statement**: `UpperHalfPlane.theta00_zero_eq_eta` in `PaperLib.NumberTheory.MumfordTheta.Basic` proves
  $$\vartheta_{00}(\tau, 0) = \frac{\eta(\tau)^5}{\eta(\tau / 2)^2 \eta(2\tau)^2}$$
  for all $\tau \in \mathbb{H}$, and `Sl21Specializations.lean` uses this corrected identity throughout Proposition 2.1.
