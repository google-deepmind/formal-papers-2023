# A note on regular polyhedra over finite fields

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Caleb Ji, *"A note on regular polyhedra over finite fields"*
(`arXiv:2304.03345v1`).

## Formalization Notes

The notes below record statement discrepancies identified in Caleb Ji, *"A note on regular polyhedra
over finite fields"* (`arXiv:2304.03345v1`, 2023-04-06,
`main.tex`), together with the corresponding counterexample witnesses
and amended statements formalized in Lean 4 inside `namespace Papers.arxiv_2304_03345`.

---

### 1. Proposition 3.2 at the Boundary Modulus $n = 2$

- **Compiled source location (`arXiv:2304.03345v1`)**: Section 3.2, Proposition 3.2
  (`main.tex`, lines 454–456) and its proof (`main.tex`, lines 496–509).
- **Source statement**: For $n \ge 2$, reducing $G_{4, 4}$ modulo $n$ gives the map defined by an
  $(n/2) \times (n/2)$ square grid if $n$ is even and an $n \times n$ square grid if $n$ is odd,
  which in both cases correspond to the elliptic curve $y^2 = x^3 + x$ of genus $1$. The proof
  computes the three nontrivial square rotations in $G_{4, 4} \le \mathrm{GL}_3(\mathbb{Z})$,
  including the half-turn
  $$\rho_f^2 = \begin{bmatrix} -1 & 0 & 0 \\ 0 & -1 & 0 \\ 2 & 2 & 1 \end{bmatrix}$$
  (lines 496–500), and concludes (lines 508–509) that for even $n$ the only elements congruent to
  $I_3$ modulo $n$ are horizontal and vertical translations by multiples of $n / 2$ squares.
- **Mathematical discrepancy at $n = 2$**: When $n = 2$, $-1 \equiv 1 \pmod{2}$ and
  $2 \equiv 0 \pmod{2}$, so the half-turn $\rho_f^2$ itself reduces to $I_3$ in
  $\mathrm{GL}_3(\mathbb{Z}/2\mathbb{Z})$. As a result, $\rho_v \bmod 2$ and $\rho_f \bmod 2$
  coincide and have order $2$ (rather than $4$), $\rho_e \bmod 2 = I_3$ has order $1$ (rather than
  $2$), and the reduced matrix group `polyhedronGroup (ZMod 2) 0 (-1)` is cyclic of cardinality $2$
  rather than the $1 \times 1$ square-grid torus group `SquareGridGroup 1` of cardinality
  $4 \cdot (2/2)^2 = 4$. Moreover, because $\rho_e \bmod 2 = I_3$ leaves the fiber over $1$
  unramified, the associated degree-$2$ regular map has Euler characteristic $2$ and genus $0$
  ($\mathbb{P}^1$) rather than genus $1$.
- **Formalized counterexample witnesses** ([Errata.lean](Papers/arxiv_2304_03345/Errata.lean)):
  - `g44Int_rotF_sq_ne_one` and `g44ZModTwo_rotF_sq`: $\rho_f^2 \ne I_3$ in $\mathrm{GL}_3(\mathbb{Z})$,
    whereas $\rho_f^2 = I_3$ in $\mathrm{GL}_3(\mathbb{Z}/2\mathbb{Z})$.
  - `g44ZModTwo_rotV_eq_rotF`, `g44ZModTwo_rotE_eq_one`, `polyhedronGroupG44ZModTwoEquiv`, and
    `polyhedronGroupG44ZModTwo_natCard`: `polyhedronGroup (ZMod 2) 0 (-1) ≃* Multiplicative (ZMod 2)`
    of cardinality $2$.
  - `isEmpty_polyhedronGroupG44ZModTwo_equiv_squareGrid`: non-isomorphism with
    `SquareGridGroup (2 / 2)` (cardinality $4$).
  - `genus_g44ZModTwoRegularMap` and `genus_g44ZModTwoRegularMap_ne_squareGrid`: the induced
    degree-$2$ regular permutation triple has genus $0 \ne 1$.
- **Amended statement** ([GenusOne.lean](Papers/arxiv_2304_03345/GenusOne.lean)): For every integer $n \ge 3$,
  `polyhedronGroupG44ZMod_congruence_ker_iff` and `polyhedronGroupG44ZModEquiv` establish
  `polyhedronGroup (ZMod n) 0 (-1) ≃* SquareGridGroup (gridSideLength n)` (an $(n/2) \times (n/2)$
  square grid of order $n^2$ for even $n \ge 4$, and an $n \times n$ square grid of order $4n^2$
  for odd $n \ge 3$), with generator orders $(4, 2, 4)$ and regular-map genus $1$
  (`polyhedronGroupG44ZMod_genus_squareGridRegularMap`).

