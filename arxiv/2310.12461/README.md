# Balanced Group Convolution: An Improved Group Convolution Based on Approximability Estimates

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Balanced Group Convolution: An Improved Group Convolution Based on Approximability Estimates*
- **Author(s)**: Youngkyu Lee, Jongho Park, Chang-Ock Lee
- **Copyright**: Copyright © 2023 Youngkyu Lee, Jongho Park, Chang-Ock Lee (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.12461 (`arXiv:2310.12461v1`); DOI: https://doi.org/10.1007/s10044-025-01542-6; Pattern Anal Applic 28, 161 (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This directory contains a complete Lean 4 formalization of the mathematical theory in `arXiv:2310.12461v1` (`elsarticle-template-harv.tex`), verified entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

The formalization covers:
1. **Convolutional layer operators** (Section 2 & Section 3.1): single-channel linear convolution stencils on $\mathbb{R}^D$, multi-channel standard convolution $\mathbf{W}\mathbf{x}$, block-diagonal group convolution $\mathbf{W}_{\mathrm{gp}}\mathbf{x}$ across $N$ channel groups, the intergroup mean $\bar{\mathbf{x}} = \frac{1}{N}\sum_{k=1}^N \mathbf{x}^k$, and balanced group convolution (BGC) $\mathbf{W}_{\mathrm{bal}}\mathbf{x}$.
2. **Distributional assumptions & Young-type inequalities** (Section 3.2): Assumptions 3.1 (`ass:data`) and 3.2 (`ass:input`), the deterministic and expectation Young-type inequalities for convolutions (Lemma 3.3, `lem:Young`), and the improved $1/n$-scaled expectation Young bound under zero-mean i.i.d. filters (Lemma 3.4, `lem:Young_improved`).
3. **Approximability estimates & bound comparisons** (Section 3.2): the expected squared $\ell^2$ approximability measure $\mathbb{E}_{\mathbf{W}}[\inf_{\mathbf{W}_{\mathrm{m}}} \mathbb{E}_{\mathbf{x}}[\|\mathbf{W}\mathbf{x} - \mathbf{W}_{\mathrm{m}}\mathbf{x}\|^2]]$, the group convolution upper bounds $K(1 - 1/N)^2 \mathbb{E}[\|\mathbf{W}\|_{\mathrm{par}}^2]\mathbb{E}[\|\mathbf{x}\|^2]$ and $\frac{K}{n}(1 - 1/N)\mathbb{E}[\|\mathbf{W}\|_{\mathrm{par}}^2]\mathbb{E}[\|\mathbf{x}\|^2]$ (Theorem 3.5, `thm:1`), the intergroup-mean variance identity, the improved balanced group convolution bounds $K(1 - 1/N)^3 \mathbb{E}[\|\mathbf{W}\|_{\mathrm{par}}^2]\mathbb{E}[\|\mathbf{x}\|^2]$ and $\frac{K}{n}(1 - 1/N)^2 \mathbb{E}[\|\mathbf{W}\|_{\mathrm{par}}^2]\mathbb{E}[\|\mathbf{x}\|^2]$ (Theorem 3.6, `thm:2`), and the bound comparison inequalities (Remark 3.7).
4. **Computational cost & parameter counts** (Section 3.3 & Section 4): exact parameter counts and scalar arithmetic operation counts for standard, group, and balanced group convolutions.
5. **Intended-domain joint non-vacuity**: an explicit finite Rademacher product probability space and 1D circular convolution instance satisfying all assumptions and non-degeneracy conditions simultaneously.

*(Note on scope: Section 5 of the preprint presents empirical numerical experiments and CNN training benchmarks on CIFAR-10 and ImageNet rather than mathematical theorems and is outside the scope of this formalization.)*

## Module Map

- `Papers/arxiv_2310_12461/`: root export importing all submodules below.
- `Papers/arxiv_2310_12461/Defs.lean`: Euclidean channel spaces (`ChannelVec`, `MultiChannelVec`), single-channel convolution specifications (`ConvKernelSpec`, `ConvKernelSpec.ofTap`, `ConvKernelSpec.circulant1D`), `stdConvApply`, `groupSlice`, `groupMerge`, `groupBlock`, `intergroupMean`, `groupConvApply`, and `balancedGroupConvApply`.
- `Papers/arxiv_2310_12461/YoungInequality.lean`: `DataAssumptions`, `InputAssumptions`, `single_channel_conv_norm_le`, `young_conv_norm_sq_le`, `young_conv_norm_le`, `young_conv_expectation_le`, and `young_conv_improved_expectation_le`.
- `Papers/arxiv_2310_12461/Approximability.lean`: `groupConvApproximability`, `balancedGroupConvApproximability`, `groupConvApproximability_le_of_data`, `groupConvApproximability_le_of_input`, `expectation_intergroupMean_norm_sq`, `expectation_sub_intergroupMean_norm_sq_le`, `balancedGroupConvApproximability_le_of_data`, `balancedGroupConvApproximability_le_of_input`, and the Remark 3.7 comparison inequalities.
- `Papers/arxiv_2310_12461/ComputationalCost.lean`: `stdConvParams`, `groupConvParams`, `balancedGroupConvParams`, `stdConvOps`, `groupConvOps`, `balancedGroupConvOps`, and their exact algebraic identities.
- `Papers/arxiv_2310_12461/NonVacuity.lean`: concrete Rademacher probability model (`rademacherMeasure`, `rademacherWeights`, `rademacherInput`) and `circulant1D_joint_nonvacuous`.

## Correspondence with `arXiv:2310.12461v1`

| Preprint Item | Label | Lean Declaration(s) (`Papers.arxiv_2310_12461`) |
|:--- |:--- |:--- |
| Standard convolution (Eq. 2.1–2.2) | `\eqref{eqn:full}`, `\eqref{eqn:full_group}` | `ConvKernelSpec`, `stdConvApply`, `stdConvApply_groupSlice` |
| Group convolution (Eq. 2.3) | `\eqref{eqn:group}` | `GroupConvWeights`, `groupConvApply`, `groupConvApply_groupSlice` |
| Intergroup mean & BGC (Eq. 3.1) | `\eqref{eqn:balanced}` | `intergroupMean`, `BalancedGroupConvWeights`, `balancedGroupConvApply` |
| Approximability measure (Eq. 3.2) | `\eqref{eqn:app_err}` | `groupConvApproximability`, `balancedGroupConvApproximability` |
| Assumption 3.1 | `\label{ass:data}` | `DataAssumptions` |
| Assumption 3.2 | `\label{ass:input}` | `InputAssumptions` |
| Lemma 3.3 (Young-type inequality) | `\label{lem:Young}`, `\eqref{eqn:Young}` | `single_channel_conv_norm_le`, `young_conv_norm_le`, `young_conv_norm_sq_le`, `young_conv_expectation_le` |
| Lemma 3.4 (Improved Young inequality) | `\label{lem:Young_improved}` | `young_conv_improved_expectation_le` |
| Theorem 3.5 (GC approximability) | `\label{thm:1}` | `groupConvApproximability_le_of_data`, `groupConvApproximability_le_of_input` |
| Theorem 3.6 (BGC approximability) | `\label{thm:2}` | `expectation_intergroupMean_norm_sq`, `balancedGroupConvApproximability_le_of_data`, `balancedGroupConvApproximability_le_of_input` |
| Remark 3.7 (Bound comparisons) | Remark 3.7 | `input_bound_le_data_bound_gc`, `input_bound_le_data_bound_bgc`, `bgc_bound_le_gc_bound_data`, `bgc_bound_le_gc_bound_input` |
| Computational cost (Eq. 3.11) | `\eqref{cost}` | `stdConvOps`, `groupConvOps`, `balancedGroupConvOps`, `balancedGroupConvOps_eq` |
