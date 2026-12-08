# Formalization of `arXiv:2303.03045v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Title:** Ground states and Gibbs measures of Ising model with competing interactions and an external field on a Cayley tree  
**Authors:** M. M. Rahmatullaev, M. A. Rasulova, and J. N. Asqarov  
**Source:** `arXiv:2303.03045v1` (pinned to `arxiv_metadata.json`, submitted 2023-03-06; DOI: `10.1007/s10955-023-03129-z`; compiled source at `main.tex`)

## Source & Attribution

- **Title**: *Ground states and Gibbs measures of Ising model with competing interactions and an external field on a Cayley tree*
- **Author(s)**: M. M. Rahmatullaev, M. A. Rasulova, J. N Asqarov
- **Copyright**: Copyright © 2023 M. M. Rahmatullaev, M. A. Rasulova, J. N Asqarov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.03045 (`arXiv:2303.03045v1`); DOI: https://doi.org/10.1007/s10955-023-03129-z; arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Mathematical Scope

This directory contains a complete, `sorry`-free Lean 4 formalization in `namespace Papers.arxiv_2303_03045` of all compiled mathematical definitions, lemmas, and theorems in `main.tex` (`arXiv:2303.03045v1`, Sections 1–5: Definitions 1–9, Equations (1)–(4) and (6)–(24), Lemmas 1–6, and Theorems 1–7). Every declaration is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, and `Quot.sound`), without external megatheorems or open-conjecture hypotheses.

The Cayley tree $\Gamma^k$ of order $k \ge 1$ is realized concretely on the free product of $k + 1$ involutions $G_k = *_{i=0}^k (\mathbb{Z}/2\mathbb{Z})$ (`Group.InvolutionFreeProduct`), with infinite-volume Gibbs measures on `CayleyGroup 2 → Bool` constructed as weak-$*$ cluster points of finite-volume $+1$-boundary and $-1$-boundary Boltzmann distributions satisfying Dobrushin–Lanford–Ruelle (DLR) compatibility (`IsVolDLRCompatible`). Section 5 includes four statement-level repairs accompanied by compiling counterexamples on genuine carriers (see [Formalization Notes](#formalization-notes)).

## Section-to-Module Mapping

| Source Section | Content Covered | Lean Module(s) |
| :--- | :--- | :--- |
| Section 1 (`main.tex` 88–187) | Cayley tree $\Gamma^k$, group $G_k$, balls $V_n$, spheres $W_n$, predecessor $x_\downarrow$, parity subgroups $H_A$, periodicity (Defs 1–3), Hamiltonians (1)–(2) | [`Defs.lean`](Papers/arxiv_2303_03045/Defs.lean) |
| Section 2 (`main.tex` 188–340) | Unit-ball energy (3)–(4), Lemma 1, ground states (Def 4), parameter regions $A_{\pm,m}$ (6), Theorems 1–3 | [`Defs.lean`](Papers/arxiv_2303_03045/Defs.lean), [`GroundStates.lean`](Papers/arxiv_2303_03045/GroundStates.lean) |
| Section 3 (`main.tex` 342–476) | $G_k^{(2)}$-periodic external field (9)–(11), Lemma 2, Def 5, regions $A_{\pm,m}^{(j)}$ (14), Theorems 4 a)–b) and 5 | [`Defs.lean`](Papers/arxiv_2303_03045/Defs.lean), [`PeriodicExternalField.lean`](Papers/arxiv_2303_03045/PeriodicExternalField.lean) |
| Section 4 (`main.tex` 478–513) | Improper balls and boundary $\partial(\sigma)$ (Def 6), Peierls condition (Def 7), gap $\lambda_0$ (17), Theorem 6 | [`PeierlsCondition.lean`](Papers/arxiv_2303_03045/PeierlsCondition.lean) |
| Section 5 (`main.tex` 514–565) | Conditional Hamiltonian (18), boundary sets $\partial_i^\pm(\sigma_n)$, subcontours, vertex-edge boundary $\partial_{\mathrm{edge}}$, Defs 8–9 | [`PeierlsCondition.lean`](Papers/arxiv_2303_03045/PeierlsCondition.lean), [`Subcontours.lean`](Papers/arxiv_2303_03045/Subcontours.lean) |
| Section 5 (`main.tex` 565–579, 599–606) | Contour configurations, spin–contour bijection, $\mathrm{imp}_i^\varepsilon\gamma$, $|\gamma|$, contour erasure $\chi_\gamma$, $G(M) \simeq \Gamma^k$ | [`Contours.lean`](Papers/arxiv_2303_03045/Contours.lean) |
| Section 5 (`main.tex` 580–584) | Spanning tree bound and DFS contour counting (Lemma 3, Eq. (19)): $N_r(x) \le 2(4e)^{2r}$ | [`ContourCounting.lean`](Papers/arxiv_2303_03045/ContourCounting.lean) |
| Section 5 (`main.tex` 585–626) | Repaired Lemma 4 (Eq. (20)), Repaired Lemma 6, Lemma 5 (Eqs. (22)–(24)), genuine-carrier errata witnesses | [`ContourBounds.lean`](Papers/arxiv_2303_03045/ContourBounds.lean) |
| Section 5 (`main.tex` 627–633) | Finite-volume Gibbs specifications, Feller property, Peierls probability estimate, Theorem 7 I & II, distinct $+1$-phase and $-1$-phase Gibbs measures across $\mathrm{int}\,A_{+,0}$ and $\mathrm{int}\,A_{-,0}$ | [`GibbsMeasures.lean`](Papers/arxiv_2303_03045/GibbsMeasures.lean) |

