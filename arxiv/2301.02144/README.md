# `arxiv-2301.02144` — A Direct and New Construction of Near-Optimal Multiple ZCZ Sequence Sets

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of:

> Nishant Kumar, Sudhan Majhi, and Ashish K. Upadhyay, *A Direct and New Construction of Near-Optimal Multiple ZCZ Sequence Sets*, `arXiv:2301.02144v2` (`main.tex`).

## Formalization Notes

The notes below record two minor statement discrepancies identified while formalizing
Nishant Kumar, Sudhan Majhi, and Ashish K. Upadhyay, *A Direct and New Construction of Near-Optimal
Multiple ZCZ Sequence Sets*, `arXiv:2301.02144v2` (`main.tex`),
together with their formal counterexamples on genuine carriers satisfying all standing paper
assumptions and their amended formulations in `Papers.arxiv_2301_02144.Errata` and
`Papers.arxiv_2301_02144.ProposedConstruction`.

---

### 1. Section III, Theorem 1 (`\label{th1}`, Equation (12) `\label{eq:13}`, lines 275–289): Half-Period Scaling of $h$ for Even Moduli $q > 2$

- **Source location (`arXiv:2301.02144v2`)**:
  Section II-B (`main.tex` line 190) states the standing assumption that $q$ is an even integer not
  less than $2$, with primitive root $\omega = \exp(2\pi\sqrt{-1}/q)$. In Section III, Theorem 1
  (`main.tex` lines 277–287), $h(x_m, \dots, x_{m+k+1})$ is defined in Equation (11) with binary
  coefficients $c_r, d_{\mu\nu}, e_\beta \in \mathbb{Z}_2 = \{0, 1\}$ and $c_{k+1} \neq 0$, while
  Equation (12) defines the sequence-generating generalised Boolean functions by
  $$f + h + \frac{q}{2}\left(\sum_{\beta=0}^{k-1} x_{m+\beta} x_{j_\beta} + \sum_{\beta=k-s}^{k-1} x_{m+\beta} b_{s+1+\beta} + \sum_{\beta=0}^{k-1} b_\beta x_{j_\beta} + x_{m+k} x_{\gamma_1} + b_k x_{\gamma_2}\right),$$
  placing $h$ outside the $\frac{q}{2}(\dots)$ factor. In the proof of Theorem 1 (`main.tex`
  lines 303–314 and Equation (8) `\label{eq:15}` on lines 250–253), the cross-block phase weights
  $\omega^{h_m}\overline{\omega^{h_{m+1}}} + \omega^{h_{m+l}}\overline{\omega^{h_{m+1+l}}}$ are
  replaced by $(-1)^{h_m + h_{m+1}} + (-1)^{h_{m+l} + h_{m+1+l}}$ and cancelled via Lemma 3
  (`\label{l3}`, Equation (10) `\label{eq:18}`).
- **Note**:
  When $q = 2$ (as in Lemma 3 and Example 1), $\frac{q}{2} = 1$ and $\omega = -1$, so
  $\omega^{h_\mu} = (-1)^{h_\mu}$. For an even modulus $q > 2$ (such as $q = 4$, where
  $\omega = i$), embedding a $\{0, 1\}$-valued function $h$ directly into $\mathbb{Z}_q$ without the
  $\frac{q}{2}$ factor gives block multipliers $\omega^{h_\mu} \in \{1, \omega\}$ rather than
  $\omega^{(q/2) h_\mu} = (-1)^{h_\mu}$, so consecutive cross-block terms do not cancel in
  Equation (8).
