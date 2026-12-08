# Convergence of Spectral Truncations for Compact Metric Groups (`arXiv:2310.14733`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Yvann Gaudillot--Estrada** and **Walter D. van Suijlekom**, *Convergence of spectral truncations for compact metric groups*, `arXiv:2310.14733` (*International Mathematics Research Notices*, 2025, DOI: `10.1093/imrn/rnaf197`).

## Formalization Notes

Formalization notes for Yvann Gaudillot--Estrada and Walter D. van Suijlekom, *Convergence of Spectral Truncations for Compact Metric Groups*, `arXiv:2310.14733` (DOI: `10.1093/imrn/rnaf197`).

### 1. Positivity of the Archimedean Order Unit in Section 2.1, Definition 1

- **Source location**: `arXiv:2310.14733`, Section 2.1 (*Order-unit spaces*), Definition 1 (`main.tex`, lines 81–85) and the subsequent paragraph (`main.tex`, lines 91–94).
- **Note**: Definition 1 defines an archimedean order unit $e \in A$ in a real ordered vector space $A$ by:
  1. for each $a \in A$ there is an $r \in \mathbb{R}$ such that $a \le r e$;
  2. if $a \in A$ and $a \le r e$ for all $r \in \mathbb{R}_+$, then $a \le 0$.

  In the cited reference (E. M. Alfsen, *Compact Convex Sets and Boundary Integrals*, Springer-Verlag, 1971, Chapter II, §1), an order unit is taken in the positive cone ($0 \le e$, equivalently requiring $r \in \mathbb{R}_+$ in condition (1)). When $r \in \mathbb{R}$ in condition (1) is allowed to be negative without assuming $0 \le e$, the real ordered vector space $A = \mathbb{R}$ (with its usual ordering) and element $e = -1$ satisfy both conditions (1) (taking $r = -a$) and (2) (vacuously, since no real $a$ satisfies $a \le -r$ for all $r > 0$). However, for $(A, e) = (\mathbb{R}, -1)$, no monotone linear map $\phi : \mathbb{R} \to \mathbb{R}$ satisfies $\phi(1) = -1$ (so no order-unit morphism $\mathbb{R} \to A$ exists, contrary to `main.tex`, line 92), and the symmetric interval set $\{t > 0 : -t e \le a \le t e\}$ defining the order-unit norm (`main.tex`, line 93) is empty for every $a \in \mathbb{R}$.
- **Lean counterexample**:
  - `Papers.arxiv_2310_14733.neg_one_satisfies_unconstrained_order_unit_axioms` (`Papers/arxiv_2310_14733/OrderUnit.lean`) verifies that $(A, e) = (\mathbb{R}, -1)$ satisfies literal conditions (1) and (2).
  - `Papers.arxiv_2310_14733.not_exists_monotone_linear_map_one_eq_neg_one` (`Papers/arxiv_2310_14733/OrderUnit.lean`) proves that no monotone $\mathbb{R}$-linear map $\phi : \mathbb{R} \to \mathbb{R}$ satisfies $\phi(1) = -1$.
  - `Papers.arxiv_2310_14733.orderUnitIntervalSet_neg_one_eq_empty` (`Papers/arxiv_2310_14733/OrderUnit.lean`) proves that $\{t > 0 : -t \cdot (-1) \le a \le t \cdot (-1)\} = \emptyset$ for every $a \in \mathbb{R}$.
- **Formalized statement**: `Papers.arxiv_2310_14733.IsArchimedeanOrderUnit` and `Papers.arxiv_2310_14733.OrderUnitSpace` (`Papers/arxiv_2310_14733/OrderUnit.lean`) include $0 \le e$, which `Papers.arxiv_2310_14733.isArchimedeanOrderUnit_iff_exists_pos` shows is equivalent to requiring $r > 0$ in condition (1) as in Alfsen (1971, Chapter II, §1). Under this formulation, all properties in Section 2.1 hold (with the standard nonzero-space assumption `[Nontrivial A]` made explicit where injectivity of $\mathbb{R} \to A$ or nonemptiness of $S(A)$ is asserted).

## Source & Attribution

