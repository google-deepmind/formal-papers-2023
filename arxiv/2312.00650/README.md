# Categories of impartial rulegraphs and gamegraphs (`arXiv:2312.00650v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Bojan Bašić, Paul Ellis, Dana C. Ernst, Danijela Popović,
and Nándor Sieben, *Categories of impartial rulegraphs and gamegraphs*, `arXiv:2312.00650v2`
(December 1, 2023).

## Formalization Notes

The notes below record statement and proof discrepancies observed while formalizing
Bojan Bašić, Paul Ellis, Dana C. Ernst, Danijela Popović, and Nándor Sieben,
*Categories of impartial rulegraphs and gamegraphs* (`arXiv:2312.00650v2`,
`main.tex`).

### 1. Unilateral injectivity in the Schröder–Bernstein consequence for `GGph` (`Section 5`, line 1039)

- **Source location**: `main.tex`, Section 5 (*Categories*), line
  1039 (`arXiv:2312.00650v2`).
- **Source statement**: Immediately after proving that whenever $\alpha : \mathsf{G} \to \mathsf{H}$
  and $\beta : \mathsf{H} \to \mathsf{G}$ are option-preserving gamegraph maps both $\alpha$ and
  $\beta$ are source preserving (lines 1027–1029), line 1039 writes:
  *"The maps $\alpha$ and $\beta$ in the previous proposition must be surjective by
  Proposition~\ref{prop:sourceIffSurj}. Thus, if $\alpha$ or $\beta$ are also injective, then both
  are also isomorphisms."*
- **Note**: While the injective map ($\alpha$ or $\beta$) is bijective and therefore an
  isomorphism (establishing $\mathsf{G} \cong \mathsf{H}$ in $\mathbf{GGph}$ and $\mathbf{GGph_s}$,
  hence the Schröder–Bernstein property), the opposite map is guaranteed only to be surjective and
  source preserving—it need not be injective and therefore need not be an isomorphism.
- **Lean counterexample**: In [Categories.lean](Papers/arxiv_2312_00650/Categories.lean), `starOmega : GGph.{0}` models the
  infinite star gamegraph on `Option ℕ` with starting position `none` and moves `none → some n` for
  every `n : ℕ` (satisfying `IsRulegraph`, unique source `none`, and reachability). Taking
  `α := 𝟙 starOmega` and `β := starOmegaShift` (given on positions by `none ↦ none`,
  `some 0 ↦ some 0`, `some (n + 1) ↦ some n`), both `α` and `β` are option-preserving and
  source-preserving gamegraph morphisms, `α` is injective and an isomorphism, and `β` is surjective
  yet maps `some 0` and `some 1` to `some 0`, so `β` is neither injective nor an isomorphism
  (`line1039_counterexample`).
- **Formalization**: In [Categories.lean](Papers/arxiv_2312_00650/Categories.lean),
  `ggph_schroeder_bernstein_of_injective_left` and `ggph_schroeder_bernstein_of_injective_right`
  prove that whichever of $\alpha$ or $\beta$ is injective is an isomorphism and induces
  $\mathsf{G} \cong \mathsf{H}$ in both $\mathbf{GGph}$ and $\mathbf{GGph_s}$;
  `ggph_schroeder_bernstein_both` records that both $\alpha$ and $\beta$ are isomorphisms when both
  maps are injective.

### 2. Pointwise intersection in the complete-lattice proof for $\Con(\mathsf{R})$ (`Section 7`, lines 1717–1719)

- **Source location**: `main.tex`, Section 7 (*Minimum quotient*),
  proof of the proposition that $\Con(\mathsf{R})$ is a complete lattice under inclusion, lines
  1717–1719 (`arXiv:2312.00650v2`).
- **Source statement**: For $\mathcal{A} \subseteq \Con(\mathsf{R})$, lines 1717–1719 state:
  *"It is easy to see that the meet of $\mathcal{A}$ is $\bigwedge\mathcal{A}:=\bigcap\mathcal{A}$.
  Let $\mathcal{B}:=\{C\in\Con(\mathsf{R}) \mid \bigcup\mathcal{A}\subseteq C\}$. Note that
  $\mathcal{B}$ is not empty since it contains $\bowtie$. It is easy to see that the join of
  $\mathcal{A}$ is $\bigvee\mathcal{A}:=\bigwedge\mathcal{B}$."*
