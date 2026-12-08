# Lazard-style CAD and Equational Constraints (`arXiv:2302.05813`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Lazard-style CAD and Equational Constraints* by James H. Davenport,
Akshar S. Nair, Gregory K. Sankaran, and Ali K. Uncu (`arXiv:2302.05813`, ISSAC 2023).

All compiled definitions, propositions, theorems, complexity bounds (Table 1), worked examples,
counterexamples, and non-vacuity witnesses are formalized unconditionally under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero megatheorem
axioms.

## Source & Attribution

- **Title**: *Lazard-style CAD and Equational Constraints*
- **Author(s)**: James H. Davenport, Akshar S. Nair, Gregory K. Sankaran, Ali K. Uncu
- **Copyright**: \copyrightyear{2023}
- **Source**: https://arxiv.org/abs/2302.05813 (`arXiv:2302.05813v2`); DOI: https://doi.org/10.1145/3597066.3597090
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure & Upstream Reuse

Every declaration lives in `namespace Papers.arxiv_2302_05813` and is re-exported from
`Papers/arxiv_2302_05813/`:

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2302_05813/Defs.lean` | Definitions 1–19, Hypothesis 1, Proposition 1, Algorithm 1 / Remark (`lexLeastVal_snoc`), curtains, projections (`P_M`, `P_B`, `P_L`, `P_{BM}`, `P_{BM}^E`, `\hat{P}_{BM}^E`), equational constraints, and `(m, d)`-property. |
| `Papers/arxiv_2302_05813/Lifting.lean` | Theorem 1 (`brownMcCallum_analytic_delineable`). |
| `Papers/arxiv_2302_05813/ResultantInvariance.lean` | Theorem 2 (`signInvariant_on_lazardSections_of_resultant`). |
| `Papers/arxiv_2302_05813/Delineation.lean` | Theorem 3 (`brownMcCallum_main_lifting`) and `brownMcCallum_main_sector_counterexample`. |
| `Papers/arxiv_2302_05813/SingleEC.lean` | Theorem 4 (`firstEC_brownMcCallum`) + counterexamples, Proposition 2 (`resultant_eval_eq_zero_of_hasCurtainAt`, `pointCurtain_interaction`), Theorem 5 (`pointCurtain_exempt`), and Theorem 6 (`nonPointCurtain_cell_lifting`, `nonPointCurtain_cad_correctness`). |
| `Papers/arxiv_2302_05813/MultipleEC.lean` | Theorem 7 (`orderToLexLeast_on_sections_of_delineable`, `orderToLexLeast_on_sections`, `orderToLexLeast_sector_counterexample`) and Theorem 8 (`manyEC_brownMcCallum`, `manyEC_cad_lifting_step`). |
| `Papers/arxiv_2302_05813/Complexity.lean` | All 9 Table 1 `(m, d)`-property complexity bounds (`complexity_orig_*`, `complexity_singleEC_*`, `complexity_multiEC_*`) plus sharp bounds (`complexity_singleEC_sharp`, `complexity_multiEC_sharp`). |
| `Papers/arxiv_2302_05813/Examples.lean` | Worked Examples 1–7, Section 6 example (`example_sec6_dolzmann`), and unconditional non-degenerate joint-hypothesis non-vacuity witnesses for all main theorems. |

Upstream libraries reused directly:

- **`TauCeti`**: `TauCeti.IsCAD`, `TauCeti.LazardDelineation`, `TauCeti.SignInvariant`,
  `TauCeti.IsAnalyticSubmanifold`, `TauCeti.AnalyticOnSubmanifold`, `TauCeti.sectionSet`,
  `TauCeti.sectorSet`, `TauCeti.stackCells`, `MvPolynomial.lazardValuation`,
  `MvPolynomial.lazardExponent`, `MvPolynomial.lazardEval`,
  `Polynomial.nonempty_lazardDelineation_of_lazardValuation_eq`, and
  `TauCeti.Geometry.RealAlgebraic.Lazard.*`.
- **`CslibFrontier`**: `CslibFrontier.Logics.RealArithmetic.Basic` (`QuantifierFreeFormula`,
  `evalFormula`) for quantifier-free Tarski formulas in Definition 12 (equational constraints).
- **`Mathlib`**: `MvPolynomial`, `Polynomial.resultant`, `Polynomial.discr`, `Polynomial.content`,
  `Lex`, `Finsupp`, `AnalyticOnNhd`, and topology / algebra infrastructure.

## Formalized Results Inventory

All line references are to compiled `main.tex` (`arXiv:2302.05813`;
the `\JSCfalse` flag excludes the uncompiled `\ifJSC` blocks).

### Definitions, Hypothesis, and Algorithm

| Source Item (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2302_05813.*`) |
| :--- | :--- |
| Def 1 (`main.tex:244-248`) | `IsCurtain` |
| Def 2 (`main.tex:252-257`) | `HasCurtainAt` |
| Def 3 (`def:implicit_explicit`, `main.tex:262-267`) | `HasExplicitCurtain`, `HasImplicitCurtain`, `HasMixedCurtain` |
| Def 4 (`def:McC`, `main.tex:307-312`) | `mcCallumProj` |
| Def 5 (`def:PB`, `main.tex:320-326`) | `brownProj` |
| Def 6 (`main.tex:336-340`) | `Lex (Fin n →₀ ℕ)` (Mathlib canonical carrier) |
| Def 7 (`def:lexleast`, `main.tex:342-352`) | `lexLeastVal`, `IsLexLeastInvariant` |
| Def 8 (`def:residue`, `main.tex:385-388`) & Alg 1 / Remark (`main.tex:396-446`) | `lexLeastSemiVal`, `lazardResidue`, `lexLeastVal_snoc` |
| Def 9 (`eq:PL`, `main.tex:461-471`) | `lazardProj` |
| Def 10 (`main.tex:476-486`) | `IsLazardDelineable` (via `TauCeti.LazardDelineation`) |
| Hyp 1 (`Hyp-BMcC`, `main.tex:522-524`) | `NullificationTest` |
| Def 11 (`eq:ProjBM`, `main.tex:531-545`) | `brownMcCallumProjPoly`, `brownMcCallumProjPoints`, `IsSeparatedFromPoints` |
| Def 12 (`main.tex:553-560`) | `IsEquationalConstraint`, `IsExplicitEC`, `IsImplicitEC`, `IsSyntacticallyExplicitEC` |
| Def 13 (`def:modifiedBM`, `main.tex:597-603`) | `modifiedBMProjPoly`, `modifiedBMProjPoints` |
| Def 14 (`def:pointcurtain`, `main.tex:677-679`) | `HasPointCurtainAt`, `HasNonPointCurtainAt` |
| Def 15 (`def:curtain`, `main.tex:800-804`) | `IsMCurtain`, `isMCurtain_one_iff_isCurtain` |
| Def 16 (`def:hascurtain`, `main.tex:808-812`) | `HasMCurtainAt`, `hasMCurtainAt_one_iff_hasCurtainAt` |
| Def 17 (`def:MultipleEC_PL`, `main.tex:836-844`) | `multiECBMProjPoly`, `multiECBMProjPoints` |
| Def 18 (`main.tex:932-940`) | `combinedMaxDegree` |
| Def 19 (`def:md_poly`, `main.tex:943-945`) | `HasMDProperty` |

