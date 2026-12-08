# Domains of Discontinuity of Lorentzian Affine Group Actions (`arXiv:2301.03707v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Michael Kapovich and Bernhard Leeb,
*Domains of discontinuity of Lorentzian affine group actions* (`arXiv:2301.03707v1`).

All definitions, lemmas, propositions, corollaries, and theorems are formalized inside
`namespace Papers.arxiv_2301_03707` and exported via `Papers/arxiv_2301_03707/` with zero
`sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero
external megatheorems.

## Source & Attribution

- **Title**: *Domains of discontinuity of Lorentzian affine group actions*
- **Author(s)**: Michael Kapovich, Bernhard Leeb
- **Copyright**: Copyright © 2023 Michael Kapovich, Bernhard Leeb (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.03707 (`arXiv:2301.03707v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Lean Code License**: Apache License 2.0 (`Apache-2.0`, https://www.apache.org/licenses/LICENSE-2.0)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

| Module | Summary |
| --- | --- |
| `Papers/arxiv_2301_03707/Defs.lean` | Ambient quadratic space $(V, q)$ of signature $(n+2, 2)$, orthogonal group $O(V, q)$, isotropic flag manifolds $\mathrm{F}_1$ and $\mathrm{F}_2$, Tits boundary incidence graph $\partial_{\mathrm{Tits}} X$, parabolic and Levi subgroups $P_L, G_{L, \hat{L}}$, Schubert cell decomposition, and Lemma 3 (`ellipsoid_inter_conics`). |
| `Papers/arxiv_2301_03707/Frames.lean` | Normalized opposite frames $(e, f)$, direct-sum projection $V = \mathrm{span}(e) \oplus \mathrm{span}(f) \oplus V'$, unipotent shears $s_{v'}$, Schubert cell map $h : V' \to L^{\mathrm{opp}}$, and thickening $\mathrm{Th}(C)$. |
| `Papers/arxiv_2301_03707/SchubertCell.lean` | Parabolic projection $\eta$, unipotent radical $U$, horoball stabilizer $G'_L = U \rtimes O(q')$, Lemmas 4–5, Schubert cell homeomorphism $h : V' \simeq_t L^{\mathrm{opp}}$, Proposition 6 (`prop_P1_schubertMap_equivariant`), and Lemma 7 (`lem_L0_quadric_iff`, `lem_L0_image_nullCone`). |
| `Papers/arxiv_2301_03707/Thickening.lean` | Lorentzian signature geometry of $V'$, Lemma 8 (`lem_L2_exists_opposite_ellipsoid_subset`), compactness/closedness of thickenings, Lemma 9 (`lem_L1_thickening_inter_opp_ssubset`), and Lemma 10 (`lem_L3_thickening_ssubset_univ`). |
| `Papers/arxiv_2301_03707/Hyperboloid.lean` | Hyperboloid model $\mathbb{H}(V', q')$, positive-definite reference norms $\|w\|_x$, hyperbolic distance $d(x, y) = \mathrm{arcosh}(-\langle x, y \rangle)$, and full isometric action of $O(V', q')$ with operator-norm bound `refNorm_lorentzOrth_le`. |
| `Papers/arxiv_2301_03707/ConvexCocompact.lean` | Unit-speed hyperbolic geodesics, geodesic direction vectors, discrete and convex-cocompact subgroups of $O(V', q')$, and three elementary cocycle growth bounds (`cocycle_bounds_of_isConvexCocompact`). |
| `Papers/arxiv_2301_03707/TauMod.lean` | Central Levi dilations $a_t$, semidirect product factorization of $G'_L$, $\tau_{\mathrm{mod}}$-convergence, $\tau_{\mathrm{mod}}$-regularity, limit set $\Lambda_{\tau_{\mathrm{mod}}}(\Gamma)$, parabolic counterexample (`counterexample_lemma_L560_parabolic`) and horoball-stabilizer repair (`lemma_limitSet_subset_quadricAtInfinity`) for Lemma 12, and Proposition 13 (`prop_pd`). |
| `Papers/arxiv_2301_03707/LorentzAffine.lean` | Intrinsic standard Lorentzian space $\mathbb{R}^{d-1, 1}$, orthogonal group $O(d-1, 1)$, affine group $\mathbb{R}^d \rtimes O(d-1, 1)$, intrinsic hyperboloid convex-cocompactness `StdIsConvexCocompact`, isometric equivalence with $V'$, and horoball embedding `stdHoroballEmbed`. |
| `Papers/arxiv_2301_03707/MainTheorem.lean` | Direct proof of $\tau_{\mathrm{mod}}$-regularity and $L \notin \Lambda_{\tau_{\mathrm{mod}}}(\Gamma)$ for convex-cocompact affine actions via cocycle asymptotics, central-dilation scaling of limit sets (`tauModLimitSet_conj_centralDilation`), Corollary 14 (`cor_convexCocompact_discontinuity`), and Theorem 2 (`thm_main`) for all $d \ge 1$. |
| `Papers/arxiv_2301_03707/NonVacuity.lean` | Unconditional non-degenerate infinite cyclic loxodromic affine witness in $\mathbb{R}^3 \rtimes O(2, 1)$ with nonzero translation cocycle jointly satisfying all hypotheses of `thm_main`, `cor_convexCocompact_discontinuity`, and `prop_pd`. |
| `Papers/arxiv_2301_03707/` | Top-level public re-export umbrella. |

