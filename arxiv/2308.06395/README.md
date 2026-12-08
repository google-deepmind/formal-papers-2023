# On ideals in quantales, II (`arXiv:2308.06395v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source analyzed: `main.tex` (`arXiv:2308.06395v1`, staged source
dated `2023-08-11`; published in *Applied General Topology*, 26(1), 2025, pp. 483–499). All
counterexamples below are formalized inside `namespace Papers.arxiv_2308_06395` on genuine
integral commutative quantales
(`[CommMonoid Q] [CompleteLattice Q] [IsQuantale Q] [MultiplicativeLattice.IsIntegral Q]`)
satisfying all standing hypotheses of the paper and compile in [`Errata.lean`](Papers/arxiv_2308_06395/Errata.lean)
(plus [`Topology.lean`](Papers/arxiv_2308_06395/Topology.lean) and [`Connectedness.lean`](Papers/arxiv_2308_06395/Connectedness.lean)).

---

### 1. Hull-kernel criterion (Section 3, Theorem 3.1, `main.tex:185–191`)

- **Compiled statement**: The collection $\mathcal{B}_{\Sigma_\mathcal{Q}} = \{X^\uparrow \mid X \subseteq \mathcal{I}_\mathcal{Q}\}$ induces a closed-set topology on $\Sigma_\mathcal{Q}$ (with $(-)^{\uparrow}$ acting as a Kuratowski closure operator on $\mathcal{P}(\Sigma_\mathcal{Q})$) if and only if every ideal $S \in \Sigma_\mathcal{Q}$ satisfies property (3.2), i.e. $S$ is strongly irreducible ($I \wedge J \preccurlyeq S \implies I \preccurlyeq S \text{ or } J \preccurlyeq S$).
- **Note**: The backward implication holds unconditionally (`isKuratowskiClosureOp_subsetUpArrow_of_forall_isStronglyIrred` and `isClosedBasis_subbasicCloseds_of_forall_isStronglyIrred` in `Topology.lean`). However, the forward implication does not hold as stated: the closure operator on $\mathcal{P}(\Sigma_\mathcal{Q})$ only applies $(-)^{\uparrow}$ to subsets of $\Sigma_\mathcal{Q}$, whereas property (3.2) tests binary unions of arbitrary ideal sets $X, Y \subseteq \mathcal{I}_\mathcal{Q}$. Even when $\Sigma_\mathcal{Q}$ consists of proper ideals, contains all maximal ideals, and makes $\mathcal{B}_{\Sigma_\mathcal{Q}}$ coincide with the closed sets of a topology (with $(-)^{\uparrow}$ Kuratowski on $\mathcal{P}(\Sigma_\mathcal{Q})$), $\Sigma_\mathcal{Q}$ can contain a non-strongly-irreducible ideal.
- **Counterexamples**:
  - `exists_integral_maxSubset_kuratowski_not_stronglyIrred` (`Errata.lean`): on `MultiplicativeLattice.OfFrame FiveDiamondTop` (a 5-element finite distributive frame `bot < left, right < mid < top`), $\Sigma_\mathcal{Q} = \{\bot, {\downarrow}\mathrm{mid}\}$ consists of proper ideals, contains the unique maximal ideal ${\downarrow}\mathrm{mid}$, gives a nontrivial quantale space, makes `subsetUpArrow` a Kuratowski closure operator and `subbasicCloseds` a closed basis, yet $\bot \in \Sigma_\mathcal{Q}$ is not strongly irreducible (${\downarrow}\mathrm{left} \wedge {\downarrow}\mathrm{right} = \bot$).
  - `exists_integral_isKuratowskiClosureOp_not_forall_isStronglyIrred` (`Topology.lean`): on `MultiplicativeLattice.OfFrame (Bool × Bool)`, $\Sigma_\mathcal{Q} = \{\bot\}$ has the same property.
- **Formalized statement**: `forall_isStronglyIrred_iff_upArrow_union` (`Topology.lean`):
  $(\forall S \in \Sigma_\mathcal{Q},\; \mathrm{IsStronglyIrred}(S)) \iff \forall X, Y \subseteq \mathcal{I}_\mathcal{Q},\; (X \cup Y)^{\uparrow} = X^{\uparrow} \cup Y^{\uparrow}$.

---

### 2. $T_1$ characterization (Section 5, Theorem 5.4, `main.tex:376–378`)

