# A Topological Proof of the Gibbard–Satterthwaite Theorem (`arXiv:2309.03123v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Yuliy Baryshnikov and Joseph Root, *A Topological Proof of the Gibbard-Satterthwaite Theorem* (`arXiv:2309.03123v1`).

## Formalization Notes

The notes below record discrepancies between statements in Yuliy Baryshnikov and Joseph Root, *A Topological Proof of the Gibbard-Satterthwaite Theorem* (`arXiv:2309.03123v1`), and the statements formalized in Lean 4.

### 1. Nerve Lemma Separation / Paracompactness Hypotheses

- **Source location**: `main.tex:129-131` (`\label{lemma: nerve lemma}` in `arXiv:2309.03123v1`).
- **Source statement**: *"Given a topological space $X$ and a good covering $U$, let $N_U$ be the nerve associated to this covering. Then $N_U$ and $X$ are homotopy equivalent."* (A good covering is defined at `main.tex:127` as an open covering whose nonempty intersections are contractible.)
- **Note**: Without a paracompactness and Hausdorff separation assumption on $X$ (such as `[T2Space X] [ParacompactSpace X]`, matching Corollary 4G.3 of Hatcher 2002 cited at `main.tex:113`), the statement does not hold on arbitrary finite topological spaces.
- **Counterexample (`Papers/arxiv_2309_03123/CoversAndNerves.lean`)**:
  `FinitePseudocircle` is the 6-point non-Hausdorff space with three open sets `finitePseudocircleCover i` (`i : Fin 3`). We prove that `finitePseudocircleCover` is a good open cover (`isOpen_finitePseudocircleCover`, `iUnion_finitePseudocircleCover_eq_univ`, `contractibleSpace_iInter_finitePseudocircleCover`) whose nerve realization is homeomorphic to $S^1$, whereas `isEmpty_homotopyEquiv_coveringNerve_finitePseudocircle` proves that no homotopy equivalence exists between `Realization (coveringNerve finitePseudocircleCover)` and `FinitePseudocircle` (since every continuous map from `FinitePseudocircle` to a $T_1$ space is constant).
- **Amended formalization**: `Papers.arxiv_2309_03123.nerve_lemma` and `Papers.arxiv_2309_03123.nerve_lemma_of_nonempty` include `[T2Space X] [ParacompactSpace X]`, which hold for every metric space and in particular for the open manifold $M \subseteq \mathbb{R}^{nN}$ used in Section 4.2.

## Source & Attribution