---

### 2. Denominator Primes and Quadratic Residue Fields for the Dodecahedron and Icosahedron

- **Compiled source location (`arXiv:2304.03345v1`)**: Section 3.1, paragraph preceding Table 2
  (`main.tex`, line 394), compared with Table 2 (`main.tex`, lines 428–429) and Proposition 3.1
  (`main.tex`, lines 436–438).
- **Source statement**: Line 394 states that reducing the classical regular polyhedra via the
  values of $(\cos\theta, \cos\gamma)$ in Table 2 is well-defined *"except $p = 2, 3, 5$ for the
  dodecahedron, and except $p = 2, 5$ for the icosahedron"*, and Proposition 3.1 considers their
  reductions to the prime field $\mathbb{F}_p$ when defined.
- **Note**:
  1. *Swapped denominator primes $3$ and $5$*: In Table 2, the dodecahedron has
     $(\cos\theta, \cos\gamma) = ((1 - \sqrt{5})/4, -\sqrt{5}/5)$ with denominators $4$ and $5$
     (prime factors $\{2, 5\}$, not $\{2, 3, 5\}$), whereas the icosahedron has
     $(\cos\theta, \cos\gamma) = (1/2, -\sqrt{5}/3)$ with denominators $2$ and $3$ (prime factors
     $\{2, 3\}$, not $\{2, 5\}$). In particular, the universal icosahedron cosine subring
     $\mathbb{Z}[1/2, -\sqrt{5}/3] \subseteq \mathbb{R}$ admits no ring homomorphism to any
     nontrivial ring of characteristic $3$, whereas at $p = 5$ it admits a unique homomorphism to
     $\mathbb{F}_5$ sending $(1/2, -\sqrt{5}/3) \mapsto (3, 0)$ with image group isomorphic to
     $A_5$. Conversely, the dodecahedron cosine subring $\mathbb{Z}[(1 - \sqrt{5})/4, -\sqrt{5}/5]$
     admits no homomorphism in characteristic $5$, whereas in characteristic $3$ it specializes into
     $\mathbb{F}_9 \cong \mathbb{F}_3[\sqrt{5}]$ with image group isomorphic to $A_5$.
  2. *Prime field $\mathbb{F}_p$ vs. quadratic extension $\mathbb{F}_{p^2}$*: Specializing
     $\mathbb{Z}[\cos\theta, \cos\gamma]$ into the prime field $\mathbb{F}_p$ itself requires $5$
     to be a square in $\mathbb{F}_p$ ($p = 5$ or $p \equiv 1, 4 \pmod{5}$); for primes
     $p \equiv 2, 3 \pmod{5}$ away from the denominator primes (such as $p = 7$), no ring
     homomorphism into $\mathbb{F}_p$ exists, and specialization instead lands in the quadratic
     extension $\mathbb{F}_{p^2}$, where the automorphism group remains $A_5$.
- **Formalized witnesses and sharp characterizations** ([Errata.lean](Papers/arxiv_2304_03345/Errata.lean) and
  [GenusZero.lean](Papers/arxiv_2304_03345/GenusZero.lean)):
  - `nonempty_dodecahedronCosineSubring_ringHom_iff` and
    `nonempty_icosahedronCosineSubring_ringHom_iff`: exact ring-homomorphism existence criteria out
    of $\mathbb{Z}[\cos\theta, \cos\gamma] \subseteq \mathbb{R}$ into any commutative ring $R$.
  - `icosahedronCosineSubring_isEmpty_of_three_eq_zero`, `icosahedronCosineHomZModFive`, and
    `icosahedronSubringZModFiveEquiv`: impossibility in characteristic $3$ vs. well-defined
    $\mathbb{F}_5$ reduction with group $A_5$ for the icosahedron.
  - `dodecahedronCosineSubring_isEmpty_of_five_eq_zero`, `dodecahedronCosineHomF9`, and
    `dodecahedronSubringF9Equiv`: impossibility in characteristic $5$ vs. well-defined $\mathbb{F}_9$
    reduction with group $A_5$ for the dodecahedron.
  - `nonempty_dodecahedronCosineSubring_zmod_iff`, `nonempty_icosahedronCosineSubring_zmod_iff`,
    `isEmpty_dodecahedronCosineSubring_zmod_seven`, `isEmpty_icosahedronCosineSubring_zmod_seven`,
    `dodecahedronQuadExtGroupEquiv`, and `icosahedronQuadExtGroupEquiv`: prime-field quadratic
    reciprocity criteria and $\mathbb{F}_{p^2}$ realizations for $p \equiv 2, 3 \pmod{5}$.
  - `dodecahedronGroupEquiv`, `dodecahedronGroupZModEquiv`, `icosahedronGroupEquiv`, and
    `icosahedronGroupZModEquiv`: Proposition 3.1 proved across all fields $K$ of characteristic
    $\notin \{2, 5\}$ (dodecahedron) and $\notin \{2, 3\}$ (icosahedron) equipped with $s \in K$
    satisfying $s^2 = 5$, covering both $\mathbb{F}_p$ (when defined) and $\mathbb{F}_{p^2}$.

