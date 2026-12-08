# Numerical Cubature on Scattered Data by Adaptive Interpolation (`arXiv:2307.07203v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) of the mathematical results in R. Cavoretto, F. Dell'Accio,
A. De Rossi, F. Di Tommaso, N. Siar, A. Sommariva, and M. Vianello, *Numerical cubature on
scattered data by adaptive interpolation* (`main.tex`,
`arXiv:2307.07203v1`), built over `Mathlib`, `TauCeti`, and `PaperLib` inside
`namespace Papers.arxiv_2307_07203`.

## Source & Attribution

- **Title**: *Numerical cubature on scattered data by adaptive interpolation*
- **Author(s)**: R. Cavoretto, F. Dell'Accio, A. De Rossi, F. Di Tommaso, N. Siar, A. Sommariva,
  M. Vianello
- **Copyright**: Copyright © 2023 R. Cavoretto, F. Dell'Accio, A. De Rossi, F. Di Tommaso, N. Siar,
  A. Sommariva, M. Vianello (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.07203 (`arXiv:2307.07203v1`, submitted 2023-07-14)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  are an AI-generated mathematical formalization adapted from the source preprint. No endorsement
  by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all mathematical definitions, formulas, error decompositions, kernel
classifications, convergence theorems, benchmark integrand properties, and nonstandard domain
constructions in `main.tex` (`arXiv:2307.07203v1`) under standard
Lean axioms:

- **Resampled Positive-Interior (PI) cubature (Section 2)**: weighted domain integrals
  $I_\Omega(f) = \int_\Omega f(P) w(P)\,dP$, PI cubature rules $Q_n(f) = \sum_{k=1}^\nu w_k f(\Xi_k)$
  exact on $\mathbb{P}_n(\mathbb{R}^s)$ ($\dim \mathbb{P}_n = \binom{n+s}{s}$), exactness of
  resampled cubature when $\Psi$ reproduces $\mathbb{P}_n$, the four-term splitting
  (Eq. (3)), the $L^1(w)$ error bound
  $|I_\Omega(f) - Q_n(\Psi)| \le \|w\|_{L^1}(2 E_n(f;\Omega) + \max_k |f(\Xi_k) - \Psi(\Xi_k)|)$
  (Eq. (4)), Jackson compact set estimates ($k_j = j$ on Euclidean balls and $k_j = j + 1$ on
  hypercubes and planar rectangles), the asymptotic stagnation plateau as $n \to \infty$,
  constructive tensor-product Gauss--Legendre PI rules on rectangles, and existence and uniqueness
  of minimum-$\ell^2$-norm moment-matching cubature weights (LS-CF).
- **Adaptive moving bivariate polynomial interpolation (Subsection 2.1)**: scaled centered
  Vandermonde matrices $V_{h,d}$, the Lagrange Lebesgue-function identity
  $\lambda_{h,d}(\overline{P}) = \|\rho_1(V_{h,d}^{-1})\|_1$, the pointwise $O(h^{d+1})$ error
  estimate of Theorem 1 (Eqs. (6)--(8), with the pointwise bound in Eq. (7)), and sequential
  greedy discrete Leja row-pivoting unisolvency and nested prefix consistency.
- **Adaptive LOOCV RBF interpolation and BLOOCV RBF-PUM (Subsections 2.2--2.3)**: strictly
  positive definite (SPD) and strictly conditionally positive definite of order $m$
  ($\mathrm{SCPD}_m$) radial profiles, unconditional proofs that Gaussian (GA), Inverse
  MultiQuadric (IMQ), and Wendland $C^2$ (W2, for $s \le 3$) are SPD while MultiQuadric (MQ) is
  $\mathrm{SCPD}_1$, symmetric saddle-point RBF interpolation (Eq. (10)), direct RBF cubature
  exactness (RBFCUB), Rippa's leave-one-out cross-validation formula $e_k = c_k / \mathcal{M}^{-1}_{kk}$
  (Eq. (12)), and block LOOCV RBF partition of unity (BLOOCV RBF-PUM, Eqs. (13)--(14)).
- **Multinode Shepard method (Subsection 2.4)**: unisolvent stencil coverings, shifted
  Taylor-monomial Lagrange basis polynomials, nodal rewriting $\Psi_\mu$ (Eq. (16)),
  exact polynomial reproduction, $C^{\lceil\mu\rceil - 1}$ regularity, mesh parameters $h', h'', h$
  (Eqs. (17)--(19)) and overlap multiplicity $M$ (Eq. (20)), $O(k^{s-1})$
  $L^\infty$-shell packing bounds, the Dell'Accio--Di Tommaso $O(h^{d+1})$ uniform convergence
  theorem for $\mu > (s + d + 1) / \binom{s + d}{d}$, and the resulting resampled PI cubature
  bound.
- **Section 3 benchmark integrands and curved domains**: $C^\infty$ and $C^{d,1}$ regularity of
  Franke's function $f_1$ and Glaubitz's function $f_2$, the exact integral
  $\int_{[-1, 1]^2} f_2(P)\,dP = \pi^2 / 4$, optimal $C^{2,1} \setminus C^3$ and
  $C^{6,1} \setminus C^7$ regularity of $f_3$ and $f_4$, and compactness, nonempty interior, and
  non-convexity of the circular lune and asymmetric circular annulus domains. Section 3 empirical
  floating-point plots and runtime comparisons are numerical experiments rather than formal theorems.

## Module Map

- `Papers/arxiv_2307_07203/` — Root module re-exporting all seven submodules.
- `Papers/arxiv_2307_07203/ResampledCubature.lean` — Section 2 resampled PI cubature error
  bounds, Jackson compact sets, 2D Gauss--Legendre PI rules, LS-CF weights, and $s$-variate
  convex-body $C^{d,1}(K)$ Taylor remainder bounds.
- `Papers/arxiv_2307_07203/MovingPolynomial.lean` — Subsection 2.1 adaptive moving polynomial
  interpolation, Theorem 1 pointwise $O(h^{d+1})$ estimate, and discrete Leja greedy selection.
- `Papers/arxiv_2307_07203/RbfProfiles.lean` — Subsections 2.2--2.3 SPD and $\mathrm{SCPD}_m$
  radial profiles and unconditional classifications of GA, IMQ, MQ, and W2 kernels.
- `Papers/arxiv_2307_07203/RbfLoocvPum.lean` — Subsections 2.2--2.3 saddle-point RBF
  interpolation, Rippa's LOOCV identity, and BLOOCV RBF-PUM.
- `Papers/arxiv_2307_07203/MultinodeBounds.lean` — Subsection 2.4 $L^\infty$-cubes, radial
  polynomial growth bounds, mesh parameters $h', h'', h$, overlap count $M$, and shell packing.
- `Papers/arxiv_2307_07203/MultinodeShepard.lean` — Subsection 2.4 Multinode Shepard operator,
  polynomial reproduction, $O(h^{d+1})$ uniform convergence, and resampled PI cubature bound.
- `Papers/arxiv_2307_07203/JacksonAndBenchmarks.lean` — Section 2 Jackson compactness of balls
  and hypercubes/rectangles, Section 3 test functions $f_1, f_2, f_3, f_4$, and curved lune and
  annulus domains.

## Formalization Notes

- In Subsection 2.3 (after Eq. (14)), the local node count written as $N_j = |\Omega_j|$ in the
  source preprint is formalized with its intended meaning $N_j = |X \cap \Omega_j|$.
- The Section 2 resampled cubature bound (Eq. (4)) is formalized for general integrable weights
  (including sign-changing weights), and the Subsection 2.3 RBF-PUM continuity theorem does not
  require compact support on the partition-of-unity weights $w_j$.
- Alongside the verbatim Theorem 1 constant $2^d / (d - 1)!$ (for $d \ge 1$), the formalization
  also includes the sharper all-degrees bound with constant $(\sqrt{2})^d / (d + 1)!$.
