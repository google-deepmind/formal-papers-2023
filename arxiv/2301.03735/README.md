# Multipliers and weak multipliers of algebras (`arXiv:2301.03735v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yuji Kobayashi and Sin-Ei Takahasi, *Multipliers and weak multipliers of
algebras* (`arXiv:2301.03735v1`), verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record statement discrepancies identified while formalizing the compiled LaTeX
source `main.tex` (`arXiv:2301.03735v1`, Yuji Kobayashi and
Sin-Ei Takahasi, *Multipliers and weak multipliers of algebras*).

### 1. Nonlinear Composition and Jordan Identity in Proposition 2.1 (`main.tex:114–118`)

- **Source statement**: Proposition 2.1 states that $A^A$ is an associative algebra over $K$ with
  pointwise addition and composition and that $M(A)$ and $M'(A)$ are a unital subalgebra and a
  Jordan subalgebra of $A^A$ (with $T \circ S = TS + ST$).
- **Note**: For nonlinear mappings $T, U, V : A \to A$, composition $(T \cdot U)(x) =
  T(U(x))$ is right-distributive ($(T + U) \circ V = T \circ V + U \circ V$) and left-linear in
  scalars ($(c T) \circ U = c (T \circ U)$), but fails left distributivity
  $T \circ (U + V) = T \circ U + T \circ V$ and left scalar compatibility
  $T \circ (c U) = c (T \circ U)$ in general. Likewise, $M'(A)$ is closed under the
  anticommutator $T \circ S = TS + ST$, but fails the Jordan identity
  $((T \circ T) \circ U) \circ T = (T \circ T) \circ (U \circ T)$ on nonlinear maps in general.
  Full associative and Jordan algebra structures hold on the linear subspaces $LM(A)$ and
  $LM'(A)$ (and therefore also on $M(A)$ and $M'(A)$ whenever $A_0 = \{0\}$, where every weak
  multiplier is linear by Corollary 2.4).
- **Counterexamples & formalization**: Verified on the 1- and 2-dimensional associative zero
  algebras `ZeroAlg K` and `ZeroPairAlg K` over any field $K$ (with $\mathrm{char}\,K \ne 2$ for
  scalar/Jordan-identity failures) in [`Annihilators.lean`](Papers/arxiv_2301_03735/Annihilators.lean):
  - `erratum1_multiplier_not_left_distrib`
  - `erratum1_multiplier_not_mul_smul`
  - `erratum1_weakMultiplier_not_jordan_left_distrib`
  - `erratum1_weakMultiplier_not_jordan_identity`

### 2. Matrix Representation of $LM(S_2)$ in Section 6, Case (vi) (`main.tex:1124`)

- **Source statement**: For the 3-dimensional associative algebra $S_2$ with multiplication table
  $\begin{pmatrix} e & 0 & 0 \\ 0 & g & 0 \\ 0 & 0 & 0 \end{pmatrix}$, equation (`main.tex:1124`)
  prints
  $$LM(S_2) = \left\{\begin{pmatrix}a & 0 & 0 \\ 0 & p & 0 \\ 0 & t & 0\end{pmatrix} \;\Big|\; a, p, t \in K\right\}.$$
- **Note**: As derived immediately above at `main.tex:1121`,
  $M(S_2) = \{T^{a,p} \mid a,p \in K\} \oplus \{R \in (Kg)^A \mid R(Ke + Kg) = \{0\}\}$ where
  $T^{a,p}(u_1 e + u_2 f + u_3 g) = a u_1 e + p u_2 f + p u_3 g$. Any linear $R$ with $R(A) \subseteq Kg$
  and $R(Ke + Kg) = \{0\}$ satisfies $R(e) = R(g) = 0$ and $R(f) = t g$ for some $t \in K$, so
  $$T^{a,p} + R = \begin{pmatrix}a & 0 & 0 \\ 0 & p & 0 \\ 0 & t & p\end{pmatrix}$$
  with $(3,3)$ entry $p$ rather than $0$. In particular, for $a = 0, p = 1, t = 0$, the printed matrix
  $\begin{pmatrix}0 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 0\end{pmatrix}$ sends $f \mapsto f$ and $g \mapsto 0$,
  failing $f T(f) = T(f^2)$ since $f \cdot f = g \ne 0 = T(g)$.
