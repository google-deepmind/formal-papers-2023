# Sharp Bound for Embedded Eigenvalues of Dirac Operators with Decaying Potentials

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Sharp bound for embedded eigenvalues of Dirac operators with decaying potentials* by Vishwam Khapre, Kang Lyu, and Andrew Yu (`arXiv:2312.15866`, submitted 2023-12-25; compiled TeX source `revised_version.tex`).

## Scope

This formalization covers all compiled definitions, propositions, lemmas, and main theorems (Proposition 2.1, Lemmas 3.1–3.2, Proposition 3.3, and Theorems 1.1–1.4) of `arXiv:2312.15866` unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Sharp bound for embedded eigenvalues of Dirac operators with decaying potentials*
- **Author(s)**: Vishwam Khapre, Kang Lyu, Andrew Yu
- **Copyright**: Copyright © 2023 Vishwam Khapre, Kang Lyu, Andrew Yu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.15866 (`arXiv:2312.15866v1`); arXiv math.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Formalization Author**: Google DeepMind
- **Formalization License**: Apache-2.0
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- `Papers/arxiv_2312_15866/` — Top-level module re-exporting all formalization submodules.
- `Papers/arxiv-2312.15866/Defs.lean` — Core definitions for the canonical 1D Dirac operator $L_{p,q}$, Carathéodory and classical solutions (`IsDiracSol`, `IsClassicalDiracSol`), boundary conditions (`SatisfiesDiracBC`), eigenvalues (`IsDiracEigenvalue`), Prüfer variables (`IsPruferVars`), Euclidean potential norm (`potRadius`), and model block functions (`blockPotential`, `blockPhase`).
- `Papers/arxiv-2312.15866/DiracODE.lean` — Global existence and uniqueness (`existsUnique_classicalDiracSol`, `existsUnique_classicalDiracSol_at`) for linear canonical Dirac ODEs with continuous real potentials.
- `Papers/arxiv-2312.15866/Prufer.lean` — Equivalence between $(u, v) \in L^2 \oplus L^2$ and $R \in L^2$ (`memLp_pair_iff_memLp_radius`, `proposition_2_1`), Prüfer differential equations (`prufer_hasDerivAt_dirac`, `prufer_polar_potential_eq`), logarithmic radius lower bound (`diracSol_log_radius_ge_neg_integral`), and global Prüfer angular ODE existence/uniqueness (`existsUnique_pruferAngle_at`, `pruferVars_of_classicalDiracSol_at`).
- `Papers/arxiv-2312.15866/SingleEigenvalue.lean` — Theorem 1.1 (`theorem_1_1`, `theorem_1_1_of_memLp`, `theorem_1_1_real`: no eigenvalues if $\limsup_{x \to \infty} x\sqrt{p(x)^2 + q(x)^2} < \frac{1}{2}$) and Theorem 1.2 (`theorem_1_2_gt`, `theorem_1_2_eq`, `theorem_1_2`: realization of any eigenvalue and boundary condition for every $A \ge \frac{1}{2}$).
- `Papers/arxiv-2312.15866/PiecewiseBlock.lean` — Lemma 3.1 (`lemma_3_1_explicit`, `lemma_3_1`: oscillatory integral estimate), Lemma 3.2 (`lemma_3_2`, `lemma_3_2_uniform`: single-block Prüfer estimates), and Proposition 3.3 (`proposition_3_3`, `proposition_3_3_of_isClassicalDiracSol`: compactly supported $C^\infty$ building-block potentials).
- `Papers/arxiv-2312.15866/MultipleEigenvalues.lean` — Smooth piecewise block gluing and full proofs of Theorem 1.3 (`theorem_1_3`: any finite set of eigenvalues and boundary conditions with $O((1 + x)^{-1})$ potentials depending only on the eigenvalues) and Theorem 1.4 (`theorem_1_4`: any countable sequence of eigenvalues and boundary conditions with $\sqrt{p(x)^2 + q(x)^2} \le h(x)/(1 + x)$ for any positive $h(x) \to \infty$).
