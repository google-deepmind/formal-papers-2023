# Formalization of `arxiv-2303.16713`: *Maximal operator in Hölder spaces*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Source:** Piotr Michał Bies, Michał Gaczkowski, and Przemysław Górka, *Maximal operator in Hölder spaces* (`arXiv:2303.16713v1`, `HLMaximalFunctionJFA.tex`).

## Formalization Notes

One repaired domain-exponent bound in Section 4, Theorem 4.1 of `arXiv:2303.16713v1` ($\alpha : X \to (0, \delta]$ in place of $\alpha : X \to (0, 1]$), with counterexample and adjusted formulation documented in `## Formalization Notes` and formalized in `ExponentSharpness.lean` and `Continuity.lean`.

**Paper:** Piotr Michał Bies, Michał Gaczkowski, and Przemysław Górka, *Maximal operator in Hölder spaces*
(`arXiv:2303.16713v1`, `HLMaximalFunctionJFA.tex`).

### Theorem 4.1 — Missing Upper Bound $\alpha(x) \le \delta$ on the Domain Variable Exponent

### 1. Exact Source Location

- **Statement:** `HLMaximalFunctionJFA.tex` (`arXiv:2303.16713v1`), Section 4 (*Continuity of the maximal operator*), Theorem 4.1 (unlabelled `\begin{tw}`), lines 415–421:
  > Let $\delta \in (0, 1]$ and $(X, d, \mu)$ satisfies the $\delta$-annular property. If $\alpha : X \rightarrow (0,1]$ and $\beta : X \rightarrow [0,1]$ satisfy $\sup_{x \in X} \beta(x)/\alpha(x)<1$, then the operator
  > $$M:C^{0,\alpha(\cdot)}(X)\rightarrow C^{0,\beta(\cdot)}(X)$$
  > is continuous.
- **Proof:** `HLMaximalFunctionJFA.tex` (`arXiv:2303.16713v1`), lines 422–444, specifically lines 423 and 429, which invoke Theorem 3.1 (lines 154–160):
  - Line 423: *"Therefore, due to Theorem 3.1 we get $M:C^{0,\alpha(\cdot)}(X)\rightarrow C^{0,\beta(\cdot)}(X)$ is bounded."*
  - Line 429: *"By Theorem 3.1 we know that sequence $\{Mf_n\}$ is bounded in $C^{0,\alpha(\cdot)}(X)$..."*

### 2. Mathematical Diagnosis

Theorem 3.1 (lines 154–160) explicitly assumes $\alpha : X \to [0, \delta]$ in order for $M$ to map $C^{0,\alpha(\cdot)}(X)$ boundedly into $C^{0,\alpha(\cdot)}(X)$ under the $\delta$-annular decay property, because $\delta$-annular decay controls thin-annulus measure ratios only at exponent $\delta$ ($K \varepsilon^\delta$). In the statement of Theorem 4.1 (line 416), the codomain of $\alpha$ was inadvertently written as $(0, 1]$ instead of $(0, \delta]$, even though lines 423 and 429 immediately apply Theorem 3.1 to $C^{0,\alpha(\cdot)}(X)$.

Whenever $0 < \delta < \beta(x) < \alpha(x) \le 1$, the un-amended statement of Theorem 4.1 is **not valid under the stated hypotheses**: a compact metric Borel measure space $(X, d, \mu)$ satisfying the $\delta$-annular decay property can carry singular density cusps of order $|t - t_0|^{\delta - 1}$, causing the centered Hardy–Littlewood maximal function $Mf$ of a bounded Lipschitz ($\alpha \equiv 1$) function $f \in C^{0,\alpha(\cdot)}(X)$ to exhibit a one-sided cusp of exact Hölder order $\delta$ and thus fail even to belong to $C^{0,\beta(\cdot)}(X)$ for any $\beta > \delta$.

### 3. Compiling Lean Disproof of the Un-amended Statement

`Papers/arxiv_2303_16713/ExponentSharpness.lean` provides a complete, `sorry`-free standard Lean axioms disproof satisfying **all** remaining original hypotheses of Theorem 4.1 on $X = [0, 3]$ (`Set.Icc (0 : ℝ) 3`) with $\delta = 1/2 \in (0, 1]$, $\alpha \equiv 1 : X \to (0, 1]$, and $\beta \equiv 3/4 : X \to [0, 1]$ ($\sup_{x \in X} \beta(x)/\alpha(x) = 3/4 < 1$):

