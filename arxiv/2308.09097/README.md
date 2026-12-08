# Synchrony Patterns in Laplacian Networks (`arXiv:2308.09097`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`namespace Papers.arxiv_2308_09097`) of *Synchrony patterns in
Laplacian networks*, proved under standard Lean axioms (`[propext, Classical.choice, Quot.sound]`).

## Formalization Notes

All references below are to the compiled text of
`Laplacian_network.tex` (`arXiv:2308.09097`, Tiago Amorim and
Miriam Manoel, *Synchrony patterns in Laplacian networks*). Each entry pairs the printed statement
with a compiling Lean counterexample inside `namespace Papers.arxiv_2308_09097` and the
amended theorem proved in the formalization.

1. **Polydiagonal subspace definition (`arXiv:2308.09097`, line 233)**
   - **Printed statement**: Line 233 defines
     $\Delta_{\bowtie} = \{x \in P \mid x_c = x_d \Leftrightarrow c \bowtie d\}$.
   - **Note**: With $\Leftrightarrow$ instead of $c \bowtie d \Rightarrow x_c = x_d$, the
     set excludes every configuration with accidental equalities across distinct $\bowtie$-classes
     (including $0 \in \mathbb{R}^n$ whenever $\bowtie$ is not the total relation $\top$), so it is
     not a linear subspace, does not contain total synchrony $(t, \ldots, t)$ (lines 258–263), and
     does not equal $\mathrm{Fix}(\Sigma)$ (line 277).
   - **Counterexample and formalization**: `CoupledCellNetwork.strictPolydiagonal_zero_not_mem` in
     [Defs.lean](Papers/arxiv_2308_09097/Defs.lean) proves `0 ∉ {x : Fin 2 → ℝ | ∀ c d, x c = x d ↔ (⊥ : Setoid (Fin 2)).r c d}`.
     The standard polydiagonal linear subspace `CoupledCellNetwork.polydiagonal` uses `R.r c d → x c = x d`,
     preserving `isBalanced_iff_isRobustlyPolysynchronous` and `polydiagonal_orbitSetoid_eq_fixedPointSet`.

2. **Laplacian sign convention in Theorem 4.1 (`arXiv:2308.09097`, line 351 vs. Theorem 4.1, lines 363–370)**
   - **Printed statement**: Line 351 writes $L = D - A$ for the graph Laplacian matrix, whereas
     Theorem 4.1 (`\label{Bronskiteo}`, eq. `(4.1)`, citing Bronski and DeVille, *SIAM J. Appl.
     Math.* 74 (2014), Theorem 2.10) states $c(G_+) - c(G) \le n_+(L) \le n - c(G_-)$, and
     Section 5 (e.g., line 694) applies it directly to the Jacobian $Jf(x)$ whose off-diagonal
     entries are $+w_{ij}$ and diagonal entries are $-\sum_{j \ne i} w_{ij}$.
   - **Note**: Theorem 4.1 and the Jacobian matrices $Jf(x)$ use the Jacobian convention
     $L_J = A - D$ (`Matrix.signedGraphLaplacian`). Under $L_C = D - A$
     (`Matrix.combinatorialSignedLaplacian`), all eigenvalues change sign, swapping $n_+$ and $n_-$.
   - **Counterexample and formalization**: `combinatorialSignedLaplacian_k2_counterexample` in
     [LaplacianMaps.lean](Papers/arxiv_2308_09097/LaplacianMaps.lean) shows that on $K_2$ with weight $-1$,
     $c(G_+) = 2$ and $c(G) = 1$, yet $n_+(D - A) = 0 < 2 - 1$, whereas $n_+(A - D) = 1$.
     `bronski_inertia_bounds` proves the bounds for $A - D$, and
     `bronski_inertia_bounds_combinatorial` proves the dual bounds (with $G_+$ and $G_-$
     interchanged) for $D - A$.

