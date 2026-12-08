# Common Transversals and Complements in Abelian Groups

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Stefanos Aivazidis, Maria Loukaki, and Benjamin Sambale,
*Common transversals and complements in abelian groups* (`arXiv:2308.06559v1`).

## Formalization Notes

Formalization notes for statements and proof steps in
`main.tex` (`arXiv:2308.06559v1`, submitted 2023-08-12) that require
an additional or explicit hypothesis beyond the literal text.

### 1. Theorem B (`main.tex`, lines 199–208)

- **Source statement (`arXiv:2308.06559v1`)**: Let $G$ be a finite abelian group with cyclic
  subgroups $A, B, C$ of the same order. The theorem states that $A, B, C$ do not share a common
  transversal in $G$ if and only if $A$ has even order and
  $$A_2 B_2 C_2 / I = A_2 / I \times B_2 / I = A_2 / I \times C_2 / I = B_2 / I \times C_2 / I,$$
  where $I \coloneqq A_2 \cap B_2 \cap C_2$.
- **Note**: The displayed quotient equation omits the nontriviality condition
  $A_2 B_2 C_2 / I \ne 1$ (equivalently $I < A_2$, compare Lemma 4.1 at `main.tex` line
  623, where $\ne 1$ is stated explicitly). Whenever $A, B, C$ have equal even order and share the
  same Sylow $2$-subgroup $A_2 = B_2 = C_2$, we have $I = A_2 = B_2 = C_2$ and
  $A_2 B_2 C_2 / I = 1$, so the internal direct-product equalities $1 = 1 \times 1$ hold trivially
  even though $A, B, C$ admit a common transversal (and in fact a common complement).
- **Compiling Lean counterexample**:
  `Papers.arxiv_2308_06559.thmB_literal_counterexample` (`ThreeCyclic.lean`) constructs three
  pairwise distinct cyclic subgroups $A = \langle(1, 1, 0)\rangle$,
  $B = \langle(1, 0, 1)\rangle$, and $C = \langle(1, 1, 1)\rangle$ of equal even order $6$ in
  $G = \mathbb{Z}/2\mathbb{Z} \times \mathbb{Z}/3\mathbb{Z} \times \mathbb{Z}/3\mathbb{Z}$. All
  standing and local hypotheses of Theorem B hold and the three quotient pairs are
  complementary in $A_2 B_2 C_2 / I = 1$, yet $H = \langle(0, 1, 2)\rangle$ is a common complement
  (and hence a common transversal) of $A, B, C$ in $G$.
- **Sharp amended statement**:
  `Papers.arxiv_2308_06559.commonTransversals_finThree_eq_empty_iff` (and the equivalent concise
  form `commonTransversals_finThree_eq_empty_iff_nontrivial` in `ThreeCyclic.lean`) adds
  `Nontrivial (↥X ⧸ I)`, i.e. $A_2 B_2 C_2 / I \ne 1$, which makes the biconditional valid in full
  generality (and in fact already implies that $|A|$ is even).

### 2. Corollary 3.3 (`main.tex`, lines 383–411)

- **Source statement and proof (`arXiv:2308.06559v1`)**: The corollary states that if
  $A_1, \dots, A_t$ are homocyclic subgroups of the same order of a finite abelian group $G$ and
  the smallest prime divisor of $|A_1|$ is at least $t$, then $A_1, \dots, A_t$ have a common
  transversal in $G$. Its proof (`main.tex`, lines 390–411) sets $K = A_1 \cdots A_t$ and asserts
  that:
  1. $\exp(K) = \exp(A_1)$ (`main.tex`, line 396),
  2. each $A_i$ is complemented in $K$ (`main.tex`, lines 393–406), and
  3. Theorem A applies to $A_1, \dots, A_t$ in $K$ to yield a common complement
     in $K$ (`main.tex`, lines 407–408).
- **Note**: Homocyclic groups of the same order need not be isomorphic (for example,
  $C_3 \times C_3$ and $C_9$ are both homocyclic of order $9$). Without assuming that
  $A_1, \dots, A_t$ are pairwise isomorphic, all three intermediate assertions in the proof fail:
  $\exp(K) \ne \exp(A_1)$, $A_1$ has no complement in $K$, Theorem A's isomorphism hypothesis does
  not hold, and $\mathcal{X}_K(A_1, \dots, A_t) = \emptyset$.
