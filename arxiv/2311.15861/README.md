# Multi-representation associated to the numbering of a subbasis and formal inclusion relations (`arXiv:2311.15861`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Emmanuel Rauzy, *Multi-representation associated to the numbering of a subbasis and formal inclusion relations* (`arXiv:2311.15861`, Logical Methods in Computer Science 21(3):29, 2025). All definitions, theorems, propositions, lemmas, corollaries, examples, counterexamples, and repaired claims in the compiled source (`NoteRPZ.tex`) are formalized in namespace `Papers.arxiv_2311_15861` with zero `sorry`s under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Multi-representation associated to the numbering of a subbasis and formal inclusion relations*
- **Author(s)**: Emmanuel Rauzy
- **Copyright**: Copyright © 2025 Emmanuel Rauzy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.15861 (`arXiv:2311.15861v4`); DOI: https://doi.org/10.46298/lmcs-21(3:29)2025; Logical Methods in Computer Science (Rank #139)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** None assumed (`OpenProblem_RepEquivNotUniform : Prop` records Open Problem 7.11 at `NoteRPZ.tex:1684–1688` without assuming its truth).

## Verification Status & Scope Notes

- **Discrepancies & Repairs ([Formalization Notes](#formalization-notes))**: Two statements in the compiled text (`NoteRPZ.tex:894–925`, Lemma 3.3 converse; `NoteRPZ.tex:1493–1497`, Proposition 7.5 forward direction) are false as stated in full generality. Both are formally disproved by explicit counterexamples (`not_isAdmissible_of_quotientRep_isAdmissible`, `not_lacombeEquiv_of_lacombeOpenRep_equiv`) and proved in their exact, sharply repaired forms (`isAdmissible_quotientRep_iff_of_isInseparableSaturated`, `lacombeOpenRep_computablyEquiv_iff_lacombeEquivZero`, `lacombeOpenRep_computablyEquiv_iff_lacombeEquiv_of_hasEmpty`), together with unconditional one-way directions.
- **Standing Hypotheses Made Explicit**:
  - `NumberedSubbasis.CoversUniv` ($\bigcup \mathcal{B} = X$) is required explicitly for `rhoMin` and `rhoMax` (with non-surjectivity counterexample `not_surjective_rhoMinRaw_rhoMaxRaw` when it fails), whereas `rhoSubStrong` on the finite-intersection basis `(B̂, β̂)` is unconditionally surjective (`surjective_rhoSubStrong_empty_subbasis`).
  - `NumberedSubbasis.HasStrongNhdsBases` (standing assumption in Section 1, `NoteRPZ.tex:348`) is passed explicitly to `rhoStrong` and Proposition 3.1 / Theorem 3.2 (with sharpness witness `not_hasStrongNhdsBases_isStrongInclusion_empty`).

## Module Map

Root aggregator: [Papers/arxiv_2311_15861/](Papers/arxiv_2311_15861/) (imports all 12 submodules below).

| Module | Source Coverage (`NoteRPZ.tex`) | Key Declarations |
| --- | --- | --- |
| [MultiRepresentation.lean](Papers/arxiv_2311_15861/MultiRepresentation.lean) | Sec. 2.1 (`L473–601`, `lem: T0 and multifunction`), Sec. 4 (`restrict`) | `MultiRepresentation`, `IsMultiRealizer`, `IsMultiComputable`, `IsMultiContinuous`, `ComputablyTranslates`, `ComputablyEquiv`, `ContinuouslyTranslates`, `ContinuouslyEquiv`, `IsSeqContinuous.isSingleValued` |
| [Defs.lean](Papers/arxiv_2311_15861/Defs.lean) | Secs. 1, 2.3–2.5, 4, 6 (`L258–375`, `L625–756`, `L955–975`, `L1238–1342`) | `Numbering`, `Numbering.IsCE`, `computableRealNumbering`, `NumberedSubbasis`, `inducedBasis`, `inducedStrongInclusion`, `IsStrongInclusion`, `IsStrongNhdsBasis`, `rhoMin`, `rhoMax`, `rhoStrong`, `rhoSubStrong`, `restrict`, `totalize`, `ComputableTopologicalSpace`, `lacombeOpenRep`, `IsSemiDecidableRelOn` |
| [Admissibility.lean](Papers/arxiv_2311_15861/Admissibility.lean) | Sec. 1, Sec. 3 (`Prop. 3.1`, `Thm. 3.2`, `Lem. 3.3`), Sec. 4.1 (`Props. 4.1–4.2`, `Cor. 4.3`) | `finalTopology_rhoMin`, `finalTopology_rhoMax`, `finalTopology_rhoStrong`, `rhoMax_computablyTranslates_rhoStrong`, `rhoStrong_computablyTranslates_rhoMin`, `isAdmissible_rhoMin`, `isAdmissible_rhoStrong`, `MultiRepresentation.quotientRep`, `isAdmissible_quotientRep_iff_of_isInseparableSaturated`, `not_isAdmissible_of_quotientRep_isAdmissible`, `restrict_rhoStrong_computablyEquiv`, `subtypeVal_isMultiComputable_rhoStrong` |
| [MetricSpace.lean](Papers/arxiv_2311_15861/MetricSpace.lean) | Sec. 1 (`L307–342`), Sec. 2.4, Sec. 2.6 (`L757–835`) | `ComputableMetricSpace`, `IsEffectivelySeparable`, `ballNumbering`, `strongLt`, `strongLe`, `rhoStrong_strongLt_computablyEquiv_rhoStrong_strongLe`, `NumberedSubbasis.rhoStrong_computablyEquiv_rhoSubStrong` |
| [MetricCauchy.lean](Papers/arxiv_2311_15861/MetricCauchy.lean) | Sec. 2.6 (`L830–835`), Sec. 5 (`Props. 5.2, 5.4, 5.5, 5.7`, `γ` on `ℝ`) | `ComputableMetricSpace.cauchyRep`, `realComputableMetricSpace`, `gammaSubbasis`, `rhoMin_gammaSubbasis_computablyEquiv_cauchyRepReal`, `cauchyRep_computablyTranslates_rhoMin`, `rhoMax_computablyTranslates_cauchyRep`, `IsEffectivelySeparable.cauchyRep_computablyEquiv_rhoMax`, `cauchyRep_computablyEquiv_rhoStrong`, `cauchyRep_computablyEquiv_rhoSubStrong` |
| [MetricCounterexamples.lean](Papers/arxiv_2311_15861/MetricCounterexamples.lean) | Sec. 4.1 (`Prop. 4.4`, `Cor. 4.5`), Sec. 5 (`Thm. 5.1`, `Props. 5.3, 5.6`) | `haltingIntervalCMS`, `nonHaltingCMS`, `not_isMultiComputable_subtypeVal_rhoMin_haltingInterval`, `not_computablyEquiv_restrict_rhoMin_gammaSubbasis_haltingInterval`, `not_computablyTranslates_rhoMin_cauchyRep_general`, `not_computablyTranslates_cauchyRep_rhoMax_nonHalting`, `computableMetricSpace_rep_hierarchy`, `effectivelySeparableCMS_rep_hierarchy` |
| [SemiDecidable.lean](Papers/arxiv_2311_15861/SemiDecidable.lean) | Sec. 2.2 (`L604–624`), Sec. 6.1 (`Prop. 6.1`, `L1249–1273`) | `sierpinskiRep`, `IsCEOpen`, `isCEOpen_iff_exists_code`, `rhoStrong_beta_le_sierpinski`, `beta_le_sierpinski_inducedBasis`, `beta_le_sierpinski_subbasis` |
| [Totalization.lean](Papers/arxiv_2311_15861/Totalization.lean) | Sec. 6.1 (`Exa. 6.2`), Sec. 6.2 (`L1291–1361`, `Prop. 6.3`) | `singletonSubbasis`, `not_isComputableMap_singletonSubbasis_sierpinski`, `NumberedSubbasis.totalizeStrongInclusionAlt`, `rhoStrong_totalize_eq_of_agrees`, `rhoSubStrong_totalize_computablyEquiv_of_agrees`, `compRealRatRadiusSubbasis`, `not_exists_semiDecidable_totalization_compRealRatRadius` |
| [BasisExamples.lean](Papers/arxiv_2311_15861/BasisExamples.lean) | Sec. 7.1 (`L1371–1461`, `Props. 7.1–7.3`) | `ratBallSubbasis`, `compRealBallSubbasis`, `not_exists_isComputablePoint_rhoMax_compRealBall`, `not_computablyEquiv_rhoMax_compRealBall_ratBall`, `rhoMax_compRealBall_computablyEquiv_totalize`, `rhoStrong_compRealBall_computablyEquiv_ratBall`, `rhoStrong_totalizeCompRealBall_computablyEquiv_ratBall` |
| [BasisEquivalence.lean](Papers/arxiv_2311_15861/BasisEquivalence.lean) | Sec. 2.5 (`L730–736`), Sec. 7.2 (`Def. 7.4`, `Prop. 7.5`, `L1464–1497`) | `LacombeCoarser`, `LacombeEquiv`, `LacombeEquivZero`, `LacombeEquiv.computablyEquiv_lacombeOpenRep`, `not_lacombeEquiv_of_lacombeOpenRep_equiv`, `lacombeOpenRep_computablyEquiv_iff_lacombeEquivZero`, `lacombeOpenRep_computablyEquiv_iff_lacombeEquiv_of_hasEmpty` |
| [RepEquivalence.lean](Papers/arxiv_2311_15861/RepEquivalence.lean) | Sec. 1 (`L361–370`), Sec. 2.4 (`Rem. 2.8`), Sec. 7.2 (`Defs. 7.6–7.8`, `Lems. 7.9–7.10`, `Prob. 7.11`) | `setInclusionRel`, `rhoStrong_eq_eq_rhoMax`, `rhoSubStrong_setInclusionRel_computablyEquiv_rhoMin`, `remark28Subbasis`, `NoginaCoarser`, `NoginaEquiv`, `ListStrongRel`, `listInter`, `IsRepCoarser`, `IsRepEquiv`, `IsUniformlyRepCoarser`, `IsUniformlyRepEquiv`, `IsUniformlyRepCoarser.isRepCoarser`, `computablyTranslates_rhoStrong_iff_isRepCoarser`, `OpenProblem_RepEquivNotUniform` |
| [MetricEquivalence.lean](Papers/arxiv_2311_15861/MetricEquivalence.lean) | Sec. 7.2 (`L1520–1525`, `Exa. 7.12` at `L1690–1717`) | `lacombeBoolSubbasis₁`, `lacombeBoolSubbasis₂`, `exists_lacombeEquiv_noginaEquiv_not_isRepEquiv`, `metricRadBallSubbasis`, `metricRadBallStrongLt`, `isUniformlyRepCoarser_metricRadBallSubbasis_iff`, `isRepCoarser_metricRadBallSubbasis_iff`, `computablyEquiv_rhoStrong_metricRadBallSubbasis_iff`, `isUniformlyRepEquiv_realInv_realPow2` |

## Formalization Notes

This document records statement discrepancies identified between the compiled LaTeX source (`NoteRPZ.tex`, corresponding to `arXiv:2311.15861`, DOI `10.46298/lmcs-21(3:29)2025`) and formal verification in Lean 4. Every counterexample, disproof, unconditional partial result, and sharp repair below is formally proved under standard Lean axioms.

### 1. Lemma 3.3 — Converse Admissibility of the Kolmogorov Quotient Representation (`NoteRPZ.tex:894–925`, `arXiv:2311.15861`)

- **Compiled claim (`NoteRPZ.tex:894–899`)**: Let $(X, \rho)$ be a multi-represented space with final topology $\mathcal{T}$, and let $\tilde{\rho}$ be the induced quotient representation on the Kolmogorov quotient $X / {\sim}$. Then $\tilde{\rho}$ is admissible if and only if $\rho$ is admissible.
- **Discrepancy (`NoteRPZ.tex:914–916`)**: The proof argues that if $y \sim z$ in the final topology $\mathcal{T}$ and $z \in \rho(f)$, then $y \in \rho(f)$ by definition of the final topology. However, the final topology only constrains preimage openness and does not force individual fibers $\rho(f)$ to be saturated under $\mathcal{T}$-indistinguishability ($\sim$). Consequently, $\tilde{\rho}$ can be admissible even when $\rho$ fails admissibility.
- **Formal counterexample and disproof (`Papers/arxiv_2311_15861/Admissibility.lean`)**:
  - `Papers.arxiv_2311_15861.boolCounterexampleRep` assigns $\{ \mathrm{false} \}$ to eventually-zero streams in $\mathbb{N} \to \mathbb{N}$ and $\{ \mathrm{true} \}$ to all other streams. Its final topology on `Bool` is indiscrete (`finalTopology_boolCounterexampleRep`), so the quotient representation on `SeparationQuotient Bool` is admissible (`isAdmissible_boolCounterexampleRep_quotientRep`), whereas `boolCounterexampleRep` itself is not admissible (`not_isAdmissible_boolCounterexampleRep`).
  - Public disproofs: `Papers.arxiv_2311_15861.not_isAdmissible_of_quotientRep_isAdmissible` and `Papers.arxiv_2311_15861.not_forall_isAdmissible_quotientRep_imp_isAdmissible`.
- **Formalized sharp repairs (`Papers/arxiv_2311_15861/Admissibility.lean`)**:
  - The forward direction (`ρ` admissible implies `ρ.quotientRep` admissible) holds unconditionally: `Papers.arxiv_2311_15861.MultiRepresentation.IsAdmissible.quotientRep`.
  - Under fiber saturation `Papers.arxiv_2311_15861.IsInseparableSaturated` (which holds, for instance, for every `S.rhoMax hcov` via `NumberedSubbasis.isInseparableSaturated_rhoMax`), the full equivalence holds: `Papers.arxiv_2311_15861.isAdmissible_quotientRep_iff_of_isInseparableSaturated`.

### 2. Proposition 7.5 — Literal Lacombe Equivalence vs. Open-Set Representations (`NoteRPZ.tex:1493–1497`, `arXiv:2311.15861`)

- **Compiled claim (`NoteRPZ.tex:1493–1497`)**: Two numbered bases $(\mathfrak{B}_1, \beta_1)$ and $(\mathfrak{B}_2, \beta_2)$ induce computably equivalent Lacombe representations of open sets if and only if they are Lacombe equivalent in the sense of Definition 7.4 (`NoteRPZ.tex:1468–1480`).
- **Discrepancy**: In the Lacombe representation of open sets (`NoteRPZ.tex:730–736`), code `0` in a name denotes the empty set $\emptyset$ regardless of whether $\emptyset$ is indexed by $\beta$. By contrast, Definition 7.4 (`NoteRPZ.tex:1471–1476`) requires translating every $b_1 \in \mathrm{dom}(\beta_1)$ into a sequence $(B_n)_{n \ge 2}$ in $\mathrm{dom}(\beta_2)$ whose union is $\beta_1(b_1)$. Whenever $\emptyset \in \mathfrak{B}_1$ and $\emptyset \notin \mathfrak{B}_2$, no nonempty sequence in $\mathrm{dom}(\beta_2)$ has union $\emptyset$, so literal Lacombe equivalence fails even though the `0`-padded Lacombe open-set representations are computably equivalent.
- **Formal counterexample and disproof (`Papers/arxiv_2311_15861/BasisEquivalence.lean`)**:
  - Constructed on `Unit` with $\mathfrak{B}_1 = \{\emptyset, \mathrm{Set.univ}\}$ and $\mathfrak{B}_2 = \{\mathrm{Set.univ}\}$: `Papers.arxiv_2311_15861.not_lacombeEquiv_of_lacombeOpenRep_equiv` and `Papers.arxiv_2311_15861.not_forall_lacombeOpenRep_equiv_iff_lacombeEquiv`.
- **Formalized sharp repairs (`Papers/arxiv_2311_15861/BasisEquivalence.lean`)**:
  - The backward direction (`LacombeEquiv S₁ S₂` implies computable equivalence of `lacombeOpenRep`) holds unconditionally: `Papers.arxiv_2311_15861.LacombeEquiv.computablyEquiv_lacombeOpenRep`.
  - Using the `0`-padded notion `LacombeEquivZero` (which permits `0` in the output sequence to denote $\emptyset$), the full equivalence holds unconditionally: `Papers.arxiv_2311_15861.lacombeOpenRep_computablyEquiv_iff_lacombeEquivZero`.
  - Under the hypothesis that `S₁` and `S₂` agree on containing $\emptyset$, the equivalence holds for literal `LacombeEquiv`: `Papers.arxiv_2311_15861.lacombeOpenRep_computablyEquiv_iff_lacombeEquiv_of_hasEmpty`.
