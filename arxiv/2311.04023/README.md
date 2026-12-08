# Only long edges can erase the subcritical annulus-crossing phase of weight-dependent random connection models (`arXiv:2311.04023`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Emmanuel Jacob's paper proving the dichotomy between $\widehat{\lambda}_c = 0$ and $\widehat{\lambda}_c > 0$ in classical and generalized weight-dependent random connection models (WDRCMs) on $\mathbb{R}^d \times (0, 1)$, proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

None.

All mathematical definitions, lemmas, and theorems in `Existence_of_subcritical_phase_dichotomy_arxiv_V2.tex` (`arXiv:2311.04023v3`) formalized cleanly as stated without requiring statement modifications.

## Source & Attribution

- **Title**: Only long edges can erase the subcritical annulus-crossing phase of weight-dependent random connection models
- **Author(s)**: Emmanuel Jacob
- **Copyright**: Copyright © 2023 Emmanuel Jacob, retained under CC BY 4.0
- **Source**: https://arxiv.org/abs/2311.04023 (`arXiv:2311.04023v3`, `Existence_of_subcritical_phase_dichotomy_arxiv_V2.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0), https://creativecommons.org/licenses/by/4.0/ (legalcode: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work and this adapted formalization are provided without warranties of any kind, as set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2311_04023/` and `Papers/arxiv_2311_04023/`, together with `Papers/arxiv_2311_04023/README.md`, constitute an AI-generated formalization adapted from `arXiv:2311.04023v3` with mathematical statements and proofs translated into Lean 4. No endorsement by or affiliation with the original author or copyright holder is implied.

## Overview & Mathematical Scope

For a marked Poisson point process $\mathcal{X}$ of intensity $\lambda > 0$ on $\mathbb{R}^d \times (0, 1)$ and an independent symmetric edge-connection kernel $\mathbf{p}(\mathbf{x}, \mathbf{y}, \mathcal{X} \setminus \{\mathbf{x}, \mathbf{y}\})$, let $C(r) := \{B(0, r) \leftrightarrow B(0, 2r)^\complement\}$ denote the annulus-crossing event, $L(r, c) := \{\exists \mathbf{x} \sim \mathbf{y},\; |x| < r,\; |y - x| > c r\}$ denote the long-edge event, and $H(\lambda, c)$ denote $\limsup_{r \to \infty} \mathbb{P}_\lambda(L(r, c)) > 0$ (with $H(\lambda) := H(\lambda, 1)$). The critical annulus-crossing intensity is
$$\widehat{\lambda}_c := \sup\left\{\lambda > 0 : \lim_{r \to \infty} \mathbb{P}_\lambda(C(r)) = 0\right\}.$$

All formalizable definitions, lemmas, and theorems in `arXiv:2311.04023v3` are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Scale invariance of $H(\lambda, c)$** (`hasLongEdgesAt_iff_hasLongEdges`): for every $\lambda > 0$ and $c > 0$, $H(\lambda, c) \iff H(\lambda)$, proved via compact covering of scaled Euclidean balls and translation invariance.
2. **Intensity invariance of $H(\lambda)$ in classical WDRCMs** (`hasLongEdges_classical_congr`): via independent $(\lambda / \lambda')$-thinning of the Poisson vertex set (`thinConfig`, `longEdgeProbReal_classical_thinning_le`), $(\lambda/\lambda')^2 \mathbb{P}_{\lambda'}(L(r, 1)) \le \mathbb{P}_\lambda(L(r, 1)) \le \mathbb{P}_{\lambda'}(L(r, 1))$ for $0 < \lambda \le \lambda'$, so $H(\lambda)$ is independent of $\lambda > 0$.
3. **Sphere-covering renormalization and $\widehat{\lambda}_c > 0$** (`gouere_jl_renormalization`, `criticalAnnulusIntensity_pos`): covering concentric spheres of radii $10.9 r$ and $17.6 r$ by finitely many balls of radii $0.4 r$ and $0.3 r$ separated by $> 6 r$ yields the Gouéré–Jahnel–Lüchtrath inequality
   $$\mathbb{P}_\lambda(C(10r)) \le K \mathbb{P}_\lambda(G(r))^2 + \mathbb{P}_\lambda(F(r)) + K C_{\mathrm{mix}} \lambda r^{-\zeta},$$
   and geometric decay from a void-ball initialization interval $[r_0, 10 r_0]$ yields $\widehat{\lambda}_c > 0$ whenever $\neg H(\lambda_0, 1/20)$ holds under monotonicity and mixing.