### Propositions, Theorems, and Table 1 Complexity Bounds

| Source Result (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2302_05813.*`) |
| :--- | :--- |
| Prop 1 (`prop:valuation`, `main.tex:376-382`) | `lexLeastVal_mul`, `min_lexLeastVal_le_add` |
| Thm 1 (`thm:projectiondelineable`, `main.tex:502-506`) | `brownMcCallum_analytic_delineable` |
| Thm 2 (`thm:signinvariant`, `main.tex:608-615`) | `signInvariant_on_lazardSections_of_resultant` |
| Thm 3 (`thm:BM_main_thm`, `main.tex:627-629`) | `brownMcCallum_main_lifting`, `brownMcCallum_main_sector_counterexample` |
| Thm 4 (`thm:FirstEC_BM`, `main.tex:652-659`) | `firstEC_brownMcCallum`, `firstEC_not_pairwise_disjoint_counterexample`, `firstEC_cases_not_exclusive_counterexample` |
| Prop 2 (`cor:pointcurtaininteraction`, `main.tex:736-738`) | `resultant_eval_eq_zero_of_hasCurtainAt`, `pointCurtain_interaction` |
| Thm 5 (`thm:point_curtain_exempt`, `main.tex:743-746`) | `pointCurtain_exempt` |
| Thm 6 (`thm:NonPoint`, `main.tex:780-782`) | `nonPointCurtain_cell_lifting`, `nonPointCurtain_cad_correctness` |
| Thm 7 (`thm:ordertolexl`, `main.tex:854-861`) | `orderToLexLeast_on_sections_of_delineable`, `orderToLexLeast_on_sections`, `orderToLexLeast_sector_counterexample` |
| Thm 8 (`thm:manyEC`, `main.tex:869-876`) | `manyEC_brownMcCallum`, `manyEC_cad_lifting_step` |
| Table 1, Original (`tbl:complexity_summary`, `main.tex:957-974`) | `complexity_orig_mcCallum`, `complexity_orig_lazard`, `complexity_orig_brownMcCallum` |
| Table 1, Single EC (`tbl:complexity_summary`, `main.tex:957-974`) | `complexity_singleEC_mcCallum`, `complexity_singleEC_lazard`, `complexity_singleEC_brownMcCallum`, `complexity_singleEC_sharp` |
| Table 1, Multiple EC (`tbl:complexity_summary`, `main.tex:957-974`) | `complexity_multiEC_mcCallum`, `complexity_multiEC_lazard`, `complexity_multiEC_brownMcCallum`, `complexity_multiEC_sharp` |

### Worked Examples & Non-Vacuity Witnesses

| Source Example (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2302_05813.*`) |
| :--- | :--- |
| Ex 1 (`eg:EC_IMC`, `main.tex:270-279`) | `example1_explicitCurtain`, `example1_implicitCurtain` |
| Ex 2 (`main.tex:361-367`) | `example2_univariate`, `example2_bivariate` |
| Ex 3 (`main.tex:371-373`) | `example3_variableOrder` |
| Ex 4 (`main.tex:449-451`) | `example4_lazardResidue` |
| Ex 5 (`eg:Point_nonpoint`, `main.tex:681-685`) | `example5_pointCurtains`, `example5_nonPointCurtain` |
| Ex 6 (`ex:nonpointcurtain`, `main.tex:694-701`) | `example6_nonpoint_resultants` |
| Ex 7 (`ex:pointcurtain`, `main.tex:704-711`) | `example7_point_resultants` |
| Sec 6 Example (`sec:Examples`, `main.tex:891-929`) | `example_sec6_dolzmann` |
| Joint Non-Vacuity Witnesses | `nonvacuity_theorems_1_2_3_4_6_7_8`, `nonvacuity_prop2_and_thm5`, `nonvacuity_table1_complexity` |

