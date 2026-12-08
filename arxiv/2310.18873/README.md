# Combined Exponential Patterns in Multiplicative $IP^{\star}$ Sets (`arXiv:2310.18873v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Pintu Debnath and Sayan Goswami**, *"Combined exponential patterns in multiplicative $IP^{\star}$ sets"*, `arXiv:2310.18873v1` (2023-10-28).

All definitions, lemmas, and theorems of the paper — together with the cited prerequisite theorems of Bergelson–Hindman (1994), Hindman–Strauss (2012, Theorems 2.5, 16.32, and 19.35), and Sisto (2011, Lemma 13 and Corollary 16) — are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero external pillar assumptions, and zero open-conjecture hypotheses.

## Formalization Notes

The notes below record one statement discrepancy encountered when formalizing Pintu Debnath and Sayan Goswami, *"Combined exponential patterns in multiplicative $IP^{\star}$ sets"* (`arXiv:2310.18873v1`, submitted 2023-10-28, https://arxiv.org/abs/2310.18873), together with its machine-checked counterexample and repaired characterization.

---

### 1. Principal Idempotent $\mathrm{pure}(1) \in E(\beta\mathbb{N}, \cdot)$ vs. Injective-Sequence Multiplicative $IP$ / $MIP^{\star}$ Sets

- **Source location (`arXiv:2310.18873v1`)**: Abstract (`main.tex`, lines 120–124) and Section 1 (`main.tex`, lines 156–161).
- **Source statement**:
  In the Abstract (lines 120–124), a subset of $\mathbb{N} = \{1, 2, 3, \dots\}$ is defined to be a *multiplicative $IP$ set* if it has the form $\mathrm{FP}(\langle x_n \rangle_{n \in \mathbb{N}}) = \{\prod_{t \in H} x_t : H \in \mathcal{P}_f(\mathbb{N})\}$ for some **injective** sequence $\langle x_n \rangle_{n \in \mathbb{N}}$, and a *multiplicative $IP^{\star}$ set* ($MIP^{\star}$) if it intersects every multiplicative $IP$ set. In Section 1 (lines 156–161), the paper states that $A \subseteq \mathbb{N}$ is a multiplicative $IP$ set if there exists $p \in E(\beta\mathbb{N}, \cdot)$ with $A \in p$, and that $A$ is $MIP^{\star}$ if and only if $A \in p$ for all $p \in E(\beta\mathbb{N}, \cdot)$.
- **Note**:
  In $(\mathbb{N}_+, +)$, every additive idempotent ultrafilter $p + p = p$ is automatically nonprincipal (`Ultrafilter.mem_remainderSet_of_add_self_pnat`), because $n + n \neq n$ for all $n \ge 1$. In $(\mathbb{N}_+, \cdot)$, however, $1 \cdot 1 = 1$, so the principal ultrafilter $\mathrm{pure}(1)$ is a multiplicative idempotent (`Ultrafilter.pure_one_mul_self_pnat`). Consequently:
  1. The singleton $A = \{1\}$ satisfies $\{1\} \in \mathrm{pure}(1) \in E(\beta\mathbb{N}_+, \cdot)$, yet no injective sequence $\langle x_n \rangle$ in $\mathbb{N}_+$ has $\mathrm{FP}(\langle x_n \rangle) \subseteq \{1\}$ (since any injective sequence takes at least one value $\ge 2$).
  2. Dually, $A = \mathbb{N}_+ \setminus \{1\}$ intersects $\mathrm{FP}(\langle x_n \rangle)$ for every injective sequence $\langle x_n \rangle$ in $\mathbb{N}_+$ (so it is an injective-sequence $MIP^{\star}$ set), yet $1 \notin \mathbb{N}_+ \setminus \{1\}$, so $\mathbb{N}_+ \setminus \{1\} \notin \mathrm{pure}(1)$.
  3. As a related boundary consequence in Subsection 2.1 (line 240, applying Sisto 2011, Lemma 13 to $C_1 = \{m \in \mathbb{N}_+ : x_1^m \in A\}$), when $A = \mathbb{N}_+ \setminus \{1\}$ is an injective-sequence $MIP^{\star}$ set and $x_1 = 1$, the exponent pullback $\{m : 1^m \in A\} = \emptyset$ is not an additive $IP^{\star}$ set (`Papers.arxiv_2310_18873.not_isIPStar_pow_right_one_compl_singleton_one`); Sisto's Lemma 13 requires base $x_1 \ge 2$ (which holds automatically when $p$ is chosen in $\mathrm{cl}(E(\beta\mathbb{N}_+, +)) \cap E(\beta\mathbb{N}_+, \cdot) \subseteq \beta\mathbb{N}_+^*$ so that $x_1 > 1$ can be selected inside $A^{\star} \cap (1, \infty)$).
- **Lean counterexamples**:
  - `Papers.arxiv_2310_18873.not_isInjMulIPSet_iff_exists_idempotent_pnat` (`Papers/arxiv_2310_18873/ExponentialPatterns.lean`): exhibits $A = \{1\} \subseteq \mathbb{N}_+$ with $\mathrm{pure}(1) \cdot \mathrm{pure}(1) = \mathrm{pure}(1)$ and $\{1\} \in \mathrm{pure}(1)$, while $\neg A.\text{IsInjMulIPSet}$ (`Set.not_isInjMulIPSet_singleton_one`).
  - `Papers.arxiv_2310_18873.not_isInjMulIPStar_iff_forall_idempotent_pnat` (`Papers/arxiv_2310_18873/ExponentialPatterns.lean`): exhibits $A = \mathbb{N}_+ \setminus \{1\}$ satisfying $A.\text{IsInjMulIPStar}$ (`Set.isInjMulIPStar_compl_singleton_one`), while $\neg (\forall p \in E(\beta\mathbb{N}_+, \cdot),\; A \in p)$.
  - `Papers.arxiv_2310_18873.not_isIPStar_pow_right_one_compl_singleton_one` (`Papers/arxiv_2310_18873/Defs.lean`): shows $(\mathbb{N}_+ \setminus \{1\}).\text{IsInjMulIPStar}$ while $\{m \in \mathbb{N}_+ : 1^m \in \mathbb{N}_+ \setminus \{1\}\}$ is not an additive $IP^{\star}$ set.
- **Amended characterization and downstream resolution**:
  - Restricting to **nonprincipal** multiplicative idempotents $E(\beta\mathbb{N}_+, \cdot) \cap \beta\mathbb{N}_+^*$ (`Ultrafilter.remainderSet ℕ+`) gives the exact Stone–Čech characterization of injective-sequence multiplicative $IP$ and $MIP^{\star}$ sets (`Set.isInjMulIPSet_iff_exists_remainder_idempotent` and `Set.isInjMulIPStar_iff_forall_remainder_idempotent` in `PaperLib/Combinatorics/IPSet/StoneCech.lean`), whereas all of $E(\beta\mathbb{N}_+, \cdot)$ characterizes unrestricted finite-product sets (`Set.isMulIPSet_iff_exists_idempotent_ultrafilter` and `Set.isMulIPStar_iff_forall_idempotent_ultrafilter`), related on $\mathbb{N}_+$ by $A.\text{IsMulIPStar} \iff A.\text{IsInjMulIPStar} \wedge 1 \in A$ (`Set.isMulIPStar_pnat_iff_isInjMulIPStar`).
  - Because $\mathrm{cl}(E(\beta\mathbb{N}_+, +)) \subseteq \beta\mathbb{N}_+^*$ (`Ultrafilter.closure_addIdempotentSet_subset_remainderSet_pnat`), every ultrafilter $p \in \mathrm{cl}(E(\beta\mathbb{N}_+, +)) \cap E(\beta\mathbb{N}_+, \cdot)$ is automatically nonprincipal, so Theorems 1.3, 1.4, 2.3, and 2.4 and Lemma 2.1 hold without added hypotheses under **both** definitions (`Set.IsInjMulIPStar` and `Set.IsMulIPStar`).

## Source & Attribution

- **Title**: Combined exponential patterns in multiplicative $IP^{\star}$ sets
- **Authors**: Pintu Debnath (Basirhat College) and Sayan Goswami (The Institute of Mathematical Sciences, Chennai)
- **Copyright**: Copyright © 2023 Pintu Debnath and Sayan Goswami (retained under the source license)
- **Source**: https://arxiv.org/abs/2310.18873 — formalized version: `arXiv:2310.18873v1` (submitted 2023-10-28)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The source preprint is provided without warranties of any kind, as set forth in Section 5 of `CC BY 4.0` (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2310_18873/` and `Papers/arxiv_2310_18873/*.lean`) and companion documentation (`Papers/arxiv_2310_18873/README.md`) are an AI-generated formalization adapted from `arXiv:2310.18873v1`, translating the mathematical definitions, statements, and proofs into machine-checked Lean 4 code. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview

Throughout `arXiv:2310.18873v1`, $\mathbb{N} = \{1, 2, 3, \dots\}$ denotes the positive integers, modeled canonically by `ℕ+` (`PNat`) with addition, multiplication, Stone–Čech ultrafilters `Ultrafilter ℕ+` ($\beta\mathbb{N}_+$), and `MeasureTheory.MeasurePreserving` semigroup actions.

1. **Multiplicative $IP^{\star}$ sets and Stone–Čech idempotents**:
   - The abstract defines multiplicative $IP$ sets as finite-product sets $\mathrm{FP}(\langle x_n \rangle_{n \in \mathbb{N}})$ of *injective* sequences (`Set.IsInjMulIPSet`) and $MIP^{\star}$ sets as sets intersecting every such finite-product set (`Set.IsInjMulIPStar`), alongside the unrestricted finite-product notions (`Set.IsMulIPSet`, `Set.IsMulIPStar`). On $\mathbb{N}_+$, unrestricted and injective-sequence $MIP^{\star}$ sets are related by $A \text{ is unrestricted } MIP^{\star} \iff A \text{ is injective } MIP^{\star} \wedge 1 \in A$ (`Set.isMulIPStar_pnat_iff_isInjMulIPStar`), corresponding to membership in all idempotents $E(\beta\mathbb{N}_+, \cdot)$ versus all nonprincipal idempotents $E(\beta\mathbb{N}_+, \cdot) \cap \beta\mathbb{N}_+^*$ (see `## Formalization Notes`). Every main theorem of the paper is proved for both `Set.IsInjMulIPStar` and `Set.IsMulIPStar`.
2. **Combined finite-product and two-way exponential patterns (Section 1 & Subsection 2.1)**:
   - For a sequence $\langle x_n \rangle_{n=1}^\infty$ in $\mathbb{N}_+$, Definition 1.2 introduces two exponential pattern families:
     $$\mathrm{EXP}_1(\langle x_n \rangle) = \left\{ x_{i_k}^{x_{i_{k-1}}^{\iddots^{x_{i_1}}}} : i_1 < i_2 < \cdots < i_k \right\}, \qquad \mathrm{EXP}_2(\langle x_n \rangle) = \left\{ x_{i_1}^{x_{i_2} \cdots x_{i_k}} : i_1 < i_2 < \cdots < i_k \right\}.$$
   - Using the fact that $\mathrm{cl}(E(\beta\mathbb{N}_+, +))$ is a closed left ideal of $(\beta\mathbb{N}_+, \cdot)$ (`Ultrafilter.isLeftIdeal_closure_addIdempotentSet_pnat`) and Ellis's idempotent theorem yields an ultrafilter $p \in \mathrm{cl}(E(\beta\mathbb{N}_+, +)) \cap E(\beta\mathbb{N}_+, \cdot)$ (`Ultrafilter.exists_mem_closure_addIdempotentSet_and_mul_self_pnat`), Theorem 1.4 proves that every $MIP^{\star}$ set $A \subseteq \mathbb{N}_+$ contains $\mathrm{FP}(\langle x_n \rangle) \cup \mathrm{EXP}_1(\langle x_n \rangle) \cup \mathrm{EXP}_2(\langle x_n \rangle)$ for a single strictly increasing sequence $\langle x_n \rangle$ with $x_n \ge 2$, strengthening Sisto's separate pattern theorem (Theorem 1.3).
3. **Non-dynamical $MIP^{\star}$ sets (Subsection 2.2)**:
   - Combining prime-power surgery $A \mapsto q^{B \cap D} \cup (A \setminus q^{\mathbb{N}_+})$ with Hindman–Strauss's additive shift non-invariance theorem (`Set.exists_isIPStar_forall_not_isIPStar_leftAddPreimageSet`), Lemma 2.1 constructs inside any $MIP^{\star}$ set $B$ an $MIP^{\star}$ subset $A \subseteq B$ such that no prime-power quotient $A / q^n = \{m \in \mathbb{N}_+ : q^n m \in A\}$ is $MIP^{\star}$.
   - Contrasting this with the self-shift closure of dynamical $MIP^{\star}$ sets arising from measure-preserving semigroup actions (Definition 2.2 `Set.IsDynamicalIPStar`, Theorem 2.3), Theorem 2.4 establishes the existence of an $MIP^{\star}$ set in $(\mathbb{N}_+, \cdot)$ that is not a dynamical $MIP^{\star}$ set across any probability-space universe.

## Section-to-Module Mapping

| Paper Section / Item | Lean Module | Primary Declarations |
|:--- |:--- |:--- |
| Abstract & §1: Additive/multiplicative $IP$, $IP^{\star}$, Stone–Čech idempotents, sum subsystems | `PaperLib.Combinatorics.IPSet.Multiplicative`, `PaperLib.Combinatorics.IPSet.StoneCech` | `Set.IsIPSet`, `Set.IsIPStar`, `Set.IsInjMulIPSet`, `Set.IsInjMulIPStar`, `Set.IsMulIPSet`, `Set.IsMulIPStar`, `Hindman.IsSumSubsystem`, `Set.isInjMulIPStar_iff_forall_remainder_idempotent` |
| §1, Theorem 1.1 (Bergelson–Hindman) | `Papers/arxiv_2310_18873/ExponentialPatterns.lean` (via `PaperLib.Combinatorics.IPSet.StoneCech`) | `Papers.arxiv_2310_18873.exists_sumSubsystem_fs_union_fp_subset`, `Set.IsIPStar.exists_isSumSubsystem_fs_union_fp_subset` |
| §1, Definition 1.2 ($\mathrm{EXP}_1$, $\mathrm{EXP}_2$) & Sisto pullbacks | `Papers/arxiv_2310_18873/Defs.lean` | `Papers.arxiv_2310_18873.expTowerList`, `Papers.arxiv_2310_18873.expBaseProdList`, `Papers.arxiv_2310_18873.expPatternOneFin`, `Papers.arxiv_2310_18873.expPatternTwoFin`, `Papers.arxiv_2310_18873.expPatternOne`, `Papers.arxiv_2310_18873.expPatternTwo`, `Papers.arxiv_2310_18873.IsInjMulIPStar.isIPStar_pow_right`, `Papers.arxiv_2310_18873.IsInjMulIPStar.preimage_pow_left` |
| §1, Theorem 1.3 (Sisto Corollary 16) | `Papers/arxiv_2310_18873/ExponentialPatterns.lean` | `Papers.arxiv_2310_18873.IsInjMulIPStar.exists_fp_expPatternOne_and_fs_expPatternTwo`, `Papers.arxiv_2310_18873.IsMulIPStar.exists_fp_expPatternOne_and_fs_expPatternTwo` |
| §1 & §2.1, Theorem 1.4 & $\mathrm{cl}(E(\beta\mathbb{N}_+,+)) \cap E(\beta\mathbb{N}_+,\cdot)$ | `PaperLib.Combinatorics.IPSet.StoneCech`, `Papers/arxiv_2310_18873/ExponentialPatterns.lean` | `Ultrafilter.isLeftIdeal_closure_addIdempotentSet_pnat`, `Ultrafilter.exists_mem_closure_addIdempotentSet_and_mul_self_pnat`, `Papers.arxiv_2310_18873.IsInjMulIPStar.exists_strictMono_fp_union_expPatternOne_union_expPatternTwo_subset`, `Papers.arxiv_2310_18873.IsInjMulIPStar.exists_fp_union_expPatternOne_union_expPatternTwo_subset`, `Papers.arxiv_2310_18873.IsMulIPStar.exists_fp_union_expPatternOne_union_expPatternTwo_subset` |
| §2.2, Prime-power surgery & Lemma 2.1 | `Papers/arxiv_2310_18873/NonDynamical.lean` | `Papers.arxiv_2310_18873.pnatPowImage`, `Papers.arxiv_2310_18873.eq_pnatPowImage_union_diff`, `Papers.arxiv_2310_18873.IsInjMulIPStar.pnatPowImage_inter_union_diff`, `Papers.arxiv_2310_18873.exists_isInjMulIPStar_subset_forall_not_leftPreimageSet_prime_pow`, `Papers.arxiv_2310_18873.exists_isMulIPStar_subset_forall_not_leftPreimageSet_prime_pow` |
| §2.2, Definition 2.2 & Theorem 2.3 | `PaperLib.Combinatorics.IPSet.Dynamical`, `Papers/arxiv_2310_18873/NonDynamical.lean` | `Set.IsDynamicalIPStar`, `Set.IsDynamicalIPStar.exists_subset_forall_leftPreimageSet`, `Papers.arxiv_2310_18873.exists_isDynamicalIPStar_subset_pnat_forall_leftPreimageSet` |
| §2.2, Theorem 2.4 (non-dynamical $MIP^{\star}$ set) & concrete witnesses | `Papers/arxiv_2310_18873/NonDynamical.lean`, `Papers/arxiv_2310_18873/ExponentialPatterns.lean` | `Papers.arxiv_2310_18873.exists_isInjMulIPStar_and_not_isDynamicalIPStar`, `Papers.arxiv_2310_18873.exists_isMulIPStar_and_not_isDynamicalIPStar`, `Papers.arxiv_2310_18873.compositePNat`, `Papers.arxiv_2310_18873.evenTwoValPNat` |

## Verification

From the repository root, build and check axioms for the paper umbrella module with:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2310_18873'
```
