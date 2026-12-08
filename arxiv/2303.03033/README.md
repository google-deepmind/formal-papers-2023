# Mathematical Model of a Remotely Controlled Skid-Slip Tracked Mobile Robot

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Alessia Ferraro, Vito Antonio Nardi, and Valerio Scordamaglia, *"Mathematical model of a remotely controlled skid-slip tracked mobile robot"* (`arXiv:2303.03033v1`).

## Source & Attribution

- **Title**: *Mathematical model of a remotely controlled skid-slip tracked mobile robot*
- **Author(s)**: Alessia Ferraro, Vito Antonio Nardi, Valerio Scordamaglia
- **Copyright**: Copyright © 2023 Alessia Ferraro, Vito Antonio Nardi, Valerio Scordamaglia (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.03033 (`arXiv:2303.03033v1`); arXiv cs.RO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

- `Papers/arxiv_2303_03033/`: Root module exporting all declarations in `namespace Papers.arxiv_2303_03033`.
- `Papers/arxiv_2303_03033/Kinematics.lean`: Section 1 (, equations –, Figure ) — planar tracked robot kinematics, track-to-body allocation matrix $J$ and its inverse $J^{-1}$, track-ground slip matrix $H(\mu_r, \mu_l)$, inertial-to-trajectory frame roto-translation $R_E^L(\theta_0)$, desired straight-line trajectory $q_L^D(t)$, and exact nonlinear trajectory tracking error dynamics $\dot{e}(t)$.
- `Papers/arxiv_2303_03033/Linearization.lean`: Section 1 — vanishing of the nonlinear tracking error vector field along the nominal trajectory $\Sigma(t) = (q_L^D(t), u^D, \mathbf{1})$, exact partial and joint Fréchet derivatives $(A, B, B_D)$, nilpotency $A^2 = 0$, and closed-form matrix exponential $\exp(s A) = I_3 + s A$.
- `Papers/arxiv_2303_03033/NetworkedControl.lean`: Subsection 1.1 (, equations –, Figure ) — total loop delay $\tau = \tau^{SC} + \tau^{CA} + \tau^C$, variation-of-constants discretization over $[t_k, t^1]$ and $[t^1, t_{k+1}]$, recombined discrete-time tracking error dynamics, augmented lifted state-space representation $\tilde{\xi}_k = [e_k^T, \delta u_{k-1}^T]^T$, and exact norm-bounded Linear Fractional Transformation (LFT) uncertainty embedding with $\|\Delta_k\|_2 < 1$ in the induced Euclidean $L^2$ operator norm.
- `## Formalization Notes`: Mathematical formalization notes for `arXiv:2303.03033v1`.

## Scope

Every mathematical definition, equation, and derivation in `Robot_model.tex` (`arXiv:2303.03033v1`) is formalized in `namespace Papers.arxiv_2303_03033` and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