- **Compiling Lean counterexamples**:
  - `Papers.arxiv_2308_06559.cor_homocyclic_proof_counterexample_t_two` (`Homocyclic.lean`): for
    $t = 2$ in $G = \mathbb{Z}/9\mathbb{Z} \times \mathbb{Z}/3\mathbb{Z}$ with
    $A_0 \cong C_3 \times C_3$ and $A_1 \cong C_9$ (both homocyclic of order $9$, prime $p = 3 \ge 2$),
    $K = G$, $\exp(K) = 9 \ne 3 = \exp(A_0)$, $A_0$ is not complemented in $K$, and
    $\mathcal{X}_K(A_0, A_1) = \emptyset$.
  - `Papers.arxiv_2308_06559.cor_homocyclic_proof_counterexample_t_three` (`Homocyclic.lean`):
    for $t = 3$ and $p = 3 \ge 3$ in
    $G = \mathbb{Z}/9\mathbb{Z} \times \mathbb{Z}/3\mathbb{Z} \times \mathbb{Z}/3\mathbb{Z}$ with
    $A_0 \cong C_3 \times C_3$ and $A_1, A_2 \cong C_9$, $K = G$, $\exp(K) = 9 \ne 3 = \exp(A_0)$,
    $A_0$ is not complemented in $K$, and $\mathcal{X}_K(A_0, A_1, A_2) = \emptyset$.
- **Sharp amended statements**:
  Adding the intended pairwise-isomorphism hypothesis (`∀ i j, Nonempty (A i ≃* A j)`) restores the
  full proof: `Papers.arxiv_2308_06559.commonComplements_sup_nonempty_of_isHomocyclic_pairwise_iso`
  proves the existence of a common complement in $K = \bigsqcup_i A_i$, and
  `commonTransversals_nonempty_of_isHomocyclic_pairwise_iso` (with $t = 3$ odd-order specialization
  `commonTransversals_nonempty_finThree_of_isHomocyclic_pairwise_iso`) concludes that a common
  transversal exists in $G$. Without pairwise isomorphism, the unconditional cases $t \le 2$
  (`commonTransversals_nonempty_of_card_le_two`) and squarefree $|A_i|$
  (`commonTransversals_nonempty_of_isHomocyclic_squarefree`) are also proved in `Homocyclic.lean`.

### 3. Theorem 4.2(ii) (`main.tex`, lines 636–653)

- **Source statement (`arXiv:2308.06559v1`)**: For cyclic subgroups $A, B, C$ of order $2^n$ of a
  finite abelian $2$-group $G = ABC$ with $A \cap B = A \cap C = 1$, $|A \cap BC| = 2^m$, and
  $|B \cap C| = 2^k$, when $k = 0$, case (i) treats $m = 0$ (a common complement exists) and
  case (ii) states that if $m = n$, then there is no common transversal.
- **Note**: Case (ii) implicitly assumes $0 < n$ (equivalently $G \ne 1$, matching the
  nontriviality condition of Lemma 4.1 invoked in its proof). When $n = 0$, we have $m = n = 0$
  and $A = B = C = G = 1$, which falls into case (i) and trivially admits the common complement
  $1$.
- **Formalization**:
  `Papers.arxiv_2308_06559.commonTransversals_eq_empty_of_isPGroup_two_m_eq_n`
  (`TwoGroupConstructions.lean`) and the combined classification
  `Papers.arxiv_2308_06559.three_cyclic_twoGroup_classification` (`ThreeCyclic.lean`) state the
  `0 < n` side condition explicitly in case (ii) so that cases (i)–(iii) partition all pairs
  $(m, n)$ with $0 \le m \le n$ without overlap.

## Source & Attribution

