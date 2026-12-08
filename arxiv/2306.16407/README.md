# Formalization of arXiv:2306.16407

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *A proof of the Etzion-Silberstein conjecture for monotone and
MDS-constructible Ferrers diagrams* by Alessandro Neri and Mima Stanojkovski.

## Formalization Notes

Source: Alessandro Neri and Mima Stanojkovski, *A proof of the Etzion-Silberstein conjecture for
monotone and MDS-constructible Ferrers diagrams*, `arXiv:2306.16407`
(`main.tex`, revised manuscript corresponding to *Journal of
Combinatorial Theory, Series A*, 2024, `https://doi.org/10.1016/j.jcta.2024.105937`; the staged
source folder does not include an explicit arXiv `vN` version file).

Three minor discrepancies were encountered in the compiled LaTeX source during formalization. Each
discrepancy leaves all main results of the paper intact once repaired, and each is accompanied below
by a compiling Lean 4 counterexample on genuine Ferrers diagrams satisfying all hypotheses of the
source statement, together with the repaired Lean theorem.

---

### 1. Non-monotonicity of the sequence $\nu_j(\mathcal{D}, d)$ in Remark 2.26

- **Source location**: `main.tex`, Section 2.2, Remark 2.26
  (`\label{rem:deletion-monotone}`, lines 922–930).
- **Note**: The remark asserts that for every $p$-monotone Ferrers diagram $\mathcal{D}$ of
  order $n$ and every $1 \le d \le n$, one has the descending chain
  $\nu_0(\mathcal{D}, d) \ge \nu_1(\mathcal{D}, d) \ge \dots \ge \nu_{d-1}(\mathcal{D}, d)$, and
  concludes that $\nu_{\min}(\mathcal{D}, d) = \nu_{d-1}(\mathcal{D}, d) = \sum_{i=1}^{n-d+1} c_i$.
  While the endpoint minimum identity
  $\nu_{\min}(\mathcal{D}, d) = \nu_{d-1}(\mathcal{D}, d) = \sum_{i=1}^{n-d+1} c_i$ holds
  unconditionally for all $p$-monotone Ferrers diagrams, the intermediate inequalities
  $\nu_0 \ge \nu_1 \ge \dots \ge \nu_{d-1}$ can fail.
- **Counterexamples**:
  - For the full (hence monotone) diagram $\mathcal{D} = (3, 3, 3)$ of order $n = 3$ and $d = 3$,
    $\nu_0 = 3 < 4 = \nu_1$ while $\nu_2 = 3 = \nu_{\min}$
    (`RankMetric.FerrersDiagram.not_antitone_nuAt_full_three` in
    `Papers/arxiv_2306_16407/MonotoneConvex.lean`).
  - For the non-full monotone diagram $\mathcal{D} = (1, 5, 5, 5, 5)$ of order $n = 5$ and $d = 4$,
    $\nu_0 = 8 < 9 = \nu_1$ (`RankMetric.FerrersDiagram.not_antitone_nuAt_monotone`).
  - For the $2$-monotone diagram $\mathcal{D} = (0, 0, 2, 2)$ of order $n = 4$ and $d = 3$,
    $\nu_0 = 0 < 1 = \nu_1$ while $\nu_2 = 0 = \nu_{\min}$
    (`RankMetric.FerrersDiagram.not_antitone_nuAt_two_monotone`).
- **Formalized statement**: For every $p$-monotone Ferrers diagram $\mathcal{D}$ of order $n \ge 1$,
  every $1 \le d \le n$, and every $0 \le j < d$, one has
  $\nu_{d-1}(\mathcal{D}, d) \le \nu_j(\mathcal{D}, d)$, hence
  $\nu_{\min}(\mathcal{D}, d) = \nu_{d-1}(\mathcal{D}, d) = \sum_{i=1}^{n-d+1} c_i$
  (`RankMetric.FerrersDiagram.IsPMonotone.nuAt_ge_nuAt_pred`,
  `RankMetric.FerrersDiagram.IsPMonotone.nuMin_eq_nuAt_pred`, and
  `RankMetric.FerrersDiagram.IsPMonotone.nuMin_eq_sum_colHeight` in
  `Papers/arxiv_2306_16407/MonotoneConvex.lean`).

---

### 2. Upper summation index in the definition and dimension of $\mathbb{L}[\sigma; \mathcal{D}]_{n-d}$

