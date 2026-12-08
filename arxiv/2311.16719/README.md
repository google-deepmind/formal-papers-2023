# Proof-theoretic Semantics for the Logic of Bunched Implications (`arXiv:2311.16719v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the base-extension semantics (B-eS) for the Logic of Bunched Implications (BI), proving soundness and completeness of the sequential natural deduction calculus $\mathsf{NBI}$ under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The completeness proof in Section 5 of *Proof-theoretic Semantics for the Logic of Bunched Implications* (`arXiv:2311.16719v2`) constructs a natural base $\mathscr{N}$ in Figure 5 (`fig:baseN`, `manuscript.tex` lines 1816–1863 and line 1884) relative to the subformula set $\varXi$ of the target sequent $\varGamma \triangleright \varphi$. Under the literal rule schemas of `fig:baseN` and line 1884 (`paperNaturalBase` in [Errata.lean](Papers/arxiv_2311_16719/Errata.lean)), two statement discrepancies arise in Proposition (`prop:flat-connective`, lines 1944–1985) and the flat-equivalence lemma (`lem:flatequivalence`, lines 1987–2047).

### 1. Missing Ambient Context in `bot-elim` (`fig:baseN`, line 1856)

- **Source location (`arXiv:2311.16719v2`)**: `manuscript.tex`, Figure 5 (`fig:baseN`, line 1856), Proposition (`prop:flat-connective`, item 8, line 1962), and Lemma (`lem:flatequivalence`, lines 1987–2047, specifically line 2040).
- **Note**: In `fig:baseN` (line 1856), the rule $\bot_{\mathsf{E}}^{\flat}$ is stated without an ambient contextual bunch as
  $$(\Delta^{\flat} \triangleright \bot^{\flat}) \Longrightarrow (\Delta^{\flat} \triangleright \mathrm{p})$$
  rather than with an arbitrary contextual bunch $\mathrm{U}(\cdot)$. However, item 8 of `prop:flat-connective` asserts that for every $\mathscr{M} \supseteq \mathscr{N}$, $\mathrm{S} \in \mathbb{B}(\mathbb{A})$, and $\mathrm{U}(\cdot) \in \dot{\mathbb{B}}(\mathbb{A})$, if $\mathrm{S} \vdash_{\mathscr{M}} \bot^{\flat}$ then $\mathrm{U}(\mathrm{S}) \vdash_{\mathscr{M}} \mathrm{p}$. Taking $\varGamma = \bot \mathrel{\fatcomma} \bot$, $\varphi = \bot$ (so $\varXi = \{\bot\}$), $\mathrm{S} = \bot^{\flat}$, $\mathrm{U}(\cdot) = (\cdot) \mathrel{\fatcomma} \bot^{\flat}$, and $\mathrm{p} = \bot^{\flat}$, we have $\bot^{\flat} \vdash_{\mathscr{N}} \bot^{\flat}$ by `taut`, while $\bot^{\flat} \mathrel{\fatcomma} \bot^{\flat} \nvdash_{\mathscr{N}} \bot^{\flat}$ under the literal `fig:baseN` rules. Consequently, item 8 of `prop:flat-connective` and the `⊥` case of `lem:flatequivalence` do not hold for `paperNaturalBase`.
- **Lean counterexample**: In [Errata.lean](Papers/arxiv_2311_16719/Errata.lean), `ce1Base := paperNaturalBase {.bot} ce1Flat` over `ℕ` is shown sound for the `Set ℕ` interpretation mapping every atom to `{1}`, additive combination `;` to `∩`, and multiplicative combination `,` to `+`. Theorems `erratum_botElim_counterexample` and `erratum_botElim_flat_counterexample` prove that `BaseDerives ce1Base (.leaf 0) 0` holds whereas `BaseDerives ce1Base (.mcomma (.leaf 0) (.leaf 0)) 0` fails and `¬ (SupportsFormula ce1Base (.leaf 0) (.atom (ce1Flat .bot)) ↔ SupportsFormula ce1Base (.leaf 0) .bot)`.
- **Resolution in `naturalBase` ([Completeness.lean](Papers/arxiv_2311_16719/Completeness.lean))**: The `botE` schema of `naturalBase` uses the contextualized form $(\mathrm{S} \triangleright \bot^{\flat}) \Longrightarrow (\mathrm{U}(\mathrm{S}) \triangleright \mathrm{p})$ (`NaturalRule.botE`). Soundness of this schema under the inverse translation $(\cdot)^{\natural}$ (`nbiProves_map_nat_of_baseDerives`) is proved in [NBI.lean](Papers/arxiv_2311_16719/NBI.lean) via `NBIProves.botE_ctx` using `CtxBunch.residual`.

