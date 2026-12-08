# Metrical Properties of Weighted Products of Consecutive Lüroth Digits

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **arXiv:2306.06886v1** (2023-06-12), Adam Brown-Sarre, Gerardo González
Robert, and Mumtaz Hussain.

## Formalization Notes

The notes below record mathematical statement and proof discrepancies observed in the compiled
source `LurothPaper.tex` (`arXiv:2306.06886v1`, 2023-06-12) of
Brown-Sarre, González Robert, and Hussain, *"Metrical properties of weighted products of consecutive
Lüroth digits"*, together with their compiling Lean 4 counterexamples and amended formulations in
`namespace Papers.arxiv_2306_06886`. Every item below is proved under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Section 1, Theorem 1.3 (`\label{TEO:QZ:L}`, lines 120–135): $B^{2s}$ vs. $B^{s^2}$ in the Tan–Zhou Pressure Equation

- **Compiled source statement**: Lines 120–135 (citing Tan–Zhou 2021, Lemma 3.1) define $t = t(B)$
  for $1 < B < \infty$ as the unique solution of
  $$\sum_{d=2}^{\infty} \frac{1}{B^{2s} d^s (d - 1)^s} = 1,$$
  write $\dim_{\mathrm{H}} \mathcal{E}_{(1,1)}(\phi)$ in place of $\Psi$, and give $\frac{1}{1+b}$
  when $B = \infty$ without explicitly separating $b = \infty \mapsto 0$.
- **Note**: For $\mathbf{t} = (1, 1)$ and $s \in [0, 1]$, Theorem 1.6 (`twoWeightExp`) gives
  $f_{1, 1}(s) = s^2$ (`twoWeightExp_one_one_eq_sq`), not $2s$. Because $s^2 < s < 2s$ on
  $(1/2, 1)$, the literal $B^{2s}$ equation produces the smaller single-digit root
  $s(B^2) < s_0(B) = \dim_{\mathrm{H}} \mathcal{E}_{(1, 1)}(B)$ for every $B > 1$.
- **Compiling Lean counterexamples** (`Papers/arxiv_2306_06886/PairHausdorffDimension.lean`):
  - `singlePressureRoot_sq_lt_pairDimRoot_one_one`: proves `singlePressureRoot (B ^ 2) <
    pairDimRoot ![1, 1] B` for every $B > 1$.
  - `not_literalTanZhouTheorem`: concrete witness at $B = 2$ and $\Psi(n) = 2^n$ showing
    `ENNReal.ofReal s < dimH (pairOneOneLurothSet Ψ)` for the unique positive solution $s$ of the
    printed $B^{2s}$ series.
- **Formalized repair** (`PairHausdorffDimension.lean`): `twoWeightExp_one_one_eq_sq`,
  `genInfPressureRoot_sq_eq_pairDimRoot_one_one`, `existsUnique_tanZhou_repaired_root`, and
  `dimH_pairOneOneLurothSet_eq_*` (`one_of_lowerGrowthRate_eq_one`, `of_lowerGrowthRate_eq_ofReal`,
  `of_lowerGrowthRate_eq_top`, `half_of_top_one`, `of_top_ofReal`, `zero_of_top_top`).

### 2. Section 1, Single-Digit Tail Measure (lines 59–63): $1/m$ vs. $1/(m - 1)$

- **Compiled source statement**: Line 60 displays
  $$\lambda(\{x \in (0, 1] : d_n(x) \ge m\}) = \frac{1}{m}$$
  for all $n \in \mathbb{N}$ and $m \in \mathbb{N}_{\ge 2}$.
- **Note**: Since $\{x \in (0, 1] : d_1(x) \ge m\} = (0, \frac{1}{m - 1}]$ and $\lambda$ is
  $\mathcal{L}$-invariant on $(0, 1]$, the exact Lebesgue measure is $\frac{1}{m - 1}$ rather than
  $\frac{1}{m}$ (for instance, at $m = 2$, $d_n(x) \ge 2$ holds on all of $(0, 1]$, giving measure
  $1 \ne 1/2$).
- **Compiling Lean counterexample** (`Papers/arxiv_2306_06886/LurothBasics.lean`):
  `volumeReal_setOf_two_le_lurothDigit_one_ne_inv_two` ($m = 2$, $n = 1$).
- **Formalized repair** (`LurothBasics.lean`): `setOf_le_lurothFirstDigit_eq_Ioc`,
  `volume_setOf_le_lurothDigit`, `volumeReal_setOf_le_lurothDigit`.

### 3. Section 2, Proposition 2.1 (`\label{PROP:DIAMETER_INTERVALS}`, lines 254–260): Open vs. Half-Open Cylinder Intervals

