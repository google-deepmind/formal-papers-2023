# Local and 2-Local Automorphisms of Finite-Dimensional Nilpotent Associative Algebras

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of `arXiv:2305.13720v1` under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

## Formalization Notes

The notes below record minor statement discrepancies identified while formalizing
`arXiv:2305.13720v1` (*Local and 2-local automorphisms of finite-dimensional nilpotent associative
algebras* by F. N. Arzikulov, I. A. Karimjanov, and S. M. Umrzaqov), together with their
corresponding repairs and counterexamples in `namespace Papers.arxiv_2305_13720`.

1. **Nonvanishing of $b_n$ in Theorem 2.2 (`main.tex`, lines 202–209)**:
   - *Source statement*: The theorem statement lists only `where $a_1 \neq 0$` (line 208), whereas
     the proof explicitly notes `$b_n \neq 0$` on line 254 (note that $b_{n-1}$ may be zero, e.g.
     for the identity automorphism).
   - *Formalization & counterexample*: `mu11_automorphism_iff` includes `b_n ≠ 0` alongside
     `a ⟨0, _⟩ ≠ 0`. The theorem `mu11_not_automorphism_of_bn_eq_zero` shows that for any $n > 3$,
     taking $a_1 = 1$, $a_2 = \dots = a_n = 0$, and $b_{n-1} = b_n = 0$ satisfies the display
     equations of Theorem 2.2 with $a_1 \ne 0$ but maps $e_n \mapsto 0$ and is not an automorphism.

2. **Root-of-unity condition $a_1^{n-3} = 1$ in Theorem 2.5 (`main.tex`, lines 286–294)**:
   - *Source statement*: For $\mu_{1,4}$ ($n > 3$), the display equations write
     $\varphi(e_n) = -a_n e_{n-2} + b_{n-1} e_{n-1} + e_n$ with $a_1 = 1$. In general dimension
     $n > 3$, the relations $\varphi(e_1)\varphi(e_n) = \varphi(e_{n-1}) = a_1^{n-1} e_{n-1}$ and
     $\varphi(e_n)^2 = \varphi(e_{n-1}) = a_1^{n-1} e_{n-1}$ yield $b_n = a_1^{n-2}$ and
     $b_n^2 = a_1^{n-1}$, which is equivalent to $a_1^{n-3} = 1$ and $b_n = a_1$ (with
     $b_{n-2} = -a_n$). When $n = 4$, $a_1^{4-3} = 1$ reduces to $a_1 = 1$.
   - *Formalization & counterexample*: `mu14_automorphism_iff` proves the general $n > 3$
     characterization with $a_1^{n-3} = 1$ and $b_n = a_1$, and `mu14_automorphism_dim_four_iff`
     proves the $n = 4$ specialization with $a_1 = 1$. The theorem
     `mu14_automorphism_neg_one_dim_five` shows that for $n = 5$ over any field of characteristic
     zero, $\varphi(e_k) = (-1)^k e_k$ is an automorphism of $\mu_{1,4}$ with $a_1 = -1 \ne 1$ and
     $\varphi(e_5) = -e_5 \ne e_5$.

