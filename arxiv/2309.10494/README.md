# Formalization of *On the amenable subalgebras of group von Neumann algebras* (`arXiv:2309.10494`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Tattwamasi Amrutam, Yair Hartman, and Hanna Oppelmayer, *"On the amenable subalgebras of group von Neumann algebras"*, proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *On the amenable subalgebras of group von Neumann algebras*
- **Author(s)**: Tattwamasi Amrutam, Yair Hartman, Hanna Oppelmayer
- **Copyright**: Copyright © 2023 Tattwamasi Amrutam, Yair Hartman, Hanna Oppelmayer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.10494v3 (`arXiv:2309.10494v3`); DOI: https://doi.org/10.1016/j.jfa.2024.110718; Journal of Functional Analysis
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All formalized definitions, intermediate lemmas, propositions, theorems, corollaries, examples, and joint witnesses compile with zero `sorry` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) only.
- Canonical shared carriers are reused from Mathlib, `TauCeti`, and `PaperLib`:
  - Concrete von Neumann algebras, `EffrosMarechal H`, and `SubVonNeumannAlgebra M` (`PaperLib.Analysis.VonNeumannAlgebra.EffrosMarechal`)
  - Group von Neumann algebras `groupVonNeumannAlgebra G`, left regular representation `leftRegularCLM G`, canonical trace `groupTrace G`, tracial conditional expectations `tracialCondExp`, and subgroup algebras `subgroupVonNeumannAlgebra G H` (`PaperLib.Analysis.OperatorAlgebraClassification.GroupVonNeumann`, `PaperLib.Analysis.VonNeumannAlgebra.TracialCondExp`)
  - Hypertraces `hypertraceSet`, extended hypertraces `extHypertraceSet`, and tracial amenability `IsAmenableTracial` (`PaperLib.Analysis.VonNeumannAlgebra.Hypertrace`)
  - Amenable radical `Group.amenableRadical`, probability states `ProbState`, hyperspace `CompactConvexProbStates`, universal Furstenberg boundary `Group.FurstenbergBoundary`, and the Bader–Duchesne–Lécureux lemma (`PaperLib.GroupTheory.Amenable.AmenableRadical`, `FurstenbergBoundary`)
  - Chabauty space of closed subgroups `TopologicalGroup.ChabautySubgroups G` (`PaperLib.Topology.Hyperspace.Chabauty`)