- **Compiled source statement**: Line 259 displays $I_n(\mathbf{c}) = (\langle c_1, \dots, c_n
  \rangle, \langle c_1, \dots, c_n - 1 \rangle)$ as an open interval.
- **Note**: Under $1/d_1(x) < x \le 1/(d_1(x) - 1)$ (and as noted on line 235), Lüroth
  cylinders are half-open $(\alpha, \beta]$ intervals: for $n = 1$ and $c_1 = 2$, $x = 1$ satisfies
  $d_1(1) = 2$ and lies in $I_1(2) = (1/2, 1]$, whereas $1 \notin (1/2, 1)$.
- **Compiling Lean counterexample** (`Papers/arxiv_2306_06886/LurothBasics.lean`):
  `lurothCylinder_ne_Ioo_fin_one_two`.
- **Formalized repair** (`LurothBasics.lean`): `lurothCylinder_eq_Ioc`.

### 4. Section 3, Lemma 3.1 (`\label{TEO:PhilipBC}`, lines 274–294): Omitted Divergence Hypothesis or $+1$ Error Floor in Philipp's Lemma

- **Compiled source statement**: Lemma 3.1 asserts
  $$A(N, t) = \varphi(N) + \mathscr{O}\!\left(\sqrt{\varphi(N)} \log^{\frac{3}{2} + \varepsilon}
  \varphi(N)\right) \quad \text{for all } \varepsilon > 0$$
  without requiring $\sum_{n=1}^{\infty} \mu(E_n) = \infty$ (nor an additive $+1$ error floor as
  in Philipp 1967, Theorem 3).
- **Note**: When $\sum_{n=1}^{\infty} \mu(E_n) < \infty$ allows $\varphi(N) = 1$ for all
  $N \ge 2$, $\log \varphi(N) = 0$ annihilates the error bound, while $E_1 = (0, 1/2]$,
  $E_2 = (0, 1/4] \cup (1/2, 3/4]$, $E_n = \emptyset$ ($n \ge 3$) are independent events on
  $((0, 1], \lambda)$ satisfying $|A(N, t) - \varphi(N)| = 1$ on $(0, 1/4] \cup (3/4, 1]$ of
  measure $1/2$.
- **Compiling Lean counterexample** (`Papers/arxiv_2306_06886/PhilippBorelCantelli.lean`):
  `not_philipp_borel_cantelli_without_divergence`.
- **Formalized repairs** (`PhilippBorelCantelli.lean`): `philipp_borel_cantelli` (under
  $\sum_{n=1}^{\infty} \mu(E_n) = \infty$), `philipp_borel_cantelli_forall_lag`, and the
  unconditional $+1$-floor form `philipp_borel_cantelli_add_one`.

### 5. Section 3, Sharpness Remark for Theorem 1.4 (lines 666–689): $m = 1$ Series Divergence and Pointwise Bound $\exp(r^n) < 2^t$

- **Compiled source statement**: Lines 666–689 take arbitrary $m \in \mathbb{N}$ and $t > 0$, choose
  $0 < r < \min\{1, \frac{1}{t} \log 2\}$, define $\Psi_t(n) = \exp(r^n)$, and state both
  $\sum_{n=0}^{\infty} \frac{(\log \Psi_t(n))^{m-1}}{\Psi_t(n)^{1/t}} < \infty$ (lines 679–682)
  and $\exp(r^n) < 2^t$ for all $n \in \mathbb{N}$ (line 684).
- **Discrepancies**:
  1. For $m = 1$, $(\log \Psi_t(n))^0 = 1$ and $\Psi_t(n)^{-1/t} \to 1$, so the series diverges for
     every $t > 0$ and $0 < r < 1$ (only $m \ge 2$ gives convergence via $\sum r^{n(m-1)}$).
  2. The condition $r < \frac{1}{t}\log 2$ ensures $\exp(r) < 2^{1/t}$, not $\exp(r) < 2^t$: for
     $t = 1/2$ and $r = 4/5$, $r < \min\{1, 2 \log 2\}$ holds while $\exp(r^1) > 2^{1/2}$. Because
     $\Psi_t(n) \to 1 < 2^{mt}$, $\Psi_t(n) < 2^{mt}$ still holds eventually for every $m \ge 2$,
     $t > 0$, and $0 < r < 1$, preserving $\mathcal{E}_{(t, \dots, t)}(\Psi_t) = (0, 1]$.
- **Compiling Lean counterexamples** (`Papers/arxiv_2306_06886/LebesgueDichotomy.lean`):
  `not_summable_weightedPsiSeriesTerm_sharpnessPsi_fin_one`,
  `not_summable_weightedPsiSeriesTerm_sharpnessPsi_fin_one_witness` ($t = 1, r = 1/2$), and
  `sharpnessPsi_one_gt_two_rpow_half` ($t = 1/2, r = 4/5$).
