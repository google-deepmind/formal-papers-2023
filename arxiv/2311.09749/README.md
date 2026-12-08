# Commuting Jordan Derivations on Triangular Rings Are Zero

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of all definitions, lemmas, main theorems, corollaries, and examples from Amin Hosseini and Wu Jing, *"Commuting Jordan derivations on triangular rings are zero"* (`arXiv:2311.09749`), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: Commuting Jordan derivations on triangular rings are zero
- **Authors**: Amin Hosseini, Wu Jing
- **Source**: [https://arxiv.org/abs/2311.09749](https://arxiv.org/abs/2311.09749) (`arXiv:2311.09749v1`, `math.RA`, November 16, 2023)
- **Copyright / Dedication**: Dedicated to the public domain under CC0 1.0 Universal by the authors.
- **Source Paper License**: CC0 1.0 Universal (Public Domain Dedication) — [https://creativecommons.org/publicdomain/zero/1.0/](https://creativecommons.org/publicdomain/zero/1.0/) (legal code: [https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode))
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind, as set forth in Section 4(b) of CC0 1.0 Universal ([https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 development (`Papers/arxiv_2311_09749/`, `Papers/arxiv_2311_09749/*.lean`, and `Papers/arxiv_2311_09749/README.md`) is an AI-generated formalization adapted from `arXiv:2311.09749`, translating all definitions, statements, proofs, corollaries, and examples into verified Lean 4 code. No endorsement by or affiliation with the original authors is implied.

## Scope

Every theorem, lemma, corollary, and example in `main.tex` is formalized in `namespace Papers.arxiv_2311_09749` without `sorry` and depends only on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Because the paper assumes neither unitality of the rings $\mathcal{A}, \mathcal{B}$ nor unitality of the $(\mathcal{A}, \mathcal{B})$-bimodule $\mathcal{M}$, the formalization works natively over `[NonUnitalRing A]`, `[NonUnitalRing B]`, `[NonUnitalModule A M]`, `[NonUnitalModule Bᵐᵒᵖ M]`, and `[SMulCommClass A Bᵐᵒᵖ M]`.

## Module Map

- [`Papers/arxiv_2311_09749/`](Papers/arxiv_2311_09749/) — Root re-export umbrella importing all four submodules.
- [`Papers/arxiv_2311_09749/Defs.lean`](Papers/arxiv_2311_09749/Defs.lean) — Standing definitions and algebraic infrastructure:
  - `IsTwoTorsionFree`, `IsNTorsionFree`, and `IsConditionPRing` (Condition (P): $xax = 0 \implies a = 0$);
  - `NonUnitalModule`, `IsLeftFaithfulAction`, `IsRightFaithfulAction`, `IsLeftNonDegenerateAction`, and `IsRightNonDegenerateAction`;
  - `IsDerivation`, `IsJordanDerivation`, `IsLeftJordanDerivation`, `IsRightJordanDerivation`, `IsCentralizingOn`, `IsCommutingOn`, and `IsCommutingMap`;
  - `TriangularRing A M B` ($\mathrm{Tri}(\mathcal{A}, \mathcal{M}, \mathcal{B})$) with additive and associative non-unital ring instances, unital ring specialization, Peirce corner embeddings `diagTopLeft`, `offDiag`, `diagBotRight`, and Peirce multiplication rules.
- [`Papers/arxiv_2311_09749/PreliminaryLemmas.lean`](Papers/arxiv_2311_09749/PreliminaryLemmas.lean) — Section 1–2 structural and linearization lemmas:
  - `TriangularRing.exists_twoSidedOne_imp` (existence of an identity in $\mathrm{Tri}(\mathcal{A}, \mathcal{M}, \mathcal{B})$ implies identities in $\mathcal{A}$ and $\mathcal{B}$);
  - `isSemiprimeRing_iff_forall_mul_mul_eq_zero`, `eq_zero_of_forall_mul_right_eq_zero`, and `eq_zero_of_forall_mul_left_eq_zero`;
  - `lemma1_i`, `lemma1_ii`, `lemma1_iii`, `lemma1_iv`, and `lemma1` (Lemma 1);
  - `lemma1Star_i`, `lemma1Star_ii`, and `lemma1Star` (Lemma 2);
  - `lemma2Star_right`, `lemma2Star_left`, and `lemma2Star` (Lemma 3, Vukman's lemma).
- [`Papers/arxiv_2311_09749/MainTheorem.lean`](Papers/arxiv_2311_09749/MainTheorem.lean) — Proof of Theorem 2:
  - `theorem2_step1_i`, `theorem2_step1_ii`, `theorem2_step1_iii` (Step 1);
  - `theorem2_step2_center`, `theorem2_step2_i`, `theorem2_step2_ii` (Step 2);
  - `theorem2_step3` (Step 3);
  - `theorem2_step4_center`, `theorem2_step4_i`, `theorem2_step4_ii` (Step 4);
  - `theorem2_step5`, `theorem2_step6`, and `theorem2` (Steps 5–6 and Theorem 2: every commuting Jordan derivation $\Delta$ on $\mathrm{Tri}(\mathcal{A}, \mathcal{M}, \mathcal{B})$ is identically zero).
- [`Papers/arxiv_2311_09749/CorollariesAndExamples.lean`](Papers/arxiv_2311_09749/CorollariesAndExamples.lean) — Examples and corollaries of Section 2:
  - `Example1Subring`, `AnnihilatorIdeal`, `example1DeltaAux`, `example1Delta`, `example1Delta_ne_zero`, and concrete integer witness `Example1BaseRing` / `example1_concrete_witness` (Example 1);
  - `corollary1` (Corollary 1: every Jordan derivation on a commutative triangular ring under Theorem 2's hypotheses vanishes);
  - `IsCommutingJordanHigherDerivation` and `corollary2` (Corollary 2: every commuting Jordan higher derivation $\{d_n\}_{n \ge 0}$ satisfies $d_n = 0$ for all $n > 0$);
  - `corollary3` (Corollary 3: $[[A, B_0], A] = 0$ for all $A \in \mathfrak{T}$ implies $B_0 \in Z(\mathfrak{T})$);
  - `corollary4` (Corollary 4: joint vanishing of commuting Jordan derivations $d, D$ and compatible bimodule map $\mathfrak{G}$);
  - `Example2Ring`, `Example2Bimodule`, `Example2Ring.no_twoSidedOne`, and `example2_commuting_jordan_derivation_eq_zero` (Example 2).

## Source Correspondence

| Paper Item (`main.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Section 1, Condition (P) & torsion-freeness (lines 70–75) | `IsTwoTorsionFree`, `IsNTorsionFree`, `IsConditionPRing` |
| Section 1, Triangular ring identity criterion (line 91) | `TriangularRing.exists_twoSidedOne_imp` |
| Section 1, Triangular rings & Peirce decomposition (lines 80–128) | `TriangularRing`, `diagTopLeft`, `offDiag`, `diagBotRight`, `IsLeftFaithfulAction`, `IsRightFaithfulAction`, `IsLeftNonDegenerateAction`, `IsRightNonDegenerateAction` |
| Section 2, Lemma 1 (`\label{1}`, lines 134–161) | `lemma1_i`, `lemma1_ii`, `lemma1_iii`, `lemma1_iv`, `lemma1` |
| Section 2, Lemma 2 (`\label{1*}`, lines 163–170) | `lemma1Star_i`, `lemma1Star_ii`, `lemma1Star` |
| Section 2, Lemma 3 (`\label{2*}`, lines 172–173) | `lemma2Star_right`, `lemma2Star_left`, `lemma2Star` |
| Section 2, Theorem 2 (`\label{2}`, lines 178–525) | `theorem2_step1_i`–`theorem2_step6`, `theorem2` |
| Section 2, Example 1 (lines 529–567) | `Example1Subring`, `AnnihilatorIdeal`, `example1DeltaAux`, `example1Delta`, `example1Delta_ne_zero`, `Example1BaseRing`, `example1_concrete_witness` |
| Section 2, Corollary 1 (lines 571–573) | `corollary1` |
| Section 2, Corollary 2 (lines 575–588) | `IsCommutingJordanHigherDerivation`, `corollary2` |
| Section 2, Corollary 3 (lines 590–595) | `corollary3` |
| Section 2, Corollary 4 (lines 599–634) | `corollary4` |
| Section 2, Example 2 (lines 637–652) | `Example2Ring`, `Example2Bimodule`, `example2_commuting_jordan_derivation_eq_zero` |
