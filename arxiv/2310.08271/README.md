# Variant Codes Based on A Special Polynomial Ring and Their Fast Computations (`arXiv:2310.08271v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Reference source: Leilei Yu, Yunghsiang S. Han, Jiasheng Yuan, Zhongpei Zhang, *"Variant Codes Based on A Special Polynomial Ring and Their Fast Computations"*, `arXiv:2310.08271v2` (`main_arxiv.tex`).

Both items below are proof-step discrepancies in Section V-A; neither affects the corresponding theorem statements (`\label{cons:2}` and `\label{cons:3}`), both of which are proved faithfully under all stated hypotheses in `Papers/arxiv_2310_08271/Constructions.lean`.

### 1. Boundary column in the proof of Construction 2 (`main_arxiv.tex:933`)

- **Compiled statement**: In the proof of Construction 2 (`\label{cons:2}`, `main_arxiv.tex:922-937`), where $h_0' = 0$ and $h_j = (1 + x^\tau) h_j'$ for $0 \le j < n = 2^{n_0}$, the proof states at line 933:
  > *"Since the degree of any $h_i'$ is less than $\lambda$, we have $\gcd(h_i^j, x^m+1) = (x^\tau+1) \cdot \gcd((h_i')^j, f_{p,1}^\tau(x)) = x^\tau+1$, where $1 \le i < r$ and $0 \le j < k < n$."*
- **Issue**: First, the notation defined at `main_arxiv.tex:915-919` assigns row $i$, column $j$ the entry $h_j^i$ (not $h_i^j$). Second, even after correcting the index swap to $h_j^i$, at the column $j = 0$ we have $h_0' = 0$ and thus $h_0^i = 0$ (for $1 \le i < r$), giving $\gcd(h_0^i, x^m + 1) = x^m + 1 \ne x^\tau + 1$. Under the literal expression $h_i^j$ at $j = 0$, $h_i^0 = 1$, giving $\gcd(h_i^0, x^m + 1) = 1 \ne x^\tau + 1$.
- **Lean counterexample**: Proved at $p = 5, \tau = 2, m = 10$ in [`Papers.arxiv_2310_08271.erratum_cons2_gcd_last_discrepancy`](Papers/arxiv_2310_08271/ExamplesAndErrata.lean), showing both $\gcd(\mathrm{auxToPoly}(h_0^1), x^{10} + 1) \ne x^2 + 1$ and $\gcd(\mathrm{auxToPoly}(h_1^0), x^{10} + 1) \ne x^2 + 1$.
- **Formalization**: For every $1 \le i < r$ and every nonzero column $0 < j < 2^{n_0}$, $\gcd(h_j^i, x^m + 1) = x^\tau + 1$ holds; whenever $0 \le j, k < 2^{n_0}$ are distinct, at least one of $j, k$ is nonzero (and when $j = 0$, $h_0^i + h_k^i = h_k^i$), so Condition `2')` of Theorem 2 holds (`sharp_cons2_gcd_nonzero` in `ExamplesAndErrata.lean`, used to prove `isMDSArrayCode_vetbrCode_vandermonde` in `Constructions.lean`).

### 2. Boundary column $j = n - 1$ or $k = n - 1$ in the proof of Construction 3 (`main_arxiv.tex:989-1000`)

