# Formalization of *On non-parallel cylinder packings* (`arXiv:2310.06943`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ofek Eliyahu, *On non-parallel cylinder packings* (`arXiv:2310.06943`).

## Source & Attribution

- **Title**: *On non-parallel cylinder packings*
- **Author(s)**: Ofek Eliyahu
- **Copyright**: Copyright © 2023 Ofek Eliyahu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.06943 (`arXiv:2310.06943v1`); arXiv math.MG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Results

- **Main results proved**:
  - **Theorem 2.2** (`Papers.arxiv_2310_06943.first_result`, `Papers.arxiv_2310_06943.first_result_strict`): for every $\varepsilon > 0$, there exists a non-parallel cylinder packing $\mathcal{C}$ in $\mathbb{R}^3$ with $\delta^-(\mathcal{C}) > \frac{\pi}{6} - \varepsilon$.
  - **Theorem 3.3** (`Papers.arxiv_2310_06943.result_two`): for every $1$-separated planar lattice $\mathcal{L} \subset \mathbb{R}^2$ and every $\varepsilon > 0$, there exists a non-parallel cylinder packing $\mathcal{C}$ with axes meeting the $(x,y)$-plane in $\mathcal{L}$ and $\delta^+(\mathcal{C}) \ge \mathrm{density}(\mathcal{L}) \cdot \frac{\pi}{4} \cdot (1 - \varepsilon)$.
  - **Repaired Theorem 3.8** (`Papers.arxiv_2310_06943.thm_3_8_repaired`): for every $1$-separated planar lattice $\mathcal{L} \subset \mathbb{R}^2$, there exists a non-parallel cylinder packing $\mathcal{C}$ of radius $1/2$ with axes meeting the $(x,y)$-plane in $\bigcup_{n \ge 10} \frac{1}{1 - 1/n}\mathcal{L}$ and exact upper density $\delta^+(\mathcal{C}) = \mathrm{density}(\mathcal{L}) \cdot \frac{\pi}{4}$.
  - **Corollary 3.9** (`Papers.arxiv_2310_06943.kuperberg_conjecture_upper_density`, K. Kuperberg's conjecture for upper density): there exists a non-parallel cylinder packing $\mathcal{C}$ in $\mathbb{R}^3$ with $\delta^+(\mathcal{C}) = \frac{\pi}{\sqrt{12}}$.
- **Source discrepancies & refutations**: Five compiled statements in `arXiv:2310.06943` fail literally as stated; all five have formal counterexamples proved under standard Lean axioms (detailed under `## Formalization Notes` below). Four (Lemma 2.3, Theorem 2.4, Lemma 2.5, Theorem 3.8) have sharp repaired statements proved here, and all downstream main theorems are proved unconditionally. One standalone remark (Corollary 2.6) is false as stated and has zero downstream dependents.

## Formalization Notes

Five compiled statements in `paper.tex` (`arXiv:2310.06943`) fail literally as stated; every counterexample and repaired statement below is formally proved in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

1. **Lemma 2.3** (`paper.tex:331-336`):
   - *Compiled claim*: For any cylinder packing $\mathcal{C} = \{C_i\}_{i=1}^\infty$ whose axes meet the $(x,y)$-plane at $A_i$ perpendicularly to $OA_i$, $\delta^+(\mathcal{C}) = \delta^+(\widetilde{\mathcal{C}})$ and $\delta^-(\mathcal{C}) = \delta^-(\widetilde{\mathcal{C}})$.
   - *Discrepancy*: The rotation-isometry identity $\mathrm{Vol}(B^3_r(0) \cap C_i) = \mathrm{Vol}(B^3_r(0) \cap C_i^*)$ and the Fubini slice representation
     $$\frac{\mathrm{Vol}(B^3_r(0) \cap \mathcal{C})}{\mathrm{Vol}(B^3_r(0))} = \frac{3}{2} \int_0^1 (1 - u^2)\, \frac{\mathrm{Area}\big(B^2_{r\sqrt{1-u^2}}(0) \cap \widetilde{\mathcal{C}}\big)}{\mathrm{Area}\big(B^2_{r\sqrt{1-u^2}}(0)\big)}\,du$$
     hold (`Papers.arxiv_2310_06943.volume_cylinder_inter_ball_eq_dual`, `Papers.arxiv_2310_06943.ballRatio3_eq_integral_dual`). However, because the 3D ball ratio is a strictly positive weighted average of the 2D ball ratio over radii $s \in [0, r]$, whenever the 2D ratio oscillates across dyadic or lacunary scales, averaging strictly damps the extreme values: $\delta^-(\widetilde{\mathcal{C}}) < \delta^-(\mathcal{C})$ and $\delta^+(\mathcal{C}) < \delta^+(\widetilde{\mathcal{C}})$.
   - *Formal counterexample*: `Papers.arxiv_2310_06943.dual_circle_packing_density_refuted` (`Papers/arxiv_2310_06943/DualDensityErrata.lean`) constructs a vertical cylinder packing of radius $1/2$ supported on lacunary concentric integer shells $4^k \le n < 2 \cdot 4^k$ (with $6n$ equally spaced centers on each circle of radius $n$) and proves simultaneously $\delta^+(\mathcal{C}) \le \tfrac{1199}{2000} < \tfrac{3}{5} \le \delta^+(\widetilde{\mathcal{C}})$ and $\delta^-(\widetilde{\mathcal{C}}) \le \tfrac{3}{20} < \tfrac{301}{2000} \le \delta^-(\mathcal{C})$.
   - *Sharp repair*: `Papers.arxiv_2310_06943.dual_density_bounds` proves $\delta^-(\widetilde{\mathcal{C}}) \le \delta^-(\mathcal{C}) \le \delta^+(\mathcal{C}) \le \delta^+(\widetilde{\mathcal{C}})$; `Papers.arxiv_2310_06943.hasDensity3_of_hasDensity2` proves equality whenever the 2D limit $\delta(\widetilde{\mathcal{C}})$ exists; and `Papers.arxiv_2310_06943.upperDensity3_ge_of_wide_annuli` proves $d \le \delta^+(\mathcal{C})$ whenever arbitrarily large scales $r$ maintain 2D slice density $\ge d - \varepsilon$ uniformly for $u \in [0, 1 - \eta]$.

2. **Theorem 2.4** (`paper.tex:376-379`):
   - *Compiled claim*: For the Section 2 cylinder packing $\mathcal{C}$ (with parameter $\varepsilon > 0$), $\delta^+(\mathcal{C}) = \frac{3\pi}{16(1+\varepsilon)}$.
   - *Discrepancy*: The computation in `paper.tex:380-416` computes the 2D dual upper density $\delta^+(\widetilde{\mathcal{C}}) = \frac{3\pi}{16(1+\varepsilon)}$ and invokes literal Lemma 2.3 to equate $\delta^+(\mathcal{C})$ with $\delta^+(\widetilde{\mathcal{C}})$. Because the 2D ratio of $\widetilde{\mathcal{C}}$ is asymptotically log-periodic with non-constant profile $s \mapsto \frac{\pi(3s-2)}{6(1+\varepsilon)s^2}$ on $s \in [1, 2]$, the Fubini average strictly lowers the 3D upper density below $\frac{3\pi}{16(1+\varepsilon)}$.
   - *Formal counterexample*: `Papers.arxiv_2310_06943.calc_upper_density_refuted` (`Papers/arxiv_2310_06943/LowerDensityMain.lean`) proves that for every $\varepsilon > 0$, $\delta^+(\mathcal{C}) < \frac{3\pi}{16(1+\varepsilon)}$.
   - *Sharp repair*: `Papers.arxiv_2310_06943.sec2DualPacking_upperDensity2` (`Papers/arxiv_2310_06943/Section2Geometry.lean`) proves the exact 2D dual identity $\delta^+(\widetilde{\mathcal{C}}) = \frac{3\pi}{16(1+\varepsilon)}$ (together with `Papers.arxiv_2310_06943.sec2DualPacking_lowerDensity2`, $\delta^-(\widetilde{\mathcal{C}}) = \frac{\pi}{6(1+\varepsilon)}$).

3. **Lemma 2.5** (`paper.tex:392-400`):
   - *Compiled claim*: Let $\{a_n\}_{n=1}^\infty$ be a sequence and $A$ a covering family of convergent subsequences with uniform convergence rate; let $B$ be the set of limits of subsequences in $A$. Then $B$ has a maximum and $\limsup_{n\to\infty} a_n = \max B$.
   - *Discrepancy*: The set $B$ need not attain its supremum. Partitioning $\mathbb{N}$ by 2-adic valuation into constant subsequences $a_n = 1 - \frac{1}{v_2(n+1)+1}$ gives a uniform covering family with $B = \{1 - \frac{1}{k+1} : k \in \mathbb{N}\}$, which has $\sup B = 1 \notin B$ and no maximum.
   - *Formal counterexample*: `Papers.arxiv_2310_06943.calculus_subsequences_lemma_max_refuted` (`Papers/arxiv_2310_06943/Section2Geometry.lean`) proves `¬ ∃ m ∈ B, ∀ l ∈ B, l ≤ m`.
   - *Sharp repair*: `Papers.arxiv_2310_06943.limsup_eq_sSup_of_uniform_subseq_cover` (`Papers/arxiv_2310_06943/Section2Geometry.lean`) proves $\limsup_{n\to\infty} a_n = \sup B$ whenever $B$ is bounded above.

4. **Corollary 2.6** (`paper.tex:417-426`):
   - *Compiled claim*: Let $\mathcal{C} = \{C_i\}_{i=1}^\infty$ be a cylinder packing such that every axis meets the $(x,y)$-plane at a point $A_i$ perpendicularly to $OA_i$, where the points $A_i$ have integer Euclidean norms and pairwise distances at least $1$. Then $\delta^+(\mathcal{C}) \le \frac{3\pi}{16}$.
   - *Discrepancy*: Placing $6n$ equally spaced centers on every circle of positive integer radius $n \ge 1$ yields integer norms and pairwise distances $\ge 2n\sin(\frac{\pi}{6n}) \ge 1$. Taking vertical cylinders of radius $1/2$ through these centers produces a valid cylinder packing satisfying every hypothesis of Corollary 2.6, yet its 2D dual packing (and hence, by `hasDensity3_of_hasDensity2`, the cylinder packing itself) has exact asymptotic density $\frac{3}{4} > \frac{3\pi}{16} \approx 0.5890$.
   - *Formal counterexample*: `Papers.arxiv_2310_06943.cor_integer_norm_upper_density_refuted` (`Papers/arxiv_2310_06943/DualDensityErrata.lean`) proves the existence of such a cylinder packing of radius $1/2$ satisfying all hypotheses of Corollary 2.6 with $\frac{3\pi}{16} < \delta^+(\mathcal{C})$. Corollary 2.6 is a standalone remark at the end of Section 2 and is not cited by any other result in the paper.

5. **Theorem 3.8** (`paper.tex:674-680`):
   - *Compiled claim*: For every lattice $\mathcal{L}$ in $\mathbb{R}^2$, there exists a non-parallel cylinder packing $\mathcal{C}$ such that (1) every cylinder axis intersects the $(x,y)$-plane in $\mathcal{L}$, and (2) $\delta^+(\mathcal{C}) \ge \mathrm{density}(\mathcal{L}) \cdot \frac{\pi}{4}$.
   - *Discrepancy*: (a) Unlike Theorem 3.3 (`paper.tex:594`), the statement of Theorem 3.8 omits the hypothesis $d(x_1, x_2) \ge 1$ for distinct $x_1, x_2 \in \mathcal{L}$; without it, $\mathcal{L} = \frac{1}{2}\mathbb{Z}^2$ has $\mathrm{density}(\mathcal{L}) \cdot \frac{\pi}{4} = \pi > 1 \ge \delta^+(\mathcal{C})$ for every cylinder packing $\mathcal{C}$. (b) In the proof (`paper.tex:696`), points $x \in \widetilde{\Omega}_k \subset \mathcal{L}$ are rescaled to $x' = \frac{1}{1 - \varepsilon_n} x$ ($\varepsilon_n = 1/n$, $n \ge 10$), so the resulting intersection points $x'$ lie in the rescaled lattices $\frac{1}{1 - 1/n}\mathcal{L}$ ($n \ge 10$) rather than in $\mathcal{L}$ itself.
   - *Formal counterexample*: `Papers.arxiv_2310_06943.thm_3_8_literal_refuted` (`Papers/arxiv_2310_06943/UpperDensityMain.lean`) exhibits $\mathcal{L} = \frac{1}{2}\mathbb{Z}^2$ and proves that every cylinder packing $\mathcal{C}$ satisfies $\delta^+(\mathcal{C}) < \mathrm{density}(\mathcal{L}) \cdot \frac{\pi}{4}$.
   - *Sharp repair*: `Papers.arxiv_2310_06943.thm_3_8_repaired` (`Papers/arxiv_2310_06943/UpperDensityMain.lean`) restores the $1$-separation hypothesis and records the exact axis-intersection locus $\bigcup_{n \ge 10} \frac{1}{1 - 1/n}\mathcal{L}$, proving $\delta^+(\mathcal{C}) = \mathrm{density}(\mathcal{L}) \cdot \frac{\pi}{4}$. Applying this repaired theorem to the unit hexagonal lattice directly yields Corollary 3.9 (`Papers.arxiv_2310_06943.kuperberg_conjecture_upper_density`).

## Module Map

| File | Contents |
| :--- | :--- |
| `Papers/arxiv_2310_06943/` | Umbrella re-exporting all seven submodules below. |
| `Papers/arxiv_2310_06943/Defs.lean` | Canonical `EuclideanSpace ℝ (Fin 2)` / `(Fin 3)` carriers, `Line3`, `lineDist`, skew-line distance formula, `Cylinder`, `CylinderPacking`, `CirclePacking`, densities (`upperDensity3`, `lowerDensity3`, `HasDensity3`, `transUpperDensity3`, `transLowerDensity3`, and 2D counterparts), `dualCylinder`, `dualCirclePacking`, `latticeDensity`. |
| `Papers/arxiv_2310_06943/DualDensity.lean` | Rotation-isometry volume identity `volume_cylinder_inter_ball_eq_dual`, Fubini slice representation `ballRatio3_eq_integral_dual`, repaired Lemma 2.3 (`dual_density_bounds`, `hasDensity3_of_hasDensity2`, `upperDensity3_ge_of_wide_annuli`). |
| `Papers/arxiv_2310_06943/DualDensityErrata.lean` | Counterexample to Corollary 2.6 (`cor_integer_norm_upper_density_refuted`) and counterexample to literal Lemma 2.3 (`dual_circle_packing_density_refuted`). |
| `Papers/arxiv_2310_06943/Section2Geometry.lean` | Theorem 2.1 (`prepare_for_first_result`), Section 2 cylinder packing `sec2Packing` and dual `sec2DualPacking`, Lemma 2.5 counterexample and repair, exact 2D dual densities (`sec2DualPacking_lowerDensity2`, `sec2DualPacking_upperDensity2`). |
| `Papers/arxiv_2310_06943/Section3Geometry.lean` | Recursive scales `seqA`, `seqT`, annuli `omegaSet`, Lemma 3.1 (`not_parallel_axes`), Theorem 3.2 (`distance_between_axes`), Lemma 3.7 (`ismailescu_lemma`), Theorem 3.6 (`distance_between_axes_outside_ball`), Widmer lattice count (Lemma 3.4, `widmer_lattice_count_R2`), Lemma 3.5 (`uniform_distribution_of_lattice`). |
| `Papers/arxiv_2310_06943/LowerDensityMain.lean` | Theorem 2.2 (`first_result`, `first_result_strict`) and refutation of literal 3D Theorem 2.4 (`calc_upper_density_refuted`). |
| `Papers/arxiv_2310_06943/UpperDensityMain.lean` | Theorem 3.3 (`result_two`), refutation and sharp repair of Theorem 3.8 (`thm_3_8_literal_refuted`, `thm_3_8_repaired`), and Corollary 3.9 (`kuperberg_conjecture_upper_density`). |

## Statement Correspondence

| Source Item (`paper.tex`) | Lean Declaration (`Papers.arxiv_2310_06943.*`) | Status |
| :--- | :--- | :--- |
| §1 Densities & inequalities (`L106-138`) | `upperDensity3`, `lowerDensity3`, `HasDensity3`, `transUpperDensity3`, `transLowerDensity3`, `upperDensity3_le_transUpperDensity3`, `transLowerDensity3_le_lowerDensity3` | Proved |
| Theorem 2.1 (`L151-177`) | `prepare_for_first_result` | Proved |
| Theorem 2.2 (`L308-310`) | `first_result`, `first_result_strict` | Proved |
| Definitions 2.1–2.2 (`L323-329`) | `dualCirclePacking`, `dualCylinder` | Defined |
| Lemma 2.3 (`L331-336`) | `dual_circle_packing_density_refuted`; `dual_density_bounds`, `hasDensity3_of_hasDensity2`, `upperDensity3_ge_of_wide_annuli` | Disproved + Repaired |
| Theorem 2.4 (`L376-379`) | `calc_upper_density_refuted`; `sec2DualPacking_upperDensity2` | Disproved + Repaired (2D) |
| Lemma 2.5 (`L392-400`) | `calculus_subsequences_lemma_max_refuted`; `limsup_eq_sSup_of_uniform_subseq_cover` | Disproved + Repaired |
| Corollary 2.6 (`L417-426`) | `cor_integer_norm_upper_density_refuted` | Refuted (standalone) |
| Lemma 3.1 (`L440-443`) | `not_parallel_axes` | Proved |
| Theorem 3.2 (`L465-473`) | `distance_between_axes`, `distance_between_axes_ge` | Proved |
| Definition 3.1 (`L585-590`) | `latticeDensity`, `latticeDensity_tendsto`, `latticeDensity_eq_inv_covolume` | Proved |
| Theorem 3.3 (`L592-599`) | `result_two` | Proved |
| Lemma 3.4 (`L602-607`) | `widmer_lattice_count_R2` | Proved |
| Lemma 3.5 (`L608-617`) | `uniform_distribution_of_lattice` | Proved |
| Theorem 3.6 (`L625-631`) | `distance_between_axes_outside_ball` | Proved |
| Lemma 3.7 (`L632-638`) | `ismailescu_lemma` | Proved |
| Theorem 3.8 (`L674-680`) | `thm_3_8_literal_refuted`; `thm_3_8_repaired` | Disproved + Repaired |
| Corollary 3.9 (`L725-727`) | `kuperberg_conjecture_upper_density` | Proved |
| §4 Conclusions (`L733-748`) | Prose summary and open questions (no new theorem statements) | Noted |

## Notes on Proof Architecture

- **Canonical carriers**: Planar and spatial vectors use `EuclideanSpace ℝ (Fin 2)` and `EuclideanSpace ℝ (Fin 3)`; planar lattices use `Submodule ℤ (EuclideanSpace ℝ (Fin 2))` with `[DiscreteTopology L] [IsZLattice ℝ L]` and `ZLattice.covolume` / `ZLattice.IsLipschitzClass` from `Mathlib` and `PaperLib.NumberTheory.GeometryOfNumbers.LipschitzLatticeCount`.
- **Corollary 3.9 without external packing bounds**: The paper derives the upper bound $\delta^+(\mathcal{C}) \le \frac{\pi}{\sqrt{12}}$ in Corollary 3.9 from Bezdek–Kuperberg (1990). For the specific cylinder packing constructed in `thm_3_8_repaired`, every cylinder center $x' = s_k x$ has scale factor $s_k = \frac{1}{1 - 1/n} > 1$, so the unscaled preimages $x \in \mathcal{L}$ are injective and norm-shrinking; this yields $\delta^+(\mathcal{C}) \le \delta^+(\widetilde{\mathcal{C}}) \le \mathrm{density}(\mathcal{L}) \cdot \frac{\pi}{4}$ directly, establishing Corollary 3.9 unconditionally under standard Lean axioms.