3. **Diagonal nonvanishing and $(n-2, n)$ entry / diagonal compatibility in Theorems 3.1–3.5
   (`main.tex`, lines 305–658)**:
   - *Source statements*:
     - In Theorems 3.1 and 3.2, the condition $b_{k,k} \ne 0$ ($1 \le k \le n$) is stated in the
       proofs (lines 354 and 453) and omitted from the display statements
       (`mu0_isLocalAutomorphism_iff`, `mu11_isLocalAutomorphism_iff`, and counterexamples
       `mu0_not_isLocalAutomorphism_zero`, `mu11_not_isLocalAutomorphism_zero`).
     - In Theorem 3.3 (lines 509–522) for $\mu_{1,2}$, the proof's system (4) on
       lines 576, 591, 596, 602, and 614 includes the $(n-2, n)$ matrix entry $b_{n-2, n}$ (since
       every automorphism of $\mu_{1,2}$ has $(n-2, n)$ entry $-a_n \sqrt{a_1^{n-3}}$ by Theorem
       2.3), whereas the displayed matrix on lines 513–520 sets $b_{n-2, n} = 0$; moreover, for
       $n \ge 5$, when $x_1 = 0, x_m \ne 0$ ($2 \le m \le n - 3$) and $x_n \ne 0$, rows $m$ and $n$
       of system (4) require a common nonzero $a_1^x$ satisfying $(a_1^x)^m = b_{m,m}$ and
       $(a_1^x)^{n-1} = b_{n,n}^2$ (on lines 595 and 598, $(a_1^x)^2 = b_{2,2}$ and
       $a_1^x = b_{n,n}^{2/(n-1)}$ are both assigned to $a_1^x$). Analogous diagonal compatibility
       conditions hold for $\mu_{1,3}$ in Theorem 3.4 (for $2 \le m \le n - 2$,
       $(a_1^x)^m = b_{m,m}$ and $(a_1^x)^{n-2} = b_{n,n}$) and for $\mu_{1,4}$ in Theorem 3.5
       (where the $(n-2, n)$ entry may be nonzero, $b_{1,1}^{n-3} = b_{n,n}^{n-3} = 1$, each
       $b_{m,m}$ ($2 \le m \le n - 1$) is an $m$-th power of an $(n-3)$-th root of unity, and
       $b_{m,m} = b_{n,n}^m$ for $2 \le m \le n - 3$; for $n = 4$ this reduces to $b_{k,k} = 1$
       for all $k$).
   - *Formalization & counterexamples*: `mu12_isLocalAutomorphism_iff` (and its $n = 4$
     specialization `mu12_isLocalAutomorphism_dim_four_iff`, where the compatibility condition is
     vacuous), `mu13_isLocalAutomorphism_iff`, `mu14_isLocalAutomorphism_iff` (and its $n = 4$
     specialization `mu14_isLocalAutomorphism_dim_four_iff`, plus
     `mu14_isLocalAutomorphism_of_unitDiag` and `mu14_localAutomorphism_diag_pow_eq_one`) prove the
     exact characterizations for all $n > 3$, accompanied by the counterexamples
     `mu12_automorphism_has_nonzero_col_last_n2`,
     `mu12_not_isLocalAutomorphism_diag_incompatible_dim_five`,
     `mu13_not_isLocalAutomorphism_diag_incompatible_dim_four`,
     `mu14_not_isLocalAutomorphism_diag_two`, and `mu14_automorphism_has_nonzero_col_last_n2`.

4. **Linearity in Theorems 4.2 and 4.3 (`main.tex`, lines 736–792)**:
   - *Source statement*: For $\mu_0$, Theorem 4.1 holds unconditionally for all (not a priori linear)
     $2$-local automorphisms (`mu0_isTwoLocalAutomorphism_iff`), because $e_1$ generates $\mu_0$ as
     an algebra. For the filiform algebras $\mu_{1,1}, \mu_{1,2}, \mu_{1,3}, \mu_{1,4}$ ($n > 3$),
     the proof of Theorem 4.2 on lines 764–781 shows that for any $2$-local automorphism $\phi$,
     the parameters $a_1^{x, e_1}, \dots, a_n^{x, e_1}$ agree with those of $\varphi_{e_1, e_n}$ and
     the parameters $b_{n-1}^{e_n, x}, b_n^{e_n, x}$ agree with those of $\varphi_{e_1, e_n}$, and
     concludes on line 780 that $\phi(x) = \varphi_{e_1, e_n}(x)$. Because $a_{n-1}$ and $b_{n-1}$
     are independent annihilation parameters in `FiliformModel`, agreement with $\varphi_{e_1, e_n}$
     holds on all basis vectors $e_1, \dots, e_n$, on $\{x \mid x_n = 0\}$, and on $F e_n$
     (`filiformModel_twoLocalAutomorphism_basis_agreement`,
     `mu11_twoLocalAutomorphism_basis_agreement`), and implies $\phi = \varphi_{e_1, e_n}$ whenever
     $\phi$ is linear (`mu11_linear_isTwoLocalAutomorphism_iff`,
     `mu12_linear_isTwoLocalAutomorphism_iff`, `mu13_linear_isTwoLocalAutomorphism_iff`,
     `mu14_linear_isTwoLocalAutomorphism_iff`).
   - *Counterexample for non-linear maps*: The map
     $\phi(x) = x + (\text{if } x_n = 0 \text{ then } 0 \text{ else } x_1) e_{n-1}$
     (`filiformNonlinearTwoLocal`) is a $2$-local automorphism on every $\mu_{1,1}, \mu_{1,2},
     \mu_{1,3}, \mu_{1,4}$ for $n > 3$ (`isTwoLocalAutomorphism_filiformNonlinearTwoLocal`) that is
     not additive ($\phi(e_1 + e_n) = e_1 + e_{n-1} + e_n \ne \phi(e_1) + \phi(e_n)$) and hence not
     an automorphism (`not_exists_automorphism_filiformNonlinearTwoLocal`,
     `mu11_exists_nonlinear_twoLocalAutomorphism`, `mu12_exists_nonlinear_twoLocalAutomorphism`,
     `mu13_exists_nonlinear_twoLocalAutomorphism`, `mu14_exists_nonlinear_twoLocalAutomorphism`).

