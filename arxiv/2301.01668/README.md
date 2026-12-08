# Construction of Storage Codes of Rate Approaching One on Triangle-Free Graphs

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Hexiang Huang and Qing Xiang, *Construction of storage codes of rate approaching one on triangle-free graphs* (`arXiv:2301.01668v2`).

## Formalization Notes

This file records statement discrepancies observed in the compiled source manuscript `main.tex` (`arXiv:2301.01668v2`, dated December 29, 2022) of Hexiang Huang and Qing Xiang, *Construction of storage codes of rate approaching one on triangle-free graphs*. Each entry cites the exact compiled source location, describes the discrepancy, identifies the formal Lean counterexample, and links the amended theorem proved in the formalization.

### 1. Index misprint in the rate-$7/8$ lower-bound ideal (`main.tex` line 334)

- **Source location:** `main.tex`, Section 2, proof of Theorem 2.4, line 334 (`arXiv:2301.01668v2`).
- **Discrepancy:** Line 334 writes the first factor of the lower-bound ideal as
  $$\langle x_{3k}+1\rangle + \langle x_{3k+2}+1\rangle + \langle x_{3k+3}+1\rangle$$
  instead of $\langle x_{3k+1}+1\rangle + \langle x_{3k+2}+1\rangle + \langle x_{3k+3}+1\rangle$. Here $x_{3k}$ belongs to the third long block $\{x_{2k+1},\dots,x_{3k}\}$ rather than the short-term variables $\{x_{3k+1}, x_{3k+2}, x_{3k+3}\}$. When $k \ge 2$, the variable $x_{3k}$ is distinct from $x_1, x_{k+1}, x_{2k+1}$ (at $k = 1$, $x_{3k} = x_3 = x_{2k+1}$, so the product already annihilates the third long term and the inclusion holds accidentally, whereas for every $k \ge 2$ the element $(x_{3k}+1)(x_1+1)(x_{k+1}+1)(x_{2k+1}+1)$ lies in the literal ideal product without annihilating $f_k$).
- **Lean counterexample:** In `Papers/arxiv-2301.01668/RateSevenEighths.lean`, `Papers.arxiv_2301_01668.ParityPolyRing.rateSevenEighthsLiteralIdeal` models the literal line-334 ideal product; `Papers.arxiv_2301_01668.ParityPolyRing.rateSevenEighths_literalIdeal_not_le_of_two_le` disproves the inclusion for all $k \ge 2$, and `Papers.arxiv_2301_01668.ParityPolyRing.rateSevenEighths_literalIdeal_not_le_two` exhibits the explicit $k = 2$ counterexample in $P_9$.
- **Repaired formalization:** `Papers.arxiv_2301_01668.ParityPolyRing.rateSevenEighthsIdeal` replaces $\langle x_{3k}+1\rangle$ with $\langle x_{3k+1}+1\rangle$, and `Papers.arxiv_2301_01668.ParityPolyRing.rateSevenEighths_ideal_inclusion` proves the inclusion into $\mathrm{Ann}(f_k)$ for all $k \ge 1$, yielding the stated rate bounds in `Papers.arxiv_2301_01668.rateSevenEighths_rate_bounds`.

### 2. Generator set cardinality and edge count (`main.tex` lines 375 and 385)

- **Source location:** `main.tex`, Section 2 ("The Sparsity of the Constructed Graphs"), lines 375 and 385 (`arXiv:2301.01668v2`).
- **Discrepancy:** Line 375 writes the degree of $\Gamma = \mathrm{Cay}(\mathbb{F}_2^n, S)$ as $|S| = 2^{r-1} + (2^{r-1}-1)2^k$, and line 385 substitutes this expression into $|E| = N |S| / 2$. In the expansion of $f_{r,k}$, the short term $(x_{mk+1}+1)\cdots(x_{mk+r}+1)$ has $2^{r-1}$ even-weight top vectors (namely $1$ and the $m = 2^{r-1}-1$ monomials $h_i$), which cancel against the all-zero long-block monomials $h_i \cdot 1$ from the long terms $h_i \prod_{j=1}^k (x_{ik+j}+1)$ (with $1$ corresponding to the ambient zero vertex excluded from $S = \mathrm{supp}(f_{r,k}) \setminus \{0\}$). Consequently, $S$ consists of the $2^{r-1}$ odd-weight top vectors (with all long blocks zero) together with the $2^k - 1$ nonzero choices in each of the $m = 2^{r-1}-1$ long blocks. Hence the exact generator set size is
  $$|S_{r,k}| = 2^{r-1} + (2^{r-1}-1)(2^k - 1) = 1 + (2^{r-1}-1)2^k,$$
  which is strictly smaller by $2^{r-1} - 1$ than $2^{r-1} + (2^{r-1}-1)2^k$ for every $r \ge 2$ and $k \ge 0$, and is odd whenever $k \ge 1$ (consistent with the Barg–Zémor odd-degree requirement for rate $> 1/2$).