- **Compiled statement**: A quantale space $\Sigma_\mathcal{Q}$ is $T_1$ if and only if $\mathrm{Max}_\mathcal{Q} \subseteq \Sigma_\mathcal{Q}$. (The proof on `main.tex:380–383` instead argues for $\Sigma_\mathcal{Q} \subseteq \mathrm{Max}_\mathcal{Q}$.)
- **Note**: Neither $\mathrm{Max}_\mathcal{Q} \subseteq \Sigma_\mathcal{Q}$ nor $\Sigma_\mathcal{Q} \subseteq \mathrm{Max}_\mathcal{Q}$ is equivalent to $T_1$. A space containing $\mathrm{Max}_\mathcal{Q}$ together with a strictly smaller ideal fails $T_1$, while a $T_1$ space need not contain all maximal ideals and need not consist of maximal ideals.
- **Counterexamples**:
  - Failure of $\mathrm{Max}_\mathcal{Q} \subseteq \Sigma_\mathcal{Q} \implies T_1$: `t1_backward_counterexample_chainThreeNil` (`Errata.lean`, re-using `Separation.lean`) on `ChainThreeNil` with $\Sigma_\mathcal{Q} = \mathcal{I}^+_\mathcal{Q}$ ($\bot < {\downarrow}\mathrm{mid}$, so $\Sigma_\mathcal{Q}$ is nontrivial and contains $\mathrm{Max}_\mathcal{Q}$ yet fails `T1Space`).
  - Failure of $T_1 \implies \mathrm{Max}_\mathcal{Q} \subseteq \Sigma_\mathcal{Q}$: `t1_forward_counterexample_fin3Bool` (`Errata.lean`) on `MultiplicativeLattice.OfFrame (Fin 3 → Bool)`, taking two of the three maximal ideals ($M_0, M_1$); the space is nontrivial and `T1Space`, yet omits $M_2 \in \mathrm{Max}_\mathcal{Q}$.
  - Failure of $T_1 \implies \Sigma_\mathcal{Q} \subseteq \mathrm{Max}_\mathcal{Q}$: `t1_proof_converse_counterexample_fin3Bool` (`Errata.lean`) on `MultiplicativeLattice.OfFrame (Fin 3 → Bool)`, taking the two incomparable non-maximal proper principal ideals generated by singleton indicators at `0` and `1`; the space is nontrivial and `T1Space`, yet neither point is maximal.
- **Formalized statement**: `t1Space_iff_forall_le_eq` (`Separation.lean`), characterizing `T1Space (QuantaleSpace 𝒮)` by $\Sigma_\mathcal{Q}$ being an antichain under ideal inclusion ($\forall I, J \in \Sigma_\mathcal{Q},\; I \le J \implies I = J$), together with the sufficient condition `t1Space_of_subset_maximal` ($\Sigma_\mathcal{Q} \subseteq \mathrm{Max}_\mathcal{Q} \implies T_1$).

---

### 3. Sobriety criterion (Section 5, Theorem 5.5 and eq. (5.1), `main.tex:387–394`)

- **Compiled statement**: A quantale space $\Sigma_\mathcal{Q}$ is sober if and only if
  $\bigwedge_{I \preccurlyeq J,\, J \in \Sigma_\mathcal{Q}} J^{\uparrow} \preccurlyeq I^{\uparrow}$ (5.1)
  for every nonempty irreducible subbasic closed subset $I^{\uparrow}$ of $\Sigma_\mathcal{Q}$.
- **Note**: Whenever $I^{\uparrow}$ is nonempty (witnessed by some $J_0 \in \Sigma_\mathcal{Q}$ with $I \le J_0$), every $K$ belonging to $\bigcap_{I \le J,\, J \in \Sigma_\mathcal{Q}} J^{\uparrow}$ lies in $J_0^{\uparrow} \subseteq I^{\uparrow}$. Hence (5.1) holds identically for every quantale space and cannot distinguish sober spaces from non-sober spaces. (The proof on `main.tex:399–400` instead uses membership of the ideal infimum $\bigwedge \{J \in \Sigma_\mathcal{Q} \mid I \le J\}$ in $\Sigma_\mathcal{Q}$.)
- **Counterexamples**:
  - `sInter_upArrow_upper_subset` (`Errata.lean`): proves unconditionally for any `[SemilatticeSup Q] [OrderBot Q]`, any `𝒮`, and any `I` with `(upArrow 𝒮 {I}).Nonempty` that the intersection (5.1) is always contained in `upArrow 𝒮 {I}`.
  - `sobriety_condition_tautology_counterexample_set_nat` (`Errata.lean`): over the integral commutative quantale `MultiplicativeLattice.OfFrame (Set ℕ)`, the descending chain $\Sigma_\mathcal{Q} = \{{\downarrow}[n + 1, \infty) \mid n \in \mathbb{N}\}$ consists of proper ideals, yields a nontrivial quantale space, and satisfies (5.1) for every nonempty irreducible $I^{\uparrow}$, yet fails `QuasiSober` (since $\bot^{\uparrow} = \Sigma_\mathcal{Q}$ is nonempty and irreducible while $\bigwedge \Sigma_\mathcal{Q} = \bot \notin \Sigma_\mathcal{Q}$).