## Formalization Notes

During formalization of `arXiv:2302.05813`, a few statements required slight boundary refinements
relative to the literal wording in `main.tex`. In each case we
formalized a concrete compiling counterexample under all standing and local hypotheses of the
source statement, together with the repaired theorem and all downstream consequences:

1. **Theorem 3 (`thm:BM_main_thm`, `main.tex:627-629`, proof at `main.tex:642-649`)**:
   - The printed statement writes $P_{BM}^E(A, \Gamma)_{poly}$ in place of $P_{BM}(A, \Gamma)_{poly}$,
     whereas the proof uses the full projection $P_{BM}(A, \Gamma)_{poly}$ (and `main.tex:645`
     omits the square on $\mathrm{res}(f_i, f_j)$ in the discriminant product formula).
   - The statement asserts that every element of $A$ is lex-least invariant in every Lazard
     "section and sector" of every other element of $A$. On a sector of an *individual* member
     $f_1 \in A$, another member $f_2 \in A$ may still have a root inside that sector and thus
     fail to be lex-least invariant there. This is witnessed by
     `Papers.arxiv_2302_05813.brownMcCallum_main_sector_counterexample` using $f_1(x, y) = y$,
     $f_2(x, y) = y - 1$, and $S = \mathbb{R}$.
   - `Papers.arxiv_2302_05813.brownMcCallum_main_lifting` proves the sharp statement: every
     element of $A$ is lex-least invariant on every section and sector of the **joint** Lazard
     stack of $A$ over $S$, and on every **section** of each individual element of $A$.

