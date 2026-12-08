# Linear Fractional Self-Maps of the Unit Ball in $\mathbb{C}^N$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Michael R. Pilla, *Linear Fractional Self-Maps of the Unit Ball in
$\mathbb{C}^N$* (`arXiv:2310.00787v1`, DOI `10.4153/S0008439523000887`, *Canadian Mathematical
Bulletin* 67(2), 2024, 458–468).

> **Important Scope Notice (Refuted Section 6 Claims)**: All sound results in Sections 2–5,
> Lemma , and the Section 6 example's self-map property are formalized unconditionally
> under standard Lean axioms. However, three key compiled claims in Section 6 of `arXiv:2310.00787v1`
> (`main.tex`, lines 360–376, 439–443, and 482) do not hold as stated
> under the paper's standing assumptions. Rather than assuming false statements or proving
> conditional wrappers, this formalization proves explicit universal refutations under standard Lean
> axioms (plus a standing-hypothesis non-vacuity theorem) and provides sharp repaired
> characterizations proved unconditionally; see `## Formalization Notes`.

## Formalization Notes

This document records mathematical inaccuracies found in the compiled LaTeX source
`main.tex` of Michael R. Pilla, *Linear Fractional Self-Maps of the
Unit Ball in $\mathbb{C}^N$* (`arXiv:2310.00787v1`), together with compiling counterexamples (under
all standing and local assumptions of `arXiv:2310.00787v1`, jointly witnessed as non-vacuous in
dimension $n = 2$ by `Papers.arxiv_2310_00787.standing_hypotheses_nonvacuous`), universal
refutation theorems under standard Lean axioms in `Papers/arxiv_2310_00787/ExampleAndErrata.lean`,
and the sharp amended statements proved unconditionally in the formalization. All declarations below
lie in `namespace Papers.arxiv_2310_00787`.

1. **Section 2 — Pole-avoidance condition on the open unit ball vs. closed unit ball
   (`main.tex:70-74`, `main.tex:96`).**
   - *Compiled claim*: In order to avoid poles in the open unit disc $\mathbb{D}$ (respectively, the
     open unit ball $\mathbb{B}^N$), the strict inequality $|d|^2 - |c|^2 > 0$ (respectively,
     $|D|^2 > |C|^2$) must hold.
   - *Counterexample*: $\phi(z) = \frac{1}{z + 1}$ ($A = 0, B = 1, C = 1, D = 1$) is invertible and
     has no pole in the open unit disc $\mathbb{B}^1$ (its sole pole is $z = -1 \in
     \partial\mathbb{B}^1$), yet $\|C\| = \|D\| = 1$. Formalized in
     `errata_poleFree_openBall_eq_norm` (`ExampleAndErrata.lean`).
   - *Adjusted formulation*: Avoiding poles on the open ball $\mathbb{B}^n$ is equivalent to $\|C\| \le
     \|D\|$ (with $D \ne 0$ when $C = 0$) (`LinearFractionalMap.poleFree_ball_iff`,
     `unitDiscLfmPoleFree_iff` in `Basic.lean`). The strict inequality $\|C\| < \|D\|$ characterizes
     pole-freeness on the closed unit ball $\overline{\mathbb{B}^n}$
     (`LinearFractionalMap.poleFree_closedBall_iff`) and holds automatically whenever an invertible
     LFM maps $\mathbb{B}^n$ into $\mathbb{B}^n$
     (`LinearFractionalMap.norm_C_lt_norm_D_of_mapsTo_ball` in `Ellipsoid.lean`).

2. **Section 3 — Reflections on the topological boundary vs. distinguished boundary of $\mathbb{D}^N$
   (`main.tex:208`).**
   - *Compiled claim*: Reflections map the boundary of the polydisc $\mathbb{D}^N$ into itself.
   - *Counterexample*: For $N \ge 2$, the topological boundary $\partial\mathbb{D}^N$ contains points
     with a zero coordinate, such as $(1, 0, \dots, 0)$, at which the coordinate-inversion
     reflection $(z_1 / z_N, \dots, z_{N-1} / z_N, 1 / z_N)$ has a pole and is undefined. Formalized
     in `single_mem_frontier_polydisc_and_notMem_domain_swapLast` (`Decomposition.lean`).
   - *Adjusted formulation*: Every reflection maps the distinguished boundary (Shilov boundary)
     $\mathbb{T}^N = \{z \in \mathbb{C}^N : \forall j,\, |z_j| = 1\}$ bijectively onto itself
     (`IsReflection.bijOn_polydiscDistinguishedBoundary` in `Decomposition.lean`).

