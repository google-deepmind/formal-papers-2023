# Minimizing the Effective Graph Resistance by Adding Links is NP-Hard

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Robert E. Kooij and Massimo A. Achterberg, *"Minimizing the effective graph resistance by adding links is NP-hard"* (`arXiv:2302.12628v1`).

Every definition, lemma, and theorem in the paper — including a self-contained proof of the Milovanović–Milovanović (2017) spectral lower bound (Lemma 4) and genuine multi-tape Turing-machine polynomial-time many-one reductions from 3-Colorability (Theorem 2) — is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero megatheorem axioms.

## Source & Attribution

- **Title**: *Minimizing the effective graph resistance by adding links is NP-hard*
- **Author(s)**: Robert E. Kooij, Massimo A. Achterberg
- **Copyright**: Copyright © 2023 Robert E. Kooij, Massimo A. Achterberg (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.12628v1 (`arXiv:2302.12628v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2302_12628` under `Papers/arxiv_2302_12628/`.

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2302_12628/EffectiveResistance.lean` | Laplacian pseudoinverse `Q⁺`, pairwise effective resistance `ω_{ij}`, effective graph resistance `R_G(G)` (Eqs. (1)–(2)), Kirchhoff's potential characterization, `R_G(K_N) = N - 1`, and Foster's first theorem. |
| `Papers/arxiv_2302_12628/MilovanovicBound.lean` | Non-adjacent resistance bound `ω_{ij} ≥ d_i⁻¹ + d_j⁻¹` with neighborhood-equality characterization, Palacios's class `Γ_d` (`InGammaClass`), **Lemma 4** (Milovanović–Milovanović bound), and the global lower bound `R_G(G) ≥ N - 1`. |
| `Papers/arxiv_2302_12628/TripartiteCharacterization.lean` | Gervacio's exact resistance formulas for `K_{n,n,n}` (`R_G(K_{n,n,n}) = (9n - 5)/2`), uniqueness of `K_{n,n,n}` inside `Γ_{2n}`, and **Lemma 5**. |
| `Papers/arxiv_2302_12628/ConstructionAndReduction.lean` | Edge augmentation (`augmentGraph`), the literal three-disjoint-copies **Construction** (`threeDisjointCopies`), **Lemma 3**, the disconnectedness witness `not_connected_threeDisjointCopies`, and the connected three-copy construction (`connectedLift`, `connectedThreeCopies`). |
| `Papers/arxiv_2302_12628/NPHardness.lean` | **Problem 1**, canonical binary encoding `encAugmentationInstance`, polynomial-time reductions `toAugmentationInstance` and `toAugmentationInstanceGeneral`, **Theorem 2**, and non-degenerate witnesses (`witness_K222`, `witness_yes_instance_P3`, `witness_no_instance_P3`). |

## Correspondence with the Source Paper

| Paper item (`main.tex`) | Lean declaration (`Papers.arxiv_2302_12628.*`) |
| :--- | :--- |
| Equation (1) (`main.tex:89-91`): $R_G = \sum_{i < j} \omega_{ij}$ | `effectiveGraphResistance`, `effectiveGraphResistance_eq_sum_lt` |
| Equation (2) (`main.tex:96-98`): $R_G = N \sum_{k=2}^N \mu_k^{-1}$ | `effectiveGraphResistance_eq_card_mul_sum_inv_pos_eigenvalues`, `effectiveGraphResistance_eq_card_mul_sum_inv_eigenvalues₀` |
| Problem 1 (`main.tex:151-154`) | `AugmentationInstance`, `encAugmentationInstance`, `MinEffResistanceAugmentation`, `MinEffResistanceAugmentationGeneral` |
| Theorem 2 (`main.tex:158-160`) | `theorem_T1_npHard` (literal connected-input Problem 1), `theorem_T1_general_npHard` (unrestricted-input variant) |
| Construction (`main.tex:170-172`, Mosk-Aoyama 2008) | `threeDisjointCopies`, `toAugmentationInstanceGeneral`; connected repair `connectedLift`, `connectedThreeCopies`, `toAugmentationInstance` |
| Lemma 3 (`main.tex:174-176`) | `lemma_part1` (and connected variant via `exists_augment_resistance_connectedThreeCopies_iff`) |
| Palacios's class $\Gamma_d$ (`main.tex:182-186`) | `InGammaClass` |
| Lemma 4 (`main.tex:187-191`) | `milovanovic_lower_bound`, `milovanovic_eq_iff` |
| Gervacio's $K_{n,n,n}$ formula (`main.tex:198-203`) | `effectiveResistance_completeEquipartiteGraph_three_same`, `effectiveResistance_completeEquipartiteGraph_three_diff`, `effectiveGraphResistance_completeEquipartiteGraph_three` |
| Lemma 5 (`main.tex:205-207`) | `lemma_main` |

## Upstream Reuse

The formalization builds directly on canonical carriers from `Mathlib`, `TauCeti`, `Cslib`, and `CslibFrontier`:

- `SimpleGraph`, `SimpleGraph.lapMatrix`, `SimpleGraph.completeEquipartiteGraph`, `SimpleGraph.Colorable`, and `SimpleGraph.ediam` from `Mathlib`;
- `Matrix.covariancePseudoInverse` and spectral functional calculus from `TauCeti.Analysis.Matrix.CovariancePseudoInverse` and `TauCeti.Analysis.Matrix.FunctionalCalculus`;
- `Cslib.Complexity.Graph`, `Cslib.Complexity.ThreeColoring`, `Cslib.Complexity.ThreeColoring_npHard`, `Cslib.Complexity.PolyTimeReducible`, `Cslib.Complexity.NPHard`, `encGraph`, `encNat`, `encRat`, and `Turing.MultiTapeTM.ComputableInPolyTime` from `Cslib` and `CslibFrontier`.

## Formalization Notes

1. **Connectedness of the reduced graph (`main.tex:151-154` vs. `main.tex:170-172`, `arXiv:2302.12628v1`)**: Problem 1 (`main.tex:151-154`) specifies an undirected, **connected**, simple input graph $G$. However, the Construction (`main.tex:170-172`, citing Mosk-Aoyama 2008) forms $G' = G_1 \sqcup G_2 \sqcup G_3$ from three disjoint copies of $G$, which is disconnected for every nonempty graph (`Papers.arxiv_2302_12628.not_connected_threeDisjointCopies`). Furthermore, the construction assumes $n > 1$ (since 1-vertex graphs are trivially 3-colorable) and implicitly requires the augmented graph $H$ to be connected so that $R_G(H) < \infty$. To stay faithful to both the stated problem and the paper's construction, we formalize and prove NP-hardness for **both**:
   - **Connected-input Problem 1 (`MinEffResistanceAugmentation`, `theorem_T1_npHard`)**: Each graph $G$ on $n$ vertices is first lifted to a connected graph $\hat{G}$ (`connectedLift G`) on $\hat{n} = 2n + 2 \ge 2$ vertices by attaching a hub $z_0$, a leaf $z_1$ adjacent to $z_0$, and a subdivided edge $z_0 - w_v - v$ for each $v \in V(G)$ (preserving 3-colorability via `colorable_connectedLift_iff`). Three copies of $\hat{G}$ are then joined by a triangle on the three hub copies `(0, z_0), (1, z_0), (2, z_0)` (`connectedThreeCopies G`, proved connected in `connected_connectedThreeCopies`). Because cyclic shifts `(i, x) \mapsto i + c(x) \pmod 3` assign distinct colors to the three hubs, the exact $K_{\hat{n},\hat{n},\hat{n}}$ augmentation equivalence holds (`exists_augment_resistance_connectedThreeCopies_iff`), yielding a polynomial-time reduction `toAugmentationInstance` into connected-input Problem 1.
   - **Unrestricted-input Problem 1 (`MinEffResistanceAugmentationGeneral`, `theorem_T1_general_npHard`)**: Allowing disconnected input graphs $G$ while requiring the augmented graph $H = (V, E \cup B)$ to be connected, we formalize the paper's literal disjoint-copies construction (`threeDisjointCopies`, `toAugmentationInstanceGeneral`), routing graphs with $n \le 1$ to the fixed YES-instance $(K_2, k = 0, t = 1)$.
2. **Threshold domain and encoding**: Problem 1 (`main.tex:152`) writes $t \in \mathbb{R}_{\ge 0}$; for a finite Turing-machine decision-problem encoding we represent the input threshold as a nonnegative rational $t \in \mathbb{Q}_{\ge 0}$ encoded via `encRat` and compared against `effectiveGraphResistance H : ℝ`. All reduction thresholds $(9n - 5)/2$ are half-integers, hence rational.
3. **Minor notation conventions**: In the definition of $\Gamma_d$ (`main.tex:184`), the paper writes $1 \le d \le n - 1$ for an $N$-vertex graph; we use `1 ≤ d ∧ d ≤ Fintype.card V - 1` (`InGammaClass`). In the three-copy constructions we index the three copies by `Fin 3` (`0, 1, 2`) rather than `{1, 2, 3}`.
4. **Scope of Theorem 2**: Theorem 2 (`main.tex:158-160`) states that Problem 1 is NP-hard, and the paper proves only NP-hardness (the passing prose remark at `main.tex:156` that the problem is in NP is outside the formal claim of Theorem 2).
