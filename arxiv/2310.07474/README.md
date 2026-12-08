# Central Nilpotency of Left Skew Braces and Solutions of the Yang–Baxter Equation (`arXiv:2310.07474`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

> Adolfo Ballester-Bolinches, Ramón Esteban-Romero, Maria Ferrara, Vicent Pérez-Calabuig, and
> Marco Trombetti,
> *Central nilpotency of left skew braces and solutions of the Yang–Baxter equation*,
> `arXiv:2310.07474`, Pacific Journal of Mathematics 335 (2025), no. 1,
> https://doi.org/10.2140/pjm.2025.335.1.

## Scope & Verification

All definitions, lemmas, propositions, theorems, corollaries, remarks, and worked examples from the
compiled LaTeX source (`main.tex`, `arXiv:2310.07474`) are
formalized in Lean 4 and proved unconditionally under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axiomatizations.

All paper-specific declarations live strictly inside `namespace Papers.arxiv_2310_07474` and are
built on the canonical `SkewLeftBrace` and `LeftBrace` carriers of `PaperLib.Algebra.SkewBrace`
(including the reusable bijective $1$-cocycle and trifactorized semidirect product construction in
`PaperLib.Algebra.SkewBrace.Cocycle`).

Several mathematical discrepancies and typographical slips in the compiled LaTeX source were
identified during formalization; each is documented collegially below under
[Formalization Notes](#formalization-notes) with a compiling counterexample (or ground-truth
computation) and a sharp repaired theorem.

## Module Map

Entrypoint: [`Papers/arxiv_2310_07474/`](Papers/arxiv_2310_07474/).

