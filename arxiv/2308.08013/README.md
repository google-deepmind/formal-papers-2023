# Formalization of `arxiv-2308.08013`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Paper**: Ronnie Pavlov, *Minimal zero entropy subshifts can be unrestricted along any sparse set* (`psarnakv4.tex`).

**Umbrella module**: `Papers.arxiv_2308_08013` (`Papers/arxiv_2308_08013/`).

## Formalization Notes

Source file: `psarnakv4.tex` (Ronnie Pavlov, *Minimal zero entropy subshifts can be unrestricted along any sparse set*).

Each genuine mathematical oversight or omitted boundary hypothesis in the source is documented below: (1) exact `.tex` location, (2) mathematical explanation of the counterexample, (3) compiling Lean disproof (using only standard Lean axioms) satisfying all remaining original hypotheses, and (4) sharp amended Lean theorem.

---

### Note 1: Empty Alphabet $A = \varnothing$ in Theorem 5

1. **Exact `.tex` location**: `psarnakv4.tex`, Abstract (line 49: "finite set $A$") and Section 1, Theorem 5 (line 110: "any finite alphabet $A$"). Note that the proof in Section 3 (line 157) implicitly assumes $A \neq \varnothing$ by writing "$w_0 = 0$ (which we assume without loss of generality to be in $A$)".
2. **Mathematical counterexample**: When $A = \varnothing$, the ambient shift space $A^{\mathbb{Z}}$ is empty, so every subshift $X \subseteq A^{\mathbb{Z}}$ is empty. An empty subshift cannot be minimal (a compact metric topological dynamical system and a forward-minimal subset must be nonempty, and for any non-empty assignment target or Bowen–Dinaburg cover entropy convention $h_{\mathrm{top}}(\sigma, \varnothing) = \bot \neq 0$, zero entropy also fails).
3. **Compiling Lean disproofs** (`Papers/arxiv_2308_08013/Sharpness.lean`):
   - `Papers.arxiv_2308_08013.not_isMinimalSubset_subshift_of_isEmpty`
   - `Papers.arxiv_2308_08013.not_exists_minimal_subshift_of_isEmpty`
   - `Papers.arxiv_2308_08013.coverEntropy_subshift_ne_zero_of_isEmpty`
   - `Papers.arxiv_2308_08013.not_exists_zeroEntropy_subshift_of_isEmpty`
4. **Sharp amended Lean theorems** (`Papers/arxiv_2308_08013/BlockConcatenation.lean`, `CorrelationRealization.lean`):
   - `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_unrestricted_int` (adding `[Nonempty A]`)
   - `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_unrestricted_on` (adding `[Nonempty A]`)
   - `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_unrestricted_seq` (adding `[Nonempty A]`)
   - `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_unrestricted_seq_int` (adding `[Nonempty A]`)

---

### Note 2: Singleton Alphabet $|A| = 1$ (and Base-$2$ Typo) in Banach-Density Sharpness Remark

1. **Exact `.tex` location**: `psarnakv4.tex`, Section 3, Remark 6 (lines 217–225). Line 220 writes $|L_{|I_n|}(X)| \ge 2^{|S \cap I_n|} > |A|^{\alpha |I_n| / 2}$ (with a typographical base $2$ in place of $|A|$), and line 222 asserts $\alpha (\ln |A|) / 2 > 0$ for $\alpha = d^*(S) > 0$ without excluding $|A| = 1$.
2. **Mathematical counterexample**: When $|A| = 1$ (`[Subsingleton A] [Nonempty A]`), $\ln |A| = \ln 1 = 0$. For $S = \mathbb{N}$, $d_{\mathbb{N}}^*(S) = 1 > 0$, yet the full shift $X = A^{\mathbb{Z}}$ is a single fixed point, hence minimal, of zero topological entropy ($h_{\mathrm{top}}(\sigma, X) = \ln 1 = 0$), and realizes every map $u : \mathbb{N} \to A$ along $\mathbb{N}$.
3. **Compiling Lean disproof** (`Papers/arxiv_2308_08013/Sharpness.lean`):
   - `Papers.arxiv_2308_08013.exists_subsingleton_minimal_zeroEntropy_unrestricted_univ`