## Module Map

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2309_10494/` | Root umbrella re-exporting all six submodules |
| `Papers/arxiv-2309.10494/Defs.lean` | Definition 1.1 (`IsIRA`), Borel/conjugation action plumbing, Section 2 preliminaries (Eq. `(1)`, Props. 2.4–2.5), Definition 3.1 (`mTauInvariantStates`), and `mulEmbed` |
| `Papers/arxiv-2309.10494/MaximalAmenable.lean` | Lemma 3.2 (`singularity`), Proposition 3.3, Theorem A (`thm_maximalAmenableSubalgebra`), Corollary 3.4, and non-equivariant counterexample |
| `Papers/arxiv-2309.10494/ChabautySubalgebra.lean` | Proposition 4.1 (`continuous_subgroupToSubVNA`), Example 4.2 (`ira_of_irs`), Example 4.3 (`bernoulliIRA`), and empty/non-invariant counterexamples |
| `Papers/arxiv-2309.10494/NormalClosure.lean` | Lemma 4.4 (`normalClosure`, `normalClosure_measure_eq_one`, `smul_normalClosure_group_eq`), Remark 4.5 (`spanningSubgroup`), and Remark 4.6 (`HasInvariantSubgroupRigidity`) |
| `Papers/arxiv-2309.10494/ClosedAmenable.lean` | Proposition 4.7 (`isClosed_isAmenableTracial`, `isClosed_amenableSubalgebrasL`), `hypMap` and Eq. `(emb)`, Lemma 4.8 (`hypMap_smul`), and Proposition 4.9 (`upperSemicontinuous_hypMap_supportFun`, `measurable_hypMap`) |
| `Papers/arxiv-2309.10494/MainTheorem.lean` | Theorem B (`thm_maintheorem`), normal-closure containment & amenability, trivial-radical uniqueness (`eq_dirac_trivSubVNA_of_isAmenable_of_amenableRadical_eq_bot`), and joint witnesses |

## Paper-to-Lean Statement Correspondence

| Source item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| Definition 1.1 (`iras`) | `IsInvariantRandomSubalgebra`, `IsIRA` |
| Theorem A (`thm:maximalamenablesubalgebra`) | `amenableRadicalSubVNA`, `thm_maximalAmenableSubalgebra` |
| Theorem B (`thm:maintheorem`) | `thm_maintheorem`, `measure_le_amenableRadical_eq_one`, `normalClosure_le_amenableRadicalSubVNA`, `isAmenableSubgroupVN_normalClosure_of_ae_amenable` |
| Trivial-radical corollary (line 251) | `ae_eq_trivSubVNA_of_isAmenable_of_amenableRadical_eq_bot`, `eq_dirac_trivSubVNA_of_isAmenable_of_amenableRadical_eq_bot` |
| Definition 2.1 (`EM top`) & Eq. `(1)` (`exp`) | `EffrosMarechal.tendsto_atTop_iff_isEffrosMarechalLimit`, `tendsto_sotStar_tracialCondExp_eq1`, `tendsto_sotStar_groupCondExp_of_tendsto` |
| Definitions 2.2–2.3 & Proposition 2.4 (`keylink`) | `IsAmenableSubgroupVN`, `exists_extHypertrace_of_isAmenableTracial`, `exists_extHypertrace_gns_of_isAmenableTracial`, `exists_extHypertrace_group_of_isAmenable` |
| Proposition 2.5 (Furstenberg boundary) | `furstenbergBoundary_universal_and_kernel` |
| Definition 3.1 (`invstate`) & `mulEmbed` | `mTauInvariantStates`, `IsMTauInvariantState`, `mulEmbed`, `norm_mulEmbed_eq_of_isMinimal`, `conj_mulEmbed` |
| Lemma 3.2 (`singularity`) | `singularity`, `singularity_counterexample_without_equivariance` |
| Proposition 3.3 (`maximalamenable`) | `le_amenableRadical_of_invariant_of_amenable` |
| Corollary 3.4 (`subfactors`) | `isFactor_of_invariant_of_amenableRadical_eq_bot` |
| Proposition 4.1 (`ex:IRAfromIRS`) & Example 4.2 | `subgroupToSubVNA`, `continuous_subgroupToSubVNA`, `subgroupToSubVNA_smul`, `IsIRS`, `ira_of_irs` |
| Example 4.3 (`Ex: IRAs not coming from IRSs`) | `Lamplighter3`, `lamplighterAlg`, `lamplighterAlg_nontrivial_of_nonempty`, `lamplighterAlg_ne_subgroupVonNeumannAlgebra`, `lamplighterAlg_eq_inf`, `lamplighterAlg_smul`, `bernoulliIRA`, `isIRA_bernoulliIRA`, `bernoulliIRA_subgroups_measure_zero` |
| Lemma 4.4 (`normalclosure`) | `normalClosure`, `normalClosure_measure_eq_one`, `eq_normalClosure_of_minimal`, `smul_normalClosure_group_eq` |
| Remark 4.5 (`spanning`) | `memOpSet`, `measurableSet_memOpSet`, `spanningSubgroup`, `spanningSubgroup_normal_of_isIRA`, `subgroupVonNeumannAlgebra_spanningSubgroup_le_normalClosure` |
| Remark 4.6 (`ISR-property`) | `HasInvariantSubgroupRigidity`, `normalClosure_eq_subgroupVonNeumannAlgebra_of_isr` |
| Proposition 4.7 (`closedamenablecollection`) | `isClosed_isAmenableTracial`, `isClosed_isAmenableTracial_gns`, `isClosed_amenableSubalgebrasL` |
| `Hyp_X` embedding Eq. `(emb)` & Lemma 4.8 (`hyp eq`) | `hypMap`, `hypSpace`, `hypMap_smul`, `extHypertraceSet_smul_eq`, `exists_countable_isEmbedding_compactConvexProbStates`, `exists_countable_isEmbedding_hypSpace` |
| Proposition 4.9 (`measurable`) | `upperSemicontinuous_hypMap_supportFun`, `measurable_hypMap` |

## Formalization Notes

- **Weak-$*$ compactness without sequential extraction**: In the proofs of Proposition 4.7 (`main.tex:538`) and Proposition 4.9 (`main.tex:625`), the source extracts a convergent subsequence from a sequence of hypertraces in the state space $S(\mathbb{B}(H))$. When $H$ is infinite-dimensional, the weak-$*$ topology on $S(\mathbb{B}(H))$ is compact but not metrizable. The Lean formalization avoids subsequence extraction by working directly with weak-$*$ cluster points (`MapClusterPt`) of the sequence in the compact space `TauCeti.stateSpace (H →L[ℂ] H)`.
- **Support-function embedding range**: At `main.tex:587`, the product embedding maps into $\prod_n [0,1]$ whereas elements $f_n$ in the unit ball of $C(X)$ take values in $[-1,1]$ (matching `[0,1]` when restricted to $0 \le f_n \le 1$). In `ClosedAmenable.lean`, `supportFun` takes values in $[-\|f_n\|, \|f_n\|]$ (`supportFun_mem_Icc_norm`), preserving Hahn–Banach separation and topological embedding on `CompactConvexProbStates X`.
- **Statement discrepancies**: Three minor literal discrepancies in the compiled source are documented with compiling counterexamples and repaired statements in [Formalization Notes](#formalization-notes).

This document records discrepancies encountered when formalizing Tattwamasi Amrutam, Yair Hartman, and Hanna Oppelmayer, *"On the amenable subalgebras of group von Neumann algebras"* (`arXiv:2309.10494`, *J. Funct. Anal.* 2025, `main.tex`), together with compiling Lean 4 counterexamples on the canonical carriers and the corresponding repaired statements.

1. **Lemma 3.2 (`singularity`, `main.tex:367`) — Omitted $\Gamma$-equivariance of the $C(X) \subseteq \mathbb{B}(\ell^2(\Gamma))$ embedding.**
   - *Source statement*: Assumes an arbitrary embedding $C(X) \subseteq \mathbb{B}(\ell^2(\Gamma))$ without requiring $\Gamma$-equivariance ($\lambda(g)^* \pi(f) \lambda(g) = \pi(f \circ g)$), although the surrounding construction (`main.tex:364`) uses the covariant multiplication representation and the proof (`main.tex:380`) rewrites $\lambda(s)^* f = (s^{-1}.f)\lambda(s)^*$.
   - *Counterexample*: `Papers.arxiv_2309_10494.singularity_counterexample_without_equivariance` in [`MaximalAmenable.lean`](Papers/arxiv_2309_10494/MaximalAmenable.lean) constructs $G = \mathbb{Z}/3\mathbb{Z} \times \mathbb{Z}/3\mathbb{Z}$, $M = L(H)$ for $H = \mathbb{Z}/3\mathbb{Z} \times \{0\}$, $X = \mathbb{Z}/3\mathbb{Z}$ with minimal first-coordinate translation action, and the injective unital $*$-homomorphism $\pi(f)\delta_{(a,b)} = f(b)\delta_{(a,b)}$. Using the $M$-hypertrace $\psi(T) = \frac{1}{3}\sum_{u \in \mathbb{Z}/3\mathbb{Z}} \langle \delta_{(u,0)}, T\delta_{(u,0)}\rangle$, one has $s \cdot 0 = 1 \neq 0$ for $s = (1,0) \neq 0$ and $\delta_0 \in S^M_{\tau_0}(C(X))$, while $\tau_0(\lambda(s)\lambda(s)^*) = 1 \neq 0$.
   - *Repair*: `Papers.arxiv_2309_10494.singularity` adds the equivariance hypothesis `heqv : ∀ (g : G) (f : C(X, ℂ)), star (leftRegularCLM G g) * π f * leftRegularCLM G g = π (f.comp ⟨(g • ·), continuous_const_smul g⟩)` (satisfied by `mulEmbed` via `conj_mulEmbed`).

2. **Example 4.3 (`Ex: IRAs not coming from IRSs`, `main.tex:449, 458`) — Empty subset $S = \emptyset$ in $\mathcal{M}_S$.**
   - *Source statement*: States for any $S \subseteq \mathbb{Z}$ that $\mathcal{M}_S$ is a nontrivial von Neumann subalgebra of $L(\Lambda_S)$ and that there is no subgroup $K \le \Gamma$ with $\mathcal{M}_S = L(K)$.
   - *Counterexample*: `Papers.arxiv_2309_10494.lamplighterAlg_empty_eq_bot` in [`ChabautySubalgebra.lean`](Papers/arxiv_2309_10494/ChabautySubalgebra.lean) proves `lamplighterAlg ∅ = ⊥` and `lamplighterAlg ∅ = subgroupVonNeumannAlgebra Lamplighter3 ⊥` ($\mathbb{C}\cdot 1 = L(\{e\})$). Since $\{\emptyset\}$ has Bernoulli measure $0$, the pushforward IRA claim (`bernoulliIRA_subgroups_measure_zero`) is unaffected.
   - *Repair*: `lamplighterAlg_nontrivial_of_nonempty` and `lamplighterAlg_ne_subgroupVonNeumannAlgebra` assume `S.Nonempty`.

3. **Example 4.3 (`Ex: IRAs not coming from IRSs`, `main.tex:460`) — Typographical $\Gamma$-invariance of $\mathcal{M}_S$ for general $S$.**
   - *Source statement*: Literally states *"Moreover, $\mathcal{M}_S$ is clearly $\Gamma$-invariant"* (for arbitrary $S \subseteq \mathbb{Z}$, a typographical slip for $\mathcal{M}_{\mathbb{Z}}$, which is what `main.tex:472` uses and `main.tex:449` states as invariance of the family $\{\mathcal{M}_S : S \subset \mathbb{Z}\}$).
   - *Counterexample*: `Papers.arxiv_2309_10494.lamplighterAlg_singleton_zero_not_invariant` in [`ChabautySubalgebra.lean`](Papers/arxiv_2309_10494/ChabautySubalgebra.lean) proves that the shift generator $g = (0,1) \in \Gamma$ satisfies $g \cdot \mathcal{M}_{\{0\}} = \mathcal{M}_{\{-1\}} \neq \mathcal{M}_{\{0\}}$.
   - *Repair*: `lamplighterAlg_smul` establishes equivariance $g \cdot \mathcal{M}_S = \mathcal{M}_{g \cdot S}$ for all $g \in \Gamma$ and $S \subseteq \mathbb{Z}$, yielding invariance at $S = \mathbb{Z}$.
