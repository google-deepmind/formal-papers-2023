# Pseudo-Riemannian Geodesic Orbit Nilmanifolds of Signature $(n-2, 2)$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of *Pseudo-Riemannian geodesic orbit nilmanifolds of signature $(n-2, 2)$* by Zhiqi Chen, Yuri Nikolayevsky, Joseph A. Wolf, and Shaoxiang Zhang (`arXiv:2307.07937`).

## Source & Attribution

- **Title**: *Pseudo-Riemannian geodesic orbit nilmanifolds of signature $\boldsymbol{(n-2,2)}$*
- **Author(s)**: Zhiqi Chen, Yuri Nikolayevsky, Joseph A. Wolf, Shaoxiang Zhang
- **Copyright**: Copyright © 2023 Zhiqi Chen, Yuri Nikolayevsky, Joseph A. Wolf, Shaoxiang Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.07937 (`arXiv:2307.07937v1`); arXiv math.DG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

A reductive pseudo-Riemannian nilmanifold $(M = G/H, ds^2)$ with $G = N \rtimes H$ and $N$ nilpotent is governed at the Lie algebra level by the Geodesic Lemma of Dušek–Kowalski: on $(\mathfrak{n}, \langle \cdot, \cdot \rangle)$ with skew-symmetric derivation subalgebra $\mathfrak{h} \le \mathfrak{der}(\mathfrak{n}, \langle \cdot, \cdot \rangle)$, every $T \in \mathfrak{n}$ admits $A \in \mathfrak{h}$ and $k \in \mathbb{R}$ such that $\langle [T, T'] + A(T'), T \rangle = k \langle T, T' \rangle$ for all $T' \in \mathfrak{n}$.

This formalization establishes both main structural theorems of `arXiv:2307.07937` for trans-Lorentz metrics (signature $(n-2, 2)$), together with every intermediate lemma, proposition, remark, and the $12$-dimensional $4$-step nilpotent $(8,4)$ example:

