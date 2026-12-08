# Continuous Ergodic Capacities (`arXiv:2303.02541`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yihao Sheng and Yongsheng Song, *Continuous Ergodic Capacities* (`arXiv:2303.02541`, 2023-03-04), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The following statement discrepancies were identified in `main.tex` (`arXiv:2303.02541`, 2023-03-04) under the paper's own standing assumptions.

### 1. Strict Inequality Between $\mathbb{E}^0[\xi]$ and $C_{\mathbb{V}}[\xi^*]$ (Abstract, line 62; Remark 3.5, lines 204–206)

- **Source text**:
  - Abstract (`main.tex`, line 62): *"As an application of the characterization, we prove an ergodicity result (Theorem 3.4), which improves the result in [1] in the sense that the limit of the time mean of $\xi$ is bounded by the upper expectation $\sup_{P\in\Theta}E_P[\xi]$, instead of the Choquet integral. Generally, the former is strictly smaller."*
  - Remark 3.5 (`main.tex`, lines 204–206): *"The above theorem improves the ergodic theorem in [1] in two aspects. Firstly, the upper expectation $\mathbb{E}^0[\xi]$ is strictly smaller than the Choquet integral $C_{\mathbb{V}}[\xi^{*}]$ generally."*
- **Note**:
  1. Under the exact hypotheses of Theorem 3.4 (`IsContinuousCapacity`, `IsTInvariantCapacity`, and `IsTErgodicCapacity`), Theorem 3.3 implies that $\Theta_* = \{P_1, \dots, P_m\}$ is finite and nonempty, $\Theta_0 = \mathrm{co}(\Theta_*)$, and $\xi^*(\omega) = E_{P_i}[\xi]$ holds $P_i$-a.s. for each $i$ while $\xi^*$ is $T$-invariant. Consequently, for every $t < \mathbb{E}^0[\xi] = \max_i E_{P_i}[\xi]$ one has $\mathbb{V}(\{\xi^* \ge t\}) = 1$, and for every $t > \mathbb{E}^0[\xi]$ every $P \in \Theta_0$ gives $P(\{\xi^* \ge t\}) = 0$ (hence $\mathbb{V}(\{\xi^* \ge t\}) = 0$ by Lemma 2.4). Integrating the level sets therefore yields the **exact equality**
     $$C_{\mathbb{V}}[\xi^*] = \mathbb{E}^0[\xi]$$
     identically (and symmetrically $C_{\mathbb{V}}[-\xi^*] = \mathbb{E}^0[-\xi]$), so $\mathbb{E}^0[\xi]$ is **never** strictly smaller than $C_{\mathbb{V}}[\xi^*]$ for a continuous $T$-invariant $T$-ergodic capacity. (What can be strictly smaller than $\mathbb{E}[\xi] = \sup_{P\in\Theta} E_P[\xi]$ and $C_{\mathbb{V}}[\xi]$ is $\mathbb{E}^0[\xi]$, since $\xi^*$ replaces $\xi$ by its asymptotic average.)
  2. In the Abstract (`main.tex`, line 62), the upper expectation bound of Theorem 3.4 is written as $\sup_{P\in\Theta} E_P[\xi]$ ($\mathbb{E}[\xi]$ over the full credal core $\Theta$), whereas Theorem 3.4 (`main.tex`, line 192) and Section 1 (`main.tex`, line 99) state the sharper bound $\mathbb{E}^0[\xi] = \sup_{P\in\Theta_0} E_P[\xi]$ over invariant probabilities $\Theta_0$. In general $\mathbb{E}^0[\xi] < \mathbb{E}[\xi]$.
- **Lean counterexample (`Witnesses.lean`)**:
  `Papers.arxiv_2303_02541.errata_abstract_and_remark35_counterexample` constructs the two-point involution $T = \mathrm{swap}(0,1)$ on `Fin 2` with credal set $\mathcal{P} = \{\delta_0, \delta_1\}$ (so $\mathbb{V}(A) = 1$ for every nonempty $A$ and $\Theta$ consists of all probability measures on `Fin 2`). This capacity satisfies `IsContinuousCapacity`, `IsTInvariantCapacity`, and `IsTErgodicCapacity`, with $\Theta_0 = \{\frac{1}{2}\delta_0 + \frac{1}{2}\delta_1\}$. For the bounded measurable indicator $\xi = 1_{\{0\}}$, Lean proves:
  - $\mathbb{E}^0[\xi] = 1/2 = C_{\mathbb{V}}[\xi^*]$, giving a counterexample to $\mathbb{E}^0[\xi] < C_{\mathbb{V}}[\xi^*]$;
  - $\mathbb{E}[\xi] = \sup_{P \in \Theta} E_P[\xi] = 1 > 1/2 = \mathbb{E}^0[\xi]$, showing $\sup_{P \in \Theta} E_P[\xi]$ in the Abstract is strictly larger than $\mathbb{E}^0[\xi] = C_{\mathbb{V}}[\xi^*]$ (and coincides here with $C_{\mathbb{V}}[\xi] = 1$).
