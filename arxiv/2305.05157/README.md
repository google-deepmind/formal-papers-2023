# A Generalized Covering Algorithm for Chained Codes (`arXiv:2305.05157v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ben Langton and Netanel Raviv, *A Generalized Covering Algorithm for Chained Codes* (`arXiv:2305.05157v1`).

## Source & Attribution

- **Title**: *A Generalized Covering Algorithm for Chained Codes*
- **Author(s)**: Ben Langton, Netanel Raviv
- **Copyright**: Copyright © 2023 Ben Langton, Netanel Raviv (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.05157 (`arXiv:2305.05157v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results in Sections 1–4 and Appendix A of `arXiv:2305.05157v1` (23 core definitions, lemmas, theorems, and algorithms plus Remark 1 and Example 1 in `conference_101719.tex`) are formalized in `namespace Papers.arxiv_2305_05157` and verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms or unproved postulates.

- **Non-theorem computational figures**: Appendix B (Experimental results) presents nine numerical comparison plots (`figure1.png`, `download2.png`–`download10.png`) comparing $\mu_t$ against bounds from Elimelech and Schwartz (2022) without mathematical theorem statements; those empirical figures are outside the formalization scope.
- **Source discrepancies & repairs**: Two mathematical discrepancies in the compiled preprint (`Algorithm 1` / `Theorem 7` output sign over non-binary fields, and `Theorem 11` omitted Newton scalar multipliers in the block recurrence for $q \ge 3$) are documented with compiling counterexamples and repaired formulations in [Formalization Notes](#formalization-notes).

## Canonical Upstream Carriers

The formalization builds directly on `Mathlib`, `TauCeti`, and `PaperLib` carriers:

- `TauCeti.LinearCode`, `TauCeti.reindex`, `TauCeti.puncture`, `TauCeti.shorten`
- `Matrix.generatedBy`, `Matrix.checkedBy`, `TauCeti.LinearCode.IsGeneratorMatrix`, `TauCeti.LinearCode.IsParityCheckMatrix`
- `TauCeti.coveringRadius`, `TauCeti.subcodeSupport`, `TauCeti.generalizedHammingWeight`
- `TauCeti.reedMullerCode`, `TauCeti.reducedExponentsLE`, `TauCeti.monomialFun`, `TauCeti.reedMullerCodeBasis`, `TauCeti.rmSplit₀`, `TauCeti.rmSplit₁`

## Module Map

| Module | Contents | Source Location (`conference_101719.tex`) |
| :--- | :--- | :--- |
| [`Papers/arxiv_2305_05157/`](Papers/arxiv_2305_05157/) | Public umbrella exporting all modules | Full paper |
| [`GeneralizedCovering.lean`](Papers/arxiv_2305_05157/GeneralizedCovering.lean) | Generalized covering radius $R_t(C)$, $R_t(C) = R_1(C_t)$, monotonicity, subadditivity, $R_1 = 1$ corollary | Sec. 2.1 (Defs. 1–2, Thms. 1–2) |
| [`ChainedCode.lean`](Papers/arxiv_2305_05157/ChainedCode.lean) | Chain condition, chained generator matrix, coordinate-permutation existence | Sec. 2.2 (Defs. 4–5, Rem. 1) |
| [`ChainedBound.lean`](Papers/arxiv_2305_05157/ChainedBound.lean) | Puncture–shorten additivity and Janwa–Lal bound | Sec. 2.2 (Lem. 1, Thm. 3) |
| [`GeneralizedChainedBound.lean`](Papers/arxiv_2305_05157/GeneralizedChainedBound.lean) | Parity-check GHW formula, $d_r(C_t) = d_r(C)$, main bound $R_t(C) \le \mu_t(C)$ | Sec. 3.1 (Def. 7, Lem. 2, Thm. 6) |
| [`CoveringAlgorithm.lean`](Papers/arxiv_2305_05157/CoveringAlgorithm.lean) | Repaired Algorithm 1, covering proof, $\mathbb{F}_3$ sign counterexample, runtime $O(ntk \log^2 q)$, Appendix A on $\mathrm{RM}_2(1,3)$ | Sec. 3.2–3.3, App. A (Alg. 1, Thms. 7–8) |
| [`ReedMullerBlock.lean`](Papers/arxiv_2305_05157/ReedMullerBlock.lean) | $q$-ary RM block generator matrix, Newton block row reduction, recursive $\Gamma(G_{r,m})$, $\mathbb{F}_3$ multiplier counterexample | Sec. 4.1 (Thms. 9–10) |
| [`ReedMullerGHW.lean`](Papers/arxiv_2305_05157/ReedMullerGHW.lean) | Radix coordinate order and cumulative prefix support of $\Gamma(G_{r,m})$ | Sec. 4.1 (Thm. 11 setup) |
| [`ReedMullerFootprint.lean`](Papers/arxiv_2305_05157/ReedMullerFootprint.lean) | Heijnen–Pellikaan graded-lexicographic monomial footprint bound | Sec. 4.1 (Thm. 11 footprint) |
| [`ReedMullerCompression.lean`](Papers/arxiv_2305_05157/ReedMullerCompression.lean) | Radix downsets, 1D/2D compression operators | Sec. 4.1 (Thm. 11 compression) |
| [`ReedMullerDownset.lean`](Papers/arxiv_2305_05157/ReedMullerDownset.lean) | Clements–Lindström radix downset compression theorem | Sec. 4.1 (Thm. 11 downset bound) |
| [`ReedMullerChained.lean`](Papers/arxiv_2305_05157/ReedMullerChained.lean) | Proof that $\Gamma(G_{r,m})$ is chained and $\mathrm{RM}_q(r, m)$ satisfies the chain condition | Sec. 4.1 (Thm. 11) |
| [`BinaryReedMullerGHW.lean`](Papers/arxiv_2305_05157/BinaryReedMullerGHW.lean) | Binary $(u, u+v)$ characterization, dimension $\rho(r, m)$, canonical representation, Example 1, Wei's GHW formula | Sec. 2.2 (Thms. 4–5, Ex. 1) |
| [`ElimelechModification.lean`](Papers/arxiv_2305_05157/ElimelechModification.lean) | Elimelech–Schwartz `COVER`, modified `COVER'` with Algorithm 1 base case, covering bound, runtime bounds | Sec. 4.2 (Thms. 12–13) |

## Formalization Notes

This file documents mathematical discrepancies identified between the compiled preprint `conference_101719.tex` (`arXiv:2305.05157v1`) and the formalized results in `Papers/arxiv-2305.05157/`.

### 1. Output Sign in Algorithm 1 and Theorem 7

- **Compiled location**: `conference_101719.tex` (`arXiv:2305.05157v1`), Section 3.2, Algorithm 1 (line 552) and Theorem 7 proof (lines 566–579).
- **Discrepancy**: After initializing $u \gets u_0 = \sum_{s=1}^t b_s v_s$ and subtracting multiples $u \gets u - a_i r_i$ across rows $r_i$ of $\Gamma$, line 11 of Algorithm 1 (line 552) decomposes $u - u_0 = \sum_{s=1}^t b_s \ell_s$, giving $\ell_s = -\sum_{i=1}^k a_{i,s} r_i$. In characteristic $2$ ($q = 2^m$), $-1 = +1$ so $\ell_s$ and $-\ell_s$ agree; over odd characteristic (or general $q \ge 3$), however, the residual computed in the loop is $u_0 - \sum_{i=1}^k a_i r_i = u_0 - \sum_{s=1}^t b_s (-\ell_s)$, whereas Theorem 7's proof (lines 575–578) equates $d_H(u_0, -\sum_{i=1}^k a_i r_i)$ with $d_H(u_0, \sum_{s=1}^t b_s \ell_s) = w_H(\sum_{s=1}^t b_s(v_s - \ell_s))$ instead of $w_H(\sum_{s=1}^t b_s(v_s + \ell_s))$.
- **Counterexample (`CoveringAlgorithm.lean`)**: `Papers.arxiv_2305_05157.paperSignBugAlg_not_covering_f3` instantiates $F = \mathrm{ZMod}\, 3$, $n = k = t = 1$, $C = \top \le (\mathrm{Fin}\, 1 \to \mathrm{ZMod}\, 3)$, $\Gamma = [1]$, and $v_0 = (1)$. We prove that $\Gamma$ satisfies `IsChainedGeneratorMatrix C Γ` and `ghwCoveringBound 3 1 C = 0`, yet `paperSignBugAlg C Γ b v` returns $\ell_0 = (2)$ whose error support $\{j \mid v_0(j) - \ell_0(j) \ne 0\}$ has cardinality $1 > 0$.
- **Repaired formalization**: `Papers.arxiv_2305_05157.chainedCoveringAlg` decomposes $u_0 - u_{\mathrm{end}} = \sum_{s=0}^{t-1} b_s \ell_s$, matching the commented draft identity in the source and restoring Theorem 7 unconditionally for every finite field (`chainedCoveringAlg_mem`, `chainedCoveringAlg_support_card_le`).

### 2. Omitted Newton Scalar Multipliers in Theorem 11 for $q \ge 3$

- **Compiled location**: `conference_101719.tex` (`arXiv:2305.05157v1`), Section 4.1, Theorem 11 (lines 692–700).
- **Discrepancy**: Theorem 11 writes the recursive block lower-triangular matrix $\Gamma(G_{r,m})$ with unscaled sub-blocks $\Gamma(G_{r-d, m-1})$ across all nonzero entries in block row $d$ and block column $c \le q - 1 - d$. By contrast, the preceding row-reduction result (Theorem 10, Section 4.1, lines 644–659) performs upper-triangular row reduction on the Vandermonde evaluation blocks and leaves the $(d, c)$-block equal to $P_d(\alpha_c) G_{r-d, m-1}$, where $P_d(X) = \prod_{j=0}^{d-1} (X - \alpha_{q-1-j})$ is the degree-$d$ Newton polynomial vanishing at the rightmost $d$ field elements. For $q = 2$, $P_d(1) = 1$ for $d \in \{0, 1\}$, so no scalars appear; for $q \ge 3$, $P_d(\alpha_c)$ varies nontrivially across $0 \le c \le q - 1 - d$, and omitting those multipliers in Theorem 11 produces rows outside $\mathrm{RM}_q(r, m)$.
- **Counterexample (`ReedMullerBlock.lean`)**: `Papers.arxiv_2305_05157.rmq_unscaled_not_mem_f3` proves over $F = \mathrm{ZMod}\, 3$ with $r = 1$ and $m = 1$ ($n = 3, k = 2$) that the unscaled top block row $(1, 1, 0)$ (placing $\Gamma(G_{0,0}) = [1]$ in the first two columns and $0$ in the third) does not belong to `TauCeti.reindex (reedMullerCode (ZMod 3) 1 1) e` for *any* coordinate equivalence `e : Fin 3 ≃ (Fin 1 → ZMod 3)`.
- **Repaired formalization**: `Papers.arxiv_2305_05157.rmChainedGeneratorMatrix` weights block $(d, c)$ ($c \le q - 1 - d$) by $P_d(\alpha_c)$, proving row-span equality with $\mathrm{RM}_q(r, m)$ (`generatedBy_rmChainedGeneratorMatrix_eq_reedMullerCode` in `ReedMullerBlock.lean`) and the full chained generator matrix property for every finite field (`isChainedGeneratorMatrix_rmChainedGeneratorMatrix` in `ReedMullerChained.lean`).
