# Error analyses of Sinc-collocation methods for exponential decay initial value problems

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Tomoaki Okayama, Ryota Hara, Shun'ichi Goto
- **Preprint / Publication**: `arXiv:2306.15175v3` (updated 2025-07-10; source file `sinc-coll-initval.tex`), published in *Nonlinear Theory and Its Applications, IEICE* **15** (2024), 630–649, DOI: [`10.1587/nolta.15.630`](https://doi.org/10.1587/nolta.15.630)
- **Lean Namespace**: `Papers.arxiv_2306_15175`

## Overview & Verification Status

All compiled definitions, intermediate strip and truncation lemmas, SE/DE-Sinc convergence theorems, SE/DE-Sinc indefinite integration theorems, SE/DE-Sinc-Nyström theorems, and SE/DE-Sinc-collocation convergence theorems from Okayama, Hara, and Goto (`arXiv:2306.15175v3`), together with adjusted formulations and concrete counterexamples for six source discrepancies (Notes #1–#6), are formalized and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`):

- **Core definitions (`Defs.lean`)**: Shifted Sinc basis $S(j,h)(x)$ built on `Real.sinc`, complex strip domains $\mathscr{D}_d$, Single-Exponential ($\psi(x) = \log(1 + e^x)$) and Double-Exponential ($\phi(x) = \log(1 + e^{\pi\sinh x})$) conformal maps and inverses, step-size and truncation formulas (Equations (2.4), (2.5), (2.11), and (2.15)), boundary subtraction and interpolation (Equation (2.7)), Sinc indefinite integration $J(j,h)(x)$ built on `Real.sineIntegral`, SE/DE-Sinc-Nyström linear systems (Equations (3.3) and (3.5)), SE/DE-Sinc-collocation approximations (Equations (4.1) and (4.2)), and explicit constants (Equations (5.3), (6.1), and (5.1)).
- **DE & SE complex strip and boundary-treatment bounds (`DEStripBounds.lean`, `SEStripBounds.lean`, `DEHolomorphic.lean`)**: Complete proofs of Lemma 5.10 (Okayama et al. 2013, Lemma 4.22), Lemma 5.11, Lemma 5.4 (Okayama 2018, Lemma 4.15), Lemma 5.12, Lemma 5.13, Lemma 5.9, Lemma 6.3 (Okayama et al. 2013, Lemma 4.21), Lemma 6.4, Lemma 6.5 (Okayama & Machida 2017, Lemma 7), Lemma 6.6, Lemma 6.2 (repaired to `seDomain d`, Note #4), and the branch-cut-free analytic continuation `deTransformHol` on `stripDomain (π / 2)` (`deDomainHol d`).
- **DE truncation, explicit constant assembly, and SE/DE-Sinc convergence (`DESincApprox.lean`, `DEConvergence.lean`, `SEConvergence.lean`)**: Complete proofs of Lemma 5.3, Proposition 5.5, Proposition 5.6 (Note #3), Proposition 5.7, Lemma 5.2, Theorem 5.1 / Equation (5.1) (Note #2), Theorem 2.3, Theorem 5.8, Theorem 2.4, the unlabelled Hölder boundary theorem (Theorem 5.14, `sinc-coll-initval.tex`, lines 1527–1556, `thm_deSinc_boundary_hoelder` / `thm_deSinc_boundary_hoelder_sSup` with `deSincConstExact 1 d μ`, inheriting Note #2), Theorem 2.1, and Theorem 2.2 (together with SE Hölder boundary specializations and non-vacuity witnesses, built on general complex-strip Whittaker cardinal series bounds in `PaperLib.NumericalAnalysis.Approximation.SincStrip`).
- **SE/DE-Sinc indefinite integration and Nyström convergence (`SEIndefIntegration.lean`, `DEIndefIntegration.lean`, `SENystromConvergence.lean`, `DENystromConvergence.lean`)**: Complete proofs of Theorem 2.5, Theorem 2.6 (with Note #5 domain counterexample `erratum_deIndef_seDomain_counterexample` and repair on `deDomainHol d`), linear-system/collocation equivalences (Equations (3.3) and (3.5)), ODE-to-Volterra bridges, and Theorem 3.1 / Theorem 3.2 with coupled $m = 1$ non-vacuity witnesses (built on complex-strip indefinite Sinc quadrature bounds in `PaperLib.NumericalAnalysis.Approximation.SincIndefiniteStrip`).
- **Stenger bound and SE/DE-Sinc-collocation convergence (`CollocationError.lean`, `SECollocationConvergence.lean`, `DECollocationConvergence.lean`, `DECollocationSymm.lean`)**: Complete proof of Stenger's bound (Lemma 6.1), deterministic collocation-to-Nyström error reductions, Note #1 (`erratum_seSincCollocation_phiInv_fails`), Theorem 4.1 (Note #6: standard-axiom disproof `thm_seSinc_collocation_literal_disproof` / `not_seSinc_collocation_literal` when `β ≤ 1` is omitted, sharp `β ≤ 1` repair `thm_seSinc_collocation` matching Lemma 6.2, and unrestricted `β' := min β 1` corollary `thm_seSinc_collocation_min_one`), and Theorem 4.2 for both the asymmetric `(deTruncM, deTruncN)` formula (4.2) (`thm_deSinc_collocation`) and the symmetric `(n, n)` truncation used in Section 6.2 (`thm_deSinc_collocation_symm`).

Note: The numerical examples section (`sinc-coll-initval.tex` lines 950–1025) is `%`-commented out in the compiled source and is not part of the compiled paper (so the subsequent proof sections are compiled Sections 5 and 6). All six source discrepancies encountered during formalization are documented with concrete counterexamples and repairs in [Formalization Notes](#formalization-notes).

## Module Map

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2306_15175/` | Umbrella module importing all 15 formalization modules |
| `Papers/arxiv-2306.15175/Defs.lean` | Sinc basis, strip domains, SE/DE transforms, Nyström & collocation operators, explicit constants |
| `Papers/arxiv-2306.15175/DEStripBounds.lean` | Complex DE strip bounds (Lemma 5.10 / Lemma 4.22 in Okayama et al. 2013, Lemma 5.4, Lemma 5.12, Lemma 5.9) |
| `Papers/arxiv-2306.15175/SEStripBounds.lean` | Complex SE strip bounds (Lemma 6.3, Lemma 6.5, Lemma 6.2) |
| `Papers/arxiv-2306.15175/DESincApprox.lean` | DE truncation bound (Lemma 5.3), monotonicity propositions, explicit constant assembly |
| `Papers/arxiv-2306.15175/CollocationError.lean` | Stenger's bound (Lemma 6.1), SE/DE collocation error reductions, node interpolation, Note #1 |
| `Papers/arxiv-2306.15175/DEHolomorphic.lean` | Analytic continuation `deTransformHol` on `stripDomain (π / 2)` and uniform strip bounds on `deDomainHol d` |
| `Papers/arxiv-2306.15175/DEConvergence.lean` | DE discretization (Lemma 5.2), Theorem 2.3, Theorem 5.8, Theorem 2.4, unlabelled Hölder boundary theorem (Theorem 5.14, `L1527–1556`) |
| `Papers/arxiv-2306.15175/SEConvergence.lean` | `seTransformC` holomorphy, SE discretization, Theorem 2.1, Theorem 2.2 |
| `Papers/arxiv-2306.15175/DEIndefIntegration.lean` | DE-Sinc indefinite integration (Theorem 2.6), Note #5 counterexample & repair |
| `Papers/arxiv-2306.15175/SEIndefIntegration.lean` | SE-Sinc indefinite integration (Theorem 2.5) |
| `Papers/arxiv-2306.15175/DENystromConvergence.lean` | DE-Sinc-Nyström equivalence (Equation (3.5)), ODE-to-Volterra bridge, Theorem 3.2 |
| `Papers/arxiv-2306.15175/SENystromConvergence.lean` | SE-Sinc-Nyström equivalence (Equation (3.3)), ODE-to-Volterra bridge, Theorem 3.1 |
| `Papers/arxiv-2306.15175/SECollocationConvergence.lean` | Repaired Theorem 4.1 (`β ≤ 1`), `min β 1` corollary, literal `β > 1` disproof (Note #6) |
| `Papers/arxiv-2306.15175/DECollocationConvergence.lean` | Unrestricted Theorem 4.2 on `(deTruncM, deTruncN)` |
| `Papers/arxiv-2306.15175/DECollocationSymm.lean` | Symmetric `(n, n)` DE-Sinc indefinite, Nyström, and collocation convergence (Section 6.2) |
| `## Formalization Notes` | Mathematical discrepancies identified in `sinc-coll-initval.tex` with Lean counterexamples & repairs |

## Formalization Notes

Compiled source: `sinc-coll-initval.tex` (`arXiv:2306.15175v3`, DOI `10.1587/nolta.15.630`).

1. **Inverse conformal transformation in SE-Sinc-collocation formula (Equation (4.1), `sinc-coll-initval.tex`, line 835)**
   - **Note**: Equation (4.1) defines the SE-Sinc-collocation approximate solution $\hat{\mathbf{y}}^{(l)}(t)$ with Sinc basis evaluations $S(k, h)(\phi^{-1}(t))$ (using the Double-Exponential inverse $\phi^{-1}$) instead of $S(k, h)(\psi^{-1}(t))$ (using the Single-Exponential inverse $\psi^{-1}$).
   - **Counterexample and formalization**: In `Papers/arxiv-2306.15175/CollocationError.lean`, `erratum_seSincCollocation_phiInv_fails` shows that for $m = 1$, $M = N = 1$, $h = 1$, $\mathbf{r} = 0$, $K = 0$, $\mathbf{g} = 0$, and constant node values $y^{(l)}_1(\psi(kh)) = 1$, the amended formula `seSincCollocationApprox` (using `seInv t` $= \psi^{-1}(t)$, matching Equation (2.8) and Section 6.1) interpolates $y^{(l)}_1(\psi(1)) = 1$ at $t = \psi(1)$ (`seSincCollocationApprox_node`), whereas substituting `deInv t` $= \phi^{-1}(t)$ violates collocation interpolation.

2. **Denominator exponent in explicit constant $C_\dagger$ (Equation (5.1), `sinc-coll-initval.tex`, line 1054)**
   - **Note**: In Theorem 5.1, the second denominator inside $C_\dagger$ is printed as $\mathrm{arsinh}(d/\mu)(1 + (d/\mu))^{(1-\mu)/2}$ instead of $\mathrm{arsinh}(d/\mu)(1 + (d/\mu)^2)^{(1-\mu)/2}$ (arising from $w(x) = (1 + x^2)\exp(-2\pi x(1 - 1/\mathrm{arsinh}\, x))$ evaluated at $x = d/\mu$ in line 1311). When $0 < d/\mu < 1$, $(1 + d/\mu)^{(1-\mu)/2} > (1 + (d/\mu)^2)^{(1-\mu)/2}$, so the printed constant $C_\dagger$ (`deSincConst`) underestimates the true upper bound (`deSincConstExact`).
   - **Counterexample and formalization**: In `Papers/arxiv-2306.15175/DESincApprox.lean`, `erratum_deSincConst_eq_Cast_lt` proves that for $d = 1/10$, $\mu = 1/2$, $c_\ddagger = 1$, and $n = 1$ (where $d/\mu = 1/5 < 1$), the $n = 1$ sum of the discretization and truncation bounds strictly exceeds $C_\dagger \exp(-\pi d n / \mathrm{arsinh}(d n / \mu))$. `deSinc_const_reduction_exact` proves the corrected bound with `deSincConstExact` for all $d > 0$ and $0 < \mu \le 1$, and `deSinc_const_reduction` proves that the printed formula `deSincConst` remains valid whenever $1 \le d/\mu$. The unlabelled Hölder boundary theorem (Theorem 5.14, `sinc-coll-initval.tex`, lines 1527–1556), which cites Equation (5.1) for $C_\dagger$, is correspondingly formalized in `Papers/arxiv-2306.15175/DEConvergence.lean` as `thm_deSinc_boundary_hoelder` and `thm_deSinc_boundary_hoelder_sSup` using `deSincConstExact 1 d μ`.

3. **Monotonicity direction in Proposition 5.6 (`sinc-coll-initval.tex`, line 1214)**
   - **Note**: Proposition 5.6 states that $\tilde{p}(x) = (\mathrm{arsinh}\, x / x)\sqrt{1 + x^2}$ "monotonically decreases for $x \ge 0$", whereas its proof (lines 1221–1230) shows $\tilde{p}'(x) \ge 0$ (monotonically increasing) and line 1310 uses $\tilde{p}(dn/\mu) \ge \tilde{p}(d/\mu)$ for $n \ge 1$.
   - **Counterexample and formalization**: In `Papers/arxiv-2306.15175/DESincApprox.lean`, `erratum_tildeP_not_antitone` proves `tildeP 1 < tildeP 2 ∧ ¬ AntitoneOn tildeP (Set.Ioi 0)`, and `strictMonoOn_tildeP` proves `StrictMonoOn tildeP (Set.Ioi 0)`.

4. **Conformal-map symbol misprint in Lemma 6.2 (`sinc-coll-initval.tex`, line 1603)**
   - **Note**: Lemma 6.2 states that the Hölder boundary bounds on $\tilde{f}$ hold "for all $z \in \phi(\mathscr{D}_d)$" (the Double-Exponential strip domain) instead of "for all $z \in \psi(\mathscr{D}_d)$" (the Single-Exponential strip domain).
   - **Formalization**: In `Papers/arxiv-2306.15175/SEStripBounds.lean`, `boundarySub_bound_of_mem_seDomain` states and proves the estimate for $z \in \psi(\mathscr{D}_d)$ (`seDomain d`).

5. **Conformal-map symbol misprint in DE indefinite integration and DE-Sinc-Nyström theorems (Theorem 2.6, line 634, and Theorem 3.2, line 789, `sinc-coll-initval.tex`)**
   - **Note**: Theorem 2.6 states that $f$ is analytic in $\phi(\mathscr{D}_d)$ (`deDomainHol d`) with $0 < d < \pi/2$, yet line 634 states that Equation (2.14) holds "for all $z \in \psi(\mathscr{D}_d)$" (`seDomain d`) instead of "for all $z \in \phi(\mathscr{D}_d)$". Theorem 3.2 (line 789) inherits this wording by referencing Theorem 2.6. In fact $\phi(\mathscr{D}_d) \not\subseteq \psi(\mathscr{D}_d)$ (since $\psi(\mathscr{D}_1)$ has $|\mathrm{Im}\, w| < \pi/2$ whereas $\phi(\mathscr{D}_1)$ contains points with $|\mathrm{Im}\, z| > \pi/2$), and an entire function satisfying Equation (2.14) on $\psi(\mathscr{D}_1)$ need not satisfy it on $\phi(\mathscr{D}_1)$ (nor be bounded/integrable on $\phi(\mathscr{D}_1)$).
   - **Counterexample and formalization**: In `Papers/arxiv-2306.15175/DEIndefIntegration.lean`, `erratum_deDomainHol_not_subset_seDomain` proves `(∀ w ∈ seDomain 1, |w.im| < Real.pi / 2) ∧ ∃ z ∈ deDomainHol 1, Real.pi / 2 < |z.im| ∧ z ∉ seDomain 1`, and `erratum_deIndef_seDomain_counterexample` proves that `f z = Complex.exp (-(1 + Complex.I) * z)` satisfies Equation (2.14) on `seDomain 1` (`α = 1`, `β = 1`, `cDagger = exp(π / 2)`) while failing Equation (2.14) on `deDomainHol 1` for every `c > 0`, `0 < α ≤ 1`, and `β > 0`. `thm_deSinc_indef` and `thm_deSinc_indef_sSup` (as well as `thm_deSinc_Nystrom` in `Papers/arxiv-2306.15175/DENystromConvergence.lean`) state and prove the amended theorems on `deDomainHol d` ($\phi(\mathscr{D}_d)$).

6. **Omitted $\beta \le 1$ condition in Theorem 4.1 (`sinc-coll-initval.tex`, lines 859–887)**
   - **Note**: Theorem 4.1 inherits only `0 < α ≤ 1` and `β > 0` from Theorem 3.1, omitting the condition `β ≤ 1` required when Section 6.1 invokes Lemma 6.2 (`sinc-coll-initval.tex`, line 1597). When `β > 1` (e.g. `α = 1`, `β = 2`, `d = 1`, $m = 1$, $K = 0$, $y(t) = e^{-2t}$, $g(t) = -2e^{-2t}$, $r = 1$), the truncation indices (2.4) give $M = n$ and $N = \lceil n/2 \rceil$, so at the collocation-beyond-grid point $t = \psi((N+1)h)$ with $n = 2k$, the interpolation residual $|y(t) - \hat{y}^{(l)}(t)|$ decays only like $e^{-\frac{1}{2}\sqrt{\pi n}}$ rather than the claimed $O(\sqrt{n}\log(n+1)e^{-\sqrt{\pi n}})$ rate, making the literal statement without `β ≤ 1` false.
   - **Lean 4 counterexample and formalization**: In `Papers/arxiv-2306.15175/SECollocationConvergence.lean`, `thm_seSinc_collocation_literal_disproof` and `not_seSinc_collocation_literal` prove the standard-Lean-axioms refutation of the literal theorem when `β ≤ 1` is omitted (together with a concrete witness showing all standing hypotheses hold at `α = 1`, `β = 2`, `d = 1`). Adding `β ≤ 1` yields the sharp repaired convergence theorems `thm_seSinc_collocation`, `thm_seSinc_collocation_of_ode`, and `thm_seSinc_collocation_max_sSup`; moreover, for arbitrary `β > 0`, substituting `β' := min β 1` in the truncation indices `seTruncM`, `seTruncN` restores the full `O((C + CHat * ‖A⁻¹‖) * √n * log(n + 1) * exp(-√(π d min(α, β) n)))` rate unconditionally (`thm_seSinc_collocation_min_one`).

## Source & Attribution

- **Title**: *Error analyses of Sinc-collocation methods for exponential decay initial value problems*
- **Author(s)**: Tomoaki Okayama, Ryota Hara, Shun'ichi Goto
- **Copyright**: Copyright © 2024 Tomoaki Okayama, Ryota Hara, Shun'ichi Goto (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.15175 (`arXiv:2306.15175v3`); DOI: https://doi.org/10.1587/nolta.15.630; arXiv math.NA (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