| Module | Paper Section | Key Formalized Results |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2310_07474/Defs.lean) | §2 Preliminaries | `fixSubbrace`, `center_eq_socle_inf_fix`, `idealCore`, maximality/minimality, `supStrongLeftIdeal`, finite generation, `derivedSeries`, `IsSolvable` |
| [`TransfiniteSeries.lean`](Papers/arxiv_2310_07474/TransfiniteSeries.lean) | §4 (intro) | `transfiniteUpperCentral`, `hypercenter`, `transfiniteLowerCentral`, `hypocenter`, `groupTransfiniteUpperCentral`, `IsTransfinitelyHypercentral` |
| [`GeneralizedNilpotency.lean`](Papers/arxiv_2310_07474/GeneralizedNilpotency.lean) | §4 (intro) | `IsCompleteChain`, `IsCSeries`, `IsZetaNilpotent`, `IsHypercentral`, `IsLocallyCentrallyNilpotent`, `IsChiefChain`, `IsAscendingChiefSeries`, `finitelySupportedPi` |
| [`Commutators.lean`](Papers/arxiv_2310_07474/Commutators.lean) | §3 Unifying commutators | Brace polynomials, absorbing polynomials, `polyCommutator`, `commLeftIdeal`, `idealCommutator_eq_polyCommutator` (coincidence of $\llbracket I, J \rrbracket^B$ and $[I, J]^B$) |
| [`ExampleBonatto.lean`](Papers/arxiv_2310_07474/ExampleBonatto.lean) | §3 Example (`SmallBrace(16, 73)`) | Trifactorization & cocycle table, `not_isIdeal_bonattoCommSubbrace`, `idealCommutator_bonattoI_eq_bonattoTwoB`, `exists_leftBrace_star_sup_addComm_lt_idealCommutator` |
| [`CentralNilpotency.lean`](Papers/arxiv_2310_07474/CentralNilpotency.lean) | §4 Central nilpotency | Proposition `prop:centre-commut` (finite/transfinite $c$-series, additive/multiplicative nilpotency & hypercentrality, derived series bound), Grün's lemma generalization, Theorem `countablenilp` (FG & countable detection) |
| [`LocalCentralNilpotency.lean`](Papers/arxiv_2310_07474/LocalCentralNilpotency.lean) | §4 Local central nilpotency | Theorem `locallnilp` (minimal ideals central of prime order, maximal subbraces ideals containing $\partial(B)$), Corollary `localezetanilp`, Remark $\mathbf{L}\mathfrak{Z} = \mathfrak{Z}$, Lemma `dontworry`, Corollary `cor:caract_nil-chieffact` |
| [`TorsionDefs.lean`](Papers/arxiv_2310_07474/TorsionDefs.lean) | §4.1 Torsion theory (defs) | Periodic elements, `elemOrder`, $\pi$-elements, `IsLocallyFinite`, `HasFiniteExponent`, `IsPiFree`, Sylow $p$-subbraces & subgroups, reusable central-commutator identities |
| [`Torsion.lean`](Papers/arxiv_2310_07474/Torsion.lean) | §4.1 Torsion theorem | FG centrally nilpotent braces have FG additive/multiplicative groups, `torsionIdeal`, 5-part `torsion_of_isLocallyCentrallyNilpotent` |
| [`TorsionSylow.lean`](Papers/arxiv_2310_07474/TorsionSylow.lean) | §4.1 Sylow, cyclic, $\pi$-free, Dixmier | Theorem `prop:car_sylideals` (`isLocallyCentrallyNilpotent_iff_sylowIdeals`), common cyclic generator `exists_common_cyclic_generator`, Theorem `moltobello` & torsion-free corollary, Theorem `dixmier` & exponent bound corollary |
| [`SerialSubbraces.lean`](Papers/arxiv_2310_07474/SerialSubbraces.lean) | §4.2 Serial subbraces | Serial, ascendant, descendant, and subideal subbraces; `idealClosureSeries`; basic stability lemma; Lemma `annihilatorascendant` (1)–(3); Remark `potenziare` |
| [`Index.lean`](Papers/arxiv_2310_07474/Index.lean) | §4.2 Subbrace index | `HasFiniteIndex`, `HasBraceIndex`, Lemma `basicpropertiesindex`, Lemma `ascendantindex`, Theorem `indexexists`, and finiteness of $B/C_B$ when $B/\zeta_2(B)$ is finite |
| [`Fitting.lean`](Papers/arxiv_2310_07474/Fitting.lean) | §5 $B$-central nilpotency & Fitting | `lowerBCentralSeries`, `upperBCentralSeries`, `IsBCentrallyNilpotent`, Lemma `lema:propietats_commut`, Theorem `teo:Fitting-brace`, `fittingIdeal`, Corollary `cor:noetherian_Fit`, Lemma `idealcentralizzato`, Theorem `teo:Fit_centralisers`, Theorem `prop:Fiting_autocent_soluble` (repaired) |
| [`Frattini.lean`](Papers/arxiv_2310_07474/Frattini.lean) | §5 Frattini ideal | `frattiniSubbrace`, Lemma `lemmax`, `frattiniIdeal`, Gaschütz-type Theorem `gaschutz`, `IsNonGenerator`, Frattini–non-generator coincidence for finite centrally nilpotent braces, and the order-6 Frattini counterexample (`frattiniOrder6_non_group_analogues`) |
| [`HypercentralIdeals.lean`](Papers/arxiv_2310_07474/HypercentralIdeals.lean) | §5 $B$-hypercentrality | `transfiniteUpperBCentral`, `IsBHypercentral`, `S₃`/`A₃` counterexample, Theorem `produhypercentral` (1) (exact ordinal bound $\beta\alpha + \max(\alpha,\beta)$), ascending chief series theorem, FG hypercentral extension theorem, local detection theorem |
| [`LocalBNilpotency.lean`](Papers/arxiv_2310_07474/LocalBNilpotency.lean) | §5 $\zeta_B$-radical & Hirsch–Plotkin | `IsZetaBNilpotent`, chief-step characterization, `zetaBRadical`, $D_\infty$ counterexample, self-centralization theorem, `IsLocallyBNilpotent`, Theorem `hirsch`, `hirschPlotkinRadical`, coincidence for locally finite braces |
| [`SubidealProducts.lean`](Papers/arxiv_2310_07474/SubidealProducts.lean) | §5 & §6 Bridges | Theorem `produhypercentral` (2)–(3) (exact bounds $(c+n)d+c$ and $(\gamma+\mu)\delta+\gamma$) and `IsSubideal` bridges for Examples C and D |
| [`ExampleA.lean`](Papers/arxiv_2310_07474/ExampleA.lean) | §6 Example A (`SmallBrace(32, 14649)`) | Trifactorization, 32-entry cocycle table, subbraces $S, T, U$ witnessing non-existence of the idealiser, and counterexample to $C_B(F) = \zeta(F)$ |
| [`ExampleB.lean`](Papers/arxiv_2310_07474/ExampleB.lean) | §6 Example B (`SmallBrace(32, 23060)`) | Trifactorization, cocycle table, unique order-8 minimal ideal $J$, three order-16 centrally nilpotent ideals with non-nilpotent sum, and counterexample `IsCentrallyNilpotent I₁ ∧ ¬ IsBCentrallyNilpotent I₁` |
| [`ExampleC.lean`](Papers/arxiv_2310_07474/ExampleC.lean) | §6 Example C (`SmallBrace(24, 57)`) | Trifactorization on $C_2 \times C_{12}$ and $\mathrm{Dih}_{24}$, unique order-12 ideal $I$, abelian subideal $\mathrm{Soc}(I)$ of order 6 not contained in any centrally nilpotent ideal |
| [`ExampleD.lean`](Papers/arxiv_2310_07474/ExampleD.lean) | §6 Example D (`SmallBrace(32, 24003)`) | Trifactorization on $C_4 \times C_2^3$ and $[C_2 \times Q_8]C_2$, complete classification of all 20 subbraces and left ideals, true ideal-in chains showing every subbrace is subideal, and non-solvability |

