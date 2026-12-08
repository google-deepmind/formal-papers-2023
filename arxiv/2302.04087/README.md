# Büchi-like characterizations for Parikh-recognizable omega-languages (`arXiv:2302.04087`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Mario Grobler and Sebastian Siebertz, *"Büchi-like
characterizations for Parikh-recognizable omega-languages"* (`arXiv:2302.04087`). All
definitions, lemmas, propositions, theorems, corollaries, remarks, examples, and observations of
`main.tex` are proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s and zero megatheorem axioms, including
formalized counterexamples to the single-initial-state wording of Theorem 5.2 together with its
sharp multi-initial-state characterization (see [Formalization Notes](#formalization-notes)).

## Source & Attribution

- **Title**: *Büchi-like characterizations for Parikh-recognizable omega-languages*
- **Author(s)**: Mario Grobler, Sebastian Siebertz
- **Copyright**: Copyright © 2023 Mario Grobler, Sebastian Siebertz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.04087 (`arXiv:2302.04087v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Upstream Reuse

All declarations live in `namespace Papers.arxiv_2302_04087` and are re-exported by the barrel
module `Papers/arxiv_2302_04087/`. Rather than re-defining standard automata or formal-language
primitives, the formalization builds directly on `Cslib` and `Mathlib`:

- **Cslib carriers and theorems**: `Cslib.ωSequence` (`get`, `take`, `drop`, `extract`, `const`,
  `flatten`, `cumLen`), `Cslib.ωLanguage` (`omegaPow`, `hmul`, `ωLanguage.IsRegular`),
  `Cslib.Language.IsRegular` (DFA characterization `Cslib.Language.IsRegular.iff_dfa`),
  `Cslib.Automata.DA.FinAcc`, `Cslib.Automata.DA.Buchi` (`DA.buchi_eq_finAcc_omegaLim`),
  `Cslib.Automata.NA.Buchi`, and `Cslib.ωLanguage.Example.eventuallyZero_not_omegaLim`.
- **Mathlib carriers**: `AddSubmonoid.closure` and pointwise vector addition (`+ᵥ`) for linear and
  semi-linear sets over `Fin d → ℕ` and `Fin d → ℕ∞` (`ENat`), `Relation.ReflTransGen` and
  `Quotient` for digraph reachability and strongly connected components, and `Filter.atTop` for
  Büchi / limit-Parikh acceptance.

### Module Structure

| Module | Contents |
| :--- | :--- |
| `Defs.lean` | Semi-linear sets, PA / LPBA / SPBA / PPBA / RPA / RPBA, multi-initial-state SPBAs, GBA / GTBA, digraph condensation / leaf SCCs, structural predicates, and language classes |
| `BasicProps.lean` | Theorem 2.1 (Büchi), PA closure properties, `ω-Reg ⊆ 𝓛_RPBA`, and finite/infinite run pumping helpers |
| `Example3.lean` | Example 3.1 (all six interpretations of the two-state automaton `𝒜`) and Remark 3.2 (deterministic LPBA vs. DBA) |
| `Section3.lean` | Lemma 3.1, Remark 3.1, Lemma 3.2, Corollary 3.1, and Lemma 3.3 |
| `GbaSemilinear.lean` | GBA = BA, Lemma 4.1 (GTBA = BA), and Lemma 4.3 (`replaceInfSub` / `replaceInfEq` semi-linearity) |
| `LimitReach.lean` | Lemma 4.2, Corollary 4.1, Lemma 4.4, Lemma 4.5, and Theorem 4.1 (`𝓛_{PA, Reg}^ω = 𝓛_LPBA = 𝓛_RPBA`) |
| `IONormalize.lean` | Lemma 5.1 (IO-normalization `𝒜^IO`), Corollary 5.1, and Theorem 5.1 `(2) ⇒ (1)` |
| `StrongReset.lean` | Theorem 5.1 (`lpapa_characterization`) and the remark after Theorem 5.2 (`lpapa_characterization_uniqueLeafEntry`) |
| `LRegPAForward.lean` | Direction `(1) ⇒ (2)` of the sharp Theorem 5.2 characterization (`multiInit_of_isLRegPA`) |
| `LRegPA.lean` | Direction `(2) ⇒ (1)` (`buchiForm_of_multiInit`), sharp Theorem 5.2 (`lregpa_characterization`), and PA helpers |
| `LRegPACounterexamples.lean` | Pumping criterion `not_isLRegPA_of_an_bn_tail` and single-initial-state counterexamples to literal Theorem 5.2 |
| `Separations.lean` | Observation 6.1(1)–(3), Figure 2 strict inclusions / incomparabilities, and joint non-vacuity witnesses |

## Result Map

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2302_04087` |
| :--- | :--- |
| Theorem 2.1 [Büchi] (`thm:buechi`, `main.tex:231-235`) | `buechi_theorem`, `isLRegReg_iff_isRegular` |
| Lemma 3.1 (`lem:RPAregular`, `main.tex:293-303`) | `exists_omegaRegular_not_rpa` |
| Remark 3.1 (`remark:RPA`, `main.tex:304-307`) | `isLRPA_of_isCompleteLRPA`, `exists_rpa_not_completeRPA` |
| Example 3.1 (`ex`, `fig:ex`, `main.tex:355-385`) | `examplePA_language`, `examplePA_spbaLanguage`, `examplePA_ppbaLanguage`, `exampleLPBA_lpbaLanguage`, `examplePA_rpaLanguage`, `examplePA_rpbaLanguage` |
| Remark 3.2 (`main.tex:387-389`) | `exampleLPBA_isDeterministic`, `remark_det_lpba_not_dba` |
| Lemma 3.2 (`lem:RPARPBA`, `main.tex:394-416`) | `isLRPBA_of_isLRPA`, `rpa_ssubset_rpba` |
| Corollary 3.1 (`cor:LRPBAtoLPPBA`, `main.tex:419-422`) | `isLPPBA_of_isLRPBA` |
| Lemma 3.3 (`lem:LRPBAstrict`, `main.tex:425-435`) | `exists_ppba_not_rpba` |
| Theorem 4.1 (`thm:LimitEqualsReach`, `main.tex:440-446`) | `isLPAReg_iff_isLLPBA`, `isLPAReg_iff_isLRPBA`, `limit_equals_reach` |
| Lemma 4.1 (`lem:GTBA-BA`, `main.tex:456-475`) | `gtba_iff_omegaRegular` (via `isGBARecognizable_iff_isRegular`) |
| Lemma 4.2 (`main.tex:476-498`) | `isLLPBA_of_isLPAReg` |
| Corollary 4.1 (`main.tex:499-504`) | `isLRPBA_of_isLPAReg` |
| Lemma 4.3 (`lem:semi-linear-inf`, `main.tex:505-525`) | `isSemilinearSet_replaceInfSub`, `isSemilinearSet_replaceInfEq` |
| Lemma 4.4 (`main.tex:526-563`) | `isLPAReg_of_isLLPBA` |
| Lemma 4.5 (`main.tex:564-584`) | `isLPAReg_of_isLRPBA` |
| Theorem 5.1 (`thm:lpapa`, `main.tex:588-595`) | `lpapa_characterization` |
| Lemma 5.1 (`lem:AIO`, `main.tex:599-620`) | `exists_ioNormalized`, `spbaLanguage_of_ioNormalized` |
| Corollary 5.1 (`main.tex:666-668`) | `spbaLanguage_eq_iSup_singleton_of_hasLeafAccepting` |
| Theorem 5.2 (`thm:lregpa`, `main.tex:672-683`) | `lregpa_characterization` (sharp repair); `lregpa_literal_mpr_counterexample`, `lregpa_literal_mp_counterexample` |
| Remark after Theorem 5.2 (`main.tex:684`) | `lpapa_characterization_uniqueLeafEntry` |
| Observation 6.1(1) (`main.tex:772`) | `exists_rpa_not_lregpa` |
| Observation 6.1(2) (`main.tex:773`) | `isLPAPA_of_isLRegPA`, `exists_lpapa_not_lregpa` |
| Observation 6.1(3) (`main.tex:774`) | `isLRegPA_of_isLRegReg`, `isLRegPA_omegaPow_of_isParikhRecognizable`, `exists_lregpa_not_ppba_not_omegaRegular` |
| Figure 2 overview (`fig:overview`, `main.tex:720-767`) | `isLSPBA_of_isLPAPA`, `omegaRegular_ssubset_rpba`, `omegaRegular_ssubset_lregpa`, `lregpa_ssubset_lpapa`, `rpa_incomparable_omegaRegular`, `rpa_incomparable_lregpa`, `ppba_incomparable_lregpa` |
| Non-vacuity witnesses | `nonvacuous_hasLeafAccepting_hasUniqueLeafEntry`, `nonvacuous_multiInit_lregpa`, `nonvacuous_gba_gtba` |

## Formalization Notes

### Theorem 5.2 (`thm:lregpa`, `main.tex:672-683`, `arXiv:2302.04087`): Single-Initial-State Edge Cases and Multi-Initial-State Sharp Repair

In `main.tex:672-683`, Theorem 5.2 states that an $\omega$-language $L \subseteq \Sigma^\omega$
belongs to $\mathcal{L}_{\mathrm{Reg}, \mathrm{PA}}^\omega$ if and only if $L$ is recognized by an
SPBA $\mathcal{A}$ (defined with a single initial state $q_0$) satisfying:

- **(a)** (`HasUniqueLeafEntry`): at most one state $q$ per leaf SCC of $C(\mathcal{A})$ has
  incoming transitions from outside the leaf, this state $q$ is the only accepting state in the leaf,
  and there are no accepting states in non-leaf SCCs; and
- **(b)** (`HasLeafOnlyNonzeroVec`): only transitions connecting two states in the same leaf SCC
  carry a non-zero vector.

Under the literal single-initial-state definition, both directions of the equivalence fail at the
boundary case where the initial state $q_0$ lies in a leaf SCC:

1. **Direction `(2) ⇒ (1)` fails when `q₀` lies in a leaf SCC without being accepting**
   (witnessed by `Papers.arxiv_2302_04087.lregpa_literal_mpr_counterexample`, proved under
   standard Lean axioms): a 3-state single-SCC SPBA over `Fin 4` with `init = 0`, `accept = {2}`,
   and transitions accumulating `(1, 0)` on `0`, `(0, 1)` on `1`, `(0, 0)` to state `2` on `2`,
   `(1, 1)` self-loop on `2` on `2`, and `(0, 0)` reset from `2` back to `0` on `3` satisfies both
   `HasUniqueLeafEntry` (vacuously on inter-SCC edges since there is only one SCC) and
   `HasLeafOnlyNonzeroVec`, yet its `3`-free words are precisely $\{0^n 1^n 2^\omega \mid n \ge 1\}$
   because non-zero transitions inside the leaf can be traversed *before* the first visit to the
   accepting state `2`. By `not_isLRegPA_of_an_bn_tail`, its recognized $\omega$-language is not in
   $\mathcal{L}_{\mathrm{Reg}, \mathrm{PA}}^\omega$.
2. **Direction `(1) ⇒ (2)` fails for unions of two $\omega$-powers without non-empty prefixes**
   (witnessed by `Papers.arxiv_2302_04087.lregpa_literal_mp_counterexample`, proved under
   standard Lean axioms): consider
   $L = (\{0^n 1^n \mid n \ge 1\} \cup \{2\})^\omega \cup \{3\}^\omega \in \mathcal{L}_{\mathrm{Reg}, \mathrm{PA}}^\omega$.
   Suppose a single-initial-state SPBA $\mathcal{A}$ satisfies `(a)` and `(b)` and recognizes $L$.
   - If `A.init` lies in a leaf SCC, then both $2^\omega$ and $3^\omega$ have accepting runs
     visiting the unique accepting state $f$ of that leaf SCC; splicing the prefix of the $2^\omega$
     run up to $f$ with the suffix of the $3^\omega$ run from $f$ produces an accepting run on a
     word of the form $2^k 3^\omega \notin L$.
   - If `A.init` lies in a non-leaf SCC, then every accepting run traverses at least one symbol
     before entering any leaf SCC, so `buchiForm_of_multiInit` yields a decomposition
     $L = \bigcup_i U_i V_i^\omega$ with $\varepsilon \notin U_i$ for every $i$. Analyzing
     $w = 0^K 1^K 2^\omega \in L$ (with $K$ above the sum of DFA state counts for $U_i$) shows
     every split $w = u v_0 v_1 \dots$ with $|u| \ge 1$ yields a pumped or periodic word outside $L$.

**Sharp repair (`Papers.arxiv_2302_04087.lregpa_characterization`):** Allowing a finite set of
initial states (`MultiInitParikhAutomaton`) and strengthening condition `(a)` so that every initial
state lying in a leaf SCC must also be accepting (`HasUniqueLeafEntryOrInit`, while keeping
`HasLeafOnlyNonzeroVec` unchanged) restores the exact equivalence with
$\mathcal{L}_{\mathrm{Reg}, \mathrm{PA}}^\omega$ over every finite inhabited alphabet. Non-vacuity
of the repaired automaton class is witnessed by `Papers.arxiv_2302_04087.nonvacuous_multiInit_lregpa`.
