# Subgroup Theorems for the $\tilde{B_0}$-invariant of groups (`arXiv:2303.05765`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Z. Araghi Rostami, M. Parvizi, and
P. Niroomand, *Subgroup Theorems for the $\tilde{B_0}$-invariant of groups* (`arXiv:2303.05765`),
proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero
external axiomatized theorems and zero `sorry`s. All declarations live inside
`namespace Papers.arxiv_2303_05765` under `Papers/arxiv_2303_05765/`.

## Formalization Notes

The notes below record minor typographical and proof-step discrepancies observed while formalizing
`main.tex` (`arXiv:2303.05765`, Z. Araghi Rostami, M. Parvizi,
P. Niroomand, *Subgroup Theorems for the $\tilde{B_0}$-invariant of groups*). Every theorem,
proposition, lemma, and corollary statement in the compiled paper holds faithfully as stated, and
all results are formalized without weakening hypotheses or conclusions under standard Lean axioms.

### 1. Proof step in Corollary 2.5 (`main.tex`, line 160)

- **Source text**: In the proof of Corollary 2.5 (`main.tex`, line 160), for a finite group $G$ of
  order $p^\alpha n$ with $\gcd(p, n) = 1$, the paper notes that $|\mathcal{V}\tilde{B_0}(G)|$
  divides a power of $|G| = p^\alpha n$ by Theorem 1.9 (`main.tex`, line 104) and deduces
  $\mathcal{V}\tilde{B_0}(G)^n = \mathcal{V}\tilde{B_0}(G)_p$.
- **Note**: For a finite abelian group $A$ whose order divides a power of $p^\alpha n$ with
  $\gcd(p, n) = 1$, raising to the $n$-th power need not annihilate the prime-to-$p$ part when a
  prime $q \mid n$ divides the exponent of $A$ to a higher power than it divides $n$. A concrete
  witness is formalized in `Papers.arxiv_2303_05765.powSubgroup_ne_sylow_witness`
  (`Papers/arxiv-2303.05765/Witnesses.lean`), where
  $A = \mathrm{Multiplicative}(\mathbb{Z}/3\mathbb{Z}) \times \mathrm{Multiplicative}(\mathbb{Z}/4\mathbb{Z})$,
  $p = 3$, and $n = 2$: $\gcd(3, 2) = 1$ and $|A| = 12 \mid (3 \cdot 2)^2$, yet $A^2$ has order $6$
  and strictly contains the Sylow $3$-subgroup $A_3$ of order $3$.
- **Resolution**: Because $\gcd(p, n) = 1$, the inclusion
  $\mathcal{V}\tilde{B_0}(G)_p \le \mathcal{V}\tilde{B_0}(G)^n$ holds unconditionally
  (`sylow_le_powSubgroup`), which directly implies the exact statement of Corollary 2.5
  (`exists_subgroup_bogomolovInvariant_sylow_mulEquiv_commutator_sylow`) via Theorem 2.4.

### 2. Remark 1.10 (`main.tex`, line 113): quotient vs. subgroup of $\mathcal{VM}(G)$

- **Source text**: Remark 1.10 (`main.tex`, line 113) writes that $\mathcal{V}\tilde{B_0}(G)$ is a
  subgroup of the Baer invariant $\mathcal{VM}(G)$.
- **Note**: From the free-presentation definitions on lines 59–61,
  $\mathcal{V}\tilde{B_0}(G) = (R \cap V(F)) / \langle T(F) \cap R \rangle$ is canonically a
  homomorphic image (quotient) of $\mathcal{VM}(G) = (R \cap V(F)) / [R V^* F]$ via
  `baerToBogomolovHom`, rather than a subgroup in general.
- **Resolution**: For finite groups in a Schur–Baer variety, $\mathcal{VM}(G)$ is finite abelian,
  so every quotient is non-canonically isomorphic to a subgroup by finite abelian duality. Both the
  canonical surjection (`baerToBogomolovHom_surjective`) and the finite-group subgroup isomorphism
  (`exists_subgroup_baerInvariant_mulEquiv_bogomolovInvariant`) are proved, giving the exact order
  divisibility concluded in Remark 1.10 (`bogomolovInvariant_card_dvd_of_isSchurBaerVariety`).