- **Note**: Unlike congruences in universal algebra, congruence compatibility on rulegraphs
  requires matching *images* of option sets ($p \mathrel{C} q \implies \pi_C(\Opt(p)) =
  \pi_C(\Opt(q))$), which is an existential condition rather than closure under operations.
  Consequently, the pointwise intersection of two rulegraph congruences need not satisfy congruence
  compatibility and need not belong to $\Con(\mathsf{R})$ (so defining $\bigwedge \mathcal{A}$ as
  $\bigcap \mathcal{A}$, and defining $\bigvee \mathcal{A}$ as $\bigwedge \mathcal{B}$ using that
  putative meet, does not hold as written). The proposition itself—that $\Con(\mathsf{R})$ forms
  a complete lattice under inclusion—remains true.
- **Lean counterexample**: In [CongruenceLattice.lean](Papers/arxiv_2312_00650/CongruenceLattice.lean),
  `erratum2Rulegraph` is a finite acyclic 6-position rulegraph on `Fin 6` with moves `0 → 2`,
  `0 → 3`, `1 → 4`, `1 → 5` (satisfying all standing rulegraph assumptions). The partitions
  `erratum2Con1` (`{0, 1}`, `{2, 4}`, `{3, 5}`) and `erratum2Con2` (`{0, 1}`, `{2, 5}`, `{3, 4}`)
  are both valid congruence relations on `erratum2Rulegraph` relating `0` and `1`, yet their
  pointwise intersection `fun x y ↦ erratum2Con1 x y ∧ erratum2Con2 x y` (with classes `{0, 1}`,
  `{2}`, `{3}`, `{4}`, `{5}`) fails option compatibility on `0` and `1`
  (`Quotient.mk s '' erratum2Rulegraph.opt 0 ≠ Quotient.mk s '' erratum2Rulegraph.opt 1`) and is
  not a congruence relation; their true meet in `Con erratum2Rulegraph` is
  `Con.diag erratum2Rulegraph` (`con_inf_not_inter_counterexample`).
- **Formalization**: In [CongruenceLattice.lean](Papers/arxiv_2312_00650/CongruenceLattice.lean), `instSupSetCon` and
  `Con.isLUB_sSup` construct arbitrary joins directly as the equivalence closure
  (`Relation.EqvGen`) of $\bigcup \mathcal{A}$ (proved compatible by `eqvGen_compat`), and
  `instCompleteLatticeCon` constructs the complete lattice structure via `completeLatticeOfSup`,
  with arbitrary meets characterized by `Con.sInf_eq_sSup` as the join of all congruences below
  every member of $\mathcal{A}$.

## Source & Attribution