4. **Main dichotomy** (`theorem_1_part1`, `theorem_1_part2a`, `theorem_1_part2b`, `theorem_1`):
   - In a generalized WDRCM, if $H(\lambda)$ holds for all $\lambda > 0$, then $\widehat{\lambda}_c = 0$.
   - In a generalized WDRCM satisfying monotonicity and mixing, if $H(\lambda)$ fails for some $\lambda > 0$, then $\widehat{\lambda}_c > 0$.
   - In a classical WDRCM, $H(\lambda)$ does not depend on $\lambda > 0$ and is equivalent to $\widehat{\lambda}_c = 0$.

## Module Structure

All formal declarations live inside `namespace Papers.arxiv_2311_04023`:

- [`Papers/arxiv_2311_04023/`](Papers/arxiv_2311_04023/): root export module.
- [`Papers/arxiv_2311_04023/Model.lean`](Papers/arxiv_2311_04023/Model.lean): marked Poisson point process and i.i.d. edge-uniform sample space on $\mathbb{R}^d \times (0, 1)$, shell-rank Borel enumeration, connection graph, `GeneralizedWDRCM`, `IsMonotone`, and `ClassicalWDRCM`.
- [`Papers/arxiv_2311_04023/Events.lean`](Papers/arxiv_2311_04023/Events.lean): Borel measurability and real-valued probabilities of $C(r)$, $G(r, x)$, $G(r)$, $L(r, c)$, and $F(r)$, together with $H(\lambda, c)$, $H(\lambda)$, `IsMixing`, and $\widehat{\lambda}_c$.
- [`Papers/arxiv_2311_04023/Symmetry.lean`](Papers/arxiv_2311_04023/Symmetry.lean): spatial translation invariance of the marked Poisson law, translation invariance of `wdrcmMeasure` on graph-covariant events, covariance translation identity, and the void-ball crossing bound $\mathbb{P}_\lambda(C(r)) \le 1 - \exp(-\lambda \mathrm{vol}(B(0, r)))$.
- [`Papers/arxiv_2311_04023/Monotonicity.lean`](Papers/arxiv_2311_04023/Monotonicity.lean): monotone coupling in intensity $\lambda_1 \le \lambda_2$ under `IsMonotone`, equivalence of supremum and infimum definitions of $\widehat{\lambda}_c$, and proofs that every `ClassicalWDRCM` satisfies `IsMonotone` and `IsMixing`.
- [`Papers/arxiv_2311_04023/Thinning.lean`](Papers/arxiv_2311_04023/Thinning.lean): independent $p$-thinning of `PointConfig` and preservation of `poissonConfigMeasure` up to scaling intensity by $p$.
- [`Papers/arxiv_2311_04023/LongEdges.lean`](Papers/arxiv_2311_04023/LongEdges.lean): scale invariance of $H(\lambda, c)$ in $c > 0$, thinning lower bound $(\lambda/\lambda')^2 \mathbb{P}_{\lambda'}(L(r, 1)) \le \mathbb{P}_\lambda(L(r, 1))$, and intensity invariance of $H(\lambda)$ in classical WDRCMs.
- [`Papers/arxiv_2311_04023/Renormalization.lean`](Papers/arxiv_2311_04023/Renormalization.lean): compact sphere covering, Gouéré–Jahnel–Lüchtrath renormalization inequality, and $\widehat{\lambda}_c > 0$ under $\neg H(\lambda_0, 1/20)$, monotonicity, and mixing.
- [`Papers/arxiv_2311_04023/MainResults.lean`](Papers/arxiv_2311_04023/MainResults.lean): main dichotomy theorem (`theorem_1_part1`, `theorem_1_part2a`, `theorem_1_part2b`, and `theorem_1`).
- [`Papers/arxiv_2311_04023/Witnesses.lean`](Papers/arxiv_2311_04023/Witnesses.lean): concrete non-vacuous domain witnesses on $\mathbb{R}^d \times (0, 1)$ (zero-connection model, finite-range Gilbert model, and mark-modulated finite-range model).
