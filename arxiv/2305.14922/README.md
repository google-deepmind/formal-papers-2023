# Formalization of `arXiv:2305.14922v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

1. **Upper bound of the resonant truncated position factor $I_x^{\mathrm{(res)}}$ (Section 3.2, `main_arxiv.tex:592–593`)**:
   Following Equation `\eqref{Ip_resonance}`, the text states that $I_x^{\mathrm{(res)}}$ may approach $0$ or $2$, however large $L$ is taken, noting that for small $\tau$ the numerator $\mathrm{erf}(u + v) + \mathrm{erf}(u - v)$ (with $u = \sqrt{\beta k / 2}\,L$ and $v = \frac{\beta k_D}{2\sqrt{2\beta k}}(\omega\tau + \frac{1}{2}\sin 2\omega\tau)$) becomes a sum of two equal terms approaching $2$ as $L \to \infty$. Because $I_x^{\mathrm{(res)}}$ divides that numerator by $2\,\mathrm{erf}(u)$, the factor of $2$ cancels in the ratio, so $0 < I_x^{\mathrm{(res)}} \le 1$ universally for all $\beta, k_p, k_D, m, L > 0$ and $\tau \in \mathbb{R}$, with $I_x^{\mathrm{(res)}} = 1$ at $\tau = 0$.
   - **Formalized sharp bounds and counterexamples** (`Papers/arxiv_2305_14922/PeriodicOscillator.lean`): `resonantTruncIx_pos_le_one`, `resonantTruncIp_pos_le_one`, `resonantTruncAvg_pos_le_one`, `resonantTruncIx_witness_zero`, `resonantTruncIx_witness_arbitrary_L_tau`, and `resonantTruncIx_num_tendsto_two_while_ratio_one`.

2. **Prefactor typo in intermediate Appendix A expression (`main_arxiv.tex:1040–1044`)**:
   In the intermediate display following Equation `\eqref{velave}`, the exponent prefactor is written $\frac{k_D^2 \ell^2}{k\omega}$ instead of $\frac{k_D^2 \ell^2 m}{k^2}$ (compare Equations `\eqref{aveWJl}`, `\eqref{positave}`, and `\eqref{velave}` at lines `1007`, `1025`, and `1032`, which carry the dimensionally consistent factor $\frac{k_D^2 \ell^2 m}{k^2}$). With the corrected factor $\frac{k_D^2 \ell^2 m}{k^2}$, the trigonometric identity $\sin^2(\omega B/\ell) + (\cos(\omega B/\ell) - 1)^2 = 2(1 - \cos(\omega B/\ell))$ yields the exact cancellation in Equation `\eqref{aveWJlfin}`.
   - **Formalized cancellation** (`Papers/arxiv_2305_14922/LinearOscillator.lean`): `linearOscillator_exponent_cancellation` and `linearOscillator_jarzynski_full_avg`.

3. **Support interval of the central repulsive barrier (Section 4, `main_arxiv.tex:814–815, 825–826`)**:
   Although the 1D box $[-L, L]$ is centered at $x = 0$ (Figure `\ref{fig:Gas_in_box}`), the barrier potential $\Phi(x; \lambda)$ and infinitesimal work $\mathrm{d}w_i$ are written with support $[1/2 - \epsilon, 1/2 + \epsilon]$ rather than $[-\epsilon, \epsilon]$. Both intervals are covered by parameterizing `barrierPotential` and `barrierWorkRate` over an arbitrary closed interval $[a, b]$ and instantiating both $[1/2 - \epsilon, 1/2 + \epsilon]$ and $[-\epsilon, \epsilon]$.
   - **Formalized statements** (`Papers/arxiv_2305_14922/IdealGasExpansion.lean`): `hasDerivAt_barrierPotential`, `hasDerivAt_barrierPotential_literal`, and `hasDerivAt_barrierPotential_centered`.

## Source & Attribution

