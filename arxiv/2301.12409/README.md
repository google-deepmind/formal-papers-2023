# Formalization of `arXiv:2301.12409`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A counterexample on polynomial multiple convergence without commutativity*
- **Author(s)**: Wen Huang, Song Shao, Xiangdong Ye
- **Copyright**: Copyright © 2023 Wen Huang, Song Shao, Xiangdong Ye (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.12409 (`arXiv:2301.12409v2`, updated 2023-12-09; initial submission 2023-01-29); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This formalization covers all definitions, intermediate lemmas, propositions, corollaries, and main theorems of Wen Huang, Song Shao, and Xiangdong Ye, *A counterexample on polynomial multiple convergence without commutativity* (`arXiv:2301.12409v2`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Kosloff–Volný deterministic lattice local central limit theorem** (`PaperLib.Dynamics.DeterministicLocalCLT.LocalLimitTheorem`): complete formalization of Theorem 2.1 via the multi-scale Alpern–Rohlin copying construction, coboundary series variance asymptotics, Gaussian characteristic-function convergence, and high-frequency $L^1$ tightness proving the existence of a zero-mean square-integrable integer-valued observable satisfying the uniform lattice local CLT on every countably separated ergodic atomless (or standard Borel aperiodic) probability-preserving system.
2. **Difference-root summability & sharp growth benchmarks** (`Papers.arxiv_2301_12409.GrowthSeries`):
   - Lemma 2.3: convergence of $\sum_{n=M_1}^\infty \sum_{k=1}^\infty (h(n+k) - h(n))^{-1/2}$ and $\sum_{n=M_1}^\infty h(n)^{-1/2}$ for integer polynomials $p \in \mathbb{Z}[t]$ with positive leading coefficient and $\deg p \ge 5$, and for fractional power floors $\lfloor n^a \rfloor$ with $a > 4$.
   - Remark 2.4(1): divergence counterexample $h(n) = \lfloor n/2 \rfloor^5 + (-1)^{n+1}$ showing $\lim_{n\to\infty} h(n) / n^{4+\varepsilon} = \infty$ alone does not imply difference-root summability.
   - Remark 2.4(2): convergence at the critical quartic-logarithmic scale $h(n) = \lfloor n^4 (\log n)^s \rfloor$ for $s > 2$.
3. **Skew-product dynamical system, ergodicity & zero entropy** (`Papers.arxiv_2301_12409.SkewProduct`, `ProductPartitions`, `SkewErgodicity`, `SkewEntropy`):
   - Construction of $(X, \mathcal{X}, \mu) = (\mathbb{T} \times \Sigma, \mathcal{B}(\mathbb{T}) \times \mathcal{B}(\Sigma), m \times \nu)$ and the skew product $T(y, \omega) = (y + \alpha, \sigma^{2 f(y)} \omega)$ for an irrational circle rotation $\alpha$.
   - Proposition 2.2: ergodicity of $(X, \mathcal{X}, \mu, T)$ via $O(n^{-1/2})$ point-mass decay from the lattice local CLT (`SkewErgodicity`), and vanishing Kolmogorov–Sinai metric entropy $h_\mu(X, T) = 0$ via sublinear Birkhoff range growth $a_N(y)/N \to 0$ and fiber conditional entropy bounds (`SkewEntropy`).
4. **Orbit-separation sets & fiberwise conjugacy** (`Papers.arxiv_2301_12409.OrbitSeparation`, `ConjugacyConstruction`):
   - Lemma 2.5 and Corollary 2.6: asymptotic full measure of distinct nonzero cocycle sets $E_N(p)$ and selection of $B \subseteq \mathbb{T}$ with $m(B) = \eta \in (0, 1)$.
   - Section 2.5.3 and Lemma 2.7: measurable fiberwise integer permutations $\pi_y$, shift-space coordinate permutations/flips $\psi_{\pi_y}$, invertible measure-preserving conjugacy $R = R_3 \circ R_1 \circ R_2^{-1}$, and ergodicity and zero entropy of $S = R^{-1} \circ T \circ R$.
5. **Triple intersections, Main Theorem & Remark 1.1(1)–(2)** (`Papers.arxiv_2301_12409.MainTheorem`):
   - Lemma 2.8: $\mu(A_1 \cap T^{-p_1(n)} A_2 \cap S^{-p_2(n)} A_2)$ equals $0$ for $n \in F$ and $\frac{1}{2} m(B)$ for $n \notin F$ ($n \ge M$).
   - Section 2.3: leading-coefficient sign reduction via $T \mapsto T^{-1}$.
   - Main Theorem (Parts 1 and 2, including Eq. (1.3)): existence of ergodic zero-entropy automorphisms $T, S$ with prescribed triple-intersection correlations (Eq. (1.3)) and $L^2(X, \mu)$ non-convergence of the bilinear averages $\frac{1}{N} \sum_{n=0}^{N-1} 1_{A_2}(T^{p_1(n)} x) 1_{A_2}(S^{p_2(n)} x)$ for all integer polynomials $p_1, p_2$ of degree $\ge 5$.
   - Remark 1.1(1)–(2): extension of the Main Theorem to general difference-root summable sequences $h_1, h_2$ and in particular to fractional powers $\lfloor n^a \rfloor, \lfloor n^b \rfloor$ ($a, b > 4$).

Open remarks in the introduction that do not enter any theorem statement (Remark 1.1(3) on measurable distality, the open question on $h(n) = \lfloor n^4 \log^s n \rfloor$ for $0 < s \le 2$ in Remark 2.4(2), and the sharpness conjecture for polynomial pairs outside $(c n, p(n))$ in Conjecture 1) are recorded as open problems rather than asserted as theorems.

## Module Map

- `Papers/arxiv_2301_12409/` — root export module.
- `Papers/arxiv_2301_12409/GrowthSeries.lean` — Lemma 2.3 and Remark 2.4(1)–(2).
- `Papers/arxiv_2301_12409/SkewProduct.lean` — Section 2.4 carriers and local-CLT point-mass bounds.
- `Papers/arxiv_2301_12409/ProductPartitions.lean` — inverse-automorphism invariance, Birkhoff range growth, and product partitions.
- `Papers/arxiv_2301_12409/SkewErgodicity.lean` — Proposition 2.2 (ergodicity of `T`).
- `Papers/arxiv_2301_12409/SkewEntropy.lean` — Proposition 2.2 (zero Kolmogorov–Sinai entropy of `T`).
- `Papers/arxiv_2301_12409/OrbitSeparation.lean` — Lemma 2.5 and Corollary 2.6.
- `Papers/arxiv_2301_12409/ConjugacyConstruction.lean` — Section 2.5.3 conjugacy `R` and Lemma 2.7 (`S = R⁻¹ ∘ T ∘ R`).
- `Papers/arxiv_2301_12409/MainTheorem.lean` — Lemma 2.8, Section 2.3 sign reduction, Main Theorem (Parts 1 and 2, Eq. (1.3)), and Remark 1.1(1)–(2).
