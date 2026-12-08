# Covering Shrinking Polynomials by Quasi-Progressions (`arXiv:2302.00408`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Author**: Norbert Hegyvári
- **Source**: `main.tex` (`arXiv:2302.00408v2`, compiled document lines 1–351 ending at `\end{document}`; draft notes after `\end{document}` on lines 352–438 are not part of the compiled paper and are omitted)
- **Axioms**: Proved unconditionally in Lean under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) — zero `sorry`s and zero external pillar axioms. All paper declarations live inside `namespace Papers.arxiv_2302_00408`.

## Formalization Notes

All entries below apply strictly to the compiled body of `main.tex` (`arXiv:2302.00408`, lines 1–351 ending at `\end{document}`). All counterexamples are verified in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_00408/ErrataCounterexamples.lean) inside `namespace Papers.arxiv_2302_00408` on genuine mathematical carriers satisfying all standing assumptions of the manuscript.

### 1. Boundary Case $k_i = 1$ in the Divisor-Constrained Intersection Lemma

- **Source location**: `main.tex`, Section 1.1, Lemma (, lines 130–135; proof lines 136–158).
- **Note**: The lemma asserts $|\mathcal{Q}_N \cap \{r_i + j m_i\}_{j=1}^{k_i}| \le 2\sqrt{K}\sqrt{k_i \log k_i}$ for every $i \in [T]$ without requiring $k_i \ge 2$. Since singleton progressions ($k_i = 1$) are permitted in the covering systems of Theorem 1.2 (lines 126–128), $\log 1 = 0$ makes the right-hand side vanish while $|\mathcal{Q}_N \cap \{r_i + m_i\}| = 1$ whenever $r_i + m_i \in \mathcal{Q}_N$. In addition, lines 138–157 of the proof omit the $+1$ endpoint term ($|J| = 1 + |J_1| + |J_2|$) and use $\sum_{x \le L} \tau(x) \le L \log L$ (missing the $+1$ harmonic term) together with $\tau(dm)$ rather than $\tau(dm)/2$ (from $x - y < x + y$).
- **Counterexample (`Papers.arxiv_2302_00408.counterexample_lemma1_3_k_eq_one`)**: For $N = 4$, $T = 2$, $m = (1, 1)$, $k = (1, 1)$, and $r = (0, 3)$ (covering $\mathcal{Q}_4 = \{1, 4\}$ by $\{1\}$ and $\{4\}$), all covering hypotheses hold with $K = 1$, yet $|\mathcal{Q}_4 \cap \{1\}| = 1 > 0 = 2\sqrt{1}\sqrt{1 \cdot \log 1}$.
- **Formalization**: Assuming $k \ge 2$ (`Papers.arxiv_2302_00408.card_squaresUpTo_inter_arithProg_le_of_divisors`) restores the bound; moreover, using $\tau(dm)/2$ and optimizing the gap cutoff yields the sharpened $\log N$ version $|\mathcal{Q}_N \cap \{r_i + j m_i\}_{j=1}^{k_i}| \le \frac{149}{100}\sqrt{K}\sqrt{k_i \log N}$ for all $k_i \ge 1$ and $N \ge 2$ (`Papers.arxiv_2302_00408.card_squaresUpTo_inter_arithProg_le_of_divisors_log`), leaving the covering lower bound of Theorem 1.2 valid for all $N \ge 2$ (`Papers.arxiv_2302_00408.erdosSquareCover_cost_ge_of_divisor_bound`).

### 2. Factor Slip in the Proof of the Square Quasi-Progression Upper Bound

- **Source location**: `main.tex`, Section 2, Theorem (lines 185–187) and proof (lines 188–212, specifically lines 189, 205, 209).
- **Note**: On line 209, the factor $\frac{\sqrt[4]{3}}{2}$ from the $I_1$ calculation is placed in front of $\sum_{i=1}^T (N / 2^i)^{3/4}$ (which begins at $(N / 2)^{3/4}$ rather than $N^{3/4}$), producing a bound strictly smaller than the block size $|X_1| \approx (N/2)^{3/4}$ on $I_1 = [N/2, N]$. Also, $T = \lfloor \log_2 N \rfloor$ can omit $1^2 = 1$ when $N / 2^T > 1$, and $|X_i|$ requires $+1$ endpoint slack.
- **Witnesses**:
  - `Papers.arxiv_2302_00408.counterexample_proof_line189_dyadic_omission`: For $N = 6$ ($T = \lfloor \log_2 6 \rfloor = 2$), proves $1 \in \mathcal{Q}_6$ lies outside every dyadic interval $[6/2^i, 6/2^{i-1}]$ ($1 \le i \le T$).
  - `Papers.arxiv_2302_00408.counterexample_proof_line209_factor`: For $N = 1024$ on $I_1 = [512, 1024]$, proves $23^2 = 529$ is the least square in $\mathcal{Q}_{1024} \cap I_1$ (giving $D_1 = \lfloor \sqrt{23} \rfloor = 4$), exhibits a genuine `IsStepPairQuasiProg D₁ X₁` cover inside $[512, 1024]$, and proves $\frac{\sqrt[4]{3}}{2}(N/2)^{3/4} < |X_1|$ for every `CP-{D₁, D₁ + 1}` quasi-progression covering $\mathcal{Q}_{1024} \cap I_1$.
