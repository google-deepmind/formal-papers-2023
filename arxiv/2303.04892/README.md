# Some New Results on the Maximum Growth Factor in Gaussian Elimination (`arXiv:2303.04892`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Alan Edelman and John Urschel, *Some New Results on the Maximum Growth Factor in Gaussian Elimination* (`arXiv:2303.04892v4`, `main.tex`).

## Source & Attribution

- **Title**: *Some New Results on the Maximum Growth Factor in Gaussian Elimination*
- **Author(s)**: Alan Edelman, John Urschel
- **Copyright**: Copyright © 2023 Alan Edelman, John Urschel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.04892 (`arXiv:2303.04892v4`); DOI: https://doi.org/10.1137/23m1571903; arXiv math.NA
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

- [`Papers/arxiv_2303_04892/`](Papers/arxiv_2303_04892/): root umbrella module exporting all twenty submodules below.
- [`Papers/arxiv_2303_04892/Stability.lean`](Papers/arxiv_2303_04892/Stability.lean): backward Schur-lift stability for threshold complete pivoting (`cp_eps_stable`, Lemma 2.1; `cor_cp_stab`, Corollary 2.2) and the computable rational rounding algorithm (`algEpsStable`, `algEpsStable_mem_completePivotedSet`, `algEpsStable_lastPivot`, Algorithm 1).
- [`Papers/arxiv_2303_04892/CompletePivotingCert.lean`](Papers/arxiv_2303_04892/CompletePivotingCert.lean): reusable kernel-verified integer LU complete-pivoting certificate checker (`lu_mem_completePivotedSet`, `checkCPHeader`, `checkCPCert`, `growthFactorSup_cp_gt_of_header_and_suffix`), unconditional $11 \times 11$ certificate (`cp_lowerbound_11` establishing $11.0495 < g[\mathbf{CP}_{11}(\mathbb{R})]$, `eleven_lt_growthFactorSup_completePivotedSet_eleven`), and unconditional refutation of Cryer's conjecture (`not_cryerCompletePivotingConjecture`, Conjecture 1.1).
- [`Papers/arxiv_2303_04892/SmallDimCertsA.lean`](Papers/arxiv_2303_04892/SmallDimCertsA.lean) & [`Papers/arxiv_2303_04892/SmallDimCertsB.lean`](Papers/arxiv_2303_04892/SmallDimCertsB.lean): unconditional kernel-verified integer LU certificates for dimensions $n \in \{12, 13, 14, 15, 16, 17\}$ and $n \in \{18, 20, 23, 26\}$ establishing $1.0045\,n < g[\mathbf{CP}_n(\mathbb{R})]$ for $n = 11, \dots, 15$ and the $k = 16, C = 1.07$ base $1.07\,m \le g[\mathbf{CP}_m(\mathbb{R})]$ for all $16 \le m < 32$.
- [`Papers/arxiv_2303_04892/LargeCertDataL.lean`](Papers/arxiv_2303_04892/LargeCertDataL.lean), [`LargeCertDataU.lean`](Papers/arxiv_2303_04892/LargeCertDataU.lean), [`LargeCertCheck1.lean`](Papers/arxiv_2303_04892/LargeCertCheck1.lean)–[`LargeCertCheck4.lean`](Papers/arxiv_2303_04892/LargeCertCheck4.lean), & [`LargeCert.lean`](Papers/arxiv_2303_04892/LargeCert.lean): modular kernel-verified $110 \times 110$ integer LU certificate ($D = 5000$, $7478121 / 20487 \approx 365.0179 > 365$) proving $365 < g[\mathbf{CP}_{110}(\mathbb{R})]$ (`cp_lowerbound_110`, hence $g[\mathbf{CP}_{110}(\mathbb{R})] / 110 > 3.318 > 3.317$).
- [`Papers/arxiv_2303_04892/Extrapolation.lean`](Papers/arxiv_2303_04892/Extrapolation.lean): complete-pivoting monotonicity (`cp_extrap_mono`), Kronecker doubling (`cp_extrap_double`), infinite $q$-Pochhammer extrapolation (`cp_extrap_qpochhammer`, Lemma 5.1), dimension-8 lower bound (`eight_le_growthFactorSup_completePivotedSet_eight`), unconditional global linear and asymptotic lower bounds (`cp_growth_linear`, `cp_growth_limsup`, `cp_growth`, Theorem 1.2; `cp_growth_restate`, Theorem 5.2; `lt_growthFactorSup_of_ten_lt`), and open conjecture predicates.
- [`Papers/arxiv_2303_04892/RookCert.lean`](Papers/arxiv_2303_04892/RookCert.lean): unconditional $48 \times 48$ integer LU certificate verifying $640.4861 < g[\mathbf{RP}_{48}(\mathbb{R})]$ (`prop_rook_lowerbound`, Proposition 6.2).
- [`Papers/arxiv_2303_04892/Rook.lean`](Papers/arxiv_2303_04892/Rook.lean): threshold rook-pivoting stability (`rp_stab`, Proposition 6.1), dimension monotonicity, Kronecker supermultiplicativity, repaired power extrapolation (`rp_extrap_mono`, `rp_extrap_mul`, `rp_extrap_pow`, Lemma 6.3), and unconditional superlinear growth bound (`rp_growth`, Theorem 1.3 / Theorem 6.4).
- [`Papers/arxiv_2303_04892/FloatingPointDefs.lean`](Papers/arxiv_2303_04892/FloatingPointDefs.lean): floating-point unit roundoff (`unitRoundoff`), roundoff perturbation parameters (`FloatRoundoff`), floating-point Gaussian elimination iterates (`floatGeStep`, `floatGeIter`), pivoting classes (`floatPartialPivotedSet`, `floatCompletePivotedSet`), and floating-point growth factor (`floatGrowthFactor`, `floatGrowthFactorSup`).
- [`Papers/arxiv_2303_04892/FloatingPoint.lean`](Papers/arxiv_2303_04892/FloatingPoint.lean): exponential worst-case floating-point bound (`finite_trivial`, Equation (4.1)), backward stability of floating-point partial pivoting (`float_backward_stability`, Lemma 4.1), and high-precision equivalence of floating-point and exact complete-pivoting growth (`float_growth`, Theorem 4.2; `informal_float`, Theorem 1.5).
- [`Papers/arxiv_2303_04892/Constrained.lean`](Papers/arxiv_2303_04892/Constrained.lean): repaired entrywise perturbation ball stability (`cp_eps_ball`, Lemma 3.1) and covering lower bound (`cp_eps_cover`, `cp_eps_cover_unit_scale`, Lemma 3.2).
- [`Papers/arxiv_2303_04892/RestrictDefs.lean`](Papers/arxiv_2303_04892/RestrictDefs.lean) & [`Papers/arxiv_2303_04892/Restrict.lean`](Papers/arxiv_2303_04892/Restrict.lean): multi-step partial complete pivoting, $\{0, 1, 1/2\}$ gadget elimination, dyadic block approximation, and entry-restricted complete-pivoting universality (`restrict_growth`, Theorem 3.3; repaired `inform_restrict`, Theorem 1.4).
- [`Papers/arxiv_2303_04892/Errata.lean`](Papers/arxiv_2303_04892/Errata.lean): formal counterexamples on genuine matrix and subset carriers documenting the sharp statement discrepancies in the source preprint.