- **Measure construction:** $\mu = \nu_1 + \nu_{23}$, where $\nu_1$ is the pushforward of Lebesgue measure on $[0, \sqrt{3}]$ under $s \mapsto s^2$ (density $\frac{1}{2} t^{-1/2}$) and $\nu_{23}$ is the pushforward of Lebesgue measure on $[-\sqrt{2}, 1]$ under $s \mapsto 2 + s|s|$ (density $\frac{1}{2}|t - 2|^{-1/2}$). Both pushforwards satisfy the $(1/2)$-annular decay property, and $\mu$ is a finite, atomless, open-positive Borel measure on $[0, 3]$ satisfying `HasAnnularDecay μ (1 / 2)` and `IsFiniteMeasureOnBounded μ`.
- **Lipschitz input and square-root cusp:** For $f(x) = \max(0, 1 - 4x) \in C^{0,1}([0, 3])$, the centered ball average at $x_0 = 1$ attains its global supremum uniquely at radius $r = 1$, where $M f(1) = q_0 \in (1/9, 1/6)$. At $x_h = 1 + h$ ($0 < h \le 1/16$), every radius $r > 0$ either misses mass near $0$ or crosses the $|t - 2|^{-1/2}$ singularity at $t = 2$, yielding
  $$M f(1 + h) \le M f(1) - \frac{1}{45}\sqrt{h}.$$
  Consequently $Mf \notin C^{0, 3/4}([0, 3])$, and no operator $T : C^{0,1}([0, 3]) \to C^{0,3/4}([0, 3])$ (continuous or otherwise) represents $M$.
- **Disproof declarations** (`Papers/arxiv_2303_16713/ExponentSharpness.lean`):
  - `Papers.arxiv_2303_16713.exists_hasAnnularDecay_not_memVarHolder_realMaximalFunction`
  - `Papers.arxiv_2303_16713.not_forall_exists_continuous_maximal_of_alpha_le_one`

### 4. Sharp Amended Theorem

Restricting $\alpha$ in Theorem 4.1 from $\alpha : X \to (0, 1]$ to $\alpha : X \to (0, \delta]$ (`0 < α x` and `α x ≤ δ` for all $x \in X$) matches Theorem 3.1 as invoked at lines 423 and 429 of the authors' proof, and lines 422–444 go through verbatim. Even more generally, for arbitrary $\alpha : X \to (0, \infty)$, continuity of $M : C^{0,\alpha(\cdot)}(X) \to C^{0,\beta(\cdot)}(X)$ holds whenever $\sup_{x \in X} \beta(x) / \min(\alpha(x), \delta) < 1$.

- **Repaired declarations** (`Papers/arxiv_2303_16713/Continuity.lean`):
  - `Papers.arxiv_2303_16713.continuous_maximalVariableHolderLower` (adjusted formulation $0 < \alpha(x) \le \delta$)
  - `Papers.arxiv_2303_16713.continuous_maximalVariableHolderLower_of_sSup_lt_one` (guarded real `sSup` form on nonempty $X$)
  - `Papers.arxiv_2303_16713.continuous_maximalVariableHolderMin` (generalized truncated-exponent form $\sup_{x \in X} \beta(x) / \min(\alpha(x), \delta) < 1$)

## Source & Attribution