- **Formal counterexample (`Papers.arxiv_2301_02144.Errata`, standard Lean axioms)**:
  For $q = 4$, $m = 2$, $k = 0$, $s = 0$ (satisfying $0 \le s \le k \le m - 2$, $J = \emptyset$,
  $J_s = \emptyset$, $I = \{0, 1\}$, $\gamma_1 = 0$, $\gamma_2 = 1$), path GBF
  $f(x_0, x_1) = 2 x_0 x_1 \in \mathbb{Z}_4$ (`Papers.arxiv_2301_02144.basePathQ4GBF`, satisfying
  `Papers.arxiv_2301_02144.isRestrictedPathGBF_basePathQ4GBF`), and Boolean function
  $h(x_2, x_3) = x_3 x_2 \in \mathbb{Z}_2$ (`Papers.arxiv_2301_02144.baseLGP0`, satisfying
  `Papers.arxiv_2301_02144.isLGPBooleanFunction_baseLGP0`), the unscaled Equation (12) function at
  $t_1 = 0, t_2 = 0$ (`Papers.arxiv_2301_02144.unscaledQ4GBF`) has cross-block phase sum
  $\omega^{h_0}\overline{\omega^{h_1}} + \omega^{h_2}\overline{\omega^{h_3}} = 1 - i \neq 0$
  (`Papers.arxiv_2301_02144.unscaled_q4_phase_sum_ne_zero`) and nonzero periodic autocorrelation
  at lag $u = 1 \le 2^m = 4$:
  $$\phi\big(\Psi(z_{\mathrm{unscaled}}), \Psi(z_{\mathrm{unscaled}})\big)(1) = 2i \neq 0$$
  (`Papers.arxiv_2301_02144.periodicCrossCorr_unscaledQ4GBF_one_eq`,
  `Papers.arxiv_2301_02144.periodicCrossCorr_unscaledQ4GBF_one_ne_zero`,
  `Papers.arxiv_2301_02144.not_isZCZSequenceSet_unscaledQ4`).
- **Formalized statement**:
  Scaling the binary function $h$ by $\frac{q}{2}$ via `Papers.arxiv_2301_02144.halfScale` (so
  that the combined construction is $f + \frac{q}{2}(h + \dots)$ in $\mathbb{Z}_q$) agrees
  identically with $f + h + \frac{q}{2}(\dots)$ when $q = 2$
  (`Papers.arxiv_2301_02144.scaled_eq_unscaled_at_q_eq_two`), yields
  $\omega^{(q/2) h_\mu} = (-1)^{h_\mu}$ and phase cancellation for every even $q \ge 2$
  (`Papers.arxiv_2301_02144.halfScale_lgp_phase_cancel`), restores the $(2, 4, 16)$-ZCZ property
  at $q = 4$ (`Papers.arxiv_2301_02144.isZCZSequenceSet_repairedQ4ZCZSet`), and gives the general
  multiple ZCZ construction in `Papers.arxiv_2301_02144.proposedZCZGBF` and
  `Papers.arxiv_2301_02144.isMultipleZCZSequenceSet_proposedMultipleZCZ`.

---

### 2. Section III, Theorem 1 (`\label{th1}`, Equation (11), lines 277–281): Summation Index Bounds in $h$

- **Source location (`arXiv:2301.02144v2`)**:
  In Section II-D, Lemma 3 (`\label{l3}`, Equation (9), `main.tex` lines 261–263), the Boolean
  function $h$ on $k + 2$ variables is defined as
  $$h = \sum_{\beta=1}^{k+1} c_\beta x_\beta x_0 + \sum_{1 \le \mu < \nu \le k} d_{\mu\nu} x_\mu x_\nu + \sum_{\alpha=0}^{k+1} e_\alpha x_\alpha + e',$$
  where the second sum excludes the highest-index variable $x_{k+1}$ ($1 \le \mu < \nu \le k$) and
  the linear sum runs over $0 \le \alpha \le k + 1$. When Theorem 1 restates $h$ on the shifted
  variables $x_m, \dots, x_{m+k+1}$ in Equation (11) (`main.tex` lines 277–280), it writes
  $$h = \sum_{r=1}^{k+1} c_r x_{m+r} x_m + \sum_{2 \le \mu < \nu \le t} d_{\mu\nu} x_{m+\mu} x_{m+\nu} + \sum_{\beta=1}^{k+1} e_\beta x_{m+\beta} + e',$$
  with an unbound upper index $t$ in the quadratic sum and with the linear sum starting at
  $\beta = 1$ (whereas Example 1 on `main.tex` line 429 uses
  $h = x_4 x_5 + x_4 x_6 + x_4 x_7 + x_4$, which includes the $\beta = 0$ linear term
  $e_0 x_m = x_4$).
