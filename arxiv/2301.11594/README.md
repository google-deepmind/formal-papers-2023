# On Orlicz Classes Defined in Terms of Associated Weight Functions (`arXiv:2301.11594`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record verified statement discrepancies identified during formalization of the compiled source `Orlicz.tex` (`arXiv:2301.11594`, Gerhard Schindl, *On Orlicz classes defined in terms of associated weight functions*, Monatsh. Math. 204, 919–968, 2024).

### 1. Quantifier range in the right-derivative characterization of `≼≼_c` (Equation (3.13), lines 426–429 and 581–582)

- **Source location**: `Orlicz.tex` (`arXiv:2301.11594`), Section 3.1, Equation (3.13), lines 426–429 (and the remark following Theorem 4.1, lines 581–582).
- **Note**: The compiled source states that for $N$-functions $F_1, F_2$ with right derivatives $f_1, f_2$, the essentially-stronger relation
  $$F_1 \preceq\preceq_{\mathfrak{c}} F_2 \iff \forall K > 0\;\exists t_0 > 0\;\forall t \ge t_0:\; F_1(t) \le F_2(K t)$$
  is equivalent to
  $$\forall k > 1\;\exists t_1 > 0\;\forall t \ge t_1:\; f_1(t) \le k\, f_2(k t).$$
  The quantifier range $k > 1$ is too weak for the reverse implication (whereas the corresponding weight-sequence formulation on lines 581–582 already uses $\forall k > 0$).
- **Counterexample (verified in Lean)**: In `Papers/arxiv_2301_11594/NFunctionTheory.lean`, `Papers.arxiv_2301_11594.counterexample_rightderrelationstrong` takes the genuine $N$-function $F(x) = |x|^2 / 2$ (whose right derivative is $f(t) = t$). For every $k > 1$ and $t \ge 1$, $f(t) = t \le k^2 t = k\, f(k t)$ holds, yet $F \preceq\preceq_{\mathfrak{c}} F$ fails at $K = 1/2$ since $t^2 / 2 \le (t/2)^2 / 2$ has no solution for $t > 0$.
- **Amended statement (verified in Lean)**: `Papers.arxiv_2301_11594.orliczEssStronger_iff_rightDeriv` proves the sharp equivalence with $\forall k > 0$:
  $$F_1 \preceq\preceq_{\mathfrak{c}} F_2 \iff \forall k > 0\;\exists t_1 > 0\;\forall t \ge t_1:\; f_1(t) \le k\, f_2(k t),$$
  and `Papers.arxiv_2301_11594.OrliczEssStronger.imp_forall_gt_one_rightDeriv` retains the valid forward implication for $k > 1$. In `Papers/arxiv_2301_11594/FunctionComparison.lean`, `Papers.arxiv_2301_11594.comparisoncharact_essStronger_tfae` proves the four-way equivalence using $\forall k > 0$ uniformly.

### 2. Existence of a zero in the integral representation of a convex principal part (Theorem 3.9, Equation (3.16), lines 466–478)

- **Source location**: `Orlicz.tex` (`arXiv:2301.11594`), Section 3.2, Theorem 3.9 and Equation (3.16), lines 466–478.
- **Note**: Theorem 3.9 assumes only that $Q : [0, +\infty) \to [0, +\infty)$ is convex and satisfies $\lim_{t \to +\infty} Q(t)/t = +\infty$, and states that $Q$ admits the representation $Q(t) = \int_a^t q(s)\,ds$ (Equation (3.16)) where $a \ge 0$ satisfies $Q(a) = 0$. The existence of a zero $a \ge 0$ with $Q(a) = 0$ does not follow from convexity, nonnegativity, and superlinearity alone (and note that the proof of Proposition 3.10 on line 493 separately observes that $a = 0$ is not guaranteed in general).
- **Counterexample (verified in Lean)**: In `Papers/arxiv_2301_11594/PrincipalPart.lean`, `Papers.arxiv_2301_11594.counterexample_princthm_zero_repr` shows that $Q(t) = 1 + t^2$ is nonnegative, convex on $[0, \infty)$, and satisfies $Q(t)/t \to +\infty$, yet has no $a \ge 0$ with $Q(a) = 0$.
- **Amended statements (verified in Lean)**:
  - `Papers.arxiv_2301_11594.principalPart_exists` proves the existence of an $N$-function $F$ with principal part $Q$ and matching right derivative $f(t) = q(t)$ for all sufficiently large $t > 0$ unconditionally under the paper's stated hypotheses on $Q$ (without requiring a zero of $Q$).
  - `Papers.arxiv_2301_11594.principalPart_exists_of_exists_zero` additionally proves the full integral representation $Q(t) = \int_a^t q(s)\,ds$ with $t_0 > a \ge 0$ and $Q(a) = 0$ when $Q$ is continuous on $[0, \infty)$ and admits a zero $a \ge 0$. All weight-sequence applications (Corollary 3.12) satisfy $Q(0) = \varphi_{\omega_M}(0) = 0$ and continuity on $[0, \infty)$.

