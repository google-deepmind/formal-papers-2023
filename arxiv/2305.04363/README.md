# Sampling and Certifying Symmetric Functions (`arXiv:2305.04363`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of *Sampling and Certifying Symmetric Functions* by Yuval Filmus, Itai Leigh, Artur Riazanov, and Dmitry Sokolov (`arXiv:2305.04363`), built on `Mathlib`, `Cslib`, and `CslibFrontier` under `namespace Papers.arxiv_2305_04363`.

## Source & Attribution

- **Title**: *Sampling and Certifying Symmetric Functions*
- **Author(s)**: Yuval Filmus, Itai Leigh, Artur Riazanov, Dmitry Sokolov
- **Copyright**: Copyright © 2023 Yuval Filmus, Itai Leigh, Artur Riazanov, Dmitry Sokolov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.04363 (`arXiv:2305.04363v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

The paper studies the complexity of locally sampling uniform distributions over Hamming-weight slices $U_k^n$ (and unions of slices) using low decision-depth samplers and small-depth DNF representations, together with local certificates (ranges of local functions) for error-correcting codes and Majority, and depth lower bounds for switching networks sampling linear-weight slices.

Every compiled definition, conjecture statement, lemma, proposition, theorem, and corollary in `random.tex`—including the full self-contained proofs of the Harris–FKG inequality, the multi-round Bernoulli peeling Spread Lemma, the Improved Robust Sunflower Lemma, Sub-DNF Sparsification, the sampling lower bounds for $U_1^n$, subpolynomial and sublinear slices, unions of slices, local-certificate bounds for good codes and Majority, the $\Omega(\log\log n)$ switching-network depth lower bound, and the Appendix A $\Omega(\log^* n)$ Majority locality bound—is formalized under `namespace Papers.arxiv_2305_04363`.

## Module Structure

| Module | Contents |
|---|---|
| `Papers/arxiv_2305_04363/` | Public umbrella re-exporting all submodules |
| `Papers/arxiv_2305_04363/Defs.lean` | Uniform slices, weight unions, locality, decision depth, DNF representations, product/Bernoulli distributions, robust sunflowers, matchings, switching networks, and Conjecture 1.1 (`MainConjecture`) |
| `Papers/arxiv_2305_04363/SpreadLemma.lean` | Harris–FKG inequality (Theorem 2.1), monotonicity of Bernoulli subset probabilities, spread distributions, and the multi-round peeling Spread Lemma |
| `Papers/arxiv_2305_04363/RobustSunflower.lean` | Improved Robust Sunflower Lemma (Theorem 2.3 & Corollary 2.4), petal-removal and $k$-petal lemmas (Lemmas 2.5–2.6), and Sub-DNF Sparsification |
| `Papers/arxiv_2305_04363/SamplingU1.lean` | Sampling $U_1^n$ by DNF representations and decision-depth samplers (Theorems 3.1 and 1.3) |
| `Papers/arxiv_2305_04363/SamplingGeneral.lean` | General DNF-size lower bound for sampling $U_1^n$ (Theorem 3.2) |
| `Papers/arxiv_2305_04363/SamplingReduction.lean` | Reduction from arbitrary sets $S$ and slices $U_k^n$ to $U_1^n$, and subpolynomial-weight lower bounds (Lemma 3.3 and Corollary 3.4) |
| `Papers/arxiv_2305_04363/SamplingSlices.lean` | Sublinear-weight slice lower bound (Lemma 3.5), slice-to-union distance bound (Proposition 3.6), and main slice sampling results (Theorem 1.2) |
| `Papers/arxiv_2305_04363/LocalCertificates.lean` | Local certificates for good codes (Proposition 4.1) and Majority (Propositions 4.2–4.3, Theorem 4.4, Lemmas 4.5–4.6) |
| `Papers/arxiv_2305_04363/MajorityLogStar.lean` | Appendix A tower-type $\Omega(\log^* n)$ locality lower bound for certifying Majority |
| `Papers/arxiv_2305_04363/SwitchingNetworks.lean` | Switching-network reduction to local bounded-influence samplers, linear-slice lower bounds (Lemmas 5.2–5.3, Corollary 5.4), and non-degenerate joint-hypothesis witnesses |

## Paper-to-Lean Correspondence

| Paper Item (`random.tex`) | Lean Declaration (`Papers.arxiv_2305_04363.*`) |
|---|---|
| Conjecture 1.1 (`cnj:main`, L196) | `MainConjecture`, `CanonicalSymmetricSupport` |
| Theorem 1.2 (`thm:main`, L250) | `sampling_slices_main_sublinear`, `sampling_slices_main_subpoly`, `sampling_slices_main_union_max`, `sampling_slices_main_union_min` |
| Theorem 1.3 (`thm:U1-main`, L266) | `decisionDepth_sampling_U1_lower_bound` |
| Theorem 2.1 (`thm:FKG`, L472) | `harris_fkg_productBoolPMF`, `harris_fkg_bernoulliSubsetPMF` |
| Definition 2.2 (L493) | `setFamilyKernel`, `IsRobustSunflower`, `IsSatisfying` |
| Theorem 2.3 (`thm:improved-sunflower`, L513) | `exists_robustSunflower_uniform` |
| Corollary 2.4 (`cor:improved-sunflower-cor`, L520) | `exists_robustSunflower_nonempty` |
| Lemma 2.5 (`lem:robust-sunflower-petal-removing`, L539) | `robustSunflower_erase_prob`, `robustSunflower_erase`, `not_robustSunflower_erase_unconditional` |
| Lemma 2.6 (`lem:k-petals-in-robust-sunflower`, L582) | `robustSunflower_k_petals_prob` |
| Theorem 3.1 (`thm:tildelog-U1-general`, L656) | `dnf_sampling_U1_nonasymp`, `dnf_sampling_U1_lower_bound` |
| Theorem 3.2 (`thm:general-sunflowers`, L739) | `dnf_sampling_general_lower_bound`, `dnf_sparsification` |
| Lemma 3.3 (`lem:reduction-general`, L822) | `reduction_to_U1_le`, `reduction_to_U1_eq`, `not_reduction_to_U1_eq_unconditional` |
| Corollary 3.4 (`cor:Uk-main`, L843) | `sampling_Uk_via_U1_reduction`, `subpoly_sampling_Uk_lower_bound`, `small_weight_sampling_Uk_lower_bound` |
| Lemma 3.5 (L863) | `sublinear_sampling_Uk_lower_bound` |
| Proposition 3.6 (L903) | `dist_uniformSlice_weightUnion_le` |
| Proposition 4.1 (L972) | `good_code_locality_lower_bound` |
| Proposition 4.2 (L987) | `majority_locality_upper_bound` |
| Proposition 4.3 (`prop:input-output-locality`, L1002) | `majority_input_output_locality_impossible` |
| Theorem 4.4 (L1014) | `majority_locality_sqrt_log_lower_bound` |
| Lemma 4.5 (`lem:S-is-small`, L1025) | `exists_influential_assignment_fixing`, `influentialInputs`, `FixedToOne` |
| Lemma 4.6 (`lem:S-construction`, L1065) | `exists_hitting_output_set` |
| Definition 5.1 (L1104) | `Matching`, `SwitchingNetwork`, `SwitchingNetwork.IsPerfect`, `SwitchingNetwork.eval`, `SwitchingNetwork.dist` |
| Lemma 5.2 (`lem:switching-network-to-generator`, L1113) | `switchingNetwork_to_decisionDepth_sampler` |
| Lemma 5.3 (`lem:switching-network-lb`, L1121) | `local_bounded_influence_linear_slice_lb` |
| Corollary 5.4 (`cor:switching-network-lb`, L1148) | `switchingNetwork_linear_slice_depth_lb` |
| Appendix A (`sec:majority-log-star`, L1175) | `logStarTower`, `majority_locality_tower_bound` |
| Joint-hypothesis witnesses | `witness_switchingNetwork_perfect`, `witness_robustSunflower_nonempty_kernel`, `witness_parity_local_sampler` |

## Formalization Notes

During formalization of `arXiv:2305.04363`, two intermediate lemmas were found to require mild side conditions that hold in all of their downstream applications in the paper; in both cases we prove an explicit counterexample to the literal unconstrained statement together with the sharp repaired statement and all downstream results.

1. **Lemma 2.5 (`lem:robust-sunflower-petal-removing`, `random.tex:539`, `arXiv:2305.04363`)**: The literal statement asserts that removing a petal $N_k$ from a $(p, \varepsilon)$-robust sunflower $\mathcal{F} = \{N_1, \dots, N_k\}$ with kernel $K$ leaves a $(2p, 2\varepsilon)$-robust sunflower with the *same* kernel $K$ (provided $2p < 1$ and $2\varepsilon < 1$). While the covering probability bound $\Pr_{W \sim \mathcal{U}(X, 2p)}[\exists i < k,\, N_i \subseteq W \cup K] \ge 1 - 2\varepsilon$ holds unconditionally for all $p, \varepsilon$ with $2p \le 1$ (proved as `Papers.arxiv_2305_04363.robustSunflower_erase_prob`), the kernel of $\mathcal{F} \setminus \{N_k\}$ can strictly enlarge beyond $K$ when $p + \varepsilon \ge 1/2$: for example, on `Fin 6` with $p = \varepsilon = 2/5$ and $\mathcal{F} = \{\{0\}, \{1, 2\}, \{1, 3\}, \{1, 4\}, \{1, 5\}\}$, erasing $\{0\}$ enlarges the kernel from $\emptyset$ to $\{1\}$, as proved in `Papers.arxiv_2305_04363.not_robustSunflower_erase_unconditional`. Under the sharp condition $p + \varepsilon < 1/2$, no element outside $K$ can belong to every remaining petal (otherwise the probability of missing it would exceed $1 - p > p + \varepsilon$ if not covered by the erased petal, contradicting the $(p, \varepsilon)$-robust sunflower property), so the kernel is preserved and $\mathcal{F} \setminus \{N_k\}$ is indeed a $(2p, 2\varepsilon)$-robust sunflower with kernel $K$ (`Papers.arxiv_2305_04363.robustSunflower_erase`). Every downstream use of Lemma 2.5 satisfies $p + \varepsilon < 1/2$.

2. **Lemma 3.3 (`lem:reduction-general`, `random.tex:822`, `arXiv:2305.04363`)**: The proof constructs an $|S|$-bit sampler $X$ from a sampler $Y$ for the uniform distribution on $S \subseteq \{0, 1\}^n$ by setting $X_s = T_s(Y)$ where $T_s$ is a depth-$k$ decision tree distinguishing $s$ from every other $s' \in S$, and writes $\Delta(X, U_1^{|S|}) = \Delta(Y, \bm{S})$. When $Y$ can output strings $y \notin S$, it is possible for $y \notin S$ to satisfy $T_s(y) = 1$ for a unique $s \in S$, so that $X(y) = e_s$ lands in the support of $U_1^{|S|}$ and strictly reduces the statistical distance: for $n = 2$, $S = \{00, 11\}$, and a sampler supported on $\{01, 10\}$ with distinguishing trees reading bit $0$, we obtain $\Delta(X, U_1^2) = 0 < 1 = \Delta(Y, \bm{S})$, proved as `Papers.arxiv_2305_04363.not_reduction_to_U1_eq_unconditional`. Notice that the direction needed for all lower bounds is the inequality $\Delta(X, U_1^{|S|}) \le \Delta(Y, \bm{S})$, which holds unconditionally without any extra assumption (`Papers.arxiv_2305_04363.reduction_to_U1_le`). Under the exact off-$S$ condition that no $y \notin S$ accepted by $Y$ triggers a unique $T_s$, the equality $\Delta(X, U_1^{|S|}) = \Delta(Y, \bm{S})$ holds (`Papers.arxiv_2305_04363.reduction_to_U1_eq`). All downstream applications (`sampling_Uk_via_U1_reduction` and Corollary 3.4) use only the unconditional inequality `reduction_to_U1_le`.