## Paper-to-Lean Correspondence

| Source Item (`main.tex`) | Lean Declaration (`Papers.arxiv_2301_03707.*`) |
| --- | --- |
| Schubert cell decomposition (`main.tex`, L376–379) | `schubert_cell_decomposition` (`Defs.lean`) |
| Lemma 3: $E_{L, \hat{L}} = Q_L \cap Q_{\hat{L}}$ is an ellipsoid in $Q_L$ (`main.tex`, L393–406) | `ellipsoid_inter_conics` (`Defs.lean`) |
| Lemma 4: shears $s_{v'}$ lie in $P_L$, $\ker \eta$, unipotent, $s_{v'} \in U$ (`main.tex`, L432–440) | `OppositeFrame.lemma_shear_mem_parabolic_and_unipotent` (`SchubertCell.lean`) |
| Lemma 5: $\phi : v' \mapsto s_{v'}$ continuous monomorphism / isomorphism $V' \to U$ & homeomorphism $h : V' \simeq_t L^{\mathrm{opp}}$ (`main.tex`, L442–452) | `OppositeFrame.lemma_phi_continuous_monomorphism`, `OppositeFrame.schubertCellHomeomorph` (`SchubertCell.lean`) |
| Proposition 6: $O(V', q')$-equivariance of $h$ (`main.tex`, L458–489) | `OppositeFrame.prop_P1_shear_conj`, `OppositeFrame.prop_P1_schubertMap_equivariant` (`SchubertCell.lean`) |
| Lemma 7: $q'(v') = 0 \iff h(v') \in Q_{\hat{L}}$ (`main.tex`, L496–504) | `OppositeFrame.lem_L0_quadric_iff`, `OppositeFrame.lem_L0_image_nullCone` (`SchubertCell.lean`) |
| Lemma 8: neighborhood $N$ of $L$ in $Q_L$ contains $E_{L, \hat{L}}$ (`main.tex`, L507–513) | `lem_L2_exists_opposite_ellipsoid_subset` (`Thickening.lean`) |
| Lemma 9: $\mathrm{Th}(C) \cap L^{\mathrm{opp}} \subsetneq L^{\mathrm{opp}}$ for compact $C \subset Q_{\hat{L}} \cap L^{\mathrm{opp}}$ (`main.tex`, L525–534) | `lem_L1_thickening_inter_opp_ssubset` (`Thickening.lean`) |
| Lemma 10: $\mathrm{Th}(C) \subsetneq \mathrm{F}_1$ for compact $C \subset Q_L \setminus \{L\}$ (`main.tex`, L537–543) | `lem_L3_thickening_ssubset_univ`, `lem_L3_thickening_ne_univ` (`Thickening.lean`) |
| Lemma 12: $\Lambda_{\tau_{\mathrm{mod}}}(\Gamma) \subseteq Q_L$ (`main.tex`, L560–570) | `counterexample_lemma_L560_parabolic` (for literal $P_L$) & `lemma_limitSet_subset_quadricAtInfinity` (for $G'_L$) (`TauMod.lean`) |
| Proposition 13: $\mathrm{Th}(\Lambda_{\tau_{\mathrm{mod}}}(\Gamma)) \ne \mathrm{F}_1$ and proper discontinuity on $\mathrm{F}_1 \setminus \mathrm{Th}(\Lambda_{\tau_{\mathrm{mod}}}(\Gamma))$ (`main.tex`, L572–585) | `prop_pd` (`TauMod.lean`) |
| Central-dilation scaling $t \Lambda_{\tau_{\mathrm{mod}}}(\Gamma_{t_1}) = \Lambda_{\tau_{\mathrm{mod}}}(\Gamma_{t_2})$ & compactness in $Q_L \setminus \{L\}$ (`main.tex`, L619–625) | `OppositeFrame.tauModLimitSet_conj_centralDilation`, `OppositeFrame.tauModLimitSet_subset_quadricAtInfinity_sdiff_singleton` (`MainTheorem.lean`) |
| Corollary 14: $\mathrm{Th}(\Lambda_{\tau_{\mathrm{mod}}}(\Gamma)) \ne \mathrm{F}_1$ and proper discontinuity for convex-cocompact linear part (`main.tex`, L630–640) | `cor_convexCocompact_discontinuity` (`MainTheorem.lean`) |
| Theorem 2: every $\Gamma < \mathbb{R}^n \rtimes O(n-1, 1)$ with faithful convex-cocompact linear representation acts properly discontinuously on a nonempty open subset of $\mathbb{R}^{n-1, 1}$ (`main.tex`, L307–310) | `thm_main` (`MainTheorem.lean`) |
| Joint-hypothesis non-vacuity witnesses (`thm_main`, `cor_convexCocompact_discontinuity`, `prop_pd`) | `nonvacuity_thm_main_hypotheses`, `nonvacuity_cor_and_prop_pd_hypotheses`, `nonvacuity_thm_main_applied` (`NonVacuity.lean`) |

## Formalization Notes

1. **Lemma 12 (`main.tex:560`, `arXiv:2301.03707v1`) — Parabolic subgroup $P_L$ vs. horoball stabilizer $G'_L$**:
   The statement of Lemma 12 (`main.tex:560–563`) reads: *"The $\tau_{\mathrm{mod}}$-limit set $\Lambda_{\tau_{\mathrm{mod}}}(\Gamma)$ of every $\tau_{\mathrm{mod}}$-regular discrete subgroup $\Gamma < P_L$ is contained in $Q_L$."* However, the paragraph introducing this section (`main.tex:546`) restricts to $\Gamma < G'_L < P_L < G$, the first sentence of the proof (`main.tex:564`) explicitly uses that $\Gamma \le G'_L$ preserves every horoball centered at $L$, and Proposition 13 (`main.tex:573`) assumes $\Gamma < G'_L$. For the full parabolic subgroup $P_L$, the statement is false as literally written: `Papers.arxiv_2301_03707.counterexample_lemma_L560_parabolic` (`TauMod.lean`) constructs the discrete, $\tau_{\mathrm{mod}}$-regular infinite cyclic subgroup $\Gamma = \langle a_2 \rangle \le P_L$ generated by the central Levi dilation $a_2(e) = 2e$, $a_2(f) = \frac{1}{2} f$, $a_2|_{V'} = \mathrm{id}_{V'}$, and proves that $\hat{L} \in \Lambda_{\tau_{\mathrm{mod}}}(\Gamma) \setminus Q_L$. The sharp repaired statement for $\Gamma \le G'_L$ (`F.HoroballStabilizer`) is proved in `Papers.arxiv_2301_03707.lemma_limitSet_subset_quadricAtInfinity` (`TauMod.lean`), and all downstream results (`prop_pd`, `cor_convexCocompact_discontinuity`, `thm_main`) are proved under $\Gamma \le G'_L$ as stated in `main.tex:573`, `main.tex:592`, and `main.tex:308`.

2. **Ambient dimension indexing (`main.tex:317–322`, `arXiv:2301.03707v1`)**:
   The quadratic form $q = x_1 y_1 + x_2 y_2 + z_1^2 + \dots + z_m^2$ has signature $(m + 2, 2)$ rather than $(m, 2)$, so its orthogonal complement $V' = (L \oplus \hat{L})^\perp$ has Lorentzian signature $(m + 1, 1) = (d - 1, 1)$ where $d = m + 2 \ge 2$. The ambient space `AmbientSpace m` uses $m$ Euclidean coordinates $z_1, \dots, z_m$ (giving signature $(m+2, 2) = (d, 2)$ for $d = m + 2 \ge 2$), while `LorentzSpace d` and `thm_main` are stated intrinsically for $\mathbb{R}^{d-1, 1}$ across all $d \ge 1$ (handling $d = 1$ directly via finiteness of $O(0, 1)$ and $d \ge 2$ via the isometric embedding into `AmbientSpace (d - 2)`).