## Source & Attribution

- **Title**: *On Orlicz classes defined in terms of associated weight functions*
- **Author(s)**: Gerhard Schindl
- **Copyright**: Copyright © 2023 Gerhard Schindl (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.11594 (`arXiv:2301.11594v3`); DOI: https://doi.org/10.1007/s00605-024-01991-x; Monatsh. Math. 204, 919-968, 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all compiled mathematical definitions, lemmas, propositions, theorems, corollaries, examples, and remarks in Sections 1–7 of `Orlicz.tex` (`arXiv:2301.11594`, compiled lines 1–1916). Every declaration is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorems, zero `sorry`, and all paper-local declarations isolated in `namespace Papers.arxiv_2301_11594`.

The formalization builds directly on canonical shared carriers for ultradifferentiable weight sequences and $N$-functions:

- `Ultradifferentiable.IsWeightSeq`, `Ultradifferentiable.IsProperWeight`, `Ultradifferentiable.weightQuot`, `Ultradifferentiable.HasModerateGrowth`, `Ultradifferentiable.ExpEquiv`, `Ultradifferentiable.assocWeight`, `Ultradifferentiable.quotCount` (`PaperLib.Analysis.Ultradifferentiable.Weight`)
- `MeasureTheory.IsNFunction`, `MeasureTheory.nComplement`, `MeasureTheory.toYoungFunction`, `MeasureTheory.IsNFunction.nComplement` (`PaperLib.MeasureTheory.Function.NFunction`)
- `MeasureTheory.IsNFunction.nComplement_nComplement` (`PaperLib.Analysis.OrliczSobolev.Duality`)
- `MeasureTheory.ofRealYoung`, `MeasureTheory.SatisfiesAsympDelta2` (`PaperLib.MeasureTheory.Function.OrliczWeight`)

Two verified statement discrepancies in the source preprint (with compiling Lean counterexamples and amended theorems) are documented in `## Formalization Notes`.

## Section-to-Module Map

| Paper Section | Module | Summary of Formalized Content |
|:--- |:--- |:--- |
| Section 2 | `WeightSequences.lean` | Log-convex proper weight sequences (`IsLCWeight`), sequence operations (`weightPow`, `weightMul`, `weightConv`), Komatsu's Lemma 3.5 (`Σ_{M ⋆ L} = Σ_M + Σ_L`, `ω_{M ⋆ L} = ω_M + ω_L`), integral representation (`assocWeight_eq_integral_quotCount`), duality formula (`weight_eq_sSup_Ici_zero`), growth relations (`WeightDom`, `WeightPreceq`, `QuotCong`), Remark 2.2, and Braun–Meise–Taylor weight classes (`IsWeightFunW0`). |
| Section 2.1 Example & Section 7 examples | `WeightExamples.lean` | Gevrey sequences $G^s$ (`gevreySeq`), $q$-Gevrey power sequences $M^{q,n}$ (`qPowSeq`), power-logarithm weights $\omega_s$ (`powerLogWeight`), and the asymptotic equivalence $\omega_{M^{q,n}} \sim \omega_{n/(n-1)}$ (`assocWeight_qPowSeq_asymp`). |
| Section 1 & Section 3.1 | `NFunctionTheory.lean` | Orlicz classes and spaces (`orliczClass`, `orliczSpace`), right-continuous $N$-function densities (`IsNFunctionRightDensity`, `nFunctionOfRightDensity`, `nRightDeriv`, `isNFunction_iff_exists_rightDensity`), Orlicz growth relations (`OrliczPreceqC`, `OrliczEquivC`, `OrliczPreceq`, `OrliczEquiv`, `OrliczLittleO`, `OrliczEssStronger`, `OrliczCompStronger`, `OrliczRapidlyInc`), Lemma 3.3, Remark 3.5, Remark 3.6, and repaired right-derivative characterization of `OrliczEssStronger` (`counterexample_rightderrelationstrong`, `orliczEssStronger_iff_rightDeriv`). |
| Section 3.2 (Definition 3.8–Remark 3.11) | `PrincipalPart.lean` | Principal parts (`IsPrincipalPart`), Theorem 3.9 (`principalPart_exists`, `principalPart_exists_of_exists_zero`, `counterexample_princthm_zero_repr`), Proposition 3.10 (`principalPart_equiv_bounds`), and Remark 3.11. |
| Section 3.2 (associated $N$-functions) | `AssociatedNFunction.lean` | Exponential associated weight profiles (`phiAssocWeight`), failure of the $N$-function axioms (Remark 3.7), existence and canonical selection of associated $N$-functions (Corollary 3.12, Definition 3.14, `assocNFunction`), relation invariance (Corollary 3.13), and comparison with Young, strong Young, and Orlicz functions (Remark 3.15). |
| Section 4 | `FunctionComparison.lean` | Quotient/counting comparison (Theorem 4.1), big-$O$ comparison (Theorem 4.2), Remark 4.3, comparison under moderate growth (Theorem 4.4, Corollary 4.5), Remark 4.6, and quotient-ratio sufficiency criteria (Lemma 4.7, Lemma 4.8, Lemma 4.9). |
| Section 5 | `FromNFunctionToWeight.lean` | Weights from $N$-functions (`weightFromN`, `weightFromNInverse`), Legendre–Fenchel–Young conjugates (`lfyConjPhi`), associated weight sequences $M^G$ (`assocWeightSeq`), Theorem 5.2, converse equivalence for $M^{F_L}$ (Proposition 5.3), maximizer sequences (`IsWeightFromNMaxPoint`, `stdMaxPointSeq`), counting comparison (Proposition 5.4), and full equivalence chain (Theorem 5.5). |
| Section 6 | `ComplementaryDual.lean` | Right-inverses (`rightInv`) and integral representation of `nComplement`, Remark 6.2, complementary associated weight integrals (`gammaWeight`, `phiComplement`), Proposition 6.3, Theorem 6.4, Corollary 6.5, dual sequences (`dualSeq`), Proposition 6.6, Proposition 6.7, Theorem 6.8, `tildeGammaD`, `dualIntegralFun`, and Theorem 6.9. |
| Section 7 intro & general lemmas | `GrowthConditions.lean` | Abstract predicates (`SatisfiesDelta2Cond`, `SatisfiesNabla2Cond`, `SatisfiesDeltaSqCond`, `SatisfiesNablaSqCond`, `SatisfiesDelta3Cond`, `SatisfiesDeltaPrimeCond`), bridge to `MeasureTheory.SatisfiesAsympDelta2`, preservation under equivalence and principal parts, Lemma 7.1, $\Delta_2$–$\nabla_2$ duality (`IsNFunction.satisfiesDelta2Cond_nComplement_iff_nabla2`), Remark 7.6, and Lemma 7.17 (`IsNFunction.delta3_tfae`). |
| Sections 7.1 & 7.2 | `Delta2AndNabla2.lean` | Weight-sequence characterizations of $\Delta_2$ (Theorem 7.2, Example 7.3, Corollary 7.4, Corollary 7.5) and $\nabla_2$ (Theorem 7.7, Example 7.8, Corollary 7.9, Corollary 7.10). |
| Section 7.4 | `Delta3.lean` | Weight-sequence characterization of $\Delta_3$ (Theorem 7.18, `tildeOmega`), convolution closure (Corollary 7.19), separation of $\Delta_2 \wedge \nabla_2$ from $\Delta_3$ via $M^{q,n}$ (Corollary 7.20), $N$-function characterization via $M^G$ (Corollary 7.21), and quotient-sequence implications (Lemma 7.22, lines 1813–1830). |
| Section 7.3 | `DeltaSquare.lean` | Weight-sequence characterization of $\Delta^2$ (Lemma 7.11, Theorem 7.12, Corollary 7.13), Remark 7.14, Example 7.15, counterexample separations in Example 7.15, and the moderate-growth sufficiency criterion (Lemma 7.16). |
| Section 7.5 | `DeltaPrime.lean` | Weight-sequence formulation of $\Delta'$, Krasnosel'skii–Rutickii derivative criterion (`HasDeltaPrimeDerivCond`, Theorem 7.23, Corollary 7.24), failure for strictly increasing quotients (Proposition 7.25), and separation of $\Delta'$ from $(\Delta'_f)$ via $M^{q,n}$ (Corollary 7.26, lines 1906–1912). |
| Umbrella | `Papers/arxiv_2301_11594/` | Re-exports all 13 modules above as `Papers.arxiv_2301_11594`. |
