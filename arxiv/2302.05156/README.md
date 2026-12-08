# Port-Hamiltonian Descriptor Systems Are Relative Generically Controllable and Stabilizable

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Achim Ilchmann, Jonas Kirchhoff, and Manuel Schaller,
*Port-Hamiltonian descriptor systems are relative generically controllable and stabilizable*,
`arXiv:2302.05156v2` (DOI `10.1007/s00498-024-00392-7`).

Every compiled definition, lemma, proposition, theorem, and corollary in Sections 1–5 of
`arXiv:2302.05156v2` is formalized and proved with zero `sorry`s under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`), with four verified source statement discrepancies
repaired and paired with concrete standard-Lean-axioms counterexamples in [Formalization Notes](#formalization-notes)
(Section 6 consists solely of outlook remarks on future rank-constrained reference sets
$\Sigma_{\ell,n,m}^{H,\leq r}$ and $\Sigma_{\ell,n,m}^{dH,\leq r}$).

## Source & Attribution

- **Title**: *Port-Hamiltonian descriptor systems are relative generically controllable and stabilizable*
- **Author(s)**: Achim Ilchmann, Jonas Kirchhoff, Manuel Schaller
- **Copyright**: Copyright © 2024 Achim Ilchmann, Jonas Kirchhoff, Manuel Schaller (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.05156 (`arXiv:2302.05156v2`); DOI: https://doi.org/10.1007/s00498-024-00392-7; Mathematics of Control, Signals, and Systems
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Mathematical Content

* **Port-Hamiltonian descriptor systems and DAE solution behaviours** (`SystemDefs.lean`,
  `Defs.lean`, `DAEReduction.lean`):
  * Canonical real-algebra embedding `rclikeToComplex : 𝕜 →ₐ[ℝ] ℂ` for `[RCLike 𝕜]`, block
    matrices `blockCols2`/`blockCols3`, Hautus and rational pencils `daePencilComplex`,
    `daePencilPoly`, `daePencilRatFunc`, and kernel basis matrices `IsKernelBasisMatrix`.
  * Conservative (`sigmaH`), semi-dissipative (`sigmaSDH`), and strictly dissipative (`sigmaDH`)
    port-Hamiltonian matrix tuple reference sets (`eq:Sigma-H`, `eq:Sigma-sdH`, `eq:Sigma-dH`).
  * Locally integrable weak solution behaviour `daeBehavior` (`𝔅_{[E, A, B]}`), the five
    controllability predicates (`IsFreelyInitializable`, `IsImpulseControllable`,
    `IsBehaviourallyControllable`, `IsCompletelyControllable`, `IsStronglyControllable`), and the
    three stabilizability predicates (`IsCompletelyStabilizable`, `IsStronglyStabilizable`,
    `IsBehaviourallyStabilizable`).
* **Algebraic rank criteria for DAE controllability and stabilizability** (`DAEControllability.lean`,
  `DAEStabilizability.lean`):
  * Full proof of Proposition 2.1 (`Def-Prop:Contr`) over `[RCLike 𝕜]` via Kalman/SVD normal-form
    reductions, ODE Hautus/Gramian steering, and recursive state reduction, plus the port-Hamiltonian
    intersection identities (`eq:Hcontr`, `eq:dHcontr`).
  * Full proof of Proposition 2.2 (`Prop:Stab`) over `[RCLike 𝕜]` via Hurwitz-Lyapunov / algebraic
    Riccati stabilization, `eLpNorm`-tail bounds, and impulse/behavioural reductions.
* **Genericity, relative genericity, and Sylvester resultant criteria** (`GenericityDefs.lean`,
  `Genericity.lean`, `MinorsResultant.lean`):
  * Topological, measure-theoretic, Zariski, Wonham, coordinate-free `IsRelGenericVS`, and complex
    genericity notions; Hilbert-basis correspondence (`lem:Zariski_und_ideale`), convex reference-set
    criteria (`lem:convex_reference_sets`), and properties of relative genericity
    (`prop:properties_rel_gen`, `lem:rel_open_reference_set`).
  * Matrix order-`d` minor rank tests (`lem:important_property`), multivariate polynomiality of
    minors (`lem:minors_are_polynomials`, `IsRealPolyMap`), and Sylvester resultant root criteria
    (`Def:Resultant`, `eq:properties_p_polynomials`).
* **Matrix pairs, pencil genericity, and Proposition 3.11** (`HamiltonianPairs.lean`,
  `PencilGenericity.lean`, `BlockMatrixGenericity.lean`):
  * Openness and relative genericity of definite matrices (`lem:definite_is_generic`), unitary SVD
    block decompositions of `Eᴴ * Q = Qᴴ * E` (`lem:How_do_feasible_perturbations_look_like`),
    and full-rank / positive-definite genericity for symmetric pairs (Lemmas 3.7–3.10).
  * Hilbert-basis Zariski openness of the Sylvester coprime pencil locus (`pencilCoprimeOpenSet`),
    SVD port-Hamiltonian witnesses, all ten parts `(a)`–`(j)` of Proposition 3.11
    (`lem:main_result_1`), and unconstrained `DAETuple` rank-genericity counterparts.
* **Main controllability and stabilizability theorems** (`ControllabilityMain.lean`,
  `StabilizabilityMain.lean`):
  * **Theorem 4.1 (`thm:main_corollary`)**: `isRelGenericVS_controllableSetH_iff`,
    `isRelGenericVS_controllableSetSDH_iff`, `isRelGenericVS_controllableSetDH_iff`, and exact
    complement equivalences `*_compl_iff` across all five controllability concepts.
  * **Theorem 5.1 (`thm:stab`)**: `isRelGenericVS_stabilizableSetH_iff`,
    `isRelGenericVS_stabilizableSetSDH_iff`, `isRelGenericVS_stabilizableSetDH_iff`, explicit open
    unstable-eigenvalue neighborhood construction when `ℓ = n + m` via continuity of polynomial
    roots (`exists_open_nhds_daePencilComplex_rank_lt_openRHP`), and `ℓ > n + m` complement
    theorems `isRelGenericVS_stabilizableSet*_compl_of_gt`.
  * **Unconstrained genericity & repaired Corollaries 4.2 and 5.2** (`[IlchKirc21]` Theorems 2.3 and
    3.3, `Cor:contr-DAE-pH`, `Cor:stab-DAE-pH`): `isGenericVS_controllableSet_iff`,
    `isGenericVS_stabilizableSet_iff`, `cor42_controllability_equiv_{H,SDH,DH}`, and
    `cor52_stabilizability_equiv_{H,SDH,DH}`.
  * **Concrete non-vacuity witnesses**: `controllableSets_nonempty_111`,
    `stabilizableSets_nonempty_111`, and `concrete_dissipative_ph_111_mem_sets` showing
    `(1, 0, 1, 1, 1) ∈ sigmaDH 𝕜 1 1 1` simultaneously satisfies every controllability and
    stabilizability concept.

## Formalization Notes

Four discrepancies in the literal statements of `arXiv:2302.05156v2` were identified, disproved
under standard Lean axioms on genuine carriers, and repaired with full downstream proofs (see
[Formalization Notes](#formalization-notes) for full TeX line citations and details):

1. **Proposition 2.10(g)** (`prop:properties_rel_gen` (g), line 603): literal forward implication
   refuted on `V = S₁ = (-1, 1) ⊂ ℝ` (`exists_isOpen_nonempty_isRelGeneric_not_isGeneric`);
   repaired by `IsGeneric.isRelGeneric_of_isOpen`, `isRelGeneric_iff_isGeneric_union_compl_of_isOpen`,
   and `isRelGeneric_iff_isGeneric_of_isZariskiOpen`.
2. **Lemma 3.6** (`eq:proof3`, line 849): literal unstarred `T E^* Q T` refuted by a `3 × 3`
   rational rank-`2` counterexample (`exists_counterexample_eq_proof3_unstarred`); repaired by
   `exists_unitary_svd_symmPair` using `T^* E^* Q T` (`eq:proof8`).
3. **Proposition 3.11(g)** (`lem:main_result_1` (g), line 1102): literal `min {ℓ, 2n + m}` bound
   over `ℝ(x)` is empty whenever `n > 0` and `n + m < ℓ` (`prop311SetG_literal_empty`,
   `not_isRelGenericVS_prop311SetG_literal`); repaired by `prop311SetG` and
   `isRelGenericVS_prop311SetG_sigma{SDH,DH}` with bound `min ℓ (n + m)` over `RatFunc 𝕜`.
4. **Corollaries 4.2 and 5.2** (`Cor:contr-DAE-pH`, lines 1781–1783; `Cor:stab-DAE-pH`,
   lines 1946–1948): literal prose swaps "generically" and "relative generically in `Σ_{ℓ,n,m}^H`";
   disproved under standard Lean axioms (`not_isGenericVS_controllableSet{H,SDH,DH}`,
   `exists_counterexample_cor42_literal`, `not_isGenericVS_stabilizableSet{H,SDH,DH}`,
   `exists_counterexample_cor52_literal`) and repaired by `cor42_controllability_equiv_{H,SDH,DH}`
   and `cor52_stabilizability_equiv_{H,SDH,DH}`.

All compiled definitions, lemmas, propositions, theorems, and corollaries in
*Port-Hamiltonian descriptor systems are relative generically controllable and stabilizable*
(`arXiv:2302.05156v2`, `Ilchmann-Kirchhoff-Schaller-rel-gen-2023-02-10-for_arxiv.tex`) are formalized
and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with four
verified source discrepancies repaired and accompanied by explicit standard-Lean-axioms
counterexamples below, together with three minor generality/notation clarifications.

---

### 1. Proposition 2.10(g) (`prop:properties_rel_gen`, line 603)

* **Source statement** (`Ilchmann-Kirchhoff-Schaller-rel-gen-2023-02-10-for_arxiv.tex:603`,
  `arXiv:2302.05156v2`, citing Ilchmann–Kirchhoff 2022, Proposition 2.3):
  > "If $V$ is open, then $S_1$ is relative generic in $V$ if, and only if, $S_1$ is generic."
* **Discrepancy**: The forward implication fails for proper non-empty Euclidean-open reference sets
  $V \subsetneq \mathbb{R}^n$. Taking $n = 1$ and $V = S_1 = (-1, 1) \subsetneq \mathbb{R}$, $V$ is
  Euclidean-open and non-empty, and $S_1$ is relative generic in $V$ (witnessed by
  $\mathbb{V} = \emptyset$, since $\mathbb{V}^c \cap V = V$ is dense in $V$). However,
  $S_1^c = (-\infty, -1] \cup [1, \infty)$ contains the open interval $(1, 2)$ and cannot be
  contained in any proper algebraic subset of $\mathbb{R}$, so $S_1$ is not Wonham-generic in
  $\mathbb{R}$.
* **Counterexample** (`Papers/arxiv_2302_05156/Genericity.lean`):
  * `Papers.arxiv_2302_05156.exists_isOpen_nonempty_isRelGeneric_not_isGeneric`
* **Repairs** (`Papers/arxiv_2302_05156/Genericity.lean`):
  * Backward implication for every Euclidean-open $V$:
    `Papers.arxiv_2302_05156.IsGeneric.isRelGeneric_of_isOpen`
  * Exact characterization for non-empty Euclidean-open $V$ ($S_1$ is relative generic in $V$ iff
    $S_1 \cup V^c$ is Wonham-generic in $\mathbb{R}^n$):
    `Papers.arxiv_2302_05156.isRelGeneric_iff_isGeneric_union_compl_of_isOpen`
  * Exact equivalence for non-empty Zariski-open $V$:
    `Papers.arxiv_2302_05156.isRelGeneric_iff_isGeneric_of_isZariskiOpen`
* **Note on Lemma 2.11** (`lem:rel_open_reference_set`, lines 609–611): The paper itself notes that
  the converse of Lemma 2.11 fails in general; an explicit witness on $V = B(0, 1) \cup (\mathbb{R}
  \times \{0\}) \subseteq \mathbb{R}^2$ is formalized in
  `Papers.arxiv_2302_05156.exists_relOpen_isRelGeneric_not_isRelGeneric` (`Genericity.lean`), and
  failure without relative openness is recorded in `exists_subset_not_isRelGeneric_without_relOpen`.

---

### 2. Lemma 3.6 (`lem:How_do_feasible_perturbations_look_like`, `eq:proof3`, lines 848–853)

* **Source statement** (`Ilchmann-Kirchhoff-Schaller-rel-gen-2023-02-10-for_arxiv.tex:848-853`,
  `arXiv:2302.05156v2`):
  Display `eq:proof3` states
  $$T E^* Q T = \begin{bmatrix} \Sigma_k \widetilde{Q} & 0_{k \times (n - k)} \\ 0_{(\ell - k) \times k} & 0_{(\ell - k) \times (n - k)} \end{bmatrix}$$
  (also printing $\Sigma_K$ for $\Sigma_k$ at lines 850 and 860).
* **Discrepancy**: $E^* Q \in \mathbb{K}^{n \times n}$ is an $n \times n$ matrix, so its bottom
  blocks have $n - k$ rows rather than $\ell - k$ rows, and the unitary congruence identity proved
  in `eq:proof8` (line 879) has $T^*$ on the left: $T^* E^* Q T = (PET)^* (PQT)$. With unstarred
  $T$ on the left, the identity can fail even when $E = Q$ is real rational of rank $2$.
* **Counterexample** (`Papers/arxiv_2302_05156/HamiltonianPairs.lean`):
  * `Papers.arxiv_2302_05156.exists_counterexample_eq_proof3_unstarred` exhibits an explicit
    rational $3 \times 3$ matrix $E = Q$ of rank $2$ with $E^* Q = Q^* E \ge 0$ such that
    $T E^* Q T \neq \mathrm{diag}(\Sigma_2 \widetilde{Q}, 0)$ for *all* orthogonal SVD pairs
    $(P, T)$ and all $\sigma, \widetilde{Q}$.
* **Repair** (`Papers/arxiv_2302_05156/HamiltonianPairs.lean`):
  * `Papers.arxiv_2302_05156.exists_unitary_svd_symmPair` proves the corrected statement with
    $T^* (E^* Q) T$ and $(n - k) \times k$ / $(n - k) \times (n - k)$ zero bottom blocks, and
    `conjTranspose_mul_eq_iff_mem_feasiblePerturbationSubspace` establishes the subspace
    characterization used in all downstream proofs.

---

### 3. Proposition 3.11(g) (`lem:main_result_1`, line 1102)

* **Source statement** (`Ilchmann-Kirchhoff-Schaller-rel-gen-2023-02-10-for_arxiv.tex:1102`,
  `arXiv:2302.05156v2`):
  $$S_{(g)} := \left\{ (E, J, R, Q, B) \,\middle\vert\, \operatorname{rk}_{\mathbb{R}(x)}[x E - (J - R) Q, B] = \min\{\ell, 2n + m\} \right\}.$$
* **Discrepancy**: The pencil $[x E - (J - R) Q, B]$ is an $\ell \times (n + m)$ matrix over
  $\mathbb{K}(x)$ (writing $\mathbb{R}(x)$ and $2n + m$ for $n + m$). Whenever $0 < n$ and
  $n + m < \ell$ (for example $(\ell, n, m) = (3, 1, 1)$), every $\ell \times (n + m)$ matrix has
  rank at most $n + m < \min\{\ell, 2n + m\}$, so the literal set $S_{(g)}$ is empty and hence
  not relative generic in $\Sigma_{\ell,n,m}^{sdH}$ or $\Sigma_{\ell,n,m}^{dH}$.
* **Counterexamples** (`Papers/arxiv_2302_05156/BlockMatrixGenericity.lean`):
  * `Papers.arxiv_2302_05156.prop311SetGLiteral`
  * `Papers.arxiv_2302_05156.prop311SetG_literal_empty`
  * `Papers.arxiv_2302_05156.not_isRelGenericVS_prop311SetG_literal`
* **Repairs** (`Papers/arxiv_2302_05156/BlockMatrixGenericity.lean`):
  * `Papers.arxiv_2302_05156.prop311SetG` uses the intended rank bound $\min\{\ell, n + m\}$ over
    `RatFunc 𝕜` (matching $S_{(c)}$ in part (c)), and
    `isRelGenericVS_prop311SetG_sigmaSDH`, `isRelGenericVS_prop311SetG_sigmaDH` prove relative
    genericity in $\Sigma_{\ell,n,m}^{sdH}$ and $\Sigma_{\ell,n,m}^{dH}$, supporting all downstream
    behavioural controllability and stabilizability theorems.

---

### 4. Corollaries 4.2 and 5.2 (`Cor:contr-DAE-pH`, lines 1779–1786; `Cor:stab-DAE-pH`, lines 1944–1951)

* **Source statements** (`Ilchmann-Kirchhoff-Schaller-rel-gen-2023-02-10-for_arxiv.tex:1779-1786`
  and `1944-1951`, `arXiv:2302.05156v2`):
  * Corollary 4.2 literally writes:
    > "Then the port-Hamiltonian descriptor systems (1) are generically controllable if, and only
    > if, the unconstrained descriptor systems (2) are relative generically controllable in
    > $\Sigma_{\ell,n,m}^H$"
  * Corollary 5.2 literally writes the analogous swapped equivalence for stabilizability (and notes
    the unswapped direction in the introductory sentences at lines 1773–1775 and 1937–1942; the
    proofs combine `[IlchKirc21]` Theorems 2.3/3.3 with Theorems 4.1/5.1).
* **Discrepancy**: For every $\ell > 0$, port-Hamiltonian tuples satisfy $J = -J^*$, which forces
  $\operatorname{Re}(J_{11}) = 0$. Consequently `sigmaH`, `sigmaSDH`, and `sigmaDH` lie inside a
  proper real-linear hyperplane of ambient parameter space and are never Wonham-generic
  (`IsGenericVS`). Hence `controllableSet{H,SDH,DH}` and `stabilizableSet{H,SDH,DH}` are never
  generically controllable/stabilizable in ambient parameter space for any $\ell > 0$, even when
  both relative generic controllability/stabilizability in $\Sigma_{\ell,n,m}^H$ and generic
  controllability/stabilizability of unconstrained DAEs hold (e.g. at $(\ell, n, m) = (1, 1, 1)$).
* **Disproofs** (`ControllabilityMain.lean`, `StabilizabilityMain.lean`):
  * `Papers.arxiv_2302_05156.not_isGenericVS_sigmaH`,
    `Papers.arxiv_2302_05156.not_isGenericVS_sigmaSDH`
  * `Papers.arxiv_2302_05156.not_isGenericVS_controllableSetH`,
    `Papers.arxiv_2302_05156.not_isGenericVS_controllableSetSDH`,
    `Papers.arxiv_2302_05156.not_isGenericVS_controllableSetDH`,
    `Papers.arxiv_2302_05156.exists_counterexample_cor42_literal`
  * `Papers.arxiv_2302_05156.not_isGenericVS_stabilizableSetH`,
    `Papers.arxiv_2302_05156.not_isGenericVS_stabilizableSetSDH`,
    `Papers.arxiv_2302_05156.not_isGenericVS_stabilizableSetDH`,
    `Papers.arxiv_2302_05156.exists_counterexample_cor52_literal`
* **Repairs** (`ControllabilityMain.lean`, `StabilizabilityMain.lean`):
  * `Papers.arxiv_2302_05156.cor42_controllability_equiv_H`,
    `cor42_controllability_equiv_SDH`, `cor42_controllability_equiv_DH`
  * `Papers.arxiv_2302_05156.cor52_stabilizability_equiv_H`,
    `cor52_stabilizability_equiv_SDH`, `cor52_stabilizability_equiv_DH`
  (Each equates Wonham genericity of unconstrained DAE systems in `DAETuple` with relative
  genericity of port-Hamiltonian systems in `sigmaH`, `sigmaSDH`, and `sigmaDH`.)

---

### 5. Additional Generality and Formalization Notes (Non-Breaking)

1. **Proposition 2.2 field notation (`Prop:Stab`, lines 460–481)**: The source writes
   $x^0 \in \mathbb{R}^n$, $\operatorname{rk}_{\mathbb{R}}$, and $\operatorname{rk}_{\mathbb{R}(x)}$
   despite declaring $\mathbb{K} \in \{\mathbb{R}, \mathbb{C}\}$; the formalization handles general
   `[RCLike 𝕜]` uniformly (`Fin n → 𝕜`, `𝕜`-rank, and `RatFunc 𝕜`-rank) in `Defs.lean` and
   `DAEStabilizability.lean`.
2. **Theorem 5.1 coverage (`thm:stab`, lines 1806–1817, 1932)**: The theorem display states parts
   (i)–(iii) for $\Sigma_{\ell,n,m}^H$ and $\Sigma_{\ell,n,m}^{sdH}$, and complements for $H$ and
   $dH$ when $\ell > n + m$ (treating $\Sigma_{\ell,n,m}^{dH}$ in the proof at line 1932);
   `StabilizabilityMain.lean` establishes the full `iff` characterizations and $\ell > n + m$
   complements across all three classes (`sigmaH`, `sigmaSDH`, `sigmaDH`).
3. **Trajectory evaluation conventions (`Def-Prop:Contr`, `Prop:Stab`)**: Locally integrable
   trajectories $(x, u) \in \mathfrak{B}_{[E, A, B]}$ prescribe pointwise values $x(0) = x^0$ and
   $x(T) = x^T$ together with `ContinuousAt` hypotheses at those instants, and measure asymptotic
   essential suprema via `MeasureTheory.eLpNorm` at `⊤` over `Set.Ici t` in `ℝ≥0∞`.

## Module Inventory

* [Papers/arxiv_2302_05156/](Papers/arxiv_2302_05156/) — root export module importing all 13
  submodules.
* [GenericityDefs.lean](Papers/arxiv_2302_05156/GenericityDefs.lean) — genericity, relative genericity, and minor definitions.
* [Genericity.lean](Papers/arxiv_2302_05156/Genericity.lean) — algebraic, topological, measure, and convex genericity
  properties plus `prop:properties_rel_gen` (g) and `lem:rel_open_reference_set` counterexamples.
* [SystemDefs.lean](Papers/arxiv_2302_05156/SystemDefs.lean) — `rclikeToComplex`, DAE pencils, `sigmaSDH`/`sigmaDH`/`sigmaH`,
  and `daeBehavior`.
* [Defs.lean](Papers/arxiv_2302_05156/Defs.lean) — DAE controllability and stabilizability concepts and system subsets.
* [MinorsResultant.lean](Papers/arxiv_2302_05156/MinorsResultant.lean) — rank-minor criteria, minor polynomiality,
  Sylvester resultants, and `IsRealPolyMap`.
* [HamiltonianPairs.lean](Papers/arxiv_2302_05156/HamiltonianPairs.lean) — Lemmas 3.5–3.10 and `eq:proof3` counterexample.
* [PencilGenericity.lean](Papers/arxiv_2302_05156/PencilGenericity.lean) — Sylvester Zariski-open locus and SVD
  port-Hamiltonian witnesses.
* [BlockMatrixGenericity.lean](Papers/arxiv_2302_05156/BlockMatrixGenericity.lean) — Proposition 3.11 `(a)`–`(j)`,
  `S_{(g)}` counterexample, and unconstrained rank genericity.
* [DAEReduction.lean](Papers/arxiv_2302_05156/DAEReduction.lean) — normal forms, rank invariants, and trajectory gluing.
* [DAEControllability.lean](Papers/arxiv_2302_05156/DAEControllability.lean) — Proposition 2.1 (`Def-Prop:Contr`) and
  `eq:Hcontr` / `eq:dHcontr`.
* [DAEStabilizability.lean](Papers/arxiv_2302_05156/DAEStabilizability.lean) — Proposition 2.2 (`Prop:Stab`).
* [ControllabilityMain.lean](Papers/arxiv_2302_05156/ControllabilityMain.lean) — Theorem 4.1 (`thm:main_corollary`),
  unconstrained genericity, repaired Corollary 4.2, and disproofs.
* [StabilizabilityMain.lean](Papers/arxiv_2302_05156/StabilizabilityMain.lean) — Theorem 5.1 (`thm:stab`), unconstrained
  genericity, repaired Corollary 5.2, disproofs, and explicit `(1, 1, 1)` non-vacuity witnesses.
* [Formalization Notes](#formalization-notes) — detailed source statement discrepancies, TeX line
  citations, counterexamples, and repairs.
