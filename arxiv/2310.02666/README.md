# The Sharp Bound of the Third Order Hankel Determinant for Inverse of Ozaki Close-to-Convex Functions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2310.02666` in `namespace Papers.arxiv_2310_02666`.

## Formalization Notes

All numbered lemmas (Lemmas 1.1–1.8) and the main theorem and sharpness bound (Theorem 2.1) in
`main.tex` (`arXiv:2310.02666`) hold on their stated domains. Below
we record two intermediate displayed-step discrepancies inside the proof of Theorem 2.1, together
with their amended identities and verified domain counterexamples in
`namespace Papers.arxiv_2310_02666`:

1. **Modulus, conjugation, and $\psi$ factor in Eqs. (2.8)–(2.9) (`main.tex` lines 375–394)**:
   When substituting the fourth-order Carathéodory parameterization of Lemma 1.1 (`main.tex` lines
   141–153) into Eq. (2.7) (`main.tex` lines 369–371), the intermediate displayed expressions
   Eqs. (2.8)–(2.9) write $(1 - \mu^2)$ and $(1 - \rho^2)$ in place of $(1 - |\mu|^2)$ and
   $(1 - |\rho|^2)$, write $3 c^2 \mu - (4 - c^2)(5 + \mu^2)$ in place of
   $3 c^2 \bar{\mu} - (4 - c^2)(5 + |\mu|^2)$, and omit the factor $\psi$ in the final summand
   $12(-c^2 + 2(4 - c^2)\mu)(1 - |\mu|^2)(1 - |\rho|^2)\psi$ (while line 395 immediately invokes
   $|\psi| \le 1$ to obtain the accurate upper bound Eq. (2.10)).
   - **Counterexample witness**: `Papers.arxiv_2310_02666.exists_ozaki_eq29_literal_discrepancy`
     (`Papers/arxiv_2310_02666/CaratheodoryCoeff.lean`) exhibits
     $f(z) = (1 - z / 2)^{-2} - 1 \in \mathcal{F}$, whose Carathéodory transform
     $p(z) = \frac{1 + z / 2}{1 - z / 2}$ has $c_1 = 1$ and uniquely determined Schur parameters
     $(\mu, \rho, \psi) = (0, 0, 0)$, giving $H_{3,1}(f^{-1}) = \frac{1}{4096}$, whereas the
     $\psi$-omitted display of Eq. (2.9) evaluates at $(c, \mu, \rho) = (1, 0, 0)$ to
     $-\frac{139}{20480} \ne \frac{1}{4096}$.
   - **Amended identity**: `Papers.arxiv_2310_02666.thirdHankelDet_eq_schur_formula` proves the
     exact Schur identity, from which Eq. (2.10)
     (`exists_mem_cuboid_norm_thirdHankelDet_localInvZero_le`) follows directly via the triangle
     inequality.

2. **Evaluation of $\vartheta(2, x, y)$ in Cases A, B(viii), and C(i) (`main.tex` lines 414, 483, 487)**:
   In Eq. (2.11) (`main.tex` lines 402–408), $\vartheta(c, x, y) = \frac{5 c^6}{4} + (4 - c^2)\{\cdots\}$.
   At $c = 2$, the factor $4 - c^2$ vanishes while the leading term evaluates to
   $\frac{5 \cdot 2^6}{4} = 80$ (matching Case B(v) on line 458,
   $\vartheta(c, 0, 0) = 48 c^2 - 12 c^4 + \frac{5 c^6}{4} \le 80$), rather than $0$ as written on
   lines 414, 483, and 487.
   - **Counterexample witness**: `Papers.arxiv_2310_02666.vartheta_two_zero_zero_ne_zero`
     (`Papers/arxiv_2310_02666/CuboidMaximization.lean`) verifies $\vartheta(2, 0, 0) \ne 0$ at
     $(2, 0, 0) \in [0, 2] \times [0, 1] \times [0, 1]$.
   - **Amended identity**: `Papers.arxiv_2310_02666.vartheta_two_eq_80` proves
     $\vartheta(2, x, y) = 80$ for all $x, y \in \mathbb{R}$. Because $80 \le 320$, the global
     cuboid maximum $\max_{[0, 2] \times [0, 1] \times [0, 1]} \vartheta = 320$ in Eq. (2.14) and
     Theorem 2.1 ($|H_{3,1}(f^{-1})| \le \frac{1}{16}$) are unaffected.

