# Formalization of `arXiv:2302.07757`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On the diameter and zero forcing number of some graph classes in the Johnson, Grassmann and Hamming association scheme*
- **Author(s)**: Aida Abiad, Robin Simoens, Sjanne Zeijlemaker
- **Copyright**: Copyright © 2023 Aida Abiad, Robin Simoens, Sjanne Zeijlemaker (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.07757 (`arXiv:2302.07757v2`); arXiv math.CO (2023, submitted 2023-02-15)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete, `sorry`-free Lean 4 (`v4.36.0`, `module` system) formalization of every definition, lemma, proposition, theorem, and corollary in `main.tex`, strictly inside `namespace Papers.arxiv_2302_07757` and built on canonical carriers from `Mathlib` and `PaperLib`:

- **Canonical carriers**: `SimpleGraph.kneserGraph`, `SimpleGraph.johnsonGraph`, `SimpleGraph.grassmannGraph`, `SimpleGraph.uniformHammingGraph`, `SimpleGraph.zeroForcingNumber`, `SimpleGraph.grundyDominationNumber`, `SimpleGraph.zGrundyDominationNumber`, `SimpleGraph.maxNullity`, `qBinom`, and `Submodule.card_le_choose_add_of_isSkewBollobasSystem`.
- **Upstream realization of Lemma 1**: The maximum-nullity lower bound $M^{\mathbb{F}}(G) \le Z(G)$ is proved upstream in `PaperLib.Combinatorics.LeakyForcing.NullityBound` as `SimpleGraph.maxNullity_le_zeroForcingNumber`.
- **Boundary repairs & errata**: Exact hypotheses required in boundary cases of Lemmas 7 & 13, Corollary 5, Proposition 6, Theorem 8 & Corollary 9, Theorem 12, and Lemma 16 are documented with explicit counterexample theorems in [Formalization Notes](#formalization-notes).
- **Non-theorem remarks**: The unnumbered computational discussion following Theorem 12 (`(n, k, t) ∈ {(9,4,1), (11,5,1), (13,6,1)}`, `main.tex` lines 583–584) and the small non-minimality example for $J_{2,\{1\}}(4,2)$ following Corollary 15 (`main.tex` lines 621–623) are commentary rather than formal theorems.

## Module Map

| File | Scope |
| --- | --- |
| [`Papers/arxiv_2302_07757/`](Papers/arxiv_2302_07757/) | Root re-export module for all 12 paper modules |
| [`Defs.lean`](Papers/arxiv_2302_07757/Defs.lean) | `genJohnsonGraph`, `genGrassmannGraph`, specializations to `kneserGraph`/`johnsonGraph`/`grassmannGraph`, `IsTotalZeroForcingSet`, `totalZeroForcingNumber`, `IsConnectedZeroForcingSet`, `connectedZeroForcingNumber`, and $Z \le Z_t \le Z_c$ |
| [`Preliminaries.lean`](Papers/arxiv_2302_07757/Preliminaries.lean) | Lemma 2 (`lem:grundy`), Lemma 7 (`lem:bollobas`), Lemma 13 (`lem:bollobassubspace`), errata witnesses, and shared forcing/connectivity lemmas |
| [`GrassmannDiameter.lean`](Papers/arxiv_2302_07757/GrassmannDiameter.lean) | Lemma 3 (`lemma:sparse`), Theorem 4 (`thm:diamgrassmann`), Corollary 5 (`cor:diamgrassmann`), Proposition 6 (`thm:girthgrassmann`), duality isomorphism, and errata counterexamples |
| [`JohnsonConnectivity.lean`](Papers/arxiv_2302_07757/JohnsonConnectivity.lean) | White set construction, zero forcing, degree $\ge 2$, and induced black-set connectivity for `genJohnsonGraph` (`th:genJohnson`) |
| [`JohnsonZeroForcing.lean`](Papers/arxiv_2302_07757/JohnsonZeroForcing.lean) | Theorem 8 (`th:genJohnson`), Corollary 9 (`J(n,k)`), and `(2,1,{0})`, `(4,2,{0})` boundary witnesses |
| [`KneserWhiteSets.lean`](Papers/arxiv_2302_07757/KneserWhiteSets.lean) | Shared white-set (`whiteOne`, `whiteTwo`), pivot (`pivotOne`, `pivotTwo`), avoidance, and swap combinatorics |
| [`KneserZeroForcing.lean`](Papers/arxiv_2302_07757/KneserZeroForcing.lean) | Theorem 10 (`th:genKneserLower`) and Theorem 11 (`th:genKneserUpper`) |
| [`KneserEdgeCase.lean`](Papers/arxiv_2302_07757/KneserEdgeCase.lean) | Theorem 12 (`th:genKneserEdgeCase`) for $n = 3k - 2t$ ($t + 3 \le k$) and the `K(6, 2)` counterexample |
| [`GrassmannZeroForcingCoord.lean`](Papers/arxiv_2302_07757/GrassmannZeroForcingCoord.lean) | Coordinate subspaces, white/black sets, forcing proof, and coordinate-subspace reachability for `genGrassmannGraph` |
| [`GrassmannZeroForcing.lean`](Papers/arxiv_2302_07757/GrassmannZeroForcing.lean) | Theorem 14 (`th:qKneserLower`) and Corollary 15 (`th:qKneserUpper`) |
| [`HammingUpper.lean`](Papers/arxiv_2302_07757/HammingUpper.lean) | Lemma 16 (`lem:evenTerms`), literal-sum erratum, `coreSet`, and inductive upper bound $Z(H(n, q)) \le \frac{1}{2}(q^n + (q - 2)^n)$ |
| [`HammingZeroForcing.lean`](Papers/arxiv_2302_07757/HammingZeroForcing.lean) | Parity-split nullity lower bound over $\mathbb{F}_2$ and Theorem 17 (`th:hamupper`) on `SimpleGraph.uniformHammingGraph` |

## Theorem Correspondence

| Paper Location | Formalized Declaration(s) | Module / Source |
| --- | --- | --- |
| Sec. 2: $J_S(n,k)$, $J_{q,S}(n,k)$, $Z_t(G)$, $Z_c(G)$, $Z \le Z_t \le Z_c$ | `genJohnsonGraph`, `genGrassmannGraph`, `IsTotalZeroForcingSet`, `totalZeroForcingNumber`, `IsConnectedZeroForcingSet`, `connectedZeroForcingNumber`, `zeroForcingNumber_le_totalZeroForcingNumber`, `totalZeroForcingNumber_le_connectedZeroForcingNumber` | [`Defs.lean`](Papers/arxiv_2302_07757/Defs.lean) |
| Sec. 2: $H(n,q)$, $M^{\mathbb{F}}(G)$, $Z(G)$, $\gamma_{\mathrm{gr}}$, $\gamma_{\mathrm{gr}}^Z$ | `SimpleGraph.uniformHammingGraph`, `SimpleGraph.maxNullity`, `SimpleGraph.zeroForcingNumber`, `SimpleGraph.grundyDominationNumber`, `SimpleGraph.zGrundyDominationNumber` | Upstream `PaperLib` |
| Lemma 1 (, L310–313) | `SimpleGraph.maxNullity_le_zeroForcingNumber` | Upstream `PaperLib.Combinatorics.LeakyForcing.NullityBound` |
| Lemma 2 (, L323–329) | `grundy_bounds_zeroForcingNumber` | [`Preliminaries.lean`](Papers/arxiv_2302_07757/Preliminaries.lean) |
| Lemma 3 (, L342–355) | `exists_subspace_disjoint_of_card_le` | [`GrassmannDiameter.lean`](Papers/arxiv_2302_07757/GrassmannDiameter.lean) |
| Theorem 4 (, L359–446) | `diam_genGrassmannGraph` | [`GrassmannDiameter.lean`](Papers/arxiv_2302_07757/GrassmannDiameter.lean) |
| Corollary 5 (, L450–461) | `genGrassmannGraphDualIso`, `diam_genGrassmannGraph_general`, `diam_genGrassmannGraph_errata_complete`, `diam_genGrassmannGraph_errata_shift` | [`GrassmannDiameter.lean`](Papers/arxiv_2302_07757/GrassmannDiameter.lean) |
| Proposition 6 (, L465–470) | `girth_genGrassmannGraph`, `girth_genGrassmannGraph_errata_acyclic` | [`GrassmannDiameter.lean`](Papers/arxiv_2302_07757/GrassmannDiameter.lean) |
| Lemma 7 (, L485–493) | `skew_bollobas_finset`, `skew_bollobas_finset_errata_m_one` | [`Preliminaries.lean`](Papers/arxiv_2302_07757/Preliminaries.lean) |
| Theorem 8 (, L496–514) | `zeroForcing_genJohnsonGraph`, `zeroForcing_johnsonGraph_two_one`, `zeroForcing_genJohnsonGraph_errata_kneser` | [`JohnsonZeroForcing.lean`](Papers/arxiv_2302_07757/JohnsonZeroForcing.lean) |
| Corollary 9 (L518–520) | `zeroForcing_johnsonGraph` | [`JohnsonZeroForcing.lean`](Papers/arxiv_2302_07757/JohnsonZeroForcing.lean) |
| Theorem 10 (, L524–531) | `zeroForcing_genKneserGraph_ge` | [`KneserZeroForcing.lean`](Papers/arxiv_2302_07757/KneserZeroForcing.lean) |
| Theorem 11 (, L535–559) | `zeroForcing_genKneserGraph_le` | [`KneserZeroForcing.lean`](Papers/arxiv_2302_07757/KneserZeroForcing.lean) |
| Theorem 12 (, L563–581) | `zeroForcing_genKneserGraph_edgeCase`, `zeroForcing_genKneserGraph_edgeCase_errata` | [`KneserEdgeCase.lean`](Papers/arxiv_2302_07757/KneserEdgeCase.lean) |
| Lemma 13 (, L591–599) | `skew_bollobas_submodule`, `skew_bollobas_submodule_errata_m_one` | [`Preliminaries.lean`](Papers/arxiv_2302_07757/Preliminaries.lean) |
| Theorem 14 (, L603–610) | `zeroForcing_genGrassmannGraph_ge` | [`GrassmannZeroForcing.lean`](Papers/arxiv_2302_07757/GrassmannZeroForcing.lean) |
| Corollary 15 (, L614–619) | `zeroForcing_genGrassmannGraph_le` | [`GrassmannZeroForcing.lean`](Papers/arxiv_2302_07757/GrassmannZeroForcing.lean) |
| Lemma 16 (, L633–637) | `sum_even_choose_mul_pow_eq`, `sum_even_choose_mul_pow_div_two`, `sum_even_choose_two_mul_errata` | [`HammingUpper.lean`](Papers/arxiv_2302_07757/HammingUpper.lean) |
| Theorem 17 (, L639–875) | `zeroForcingNumber_hammingGraph_le` ([`HammingUpper.lean`](Papers/arxiv_2302_07757/HammingUpper.lean)), `zeroForcingNumber_hammingGraph_ge`, `zeroForcingNumber_hammingGraph` | [`HammingZeroForcing.lean`](Papers/arxiv_2302_07757/HammingZeroForcing.lean) |

## Formalization Notes

All locations refer to `main.tex` (`arXiv:2302.07757`, dated 2023-02-15).

1. **Lemmas 7 and 13 (, lines 485–493; , lines 591–599): missing hypothesis $t \le \min(r, s)$.**
   - *Issue*: Both lemmas state $t \ge 0$ without requiring $t \le r$ and $t \le s$. When $m = 1$, $r = 2$, $s = 0$, and $t = 1$, the off-diagonal condition $|X_i \cap Y_j| \ge t + 1$ (resp. $\dim(U_i \cap W_j) \ge t + 1$) holds vacuously and the diagonal condition $|X_0 \cap Y_0| \le 1$ (resp. $\dim(U_0 \cap W_0) \le 1$) holds, while $\binom{r + s - 2t}{r - t} = \binom{0}{1} = 0 < 1 = m$.
   - *Counterexample witnesses*: `skew_bollobas_finset_errata_m_one` and `skew_bollobas_submodule_errata_m_one` in [`Preliminaries.lean`](Papers/arxiv_2302_07757/Preliminaries.lean).
   - *Repaired statements*: `skew_bollobas_finset` and `skew_bollobas_submodule` include explicit hypotheses `t ≤ r` and `t ≤ s`, which always hold in the paper's applications of both lemmas.

2. **Corollary 5 (, lines 450–461): missing interval hypotheses for $n < 2k$ and floor/ceiling typo in proof.**
   - *Issue*: For $n < 2k$, the duality isomorphism maps $J_{q,S}(n, k)$ to $J_{q,S'}(n, n - k)$ with $S' = \{x + n - 2k \mid x \in S,\; x \ge 2k - n\}$. The reduction to Theorem 4 requires $S \subseteq [2k - n, k - 1]$ and $S \neq [2k - n, k - 1]$ so that $S'$ is a nonempty proper subset of $\{0, \dots, n - k - 1\}$. Without these conditions, $J_{2,\{0,2\}}(4, 3)$ is a complete graph of diameter $1 \neq 2$ (dual adjacency set $\{0\} = \{0, \dots, 0\}$), and $J_{2,\{1,2\}}(6, 4)$ has dual graph $K_2(6, 2)$ of diameter $2$, whereas $\lceil \min(4, 6 - 4)/(4 - 1) \rceil = \lceil 2/3 \rceil = 1$. Additionally, line 459 of the proof writes $\lfloor \cdot \rfloor$ twice where $\lceil \cdot \rceil$ is intended.
   - *Counterexample witnesses*: `diam_genGrassmannGraph_errata_complete` and `diam_genGrassmannGraph_errata_shift` in [`GrassmannDiameter.lean`](Papers/arxiv_2302_07757/GrassmannDiameter.lean).
   - *Repaired statement*: `diam_genGrassmannGraph_general` includes `n < 2 * k → S ⊆ Finset.Icc (2 * k - n) (k - 1) ∧ S ≠ Finset.Icc (2 * k - n) (k - 1)`.

3. **Proposition 6 (, lines 465–470): missing connectivity bound $n \ge 2k - \max(S)$.**
   - *Issue*: Proposition 6 states that every $J_{q,S}(n, k)$ with $S \neq \emptyset$ has girth $3$. If $n < 2k - \max(S)$, every two distinct $k$-subspaces of $\mathbb{F}_q^n$ intersect in dimension at least $2k - n > \max(S)$, so $J_{q,S}(n, k)$ is edgeless and has girth $0 \neq 3$ (for example, $J_{2,\{0\}}(3, 2)$).
   - *Counterexample witness*: `girth_genGrassmannGraph_errata_acyclic` in [`GrassmannDiameter.lean`](Papers/arxiv_2302_07757/GrassmannDiameter.lean).
   - *Repaired statement*: `girth_genGrassmannGraph` includes `2 * k - S.max' hS_ne ≤ n`.

4. **Theorem 8 and Corollary 9 (, lines 496–520): $Z_t$ and $Z_c$ failure when $S = \{0\}$ and $n = 2k$.**
   - *Issue*: Under the stated hypotheses $S \subseteq \{0, \dots, k - 1\}$, $s = \min(S)$, and $n \ge 2k - s$, the case $S = \{0\}$ and $n = 2k$ yields the Kneser graph $J_{\{0\}}(2k, k) = K(2k, k)$, which is a matching of $\frac{1}{2}\binom{2k}{k}$ disjoint edges. At $(n, k, S) = (2, 1, \{0\})$ ($J(2, 1) \cong K_2$), $Z(K_2) = Z_c(K_2) = 1 < 2 = Z_t(K_2)$ (so $Z_t \le Z_c$ and $Z_t \le 1$ fail, affecting Corollary 9 at $(n, k) = (2, 1)$ as well). At $(n, k, S) = (4, 2, \{0\})$, $K(4, 2) \cong 3K_2$ is disconnected with $Z_t(K(4, 2)) = 6 > 5 = \binom{4}{2} - \binom{0}{0}$.
   - *Counterexample witnesses*: `zeroForcing_johnsonGraph_two_one` and `zeroForcing_genJohnsonGraph_errata_kneser` in [`JohnsonZeroForcing.lean`](Papers/arxiv_2302_07757/JohnsonZeroForcing.lean).
   - *Repaired statements*: `zeroForcing_genJohnsonGraph` establishes the $Z$ upper bound and equality unconditionally and carries the sharp hypothesis `S ≠ {0} ∨ 2 * k + 1 ≤ n` for the $Z_t, Z_c$ bounds; `zeroForcing_johnsonGraph` adds `3 ≤ n`.

5. **Theorem 12 (, lines 563–581): missing condition $t \le k - 3$ and notation typo in proof.**
   - *Issue*: Theorem 12 assumes $S \subseteq \{0, \dots, k - 2\}$ and $n = 3k - 2t \ge 2k + 1$ with $t = \max(S)$, allowing $t = k - 2$. When $t = k - 2$, the proof's set $X = (T \cap [2k - t]) \setminus \{y\}$ has cardinality $k - t - 2 = 0$, allowing modified Stage-2 pivots to collide with the swapped white vertex $v'$. At $(n, k, S) = (6, 2, \{0\})$ ($t = 0 = k - 2$, $n = 3k - 2t = 6 \ge 5$), $Z(K(6, 2)) \ge M^{\mathbb{F}_2}(K(6, 2)) \ge 10 > 9 = \binom{6}{2} - \binom{4}{2}$. In addition, line 578 of the proof writes $i$ instead of $x$ in $[t] \cup (T \setminus (\{i\} \cup [2k - t])) \cup \{y\}$.
   - *Counterexample witness*: `zeroForcing_genKneserGraph_edgeCase_errata` in [`KneserEdgeCase.lean`](Papers/arxiv_2302_07757/KneserEdgeCase.lean).
   - *Repaired statement*: `zeroForcing_genKneserGraph_edgeCase` includes `S.max' hS_ne + 3 ≤ k`.

6. **Lemma 16 (, lines 633–637) and Theorem 17 proof typo (lines 864–865): summand indexing typo.**
   - *Issue*: In Lemma 16, the summation restricts $k \in \{0, 1, \dots, n\}$ to even integers while writing $\binom{n}{2k}(q - 1)^{n - 2k}$ instead of $\binom{n}{k}(q - 1)^{n - k}$ in the summand. For $(n, q) = (2, 3)$, the literal formula gives $\binom{2}{0}2^2 + \binom{2}{4}2^{2-4} = 4 \neq 5 = \frac{1}{2}(3^2 + (3 - 2)^2)$. In the proof of Theorem 17, lines 864–865 also write $\mathbf{e}_i$ where $\mathbf{e}_1$ (as in line 860) is meant.
   - *Counterexample witness*: `sum_even_choose_two_mul_errata` in [`HammingUpper.lean`](Papers/arxiv_2302_07757/HammingUpper.lean).
   - *Repaired statements*: `sum_even_choose_mul_pow_eq` and `sum_even_choose_mul_pow_div_two` sum $\binom{n}{k}(q - 1)^{n - k}$ over even $k \in \{0, \dots, n\}$.