3. **Section 4 — Sign discrepancy in expanding $\Im(z_i \overline{z_N})$ (`main.tex:254`).**
   - *Compiled claim*: In the expansion of the coordinate-inversion quadratic equation,
     $\Im(z_i \overline{z_N})$ is written as $\Re(z_i)\Im(z_N) - \Im(z_i)\Re(z_N)$.
   - *Counterexample*: For $z_1 = 1$ and $z_2 = i$, $\Im(z_1 \overline{z_2}) = \Im(-i) = -1$,
     whereas $\Re(z_1)\Im(z_2) - \Im(z_1)\Re(z_2) = +1$. Formalized in
     `errata_coordInversion_im_sign` (`ExampleAndErrata.lean`).
   - *Adjusted formulation*: $\Im(z_i \overline{z_N}) = \Im(z_i)\Re(z_N) - \Re(z_i)\Im(z_N)$, proved in
     `coordInversion_quad_mul_normSq_re_im` (`Ellipsoid.lean`).

4. **Section 6, Lemma  proof — Outer-product sign for $0 < s < 1$
   (`main.tex:345`).**
   - *Compiled claim*: The statement of Lemma  is true, but its proof writes
     $\Omega_N = -s I + (s - 1)\beta = -s I + u u^*$ with $u = \frac{\sqrt{s - 1}}{|\alpha|}
     \alpha$.
   - *Counterexample*: Because $0 < s = \sqrt{1 - |\alpha|^2} < 1$, any complex square root $r$ of
     $s - 1 < 0$ is purely imaginary, so $r \overline{r} = |r|^2 = 1 - s > 0$, giving
     $u u^* = (1 - s)\beta = -(s - 1)\beta$. For $\alpha = (1/2, 0) \in \mathbb{B}^2 \setminus
     \{0\}$, $(-s I + u u^*)_{0, 0} = 1 - 2s \ne -1 = (\Omega_2(\alpha))_{0, 0}$. Formalized in
     `errata_omegaMatrix_outer_product_sign` (`ExampleAndErrata.lean`).
   - *Adjusted formulation*: Apply the Sherman–Morrison formula with explicit scalar factor
     $(s - 1) / \|\alpha\|^2$ to $-s I + \frac{s - 1}{\|\alpha\|^2} \alpha \alpha^*$, proving the
     exact stated formula of Lemma  in `omegaMatrix_inv` (`SelfMaps.lean`).

5. **Section 6, Theorem 6.2 (Main Theorem) — Complex conjugation of $D$ when $D \notin \mathbb{R}$
   (`main.tex:360`, lines 360–376, `\begin{Theorem}`).**
   - *Compiled claim*: Passing from the normalized case $D = 1$ to general $D \in \mathbb{C}
     \setminus \{0\}$, the printed theorem writes $B D - A C$ and
     $B C^* - A \overline{D}\bigl(s + (1 - s)\frac{C C^*}{|C|^2}\bigr)$ instead of
     $B \overline{D} - A C$ and $B C^* - A D\bigl(s + (1 - s)\frac{C C^*}{|C|^2}\bigr)$.
   - *Counterexample*: Even in dimension $N = 1$, the invertible LFM $\phi(z) = \frac{z + 1}{z +
     2i}$ ($A = 1, B = 1, C = 1, D = 2i$) has $C \ne 0$ and $\|C\| = 1 < 2 = \|D\|$. The printed
     criterion evaluates to $|2i - 1|^2 + |1 + 2i|^2 - 2\Re\langle 2i - 1, 1 + 2i\rangle = 4 \le 9 =
     (|D|^2 - |C|^2)^2$, yet $\phi$ is not a self-map of $\mathbb{B}^1$ since
     $\|\phi(-4i / 5)\|^2 = 41 / 36 > 1$. Formalized in
     `Papers.arxiv_2310_00787.errata_mainTheorem_complexD_counterexample` (`ExampleAndErrata.lean`);
     universal disproof of the literal printed theorem in $n > 1$ is
     `Papers.arxiv_2310_00787.section6_mainTheorem_printed_false`.
   - *Adjusted formulation*: Un-normalizing $\alpha = -\overline{D}^{-1} C$ gives center numerator
     $B \overline{D} - A C$ (`ellipsoidCenterNum`) and linear-part numerator
     $K_\phi = B C^* - A D T_\phi$ (`ellipsoidLinearNum`), proved in
     `LinearFractionalMap.apply_eq_ellipsoid_factorization` and
     `LinearFractionalMap.image_ball_eq_ellipsoid` (`SelfMaps.lean`).

