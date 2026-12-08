# Toward a Certified Greedy Loewner Framework with Minimal Sampling

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Author**: Davide Pradovera
- **Source**: `arXiv:2303.01015v3` (*Advances in Computational Mathematics* 49, Article 94, 2023; DOI: `10.1007/s10444-023-10091-7`)
- **Umbrella module**: `Papers.arxiv_2303_01015` (`Papers/arxiv_2303_01015/`)
- **Namespace**: `Papers.arxiv_2303_01015`

## Formalization Notes

See `## Formalization Notes` (`None.`).

## Source & Attribution

- **Title**: *Toward a certified greedy Loewner framework with minimal sampling*
- **Author(s)**: Davide Pradovera
- **Copyright**: Copyright © 2023 Davide Pradovera (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.01015 (`arXiv:2303.01015v3`); DOI: https://doi.org/10.1007/s10444-023-10091-7; Adv. Comput. Math. (2023), 49(6)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Foundations

This directory formalizes the mathematical theory of `arXiv:2303.01015v3` in Lean 4 strictly inside
`namespace Papers.arxiv_2303_01015` under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with zero `sorry`s, zero external `megatheorem` axioms, and zero unproven conjecture
hypotheses.

All analytical definitions, propositions, rational-format equivalences (for both monomial and
general degree-bounded polynomial bases), Loewner and Minimal Rational Interpolation (MRI)
variational characterizations, residual/error factorizations, uniform conditioning bounds,
arrowhead spectral characterizations, greedy enrichment and stopping criteria, probabilistic
false-termination bounds, rescaled error estimators, and asymptotic $\delta$-regimes across
Sections 1–6 are formalized. In Section 5, the analytical definitions, calibration laws, and
discrepancy characterizations of the rescaled error estimators $\eta_{\mathrm{LA}}$,
$\eta_{\mathrm{BLA}}$, and $\eta_{\mathrm{R}}$ are proved completely; the
floating-point numerical experiments and plots on the SLICOT benchmarks (`MNA_4`, `tline`, and
`iss`) are empirical computations and are not formalized.

## Section-to-Module Mapping

| Paper section | Lean module(s) | Mathematical content |
|:--- |:--- |:--- |
| Section 1 (`\label{sec:intro}`, Algorithm 1 `\label{algo}`) | `GreedyTermination.lean` | Incremental greedy frequency enrichment via `Fin.snoc`, preservation of node distinctness, and exact support interpolation across all enriched samples. |
| Section 2 (`\label{sec:rational}`, `\label{eq:lti}`–`\label{eq:mimolf}`) | `BarycentricTransfer.lean`, `OutputConditionBound.lean` | Descriptor LTI solvability, state and output transfer functions $G(z) = (zE - A)^{-1}B$ and $H(z) = CG(z)$, equivalence between classical polynomial-basis/monomial quotients and general/interpolatory matrix barycentric formats with removable-singularity elimination, SISO/MIMO Loewner least-squares objectives and exact SISO interpolation, and MRI minimization with spurious nullspace solutions when $pm < S$. |
| Subsection 2.1 | `BarycentricTransfer.lean` | $\delta$-adjusted Frobenius relative error $\varepsilon(\widetilde{H}, z)$, continuous supremum and discrete test-grid termination criteria, unboundedness near surrogate poles (both abstract and concrete for `barycentricInterpEval`), and relative state residual norm $\rho(\widetilde{G}, z)$. |
| Section 3 & Subsection 3.1 (`\label{sec:greedy}`, Propositions 1–2, `\label{eq:statesurr}`–`\label{eq:delta}`) | `ResidualEquivalence.lean`, `OutputConditionBound.lean`, `MeromorphicRegimes.lean` | Exact state residual identity $Q(z) r(\widetilde{G}, z) = \widetilde{B}$ and proportionality $\rho(\widetilde{G}, z) = \gamma \lvert Q(z)\rvert^{-1}$ (Proposition 1), equivalence between maximizing $\rho(\widetilde{G}, z)$ and minimizing $\lvert Q(z)\rvert$, Euclidean condition-number state error bound, output error factorization $\varepsilon(\widetilde{H}, z) = \Delta(z)\lvert Q(z)\rvert^{-1}$ and spectral-norm amplification bound (Proposition 2, first part), uniform global boundedness $\Delta(z) \le \bar{\Delta}$ unconditionally for `barycentricStateDefect` over arbitrary descriptor pencils (`OutputConditionBound.lean`) and via `meromorphicOrderAt` matching `-rootMultiplicity` of `pencilCharPoly` instantiated on biorthogonal pencils and a $2 \times 2$ Jordan block (`MeromorphicRegimes.lean`). |
| Subsection 3.2 | `ResidualEquivalence.lean` | Four-way equivalence between non-support zeros of the barycentric denominator $Q(z)$, roots of the cleared denominator polynomial, singularity of the $(S + 1) \times (S + 1)$ generalized arrowhead pencil, and nonzero generalized eigenvectors, attaining global minima of $\lvert Q(z)\rvert$. |
| Section 4 (`\label{sec:term}`, Algorithm 2 `\label{algomemory}`) | `GreedyTermination.lean` | Sample-count and minimum-spacing density stopping (with finite-step termination on bounded domains), 1-point look-ahead error estimation, MIMO underestimation witness, exact 1-sample testing overhead, Algorithm 2 consecutive-hit memory counter (`N_memory = 1` reduction, consecutive-window characterization, monotonicity, and spike reset delay), batch look-ahead strictness, and product-measure (`MeasureTheory.Measure.pi`) randomized false-termination decay $(1 - p)^N \to 0$. |
| Section 5 | `GreedyTermination.lean` | Rescaled error estimators $\eta_{\mathrm{LA}}$ and $\eta_{\mathrm{R}}$ / $\eta_{\mathrm{BLA}}$, exact point calibration, argmax coincidence, and exact $\Delta$-factor discrepancy and underestimation characterizations. |
| Section 6 | `MeromorphicRegimes.lean` | Pole-cancellation sharpness for the spectral-norm resolvent ratio, unboundedness of $\Delta$ at $\delta = 0$ near transmission zeros of $H$, and asymptotic convergence $\delta \cdot \varepsilon(\widetilde{H}, z) \to \lVert \widetilde{H}(z) - H(z)\rVert$ as $\delta \to \infty$ with pole blowup of the limiting absolute condition factor. |
