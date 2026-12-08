# Transitivity of Implicative aBE Algebras

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Denis Zelent, *"Transitivity of implicative aBE algebras"*,
`arXiv:2306.12427v1` (*Annales Universitatis Mariae Curie-Skłodowska, sectio A – Mathematica*,
76(2), 55–58, 2023).

## Source & Attribution

- **Title**: Transitivity of implicative aBE algebras
- **Author**: Denis Zelent
- **Copyright**: Copyright © 2023 Denis Zelent (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2306.12427 (`arXiv:2306.12427v1`); published in *Annales
  Universitatis Mariae Curie-Skłodowska, sectio A – Mathematica*, 76(2), 55–58 (2023),
  DOI: https://doi.org/10.17951/a.2022.76.2.55-58
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  canonical URL: https://creativecommons.org/licenses/by/4.0/ ; legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The original paper is licensed under CC BY 4.0 and provided
  "as-is" without warranties of any kind, as set forth in Section 5 (Disclaimer of Warranties and
  Limitation of Liability) of https://creativecommons.org/licenses/by/4.0/legalcode .
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2306_12427/` (together
  with `Papers/arxiv_2306_12427/`, and `README.md`) constitute an AI-generated
  formalization adapted from `arXiv:2306.12427v1`, translating the paper's definitions, lemmas, and
  theorems into machine-checked Lean 4 code. No endorsement by or affiliation with Denis Zelent or
  the journal publisher is implied.

## Mathematical Scope

This formalization covers all definitions, lemmas, theorems, and algebraic consequences stated in
`arXiv:2306.12427v1` inside `namespace Papers.arxiv_2306_12427`, proved under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external axiom pillars and no
unproven hypotheses:

1. **Implicative aBE algebras and transitivity**: Antisymmetric BE algebras (`ABEAlgebra`) and
   implicative aBE algebras (`ImplicativeABEAlgebra`) extending `_root_.BEAlgebra` with implication
   antisymmetry ($x \to y = 1$ and $y \to x = 1$ imply $x = y$) and contraction
   ($(x \to y) \to x = x$), their six-axiom equivalence on $(X, \to, 1)$
   (`ImplicativeABEAlgebra.equivImpAxioms`), and the implication-transitivity predicate
   (`BEAlgebra.IsImpTransitive`).
2. **Resolution of Walendziak's Open Problem 3.21**: All ten preparatory lemmas (eleven identities
   and disjunctions, `\label{eq136}` through `\label{th1}`) and the main theorem
   (`ImplicativeABEAlgebra.isImpTransitive`, `ImplicativeABEAlgebra.imp_eq_one_trans`) proving that
   every implicative aBE algebra satisfies $x \to y = 1 \land y \to z = 1 \implies x \to z = 1$.
3. **Tarski and commutative BCK consequences**: Quasi-commutativity
   $(x \to y) \to y = (y \to x) \to x$ (`_root_.BEAlgebra.IsSupComm`,
   `ImplicativeABEAlgebra.isSupComm`), self-distributivity
   (`_root_.BEAlgebra.IsSelfDistributive`, `ImplicativeABEAlgebra.isSelfDistributive`), the
   canonical commutative BCK algebra structure (`ImplicativeABEAlgebra.toBCKAlgebra`), and the
   equivalence between implicative aBE algebras and nonempty Abbott implication (Tarski) algebras
   (`ImplicativeABEAlgebra.equivImplicationAlgebra`).
4. **Intended-domain models and sharpness counterexamples**: Boolean algebra models
   (`BooleanAlgebra.toImplicativeABEAlgebra`), the infinite unbounded (non-Boolean) implicative aBE
   algebra of cofinite subsets `CofiniteSet α` (`CofiniteSet.not_exists_bot`,
   `CofiniteSet.cofiniteNat_strict_three_chain_trans`), and finite separating models showing the
   necessity of contraction (`NonTransitiveABE`), the necessity of antisymmetry
   (`NonAntisymmImplicativeBE`), and the strictness of the inclusion into commutative BCK algebras
   (`LukasiewiczThree`).

## Module Mapping

| Source item (`arXiv:2306.12427v1`) | Lean module | Main declarations (`Papers.arxiv_2306_12427.*`) |
|:--- |:--- |:--- |
| Definition 1 (`\label{bckdef}`, `\label{bckdef1}`–`\label{bckdef6}`) | `Papers/arxiv_2306_12427/Defs.lean` | `ABEAlgebra`, `ImplicativeABEAlgebra`, `BEAlgebra.IsImplicative`, `ImplicativeABEAlgebra.equivImpAxioms` |
| Definition 2 (transitivity property) | `Papers/arxiv_2306_12427/Defs.lean` | `BEAlgebra.IsImpTransitive`, `BEAlgebra.isImpTransitive_iff_le_trans`, `ABEAlgebra.toPartialOrderOfIsImpTransitive` |
| Lemmas 1–10 (`\label{eq136}`–`\label{th1}`) | `Papers/arxiv_2306_12427/Transitivity.lean` | `ImplicativeABEAlgebra.eq_imp_or_imp_imp_ne_one` through `ImplicativeABEAlgebra.imp_imp_self_eq_or_imp_ne_one` |
| Theorem 1 (transitivity of implicative aBE algebras) | `Papers/arxiv_2306_12427/Transitivity.lean` | `ImplicativeABEAlgebra.isImpTransitive`, `ImplicativeABEAlgebra.imp_eq_one_trans`, `ImplicativeABEAlgebra.le_trans`, `ImplicativeABEAlgebra.toPartialOrder` |
| Abstract & Introduction consequences (Tarski & commutative BCK algebras) | `Papers/arxiv_2306_12427/Transitivity.lean` | `ImplicativeABEAlgebra.isSupComm`, `ImplicativeABEAlgebra.toBCKAlgebra`, `ImplicativeABEAlgebra.toImplicationAlgebra`, `ImplicativeABEAlgebra.equivImplicationAlgebra` |
| Infinite non-Boolean model & axiom-sharpness counterexamples | `Papers/arxiv_2306_12427/Models.lean` | `CofiniteSet`, `CofiniteSet.not_exists_bot`, `CofiniteSet.cofiniteNat_strict_three_chain_trans`, `NonTransitiveABE`, `NonAntisymmImplicativeBE`, `LukasiewiczThree` |
| Paper umbrella | `Papers/arxiv_2306_12427/` | Re-exports `Defs`, `Transitivity`, and `Models` |
