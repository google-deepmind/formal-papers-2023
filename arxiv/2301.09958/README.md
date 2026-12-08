# Algebraic Automatic Continued Fractions in Characteristic $2$ II (`arXiv:2301.09958v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yining Hu, *"Algebraic automatic continued fractions in characteristic $2$ II"* (`arXiv:2301.09958v1`). All declarations live inside `namespace Papers.arxiv_2301_09958` and are verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no `sorry`, no extra axioms, no external megatheorems, and no open-conjecture hypotheses.

## Formalization Notes

The notes below record the mathematical statement and proof-display discrepancies identified while formalizing Yining Hu, *"Algebraic automatic continued fractions in characteristic $2$ II"* (`arXiv:2301.09958v1`, staged source `article3.tex`) under standard Lean axioms. For each numbered discrepancy, the repository includes a compiling Lean 4 counterexample satisfying all standing assumptions of the paper together with the sharp amended theorem.

### Numbered Mathematical and Display Discrepancies

#### 1. Matrix Ratio Orientation for Continued Fraction Convergents

- **Source location**: `article3.tex`, Section 1.1, Eqs. (1.2)–(1.3) (lines 235–249), and the corresponding limit displays in Section 2 (lines 322, 486) and Section 3 (lines 517, 577, 945) of `arXiv:2301.09958v1`.
- **Compiled claim**: With
  $$M_n = \begin{pmatrix} 1 & 1/u_n \\ 1/u_n & 0 \end{pmatrix} \cdots \begin{pmatrix} 1 & 1/u_0 \\ 1/u_0 & 0 \end{pmatrix},$$
  Eq. (1.3) states $[u_0, u_1, \dots, u_n] = M_{n,0,1} / M_{n,0,0}$, and subsequent displays write $\mathrm{CF}(\cdot) = \lim M_{\cdot,0,1} / M_{\cdot,0,0}$.
- **Discrepancy and counterexample**: At $n = 0$, $M_0 = \begin{pmatrix} 1 & 1/u_0 \\ 1/u_0 & 0 \end{pmatrix}$ gives $M_{0,0,1} / M_{0,0,0} = 1/u_0 = [u_0]^{-1} \neq [u_0] = u_0$. In general, $M_{n,0,1} / M_{n,0,0}$ equals the reciprocal $[u_0, \dots, u_n]^{-1}$, whereas the convergent itself is $M_{n,0,0} / M_{n,0,1}$. Notice that taking reciprocals preserves algebraicity and minimal-polynomial degree over $\mathbb{F}_2(A)$ (`isAlgebraic_and_natDegree_minpoly_inv` in [AlgebraicDegree.lean](Papers/arxiv_2301_09958/AlgebraicDegree.lean)), so all downstream algebraicity theorems remain true.
  - Counterexample: `cfMat_ratio_ne_cfConv_counterexample` in [LaurentSeriesCF.lean](Papers/arxiv_2301_09958/LaurentSeriesCF.lean) (over the finite alphabet $A = \mathrm{Fin}\, 2$ with $u_n = n \bmod 2$, falsifying the ratio at $n = 0$ and $n = 1$).
- **Formalization**: `cfConv_eq_cfMat_div` ($[u_0, \dots, u_n] = M_{n,0,0} \cdot M_{n,0,1}^{-1}$), `ringInverse_cfConv_eq_cfMat_div` ($M_{n,0,1} \cdot M_{n,0,0}^{-1} = [u_0, \dots, u_n]^{-1}$), and `toSeriesFrac_cf_eq_div_of_tendsto_cfMat` in [LaurentSeriesCF.lean](Papers/arxiv_2301_09958/LaurentSeriesCF.lean).

#### 2. Domain of Continuity for Polynomial Specialization