### 2. Restricting Rule Context Bunches in `fig:baseN` to $\mathbb{B}(\varXi)$ (line 1884)

- **Source location (`arXiv:2311.16719v2`)**: `manuscript.tex`, line 1884 (`fig:baseN` side condition restricting $\Delta, \Delta', \Lambda, \Lambda' \in \mathbb{B}(\varXi)$) and Proposition (`prop:flat-connective`, items 1 and 2, lines 1948–1950).
- **Note**: `prop:flat-connective` quantifies over arbitrary extensions $\mathscr{M} \supseteq \mathscr{N}$, arbitrary $\mathscr{X} \supseteq \mathscr{M}$, arbitrary bunches $\mathrm{S} \in \mathbb{B}(\mathbb{A})$, and arbitrary contextual bunches $\mathrm{U}(\cdot) \in \dot{\mathbb{B}}(\mathbb{A})$. When $\mathscr{M}$ or $\mathscr{X}$ introduces atomic rules containing atoms $\mathrm{r}, \mathrm{q} \notin \varXi^{\flat}$, instances of elimination and introduction rules in `fig:baseN` whose contexts $\Delta, \Lambda$ are restricted to $\mathbb{B}(\varXi)$ cannot match bunches or contexts mentioning $\mathrm{r}$ or $\mathrm{q}$:
  - For item 1 (`mand-elim`), taking $\varXi = \{\mathrm{p}_0, \mathrm{p}_1, \mathrm{p}_0 \ast \mathrm{p}_1\}$ and extending $\mathscr{N}$ by $\Longrightarrow (((\mathrm{p}_0 \mathrel{\fatcomma} \mathrm{p}_1) \mathrel{\fatcomma} \mathrm{r}) \triangleright \mathrm{q})$ yields $((\mathrm{p}_0 \mathrel{\fatcomma} \mathrm{p}_1) \mathrel{\fatcomma} \mathrm{r}) \vdash_{\mathscr{X}} \mathrm{q}$, yet $((\mathrm{p}_0 \ast \mathrm{p}_1)^{\flat} \mathrel{\fatcomma} \mathrm{r}) \nvdash_{\mathscr{X}} \mathrm{q}$.
  - For item 2 (right-to-left `wand-intro`), taking $\varXi = \{\mathrm{p}_0, \mathrm{p}_1, \mathrm{p}_0 \wand \mathrm{p}_1\}$ and extending $\mathscr{N}$ by $\Longrightarrow (\mathrm{r} \mathrel{\fatcomma} \mathrm{p}_0 \triangleright \mathrm{p}_1)$ yields $\mathrm{r} \mathrel{\fatcomma} \mathrm{p}_0 \vdash_{\mathscr{M}} \mathrm{p}_1$, yet $\mathrm{r} \nvdash_{\mathscr{M}} (\mathrm{p}_0 \wand \mathrm{p}_1)^{\flat}$.
- **Lean counterexamples**: In [Errata.lean](Papers/arxiv_2311_16719/Errata.lean), `erratum_mand_counterexample` verifies the `mand-elim` failure over `ce2Xi` via a `Set (ℕ × ℕ × ℕ × ℕ)` valuation (`ce2_sound`), and `erratum_wand_counterexample` verifies the `wand-intro` failure over `ce3Xi` via a `Set (ℕ × ℕ × ℕ)` valuation (`ce3_sound`).
- **Resolution in `naturalBase` ([Completeness.lean](Papers/arxiv_2311_16719/Completeness.lean))**: The rule schemas in `NaturalRule` keep the logical formula parameters $\sigma, \tau$ in $\varXi$ while letting the atomic context bunches $\mathrm{S}, \mathrm{T} \in \mathbb{B}(\mathbb{A})$ and $\mathrm{U}(\cdot) \in \dot{\mathbb{B}}(\mathbb{A})$ range over all atoms in $\mathbb{A}$. All eight parts of `prop:flat-connective`, `lem:flatequivalence`, `lem:sharpening`, and `thm:BI-BeS-completeness` hold with this definition under standard Lean axioms.

## Source & Attribution