## Key Formalized Results

* **Constant-field ground states (`GroundStates.lean`)**: `constFieldBallEnergy_eq_energyLevel` (Lemma 1), `theorem1_const_field`, `theorem2_weakly_periodic_groundStates`, `theorem3_groundState_iff_transInvariant`, and `exists_groundState_constField_witnesses`.
* **Periodic-field ground states (`PeriodicExternalField.lean`)**: `altFieldBallEnergy_eq_altFieldEnergyLevel` (Lemma 2), `theorem4a_altField_groundState`, `theorem4b_altField_groundState`, `exists_altFieldGroundState_four_witnesses`, and `theorem5_no_transInvariant_altField_groundState`.
* **Peierls condition (`PeierlsCondition.lean`)**: `theorem6_peierls_condition_general`, `theorem6_peierls_condition`, and `exists_peierlsCondition_intended_domain_witness`.
* **Contour bijection and counting (`Contours.lean`, `ContourCounting.lean`)**: `spinToContourConfigEquiv`, `unitBallGraphIso`, `lemma3_ncard_contourSetAtVertex_le`, `lemma3_ncard_contourSetAtBall_le`, and `lemma3_contour_counting`.
* **Contour energy bounds and Peierls estimate (`ContourBounds.lean`)**: `finiteVolPlusHam_eq_contour_rep`, `card_boundaryPlusBalls_eq_add_imp`, `card_boundaryMinusBalls_eq_add_imp_of_pos`, `card_boundaryMinusBalls_zero_ge`, and `lemma5_peierls_contourProb_le`.
* **Gibbs measures (`GibbsMeasures.lean`)**: `isingVolKernel`, `isingFinVolMeasure_isVolDLRCompatible_of_subset`, `plusBallProbMeasure_real_spin_false_le`, `theorem7_part1_of_peierls_beta`, `theorem7_part2_of_peierls_beta`, `theorem7_gibbs_existence`, and `exists_theorem7_intended_domain_witness` (witnessing distinct $+1$-phase and $-1$-phase Gibbs measures across $\mathrm{int}\,A_{+,0}$ and $\mathrm{int}\,A_{-,0}$).

## Source Notes

