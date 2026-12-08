# Maximum-Order Complexity and 2-Adic Complexity (`arXiv:2309.12769`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Zhiru Chen, Zhixiong Chen, Jakob Obrovsky, and Arne Winterhof,
*Maximum-Order Complexity and 2-Adic Complexity* (`arXiv:2309.12769`). All declarations reside
inside `namespace Papers.arxiv_2309_12769`.

## Formalization Notes

The formalization of Zhiru Chen, Zhixiong Chen, Jakob Obrovsky, and Arne Winterhof,
*Maximum-Order Complexity and 2-Adic Complexity* (`arXiv:2309.12769`), uncovered three
localized statement discrepancies in the compiled preprint (`main.tex`).
All three items are accompanied by compiling counterexamples on the canonical sequence models and
proved amended formulations under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Off-by-one `+1` in the Order-2 Correlation Bound and Finite Corollary (`main.tex`, lines 373 and 376–380)

- **Source location**: Section 2 (`main.tex`, line 373 and Corollary 1 at lines 376–380).
- **Note**: Line 373 states $C_2(\mathcal{S}, N) \ge N - 2^{M(\mathcal{S}, N)} + 1$, and
  Corollary 1 deduces $\lceil \Phi_2(\mathcal{S}, N) \rceil \ge \log_2(N + 1 - C_2(\mathcal{S}, N)) - 1$.
  Counting $2^{M(\mathcal{S}, N)}$ binary windows of length $M(\mathcal{S}, N)$ guarantees a collision
  of two distinct starting indices $0 \le d_1 < d_2 \le 2^{M(\mathcal{S}, N)}$ only up to lag
  $d_2 \le 2^{M(\mathcal{S}, N)}$, yielding an agreement sum over $U = N - d_2 \ge N - 2^{M(\mathcal{S}, N)}$
  terms rather than $N - 2^{M(\mathcal{S}, N)} + 1$.
- **Counterexample**: For the binary impulse sequence `impulseZeroSeq` ($s_0 = 1$, $s_n = 0$ for
  $n \ge 1$) and every $N \ge 3$, one has $M(\mathcal{S}, N) = 1$, $C_2(\mathcal{S}, N) = N - 2 <
  N - 2^1 + 1 = N - 1$, and $\lceil \Phi_2(\mathcal{S}, N) \rceil = 0 < \log_2((N + 1) - (N - 2)) - 1 =
  \log_2 3 - 1$ (`impulseZeroSeq_lt_offByOne_correlationBound` and
  `impulseZeroSeq_lt_offByOne_twoAdicBound` in [`CorrelationBound.lean`](Papers/arxiv_2309_12769/CorrelationBound.lean)).
- **Formalized statement**: Both sharp bounds
  `N - 2 ^ nthMaxOrderComplexity s N ≤ nthCorrelationMeasure s 2 N`
  (`sub_two_pow_nthMaxOrderComplexity_le_nthCorrelationMeasure`, for all `s` and `N : ℕ`) and
  `log₂ (N - C₂(S, N)) - 1 ≤ ⌈Φ₂(S, N)⌉`
  (`logb_sub_nthCorrelationMeasure_sub_one_le_ceil_nthTwoAdicComplexity`, for all `s` and
  `N ≥ 1`), achieve exact equality on `impulseZeroSeq` for all `N ≥ 3`, and preserve the
  asymptotic $o(N)$ consequence (`ceil_nthTwoAdicComplexity_ge_logb_sub_one_add_isLittleO`).

### 2. Asymptotic Growth Hypothesis for Polynomial Legendre Sequences (`main.tex`, lines 406–409)

- **Source location**: Section 2 (`main.tex`, line 408).
- **Note**: After stating $C_2(\mathcal{L}, N) \ll d p^{1/2} \log p$ for $1 \le N \le p$, line
  408 states $\Phi_2(\mathcal{L}, N) \ge \log_2(\min\{N, p\}) - 1 + o(1)$ under the condition
  $d p^{1/2} \log p = o(N)$. When $N$ grows faster than $p$ and $d$ grows with $p$, the ratio
  $d p^{1/2} \log p / N$ can tend to zero while $d p^{1/2} \log p$ still dominates $\min\{N, p\} = p$.
- **Counterexample**: Taking $f(X) = X^p - X \in \mathbb{F}_p[X]$ (which is squarefree of degree
  $d = p \ge 3$) and $N = p^2$ for odd primes $p \to \infty$, we have
  $d p^{1/2} \log p = p^{3/2} \log p = o(p^2) = o(N)$. However, $f(n) \equiv 0 \pmod{p}$ for every
  $n \in \mathbb{N}$, so $\mathcal{L}$ is identically zero and $\Phi_2(\mathcal{L}, p^2) = 0$, whereas
  $\log_2(\min\{p^2, p\}) - 1 = \log_2 p - 1 > 0$ diverges to $+\infty$
  (`legendrePolySeq_X_pow_sub_X_asymptotic_counterexample` in
  [`LegendreCorrelation.lean`](Papers/arxiv_2309_12769/LegendreCorrelation.lean)).