- **Formalization**: The theorem statement $G(\mathcal{Q}_N) < C N^{3/4}\log_2 N$ holds for all $N \ge 2$ (`Papers.arxiv_2302_00408.quasiProgSquareCoverCost_lt`), proved via the single-interval cover for $2 \le N \le 2^{20}$ and a truncated dyadic decomposition with a step-$1$ tail interval for $N > 2^{20}$.

### 3. Missing Hypotheses and Leading-Coefficient Scaling in the Main Shrinking-Polynomial Theorem

- **Source location**: `main.tex`, Section 3, Theorem (lines 241–246) and proof (line 294).
- **Statement discrepancies**:
  1. The theorem does not state that $f \in \mathbb{Z}[X]$ has positive leading coefficient ($0 < \mathrm{lc}(f)$) and degree $d \ge 2$, nor that $\mu \le 1$ (which appears in the definition of "shrinking" on line 227 but not in the $(\eta, \mu)$-shrinking hypothesis of the theorem on line 242).
  2. Line 294 of the proof states $|f_N| \ge (1 + o(1)) N^{1/d}$ for any degree-$d$ polynomial $f$, omitting the factor $\mathrm{lc}(f)^{-1/d}$. Consequently, the proof yields $(1 + o(1)) \frac{C'}{\mathrm{lc}(f)^{2/d}} \frac{N^{2/d}}{\log^{A+2} N}$ in general, matching the stated constant $C' = \frac{(1-\mu)^2 \eta^2}{200}$ when $f$ is monic ($\mathrm{lc}(f) = 1$).
- **Counterexamples**:
  - `Papers.arxiv_2302_00408.counterexample_thm3_1_neg_leadingCoeff`: $f = -X^2$ is $(1/2, 3/4)$-shrinking (and shrinking) of degree $2$, yet $f_N = \emptyset$ and $H_{1, 2}(f_N) = 1$ for all $N \ge 1$, falling below the lower bound for all large $N$.
  - `Papers.arxiv_2302_00408.counterexample_thm3_1_mu_gt_one`: $f = X$ is monic of degree $1$ and $(1/2, 2)$-shrinking, yet $H_{1, 1}(f_N) \le N < c N^2 / \log^3 N$ for all large $N$.
  - `Papers.arxiv_2302_00408.counterexample_proof_line294_nonmonic`: $f = 2X^2$ is shrinking of degree $2$ with positive leading coefficient $2$, yet $|f_N| < \frac{4}{5} N^{1/2}$ for all large $N$, contradicting $|f_N| \ge (1 + o(1)) N^{1/2}$.
- **Formalization**: Formalized cleanly in `Papers.arxiv_2302_00408.quasiProgPolyCoverCost_lower_asymptotic` (for all $f$ with $0 < \mathrm{lc}(f)$, $2 \le \deg f$, $0 < \mu < 1$, and $A \ge 0$, including the $\mathrm{lc}(f)^{-2/d}$ factor) and `Papers.arxiv_2302_00408.quasiProgPolyCoverCost_lower_asymptotic_monic` (with the exact constant $\frac{(1-\mu)^2\eta^2}{200}$ for monic $f$).

### 4. Block-Length Cutoff and Constant Slips in the Proof of the Main Shrinking-Polynomial Theorem

- **Source location**: `main.tex`, Section 3, proof of the main theorem (lines 266–276 and 296–304).
- **Note**: Choosing the large-sieve cutoff $W = \sqrt{s}$ at the minimum block length $s \approx \log^2 N$, line 273 claims $\eta \pi(\sqrt{s}) - (1 + o(1)) \frac{\log N}{\log\log N} > \frac{\eta}{5} \frac{\sqrt{s}}{\log s}$. For any $0 < \eta < 1$, a primorial step $D \le N / \log^2 N$ can have $\omega(D) > \eta \pi(\sqrt{s})$, making the sifting set $\mathcal{I}'$ empty. Separately, line 304 drops a factor of $2$ from line 296 ($2 \cdot 400 = 800$ replaced by $200$) and line 296 writes $\log^{A+2}(2N)$ for $\log^{A+2} N$.
- **Counterexample (`Papers.arxiv_2302_00408.counterexample_proof_line273_primorial`)**: For all sufficiently large $N$, taking $s = \lceil \log^2 N \rceil$ and $D = \prod_{p \le \frac{3}{5}\log N} p$ satisfies $1 \le D$, $\log^2 N \le s$, and $1 + (s - 1) D \le N$ (witnessed by an explicit $s$-term progression $Z \subseteq [1, N]$ satisfying `IsBoundedStepPairQuasiProg D (Real.log N ^ A) Z` for all $A \ge 0$), with $\frac{1}{2} \pi(\lfloor\sqrt{s}\rfloor) < \omega(D)$.
- **Formalization**: Raising the block threshold to $s \ge \frac{20}{\eta^2} \log^2 N$ ensures $\eta \pi(\sqrt{s}) - \omega(D) \gg \eta \frac{\sqrt{s}}{\log s}$ (`Papers.arxiv_2302_00408.card_arithProg_inter_natValueSetUpTo_le`), and splitting covers at $\frac{99(1-\mu)^2}{\eta^2} \log^{A+2} N$ gives $2 \cdot 99 < 200$ and $2 \cdot (4.8)^2 < 200$, rigorously recovering the constant $200$ for monic polynomials (`Papers.arxiv_2302_00408.quasiProgPolyCoverCost_lower_asymptotic_monic`).

## Source & Attribution

- **Title**: *Covering shrinking polynomials by quasi progressions*
- **Author(s)**: Norbert Hegyvári
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2302.00408 (`arXiv:2302.00408`); DOI: https://doi.org/10.1007/s11139-024-00997-1; The Ramanujan Journal (Rank #211)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

This formalization covers all definitions, theorems, lemmas, and shrinking-polynomial examples in Sections 1–3 of the compiled manuscript (with declarations below in `namespace Papers.arxiv_2302_00408`):

1. **Section 1 & Subsection 1.1 (Arithmetic Progression Covers of Squares)**:
   - Formalizes `squaresUpTo`, `arithProg`, `IsSquareArithProgCover`, and Erdős's covering quantity `erdosSquareCoverCost`, together with the interval cover ($F(\mathcal{Q}_N) \le N$) and piecewise length-$2$ cover ($F(\mathcal{Q}_N) \le 2N$).
   - Proves Sárközy's theorem unconditionally (`exists_erdosSquareCoverCost_gt_sarkozy`: $F(\mathcal{Q}_N) > \frac{1}{700} \frac{N}{\log^2 N}$ for all sufficiently large $N$) via the prime residue-variance large sieve (`LargeSieve.prime_residue_variance_large_sieve`), Chebyshev's lower bound (`Chebyshev.pi_ge_of_four_le`), and the elementary distinct-prime-divisor bound (`Nat.hasRobinPrimeFactorBound_four`).
   - Proves the divisor-constrained square-intersection bound (`card_squaresUpTo_inter_arithProg_le_of_divisors` for $k \ge 2$ and `card_squaresUpTo_inter_arithProg_le_of_divisors_log` for all $k \ge 1, N \ge 2$) and the divisor-constrained lower bound `erdosSquareCover_cost_ge_of_divisor_bound` ($T \sum_{i=1}^T k_i \ge \frac{N}{4K\log N}$) for all $N \ge 2$.
2. **Section 2 (Quasi-Progression Covers of Squares)**:
   - Formalizes `consecutiveGaps`, `IsQuasiProgOfOrder`, `IsStepPairQuasiProg`, `IsBoundedStepPairQuasiProg`, `IsQuasiProgSquareCover`, and `quasiProgSquareCoverCost`.
   - Constructs explicit step-pair quasi-progression covers (`exists_isStepPairQuasiProg_cover_squares_Icc`) and proves $G(\mathcal{Q}_N) < \frac{\sqrt[4]{3}}{2}\frac{2^{3/4}}{2^{3/4} - 1} N^{3/4}\log_2 N$ for all $N \ge 2$ (`quasiProgSquareCoverCost_lt`), alongside exact evaluations $G(\mathcal{Q}_2) = 1$ and $G(\mathcal{Q}_4) = 2$.
3. **Section 3 (Shrinking Polynomials and Bounded Quasi-Progressions)**:
   - Formalizes `IsEtaDensePrimeSet`, `modPrimeValueSet`, `IsEtaMuShrinkingPoly`, `IsShrinkingPoly`, `natValueSetUpTo`, `IsBoundedQuasiProgCover`, and `quasiProgPolyCoverCost`.
   - Proves prime density in arithmetic progressions $p \equiv 1 \pmod d$ (`isEtaDensePrimeSet_primes_modEq_one`), proves that $X^n$ ($n \ge 2$) and $X^3 + X$ are shrinking (`isShrinkingPoly_X_pow`, `isShrinkingPoly_X_cubed_add_X`), establishes $|f_N| \sim (N/\mathrm{lc}(f))^{1/d}$ (`exists_card_natValueSetUpTo_bounds`) and the singleton cover upper bound (`exists_quasiProgPolyCoverCost_upper_singleton`).
   - Proves the main bounded quasi-progression lower bound for general positive leading-coefficient shrinking polynomials (`quasiProgPolyCoverCost_lower_asymptotic`), the exact monic specialization (`quasiProgPolyCoverCost_lower_asymptotic_monic` with constant $C' = \frac{(1-\mu)^2 \eta^2}{200}$), and concrete instantiations for $X^n$ ($n \ge 2$) and $X^3 + X$.

*(Note: The informal remark on lines 213–215 regarding $N^\varepsilon$ extra gaps and the background literature citation on generic degree-$d$ residue sizes on line 230 are informal commentary rather than formal results.)*

## Section-to-Module Mapping

| Source Section (`main.tex`) | Lean Module | Key Declarations (`Papers.arxiv_2302_00408.*`) |
|:--- |:--- |:--- |
| Sections 1–2 definitions | [`Defs.lean`](Papers/arxiv_2302_00408/Defs.lean) | `squaresUpTo`, `arithProg`, `erdosSquareCoverCost`, `IsStepPairQuasiProg`, `IsBoundedStepPairQuasiProg`, `quasiProgSquareCoverCost` |
| Section 3 definitions | [`ShrinkingDefs.lean`](Papers/arxiv_2302_00408/ShrinkingDefs.lean) | `IsEtaDensePrimeSet`, `modPrimeValueSet`, `IsEtaMuShrinkingPoly`, `IsShrinkingPoly`, `natValueSetUpTo`, `IsBoundedQuasiProgCover`, `quasiProgPolyCoverCost` |
| Section 1 & Subsection 1.1 | [`SarkozyDivisor.lean`](Papers/arxiv_2302_00408/SarkozyDivisor.lean) | `isSquareArithProgCover_piecewise`, `exists_erdosSquareCoverCost_gt_sarkozy`, `card_squaresUpTo_inter_arithProg_le_of_divisors`, `erdosSquareCover_cost_ge_of_divisor_bound` |
| Section 2 | [`QuasiProgSquares.lean`](Papers/arxiv_2302_00408/QuasiProgSquares.lean) | `exists_isStepPairQuasiProg_cover_squares_Icc`, `quasiProgSquareCoverCost_lt`, `quasiProgSquareCoverCost_two`, `quasiProgSquareCoverCost_four` |
| Section 3 (examples & value-set bounds) | [`ShrinkingExamples.lean`](Papers/arxiv_2302_00408/ShrinkingExamples.lean) | `isEtaDensePrimeSet_primes_modEq_one`, `isShrinkingPoly_X_pow`, `isShrinkingPoly_X_cubed_add_X`, `exists_card_natValueSetUpTo_bounds`, `exists_quasiProgPolyCoverCost_upper_singleton` |
| Section 3 (main theorem) | [`ShrinkingCover.lean`](Papers/arxiv_2302_00408/ShrinkingCover.lean) | `card_arithProg_inter_natValueSetUpTo_le`, `card_boundedQuasiProg_inter_natValueSetUpTo_le`, `quasiProgPolyCoverCost_lower_asymptotic`, `quasiProgPolyCoverCost_lower_asymptotic_monic` |
| Formalization notes counterexamples | [`ErrataCounterexamples.lean`](Papers/arxiv_2302_00408/ErrataCounterexamples.lean) | `counterexample_lemma1_3_k_eq_one`, `counterexample_proof_line189_dyadic_omission`, `counterexample_proof_line209_factor`, `counterexample_thm3_1_neg_leadingCoeff`, `counterexample_thm3_1_mu_gt_one`, `counterexample_proof_line294_nonmonic`, `counterexample_proof_line273_primorial` |
| Umbrella export | [`Papers/arxiv_2302_00408/`](Papers/arxiv_2302_00408/) | Re-exports all modules above |

See `## Formalization Notes` for documented statement and proof discrepancies in the compiled source.
