# Two-Layered Logics for Paraconsistent Probabilities

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions and theorems in **Marta Bílková, Sabine Frittella, Daniil Kozhemiachenko, and Ondrej Majer**, *Two-layered logics for paraconsistent probabilities* (`arXiv:2303.04565`, DOI `10.1007/978-3-031-39784-4_7`).

## Formalization Notes

The following minor statement discrepancies were noted in the compiled LaTeX source (`main.tex`) of Marta Bílková, Sabine Frittella, Daniil Kozhemiachenko, and Ondrej Majer, *Two-layered logics for paraconsistent probabilities* (`arXiv:2303.04565`, DOI `10.1007/978-3-031-39784-4_7`). None affects the main results of the paper once formalized with the routine repairs below.

### 1. Typographical Variable Mismatch in Condition `BCmon`

- **Source location**: `arXiv:2303.04565`, Section 2, Definition 3 (`main.tex` line 210).
- **Note**: Condition $\mathbf{BCmon}$ is printed as
  $$\text{if }\mathfrak{M}\models[\phi\vdash\chi],\text{ then }\mu_\mathbf{4}(|\phi|^\mathsf{b})+\mu_\mathbf{4}(|\phi|^\mathsf{c})\leq\mu_\mathbf{4}(|\psi|^\mathsf{b})+\mu_\mathbf{4}(|\psi|^\mathsf{c}),$$
  writing $\psi$ on the right-hand side instead of $\chi$. If $\psi$ were universally quantified independently of $\chi$, the inequality would require every formula $\psi$ to have belief-plus-conflict mass at least that of $\phi$.
- **Lean witness**: `Papers.arxiv_2303_04565.exampleFourModel_refutes_literal_freePsi_bcMon` (`Papers/arxiv-2303.04565/TwoLayeredLogics.lean`) refutes the free-$\psi$ inequality on the paper's own two-world benchmark model (Example 1, `main.tex` lines 295–301) using $\phi = \chi = p$ and $\psi = q$.
- **Formalized statement**: `BDFourProbModel.bcMon` (`Papers/arxiv-2303.04565/ParaconsistentProbabilities.lean`) uses $\chi$ on the right-hand side matching $\mathfrak{M}\models[\phi\vdash\chi]$.

### 2. Non-Overflow Condition for Inclusion-Exclusion Axiom `ex` in $\mathcal{H}\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}$

- **Source location**: `arXiv:2303.04565`, Section 4, Definition 11 (`main.tex` line 396).
- **Note**: Axiom $\mathsf{ex}$ is written as
  $$(\mathsf{Bl}(\phi\vee\chi)\oplus\mathsf{Cf}(\phi\vee\chi))\leftrightarrow((\mathsf{Bl}\phi\oplus\mathsf{Cf}\phi)\ominus(\mathsf{Bl}(\phi\wedge\chi)\oplus\mathsf{Cf}(\phi\wedge\chi))\oplus(\mathsf{Bl}\chi\oplus\mathsf{Cf}\chi)),$$
  analogous to $\mathsf{part1}$ (`main.tex` line 393), which is accompanied by $\mathsf{part2}$ (`main.tex` line 394) to prevent truncated disjunction $\oplus$ from saturating at $1$ when the real sum exceeds $1$. Without an analogous non-overflow axiom for $\mathsf{ex}$, an outer $\mathrm{\L}_\triangle$ valuation $e$ can satisfy $e(\mathsf{Bl}(\phi\vee\chi)\oplus\mathsf{Cf}(\phi\vee\chi)) = 1$ while $e(\mathsf{Bl}\phi)+e(\mathsf{Cf}\phi)-(e(\mathsf{Bl}(\phi\wedge\chi))+e(\mathsf{Cf}(\phi\wedge\chi)))+e(\mathsf{Bl}\chi)+e(\mathsf{Cf}\chi) > 1$, violating real additivity of the induced set function in the completeness construction (Theorem 3 / Theorem 4.1, `main.tex` lines 409–414).
- **Lean witness**: `Papers.arxiv_2303_04565.exists_val_refuting_exNoOverflow` (`Papers/arxiv-2303.04565/HilbertCalculus.lean`) constructs an explicit $\mathrm{\L}_\triangle$ valuation `e` satisfying all ten printed axioms (`IsPrintedHFourAxiom`, closed under modus ponens and $\triangle$-necessitation) on which both the non-overflow condition (`IsHFourAxiom.exNoOverflow`) and real inclusion-exclusion additivity fail for propositional variables $p, q$.
- **Formalized statement**: `IsHFourAxiom.exNoOverflow` (`Papers/arxiv-2303.04565/HilbertCalculus.lean`) includes the valid non-overflow axiom
  $$((\mathsf{Bl}\,\varphi \oplus \mathsf{Cf}\,\varphi) \ominus (\mathsf{Bl}(\varphi \wedge \chi) \oplus \mathsf{Cf}(\varphi \wedge \chi))) \to {\sim}(\mathsf{Bl}\,\chi \oplus \mathsf{Cf}\,\chi),$$
  proved valid in `isHFourAxiom_valid` and used in `hFourProvable_of_fourLukProbEntails_finset`.

