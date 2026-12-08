# A New Calculus for Intuitionistic Strong Löb Logic: Strong Termination and Cut-Elimination, Formalised

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2309.00486v1` inside `namespace Papers.arxiv_2309_00486`, verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorems.

## Formalization Notes

Paper: Ian Shillito, Iris van der Giessen, Rajeev Goré, and Rosalie Iemhoff, *A new calculus for intuitionistic Strong Löb logic: strong termination and cut-elimination, formalised*, `arXiv:2309.00486v1` (https://arxiv.org/abs/2309.00486).

None.

## Source & Attribution

- **Title**: *A new calculus for intuitionistic Strong Löb logic: strong termination and cut-elimination, formalised*
- **Author(s)**: Ian Shillito, Iris van der Giessen, Rajeev Goré, Rosalie Iemhoff
- **Copyright**: Copyright © 2023 Ian Shillito, Iris van der Giessen, Rajeev Goré, Rosalie Iemhoff (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00486 (`arXiv:2309.00486v1`); arXiv cs.LO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, rule systems, lemmas, worked examples, and theorems of `arXiv:2309.00486v1` under standard Lean axioms:

1. **Modal Syntax, Hilbert System $\mathsf{iSLH}$, and Kripke Semantics (Sections 2.1–2.3)**:
   - Modal formulas `ISLFormula α` (`MPropF := ISLFormula ℕ`), boxing/unboxing operations (`ISLFormula.IsBoxed`, `ISLFormula.unbox`, `ISLFormula.boxContext`, `ISLFormula.unboxContext`), and the modal Dyckhoff weight `ISLFormula.weight` (Definition 1).
   - The generalised Hilbert calculus $\mathsf{iSLH}$ (`ISLFormula.IsAxiom`, `ISLFormula.ISLHProves`, Figure 1), including the deduction theorem (`ISLFormula.ISLHProves.insert_iff`), derivability of the completeness/coreflection principle $\varphi \to \Box\varphi$ (`ISLFormula.ISLHProves.imp_box`) and the Gödel–Löb schema (`ISLFormula.ISLHProves.lob`), and equivalence with unrestricted necessitation (`ISLFormula.islhProves_iff_islhProvesUnrestrictedNec`).
   - Birelational Kripke models `ISLKripkeModel α W` for $\mathsf{iSL}$ (Definition 2), forcing and local semantic consequence (Definition 3), intuitionistic persistence (`ISLKripkeModel.Forces.mono`, Lemma 1), soundness of $\mathsf{iSLH}$, equivalence of converse well-foundedness and irreflexivity on finite transitive frames, and a concrete two-world Kripke model `ISLKripkeModel.twoWorldModel` establishing consistency and non-triviality of $\Box$.
2. **Sequent Calculus $\mathsf{G4iSLt}$, Derivations, and Admissible/Invertible Rules (Sections 2.4 & 3)**:
   - Deep-embedded proof trees `ISLFormula.G4iSLtProof` and provability `ISLFormula.G4iSLtPrv` for $\mathsf{G4iSLt}$ (Figure 2), derivation trees `ISLFormula.SequentDerivation` (Definition 4), proof height (Definition 5), rule-schema admissibility/invertibility/height-preservation predicates (Definition 6), and Kripke soundness of $\mathsf{G4iSLt}$ (`ISLFormula.G4iSLtPrv.listLocalConseq`, Theorem 1(2)).
   - Height-preserving admissibility of exchange $(\mathrm{Exc})$, weakening $(\mathrm{Wkn})$, left-unboxing $(\boxtimes)$, $(\Box{\to}\mathrm{LIR})$, and $({\to}{\to}\mathrm{LIR})$ (Figure 3, top block), height-preserving invertibility of $(\land\mathrm{R})$, $(\land\mathrm{L})$, $(\lor\mathrm{L})$, $({\to}\mathrm{R})$, $(p{\to}\mathrm{L})$, $(\land{\to}\mathrm{L})$, and $(\lor{\to}\mathrm{L})$ (Lemma 2), and admissibility of $(\mathrm{Id})$, $({\to}\mathrm{L})$, $({\to}{\to}\mathrm{LIL})$, and contraction $(\mathrm{Ctr})$ (Figure 3, bottom block).
3. **Shortlex Order, $\Theta$-Measure, and Strong Termination (Section 4)**:
   - Fixed-length lexicographic order $<_{\mathrm{lex}}^n$ (`ISLFormula.LexOrderN`, Definition 7) and shortlex order $<_{\mathrm{slex}}$ (`ISLFormula.Shortlex`, Definition 8), connected to `List.Shortlex (· < ·)` (`ISLFormula.shortlex_iff_listShortlex`) and proved transitive and well-founded (`ISLFormula.wellFounded_shortlex`).
   - The Dyckhoff weight histogram `ISLFormula.weightHistogram`, the counterexample showing upward increase of the unboxed-naive measure $\Theta_{\mathrm{fail}}$ across $(\mathrm{SLtR})$, the antecedent-unboxed measure $\Theta$ (`ISLFormula.thetaMeasure`) with worked examples, upward $<_{\mathrm{slex}}$-decrease of $\Theta$ across every rule of $\mathsf{G4iSLt}$ (Lemma 3), and well-foundedness of the backward proof-search relation `ISLFormula.G4iSLtSearchStep` (`ISLFormula.wellFounded_g4iSLtSearchStep`).
4. **Syntactic Cut-Elimination and Equivalence with $\mathsf{iSLH}$ (Sections 2.4 & 5)**:
   - Direct syntactic admissibility of additive cut in $\mathsf{G4iSLt}$ (`ISLFormula.G4iSLtProof.cut`, `ISLFormula.g4iSLt_cut_adm`, Theorem 2) by primary induction on the Dyckhoff weight of the cut formula and secondary well-founded induction on $\Theta$ under $<_{\mathrm{slex}}$, together with the non-decrease of $\Theta$ under contraction (`ISLFormula.not_shortlex_thetaMeasure_ctr`).
   - Cut-elimination for $\mathsf{G4iSLt} + (\mathrm{cut})$ (`ISLFormula.G4iSLtCutProof.eliminateCuts`, `ISLFormula.g4iSLt_cut_elimination`, Theorem 3).
   - Equivalence between $\mathsf{iSLH}$ and $\mathsf{G4iSLt}$ (`ISLFormula.islhProves_empty_iff_g4iSLtPrv_nil`, Theorem 1), proved unconditionally under standard Lean axioms by combining strong completeness of $\mathsf{G4iSLt}$ with respect to $\mathsf{iSLH}$ (`ISLFormula.ISLHProves.exists_g4iSLtPrv`, Theorem 1(1)) with direct syntactic soundness of $\mathsf{G4iSLt}$ proofs in $\mathsf{iSLH}$ (`ISLFormula.G4iSLtProof.islhProves`).

## Module Structure

- `Papers/arxiv_2309_00486.lean`: top-level umbrella exporting all modules of the formalization.
- `Papers/arxiv_2309_00486/SyntaxSemantics.lean`: Sections 2.1–2.3 (modal syntax, Dyckhoff weight, generalised Hilbert system $\mathsf{iSLH}$, and Kripke semantics).
- `Papers/arxiv_2309_00486/SequentCalculus.lean`: Section 2.4 and Section 3 (part 1) ($\mathsf{G4iSLt}$ proof trees, height, rule properties, Kripke soundness, permutation, exchange, and weakening).
- `Papers/arxiv_2309_00486/Invertibility.lean`: Section 3 (parts 2–3) (height-preserving left-unboxing $(\boxtimes)$, modal constructors, $(\Box{\to}\mathrm{LIR})$, $({\to}{\to}\mathrm{LIR})$, and Lemma 2 invertibility).
- `Papers/arxiv_2309_00486/Termination.lean`: Section 4 (lexicographic and shortlex orders, $\Theta$-measure, Lemma 3, and strong termination of backward proof search).
- `Papers/arxiv_2309_00486/AdmissibleRules.lean`: Section 3 (Figure 3, bottom block) (admissibility of $(\mathrm{Id})$, $({\to}\mathrm{L})$, $({\to}{\to}\mathrm{LIL})$, and $(\mathrm{Ctr})$).
- `Papers/arxiv_2309_00486/RuleSchemas.lean`: Sections 2.4, 3, and 4.3 (general `SequentDerivation` trees, concrete `SequentRuleSchema` formalizations of $\mathsf{G4iSLt}$, Lemma 2, Figure 3 top block, and Lemma 3).
- `Papers/arxiv_2309_00486/CutElimination.lean`: Section 5 and Appendix (additive cut admissibility Theorem 2 and cut-elimination Theorem 3).
- `Papers/arxiv_2309_00486/HilbertSoundness.lean`: Sections 2.2 and 2.4 ($\mathsf{G4iSLt}$ proofs of $\mathsf{iSLH}$ axioms $A_1$–$A_{11}$ and direct syntactic soundness of $\mathsf{G4iSLt}$ in $\mathsf{iSLH}$).
- `Papers/arxiv_2309_00486/Completeness.lean`: Section 2.4 (strong completeness Theorem 1(1), equivalence Theorem 1 between $\mathsf{iSLH}$ and $\mathsf{G4iSLt}$, and intended-domain non-vacuity results).

## Related formalizations

- **G4iSLT (Coq formalization by Ian Shillito, Iris van der Giessen, Rajeev Goré, and Rosalie Iemhoff)** ([https://github.com/ianshil/G4iSLT](https://github.com/ianshil/G4iSLT)) — Authors' original Coq 8.16.1 formalization (browsable at https://ianshil.github.io/G4iSLT/) accompanying arXiv:2309.00486 (TABLEAUX 2023); this Lean 4 package is an independent AI-generated formalization from the paper.
