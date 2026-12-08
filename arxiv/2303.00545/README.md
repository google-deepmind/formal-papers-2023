# Lattice Points Close to a Helix (`arXiv:2303.00545v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system) of:

> Jack Dalton and Ognian Trifonov, *Lattice Points Close to a Helix*,
> `arXiv:2303.00545v1` (submitted `2023-03-01`).

## Scope

- **Repaired main theorem**: All auxiliary lemmas (Lemmas 5–12), Theorem 1 (Schinzel),
  Theorem 13, and Corollary 4 of `main.tex` are formalized faithfully as stated. In Theorem 3
  (lines 177–182), the printed middle $\delta$-bound
  $\frac{\mathcal{D}_{\mathcal{L}}^2}{11\pi^3}(\kappa^2 + \tau^2)$ is false when $\kappa \ll \tau$
  (counterexamples in `MainTheoremErrata.lean` and `## Formalization Notes`), so
  `HelixLatticeBounds.lean` proves the sharp amended form with middle bound
  $\frac{4\mathcal{D}_{\mathcal{L}}^2\kappa^2}{11\pi^3\sqrt{\kappa^2 + \tau^2}}$.
- **Canonical geometry and lattice foundations**: Helices and congruence are formalized on
  unit-speed $C^3$ space curves (`InnerProductGeometry.IsUnitSpeedHelix`,
  `InnerProductGeometry.unitSpeedHelix`, and the uniqueness part of the Fundamental Theorem of
  Space Curves in `PaperLib.Geometry.DifferentialGeometry.FundamentalTheorem`); affine lattices
  and their shortest-vector invariants build on `EuclideanLattice.stdIntLattice`,
  `EuclideanLattice.shortestVector`, and `EuclideanSpace ℝ (Fin 3)` / `(Fin 2)`.

## Source & Attribution

- **Title**: *Lattice Points Close to a Helix*
- **Authors / Creators**: Jack Dalton and Ognian Trifonov (Department of Mathematics, University of
  South Carolina)
- **Copyright**: Copyright © 2023 Jack Dalton and Ognian Trifonov (retained under CC BY 4.0)
- **Source link & identifier**: [https://arxiv.org/abs/2303.00545v1](https://arxiv.org/abs/2303.00545v1)
  (`arXiv:2303.00545v1`, submitted `2023-03-01`; LaTeX source `main.tex`)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/),
  legal code
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of warranties**: The source work and this adaptation are provided without warranties
  of any kind (see Section 5 of CC BY 4.0).
- **Modifications / adaptation notice**: The Lean 4 formalization (`Papers/arxiv_2303_00545/`,
  `Papers/arxiv_2303_00545/*.lean`, and `README.md`) is an AI-generated adaptation
  derived from the source preprint.
- **Non-endorsement notice**: No endorsement of this adaptation by the original authors or
  licensors is implied.

## Module Architecture

All paper-level declarations reside strictly inside `namespace Papers.arxiv_2303_00545`.

