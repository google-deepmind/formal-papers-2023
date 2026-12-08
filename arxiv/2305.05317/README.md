# Minimal Linear Codes Constructed from hierarchical posets with two levels (`arXiv:2305.05317v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: X. Wu, W. Lu, X. P. Qin, and X. W. Cao (*Xia Wu, Wei Lu, Xupu Qin, and Xiwang Cao*)
- **Preprint**: `arXiv:2305.05317v1` ([https://arxiv.org/abs/2305.05317](https://arxiv.org/abs/2305.05317), submitted 2023-05-09)
- **Source file**: `main.tex`
- **Lean umbrella**: [`Papers/arxiv_2305_05317/`](Papers/arxiv_2305_05317/) (`namespace Papers.arxiv_2305_05317`)

## Scope

This directory contains a complete, `sorry`-free formalization in Lean 4 with standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of the compiled preprint `arXiv:2305.05317v1` (strictly through `\end{document}`). No external axiom postulates or unproven conjectures are assumed; the geometric characterization of minimal linear codes via strong blocking sets is proved in Lean 4 with standard Lean axioms in [`PaperLib/InformationTheory/Coding/MinimalCode.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/InformationTheory/Coding/MinimalCode.lean).

Two minor statement discrepancies in `arXiv:2305.05317v1` are recorded in `## Formalization Notes` alongside compiling Lean witnesses and amended statements:

1. **Full-rank assumption in Section 2.3**: Equivalence `(1) ↔ (2),(3)` omits the full-rank condition $\mathrm{rank}(D) = k$ needed for `(1) → (2)` and `(1) → (3)`. Both the rank-deficient counterexample over $\mathbb{F}_2^3$ (`exists_rank_deficient_minimal_code_not_hyperplane`) and the full equivalence under $\mathrm{rank}(D) = k$ (`tfae_isMinimalCodeword_of_rank_eq`) are formalized in [`MinimalCodes.lean`](Papers/arxiv_2305_05317/MinimalCodes.lean).
2. **Zero vector / empty set in Section 2.2 and Section 3 (`D`)**: Under the Section 2.1 convention that order ideals are nonempty, $\emptyset$ ($\mathbf{0}$) lies in $\{(\mathbf{1}, \gamma) \mid \mathrm{Suppt}(\gamma) \subseteq B\} \cup \{(\beta, \mathbf{0})\}$ at $\beta = \mathbf{0}$ (`zero_not_mem_orderSubIdealVecs` in [`PosetIdeals.lean`](Papers/arxiv_2305_05317/PosetIdeals.lean)), so the literal order-ideal complement equals $\{\mathbf{0}\} \cup D_0 \cup D_1$ (`complOrderIdealSet_eq`). Because inserting $\mathbf{0}$ into a defining set preserves linear code minimality (`isMinimalLinearCode_insert_zero_iff` in [`MinimalCodes.lean`](Papers/arxiv_2305_05317/MinimalCodes.lean)), every minimality classification in Section 3 is proved both for $D = D_0 \cup D_1$ and for the literal order-ideal complement (`complOrderIdealCode_isMinimal_iff` in [`TwoLevelCodes.lean`](Papers/arxiv_2305_05317/TwoLevelCodes.lean)).

## Module Architecture & Source Correspondence

| Lean Module | Source Section / Labels (`main.tex`) | Key Definitions & Theorems |
|:--- |:--- |:--- |
| [`Papers/arxiv_2305_05317/`](Papers/arxiv_2305_05317/) | Umbrella export | Re-exports all seven submodules inside `Papers.arxiv_2305_05317` |
| [`Defs.lean`](Papers/arxiv_2305_05317/Defs.lean) | Sections 2.1–2.2, Section 3 ((1)–(3)) | `IsOrderIdeal`, `OrderIdeal`, `AreComparable`, `orderIdealClosure`, `subIdeals`, `familySubIdeals`, `supportEquiv`, `finSplitEquiv`, `HierPoset`, `HierPoset.lowerLevel`, `HierPoset.upperLevel`, `hierVecEquiv`, `splitEquiv`, `upperIdeal`, `lowerSubIdealVecs`, `orderSubIdealVecs`, `definingSetD0`, `definingSetD1`, `definingSetD`, `complOrderIdealSet` |
| [`PosetIdeals.lean`](Papers/arxiv_2305_05317/PosetIdeals.lean) | Sections 2.1–2.2 (`\label{hmn}`, sub-ideal union, `D = D_0 ∪ D_1`) | `orderIdeal_hierPoset_cases`, `isOrderIdeal_union_of_cases`, `isOrderIdeal_union_iff`, `orderIdeal_hierPoset_vec_cases`, `lowerSubIdealVecs_eq`, `orderSubIdealVecs_eq`, `zero_not_mem_orderSubIdealVecs`, `complLowerIdealSet_eq`, `complOrderIdealSet_eq` |
| [`MinimalCodes.lean`](Papers/arxiv_2305_05317/MinimalCodes.lean) | Sections 1, 2.3, 3 | `Covers`, `IsMinimalCodeword`, `IsMinimalLinearCode`, `isMinimalLinearCode_iff_tauCeti`, `definingCode`, `setDefiningCode`, `multisetDefiningCode`, `orthHyperplane`, `orthSection`, `orthSectionSpan`, `codeword_covers_iff`, `tfae_isMinimalCodeword_of_rank_eq`, `exists_rank_deficient_minimal_code_not_hyperplane`, `isMinimalLinearCode_mono_of_rank_eq`, `isMinimalLinearCode_multiset_mono_of_rank_eq`, `isMinimalLinearCode_insert_zero_iff` |
| [`HyperplaneBasis.lean`](Papers/arxiv_2305_05317/HyperplaneBasis.lean) | Section 3 (standard basis, hyperplane bases, rank of $D_0$, Hamming parity) | `stdBasis`, `linearIndependent_block_right`, `isMinimalCodeword_of_li_in_orthSection`, `orthHyperplaneBasis`, `exists_orthHyperplane_basis_ne_one`, `exists_basis_dotProduct_one_ne_one`, `finrank_span_definingSetD0`, `one_dotProduct_eq_zero_iff_even_hammingNorm`, `one_dotProduct_eq_one_iff_odd_hammingNorm` |
| [`BaseCodeD0.lean`](Papers/arxiv_2305_05317/BaseCodeD0.lean) | Section 3 (`\label{32}(1)`–`(4)`) | `baseCodeD0_isMinimal_of_two_lt`, `baseCodeD0_not_isMinimal_of_eq_two`, `baseCodeD0_not_isMinimal_of_le_one`, `baseCodeD0_isMinimal_of_eq_one`, `baseCodeD0_isMinimal_iff`, `baseCodeD0_multiset_isMinimal_iff` |
| [`TwoLevelCodes.lean`](Papers/arxiv_2305_05317/TwoLevelCodes.lean) | Section 3 (`\label{33}(1)`–`(4)(iii)`, literal complement) | `twoLevelCode_isMinimal_of_two_lt`, `twoLevelCode_isMinimal_iff_of_eq_two`, `twoLevelCode_not_isMinimal_of_le_one`, `twoLevelCode_isMinimal_of_eq_one_exists_eq`, `twoLevelCode_not_isMinimal_of_eq_one_exists_sub_one`, `twoLevelCode_isMinimal_of_eq_one_forall_lt_sub_one`, `twoLevelCode_isMinimal_iff_of_eq_one`, `twoLevelCode_isMinimal_iff`, `twoLevelCode_multiset_isMinimal_iff`, `complOrderIdealCode_isMinimal_iff` |
| [`ComparisonAndWitnesses.lean`](Papers/arxiv_2305_05317/ComparisonAndWitnesses.lean) | Section 3 Remark (`t = 1, 2`) & witnesses | `twoLevelCode_isMinimal_iff_of_t_eq_one`, `twoLevelCode_isMinimal_of_t_eq_two_card_one`, `twoLevelCode_isMinimal_of_t_eq_two_disjoint_sum`, `twoLevelCode_isMinimal_iff_of_t_eq_two_disjoint_sum_eq_one`, `witness_regime_one`–`witness_regime_four_iii_minimal` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2305_05317'
```

## Formalization Notes

The notes below record two minor statement discrepancies observed while formalizing X. Wu, W. Lu, X. P. Qin, and X. W. Cao (*Xia Wu, Wei Lu, Xupu Qin, and Xiwang Cao*), *"Minimal Linear Codes Constructed from hierarchical posets with two levels"* (`arXiv:2305.05317v1`, `main.tex`, strictly before `\end{document}`), together with compiling Lean 4 counterexamples on genuine carriers and amended statements.

---

### 1. Omitted Full-Rank Hypothesis in Lemma `\label{sn}` (Section 2.3)

#### Compiled Source Location
- `main.tex` (`arXiv:2305.05317v1`), Section 2.3 (*Minimal linear codes*), lines 220–225 (`\begin{lem}\label{sn}\cite[Theorem 3.1]{LW2019}`).

#### Statement in `arXiv:2305.05317v1`
For a multiset $D = \{\mathbf{d}_1, \dots, \mathbf{d}_n\} \subseteq \mathbb{F}_q^k$ with defining code $\mathcal{C}(D) = \{(\mathbf{x}\mathbf{d}_1^T, \dots, \mathbf{x}\mathbf{d}_n^T) \mid \mathbf{x} \in \mathbb{F}_q^k\}$ and any nonzero vector $\mathbf{y} \in \mathbb{F}_q^k \setminus \{\mathbf{0}\}$, Lemma `\label{sn}` states that the following three conditions are equivalent:
1. $\mathbf{c}(\mathbf{y})$ is minimal in $\mathcal{C}(D)$;
2. $\dim V(\mathbf{y}, D) = k - 1$;
3. $V(\mathbf{y}, D) = H(\mathbf{y})$.

#### Note
While `(2) ↔ (3)` and `(3) → (1)` hold unconditionally for arbitrary $D \subseteq \mathbb{F}_q^k$ (proved unconditionally as `finrank_orthSectionSpan_eq_iff_eq_orthHyperplane`, `isMinimalCodeword_of_orthSectionSpan_eq`, and `isMinimalCodeword_of_finrank_orthSectionSpan` in [`MinimalCodes.lean`](Papers/arxiv_2305_05317/MinimalCodes.lean)), the forward implications `(1) → (2)` and `(1) → (3)` require the full-rank hypothesis $\mathrm{rank}(D) = \dim(\mathrm{Span}(D)) = k$.

In `\cite[Theorem 3.1]{LW2019}` (W. Lu and X. Wu, *"The Parameters of Minimal Linear Codes"*, *Finite Fields Appl.*, vol. 71, 2021) as well as Proposition `\label{31}` of `arXiv:2305.05317v1` (line 246), full rank $\mathrm{rank}(D) = k$ is assumed, whereas it was omitted from the statement of Lemma `\label{sn}`. All applications of `\label{sn}` in Section 3 of `arXiv:2305.05317v1` either satisfy $\mathrm{rank}(D_0) = m + l$ (`finrank_span_definingSetD0` in [`HyperplaneBasis.lean`](Papers/arxiv_2305_05317/HyperplaneBasis.lean)) or use only the unconditional sufficient condition `(2),(3) → (1)` (`isMinimalCodeword_of_li_in_orthSection`), so all theorems in Section 3 remain unaffected.

#### Compiling Lean Counterexample
Take $q = 2$, $k = 3$, $n = 3$ ($k \le n$), defining set
$$D = \{(1, 0, 0),\ (0, 1, 0),\ (1, 1, 0)\} \subseteq \mathbb{F}_2^3,$$
and $\mathbf{y} = (1, 0, 1) \in \mathbb{F}_2^3 \setminus \{\mathbf{0}\}$. Here $\mathrm{rank}(D) = 2 < 3$, and $\mathcal{C}(D)$ is the $[3, 2]_2$ simplex code, which is a minimal linear code; hence $\mathbf{c}(\mathbf{y})$ is minimal in $\mathcal{C}(D)$. However, $H(\mathbf{y}, D) = \{(0, 1, 0)\}$, so $\dim V(\mathbf{y}, D) = 1 \neq 2 = k - 1$ and $V(\mathbf{y}, D) \neq H(\mathbf{y})$.

Formalized in `Papers.arxiv_2305_05317.exists_rank_deficient_minimal_code_not_hyperplane` ([`MinimalCodes.lean`](Papers/arxiv_2305_05317/MinimalCodes.lean)):
```lean
theorem exists_rank_deficient_minimal_code_not_hyperplane :
    ∃ (D : Finset (Fin 3 → ZMod 2)) (y : Fin 3 → ZMod 2),
      D.card = 3 ∧ y ≠ 0 ∧
      IsMinimalLinearCode (setDefiningCode (D : Set (Fin 3 → ZMod 2))) ∧
      IsMinimalCodeword (setDefiningCode (D : Set (Fin 3 → ZMod 2)))
        (codeword (Subtype.val : ↥(D : Set (Fin 3 → ZMod 2)) → (Fin 3 → ZMod 2)) y) ∧
      Module.finrank (ZMod 2) (orthSectionSpan y (D : Set (Fin 3 → ZMod 2))) ≠
        Fintype.card (Fin 3) - 1 ∧
      orthSectionSpan y (D : Set (Fin 3 → ZMod 2)) ≠ orthHyperplane y
```

#### Amended Statement
Restoring `Module.finrank F (Submodule.span F (Set.range d)) = Fintype.card κ` ($\mathrm{rank}(D) = k$) yields the full equivalence (`Papers.arxiv_2305_05317.tfae_isMinimalCodeword_of_rank_eq`, `Papers.arxiv_2305_05317.isMinimalCodeword_iff_finrank_orthSectionSpan_of_rank_eq`, and `Papers.arxiv_2305_05317.isMinimalCodeword_iff_orthSectionSpan_eq_of_rank_eq` in [`MinimalCodes.lean`](Papers/arxiv_2305_05317/MinimalCodes.lean)):
```lean
theorem tfae_isMinimalCodeword_of_rank_eq {ι : Type*} (d : ι → (κ → F))
    (hrank : Module.finrank F (Submodule.span F (Set.range d)) = Fintype.card κ)
    {y : κ → F} (hy : y ≠ 0) :
    List.TFAE
      [IsMinimalCodeword (definingCode d) (codeword d y),
       Module.finrank F (orthSectionSpan y (Set.range d)) = Fintype.card κ - 1,
       orthSectionSpan y (Set.range d) = orthHyperplane y]
```

---

### 2. Zero Vector / Empty Set in the Sub-Ideal Union (Section 2.2) and Defining-Set Complement (Section 3)

#### Compiled Source Location
- `main.tex` (`arXiv:2305.05317v1`), Section 2.1, lines 175–177; Section 2.2 (*Hierarchical posets with two levels*), lines 197–199 (immediately after Lemma `\label{hmn1}`); and Section 3, lines 234–243 (`D := (\mathcal{I}(\mathbb{P}))^c = 2^{[n]} \setminus \mathcal{I}(\mathbb{P}) = D_0 \cup D_1`).

#### Statement in `arXiv:2305.05317v1`
In Section 2.1 (line 175), an order ideal $I$ of a poset $\mathbb{P}$ is defined to be a *nonempty* downward-closed subset of $\mathbb{P}$, and $I(\mathbb{P}) = \{J \in \mathcal{O}_{\mathbb{P}} : J \subseteq I\}$. In Section 2.2 (lines 197–199), for an order ideal $I = [m] \cup B$ of $\mathbb{H}(m, n)$ with $B \neq \emptyset$, the text writes
$$I(\mathbb{P}) = \{(\mathbf{1}, \gamma) \mid \mathrm{Suppt}(\gamma) \subseteq B\} \cup \{(\beta, \mathbf{0}) \mid \beta \in \mathbb{F}_2^m\},$$
and in Section 3 (lines 234–243) defines $D := (\mathcal{I}(\mathbb{P}))^c = 2^{[n]} \setminus \mathcal{I}(\mathbb{P})$ and states $D = D_0 \cup D_1$.

#### Note
Under the identification $\mathbf{v} \mapsto \mathrm{Suppt}(\mathbf{v})$ between $\mathbb{F}_2^n$ and $2^{[n]}$, the empty set $\emptyset \in 2^{[n]}$ corresponds to the zero vector $(\mathbf{0}, \mathbf{0}) \in \mathbb{F}_2^m \oplus \mathbb{F}_2^l$:
1. Under the Section 2.1 convention requiring order ideals to be nonempty, $\emptyset \notin I(\mathbb{P})$, whereas $(\mathbf{0}, \mathbf{0})$ belongs to $\{(\mathbf{1}, \gamma) \mid \mathrm{Suppt}(\gamma) \subseteq B\} \cup \{(\beta, \mathbf{0})\}$ at $\beta = \mathbf{0}$. Hence the exact set of characteristic vectors of nonempty order ideals in $I(\mathbb{P})$ is the punctured union
   $$\bigl(\{(\mathbf{1}, \gamma) \mid \mathrm{Suppt}(\gamma) \subseteq B\} \cup \{(\beta, \mathbf{0}) \mid \beta \in \mathbb{F}_2^m\}\bigr) \setminus \{\mathbf{0}\},$$
   and the literal complement $2^{[n]} \setminus \mathcal{I}(\mathbb{P})$ equals $\{\mathbf{0}\} \cup D_0 \cup D_1$ rather than $D_0 \cup D_1$.
2. Conversely, if downward-closed subsets (allowing $\emptyset$) are used in place of nonempty order ideals, then the unpunctured union formula in Section 2.2 and $2^{[n]} \setminus \mathcal{I}(\mathbb{P}) = D_0 \cup D_1$ hold verbatim.
3. Because inserting the zero column $\mathbf{0}$ into a defining set $D$ appends an identically zero coordinate to every codeword without changing support inclusions or linear combinations, $\mathcal{C}(\{\mathbf{0}\} \cup D)$ is minimal if and only if $\mathcal{C}(D)$ is minimal. Thus all minimality results in Section 3 hold identically for both $D_0 \cup D_1$ and $\{\mathbf{0}\} \cup D_0 \cup D_1$.

#### Compiling Lean Witnesses & Amended Identities
- **Witness that $\mathbf{0} \notin I(\mathbb{P})$ for nonempty order ideals** (`Papers.arxiv_2305_05317.zero_not_mem_orderSubIdealVecs` in [`PosetIdeals.lean`](Papers/arxiv_2305_05317/PosetIdeals.lean)):
  ```lean
  theorem zero_not_mem_orderSubIdealVecs (m l : ℕ) (B : Finset (Fin l)) :
      (0 : HierPoset m (m + l) → ZMod 2) ∉ orderSubIdealVecs m l B
  ```
- **Exact identities for both conventions** (`Papers.arxiv_2305_05317.orderSubIdealVecs_eq`, `Papers.arxiv_2305_05317.lowerSubIdealVecs_eq`, `Papers.arxiv_2305_05317.complOrderIdealSet_eq`, and `Papers.arxiv_2305_05317.complLowerIdealSet_eq` in [`PosetIdeals.lean`](Papers/arxiv_2305_05317/PosetIdeals.lean)):
  ```lean
  theorem complOrderIdealSet_eq {m l t : ℕ} (ht : 0 < t) (B : Fin t → Finset (Fin l))
      (hB : ∀ i : Fin t, (B i).Nonempty) :
      complOrderIdealSet m l B hB = insert 0 (definingSetD m l B)
  ```
- **Minimality invariance under zero-column insertion and transfer to the literal order-ideal complement** (`Papers.arxiv_2305_05317.isMinimalLinearCode_insert_zero_iff` in [`MinimalCodes.lean`](Papers/arxiv_2305_05317/MinimalCodes.lean) and `Papers.arxiv_2305_05317.complOrderIdealCode_isMinimal_iff` in [`TwoLevelCodes.lean`](Papers/arxiv_2305_05317/TwoLevelCodes.lean)):
  ```lean
  theorem isMinimalLinearCode_insert_zero_iff (D : Set (κ → F)) :
      IsMinimalLinearCode (setDefiningCode (insert 0 D)) ↔
        IsMinimalLinearCode (setDefiningCode D)
  ```

## Source & Attribution

- **Title**: *Minimal Linear Codes Constructed from hierarchical posets with two levels*
- **Authors / Creators**: X. Wu, W. Lu, X. P. Qin, and X. W. Cao (*Xia Wu, Wei Lu, Xupu Qin, and Xiwang Cao*)
- **Copyright Notice**: Copyright © 2023 X. Wu, W. Lu, X. P. Qin, and X. W. Cao
- **Source Link**: [https://arxiv.org/abs/2305.05317](https://arxiv.org/abs/2305.05317) (`arXiv:2305.05317v1`, submitted 2023-05-09)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
- **Legal Code**: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The source work and this formalization are provided "as is", without warranties of any kind, express or implied (see Section 5 of the CC BY 4.0 Legal Code at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Adaptation & Modification Notice**: The Lean 4 formalization in [`Papers/arxiv_2305_05317/`](Papers/arxiv_2305_05317/) and [`Papers/arxiv_2305_05317/`](.) together with this documentation are an AI-generated adaptation that translates the mathematical definitions, statements, and proofs of the source preprint into Lean 4.
- **Non-Endorsement Notice**: No endorsement of this formalization or adaptation by the original authors or copyright holders is implied.