### 3. Definition of VP cover (`main.tex`, line 95)

- **Source text**: For a $\mathcal{V}$-stem marginal VP extension
  $1 \to N \xrightarrow{\chi} G \xrightarrow{\pi} Q \to 1$, line 95 prints
  $N \cong \mathcal{V}\tilde{B_0}(G)$ instead of $N \cong \mathcal{V}\tilde{B_0}(Q)$.
- **Resolution**: This is a letter typo for the quotient group $Q$, confirmed by the paper's own
  usage in Theorem 2.4 (`main.tex`, lines 150 and 153), where an extension
  $1 \to L \to G^* \to G \to 1$ has $L \cong \mathcal{V}\tilde{B_0}(G)$. `IsVPCover` formalizes
  the mathematically intended condition `Nonempty (N ≃* bogomolovInvariant V Q)`.

### 4. Typographical notation and duplicate label in Proposition 1.4 (`main.tex`, lines 68 and 81–82)

- **Source text**: Line 82 writes $T(G) = \{v(f_1, \dots, f_s) \mid f_i \in F, v \in V\}$ instead
  of $g_i \in G$. Additionally, in `main.tex`, both Proposition 1.1 (line 68) and Proposition 1.4
  (line 81) share the duplicate LaTeX label `p2.1`.
- **Resolution**: Formalized using `wordValueSet G V` (`isVPExtension_iff_range_inter_wordValueSet_eq_singleton`).

### 5. Typographical index notations (`main.tex`, lines 153 and 160)

- **Source text**: Line 153 writes $[H : G] = n$ for the subgroup index $[G : H] = n$ (when
  $H \le G$), and line 160 writes $[G, G_p] = n$ for $[G : G_p] = n$.
- **Resolution**: Formalized with Mathlib's `H.index` and `(Gp : Subgroup G).index`.

### 6. Explicit outer-commutator hypothesis (`main.tex`, lines 58, 68, 185–206)

- **Source text**: Section 1 (`main.tex`, line 58) defines $\mathcal{V}\tilde{B_0}(G)$ under the
  standing assumption that $V$ is a set of outer commutator words, and Proposition 1.1 (line 68),
  Lemma 2.8 (line 185), Lemma 2.9 (line 194), and Corollary 2.10 (line 201) omit repeating this
  standing assumption.
- **Resolution**: In Lean, `bogomolovInvariantProdEquiv`, `sylow_bogomolovInvariant_prod_mulEquiv`,
  `sylow_bogomolovInvariant_mulEquiv_of_isNilpotent`, and
  `subsingleton_bogomolovInvariant_of_forall_sylow` make this standing hypothesis explicit via
  `IsOuterCommWordSet V`.

## Source & Attribution