- **Amended general statement (`ErgodicTheorem.lean`)**:
  - `Papers.arxiv_2303_02541.choquetIntegral_limsupBirkhoffAvg_eq_upperExpectation`: $C_{\mathbb{V}}[\xi^*] = \mathbb{E}^0[\xi]$ under continuity, $T$-invariance, and $T$-ergodicity of $\mathbb{V}$.
  - `Papers.arxiv_2303_02541.choquetIntegral_neg_limsupBirkhoffAvg_eq_upperExpectation_neg`: $C_{\mathbb{V}}[-\xi^*] = \mathbb{E}^0[-\xi]$ under the same hypotheses, so the upper-expectation bounds $[-\mathbb{E}^0[-\xi], \mathbb{E}^0[\xi]]$ in Theorem 3.4 coincide with the Choquet-integral bounds $[-C_{\mathbb{V}}[-\xi^*], C_{\mathbb{V}}[\xi^*]]$ in `(1.1)`, while improving upon $\mathbb{E}[\xi]$ and $C_{\mathbb{V}}[\xi]$.

## Source & Attribution

- **Title**: *Continuous Ergodic Capacities*
- **Author(s)**: Yihao Sheng, Yongsheng Song
- **Copyright**: Copyright © 2023 Yihao Sheng, Yongsheng Song (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.02541v1 (`arXiv:2303.02541v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every formalizable theorem, proposition, lemma, and remark from `main.tex` (Sections 1–4) is proved unconditionally under standard Lean axioms, using countably additive probability measures (`Measure Ω`), invariant sub-$\sigma$-algebras (`MeasurableSpace.invariants T`), ergodic theory (`Ergodic T P`), credal upper probabilities and expectations (`upperProb`, `upperExpectation`), and Banach–Mazur limits on $\ell^\infty$ (`SequenceSpace.IsBanachLimit`).

All paper-specific declarations are isolated under `namespace Papers.arxiv_2303_02541`. Under the full hypotheses of Theorem 3.4 (`IsContinuousCapacity`, `IsTInvariantCapacity`, `IsTErgodicCapacity`), we also formalize the exact comparison identities $C_{\mathbb{V}}[\xi^*] = \mathbb{E}^0[\xi]$ and $C_{\mathbb{V}}[-\xi^*] = \mathbb{E}^0[-\xi]$, together with explicit finite counterexamples in `Witnesses.lean` and `## Formalization Notes` for the comparison remarks in the Abstract and Remark 3.5.

## Section-to-Module Map

| Source section / item | Lean module | Key declarations |
|:--- |:--- |:--- |
| Section 4 (Definition 4.1, Lemma 4.2, Remark 4.3, Theorem 4.4) | [BanachLimit.lean](Papers/arxiv_2303_02541/BanachLimit.lean) | `BanachLimit`, `liminf_le_banachLimit`, `le_banachLimit_limsup`, `abs_banachLimit_sub_le_limsup_abs_sub`, `exists_banachLimit` |
| Section 2 ($\Theta, \Theta_0, \Theta_*$, Definition 2.1, Remark 2.2, Definition 2.3, Lemma 2.4, Definition 2.5) | [Capacity.lean](Papers/arxiv_2303_02541/Capacity.lean) | `credalCore`, `invariantSubset`, `ergodicSubset`, `IsContinuousCapacity`, `IsTInvariantCapacity`, `IsTErgodicCapacity`, `measureOfBanachLimit`, `exists_invariant_eq_on_invariants` |
| Section 3 (Uniqueness on $\mathcal{I}$, Lemma 3.1, Lemma 3.2, Theorem 3.3) | [Structure.lean](Papers/arxiv_2303_02541/Structure.lean) | `invariant_prob_eq_iff_trim_eq`, `exists_invariant_eq_one_of_upperProb_pos`, `ergodic_absCont_mem_invariantSubset`, `finite_ergodicSubset`, `invariantSubset_eq_convexHull_ergodicSubset`, `exists_invariant_partition_of_ergodicSubset` |
| Section 1 & Section 3 (Eq. (1.1), Theorem 3.4, Remark 3.5) | [ErgodicTheorem.lean](Papers/arxiv_2303_02541/ErgodicTheorem.lean) | `limsupBirkhoffAvg`, `choquetIntegral`, `ae_tendsto_birkhoffAverage_of_invariant`, `condExp_invariants_ae_eq_ergodicPartition`, `ae_tendsto_birkhoffAverage_bounds`, `choquetIntegral_limsupBirkhoffAvg_eq_upperExpectation`, `choquetIntegral_neg_limsupBirkhoffAvg_eq_upperExpectation_neg`, `ae_tendsto_birkhoffAverage_choquetBounds` |
| Non-vacuity, sharpness, and formalization notes counterexamples | [Witnesses.lean](Papers/arxiv_2303_02541/Witnesses.lean) | `fourPoint_witness_nonvacuous`, `fourPoint_ergodic_witness`, `not_isContinuousCapacity_natDiracCredal`, `not_isTInvariantCapacity_asymmetric`, `not_isTErgodicCapacity_twoPoint`, `errata_abstract_and_remark35_counterexample` |
| Top-level umbrella | [Papers/arxiv_2303_02541/](Papers/arxiv_2303_02541/) | Re-exports all five paper modules |
