# Oracle-Preserving Latent Flows (`arXiv:2302.00806v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All formalized statements in `Papers/arxiv_2302_00806/` match the compiled LaTeX source `main.tex` (`arXiv:2302.00806v1`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). No mathematical discrepancies requiring counterexamples were identified.

### Notation Disambiguation

- **Infinitesimal invariance loss symbol (`main.tex` Eq. (10), line 256 vs. Eq. (8), line 238, and Eq. (13), line 275)**: In `main.tex`, Eq. (10) writes $L_{\text{inv}}$ on the left-hand side for the $\varepsilon^{-2}$-rescaled infinitesimal loss $\frac{1}{m\varepsilon^2}\sum_{i=1}^m [\vec{\varphi}(\mathbf{x}_i + \varepsilon \mathcal{G}_{\mathcal{W}}(\mathbf{x}_i)) - \vec{y}_i]^2$, whereas Eq. (8) uses $L_{\text{inv}}$ for the finite invariance loss and Eq. (13) refers to the infinitesimal term as $L_{\text{inf}}$. The formalization distinguishes the two functionals as `invarianceLoss` and `infinitesimalLoss`, linked by `infinitesimalLoss_eq_invarianceLoss_div`.

## Source & Attribution

- **Title**: *Oracle-Preserving Latent Flows*
- **Author(s)**: Alexander Roman, Roy T. Forestano, Konstantin T. Matchev, Katia Matcheva, Eyup B. Unlu
- **Copyright**: Copyright © 2023 Alexander Roman, Roy T. Forestano, Konstantin T. Matchev, Katia Matcheva, Eyup B. Unlu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.00806 (`arXiv:2302.00806v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory formalizes the mathematical framework of *Oracle-Preserving Latent Flows* (`main.tex`, `arXiv:2302.00806v1`) inside `namespace Papers.arxiv_2302_00806`. Every definition and theorem is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### Scope

- **Formalized mathematics**: Dataset and oracle symmetry predicates (Section 2); finite invariance loss $L_{\mathrm{inv}}$, infinitesimal transformations $\mathbf{I} + \varepsilon \mathcal{G}$, feedforward ReLU network realization, infinitesimal invariance loss $L_{\mathrm{inf}}$ and its first-order directional limit as $\varepsilon \to 0$, generator normalization loss $L_{\mathrm{norm}}$ and empirical variance decomposition, multi-generator orthogonality loss $L_{\mathrm{ortho}}$ and generator count bounds, and Frobenius Lie-algebra closure loss $L_{\mathrm{closure}}$ (Section 3); prediction-preserving (`argmax`) vs. logit-preserving symmetries, ignorable (cyclic) coordinates, autoencoder latent-to-feature symmetry transfer, and level-set tangency degree-of-freedom bounds explaining the $\ell = 2, N_g = 2$ obstruction and $\ell = 3, N_g = 2$ feasibility (Sections 4–5).
- **Empirical experiments**: Numerical training experiments with Adam/PyTorch on the MNIST dataset and visual streamline plots (Sections 4–5) are empirical demonstrations and are not formalized as mathematical theorems.

## Module Structure

- `Papers/arxiv_2302_00806/` — Root export module re-exporting both submodules.
- `Papers/arxiv_2302_00806/LossFunctionals.lean` — Symmetries, finite and infinitesimal invariance losses, ReLU network realization, directional limit, normalization and orthogonality losses, Frobenius closure loss, and concrete `SO(2)` / matrix closure witnesses (Sections 2–3).
- `Papers/arxiv_2302_00806/LatentFlows.lean` — Prediction (`argmax`) vs. logit symmetry, ignorable (cyclic) coordinates, autoencoder encoder-decoder symmetry transfer, and level-set tangent dimension bounds for $\ell = 2$ and $\ell = 3$ (Sections 4–5).
- `## Formalization Notes` — Formalization notes and source correspondence.