## Source & Attribution

- **Title**: *The sharp bound of the third order Hankel determinant for inverse of Ozaki close-to-convex functions*
- **Author(s)**: Biswajit Rath, K. Sanjay Kumar, D. Vamshee Krishna
- **Copyright**: Copyright © 2023 Biswajit Rath, K. Sanjay Kumar, D. Vamshee Krishna (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.02666 (`arXiv:2310.02666v1`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every definition, numbered lemma (Lemmas 1.1–1.8), and the main theorem and sharpness witness
(Theorem 2.1) of `arXiv:2310.02666` are formalized on canonical complex-analysis carriers
(`Metric.ball (0 : ℂ) 1`, `Complex.IsNormalizedAnalytic`, `Complex.IsConvexOfOrder`,
`Complex.IsCloseToConvex`, `Complex.IsSchlicht`, `Complex.IsNormalizedCaratheodory`,
`Complex.taylorCoeffZero`, `Function.invFunOn`, `Complex.localInvZero`) and proved under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems or
conditional hypotheses.

See `## Formalization Notes` for formalization notes on two intermediate displayed formulas in the
proof of Theorem 2.1 that do not affect any lemma or theorem conclusion.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2310_02666/Defs.lean` | Ozaki close-to-convex class `IsOzakiCloseToConvex` ($\mathcal{F}$), pole-exclusion characterization, Carathéodory transform `ozakiCaratheodoryTransform`, Hankel determinants `hankelDet` and `thirdHankelDet`, cuboid polynomial `vartheta`, and unit-circle rotations `rotateAnalytic` |
| `Papers/arxiv_2310_02666/InverseCoefficients.lean` | Fifth-order Lagrange inversion (`inv_taylorCoeff_one_to_five`), Ozaki Taylor and inverse Taylor coefficient formulas (`ozaki_taylorCoeff_two_to_five`, `ozaki_inv_taylorCoeff_two_to_five`), Carathéodory expansion of $H_{3,1}(f^{-1})$ (`thirdHankelDet_localInv_eq_caratheodory`), and rotational invariance (`norm_thirdHankelDet_localInvZero_rotate`) |
| `Papers/arxiv_2310_02666/CaratheodoryCoeff.lean` | Fourth-order Libera–Złotkiewicz Carathéodory parameterization (`libera_zlotkiewicz_coeff_four`, Lemma 1.1), Schur expansion (`thirdHankelDet_eq_schur_formula`), and rotational triangle-inequality bound (`exists_mem_cuboid_norm_thirdHankelDet_localInvZero_le`, Eq. 2.10) |
| `Papers/arxiv_2310_02666/UnivariateBounds.lean` | Degree-six polynomials `psi1`–`psi5` and subinterval sign bounds (Lemma 1.2 (a)–(e)) |
| `Papers/arxiv_2310_02666/BivariateBounds.lean` | Bivariate polynomials `Psi`, `Phi`, `Gamma`, regional inequalities on `[0, 2] × [0, 1]` (Lemmas 1.3–1.8), and the `y = 1` boundary face bound `vartheta_le_320_of_y_eq_one` |
| `Papers/arxiv_2310_02666/CuboidMaximization.lean` | Vertex, edge, face, and interior critical-point maximization establishing `vartheta_le_320` and `sSup_vartheta_cuboid` (`= 320`) on `[0, 2] × [0, 1] × [0, 1]` |
| `Papers/arxiv_2310_02666/UnivalenceAndExtremal.lean` | Ozaki–Kaplan global univalence (`IsOzakiCloseToConvex.isCloseToConvex`, `IsOzakiCloseToConvex.isSchlicht`) and sharpness witness `extremalOzakiFun` ($f_0(z) = z / \sqrt{1 - z^2}$, `norm_thirdHankelDet_inv_extremalOzakiFun`) |
| `Papers/arxiv_2310_02666/MainTheorem.lean` | Theorem 2.1 (`norm_thirdHankelDet_inv_le_one_sixteenth`, `norm_thirdHankelDet_localInvZero_le_one_sixteenth`) and exact supremum (`sSup_norm_thirdHankelDet_inv`) |
| `Papers/arxiv_2310_02666/` | Top-level umbrella module exporting the formalization |
