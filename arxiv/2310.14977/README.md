# Probabilistic Counting in Generalized Turnstile Models (`arXiv:2310.14977`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Dingyu Wang, *Probabilistic Counting in Generalized Turnstile Models* (`arXiv:2310.14977`). All definitions, lemmas, and theorems are formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Probabilistic Counting in Generalized Turnstile Models*
- **Author(s)**: Dingyu Wang
- **Copyright**: Copyright © 2023 Dingyu Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.14977 (`arXiv:2310.14977v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

The paper introduces the generalized $M$-turnstile streaming model for any commutative monoid $(M, +)$ and develops the $F$-PCSA distinct-count sketch over any finite field $F$. Under the paper's Poissonization and random-offsetting assumptions, the formalization constructs the infinite-table probability space explicitly via infinite product measures and Markov kernels, derives the exact state distribution, highest-position density $\nu(z, r)$, base-2 moment generating function $\phi(t, r)$, unbiasedness, exact variance, large-$m$ cumulant asymptotics, and uniform relative-error bound $(\log 2)^2 \psi_{\mathbb{V}}(|F|) < 79$. It also formalizes all Section 3 applications of $\mathbb{F}_p$-PCSA to $L_0$-estimation in the integer turnstile model, including random prime selection matching the Kane–Nelson–Woodruff space bound, average-frequency prime selection (with its $\gamma$-moment generalization), and the $O(\epsilon)$-mass discount reduction.

## Module Structure

- `Papers/arxiv_2310_14977/` — Root entry module re-exporting all submodules.
- `Papers/arxiv_2310_14977/Turnstile.lean` — Vector norms (`hammingNorm`, `l1Norm`, `linfNorm`, `modPrimeHammingNorm`), the $M$-turnstile model (`def:fturnstile`) and its $\mathbb{N}$-, $\mathbb{Z}$-, and $F$-turnstile specializations as `Cslib.Streaming.Algorithm`s, PCSA (`def:pcsa_sa`) and $F$-PCSA (`def:fpcsa_sa`) sketches with linear invariant and bit-space bound (`Cslib.Streaming.Algorithm.SpaceLE`), Lemma 1 (`lem:idem`), and the conditional cell law of `FIELDMAP`.
- `Papers/arxiv_2310_14977/Density.lean` — Limiting density `nu` (`def:nu`), telescoping shift normalization $\sum_{i \in \mathbb{Z}} \nu(i + u, r) = 1$, probability measure `nuMeasure`, base-2 MGF `phi` (`def:phi`), exact telescoping product identity $\prod_{j=1}^\infty \frac{1 + e^{-x/2^j}}{2} = \frac{1 - e^{-x}}{x}$, and Lemma 4 (`lem:sub_exponential`).
- `Papers/arxiv_2310_14977/Asymptotics.lean` — Moment bounds (`eq:moment_bound`), Lemma 5 (`lem:taylor_expansion`), asymptotic constants `psiExpectation` and `psiVariance`, Theorem 6 (`thm:psi_asym`), and the uniform bound $(\log 2)^2 \psi_{\mathbb{V}}(q) < 79$.
- `Papers/arxiv_2310_14977/StateCharacterization.lean` — Poissonized single-subsketch update algorithm and linear relation (`eq:six`), Theorem 1 (`thm:char_typcsa_state`) and the counterexample to the literal `e^{-i-\theta}` expression at `main.tex:453`, and the concrete infinite-table probability space (`hashTableMeasure`, `hashTableKernel`, `subsketchMeasure`).
- `Papers/arxiv_2310_14977/FPCSA.lean` — Highest index `highestIndex` and position `highestPosition`, Lemma 2 (`lem:density`), Lemma 3 (`lem:mgf`), Theorem 2 (`thm:fpcsa`), Chebyshev $(1 \pm \epsilon)$-estimation bound, and concrete end-to-end realization on $m \ge 3$ i.i.d. subsketches.
- `Papers/arxiv_2310_14977/L0Estimation.lean` — Exact agreement for $\|x\|_\infty < p$, Theorem 3 (`thm:random_p`), Theorem 4 (`thm:avg_p`) with its $\gamma \in (0, 1)$ generalization, and the Section 3.3 $O(\epsilon)$-mass discount theorem (`thm_mass_discount`).

## Main Results

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2310_14977.*`) |
| :--- | :--- |
| Definitions: incremental, turnstile, $M$-turnstile (`def:fturnstile`, L123–163) | `turnstileAlgorithm`, `incrementalAlgorithm`, `intTurnstileAlgorithm`, `fieldTurnstileAlgorithm` |
| Definition: PCSA (`def:pcsa_sa`, L259–265) | `pcsaAlgorithm`, `pcsaAlgorithm_state_apply` |
| Lemma 1 (`lem:idem`, L305–327) | `uniformFieldMeasure`, `lem_idem_mul`, `lem_idem_sum` |
| Definition: $F$-PCSA (`def:fpcsa_sa`, L330–342) | `fpcsaAlgorithm`, `fpcsaAlgorithm_state_eq_sum`, `fpcsaAlgorithm_spaceLE`, `fpcsa_cell_law` |
| Theorem 1 (`thm:char_typcsa_state`, L449–490) | `thm_char_typcsa_state`, `thm_char_typcsa_state_literal_exp_false` |
| Definition: highest index / position (L495–504) | `highestIndex`, `highestPosition` |
| Definition `def:nu` (L505–510) | `nu`, `nuTail`, `nuMeasure`, `isProbabilityMeasure_nuMeasure` |
| Lemma 2 (`lem:density`, L511–539) | `lem_density`, `lem_density_concrete` |
| Definition `def:phi` (L541–546) | `phi`, `integrable_rpow_mul_nu`, `phi_pos` |
| Lemma 3 (`lem:mgf`, L548–564) | `lem_mgf` |
| Theorem 2 (`thm:fpcsa`, L567–615) | `fpcsaEstimator`, `thm_fpcsa`, `fpcsa_chebyshev_bound`, `fpcsa_concrete_realization` |
| Theorem 3 (`thm:random_p`, L621–637) | `smallestPrimes`, `thm_random_p`, `thm_random_p_of_finset` |
| §3.2.1 Small maximum frequency (L645–646) | `modPrimeHammingNorm_eq_hammingNorm_of_linfNorm_lt` |
| Theorem 4 (`thm:avg_p`, L651–677) & Remark (L681–684) | `thm_avg_p`, `thm_avg_p_pow` |
| §3.3 Theorem: $O(\epsilon)$-Mass Discount (L687–709) | `massDiscount`, `massDiscount_event_subset`, `thm_mass_discount` |
| Lemma 4 (`lem:sub_exponential`, L723–749) | `tprod_half_one_add_exp_div_two_pow`, `lem_sub_exponential` |
| Lemma 5 (`lem:taylor_expansion`, L751–796) | `moment_bound_of_nuMeasure`, `lem_taylor_expansion` |
| Theorem 6 (`thm:psi_asym`, L798–837) | `psiExpectation`, `psiVariance`, `thm_psi_asym`, `log_two_sq_mul_psiVariance_lt` |

## Formalization Notes

- **Base-2 rate in Theorem 1 (`thm:char_typcsa_state`, `main.tex:453`, `arXiv:2310.14977`)**: The displayed formula in the statement of Theorem 1 writes $(1 - e^{-\|x\|_0 m^{-1} e^{-i-\theta}})(1 - |F|^{-1})$, whereas the Poissonized construction (`main.tex:425`), the conclusion of Theorem 1's proof (`main.tex:487`), and all downstream results (`lem:density` at `main.tex:520`) use the base-2 rate $2^{-i-\theta}$. Accordingly, `Papers.arxiv_2310_14977.thm_char_typcsa_state` proves the intended formula $(1 - e^{-\|x\|_0 m^{-1} 2^{-i-\theta}})(1 - |F|^{-1})$, and `Papers.arxiv_2310_14977.thm_char_typcsa_state_literal_exp_false` proves a concrete counterexample on the Poissonized probability space (`hashTableMeasure (Fin 1) (ZMod 2) 1 0`, $x = (1)$, $m = 1$, $\theta = 0$, $i = 1$) showing that the literal $e^{-i-\theta}$ expression differs from $\mathbb{P}(S_1 \ne 0)$.