## Shared Foundations (`PaperLib`)

Reusable carriers and textbook prerequisites are formalized in `PaperLib/NumericalAnalysis/LinearAlgebra/GaussianElimination/`:
- `Basic`: 0-indexed Gaussian elimination steps/iterates (`Matrix.geStep`, `Matrix.geIter`), Schur complements (`Matrix.schurComplement0`, `Matrix.geLift`), LU uniqueness, and growth factors (`Matrix.growthFactor`, `Matrix.growthFactorSup`).
- `Pivoting`: partial, complete, rook, and threshold pivoting classes (`Matrix.partialPivotedSet`, `Matrix.completePivotedSet`, `Matrix.rookPivotedSet`, `Matrix.thresholdCompletePivotedSet`, `Matrix.thresholdRookPivotedSet`), Wilkinson's partial-pivoting growth bound `2 ^ (n - 1)`, and attainment of `g[CP_n(K)]`.
- `Wilkinson`: Hadamard's determinant inequality and Wilkinson's complete-pivoting upper bound `2 * √n * n ^ (log n / 4)` (`Matrix.growthFactorSup_completePivotedSet_le_wilkinson`), together with real $q$-Pochhammer bounds.
- `Conjectures`: open-conjecture predicates (`Matrix.CryerCompletePivotingConjecture` for Conjecture 1.1, `Matrix.CompletePivotingThresholdConjecture` for Conjecture 1.6, and `Matrix.CompletePivotingSuperlinearConjecture` for Conjecture 1.7), plus classical small-dimension witnesses (Day–Peterson $9/4$, Sylvester Hadamard $4$, and Tornheim's complex $3 \times 3$ matrix $16 / (3\sqrt{3})$).

## Scope

All compiled definitions, lemmas, propositions, theorems, corollaries, and algorithms in `main.tex` (`arXiv:2303.04892v4`) are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), including unconditional kernel-verified integer LU certificates establishing Theorem 1.2 (`cp_growth`), Theorem 5.2 (`cp_growth_restate`), the refutation of Cryer's conjecture (`not_cryerCompletePivotingConjecture`, `lt_growthFactorSup_of_ten_lt`), Proposition 6.2 (`prop_rook_lowerbound`), and Theorem 1.3 (`rp_growth`). Numerical optimization scripts (`run_model.jl`) and empirical plots (`f1.png`, `f2.png`, `growthratio.png`, `growthfp.png`) contain no additional theorem statements.