## Formalization Notes

Compiled source audited: `main.tex` (`arXiv:2310.07474`, Pacific
Journal of Mathematics 335 (2025), no. 1). Each minor discrepancy below is accompanied by a
compiling Lean 4 counterexample (or ground-truth computation) under standard Lean axioms and a
sharp repaired statement.

1. **Example `\ref{ExampleBonatto}` (`main.tex:343`, `main.tex:371`)**: Line 343 prints the
   relation $a^{-1} c a = c$ in $(C, \cdot)$, and line 371 concludes $I \ast I \subsetneq [I, I]^B
   = I$. Under the action and trifactorization subgroup $D = \langle xa, yb, xyc \rangle$ of
   `SmallBrace(16, 73)` (Table `\ref{tab-ex_commut-noestrella}`), $(C, \cdot)$ satisfies
   $a^{-1} c a = c^{-1}$ (`Papers.arxiv_2310_07474.bonattoC_relations`,
   `Papers.arxiv_2310_07474.bonattoA_inv_mul_c_mul_a_ne_c`,
   `Papers.arxiv_2310_07474.bonatto_conj_c_ne_self_of_cocycle`), and for $I = \langle 2x, y
   \rangle_+$ of order $8$, the ideal commutator is $[I, I]^B = \langle 2x, 2y \rangle_+ = 2B$ of
   order $4 < 8$ (`Papers.arxiv_2310_07474.idealCommutator_bonattoI_eq_bonattoTwoB`,
   `Papers.arxiv_2310_07474.idealCommutator_bonattoI_lt_bonattoI`). The intended negative answer
   to Problem `\ref{quest:commutadors}` (2) holds since $|I \ast I| = 2 < 4 = |[I, I]^B|$
   (`Papers.arxiv_2310_07474.bonattoCommSubbrace_lt_idealCommutator`,
   `Papers.arxiv_2310_07474.exists_leftBrace_star_sup_addComm_lt_idealCommutator`).
2. **Ideal closure series base term (`main.tex:688`, Section 4.2)**: Line 688 writes $C^{B, 0} :=
   C$ instead of $C^{B, 0} := B$ (which would leave $C^{B, \alpha} = C$ for all $\alpha$). Under
   the standard base term $C^{B, 0} := B$ (`Papers.arxiv_2310_07474.idealClosureSeries_zero`),
   the descendant and subideal characterizations hold as stated
   (`Papers.arxiv_2310_07474.isDescendant_iff_exists_idealClosureSeries`,
   `Papers.arxiv_2310_07474.isSubideal_iff_exists_idealClosureSeries_nat`).