- **Title**: *Categories of impartial rulegraphs and gamegraphs*
- **Author(s)**: Bojan Bašić, Paul Ellis, Dana C. Ernst, Danijela Popović, Nándor Sieben
- **Copyright**: Copyright © 2023 Bojan Bašić, Paul Ellis, Dana C. Ernst, Danijela Popović, Nándor Sieben (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.00650 (`arXiv:2312.00650v2`); arXiv math.CO (2023-12-01)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalizable definitions, propositions, lemmas, corollaries, and concrete examples from
Sections 2–8 of `arXiv:2312.00650v2` are formalized under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with no external axioms or `sorry` placeholders. All
paper-specific declarations are scoped inside `namespace Papers.arxiv_2312_00650`.

Scope boundaries and formalization notes:

- **Section 8.1 nonemptiness convention**: The formal birthday of a rulegraph is defined as the
  ordinal supremum `R.fbdRulegraph = ⨆ p, R.fbd p` (which equals `0` on the empty rulegraph).
  Accordingly, `SimpleRulegraphClass`, index sets `I_d`, rulegraph counts `x_d`, and the
  existence/extremality theorems (`exists_simple_rulegraph_card_fbd_iff`,
  `unique_simple_rulegraph_tetration`, `card_simple_rulegraph_succ_fbd`) make the paper's
  tacit `[Nonempty R]` assumption explicit (as reflected in `d + 1 ≤ m` and `I_0 = {(1, 0)}`).
- **Section 9 (Further questions)**: Section 9 consists of open research questions and is outside
  the theorem scope of this formalization.
- **Discrepancies documented in `## Formalization Notes`**: Two statement/proof discrepancies in Sections 5 and
  7 of `arXiv:2312.00650v2` are documented with compiling Lean counterexamples and proved repairs in
  `## Formalization Notes`.

## Module & Section Mapping

| Module | Paper Section(s) | Main Contents |
|:--- |:--- |:--- |
| [Papers/arxiv_2312_00650/](Papers/arxiv_2312_00650/) | Sections 2–8 | Umbrella export for `Papers.arxiv_2312_00650` |
| [Basic.lean](Papers/arxiv_2312_00650/Basic.lean) | Sections 2–3 | `IsRulegraph`, `IsSubposition`, `Rulegraph`, `IsGamegraph`, `Gamegraph`, `Outcome`, `outcomeOf`, `normalOutcome`, `misereOutcome`, `isGamegraph_of_finite_unique_source`, `fig1Rulegraph`, `Rulegraph.subgamegraph`, `IsRulegraphFor`, `Rulegraph.sigma`, `Rulegraph.nimNumber`, `Rulegraph.fbd`, `Rulegraph.sum`, `Gamegraph.sum`, `nimAdd`, `nimNumber_sum`, `nimGamegraph`, `nimLT` |
| [OptionPreserving.lean](Papers/arxiv_2312_00650/OptionPreserving.lean) | Section 4 | `IsOptionPreserving`, `IsSourcePreserving`, `isSourcePreserving_iff_surjective`, `fig7LeftMap`, `fig7RightMap`, `isOptionPreserving_implies_faithful_hom`, `fig9Map`, `Rulegraph.image`, `Gamegraph.image`, `IsValuation`, `valuationOf`, `eq_of_isOptionPreserving_of_isValuation`, `mouseMaze`, `mouseOutcome_not_valuation` |
| [Examples.lean](Papers/arxiv_2312_00650/Examples.lean) | Section 4 (Examples) | Multi-pile and `(3, 2)` NIM (`nimTupleToMultiset_isOptionPreserving`, `nim32Map_properties`), Wythoff `(1, 2)` (`wythoff12Map_properties`, `wythoff_sum_not_optionPreserving`), Grundy's game from `7` (`grundyFilterMap_isOptionPreserving`, `grundy7_morphisms_and_nimNumber`), and geodetic achievement on `Pₘ □ Pₙ` (`geodeticClosure_gridGraph_eq_univ_iff`, `geodeticMatrixMap_isOptionPreserving`, `fig6_geodetic_checks`) |
| [Categories.lean](Papers/arxiv_2312_00650/Categories.lean) | Section 5 | Categories `Gph`, `RGph`, `GGph`, `GGphS`, `Out`; functors `rgphToGph`, `ggphToRGph`, `ggphSToGGph`, `normalOutcomeFunctor`, `misereOutcomeFunctor`; `fig10Map`, `IsOptionPreserving.inv_isOptionPreserving`, isomorphism-closedness, `fig11R`/`fig11S`, `bidirectional_gamegraph_isSourcePreserving`, `ggph_schroeder_bernstein_of_injective_left`, `ggph_schroeder_bernstein_of_injective_right`, `line1039_counterexample` |
| [Quotients.lean](Papers/arxiv_2312_00650/Quotients.lean) | Section 6 | `Con`, `Con.diag`, `Con.nabla`, `nabla_isCongruence_iff`, `Con.ker`, `Rulegraph.quotient`, `opt_eq_of_unique_nontrivial_class`, `eq_of_isSubposition_of_con`, `Gamegraph.quotient`, `quotient_mk_optionPreserving`, `valuation_eq_of_con`, `firstIsoTheorem`, `gamegraphFirstIsoTheorem` |
| [MinimumQuotient.lean](Papers/arxiv_2312_00650/MinimumQuotient.lean) | Section 7 (part 1) | `Rulegraph.IsSimple`, `isSimple_iff_forall_injective`, `isSimple_iff_opt_injective`, `con_eq_of_isSimple_quotient`, `canonicalPSet`, `canonicalSet`, `Con.bowtie`, `Rulegraph.minimumQuotient`, `Gamegraph.minimumQuotient`, `existsUnique_con_isSimple_quotient`, `bowtie_iff_exists_con`, `zfSetGamegraph`, `minimumQuotient_iso_zfSetGamegraph`, `Gamegraph.sum_not_isSimple_of_nontrivial`, `Gamegraph.sum_isSimple_iff_subsingleton_or_subsingleton`, `fig12G`/`fig12S`, `nimLT_omega0_iso_sigma_minimumQuotient`, `figSlim0`..`figSlim4`, `figSlim_steps_and_minimumQuotient`, `star1PlusStar2_minimumQuotient_card`, `figIdentG`, `figIdent_canonicalSet_and_nim2`, `figSlim4Gamegraph_canonicalSet_and_not_nim` |
| [CongruenceLattice.lean](Papers/arxiv_2312_00650/CongruenceLattice.lean) | Section 7 (part 2) | `EmulationalEquiv`, `emulationalEquiv_iff_exists_cospan`, `emulationalEquiv_iff_minimumQuotient_iso`, `emulationalEquiv_equivalence`, `GamegraphEmulationalEquiv`, `gamegraphEmulationalEquiv_equivalence`, `fig16G`/`fig16H`/`fig16K`, `instCompleteLatticeCon`, `erratum2Rulegraph`, `con_inf_not_inter_counterexample`, `fourthIsoTheorem`, `fig17R`/`fig17_4thIso` |
| [Enumeration.lean](Papers/arxiv_2312_00650/Enumeration.lean) | Section 8.1 | `tetration` ($^n 2$), `card_vonNeumann_add_one`, `card_simpleGamegraph_fbd_le`, `SimpleRulegraphClass`, `Rulegraph.index`, `indexCount`, `indexSet`, `simpleRulegraphCount`, `mem_indexSet_succ_iff`, `indexCount_succ`, `simpleRulegraphCount_eq_sum_pred`, `simpleRulegraphCount_three` ($x_3 = 4125$), `simple_rigid`, `eq_of_subgamegraph_iso`, `MRulegraph`, `exists_simple_rulegraph_card_fbd_iff`, `unique_simple_rulegraph_tetration`, `isGamegraph_of_card_eq_fbd_add_one`, `card_simple_rulegraph_succ_fbd` |
| [EnumerationByPositions.lean](Papers/arxiv_2312_00650/EnumerationByPositions.lean) | Section 8.2 | `SimpleRulegraphSizeClass`, `eHat` ($\hat{e}_n$), `eHatS` ($\hat{e}_{n,s}$), `card_simpleGamegraphSizeClass_eq_eHatS_one`, `simpleRulegraphSizeClassEquivTransSet`, `eHat_eq_card_transitive_sets`, `eHatS_recurrence`, `eHatTable`, `eHatRec`, `eHatTotalRec`, `table_cvert_values`, `table_cvert_gamegraph_values` ($n = 1 \dots 9$) |

## Formalization Context

- **Section 5 unilateral Schröder–Bernstein statement** ([Categories.lean](Papers/arxiv_2312_00650/Categories.lean)): When
  mutual option-preserving gamegraph maps $\alpha : \mathsf{G} \to \mathsf{H}$ and
  $\beta : \mathsf{H} \to \mathsf{G}$ exist and at least one of them is injective, the injective
  map is an isomorphism (hence $\mathsf{G} \cong \mathsf{H}$), whereas the opposite map need not be
  injective (`line1039_counterexample`).
- **Section 7 congruence lattice meet construction** ([CongruenceLattice.lean](Papers/arxiv_2312_00650/CongruenceLattice.lean)):
  The pointwise intersection of two congruences on a rulegraph need not be a congruence
  (`con_inf_not_inter_counterexample`). The complete lattice `instCompleteLatticeCon` instead
  constructs arbitrary joins via equivalence closure of unions (`completeLatticeOfSup`),
  confirming the proposition that $\Con(\mathsf{R})$ is a complete lattice under inclusion.

See `## Formalization Notes` for full details and counterexamples.
