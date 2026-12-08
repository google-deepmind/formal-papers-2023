# Block occurrences in the binary expansion (`arXiv:2309.00142`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Bartosz Sobolewski and Lukas Spiegelhofer, *Block occurrences in the binary expansion* (`arXiv:2309.00142`).

## Source & Attribution

- **Title**: *Block occurrences in the binary expansion*
- **Author(s)**: Bartosz Sobolewski, Lukas Spiegelhofer
- **Copyright**: Copyright © 2023 Bartosz Sobolewski, Lukas Spiegelhofer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00142 (`arXiv:2309.00142v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized source**: `Block_occurences.tex` (`arXiv:2309.00142`).
- **Coverage**: Every definition, lemma, proposition, and theorem in Sections 1.1, 2, and 3 of the paper—culminating in the quantitative Gaussian local limit theorem (`\label{thm_main}`, `exists_diffDensity_gaussian_approx`)—is formalized. Motivating historical results quoted in the Introduction (`[Kummer1852]`, `[Besineau1972]`, `[DrmotaKauersSpiegelhofer2016]`, and `[SpiegelhoferWallner2021]` Theorems A and B) and the open conjectures (Cusick's Hamming weight conjecture and its $\mathsf{r}$-analogue `\eqref{eqn_cusick_GRS}`) are background/open questions and are not asserted as axioms.
- **Statement discrepancies**: Lemma 3.8 states $\|\widetilde{S}_t(\vartheta)\|_\infty \le K N |\vartheta|^3$ for all $t \in \mathbb{N}$ via the claim $\widetilde{S}_0 = 0$, whereas $\widetilde{S}_0(\vartheta) \ne 0$ for $\vartheta \ne 0$ while $N = |0|_{\mathtt{01}} = 0$. We prove the $O(|\vartheta|^3)$ bound at $t = 0$ (`exists_charVecErr_zero_bound`), prove Lemma 3.8 for all $t \ge 1$ (`exists_charVecErr_bound`), disprove the unrestricted $t = 0$ statement (`not_exists_charVecErr_bound_at_zero`), and confirm that Proposition 3.9 (`exists_charFunErr_bound`) holds for all $t \in \mathbb{N}$ since $\widetilde{\gamma}_0(\vartheta) = 0$. See [Formalization Notes](#formalization-notes).

## Module Overview

All declarations are isolated inside `namespace Papers.arxiv_2309_00142` and re-exported by `Papers/arxiv_2309_00142/`:

| Module | Paper Section | Key Declarations |
| :--- | :--- | :--- |
| `BinaryBlocks.lean` | §1.1, §2, §3.1 | `binaryDigit`, `wordOccurrences`, `blockCount01`, `blockOccurrence11`, `blockDiff`, `blockDiff_four_mul_*` |
| `LevelSetRecurrence.lean` | §2, §3.1 | `diffSet`, `evenDiffSet`, `oddDiffSet`, `combineEvenOddSet`, `IsDyadicPeriodic`, `isDyadicPeriodic_evenDiffSet_and_oddDiffSet` |
| `DensityBounds.lean` | §2, §3.1 (`\eqref{eqn_density_relation}`) | `evenDiffDensity`, `oddDiffDensity`, `diffDensity`, `diffDensity_eq`, `evenDiffDensity_four_mul_*`, `oddDiffDensity_four_mul_*`, `exists_geometric_bound_diffDensity` |
| `CharacteristicFunctions.lean` | §1.1, §3, §3.1 | `expI`, `summable_pow_mul_evenDiffDensity`, `tsum_diffDensity`, `evenCharFun`, `oddCharFun`, `charFun`, `diffDensity_eq_integral_charFun`, `charVec`, `matD0`, `matD1`, `charVec_two_mul`, `charVec_two_mul_add_one`, `charVec_zero` |
| `MomentsAndVariance.lean` | §2, §3.1, §3.2, §3.4 | `evenMean`, `oddMean`, `diffMean`, `evenVar`, `oddVar`, `diffVar`, `meanVec`, `varVec`, `recVar`, `meanVec_eq`, `varVec_two_mul`, `varVec_two_mul_add_one`, `diffMean_eq_zero`, `diffVar_eq_recVar`, `abs_evenVar_sub_oddVar_le`, `recVar_bounds` |
| `CharFunEstimates.lean` | §3.2 | `evenCharFunApprox`, `oddCharFunApprox`, `charFunApprox`, `charVecApprox`, `charVecErr`, `charFunErr`, `singleStepDefectEven`, `singleStepDefectOdd`, `exists_singleStepDefect_bound` |
| `CharFunApproximation.lean` | §3.2 | `exists_charVecErr_zero_bound`, `not_exists_charVecErr_bound_at_zero`, `exists_charVecErr_bound`, `exists_charFunErr_bound` |
| `CharFunDecay.lean` | §3.3 | `norm_charVec_le`, `norm_charFun_le` |
| `CentralLimit.lean` | §2, §3.5 | `exists_diffDensity_gaussian_approx` |

## Formalization Notes

This file documents minor statement discrepancies encountered when formalizing Bartosz Sobolewski and Lukas Spiegelhofer, *Block occurrences in the binary expansion* (`arXiv:2309.00142`, compiled source `Block_occurences.tex`).

### 1. Boundary Case $t = 0$ in Lemma 3.8

- **Source location**: `Block_occurences.tex`, Subsection 3.2, Lemma 3.8 (`\label{lem:multiple_steps}`, lines 1129–1133) and proof (line 1172).
- **Source statement**: Lemma 3.8 states that there exists an absolute constant $K$ such that for all $t \in \mathbb{N}$ (with $0 \in \mathbb{N}$ per Subsection 1.1, line 262) and $|\vartheta| \le \pi$,
  $$\|\widetilde{S}_t(\vartheta)\|_\infty \le K N |\vartheta|^3, \qquad N = |t|_{\mathtt{01}},$$
  and concludes at line 1172: *"Hence, our claim holds with $K = 4C$, since $\widetilde{S}_0$ is the zero vector."*
- **Discrepancy**: By definition (lines 664–675 and 961–984),
  $$\widetilde{S}_0(\vartheta) = S_0(\vartheta) - S_0^*(\vartheta) = \bigl(\widetilde{\alpha}_0(\vartheta), \widetilde{\beta}_0(\vartheta), \widetilde{\alpha}_1(\vartheta), \widetilde{\beta}_1(\vartheta), \widetilde{\alpha}_2(\vartheta), \widetilde{\beta}_2(\vartheta)\bigr)^T.$$
  While $\widetilde{\alpha}_0(\vartheta) = \widetilde{\beta}_0(\vartheta) = 0$, the remaining components do not vanish identically: for instance, $\alpha_1(\vartheta) = \frac{1}{2}(\mathrm{e}(\vartheta) + 1)$ whereas $\alpha_1^*(\vartheta) = \exp(\frac{1}{2}i\vartheta - \frac{1}{8}\vartheta^2)$. At $t = 0$ and $\vartheta = \pi$, we have $N = |0|_{\mathtt{01}} = 0$ so the right-hand side $K N |\vartheta|^3$ equals $0$, whereas $\alpha_1(\pi) = 0$ and $|\alpha_1^*(\pi)| = \exp(-\pi^2/8) > 0$, giving $\|\widetilde{S}_0(\pi)\|_\infty \ge \exp(-\pi^2/8) > 0$.
- **Lean formalization**:
  - `not_exists_charVecErr_bound_at_zero` (`Papers/arxiv_2309_00142/CharFunApproximation.lean`) formally disproves the unrestricted $\forall t \in \mathbb{N}$ bound by evaluating at $t = 0$ and $\vartheta = \pi$.
  - `exists_charVecErr_zero_bound` (`Papers/arxiv_2309_00142/CharFunApproximation.lean`) establishes the true boundary estimate $\|\widetilde{S}_0(\vartheta)\|_\infty \le C_0 |\vartheta|^3$ for $|\vartheta| \le \pi$.
  - `exists_charVecErr_bound` (`Papers/arxiv_2309_00142/CharFunApproximation.lean`) establishes $\|\widetilde{S}_t(\vartheta)\|_\infty \le K N |\vartheta|^3$ for all $t \ge 1$ (where $N = |t|_{\mathtt{01}} \ge 1$).
  - `exists_charFunErr_bound` (`Papers/arxiv_2309_00142/CharFunApproximation.lean`, Proposition 3.9 `\label{prop_char_fun_approx}`) holds without restriction for all $t \in \mathbb{N}$, since $\widetilde{\gamma}_0(\vartheta) = \frac{1}{2}(\widetilde{\alpha}_0(\vartheta) + \widetilde{\beta}_0(\vartheta)) = 0$ identically.
