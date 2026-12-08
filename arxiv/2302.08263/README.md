# Meta-Auto-Decoder: A Meta-Learning Based Reduced Order Model for Solving Parametric Partial Differential Equations

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

* **Authors**: Zhanhong Ye, Xiang Huang, Hongsheng Liu, Bin Dong
* **Source**: `arXiv:2302.08263v2` (2023-02-16; *Communications on Applied Mathematics and Computation*, DOI `10.1007/s42967-023-00293-7`)
* **Umbrella module**: `Papers.arxiv_2302_08263` (`Papers/arxiv_2302_08263/`)

## Source & Attribution

- **Title**: *Meta-Auto-Decoder: A Meta-Learning Based Reduced Order Model for Solving Parametric Partial Differential Equations*
- **Author(s)**: Zhanhong Ye, Xiang Huang, Hongsheng Liu, Bin Dong
- **Copyright**: Copyright © 2023 Zhanhong Ye, Xiang Huang, Hongsheng Liu, Bin Dong (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.08263 (`arXiv:2302.08263v2`); DOI: https://doi.org/10.1007/s42967-023-00293-7; Communications on Applied Mathematics and Computation (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This directory formalizes the mathematical theory, variational formulations, neural network decoder architectures, and parametric PDE operator and solution-manifold benchmarks of `arXiv:2302.08263v2` in `namespace Papers.arxiv_2302_08263` using only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). No custom axioms, imported megatheorems, or open-conjecture hypotheses are used.

Specifically:

1. **Deductive theory and analytical benchmarks formalized**:
   - **Linear and nonlinear approximation widths (Section 2)**: Kolmogorov $n$-width, DeVore–Howard–Micchelli continuous manifold $n$-width, Cohen–DeVore–Petrova–Wojtaszczyk $(n, l)$-stable manifold width, and the Lipschitz unit-ball $(n, l)$-decoder width (`PaperLib.Analysis.Approximation.NonlinearWidth`), together with Theorem 1 ($d_{n, l^2 R}^{\mathrm{Deco}}(\mathcal{K}) \le d_{n, l}^{\mathrm{SMani}}(\mathcal{K})$), Hilbert-space comparison against Kolmogorov $n$-width, reference-domain diffeomorphism/homeomorphism pullback isometries and topological connectedness obstructions, and master-domain continuous linear restriction and variable-domain decoder width (`VariableDomainWidths.lean`).
   - **Physics-informed losses, Tikhonov variational problems, and manifold scenarios (Section 3)**: continuous $L^2$ and $L^p$ physics-informed residual functionals, Monte Carlo collocation estimators and their exact expectation unbiasedness under product probability measures, pre-training taskwise latent decoupling, Weierstrass global minimizer existence and latent norm bounds for coercive Tikhonov objectives, variational dominance (`MAD-LM ≤ MAD-L`), nearest-parameter and latent-centroid initializations, Scenario 1 (exact zero-width unit-ball representation), Scenario 2 ($c$-thickening neighborhood characterization on compact solution sets), the $c$-gap separation between frozen-decoder `MAD-L` and joint `MAD-LM` adaptation, and concrete non-vacuity witnesses (`cGap_separation_witness` and `isApproxDecoderScenario_nonExact_witness`, `PhysicsInformedLoss.lean`).
   - **Visualization ODE separation and sinusoidal `MAD` / `MAD-IL` architectures (Sections 3.2.1, 4, and 4.4)**: boundary-value uniqueness on $[-\pi, \pi]$ for $u'(x) = 2(x - \eta)\cos((x - \eta)^2)$ with $u(\pm\pi) = \sin((\pm\pi - \eta)^2)$, compactness and strict separation $d_{1, 2(\pi+2)}^{\mathrm{Deco}}(\mathcal{K}) = d_1^{\mathrm{Mani}}(\mathcal{K}) = 0 < 1/4 \le d_1(\mathcal{K})$ in $C([-\pi, \pi], \mathbb{R})$, and $C^\infty$ sinusoidal coordinate-latent decoders (`SinusoidalNet`) and 7-layer skip-concatenated inserting-latent decoders (`SinusoidalILNet`) with explicit Frobenius-norm Lipschitz bounds, scalar parameter-flattening equivalences, and the exact Helmholtz parameter-count reduction $82{,}880 < 91{,}394$ (`SinusoidalDecoder.lean`).
   - **Governing PDE operators and analytical solution manifolds (Section 4)**: the 1D viscous Burgers operator, general Cole–Hopf transformation theorem, and positive 1-periodic Cole–Hopf solution manifolds (for fixed viscosity including $\nu = 0.01$ and heterogeneous $(\nu, \eta) \in [10^{-3}, 10^{-1}] \times [-1, 1]$); the 2D TE time-domain Maxwell operator, smooth temporal Gaussian pulse, and exact cavity standing-wave family on $[1, 5]^2$ and out-of-distribution parameter $(7, 7)$ (`EvolutionaryPdeBenchmarks.lean`); the 2D Dirichlet Laplace operator on convex polygons and interior ellipses inside the closed unit disk with harmonic Fourier modes achieving vanishing `masterDecoderWidth`; and the 2D heterogeneous complex PML Helmholtz operator on $[0, 4]^2$ with Gaussian acoustic source, nonvanishing differentiable PML stretching profiles reducing to the unweighted Helmholtz operator on $(L, 4 - L)^2$, $2\pi$-periodic skull-ring harmonic curves, source-normalized complex plane waves, and complex-valued `MAD` / `MAD-IL` decoder liftings (`EllipticHelmholtzBenchmarks.lean`).

2. **Empirical experiments outside deductive scope**:
   - Stochastic Adam training trajectories, finite-difference / split-step / FDTD / `k-Wave` numerical solver runs, random Gaussian random field realizations, and empirical error curves and tables in Section 4 (Table 1 and Figures 4–20 comparing `From-Scratch`, `Transfer-Learning`, `MAML`, `Reptile`, `PI-DeepONet`, `MAD-L`, and `MAD-LM`) are empirical numerical experiments rather than mathematical theorems and are not formalized as deductive claims.

## Section-to-Module Mapping

| Paper Section (`sn-article.tex`) | Mathematical Content | Lean Module(s) |
| :--- | :--- | :--- |
| Section 1 (`\ref{sec:intro}`, Eq. (1)) | Parametric PDE solution operator $G : \mathcal{A} \to \mathcal{U}$ and solution set $\mathcal{K} = G(\mathcal{A})$ | `Papers.arxiv_2302_08263.VariableDomainWidths` |
| Section 2.1–2.2 (`\ref{sec:widths}`, Eqs. (2)–(8), Theorem 1) | Kolmogorov, manifold, stable manifold, and unit-ball decoder widths; $d_{n, l^2 R}^{\mathrm{Deco}}(\mathcal{K}) \le d_{n, l}^{\mathrm{SMani}}(\mathcal{K})$ | `PaperLib.Analysis.Approximation.NonlinearWidth`, `Papers.arxiv_2302_08263.VariableDomainWidths` |
| Section 2.3 (`\ref{sec:widthsVarDom}`, Eqs. (9)–(11)) | Reference-domain pullback isometries, topological invariance, and master-domain restriction width `masterDecoderWidth` | `Papers.arxiv_2302_08263.VariableDomainWidths` |
| Section 3.1 (`\ref{sec:methodology}`, Eqs. (12)–(16), Algs. 1–2) | Continuous $L^2$/$L^p$ and Monte Carlo physics-informed losses, expectation unbiasedness, Tikhonov pre-training / `MAD-L` / `MAD-LM` objectives, coercive minimizers, nearest-parameter selection | `Papers.arxiv_2302_08263.PhysicsInformedLoss` |
| Section 3.2 & 3.3 (`\ref{sec:MAD_L}`, `\ref{sec:MAD_LM}`, Scenarios 1–2, Eqs. (17)–(20)) | Exact and approximate decoder-width scenarios, $c$-thickening equivalence on compact sets, $c$-gap separation, visualization ODE width separation, sinusoidal `MAD` decoder | `Papers.arxiv_2302_08263.PhysicsInformedLoss`, `Papers.arxiv_2302_08263.SinusoidalDecoder`, `Papers.arxiv_2302_08263.EvolutionaryPdeBenchmarks` |
| Section 4.1 (`\ref{sec:burgers}`, Eqs. (21)–(22)) | 1D viscous Burgers PDE, $L^p$ residual loss, Cole–Hopf transformation, 1-periodic exact family ($\nu = 0.01$ and heterogeneous $(\nu, \eta)$) | `Papers.arxiv_2302_08263.PhysicsInformedLoss`, `Papers.arxiv_2302_08263.EvolutionaryPdeBenchmarks` |
| Section 4.2 (`\ref{sec:maxwell}`, Eqs. (23)–(24)) | 2D TE time-domain Maxwell system, temporal Gaussian pulse, exact standing-wave family on $[1, 5]^2$ and OOD $(7, 7)$ | `Papers.arxiv_2302_08263.EvolutionaryPdeBenchmarks` |
| Section 4.3 (`\ref{sec:laplace}`, Eq. (25)) | Variable-domain 2D Dirichlet Laplace on inscribed/interior polygons and interior ellipses in the unit disk, harmonic Fourier modes, `masterDecoderWidth = 0`, latent centroid initialization | `Papers.arxiv_2302_08263.EllipticHelmholtzBenchmarks` |
| Section 4.4 (`\ref{sec:helmholtz}`, Eqs. (26)–(29), Fig. 19) | 2D heterogeneous complex PML Helmholtz operator, Gaussian source, differentiable PML profile, skull-ring harmonic curves, normalized plane waves, `SinusoidalILNet` (`82880 < 91394`) | `Papers.arxiv_2302_08263.SinusoidalDecoder`, `Papers.arxiv_2302_08263.EllipticHelmholtzBenchmarks` |

## Formalization Notes

None.