### 3. Premise Sensitivity of Rule $\triangle\mathsf{nec}$ in $\mathcal{H}\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}$

- **Source location**: `arXiv:2303.04565`, Section 4, Definition 11 (`main.tex` line 398) and Theorem 3 / Theorem 4.1 (`main.tex` lines 403–409).
- **Note**: Rule $\triangle\mathsf{nec}$ is printed as $\dfrac{\mathcal{H}\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}\vdash\alpha}{\mathcal{H}\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}\vdash\triangle\alpha}$ with zero-premise theoremhood in its premise, whereas Theorem 3 (Theorem 4.1) defines finitary derivability $\Xi\vdash_{\mathcal{H}\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}}\alpha$ for global semantic entailment $\Xi\models_{\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}}\alpha$ (where $e[\Xi]=1 \Rightarrow e(\alpha)=1$) and its proof (lines 407–409) applies $\triangle\mathsf{nec}$ to derivations from $\Xi$. Under zero-premise-only $\triangle\mathsf{nec}$, $\{\mathsf{Bl}\,p\} \models_{\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}} \triangle\mathsf{Bl}\,p$ holds semantically while $\{\mathsf{Bl}\,p\} \not\vdash \triangle\mathsf{Bl}\,p$.
- **Lean witness**: `Papers.arxiv_2303_04565.fourLukProbEntails_singleton_tri_self` and `Papers.arxiv_2303_04565.not_hFourProvableZeroPremise_singleton_tri` (`Papers/arxiv-2303.04565/HilbertCalculus.lean`) establish this separation using `HFourProvableZeroPremise` and a two-world classical probability model over `ULift Bool`.
- **Formalized statement**: `HFourProvable.triNec` (`Papers/arxiv-2303.04565/HilbertCalculus.lean`) allows inferring $\Xi\vdash_{\mathcal{H}\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}}\triangle\alpha$ from $\Xi\vdash_{\mathcal{H}\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}}\alpha$, preserving soundness for arbitrary $\Xi$ (`fourLukProbEntails_of_hFourProvable`) and establishing weak completeness for finite $\Xi$ (`hFourProvable_of_fourLukProbEntails_finset`).

### 4. Transposed Rule Names and Omitted Subscripts in the $\triangle$ Tableaux Rules

- **Source location**: `arXiv:2303.04565`, Section 5, Definition 12 (`main.tex` lines 445–450).
- **Note**: In the tableau rule display for $\triangle$, the rule labels $\triangle\!\leqslant_1$ and $\triangle\!\geqslant_1$ are transposed relative to their premises ($\triangle\phi\geqslant_1 i$ and $\triangle\phi\leqslant_1 i$), and in $\triangle\!\leqslant_2$ and $\triangle\!\geqslant_2$ the subscript $2$ on the conclusions $\phi\leqslant j$ and $\phi\geqslant j$ is omitted typographically (they constrain the falsity-support coordinate $\phi\leqslant_2 j$ and $\phi\geqslant_2 j$, matching $v_2(\triangle\phi) = {\sim}_{\mathrm{\L}}\triangle_{\mathrm{\L}}{\sim}_{\mathrm{\L}} v_2(\phi)$).
- **Formalized statement**: `TableauUnaryStep` and `TableauBinaryStep` (`Papers/arxiv-2303.04565/ConstraintTableaux.lean`) formalize the four $\triangle$ rules with their semantically sound premises and subscripted conclusions, proved sound and complete in `luk2TriValid_iff_hasTableauProof` and `lukTriValid_iff_hasTableauProof`.

## Source & Attribution