6. **Section 6, Theorem 6.2 (Main Theorem) — Row-wise law-of-cosines criterion fails in both
   sufficiency and necessity for $N \ge 2$ (`main.tex:360`, lines 360–376, `\begin{Theorem}`, and
   `main.tex:421`, lines 421–435).**
   - *Compiled claim*: Under $C \ne 0$ and $|D|^2 > |C|^2$, $\phi$ is a self-map of $\mathbb{B}^N$
     if and only if for each row $i \in \{1, \dots, N\}$,
     $$|B D - A C|^2 + |(K_\phi)_i|^2 - 2\langle B D - A C, (K_\phi)_i\rangle \le
     (|D|^2 - |C|^2)^2.$$
     In addition to omitting $\Re$ on the complex inner product and reversing the sign on the
     cross-term, checking the $N$ rows of $K_\phi$ against the output vector $B\overline{D} - A C$
     is neither sufficient nor necessary for $\phi(\mathbb{B}^N) \subseteq \mathbb{B}^N$.
   - *Sufficiency counterexample*: For the real invertible LFM with $A = \mathrm{diag}(1, 11/5)$,
     $B = (1, 0)$, $C = (-1, 0)$, $D = 3$, both rows satisfy both the literal (`-2 Re`) and
     sign-corrected (`+2 Re`) inequalities ($64 \le 64$ and $1368/25 < 64$), yet
     $(5/7, 69/100) \in \mathbb{B}^2$ maps to a point of squared norm $64227969 / 64000000 > 1$.
     Formalized in `Papers.arxiv_2310_00787.errata_mainTheorem_sufficiency_counterexample`, yielding
     the universal disproofs `Papers.arxiv_2310_00787.section6_mainTheorem_printed_false` (literal
     printed criterion) and `Papers.arxiv_2310_00787.section6_mainTheorem_rowwise_false` (row-wise
     criterion even after conjugation and sign repairs, `ExampleAndErrata.lean`).
   - *Necessity counterexample*: For the real invertible LFM $\phi = (M + L\cdot) \circ \phi_\alpha$
     with $\alpha = (1/2, 0)$, $M = (3/4, 0)$, $L = \begin{pmatrix} 0 & 1/4 \\ -1/2 & 0
     \end{pmatrix}$ (hence $C = (-1/2, 0) \ne 0$ and $D = 1$), $\phi$ maps $\mathbb{B}^2$ into
     $\mathbb{B}^2$, yet its second row evaluates to $225/256 > 144/256 = (|D|^2 - |C|^2)^2$.
     Formalized in `Papers.arxiv_2310_00787.errata_mainTheorem_necessity_counterexample` (and third
     conjunct of `Papers.arxiv_2310_00787.section6_mainTheorem_rowwise_false`,
     `ExampleAndErrata.lean`).
   - *Adjusted formulations*:
     - Exact sphere and closed-ball law-of-cosines characterizations in terms of
       `φ.ellipsoidCenterNum` and `φ.ellipsoidLinearNum` proved unconditionally:
       `Papers.arxiv_2310_00787.LinearFractionalMap.selfMap_ball_iff_forall_closedBall`,
       `Papers.arxiv_2310_00787.LinearFractionalMap.selfMap_ball_iff_forall_sphere`, and
       `Papers.arxiv_2310_00787.LinearFractionalMap.selfMap_ball_iff_forall_sphere_abs`
       (`SelfMaps.lean`).
     - Closed-form $(n + 1) \times (n + 1)$ Hermitian positive-semidefiniteness criterion via the
       spectral complex S-lemma:
       `Papers.arxiv_2310_00787.LinearFractionalMap.selfMap_ball_iff_exists_posSemidef_block`
       (`KreinFixedPoints.lean`).
     - Cowen–MacCluer Krein contraction equivalence:
       `Papers.arxiv_2310_00787.LinearFractionalMap.selfMap_ball_iff_krein_contraction`
       (`KreinFixedPoints.lean`).