- **Title**: *A Topological Proof of The Gibbard-Satterthwaite Theorem*
- **Author(s)**: Yuliy Baryshnikov, Joseph Root
- **Copyright**: Copyright © 2023 Yuliy Baryshnikov, Joseph Root (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.03123 (`arXiv:2309.03123v1`); arXiv econ.TH (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results in `Papers.arxiv_2309_03123` (along with the supporting reusable theories in `PaperLib.Combinatorics.SocialChoice`, `PaperLib.AlgebraicTopology.SimplicialComplex.OpenNerveHomotopy`, and `PaperLib.AlgebraicGeometry.NoriConnectivityLefschetz.OpenSubspaceAvoidance`) are proved entirely **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms.

## Module Structure

- [`Papers/arxiv_2309_03123/`](Papers/arxiv_2309_03123/) — root export umbrella importing all five modules.
- [`CoversAndNerves.lean`](Papers/arxiv_2309_03123/CoversAndNerves.lean) — Nerve Lemma (`nerve_lemma`, with paracompact Hausdorff counterexample `FinitePseudocircle`), covers and nerves $N_P$, $N_{\mathscr{P}}$, $N_A$, the induced simplicial map $f^s : N_{\mathscr{P}} \to N_A$, and $|N_A| \simeq_t S^{n-2}$.
- [`SubspaceArrangement.lean`](Papers/arxiv_2309_03123/SubspaceArrangement.lean) — Zero-sum utility space $W$, ambient profile utility space $V = W^N$, open cones $K_{ij}^\sigma$, open manifold $M$, simplicial equality $N_M = N_{\mathscr{P}}$, and subspace arrangement complement $M = V \setminus \bigcup_{\lambda \in \Lambda} R^\lambda$.
- [`ArrangementCohomology.lean`](Papers/arxiv_2309_03123/ArrangementCohomology.lean) — Edge-coloring subgraphs $\Gamma_k$, cyclomatic-number dimension identity and bound for non-constant colorings, homotopy equivalence $V \setminus R' \simeq_h (S^{n-2})^N$, codimension avoidance homology isomorphism, and integral cohomology groups $H^k(|N_M|; \mathbb{Z})$ ($0 < k \le n - 2$).
- [`CycleHomology.lean`](Papers/arxiv_2309_03123/CycleHomology.lean) — Orientations on $C_n$, acyclic satisfiability, homology generation/vanishing of $h(g) \in H_{n-2}(|N_P|; \mathbb{Z})$, dual generator $c^*$, Kronecker biorthogonality $\langle h_k, p_l^*(c^*) \rangle = \delta_{kl}$, and outcome nerve generators $d, d^*$.
- [`MainTheorems.lean`](Papers/arxiv_2309_03123/MainTheorems.lean) — Homology and dual cohomology bases $\{h_l\}$ and $\{p_l^*(c^*)\}$, homologous orientations corollary, dictators in homology proposition, and the Muller–Satterthwaite and Gibbard–Satterthwaite theorems ($n \ge 3$).

## Formalized Results

| Paper Item (`main.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Theorem (Gibbard–Satterthwaite, `main.tex:107-109`) | `Papers.arxiv_2309_03123.gibbard_satterthwaite` |
| Lemma (Nerve lemma, `main.tex:129-131`) | `Papers.arxiv_2309_03123.nerve_lemma`, `nerve_lemma_of_nonempty`, `isEmpty_homotopyEquiv_coveringNerve_finitePseudocircle` (see `## Formalization Notes`) |
| Theorem (Muller–Satterthwaite, `main.tex:140-142`) | `Papers.arxiv_2309_03123.muller_satterthwaite`, `existsUnique_dictator_of_isMonotonic_of_isUnanimous` |
| Lemma (`\label{lemma: main simplicial map}`, `main.tex:155-160`) | `Papers.arxiv_2309_03123.inducedSimplicialMap`, `inducedVertexMap_eq_fst_of_subset`, `inducedVertexMap_eq_snd_of_subset` |
| Lemma ($N_A \simeq S^{n-2}$, `main.tex:167-173`) | `Papers.arxiv_2309_03123.outcomeNerveHomeomorphSphere`, `outcomeNerveHomotopyEquivSphere` |
| Lemma (`\label{lemma: simplicial isomorphism}`, `main.tex:192-201`) | `Papers.arxiv_2309_03123.manifoldNerve_eq_profileNerve` |
| Claim ($M = V \setminus \bigcup_{\lambda} R^\lambda$, `main.tex:210-219`) | `Papers.arxiv_2309_03123.arrangementSet_eq_compl_iUnion` |
| Theorem (`\label{thm: profile groups}`, `main.tex:234-278`) | `Papers.arxiv_2309_03123.isZero_singularCohomology_manifoldNerve_of_lt`, `singularCohomologyManifoldNerveEquiv` |
| Lemma ($h(g)$ generates $H_{n-2}(N_P)$ or $0$, `main.tex:285-294`) | `Papers.arxiv_2309_03123.prefCycleClass_eq_zero_of_isAcyclicOrientation`, `zspan_prefCycleClass_eq_top_of_isOrientedCycle`, `bijective_zsmul_prefCycleClass_of_isOrientedCycle` |
| Lemma ($\{h_l\}$ and $\{p_l^*(c^*)\}$ dual bases, `main.tex:304-310`) | `Papers.arxiv_2309_03123.profileHomologyBasis`, `profileCohomologyBasis`, `profileHomologyBasisOfTuple` |
| Corollary (`\label{cor:homologous orientations}`, `main.tex:312-314`) | `Papers.arxiv_2309_03123.homologous_orientations` |
| Proposition (`\label{prop: dictators in homology}`, `main.tex:321-329`) | `Papers.arxiv_2309_03123.dictators_in_homology`, `dictators_in_homology_of_tuple` |
| Proposition (monotonic + unanimous $\iff$ surjective + strategy-proof, `main.tex:335-343`) | `Papers.arxiv_2309_03123.isMonotonic_and_isUnanimous_iff_surjective_and_isStrategyProof` |