3. **Definition `\ref{definitioncentralnilp}` (`main.tex:856-862`, Section 5)**: Line 857 writes
   $\zeta_n(I)^B = 0$ instead of $\zeta_n(I)^B = I$, line 861 writes "$B/I$-centrally nilpotent"
   instead of "$B/J$-centrally nilpotent", and lines 858–859 characterize $B$-central nilpotency
   via a finite chain of ideals of $I$ (rather than ideals of $B$). In `SmallBrace(32, 23060)`
   (Example `\ref{ex:nofitting}`), the order-$16$ ideal $I_1 = \langle 2a, c, d, e \rangle_+$ is
   centrally nilpotent as a brace yet not $B$-centrally nilpotent
   (`Papers.arxiv_2310_07474.isCentrallyNilpotent_exBI₁`,
   `Papers.arxiv_2310_07474.not_isBCentrallyNilpotent_exBI₁`,
   `Papers.arxiv_2310_07474.exists_leftBrace_ideal_isCentrallyNilpotent_not_isBCentrallyNilpotent`).
   The sharp characterizations using ideals of $B$ and $\zeta_n(I)^B = I$ are proved in
   `Papers.arxiv_2310_07474.isBCentrallyNilpotent_iff_upperBCentralSeries`,
   `Papers.arxiv_2310_07474.isBCentrallyNilpotent_iff_exists_idealChain`, and
   `Papers.arxiv_2310_07474.isBCentrallyNilpotent_iff_exists_centerChain`.
4. **Theorem `\ref{prop:Fiting_autocent_soluble}` (`main.tex:948`, `main.tex:953`, Section 5)**:
   For a soluble brace $B$ with $F = \mathrm{Fit}(B)$, lines 948 and 953 conclude $\mathrm{C}_B(F)
   = \zeta(F)$. While the first claim and $\mathrm{C}_B(F) \le F$ hold, $\zeta(F)$ need not be an
   ideal of $B$, so $\mathrm{C}_B(F)$ equals the $B$-ideal core $\zeta(F)_B$. In
   `SmallBrace(32, 14649)` (Example `\ref{ex:noidealiser}`), $B$ is a soluble left brace of order
   $32$ with $|\mathrm{Fit}(B)| = 16$, $|\zeta(\mathrm{Fit}(B))| = 4$, and
   $|\mathrm{C}_B(\mathrm{Fit}(B))| = 2$
   (`Papers.arxiv_2310_07474.centralizer_fittingIdeal_ne_center_exABrace`,
   `Papers.arxiv_2310_07474.not_isIdeal_center_fittingIdeal_exABrace`,
   `Papers.arxiv_2310_07474.exists_solvable_leftBrace_centralizer_fittingIdeal_ne_center`). The
   sharp repairs are proved in `Papers.arxiv_2310_07474.centralizer_fittingIdeal_le_of_isSolvable`
   and `Papers.arxiv_2310_07474.centralizer_fittingIdeal_eq_idealCore_center_of_isSolvable`.
5. **Definition of $B$-hypercentral ideal (`main.tex:1032-1034`, Section 5)**: Line 1033 uses the
   ambient center $\zeta(B/I_\alpha)$ instead of $\zeta(I/I_\alpha)$ (which is used in line 1038
   and in the proof of Theorem `\ref{produhypercentral}` at line 1063). In the trivial skew left
   brace over $S_3$, the alternating ideal $A_3$ is $B$-centrally nilpotent of class $1$, yet
   $\zeta(S_3) = 0$
   (`Papers.arxiv_2310_07474.erratum_bHypercentral_ambient_center_counterexample`). The repaired
   definition requiring $[I_{\alpha+1}, I]^B \le I_\alpha$ (equivalently
   $I_{\alpha+1}/I_\alpha \le \zeta(I/I_\alpha)$) is formalized as
   `Papers.arxiv_2310_07474.IsBHypercentralChain` and
   `Papers.arxiv_2310_07474.IsBHypercentral`.