## Source & Attribution

- **Title**: *Local and 2-local automorphisms of finite-dimensional nilpotent associative algebras*
- **Author(s)**: F. N. Arzikulov, I. A. Karimjanov, S. M. Umrzaqov
- **Copyright**: Copyright © 2023 F. N. Arzikulov, I. A. Karimjanov, S. M. Umrzaqov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.13720 (`arXiv:2305.13720v1`); arXiv math.RA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, classifications, automorphism descriptions, local automorphism characterizations,
proper local automorphism constructions, and $2$-local automorphism theorems in `arXiv:2305.13720v1`
are formalized under standard Lean axioms inside `namespace Papers.arxiv_2305_13720`:

1. **Section 1 (Preliminaries — Null-Filiform and Filiform Associative Algebras)**:
   - Algebra power series $\mathcal{A}^1 = \mathcal{A}$,
     $\mathcal{A}^{i+1} = \sum_{k=1}^i \mathcal{A}^k \mathcal{A}^{i-k+1}$ (`algPow`), nilpotency
     (`IsNilpotentAlgebra`), and nilpotency index (`nilindex`).
   - Null-filiform algebras (`IsNullFiliform`), the canonical $n$-dimensional model algebra
     $\mu_0$ (`Mu0`), and the classification theorem (`nullFiliform_nonUnitalAlgEquiv_mu0`,
     Theorem 1.1) proving that every $n$-dimensional null-filiform associative algebra over a
     field is isomorphic (`≃ₙₐ[F]`) to $\mu_0$.
   - Filiform algebras (`IsFiliform`), the parameterized filiform family `FiliformModel` and its
     four canonical $n$-dimensional models $\mu_{1,1}, \mu_{1,2}, \mu_{1,3}, \mu_{1,4}$
     (`Mu11`, `Mu12`, `Mu13`, `Mu14`), their pairwise non-isomorphism for $n > 3$
     (`not_nonempty_mu11_equiv_mu12`, `not_nonempty_mu11_equiv_mu13`,
     `not_nonempty_mu11_equiv_mu14`, `not_nonempty_mu12_equiv_mu13`,
     `not_nonempty_mu12_equiv_mu14`, `not_nonempty_mu13_equiv_mu14`), and the classification
     theorem (`filiform_classification`, Theorem 1.2) proving that for $n > 3$ every
     $n$-dimensional filiform associative algebra over an algebraically closed field (generalizing
     the characteristic-zero hypothesis in the preprint) is isomorphic to one of $\mu_{1,1},
     \mu_{1,2}, \mu_{1,3}, \mu_{1,4}$.

2. **Section 2 (Automorphisms of $\mu_0$ and $\mu_{1,1}, \mu_{1,2}, \mu_{1,3}, \mu_{1,4}$)**:
   - Homogeneous polynomial power coefficients
     $\sum_{k_1 + \dots + k_i = j} a_{k_1} \cdots a_{k_i}$ (`homPolyCoeff`) and convolution laws
     (`homPolyCoeff_succ`, `homPolyCoeff_add`).
   - Explicit characterizations of all automorphisms of $\mu_0$ (`mu0_automorphism_iff`,
     `mu0_automorphism_iff_form`, Theorem 2.1) and of $\mu_{1,1}, \mu_{1,2}, \mu_{1,3}, \mu_{1,4}$
     for $n > 3$ (`mu11_automorphism_iff`, Theorem 2.2; `mu12_automorphism_iff`, Theorem 2.3;
     `mu13_automorphism_iff`, Theorem 2.4; `mu14_automorphism_iff`,
     `mu14_automorphism_dim_four_iff`, Theorem 2.5).