- **Counterexample and formalization**: Formalized in
  [`ThreeDimAssociativeStraight.lean`](Papers/arxiv_2301_03735/ThreeDimAssociativeStraight.lean) via
  `erratum2_s2_paper_matrix_not_multiplier` and `s2_linearMultiplier_iff_mat3`.

### 3. Annihilator Summand in $M'(Z_2)$ in Section 7 (`main.tex:1458`)

- **Source statement**: For the 3-dimensional zeropotent algebra $Z_2$ with multiplication table
  $\begin{pmatrix} 0 & g & 0 \\ -g & 0 & g \\ 0 & -g & 0 \end{pmatrix}$, line `main.tex:1458`
  prints
  $$M'(Z_2) = \{T_a \mid a \in K\} \oplus (K(f+g))^A.$$
- **Note**: Line `main.tex:1451` establishes $A_0 = \mathrm{Ann}_l(Z_2) = \mathrm{Ann}_r(Z_2) =
  K(e+g)$, and lines `main.tex:1462` and `main.tex:1471` consistently use $(K(e+g))^A$. Thus
  $(K(f+g))^A$ in `main.tex:1458` is a typographical substitution for $(K(e+g))^A$; indeed, the
  map $u \mapsto u_1(f+g)$ taking values in $K(f+g)$ fails $e T(e) = T(e) e$ because
  $e(f+g) = g \ne -g = (f+g)e$.
- **Counterexample and formalization**: Formalized in [`ThreeDimZeropotent.lean`](Papers/arxiv_2301_03735/ThreeDimZeropotent.lean)
  via `erratum3_z2_f_plus_g_not_weakMultiplier` and `z2_isWeakMultiplier_iff`.

### 4. Minor Notation Note in Section 6, Case (iv) (`main.tex:1029`)

- Line `main.tex:1028` states $\mathrm{Ann}_l(C_3) = Ke + Kf$, while line `main.tex:1029` writes
  $A/(Ke + Kg)$ instead of $A/(Ke + Kf)$ for the quotient $\overline{Z_l}(C_3)$; the resulting
  multiplier set $\{S_a \mid a \in K\}$ is unaffected and is proved in
  `c3_isWeakMultiplier_iff` and `c3_isMultiplier_iff` in
  [`ThreeDimAssociativeUnitalCurled.lean`](Papers/arxiv_2301_03735/ThreeDimAssociativeUnitalCurled.lean).

## Source & Attribution

- **Title**: *Multipliers and weak multipliers of algebras*
- **Author(s)**: Yuji Kobayashi, Sin-Ei Takahasi
- **Copyright**: Copyright © 2023 Yuji Kobayashi, Sin-Ei Takahasi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.03735 (`arXiv:2301.03735v1`); arXiv math.RA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Notes

- **Axioms**: Every theorem in this formalization is proved unconditionally from Mathlib and
  TauCeti under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Scope**: Covers all compiled definitions, propositions, lemmas, theorems, corollaries, and
  case determinations in Sections 2–7 of `main.tex`
  (`arXiv:2301.03735v1`), including all 24 families of 3-dimensional associative algebras
  ($U_0, \dots, U_4$, $C_0, \dots, C_4$, $S_1, \dots, S_4$, $W_1, W_2, W_4, \dots, W_{10}, W_3(k)$)
  and all 10 families of 3-dimensional zeropotent algebras ($Z_0, \dots, Z_9$). Where the paper
  determines multipliers over a base field $K$ with $\mathrm{char}\,K \ne 2$, the corresponding
  theorems state explicit hypotheses (`[Field K]`, `(2 : K) ≠ 0`).