## Formalization Notes

1. **Rook pivoting power extrapolation (`main.tex:1135–1136`, Lemma 6.3(iii), `arXiv:2303.04892v4`)**:
   - The literal statement claims that for $S \in \{\mathbb{R}, \mathbb{C}\}$, if $g[\mathbf{RP}_k(S)] \ge k^\alpha$ then $g[\mathbf{RP}_n(S)] \ge k^{-\alpha} n^\alpha$ for all $n \in \mathbb{N}$. Beyond the paper's standing convention $n \ge 1$, the bound requires $k \ge 2$ and $\alpha \ge 0$:
     - At $k = 1$, $g[\mathbf{RP}_1(\mathbb{R})] = 1 \ge 1^\alpha$ holds for every $\alpha$, so taking $\alpha = 2$, $n = 2$ gives $4 > 2 \ge g[\mathbf{RP}_2(\mathbb{R})]$ (`Papers.arxiv_2303_04892.erratum_prop_extrap_rp_iii_k_one`).
     - At $\alpha < 0$, the proof step $(k^\ell / n)^\alpha \ge k^{-\alpha}$ from $k^\ell / n > 1/k$ reverses direction; taking $k = 2$, $\alpha = -1$, $n = 1$ satisfies $g[\mathbf{RP}_2(\mathbb{R})] \ge 2 \ge 2^{-1}$, yet $2 \cdot 1^{-1} = 2 > 1 = g[\mathbf{RP}_1(\mathbb{R})]$ (`Papers.arxiv_2303_04892.erratum_prop_extrap_rp_iii_neg_alpha`).
   - Sharp repair: `Papers.arxiv_2303_04892.rp_extrap_pow` (`Rook.lean`) adds `2 ≤ k`, `0 ≤ α`, and `1 ≤ n`.

