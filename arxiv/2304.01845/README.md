# Quotient Quantum-Wajsberg Algebras (`arXiv:2304.01845`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization (under standard Lean axioms) of Lavinia Corina Ciungu, *Quotient
quantum-Wajsberg algebras*, `arXiv:2304.01845`.

## Source & Attribution

- **Title**: *Quotient quantum-Wajsberg algebras*
- **Author(s)**: Lavinia Corina Ciungu
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2304.01845 (`arXiv:2304.01845v3`); arXiv math.QA (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, lemmas, propositions, theorems, corollaries, remarks,
and concrete finite quantum-Wajsberg algebra models across Sections 2–5 of `arXiv:2304.01845` in
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and
zero external megatheorems, built on the canonical `BEAlgebra`, `BoundedBEAlgebra`,
`InvolutiveBEAlgebra`, `BCKAlgebra`, `LeftMBEAlgebra`, `LeftQuantumMVAlgebra`, `WajsbergAlgebra`,
and `QuantumWajsbergAlgebra` classes in `PaperLib.Logic.QuantumAlgebra`. All paper-specific
declarations reside inside `namespace Papers.arxiv_2304_01845`.

## Formalization Notes

All mathematical results of `arXiv:2304.01845` (submitted 2023-04-04, updated 2024-04-30) hold as
proved once three minor Section 3 statement discrepancies in `main.tex`
are accounted for:

1. **Membership codomain in Definition 3.3 (`\label{fqbe-20-10}`, `main.tex:444` and `446`).**
   In the definition of q-filters and p-filters of a left-quantum-MV algebra $(X, \odot, ^*, 1)$,
   clauses $(pf_2)$ and $(pf_3)$ print $x \oplus y \in X$ and $x \Cup y \in X$ instead of $\in F$.
   Remark 3.7 (`\label{fqbe-40-20}`, `main.tex:488–493`) explicitly derives $x \oplus y \in F$ and
   $y_1 \oplus x \in F$ from $(pf_2)$ to show that q-/p-filters coincide with q-/p-deductive
   systems. On `Bool`, $F = \{\mathrm{false}\}$ satisfies the literal $\in X$ wording of
   $(pf_1)$–$(pf_3)$ while failing to be a q-deductive system or q-filter
   (`Papers.arxiv_2304_01845.qFilter_literal_typo_counterexample_bool`). `IsQFilter` and
   `IsPFilter` record $x \oplus y \in F$ and $x \sqcup_m y \in F$ (with positive witnesses
   `isQFilter_singleton_one_bool` and `isPFilter_singleton_one_bool`), under which Remark 3.7
   (`isQDeductive_iff_isQFilter`, `isPDeductive_iff_isPFilter`) holds unconditionally.

2. **Empty-set edge case in the $[Y)$ generator formula (`main.tex:626`).**
   For an arbitrary subset $Y \subseteq X$, `main.tex:626` states
   $[Y) = \{y \in X \mid y \ge_Q y_1 \odot \cdots \odot y_n \text{ for some } n \ge 1 \text{ and } y_1, \dots, y_n \in Y\}$.
   When $Y = \emptyset$, the smallest q-deductive system containing $\emptyset$ is $[\emptyset) = \{1\}$
   (`qDeductiveSpan_empty`), whereas requiring $n \ge 1$ elements from $\emptyset$ produces
   $\emptyset$ (`Papers.arxiv_2304_01845.qDeductiveSpan_empty_nonempty_counterexample`). The
   unconditional characterization `mem_qDeductiveSpan_iff` uses arbitrary lists `l : List X`
   (including `[]` with empty product $1$), while `mem_qDeductiveSpan_iff_of_nonempty` formalizes the
   $n \ge 1$ (`l ≠ []`) characterization under `Y.Nonempty`.

3. **Explicit properness ($F \neq X$) in Propositions 3.17 and 3.18 (`\label{fqbe-120}` and
   `\label{fqbe-130}`, `main.tex:643–663`).**
   Definition 3.8 (`main.tex:506`) includes $X \in \mathcal{DS}(X) \subseteq \mathcal{DS}_q(X)$, and
   Definition 3.16(1) (`\label{fqbe-110}`, `main.tex:638`) defines a q-deductive system $F$ to be
   *maximal* if it is proper ($F \neq X$) and is not contained in any strictly larger proper
   q-deductive system. Because Proposition 3.17(b) and Definition 3.16(2) quantify solely over
   $x \notin F$ without excluding $F = X$, the improper system $F = X$ vacuously satisfies both
   conditions while failing maximality (verified on `SixElemOMLQW` by
   `Papers.arxiv_2304_01845.univ_not_isMaximalQDeductive_and_cond_b_sixElemOMLQW` and
   `Papers.arxiv_2304_01845.univ_isStronglyMaximalQDeductive_and_not_isMaximalQDeductive_sixElemOMLQW`).
   Retaining Definition 3.16(2) verbatim without $F \neq X$ matches Theorem 4.10
   for all $F \in \mathcal{DS}(X)$ including $F = X$ (`isLocallyFiniteQW_quotient_univ_sixElemOMLQW`).
   `Papers/arxiv_2304_01845/DeductiveSystems.lean` provides both the proper-case statements with
   `F ≠ Set.univ` (`isMaximalQDeductive_iff_exists_odot_eq_zero`,
   `isMaximalQDeductive_of_isStronglyMaximalQDeductive`, witnessed non-vacuously by
   `isMaximalQDeductive_a_one_sixElemOMLQW` and `isMaximalQDeductive_singleton_one_bool`) and the
   unconditional characterizations (`isMaximalQDeductive_iff_ne_univ_and_exists_odot_eq_zero`,
   `eq_self_or_univ_of_isStronglyMaximalQDeductive`).

## Section-to-Module Mapping

| Paper Section | Lean Module | Key Formalized Results |
| :--- | :--- | :--- |
| Section 2: Preliminaries (`\label{qbe-10}`–`\label{qbe-130}`) | `Papers/arxiv_2304_01845/Preliminaries.lean` | Dual BCK, Wajsberg, BE, bounded BE, and involutive BE identities; `(QW)` ↔ `(QW1) ∧ (QW2)`; equivalence between quantum-Wajsberg and left-quantum-MV algebras (`qwEquivLeftQuantumMVAlgebra`); order, residuation, and exchange laws for $\Cap$ and $\Cup$ (`cap_imp_cap_eq_one`, `cup_imp_cup_eq_one`, `cap_eq_zero_iff`, `cup_eq_one_iff`); coincidence of commutative quantum-Wajsberg algebras with Wajsberg algebras via $\le \;=\; \le_Q$ (`isSupComm_iff_le_iff_leQ`, `wajsbergEquivSupCommQuantumWajsbergAlgebra`). |
| Section 3: Deductive systems in quantum-Wajsberg algebras (`\label{fqbe-10}`–`\label{fqbe-170}`) | `Papers/arxiv_2304_01845/DeductiveSystems.lean` | Dual-perspective relation (`DualPerspective`); q-/p-filters and q-/p-deductive systems (`IsQFilter`, `IsPFilter`, `IsQDeductive`, `IsPDeductive`) and their coincidence (`isQDeductive_iff_isQFilter`, `isPDeductive_iff_isPFilter`); deductive systems (`IsDeductive`), four-way `TFAE` characterization (`isDeductive_tfae`), and $\mathcal{DS}(X) = \mathcal{DS}_p(X)$ (`ds_eq_dsp`); generated q-deductive systems $[Y)$, $[x)$, and $F_x$ (`qDeductiveSpan`, `qDeductivePrincipal`, `qDeductiveAdjoin`); maximal and strongly maximal q-deductive systems (`IsMaximalQDeductive`, `IsStronglyMaximalQDeductive`); six-element orthomodular witness (`SixElemOMLQW`, `dsq_sixElemOMLQW`, `ds_sixElemOMLQW`). |
| Section 4: Congruences and quotient quantum-Wajsberg algebras (`\label{cqbe-10}`–`\label{cqbe-80}`) | `Papers/arxiv_2304_01845/Congruences.lean` | Congruence relation $\equiv_F$ (`qwRel`), three-way `TFAE` characterization (`qwRel_tfae`), and equivalence/congruence proofs (`qwRel_equivalence`, `isQWCongruence_qwRel`); kernel correspondence between congruences and deductive systems (`setOf_qwRel_one_eq`, `isDeductive_setOf_rel_one`, `QWCongruence`); quotient quantum-Wajsberg algebra $X / F$ (`QuotientQW`, `instQuantumWajsbergAlgebraQuotientQW`); element order (`qwOrd`), local finiteness (`IsLocallyFiniteQW`), and equivalence between strong maximality of $F$ and local finiteness of $X / F$ (`isStronglyMaximalQDeductive_iff_isLocallyFiniteQW_quotient`). |
| Section 5: On the linearity of quantum-Wajsberg algebras (`\label{wlqbe-10}`–`\label{wlqbe-70}`, `\label{qlqbe-10}`–`\label{qlqbe-40}`) | `Papers/arxiv_2304_01845/Linearity.lean` | Collapse of $\le_Q$-total order to join-commutativity (`isSupComm_of_isLinearlyOrderedQW`); weakly linear quantum-Wajsberg algebras (`IsWeaklyLinearQW`, `isWeaklyLinearQW_tfae`) and algebraic identities; prime deductive systems (`IsPrimeDeductive`, `isPrimeDeductive_iff_cup_mem`) and weak/total linearity of $X / F$ (`isPrimeDeductive_iff_isWeaklyLinearQW_quotient`, `isPrimeDeductive_iff_isLinearlyOrderedQW_quotient`); quasi-linear quantum-Wajsberg algebras (`IsQuasiLinearQW`, `isQuasiLinearQW_tfae`), coincidence in the commutative case (`linearlyOrdered_weaklyLinear_quasiLinear_tfae`), and the five-element non-commutative weakly linear and quasi-linear witness (`FiveElemQW`). |
| Paper Umbrella | `Papers/arxiv_2304_01845/` | Re-exports all four modules of `Papers.arxiv_2304_01845`. |
