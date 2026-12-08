# Controlled Finite Continuous Frames (`arXiv:2310.05992v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of
*Controlled finite continuous frames* by Hafida Massit, Mohamed Rossafi, and Choonkil Park
(`arXiv:2310.05992v1`, `arXiv math.FA (2023)`).

## Formalization Notes

The notes below record mathematical discrepancies between compiled statements in
`main.tex` (`arXiv:2310.05992v1`, *Controlled finite continuous
frames* by Hafida Massit, Mohamed Rossafi, and Choonkil Park) and their mathematically sound
formulations verified in Lean 4 under standard Lean axioms. Every discrepancy below is accompanied
by a compiling counterexample on genuine Hilbert spaces in
[`ExamplesAndErrata.lean`](Papers/arxiv_2310_05992/ExamplesAndErrata.lean) and a proved repair in
[`ControlledFrames.lean`](Papers/arxiv_2310_05992/ControlledFrames.lean) or
[`GramianAndParseval.lean`](Papers/arxiv_2310_05992/GramianAndParseval.lean).

---

### 1. Proposition 2.6 (`main.tex`, lines 230–261)

- **Compiled statement**: If $\{F_\varsigma\}_{\varsigma \in \mathfrak{A}}$ is a $V$-controlled
  integral frame for $\mathcal{H}$ and $V \in GL(\mathcal{H})$, then $\{F_\varsigma\}_\varsigma$
  is a continuous frame and $V S_F = S_F V$, with
  $$\int_{\mathfrak{A}} \langle f, F_\varsigma \rangle V F_\varsigma \, d\mu(\varsigma) = \int_{\mathfrak{A}} \langle f, V F_\varsigma \rangle F_\varsigma \, d\mu(\varsigma).$$
- **Note**: While every $V$-controlled continuous frame with $V \in GL(\mathcal{H})$ is
  indeed an ordinary continuous frame, neither $V S_F = S_F V$ nor the symmetric weak-integral
  identity holds in general without assuming $V$ is self-adjoint and commutes with $S_F$ (indeed,
  the text immediately following Proposition 2.6 on line 263 notes that $V S_F = S_F V$ need not
  hold, and the proof on lines 240–254 uses $V^{1/2}$ and $V^{-1/2}$).
- **Counterexample**: [`counterexample_prop2_6_commute`](Papers/arxiv_2310_05992/ExamplesAndErrata.lean) constructs
  $H = \mathbb{R}^2$ (`EuclideanSpace ℝ (Fin 2)`), $\mathfrak{A} = \mathrm{Fin}\, 2$ with counting
  measure, $F_0 = (1, 0)$, $F_1 = (0, 2)$, and $V = \begin{pmatrix} 2 & 1 \\ 1 & 2 \end{pmatrix} \in GL^+(\mathbb{R}^2)$.
  Then $F$ is a $V$-controlled continuous frame (with bounds $1/2$ and $10$), yet
  $V S_F = \begin{pmatrix} 2 & 4 \\ 1 & 8 \end{pmatrix} \ne \begin{pmatrix} 2 & 1 \\ 4 & 8 \end{pmatrix} = S_F V$.
- **Formalization**:
  - [`isContinuousFrame_of_isControlledFrame`](Papers/arxiv_2310_05992/ControlledFrames.lean) proves the unconditional
    implication that every $V$-controlled continuous frame with $V \in GL(\mathcal{H})$ is a
    continuous frame.
  - [`isContinuousFrameWithBounds_of_isControlledFrameWithBounds_of_commute`](Papers/arxiv_2310_05992/ControlledFrames.lean)
    establishes explicit frame bounds $A_0 / \|V^{1/2}\|^2$ and $B_0 \|V^{-1/2}\|^2$ when
    $V \in GL^+(\mathcal{H})$ commutes with $S_F$.
  - [`controlledFrameOp_eq_adjoint_controlled`](Papers/arxiv_2310_05992/ControlledFrames.lean) proves the symmetric weak
    integral identity when $V$ is self-adjoint and commutes with $S_F$.

---

### 2. Example 2.7 (`main.tex`, lines 265–289)

