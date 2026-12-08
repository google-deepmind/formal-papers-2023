# The Rainbow Connection Number of The Commuting Graph of a Finite Non-abelian Group

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *The Rainbow Connection Number of The Commuting Graph of a Finite Non-abelian Group* by Rian Febrian Umbara, A. N. M. Salman, and Pritta Etriana Putri (`arXiv:2311.10308v3`).

## Scope & Verification

All proofs in this formalization are verified strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

Every compiled result from `main.tex` (`arXiv:2311.10308v3`) is formalized in `namespace Papers.arxiv_2311_10308` on canonical `SimpleGraph`, `Subgroup`, `Group.IsInvolution`, and `ExtraspecialPlus` carriers:

- **Section 2 preliminaries & Theorem 2.1**: diameter/edge bounds (`diam(G) ≤ rc(G) ≤ |E(G)|`), pendant-vertex lower bound (`t ≤ rc(G)` for `|V(G)| ≥ 3`), complete-graph characterization (`rc(G) = 1 ↔ G = ⊤`), maximal abelian subgroups, isolated involutions, and the commuting graphs `CG(Γ)` and `CG(Γ, X)`.
- **Theorem 2.2**: rainbow connection number of complete `k`-partite graphs `K_{n_1, ..., n_k}` (`k ≥ 3`), proved in both natural-number threshold and exact piecewise `min {3, ⌈t ^ (1 / s)⌉₊}` forms with concrete witnesses for every regime.
- **Theorem 3.1, Theorem 3.2, Theorem 3.6, and Corollary 3.7 (Corollary 2)**: complete characterization of finite groups with `rc(CG(Γ)) ≤ 3`, sufficient condition `|𝒞| ≤ 2 ^ |Z(Γ)| → rc(CG(Γ)) = 2` (and contrapositive remark for `rc = 3`), and complete characterization of `rc(CG(Γ)) = t` for `t ≥ 4` via maximal abelian subgroups of order 2 and isolated involutions.
- **Theorem 3.3, Theorem 3.4, and Corollary 3.5**: the literal statements of Theorems 3.3 and 3.4 omit a commuting-separation hypothesis when `𝒯` is a proper subcollection of all maximal abelian subgroups. Both literal statements are disproved via explicit counterexamples on the extraspecial group `ExtraspecialPlus 2 2` (order 32), their sharp amended versions are proved in full, and the downstream Corollary 3.5 is proved unconditionally as literally stated. See `## Formalization Notes` for details.
- **Concrete intended-domain group examples**: verified computations for `D_6` (`DihedralGroup 3`, `rc = 3`), `D_8` (`DihedralGroup 4`, `rc = 2`), `Q_{16}` (`QuaternionGroup 4`, `rc = 3`), and `D_{10}` (`DihedralGroup 5`, `rc = 5`).

## Module Map

- `Papers/arxiv_2311_10308/`: umbrella export module.
- `Papers/arxiv_2311_10308/Defs.lean`: Section 1–2 definitions, basic rainbow bounds, Theorem 2.1, isolated involutions (on `Group.IsInvolution`), maximal abelian subgroups, and `CG(Γ)` / `CG(Γ, X)`.
- `Papers/arxiv_2311_10308/Multipartite.lean`: Theorem 2.2 for complete `k`-partite graphs (`k ≥ 3`) and regime witnesses.
- `Papers/arxiv_2311_10308/AtMostThree.lean`: Theorem 3.1, Theorem 3.2, Theorem 3.6, and Corollary 3.7 (Corollary 2).
- `Papers/arxiv_2311_10308/IntersectionAndExamples.lean`: unconditional bounds, adjusted formulations, and `ExtraspecialPlus 2 2` counterexamples for Theorems 3.3 and 3.4, unconditional Corollary 3.5, and concrete group examples (`D_6`, `D_8`, `Q_{16}`, `D_{10}`).
- `## Formalization Notes`: source discrepancies, counterexamples, and adjusted formulations.

## Formalization Notes

This note records two discrepancies observed in the compiled source `main.tex` (`arXiv:2311.10308v3`), together with explicit formal counterexamples (proved strictly under standard Lean axioms) and adjusted formulations.

### 1. Theorem 3.3 (`\label{Thm:5}`, `main.tex:204-212`, proof at `main.tex:215`, `arXiv:2311.10308v3`)