- **Source location**: `main.tex`, Section 4.1, definition display
  (lines 1068–1072) and proof of Theorem 4.1 (`\label{thm:construction_monotone}`, lines
  1080–1083).
- **Note**: In lines 1070 and 1082, the $1$-indexed direct sum and dimension sum for
  $\mathbb{L}[\sigma; \mathcal{D}]_{n-d} = \mathbb{L}[\sigma]_{n-d} \cap \mathbb{L}[\sigma; \mathcal{D}]$
  are written with upper limit $i = n - d$:
  $\bigoplus_{i=1}^{n-d} \mathcal{F}_{c_i} \bar{\sigma}^{i-1}$ and $\sum_{i=1}^{n-d} c_i$.
  Because $\deg(\bar{\sigma}^{i-1}) = i - 1$, the condition $i - 1 \le n - d$ corresponds to
  $1 \le i \le n - d + 1$, matching $\nu_{\min}(\mathcal{D}, d) = \sum_{i=1}^{n-d+1} c_i$ (and
  matching the paper's own worked examples: Example 4.3 at $n = 5, d = 4$ uses
  $\mathcal{F}_1 \mathrm{id} \oplus \mathcal{F}_3 \bar{\sigma}$, summing up to
  $i = 2 = n - d + 1$, and Example 4.13 for $\mathcal{T}_6$ at $n = 8, d = 4$ sums up to
  $\bar{\sigma}^4$, i.e. $i = 5 = n - d + 1$).
- **Counterexamples**:
  - For $p = 2, n = 2, d = 2$ and $\mathcal{D} = \mathcal{T}_2 = (1, 2)$ over $\mathbb{F}_2$,
    $\dim_{\mathbb{F}_2}(\mathbb{L}[\sigma; \mathcal{D}]_{0}) = \nu_{\min}(\mathcal{T}_2, 2) = 1$,
    whereas the truncated sum $\sum_{i=1}^{n-d} c_i$ over $i < 0$ is $0 \neq 1$
    (`RankMetric.erratum_construction_monotone_index` in
    `Papers/arxiv_2306_16407/MonotoneMFD.lean`).
  - For $p = 5, n = 5, d = 4$ and $\mathcal{D} = (1, 3, 4, 5, 5)$ over $\mathbb{F}_5$ (Example
    4.3), $\dim_{\mathbb{F}_5}(\mathbb{L}[\sigma; \mathcal{D}]_{1}) = \nu_{\min}(\mathcal{D}, 4) = 4$,
    whereas $\sum_{i=1}^{n-d} c_i = c_1 = 1 \neq 4$
    (`RankMetric.erratum_construction_monotone_index_five` in
    `Papers/arxiv_2306_16407/MonotoneMFD.lean`).
- **Formalized statement**: Defining
  $\mathbb{L}[\sigma; \mathcal{D}]_{n-d} = \mathbb{L}[\sigma]_{n-d} \cap \mathbb{L}[\sigma; \mathcal{D}] = \bigoplus_{i=1}^{n-d+1} \mathcal{F}_{c_i} \bar{\sigma}^{i-1}$
  (0-indexed: $0 \le i \le n - d$) yields
  $\dim_{\mathbb{F}}(\mathbb{L}[\sigma; \mathcal{D}]_{n-d}) = \sum_{i=1}^{n-d+1} c_i = \nu_{\min}(\mathcal{D}, d)$,
  and $\phi_{\mathcal{B}}(\mathbb{L}[\sigma; \mathcal{D}]_{n-d})$ is an MFD code
  (`RankMetric.finrank_ferrersSkewDegSpace_sub` in `Papers/arxiv_2306_16407/ModularFlag.lean` and
  `RankMetric.isMFDCode_map_toMatrix_ferrersSkewDegSpace` in
  `Papers/arxiv_2306_16407/MonotoneMFD.lean`).

---

### 3. Preservation of $p$-height for the empty diagram in Lemma 4.8

- **Source location**: `main.tex`, Section 4.2, Lemma 4.8
  (`\label{lem:s-monotone_embed}`, lines 1167–1171).
- **Note**: The lemma states that if $\mathcal{D}$ is a strictly $p$-monotone Ferrers
  diagram of order $n$ and $p$-height $h$, then prepending $p^h$ zero columns yields a strictly
  $p$-monotone Ferrers diagram $\mathcal{D}'$ of order $n + p^h$ and the same $p$-height $h$. While
  $\mathcal{D}'$ is always strictly $p$-monotone, its $p$-height can strictly increase when
  $\mathcal{D} = \emptyset$ (because the $p$-height of the empty diagram of order $m$ is
  $v_p(m)$, and $v_p(n + p^{v_p(n)}) > v_p(n)$ whenever $p \mid (n / p^{v_p(n)} + 1)$).
