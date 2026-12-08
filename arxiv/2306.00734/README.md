# From Babel to Boole: The Logical Organization of Information Decompositions (`arXiv:2306.00734v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A complete Lean 4 formalization of Aaron J. Gutknecht, Abdullah Makkeh, and Michael Wibral,
*From Babel to Boole: The Logical Organization of Information Decompositions* (`arXiv:2306.00734v2`),
proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *From Babel to Boole: The Logical Organization of Information Decompositions*
- **Author(s)**: Aaron J. Gutknecht, Abdullah Makkeh, Michael Wibral
- **Copyright**: Copyright © 2023 Aaron J. Gutknecht, Abdullah Makkeh, Michael Wibral (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.00734 (`arXiv:2306.00734v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lattices, order isomorphisms, Möbius-inversion reconstructions, partner-measure
identities, logical classifications, boundary equations, semi-lattice counterexamples,
inclusion-exclusion formulas, and measure-theoretic comparisons in `arXiv:2306.00734v2` (Sections 2–6
and Appendix Section 7.1) are formalized and proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with zero extra axioms and zero `sorry`s. Minor notation slips
in the preprint are documented with compiling counterexamples and sharp repairs in
[Formalization Notes](#formalization-notes).

## Module Map

- [`Papers/arxiv_2306_00734/`](Papers/arxiv_2306_00734/): Root module exporting all six
  formalization components under `namespace Papers.arxiv_2306_00734`.
- [`Parthood.lean`](Papers/arxiv_2306_00734/Parthood.lean) (Section 2):
  - `ParthoodDist`: parthood distributions `f : Finset ι → Bool` (`f ∅ = false`, `f univ = true`,
    `Monotone f`) with accessibility order `f ≤ g ↔ ∀ a, g a = true → f a = true` and exact
    Dedekind counts `M(n) - 2` (`0, 1, 4, 18` for `n = 0, 1, 2, 3`).
  - `IsConsistentAtoms`, `redundancyOfSet`: PID consistency equation and implied Williams–Beer
    symmetry, superset invariance, and self-redundancy.
  - `RedundancyAntichain`, `redundancyOrderIso`: order isomorphism `(𝒜, ⪯) ≃o (ParthoodDist ι, ⊑)`
    and unique Möbius-inverted atom reconstruction `atomsOfRedundancy`.
- [`Synergy.lean`](Papers/arxiv_2306_00734/Synergy.lean) (Section 3):
  - `properSynergyOfSet`, `properSynergy_not_injective_fin3`: proper synergy, union condition, and
    explicit underdetermination witness for `n = 3`.
  - `weakSynergyOfSet`, `weakSynergy_self_iff_consistent`: weak synergy, subset invariance, and
    equivalence between self-synergy and the consistency equation under the mutual-information
    chain rule.
  - `SynergyAntichain`, `weakSynergyOrderIso`, `atomsOfWeakSynergy`: order isomorphism
    `(𝒮, ⪯') ≃o (ParthoodDist ι)ᵒᵈ`, unique Möbius-inverted atom reconstruction, and atom-index
    conversion formulas.
- [`LogicalScheme.lean`](Papers/arxiv_2306_00734/LogicalScheme.lean) (Section 4 & Appendix Section 7.1):
  - `IsPartnerMeasure`, `overlineAntichain`, `underlineAntichain`, `partnerAntichainEquiv`:
    partner-measure equivalence relation, mutual-inverse proof `overline (underline α) = α` and
    `underline (overline α) = α`, and verification of all 6 `n = 2` rows.
  - `ParthoodCondition`, `satisfiesCondition`, `measureOfCondition`: full 16-condition scheme
    classifying the 8 trivial conditions (with exact boundary cases) and proving all 4 partner
    identities and 4 complementarity laws.
  - `uniqueInfoCondition`, `underlineUniqueInfoCondition`: unique information and its partner.
- [`LatticesAndProperties.lean`](Papers/arxiv_2306_00734/LatticesAndProperties.lean) (Section 5):
  - Domain bijections `𝒜̲ = 𝒮`, `𝒮̄ = 𝒜`, `𝒜̄`, and `𝒮̲`, upwards Möbius inversions on `(𝒮, ⪰')`
    and `(𝒜, ⪰)`, and boundary evaluations on singleton and co-singleton families.
  - Complementarity, symmetry, invariance, and boundary evaluations of union information `I_∪`,
    `Ī_∪`, vulnerable information `I_vul`, and `I̲_vul`.
  - `alternating_sum_choose_eq_one` and `unionOfSet_eq_alternating_sum_redundancy`: inclusion-exclusion
    between union information and redundancy.
- [`BaseConceptInversion.lean`](Papers/arxiv_2306_00734/BaseConceptInversion.lean) (Sections 4–5):
  - `underlineUniqueInfoMeasure_eq_atom_synergy` (`I̲_unq(α) = Π(f̃_α)`) and domain-restricted
    partner-measure theorems on `𝒜, 𝒮, 𝒜̄, 𝒮̲`.
  - All four base-concept semi-lattices (`UnionSemiLattice`, `OverlineUnionSemiLattice`,
    `VulnerableSemiLattice`, `UnderlineVulnerableSemiLattice`) with `SemilatticeSup`, `OrderTop`,
    order isomorphisms, nesting monotonicity, and `Fin 2` non-lattice witnesses.
  - Existence and uniqueness of atom reconstruction for all six remaining base-concepts
    (`atomsOfUnderlineRedundancy`, `atomsOfOverlineWeakSynergy`, `atomsOfUnion`,
    `atomsOfOverlineUnion`, `atomsOfVulnerable`, `atomsOfUnderlineVulnerable`).
- [`PreviousApproaches.lean`](Papers/arxiv_2306_00734/PreviousApproaches.lean) (Section 6):
  - `synergisticDisclosure`, `modifiedSynergisticDisclosure`: Shannon-theoretic formalization of
    Rosas et al.'s synergistic disclosure `I_SD` over general stochastic Markov channels (with
    coupling universality) and modified synergistic disclosure `I_MSD`.
  - `modifiedSynergisticDisclosure_consistent`: proof that `I_MSD` induces consistent PID atoms.
  - `synergisticDisclosure_not_consistent_fin2`: explicit 2-bit AND-gate probability space showing
    `I_SD` violates self-synergy and PID consistency.
  - `gainLatticeOrderIso`, `lossLatticeOrderIso`: structural equivalence of Chicharro–Panzeri
    information gain and loss lattices.

## Formalization Notes

This file records minor mathematical typos and notation discrepancies identified in the compiled
source `main.tex` (`arXiv:2306.00734v2`) during formalization,
together with the exact Lean 4 repairs and compiling counterexamples.

1. **Subset vs. superset inequality in the definition of $\tilde{\alpha}_f$ (Section 3.2,
   Equation 23, `main.tex` line 240)**
   - *Source statement*: Equation (23) defines
     $\tilde{\alpha}_f = \{\mathbf{a} \mid f(\mathbf{a}=0) \ \& \ \neg \exists \mathbf{b}\subset \mathbf{a}\, f(\mathbf{b})=0\}$,
     whereas line 242 immediately states that $\tilde{\alpha}_f$ consists of the *maximal* sets
     $\mathbf{a}$ with $f(\mathbf{a}) = 0$.
   - *Discrepancy*: Because $f(\emptyset) = 0$ for every parthood distribution and $\emptyset \subset \mathbf{a}$
     for every nonempty $\mathbf{a}$, the condition $\neg \exists \mathbf{b} \subset \mathbf{a},\, f(\mathbf{b}) = 0$
     collapses to $\{\emptyset\}$ (`literalEq23ZeroSet_eq_singleton_empty`) and fails to invert
     `parthoodOfWeakSynergy` on `Fin 2` (`not_literalEq23_eq_maximalZeroAntichain_fin2` in
     [`Synergy.lean`](Papers/arxiv_2306_00734/Synergy.lean)).
   - *Formalization repair*: Defined `maximalZeroAntichainOfParthood` using maximality
     ($\forall \mathbf{b} \supset \mathbf{a},\, f(\mathbf{b}) = 1$; see
     `mem_maximalZeroAntichainOfParthood_iff` in [`Synergy.lean`](Papers/arxiv_2306_00734/Synergy.lean)), under which
     $\alpha \mapsto \tilde{f}_\alpha$ and $f \mapsto \tilde{\alpha}_f$ are mutual inverses.

2. **Reversed inequality direction in the weak-synergy Möbius sum (Section 3.2, Equation 24,
   `main.tex` line 244)**
   - *Source statement*: Equation (24) writes
     $I_{\mathrm{ws}}(\alpha:T) = \sum_{\alpha \preceq' \beta} \Pi(\beta)$ with
     $\Pi(\beta) := \Pi(\tilde{f}_\beta)$, while Equation (22) defines
     $\alpha \preceq' \beta \Leftrightarrow \tilde{f}_\alpha \sqsupseteq \tilde{f}_\beta$ and
     Equation (21) sums over $g \sqsupseteq \tilde{f}_\alpha$.
   - *Discrepancy*: Under Equation (22), $g \sqsupseteq \tilde{f}_\alpha$ corresponds to
     $\beta \preceq' \alpha$ (summing downwards in $\preceq'$), whereas the upwards sum over
     $\alpha \preceq' \beta$ fails on `Fin 2` for $\alpha = \{\{0\}\}$ and $\Pi = \mathbf{1}_{\top}$
     (`not_weakSynergyOfAntichain_eq_sum_upwards_fin2` in [`Synergy.lean`](Papers/arxiv_2306_00734/Synergy.lean)).
   - *Formalization repair*: Proved the exact downwards sum `weakSynergyOfAntichain_eq_sum_antichain`
     indexed by $\beta \le \alpha$ in `SynergyAntichain` (matching Equations 21–22) in
     [`Synergy.lean`](Papers/arxiv_2306_00734/Synergy.lean).

3. **Two-source specialization in the general-$n$ domain $\overline{\mathcal{A}}$ (Section 5,
   `main.tex` line 403)**
   - *Source statement*: Line 403 states for general $n$ that
     $\overline{\mathcal{A}} = \mathbb{A} \setminus \{\{\{\}\}, \{\{1\},\{2\}\}\}$.
   - *Discrepancy*: Under $\alpha \mapsto \overline{\alpha}$, the image of $\{\emptyset\}$ for general
     $n$ is the antichain of all singletons $\{\{1\},\ldots,\{n\}\}$, which equals $\{\{1\},\{2\}\}$
     only when $n = 2$; for $n = 3$, $\{\{0\},\{1\},\{2\}\}$ is omitted from
     $\overline{\mathcal{A}}$ and differs from $\{\{0\},\{1\}\}$
     (`singletonsAntichain_fin3_not_mem_image_overline` in
     [`LatticesAndProperties.lean`](Papers/arxiv_2306_00734/LatticesAndProperties.lean)).
   - *Formalization repair*: Formalized the general domain `OverlineRedundancyAntichain ι` excluding
     `{∅}` and `singletonsAntichain ι`, and proved agreement with $\{\{0\},\{1\}\}$ for $n = 2$
     (`singletonsAntichain_fin2_eq`) in [`LatticesAndProperties.lean`](Papers/arxiv_2306_00734/LatticesAndProperties.lean).

4. **Omitted set complement on the boundary evaluation of $\overline{I_\cup}$ (Section 5,
   Equation 46, `main.tex` line 405)**
   - *Source statement*: Equation (46) (`main.tex` line 405) states
     $\overline{I_\cup}(\{i_1\},\ldots,\{i_m\}:T) = I(\{i_1,\ldots,i_m\}:T)$.
   - *Discrepancy*: Since $\overline{I_\cup}$ is the complement of
     $\overline{I_{\mathrm{ws}}}(\{i_1\},\ldots,\{i_m\}:T) = I(\{i_1,\ldots,i_m\}:T \mid \{i_1,\ldots,i_m\}^C)$,
     subtracting from $I([n]:T)$ yields $I(\{i_1,\ldots,i_m\}^C : T)$ rather than
     $I(\{i_1,\ldots,i_m\} : T)$.
   - *Formalization repair*: Proved the exact identity
     `measureOfCondition_unnecSupersetTrue_singletons` ($= I(s^c : T)$) and committed the `Fin 2`
     counterexample `not_measureOfCondition_unnecSupersetTrue_singletons_eq_self_fin2` in
     [`LatticesAndProperties.lean`](Papers/arxiv_2306_00734/LatticesAndProperties.lean).

5. **Singleton vs. co-singleton excluded antichain in $\underline{\mathcal{S}}$ (Section 5,
   Equation 49, `main.tex` line 426)**
   - *Source statement*: Equation (49) (`main.tex` line 426) writes
     $\underline{\mathcal{S}} = \mathbb{A} \setminus \{\{\{1\},\ldots,\{n\}\}, \{\{1,\ldots,n\}\}\}$.
   - *Discrepancy*: Under $\alpha \mapsto \underline{\alpha}$, the image of $\{[n]\}$ is the
     co-singleton antichain $\{[n]\setminus\{1\},\ldots,[n]\setminus\{n\}\}$. For $n = 2$ this
     coincides with $\{\{1\},\{2\}\}$, but for $n \ge 3$ the two antichains differ and
     $\{\{1\},\ldots,\{n\}\} = \underline{\{\{1,2\},\{1,3\},\{2,3\}\}} \in \underline{\mathcal{S}}$.
   - *Formalization repair*: Formalized `UnderlineSynergyAntichain ι` using
     `complementSingletonsUniv ι`, proved agreement for $n = 2$ (`complementSingletonsUniv_fin2_eq`),
     and committed the $n = 3$ witness `singletonsAntichain_fin3_mem_image_underline` in
     [`LatticesAndProperties.lean`](Papers/arxiv_2306_00734/LatticesAndProperties.lean).
