# Variable T-Product and Zero-Padding Tensor Completion with Applications (`arXiv:2305.07837v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Liqun Qi, Rui Yan, Ziyan Luo, Hong Yan, and Gaohang Yu, *"Variable T-Product and Zero-Padding Tensor Completion with Applications"* (`arXiv:2305.07837v1`).

## Scope

Every definition, proposition, lemma, theorem, and algorithmic subproblem in Sections 2–4 and Appendices A–D of `arXiv:2305.07837v1` is formalized and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`). Under `siamart220329` (per-section theorem and equation numbering), theorem-like environments share a per-section counter (`Definition 2.1`, `Definition 3.1`–`Theorem 3.10`, `Definition D.1`–`Theorem D.4`) and equations are numbered per section (`(2.1)`–`(2.5)`, `(3.1)`–`(3.35)`, `(D.1)`–`(D.2)`):

- **Section 2 & Section 3.1 (`Basic.lean`)**: Third-order tensor inner product, Frobenius and $\ell_\infty$ norms, Hadamard product, mode-3 DFT orthogonality and Plancherel identities (Eqs. `(2.1)`–`(2.4)`), tensor tubal rank (`Definition 2.1`), TCTF feasibility (Eq. `(2.5)`), variable tubal product $\mathbf{a} \odot_v \mathbf{b}$ (`Definition 3.1`, Eq. `(3.1)`), commutativity and unit laws (`Proposition 3.2`, Eqs. `(3.2)`–`(3.3)`), tubal transpose (`Definition 3.3`), variable T-product $\mathcal{A} *_v \mathcal{B}$ (`Definition 3.5`, Eq. `(3.4)`), ZDFT matrix $T_{vp}$, exact characterizations of associativity ($v = p$ or $v \ge 2p - 1$) and the transpose-product law (`Proposition 3.4`; holds iff $v = p$ or $p \le 2$), and explicit counterexamples outside those regimes.
- **Section 3.2–3.3 & Appendices A–C (`ZDFT.lean`)**: Mode-3 ZDFT and inverse ZDFT transforms (Eqs. `(3.5)`–`(3.7)`, `(3.10)`–`(3.13)`), ZDFT convolution identity (`Proposition 3.6`, Eq. `(3.8)`), zero-padding T-product representation (`Proposition 3.7`, Eq. `(3.9)`), block-diagonal ZDFT matrices, variable tensor tubal rank $\mathrm{Rank}_v(\mathcal{C})$ (`Definition 3.8`), H-product $\bar{\mathcal{X}} *_H \bar{\mathcal{Y}}$ (`Definition 3.9`, Eq. `(3.14)`), equivalence $\mathrm{Rank}_v(\mathcal{C}) \le r \iff \exists \bar{\mathcal{X}}, \bar{\mathcal{Y}},\, \bar{\mathcal{C}}(T) = \bar{\mathcal{X}} *_H \bar{\mathcal{Y}}$ (`Theorem 3.10`, first part), counterexample showing $\mathrm{Rank}_v(\mathcal{A} *_v \mathcal{B})$ can exceed $r$ when $v > p$ (`Theorem 3.10`, second part), and sharp rank upper bounds.
- **Section 3.4 & Section 4 (`OptimizationModel.lean`, `PAMClosedForm.lean`, `ADMMAndIndicators.lean`)**: Total variation difference operators $\mathcal{D}_1, \mathcal{D}_2$, VTCTF-TV and V-TCTF optimization models Eqs. `(3.15)`–`(3.16)` and Eq. `(3.35)`, blockwise convexity in $\mathcal{X}, \mathcal{Y}, \mathcal{C}$, joint non-convexity, existence and uniqueness of PAM subproblem minimizers (Eq. `(3.17)`), closed-form PAM $\mathcal{X}$- and $\mathcal{Y}$-subproblem updates Eqs. `(3.18)`–`(3.19)` at $v = p$ (with counterexamples for $v > p$), ADMM equality-split reformulation Eq. `(3.20)`, soft-thresholding updates Eqs. `(3.26)`–`(3.27)` (for subproblems `(3.21)`–`(3.22)`), dual multiplier updates Eqs. `(3.24)`–`(3.25)`, Neumann Laplacian DCT-II Sylvester solver Eqs. `(3.29)`–`(3.33)`, exact optimality of Eq. `(3.34)` for $\Omega = \emptyset$ (with counterexample for $\Omega \ne \emptyset$ at $p = 2, v = 3$), inner ADMM step `admmInnerStep`, `Algorithm 3.1` step operator, and Section 4 `PSNR` and `SSIM` evaluation functions (`ssim` reproduces the non-standard printed formula in Section 4 verbatim, omitting $+ c_1$ in the numerator and multiplying $\mu_{\mathcal{C}}^2 \mu_{\mathcal{C}_{\mathrm{true}}}^2$ in place of $\mu_{\mathcal{C}}^2 + \mu_{\mathcal{C}_{\mathrm{true}}}^2$ in the denominator).
- **Appendix D (`Convergence.lean`)**: Vectorization bijections $\mathbb{I}_i, \mathbb{V}_i$, vectorized objective $\tilde{F}$ (Eq. `(D.1)`, using $*_v$ per Eqs. `(3.16)` and `(3.17)`, resolving the missing subscript $_v$ in Appendix D's definition of $G$, and proving exact equivalence `tildeObj_eq_vtctfTVObj` for any $v$), both the observation-only feasible set (`tildeObj`, matching Eq. `(3.16)`) and Appendix D's `[0, 1]` box-constrained feasible set $\tilde{S}$ (`tildeFeasibleSetBox` / `tildeObjBox`, where unobserved entries satisfy $w(i) \in [0, 1]$), semialgebraic Kurdyka–Łojasiewicz property of $\tilde{F}$ on $\hat{S}$ (`Lemma D.3`), global convergence and finite trajectory length of bounded PAM sequences (Eq. `(D.2)`) to a critical point of $\tilde{F}$ (`Theorem D.4`, built on `LocalKLConvergence.lean` for `Lemma D.2`, which also fixes the uniform-over-$k$ quantifier slip on $a, b$ in H1–H2 per Attouch–Bolte–Svaiter 2013), and a concrete non-degenerate domain witness at $v = 3 = 2p - 1$ where $\mathcal{X}^\star *_3 \mathcal{Y}^\star \ne \mathcal{X}^\star * \mathcal{Y}^\star$.

Section 4 additionally reports numerical experiments (PSNR, SSIM, and CPU runtimes in Figure 2, Figure 3, and Table 1) on video and image benchmarks; those empirical table measurements are not mathematical theorems, while the mathematical definitions of `PSNR` and `SSIM` from Section 4 are formalized in `ADMMAndIndicators.lean`.

Five compiled mathematical statements in `arXiv:2305.07837v1` do not hold as stated under the paper's standing assumptions ($v > p$ or $\Omega \ne \emptyset$); each is documented with a verified Lean counterexample and sharp repair in [Formalization Notes](#formalization-notes).

## Module Map

| File | Paper Reference | Contents |
| :--- | :--- | :--- |
| [`Papers/arxiv_2305_07837/`](Papers/arxiv_2305_07837/) | All | Root export module re-exporting all six submodules |
| [`Basic.lean`](Papers/arxiv_2305_07837/Basic.lean) | §2.1–2.3, §3.1 | Tensor norms, mode-3 DFT, $\odot_v$, $*_v$, $T_{vp}$, associativity & `Proposition 3.4` refutations/repairs |
| [`ZDFT.lean`](Papers/arxiv_2305_07837/ZDFT.lean) | §3.2–3.3, App. A–C | Mode-3 ZDFT/IZDFT, $\mathrm{Rank}_v$, H-product, `Theorem 3.10` refutation & sharp rank bounds |
| [`OptimizationModel.lean`](Papers/arxiv_2305_07837/OptimizationModel.lean) | §3.4 | TV operators, VTCTF-TV / V-TCTF models, block convexity, PAM subproblem well-posedness |
| [`PAMClosedForm.lean`](Papers/arxiv_2305_07837/PAMClosedForm.lean) | §3.4 | Tensor transpose/adjoints, PAM $\mathcal{X}/\mathcal{Y}$ closed-form updates Eqs. `(3.18)`–`(3.19)` & $v > p$ counterexamples |
| [`ADMMAndIndicators.lean`](Papers/arxiv_2305_07837/ADMMAndIndicators.lean) | §3.4, §4 | Equality split Eq. `(3.20)`, Eqs. `(3.26)`–`(3.27)`, Eqs. `(3.24)`–`(3.25)`, DCT-II Sylvester Eqs. `(3.29)`–`(3.33)`, Eq. `(3.34)` refutation, `Algorithm 3.1`, `PSNR` & `SSIM` |
| [`Convergence.lean`](Papers/arxiv_2305_07837/Convergence.lean) | App. D | Vectorization, $*_v$ equivalence, `[0, 1]` box & unconstrained $\tilde{F}$, semialgebraic KŁ (`Lemma D.3`), PAM convergence (`Theorem D.4`), $v = 3$ witness |
| [`LocalKLConvergence.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Optimization/VariationalAnalysis/LocalKLConvergence.lean) | App. D (`Lemma D.2`) | Reusable Attouch–Bolte–Svaiter local KŁ convergence theorem for descent sequences |