- **Source discrepancies**: Three minor statement discrepancies in `arXiv:2301.03735v1` (nonlinear
  distributivity/Jordan-identity claims in Proposition 2.1, a missing $(3,3)$ entry $p$ in
  $LM(S_2)$ in Section 6 Case (vi), and $K(f+g)$ for $A_0 = K(e+g)$ in $M'(Z_2)$ in Section 7)
  are documented with compiling counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

All declarations live in `namespace Papers.arxiv_2301_03735`:

- [`Papers/arxiv_2301_03735/`](Papers/arxiv_2301_03735/): Root umbrella importing all ten
  formalization modules.
- [`Defs.lean`](Papers/arxiv_2301_03735/Defs.lean): Function-space carrier `FunMap A` ($A^A$), predicates
  `IsWeakMultiplier` and `IsMultiplier`, submodules/subalgebras $M(A), M'(A), LM(A), LM'(A)$,
  Jordan-subalgebra structures under $TS + ST$ and $(TS + ST)/2$ (Proposition 2.1), opposite
  algebra invariance $M(A^{\mathrm{op}}) = M(A)$ and $M'(A^{\mathrm{op}}) = M'(A)$
  (Proposition 2.2), and algebra-isomorphism transport.
- [`Annihilators.lean`](Papers/arxiv_2301_03735/Annihilators.lean): Left, right, and two-sided annihilators
  $\mathrm{Ann}_l(A), \mathrm{Ann}_r(A), A_0$, automatic linearity criteria (Proposition 2.3,
  Corollary 2.4), invariance of annihilators under weak multipliers (Proposition 2.5), maps into
  $A_0$ and zero algebras (Proposition 2.6), and counterexamples for nonlinear composition in
  Proposition 2.1.
- [`NihilDecomposition.lean`](Papers/arxiv_2301_03735/NihilDecomposition.lean): Nihil decompositions $A = A_1 \oplus A_0$
  and $T = T_1 + T_0$, algebra and Jordan isomorphisms $M(A_1) \simeq M_1(A)$ and
  $M'(A_1) \simeq M'_1(A)$, direct-sum decompositions (9)–(10), and the multiplier criterion on
  $T = T_1 + R$ (Theorem 3.1, Corollary 3.2).
- [`MatrixEquation.lean`](Papers/arxiv_2301_03735/MatrixEquation.lean): Basis criteria for linear (weak) multipliers
  (Lemma 4.1) and multiplication-table matrix equations $\mathbf{A} T = T^t \mathbf{A}$ and
  $T(\mathbf{A}) = \mathbf{A} T = T^t \mathbf{A}$ (Theorem 4.2).
- [`Associative.lean`](Papers/arxiv_2301_03735/Associative.lean): Associative algebras with $A_0 = \{0\}$
  (Proposition 5.1), left/right/two-sided centers $Z_l(A), Z_r(A), Z(A)$ (Lemma 5.2),
  central-element multiplier equivalences (Lemma 5.3), one-sided identity properties (Lemma 5.4),
  and quotient-center isomorphisms $\overline{Z_l}(A) \simeq LM(A)$,
  $\overline{Z_r}(A) \simeq LM(A)$, and $Z(A) \simeq LM(A)$ (Theorem 5.5).
- [`ThreeDimDefs.lean`](Papers/arxiv_2301_03735/ThreeDimDefs.lean): Canonical 3-dimensional structure-constant algebra
  carrier `ThreeDimTable.Alg`, standard basis `stdBasis`, associativity/unitality constructors,
  transpose-opposite equivalence `transposeAlgEquiv`, and basis/matrix bridges.
- [`ThreeDimAssociativeUnitalCurled.lean`](Papers/arxiv_2301_03735/ThreeDimAssociativeUnitalCurled.lean): Complete
  determination of $M'(A), M(A), LM'(A), LM(A)$ for the unital algebras $U_0, \dots, U_4$ and
  curled algebras $C_0, \dots, C_4$ (Section 6, Cases (0), (i)–(iv)).
- [`ThreeDimAssociativeStraight.lean`](Papers/arxiv_2301_03735/ThreeDimAssociativeStraight.lean): Complete
  determination of $M'(A), M(A), LM'(A), LM(A)$ for the straight algebras $S_1, \dots, S_4$ and
  waved algebras $W_1, W_2, W_4$ (Section 6, Cases (v)–(xi)).
- [`ThreeDimAssociativeWaved.lean`](Papers/arxiv_2301_03735/ThreeDimAssociativeWaved.lean): Complete determination of
  $M'(A), M(A), LM'(A), LM(A)$ for the waved algebras $W_5, \dots, W_{10}$ and the parametric
  family $W_3(k)$ (Section 6, Cases (xii)–(xv)).
- [`ThreeDimZeropotent.lean`](Papers/arxiv_2301_03735/ThreeDimZeropotent.lean): Zeropotent algebras, rank $\ge 2$
  rigidity (Lemma 7.1, Theorem 7.2), and complete determination of $M'(A), M(A), LM'(A), LM(A)$
  for all 10 families $Z_0, \dots, Z_9$, including $Z_1 \simeq C_1$ and the detailed analysis of
  $Z_2$ (Section 7).
