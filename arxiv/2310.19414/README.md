# `arxiv-2310.19414` — Semigroups of Transformations Whose Characters Belong to a Given Semigroup

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`) formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of:

> Mosarof Sarkar and Shubh N. Singh, *Semigroups of transformations whose characters belong to a given semigroup*, *Communications in Algebra* (published online 2024-12-01, DOI: `10.1080/00927872.2024.2430408`), `arXiv:2310.19414v1` (`main.tex`).

## Formalization Notes

Source: Mosarof Sarkar and Shubh N. Singh, *Semigroups of transformations whose characters belong to a given semigroup*, *Communications in Algebra* (published online 2024-12-01, DOI: `10.1080/00927872.2024.2430408`), `arXiv:2310.19414v1` (`main.tex`).

All numbered theorems, propositions, and corollaries in Sections 3–5 hold as stated on their intended carriers. Two minor statement discrepancies in auxiliary observations are recorded below alongside compiling counterexamples on the paper's carriers and sharp repaired characterizations.

---

### 1. Backward Implication of Lemma 3.8 When $\mathbb{S}(I) \subsetneq T(I)$

1. **Compiled source location (`main.tex`, `arXiv:2310.19414v1`, Section 3, Lemma 3.8, lines 392–397)**:
   > Recall that a *block mapping* is a mapping whose both domain and codomain are blocks of a partition of a nonempty set (cf. [Definition 5.1, `shubh-ca21`]). Since $T_{\mathbb{S}(I)}(X,\mathcal{P})$ is a subsemigroup of $T(X,\mathcal{P})$, the following result is immediate from [Lemma 5.2, `shubh-ca21`].
   >
   > **Lemma 3.8**. *Let $f \in T(X)$. Then $f \in T_{\mathbb{S}(I)}(X,\mathcal{P})$ if and only if there exists a unique indexed family $B(f,I) = \{f_{\upharpoonright X_i} \colon i \in I\}$ of block mappings induced by $f$.*

2. **Note**:
   - Lemma 5.2 of Sarkar and Singh (*Communications in Algebra* **49**(1), 2021, 331–342) characterizes membership in the full partition-preserving semigroup $T(X, \mathcal{P})$: a transformation $f \in T(X)$ induces an indexed family of block mappings $f_{\upharpoonright X_i} \colon X_i \to X_{j_i}$ (unique because blocks of $\mathcal{P}$ are nonempty and pairwise disjoint) if and only if $f \in T(X, \mathcal{P})$.
   - Because $T_{\mathbb{S}(I)}(X, \mathcal{P}) \subseteq T(X, \mathcal{P})$, the forward implication ($f \in T_{\mathbb{S}(I)}(X, \mathcal{P}) \implies \exists! B(f, I)$) holds unconditionally, and only this forward direction is used later in the paper.
   - However, the backward implication fails whenever $\mathbb{S}(I)$ is a proper subsemigroup of $T(I)$: take $X = I = \{0, 1\}$ with singleton partition $X_i = \{i\}$, subsemigroup $\mathbb{S}(I) = \{\mathrm{id}_I\}$ (which contains $\mathrm{id}_I$ and is a subgroup of $\mathrm{Sym}(I)$), and the transposition $f = (0\;1) \in T(X)$. Then $f$ induces the unique family of block mappings $f_{\upharpoonright \{0\}} \colon \{0\} \to \{1\}$ and $f_{\upharpoonright \{1\}} \colon \{1\} \to \{0\}$, yet $\chi^{(f)} = (0\;1) \notin \mathbb{S}(I)$, so $f \notin T_{\mathbb{S}(I)}(X, \mathcal{P})$.

3. **Compiling counterexamples on genuine carriers**:
   - `Papers.arxiv_2310_19414.erratum_blockLemma_counterexample` (`Papers/arxiv-2310.19414/Errata.lean`): constructs the singleton partition on `Fin 2`, $\mathbb{S}(I) = \{\mathrm{id}\}$, and $f = \mathrm{swap}(0, 1)$, proving `(1 : (Function.End (Fin 2))ᵐᵒᵖ) ∈ S ∧ Function.Bijective f.unop ∧ (∃! B, IsInducedBlockFamily hs f.unop B) ∧ f ∉ charSubsemigroupEnd hs S`.
   - `Papers.arxiv_2310_19414.exists_mem_equivPreserving_existsUnique_blockFamily_not_mem_charSubsemigroup` (`Papers/arxiv-2310.19414/Basic.lean`): companion witness using the constant map $0$ on `Fin 2`.

4. **Sharp amended statements (`Papers/arxiv-2310.19414/Basic.lean`, `Papers/arxiv-2310.19414/Errata.lean`)**:
   - `Papers.arxiv_2310_19414.existsUnique_blockFamily_of_mem_charSubsemigroup`: forward implication for $T_{\mathbb{S}(I)}(X, \mathcal{P})$.
   - `Papers.arxiv_2310_19414.mem_equivPreserving_iff_existsUnique_blockFamily` (`Papers.arxiv_2310_19414.erratum_blockLemma_repaired_equivPreserving`): exact characterization for $T(X, \mathcal{P})$.
   - `Papers.arxiv_2310_19414.mem_charSubsemigroupEnd_iff_existsUnique_blockFamily_and_mem` (`Papers.arxiv_2310_19414.erratum_blockLemma_repaired_charSubsemigroup`): $f \in T_{\mathbb{S}(I)}(X, \mathcal{P})$ if and only if $f$ induces a unique indexed family of block mappings whose target-index map $i \mapsto j_i$ belongs to $\mathbb{S}(I)$.

---

### 2. Unit Group Identity $U(T_{\mathbb{S}(I)}(X, \mathcal{P})) = T_{\mathbb{S}(I)}(X, \mathcal{P}) \cap S(X, \mathcal{P})$ on Infinite Index Sets

1. **Compiled source location (`main.tex`, `arXiv:2310.19414v1`, Section 4, opening paragraph, lines 501–505)**:
   > Throughout this section, assume that $\mathbb{S}(I)$ contains the identity $\mathrm{id}_I$. ...
   > Observe that $\mathbb{S}(I)$ contains the identity $\mathrm{id}_I$ if and only if $T_{\mathbb{S}(I)}(X,\mathcal{P})$ contains the identity $\mathrm{id}_X$. Note that $U\big(T_{\mathbb{S}(I)}(X,\mathcal{P})\big) \subseteq U\big(T(X,\mathcal{P})\big) = S(X,\mathcal{P})$, and so $U\big(T_{\mathbb{S}(I)}(X,\mathcal{P})\big) = T_{\mathbb{S}(I)}(X,\mathcal{P}) \cap S(X,\mathcal{P})$.

2. **Note**:
   - Because the inclusion $T_{\mathbb{S}(I)}(X, \mathcal{P}) \hookrightarrow T(X, \mathcal{P})$ preserves $\mathrm{id}_X$, the forward inclusion $U(T_{\mathbb{S}(I)}(X, \mathcal{P})) \subseteq T_{\mathbb{S}(I)}(X, \mathcal{P}) \cap S(X, \mathcal{P})$ always holds (and all proofs in Theorem 4.4 and Theorem 4.6 use only this valid forward inclusion together with $\chi^{(g)} \in U(\mathbb{S}(I))$).
   - However, the reverse inclusion $T_{\mathbb{S}(I)}(X, \mathcal{P}) \cap S(X, \mathcal{P}) \subseteq U(T_{\mathbb{S}(I)}(X, \mathcal{P}))$ fails when $I$ is infinite and the submonoid $\mathbb{S}(I) \le T(I)$ contains a bijection $\alpha \in \mathrm{Sym}(I)$ whose set-theoretic inverse $\alpha^{-1}$ does not belong to $\mathbb{S}(I)$. Concretely, let $X = I = \mathbb{Z}$ with singleton blocks $X_n = \{n\}$, let $\mathbb{S}(\mathbb{Z}) = \{n \mapsto n + k \mid k \in \mathbb{N}\} \le T(\mathbb{Z})$ (which contains $\mathrm{id}_{\mathbb{Z}}$ at $k = 0$), and let $f(n) = n + 1$. Then $f \in T_{\mathbb{S}(\mathbb{Z})}(\mathbb{Z}, \mathcal{P}) \cap S(\mathbb{Z}, \mathcal{P})$ because $f$ is a bijection preserving singleton blocks and $\chi^{(f)}(n) = n + 1 \in \mathbb{S}(\mathbb{Z})$, whereas the unique inverse $f^{-1}(n) = n - 1$ in $T(\mathbb{Z}, \mathcal{P})$ has character $n \mapsto n - 1 \notin \mathbb{S}(\mathbb{Z})$, so $f \notin U(T_{\mathbb{S}(\mathbb{Z})}(\mathbb{Z}, \mathcal{P}))$.

3. **Compiling counterexample on genuine carriers**:
   - `Papers.arxiv_2310_19414.erratum_units_intersection_counterexample` (`Papers/arxiv-2310.19414/Errata.lean`, `Papers.arxiv_2310_19414.exists_isUnit_equivPreserving_not_isUnit_charSubmonoid` in `Papers/arxiv-2310.19414/Basic.lean`): constructs the singleton partition on $\mathbb{Z}$, the nonnegative translation submonoid $\mathbb{S}(\mathbb{Z})$, and $f(n) = n + 1$, proving `IsUnit f.1 ∧ ¬ IsUnit f`.

4. **Sharp amended statements (`Papers/arxiv-2310.19414/Basic.lean`, `Papers/arxiv-2310.19414/Errata.lean`)**:
   - `Papers.arxiv_2310_19414.isUnit_charSubmonoid_iff` (`Papers.arxiv_2310_19414.erratum_units_repaired`): for any index set $I$ and submonoid $\mathbb{S}(I)$, $f \in U(T_{\mathbb{S}(I)}(X, \mathcal{P}))$ if and only if $f \in S(X, \mathcal{P})$ and $\chi^{(f)} \in U(\mathbb{S}(I))$.
   - `Papers.arxiv_2310_19414.erratum_units_intersection_of_inverse_closed` and `Papers.arxiv_2310_19414.erratum_units_intersection_of_finite`: whenever every bijective element of $\mathbb{S}(I)$ has its inverse in $\mathbb{S}(I)$ — and in particular whenever $I$ is finite — the equality $U(T_{\mathbb{S}(I)}(X, \mathcal{P})) = T_{\mathbb{S}(I)}(X, \mathcal{P}) \cap S(X, \mathcal{P})$ holds.

## Source & Attribution

- **Title**: *Semigroups of transformations whose characters belong to a given semigroup*
- **Author(s)**: Mosarof Sarkar, Shubh N. Singh
- **Copyright**: Copyright © 2023 Mosarof Sarkar, Shubh N. Singh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.19414 (`arXiv:2310.19414`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

- **Scope**: Every definition, lemma, proposition, theorem, and corollary in Sections 1–5 of `main.tex` (`arXiv:2310.19414v1`), including all cited transformation-semigroup prerequisites used in the paper's proofs, is formalized unconditionally.
- **Canonical carriers & composition order**: Following the paper's left-to-right (diagram-order) composition $(f g)(x) = g(f(x))$, full transformation monoids $T(X)$ and $T(I)$ are modeled as `(Function.End X)ᵐᵒᵖ` and `(Function.End I)ᵐᵒᵖ`, indexed partitions $\mathcal{P} = \{X_i \colon i \in I\}$ of $X$ are modeled via Mathlib's `IndexedPartition P`, the partition-preserving monoid $T(X, \mathcal{P})$ is `Semigroup.equivPreserving hs.setoid`, and $T_{\mathbb{S}(I)}(X, \mathcal{P})$ is `Papers.arxiv_2310_19414.charSubsemigroup hs S` (for general subsemigroups `S : Subsemigroup (Function.End I)ᵐᵒᵖ` in Section 3, alongside `Papers.arxiv_2310_19414.charSubsemigroupEnd hs S` inside `(Function.End X)ᵐᵒᵖ`) and `Papers.arxiv_2310_19414.charSubmonoid hs S` (for unital subsemigroups `S : Submonoid (Function.End I)ᵐᵒᵖ` in Sections 4–5).

## Module Architecture

| Module | Sections Covered | Summary |
|:--- |:--- |:--- |
| `Papers/arxiv_2310_19414/` | Sections 1–5 | Umbrella module re-exporting all five paper modules. |
| `Papers/arxiv-2310.19414/Basic.lean` | Sections 1–2, 3 (part), 4 (part) | Partition-preserving transformations, character homomorphism $\chi^{(f)}$ (`partitionChar`), $T_{\mathbb{S}(I)}(X, \mathcal{P})$ (`charSubsemigroup`, `charSubsemigroupEnd`, `charSubmonoid`), character epimorphism (`charHom_surjective`, `charMonoidHom_surjective`), trivial partitions (`IsTrivialPartition`), block mappings (`inducedBlockMap`), and unit characterizations (`isUnit_charSubmonoid_iff`). |
| `Papers/arxiv-2310.19414/Regularity.lean` | Section 3 | Regular elements (`isVonNeumannRegularElem_charSubsemigroup_iff`), regular semigroups (`isRegular_charSubsemigroup_iff`), subgroup-of-permutations corollary (`isRegular_charSubsemigroup_of_subgroup_perm`), Pei's $T(X, \mathcal{P})$ regularity theorem (`isRegular_equivPreserving_partition_iff`), idempotents (`isIdempotentElem_charSubsemigroup_iff`), inverse semigroups (`hasUniqueInverses_charSubsemigroup_iff`), and non-degenerate witnesses on `Fin 3`. |
| `Papers/arxiv-2310.19414/UnitRegularity.lean` | Section 4 | Kernel-transversal and collapse/deficiency cardinal bridges, unit-regular elements (`isUnitRegularElem_charSubmonoid_iff`), unit-regular semigroups (`isUnitRegular_charSubmonoid_iff`), unit-regularity of $T(X, \mathcal{P})$ (`isUnitRegular_equivPreserving_iff`), and non-degenerate witness on `Fin 4`. |
| `Papers/arxiv-2310.19414/GreensRelations.lean` | Section 5 | Full transformation monoid Green's relations summary (`endOp_green_characterizations`), characterizations of $\le_{\mathcal{L}}$, $\mathcal{L}$, $\le_{\mathcal{R}}$, $\mathcal{R}$, $\mathcal{D}$, $\le_{\mathcal{J}}$, and $\mathcal{J}$ on $T_{\mathbb{S}(I)}(X, \mathcal{P})$ and $T(X, \mathcal{P})$, $E$-preserving maps (`IsRelPreservingOn`, `IsRelPreservingTo`), and $\mathcal{D} \setminus (\mathcal{L} \cup \mathcal{R})$ witness on `Fin 4`. |
| `Papers/arxiv-2310.19414/Errata.lean` | Sections 3 & 4 notes | Compiling counterexamples and sharp repaired characterizations for the two minor statement discrepancies documented in `## Formalization Notes`. |