---

### Minor Typographical Notes

- **Section 1.3, Table 1 (`main.tex`, line 259)**: The icosahedron row prints `(3, 5)` a second time
  in place of the dual pair `(5, 3)` ($5$ triangular faces per vertex, $3$ edges per face). Both
  `finite_regularPolyhedronQuotient_iff_platonic` ([Cartographic.lean](Papers/arxiv_2304_03345/Cartographic.lean)) and
  `icosahedron_quotRho_orders_ne_dodecahedron` ([Errata.lean](Papers/arxiv_2304_03345/Errata.lean)) record the five pairs
  $\{(3, 3), (3, 4), (4, 3), (3, 5), (5, 3)\}$ and their distinct marked generator orders.
- **Section 3.2, proof of Proposition 3.2 (`main.tex`, lines 491–495)**: The bottom row of the first
  displayed nontrivial square rotation matrix reads `0 & 0 & 1` in place of `0 & 1 & 1` (cf.
  $\rho_f$ displayed on lines 467–471, whose square and cube give the second and third matrices on
  lines 496–505).

## Source & Attribution

- **Title**: *A note on regular polyhedra over finite fields*
- **Author(s)**: Caleb Ji
- **Copyright**: Copyright © 2023 Caleb Ji (retained under the Creative Commons Attribution 4.0
  International license; no separate verbatim copyright line appears in the compiled LaTeX source).
