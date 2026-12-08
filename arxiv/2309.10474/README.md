# Formalization of *On quadratic conjecture* (`arXiv:2309.10474v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jingjing Duan and Lijian An, *On quadratic conjecture* (`arXiv:2309.10474v1`).

## Source & Attribution

- **Title**: *On quadratic conjecture*
- **Author(s)**: Jingjing Duan, Lijian An
- **Copyright**: Copyright © 2023 Jingjing Duan, Lijian An (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.10474 (`arXiv:2309.10474v1`); arXiv math.GR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled definition, conjecture statement, lemma, proposition, theorem, and corollary in `main.tex` — together with all cited background results from Green–Héthelyi–Mazza and Leedham-Green–McKay — is formalized and proved in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Organization

### Supporting Library Modules (`PaperLib/GroupTheory/PGroup/`)
- `PaperLib/GroupTheory/PGroup/QuadraticOffender.lean`: faithful $\mathbb{F}_p[G]$-modules (`Representation (ZMod p) G V`), fixed subspaces $C_V(H)$, offender ratio $j_H(V)$, offenders, $F$-modules, best offenders $\mathscr{P}(G, V)$, quadratic elements and subgroups, weakly closed abelian subgroups, Timmesfeld's replacement theorem, existence of weakly closed quadratic offenders, Oliver's $F$-module conjecture, and the Quadratic Conjecture.
- `PaperLib/GroupTheory/PGroup/MaximalClassDegree.lean`: the Blackburn / Leedham-Green–McKay series $G_1, G_2, \dots, G_n$, normal subgroup classification for maximal-class $p$-groups, degree of commutativity $l$, equivalence between $l > 0$ and non-exceptionality (Leedham-Green–McKay, Corollary 3.2.7), and positive degree of commutativity for odd $n \ge 5$ (Theorem 3.2.11).
- `PaperLib/GroupTheory/PGroup/MaximalClassPower.lean`: Blackburn's power-commutator structure via Hall–Petrescu, positive degree of commutativity for $n > p + 1$ (Leedham-Green–McKay, Theorem 3.3.5), and $\Omega_1(G_1) = G_{n - p + 1}$ for $n > p + 1$ (Corollary 3.3.4(i)).

### Paper Modules (`Papers/arxiv_2309_10474/`)
- `Papers/arxiv_2309_10474/QuadraticElements.lean`: Sections 2–3 (Lemma 2.5, Lemma 3.1, Lemma 3.2, Corollary 3.3, Theorem 3.4, Theorem 3.5, and the metabelian theorem).
- `Papers/arxiv_2309_10474/SmallOrderMaximalClass.lean`: Section 4 small-order cases (Theorem 4.7 for $|G| = p^6$, Theorem 4.8 for $|G| = p^7$, Lemma 4.9, and Theorem 4.10 for $|G| = p^8$).
- `Papers/arxiv_2309_10474/MainTheorem.lean`: Theorem 4.6 ($n \ge \max\{2p - 6, p + 2\}$), Main Theorem 1.3, the $p \le 7$ corollary, and concrete maximal-class witness instances.
- `Papers/arxiv_2309_10474/`: public umbrella exporting all three paper modules.

## Correspondence with `main.tex`

| Paper Reference | Description | Lean Declaration |
|:--- |:--- |:--- |
| Conjecture 1.1 (`main.tex:84`) | Oliver's $p$-group conjecture $J(S) \le \mathfrak{X}(S)$ | `Group.OliverPGroupConjecture` |
| Conjecture 1.2 (`main.tex:95`) | Reformulation via $F$-modules | `Group.OliverFModuleConjecture` |
| Quadratic Conjecture (`main.tex:108`) | Quadratic element in $\Omega_1(Z(G))$ for $F$-modules | `Group.QuadraticConjecture`, `Group.SatisfiesQuadraticConjecture` |
| Section 1 observations (`main.tex:113`) | Triviality for $p = 2$; equivalence with Conj. 1.2 for $p = 3$ | `Group.satisfiesQuadraticConjecture_two`, `Group.satisfiesQuadraticConjecture_three_iff_oliverFModule` |
| Theorem 1.3 (`main.tex:115`) | Main theorem ($n \le 8$ or $n \ge \max\{2p - 6, p + 2\}$) | `Papers.arxiv_2309_10474.satisfiesQuadraticConjecture_maximalClass_main` |
| Section 1 Corollary (`main.tex:119`) | Maximal-class $p$-groups for $p \le 7$ | `Papers.arxiv_2309_10474.satisfiesQuadraticConjecture_maximalClass_of_prime_le_seven` |
| Definition 2.1 (`main.tex:123`) | Offender ratio $j_H(V) = |H||C_V(H)| / |V|$ | `Representation.offenderIndex` |
| Definition 2.2 (`main.tex:129`) | Best offenders $\mathscr{P}(G, V)$ | `Representation.IsBestOffender` |
| Theorem 2.3 (`main.tex:141`) | Timmesfeld's replacement theorem | `Representation.exists_isQuadraticOffender_of_isBestOffender` |
| Theorem 2.4 (`main.tex:150`) | Weakly closed quadratic offender of maximal ratio | `Representation.exists_weaklyClosed_isQuadraticOffender`, `Representation.exists_weaklyClosed_isQuadraticOffender_le_normalClosure` |
| Lemma 2.5 (`main.tex:158`) | $|E| \ge p^2$ (offender) and $|E| \ge p^3$ (weakly closed) | `Papers.arxiv_2309_10474.prime_sq_le_card_of_isOffender`, `Papers.arxiv_2309_10474.prime_cube_le_card_of_weaklyClosed_isOffender` |
| Lemma 3.1 (`main.tex:176`) | $[V, \langle a, c \rangle, \langle a, c \rangle] = 0$ for $c = [a, b] \in C_G(a, b)$ | `Papers.arxiv_2309_10474.isQuadraticSubgroup_closure_commutator`, `Papers.arxiv_2309_10474.isQuadraticElem_commutator_of_mem_centralizer` |
| Lemma 3.2 (`main.tex:194`) | Interaction of $Z_2(G), Z_3(G), Z_4(G)$ with $E$ | `Papers.arxiv_2309_10474.no_isQuadraticElem_upperCentralSeries_two`, `inf_upperCentralSeries_two_eq_bot_and_commutator_eq_bot`, `commutator_upperCentralSeries_three_eq_bot`, `commutator_upperCentralSeries_four_le` |
| Corollary 3.3 (`main.tex:212`) | Nilpotency class $\le 4$ satisfies Quadratic Conjecture | `Papers.arxiv_2309_10474.not_isFModule_of_nilpotencyClass_le_four`, `satisfiesQuadraticConjecture_of_nilpotencyClass_le_four` |
| Theorem 3.4 (`main.tex:219`) | Normal abelian subgroups contain no offender; $[G', E] \ne 1$ | `Papers.arxiv_2309_10474.not_isOffender_of_le_normal_abelian`, `commutator_derived_ne_bot_of_isOffender` |
| Theorem 3.5 (`main.tex:228`) | $E^G = E K$ with $K$ abelian normal implies quadratic in $\Omega_1(Z(G))$ | `Papers.arxiv_2309_10474.exists_isQuadraticElem_center_of_normalClosure_eq_sup_abelian` |
| Cited [GHM, Thm. 6.2] (`main.tex:291`) | Metabelian $p$-groups satisfy Quadratic Conjecture | `Papers.arxiv_2309_10474.satisfiesQuadraticConjecture_of_isMulCommutative_commutator` |
| Definition 4.1 (`main.tex:247`) | Degree of commutativity $l$ | `IsMaximalClassPGroup.degreeOfCommutativity` |
| Theorem 4.2 (`main.tex:250`) | $l > 0 \iff G$ not exceptional | `IsMaximalClassPGroup.degreeOfCommutativity_pos_iff_not_exceptional` |
| Theorem 4.3 (`main.tex:253`) | $\Omega_1(G_1) = G_{n - p + 1}$ for $n > p + 1$ | `IsMaximalClassPGroup.ohm_one_firstTwoStepCentralizer` |
| Theorem 4.4 (`main.tex:256`) | $l > 0$ for $n > p + 1$ | `IsMaximalClassPGroup.degreeOfCommutativity_pos_of_gt_add_one` |
| Theorem 4.5 (`main.tex:259`) | $l > 0$ for odd $n \ge 5$ | `IsMaximalClassPGroup.degreeOfCommutativity_pos_of_odd` |
| Theorem 4.6 (`main.tex:262`) | $n \ge \max\{2p - 6, p + 2\}$ satisfies Quadratic Conjecture | `Papers.arxiv_2309_10474.satisfiesQuadraticConjecture_maximalClass_of_large_order` |
| Theorem 4.7 (`main.tex:284`) | $|G| = p^6$ satisfies Quadratic Conjecture | `Papers.arxiv_2309_10474.satisfiesQuadraticConjecture_maximalClass_pow_six` |
| Theorem 4.8 (`main.tex:295`) | $|G| = p^7$ satisfies Quadratic Conjecture | `Papers.arxiv_2309_10474.satisfiesQuadraticConjecture_maximalClass_pow_seven` |
| Lemma 4.9 (`main.tex:310`) | $[B, G] \cong B / (B \cap Z(G))$ for cyclic $G / A$ | `Papers.arxiv_2309_10474.commutator_mulEquiv_quotient_inf_center` |
| Theorem 4.10 (`main.tex:320`) | $|G| = p^8$ satisfies Quadratic Conjecture | `Papers.arxiv_2309_10474.satisfiesQuadraticConjecture_maximalClass_pow_eight` |