- **Compiled statement**: For $\{F_\varsigma\}_\varsigma = \{\binom{1}{\varsigma}\}$ on
  $\mathbb{R}^2$ over $\mathfrak{A} = [0, 1]$ with Lebesgue measure and
  $V = \begin{pmatrix} 1 & 1 \\ -1 & 1 \end{pmatrix}$, the text writes
  $S_F = \begin{pmatrix} 1 & 1/2 \\ -1/2 & 1/3 \end{pmatrix}$ and
  $\langle S_{VF}\binom{x}{y}, \binom{x}{y}\rangle = \frac{1}{2}x^2 - \frac{y^2}{2} - \frac{2}{3}xy$,
  concluding that $\{F_\varsigma\}$ is a $V$-controlled integral frame with $V S_F \ne S_F V$.
- **Note**:
  1. The continuous frame operator of $F_\varsigma = \binom{1}{\varsigma}$ is self-adjoint:
     $S_F = \int_0^1 \begin{pmatrix} 1 & \varsigma \\ \varsigma & \varsigma^2 \end{pmatrix} d\varsigma = \begin{pmatrix} 1 & 1/2 \\ 1/2 & 1/3 \end{pmatrix}$
     (the $(2, 1)$ entry in line 277 has a sign typo $-1/2$).
  2. With the true $S_F$ and $V = \begin{pmatrix} 1 & 1 \\ -1 & 1 \end{pmatrix}$, one obtains
     $V S_F = \begin{pmatrix} 3/2 & 5/6 \\ -1/2 & -1/6 \end{pmatrix}$, whose quadratic form
     $\frac{3}{2}x^2 + \frac{1}{3}xy - \frac{1}{6}y^2$ takes negative values (e.g. $-1/6 < 0$ at
     $\binom{0}{1}$), so $\{F_\varsigma\}$ is not a $V$-controlled frame for this choice of $V$.
- **Counterexample and formalization**: [`example_noncommuting_controlledFrame_Icc`](Papers/arxiv_2310_05992/ExamplesAndErrata.lean)
  computes the four exact entries of $S_F$, proves that $F$ is not a $V$-controlled frame for
  $V = \begin{pmatrix} 1 & 1 \\ -1 & 1 \end{pmatrix}$, and exhibits the positive diagonal
  operator $V_{\mathrm{diag}} = \mathrm{diag}(2, 1) \in GL^+(\mathbb{R}^2)$ for which $F$ is a
  $V_{\mathrm{diag}}$-controlled continuous frame with $V_{\mathrm{diag}} S_F \ne S_F V_{\mathrm{diag}}$.

---

### 3. Corollary 2.12 (`main.tex`, lines 369–370)

- **Compiled statement**: If $\{F_\varsigma\}_\varsigma$ is a $V$-controlled integral frame such
  that $V S_F = S_F V$, then $\{S_F^{(\beta - 1)/2} F_\varsigma\}_\varsigma$ is a $V$-controlled
  integral frame for any $\beta \in \mathbb{R}$, with frame operator $V S_F$.
- **Note**: Applying Theorem 2.11 to $L = S_F$ and $k = (\beta - 1)/2$ yields controlled
  frame operator $S_F^{(\beta - 1)/2} (V S_F) S_F^{(\beta - 1)/2} = V S_F^\beta$, which equals
  $V S_F$ only when $\beta = 1$ or $S_F = I$.
- **Counterexample**: [`counterexample_cor2_12_frameOp`](Papers/arxiv_2310_05992/ExamplesAndErrata.lean) takes
  $H = \mathbb{R}$ (`EuclideanSpace ℝ (Fin 1)`), $\mathfrak{A} = \mathrm{Fin}\, 1$ with counting
  measure, $F_0 = 2 e_0$, $V = I$, and $\beta = 2$. Then $S_F = 4 I$ commutes with $V = I$, while
  $S_{V (S_F^{1/2} F)} = 16 I = V S_F^2 \ne 4 I = V S_F$.
- **Formalization**: [`isControlledFrame_frameOp_rpow_comp`](Papers/arxiv_2310_05992/ControlledFrames.lean) establishes that
  $S_F^{(\beta - 1)/2} \circ F$ is a $V$-controlled continuous frame with controlled frame
  operator $V \circ S_F^\beta$.