- **Title**: *Subgroup Theorems for the $\tilde{B_0}$-invariant of groups*
- **Author(s)**: Z. Araghi Rostami, M. Parvizi, P. Niroomand
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2303.05765 (`arXiv:2303.05765v1`); arXiv math.GR (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2303_05765/` | Top-level export module importing all seven submodules. |
| `Papers/arxiv-2303.05765/Preliminaries.lean` | Commutators, left-normed and outer commutator words (`IsOuterCommWord`, `IsOuterCommWordIn`, `IsOuterCommWordSet`), polynilpotent and center-by-center words (`centerByCenterWord`), word-value sets (`wordValueSet`), marginal subgroups (`marginalSubgroup`), Schur–Baer varieties (`IsSchurBaerVariety`), and Schur's and finite-set Baer's theorems. |
| `Papers/arxiv-2303.05765/BurnsideLeviGroup.lean` | Concrete class-3 exponent-3 Burnside–Levi quotient `WitnessCoverGroup` of order $3^{17}$ and its central order-$3$ subgroup `witnessKernel`, proving single 3-fold commutator avoidance (`pcomm_triple_mem_witnessKernel_eq_one`) via the Sylvester–Plücker identity. |
| `Papers/arxiv-2303.05765/CenterByCenterTransfer.lean` | Marginal commutator calculus for center-by-center varieties $\mathcal{V} = \{[w, x_1, x_2]\}$, power and coprime-order subgroups (`subgroupPow`, `subgroupCoprimeOrder`), Turner–Smith's identity (`commutator_map_verbalSubgroup_subgroupPow_eq`), and the transfer-based finite-index subgroup lemma (Lemma 2.3). |
| `Papers/arxiv-2303.05765/BogomolovInvariant.lean` | Baer invariant (`baerInvariant`) and varietal $\tilde{B_0}$-invariant (`bogomolovInvariant`), presentation independence, abelianness, functoriality, canonical surjection `baerToBogomolovHom`, classical and $c$-nilpotent specializations, and direct-product decomposition (`bogomolovInvariantProdEquiv`, Proposition 1.1). |
| `Papers/arxiv-2303.05765/VPExtensions.lean` | VP extensions (`IsVPExtension`), marginal VP extensions and subgroups (`IsMarginalExtension`, `IsMarginalVPExtension`, `IsVPSubgroup`, `IsMarginalVPSubgroup`), $\mathcal{V}$-stem extensions (`IsVStemExtension`), VP covers (`IsVPCover`, `IsVPCoveringGroup`), Kruskal-based unconditional Baer theorem for arbitrary outer commutator word sets (`isSchurBaerVariety_of_isOuterCommWordSet`), Leedham-Green–McKay equivalence (Theorem 1.9), and finite-order / $p$-group inheritance (Remark 1.10). |
| `Papers/arxiv-2303.05765/MainResults.lean` | All Section 2 results: marginal VP quotient surjection and embedding (Lemma 2.1, Corollary 2.2), center-by-center subgroup theorem and Sylow, coprime-order, and exponent corollaries (Theorem 2.4, Corollaries 2.5–2.7), and Sylow decomposition for direct products and finite nilpotent groups (Lemmas 2.8–2.9, Corollary 2.10). |
| `Papers/arxiv-2303.05765/Witnesses.lean` | Proof that `WitnessCoverGroup` is a genuine nontrivial VP cover of `WitnessQuotient := WitnessCoverGroup ⧸ witnessKernel` for $\mathcal{N}_2$ with $\mathcal{N}_2\tilde{B_0}(\text{WitnessQuotient}) \cong C_3$, product VP cover `witnessProdExtension` for `WitnessProdGroup := WitnessQuotient × Multiplicative (ZMod 2)`, joint intended-domain witnesses (`witness_main_theorems_joint`, `witness_corollaries_joint`), and finite-abelian power-subgroup witness (`powSubgroup_ne_sylow_witness`). |

## Source-to-Lean Correspondence

Every compiled mathematical item in `main.tex` (`arXiv:2303.05765`)
is formalized inside `namespace Papers.arxiv_2303_05765`:

| Source item (`main.tex`) | Lean declaration(s) |
|:--- |:--- |
| Section 1: commutators, left-normed commutators, composition, polynilpotent & outer commutator words (lines 45–54) | `commElem`, `conjElem`, `leftNormedComm`, `compWord`, `abelianWord`, `nilpotentWordNat`, `polynilpotentWord`, `IsOuterCommWord`, `IsOuterCommWordIn`, `IsOuterCommWordSet` |
| Section 1: verbal & marginal subgroups, word-value set $T(G)$, varietal $\tilde{B_0}$-invariant $\mathcal{V}\tilde{B_0}(G)$ & specializations (lines 56–66) | `Group.verbalSubgroup`, `marginalSubgroup`, `wordValueSet`, `baerInvariant`, `bogomolovInvariant`, `bogomolovMultiplier`, `nilpotentBogomolovMultiplier`, `bogomolovInvariantPresEquiv` |
| Proposition 1.1 (line 68) | `bogomolovInvariantProdEquiv` |
| Definition 1.2 (line 73) | `IsVPExtension` |
| Definition 1.3 (line 77) | `IsMarginalExtension`, `IsMarginalVPExtension` |
| Proposition 1.4 (line 81) | `isVPExtension_iff_range_inter_wordValueSet_eq_singleton`, `isVPExtension_iff_forall_mem_wordValueSet_eq_one` |
| Definition 1.5 (line 85) | `quotientExtension`, `IsVPSubgroup`, `IsMarginalVPSubgroup`, `isMarginalVPSubgroup_iff` |
| Definition 1.6 (line 90): $\mathcal{V}$-stem marginal VP extension | `IsVStemExtension` |
| Definition 1.7 (line 94): VP cover & VP covering group | `IsVPCover`, `IsVPCoveringGroup` |
| Definition 1.8 (line 98): Schur–Baer variety | `IsSchurBaerVariety` |
| Section 1 prose (line 102): Schur's & Baer's theorems | `isSchurBaerVariety_abelianWord`, `isSchurBaerVariety_of_isOuterCommWordSet` |
| Theorem 1.9 (line 104): Leedham-Green–McKay | `isSchurBaerVariety_iff_baerInvariant_card_dvd` |
| Remark 1.10 (line 112) | `baerToBogomolovHom`, `exists_subgroup_baerInvariant_mulEquiv_bogomolovInvariant`, `bogomolovInvariant_card_dvd_of_isSchurBaerVariety`, `isPGroup_bogomolovInvariant_of_isPGroup` |
| Lemma 2.1 (line 119) | `exists_surjective_hom_bogomolovInvariant_to_verbalSubgroup_inf` |
| Corollary 2.2 (line 137) | `exists_subgroup_bogomolovInvariant_mulEquiv_verbalSubgroup_inf` |
| Lemma 2.3 (line 144) | `commElem_evalWord_pow_index_mem_map_verbalSubgroup`, `commutator_map_verbalSubgroup_subgroupPow_index_le` |
| Theorem 2.4 (line 149) | `exists_subgroup_bogomolovInvariant_mulEquiv_commutator_pow_index`, `exists_subgroup_bogomolovInvariant_mulEquiv_commutator_pow_index_in_B` |
| Corollary 2.5 (line 156) | `exists_subgroup_bogomolovInvariant_sylow_mulEquiv_commutator_sylow` |
| Corollary 2.6 (line 163) | `exists_subgroup_bogomolovInvariant_mulEquiv_commutator_coprimeOrder` |
| Corollary 2.7 (line 170) | `exponent_commutator_dvd_index_mul_exponent_bogomolovInvariant`, `exponent_commutator_dvd_index_of_isCyclic` |
| Lemma 2.8 (line 185) | `sylow_bogomolovInvariant_prod_mulEquiv` |
| Lemma 2.9 (line 194) | `sylow_bogomolovInvariant_mulEquiv_of_isNilpotent` |
| Corollary 2.10 (line 201) | `subsingleton_bogomolovInvariant_of_forall_sylow` |

## Intended-Domain Non-Vacuity Witnesses

To verify that all VP-cover and subgroup-theorem hypotheses are jointly inhabited on concrete
non-degenerate groups with nontrivial $\mathcal{V}\tilde{B_0}$-invariant, `BurnsideLeviGroup.lean`
and `Witnesses.lean` construct:

- `WitnessCoverGroup`: a concrete class-$3$, exponent-$3$ finite $3$-group of order $3^{17}$ with
  central order-$3$ subgroup `witnessKernel ≤ γ₃(WitnessCoverGroup)` avoiding all single $3$-fold
  commutators (`pcomm_triple_mem_witnessKernel_eq_one`), yielding a genuine VP cover of
  `WitnessQuotient := WitnessCoverGroup ⧸ witnessKernel` (order $3^{16}$) for the $2$-nilpotent
  variety $\mathcal{N}_2 = \{[[x_0, x_1], x_2]\}$ with
  `bogomolovInvariant witnessWordSet WitnessQuotient ≃* Multiplicative (ZMod 3)`.
- `WitnessProdGroup := WitnessQuotient × Multiplicative (ZMod 2)`: a finite non-abelian nilpotent
  group of order $2 \cdot 3^{16}$ with nontrivial VP cover `witnessProdExtension`, index-$2$ Sylow
  $3$-subgroup `witnessProdSylowSubgroup`, and cyclic order-$2$ subgroup
  `witnessProdCyclicSubgroup`, jointly inhabiting the main theorems and corollaries in
  `witness_main_theorems_joint` and `witness_corollaries_joint`.