3. **Transposed edge types in Example 4.13, component $f_4$ (`arXiv:2308.09097`, lines 550–564, component $f_4$ at line 559)**
   - **Printed statement**: Line 559 writes
     $f_4(x) = \kappa + \theta(x_4 - x_2) + \theta(x_4 - x_3) + \phi(x_4 - x_5)$, while lines 558
     and 560 write $f_3(x) = \ell + \phi(x_3 - x_2) + \phi(x_3 - x_4)$ and
     $f_5(x) = \kappa + \theta(x_5 - x_1) + \theta(x_5 - x_4) + \phi(x_5 - x_6)$.
   - **Note**: In the printed formula for $f_4$, edge $\{3, 4\}$ carries coupling $\theta$
     while $\{4, 5\}$ carries $\phi$, violating bidirected edge-type symmetry against $f_3$
     ($\phi$ on $\{3, 4\}$) and $f_5$ ($\theta$ on $\{4, 5\}$).
   - **Counterexample and formalization**: `example413_printed_not_isLaplacianMap` in
     [AdditiveNetworks.lean](Papers/arxiv_2308_09097/AdditiveNetworks.lean) proves that for odd $C^1$ functions
     $\theta(t) = t$ and $\phi(t) = 2t$, the printed map `example413Printed` has $(3, 4)$ Jacobian
     entry $-2$ and $(4, 3)$ entry $-1$ at $0$, so it is not a Laplacian map. Swapping the two
     terms to $f_4(x) = \kappa + \theta(x_4 - x_2) + \theta(x_4 - x_5) + \phi(x_4 - x_3)$ yields
     `example413Map`, proved in `isLaplacianMap_and_hasAdditiveStructure_example413Map` and
     `isLaplacianNetwork_example413Map` to be an admissible additive Laplacian network for all odd
     $C^1$ couplings $\theta, \phi$.

4. **Section 5.2 Kuramoto $G_6$ tuple length and Table 1 component counts (`arXiv:2308.09097`, lines 673, 720, 724)**
   - **Printed statements**:
     - Line 673 writes a 7-tuple $(0, \frac{4\pi}{3}, \frac{2\pi}{3}, 0, \frac{4\pi}{3}, \frac{2\pi}{3}, 0)$
       for the twisted equilibrium in $\mathbb{R}^6$; Table 1 row 8 (line 732) writes the intended
       6-tuple $(0, \frac{4\pi}{3}, \frac{2\pi}{3}, 0, \frac{4\pi}{3}, \frac{2\pi}{3})$.
     - Table 1 row 4a (line 720) lists $c(G_+) = 2$ for both families
       $(0, \pi, \alpha, 0, \pi, -\alpha)$ and $(0, \pi, \alpha, 0, \pi, \alpha + \pi)$
       ($\alpha \ne 0, \pi, \pm \frac{\pi}{2}$).
     - Table 1 row 4c (line 724) lists $c(G_-) = 2$ for $(0, \pi, \pi, 0, \pi, 0)$.
   - **Discrepancies**:
     - In row 4a, $(0, \pi, \alpha, 0, \pi, \alpha + \pi)$ indeed has $(c(G_+), c(G_-), c(G)) = (2, 1, 1)$,
       whereas $(0, \pi, \alpha, 0, \pi, -\alpha)$ has positive weights matching on $\{0, 3\}$ only
       when $\cos \alpha < 0$ (leaving $\{0\}, \{3\}, \{1, 2, 4, 5\}$) and on $\{1, 4\}$ only when
       $\cos \alpha > 0$ (leaving $\{1\}, \{4\}, \{0, 2, 3, 5\}$), so $c(G_+) = 3$ and $2 \le n_+ \le 5$.
     - In row 4c, $(0, \pi, \pi, 0, \pi, 0)$ has negative-weight edges forming a connected
       bipartite subgraph between $\{0, 3, 5\}$ and $\{1, 2, 4\}$, so $c(G_-) = 1$ rather than $2$,
       giving $1 \le n_+ \le 5$. Neither refinement alters linear instability ($n_+ \ge 1$).
   - **Counterexample and formalization**:
     - `kuramotoG6_eq_zero_on_pattern1_iff` ([KuramotoG6.lean](Papers/arxiv_2308_09097/KuramotoG6.lean)) classifies all
       modulo-$2\pi$ equilibria in $\mathrm{Fix}\langle(14)\rangle$ on 6-tuples including both
       6-tuple twisted branches.
     - `table1_row4a_erratum_counterexample` ([KuramotoG6Instability.lean](Papers/arxiv_2308_09097/KuramotoG6Instability.lean))
       proves at $\alpha = \pi / 3$ that `kuramotoG6 ![0, π, π/3, 0, π, -π/3] = 0` with
       $c(G_+) \ne 2$, while `table1_row4a` proves the sharp counts for both families.
     - `table1_row4c_erratum_counterexample` ([KuramotoG6Instability.lean](Papers/arxiv_2308_09097/KuramotoG6Instability.lean))
       proves `kuramotoG6 ![0, π, π, 0, π, 0] = 0` with $c(G_-) \ne 2$, while `table1_row4c` and
       `table1_all_unstable` prove the sharp counts and $n_+ \ge 1$.

