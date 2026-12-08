# Formalization of `arXiv:2306.13228v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Semicycles and correlated asymptotics of oscillatory solutions to second-order delay differential equations* (`arXiv:2306.13228v1`).

## Formalization Notes

All file and line references below refer to the compiled text of `main.tex` (`arXiv:2306.13228v1`, `CC BY 4.0`).

### 1. Example 25 (`main.tex:1550–1594`): Semicycle Interval Indexing

In Example 25 (`main.tex:1551–1594`), the authors fix $B = 2\sqrt{2} + 2\varepsilon$ ($\varepsilon \ge 0$) and state a piecewise definition of $p(t)$, $\tau(t)$, and $y(t)$ for $n = 0, 1, 2, \dots$ over subintervals of $[2nB, (2n+1)B]$ (leaving $((2n+1)B, (2n+2)B)$ uncovered and writing the sign factor $(-1)^n [1 + \varepsilon^2]^n$ on $[2nB, (2n+1)B]$). Under the intended period-$B$ semicycle construction, each index $n \in \mathbb{N}$ covers $[nB, (n+1)B]$ rather than $[2nB, (2n+1)B]$.

#### Disproof of Literal Indexing

Under literal $[2nB, (2n+1)B]$ indexing (even assuming the $n = 0$ terminal piece on $[\sqrt{2} + 2\varepsilon, B]$, the semicycle property on $[B, 2B]$, and the literal $n = 1$ initial piece on $[2B, 2B + \sqrt{2}]$ for a Carathéodory solution on $[0, \infty)$), no solution exists for any $\varepsilon \ge 0$:
- From the $n = 0$ terminal formula $y(t) = (1 + \varepsilon^2)(1 - \tfrac{1}{2}(t - (\sqrt{2} + 2\varepsilon))^2)$ on $[\sqrt{2} + 2\varepsilon, B]$, one gets $y'(B) = -\sqrt{2}(1 + \varepsilon^2) < 0$.
- Combined with the zero at $B$ and non-vanishing on $(B, 2B)$, this forces $y(t) < 0$ on $(B, 2B)$, hence $y(2B - \sqrt{2}) < 0$.
- On $(2B, 2B + \sqrt{2})$, the literal $n = 1$ formulas give $p(t) = -1$, $\tau(t) = t - (2B - \sqrt{2})$, and $y''(t) = 1 + \varepsilon^2 > 0$, contradicting the equation $y''(t) = -p(t)y(t - \tau(t)) = y(2B - \sqrt{2}) < 0$ a.e. on $(2B, 2B + \sqrt{2})$.

This disproof is formalized on genuine Carathéodory solution and semicycle carriers in `Papers.arxiv_2306_13228.largeDelayLiteralIndexing_counterexample` (`Papers/arxiv_2306_13228/SharpnessExamples.lean`).

#### Repair Formalized

Replacing $[2nB, (2n+1)B]$ by $[nB, (n+1)B]$ for $n \in \mathbb{N}$ defines `largeDelaySharpnessCoeff`, `largeDelaySharpnessDelay`, and `largeDelaySharpnessSol` in `Papers/arxiv_2306_13228/SharpnessExamples.lean`, which are proved to satisfy `IsDelayEqSolFrom` (`largeDelaySharpnessSol_isDelayEqSolFrom`), `maxDelay (largeDelaySharpnessDelay ε) 0 = max (2 * √2) (2 * ε)` (`maxDelay_largeDelaySharpnessDelay`), `IsSemicycleFrom` on $[nB, (n+1)B]$ for every $n \in \mathbb{N}$ (`largeDelaySharpnessSol_isSemicycleFrom`), non-decay at $\varepsilon = 0$ (`not_tendsto_largeDelaySharpnessSol_zero`), and unboundedness for $\varepsilon > 0$ (`unbounded_largeDelaySharpnessSol_of_pos`).

### 2. Minor Typographical Notes (Statements True as Intended)

The following minor typographical points in `main.tex` do not affect any theorem statement and are therefore noted briefly without requiring changes to the theorem statements:
- In the proof of Lemma 13 (`main.tex:934–935`), the prose writes "strictly increasing with respect to $\rho$" whereas the statement of Lemma 13 (`main.tex:907–908`) correctly states and proves strict decrease in $\rho$ for $\Delta > 0$ (`strictAntiOn_ascentPsi_rho`).
- In the proof of Theorem 21 (`main.tex:1353, 1358, 1391, 1396`), the delayed argument $v - \tau(v) < a$ is written with $\tau(v) < a$ in place of $v - \tau(v) < a$; the actual argument uses $\Delta \ge \tau_m$ and $w - a \ge \Psi(\rho, \tau_m) > \tau_m$ (`NegativeCoefficient.lean`).

## Source & Attribution

- **Title**: *Semicycles and correlated asymptotics of oscillatory solutions to second-order delay differential equations*
- **Author(s)**: Elena Braverman, Alexander Domoshnitsky, John Ioannis Stavroulakis
- **Copyright**: Copyright © 2023 Elena Braverman, Alexander Domoshnitsky, John Ioannis Stavroulakis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.13228 (`arXiv:2306.13228v1`); DOI: https://doi.org/10.1016/j.jmaa.2023.127875; Journal of Mathematical Analysis and Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate lemmas, propositions, theorems, corollaries, and examples from the compiled text of `main.tex` (`arXiv:2306.13228v1`) are formalized inside `namespace Papers.arxiv_2306_13228` and proved purely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero extra axioms, zero `sorry`s, and zero open-conjecture hypotheses.

