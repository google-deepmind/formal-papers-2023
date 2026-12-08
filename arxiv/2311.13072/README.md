# Counting Tilings of the $n \times m$ Grid, Cylinder, and Torus (`arXiv:2311.13072v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Peter Kagey and William Keehn, *Counting tilings of the $n \times m$ grid, cylinder, and torus* (`arXiv:2311.13072v2`; *Journal of Integer Sequences*, Vol. 27, June 2024), inside `namespace Papers.arxiv_2311_13072`.

## Source & Attribution

- **Title**: *Counting tilings of the $n \times m$ grid, cylinder, and torus*
- **Author(s)**: Peter Kagey, William Keehn
- **Copyright**: Copyright © 2023 Peter Kagey, William Keehn (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.13072 (`arXiv:2311.13072v2`); Journal of Integer Sequences, 27, June 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, propositions, theorems, sequence formulas, tabulated initial arrays, and illustration counts in Sections 1–4 and Appendices A–B of `arXiv:2311.13072v2` — together with an unconditional proof of Conjecture 5.1.1 in Section 5.1 (`plane_tiling_fixed_axisSwap_descends_to_gcd_torus`) — are formalized and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero external megatheorems, and zero unproved conjecture hypotheses.

Sections 5.2–5.9 (`main.tex:1750-1841`) contain open-ended qualitative discussion of prospective generalizations (other grid regions, non-orientable quotients, non-square lattices, polyhedra, hyperbolic and higher-dimensional settings, and color permutations) without mathematical theorem or conjecture statements. Six localized typographical or tabular discrepancies in the compiled preprint (two semidirect-product subscript typos in Section 1.4, one transposed $6 \times 6$ array in Appendix A.1.2, two fixed-tile linear-decomposition typos in Appendix A.2, and two figure-caption count typos in Appendices B.3–B.4) are documented with compiling counterexamples and repaired statements in [Formalization Notes](#formalization-notes).

## Mathematical Overview & Canonical Carriers

- **Grid cells and symmetry groups (`Defs.lean`, `SemidirectActions.lean`)**:
  - `Cell n m := ZMod n × ZMod m` models the $n \times m$ cell set.
  - `DihedralGroup 4` models $D_8 = \langle r, f \rangle$, with `rectDihedral : Subgroup (DihedralGroup 4)` (`≃* DihedralGroup 2`) modeling $D_4 = \langle r^2, f \rangle$.
  - `CylGroup n R hR`, `RectTorusGroup n m R hR`, and `SqTorusGroup n R` are built via Mathlib's `SemidirectProduct` (`Multiplicative (ZMod n) ⋊[cylAutHom n R hR] R` and `Multiplicative (Cell n m) ⋊[...] R`), acting on the right via `MulAction Gᵐᵒᵖ`.
- **Tilings, orbit classification, and Burnside counting (`OrbitClassification.lean`, `CountingStrategy.lean`)**:
  - `Tiling n m T := Cell n m → T` carries the induced right action `(F · g)(c) = F(c · g⁻¹) · π(g)` (`mkTilingRightMulAction`), with symmetry-action Cayley multigraph `tilingGraph` and Burnside quotient `MulAction.orbitRel.Quotient Gᵐᵒᵖ (Tiling n m T)`.
  - `orbitCountByStab R T S` formalizes $\mathcal{O}^R_S(T)$ on conjugacy classes `SubgroupConjClass R`, proving Lemma 1.6.3 (`tiling_orbit_count_depends_only_on_orbitCountByStab`) and Theorem 1.7.3 (`card_tiling_fixedBy_eq_prod_orbits`: $\lvert \mathrm{Fix}(g) \rvert = \prod_{\omega \in X / \langle g \rangle} t_{\pi(g)^{\lvert \omega \rvert}}$).
- **Grid, cylinder, and torus Burnside formulas (`Grid.lean`, `Cylinder.lean`, `RectTorus.lean`, `SquareTorus.lean`)**:
  - Closed-form fixed-point counts for every symmetry class on the $n \times m$ grid, $n \times n$ grid, $n \times m$ cylinder (using modular reflection-point lemmas `flip_solution_*` and Euler-totient order counts `card_zmod_addOrderOf_eq_totient`), $n \times m$ rectangular torus, and $n \times n$ square torus.
  - Section 5.1 (`SquareTorus.lean`): formalizes doubly periodic plane tilings `PlaneTiling T := ℤ × ℤ → T` (`IsPeriodicPlaneTiling n m Φ`) and proves Conjecture 5.1.1 (`plane_tiling_fixed_axisSwap_descends_to_gcd_torus`) showing that any $(n, m)$-periodic plane tiling fixed by an $(a, b)$-translated $90^\circ$ rotation or diagonal/antidiagonal reflection is $(\gcd(n, m), \gcd(n, m))$-periodic and descends uniquely via `liftTorusTiling` to a square torus tiling fixed by the reduced symmetry.
- **Appendices A.1–A.5, B.1–B.5, and Truchet benchmarks (`*Sequences.lean`)**:
  - Proves all 63 single-orbit-type propositions in Appendices A.1–A.5 (both the general all-$(n, m)$ / all-$n$ Burnside formula and the printed initial tables/sequences, together with secondary transpose/symmetry properties and parenthetical vertical/diagonal reflection stabilizer companions), all 63 illustration counts in Appendices B.1–B.5, the Introduction $2 \times 2$ Truchet benchmarks (`256`, `70`, `43`, `17`), and the all-$n$ coincidence between Propositions A.2.1.5 and A.2.1.7 (OEIS A367524, `sqGrid_r_f_f_eq_r_f_rr`).

## Module Map

| Module | Paper Sections | Highlights |
| :--- | :--- | :--- |
| `Papers/arxiv_2311_13072/` | Umbrella | Re-exports all modules of the formalization |
| `Papers/arxiv_2311_13072/Defs.lean` | Sec. 1.1–1.3, 1.5 | `Cell`, `DihedralGroup 4` generators, `rectDihedral`, `sqCellAct`, `rectCellAct`, `RectGridGroup`, `cylShift`, `torusShift`, `rightStabilizer` |
| `Papers/arxiv_2311_13072/SemidirectActions.lean` | Sec. 1.4–1.5 | `CylGroup`, `RectTorusGroup`, `SqTorusGroup`, `Tiling`, `tilingGraph`, `mkTilingRightMulAction`, `tilingGraph_smul`, `example_torus_cell_compatibility` |
| `Papers/arxiv_2311_13072/OrbitClassification.lean` | Sec. 1.5–1.6 | `SubgroupConjClass`, `orbitCountByStab`, Lemma 1.6.3 (`tiling_orbit_count_depends_only_on_orbitCountByStab`), `IsSingleOrbitType`, `CanonicalOrbitTile`, `RectSampleTile` |
| `Papers/arxiv_2311_13072/CountingStrategy.lean` | Sec. 1.7 | `burnside_nat`, `burnside_rat`, `tileFixedCard`, Theorem 1.7.3 (`card_tiling_fixedBy_eq_prod_orbits`) |
| `Papers/arxiv_2311_13072/Grid.lean` | Sec. 2.1–2.2 | `fxptRG`, `rectGrid_orbit_count_eq_rat`, `fxptSG`, `sqGrid_orbit_count_eq_rat` |
| `Papers/arxiv_2311_13072/RectGridSequences.lean` | App. A.1, B.1 | `tileFixedCard_rectDihedral_eq`, all 8 `prop_nXmGrid_*` propositions (+ transpose/symmetry laws), `prop_nXmGrid_f_f_repaired`, `illustrations_B_1_counts` |
| `Papers/arxiv_2311_13072/SquareGridSequences.lean` | Intro, App. A.2, B.2 | `TruchetTile` ($2 \times 2$ counts `256`, `70`, `43`), `tileFixedCard_dihedral4_eq`, `tileFixedCard_diagDihedral_eq`, all 17 `prop_nXnGrid_*` propositions (+ reflection companions), `sqGrid_r_f_f_eq_r_f_rr`, `illustrations_B_2_counts` |
| `Papers/arxiv_2311_13072/Cylinder.lean` | Sec. 3 | `flip_solution_*`, `card_zmod_addOrderOf_eq_totient`, `fxptCyl*`, `cyl_orbit_count_eq_rat` |
| `Papers/arxiv_2311_13072/CylinderSequences.lean` | App. A.3, B.3 | All 12 `prop_nXmCyl_*` propositions, `counterexample_illus_nXmCyl_rr_f_id_2x2`, `illustrations_B_3_counts` |
| `Papers/arxiv_2311_13072/RectTorus.lean` | Sec. 4.1 | `fxptRT*`, `rectTorus_orbit_count_eq_rat` |
| `Papers/arxiv_2311_13072/RectTorusSequences.lean` | App. A.4, B.4 | All 9 `prop_nXmTorus_*` propositions, `counterexample_illus_nXmTorus_id_id_3x2`, `illustrations_B_4_counts` |
| `Papers/arxiv_2311_13072/SquareTorus.lean` | Sec. 4.2, 5.1 | `fxptST*`, `sqTorus_orbit_count_eq_rat`, `PlaneTiling`, Conjecture 5.1.1 (`plane_tiling_fixed_axisSwap_descends_to_gcd_torus`, `fig_rectangularTorusRotation_witness`) |
| `Papers/arxiv_2311_13072/SquareTorusSequences.lean` | Intro, App. A.5, B.5 | `truchet_2x2_torus_count` & `truchet_2x2_torus_truchetTile` (`17`), all 17 `prop_nXnTorus_*` propositions (+ reflection companions), `illustrations_B_5_counts` |

## Formalization Notes

### Source Statement & Tabular Notes (`arXiv:2311.13072v2`)

**Paper**: Peter Kagey and William Keehn, *Counting tilings of the $n \times m$ grid, cylinder, and torus*, `arXiv:2311.13072v2` (published in *Journal of Integer Sequences*, Vol. 27, June 2024).

All main-text theorems, lemmas, and Burnside counting formulas in Sections 1–5 (including Conjecture 5.1.1) hold as intended. During formalization against the compiled LaTeX source of `arXiv:2311.13072v2`, six localized typographical or tabular discrepancies were identified, verified via explicit counterexamples on canonical carriers in `namespace Papers.arxiv_2311_13072`, and repaired in the corresponding formal statements.

---

### 1. Semidirect Product Subscript Typo in Section 1.4 (`main.tex:374-378`, `main.tex:396-400`)

- **Source location**: Section 1.4, unlabelled Definition of $\mathbb{Z}/n\mathbb{Z} \rtimes D_4$ (`main.tex:374-378`) and unlabelled Definition of $(\mathbb{Z}/n\mathbb{Z} \times \mathbb{Z}/m\mathbb{Z}) \rtimes D_8$ (`main.tex:396-400`), `arXiv:2311.13072v2`.
- **Printed text**:
  - Cylinder (`main.tex:374-377`): $(a_1, g_1)(a_2, g_2) = (a_1 + \psi_{g_1}(a_1), g_1 g_2)$.
  - Torus (`main.tex:396-399`): $((a_1, b_1), g_1)((a_2, b_2), g_2) = ((a_1, a_2) + \phi_{g_1}(a_1, a_2), g_1 g_2)$.
- **Discrepancy**: In both displayed multiplication laws, the second factor's translation argument is written with subscript $1$ instead of $(a_2)$ and $(a_2, b_2)$ (and $(a_1, a_2)$ in place of $(a_1, b_1)$ on the torus). Evaluated literally on $n = m = 2$, $(0, \mathrm{id}) \cdot (1, \mathrm{id}) = (0, \mathrm{id}) \neq (1, \mathrm{id})$, so $(0, \mathrm{id})$ fails to be a left identity and the operation does not form a group; the worked calculation immediately following in Example 1.4 (`main.tex:430-445`) uses the standard semidirect-product law $(a_1 + \psi_{g_1}(a_2), g_1 g_2)$ and $((a_1, b_1) + \phi_{g_1}(a_2, b_2), g_1 g_2)$.
- **Counterexamples & formalization**: Disproved for the literal formulas in `literal_cylMul_not_one_mul` and `literal_torusMul_not_one_mul` (`Papers/arxiv_2311_13072/SemidirectActions.lean`), and formalized via Mathlib's `SemidirectProduct` in `CylGroup`, `RectTorusGroup`, and `SqTorusGroup`.

---

### 2. Transposed $6 \times 6$ Array in Appendix A.1.2, Proposition A.1.2.1 (`Subsections/Tables/nXmGrid.tex:148-172`)

- **Source location**: Appendix A.1.2, Proposition A.1.2.1 (`\label{tabl:nXmGrid_f__f}`, OEIS A368221, `Subsections/Tables/nXmGrid.tex:148-172`), `arXiv:2311.13072v2`.
- **Printed table**: Row $n = 1$ prints `2, 3, 6, 10, 20, 36`, and row $n = 3$, column $m = 2$ prints `36`.
- **Discrepancy**: Under the paper's convention (`main.tex:234-239`, Section 2.1 Theorem 2.1.1) that $n$ is the grid width (number of columns), $m$ is the grid height (number of rows), and horizontal reflection $f$ reflects left-to-right across the width $n$, Burnside's lemma gives $\frac{1}{2}(2^{nm} + 2^{nm/2})$ for even $n$ and $\frac{1}{2}(2^{nm} + 2^{m(n-1)/2} \cdot 2^m)$ for odd $n$. At $(n, m) = (1, 2)$, every $1 \times 2$ column is fixed by $f$, yielding $\frac{1}{2}(4 + 4) = 4$ (whereas $(n, m) = (2, 1)$ gives $3$); at $(n, m) = (3, 2)$, the count is $\frac{1}{2}(64 + 16) = 40$ (matching Appendix B.1 Illustration B.1.2.1, `Subsections/AppendixIllustrations/nXmGrid.tex:37-44`, which explicitly depicts all $40$ tilings of the $3 \times 2$ grid). Every entry of the printed $6 \times 6$ array equals the true $(m, n)$ entry, i.e. the printed array is transposed.
- **Counterexample & repair**: Verified on `CanonicalOrbitTile (Subgroup.zpowers flipH) ⊤ 2` in `counterexample_prop_nXmGrid_f_f` and proved in un-transposed form in `prop_nXmGrid_f_f_repaired` (`Papers/arxiv_2311_13072/RectGridSequences.lean`).

---

### 3. Coefficient Typo in Appendix A.2.1 Linear Decomposition (`Subsections/Tables/nXnGrid.tex:34`)

- **Source location**: Appendix A.2.1, second displayed equation of the $D_8 = \langle r, f \rangle$ fixed-tile linear decomposition (`Subsections/Tables/nXnGrid.tex:34`), `arXiv:2311.13072v2`.
- **Printed equation**:
  $$t_f = t_{r^2 f} = \mathcal{O}^{\langle r, f \rangle}_{\langle r, f \rangle} + 2 \mathcal{O}^{\langle r, f \rangle}_{\langle r^2, f \rangle} + 4 \mathcal{O}^{\langle r, f \rangle}_{\langle f \rangle}.$$
- **Discrepancy**: A $D_8$-orbit with stabilizer conjugacy class $[\langle f \rangle]$ has size $[D_8 : \langle f \rangle] = 4$, consisting of two elements with stabilizer $\langle f \rangle$ and two elements with conjugate stabilizer $\langle r^2 f \rangle$ (since $r \langle f \rangle r^{-1} = \langle r^2 f \rangle$). Consequently, $f$ fixes exactly $2$ of the $4$ tiles in each such orbit (not all $4$), so the coefficient on $\mathcal{O}^{\langle r, f \rangle}_{\langle f \rangle}$ is $2$:
  $$t_f = t_{r^2 f} = \mathcal{O}^{\langle r, f \rangle}_{\langle r, f \rangle} + 2 \mathcal{O}^{\langle r, f \rangle}_{\langle r^2, f \rangle} + 2 \mathcal{O}^{\langle r, f \rangle}_{\langle f \rangle}.$$
  Note that Proposition A.2.1.5 (`\label{seq:nXnGrid_r_f__f}`, OEIS A367524) in the paper already uses the true value $t_f = 2$ when computing its sequence terms.
- **Counterexample & repair**: Disproved on `CanonicalOrbitTile (DihedralGroup 4) (Subgroup.zpowers flipH) 1` in `counterexample_nXnGrid_tf_coeff` and proved with exact coefficients in `tileFixedCard_dihedral4_eq` (`Papers/arxiv_2311_13072/SquareGridSequences.lean`).

---

### 4. Notation Copy-Paste and Omitted Free-Orbit Term in Appendix A.2.2 (`Subsections/Tables/nXnGrid.tex:158-167`)

- **Source location**: Appendix A.2.2 (*Under diagonal and antidiagonal reflection*), introductory sentence and displayed fixed-tile decomposition (`Subsections/Tables/nXnGrid.tex:158-167`), `arXiv:2311.13072v2`.
- **Printed equations**: The header and equations write $\langle r^2, f \rangle$, $t_f$, $t_{r^2 f}$, $\mathcal{O}^{\langle r^2, f \rangle}_{\langle f \rangle}$, and $\mathcal{O}^{\langle r^2, f \rangle}_{\langle r^2 f \rangle}$, and write
  $$t_{\mathrm{id}} = \mathcal{O}^{\langle r^2, f \rangle}_{\langle r^2, f \rangle} + 2 \mathcal{O}^{\langle r^2, f \rangle}_{\langle f \rangle} + 2 \mathcal{O}^{\langle r^2, f \rangle}_{\langle r^2 f \rangle} + 2 \mathcal{O}^{\langle r^2, f \rangle}_{\langle r^2 \rangle}$$
  without the $+ 4 \mathcal{O}^{\langle r^2, rf \rangle}_{\mathbbm{1}}$ term for free $4$-element orbits.
- **Discrepancy**: In this subsection the acting group is the diagonal dihedral subgroup $\langle r^2, rf \rangle \le D_8$ (as used in Propositions A.2.2.1–A.2.2.4 immediately below), with reflection elements $rf$ and $r^3 f$; moreover, each free orbit of stabilizer $\mathbbm{1}$ contributes $[\langle r^2, rf \rangle : \mathbbm{1}] = 4$ tiles to $t_{\mathrm{id}}$ (as needed in Proposition A.2.2.4, where $\mathcal{O}^{\langle r^2, rf \rangle}_{\mathbbm{1}} = 1$ gives $t_{\mathrm{id}} = 4$).
- **Counterexample & repair**: The omission of $+ 4 \mathcal{O}^{\langle r^2, rf \rangle}_{\mathbbm{1}}$ is disproved on `CanonicalOrbitTile diagDihedral ⊥ 1` in `counterexample_nXnGrid_diagDihedral_tid_missing_free_orbit`, and the complete decomposition on `diagDihedral` is proved in `tileFixedCard_diagDihedral_eq` (`Papers/arxiv_2311_13072/SquareGridSequences.lean`).

---

### 5. Caption Count Typo in Appendix B.3, Illustration B.3.1.5 (`Subsections/AppendixIllustrations/nXmCyl.tex:35-41`)

- **Source location**: Appendix B.3, Illustration B.3.1.5 (`\label{fig:nXmCyl_rr_f__id}`, `Subsections/AppendixIllustrations/nXmCyl.tex:35-41`), `arXiv:2311.13072v2`.
- **Printed caption**: *"The $20$ distinct ways of tiling the $2 \times 2$ cylinder up to $D_4 = \langle r^2, f \rangle$ from a set of tile designs that consists of one orbit containing an element whose stabilizer subgroup is $\mathbbm{1} \le D_4$."*
- **Discrepancy**: For $n = m = 2$ and a single free $D_4$-orbit ($\lvert T \rvert = t_{\mathrm{id}} = 4$, $t_{r^2} = t_f = t_{r^2 f} = 0$), Theorem 3.1 gives $\frac{1}{8}((4^4 + 4^2) + 2 \cdot 4^2 + 2 \cdot 4^2 + (4^2 + 0)) = \frac{352}{8} = 44$ distinct tilings (matching Proposition A.3.1.5, at $(n, m) = (2, 2)$, as well as the $44$ diagrams rendered in `Assets/Cylinder/raw/s_2x2_rr_f__id1.tex`).
- **Counterexample & repair**: Verified on `CanonicalOrbitTile rectDihedral ⊥ 1` in `counterexample_illus_nXmCyl_rr_f_id_2x2` and `illustrations_B_3_counts` (`Papers/arxiv_2311_13072/CylinderSequences.lean`).

---

### 6. Caption Count Typo in Appendix B.4, Illustration B.4.4.1 (`Subsections/AppendixIllustrations/nXmTorus.tex:61-65`)

- **Source location**: Appendix B.4, Illustration B.4.4.1 (`\label{fig:nXmTorus_id__id}`, `Subsections/AppendixIllustrations/nXmTorus.tex:61-65`), `arXiv:2311.13072v2`.
- **Printed caption**: *"The $15$ distinct ways of tiling the $3 \times 2$ torus from a set of tile designs that consists of two orbits, each containing a single tile design."*
- **Discrepancy**: For $n = 3$, $m = 2$, $R = \mathbbm{1}$, and $\mathcal{O}^{\mathbbm{1}}_{\mathbbm{1}}(T) = 2$ ($t_{\mathrm{id}} = 2$), Section 4.1 gives
  $$\frac{1}{6} \sum_{c \mid 2} \sum_{d \mid 3} \varphi(c)\varphi(d)\, 2^{6 / \mathrm{lcm}(c,d)} = \frac{2^6 + 2^3 + 2 \cdot 2^2 + 2 \cdot 2^1}{6} = \frac{84}{6} = 14$$
  distinct tilings (matching Proposition A.4.4.1, at $(n, m) = (3, 2)$, as well as the $14$ diagrams rendered in `Assets/Torus/raw/torus_id__id_3x2.tex`).
- **Counterexample & repair**: Verified on `CanonicalOrbitTile ⊥ ⊤ 2` in `counterexample_illus_nXmTorus_id_id_3x2` and `illustrations_B_4_counts` (`Papers/arxiv_2311_13072/RectTorusSequences.lean`).
