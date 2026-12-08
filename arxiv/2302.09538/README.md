# Formalization of `arXiv:2302.09538v1`: Boundedness of the Riesz Potential in Central Morrey–Orlicz Spaces

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A new result on boundedness of the Riesz potential in central Morrey-Orlicz spaces*
- **Author(s)**: Evgeniya Burtseva, Lech Maligranda
- **Copyright**: Copyright © 2023 Evgeniya Burtseva, Lech Maligranda (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.09538 (`arXiv:2302.09538v1`, submitted 2023-02-19); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory formalizes every compiled definition, lemma, proposition, theorem, remark, and example from Evgeniya Burtseva and Lech Maligranda's preprint *A new result on boundedness of the Riesz potential in central Morrey--Orlicz spaces* (`arXiv:2302.09538v1`, `main.tex`). All declarations are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) — including the strong and weak Hardy–Littlewood maximal inequalities on central Morrey–Orlicz spaces cited from Maligranda and Matsuoka (`[MM15]`, Theorem 6(i)–(ii)).

Every declaration lives strictly inside `namespace Papers.arxiv_2302_09538` and builds directly on canonical shared carriers from `Mathlib`, `TauCeti`, and `PaperLib`:
- Young functions, complements, `Δ₂`-conditions, modulars, and Luxemburg norms (`PaperLib.MeasureTheory.Function.OrliczSpace`: `IsYoungFunction`, `youngComplement`, `powerYoung`, `ofRealYoung`, `SatisfiesDelta2`, `orliczModular`, `eLuxemburgNorm`, `MemOrlicz`)
- Real finite-valued Orlicz functions and inverses (`PaperLib.Analysis.MusielakOrliczSeq.OrliczFunction`: `MusielakOrliczSeq.IsOrliczFunction`, `MusielakOrliczSeq.OrliczFun`, `OrliczFun.power`, `OrliczFun.inv`, `OrliczFun.rightDeriv`)
- Classical Morrey spaces (`PaperLib.Analysis.HarmonicAnalysis.MorreySpace.Basic`: `MeasureTheory.eMorreySeminorm`, `MeasureTheory.MemMorrey`)
- Centred Hardy–Littlewood maximal operator, Riesz potential, layer-cake formula, and Marcinkiewicz/power-integral tools (`TauCeti.MeasureTheory.Integral.MaximalFunction`, `TauCeti.MeasureTheory.Integral.RieszPotential`, `TauCeti.MeasureTheory.Integral.LayerCake`, `TauCeti.MeasureTheory.Integral.Marcinkiewicz.Basic`, `TauCeti.Analysis.SpecialFunctions.Pow.Integral`)

Two statement discrepancies identified in `arXiv:2302.09538v1` (the power-law equivalence claim between `(2)` and `(3)` at `main.tex:235–236`, and the upper-branch logarithmic exponent condition `0 < b ≤ 1 / p₂` in Example 3 at `main.tex:588`) are documented collegially alongside compiling counterexamples, disproofs, and sharp repairs under `## Formalization Notes` below. Note also that the standing ambient dimension condition `n ≥ 1` (`0 < n`, implicit in the paper's `α ∈ (0, n)` and `x_R = (R, 0, ..., 0) ∈ ℝ^n`) is stated explicitly on Proposition 1, Proposition 2, and the properness/example results requiring `n ≥ 1`.

## Formalization Notes

### 1. Power-Case Equivalence Claim Between Conditions `(2)` and `(3)` (`main.tex:235–236`, `arXiv:2302.09538v1`)

- **Source statement (`arXiv:2302.09538v1`, Section 2, `main.tex:233–237`)**:
  After Theorem 1, for $\Phi(u) = u^p$ and $\Psi(u) = u^q$ with $1 < p < q < \infty$, the text notes that `(1)` yields $p < \frac{n(1 - \lambda)}{\alpha}$ and $\frac{\alpha}{n} + \frac{\lambda - 1}{p} = \frac{\mu - 1}{q}$, and states:
  > *Assumptions `(2)` and `(3)` are both equivalent and give the following equations: $\frac{1}{q} = \frac{1}{p} - \frac{\alpha}{n}$ and $\frac{\lambda}{p} = \frac{\mu}{q}$.*

- **Mathematical analysis & sharp condition**:
  While condition `(3)` (`CondOrlicz15`) holds in the power case if and only if
  $$\frac{1}{q} = \frac{1}{p} - \frac{\alpha}{n} \quad \text{and} \quad \frac{\lambda}{p} = \frac{\mu}{q}$$
  (`Papers.arxiv_2302_09538.condOrlicz15_power_iff` in [`PowerCase.lean`](Papers/arxiv_2302_09538/PowerCase.lean)), conditions `(1)` and `(2)` (`CondPhi14` and `CondOrlicz15_2`) jointly hold under the strictly weaker system
  $$p < \frac{n(1 - \lambda)}{\alpha}, \qquad \frac{\alpha}{n} + \frac{\lambda - 1}{p} = \frac{\mu - 1}{q}, \qquad \text{and} \qquad \frac{1}{p} - \frac{\alpha}{n} \leq \frac{1}{q}$$
  (`Papers.arxiv_2302_09538.condPhi14_and_condOrlicz15_2_power_iff` in [`PowerCase.lean`](Papers/arxiv_2302_09538/PowerCase.lean)), because `(2)` restricts $t \in (u, r)$ to $u < r$ and thus allows $1/p - \alpha/n < 1/q$ whenever $0 \leq \lambda < \mu < 1$ (equivalently $\lambda/p < \mu/q$). In particular, $I_\alpha : M^{p,\lambda}(0) \to M^{q,\mu}(0)$ remains strongly bounded by Theorem 1 across this wider exponent range (`Papers.arxiv_2302_09538.power_bounded_of_le`), even though condition `(3)` fails for every constant $C_4$. Equivalently, $\frac{1}{q} = \frac{1}{p} - \frac{\alpha}{n}$ and $\frac{\lambda}{p} = \frac{\mu}{q}$ do hold in the unweighted case $\lambda = \mu = 0$ (`Papers.arxiv_2302_09538.condOrlicz15_2_iff_condOrlicz15_power_of_zero`) or when `(3)` is imposed.

- **Lean counterexample & disproofs**:
  - `Papers.arxiv_2302_09538.power_condOrlicz15_2_not_condOrlicz15_witness` ([`PowerCase.lean`](Papers/arxiv_2302_09538/PowerCase.lean)) explicitly proves at $n = 2$, $\alpha = 1$, $\lambda = 1/8$, $\mu = 3/4$, $p = 3/2$, $q = 3$ (all standing assumptions $0 < \alpha < n$, $1 < p < q$, and $0 < \lambda, \mu < 1$ with $\lambda \neq \mu$ satisfied) that `CondPhi14` `(1)` and `CondOrlicz15_2` `(2)` both hold and `rieszPotentialReal 1` is strongly bounded from $M^{3/2, 1/8}(0)$ to $M^{3, 3/4}(0)$, while `CondOrlicz15` `(3)` fails for every constant $C_4$ and both $\frac{1}{q} = \frac{1}{p} - \frac{\alpha}{n}$ ($1/3 \neq 1/6$) and $\frac{\lambda}{p} = \frac{\mu}{q}$ ($1/12 \neq 1/4$) fail.
  - `Papers.arxiv_2302_09538.not_power_condOrlicz15_2_iff_condOrlicz15` and `Papers.arxiv_2302_09538.not_power_condOrlicz15_2_iff_condOrlicz15_of_condPhi14` ([`PowerCase.lean`](Papers/arxiv_2302_09538/PowerCase.lean)) formally refute the general equivalence claim between `(2)` and `(3)` in the power case (both unconditionally on $0 \le \lambda, \mu < 1$ and under `Theorem1ParamHyp` + `(1)`).

### 2. Upper-Branch Logarithmic Exponent Bound in Example 3 (`main.tex:588`, `arXiv:2302.09538v1`)

- **Source statement (`arXiv:2302.09538v1`, Section 2, Example 3, `main.tex:569–591`)**:
  Example 3 defines $\Phi^{-1}(u) = u^{1/p_2}(1 + \ln u)^{-b}$ for $u \geq 1$ (and $u^{1/p_1}(1 - \ln u)^a$ for $0 < u \leq 1$) under $1 < p_1 < p_2 < \infty$, $1 < q_1 < q_2 < \infty$, $0 < \lambda, \mu < 1$, $\frac{1}{p_i} - \frac{\alpha}{n} = \frac{1}{q_i}$ ($i = 1, 2$), $\frac{\lambda}{p_2} = \frac{\mu}{q_2}$, $\frac{\lambda}{p_1} < \frac{\mu}{q_1}$, $0 < a \leq \frac{1-\mu}{1-\lambda}(\frac{1}{q_1} - \frac{1}{q_2})$, and
  $$0 < b \leq \frac{1}{p_2}.$$

- **Mathematical analysis & sharp repair**:
  For $\Phi^{-1}$ to be the inverse of a Young or convex Orlicz function on $[0, \infty)$, $\Phi^{-1}$ must be concave on $(0, \infty)$. Differentiating $g(u) = u^{1/p_2}(1 + \ln u)^{-b}$ twice for $u > 1$ gives
  $$g''(u) = u^{1/p_2 - 2}(1 + \ln u)^{-b - 2}\Bigl[ -\frac{1}{p_2}\Bigl(1 - \frac{1}{p_2}\Bigr)(1 + \ln u)^2 + b\Bigl(1 - \frac{2}{p_2}\Bigr)(1 + \ln u) + b(b + 1) \Bigr].$$
  With $s = 1 - \frac{1}{p_2} \in (0, 1)$, the quadratic factor in $L = 1 + \ln u \geq 1$ takes its maximum at $L = 1$ (when $b \leq 1 - 1/p_2$) and evaluates at $L = 1$ to $(b + 1 - 1/p_2)^2 - (1 - 1/p_2) = b^2 + 2b(1 - 1/p_2) + (1 - 1/p_2)^2 - (1 - 1/p_2)$, which is $\leq 0$ across $[1, \infty)$ if and only if
  $$0 < b \leq \sqrt{1 - \frac{1}{p_2}} - \Bigl(1 - \frac{1}{p_2}\Bigr),$$
  matching the concavity threshold already imposed in Example 1 (`main.tex:536`). Whenever $p_2 > 1$, one has $\sqrt{1 - 1/p_2} - (1 - 1/p_2) < 1/p_2$ (for example, when $p_2 = 4/3$, the sharp threshold is $1/4$ while $1/p_2 = 3/4$), so the interval $(\sqrt{1 - 1/p_2} - (1 - 1/p_2),\, 1/p_2]$ is nonempty and yields a non-concave profile $\Phi^{-1}$ on $[1, \infty)$.

- **Lean counterexample, disproofs & repair**:
  - `Papers.arxiv_2302_09538.example3_not_youngFunction_of_sqrt_lt` and `Papers.arxiv_2302_09538.not_example3_orliczFun_of_printed_bounds` ([`ExamplesThree.lean`](Papers/arxiv_2302_09538/ExamplesThree.lean)) prove that for any $p_2 > 1$ and $b > \sqrt{1 - 1/p_2} - (1 - 1/p_2)$, no `IsYoungFunction` and no `MusielakOrliczSeq.OrliczFun` can have inverse `example3PhiInv p₁ p₂ a b` on $(0, \infty)$.
  - `Papers.arxiv_2302_09538.example3_errata_counterexample` ([`ExamplesThree.lean`](Papers/arxiv_2302_09538/ExamplesThree.lean)) instantiates this disproof at an explicit parameter tuple satisfying all printed assumptions of Example 3 ($n = 4$, $\alpha = 1$, $\lambda = 1/3$, $\mu = 1/2$, $p_1 = 6/5$, $p_2 = 4/3$, $q_1 = 12/7$, $q_2 = 2$, $a = 1/36$, $b = 1/2$, where $0 < b \leq 1/p_2 = 3/4$ holds while $\sqrt{1 - 1/p_2} - (1 - 1/p_2) = 1/4 < b$).
  - Under the sharp concavity condition $0 < b \leq \sqrt{1 - 1/p_2} - (1 - 1/p_2)$, `Papers.arxiv_2302_09538.example3PhiOrliczFun`, `Papers.arxiv_2302_09538.example3PsiOrliczFun`, `Papers.arxiv_2302_09538.example3_condPhi14`, `Papers.arxiv_2302_09538.example3_condOrlicz15_2`, `Papers.arxiv_2302_09538.example3_not_condOrlicz15`, `Papers.arxiv_2302_09538.example3_bounded`, `Papers.arxiv_2302_09538.example3_weak_bounded`, and the non-vacuity witness `Papers.arxiv_2302_09538.example3_nonvacuity_witness` (at $b = 1/8$) establish all conclusions of Example 3.

## Module Map

Root umbrella module: `Papers/arxiv_2302_09538/` (re-exporting all 12 modules under `Papers.arxiv_2302_09538`).

| Module | Source Coverage (`main.tex`) | Key Declarations |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2302_09538/Defs.lean) | Section 1 (`lines 56–107`): Young inverses, `Δ₂`, `M^{Φ, λ}(0)` | `youngInv`, `SatisfiesPaperDelta2`, `centralMorreyBallENorm`, `centralMorreyOrliczENorm`, `MemCentralMorreyOrlicz`, `memCentralMorreyOrlicz_zero_lam_iff` |
| [`WeakAndLemmaOne.lean`](Papers/arxiv_2302_09538/WeakAndLemmaOne.lean) | Section 1 (`lines 88–127`, Lemma 1) & Section 2 (`lines 136–140`) | `distFun`, `weakLuxemburgNorm`, `weakCentralMorreyOrliczENorm`, `MemWeakCentralMorreyOrlicz`, `memWeakCentralMorreyOrlicz_zero_lam_iff`, `lemma1_i`, `lemma1_ii`, `lemma1_ii_self`, `lemma1_iii_ball`, `lemma1_iii_global`, `rieszPotentialReal` |
| [`Properties.lean`](Papers/arxiv_2302_09538/Properties.lean) | Section 3 (`lines 603–721`): Proposition 1, central Morrey `(5)`, Proposition 2 | `shiftedUnitBallIndicator`, `proposition1`, `proposition1_norm`, `classical_centralMorrey_embedding`, `EmbeddingCondI`, `EmbeddingCondII`, `proposition2_bounded`, `proposition2`, `proposition2_nonvacuity_witness` |
| [`MorreyEmbeddings.lean`](Papers/arxiv_2302_09538/MorreyEmbeddings.lean) | Section 3 (`lines 645–655`, `(5)`) | `classicalMorreyENorm`, `memCentralMorreyOrlicz_powerYoung_of_memMorrey`, `classical_morrey_embedding`, `exists_memMorrey_not_memMorrey`, `classical_embeddings_and_properness` |
| [`Maximal.lean`](Papers/arxiv_2302_09538/Maximal.lean) | Section 2 (`lines 150–193`, `[MM15]` Thm 6(i)–(ii), Hedberg's Lemma 2) | `weakMaximalConst`, `mm15_theorem6_ii`, `mm15_theorem6_i`, `unitBallVolume`, `hedbergConstReal`, `lemma2_ennreal`, `lemma2` |
| [`Conditions.lean`](Papers/arxiv_2302_09538/Conditions.lean) | Section 2 (`lines 198–232, 315–454`): `(1)`, `(2)`, `(3)`, `(3) → (2)`, dyadic bounds | `CondPhi14`, `CondOrlicz15_2`, `CondOrlicz15`, `Theorem1ParamHyp`, `condOrlicz15_imp_condOrlicz15_2`, `far_rieszPotential_le`, `locallyIntegrable_rieszPotentialReal` |
| [`MainTheorem.lean`](Papers/arxiv_2302_09538/MainTheorem.lean) | Section 2 (`lines 196–216, 307–529`, Theorem 1(i)–(ii)) | `theorem1_i`, `theorem1_ii`, `theorem1_nonvacuity_witness` |
| [`PowerCase.lean`](Papers/arxiv_2302_09538/PowerCase.lean) | Section 2 (`lines 233–237`): power specialization & `(2)` vs `(3)` separation | `condPhi14_power_iff`, `condOrlicz15_power_iff`, `condOrlicz15_2_power_iff`, `power_bounded_of_le`, `power_bounded`, `power_condOrlicz15_2_not_condOrlicz15_witness`, `not_power_condOrlicz15_2_iff_condOrlicz15_of_condPhi14` |
| [`Remarks.lean`](Papers/arxiv_2302_09538/Remarks.lean) | Section 2 (`lines 246–304`, Remarks 1–4) | `remark1_condOrlicz15_2`, `remark1_weak`, `remark1_strong`, `remark2_not_condOrlicz15`, `remark2_strong`, `remark2_power`, `remark2_power_memLp`, `remark3_not_condOrlicz15_2`, `remark3_unbounded`, `remark4_not_condOrlicz15_2`, `remark4_unbounded_of_filter_liminf_pos`, `remark4_unbounded_of_tendsto_top`, `remark4_unbounded_power` |
| [`InverseOrlicz.lean`](Papers/arxiv_2302_09538/InverseOrlicz.lean) | Sections 1–2: inverse-defined Orlicz builders & log-power concavity | `satisfiesPaperDelta2_youngComplement_of_inv_mul_rpow_le`, `orliczFunOfInv`, `concaveOn_Ici_one_rpow_log_neg`, `not_concaveOn_Ioi_zero_of_eqOn_Ici_one_rpow_log_neg`, `piecewiseLogPowerInv`, `piecewiseLogPowerOrliczFun` |
| [`ExamplesOneTwo.lean`](Papers/arxiv_2302_09538/ExamplesOneTwo.lean) | Section 2 (`lines 531–566`, Examples 1 & 2) | `example1OrliczFun`, `example1_not_youngFunction_of_sqrt_lt`, `example1_bounded`, `example1_weak_bounded`, `example1_spanne_peetre`, `maxPowerOrliczFun`, `example2_condPhi14`, `example2_condOrlicz15_2`, `example2_not_condOrlicz15`, `example2_bounded` |
| [`ExamplesThree.lean`](Papers/arxiv_2302_09538/ExamplesThree.lean) | Section 2 (`lines 569–591`, Example 3) | `example3PhiInv`, `example3PsiInv`, `example3_not_youngFunction_of_sqrt_lt`, `example3_errata_counterexample`, `not_example3_orliczFun_of_printed_bounds`, `example3PhiOrliczFun`, `example3PsiOrliczFun`, `example3_condPhi14`, `example3_condOrlicz15_2`, `example3_not_condOrlicz15`, `example3_bounded`, `example3_weak_bounded` |
