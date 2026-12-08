# How Jellyfish Characterise Alternating Group Equivariant Neural Networks

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Edward Pearce-Crump, *How Jellyfish Characterise Alternating Group
Equivariant Neural Networks* (`arXiv:2301.10152v2`), proved under standard Lean axioms.

## Source & Attribution

- **Title**: *How Jellyfish Characterise Alternating Group Equivariant Neural Networks*
- **Author(s)**: Edward Pearce-Crump
- **Copyright**: Copyright © 2023 Edward Pearce-Crump (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.10152 (`arXiv:2301.10152v2`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Summary

This formalization covers all mathematical definitions, constructions, lemmas, propositions, and
theorems in Sections 2–7, Section 9, and Appendix A of `arXiv:2301.10152v2` under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Tensor power representations & equivariant networks (Sections 2–4)**: Action of $S_n$ and
  $A_n$ on $(\mathbb{R}^n)^{\otimes k}$, composition of equivariant layers (`EquivariantNetwork`),
  pointwise permutation-basis activation equivariance (`isGroupEquivariant_pointwise_of_basis_perm`),
  invariance when the final layer has trivial group action (`isGroupInvariant_of_trivial_output`),
  and matrix invariance criteria (`toMatrix_snIntertwining_iff`, `toMatrix_anIntertwining_iff`).
- **Diagram basis for $S_n$ (Section 5)**: Restricted set partitions $\Pi_{l+k, n}$ with at most
  $n$ blocks (`RestrictedSetPartition`), restricted Bell numbers (`card_restrictedSetPartition`),
  $S_n$-orbits on $[n]^{l+k}$, and the basis $\{X_\pi \mid \pi \in \Pi_{l+k, n}\}$ of
  $\operatorname{Hom}_{S_n}((\mathbb{R}^n)^{\otimes k}, (\mathbb{R}^n)^{\otimes l})$
  (`snIntertwiningBasis`, `finrank_snIntertwiningMap`).
- **$S_n$-orbit splitting under $A_n$ & dimension formula (Section 6)**: Proof that an
  $S_n$-orbit corresponding to a partition with $t$ blocks remains a single $A_n$-orbit when
  $t \le n - 2$ (`anOrbit_eq_snOrbit_of_card_parts_le`) and splits into two disjoint $A_n$-orbits
  of equal size when $t \in \{n - 1, n\}$ (`snOrbit_eq_union_anOrbit`), yielding the dimension
  formula `anHomDimension` (`card_anBasisIndex`).
- **Jellyfish construction & full basis for $A_n$ (Section 6.1)**: The tensor determinant map
  $\det : (\mathbb{R}^n)^{\otimes n} \to \mathbb{R}$ (`tensorDetMap`), which is
  $A_n$-equivariant (`tensorDetIntertwining`) but not $S_n$-equivariant for $2 \le n$
  (`not_tensorDetMap_snEquivariant`), the jellyfish lift map $g_\pi$ (`jellyfishLiftMap`) and
  functional $f_\pi = \det \circ g_\pi$ (`jellyfishFunctional`), separation of $S_n$-orbits into
  $O_\pi^+$ and $O_\pi^-$ (`anOrbitPlus_eq_anOrbit`, `anOrbitMinus_eq_anOddCosetOrbit`), and the
  explicit basis $\{X_\pi \mid \pi \in \Pi_{l+k, n-2}\} \cup
  \{X_\pi^+, X_\pi^- \mid \pi \in \Pi_{l+k, n} \setminus \Pi_{l+k, n-2}\}$ of
  $\operatorname{Hom}_{A_n}((\mathbb{R}^n)^{\otimes k}, (\mathbb{R}^n)^{\otimes l})$ for
  $2 \le n$ (`anIntertwiningBasis`, `finrank_anIntertwiningMap`).
- **Feature channels, biases, local symmetries & $(2, 1)$ examples (Sections 7, 9, Appendix A)**:
  Multi-channel feature spaces $(\mathbb{R}^n)^{\otimes k} \otimes \mathbb{R}^d$
  (`anFeatureIntertwiningBasis`, `finrank_anFeatureIntertwiningMap`), $A_n$-invariant bias
  submodules (`anBiasEquivHomZero`, `finrank_anBiasSubmodule`), external tensor products for
  $A_{n_1} \times \dots \times A_{n_p}$ (`externalAnIntertwiningBasis`,
  `externalTensorIntertwiningEquiv`, `externalTensorIntertwiningEquiv_toLinearMap`,
  `finrank_externalAnIntertwiningMap`), and explicit computations for $(k, l) = (2, 1)$ across
  $n = 2, 3, 4$ and $n \ge 5$ (`anIntertwining_isSnEquivariant_ge_five_2_1`).

Three minor boundary refinements (`2 ≤ n` in Section 6/6.1, the `t = 0` lower summation limit for
`l = k = 0` in Section 5.1 and Theorem 6.4, and `5 ≤ n` rather than `4 ≤ n` for the $(2, 1)$
dimension collapse in Appendix A) are documented with formalized counterexamples and repaired
theorems in [Formalization Notes](#formalization-notes).

## Module Map

| Paper Section | Lean Module | Key Declarations |
|---|---|---|
| Sections 2–4 | [`TensorAction.lean`](Papers/arxiv_2301_10152/TensorAction.lean) | `tensorPowerSnRep`, `tensorPowerAnRep`, `EquivariantNetwork`, `isGroupEquivariant_pointwise_of_basis_perm`, `toMatrix_snIntertwining_iff`, `toMatrix_anIntertwining_iff` |
| Section 5 | [`SymmetricBasis.lean`](Papers/arxiv_2301_10152/SymmetricBasis.lean) | `RestrictedSetPartition`, `card_restrictedSetPartition`, `snOrbit`, `snIntertwiningBasis`, `finrank_snIntertwiningMap` |
| Section 6 | [`OrbitSplitting.lean`](Papers/arxiv_2301_10152/OrbitSplitting.lean) | `anOrbit_eq_snOrbit_of_card_parts_le`, `snOrbit_eq_union_anOrbit`, `AnBasisIndex`, `anHomDimension`, `card_anBasisIndex` |
| Section 6.1 | [`JellyfishBasis.lean`](Papers/arxiv_2301_10152/JellyfishBasis.lean) | `tensorDetMap`, `not_tensorDetMap_snEquivariant`, `jellyfishLiftMap`, `jellyfishFunctional`, `anOrbitPlus_eq_anOrbit`, `anOrbitMinus_eq_anOddCosetOrbit`, `anIntertwiningBasis`, `finrank_anIntertwiningMap` |
| Sections 7, 9, App. A | [`ExtensionsAndExamples.lean`](Papers/arxiv_2301_10152/ExtensionsAndExamples.lean) | `anFeatureIntertwiningBasis`, `anBiasEquivHomZero`, `externalTensorIntertwiningEquiv`, `finrank_an_2_2_1`, `finrank_an_3_2_1`, `finrank_an_4_2_1`, `finrank_sn_an_ge_five_2_1`, `anIntertwining_isSnEquivariant_ge_five_2_1` |
| Umbrella | [`Papers/arxiv_2301_10152/`](Papers/arxiv_2301_10152/) | Public re-export of all five modules |

## Formalization Notes

All references below are to the compiled source `jellyfish.tex` of
Edward Pearce-Crump, *How Jellyfish Characterise Alternating Group Equivariant Neural Networks*,
`arXiv:2301.10152v2`.

1. **Degenerate $n = 1$ boundary case in Section 6 and Section 6.1**
   - **Source location**: `jellyfish.tex`, Section 6 (Theorems 6.1, 6.3, and 6.4, lines 732–822)
     and Section 6.1 (Lemma 6.6, lines 883–888; Theorem 6.15; and Theorem 6.16, lines 1245–1257),
     which are stated for $n \in \mathbb{Z}_{\ge 1}$.
   - **Mathematical note**: When $n = 1$, $S_1 = A_1 = \{1\}$ has no odd permutations. Consequently,
     $\det : (\mathbb{R}^1)^{\otimes 1} \to (\mathbb{R}^1)^{\otimes 0}$ is $S_1$-equivariant,
     an $S_1$-orbit on $[1]^{l+k}$ (a singleton) does not split into two nonempty $A_1$-orbits,
     and the negative jellyfish class $O_\pi^-$ is empty so $X_\pi^- = 0$ is linearly dependent.
   - **Formalized counterexample**: `Papers.arxiv_2301_10152.boundary_n_eq_one_counterexample`
     and `Papers.arxiv_2301_10152.boundary_n_eq_one_basis_not_linearIndependent` in
     `Papers/arxiv_2301_10152/ExtensionsAndExamples.lean` prove that at $n = 1$,
     `tensorDetMap 1` is $S_1$-equivariant, `anOrbitMinus π = ∅` and `X_\pi^- = 0` for every
     splitting partition $\pi$, and the split indexing set `AnBasisIndex 0 1` is not linearly
     independent.
   - **Repaired statement**: Restricting to $2 \le n$, `not_tensorDetMap_snEquivariant`,
     `snOrbit_eq_union_anOrbit`, `anOrbitPlus_eq_anOrbit`, `anOrbitMinus_eq_anOddCosetOrbit`,
     `anIntertwiningBasis`, and `finrank_anIntertwiningMap` hold unconditionally in
     `Papers/arxiv_2301_10152/OrbitSplitting.lean` and `Papers/arxiv_2301_10152/JellyfishBasis.lean`.

2. **Lower summation limit $t = 0$ for the $l = k = 0$ boundary case in Section 5.1 and Theorem 6.4**
   - **Source location**: `jellyfish.tex`, Section 5.1 (the restricted Bell number formula for
     $B(l+k, n)$) and Section 6 (Theorem 6.4), where the Stirling sums start at $t = 1$ while
     $l, k \in \mathbb{Z}_{\ge 0}$ are permitted to be zero.
   - **Mathematical note**: When $l = k = 0$, the empty set $[0]$ has a unique set partition
     consisting of $t = 0$ blocks, with $\left\{{0 \atop 0}\right\} = 1$ and
     $\left\{{0 \atop t}\right\} = 0$ for all $t \ge 1$. Starting the Stirling sums at $t = 1$
     therefore evaluates to $0$ at $l = k = 0$ (and $n \ge 2$ in Theorem 6.4), whereas
     $\dim \operatorname{Hom}_{S_n}((\mathbb{R}^n)^{\otimes 0}, (\mathbb{R}^n)^{\otimes 0}) =
     \dim \operatorname{Hom}_{A_n}((\mathbb{R}^n)^{\otimes 0}, (\mathbb{R}^n)^{\otimes 0}) = 1$.
   - **Repaired statement**: In `Papers/arxiv_2301_10152/SymmetricBasis.lean`,
     `restrictedBellNumber` sums from $t = 0$ to $n$ so that `card_restrictedSetPartition` and
     `finrank_snIntertwiningMap` hold for all $l, k, n \in \mathbb{N}$, while
     `card_restrictedSetPartition_pos` proves equality with the $t = 1 \dots n$ sum whenever
     $1 \le l + k$. Similarly, in `Papers/arxiv_2301_10152/OrbitSplitting.lean`, `anHomDimension`
     starts the first Stirling sum at $t = 0$ so that `card_anBasisIndex` and
     `finrank_anIntertwiningMap` hold for all $l, k \in \mathbb{N}$ and $2 \le n$, while
     `card_anBasisIndex_pos` proves equality with the $t = 1 \dots n - 2$ sum whenever
     $1 \le l + k$ and $2 \le n$.

3. **Threshold for $A_n$-orbit splitting in Appendix A ($n = 4$ vs. $n \ge 5$)**
   - **Source location**: `jellyfish.tex`, Appendix A, lines 1808–1815, which state that for
     $n \ge 4$, none of the set partitions in $\Pi_{1+2, n}$ split, so
     $\operatorname{Hom}_{S_n}((\mathbb{R}^n)^{\otimes 2}, \mathbb{R}^n) =
     \operatorname{Hom}_{A_n}((\mathbb{R}^n)^{\otimes 2}, \mathbb{R}^n)$ has dimension $5$.
   - **Mathematical note**: For $(k, l) = (2, 1)$ we have $l + k = 3$. At $n = 4$, the discrete
     partition $\{1 \mid 2 \mid 3\} \in \Pi_{3, 4}$ has $t = 3 = n - 1$ blocks, which satisfies the
     splitting criterion $t \in \{n - 1, n\}$ of Theorem 6.1. Its $S_4$-orbit of
     size $24$ splits into two $A_4$-orbits of size $12$, giving
     $\dim \operatorname{Hom}_{A_4}((\mathbb{R}^4)^{\otimes 2}, \mathbb{R}^4) = 6 \ne 5$.
     Equality of both the spaces and their dimension $5$ holds for all $n \ge 5$, where every
     partition in $\Pi_{3, n}$ has at most $3 \le n - 2$ blocks.
   - **Formalized counterexample**: `Papers.arxiv_2301_10152.finrank_an_4_2_1` in
     `Papers/arxiv_2301_10152/ExtensionsAndExamples.lean` proves
     `Module.finrank ℝ (Representation.IntertwiningMap (tensorPowerAnRep 4 2) (tensorPowerAnRep 4 1)) = 6`.
   - **Repaired statement**: `Papers.arxiv_2301_10152.finrank_sn_an_ge_five_2_1` and
     `Papers.arxiv_2301_10152.anIntertwining_isSnEquivariant_ge_five_2_1` in
     `Papers/arxiv_2301_10152/ExtensionsAndExamples.lean` prove that for all $5 \le n$, both
     $\dim \operatorname{Hom}_{S_n}((\mathbb{R}^n)^{\otimes 2}, \mathbb{R}^n) = 5$ and
     $\dim \operatorname{Hom}_{A_n}((\mathbb{R}^n)^{\otimes 2}, \mathbb{R}^n) = 5$, and every
     $A_n$-intertwiner in $\operatorname{Hom}_{A_n}((\mathbb{R}^n)^{\otimes 2}, \mathbb{R}^n)$ is
     $S_n$-equivariant.