4. **Sharp amended Lean theorems** (`Papers/arxiv_2308_08013/Sharpness.lean`):
   - `Papers.arxiv_2308_08013.nat_card_pow_le_biComplexity_of_unrestricted` (exact base $|A|^{|S \cap [k, k+n)|} \le p_X(n)$ valid for all finite nonempty $A$)
   - `Papers.arxiv_2308_08013.mul_log_card_le_coverEntropy_of_unrestricted` ($d_{\mathbb{N}}^*(S) \log |A| \le h_{\mathrm{top}}(\sigma, X)$ for all finite nonempty $A$)
   - `Papers.arxiv_2308_08013.half_mul_log_card_lt_coverEntropy_of_pos_upperBanachDensityNat` and `Papers.arxiv_2308_08013.coverEntropy_ne_zero_of_pos_upperBanachDensityNat` (adding `[Nontrivial A]`, i.e., $|A| \ge 2$)

---

### Note 3: Injectivity of Sequence Enumeration $n \mapsto s_n$ in Theorem 5

1. **Exact `.tex` location**: `psarnakv4.tex`, Abstract (lines 49–50: "$S = \{s_1, s_2, \ldots\} \subset \mathbb{N}$ ... $x_u(s_n) = u(n)$ for all $n \in \mathbb{N}$") and Section 1, Theorem 5 (lines 110–111: "$x_u(s_n) = u(n)$ for all $s \in S$").
2. **Mathematical counterexample**: Treating $n \mapsto s_n$ as a sequence $s : \mathbb{N} \to \mathbb{N}$ requires $s$ to be injective whenever $|A| \ge 2$: if $s(n_1) = s(n_2)$ for $n_1 \neq n_2$ and $a \neq b$ in $A$, choosing $u(n_1) = a$ and $u(n_2) = b$ requires $a = x_u(s(n_1)) = x_u(s(n_2)) = b$, a contradiction. (Equivalently, indexing $u$ directly by elements $s \in S$ requires no injectivity hypothesis.)
3. **Compiling Lean disproof** (`Papers/arxiv_2308_08013/Sharpness.lean`):
   - `Papers.arxiv_2308_08013.not_exists_unrestricted_seq_of_not_injective`
4. **Sharp amended Lean theorems** (`Papers/arxiv_2308_08013/BlockConcatenation.lean`, `CorrelationRealization.lean`):
   - Set-indexed form (no injectivity needed): `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_unrestricted_on`
   - Sequence-indexed forms (adding `Function.Injective s`): `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_unrestricted_seq` and `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_unrestricted_seq_int`

---

### Note 4: Omitted Eventual Injectivity of $p$ in Section 1 Correlation Realization

1. **Exact `.tex` location**: `psarnakv4.tex`, Section 1 (lines 114–125: "Even if $p$ is only assumed to have range of zero Banach density ... $\frac{1}{N}\sum_{n=1}^N \rho(n) f(\sigma^{p(n)} x_u) = \dots = \frac{1}{N}\sum_{n=1}^N |\rho(n)|$"). Note that in the post-`\end{document}` Corollary (line 250), the author explicitly restores "eventually strictly increasing $p : \mathbb{N} \to \mathbb{N}_0$".
2. **Mathematical counterexample**: Take the constant sequence $p(n) = 0$ and alternating weights $\rho(n) = (-1)^n$. Then $\mathrm{range}(p) = \{0\}$ is finite so $d_{\mathbb{N}}^*(\mathrm{range}(p)) = 0$, and $\frac{1}{N}\sum_{n=1}^N |\rho(n)| = 1 \to 1 > 0$. Yet for *every* topological space $X$, homeomorphism $T : X \simeq_t X$, point $x_0 \in X$, and observable $f \in C(X, \mathbb{R})$, one has $\bigl|\frac{1}{N}\sum_{n=1}^N \rho(n) f(T^{p(n)} x_0)\bigr| = \frac{|f(x_0)|}{N} \bigl|\sum_{n=1}^N (-1)^n\bigr| \le \frac{|f(x_0)|}{N} \to 0$. Assigning $x_u(p(n)) = \mathrm{sgn}(\rho(n))$ for large $n$ requires $p$ to be eventually injective (`∃ M : ℕ, (Set.Ici M).InjOn p`).
3. **Compiling Lean disproof** (`Papers/arxiv_2308_08013/Sharpness.lean`):
   - `Papers.arxiv_2308_08013.exists_zeroBanachRange_posMean_forall_tds_tendsto_zero`