- **Source**: https://arxiv.org/abs/2304.03345 (`arXiv:2304.03345v1`, 2023-04-06); arXiv math.GR
  (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The source work is provided as-is without warranties of any kind
  (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2304_03345/` and
  `Papers/arxiv_2304_03345/*.lean`) and companion `README.md` is an AI-generated
  mathematical formalization adapted from `arXiv:2304.03345v1`, with explicit statement adjustments
  and counterexample witnesses documented in `## Formalization Notes`.
- **Non-Endorsement Notice**: No endorsement by or affiliation with the original author or copyright
  holder is implied.

## Scope

- **Formalized version**: `arXiv:2304.03345v1` (2023-04-06; all compiled content strictly before
  `\end{document}` in `main.tex`, Sections 1–3).
- **Namespace**: All paper-specific definitions, lemmas, theorems, and instances reside inside
  `namespace Papers.arxiv_2304_03345`.
- **Statement adjustments and boundary witnesses**: Two compiled-source statements require explicit
  boundary adjustments, documented with counterexamples on genuine carriers in
  [Errata.lean](Papers/arxiv_2304_03345/Errata.lean) and `## Formalization Notes`:
  1. **Proposition 3.2 at $n = 2$**: Reducing $G_{4, 4} \le \mathrm{GL}_3(\mathbb{Z})$ modulo
     $n = 2$ maps the half-turn $\rho_f^2$ to $I_3$, yielding a cyclic group of cardinality $2$ and
     a genus-$0$ regular map rather than a $1 \times 1$ square-grid torus map of cardinality $4$ and
     genus $1$. Proposition 3.2 holds for all $n \ge 3$ (`polyhedronGroupG44ZModEquiv`).
  2. **Section 3.1 bad-prime list and quadratic extensions**: In Table 2, the dodecahedron cosines
     $((1 - \sqrt{5})/4, -\sqrt{5}/5)$ invert $\{2, 5\}$ while the icosahedron cosines
     $(1/2, -\sqrt{5}/3)$ invert $\{2, 3\}$ (contrary to the prose on line 394 excluding
     $\{2, 3, 5\}$ for the dodecahedron and $\{2, 5\}$ for the icosahedron); in particular, the
     icosahedron has no specialization in characteristic $3$ yet specializes over $\mathbb{F}_5$ to
     $A_5$, and primes $p \equiv 2, 3 \pmod{5}$ require the quadratic extension $\mathbb{F}_{p^2}$
     rather than the prime field $\mathbb{F}_p$ to adjoin $\sqrt{5}$.
- **Scope of analytic uniformizations and informal remarks**:
  - Historical and open-problem remarks in Section 1.1–1.2 and Section 3.3 concerning Belyi's
    theorem over $\overline{\mathbb{Q}}$ and Grothendieck's *Esquisse d'un Programme* are
    background commentary rather than formal theorems of the note.
  - For Section 3.2 (Proposition 3.2, lines 454–456 and 510–511; closing paragraph, line 519),
    [EllipticBelyi.lean](Papers/arxiv_2304_03345/EllipticBelyi.lean) and [GenusOne.lean](Papers/arxiv_2304_03345/GenusOne.lean) formalize the
    Gaussian and Eisenstein `PeriodPair` structures ($\langle 1, i \rangle$ and
    $\langle 1, e^{i\pi/3} \rangle$), rotational equivariance and invariants $g_3 = 0, g_2 \ne 0$
    and $g_2 = 0, g_3 \ne 0$, explicit affine Weierstrass uniformizations into $y^2 = x^3 + x$
    ($j(i) = 1728$) and $y^2 = x^3 + 1$ ($j(e^{i\pi/3}) = 0$), the midpoint-normalized meromorphic
    Weierstrass Belyi functions $f_{i, k}(z) = c / \wp_i^2(k z)$ (zero order $4$ at vertices, pole
    order $4$ at face centers, value $1$ at edge midpoints) and
    $f_\rho(z) = c / \wp_{e^{i\pi/3}}(z)^3$ (zero order $6$ at lattice vertices, value $1$ at
    $1/2$), their descent to the complex tori $\mathbb{C}/\Lambda$, and the faithful
    Belyi-invariant actions of `SquareGridGroup k` and `polyhedronGroup (ZMod n) 0 (-1)`
    ($n \ge 3$) on $\mathbb{C}/\langle 1, i \rangle$.
  - What remains outside the formalized scope is: (a) projective analytic isomorphism
    $\mathbb{C}/\Lambda \xrightarrow{\sim} E(\mathbb{C})$ and direct computation of the
    topological monodromy permutation triple of the compact Riemann-surface branched covers
    $f_{i, k}$ and $f_\rho$ (cited from Frechette `[3]` on line 510) to identify their analytic
    dessin monodromy with `squareGridRegularMap`, and (b) the passing remark on line 519
    concerning modulo-$n$ reductions of $G_{6, 3}$.

## Module Structure & Source Correspondence

| Module | Paper sections & content | Key declarations |
|:--- |:--- |:--- |
| [Cartographic.lean](Papers/arxiv_2304_03345/Cartographic.lean) | §§1.2–1.3, Table 1, §3 intro Riemann–Hurwitz, §§3.1–3.2 genus $0$ and $1$ map classifications, $k \times k$ square-grid maps | `CartographicGroup`, `OrientedCartographicGroup`, `orientedToCartographic`, `index_range_orientedToCartographic`, `belyiFoldPoly`, `RegularPolyhedronQuotient`, `finite_regularPolyhedronQuotient_iff_angle`, `finite_regularPolyhedronQuotient_iff_platonic`, `riemann_hurwitz_regular_map`, `genus_zero_regular_map_classification`, `genus_one_regular_map_classification`, `SquareGridGroup`, `squareGridRegularMap`, `genus_squareGridRegularMap` |
| [UniversalPolyhedron.lean](Papers/arxiv_2304_03345/UniversalPolyhedron.lean) | §2 universal reflections and rotations over commutative rings, universal 2-polyhedron over $\mathbb{Z}[X_0, X_1]$, specialization, finite-ring finiteness, faithful $\mathbb{R}$-realization of $\Delta(p, 2, q)$ ($p, q \ge 3$) | `reflV`, `reflE`, `reflF`, `rotV`, `rotE`, `rotF`, `polyhedronGroup`, `universalPolyhedronGroup`, `specializeHom`, `specializeMulEquiv`, `specializeFromUniversal`, `instFinitePolyhedronGroup`, `realCosTheta`, `realCosGamma`, `realPolyhedronGroupEquivTriangle` |
| [GenusZero.lean](Papers/arxiv_2304_03345/GenusZero.lean) | §2 cartographic representations, §3.1 Table 2 Platonic cosines over $\mathbb{R}$, Proposition 3.1 over fields and $\mathbb{Z}/p\mathbb{Z}$ | `cartographicRep`, `orientedCartographicRep`, `realPolyhedronGroupEquiv`, `tetrahedronGroupEquiv`, `tetrahedronGroupZModEquiv`, `cubeGroupEquiv_of_two_ne_zero`, `cubeGroupEquiv_of_two_eq_zero`, `cubeGroupZModTwoEquiv`, `octahedronGroupEquiv`, `dodecahedronGroupEquiv`, `icosahedronGroupEquiv`, `icosahedronGroupZModFiveEquiv` |
| [GenusOne.lean](Papers/arxiv_2304_03345/GenusOne.lean) | §3.2 integral realization of $G_{4, 4}$, Proposition 3.2 for $n \ge 3$, Remark 3.3, elliptic curves and complex period lattices at $j = 1728$ and $j = 0$ | `shiftRightMat`, `shiftUpMat`, `gridTrans`, `polyhedronGroupG44IntEquiv`, `gridSideLength`, `polyhedronGroupG44ZMod_congruence_ker_iff`, `polyhedronGroupG44ZModEquiv`, `squareGridEllipticCurve`, `gaussianPeriodLattice`, `triangularEllipticCurve`, `triangularPeriodLattice`, `triangularModuliPoint_modular_j`, `exists_checkerboard_tilted_quotient`, `exists_gl3_card_dvd` |
| [EllipticBelyi.lean](Papers/arxiv_2304_03345/EllipticBelyi.lean) | §3.2 Weierstrass `PeriodPair` uniformizations, explicit meromorphic Belyi functions $c / \wp_i^2(k z)$ and $c / \wp_{e^{i\pi/3}}(z)^3$, complex tori $\mathbb{C}/\Lambda$, and faithful Belyi-preserving torus actions for `SquareGridGroup k` and $G_{4,4} \bmod n$ ($n \ge 3$) | `gaussianPeriodPair`, `triangularPeriodPair`, `gaussianPeriodPair_g₃`, `triangularPeriodPair_g₂`, `weierstrassP_gaussian_half_sq`, `weierstrassP_triangular_half_cube`, `squareGridEllipticCurve_weierstrass_uniformization`, `triangularEllipticCurve_weierstrass_uniformization`, `squareGridBelyi`, `meromorphicOrderAt_squareGridBelyi_vertex`, `meromorphicOrderAt_squareGridBelyi_faceCenter`, `triangularBelyi`, `meromorphicOrderAt_triangularBelyi_lattice`, `GaussianComplexTorus`, `squareGridTorusBelyi`, `squareGridTorusAction_faithful`, `squareGridTorusBelyi_smul`, `g44ZModTorusSmul`, `g44ZModTorusSmul_faithful`, `squareGridTorusBelyi_g44ZModTorusSmul` |
| [Errata.lean](Papers/arxiv_2304_03345/Errata.lean) | Boundary case $n = 2$ of Proposition 3.2, universal cosine subrings $\mathbb{Z}[\cos\theta, \cos\gamma]$, denominator and quadratic-reciprocity criteria, marked $(3, 5)$ vs $(5, 3)$ orders | `g44ZModTwo_rotF_sq`, `polyhedronGroupG44ZModTwoEquiv`, `isEmpty_polyhedronGroupG44ZModTwo_equiv_squareGrid`, `genus_g44ZModTwoRegularMap`, `polyhedronCosineSubring`, `nonempty_dodecahedronCosineSubring_ringHom_iff`, `nonempty_icosahedronCosineSubring_ringHom_iff`, `icosahedronCosineSubring_isEmpty_of_three_eq_zero`, `icosahedronSubringZModFiveEquiv`, `dodecahedronSubringF9Equiv`, `dodecahedronQuadExtGroupEquiv`, `icosahedronQuadExtGroupEquiv` |
| [Papers/arxiv_2304_03345/](Papers/arxiv_2304_03345/) | Top-level umbrella module | Re-exports all six modules |