- **Title**: *Finite reservoirs and irreversibility corrections to Hamiltonian systems statistics*
- **Author(s)**: Matteo Colangeli, Antonio Di Francesco, Lamberto Rondoni
- **Copyright**: Copyright © 2023 Matteo Colangeli, Antonio Di Francesco, Lamberto Rondoni (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.14922 (`arXiv:2305.14922v1`); arXiv cond-mat.stat-mech (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all analytical definitions, derivations, and mathematical propositions in Sections 2, 3.1–3.4, 4, and Appendices A–B of `arXiv:2305.14922v1`, proved in Lean 4 (`v4.36.0`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **`Papers/arxiv_2305_14922/JarzynskiTheory.lean`** (Section 2 & Appendix A.6–A.7): System–environment Hamiltonian decomposition $\mathcal{H} = H_S + H_E + h_I$, canonical partition functions and ensemble averages, Liouville volume-preservation proof of the Jarzynski equality $\langle e^{-\beta W_J} \rangle_0 = Z_\tau / Z_0 = e^{-\beta \Delta F}$, and truncated canonical ensembles on $[-L, L] \times [-M, M]$.
- **`Papers/arxiv_2305_14922/LinearOscillator.lean`** (Section 3.1 & Appendix A): 1D harmonic oscillator driven by a linearly moving trap $\lambda(t) = \ell t$, exact Jarzynski work, full-canonical protocol independence, truncated factorization $\langle e^{-\beta W_{J,\ell}} \rangle_{0;L,M} = I_{\exp} \cdot I_x \cdot I_p$, large-$(L, M)$ convergence to the canonical limit, and finite-size departure regimes for fast protocols or large mass $m$.
- **`Papers/arxiv_2305_14922/PeriodicOscillator.lean`** (Section 3.2 & Appendix B): Periodically driven single harmonic oscillator ($\lambda(t) = \sin \gamma t$) in both the non-resonant ($\gamma \neq \omega$) and resonant ($\gamma = \omega$) regimes, exact error-function factorizations, resonant decay $I_x^{\mathrm{(res)}} \to 0$ as $\tau \to \infty$, and universal bounds $0 < I_x^{\mathrm{(res)}}, I_p^{\mathrm{(res)}} \le 1$.
- **`Papers/arxiv_2305_14922/CoupledOscillators.lean`** (Sections 3.3–3.4): Periodically driven system oscillator coupled to a harmonic environment oscillator on 4D symplectic phase space, full-canonical Jarzynski equality via 4D Gaussian integration, dominated-convergence recovery from truncated ensembles as $\min(L, M) \to \infty$, and inverse-temperature scaling equivalence $(x, p) \mapsto (\sqrt{\beta}\,x, \sqrt{\beta}\,p)$.
- **`Papers/arxiv_2305_14922/IdealGasBilliard.lean`** (Section 4, Eqs. 4.1–4.4): 1D specular billiard dynamics on $[-L, L]$, rightward and leftward velocity arrival intervals, double-integral representation, and closed-form error-function series for the right-half particle fraction $N_R(\tau) / N$.
- **`Papers/arxiv_2305_14922/IdealGasExpansion.lean`** (Section 4, Eqs. 4.4–4.7): Strict bounds $0 < N_R(\tau) / N < 1$, short-time limit $N_R(\tau) / N \to 0$ as $\tau \to 0^+$, quantitative equipartition bound $|N_R(\tau)/N - 1/2| \le 2L / (\sigma \tau \sqrt{2\pi})$ and large-time equipartition $N_R(\tau) / N \to 1/2$ as $\tau \to \infty$, non-integrability of $1/|v|$ in 1D vs. characteristic timescale $\hat{t} = 2L / \langle |v| \rangle = \sqrt{2\pi}\,L/\sigma$, repulsive barrier potential work rate, and half-box free-energy difference $\Delta F = -\beta^{-1}\log 2$.
- **`Papers/arxiv_2305_14922/`**: Root umbrella module re-exporting all six paper modules.

Numerical Monte Carlo / ODE trajectory plots in Figures 1–4 and 6 are empirical simulations illustrating the analytical formulas and are not formalized as closed-form identities; the analytical parameter scalings and asymptotic regimes analyzed in Section 3.4 and Section 4 are formally proved. See `## Formalization Notes` for three minor typographical/statement discrepancies in the preprint.