4. **Sharp amended Lean theorems** (`Papers/arxiv_2308_08013/CorrelationRealization.lean`):
   - Under sharp eventual injectivity `∃ M : ℕ, (Set.Ici M).InjOn p`: `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_correlation_of_injOn`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_pos_ereal_limsup_correlation`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_pos_real_limsup_correlation`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_moebius_six_div_pi_sq`
   - Under `∃ M : ℕ, StrictMonoOn p (Set.Ici M)` (matching line 250 verbatim): `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_finTwo_limsup_eq_of_strictMonoOn`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_tds_limsup_eq_of_strictMonoOn`

---

### Note 5: Unbounded $\rho : \mathbb{N} \to \mathbb{Z}$ in Positive-Upper-Density Equivalence (Line 114)

1. **Exact `.tex` location**: `psarnakv4.tex`, Section 1 (line 114: "$\rho : \mathbb{N} \to \mathbb{Z}$ is only assumed to have $\limsup \frac{1}{N} \sum_{n=1}^N |\rho(n)| > 0$ (equivalently, $\rho$ takes nonzero values on a set of positive upper density)").
2. **Mathematical counterexample**: For arbitrary unbounded $\rho : \mathbb{N} \to \mathbb{Z}$, the forward implication $(\Rightarrow)$ does not hold even when the Cesàro means are bounded above. Define $\rho(n) = n$ if $n = 2^k$ ($k \in \mathbb{N}$) and $\rho(n) = 0$ otherwise. For every $N \ge 1$ with $2^k \le N < 2^{k+1}$, $\frac{1}{N}\sum_{n=1}^N |\rho(n)| = \frac{2^{k+1} - 1}{N} < 2$, while along $N = 2^k$ the Cesàro mean is $\frac{2^{k+1} - 1}{2^k} \ge 1$, so the real $\limsup$ lies in $[1, 2]$ and is strictly positive. However, the support $\{n \in \mathbb{N} \mid \rho(n) \neq 0\} = \{2^k \mid k \in \mathbb{N}\}$ has exponentially growing gaps $2^{k+1} - 2^k = 2^k \to \infty$, hence zero upper Banach density and zero upper natural density. The reverse implication $(\Leftarrow)$ holds unconditionally, and the full equivalence $(\Leftrightarrow)$ holds when $\rho$ is uniformly bounded (`∃ B : ℕ, ∀ n, (ρ n).natAbs ≤ B`, such as $\rho = \mu$).
3. **Compiling Lean disproof** (`Papers/arxiv_2308_08013/CorrelationRealization.lean`):
   - `Papers.arxiv_2308_08013.exists_int_seq_pos_bdd_limsup_and_upperBanachDensityNat_support_eq_zero`
4. **Sharp amended Lean theorems** (`Papers/arxiv_2308_08013/CorrelationRealization.lean`):
   - Unconditional $(\Leftarrow)$: `Papers.arxiv_2308_08013.pos_ereal_limsup_abs_cesaro_of_pos_upperNaturalDensity`, `Papers.arxiv_2308_08013.pos_real_limsup_abs_cesaro_of_pos_upperNaturalDensity_of_bddAbove`
   - Uniformly bounded $(\Leftrightarrow)$: `Papers.arxiv_2308_08013.pos_limsup_abs_cesaro_iff_pos_upperNaturalDensity_of_bdd`