- **Title**: *Two-layered logics for paraconsistent probabilities*
- **Author(s)**: Marta Bílková, Sabine Frittella, Daniil Kozhemiachenko, Ondrej Majer
- **Copyright**: Copyright © 2023 Marta Bílková, Sabine Frittella, Daniil Kozhemiachenko, Ondrej Majer (retained under CC BY 4.0).
- **Source**: [https://arxiv.org/abs/2303.04565](https://arxiv.org/abs/2303.04565) (`arXiv:2303.04565v1`, submitted 2023-03-08); DOI: [https://doi.org/10.1007/978-3-031-39784-4_7](https://doi.org/10.1007/978-3-031-39784-4_7)
- **Source Paper License**: Creative Commons Attribution 4.0 International ([CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); full legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2303_04565/` and `Papers/arxiv-2303.04565/*.lean`, together with this `README.md`, are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All formalized definitions and theorems are proved in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems and no unproven conjecture assumptions:

- **Paraconsistent probabilities over $\mathsf{BD}$ and classicalization (Section 2)**:
  - Syntax and set semantics of Belnap–Dunn logic $\mathsf{BD}$ (`BDForm`, `BDLit`, `BDModel`, `BDValidSequent`, `BDValidEquiv`), evaluation into `BelnapFour`, conflation duality, and canonical truth-table model (`canonicalBDModel`).
  - Four-valued extensions (`extPureBel`, `extPureDisbel`, `extConfl`, `extUncert`), $\pm$-probability models (`BDPMProbModel`), four-valued probability models (`BDFourProbModel`), and finitely additive classical probability models (`ClassicalBDProbModel`), together with finite upset/Möbius classicalization over `FinBDState F` and Tychonoff compactness classicalization over `V → Bool × Bool`.
- **Two-layered logics $\mathsf{Pr}^{\mathrm{\L}^2}_\triangle$ and $\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}$ (Section 3)**:
  - Standard $\mathrm{\L}_\triangle$-algebra operations on `[0, 1]` bridged to `MVAlgebra`, syntax and semantics of $\mathrm{\L}_\triangle$ (`LukTriFullForm`, `LukTriForm`) and $\mathrm{\L}^2_\triangle$ (`Luk2TriForm`), derived connectives, conflation duality, and conservative-extension embeddings.
  - Syntax and semantics of $\mathsf{Pr}^{\mathrm{\L}^2}_\triangle$ (`PrLuk2Form`, `PrLuk2Model`) and $\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}$ (`FourLukProbForm`, `FourLukProbModel`), the running two-state benchmark example (`exampleTwoModel`, `exampleFourModel`), conflation duality (`prLuk2Valid_iff_forall_e1_eq_one`), positive negation normal forms (`PrLuk2Form.posNNF`), and mutual faithful validity and satisfiability embeddings (`prLuk2Valid_iff_fourLukProbValid`, `prLuk2Satisfiable_iff_fourLukProbSatisfiable`, `fourLukProbValid_iff_prLuk2Valid`, `fourLukProbSatisfiable_iff_prLuk2Satisfiable`).
- **Hilbert-style axiomatisation of $\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}$ (Section 4)**:
  - The Hilbert-style calculus $\mathcal{H}_{\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}}$ (`IsHFourAxiom`, `HFourProvable`), soundness for arbitrary theories (`fourLukProbEntails_of_hFourProvable`), and weak completeness for finite theories (`hFourProvable_of_fourLukProbEntails_finset`, `fourLukProbEntails_finset_iff_hFourProvable`, `fourLukProbValid_iff_hFourProvable`) via reduction to $\mathrm{\L}_\triangle$-validity and finite classical probability models over `FinBDState F`.
- **Constraint tableaux, decidability, and computational complexity (Section 5)**:
  - Constraint tableaux $\mathcal{T}(\mathrm{\L}^2_\triangle)$ (`TableauTerm`, `LabelledForm`, `NumConstraint`, `TableauBranch`, `TableauTree`, `HasTableauProof`) with soundness and completeness for both $\mathrm{\L}^2_\triangle$-validity and $\mathrm{\L}_\triangle$-validity (`luk2TriValid_iff_hasTableauProof`, `lukTriValid_iff_hasTableauProof`).
  - Carathéodory / Fagin–Halpern–Megiddo simplex sparsity (`exists_sparse_simplex_weights`) and Cramer small-denominator rational vertex extraction (`exists_bounded_nat_weights_of_lukTri_eval_eq_one`), yielding decidability (`decidablePrLuk2Satisfiable`, `decidableFourLukProbSatisfiable`, `decidablePrLuk2Valid`, `decidableFourLukProbValid`), unconditional $\mathrm{NP}$-completeness (`Computability.IsNPComplete`) of satisfiability via polynomial-time 3-SAT Karp reduction and bit-level binary polynomial-time verification, and $\mathrm{coNP}$-completeness (`Computability.InCoNP` and $\mathrm{coNP}$-hardness) of validity for both $\mathsf{Pr}^{\mathrm{\L}^2}_\triangle$ and $\mathbf{4}\mathsf{Pr}^{\mathrm{\L}_\triangle}$.

## Section-to-Module Mapping

| Paper Section (`arXiv:2303.04565`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2303_04565/` | Re-exports all modules below |
| §2 Paraconsistent probabilities (`def:BDframesemantics`, `def:measuredmodel`, `def:4model`) | `Papers/arxiv-2303.04565/ParaconsistentProbabilities.lean` | `BDForm`, `BDModel`, `BDValidSequent`, `BDValidEquiv`, `BDPMProbModel`, `BDFourProbModel`, `ClassicalBDProbModel`, `ClassicalBDProbModel.toBDPMProbModel`, `ClassicalBDProbModel.toBDFourProbModel` |
| §2 Classicalization (`rem:classicality`) | `Papers/arxiv-2303.04565/Classicalization.lean` | `FinBDState`, `finCanonicalBDModel`, `exists_fin_classicalBDProbModel_of_pmProb`, `exists_fin_classicalBDProbModel_of_fourProb`, `exists_classicalBDProbModel_of_pmProb`, `exists_classicalBDProbModel_of_fourProb`, `uniformFourClassicalModel` |
| §3 Outer fuzzy logics (`def:Lukalgebra`, `def:Lukasiewicz`, `rem:smalllanguage`, `def:Luk2triangle`) | `Papers/arxiv-2303.04565/LukasiewiczTriangle.lean` | `lukSim`, `lukTri`, `lukImp`, `lukMul`, `lukAdd`, `lukSub`, `LukTriFullForm`, `LukTriForm`, `Luk2TriForm`, `luk2TriValid_iff_forall_eval₁_eq_one`, `lukTriValid_iff_luk2TriValid` |
| §3 Two-layered logics & mutual embeddings (`def:PrLuk2`, `def:4ProbLuk`, `ex:semantics`, `lemma:conflation`, `def:positiveNNFs`, `def:embeddings`, `theorem:embeddings1`, `theorem:embeddings2`) | `Papers/arxiv-2303.04565/TwoLayeredLogics.lean` | `PrLuk2Form`, `PrLuk2Model`, `PrLuk2Valid`, `PrLuk2Satisfiable`, `FourLukProbForm`, `FourLukProbModel`, `FourLukProbValid`, `FourLukProbEntails`, `FourLukProbSatisfiable`, `exampleTwoModel`, `exampleFourModel`, `prLuk2Valid_iff_forall_e1_eq_one`, `prLuk2Valid_iff_fourLukProbValid`, `fourLukProbValid_iff_prLuk2Valid` |
| §4 Hilbert-style axiomatisation (`def:HfourLukProb`, `theorem:completeness`) | `Papers/arxiv-2303.04565/HilbertCalculus.lean` | `IsHFourAxiom`, `HFourProvable`, `HFourProvableZeroPremise`, `isHFourAxiom_valid`, `fourLukProbEntails_of_hFourProvable`, `hFourProvable_of_fourLukProbEntails_finset`, `fourLukProbEntails_finset_iff_hFourProvable`, `fourLukProbValid_iff_hFourProvable` |
| §5 Constraint tableaux (`def:L2triangleconstrainttableaux`, `theorem:tableauxcompleteness`) | `Papers/arxiv-2303.04565/ConstraintTableaux.lean` | `TableauTerm`, `LabelledForm`, `NumConstraint`, `TableauBranch`, `TableauTree`, `HasTableauProof`, `luk2TriValid_iff_hasTableauProof`, `lukTriValid_iff_hasTableauProof` |
| §5 Simplex sparsity & bounded-denominator LP witness (`sec:complexity`, `theorem:npcompleteness`) | `Papers/arxiv-2303.04565/RationalSimplexWitness.lean` | `exists_sparse_simplex_weights`, `LukTriForm.evalScaledNat`, `exists_bounded_nat_weights_of_lukTri_eval_eq_one`, `exists_bounded_rat_weights_of_lukTri_eval_eq_one` |
| §5 Encodings, polynomial-time verification, decidability, and $\mathrm{NP}$/$\mathrm{coNP}$-completeness (`theorem:npcompleteness`) | `Papers/arxiv-2303.04565/ComplexityEncoding.lean`, `ComplexityScanners.lean`, `ComplexityBinaryArith.lean`, `ComplexityTranslations.lean`, `ComplexityBDEval.lean`, `ComplexityVerifier.lean`, `Complexity.lean` | `encodePrLuk2Form`, `encodeFourLukProbForm`, `decidablePrLuk2Satisfiable`, `decidableFourLukProbSatisfiable`, `prLuk2SatLanguage_inNP`, `fourLukProbSatLanguage_inNP`, `prLuk2SatLanguage_isNPComplete`, `fourLukProbSatLanguage_isNPComplete`, `prLuk2ValidLanguage_inCoNP`, `fourLukProbValidLanguage_inCoNP`, `prLuk2ValidLanguage_isCoNPHard`, `fourLukProbValidLanguage_isCoNPHard` |

See `## Formalization Notes` for four minor statement discrepancies noted during formalization of `arXiv:2303.04565`.