7. **Section 6, Corollary (Linear Case) — Row-wise criterion for $\phi(z) = A z + B$
   (`main.tex:439`, lines 439–443, unlabeled prose corollary).**
   - *Compiled claim*: For $\phi(z) = A z + B$ ($C = 0, D = 1$), $\phi$ is a self-map of
     $\mathbb{B}^N$ if and only if $|B|^2 + |A_i|^2 - 2\langle B, A_i\rangle \le 1$ for all $i$.
   - *Counterexamples*:
     - Sufficiency fails in $N = 1$ for $\phi(z) = z + 1$ ($0 \le 1$, yet $\phi(1/2) = 3/2 \notin
       \mathbb{B}^1$; `Papers.arxiv_2310_00787.errata_linearCase_sufficiency_fin_one`) and in
       $N = 2$ with $B = 0$ for the invertible symmetric matrix
       $A = \begin{pmatrix} 2/3 & 1/2 \\ 1/2 & 2/3 \end{pmatrix}$ (row norms squared $25/36 < 1$,
       yet $\|A(2/3, 2/3)\|^2 = 98/81 > 1$;
       `Papers.arxiv_2310_00787.errata_linearCase_sufficiency_fin_two`).
     - Necessity fails in $N = 2$ for $\phi(z_1, z_2) = (z_2/4 + 3/4, -z_1/2)$ (self-map of
       $\mathbb{B}^2$, yet row 2 gives $25/16 > 1$;
       `Papers.arxiv_2310_00787.errata_linearCase_necessity_fin_two`).
     - Universal disproofs for $n > 1$ (literal `-2 Re`, `+2 Re` sufficiency, and `-2 Re`
       necessity) are proved in `Papers.arxiv_2310_00787.section6_linearCase_printed_false`.
   - *Adjusted formulation*: `Papers.arxiv_2310_00787.LinearFractionalMap.selfMap_ball_linear_iff`
     proved unconditionally (`SelfMaps.lean`).

8. **Section 6, Example — Matrix sign, arithmetic slips, and deduction from row-wise criterion
   (`main.tex:469`, lines 469–479).**
   - *Compiled claim*: For $\phi(z_1, z_2) = \bigl(\frac{z_1 + 1}{-z_1 + 3}, \frac{2 z_2}{-z_1 + 3}
     \bigr)$, the displayed matrix $B C^* - A \overline{D} T$ has $(2, 2)$ entry $+4\sqrt{2}$,
     the second row expression evaluates to $46$, and line 479 concludes that $\phi$ is a self-map
     of $\mathbb{B}^2$ from those two row inequalities (`main.tex:469-477`).
   - *Discrepancy*: The exact $(2, 2)$ entry of $B C^* - A D T_\phi$ is $-4\sqrt{2}$
     (`examplePhi_ellipsoidLinearNum`), $|(4, 0)|^2 + |(0, \pm 4\sqrt{2})|^2 = 16 + 32 = 48 \ne 46$
     (`examplePhi_row1_expr`), and the deduction from the row-wise test at `main.tex:479` is
     invalid (see item 6). The paper's conclusion that $\phi$ is a self-map of $\mathbb{B}^2$ is
     nevertheless true and is proved unconditionally in
     `Papers.arxiv_2310_00787.examplePhi_mapsTo_ball` (`Ellipsoid.lean`) and
     `Papers.arxiv_2310_00787.examplePhi_krein_contraction` (`ExampleAndErrata.lean`, with
     $t = 1/2$), with the conditional derivation from the row-wise criterion omitted.

