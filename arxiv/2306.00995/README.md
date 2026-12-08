# A Note About Grothendieck's Constant (`arXiv:2306.00995v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jean-Louis Krivine's paper *"A note about Grothendieck's constant"*
(`arXiv:2306.00995v1`).

## Formalization Notes

Jean-Louis Krivine, *"A note about Grothendieck's constant"*, `arXiv:2306.00995v1`
(https://arxiv.org/abs/2306.00995).

None.

## Source & Attribution

- **Title**: *A note about Grothendieck's constant*
- **Author(s)**: Jean-Louis Krivine
- **Copyright**: Copyright © 2023 Jean-Louis Krivine (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.00995 (`arXiv:2306.00995v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, Gaussian expectation and Lebesgue integral representations, complex
analytic continuation and parity identities on the strip $\{z \in \mathbb{C} \mid |\mathrm{Re}(z)| < 1\}$,
polar and radial coordinate reductions, rigorous numerical lower bounds at $\eta = 0.228$, and
Theorem 1 of `arXiv:2306.00995v1` are formalized and proved under **standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero additional megatheorem axioms or
conditional conjecture hypotheses.

Introductory historical remarks citing external bounds on Grothendieck's constant $K_G$ from
Grothendieck (1953), Krivine (1979), and Braverman–Makarychev–Makarychev–Naor (2011), together with
the illustrative Mathematica and Maxima quadrature transcripts displayed after the proof, serve as
exposition in the note; the numerical integral inequality itself is established analytically in
`Papers/arxiv_2306_00995/Bound.lean`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2306_00995/Defs.lean` | Complex strip `unitStrip`, principal complex arcsine `arcsinStrip`, correlated $n$-pair Gaussian law `jointBivariateStdGaussian`, `phiReal`, `phiComplex`, `phiIDivI`, `hermiteTwo`, Krivine's three-variable test functions `krivineF` and `krivineG`, and `krivineReducedIntegral`. |
| `Papers/arxiv_2306_00995/Reduction.lean` | Equivalence of `phiReal` and `phiComplex` on $(-1, 1)$, complex analyticity `analyticOnNhd_phiComplex` and oddness `phiComplex_neg` on `unitStrip`, evaluation at $z = i$, Gaussian conditional sign-correlation reduction (`phiReal_krivine_eq_expectation`, `phiReal_krivine_eq_integral`), and analytic continuation + polar/radial coordinate transformation to `krivineReducedIntegral (2 * ε)` (`phiIDivI_krivine_eq_krivineReducedIntegral`). |
| `Papers/arxiv_2306_00995/Bound.lean` | Rigorous analytic proof (`krivineReducedIntegral_gt_two_div_pi_mul_log`) via Bernstein-certified Chebyshev approximation of $\mathrm{arsinh}$, Wallis/Bessel Taylor bounds on $[0, 9]$, certified antiderivatives, and $(9, \infty)$ tail estimation that `krivineReducedIntegral (57 / 250) > (2 / π) ln(1 + √2)`. |
| `Papers/arxiv_2306_00995/Main.lean` | Verification of coordinate independence, standard normal marginals, and $\mathbb{E}[X_i Y_i] = t$, real oddness and analyticity around $0$, uniqueness of analytic continuation on `unitStrip`, baseline sharpness equality at $\varepsilon = 0$, and Theorem 1: `exists_odd_measurable_phiIDivI_gt_two_div_pi_mul_log` and `exists_odd_phiIDivI_gt_two_div_pi_mul_log`. |
| `Papers/arxiv_2306_00995/` | Umbrella module re-exporting all declarations under `namespace Papers.arxiv_2306_00995`. |
