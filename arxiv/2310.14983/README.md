# Causal clustering: design of cluster experiments under network interference (`arXiv:2310.14983v4`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

> **A later version exists.** arXiv lists v5 (10 December 2026), a substantial revision that changes several
> assumptions and statements. This package formalizes v4 (10 June 2026) and makes no claim about v5. See
> [note 1](#1-version).

Formalization of Davide Viviano, Lihua Lei, Guido Imbens, Brian Karrer, Okke Schrijvers and Liang Shi,
*Causal clustering: design of cluster experiments under network interference* (`arXiv:2310.14983v4`), in Lean 4 (`v4.37.0`). Every declaration builds with `0` `sorry` under the
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Causal clustering: design of cluster experiments under network interference*
- **Author(s)**: Davide Viviano, Lihua Lei, Guido Imbens, Brian Karrer, Okke Schrijvers, Liang Shi
- **Copyright**: Dedicated to the public domain by the author(s) under CC0 1.0.
- **Source**: https://arxiv.org/abs/2310.14983 (`arXiv:2310.14983v4`)
- **Source Paper License**: CC0 1.0 Universal (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

### Third-party Lean code (Causalean)

The modules under `Papers/arxiv_2310_14983/Causalean/` are derived from Causalean
(https://github.com/Jiyuan-Tan/CausalSmith, commit `176974158fbbdd62b709ba138d9bdcd3140acad3`),
Copyright 2026 Jiyuan Tan, licensed under the Apache License, Version 2.0. Causalean's `NOTICE`
file reads, in full:

```text
Causalean
Copyright 2026 Jiyuan Tan

This product includes software developed as part of the Causalean project
(https://github.com/Jiyuan-Tan/AutoID), a Lean 4 library laying foundations
for the formalization of causal inference, together with the CausalSmith
theorem-generation pipeline.

This software is licensed under the Apache License, Version 2.0 (see LICENSE).

Third-party dependencies retain their own licenses, including:
  - Mathlib (Apache-2.0), leanprover-community
  - CLT (RemyDegenne/CLT)

This product vendors an adapted copy of lean-rademacher (FoML) under
third_party/lean-rademacher/, used under the MIT License
(Copyright (c) 2025 AutoRes; https://github.com/auto-res/lean-rademacher,
arXiv:2503.19605). See third_party/lean-rademacher/LICENSE and UPSTREAM.md.
```

None of the code carried over here derives from Causalean's third-party dependencies. The copies were
moved into the `Papers.arxiv_2310_14983` namespace, pruned to the declarations this formalization uses, and
adapted to this repository's source policy; each file's header records this. They supply the finite-design probability layer and the interface to dependency graphs.

### Third-party Lean code (Rinott's theorem)

`Probability/Rinott.lean` is copied from PaperLib v4.36.0
(`PaperLib/Probability/SteinMethod/DependencyGraph/Rinott.lean`, commit
`73c76b4ba5589d4214cc55baeacc7d3984d29c86`, Apache-2.0), because PaperLib v4.37.0 no longer has the module.
It was ported to Lean v4.37 and moved into this package's namespace; its header records the changes. If the
module returns to PaperLib, this copy can be deleted. It contains one proof longer than 200 lines, so
`lakefile.toml` sets `weak.linter.longDeclaration = false`, as PaperLib's own `lakefile.toml` does.

## Scope Summary

The paper chooses a clustering for a cluster-randomized experiment on a network by minimizing the worst-case
mean squared error of a Horvitz–Thompson estimator of the global average treatment effect, over outcomes with
bounded range and spillovers of size at most `φ̄`. The package covers the main-text results (Lemmas 3.1 and
3.2, Theorems 3.3, 3.4, 4.1, 4.2, 5.1, 5.2 and 5.3), Lemmas B.1, B.2, B.4 and B.5, and Theorems C.1 (for
outcome laws with finite support) and C.2.

Not formalized: Algorithm 1 (spectral clustering with K-means, stated without a guarantee); Lemma B.3 for
general dependent variables (Theorem 5.1 uses finite-sample bounds for `τ̂` instead); Lemma B.6 (the proof of
Theorem 5.2 here does not need it); Theorems C.3, C.4 and C.5; Lemma C.6; the appendix's variance estimator;
and the simulations and applications.

## Module Map

- `Core/Graph`, `Core/Estimator`, `Results/Variance`: graphs, the cut share `b_n`, the estimator, cluster sizes.
- `Results/LinearExposure`, `WorstCaseBias`: Lemma 3.1.
- `Covariance`, `WorstCaseVariance`: Lemmas B.1, B.2 and 3.2, Theorem 3.3.
- `RuleOfThumb`: Theorem 3.4.
- `SDPIdentities`, `SDPCertificate`: Theorems 4.1 and 4.2.
- `Chi`: the critical value `χ(b, ν)`, Lemmas B.4 and B.5.
- `Coverage`, `CILength`, `Regret`: Theorems 5.1, 5.2 and 5.3.
- `RandomOutcomes`, `Heterogeneous`: Theorems C.1 and C.2.
- `Probability/Rinott`, `Probability/RinottError`: the normal approximation used in Theorem 5.1.
- `CrossCluster`, `Witness*`: non-vacuity witnesses.
- `Core/Design/**`, `Core/GraphExamples`, `Statistics/**`, `Causalean/**`, other `Results/**`: supporting layers.
- `Paper`: index of aliases by the paper's numbering.

## Main Results

All aliases live in `Papers.arxiv_2310_14983.Viviano.Paper`; the table writes `Paper.` for that prefix. Line
references are to the v4 LaTeX source.

| Source Result | Lean Declaration | Status |
| :--- | :--- | :--- |
| Lemma 3.1 | `Paper.lemma_3_1`, `Paper.lemma_3_1_attained` | as stated |
| Lemma B.1 | `Paper.lemma_B_1_indep`, `Paper.lemma_B_1` | as stated |
| Lemma B.2 | `Paper.lemma_B_2` | as stated, with an explicit constant |
| Lemma 3.2 | `Paper.lemma_3_2`, `Paper.lemma_3_2_finite`, `Paper.lemma_3_2_line_1792_false` | remainder `O(ε + o(1))` (note 2) |
| Thm 3.3 | `Paper.thm_3_3`, `Paper.thm_3_3_finite`, `Paper.thm_3_3_attainer`, `Paper.thm_3_3_attainer_left` | remainder `O(ε + o(1))` (note 2) |
| Thm 3.4 | `Paper.thm_3_4`, `Paper.thm_3_4_iff` | as stated, and an exact version (note 3) |
| Thm 4.1 | `Paper.thm_4_1`, `Paper.thm_4_1_trace_ones`, `Paper.thm_4_1_trace_cut`, `Paper.thm_4_1_program_value` | as stated |
| SDP relaxation (§4) | `Paper.sdp_relaxation` | every clustering is feasible |
| Thm 4.2 | `Paper.thm_4_2_min_K`, `Paper.thm_4_2`, `Paper.thm_4_2_worstMSE`, `Paper.thm_4_2_trace_bounds` | as stated, relative to the surrogate `B*` (note 4) |
| Lemma B.4 | `Paper.lemma_B_4` | as stated |
| Lemma B.5 | `Paper.lemma_B_5_bias`, `Paper.lemma_B_5_scale`, `Paper.lemma_B_5_scale_false` | needs `α ≤ 1/2` for the standard deviation (note 5) |
| Thm 5.1 | `Paper.thm_5_1`, `Paper.thm_5_1_kolmogorov`, `Paper.thm_5_1_miss` | for `α < 1/2` (note 6) |
| Thm 5.2 | `Paper.thm_5_2`, `Paper.thm_5_2_tauHat`, `Paper.thm_5_2_bounds`, `Paper.thm_5_2_homogeneous`, `Paper.thm_5_2_additive_vacuous` | for `α ≤ 1/2`, with remainder `O(ε + o(1))`; proof repaired (notes 2 and 7) |
| Thm 5.3 | `Paper.thm_5_3`, `Paper.thm_5_3_worst_regret`, `Paper.thm_5_3_argmin_iff`, `Paper.thm_5_3_ratio_le_max`, `Paper.thm_5_3_ratio_le_max_literal`, `Paper.thm_5_3_calibration`, `Paper.thm_5_3_infinite`, `Paper.thm_5_3_literal_xi_misranks` | as stated for finite `ξ̄`; `ξ` corrected (note 8) |
| Thm C.1 | `Paper.thm_C_1`, `Paper.thm_C_1_mse_finite`, `Paper.thm_C_1_var`, `Paper.thm_C_1_bias` | partial: outcome laws with finite support (note 9) |
| Thm C.2 | `Paper.thm_C_2_mse_asymptotic`, `Paper.thm_C_2_mse_rel`, `Paper.thm_C_2_var`, `Paper.thm_C_2_bias_le`, `Paper.thm_C_2_bias_attained`, `Paper.thm_C_2_mixed_sign` | remainder `O(ε + o(1))` (notes 2 and 10) |

Aliases ending in `_witness` apply the results to concrete models. The edgeless model
(`WitnessAsymptotic`, `WitnessCI`) has no spillovers; `WitnessEdges` uses `n + 1` disjoint edges with every edge
cut, so that the bias term and the dependence between units are both active.

## Formalization Notes

The main-text results hold for the values of `α` a reader would use. Each note gives the v4 source location.

### 1. Version

The Lean was written against v4. In v5, Assumption 2 bounds the difference in outcomes between any two assignments of
a unit's neighbors, the local-asymptotics Assumption 3 and the random-outcomes theorem are dropped, the error
terms change, the coverage theorem (5.1 here, 4.1 in v5) restricts `α` to `(0, 1/2)`, and the regret theorem
(5.3 here, 4.3 in v5) requires a finite `ξ̄`. The last two agree with notes 6 and 8. The other changes mean that
the statements here should not be read as statements of v5.

### 2. Lemma 3.2, Theorems 3.3, 5.2 and C.2: the remainder, and an equality

- **Source location:** Lemma 3.2, Theorems 3.3, 5.2 and C.2, and line 1792.
- **Statement discrepancy:** Assumption 3 bounds a limsup by `ε`, so the remainder is `O(ε + o(1))` rather than
  `O(ε)`. The finite-sample forms give it explicitly; for Lemma 3.2 and Theorem 3.3 it is the relative error `17 φ̄ min(n, N_max²)/Ψ` with
  `Ψ = max(|ψ_L|, |ψ_R|)`. The lower bounds have the factor `1 − κ`, which carries no information when the
  relative error `κ` is at least `1`.
- **Counterexample:** the equality at line 1792 fails for a unit with no neighbors. The proof needs only `≥`,
  which holds.

### 3. Theorem 3.4: the rule of thumb

The printed condition is sufficient. `Paper.thm_3_4_iff` gives the exact comparison, which keeps a `−1/n` term
that the printed condition drops.

### 4. Theorem 4.2: what the certificate bounds

The certificate is relative to the surrogate objective `B*`, as in the source, not to the exact worst-case mean
squared error, which equals `B*` up to the factor of Theorem 3.3.

### 5. Lemma B.5: the range of `α`

- **Statement discrepancy:** no range for `α` is printed. `χ(b, ν)` is increasing in `ν` for `α ≤ 1/2`.
- **Counterexample:** for every `1/2 < α < 1` and `b > 0` there are `ν < ν'` with `χ(b, ν') < χ(b, ν)`
  (`Paper.lemma_B_5_scale_false`).

### 6. Theorem 5.1: coverage

- **Statement discrepancy:** no range for `α` is printed. The proof uses Lemma B.4, which assumes `α ≤ 1/2`, and
  divides by a quantile that is `0` at `α = 1/2`. The Lean statement assumes `0 < α < 1/2`. A hand derivation
  with exact computation indicates that coverage can fail for `1/2 ≤ α < 1`; that is not formalized.
- The proof uses `K_n → ∞` without listing it. It follows from the stated rate `N_max = o(K_n^{1/8})` and is
  derived in the Lean proof. The Lean statement assumes nonempty populations.
- The normal approximation is Rinott's bound for dependency graphs. This needs each set of summands to be
  independent of the whole set of summands not adjacent to it, which holds for the cluster design and is proved.

### 7. Theorem 5.2: the length of the interval

- **Source location:** the proof at lines 2269 to 2274.
- **Statement discrepancy:** the proof bounds the length up to an additive `O(ε)`, but the claim is multiplicative
  and the target length can tend to `0` (for example when `K_n → ∞` and `φ̄ b_n → 0`), so the claim does not
  follow from that step in general.
- **Repaired formulation:** positive homogeneity `χ(cb, cν) = c χ(b, ν)` gives the multiplicative form directly.
  The theorem is proved for `0 < α ≤ 1/2`; no range is printed, and Lemma B.5 fails above `1/2` (note 5).

### 8. Theorem 5.3: the weight `ξ`

- **Source location:** line 1082, which prints `ξ = λφ̄²/ψ̄`; eq. (9) and line 1086 have the inverse.
- **Counterexample:** read literally, line 1082 ranks two clusterings of a single edge in the opposite order to
  `B*` (`Paper.thm_5_3_literal_xi_misranks`).
- The theorem holds for any interval of positive finite `ξ`. For `ξ̄ = ∞` the supremum is a limit and need not be
  attained (`Paper.thm_5_3_infinite`).

### 9. Theorem C.1: random outcomes

The noise law has finite support, so Gaussian outcomes are not covered. The lower bound is stated for every law
whose means are the attaining `μ*`; the existence of such a law is shown only in the witness. The proof uses less
of `g` than the source assumes: `max g = g(ψ_R)` on the range, and a local Lipschitz bound.

### 10. Theorem C.2: heterogeneous ranges

The proof here bounds the covariance error by the average of the ranges, so no uniform bound on the ranges is
needed. The sign condition of the source is needed: `Paper.thm_C_2_mixed_sign` gives two units with ranges `[0, 1]`
and `[−1, 0]` for which the leading term is not attained.

### 11. Conventions

The treatment probability is `1/2`, as in the source (Lemma 3.1 is proved for any `p`). A unit without neighbors
has `|N_i| = 1` as a denominator, as in the source. `χ(b, 0) = |b|`.