- **Formalized repair** (`LebesgueDichotomy.lean`): `sharpness_liminf_gt_one_weightedLurothSet`
  (for all $m \ge 2$, $t > 0$, $0 < r < 1$).

### 6. Section 5.1, Pressure Monotonicity, Value at $s = 1$, and Finite-Sum Solvability (lines 830, 864, 966–976)

- **Compiled source statements**:
  1. Lemma 5.2 (`\label{Lemft0t1strictincre}`, line 830): states that $f_{t_0, t_1}$ is strictly
     increasing without specifying $s \ge 0$ (introduced in the proof on line 833).
  2. Line 864: prints $g^{\mathbf{t}}(1; B) = \sum_{d=2}^{\infty} \frac{1}{d(d - 1) B^{1/t_1}}$
     instead of $B^{f_{t_0, t_1}(1)}$.
  3. Unlabelled theorem (lines 966–976): states that for every $n \in \mathbb{N}$ there is a unique
     solution $s_n(B, f)$ of $\sum_{d=2}^n \frac{1}{d^s(d - 1)^s B^{f(s)}} = 1$.
- **Discrepancies**:
  1. On $\mathbb{R}$, $f_{1, 1}(-2) = 4 > 1 = f_{1, 1}(-1)$.
  2. At $s = 1$, $f_{t_0, t_1}(1) = \frac{1}{\max(t_0, t_1)}$ (`twoWeightExp_one`), which differs
     from $1 / t_1$ whenever $t_0 > t_1$ (e.g., $f_{2, 1}(1) = 1/2 \ne 1$).
  3. For $n \le B^{\inf_{s > 0} f(s)} + 1$ (and always for $n \le 2$), the finite sum is strictly
     less than $1$ for every $s > 0$: at $n = 2$, $B = 2$, the single summand is $(4 \cdot 2^{f(s)})^{-1}$
     or $2^{-s} 2^{-f(s)} < 1$, yielding no positive solution.
- **Compiling Lean counterexamples** (`Papers/arxiv_2306_06886/ExponentEquation.lean`):
  `not_strictMono_twoWeightExp_real`, `twoWeightExp_two_one_one_ne`,
  `no_pos_solution_genFinitePressure_two`, `no_pos_solution_finitePressure_two`.
- **Formalized repairs** (`ExponentEquation.lean`): `strictMonoOn_twoWeightExp` (on $[0, \infty)$),
  `twoWeightExp_one`, `infinitePressure_one_lt_one`, `genTruncPressureRoot_eq_zero_of_le`,
  `existsUnique_genTruncPressureRoot` (for $n > B^{\inf_{s > 0} f(s)} + 1$),
  `existsUnique_truncPairDimRoot` (for $n \ge 3$), and `tendsto_genTruncPressureRoot`.

### 7. Section 5.2.1, Ceiling Exponent and Critical Sum Estimate (lines 1023, 1051–1055)

- **Compiled source statements**:
  1. Line 1023 displays $\left\lceil \frac{B^n}{d_n^{t_0 / t_1}} \right\rceil - 1$ inside $|J_n(\mathbf{d})|$
     instead of $\left\lceil (B^n / d_n^{t_0})^{1 / t_1} \right\rceil - 1$ (line 1025 uses the intended
     ratio $d_n^{t_0 / t_1} / B^{n / t_1}$).
  2. Lines 1051–1055 bound $\sum_{d_n = 2}^{\lfloor A^{n / t_0} \rfloor} d_n^{-s(2 - t_0 / t_1)}
     \ll \max\left\{1, A^{\frac{n}{t_0}(1 - s(2 - t_0 / t_1))}\right\}$.
- **Discrepancies**:
  1. $B^n / d_n^{t_0 / t_1} \ne (B^n / d_n^{t_0})^{1 / t_1}$ when $t_1 \ne 1$.
  2. When $s(2 - t_0 / t_1) = 1$ (e.g., $t_0 = 1, t_1 = 2, s = 2/3 \in (1/2, 1)$), the right-hand
     maximum equals $1$ independently of $n$, whereas the harmonic partial sum up to
     $\lfloor A^{n / t_0} \rfloor$ diverges linearly in $n$ (requiring an extra factor $\mathscr{O}(n)$,
     which still preserves convergence of $\sum n q^n$ for $q < 1$ in the upper bound).
- **Compiling Lean counterexamples** (`Papers/arxiv_2306_06886/PairHausdorffDimension.lean`):
  `ceiled_quotient_exponent_ne` and `not_bounded_upper_cover_critical_sum`.
- **Formalized repair** (`PairUpperBound.lean`): `dimH_pairExpLurothSet_le_pairDimRoot` handles the
  critical exponent directly via the polynomial-times-exponential series bound.

