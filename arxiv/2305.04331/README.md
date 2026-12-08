# The High-Frequency and Rare Events Barriers to Neural Closures of Atmospheric Dynamics (`arXiv:2305.04331v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *The High-Frequency and Rare Events Barriers to Neural Closures of Atmospheric Dynamics*
- **Authors**: Mickaël D. Chekroun, Honghu Liu, Kaushik Srinivasan, and James C. McWilliams
- **Copyright**: Copyright © 2023 Mickaël D. Chekroun, Honghu Liu, Kaushik Srinivasan, and James C. McWilliams (retained under the source paper license)
- **Source**: [https://arxiv.org/abs/2305.04331](https://arxiv.org/abs/2305.04331) (`arXiv:2305.04331v3`, submitted 2023-05-07, updated 2024-03-18; `L80_arXiv_v3.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original paper is provided on an "as-is" and "as-available" basis without warranties of any kind, as set forth in Section 5 of the Creative Commons Attribution 4.0 International Public License ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2305_04331/` and `Papers/arxiv_2305_04331/`, together with `README.md`, constitute an AI-generated formalization adapted from `arXiv:2305.04331v3` by translating its analytical equations, architectures, and structural properties into Lean 4. No endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope

All paper-specific declarations reside in `namespace Papers.arxiv_2305_04331`, and all formalized definitions and theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero imported `PaperLib` megatheorems, and zero open-conjecture hypotheses:

- **Formalized analytical content**:
  - The nine-dimensional Lorenz 1980 (L80) truncation of the Primitive Equations (`Eq. (1)` / `Eq_L9D`), its smooth vector field on 9D Euclidean space, maximal local flow existence and forward uniqueness, rotational self-advection and topographic advection orthogonality identities, invariance of the mode-1 Hadley subspace, exact mode-1 two-lobe involution symmetry $(u_1, u_2, u_3) \mapsto (u_1, -u_2, -u_3)$ under $h_2 = h_3 = F_2 = F_3 = 0$, and full Klein-four equivariance when $h = F = 0$.
  - The Balance Equation (BE) height parameterization $G_i(\boldsymbol{y}) = y_i - \frac{2c^2}{a_i} y_j y_k$ (`Eq. (B1)` / `BE_z_in_y`), its exact equivalence to the leading-order $\boldsymbol{x} = 0$ balance of `Eq. (1)`, the implicit linear-system BE manifold $\Phi(\boldsymbol{y}) = [M(\boldsymbol{y}, G(\boldsymbol{y}))]^{-1} d(\boldsymbol{y}, G(\boldsymbol{y}))$ (`Eq. (B2)` / `Eq_phi`) derived from tangency $DG(\boldsymbol{y})\dot{\boldsymbol{y}} = \dot{\boldsymbol{z}}$ with explicit closed-form origin determinant and open-neighborhood invertibility around $\boldsymbol{y} = 0$, and the reduced 3D closure ODE (`Eq. (B3)` / `BE_in_y` and `Eq. (6)` / `Eq_low-passNN`) with exact projection consistency and two-lobe symmetry preservation.
  - Multilayer perceptron (MLP) parameterizations with affine input normalization, $L$ hidden layers of $p$ neurons with $\tanh$ activation, and affine output reversal (`Eq. (2)` / `Eq_Z`), built on `PaperLib.NumericalAnalysis.NeuralNetwork`, covering all paper architectures (`[3, 5, 3]`, `[6, 5, 3]`, Settings I–IV `[3, 20, 3]` and `[3, p, p, 3]`, and deep `NN5` `[3, 20, 20, 20, 20, 20, 3]`), together with $C^\infty$ smoothness, uniform output boundedness for $L \ge 1$, global Lipschitz continuity, two-stage and vanilla empirical $L^2$ losses (`Eqs. (3), (4), (7)` / `Eq_loss1`, `Eq_loss2`, `Eq_loss_vanilla`), train/validation/test split additivity, and hemisphere surface charts on $y_1^2 + y_2^2 + y_3^2 = r^2$.
  - Centered moving-average low-pass filtering over the gravity-wave period $T_{GW}$ (bridged to `Dynamics.periodAverage`), exact cancellation of zero-mean $T_{GW}$-periodic fast gravity-wave harmonics, Cauchy–Schwarz sample-mean bounds for the high-frequency residual `Eq. (5)` (`Eq_residual_err`), well-posedness of the slow and vanilla neural closure ODEs, finite-sample offline-loss non-identifiability of online closure vector fields, non-commutativity of quadratic balance maps with low-pass input filtering (Section II, Fig. 2), and origin necessary conditions plus concrete Setting-I `[3, 20, 3]` witnesses for two-lobe symmetry breaking versus equivariance (Section IV, Fig. 7).
  - Lobe-transition and sojourn-time geometry for threshold $y_b > 0$ ($y_a = -y_b$, $y_b = 0.2$): disjointness and involution duality of the right lobe, left lobe, and fast-oscillation grey zone $(-y_b, y_b)$, immunity of significant lobe extrema to arbitrary zero-crossing bursts confined to $[-y_b, y_b]$, Intermediate Value Theorem existence of earliest zero-crossing transition instants between alternating lobe extrema, telescoping sojourn durations, and the tail-integral dichotomy between exponential sojourn fits $a e^{b t}$ ($a = 2292, b = -6.05 \times 10^{-2}$) and finite-barrier sojourn densities ($T_{\max} = 60$ days).
- **Out-of-scope empirical numerical simulations**:
  - The 700-day and 500-year (`Δt = 0.75 min`) numerical integrations of `Eq. (1)` at $F_1 = 0.3027$ and $F_1 = 6.97 \times 10^{-2}$, the specific finite-epoch Levenberg–Marquardt trained weight matrices `NN₁` and `NN₂` (whose numerical weights and biases are not tabulated in the preprint), and the empirical sojourn-time histograms and power spectral density plots in Figures 1–10 and Tables I–II are computational experiments rather than analytical theorems and are not formalized.

## Section-to-Module Mapping

| Source location | Lean module | Contents |
|:--- |:--- |:--- |
| `L80_arXiv_v3.tex` Sec. II (`Eq_L9D`, `Eq. (1)`), Secs. II–IV symmetry, Appendix A | `Papers/arxiv_2305_04331/Lorenz80.lean` | 9D Lorenz 1980 ODE, smooth vector field, local flow & uniqueness, advection orthogonality, mode-1 Hadley invariance, two-lobe and Klein-four symmetries |
| `L80_arXiv_v3.tex` Appendix B (`BE_z_in_y` / `Eq. (B1)`, `Eq_phi` / `Eq. (B2)`, `BE_in_y` / `Eq. (B3)`), Sec. II (`Eq_low-passNN` / `Eq. (6)`) | `Papers/arxiv_2305_04331/BalanceManifold.lean` | Explicit BE height map $G(\boldsymbol{y})$, steady-$\boldsymbol{x}$ balance, $3 \times 3$ tangency BE linear system & open-neighborhood invertibility, reduced 3D closure ODE & symmetry preservation |
| `L80_arXiv_v3.tex` Sec. II (`Eq_Z` / `Eq. (2)`, `Eq_loss1` / `Eq. (3)`, `Eq_loss2` / `Eq. (4)`, Table I, Fig. 1) & Sec. IV (`Eq_loss_vanilla` / `Eq. (7)`, Table II, Figs. 6, 9) | `Papers/arxiv_2305_04331/NeuralParameterization.lean` | Normalized `tanh` MLPs over `NeuralNetwork.ANN`, smoothness/boundedness/Lipschitz bounds, paper architectures (`[3,5,3]`, `[6,5,3]`, Settings I–IV, `NN5`), empirical $L^2$ losses, hemisphere visualization surfaces |
| `L80_arXiv_v3.tex` Sec. III (`Sec_slow_erg`, Fig. 4 / `Fig_sojourn`) | `Papers/arxiv_2305_04331/LobeTransitions.lean` | Right/left lobes and grey zone $(-y_b, y_b)$, fast-burst extremum immunity, IVT earliest zero-crossing instants, sojourn telescoping, exponential vs bounded-barrier tail integrals |
| `L80_arXiv_v3.tex` Sec. II (`Eq_residual_err` / `Eq. (5)`, `Eq_low-passNN` / `Eq. (6)`, Figs. 2–3), Sec. IV (Figs. 7–8), Appendix A (`Sect_Appendix_HLF`) | `Papers/arxiv_2305_04331/FilteringAndClosure.lean` | $T_{GW}$ moving-average filter & harmonic cancellation, HF residual mean bound, slow & vanilla neural closure ODEs, finite-sample non-identifiability, filtered-input quadratic gap, Setting-I symmetry breaking, joint intended-domain benchmark witness |
| Top-level export | `Papers/arxiv_2305_04331/` | Re-exports all five modules |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system Papers.arxiv_2305_04331
```
