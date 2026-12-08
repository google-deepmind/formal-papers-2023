# Operator Relations Characterizing Higher-Order Differential Operators

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Włodzimierz Fechner, Eszter Gselmann, and Aleksandra Świątczak, *"Operator relations characterizing higher-order differential operators"* (`arXiv:2309.03572v1`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical discrepancies identified during the formalization of Włodzimierz Fechner, Eszter Gselmann, and Aleksandra Świątczak, *"Operator relations characterizing higher-order differential operators"* (`arXiv:2309.03572v1`, compiled source `main.tex`), together with machine-checked counterexamples and amended statements in `namespace Papers.arxiv_2309_03572`.

### 1. Proposition 2 (`prop_KonMil2`, Section 2, `main.tex` lines 448–475, specifically line 471): the $k = 0$ subcase

- **Source statement**: Let $r \ge 1$, $k \ge 0$, and $\Omega \subset \mathbb{R}^r$ be a domain. Assume $T, A : \mathscr{C}^k(\Omega) \to \mathscr{C}(\Omega)$ satisfy the second-order Leibniz relation
  $$T(f \cdot g) = T(f) \cdot g + f \cdot T(g) + 2 A(f) \cdot A(g) \qquad (f, g \in \mathscr{C}^k(\Omega)),$$
  with $A$ non-degenerate and depending non-trivially on derivatives when $k \ge 2$. Line 471 states that *"if $k = 0$, then necessarily $b \equiv 0$ and $c \equiv 0$"*, which in the representation formula (lines 458–469) implies $A \equiv 0$ and $T(f)(x) = a(x) f(x) \ln |f(x)|$.
- **Note**: For $k = 0$ (where no non-degeneracy or derivative-dependence hypothesis is imposed on $A$), $A$ need not vanish identically, and $T(f)(x)$ need not have the form $a(x) f(x) \ln |f(x)|$.
- **Machine-checked counterexamples** (`Papers/arxiv_2309_03572/HigherOrderLeibniz.lean`):
  - `Papers.arxiv_2309_03572.prop2_k0_counterexample_linear`: On $r = 1$, $k = 0$, and the domain $\Omega = (0, 1) \subset \mathbb{R}$, the operators $T(f) = -2f$ and $A(f) = f$ on $C^0(\Omega, \mathbb{R})$ satisfy $T(f \cdot g) = T(f) \cdot g + f \cdot T(g) + 2 A(f) \cdot A(g)$, while $A(1)(1/2) = 1 \neq 0$ and $T(1)(1/2) = -2 \neq 0$ cannot equal $a(1/2) \cdot 1 \cdot \ln |1| = 0$.
  - `Papers.arxiv_2309_03572.prop2_k0_counterexample_logSq`: Even under the normalization $A(1) = 0$, on $r = 1$, $k = 0$, $\Omega = (0, 1)$, the operators $T(f)(x) = f(x)(\ln |f(x)|)^2$ and $A(f)(x) = f(x)\ln |f(x)|$ (extended continuously by $0$ at $f(x) = 0$) satisfy the second-order Leibniz equation with $A(e)(1/2) = e \neq 0$, while $T$ is not of the single-logarithm form $a(x) f(x) \ln |f(x)|$.
- **Amended statements proved** (`Papers/arxiv_2309_03572/HigherOrderLeibniz.lean`):
  - `Papers.arxiv_2309_03572.secondOrderLeibnizOp_zero_of_A_eq_zero`: Under the additional hypothesis $A = 0$ (corresponding to $b \equiv 0, c \equiv 0$), $T(f)(x) = a(x) f(x) \ln |f(x)|$ for a continuous function $a \in C(\Omega, \mathbb{R})$.
  - `Papers.arxiv_2309_03572.secondOrderLeibnizOp_leibnizA_iff`: When $A : C(\Omega, \mathbb{R}) \to C(\Omega, \mathbb{R})$ satisfies the first-order Leibniz rule (as occurs in the inductive step of Theorem 2), $T$ and $A$ satisfy the second-order Leibniz relation if and only if there exist $a, c_A \in C(\Omega, \mathbb{R})$ such that $A(f)(x) = c_A(x) f(x) \ln |f(x)|$ and
    $$T(f)(x) = a(x) f(x) \ln |f(x)| + c_A(x)^2 f(x) (\ln |f(x)|)^2.$$

### 2. Theorem 2 (`thm2`, Section 2, `main.tex` lines 479–537, equations (7) and (8), lines 486–494)

- **Source statement**: Let $r, N \ge 1$ and $\Omega \subset \mathbb{R}^r$ be a domain. If $(T_\alpha)_{|\alpha| \le N}$ on $\mathscr{C}(\Omega)$ satisfies $T_{\mathbf{0}} = \mathrm{id}$ and $T_\alpha(f \cdot g) = \sum_{\beta \le \alpha} \binom{\alpha}{\beta} T_\beta(f) \cdot T_{\alpha - \beta}(g)$ (equation (6)), Theorem 2 asserts the existence of continuous functions $\{c_\alpha \in \mathscr{C}(\Omega) : 0 < |\alpha| \le N\}$ satisfying the quadratic constraints
  $$\sum_{\mathbf{0} \lneq \beta \lneq \alpha} \binom{\alpha}{\beta} c_\beta(x) c_{\alpha - \beta}(x) = 0 \qquad (\text{equation }(7))$$
  and the single-logarithm representation
  $$T_\alpha(f)(x) = c_\alpha(x) f(x) \ln(|f(x)|) \qquad (\text{equation }(8)).$$
- **Note**: In the proof at line 529, the middle sum $\sum_{\mathbf{0} \lneq \beta \lneq \alpha} \binom{\alpha}{\beta} c_\beta(x) c_{\alpha-\beta}(x) f(x) (\ln |f(x)|)^2$ is not forced to vanish by equation (6); rather, it is balanced by a $c_\beta c_{\alpha-\beta} f(x)(\ln |f(x)|)^2$ term in $T_\alpha(f)(x)$, and at higher orders by powers $(\ln |f(x)|)^m$ ($1 \le m \le |\alpha|$) governed by exponential Bell polynomials.
- **Machine-checked counterexample** (`Papers/arxiv_2309_03572/BellCharacterization.lean`):
  - `Papers.arxiv_2309_03572.thm2_counterexample_rank1_order2`: On $r = 1$, $N = 2$, and the domain $\Omega = (0, 1) \subset \mathbb{R}$, the sequence $T_{(0)}(f) = f$, $T_{(1)}(f)(x) = f(x)\ln |f(x)|$, $T_{(2)}(f)(x) = f(x)(\ln |f(x)|)^2$ satisfies $T_{(0)} = \mathrm{id}$ and the generalized moment equation of rank $1$ and order $2$, whereas equation (7) at $\alpha = (2)$ forces $2 c_{(1)}(1/2)^2 = 0$, contradicting $T_{(1)}(e)(1/2) = e \neq 0$ in equation (8).
- **Amended statements proved** (`Papers/arxiv_2309_03572/BellCharacterization.lean`):
  - `Papers.arxiv_2309_03572.bellLogOp_isGeneralizedMomentSeqOfOrder` and `Papers.arxiv_2309_03572.thm2_repaired_iff`: A family $(T_\alpha)_{|\alpha| \le N}$ on $C(\Omega, \mathbb{R})$ with $T_{\mathbf{0}} = \mathrm{id}$ is a generalized moment sequence of rank $r$ and order $N$ if and only if there exists a unique family $\{c_\alpha \in C(\Omega, \mathbb{R}) : 0 < |\alpha| \le N\}$ such that
    $$T_\alpha(f)(x) = f(x)\,\Phi_\alpha\!\left((c_\beta(x))_{0 < |\beta| \le N},\, \ln |f(x)|\right)$$
    (`bellLogOp N c α`), where $\Phi_\alpha$ is the truncated exponential Bell / Faà di Bruno polynomial.
  - `Papers.arxiv_2309_03572.thm2_vanishing_quadratics_iff`: For a generalized moment sequence on $C(\Omega, \mathbb{R})$ with $T_{\mathbf{0}} = \mathrm{id}$ and Bell coefficients $(c_\alpha)_{0 < |\alpha| \le N}$, the single-logarithm representation (8) ($T_\alpha(f)(x) = c_\alpha(x) f(x) \ln |f(x)|$) holds if and only if the quadratic compatibility equations (7) hold for all $0 < |\alpha| \le N$.

## Source & Attribution

- **Title**: *Operator relations characterizing higher-order differential operators*
- **Author(s)**: Włodzimierz Fechner, Eszter Gselmann, Aleksandra Świątczak
- **Copyright**: Copyright © 2023 Włodzimierz Fechner, Eszter Gselmann, Aleksandra Świątczak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.03572 (`arXiv:2309.03572v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

The original definitions, remarks, lemmas, propositions, and theorems of `arXiv:2309.03572v1` (Sections 1 and 2) are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). For Proposition 2 (`prop_KonMil2`, cited from `[KonMil18, Theorem 7.1]`), this formalization covers the $k = 0$ subcase used in Theorem 2 (including explicit counterexamples and sharp repaired $k = 0$ characterizations); the $k \ge 1$ differential representation involving first- and second-order Fréchet derivatives is cited external background not formalized here. Function spaces on an open domain $\Omega \subset \mathbb{R}^r$ are modeled directly on Mathlib's `EuclideanSpace ℝ (Fin r)`, `TopologicalSpace.Opens`, `C(Ω, ℝ)` (`ContinuousMap`), `C^N⟮𝓡 r, Ω; 𝓘(ℝ, ℝ), ℝ⟯` (`ContMDiffMap`), and `Ω ≃ₘ^N⟮𝓡 r, 𝓡 r⟯ Ω` (`Diffeomorph`).

During formalization, two overclaims in the $k = 0$ / $C(\Omega, \mathbb{R})$ setting of Section 2 (Proposition 2 at $k = 0$ and Theorem 2) were identified. Both are proved false by explicit machine-checked counterexamples on $\Omega = (0, 1) \subset \mathbb{R}^1$, and their sharp repaired characterizations (via exponential Bell polynomials $\Phi_\alpha$) are proved under standard Lean axioms. See `## Formalization Notes` for details.

## Section-to-Module Mapping

| Source Reference (`arXiv:2309.03572v1`) | Lean Module | Key Declarations in `namespace Papers.arxiv_2309_03572` |
|---|---|---|
| Section 1: Multi-index notation, Definition 1 (`dfn`), Remark 1, Remark 2, ring-valued extension | [`MultiIndexMoment.lean`](Papers/arxiv_2309_03572/MultiIndexMoment.lean) | `multiIndexHeight`, `multiIndexFactorial`, `multiIndexBinom`, `IsExponential`, `IsMomentSeqOfOrder`, `IsGeneralizedMomentSeq`, `IsGeneralizedMomentSeqOfOrder`, `isGeneralizedMomentSeqOfOrder_one_iff`, `eq_zero_of_zero_eq_zero`, `zero_isExponential_or_zero` |
| Section 1: Multi-index partial derivatives $D^\alpha$, Leibniz rule (1), Remark 3 | [`PartialDerivativeMoment.lean`](Papers/arxiv_2309_03572/PartialDerivativeMoment.lean) | `coordPartial`, `iterCoordPartial`, `multiIndexPartial`, `multiIndexPartial_mul`, `partialDerivOp`, `partialDerivOp_zero`, `partialDerivOp_mul`, `partialDerivOp_isGeneralizedMomentSeqOfOrder` |
| Subsection 2.1: Theorem 1 (`thm`, non-bijective $T_{\mathbf{0}} \equiv 1$) | [`MultiIndexMoment.lean`](Papers/arxiv_2309_03572/MultiIndexMoment.lean) | `eq_zero_of_zero_eq_one_of_hasZero`, `thm1_nonbijective_const_one` |
| Subsection 2.2: Lemma 1 (`lem`, diffeomorphism generator $T_{\mathbf{0}}(f) = f \circ \tau$) | [`MultiIndexMoment.lean`](Papers/arxiv_2309_03572/MultiIndexMoment.lean) | `lem1_diffeomorph_iff` |
| Section 2: Definition 2 (`dfn`), Definition 3 (`dfn`), Proposition 1 (`prop_KonMil`) | [`LeibnizCharacterization.lean`](Papers/arxiv_2309_03572/LeibnizCharacterization.lean) | `IsNonDegenerateOp`, `DependsNonTriviallyOnDeriv`, `realLogPow`, `continuous_realLogPow`, `realLogPow_mul`, `IsLeibnizOp`, `leibnizOp_iff_exists_continuous_log` |
| Section 2: Proposition 2 (`prop_KonMil2`, $k = 0$ counterexamples & repaired $k = 0$ theorems), Bell polynomials | [`HigherOrderLeibniz.lean`](Papers/arxiv_2309_03572/HigherOrderLeibniz.lean) | `IsSecondOrderLeibnizOp`, `unitIntervalOpen`, `prop2_k0_counterexample_linear`, `prop2_k0_counterexample_logSq`, `secondOrderLeibnizOp_zero_of_A_eq_zero`, `secondOrderLeibnizOp_leibnizA_iff`, `bellGenPoly`, `bellPoly`, `bellPoly_add` |
| Section 2: Theorem 2 (`thm2`, counterexample, exact Bell-polynomial characterization, and (7) $\iff$ (8)) | [`BellCharacterization.lean`](Papers/arxiv_2309_03572/BellCharacterization.lean) | `bellLogOp`, `bellLogOp_isGeneralizedMomentSeqOfOrder`, `thm2_counterexample_rank1_order2`, `thm2_repaired_iff`, `thm2_vanishing_quadratics_iff` |
| Root export module | [`Papers/arxiv_2309_03572/`](Papers/arxiv_2309_03572/) | Re-exports all modules above |
