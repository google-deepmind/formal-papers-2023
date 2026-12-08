# Exploring Local Norms in Exp-concave Statistical Learning (`arXiv:2302.10726v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nikita Puchkin and Nikita Zhivotovskiy, *Exploring Local Norms in Exp-concave Statistical Learning* (`arXiv:2302.10726v2`, COLT 2023).

## Formalization Notes

The notes below record three mathematical discrepancies identified while formalizing Nikita Puchkin and Nikita Zhivotovskiy, *Exploring Local Norms in Exp-concave Statistical Learning* (`arXiv:2302.10726v2`, COLT 2023; `main.tex`). Each item below is backed by compiling Lean 4 counterexamples under standard Lean axioms in [`Errata.lean`](Papers/arxiv_2302_10726/Errata.lean) and by sharp amended statements or proofs in the main formalization.

---

### 1. Strong Convexity Constant for Logistic Regression (`ex:logreg`, lines 215–225)

- **Compiled statement (`arXiv:2302.10726v2`, `main.tex`, lines 221–225)**:
  States that $u \mapsto \log(1 + e^u)$ is $1$-Lipschitz and $e^{-BR}$-strongly convex on $[-BR, BR]$, and concludes that logistic loss $f(w, (x, y)) = \log(1 + e^{-y \langle w, x \rangle})$ satisfies Assumption `as:sc` on $\mathcal{W} = \overline{B}(0, B)$ (with feature support $\|x\| \le R$, $y \in \{-1, 1\}$) with $\mathsf{H} = \frac{1}{n} \sum_{i=1}^n X_i X_i^\top$, $\sigma = e^{-BR}$, and $L = 1$.
- **Note**:
  Since $\frac{\mathrm{d}^2}{\mathrm{d}u^2} \log(1 + e^u) = \frac{e^u}{(1 + e^u)^2}$ attains its minimum on $[-BR, BR]$ at $\pm BR$, the sharp strong convexity modulus is
  $$\frac{e^{-BR}}{(1 + e^{-BR})^2} < e^{-BR}$$
  whenever $B, R \ge 0$, differing from $e^{-BR}$ by the factor $(1 + e^{-BR})^2 \in (1, 4]$. At $B = R = 1$, $u \mapsto \log(1 + e^u)$ fails $e^{-1}$-strong convexity at $u = -1$, $v = 1$, $\alpha = \frac{1}{2}$, and Assumption `as:sc` fails at $\sigma = e^{-1}, L = 1$ even for $d = n = 1$ with deterministic observation $(1, 1)$.
- **Counterexamples (`Errata.lean`)**:
  - `erratum_logreg_strongConvex_false`: proves $\neg\,\mathrm{StrongConvexOn}([-1, 1], e^{-1}, u \mapsto \log(1 + e^u))$.
  - `erratum_logreg_witness_assumptions` and `erratum_logreg_hasLocalNormCondition_false`: verify all standing assumptions of Example `ex:logreg` at $d = n = B = R = 1$ and prove $\neg\,\mathrm{HasLocalNormCondition}(\delta_{(e_0, 1)}, \overline{B}(0, 1), \mathrm{logregLoss}, \mathrm{sampleCovMatrix}, e^{-1}, 1)$.
- **Repair (`Examples.lean`)**:
  `log1pExp_strongConvexOn` and `logreg_hasLocalNormCondition_sharp` prove the sharp modulus $\sigma = e^{-BR} / (1 + e^{-BR})^2$, while `log1pExp_strongConvexOn_quarter` and `logreg_hasLocalNormCondition` prove the global lower-bound modulus $\sigma = e^{-BR} / 4$. Applying Theorem `th:excess_risk` (`logreg_excessRisk_high_prob_bound_sharp` and `logreg_excessRisk_high_prob_bound`) recovers equation `eq:logisticregression`, $O(e^{BR}(d + \log(1/\delta))/n)$, up to a universal constant factor of at most $4$.

---

### 2. Boundary Regimes in Corollary `co:strongly_convex` (lines 240–246)

