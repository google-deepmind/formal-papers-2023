# Sweet Division Problems: From Chocolate Bars to Honeycomb Strips and Back (`arxiv-2304.12121`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of Tomislav Došlić and Luka Podrug, *Sweet division problems: from chocolate bars to honeycomb strips and back* (`arXiv:2304.12121v1`), in Lean 4 (`v4.36.0`). Every formalizable definition, construction, recurrence, generating function, asymptotic limit, and transfer-matrix identity in the compiled source (`main.tex`) is proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) using shared graph-composition and singularity-transfer carriers.

## Formalization Notes

Discrepancies identified between the compiled LaTeX source (`main.tex`, `arXiv:2304.12121v1`) and the verified formalization. Each entry below concerns a compiled mathematical statement that does not hold as stated under the paper's standing conventions and is paired with a compiling counterexample in [`Papers/arxiv-2304.12121/ErrataCounterexamples.lean`](Papers/arxiv_2304_12121/ErrataCounterexamples.lean) and the sharp amended statement in the main development.

1. **Lower index threshold in the Separated-End Honeycomb Recurrence (Theorem 6 at `main.tex:826–831`)**:
   - **Compiled source**: Theorem 6 states $s_k(n + 1) = s_{k - 1}(n) + 2 s_k(n) - s_k(n - 1)$ for all $n \ge 1$.
   - **Note**: For strips of length $0$ or $1$, there are no two rightmost hexagons to separate, so $s_k(0) = s_k(1) = 0$ for all $k$. At $n = 1, k = 2$, the left-hand side is $s_2(2) = 1$ whereas the right-hand side is $s_1(1) + 2 s_2(1) - s_2(0) = 0$ (`errata_sHex_recurrence_n1_k2`, `errata_sHex_recurrence_not_forall`).
   - **Formalization**: Formalized `sHex_recurrence` and `sHexTotal_recurrence` in [`Papers/arxiv-2304.12121/HoneycombStrips.lean`](Papers/arxiv_2304_12121/HoneycombStrips.lean) for `2 ≤ n` (while the auxiliary identity `sHex_aux_recurrence`, $s_k(n + 1) = d_{k - 1}(n) + s_k(n)$, holds for all `1 ≤ n`, and `dHex_recurrence` holds for all `1 ≤ n` under the paper's explicit convention $d_1(0) = 1$ at `main.tex:350`).

2. **Lower index thresholds for the Chocolate Bar Eliminated and Alternating Binomial Recurrences (Equations (2.1), (2.2), and Theorem 2 at `main.tex:291–294`, `main.tex:618–623`)**:
   - **Compiled source**: Theorem 2 (`main.tex:618–623`) states $\sum_{j=0}^{2k - 1} (-1)^j \binom{2k - 1}{j} r_k(n - j) = 0$ for all integers $n, k \ge 1$, and Equations (2.1), (2.2), and (3.1) are written without explicit lower bounds in $n$.
   - **Note**: At $n = 1, k = 1$ (with non-negative indices $1 - j \in \{1, 0\}$), $r_1(1) = 1$ while $r_1(0) = 0$, giving $\sum_{j=0}^1 (-1)^j \binom{1}{j} r_1(1 - j) = 1 \ne 0$ (`errata_rRect_binom_recurrence_k1_n1`, `errata_rRect_binom_recurrence_not_forall`). Likewise, eliminating $q_k(n)$ invokes Brown's recurrence at $n - 1 \ge 1$ (`n ≥ 2` for `rRect_recurrence` and `rRectTotal_recurrence`; at $n = 1$, $r(2) = 12 \ne 6 \cdot r(1) + r(0) = 13$), and applying the recurrence down to $n - (2k - 3) \ge 3$ requires `2 * k ≤ n`.
   - **Formalization**: Formalized in [`Papers/arxiv-2304.12121/ChocolateBars.lean`](Papers/arxiv_2304_12121/ChocolateBars.lean) with sharp lower bounds `2 ≤ n` in `rRect_recurrence` and `rRectTotal_recurrence`, `3 ≤ n` in `rRect_k_two_recurrence`, and `2 * k ≤ n` in `rRect_binom_recurrence`.

3. **Asymmetric cross-term in the Honeycomb Gluing Decomposition (`main.tex:1322`, `main.tex:1357`)**:
   - **Compiled source**: The gluing formula (`main.tex:1357`) states $d(n + m) = d(n) d(m) + 4 s(n) s(m) + t(n) t(m) + 2 s(n) t(m) + 2 s(n) t(m)$ for $n, m \ge 1$.
   - **Note**: The final cross-term repeats $2 s(n) t(m)$ instead of $2 t(n) s(m)$ (accounting for the case where the left strip has its last two hexagons together and the right strip has them separated). When $n \ne m$ the printed right-hand side is false; for example at $n = 2, m = 3$, $d(2 + 3) = 34$ whereas the printed expression evaluates to $32$ (`errata_dHexTotal_gluing_asymmetric_n2_m3`). Moreover, decomposing every division with $t(n) = d(n - 1)$ uses strips of length $n, m \ge 2$ (while the resulting Fibonacci identity $F_{2n + 2m - 1} = F_{2n - 1} F_{2m - 1} + F_{2n} F_{2m}$ holds for all $n, m \ge 1$).
   - **Formalization**: Formalized in `dHexTotal_gluing` (`2 ≤ n`, `2 ≤ m`, with symmetric cross-term `2 * sHexTotal n * tHexTotal m + 2 * tHexTotal n * sHexTotal m`) and `fib_two_mul_add_sub_one` (`1 ≤ n`, `1 ≤ m`) in [`Papers/arxiv-2304.12121/HoneycombStrips.lean`](Papers/arxiv_2304_12121/HoneycombStrips.lean).

4. **Binomial lower parameter for $k$-component compositions of $P_n^2$ (Theorem 13 at `main.tex:1379–1383`)**:
   - **Compiled source**: Theorem 13 (`main.tex:1380–1382`) states that the number of compositions of $P_n^2$ with $k$ components equals $\binom{n + k - 2}{n - 2}$.
   - **Note**: For $P_n^2$, the number of $k$-component compositions is $d_k(n) = \binom{n + k - 2}{n - k}$ (from Theorem 9 at `main.tex:1083`), not $\binom{n + k - 2}{n - 2}$. At $n = 3, k = 3$ the true count is $1$ whereas $\binom{4}{1} = 4$ (`errata_pathGraph_square_compositions_n3_k3`), and at $n = 4, k = 3$ the true count is $5$ whereas $\binom{5}{2} = 10$ (`errata_pathGraph_square_compositions_n4_k3`, `errata_pathGraph_square_compositions_not_forall`).
   - **Formalization**: Formalized in `card_compositionsExact_pathGraph_square` in [`Papers/arxiv-2304.12121/HoneycombStrips.lean`](Papers/arxiv_2304_12121/HoneycombStrips.lean) with `(n + k - 2).choose (n - k)`.

5. **Lower index threshold in the Honeycomb Alternating Binomial Recurrence (Theorem 10 at `main.tex:1100–1105`)**:
   - **Compiled source**: Theorem 10 states $\sum_{j=0}^{2k - 1} (-1)^j \binom{2k - 1}{j} d_k(n - j) = 0$ for all $n, k \ge 1$.
   - **Note**: Under the standing convention $d_1(0) = 1$, $d_k(0) = 0$ for $k \ne 1$, and $d_k(m) = 0$ for $m < 0$, the identity fails when $n < 2k - 1$. Specifically, at $n = 2, k = 2$, $d_2(2) = 1$ while $d_2(1) = d_2(0) = 0$, so $\sum_{j=0}^3 (-1)^j \binom{3}{j} d_2(2 - j) = 1 \ne 0$ (`errata_dHex_binom_recurrence_n2_k2`, `errata_dHex_binom_recurrence_not_forall`).
   - **Formalization**: Formalized `dHex_binom_recurrence` in [`Papers/arxiv-2304.12121/HoneycombStrips.lean`](Papers/arxiv_2304_12121/HoneycombStrips.lean) with the sharp threshold `2 * k - 1 ≤ n`.

## Source & Attribution

- **Title**: *Sweet division problems: from chocolate bars to honeycomb strips and back*
- **Author(s)**: Tomislav Došlić, Luka Podrug
- **Copyright**: Copyright © 2023 Tomislav Došlić, Luka Podrug (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.12121 (`arXiv:2304.12121v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Discrepancies & Repairs**: Boundary-index thresholds and minor typographical discrepancies in the compiled source are documented with compiling counterexamples and sharp amended statements in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2304_12121/`](Papers/arxiv_2304_12121/) — Root umbrella module re-exporting all seven sub-modules.
- [`Defs.lean`](Papers/arxiv_2304_12121/Defs.lean) — Inner dual graphs (`chocolateGraph` as `Combinatorics.Grid.rectGridGraph n 2` / `pathGraph n □ pathGraph 2`, `chocolateLinearGraph`, `honeycombGraph` as `(pathGraph n).square`), subgraph embedding into `honeycombGraph (2 * n)`, division counts (`rRect`, `qRect`, `tRect`, `rRectTotal`, `dHex`, `sHex`, `tHex`, `dHexTotal`), and base evaluations (Section 2).
- [`ChocolateBars.lean`](Papers/arxiv_2304_12121/ChocolateBars.lean) — Brown's coupled recurrence system (Theorem 1), eliminated recurrences (Equations (2.1)–(2.2)), Table 1 values, $r_2(n) = n(2n - 1)$, and the column alternating binomial recurrence (Theorem 2) (Sections 2–3).
- [`ChocolateDiagonals.lean`](Papers/arxiv_2304_12121/ChocolateDiagonals.lean) — Polynomiality of columns ($r_k(n)$ of degree $2k - 2$), explicit diagonals $k = 0, 1, 2$, and general near-top diagonal polynomiality ($r_{2n - k}(n)$ of degree $k$ with leading coefficient $3^k / k!$, Theorem 3) (Section 3).
- [`HoneycombStrips.lean`](Papers/arxiv_2304_12121/HoneycombStrips.lean) — Contraction $t_k(n) = d_k(n - 1)$, recurrences for $s_k(n)$ and $d_k(n)$ (Theorems 6–7), odd-indexed Fibonacci total counts $d(n) = F_{2n - 1}$ (Theorem 8), closed binomial formulas $d_k(n) = \binom{n + k - 2}{n - k}$ and $s_k(n) = \binom{n + k - 3}{n - k}$ (Theorem 9), column alternating binomial recurrence (Theorem 10), strip-gluing Fibonacci identity (Theorem 12), and $P_n^2$ graph compositions (Theorem 13) (Section 4).
- [`GeneratingAndAsymptotics.lean`](Papers/arxiv_2304_12121/GeneratingAndAsymptotics.lean) — Expected piece counts under the uniform equilibrium distribution, bivariate and univariate generating functions $F(x, y)$ and $G(x, y)$, Darboux's singularity transfer theorem (Theorem 4), and asymptotic expected part counts $\left(\frac{3}{2} - \sqrt{\frac{2}{5}}\right) n$ and $\frac{\sqrt{5}}{5} n$ (Theorems 5 & 11) (Sections 3 & 4.1).
- [`TransferMatrices.lean`](Papers/arxiv_2304_12121/TransferMatrices.lean) — Honeycomb transfer matrix $H(y)$, $\mathbb{Z}$-power and $\mathbb{N}$-power coefficient theorems matching Table 2 (Theorem 14), closed-form powers $H(y)^n$ (Lemma 1) and $H(1)^n$ (Lemma 2), and the rectangular transfer matrix $Q(y)$ (Section 5).
- [`ErrataCounterexamples.lean`](Papers/arxiv_2304_12121/ErrataCounterexamples.lean) — Small-length honeycomb evaluations ($n = 3, 4$), strict subgraph inclusion witness (`fig5_valid_hex_invalid_rect`), and explicit counterexamples witnessing each item in `## Formalization Notes`.
- [`PaperLib/Combinatorics/SimpleGraph/Composition.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/Composition.lean) — Reusable paper-independent theory of `SimpleGraph.IsComposition`, clique-boundary deletion, functoriality, and `pathGraph` compositions used by this formalization.
