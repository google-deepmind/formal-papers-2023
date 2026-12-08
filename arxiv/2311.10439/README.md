# Semi-Automation of Meta-Theoretic Proofs in Beluga (`arXiv:2311.10439`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the meta-theory of Beluga's two-level focusing calculus for contextual LF
and computation-level proof search from *Semi-Automation of Meta-Theoretic Proofs in Beluga*
(`arXiv:2311.10439`), proved unconditionally under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Source & Attribution

- **Title**: *Semi-Automation of Meta-Theoretic Proofs in Beluga*
- **Author(s)**: Johanna Schwartzentruber, Brigitte Pientka
- **Copyright**: Copyright © 2023 Johanna Schwartzentruber, Brigitte Pientka (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.10439 (`arXiv:2311.10439v1`); DOI: https://doi.org/10.4204/EPTCS.396.3
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Main Results

All formalizable definitions, calculi, lemmas, theorems, and the Section 2.1 STLC running example
from `main.tex` are formalized inside namespace
`Papers.arxiv_2311_10439`:

| Paper Item (`main.tex`) | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Section 2.1 STLC signature (`main.tex:296-352`) | `stlcSig`, `canonSig_stlcSig`, `stlc_beta_id_halts`, `stlc_haltsStep_unifR`, `stlc_haltsStep_seqTerm`, `stlc_valToHalts_focus` | `Examples.lean` |
| Section 2.2.1 Grammar (`main.tex:430-564`) | `Neutral`, `Normal`, `LFSubst`, `Atom`, `LFType`, `LFCtx`, `ContextSchema`, `MetaType`, `MetaTerm`, `MetaCtx`, `CompType`, `CompExpr`, `CompCtx`, `Signature` | `Syntax.lean` |
| Canonical η-longness (`main.tex:442-444`) | `CanonNeut`, `CanonNorm`, `CanonSubst`, `CanonType`, `CanonLFCtx`, `CanonMetaCtx`, `CanonCompType`, `CanonSig` | `Canonical.lean` |
| Hereditary & meta-substitution (`main.tex:501-507, 690, 799`) | `hsubstNeut`/`hsubstNorm`/`hsubstType`, `simulSubst*`, `applySubst*`, `metaSubst*`, `applyMetaSubst`, `CanonCompType.applyMetaSubst` | `HSubst.lean`, `SimulSubst.lean`, `MetaSubst.lean`, `MetaSubstCanon.lean` |
| Contextual LF & meta typing (`main.tex:484-497, 690`) | `LFInfer`, `LFCheck`, `LFSubstCheck`, `CtxSchemaCheck`, `MetaCheck` | `Typing.lean` |
| Figure 1: Contextual LF sequent calculus (`main.tex:593-664`) | `LFSeq`, `LFSeqSub` (and literal `LFSeqLit`, `LFSeqSubLit`) | `Calculi.lean` |
| Figure 2: Computation-level sequent calculus (`main.tex:682-706`) | `CompSeqTerm`, `CompSeq`, `compSeq_iff_exists_term` | `Calculi.lean` |
| Figure 3: Contextual LF focusing calculus (`main.tex:734-772`) | `LFUnif`, `LFUnifSub`, `LFFocSpine`, `LFFocDelta`, `LFFocPsi` (and literal `LFUnifLit`) | `Calculi.lean` |
| Figure 4: Computation-level focusing calculus (`main.tex:780-807`) | `CompUnifR`, `CompUnifL`, `CompFocus`, `negD`, `posG`, `compUnifL_iff_unboxed` | `Calculi.lean` |
| **Lemma 1 (a)** Invertibility of `Π R` (`main.tex:713`) | `lemma1_lf_piR` | `Invertibility.lean` |
| **Lemma 1 (b)** Invertibility of `→ R` (`main.tex:715`) | `lemma1_lf_impR` | `Invertibility.lean` |
| **Lemma 1 (c)** Invertibility of `Π^□ R` (`main.tex:717`) | `lemma1_comp_piBoxR` | `Invertibility.lean` |
| **Lemma 1 (d)** Invertibility of `→ R` (comp.) (`main.tex:719`) | `lemma1_comp_impR` | `Invertibility.lean` |
| **Lemma 1 (e)** Invertibility of `⌈·⌉ L` (`main.tex:721`) | `lemma1_comp_boxL` | `Invertibility.lean` |
| Context-unboxing admissibility (`main.tex:814`) | `compSeq_unbox_elim` | `Invertibility.lean` |
| **Theorem 1 (a)–(g)** Soundness (`main.tex:816-824`) | `soundness_lf_unif`, `soundness_lf_sub`, `soundness_lf_focPsi`, `soundness_lf_focDelta`, `soundness_comp_unifR`, `soundness_comp_unifR_term`, `soundness_comp_unifL`, `soundness_comp_focus`, `theorem_soundness` | `Soundness.lean` |
| **Theorem 2 (a)–(c)** LF Completeness (`main.tex:826-829`) | `completeness_lf_unif`, `completeness_lf_sub`, `completeness_lf_foc`, `completeness_lf_foc_emptySig` | `CompletenessLF.lean` |
| **Theorem 2 (d)–(f)** Computation Completeness (`main.tex:830-833`) | `completeness_comp_unifR`, `completeness_comp_unifL`, `completeness_comp_focus`, `theorem_completeness` | `Completeness.lean` |
| Joint non-vacuity witnesses | `nonvacuity_lemma1`, `nonvacuity_soundness`, `nonvacuity_completeness` | `Examples.lean` |

## Module Structure

- `Papers/arxiv_2311_10439/`: Root export module importing all submodules.
- `Papers/arxiv_2311_10439/Syntax.lean`: De Bruijn syntax for contextual LF and Beluga's
  computation layer, renaming algebra, `etaExpand`, `idSubst`, and `idMetaTerm`.
- `Papers/arxiv_2311_10439/Canonical.lean`: Simple-type canonical η-longness predicates (`Canon*`)
  and renaming/lookup/expansion properties.
- `Papers/arxiv_2311_10439/Subst.lean`: Neutral-term substitution (`nsubst*`) and commutation laws.
- `Papers/arxiv_2311_10439/HSubst.lean`: Terminating hereditary single substitution (`hsubst*`) and
  canonical η-identity theorems.
- `Papers/arxiv_2311_10439/SimulSubst.lean`: Simultaneous hereditary substitution (`simulSubst*`),
  canonicality preservation, and `idSubst` identity theorems.
- `Papers/arxiv_2311_10439/MetaSubst.lean`: Meta-substitution (`metaSubst*`/`applyMetaSubst`) and
  computation-expression substitution (`compSubst`).
- `Papers/arxiv_2311_10439/Typing.lean`: Bidirectional contextual LF typing (`LFInfer`, `LFCheck`,
  `LFSubstCheck`), capture-avoiding schema checking (`CtxSchemaCheck`), and meta-object checking
  (`MetaCheck`).
- `Papers/arxiv_2311_10439/MetaSubstCanon.lean`: Preservation of canonicality under
  meta-substitution (`CanonCompType.applyMetaSubst`).
- `Papers/arxiv_2311_10439/Calculi.lean`: Sequent calculi (Figures 1–2), focusing calculi
  (Figures 3–4), literal figure variants, and deterministic context unboxing (`negD`, `posG`,
  `rotToFront`/`rotToBack`).
- `Papers/arxiv_2311_10439/Structural.lean`: Weakening, renaming, monotonicity, and typing
  soundness for all sequent and focusing judgments.
- `Papers/arxiv_2311_10439/Invertibility.lean`: Lemma 1 (a)–(e), context unboxing elimination, and
  literal Figure 1 counterexamples.
- `Papers/arxiv_2311_10439/Soundness.lean`: Theorem 1 (a)–(g) with exact LF term/substitution
  preservation and Figure 2 `CompExpr` proof-term extraction.
- `Papers/arxiv_2311_10439/CompletenessLF.lean`: Theorem 2 (a)–(c), empty-signature specialization,
  and literal Figure 3 / non-canonical counterexamples.
- `Papers/arxiv_2311_10439/Completeness.lean`: Theorem 2 (d)–(f), bundled Theorem 2, and the
  literal Figure 4 + Figure 3 counterexample.
- `Papers/arxiv_2311_10439/Examples.lean`: Section 2.1 STLC signature (`stlcSig`), concrete HOAS
  and computation-level derivations, and joint non-vacuity witnesses.

## Formalization Notes

Three minor presentation details in `main.tex` (`arXiv:2311.10439`)
require making global-signature rules and canonical η-longness explicit in order for Lemma 1 and
Theorem 2 to hold in full generality; we formalize both the literal figure rules (with compiling
counterexamples under standard Lean axioms) and the repaired calculi:

1. **Global signature `Σ` in LF left/focusing rules (`main.tex:593-664, 734-772, 827-832`)**:
   Figure 1 includes `init^Σ` (`c : A ∈ Σ`) on the right (`main.tex:625`), but omits signature
   variants of the left elimination rules (`ΠL`, `→L`) in Figure 1 and omits a signature focus
   transition (`transition^Σ`) in Figure 3 (`main.tex:738-745`) as well as the corresponding
   signature disjunct in Theorem 2(c) (`main.tex:829`). Under the literal rules (`LFSeqLit`,
   `LFUnifLit`, `CompUnifRLit`), global constants of arrow, dependent-function, or atomic type
   refute literal Lemma 1(a)–(b) and Theorem 2(a),(c)–(f), as witnessed by:
   - `Papers.arxiv_2311_10439.counterexample_literal_lemma1_piR` (`Invertibility.lean`),
   - `Papers.arxiv_2311_10439.counterexample_literal_lemma1_impR` (`Invertibility.lean`),
   - `Papers.arxiv_2311_10439.counterexample_literal_completeness_lf` (`CompletenessLF.lean`),
   - `Papers.arxiv_2311_10439.counterexample_literal_completeness_comp` (`Completeness.lean`).

   Including the standard signature rules `LFSeq.piLSig`, `LFSeq.impLSig`, and
   `LFUnif.transitionSig` repairs Lemma 1 and Theorem 2 for arbitrary canonical signatures `Σ`
   (including the Section 2.1 STLC signature `stlcSig`), while
   `Papers.arxiv_2311_10439.completeness_lf_foc_emptySig` recovers the literal two-disjunct
   statement of Theorem 2(c) whenever `Σ = Signature.empty`.

2. **Canonical η-longness in `init^Ψ` / `init^Σ` (`main.tex:442-444, 625-627, 754`)**:
   Section 2.2.1 adopts the canonical-forms convention that all LF objects are in β-normal
   η-long form (`main.tex:442-444`), whereas Figure 1 writes bare variables/constants `x` / `c` in
   `init^Ψ` / `init^Σ` at arbitrary types `A`. Without η-expansion in `init`, a non-η-long neutral
   variable of arrow type is derivable in `LFSeqLit` while Figure 3 only produces η-long terms, as
   witnessed by `Papers.arxiv_2311_10439.counterexample_non_canonical_completeness`
   (`CompletenessLF.lean`). Using `etaExpand A.erase (.var x)` and `etaExpand A.erase (.const c)`
   in `LFSeq.initPsi` and `LFSeq.initSig` keeps all derivable LF terms canonical η-long and gives
   exact term preservation (`M`, `σ`) in both Soundness (Theorem 1a–b) and Completeness
   (Theorem 2a–b).

3. **Explicit `LFFocDelta` judgment (`main.tex:56, 743, 820, 829`)**:
   Theorem 1(d) and Theorem 2(c) refer to the meta-context focusing judgment
   `Δ > X : U ; Ψ ⇉ P`, whose rule is inlined into `transition^Δ` in Figure 3 (`main.tex:743`).
   We expose `LFFocDelta` explicitly and invoke it in `LFUnif.transitionDelta` so that Theorem 1(d)
   and Theorem 2(c) match the source statements 1:1.

## Build & Verification

```bash
lake build
lake exe module-system Papers.arxiv_2311_10439
lake exe axioms --module Papers.arxiv_2311_10439
lake exe runLinter --no-build
```