- **Title**: *Maximal operator in Hölder spaces*
- **Author(s)**: Piotr Michał Bies, Michał Gaczkowski, Przemysław Górka
- **Copyright**: Copyright © 2023 Piotr Michał Bies, Michał Gaczkowski, Przemysław Górka (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.16713 (`arXiv:2303.16713v1`; journal DOI: https://doi.org/10.1007/s00229-026-01695-6)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory and umbrella module `Papers/arxiv_2303_16713/` contain a complete, `sorry`-free Lean 4 formalization of `arXiv:2303.16713v1` on canonical metric measure space and variable-exponent Hölder carriers, with all paper declarations scoped inside `namespace Papers.arxiv_2303_16713`:

- **Shared `PaperLib` Foundations:**
  - `PaperLib/Analysis/Holder/VariableExponent.lean` (`TauCeti.VariableHolderSpace`, `TauCeti.MemVarHolder`, `TauCeti.varHolderSeminorm`, constant-exponent linear isometry `TauCeti.VariableHolderSpace.constLIE` with `TauCeti.HolderSpace`, scale inclusion `ofExponentLeCLM`, multiplicative seminorm interpolation `varHolderSeminorm_le_interpolate`, and uniform-gap sequential convergence `tendsto_ofExponentLeCLM`).
  - `PaperLib/Analysis/MetricMeasure/AnnularDecay.lean` (`MeasureTheory.IsFiniteMeasureOnBounded`, Buckley's $\delta$-annular decay `MeasureTheory.HasAnnularDecayWith` and `MeasureTheory.HasAnnularDecay`, the real-valued centered Hardy–Littlewood maximal operator `MeasureTheory.realMaximalFunction`, and Górka's 2021 $C_b(X)$-continuity theorem `MeasureTheory.continuous_realMaximalFunction_of_hasAnnularDecay` / `MeasureTheory.maximalBCF`, proved directly under standard Lean axioms).

- **Paper Modules (`Papers/arxiv_2303_16713/`):**
  - `Boundedness.lean` (Section 3, Theorem 3.1, lines 152–410): quantitative small-scale inequality (Section 3, lines 179–181), variable-exponent seminorm bound (Section 3, lines 169–171), bundled operators `Papers.arxiv_2303_16713.maximalVariableHolder` and `Papers.arxiv_2303_16713.maximalHolder`, boundedness theorem `Papers.arxiv_2303_16713.exists_pos_norm_maximalVariableHolder_le`, and a discontinuous variable-exponent non-vacuity witness on $(\mathbb{R}, \mathrm{volume})$ touching both $0$ and $1$.
  - `Continuity.lean` (Section 4, Continuity Theorem 4.1 lines 415–444 and Endpoint Discontinuity Theorem 4.2 lines 445–447, 549–555): bundled operator `Papers.arxiv_2303_16713.maximalVariableHolderLower`, sharp repaired continuity theorem `Papers.arxiv_2303_16713.continuous_maximalVariableHolderLower` (plus guarded real-`sSup` form and generalized $\min(\alpha(x), \delta)$ form `Papers.arxiv_2303_16713.continuous_maximalVariableHolderMin`), non-constant variable-exponent witness on $(\mathbb{R}, \mathrm{volume})$, and endpoint discontinuity on $C^{0,1}(\mathbb{R})$ (`Papers.arxiv_2303_16713.exists_tendsto_holderSpace_one_and_not_tendsto_maximal`, `Papers.arxiv_2303_16713.exists_tendsto_variableHolderSpace_one_and_not_tendsto_maximal`, `Papers.arxiv_2303_16713.not_continuous_maximalHolder_one_real`, `Papers.arxiv_2303_16713.not_continuous_maximalVariableHolder_one_real`).
  - `PeriodicDiscontinuity.lean` (Section 4, Lemma 4.1 and sawtooth calculations lines 450–548): symmetric interval average `Papers.arxiv_2303_16713.symmIntervalAverage` with $r = 0$ convention, periodic attainment lemma `Papers.arxiv_2303_16713.exists_mem_Icc_realMaximalFunction_eq_symmIntervalAverage`, $2$-periodic sawtooth map `Papers.arxiv_2303_16713.sawtoothHolder` and shifted sequence `Papers.arxiv_2303_16713.sawtoothShiftSeq`, explicit maximal evaluations on $[0, 1]$ and at $1/2$, test-point comparison (Section 4), and difference-quotient lower bounds.
  - `ExponentSharpness.lean` (formalization notes disproof for un-amended Theorem 4.1): pushforward Borel measure $\mu = \nu_1 + \nu_{23}$ on $X = [0, 3]$ satisfying $(1/2)$-annular decay where $f(x) = \max(0, 1 - 4x) \in C^{0,1}([0, 3])$ satisfies $Mf \notin C^{0,3/4}([0, 3])$ (`Papers.arxiv_2303_16713.exists_hasAnnularDecay_not_memVarHolder_realMaximalFunction`, `Papers.arxiv_2303_16713.not_forall_exists_continuous_maximal_of_alpha_le_one`).