6. **Chief-series characterization of the $\zeta_B$-radical (`main.tex:1134`, Section 5)**: Line
   1134 states that the largest ideal centralizing all quotients of a chief series is the
   $\zeta_B$-radical. For a single non-ascending chief chain this fails on the trivial skew left
   brace over $D_\infty = \mathbb{Z} \rtimes C_2$ with the chain $\{\bot, \top\} \cup
   \{2^n \mathbb{Z} \mid n \in \mathbb{N}\}$
   (`Papers.arxiv_2310_07474.erratum_zetaBRadical_single_chiefChain_counterexample`). The sharp
   repairs are proved in `Papers.arxiv_2310_07474.zetaBRadical_eq_iInf_factorCentralizer` (all
   chief factors),
   `Papers.arxiv_2310_07474.zetaBRadical_eq_iInf_factorCentralizer_of_isAscendingChiefSeries`
   (ascending chief series), and
   `Papers.arxiv_2310_07474.zetaBRadical_le_iInf_factorCentralizer_of_isChiefChain` (arbitrary
   chief chains).
7. **Worked-example action, tables, and subideal display (`main.tex`, Section 6)**: Minor
   typographical slips in Section 6 (all trifactorized brace constructions and headline conclusions
   remain valid):
   - Example A action (`main.tex:1200`): prints $\lambda_{m_1}(a_2) = \lambda_{m_2}(a_2) =
     a_1 + a_2 + a_3$, whereas the presentation of $C$ and Table `\ref{tb:noidealiser}` uniquely
     force $\lambda_{m_1}(a_2) = a_1 + a_2$ and $\lambda_{m_2}(a_2) = 3a_1 + a_2 + a_3$
     (`Papers.arxiv_2310_07474.exAAction_gens`).
   - Table `\ref{tab-exempleFitting}` (`main.tex:1296`, Example B): prints $\delta(g_5 g_2) =
     2a + c + d$; the trifactorization yields $2a + c + e$
     (`Papers.arxiv_2310_07474.exBCocycle_g5_mul_g2`).
   - Table `\ref{tb:triv_nosubnilid}` (`main.tex:1343`, Example C): prints $\delta(\sigma^5) =
     11b$; the trifactorization yields $a + 11b$
     (`Papers.arxiv_2310_07474.exCCocycle_sigma_pow_five`).
   - Table `\ref{tab:subid-nonilp}` (`main.tex:1376`, `1394`, `1399`, Example D): swaps $b + c$
     and $b + d$ at $\delta(e^2)$ and $\delta(e^7 fh)$, and duplicates key $e^6 h$ instead of
     $e^6 f$ at line 1394 (`Papers.arxiv_2310_07474.exDCocycle_errata_entries`).
   - Subideal display (`main.tex:1439-1444`, Example D): permutes the order-$8$ subbrace indices
     $S_{15}, S_{16}, S_{17}$ relative to lines 1431–1433; under the true containments
     $S_9, S_{10} \trianglelefteq S_{15}$, $S_8, S_{11}, S_{14} \trianglelefteq S_{16}$, and
     $S_{12}, S_{13} \trianglelefteq S_{17}$ (`Papers.arxiv_2310_07474.exDS_ideal_in_chains`),
     every subbrace of `SmallBrace(32, 24003)` is indeed a subideal
     (`Papers.arxiv_2310_07474.all_subbraces_isSubideal_exDBrace`).

## Building

```bash
lake build
```

## Source & Attribution

- **Title**: *Central nilpotency of left skew braces and solutions of the Yang–Baxter equation*
- **Author(s)**: Adolfo Ballester-Bolinches, Ramón Esteban-Romero, Maria Ferrara, Vicent Pérez-Calabuig, Marco Trombetti
- **Copyright**: Copyright © 2023–2025 Adolfo Ballester-Bolinches, Ramón Esteban-Romero, Maria Ferrara, Vicent Pérez-Calabuig, Marco Trombetti (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07474 (`arXiv:2310.07474v2`); DOI: https://doi.org/10.2140/pjm.2025.335.1; Pacific Journal of Mathematics 335 (2025), no. 1
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