5. **Section 5.3 $\mathrm{Aut}(\tilde{G}_6)$ group structure and equation coefficient (`arXiv:2308.09097`, lines 742 and 777)**
   - **Printed statements**:
     - Line 742 writes $\mathrm{Aut}(\tilde{G}_6) = \mathbb{Z}_2^1 \times \mathbb{Z}_2^2 \times \mathbb{Z}_3$
       with $\mathbb{Z}_2^1 = \langle (15)(24) \rangle$, $\mathbb{Z}_2^2 = \langle (12)(36)(45) \rangle$,
       and $\mathbb{Z}_3 = \langle (156)(234) \rangle$.
     - Line 777 writes $-2c + \sin(a - c) = 0$ for the equilibrium equation $\dot{x}_6 = 0$ at
       $(0, a, b, a, 0, c)$.
   - **Discrepancies**:
     - The three listed subgroups generate $\mathrm{Aut}(\tilde{G}_6)$ of order $12$, and the two
       involutions commute and are non-conjugate, but $(15)(24)$ inverts $(156)(234)$ rather than
       commuting with it, so $\mathrm{Aut}(\tilde{G}_6) \cong D_6 \cong S_3 \times \mathbb{Z}_2$ is
       non-abelian (the direct-product factor $\mathbb{Z}_2$ is generated by the central
       involution $(14)(25)(36) = (15)(24)(12)(36)(45)$).
     - From line 753, $\dot{x}_6 = \sin(x_2 - x_6) + \sin(x_4 - x_6) + x_1 + x_5 - 2x_6$ evaluated
       at $(0, a, b, a, 0, c)$ gives $-2c + 2\sin(a - c) = 0$, matching line 780 ($a = c + \arcsin c$).
   - **Counterexample and formalization**:
     - `tildeTau1_mul_tildeRho_ne_comm` and `tildeTau1_conj_tildeRho` in
       [TwoCouplingsG6.lean](Papers/arxiv_2308_09097/TwoCouplingsG6.lean) witness non-commutativity of $(15)(24)$ and
       $(156)(234)$, while `card_autSubgroup_tildeG6Network`, `autSubgroup_tildeG6Network_eq_closure`,
       `mem_autSubgroup_tildeG6Network_iff_ringNetwork`, and `tildeCenter_mul_comm_of_mem_autSubgroup`
       prove $\mathrm{Aut}(\tilde{G}_6) \cong \mathrm{Aut}(C_6) = D_6$ of order $12$.
     - `tildeG6Field_eq_zero_on_fix_tau1_iff` proves the exact equilibrium classification from the
       amended equation $-2c + 2\sin(a - c) = 0$.

## Source & Attribution

- **Title**: *Synchrony patterns in Laplacian networks*
- **Author(s)**: Tiago Amorim, Miriam Manoel
- **Copyright**: Copyright © 2024 Tiago Amorim, Miriam Manoel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09097 (`arXiv:2308.09097v3`); DOI: https://doi.org/10.1007/s40687-024-00428-z; Research in the Mathematical Sciences
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Content

Every formalizable definition, proposition, lemma, theorem, corollary, and worked example in
`Laplacian_network.tex` is formalized under standard Lean axioms,
including:

- **Coupled cell networks and synchrony subspaces (Sections 2–3.0)**: directed loopless networks,
  input sets and bijections, homogeneous and regular networks, admissible maps, polydiagonal
  subspaces, balanced relations, and the Stewart–Golubitsky–Török equivalence between
  balancedness, robust polysynchrony, and invariance under all class adjacency matrices.
- **Invariant polydiagonals and symmetry vs. synchrony (Sections 3.1–3.2)**: total-synchrony
  Jacobian structure (`αI + βA`), generic equivalence of invariant polydiagonals and synchrony
  subspaces (with zero-coupling-derivative counterexample on the 4-cell ring), non-exoticity of
  regular rings (`n ≥ 3`) and `G_n` (`5 ≤ n ≤ 9` and `n = 11`, plus an explicit exotic witness on
  `G_{10}`), and the `G_6` coupling-derivative identity `β = 1`.
- **Signed graph Laplacian inertia and Laplacian maps (Sections 4.1–4.2)**: disconnected
  Bronski–DeVille inertia bounds for `n_+`, `n_-`, and `n_0`, Laplacian maps `LS(ℝ^n)`,
  difference-coordinate factorization, general algebraic form of `LS(ℝ^{m+1})`, linear
  isomorphism `LS(ℝ^{m+1}) ≃ (C^2(ℝ^m) ⧸ ℝ) × ℝ`, coordinate-sum constancy, and gradient
  characterization.
- **Additive Laplacian networks (Section 4.3)**: characterization via odd edge-class couplings
  and input-class drifts, negative-gradient representation with even `C^2` edge potentials, a
  3-cell path sharpness witness, and the six-cell nonhomogeneous two-color network example.
- **Limit sets and total synchrony stability (Sections 5.0–5.1)**: `α`- and `ω`-limit sets of
  Laplacian maps consist of equilibria, maximal open hypercylinder flow invariance, and Lyapunov
  asymptotic stability of the total synchrony subspace on connected homogeneous networks.
