# Specification and $\omega$-Chaos in Non-Compact Systems (`arXiv:2305.16168v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Specification and $\omega$-chaos in non-compact systems*
- **Authors**: Cordell Hammon, Jonathan Meddaugh, Jasmin Mohn, and Brian E. Raines
- **Source**: [arXiv:2305.16168v1](https://arxiv.org/abs/2305.16168) (`https://arxiv.org/abs/2305.16168`, `arXiv:2305.16168v1`, submitted 2023-05-25; primary compiled LaTeX source `FINALDRAFT_Lindelof_Spaces_With_Infinite_Spec.tex`, matching the latest version `v1`)
- **Copyright**: Copyright © 2023 Cordell Hammon, Jonathan Meddaugh, Jasmin Mohn, and Brian E. Raines (retained under the Creative Commons license; no separate copyright line appears in the compiled LaTeX source)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/), [legal code](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Warranty disclaimer**: Provided without warranties of any kind (see Section 5 of CC BY 4.0 for the disclaimer of warranties and limitation of liability)
- **Modifications / Adaptation notice**: This Lean 4 formalization (`Papers/arxiv_2305_16168/`, `Papers/arxiv_2305_16168/*.lean`, and `README.md`) is an AI-generated adaptation derived from the source preprint.
- **Non-endorsement notice**: No endorsement of this formalization or its adaptation by the original authors or any licensor is implied.

## Overview & Scope

This directory formalizes all definitions, lemmas, symbolic examples, and the Main Theorem of Hammon–Meddaugh–Mohn–Raines (`arXiv:2305.16168v1`). Every theorem is proved in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms or conjecture hypotheses.

Reusable dynamical-systems foundations ($\omega$-limit sets, $\omega$-chaos, local distance expansion, finite and infinite specification, and disjoint one-sided binary Sturmian orbit closures) are shared through `PaperLib.Dynamics.OmegaChaos`.

### Mathematical Summary

Let $(X, f)$ be a dynamical system consisting of a continuous surjection $f : X \to X$ on a Lindelöf metric space $X$ that is locally distance expanding (there exist $\eta > 0$ and $\lambda > 1$ such that $0 < d(x, y) < \eta \implies d(f(x), f(y)) > \lambda\, d(x, y)$) and satisfies the infinite orbit specification property (ISP). Suppose there exist three points $t_0, t_1, s \in X$ whose forward orbit closures $\overline{\mathrm{Orb}_f(t_0)}$, $\overline{\mathrm{Orb}_f(t_1)}$, and $\overline{\mathrm{Orb}_f(s)}$ are pairwise separated by strictly positive infimum distance $d(A, B) = \inf \{d(a, b) : a \in A, b \in B\}$.

Starting from an uncountable family $W \subseteq 2^\omega$ of non-periodic Sturmian sequences whose $\omega$-limit sets are uncountable and whose forward shift orbit closures are pairwise disjoint, each $\beta \in 2^\omega$ yields closed orbit-block sets $E_\beta$, forward-saturated unions $G_\beta = \bigcup_i f^i(E_\beta)$ and $H'_\beta = \bigcup_{\alpha \in \omega_\sigma(\beta)} G_\alpha$, and closures $H_\beta = \overline{H'_\beta}$. Using the Lindelöf property of $X$ on each closed subspace $H_\beta$, countable open covers $\{U_{z, n}\}_{z \in H_\beta}$ at finite-horizon scales $\varepsilon / 4$ are extracted, interleaved via Cantor pairing with growing orbit segments of $s$ inside an arbitrary open ball $B_D(\xi)$, and realized by ISP as points $p_\beta \in B_{\varepsilon / 8}(\xi)$ satisfying
$$H_\beta \cup \{s\} \subseteq \omega_f(p_\beta) \qquad\text{and}\qquad \omega_f(p_\chi) \cap H'_\beta = \emptyset \quad (\beta \ne \chi \in W).$$
Thus $\{p_\beta : \beta \in W\}$ is an uncountable $\omega$-scrambled subset inside $B_D(\xi)$, establishing dense $\omega$-chaos for $(X, f)$.

### Strict Generalizations & Concrete Witnesses