2. **Entrywise perturbation ball for complete pivoting (`main.tex:790–794`, Lemma 3.1, `arXiv:2303.04892v4`)**:
   - The interior margin $|a_{i,j}^{(k)}| \le |a_{k,k}^{(k)}| - 2\varepsilon$ is imposed only for $k = 1, \dots, n - 1$ and places no lower bound on the final pivot $|a_{n,n}^{(n)}|$. After $n - 1$ steps, the perturbation can reach $4^{n-1}\varepsilon$; if $|a_{n,n}^{(n)}| \le 4^{n-1}\varepsilon$, then a perturbation $B$ can be singular ($B \notin \mathbf{CP}_n(S)$), and for $n = 1$ the hypothesis on $k \in \{1, \dots, n - 1\}$ is vacuous.
   - Formal counterexamples: `Papers.arxiv_2303_04892.erratum_lm_cp_eps_ball_fin_two` ($n = 2$, $A = \mathrm{diag}(1, 1/10)$, $\varepsilon = 1/10$, $B = \mathrm{diag}(1, 0)$) and `Papers.arxiv_2303_04892.erratum_lm_cp_eps_ball_fin_one` ($n = 1$, $A = (1)$, $\varepsilon = 1$, $B = (0)$).
   - Sharp repair: `Papers.arxiv_2303_04892.cp_eps_ball` (`Constrained.lean`) includes the sharp final-pivot lower bound `4 ^ (n - 1) * ε < ‖Matrix.geIter A (n - 1) ⟨n - 1, _⟩ ⟨n - 1, _⟩‖`, which is satisfied automatically in Lemma 3.2 where $|c_{n,n}^{(n)}| \ge 1 > 4^{n-1}\varepsilon'$.

3. **Denominator in informal entry-restricted universality (`main.tex:538–540`, Theorem 1.4, `arXiv:2303.04892v4`)**:
   - Whereas Theorem 3.3 (`main.tex:847`) writes $2 \max_{s \in S} |s|$, the informal statement Theorem 1.4 writes $2 \max(S)$ without absolute values. When $S$ contains large negative entries and a small positive maximum, $\mathrm{diam}(S) / (2 \max(S))$ can exceed Wilkinson's bound (or be non-positive when $\max(S) \le 0$). For $S = \{-100, 1\}$ and $n = 1$, $\mathrm{diam}(S) / (2 \max(S)) \cdot g[\mathbf{CP}_1(\mathbb{R})] = 50.5 > 42 > g[\mathbf{CP}_{14}(S)]$ (`Papers.arxiv_2303_04892.erratum_thm_inform_restrict_max_without_abs`).
   - Sharp repair: `Papers.arxiv_2303_04892.inform_restrict` (`Restrict.lean`) uses `2 * sSup (abs '' S)` matching Theorem 3.3 (with `Bornology.IsBounded S` and `S.Nontrivial`).

4. **Threshold conjecture prose typo and dyadic proof display (Conjecture 1.6 and Theorem 3.3 proof)**:
   - At `main.tex:637` (Conjecture 1.6), the text writes $g[\mathbf{CP}_n(\mathbb{R})] \ge n$ if and only if $n > 10$, whereas `main.tex:151` and Table 1 (`main.tex:441`) write $g[\mathbf{CP}_n(\mathbb{R})] > n$ if and only if $n > 10$ ($\ge n$ already holds at $n = 1, 2, 4$ since $g[\mathbf{CP}_n(\mathbb{R})] = n$ for $n = 1, 2, 4$). `Matrix.CompletePivotingThresholdConjecture` formalizes the strict inequality `>` matching `main.tex:151` and Table 1.
   - In the proof display for $E^{(n+1)}$ (`main.tex:864`), the right-hand block column shows $\frac{1}{4} I$ across all block rows; after $t$ block steps ($1 \le t \le 3n$), the upper $3n - t$ block rows carry $\frac{1}{2^{t+1}} I$, yielding the exact stated matrix $E^{(3n^2+1)} = R_0 - \frac{1}{2} R_1 - \frac{1}{4} R_2 - \cdots - \frac{1}{2^{3n}} R_{3n}$ at `main.tex:867` (proved step-by-step in `dyadicBlockMatrix_geIter` in `Restrict.lean`).