- **Formalized statement**: Replacing $o(N)$ by the condition
  $d p^{1/2} \log p = o(\min\{N, p\})$ (and keeping the ceiling from Corollary 1, or `-2`
  without ceiling) yields both
  `log₂(min(N_k, p_k)) - 1 + g k ≤ ⌈Φ₂(L_k, N_k)⌉` and
  `log₂(min(N_k, p_k)) - 2 + g k < Φ₂(L_k, N_k)` with `g = o(1)`
  (`legendrePolySeq_twoAdicComplexity_asymptotic_min`).

### 3. Numerator Sign Interval in the Modular FCSR Digit Formula (`main.tex`, lines 744–747)

- **Source location**: Subsection 4.3 (`main.tex`, lines 744–747, Equation (8)).
- **Note**: Line 744 describes a periodic binary sequence $\mathcal{S}$ corresponding to
  $A / q$ with $-q < A < 0$ and $\gcd(A, q) = 1$, then defines $s_n = (A 2^{-n} \bmod q) \bmod 2$ in
  Equation (8) (line 746) and immediately instantiates positive numerators
  $A \in \{3, 5, 37, 173\}$. Under the paper's normalization $\sum_{n \ge 0} s_n 2^n = -A / q$ with
  $0 < A < q$ (Equation (1), line 144), substituting the negative numerator $A_{\mathrm{neg}} = -A \in (-q, 0)$
  into $((A_{\mathrm{neg}} 2^{-n}) \bmod q) \bmod 2$ negates the least nonnegative residue modulo odd
  $q$ and flips the output bit parity.
- **Counterexample**: For $q = 31$, $A_{\mathrm{neg}} = -5 \in (-31, 0)$, and the `5`-periodic
  sequence `s = fcsrSeq 5 31` (`[1, 0, 1, 0, 0]`), the `2`-adic sum in `ℚ_[2]` equals
  $-5 / 31 = A_{\mathrm{neg}} / q$, yet evaluating `(((A_neg : ZMod 31) * (2⁻¹)^0).val : ZMod 2)`
  gives $(26 \bmod 2) = 0 \ne 1 = s_0$ (`exists_neg_num_fcsr_formula_mismatch` in
  [`MaximalComplexity.lean`](Papers/arxiv_2309_12769/MaximalComplexity.lean)).
- **Formalized statement**: With the reduced positive numerator $0 < A = \mathrm{connectionNum}(\mathcal{S}) < q$
  satisfying $\sum_{n \ge 0} s_n 2^n = -A / q$ in `ℚ_[2]`, the modular formula
  `s n = fcsrSeq (connectionNum s) (connectionInt s) n` holds for every periodic non-constant
  binary sequence (`eq_fcsrSeq_of_periodic`).

## Source & Attribution