- **Lean counterexample:** In `Papers/arxiv-2301.01668/Sparsity.lean`, `Papers.arxiv_2301_01668.genHamming_literalDegree_ne_card` proves $2^{r-1} + (2^{r-1}-1)2^k \neq |S_{r,k}|$ and `Papers.arxiv_2301_01668.genHamming_literalEdgeCount_ne_card` proves $2^{mk+r}(2^{r-1} + (2^{r-1}-1)2^k)/2 \neq |E(\Gamma_{r,k})|$ for all $r \ge 2$ and $k \in \mathbb{N}$.
- **Repaired formalization:** `Papers.arxiv_2301_01668.card_genHammingSetWith` and `Papers.arxiv_2301_01668.card_genHammingSet` establish $|S_{r,k}| = 1 + (2^{r-1}-1)2^k$ for $r \ge 1$; `Papers.arxiv_2301_01668.odd_card_genHammingSet` establishes oddness for $k \ge 1$; and `Papers.arxiv_2301_01668.card_edgeFinset_genHamming` establishes $|E(\Gamma_{r,k})| = 2^{mk+r-1}(1 + (2^{r-1}-1)2^k)$.

### 3. Sign in the asymptotic edge-count leading denominator (`main.tex` line 386)

- **Source location:** `main.tex`, Section 2 ("The Sparsity of the Constructed Graphs"), line 386 (`arXiv:2301.01668v2`).
- **Discrepancy:** From $|E| = \frac{N}{2}\bigl(2^{r-1} + (2^{r-1}-1)(N/2^r)^{1/(2^{r-1}-1)}\bigr)$ (or with the corrected constant term $1$), expanding $\frac{1}{2}(2^r)^{-1/(2^{r-1}-1)}$ gives a denominator exponent $1 + \frac{r}{2^{r-1}-1}$, i.e.
  $$|E| \sim \frac{2^{r-1}-1}{2^{1 + r/(2^{r-1}-1)}} N^{1 + \frac{1}{2^{r-1}-1}}.$$
  Line 386 instead prints a minus sign in the denominator exponent, writing $\frac{2^{r-1}-1}{2^{1 - r/(2^{r-1}-1)}} N^{1 + \frac{1}{2^{r-1}-1}}$, which exceeds the true asymptotic formula by a factor of $2^{2r/(2^{r-1}-1)} > 1$ for every fixed $r \ge 2$.
- **Lean counterexample:** In `Papers/arxiv-2301.01668/Sparsity.lean`, `Papers.arxiv_2301_01668.genHammingLiteralSparsityCoeff` defines the literal line-386 leading coefficient and `Papers.arxiv_2301_01668.tendsto_genHammingEdgeCount_div_literalAsymptotic_lt_one` proves that the ratio of $|E_{r,k}|$ to the literal line-386 expression converges as $k \to \infty$ to $2^{-2r/(2^{r-1}-1)} < 1$ (rather than $1$) for every $r \ge 2$.
- **Repaired formalization:** `Papers.arxiv_2301_01668.genHammingSparsityCoeff` defines the corrected coefficient $(2^{r-1}-1)/2^{1 + r/(2^{r-1}-1)}$, `Papers.arxiv_2301_01668.tendsto_genHammingEdgeCount_div_asymptotic` proves ratio convergence to $1$ as $k \to \infty$, `Papers.arxiv_2301_01668.genHammingEdgeCount_isBigO` proves $|E_{r,k}| = O(N_{r,k}^{1 + 1/(2^{r-1}-1)})$, and `Papers.arxiv_2301_01668.tendsto_genHammingSparsityExponent` proves $1 + 1/(2^{r-1}-1) \to 1$ as $r \to \infty$.

## Source & Attribution