- **Source location**: `article3.tex`, Section 1.1 (lines 251–253) of `arXiv:2301.09958v1`.
- **Compiled claim**: Specializing the letters in a finite alphabet $A$ to non-constant polynomials in $\mathbb{F}_2[z]$ *"gives a continuous map from $\mathbb{F}_2((A))$ to $\mathbb{F}_2((1/z))$"*.
- **Discrepancy and counterexample**: Specialization induces a well-defined ring homomorphism $\mathbb{F}_2((A)) \to \mathbb{F}_2((1/z))$ (`specializeAtInf`). However, when two letters are sent to non-constant polynomials of unequal positive degrees (for instance $a_0 \mapsto z$ and $a_1 \mapsto z^2$ over $A = \mathrm{Fin}\, 2$), the sequence $\varphi_m = a_0^{-2m} a_1^m \in \mathbb{F}_2((A))$ has valuation $\mathrm{val}(\varphi_m) = 2m - m = m \to \infty$ (hence $\varphi_m \to 0$ in $\mathbb{F}_2((A))$), whereas every $\varphi_m$ specializes to $z^{-2m} (z^2)^m = 1 \in \mathbb{F}_2((1/z))$.
  - Counterexample: `not_continuous_specializeAtInf_counterexample` in [LaurentSeriesCF.lean](Papers/arxiv_2301_09958/LaurentSeriesCF.lean).
- **Formalization**: Specialization is sequentially continuous on every subset having a uniform coordinate lower bound (`tendsto_infAbs_specializeAtInf_of_bddBelow`, which covers $\mathbb{F}_2[[1/A]]$ and all continued fraction convergents, yielding `specializeAtInf_cf` for arbitrary non-constant specializing polynomials) and globally continuous on $\mathbb{F}_2((A))$ when all specializing polynomials share a common positive degree (`continuous_specializeAtInf_of_natDegree_eq` in [LaurentSeriesCF.lean](Papers/arxiv_2301_09958/LaurentSeriesCF.lean)).

#### 3. Determinant Valuation Lower Bound in the Proof of Lemma 2.3

- **Source location**: `article3.tex`, Section 2, Proof of Lemma 2.3 (lines 437–438) of `arXiv:2301.09958v1`.
- **Compiled claim**: The proof states $\mathrm{val}(d_j) \ge 2^{2j}$ and deduces $\mathrm{val}(d_j / L_j) \ge 2^{2j}$ (also writing $L_j$ in place of $L_{j+1}$ from Eq. (2.2)).
- **Discrepancy and counterexample**: By exact recursion, $|W_j| = 2^j(|W_0| + 1) - 1$ and $\mathrm{val}(d_j) = 2|W_j| = 2(2^j(|W_0| + 1) - 1)$. For the period-doubling parameters $W_0 = []$ and $\varepsilon(k) = (k \bmod 2 == 0 ? 1 : 0)$ over $\mathbb{F}_2$, $\mathrm{val}(d_j) = 2^{j+1} - 2 < 2^{2j}$ for every $j \in \mathbb{N}$ (for instance $0 < 1$ at $j = 0$, $2 < 4$ at $j = 1$, and $6 < 16$ at $j = 2$). The statement of Lemma 2.3 itself (convergence of $(m_{kn})_k$) holds as written.
  - Counterexample: `pdSeriesD_val_lt_two_pow_two_mul_counterexample` in [Examples.lean](Papers/arxiv_2301_09958/Examples.lean).
- **Formalization**: Exact determinant valuation `(pdSeriesD_props W₀ ε j).2.2` and linear divergence lower bound `two_mul_le_seriesVal_pdSeriesD` ($\mathrm{val}(d_j) \ge 2j$), combined with $\mathrm{val}(L_{j+1}) = 0$ (`pdSeriesBigL_props`), proving Lemma 2.3 in `exists_tendsto_pdSeriesMat_mul_period` ([FamilyP.lean](Papers/arxiv_2301_09958/FamilyP.lean)).

#### 4. Frobenius Equation Coefficient in Eq. (2.4) (Proof of Theorem 1.1)

- **Source location**: `article3.tex`, Section 2, Eq. (2.4) in the Proof of Theorem 1.1 (lines 465–469) of `arXiv:2301.09958v1`.
- **Compiled claim**: Eq. (2.4) writes
  $$H_0^{2^n} \cdot \lambda / L_1 = \frac{d_0^{2^n} \cdot \lambda}{L_1^{2^n} L_1} + \frac{d_n^{2^n} \cdot \lambda}{L_{n+1}^{2^n} L_1} + \cdots = \frac{d_n}{L_{n+1}} + \frac{d_{2n}}{L_{2n+1}} + \cdots = H_0 + \frac{d_0}{L_1},$$
  treating $L_{kn+1}$ as $L_{(k-1)n+1}^{2^n} L_1$ (and at $k = 1$, $L_{n+1}$ as $L_1^{2^n} L_1$).
