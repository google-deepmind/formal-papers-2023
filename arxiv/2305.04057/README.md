# Feldman-Katok pseudo-orbits and topological pressure

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Feldman-Katok pseudo-orbits and topological pressure*
- **Author(s)**: Fangzhou Cai
- **Copyright**: Copyright © 2023 Fangzhou Cai (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.04057 (`arXiv:2305.04057`, `arXiv:2305.04057v1`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This project formalizes all definitions, remarks, propositions, lemmas, and theorems of Fangzhou Cai's preprint *Feldman-Katok pseudo-orbits and topological pressure* (`arXiv:2305.04057v1`) in Lean 4 on compact metric topological dynamical systems `(X, T)` with continuous real-valued potentials `f : C(X, ℝ)`. All results are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

Specifically, the formalization establishes:
1. **Feldman–Katok pseudo-chains and pseudo-orbits (Section 2.1)**: finite $FK$-$\alpha$-pseudo-chains of density $1 - \delta$, infinite $FK$-$\alpha$-pseudo-orbits $FKPO_{\alpha,\delta}(X, T, N_\delta)$ controlled by block bounds $N_\delta$, comparison with classical $\alpha$-pseudo-orbits $PO_\alpha(X, T)$ and alternating-orbit witnesses, and closedness and shift-invariance of $FKPO_{\alpha,\delta}$ in $X^{\mathbb{N}}$ (Proposition 2.5).
2. **Topological pressure via Feldman–Katok pseudo-orbits (Section 2.2)**: sequence $(n, \varepsilon)$-spanning and $(n, \varepsilon)$-separated partition sums `fkpoSpanSum` and `fkpoSepSum` on $X^{\mathbb{N}}$, separated-set equivalence for $PFKPO(X, T, f)$ (Lemma 2.6), equality with classical topological pressure $PFKPO(X, T, f) = P(X, T, f)$ (Theorem 2.7), and the $\inf_{\delta > 0}$ characterization and periodic $FK$-pseudo-orbit inclusions (Remark 2.8).
3. **Pseudo-orbits and scaled topological pressure (Section 2.3)**: scale functions $S : (0, 1) \to (0, \infty)$, classical scaled pressure $Sdim(X, T, f, S)$, pseudo-orbit scaled pressure $PSdim(X, T, f, S)$, periodic pseudo-orbit scaled pressure $PPSdim(X, T, f, S)$, equality $Sdim(X, T, f, S) = PSdim(X, T, f, S)$ without assuming Lipschitz continuity of $T$, and equality $Sdim(X, T, f, S) = PPSdim(X, T, f, S)$ when $f \ge 0$ and $S$ is non-increasing (Theorem 2.9).
4. **Topological pressure for the Feldman–Katok metric (Section 3)**: order-preserving $(n, \delta)$-matches, $\bar{f}_{n,\delta}$, the Feldman–Katok pseudometric $d_{FK_n}$, $FK$-$(n, \varepsilon)$-spanning and separated partition sums `fkSpanSum` and `fkSepSum`, separated-set characterization of $PFK(X, T, f)$ (Lemma 3.1), and equality $PFK(X, T, f) = P(X, T, f)$ (Theorem 3.2).

## Module Map

| Module | Contents |
|:--- |:--- |
| `PaperLib/Dynamics/ThermodynamicFormalism/MetricPressure.lean` | Compact metric Bowen partition sums, uniform-continuity step chains, and Bowen–Walters metric pressure equivalence |
| `Papers/arxiv_2305_04057/` | Top-level module exporting all formalization files for `arXiv:2305.04057` |
| `Papers/arxiv_2305_04057/Common.lean` | Weighted sequence metric $\tilde{d}$ on $X^{\mathbb{N}}$, compact ball partitions, binomial entropy bounds, and Fekete submultiplicative growth bounds |
| `Papers/arxiv_2305_04057/PseudoOrbits.lean` | Section 2.1: $PO_\alpha$, $FK$-$\alpha$-pseudo-chains (Def. 2.1), $FKPO_{\alpha,\delta}$ (Def. 2.3), Remarks 2.2 & 2.4, and Proposition 2.5 |
| `Papers/arxiv_2305_04057/SequencePressure.lean` | Section 2.2: sequence $(n, \varepsilon)$-spanning/separated sets, `fkpoSpanSum`, `fkpoSepSum`, `pfkpo`, Lemma 2.6, and covering sums |
| `Papers/arxiv_2305_04057/SequencePressureEquiv.lean` | Section 2.2: combinatorial approximation covers, Theorem 2.7 ($PFKPO(X, T, f) = P(X, T, f)$), and Remark 2.8 |
| `Papers/arxiv_2305_04057/ScaledPressure.lean` | Section 2.3: scale functions $S$, `sdim`, `psdim`, `ppsdim`, and spanning–separated equivalences |
| `Papers/arxiv_2305_04057/ScaledPseudoOrbitPressure.lean` | Section 2.3: Theorem 2.9(1), proving $Sdim(X, T, f, S) = PSdim(X, T, f, S)$ without Lipschitz continuity of $T$ |
| `Papers/arxiv_2305_04057/ScaledPeriodicPressure.lean` | Section 2.3: Theorem 2.9(2), proving $Sdim(X, T, f, S) = PPSdim(X, T, f, S)$ for $f \ge 0$ and non-increasing $S$ |
| `Papers/arxiv_2305_04057/FKMetricPressure.lean` | Section 3: $(n, \delta)$-matches, $\bar{f}_{n,\delta}$, $d_{FK_n}$, `fkSpanSum`, `fkSepSum`, `pfk`, Lemma 3.1, and Theorem 3.2 |

## Main Results

| Paper Reference | Lean Declaration (`Papers.arxiv_2305_04057.*`) | Statement |
|:--- |:--- |:--- |
| Definition 2.1 | `IsFKPseudoChain` | Finite $FK$-$\alpha$-pseudo-chain of density $1 - \delta$ |
| Remark 2.2 | `isFKPseudoChain_of_forall_dist_le` | Every classical $\alpha$-pseudo-chain is an $FK$-$\alpha$-pseudo-chain |
| Definition 2.3 | `IsFKPseudoOrbit`, `fkPseudoOrbitSet` | Infinite $FK$-$\alpha$-pseudo-orbit controlled by $N_\delta$ |
| Remark 2.4 | `alphaPseudoOrbitSet_subset_fkPseudoOrbitSet`, `isFKPseudoOrbit_alternating`, `fkPseudoOrbitSet_mono_alpha` | Inclusion $PO_\alpha \subseteq FKPO_{\alpha,\delta}$, alternating-orbit separation, and $\alpha$-monotonicity |
| Proposition 2.5 | `oneSidedShift_mem_fkPseudoOrbitSet`, `isClosed_fkPseudoOrbitSet`, `isCompact_fkPseudoOrbitSet` | Shift-invariance and closedness/compactness of $FKPO_{\alpha,\delta}$ in $X^{\mathbb{N}}$ |
| Lemma 2.6 | `pfkpo_eq_sep` | Separated-set formula for $PFKPO(X, T, f)$ |
| Theorem 2.7 | `pfkpo_eq_topologicalPressure` | $PFKPO(X, T, f) = P(X, T, f)$ |
| Remark 2.8 | `pfkpo_inf_delta_eq_topologicalPressure`, `periodicFKPseudoOrbitSet` | $\inf_{\delta > 0}$ characterization and periodic $FK$-pseudo-orbit inclusions |
| Theorem 2.9 (1) | `sdim_eq_psdim` | $Sdim(X, T, f, S) = PSdim(X, T, f, S)$ for arbitrary continuous $T$ |
| Theorem 2.9 (2) | `sdim_eq_ppsdim` | $Sdim(X, T, f, S) = PPSdim(X, T, f, S)$ when $f \ge 0$ and $S$ is non-increasing |
| Lemma 3.1 | `pfk_eq_sep` | Separated-set formula for $PFK(X, T, f)$ |
| Theorem 3.2 | `pfk_eq_topologicalPressure` | $PFK(X, T, f) = P(X, T, f)$ |
