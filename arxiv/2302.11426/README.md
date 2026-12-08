# Mining Compact High Utility Sequential Patterns (`arXiv:2302.11426`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, pruning theorems, utility-list data structures,
exactness proofs for the CHUSP algorithm, and worked examples from *Mining compact high utility
sequential patterns* by Tai Dinh, Philippe Fournier-Viger, and Huynh Van Hong (`arXiv:2302.11426`).

Every theorem in this package is proved unconditionally under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axioms. All definitions and
theorems are generalized over arbitrary finite sequence-ID types `σ`, linearly ordered item alphabets
`ι`, and strictly ordered utility semirings `R` (covering `ℕ`, `ℚ`, `ℝ`, and other ordered rings),
and all declarations live inside `namespace Papers.arxiv_2302_11426`.

## Source & Attribution

- **Title**: *Mining compact high utility sequential patterns*
- **Author(s)**: Tai Dinh, Philippe Fournier-Viger, Huynh Van Hong
- **Copyright**: Copyright © 2023 Tai Dinh, Philippe Fournier-Viger, Huynh Van Hong (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.11426 (`arXiv:2302.11426v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2302_11426/` | Umbrella module exporting all submodules. |
| `Papers/arxiv_2302_11426/Defs.lean` | Quantitative items, itemsets, patterns, q-sequences, datasets, utilities, utility matrices, remaining utilities, and matching (Definitions 1–8). |
| `Papers/arxiv_2302_11426/Utilities.lean` | Pattern occurrences, ending q-item maximum utilities, sequence utilities, supports, HUSPs, FHUSPs, and CHUSPs (Definitions 9–15). |
| `Papers/arxiv_2302_11426/Pruning.lean` | I-/S-extensions, LQS-tree reachability, SWU, PEU, RSU, Theorems 1–3, and maximal closure (Definitions 19–22, Theorems 1–3). |
| `Papers/arxiv_2302_11426/Algorithm.lean` | Decidable pattern order, ULS/UCS/CHUS structures, exact incremental I-/S-extension recurrences, Algorithm 2 (`checkClosedPatterns`), and Algorithm 1 (`chuspAlgorithm`) with exactness theorem (Definitions 16–18, Algorithms 1–2). |
| `Papers/arxiv_2302_11426/Examples.lean` | Worked examples from Tables 1–6 and Examples 1–8, public counterexamples for the statement refinements below, concrete execution of `chuspAlgorithm`, and joint intended-domain non-vacuity witnesses. |

## Paper-to-Lean Index

### Definitions

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2302_11426.*`) |
| :--- | :--- |
| Preliminaries (`main.tex:113`) | `QItem`, `Itemset`, `QItemset`, `Pattern`, `QSeq`, `SeqDB` |
| Definition 1 (`main.tex:166-168`): size, length, $k$-q-sequence | `QSeq.size`, `QSeq.length`, `QSeq.IsKSeq` |
| Definition 2 (`main.tex:170-173`): q-itemset containment | `QItemset.Contains` (with `QItemset.contains_iff_exists_mono_index`, `QItemset.contains_iff_exists_strictMono_index`) |
| Definition 3 (`main.tex:176-179`): q-subsequence | `QSeq.IsSubseq` (strict index order; literal non-strict version in `QSeq.IsNonStrictSubseq`) |
| Definition 4 (`main.tex:181-184`): utility of q-item, q-itemset, q-sequence | `qItemUtil`, `qItemsetUtil`, `qSeqUtil` |
| Definition 5 (`main.tex:190-193`): utility matrix | `QSeq.distinctItems`, `utilityMatrix` (`sum_utilityMatrix_col`, `sum_utilityMatrix`) |
| Definition 6 (`main.tex:242-245`): remaining utility | `remUtil` (`qItemsetItemUtil_add_remUtil_le`) |
| Definition 7 (`main.tex:247-251`): remaining utility matrix | `remUtilityMatrix` |
| Definition 8 (`main.tex:253-256`): matching | `QSeq.Matches`, `QSeq.ContainsPattern` (`QSeq.containsPattern_iff_exists_subseq_matches`) |
| Definition 9 (`main.tex:261-264`): ending q-item maximum utility | `Occurrence`, `Occurrence.endingTid`, `endingTids`, `endingMaxUtil` |
| Definition 10 (`main.tex:269-272`): sequence utility | `seqUtilSet`, `seqUtilMultiset`, `dbUtilSet`, `dbUtilMultiset` |
| Definition 11 (`main.tex:277-280`): sequence maximum utility | `seqMaxUtil`, `dbMaxUtil` (`seqMaxUtil_eq_max_endingMaxUtil`) |
| Definition 12 (`main.tex:286-290`): HUSP | `IsHUSP` (`isHUSP_iff`) |
| Definition 13 (`main.tex:310-313`): support | `sidSet`, `support` (`support_antitone`) |
| Definition 14 (`main.tex:315-318`): FHUSP | `IsFHUSP` (`isFHUSP_iff`) |
| Definition 15 (`main.tex:320-326`): CHUSP | `IsCHUSP` (`isCHUSP_iff`, `isCHUSP_iff_support_lt`) |
| Definition 16 (`main.tex:347-355`): ULS | `ULSEntry`, `buildULS`, `ulsMaxAcu`, `extendULS_iExt`, `extendULS_sExt` |
| Definition 17 (`main.tex:357-364`): UCS | `UCS`, `buildUCS` |
| Definition 18 (`main.tex:366-373`): CHUS node | `CHUSNode`, `buildCHUS` (`buildCHUS_support`, `buildCHUS_peu`, `buildCHUS_dbMaxUtil`) |
| Definition 19 (`main.tex:375-384`): I-Extension & S-Extension | `Pattern.iExtend`, `Pattern.sExtend`, `IsOneStepExt`, `IsProperDescendant`, `IsDescendant` |
| Definition 20 (`main.tex:387-393`): SWU | `swu` |
| Definition 21 (`main.tex:402-419`): PEU | `peuAtEnding`, `peuInSeq`, `peu` |
| Definition 22 (`main.tex:421-435`): RSU | `rsuInSeq`, `rsu` |

### Main Theorems and Algorithms

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2302_11426.*`) |
| :--- | :--- |
| Theorem 1 (, `main.tex:396-399`): SWU downward closure | `swu_antitone`, `dbMaxUtil_le_swu`, `not_isHUSP_of_swu_lt`, `not_isCHUSP_of_swu_lt` |
| Theorem 2 (`main.tex:436-439`): PEU & RSU pruning (repaired to LQS-tree descendants) | `seqMaxUtil_le_peuInSeq_of_isProperDescendant`, `dbMaxUtil_le_peu_of_isProperDescendant`, `not_isHUSP_of_peu_lt`, `not_isCHUSP_of_peu_lt`, `seqMaxUtil_le_rsuInSeq_of_isDescendant`, `dbMaxUtil_le_rsu_of_isDescendant`, `not_isHUSP_of_rsu_lt`, `not_isCHUSP_of_rsu_lt` |
| Theorem 3 (, `main.tex:441-445`): MSP | `not_isFHUSP_of_support_lt`, `not_isCHUSP_of_support_lt`, `not_isCHUSP_of_support_lt_descendant` |
| LQS-tree reachability & maximal closure | `exists_singleton_isDescendant`, `exists_isCHUSP_ge_of_isFHUSP`, `eq_of_isCHUSP_of_le_of_support_eq` |
| Incremental ULS construction (`main.tex:535`) | `extendULS_iExt_buildULS`, `extendULS_sExt_buildULS` |
| Algorithm 2 (, `main.tex:499-522`) | `ClosedSearchState`, `checkClosedPatterns`, `checkClosedPatterns_notChuspSet_sound`, `checkClosedPatterns_preserves_chusp` |
| Algorithm 1 (, `main.tex:448-497`) | `chuspExpand`, `postFilterCHUSP`, `chuspAlgorithm`, `mem_chuspAlgorithm_iff` |

## Formalization Notes

During formalization of `arXiv:2302.11426`, we identified several places where the literal wording
or numerical examples in the compiled TeX differ slightly from the mathematical hypotheses required
for the pruning bounds and algorithm invariants. In each case we commit a public compiling
counterexample under standard Lean axioms in `Examples.lean` alongside the sharp repaired theorem:

1. **Strict transaction indices in q-subsequences (Definition 3, `main.tex:176-179`).**
   The compiled statement of Definition 3 writes non-strict index inequalities
   $1 \le j_1 \le j_2 \le \dots \le j_n \le n'$. Allowing equality $j_k = j_{k+1}$ lets a
   two-transaction q-sequence reuse the same transaction twice, exceeding the host sequence's total
   utility and breaking Example 7 and the SWU/PEU bounds; this is witnessed by
   `Papers.arxiv_2302_11426.nonStrictSubseq_counterexample` on `QSeq.IsNonStrictSubseq`.
   All worked examples and theorems in the paper use strictly increasing transaction indices
   $j_1 < j_2 < \dots < j_n$, which we adopt for `QSeq.IsSubseq` and `Pattern.IsSubseq`.

2. **Scope of the PEU and RSU upper bounds (Definitions 21–22 and Theorem 2, `main.tex:402-439`).**
   The prose in Definitions 21–22 states $u(t_2) \le \mathrm{PEU}(t_1)$ and
   $u(t_2) \le \mathrm{RSU}(t_1)$ for every supersequence $t_2$ containing $t_1$, and Theorem 2
   states that $\mathrm{PEU}(t)$ upper-bounds $t$ together with its descendants. In addition, the
   display for $\mathrm{RSU}(t, s)$ at `main.tex:426` omits the sequence argument $s$ in
   $\mathrm{PEU}(t')$ and leaves the parent prefix $t'$ unbound.
   - `Papers.arxiv_2302_11426.peu_not_upper_bound_self` constructs a positive-utility
     single-transaction dataset where `t = ⟨(a)⟩` has `peu db t = 0 < 100 = dbMaxUtil db t` while
     `IsCHUSP db 50 1 t` holds. Thus $\mathrm{PEU}(t)$ does not bound $t$ itself (it bounds only
     *proper* extensions of $t$).
   - `Papers.arxiv_2302_11426.peu_not_upper_bound_of_subseq` exhibits `t₁ < t₂` with
     `peu counterexampleDB t₁ = 2 > 0` and `dbMaxUtil counterexampleDB t₂ = 11`, showing that
     $\mathrm{PEU}(t_1)$ does not bound arbitrary supersequences obtained by prepending items
     before $t_1$.
   - `Papers.arxiv_2302_11426.rsu_not_upper_bound_of_subseq` similarly exhibits a one-step child
     `t` of `t₀` and a supersequence `t₂ > t` with
     `rsu counterexampleDB t₀ t = 2 < 12 = dbMaxUtil counterexampleDB t₂`.
   - The sharp bounds proved in `Pruning.lean` are
     `Papers.arxiv_2302_11426.dbMaxUtil_le_peu_of_isProperDescendant` (for all proper LQS-tree
     descendants `IsProperDescendant t t'`) and
     `Papers.arxiv_2302_11426.dbMaxUtil_le_rsu_of_isDescendant` (under the parent-relative
     HUS-Span definition `rsu db t₀ t`, for all LQS-tree descendants `IsDescendant t t'`,
     including `t` itself). In `chuspAlgorithm`, 1-item roots are accordingly tested for
     `minUtil ≤ dbMaxUtil db s₁` before the `PEU < minUtil` recursion guard
     (`Papers.arxiv_2302_11426.mem_chuspAlgorithm_iff`), requiring the mild non-degeneracy
     threshold condition `0 < minUtil ∨ 1 ≤ minSup` so that every FHUSP occurs in at least one
     sequence (avoiding infinitely many zero-support patterns when `minUtil = 0` and `minSup = 0`).

3. **Worked numerical examples in Table 6 (`main.tex:328-345`) and the SWU example (`main.tex:394`).**
   Tables 1–5 and Examples 1–8 match the formal definitions exactly (verified in `Examples.lean`).
   Two numerical slips in the compiled text are witnessed formally:
   - At `main.tex:394`, the prose sums `91 + 96 + 82 + 114 = 383` for $\mathrm{SWU}(\langle a(be)
     \rangle)$, whereas summing the sequence utilities `su` of $s_1, s_2, s_3, s_4$ from Table 2
     gives $108 + 110 + 91 + 122 = 431$ (`Papers.arxiv_2302_11426.example_swu_a_be`).
   - In Table 6 (`main.tex:329-345`, `minUtil = 130`, `minSup = 50%`, i.e. 2 sequences), the listed
     pattern $\langle(abf)(be)\rangle$ ($u_{\max} = 133$, $\mathrm{supp} = 3$) is not closed
     because its proper supersequence $\langle(c)(abf)(be)\rangle$ ($u_{\max} = 148$,
     $\mathrm{supp} = 3$) is also an FHUSP with the same support
     (`Papers.arxiv_2302_11426.table6_abf_be_not_chusp`), while $\langle(g)\rangle$
     ($u_{\max} = 203$, $\mathrm{supp} = 5$) is omitted from Table 6 despite being a CHUSP
     (`Papers.arxiv_2302_11426.table6_g_is_chusp`).