- **Discrepancy and counterexample**: By Lemma 2.2(ii), $L_{n+1} = L_n^2 L_1$. At $n = 1$, $L_n = L_1$, so $L_2 = L_1^3 = L_1^{2^1} L_1$ holds; for $n \ge 2$, however, $L_n^2 L_1$ and $L_1^{2^n} L_1$ need not coincide. Taking $n = 2$, $W_0 = [0, 1]$, and period-$2$ sequence $\varepsilon(k) = k \bmod 2$ over $A = \mathrm{Fin}\, 2$ gives $L_1 = 1 + a_0^{-2}$, $L_2 = L_1^2(1 + a_1^{-2})$, and $L_3 = L_2^2 L_1 = L_1^5(1 + a_1^{-4}) \neq L_1^5$, giving a counterexample to Eq. (2.4). Theorem 1.1 remains true for every $n \ge 1$.
  - Counterexample: `pd2H_counterexample` in [Examples.lean](Papers/arxiv_2301_09958/Examples.lean).
- **Formalization**: From Lemma 2.2(ii), $L_{(k+1)n+1} \cdot L_1^{2^n} = L_{kn+1}^{2^n} \cdot L_{n+1}$ (`pdRingBigL_succ_mul_period_succ_mul`), yielding the general Frobenius equation
  $$H_0^{2^n} \cdot \frac{\lambda L_1^{2^n}}{L_{n+1}} + H_0 + \frac{d_0}{L_1} = 0$$
  in `pdSeriesH_zero_frobenius_eq`, which proves Theorem 1.1 (`isAlgebraic_cf_seqP` in [FamilyP.lean](Papers/arxiv_2301_09958/FamilyP.lean)).

#### 5. Inverted $L$-Ratio in Eq. (2.5) (Proof of Theorem 1.1)

- **Source location**: `article3.tex`, Section 2, Eq. (2.5) in the Proof of Theorem 1.1 (lines 480–482) of `arXiv:2301.09958v1`.
- **Compiled claim**: Having derived $L_{kn+j+1} / L_{kn+1}^{2^j} = L_{j+1} / L_1^{2^j}$ for $j = 1, \dots, n - 1$, Eq. (2.5) concludes
  $$H_j = H_0^{2^j} \cdot \frac{d_j}{d_0^{2^j}} \cdot \frac{L_{j+1}}{L_1^{2^j}}.$$
- **Discrepancy and counterexample**: Because $L_{kn+j+1}$ and $L_{kn+1}^{2^j}$ sit in the denominators of $H_j = \sum_{k=0}^\infty d_{kn+j} / L_{kn+j+1}$ and $H_0^{2^j} = \sum_{k=0}^\infty d_{kn}^{2^j} / L_{kn+1}^{2^j}$, the ratio factor is inverted: $(L_{kn+j+1} / L_{kn+1}^{2^j})^{-1} = L_1^{2^j} / L_{j+1}$. For $n = 2$, $j = 1$, $W_0 = [0, 1]$, and $\varepsilon(k) = k \bmod 2$ over $A = \mathrm{Fin}\, 2$, all standing and local hypotheses hold yet $L_2 = L_1^2(1 + a_1^{-2})$ gives $L_2^2 = L_1^4(1 + a_1^{-4}) \neq L_1^4$, falsifying Eq. (2.5).
  - Counterexample: `pd2Hj_counterexample` in [Examples.lean](Papers/arxiv_2301_09958/Examples.lean).
- **Formalization**: `pdSeriesH_eq_pow_mul` in [FamilyP.lean](Papers/arxiv_2301_09958/FamilyP.lean) establishes
  $$H_j = H_0^{2^j} \cdot \frac{d_j}{d_0^{2^j}} \cdot \frac{L_1^{2^j}}{L_{j+1}},$$
  which proves $H_j \in \mathbb{F}_2(A)[H_0]$ and completes Theorem 1.1 (`isAlgebraic_cf_seqP`).