- **Strict generalization of `MainThm` (open-set uncountability derived as a consequence)**: The paper's Main Theorem includes the assumption that every open set of $X$ is uncountable (intended as every nonempty open set). Because the Section 3 diagonalization and injectivity of $\beta \mapsto p_\beta$ already produce uncountably many points inside $B_D(\xi)$, uncountability of every nonempty open set is unnecessary as an input hypothesis and is instead proved a posteriori from dense $\omega$-chaos (`Papers.arxiv_2305_16168.not_countable_of_isOpen_nonempty_of_exhibitsDenseOmegaChaos` and `Papers.arxiv_2305_16168.not_countable_of_isOpen_nonempty_of_isLocallyExpanding_of_hasInfiniteOrbitSpecification`). Accordingly, `Papers.arxiv_2305_16168.exhibitsDenseOmegaChaos_of_isLocallyExpanding_of_hasInfiniteOrbitSpecification` and `Papers.arxiv_2305_16168.IsSurjectiveDynamicalSystem.exhibitsDenseOmegaChaos` establish the full conclusion of `MainThm` under strictly weaker hypotheses.
- **Alphabet generality for shift spaces**: `Papers.arxiv_2305_16168.hasInfiniteOrbitSpecification_oneSidedShift`, `Papers.arxiv_2305_16168.hasInfiniteOrbitSpecification_oneSidedShift_numberShift`, and `Papers.arxiv_2305_16168.hasInfiniteOrbitSpecification_oneSidedShift_subtype_real` establish ISP for one-sided full shifts $\Sigma^\omega$ without requiring $|\Sigma| \ge 2$.
- **Non-compact, binary, and non-dense realizations**: `Papers.arxiv_2305_16168.exhibitsDenseOmegaChaos_oneSidedShift_nat` simultaneously verifies `¬ CompactSpace (ℕ → ℕ)`, `LindelofSpace (ℕ → ℕ)`, `IsSurjectiveDynamicalSystem`, `IsLocallyExpanding`, `HasInfiniteOrbitSpecification`, open-set uncountability, `ExhibitsDenseOmegaChaos`, and `ExhibitsOmegaChaos` on Baire space $(\mathbb{N}^\omega, \sigma)$ under `Papers.arxiv_2305_16168.numberShiftMetricSpace ℕ`. Additionally, `Papers.arxiv_2305_16168.exhibitsDenseOmegaChaos_oneSidedShift_finTwo` and `Papers.arxiv_2305_16168.exhibitsDenseOmegaChaos_oneSidedShift_finTwo_numberShift` establish dense $\omega$-chaos on $2^\omega$, while `Papers.arxiv_2305_16168.exists_exhibitsOmegaChaos_not_exhibitsDenseOmegaChaos` formalizes the Section 2 and Section 3 remark that affixing a countable identity component yields $\omega$-chaos without dense $\omega$-chaos.

## Formalization Notes

None.

## Section-to-Module Mapping