- **Compiled statement**: Let $\Gamma$ be a finite nonabelian group and $H \subset \Gamma$ with $|H| \ge 2$. If $\mathscr{T}$ is a collection of at least two maximal abelian subgroups of $\Gamma$ whose pairwise intersections all equal $H$, and $X = \bigcup_{\Theta \in \mathscr{T}} \Theta$, then (1) $rc(CG(\Gamma, X)) = 2 \iff |\mathscr{T}| \le 2^{|H|}$, and (2) $rc(CG(\Gamma, X)) = 3 \iff |\mathscr{T}| > 2^{|H|}$.
- **Note**: In the proof (`main.tex:215`), it is deduced from $\Theta_i \cap \Theta_j = H$ ($i \ne j$) that no element $a \in \Theta_i \setminus H$ is adjacent in $CG(\Gamma, X)$ to any element $b \in \Theta_j \setminus H$. When $\mathscr{T}$ is a proper subcollection of all maximal abelian subgroups of $\Gamma$, two elements $a \in \Theta_i \setminus H$ and $b \in \Theta_j \setminus H$ can still commute because they lie in a third maximal abelian subgroup outside $\mathscr{T}$. Consequently, while the upper bounds $rc(CG(\Gamma, X)) \le 3$ and ($|\mathscr{T}| \le 2^{|H|} \implies rc(CG(\Gamma, X)) = 2$) hold unconditionally, the implication $|\mathscr{T}| > 2^{|H|} \implies rc(CG(\Gamma, X)) = 3$ (and hence the forward direction of (1) and the reverse direction of (2)) fails in general.
- **Formal counterexample**: Let $\Gamma = \mathrm{ExtraspecialPlus}\,2\,2$ (the extraspecial $2$-group $2^{1+4}_+$ of order $32$, with center $H = Z(\Gamma)$ of order $2$ and quotient $\Gamma / Z(\Gamma) \cong \mathbb{F}_2^4$). A symplectic spread of $\mathbb{F}_2^4$ lifts to a collection $\mathscr{T}$ of $5$ maximal abelian subgroups of order $8$ whose pairwise intersections equal $H$ and whose union is $X = \Gamma$. Here $|H| = 2$ and $|\mathscr{T}| = 5 > 4 = 2^{|H|}$, yet $CG(\Gamma, X) = CG(\Gamma)$ admits an explicit $2$-rainbow coloring, so $rc(CG(\Gamma, X)) = 2 \ne 3$. Formalized in `Papers.arxiv_2311_10308.counterexample_thm5_literal` and `Papers.arxiv_2311_10308.not_thm5_literal_unrepaired` (`Papers/arxiv_2311_10308/IntersectionAndExamples.lean`).
- **Adjusted formulation & downstream status**: Adding the separation hypothesis used in the proof—that each $\Theta \in \mathscr{T}$ contains a witness $w \in \Theta \setminus H$ commuting with no element of $\Theta' \setminus H$ for $\Theta' \in \mathscr{T} \setminus \{\Theta\}$—restores both equivalences (`Papers.arxiv_2311_10308.thm5_repaired_rainbowConnectionNumber_subsetCommutingGraph`). When $\mathscr{T}$ is the collection of all maximal abelian subgroups of $\Gamma$, this separation property holds automatically (`Papers.arxiv_2311_10308.not_commute_of_mem_diff_of_pairwise_inter_eq`), so **Corollary 3.5 (`\label{Corr:1}`, `main.tex:288-294`) holds unconditionally as literally stated** (`Papers.arxiv_2311_10308.cor1_rainbowConnectionNumber_fullCommutingGraph`, witnessed on `DihedralGroup 4` and `QuaternionGroup 4`).

### 2. Theorem 3.4 (`\label{Thm:6}`, `main.tex:276-278`, proof at `main.tex:281-283`, `arXiv:2311.10308v3`)

- **Compiled statement**: Let $\Gamma$ be a finite nonabelian group with at most three maximal abelian subgroups of order $2$, $H \subset \Gamma$ with $|H| \ge 1$, and $\mathscr{T} = \{\Theta_1, \dots, \Theta_m\}$ ($m \ge 2$) a collection of maximal abelian subgroups with $\Theta_i \cap \Theta_j = H$ for $i \ne j$. If $m > 2^{|H|}$, then $rc(CG(\Gamma)) = 3$.
- **Note**: For the same reason as in Theorem 3.3, when $\mathscr{T}$ is a proper subcollection of all maximal abelian subgroups, commuting pairs across distinct $\Theta_i \setminus H$ and $\Theta_j \setminus H$ (and intermediate commuting vertices outside $H$) can create length-$2$ rainbow paths in $CG(\Gamma)$.
- **Formal counterexample**: The same group $\Gamma = \mathrm{ExtraspecialPlus}\,2\,2$ (order $32$) has zero maximal abelian subgroups of order $2$, center $H = Z(\Gamma)$ of order $2 \ge 1$, and the same symplectic-spread collection $\mathscr{T}$ of $m = 5 > 4 = 2^{|H|}$ maximal abelian subgroups with pairwise intersection $H$, yet $rc(CG(\Gamma)) = 2 \ne 3$. Formalized in `Papers.arxiv_2311_10308.counterexample_thm6_literal` and `Papers.arxiv_2311_10308.not_thm6_literal_unrepaired` (`Papers/arxiv_2311_10308/IntersectionAndExamples.lean`).
- **Formalization**: Assuming that each $\Theta \in \mathscr{T}$ contains a witness $w \in \Theta \setminus H$ whose centralizer in $\Gamma$ equals $\Theta$ restores the conclusion $rc(CG(\Gamma)) = 3$ (`Papers.arxiv_2311_10308.thm6_repaired_rainbowConnectionNumber_eq_three`). This centralizer hypothesis holds automatically when $\mathscr{T}$ is the collection of all maximal abelian subgroups of $\Gamma$ (`Papers.arxiv_2311_10308.thm6_of_all_maximalAbelianSubgroups`, witnessed on `DihedralGroup 3` and `QuaternionGroup 4`).

## Source & Attribution

- **Title**: *The Rainbow Connection Number of The Commuting Graph of a Finite Nonabelian Group*
- **Author(s)**: Rian Febrian Umbara, A. N. M. Salman, Pritta Etriana Putri
- **Copyright**: Copyright © 2023 Rian Febrian Umbara, A. N. M. Salman, Pritta Etriana Putri (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.10308 (`arXiv:2311.10308v3`); arXiv math.CO
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
