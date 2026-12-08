# Formalization of `arXiv:2312.09652`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Reference source: `main.tex` (`arXiv:2312.09652`, 2023-12-15).

### 1. Swapped Right-Hand Sides in Proposition 3.2 (`main.tex:235-237`, Eq. (9))

- **Location**: Section 3.1, Proposition 3.2, Eq. (9) (`main.tex`, lines 235–237).
- **Compiled statement**: For an integer $m \ge 1$ and non-negative constants $C_J \ge 0$ ($J \in \Omega_m$) representing the almost-everywhere values of $f$ on $I_{m,J}$, Eq. (9) writes
  $$\sum_{J \in \Omega_{m,0}} C_J = \beta^m \frac{1 + \beta}{\sqrt{5}}, \qquad \sum_{J \in \Omega_m} C_J = \beta^m \frac{\beta}{\sqrt{5}}.$$
- **Mathematical issue**: Since $\Omega_{m,0} \subsetneq \Omega_m$ for every $m \ge 1$ and $C_J \ge 0$, we necessarily have $\sum_{J \in \Omega_{m,0}} C_J \le \sum_{J \in \Omega_m} C_J$. However, $\beta^m \frac{1 + \beta}{\sqrt{5}} > \beta^m \frac{\beta}{\sqrt{5}}$ because $\beta = \varphi > 1$. Moreover, in the proof immediately following (`main.tex:244` and `main.tex:251`), the authors evaluate
  $$\beta^{-m} \sum_{J \in \Omega_m} C_J = f_\beta(y) = \frac{1 + \beta}{\sqrt{5}} \quad (y \in [0, \beta^{-1})), \qquad \beta^{-m} \sum_{J \in \Omega_{m,0}} C_J = f_\beta(y) = \frac{\beta}{\sqrt{5}} \quad (y \in [\beta^{-1}, 1)),$$
  which requires the two right-hand sides in Eq. (9) to be exchanged.
- **Formalized counterexample & repair** ([`Papers/arxiv_2312_09652/RemainderCdf.lean`](Papers/arxiv_2312_09652/RemainderCdf.lean)):
  - `Papers.arxiv_2312_09652.errata_eq_con_unsatisfiable` proves that for every $m \ge 1$ and every $C : (\mathrm{Fin}\, m \to \mathbb{N}) \to \mathbb{R}$ with $C_J \ge 0$ on $\Omega_m$, the printed system Eq. (9) is unsatisfiable.
  - `Papers.arxiv_2312_09652.remainderPdf_eq_goldenDensity_of_piecewiseConst` and `Papers.arxiv_2312_09652.remainderPdf_ae_eq_goldenDensity_of_piecewiseConst` prove the conclusion $f_n = f_\varphi$ for all $n \ge m$ under the corrected conditions
    $$\sum_{J \in \Omega_m} C_J = \varphi^m \frac{\varphi + 1}{\sqrt{5}}, \qquad \sum_{J \in \Omega_{m,0}} C_J = \varphi^m \frac{\varphi}{\sqrt{5}}.$$

### 2. Typographical Endpoint in the Proof of Lemma 3.1 (`main.tex:215-216`)

- **Location**: Section 3, proof of Lemma 3.1 (`main.tex`, lines 215–216).
- **Compiled text**: For $x \ge \beta^{-1}$ and $J \in \Omega_{n,1}$, line 216 states:
  > "$X \in I_{n,J}$ and $T^n(X) \le x$ if and only if $L_{n,J} \le X \le L_{n,J} + x\beta^{-n-1}$."
- **Mathematical issue**: When $J \in \Omega_{n,1}$ (so $j_n = 1$), the cylinder interval is $I_{n,J} = [L_{n,J}, L_{n,J} + \beta^{-n-1})$ of length $\beta^{-n-1}$, and $T_\beta^n(X) = \beta^n(X - L_{n,J})$ maps $I_{n,J}$ onto $[0, \beta^{-1})$. Hence for every $x \in [\beta^{-1}, 1)$, the condition $T_\beta^n(X) \le x$ holds on the entire interval $I_{n,J}$, i.e., $L_{n,J} \le X < L_{n,J} + \beta^{-n-1}$ (without the factor $x$ multiplying $\beta^{-n-1}$). Eq. (7) in the statement of Lemma 3.1 (`main.tex:207`) already uses the exact endpoint $L_{n,J} + \beta^{-n-1}$.
- **Formalized repair** ([`Papers/arxiv_2312_09652/RemainderCdf.lean`](Papers/arxiv_2312_09652/RemainderCdf.lean)):
  - `Papers.arxiv_2312_09652.cdf_map_iterate_betaMap_of_inv_le` and `Papers.arxiv_2312_09652.cdf_rv_iterate_betaMap_of_inv_le` formalize Lemma 3.1 (Eq. (7)) using the exact right endpoint $L_{n,J} + \varphi^{-n-1}$.

## Source & Attribution