| Source Section (`arXiv:2305.16168v1`) | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| Umbrella export | `Papers/arxiv_2305_16168/` | Publicly re-exports all four modules below |
| Sec. 2 (`defs`, lines 98–170, 200–241): set distance, dynamical systems, prime period, $\omega$-chaos, SP/ISP equivalence on compact spaces, $(*)^M$-gap shadowing, local expansion closeness | `Papers/arxiv_2305_16168/Defs.lean` | `Papers.arxiv_2305_16168.setDist`, `Papers.arxiv_2305_16168.setDist_pos_iff_ne_zero`, `Papers.arxiv_2305_16168.IsSurjectiveDynamicalSystem`, `Papers.arxiv_2305_16168.HasPrimePeriod`, `Papers.arxiv_2305_16168.hasInfiniteOrbitSpecification_iff_hasOrbitSpecification_of_compact`, `Papers.arxiv_2305_16168.specPatternEntry`, `Papers.arxiv_2305_16168.exists_orbit_shadow_specPattern`, `Papers.arxiv_2305_16168.exists_orbit_shadow_finSpecPattern`, `Papers.arxiv_2305_16168.dist_lt_mul_zpow_neg_of_isLocallyExpandingWith`, `Papers.arxiv_2305_16168.tendsto_of_isLocallyExpandingWith` |
| Sec. 2 (lines 170–189, 238–247): shift space metric, ISP on $\Sigma^\omega$, word prepending, dense $\omega$-chaos on $2^\omega$, Baire space topology | `Papers/arxiv_2305_16168/ShiftSpace.lean` | `Papers.arxiv_2305_16168.numberShiftDist`, `Papers.arxiv_2305_16168.numberShiftMetricSpace`, `Papers.arxiv_2305_16168.numberShiftDist_subtype_real_eq`, `Papers.arxiv_2305_16168.finTwoRealMetricSpace`, `Papers.arxiv_2305_16168.isLocallyExpandingWith_oneSidedShift`, `Papers.arxiv_2305_16168.hasInfiniteOrbitSpecification_oneSidedShift`, `Papers.arxiv_2305_16168.hasInfiniteOrbitSpecification_oneSidedShift_subtype_real`, `Papers.arxiv_2305_16168.discreteOmegaLimit_oneSidedShift_prependWord`, `Papers.arxiv_2305_16168.lindelofSpace_pi_nat`, `Papers.arxiv_2305_16168.not_compactSpace_nat_arrow_nat`, `Papers.arxiv_2305_16168.exhibitsOmegaChaos_oneSidedShift_finTwo`, `Papers.arxiv_2305_16168.exhibitsDenseOmegaChaos_oneSidedShift_finTwo`, `Papers.arxiv_2305_16168.exhibitsDenseOmegaChaos_oneSidedShift_finTwo_numberShift` |
| Sec. 3 (lines 257–377): block schedules $(a_i, b_i)$, closed/disjoint/aperiodic sets $E_\beta$, saturated sets $G_\beta, H'_\beta, H_\beta$, uncountability, separation $E_\beta \cap H_\chi = \emptyset$ | `Papers/arxiv_2305_16168/OrbitBlocks.lean` | `Papers.arxiv_2305_16168.orbitBlockStart`, `Papers.arxiv_2305_16168.orbitBlockEnd`, `Papers.arxiv_2305_16168.orbitBlockSet`, `Papers.arxiv_2305_16168.isClosed_orbitBlockSet`, `Papers.arxiv_2305_16168.disjoint_orbitBlockSet`, `Papers.arxiv_2305_16168.orbitBlockSet_inter_nonempty_iff`, `Papers.arxiv_2305_16168.disjoint_orbitBlockSet_periodicPts`, `Papers.arxiv_2305_16168.not_hasPrimePeriod_of_mem_orbitBlockSet`, `Papers.arxiv_2305_16168.iterate_orbitBlockStart_mem_orbitBlockSet`, `Papers.arxiv_2305_16168.orbitBlockOrbit`, `Papers.arxiv_2305_16168.omegaOrbitBlockSet`, `Papers.arxiv_2305_16168.closureOmegaOrbitBlockSet`, `Papers.arxiv_2305_16168.not_countable_omegaOrbitBlockSet`, `Papers.arxiv_2305_16168.disjoint_orbitBlockSet_closureOmegaOrbitBlockSet` |
| Sec. 1 & Sec. 3 (lines 92–94, 253–255, 395–533): Lindelöf covers $U_{z, n}$, diagonal schedule $p_\beta$, inclusion $H_\beta \cup \{s\} \subseteq \omega(p_\beta)$, disjointness $\omega(p_\chi) \cap H'_\beta = \emptyset$, Main Theorem, Baire space witness | `Papers/arxiv_2305_16168/MainTheorem.lean` | `Papers.arxiv_2305_16168.orbitBlockNbhd`, `Papers.arxiv_2305_16168.exists_orbitBlockCoverSeq`, `Papers.arxiv_2305_16168.diagTargetSeq`, `Papers.arxiv_2305_16168.diagBoundSeq`, `Papers.arxiv_2305_16168.exists_diagShadowPoint`, `Papers.arxiv_2305_16168.closureOmegaOrbitBlockSet_union_singleton_subset_discreteOmegaLimit`, `Papers.arxiv_2305_16168.disjoint_discreteOmegaLimit_omegaOrbitBlockSet`, `Papers.arxiv_2305_16168.exhibitsDenseOmegaChaos_of_isLocallyExpanding_of_hasInfiniteOrbitSpecification`, `Papers.arxiv_2305_16168.IsSurjectiveDynamicalSystem.exhibitsDenseOmegaChaos`, `Papers.arxiv_2305_16168.not_countable_of_isOpen_nonempty_of_exhibitsDenseOmegaChaos`, `Papers.arxiv_2305_16168.not_countable_of_isOpen_nonempty_of_isLocallyExpanding_of_hasInfiniteOrbitSpecification`, `Papers.arxiv_2305_16168.exists_exhibitsOmegaChaos_not_exhibitsDenseOmegaChaos`, `Papers.arxiv_2305_16168.exhibitsDenseOmegaChaos_oneSidedShift_nat` |

## Building

From the repository root, build and check axioms for the paper umbrella target:

```bash
lake build
lake exe runLinter --no-build
```