- **Title**: *Proof-theoretic Semantics for the Logic of Bunched Implications*
- **Author(s)**: Tao Gu, Alexander V. Gheorghiu, David J. Pym
- **Copyright**: Copyright © 2023 Tao Gu, Alexander V. Gheorghiu, David J. Pym (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.16719 (`arXiv:2311.16719v2`); Studia Logica 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Mathematical Overview

All formalizable definitions, examples, lemmas, propositions, and main theorems from Sections 2–5 of `arXiv:2311.16719v2` are formalized inside `namespace Papers.arxiv_2311_16719` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **BI Syntax and Sequential Calculus (`Bunch.lean`, `NBI.lean`)**: universe-polymorphic `BIFormula At`, `Bunch X`, one-hole contextual bunches `CtxBunch X` (with equivalence `toBunchOption` to single-hole bunches), coherent equivalence `≡`, hole alternation depth `holeDepth`, all 19 rules of $\mathsf{NBI}$ (`NBIProves`, written `Γ ▷ φ`), direct proof of cut admissibility (`NBIProves.cut`), and contextual bottom elimination (`NBIProves.botE_ctx`).
- **Base-Extension Semantics and Properties (`BaseSemantics.lean`, `Preliminary.lean`)**: finite-premise sequent-style atomic rules `AtRule At`, bases `Base At`, derivability in a base `BaseDerives`, bunch extension `BunchExt` (`⪰`), support relations (`SupportsFormula`, `SupportsBunch`, `SupportsCtx`), validity `Valid`, all monotonicity, support-identity, deep weakening/contraction, coherent-equivalence, and compositionality results, plus all worked Section 2–3 examples.
- **Access Control Example (`AccessControl.lean`)**: formalizes the *BunchedFlix* base and proves both the positive access judgments for films `a`, `b`, `c`, and `a ∧ c` as well as the negative separation judgments (`¬ (a * c)` for member Alice with 4 tokens, and `¬ b`, `¬ c` for non-members) via a resource-counting `Set (ℕ × ℕ)` valuation model.
- **Soundness (`Soundness.lean`)**: establishes all base and general contextual elimination lemmas and proves `soundness : Γ ▷ φ → Valid Γ φ`.
- **Completeness & Natural Base Clarification (`Completeness.lean`, `Errata.lean`)**: proves completeness `completeness : Valid Γ φ → Γ ▷ φ` over any `[Infinite At]` (formalizing the paper's standing denumerable-atoms assumption). Completeness uses the corrected natural base `naturalBase`, in which `bot-elim` carries an ambient contextual bunch and the context bunches in the natural-base rules range over all atoms `At` rather than only `Ξ`; see `## Formalization Notes` and [Errata.lean](Papers/arxiv_2311_16719/Errata.lean) for compiling counterexamples against the literal statement of Figure 5 in `arXiv:2311.16719v2`.

## Module Summary

| File | Paper Sections | Key Declarations |
|:--- |:--- |:--- |
| [Bunch.lean](Papers/arxiv_2311_16719/Bunch.lean) | Section 2.1–2.2 | `BIFormula`, `Bunch`, `CtxBunch`, `toBunchOption`, `holeDepth`, `BunchEquiv` |
| [NBI.lean](Papers/arxiv_2311_16719/NBI.lean) | Section 2.1 | `Sequent`, `NBIProves`, `NBIProves.cut`, `NBIProves.botE_ctx` |
| [BaseSemantics.lean](Papers/arxiv_2311_16719/BaseSemantics.lean) | Section 3.1–3.2 | `AtSequent`, `AtRule`, `Base`, `BaseDerives`, `BunchExt`, `SupportsFormula`, `SupportsBunch`, `SupportsCtx`, `Valid` |
| [Preliminary.lean](Papers/arxiv_2311_16719/Preliminary.lean) | Section 3.3 | `supportsFormula_mono`, `valid_iff_supportsCtx_empty`, `supportsBunch_self`, `supportsFormula_contract_deep`, `supportsBunch_weaken_deep`, `supportsCtx_comp` |
| [AccessControl.lean](Papers/arxiv_2311_16719/AccessControl.lean) | Section 3.4 | `BunchedFlixAtom`, `bunchedFlixBase`, `alice_member_supports_a_and_c`, `alice_member_not_supports_a_mand_c` |
| [Soundness.lean](Papers/arxiv_2311_16719/Soundness.lean) | Section 4 | `supportsCtx_mtop_elim_base`..`supportsCtx_or_elim_base`, `supportsCtx_*_elim_general`, `soundness` |
| [Completeness.lean](Papers/arxiv_2311_16719/Completeness.lean) | Section 5 | `supportsCtx_map_atom_iff`, `exists_flat_nat`, `naturalBase`, `naturalBase_*_iff`, `supportsFormula_atom_flat_iff`, `nbiProves_map_nat_of_baseDerives`, `completeness` |
| [Errata.lean](Papers/arxiv_2311_16719/Errata.lean) | Section 5 (counterexamples) | `paperNaturalBase`, `erratum_botElim_counterexample`, `erratum_botElim_flat_counterexample`, `erratum_mand_counterexample`, `erratum_wand_counterexample` |
| [Papers/arxiv_2311_16719/](Papers/arxiv_2311_16719/) | Umbrella | Exports all eight paper modules |
