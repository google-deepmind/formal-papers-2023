# Formalization of `arXiv:2304.04028`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Morteza Maleknia and Majid Soleimani-damaneh, *"A descent subgradient method using Mifflin's line search for nonsmooth nonconvex optimization"* (`arXiv:2304.04028`).

## Formalization Notes

None.

No compiled theorem, lemma, proposition, or corollary in `interactnlmsample.tex` (`arXiv:2304.04028`) does not hold as stated under its stated assumptions. All results are formalized under standard Lean axioms in `Papers/arxiv_2304_04028/`.

## Source & Attribution

- **Title**: *A descent subgradient method using Mifflin line search for nonsmooth nonconvex optimization*
- **Author(s)**: Morteza Maleknia, Majid Soleimani-damaneh
- **Copyright**: Copyright © 2023 Morteza Maleknia, Majid Soleimani-damaneh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.04028 (`arXiv:2304.04028v1`); arXiv math.OC
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled mathematical definitions, assumptions, lemmas, algorithms, theorems, remarks, and Appendix A constructions from `interactnlmsample.tex` (`arXiv:2304.04028`) are proved in full inside `namespace Papers.arxiv_2304_04028` strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no custom axioms.

Formalization notes:
- Definition 2.1 and Algorithms 1–3 take radius `ε > 0`, where the open-ball Goldstein `ε`-subdifferential `goldsteinOpenSubdiff` embeds inside the closed-ball `NonsmoothOptimization.goldsteinSubdiff`.
- Appendix A (`\eqref{A1}`) retains the active subgradient vectors corresponding to the largest convex-combination weights of `minNormConvHull G` (matching the text of Appendix A rather than the scalar symbol typo `\lambda_{[j]}`).
- Empirical solver benchmarks, cluster plots, and runtime tables in Section 6 (Tables 1–5 and Figures 1–3) are non-theorem experimental reports outside formal scope, while the mathematical problem models in Sections 6.2–6.4 (including Theorem 6.1, Chebyshev alternation) and the Section 6 parameter schedules are formalized.

## Module Structure

- `Papers/arxiv_2304_04028/`: root module re-exporting the formalization.
- `Papers/arxiv_2304_04028/Defs.lean`: open-ball Goldstein `ε`-subdifferential (`goldsteinOpenSubdiff`), compactness, convexity, upper semicontinuity at `ε = 0`, minimum-norm convex-hull selector (`minNormConvHull`), `(δ, G_ε(x))`-stationarity (`IsDeltaGStationary`), Clarke stationarity (`IsClarkeStationary`), and weak upper semismoothness (`IsWeaklyUpperSemismooth`).
- `Papers/arxiv_2304_04028/LineSearch.lean`: descent direction separation criterion (Lemma 3.1), two-point Mifflin line search (`T-PLS`, Algorithm 1), bracket contraction/convergence and infinitude of upper updates (Lemma 3.2), and finite termination under weak upper semismoothness (Theorem 3.1).
- `Papers/arxiv_2304_04028/ApproxStationary.lean`: sublevel-set compactness and lower bounds, adaptive reset rule (`appendixAReset`, Remark 4.1 / Appendix A), Algorithm 2 (`DG-SP`), finiteness of active descent steps (Lemma 4.1), and finite termination at a `(δ, G_ε(x))`-stationary point (Theorem 4.2).
- `Papers/arxiv_2304_04028/ClarkeConvergence.lean`: Algorithm 3 finite stopping for positive tolerance `η > 0`, sublevel containment, existence of accumulation points, and Clarke stationarity of every accumulation point when `η = 0` (Theorem 5.1).
- `Papers/arxiv_2304_04028/Applications.lean`: Section 6 parameter sequences, hard clustering objective (Section 6.2), Chebyshev uniform polynomial approximation and Alternation Theorem (Section 6.3, Theorem 6.1), Hadamard-eigenvalue product exact penalty model (Section 6.4), and the coercive nonsmooth nonconvex weakly upper semismooth witness `absDoubleWell`.
- `Papers/arxiv_2304_04028/ConvergenceWitness.lean`: joint non-vacuity theorems instantiating Theorems 3.1, 4.2, and 5.1 and the Section 6 models on concrete non-degenerate objects.
- `## Formalization Notes`: formalization notes record (`None.`).