3. **Section 3 (Local Automorphisms and Proper Local Automorphisms)**:
   - Matrix characterizations of local automorphisms (`IsLocalAutomorphism`) of $\mu_0$
     (`mu0_isLocalAutomorphism_iff`, Theorem 3.1), $\mu_{1,1}$ (`mu11_isLocalAutomorphism_iff`,
     Theorem 3.2), $\mu_{1,2}$ (`mu12_isLocalAutomorphism_iff`,
     `mu12_isLocalAutomorphism_dim_four_iff`, Theorem 3.3), $\mu_{1,3}$
     (`mu13_isLocalAutomorphism_iff`, Theorem 3.4), and $\mu_{1,4}$
     (`mu14_isLocalAutomorphism_iff`, `mu14_isLocalAutomorphism_dim_four_iff`,
     `mu14_isLocalAutomorphism_of_unitDiag`, `mu14_localAutomorphism_diag_pow_eq_one`,
     Theorem 3.5).
   - Explicit constructions of proper local automorphisms (`IsProperLocalAutomorphism`, i.e., local
     automorphisms that are not automorphisms) on all five algebras $\mu_0, \mu_{1,1}, \mu_{1,2},
     \mu_{1,3}, \mu_{1,4}$ (`exists_isProperLocalAutomorphism_mu0`,
     `exists_isProperLocalAutomorphism_mu11`, `exists_isProperLocalAutomorphism_mu12`,
     `exists_isProperLocalAutomorphism_mu13`, `exists_isProperLocalAutomorphism_mu14`, Remark 3.6).

4. **Section 4 ($2$-Local Automorphisms)**:
   - Proof that every $2$-local automorphism (`IsTwoLocalAutomorphism`, without assuming linearity
     a priori) of $\mu_0$ is an automorphism (`mu0_exists_automorphism_of_isTwoLocalAutomorphism`,
     `mu0_isTwoLocalAutomorphism_iff`, Theorem 4.1).
   - Proof that on $\mu_{1,1}, \mu_{1,2}, \mu_{1,3}, \mu_{1,4}$ ($n > 3$), every $2$-local
     automorphism agrees with a single global automorphism $\varphi_{e_1, e_n}$ on all basis vectors
     $e_1, \dots, e_n$, on $\{x \mid x_n = 0\}$, and on $F e_n$
     (`filiformModel_twoLocalAutomorphism_basis_agreement`,
     `mu11_twoLocalAutomorphism_basis_agreement`), so every linear $2$-local automorphism is an
     automorphism (`mu11_linear_isTwoLocalAutomorphism_iff`, Theorem 4.2;
     `mu12_linear_isTwoLocalAutomorphism_iff`, `mu13_linear_isTwoLocalAutomorphism_iff`,
     `mu14_linear_isTwoLocalAutomorphism_iff`, Theorem 4.3), together with explicit non-linear
     $2$-local automorphisms (`mu11_exists_nonlinear_twoLocalAutomorphism`, etc.; see
     `## Formalization Notes`).

## Module Map

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2305_13720/Defs.lean` | Power filtration `algPow`, `IsNullFiliform`, `IsFiliform`, canonical algebras `Mu0`, `FiliformModel` (`Mu11`–`Mu14`), `homPolyCoeff`, `IsLocalAutomorphism`, `IsTwoLocalAutomorphism` |
| `Papers/arxiv_2305_13720/Classification.lean` | Section 1 classification of null-filiform (Theorem 1.1) and filiform (Theorem 1.2) associative algebras and pairwise non-isomorphism of $\mu_{1,1}, \mu_{1,2}, \mu_{1,3}, \mu_{1,4}$ |
| `Papers/arxiv_2305_13720/Automorphisms.lean` | Section 2 descriptions of automorphisms of $\mu_0$ (Theorem 2.1) and $\mu_{1,1}, \mu_{1,2}, \mu_{1,3}, \mu_{1,4}$ (Theorems 2.2–2.5) |
| `Papers/arxiv_2305_13720/LocalAutomorphisms.lean` | Section 3 descriptions of local automorphisms (Theorems 3.1–3.5) and Remark 3.6 proper local automorphisms |
| `Papers/arxiv_2305_13720/TwoLocalAutomorphisms.lean` | Section 4 characterizations of $2$-local automorphisms of $\mu_0$ (Theorem 4.1) and $\mu_{1,1}, \mu_{1,2}, \mu_{1,3}, \mu_{1,4}$ (Theorems 4.2–4.3) |
| `Papers/arxiv_2305_13720/` | Top-level umbrella export |