### 8. Sections 5.2 & 5.2.4, Cantor Balance Equation and Digit Interval Displays (lines 1185, 1225)

- **Compiled source statements**:
  1. Line 1185 defines $A$ by $f_{t_0, t_1}(s) \log A = f_{t_0}(s) \log B$ and states $1 < A < B$.
  2. Line 1225 defines the Cantor digit condition at index $n_k$ by
     $\alpha_0^{n_k} A^{n_k / t_0} \le d_{n_k} \le 2 \alpha_0^{n_k}$, where $\alpha_0 = A^{1 / t_0}$.
- **Discrepancies**:
  1. Since $f_{t_0, t_1}(s) < s / t_0 = f_{t_0}(s)$ for $s \in (0, 1)$, $f_{t_0, t_1}(s) \log A =
     (s / t_0) \log B$ forces $B < A$ rather than $1 < A < B$; the intended relation is line 1078,
     $f_{t_0, t_1}(s) \log B = f_{t_0}(s) \log A$.
  2. Multiplying $\alpha_0^{n_k}$ by $A^{n_k / t_0} = \alpha_0^{n_k}$ yields $\alpha_0^{2 n_k} \le
     d_{n_k} \le 2 \alpha_0^{n_k}$, which is empty whenever $\alpha_0^{n_k} > 2$; lines 1292, 1474,
     and 1905 use the intended range $\alpha_0^{n_k} \le d_{n_k} \le 2 \alpha_0^{n_k}$.
- **Compiling Lean counterexamples** (`Papers/arxiv_2306_06886/PairHausdorffDimension.lean`):
  `lt_of_transposed_balance_eq` and `empty_cantorDigit_of_duplicated_alpha0_pow`.
- **Formalized repairs**: `balanceBase`, `one_lt_balanceBase_and_lt_B`,
  `cantorBase_bounds_and_identities` (`ExponentEquation.lean`), and `cantorDigitFinset`,
  `cantorSet_nonempty` (`CantorConstruction.lean`).

### 9. Section 5.2.4, Lemmas 5.13 & 5.14 (`\label{LE:TEO04:LB:BOLAS}`, lines 1625–1631, 1845–1958): Critical Exponent $s$ and Linear Bound $C'' r$

- **Compiled source statements**:
  1. Lemma 5.13 (`\label{LE:TEO04:LB:BOLAS}`, line 1628) claims a constant $C > 0$ such that
     $\mu(J_n(\mathbf{d})) \le C |J_n(\mathbf{d})|^s$ for all $n \ge 1$ and $\mathbf{d} \in D_n$
     at $s = s_M(B) \in (1/2, 1)$.
  2. Lemma 5.14 (line 1848) states $\mu(B(x; r)) \le C'' r$ for all $x \in E$ and $r \in (0, r_0)$
     (while its proof on lines 1881, 1899, 1956 targets $r^s$, and lines 1935, 1953 drop a factor
     $\alpha_0^{n_k}$ in $\mu(J_{n_k - 1}) / |I_{n_k - 1}|^s$).