---

### Note 6: Degree-$1$ Nonconstant Polynomials in Gap-Growth Claim (Line 98)

1. **Exact `.tex` location**: `psarnakv4.tex`, Section 1 (line 98: "Theorem 3 clearly applies to any sequence $w_n = p(n)$ for a nonconstant polynomial $p : \mathbb{N} \to \mathbb{N}_0$ (possibly omitting finitely many terms) ... disproving the Polynomial Sarnak Conjecture for every nonconstant $p$").
2. **Mathematical counterexample**: Every degree-$1$ polynomial $P(n) = a n + b$ with $a = P.\mathrm{coeff}\,1 \ge 1$ is nonconstant and strictly increasing, yet its consecutive differences satisfy $P(n + 1) - P(n) = a$ identically while $P(n + 1) = a(n + 1) + b \to \infty$. Thus for *every* $d \in \mathbb{N}$ and every index shift $M \in \mathbb{N}$, $P(n + 1) < (P(n + 1) - P(n))^{d + 1} = a^{d + 1}$ fails for all $n \ge a^{d + 1}$, and $d_{\mathbb{N}}^*(P(\mathbb{N})) = 1 / a > 0$ (so no zero-entropy subshift over a nontrivial alphabet can be unrestricted along $P(\mathbb{N})$ either; indeed, Möbius disjointness along linear progressions $a n + b$ is equivalent to Sarnak's open conjecture rather than false). Theorem 3's gap condition holds for $P \in \mathbb{N}[X]$ if and only if $\deg P \ge 2$ (`(2 : WithBot ℕ) ≤ P.degree`), which already suffices to refute `Dynamics.PolynomialSarnakConjecture` unconditionally via $P(X) = X^2$.
3. **Compiling Lean disproofs** (`Papers/arxiv_2308_08013/SparseGrowth.lean`):
   - `Papers.arxiv_2308_08013.strictMono_eval_of_degree_eq_one`
   - `Papers.arxiv_2308_08013.not_isPavlovGapGrowth_eval_of_degree_eq_one`
   - `Papers.arxiv_2308_08013.not_isStrictPavlovGapGrowth_eval_shift_of_degree_eq_one`
   - `Papers.arxiv_2308_08013.upperBanachDensityNat_range_eval_eq_inv_of_degree_eq_one`
   - `Papers.arxiv_2308_08013.coverEntropy_ne_zero_of_unrestricted_eval_of_degree_eq_one`
4. **Sharp amended Lean theorems** (`Papers/arxiv_2308_08013/SparseGrowth.lean`, `CorrelationRealization.lean`):
   - `Papers.arxiv_2308_08013.exists_isStrictPavlovGapGrowth_eval_succ_of_two_le_degree`
   - `Papers.arxiv_2308_08013.exists_isPavlovGapGrowth_eval_of_two_le_degree`
   - `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_moebius_poly_six_div_pi_sq`
   - `Papers.arxiv_2308_08013.not_polynomialSarnakConjecture`, `Papers.arxiv_2308_08013.not_polynomialSarnakConjectureUniv`

---

### Note 7: Incompatibility of Topological Mixing and Distality on $\mathbb{T}^{2d+4}$ (Theorem 3 vs. Remark 4(1))

1. **Exact `.tex` location**: `psarnakv4.tex`, Section 1, Theorem 3 (line 83: "topologically mixing zero entropy map $S$ on $\mathbb{T}^{2d+4}$") together with Remark 4(1) (line 92: "The map $S$ is **distal**, meaning that for all $x \neq y$, $\{d(T^n x, T^n y)\}_n$ is bounded away from $0$"). (Line 83 also contains the typographical slip $\mathbb{T} := \mathbb{Z}/\mathbb{N}$ for $\mathbb{R}/\mathbb{Z}$.)
2. **Mathematical counterexample**: On *any* nontrivial compact metric space $(X, d)$ — and in particular on the $(2d + 4)$-torus $\mathbb{T}^{2d+4} = (\mathbb{R}/\mathbb{Z})^{2d+4}$ (`UnitAddTorus (Fin (2 * d + 4))`) for every $d \in \mathbb{N}$ — no continuous self-map or homeomorphism $S$ can be simultaneously topologically mixing and distal. Indeed, if $S$ is continuous and topologically mixing, then for every $k \in \mathbb{N}$ the open set $W_k = \bigcup_{n \in \mathbb{N}} \{(x, y) \in X \times X \mid d(S^n x, S^n y) < \frac{1}{k+1}\}$ is dense in $X \times X$ (given nonempty open $U, V \subseteq X$ and any ball $B$ of radius $\frac{1}{2(k+1)}$, topological mixing sends both $U$ and $V$ into $B$ at a common large time $n$). By the Baire category theorem on the compact metric space $X \times X$, $\bigcap_{k \in \mathbb{N}} W_k$ is dense, hence meets $B(a, r) \times B(b, r)$ for distinct $a \neq b$ in $X$ with $r = d(a, b) / 2 > 0$, producing $x \neq y$ with $\inf_{n \in \mathbb{N}} d(S^n x, S^n y) = 0$. (Note: Theorem 3 is cited background from `[PavlovThesis]` explicitly marked by the author on line 86 as not used in the proof of the paper's results.)
3. **Compiling Lean disproofs** (`Papers/arxiv_2308_08013/SparseGrowth.lean`):
   - `Papers.arxiv_2308_08013.exists_ne_proximal_of_isTopologicallyMixing`
   - `Papers.arxiv_2308_08013.not_isDistal_nat_of_isTopologicallyMixing`
   - `Papers.arxiv_2308_08013.not_forall_ne_exists_pos_forall_le_dist_of_isTopologicallyMixing`
   - `Papers.arxiv_2308_08013.not_isDistal_int_of_isTopologicallyMixing`
   - `Papers.arxiv_2308_08013.not_exists_continuous_mixing_and_distal_unitAddTorus`
   - `Papers.arxiv_2308_08013.not_exists_homeomorph_mixing_and_distal_unitAddTorus`
4. **Sharp repaired replacement**: Theorem 5 (proved unconditionally under standard Lean axioms in `BlockConcatenation.lean`) together with `SparseGrowth.lean`'s subsumption theorem `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_moebius_of_isPavlovGapGrowth` (proved under standard Lean axioms) establishes minimal zero-entropy counterexamples along every sequence satisfying `IsPavlovGapGrowth` (as well as slower quasilinear sequences such as $\lfloor n \ln n \rfloor$) without relying on the inconsistent mixing-plus-distality assertion of Theorem 3 + Remark 4(1).

---

### Minor Exposition & Proof-Step Adjustments (No Theorem Statement Change Needed)

- **Section 3, lines 177–179 (inductive entropy constant)**: In the proof of Theorem 5, $m_0 = 1$ does not satisfy $m_0 > 12(\ln 2)(4/3)^0 \approx 8.317$, and $1 \le \ln |A|$ fails for $|A| \in \{1, 2\}$. In `BlockConcatenation.lean` (`log_ncard_pavlovWordSet_div_le`), replacing the inductive constant $\ln |A|$ by $C = \ln |A| + 12 \ln 2 + 1$ makes $\frac{\ln |A_k|}{m_k} \le C (3/4)^k$ hold unconditionally for all $k \ge 0$ and all $|A| \ge 1$ without altering the statement of Theorem 5.
- **Section 3, line 210 ($S = \varnothing$ edge case)**: Line 210 invokes $S \neq \varnothing$ to ensure $S \cap (-0.5 m_k, 0.5 m_k) \neq \varnothing$ for large $k$. Internally augmenting $S$ to $S' = S \cup \{0\}$ (`augSet S` in `BlockConcatenation.lean`) preserves zero upper Banach density and ensures $0 \in S' \cap [-r_k, r_k]$ at every scale $k \ge 0$, so Theorem 5 holds even when $S = \varnothing$ with zero `S.Nonempty` hypothesis.

## Source & Attribution

- **Title**: *Minimal zero entropy subshifts can be unrestricted along any sparse set*
- **Author(s)**: Ronnie Pavlov
- **Copyright**: Copyright © 2023 Ronnie Pavlov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.08013 (`arXiv:2308.08013v1`); DOI: https://doi.org/10.1017/etds.2024.42; Ergod. Th. Dynam. Sys. 45 (2025) 566-572
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Open conjectures**: None assumed. `Dynamics.SarnakConjecture` (Sarnak 2010) and `Dynamics.PolynomialSarnakConjecture` (Eisner 2015, Conjecture 2.3) are formalized as canonical `Prop` definitions in `PaperLib.Dynamics.TopologicalEntropy.SarnakDisjointness`, and `Dynamics.PolynomialSarnakConjecture` (along with its universe-polymorphic counterpart `Dynamics.PolynomialSarnakConjectureUniv.{u}`) is unconditionally **disproved** in `Papers.arxiv_2308_08013.CorrelationRealization` (`not_polynomialSarnakConjecture`, `not_polynomialSarnakConjectureUniv`).

## Layer 3 (`PaperLib/`) Reusable Foundations Added

1. **`PaperLib.Dynamics.LatticeDensity.IntervalBanachDensity`** (`PaperLib/Dynamics/LatticeDensity`):
   - One-dimensional interval counts (`Dynamics.natIntervalCount`, `Dynamics.intIntervalCount`), maximal window counts, Fekete subadditivity, and convergent interval upper Banach densities `Dynamics.upperBanachDensityNat` on $\mathbb{N}$ and `Dynamics.upperBanachDensityInt` on $\mathbb{Z}$.
   - Exact bridges to `Dynamics.upperNaturalDensity`, `Nat.cast : ℕ → ℤ` image invariance (`Dynamics.upperBanachDensityInt_natCast_image`), and 1D symmetric cube-window Banach density `Dynamics.upperBanachDensityZN` (`Dynamics.upperBanachDensityZN_one_eq_upperBanachDensityInt`, `Dynamics.upperBanachDensityZN_piSet_one`).
   - Superlinear-gap zero-density criterion (`Dynamics.upperBanachDensityNat_range_eq_zero_of_tendsto_sub_atTop`), degree-$\ge 2$ polynomial zero-density theorem (`Dynamics.upperBanachDensityNat_range_eval_eq_zero_of_two_le_degree`), and separation witnesses ($2\mathbb{N}$, $\{n^2\}$, and $\overline{d}(S) = 0$ vs. $d_{\mathbb{N}}^*(S) = 1$).
2. **`PaperLib.Dynamics.TopologicalEntropy.SarnakDisjointness`** (`PaperLib/Dynamics/TopologicalEntropy`):
   - Two-sided subshift Fekete word-complexity convergence (`Dynamics.tendsto_twoSidedLogWordSeq_div`, `Dynamics.coverEntropy_twoSidedShift_eq_sInf`), `Subshift.biComplexity` bridge, subsequence zero-entropy criterion (`Dynamics.coverEntropy_twoSidedShift_subshift_eq_zero_of_subseq`), Gottschalk's compact forward-vs-two-sided minimality equivalence (`Dynamics.isMinimalSubset_univ_iff_nonempty_and_isMinimal`), and combinatorial metric uniformity bridge (`Dynamics.subshiftMetricSpace`, `Dynamics.coverEntropy_subshiftShiftHomeomorph`).
   - Elementary Dirichlet-hyperbola / divisor-square proof of $\frac{1}{N} \sum_{n=1}^N \mu(n)^2 \to \frac{6}{\pi^2}$ (`ArithmeticFunction.moebius_sq_eq_sum_div_sq`, `ArithmeticFunction.tendsto_sum_moebius_sq_div`).
   - Sequential and linear Möbius disjointness (`Dynamics.SatisfiesSeqSarnakDisjointness`, `Dynamics.SatisfiesSarnakDisjointness`), real-observable equivalence, factor/conjugacy descent, canonical `Prop` definitions `Dynamics.SarnakConjecture[Univ]` and `Dynamics.PolynomialSarnakConjecture[Univ]`, conditional recovery of $\frac{1}{N}\sum_{n=1}^N \mu(n) \to 0$, and positive-entropy counterexample on `ℤ → Fin 3`.

## Paper Modules (`Papers/arxiv_2308_08013/`)

| Module | Scope |
|:--- |:--- |
| `BlockConcatenation.lean` | Multi-scale Hahn–Katznelson block-concatenation subshift `pavlovSubshift`, forward & two-sided shift minimality, zero Bowen–Dinaburg entropy & factor-complexity limit, and Theorem 5 on `Set ℤ`, `Set ℕ`, and injective sequences `ℕ → ℕ` |
| `Sharpness.lean` | Banach-density entropy lower bounds ($p_X(n) \ge \lvert A \rvert^{\lvert S \cap [k, k+n) \rvert}$, $h_{\mathrm{top}}(\sigma, X) \ge d_{\mathbb{N}}^*(S) \log \lvert A \rvert > 0$ for $\lvert A \rvert \ge 2$), `Fin 3` sign-alignment correlation machinery, and boundary counterexamples |
| `CorrelationRealization.lean` | Abstract `ℤ`-indexed sequence form, unconditional end-to-end correlation realization over `Fin 3`, binary `Fin 2` & packaged compact-metric TDS realization of the post-`\end{document}` Corollary, Möbius $6/\pi^2$ correlation, refutation of `PolynomialSarnakConjecture[Univ]`, and bounded-vs-unbounded support-density equivalence & dyadic-spike disproof |
| `SparseGrowth.lean` | Pavlov gap-growth predicates (`IsStrictPavlovGapGrowth`, `IsPavlovGapGrowth`) & zero-density subsumption, polynomial $\deg \ge 2$ vs. $\deg = 1$ dichotomy, $\lfloor n^\beta \rfloor$ ($\beta > 1$, $\beta = 1.01$) vs. $\lfloor n \ln n \rfloor$ separation, positive asymptotic density of $\mu^{-1}(\{1\})$, and Baire-category disproof of mixing + distality on `UnitAddTorus (Fin (2 * d + 4))` |

## Source-to-Lean Correspondence (`psarnakv4.tex`)

| Source Item (`psarnakv4.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Abstract, $\mathbb{Z}$-indexed sequence realization (lines 48–50) | `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_unrestricted_seq_int` |
| Section 1, Conjecture 1 — Sarnak Conjecture (lines 61–66) | `Dynamics.SarnakConjecture`, `Dynamics.SarnakConjectureUniv`, `Dynamics.satisfiesSarnakDisjointness_iff_real` |
| Section 1, Conjecture 2 — Polynomial Sarnak Conjecture & unconditional refutation (lines 52, 71–80) | `Dynamics.PolynomialSarnakConjecture`, `Dynamics.PolynomialSarnakConjectureUniv`, `Papers.arxiv_2308_08013.not_polynomialSarnakConjecture`, `Papers.arxiv_2308_08013.not_polynomialSarnakConjectureUniv` |
| Section 1, Theorem 3 & Remark 4(1) — gap-growth class, subsumption, and mixing-vs-distality disproof (lines 82–96) | `Papers.arxiv_2308_08013.IsStrictPavlovGapGrowth`, `Papers.arxiv_2308_08013.IsPavlovGapGrowth`, `Papers.arxiv_2308_08013.isPavlovGapGrowth_iff_exists_shift`, `Papers.arxiv_2308_08013.upperBanachDensityNat_range_eq_zero_of_isPavlovGapGrowth`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_moebius_of_isPavlovGapGrowth`, `Papers.arxiv_2308_08013.not_exists_continuous_mixing_and_distal_unitAddTorus`, `Papers.arxiv_2308_08013.not_exists_homeomorph_mixing_and_distal_unitAddTorus` |
| Section 1, Polynomials ($\deg \ge 2$ vs. $\deg = 1$), $\mu^{-1}(\{1\})$ density, $\lfloor n^{1.01} \rfloor$, and $\lfloor n \ln n \rfloor$ separation (lines 98–106) | `Papers.arxiv_2308_08013.exists_isPavlovGapGrowth_eval_of_two_le_degree`, `Papers.arxiv_2308_08013.not_isPavlovGapGrowth_eval_of_degree_eq_one`, `Papers.arxiv_2308_08013.upperBanachDensityNat_range_eval_eq_inv_of_degree_eq_one`, `Papers.arxiv_2308_08013.eventually_le_half_card_moebius_eq_one_div`, `Papers.arxiv_2308_08013.not_tendsto_half_card_moebius_eq_one_div_zero`, `Papers.arxiv_2308_08013.exists_isPavlovGapGrowth_natFloorRpow`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_moebius_natFloorRpow_101_div_100`, `Papers.arxiv_2308_08013.not_isPavlovGapGrowth_natFloorMulLog`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_moebius_natFloorMulLog_six_div_pi_sq` |
| Section 1, Theorem 5 (lines 109–112) & Section 3 proof (lines 150–215) | `Papers.arxiv_2308_08013.pavlovSubshift`, `Papers.arxiv_2308_08013.isMinimal_subshiftShiftHomeomorph_pavlovSubshift`, `Papers.arxiv_2308_08013.isMinimalSubset_pavlovSubshift`, `Papers.arxiv_2308_08013.coverEntropy_pavlovSubshift`, `Papers.arxiv_2308_08013.coverEntropy_subshiftShiftHomeomorph_pavlovSubshift`, `Papers.arxiv_2308_08013.exists_mem_pavlovSubshift_eq_on`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_unrestricted_int`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_unrestricted_on`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_unrestricted_seq` |
| Section 1, Arbitrary-weight correlation realization & support-density analysis (lines 114–125) | `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_correlation_of_injOn`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_pos_ereal_limsup_correlation`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_pos_real_limsup_correlation`, `Papers.arxiv_2308_08013.pos_limsup_abs_cesaro_iff_pos_upperNaturalDensity_of_bdd`, `Papers.arxiv_2308_08013.exists_int_seq_pos_bdd_limsup_and_upperBanachDensityNat_support_eq_zero` |
| Section 1, Möbius correlation approaching $6 / \pi^2$ (lines 127–131) | `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_moebius_six_div_pi_sq`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_moebius_poly_six_div_pi_sq` |
| Section 2, Definitions — TDS, subshift, minimality, factor complexity, entropy, Banach density (lines 133–149) | `Dynamics.subshiftMetricSpace`, `Dynamics.subshiftShiftHomeomorph`, `Dynamics.coverEntropy_twoSidedShift_subshift`, `Papers.arxiv_2308_08013.tendsto_log_biComplexity_div_pavlovSubshift`, `Dynamics.upperBanachDensityNat`, `Dynamics.tendsto_posMaxNatIntervalCount_div` |
| Section 3, Remark 6 — Sharpness of zero Banach density (lines 217–225) | `Papers.arxiv_2308_08013.nat_card_pow_le_biComplexity_of_unrestricted`, `Papers.arxiv_2308_08013.mul_log_card_le_coverEntropy_of_unrestricted`, `Papers.arxiv_2308_08013.half_mul_log_card_lt_coverEntropy_of_pos_upperBanachDensityNat`, `Papers.arxiv_2308_08013.coverEntropy_ne_zero_of_pos_upperBanachDensityNat` |
| Post-`\end{document}` Corollary — Binary & packaged TDS positive-`limsup` realization (lines 249–268) | `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_subshift_finTwo_limsup_eq_of_strictMonoOn`, `Papers.arxiv_2308_08013.exists_minimal_zeroEntropy_tds_limsup_eq_of_strictMonoOn` |