- **Counterexample**: For $p = 2$, $n = 1$, and $\mathcal{D} = \emptyset = (0)$, the diagram
  $\mathcal{D}$ is strictly $2$-monotone of $2$-height $h = 0$, whereas
  $\mathcal{D}' = (0, 0)$ of order $2$ has $2$-height $1 \neq 0$
  (`RankMetric.FerrersDiagram.padLeft_empty_pHeight_ne` in
  `Papers/arxiv_2306_16407/MonotoneConvex.lean`).
- **Formalized statement**:
  - Prepending $p^h$ zero columns preserves strict $p$-monotonicity unconditionally
    (`RankMetric.FerrersDiagram.IsStrictlyPMonotone.padLeft_pow_pHeight_isStrictlyPMonotone` and
    `IsStrictlyPMonotone.padLeft_mul_pow_pHeight` in
    `Papers/arxiv_2306_16407/MonotoneConvex.lean`).
  - Assuming in addition that $\mathcal{D}$ is nonempty (`D.cells.Nonempty`), the $p$-height $h$ is
    also preserved verbatim
    (`RankMetric.FerrersDiagram.IsStrictlyPMonotone.padLeft_pow_pHeight` in
    `Papers/arxiv_2306_16407/MonotoneConvex.lean`).
  - Downstream Theorem 4.9 holds unconditionally for all
    strictly $p$-monotone diagrams including the empty diagram.

## Source & Attribution

- **Title**: *A proof of the Etzion-Silberstein conjecture for monotone and MDS-constructible
  Ferrers diagrams*
- **Author(s)**: Alessandro Neri, Mima Stanojkovski
- **Source**: https://arxiv.org/abs/2306.16407 (`arXiv:2306.16407v2`, revised manuscript matching
  *Journal of Combinatorial Theory, Series A*, 2024, https://doi.org/10.1016/j.jcta.2024.105937;
  exact arXiv `vN` version identifier is not recorded in the staged source metadata)
- **Copyright**: Copyright © 2024 Alessandro Neri and Mima Stanojkovski, retained under the
  Creative Commons license below.
- **Source Paper License**: CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/,
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided without warranties, as specified in Section 5 of the
  CC BY 4.0 license.
- **Modifications**: The Lean 4 formalization modules and accompanying `README.md`
  are an AI-generated adaptation of the source preprint; no endorsement by the original authors is
  implied.

## Scope