- **Discrepancies**:
  1. Because $s > 1/2$, each prior jump index $j < k$ contributes a ratio
     $\asymp (\alpha_0 \alpha_1)^{(2s - 1) n_j}$ in $\mu(J_{n_k - 1}(\mathbf{d})) /
     |J_{n_k - 1}(\mathbf{d})|^s$, which diverges super-exponentially in $k$. Consequently, no
     uniform constant $C$ satisfies Lemma 5.13 at exponent $s$, and neither $\mu(B(x; r)) \le C'' r$
     nor $\mu(B(x; r)) \le C'' r^s$ holds uniformly on $E$.
  2. Replacing $s$ by any $s' \in (0, s)$ repairs both lemmas: the super-exponential spacing
     $k \sum_{j < k} n_j \le n_k$ yields normal-block decay $\alpha_0^{-(s - s') n_k}$ that
     absorbs all prior jump factors, giving $\mu(J_n(\mathbf{d})) \le C |J_n(\mathbf{d})|^{s'}$ and
     $\mu(B(x; r)) \le C'' r^{s'}$ for every $s' \in (0, s)$. Applying the Mass Distribution Principle
     to every $s' < s$ and letting $s' \uparrow s$ preserves $\dim_{\mathrm{H}} E \ge s = s_M(B)$.
- **Compiling Lean counterexamples**:
  - `not_cantorMeasure_fundamentalInterval_le_diam_rpow_self` (`CantorJumpMeasure.lean`),
  - `not_cantorMeasure_ball_le_rpow_self` and `not_cantorMeasure_ball_le_linear`
    (`CantorBallMeasure.lean`).
- **Formalized repairs**: `exists_cantorMeasure_fundamentalInterval_le_rpow`
  (`CantorIntervalBounds.lean`), `exists_cantorMeasure_ball_le_rpow`,
  `le_dimH_cantorSet_of_aux`, and `truncPairDimRoot_le_dimH_cantorSet` (`CantorBallMeasure.lean`).

### 10. Section 6, Conjecture 6.1 (lines 2109–2121): Missing $t_j$ Scaling Factor in the Higher-Weight Recurrence

- **Compiled source statement**: Lines 2110–2114 define
  $$f_{t_0, \dots, t_j}(s) = \frac{s f_{t_0, \dots, t_{j-1}}(s)}{t_j f_{t_0, \dots, t_{j-1}}(s) +
  \max\left\{0, s - \frac{2s - 1}{\max\{t_0, \dots, t_{j-1}\}}\right\}}$$
  (for $j \in \{2, \dots, m\}$, matching the $m = 2$ case only if shifted to $1 \le j \le m - 1$),
  conjecturing that for $m \ge 3$ and $1 < B < \infty$, $\dim_{\mathrm{H}} \mathcal{E}_{\mathbf{t}}(\Psi)$
  solves $\sum_{d=2}^{\infty} \frac{1}{d^s (d - 1)^s B^{f_{t_0, \dots, t_{m-1}}(s)}} = 1$.
- **Note**: The second term inside $\max\{0, \dots\}$ omits the factor $t_j$ before
  $\frac{2s - 1}{\max\{t_0, \dots, t_{j-1}\}}$. Since rescaling $(\mathbf{t}, \Psi) \mapsto
  (c \mathbf{t}, \Psi^c)$ leaves $\mathcal{E}_{c \mathbf{t}}(\Psi^c) = \mathcal{E}_{\mathbf{t}}(\Psi)$
  unchanged (`weightedLurothSet_scale`) while $B(\Psi^c) = B^c$, invariance requires
  $f_{c \mathbf{t}}(s) = f_{\mathbf{t}}(s) / c$. Without the $t_j$ factor, comparing $\mathbf{t}_1 =
  (1, 1, 1), \Psi_1(n) = 2^n$ with $\mathbf{t}_2 = (2, 2, 2), \Psi_2(n) = 4^n$ at $m = 3$ forces
  $s = 1/2$, contradicting $1/2 < s$.
- **Compiling Lean counterexample** (`Papers/arxiv_2306_06886/PairUpperBound.lean`):
  `not_literalHigherWeightConjecture` (counterexample to `LiteralHigherWeightConjecture`).
- **Formalization**: `bhkwWeightExp`, `bhkwWeightExp_scale`, and
  `HigherWeightDimensionConjecture` (`PairUpperBound.lean`), restoring the factor $t_j$ (matching
  Bakhtawar–Hussain–Kleinbock–Wang), together with unconditional Lean proofs at $m = 1, 2$
  (`dimH_weightedLurothSet_bhkw_fin_one`, `dimH_weightedLurothSet_bhkw_fin_two` in
  `PairHausdorffDimension.lean`).

## Source & Attribution

- **Title**: *Metrical properties of weighted products of consecutive L\"uroth digits*
- **Author(s)**: Adam Brown-Sarre, Gerardo González Robert, Mumtaz Hussain
- **Copyright**: Copyright © 2023 Adam Brown-Sarre, Gerardo González Robert, Mumtaz Hussain (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.06886 (`arXiv:2306.06886v1`, specifically `arXiv:2306.06886v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope

- **Namespace & entrypoint**: All declarations live strictly inside `namespace Papers.arxiv_2306_06886`
  under [`Papers/arxiv_2306_06886/`](Papers/arxiv_2306_06886/).
- **Axioms**: Every theorem, lemma, proposition, and counterexample in this formalization is proved
  **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero axiomatized
  external theorems and zero `sorry`s.
- **Open conjecture disclosure (Section 6)**: Conjecture 6.1 (arbitrary weight dimension $m \ge 3$
  when $1 < B < \infty$) is an open problem formalized as the `Prop` definition
  `HigherWeightDimensionConjecture` using the scaling-homogeneous BHKW recurrence `bhkwWeightExp`
  (after disproving the literal printed recurrence in `not_literalHigherWeightConjecture`), while
  its specializations to $m = 1$ and $m = 2$ are unconditionally proved under standard Lean axioms in
  `dimH_weightedLurothSet_bhkw_fin_one` and `dimH_weightedLurothSet_bhkw_fin_two`.
- **Statement discrepancies**: Verified discrepancies in `arXiv:2306.06886v1`—along with compiling
  Lean counterexamples on genuine carriers and proved amended theorems—are catalogued in
  `## Formalization Notes`.

---

## Architecture & Module Map

The formalization is organized into 16 focused Lean 4 modules under
`Papers/arxiv_2306_06886/`:

1. [`LurothBasics.lean`](Papers/arxiv_2306_06886/LurothBasics.lean): Lüroth digits $d_n$, the Lüroth map $\mathcal{L}$,
   symbolic map $\Lambda : \mathscr{D}^{\mathbb{N}} \to (0, 1]$ and topological non-conjugacy,
   cylinders $I_n(\mathbf{c})$ (Proposition 2.1), $\mathcal{L}$-invariance of Lebesgue measure and
   Jager–de Vroedt cylinder-pullback independence, limsup sets $\mathcal{E}(\Psi)$ and
   $\mathcal{E}_{\mathbf{t}}(\Psi)$, weight statistics $t, T, \ell(\mathbf{t})$, and lower growth
   rates $B, b$.
2. [`PhilippBorelCantelli.lean`](Papers/arxiv_2306_06886/PhilippBorelCantelli.lean): Rademacher–Menshov dyadic maximal
   inequality, Philipp's quantitative Borel–Cantelli lemma (Lemma 3.1, both divergent and $+1$
   amended forms + counterexample), level-$k$ cylinder zero–one law (Lemma 3.2), and the
   Borel–Bernstein dichotomy for $\mathcal{E}(\Psi)$ (Theorem 1.1).
3. [`WeightedTailSums.lean`](Papers/arxiv_2306_06886/WeightedTailSums.lean): Khinchin-type $m$-fold reciprocal-square tail
   integral (Lemma 3.3) and weighted discrete Lüroth tail sum asymptotics (Lemma 3.4).
4. [`LebesgueDichotomy.lean`](Papers/arxiv_2306_06886/LebesgueDichotomy.lean): weighted Lebesgue zero–one dichotomy for
   $\mathcal{E}_{\mathbf{t}}(\Psi)$ under $\liminf \Psi > 1$ (Theorem 1.4), plus sharpness of
   $\liminf \Psi > 1$ for $m \ge 2$ and Section 3 formalization notes witnesses.
5. [`ExponentEquation.lean`](Papers/arxiv_2306_06886/ExponentEquation.lean): two-weight exponent $f_{t_0, t_1}$ (Lemma 5.2),
   finite/infinite pressure series and truncated/infinite roots $s_n(B, f), s_0(B, f)$
   (Lemmas 5.3–5.4, Theorem 5.5), single-weight coincidence (Lemma 5.6), balance base $A \in (1, B)$,
   and Cantor parameter scaling identities (Lemma 5.11).
6. [`LuczakSingleDigit.lean`](Papers/arxiv_2306_06886/LuczakSingleDigit.lean): Łuczak-type Hausdorff dimension theorem
   $\dim_{\mathrm{H}} E(a, b) = \dim_{\mathrm{H}} \widetilde{E}(a, b) = \frac{1}{b + 1}$ for
   Lüroth digits (Lemma 4.1).
7. [`SingleDigitBlockTree.lean`](Papers/arxiv_2306_06886/SingleDigitBlockTree.lean): symbolic block concatenation,
   lexicographic separation, pigeonhole block selection, and sparse spike scheduling.
8. [`SingleDigitDimension.lean`](Papers/arxiv_2306_06886/SingleDigitDimension.lean): Shen's exponential Lüroth dimension
   $s(B)$, subsequence lower bound, continuity, and limits at $1^+$ and $\infty$ (Lemma 4.2).
9. [`ExtremeGrowthDimension.lean`](Papers/arxiv_2306_06886/ExtremeGrowthDimension.lean): Shen's Hausdorff dimension theorem
   for $\mathcal{E}(\Psi)$ (Theorem 1.2) and the extreme-growth regimes $B = 1$ and $B = \infty$
   for $\mathcal{E}_{\mathbf{t}}(\Psi)$ across all $m \ge 1$ (Theorem 1.5).
10. [`PairUpperBound.lean`](Papers/arxiv_2306_06886/PairUpperBound.lean): upper bound $\dim_{\mathrm{H}}
    \mathcal{E}_{\mathbf{t}}(\Psi) \le s_0(B)$, Case-1 lower bound
    $\frac{s_0(B)}{t_1} - \frac{2 s_0(B) - 1}{t_0} \le 0$ (Lemma 5.7), scaling counterexample for
    literal Conjecture 6.1, and repaired `HigherWeightDimensionConjecture`.
11. [`CantorConstruction.lean`](Papers/arxiv_2306_06886/CantorConstruction.lean): Mass Distribution Principle on
    $\mathbb{R}$ (Lemma 5.8), admissible jump sequences along arbitrary infinite sets, parameterized
    Cantor set $E \subseteq \mathcal{E}_{\mathbf{t}}(\Psi)$, fundamental intervals $J_n(\mathbf{d})$,
    length bounds, and inter-interval gaps $G_n(\mathbf{d})$ (Lemmas 5.9–5.10).
12. [`CantorMeasure.lean`](Papers/arxiv_2306_06886/CantorMeasure.lean): coordinate probability mass functions, infinite
    product measure $\nu$, pushforward probability measure $\mu = \Lambda_* \nu$ on $E$, and exact
    fundamental-interval measure formulas.
13. [`CantorJumpMeasure.lean`](Papers/arxiv_2306_06886/CantorJumpMeasure.lean): recursive jump-level measure estimate
    (Lemma 5.12), critical-exponent blowup disproving literal Lemma 5.13 at exponent $s$, and
    $s'$-exponent product ratio estimates for $s' \in (0, s)$.
14. [`CantorIntervalBounds.lean`](Papers/arxiv_2306_06886/CantorIntervalBounds.lean): repaired uniform fundamental-interval
    measure bound $\mu(J_n(\mathbf{d})) \le C |J_n(\mathbf{d})|^{s'}$ for every $s' \in (0, s)$
    (amended Lemma 5.13).
15. [`CantorBallMeasure.lean`](Papers/arxiv_2306_06886/CantorBallMeasure.lean): repaired ball measure bound
    $\mu(B(x; r)) \le C'' r^{s'}$ for $s' \in (0, s)$ (amended Lemma 5.14), disproofs of both
    linear ($r$) and critical ($r^s$) ball bounds, and $\dim_{\mathrm{H}} E \ge s_M(B)$.
16. [`PairHausdorffDimension.lean`](Papers/arxiv_2306_06886/PairHausdorffDimension.lean): Case-2 lower bound, complete
    proofs of Theorem 5.1 and Theorem 1.6, amended Theorem 1.3 (Tan–Zhou) and $B^{2s}$
    refutation, $m = 1, 2$ specializations of `bhkwWeightExp`, display refutations, and joint
    non-vacuity benchmarks.

---

## Paper-to-Lean Correspondence

| Compiled Source Item (`arXiv:2306.06886v1`) | Lean Declaration(s) |
|:--- |:--- |
| Section 1, Theorem 1.1 | `volume_lurothLimsupSet_eq_zero`, `volume_lurothLimsupSet_eq_one`, `volume_lurothLimsupSet_dichotomy` |
| Section 1, Theorem 1.2 | `dimH_lurothLimsupSet_eq_one_of_lowerGrowthRate_eq_one`, `dimH_lurothLimsupSet_eq_of_lowerGrowthRate_eq_ofReal`, `dimH_lurothLimsupSet_eq_of_lowerGrowthRate_eq_top` (+ subcases) |
| Section 1, Theorem 1.3 (`\label{TEO:QZ:L}`, repaired) | `dimH_pairOneOneLurothSet_eq_one_of_lowerGrowthRate_eq_one`, `dimH_pairOneOneLurothSet_eq_of_lowerGrowthRate_eq_ofReal`, `dimH_pairOneOneLurothSet_eq_of_lowerGrowthRate_eq_top` (+ `not_literalTanZhouTheorem`) |
| Section 1, Theorem 1.4 | `volume_weightedLurothSet_eq_zero`, `volume_weightedLurothSet_eq_one`, `volume_weightedLurothSet_dichotomy`, `volume_weightedLurothSet_dichotomy_tsum` |
| Section 1, Theorem 1.5 | `dimH_weightedLurothSet_eq_one_of_lowerGrowthRate_eq_one`, `dimH_weightedLurothSet_eq_of_lowerGrowthRate_eq_top` (+ subcases) |
| Section 1, Theorem 1.6 | `dimH_weightedLurothSet_pair_eq`, `dimH_weightedLurothSet_pair_eq_unique` |
| Section 2, Proposition 2.1 | `lurothCylinder_eq_Ioc`, `volume_lurothCylinder`, `diam_lurothCylinder` (+ `lurothCylinder_ne_Ioo_fin_one_two`) |
| Section 3, Lemma 3.1 (`\label{TEO:PhilipBC}`, repaired) | `philipp_borel_cantelli`, `philipp_borel_cantelli_forall_lag`, `philipp_borel_cantelli_add_one` (+ `not_philipp_borel_cantelli_without_divergence`) |
| Section 3, Lemma 3.2 | `volume_limsup_preimage_lurothMap_eq_zero`, `volume_limsup_preimage_lurothMap_eq_one`, `volume_limsup_preimage_lurothMap_dichotomy` |
| Section 3, Lemma 3.3 | `reciprocalSqTailIntegral`, `reciprocalSqTailIntegral_eq_sum`, `exists_reciprocalSqTailIntegral_bounds` |
| Section 3, Lemma 3.4 | `weightedTailSum`, `volumeReal_weightedThresholdUnion`, `exists_weightedTailSum_bounds` |
| Section 3, Sharpness remark (lines 666–689) | `sharpness_liminf_gt_one_weightedLurothSet` (+ `not_summable_weightedPsiSeriesTerm_sharpnessPsi_fin_one`, `sharpnessPsi_one_gt_two_rpow_half`) |
| Section 4, Lemma 4.1 | `dimH_luczakAllSet`, `dimH_luczakInfOftenSet` |
| Section 4, Lemma 4.2 | `expLurothDim`, `dimH_expLurothStrictSet_eq`, `expLurothDim_is_unique_solution`, `continuousOn_expLurothDim`, `tendsto_expLurothDim_atTop` |
| Section 5, Theorem 5.1 | `dimH_pairExpLurothSet_eq_pairDimRoot`, `theorem_5_1` |
| Section 5.1, Lemma 5.2 | `strictMonoOn_twoWeightExp`, `continuousOn_twoWeightExp` (+ `not_strictMono_twoWeightExp_real`) |
| Section 5.1, Lemma 5.3 | `tendsto_truncPairDimRoot` |
| Section 5.1, Lemma 5.4 | `continuousOn_pairDimRoot` |
| Section 5.1, Theorem 5.5 (lines 966–976, thresholded) | `existsUnique_genTruncPressureRoot`, `tendsto_genTruncPressureRoot` (+ `no_pos_solution_genFinitePressure_two`) |
| Section 5.2.2, Lemma 5.6 | `pairDimRoot_is_unique_single_solution` |
| Section 5.2.2, Lemma 5.7 | `pairDimRoot_le_dimH_pairExpLurothSet_of_case1`, `pairDimRoot_le_dimH_weightedLurothSet_of_case1` |
| Section 5.2.4, Lemma 5.8 | `mass_distribution_principle_real` |
| Section 5.2.4, Lemma 5.9 | `fundamentalGap_ge`, `tendsto_fundamentalGap_atTop` |
| Section 5.2.4, Lemma 5.10 | `diam_fundamentalInterval_jump_first_gt`, `diam_fundamentalInterval_jump_second_gt` |
| Section 5.2.4, Lemma 5.11 | `cantorBase_bounds_and_identities` |
| Section 5.2.4, Lemma 5.12 | `cantorMeasureReal_fundamentalInterval_pred_jump_lt` |
| Section 5.2.4, Lemma 5.13 (`\label{LE:TEO04:LB:BOLAS}`, repaired) | `exists_cantorMeasure_fundamentalInterval_le_rpow` (+ `not_cantorMeasure_fundamentalInterval_le_diam_rpow_self`) |
| Section 5.2.4, Lemma 5.14 (lines 1845–1958, repaired) | `exists_cantorMeasure_ball_le_rpow` (+ `not_cantorMeasure_ball_le_linear`, `not_cantorMeasure_ball_le_rpow_self`) |
| Section 6, Conjecture 6.1 | `bhkwWeightExp`, `HigherWeightDimensionConjecture`, `dimH_weightedLurothSet_bhkw_fin_one`, `dimH_weightedLurothSet_bhkw_fin_two` (+ `not_literalHigherWeightConjecture`) |

---

## Joint Non-Vacuity Benchmarks

Section 5 of [`PairHausdorffDimension.lean`](Papers/arxiv_2306_06886/PairHausdorffDimension.lean) verifies that all
hypotheses of the main theorems hold jointly on concrete non-degenerate weight tuples and threshold
sequences:

- `benchmark_theorem_1_4_convergent`: $\mathbf{t} = (1, 1)$, $\Psi(n) = 2^n \implies
  \lambda(\mathcal{E}_{\mathbf{t}}(\Psi)) = 0$.
- `benchmark_theorem_1_4_divergent`: $\mathbf{t} = (1, 1)$, $\Psi(n) = n + 2 \implies
  \lambda(\mathcal{E}_{\mathbf{t}}(\Psi)) = 1$.
- `benchmark_theorem_1_5`: $\mathbf{t} = (1, 2)$, $\Psi_1(n) = n + 2 \implies B = 1,
  \dim_{\mathrm{H}} = 1$, and $\Psi_2(n) = \exp(2^n) \implies B = \infty, b = 2,
  \dim_{\mathrm{H}} = 1/3$.
- `benchmark_theorem_1_6_cases`: $\Psi(n) = 2^n$ ($B = 2$) achieves Case 1 at $\mathbf{t}_1 =
  (1, 100)$ and Case 2 at $\mathbf{t}_2 = (1, 1)$.