| Module | Scope |
|:--- |:--- |
| `Papers/arxiv_2303_00545/` | Re-export umbrella for the formalization. |
| `Papers/arxiv_2303_00545/EuclideanGeometry.lean` | General Euclidean triangle area `triangleArea`, Theorem 1 (Schinzel, Pelczynski's proof), Lemma 5 ($\ge 1/2$ on $\mathbb{Z}^2, \mathbb{Z}^3$), Lemma 6 (one-vertex area perturbation), Lemma 7 (three-vertex area perturbation), Lemma 8 (trigonometric bounds), and Lemma 10 (sinc-difference bound). |
| `Papers/arxiv_2303_00545/AffineLattice.lean` | Definition 2 (`affineLattice`), Lemma 9 (exact chord-length and area-squared formulas on congruent unit-speed helices), Lemma 11 (`affineLatticeMinDist`), and Lemma 12 (`affineLatticeCrossMinArea`). |
| `Papers/arxiv_2303_00545/HelixLatticeBounds.lean` | Closed-range `Metric.infDist` equivalence, Theorem 13 (lattice points on a helix), Corollary 4 ($\mathbb{Z}^3$ specialization), and amended Theorem 3 (lattice points close to a helix) over both general affine lattices and $\mathbb{Z}^3$. |
| `Papers/arxiv_2303_00545/MainTheoremErrata.lean` | Compiling counterexamples to literal Theorem 3 and concrete joint intended-domain witnesses for Theorem 13, Corollary 4, and amended Theorem 3 ($\delta > 0$). |

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Module | Lean declaration(s) |
|:--- |:--- |:--- |
| Theorem 1 (Schinzel, Pelczynski's proof, lines 123–147): at most two lattice points on a circular arc of length $\sqrt[3]{2}\,R^{1/3}$ | `EuclideanGeometry.lean` | `Papers.arxiv_2303_00545.triangleArea_eq_prod_dist_div_four_radius`, `Papers.arxiv_2303_00545.two_mul_radius_le_prod_dist_of_cospherical_stdIntLattice`, `Papers.arxiv_2303_00545.schinzel_circle_arc_stdIntLattice` |
| Definition 2 (lines 164–170): affine lattice $\mathcal{L}(v_0, v_1, v_2, v_3)$ | `AffineLattice.lean` | `Papers.arxiv_2303_00545.linearLattice`, `Papers.arxiv_2303_00545.affineLattice`, `Papers.arxiv_2303_00545.mem_affineLattice_iff`, `Papers.arxiv_2303_00545.affineLattice_stdIntBasis_eq` |
| Theorem 3 (lines 177–182, 610–755, repaired middle $\delta$-bound): maximal pairwise distance of three lattice points within $\delta$ of a helix | `HelixLatticeBounds.lean`, `MainTheoremErrata.lean` | `Papers.arxiv_2303_00545.infDist_range_helix_le_iff`, `Papers.arxiv_2303_00545.helix_close_affineLattice_lower_bound`, `Papers.arxiv_2303_00545.helix_close_affineLattice_lower_bound_of_exists`, `Papers.arxiv_2303_00545.helix_close_stdIntLattice_lower_bound`, `Papers.arxiv_2303_00545.exists_joint_witness_helix_close_affineLattice` |
| Corollary 4 (lines 186–190, 600–606): $1.1\,\kappa^{-1/3}$ bound on $\mathbb{Z}^3$ when $\tau\kappa^{1/3} \ge 0.4(\kappa^2 + \tau^2)$ | `HelixLatticeBounds.lean`, `MainTheoremErrata.lean` | `Papers.arxiv_2303_00545.helix_on_stdIntLattice_lower_bound`, `Papers.arxiv_2303_00545.exists_joint_witness_helix_on_stdIntLattice` |
| Lemma 5 (lines 213–222): non-collinear lattice triangle area $\ge 1/2$ | `EuclideanGeometry.lean` | `Papers.arxiv_2303_00545.one_half_le_triangleArea_stdIntLattice`, `Papers.arxiv_2303_00545.one_half_le_triangleArea_stdIntLattice_fin_two` |
| Lemma 6 (lines 227–236): $\lvert S - S_1 \rvert \le \delta\lvert AB \rvert / 2$ | `EuclideanGeometry.lean` | `Papers.arxiv_2303_00545.abs_triangleArea_sub_le` |
| Lemma 7 (lines 238–263): $\lvert S - S_3 \rvert \le (\lvert AB \rvert + \lvert AC \rvert + \lvert BC \rvert)\delta/2 + 3\delta^2/2$ | `EuclideanGeometry.lean` | `Papers.arxiv_2303_00545.abs_triangleArea_sub_triangleArea_le` |
| Lemma 8 (lines 268–278): $0 < \sin x - x\cos x < x^3/3$ on $(0, \pi)$ and $\sin x \ge \frac{2}{\pi}x$ on $(0, \pi/2]$ | `EuclideanGeometry.lean` | `Papers.arxiv_2303_00545.sin_sub_mul_cos_pos_of_mem_Ioo`, `Papers.arxiv_2303_00545.sin_sub_mul_cos_lt_cube_div_three`, `Papers.arxiv_2303_00545.two_div_pi_mul_le_sin` |
| Lemma 9 (lines 290–396): exact chord lengths and area decomposition on a helix (via curve congruence from do Carmo p. 19) | `AffineLattice.lean`, `PaperLib` | `Papers.arxiv_2303_00545.helix_dist_sq_eq`, `Papers.arxiv_2303_00545.helix_triangleArea_sq_eq`, `Papers.arxiv_2303_00545.helix_dist_lt_arclength`, `InnerProductGeometry.IsUnitSpeedHelix.exists_rigidMotion_eq_unitSpeedHelix` |
| Lemma 10 (lines 399–417): sinc-difference bound on $(0, 2\pi)$ | `EuclideanGeometry.lean` | `Papers.arxiv_2303_00545.sinc_half_sub_sq_le` |
| Lemma 11 (lines 422–434): positive lower bound on nonzero integer combinations of independent vectors in $\mathbb{R}^3$ | `AffineLattice.lean` | `Papers.arxiv_2303_00545.affineLatticeMinDist`, `Papers.arxiv_2303_00545.affineLatticeMinDist_pos`, `Papers.arxiv_2303_00545.exists_pos_le_norm_zcomb` |
| Lemma 12 (lines 436–476): positive distance and triangle-area separation constants $\mathcal{D}_{\mathcal{L}}, \mathcal{A}_{\mathcal{L}}$ | `AffineLattice.lean` | `Papers.arxiv_2303_00545.affineLatticeCrossMinArea`, `Papers.arxiv_2303_00545.affineLatticeCrossMinArea_pos`, `Papers.arxiv_2303_00545.affineLatticeMinDist_le_dist`, `Papers.arxiv_2303_00545.affineLatticeCrossMinArea_le_triangleArea`, `Papers.arxiv_2303_00545.exists_affineLattice_sep_constants` |
| Theorem 13 (lines 488–597): chord and arclength lower bounds for three affine-lattice points on a helix | `HelixLatticeBounds.lean`, `MainTheoremErrata.lean` | `Papers.arxiv_2303_00545.helix_on_affineLattice_lower_bound`, `Papers.arxiv_2303_00545.exists_joint_witness_helix_on_affineLattice` |

## Formalization Notes

Source reference: `arXiv:2303.00545v1` (`main.tex`, submitted `2023-03-01`). All proofs compile
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

### 1. Middle $\delta$-Threshold Adjustment in Theorem 3

1. **Exact source locations**:
   - `main.tex`, Section 1, lines 177–182 (Theorem 3):
     > *"Let $\mathcal{H}$ be a helix of curvature $\kappa > 0$ and torsion $\tau > 0$, and let
     > $$0 \leq \delta \leq \min \left(\frac{\mathcal{D}_{\mathcal{L}}}{4},
     >   \frac{\mathcal{D}_{\mathcal{L}}^2}{11\pi^3}(\kappa^2 + \tau^2),
     >   \frac{2\mathcal{A}_{\mathcal{L}}}{11\pi}(\kappa^2 + \tau^2)^{\frac{1}{2}}\right).$$
     > Let $\mathcal{L}$ be affine lattice, and let $A_0$, $A_1$, and $A_2$ be three distinct
     > points in $\mathcal{L}$ which are within $\delta$ of the helix $\mathcal{H}$. Then, the
     > maximal distance between $A_0$, $A_1$, and $A_2$ is at least
     > $$\min\left(1.2 \mathcal{A}_{\mathcal{L}}^{\frac{1}{3}}\kappa^{-\frac{1}{3}} - 2\delta,
     >   \frac{\pi\tau}{\kappa^2 + \tau^2} - 2\delta\right)."$$*
   - Proof steps in `main.tex`, Section 3, lines 652, 679, and 686:
     line 652 omits the factor $a^4$ when estimating $T_1 \ge \frac{16 a^4}{\pi^6} h_1^2 h_2^2
     (h_1 + h_2)^2$, line 679 writes $(h_1 + h_2)(a^2 + b^2)^{-1/2}$ in place of
     $s_2 - s_0 = (h_1 + h_2)(a^2 + b^2)^{1/2}$, and line 686 simplifies the resulting comparison
     to $\frac{4}{11\pi^3} h_1 h_2 \le \delta$ without carrying the factor $(a^2 + b^2)^{1/2}$ or
     the factor $16/11$.

2. **Mathematical diagnosis and counterexample**:
   Setting $a = \kappa / (\kappa^2 + \tau^2)$ and $b = \tau / (\kappa^2 + \tau^2)$ so that
   $a^2 + b^2 = (\kappa^2 + \tau^2)^{-1}$, the Case II non-collinearity contradiction in
   Theorem 3 compares
   $$S \ge \frac{2 a^2}{\pi^3} h_1 h_2 (h_1 + h_2) \quad\text{with}\quad
     S \le \frac{11}{8} \delta (h_1 + h_2)(a^2 + b^2)^{1/2},$$
   which together with $h_1, h_2 > \frac{\mathcal{D}_{\mathcal{L}}}{2}(a^2 + b^2)^{-1/2}$ forces
   $$\delta > \frac{4\mathcal{D}_{\mathcal{L}}^2 a^2}{11\pi^3 (a^2 + b^2)^{3/2}}
     = \frac{4\mathcal{D}_{\mathcal{L}}^2 \kappa^2}{11\pi^3 \sqrt{\kappa^2 + \tau^2}}$$
   (scaling homogeneously with length, unlike the printed middle term
   $\frac{\mathcal{D}_{\mathcal{L}}^2}{11\pi^3}(\kappa^2 + \tau^2)$, which is dimensionless).

   When $\kappa$ is small compared to $\tau$, the printed middle term remains bounded away from $0$
   whereas the helix radius $a = \kappa / (\kappa^2 + \tau^2)$ tends to $0$, admitting collinear
   lattice points on the helix axis within distance $\delta = a$ of the helix:
   for $\mathcal{L} = \mathbb{Z}^3$ ($\mathcal{D}_{\mathcal{L}} = 1$,
   $\mathcal{A}_{\mathcal{L}} = 1/2$), $\tau = 1$, $\kappa = 10^{-4}$,
   $\delta = a = \kappa / (\kappa^2 + 1) < 10^{-4}$, and the three collinear points
   $A_0' = (0,0,0), A_1' = (0,0,1), A_2' = (0,0,2) \in \mathbb{Z}^3$, every point $A_i'$ lies at
   distance exactly $a = \delta$ from the helix, $\delta$ satisfies the printed $\min$ upper bound
   ($\min(1/4, (1 + 10^{-8})/(11\pi^3), \sqrt{1 + 10^{-8}}/(11\pi)) > 2.9 \times 10^{-3} > \delta$),
   yet the maximal pairwise distance is $2 < \min(1.2 \cdot (1/2)^{1/3} (10^{-4})^{-1/3} - 2\delta,
   \frac{\pi}{1 + 10^{-8}} - 2\delta) \approx \pi$. More generally, for any positive constants
   $\mathcal{D}_{\mathcal{L}}, \mathcal{A}_{\mathcal{L}} > 0$, taking $\tau = 1$ and sufficiently
   small $\kappa > 0$ yields the same counterexample in $\mathbb{Z}^3$.

3. **Compiling Lean counterexamples** (`Papers/arxiv_2303_00545/MainTheoremErrata.lean`):
   - `Papers.arxiv_2303_00545.exists_printed_main_theorem_counterexample_stdIntLattice`: proves
     the explicit $\mathbb{Z}^3$ counterexample at $\kappa = 10^{-4}$, $\tau = 1$,
     $\delta = \kappa / (\kappa^2 + 1)$ using the canonical invariants
     `affineLatticeMinDist = 1` and `affineLatticeCrossMinArea = 1 / 2`.
   - `Papers.arxiv_2303_00545.forall_pos_printed_main_theorem_counterexample_stdIntLattice`:
     proves that for every $\mathcal{D}_{\mathcal{L}}, \mathcal{A}_{\mathcal{L}} > 0$, the printed
     middle bound admits three collinear points in $\mathbb{Z}^3$ strictly violating the conclusion.

4. **Sharp repaired Lean theorems** (`Papers/arxiv_2303_00545/HelixLatticeBounds.lean`):
   - `Papers.arxiv_2303_00545.helix_close_affineLattice_lower_bound`,
     `Papers.arxiv_2303_00545.helix_close_affineLattice_lower_bound_of_exists`, and
     `Papers.arxiv_2303_00545.helix_close_stdIntLattice_lower_bound` prove Theorem 3
     with the corrected middle bound
     $$\delta \le \min\left(\frac{\mathcal{D}_{\mathcal{L}}}{4},\,
       \frac{4\mathcal{D}_{\mathcal{L}}^2\kappa^2}{11\pi^3\sqrt{\kappa^2 + \tau^2}},\,
       \frac{2\mathcal{A}_{\mathcal{L}}}{11\pi}\sqrt{\kappa^2 + \tau^2}\right),$$
     accompanied by the strictly positive-$\delta$, off-helix intended-domain witness
     `Papers.arxiv_2303_00545.exists_joint_witness_helix_close_affineLattice`.

### 2. Minor Source Typography Notes

- In Definition 2 (`main.tex`, line 165), the text prints $v_0, v_1, v_2, v_3 \in \mathbb{R}^2$
  before immediately stating that they are vectors in $\mathbb{R}^3$; the formalization uses
  $\mathbb{R}^3$ (`EuclideanSpace ℝ (Fin 3)`).
- In Lemma 12 (`main.tex`, line 437), the affine lattice notation $\mathcal{L}(v_0, v_1, v_2, v_3)$
  is abbreviated as $\mathcal{L}(v_0, v_1, v_2)$ before writing
  $\{v_0 + m v_1 + n v_2 + p v_3 : m, n, p \in \mathbb{Z}\}$; the formalization preserves all four
  arguments `affineLattice v₀ v₁ v₂ v₃`.

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2303_00545
```