This formalization covers all definitions, remarks, lemmas, propositions, theorems, and corollaries
in `main.tex` (Sections 2–4), together with concrete worked examples
from the paper. All results are proved unconditionally under standard Lean axioms only
(`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms.

The Etzion–Silberstein conjecture itself is defined as a `Prop` predicate
(`RankMetric.EtzionSilbersteinConjectureFor` and `RankMetric.EtzionSilbersteinConjecture`), and the
main theorems prove `RankMetric.EtzionSilbersteinConjectureFor` unconditionally for $p$-monotone,
$p$-convex, strictly $p$-monotone, initially $p$-convex, strictly monotone, initially convex, upper
triangular, block upper triangular, and all MDS-constructible Ferrers diagrams over every finite
field (as well as their lifts over $\mathbb{Q}$).

Three minor statement discrepancies in the source LaTeX (non-monotonicity of the intermediate
sequence $\nu_j(\mathcal{D}, d)$ in Remark 2.26, an off-by-one upper summation index in the display
for $\mathbb{L}[\sigma; \mathcal{D}]_{n-d}$ in Section 4.1, and $p$-height preservation for the
empty diagram in Lemma 4.8) are documented with compiling Lean counterexamples and repaired
statements in `## Formalization Notes`.

## Module Structure & Section Mapping

| Paper Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 2.1 (Ferrers diagrams, Singleton-like bound, skew-polynomial kernel bound) | `PaperLib.InformationTheory.Coding.FerrersDiagram` | `RankMetric.FerrersDiagram`, `RankMetric.FerrersDiagram.adjoint`, `RankMetric.FerrersDiagram.matrixSpace`, `RankMetric.FerrersDiagram.nuMin`, `RankMetric.IsFerrersCode`, `RankMetric.IsMFDCode`, `RankMetric.finrank_le_nuMin`, `RankMetric.EtzionSilbersteinConjectureFor`, `RankMetric.finrank_ker_skewPolyEval_le` |
| Sections 2.1–2.2 & 4.2 (MDS-constructible, monotone/convex, $p$-height, $p$-contraction, strict $p$-monotonicity, embedding) | [`MonotoneConvex.lean`](Papers/arxiv_2306_16407/MonotoneConvex.lean) | `RankMetric.FerrersDiagram.IsMDSConstructible`, `RankMetric.FerrersDiagram.IsMonotone`, `RankMetric.FerrersDiagram.IsConvex`, `RankMetric.FerrersDiagram.pHeight`, `RankMetric.FerrersDiagram.pContraction`, `RankMetric.FerrersDiagram.IsPMonotone`, `RankMetric.FerrersDiagram.pHeight_adjoint`, `RankMetric.FerrersDiagram.pContraction_adjoint`, `RankMetric.FerrersDiagram.IsPMonotone.nuMin_eq_sum_colHeight`, `RankMetric.FerrersDiagram.IsStrictlyPMonotone.padLeft_pow_pHeight` |
| Section 3 (Flags and modular skew algebras) | [`ModularFlag.lean`](Papers/arxiv_2306_16407/ModularFlag.lean) | `RankMetric.sigmaBar`, `RankMetric.modularFlag`, `RankMetric.sigmaBarBasis`, `RankMetric.finrank_modularFlag`, `RankMetric.map_sigmaBar_pow_modularFlag`, `RankMetric.IsFlagCompatibleBasis`, `RankMetric.exists_isFlagCompatibleBasis`, `RankMetric.mul_mem_modularFlag_of_mem`, `RankMetric.ferrersSkewSpace`, `RankMetric.ferrersSkewDegSpace` |
| Sections 3.2 & 4.1–4.2 (Skew-algebra representation, MFD constructions for monotone/convex families, $\mathbb{Q}$-lifting) | [`MonotoneMFD.lean`](Papers/arxiv_2306_16407/MonotoneMFD.lean) | `RankMetric.map_toMatrix_ferrersSkewSpace_eq_matrixSpace`, `RankMetric.isMFDCode_map_toMatrix_ferrersSkewDegSpace`, `RankMetric.etzionSilbersteinConjectureFor_of_isPMonotone`, `RankMetric.etzionSilbersteinConjectureFor_of_isPConvex`, `RankMetric.etzionSilbersteinConjectureFor_of_isStrictlyPMonotone`, `RankMetric.etzionSilbersteinConjectureFor_of_isStrictlyMonotone`, `RankMetric.etzionSilbersteinConjectureFor_upperTriangular`, `RankMetric.etzionSilbersteinConjectureFor_of_pContraction_eq_upperTriangular`, `RankMetric.etzionSilbersteinConjectureFor_rat_of_zmod` |
| Section 4.3 (Diagonal combinatorics, $j$-Singleton pairs, subdiagram transfers, sandwich lemma) | [`MDSCombinatorics.lean`](Papers/arxiv_2306_16407/MDSCombinatorics.lean) | `RankMetric.FerrersDiagram.IsStrictlyMonotone.isMDSConstructible`, `RankMetric.FerrersDiagram.IsJSingleton`, `RankMetric.FerrersDiagram.isJSingleton_of_le_of_inter_regionL_eq`, `RankMetric.FerrersDiagram.mds_column_properties`, `RankMetric.IsMFDCode.of_le_of_nuMin_eq`, `RankMetric.IsMFDCode.inf_matrixSpace`, `RankMetric.FerrersDiagram.exists_mds_sandwich` |
| Section 4.3 (Main theorem for MDS-constructible pairs & concrete small-field witnesses) | [`MDSConstructible.lean`](Papers/arxiv_2306_16407/MDSConstructible.lean) | `RankMetric.etzionSilbersteinConjectureFor_of_isMDSConstructible`, `RankMetric.etzionSilbersteinConjectureFor_rat_of_isMDSConstructible`, `RankMetric.exists_mfdCode_example_mds_f2`, `RankMetric.exists_mfdCode_upperTriangular_six_four_f2` |
| Umbrella export | [`Papers/arxiv_2306_16407/`](Papers/arxiv_2306_16407/) | Re-exports all modules above |