- **Theorem 1** (`theorem_nondeg_derived`): If $\langle \cdot, \cdot \rangle|_{\mathfrak{n}'}$ is nondegenerate, then $\mathfrak{n}$ is abelian or $2$-step nilpotent.
- **Theorem 2** (`theorem_deg_derived`): If $\langle \cdot, \cdot \rangle|_{\mathfrak{n}'}$ is degenerate, then $(\mathfrak{n}, \langle \cdot, \cdot \rangle)$ is either a $2$-dimensional double extension of a Lorentz $G_0$-geodesic orbit nilpotent Lie algebra or a $4$-dimensional double extension of a Riemannian $G_0$-geodesic orbit nilpotent Lie algebra.
- **Subsection 2.3 Example** (`Example12`, `example12_isGeodesicOrbit`, `example12_nilpotencyLength`): An explicit $12$-dimensional $4$-step nilpotent geodesic orbit metric Lie algebra of signature $(8, 4)$ with abelian Lorentz derived algebra of signature $(3, 1)$ and orthogonal complement of signature $(5, 3)$.

All proofs are completely self-contained and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), including direct Lean proofs of the auxiliary results cited in the paper (Engel's common-kernel theorem, simultaneous triangularization in $\mathfrak{so}(p, 1)$ and $\mathfrak{so}(p, 2)$, generalized Cartan's Lemma for $r = 1, 2$, rank-$2$ alternating form pencils, rank-$1$ linear map pencils, $\mathfrak{so}(3)$/$\mathfrak{so}(4)$ normalizer rigidity, $4$-dimensional Hodge star, Gordon's Riemannian GO theorem, and Nikolayevsky–Wolf's Lorentz GO dichotomy).

## Module Structure

- `Papers/arxiv_2307_07937/`: Top-level re-export umbrella.
- `Papers/arxiv_2307_07937/Defs.lean`: Metric signature predicates (`IsDefinite`, `IsRiemannianMetric`, `IsLorentzMetric`, `IsTransLorentzMetric`), `IsGeodesicOrbit`, `IsAdInvariant`, Remark `rem:adhinv`, Remark `rem:n'def`, Gordon's theorem, Frattini generation, quadratic non-null density, Witt inequalities, equations `eq:gonondeg1`–`eq:AYX1`, and `IsDoubleExtensionPair` / `doubleExtQuotient` / `doubleExtQuotientForm`.
- `Papers/arxiv_2307_07937/SkewTriangularLorentz.lean`: Definite skew-nilpotent vanishing, Engel's common-kernel theorem, hyperbolic complements, signed orthonormal bases, simultaneous triangularization in $\mathfrak{so}(m-1, 1)$, and orthogonal dimension-$\le 2$ decomposition for abelian skew subalgebras.
- `Papers/arxiv_2307_07937/SkewTriangularTransLorentz.lean`: Simultaneous triangularization in $\mathfrak{so}(m-2, 2)$ (`eq:ip'ug1`).
- `Papers/arxiv_2307_07937/CartanLemma.lean`: Generalized Cartan's Lemma for $r = 1, 2$, even rank of alternating $2$-forms, rank-$2$ pencil common-factor lemma, and rank-$1$ linear map pencil lemma.
- `Papers/arxiv_2307_07937/SO4Normalizer.lean`: $4$-dimensional Hodge star, self-dual/anti-self-dual $\mathfrak{so}(4) = \mathfrak{so}(3) \oplus \mathfrak{so}(3)$ decomposition, $\mathfrak{so}(2)$/$\mathfrak{so}(3)$/$\mathfrak{so}(4)$ normalizer rigidity, and PSD-times-skew vanishing.
- `Papers/arxiv_2307_07937/LorentzDerived.lean`: Subsection 2.1 (`ss:dl`) — Lemma `l:ci` (a)–(e), nondegenerate-centralizer elimination, Proposition 1 (`p:dernondeg2`), and Lorentz GO nondegenerate derived algebra (`[NW, Theorem 2]`).
- `Papers/arxiv_2307_07937/TransLorentzSetup.lean`: Subsection 2.2 (`ss:tld`) part 1 — Lemma `l:tlrn'ab` and Lemma `l:csperp` (a)–(d).
- `Papers/arxiv_2307_07937/TransLorentzCases.lean`: Subsection 2.2 (`ss:tld`) part 2 — elimination of maximal abelian subalgebra Cases (i) ($\mathfrak{u}_1$) and (ii) ($\mathfrak{u}_2$) and reduction to Case (iii) with non-proportional $U, V$.
- `Papers/arxiv_2307_07937/TransLorentzCase3.lean`: Subsection 2.2 (`ss:tld`) part 3 — Lemma `l:case3gen` (a)–(d), Lemma `l:csple4` (a)–(b), Case (iii) contradiction via $\mathfrak{so}(4)$ and $4$-dimensional Hodge star, low-dimensional boundary cases $m \in \{2, 3\}$, and Proposition 2 (`p:dernondeg1`).
- `Papers/arxiv_2307_07937/DoubleExtensionBase.lean`: Section 3 (`s:double`) part 1 — Lemma `l:de` (quotient nondegeneracy, signature reduction, nilpotency, and GO inheritance), Case 1 (degeneracy $1$, semidefinite), and Case 2 (degeneracy $2$, semidefinite).
- `Papers/arxiv_2307_07937/DoubleExtension.lean`: Section 3 (`s:double`) part 2 — Case 3 (degeneracy $1$, index $1$): Lemma `l:skewonn'` (a)–(c), Lemma `l:fe` (`eq:hfe`–`eq:fffe`), Proposition 3 (`p:em10`), and Theorem 2 (`th:deg`).
- `Papers/arxiv_2307_07937/Example12.lean`: Subsection 2.3 (`ss:ex`) $12$-dimensional $4$-step nilpotent $(8, 4)$ geodesic orbit example (`Example12`) plus unconditional non-abelian trans-Lorentz witnesses (`NondegWitness`, `DegWitness`).
- `Papers/arxiv_2307_07937/MainTheorems.lean`: Theorem 1 (`theorem_nondeg_derived`), Remark 2 (`lorentz_geodesicOrbit_dichotomy`, `remark_repeat_doubleExtension`), and joint-satisfiability witnesses for Theorems 1 and 2.

## Fidelity Table

| Paper Item | Source Location | Lean Declaration | Module | Axioms | Exact Match | Notes |
|---|---|---|---|---|---|---|
| Geodesic Lemma (`GeoL`, `eq:golemma`) | `main.tex:214-221` | `IsGeodesicOrbit`, `geodesicOrbit_k_eq_zero_of_not_null` | `Defs.lean` | Standard | Yes | Algebraic characterization on $(\mathfrak{n}, \langle\cdot,\cdot\rangle, \mathfrak{h})$ |
| Theorem 1 (`th:nondeg`) | `main.tex:229-231` | `theorem_nondeg_derived` | `MainTheorems.lean` | Standard | Yes | Non-vacuity witnessed by `theorem_nondeg_derived_nonvacuity` |
| Theorem 2 (`th:deg`) | `main.tex:254-256` | `theorem_deg_derived` | `DoubleExtension.lean` | Standard | Yes | Non-vacuity witnessed by `theorem_deg_derived_nonvacuity` |
| Remark 2 (`rem:repeatde`) | `main.tex:258-262` | `lorentz_geodesicOrbit_dichotomy`, `remark_repeat_doubleExtension` | `MainTheorems.lean` | Standard | Yes | Includes full proof of Lorentz GO dichotomy (`[NW]`) and Gordon's theorem (`[Gor]`) |
| Remark 3 (`rem:adhinv`) | `main.tex:273-279` | `isAdInvariant_orthogonal`, `isAdInvariant_sup`, `isAdInvariant_inf`, `isAdInvariant_bracket`, `isAdInvariant_transporter`, `isAdInvariant_centralizer`, `isAdInvariant_normalizer` | `Defs.lean` | Standard | Yes | All five operations plus centralizer and normalizer |
| Remark 4 (`rem:n'def`) | `main.tex:295-297` | `atMostTwoStep_of_definite_derived`, `atMostTwoStep_of_riemannian` | `Defs.lean` | Standard | Yes | Definite $\mathfrak{n}'$ implies abelian or $2$-step nilpotent in any ambient signature |
| Proposition 1 (`p:dernondeg2`) | `main.tex:316-318` | `proposition_dernondeg2` | `LorentzDerived.lean` | Standard | Yes | Both $\mathfrak{n}'$ and $\mathfrak{v}$ Lorentz |
| Lemma 1 (`l:ci` (a)–(e)) | `main.tex:362-382` | `lemma_ci` | `LorentzDerived.lean` | Standard | Yes | All five parts (a)–(e) |
| Proposition 2 (`p:dernondeg1`) | `main.tex:423-425` | `proposition_dernondeg1` | `TransLorentzCase3.lean` | Standard | Yes | Trans-Lorentz $\mathfrak{n}'$ (including $m \in \{2, 3\}$ and $m \ge 4$), definite $\mathfrak{v}$ |
| Lemma 2 (`l:tlrn'ab`) | `main.tex:443-445` | `lemma_tlrn'_abelian` | `TransLorentzSetup.lean` | Standard | Yes | $\phi(\mathfrak{n}') = 0$ and $\mathfrak{n}'$ abelian |
| Lemma 3 (`l:csperp` (a)–(d)) | `main.tex:475-491` | `lemma_csperp_ortho_comm`, `lemma_csperp_no_one_dim`, `lemma_csperp_two_dim_center`, `lemma_csperp_abelian_pi_center` | `TransLorentzSetup.lean` | Standard | Yes | All four parts (a)–(d) |
| Lemma 4 (`l:case3gen` (a)–(d)) | `main.tex:553-568` | `lemma_case3gen_a`, `lemma_case3gen_b`, `lemma_case3gen_c`, `lemma_case3gen_d` | `TransLorentzCase3.lean` | Standard | Yes | All four parts (a)–(d) |
| Lemma 5 (`l:csple4` (a)–(b)) | `main.tex:591-600` | `lemma_csple4_a`, `lemma_csple4_b` | `TransLorentzCase3.lean` | Standard | Yes | $\dim \mathfrak{c}^\perp \le 4$ and $\pi(\mathfrak{h})$-normalizer of $\mathrm{Span}(K_1, K_2)$ |
| Subsection 2.3 Example (`ss:ex`) | `main.tex:620-665` | `Example12`, `example12Form`, `example12Deriv`, `example12_isGeodesicOrbit`, `example12_nilpotencyLength`, `example12_derived_isLorentzMetric`, `example12Form_sigPos`, `example12Form_sigNeg` | `Example12.lean` | Standard | Yes | Exact $12$-dimensional $4$-step nilpotent $(8, 4)$ GO example |
| Lemma 6 (`l:de`) | `main.tex:673-691` | `lemma_doubleExtension`, `doubleExtQuotient_isNilpotent` | `DoubleExtensionBase.lean` | Standard | Yes | Quotient nondegeneracy, signature $(p-m_0, q-m_0)$, nilpotency, and GO property |
| Proposition 3 (`p:em10`) | `main.tex:721-723` | `proposition_em1_center` | `DoubleExtension.lean` | Standard | Yes | $e$ lies in the center of $\mathfrak{m}_1 = \mathfrak{n}' + \mathfrak{v}$ |
| Lemma 7 (`l:skewonn'` (a)–(c)) | `main.tex:730-749` | `lemma_skewonn'_a`, `lemma_skewonn'_b`, `lemma_skewonn'_c` | `DoubleExtension.lean` | Standard | Yes | All three parts (a)–(c) |
| Lemma 8 (`l:fe`) | `main.tex:774-782` | `lemma_fe` | `DoubleExtension.lean` | Standard | Yes | Equations `eq:hfe`, `eq:fev`, `eq:ffev`, `eq:fffe` |

## Formalization Notes

None.