9. **Section 6, Claim (Concluding Fixed-Point Remark) — Equality does not preclude an interior fixed
   point (`main.tex:482`, line 482, unlabeled prose remark).**
   - *Compiled claim*: Equality in the self-map criterion is achieved *precisely* when the self-map
     has no interior fixed points (and thus determines interior fixed-point existence).
   - *Counterexample*: The invertible ball self-map
     $\psi(z_1, z_2) = \bigl(\frac{-z_1 - 1}{-z_1 + 3}, \frac{2 z_2}{-z_1 + 3}\bigr)$ has
     $C = (-1, 0) \ne 0$, $\|C\| < \|D\|$, and achieves equality in both the printed row-0
     expression ($64 = 64$) and the repaired boundary-contact criterion ($\psi(1, 0) = (-1, 0) \in
     \partial\mathbb{B}^2$), yet has the interior fixed point $(2 - \sqrt{5}, 0) \in \mathbb{B}^2$.
     Formalized in `Papers.arxiv_2310_00787.errata_fixedPoint_remark_counterexample` and universally
     disproved in `Papers.arxiv_2310_00787.section6_fixedPoint_remark_false`
     (`ExampleAndErrata.lean`), refuting both the row-wise equality equivalence and the sphere
     boundary-contact equality equivalence.
   - *Adjusted formulation*: Having no interior fixed point in $\mathbb{B}^n$ implies both a boundary fixed
     point on $\partial\mathbb{B}^n$ and attainment of equality
     (`Papers.arxiv_2310_00787.LinearFractionalMap.exists_boundary_fixedPoint_of_no_interior_fixedPoint`
     in `KreinFixedPoints.lean`), while strict interior containment
     $\sup_{z \in \overline{\mathbb{B}^n}} \|\phi(z)\| \le r < 1$ implies an interior fixed point
     (`Papers.arxiv_2310_00787.LinearFractionalMap.exists_interior_fixedPoint_of_strict_bound` in
     `KreinFixedPoints.lean`).

Downstream claims strictly depending on the Section 6 Main Theorem and Section 6 Concluding
Fixed-Point Remark above are not formalized via conditional wrappers: (i) the Section 6
`\begin{Example}` deduction at `main.tex:479` concluding that `examplePhi` is a self-map of
$\mathbb{B}^2$ from the row-wise inequalities at `main.tex:469-477` (the self-map property itself is
proved unconditionally in `Papers.arxiv_2310_00787.examplePhi_mapsTo_ball` and
`Papers.arxiv_2310_00787.examplePhi_krein_contraction`), and (ii) the claimed biconditional
interior-fixed-point criterion at `main.tex:482` (replaced by the sound one-way theorems in item 9).

## Source & Attribution