---

### 4. Theorem 2.16 (lines 436–460) and Corollary 2.17 (lines 462–480)

- **Compiled statement**: For a frame $F$ and a Parseval $V$-controlled integral frame $G$ on
  $\mathcal{H}^N$,
  $$\int_{\mathfrak{A}} \|V(G(\varsigma) - F(\varsigma))\|^2 \, d\mu(\varsigma) = \int_{\mathfrak{A}} \|V S^{-1/2} F(\varsigma) - V F(\varsigma)\|^2 \, d\mu(\varsigma) + \int_{\mathfrak{A}} \|V(S^{1/4} G(\varsigma) - S^{-1/4} F(\varsigma))\|^2 \, d\mu(\varsigma),$$
  with equality in the resulting lower bound if and only if $G(\varsigma) = V S^{-1/2} F(\varsigma)$.
- **Note**: For $V \in GL^+(\mathcal{H}^N)$, $G$ is a Parseval $V$-controlled frame if
  and only if $G' := V^{1/2} G$ is a standard Parseval frame. Applying the Parseval approximation
  identity to $G'$ and $F' := V^{1/2} F$ (whose frame operator is $S' := S_{V^{1/2} F}$, rather
  than $S_F$) involves $V^{1/2}$ rather than $V$ inside the norms and has unique minimizer
  $G(\varsigma) = V^{-1/2} (S')^{-1/2} V^{1/2} F(\varsigma)$ rather than $V S_F^{-1/2} F(\varsigma)$.
- **Counterexample**: [`counterexample_thm2_16_formula`](Papers/arxiv_2310_05992/ExamplesAndErrata.lean) takes
  $H = \mathbb{R}$ (`EuclideanSpace ℝ (Fin 1)`), $\mathfrak{A} = \mathrm{Fin}\, 1$ with counting
  measure, $F_0 = 2 e_0$, $V = 2 I$, and $G_0 = 2^{-1/2} e_0$. Then $G$ is a Parseval
  $V$-controlled frame, $V S_F^{-1/2} F_0 = 2 e_0$ is not a Parseval $V$-controlled frame, and
  the left-hand side of the compiled identity equals $18 - 8\sqrt{2}$ whereas the right-hand side
  equals $16 - 8\sqrt{2}$.
- **Formalization**: [`integral_norm_cfcSqrt_sub_sq_eq`](Papers/arxiv_2310_05992/GramianAndParseval.lean),
  [`le_integral_norm_cfcSqrt_sub_sq`](Papers/arxiv_2310_05992/GramianAndParseval.lean), and
  [`integral_norm_cfcSqrt_sub_sq_eq_iff`](Papers/arxiv_2310_05992/GramianAndParseval.lean) prove the exact identity, lower
  bound, and almost-everywhere equality characterization using $F' = V^{1/2} F$, $G' = V^{1/2} G$,
  and $S' = S_{V^{1/2} F}$.

---

### 5. Proposition 2.18 (`main.tex`, lines 483–502)

- **Compiled statement**: If $F = \{F_\varsigma\}_{\varsigma \in \mathfrak{A}}$ is a
  $V$-controlled integral frame for $\mathcal{H}^N$, then
  $$\int_{\mathfrak{A}} \langle V F_\varsigma, F_\varsigma \rangle \, d\mu(\varsigma) = N.$$
- **Note**: Line 493 of the proof uses $e_k = S_{VF} e_k$, which holds when $\{F_\varsigma\}$
  is a **Parseval** $V$-controlled integral frame ($S_{VF} = I$). For a general $V$-controlled
  frame, the integral equals $\mathrm{Tr}(S_{VF})$.
- **Counterexample**: [`counterexample_prop2_18_trace`](Papers/arxiv_2310_05992/ExamplesAndErrata.lean) takes
  $H = \mathbb{R}$ (`EuclideanSpace ℝ (Fin 1)`), $\mathfrak{A} = \mathrm{Fin}\, 1$ with counting
  measure, $F_0 = e_0$, and $V = 2 I$. Then $F$ is a $V$-controlled frame with
  $\int \langle F_\varsigma, V F_\varsigma \rangle \, d\mu(\varsigma) = 2 \ne 1 = N$.
- **Formalization**: [`integral_inner_controlled_self_eq_trace`](Papers/arxiv_2310_05992/GramianAndParseval.lean) proves the
  general trace identity $\int \langle F_\varsigma, V F_\varsigma \rangle \, d\mu(\varsigma) = \mathrm{Tr}(S_{VF})$,
  and [`integral_inner_controlled_self_eq_finrank`](Papers/arxiv_2310_05992/GramianAndParseval.lean) proves equality with
  $\dim_{\mathbb{K}} \mathcal{H}^N$ in the Parseval case.

## Source & Attribution

- **Title**: *Controlled finite continuous frames*
- **Author(s)**: Hafida Massit, Mohamed Rossafi, Choonkil Park
- **Copyright**: Copyright © 2023 Hafida Massit, Mohamed Rossafi, Choonkil Park (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.05992 (`arXiv:2310.05992v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all definitions, propositions, lemmas, corollaries, examples, remarks,
and theorems in Sections 1 and 2 of `main.tex` (`arXiv:2310.05992v1`),
proved in Lean 4 under standard Lean axioms with zero custom axioms or imported megatheorems.
Mathematical discrepancies identified in the source text are documented with compiling
counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2310_05992/`](Papers/arxiv_2310_05992/) — root export module importing all
  formalized sections.
- [`Defs.lean`](Papers/arxiv_2310_05992/Defs.lean) — weak measurability (`IsWeaklyMeasurableFamily`), continuous and
  `V`-controlled frame operators (`contFrameOp`, `controlledFrameOp`), `V`-controlled continuous
  frames (`IsControlledFrameWithBounds`, `IsControlledFrame`), tight and Parseval `V`-controlled
  frames (`IsTightControlledFrameWithBound`, `IsTightControlledFrame`,
  `IsParsevalControlledFrame`), dual continuous frames (`IsDualContinuousFrame`), and
  operator-equivalent families (`AreEquivalentFamilies`) (Definitions 1.1 & 2.1, Remark 2.23).
- [`ControlledFrames.lean`](Papers/arxiv_2310_05992/ControlledFrames.lean) — Bessel square-integrability bounds
  (Propositions 2.2–2.3), Loewner-order characterization of `V`-controlled frames via strict
  positivity of `S_{VF}` (Proposition 2.4), commuting positive control operators (Theorem 2.5),
  frame property and amended bounds/symmetry (Proposition 2.6), frame operator inversion
  (Proposition 2.8), positivity of `V` when `S_{VF}` is normal or self-adjoint and commutes with
  `V` (Theorem 2.9), spectral multiplier constructions (Proposition 2.10), operator transformations
  `L ∘ F`, and real continuous functional calculus powers `L^k ∘ F` and `S_F^{(β-1)/2} ∘ F`
  (Theorem 2.11, Corollary 2.12).
- [`GramianAndParseval.lean`](Papers/arxiv_2310_05992/GramianAndParseval.lean) — `V`-Gramian operators and kernels and
  unitary characterization (Definition 2.13, Theorem 2.14), Parseval quadratic invariance
  (Lemma 2.15), repaired closest Parseval `V`-controlled frame approximation (Theorem 2.16,
  Corollary 2.17), repaired trace identities (Proposition 2.18), preservation under commuting
  orthogonal projections (Proposition 2.19), characterization `V = α S_F⁻¹` of `α`-tight
  `V`-controlled frames (Theorem 2.20), trace inequality for positive `V` (Proposition 2.21),
  operator trace reconstruction via Parseval `V`-controlled frames (Proposition 2.22), scaling to
  Parseval controlled frames (Remark 2.23), constant-frame equivalence example (Example 2.24),
  and existence and characterization of equivalent dual frames (Theorem 2.25, Proposition 2.26).
- [`ExamplesAndErrata.lean`](Papers/arxiv_2310_05992/ExamplesAndErrata.lean) — concrete finite-dimensional constructions
  formalizing Example 2.7 and providing compiling counterexamples for the discrepancies in
  `## Formalization Notes`.
- `## Formalization Notes` — itemized mathematical discrepancies in `arXiv:2310.05992v1` with
  links to counterexamples and amended theorems.
