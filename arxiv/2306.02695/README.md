# Thermality of the zero-point length and gravitational selfduality (`arXiv:2306.02695v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Thermality of the zero-point length and gravitational selfduality* by P. Fernandez de Cordoba, J. M. Isidro, and Rudranil Roy (`arXiv:2306.02695v1`, `main.tex`).

## Source & Attribution

- **Title**: *Thermality of the zero-point length and gravitational selfduality*
- **Author(s)**: P. Fernandez de Cordoba, J. M. Isidro, Rudranil Roy
- **Copyright**: Copyright © 2023 P. Fernandez de Cordoba, J. M. Isidro, Rudranil Roy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.02695 (`arXiv:2306.02695v1`); arXiv gr-qc (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Background Citations

All compiled mathematical definitions, operator constructions, partition functions, Mehler position-kernel representations, trace integrals, moment evaluations, temperature-length relations, and gravitational self-duality constructions of `arXiv:2306.02695v1` are formalized completely without `sorry` on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers inside `namespace Papers.arxiv_2306_02695`.

In Section 1, Eq. `(\ref{treinta})` (dimension-sum expansion of the zero-point-length propagator from Curiel–Finster–Isidro 2020) and Eq. `(\ref{sesentauno})` (Rindler thermalization identity from Padmanabhan 2019 / Rajeev–Padmanabhan 2020) are cited as heuristic background motivation for modeling virtual spacetime dimensions via the truncated harmonic oscillator; neither equation is claimed as a result of this paper or used as a deductive step in its proofs.

## Formalization Notes

- **Appendix 5.2 sign slip (`main.tex:471`, `arXiv:2306.02695v1`)**: Immediately before Eq. `(\ref{630})`, the informal prose writes "adding together Eqs. (606) and (605)", whereas Eq. `(\ref{611})` explicitly subtracts $\int q^2 f_d^{\mathrm{even/odd}}$ from $\int q^2 \varrho_{\mathrm{ho}}^{\mathrm{even/odd}}$. Whenever $d \ge 2$, the subtracted lower-level sum (`(\ref{606})`) is strictly positive, so literal addition strictly differs from Eq. `(\ref{630})`; this is verified under standard Lean axioms by `Papers.arxiv_2306_02695.integral_sq_mul_rhoHoEvenDiag_add_fTruncEven_ne` and `Papers.arxiv_2306_02695.integral_sq_mul_rhoHoOddDiag_add_fTruncOdd_ne`. Following Eq. `(\ref{611})` by subtraction (`Papers.arxiv_2306_02695.integral_sq_mul_rhoTruncDiag_sub`) recovers Eq. `(\ref{630})` (`Papers.arxiv_2306_02695.integral_sq_mul_rhoTruncDiag`) and Eq. `(\ref{625})` (`Papers.arxiv_2306_02695.thermalSecondMomentTrunc_eq`) identically.

## Module Architecture (`Papers.arxiv_2306_02695`)

| Module | Contents | Source (`main.tex`) |
| --- | --- | --- |
| `Basic.lean` | Hyperbolic helpers (`Real.csch`, `Real.sech`, `Real.arcoth`), $\lambda_0$, Compton frequency $\omega = mc^2/\hbar$, $\varepsilon_n$, unitary spatial dilation, scaled Hermite eigenfunctions & basis `\|n⟩` | Sec. 1 (`\ref{scala}`), Sec. 2.1, Sec. 2.2.2 (`\ref{490}`, `\ref{setentacinco}`) |
| `Operators.lean` | Self-adjoint operators $Q, Q^2, H$, rank-one & diagonal trace-class operators (`diagSumCLM`, `IsDensityOperator`), canonical/parity/truncated partition functions | Sec. 1, Sec. 2.1 (`\ref{cientocatorce}`, `\ref{510}`, `\ref{doscientosveinte}`), Sec. 2.2.2 (`\ref{490}`), App. 5.1 (`\ref{570}`, `\ref{576}`) |
| `ThermalOperators.lean` | Thermal, alternating, complex-temperature, and parity density operators $\varrho_{\mathrm{ho}}, \varrho_{\mathrm{ho}}^{\mathrm{alt}}, \varrho_{\mathrm{ho}}^{\mathrm{even/odd}}$ with trace-class and density-operator normalizations | Sec. 2.2.1 (`\ref{matriz}`–`\ref{cuatrocientosveintitres}`) |
| `ThermalKernels.lean` | Off-diagonal Mehler kernel $\varrho_{\mathrm{ho}}(q, q'; \beta)$, $L^2$ operator-kernel pairing, diagonal & alternating analytic continuation, parity diagonals | Sec. 2.2.1 (`\ref{426}`, `\ref{470}`–`\ref{472}`) |
| `CompleteOscillator.lean` | Partition-function trace integrals, normalized density, thermal Gaussian width $\lambda(\beta)$, zero-temperature limit, moments, inverse temperature $\beta_{\mathrm{ho}}$, Boltzmann trace of $Q^2$ | Sec. 2.2.1 (`\ref{560}`), Sec. 2.2.2 (`\ref{500}`, `\ref{setenta}`–`\ref{setentacinco}`, `\ref{490}`) |
| `SelfDuality.lean` | Path-sum action duality & UV suppression, dimensionless Hamiltonian & bounded compact inverse $\tilde H$, UV/IR monotonicity, dual mass $\tilde m$, area/entropy operators $\tilde A, \tilde S$, Bekenstein–Hawking law | Sec. 1 (`\ref{1}`, `\ref{sesentaz}`), Sec. 3 (`\ref{fckt}`–`\ref{inzz}`) |
| `TruncatedDensity.lean` | Truncated density operator $\varrho_d(\beta)$ (positivity, trace-class, density-operator normalization, $d=0/1$ complementarity), parity decompositions, position diagonal $\varrho_d(q; \beta)$ & subtraction sums, App. 5.1 finite sums & integrals | Sec. 2.3.1 (`\ref{452}`–`\ref{603}`), App. 5.1 (`\ref{551}`–`\ref{580}`) |
| `TruncatedOscillator.lean` | Truncated first/second moments, quantum statistical trace for $Q^2$, App. 5.2 derivative evaluation & $\lambda(2\beta)^2 + \lambda_0^2(d - 1/2)$, prose sign-slip counterexamples, zero-temperature limit, end-to-end joint witness | Sec. 2.3.2 (`\ref{474}`–`\ref{610}`), App. 5.2 (`\ref{611}`–`\ref{625}`) |

## Verification

Package modules: [`Papers/arxiv_2306_02695/`](Papers/arxiv_2306_02695/). All modules build cleanly under Lean `v4.36.0` with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and pass `runLinter`, `module-system`, and static hygiene checks.