Also supported by reusable semigroup infrastructure in `PaperLib.GroupTheory.Semigroup.UnitRegular` (surjective homomorphic preservation of regularity and unique inverses, `Monoid.IsUnitRegularElem` / `Monoid.IsUnitRegular`, `Setoid.IsTransversal`, `Function.collapseCard` / `Function.deficitCard`, Green's $\mathcal{J}$ and $\mathcal{D}$ on `(Function.End X)ᵐᵒᵖ`, and D'Alarcao's unit-regularity theorem `Semigroup.isUnitRegular_endOp_iff_finite`).

## Source-to-Lean Correspondence Table

| Source item (`main.tex`, `arXiv:2310.19414v1`) | Lean declaration(s) | Module |
|:--- |:--- |:--- |
| Section 1, $T(X, \mathcal{P})$, $\chi^{(f)}$, $T_{\mathbb{S}(I)}(X, \mathcal{P})$, extreme cases (`lines 100–120`) | `Papers.arxiv_2310_19414.mem_equivPreserving_setoid_iff`, `Papers.arxiv_2310_19414.mem_equivPreserving_setoid_iff_rel`, `Papers.arxiv_2310_19414.partitionChar`, `Papers.arxiv_2310_19414.charSubsemigroup`, `Papers.arxiv_2310_19414.charSubsemigroupTopMulEquiv`, `Papers.arxiv_2310_19414.charSubsemigroup_eq_top_of_subsingleton`, `Papers.arxiv_2310_19414.charSubsemigroupMulEquivOfSubsingleton` | `Basic.lean` |
| Section 2, trivial partition, transversal, $\mathrm{c}(f)$, $\mathrm{d}(f)$, regular/inverse/unit-regular (`lines 140–179`) | `Papers.arxiv_2310_19414.IsTrivialPartition`, `Setoid.IsTransversal`, `Setoid.IsTransversal.cardinal_compl_eq`, `Function.collapseCard`, `Function.deficitCard`, `IsVonNeumannRegularElem`, `Semigroup.IsRegular`, `Semigroup.HasUniqueInverses`, `Monoid.IsUnitRegularElem`, `Monoid.IsUnitRegular` | `Basic.lean`, `UnitRegular.lean` |
| Section 3, Lemma 3.1 (`lines 208–210`) | `Papers.arxiv_2310_19414.partitionChar_mul`, `Papers.arxiv_2310_19414.partitionCharHom` | `Basic.lean` |
| Section 3, Proposition 3.2 (`lines 221–223`) | `Papers.arxiv_2310_19414.charHom`, `Papers.arxiv_2310_19414.charHom_surjective`, `Papers.arxiv_2310_19414.charMonoidHom`, `Papers.arxiv_2310_19414.charMonoidHom_surjective` | `Basic.lean` |
| Section 3, Theorem 3.3 (`lines 239–245`) | `Papers.arxiv_2310_19414.isVonNeumannRegularElem_charSubsemigroup_iff` | `Regularity.lean` |
| Section 3, Proposition 3.4 (`lines 275–277`, Pei's regularity in $T(X, \mathcal{P})$) | `Papers.arxiv_2310_19414.isVonNeumannRegularElem_equivPreserving_iff_block_subset` | `Regularity.lean` |
| Section 3, Theorem 3.5 (`lines 304–310`) | `Papers.arxiv_2310_19414.isRegular_charSubsemigroup_iff` | `Regularity.lean` |
| Section 3, Corollary 3.6 (`lines 359–361`) | `Papers.arxiv_2310_19414.isRegular_charSubsemigroup_of_group_like`, `Papers.arxiv_2310_19414.permInvOpHom`, `Papers.arxiv_2310_19414.isRegular_charSubsemigroup_of_subgroup_perm` | `Regularity.lean` |
| Section 3, Proposition 3.7 (`lines 375–377`) | `Papers.arxiv_2310_19414.isRegular_equivPreserving_partition_iff` | `Regularity.lean` |
| Section 3, Lemma 3.8 (`lines 395–397`) | `Papers.arxiv_2310_19414.existsUnique_blockFamily_of_mem_charSubsemigroup`, `Papers.arxiv_2310_19414.mem_equivPreserving_iff_existsUnique_blockFamily`, `Papers.arxiv_2310_19414.mem_charSubsemigroupEnd_iff_existsUnique_blockFamily_and_mem`, `Papers.arxiv_2310_19414.erratum_blockLemma_counterexample` | `Basic.lean`, `Errata.lean` |
| Section 3, Proposition 3.9 (`lines 410–417`) | `Papers.arxiv_2310_19414.isIdempotentElem_charSubsemigroup_iff` | `Regularity.lean` |
| Section 3, Theorem 3.10 (`lines 450–456`) | `Papers.arxiv_2310_19414.hasUniqueInverses_charSubsemigroup_iff` | `Regularity.lean` |
| Section 4, opening paragraph (`lines 504–505`) | `Papers.arxiv_2310_19414.one_mem_charSubsemigroup_iff`, `Papers.arxiv_2310_19414.isUnit_charSubmonoid_iff`, `Papers.arxiv_2310_19414.erratum_units_intersection_counterexample`, `Papers.arxiv_2310_19414.erratum_units_intersection_of_inverse_closed`, `Papers.arxiv_2310_19414.erratum_units_intersection_of_finite` | `Basic.lean`, `Errata.lean` |
| Section 4, Lemma 4.1 (`lines 512–514`) | `Papers.arxiv_2310_19414.image_block_eq_of_isUnit_equivPreserving`, `Papers.arxiv_2310_19414.image_block_mem_classes_of_isUnit_equivPreserving` | `Basic.lean` |
| Section 4, Lemma 4.2 (`lines 517–523`) | `Papers.arxiv_2310_19414.isUnit_equivPreserving_iff_forall_bijective_blockMap_and_bijective_char` | `Basic.lean` |
| Section 4, Lemma 4.3 (`lines 525–527`) | `Function.range_comp_isTransversal_ker`, `Papers.arxiv_2310_19414.isTransversal_ker_blockRestrict_comp` | `UnitRegular.lean`, `UnitRegularity.lean` |
| Section 4, Theorem 4.4 (`lines 534–543`) | `Papers.arxiv_2310_19414.isUnitRegularElem_charSubmonoid_iff` | `UnitRegularity.lean` |
| Section 4, Lemma 4.5 (`lines 590–597`) | `Function.exists_collapseCard_ne_deficitCard`, `Papers.arxiv_2310_19414.exists_blockMap_collapseCard_ne_deficitCard` | `UnitRegular.lean`, `UnitRegularity.lean` |
| Section 4, Theorem 4.6 (`lines 616–624`) | `Papers.arxiv_2310_19414.isUnitRegular_charSubmonoid_iff` | `UnitRegularity.lean` |
| Section 4, Proposition 4.7 (`lines 697–699`) | `Semigroup.isUnitRegular_endOp_iff_finite`, `Papers.arxiv_2310_19414.isUnitRegular_top_endOp_iff_finite` | `UnitRegular.lean`, `UnitRegularity.lean` |
| Section 4, Proposition 4.8 (`lines 702–704`) | `Papers.arxiv_2310_19414.isUnitRegular_equivPreserving_iff` | `UnitRegularity.lean` |
| Section 5, Theorem 5.1 (`lines 728–736`) | `Papers.arxiv_2310_19414.endOp_green_characterizations` | `GreensRelations.lean` |
| Section 5, Lemma 5.2 (`lines 745–747`) | `Papers.arxiv_2310_19414.greenLLE_charSubmonoid_iff` | `GreensRelations.lean` |
| Section 5, Theorem 5.3 (`lines 761–767`) | `Papers.arxiv_2310_19414.greenL_charSubmonoid_iff` | `GreensRelations.lean` |
| Section 5, Proposition 5.4 (`lines 781–783`, $\mathcal{L}$ in $T(X, \mathcal{P})$) | `Papers.arxiv_2310_19414.greenL_equivPreserving_iff_exists_block_subset` | `GreensRelations.lean` |
| Section 5, Lemma 5.5 (`lines 806–808`) | `Papers.arxiv_2310_19414.greenRLE_charSubmonoid_iff` | `GreensRelations.lean` |
| Section 5, Theorem 5.6 (`lines 829–831`) | `Papers.arxiv_2310_19414.greenR_charSubmonoid_iff` | `GreensRelations.lean` |
| Section 5, Corollary 5.7 (`lines 840–842`, $\mathcal{R}$ in $T(X, \mathcal{P})$) | `Papers.arxiv_2310_19414.greenR_equivPreserving_iff_ker_char_and_ker` | `GreensRelations.lean` |
| Section 5, Lemma 5.8 (`lines 852–859`) | `Papers.arxiv_2310_19414.greenLLE_charHom_map`, `Papers.arxiv_2310_19414.greenL_charHom_map`, `Papers.arxiv_2310_19414.greenRLE_charHom_map`, `Papers.arxiv_2310_19414.greenR_charHom_map`, `Papers.arxiv_2310_19414.greenLLE_charMonoidHom_map`, `Papers.arxiv_2310_19414.greenL_charMonoidHom_map`, `Papers.arxiv_2310_19414.greenRLE_charMonoidHom_map`, `Papers.arxiv_2310_19414.greenR_charMonoidHom_map` | `GreensRelations.lean` |
| Section 5, Theorem 5.9 (`lines 878–887`) | `Papers.arxiv_2310_19414.kerClassesMeet`, `Papers.arxiv_2310_19414.greenD_charSubmonoid_iff` | `GreensRelations.lean` |
| Section 5, Proposition 5.10 (`lines 926–932`, $\mathcal{D}$ in $T(X, \mathcal{P})$) | `Papers.arxiv_2310_19414.greenD_equivPreserving_iff` | `GreensRelations.lean` |
| Section 5, Lemma 5.11 (`lines 958–964`) | `Papers.arxiv_2310_19414.greenJLE_charSubmonoid_iff` | `GreensRelations.lean` |
| Section 5, Theorem 5.12 (`lines 1013–1021`) | `Papers.arxiv_2310_19414.greenJ_charSubmonoid_iff` | `GreensRelations.lean` |
| Section 5, $E$-preserving maps & Proposition 5.13 (`lines 1032–1045`, $\mathcal{J}$ in $T(X, \mathcal{P})$) | `Papers.arxiv_2310_19414.IsRelPreservingOn`, `Papers.arxiv_2310_19414.isRelPreservingOn_iff_block_subset`, `Papers.arxiv_2310_19414.IsRelPreservingTo`, `Papers.arxiv_2310_19414.isRelPreservingTo_iff_block_subset`, `Papers.arxiv_2310_19414.greenJ_equivPreserving_iff` | `GreensRelations.lean` |