- **Formalized statement**: `quasiSober_iff_forall_irred_sInf_mem` (`Separation.lean`): `QuasiSober (QuantaleSpace 𝒮)` holds if and only if `sInf {J : Order.Ideal Q | J ∈ 𝒮 ∧ I ≤ J} ∈ 𝒮` whenever `upArrow 𝒮 {I}` is nonempty and irreducible.

---

### 4. Quantale homomorphism axioms and contraction maps (Section 6, `main.tex:476–503`)

#### 4a. Omitted preservation of $\bot$ and $\top$ (`main.tex:476–489`)
- **Note**: Axioms (1)–(4) define a quantale homomorphism $\phi : \mathcal{Q} \to \mathcal{Q}'$ by preservation of order, $\vee$, $\wedge$, and multiplication, without requiring $\phi(\bot) = \bot'$ or $\phi(\top) = \top'$. Without $\bot$-preservation, $\phi^{-1}(J)$ can be empty (hence not an ideal); without $\top$-preservation, preimages of proper prime ideals need not be proper.
- **Counterexamples**:
  - `exists_mulLatticeHom_preimage_empty` (`Errata.lean`): `false ↦ 1, true ↦ 2` from `MultiplicativeLattice.OfFrame Bool` to `MultiplicativeLattice.OfFrame (Fin 3)` satisfies all axioms (1)–(4), yet its preimage of $\bot$ is $\emptyset$.
  - `exists_mulLatticeHom_map_bot_contraction_fails` (`Errata.lean`): `false ↦ 0, true ↦ 1` from `MultiplicativeLattice.OfFrame Bool` to `MultiplicativeLattice.OfFrame (Fin 3)` is injective, satisfies axioms (1)–(4), and preserves $\bot$, yet pulls back the proper prime ideal ${\downarrow}1$ to the improper ideal $\top$.
- **Formalization**: Formalize quantale homomorphisms via `IntegralHom` (`PaperLib.Algebra.Order.QuantaleIdeal`), extending `MultiplicativeLattice.MulLatticeHom` with `map_bot'` and `map_top'`.