* All paper-specific declarations live in `namespace Papers.arxiv_2303_03045`, exported via the root entry point [`Papers/arxiv_2303_03045/`](Papers/arxiv_2303_03045/).
* Four statement discrepancies in Section 5 of `main.tex`—edge boundaries for isolated negative spins, interior disjointness in contour configurations, the baseline ball domain in Lemma 4, and the quantifier domain and $i = 0$ equality in Lemma 6—are repaired and paired with compiling counterexamples in [Formalization Notes](#formalization-notes) and [`ContourBounds.lean`](Papers/arxiv_2303_03045/ContourBounds.lean).

## Formalization Notes

Source inspected: M. M. Rahmatullaev, M. A. Rasulova, and J. N. Asqarov, *"Ground states and Gibbs measures of Ising model with competing interactions and an external field on a Cayley tree"* (`arXiv:2303.03045v1`, pinned to `arxiv_metadata.json`, submitted 2023-03-06; DOI `10.1007/s10955-023-03129-z`, compiled source `main.tex`).

Four statement discrepancies in Section 5 of `main.tex` are recorded below, together with compiling Lean 4 counterexamples on genuine carriers (`CayleyGroup 2`) and the corresponding repaired statements.

---

### 1. Edge-Neighborhood Subcontour Operator for Isolated Vertices (`main.tex`, Section 5, line 553)

**Source formulation (`main.tex`, lines 546–554):**  
For a connected component $K = G_r^n = (V_{n,r}^-, L_{n,r}^-)$ of the negative-spin induced subgraph $G^n$, the subcontour operator is written as
$$D_{\mathrm{edge}}(K) = \{l_1 \in L \setminus E(K) : \exists l_2 \in E(K) \text{ such that } \langle l_1, l_2 \rangle_1\},$$
where $\langle l_1, l_2 \rangle_1$ means $l_1, l_2$ share exactly one vertex.

**Discrepancy:**  
When a connected component $G_r^n$ consists of a single isolated negative spin ($|V_{n,r}^-| = 1$, $V_{n,r}^- = \{t\}$), its induced edge set $E(G_r^n)$ is empty. Consequently $D_{\mathrm{edge}}(G_r^n) = \emptyset$, so distinct singleton configurations (for example $\{1\}$ vs. $\{a_0 a_1\}$) collapse to the same empty set of edges, invalidating reconstruction of $\sigma_n$ from $\tau(\sigma_n)$ and Lemma 3's contour counting.

**Compiling counterexample:**  
`Papers.arxiv_2303_03045.erratum_rawEdgeNeighborhood_singleton` in [`ContourBounds.lean`](Papers/arxiv_2303_03045/ContourBounds.lean) proves on `CayleyGroup 2` that `{1} ≠ {cayleyGen 2 0 * cayleyGen 2 1}` yet
`rawEdgeNeighborhood 2 {1} = rawEdgeNeighborhood 2 {cayleyGen 2 0 * cayleyGen 2 1} = ∅`, while the vertex-edge boundary `edgeBoundary` distinguishes them and has cardinality `3`.

**Repaired formulation:**  
In [`Subcontours.lean`](Papers/arxiv_2303_03045/Subcontours.lean), subcontours are defined via the vertex-edge boundary
`edgeBoundary k S = {e ∈ E(Γ^k) : |e ∩ S| = 1}`. Theorem `edgeBoundary_eq_rawEdgeNeighborhood_of_connected` proves that `edgeBoundary k S = rawEdgeNeighborhood k S` whenever `S` is induced-connected with `2 ≤ S.card`, and `edgeBoundary_injective` proves injectivity of `edgeBoundary k` on all finite vertex sets for $k \ge 1$.

---

### 2. Omitted Interior-Disjointness Condition for Contour Configurations (`main.tex`, Section 5, lines 571–576)

**Source formulation (`main.tex`, lines 571–576):**  
A collection of contours $\tau = \{\gamma_r\}_{r=1}^m$ is defined to be a *configuration of contours* if:
- (i) every contour $\gamma \in \tau$ lies inside $V_{n+1}$, and
- (ii) for every two contours $\gamma_1, \gamma_2 \in \tau$, $\mathrm{dist}(\gamma_1, \gamma_2) > 2$.

The source states that any such collection $\tau$ corresponds bijectively to a spin configuration via $\sigma_n(x) = -1$ for $x \in \bigcup_{r=1}^m \mathrm{Int}\,\gamma_r$ and $+1$ otherwise.

**Discrepancy:**  
Conditions (i) and (ii) alone permit nested contours $\gamma_1, \gamma_2$ with $\mathrm{Int}\,\gamma_1 \subsetneq \mathrm{Int}\,\gamma_2$ whose supports lie at distance greater than $2$. In that situation, $\sigma_\tau(x) = -1$ on all of $\mathrm{Int}\,\gamma_2$, so the contour collection $\tau(\sigma_\tau)$ generated by $\sigma_\tau$ equals $\{\gamma_2\} \ne \{\gamma_1, \gamma_2\}$, breaking the reverse direction of the spin–contour bijection.

**Compiling counterexample:**  
`Papers.arxiv_2303_03045.erratum_nested_contour_collapse` in [`ContourBounds.lean`](Papers/arxiv_2303_03045/ContourBounds.lean) constructs on `CayleyGroup 2` ($n = 4$) the two contours $\gamma_1 = \{\partial_{\mathrm{edge}} V_0\}$ and $\gamma_2 = \{\partial_{\mathrm{edge}} V_4\}$ and proves that $\gamma_1 \ne \gamma_2$, both satisfy `IsContour`, both have supports inside $V_5$, and $\mathrm{dist}(\mathrm{supp}\,\gamma_1, \mathrm{supp}\,\gamma_2) > 2$, yet `configContours 2 4 (contourToSpinConfig 2 _ {γ₁, γ₂}) ≠ {γ₁, γ₂}`.

**Repaired formulation:**  
In [`Contours.lean`](Papers/arxiv_2303_03045/Contours.lean), `IsContourConfig` pairs (i) and (ii) with pairwise disjointness of interiors `Disjoint (contourInt k hk γ₁) (contourInt k hk γ₂)` for distinct $\gamma_1, \gamma_2 \in \tau$. This property holds automatically for every spin-generated contour collection (`configContours_isContourConfig`) and yields the exact bijection `spinToContourConfigEquiv`.

---

### 3. Baseline Ball Set $|M_{n+2}|$ vs. $|M_n|$ in Lemma 4 (`main.tex`, Section 5, lines 587–590, Eq. (20))

**Source formulation (`main.tex`, lines 518, 533, 587–590, Eq. (20)–(21)):**  
Equation (18) defines $H_n(\sigma_n) \equiv H_{V_n}(\sigma_n \mid \omega_{V'_n}=+1) = \sum_{b \in M_n} U(\sigma_{n,b})$, where $M_n = \{b \in M : b \cap V_n \neq \emptyset\}$, while Lemma 4 states:
$$H_n(\sigma_n) = \sum_{i=1}^{k+1} (U_{+,i} - U_{+,0})|\partial_i^+| + \sum_{i=0}^{k+1} (U_{-,i} - U_{+,0})|\partial_i^-| + |M_{n+2}| \cdot U_{+,0}.$$

**Discrepancy:**  
Every ball $b \in M_{n+2} \setminus M_n$ is disjoint from $V_n$, hence satisfies $\sigma_{n,b} \equiv +1$ and has energy $U_{+,0}$ (so $\partial_i^+ \subseteq M_n$ for $i \ge 1$ and $\partial_i^- \subseteq M_n$ for all $i$). Summing $U(\sigma_{n,b})$ over $M_n$ therefore gives baseline $|M_n| \cdot U_{+,0}$ rather than $|M_{n+2}| \cdot U_{+,0}$. Because $\chi_\gamma$ acts in the same volume $V_n$, the baseline cancels in $H_n(\sigma_n) - H_n(\chi_\gamma(\sigma_n))$ for Lemma 5.

**Compiling counterexample:**  
`Papers.arxiv_2303_03045.erratum_lemma4_counterexample` in [`ContourBounds.lean`](Papers/arxiv_2303_03045/ContourBounds.lean) instantiates `k = 2`, `n = 0`, $(J_1, J_2, \alpha) = (-2, -1, -1) \in \mathrm{int}\, A_{+,0}$, and $\sigma_0 \equiv +1$, showing that `finiteVolPlusHam 2 0 (-2) (-1) (-1) (fun _ ↦ true)` differs from the Eq. (20) expression with `(ballDomain 2 (cayleyBall 2 2)).card`.

**Repaired formulation:**  
`Papers.arxiv_2303_03045.finiteVolPlusHam_eq_contour_rep` in [`ContourBounds.lean`](Papers/arxiv_2303_03045/ContourBounds.lean) proves Eq. (20) with exact baseline `((ballDomain k (cayleyBall k n)).card : ℝ) * energyLevel k J₁ J₂ α true 0`.

---

### 4. Quantifier Domain and $i = 0$ Equality in Lemma 6 (`main.tex`, Section 5, lines 608–610)

**Source formulation (`main.tex`, lines 608–610):**  
Lemma 6 states: *"For any $\sigma_n \in \Omega_{V_n}$ we have $|\partial_i^+(\sigma_n)| = |\partial_i^+(\chi_\gamma(\sigma_n))| + |\gamma_i^+|$ ($i = 1, \dots, k+1$) and $|\partial_i^-(\sigma_n)| = |\partial_i^-(\chi_\gamma(\sigma_n))| + |\gamma_i^-|$ ($i = 0, \dots, k+1$)."*

**Discrepancies:**  
1. **(4a) Restriction to $\sigma_n \in \Omega_\gamma$:** As stated, the identity quantifies over all $\sigma_n \in \Omega_{V_n}$ rather than $\sigma_n \in \Omega_\gamma$ (configurations containing $\gamma$). If $\gamma \notin \tau(\sigma_n)$—for example $\sigma_n \equiv +1$ and $\gamma = \{\partial_{\mathrm{edge}}\{1\}\}$—then $\chi_\gamma(\sigma_n) = \sigma_n$, so $|\partial_1^+(\sigma_n)| = |\partial_1^+(\chi_\gamma(\sigma_n))| = 0$ whereas $|\gamma_1^+| = 3$. (Note that Eq. (22) and the proof of Lemma 5 already work on $\Omega_\gamma$, where the intended statement is applied.)
2. **(4b) Inequality for $\partial_0^-$ even on $\Omega_\gamma$:** Even when $\sigma_n \in \Omega_\gamma$, any unit ball $b \in \partial_0^-(\sigma_n)$ whose center lies strictly inside $\mathrm{Int}\,\gamma$ at distance $\ge 2$ from $\mathrm{supp}\,\gamma$ (i.e., $b \notin M_{V(\mathrm{supp}\,\gamma)}$) is absent from $\mathrm{imp}_0^-\gamma$ yet is turned into a $+1$-ball by $\chi_\gamma$. Thus $|\partial_0^-(\sigma_n)| = |\partial_0^-(\chi_\gamma(\sigma_n))| + |\gamma_0^-| + |\partial_0^{\mathrm{int},-}(\sigma_n, \gamma)| \ge |\partial_0^-(\chi_\gamma(\sigma_n))| + |\gamma_0^-|$, with strict inequality whenever $\mathrm{Int}\,\gamma$ contains such an interior $-$-ball. Since $U_{-,0} - U_{+,0} \ge \lambda_0 > 0$, this inequality suffices for Lemma 5.

**Compiling counterexamples:**  
* `Papers.arxiv_2303_03045.erratum_lemma6_outside_omega_counterexample` in [`ContourBounds.lean`](Papers/arxiv_2303_03045/ContourBounds.lean): for `k = 2`, `n = 2`, $\sigma_2 \equiv +1$, and $\gamma = \{\partial_{\mathrm{edge}}\{1\}\}$, proves `(boundaryPlusBalls 2 2 (fun _ ↦ true) 1).card ≠ (boundaryPlusBalls 2 2 (contourErase 2 _ γ (fun _ ↦ true)) 1).card + (impPlusBalls 2 _ γ 1).card`.
* `Papers.arxiv_2303_03045.erratum_lemma6_in_omega_counterexample` in [`ContourBounds.lean`](Papers/arxiv_2303_03045/ContourBounds.lean): for `k = 2`, `n = 2`, $\gamma = \{\partial_{\mathrm{edge}} V_2\}$, and $\sigma_2 = \sigma_\gamma \in \Omega_\gamma$, proves `γ ∈ configContours 2 2 σ₂` and `(boundaryMinusBalls 2 2 (contourErase 2 _ γ σ₂) 0).card + (impMinusBalls 2 _ γ 0).card < (boundaryMinusBalls 2 2 σ₂ 0).card`.

**Repaired formulations:**  
In [`ContourBounds.lean`](Papers/arxiv_2303_03045/ContourBounds.lean), assuming $\sigma_n \in \Omega_\gamma$:
* `card_boundaryPlusBalls_eq_add_imp` ($i \ge 1$): exact equality $|\partial_i^+(\sigma_n)| = |\partial_i^+(\chi_\gamma(\sigma_n))| + |\gamma_i^+|$.
* `card_boundaryMinusBalls_eq_add_imp_of_pos` ($i \ge 1$): exact equality $|\partial_i^-(\sigma_n)| = |\partial_i^-(\chi_\gamma(\sigma_n))| + |\gamma_i^-|$.
* `card_boundaryMinusBalls_zero_eq_add_imp_add_interior` and `card_boundaryMinusBalls_zero_ge` ($i = 0$): exact decomposition with `interiorMinusZeroBalls` and the lower bound $|\partial_0^-(\chi_\gamma(\sigma_n))| + |\gamma_0^-| \le |\partial_0^-(\sigma_n)|$, used to prove `finiteVolPlusHam_sub_contourErase_ge` and `lemma5_peierls_contourProb_le`.