- **Compiled statement (`arXiv:2302.10726v2`, `main.tex`, lines 240–246)**:
  Under $\sigma$-strong convexity and $L$-Lipschitzness of $f(\cdot, z)$ on a compact convex set $\mathcal{W} \subset \mathbb{R}^d$, states that for any $\delta \in (0, 1)$, with probability at least $1 - \delta$,
  $$F(\widehat{w}) - F(w^*) \lesssim \frac{L^2 \min\{d + \log(1/\delta),\; \log n \log(1/\delta)\}}{\sigma n}.$$
- **Note**:
  Without restricting $n \ge 2$ and bounding $\delta$ away from $1$, the right-hand side vanishes at $n = 1$ (since $\log 1 = 0$) and tends to $0$ as $\delta \to 1^-$ for any fixed $n \ge 2$ (since $\log(1/\delta) \to 0$), whereas ERM incurs strictly positive excess risk with positive probability on nontrivial distributions.
- **Counterexamples (`Errata.lean`)**:
  - `erratum_strongly_convex_min_n_one_false`: using clamped squared loss $f(w, z) = (w - \max(-1, \min(1, z)))^2 / 2$ on $\mathcal{W} = [-1, 1]$ ($d = 1, \sigma = 1, L = 2$) under $P = \frac{1}{2}(\delta_{-1} + \delta_1)$, provides a counterexample to the literal quantifier at $n = 1, \delta = 1/2$.
  - `erratum_strongly_convex_min_delta_near_one_false`: for $n \ge 2$ ($n = 2, d = 1$) under $P = \frac{1}{3}\delta_1 + \frac{2}{3}\delta_{-1}$ with $\delta = \exp(-1 / (100 C))$, provides a counterexample to the literal quantifier as $\delta \to 1^-$.
- **Repair (`StronglyConvexERM.lean`)**:
  - `stronglyConvexLip_excessRisk_min_bound`: establishes the unconditional bound for all $n \ge 1$ and $\delta \in (0, 1)$ with $\min\{d + \log(1/\delta),\; \max(1, \log n) \max(1, \log(1/\delta))\}$.
  - `stronglyConvexLip_excessRisk_min_bound_of_two_le`: proves the literal $\min\{d + \log(1/\delta),\; \log n \log(1/\delta)\}$ bound whenever $n \ge 2$ and $0 < \delta \le e^{-1}$.

---

### 3. Fixed-$\mathsf{H}$ Ghost-Sample Swap in Appendix `app:offset_symmetrization_proof` (lines 754–767)

- **Compiled proof step (`arXiv:2302.10726v2`, `main.tex`, lines 754–767)**:
  After introducing an independent ghost sample $Z_1', \dots, Z_n'$ with matrix $\mathsf{H}' = \mathsf{H}(Z_1', \dots, Z_n')$, asserts that for every realization of i.i.d. Rademacher signs $\varepsilon_1, \dots, \varepsilon_n$,
  $$(P_n' - P_n)\varepsilon(f(w, Z) - f(w^*, Z)) - \frac{\sigma}{8}\bigl(\|w - w^*\|_{\mathsf{H}'}^2 + \|w - w^*\|_{\mathsf{H}}^2\bigr)$$
  (and likewise its supremum over $w \in \mathcal{W}$) has the same distribution as for $\varepsilon \equiv 1$.
- **Note**:
  Under Assumption `as:sc` (`main.tex`, lines 140–158), $\mathsf{H} = \mathsf{H}(S)$ is an arbitrary sample-dependent positive semidefinite matrix with no additivity or coordinate-swap symmetry requirement. Exchanging coordinate $i$ between $S$ and $S'$ when $\varepsilon_i = -1$ simultaneously modifies $\mathsf{H}(S)$ and $\mathsf{H}(S')$, so keeping $(\mathsf{H}, \mathsf{H}')$ fixed while introducing Rademacher signs $\varepsilon_i$ need not preserve the joint distribution (though it holds when $\|w - w^*\|_{\mathsf{H}(S)}^2 + \|w - w^*\|_{\mathsf{H}(S')}^2$ is invariant under coordinatewise swaps, such as empirical covariance matrices $\frac{1}{n} \sum_{i=1}^n X_i X_i^\top$).
