# Formalization of *Pseudorandomness of the Schrödinger map equation* (`arXiv:2311.01611v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The following mathematical discrepancies were identified while formalizing Sandeep Kumar, *Pseudorandomness of the Schrödinger map equation* (`arXiv:2311.01611v1`, `PseduorandomSME.tex`). Each entry cites the exact location in `PseduorandomSME.tex`, states the verified repair used in the formalization, and references a compiling Lean 4 counterexample on genuine domain objects.

1. **Missing imaginary unit $i$ in the Hasimoto wave expression (Section 1, cubic NLS display, `PseduorandomSME.tex` line 95)**
   - **Source statement**: The cubic NLS display (`PseduorandomSME.tex` line 95) prints the filament wave function as $\psi(s, t) = \kappa(s, t) e^{\int^s \tau(s', t)\,ds'}$, omitting the imaginary unit $i$ in the exponent.
   - **Mathematical consequence & repair**: Without $i$, the real exponential fails to satisfy the focusing cubic NLS equation even for a non-planar constant-curvature, constant-torsion circular helix. With the standard Hasimoto phase $\psi(s, t) = \kappa(s, t) \exp\!\left(i \int^s \tau(s', t)\,ds'\right)$ (`hasimotoWave`), the Euclidean Frenet–Serret equations yield a cubic NLS solution.
   - **Lean verification**: [`erratum_hasimoto_missing_I_counterexample`](Papers/arxiv_2311_01611/FrenetHasimoto.lean#L486-L565) proves on a unit-speed circular helix Euclidean VFE solution ($\kappa = 3 / 5$, $\tau = 4 / 5$) that for every nonzero constant $\kappa, \tau$, every real primitive $\theta$ satisfying $\partial_s \theta = \tau$, and every real gauge $A(t)$, $\kappa \exp(\theta(s, t))$ does not satisfy `IsCubicNLS 1 A`, whereas `hasimotoWave` solves it via `hasimoto_euclidean_frenet` and `circularHelix_frenet_hasimoto`.

2. **Odd-$q$ modular inverse $\phi(p)$ stated as $p^{-1}$ instead of $(4p)^{-1}$ in prose (Section 2.1.1, `PseduorandomSME.tex` line 127)**
   - **Source statement**: Following the odd-$q$ Gauss-sum product display, the prose (`PseduorandomSME.tex` line 127) defines $\phi(p)$ as "the inverse of $p$ in the finite ring $\mathbb{Z}_q$", whereas the subsequent odd-$q$ formulas in Sections 2.1.1, 2.2.1, 2.3.1, Theorem 1, and Section 3 specify $\phi(p) \equiv (4 p)^{-1} \pmod{q}$.
   - **Mathematical consequence & repair**: Because $G(-p, m, q)$ carries the exponent $2\pi i (4p)^{-1} m^2 / q$ for odd $q$, the phase increment uses $\phi_q(p) \equiv (4 p)^{-1} \pmod{q}$ (`modularPhi_of_odd`).
   - **Lean verification**: [`erratum_odd_gauss_inverse_four_counterexample`](Papers/arxiv_2311_01611/GaussPhase.lean#L654-L686) witnesses at $q = 5, p = 1, m = 0$ that `modularPhi 5 1 = 4`, $(1 : \mathbb{Z}_5)^{-1} = 1$, and $\Im[G(-1, 1, 5)\,\overline{G(-1, 0, 5)} / 5] = \sin(8\pi / 5) \ne \sin(2\pi / 5)$.

3. **Missing factor of $2$ in the denominator of even-$q$ Gauss-sum products (Sections 2.1.2 and 2.1.3, `PseduorandomSME.tex` lines 139 and 155)**
   - **Source statement**: The even-$q$ displays in Section 2.1.2 (`PseduorandomSME.tex` line 139, $q \equiv 2 \pmod{4}$) and Section 2.1.3 (`PseduorandomSME.tex` line 155, $q \equiv 0 \pmod{4}$) write $\Im[G(-p, k_{m+1}, q)\,\overline{G(-p, k_m, q)} / q]$.
   - **Mathematical consequence & repair**: For even $q$, $|G(-p, k, q)| = \sqrt{2 q}$ on every active corner (Section 2), so dividing by $q$ produces modulus $2$ rather than $1$. Dividing by $2 q$ recovers $\exp(i\,\vartheta_{q,m}(p))$ cleanly (`genQuadGaussSum_mul_conj_div_of_mod_four_eq_two` and `genQuadGaussSum_mul_conj_div_of_mod_four_eq_zero`).
   - **Lean verification**: [`genQuadGaussSum_mul_conj_div_four_im_eq_two`](Papers/arxiv_2311_01611/GaussPhase.lean#L819-L841) proves at $q = 4, p = 1, m = 0$ that $\Im[G(-1, 2, 4)\,\overline{G(-1, 0, 4)} / 4] = 2$ whereas $\sin(\vartheta_{4,0}(1)) = 1$.

4. **Case condition $q \equiv 1 \bmod 4$ and omitted factor $(2m + 1)$ in the $q \equiv 0 \bmod 4$ branch of Theorem 1 (Section 2, $\vartheta_{q,m}^\theta(p)$ display, `PseduorandomSME.tex` lines 224 and 228)**
   - **Source statement**: The first branch (`PseduorandomSME.tex` line 224) conditions on $q \equiv 1 \bmod 4$ instead of $q \equiv 1 \bmod 2$ (omitting $q \equiv 3 \bmod 4$), and the third branch (`PseduorandomSME.tex` line 228, $q \equiv 0 \bmod 4$) writes $(2\pi \phi(p) m + 2\theta_0) / q$, omitting the factor $(2m + 1)$ from the derivations in Sections 2.1.3, 2.2.3, and 2.3.3.
   - **Mathematical consequence & repair**: All odd $q$ ($q \equiv 1 \bmod 2$, including $q \equiv 3 \bmod 4$) obey $(2\pi \phi(p)(2m+1) + \theta_0)/q$ with $\phi(p) \equiv (4p)^{-1} \pmod{q}$, and all $q \equiv 0 \bmod 4$ obey $(2\pi \phi(p)(2m+1) + 2\theta_0)/q$ with $\phi(p) \equiv p^{-1} \pmod{q}$.
   - **Lean verification**: [`erratum_odd_mod_four_three_witness`](Papers/arxiv_2311_01611/CircumferenceUniformity.lean#L854-L870) witnesses the odd-$q$ formula at $q = 3 \equiv 3 \pmod{4}$ ($p = 1, m = 0$), and [`erratum_mainresult_mod_four_zero_counterexample`](Papers/arxiv_2311_01611/CircumferenceUniformity.lean#L819-L850) proves on actual evolved Minkowski and Euclidean polygons at $q = 4, p = 1, m = 0, \theta_0 = 0$ that `planarMinkowskiX` equals $\sinh^2(1) \ne 0$, `ehpX` equals $\sin^2(1) \ne 0$, and `planarMinkowskiZ` attains $\varphi(4) = 2$ values over $p \in \{1, 3\}$, whereas `paperLiteralPhaseModFourZero 4 0 0 p` vanishes identically and collapses to a single point.

5. **Helical circumference torsion offset $\theta_0 / q$ vs. $2\theta_0 / q$ for even $q$ (Section 3, `PseduorandomSME.tex` lines 250–255)**
   - **Source statement**: The helical circumference display (`PseduorandomSME.tex` lines 250–255) writes $-i\theta_0 / q$ (HHP/CHP) and $+i\theta_0 / q$ (EHP) across all three EICG regimes.
   - **Mathematical consequence & repair**: When $q$ is even ($q = 2 q'$ or $q = 2^\omega$), adjacent active corners have index spacing $2$, producing torsion increment $2\theta_0 / q$ ($= \theta_0 / q'$ when $q = 2 q'$). Only odd prime $q$ has torsion offset $\theta_0 / q$ (`canon_eicg_odd_prime`, `canon_eicg_two_mul_odd_prime`, `canon_eicg_two_pow`).
   - **Lean verification**: [`erratum_even_torsion_offset_counterexample`](Papers/arxiv_2311_01611/CircumferenceUniformity.lean#L876-L936) proves at $q = 6 = 2 \cdot 3$, $p = 1$, $\theta_0 = \pi / 2$ that both `hhpZCanon 1 θ₀ 1 1 6 1` and `ehpZCanon 3 θ₀ 1 1 6 1` strictly differ from the $\theta_0 / 6$ display values.

6. **Multiplier $a \equiv 1 \bmod q$ vs. $a \equiv 2 \bmod q$ in the $q = 2^\omega$ EICG regime (Section 3, `PseduorandomSME.tex` line 260)**
   - **Source statement**: For $q = 2^\omega$, `PseduorandomSME.tex` line 260 pairs $x_p \equiv \overline{2 p - 1} \bmod q$ with "$a \equiv 1 \bmod q, \, b \equiv -1 \bmod q$".
   - **Mathematical consequence & repair**: In the EICG definition ($x_n \equiv \overline{a n + b} \bmod q$), $2 p - 1$ corresponds to $a \equiv 2 \pmod{q}$ and $b \equiv -1 \pmod{q}$ (`eicg_regime_two_pow`).
   - **Lean verification**: [`eicgSeq_four_one_neg_one_one_ne_modularPhi`](Papers/arxiv_2311_01611/CongruentialGenerators.lean#L770-L777) proves at $q = 4, p = 1$ that `eicgSeq 4 1 (-1) 1 = 0 ≠ 1 = modularPhi 4 1`.

## Source & Attribution

- **Title**: *Pseudorandomness of the Schr\"odinger map equation*
- **Author(s)**: Sandeep Kumar
- **Copyright**: Copyright © 2023 Sandeep Kumar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.01611 (`arXiv:2311.01611v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All formalization modules are verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no additional axioms or `sorry`s.

- **Formalized in full detail (`PseduorandomSME.tex`, `arXiv:2311.01611v1`)**:
  - **Section 1 (Smooth SME, VFE, and Hasimoto map)**: Euclidean $\mathbb{R}^3$ (`Fin 3 → ℝ`, `Matrix.specialOrthogonalGroup (Fin 3) ℝ`, `Metric.sphere`) and Minkowski $\mathbb{R}^{2,1}$ (`minkowskiDot`, `minkowskiCross`, `IsSO12`, `hyperbolicSheet2`, bridged to `TauCeti.hyperboloid`) geometries, smooth Schrödinger map and vortex filament equations (`IsEuclideanSME`, `IsMinkowskiSME`, `IsEuclideanVFE`, `IsMinkowskiVFE`, bridged to `VortexFilament`), conservation of $\mathbb{S}^2$ and $\mathbb{H}^2$ targets, explicit smooth benchmark solutions (straight line, circle, circular helix, hyperbola), Euclidean and Minkowski parallel-frame and Frenet–Serret Hasimoto maps to `IsCubicNLS`, and Galilean boost invariance with rational-time shifts.
  - **Section 2 (Polygonal evolution and closed-form observables)**: rational times $t_{p,q}$ and Galilean corner shifts $s_{p,q}$, generalized quadratic Gauss-sum active corner counts ($q$ for odd $q$, $q / 2$ for even $q$) and phase-ratio identities built on `PaperLib.NumberTheory.GaussSum.ModulusNorm`, rigid corner transition matrices in $\mathrm{SO}(3)$ and $\mathrm{SO}^+(1,2)$, Banica–Vega conserved angles/rapidities $\rho_q$, continuous piecewise-linear evolved curves $\mathbf{X}$ with exact one-sided vertex derivatives (`derivWithin`), and closed-form evaluations of $x_{q,m}, y_{q,m}, z_{q,m}$ for all four polygonal families (planar Minkowski $l$-polygon, hyperbolic helical polygon, circular helical polygon, and Euclidean helical polygon) across all three parity regimes of $q$ (`main_theorem_polygonal_observables` and `main_theorem_polygonal_observables_conserved`).
  - **Section 3 (Circumference pseudorandomness, EICGs, and discrepancy)**: sharp Euler totient orbit cardinality $\varphi(q)$ and corner-index optimality (`IsMaximalCornerIndex`), linear/inversive/explicit inversive congruential generators (`lcgSeq`, `icgSeq`, `eicgSeq`, `eicgNormalized`), full-period equidistribution and 1D $L^\infty$ star discrepancy $\le 1 / q$ (`linfStarDiscrepancy_eicgPointSet_div_le_inv` via `PaperLib.NumberTheory.Discrepancy.Basic`), three-regime EICG circumference realizations ($q$ odd prime, $q = 2 q'$, $q = 2^\omega$), and CRT compound EICG observables (`card_image_compoundEicgMinkowskiZ`, `card_image_compoundEicgEuclidZ`).
  - **Formalization notes & Non-Vacuity**: every mathematical discrepancy identified in `arXiv:2311.01611v1` is documented in `## Formalization Notes` with compiling counterexamples on genuine polygonal/smooth curves, and `joint_nonvacuity_polygonal_pseudorandomness` jointly witnesses non-identity frames, nonzero torsion, positive conserved radii, global curve continuity, exact $\varphi(q)$ counts across all residue classes of $q \bmod 4$, and the normalized 1D star discrepancy bound.
- **Outside mathematical theorem scope (narrative/literature context in the paper)**: the paper's background invocation of distributional Dirac-comb PDE uniqueness from prior literature, qualitative pointers to $k \ge 2$ serial-test discrepancy bounds, numerical simulations, jet axis-switching, and multifractality of $\mathbf{X}(0, t)$ are cited in the preprint as background context rather than theorem statements; here the rational-time algebraic curves and tangent frames are constructed directly and 1D star discrepancy is proved directly in Lean.

## Module Map

All declarations live strictly in `namespace Papers.arxiv_2311_01611`:

1. [`SchrodingerMap.lean`](Papers/arxiv_2311_01611/SchrodingerMap.lean) — Euclidean and Minkowski ambient geometry, $\mathrm{SO}(3)$ and $\mathrm{SO}^+(1,2)$, smooth SME/VFE, canonical carrier bridges (`VortexFilament`, `TauCeti.hyperboloid`), target conservation, and explicit smooth solutions.
2. [`HasimotoTransform.lean`](Papers/arxiv_2311_01611/HasimotoTransform.lean) — Focusing/defocusing cubic NLS (`IsCubicNLS`), helical waves, Euclidean and Minkowski parallel-frame Hasimoto transformations, and rotating hyperbola solution.
3. [`FrenetHasimoto.lean`](Papers/arxiv_2311_01611/FrenetHasimoto.lean) — Curvature–torsion polar Hasimoto theorem (`hasimoto_euclidean_frenet`), circular helix realization, missing-$i$ formalization note witness, and Galilean boost invariance.
4. [`GaussPhase.lean`](Papers/arxiv_2311_01611/GaussPhase.lean) — Three-regime modular inverse maps (`modularPhi`, `modularPhi1`), Gauss-sum active corner enumeration (`activeCornerIndex`), exact per-period corner counts, and Gauss-sum phase-ratio identities across all parity regimes.
5. [`CongruentialGenerators.lean`](Papers/arxiv_2311_01611/CongruentialGenerators.lean) — Euler totient phase-count optimality, LCG/ICG/EICG sequences, prime 1D equidistribution discrepancy bound, three-regime EICG realizations, and CRT compound generators.
6. [`PolygonalFrames.lean`](Papers/arxiv_2311_01611/PolygonalFrames.lean) — Rigid corner transition matrices and Lie-algebra ODEs in $\mathrm{SO}(3)$ and $\mathrm{SO}^+(1,2)$, doubly-infinite frame chains, Banica–Vega conserved angles/rapidities, and continuous piecewise-linear curves.
7. [`PolygonalObservables.lean`](Papers/arxiv_2311_01611/PolygonalObservables.lean) — Rational-time evolved polygonal curves, one-sided `derivWithin` vertex derivatives, and closed-form triple/scalar product theorems across all four polygon families (`main_theorem_polygonal_observables`).
8. [`CircumferenceUniformity.lean`](Papers/arxiv_2311_01611/CircumferenceUniformity.lean) — Circumference geometry, totient orbit cardinality, canonical three-regime EICG circumference theorems, compound CRT observables, `linfStarDiscrepancy` bound, formalization notes counterexamples, and `joint_nonvacuity_polygonal_pseudorandomness`.
9. [`Papers/arxiv_2311_01611/`](Papers/arxiv_2311_01611/) — Top-level module re-exporting all eight modules.