2. **Theorem 4 (`thm:FirstEC_BM`, `main.tex:652-659`) and Theorem 8 (`thm:manyEC`,
   `main.tex:869-876`)**:
   - Distinct pairwise nonassociated irreducible factors in $E$ can still have *identical* Lazard
     sections over a lower-dimensional submanifold $S$ (for instance $f_1 = z - y$ and
     $f_2 = z + y$ over $S = \{(x, 0) \mid x \in \mathbb{R}\}$). Accordingly, "pairwise disjoint"
     is refined to "pairwise identical or disjoint", witnessed by
     `Papers.arxiv_2302_05813.firstEC_not_pairwise_disjoint_counterexample`.
   - Over a point cell $S = \{\alpha\}$, both alternatives (1) ("$f$ has a curtain on $S$") and
     (2) ("every $g \in A$ is sign-/lex-least-invariant on every Lazard section of $f$ over $S$")
     can hold simultaneously, because every section over a singleton cell is itself a singleton.
     Accordingly, "exactly one of (1) and (2)" is refined to "(1) or (2)", witnessed by
     `Papers.arxiv_2302_05813.firstEC_cases_not_exclusive_counterexample` using
     $f(x, y, z) = x(z - 1) + y(z - 2)$, $g(x, y, z) = z$, and $S = \{(0, 0)\}$.

3. **Theorem 7 (`thm:ordertolexl`, `main.tex:854-865`)**:
   - The statement writes "in each section and sector of $f$ over $S$", whereas $g$ can vanish
     inside a sector of $f$ even when $\mathrm{res}(f, g)$ is nonzero and lex-least invariant on
     $S$. This is witnessed by `Papers.arxiv_2302_05813.orderToLexLeast_sector_counterexample`
     using $f(x, y) = y$, $g(x, y) = y - 1$, and $S = \mathbb{R}$.
   - In addition, guaranteeing that $g$ itself is Lazard delineable on $S$ (used to obtain
     constancy of the semi-valuation $\nu'_x(g)$ and root multiplicities along sections of $f$)
     requires either that $g$ has no curtain at any point of $S$ or that $\mathrm{tc}(g)$ is
     lex-least invariant on $S$ (both supplied automatically by $\hat{P}_{BM}^E$ in Theorem 8).
     The formalization proves both the abstract delineability form
     (`Papers.arxiv_2302_05813.orderToLexLeast_on_sections_of_delineable`) and the explicit
     Brown–McCallum hypothesis form (`Papers.arxiv_2302_05813.orderToLexLeast_on_sections`).

4. **Minor typographical slips in `main.tex`**:
   - Definition 14 (`def:pointcurtain`, `main.tex:678`) prints $U \subset \mathbb{R}$ for the
     open neighborhood $U \subset \mathbb{R}^{n-1}$ of $\alpha \in \mathbb{R}^{n-1}$; formalized
     with $U \subseteq \mathbb{R}^n$ (`Fin n → ℝ`).
   - The Section 6 worked example (`main.tex:910`) prints $uz - vz$ in place of $ux - vz$ (the
     polynomial introduced at `main.tex:903` and used at `main.tex:912-915`); formalized with
     $ux - vz$ in `Papers.arxiv_2302_05813.example_sec6_dolzmann`.