- **Counterexamples (`Errata.lean`)**:
  For $d = 1, n = 2$, $\mathcal{W} = [-1, 1]$, quadratic loss $f(w, z) = (w - z)^2/2$, $P = \frac{1}{2}(\delta_{-1} + \delta_1)$, and the non-additive PSD matrix $\mathsf{H}(S) = [1 / (1 + (S_0 - S_1)^2)]$ (which satisfies `HasLocalNormCondition` with $\sigma = 1, L = 5$):
  - `erratum_offset_symmetrization_fixed_H_swap_false`: proves that the pushforward measures of `offsetGhostDiff` at $\varepsilon = (-1, 1)$ and $\varepsilon = (1, 1)$ differ on $(7/4, \infty)$.
  - `erratum_offset_symmetrization_fixed_H_sup_swap_false`: proves the same discrepancy for the supremum `offsetGhostDiffSup` over $\mathcal{W}$.
- **Repair (Lemma `lem:offset_symmetrization` holds as stated; `SymmetrizationEnvelope.lean`, `Symmetrization.lean`)**:
  Lemma `lem:offset_symmetrization` (`integral_comp_excessRisk_le_offsetRademacherSup`) itself requires no extra hypothesis on $\mathsf{H}(S)$. Our formal proof bypasses the fixed-$\mathsf{H}$ swap by symmetrizing the sample-additive midpoint convexity defect `midpointDefect f wStar w z = (1/2) * f w z + (1/2) * f wStar z - f ((w + wStar)/2) z` instead (which is invariant under coordinatewise swaps between $S$ and $S'$), and passing back to $\frac{\sigma}{8}\|w - w^*\|_{\mathsf{H}(S)}^2$ after symmetrization via `seminorm_le_empiricalExpectation_midpointDefect`.

## Source & Attribution

- **Title**: *Exploring Local Norms in Exp-concave Statistical Learning*
- **Author(s)**: Nikita Puchkin, Nikita Zhivotovskiy
- **Copyright**: Copyright © 2023 Nikita Puchkin, Nikita Zhivotovskiy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.10726 (`arXiv:2302.10726v2`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage (`arXiv:2302.10726v2`)**: Formalizes the full analytical and probabilistic chain of the compiled paper inside `namespace Papers.arxiv_2302_10726`:
  - Core definitions and Assumption `as:sc` (`HasLocalNormCondition`), matrix-induced seminorms `psdSeminorm`, and risk functionals (`Defs.lean`).
  - Spectral square-root pseudoinverse projection bounds and volumetric covering numbers of local seminorm balls $\mathcal{W}[0, r]$ (`lem:covering`, `Covering.lean`).
  - Exponential concavity of $\widehat{F}$ (`prof:exp-concavity`), quadratic growth around ERMs, and uniform almost sure boundedness $|f(w, Z) - f(w^*, Z)| \le 4 L^2 / \sigma$ (`prop:boundedness`, `eq:hat_f_bound`, `Properties.lean`).
  - Localized Dudley entropy integral chaining (`DudleyLocal.lean`) and Bousquet–Talagrand logarithmic MGF bounds on local seminorm balls (`lem:local_chaining`, `LocalChaining.lean`).
  - Quadratic growth, midpoint convexity defects, and offset Rademacher symmetrization (`lem:offset_symmetrization`, `SymmetrizationEnvelope.lean`, `Symmetrization.lean`).
  - Dyadic seminorm shell peeling and exponential moment control (`th:exp_moment`, `ExpMoment.lean`).
  - Main high-probability excess risk bound $F(\widehat{w}) - \min_{w \in \mathcal{W}} F(w) \lesssim \frac{L^2 (d + \log(1/\delta))}{\sigma n}$ (`th:excess_risk`, `ExcessRisk.lean`).
  - Full proof of the cited Klochkov–Zhivotovskiy (2021) uniform-stability excess risk bound (`eq:klzh`) under standard Lean axioms and Corollary `co:strongly_convex` (`StronglyConvexERM.lean`).
  - Generalized linear models (`eq:glm_loss`), linear regression with squared loss, and logistic regression (`ex:logreg`, `eq:logisticregression`, `Examples.lean`).
- **Source Discrepancies & Repairs**: Three mathematical discrepancies identified in `arXiv:2302.10726v2`—the logistic regression strong convexity constant in `ex:logreg`, the boundary regimes $n = 1$ and $\delta \to 1^-$ in `co:strongly_convex`, and the fixed-$\mathsf{H}$ swap step in `app:offset_symmetrization_proof`—have machine-checked counterexamples in [`Errata.lean`](Papers/arxiv_2302_10726/Errata.lean) and verified repairs/bypasses in [`Examples.lean`](Papers/arxiv_2302_10726/Examples.lean), [`StronglyConvexERM.lean`](Papers/arxiv_2302_10726/StronglyConvexERM.lean), and [`Symmetrization.lean`](Papers/arxiv_2302_10726/Symmetrization.lean); see `## Formalization Notes`.

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2302_10726/`](Papers/arxiv_2302_10726/) | Root umbrella re-exporting all 12 paper modules |
| [`Defs.lean`](Papers/arxiv_2302_10726/Defs.lean) | Seminorms, risks, `IsERM`, `IsPopMinimizer`, `HasLocalNormCondition`, `StrongConvexLipCondition`, multiplier processes |
| [`Covering.lean`](Papers/arxiv_2302_10726/Covering.lean) | Spectral square-root pseudoinverse identities and `lem:covering` |
| [`Properties.lean`](Papers/arxiv_2302_10726/Properties.lean) | `prof:exp-concavity`, continuity, ERM localization, `prop:boundedness` |
| [`DudleyLocal.lean`](Papers/arxiv_2302_10726/DudleyLocal.lean) | Localized Dudley entropy integral chaining (`eq:dudley`, `eq:sup_expectation`) |
| [`LocalChaining.lean`](Papers/arxiv_2302_10726/LocalChaining.lean) | Bousquet–Talagrand log-MGF bounds on $\mathcal{W}[0, r]$ (`lem:local_chaining`) |
| [`SymmetrizationEnvelope.lean`](Papers/arxiv_2302_10726/SymmetrizationEnvelope.lean) | `eq:sc_opt1`, `eq:sc_opt2`, midpoint convexity defect, excess-risk envelope |
| [`Symmetrization.lean`](Papers/arxiv_2302_10726/Symmetrization.lean) | Offset empirical symmetrization (`lem:offset_symmetrization`) |
| [`ExpMoment.lean`](Papers/arxiv_2302_10726/ExpMoment.lean) | Dyadic shell peeling and exponential moment bound (`th:exp_moment`) |
| [`ExcessRisk.lean`](Papers/arxiv_2302_10726/ExcessRisk.lean) | Main high-probability excess risk theorem (`th:excess_risk`) |
| [`StronglyConvexERM.lean`](Papers/arxiv_2302_10726/StronglyConvexERM.lean) | Unique measurable ERM, uniform stability, `eq:klzh`, and `co:strongly_convex` |
| [`Examples.lean`](Papers/arxiv_2302_10726/Examples.lean) | GLM framework (`eq:glm_loss`), linear regression, logistic regression (`ex:logreg`, `eq:logisticregression`) |
| [`Errata.lean`](Papers/arxiv_2302_10726/Errata.lean) | Machine-checked counterexamples documented in `## Formalization Notes` |

Supporting reusable probability modules introduced in `PaperLib`:
- `PaperLib.Probability.Concentration.MomentMcDiarmid` ($L^q$ McDiarmid inequality via Moment Efron–Stein)
- `PaperLib.Probability.Concentration.DyadicBlockMoment` (dyadic block conditional expectations and half-block $L^q$ step bounds)
- `PaperLib.Probability.Concentration.ConditionalMomentBound` (Bousquet–Klochkov–Zhivotovskiy $L^q$-moment bound for conditionally mean-zero bounded-difference sums)
- `PaperLib.Probability.EmpiricalProcess.BousquetMGF` (Bousquet's log-MGF inequality for non-identically distributed sums and Rademacher multipliers)

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2302_10726'
```
