# Complex Symmetric Weighted Composition Operators on $\mathcal{H}^2_2(\mathbb{D})$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Molla Basir Ahamed and Taimur Rahman, *Complex symmetric weighted
composition operators on the space $\mathcal{H}^2_2(\mathbb{D})$* (`arXiv:2311.15192v1`).

## Formalization Notes

The following notes record four discrepancies encountered while formalizing Molla Basir Ahamed and
Taimur Rahman, *Complex symmetric weighted composition operators on the space
$\mathcal{H}^2_2(\mathbb{D})$* (`arXiv:2311.15192v1`), together with compiling Lean counterexamples
and sharp amended statements on the canonical space carriers.

### 1. Strict Inclusion $\mathcal{H}^2_2(\mathbb{D}) \subsetneq \mathcal{S}^2(\mathbb{D})$ and Norm Inequivalence

- **Source location (`arXiv:2311.15192v1`)**: Abstract and Section 1 (`main.tex`, lines 75 and 106).
- **Note**: The introduction describes $\mathcal{H}^2_2(\mathbb{D})$ as introducing *"an equivalent norm for the space $\mathcal{S}^2(\mathbb{D})$"*, where $\mathcal{S}^2(\mathbb{D}) = \{f \in H(\mathbb{D}) : \|f\|_{\mathcal{S}^2}^2 = |f(0)|^2 + \|f'\|_{H^2}^2 < \infty\}$ has coefficient weights $w_{\mathcal{S}^2}(n) = 1 + n^2 \asymp n^2$. However, the $\mathcal{H}^2_2(\mathbb{D})$ weight $w_n = \frac{(n+2)^5}{n+1} \asymp n^4$ grows quartically rather than quadratically, so $\mathcal{H}^2_2(\mathbb{D})$ is the second-derivative Hardy space (strictly contained in $\mathcal{S}^2(\mathbb{D})$ with inequivalent norms).
- **Lean counterexample & sharp statement (`Papers/arxiv_2311_15192/DerivativeCharacterization.lean`)**:
  - `s2ErratumWitness` is the analytic function $f(z) = \sum_{n=0}^\infty \frac{1}{(n+1)^2} z^n$, which lies in `S2Space` ($\sum_{n=0}^\infty \frac{1+n^2}{(n+1)^4} < \infty$) while $\sum_{n=0}^\infty \frac{(n+2)^5}{n+1}\frac{1}{(n+1)^4} = \sum_{n=0}^\infty \frac{(n+2)^5}{(n+1)^5} = \infty$ (`erratum_s2_not_subset_h22`).
  - `erratum_s2_norm_not_equiv` proves that no constant $C > 0$ satisfies $\|p\|_{\mathcal{H}^2_2} \le C \|p\|_{\mathcal{S}^2}$ for all $p \in \mathcal{H}^2_2(\mathbb{D})$ (witnessed on monomials $z^n$).
  - `mem_h22_iff_hardy_bergman` and `mem_h22_iff_secondDeriv_in_diskHardyTwo` give the exact characterization: $f \in \mathcal{H}^2_2(\mathbb{D}) \iff f'' \in H^2(\mathbb{D})$ (equivalently, $f, f', f'' \in H^2(\mathbb{D}) \cap A^2(\mathbb{D})$).

### 2. Lower Operator-Norm Bound for Multiplication Operators $M_f$

- **Source location (`arXiv:2311.15192v1`)**: Theorem 3.3 (`main.tex`, lines 251, 255, and 264).
- **Note**: Theorem 3.3 states $\max\{\|f\|_\infty, \|f\|_{\mathcal{H}^2_2}\} \le \|M_f\|$, deduced in line 255 from $\|M_f\| \ge \|M_f 1\| = \|f\|_{\mathcal{H}^2_2}$. Because the constant function $1 \in \mathcal{H}^2_2(\mathbb{D})$ is not a unit vector — its norm is $\|1\|_{\mathcal{H}^2_2} = \sqrt{w_0} = \sqrt{32}$ — evaluating $M_f$ on $1$ yields $\|M_f\| \ge \frac{\|M_f 1\|_{\mathcal{H}^2_2}}{\|1\|_{\mathcal{H}^2_2}} = \frac{\|f\|_{\mathcal{H}^2_2}}{\sqrt{32}}$.
- **Lean counterexample & sharp statement (`Papers/arxiv_2311_15192/MultiplicationOperator.lean`)**:
  - `erratum_thm_3_3_lower_bound` evaluates on the constant symbol $f = 1$, where $M_1 = \mathrm{id}$ has operator norm $\|M_1\| = 1 < \sqrt{32} = \|1\|_{\mathcal{H}^2_2}$.
  - `thm_3_3_norm_bounds` proves the sharp two-sided estimate
    $$\max\Bigl\{\|f\|_\infty,\, \frac{\|f\|_{\mathcal{H}^2_2}}{\sqrt{32}}\Bigr\} \le \|M_f\| \le 2\sqrt{2}\sqrt{\zeta(4)-\zeta(5)}\,\|f\|_{\mathcal{H}^2_2}.$$

### 3. Coefficient Comparison in the Converse Proof of Theorem 3.4

- **Source location (`arXiv:2311.15192v1`)**: Proof of Theorem 3.4 (`main.tex`, lines 412–419, Equations (3.11) and (3.12)).
- **Note**: In the converse proof of Theorem 3.4, the kernel symmetry identity (3.10) is symmetric under exchanging $z \leftrightarrow w$, and equating the $[z^3 w^1]$ coefficients on both sides (Equations (3.11) and (3.12)) is written in the source as yielding a nontrivial condition forcing $a_0 = 0$ or $a_1 = 0$. In fact, expanding $q(z)/p(z) = \sum_{i=1}^\infty c_i a_0^{i-1} z^i$ gives $c_1 = 1$, $c_2 = \frac{111611}{248832}$, and $c_3 = \frac{1503837019}{5904900000}$, for which
  $$\frac{2}{3^5}\Bigl(\frac{4}{5^5}a_0^4 + \frac{3}{4^5}a_0^2 a_1 c_1 + \frac{2}{3^5}a_0^2 a_1 c_2 + \frac{1}{2^5}a_0^2 a_1 c_3\Bigr) = \frac{4}{5^5}\Bigl(\frac{2}{3^5}a_0^4 + \frac{3}{2^5}a_0^2 a_1 c_1\Bigr)$$
  holds identically for all $a_0, a_1 \in \mathbb{C}$ (reflecting the $z \leftrightarrow w$ symmetry at order $w^1$, which determines the Taylor coefficients of $q/p$).
- **Lean verification & repaired proof (`Papers/arxiv_2311_15192/WeightedCompositionSymmetry.lean`)**:
  - `erratum_thm_3_4_z3w_identity` verifies the exact algebraic identity between the $[z^3 w^1]$ expressions (3.11) and (3.12) for all $a_0, a_1 \in \mathbb{C}$.
  - `thm_3_4_converse_only_if` proves the theorem's conclusion ($a_0 = 0 \lor a_1 = 0$ whenever $a_2 \ne 0$, i.e. $\Psi \not\equiv 0$) by comparing the $[z^3 w^2]$ coefficients of (3.10), where the $a_0^3 a_1$ terms cancel identically and the remaining term yields $-\frac{58423561}{4246732800000}\,a_0 a_1^2 = 0$.

### 4. Non-Degeneracy Hypotheses in Theorem 3.4

- **Source location (`arXiv:2311.15192v1`)**: Statement and proof of Theorem 3.4 (`main.tex`, Section 4, Equations (3.5)–(3.6)).
- **Note**: When $\Psi \equiv 0$ (equivalently $a_2 = 0$), the weighted composition operator $W_{0,\phi} = 0$ is trivially $\mathcal{J}$-symmetric for every holomorphic self-map $\phi : \mathbb{D} \to \mathbb{D}$. In this degenerate case, neither the symbol representation $\phi(z) = a_0 + a_1 q(z)/p(z)$ in the necessity direction nor the dichotomy $a_0 = 0 \lor a_1 = 0$ in the converse direction holds in general. In the source proof, passing from Equation (3.5) to Equation (3.6) cancels $\Psi(0)$ on both sides, implicitly assuming $\Psi(0) \ne 0$ (which, via Equation (3.4), is equivalent to $\Psi \not\equiv 0$).
- **Lean formalization (`Papers/arxiv_2311_15192/WeightedCompositionSymmetry.lean`)**:
  - `thm_3_4_necessity` includes the explicit non-degeneracy hypothesis that $\Psi$ is not identically zero (equivalently $\Psi(0) \ne 0$).
  - `thm_3_4_converse_only_if` includes the explicit non-degeneracy hypothesis $a_2 \ne 0$.

## Source & Attribution

- **Title**: Complex symmetric weighted composition operators on the space $\mathcal{H}^2_2(\mathbb{D})$
- **Author(s)**: Molla Basir Ahamed, Taimur Rahman
- **Copyright**: Copyright © 2023 Molla Basir Ahamed, Taimur Rahman (retained under the license below)
- **Source**: <https://arxiv.org/abs/2311.15192> (`arXiv:2311.15192v1`, 26 November 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  <https://creativecommons.org/licenses/by/4.0/>
  (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: Both the source work and this adapted formalization are provided
  without warranties of any kind (see Section 5 of CC BY 4.0,
  <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: This folder (`Papers/arxiv_2311_15192/`) and
  `Papers/arxiv_2311_15192/` are an AI-generated Lean 4 formalization adapted from the source
  preprint, translating and proving the paper's mathematical definitions, propositions, theorems, and
  examples in Lean 4, together with formal counterexamples and sharp repairs for four statement
  discrepancies documented in `## Formalization Notes`. No endorsement by or affiliation with the
  original authors or copyright holders is implied.

## Scope

All definitions, theorems, and counterexamples in `Papers.arxiv_2311_15192` are proved in Lean 4
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and
zero additional axioms.

The formalization covers Sections 1–4 of `arXiv:2311.15192v1` on canonical weighted Hardy, Hardy
$H^2(\mathbb{D})$, and Bergman $A^2(\mathbb{D})$ Hilbert space carriers:

1. **The Hilbert space $\mathcal{H}^2_2(\mathbb{D})$ and its derivative characterization (Sections 1–2)**:
   defining weight $w_n = (n+2)^5/(n+1)$, reproducing kernel $K_w(z) = \sum_{n=0}^\infty
   \frac{n+1}{(n+2)^5}(\overline{w}z)^n$, Schwarz conjugation $(\mathcal{J}f)(z) =
   \overline{f(\overline{z})}$, norm constant $\zeta(4) - \zeta(5)$, orthonormal basis $\{e_n\}$,
   derivative-norm representation in terms of $f, f', f''$ in $H^2(\mathbb{D})$ and
   $A^2(\mathbb{D})$, strict inclusion $\mathcal{H}^2_2(\mathbb{D}) \subsetneq H^2(\mathbb{D})$,
   and the strict inclusion $\mathcal{H}^2_2(\mathbb{D}) \subsetneq \mathcal{S}^2(\mathbb{D})$
   (see `## Formalization Notes`, Item 1).
2. **Multiplication operators and Banach algebra bounds (Section 3)**: sharp supremum norm bound
   $\|f\|_\infty \le \sqrt{\zeta(4)-\zeta(5)}\|f\|_{\mathcal{H}^2_2}$, Schur convolution bound and
   uniform convergence on $\overline{\mathbb{D}}$, submultiplicativity $\|fg\|_{\mathcal{H}^2_2} \le
   2\sqrt{2}\sqrt{\zeta(4)-\zeta(5)}\|f\|_{\mathcal{H}^2_2}\|g\|_{\mathcal{H}^2_2}$, boundedness
   characterization $M_f \in \mathcal{B}(\mathcal{H}^2_2(\mathbb{D})) \iff f \in
   \mathcal{H}^2_2(\mathbb{D})$, and sharp two-sided operator norm bounds
   $\max\{\|f\|_\infty, \|f\|_{\mathcal{H}^2_2}/\sqrt{32}\} \le \|M_f\| \le
   2\sqrt{2}\sqrt{\zeta(4)-\zeta(5)}\|f\|_{\mathcal{H}^2_2}$ (see `## Formalization Notes`, Item 2).
3. **Hilbert–Schmidt and $\mathcal{J}$-symmetric composition operators (Section 4)**: Hilbert–Schmidt
   summability $\sum_{n=0}^\infty \|C_\phi e_n\|^2 < \infty$ for $\phi \in \mathcal{H}^2_2(\mathbb{D})$
   with $\|\phi\|_\infty < 1$, and rigidity $\phi(z) = az$ ($a \in \mathbb{D}$) for $\mathcal{J}$-symmetric
   composition operators $C_\phi$.
4. **Complex symmetric weighted composition operators (Section 4, labeled Theorem 3.4 in source)**:
   explicit symbol formulas $\phi(z) = a_0 + a_1 q_{a_0}(z)/p_{a_0}(z)$ and $\Psi(z) = a_2 p_{a_0}(z)$
   when $W_{\Psi,\phi}$ is $\mathcal{J}$-symmetric (with $\Psi(0) \ne 0$, i.e. $\Psi \not\equiv 0$),
   sufficiency of $a_0 = 0$ or $a_1 = 0$, and converse necessity $a_0 = 0 \lor a_1 = 0$ when
   $a_2 \ne 0$ (proved via fourth-order Taylor expansion at $0$, correcting the third-order
   coefficient comparison in the source; see `## Formalization Notes`, Items 3 and 4).

## Section-to-Module Map

| Source reference (`arXiv:2311.15192v1`) | Mathematical content | Lean module & main declarations |
|:--- |:--- |:--- |
| Section 1 (pp. 1–3) | Weight $w_n = (n+2)^5/(n+1)$, space $\mathcal{H}^2_2(\mathbb{D})$, kernel $K_w$, conjugation $\mathcal{J}$ | [`Space.lean`](Papers/arxiv_2311_15192/Space.lean): `h22Weight`, `H22Space`, `h22Kernel`, `h22SchwarzConj` |
| Section 1 (pp. 2–3) | Derivative inner product and norm via $H^2(\mathbb{D})$ and $A^2(\mathbb{D})$; comparison with $\mathcal{S}^2(\mathbb{D})$ | [`DerivativeCharacterization.lean`](Papers/arxiv_2311_15192/DerivativeCharacterization.lean): `inner_eq_hardy_bergman`, `norm_sq_eq_hardy_bergman`, `mem_h22_iff_hardy_bergman`, `erratum_s2_not_subset_h22`, `erratum_s2_norm_not_equiv` |
| Section 2, Proposition 2.1 & Example 2.1 | Normed space structure, polynomials in $\mathcal{H}^2_2(\mathbb{D})$, strict inclusion $\mathcal{H}^2_2(\mathbb{D}) \subsetneq H^2(\mathbb{D})$ | [`Space.lean`](Papers/arxiv_2311_15192/Space.lean): `polyToH22`, `exampleNotInH22Hardy`, `norm_exampleNotInH22Hardy_sq`; [`DerivativeCharacterization.lean`](Papers/arxiv_2311_15192/DerivativeCharacterization.lean): `prop_2_1_strict_inclusion` |
| Section 2, Theorem 2.1 | Orthonormal basis $e_n(z) = \sqrt{(n+1)/(n+2)^5}z^n$ of $\mathcal{H}^2_2(\mathbb{D})$ | [`Space.lean`](Papers/arxiv_2311_15192/Space.lean): `h22Basis`, `inner_h22Monomial`, `thm_2_1_orthonormalBasis` |
| Section 3, Theorem 3.1 | Sharp supremum bound $\|f\|_\infty \le \sqrt{\zeta(4)-\zeta(5)}\|f\|_{\mathcal{H}^2_2}$ | [`MultiplicationOperator.lean`](Papers/arxiv_2311_15192/MultiplicationOperator.lean): `thm_3_1_supNorm_le`, `h22Extremal`, `thm_3_1_sharp` |
| Section 3, Proposition 3.1 | Schur weight property, uniform disk-algebra continuity, and Banach algebra structure | [`MultiplicationOperator.lean`](Papers/arxiv_2311_15192/MultiplicationOperator.lean): `isSchurWeight_h22Weight`, `pro_3_1_algebra`, `pro_3_1_continuousOn_closedBall` |
| Section 3, Theorem 3.2 | Submultiplicative norm bound $\|fg\|_{\mathcal{H}^2_2} \le 2\sqrt{2}\sqrt{\zeta(4)-\zeta(5)}\|f\|_{\mathcal{H}^2_2}\|g\|_{\mathcal{H}^2_2}$ | [`MultiplicationOperator.lean`](Papers/arxiv_2311_15192/MultiplicationOperator.lean): `thm_3_2_norm_mul_le` |
| Section 3, Theorem 3.3 | Boundedness of $M_f \iff f \in \mathcal{H}^2_2(\mathbb{D})$ and two-sided operator norm bounds | [`MultiplicationOperator.lean`](Papers/arxiv_2311_15192/MultiplicationOperator.lean): `thm_3_3_bounded_iff`, `thm_3_3_norm_bounds`, `erratum_thm_3_3_lower_bound` |
| Section 4, Theorem 4.1 | Hilbert–Schmidt property of $C_\phi$ for $\phi \in \mathcal{H}^2_2(\mathbb{D})$ with $\|\phi\|_\infty < 1$ | [`CompositionOperators.lean`](Papers/arxiv_2311_15192/CompositionOperators.lean): `h22CompOpOfSupLtOne`, `thm_4_1_isHilbertSchmidt` |
| Section 4, Theorem 4.2 | Characterization of $\mathcal{J}$-symmetric composition operators $C_\phi$ as $\phi(z) = az$ ($a \in \mathbb{D}$) | [`CompositionOperators.lean`](Papers/arxiv_2311_15192/CompositionOperators.lean): `thm_4_2_forward`, `thm_4_2_converse` |
| Section 4, Theorem 3.4 | Explicit symbol formulas and $a_0 = 0 \lor a_1 = 0$ dichotomy for $\mathcal{J}$-symmetric $W_{\Psi,\phi}$ | [`WeightedCompositionSymmetry.lean`](Papers/arxiv_2311_15192/WeightedCompositionSymmetry.lean): `h22SymbolP`, `h22SymbolQ`, `thm_3_4_necessity`, `thm_3_4_converse_if`, `thm_3_4_converse_only_if`, `erratum_thm_3_4_z3w_identity` |
