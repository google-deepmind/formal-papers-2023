# Local Automorphisms of $p$-Filiform Leibniz Algebras (`arXiv:2306.11111`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Bakhtiyor Yusupov, *"Local automorphisms of $p$-filiform Leibniz
algebras"* (`arXiv:2306.11111`, `main.tex`), proved under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s. All compiled
definitions, structural characterizations, automorphism groups, local-automorphism
characterizations, linear-span dimensions, and proper local automorphism examples for the
naturally graded non-Lie $p$-filiform Leibniz algebras $\mu_1$, $\mu_2$, and $\mu_3$ are formalized
inside `namespace Papers.arxiv_2306_11111`.

Several source statements require sharp side conditions or repairs (such as invertibility
$\det \Delta \neq 0$ in Theorems 4.1–4.3, algebraic closure / $r$-th root extraction for
sufficiency in Theorems 4.1–4.2 and their spans in Remark 4.5, two omitted linear relations in
Theorem 4.2 and the resulting dimension of $\mathrm{LocAut}(\mu_2)$ in Remark 4.5, corrected
$\Delta_{2,1}$ row indices in Theorems 4.2–4.3, the corrected matrix exponent in Proposition 3,
the corrected dimension of $\mathrm{Aut}(\mu_2)$ in Remark 3.4, and the bound $n \ge 2k + 5$ for
$\mu_3$); every discrepancy is documented with compiling counterexamples and repaired theorems in
[Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Local automorphisms of $p$-filiform Leibniz algebras*
- **Author(s)**: Bakhtiyor Yusupov
- **Copyright**: Copyright © 2023 Bakhtiyor Yusupov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.11111 (`arXiv:2306.11111v1`); arXiv math.RA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

- [Papers/arxiv_2306_11111/](Papers/arxiv_2306_11111/): root export module re-exporting all paper modules.
- **Shared library prerequisites**:
  - `PaperLib.Algebra.NonAssociative.Leibniz.Right` and `PaperLib.Algebra.NonAssociative.Leibniz.Biderivation`: right Leibniz algebras, automorphisms (`RightLeibnizEquiv`), local automorphisms (`IsLocalAutomorphism`, `IsProperLocalAutomorphism`), lower central series, nilpotency, derived series, and solvability.
  - `PaperLib.Algebra.NonAssociative.Leibniz.Filiform`: solvability index (`solvabilityIndex`), associated graded right Leibniz algebras and natural gradings (`AssociatedGraded`, `IsNaturallyGraded`, `isNaturallyGraded_of_internal_grading`), Jordan block sequences (`rightMulJordanSeq`), characteristic sequences (`characteristicSequence`), and $p$-filiformity (`IsPFiliform`, `isPFiliform_of_rightMul_pow_eq_zero`).
- **Section 2 — Naturally graded non-Lie $p$-filiform algebras**:
  - [Mu1.lean](Papers/arxiv_2306_11111/Mu1.lean): coordinate realization `Mu1 R m k` ($p = 2k$, $m = n - 2k \ge 4$), canonical basis, right Leibniz algebra instances, lower central series, nilpotency, solvability, natural grading, and $(2k)$-filiformity.
  - [Mu2.lean](Papers/arxiv_2306_11111/Mu2.lean): coordinate realization `Mu2 R m k` ($p = 2k$, $k \ge 1$, $m = n - 2k \ge 4$), canonical basis, right Leibniz algebra instances, lower central series, nilpotency, solvability, natural grading, and $(2k)$-filiformity.
  - [Mu3.lean](Papers/arxiv_2306_11111/Mu3.lean): coordinate realization `Mu3 R m k` ($p = 2k + 1$, $m = n - 2k \ge 5$, so $n - p = m - 1 \ge 4$), canonical basis, right Leibniz algebra instances, lower central series, nilpotency, solvability, natural grading, and $(2k + 1)$-filiformity.
- **Section 3 — Automorphism groups**:
  - [Mu1Aut.lean](Papers/arxiv_2306_11111/Mu1Aut.lean): Proposition 1, parameter equivalence `Mu1.autParamEquiv`, and Remark 3.4 dimension `Mu1.finrank_autParam`.
  - [Mu2Aut.lean](Papers/arxiv_2306_11111/Mu2Aut.lean): Proposition 2, parameter equivalence `Mu2.autParamEquiv`, corrected Remark 3.4 dimension `Mu2.finrank_autParam`, and refutation `Mu2.finrank_autParam_ne_source`.
  - [Mu3Aut.lean](Papers/arxiv_2306_11111/Mu3Aut.lean): corrected Proposition 3, parameter equivalence `Mu3.autParamEquiv`, Remark 3.4 dimension `Mu3.finrank_autParam`, and counterexample `Mu3.prop3_literal_exponent_counterexample`.
- **Section 4 — Local automorphisms and proper examples**:
  - [Mu1LocalAut.lean](Papers/arxiv_2306_11111/Mu1LocalAut.lean): repaired Theorem 4.1 (`\label{sec1.4.2}`, `Mu1.isLocalAutomorphism_mp`, `Mu1.isLocalAutomorphism_iff_of_isAlgClosed`), Example 4.4 (`\label{Locaut1}`, `Mu1.properExampleMap_isProperLocalAut`), Remark 4.5 span and dimension for $\mu_1$, and counterexamples `Mu1.thm4_1_zero_counterexample`, `Mu1.thm4_1_real_counterexample`.
  - [Mu2LocalAut.lean](Papers/arxiv_2306_11111/Mu2LocalAut.lean): repaired Theorem 4.2 (`\label{sec1.4.3}`, `Mu2.isLocalAutomorphism_mp`, `Mu2.isLocalAutomorphism_iff_of_isAlgClosed`), proper local automorphism `Mu2.properLocalAut_isProperLocalAut`, Remark 4.5 span and repaired dimension for $\mu_2$, strict gap `Mu2.finrank_autParam_lt_finrank_locAutSubmodule`, and counterexamples `Mu2.thm4_2_missing_rel1_counterexample`, `Mu2.thm4_2_missing_rel2_counterexample`, `Mu2.thm4_2_literal_rows_counterexample`, `Mu2.thm4_2_zero_counterexample`, `Mu2.thm4_2_real_counterexample`, `Mu2.finrank_locAutSubmodule_ne_source`.
  - [Mu3LocalAut.lean](Papers/arxiv_2306_11111/Mu3LocalAut.lean): repaired Theorem 4.3 (`\label{sec1.4.4}`, `Mu3.isLocalAutomorphism_iff` over an arbitrary field `K`), proper local automorphism `Mu3.properLocalAut_isProperLocalAut`, Remark 4.5 span (`[Infinite K]`) and dimension for $\mu_3$, strict gap `Mu3.finrank_autParam_lt_finrank_locAutSubmodule`, and counterexamples `Mu3.thm4_3_zero_counterexample`, `Mu3.thm4_3_literal_rows_counterexample`.
  - [ProperLocalAut.lean](Papers/arxiv_2306_11111/ProperLocalAut.lean): strict inequality `Mu1.finrank_autParam_lt_finrank_locAutSubmodule`, unified Remarks 3.4 and 4.5 (`remark3_4_dimensions`, `remark4_5_dimensions`, `remark4_5_spans_of_isAlgClosed`), combined dimension inequality `finrank_autParam_lt_finrank_locAutSubmodule_all`, Corollary 4.6 (`corollary_4_6`) over any field `K`, and lower-triangular counterexamples `thm4_2_upper_triangular_counterexample` and `thm4_3_upper_triangular_counterexample`.

## Verification

- All declarations in `Papers/arxiv_2306_11111/` reside strictly inside `namespace Papers.arxiv_2306_11111`.
- Verified with `lake build`, `lake exe runLinter --no-build`, `lake exe module-system 'Papers.arxiv_2306_11111'`, and `lake exe axioms --module 'Papers.arxiv_2306_11111'` strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Formalization notes for Bakhtiyor Yusupov, *"Local automorphisms of $p$-filiform Leibniz algebras"* (`main.tex`, `arXiv:2306.11111`). Each item below records a discrepancy between the literal compiled TeX statement and the mathematically valid statement, together with the corresponding compiling counterexample or refutation theorem and the repaired theorem formalized under standard Lean axioms.

### Statement Discrepancies

1. **Proposition 3 (`\label{prop3}`, `main.tex:403`, `arXiv:2306.11111`) — exponent in lower-triangular entries of $\varphi_{1,1}$**
   - *Source statement*: Prints the strictly lower-triangular double sum for $\varphi_{1,1}$ as $\sum_{i=3}^{n-2k-1}\sum_{j=i+1}^{n-2k} a_1^{j-3} a_{j-i+2} e_{j,i}$ (in 1-based indexing).
   - *Mathematical resolution*: Applying $\varphi([e_i, e_1]) = [\varphi(e_i), \varphi(e_1)]$ inductively gives the exponent $a_1^{i-2}$ rather than $a_1^{j-3}$.
   - *Formal verification*: Refuted by `Papers.arxiv_2306_11111.Mu3.prop3_literal_exponent_counterexample` (`Mu3Aut.lean`) on `Mu3 ℚ m k` (`5 ≤ m`), where the `(Sum.inl 4, Sum.inl 2)` entry (1-indexed `(j', i') = (5, 3)`) is $a_1^{3-2} a_4 = 2$ while $a_1^{5-3} a_4 = 4 \neq 2$. Repaired in `Mu3.autMatrix`, `Mu3.exists_autMatrix_of_equiv`, and `Mu3.exists_equiv_iff_exists_autMatrix`.

2. **Remark 3.4 (`\label{remsec 1.4.1}`, `main.tex:423`, `arXiv:2306.11111`) — dimension of $\mathrm{Aut}(\mu_2)$**
   - *Source statement*: Prints $\dim \mathrm{Aut}(\mu_2) = n + 2k^2 + 1$ ($n = m + 2k$, $k \ge 1$).
   - *Mathematical resolution*: In Proposition 2 (`main.tex:379`), the $(1, 1)$ entry of $\varphi_{2,2}^{(1)}$ is fixed as $a_1 + b_1$, leaving $(k - 1)k$ free entries in $\varphi_{2,2}^{(1)}$ rather than $(k - 1)k + 1$; hence $\dim \mathrm{Aut}(\mu_2) = n + 2k^2$.
   - *Formal verification*: Proved and refuted by `Papers.arxiv_2306_11111.Mu2.finrank_autParam`, `Papers.arxiv_2306_11111.Mu2.finrank_autParam_ne_source` (`Mu2Aut.lean`), and `Papers.arxiv_2306_11111.remark3_4_dimensions` (`ProperLocalAut.lean`).

3. **Theorems 4.1–4.3 (`\label{sec1.4.2}`, `main.tex:432–647`, `arXiv:2306.11111`) — omitted invertibility condition**
   - *Source statement*: Characterizes local automorphisms $\Delta$ solely by block-matrix sparsity conditions without requiring $\Delta$ to be invertible ($\det \Delta \neq 0$).
   - *Mathematical resolution*: Every local automorphism on a finite-dimensional algebra is bijective (`IsLocalAutomorphism.bijective`), whereas singular maps (such as $\Delta = 0$) satisfy the matrix sparsity equations without being local automorphisms.
   - *Formal verification*: Counterexamples `Papers.arxiv_2306_11111.Mu1.thm4_1_zero_counterexample`, `Papers.arxiv_2306_11111.Mu2.thm4_2_zero_counterexample`, and `Papers.arxiv_2306_11111.Mu3.thm4_3_zero_counterexample`. Repaired by including `Function.Bijective Δ` (equivalently nonzero diagonal entries and invertible diagonal subblocks $\Delta_{2,2}^{(1)}, \Delta_{2,2}^{(3)}$ via `bijective_iff_diag_isUnit`) in `Mu1.isLocalAutomorphism_iff_of_isAlgClosed`, `Mu2.isLocalAutomorphism_iff_of_isAlgClosed`, and `Mu3.isLocalAutomorphism_iff`.

4. **Theorems 4.1–4.2 (`\label{sec1.4.2}`, `main.tex:432–454, 590–616`, `arXiv:2306.11111`) — $r$-th root extraction / algebraic closure for sufficiency**
   - *Source statement*: States sufficiency $(\Leftarrow)$ without specifying that the base field admits $r$-th roots (e.g., `[IsAlgClosed K]`).
   - *Mathematical resolution*: Matching $\Delta(x) = \varphi_x(x)$ requires solving $a_1^r = \gamma_{r,r}$ ($2 \le r \le n - 2k$) for $\mu_1$ and $a_1^2 = \delta_{m+k+1,m+k+1}$ (plus higher roots) for $\mu_2$, which fails over non-algebraically closed fields such as $\mathbb{R}$.
   - *Formal verification*: Over $\mathbb{R}$, bijective operators in `locAutSubmodule` failing to be local automorphisms are exhibited in `Papers.arxiv_2306_11111.Mu1.thm4_1_real_counterexample` (`e_2 ↦ -e_2`) and `Papers.arxiv_2306_11111.Mu2.thm4_2_real_counterexample` (`e_2 ↦ e_2 + 2 f_{k+1}, f_{k+1} ↦ -f_{k+1}`). Necessity (`isLocalAutomorphism_mp`) holds over any field `K`, while full equivalence is proved under `[IsAlgClosed K]` in `Mu1.isLocalAutomorphism_iff_of_isAlgClosed` and `Mu2.isLocalAutomorphism_iff_of_isAlgClosed`. (Theorem 4.3 requires only rational field operations and holds over any field `K`: `Mu3.isLocalAutomorphism_iff`.)

5. **Theorem 4.2 (`\label{sec1.4.3}`, `main.tex:590–616`, `arXiv:2306.11111`) — two omitted linear relations**
   - *Source statement*: Gives only the block-triangular sparsity pattern for local automorphisms of $\mu_2$.
   - *Mathematical resolution*: Because the $(1,1)$ entry of $\varphi_{2,2}^{(1)}$ equals $a_1 + b_1$ and $\varphi_{2,2}^{(3)} = a_1 \varphi_{2,2}^{(1)} - a_1 \sum_{j=1}^k b_j e_{j,1}$, evaluating $\Delta$ on $e_1 + f_1$ and $e_2$ forces two necessary linear relations: $\delta_{m+1,m+1} = \alpha_{1,1} + \beta_{m+1,1}$ and $\alpha_{2,2} = b_{m+k+1,2} + \delta_{m+k+1,m+k+1}$.
   - *Formal verification*: Counterexamples `Papers.arxiv_2306_11111.Mu2.thm4_2_missing_rel1_counterexample` and `Papers.arxiv_2306_11111.Mu2.thm4_2_missing_rel2_counterexample` (`Mu2LocalAut.lean`) exhibit bijective operators satisfying the block sparsity pattern (`Mu2.IsLocAutBlockForm`) that fail to be local automorphisms when either relation is omitted. Repaired in `Mu2.IsLocAutMatrixForm` and `Mu2.isLocalAutomorphism_iff_of_isAlgClosed`.

6. **Theorems 4.2 and 4.3 (`\label{sec1.4.3}`, `main.tex:602, 633`, `arXiv:2306.11111`) — row indices of columns $2$ and $3$ in $\Delta_{2,1}$**
   - *Source statement*: Theorem 4.2 (`main.tex:602`) prints $\Delta_{2,1} = \sum_{i=1}^{2k} \beta_{n-2k+i,1} e_{n-2k+i,1} + \sum_{i=1}^k b_{n-2k+i,2} e_{n-2k+i,2}$, and Theorem 4.3 (`main.tex:633`) prints $\Delta_{2,1} = \sum_{i=1}^{2k} \beta_{n-2k+i,1} e_{n-2k+i,1} + \sum_{i=1}^k b_{n-2k+i,2} e_{n-2k+i,2} + \sum_{i=1}^k b_{n-2k+i,3} e_{n-2k+i,3}$, placing columns $2$ (and $3$) in rows $n - 2k + 1 \dots n - k$ ($f_1 \dots f_k$).
   - *Mathematical resolution*: By Propositions 2 and 3 (`main.tex:374, 404`), column $2$ of $\varphi_{2,1}$ for $\mu_2$ and columns $2, 3$ of $\varphi_{2,1}$ for $\mu_3$ are supported in rows $n - k + 1 \dots n$ ($f_{k+1} \dots f_{2k}$), so the same row support holds for $\Delta_{2,1}$.
   - *Formal verification*: Counterexamples `Papers.arxiv_2306_11111.Mu2.thm4_2_literal_rows_counterexample` (`Mu2LocalAut.lean`) and `Papers.arxiv_2306_11111.Mu3.thm4_3_literal_rows_counterexample` (`Mu3LocalAut.lean`) each exhibit (a) a genuine local automorphism with nonzero entry in row $f_{k+1}$ (column $2$, under `(2 : K) ≠ 0` for $\mu_2$ since $a_1 + b_1 \neq 0$ forces $b_1 = 0$ over $\mathbb{F}_2$, and over any field for $\mu_3$), and (b) over any field `K`, a bijective shear supported in row $f_1$ (column $2$) satisfying all remaining sparsity and linear-relation conditions that fails to be a local automorphism. Repaired in `Mu2.IsLocAutBlockForm` / `Mu2.IsLocAutMatrixForm` and `Mu3.IsLocAutMatrixForm`.

7. **Theorems 4.2 and 4.3 (`\label{sec1.4.3}`, `main.tex:601, 631`, `arXiv:2306.11111`) — upper- versus lower-triangular indices in $\Delta_{1,1}$**
   - *Source statement*: Both theorems print $\Delta_{1,1} = \sum_{j=1}^{n-2k}\sum_{i=j}^{n-2k} \alpha_{j,i} e_{j,i}$ (upper triangular, row $j \le$ column $i$).
   - *Mathematical resolution*: Automorphisms and local automorphisms preserve the descending filtration $\mathcal{L}^i$, so $\Delta_{1,1}$ is lower triangular ($\sum_{j=1}^{n-2k}\sum_{i=j}^{n-2k} \alpha_{i,j} e_{i,j}$, row $i \ge$ column $j$), as in Theorem 4.1 (`main.tex:441`).
   - *Formal verification*: Counterexamples `Papers.arxiv_2306_11111.thm4_2_upper_triangular_counterexample` and `Papers.arxiv_2306_11111.thm4_3_upper_triangular_counterexample` (`ProperLocalAut.lean`) verify that `Mu2.properLocalAut` and `Mu3.properLocalAut` are genuine local automorphisms with nonzero entries strictly below the main diagonal. Repaired in `Mu2.IsLocAutMatrixForm` and `Mu3.IsLocAutMatrixForm`.

8. **Remark 4.5 (`\label{remsec 1.4.2}`, `main.tex:690`, `arXiv:2306.11111`) — dimension of $\mathrm{LocAut}(\mu_2)$**
   - *Source statement*: Prints $\dim \mathrm{LocAut}(\mu_2) = (n^2 + 10k^2 - 4kn + n + 2k + 4)/2$.
   - *Mathematical resolution*: Accounting for the two linear relations omitted from Theorem 4.2 reduces the dimension of the enclosing local-automorphism subspace (and of the linear span of local automorphisms over algebraically closed fields) by $2$, yielding $(n^2 + 10k^2 - 4kn + n + 2k)/2 = m(m + 1)/2 + 3k^2 + 2k$ (twice the dimension differs by $4$).
   - *Formal verification*: Proved and refuted by `Papers.arxiv_2306_11111.Mu2.finrank_locAutSubmodule`, `Papers.arxiv_2306_11111.Mu2.two_mul_finrank_locAutSubmodule`, `Papers.arxiv_2306_11111.Mu2.finrank_locAutSubmodule_ne_source` (`Mu2LocalAut.lean`), and `Papers.arxiv_2306_11111.remark4_5_dimensions` (`ProperLocalAut.lean`).

### Typographical and Indexing Notes

- **$\mu_3$ basis size and dimension bound (`main.tex:256, 426, 693`)**: Line 256 summarizes the basis collectively as $\{e_1, \dots, e_{n-p}, f_1, \dots, f_p\}$, whereas the multiplication table of $\mu_3$ ($p = 2k + 1$, `main.tex:249–255`) and Proposition 3 / Theorem 4.3 use $m = n - 2k$ vectors $e_1, \dots, e_{n-2k}$ and $2k$ vectors $f_1, \dots, f_{2k}$ (the extra $1$-block in $R_{e_1}$ comes from $e_1 - e_2 \in \ker R_{e_1}$). Consequently, $n - p \ge 4$ (`main.tex:230`) requires $n \ge 2k + 5$ ($m = n - 2k \ge 5$) for $\mu_3$ rather than $n \ge 2k + 4$ (`main.tex:426, 693`). In Remarks 3.4 and 4.5, $k \in \mathbb{N}$ follows the $1 \le k$ convention for $\mu_2$ (`[e_1, f_1] = e_2 + f_{k+1}` at `main.tex:241`), formalized via `[Fact (1 ≤ k)]` in `Mu2`, while `Mu1` and `Mu3` hold for all $k \ge 0$.
- **Proposition 2 (`main.tex:374, 383`)**: Prints $D_{1,2}$ in place of $\varphi_{1,2}$ and includes a stray symbol $\mathbb{E} \in M_{k,k}$.
- **Theorem 4.1 (`main.tex:441, 448–452`)**: In $\Delta_{2,1}$, prints out-of-range $\gamma_{i+1,2} e_{i+1,2}$ over $n - k + 1 \le i \le n$ instead of $\gamma_{i,2} e_{i,2}$; in $\Delta_{2,2}^{(1)}, \Delta_{2,2}^{(2)}, \Delta_{2,2}^{(3)}$, repeats the dummy summation index $j$ instead of distinct row/column indices $i, j$.
- **Theorems 4.2 and 4.3 (`main.tex:613, 643`)**: In $\Delta_{2,2}^{(2)}$, prints an empty lower summation range $i = n - k + 1 \dots n - k$ instead of $i = n - 2k + 1 \dots n - k$.
- **Remark 4.5 (`main.tex:689–691`)**: Prints `LocDer` in place of `LocAut`. Over `[IsAlgClosed K]` for $\mu_1, \mu_2$ and `[Infinite K]` for $\mu_3$, the linear span of local automorphisms equals `locAutSubmodule K m k` (`span_isLocalAutomorphism_eq_locAutSubmodule`, unified in `remark4_5_spans_of_isAlgClosed`).