- **Title**: *Maximum-Order Complexity and 2-Adic Complexity*
- **Author(s)**: Zhiru Chen, Zhixiong Chen, Jakob Obrovsky, Arne Winterhof
- **Copyright**: Copyright © 2023 Zhiru Chen, Zhixiong Chen, Jakob Obrovsky, Arne Winterhof (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.12769 (`arXiv:2309.12769v1`); DOI: https://doi.org/10.1109/tit.2024.3405946; IEEE Transactions on Information Theory
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope Notes

- Three compiled statement discrepancies identified during formalization (the `+1` off-by-one in the
  order-`2` correlation pigeonhole bound and finite Corollary 1, the `o(N)` vs. `o(min N p)`
  asymptotic hypothesis for polynomial Legendre sequences, and the negative-numerator sign range in
  the modular FCSR digit formula) are documented in `## Formalization Notes` alongside compiling
  counterexamples and proved repairs.
- Informal computational remarks on open empirical conjectures (`main.tex`, lines 359 and 412) and
  the external citation `R(S) = Φ₂(S^{rev})` for rational complexity (`main.tex`, line 1000, where
  `R(S)` is not defined in the paper) are not formalized as standalone definitions, while the
  resulting complexity bound `M(S) ≤ min ⌈Φ₂(S)⌉ ⌈Φ₂(S^{rev})⌉` (`main.tex`, line 1001) is
  proved in `PeriodicBound.lean`.

## Module Map

| Module | Main Contents & Source Correspondence |
|:--- |:--- |
| `Papers/arxiv_2309_12769/` | Public umbrella exporting all 13 modules |
| [`Defs.lean`](Papers/arxiv_2309_12769/Defs.lean) | Core definitions (`nthMaxOrderComplexity`, `maxOrderComplexity`, `nthLinearComplexity`, `linearComplexity`, `prefixDyadicSum`, `minimalPeriodOf`, `connectionInt`, `connectionNum`, `nthTwoAdicComplexity`, `twoAdicComplexity`, `nthCorrelationMeasure`, `periodRev`, `orbitResidues`, `IsBinaryLSequence`, `fcsrSeq`, `genSeries`, `nthExpansionComplexity`, `expansionComplexity`) and foundational APIs (`M(S, N) ≤ L(S, N)`, `Φ₂(S, N)` monotonicity) |
| [`AperiodicBound.lean`](Papers/arxiv_2309_12769/AperiodicBound.lean) | Section 2 Theorem 1 (`M(S, N) ≤ ⌈Φ₂(S, N)⌉ + 1`), strict `-2` bound, ceiling sharpness, pattern sequences `P_k` (Thue-Morse, Rudin-Shapiro), square subsequences `T'`, `P'_k`, and Zeckendorf linear lower bound |
| [`PeriodicBound.lean`](Papers/arxiv_2309_12769/PeriodicBound.lean) | Section 3 Lemma 1 (`Φ₂(S) = Φ₂(S, N)` for `N > 2T` + `T = 5` sharpness at `N = 2T`), Theorem 2 (`M(S) ≤ ⌈Φ₂(S)⌉`), symmetric bound via `periodRev`, Section 4.1 Theorem 3 (`M(S)` characterization via `D_A`), and `ℚ_[2]` series identity |
| [`CorrelationBound.lean`](Papers/arxiv_2309_12769/CorrelationBound.lean) | Section 2 order-`2` correlation bounds (`C₂(S, N) ≥ N - 2^{M(S, N)}`), repaired finite & `o(N)` Corollary 1, `impulseZeroSeq` counterexamples for `N ≥ 3`, and `legendrePolySeq` complexity bridge |
| [`LegendreCorrelation.lean`](Papers/arxiv_2309_12769/LegendreCorrelation.lean) | Section 2 Mauduit–Sárközy correlation bound (`C₂(L, N) ≤ 15 d √p log p`), finite and `o(min N p)` asymptotic `2`-adic lower bounds for squarefree `f ∈ 𝔽_p[X]`, and `X^p - X` counterexample at `N = p²` |
| [`LegendreTwoAdic.lean`](Papers/arxiv_2309_12769/LegendreTwoAdic.lean) | Section 2 classical Legendre sequence `connectionInt (legendreSeq p) = 2^p - 1` and `twoAdicComplexity (legendreSeq p) = log₂(2^p - 1)` for all primes `p` |
| [`LSequences.lean`](Papers/arxiv_2309_12769/LSequences.lean) | Section 4.2 subgroup `⟨2⟩ ≤ (ℤ/qℤ)ˣ`, Lemma 2 (`q ∈ {3, 5, 9}` when `q = 2^k + 1`), Theorem 4 (`M(S)` of binary `ℓ`-sequences), Table 1 (`q ∈ {3, 5, 9, 19, 27}`), Table 2 (`q ∈ {51, 63}`), and Section 5 `L(S) ≤ (q + 1)/2` with safe-prime sharpness |
| [`MaximalComplexity.lean`](Papers/arxiv_2309_12769/MaximalComplexity.lean) | Section 4.3 `fcsrSeq` representation (`eq_fcsrSeq_of_periodic`), negative-numerator mismatch witness, `q = 31, 127, 255` examples, Theorem 5 (`M(S) = T - 1 → Φ₂(S) = log₂(2^T - 1)`), and `T = 8`, `M(S) = T - 2` example |
| [`MSeqAndTables.lean`](Papers/arxiv_2309_12769/MSeqAndTables.lean) | Section 5 binary `m`-sequences (`minimalPeriodOf_mSeq = 2^r - 1`, `linearComplexity_mSeq_eq = r` and minimality, `twoAdicComplexity_mSeq = log₂(2^{2^r - 1} - 1)`), remaining Table 1 rows (`q ∈ {5^4, 19^2, 19^3}`), and complete Table 2 witnesses and universal coset membership (`q ∈ {51, 63, 65, 93, 217}`) |
| [`ExpansionComplexity.lean`](Papers/arxiv_2309_12769/ExpansionComplexity.lean) | Section 5 expansion complexity properties (`nthExpansionComplexity_mono`), `E(S, N) ≤ min(L(S, N) + 1, N + 2 - L(S, N))`, `M(S) ≤ L(S) = E(S) - 1`, and `E(P_k, N) ≤ 2^k + 3` with linear `M(P_k, N)` lower bounds |
| [`PatternPolyBound.lean`](Papers/arxiv_2309_12769/PatternPolyBound.lean) | Section 2 Popovici polynomial pattern-sequence bounds `M(P''_k, N) ≫ N^{1/d}` and `Φ₂(P''_k, N) ≫ N^{1/d}` for monic `f ∈ ℤ[X]` of degree `d ≥ 2` (`f(n) ≥ 0`) |
| [`ZeckendorfBergman.lean`](Papers/arxiv_2309_12769/ZeckendorfBergman.lean) | Integer Lucas/Fibonacci Binet identities, gap-separated Zeckendorf concatenation, and Bergman `ℤ[φ]` expansion existence, uniqueness, and shift-stability APIs |
| [`ZeckendorfPolyBound.lean`](Papers/arxiv_2309_12769/ZeckendorfPolyBound.lean) | Section 2 Jamet–Popoli–Stoll polynomial Zeckendorf sum-of-digits bounds `M(U', N) ≫ N^{1/(2d)}` and `Φ₂(U', N) ≫ N^{1/(2d)}` for monic `f ∈ ℤ[X]` of degree `d ≥ 2` (`f(n) ≥ 0`) |
