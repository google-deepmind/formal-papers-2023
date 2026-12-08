# Semiring Identities in the Semigroup $B_0$ (`arXiv:2305.17466`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Overview

This directory contains a Lean 4 formalization of Vyacheslav Yu. Shaprynskiǐ, *"Semiring identities in the semigroup $B_0$"* (`arXiv:2305.17466`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

The paper studies the 4-element flat additively idempotent semiring $B_0 = \{e_{11}, e_{12}, e_{22}, 0\}$ obtained from the 5-element Brandt inverse semigroup $B_2$ by removing $e_{21}$ and equipping the remaining elements with flat meet addition ($x + y = x$ if $x = y$, and $0$ otherwise), together with the finite system $\Sigma$ of semiring identities introduced in Section 1.

**Summary of formalization outcome**: All sound definitions, Lemmas 1–4, Lemma 6(1)–(2), Lemma 6(3) Case 1 (on rare letters), Lemma 7, and Theorem 1 soundness are proved unconditionally, while the repaired Lemma 5 (adding the missing non-degeneracy hypothesis `¬ IsDegenerate p`, alongside the degenerate counterexample `lemma5_counterexample_degenerate`) and the chain-poset special cases of Lemma 6(3) and Theorem 1 completeness are proved under their respective hypotheses. However, the unrestricted claims of **Lemma 6(3)** (Section 2, `main.tex:257–265`) and **Theorem 1** (Section 1, `main.tex:91–109`) in `arXiv:2305.17466` are **false as stated**: the 3-variable identity $x + t y^2 + x y^2 \approx x + t y^2$ holds in $B_0$ yet fails in a 4-element additively idempotent semiring `CounterexampleSemiring` that satisfies every identity in $\Sigma$. Both unrestricted claims are formally refuted under standard Lean axioms in `Papers/arxiv-2305.17466/Counterexample.lean` (see `## Formalization Notes`).

## Scope & Mathematical Notes

- **Verified unconditionally under standard Lean axioms**:
  - Construction of $B_2$, $B_0$, the flat `AddIdempSemiring` structure on $B_0$, the isomorphism $B_0 \cong B_2 \setminus \{e_{12}\}$ (`BrandtB0.lean`), the multiplicative isomorphism `BrandtB2 ≃* Semigroup.BrandtSemigroup Unit (Fin 2)`, and uniqueness of the two 4-element subsemirings $B_2 \setminus \{e_{21}\}$ and $B_2 \setminus \{e_{12}\}$ of $B_2$ (`Counterexample.lean`).
  - **Lemma 1** (`satisfies_sigmaFinEquations_brandtB0`): $B_0$ satisfies every identity in $\Sigma$.
  - **Lemma 2** (`precedes_trans`, `precedes_antisymm_of_isRare`, `instPartialOrderRarePoset`): $\xrightarrow{\mathbf{p}}$ is a quasiorder on $c(\mathbf{p})$ and restricts to a partial order on the set $R(\mathbf{p})$ of rare letters.
  - **Lemma 3** (`squaring_lemma`): letterwise squaring $\mathbf{w}_1 \mathbf{w}_2^{(2)} \mathbf{w}_3 \ge_\Sigma \mathbf{p}$ when $c(\mathbf{w}_2) \cap R(\mathbf{p}) = \varnothing$.
  - **Lemma 4** (`rareLetters_inter_vars_isMaxChain`): for non-degenerate $\mathbf{p}$ and $\mathbf{w} \ge_\Sigma \mathbf{p}$, $R(\mathbf{p}) \cap c(\mathbf{w})$ is a maximal chain in $(R(\mathbf{p}), \xrightarrow{\mathbf{p}}|_{R(\mathbf{p})})$.
  - **Lemma 5** (Case-1 repair): proved for non-degenerate $\mathbf{p}$ (`maxChain_inter_maxAntichain_nonempty`) alongside a counterexample for degenerate $\mathbf{p} = x_0^2$ (`lemma5_counterexample_degenerate`).
  - **Lemma 6(1)–(2)** (`varFinset_eq_of_satisfies_brandtB0`, `rareLetters_eq_of_satisfies_brandtB0`): if $B_0$ satisfies $\mathbf{p} \approx \mathbf{q}$, then $c(\mathbf{p}) = c(\mathbf{q})$ and $R(\mathbf{p}) = R(\mathbf{q})$.
  - **Lemma 6(3), Case 1** (`precedes_rare_of_satisfies_brandtB0`): $\xrightarrow{\mathbf{p}}$ and $\xrightarrow{\mathbf{q}}$ agree unconditionally on $R(\mathbf{p}) = R(\mathbf{q})$.
  - **Lemma 7** (`lemma7_derives_of_invariants`): if $c(\mathbf{p}) = c(\mathbf{q})$, $R(\mathbf{p}) = R(\mathbf{q})$, and ${\xrightarrow{\mathbf{p}}} = {\xrightarrow{\mathbf{q}}}$, then $\mathbf{p} \approx \mathbf{q}$ is derivable from `aiAxioms ∪ Σ`.
  - **Theorem 1 (soundness)** (`theorem1_soundness_brandtB0`): every identity in `aiAxioms ∪ Σ` holds in $B_0$.
  - **Sharp chain-poset boundary**: whenever $(R(\mathbf{p}), \xrightarrow{\mathbf{p}}|_{R(\mathbf{p})})$ is a chain, Lemma 6(3) (`precedes_eq_of_satisfies_brandtB0_of_isChain`) and Theorem 1 completeness (`theorem1_derives_of_satisfies_brandtB0_of_isChain`) hold; as soon as $R(\mathbf{p})$ contains a 2-element antichain, both fail (`lemma6_part3_disproof`, `theorem1_disproof_not_isBasisFor`).

## Source-to-Module Mapping

| Paper Section / Result | Source Location (`main.tex`) | Lean 4 Module | Key Declarations |
|:--- |:--- |:--- |:--- |
| Section 1–2: $B_2$, $B_0$, subsemiring isomorphism, system $\Sigma$, Lemma 1 | Lines 52–166 | `Papers/arxiv-2305.17466/BrandtB0.lean` | `BrandtB2`, `BrandtB0`, `brandtB0EquivDualSubstructure`, `sigmaFinEquations`, `satisfies_sigmaFinEquations_brandtB0` |
| Section 2: Syntactic calculus ${\approx_\Sigma}$, ${\le_\Sigma}$, squaring $\mathbf{w}^{(2)}$ | Lines 130–148, 168, 187 | `Papers/arxiv-2305.17466/SigmaCalculus.lean` | `baseAxioms`, `SigmaEq`, `SigmaLe`, `sqList`, `wordSq` |
| Section 2: $\xrightarrow{\mathbf{p}}$, $R(\mathbf{p})$, Lemmas 2, 3, 4 | Lines 168–240 | `Papers/arxiv-2305.17466/RareOrder.lean` | `Precedes`, `IsRare`, `rareLetters`, `RarePoset`, `instPartialOrderRarePoset`, `squaring_lemma`, `rareLetters_inter_vars_isMaxChain` |
| Section 2: Lemma 5 (chains & antichains in $R(\mathbf{p})$) | Lines 242–255 | `Papers/arxiv-2305.17466/PosetIntersection.lean` | `maxChain_inter_maxAntichain_nonempty`, `lemma5_counterexample_degenerate` |
| Section 2: Valuation $\mathrm{val}_{\mathbf{p},A}$, Lemma 6(1)–(2) | Lines 257–282 | `Papers/arxiv-2305.17466/AntichainVal.lean` | `antichainVal`, `realize_antichainVal_eq_e12`, `varFinset_eq_of_satisfies_brandtB0`, `rareLetters_eq_of_satisfies_brandtB0`, `lemma6_case2_val_counterexample` |
| Section 2: Degenerate & chain-poset precedence helpers | Lines 283–304 | `Papers/arxiv-2305.17466/PrecedenceHelpers.lean` | `precedes_degenerate_iff`, `precedes_from_rare_of_not_rare_of_isChain`, `precedes_to_rare_of_not_rare_of_isChain` |
| Section 2: Rare-letter poset & rare-letter precedence invariance (Lemma 6(3), Case 1) | Lines 284–297 | `Papers/arxiv-2305.17466/RarePosetInvariance.lean` | `isChain_rarePoset_of_satisfies_brandtB0`, `precedes_rare_of_satisfies_brandtB0` |
| Section 2: Lemma 6(3) (chain rare-letter poset special case) | Lines 257–331 | `Papers/arxiv-2305.17466/PrecedenceInvariance.lean` | `precedes_eq_of_satisfies_brandtB0_of_isChain`, `lemma6_invariants_of_satisfies_brandtB0_of_isChain` |
| Section 1–2: Lemma 7, Theorem 1 soundness & chain-poset completeness | Lines 91–109, 333–353 | `Papers/arxiv-2305.17466/FiniteBasis.lean` | `lemma7_derives_of_invariants`, `theorem1_soundness_brandtB0`, `theorem1_derives_of_satisfies_brandtB0_of_isChain` |
| Section 1–2: $B_2$ Brandt bridge & 4-element subsemirings; Case-2 disproofs of Lemma 6(3) & Theorem 1 | Lines 84, 91–109, 257–265, 299–303 | `Papers/arxiv-2305.17466/Counterexample.lean` | `brandtB2MulEquivBrandtSemigroup`, `brandtB2_four_element_substructures`, `CounterexampleSemiring`, `lemma6_part3_disproof`, `theorem1_disproof_not_derives`, `theorem1_disproof_not_isBasisFor`, `theorem1_disproof_model_separating`, `theorem1_standing_hypotheses_nonvacuous` |

## Formalization Notes

The notes below record mathematical discrepancies identified in the compiled LaTeX source `main.tex` (`arXiv:2305.17466`, Vyacheslav Yu. Shaprynskiǐ, *Semiring identities in the semigroup $B_0$*), along with compiling Lean 4 counterexamples, disproofs, and amended statements under standard Lean axioms.

---

### 1. Degenerate Polynomials in Lemma 5 (Section 2, `main.tex:242–255`)

- **Source location**: `main.tex`, Section 2, Lemma 5 (lines 242–255, `arXiv:2305.17466`).
- **Statement in source**: *"In the ordered set $(R(\mathbf{p}),{\stackrel{\mathbf{p}}{\rightarrow}}|_{R(\mathbf{p})})$, each maximal chain has non-empty intersection with each maximal antichain."*
- **Note**: Unlike Lemma 4 (Section 2, line 206), Lemma 5 omits the hypothesis that $\mathbf{p}$ is non-degenerate ($R(\mathbf{p}) \neq \varnothing$). When $\mathbf{p}$ is degenerate (for instance, $\mathbf{p} = x_0^2$, so $R(\mathbf{p}) = \varnothing$), the empty set $\varnothing \subseteq R(\mathbf{p})$ is both the unique maximal chain and the unique maximal antichain in $(R(\mathbf{p}), \xrightarrow{\mathbf{p}}|_{R(\mathbf{p})})$, and $\varnothing \cap \varnothing = \varnothing$.
- **Lean counterexample**: `Papers.arxiv_2305_17466.lemma5_counterexample_degenerate` in `Papers/arxiv-2305.17466/PosetIntersection.lean`.
- **Repaired statement**: Assuming `¬ IsDegenerate p` (i.e., $R(\mathbf{p}) \neq \varnothing$), every maximal chain and every maximal antichain in `RarePoset p` have nonempty intersection (`Papers.arxiv_2305_17466.maxChain_inter_maxAntichain_nonempty` in `Papers/arxiv-2305.17466/PosetIntersection.lean`).

---

### 2. Unrestricted Lemma 6(3) (Section 2, `main.tex:257–265`, Case 2 lines 299–303)

- **Source location**: `main.tex`, Section 2, Lemma 6(3) (line 263, and Case 2 of its proof, lines 299–303, `arXiv:2305.17466`).
- **Statement in source**: *"If $B_0$ satisfies an identity $\mathbf{p} \approx \mathbf{q}$ then ... 3) the relations $\stackrel{\mathbf{p}}{\rightarrow}$ and $\stackrel{\mathbf{q}}{\rightarrow}$ coincide."*
- **Proof discrepancy (Case 2, lines 299–303)**: Case 2 assumes $x \notin R(\mathbf{p})$ and $y \in R(\mathbf{p})$ (stating *"it is sufficient to consider the latter one"*), defines $I = \{z \in R(\mathbf{q}) \mid x \not\xrightarrow{\mathbf{q}} z\} \cup \{x\}$, lets $M$ be the maximal elements of $I$, and asserts that $M$ is a maximal antichain in $R(\mathbf{q})$ with $\mathrm{val}_{\mathbf{q}, M}(\mathbf{q}) = e_{12}$ and $y \in I$. Because $x \notin R(\mathbf{q})$, $M$ need not lie in $R(\mathbf{q})$ and $\mathrm{val}_{\mathbf{q}, M}(\mathbf{q})$ can equal $0$ (witnessed on $\mathbf{q} = y x^2 c + y c$ by `Papers.arxiv_2305_17466.lemma6_case2_val_counterexample` in `AntichainVal.lean`). Swapping to $x \in R(\mathbf{q}), y \notin R(\mathbf{q})$ repairs $M \subseteq R(\mathbf{q})$ but loses $y \in I$, and indeed the literal statement of Lemma 6(3) admits a counterexample when $R(\mathbf{p})$ is not a chain.
- **Counterexample to unrestricted Lemma 6(3)**: Consider the non-degenerate 3-variable polynomials $\mathbf{p} = x + t y^2 + x y^2$ and $\mathbf{q} = x + t y^2$ (`counterexampleP`, `counterexampleQ`). Every valuation into $B_0$ satisfies $\mathbf{p} \approx \mathbf{q}$ (`satisfies_counterexample_brandtB0`), both polynomials satisfy $c(\mathbf{p}) = c(\mathbf{q}) = \{x, t, y\}$ and $R(\mathbf{p}) = R(\mathbf{q}) = \{x, t\}$ (a 2-element antichain), and $x \xrightarrow{\mathbf{p}} y$ holds because $x y^2$ is a summand of $\mathbf{p}$. Yet $x \not\xrightarrow{\mathbf{q}} y$: the 4-element ai-semiring `Papers.arxiv_2305_17466.CounterexampleSemiring` (described in §3 below) satisfies `aiAxioms ∪ Σ`, and under $x \mapsto b, t \mapsto a, y \mapsto e$ we have $\mathbf{q} \mapsto b$ while every word of length $\ge 2$ containing $x$ evaluates to $0$.
- **Lean negation**: `Papers.arxiv_2305_17466.lemma6_part3_disproof` (with standing-hypothesis non-vacuity witness `Papers.arxiv_2305_17466.theorem1_standing_hypotheses_nonvacuous`) in `Papers/arxiv-2305.17466/Counterexample.lean`.
- **Downstream impact**: The only dependent claim in `main.tex` is Theorem 1 (Section 1, `main.tex:91–109`), which is itself directly negated in §3 below.
- **Sharp positive boundary**: Lemma 6(3) holds unconditionally on $R(\mathbf{p})$ (`precedes_rare_of_satisfies_brandtB0`) and on all letters whenever $(R(\mathbf{p}), \xrightarrow{\mathbf{p}}|_{R(\mathbf{p})})$ is a chain (`precedes_eq_of_satisfies_brandtB0_of_isChain`).

---

### 3. Theorem 1 (Section 1, `main.tex:91–109`)

- **Source location**: `main.tex`, Section 1, Theorem 1 (lines 91–109, `arXiv:2305.17466`).
- **Statement in source**: *"The semiring $B_0$ has the following basis of identities within the variety of all ai-semirings: (1)–(6) [$\Sigma$]."*
- **Counterexample model and identity**: Define the 4-element algebra `Papers.arxiv_2305_17466.CounterexampleSemiring` $= \{0, e, a, b\}$ with meet-semilattice addition determined by $0 < b < a$ and $0 < e$ ($e$ incomparable to $a, b$) and multiplication $e \cdot e = e$, $a \cdot e = a$, with all other products equal to $0$. Then `Papers.arxiv_2305_17466.CounterexampleSemiring` is an additively idempotent semiring satisfying every identity in $\Sigma$ (`satisfies_baseAxioms_counterexampleSemiring`). Under $x \mapsto b, t \mapsto a, y \mapsto e$, the $B_0$-identity $\mathbf{p} \approx \mathbf{q}$ ($\mathbf{p} = x + t y^2 + x y^2$, $\mathbf{q} = x + t y^2$) evaluates to $\mathbf{p} \mapsto 0 \neq b \mapsto \mathbf{q}$. Consequently, $\mathbf{p} \approx \mathbf{q}$ is not derivable from `aiAxioms ∪ Σ`, `baseAxioms` is not an equational basis for `finEqTheory addIdempSemiring BrandtB0`, and `Papers.arxiv_2305_17466.CounterexampleSemiring` separates `modelsFinEquations baseAxioms` from `AddIdempSemiring.variety BrandtB0`.
- **Lean negations**: The literal claim that $\Sigma$ (identities (1)–(6)) is a basis of identities for $B_0$ within the variety of all additively idempotent semirings is negated in `Papers.arxiv_2305_17466.theorem1_disproof_not_isBasisFor`, `Papers.arxiv_2305_17466.theorem1_disproof_not_derives`, and `Papers.arxiv_2305_17466.theorem1_disproof_model_separating`, with standing-hypothesis non-vacuity witness `Papers.arxiv_2305_17466.theorem1_standing_hypotheses_nonvacuous`, in `Papers/arxiv-2305.17466/Counterexample.lean`.
- **Downstream impact**: None (Theorem 1 is the final theorem of `main.tex`; every compiled lemma and theorem in `main.tex` is either proved or directly negated).
- **Positive scope**: Soundness (`theorem1_soundness_brandtB0`) holds unconditionally, and completeness (`theorem1_derives_of_satisfies_brandtB0_of_isChain`) holds for all $B_0$-identities whose rare-letter poset is a chain.

## Source & Attribution

- **Title**: *Semiring identities in the semigroup $B_0$*
- **Author**: Vyacheslav Yu. Shaprynskiǐ
- **Source**: [arXiv:2305.17466v1](https://arxiv.org/abs/2305.17466v1) (`arXiv:2305.17466v1`)
- **Copyright**: Copyright © 2023 Vyacheslav Yu. Shaprynskiǐ (retained under CC BY 4.0)
- **License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Provided without warranties as set forth in Section 5 of CC BY 4.0.
- **Modification Notice**: The Lean 4 files in `Papers/arxiv-2305.17466/` and `Papers/arxiv_2305_17466/`, together with `README.md`, constitute an AI-generated formalization adapted from `arXiv:2305.17466`.
- **Non-Endorsement**: No endorsement by the original author is implied.