- **Title:** Construction of storage codes of rate approaching one on triangle-free graphs
- **Authors:** Hexiang Huang, Qing Xiang
- **Copyright:** Copyright © 2023 Hexiang Huang and Qing Xiang (retained by the authors under the source license)
- **Source:** [arXiv:2301.01668v2](https://arxiv.org/abs/2301.01668v2) (`arXiv:2301.01668v2`, dated December 29, 2022 / arXiv submission 2023-01-04; compiled source `main.tex`)
- **Source Paper License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties:** The original preprint is licensed as-is without warranties of any kind (see Section 5 of the [CC BY 4.0 legal code](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice:** The Lean 4 modules in `Papers/arxiv_2301_01668/` and `Papers/arxiv-2301.01668/*.lean`, together with `Papers/arxiv-2301.01668/README.md`, are an AI-generated Lean 4 formalization adapted from the source preprint. Mathematical definitions, theorems, proofs, and statement-discrepancy analyses were translated and formalized into Lean 4. No endorsement by or affiliation with the original authors or licensors is implied.

## Scope & Foundations

- **Axioms:** All declarations across all nine submodules are proved in Lean under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axioms.
- **Coverage:** Every formalizable definition, theorem, proposition, lemma, corollary, matrix example, and quantitative remark in the compiled LaTeX source (`main.tex`, lines 75–544 before `\end{document}`) is formalized. Three minor statement discrepancies in the compiled manuscript (lines 334, 375/385, and 386) are amended in the main proofs and accompanied by formal Lean counterexamples in [Formalization Notes](#formalization-notes).
- **Non-formalized prose:** Historical/motivational references to conjectural or computer-assisted rates of other families in Section 1 (Clebsch, BCH up to $s = 8$, Reed–Muller) are survey background outside the paper's theorems and are not formalized.

## Source-to-Module Mapping

| Manuscript Section | Compiled TeX Lines | Formalized Content | Lean Module |
|:--- |:--- |:--- |:--- |
| §1 Introduction (`IsStorageCode`, $H = A(\Gamma)+I$, $K_n$, $K_{m,n}$); §2 Def. 2.1, Eq. (1) | 85–166 | Binary storage codes, local recovery equivalence, coset parity-check matrices, code rates, complete and complete-bipartite rate bounds, Cayley graph triangle-free criteria | [`StorageCode.lean`](Papers/arxiv_2301_01668/StorageCode.lean) |
| §2 (Property (i), $\sigma$, $\phi$, $P_r$); §3 Lemma 3.1 | 170–244, 404–415 | Quotient ring $P_\iota = \mathbb{F}_2[x_i]/\langle x_i^2-1\rangle$, group-algebra isomorphism, monomial and shifted-monomial bases, $(x_i+1)^2 = 0$, annihilators | [`ParityRing.lean`](Papers/arxiv_2301_01668/ParityRing.lean) |
| §2 (Properties (ii), (iii)); §3 (Lemmas 3.2, 3.3, 3.7; Propositions 3.4, 3.5; Theorems 3.6, 3.8; Corollary 3.9) | 245–250, 393–543 | Ideal rates, supported subalgebras, disjoint-support non-vanishing, single-variable annihilator, product/intersection ideal rates, sum rate $1-2^{-k}$, disjoint-variable multiplicativity | [`IdealRates.lean`](Papers/arxiv_2301_01668/IdealRates.lean) |
| §1 Theorem 1.1; §2 Propositions 2.1, 2.2 | 127–135, 195–240 | Principal-ideal and annihilator dictionary for coset matrices; Barg–Zémor odd-weight and even-intersection necessary conditions for rates $> 1/2$ and $> (2^k-1)/2^k$ | [`BargZemor.lean`](Papers/arxiv_2301_01668/BargZemor.lean) |
| §2 Support & algebraic bridge utilities | — | Binary vector support of elements in $P_\iota$, shifted-monomial coefficients, Cayley-code to annihilator-ideal rate transfer | [`PolySupport.lean`](Papers/arxiv_2301_01668/PolySupport.lean) |
| §1 ($M_4$); §2 Theorem 2.3 & Remarks | 105–116, 255–302 | Barg–Zémor Hamming family $M_r$, explicit $5\times 9$ matrix $M_4$, rate limit $3/4$, and triangle obstructions on unperturbed short terms | [`Constructions.lean`](Papers/arxiv_2301_01668/Constructions.lean) |
| §2 Theorem 2.4 | 305–342 | Rate-$7/8$ storage code family $\mathscr{C}_k \subseteq P_{3k+3}$, repaired ideal inclusion, rate limit $7/8$, and `line 334` literal-ideal counterexample | [`RateSevenEighths.lean`](Papers/arxiv_2301_01668/RateSevenEighths.lean) |
| §2 Theorem 2.5 | 348–363 | Generalized Hamming family $\mathscr{C}_{r,k} \subseteq P_{mk+r}$, triangle-freeness, bounds $(1-2^{-r})(1-2^{-k})^m \le R(\mathscr{C}_{r,k}) \le 1-2^{-r}$, rate limit $1-2^{-r}$, rates $> 1 - \varepsilon$ | [`GenHamming.lean`](Papers/arxiv_2301_01668/GenHamming.lean) |
| §2 The Sparsity of the Constructed Graphs (Eq. (2)) | 365–390 | General edge bounds, generator count $|S_{r,k}| = 1 + (2^{r-1}-1)2^k$, Cayley connectedness and regularity, asymptotic $O(N^{1+1/(2^{r-1}-1)})$ bound, exponent limit $1$, and `lines 375/385/386` counterexamples | [`Sparsity.lean`](Papers/arxiv_2301_01668/Sparsity.lean) |
