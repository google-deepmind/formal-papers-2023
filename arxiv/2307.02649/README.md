# Periodic Discrete Darboux Transforms (`arXiv:2307.02649v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Periodic discrete Darboux transforms** by Joseph Cho, Katrin Leschke, and
Yuta Ogata (`arXiv:2307.02649v1`), verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record statement discrepancies encountered while formalizing Joseph Cho, Katrin Leschke,
and Yuta Ogata, *Periodic discrete Darboux transforms*, `arXiv:2307.02649v1`
(`discreteDarboux.tex`).

### 1. Corollary 2.8 (`\label{cor:2sphere}`, `discreteDarboux.tex:487–493`)

- **Compiled statement (`arXiv:2307.02649v1`, `discreteDarboux.tex:487–489`)**:
  > Let $x : (I, q) \to S^2$ be a curve into a $2$-sphere $S^2$. Then the Darboux transform
  > $\hat{x}$ takes values in the same $2$-sphere if and only if $x(t_0) \in S^2$ for some
  > $t_0 \in I$.
- **Note**: Since $x$ takes values in $S^2$ on $I$ by assumption, the literal condition
  $x(t_0) \in S^2$ holds for every $t_0 \in I$ whenever $I$ is nonempty, whereas a Darboux
  transform $\hat{x}$ of $x$ can lie outside $S^2$ (for instance, in a conformal $3$-sphere
  containing $S^2$ but off $S^2$). As confirmed by the authors' proof immediately following on
  `discreteDarboux.tex:490–493` ("if $\hat{x}(t_0) \in S^2$, then $\hat{x}(t_0)$ takes value in
  every $3$-sphere of the elliptic sphere pencil") and by the discrete analogue Corollary 3.9
  (`\label{cor:discs2}`, `discreteDarboux.tex:1103–1105`), `x(t_0)` in line 488 is a typographical
  slip for `\hat{x}(t_0)`.
- **Counterexample to literal wording**:
  `Papers.arxiv_2307_02649.exists_counterexample_cor_2sphere_literal`
  (`Papers/arxiv_2307_02649/SmoothDarboux.lean`) exhibits the smooth polarised line
  $x(t) = t\mathbf{j}$ on $I = \mathbb{R}$ with $m \equiv 1$, spectral parameter $\mu = -1 \neq 0$,
  conformal $2$-sphere $S^2 = \mathrm{stdTwoSphere}$ ($\mathrm{Span}_{\mathbb{R}}\{\mathbf{j},
  \mathbf{k}\} \cup \{\infty\}$), and Darboux transform $\hat{x}(t) = t\mathbf{j} + \mathbf{i}$,
  satisfying all standing and local hypotheses with $x(0) \in S^2$ while $\hat{x}(0) = \mathbf{i}
  \notin S^2$.
- **Formalization**: `Papers.arxiv_2307_02649.smooth_darboux_mem_conformalTwoSphere_iff`
  (`Papers/arxiv_2307_02649/SmoothDarboux.lean`) proves that $\hat{x}(t) \in S^2$ for all
  $t \in I$ if and only if $\hat{x}(t_0) \in S^2$ for some $t_0 \in I$, following the elliptic
  sphere pencil proof in `discreteDarboux.tex:490–493`.

## Source & Attribution

- **Title**: *Periodic discrete Darboux transforms*
- **Author(s)**: Joseph Cho, Katrin Leschke, Yuta Ogata
- **Copyright**: Copyright © 2023 Joseph Cho, Katrin Leschke, Yuta Ogata (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.02649 (`arXiv:2307.02649v1`); DOI: https://doi.org/10.1016/j.difgeo.2023.102065; *Differential Geometry and its Applications* 91, No. 102065:1–25 (2023).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint `arXiv:2307.02649v1` (see `## Formalization Notes` for a typographical repair in Corollary 2.8). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Formalizes the mathematical definitions, constructions, lemmas, propositions,
  theorems, corollaries, remarks, and explicit analytical example families across §2 (*Periodic
  smooth Darboux transforms*) and §3 (*Periodic discrete Darboux transforms*) of
  `arXiv:2307.02649v1`. Diagrammatic and counterexample figures (`\label{fig:integ}` / `diagram.pdf`,
  `\label{fig:counter}` / `trivial.png`, `\label{fig:discCount}` / `discTriv1.png`) and concrete
  curve parameters from the plotted examples (discrete `M = 15, (k, ℓ) = (1, 2), τ = π` from
  Figure 1, smooth `k = 3, c₁⁻ = -4, c₁⁺ = 1` from Figure 4, smooth `(k, ℓ) = (1, 2), τ = π` from
  Figure 7, and discrete `M = 12, k = 3, c₁⁻ = -4, c₁⁺ = 1` from Figure 12) are formalized
  analytically; illustrative curve plots (Figures 2–3, 6, 9–11, 14–16) and the prose overview in §1
  and §4 (*Summary*) introduce no additional theorem statements.
- **Statement notes**: See `## Formalization Notes` for the typographical repair $\hat{x}(t_0) \in S^2$ (in
  place of $x(t_0) \in S^2$) in Corollary 2.8 and its accompanying
  counterexample `exists_counterexample_cor_2sphere_literal`.

## Module Map

All declarations reside in `namespace Papers.arxiv_2307_02649` and are exported by
`Papers/arxiv_2307_02649/`:

| Module | Source Section | Mathematical Content |
|:--- |:--- |:--- |
| `QuaternionsAndProjectiveLine.lean` | §§2.1, 2.3, 3.1 | Quaternions $\mathbb{H}$, affine charts into $\mathbb{HP}^1$ and $\widehat{\mathbb{H}} \simeq S^4$, complex/planar subspaces, curve gauge $\mathcal{G}(x)$, affine hyperplane reflections, real-variable complex calculus |
| `ConformalSpheresAndCrossRatio.lean` | §§2.1, 3.2 | Pseudo-Hermitian forms on $\mathbb{H}^2$, conformal $3$-spheres, elliptic sphere pencils and conformal $2$-spheres in $\mathbb{HP}^1$, quaternionic cross-ratio and concircularity |
| `SmoothDarboux.lean` | §2.1 | Smooth polarised curves, dual derivatives, Riccati Darboux pairs, flat connection families $\mathcal{D}_\lambda$ and $\mathrm{d}_\lambda$ (Lemma 2.4, Theorem 2.5), conformal $3$-/$2$-sphere invariance (Lemma 2.7, Corollary 2.8), pole-free gauge $r_\lambda$ (Proposition 2.9, Remark 2.10) |
| `SmoothMonodromy.lean` | §2.2 | Parallel-section monodromy, multiplier criterion for periodic smooth Darboux transforms, second-order ODE elimination, closed-form spatial/planar Darboux transforms and resonances of the circle (Example 2.11) |
| `SmoothBicycle.lean` | §2.3 | Smooth arc-length polarisations, ODE for $\|\hat{x} - x\|^2$, hyperplane-reflection characterization, trivial $3$-space counterexample, smooth bicycle correspondence criterion (Lemma 2.14) |
| `SmoothCircleton.lean` | §2.3 | Closed-form planar circleton parametrisation, initial-value phase ratio $\chi$, global regularity, single-period non-closure, $\ell$-fold resonance spectrum and $4\pi$-periodic witness (Example 2.15) |
| `DiscreteDarboux.lean` | §§3.1–3.2 | Discrete polarised curves on graphs, discrete flat connections $\mathcal{D}^\lambda_{ij}$ and $(\mathrm{d}^\lambda)^P$ (Definition 3.2, Proposition 3.3), discrete cross-ratio/Riccati Darboux pairs (Theorem 3.7), discrete $3$-/$2$-sphere preservation (Lemma 3.8, Corollary 3.9) |
| `DiscreteMonodromy.lean` | §3.3 | Discrete monodromy operator $\mathcal{M}_{r,\mu}$, eigenvector periodicity criterion, three-vertex second-order linear recurrence elimination, mode basis solutions for the discrete circle (Example 3.10) |
| `DiscreteCircleResonance.lean` | §3.3 | Gauged-section periodicity equivalence, closed-form spatial/planar discrete circle transforms, weight formula $m_M = (4\sin^2(\pi/M))^{-1}$, polar mode quotient, bidirectional resonance spectrum, $2$-sphere containment (Example 3.10) |
| `DiscreteBicycle.lean` | §§3.1, 3.4 | Smooth-to-discrete gauge bridge $r_\lambda = \mathrm{d}^\lambda_{ij}$, discrete arc-length polarisations, cross-ratio transposition, trivial hyperplane-reflection Darboux pairs, discrete bicycle correspondence theorem (Theorem 3.13) |
| `DiscreteCircleton.lean` | §3.4 | Closed-form planar discrete bicycle curves, initial-value phase dichotomy, global non-vanishing, bidirectional $\ell$-fold resonance characterization, closed discrete circletons and $M = 15$ witness (Example 3.14) |