- **Title**: *Convergence of Spectral Truncations for Compact Metric Groups*
- **Author(s)**: Yvann Gaudillot--Estrada, Walter D van Suijlekom
- **Copyright**: Copyright © 2025 Yvann Gaudillot--Estrada, Walter D van Suijlekom (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.14733 (`arXiv:2310.14733v1`); DOI: https://doi.org/10.1093/imrn/rnaf197; International Mathematics Research Notices (Rank #36)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every mathematical definition, example, proposition, theorem, and formalizable remark of `arXiv:2310.14733` is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), without external axiom pillars or open-conjecture assumptions (Remark 7 and the Dirac-operator comparison in Remark 10 are informal literature commentary, while the Lip-norm regularity statement in Remark 10 is proved in `exists_lipschitzWith_of_mem_representativeSubmodule` and `representativeSubmodule_real_le_lipschitzSubalgebra`). All paper-specific declarations reside in `namespace Papers.arxiv_2310_14733`.

Let $(G, d)$ be a compact group equipped with a bi-invariant metric $d$, with normalized Haar probability measure $\mu_H$ and Peter–Weyl Hilbert-space decomposition
$$
L^2(G) = \widehat{\bigoplus}_{\nu \in \widehat{G}} E_\nu \otimes E_\nu^*.
$$
For each finite subset $\Lambda \subseteq \widehat{G}$ of equivalence classes of irreducible unitary representations, let $P_\Lambda$ be the orthogonal projection onto $L^2(G)_\Lambda = \bigoplus_{\nu \in \Lambda} E_\nu \otimes E_\nu^*$, and let $\mathcal{A}_\Lambda = P_\Lambda \mathcal{A} P_\Lambda$ be the compression of the real Lipschitz order-unit algebra $\mathcal{A}$ of $(G, d)$, equipped with the restricted regular-translation Lip-seminorm $L_\Lambda = \|\cdot\|_{\lambda,\rho}|_{\mathcal{A}_\Lambda}$. The formalization proves:

1. **Order-unit and quantum metric space theory (Section 2)**: Banach–Alaoglu weak-\* compactness of state spaces (`State.instCompactSpace`), Kadison's state-norm identity (`norm_eq_ciSup_state`), Rieffel's total-boundedness criterion for Lip-norms (`isLipNorm_iff_totallyBounded`), isometric identification of the classical Lipschitz state space $S(\mathcal{A}(X), L)$ with the Kantorovich–Rubinstein $1$-Wasserstein space of Borel probability measures (`lipschitzStateSpaceIsometryEquiv`), and the Gromov–Hausdorff upper bound $d_{\mathrm{GH}}(S(A, L_A), S(B, L_B)) \le \epsilon$ for $C^1$-approximate order isomorphisms (`ghDist_stateSpace_le`, `ghDist_stateSpace_le_approxOrderIsoConst`, Theorem 6).
2. **Spectral truncations of compact metric groups (Section 3)**: Isometric order-unit embedding of $\mathcal{A}(G)$ into $\mathcal{B}(L^2(G))_{\mathrm{sa}}$ (`lipschitzMulHom`), equality of the classical Lipschitz seminorm $L(f)$ with the regular unitary conjugation seminorms $\|M_f\|_\lambda = \|M_f\|_\rho = \|M_f\|_{\lambda,\rho}$ (`ofReal_lipSeminorm_eq_leftOpLipENorm`, `ofReal_lipSeminorm_eq_rightOpLipENorm`, `ofReal_lipSeminorm_eq_biOpLipENorm`), proof that $(\mathcal{A}_\Lambda, L_\Lambda)$ is a quantum metric space with quantum metric compression morphism $\tau_\Lambda : (\mathcal{A}(G), L) \to (\mathcal{A}_\Lambda, L_\Lambda)$ (`isLipNorm_truncatedLipSeminorm`, `truncCompressionQuantumMetricHom`, Proposition 9), and Lip-norm regularity on the linear span of coordinate elements of all finite-dimensional continuous representations (`exists_lipschitzWith_of_mem_representativeSubmodule`, `representativeSubmodule_real_le_lipschitzSubalgebra`, Remark 10).
3. **Gromov–Hausdorff convergence of truncated state spaces (Section 4)**: Construction of the reverse quantum metric morphism $\upsilon_\Lambda^\mu : (\mathcal{A}_\Lambda, L_\Lambda) \to (\mathcal{A}(G), L)$ for any liftable Borel probability measure $\mu$ together with the upper bound $d_{\mathrm{GH}}(S(\mathcal{A}_\Lambda, L_\Lambda), S(\mathcal{A}(G), L)) \le \int_G d(1, x)\,d\mu(x)$ (`reverseQuantumMetricHom`, `ghDist_truncatedStateSpace_le_integral_dist`, Proposition 14), weak-\* density of liftable states $S_{\mathcal{F}}$ in $S(\mathcal{A}(G))$ (`dense_liftableStateSet`, `exists_isLiftable_integral_dist_le`, Proposition 15), and convergence of the directed net $(S(\mathcal{A}_\Lambda, L_\Lambda))_{\Lambda}$ to $S(\mathcal{A}(G), L)$ in Gromov–Hausdorff space (`tendsto_truncatedStateSpace_toGHSpace`, `tendsto_ghDist_truncatedStateSpace_zero`, Theorem 16), instantiated concretely on both the circle group $U(1)$ and the infinite non-abelian unitary Lie group $U(2)$ (`tendsto_circle_truncatedStateSpace_toGHSpace`, `tendsto_u2Group_truncatedStateSpace_toGHSpace`, `u2Group_convergence_nonvacuity`).

## Section-to-Module Mapping

| Source section | Lean module | Main results formalized |
|:--- |:--- |:--- |
| Section 2.1 (*Order-unit spaces*) | `Papers/arxiv_2310_14733/OrderUnit.lean` | `OrderUnitSpace`, `OrderUnitHom`, `scalarOrderUnitHom`, `unique_orderUnitHom_real`, `injective_scalarOrderUnitHom`, `State`, `State.instCompactSpace`, `norm_eq_ciSup_state`, `dense_of_convex_of_norm_eq_sSup` |
| Section 2.2 (*Lip-norms and GH convergence*) | `Papers/arxiv_2310_14733/QuantumMetric.lean` | `IsLipNorm`, `stateEDist_le_two_mul_of_quotient_bound`, `isLipNorm_iff_totallyBounded`, `QuantumMetricSpace`, `StateSpace`, `QuantumMetricHom`, `ghDist_stateSpace_le`, `ghDist_stateSpace_le_approxOrderIsoConst` (Theorem 6 `\label{GHstate}`) |
| Section 2.2 (Example 5) & Section 4 (Remark 11) | `Papers/arxiv_2310_14733/LipschitzAlgebra.lean` | `LipschitzAlgebra`, `lipSeminorm`, `dense_range_toContinuousMap`, `stateContinuousMapHomeomorph`, `measureStateHomeomorph`, `wassersteinEDist_one_eq_iSup_lipSeminorm` |
| Section 3 (Definition 8) & Section 3.1 (Remark 10) | `Papers/arxiv_2310_14733/MetricGroup.lean` | `IsBiInvariantMetric`, `isTopologicalGroup_of_isBiInvariantMetric`, `mulContinuousMap`, `peterWeylSubspace`, `peterWeylProj`, `norm_eq_sSup_abs_re_inner_mulContinuousMap`, `exists_lipschitzWith_of_mem_representativeSubmodule`, `CircleMetricGroup`, `U2Group` |
| Sections 3 & 3.1 (*Self-adjoint operators & actions*) | `Papers/arxiv_2310_14733/SelfAdjointOp.lean`, `Papers/arxiv_2310_14733/TranslationAction.lean` | `BoundedSelfAdjoint`, `vectorState`, `compressHom`, `leftConj`, `rightConj`, `tauCompression`, `leftOpLipENorm`, `rightOpLipENorm`, `biOpLipENorm`, `norm_tauCompression_mulSelfAdjoint_sub_scalarOrderUnitHom_le` |
| Section 2.2 (Example 5), Section 3 & Section 3.1 | `Papers/arxiv_2310_14733/SpectralTruncation.lean` | `instQuantumMetricSpaceLipschitzAlgebra`, `lipschitzStateSpaceIsometryEquiv`, `ofReal_lipSeminorm_eq_leftOpLipENorm`, `TruncatedAlgebra`, `isLipNorm_truncatedLipSeminorm`, `truncCompressionQuantumMetricHom` (Proposition 9 `\label{lipnorm}`) |
| Section 4 & Section 3.1 (Remark 10) | `Papers/arxiv_2310_14733/Convergence.lean` | `IsLiftable`, `liftedState`, `liftedState_mono` (Remark 13), `reverseQuantumMetricHom`, `ghDist_truncatedStateSpace_le_integral_dist` (Proposition 14 `\label{estimation}`), `dense_liftableStateSet`, `exists_isLiftable_integral_dist_le` (Proposition 15 `\label{density}`), `tendsto_truncatedStateSpace_toGHSpace` (Theorem 16 `\label{thm}`), `representativeSubmodule_real_le_lipschitzSubalgebra`, `u2Group_convergence_nonvacuity` |
| Paper umbrella | `Papers/arxiv_2310_14733/` | Re-exports all modules of `Papers.arxiv_2310_14733` |

## Source Notes

See `## Formalization Notes` for a note on positivity ($0 \le e$, equivalently $r \in \mathbb{R}_+$ in condition (1) as in Alfsen, 1971, Chapter II, §1) in Section 2.1, Definition 1, accompanied by a Lean counterexample on $(\mathbb{R}, -1)$ (`neg_one_satisfies_unconstrained_order_unit_axioms`, `not_exists_monotone_linear_map_one_eq_neg_one`, `orderUnitIntervalSet_neg_one_eq_empty` in `Papers/arxiv_2310_14733/OrderUnit.lean`). Also note that classical Gromov–Hausdorff distance is defined on nonempty compact metric spaces, so net convergence in `GromovHausdorff.GHSpace` is indexed over nonempty finite subsets $\Lambda \subseteq \widehat{G}$ (`NonemptyIrrepFinset G`, which is cofinal in all finite subsets since $\widehat{G}$ contains the trivial representation).
