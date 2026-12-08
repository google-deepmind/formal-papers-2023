# On the Sufficient Conditions for the S-Shaped Buckley--Leverett Function (`arXiv:2303.16803v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

`sorry`-free Lean 4 (`v4.36.0`) formalization of Nikita Rastegaev, *On the sufficient conditions for the S-shaped Buckley--Leverett function* (`arXiv:2303.16803v2`, submitted 2023-03-29, updated 2023-05-27; `main.tex`). All sound results of Sections 2–3 and Appendix B are proved under standard Lean axioms; two un-repaired source claims (Theorem 2 without convexity and Appendix B.2's general parameter claim $m_b \in \mathcal{M}$ for all $\alpha, \eta \ge 2$) are formally refuted in [`Errata.lean`](Papers/arxiv_2303_16803/Errata.lean) and documented in [Formalization Notes](#formalization-notes) alongside their repaired versions.

## Source & Attribution

- **Title**: *On the sufficient conditions for the S-shaped Buckley--Leverett function*
- **Author**: Nikita Rastegaev (`N. V. Rastegaev`)
- **Copyright**: Copyright © 2023 Nikita Rastegaev (retained by the original author under CC BY 4.0).
- **Source**: [https://arxiv.org/abs/2303.16803v2](https://arxiv.org/abs/2303.16803v2) (`arXiv:2303.16803v2`, submitted `2023-03-29`, updated `2023-05-27`)
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules ([`Papers/arxiv_2303_16803/`](Papers/arxiv_2303_16803/) and `Papers/arxiv_2303_16803/*.lean`) and the accompanying [`README.md`](README.md) (including [Formalization Notes](#formalization-notes)) are an AI-generated modified adaptation translated from the source preprint: informal definitions, lemmas, examples, and theorems were translated into Lean 4 declarations with machine-checked proofs (with source statement discrepancies documented and repaired in [Formalization Notes](#formalization-notes)). Nothing in this formalization implies endorsement by, or affiliation with, the original author or copyright holder.

## Formalization Scope & Module Structure

- **Umbrella target**: `Papers.arxiv_2303_16803` ([`Papers/arxiv_2303_16803/`](Papers/arxiv_2303_16803/)), with all declarations strictly inside `namespace Papers.arxiv_2303_16803`.
- **Coverage**: Every formalizable sound statement of Section 2 (Definition 1, Remark 1, Lemma 1, Theorem 1, repaired Theorem 2, Corollary 1), Section 3 (Theorem 3, Equation (5), and all three counterexample families), and Appendix B (Appendix B.1 Modified Brooks--Corey, Appendix B.2 Brooks--Corey / Corey / Chen et al. including Lemmas 2–3 and failure of `(C3)` for $1 < \alpha < 2$, and Appendix B.3 Chierici relative mobility models) is formalized on canonical Mathlib and PaperLib real-analysis carriers (`ℝ`, `Set.Icc`, `Set.Ioo`, `ContDiffOn`, `deriv`, `derivWithin`, `StrictAntiOn`, `StrictConvexOn`, `StrictConcaveOn`, and `ConservationLaw.IsSShapedFlow` from `PaperLib.Analysis.ConservationLaw.BuckleyLeverett`). Appendix A contains only plot figures illustrating the three Section 3 counterexamples, whose analytical inflection-point properties are proved in [`Counterexamples.lean`](Papers/arxiv_2303_16803/Counterexamples.lean).
- **Regularity note (Definition 1, [Formalization Notes](#formalization-notes) §3)**: Definition 1 (`main.tex:87–95`) is formalized with `C¹[0, 1] ∩ C²(0, 1)` regularity (`IsConvexMobility` / `IsMobilityClass`) rather than `C²[0, 1]` (which fails for $s^a$ when $1 < a < 2$, proved in `Papers.arxiv_2303_16803.not_contDiffOn_two_rpow_Icc`), so that power laws $A s^a$ ($a > 1$) from Remark 1, Section 3, and Appendix B.1 are covered while Theorem 1, Lemma 1, and Corollary 1 hold without $C^3$ smoothness.

| Module | Source section (`main.tex`) | Key Lean declarations (`Papers.arxiv_2303_16803.*`) |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2303_16803/Defs.lean) | Sec. 1, Sec. 2 (Definition 1, Equations (1) and (3)), Sec. 3 | `fractionalFlow`, `IsSShaped`, `HasC4Star`, `IsConvexMobility`, `IsMobilityClass`, `sumMob`, `fluxNumer`, `deriv_fractionalFlow`, `deriv_deriv_fractionalFlow`, `deriv_deriv_deriv_fractionalFlow_half_self` |
| [`SufficientConditions.lean`](Papers/arxiv_2303_16803/SufficientConditions.lean) | Sec. 2 (Remark 1, Lemma 1, Theorem 1, repaired Theorem 2, Corollary 1), Sec. 3 compat., App. B.1 | `IsMobilityClass.hasC4Star`, `IsMobilityClass.isSShaped_fractionalFlow`, `existsUnique_inflection_signChange_of_antitone`, `isSShaped_of_isSShapedFlow`, `IsMobilityClass.existsUnique_isSShapedFlow_fractionalFlow`, `isMobilityClass_const_mul_rpow`, `isSShaped_fractionalFlow_rpow`, `hasC4Star_mul_of_nonneg_secondDeriv`, `exists_witness_hasC4Star_mul`, `IsMobilityClass.mul`, `not_deriv_deriv_div_cube_pos_of_isMobilityClass` |
| [`Counterexamples.lean`](Papers/arxiv_2303_16803/Counterexamples.lean) | Sec. 3 (Theorem 3, Equation (5)), App. A | `exists_three_inflection_points_of_deriv_deriv_div_cube_pos`, `not_isSShaped_of_deriv_deriv_div_cube_pos`, `ceExpMob`, `not_isMobilityClass_ceExpMob`, `not_isSShaped_ceExpMob`, `cePolyMob`, `not_isMobilityClass_cePolyMob`, `not_isSShaped_cePolyMob`, `ceFiveMob`, `not_isMobilityClass_ceFiveMob`, `exists_five_inflection_points_ceFiveMob`, `not_isSShaped_ceFiveMob` |
| [`MobilityModels.lean`](Papers/arxiv_2303_16803/MobilityModels.lean) | App. B.1–B.3 (Lemmas 2–3) | `isSShaped_modifiedBrooksCorey`, `brooksCoreyBracket`, `hasC4Star_brooksCoreyBracket`, `brooksCoreyOil`, `exists_deriv_deriv_brooksCoreyOil_neg_of_Ioo_one_two`, `not_isConvexMobility_brooksCoreyOil_of_Ioo_one_two`, `deriv_deriv_brooksCoreyOil_pos`, `strictConvexOn_brooksCoreyOil_of_two_le`, `isMobilityClass_brooksCoreyOil_two`, `isMobilityClass_brooksCoreyOil_three_three`, `isSShaped_brooksCorey_two`, `isSShaped_corey`, `existsUnique_isSShapedFlow_corey`, `chiericiMobility`, `contDiff_chiericiMobility`, `isMobilityClass_chiericiMobility`, `isSShaped_chiericiMobility` |
| [`Errata.lean`](Papers/arxiv_2303_16803/Errata.lean) | Sec. 2 (Definition 1, Theorem 2), App. B.2 | `thm2CounterexampleLeft`, `thm2CounterexampleRight`, `not_hasC4Star_thm2Counterexample_mul`, `not_antitoneOn_deriv_deriv_div_deriv_thm2Counterexample_mul`, `refutes_thm_closed`, `isConvexMobility_brooksCorey_two_three`, `not_isMobilityClass_brooksCorey_two_three`, `not_antitoneOn_deriv_deriv_div_deriv_brooksCorey_of_Ioo_two_three`, `not_isMobilityClass_brooksCorey_of_Ioo_two_three`, `refutes_appendixB2_general`, `not_contDiffOn_two_rpow_Icc` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2303_16803'
```

## Formalization Notes

This section records verified statement discrepancies and modeling conventions in Nikita Rastegaev, *On the sufficient conditions for the S-shaped Buckley--Leverett function* (`arXiv:2303.16803v2`, submitted `2023-03-29`, updated `2023-05-27`; `main.tex`), together with compiling Lean 4 counterexamples (proved under standard Lean axioms in [`Errata.lean`](Papers/arxiv_2303_16803/Errata.lean)) and repaired statements.

---

### 1. Product closure of condition `(C4*)` without convexity (Theorem 2)

- **Source location**: `main.tex:234–259` (Section 2, Theorem 2; `arXiv:2303.16803v2`).
- **Discrepancy**: Theorem 2 states that if $m_1$ and $m_2$ are positive and increasing functions on $(0, 1)$ satisfying `(C4*)` ($m_i' / m_i$ and $m_i'' / m_i'$ decreasing on $(0, 1)$), then their product $m_1 m_2$ also satisfies `(C4*)`. Its proof (line 239) infers from `(C4*)` that the product $m_i'' / m_i = (m_i'' / m_i') (m_i' / m_i)$ is decreasing and hence $m_i''' m_i - m_i'' m_i' < 0$ (line 241), and relies on that sign for the cross-terms $m_2' m_2 (m_1''' m_1 - m_1'' m_1') + m_1' m_1 (m_2''' m_2 - m_2'' m_2')$ on line 255. While $m_i' / m_i > 0$ under `(C4*)`, the ratio $m_i'' / m_i'$ is negative when $m_i'' < 0$; the product of a positive decreasing function and a negative decreasing function need not be decreasing, so $m_i''' m_i - m_i'' m_i'$ can be strictly positive and outweigh the negative terms in lines 254–257 (for the counterexample below, $m_2''' m_2 - m_2'' m_2' = 6 + 12(1 - s)^3 > 0$ on $(0, 1)$). (In addition, the proof differentiates $m_i''$ without explicitly assuming $C^2$ or $C^3$ smoothness.)
- **Counterexample (`Papers/arxiv_2303_16803/Errata.lean`)**:
  Take $m_1(s) = s^2$ (`Papers.arxiv_2303_16803.thm2CounterexampleLeft`) and $m_2(s) = 1 - (1 - s)^3$ (`Papers.arxiv_2303_16803.thm2CounterexampleRight`). Both are $C^\infty$ (`ContDiff ℝ (⊤ : ℕ∞)`) on $\mathbb{R}$, strictly positive and strictly increasing on $(0, 1)$, and satisfy `(C4*)` (`hasC4Star_thm2CounterexampleLeft`, `hasC4Star_thm2CounterexampleRight`). Yet for $(m_1 m_2)(s) = 3s^3 - 3s^4 + s^5$,
  $$\frac{(m_1 m_2)''}{(m_1 m_2)'}\left(\frac{9}{10}\right) = \frac{8}{9} < \frac{2960}{3211} = \frac{(m_1 m_2)''}{(m_1 m_2)'}\left(\frac{19}{20}\right),$$
  so `m₁ * m₂` fails both strict `HasC4Star` and weak `AntitoneOn` (`Papers.arxiv_2303_16803.not_hasC4Star_thm2Counterexample_mul`, `Papers.arxiv_2303_16803.not_antitoneOn_deriv_deriv_div_deriv_thm2Counterexample_mul`, bundled under all hypotheses in `Papers.arxiv_2303_16803.refutes_thm_closed`).
- **Repaired statement (`Papers/arxiv_2303_16803/SufficientConditions.lean`)**:
  - `Papers.arxiv_2303_16803.hasC4Star_mul_of_nonneg_secondDeriv`: assuming additionally `ContDiffOn ℝ 2` and nonnegativity $0 \le m_i''$ on $(0, 1)$, $m_1 m_2$ satisfies `HasC4Star` (without requiring $C^3$ smoothness; non-vacuity witnessed by `Papers.arxiv_2303_16803.exists_witness_hasC4Star_mul`).
  - `Papers.arxiv_2303_16803.IsMobilityClass.mul` (Corollary 1): $\mathcal{M}$ is closed under multiplication unconditionally, since every $m \in \mathcal{M}$ satisfies `(C3)` ($m'' > 0$ on $(0, 1)$).

---

### 2. Brooks--Corey oil mobility membership in $\mathcal{M}$ (Appendix B.2)

- **Source location**: `main.tex:425`, `main.tex:462` (Appendix B.2; `arXiv:2303.16803v2`).
- **Discrepancy**: On line 425, the text invokes Theorem 2 on $s \mapsto s^\eta$ and $n_\alpha(s) = 1 - (1 - s)^\alpha$ (for which $n_\alpha'' < 0$ on $(0, 1)$) to deduce `(C1)`, `(C2)`, and `(C4)` for $m_b(s) = s^\eta (1 - (1 - s)^\alpha)$ for all $\eta > 1$ and $\lambda > 0$ ($\alpha = (2 + \lambda)/\lambda$), and on line 462 concludes $m_b \in \mathcal{M}$ for all $\alpha, \eta \ge 2$ ($0 < \lambda \le 2, \eta \ge 2$). Because Theorem 2 does not apply when $n_\alpha'' < 0$, `(C4)` actually fails for $m_b$ on part of the range $\alpha, \eta \ge 2$: as $s \to 1^-$, $m_b''(s)/m_b'(s)$ approaches $\eta - 1$ from strictly below whenever $\alpha \in (2, 3)$, and also increases near $s = 1$ when $\alpha = 3$ and $1 < \eta < 3$. (Note also the minor print typo on line 421 writing $n_\alpha'' / n_\alpha$ instead of $n_\alpha'' / n_\alpha'$.)
- **Counterexamples (`Papers/arxiv_2303_16803/Errata.lean` and `MobilityModels.lean`)**:
  - For $(\eta, \alpha) = (2, 3)$ (i.e., $\lambda = 1$, within $\alpha, \eta \ge 2$), $m_b(s) = s^2 (1 - (1 - s)^3)$ is $C^\infty$ (`ContDiff ℝ (⊤ : ℕ∞)`) on $\mathbb{R}$ and satisfies `IsConvexMobility` (`Papers.arxiv_2303_16803.isConvexMobility_brooksCorey_two_three`), yet violates both strict `(C4)` and weak `AntitoneOn` on $[9/10, 19/20]$ (`Papers.arxiv_2303_16803.not_isMobilityClass_brooksCorey_two_three`, `Papers.arxiv_2303_16803.not_isMobilityClass_brooksCoreyOil_two_three`, bundled in `Papers.arxiv_2303_16803.refutes_appendixB2_general`).
  - More generally, for every $\eta > 1$ and $\alpha \in (2, 3)$ ($1 < \lambda < 2$), `Papers.arxiv_2303_16803.not_antitoneOn_deriv_deriv_div_deriv_brooksCorey_of_Ioo_two_three` and `Papers.arxiv_2303_16803.not_isMobilityClass_brooksCorey_of_Ioo_two_three` prove $m_b \notin \mathcal{M}$ via the asymptotic expansion of $(m_b''(s) - (\eta - 1) m_b'(s)) / (1 - s)^{\alpha - 2}$ as $s \to 1^-$.
- **Repaired statements (`Papers/arxiv_2303_16803/MobilityModels.lean`)**:
  - The standalone lemmas in Appendix B.2 hold as stated: Lemma 2 ($n_\alpha$ satisfies `HasC4Star` for all $\alpha > 1$, `hasC4Star_brooksCoreyBracket`), failure of `(C3)` for $1 < \alpha < 2$ (`not_isConvexMobility_brooksCoreyOil_of_Ioo_one_two`), and Lemma 3 ($m_b$ satisfies $m_b'' > 0$ on $(0, 1)$ and strict convexity on $[0, 1]$ for all $\alpha, \eta \ge 2$: `deriv_deriv_brooksCoreyOil_pos`, `isConvexMobility_brooksCoreyOil_of_two_le`, `strictConvexOn_brooksCoreyOil_of_two_le`).
  - Downstream results not formalized (depending on the general Theorem 2 / Appendix B.2 claim): unrestricted $m_b \in \mathcal{M}$ for arbitrary $\alpha, \eta \ge 2$; instead, for $\alpha = 2$ ($\lambda = 2$) and all $\eta \ge 2$, $m_b \in \mathcal{M}$ and the associated fractional flow is S-shaped (`isMobilityClass_brooksCoreyOil_two`, `isSShaped_brooksCorey_two`, `isSShaped_corey`, `existsUnique_isSShapedFlow_corey`), covering Corey's original model $(\eta, \alpha) = (2, 2)$; moreover, $(\eta, \alpha) = (3, 3)$ also belongs to $\mathcal{M}$ (`isMobilityClass_brooksCoreyOil_three_three`).

---

### 3. $C^2[0, 1]$ endpoint regularity for power-law mobilities with $1 < a < 2$ and Chierici domain conventions

- **Source location**: `main.tex:88` (Section 2, Definition 1), `main.tex:97–99` (Remark 1), `main.tex:269`, `main.tex:290`, `main.tex:295`, `main.tex:318` (Section 3), `main.tex:391` (Appendix B.1), `main.tex:402` (Appendix B.2), and `main.tex:466–479` (Appendix B.3) (`arXiv:2303.16803v2`).
- **Discrepancy**: Definition 1 specifies $m \in C^2[0, 1]$ with $m''(s) > 0$ for $s > 0$, whereas Remark 1 and Appendix B.1 state that $m(s) = A s^a$ belongs to $\mathcal{M}$ for every $A > 0$ and $a > 1$, and Section 3 applies `(C1)`–`(C3)` from Definition 1 to $s^{1.1} e^{s^{10}}$ and $s^{1.1}(1 + 15 s^{10})$. For $1 < a < 2$, the second derivative $a(a-1) s^{a-2}$ diverges to $+\infty$ as $s \to 0^+$, so $s^a \notin C^2[0, 1]$. Additionally, Corey's model in Appendix B.2 satisfies $m_b''(1) = 0$.
- **Counterexample (`Papers/arxiv_2303_16803/Errata.lean`)**:
  `Papers.arxiv_2303_16803.not_contDiffOn_two_rpow_Icc` proves that for every $a \in (1, 2)$ (specialized to $a = 3/2$ and $a = 11/10$), `¬ ContDiffOn ℝ 2 (fun s ↦ s ^ a) (Set.Icc 0 1)`.
- **Repaired formulation (`Papers/arxiv_2303_16803/Defs.lean`, `SufficientConditions.lean`, `MobilityModels.lean`)**:
  `IsConvexMobility` and `IsMobilityClass` require $C^1[0, 1] \cap C^2(0, 1)$ regularity (`ContDiffOn ℝ 1 m (Set.Icc 0 1) ∧ ContDiffOn ℝ 2 m (Set.Ioo 0 1)`) with `(C3)` on $(0, 1)$, strictly generalizing $C^2[0, 1]$ (`isConvexMobility_of_contDiffOn_two`). Under this regularity, `isMobilityClass_const_mul_rpow` holds for all $A > 0, a > 1$, and Lemma 1, Theorem 1, Corollary 1, and Theorem 3 all hold without assuming $C^2$ up to $s = 0$ (or $C^3$ in Theorem 1). In Appendix B.3, $A > 0$ is tacitly assumed and the Chierici mobility formula is extended by $0$ on $(-\infty, 0]$ to yield a $C^\infty$ mobility on $\mathbb{R}$ (`chiericiMobility`).