- **Compiled statement**: In Construction 3 (`\label{cons:3}`, `main_arxiv.tex:950-1008`), $n = 2^{n_1} + 1$, $h_j = (h_j' + x^w)(1 + x^\tau)$ for $0 \le j < 2^{n_1}$, and $h_{n-1} = 0$. To show invertibility of the three generalized Vandermonde minors in `\label{eq:26--}` for $0 \le i < j < k < n$, the proof states at lines 989–1000:
  > *"According to generalized Vandermonde determinants, the determinants of the above three matrices are respectively (let $h_{n-1}' = 0$):*
  > - $h_i^3 + h_j^3 = (h_i + h_j)(1 + x^\tau)^2 \cdot ((h_i')^2 + h_i' h_j' + (h_j')^2 + (h_i' + h_j') x^w + x^{2w})$,
  > - $h_i + h_j + h_k = (1 + x^\tau)(h_i' + h_j' + h_k' + x^w)$,
  > - $h_i h_j + h_i h_k + h_j h_k = (1 + x^\tau)^2 (h_i' h_j' + h_i' h_k' + h_j' h_k' + x^{2w})$."
- **Issue**: Because $h_{n-1} = 0$ omits the $+ x^w(1 + x^\tau)$ shift rather than evaluating $(0 + x^w)(1 + x^\tau)$, setting $h_{n-1}' = 0$ in those three right-hand formulas does not equal the true left-hand values whenever the largest index equals $n - 1$ ($j = n - 1$ in the first identity, or $k = n - 1$ in the second and third). Specifically, for $0 \le i, j < 2^{n_1}$:
  - $h_i^3 + h_{n-1}^3 = (h_i' + x^w)^3 (1 + x^\tau)^3 = ((h_i')^3 + (h_i')^2 x^w + h_i' x^{2w} + x^{3w})(1 + x^\tau)^3$, whereas substituting $h_{n-1}' = 0$ yields $(h_i' + x^w)(1 + x^\tau)^3 ((h_i')^2 + h_i' x^w + x^{2w}) = ((h_i')^3 + x^{3w})(1 + x^\tau)^3$, differing by $h_i' x^w (h_i' + x^w)(1 + x^\tau)^3$;
  - $h_i + h_j + h_{n-1} = (1 + x^\tau)(h_i' + h_j')$, rather than $(1 + x^\tau)(h_i' + h_j' + x^w)$;
  - $h_i h_j + h_i h_{n-1} + h_j h_{n-1} = (1 + x^\tau)^2 (h_i' + x^w)(h_j' + x^w)$, rather than $(1 + x^\tau)^2 (h_i' h_j' + x^{2w})$.
- **Lean counterexamples**: Disproved at the valid parameter instance $p = 5, \tau = 1, n_1 = 1, w = 1$ (with $i = 1, j = 2$ for the first identity and $(i, j, k) = (0, 1, 2)$ for the second and third) both in $\mathbb{R} = \mathbb{F}_2[x]/\langle x^5 + 1\rangle$ and in $\mathbb{R}_{5,1}$ in `erratum_cons3_cube_discrepancy`, `erratum_cons3_sum_discrepancy`, and `erratum_cons3_pairSum_discrepancy` (`ExamplesAndErrata.lean`).
- **Formalization**: The exact boundary identities for $j = n - 1$ and $k = n - 1$ are proved in `sharp_cons3_cube_last`, `sharp_cons3_sum_last`, and `sharp_cons3_pairSum_last` (`ExamplesAndErrata.lean`), and the full case split establishing invertibility of all minors in `\label{cons:3}` is proved in `isUnit_esip4_quad_sum`, `isUnit_esip4_triple_sum`, `isUnit_esip4_pair_prod_sum`, and `isMDSRingCode_vandermondeESIP4` (`Constructions.lean`).

## Source & Attribution

- **Title**: *Variant Codes Based on A Special Polynomial Ring and Their Fast Computations*
- **Author(s)**: Leilei Yu, Yunghsiang S. Han, Jiasheng Yuan, Zhongpei Zhang
- **Copyright**: Copyright © 2023 Leilei Yu, Yunghsiang S. Han, Jiasheng Yuan, Zhongpei Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.08271 (`arXiv:2310.08271v2`); DOI: https://doi.org/10.1109/TCOMM.2024.3383849; arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Summary & Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of the mathematical definitions, lemmas, theorems, constructions, fast syndrome algorithms, and asymptotic XOR complexity proofs in `main_arxiv.tex` (`arXiv:2310.08271v2`).

All declarations live in `namespace Papers.arxiv_2310_08271`, build upon shared upstream carriers (`TauCeti.LinearArrayCode`, `TauCeti.IsMDSArrayCode`, `TauCeti.BinaryCyclicRing`, `TauCeti.circLift`, `Nat.popcount`, `Finset.equivBitIndices`, `Matrix.vandermonde`), and depend **only on standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms or external megatheorems.

### Boundaries of Formalized Content

- **Mathematical results**: Every compiled definition (Definitions 1–4), lemma (Lemmas 1–5), theorem (Theorems 1–4), explicit construction (Constructions 1–3 and the `r = 3` V-ESIP case), Remarks 1–4, fast syndrome correctness (`vetbrFastSyndrome_eq_vetbrSyndrome`, `vesip4FastSyndrome_eq_vesip4Syndrome`), and asymptotic XOR complexity limits (`vetbr_asymptotic_xor_tendsto`, `vesip4_asymptotic_xor_tendsto`) is formalized and proved under standard Lean axioms.
- **Figures & empirical evaluations**: Figures 1–2 (`fig:0`, `fig:1`, files `BR.eps`, `gRDP.eps`) are illustrative schematic diagrams of the classical Blaum–Roth and generalized RDP layouts, while Figures 3–4 (`fig:3`, `fig:4`, files `127.eps`, `251.eps`) and Section V-C plot/tabulate empirical XOR counts for concrete code parameters alongside asymptotic comparisons; these empirical figures are outside the deductive theorem inventory.
- **Proof-step formalization notes**: Two localized proof-step claims in `arXiv:2310.08271v2` (`main_arxiv.tex:933` in Construction 2's proof and `main_arxiv.tex:989-1000` in Construction 3's proof) fail at boundary columns (`j = 0`, respectively `j = n - 1` or `k = n - 1`), while both theorem statements remain mathematically true and are proved via the amended case analyses. See `## Formalization Notes`.

## Module Map

| Module | Contents | Source (`main_arxiv.tex`) |
| --- | --- | --- |
| [`Papers/arxiv_2310_08271/`](Papers/arxiv_2310_08271/) | Umbrella `public import` module | Sections I–VI |
| [`Defs.lean`](Papers/arxiv_2310_08271/Defs.lean) | `allOneStepPoly`, `BasePolyRing`, `modBaseRingHom`, `truncCirculant`, `blockTruncCirculant`, classical BR/IP/SIP/gRDP codes, Definitions 1–4 (`etbrCode`, `esipCode`, `vetbrCode`, `vesipCode`), MDS equivalences, `binarySubsetPoly`, Vandermonde matrices | Sections II–III, V |
| [`GeneralizedRDP.lean`](Papers/arxiv_2310_08271/GeneralizedRDP.lean) | BR MDS property, Remarks 1–2, Lemma 1 (`lemma:01`), shortened IP ↔ ESIP MDS equivalence | Section II.A–C, Lemma 1 |
| [`SquareBlockRank.lean`](Papers/arxiv_2310_08271/SquareBlockRank.lean) | Lemma 2 (`lemma:3`), Remark 3 (`re:3`), Table I (`rowBlockFull`, `rowBlockTrunc`), Lemma 3 (`lemma:4.1`), Lemma 4 (`le:4`) | Section IV.A |
| [`ReedMullerTransform.lean`](Papers/arxiv_2310_08271/ReedMullerTransform.lean) | Reversed-polynomial circulant bridge (`eq:25`), `reedMullerMatrix`, explicit `rmCoeffPoly`, Lemma 5 (`eq:28`), 2-term support theorem | Section V.B.1 |
| [`MDSConditions.lean`](Papers/arxiv_2310_08271/MDSConditions.lean) | Theorem 2 (`theorem:02`), Theorem 3 (`theorem:2`), Remark 4 & Theorem 1 (`theorem:01`), Theorem 4 (`theorem:3`) | Sections II.C, IV.B |
| [`FastSyndrome.lean`](Papers/arxiv_2310_08271/FastSyndrome.lean) | Fast syndrome computation for Constructions 2 & 3 (`vetbrFastSyndrome`, `vesip4FastSyndrome`), operation bounds, asymptotic `⌊lg r⌋ + 1` XOR limits | Section V.B |
| [`MinIrredFactors.lean`](Papers/arxiv_2310_08271/MinIrredFactors.lean) | Minimum irreducible factor degree `minIrredDeg` (`λ`), primitive-root bound, unit criteria below `λ`, commutative-ring Cauchy determinant (`det_cauchyRingMatrix`) | Section V.A |
| [`CauchyConstruction.lean`](Papers/arxiv_2310_08271/CauchyConstruction.lean) | Tail-identity minor reduction (`isUnit_det_appendTailIdentity_submatrix`) and Construction 1 (`cons:1`, Cauchy V-ESIP MDS) | Section V.A |
| [`Constructions.lean`](Papers/arxiv_2310_08271/Constructions.lean) | Construction 2 (`cons:2`, Vandermonde V-ETBR MDS + `r = 3` V-ESIP MDS), Construction 3 (`cons:3`, systematic `r = 4` V-ESIP MDS), systematic encoding equivalence | Section V.A |
| [`ExamplesAndErrata.lean`](Papers/arxiv_2310_08271/ExamplesAndErrata.lean) | Counterexamples and adjusted formulations for `main_arxiv.tex:933, 989-1000` and concrete joint non-vacuity witnesses at `p = 5` | Sections V.A–B |