- **Note**:
  In Lemma 3, phase cancellation across half-periods $\tau$ and $\tau + 2^{k+1}$ requires that the
  most significant variable $x_{m+k+1}$ appear quadratically only through $c_{k+1} x_{m+k+1} x_m$
  with $c_{k+1} = 1$. If the unbound upper limit $t$ in Equation (11) is allowed to reach
  $t = k + 1$ with a nonzero coefficient $d_{\mu, k+1} = 1$ ($1 \le \mu \le k$), flipping
  $x_{m+k+1}$ between $\tau$ and $\tau + 2^{k+1}$ shifts $h$ by $x_m + x_{m+\mu} + e_{k+1}$, which
  fails to cancel at transitions where both $x_m$ and $x_{m+\mu}$ change parity between $\tau$ and
  $\tau + 1$. Conversely, including the $\beta = 0$ linear term $e_0 x_m$ (as in Lemma 3 and
  Example 1) preserves half-period cancellation because $x_m$ is invariant under adding $2^{k+1}$.
- **Formal counterexample (`Papers.arxiv_2301_02144.Errata`, standard Lean axioms)**:
  For $k = 2$, the Boolean function $h(y_0, y_1, y_2, y_3) = y_3 y_0 + y_2 y_3$
  (`Papers.arxiv_2301_02144.coupledTopBitGBF`, corresponding to $t = k + 1 = 3$ with $c_3 = 1$
  and $d_{2,3} = 1$) violates Equation (10) at $\tau = 3 \le 2^{k+1} - 1 = 7$:
  $$(-1)^{h_3 + h_4} + (-1)^{h_{11} + h_{12}} = 2 \neq 0$$
  (`Papers.arxiv_2301_02144.coupledTopBitGBF_phase_cancel_eq_two`,
  `Papers.arxiv_2301_02144.coupledTopBitGBF_phase_cancel_ne_zero`,
  `Papers.arxiv_2301_02144.not_isLGPBooleanFunction_coupledTopBitGBF`). Moreover, Example 1's
  function $h = x_4 x_5 + x_4 x_6 + x_4 x_7 + x_4$ (`Papers.arxiv_2301_02144.example1H`) cannot be
  represented if the linear coefficient $e_0$ of $x_m = x_4$ is forced to $0$
  (`Papers.arxiv_2301_02144.example1H_not_eq_lgpBooleanFunction_of_e_zero_eq_zero`).
- **Formalized statement**:
  Using Lemma 3's index bounds $1 \le \mu < \nu \le k$ for the quadratic $d_{\mu\nu}$ sum and
  $0 \le \alpha \le k + 1$ for the linear sum (`Papers.arxiv_2301_02144.lgpBooleanFunction` and
  `Papers.arxiv_2301_02144.IsLGPBooleanFunction`) ensures Equation (10) holds for all
  $0 \le \tau \le 2^{k+1}-1$ (`Papers.arxiv_2301_02144.lgp_phase_cancel`) and includes Example 1's
  Boolean function (`Papers.arxiv_2301_02144.isLGPBooleanFunction_example1H`,
  `Papers.arxiv_2301_02144.example1H_phase_cancel`).

## Source & Attribution