- **Title**: *Linear Fractional Self-Maps of the Unit Ball in $\mathbb{C}^N$*
- **Author(s)**: Michael R. Pilla
- **Copyright**: Copyright © 2023 Michael R. Pilla (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.00787 (`arXiv:2310.00787v1`); DOI:
  https://doi.org/10.4153/S0008439523000887; Canadian Mathematical Bulletin. 2024; 67(2) 458-468
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion
  [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted
  from the source preprint. No endorsement by or affiliation with the original authors or copyright
  holders is implied.

## Scope

All declarations live strictly inside `namespace Papers.arxiv_2310_00787` and are proved
completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no
external axiomatized theorems and no `sorry`s.

Every sound compiled mathematical definition, lemma, proposition, theorem, and example in Sections
2–6 of `main.tex` (`arXiv:2310.00787v1`) is formalized on canonical
Euclidean and matrix carriers (`EuclideanSpace ℂ (Fin n)`, `Matrix (Fin n) (Fin n) ℂ`,
`Metric.ball`, `Metric.closedBall`, `Metric.sphere`). Where a compiled claim in the preprint is
not holding as written, the formalization proves a compiling disproof under all standing assumptions,
verifies standing-hypothesis non-vacuity (`Papers.arxiv_2310_00787.standing_hypotheses_nonvacuous`),
and establishes sharp amended theorems unconditionally (with zero conditional wrappers assuming
refuted claims). See `## Formalization Notes` for the complete item-by-item log.

Two non-theorem items in `main.tex` contain no mathematical claims in scope:

* The uncompiled `\iffalse ... \fi` draft block in `main.tex` (lines 123–196).
* The brief remark at the end of Section 5 citing Ahn, Byun, and Park (2012) on automorphisms of
  Hartogs-type domains over classical Hermitian symmetric spaces, which the paper explicitly notes
  lies outside its scope.

## Module Map

All seven modules are re-exported by the root module `Papers/arxiv_2310_00787/`:

| Module | Paper Section(s) | Main Contents |
| --- | --- | --- |
| `Papers/arxiv_2310_00787/Basic.lean` | Sections 2, 6 | `LinearFractionalMap`, associated $(n+1)\times(n+1)$ matrix (`matrix`, `matrixFin`), composition/inversion homomorphisms, injectivity iff invertibility (`injOn_domain_iff_isUnit_matrix`), open- and closed-ball pole-freeness (`poleFree_ball_iff`, `poleFree_closedBall_iff`), Martín's unit-disc self-map theorem (`martin_selfMap_unitDisc_iff`, `LinearFractionalMap.selfMap_ball_fin_one_iff`), and `examplePhi`. |
| `Papers/arxiv_2310_00787/Decomposition.lean` | Section 3 | Coordinate reflections (`reflection`, `IsReflection`), distinguished boundary of the polydisc (`IsReflection.bijOn_polydiscDistinguishedBoundary`), topological frontier poles (`single_mem_frontier_polydisc_and_notMem_domain_swapLast`), uniqueness of LFM unit-ball inversion to $n = 1$ (`swapLast_mapsTo_sphere_iff`, `exists_pole_on_sphere_of_norm_D_lt_norm_C`), affine multi-linear maps (`IsMultiLinear`), and Bruhat factorization into multi-linear maps and reflections (`exists_factorization_multiLinear_or_reflection`, `exists_open_dense_eqOn_foldr`). |
| `Papers/arxiv_2310_00787/Ellipsoid.lean` | Sections 2, 4, 6 | Generalized ellipsoids (`IsGeneralizedEllipsoid`, `isGeneralizedEllipsoid_iff_exists_posDef`), automatic closed-ball pole-freeness for invertible ball self-maps (`norm_C_lt_norm_D_of_mapsTo_ball`), coordinate-inversion and multi-linear quadratic identities (`coordInversion_quad_mul_normSq_re_im`, `multiLinear_normSq_eq`), preservation of generalized ellipsoids (`image_isGeneralizedEllipsoid`, `image_ball_isGeneralizedEllipsoid`), and exact ellipsoid image of `examplePhi` (`examplePhi_image_ball_eq`, `examplePhi_mapsTo_ball`). |
| `Papers/arxiv_2310_00787/Automorphisms.lean` | Sections 3, 5 | Unit-ball Möbius involutions (`unitBallMobiusLFM`), biholomorphic automorphism classifications for $\mathbb{D}$ (`unitDisc_automorphism_iff`), $\mathbb{B}^n$ (`unitBall_automorphism_iff`, `unitBall_automorphism_iff_lfm`), and $\mathbb{D}^n$ (`polydisc_automorphism_iff`), and biholomorphic inequivalence of $\mathbb{B}^n$ and $\mathbb{D}^n$ for $n > 1$ (`euclideanBall_biholomorphicEquiv_polydisc_iff`). |
| `Papers/arxiv_2310_00787/SelfMaps.lean` | Section 6 | Sherman–Morrison perturbation-matrix inversion lemma (`omegaMatrix`, `isUnit_omegaMatrix`, `omegaMatrix_inv`), exact Möbius–affine ellipsoid factorization (`apply_eq_ellipsoid_factorization`, `image_ball_eq_ellipsoid`), and repaired sharp multi-dimensional self-map criteria (`selfMap_ball_iff_forall_closedBall`, `selfMap_ball_iff_forall_sphere`, `selfMap_ball_iff_forall_sphere_abs`, `selfMap_ball_linear_iff`). |
| `Papers/arxiv_2310_00787/KreinFixedPoints.lean` | Section 6 | Spectral complex S-lemma, closed-form $(n+1)\times(n+1)$ Hermitian positive-semidefiniteness criterion (`selfMap_ball_iff_exists_posSemidef_block`), Cowen–MacCluer Krein contraction equivalence (`kreinMatrix`, `kreinForm`, `selfMap_ball_iff_krein_contraction`), and Brouwer fixed-point consequences (`exists_fixedPoint_closedBall_of_mapsTo_ball`, `exists_boundary_fixedPoint_of_no_interior_fixedPoint`, `exists_interior_fixedPoint_of_strict_bound`). |
| `Papers/arxiv_2310_00787/ExampleAndErrata.lean` | Section 6, Formalization notes | Exact computations for the Section 6 example (`examplePhi_ellipsoidCenterNum`, `examplePhi_ellipsoidLinearNum`, `examplePhi_row0_expr`, `examplePhi_row1_expr`, `examplePhi_krein_contraction`, `examplePhi_no_interior_fixedPoint`, `examplePhi_boundary_fixedPoint`), standing-hypothesis non-vacuity (`standing_hypotheses_nonvacuous`), universal refutations (`section6_*_false`), and compiling counterexamples for all items in `## Formalization Notes`. |
