# Quantifying Synergy and Redundancy in Multiplex Networks (`arXiv:2306.01645v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All mathematical definitions, lemmas, and theorems in the Materials and Methods section and Appendix Section 1 ("Supplementary proofs") of `arXiv:2306.01645v2` hold as stated under the paper's standing conventions. We record one illustrative diagram discrepancy in Figure 1:

1. **Figure 1(C) (`arXiv_version_UPDATED.tex`, Figure 1 environment, `Figures/Figure0_ToyNetworks.png`) — Highlighted path lengths between nodes $A$ and $G$**:
   - **Compiled source**: In Figure 1, Network 1 (`toyNet1`) and Network 2 (`toyNet2`) are seven-vertex connected undirected graphs on $\{A, B, C, D, E, F, G\}$ (`0, …, 6`). Panel (C) ("Redundant") highlights the path $A\text{--}B\text{--}C\text{--}D\text{--}G$ in Network 1 (4 edges) alongside $A\text{--}B\text{--}D\text{--}G$ in Network 2 (3 edges) and $A\text{--}B\text{--}D\text{--}G$ in the joint network (3 edges) in dark blue as an example of equal-length redundant shortest paths.
   - **Note**: On the drawn topologies of Network 1 and Network 2, the shortest-path hop distance between $A$ (`0`) and $G$ (`6`) is $l_1 = 4$ in Network 1 (`0–1–2–3–6`) and $l_2 = l_{1 \cup 2} = 3$ in Network 2 and in the joint network (`0–1–3–6`). Under the classification procedure in the Results section ($\min\{l_1, l_2\} = l_{1 \cup 2} < \max\{l_1, l_2\}$), the pair $(A, G)$ is classified as unique to Network 2 (`classifyTwoLayerPair toyNet1 toyNet2 0 6 = .uniqueSecond`, verified in `Papers.arxiv_2306_01645.toyNet_panelC_pair_A_G` in `Papers/arxiv_2306_01645/Examples.lean`).
   - **Resolution on the same drawn networks**: On the exact same drawn networks (`toyNet1`, `toyNet2`), the non-adjacent pair $(F, G)$ (`(5, 6)`) has shortest-path hop distance $2$ in Network 1 (`F–D–G`), $2$ in Network 2 (`F–E–G`), and $2$ in the joint network, providing a genuine multi-hop `.redundant` pair traversing distinct intermediate vertices (`Papers.arxiv_2306_01645.toyNet_redundant_F_G_atoms` in `Papers/arxiv_2306_01645/Examples.lean`).

## Source & Attribution

