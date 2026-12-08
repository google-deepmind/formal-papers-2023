# Machine Learning of Evolving Physics-Based Material Models for Multiscale Solid Mechanics

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of the mathematical theory, hybrid
constitutive architecture, and elastoplastic material models in I. B. C. M. Rocha, P. Kerfriden,
and F. P. van der Meer, *Machine learning of evolving physics-based material models for multiscale
solid mechanics* (`arXiv:2301.13547v1`).

## Source & Attribution

- **Title**: Machine learning of evolving physics-based material models for multiscale solid
  mechanics
- **Authors / Creators**: I. B. C. M. Rocha, P. Kerfriden, F. P. van der Meer
- **Source**: [https://arxiv.org/abs/2301.13547](https://arxiv.org/abs/2301.13547) (`arXiv:2301.13547v1`, 2023-01-31)
- **Copyright**: Copyright © 2023 I. B. C. M. Rocha, P. Kerfriden, F. P. van der Meer (retained by
  the authors under the Creative Commons license below)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original source work and this adapted formalization are
  provided without warranties of any kind, as set forth in Section 5 of CC BY 4.0
  ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2301_13547/`, the
  umbrella module `Papers/arxiv_2301_13547/`, and this companion `README.md` are an
  AI-generated Lean 4 formalization adapted from the source preprint. No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `namespace Papers.arxiv_2301_13547` compile with zero `sorry`s and depend
strictly on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Covered mathematical theory (Sections 2, 3, and 4.1–4.5)**:
  - First-order $\mathrm{FE}^2$ kinematics, small-strain equilibrium, volume-averaged stress
    homogenization, Hill–Mandel macrohomogeneity with a non-degenerate 3D witness,
    internal-variable constitutive operators, and physical rest-invariance vs. recurrent latent
    drift (`ScaleBridging.lean`);
  - Hybrid encoder–decoder architecture (both direct feature extractors and precalibrated-model
    feature extractors with a non-degenerate 3D witness), small-strain invariants `[I₁^ε]`,
    `[I₁^ε, I₂^ε]`, `[J₂^ε]`, `[I₁^ε, J₂^ε]` with lossless 3D bijection, $O(d)$
    frame-independence inheritance vs. impossibility for arbitrary orthogonal-invariant direct stress
    surrogates, and frame-invariant history-aware argmax feature extraction
    (`HybridArchitecture.lean`);
  - Sigmoid-bounded output parameter scaling, SELU activation, 5-layer width-50 FNN encoder
    architecture and global Lipschitz bounds, Gaussian observation MLE vs. squared-loss
    minimization, and exact Fréchet Backpropagation Through Time with a non-degenerate witness
    (`NeuralEncoder.lean`);
  - Isotropic linear-elastic and associative perfectly-plastic $J_2$ decoders (exact radial return
    mapping, KKT complementarity, nonnegative plastic dissipation, frame equivariance, and physical
    rest-invariance) (`MaterialDecoders.lean`);
  - Non-associative pressure-dependent Melro et al. plasticity (uniaxial tension/compression yield,
    plastic Poisson ratio, convexity, frame invariance, unique implicit backward-Euler
    return-mapping existence and KKT complementarity, exact directional yield gradient, and
    constructive loss of tangent major symmetry, positive definiteness, and strong ellipticity in
    the Section 4.4 bounded parameter regime) (`MelroPlasticity.lean`);
  - Semi-explicit online Gauss-point wrapper (`wrapperStep` matching Algorithm 1),
    inherited strong ellipticity (`PosDef` / `PosSemidef`) of elastic and $J_2$ decoders,
    acoustic-tensor localization loss $L_{\mathrm{Q}}$ triggered by the real Melro tangent tensor,
    SELU FNN explicit parameter-update step-size error bound, and a non-degenerate nonzero-weight
    3D Melro hybrid surrogate witness (`OnlineStabilization.lean`).
- **Outside deductive scope**:
  - The empirical C++ Jem/Jive finite-element benchmarks, random monotonic dataset sampling,
    training-loss curves, and numerical comparisons against the precalibrated Vogler et al.
    mesomodel in Section 4 (including the 2D RVE mesh and 1620-triangle tapered bar `FE^2`
    simulations) are computational experiments outside deductive mathematical formalization.

## Module Structure

- `Papers/arxiv_2301_13547/`: Top-level umbrella re-exporting all paper modules.
- `Papers/arxiv_2301_13547/ScaleBridging.lean`: Section 2 ($\mathrm{FE}^2$ displacement ansatz,
  homogenization, Hill–Mandel macrohomogeneity, internal-variable models, rest invariance).
- `Papers/arxiv_2301_13547/HybridArchitecture.lean`: Sections 3.1–3.2 & 4.2 (hybrid architecture,
  invariant feature spaces, frame-equivariance inheritance, history-aware argmax features).
- `Papers/arxiv_2301_13547/NeuralEncoder.lean`: Sections 3.3 & 4.1 (sigmoid parameter bounds, SELU
  FNN encoder and Lipschitz bounds, Gaussian MLE, exact BPTT).
- `Papers/arxiv_2301_13547/MaterialDecoders.lean`: Sections 3.4 & 4.2–4.3 (isotropic linear-elastic
  and associative $J_2$ material decoders).
- `Papers/arxiv_2301_13547/MelroPlasticity.lean`: Sections 3.4, 3.6 & 4.4 (non-associative Melro
  et al. plasticity decoder, backward-Euler return-map existence/uniqueness, exact yield gradient,
  and loss of tangent symmetry, positive definiteness, and ellipticity).
- `Papers/arxiv_2301_13547/OnlineStabilization.lean`: Sections 3.5–3.6 & 4.5 (online wrapper,
  inherited strong ellipticity, acoustic-tensor stabilization loss, SELU step-size bound, and
  joint 3D hybrid surrogate witness).

## Formalization Notes

Four minor notation and index-bound discrepancies in `arXiv:2301.13547v1` were identified during
formalization; each is recorded with a repaired formulation (and formal counterexamples where
applicable) under standard Lean axioms:

1. **Precision vs. variance in the Gaussian MLE observation model (Section 3.3, Eqs. (13)–(14),
   `arXiv:2301.13547v1`)**:
   Under the observation model $\boldsymbol{\sigma} = \widehat{\boldsymbol{\sigma}}(\boldsymbol{\varepsilon}, \mathbf{w}) + \xi$ with $\xi \sim \mathcal{N}(\xi \mid \mathbf{0}, \beta^{-1}\mathbf{I})$ (Eq. (13)) and squared-error loss $L = \frac{1}{2}\sum_{n=1}^N \|\boldsymbol{\sigma}_n - \widehat{\boldsymbol{\sigma}}(\boldsymbol{\varepsilon}_n, \mathbf{w})\|^2$ (Eq. (14)), the following sentence refers to $\beta = N / (2 L)$ as the noise variance. In $\mathcal{N}(\mathbf{0}, \beta^{-1}\mathbf{I})$, $\beta$ is the precision (inverse variance), whereas the variance is $\beta^{-1}$; moreover, for $N$ independent $d$-dimensional stress observations, the Gaussian log-likelihood $\ell(\beta, L) = \frac{N d}{2}\log \beta - \frac{N d}{2}\log(2\pi) - \beta L$ is uniquely maximized over $\beta > 0$ at precision $\beta^* = (N d)/(2 L)$ (reducing to $N/(2 L)$ for $d = 1$), giving component variance $(\beta^*)^{-1} = (2 L)/(N d)$. Verified in `Papers.arxiv_2301_13547.isMaxOn_gaussianLogLikelihood_mlePrecision` and `Papers.arxiv_2301_13547.erratum_mle_precision_ne_variance` (`Papers/arxiv_2301_13547/NeuralEncoder.lean`).

2. **Kronecker-delta index typo in the isotropic fourth-order elasticity tensor (Section 3.4,
   Eq. (17), `arXiv:2301.13547v1`)**:
   Eq. (17) prints $D_{ijkl} = G(\delta_{ij}\delta_{kl} + \delta_{il}\delta_{jk}) + (K - \frac{2}{3} G)\delta_{ij}\delta_{kl}$, writing $\delta_{ij}\delta_{kl}$ in place of $\delta_{ik}\delta_{jl}$ in the first shear term. The literal expression halves the pure-shear stress ($\sigma_{01} = G \varepsilon_{01}$ instead of $2 G \varepsilon_{01}$) and shifts the hydrostatic response ($\sigma_{00} = 3 K + 2 G$ instead of $3 K$). Formalized with the standard isotropic tensor $D_{ijkl} = G(\delta_{ik}\delta_{jl} + \delta_{il}\delta_{jk}) + (K - \frac{2}{3} G)\delta_{ij}\delta_{kl}$ (`Elasticity.isotropicElasticity`), with explicit counterexamples `Papers.arxiv_2301_13547.erratum_printedElasticTensor_shear_discrepancy` and `Papers.arxiv_2301_13547.erratum_printedElasticTensor_hydrostatic_discrepancy` (`Papers/arxiv_2301_13547/MaterialDecoders.lean`).

3. **Repeated contraction indices in the elastoplastic stress update (Section 3.4, Eq. (18),
   `arXiv:2301.13547v1`)**:
   Eq. (18) prints $\sigma_{ij} = D_{ijkl}(\varepsilon_{ij} - \varepsilon^{\mathrm{p}}_{ij})$, repeating the free indices $(i, j)$ in place of the contracted dummy indices $(k, l)$. Formalized using the standard double contraction $\sigma_{ij} = \sum_{k,l} D_{ijkl}(\varepsilon_{kl} - \varepsilon^{\mathrm{p}}_{kl})$ in `Papers.arxiv_2301_13547.j2Decoder` and `Papers.arxiv_2301_13547.melroDecoder`, with explicit counterexample `Papers.arxiv_2301_13547.erratum_plasticStressUpdate_repeatedIndex_discrepancy` (`Papers/arxiv_2301_13547/MaterialDecoders.lean`).

4. **Inclusive index range in the history-aware feature extractor (Section 4.2, Eq. (24),
   `arXiv:2301.13547v1`)**:
   Eq. (24) prints $\boldsymbol{\varphi}_T \equiv [\overline{I}^\varepsilon_1, \overline{I}^\varepsilon_2]_T = \operatorname{argmax}_{0 < t < T}((I_1^\varepsilon)^2_t + (J_2^\varepsilon)_t)$ with strict bounds $0 < t < T$ and uses $\operatorname{argmax}$ as shorthand for evaluating the invariant vector at the maximizing step. To match the intended behavior stated immediately afterward—that the history-aware features reduce identically to $[I_1^\varepsilon(\boldsymbol{\varepsilon}_T), I_2^\varepsilon(\boldsymbol{\varepsilon}_T)]$ on monotonic training paths—`Papers.arxiv_2301_13547.historyAwareI1I2` (`Papers/arxiv_2301_13547/HybridArchitecture.lean`) evaluates $[I_1^\varepsilon, I_2^\varepsilon]$ at $t^* = \operatorname{argmax}_{0 \le t \le T}((I_1^\varepsilon)^2_t + (J_2^\varepsilon)_t)$ over the inclusive range $0 \le t \le T$ (`Papers.arxiv_2301_13547.argmaxStep`), preserving exact reduction on monotonic paths (`historyAwareI1I2_eq_featureI1I2_of_monotone`) and parameter freezing on unloading (`historyAwareI1I2_frozen_on_unloading`).