- **Kuramoto network on `G_6` (Section 5.2)**: octahedral automorphism group `Aut(G_6)` of order
  `48`, Diagram `(5.4)` synchrony lattice, complete modulo-`2π` critical-point classifications on
  `Fix⟨(14)⟩` and `Fix⟨(12)(45)⟩`, explicit disconnected Jacobian calculation at
  `(0, 0, π/2, π, π, 3π/2)`, Table 1 signed-component inertia bounds, and universal linear
  instability (`n_+ ≥ 1`) across Table 1 representatives.
- **Two-coupling homogeneous network $\tilde{G}_6$ (Section 5.3)**: `12`-element dihedral symmetry
  group `Aut(tildeG6) ≅ D_6`, non-exoticity, fixed-point inclusion lattice, exact classification
  of critical points on all three maximal branches, and full nonlinear Lyapunov stability (even
  `k`) versus nonlinear instability (odd `k`) of `(0, kπ, kπ, kπ, 0, 0)`.

In `Papers/arxiv_2308_09097/Synchrony.lean`, `not_isExotic_gnNetwork` covers `5 ≤ n ≤ 9` and
`n = 11` cleanly via the ring polynomial identities (`m ∈ {13, 21, 34, 89}`), and Section 5.2–5.3
results that have printed discrepancies in the source text are paired with compiling Lean
counterexamples and amended statements documented in `## Formalization Notes`.

## Section-to-Module Mapping

| Source Section | Main Formalized Declarations | Lean Module |
|:--- |:--- |:--- |
| Sections 2, 3.0 | `CoupledCellNetwork`, `IsHomogeneous`, `IsRegular`, `IsAdmissible`, `IsBalanced`, `IsSynchronySubspace`, `isBalanced_iff_isRobustlyPolysynchronous` | [Defs.lean](Papers/arxiv_2308_09097/Defs.lean) |
| Sections 3.1, 3.2 | `isSynchronySubspace_of_mapsTo_of_syncCouplingDeriv_ne_zero`, `not_isExotic_ringNetwork`, `not_isExotic_gnNetwork`, `exists_isExotic_gnNetwork_ten` | [Synchrony.lean](Papers/arxiv_2308_09097/Synchrony.lean) |
| Sections 4.1, 4.2 | `bronski_inertia_bounds`, `IsLaplacianMap`, `exists_comp_diffCoords_of_sum_fderiv_eq_zero`, `isLaplacianMap_iff_exists_contDiff_two`, `laplacianMapLinearEquiv`, `isLaplacianMap_iff_exists_gradient` | [LaplacianMaps.lean](Papers/arxiv_2308_09097/LaplacianMaps.lean) |
| Section 4.3 | `CoupledCellNetwork.HasAdditiveStructure`, `isLaplacianMap_and_hasAdditiveStructure_iff`, `isLaplacianMap_and_hasAdditiveStructure_iff_neg_gradient`, `example413Map` | [AdditiveNetworks.lean](Papers/arxiv_2308_09097/AdditiveNetworks.lean) |
| Sections 5.0, 5.1 | `eq_zero_of_mem_omegaLimitSet_of_isLaplacianMap`, `eq_zero_of_mem_alphaLimitSet_of_isLaplacianMap`, `isForwardInvariant_syncHypercylinder`, `isSetAsympStableOn_totalSyncSet` | [TotalSynchrony.lean](Papers/arxiv_2308_09097/TotalSynchrony.lean) |
| Section 5.2 (Part 1) | `kuramotoG6`, `isLaplacianNetwork_kuramotoG6`, `card_autSubgroup_gnNetwork_six`, `kuramotoG6_eq_zero_on_pattern1_iff`, `kuramotoG6_eq_zero_on_pattern3_iff` | [KuramotoG6.lean](Papers/arxiv_2308_09097/KuramotoG6.lean) |
| Section 5.2 (Part 2) | `kuramotoG6_disconnected_example`, `table1_row2`–`table1_row8`, `table1_all_unstable` | [KuramotoG6Instability.lean](Papers/arxiv_2308_09097/KuramotoG6Instability.lean) |
| Section 5.3 | `tildeG6Network`, `tildeG6Field`, `not_isExotic_tildeG6Network`, `tildeG6Field_eq_zero_mem_fix_tau1_iff`, `isSetAsympStableOn_tildeG6Cylinder_tildeG6EquilibriumLine`, `not_isSetLyapunovStableOn_univ_tildeG6EquilibriumLine_of_odd` | [TwoCouplingsG6.lean](Papers/arxiv_2308_09097/TwoCouplingsG6.lean) |
| Umbrella export | Imports all eight modules in `Papers.arxiv_2308_09097` | [Papers/arxiv_2308_09097/](Papers/arxiv_2308_09097/) |