Notes on specific items:
- Lemma 17 and Remark 18 (`main.tex:1228–1253`) are proved at Remark 18's `LocallyIntegrable` generality without assuming $L^\infty$ boundedness of $p$ or $\tau$.
- Example 25 (`main.tex:1550–1594`) contains an interval-indexing typo `[2nB, (2n+1)B]` in place of `[nB, (n+1)B]`; `SharpnessExamples.lean` ships both a compiling disproof of the literal indexing on `IsDelayEqSolFrom` and `IsSemicycleFrom` (`largeDelayLiteralIndexing_counterexample`) and the full repaired family (`largeDelaySharpnessSol`). See `## Formalization Notes`.
- Problem 26 (`main.tex:1621–1629`) asks for the exact value of the open optimal threshold $\varkappa$; the formalization defines `optimalNegCoeffDecayConstant` as the supremum of valid negative-coefficient decay thresholds and proves $\sqrt{2} \le \gamma \le \varkappa \le \pi$ (`optimalNegCoeffDecayConstant_bounds`).

## Module Map

Root entry point: [Papers/arxiv_2306_13228/](Papers/arxiv_2306_13228/).

| Module | Contents & Paper Correspondence |
|:--- |:--- |
| [DelayCosine.lean](Papers/arxiv_2306_13228/DelayCosine.lean) | Autonomous delay cosine $r_\Delta$, step polynomials (Lemma 3), first zero $\vartheta_\Delta \ge \sqrt{2}$, $\vartheta_\Delta = \sqrt{2}$ for $\Delta \ge \sqrt{2}$, uniform convergence $r_\Delta \to \cos$, continuity of $\Delta \mapsto \vartheta_\Delta$ |
| [Defs.lean](Papers/arxiv_2306_13228/Defs.lean) | `maxDelay`, $L^\infty$ essential suprema, Carathéodory solution predicates `IsDelayEqSolFrom` and `IsDelayEqSolOnIcc`, Myshkis scaling invariance (Lemma 1), `IsOscillatoryFrom`, `IsSemicycleFrom` |
| [WellPosedness.lean](Papers/arxiv_2306_13228/WellPosedness.lean) | Bielecki weighted contraction existence/uniqueness, global continuation, Cauchy uniqueness, Azbelev zero-history fundamental system $(z, y)$ and Wronskian $W(t)$ at $L^1_{\mathrm{loc}}$ generality |
| [Descent.lean](Papers/arxiv_2306_13228/Descent.lean) | Subharmonic BVP uniqueness (Lemma 5), forward delay Sturm comparison (Lemma 2), Remark 4, backward comparison (Theorem 6), Corollary 7, monotonicity of $\vartheta_\Delta$ (Corollary 8) |
| [AscentIterates.lean](Papers/arxiv_2306_13228/AscentIterates.lean) | Ascent iterates $\beta_n$ and unique roots $\varpi_n$ (Lemma 9), bound $\Psi(\rho,\Delta) \le \pi/2$, limiting BVP profile $y_{\rho,\Delta}$, subharmonic comparison (Theorem 10) |
| [Ascent.lean](Papers/arxiv_2306_13228/Ascent.lean) | Reversed-time minimal ascent comparison (Theorem 11), semicycle extremum lower bound (Corollary 12), monotonicity/continuity/boundary values of $\Psi$ (Lemma 13), unique critical delay $\gamma = \Psi(1,\gamma)$ (Remark 20) |
| [SemicycleBounds.lean](Papers/arxiv_2306_13228/SemicycleBounds.lean) | Semicycle-length boundedness and decay criteria (Theorem 14) and constant-delay spectral analysis of $x''(t) + x(t - 4) = 0$ (Example 23) |
| [WronskianCriteria.lean](Papers/arxiv_2306_13228/WronskianCriteria.lean) | Kamenskii dichotomy (Lemma 15), Gustafson–Ladde unboundedness (Lemma 16), Azbelev Wronskian positivity equivalences at $L^1_{\mathrm{loc}}$ generality (Lemma 17 & Remark 18), $2/e$ criterion (Lemma 19) |
| [NegativeCoefficient.lean](Papers/arxiv_2306_13228/NegativeCoefficient.lean) | Oscillatory stability and decay for $p \le 0$ (Theorem 21), four-way asymptotic classification and $2/e$ monotone-decay existence (Corollary 22), optimal decay threshold $\varkappa \in [\gamma, \pi]$ (Problem 26) |
| [SharpnessExamples.lean](Papers/arxiv_2306_13228/SharpnessExamples.lean) | Zero-delay sharpness family (Example 24), large-delay literal-indexing disproof and repaired $[nB, (n+1)B]$ family (Example 25), periodic witness $\sin t$ for $y''(t) - y(t - \pi) = 0$ (Example 27) |