- **Title**: *Common transversals and complements in abelian groups*
- **Author(s)**: Stefanos Aivazidis, Maria Loukaki, Benjamin Sambale
- **Copyright**: Copyright © 2023 Stefanos Aivazidis, Maria Loukaki, Benjamin Sambale (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.06559v1 (`arXiv:2308.06559v1`); DOI: https://doi.org/10.1007/s10801-024-01299-x; Journal of Algebraic Combinatorics, 59, Pages 581-595, 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all 24 theorems, propositions, lemmas, and corollaries in
`main.tex` (`arXiv:2308.06559v1`), together with sharpness examples,
non-vacuity witnesses on concrete finite abelian groups, and compiling counterexamples and
side-condition clarifications recorded in `## Formalization Notes`.

- **Namespace**: All declarations live inside `namespace Papers.arxiv_2308_06559` and are
  re-exported by `Papers/arxiv_2308_06559/`.
- **Canonical carriers**: Built directly on `Mathlib` (`Subgroup.IsComplement`,
  `Subgroup.IsComplement'`, `CommGroup.primaryComponent`, `IsPGroup`, `IsCyclic`,
  `Monoid.exponent`), `TauCeti` (Krull–Schmidt exchange, local complements, primary component
  cardinality), and `PaperLib` (`Subgroup.IsCommonLeftTransversal`, `Subgroup.ohm`,
  `AddCommGroup.HasConstantSocleHeight`, finite abelian maximal cyclic splitting, primary Ulm
  decomposition, and invariant factors).

## Module Structure and Source Correspondence

| Module | Source section / results | Key declarations (in `Papers.arxiv_2308_06559`) |
|:--- |:--- |:--- |
| `Defs.lean` | §2 notation; Lemmas 2.1–2.4, Corollary 2.5 | `gammaSubgroup`, `commonTransversals`, `commonComplements`, `preimage_subtype_mem_commonTransversals`, `commonTransversals_nonempty_iff_iSup`, `mem_commonTransversals_image_quotient_iff`, `commonTransversals_nonempty_iff_quotient`, `complementPrimaryEquiv`, `commonComplementsPrimaryEquiv`, `commonComplements_nonempty_iff_forall_prime` |
| `Complements.lean` | §1 & §3: Lemma 3.1, Corollary 3.2, Theorem A; $D_8$ and $(p+1)$-subgroup witnesses | `exists_iSupIndep_isCyclic_isPGroup_eq_top`, `isComplement'_iff_exists_bijective_proj_pi`, `commonComplements_nonempty_of_isPGroup_isCyclic`, `commonComplements_nonempty_of_isComplemented_iso`, `dihedralGroup_four_commonComplements_empty`, `exists_commonTransversals_eq_empty_sharpness_p_add_one` |
| `Homocyclic.lean` | §2–3: homocyclic groups and Corollary 3.3 (repaired + counterexamples) | `IsHomocyclic`, `IsAddHomocyclic`, `isHomocyclic_iff_exists_fin_zmod`, `isHomocyclic_iff_forall_prime_hasConstantSocleHeight`, `commonComplements_sup_nonempty_of_isHomocyclic_pairwise_iso`, `commonTransversals_nonempty_of_isHomocyclic_pairwise_iso`, `commonTransversals_nonempty_of_card_le_two`, `commonTransversals_nonempty_of_isHomocyclic_squarefree`, `cor_homocyclic_proof_counterexample_t_two`, `cor_homocyclic_proof_counterexample_t_three` |
| `Counting.lean` | §3 (Part 2a): Lemma 3.4, Corollary 3.5, Lemma 3.6, Corollary 3.7 | `complementEquivMonoidHom`, `natCard_hom_comm`, `natCard_complement_eq_quotient_hom`, `natCard_complement_eq_hom_quotient`, `natCard_complement_eq_prod_natCard_gammaSubgroup`, `natCard_commonComplements_of_iSupIndep`, `natCard_commonComplements_of_isCyclic_iSupIndep` |
| `LowerBounds.lean` | §3 (Part 2b): Proposition 3.8, Corollary 3.9, Theorem 3.10, Corollary 3.11 | `natCard_commonComplements_pair_of_not_disjoint`, `natCard_commonComplements_pair_of_disjoint`, `natCard_commonComplements_pair_of_isPGroup_isCyclic_eq_exponent`, `totient_div_index_le_commonComplement_proportion`, `one_sub_inv_le_commonComplement_proportion`, `natCard_commonComplements_lowerBound_int`, `natCard_commonComplements_lowerBound`, `natCard_commonComplements_lowerBound_card` |
| `TwoGroupConstructions.lean` | §4 (Part 1): Lemma 4.1 and Theorem 4.2 ($k = 0$ cases (i)–(iii)) | `commonTransversals_eq_empty_of_sylowTwo_direct_product`, `commonComplements_nonempty_of_isPGroup_two_m_zero`, `commonTransversals_eq_empty_of_isPGroup_two_m_eq_n`, `commonComplements_eq_empty_of_isPGroup_two_lt`, `twoGroupTransversalPerm`, `twoGroupCyclicSet`, `twoGroupCyclicSet_mem_commonTransversals`, `commonTransversals_nonempty_of_isPGroup_two_lt`, `twoGroupCyclicSet_zmod_witness` |
| `ThreeCyclic.lean` | §1 & §4 (Part 2): full Theorem 4.2, Corollary 4.3, repaired Theorem B, counterexample, and witness | `commonComplements_nonempty_of_isPGroup_two_k_pos`, `three_cyclic_twoGroup_classification`, `commonTransversals_finThree_nonempty_iff_forall_prime`, `commonTransversals_finThree_eq_empty_iff`, `commonTransversals_finThree_eq_empty_iff_nontrivial`, `thmB_literal_counterexample`, `thmB_obstructed_witness` |
| `Constructions.lean` | §5: Theorem 5.1, Corollary 5.2, Theorem 5.3 | `iSupProdCommonTransversal_mem_commonTransversals`, `commonTransversals_insert_nonempty_of_disjoint_iSup`, `pairProdCommonTransversal_mem_commonTransversals`, `commonTransversals_finThree_nonempty_of_disjoint_sup`, `oddPrimePowerCyclicSet`, `oddPrimePowerCyclicSet_mem_commonTransversals`, `exists_generators_and_commonTransversal_odd_prime_pow`, `oddPrimePowerCyclicSet_zmod_witness` |

## Building

```bash
lake build
```