- **Title**: *A Direct and New Construction of Near-Optimal Multiple ZCZ Sequence Sets*
- **Authors**: Nishant Kumar, Sudhan Majhi, and Ashish K. Upadhyay
- **Copyright**: Copyright © 2023 Nishant Kumar, Sudhan Majhi, and Ashish K. Upadhyay (retained under the source license)
- **Source**: [https://arxiv.org/abs/2301.02144](https://arxiv.org/abs/2301.02144), formalized version `arXiv:2301.02144v2` (`main.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (full legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Provided without warranties of any kind, as described in Section 5 of the `CC BY 4.0` legal code ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2301_02144/` and `Papers/arxiv_2301_02144/`, together with `Papers/arxiv_2301_02144/README.md`, are an AI-generated Lean 4 formalization and mathematical documentation adapted from the `arXiv:2301.02144v2` preprint. No endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope

- **Unconditional verification under standard Lean axioms**: Every mathematical definition, lemma, theorem, corollary, remark, graphical construction, and concrete example in `arXiv:2301.02144v2` (Sections I–IV) is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2301_02144`, built directly on canonical `Mathlib` and `PaperLib` carriers (`InformationTheory.GolayComplementary.{aperiodicCrossCorr, aperiodicAutoCorr, phaseRoot, pAryDigits, ofPAryDigits, ebfZModSeq, ebfComplexSeq, IsGolayComplementaryFamily}`, `Matrix.aperiodicCrossCorrSum`, `InformationTheory.{IsCCC, IsMultipleCCC}`, `Fin.cyclicShift`, `Matrix.periodicCrossCorr2D`, and `ZMod.periodicCrossCorr`). No `megatheorem`s or open-conjecture hypotheses are used.
- **Empirical simulation section (Section V)**: Section V (`main.tex` lines 455–469) describes Monte-Carlo bit-error-rate (BER) simulations over an additive white Gaussian noise (AWGN) channel and contains no formal mathematical theorems.
- **Statement discrepancies and repairs**: Two minor statement discrepancies in Section III (`\label{th1}`, Equations (11) and (12) `\label{eq:13}`) — namely the $\frac{q}{2}$ half-period scaling of the binary Boolean function $h$ for even moduli $q > 2$ and the summation index bounds in Equation (11) — are documented in `## Formalization Notes` and formalized with genuine-carrier counterexamples (including non-vacuity witnesses for all standing hypotheses) and adjusted formulations in `Papers.arxiv_2301_02144.Errata`.

## Module Architecture

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2301_02144/` | Umbrella module re-exporting all seven leaf modules of the formalization. |
| `Papers/arxiv_2301_02144/Correlation.lean` | Bridges to canonical `InformationTheory.GolayComplementary.aperiodicCrossCorr`, `Matrix.aperiodicCrossCorrSum`, `InformationTheory.IsCCC`, `Fin.cyclicShift`, `Matrix.periodicCrossCorr2D`, and `ZMod.periodicCrossCorr`; periodic cross-correlation `periodicCrossCorr` and block-concatenation correlation formula (`periodicCrossCorr_blockConcat`); complete complementary codes (`IsCompleteComplementaryCode`), $(K, Z, L)$-ZCZ and multiple ZCZ sequence sets (`IsZCZSequenceSet`, `IsMultipleZCZSequenceSet`, `unionMultipleZCZ`), performance parameters (`zczPerformanceParam`, `binaryZCZPerformanceParam`), optimality/near-optimality predicates, and an unconditional proof of the Tang–Fan–Matsufuji bound $K(Z+1) \le L$ and $\rho \le 1$ (Section II-A, Definitions 1–4, Lemma 1). |
| `Papers/arxiv_2301_02144/GeneralizedBoolean.lean` | Generalised Boolean functions `GBF m q` on canonical radix digits `pAryDigits 2 m` / `ofPAryDigits 2` (`bitVecEquiv`), `ebfZModSeq`, `ebfComplexSeq`, and `phaseRoot`; single-bit flip `flipBit`, half-period lift `halfScale`, variable restriction `restrictGBF` and masked sequence `restrictedGBFSeq` (`sum_restrictedGBFSeq`), intrinsic quadratic graph `gbfGraph` and `restrictedGBFGraph` via second-order discrete differences `gbfQuadCoeff`, generalized Reed–Muller code $RM_q(r; m)$ (`generalizedReedMullerCode`), and the Liu–Guan–Parampalli half-period phase cancellation Lemma 3 (`lgpBooleanFunction`, `IsLGPBooleanFunction`, `lgp_phase_cancel`). |
| `Papers/arxiv_2301_02144/Partition.lean` | Variable partition `PathVariablePartition m k s` with unordered set equality $J_s = \{m - s, \dots, m - 1\}$ (`range_restrictJs`), `canonicalPathVariablePartition`, `example1Partition`, path quadratic form `pathQuadraticTerm`, path-restricted GBF predicate `IsRestrictedPathGBF`, intrinsic graph characterization proving that `restrictedGBFGraph f P.restrictJ e` consists of $s$ isolated vertices in $J_s$ and a path on $I$ (`restrictedGBFGraph_adj_iff_of_isRestrictedPathGBF`, `restrictedGBFGraph_isolated_restrictJs`), and Example 1's base function `example1F`. |
| `Papers/arxiv_2301_02144/MultipleCCC.lean` | Code family $S^{(t_1, t_2)}$ (`multipleCCCCode`) and $\mathbf{S}^{t_1}$ (`multipleCCCSet`) and complete proof of Lemma 2 via character summation and the Davis–Jedwab path involution, stated directly on canonical `InformationTheory.GolayComplementary.IsGolayComplementaryFamily`, `InformationTheory.IsCCC`, and `InformationTheory.IsMultipleCCC` (`isMultipleCCC_multipleCCCSet`). |
| `Papers/arxiv_2301_02144/Errata.lean` | Formal counterexamples on genuine carriers satisfying all standing hypotheses (`isRestrictedPathGBF_basePathQ4GBF`, `isLGPBooleanFunction_baseLGP0`) and adjusted formulations for the two Section III statement discrepancies: (1) unscaled vs $\frac{q}{2}$-scaled $h$ in Equation (12) at $q = 4$ (`periodicCrossCorr_unscaledQ4GBF_one_ne_zero`, `not_isZCZSequenceSet_unscaledQ4`, `halfScale_lgp_phase_cancel`, `isZCZSequenceSet_repairedQ4ZCZSet`), and (2) top-variable quadratic coupling $t = k + 1$ vs Lemma 3's bounds $1 \le \mu < \nu \le k$ and $\beta = 0$ linear term in Equation (11) (`coupledTopBitGBF_phase_cancel_ne_zero`, `isLGPBooleanFunction_example1H`). |
| `Papers/arxiv_2301_02144/ProposedConstruction.lean` | Proposed GBF family $\mathbf{z}_{t_2}^{t_1}$ (`proposedZCZGBF`), sequences $\Psi(\mathbf{z}_{t_2}^{t_1})$ (`proposedZCZSeq`), sequence sets $\boldsymbol{\mathscr{Z}}^{t_1}$ (`proposedZCZSet`), multiple ZCZ family $\boldsymbol{\mathscr{Z}}$ (`proposedMultipleZCZ`), block concatenation (`proposedZCZSeq_eq_blockConcat`), Equation (8) correlation expansion and reduction (`periodicCrossCorr_proposedZCZSeq_eq_two_mul_aperiodicCrossCorrSum`), Theorem 1 (`isZCZSequenceSet_proposedZCZSet`, `isMultipleZCZSequenceSet_proposedMultipleZCZ`), Remark 1 (`isZCZSequenceSet_proposedZCZSet_zero`), Corollary 1 (`isZCZSequenceSet_proposedUnionZCZSet`, `isBinaryNearOptimalZCZParams_proposedUnion`), and Remark 2 (`binaryZCZPerformanceParam_proposedZCZSet_eq_one`, `binaryZCZPerformanceParam_proposedUnion_le_one`, `tendsto_binaryZCZPerformanceParam_proposedUnion`). |
| `Papers/arxiv_2301_02144/GraphicalAndRM.lean` | Remark 3 single-coset membership in $RM_q(1; m+k+2)$ (`ebfZModSeq_proposedZCZGBF_sub_proposedZCZGBF_mem_generalizedReedMullerCode_one`), Remark 4 membership in $RM_q(2; m+k+2)$ (`ebfZModSeq_proposedZCZGBF_mem_generalizedReedMullerCode_two`), Section IV two-layer graph (`twoLayerGraph`, Figure 1) together with the exact intrinsic graph equality `gbfGraph_proposedZCZGBF_eq_twoLayerGraph`, and complete verification of Example 1 and Figure 2 (`example1ZCZSet0`, `example1ZCZSet1`, `isMultipleZCZSequenceSet_example1`, `isZCZSequenceSet_example1Union`). |

## Source Correspondence Table

| Source item (`main.tex`) | Lean declaration(s) | Notes |
|:--- |:--- |:--- |
| §II-A, Eq. (1) (`\label{equ:cross}`, lines 119–130): ACCF $\gamma$, AACF, PCCF $\phi$ | `InformationTheory.GolayComplementary.{aperiodicCrossCorr, aperiodicAutoCorr}`, `Papers.arxiv_2301_02144.{periodicCrossCorr, periodicCrossCorr_eq_add_star_aperiodicCrossCorr, periodicCrossCorr_eq_zmod, periodicCrossCorr_eq_periodicCrossCorr2D}` | Uses canonical upstream ACCF/AACF and proves exact periodic-to-aperiodic decomposition $\phi(\mathbf{a}_1, \mathbf{a}_2)(u) = \gamma(\mathbf{a}_1, \mathbf{a}_2)(u) + \gamma^*(\mathbf{a}_2, \mathbf{a}_1)(L - u)$ for $0 \le u \le L$. |
| §II-A, Definitions 1 & 2 (Eqs. (2)–(3), lines 134–159): Code ACCF, GCS, $(P, P, L)$-CCC | `Matrix.aperiodicCrossCorrSum`, `InformationTheory.GolayComplementary.IsGolayComplementaryFamily`, `InformationTheory.IsCCC`, `Papers.arxiv_2301_02144.{IsCompleteComplementaryCode, isCompleteComplementaryCode_iff_isCCC}` | Stated directly on canonical matrix correlation sums and `InformationTheory.IsCCC`. |
| §II-A, Definitions 3 & 4 (Eq. (4), lines 161–176): $(K, Z, L)$-ZCZ and multiple ZCZ sequence sets | `Papers.arxiv_2301_02144.{IsZCZSequenceSet, IsMultipleZCZSequenceSet, unionMultipleZCZ, IsMultipleZCZSequenceSet.isZCZSequenceSet_union}` | Includes general flattened union theorem when $Z_c \le Z$. |
| §II-A, Lemma 1 (`\label{def4}`, lines 179–181): Performance parameter $\rho \le 1$, optimality, near-optimality | `Papers.arxiv_2301_02144.{zczPerformanceParam, binaryZCZPerformanceParam, IsOptimalZCZParams, IsNearOptimalZCZParams, IsBinaryOptimalZCZParams, IsBinaryNearOptimalZCZParams, IsZCZSequenceSet.card_mul_width_add_one_le, IsZCZSequenceSet.zczPerformanceParam_le_one}` | Tang–Fan–Matsufuji bound $K(Z+1) \le L$ and $\rho \le 1$ proved unconditionally under standard Lean axioms. |
| §II-B, Definition 5 & Quadratic GBF Graphs (lines 184–203): $\Psi(f)$, $f\rvert_{\mathbf{x}_J = \mathbf{e}}$, $G(f\rvert_{\mathbf{x}_J = \mathbf{e}})$ | `InformationTheory.GolayComplementary.{phaseRoot, ebfZModSeq, ebfComplexSeq}`, `Papers.arxiv_2301_02144.{GBF, restrictGBF, restrictedGBFSeq, sum_restrictedGBFSeq, gbfQuadCoeff, gbfGraph, restrictedGBFGraph, restrictedGBFGraph_zero_iso}` | Intrinsic graph $G(f)$ defined via second-order discrete differences `gbfQuadCoeff`; includes fiber partition $\Psi(f) = \sum_{\mathbf{e}} \Psi(f\rvert_{\mathbf{x}_J = \mathbf{e}})$ and $k = 0$ graph isomorphism. |
| §II-C, Definition 6 (lines 204–210): Generalized Reed–Muller code $RM_q(r; m)$ | `Papers.arxiv_2301_02144.{monomialGBF, generalizedReedMullerCode, generalizedReedMullerCode_mono}` | $\mathbb{Z}_q$-submodule of $\mathbb{Z}_q^{2^m}$ spanned by `ebfZModSeq` of multilinear monomials of degree $\le r$. |
| §II-D, Lemma 2 (`\label{l2}`, Eqs. (5)–(7) `\label{eq:10}`, lines 213–240): Multiple CCCs with inter-set ZCCZ $2^{m-s}$ | `Papers.arxiv_2301_02144.{PathVariablePartition, IsRestrictedPathGBF, restrictedGBFGraph_adj_iff_of_isRestrictedPathGBF, restrictedGBFGraph_isolated_restrictJs, multipleCCCCode, multipleCCCSet, isGolayComplementaryFamily_multipleCCCCode, isCCC_multipleCCCSet, isMultipleCCC_multipleCCCSet}` | Proved unconditionally on canonical `InformationTheory.IsCCC` and `InformationTheory.IsMultipleCCC`, with set equality $J_s = \{m - s, \dots, m - 1\}$ and intrinsic restricted-graph characterization. |
| §II-D, Lemma 3 (`\label{l3}`, Eqs. (9)–(10) `\label{eq:18}`, lines 259–270): Half-period phase cancellation | `Papers.arxiv_2301_02144.{lgpBooleanFunction, IsLGPBooleanFunction, hBitAt_add_half_period, lgp_phase_cancel, halfScale_lgp_phase_cancel}` | Proved unconditionally for all $0 \le \tau \le 2^{k+1} - 1$. |
| §III, Theorem 1 (`\label{th1}`, Eqs. (8), (11), (12) `\label{eq:15}`, lines 250–370): Multiple ZCZ sequence sets | `Papers.arxiv_2301_02144.{proposedZCZGBF, proposedZCZSeq, proposedZCZSet, proposedMultipleZCZ, proposedZCZSeq_eq_blockConcat, periodicCrossCorr_proposedZCZSeq_eq_add_paired_crossBlock, periodicCrossCorr_proposedZCZSeq_eq_two_mul_aperiodicCrossCorrSum, isZCZSequenceSet_proposedZCZSet, isMultipleZCZSequenceSet_proposedMultipleZCZ}` | Paired with $q = 4$ and $t = k + 1$ counterexamples and adjusted formulations in `Errata.lean`. |
| §III, Remark 1, Corollary 1, Remarks 2–4 (lines 377–400): $s = 0$ case, near-optimal union, $\rho_1 = 1$, $\rho_2 \to 1$, $RM_q(1)$ cosets inside $RM_q(2)$ | `Papers.arxiv_2301_02144.{isZCZSequenceSet_proposedZCZSet_zero, proposedUnionZCZSet, isZCZSequenceSet_proposedUnionZCZSet, isBinaryNearOptimalZCZParams_proposedUnion, binaryZCZPerformanceParam_proposedZCZSet_eq_one, binaryZCZPerformanceParam_proposedUnion_le_one, tendsto_binaryZCZPerformanceParam_proposedUnion, ebfZModSeq_proposedZCZGBF_sub_proposedZCZGBF_mem_generalizedReedMullerCode_one, ebfZModSeq_proposedZCZGBF_mem_generalizedReedMullerCode_two}` | Proves union $(2^{k+s+1}, 2^{m-s}-1, 2^{m+k+2})$-ZCZ property, binary near-optimality, $\lim_{m \to \infty} \rho_2 = 1$, single-coset membership in $RM_q(1; m+k+2)$, and membership in $RM_q(2; m+k+2)$. |
| §IV, Two-Layer Graph & Example 1 (`\label{f1}`, Eq. (13), lines 402–453) | `Papers.arxiv_2301_02144.{twoLayerGraph, twoLayerGraph_adj_castAdd_natAdd, gbfGraph_proposedZCZGBF_eq_twoLayerGraph, two_pow_card_upperLayer_eq_zcz, two_pow_card_nonIsolatedUpperLayer_sub_one_eq_zccz, example1Partition, example1F, example1H, example1BaseGBF, proposedZCZGBF_example1_eq, example1ZCZSet0, example1ZCZSet1, isZCZSequenceSet_example1ZCZSet0, isZCZSequenceSet_example1ZCZSet1, isBinaryOptimalZCZParams_example1, isMultipleZCZSequenceSet_example1, isZCZSequenceSet_example1Union, isBinaryNearOptimalZCZParams_example1Union}` | Proves exact graph equality `gbfGraph (proposedZCZGBF P f h t₁ t₂) = twoLayerGraph P (gbfGraph f) (gbfGraph h)` and verifies the $(8, 16, 256)$-ZCZ sets $\boldsymbol{\mathscr{Z}}^0, \boldsymbol{\mathscr{Z}}^1$ with inter-set ZCCZ $7$ and their near-optimal $(16, 7, 256)$-ZCZ union. |
