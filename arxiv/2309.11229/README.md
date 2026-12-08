# Trace Monomial Boolean Functions with Large High-Order Nonlinearities

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of *Trace Monomial Boolean Functions with Large High-Order Nonlinearities*
(`arXiv:2309.11229v1`) by Jinjie Gao, Haibin Kan, Yuan Li, Jiahua Xu, and Qichun Wang.

## Scope & Verification

- **Completeness**: Every compiled definition, lemma, proposition, theorem, corollary, claim, and
  remark in `main.tex` (`arXiv:2309.11229v1`) is formalized and
  proved in `Papers/arxiv-2309.11229/` under **standard Lean axioms** (`propext`,
  `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero additional axioms.
- **Canonical carriers**: All results are stated over an arbitrary finite field extension
  `{F : Type*} [Field F] [Fintype F] [Algebra (ZMod 2) F]` of degree
  `n := Module.finrank (ZMod 2) F`, using the canonical Reed–Muller code (`TauCeti.reedMullerCode`
  via `PaperLib.InformationTheory.Coding.ReedMuller`), Walsh signs (`BooleanFunction.zmod2Sign`),
  finite-field subfield lattices and linearized polynomials (`PaperLib.FieldTheory.Finite`),
  Artin–Schreier / Weil exponential sum bounds (`PaperLib.NumberTheory.ExponentialSum`,
  `PaperLib.NumberTheory.Kloosterman.WeilBound.SharpBound`), and alternating bilinear forms
  (`TauCeti.LinearAlgebra.BilinearForm`).
- **Source discrepancies**: Five minor repairable discrepancies in `arXiv:2309.11229v1` are documented in
  [Formalization Notes](#formalization-notes) with compiling finite-field counterexamples on `GaloisField 2 n` in
  `Papers/arxiv-2309.11229/Errata.lean` and sharp repaired statements proved throughout the
  formalization. All main theorems (Theorem 1 through Theorem 5) are proved.

## Module Map

| Module | Paper Section / Content |
| :--- | :--- |
| `Papers/arxiv_2309_11229/` | Umbrella re-exporting all 15 modules |
| `Papers/arxiv-2309.11229/Defs.lean` | Binary weight, `absTrace`, `relTrace`, derivatives `deriv`/`iterDeriv`, `rmCodeOver`, `nonlinearityOrder`, `walshTransform`, `linearKernel` (Definition 1) |
| `Papers/arxiv-2309.11229/ReedMullerDegree.lean` | Affine invariance of Reed–Muller codes, algebraic degree bounds for trace monomials and derivatives, symplectic polar form `polarBilin`, repaired kernel scaling law (Proposition 2) |
| `Papers/arxiv-2309.11229/Preliminary.lean` | Quadratic Walsh spectrum (Lemma 1), kernel dimension parity (Lemma 2), Carlet's recursive bounds (Proposition 1, Proposition 3, Proposition 4) |
| `Papers/arxiv-2309.11229/WeilAndQuartic.lean` | Roots of $q$-linearized polynomials (Lemma 3) and quartic equations (Lemma 4), Weil bound (Theorem 7, Lemma 5), Kloosterman/Walsh bounds for the inverse function and its derivatives |
| `Papers/arxiv-2309.11229/CubicSevenKernel.lean` | Kernel polynomial factorization and kernel dimension distribution for $D_a(\mathrm{tr}_n(x^7))$ (Theorem 6) |
| `Papers/arxiv-2309.11229/CubicSeven.lean` | Derivative nonlinearity distribution (Corollary 1) and second-order nonlinearity lower bounds for $\mathrm{tr}_n(x^7)$ (Theorem 1) |
| `Papers/arxiv-2309.11229/EvenNihoDefs.lean` | Definitions, cube subgroup, quadratic decomposition, and kernel characterization for $\mathrm{tr}_n(x^{2^r + 3})$ ($n = 2r$) |
| `Papers/arxiv-2309.11229/EvenNihoKernel.lean` | Linear kernel dimension distribution for $D_a(\mathrm{tr}_n(x^{2^r + 3}))$ (Theorem 8) |
| `Papers/arxiv-2309.11229/EvenNiho.lean` | Derivative nonlinearities and second-order nonlinearity lower bounds for $\mathrm{tr}_n(x^{2^r + 3})$ (Theorem 2) |
| `Papers/arxiv-2309.11229/QuarticFifteenKernel.lean` | Kernel polynomials $P, Q, R$ (Lemma 6, Lemma 7, Lemma 8, Theorem 9, Theorem 10, Lemma 9) for $\mathrm{tr}_n(x^{15})$ |
| `Papers/arxiv-2309.11229/QuarticFifteenDegree.lean` | Degree bounds for $h(b)$ (Lemma 10, Lemma 11, Appendices A–B), odd-$n$ kernel distribution (Theorem 11), derivative nonlinearities (Corollary 2), and third-order nonlinearity lower bounds for $\mathrm{tr}_n(x^{15})$ (Theorem 3) |
| `Papers/arxiv-2309.11229/HigherOrderDerivs.lean` | Iterated derivatives of $\mathrm{tr}_n(x^{2^{r+1} - 1})$ (Lemma 12), Frobenius-matrix non-singularity, quadraticity of $(r-1)$-th derivatives |
| `Papers/arxiv-2309.11229/HigherOrder.lean` | Derivative nonlinearity lower bound (Lemma 13), radical expansion inequality (Lemma 14), recursive gap estimate (Claim 1), and $r$-th order nonlinearity lower bounds (Theorem 12, Theorem 4, Remark) |
| `Papers/arxiv-2309.11229/InverseFunction.lean` | Third-order and recursive $r$-th order lower bounds for $\mathrm{tr}_n(x^{2^n - 2})$ (Proposition 5, Proposition 6, Lemma 15, Theorem 13 / Theorem 5, Appendix C) |
| `Papers/arxiv-2309.11229/Errata.lean` | Eight compiling counterexamples on `GaloisField 2 n` witnessing the source discrepancies in [Formalization Notes](#formalization-notes) |

## Main Theorem Correspondence

- **Theorem 1** (`main.tex:357-378`):
  `Papers.arxiv_2309_11229.nonlinearityOrder_two_cubicSevenFunc` (with asymptotic forms
  `nonlinearityOrder_two_cubicSevenFunc_asymptotic_even` and
  `nonlinearityOrder_two_cubicSevenFunc_asymptotic_odd` in `CubicSeven.lean`).
- **Theorem 2** (`main.tex:383-393`):
  `Papers.arxiv_2309_11229.nonlinearityOrder_two_evenNihoFunc` (with asymptotic form
  `nonlinearityOrder_two_evenNihoFunc_ge_sub_two_pow` in `EvenNiho.lean`).
- **Theorem 3** (`main.tex:402-415`):
  `Papers.arxiv_2309_11229.nonlinearityOrder_three_quarticFifteenFunc` (with asymptotic forms
  `nonlinearityOrder_three_quarticFifteenFunc_asymptotic_even` and
  `nonlinearityOrder_three_quarticFifteenFunc_asymptotic_odd` in `QuarticFifteenDegree.lean`).
- **Theorem 4 / Theorem 12** (`main.tex:418-425, 1539-1544`):
  `Papers.arxiv_2309_11229.nonlinearityOrder_traceMersenneFunc`,
  `nonlinearityOrder_traceMersenneFunc_two_le`, and `nonlinearityOrder_traceMersenneFunc_ge_exp`
  (`HigherOrder.lean`).
- **Theorem 5 / Theorem 13**
  (`main.tex:431-433, 1623-1626`):
  `Papers.arxiv_2309_11229.nonlinearityOrder_invFunc_ge` (for `r = 1 ∨ 3 ≤ r` and all $n \ge 1$,
  with tighter $r = 1$ Kloosterman bound `nonlinearityOrder_invFunc_r_one`, Carlet's sharp $r = 2$
  bound $2^{n-1} - 2^{3n/4} - \frac{1}{2} 2^{n/4}$ in `nonlinearityOrder_invFunc_r_two`, and
  Carlet's corrected $r = 3$ bound in `nonlinearityOrder_invFunc_r_three`; see [Formalization Notes](#formalization-notes)
  Item 5).

## Source & Attribution

- **Title**: *Trace Monomial Boolean Functions with Large High-Order Nonlinearities*
- **Author(s)**: Jinjie Gao, Haibin Kan, Yuan Li, Jiahua Xu, Qichun Wang
- **Copyright**: Copyright © 2023 Jinjie Gao, Haibin Kan, Yuan Li, Jiahua Xu, Qichun Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.11229 (`arXiv:2309.11229v1`); arXiv cs.CR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

This file records minor mathematical discrepancies identified in the compiled LaTeX source
`main.tex` of `arXiv:2309.11229v1` (*Trace Monomial Boolean
Functions with Large High-Order Nonlinearities* by Jinjie Gao, Haibin Kan, Yuan Li, Jiahua Xu,
and Qichun Wang). Each item below is accompanied by a verified counterexample on canonical
finite-field carriers (`GaloisField 2 n`) in `Papers/arxiv-2309.11229/Errata.lean` under standard
Lean axioms, together with the sharp repaired statement proved in the main formalization. All
downstream theorems of the paper hold under these repairs.

### 1. Scaling of the linear kernel under $x \mapsto ax$ (Proposition 2 & Lemma 6)

- **Location**: `main.tex:590-596` (Proposition 2), `main.tex:1071, 1099`
  (Lemma 6), `arXiv:2309.11229v1`.
- **Discrepancy**: Proposition 2 claims $\mathcal{E}_f = \mathcal{E}_{f(ax)}$ for
  every quadratic function $f : \mathbb{F}_{2^n} \to \mathbb{F}_2$ and $a \in \mathbb{F}_{2^n}^*$,
  which is then used in Lemma 6 to assert $x \in \mathcal{E}_{D_{ab} D_a f}$ iff
  $P(x, a, b) = 0$. In fact, $b \in \mathcal{E}_{f(ax)}$ iff $ab \in \mathcal{E}_f$, so the linear
  kernel scales by $a^{-1}$:
  $$\mathcal{E}_{f(ax)} = a^{-1} \mathcal{E}_f.$$
  Since multiplication by $a^{-1}$ is an $\mathbb{F}_2$-linear automorphism, the dimension
  $\dim_{\mathbb{F}_2} \mathcal{E}_{f(ax)} = \dim_{\mathbb{F}_2} \mathcal{E}_f$ is preserved,
  and $P(x, a, b) = 0$ characterizes $x \in \mathcal{E}_{g}$ for $g(x) = (D_{ab} D_a f)(ax)$
  (equivalently, $ax \in \mathcal{E}_{D_{ab} D_a f}$).
- **Formal counterexamples**:
  - `Papers.arxiv_2309_11229.counterexample_prop_equivalent_galoisField_two_three`
    (`Errata.lean`, over `GaloisField 2 3`) exhibits a quadratic function $f$ and $a \ne 0$ with
    $\mathcal{E}_f \ne \mathcal{E}_{f(ax)}$.
  - `Papers.arxiv_2309_11229.counterexample_lem_PQR_unscaled_galoisField_two_six`
    (`Errata.lean`, over `GaloisField 2 6`) exhibits $a \ne 0$ and $b \notin \{0, 1\}$ with
    $1 \in \mathcal{E}_{(D_{ab} D_a f)(a \cdot)}$ (so $P(1, a, b) = 0$) while
    $1 \notin \mathcal{E}_{D_{ab} D_a f}$.
- **Repair**: Proved as `Papers.arxiv_2309_11229.linearKernel_comp_mul_left` and
  `finrank_linearKernelSubmodule_comp_mul_left` (`ReedMullerDegree.lean`), and as
  `mem_linearKernel_secondDeriv_comp_mul_iff` and `mul_mem_linearKernel_secondDeriv_iff`
  (`QuarticFifteenKernel.lean`).

### 2. Degree factor in the statement of the Weil bound (Theorem 7)

- **Location**: `main.tex:818-824` (Theorem 7), `arXiv:2309.11229v1`.
- **Discrepancy**: For $f \in \mathbb{F}_q[x]$ of degree $d \ge 1$ with $\gcd(d, q) = 1$ and
  nontrivial additive character $\mathcal{X}$, the stated bound writes $(n - 1) q^{1/2}$ instead of
  $(d - 1) q^{1/2}$ (the paper immediately uses $(d - 1) 2^{n/2}$ in the proof of
  Lemma 5 at `main.tex:836`).
- **Formal counterexample**:
  `Papers.arxiv_2309_11229.counterexample_weil_typo_galoisField_two_two` (`Errata.lean`, over
  `GaloisField 2 2` with $n = 2$, $f(x) = x^3$, $d = 3$, where the character sum has norm $4 >
  (2 - 1)\sqrt{4} = 2$).
- **Repair**: Proved with the standard factor $(d - 1) q^{1/2}$ as
  `Papers.arxiv_2309_11229.norm_sum_addChar_polynomial_le` and
  `norm_sum_addChar_polynomial_le_of_coprime` (`WeilAndQuartic.lean`).

### 3. Degree and small-$n$ hypotheses in Section 4 (Theorem 10, Theorem 11 & Corollary 2)

- **Location**: `main.tex:1203-1219` (Theorem 10), `main.tex:1272-1288` (Theorem 11), and
  `main.tex:1358-1386` (Corollary 2), `arXiv:2309.11229v1`.
- **Discrepancy**:
  1. Theorem 11 and the odd-$n$ rows of Corollary 2 omit the
     hypothesis $n \ge 6$ (which is stated in Lemma 10 at `main.tex:1340` and
     Theorem 3 at `main.tex:414`). At $n = 5$, $x^{15}$ has binary weight $4$ but
     $x^{15} \equiv x^{-16} \pmod{x^{32} - x}$ on $\mathbb{F}_{32}^\times$ makes
     $D_{ab} D_a(\mathrm{tr}_5(x^{15}))$ affine for every $b \in \mathbb{F}_{32}$, so all $32$
     values of $b$ have kernel dimension $5$ and nonlinearity $0$, contradicting the upper bound
     $\le 13 \cdot 2^{5 - 4} - 12 = 14$.
  2. In Theorem 10 (`finrank_linearKernelSubmodule_secondDeriv_even`), at $n = 6$ the two
     degenerate elements $b \in \{0, 1\}$ also have $\dim \mathcal{E}_{D_{ab} D_a f} = n = 6$;
     the formalization disambiguates this by placing $b \in \{0, 1\}$ in the $\dim = n$ column
     and stating the upper bound $\le \frac{1}{3}(2^n + 2^{n/2+1} - 2)$ specifically for
     non-degenerate $b \notin \{0, 1\}$ with $\dim = 6$. Correspondingly, in Corollary 2 (even $n$,
     `main.tex:1369`), the first row claims that $\mathrm{nl}(D_{ab} D_a f) = 0$ for *exactly* $2$
     values of $b \in \mathbb{F}_{2^n}$. At $n = 6$, any $b \notin \{0, 1\}$ with
     $\dim \mathcal{E}_{D_{ab} D_a f} = 6$ also satisfies
     $\mathrm{nl}(D_{ab} D_a f) = 2^{6 - 1} - 2^{(6 + 6)/2 - 1} = 0$, so for non-cube $a$ there
     are at least $4$ (in fact $8$) such values of $b$. Exact count $= 2$ holds for all even
     $n \ge 8$, while $\ge 2$ and the remaining bounds in Corollary 2 and
     Theorem 3 hold for all even $n \ge 6$.
- **Formal counterexamples**:
  - `Papers.arxiv_2309_11229.counterexample_dim4_odd_galoisField_two_five` (`Errata.lean`, over
    `GaloisField 2 5`).
  - `Papers.arxiv_2309_11229.counterexample_cor_tr15_even_six_galoisField_two_six`
    (`Errata.lean`, over `GaloisField 2 6`).
- **Repair**: Proved as `Papers.arxiv_2309_11229.finrank_linearKernelSubmodule_secondDeriv_odd`,
  `firstNonlinearity_secondDeriv_even`, `firstNonlinearity_secondDeriv_odd`, and
  `nonlinearityOrder_three_quarticFifteenFunc` (`QuarticFifteenDegree.lean`).

### 4. $\mathbb{F}_2$-linear independence of derivative directions (Lemma 13 & Claim 1)

- **Location**: `main.tex:1469-1474` (Lemma 13) and `main.tex:1567-1574`
  (Claim 1), `arXiv:2309.11229v1`.
- **Discrepancy**: While the iterated derivative formula of Lemma 12
  (`main.tex:1458-1465`) holds unconditionally for arbitrary directions $a_1, \dots, a_t \in
  \mathbb{F}_{2^n}$ (proved without distinctness or independence assumptions as
  `Papers.arxiv_2309_11229.iterDeriv_traceMersenneFunc` in `HigherOrderDerivs.lean`),
  Lemma 13 assumes only that $a_1, \dots, a_{r-1} \in
  \mathbb{F}_{2^n}^*$ are pairwise distinct. When $r \ge 4$, three pairwise distinct nonzero
  directions with $a_3 = a_1 + a_2$ are $\mathbb{F}_2$-linearly dependent, which forces
  $D_{a_3} D_{a_2} D_{a_1} f \equiv 0$ and hence $\mathrm{nl}(D_{a_1} \cdots D_{a_{r-1}} f) = 0$,
  violating the lower bound $2^{n-1} - 2^{\frac{n + 2r - 2}{2}}$ whenever $n > 2r - 2$.
  Correspondingly, in the recursive bound of Claim 1, excluding $\mathbb{F}_2$-dependent
  directions at step $i$ excludes $|\mathrm{span}_{\mathbb{F}_2}\{a_1, \dots, a_i\}| = 2^i$
  directions rather than $i + 1$; the resulting sum still satisfies the bound of
  Theorem 12 and Theorem 4.
- **Formal counterexample**:
  `Papers.arxiv_2309_11229.counterexample_nonlinearity_derivative_galoisField_two_nine`
  (`Errata.lean`, over `GaloisField 2 9` at $r = 4$).
- **Repair**: Proved with `LinearIndependent (ZMod 2) a` as
  `Papers.arxiv_2309_11229.firstNonlinearity_iterDeriv_traceMersenneFunc_ge`, `gapIterDeriv_le`,
  and `nonlinearityOrder_traceMersenneFunc` (`HigherOrder.lean`).

### 5. Range of $r$ for the explicit inverse-function bound (Proposition 6 & Theorem 5 / Theorem 13)

- **Location**: `main.tex:431-433` (Theorem 5), `main.tex:1623-1626`
  (Theorem 13), `main.tex:1773-1779` (Proposition 6),
  `main.tex:1781-1786` (Lemma 15), and `main.tex:1813-1820`, `arXiv:2309.11229v1`.
- **Discrepancy**: Proposition 6 states the recursion
  $l_r = \sqrt{(2^n - 1)(l_{r-1} + 1) + 2^{n-2}}$ for $r \ge 1$, and Lemma 15
  (`main.tex:1781-1786`) establishes $l_r \le 2^{(1 - 2^{-r})n - 2^{-(r-1)}} +
  3 \cdot 2^{(1/2 - 2^{-r})n}$ specifically for $3 \le r \le n - 3$ starting from
  Proposition 5 at $r = 3$. However, Theorem 5 /
  Theorem 13 and their proof (`main.tex:1813-1820`) apply
  Lemma 15 to all $r \ge 1$ to assert
  $\mathrm{nl}_r(f_{\mathrm{inv}}) \ge 2^{n-1} - 2^{(1 - 2^{-r})n - 2^{-(r-1)}} -
  3 \cdot 2^{(1/2 - 2^{-r})n}$. At $r = 1$ on `GaloisField 2 6` ($n = 6$), $f_{\mathrm{inv}}$ has
  Walsh value $16$, giving $\mathrm{nl}_1(f_{\mathrm{inv}}) \le 24 < 2^5 - 2^{3 - 1} - 3 \cdot 2^0 =
  25$; and at $r = 2$, $n = 8$, the recursive term $l_2 = \sqrt{(2^8 - 1)(2^4 + 1) + 2^6} =
  \sqrt{4399} > 66.3$ exceeds the Lemma 15 right-hand side
  $2^{11/2} + 12 \approx 57.25$ (matching Table 1 at `main.tex:188`, where Carlet's sharp $r = 2$
  bound has leading error $2^{3n/4}$ rather than $2^{3n/4 - 1/2}$).
- **Formal counterexamples**:
  - `Papers.arxiv_2309_11229.counterexample_finv_explicit_r_one_galoisField_two_six`
    (`Errata.lean`, over `GaloisField 2 6` at $r = 1$).
  - `Papers.arxiv_2309_11229.counterexample_l_r_bound_r_two` (`Errata.lean`, at $r = 2, n = 8$).
- **Repair**: Proved across all $r$ in `InverseFunction.lean`: exact Kloosterman/Carlet bounds
  for $r = 1$ (`nonlinearityOrder_invFunc_r_one`), $r = 2$ (`nonlinearityOrder_invFunc_r_two`,
  proving Carlet's bound $2^{n-1} - 2^{3n/4} - \frac{1}{2} 2^{n/4}$), and $r = 3$
  (`nonlinearityOrder_invFunc_r_three`), the recursion for $r \ge 2$
  (`nonlinearityOrder_invFunc_rec`), the closed-form estimate `finvBound_le` for $3 \le r \le
  n - 3$, and the headline lower bound `nonlinearityOrder_invFunc_ge`
  ($2^{n-1} - 2^{(1 - 2^{-r})n - 2^{-(r-1)}} - 3 \cdot 2^{n/2}$) for all $n \ge 1$ and
  `r = 1 ∨ 3 ≤ r` (using `nonlinearityOrder_invFunc_r_one` at $r = 1$, `finvBound_le` for
  $3 \le r \le n - 3$, and nonnegativity for $3 \le r$ with $n < r + 3$).