#### 6. Exponent Misprint in $m_7$ (Section 3.1, Example 1)

- **Source location**: `article3.tex`, Subsection 3.1, Example 1 (line 547) of `arXiv:2301.09958v1`.
- **Compiled claim**: Displays
  $$m_7 = l^{1+4+16} \cdot \bigl(m_1 + (d + d^4 / l^2 + d^4 / l^{2+8}) / co + (d^2 + d^8 / l^4 + d^{32} / l^{4+16}) / r / co^2\bigr).$$
- **Discrepancy and counterexample**: The third term in the first sum prints $d^4 / l^{2+8}$ instead of $d^{16} / l^{2+8}$ (the definition of $H$ at line 553 uses the right exponent $d^{16} / l^{2+8}$).
  - Counterexample: `example1_m7_typo_counterexample` in [Examples.lean](Papers/arxiv_2301_09958/Examples.lean) (for $A = \mathrm{Fin}\, 2$, $a = 0$, $b = 1$).
- **Formalization**: `example1_m7_eq` (and the generic characteristic-$2$ ring version `matM_two_true_rep3_eq`) in [Examples.lean](Papers/arxiv_2301_09958/Examples.lean).

#### 7. Initial Words in Proposition 3.7

- **Source location**: `article3.tex`, Subsection 3.3, Proposition 3.7 (line 1058) of `arXiv:2301.09958v1`.
- **Compiled claim**: For a binary sequence $\mathbf{u} = \mathcal{G}(u_0, v_0, \Upsilon)$, states $\sigma(\mathbf{u}) = \mathcal{G}(u_2, v_2, (\Upsilon_{2+k})_k)$.
- **Discrepancy and counterexample**: The proof at line 1080 defines the transformed sequence via the truncated prefix-sum words $u'_k = \sigma(u_{k+N})^*$ and $v'_k = \sigma(v_{k+N})^*$ (with $N = 2$), so the initial words are $(\sigma(u_2)^*, \sigma(v_2)^*)$ rather than $(u_2, v_2)$. For the Thue–Morse parameters $u_0 = [0]$, $v_0 = [1]$, $\Upsilon = 1^\infty$, $u_2 = [0, 1, 1, 0]$ has index-`1` entry `1`, whereas $\sigma(\mathbf{t})_1 = 0$ agrees with $\sigma(u_2)^* = [0, 0, 1, 0]$.
  - Counterexample: `prop_sumg_literal_counterexample` in [WordFamilies.lean](Papers/arxiv_2301_09958/WordFamilies.lean).
- **Formalization**: `sigmaSeq_seqG` in [WordFamilies.lean](Papers/arxiv_2301_09958/WordFamilies.lean), proving $\sigma(\mathcal{G}(u_0, v_0, \Upsilon)) = \mathcal{G}(\sigma(u_2)^*, \sigma(v_2)^*, (\Upsilon_{2+k})_k)$ and feeding directly into `iterate_sigmaSeq_seqG` and Corollary 1.3 (`isAlgebraic_cf_iterate_sigmaSeq_seqP` in [FamilyG.lean](Papers/arxiv_2301_09958/FamilyG.lean)).

### Minor Proof-Body Notation Notes

The following minor typographical slips appear inside proof bodies or definitions in `article3.tex` (`arXiv:2301.09958v1`) without affecting the validity of any formal theorem statement:
- In the proof of Proposition 3.1 (lines 726–736 and 783–792), $2^{j-1}$ and $2^j$ are written in place of $2^{k-1}$ and $2^k$, and lines 731, 733, and 767 write $t$ in place of $d$; Proposition 3.1 itself holds verbatim (`matM_eq_of_digitParity_false` and `matM_eq_of_digitParity_true` in [FamilyGMatrix.lean](Papers/arxiv_2301_09958/FamilyGMatrix.lean)).
- At lines 938–939, the product for $w_0$ writes subscript $|u|$ in place of $|v|$ (the word $v_0$ may have a different length from $u_0$, handled generically by `wordInvMat v₀` throughout [FamilyG.lean](Papers/arxiv_2301_09958/FamilyG.lean)).

## Source & Attribution

