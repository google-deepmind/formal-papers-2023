# Additive Invariants of Open Petri Nets (`arXiv:2303.01643`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Benjamin Merlin Bumpus, Sophie Libkind, Jordy Lopez Garcia, Layla Sorkatti,
and Samuel Tenka, *Additive Invariants of Open Petri Nets*, `arXiv:2303.01643` (published in
*Compositionality*, Volume 7, 2025, DOI `10.46298/compositionality-7-4`).

## Scope & Verification

All definitions, lemmas, theorems, remarks, and concrete figure-based examples in the compiled
source of `arXiv:2303.01643` are formalized inside `namespace Papers.arxiv_2303_01643` and proved
completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no
additional axioms or external assumptions.

The reusable category-theoretic foundations (delooping symmetric monoidal categories `SingleObj M`,
concrete pushouts in `FintypeCat`, cospan and monic-cospan symmetric monoidal categories, and the
Fong–Spivak Frobenius generation of `Cospan` in `FinSet` via non-crossing cospan factorizations)
are formalized in `PaperLib/CategoryTheory/DecoratedCospan/`.

Three minor index-transposition discrepancies in the compiled source text (`03-decomposition.tex:271`,
`04-invariants.tex:127`, and `04-invariants.tex:134`) are formally documented with counterexample
witnesses and exact consistent statements in [Formalization Notes](#formalization-notes). In addition, in Section 4.1
we establish boundary-net vanishing purely compositionally before proving Theorem 4.3
(`all_invariants_are_additive`), and then deduce full transitionless vanishing (`lemma_transitionless`)
from `generating_transitionless_petris` without any circular reliance on tensor additivity.

## Module Map

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2303_01643/` | Umbrella module re-exporting all submodules below. |
| `Papers/arxiv_2303_01643/PetriNet.lean` | Finite Petri nets, input/output arc counts, species participation, disjoint unions, and isomorphisms (§1). |
| `Papers/arxiv_2303_01643/AtomicPetri.lean` | Atomic Petri nets, `P_{m,n}`, body types `β`, canonical `P_β`, bijection with atomic isomorphism classes, and transition counters (§2.3). |
| `Papers/arxiv_2303_01643/OpenPetriRep.lean` | Open Petri net representatives, pushout composition, disjoint-union tensor product, monic legs, and representative isomorphisms (§2.1). |
| `Papers/arxiv_2303_01643/OpenPetri.lean` | Symmetric monoidal categories `OPetri` and `MOPetri`, forgetful and transitionless functors, `BN = SingleObj (Multiplicative ℕ)`, and transition counters (§2.1, §4). |
| `Papers/arxiv_2303_01643/BoundaryAndBody.lean` | Transitionless Frobenius generators, Lemma 2.2 (`generating_transitionless_petris`), boundary nets `η_S`/`ε_S`, Remark 2.4 identities, body nets `𝒫_{m,n}`/`𝒫_β`, and Remark 2.10 (§§2.2–2.3). |
| `Papers/arxiv_2303_01643/Decomposition.lean` | Lemma 3.1 (`lemma_extract_net`, `mope_extract_net`), Lemma 3.2 & Remarks 3.3–3.5 (`lemma_decomp_atomic`, `mope_decomp_atomic`, permutation invariance), and Lemma 3.7 (`lemma_decomp`) (§3). |
| `Papers/arxiv_2303_01643/OPetriInvariants.lean` | Lemma 4.2 (`lemma_transitionless`), Theorem 4.3 (`all_invariants_are_additive`), Lemma 4.4 (`lemma_Fmn_functorial`), Theorem 4.6 (`open_petri_main_thm`, uniqueness, and swapped-index erratum counterexample) (§§4.1–4.2). |
| `Papers/arxiv_2303_01643/MOPetriInvariants.lean` | Lemma 4.7 (`lemma_body_type_functor`), Lemma 4.8 (`boundaryTypeFunctor`, `IsBoundaryPair`, non-monoidal sharpness witness), Lemma 4.9 (`lemma_functor_implies_condition_a`, `lemma_functor_implies_condition_b`), Lemma 4.10 (`lemma_moo`), and Theorem 4.11 (`mope_invariant_classification`, uniqueness) (§4.3). |
| `Papers/arxiv_2303_01643/Examples.lean` | Electrolysis (§1), Figure `fig:atomic-examples` (a)–(d), boundary/body net figures, Section 3 mope and open Petri examples, and Section 4.2 arc-count computations. |

## Paper-to-Lean Index

| Paper Item | Compiled Source | Lean Declaration (`Papers.arxiv_2303_01643.*`) |
| --- | --- | --- |
| Petri net, input/output arcs | `01-intro.tex:19-33` | `PetriNet`, `PetriNet.inputArcs`, `PetriNet.outputArcs` |
| Open Petri nets `OPetri` & `MOPetri` | `02-opetri.tex:4-72` | `OPetri`, `MOPetri`, `OPetri.toCospan`, `OPetri.ofCospan` |
| Transitionless Petri net `0_S` | `02-opetri.tex:80-82` (`def:no-transition-initial-legs`) | `PetriNet.empty`, `OPetri.isTransitionless` |
| Lemma 2.2 (Transitionless generation) | `02-opetri.tex:86-97` (`lem:generating-transitionless-petris`) | `generating_transitionless_petris` |
| Boundary mope nets `η_S`, `ε_S` & Remark 2.4 | `02-opetri.tex:102-136` (`def:boundary-nets`, `rem01`) | `OPetri.boundaryEta`, `OPetri.boundaryEpsilon`, `MOPetri.boundaryEta`, `MOPetri.boundaryEpsilon` |
| Atomic Petri nets, `P_{m,n}`, body types `P_β` | `02-opetri.tex:145-256` (`def:body-type`, `rmk:atomic`) | `PetriNet.IsAtomic`, `PetriNet.pMN`, `PetriNet.BodyType`, `PetriNet.pBody`, `OPetri.bodyNetMN`, `OPetri.bodyNet`, `OPetri.mk_idCospanRep_single_trans_eq_bodyNet_tensor_id` |
| Lemma 3.1 (Extract identity-cospan net) | `03-decomposition.tex:11-58` (`lem:extract-net`) | `lemma_extract_net`, `mope_extract_net` |
| Lemma 3.2 & Remarks 3.3–3.5 | `03-decomposition.tex:65-105` (`lemma:decomp-atomic`, `rmk:decomp-order`) | `lemma_decomp_atomic`, `mope_decomp_atomic`, `decomp_atomic_perm`, `mope_decomp_atomic_perm` |
| Lemma 3.7 (Decomposition into `P_{m,n}`) | `03-decomposition.tex:157-262` (`lemma:decomp`) | `lemma_decomp` |
| Definition 4.1 (Additive invariant) | `04-invariants.tex:5-7` (`def:additive-invariant`) | `BN`, `IsAdditiveInvariant`, `mopeIsAdditiveInvariant` |
| Lemma 4.2 (Transitionless vanishing) | `04-invariants.tex:46-69` (`lem:transitionless`) | `lemma_transitionless`, `valAdd_eq_zero_of_isTransitionless` |
| Theorem 4.3 (Every invariant is additive) | `04-invariants.tex:73-109` (`thm:all-invariants-are-additive`) | `all_invariants_are_additive`, `instMonoidalOfOPetriFunctor` |
| Lemma 4.4 (Functoriality of `F_{m,n}`) | `04-invariants.tex:116-123` (`lemma:Fmn-functorial`) | `arcCountFunctor`, `lemma_Fmn_functorial` |
| Theorem 4.6 (Classification on `OPetri`) | `04-invariants.tex:133-164` (`thm:open-petri-main-thm`) | `open_petri_main_thm`, `open_petri_main_thm_valAdd`, `open_petri_classification_unique` |
| Lemma 4.7 (Body-type functor `F_β`) | `04-invariants.tex:177-184` (`lem:body-type-functor`) | `bodyTypeFunctor`, `lemma_body_type_functor` |
| Lemma 4.8 (Boundary-type functor `F_{a,z}`) | `04-invariants.tex:188-228` (`lem:boundary-type-functor`, `eq:az-condition`) | `IsBoundaryPair`, `boundaryTypeFunctor`, `exists_non_monoidal_mope_functor` |
| Lemma 4.9 (Boundary condition & transitionless formula) | `04-invariants.tex:233-259` (`lem:functor-implies-condition`) | `lemma_functor_implies_condition_a`, `lemma_functor_implies_condition_b` |
| Lemma 4.10 (Endomorphism whiskering invariance) | `04-invariants.tex:263-294` (`lem:moo`) | `lemma_moo` |
| Theorem 4.11 (Classification on `MOPetri`) | `04-invariants.tex:298-341` (`thm:mope-invariant-classification`) | `mope_invariant_classification`, `mope_invariant_classification_eq`, `mope_invariant_classification_unique` |

## Source & Attribution

- **Title**: *Additive Invariants of Open Petri Nets*
- **Author(s)**: Benjamin Merlin Bumpus, Sophie Libkind, Jordy Lopez Garcia, Layla Sorkatti, Samuel Tenka
- **Copyright**: Copyright © 2025 Benjamin Merlin Bumpus, Sophie Libkind, Jordy Lopez Garcia, Layla Sorkatti, Samuel Tenka (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.01643 (`arXiv:2303.01643v2`); DOI: https://doi.org/10.46298/compositionality-7-4; Compositionality, Volume 7 (2025) (July 25, 2025) compositionality:14111
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

Compiled source: *Additive Invariants of Open Petri Nets* by Benjamin Merlin Bumpus, Sophie
Libkind, Jordy Lopez Garcia, Layla Sorkatti, and Samuel Tenka (`arXiv:2303.01643`, published in
*Compositionality*, Volume 7, 2025, DOI `10.46298/compositionality-7-4`).

All three items below are minor index-transposition discrepancies between input and output arc
counts; every main theorem holds once the paper's primary `(m inputs, n outputs)` convention
(`02-opetri.tex:150`, `04-invariants.tex:117`, and `04-invariants.tex:146`) is applied
consistently.

### 1. Theorem 4.6 (`\label{thm:open-petri-main-thm}`, `04-invariants.tex:134`)

- **Compiled statement**: Defines `F_{m,n} : OPetri → Bℕ` as mapping each open Petri net to the
  number of transitions with "`n` input arcs and `m` output arcs", while simultaneously asserting
  `G(-) = ∑_{m,n ∈ ℕ} G(𝒫_{m,n}) F_{m,n}(-)` where `𝒫_{m,n}` (`02-opetri.tex:150,246`) has `m`
  input arcs and `n` output arcs.
- **Discrepancy**: With the swapped definition of `F_{m,n}`, `F_{m,n}(𝒫_{m',n'})` equals `1` when
  `m = n'` and `n = m'` rather than `m = m'` and `n = n'`. Taking `G = F_{1,2}` (counting 1 input
  arc and 2 output arcs) on `𝒫_{1,2}` yields `G(𝒫_{1,2}) = 1` whereas the swapped linear
  combination evaluates to `G(𝒫_{2,1}) = 0`.
- **Formal witness**: `Papers.arxiv_2303_01643.open_petri_swapped_indices_counterexample` and
  `Papers.arxiv_2303_01643.not_open_petri_main_thm_swapped_indices` in
  `Papers/arxiv_2303_01643/OPetriInvariants.lean` (standard Lean axioms).
- **Consistent statement formalized**: Using `F_{m,n}` for `m` input arcs and `n` output arcs
  (matching Lemma 4.4 at `04-invariants.tex:117` and the proof at `04-invariants.tex:146`), the
  classification and uniqueness are proved in `Papers.arxiv_2303_01643.open_petri_main_thm` and
  `Papers.arxiv_2303_01643.open_petri_classification_unique`.

### 2. Example after Lemma 3.7 (`03-decomposition.tex:271`)

- **Compiled statement**: For the open Petri net in Figure `fig:example-petri` (`example-net.tex`,
  decomposed in `decomp-net1.eps`), the text states: "Since `α` and `γ` both have one input arc and
  two output arcs, `𝒢_1` and `𝒢_3` are both decorated with the atomic Petri net `P_{1,2}`."
- **Discrepancy**: Both `example-net.tex:51-58` and `decomp-net1.eps` have arrows `A → α`, `B → α`,
  and `α → C`, so `α` has **2 input arcs and 1 output arc** (`P_{2,1}`), while `γ` has 1 input arc
  and 2 output arcs (`P_{1,2}`).
- **Formal witness**: `Papers.arxiv_2303_01643.examplePetriNet_alpha_arcs`,
  `Papers.arxiv_2303_01643.exampleOpen_countArcs_2_1`,
  `Papers.arxiv_2303_01643.exampleOpen_countArcs_1_2`, and
  `Papers.arxiv_2303_01643.exampleOpen_alpha_not_p12` in `Papers/arxiv_2303_01643/Examples.lean`
  (standard Lean axioms).

### 3. Example after Lemma 4.4 (`04-invariants.tex:127`)

- **Compiled statement**: For the same open Petri net in Figure `fig:example-petri`, the text
  correctly notes that `α` has two input arcs and one output arc, and then writes "and so `F_{1,2}`
  applied to this open Petri net is `1`", followed by an incomplete clause for `γ` ("has one input
  arce and two output arcs t").
- **Discrepancy**: Under Lemma 4.4 (`04-invariants.tex:117`), `F_{m,n}` counts `m` input arcs and
  `n` output arcs, so `α` contributes `F_{2,1} = 1`, `β` contributes `F_{1,1} = 1`, and `γ`
  contributes `F_{1,2} = 1`.
- **Formal witness**: `Papers.arxiv_2303_01643.exampleOpen_countArcs_2_1`,
  `Papers.arxiv_2303_01643.exampleOpen_countArcs_1_1`,
  `Papers.arxiv_2303_01643.exampleOpen_countArcs_1_2`, and
  `Papers.arxiv_2303_01643.exampleOpen_countArcs_other` in
  `Papers/arxiv_2303_01643/Examples.lean` (standard Lean axioms).