- **Title**: *The asymptotic distribution of the remainder in a certain base-$\beta$ expansion*
- **Author(s)**: Ira W. Herbst, Jesper Møller, Anne Marie Svane
- **Copyright**: Copyright © 2023 Ira W. Herbst, Jesper Møller, Anne Marie Svane (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09652 (`arXiv:2312.09652v1`); arXiv math.PR (2023-12-15)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete Lean 4 formalization of Ira W. Herbst, Jesper Møller, and Anne Marie Svane, *"The asymptotic distribution of the remainder in a certain base-$\beta$ expansion"* (`arXiv:2312.09652`, compiled source `main.tex`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on top of `Mathlib` and `PaperLib.Dynamics.IntervalMap.BetaTransformation`.

All definitions, intermediate lemmas, propositions, and theorems are formalized inside `namespace Papers.arxiv_2312_09652`.

## Module Map

- `Papers/arxiv_2312_09652/`: Umbrella module re-exporting all six formalization modules below.
- [`Papers/arxiv_2312_09652/Defs.lean`](Papers/arxiv_2312_09652/Defs.lean): Golden ratio $\varphi = \frac{1 + \sqrt{5}}{2}$, greedy base-$\varphi$ digit expansion, admissible block sets $\Omega_n$ (`omegaFinset`) and $\Omega_{n,j}$ (`omegaSubFinset`), left endpoints $L_{n,J}$ (`blockEndpoint`), maximal extensions $\hat{J}$ (`maxBlock`), cylinder intervals $I_{n,J}$ (`blockInterval`), Parry density $f_\varphi$ (`goldenDensity`) and invariant measure $P_\varphi$ (`goldenParryMeasure`) bridged to `Dynamics.parryDensity` and `Dynamics.parryMeasure`, remainder densities $f_n$ (`remainderPdf`), function spaces $D([0, 1])$ (`IsUnitPdf`) and $CD([0, 1])$ (`IsSmoothUnitPdf`), and total variation distance $d_{\mathrm{TV}}$ (`tvDistUnit`).
- [`Papers/arxiv_2312_09652/Partition.lean`](Papers/arxiv_2312_09652/Partition.lean): Lexicographic block ordering (`blockLexLt`), right-endpoint and successor formulas (`blockEndpoint_maxBlock_add_length`, `blockEndpoint_nextGoldenBlock`), partition of $[0, 1)$ into cylinder intervals (`blockInterval_subset_Ico`, `pairwiseDisjoint_blockInterval`, `biUnion_blockInterval_eq_Ico`, `sum_volume_real_blockInterval`), Fibonacci counts for $|\Omega_n|$ and $|\Omega_{n,0}|$ (`fib_eq_goldenRatio`, `omegaCount_eq_fib`, `omegaSubCount_zero_eq_fib`), and the affine representation of $T_\varphi^n$ on $I_{n,J}$ (`iterate_betaMap_eq_on_blockInterval`, `Ico_subset_inter_preimage_iterate_betaMap_Iic`).
- [`Papers/arxiv_2312_09652/RemainderCdf.lean`](Papers/arxiv_2312_09652/RemainderCdf.lean): Cumulative distribution function formulas for $T_\varphi^n(X)$ (`cdf_map_iterate_betaMap_of_lt_inv`, `cdf_map_iterate_betaMap_of_inv_le`, `cdf_rv_iterate_betaMap_of_lt_inv`, `cdf_rv_iterate_betaMap_of_inv_le`, Lemma 3.1), density formula $f_n$ (`remainderPdf_succ_eq_one`, `map_iterate_betaMap_pdfMeasure`), and invariance of $f_\varphi$ on cylinder-piecewise-constant densities (`remainderPdf_eq_goldenDensity_of_piecewiseConst`, `remainderPdf_ae_eq_goldenDensity_of_piecewiseConst`, Proposition 3.2, together with `errata_eq_con_unsatisfiable`).
- [`Papers/arxiv_2312_09652/Contraction.lean`](Papers/arxiv_2312_09652/Contraction.lean): Scheffé's total variation identity $d_{\mathrm{TV}}(P_f, P_g) = \frac{1}{2}\|f - g\|_1$ (`tvDistUnit_pdfMeasure_eq_half_l1NormUnit`) and $L^1$ non-expansiveness $\|f_n - g_n\|_1 \le \|f - g\|_1$ (`l1NormUnit_remainderPdf_sub_le`).
- [`Papers/arxiv_2312_09652/BlockRefinement.lean`](Papers/arxiv_2312_09652/BlockRefinement.lean): Block concatenation and cylinder extension counts (`card_omegaExt_of_last_zero`, `card_omegaExt_of_last_one`, `card_omegaExtZero_of_last_zero`, `card_omegaExtZero_of_last_one_eq_one`, `card_omegaExtZero_of_last_one_ge_two`) yielding the pointwise remainder-density error bounds on $[0, \varphi^{-1})$, $[\varphi^{-1}, 1)$, and $[0, 1)$ (`remainderPdf_sub_goldenDensity_le_of_lt_inv`, `remainderPdf_sub_goldenDensity_le_of_inv_le`, `remainderPdf_sub_goldenDensity_le`).
- [`Papers/arxiv_2312_09652/Asymptotics.lean`](Papers/arxiv_2312_09652/Asymptotics.lean): Theorem 3.3 (`l1NormUnit_remainderPdf_sub_goldenDensity_le`, `tvDistUnit_remainderPdf_le_of_isSmoothUnitPdf`, `tendsto_l1NormUnit_remainderPdf_goldenDensity`, `tendsto_tvDistUnit_remainderPdf_goldenParryMeasure`) and $L^1$ density of $CD([0, 1])$ in $D([0, 1])$ (`exists_isSmoothUnitPdf_l1NormUnit_sub_lt`).