- **Title**: *Algebraic automatic continued fractions in characteristic $2$ II*
- **Author(s)**: Yining Hu
- **Copyright**: Copyright © 2023 Yining Hu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.09958 (`arXiv:2301.09958v1`, submitted `2023-01-24`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint `arXiv:2301.09958v1`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Notes

- **Covered mathematical content**: Every compiled definition, construction, lemma, proposition, theorem, corollary, and worked example in `article3.tex` (`arXiv:2301.09958v1`) is formalized faithfully under standard Lean axioms.
- **Unproven speculative remark**: In Remark 1.2 (lines 292–293), the author observes informally that $\mathrm{CF}(\sigma^{-1}(\mathbf{p}))$ *"does not seem to be algebraic"*; no theorem or proof of transcendence is given in the source paper, so that informal remark is outside theorem scope, whereas every mathematical equation and substitution claim in Remark 1.2 ($\sigma^{-1}(\mathbf{t}) = \mathbf{p}$, the first 16 terms of $\sigma^{-1}(\mathbf{p})$, and algebraicity of Thue–Morse word substitutions $0 \mapsto u_0$, $1 \mapsto v_0$) is proved.
- **Source statement and proof notes**: Seven discrepancies discovered in the compiled preprint—concerning matrix convergent orientation, polynomial specialization continuity, three proof-display formulas in Section 2, an exponent misprint in Example 1, and the initial words of Proposition 3.7—are documented with formal standing-assumption counterexamples and sharp amended theorems in `## Formalization Notes`.

## Upstream Canonical Carriers

The formalization builds directly on upstream `Mathlib` and `PaperLib` carriers:
- `(ZMod 2)⟦A →₀ ℤ⟧` (`HahnSeries (A →₀ ℤ) (ZMod 2)`), `MvPowerSeries A (ZMod 2)`, `MvPolynomial A (ZMod 2)`, `FractionRing`, `IsAlgebraic`, `minpoly`, and `Matrix (Fin 2) (Fin 2)` from `Mathlib`.
- `PaperLib.RingTheory.LaurentSeries.ContinuedFraction`: `LaurentSeries.polyAtInf`, `LaurentSeries.infAbs`, `LaurentSeries.cfConv`, `LaurentSeries.cfNum`, `LaurentSeries.cfDen`, and `LaurentSeries.cfLimit`.
- `PaperLib.Computability.AutomaticSequence.PeriodDoubling`: `TauCeti.periodDoubling` and its aperiodicity theorem `TauCeti.not_eventually_periodic_periodDoubling`.
- `PaperLib.Computability.AutomaticSequence.ThueMorse`: `TauCeti.thueMorse` and its aperiodicity theorem `TauCeti.not_eventually_periodic_thueMorse`.

## Module Map

| Module | Mathematical Role |
|:--- |:--- |
| [Papers/arxiv_2301_09958/](Papers/arxiv_2301_09958/) | Root export umbrella re-exporting all 9 submodules |
| [MvLaurentSeries.lean](Papers/arxiv_2301_09958/MvLaurentSeries.lean) | Multivariate Laurent series ring $\mathbb{F}_2((A))$, embeddings from $\mathbb{F}_2[[1/A]]$ and $\mathbb{F}_2[A]$, valuation $\mathrm{val}$, ultrametric norm $2^{-\mathrm{val}}$, completeness, Frobenius sum additivity |
| [LaurentSeriesCF.lean](Papers/arxiv_2301_09958/LaurentSeriesCF.lean) | Finite and infinite continued fractions $\mathrm{CF}(\mathbf{u})$ in $\mathbb{F}_2((A))$, matrix convergent formulas, subsequence quotient convergence, specialization $\mathbb{F}_2((A)) \to \mathbb{F}_2((1/z))$ |
| [AlgebraicDegree.lean](Papers/arxiv_2301_09958/AlgebraicDegree.lean) | Degree bounds over $\mathbb{F}_2(A)$ from polynomial/Frobenius equations, inversion degree preservation, quadratic algebraicity of eventually periodic CFs |
| [WordFamilies.lean](Papers/arxiv_2301_09958/WordFamilies.lean) | Word families $\mathcal{P}$ and $\mathcal{G}$, shift-to-initial-`true` reduction, operators $\sigma$ and $\sigma^{-1}$, $\mathbf{p}$ and $\mathbf{t}$, Propositions 3.6–3.7, iterated sums $\sigma^k(\mathcal{P}) \subseteq \mathcal{G}$ |
| [FamilyP.lean](Papers/arxiv_2301_09958/FamilyP.lean) | Section 2 matrix recurrences over characteristic-2 rings/fields and $\mathbb{F}_2((A))$, Lemmas 2.1–2.3, Frobenius equations, Theorem 1.1 (`isAlgebraic_cf_seqP`) |
| [FamilyGMatrix.lean](Papers/arxiv_2301_09958/FamilyGMatrix.lean) | Section 3.2 digit parity $t(s)$, exponent $e(s)$, characteristic-2 $2 \times 2$ matrix identities, Proposition 3.1, explicit identities for $[1,1]$ and $[1,0,1]$ |
| [FamilyGRenorm.lean](Papers/arxiv_2301_09958/FamilyGRenorm.lean) | Section 3.2 renormalization shift map, iterated scalars/coefficients, Lemmas 3.2–3.4 (`coeffCIter_mul_c₁Inv_pow`, `coeffCIter_one_succ_mul_c₁Inv_pow`, `matM_replicate_eq_bigL_smul_add_sum`) |
| [FamilyG.lean](Papers/arxiv_2301_09958/FamilyG.lean) | Section 3.2 convergent-matrix bridge, analytic convergence (Lemma 3.5), Theorem 1.2 (`isAlgebraic_cf_seqG`), Corollary 1.3 (`isAlgebraic_cf_iterate_sigmaSeq_seqP`) |
| [Examples.lean](Papers/arxiv_2301_09958/Examples.lean) | Remark 1.2 word substitutions and $\sigma^{-1}(\mathbf{p})$ prefix, Section 3.1 Examples 1 & 2, Section 2 proof counterexamples |

## Source-to-Lean Correspondence

| Source Reference (`article3.tex`) | Formalized Declarations (`Papers.arxiv_2301_09958.*`) |
|:--- |:--- |
| §1.1 Multivariate Laurent series, Eq. (1.1), valuation $\mathrm{val}$, ultrametric norm | `isPWO_support_iff_bddBelow`, `mkLaurentSeries`, `formalVar`, `invVar`, `ofMvPowerSeries`, `ofMvPolynomial`, `seqGeneratingSeries`, `toSeriesFrac`, `ratToSeriesFrac`, `seriesVal`, `seriesNorm`, `exists_tendsto_mem_range_ofMvPowerSeries`, `tsum_pow_two_pow` |
| §1.1 Continued fractions $\mathrm{CF}(\mathbf{u})$, Eqs. (1.2)–(1.3), specialization | `cfFinite`, `cfConv`, `cfInvStepMat`, `wordInvMat`, `cfMat`, `cf`, `cfConv_eq_cfMat_div`, `ringInverse_cfConv_eq_cfMat_div`, `cfMat_ratio_ne_cfConv_counterexample`, `toSeriesFrac_cf_eq_div_of_tendsto_cfMat`, `specializeAtInf`, `tendsto_infAbs_specializeAtInf_of_bddBelow`, `continuous_specializeAtInf_of_natDegree_eq`, `specializeAtInf_cf`, `not_continuous_specializeAtInf_counterexample` |
| §1 Operators $\sigma, \sigma^{-1}$, sequences $\mathbf{p}, \mathbf{t}$, families $\mathcal{P}, \mathcal{G}$ | `wordP`, `seqP`, `familyP`, `wordGPair`, `wordGU`, `wordGV`, `seqG`, `familyG`, `sigmaSeq`, `diffSeq`, `huPeriodDoubling`, `huPeriodDoubling_two_mul_and_add_one`, `huThueMorse`, `sigmaSeq_huPeriodDoubling`, `diffSeq_huThueMorse`, `diffSeq_huPeriodDoubling` |
| §1.2 Theorem 1.1 & §2 | `isAlgebraic_cf_seqP`, `isAlgebraic_cf_of_mem_familyP`, `isAlgebraic_cf_seqP_of_eventuallyPeriodic`, `isAlgebraic_ringInverse_cf_seqP`, `exists_polynomial_annihilating_cf_seqP`, `isAlgebraic_cf_huPeriodDoubling`, `isAlgebraic_cf_nonempty_wordP_example` |
| §1.2 Theorem 1.2 & §3.2 | `isAlgebraic_cf_seqG`, `isAlgebraic_cf_of_mem_familyG_even` |
| §1.2 Corollary 1.3 & Remark 1.1 | `isAlgebraic_cf_iterate_sigmaSeq_seqP`, `isAlgebraic_cf_map_iterate_sigmaSeq_seqP`, `isAlgebraic_cf_iterate_sigmaSeq_seqP_of_eventuallyPeriodic`, `isAlgebraic_cf_iterate_sigmaSeq_of_mem_familyP` |
| §1.2 Remark 1.2 ($\sigma^{-1}(\mathbf{p})$, Thue–Morse word substitution) | `diffSeq_huPeriodDoubling_prefix`, `thueMorseSubstWord`, `thueMorseSubst`, `thueMorseSubst_eq_seqG`, `isAlgebraic_cf_thueMorseSubst` |
| §2 Lemma 2.1, Eq. (2.2) | `pdRingMat_eq_sum_noDiv`, `pdRingMat_eq_bigL_smul_add_sum_of_isUnit`, `pdMat_eq_bigL_smul_add_sum`, `pdSeriesMat_eq_bigL_smul_add_sum` |
| §2 Lemma 2.2 | `pdRingSmallL_add_period`, `pdRingBigL_add_period`, `pdSmallL_add_period`, `pdBigL_add_period`, `pdSeriesBigL_add_period` |
| §2 Lemma 2.3 & §2 Proof of Theorem 1.1 (Eqs. (2.3)–(2.5)) | `two_mul_le_seriesVal_pdSeriesD`, `exists_tendsto_pdSeriesBigL_mul_period`, `summable_pdSeriesTerm_mul_period`, `exists_tendsto_pdSeriesMat_mul_period`, `pdSeriesH_zero_frobenius_eq`, `pdSeriesH_eq_pow_mul`, `pdSeriesD_val_lt_two_pow_two_mul_counterexample`, `pd2H_counterexample`, `pd2Hj_counterexample` |
| §3.1 Example 1, Eq. ($\star$) | `isAlgebraic_cf_example1`, `isAlgebraic_cf_huThueMorse`, `example1_m3_eq`, `example1_m7_eq`, `example1_m7_typo_counterexample` |
| §3.1 Example 2, Eq. ($\diamondsuit$) | `ex2Control`, `example2_step_one`, `isAlgebraic_cf_example2`, `isAlgebraic_cf_example2_fin2`, `example2_m4_eq` |
| §3.2 Proposition 3.1, Eqs. (3.1)–(3.4) | `digitParity`, `expE`, `coeffC`, `scaleFactor`, `matM_eq_of_digitParity_false`, `matM_eq_of_digitParity_true`, `matM_eq_of_digitParity_false_field`, `matM_eq_of_digitParity_true_field`, `matM_true_true_eq`, `matM_true_false_true_eq` |
| §3.2 Lemma 3.2, Eqs. (3.5)–(3.7) | `coeffCIter_mul_c₁Inv_pow` |
| §3.2 Lemma 3.3, Eq. (3.8) | `coeffCIter_one_succ_mul_c₁Inv_pow` |
| §3.2 Lemma 3.4, Eq. (3.9) | `matM_replicate_eq_bigL_smul_add_sum` |
| §3.2 Lemma 3.5 (unnamed lemma, line 949), Eq. (3.10) | `exists_tendsto_bigL_g`, `summable_gSeriesTerm`, `exists_tendsto_matM_replicate` |
| §3.3 Proposition 3.6 | `sigmaSeq_seqP` |
| §3.3 Proposition 3.7 & iterated $\sigma^k$ closure | `sigmaSeq_seqG`, `prop_sumg_literal_counterexample`, `even_card_filter_ne_succ_of_periodic`, `iterate_sigmaSeq_seqG`, `exists_seqG_eq_iterate_sigmaSeq_seqP`, `iterate_sigmaSeq_mem_familyG_of_mem_familyP` |
