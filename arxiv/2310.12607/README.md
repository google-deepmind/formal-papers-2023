# Moment Generating Stirling Numbers of the First Kind and Applications

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Ludwig Frank, *Moment Generating Stirling Numbers of the first kind and Applications* ([`arXiv:2310.12607v1`](https://arxiv.org/abs/2310.12607v1)).

## Formalization Notes

All references below are to the compiled text of `main.tex` (`arXiv:2310.12607v1`, submitted `2023-10-19`). Five statement discrepancies were identified during formalization; each is verified with a compiling Lean counterexample on canonical mathematical objects satisfying the paper's standing hypotheses and accompanied by a proved amended statement.

### 1. Theorem 2.5(c), Eq. (2.22) (lines 188–189)

- **Source statement**: For nonnegative integer $k$ and $i \ge 0$,
  $$c_{i, 1, k} = (-1)^{i + 1} \binom{k + i - 1}{i} i!\, (H_{k + i - 1} - H_{k - 1}).$$
- **Note**: At $k = 0$, the index $k - 1 = -1$ falls outside the domain $n \ge 0$ of $H_n = \sum_{r=1}^n \frac{1}{r}$ (and the proof on lines 202–203 divides by $k$ and $(k - 1)!$). Moreover, for $k = 0$ and any $i \ge 1$, the binomial factor $\binom{0 + i - 1}{i} = \binom{i - 1}{i} = 0$ forces the right-hand side to equal $0$ regardless of any real value substituted for $H_{-1}$, whereas $c_{i, 1, 0} = s_{i, 1} = (-1)^{i - 1}(i - 1)! \ne 0$.
- **Lean counterexample**: `Papers.arxiv_2310_12607.not_theorem2_5_c_at_zero` in [`Papers/arxiv_2310_12607/Identities.lean`](Papers/arxiv_2310_12607/Identities.lean) verifies at $(i, k) = (1, 0)$ that $c_{1, 1, 0} = 1 \ne 0$ for every real surrogate $h \in \mathbb{R}$ in place of $H_{-1}$.
- **Amended formalization**: `Papers.arxiv_2310_12607.msn1Nat_one_right_natCast_pos` restricts the harmonic formula to positive integers $k \ge 1$, and `Papers.arxiv_2310_12607.msn1Nat_one_right_zero` records the $k = 0$ identity $c_{i, 1, 0} = s_{i, 1}$.

### 2. Theorem 2.6, Eq. (2.26) (lines 242–250)

- **Source statement**: $\sum_{r=0}^{i} c_{i, r, k_1} k_2^r = (k_1 - k_2)_i$.
- **Note**: The proof on line 249 evaluates $G_{i, k_1}(k_2) = F_i(k_2 - k_1) = (k_2 - k_1)_i$, which has the opposite difference order. At $i = 1, k_1 = 1, k_2 = 0$, the sum evaluates to $c_{1, 0, 1} = -1$, whereas $(k_1 - k_2)_1 = (1 - 0)_1 = 1$.
- **Lean counterexample**: `Papers.arxiv_2310_12607.not_theorem2_6_signed_swap` in [`Papers/arxiv_2310_12607/Identities.lean`](Papers/arxiv_2310_12607/Identities.lean) exhibits this inequality at $(i, k_1, k_2) = (1, 1, 0)$.
- **Amended formalization**: `Papers.arxiv_2310_12607.sum_msn1Nat_mul_pow` proves the identity with $(k_2 - k_1)_i$ (consistent with line 249 and Corollary 2.7(a)).

### 3. Corollary 2.12(b) (lines 390 and 400–404)

- **Source statement**: $\sum_{r=j}^{i} (i)_r (-1)^{i - r} c_{r, j, k} = c_{i, j, k + 1}$.
- **Note**: Line 89 defines the falling factorial $(x)_m = x(x - 1)\cdots(x - m + 1)$, so $(i)_r = \frac{i!}{(i - r)!}$. In the proof on lines 402–403, $\binom{i}{r} (i - r)! = \frac{i!}{r!}$ equals $(i)_{i - r}$ rather than $(i)_r$. At $(i, j, k) = (2, 1, 0)$, the printed sum $\sum_{r=1}^2 (2)_r (-1)^{2 - r} c_{r, 1, 0}$ equals $-4$, whereas $c_{2, 1, 1} = -3$.
- **Lean counterexample**: `Papers.arxiv_2310_12607.not_corollary2_12_b_descFactorial_index` in [`Papers/arxiv_2310_12607/Convolution.lean`](Papers/arxiv_2310_12607/Convolution.lean) proves this discrepancy at $(i, j, k) = (2, 1, 0)$.
- **Amended formalization**: `Papers.arxiv_2310_12607.sum_descFactorial_mul_neg_one_pow_mul_msn1Nat` proves $\sum_{r=j}^{i} (i)_{i - r} (-1)^{i - r} c_{r, j, k} = c_{i, j, k + 1}$.

### 4. Theorem 3.1(c), Eq. (3.7) (lines 464 and 480–482)

- **Source statement**: $M_m(X) = \sum_{j=0}^{m} \binom{m}{j} \cdot \frac{1}{j!} \cdot (M_1(X))^{m - j} \cdot C_j(X)$.
- **Note**: The factor $\frac{1}{j!}$ in line 464 is extraneous; the proof on lines 481–482 computes $\sum_{j=r}^m \frac{b_{m, j, 0}}{j!} c_{j, r, -M_1(X)} = \binom{m}{r} M_1(X)^{m - r}$ and concludes $\sum_{r=0}^m C_r(X) \binom{m}{r} M_1(X)^{m - r}$ without $\frac{1}{r!}$. For $X \sim \mathrm{Poisson}(1)$ at $m = 2$, $M_2(X) = 2$ while the expression with $\frac{1}{j!}$ evaluates to $1 + 0 + \frac{1}{2} = \frac{3}{2}$.
- **Lean counterexample**: `Papers.arxiv_2310_12607.not_theorem3_1_c_with_inv_factorial` in [`Papers/arxiv_2310_12607/Applications.lean`](Papers/arxiv_2310_12607/Applications.lean) verifies $M_2(X) \ne \frac{3}{2}$ on `Po(ℝ, 1)`.
- **Amended formalization**: `Papers.arxiv_2310_12607.moment_eq_sum_choose_centralMoment` (and `Papers.arxiv_2310_12607.moment_natCast_eq_sum_choose_centralMoment`) proves $M_m(X) = \sum_{j=0}^{m} \binom{m}{j} (M_1(X))^{m - j} C_j(X)$.

### 5. Phase-type raw moment formula, Eq. (3.8) (lines 500–503)

- **Source statement**: Under $P(X = 0) = 0$ for $X \sim \mathrm{PH}(\mathbf{p}, \mathbf{P})$,
  $$M_m(X) = \sum_{r=0}^{m} b_{m, r, 1} \cdot \mathbf{p} \cdot (\mathbf{P} \cdot (\mathbf{I} - \mathbf{P}))^r \cdot \mathbf{e}.$$
- **Note**: The inverse exponent $-1$ on $(\mathbf{I} - \mathbf{P})$ is omitted (compare line 506, which carries $(\mathbf{I} - \mathbf{P})^{-m}$). For the $1$-state geometric phase-type law with $\mathbf{p} = (1)$ and $\mathbf{P} = (1/2)$ (which satisfies $P(X = 0) = 0$, row-substochasticity, and $\rho(\mathbf{P}) = 1/2 < 1$), at $m = 1$ we have $M_1(X) = 2$ whereas $\sum_{r=0}^1 b_{1, r, 1}\, \mathbf{p} (\mathbf{P}(\mathbf{I} - \mathbf{P}))^r \mathbf{e} = 1 + \frac{1}{4} = \frac{5}{4}$.
- **Lean counterexample**: `Papers.arxiv_2310_12607.not_phaseType_moment_without_inv` in [`Papers/arxiv_2310_12607/Applications.lean`](Papers/arxiv_2310_12607/Applications.lean) proves this discrepancy on the $1$-state geometric distribution.
- **Amended formalization**: `Papers.arxiv_2310_12607.phaseType_moment_eq_sum_msn2Nat` and `Papers.arxiv_2310_12607.phaseType_moment_eq_sum_msn2Nat_of_measure_zero` establish the formula with $(\mathbf{P} (\mathbf{I} - \mathbf{P})^{-1})^r$.

## Source & Attribution

- **Title**: *Moment Generating Stirling Numbers of the first kind and Applications*
- **Author / Creator**: Ludwig Frank
- **Source**: [`arXiv:2310.12607v1`](https://arxiv.org/abs/2310.12607v1) (arXiv `math.CO`, submitted `2023-10-19`)
- **Copyright**: Copyright © 2023 Ludwig Frank (retained under CC BY 4.0)
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — canonical deed: <https://creativecommons.org/licenses/by/4.0/>, legalcode: <https://creativecommons.org/licenses/by/4.0/legalcode>
- **Disclaimer of Warranties**: The source paper and this adapted formalization are provided "as-is" without warranties of any kind (Section 5 of CC BY 4.0; see <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2310_12607/` and `Papers/arxiv_2310_12607/*.lean`), supporting reusable library modules, and `README.md` are an AI-generated mathematical formalization adapted from the source preprint.
- **Non-Endorsement Notice**: No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

- **Compiled source coverage**: Covers all formalizable definitions, lemmas, theorems, corollaries, and examples in compiled `main.tex` (Sections 2.1, 2.2, and 3) inside `namespace Papers.arxiv_2310_12607`. Five mathematical statement discrepancies in the source preprint are documented with compiling Lean counterexamples and proved adjusted formulations in `## Formalization Notes`.
- **Non-formalized prose**: The passing remark on Markov-chain recurrence times at the end of Section 3 (line 509, which states no explicit formula) and the two open research questions (lines 511–517) have no formal claims to state, while discrete phase-type distributions and their Markov-chain absorption hitting times are fully formalized.

## Module Architecture

| Module | Source correspondence | Key contents |
|:--- |:--- |:--- |
| [`Papers.arxiv_2310_12607.Basic`](Papers/arxiv_2310_12607/Basic.lean) | Section 2.1 (Eq. (2.1), Lemma 2.1, lines 69–87) and Section 2.2 (Eq. (2.40), line 338) | `msn1Nat`, `msn1`, `signedStirlingFirstZ`, `msn2Nat`, boundary and diagonal evaluations |
| [`Papers.arxiv_2310_12607.GeneratingFunctions`](Papers/arxiv_2310_12607/GeneratingFunctions.lean) | Section 2.1 (lines 88–173) | Ordinary generating polynomials `sn1GenPoly` / `msn1GenPoly`, Theorems 2.2–2.3, formal and real EGF `msn1EGF` (Theorem 2.4) |
| [`Papers.arxiv_2310_12607.Identities`](Papers/arxiv_2310_12607/Identities.lean) | Section 2.2 (lines 174–335) | Derivative extraction, Theorem 2.5 (with repaired harmonic formula and `∀ h` `k = 0` counterexample), amended Theorem 2.6, Corollary 2.7 (a)–(g), Theorem 2.8, Broder $r$-Stirling correspondence and cycle-partition transfer (Theorem 2.9) |
| [`Papers.arxiv_2310_12607.Inversion`](Papers/arxiv_2310_12607/Inversion.lean) | Section 2.2 (lines 336–367) | Second-kind parameter shifts, falling-Pochhammer basis expansions, two-sided MSN1–MSN2 inversion, and shifted binomial products (Theorem 2.10) |
| [`Papers.arxiv_2310_12607.Convolution`](Papers/arxiv_2310_12607/Convolution.lean) | Section 2.2 (lines 368–439) | Formal EGF multiplication and binomial convolution (Theorem 2.11), Corollary 2.12 (with repaired descending-factorial index and counterexample), parameter shift (Theorem 2.13 and Corollary 2.14) |
| [`Papers.arxiv_2310_12607.Applications`](Papers/arxiv_2310_12607/Applications.lean) | Section 3 (lines 440–508) | Moment conversions between raw, central, and falling-factorial moments (Theorem 3.1, repaired part (c) + Poisson counterexample), Poisson moments on `Po(ℝ, r)` (Example 3.2), and discrete phase-type moments (repaired Eq. (3.8) + geometric counterexample, Eq. (3.9), absorbing Markov-chain bridge) |
| [`Papers.arxiv_2310_12607`](Papers/arxiv_2310_12607/) | Full paper | Top-level umbrella re-exporting all six paper modules |

### Supporting Library Modules

- `PaperLib.Combinatorics.RStirlingFirst.Basic`: Broder's $r$-Stirling numbers of the first kind `Nat.rStirlingFirst` and the cycle-partition enumeration `Equiv.Perm.card_filter_orbitCount_pairwise_not_sameCycle` on `Equiv.Perm (Fin n)` via `TauCeti.orbitCount`.
- `PaperLib.Probability.Distributions.DiscretePhaseType.Basic`: discrete phase-type laws `ProbabilityTheory.discretePhaseTypePMF` and `ProbabilityTheory.discretePhaseTypeMeasure` for row-substochastic matrices with `P.perronRoot < 1`, together with the absorbing Markov-chain realization on `Option ι` (`absorbingTransitionMatrix`, `hasLaw_toNat_hittingAfter_markovChainLaw`).
- `PaperLib.Probability.Distributions.DiscretePhaseType.Moments`: binomial Neumann series, subcritical geometric tail decay, $L^q$ integrability of all orders, and exact falling-factorial, shifted falling-factorial, and forward-difference raw moment formulas for $\mathrm{PH}(p, P)$.