- **Title**: *Quantifying synergy and redundancy in multiplex networks*
- **Author(s)**: Andrea I. Luppi, Eckehard Olbrich, Conor Finn, Laura E. Suárez, Fernando E. Rosas, Pedro A. M. Mediano, Jürgen Jost
- **Copyright**: Copyright © 2023 Andrea I. Luppi, Eckehard Olbrich, Conor Finn, Laura E. Suárez, Fernando E. Rosas, Pedro A. M. Mediano, Jürgen Jost (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.01645 (`arXiv:2306.01645v2`); arXiv cs.SI (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory formalizes the mathematical framework, definitions, lemmas, theorems, schematic Figure 1 toy multiplex networks, and redundancy-lattice benchmarks of `arXiv:2306.01645v2` in Lean 4 inside `namespace Papers.arxiv_2306_01645`, proved solely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero external megatheorems, and zero unproved conjecture hypotheses.

- **Formalized mathematical content**:
  - Graph-theoretic pairwise shortest-path efficiency $f(\omega; \mathcal{E})$, global efficiency $F(\mathcal{E}) = \mathbb{E}[f(\Omega; \mathcal{E})]$ (Eq. (1)), marginal utility gain $\Delta F(\mathcal{E}_1 \mid \mathcal{E}_2)$ (Eq. (2)), layer unions $\mathcal{E}^a = \bigcup_{i \in a} \mathcal{E}_i$, the Small-World Propensity index bound $\mathrm{SWP} \in [0, 1]$, and Appendix Theorem 1 (non-negativity of $f$).
  - Appendix Lemma 1 (subset monotonicity of $f(\omega; \mathcal{E}^a)$ under layer-union inclusion).
  - Two-layer Partial Network Decomposition ($r, u_1, u_2, s$ and global $R, U_1, U_2, S$, Eqs. (3)–(6)), non-negativity and exclusivity of unique contributions, additive decomposition $F(\mathcal{E}_1 \cup \mathcal{E}_2) = R + U_1 + U_2 + S$, shortest-path length classification into synergistic, unique, and redundant modes, dominant-character equivalences, Footnote 3 (non-synergy of direct edges), and global and path-length-stratified prevalence proportions summing to $1$.
  - The Williams–Beer / Luppi et al. redundancy lattice $\mathcal{A}$ of nonempty antichains of nonempty layer subsets (`RedundancyLattice ι`), its bounded distributive lattice structure, canonical order embedding into `(Order.Antichain {a : Finset ι // a.Nonempty}ᵒᵈ)ᵒᵈ`, meet formula $\alpha \wedge \beta = \underline{\alpha \cup \beta}$, lower covers $\alpha^-$, crosscut covering property, alternating nonempty-subset sum, and the maximum-minimums identity.
  - General $N$-layer Partial Network Decomposition definitions and axioms: source-collection axioms (symmetry, self-intersection, deterministic equality with projection to minimal antichains, and collection monotonicity), lattice redundancy $f_\cap^\alpha$ and $F_\cap^\alpha$ (Eq. (10)), Möbius inversion atoms $f_\partial^\alpha$ and $F_\partial^\alpha$ (Eq. (7)), zeta-sum recovery (Eq. (8)), and global efficiency decomposition $\sum_{\alpha \in \mathcal{A}} F_\partial^\alpha = F(\mathcal{E})$ (Eq. (9)).
  - Appendix Theorems 2–6: lattice monotonicity of $f_\cap^\alpha$ and $F_\cap^\alpha$ (Appendix Theorem 2), inclusion-exclusion over nonempty subsets of $\alpha^-$ (Appendix Theorem 3), closed-form maximum-minimums representation (Appendix Theorem 4), pointwise atom non-negativity $f_\partial^\alpha \ge 0$ (Appendix Theorem 5), and global atom non-negativity $F_\partial^\alpha \ge 0$ (Appendix Theorem 6).
  - Exact specialization of general $N$-layer PND to two layers, general existence of a dominant character, and proved uniqueness of the dominant character for $N = 2$ (noting that uniqueness for $N > 2$ is explicitly left by the authors as an open question for future work rather than assumed in any theorem).
  - Concrete multiplex benchmarks: the seven-vertex networks of Figure 1, reduced Dedekind numbers $|\mathcal{A}| = 1, 4, 18$ for $N = 1, 2, 3$ layers, and a three-layer higher-order synergy benchmark.
- **Empirical / numerical scope boundary**: Empirical neuroimaging datasets (Human Connectome Project diffusion/functional MRI, Lausanne DSI, and 220 mammalian diffusion MRI connectomes), London Underground/Overground transport network datasets, Monte Carlo Erdős–Rényi / Maslov–Sneppen rewiring simulations, and permutation $t$-test summary tables (Figures 2–7 and Supplementary Tables 1–2) are empirical data analyses rather than mathematical theorems and are outside the formalization scope.

## Module Map

- `Papers/arxiv_2306_01645/`: Root export module.
- `Papers/arxiv_2306_01645/Efficiency.lean`: Pairwise and global efficiency, layer unions, marginal gain, Appendix Theorem 1, Appendix Lemma 1, and Small-World Propensity bounds.
- `Papers/arxiv_2306_01645/TwoLayer.lean`: Two-layer PND atoms, global decomposition, shortest-path mode classification, dominant-character equivalences, and direct-edge non-synergy.
- `Papers/arxiv_2306_01645/RedundancyLattice.lean`: Bounded distributive redundancy lattice `RedundancyLattice ι`, order embedding into `Order.Antichain`, meet and lower-cover structure, and combinatorial inclusion-exclusion / maximum-minimums identities.
- `Papers/arxiv_2306_01645/Decomposition.lean`: General $N$-layer PND axioms, Möbius inversion atoms, Appendix Theorems 2–6, two-layer specialization, and dominant-character existence and $N = 2$ uniqueness.
- `Papers/arxiv_2306_01645/Examples.lean`: Global and path-length-stratified mode proportions, Figure 1 seven-vertex multiplex benchmarks, reduced Dedekind numbers ($N = 1, 2, 3$), and three-layer synergy benchmark.
- `## Formalization Notes`: Formalization note regarding Figure 1(C).