## Source & Attribution

- **Title**: *Variable T-Product and Zero-Padding Tensor Completion with Applications*
- **Authors / Creators**: Liqun Qi, Rui Yan, Ziyan Luo, Hong Yan, Gaohang Yu
- **Copyright Notice**: Copyright © 2023 Liqun Qi, Rui Yan, Ziyan Luo, Hong Yan, Gaohang Yu
- **Source Identifier & URL**: `arXiv:2305.07837v1` (<https://arxiv.org/abs/2305.07837>)
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — canonical license deed <https://creativecommons.org/licenses/by/4.0/> and full legal code <https://creativecommons.org/licenses/by/4.0/legalcode>
- **Warranty Disclaimer**: This adapted work and the underlying source material are provided "as-is" without warranties or conditions of any kind, either express or implied (see CC BY 4.0 §5, <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Adaptation / Modification Notice**: This directory and its supporting modules constitute an AI-generated Lean 4 formalization and accompanying documentation translated and adapted from the compiled LaTeX source of `arXiv:2305.07837v1`.
- **Non-Endorsement Notice**: No endorsement of this formalization or any adaptation by the original authors or licensors is implied (see CC BY 4.0 §2(a)(5)(B)).

## Formalization Notes

### Source Discrepancies and Sharp Repairs in `arXiv:2305.07837v1`

Five mathematical claims in the compiled LaTeX source of Liqun Qi, Rui Yan, Ziyan Luo, Hong Yan, and Gaohang Yu, *"Variable T-Product and Zero-Padding Tensor Completion with Applications"* (`arXiv:2305.07837v1`, <https://arxiv.org/abs/2305.07837>), do not hold as stated under the paper's standing assumptions ($m, n, p, v \ge 1$ and $v > p$). For each item, the Lean 4 formalization commits a public counterexample theorem on genuine tensor carriers under standard Lean axioms and establishes the sharp repaired statement.

---

### 1. Non-Associativity of the Variable Tubal Product $\odot_v$ and Variable T-Product $*_v$

- **Source location**: `arXiv:2305.07837v1`, Section 3.1 (immediately following `Proposition 3.2`, Eqs. `(3.2)`–`(3.3)`, and `Definition 3.5`, Eq. `(3.4)`).
- **Compiled claim**: Immediately following `Proposition 3.2` (Eqs. `(3.2)`–`(3.3)`), Section 3.1 states that for $v > p$, $\mathbb{K}_p = (\mathbb{R}^p, +, \odot_v)$ is a commutative ring with unity $\mathbf{e}$; Section 3.4 also treats $*_v$ as associative in algebraic manipulations (while Eqs. `(3.18)`–`(3.19)` fail primarily due to the failure of Frobenius adjointness of $*_v$ for $v > p$, documented in Note 4 below).
- **Why it fails**: Because indices in `Definition 3.1`, Eq. `(3.1)`, are restricted to $i, j \in \{1, \dots, p\}$ with $i + j - k - 1 \equiv 0 \pmod{v}$, intermediate products whose index sum falls in $\{p + 1, \dots, v\}$ are truncated before the second multiplication when $p < v < 2p - 1$.
- **Counterexample (`Basic.lean`)**:
  - `Papers.arxiv_2305_07837.erratum_varVecProd_not_associative`: For $p = 3$, $v = 4$, $\mathbf{a} = (0, 1, 0)$, $\mathbf{b} = (0, 1, 0)$, and $\mathbf{c} = (0, 0, 1)$,
    $$(\mathbf{a} \odot_4 \mathbf{b}) \odot_4 \mathbf{c} = (1, 0, 0) \ne (0, 0, 0) = \mathbf{a} \odot_4 (\mathbf{b} \odot_4 \mathbf{c}).$$
  - `Papers.arxiv_2305_07837.erratum_varTProd_not_associative`: Embedding $\mathbf{a}, \mathbf{b}, \mathbf{c}$ as $1 \times 1 \times 3$ tensors $\mathcal{A}, \mathcal{B}, \mathcal{C}$ gives $(\mathcal{A} *_4 \mathcal{B}) *_4 \mathcal{C} \ne \mathcal{A} *_4 (\mathcal{B} *_4 \mathcal{C})$.
- **Sharp repair (`Basic.lean`)**:
  - `Papers.arxiv_2305_07837.varVecProd_assoc_iff`: For $0 < p \le v$, $\odot_v$ is associative on $\mathbb{R}^p$ if and only if $v = p$ or $v \ge 2p - 1$.
  - `Papers.arxiv_2305_07837.tubalNonAssocCommRing` & `Papers.arxiv_2305_07837.tubalCommRing`: $(\mathbb{R}^p, +, \odot_v)$ is a `NonAssocCommRing` for all $0 < p \le v$, and a `CommRing` if and only if $v = p$ or $v \ge 2p - 1$.
  - `Papers.arxiv_2305_07837.varTProd_assoc`: $\mathcal{A} *_v (\mathcal{B} *_v \mathcal{C}) = (\mathcal{A} *_v \mathcal{B}) *_v \mathcal{C}$ holds whenever $v = p$ or $v \ge 2p - 1$.

---

### 2. Failure of the Tubal Transpose-Product Law $(\mathbf{a} \odot_v \mathbf{b})^\top = \mathbf{b}^\top \odot_v \mathbf{a}^\top$

- **Source location**: `arXiv:2305.07837v1`, Section 3.1, `Proposition 3.4`.
- **Compiled claim**: For any $\mathbf{a}, \mathbf{b} \in \mathbb{K}_p$, $(\mathbf{a} \odot_v \mathbf{b})^\top = \mathbf{b}^\top \odot_v \mathbf{a}^\top$.
- **Why it fails**: The tubal transpose reverses entries $2, \dots, p$ modulo $p$, whereas $\odot_v$ reduces index sums modulo $v$. When $p \ge 3$ and $v > p$, reversing indices changes sums modulo $v$.
- **Counterexample (`Basic.lean`)**:
  - `Papers.arxiv_2305_07837.erratum_tubalTranspose_varVecProd` (instantiated at $v = 4$ in `erratum_tubalTranspose_varVecProd_four` and at the recommended $v = 2p - 1 = 5$ in `erratum_tubalTranspose_varVecProd_five`): For $p = 3$, every $v > 3$, and $\mathbf{a} = \mathbf{b} = (0, 1, 0)$,
    $$(\mathbf{a} \odot_v \mathbf{b})^\top = (0, 1, 0) \ne (0, 0, 0) = \mathbf{b}^\top \odot_v \mathbf{a}^\top.$$
- **Sharp repair (`Basic.lean`)**:
  - `Papers.arxiv_2305_07837.tubalTranspose_varVecProd_iff` & `Papers.arxiv_2305_07837.tubalTranspose_varVecProd_of_eq_or_le_two`: For $0 < p \le v$, $(\mathbf{a} \odot_v \mathbf{b})^\top = \mathbf{b}^\top \odot_v \mathbf{a}^\top$ holds for all $\mathbf{a}, \mathbf{b} \in \mathbb{R}^p$ if and only if $v = p$ or $p \le 2$.

---

### 3. Variable Tubal Rank Bound for Variable T-Products

- **Source location**: `arXiv:2305.07837v1`, Section 3.3, `Theorem 3.10` (second statement).
- **Compiled claim**: If $\mathcal{C} \in \mathbb{R}^{m \times n \times p}$ satisfies $\mathcal{C} = \mathcal{A} *_v \mathcal{B}$ for some $\mathcal{A} \in \mathbb{R}^{m \times r \times p}$ and $\mathcal{B} \in \mathbb{R}^{r \times n \times p}$, then $\mathrm{Rank}_v(\mathcal{C}) \le r$.
- **Why it fails**: By `Proposition 3.7` (Eq. `(3.9)`), $\mathcal{A} *_v \mathcal{B}$ truncates the zero-padded T-product $\mathcal{A}_0 * \mathcal{B}_0$ to its first $p$ frontal slices before applying the $v \times p$ ZDFT. That slice truncation can break the slicewise matrix factorization $\bar{\mathcal{C}}(T)^{(l)} = \bar{\mathcal{A}}(T)^{(l)} \bar{\mathcal{B}}(T)^{(l)}$ whenever $v > p$ and $p \ge 2$.
- **Counterexample (`ZDFT.lean`)**:
  - `Papers.arxiv_2305_07837.erratum_varTubalRank_varTProd_gt` & `Papers.arxiv_2305_07837.erratum_varTubalRank_varTProd_three`: For $m = n = 2$, $r = 1$, $p = 2$, $v = 3 = 2p - 1$, $\mathcal{A}(0, 0, :) = (1, 0)$, $\mathcal{A}(1, 0, :) = (0, 1)$, $\mathcal{B}(0, 0, :) = (1, 0)$, and $\mathcal{B}(0, 1, :) = (0, 1)$, the product $\mathcal{C} = \mathcal{A} *_3 \mathcal{B}$ has zeroth ZDFT slice $\begin{pmatrix} 1 & 1 \\ 1 & 0 \end{pmatrix}$ of rank $2 > 1$, so $\mathrm{Rank}_3(\mathcal{C}) = 2 > r$.
- **Sharp repairs (`ZDFT.lean`)**:
  - `Papers.arxiv_2305_07837.varTubalRank_varTProd_le_of_eq_or_le_one`: $\mathrm{Rank}_v(\mathcal{A} *_v \mathcal{B}) \le r$ holds whenever $v = p$ or $p \le 1$.
  - `Papers.arxiv_2305_07837.varTubalRank_varTProd_le_of_trailing_zero`: $\mathrm{Rank}_v(\mathcal{A} *_v \mathcal{B}) \le r$ holds for general $v \ge p$ whenever the trailing slices $k \in \{p, \dots, v - 1\}$ of $\mathcal{A}_0 * \mathcal{B}_0$ vanish.
  - `Papers.arxiv_2305_07837.varTubalRank_varTProd_le_mul`: For all dimensions $m, r, n, p, v$, $\mathrm{Rank}_v(\mathcal{A} *_v \mathcal{B}) \le \min(\min(m, n), p r)$.

---

### 4. PAM $\mathcal{X}$- and $\mathcal{Y}$-Subproblem Normal Equations for $v > p$

- **Source location**: `arXiv:2305.07837v1`, Section 3.4, Eqs. `(3.18)` and `(3.19)` (for the PAM subproblems in Eq. `(3.17)`).
- **Compiled claim**: For $v > p$ and $\rho_1, \rho_2 > 0$, the unique minimizers $\mathcal{X}^{k+1}$ and $\mathcal{Y}^{k+1}$ of the quadratic PAM subproblems `(3.17)` satisfy the variable-T-product normal equations `(3.18)` and `(3.19)` with tubal transpose $(\cdot)^*$.
- **Why it fails**: Because $\mathcal{A} \mapsto \mathcal{A} *_v \mathcal{B}$ is not adjoint to $\mathcal{C} \mapsto \mathcal{C} *_v \mathcal{B}^*$ under the Frobenius inner product when $v > p$ (modular reduction modulo $v$ lacks circular wrap-around on $\{0, \dots, p - 1\}$), the gradient of $\frac{1}{2}\|\mathcal{X} *_v \mathcal{Y}^k - \mathcal{C}^k\|_F^2$ does not match `(3.18)` or `(3.19)` when $v > p$.
- **Counterexamples (`PAMClosedForm.lean`)**:
  - `Papers.arxiv_2305_07837.erratum_pamX_eq3_false` & `Papers.arxiv_2305_07837.erratum_pamY_eq4_false`: For $m = q = n = 1$, $p = 2$, $v = 3$, $\rho_1 = \rho_2 = 1$, $\mathcal{Y}^k(0, 0, :) = (0, 1)$, and $\mathcal{C}^k(0, 0, :) = (0, 1)$, the unique minimizer is $\mathcal{X}^{k+1}(0, 0, :) = (1/2, 0) \ne 0$, whereas the right-hand side of `(3.18)` vanishes identically (and symmetrically for `(3.19)`).
- **Sharp repair (`PAMClosedForm.lean`)**:
  - `Papers.arxiv_2305_07837.isMin_pamXSubObj_iff_tProd_eq` & `Papers.arxiv_2305_07837.isMin_pamYSubObj_iff_tProd_eq`: At $v = p$ (with $\rho_1, \rho_2 > 0$), the normal equations `(3.18)` and `(3.19)` hold if and only if $\mathcal{X}^{k+1}$ and $\mathcal{Y}^{k+1}$ are the unique global minimizers of their respective PAM subproblems.

---

### 5. ADMM $\mathcal{C}$-Subproblem Overwrite Rule `(3.34)` when $\Omega \ne \emptyset$

- **Source location**: `arXiv:2305.07837v1`, Section 3.4, Eqs. `(3.23)` and `(3.29)`–`(3.34)`.
- **Compiled claim**: Solving the unconstrained Sylvester system `(3.29)`–`(3.33)` and then overwriting entries on $\Omega$ by $\mathcal{G}_\Omega$ via `(3.34)` produces the exact unique minimizer $\mathcal{C}^{k+1}$ of the constrained ADMM subproblem `(3.23)`.
- **Why it fails**: The total-variation quadratic terms $\frac{\beta}{2}\|\mathcal{Q}_1 - \mathcal{D}_1 *_v \mathcal{C} + \mathcal{S}/\beta\|_F^2$ and $\frac{\mu}{2}\|\mathcal{Q}_2 - \mathcal{C} *_v \mathcal{D}_2 + \mathcal{T}/\mu\|_F^2$ couple observed coordinates in $\Omega$ to unobserved coordinates in $\Omega^c$. Projecting onto $\{\mathcal{C}_\Omega = \mathcal{G}_\Omega\}$ after solving the unconstrained normal equation ignores the boundary coupling from $\mathcal{G}_\Omega$ into $\Omega^c$.
- **Counterexample (`ADMMAndIndicators.lean`)**:
  - `Papers.arxiv_2305_07837.erratum_admmC_eq17_false`: For $m = 2$, $n = 1$, $p = 2$, $v = 3 = 2p - 1 > p$, $\beta = \mu = \rho_3 = 1$, $\Omega = \{(0, 0, 0)\}$, $\mathcal{G}(0, 0, 0) = 2$ (and $0$ elsewhere), and zero auxiliary variables, Eq. `(3.34)` outputs $\mathcal{C}^{(3.34)} = \mathcal{G}$ with objective value $6$, whereas the feasible tensor $\mathcal{C}_{\mathrm{alt}}$ with $\mathcal{C}_{\mathrm{alt}}(0, 0, 0) = 2$, $\mathcal{C}_{\mathrm{alt}}(1, 0, 0) = 1$, and $0$ elsewhere achieves strictly smaller objective value $11/2 < 6$.
- **Sharp repairs (`ADMMAndIndicators.lean`)**:
  - `Papers.arxiv_2305_07837.isMin_admmCSubObj_admmCStepEq17_of_empty`: When $\Omega = \emptyset$, Eq. `(3.34)` produces the exact global minimizer of `(3.23)` for all $0 < p \le v$ and $\beta, \mu, \rho_3 > 0$.
  - `Papers.arxiv_2305_07837.existsUnique_isMin_admmCSubObj`: For any observation set $\Omega$, the constrained ADMM subproblem `(3.23)` admits a unique global minimizer.

---

### Minor Notational and Formulation Notes

- **Non-standard printed SSIM formula (Section 4)**: Section 4 defines
  $$\mathrm{SSIM} = \frac{(2\mu_{\mathcal{C}}\mu_{\mathcal{C}_{\mathrm{true}}})(2\sigma_{\mathcal{C}\mathcal{C}_{\mathrm{true}}} + c_2)}{(\mu_{\mathcal{C}}^2 \mu_{\mathcal{C}_{\mathrm{true}}}^2 + c_1)(\sigma_{\mathcal{C}}^2 + \sigma_{\mathcal{C}_{\mathrm{true}}}^2 + c_2)},$$
  which omits $+ c_1$ in the numerator and multiplies $\mu_{\mathcal{C}}^2 \mu_{\mathcal{C}_{\mathrm{true}}}^2$ rather than adding $\mu_{\mathcal{C}}^2 + \mu_{\mathcal{C}_{\mathrm{true}}}^2$ in the denominator relative to standard SSIM. `Papers.arxiv_2305_07837.ssim` (`ADMMAndIndicators.lean`) implements the printed formula verbatim.
- **Appendix D $[0, 1]$ box constraint vs. Section 3.4 Eq. `(3.16)`**: Section 3.4 Eq. `(3.16)` constrains only the observed entries $\mathcal{C}_\Omega = \mathcal{G}_\Omega$, whereas Appendix D's $\tilde{S}$ additionally restricts unobserved entries $w(i)$ ($i \notin \mathbb{I}(\Omega)$) to $[0, 1]$. `Convergence.lean` proves both the observation-only formulation (`tildeObj`, `tendsto_critical_of_pam_bounded`) and the box-constrained Appendix D formulation (`tildeObjBox`, `tendsto_critical_of_pam_bounded_box`, and the joint domain witness `exists_nontrivial_pam_convergent_witness`), as well as the general closed semialgebraic theorem `tendsto_critical_of_pam_bounded_with`.
- **Omitted subscript $*_v$ in Appendix D and H1–H2 quantifiers in `Lemma D.2`**: `tildeG` uses $*_v$ consistently with Eqs. `(3.16)` and `(3.17)` (proved equivalent via `tildeObj_eq_vtctfTVObj`), and `LocalKLConvergence.lean` / `Convergence.lean` quantify the descent and relative-error constants $a, b > 0$ uniformly over $k \in \mathbb{N}$ per Attouch–Bolte–Svaiter (2013).