#### 4b. Proposition 6.4(2) (`main.tex:499`)
- **Compiled statement**: Under contraction, if $\phi$ is surjective, then $\Sigma_{\mathcal{Q}'}$ is homeomorphic to the closed subspace $(\mathrm{Ker}\,\phi)^{\uparrow}$ of $\Sigma_\mathcal{Q}$.
- **Note**: Surjectivity of $\phi$ makes $\phi_*$ an injective topological embedding onto its range inside $(\mathrm{Ker}\,\phi)^{\uparrow}$, but neither $\mathrm{Im}\,\phi_* = (\mathrm{Ker}\,\phi)^{\uparrow}$ nor closedness of $\mathrm{Im}\,\phi_*$ holds in general, even on $\mathcal{I}^+$ or $\mathrm{Spec}$ and even when $\mathrm{Ker}\,\phi = \bot$.
- **Counterexamples**:
  - `fin4ToFin3_proper_not_homeomorph_upArrow_ker` and `fin4ToFin3_mulPrime_not_homeomorph_upArrow_ker` (`Errata.lean`), together with `fin4ToFin3_not_isClosedEmbedding_univ` (`Connectedness.lean`): for the surjective `IntegralHom` `fin4ToFin3 : OfFrame (Fin 4) → OfFrame (Fin 3)` (`0 ↦ 0, 1 ↦ 1, 2 ↦ 1, 3 ↦ 2`), $\mathrm{Ker}\,\phi = \bot$ and contraction holds for $\mathcal{I}^+$, $\mathrm{Spec}$, and $\mathcal{I}$, yet `QuantaleSpace 𝒮'` has 2 points while `upArrow 𝒮 {ker}` has 3 points (and on `Set.univ`, `Set.range comapSpace` is not even closed).
- **Amended statements**: `comapSpaceRangeHomeomorph` (homeomorphism onto `Set.range (comapSpace φ hφ)` for every surjective `φ`) and `comapSpaceUpArrowKerHomeomorph` / `comapSpaceUpArrowKerUnivHomeomorph` (homeomorphism onto `upArrow 𝒮 {φ.ker}` under ideal lifting / fiber saturation above `φ.ker`) in `Connectedness.lean`.

#### 4c. Proposition 6.4(3) (`main.tex:501`)
- **Compiled statement**: Under contraction, $\phi_*(\Sigma_{\mathcal{Q}'})$ is dense in $\Sigma_\mathcal{Q}$ if and only if $\mathrm{Ker}\,\phi \preccurlyeq \bigwedge_{I \in \Sigma_\mathcal{Q}} I$.
- **Note**: The forward implication holds unconditionally (`denseRange_comapSpace_implies`), but the backward implication requires $\phi_*(\Sigma_{\mathcal{Q}'})$ to have closure $(\mathrm{Ker}\,\phi)^{\uparrow}$, which fails if $\bot' \notin \Sigma_{\mathcal{Q}'}$ (note contraction allows $\Sigma_\mathcal{Q} \neq \Sigma_{\mathcal{Q}'}$, or $\Sigma_{\mathcal{Q}'} = \mathrm{Max}_{\mathcal{Q}'}$).
- **Counterexamples**:
  - `conmap_three_counterexample_chainThreeNil` (`Errata.lean`): `IntegralHom.id ChainThreeNil` from $\mathrm{Max}$ to $\mathcal{I}^+$ satisfies `ContractionMaps`, $\mathrm{Ker}\,\phi = \bot \le \bigwedge \mathcal{I}^+$, and nontriviality, yet does not have dense range.
  - `not_denseRange_of_bot_notMem_ofFrame_boolProd` (`Connectedness.lean`): `IntegralHom.id` on `MultiplicativeLattice.OfFrame (Bool × Bool)` from $\mathrm{Spec}$ to $\mathcal{I}^+$ similarly fails dense range.
- **Formalized statement**: `denseRange_comapSpace_iff_of_bot_mem` (`Connectedness.lean`), establishing the equivalence whenever `(⊥ : Order.Ideal Q') ∈ 𝒮'`, alongside `closure_image_comapSpace_upArrow_eq_of_mem` and `denseRange_comapSpace_proper_iff`.

---

### 5. Scope notes on sobriety and spectrality (Section 5, Corollary 5.6, Theorem 5.7, Lemma 5.8)

- **Corollary 5.6 (`Separation.lean`)**: Sobriety is formalized via `QuasiSober` together with the unconditional `T0Space` instance `QuantaleSpace.instT0Space` (Proposition 5.1). For strongly irreducible ideals, both the proper-ideal variant (`quasiSober_stronglyIrred_proper`) and the full-class variant (`quasiSober_stronglyIrred`) are proved alongside `quasiSober_proper` and `quasiSober_mulPrime` via `quasiSober_iff_forall_irred_sInf_mem`.
- **Theorem 5.7 and Lemma 5.8 (`Separation.lean`)**: Spectrality of $\mathcal{I}^+_\mathcal{Q}$ (`spectralSpace_proper`) is proved from spectrality of $\mathcal{I}_\mathcal{Q}$ (`spectralSpace_univ`, via Priestley's lower-topology spectrality theorem), the open embedding `isOpenEmbedding_proper_to_univ`, and quasi-compactness (`compactSpace_proper`). In Lemma 5.8 (`spectralSpace_of_isOpen_isCompact`), the redundant sobriety hypothesis of the prose statement is dropped because every open subspace of a spectral space is automatically sober.

## Source & Attribution

- **Title**: *On ideals in quantales, II* (metadata title: *Ideals in quantales, II*)
- **Author**: Amartya Goswami
- **Copyright**: Copyright © 2023 Amartya Goswami (retained under the Creative Commons Attribution
  4.0 International license)
- **Source**: <https://arxiv.org/abs/2308.06395> (`arXiv:2308.06395v1`, staged source dated
  `2023-08-11`; published in *Applied General Topology*, 26(1), 2025, pp. 483–499)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  <https://creativecommons.org/licenses/by/4.0/> (legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The original work and this formalization are provided "as is",
  without warranties of any kind (see Section 5 of CC BY 4.0 at
  <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2308_06395/`
  and `Papers/arxiv_2308_06395/*.lean`), along with `README.md`, is an
  AI-generated adaptation translating the mathematical definitions, theorems, and proofs of
  `main.tex` into Lean 4 and supplying sharp repaired statements and
  compiling counterexamples for the four statement discrepancies noted in `## Formalization Notes`.
  No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope & Foundations

All theorems are proved unconditionally in **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`). All paper-specific declarations live in
`namespace Papers.arxiv_2308_06395`. The formalization covers all definitions, theorems,
propositions, lemmas, and corollaries in Sections 2–6 of `main.tex`, built over:

- `PaperLib.Algebra.Order.QuantaleIdeal`: integral commutative quantales (`1 = ⊤`), ideal
  multiplication and generation (`Quantale.qmul`, `Quantale.qspan`), multiplicative spectrum
  classes (`Quantale.IsMulPrime`, `Quantale.IsMulPrimary`, `Quantale.IsMulRadical`,
  `Quantale.IsStronglyIrred`, `Quantale.IsIrred`, `Quantale.IsMinimalIdeal`,
  `Quantale.IsMinimalPrime`), zero divisors and regular ideals, the Jacobson radical, local
  quantales, finite generation and the ascending chain condition (`WellFoundedGT`), homomorphisms
  (`MultiplicativeLattice.MulLatticeHom`, `Quantale.IntegralHom`), and nontrivial witnesses
  (`Ideal ℤ`, `Quantale.ChainThreeNil`, `MultiplicativeLattice.OfFrame (Bool × Bool)`).
- `PaperLib.Topology.Order.LowerSpectral`: compact elements of ideal lattices of
  join-semilattices with bottom, Priestley's spectrality theorem for the lower topology on
  algebraic complete lattices (`Topology.IsLower.spectralSpace`), and sobriety and compactness
  results for the lower topology.

Routine domain preconditions left implicit in the prose (nonemptiness in Lemma 4.3
and `[Nontrivial Q]` for proper ideal classes in Corollary 6.3) are made
explicit. Four statements whose original wording admits counterexamples on integral commutative
quantales are paired with compiling counterexamples and repaired equivalences in
`## Formalization Notes`.

## Module Map

| Source Section | Lean Module | Key Topics & Declarations |
|:--- |:--- |:--- |
| Section 2 | `PaperLib.Algebra.Order.QuantaleIdeal` | Integral quantales, ideal ops, ideal classes, Jacobson radical, local quantales, ACC, homomorphisms |
| Section 3 | [`Topology.lean`](Papers/arxiv_2308_06395/Topology.lean) | `QuantaleSpace`, `upArrow`, `quantaleTopology`, lower-topology coincidence, Theorem 3.3, repaired Theorem 3.1 |
| Section 4 | [`Compactness.lean`](Papers/arxiv_2308_06395/Compactness.lean) | Theorem 4.1, Corollary 4.2 (7 classes), Lemma 4.3, Proposition 4.4, Proposition 4.6, Theorem 4.7 (Noetherian iff compactness), Proposition 4.8 |
| Section 5 | [`Separation.lean`](Papers/arxiv_2308_06395/Separation.lean) | Proposition 5.1, Lemma 5.2, Corollary 5.3, repaired Theorem 5.4 & Theorem 5.5, Corollary 5.6, Theorem 5.7, Lemma 5.8 |
| Section 6 | [`Connectedness.lean`](Papers/arxiv_2308_06395/Connectedness.lean) | Strong disconnectivity, Proposition 6.1, Theorem 6.2, Corollary 6.3, `ContractionMaps`, `comapSpace`, Proposition 6.4(1) & repaired (2)–(3) |
| Formalization notes counterexamples | [`Errata.lean`](Papers/arxiv_2308_06395/Errata.lean) | Compiling counterexamples on `FiveDiamondTop`, `ChainThreeNil`, `OfFrame (Fin 3 → Bool)`, `OfFrame (Set ℕ)`, `OfFrame (Fin 4 → Fin 3)` |
| Umbrella re-export | [`Papers/arxiv_2308_06395/`](Papers/arxiv_2308_06395/) | Public re-export of all paper modules |
